/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Weighted

/-!
# Free actions and identity maps in the weighted trace formula

When the larger group acts freely, each orbit contributes an
integral multiple of the label group order. For the identity,
the diagonal terms are all one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open MulAction

namespace TopologyByExample.TriangleGroups.Dual

open OrbitLefschetz

variable {N G A S I : Type} [Group N] [Group G] [Group A] (Q : OrbitCover N G A)
  [MulAction N S] [MulAction G S] [Finite (Orbits N S)] [IsCancelSMul N S]

theorem free_stab (G : Type) [Group G] [MulAction G S] [IsCancelSMul G S] (x : S) :
    Nat.card (stabilizer G x) = 1 := by
  have h : stabilizer G x = ⊥ := by
    rw [eq_bot_iff]
    intro g hg
    exact Subgroup.mem_bot.mpr (IsCancelSMul.right_cancel _ _ x
      ((show g • x = x from hg).trans (one_smul G x).symm))
  rw [h, Subgroup.card_bot]

theorem OrbitCover.free_trace [Finite (Orbits G S)] [IsCancelSMul G S]
    (h : Q.Acts S) {a : G ≃* G} (ha : ∀ g, Q.label (a g) = Q.label g)
    {F : Module.End ℤ (Ch S)} (hf : Twists a F) :
    ∃ k : ℤ, traceOrbit N F = (Nat.card A : ℤ) * k := by
  let _ := Fintype.ofFinite (Orbits G S)
  have e := Q.weighted (Projection.canonical G S) h ha hf 1 (fun _ ↦ 1)
    (fun _ ↦ by rw [free_stab, Nat.cast_one, one_mul])
  rw [one_mul] at e
  exact ⟨_, e⟩

theorem OrbitCover.identity_trace [Fintype I] (π : Projection G S I)
    (h : Q.Acts S) (d : ℤ) (w : I → ℤ)
    (hw : ∀ i, (Nat.card (stabilizer G (π.lift i)) : ℤ) * w i = d) :
    d * traceOrbit N (S := S) LinearMap.id = (Nat.card A : ℤ) * ∑ i, w i := by
  have ht : Twists (MulEquiv.refl G) (LinearMap.id (M := Ch S) (R := ℤ)) :=
    fun _ _ ↦ rfl
  rw [Q.weighted π h (fun _ ↦ rfl) ht d w hw]
  simp only [LinearMap.id_apply, coeff, descend, push_atom]
  simp only [atom, Finsupp.single_eq_same, mul_one]

end TopologyByExample.TriangleGroups.Dual
