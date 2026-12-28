/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Extension
public import Mathlib.Order.Hom.CompleteLattice

/-!
# Coherent Boolean ultralimits

We need a Boolean homomorphism on sequences preserving constants and ignoring
finite initial segments. Two such homomorphisms on smaller algebras extend to
a common one provided all positive intersections can be realised arbitrarily
far out. A further lower bound may be imposed by checking the same criterion
with one more term.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v w

namespace TopologyByExample.Forcing.Preparation

/-- A Boolean ultralimit preserving all constants and ignoring finite prefixes. -/
structure Ultra (B : Type u) [CompleteBooleanAlgebra B]
    extends BoundedLatticeHom (ℕ → B) B where
  /-- The diagonal copy of the original algebra is fixed. -/
  const : ∀ b, toBoundedLatticeHom (fun _ ↦ b) = b
  /-- Any cofinite event is true in the limit. -/
  tail : ∀ k : ℕ, toBoundedLatticeHom (fun n ↦ if k ≤ n then ⊤ else ⊥) = ⊤

namespace Ultra

variable {B : Type u} [CompleteBooleanAlgebra B]

instance : FunLike (Ultra B) (ℕ → B) B where
  coe T := T.toBoundedLatticeHom
  coe_injective := by
    rintro ⟨f, _, _⟩ ⟨g, _, _⟩ h
    have : f = g := DFunLike.coe_injective h
    subst g
    rfl

instance : BoundedLatticeHomClass (Ultra B) (ℕ → B) B where
  map_bot T := map_bot T.toBoundedLatticeHom
  map_top T := map_top T.toBoundedLatticeHom
  map_inf T := map_inf T.toBoundedLatticeHom
  map_sup T := map_sup T.toBoundedLatticeHom

variable (T : Ultra B)

theorem mono {a b : ℕ → B} (h : a ≤ b) : T a ≤ T b := OrderHomClass.mono T h

@[simp]
theorem const_apply (b : B) : T (fun _ ↦ b) = b := T.const b

@[simp]
theorem tail_apply (k : ℕ) : T (fun n ↦ if k ≤ n then ⊤ else ⊥) = ⊤ := T.tail k

@[simp]
theorem inf (a b : ℕ → B) : T (fun n ↦ a n ⊓ b n) = T a ⊓ T b := map_inf T a b

@[simp]
theorem compl (a : ℕ → B) : T (fun n ↦ (a n)ᶜ) = (T a)ᶜ := map_compl' T a

/-- Any event positive in the limit is positive arbitrarily far out. -/
theorem positive {a : ℕ → B} (h : T a ≠ ⊥) (k : ℕ) : ∃ n ≥ k, a n ≠ ⊥ := by
  by_contra! hn
  have he : (fun n ↦ a n ⊓ (if k ≤ n then ⊤ else ⊥)) = fun _ ↦ (⊥ : B) := by
    funext n
    by_cases hk : k ≤ n
    · rw [hn n hk, bot_inf_eq]
    · rw [ite_eq_right hk, inf_bot_eq]
  have ht := congrArg T he
  rw [T.inf, T.tail_apply, inf_top_eq, T.const_apply] at ht
  exact h ht

private theorem exact_of_bounds {A : Type*} [BooleanAlgebra A] {f g : A → B}
    (hf : ∀ a, f aᶜ = (f a)ᶜ) (hg : ∀ a, g aᶜ = (g a)ᶜ)
    (h : ∀ a, f a ≤ g a) (a : A) : g a = f a := by
  refine le_antisymm ?_ (h a)
  rw [← compl_le_compl_iff_le, ← hf, ← hg]
  exact h _

