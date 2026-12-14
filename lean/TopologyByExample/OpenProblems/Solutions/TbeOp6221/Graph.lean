/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6221.Setup

/-!
# TBE-OP-6221: labelled graphs and their generator families

Vertices are `ℕ`, the `k`-th edge is `edge k = (a_k, b_k)` with an additive automorphism
`lab k` of `A`. Generators: `inl i` with functional `v ↦ v i`, and `inr k` with functional
`v ↦ v a_k + lab k (v b_k)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6221

open Set

variable {A : Type} [AddCommGroup A]

/-- A labelled graph on vertex set `ℕ`: simple, loopless, triangle-free, locally finite, all
degrees at least 2. -/
structure LGraph (A : Type) [AddCommGroup A] where
  /-- The `k`-th edge `(a_k, b_k)`. -/
  edge : ℕ → ℕ × ℕ
  /-- The label of the `k`-th edge. -/
  lab : ℕ → (A ≃+ A)
  ne : ∀ k, (edge k).1 ≠ (edge k).2
  simple : ∀ k l, ({(edge k).1, (edge k).2} : Set ℕ) = {(edge l).1, (edge l).2} → k = l
  trifree : ∀ a b c : ℕ, (∃ k, edge k = (a, b) ∨ edge k = (b, a)) →
    (∃ k, edge k = (b, c) ∨ edge k = (c, b)) →
    (∃ k, edge k = (a, c) ∨ edge k = (c, a)) → False
  locfin : ∀ i : ℕ, {j : ℕ | ∃ k, edge k = (i, j) ∨ edge k = (j, i)}.Finite
  deg2 : ∀ i : ℕ, ∃ j l : ℕ, j ≠ l ∧ (∃ k, edge k = (i, j) ∨ edge k = (j, i)) ∧
    (∃ k, edge k = (i, l) ∨ edge k = (l, i))

namespace LGraph

variable (L : LGraph A)

/-- Adjacency. -/
def Adj (a b : ℕ) : Prop := ∃ k, L.edge k = (a, b) ∨ L.edge k = (b, a)

/-- The generator functionals. -/
def ell : ℕ ⊕ ℕ → ((ℕ → A) →+ A)
  | .inl i => Pi.evalAddMonoidHom (fun _ : ℕ => A) i
  | .inr k => Pi.evalAddMonoidHom (fun _ : ℕ => A) (L.edge k).1 +
      (L.lab k : A →+ A).comp (Pi.evalAddMonoidHom (fun _ : ℕ => A) (L.edge k).2)

@[simp] theorem ell_inl (i : ℕ) (v : ℕ → A) : L.ell (.inl i) v = v i := rfl
@[simp] theorem ell_inr (k : ℕ) (v : ℕ → A) :
    L.ell (.inr k) v = v (L.edge k).1 + L.lab k (v (L.edge k).2) := rfl

/-- A triangular criterion for joint surjectivity: `f` is onto along some coordinate `p`, and
along some coordinate `q` the map `f` vanishes while `g` is onto. -/
theorem joint_of_single {f g : (ℕ → A) →+ A} (p q : ℕ)
    (hp : Function.Surjective (fun x : A => f (Pi.single p x)))
    (hf : ∀ y : A, f (Pi.single q y) = 0)
    (hq : Function.Surjective (fun y : A => g (Pi.single q y))) :
    Function.Surjective (fun v : ℕ → A => (f v, g v)) := by
  rintro ⟨x, y⟩
  obtain ⟨x', hx'⟩ := hp x
  obtain ⟨y', hy'⟩ := hq (y - g (Pi.single p x'))
  refine ⟨Pi.single p x' + Pi.single q y', ?_⟩
  simp only at hx' hy'
  simp [map_add, hx', hy', hf]

theorem ell_inl_single_of_ne {i q : ℕ} (h : q ≠ i) (y : A) :
    L.ell (.inl i) (Pi.single q y) = 0 := by
  simp [Ne.symm h]

theorem ell_inl_single_surj (i : ℕ) :
    Function.Surjective (fun y : A => L.ell (.inl i) (Pi.single i y)) :=
  fun y => ⟨y, by simp⟩

theorem ell_inr_single_of_notMem {k q : ℕ} (h1 : q ≠ (L.edge k).1) (h2 : q ≠ (L.edge k).2)
    (y : A) : L.ell (.inr k) (Pi.single q y) = 0 := by
  simp [Ne.symm h1, Ne.symm h2]

theorem ell_inr_single_fst_surj (k : ℕ) :
    Function.Surjective (fun y : A => L.ell (.inr k) (Pi.single (L.edge k).1 y)) :=
  fun y => ⟨y, by simp [Ne.symm (L.ne k)]⟩

theorem ell_inr_single_snd_surj (k : ℕ) :
    Function.Surjective (fun y : A => L.ell (.inr k) (Pi.single (L.edge k).2 y)) :=
  fun y => ⟨(L.lab k).symm y, by simp [L.ne k]⟩

/-- Every generator is onto along some coordinate. -/
theorem ell_single_surj (X : ℕ ⊕ ℕ) :
    ∃ p, Function.Surjective (fun x : A => L.ell X (Pi.single p x)) := by
  rcases X with i | k
  · exact ⟨i, L.ell_inl_single_surj i⟩
  · exact ⟨_, L.ell_inr_single_fst_surj k⟩

theorem joint_swap {f g : (ℕ → A) →+ A}
    (h : Function.Surjective (fun v : ℕ → A => (f v, g v))) :
    Function.Surjective (fun v : ℕ → A => (g v, f v)) := by
  rintro ⟨x, y⟩
  obtain ⟨v, hv⟩ := h (y, x)
  exact ⟨v, by simpa [Prod.ext_iff, and_comm] using hv⟩

theorem joint_inl_inr (i k : ℕ) :
    Function.Surjective (fun v : ℕ → A => (L.ell (.inl i) v, L.ell (.inr k) v)) := by
  by_cases hi : (L.edge k).1 = i
  · refine joint_of_single i (L.edge k).2 (L.ell_inl_single_surj i)
      (L.ell_inl_single_of_ne ?_) (L.ell_inr_single_snd_surj k)
    rw [← hi]; exact Ne.symm (L.ne k)
  · exact joint_of_single i (L.edge k).1 (L.ell_inl_single_surj i)
      (L.ell_inl_single_of_ne hi) (L.ell_inr_single_fst_surj k)

theorem joint_inr_inr (k l : ℕ) (h : k ≠ l) :
    Function.Surjective (fun v : ℕ → A => (L.ell (.inr k) v, L.ell (.inr l) v)) := by
  obtain ⟨p, hp⟩ := L.ell_single_surj (.inr k)
  set a := (L.edge k).1
  set b := (L.edge k).2
  by_cases hc : (L.edge l).1 = a ∨ (L.edge l).1 = b
  · by_cases hd : (L.edge l).2 = a ∨ (L.edge l).2 = b
    · exfalso
      apply h
      apply L.simple
      have hne := L.ne l
      rcases hc with hc | hc <;> rcases hd with hd | hd
      · exact absurd (hc.trans hd.symm) hne
      · rw [hc, hd]
      · rw [hc, hd, Set.pair_comm]
      · exact absurd (hc.trans hd.symm) hne
    · push Not at hd
      exact joint_of_single p _ hp (L.ell_inr_single_of_notMem hd.1 hd.2)
        (L.ell_inr_single_snd_surj l)
  · push Not at hc
    exact joint_of_single p _ hp (L.ell_inr_single_of_notMem hc.1 hc.2)
      (L.ell_inr_single_fst_surj l)

/-- Lemma 2.1: any two distinct generators are jointly onto `A × A`. -/
theorem joint (X Y : ℕ ⊕ ℕ) (h : X ≠ Y) :
    Function.Surjective (fun v : ℕ → A => (L.ell X v, L.ell Y v)) := by
  rcases X with i | k <;> rcases Y with j | l
  · exact joint_of_single i j (L.ell_inl_single_surj i)
      (L.ell_inl_single_of_ne fun hji => h (by rw [hji])) (L.ell_inl_single_surj j)
  · exact L.joint_inl_inr i l
  · exact joint_swap (L.joint_inl_inr j k)
  · exact L.joint_inr_inr k l fun hkl => h (by rw [hkl])

variable [TopologicalSpace A] [DiscreteTopology A]

theorem continuous_ell (X : ℕ ⊕ ℕ) : Continuous (L.ell X) := by
  rcases X with i | k
  · exact continuous_apply i
  · have h1 : Continuous fun v : ℕ → A => (v (L.edge k).1, v (L.edge k).2) :=
      (continuous_apply _).prodMk (continuous_apply _)
    have h2 : Continuous fun p : A × A => p.1 + L.lab k p.2 := continuous_of_discreteTopology
    exact h2.comp h1

/-- The generator family as a `Setup`. -/
def setup : Setup ℕ A (ℕ ⊕ ℕ) where
  ell := L.ell
  cont := L.continuous_ell
  joint := L.joint

@[simp] theorem setup_ell : L.setup.ell = L.ell := rfl

end LGraph

end TopologyByExample.OpenProblems.Solutions.TbeOp6221
