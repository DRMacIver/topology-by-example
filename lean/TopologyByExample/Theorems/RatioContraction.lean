/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RatioBlocks
public import Mathlib.Topology.Homotopy.Contractible
import all TopologyByExample.Theorems.BlockContraction
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Contracting compact subsets of words with bounded ratios

Finitely many tests suffice to cover a compact set, so the words in it
use only finitely many labels. At a sufficiently high level all ratios
among these labels and the identity are allowed. The contraction of
ordinary block words at that level thus stays in the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology
open scoped unitInterval

namespace TopologyByExample.RatioBlocks

variable {G : Type*} [Group G] [Countable G] {K : Set (Total G)}

/-- Only finitely many labels occur in all the words of a compact set together. -/
public theorem finite_labels (hk : IsCompact K) :
    (⋃ x ∈ K, labels x.val.val).Finite := by
  let U (p : ℕ × ℕ × G) := slice p.1 p.2.1 p.2.2
  have cover : K ⊆ ⋃ p, U p := by
    intro x _
    obtain ⟨m, hm⟩ := x.val.property
    obtain ⟨i, a, ha⟩ := hm.after m le_rfl
    exact mem_iUnion.mpr ⟨(m, i, a), ha⟩
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U (fun _ ↦ open_slice _ _ _) cover
  let L (p : ℕ × ℕ × G) := (p.2.2 * ·) '' D G p.1
  have hf (p) : (L p).Finite := (finite p.1).image _
  refine (s.finite_toSet.biUnion (fun p _ ↦ hf p)).subset ?_
  refine iUnion₂_subset fun x hx ↦ ?_
  obtain ⟨p, hp, h⟩ := mem_iUnion₂.mp (hs hx)
  exact (labels_subset h).trans (subset_iUnion₂ (s := fun p _ ↦ L p) p hp)

private theorem ratio_bound {S : Set G} (hs : S.Finite) :
    ∃ N, ∀ a ∈ S, ∀ b ∈ S, a⁻¹ * b ∈ D G N := by
  choose n hn using exhaust (G := G)
  let f (p : G × G) := n (p.1⁻¹ * p.2)
  obtain ⟨N, hN⟩ := ((hs.prod hs).image f).bddAbove
  exact ⟨N, fun a ha b hb ↦ mono (hN ⟨(a, b), ⟨ha, hb⟩, rfl⟩) (hn _)⟩

omit [Countable G] in
private theorem move_labels (M : ℕ) (t : ℝ) (x : CompactBlocks.Word G) :
    labels (CompactBlocks.move M t x) ⊆ insert 1 (labels x) := by
  rintro a ⟨n, i, h⟩
  unfold CompactBlocks.move CompactBlocks.single at h
  split_ifs at h <;> first
    | exact Or.inr ⟨n, i, h⟩
    | exact Or.inl (Option.some.inj h).symm

/-- Each compact set contracts inside the total space of words with bounded ratios. -/
public theorem nullhomotopic (hk : IsCompact K) :
    (ContinuousMap.subtypeVal K).Nullhomotopic := by
  let L : Set (CompactBlocks.Total G) := Subtype.val '' K
  let i : C(K, L) := ⟨fun x ↦ ⟨x.val.val, x.val, x.property, rfl⟩,
    (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _⟩
  have hl : IsCompact L := hk.image continuous_subtypeVal
  obtain ⟨p, hp⟩ := CompactBlocks.bounded hl
  let S := insert 1 (⋃ x ∈ K, labels x.val.val)
  obtain ⟨N, hN⟩ := ratio_bound (show S.Finite from (finite_labels hk).insert 1)
  let M := max p N
  have hM (x : L) : ∃ m ≤ M, CompactBlocks.Valid x.val.val m := by
    obtain ⟨m, hm, h⟩ := hp x
    exact ⟨m, hm.trans (le_max_left ..), h⟩
  let f : I × K → CompactBlocks.Total G := fun z ↦ CompactBlocks.sweep hM (z.1, i z.2)
  have hf : Continuous f := (CompactBlocks.continuous_sweep hM).comp
    (continuous_fst.prodMk (i.continuous.comp continuous_snd))
  have mem (z : I × K) : f z ∈ E G := by
    have hs : labels (f z).val ⊆ S :=
      (move_labels M z.1.val z.2.val.val.val).trans
        (insert_subset_insert (subset_iUnion₂_of_subset z.2.val z.2.property Subset.rfl))
    obtain ⟨_, hm, hv⟩ := hM (i z.2)
    refine ⟨M + 2, CompactBlocks.valid_move hv hm z.1.val, fun a ha b hb ↦ ?_⟩
    exact mono (show N ≤ M + 2 from (le_max_right p N).trans (Nat.le_add_right _ _))
      (hN a (hs ha) b (hs hb))
  let F : C(I × K, Total G) := ⟨fun z ↦ ⟨f z, mem z⟩, hf.subtype_mk mem⟩
  let g : C(K, Total G) := ⟨fun x ↦ F (1, x),
    F.continuous.comp (continuous_const.prodMk continuous_id)⟩
  have h₁ : (ContinuousMap.subtypeVal K).Homotopic g := by
    apply SpecializationContractions.homotopic_of_specializes
    intro x
    exact (subtype_specializes_iff _ _).mpr (CompactBlocks.sweep_one hM (i x))
  have h₂ : (ContinuousMap.const K (point (M + 2) (1 : G))).Homotopic g := by
    exact ⟨⟨F, fun x ↦ Subtype.ext (CompactBlocks.sweep_zero hM (i x)), fun _ ↦ rfl⟩⟩
  exact ⟨_, h₁.trans h₂.symm⟩

end TopologyByExample.RatioBlocks
