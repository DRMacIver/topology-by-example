import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.5.D.T2-closures. A space is Hausdorff exactly when each point is the
intersection of the closures of its neighbourhoods. -/
theorem t2Space_iff_iInter_closure_isNbhd_eq_singleton :
    T2Space X ↔ ∀ x : X, (⋂ (U : Set X) (_ : IsNbhd x U), closure U) = {x} := by
  constructor
  · -- Hausdorff: a point `y ≠ x` is separated from `x` by an open set `U ∋ x` whose
    -- closure misses `y`, so `y` is not in the intersection.
    intro h x
    ext y
    rw [mem_singleton_iff]
    constructor
    · intro hy
      by_contra hne
      obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation (Ne.symm hne)
      have hyc : y ∈ closure U := mem_iInter₂.1 hy U ⟨hU, hxU⟩
      obtain ⟨z, hzV, hzU⟩ := mem_closure_iff.1 hyc V hV hyV
      exact Set.disjoint_left.mp hUV hzU hzV
    · rintro rfl
      -- every neighbourhood of `x` contains `x`, hence its closure does
      exact mem_iInter₂.2 fun U hU => subset_closure hU.2
  · intro h
    refine ⟨fun x y hxy => ?_⟩
    -- `y` is not in the intersection, so some open `U ∋ x` has `y ∉ closure U`;
    -- the complement of `closure U` is an open neighbourhood of `y` disjoint from `U`.
    have hy : y ∉ ⋂ (U : Set X) (_ : IsNbhd x U), closure U := by
      rw [h x, mem_singleton_iff]
      exact fun e => hxy e.symm
    have hex : ¬ ∀ U : Set X, IsNbhd x U → y ∈ closure U := fun h' => hy (mem_iInter₂.2 h')
    push Not at hex
    obtain ⟨U, hU, hyU⟩ := hex
    refine ⟨U, (closure U)ᶜ, hU.1, isClosed_closure.isOpen_compl, hU.2, hyU, ?_⟩
    exact Set.disjoint_left.mpr fun a haU haC => haC (subset_closure haU)

end Engelking
