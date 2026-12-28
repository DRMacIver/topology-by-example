-- Changed for the MLC project (port to Lean 4.36.0); see ported/CHANGES.md
module

public import Mathlib.Order.ConditionallyCompleteLattice.Indexed

-- Upstreaming status: upstreamed in https://github.com/leanprover-community/mathlib4/pull/38906

public section ConditionallyCompleteLinearOrderBot

variable {α : Type*} {ι : Sort*} {κ : ι → Sort*}
variable [ConditionallyCompleteLinearOrderBot α] {a : α}

end ConditionallyCompleteLinearOrderBot
