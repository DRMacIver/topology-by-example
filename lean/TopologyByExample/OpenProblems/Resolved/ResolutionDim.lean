/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Resolution
public import TopologyByExample.OpenProblems.Resolved.ClosedUnions
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import TopologyByExample.OpenProblems.Resolved.Decomposition
import TopologyByExample.OpenProblems.Resolved.Separators
import TopologyByExample.OpenProblems.Resolved.Splits
import TopologyByExample.OpenProblems.Resolved.TopologicalGroups
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import Mathlib.Tactic

/-!
# The large inductive dimension of a space with replaced points

Let points of a compact metrizable space `B` be replaced by copies of a compact space `Y`. The
large inductive dimension of the result is finite if those of `B` and `Y` are. Disjoint closed sets
have projections which meet in a finite set, and a partition in `B` without this set gives a
partition whose projection has smaller dimension, up to a finite set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Resolution

open ClosedUnions GeneralPosition Solutions.TbeOp1242 TierS.Op0081

section Base

variable {B : Type} [TopologicalSpace B] [CompactSpace B] [MetrizableSpace B]

theorem cut_one_finite {N : Set B} (hN : N.Finite) : Cut 1 N := by
  have := Splits.cut_one_biUnion_finset (S := fun b : B ↦ ({b} : Set B)) hN.toFinset
    (fun _ _ ↦ isClosed_singleton) fun b _ ↦ Separators.cut_one_singleton b
  exact this.mono fun b hb ↦ mem_iUnion₂.2 ⟨b, hN.mem_toFinset.2 hb, rfl⟩

