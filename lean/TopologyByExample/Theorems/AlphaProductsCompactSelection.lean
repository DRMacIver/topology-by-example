/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsCompact
public import TopologyByExample.Theorems.AlphaProductsCompactRows
public import TopologyByExample.Theorems.AlphaProductsCompactFans
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Fréchet–Urysohn products with an α₃ factor

Given a point (x,y) in the closure of A, first approach it in the
first coordinate by points (z,y) of the sequential closure of A.
The sequences tending to these points can be thinned simultaneously
in the second coordinate by α₃.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.CompactProducts

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The second stage of sequential closure can be taken along a single fibre. -/
theorem fibre [SequentialSpace X] (hl : Clusters X) (hy : StronglyFrechetUrysohn Y)
    {A : Set (X × Y)} {x : X} {y : Y} (h : (x, y) ∈ closure A) :
    x ∈ closure {z | (z, y) ∈ seqClosure A} := by
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨V, hd, hv, he⟩ := hl U hu x hx
  let B (n : ℕ) := {w : Y | ∃ v ∈ V n, (v, w) ∈ A}
  have hB : Antitone B := by
    rintro i j hij w ⟨v, hv, ha⟩
    exact ⟨v, hd hij hv, ha⟩
  have hc (n) : y ∈ closure (B n) := by
    refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
    obtain ⟨p, hp, hp'⟩ := mem_closure_iff_nhds.mp h _ (prod_mem_nhds (hv n) hw)
    exact ⟨_, hp.2, _, hp.1, hp'⟩
  obtain ⟨w, hw, ht⟩ := hy B y hB hc
  choose v hV ha using hw
  obtain ⟨p, hp, hcl⟩ := he v hV
  have : RadialMore.Pseudo X := RadialMore.pseudo_seq
  obtain ⟨z, hz, φ, hφ, hv'⟩ := RadialMore.Pseudo.subsequence_in_open hu hp hcl
  exact ⟨z, hz, fun n ↦ (v (φ n), w (φ n)), fun _ ↦ ha _,
    hv'.prodMk_nhds (ht.comp hφ.tendsto_atTop)⟩

/-- Sequentiality suffices on the first factor for a sequential product. -/
theorem sequential_of_clusters [SequentialSpace X] (hl : Clusters X)
    (hy : StronglyFrechetUrysohn Y) : SequentialSpace (X × Y) := by
  refine ⟨fun A ha ↦ isClosed_of_closure_subset ?_⟩
  rintro ⟨x, y⟩ h
  have hc : IsClosed {z | (z, y) ∈ A} := IsSeqClosed.isClosed fun _ _ hv ht ↦
    ha hv (ht.prodMk_nhds tendsto_const_nhds)
  refine hc.closure_subset (closure_mono ?_ (fibre hl hy h))
  rintro z ⟨u, hu, ht⟩
  exact ha hu ht

/-- A sequential preregular space of pointwise countable type times a
strongly Fréchet–Urysohn space is sequential. -/
theorem sequential_type [SequentialSpace X] [R1Space X] (h : PointwiseCountableType X)
    (hy : StronglyFrechetUrysohn Y) : SequentialSpace (X × Y) :=
  sequential_of_clusters (clusters_type h) hy

variable [FrechetUrysohnSpace X] [FrechetUrysohnSpace Y] [Space .three Y]

/-- A clustering condition on the first factor gives a Fréchet–Urysohn
product with a Fréchet–Urysohn α₃ space. -/
theorem frechet_of_clusters (hl : Clusters X) : FrechetUrysohnSpace (X × Y) := by
  have : CountablyTightSpace X := CompactHausdorff.sequential_countablyTight
  have : Space .four Y := three_four inferInstance
  refine ⟨fun _ ⟨_, _⟩ h ↦ ?_⟩
  obtain ⟨v, hv, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _
    (fibre hl StronglyFrechetUrysohn.of_alphaFour h)
  exact collapse (StronglyFrechetUrysohn.of_strongFan (strong_fan hl)) inferInstance ht hv

/-- A regular countably compact Fréchet–Urysohn space times a Fréchet–Urysohn
α₃ space is Fréchet–Urysohn. -/
theorem frechet [RegularSpace X] [CountablyCompactSpace X] : FrechetUrysohnSpace (X × Y) :=
  frechet_of_clusters clusters_regular

/-- A core-compact Fréchet–Urysohn space times a Fréchet–Urysohn α₃ space
is Fréchet–Urysohn. -/
theorem frechet_core [CoreCompactSpace X] : FrechetUrysohnSpace (X × Y) :=
  frechet_of_clusters clusters_core

/-- A preregular Fréchet–Urysohn space of pointwise countable type times
a Fréchet–Urysohn α₃ space is Fréchet–Urysohn. -/
theorem frechet_type [R1Space X] (h : PointwiseCountableType X) : FrechetUrysohnSpace (X × Y) :=
  frechet_of_clusters (clusters_type h)

end TopologyByExample.Alpha.CompactProducts
