/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.StableZero
import Mathlib.Topology.Sequences

/-!
# Representing simultaneous evaluation limits

One sequence of packets has two sorts of limits: the individual
coefficients and the eventual responses to all tests. The second
limit is determined by the first when both exist.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

/-- An assignment of a binary value to every test. -/
abbrev Responses := ↥(fullSubgroup V) → Scalar

/-- All the test responses of a fixed packet. -/
def reply (u : Packet) : Responses := fun g ↦ pairing g.val u

theorem reply_add (u v : Packet) : reply (u + v) = reply u + reply v :=
  funext fun _ ↦ map_add _ _ _

theorem reply_injective : Injective reply := by
  intro u v h
  exact packet_eq_of_pairings fun g hg ↦ congrFun h ⟨g, hg⟩

theorem reply_single (x : V) :
    reply (Finsupp.single x 1) = fun g ↦ g.val x :=
  funext fun _ ↦ pairing_single _ x

theorem exists_pointLimit (f : ℕ → Packet) :
    ∃ (A : Full) (s : ℕ → ℕ), StrictMono s ∧ PointLimit (f ∘ s) A := by
  obtain ⟨A, s, hs, he⟩ := CompactSpace.tendsto_subseq (fun n ↦ (f n : Full))
  refine ⟨A, s, hs, fun x ↦ ?_⟩
  exact (tendsto_pi_nhds.mp he x) ((isOpen_discrete ({A x} : Set Scalar)).mem_nhds rfl)

/-- One sequence realizes both a coefficient limit and an evaluation limit. -/
def Represents (A : Full) (c : Responses) : Prop :=
  ∃ f : ℕ → Packet, PointLimit f A ∧ ∀ g, ∀ᶠ n in atTop, reply (f n) g = c g

variable {A B : Full} {c d : Responses}

theorem Represents.packet (u : Packet) : Represents u (reply u) :=
  ⟨fun _ ↦ u, fun _ ↦ Eventually.of_forall fun _ ↦ rfl,
    fun _ ↦ Eventually.of_forall fun _ ↦ rfl⟩

theorem Represents.zero : Represents 0 0 :=
  ⟨fun _ ↦ 0, fun _ ↦ Eventually.of_forall fun _ ↦ rfl,
    fun _ ↦ Eventually.of_forall fun _ ↦ map_zero _⟩

theorem Represents.add (h : Represents A c) (k : Represents B d) :
    Represents (A + B) (c + d) := by
  obtain ⟨f, hp, hf⟩ := h
  obtain ⟨u, hq, hu⟩ := k
  refine ⟨fun n ↦ f n + u n, fun x ↦ ?_, fun g ↦ ?_⟩
  · filter_upwards [hp x, hq x] with n hn hn'
    rw [Finsupp.add_apply, hn, hn', Pi.add_apply]
  · filter_upwards [hf g, hu g] with n hn hn'
    rw [reply_add, Pi.add_apply, hn, hn', Pi.add_apply]

theorem Represents.null (h : Represents A 0) : NullLimit A := by
  obtain ⟨f, hp, hf⟩ := h
  exact ⟨f, fun g hg ↦ hf ⟨g, hg⟩, hp⟩

theorem Represents.eq_zero (h : Represents 0 c) : c = 0 := by
  obtain ⟨f, hp, hf⟩ := h
  have hs : StablePackets f := by
    intro g hg
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hf ⟨g, hg⟩)
    exact ⟨N, fun i hi j hj ↦ (hN i hi).trans (hN j hj).symm⟩
  funext g
  obtain ⟨_, h₁, h₂⟩ := ((hf g).and (hs.null hp g.val g.property)).exists
  exact h₁.symm.trans h₂

theorem Represents.unique (h : Represents A c) (k : Represents A d) : c = d := by
  have hh := h.add k
  rw [ZModModule.add_self] at hh
  exact add_right_cancel (hh.eq_zero.trans (ZModModule.add_self d).symm)

end TopologyByExample.ConnectedCuts.Boolean