/-- A partition between two closed sets with finite intersection. -/
theorem exists_partition_off {d : ℕ} {C A₁ B₁ : Set B} (hC : IsClosed C) (hd : Cut (d + 1) C)
    (hA : IsClosed A₁) (hB : IsClosed B₁) (hN : (A₁ ∩ B₁).Finite) :
    ∃ P Q : Set B, IsClosed P ∧ IsClosed Q ∧ C ⊆ P ∪ Q ∧ A₁ ∩ B₁ ⊆ P ∩ Q ∧ P ∩ B₁ ⊆ A₁ ∩ B₁ ∧
      Q ∩ A₁ ⊆ A₁ ∩ B₁ ∧ (d = 0 → C ∩ (P ∩ Q) ⊆ A₁ ∩ B₁) ∧
      ∀ e, d = e + 1 → Cut (e + 1) (C ∩ (P ∩ Q)) := by
  let _ := metrizableSpaceMetric B
  have : CompactSpace C := isCompact_iff_compactSpace.1 hC.isCompact
  let N := A₁ ∩ B₁
  let R : Set B := C \ N
  obtain ⟨f, hf, hfS⟩ := Decomposition.exists_embedding ((cut_iff_covering hC).1 hd)
  let i : R → C := fun x ↦ ⟨x.val, x.property.1⟩
  have hi : IsEmbedding i := IsEmbedding.inclusion sdiff_subset
  have hR : LargeInductiveDimLe d R := Decomposition.largeInductiveDimLe_of_embedding
    (hf.isEmbedding.comp hi) fun S q x hS ↦ hfS S q (i x) hS
  let F : Set R := Subtype.val ⁻¹' A₁
  let U : Set R := Subtype.val ⁻¹' B₁ᶜ
  have hF : IsClosed F := hA.preimage continuous_subtypeVal
  have hU : IsOpen U := hB.isOpen_compl.preimage continuous_subtypeVal
  have hFU : F ⊆ U := fun x hx hx' ↦ x.property.2 ⟨hx, hx'⟩
  obtain ⟨U', hU', hFU', hUU⟩ := normal_exists_closure_subset hF hU hFU
  obtain ⟨V, hV, hFV, hVU, hfr0, hfr⟩ : ∃ V : Set R, IsOpen V ∧ F ⊆ V ∧ V ⊆ U' ∧
      (d = 0 → frontier V = ∅) ∧ ∀ e, d = e + 1 → LargeInductiveDimLe e (frontier V) := by
    cases d with
    | zero =>
      obtain ⟨V, h1, h2, h3, h4⟩ := hR F U' hF hU' hFU'
      exact ⟨V, h1, h2, h3, fun _ ↦ h4, fun e he ↦ by omega⟩
    | succ d =>
      obtain ⟨V, h1, h2, h3, h4⟩ := hR F U' hF hU' hFU'
      exact ⟨V, h1, h2, h3, fun h ↦ by omega, fun e he ↦ by
        obtain rfl : d = e := by omega
        exact h4⟩
  have hVcl : closure V ⊆ U := (closure_mono hVU).trans hUU
  have hNc : IsClosed N := hN.isClosed
  let P := closure (Subtype.val '' V) ∪ N
  let Q := closure (Subtype.val '' Vᶜ) ∪ N
  have hcl : ∀ (W : Set R) (x : R), x.val ∈ closure (Subtype.val '' W) → x ∈ closure W :=
    fun W x hx ↦ closure_subtype.2 hx
  have hclC : ∀ W : Set R, closure (Subtype.val '' W) ⊆ C := fun W ↦
    closure_minimal (by rintro _ ⟨x, -, rfl⟩; exact x.property.1) hC
  have hPQ : ∀ x ∈ P ∩ Q, x ∉ N → ∃ hx : x ∈ R, (⟨x, hx⟩ : R) ∈ frontier V := by
    rintro x ⟨hxP, hxQ⟩ hxN
    have h1 := hxP.resolve_right hxN
    have hx : x ∈ R := ⟨hclC V h1, hxN⟩
    exact ⟨hx, by
      rw [frontier_eq_closure_inter_closure]
      exact ⟨hcl V ⟨x, hx⟩ h1, hcl Vᶜ ⟨x, hx⟩ (hxQ.resolve_right hxN)⟩⟩
  refine ⟨P, Q, isClosed_closure.union hNc, isClosed_closure.union hNc, fun x hx ↦ ?_,
    fun x hx ↦ ⟨Or.inr hx, Or.inr hx⟩, ?_, ?_, fun h0 x hx ↦ ?_, fun e he ↦ ?_⟩
  · by_cases hxN : x ∈ N
    · exact Or.inl (Or.inr hxN)
    by_cases hxV : (⟨x, hx, hxN⟩ : R) ∈ V
    · exact Or.inl (Or.inl (subset_closure ⟨_, hxV, rfl⟩))
    · exact Or.inr (Or.inl (subset_closure ⟨_, hxV, rfl⟩))
  · rintro x ⟨hxP, hxB⟩
    by_contra hxN
    have h1 := hxP.resolve_right hxN
    exact hVcl (hcl V ⟨x, hclC V h1, hxN⟩ h1) hxB
  · rintro x ⟨hxQ, hxA⟩
    by_contra hxN
    have h1 := hxQ.resolve_right hxN
    have h2 := hcl Vᶜ ⟨x, hclC _ h1, hxN⟩ h1
    rw [hV.isClosed_compl.closure_eq] at h2
    exact h2 (hFV hxA)
  · by_contra hxN
    obtain ⟨h1, h2⟩ := hPQ x hx.2 hxN
    rw [hfr0 h0] at h2
    exact h2
  · have hM : IsClosed (C ∩ (P ∩ Q)) :=
      hC.inter ((isClosed_closure.union hNc).inter (isClosed_closure.union hNc))
    obtain ⟨G, hG, hGN, hGU, -⟩ := hNc.isOpen_compl.exists_iUnion_isClosed
    have hsm := smallInductiveDimLe_of_largeInductiveDimLe (hfr e he)
    refine cut_of_iUnion hM (F := fun n ↦ Nat.casesOn n N fun n ↦ C ∩ (P ∩ Q) ∩ G n) ?_ ?_ ?_
    · rintro (_ | n)
      exacts [hNc, hM.inter (hG n)]
    · rintro (_ | n)
      · exact cut_le (Nat.succ_le_succ (Nat.zero_le e)) (cut_one_finite hN)
      · refine (cut_iff_small (hM.inter (hG n))).2 ?_
        have h3 : ∀ x : ↥(C ∩ (P ∩ Q) ∩ G n), ∃ hx : x.val ∈ R, (⟨x.val, hx⟩ : R) ∈ frontier V :=
          fun x ↦ hPQ x.val x.property.1.2 (hGN n x.property.2)
        let g : ↥(C ∩ (P ∩ Q) ∩ G n) → frontier V :=
          fun x ↦ ⟨⟨x.val, (h3 x).choose⟩, (h3 x).choose_spec⟩
        have hg : IsEmbedding g := by
          refine IsEmbedding.of_comp (g := fun y : frontier V ↦ y.val.val) ?_ (by fun_prop) ?_
          · exact (continuous_subtypeVal.subtype_mk _).subtype_mk _
          · exact IsEmbedding.subtypeVal
        exact smallInductiveDimLe_of_embedding hg hsm
    · intro x hx
      by_cases hxN : x ∈ N
      · exact mem_iUnion.2 ⟨0, hxN⟩
      · obtain ⟨n, hn⟩ := mem_iUnion.1 (hGU.ge hxN)
        exact mem_iUnion.2 ⟨n + 1, hx, hn⟩

