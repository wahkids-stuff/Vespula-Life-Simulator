
//worker and drone structs. Gender will be determiend by genetic algorithm later on
worker :: struct {

    pos:    rl.Vector2,
    speed:  f32,
    health: int,
    colonyID:  int,
}
drone :: struct {
    pos:    rl.Vector2,
    speed:  f32,
    health: int,
    colonyID:  int,

}
//real bee struct that will be used in the game. this includes attributes that
bee :: struct {
    pos:    rl.Vector2,
    speed:  f32,
    health: int,
    colonyID:  int,
    genes:  [10]f32, //array of genes that will be used to determine the bee's behavior

}
