/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Step.Reflect
public import TopologyByExample.Forcing.Capture.Iteration.Step.Pull

/-!
# Matching the prescribed value at the final coordinate

At a fixed tuple and guide, a condition can force every letter outside
the old slalom to be a pure answer. Passing to its tag gives a
matching condition at the successor cut with the same implications.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStep

open TransitiveModel CaptureTraces CaptureFrame CaptureBorel CaptureLists
open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureSucc
open PartitionForcing
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph)

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {X Y H S A B U Z L E D F T m n p q r z t x y a b i j k l s u v w d f : ZFSet.{u}}
  {G K W : Set ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f (insert j j)} {c : ℕ → ℕ}

open CaptureWords

/-- The list provided by the last forcing over a fixed prefix generic.
At any fixed guide, one list works simultaneously for all tuples.
It may be replaced by an old list modulo finitely many relevant letters. -/
def LocalEstimate (J : C.Iter f (insert j j)) (X : ZFSet.{u}) : Prop :=
  ∀ G, ∀ hG : IsGeneric J.prev.poset G,
    ∀ m ∈ ZFSet.omega.{u}, ∀ c, Budget M.carrier c →
    ∀ Y H, Alphabet M.carrier Y H → ∀ E, Names J.poset X m H E →
    ∀ s, C.Pattern j s → ∃ L, Slim (M.extend _ hG).carrier Y c L ∧
      ∀ t ∈ tuples M.carrier X m,
      ∀ D ∈ M.carrier, ((L ∩ H) \ D).toSet.Finite →
      ∀ F, Projects J.prev J s X m H E F →
        ∃ p, Follows J j s G p ∧ Safe J.prev J H E F D t p

/-- A tag for the condition supplied by the last forcing turns its
discrepancy bound into a matching comparison on the successor. -/
theorem matching {π : ZFSet.{u} → ZFSet.{u}} {ξ : ZFSet.{u}} (hG : IsGeneric J.prev.poset G)
    {Q : ForcingPoset (M.extend _ hG).carrier} (d : DenseMap (J.quotient J.prev hG) Q π)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (ht : t ∈ tuples M.carrier X m)
    (hh : H ∈ M.carrier) (hd : D ∈ M.carrier)
    (he : Names J.poset X m H E) (hf : Projects J.prev J s X m H E F)
    (hk : k ∈ C.indices) (hsk : ZFSet.pair j k ∈ s) (hξ : ξ ∈ aleph1In M.carrier)
    (hπ : π (push j J.prev.poset.one (ZFSet.pair k ξ)) = p)
    (hB : ∀ a ∈ H, apply B a = d.pull (tuples M.carrier X m) (apply E a))
    (h : ∀ K, IsGeneric Q K → p ∈ K → ∀ a ∈ H, a ∉ D → Happens (apply B a) K t →
      ∃ q ∈ J.poset.P, restrict q j ∈ G ∧ Matches j (insert j j) s q C.indices ∧
        CaptureEvents.Forces J.poset (apply E a) q t) :
    ∃ q, Follows J j s G q ∧ Safe J.prev J H E F D t q := by
  have h₀ := J.prev.mem_iff.mp J.prev.poset.one_mem_P
  have hent : ZFSet.pair k ξ ∈ entries M.carrier wide := mem_entries.mpr ⟨hk, hξ⟩
  refine reflect (sub_succ _) hG d hx hm ht hh hd he hf.names
    ⟨J.mem_iff.mpr (h₀.push J.last_mem hent), by rw [push_cut h₀]; exact hG.one_mem,
      push_matches h₀ J.last_mem hk hξ hsk⟩ ?_
  intro K hK hp a ha had hat
  rw [hπ] at hp
  obtain ⟨q, hq, hu, hmq, hforce⟩ := h _ hK hp _ ha had (by
    rw [hB _ ha]
    exact (d.happens_pull hK ht).mpr hat)
  exact (hf.iff _ hG _ ht _ ha).mpr ⟨q, ⟨hq, hu, hmq⟩, hforce⟩

end TopologyByExample.Forcing.CaptureStep
