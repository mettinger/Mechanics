import Mechanics

def main : IO Unit :=
  IO.println s!"Hello, {hello}!"

abbrev Mass : Type := Float
abbrev State : Type := Float × Float
abbrev Lagrangian : Type := State → Float

def velocity (state : State) : Float := state.2

def Lfree (mass : Mass) : Lagrangian :=
  fun (state : State) => 0.5 * mass * (velocity state) ^ 2
