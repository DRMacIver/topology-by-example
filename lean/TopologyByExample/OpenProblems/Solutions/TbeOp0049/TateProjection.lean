/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.TateHomotopy

/-!
# Projection of a cocycle to a symmetric pairing

The induced cochain on pairs of representatives is symmetric. Choose a triangular
part to write it as a square modulo the coboundary of a bilinear cochain.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate.Complex

variable {I : Type} {C : Complex I} {s : Set I}

namespace Lift

variable (H : C.Lift s)

/-- Projection onto ordinary cocycles on the patch. -/
def r (f : I → F) (i : I) := f i + H.u (C.d f) i

theorem d_r (f : I → F) {i : I} (hi : i ∈ s) : C.d (H.r f) i = 0 := by
  unfold r
  rw [C.d_add, H.dud f hi, CharTwo.add_self_eq_zero]

theorem r_eq {f : I → F} (hf : ∀ i ∈ s, C.d f i = 0) (i : I) : H.r f i = f i := by
  unfold r
  exact (congrArg (f i + ·) (ev_zero (f := C.d f) (x := H.h i)
    fun j hj ↦ hf j (H.higher i j hj).1)).trans (add_zero _)

theorem r_ev (f : I → F) (i : I) :
    H.r f i = ev f (e i + lin C.bd (H.h i)) := by
  unfold r u d ev lin
  rw [map_add, Finsupp.linearCombination_linearCombination]
  simp [e]

theorem r_zero (hs : C.Closed s) {f : I → F} {i : I} (hi : i ∈ s)
    (hf : ∀ j ∈ s, C.deg j = C.deg i → f j = 0) : H.r f i = 0 := by
  unfold r
  rw [hf i hi rfl, zero_add]
  refine ev_zero fun j hj ↦ C.d_zero fun k hk ↦ ?_
  obtain ⟨hjs, hjd⟩ := H.higher i j hj
  exact hf k (hs j hjs k hk) (Nat.succ.inj ((C.lower _ _ hk).trans hjd))

theorem r_comm (K : I → I → F) (i j : I) :
    H.r (fun x ↦ H.r (K x) j) i = H.r (fun y ↦ H.r (fun x ↦ K x y) i) j := by
  simp only [r_ev]
  exact ev_comm K _ _

/-- Apply the projection onto ordinary cocycles in each argument. -/
def rr (K : I → I → F) (i j : I) := H.r (fun x ↦ H.r (K x) j) i

theorem rr_add (K L : I → I → F) (i j : I) :
    H.rr (fun x y ↦ K x y + L x y) i j = H.rr K i j + H.rr L i j := by
  unfold rr r u d
  simp only [show ∀ (v : I → F), Finsupp.linearCombination F v = ev v from fun _ ↦ rfl, ev_add]
  ac_rfl

theorem rr_mul (f g : I → F) (i j : I) :
    H.rr (fun x y ↦ f x * g y) i j = H.r f i * H.r g j := by
  unfold rr
  simp only [r_ev, mul_ev, ev_mul]

theorem delta_rr (K : I → I → F) {i j : I} (hi : i ∈ s) (hj : j ∈ s) :
    C.delta (H.rr K) i j = H.rr K i j + H.rr K j i := by
  have h₁ : C.d (fun x ↦ H.rr K x j) i = 0 := H.d_r _ hi
  have h₂ : C.d (H.rr K i) j = 0 := by
    have he : H.rr K i = fun y ↦ H.r (fun z ↦ H.r (fun x ↦ K x z) i) y :=
      funext fun y ↦ H.r_comm K i y
    rw [he]
    exact H.d_r _ hj
  rw [delta, h₁, h₂, zero_add, zero_add]

theorem rr_zero (hs : C.Closed s) {K : I → I → F} {i j : I} (hi : i ∈ s)
    (hj : j ∈ s) (hk : ∀ x ∈ s, ∀ y ∈ s, C.deg x = C.deg i → C.deg y = C.deg j →
      K x y = 0) : H.rr K i j = 0 :=
  H.r_zero hs hi fun x hx hxd ↦ H.r_zero hs hj fun y hy hyd ↦ hk x hx y hy hxd hyd

theorem rr_pp (K : I → I → F) (i j : I) :
    H.rr (H.pp K) i j = H.pp K i j := by
  have h₁ (x : I) : H.r (H.pp K x) j = H.pp K x j := by
    apply H.r_eq
    intro y hy
    have he : H.pp K x = fun y ↦ H.p (fun z ↦ H.p (fun a ↦ K a z) x) y :=
      funext fun y ↦ H.p_comm K x y
    rw [he]
    exact H.d_p _ hy
  unfold rr
  simp only [h₁]
  exact H.r_eq (fun x hx ↦ H.d_p _ hx) i

theorem pp_add (K L : I → I → F) (i j : I) :
    H.pp (fun x y ↦ K x y + L x y) i j = H.pp K i j + H.pp L i j := by
  unfold pp
  simp only [p_ev, ev_add]

theorem pp_zero (hs : C.Closed s) {K : I → I → F} {i j : I} (hi : i ∈ s)
    (hj : j ∈ s) (hk : ∀ x ∈ s, ∀ y ∈ s, K x y = 0) : H.pp K i j = 0 :=
  H.p_zero hs hi fun x hx _ ↦ H.p_zero hs hj fun y hy _ ↦ hk x hx y hy

theorem pp_swap (K : I → I → F) (i j : I) :
    H.pp (fun x y ↦ K y x) i j = H.pp K j i :=
  (H.p_comm K j i).symm

theorem pp_symm (hs : C.Closed s) {K : I → I → F}
    (hk : ∀ i ∈ s, ∀ j ∈ s, C.delta K i j = 0) {i j : I} (hi : i ∈ s)
    (hj : j ∈ s) : H.pp K i j = H.pp K j i := by
  have h₁ : H.pp (fun x y ↦ C.d (fun z ↦ K z y) x) i j = 0 := by
    unfold pp
    rw [H.p_comm (fun x y ↦ C.d (fun z ↦ K z y) x)]
    exact H.p_zero hs hj fun _ _ _ ↦ H.p_d _ hi
  have h₂ : H.pp (fun x y ↦ C.d (K x) y) i j = 0 :=
    H.p_zero hs hi fun _ _ _ ↦ H.p_d _ hj
  have h := H.pp_zero hs hi hj hk
  unfold delta at h
  rw [H.pp_add, H.pp_add, H.pp_add, h₁, h₂, zero_add, zero_add, H.pp_swap K i j] at h
  exact CharTwo.add_eq_zero.mp h

end Lift

end TopologyByExample.OpenProblems.Schauder.Tate.Complex
