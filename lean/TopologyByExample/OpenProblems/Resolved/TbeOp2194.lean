/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Operators.IliadisAbsolute

/-!
# An infinite extremally disconnected compactum of constant character, in ZFC

The witness is the absolute (Gleason cover) of the Cantor cube `2^ℝ`.

* The cube is separable, and a regular open set is determined by its trace on a dense set, so
  there are at most `𝔠` regular open sets. This bounds the character of every point by `𝔠`.
* Every nonempty open set of the cube restricts only finitely many coordinates on some box inside
  it. Hence fewer than `𝔠` open sets leave a coordinate `i` free on all of these boxes, and no
  member of such a family lies over the half of the cube which fixes `i`. So no point of the
  absolute has a local base of size less than `𝔠`.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Cardinal Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2194

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.IliadisAbsolute

/-- The Cantor cube of weight continuum. -/
private abbrev Cube : Type := ℝ → Bool

/-- The indicator of a finite union of open intervals with rational end points. -/
private noncomputable def code (s : Finset (ℚ × ℚ)) : Cube := by
  classical
  exact fun x ↦ decide (∃ p ∈ s, (p.1 : ℝ) < x ∧ x < p.2)

private theorem denseRange_code : DenseRange code := by
  classical
  refine dense_iff_inter_open.mpr fun U hU ⟨z, hz⟩ ↦ ?_
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hU z hz
  have h : ∀ x : ℝ, ∃ p : ℚ × ℚ, ((p.1 : ℝ) < x ∧ x < p.2) ∧
      ∀ y ∈ I, (p.1 : ℝ) < y → y < p.2 → y = x := by
    intro x
    have ho : IsOpen ((↑(I.erase x) : Set ℝ)ᶜ) := (I.erase x).finite_toSet.isClosed.isOpen_compl
    obtain ⟨l, r, hx, hlr⟩ := mem_nhds_iff_exists_Ioo_subset.mp
      (ho.mem_nhds (show x ∈ (↑(I.erase x) : Set ℝ)ᶜ by simp))
    obtain ⟨p, hlp, hpx⟩ := exists_rat_btwn hx.1
    obtain ⟨q, hxq, hqr⟩ := exists_rat_btwn hx.2
    refine ⟨(p, q), ⟨hpx, hxq⟩, fun y hy hpy hyq ↦ ?_⟩
    by_contra hne
    exact hlr ⟨hlp.trans hpy, hyq.trans hqr⟩ (Finset.mem_coe.mpr (Finset.mem_erase.mpr ⟨hne, hy⟩))
  choose p hp hsep using h
  let s := (I.filter fun x ↦ z x = true).image p
  refine ⟨code s, hsub fun x hx ↦ ?_, mem_range_self s⟩
  have hcx : code s x = z x := by
    have hiff : (∃ q ∈ s, (q.1 : ℝ) < x ∧ x < q.2) ↔ z x = true := by
      constructor
      · rintro ⟨q, hq, h1, h2⟩
        obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hq
        obtain rfl := hsep w x hx h1 h2
        exact (Finset.mem_filter.mp hw).2
      · intro hzx
        exact ⟨p x, Finset.mem_image_of_mem p (Finset.mem_filter.mpr ⟨hx, hzx⟩), hp x⟩
    rw [Bool.eq_iff_iff, ← hiff]
    simp [code]
  rw [hcx]
  exact (hu x hx).2

private theorem mk_ro_le : #(RO Cube) ≤ 𝔠 := by
  let f : RO Cube → Set (Finset (ℚ × ℚ)) := fun a ↦ code ⁻¹' a.val
  have key : ∀ a : RO Cube, closure (a.val ∩ range code) = closure a.val := fun a ↦
    (closure_mono inter_subset_left).antisymm (closure_minimal
      (denseRange_code.open_subset_closure_inter a.property.isOpen) isClosed_closure)
  have hf : Injective f := by
    intro a b hab
    have h : a.val ∩ range code = b.val ∩ range code := by
      rw [← image_preimage_eq_inter_range, ← image_preimage_eq_inter_range]
      exact congrArg (code '' ·) hab
    have hc : closure a.val = closure b.val := by rw [← key a, ← key b, h]
    apply Subtype.ext
    rw [← a.property, ← b.property, hc]
  refine (mk_le_of_injective hf).trans ?_
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero mk_le_aleph0

