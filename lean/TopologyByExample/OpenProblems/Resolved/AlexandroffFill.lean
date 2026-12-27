/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Alexandroff
import Mathlib.SetTheory.Cardinal.Finite

/-!
# Partially ordered sets all of whose points have the maximal dimension

Every partially ordered set whose chains have at most `k + 1` elements is contained in one of the
same kind in which the boundary of every principal upper set `{y | x ≤ y}` contains a chain with
`k` elements. Hence every nonempty Alexandroff `T₀`-space of small inductive dimension at most `k`
is contained in one whose dimension is `k` at every point. We attach to each point which is not the
end of a chain with `k + 1` elements a copy of a finite set, consisting of two chains with `k`
elements below two maximal elements.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.AlexandroffDim

open OpenProblems.QagtPartQ3

/-- The finite set attached to a point: two chains `low b i`, and two maximal elements. -/
inductive Gadget (k : ℕ) : Type
  /-- The elements of the two chains. -/
  | low (b : Bool) (i : Fin k)
  /-- The two maximal elements. -/
  | high (b : Bool)

namespace Gadget

/-- The order on the finite set. -/
def Le {k : ℕ} : Gadget k → Gadget k → Prop
  | low b i, low c j => b = c ∧ i ≤ j
  | low _ _, high _ => True
  | high b, high c => b = c
  | high _, low _ _ => False

instance (k : ℕ) : Finite (Gadget k) :=
  Finite.of_surjective (fun x : (Bool × Fin k) ⊕ Bool ↦ x.elim (fun p ↦ low p.1 p.2) high) (by
    rintro (⟨b, i⟩ | b)
    · exact ⟨.inl (b, i), rfl⟩
    · exact ⟨.inr b, rfl⟩)

end Gadget

/-- The set `U` with a copy of the finite set for every point of rank less than `k`. -/
inductive Fill (U : Type) (r : U → ℕ) (k : ℕ) : Type
  /-- The points of `U`. -/
  | old (a : U)
  /-- The new points. -/
  | new (x : U) (h : r x < k) (s : Gadget k)

namespace Fill

variable {U : Type} [PartialOrder U] {r : U → ℕ} {k : ℕ}

/-- The order. -/
def Le : Fill U r k → Fill U r k → Prop
  | old a, old b => a ≤ b
  | old a, new x _ (.high true) => a ≤ x
  | old _, new _ _ _ => False
  | new _ _ _, old _ => False
  | new x _ s, new y _ t => x = y ∧ s.Le t

