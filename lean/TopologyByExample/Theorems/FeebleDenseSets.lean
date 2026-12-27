/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiRegular
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.TinyBundle010
public import TopologyByExample.Spaces.EverywhereDoubledLine
import Mathlib.Tactic.TypeStar

/-!
# Small dense sets and feeble compactness

In a countable Hausdorff feebly compact space the isolated points are
dense. In particular the space is quasi-regular and Baire. A finite
dense set in an arbitrary space gives quasi-H-closedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A finite dense set suffices for quasi-H-closedness. -/
theorem QuasiHClosedSpace.of_finite_dense {s : Set X} (hf : s.Finite) (hd : Dense s) :
    QuasiHClosedSpace X := by
  classical
  refine iff_dense.mpr fun 𝒰 _ hc ↦ ?_
  choose U hu hx using fun x : X ↦ mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
  refine ⟨hf.toFinset.image U, ?_, hd.mono fun x hs ↦ ?_⟩
  · intro V hv
    obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hv
    exact hu x
  exact mem_iUnion₂.mpr ⟨U x, Finset.mem_image_of_mem U (hf.mem_toFinset.mpr hs), hx x⟩

/-- Artinian spaces are quasi-H-closed. -/
theorem QuasiHClosedSpace.of_artinian [ArtinianSpace X] : QuasiHClosedSpace X := by
  obtain ⟨s, -, hs, hd⟩ := ArtinianSpace.finite_dense (univ : Set X)
  exact of_finite_dense hs (fun x ↦ hd (mem_univ x))

/-- In completely regular spaces pseudocompactness gives feeble compactness. -/
theorem FeeblyCompactSpace.of_completelyRegular [CompletelyRegularSpace X]
    [PseudocompactSpace X] : FeeblyCompactSpace X :=
  iff_locallyFinite.mpr fun _ ↦ finite_nonempty_locallyFinite_open

