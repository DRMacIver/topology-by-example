/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Fixed
public import TopologyByExample.Forcing.Orbit.Recovery
public import TopologyByExample.Forcing.OrbitReals.Cone

/-!
# A node anchors any countable family of tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {M : CTM.{u}} {B : Book M}
  {R D π N z j e C Y A p q i α β g h : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

open OrbitTree

/-- Fixing all conditions in a given countable family by each sufficiently high
singleton flip yields an anchor. Decide a branch node high enough to see every
flip which might affect the family. -/
theorem Table.anchored (t : Table M.carrier π e C Y A)
    (l : Layout M.carrier R D π N z j e C Y) (f : First B R)
    {hα : B.Index α} (a : Action (B.poset hα) W A) (hpos : ∅ ∈ α)
    (hG : IsGeneric (B.poset hα) G)
    (hfix : ∀ E ∈ M.carrier, E ⊆ fsDomain M.carrier α → IsCountableIn M.carrier E →
      ∃ ξ ∈ W, ∀ δ ∈ apply C α, ξ ∈ δ → ∀ p ∈ E, apply (apply A {δ}) p = p) :
    Anchored (B.poset hα) W A (apply C α) G := by
  intro E he hs hc
  obtain ⟨ξ, hξ, hh⟩ := hfix E he hs hc
  obtain ⟨p, hp, hp'⟩ := OrbitReals.node_on_cone hG l.start.table (trans aleph1In_mem hξ)
    (trans l.start.nodes (f.node_mem l hG hpos hξ))
  refine ⟨p, hp, fun g hg hgc hpg q hq ↦ ?_⟩
  have h := hp' _ (a.generic hg hG) hpg
  rw [t.branch_flip l f a hg hG hpos] at h
  exact t.fixed l hg (Book.domain_mono B.index_top hα (B.index_subset hα) (hs hq))
    fun δ hδ ↦ hh δ (hgc hδ) (above hg hξ h hδ) q hq

end TopologyByExample.Forcing.Orbit
