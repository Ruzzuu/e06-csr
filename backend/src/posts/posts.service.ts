import { Injectable } from '@nestjs/common';
import { PrismaService } from '../prisma.service';
import { CreatePostDto } from './dto/create-post.dto';
import { UpdatePostDto } from './dto/update-post.dto';
import { handlePrismaError } from '../common/prisma-error.handler';

@Injectable()
export class PostsService {
  // TODO
  constructor(private prisma: PrismaService) {}

  // Fetches all posts with their nested replies recursively from the database.
  async findAll() {
    try {
      return await this.prisma.post.findMany({
        include: {
          replies: {
            include: {
              replies: true,
            },
          },
        },
        orderBy: {
          createdAt: 'desc',
        },
      });
    } catch (error) {
      handlePrismaError(error, 'fetch posts');
    }
  }

  // Retrieves a single post by ID with all its nested replies included.
  async findOne(id: string) {
    try {
      return await this.prisma.post.findUniqueOrThrow({
        where: { id },
        include: {
          replies: {
            include: {
              replies: true,
            },
          },
          replyTo: true,
        },
      });
    } catch (error) {
      handlePrismaError(error, 'fetch post');
    }
  }

  // Creates a new post or reply in the database using the provided data.
  async create(createPostDto: CreatePostDto) {
    try {
      return await this.prisma.post.create({
        data: createPostDto,
        include: {
          replies: true,
        },
      });
    } catch (error) {
      handlePrismaError(error, 'create post');
    }
  }

  // Updates an existing post's content by ID using the provided data.
  async update(id: string, updatePostDto: UpdatePostDto) {
    try {
      return await this.prisma.post.update({
        where: { id },
        data: updatePostDto,
        include: {
          replies: true,
        },
      });
    } catch (error) {
      handlePrismaError(error, 'update post');
    }
  }

  // Deletes a post by ID and all its nested replies (cascade delete).
  async remove(id: string) {
    try {
      return await this.prisma.post.delete({
        where: { id },
      });
    } catch (error) {
      handlePrismaError(error, 'delete post');
    }
  }

  // Gets all replies for a specific post by its ID.
  async findReplies(id: string) {
    try {
      const post = await this.prisma.post.findUniqueOrThrow({
        where: { id },
        include: {
          replies: {
            include: {
              replies: true,
            },
          },
        },
      });
      return post.replies;
    } catch (error) {
      handlePrismaError(error, 'fetch replies');
    }
  }
}
