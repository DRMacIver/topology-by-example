/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Main
import all TopologyByExample.Theorems.CompactHausdorffHereditarilyParacompactTheorems
import Mathlib.Topology.TietzeExtension

/-!
# Convergent open expansions in completely normal compacta

In the deletion of the limit the range is closed discrete. Extend a
real function bounding the last visit to each point. Compact sets in
the deletion meet only finitely many of the resulting open sets.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.CompactHausdorff.Radiality

open Set Filter Topology TopologicalSpace Function

variable {X : Type} [TopologicalSpace X] [T2Space X] {f : ℕ → X} {x : X}

private theorem deletion_closed (h : Tendsto f atTop (𝓝 x))
    (g : ℕ → ({x}ᶜ : Set X)) (he : ∀ n, (g n).val = f n) (S : Set ℕ) :
    IsClosed (g '' S) := by
  have hs : g '' S = Subtype.val ⁻¹' (insert x (f '' S)) := by
    ext y
    constructor
    · rintro ⟨n, hn, rfl⟩
      exact .inr ⟨n, hn, (he n).symm⟩
    rintro (hy | ⟨n, hn, hy⟩)
    · exact (y.property hy).elim
    exact ⟨n, hn, Subtype.ext ((he n).trans hy)⟩
  exact hs.symm ▸ (isClosed_insert_image_of_tendsto h S).preimage continuous_subtypeVal

variable [CompactSpace X] [CompletelyNormalSpace X]

/-- Expand a converging sequence off its limit by open neighbourhoods which
eventually lie in any prescribed neighbourhood of the limit. -/
theorem expand (h : Tendsto f atTop (𝓝 x)) (hne : ∀ n, f n ≠ x) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ f n ∈ U n) ∧
      ∀ O : Set X, IsOpen O → x ∈ O → ∀ᶠ n in atTop, U n ⊆ O := by
  classical
  let Y : Set X := {x}ᶜ
  let g : ℕ → Y := fun n ↦ ⟨f n, hne n⟩
  have hc : IsClosed (range g) := by
    simpa only [image_univ] using deletion_closed h g (fun _ ↦ rfl) univ
  have hd : IsDiscrete (range g) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦ ?_
    let S := {n | g n ≠ y}
    refine ⟨_, (deletion_closed h g (fun _ ↦ rfl) S).isOpen_compl, ?_⟩
    ext z
    rw [mem_singleton_iff]
    constructor
    · rintro ⟨hn, n, rfl⟩
      exact Classical.byContradiction fun hn' ↦ hn ⟨n, hn', rfl⟩
    rintro rfl
    exact ⟨fun ⟨n, hn, he⟩ ↦ hn he, hy⟩
  have : DiscreteTopology (range g) := hd.to_subtype
  have hm : ∀ y : range g, ∃ N : ℕ, ∀ n ≥ N, f n ≠ y.val.val := by
    intro y
    exact eventually_atTop.mp (h.eventually (isClosed_singleton.isOpen_compl.mem_nhds
      (show x ∈ ({y.val.val} : Set X)ᶜ from Ne.symm y.val.property)))
  choose N hn using hm
  let a : C(range g, ℝ) := ⟨fun y ↦ (N y : ℝ), continuous_of_discreteTopology⟩
  have : CompletelyNormalSpace Y := IsEmbedding.subtypeVal.isInducing.completelyNormalSpace
  obtain ⟨b, hb⟩ := ContinuousMap.exists_restrict_eq hc a
  have hg (n : ℕ) : (n : ℝ) < b (g n) := by
    let y : range g := ⟨g n, mem_range_self _⟩
    have he : b (g n) = (N y : ℝ) := congrArg (fun c : C(range g, ℝ) ↦ c y) hb
    rw [he]
    exact_mod_cast (lt_of_not_ge (fun h ↦ hn y n h rfl) : n < N y)
  let W (n : ℕ) := {y : Y | (n : ℝ) < b y}
  have hy : IsOpen Y := isClosed_singleton.isOpen_compl
  refine ⟨fun n ↦ Subtype.val '' W n, fun n ↦
    ⟨hy.isOpenEmbedding_subtypeVal.isOpenMap _ (isOpen_lt continuous_const b.continuous),
      g n, hg n, rfl⟩, fun O ho hx ↦ ?_⟩
  have hk : IsCompact ((Subtype.val : Y → X) ⁻¹' Oᶜ) :=
    IsInducing.subtypeVal.isCompact_preimage' ho.isClosed_compl.isCompact
      (by rw [Subtype.range_val]; exact fun _ h he ↦ h ((mem_singleton_iff.mp he).symm ▸ hx))
  obtain ⟨r, hr⟩ := (hk.image b.continuous).bddAbove
  obtain ⟨m, hm⟩ := exists_nat_gt r
  filter_upwards [eventually_ge_atTop m] with n hn
  rintro _ ⟨y, hy', rfl⟩
  by_contra h
  have hu : b y ≤ r := hr (mem_image_of_mem b h)
  exact (lt_irrefl r) (((hm.trans_le (Nat.cast_le.mpr hn)).trans hy').trans_le hu)

/-- A single sequential closure is sequentially closed in this setting. -/
theorem seqClosed (D : Set X) : IsSeqClosed (seqClosure D) := by
  intro u x hu h
  by_contra hx
  obtain ⟨U, ho, hs⟩ := expand h fun n he ↦ hx (he ▸ hu n)
  choose y hy using fun n ↦ mem_closure_iff.mp (seqClosure_subset_closure (hu n))
    (U n) (ho n).1 (ho n).2
  exact hx ⟨y, fun n ↦ (hy n).2, tendsto_nhds.mpr fun O hO hx ↦
    (hs O hO hx).mono fun n ht ↦ ht (hy n).1⟩

end TopologyByExample.CompactHausdorff.Radiality
