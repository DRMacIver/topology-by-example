/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.RingSchedule

/-!
# A binary split protecting all previous guesses

Infinitely many rings receive each color. Far from the center the color is already
determined by finitely many coordinates. At the center use a sufficiently late ring
of the desired color addressing the earlier guess in question.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube.Binary

open TransitiveModel
open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Γ α r B p e c L : ZFSet.{u}}

/-- Use a set and its complement as arbitrarily late choices of either bit. -/
def TwoColors (L : ZFSet.{u}) : Prop :=
  L ⊆ ZFSet.omega ∧ ∀ (b : Prop) (P : ZFSet.{u} → Prop), OnTail ZFSet.omega P →
    ∃ i ∈ ZFSet.omega, (i ∈ L ↔ b) ∧ P i

theorem exists_twoColors (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ L ∈ M, TwoColors L := by
  obtain ⟨L, hL, R, -, hl, hr, hdis, hli, hri⟩ :=
    exists_disjoint_infinite_split (omega_mem (M := M)) isInfinite_omega
  refine ⟨L, hL, hl, fun b P hp ↦ ?_⟩
  by_cases hb : b
  · obtain ⟨i, hi, h⟩ := (hp.of_almostSubset (AlmostSubset.of_subset hl) hl).exists hli
    exact ⟨i, hl hi, iff_of_true hi hb, h⟩
  · obtain ⟨i, hi, h⟩ := (hp.of_almostSubset (AlmostSubset.of_subset hr) hr).exists hri
    refine ⟨i, hr hi, iff_of_false (fun hi' ↦ ?_) hb, h⟩
    exact ZFSet.notMem_empty i (hdis ▸ ZFSet.mem_inter.mpr ⟨hi', hi⟩)

/-- Data for the coloring, independent of the choice of positive rings. -/
structure Schedule (M : Set ZFSet.{u}) [TransitiveModel M] (Γ α r B p e c : ZFSet.{u}) : Prop where
  inj : IsInjection α ZFSet.omega e
  cuts : CutPoints c
  next : ∀ i ∈ ZFSet.omega, NextCut M Γ α r B p e (apply c i) (apply c (insert i i))

/-- Both colors occur arbitrarily late among the selected rows. -/
theorem Schedule.splits (s : Schedule M Γ α r B p e c) (hb : B ⊆ ZFSet.omega)
    (hL : TwoColors L) : Splits B (colored α r e p c L) := by
  intro k hk
  have hex (b : Prop) : ∃ n ∈ B, k ∈ n ∧ (n ∈ colored α r e p c L ↔ b) := by
    obtain ⟨i, hi, hbi, hki⟩ := hL.2 b (fun i ↦ k ∈ i) ⟨k, hk, fun _ _ h ↦ h⟩
    obtain ⟨n, hn, hin, hr⟩ := (s.next i hi).2.1
    exact ⟨n, hn, (isOrdinal_omega.mem (hb hn)).mem_trans (s.cuts.le hi hki) hin,
      (hr.colored_iff s.cuts hL.1 hi (hb hn)).trans hbi⟩
  obtain ⟨n, hn, hkn, h₁⟩ := hex True
  obtain ⟨m, hm, hkm, h₂⟩ := hex False
  exact ⟨⟨n, hn, hkn, h₁.mpr trivial⟩, m, hm, hkm, h₂.mp⟩

/-- Each earlier stage is addressed on a tail. -/
private theorem onTail_active (he : IsInjection α ZFSet.omega e) {δ : ZFSet.{u}}
    (hδ : δ ∈ insert α α) :
    OnTail ZFSet.omega fun m ↦ δ ∈ insert α (segment α e m) := by
  rcases ZFSet.mem_insert_iff.mp hδ with rfl | h
  · exact ⟨_, ZFSet.omega_zero, fun _ _ _ ↦ ZFSet.mem_insert _ _⟩
  · exact (onTail_mem_segment he h).mono fun _ _ h ↦ ZFSet.mem_insert_of_mem _ h

/-- The coloring keeps all required finite pattern witnesses. -/
theorem Schedule.preserves (s : Schedule M Γ α r B p e c) (hα : α ∈ M) (ho : α.IsOrdinal)
    (hL : TwoColors L) : Preserves M Γ α r (colored α r e p c L) := by
  intro δ hδ x _ hx hcomp E hE
  by_cases h : Agrees α x p
  · have hδM := trans (insert_mem hα hα) hδ
    have hs := subset_of_stage ho hδ
    have hp := hx.of_agrees hδM hα hs h
    have ht := (onTail_active s.inj hδ).and (onTail_subset_segment hα s.inj hE) subset_rfl
    obtain ⟨i, hi, hbit, hδ', hE'⟩ := hL.2 (α ∈ x) _ (s.cuts.onTail ht)
    obtain ⟨F, hF, G, hG, hm, hr⟩ := (s.next i hi).2.2 δ hδ' hp
    refine ⟨F, hF, G, hG, hm.of_agrees (h.symm.mono fun _ hj ↦
      hs (subset_of_mem_finSubsetsIn hδM hF hj)), fun n hn hnf ↦ ?_⟩
    have hring := hr n hn hnf
    exact ⟨(hring.1.mono hE').trans (h.symm.mono (subset_of_mem_finSubsetsIn hα hE)),
      (hring.colored_iff s.cuts hL.1 hi hn).trans hbit⟩
  · obtain ⟨T, hT, ht⟩ := exists_color_support hα s.inj s.cuts hL.1 h hcomp
    obtain ⟨F, hF, G, hG, hm, hr⟩ := hx _ (union_mem_finSubsetsIn hα hE hT)
    refine ⟨F, hF, G, hG, hm, fun n hn hnf ↦ ?_⟩
    have hn' := hr n hn hnf
    exact ⟨hn'.mono (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)),
      ht n hn (hn'.mono fun _ h ↦ ZFSet.mem_union.mpr (.inr h))⟩

end TopologyByExample.Forcing.InternalCube.Binary
