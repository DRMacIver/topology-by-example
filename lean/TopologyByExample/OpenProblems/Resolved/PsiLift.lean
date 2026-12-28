/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiLiftStep
import TopologyByExample.OpenProblems.Resolved.PsiLimit
import Mathlib.Tactic.Choose
import Mathlib.Tactic.Positivity

/-!
# Recording a countable list in one continuous function

At each step record the next label in a uniformly small perturbation. Keep the
values on every earlier compact piece. Thus a countable set of evaluations
of the limit, together with a real code, suffices to recover the labels. The
code stores only piece indices, precisions, copy numbers and the values
subtracted in normalization.
The label sets themselves can have arbitrary cardinality.

This file was written by Codex (OpenAI’s GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

open Set
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.PsiLift

variable {X A I : Type} [TopologicalSpace X]

private theorem codes (ha : #A ≤ 𝔠) : Nonempty ((ℕ → Stamp A) ↪ ℝ) := by
  have hs : #(Stamp A) ≤ 𝔠 := by
    simp only [Stamp, mk_prod, lift_id, mk_real, mk_nat]
    have h (a b : Cardinal.{0}) (h₁ : a ≤ 𝔠) (h₂ : b ≤ 𝔠) : a * b ≤ 𝔠 :=
      (mul_le_mul' h₁ h₂).trans_eq (mul_eq_self aleph0_le_continuum)
    exact h _ _ ha (h _ _ le_rfl
      (h _ _ aleph0_le_continuum (h _ _ aleph0_le_continuum le_rfl)))
  rw [← Cardinal.le_def, ← power_def, mk_real, mk_nat]
  exact (power_le_power_right hs).trans continuum_power_aleph0.le

private def History (K : A → Set X) (hk : ∀ a, IsCompact (K a))
    (F : ∀ H : Piece X, ∀ a, Local H.val (K a)) (E : ∀ H : Piece X, I ↪ Alphabet K F H)
    (L : ∀ H : Piece X, ∀ a, ℝ → ℕ × (F H a).D → (F H a).D) (H₀ : Piece X)
    (p : ℕ → I) (g : CpSpace X) (c : ℕ → Stamp A) (U : Set X) : Prop :=
  ∃ H : ℕ → Piece X, H 0 = H₀ ∧ ∀ n, H (n + 1) = grow K hk (H n) (c n) ∧
    ∃ V ⊆ U, Mark K F E L (H n) (p n) (c n) V g

private theorem read {K : A → Set X} {hk : ∀ a, IsCompact (K a)}
    {F : ∀ H : Piece X, ∀ a, Local H.val (K a)} {E : ∀ H : Piece X, I ↪ Alphabet K F H}
    {L : ∀ H : Piece X, ∀ a, ℝ → ℕ × (F H a).D → (F H a).D} {H₀ : Piece X}
    {p q : ℕ → I} {f g : CpSpace X} {c : ℕ → Stamp A} {U V : Set X}
    (h : History K hk F E L H₀ p f c U) (k : History K hk F E L H₀ q g c V)
    (hold : EqOn f.val g.val H₀.val) (hfg : EqOn f.val g.val U) : p = q := by
  obtain ⟨H, hh, hh'⟩ := h
  obtain ⟨S, hs, hs'⟩ := k
  have he (n) : H n = S n := by
    induction n with
    | zero => exact hh.trans hs.symm
    | succ n ih => rw [(hh' n).1, (hs' n).1, ih]
  have step (n) (hn : EqOn f.val g.val (H n).val) :
      p n = q n ∧ EqOn f.val g.val (H (n + 1)).val := by
    obtain ⟨hr, _, hu, hm⟩ := hh' n
    obtain ⟨_, _, _, hw⟩ := hs' n
    rw [← he n] at hw
    rw [hr]
    exact hm.read hw hn (hfg.mono hu)
  have eq (n) : EqOn f.val g.val (H n).val := by
    induction n with
    | zero => rw [hh]; exact hold
    | succ n ih => exact (step n ih).2
  exact funext fun n ↦ (step n (eq n)).1

private theorem run (K : A → Set X) (hk : ∀ a, IsCompact (K a))
    (F : ∀ H : Piece X, ∀ a, Local H.val (K a)) (E : ∀ H : Piece X, I ↪ Alphabet K F H)
    (H₀ : Piece X) :
    ∃ L : ∀ H : Piece X, ∀ a, ℝ → ℕ × (F H a).D → (F H a).D,
      ∀ (f : CpSpace X) (ε : {t : ℝ // 0 < t}) (p : ℕ → I),
      ∃ (g : CpSpace X) (c : ℕ → Stamp A) (U : Set X),
        (∀ x, |g.val x - f.val x| < ε.val) ∧ EqOn g.val f.val H₀.val ∧
        U.Countable ∧ History K hk F E L H₀ p g c U := by
  obtain ⟨L, hL⟩ := stages K F E
  refine ⟨L, fun f ε p ↦ ?_⟩
  let δ (n : ℕ) := ε.val / 8 * (1 / 2) ^ n
  have hδ (n : ℕ) : 0 < δ n := by
    have := ε.property
    unfold δ
    positivity
  let S := Piece X × CpSpace X
  choose b v w hw using fun n (s : S) ↦ hL s.1 (p n) (δ n) (hδ n) s.2
  let next (n : ℕ) (s : S) : S := (grow K hk s.1 (w n s), b n s)
  let s : ℕ → S := Nat.rec (motive := fun _ ↦ S) (H₀, f) next
  let H (n) := (s n).1
  let r (n) := (s n).2
  let c (n) := w n (s n)
  let V (n) := v n (s n)
  have succ (n) : H (n + 1) = grow K hk (H n) (c n) := rfl
  have hu (n) : (H n).val ⊆ (H (n + 1)).val := by
    rw [succ n]
    exact subset_union_left
  obtain ⟨g, hg, hg'⟩ := limit r (fun n ↦ (H n).val) ε.property hu
    (fun n ↦ (hw n (s n)).2.1) (fun n ↦ (hw n (s n)).2.2.1)
  refine ⟨g, c, ⋃ n, V n, hg, hg' 0, countable_iUnion fun n ↦ (hw n (s n)).1,
    H, rfl, fun n ↦ ⟨succ n, V n, subset_iUnion V n, ?_⟩⟩
  have hmark : Mark K F E L (H n) (p n) (c n) (V n) (r (n + 1)) :=
    (hw n (s n)).2.2.2
  exact hmark.keep (hg' (n + 1))

/-- Any countable list from the common alphabet can be recorded by a
uniformly small perturbation preserving the initial compact piece. Knowing
the initial trace, one real and countably many evaluations recovers the list. -/
public theorem record (K : A → Set X) (hk : ∀ a, IsCompact (K a))
    (F : ∀ H : Piece X, ∀ a, Local H.val (K a)) (ha : #A ≤ 𝔠) (H₀ : Piece X)
    (hi : ∀ H : Piece X, #I ≤ #(Alphabet K F H)) :
    ∃ (out : CpSpace X → {ε : ℝ // 0 < ε} → (ℕ → I) → CpSpace X)
      (stamp : CpSpace X → {ε : ℝ // 0 < ε} → (ℕ → I) → ℝ)
      (probe : CpSpace X → {ε : ℝ // 0 < ε} → (ℕ → I) → Set X),
      (∀ f ε p x, |(out f ε p).val x - f.val x| < ε.val) ∧
      (∀ f ε p, EqOn (out f ε p).val f.val H₀.val) ∧
      (∀ f ε p, (probe f ε p).Countable) ∧
      ∀ f ε p g η q, EqOn f.val g.val H₀.val → stamp f ε p = stamp g η q →
        EqOn (out f ε p).val (out g η q).val (probe f ε p) → p = q := by
  classical
  obtain ⟨e⟩ := codes ha
  let E (H) := Classical.choice (show Nonempty (I ↪ Alphabet K F H) from hi H)
  obtain ⟨L, hL⟩ := run K hk F E H₀
  choose out c probe h using hL
  refine ⟨out, fun f ε p ↦ e (c f ε p), probe,
    fun f ε p ↦ (h f ε p).1, fun f ε p ↦ (h f ε p).2.1,
    fun f ε p ↦ (h f ε p).2.2.1, fun f ε p g η q hfg he hv ↦ ?_⟩
  have hp := (h f ε p).2.2.2
  have hq := (h g η q).2.2.2
  rw [← e.injective he] at hq
  exact read hp hq ((h f ε p).2.1.trans (hfg.trans (h g η q).2.1.symm)) hv

end TopologyByExample.OpenProblems.Resolved.PsiLift
