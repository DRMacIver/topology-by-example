/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.Later
public import TopologyByExample.Forcing.Capture.Iteration.Pure.PatternGeneric

/-!
# Determination by a sequence of cuts

Whenever an initial segment contains every cut of the sequence, the
value should depend only on the generic for that segment. This holds
for any reading whose support is covered by the sequence, and for
arbitrary functions of such readings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureEvents CaptureLocate CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {j f x s y T E F U : ZFSet.{u}} {J : C.Iter f j} {α β : Sort*}

/-- No proper cut containing all entries of the sequence loses information about `v`. -/
def Determines (J : C.Iter f j) (x : ZFSet.{u}) (v : J.poset.Generics → α) :=
  ∀ l ∈ j, (∀ n ∈ ZFSet.omega, apply x n ⊆ l) → ∀ a b : J.poset.Generics,
    C.project l a.val = C.project l b.val → v a = v b

namespace Determines

theorem comp {v : J.poset.Generics → α} (h : Determines J x v) (g : α → β) :
    Determines J x (g ∘ v) :=
  fun l hl hx a b he ↦ congrArg g (h l hl hx a b he)

/-- A supported ordinary reading works for the whole interpretation of the code. -/
theorem of_read (hs : C.Pattern j s) (hc : C.Sound f j) (ht : T ∈ M.carrier)
    (he : Code J.augmented T E) (hf : Code J.poset T F)
    (hy : y ∈ (C.sys.tail J.mem).P) (hys : y ⊆ s)
    (hr : Reads J.poset (C.sys.tail J.mem) T E F y)
    (hd : Depends J T F U) (hu : ∀ k ∈ U, ∃ n ∈ ZFSet.omega, k ∈ apply x n) :
    Determines J x fun a ↦ eval T E (hs.point hc a).val := by
  intro l hl hx a b hab
  have hsub : U ⊆ l := by
    intro k hk
    obtain ⟨n, hn, h⟩ := hu k hk
    exact hx _ hn h
  apply ZFSet.ext
  intro t
  simp only [eval, ZFSet.mem_sep]
  refine and_congr_right fun ht' ↦ ?_
  have e (a : J.poset.Generics) : Happens E (hs.point hc a).val t ↔ Happens F a.val t :=
    (J.seen_joint a.property hs hc (trans ht ht') he).symm.trans
      (hr.seen hy hs.fn hys a.property ht ht' hf)
  rw [e a, e b]
  exact (depends_iff ht hf).mp hd l hl hsub _ _ a.property b.property hab t ht'

end Determines

end TopologyByExample.Forcing.CaptureProjection
