import Mechanics

def main : IO Unit :=
  IO.println s!"Hello, {hello}!"

abbrev Mass : Type := Float
abbrev State : Type := Float × Float

def velocity (state : State) : Float := state.2

def Lfree (mass : Mass) : State → Float :=
  fun (state : State) => 0.5 * mass * (velocity state) ^ 2
