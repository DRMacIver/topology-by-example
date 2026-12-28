/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlsterConsequences
public import TopologyByExample.Theorems.PerfectDiagonal
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Compact subsets of Lindelöf spaces with a Gδ diagonal

A countable family of open sets separating ordered pairs can be closed
under finite unions. The resulting family separates each compact set
from any point outside it. Thus compact subsets are Gδ, giving
σ-compactness under the Alster hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Countably many unions of separating open sets suffice to present each compact set. -/
theorem GDeltaSpace.compact_isGdelta [LindelofSpace X] (hd : IsGδ (diagonal X)) {K : Set X}
    (hk : IsCompact K) : IsGδ K := by
  classical
  obtain ⟨B, hb, hc, he⟩ := closed_separating hd
  have : Countable B := hb
  let U (s : Finset B) := ⋃ b ∈ s, b.valᶜ
  have hU : K = ⋂ s ∈ {s | K ⊆ U s}, U s := by
    refine Subset.antisymm (subset_iInter₂ fun _ h ↦ h) fun y hy ↦ ?_
    by_contra hn
    let I := {b : B // y ∈ b.val}
    have hcov : K ⊆ ⋃ b : I, b.val.valᶜ := by
      intro x hx
      obtain ⟨b, hB, hym, hxm⟩ := he y x (fun e ↦ hn (e ▸ hx))
      exact mem_iUnion.mpr ⟨⟨⟨b, hB⟩, hym⟩, hxm⟩
    obtain ⟨t, ht⟩ := hk.elim_finite_subcover _ (fun b : I ↦
      (hc _ b.val.property).isOpen_compl) hcov
    let s := t.image (fun b : I ↦ b.val)
    have hs : K ⊆ U s := by
      intro x hx
      obtain ⟨b, hbt, hm⟩ := mem_iUnion₂.mp (ht hx)
      exact mem_iUnion₂.mpr ⟨b.val, Finset.mem_image_of_mem _ hbt, hm⟩
    obtain ⟨b, hbs, hm⟩ := mem_iUnion₂.mp (mem_iInter₂.mp hy s hs)
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hbs
    exact hm i.property
  rw [hU]
  exact IsGδ.biInter_of_isOpen (to_countable _) fun _ _ ↦
    isOpen_biUnion fun b _ ↦ (hc _ b.property).isOpen_compl

/-- The Alster property suffices to extract countably many of these compact sets. -/
theorem Alster.sigmaCompact_of_diagonal (ha : Alster X) (hd : IsGδ (diagonal X)) :
    SigmaCompactSpace X := by
  have : LindelofSpace X := (LindelofSquare.of_omega ha.powerful.omega).lindelof
  exact ha.sigmaCompact fun K hk ↦ ⟨K, hk, GDeltaSpace.compact_isGdelta hd hk, Subset.rfl⟩

/-- In a σ-compact KC space with a Gδ diagonal every closed set is Gδ. -/
theorem GDeltaSpace.of_sigmaCompact_kc_diagonal [SigmaCompactSpace X] [KCSpace X]
    (hd : IsGδ (diagonal X)) : GDeltaSpace X := by
  obtain ⟨K, hk, he⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  constructor
  intro F hf
  have hF : F = ⋂ n, (K n)ᶜ ∪ (K n ∩ F) := by
    refine Subset.antisymm (subset_iInter fun n x hx ↦
      (em (x ∈ K n)).symm.imp_right fun hm ↦ ⟨hm, hx⟩) fun x hx ↦ ?_
    obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp he x
    exact ((mem_iInter.mp hx n).resolve_left (fun h ↦ h hn)).2
  rw [hF]
  exact IsGδ.iInter fun n ↦ ((KCSpace.isClosed_of_isCompact _ (hk n)).isOpen_compl.isGδ).union
    (compact_isGdelta hd ((hk n).inter_right hf))

end TopologyByExample
