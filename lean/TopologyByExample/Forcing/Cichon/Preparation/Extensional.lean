/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Names

/-!
# Substitution in the four relations

Two names equal below a condition can be exchanged in either argument of
each of the four tests. In particular, the truth of coverage below a condition
depends only on the reals there, independently of their names elsewhere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Preparation

universe u v

variable {B : Type u} [CompleteBooleanAlgebra B] {b : B} {I : Sort v}

theorem realEq_refl (x : RealName B) : realEq x x = ⊤ := by
  simp only [realEq, inf_idem, NatName.total, iInf_const]

theorem realEq_symm (x y : RealName B) : realEq x y = realEq y x := by
  simp only [realEq, inf_comm]

theorem realEq_trans (x y z : RealName B) : realEq x y ⊓ realEq y z ≤ realEq x z := by
  refine le_iInf fun n => ?_
  refine (inf_le_inf (iInf_le _ n) (iInf_le _ n)).trans ?_
  rw [iSup_inf_eq]
  refine iSup_le fun i => ?_
  rw [inf_iSup_eq]
  refine iSup_le fun j => ?_
  rcases eq_or_ne i j with rfl | hij
  · exact le_iSup_of_le i (inf_le_inf inf_le_left inf_le_right)
  · exact le_trans (inf_le_inf inf_le_right inf_le_left)
      (((y n).disjoint hij).le_bot.trans bot_le)

private theorem agree_inf {u v w z : B} (h : b ⊓ u = b ⊓ v) (k : b ⊓ w = b ⊓ z) :
    b ⊓ (u ⊓ w) = b ⊓ (v ⊓ z) := by
  rw [inf_inf_distrib_left, h, k, ← inf_inf_distrib_left]

private theorem agree_compl {u v : B} (h : b ⊓ u = b ⊓ v) : b ⊓ uᶜ = b ⊓ vᶜ := by
  have aux (w : B) : b ⊓ (b ⊓ w)ᶜ = b ⊓ wᶜ := by simp [compl_inf, inf_sup_left]
  rw [← aux, h, aux]

private theorem agree_iSup {f g : I → B} (h : ∀ i, b ⊓ f i = b ⊓ g i) :
    b ⊓ iSup f = b ⊓ iSup g := by
  rw [inf_iSup_eq, inf_iSup_eq]
  exact iSup_congr h

private theorem agree_iInf {f g : I → B} (h : ∀ i, b ⊓ f i = b ⊓ g i) :
    b ⊓ iInf f = b ⊓ iInf g := by
  have aux {f g : I → B} (k : ∀ i, b ⊓ f i = b ⊓ g i) :
      b ⊓ iInf f ≤ b ⊓ iInf g :=
    le_inf inf_le_left (le_iInf fun i =>
      (inf_le_inf_left b (iInf_le _ i)).trans ((k i).le.trans inf_le_right))
  exact le_antisymm (aux h) (aux fun i => (h i).symm)

private theorem agree_tail {f g : ℕ → B} (h : ∀ i, b ⊓ f i = b ⊓ g i) :
    b ⊓ tailValue f = b ⊓ tailValue g :=
  agree_iSup fun _ => agree_iInf fun n => agree_iInf fun _ => h n

private theorem agree_test (r : ℕ → ℕ → Prop) {x y z w : NatName B}
    (h : ∀ k, b ⊓ x.val k = b ⊓ y.val k) (k : ∀ j, b ⊓ z.val j = b ⊓ w.val j) :
    b ⊓ NatName.test r x z = b ⊓ NatName.test r y w :=
  agree_iSup fun i => agree_iSup fun j => agree_iSup fun _ => agree_inf (h i) (k j)

private theorem agree_bits {x y : RealName B} (h : ∀ n, b ⊓ (x n).val 0 = b ⊓ (y n).val 0)
    (n : ℕ) (a : Bool) : b ⊓ bitValue x n a = b ⊓ bitValue y n a := by
  cases a
  · exact h n
  · exact agree_compl (h n)

private theorem agree_clopen {x y : RealName B} (h : ∀ n, b ⊓ (x n).val 0 = b ⊓ (y n).val 0)
    (s : ClopenPiece) : b ⊓ clopenValue x s = b ⊓ clopenValue y s :=
  agree_iSup fun w => agree_iSup fun _ => agree_iInf fun j => agree_bits h j (w j)

private theorem agree_val_aux {x y : RealName B} (h : b ≤ realEq x y) (n k : ℕ) :
    b ⊓ (x n).val k ≤ (y n).val k := by
  refine (inf_le_inf_right _ (h.trans (iInf_le _ n))).trans ?_
  rw [iSup_inf_eq]
  refine iSup_le fun j => ?_
  rcases eq_or_ne j k with rfl | hj
  · exact inf_le_left.trans inf_le_right
  · exact (inf_le_inf_right _ inf_le_left).trans (((x n).disjoint hj).le_bot.trans bot_le)

/-- Local equality of two names gives local equality of every integer fibre. -/
theorem realEq_val {x y : RealName B} (h : b ≤ realEq x y) (n k : ℕ) :
    b ⊓ (x n).val k = b ⊓ (y n).val k := by
  have he : realEq y x = realEq x y := by simp only [realEq, inf_comm]
  exact le_antisymm (le_inf inf_le_left (agree_val_aux h n k))
    (le_inf inf_le_left (agree_val_aux (h.trans he.ge) n k))

/-- Each of the four relations respects equality in both arguments on every condition. -/
theorem realEq_rel (i : Fin 4) {x y z w : RealName B}
    (h : b ≤ realEq x y) (k : b ≤ realEq z w) : b ⊓ rel i x z = b ⊓ rel i y w := by
  match i with
  | 0 | 2 | 3 =>
    exact agree_tail fun n => agree_test _ (realEq_val h n) (realEq_val k n)
  | 1 =>
    refine agree_tail fun n => agree_compl (agree_iSup fun j => agree_inf (realEq_val h n j) ?_)
    exact agree_clopen (fun m => realEq_val k m 0) _

/-- The same substitution rule for failure of a relation. -/
theorem realEq_compl_rel (i : Fin 4) {x y z w : RealName B}
    (h : b ≤ realEq x y) (k : b ≤ realEq z w) :
    b ⊓ (rel i x z)ᶜ = b ⊓ (rel i y w)ᶜ :=
  agree_compl (realEq_rel i h k)

end TopologyByExample.Forcing.Preparation
