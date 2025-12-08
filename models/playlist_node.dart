class PlaylistNode<T> {
  T? value;
  PlaylistNode<T>? next;
  PlaylistNode<T>? previous;

  PlaylistNode(this.value);
}