/-- Every nonempty open set in a countable Hausdorff feebly compact space
contains an isolated point. -/
theorem FeeblyCompactSpace.dense_isolated [Countable X] [T2Space X] (h : FeeblyCompactSpace X) :
    Dense {x : X | IsOpen ({x} : Set X)} := by
  classical
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  by_contra hnone
  have : Nonempty X := hn.to_subtype.map Subtype.val
  obtain ⟨f, hf⟩ := exists_surjective_nat X
  let S := {V : Set X // IsOpen V ∧ V.Nonempty ∧ V ⊆ U}
  have step (n : ℕ) (V : S) : ∃ W : S, W.val ⊆ V.val ∧ f n ∉ closure W.val := by
    have he : ∃ y ∈ V.val, y ≠ f n := by
      by_contra! hbad
      obtain ⟨x, hx⟩ := V.property.2.1
      have hv : V.val = {x} := subset_antisymm
        (fun y hy ↦ (hbad y hy).trans (hbad x hx).symm) (singleton_subset_iff.mpr hx)
      exact hnone ⟨x, V.property.2.2 hx, (congrArg IsOpen hv).mp V.property.1⟩
    obtain ⟨y, hy, hne⟩ := he
    obtain ⟨A, B, ha, hb, hya, hnB, hd⟩ := t2_separation hne
    refine ⟨⟨V.val ∩ A, V.property.1.inter ha, ⟨y, hy, hya⟩,
      inter_subset_left.trans V.property.2.2⟩, inter_subset_left, fun hn ↦ ?_⟩
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hn B hb hnB
    exact disjoint_left.mp hd hz'.2 hz
  choose g hg hdis using step
  let V (n : ℕ) : S := Nat.rec ⟨U, hu, hn, Subset.rfl⟩ g n
  have hanti : Antitone (fun n ↦ (V n).val) := antitone_nat_of_succ_le fun n ↦ hg n (V n)
  obtain ⟨x, hx⟩ := h (fun n ↦ (V n).val) (fun n ↦ (V n).property.1)
    (fun n ↦ (V n).property.2.1)
  obtain ⟨n, rfl⟩ := hf x
  refine hdis n (V n) (mem_closure_iff_nhds.mpr fun A ha ↦ ?_)
  obtain ⟨m, hm, y, hy, hy'⟩ := frequently_atTop.mp (hx A ha) (n + 1)
  exact ⟨y, hy, hanti hm hy'⟩

/-- Countable Hausdorff feebly compact spaces are quasi-regular. -/
theorem FeeblyCompactSpace.quasiRegular [Countable X] [T2Space X] (h : FeeblyCompactSpace X) :
    QuasiRegularSpace X :=
  QuasiRegularSpace.of_dense_clopen
    (h.dense_isolated.mono fun _ hx ↦ ⟨isClosed_singleton, hx⟩)

/-- Every nonempty countable Hausdorff feebly compact space has an isolated point. -/
theorem FeeblyCompactSpace.isolated [Countable X] [T2Space X] [Nonempty X]
    (h : FeeblyCompactSpace X) : HasIsolatedPoint X :=
  ⟨h.dense_isolated.nonempty⟩

/-- The open lower line contains no closure of a nonempty open set. -/
theorem EverywhereDoubledLine.not_quasiRegular : ¬ QuasiRegularSpace EverywhereDoubledLine := by
  intro h
  have ho : IsOpen (range lower) := by
    rw [lower_eq_chart]
    exact (isOpenEmbedding_chart _).isOpen_range
  obtain ⟨U, hu, ⟨x, hx⟩, hs⟩ := h _ ho (range_nonempty lower)
  obtain ⟨t, rfl⟩ := hs (subset_closure hx)
  obtain ⟨s, he⟩ := hs (mem_of_mem_nhds (closure_mem_nhds_pt t U (hu.mem_nhds hx)))
  exact Bool.false_ne_true (pt_injective.mp he).2


/-- In a locally finite feebly compact space disjoint nonempty open sets form a countable
family. -/
theorem FeeblyCompactSpace.ccc [LocallyFiniteSpace X] (h : FeeblyCompactSpace X) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S ho hd
  have hl : LocallyFinite (fun V : S ↦ V.val) := by
    intro x
    obtain ⟨A, ha, hf⟩ := LocallyFiniteSpace.out x
    have hs (y : X) : {V : S | y ∈ V.val}.Subsingleton := by
      intro V hv W hw
      exact Subtype.ext (by_contra fun hn ↦ disjoint_left.mp
        (hd V.property W.property hn) hv hw)
    refine ⟨A, ha, (hf.biUnion (fun y _ ↦ (hs y).finite)).subset ?_⟩
    exact fun V ⟨y, hy, hy'⟩ ↦ mem_iUnion₂.mpr ⟨y, hy', hy⟩
  have hs := h.finite_nonempty hl (fun V ↦ (ho _ V.property).1)
  exact ((hs.image Subtype.val).subset fun V hv ↦ ⟨⟨V, hv⟩, (ho _ hv).2, rfl⟩).countable

/-- An open singleton in a quasi-regular space is clopen. -/
theorem QuasiRegularSpace.clopen_singleton (h : QuasiRegularSpace X) {x : X}
    (ho : IsOpen ({x} : Set X)) : IsClopen ({x} : Set X) := by
  obtain ⟨V, -, ⟨y, hy⟩, hs⟩ := h _ ho (singleton_nonempty x)
  have he : y = x := hs (subset_closure hy)
  have hu : closure V = {x} :=
    hs.antisymm (singleton_subset_iff.mpr (he ▸ subset_closure hy))
  exact ⟨hu ▸ isClosed_closure, ho⟩

/-- An isolated point supplies a closed point under quasi-regularity. -/
theorem QuasiRegularSpace.hasClosedPoint [HasIsolatedPoint X] (h : QuasiRegularSpace X) :
    HasClosedPoint X := by
  obtain ⟨x, ho⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact ⟨x, (h.clopen_singleton ho).isClosed⟩

/-- Connected quasi-regular spaces with an isolated point are singletons. -/
theorem QuasiRegularSpace.subsingleton [PreconnectedSpace X] [HasIsolatedPoint X]
    (h : QuasiRegularSpace X) : Subsingleton X := by
  obtain ⟨x, ho⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  have he := (h.clopen_singleton ho).eq_univ (singleton_nonempty x)
  have hx (z : X) : z = x := show z ∈ ({x} : Set X) from he.symm ▸ mem_univ z
  exact ⟨fun y z ↦ (hx y).trans (hx z).symm⟩

end TopologyByExample