instance : PartialOrder (Fill U r k) where
  le := Le
  le_refl := by
    rintro (a | ⟨x, h, ⟨b, i⟩ | b⟩)
    · exact le_refl a
    · exact ⟨rfl, rfl, le_rfl⟩
    · exact ⟨rfl, rfl⟩
  le_trans := by
    rintro (a | ⟨x, h, ⟨b, i⟩ | (_ | _)⟩) (a' | ⟨x', h', ⟨b', i'⟩ | (_ | _)⟩)
      (a'' | ⟨x'', h'', ⟨b'', i''⟩ | (_ | _)⟩) h1 h2 <;>
      simp only [Le, Gadget.Le, and_true, and_false, reduceCtorEq] at h1 h2 ⊢ <;> grind
  le_antisymm := by
    rintro (a | ⟨x, h, ⟨b, i⟩ | (_ | _)⟩) (a' | ⟨x', h', ⟨b', i'⟩ | (_ | _)⟩) h1 h2 <;>
      simp only [Le, Gadget.Le, and_true, and_false, reduceCtorEq] at h1 h2 ⊢ <;> grind

theorem old_le_old {a b : U} : (old a : Fill U r k) ≤ old b ↔ a ≤ b := Iff.rfl

/-- The rank. -/
def rank : Fill U r k → ℕ
  | old a => r a
  | new _ _ (.low _ i) => i
  | new _ _ (.high _) => k

omit [PartialOrder U] in
theorem rank_le (hk : ∀ x, r x ≤ k) : ∀ x : Fill U r k, x.rank ≤ k
  | old a => hk a
  | new _ _ (.low _ i) => i.isLt.le
  | new _ _ (.high _) => le_rfl

theorem rank_lt (hr : ∀ x y, x < y → r x < r y) {x y : Fill U r k} (h : x < y) :
    x.rank < y.rank := by
  have hle : Le x y := h.le
  have hne := h.ne
  have hr' : ∀ x y, x ≤ y → r x ≤ r y := fun x y hxy ↦ by
    rcases hxy.lt_or_eq with h | rfl
    · exact (hr _ _ h).le
    · exact le_rfl
  rcases x with a | ⟨x, h1, ⟨b, i⟩ | (_ | _)⟩ <;>
    rcases y with a' | ⟨x', h1', ⟨b', i'⟩ | (_ | _)⟩ <;>
    simp only [Le, Gadget.Le, and_true, and_false, reduceCtorEq] at hle
  · exact hr _ _ (lt_of_le_of_ne hle fun h ↦ hne (h ▸ rfl))
  · exact (hr' _ _ hle).trans_lt h1'
  · obtain ⟨rfl, rfl, hij⟩ := hle
    exact lt_of_le_of_ne hij fun h ↦ hne (by rw [Fin.ext h])
  · exact i.isLt
  · exact i.isLt
  · exact (hne (hle ▸ rfl)).elim
  · exact (hne (hle ▸ rfl)).elim

variable [TopologicalSpace (Fill U r k)] [Topology.IsUpperSet (Fill U r k)]

omit [TopologicalSpace (Fill U r k)] [Topology.IsUpperSet (Fill U r k)] in
theorem low_strictMono (x : U) (h : r x < k) (b : Bool) :
    StrictMono fun i : Fin k ↦ (new x h (.low b i) : Fill U r k) := by
  intro i j hij
  refine lt_of_le_of_ne ⟨rfl, rfl, hij.le⟩ fun he ↦ ?_
  injection he with _ he
  injection he with _ he
  exact hij.ne he

theorem exists_chain (hk : ∀ x, r x ≤ k)
    (hc : ∀ x, ∃ f : Fin (r x + 1) → U, StrictMono f ∧ f (Fin.last _) = x) (x : Fill U r k) :
    ∃ f : Fin k → Fill U r k, StrictMono f ∧ ∀ i, f i ∈ frontier (Ici x) := by
  rcases x with a | ⟨x, h, ⟨b, i⟩ | b⟩
  · rcases (hk a).lt_or_eq with h | h
    · exact ⟨_, low_strictMono a h true, fun i ↦ mem_frontier.2
        ⟨fun h' ↦ h', new a h (.high true), le_refl a, rfl, trivial⟩⟩
    · obtain ⟨f, hf, hl⟩ := hc a
      have key : ∀ n, r a = n → ∃ f : Fin n → Fill U r k, StrictMono f ∧
          ∀ i, f i ∈ frontier (Ici (old a)) := by
        rintro _ rfl
        refine ⟨fun i ↦ old (f i.castSucc), fun i j hij ↦ ?_, fun i ↦ ?_⟩
        · have := hf (Fin.castSucc_lt_castSucc_iff.2 hij)
          exact ⟨this.le, this.not_ge⟩
        · have := hf (Fin.castSucc_lt_last i)
          rw [hl] at this
          exact mem_frontier.2 ⟨this.not_ge, old a, le_rfl, this.le⟩
      exact key k h
  · refine ⟨_, low_strictMono x h (!b), fun j ↦ mem_frontier.2
      ⟨fun h' ↦ ?_, new x h (.high true), ⟨rfl, trivial⟩, rfl, trivial⟩⟩
    exact Bool.eq_not_self b |>.mp h'.2.1
  · exact ⟨_, low_strictMono x h true, fun j ↦ mem_frontier.2
      ⟨fun h' ↦ h'.2, new x h (.high b), le_rfl, rfl, trivial⟩⟩

omit [TopologicalSpace (Fill U r k)] [Topology.IsUpperSet (Fill U r k)] [PartialOrder U] in
theorem mk_le {τ : Cardinal.{0}} (hτ : ℵ₀ ≤ τ) (hU : #U ≤ τ) : #(Fill U r k) ≤ τ := by
  have h1 : #(Fill U r k) ≤ #(U ⊕ (U × Gadget k)) := by
    refine Cardinal.mk_le_of_injective (f := fun x ↦ match x with
      | old a => .inl a
      | new x _ s => .inr (x, s)) ?_
    rintro (a | ⟨x, h, s⟩) (a' | ⟨x', h', s'⟩) he
    · exact congrArg old (Sum.inl.inj he)
    · exact (Sum.inl_ne_inr he).elim
    · exact (Sum.inr_ne_inl he).elim
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Sum.inr.inj he)
      rfl
  refine h1.trans ?_
  rw [Cardinal.mk_sum, Cardinal.mk_prod]
  simp only [Cardinal.lift_id]
  have h2 : #(Gadget k) ≤ τ := (Cardinal.lt_aleph0_of_finite _).le.trans hτ
  exact Cardinal.add_le_of_le hτ hU ((mul_le_mul' hU h2).trans (Cardinal.mul_eq_self hτ).le)

end Fill

/-- If every boundary contains a chain with `k` elements and the ranks are at most `k`, all points
have the dimension of the space. -/
theorem full_kernel {X : Type} [TopologicalSpace X] [PartialOrder X] [Topology.IsUpperSet X]
    {k : ℕ} {r : X → ℕ} (hr : ∀ x y, x < y → r x < r y) (hk : ∀ x, r x ≤ k)
    (hc : ∀ x : X, ∃ f : Fin k → X, StrictMono f ∧ ∀ i, f i ∈ frontier (Ici x)) (n : ℕ)
    (hn : ExactSmallInd n X) (x : X) :
    SmallIndAtLe n X x ∧ (n = 0 ∨ ¬ SmallIndAtLe (n - 1) X x) := by
  constructor
  · intro U hU hx
    cases n with
    | zero =>
      obtain ⟨V, h1, h2, h3, h4⟩ := hn.2.1 x U hU hx
      exact ⟨V, h1, h2, h3, .inl ⟨rfl, h4⟩⟩
    | succ n =>
      obtain ⟨V, h1, h2, h3, h4⟩ := hn.2.1 x U hU hx
      exact ⟨V, h1, h2, h3, .inr ⟨n.succ_pos, h4⟩⟩
  · refine hn.2.2.imp_right fun h1 h2 ↦ ?_
    obtain ⟨f, hf, hfr⟩ := hc x
    exact h1 (small_of_rank _ X r hr fun y ↦ (hk y).trans (le_of_smallIndAtLe h2 hf hfr))

end TopologyByExample.OpenProblems.Resolved.AlexandroffDim
