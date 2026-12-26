/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureStep.Family

/-!
# Uniform reflection from a successor extension

If a tree at the last step forces all the indicated implications,
one condition in the prefix generic suffices to reflect them to
ground forcing relations. The target of each implication is an event
on the prefix, so the conclusion uses the restricted condition.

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

/-- All implications between the given columns hold below the condition. -/
def Compares (J : C.Iter f (insert j j)) (H D E F t p : ZFSet.{u}) :=
  ∀ a ∈ H, a ∉ D → ∀ q ∈ J.poset.P, J.poset.Le q p → At (apply E a) q t →
    CaptureEvents.Forces J.prev.poset (apply F a) (restrict q j) t

/-- An implication forced on a last tree holds uniformly on a prefix cone. -/
theorem reflect (hb : b ∈ entries M.carrier)
    (ht : t ∈ M.carrier) (hh : H ∈ M.carrier) (hd : D ∈ M.carrier)
    (he : E ∈ M.carrier) (hf : F ∈ M.carrier)
    (hE : ∀ a ∈ H, Code J.poset T (apply E a))
    (hF : ∀ a ∈ H, Code J.prev.poset T (apply F a))
    (h : ∀ K, IsGeneric (L.system hG).poset K → val G (apply A b) ∈ K →
      ∀ a ∈ H, a ∉ D → Happens (apply E a) (L.assemble hG K) t → Happens (apply F a) G t) :
    ∃ u ∈ G, Compares J H D E F t (push j u b) := by
  let p₀ := push j J.prev.poset.one b
  let Good u := ∀ q ∈ J.poset.P, restrict q j = u → J.poset.Le q p₀ →
    ∀ a ∈ H, a ∉ D → At (apply E a) q t → ¬ Refutes J.prev.poset (apply F a) u t
  have h₀ := J.prev.mem_iff.mp J.prev.poset.one_mem_P
  have hp₀ : p₀ ∈ M.carrier := (h₀.push J.last_mem hb).mem
  have hj := J.prev.mem
  have hm := J.poset.P_mem
  have hdef : Definable1 M.carrier Good := by
    unfold Good
    zfdef [le_def J.poset, def_refutes J.prev.poset, def_at, def_app, app_mem]
  have hgood : ∀ u ∈ G, Good u := by
    rintro u hu q hq rfl hl a ha had hat hr
    have hq' := J.mem_iff.mp hq
    obtain ⟨K, hK, hk⟩ := exists_generic (M.extend _ hG) (L.system hG).poset (L.tree_mem hG hq')
    have hA := L.assemble_generic hG hK
    have hqa := (L.mem_assemble hG).mpr ⟨hq', hu, hk⟩
    have hp₀a := hA.upward hqa hl.mem_right hl
    have hbK := ((L.mem_assemble hG).mp hp₀a).2.2
    rw [show p₀ = push j J.prev.poset.one b from rfl, lastTree_push h₀ J.last_mem hb] at hbK
    exact hr.false (hF _ ha) hG.toIsFilter hu (h K hK hbK a ha had ⟨_, hqa, hat⟩)
  obtain ⟨u, hu, hu'⟩ := eventually_below hG hdef hgood
  refine ⟨u, hu, fun a ha had q hq hl hat ↦ ?_⟩
  have hle := J.cut_le J.prev hl
  rw [push_cut (J.prev.mem_iff.mp (hG.subset hu))] at hle
  by_contra hn
  obtain ⟨v, hv, hvq, hr⟩ := refute_of_not hn
  have hsp := J.splice_le J.prev (sub_succ j) (J.mem_iff.mp hq) hvq
  exact hu' _ hv (hvq.trans hle) _ hsp.mem_left (splice_cut (J.prev.mem_iff.mp hv))
    (hsp.trans (hl.trans (J.push_mono (J.prev.poset.le_one _ (hG.subset hu)) hb)))
    a ha had ((hE _ ha).down hsp hat) hr

end TopologyByExample.Forcing.CaptureStep
