import {
  Controller,
  Get,
  Post,
  Body,
  Param,
  Delete,
  Put,
} from '@nestjs/common';
import { PostsService } from './posts.service';
import { CreatePostDto } from './dto/create-post.dto';
import { UpdatePostDto } from './dto/update-post.dto';

@Controller('posts')
export class PostsController {
  // TODO
  constructor(private readonly postsService: PostsService) {}

  // GET /posts - Returns all posts with nested replies in descending order by creation date.
  @Get()
  findAll() {
    return this.postsService.findAll();
  }

  // POST /posts - Creates a new post or reply using validated data from request body.
  @Post()
  create(@Body() createPostDto: CreatePostDto) {
    return this.postsService.create(createPostDto);
  }

  // GET /posts/:id - Returns a single post by ID with all its replies and parent post info.
  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.postsService.findOne(id);
  }

  // PUT /posts/:id - Updates a post's content by ID using validated data from request body.
  @Put(':id')
  update(@Param('id') id: string, @Body() updatePostDto: UpdatePostDto) {
    return this.postsService.update(id, updatePostDto);
  }

  // DELETE /posts/:id - Deletes a post by ID and all its nested replies (cascade).
  @Delete(':id')
  remove(@Param('id') id: string) {
    return this.postsService.remove(id);
  }

  // GET /posts/:id/replies - Returns all direct replies for a specific post by ID.
  @Get(':id/replies')
  findReplies(@Param('id') id: string) {
    return this.postsService.findReplies(id);
  }
}
