/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.MengerNotHurewicz
public import TopologyByExample.Theorems.MillerStageCurves
public import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.Theorems.TinyBundle045
public import TopologyByExample.Spaces.LeafBundle028
public import TopologyByExample.Spaces.SparseTwin057
public import TopologyByExample.Spaces.TinyBundle002
public import TopologyByExample.Spaces.VanMill.Construction
public import TopologyByExample.Spaces.VanMill.Main
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# A partial graph meeting every large horizontal section

Index the paired Bernstein recursion by all pairs consisting of an uncountable
closed subset of the real line and a point of the second factor. Use the first
choice from each pair for the graph and reserve the other one forever.
Each horizontal section meets every uncountable closed subset of the line.
On the other hand, every compact subset of the graph is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.BernsteinGraph

open BernsteinUncountableClosed (UClosed)
open BernsteinRecursion (Index)

variable (Y : Type) [Nonempty Y] [TopologicalSpace Y] [SecondCountableTopology Y] [T0Space Y]

/-- There are continuum many tasks. -/
theorem card_tasks : #(UClosed × Y) = 𝔠 := by
  apply le_antisymm
  · rw [mk_prod, BernsteinUncountableClosed.cardinal_family]
    simpa using (mul_le_mul' (le_refl 𝔠)
      (cardinal_mk_le_continuum_of_secondCountable_t0 (X := Y))).trans_eq continuum_mul_self
  · rw [← BernsteinUncountableClosed.cardinal_family]
    exact mk_le_of_injective (f := fun C ↦ (C, Classical.arbitrary Y))
      (fun _ _ h ↦ congrArg Prod.fst h)

/-- The prescribed closed set and horizontal level at each stage. -/
def task : Index ≃ UClosed × Y :=
  (Cardinal.eq.mp (BernsteinRecursion.cardinal_index.trans (card_tasks Y).symm)).some

/-- The two new abscissas chosen at the given stage. -/
def points : Index → ℝ × ℝ :=
  BernsteinRecursion.pairs (fun a ↦ (task Y a).1.val)
    (fun _ ↦ BernsteinUncountableClosed.cardinal_member _)

/-- The partial graph, taking the first abscissa at each prescribed level. -/
def graph : Set (ℝ × Y) := range fun a ↦ ((points Y a).1, (task Y a).2)

variable {Y}

/-- No vertical line meets the graph twice. -/
theorem graph_injOn : Set.InjOn Prod.fst (graph Y) := by
  rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ h
  have he : a = b := BernsteinRecursion.first_injective (fun a ↦ (task Y a).1.val)
    (fun _ ↦ BernsteinUncountableClosed.cardinal_member _) h
  rw [he]

/-- A horizontal section considered as a subset of the product. -/
def horizontal (y : Y) : Set (ℝ × Y) := graph Y ∩ Prod.snd ⁻¹' {y}

/-- At every horizontal level the graph meets every uncountable closed set of abscissas. -/
theorem meets (y : Y) (C : Set ℝ) (hc : IsClosed C) (hu : ¬ C.Countable) :
    (C ∩ {x | (x, y) ∈ graph Y}).Nonempty := by
  obtain ⟨a, ha⟩ := (task Y).surjective (⟨C, hc, hu⟩, y)
  have hp : (points Y a).1 ∈ (task Y a).1.val :=
    (BernsteinRecursion.pairs_spec (fun a ↦ (task Y a).1.val)
      (fun _ ↦ BernsteinUncountableClosed.cardinal_member _) a).1
  refine ⟨(points Y a).1, by rwa [ha] at hp, a, ?_⟩
  exact Prod.ext rfl (congrArg (fun z : UClosed × Y ↦ z.2) ha)

/-- The graph omits an entire vertical line above every uncountable closed set. -/
theorem omits (C : Set ℝ) (hc : IsClosed C) (hu : ¬ C.Countable) :
    ∃ x ∈ C, x ∉ Prod.fst '' graph Y := by
  obtain ⟨a, ha⟩ := (task Y).surjective (⟨C, hc, hu⟩, Classical.arbitrary Y)
  have hp : (points Y a).2 ∈ (task Y a).1.val :=
    (BernsteinRecursion.pairs_spec (fun a ↦ (task Y a).1.val)
      (fun _ ↦ BernsteinUncountableClosed.cardinal_member _) a).2.1
  refine ⟨(points Y a).2, by rwa [ha] at hp, ?_⟩
  rintro ⟨_, ⟨b, rfl⟩, he⟩
  exact (BernsteinRecursion.disjoint_ranges (fun a ↦ (task Y a).1.val)
    (fun _ ↦ BernsteinUncountableClosed.cardinal_member _)).le_bot
      ⟨⟨b, he⟩, mem_range_self a⟩

/-- Every compact subset of the partial graph is countable. -/
theorem compact_countable {K : Set (ℝ × Y)} (hc : IsCompact K) (hs : K ⊆ graph Y) :
    K.Countable := by
  have h : (Prod.fst '' K).Countable := by
    by_contra hu
    obtain ⟨x, hx, hn⟩ := omits (Y := Y) _ (hc.image continuous_fst).isClosed hu
    exact hn (image_mono hs hx)
  exact (mapsTo_image Prod.fst K).countable_of_injOn (graph_injOn.mono hs) h

/-- Each horizontal section is uncountable. -/
theorem horizontal_not_countable (y : Y) : ¬ (horizontal y).Countable := by
  intro hc
  let S : Set ℝ := {x : ℝ | (x, y) ∈ graph Y}
  have hS : S.Countable := by
    apply (hc.image Prod.fst).mono
    exact fun x hx ↦ ⟨(x, y), ⟨hx, rfl⟩, rfl⟩
  have : Countable S := hS.to_subtype
  have hr : (⋂ x : S, {x.val}ᶜ) ∈ residual ℝ :=
    countable_iInter_mem.mpr fun x ↦
      residual_of_dense_open isOpen_compl_singleton (dense_compl_singleton x.val)
  obtain ⟨D, hd, hg, he⟩ := mem_residual.mp hr
  obtain ⟨x, hx, hx'⟩ := (VanMill.dense_inter_of_meets_closed (meets y) hg he).nonempty
  exact mem_iInter.mp (hd hx) ⟨x, hx'⟩ rfl

/-- A horizontal section cannot be a countable union of compact sets. -/
theorem horizontal_not_isSigmaCompact (y : Y) : ¬ IsSigmaCompact (horizontal y) := by
  rintro ⟨F, hc, he⟩
  apply horizontal_not_countable y
  rw [← he]
  exact countable_iUnion fun n ↦ compact_countable (hc n)
    ((subset_iUnion F n).trans (he.le.trans inter_subset_left))

end TopologyByExample.BernsteinGraph