private theorem character_eq (x : Space Cube) : topCharacterAt (Space Cube) x = 𝔠 := by
  have base := isTopologicalBasis_preimage_clopen (Y := Cube)
  refine le_antisymm ?_ ?_
  · let B : Set (Set (Space Cube)) :=
      {U | U ∈ range (fun a : RO Cube ↦ toStone ⁻¹' clopen a) ∧ x ∈ U}
    refine le_trans (b := #B) (csInf_le' ⟨B, ?_, ?_, rfl⟩) ?_
    · intro U hU
      obtain ⟨hr, hxU⟩ : U ∈ range (fun a : RO Cube ↦ toStone ⁻¹' clopen a) ∧ x ∈ U := hU
      exact ⟨base.isOpen hr, hxU⟩
    · intro U hU hx
      obtain ⟨V, hV, hxV, hVU⟩ := base.exists_subset_of_mem_open hx hU
      exact ⟨V, ⟨hV, hxV⟩, hVU⟩
    · have hsub : B ⊆ range (fun a : RO Cube ↦ toStone ⁻¹' clopen a) := sep_subset _ _
      exact (mk_le_mk_of_subset hsub).trans (mk_range_le.trans mk_ro_le)
  · refine le_csInf ?_ ?_
    · exact ⟨_, {U | IsOpen U ∧ x ∈ U}, fun U hU ↦ hU,
        fun U hU hx ↦ ⟨U, ⟨hU, hx⟩, Subset.rfl⟩, rfl⟩
    rintro κ ⟨B, hB, hbase, rfl⟩
    by_contra! hlt
    have box : ∀ V : B, ∃ I : Finset ℝ, ∀ i ∉ I, ∀ b : Bool,
        ¬ (V : Set (Space Cube)) ⊆ proj ⁻¹' {z : Cube | z i = b} := by
      rintro ⟨V, hV⟩
      obtain ⟨_, ⟨a, rfl⟩, hxa, haV⟩ :=
        base.exists_subset_of_mem_open (hB V hV).2 (hB V hV).1
      obtain ⟨z, hz⟩ := (preimage_clopen_nonempty_iff a).mp ⟨x, hxa⟩
      obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp a.property.isOpen z hz
      refine ⟨I, fun i hi b hVb ↦ ?_⟩
      have hab : ∀ w ∈ a.val, w i = b := by
        intro w hw
        obtain ⟨q, rfl⟩ := proj_surjective w
        exact hVb (haV (preimage_proj_subset_preimage_clopen a hw))
      have hw : update z i (!b) ∈ a.val := by
        refine hsub fun j hj ↦ ?_
        rw [update_of_ne (ne_of_mem_of_not_mem (Finset.mem_coe.mp hj) hi)]
        exact (hu j hj).2
      have := hab _ hw
      rw [update_self] at this
      cases b <;> simp at this
    choose I hI using box
    have hsmall : #(⋃ V : B, (I V : Set ℝ)) < 𝔠 := by
      refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_le_continuum hlt ?_)
      exact (ciSup_le' fun V ↦ (I V).finite_toSet.lt_aleph0.le).trans_lt aleph0_lt_continuum
    obtain ⟨i, hi⟩ : ∃ i : ℝ, i ∉ ⋃ V : B, (I V : Set ℝ) := by
      by_contra! h
      rw [eq_univ_of_forall h, mk_univ, mk_real] at hsmall
      exact hsmall.false
    have hopen : IsOpen {z : Cube | z i = proj x i} :=
      (isOpen_discrete {proj x i}).preimage (continuous_apply (A := fun _ : ℝ ↦ Bool) i)
    obtain ⟨V, hV, hVsub⟩ := hbase _ (hopen.preimage continuous_proj) rfl
    exact hI ⟨V, hV⟩ i (fun h ↦ hi (mem_iUnion.mpr ⟨⟨V, hV⟩, h⟩)) _ hVsub

/-- TBE-OP-2194: there is, in ZFC, an infinite extremally disconnected compact Hausdorff space in
which all points have the same character. -/
theorem proved :
    PearlTopologyProceedings2.ArhangelskiiS33InfiniteCompactEdConstantCharacter := by
  have : CompactSpace (Space Cube) := by
    constructor
    simpa only [preimage_univ] using isCompact_preimage_proj (Y := Cube) isCompact_univ
  have : ExtremallyDisconnected (Space Cube) := extremallyDisconnected
  have : Infinite (Space Cube) := Infinite.of_surjective _ (proj_surjective (Y := Cube))
  exact ⟨Space Cube, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    fun x y ↦ (character_eq x).trans (character_eq y).symm⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp2194
