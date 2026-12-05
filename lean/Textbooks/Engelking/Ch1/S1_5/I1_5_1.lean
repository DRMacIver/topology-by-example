import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.1. Every `T₀`-space `X` has cardinality at most `2` raised to the weight `w(X)`
(the book writes `exp w(X)` for this power). -/
theorem card_le_two_pow_weight_of_t0Space (X : Type u) [TopologicalSpace X] [T0Space X] :
    Cardinal.mk X ≤ (2 : Cardinal.{u}) ^ weight X := by
  -- Take a base `B` of cardinality `w(X)`.
  obtain ⟨B, hB, hmk⟩ := exists_isBase_mk_eq_weight (X := X)
  have hBase := (isBase_iff_forall_isNbhd (X := X)).1 hB
  -- Send `x` to the family `B(x)` of basic sets containing it.
  let f : X → Set B := fun x => {U : B | x ∈ (U : Set X)}
  have hf : Function.Injective f := by
    intro x y hxy
    by_contra hne
    -- `T₀`: some open set contains exactly one of `x`, `y`.
    obtain ⟨U, hU, h⟩ := (t0Space_iff_exists_open_exactly_one (X := X)).1 inferInstance x y hne
    -- Shrink that open set to a basic set around the point it contains.
    have key : ∀ a b : X, ∀ W : Set X, IsOpen W → a ∈ W → b ∉ W → f a ≠ f b := by
      intro a b W hW ha hb hab
      obtain ⟨V, hV, haV, hVW⟩ := hBase.2 a W ⟨hW, ha⟩
      have hmem : (⟨V, hV⟩ : B) ∈ f a := haV
      rw [hab] at hmem
      exact hb (hVW hmem)
    rcases h with ⟨hx, hy⟩ | ⟨hy, hx⟩
    · exact key x y U hU hx hy hxy
    · exact key y x U hU hy hx hxy.symm
  calc Cardinal.mk X ≤ Cardinal.mk (Set B) := Cardinal.mk_le_of_injective hf
    _ = 2 ^ Cardinal.mk B := Cardinal.mk_set
    _ = 2 ^ weight X := by rw [hmk]
