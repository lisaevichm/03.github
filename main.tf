resource "random_pet" "my_pet" {
  length    = 2
  separator = "-"
}

resource "local_file" "output" {
  content  = random_pet.my_pet.id
  filename = "/home/pet_name.txt"
}
