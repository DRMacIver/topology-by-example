/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentLocalScottBounds
import Mathlib.Topology.Compactness.LocallyCompact

/-!
# Refining points inside a compact neighbourhood in a Scott space

Suppose every countable intersection of a family of lower sets is
dense. In a given open set, find a nonempty set of points each of
which has a predecessor in the set satisfying any countably many
of the requirements.

For a compact set whose upper closure covers all these points, we
can then take a closed piece inside a prescribed neighbourhood of
a suitable point while keeping the covering property below one
of the original points. This only needs finite subcovers.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Topology
open TopologyByExample.CoherentScott

namespace TopologyByExample.ScottDenseLower

variable {ι X : Type*} [TopologicalSpace X] {D : ι → Set X} {W Y K : Set X}

/-- A nonempty set within which each point can be refined to satisfy
countably many requirements while staying below that point. -/
structure Refines (D : ι → Set X) (Y : Set X) : Prop where
  nonempty : Y.Nonempty
  step : ∀ y ∈ Y, ∀ T : Set ι, T.Countable → ∃ z ∈ Y, SpecLE z y ∧ ∀ i ∈ T, z ∈ D i

/-- A compact subset is way below its ambient set in the open cover sense. -/
theorem compact_wayBelow {L : Set X} (hk : IsCompact K) (hs : K ⊆ L) :
    WayBelowOpen K L := by
  refine ⟨hs, fun B ho hcov ↦ ?_⟩
  rw [sUnion_eq_biUnion] at hcov
  obtain ⟨F, hf, hfin, hsub⟩ := hk.elim_finite_subcover_image (c := id) ho (hs.trans hcov)
  exact ⟨F, hf, hfin, by rw [sUnion_eq_biUnion]; exact hsub⟩

/-- A point in the open set is good if it has a predecessor in the
open set satisfying any countably many of the requirements. -/
private def Good (D : ι → Set X) (W : Set X) (y : X) : Prop :=
  ∀ T : Set ι, T.Countable → ∃ z ∈ W, SpecLE z y ∧ ∀ i ∈ T, z ∈ D i

private theorem local_tests [ScottTopologySpace X]
    (hl : ∀ i, ∀ x ∈ D i, ∀ z, SpecLE z x → z ∈ D i)
    (ho : IsOpen W) (hk : IsCompact K) (hs : K ⊆ W) :
    ∃ T : Set ι, T.Countable ∧ ∀ y ∈ K, (∀ i ∈ T, y ∈ D i) → Good D W y := by
  let B := {x ∈ K | ¬ Good D W x}
  obtain ⟨F, hf, hF, hcov⟩ := finiteLowerCovers (A := univ) (fun _ _ _ _ ↦ trivial)
    ho (compact_wayBelow hk hs) B (fun _ h ↦ ⟨trivial, h.1⟩)
  have fail (x : F) : ∃ S : Set ι, S.Countable ∧
      ∀ z ∈ W, SpecLE z x.val → ¬ ∀ i ∈ S, z ∈ D i := by
    have h := (hF x.property).2
    unfold Good at h
    push Not at h
    obtain ⟨S, hS, hh⟩ := h
    exact ⟨S, hS, fun z hz hzx ha ↦ by
      obtain ⟨i, hi, hbad⟩ := hh z hz hzx
      exact hbad (ha i hi)⟩
  choose S hc hbad using fail
  have : Finite F := hf
  refine ⟨⋃ x, S x, countable_iUnion hc, fun y hy hd ↦ ?_⟩
  by_contra hg
  obtain ⟨x, hx, z, hz, hzy, hzx⟩ := hcov y ⟨hy, hg⟩
  exact hbad ⟨x, hx⟩ z hz.2 hzx fun i hi ↦
    hl i y (hd i (mem_iUnion.mpr ⟨_, hi⟩)) z hzy

