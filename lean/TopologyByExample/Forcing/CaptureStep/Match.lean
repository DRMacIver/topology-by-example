/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureStep.Reflect
public import TopologyByExample.Forcing.CaptureStep.Pull
public import TopologyByExample.Forcing.CaptureStep.Finite

/-!
# Matching the prescribed value at the final coordinate

At a fixed tuple and stem the tree can force every letter outside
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

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {X Y H S A B U Z L E D F T m n p q r z t x y a b i j k l s u v w d f : ZFSet.{u}}
  {G K W : Set ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f (insert j j)} {c : ℕ → ℕ}

variable (L : Link J n U A) (hG : IsGeneric J.prev.poset G)

/-- Use the tree at the prescribed stem to obtain a matching condition. -/
theorem matching (hT : T ∈ M.carrier) (ht : t ∈ T) (hh : H ∈ M.carrier) (hd : D ∈ M.carrier)
    (he : E ∈ M.carrier) (hf : F ∈ M.carrier)
    (hE : ∀ a ∈ H, Code J.poset T (apply E a)) (hF : ∀ a ∈ H, Code J.prev.poset T (apply F a))
    (hs : C.Pattern j s) (hk : k ∈ C.indices) (hsk : ZFSet.pair j k ∈ s)
    (hB : ∀ a ∈ H, apply B a = L.pull hG T (apply E a))
    (hp : p ∈ (L.system hG).poset.P) (hps : (L.system hG).Stem p (apply n k))
    (h : ∀ K, IsGeneric (L.system hG).poset K → p ∈ K → ∀ a ∈ H, a ∉ D →
      Happens (apply B a) K t → CaptureRank.Value (L.system hG) (At (apply B a)) (apply n k) t)
    (hv : ∀ a ∈ H, (∃ p ∈ J.poset.P, restrict p j ∈ G ∧ Matches j (insert j j) s p C.indices ∧
      CaptureEvents.Forces J.poset (apply E a) p t) → Happens (apply F a) G t) :
    ∃ p ∈ J.poset.P, restrict p j ∈ G ∧ Matches j (insert j j) s p C.indices ∧
      Compares J H D E F t p := by
  obtain ⟨ξ, hξ, rfl⟩ := L.table.tag hG hk hp hps
  have hent : ZFSet.pair k ξ ∈ entries M.carrier :=
    (mem_entries (V := M.carrier) (wide := false)).mpr ⟨hk, hξ⟩
  obtain ⟨u, hu, hu'⟩ := reflect L hG hent (trans hT ht) hh hd he hf hE hF
    (fun K hK hp a ha had ha' ↦ by
      have h₁ := h K hK hp a ha had
      rw [hB a ha] at h₁
      exact hv a ha ((L.value_iff hG hs.fn hk hsk hT ht (hE _ ha)).mp
        (h₁ ((L.happens_pull hG hK ht).mpr ha'))))
  have hu₀ := J.prev.mem_iff.mp (hG.subset hu)
  exact ⟨_, J.mem_iff.mpr (hu₀.push J.last_mem hent), by rw [push_cut hu₀]; exact hu,
    push_matches hu₀ J.last_mem hk hξ hsk, hu'⟩

end TopologyByExample.Forcing.CaptureStep
