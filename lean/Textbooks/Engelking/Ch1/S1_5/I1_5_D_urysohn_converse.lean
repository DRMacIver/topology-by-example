import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_5.I1_5_11
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.urysohn-converse. Urysohn's lemma (cited as 1.5.11): in a normal space,
any two disjoint closed sets are completely separated. -/
theorem completelySeparated_of_isNormalSpace_disjoint_closed
    (X : Type u) [TopologicalSpace X] (hX : IsNormalSpace X)
    (A B : Set X) (hA : IsClosed A) (hB : IsClosed B) (hAB : A ∩ B = ∅) :
    CompletelySeparated A B :=
  -- Urysohn's lemma (1.5.11) gives the separating map directly; `CompletelySeparated` unfolds to it.
  exists_separates_of_isNormalSpace X hX A B hA hB hAB

/-- Engelking 1.5.D.urysohn-converse. Converse to Urysohn's lemma: in a `T₁` space, if every
pair of disjoint closed sets is completely separated, then the space is normal. -/
theorem isNormalSpace_of_disjoint_closed_completelySeparated
    (X : Type u) [TopologicalSpace X] [T1Space X]
    (h : ∀ A B : Set X, IsClosed A → IsClosed B → A ∩ B = ∅ → CompletelySeparated A B) :
    IsNormalSpace X := by
  -- `T₁` is assumed; the separation property follows from the hypothesis by cutting the
  -- separating map `f` at height `1/2`: `{f < 1/2}` and `{f > 1/2}` are open and separate `A`, `B`.
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  obtain ⟨f, hf, hfA, hfB⟩ := h A B hA hB hAB
  have hc : Continuous fun x => (f x : ℝ) := hf.subtype_val
  refine ⟨{x | (f x : ℝ) < 1 / 2}, {x | 1 / 2 < (f x : ℝ)},
    isOpen_lt hc continuous_const, isOpen_lt continuous_const hc,
    fun x hx => ?_, fun x hx => ?_, ?_⟩
  · simp [hfA x hx]
  · norm_num [hfB x hx]
  · rw [Set.eq_empty_iff_forall_notMem]
    intro x hx
    exact lt_asymm (show (f x : ℝ) < 1 / 2 from hx.1) (show 1 / 2 < (f x : ℝ) from hx.2)

end Engelking
