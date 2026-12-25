/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalNull.Levels

/-!
# Pruned trees from positive intersections with cylinders

Keep every word whose cylinder has positive intersection with a given
positive set. Splitting a cylinder in two proves pruning. At each level
almost every point of the set has a retained prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.NullTrees

open ZFSet Preparation.Random MeasureTheory Filter

/-- T records the positive cylinders of K. -/
structure Supports (T : ZFSet.{u}) (K : Set Bits) : Prop where
  /-- All its nodes are binary words. -/
  subset : T ⊆ rndBinSeqs
  /-- Membership is the test for positive measure. -/
  test : ∀ s ∈ rndBinSeqs, s ∈ T ↔ 0 < μ.real (K ∩ cylinder s)

variable {s m T : ZFSet.{u}} {K : Set Bits}

private theorem restrict_binary (hs : s ∈ rndBinSeqs) (hm : m ∈ omega) (hl : m ⊆ dom s) :
    restrict s m ∈ rndBinSeqs := by
  obtain ⟨n, _, hf⟩ := mem_finSeqs.mp hs
  rw [dom_eq_of_isFunc hf] at hl
  refine mem_finSeqs.mpr ⟨m, hm, ?_, ?_⟩
  · intro z hz
    obtain ⟨hz, a, ha, b, rfl⟩ := mem_restrict.mp hz
    exact pair_mem_prod.mpr ⟨ha, (pair_mem_prod.mp (hf.1 hz)).2⟩
  · intro a ha
    obtain ⟨b, hb, hu⟩ := hf.2 a (hl ha)
    exact ⟨b, mem_restrict.mpr ⟨hb, a, ha, b, rfl⟩, fun _ h => hu _ (mem_restrict.mp h).1⟩

private theorem child (hs : s ∈ rndBinSeqs) (hp : 0 < μ.real (K ∩ cylinder s)) :
    ∃ b ∈ zfNat 2, 0 < μ.real (K ∩ cylinder (insert (pair (dom s) b) s)) := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  let C (b : Bool) := K ∩ cylinder (insert (pair (dom s) (digit b)) s)
  have he (x : Bits) (hx : x ∈ K ∩ cylinder s) : x ∈ C (x n) := by
    refine ⟨hx.1, fun i b h => ?_⟩
    rcases mem_insert_iff.mp h with h | h
    · rw [dom_eq_of_isFunc hf] at h
      obtain ⟨hi, rfl⟩ := pair_inj.mp h
      rw [zfNat_injective hi]
    · exact hx.2 _ _ h
  have hsub : K ∩ cylinder s ⊆ C false ∪ C true := by
    intro x hx
    have h := he x hx
    cases hb : x n with
    | false => exact Or.inl (hb ▸ h)
    | true => exact Or.inr (hb ▸ h)
  have hv := hp.trans_le ((measureReal_mono hsub).trans (measureReal_union_le _ _))
  by_contra! h
  exact hv.not_ge (add_nonpos (h _ (digit_mem false)) (h _ (digit_mem true)))

theorem Supports.pruned (h : Supports T K) (hp : 0 < μ.real K) : rndIsPrunedTree T := by
  refine ⟨⟨h.subset, fun s hs m hm hl => ?_⟩, ?_, fun s hs => ?_⟩
  · refine (h.test _ (restrict_binary (h.subset hs) hm hl)).mpr ?_
    refine ((h.test _ (h.subset hs)).mp hs).trans_le (measureReal_mono ?_)
    exact fun _ hx => ⟨hx.1, fun _ _ he => hx.2 _ _ (mem_restrict.mp he).1⟩
  · have he : (∅ : ZFSet.{u}) ∈ rndBinSeqs :=
      mem_finSeqs.mpr ⟨_, zfNat_mem_omega 0, empty_subset _, fun _ hh =>
        (notMem_empty _ hh).elim⟩
    refine (h.test _ he).mpr (hp.trans_le (measureReal_mono ?_))
    exact fun _ hx => ⟨hx, fun _ _ hh => (notMem_empty _ hh).elim⟩
  · obtain ⟨b, hb, he⟩ := child (h.subset hs) ((h.test _ (h.subset hs)).mp hs)
    exact ⟨b, hb, (h.test _ (extend_mem_rndBinSeqs (h.subset hs) hb)).mpr he⟩

theorem Supports.measure_le (h : Supports T K) (n : ℕ) :
    μ.real K ≤ μ.real (region (layer T n)) := by
  have he (v : Fin n → Bool) : ∀ᵐ x ∂μ, x ∈ K ∩ cylinder (node.{u} v) → node.{u} v ∈ T := by
    by_cases hv : node.{u} v ∈ T
    · exact Eventually.of_forall fun _ _ => hv
    have hz := le_of_not_gt (mt (h.test _ (node_binary v)).mpr hv)
    have hμ := (measureReal_eq_zero_iff (measure_ne_top μ _)).mp
      (le_antisymm hz measureReal_nonneg)
    exact (measure_eq_zero_iff_ae_notMem.mp hμ).mono fun _ hx hy => (hx hy).elim
  have hsub : K ≤ᵐ[μ] region (layer T n) := by
    filter_upwards [ae_all_iff.mpr he] with x hx hxK
    exact (mem_layer T n x).mpr (hx _ ⟨hxK, (in_cylinder _ _).mpr rfl⟩)
  exact ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae hsub)

end TopologyByExample.Forcing.Reflection.NullTrees
