/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneDendrites.Monotone
public import TopologyByExample.Theorems.MonotoneDendrites.Countable

/-!
# Better quasi ordering of dendrites by monotone maps

Apply the comparison theorem for countable semilinear orders to arc-dense
sets of cuts. A compatible pair yields a monotone surjection from the later
dendrite onto the earlier one. The map can be required to respect one
arbitrarily prescribed root in each dendrite.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

namespace TopologyByExample.MonotoneDendrites

open BetterQuasiOrder

variable {I : Type*} {X : I → Type} [∀ i, TopologicalSpace (X i)]

/-- Better quasi ordering of an arbitrary family of rooted dendrites by
existence of a root-preserving monotone surjection in the reverse direction. -/
theorem rooted_bqo (h : ∀ i, DendriteSpace (X i)) (r : ∀ i, X i) :
    IsBQO (fun i j ↦ ∃ f : X j → X i, MonotoneOnto f ∧ f (r j) = r i) := by
  have ht : ∀ i, DendriteC2.Tree (X i) := fun i ↦ tree_of_dendrite (h i)
  have ha (i) : ∃ A : Set (X i), A.Countable ∧ ArcDense A := by
    have hm : MetrizableSpace (X i) := (h i).2.1
    let _ := metrizableSpaceMetric (X i)
    exact exists_countable_arcDense _
  choose A hc hd using ha
  let T (i) := Position (r i) (A i)
  have : ∀ i, Countable (T i) := fun i ↦ Position.countable _ (hc i)
  have he := TreeEmbedding.Semilinear.family fun i ↦ Position.semilinear (r i) (A i)
  intro B g hg hm
  obtain ⟨S, hs, ⟨e⟩⟩ := he B g hg hm
  obtain ⟨f, hf, hr, -⟩ := ((Position.placed _ _).comp e).map (Position.cuts _ (hd _))
  exact ⟨S, hs, f, hf, hr⟩

/-- In any sequence of dendrites, one admits a monotone surjection onto
a strictly earlier member. -/
theorem monotone_pair (Y : ℕ → Type) [∀ i, TopologicalSpace (Y i)]
    (h : ∀ i, DendriteSpace (Y i)) :
    ∃ i j, i < j ∧ ∃ f : Y j → Y i, MonotoneOnto f := by
  have hn (i) : Nonempty (Y i) := (h i).2.2.1.toNonempty
  obtain ⟨i, j, hij, f, hf, -⟩ :=
    (rooted_bqo h fun i ↦ Classical.choice (hn i)).wellQuasiOrdered id
  exact ⟨i, j, hij, f, hf⟩

end TopologyByExample.MonotoneDendrites
