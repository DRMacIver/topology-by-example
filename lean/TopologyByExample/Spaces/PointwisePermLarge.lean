/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermExchange
public import TopologyByExample.Spaces.PointwisePermSmall

/-!
# Centralizers on large sets

If the underlying set has cardinality larger than the continuum,
then every finite family of permutations commutes with a nonidentity
countably supported permutation. This gives a precise discreteness
test for the full symmetric group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal

namespace Data

variable (d : Data) (H : Subgroup d.Space)

theorem exchange_equivariant {x y : d.I} (he : d.fixers H x = d.fixers H y)
    (hn : y ∉ d.orbit H x) (g : H) (z : d.I) :
    d.exchange H x y (d.act g.val z) = d.act g.val (d.exchange H x y z) := by
  by_cases hx : z ∈ d.orbit H x
  · obtain ⟨h, rfl⟩ := hx
    rw [d.exchange_left H he h]
    exact d.exchange_left H he (g * h)
  by_cases hy : z ∈ d.orbit H y
  · obtain ⟨h, rfl⟩ := hy
    rw [d.exchange_right H he hn h]
    exact d.exchange_right H he hn (g * h)
  rw [d.exchange_fixed H hx hy, d.exchange_fixed H (d.orbit_free H hx g)
    (d.orbit_free H hy g)]

theorem not_rigid_large [Countable H] (hc : d.ContainsCountable) (hi : 𝔠 < #d.I) :
    ¬ d.Rigid H := by
  obtain ⟨x, y, he, hn⟩ := d.repeated_fixers H hi
  have hv := d.exchange_involutive H he hn
  let f : Equiv.Perm d.I := ⟨_, _, hv, hv⟩
  have hc' : (moved f).Countable := by
    have h (u : d.I) : (d.orbit H u).Countable := countable_range _
    apply ((h x).union (h y)).mono
    intro z hz
    by_contra h
    exact hz (d.exchange_fixed H (fun hx ↦ h (Or.inl hx)) (fun hy ↦ h (Or.inr hy)))
  intro hr
  have hf : d.ofPerm _ (hc f hc') = 1 := by
    apply hr
    intro g hg
    apply d.act_injective
    ext z
    exact d.exchange_equivariant H he hn ⟨g, hg⟩ z
  have he' : f x = x := congrArg (fun g ↦ d.act g x) hf
  have hy : f x = y := d.exchange_left H he 1
  exact hn ⟨1, he'.symm.trans hy⟩

theorem centralizer_large (hc : d.ContainsCountable) (hi : 𝔠 < #d.I) :
    ¬ @DiscreteTopology d.Space d.centralizerTopology := by
  intro hd
  obtain ⟨S, hs, hr⟩ := d.rigid_of_discrete hd
  have : Countable (Subgroup.closure S) := countable_generated hs.countable
  exact d.not_rigid_large _ hc hi fun g hg ↦ hr g (fun s hs ↦ hg s (Subgroup.subset_closure hs))

theorem centralizer_full (h : d.Full) :
    @DiscreteTopology d.Space d.centralizerTopology ↔ #d.I ≤ 𝔠 :=
  ⟨fun hd ↦ le_of_not_gt fun hi ↦ d.centralizer_large (fun f _ ↦ h f) hi hd,
    d.centralizer_small h⟩

end Data

end TopologyByExample.PointwisePerm
