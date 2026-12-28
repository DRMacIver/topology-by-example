/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.DensityFamily
public import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.Theorems.GroupCellularity
import TopologyByExample.Theorems.CountableChainCondition

/-!
# Tkachenko's density question for compact images of σ-compact groups

The interiors of the images of the compact pieces have dense union
by the Baire theorem. On the closure of each interior take a minimal
compact lift. Unary reductions on that lift provide the desired bound.

This proves Comfort's Question 3H.1 (Tkachenko), *Open Problems in
Topology*, Chapter 21 (1990), p. 333.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DensityReduction

open TopologicalSpace
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
open TopologyByExample.OpenProblems.TopologicalGroups

private theorem patch_bound {X G : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    [SigmaCompactSpace G] {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hw : topWeight X ≤ 2 ^ κ)
    {f : G → X} (hf : Continuous f) (hs : Function.Surjective f)
    {K : Set G} (hk : IsCompact K) :
    ∃ D : Set X, #D ≤ κ ∧ interior (f '' K) ⊆ closure D := by
  let U := interior (f '' K)
  rcases U.eq_empty_or_nonempty with he | hn
  · exact ⟨∅, by simp, (show U ⊆ closure ∅ by rw [he]; exact empty_subset _)⟩
  have hsub : closure U ⊆ f '' K := closure_minimal interior_subset (hk.image hf).isClosed
  obtain ⟨M, _, _, _, m, hm, hr, h⟩ := compact_lift hf hk isOpen_interior hsub
  have : Nonempty M := by
    obtain ⟨x, hx⟩ := hn
    obtain ⟨z, _⟩ := (show x ∈ range (f ∘ m) by rw [hr]; exact subset_closure hx)
    exact ⟨z⟩
  obtain ⟨P, hp⟩ := unary_rules hf hm h
    (ccc_of_continuous_surjective hf hs GroupCellularity.sigmaCCC)
  obtain ⟨D, hd, hD⟩ := image_points hκ hw (hf.comp hm) hp
  rw [hr] at hD
  exact ⟨D, hd, subset_closure.trans hD⟩

/-- TBE-OP-1960. The compact image has density at most κ when its
weight is at most 2^κ. -/
public theorem op1960 : TkachenkoCompactImageSigmaCompactGroupWeightTwoPowAlpha := by
  rintro κ X G _ _ _ hκ _ _ hw _ _ ⟨K, hk, hK⟩ ⟨f, hf, hs⟩
  have : SigmaCompactSpace G := SigmaCompactSpace_iff_exists_compact_covering.mpr ⟨K, hk, hK⟩
  choose D hd hsub using fun n => patch_bound hκ hw hf hs (hk n)
  have he : Dense (⋃ n, interior (f '' K n)) :=
    isOpen_univ.isGδ.dense_iUnion_interior_of_closed dense_univ
      (fun n => ((hk n).image hf).isClosed) (by
        rw [← image_iUnion, hK, image_univ, hs.range_eq])
  have h : Dense (⋃ n, D n) := by
    have ht : (⋃ n, interior (f '' K n)) ⊆ closure (⋃ n, D n) :=
      iUnion_subset fun i => (hsub i).trans (closure_mono (subset_iUnion D i))
    exact fun x => closure_minimal ht isClosed_closure (he x)
  have hle : topDensity X ≤ #(⋃ n, D n) := csInf_le' ⟨_, h, rfl⟩
  exact hle.trans ((mk_iUnion_le D).trans
    ((mul_le_mul' (mk_nat.le.trans hκ) (ciSup_le' hd)).trans (mul_eq_self hκ).le))

/-- TBE-OP-2830. The successor-weight bound follows by Cantor’s theorem. -/
public theorem op2830 : TkachenkoCompactImageSigmaCompactGroupWeightAlphaPlus := by
  intro κ X G _ _ _ hκ hX hT hw
  exact op1960 κ X G hκ hX hT (hw.trans (Order.succ_le_of_lt (cantor κ)))

/-- TBE-OP-2880. The continuum-weight case gives separability in ZFC. -/
public theorem op2880 : TkachenkoCompactImageOfSigmaCompactGroupSeparable := by
  rintro X _ hX hT hw ⟨G, _, _, hg, ht, hs, f, hf, he⟩
  have h := op1960 ℵ₀ X G le_rfl hX hT (by rwa [two_power_aleph0]) hg ht
    (SigmaCompactSpace_iff_exists_compact_covering.mp hs) ⟨f, hf, he⟩
  obtain ⟨D, hd, hc⟩ := csInf_mem (s := {κ | ∃ D : Set X, Dense D ∧ #D = κ})
    ⟨_, Set.univ, dense_univ, rfl⟩
  exact ⟨⟨D, le_aleph0_iff_set_countable.mp (hc.le.trans h), hd⟩⟩

end TopologyByExample.OpenProblems.Resolved.DensityReduction