end Base

variable {B Y T : Type} {x : T → B} {h : T → B → Y} [TopologicalSpace B] [TopologicalSpace Y]
  [CompactSpace B] [MetrizableSpace B] [CompactSpace Y] [T2Space Y]

theorem cut_fibre (hx : Function.Injective x) (hh : ∀ t, ContinuousOn (h t) {x t}ᶜ) {k : ℕ}
    (hk : Cut (k + 1) (univ : Set Y)) (b : B) :
    Cut (k + 1) (proj ⁻¹' {b} : Set (Res x h)) := by
  have := compactSpace hh
  by_cases hb : ∃ t, b = x t
  · obtain ⟨t, rfl⟩ := hb
    exact (Splits.cut_image (isClosedEmbedding_fib t) hk).mono fun z hz ↦
      ⟨coord t z, mem_univ _, (eq_fib hx hz).symm⟩
  · push Not at hb
    refine (cut_le (Nat.succ_le_succ (Nat.zero_le k))
      ((Splits.cut_one_iff (isClosed_singleton (x := sec x h b))).2
        isTotallyDisconnected_singleton)).mono fun z hz ↦ ?_
    have hz' : proj z = b := hz
    rw [mem_singleton_iff, eq_sec (z := z) fun t ↦ hz' ▸ hb t, hz']

theorem cut_finite_fibres (hx : Function.Injective x) (hh : ∀ t, ContinuousOn (h t) {x t}ᶜ)
    {k : ℕ} (hk : Cut (k + 1) (univ : Set Y)) (N : Finset B) :
    Cut (k + 1) (proj ⁻¹' (N : Set B) : Set (Res x h)) := by
  classical
  induction N using Finset.induction_on with
  | empty => exact cut_le (Nat.zero_le _) (by simp [Cut])
  | insert b N hb ih =>
    rw [Finset.coe_insert, insert_eq, preimage_union]
    exact (cut_fibre hx hh hk b).disjoint_union ih (isClosed_singleton.preimage continuous_proj)
      (N.finite_toSet.isClosed.preimage continuous_proj)
      ((disjoint_singleton_left.2 hb).preimage _)

/-- The step of the induction. -/
theorem exists_step (hh : ∀ t, ContinuousOn (h t) {x t}ᶜ) {d : ℕ} {S : Set (Res x h)}
    (hS : IsClosed S) (hd : Cut (d + 1) (proj '' S)) {A A' : Set (Res x h)} (hA : IsClosed A)
    (hA' : IsClosed A') (hAA : Disjoint A A') :
    ∃ P Q : Set (Res x h), IsClosed P ∧ IsClosed Q ∧ S ⊆ P ∪ Q ∧ Disjoint P A' ∧ Disjoint Q A ∧
      (d = 0 → ∃ N : Finset B, S ∩ (P ∩ Q) ⊆ proj ⁻¹' N) ∧
      ∀ e, d = e + 1 → Cut (e + 1) (proj '' (S ∩ (P ∩ Q))) := by
  have := compactSpace hh
  obtain ⟨u, hu0, hu1, -⟩ := exists_continuous_zero_one_of_isClosed hA hA' hAA
  have hE : IsClosed {z | u z ≤ 1 / 3} := isClosed_le u.continuous continuous_const
  have hE' : IsClosed {z | 2 / 3 ≤ u z} := isClosed_le continuous_const u.continuous
  have hcl : ∀ {W : Set (Res x h)}, IsClosed W → IsClosed (proj '' W) := fun hW ↦
    (hW.isCompact.image continuous_proj).isClosed
  have hN := finite_inter hh hE hE' (disjoint_left.2 fun z (h1 : u z ≤ 1 / 3)
    (h2 : 2 / 3 ≤ u z) ↦ by linarith)
  obtain ⟨P, Q, hP, hQ, hPQ, hNPQ, hPB, hQA, h0, h1⟩ :=
    exists_partition_off (hcl hS) hd (hcl hE) (hcl hE') hN
  have hsub : proj '' (S ∩ ((proj ⁻¹' P ∩ {z | u z ≤ 2 / 3}) ∩ (proj ⁻¹' Q ∩ {z | 1 / 3 ≤ u z}))) ⊆
      proj '' S ∩ (P ∩ Q) := by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨mem_image_of_mem _ hz.1, hz.2.1.1, hz.2.2.1⟩
  refine ⟨proj ⁻¹' P ∩ {z | u z ≤ 2 / 3}, proj ⁻¹' Q ∩ {z | 1 / 3 ≤ u z},
    (hP.preimage continuous_proj).inter (isClosed_le u.continuous continuous_const),
    (hQ.preimage continuous_proj).inter (isClosed_le continuous_const u.continuous),
    fun z hz ↦ ?_, ?_, ?_, fun hd0 ↦ ⟨hN.toFinset, fun z hz ↦ ?_⟩, fun e he ↦
      (h1 e he).mono hsub⟩
  · by_cases hzN : proj z ∈ proj '' {z | u z ≤ 1 / 3} ∩ proj '' {z | 2 / 3 ≤ u z}
    · rcases le_total (u z) (2 / 3) with h | h
      · exact Or.inl ⟨(hNPQ hzN).1, h⟩
      · exact Or.inr ⟨(hNPQ hzN).2, (by norm_num : (1 / 3 : ℝ) ≤ 2 / 3).trans h⟩
    · rcases hPQ (mem_image_of_mem _ hz) with h | h
      · have h2 : u z ≤ 2 / 3 := le_of_not_ge fun h' ↦ hzN (hPB ⟨h, z, h', rfl⟩)
        exact Or.inl ⟨h, h2⟩
      · have h2 : 1 / 3 ≤ u z := le_of_not_ge fun h' ↦ hzN (hQA ⟨h, z, h', rfl⟩)
        exact Or.inr ⟨h, h2⟩
  · refine disjoint_left.2 fun z hz hz' ↦ ?_
    have h2 : u z ≤ 2 / 3 := hz.2
    rw [show u z = 1 from hu1 hz'] at h2
    norm_num at h2
  · refine disjoint_left.2 fun z hz hz' ↦ ?_
    have h2 : 1 / 3 ≤ u z := hz.2
    rw [show u z = 0 from hu0 hz'] at h2
    norm_num at h2
  · rw [hN.coe_toFinset]
    exact h0 hd0 (hsub (mem_image_of_mem _ hz))

/-- The dimension is bounded in terms of the projection. -/
theorem cut_of_proj (hx : Function.Injective x) (hh : ∀ t, ContinuousOn (h t) {x t}ᶜ) {k : ℕ}
    (hk : Cut (k + 1) (univ : Set Y)) (d : ℕ) : ∀ {S : Set (Res x h)}, IsClosed S →
      Cut (d + 1) (proj '' S) → Cut (k + 1 + d + 1) S := by
  induction d with
  | zero =>
    intro S hS hd A A' hA hA' hAA
    obtain ⟨P, Q, hP, hQ, hPQ, hPB, hQA, h1, -⟩ := exists_step hh hS hd hA hA' hAA
    obtain ⟨N, hN⟩ := h1 rfl
    exact ⟨P, Q, hP, hQ, hPQ, hPB, hQA, (cut_finite_fibres hx hh hk N).mono hN⟩
  | succ d ih =>
    intro S hS hd A A' hA hA' hAA
    obtain ⟨P, Q, hP, hQ, hPQ, hPB, hQA, -, h1⟩ := exists_step hh hS hd hA hA' hAA
    exact ⟨P, Q, hP, hQ, hPQ, hPB, hQA, ih (hS.inter (hP.inter hQ)) (h1 d rfl)⟩

end TopologyByExample.OpenProblems.Resolved.Resolution
