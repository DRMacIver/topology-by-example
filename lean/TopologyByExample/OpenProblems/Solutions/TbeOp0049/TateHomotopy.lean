/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.TateRetract

/-!
# Splitting cochains on one patch

Use a partial inverse to the ordinary coboundary to express a cocycle on pairs
as the sum of a symmetric cocycle, a coboundary and a cocycle of smaller filtration.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate.Complex

variable {I : Type} {C : Complex I} {s : Set I}

namespace Lift

variable (H : C.Lift s)

/-- The degree-lowering homotopy on cochains. -/
def u (f : I → F) (i : I) := ev f (H.h i)

/-- The cochain projection associated with the lift. -/
def p (f : I → F) (i : I) := f i + C.d (H.u f) i + H.u (C.d f) i

theorem u_add (f g : I → F) (i : I) :
    H.u (fun x ↦ f x + g x) i = H.u f i + H.u g i := ev_add f g _

theorem p_add (f g : I → F) (i : I) :
    H.p (fun x ↦ f x + g x) i = H.p f i + H.p g i := by
  unfold p u d
  simp only [show ∀ (v : I → F), Finsupp.linearCombination F v = ev v from fun _ ↦ rfl,
    ev_add]
  ac_rfl

theorem dud (f : I → F) {i : I} (hi : i ∈ s) : C.d (H.u (C.d f)) i = C.d f i := by
  unfold d u ev
  rw [← Finsupp.linearCombination_linearCombination, ← Finsupp.linearCombination_linearCombination,
    H.lift i hi]

theorem d_p (f : I → F) {i : I} (hi : i ∈ s) : C.d (H.p f) i = 0 := by
  unfold p
  rw [d_add, d_add, d_d, H.dud f hi, add_zero, CharTwo.add_self_eq_zero]

theorem p_d (f : I → F) {i : I} (hi : i ∈ s) : H.p (C.d f) i = 0 := by
  unfold p
  rw [H.dud f hi, CharTwo.add_self_eq_zero, zero_add]
  exact ev_zero fun j _ ↦ C.d_d f j

theorem p_ev (f : I → F) (i : I) :
    H.p f i = ev f (e i + lin H.h (C.bd i) + lin C.bd (H.h i)) := by
  unfold p u d ev lin
  rw [map_add, map_add, Finsupp.linearCombination_linearCombination,
    Finsupp.linearCombination_linearCombination]
  simp [e]

/-- Chain representative corresponding to the cochain projection. -/
def rep (i : I) : I →₀ F := e i + lin H.h (C.bd i) + lin C.bd (H.h i)

theorem rep_support (hs : C.Closed s) {i j : I} (hi : i ∈ s) (hj : H.rep i j ≠ 0) :
    j ∈ s ∧ C.deg j = C.deg i := by
  classical
  by_cases he : i = j
  · exact he ▸ And.intro hi rfl
  by_cases hl : lin H.h (C.bd i) j = 0
  · have hn : lin C.bd (H.h i) j ≠ 0 := by
      simpa [rep, e, Finsupp.single_apply, he, hl] using hj
    obtain ⟨k, hk, hkj⟩ := lin_support hn
    obtain ⟨hks, hkd⟩ := H.higher i k hk
    exact ⟨hs k hks j hkj, Nat.succ.inj ((C.lower k j hkj).trans hkd)⟩
  obtain ⟨k, hk, hkj⟩ := lin_support hl
  exact ⟨(H.higher k j hkj).1, (H.higher k j hkj).2.trans (C.lower i k hk)⟩

theorem p_zero (hs : C.Closed s) {f : I → F} {i : I} (hi : i ∈ s)
    (hf : ∀ j ∈ s, C.deg j = C.deg i → f j = 0) : H.p f i = 0 := by
  rw [p_ev]
  exact ev_zero fun j hj ↦ hf j (H.rep_support hs hi hj).1 (H.rep_support hs hi hj).2

theorem p_comm (K : I → I → F) (i j : I) :
    H.p (fun x ↦ H.p (K x) j) i = H.p (fun y ↦ H.p (fun x ↦ K x y) i) j := by
  simp only [p_ev]
  exact ev_comm K _ _

theorem p_d_comm (K : I → I → F) (i j : I) :
    H.p (fun x ↦ C.d (K x) j) i = C.d (fun y ↦ H.p (fun x ↦ K x y) i) j := by
  simp only [p_ev, d]
  exact ev_comm K _ _

theorem u_d_comm (K : I → I → F) (i j : I) :
    H.u (fun x ↦ C.d (K x) j) i = C.d (fun y ↦ H.u (fun x ↦ K x y) i) j :=
  ev_comm K _ _

/-- Tensor product homotopy. -/
def ht (K : I → I → F) (i j : I) :=
  H.u (fun x ↦ K x j) i + H.p (fun x ↦ H.u (K x) j) i

/-- Projection onto the pair of representatives. -/
def pp (K : I → I → F) (i j : I) := H.p (fun x ↦ H.p (K x) j) i

theorem ht_zero (hs : C.Closed s) {K : I → I → F} {i j : I} (hi : i ∈ s)
    (hk : ∀ x ∈ s, ∀ y ∈ s, C.deg x + C.deg y = C.deg i + C.deg j + 1 → K x y = 0)
    (hj : j ∈ s) : H.ht K i j = 0 := by
  unfold ht
  rw [H.p_zero hs hi, add_zero]
  · exact ev_zero fun x hx ↦ hk x (H.higher i x hx).1 j hj (by
      rw [(H.higher i x hx).2]; omega)
  · exact fun x hx hxd ↦ ev_zero fun y hy ↦ hk x hx y (H.higher j y hy).1 (by
      rw [(H.higher j y hy).2, hxd]; omega)

end Lift

end TopologyByExample.OpenProblems.Schauder.Tate.Complex