/-- The constant and tail requirements alone always have a solution. -/
theorem nonempty (B : Type u) [CompleteBooleanAlgebra B] : Nonempty (Ultra B) := by
  let a (i : B × ℕ) (n : ℕ) := if i.2 ≤ n then i.1 else ⊥
  have hb (i : B × ℕ) (h : a i = ⊥) : i.1 = ⊥ := by
    simpa only [a, le_refl, ↓reduceIte, Pi.bot_apply] using congrFun h i.2
  have hd (i j : B × ℕ) : ∃ l : B × ℕ, a l ≤ a i ⊓ a j ∧ i.1 ⊓ j.1 ≤ l.1 := by
    refine ⟨(i.1 ⊓ j.1, max i.2 j.2), fun n ↦ ?_, le_rfl⟩
    by_cases h : max i.2 j.2 ≤ n
    · simp only [a, Pi.inf_apply, ite_eq_left h, ite_eq_left (max_le_iff.mp h).1,
        ite_eq_left (max_le_iff.mp h).2, le_refl]
    · simp only [a, ite_eq_right h, bot_le]
  obtain ⟨g, hg⟩ := extend_directed a Prod.fst ⟨(⊤, 0), rfl⟩ hb hd
  refine ⟨g, ?_, ?_⟩
  · refine exact_of_bounds (f := id) (g := fun b ↦ g (fun _ ↦ b)) (fun _ ↦ rfl)
      (fun b ↦ map_compl' g (fun _ ↦ b)) ?_
    intro b
    simpa only [a, Nat.zero_le, ↓reduceIte, id_eq] using hg (b, 0)
  · intro k
    exact top_unique (hg (⊤, k))

variable {C : Type v} {W : Type w} [CompleteBooleanAlgebra C] [CompleteBooleanAlgebra W]

private structure Test (B C W : Type*) where
  s : ℕ → B
  t : ℕ → C
  x : W
  k : ℕ
  extra : Bool

private def Test.meet (i j : Test B C W) : Test B C W :=
  ⟨i.s ⊓ j.s, i.t ⊓ j.t, i.x ⊓ j.x, max i.k j.k, i.extra || j.extra⟩

private theorem extra_inf (u v : Bool) (b : W) :
    (if u || v then b else ⊤) = (if u then b else ⊤) ⊓ (if v then b else ⊤) := by
  cases u <;> cases v <;> simp

private theorem flatten (a b c d a' b' c' d' : W) :
    (a ⊓ a') ⊓ (b ⊓ b') ⊓ (c ⊓ c') ⊓ (d ⊓ d') =
      (a ⊓ b ⊓ c ⊓ d) ⊓ (a' ⊓ b' ⊓ c' ⊓ d') := by
  rw [inf_inf_inf_comm a, inf_inf_inf_comm (a ⊓ b), inf_inf_inf_comm (a ⊓ b ⊓ c)]

/-- Simultaneously extend two ultralimits along complete homomorphisms and
impose a lower bound on one further value. The two consistency tests concern
an arbitrary background intersection, with and without the extra value. -/
theorem extend (e : CompleteLatticeHom B W) (f : CompleteLatticeHom C W)
    (U : Ultra B) (V : Ultra C) (q : W) (p : ℕ → W)
    (h : ∀ (s : ℕ → B) (t : ℕ → C) (x : W) (k : ℕ),
      x ⊓ e (U s) ⊓ f (V t) ≠ ⊥ → ∃ n ≥ k, x ⊓ e (s n) ⊓ f (t n) ≠ ⊥)
    (hp : ∀ (s : ℕ → B) (t : ℕ → C) (x : W) (k : ℕ),
      x ⊓ e (U s) ⊓ f (V t) ⊓ q ≠ ⊥ → ∃ n ≥ k, x ⊓ e (s n) ⊓ f (t n) ⊓ p n ≠ ⊥) :
    ∃ T : Ultra W, (∀ s, T (fun n ↦ e (s n)) = e (U s)) ∧
      (∀ t, T (fun n ↦ f (t n)) = f (V t)) ∧ q ≤ T p := by
  let a (i : Test B C W) (n : ℕ) := if i.k ≤ n then
    i.x ⊓ e (i.s n) ⊓ f (i.t n) ⊓ (if i.extra then p n else ⊤) else ⊥
  let b (i : Test B C W) :=
    i.x ⊓ e (U i.s) ⊓ f (V i.t) ⊓ (if i.extra then q else ⊤)
  have hb (i : Test B C W) (hi : a i = ⊥) : b i = ⊥ := by
    by_contra hn
    cases hd : i.extra with
    | false =>
      simp only [b, hd, Bool.false_eq_true, ↓reduceIte, inf_top_eq] at hn
      obtain ⟨n, hk, hne⟩ := h i.s i.t i.x i.k hn
      exact hne (by simpa only [a, hd, Bool.false_eq_true, ↓reduceIte, hk, inf_top_eq,
        Pi.bot_apply] using congrFun hi n)
    | true =>
      simp only [b, hd, ↓reduceIte] at hn
      obtain ⟨n, hk, hne⟩ := hp i.s i.t i.x i.k hn
      exact hne (by simpa only [a, hd, ↓reduceIte, hk, Pi.bot_apply] using congrFun hi n)
  have hd (i j : Test B C W) :
      ∃ l, a l ≤ a i ⊓ a j ∧ b i ⊓ b j ≤ b l := by
    refine ⟨i.meet j, fun n ↦ ?_, ?_⟩
    · by_cases hk : max i.k j.k ≤ n
      · obtain ⟨hi, hj⟩ := max_le_iff.mp hk
        simp only [a, Test.meet, hk, hi, hj, ↓reduceIte, Pi.inf_apply, map_inf, extra_inf,
          flatten, le_refl]
      · simp only [a, Test.meet, hk, ↓reduceIte, bot_le]
    · simp only [b, Test.meet, map_inf, extra_inf, flatten, le_refl]
  have htop : ∃ i, b i = ⊤ := by
    exact ⟨⟨⊤, ⊤, ⊤, 0, false⟩, by simp [b]⟩
  obtain ⟨g, hg⟩ := extend_directed a b htop hb hd
  have hc : ∀ x, g (fun _ ↦ x) = x := by
    refine exact_of_bounds (f := id) (g := fun x ↦ g (fun _ ↦ x)) (fun _ ↦ rfl)
      (fun x ↦ map_compl' g (fun _ ↦ x)) ?_
    intro x
    simpa [a, b] using hg ⟨⊤, ⊤, x, 0, false⟩
  have ht (k : ℕ) : g (fun n ↦ if k ≤ n then ⊤ else ⊥) = ⊤ := by
    exact top_unique (by simpa [a, b] using hg ⟨⊤, ⊤, ⊤, k, false⟩)
  refine ⟨⟨g, hc, ht⟩, ?_, ?_, ?_⟩
  · refine exact_of_bounds (f := fun s ↦ e (U s)) (g := fun s ↦ g (fun n ↦ e (s n)))
      (fun s ↦ by rw [map_compl', map_compl']) ?_ ?_
    · intro s
      simp only [Pi.compl_apply, map_compl']
      exact map_compl' g (fun n ↦ e (s n))
    · intro s
      simpa [a, b] using hg ⟨s, ⊤, ⊤, 0, false⟩
  · refine exact_of_bounds (f := fun t ↦ f (V t)) (g := fun t ↦ g (fun n ↦ f (t n)))
      (fun t ↦ by rw [map_compl', map_compl']) ?_ ?_
    · intro t
      simp only [Pi.compl_apply, map_compl']
      exact map_compl' g (fun n ↦ f (t n))
    · intro t
      simpa [a, b] using hg ⟨⊤, t, ⊤, 0, false⟩
  · change q ≤ g p
    simpa [a, b] using hg ⟨⊤, ⊤, ⊤, 0, true⟩

end Ultra

end TopologyByExample.Forcing.Preparation
