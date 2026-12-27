/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Germs.Construct
public import TopologyByExample.Forcing.Capture.Signs.Germs.Overlap

/-!
# Induction on a projected label with a fixed upper cut

Keep the upper cut and input code fixed while varying the lower cut.
At a composition step one may use the lower projection in full and
assume the induction hypothesis for the upper premise on the event
accepted by the lower projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureEvents Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o i j k f δ Y E A H B p t : ZFSet.{u}} {K : C.Iter f δ}
  (L : LabelPlan K o Y E)
  {I : C.Iter f i} {J : C.Iter f j} {a : Variable Y J}

/-- The induction hypotheses at one upper cut, for any external predicate. -/
structure Cases (a : Variable Y J) (A : ZFSet.{u}) (hj : j ⊆ δ)
    (R : ∀ i, ∀ I : C.Iter f i, o ⊆ i → i ⊆ j → I.augmented.Generics → ZFSet.{u} → Prop) :
    Prop where
  /-- A principal germ. -/
  terminal : ∀ i, ∀ I : C.Iter f i, ∀ ho : o ⊆ i, ∀ h : i ⊆ j, ∀ x t,
    (∀ᶠ y in germFilter (L.hom I J ho h hj) x, a.eval y = t) → R i I ho h x t
  /-- A one-step table entry. -/
  direct : ∀ i, ∀ I : C.Iter f i, ∀ ho : o ⊆ i, ∀ h : i ⊆ j, ∀ x : I.augmented.Generics,
    ∀ t, ∀ p ∈ x.val, L.Single i j A p t → R i I ho h x t
  /-- A projection through a proper intermediate cut. -/
  compose : ∀ i, ∀ I : C.Iter f i, ∀ ho : o ⊆ i, ∀ k, ∀ N : C.Iter f k, ∀ h : i ⊆ k,
    ∀ hk : k ∈ j, ∀ x : I.augmented.Generics, ∀ t H, ∀ b : Variable Y N,
    b.Realizes H → Happens (L.result i k H) x.val t →
    (∀ᶠ y in germFilter (L.hom I N ho h (fun _ e ↦ hj (J.ord.isTransitive _ hk e))) x,
      Happens (L.result k j A) y.val (b.eval y) ∧
        R k N (fun _ e ↦ h (ho e)) (J.ord.isTransitive _ hk) y (b.eval y)) →
      R i I ho (fun _ e ↦ J.ord.isTransitive _ hk (h e)) x t

/-- Adding premises preserves membership of every label. -/
theorem happens_mono (hs : B ⊆ L.facts) (x : I.augmented.Generics)
    (he : Happens (L.layer B i j A) x.val t) : Happens (L.result i j A) x.val t := by
  obtain ⟨ht, p, hp, h⟩ := (L.happens_layer I x).mp he
  exact (L.happens_layer I x).mpr ⟨ht, _, hp, hs h⟩

/-- Pointwise induction from the three semantic cases. -/
theorem induction (hj : j ⊆ δ) (ha : a.Realizes A)
    (R : ∀ i, ∀ I : C.Iter f i, o ⊆ i → i ⊆ j → I.augmented.Generics → ZFSet.{u} → Prop)
    (d : L.Cases a A hj R) (ho : o ⊆ i) (h : i ⊆ j) (x : I.augmented.Generics)
    (he : Happens (L.result i j A) x.val t) : R i I ho h x t := by
  let P (z : ZFSet.{u}) := ∀ i, ∀ I : C.Iter f i, ∀ ho : o ⊆ i, ∀ h : i ⊆ j,
    ∀ x : I.augmented.Generics, ∀ t, ∀ p ∈ x.val, z = fact i j A p t → R i I ho h x t
  obtain ⟨-, p, hp, hfact⟩ := (L.happens_layer I x).mp he
  refine L.closure.ind P ?_ _ hfact i I ho h x t p hp rfl
  intro B hb hs ih z _ hr i I ho h x t p hp e
  subst z
  rcases L.rule_cases hr with ⟨ht, hpt⟩ | hstep | hcomp
  · exact d.terminal i I ho h x t ((L.eventually_constant ho h hj ha x ht).mpr
      ⟨_, hp, pair_mem_pairSep.mpr ⟨x.property.subset hp, ht, hpt⟩⟩)
  · exact d.direct i I ho h x t p hp hstep
  unfold Compose IsLayer at hcomp
  obtain ⟨k, hk, hik, H, hH, hv, _, -, rfl, h₁, _, -, rfl, h₂⟩ := hcomp
  let N := J.stage k hk
  obtain ⟨b, hB⟩ := (L.valid_iff N hH).mp hv
  refine d.compose i I ho k N hik hk x t H b hB
    (L.happens_mono hs x ⟨p, hp, h₁⟩) ?_
  have hcode := L.layer_code hb N J ha.code.mem
  have hρ := (L.eventually_overlap ho hik (fun _ e ↦ hj (J.ord.isTransitive _ hk e))
    hB hcode x).mpr ⟨p, hp, pair_mem_pairSep.mpr
      ⟨x.property.subset hp, ZFSet.mem_singleton.mpr rfl, h₂⟩⟩
  refine hρ.mono fun y hy ↦ ⟨L.happens_mono hs y hy, ?_⟩
  obtain ⟨-, q, hq, hf⟩ := (L.happens_layer N y).mp hy
  exact ih _ hf k N _ _ y _ q hq rfl

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
