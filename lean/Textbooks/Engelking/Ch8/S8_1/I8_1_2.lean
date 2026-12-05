import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_D_distance_properties
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.2. If the topology of `X` is induced by a uniformity `𝒰`, then the interior of a set `A`
is the set of points `x` having some `𝒰`-ball `B(x, V)` contained in `A`. -/
theorem interior_eq_setOf_ballOf_subset_of_isUniformityOnSpace {X : Type u} [TopologicalSpace X]
    (U : Set (Set (X × X))) (hU : IsUniformityOnSpace X U) (A : Set X) :
    interior A = {x : X | ∃ V ∈ U, ballOf x V ⊆ A} := by
  -- every entourage in `U` contains the diagonal, since `⋂ U = Δ`
  have hdiag : ∀ W ∈ U, (SetRel.id : Set (X × X)) ⊆ W := by
    intro W hW
    have h : (SetRel.id : Set (X × X)) ⊆ ⋂₀ U := by
      rw [hU.1.sInter_eq]
    exact h.trans (sInter_subset_of_mem hW)
  -- the set `B` of the statement
  set B : Set X := {x : X | ∃ V ∈ U, ballOf x V ⊆ A} with hB
  -- a point lies in its own ball
  have self_mem : ∀ (V : Set (X × X)), V ∈ U → ∀ x : X, x ∈ ballOf x V := by
    intro V hV x
    exact mem_ballOf.2 (hdiag V hV rfl)
  -- `B` is `𝒰`-open, by the book's argument with `2W ⊆ V`
  have hBopen : IsOpen B := by
    rw [hU.2 B]
    rintro x ⟨V, hV, hxV⟩
    obtain ⟨W, hW, hWV⟩ := hU.1.comp V hV
    refine ⟨W, hW, fun y hy => ?_⟩
    -- for `y ∈ B(x, W)` we have `B(y, W) ⊆ B(x, V) ⊆ A`
    refine ⟨W, hW, fun z hz => hxV ?_⟩
    apply hWV
    exact ⟨y, mem_ballOf.1 hy, mem_ballOf.1 hz⟩
  ext x
  constructor
  · intro hx
    -- `interior A` is open, so `x` has a ball inside `interior A ⊆ A`
    have hopen : IsOpen (interior A) := isOpen_interior
    obtain ⟨V, hV, hVsub⟩ := (hU.2 (interior A)).1 hopen x hx
    exact ⟨V, hV, hVsub.trans interior_subset⟩
  · intro hx
    -- `B` is an open subset of `A`, hence contained in the interior
    have hBA : B ⊆ A := by
      intro y ⟨V, hV, hyV⟩
      exact hyV (self_mem V hV y)
    exact interior_maximal hBA hBopen hx

end Engelking
