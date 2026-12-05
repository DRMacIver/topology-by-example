import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_5.I1_5_1

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.D.T0-cardinality-bound. For a `T₀`-space `X`, the cardinality of `X` is at most
`exp nw(X)`, where `exp κ = 2 ^ κ`. This is the network-weight analogue of the bound 1.5.1. -/
theorem card_le_exp_networkWeight_of_t0Space {X : Type u} [TopologicalSpace X] [T0Space X] :
    Cardinal.mk X ≤ (2 : Cardinal.{u}) ^ networkWeight X := by
  -- Take a network `𝒩` of cardinality `nw(X)`.
  obtain ⟨𝒩, hN, hmk⟩ := exists_isNetwork_mk_eq_networkWeight (X := X)
  -- Send `x` to the family of members of `𝒩` containing it.
  let f : X → Set 𝒩 := fun x => {M : 𝒩 | x ∈ (M : Set X)}
  have hf : Function.Injective f := by
    intro x y hxy
    by_contra hne
    -- `T₀`: some open set contains exactly one of `x`, `y`.
    obtain ⟨U, hU, h⟩ := (t0Space_iff_exists_open_exactly_one (X := X)).1 inferInstance x y hne
    -- Shrink that open set to a network member around the point it contains.
    have key : ∀ a b : X, ∀ W : Set X, IsOpen W → a ∈ W → b ∉ W → f a ≠ f b := by
      intro a b W hW ha hb hab
      obtain ⟨M, hM, haM, hMW⟩ := hN a W ⟨hW, ha⟩
      have hmem : (⟨M, hM⟩ : 𝒩) ∈ f a := haM
      rw [hab] at hmem
      exact hb (hMW hmem)
    rcases h with ⟨hx, hy⟩ | ⟨hy, hx⟩
    · exact key x y U hU hx hy hxy
    · exact key y x U hU hy hx hxy.symm
  calc Cardinal.mk X ≤ Cardinal.mk (Set 𝒩) := Cardinal.mk_le_of_injective hf
    _ = 2 ^ Cardinal.mk 𝒩 := Cardinal.mk_set
    _ = 2 ^ networkWeight X := by rw [hmk]

end Engelking
