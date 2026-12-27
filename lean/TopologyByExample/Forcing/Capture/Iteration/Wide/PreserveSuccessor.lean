/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.Preserved
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Guide
public import TopologyByExample.Forcing.Model.Elements

/-!
# Trace induction through one step

Use only the pure decisions and projections of the last step. Detection
by a single guide is separate from ordinary preservation in the generic
extension, so each can be proved in the most convenient presentation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide.Preserved

open TransitiveModel CaptureTraces CaptureProjection CaptureLocate
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {C : Plan M.carrier true} {i j f X : ZFSet.{u}}
  {I : C.Iter f (insert j j)}

/-- Stability of the extended iteration follows from stability and safety at
the last step. -/
theorem sound_succ (h : Preserved I.prev X) (hs : Safe I) : C.Sound f (insert j j) := by
  unfold Plan.Sound
  rw [ite_eq_left rfl]
  intro i J hi
  rcases J.ord.eq_or_mem_of_subset I.ord hi with rfl | hij
  · exact hs.stable
  have hi' : i ⊆ j := (ZFSet.mem_insert_iff.mp hij).elim
    (fun e ↦ e ▸ (fun _ h ↦ h : j ⊆ j)) (I.prev.ord.isTransitive _)
  exact (h.sound.cut hi').stable rfl J

/-- When the top step projects, composition gives projections to every lower cut. -/
theorem below_succ (h : Preserved I.prev X) (hs : C.Sound f (insert j j)) (hm : Mixing I)
    (hp : ∀ m ∈ ZFSet.omega, Projects I.prev I X m) : Below I X := by
  intro i J hi m hmem
  have hx := h.presentation.vertices
  rcases J.ord.eq_or_mem_of_subset I.ord hi with rfl | hij
  · exact CaptureLocate.self I hx hmem
  have hi' : i ⊆ j := (ZFSet.mem_insert_iff.mp hij).elim
    (fun e ↦ e ▸ (fun _ h ↦ h : j ⊆ j)) (I.prev.ord.isTransitive _)
  exact compose hi' (subset_insert_self _) hs hm hx hmem (h.below i J hi' _ hmem) (hp _ hmem)

/-- Extend all the induction hypotheses using the data of the last step. -/
theorem successor (h : Preserved I.prev X) (p : Presentation I X)
    (hc : HasCCC M.carrier I.poset) (hm : Mixes I.prev)
    (ha : C.Sound f (insert j j) → Answers I.prev I)
    (hp : Safe I → ∀ m ∈ ZFSet.omega, Projects I.prev I X m)
    (hd : Detects I X)
    (hf : ∀ G, ∀ hg : IsGeneric I.poset G, Full (M.extend _ hg).carrier X) :
    Preserved I X := by
  have hs : Safe I := ⟨p.prepared, hc⟩
  have hs' := h.sound_succ hs
  have hm' : Mixing I := by
    intro i hi
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hij
    · exact hm
    exact h.mixing _ hij
  refine ⟨p, hc, hs', hm', ?_, h.below_succ hs' hm' (hp hs),
    descends_successor I hs' hm' p.vertices (hp hs) h.safe h.descends hd, hf⟩
  intro i J hi
  rcases ZFSet.mem_insert_iff.mp (hi (ZFSet.mem_insert i i)) with rfl | hij
  · exact ha hs'
  exact h.answers _ J fun _ hk ↦ (ZFSet.mem_insert_iff.mp hk).elim
    (fun e ↦ e ▸ hij) (fun h ↦ I.prev.ord.isTransitive _ hij h)

end TopologyByExample.Forcing.CaptureWide.Preserved
