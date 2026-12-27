/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.EventFilter
public import TopologyByExample.Forcing.Capture.Iteration.Pure.PatternElements
public import TopologyByExample.Forcing.Capture.Iteration.Pure.PatternTruth

/-!
# Genericity of a prefix together with an assigned tail

Take a deciding antichain for a dense set of the augmented order.
The assignment spans this antichain, so the prefix generic meets its
projection along the assignment. The corresponding member of the
antichain must belong to the dense set. Thus both factors together
are generic, even when only their individual properties were given.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CaptureEvents CapturePatterns ForcingPoset Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j f s T E t : ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f j} {G : Set ZFSet.{u}}

namespace Pattern

/-- Spanning of antichains upgrades an arbitrary prefix generic and the
fixed tail assignment to a generic for the product. -/
theorem joint (hs : C.Pattern i s) (hc : C.Sound f i) (hg : IsGeneric I.poset G) :
    IsGeneric I.augmented (CapturePatterns.joint G (C.follows i s)) := by
  refine ⟨joint_filter hg.toIsFilter (hs.follows_filter I.mem), ?_⟩
  intro D hd hdense
  obtain ⟨A, hA⟩ := I.decision (prod_mem hd (singleton_mem (empty_mem _))) (empty_mem _)
  obtain ⟨y, hy, hys, hspan⟩ := hs.spans hA hc
  obtain ⟨p, hp, w, ha, hw⟩ := hA.hit_span hy hspan hg
  have he := hA.max.1.1 ha
  refine ⟨_, mem_joint.mpr ⟨hp, (ZFSet.pair_mem_prod.mp he).2, fun _ h ↦ hys (hw h)⟩, ?_⟩
  rcases hA.verdict _ ha with h | hn
  · exact (ZFSet.pair_mem_prod.mp h).1
  obtain ⟨q, hq, hle⟩ := hdense _ he
  exact (hn _ hle.mem_left hle (ZFSet.pair_mem_prod.mpr ⟨hq, ZFSet.mem_singleton.mpr rfl⟩)).elim

/-- The augmented point at a specified prefix and assignment. -/
def point (hs : C.Pattern i s) (hc : C.Sound f i) (x : I.poset.Generics) :
    I.augmented.Generics :=
  ⟨_, hs.joint hc x.property⟩

end Pattern

/-- At the point given by a fixed assignment this says exactly that
an upper condition matching the assignment witnesses the event. -/
theorem Answers.eventually_pattern (ha : Answers I J) (h : i ⊆ j)
    (hs : C.Pattern i s) (hc : C.Sound f i) (x : I.poset.Generics)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code J.augmented T E) :
    (∀ᶠ y in germFilter (ha.pureHom h) (hs.point hc x), Happens E y.val t) ↔
      J.Witness i x.val s E t := by
  rw [ha.eventually_happens h _ hT ht hE, ← I.seen_rho J h x.property hs hc hT ht hE.mem,
    I.seen_joint x.property hs hc (trans hT ht) (I.rho_code J hT hE.mem)]
  rfl

end TopologyByExample.Forcing.CaptureIteration.Plan
