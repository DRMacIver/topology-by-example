/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.OpenBounds
public import TopologyByExample.Theorems.AlphaControl.OpenLayers

/-!
# Disjoint finite blocks from a Markov strategy

At a nonisolated point the strategy yields disjoint finite blocks of
points meeting every neighbourhood eventually. Thus deleting infinitely
many whole blocks is detected by the neighbourhood filter even if there
is no injective convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Control

open Games

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X}

/-- Disjoint finite blocks whose every infinite subfamily accumulates at x. -/
structure Blocks (x : X) (D : Set X) (B : ℕ → Set X) : Prop where
  /-- The blocks are finite. -/
  finite : ∀ i, (B i).Finite
  /-- They lie in the given subspace and omit x. -/
  sub : ∀ i, B i ⊆ D \ {x}
  /-- Different blocks contain different points. -/
  disjoint : Pairwise (Disjoint on B)
  /-- Every neighbourhood meets all sufficiently late blocks. -/
  hit : ∀ U ∈ 𝓝 x, ∀ᶠ n in atTop, (U ∩ B n).Nonempty

/-- Only finitely many blocks can be removed while retaining a
neighbourhood of x. -/
theorem Blocks.finite_deleted {B : ℕ → Set X} (hb : Blocks x D B)
    {U : Set X} (hu : U ∈ 𝓝 x) : {i | Disjoint U (B i)}.Finite := by
  obtain ⟨n, hn⟩ := eventually_atTop.mp (hb.hit _ hu)
  refine (finite_Iio n).subset fun i hi ↦ mem_Iio.mpr (lt_of_not_ge fun h ↦ ?_)
  obtain ⟨y, hy, hm⟩ := hn i h
  exact disjoint_left.mp hi hy hm

/-- At inning n take all responses for innings through n on a common
move avoiding every earlier block. -/
theorem blocks_of_markov [T1Space X] (h : FanMarkov .fin x)
    (hx : x ∈ closure (D \ {x})) : ∃ B, Blocks x D B := by
  classical
  obtain ⟨σ, hs, hw⟩ := fanMarkov_iff.mp h
  let R := {F : Set X // F.Finite}
  have hh (F : R) : x ∈ closure ((D \ {x}) \ F.val) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    have hv : (F.val \ {x})ᶜ ∈ 𝓝 x :=
      F.property.sdiff.isClosed.isOpen_compl.mem_nhds fun h ↦ h.2 rfl
    obtain ⟨y, ⟨hy, hv⟩, hm⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hu hv)
    exact ⟨y, hy, hm, fun h ↦ hv ⟨h, hm.2⟩⟩
  let A (F : R) : FanMove x := ⟨_, hh F⟩
  let B (n : ℕ) (F : R) := ⋃ i ≤ n, (σ i (A F) : Set X)
  have hf (n : ℕ) (F : R) : (B n F).Finite :=
    (finite_Iic n).biUnion fun i _ ↦ (σ i (A F)).finite_toSet
  have hm (n : ℕ) (F : R) : B n F ⊆ (D \ {x}) \ F.val :=
    iUnion₂_subset fun i _ ↦ (hs i (A F)).1
  let F : ℕ → R := Nat.rec ⟨∅, finite_empty⟩ fun n G ↦
    ⟨G.val ∪ B n G, G.property.union (hf _ _)⟩
  have hmono : Monotone (fun n ↦ (F n).val) := monotone_nat_of_le_succ fun _ ↦
    subset_union_left
  have hd {i j : ℕ} (hij : i < j) : Disjoint (B i (F i)) (B j (F j)) := by
    refine disjoint_left.mpr fun _ hi hj ↦ (hm j _ hj).2 (hmono (Nat.succ_le_of_lt hij) ?_)
    exact .inr hi
  refine ⟨fun n ↦ B n (F n), fun n ↦ hf _ _, fun n ↦ (hm _ _).trans sdiff_subset,
    fun _ _ h ↦ (lt_or_gt_of_ne h).elim hd fun h ↦ (hd h).symm, fun U hu ↦ ?_⟩
  obtain ⟨i, hi⟩ := hw U hu
  filter_upwards [eventually_ge_atTop i] with n hn
  obtain ⟨y, hy, hy'⟩ := hi (A (F n))
  exact ⟨y, hy, mem_iUnion₂.mpr ⟨i, hn, hy'⟩⟩

end TopologyByExample.Alpha.Control
