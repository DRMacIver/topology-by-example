import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_2.I3_2_9
import Engelking.Ch3.S3_4.I3_4_12
open Set Topology
universe u

namespace Engelking

-- LOCAL DEF: the book's `Ξ(f) = sup_{x ∈ C} f(x)` is not in the glossary.
/-- Engelking 3.4.14. Auxiliary construction: for a subset `C` of a space `X` and a continuous
map `f : X → I`, the number `sup_{x ∈ C} f(x)`, taken in `ℝ` and read as an element of `I`.
The supremum over the empty set is `0`, as the least element of `I`. -/
noncomputable def supOnSubset {X : Type u} [TopologicalSpace X] (C : Set X)
    (f : C(X, unitInterval)) : unitInterval :=
  ⟨sSup ((fun x => (f x : ℝ)) '' C),
    Real.sSup_nonneg (by rintro _ ⟨x, -, rfl⟩; exact (f x).2.1),
    Real.sSup_le (by rintro _ ⟨x, -, rfl⟩; exact (f x).2.2) zero_le_one⟩

/-- The real value of `supOnSubset` is the supremum in `ℝ`. -/
private theorem val_supOnSubset {X : Type u} [TopologicalSpace X] (C : Set X)
    (f : C(X, unitInterval)) :
    ((supOnSubset C f : unitInterval) : ℝ) = sSup ((fun x => (f x : ℝ)) '' C) :=
  rfl

/-- The values of a map `f : X → I` are bounded above by `1`. -/
private theorem bddAbove_image_unitInterval {X : Type u} [TopologicalSpace X] (C : Set X)
    (f : C(X, unitInterval)) : BddAbove ((fun x => (f x : ℝ)) '' C) :=
  ⟨1, by rintro _ ⟨x, -, rfl⟩; exact (f x).2.2⟩

/-- Engelking 3.4.14 (step 1). The set of `f` with `sup_{x ∈ C} f(x) > a` is open. It is the
complement of `M(C, A)` with `A = {y ≤ a}`, which is closed by Lemma 3.4.12. -/
private theorem isOpen_lt_supOnSubset {X : Type u} [TopologicalSpace X] (C : Set X) (a : ℝ) :
    IsOpen {f : C(X, unitInterval) | a < ((supOnSubset C f : unitInterval) : ℝ)} := by
  rcases lt_or_ge a 0 with ha | ha
  · -- every value of `supOnSubset` is nonnegative, so the set is everything
    have e : {f : C(X, unitInterval) | a < ((supOnSubset C f : unitInterval) : ℝ)} = univ :=
      eq_univ_of_forall fun f => lt_of_lt_of_le ha (supOnSubset C f).2.1
    rw [e]
    exact isOpen_univ
  · let A : Set unitInterval := {y | (y : ℝ) ≤ a}
    have hA : IsClosed A := isClosed_le continuous_subtype_val continuous_const
    have e : {f : C(X, unitInterval) | a < ((supOnSubset C f : unitInterval) : ℝ)} =
        (Mset C A)ᶜ := by
      ext f
      have hsup : a < sSup ((fun x => (f x : ℝ)) '' C) ↔ ∃ x ∈ C, a < (f x : ℝ) := by
        constructor
        · intro h
          have hne : ((fun x => (f x : ℝ)) '' C).Nonempty := by
            rcases eq_empty_or_nonempty ((fun x => (f x : ℝ)) '' C) with h0 | h0
            · rw [h0, Real.sSup_empty] at h
              linarith
            · exact h0
          obtain ⟨_, ⟨x, hx, rfl⟩, hlt⟩ := exists_lt_of_lt_csSup hne h
          exact ⟨x, hx, hlt⟩
        · rintro ⟨x, hx, hlt⟩
          exact lt_of_lt_of_le hlt (le_csSup (bddAbove_image_unitInterval C f) ⟨x, hx, rfl⟩)
      rw [mem_ofPred_eq, val_supOnSubset, hsup, mem_compl_iff, mem_Mset_iff]
      simp only [A, mem_ofPred_eq]
      push Not
      rfl
    rw [e]
    exact (isClosed_Mset_compactOpen C hA).isOpen_compl

/-- Engelking 3.4.14 (step 2). For a compact `C`, the set of `f` with `sup_{x ∈ C} f(x) < b` is
open: it is `M(C, U)` with `U = {y < b}` open, which is open by the compact-open topology. -/
private theorem isOpen_supOnSubset_lt {X : Type u} [TopologicalSpace X] {C : Set X}
    (hC : IsCompact C) (b : ℝ) :
    IsOpen {f : C(X, unitInterval) | ((supOnSubset C f : unitInterval) : ℝ) < b} := by
  rcases le_or_gt b 0 with hb | hb
  · -- values are nonnegative, so no value is below a nonpositive `b`
    have e : {f : C(X, unitInterval) | ((supOnSubset C f : unitInterval) : ℝ) < b} = ∅ := by
      ext f
      simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_lt]
      exact le_trans hb (supOnSubset C f).2.1
    rw [e]
    exact isOpen_empty
  · let U : Set unitInterval := {y | (y : ℝ) < b}
    have hU : IsOpen U := isOpen_lt continuous_subtype_val continuous_const
    have e : {f : C(X, unitInterval) | ((supOnSubset C f : unitInterval) : ℝ) < b} =
        Mset C U := by
      ext f
      rw [mem_ofPred_eq, val_supOnSubset, mem_Mset_iff]
      constructor
      · intro h x hx
        show ((f x : unitInterval) : ℝ) < b
        exact lt_of_le_of_lt (le_csSup (bddAbove_image_unitInterval C f) ⟨x, hx, rfl⟩) h
      · intro h
        rcases eq_empty_or_nonempty C with hC0 | hCne
        · rw [image_eq_empty.2 hC0, Real.sSup_empty]
          exact hb
        · have hcont : Continuous (fun x => ((f x : unitInterval) : ℝ)) :=
            continuous_subtype_val.comp f.continuous
          -- the supremum is attained on the compact set `C`
          obtain ⟨x, hx, hxeq⟩ := (hC.image hcont).sSup_mem (hCne.image _)
          rw [← hxeq]
          exact h x hx
    rw [e]
    exact isOpen_Mset_of_compact hC hU

/-- Engelking 3.4.14. The map `f ↦ sup_{x ∈ C} f(x)` from `I^X` to `I`, for a compact subspace `C`
of a space `X` (compact in Engelking's sense, so Hausdorff as well), is continuous for the
compact-open topology on `I^X`. -/
theorem supOnSubset_continuous_compactOpen {X : Type u} [TopologicalSpace X] {C : Set X}
    (hC : IsCompactSpace ↥C) : Continuous (supOnSubset C : C(X, unitInterval) → unitInterval) := by
  have hK : IsCompact C := isCompact_iff_compactSpace.2 ((isCompactSpace_iff.1 hC).2)
  -- continuity of the real-valued supremum, checked on the open rays `(a, ∞)` and `(-∞, b)`
  have hΦ : Continuous (fun f : C(X, unitInterval) => sSup ((fun x => (f x : ℝ)) '' C)) := by
    refine continuous_iff_continuousAt.2 fun g => tendsto_order.2 ⟨fun a ha => ?_, fun b hb => ?_⟩
    · exact (isOpen_lt_supOnSubset C a).mem_nhds ha
    · exact (isOpen_supOnSubset_lt hK b).mem_nhds hb
  exact hΦ.subtype_mk (fun f => (supOnSubset C f).2)

end Engelking
