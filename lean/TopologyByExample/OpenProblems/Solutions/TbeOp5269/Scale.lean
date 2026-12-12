/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.Separation.Regular

/-!
# A scale for a ray compactification

The functions indexed by the first uncountable ordinal stay an unbounded distance
below the identity function and are eventually separated by at least two. The
available room allows disjoint unit transitions within growing intervals of a ray.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.RayCompactification

private abbrev BelowIdentity := {f : ℕ → ℕ // ∀ k, ∀ᶠ n in atTop, f n + k ≤ n}

private def zeroBelowIdentity : BelowIdentity :=
  ⟨fun _ ↦ 0, fun k ↦ by simpa using eventually_ge_atTop k⟩

private def shiftedMax (f : ℕ → BelowIdentity) (n : ℕ) : ℕ :=
  (Finset.range (n + 1)).sup fun i ↦ min ((f i).val n + 2) (n - i)

private theorem shiftedMax_add_le (f : ℕ → BelowIdentity) (k : ℕ) :
    ∀ᶠ n in atTop, shiftedMax f n + k ≤ n := by
  have he (i : ℕ) := (f i).property (2 + k)
  have hfin : ∀ᶠ n in atTop, ∀ i ∈ Finset.range k, (f i).val n + (2 + k) ≤ n :=
    (Filter.eventually_all_finset (Finset.range k)).2 fun i _ ↦ he i
  filter_upwards [hfin, eventually_ge_atTop k] with n hn hkn
  have hs : shiftedMax f n ≤ n - k := by
    apply Finset.sup_le
    intro i _
    by_cases hi : i < k
    · exact min_le_of_left_le (by have := hn i (Finset.mem_range.2 hi); omega)
    · exact min_le_of_right_le (Nat.sub_le_sub_left (Nat.le_of_not_gt hi) n)
  omega

private theorem le_shiftedMax (f : ℕ → BelowIdentity) (i : ℕ) :
    ∀ᶠ n in atTop, (f i).val n + 2 ≤ shiftedMax f n := by
  filter_upwards [(f i).property (2 + i), eventually_ge_atTop i] with n hn hi
  have hs := Finset.le_sup (f := fun j ↦ min ((f j).val n + 2) (n - j))
    (Finset.mem_range.2 (Nat.lt_succ_of_le hi))
  rwa [min_eq_left (by omega)] at hs

private def scaleStep (a : OmegaOne) (prev : ∀ b : OmegaOne, b < a → BelowIdentity) :
    BelowIdentity := by
  classical
  exact if h : (Iio a).Nonempty then
    let f := fun n ↦ prev (OmegaOne.enumIio a n) (OmegaOne.enumIio_lt h n)
    ⟨shiftedMax f, shiftedMax_add_le f⟩
  else zeroBelowIdentity

private def fullScale (a : OmegaOne) : BelowIdentity :=
  wellFounded_lt.fix scaleStep a

/-- A family of eventually separated integer thresholds below the identity. -/
def rampThreshold (a : OmegaOne) (n : ℕ) : ℕ := (fullScale a).val n

/-- The thresholds eventually leave any fixed amount of room below the identity. -/
theorem rampThreshold_add_le (a : OmegaOne) (k : ℕ) :
    ∀ᶠ n in atTop, rampThreshold a n + k ≤ n :=
  (fullScale a).property k

/-- Two thresholds, in index order, are eventually separated by at least two. -/
theorem rampThreshold_separated {a b : OmegaOne} (h : a < b) :
    ∀ᶠ n in atTop, rampThreshold a n + 2 ≤ rampThreshold b n := by
  have hb : (Iio b).Nonempty := ⟨a, h⟩
  obtain ⟨i, hi⟩ := OmegaOne.exists_enumIio_eq h
  have hrec : fullScale b = scaleStep b (fun c _ ↦ fullScale c) :=
    wellFounded_lt.fix_eq scaleStep b
  unfold rampThreshold
  rw [hrec, scaleStep, dite_eq_left hb]
  simpa only [hi] using le_shiftedMax (fun j ↦ fullScale (OmegaOne.enumIio b j)) i

private theorem separatedNhds_of_subset_open_core {X : Type*} [TopologicalSpace X]
    {W A B : Set X} (hW : IsOpen W) [NormalSpace W] (hA : IsClosed A)
    (hB : IsClosed B) (hd : Disjoint A B) (hAW : A ⊆ W)
    {U : Set X} (hU : IsOpen U) (hAU : A ⊆ U) (hUW : closure U ⊆ W) :
    SeparatedNhds A B := by
  let f : W → X := Subtype.val
  have hf : IsOpenEmbedding f := hW.isOpenEmbedding_subtypeVal
  obtain ⟨V, V', hV, hV', hAV, hBV', hdV⟩ := normal_separation
    (hA.preimage hf.continuous) (hB.preimage hf.continuous) (hd.preimage f)
  let P := U ∩ f '' V
  have hP : IsOpen P := hU.inter (hf.isOpenMap _ hV)
  have hAP : A ⊆ P := fun x hx ↦ ⟨hAU hx, ⟨⟨x, hAW hx⟩, hAV hx, rfl⟩⟩
  have hdPB : Disjoint (closure P) B := by
    rw [Set.disjoint_left]
    intro x hxP hxB
    have hxW := hUW (closure_mono inter_subset_left hxP)
    let w : W := ⟨x, hxW⟩
    have hw : w ∈ closure V := by
      rw [hf.isInducing.closure_eq_preimage_closure_image V]
      exact closure_mono inter_subset_right hxP
    exact Set.disjoint_left.1 (hdV.closure_left hV') hw (hBV' hxB)
  exact ⟨P, (closure P)ᶜ, hP, isClosed_closure.isOpen_compl, hAP,
    hdPB.symm.subset_compl_right, disjoint_compl_right_iff_subset.2 subset_closure⟩

/-- A regular space with a normal open subspace is normal if closed sets in that subspace
can be shrunk inside it, and at least one of any two disjoint closed sets meets its
complement in a subset of a compact neighbourhood. -/
theorem normalSpace_of_open_core {X : Type*} [TopologicalSpace X] [RegularSpace X]
    {W : Set X} (hW : IsOpen W) [NormalSpace W]
    (hshrink : ∀ A : Set X, IsClosed A → A ⊆ W →
      ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ W)
    (hbounded : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      ∃ K : Set X, IsClosed K ∧ IsCompact K ∧
        (A \ W ⊆ interior K ∨ B \ W ⊆ interior K)) :
    NormalSpace X where
  normal A B hA hB hd := by
    obtain ⟨K, hK, hKc, hbound⟩ := hbounded A B hA hB hd
    have hsep {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
        (hd : Disjoint A B) (hbound : A \ W ⊆ interior K) : SeparatedNhds A B := by
      have hA' : IsClosed (A \ interior K) := hA.sdiff isOpen_interior
      have hAW : A \ interior K ⊆ W := by
        intro x hx
        by_contra h
        exact hx.2 (hbound ⟨hx.1, h⟩)
      obtain ⟨U, hU, hAU, hUW⟩ := hshrink _ hA' hAW
      have hSep₁ := SeparatedNhds.of_isCompact_isClosed
        (hKc.of_isClosed_subset (hA.inter hK) inter_subset_right) hB
        (hd.mono_left inter_subset_left)
      have hSep₂ := separatedNhds_of_subset_open_core hW hA' hB
        (hd.mono_left sdiff_subset) hAW hU hAU hUW
      refine (hSep₁.union_left hSep₂).mono ?_ Subset.rfl
      intro x hx
      by_cases hxK : x ∈ K
      · exact Or.inl ⟨hx, hxK⟩
      · exact Or.inr ⟨hx, fun hi ↦ hxK (interior_subset hi)⟩
    exact hbound.elim (hsep hA hB hd) (fun h ↦ (hsep hB hA hd.symm h).symm)

end TopologyByExample.RayCompactification