/-- Within any nonempty open set there is a compact neighbourhood
containing a set of points that can be refined repeatedly. -/
theorem exists_refining [ScottTopologySpace X] [LocallyCompactSpace X]
    (hl : ∀ i, ∀ x ∈ D i, ∀ z, SpecLE z x → z ∈ D i)
    (hd : ∀ T : Set ι, T.Countable → Dense {x | ∀ i ∈ T, x ∈ D i})
    (ho : IsOpen W) (hne : W.Nonempty) :
    ∃ K Y : Set X, IsCompact K ∧ K ⊆ W ∧ Y ⊆ interior K ∧ Refines D Y := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨K, hk, hxk, hK⟩ := exists_compact_between (isCompact_singleton (x := x))
    ho (singleton_subset_iff.mpr hx)
  let P := {L : Set X // IsCompact L ∧ L ⊆ interior K}
  have step (L : P) : ∃ T : P, L.val ⊆ interior T.val := by
    obtain ⟨T, ht, hlt, hT⟩ := exists_compact_between L.property.1 isOpen_interior L.property.2
    exact ⟨⟨T, ht, hT⟩, hlt⟩
  choose nextL hnext using step
  let L : ℕ → P := Nat.rec ⟨{x}, isCompact_singleton, hxk⟩ fun _ ↦ nextL
  let V := ⋃ n, interior (L n).val
  have hv : IsOpen V := isOpen_iUnion fun _ ↦ isOpen_interior
  have hsub (n) : (L n).val ⊆ V := (hnext (L n)).trans
    (subset_iUnion (fun k ↦ interior (L k).val) (n + 1))
  choose T hT hgood using fun n ↦ local_tests hl hv (L n).property.1 (hsub n)
  let S := ⋃ n, T n
  have hS : S.Countable := countable_iUnion hT
  let Y := {y ∈ V | Good D V y}
  have good (y) (hy : y ∈ V) (h : ∀ i ∈ S, y ∈ D i) : y ∈ Y := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    exact ⟨hy, hgood n y (interior_subset hn) (fun _ hi ↦ h _ (mem_iUnion.mpr ⟨n, hi⟩))⟩
  refine ⟨K, Y, hk, hK, ?_, ⟨?_, ?_⟩⟩
  · intro y hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy.1
    exact (L n).property.2 (interior_subset hn)
  · obtain ⟨y, hy, ht⟩ := dense_iff_inter_open.mp (hd S hS) V hv
      ⟨x, hsub 0 (mem_singleton _)⟩
    exact ⟨y, good y hy ht⟩
  · intro y hy A hA
    obtain ⟨z, hz, hzy, h⟩ := hy.2 (S ∪ A) (hS.union hA)
    exact ⟨z, good z hz (fun _ hi ↦ h _ (Or.inl hi)), hzy, fun _ hi ↦ h _ (Or.inr hi)⟩

/-- The upper closure covers the specified part of the refining set. -/
@[expose] def Covers (Y : Set X) (y : X) (P : Set X) : Prop :=
  ∀ z ∈ Y, SpecLE z y → ∃ a ∈ P, SpecLE a z

private theorem cut {P : Set X} {y : X} (h : Covers Y y P) (U : Set X) :
    Covers Y y (P \ U) ∨
      ∃ z ∈ Y, SpecLE z y ∧ Covers Y z (P ∩ closure {z}) ∧ P ∩ closure {z} ⊆ U := by
  by_cases hc : Covers Y y (P \ U)
  · exact Or.inl hc
  right
  unfold Covers at hc
  push Not at hc
  obtain ⟨z, hz, hzy, hh⟩ := hc
  refine ⟨z, hz, hzy, ?_, ?_⟩
  · intro w hw hwz
    obtain ⟨a, ha, haw⟩ := h w hw (hwz.trans hzy)
    exact ⟨a, ⟨ha, haw.trans hwz⟩, haw⟩
  intro a ha
  by_contra hn
  exact hh a ⟨ha.1, hn⟩ ha.2

/-- Some point allows a closed restriction inside any of its open
neighbourhoods. A finite cover would otherwise let us delete all the
points while preserving coverage. -/
theorem compact_choice {y : X} (hy : y ∈ Y) (hk : IsCompact K) (hc : Covers Y y K) :
    ∃ x ∈ K, ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ C : Set X, IsClosed C ∧ K ∩ C ⊆ U ∧ ∃ z ∈ Y, SpecLE z y ∧ Covers Y z (K ∩ C) := by
  classical
  by_contra! h
  choose U hu hx hbad using fun a : K ↦ h a.val a.property
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover U hu (fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx _⟩)
  have del (s : Finset K) : Covers Y y (K \ ⋃ a ∈ s, U a) := by
    induction s using Finset.induction_on with
    | empty => simpa only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, sdiff_empty] using hc
    | @insert a s _ ih =>
      rw [Finset.set_biUnion_insert, union_comm, ← sdiff_sdiff]
      rcases cut ih (U a) with hd | ⟨z, hz, hzy, hcover, hs⟩
      · exact hd
      have he : K ∩ ((⋃ b ∈ s, U b)ᶜ ∩ closure {z}) =
          (K \ ⋃ b ∈ s, U b) ∩ closure {z} := by
        ext
        simp only [mem_inter_iff, mem_sdiff, mem_compl_iff, and_assoc]
      exact (hbad a ((⋃ b ∈ s, U b)ᶜ ∩ closure {z})
        ((isOpen_biUnion (fun b _ ↦ hu b)).isClosed_compl.inter isClosed_closure)
        (by rwa [he]) z hz hzy (by rwa [he])).elim
  obtain ⟨x, hx, -⟩ := del F y hy (specLE_refl _)
  exact hx.2 (hf hx.1)

end TopologyByExample.ScottDenseLower
