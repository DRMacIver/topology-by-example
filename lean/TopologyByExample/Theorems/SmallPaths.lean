/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallEnvelope
public import Mathlib.Topology.Sequences
import TopologyByExample.Theorems.OrderIntervals
import TopologyByExample.Theorems.SparseTwin001

/-!
# Paths in the envelope defined by small sets

If a sequence approached a point of the remainder, its range would meet
every countable compact subset of the original space only finitely. In a
sequential Hausdorff space this makes the range small. An infinite subset
of the range can then be excluded by a neighbourhood of the proposed limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SmallEnvelope

variable {X : Type} {u : ℕ → X}

private theorem finite_trace {A : Set X} (h : ∀ᶠ n in atTop, u n ∉ A) :
    (range u ∩ A).Finite := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  refine ((finite_Iio N).image u).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, lt_of_not_ge fun h ↦ hN n h hn, rfl⟩

variable [TopologicalSpace X] [T2Space X] [SequentialSpace X]

private theorem limit_old {z : SmallEnvelope X} (h : Tendsto (old ∘ u) atTop (𝓝 z)) :
    z ∈ range old := by
  by_contra hz
  have escape (K : Set X) (hk : IsCompact K) (hc : K.Countable) : ∀ᶠ n in atTop, u n ∉ K := by
    have hn : z ∈ (old '' K)ᶜ := fun he ↦ hz (image_subset_range _ _ he)
    exact (h.eventually ((subbasic_open (.avoid K hk hc)).eventually_mem hn)).mono
      fun _ hm hk ↦ hm (mem_image_of_mem _ hk)
  have hi : (range u).Infinite := by
    intro hf
    obtain ⟨n, hn⟩ := (escape _ hf.isCompact hf.countable).exists
    exact hn (mem_range_self n)
  have hs : Small (range u) := by
    refine ⟨countable_range _, fun A hA ↦ IsSeqClosed.isClosed fun v x hv ht ↦ ?_⟩
    have hf : (range v).Finite := by
      have he := escape _ ht.isCompact_insert_range ((countable_range v).insert x)
      refine (finite_trace he).subset ?_
      rintro _ ⟨n, rfl⟩
      exact ⟨hA (hv n), Or.inr (mem_range_self n)⟩
    obtain ⟨n, rfl⟩ := hf.isClosed.mem_of_tendsto ht (Eventually.of_forall mem_range_self)
    exact hv n
  have hits (A : Set X) (hA : A ⊆ range u) (hI : A.Infinite) : z ∈ hat A := by
    by_contra hm
    have hn : z ∈ minus A := fun he ↦ he.elim (fun hy ↦ hz (image_subset_range _ _ hy)) hm
    have ho := subbasic_open (.neg _ (hs.subset hA))
    have hf := finite_trace (u := u) (A := A) ((h.eventually (ho.eventually_mem hn)).mono
      fun _ hy ha ↦ hy (Or.inl (mem_image_of_mem _ ha)))
    exact hI (hf.subset (subset_inter hA Subset.rfl))
  cases z with
  | old x => exact hz (mem_range_self x)
  | tip => exact tip_notMem_hat (hits _ Subset.rfl hi)
  | added p =>
    obtain ⟨A, ha, hA, hm⟩ := InfiniteThinning.exists_infinite_subset_notMem hi p
    exact hm (added_mem_hat.mp (hits A ha hA))

/-- The original copy is sequentially closed in the envelope. -/
theorem isSeqClosed_range_old : IsSeqClosed (range (old (X := X))) := by
  intro v z hv ht
  choose u hu using hv
  exact limit_old (u := u) (ht.congr fun n ↦ (hu n).symm)

/-- Paths stay in the original copy or stay in the remainder. -/
theorem path_mem {a b : SmallEnvelope X} (h : Joined a b) :
    a ∈ range old ↔ b ∈ range old :=
  ⟨Joined.mem_of_isOpen_of_isSeqClosed old_embedding.isOpen_range isSeqClosed_range_old h,
    Joined.mem_of_isOpen_of_isSeqClosed old_embedding.isOpen_range isSeqClosed_range_old h.symm⟩

end TopologyByExample.SmallEnvelope
