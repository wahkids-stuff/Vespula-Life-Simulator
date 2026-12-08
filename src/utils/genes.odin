package genes



recombinateGenes :: proc(geneList1 ::[10]f32, geneList2 ::[10]f32,weight::int) -> [10]f32 {
    newGenes := [10]f32{}
    for i in 0..10 {
        newGenes[i] = weight * geneList1[i] + (1 - weight) * geneList2[i]
    }
    return newGenes

}
@(test)

gene recombination test :: proc(t: ^testing.T) {
    a := [10]f32{1, 2, 3, 4, 5, 6, 7, 8, 9, 10}
    b := [10]f32{1, 2, 3, 4, 5, 6, 7, 8, 9, 10}
    
    // If this fails, Odin points right to this line thanks to #caller_location
    expect_floats_near(t, a, b)
}