/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SouslinDowker.Collectionwise
public import TopologyByExample.Spaces.SouslinDowker.Realcompact
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.TinyBundle018
import Mathlib.Topology.Metrizable.Urysohn

/-!
# The locally compact Dowker space under the binary Souslin tree hypothesis

The construction and its proofs apply to any splitting normal Souslin tree with
distinct branches at limit levels. Here we collect the conclusions and specialize
to the library's binary tree assumption. Neither the continuum hypothesis nor a
separate guessing hypothesis is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.SouslinDowker

open Filter Topology TopologicalSpace
open scoped Cardinal

namespace Point

variable {T : Tree}

instance : Infinite (Point T) :=
  Cardinal.aleph0_le_mk_iff.mp (by rw [cardinality]; exact Cardinal.aleph0_le_aleph 1)

instance : LocallyCountableSpace (Point T) where
  out p := by
    obtain ⟨u, hu, hp, hc⟩ := locally_countable p
    exact ⟨u, hu.mem_nhds hp, hc⟩

instance : LocallyMetrizableSpace (Point T) where
  out p := by
    obtain ⟨u, hu, hp, hc⟩ := locally_countable p
    have : Countable u := hc
    exact ⟨u, hu.mem_nhds hp, inferInstance⟩

instance : HereditarilyRealcompactSpace (Point T) := ⟨realcompact_subspace⟩

instance : RealcompactSpace (Point T) := realcompact_of_hereditary

/-- The product with the closed unit interval is not normal. -/
theorem not_normal_prod_unitInterval (T : Tree) : ¬NormalSpace (Point T × unitInterval) :=
  not_normalSpace_prod_unitInterval_of_not_countablyParacompactSpace
    (not_countablyParacompact T)

/-- Every neighbourhood at a point on the first positive rank at a limit level meets
the bottom rank. This gives an explicit nontrivial convergent sequence. -/
theorem convergent_sequence (T : Tree) : ∃ (u : ℕ → Point T) (p : Point T),
    (∀ n, u n ≠ p) ∧ Tendsto u atTop (𝓝 p) := by
  obtain ⟨a, _, ha, _⟩ := T.simultaneous (fun _ : ℕ ↦ ∅) ⊥
  obtain ⟨x, hx⟩ := T.onto a
  let p : Point T := ⟨x, 1⟩
  have hl : IsSuccLimit p.ht := by change IsSuccLimit (T.height x); rwa [hx]
  choose y _ hy using fun n ↦ (valid p).horizontal hl n 0 rfl
  refine ⟨fun n ↦ ⟨y n, 0⟩, p, fun n h ↦ Nat.zero_ne_one (congrArg rank h), ?_⟩
  intro s hs
  obtain ⟨k, _, hk⟩ := (basis p).mem_iff.mp hs
  change {n : ℕ | (⟨y n, 0⟩ : Point T) ∈ s} ∈ atTop
  exact mem_of_superset (Ici_mem_atTop k) fun n hn ↦ hk (tail_mono _ _ hn (hy n))

/-- The square also fails to be normal. -/
theorem not_normal_square (T : Tree) : ¬NormalSpace (Point T × Point T) := by
  intro h
  obtain ⟨u, p, hu, ht⟩ := convergent_sequence T
  exact not_countablyParacompact T (countablyParacompactSpace_of_normalSpace_prod_of_tendsto hu ht)

end Point

open SuslinLine

/-- A fixed witness from the binary Souslin tree assumption. -/
noncomputable abbrev Space (h : ExistsBinarySouslinTree) := Point (ofBinary (Classical.choice h))

/-- The Dowker property for the chosen space. -/
theorem dowker (h : ExistsBinarySouslinTree) : DowkerSpace (Space h) :=
  Point.dowker _

/-- A splitting binary Souslin tree yields a first-countable locally compact Dowker
space of cardinality `ℵ₁`. The witness is also locally countable, zero-dimensional,
collectionwise normal and hereditarily realcompact. -/
theorem exists_of_binary (h : ExistsBinarySouslinTree) :
    ∃ (X : Type) (_ : TopologicalSpace X), DowkerSpace X ∧
      FirstCountableTopology X ∧ LocallyCompactSpace X ∧ Cardinal.mk X = ℵ₁ ∧
      LocallyCountableSpace X ∧ ZeroDimensionalSpace X ∧ CollectionwiseNormalSpace X ∧
      HereditarilyRealcompactSpace X ∧ RealcompactSpace X :=
  ⟨Space h, inferInstance, dowker h, inferInstance, inferInstance, Point.cardinality _,
    inferInstance, inferInstance, inferInstance, inferInstance, inferInstance⟩

end TopologyByExample.SouslinDowker
