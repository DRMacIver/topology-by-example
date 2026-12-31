/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReserve.Rule
public import TopologyByExample.Forcing.Orbit.Future

/-!
# The ground parameters for the reserved stages

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitReserve

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {α β g h ξ : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

open OrbitProduct

/-- The flag is zero when we want free sets. Otherwise we preserve a second tree. -/
structure Scheme (p : Orbit.Plan M) where
  /-- Flag for free stages. -/
  t : ZFSet.{u}
  /-- The orders to be visited. -/
  X : ZFSet.{u}
  /-- A map of labels constant under array shifts. -/
  w : ZFSet.{u}
  /-- Requests for the reserved stages. -/
  d : ZFSet.{u}
  plain : p.Y = ∅
  flag : t ∈ M.carrier
  mem : X ∈ M.carrier
  values : w ∈ M.carrier
  schedule : d ∈ M.carrier
  pre : ∀ S ∈ X, Hechler.IsPre W S
  labels : Labels W w
  stable : ∀ g ∈ Γ, ∀ i ∈ W, apply w (apply (shift W Γ p.e g) i) = apply w i
  visits : ∀ α ∈ κ, apply d α ∈ X
  late : ∀ S ∈ X, ∀ α ∈ κ, ∃ β ∈ κ, α ∈ β ∧ apply p.k β ∉ zfNat 4 ∧ apply d β = S

namespace Scheme

variable {p : Orbit.Plan M} {q : Scheme p} {hα : α ∈ aleph2In M.carrier}

local notation "P" => B.poset (B.index_lt hα)

/-- The stage choices of the book. -/
@[expose] def Runs (q : Scheme p) (B : Book M) : Prop :=
  ∀ α, ∀ hα : α ∈ κ, ∀ G, ∀ hG : IsGeneric (B.poset (B.index_lt hα)) G,
    Rule (M.extend _ hG).carrier (B.rel hα G) (genericSet (B.poset (B.index_lt hα)) G)
      α p.R p.A p.C p.F p.D p.z p.j p.k p.L p.e q.t q.X q.w q.d

/-- An ordinary stage or the first coordinate is unchanged. -/
theorem Runs.first (s : q.Runs B) (hα : α ∈ κ) (hs : α = ∅ ∨ apply p.k α ∈ zfNat 3) :
    p.At B hα := by
  intro G hG
  obtain ⟨_, _, r, h⟩ := s α hα G hG
  rwa [h.first hs]

theorem Runs.decision (s : q.Runs B) (hn : α ≠ ∅) (hg : IsGeneric P G) :
    Decision (M.extend _ hg).carrier W q.t q.X q.w q.d α (apply p.k α)
      (p.proposed (M.extend _ hg).carrier α (genericSet P G)) (B.rel hα G) := by
  obtain ⟨r, _, hr, h⟩ := s α hα G hg
  rcases hr with ⟨he, -⟩ | ⟨-, rfl⟩
  · exact (hn he).elim
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := B.subset_ext _ hg
  have hw := B.aleph1_stage _ hg
  rw [fsDomain_eq_of_subset hv hw (trans aleph2In_mem hα), Orbit.Plan.flips_eq hv hw, hw] at h
  exact h

theorem Runs.reserved (s : q.Runs B) (hn : α ≠ ∅) (hk : apply p.k α ∉ zfNat 4)
    (hg : IsGeneric P G) : B.rel hα G = copy W q.w (apply q.d α) :=
  (s.decision (hα := hα) hn hg).last hn hk

theorem Runs.free (s : q.Runs B) (hn : α ≠ ∅) (hk : apply p.k α = zfNat 3)
    (hg : IsGeneric P G) :
    (Allowed (M.extend _ hg).carrier W q.t q.X (p.proposed (M.extend _ hg).carrier α
      (genericSet P G)) ∧ B.rel hα G = p.proposed (M.extend _ hg).carrier α (genericSet P G)) ∨
      (¬ Allowed (M.extend _ hg).carrier W q.t q.X (p.proposed (M.extend _ hg).carrier α
        (genericSet P G)) ∧ B.rel hα G = ZFSet.prod W W) := by
  have h := s.decision (hα := hα) hn hg
  rw [hk] at h
  exact h.third hn

end Scheme

end TopologyByExample.Forcing.OrbitReserve
