/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Pairs
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Cardinals.StandardDominatingOne

/-!
# Realizing separated filter bases in a compact space

A filter base has a cluster point by compactness. Separation by pairs
with disjoint closures isolates each such point among the others.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.FarPairs

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

private def apart (x : OmegaOne → X) (A B : Set OmegaOne) : Prop :=
  Disjoint (closure (x '' A)) (closure (x '' B))

private theorem system_apart {x : OmegaOne → X} {V : OmegaOne → Set X}
    (ho : ∀ i, IsOpen (V i) ∧ x i ∈ V i)
    (ht : ∀ i j, i < j → x j ∉ V i) : System (apart x) := by
  refine ⟨fun A B h ↦ ⟨?_, Disjoint.symm h, ?_, ?_⟩, ?_, ?_⟩
  · exact fun i hi hj ↦ disjoint_left.mp h (subset_closure (mem_image_of_mem x hi))
      (subset_closure (mem_image_of_mem x hj))
  · exact fun C D hc hd ↦ Disjoint.mono (closure_mono (image_mono hc))
      (closure_mono (image_mono hd)) h
  · obtain ⟨U, hu, ha, hb⟩ := normal_exists_closure_subset isClosed_closure
      (isClosed_closure (s := x '' B)).isOpen_compl (disjoint_left.mp h)
    refine ⟨x ⁻¹' Uᶜ, x ⁻¹' U, ?_, ?_, fun i ↦ or_iff_not_imp_left.mpr fun hn ↦
      not_not.mp hn⟩
    · have hc := closure_minimal (image_preimage_subset x Uᶜ) hu.isClosed_compl
      exact disjoint_left.mpr fun _ hi hj ↦ hc hj (ha hi)
    · have hc := closure_mono (image_preimage_subset x U)
      exact disjoint_left.mpr fun _ hi hj ↦ hb (hc hj) hi
  · intro A B C ha hb
    refine ⟨A ∪ B, ?_, subset_union_left, subset_union_right⟩
    rw [apart, image_union, closure_union]
    exact disjoint_union_left.mpr ⟨ha, hb⟩
  · intro i
    refine ⟨{i}, Ioi i, ?_, rfl, fun _ h ↦ h⟩
    have hsub : x '' Ioi i ⊆ (V i)ᶜ := by
      rintro _ ⟨j, hj, rfl⟩
      exact ht i j hj
    rw [apart, image_singleton, closure_singleton]
    exact disjoint_singleton_left.mpr fun h ↦
      closure_minimal hsub (ho i).1.isClosed_compl h (ho i).2

/-- The principle on subsets of ω₁ excludes right-separated ω₁-sequences
in compact Hausdorff spaces of countable spread. -/
public theorem no_right_separation [CountableSpread X] (hp : Principle)
    {x : OmegaOne → X} {V : OmegaOne → Set X}
    (ho : ∀ i, IsOpen (V i) ∧ x i ∈ V i)
    (ht : ∀ i j, i < j → x j ∉ V i) : False := by
  obtain ⟨G, hg⟩ := hp _ (system_apart ho ht)
  have hpt (i) : ∃ y : X, ∀ A, G i A → y ∈ closure (x '' A) := by
    let F := {A | G i A}
    have : Nonempty F := by
      obtain ⟨A, _, -, ha, -⟩ := (hg i).2.2
      exact ⟨⟨A, ha⟩⟩
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun A : F ↦ closure (x '' A.val)) (fun A B ↦ by
        obtain ⟨C, hc, ha, hb⟩ := (hg i).2.1 _ _ A.property B.property
        exact ⟨⟨C, hc⟩, closure_mono (image_mono ha), closure_mono (image_mono hb)⟩)
      (fun A ↦ ((show A.val.Nonempty from (hg i).1 _ A.property).image x).closure)
      (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
    exact ⟨y, fun A h ↦ mem_iInter.mp hy ⟨A, h⟩⟩
  choose y hy using hpt
  choose A B hr ha hb using fun i ↦ (hg i).2.2
  have hc := CountableSpread.countable_index y (fun i ↦ (closure (x '' B i))ᶜ)
    (fun _ ↦ isClosed_closure.isOpen_compl) (fun i j ↦ by
      constructor
      · exact fun h ↦ by_contra fun he ↦ h (hy _ _ (hb i j (Ne.symm he)))
      · rintro rfl
        exact disjoint_left.mp (hr i) (hy _ _ (ha i)))
  exact aleph0_lt_aleph_one.not_ge
    (Cardinals.Standard.mk_omegaOne.symm.trans_le (mk_le_aleph0_iff.mpr hc))

end TopologyByExample.FarPairs
