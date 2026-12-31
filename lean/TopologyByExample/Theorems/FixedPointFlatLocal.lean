/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointFlatDisjunction
import TopologyByExample.Theorems.FixedPointFlatPrepare
import TopologyByExample.Theorems.FixedPointFlatTarget
import TopologyByExample.Theorems.FixedPointFlatSequence
import TopologyByExample.Theorems.FixedPointFlatSupport

/-!
# Local disjunction in the overlap of two charts

Construct a small disjoint target and choose mixed projections for its
displacement graph. The only multiple fibres that can occur are the
finitely many exceptional fibres at the dimension threshold. Install
the resulting coordinate changes from last to first.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m k l : ℕ} {X : Type} [MetricSpace X]
local notation "V" => (Fin m → ℝ)

/-- Separate two compacta carried by flats when the first lies entirely
inside the second chart and inside the prescribed open set. -/
theorem local_flat_disjunction (hdim : k + l < m) (hsmall : 2 * k < m)
    (hedge : 2 * k + 1 = m → FlatDisjunction X m 1 l)
    {e f : V → X} (he : IsOpenEmbedding e) (hf : IsOpenEmbedding f)
    {K L : Set V} (hk : IsCompact K) (hl : IsCompact L) (hK : OnFlats k K) (hL : OnFlats l L)
    {O : Set X} (ho : IsOpen O) (hs : e '' K ⊆ O) (hf' : e '' K ⊆ range f)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ H ∈ Isotopy.supportedIn O, (∀ t x, dist (H.map t x) x < ε) ∧
      Disjoint (H.map 1 '' (e '' K)) (f '' L) := by
  have : NeZero m := ⟨by omega⟩
  let := isCompact_iff_compactSpace.mp hk
  have hm : 0 < (m : ℝ) := by exact_mod_cast (by omega : 0 < m)
  obtain ⟨τ, hτ, ht⟩ := exists_between (div_pos hε hm)
  have hτ' : m * τ < ε := (lt_div_iff₀' hm).mp ht
  obtain ⟨a, ha, hr⟩ := flat_support he hk ho hs (half_pos hτ)
  obtain ⟨b, hb, hg, hb', hmiss⟩ := OnFlats.avoiding_displacement he hf hk hl hK hL
    hdim hf' ha
  obtain ⟨d, hd, htgt, hproj⟩ := OnFlats.choose_target_change hk hb hg hsmall
    ((hl.image hf.continuous).isClosed.isOpen_compl.preimage he.continuous) hmiss
  obtain ⟨D, hD, hD', hclose, hext⟩ := hr d hd
  let u (i : ℕ) (x : V) := addBefore (d x) (b x) i
  let p (i : ℕ) (x : K) := u i x.val
  have hp (i) : Continuous (p i) := (continuous_addBefore d.continuous hb i).comp
    continuous_subtypeVal
  have heq (i : Fin m) (x : K) (j : Fin m) (hj : j ≠ i) :
      p (i.val + 1) x j = p i x j := by
    have : j.val ≠ i.val := fun h ↦ hj (Fin.ext h)
    simp only [p, u, addBefore, show j.val < i.val + 1 ↔ j.val < i.val by omega]
  have hdiff (i : Fin m) (x : K) : dist (p (i.val + 1) x i) (p i x i) ≤ a := by
    simpa [p, u, addBefore, dist_eq_norm] using
      (norm_le_pi_norm (b x) i).trans (hb' x x.property).le
  have hstay (i : Fin m) (x : K) (y) (hy : dist y (p i x) ≤ a) : y ∈ D := by
    have hnear : dist (p i x) (d x) ≤ a := by
      rw [dist_eq_norm, pi_norm_le_iff_of_nonneg ha.le]
      intro j
      change ‖d x j + (if j.val < i.val then b x j else 0) - d x j‖ ≤ a
      rw [add_sub_cancel_left]
      split_ifs
      · exact (norm_le_pi_norm _ _).trans (hb' x x.property).le
      rw [norm_zero]
      exact ha.le
    exact hclose x x.property y ((dist_triangle y (p i x) _).trans
      ((add_le_add hy hnear).trans_eq (two_mul a).symm))
  have hbad (i : Fin m) : ∃ B : Set V, B.Finite ∧ (B = ∅ ∨ FlatDisjunction X m 1 l) ∧
      ∀ x y, (∀ j, j ≠ i → p i x j = p i y j) → x ≠ y → p (i.val + 1) x ∈ B := by
    obtain ⟨B, hB, hzero, hB'⟩ := hproj i
    refine ⟨_, hB.image (u (i.val + 1)), ?_, fun x y hxy hne ↦ ?_⟩
    · by_cases h : 2 * k + 1 = m
      · exact Or.inr (hedge h)
      exact Or.inl (by rw [hzero (by omega), image_empty])
    exact mem_image_of_mem _ (hB' x x.property y y.property hxy
      fun he' ↦ hne (Subtype.ext he'))
  have he' : IsOpenEmbedding (e ∘ d.symm) := he.comp d.symm.toHomeomorph.isOpenEmbedding
  have hfinal (x : K) : (e ∘ d.symm) (p m x) ∉ f '' L := by
    unfold p u
    rw [addBefore_all]
    exact htgt x x.property
  obtain ⟨H, hH, hm', ha'⟩ := flat_sequence he' hf hl hL hD ho hD' ha hτ hext p hp
    heq hdiff hstay hbad hfinal
  refine ⟨H, hH, fun t x ↦ (hm' t x).trans_lt hτ', Set.disjoint_left.mpr ?_⟩
  rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
  simpa only [p, u, addBefore_zero, Function.comp_apply, ContinuousLinearEquiv.symm_apply_apply]
    using ha' ⟨x, hx⟩

end TopologyByExample.FixedPointIndex
