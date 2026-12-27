/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.GroundThin
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Models

/-!
# Lifting a graph through the two forcings

To turn an independent set in an extension into a set of decorated
vertices in the ground model, choose one condition witnessing each
possible member. Work below a condition ensuring that joint witnesses
exclude adjacency. This only requires a ground code for the edge event.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {G H H' : Set ZFSet.{u}}
variable {Y A E p q r u v x y z : ZFSet.{u}}

open CaptureEvents

variable {P : ForcingPoset M.carrier} {N : CTM.{u}}

/-- The decorated thinness condition ensures sparsity in the extension. -/
theorem lift_thin (hG : IsGeneric P G) (hp : p ∈ G) (hy : Y ∈ M.carrier)
    (he : Code P (ZFSet.prod Y Y) E) (ht : Thin M.carrier (posts P Y p) (Apart P Y E)) :
    NoClique (M.extend P hG).carrier Y E G := by
  intro A hA hsub ha
  obtain ⟨F, hf, hval⟩ := CaptureEvents.read hG hy hA hsub
  have hP := P.P_mem
  have hE := he.mem
  have hF := hf.mem
  have hD : Definable1 M.carrier fun a ↦ ∀ x ∈ Y, ∀ y ∈ Y,
      At F a x → At F a y → x ≠ y → ¬ At E a (ZFSet.pair x y) := by unfold At; zfdef
  have hmem {a x} (h : a ∈ G) (h' : At F a x) : x ∈ A := by
    rw [← hval, hf.eval_iff]
    exact ⟨a, h, h'⟩
  obtain ⟨r, hr, hh⟩ := eventually_below hG hD (fun a h x _ y _ hx hy hn he ↦
    ha x (hmem h hx) y (hmem h hy) hn ⟨a, h, he⟩)
  obtain ⟨q, hq, hqp, hqr⟩ := hG.directed hp hr
  have hqm := trans hP (hG.subset hq)
  let R (x a : ZFSet.{u}) := P.Le a q ∧ At F a x
  have hR : Definable2 M.carrier R := by unfold R At; zfdef [definable_le P]
  let X := ZFSet.sep (fun x ↦ ∃ a ∈ P.P, R x a) Y
  have hX : X ∈ M.carrier := sep_mem_of_definable (by zfdef [hR]) hy
  have hs : A ⊆ X := by
    intro x hx
    have h := hsub hx
    rw [← hval, hf.eval_iff] at hx
    obtain ⟨a, hag, ha⟩ := hx
    obtain ⟨b, hb, hbq, hba⟩ := hG.directed hq hag
    exact ZFSet.mem_sep.mpr ⟨h, b, hG.subset hb, hbq, hf.down hba ha⟩
  obtain ⟨f, hfm, hff, hfr⟩ := exists_selector_of_definable hX hP hR
    (fun _ hx ↦ (ZFSet.mem_sep.mp hx).2)
  have hstep {x a} (h : ZFSet.pair x a ∈ f) : x ∈ Y ∧ P.Le a q ∧ At F a x := by
    have hx := (ZFSet.pair_mem_prod.mp (hff.1 h)).1
    exact ⟨(ZFSet.mem_sep.mp hx).1, apply_eq_of_mem (isFunction_of_isFunc hff) h ▸ hfr x hx⟩
  have hcnt : IsCountableIn M.carrier f := by
    refine ht f hfm ?_ ?_
    · intro u hu
      obtain ⟨x, -, a, -, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hu)
      obtain ⟨hx, h, -⟩ := hstep hu
      exact mem_posts.mpr ⟨hx, h.trans hqp⟩
    rintro u hu v hv hn x hx a - y hy b - rfl rfl
    have hxy : x ≠ y := by
      rintro rfl
      exact hn (by rw [(isFunction_of_isFunc hff).2 _ _ _ hu hv])
    obtain ⟨-, haq, hax⟩ := hstep hu
    obtain ⟨-, -, hby⟩ := hstep hv
    exact ⟨hxy, fun t ht hta htb ↦ hh t ht (hta.trans (haq.trans hqr)) x hx y hy
      (hf.down hta hax) (hf.down htb hby) hxy⟩
  have hc := dom_countable hfm hcnt
  rw [dom_eq_of_isFunc hff] at hc
  have hm : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨e, he', hi⟩ := hc
  exact isCountableIn_of_subset hA (hm hX) hs ⟨e, hm he', hi⟩

/-- Closed extensions preserve thin relations of the original model. -/
theorem ClosedOver.thin (h : ClosedOver M N) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hy : Y ∈ M.carrier) (hr : Definable2 M.carrier R) (ht : Thin M.carrier Y R) :
    Thin N.carrier Y R := by
  obtain ⟨P, hc, _, hG, rfl⟩ := h
  exact thin_closed hc hG hy hr ht

/-- In the ccc extension, sparsity of a graph on an old vertex set is
preserved when the closed extension has been taken first. -/
theorem ClosedOver.sparse (h : ClosedOver M N) (hc : HasCCC M.carrier P)
    (hG : IsGeneric (P.lift h.fixed.sub) G) (hy : Y ∈ M.carrier)
    (ha : A ∈ (M.extend P (IsGeneric.of_lift hG)).carrier)
    (hs : Sparse (M.extend P (IsGeneric.of_lift hG)).carrier Y A) :
    Sparse (N.extend _ hG).carrier Y A := by
  have hG' := IsGeneric.of_lift hG
  obtain ⟨E, he, hr, p, hp, hh⟩ := local_sparse hG' hy ha hs
  have ht := h.thin (posts_mem hy (hG'.subset hp)) (apart_def P hy he.mem)
    (ground_thin hc hy he hh)
  have he' : Code (P.lift h.fixed.sub) (ZFSet.prod Y Y) E :=
    ⟨h.fixed.sub he.mem, he.sub, he.down⟩
  intro B hB hsub h'
  exact lift_thin hG hp (h.fixed.sub hy) he' ht B hB hsub fun x hx y hy hn he ↦
    h' _ hx _ hy hn ((hr x (hsub hx) y (hsub hy)).mp he)

end TopologyByExample.Forcing.CaptureWide
