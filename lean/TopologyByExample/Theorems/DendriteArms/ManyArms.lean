/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteArms.Toggle
public import TopologyByExample.Theorems.DendriteArms.Shifts
public import TopologyByExample.Theorems.DendriteArms.Accumulation
public import TopologyByExample.Theorems.DendriteIsolation.Finite

/-!
# Nonisolation for an infinite branch set finite on arcs

A finite invariant subset of the accumulation set of branches
provides a place to change the simple-arm test. The cut orders in the
discarded directions fit into the retained directions. Thus the original
and pruned dendrites map monotonically onto one another.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteIsolation

namespace TopologyByExample.DendriteArms

variable {X : Type} [TopologicalSpace X]

/-- Every subdendrite is the image of a monotone retraction. -/
theorem retract [DendriteC2.Tree X] {K : Set X} [DendriteC2.Tree K] :
    ∃ f : X → K, MonotoneOnto f ∧ ∀ x : K, f x.val = x := by
  obtain ⟨r⟩ := ‹DendriteC2.Tree K›.toConnectedSpace.toNonempty
  have he : Placed r.val (fun x : Position r univ ↦ x.val.val) :=
    fun x y ↦ (arc_subtype x.val r y.val).symm
  have hg : Cuts r (Position.val (r := r) (A := univ)) := by
    refine ⟨Position.placed _ _, fun x y h ↦ ?_⟩
    obtain ⟨z, hu, hv⟩ := h.between
    exact ⟨⟨z, mem_univ _⟩, hu, hv⟩
  obtain ⟨f, hf, -, h⟩ := he.map hg
  exact ⟨f, hf, fun x ↦ h ⟨x, mem_univ _⟩⟩

/-- A dendrite with infinitely many branches, but finitely many on
each arc, is not isolated under mutual monotone surjectivity. -/
theorem not_isolated_of_finiteOnArcs (hX : DendriteSpace X)
    (hi : (branches X).Infinite) (ha : FiniteOnArcs X) : ¬ Isolated X := by
  classical
  have := tree_of_dendrite hX
  have : MetrizableSpace X := hX.2.1
  let _ := metrizableSpaceMetric X
  obtain ⟨F, hs, ⟨p, hp⟩, hfin, hinv⟩ := exists_invariant ha.closed (branches_countable X) hi
  obtain ⟨A, hc, hd⟩ := exists_countable_arcDense X
  obtain ⟨_, he, hb⟩ := ha.directions (hs hp)
  obtain ⟨d, he', hb', hf⟩ := fits_subsequence hc he hb
  obtain ⟨σ, hσ, hk, hfits⟩ := shifts hc he' hb' hf
  obtain ⟨u, hu⟩ := (d 0).nonempty
  let t := if HasArm p then p else u
  have hK := dendrite_prune hX (d 0) t
  have := tree_of_dendrite hK
  have hbase := branch_base he' hb' t
  have harm : HasArm (base (d 0) t) ↔ ¬ HasArm p := by
    by_cases h : HasArm p
    · have ht : t = p := by simp [t, h]
      have := tree_of_dendrite (dendrite_prune hX (d 0) p)
      rw [ht]
      exact iff_of_false (no_arm _) (not_not.mpr h)
    have hm : t ∈ (d 0).val := by simp [t, h, hu]
    exact iff_of_true (has_arm hm) h
  obtain ⟨f, hf, -⟩ := retract (K := prune (d 0) t)
  obtain ⟨e, het⟩ := place_prune (t := t) hσ hk hfits
  obtain ⟨g, hg, -⟩ := het.map (Position.cuts p hd)
  intro h
  exact no_homeomorph hbase harm hfin
    (hs.trans ((isClosed_iff_derivedSet_subset _).mp ha.closed)) hinv hp
    (h _ hK ⟨f, hf⟩ ⟨g, hg⟩)

end TopologyByExample.DendriteArms
