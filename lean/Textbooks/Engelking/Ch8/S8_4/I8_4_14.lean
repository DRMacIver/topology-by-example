import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_4.I8_4_4
open Set Topology
namespace Engelking

universe u

/-- Complete separation of `A` and `B` in `X` is the same as disjointness of the closures of their images in the
Stone–Čech compactification. Forward: a separating map extends over `βX` and is `0` on one closure and `1` on the
other. Backward: Urysohn's lemma in the compact Hausdorff (hence normal) space `βX` gives a separating function, which
is then restricted along the unit map. -/
private lemma cs_iff_disjoint_closure_stoneCech {X : Type u} [TopologicalSpace X] (A B : Set X) :
    CompletelySeparated A B ↔
      Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  constructor
  · rintro ⟨f, hf, h0, h1⟩
    have hF : Continuous (stoneCechExtend hf) := continuous_stoneCechExtend hf
    have hFc : ∀ x, stoneCechExtend hf (stoneCechUnit x) = f x := fun x => stoneCechExtend_stoneCechUnit hf x
    have hA' : closure (stoneCechUnit '' A) ⊆ {q | stoneCechExtend hf q = 0} := by
      refine closure_minimal ?_ (isClosed_eq hF continuous_const)
      rintro _ ⟨a, ha, rfl⟩
      show stoneCechExtend hf (stoneCechUnit a) = 0
      rw [hFc, h0 a ha]
    have hB' : closure (stoneCechUnit '' B) ⊆ {q | stoneCechExtend hf q = 1} := by
      refine closure_minimal ?_ (isClosed_eq hF continuous_const)
      rintro _ ⟨b, hb, rfl⟩
      show stoneCechExtend hf (stoneCechUnit b) = 1
      rw [hFc, h1 b hb]
    rw [Set.disjoint_left]
    intro p hpA hpB
    have e0 : stoneCechExtend hf p = 0 := hA' hpA
    have e1 : stoneCechExtend hf p = 1 := hB' hpB
    exact zero_ne_one (e0.symm.trans e1)
  · intro hd
    obtain ⟨g, hg0, hg1, hgmem⟩ :=
      exists_continuous_zero_one_of_isClosed (X := StoneCech X) isClosed_closure isClosed_closure hd
    refine ⟨fun x => ⟨g (stoneCechUnit x), hgmem _⟩, ?_, ?_, ?_⟩
    · exact (g.continuous.comp continuous_stoneCechUnit).subtype_mk _
    · intro x hx
      apply Subtype.ext
      exact hg0 (subset_closure ⟨x, hx, rfl⟩)
    · intro x hx
      apply Subtype.ext
      exact hg1 (subset_closure ⟨x, hx, rfl⟩)

/-- Engelking 8.4.14. For a Tychonoff space `X`, the proximity `proxNotCompletelySeparated` of Example 8.4.4
coincides with the proximity `proxOfCompactification` of the Čech–Stone compactification `βX`
(`betaCompactification X hX`). This is the claim that the reader is left to verify. -/
theorem proxNotCompletelySeparated_eq_proxOfCompactification_beta {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    (proxNotCompletelySeparated (X := X)) = proxOfCompactification (betaCompactification X hX) := by
  have _ := hX
  funext A B
  apply propext
  show (A.Nonempty ∧ B.Nonempty ∧ ¬ CompletelySeparated A B) ↔
    (closure (stoneCechUnit '' A) ∩ closure (stoneCechUnit '' B)).Nonempty
  have hD : CompletelySeparated A B ↔ ¬ (closure (stoneCechUnit '' A) ∩ closure (stoneCechUnit '' B)).Nonempty := by
    rw [cs_iff_disjoint_closure_stoneCech, Set.not_nonempty_iff_eq_empty, disjoint_iff_inter_eq_empty]
  constructor
  · rintro ⟨_, _, h⟩
    exact not_not.mp (hD.not.mp h)
  · rintro ⟨p, hpA, hpB⟩
    exact ⟨Set.image_nonempty.mp (closure_nonempty_iff.mp ⟨p, hpA⟩),
      Set.image_nonempty.mp (closure_nonempty_iff.mp ⟨p, hpB⟩), hD.not.mpr (not_not.mpr ⟨p, hpA, hpB⟩)⟩

end Engelking
