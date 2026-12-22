/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableChainSpaces
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.Order.SuccPred.Int
import Mathlib.Data.Int.Interval
import Mathlib.Basic.Countable.Basic
import TopologyByExample.Theorems.CountableChainOrders
import Mathlib.SetTheory.Cardinal.Order
import Mathlib.Tactic.Linarith

/-!
# Ordered sums of intervals of integers

A block is a point, a copy of the natural numbers, a copy of the negative integers and zero, or a
copy of the integers. A family of blocks indexed by a linear order has an ordered sum, which is
given the topology whose open sets are the upper sets. If no block with a greatest element is
immediately followed by a block with a least element, the automorphisms of the sum are determined:
each consists of an automorphism of the index order that preserves the kinds of blocks, together
with a translation of each copy of the integers. The properties of the homeomorphism group are read
off from this description.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample

universe u

/-- The four kinds of blocks. -/
inductive OrderBlock
  /-- A single point. -/
  | point
  /-- A copy of the natural numbers. -/
  | up
  /-- A copy of the natural numbers with the order reversed. -/
  | down
  /-- A copy of the integers. -/
  | int
  deriving DecidableEq

namespace OrderBlock

/-- The integers belonging to a block. -/
def Mem : OrderBlock → ℤ → Prop
  | point, n => n = 0
  | up, n => 0 ≤ n
  | down, n => n ≤ 0
  | int, _ => True

/-- The block has a least element. -/
def hasMin : OrderBlock → Bool
  | point => true
  | up => true
  | down => false
  | int => false

/-- The block has a greatest element. -/
def hasMax : OrderBlock → Bool
  | point => true
  | up => false
  | down => true
  | int => false

theorem mem_zero (b : OrderBlock) : b.Mem 0 := by cases b <;> simp [Mem]

theorem mem_succ {b : OrderBlock} (h : b.hasMax = false) {n : ℤ} (hn : b.Mem n) :
    b.Mem (n + 1) := by
  cases b <;> simp_all [Mem, hasMax]
  omega

theorem mem_pred {b : OrderBlock} (h : b.hasMin = false) {n : ℤ} (hn : b.Mem n) :
    b.Mem (n - 1) := by
  cases b <;> simp_all [Mem, hasMin]
  omega

theorem le_zero {b : OrderBlock} (h : b.hasMax = true) {n : ℤ} (hn : b.Mem n) : n ≤ 0 := by
  cases b <;> simp_all [Mem, hasMax]

theorem zero_le {b : OrderBlock} (h : b.hasMin = true) {n : ℤ} (hn : b.Mem n) : 0 ≤ n := by
  cases b <;> simp_all [Mem, hasMin]

theorem mem_of_between {b : OrderBlock} {l m n : ℤ} (hl : b.Mem l) (hn : b.Mem n) (h : l ≤ m)
    (h' : m ≤ n) : b.Mem m := by
  cases b <;> simp_all [Mem] <;> omega

/-- A translation taking one block onto another is the identity unless both are the integers. -/
theorem eq_of_translate {a b : OrderBlock} {s : ℤ} (h : ∀ n, a.Mem n ↔ b.Mem (n + s)) :
    a = b ∧ (a ≠ int → s = 0) := by
  have h₀ := h 0
  have h₁ := h (-s)
  have h₂ := h (-s - 1)
  have h₃ := h (-s + 1)
  have h₄ := h 1
  have h₅ := h (-1)
  cases a <;> cases b <;> simp only [Mem, true_iff, iff_true] at h₀ h₁ h₂ h₃ h₄ h₅ <;>
    first
    | exact ⟨rfl, fun h ↦ (h rfl).elim⟩
    | exact ⟨rfl, fun _ ↦ by omega⟩
    | (exfalso; omega)

end OrderBlock

variable {I : Type u}

/-- The ordered sum of a family of blocks. -/
def BlockSum (c : I → OrderBlock) : Type u :=
  {p : I ×ₗ ℤ // (c (ofLex p).1).Mem (ofLex p).2}

namespace BlockSum

variable {c : I → OrderBlock}

/-- The point of a block with a given coordinate. -/
def mk (i : I) (n : ℤ) (h : (c i).Mem n) : BlockSum c := ⟨toLex (i, n), h⟩

/-- The index of the block containing a point. -/
def idx (x : BlockSum c) : I := (ofLex x.val).1

/-- The coordinate of a point in its block. -/
def pos (x : BlockSum c) : ℤ := (ofLex x.val).2

theorem mem (x : BlockSum c) : (c x.idx).Mem x.pos := x.property

@[simp] theorem idx_mk (i : I) (n : ℤ) (h : (c i).Mem n) : (mk i n h).idx = i := rfl

@[simp] theorem pos_mk (i : I) (n : ℤ) (h : (c i).Mem n) : (mk i n h).pos = n := rfl

theorem ext {x y : BlockSum c} (h : x.idx = y.idx) (h' : x.pos = y.pos) : x = y :=
  Subtype.ext (congrArg toLex (Prod.ext h h'))

variable [LinearOrder I]

noncomputable instance : LinearOrder (BlockSum c) :=
  inferInstanceAs (LinearOrder {p : I ×ₗ ℤ // (c (ofLex p).1).Mem (ofLex p).2})

/-- The open sets are the upper sets. -/
noncomputable instance : TopologicalSpace (BlockSum c) := Topology.upperSet (BlockSum c)

instance [Countable I] : Countable (BlockSum c) :=
  inferInstanceAs (Countable {p : I × ℤ // (c p.1).Mem p.2})

theorem lt_iff {x y : BlockSum c} :
    x < y ↔ x.idx < y.idx ∨ x.idx = y.idx ∧ x.pos < y.pos := Prod.Lex.lt_iff

theorem le_iff {x y : BlockSum c} :
    x ≤ y ↔ x.idx < y.idx ∨ x.idx = y.idx ∧ x.pos ≤ y.pos := Prod.Lex.le_iff

theorem idx_le {x y : BlockSum c} (h : x ≤ y) : x.idx ≤ y.idx :=
  (le_iff.1 h).elim le_of_lt fun h ↦ h.1.le

theorem isOpen_iff (s : Set (BlockSum c)) : IsOpen s ↔ IsUpperSet s := Iff.rfl

instance : HereditarilyConnectedSpace (BlockSum c) := ChainSpace.hereditarilyConnected isOpen_iff

instance : T0Space (BlockSum c) := ChainSpace.t0Space isOpen_iff

instance : AlexandrovDiscrete (BlockSum c) := ChainSpace.alexandrovDiscrete isOpen_iff

/-- An automorphism of the index order that preserves the kinds of blocks. -/
def Preserves (c : I → OrderBlock) (φ : I ≃o I) : Prop := ∀ i, c (φ i) = c i

theorem Preserves.symm {φ : I ≃o I} (h : Preserves c φ) : Preserves c φ.symm := fun i ↦ by
  rw [← h, φ.apply_symm_apply]

theorem preserves_refl : Preserves c (OrderIso.refl I) := fun _ ↦ rfl

/-- An automorphism of the index order and translations of the copies of the integers combine to a
homeomorphism. -/
theorem exists_homeo {φ : I ≃o I} (hφ : Preserves c φ) (s : I → ℤ)
    (hs : ∀ i, c i ≠ .int → s i = 0) :
    ∃ h : BlockSum c ≃ₜ BlockSum c, ∀ x, (h x).idx = φ x.idx ∧ (h x).pos = x.pos + s x.idx := by
  have shift (i : I) (n t : ℤ) (h : (c i).Mem n) (ht : c i ≠ .int → t = 0) :
      (c i).Mem (n + t) := by
    by_cases hi : c i = .int
    · rw [hi]
      trivial
    · rwa [ht hi, add_zero]
  let g : BlockSum c ≃o BlockSum c :=
    { toFun := fun x ↦ mk (φ x.idx) (x.pos + s x.idx) (by
        rw [hφ]
        exact shift _ _ _ x.mem (hs _))
      invFun := fun x ↦ mk (φ.symm x.idx) (x.pos + -s (φ.symm x.idx)) (by
        rw [hφ.symm]
        refine shift _ _ _ x.mem fun h ↦ ?_
        rw [hs _ (by rwa [hφ.symm]), neg_zero])
      left_inv := fun x ↦ ext (by simp) (by simp)
      right_inv := fun x ↦ ext (by simp) (by simp)
      map_rel_iff' := fun {x y} ↦ by
        change mk _ _ _ ≤ mk _ _ _ ↔ _
        rw [le_iff, le_iff]
        simp only [idx_mk, pos_mk, φ.lt_iff_lt, φ.injective.eq_iff]
        refine or_congr_right (and_congr_right fun h ↦ ?_)
        rw [h]
        exact add_le_add_iff_right _ }
  obtain ⟨h, hh⟩ := ChainSpace.exists_homeo isOpen_iff g
  exact ⟨h, fun x ↦ by
    rw [hh]
    exact ⟨rfl, rfl⟩⟩

/-- No block with a greatest element is immediately followed by one with a least element. -/
def Separated (c : I → OrderBlock) : Prop :=
  ∀ i j, i < j → (c i).hasMax = true → (c j).hasMin = true → ∃ k, i < k ∧ k < j

private theorem idx_eq_of_covBy (hc : Separated c) {x y : BlockSum c} (h : x ⋖ y) :
    x.idx = y.idx ∧ y.pos = x.pos + 1 := by
  rcases lt_iff.1 h.lt with hi | ⟨hi, hp⟩
  · exfalso
    have hx : (c x.idx).hasMax = true := by
      by_contra hx
      refine h.2 (c := mk x.idx (x.pos + 1) (OrderBlock.mem_succ (by simpa using hx) x.mem)) ?_ ?_
      · exact lt_iff.2 (.inr ⟨rfl, by simp⟩)
      · exact lt_iff.2 (.inl hi)
    have hy : (c y.idx).hasMin = true := by
      by_contra hy
      refine h.2 (c := mk y.idx (y.pos - 1) (OrderBlock.mem_pred (by simpa using hy) y.mem)) ?_ ?_
      · exact lt_iff.2 (.inl hi)
      · exact lt_iff.2 (.inr ⟨rfl, by simp⟩)
    obtain ⟨k, hk, hk'⟩ := hc _ _ hi hx hy
    exact h.2 (c := mk k 0 (OrderBlock.mem_zero _)) (lt_iff.2 (.inl hk)) (lt_iff.2 (.inl hk'))
  · refine ⟨hi, ?_⟩
    by_contra hne
    have hlt : x.pos + 1 < y.pos := by omega
    refine h.2 (c := mk x.idx (x.pos + 1) (OrderBlock.mem_of_between x.mem (hi ▸ y.mem)
      (by omega) hlt.le)) ?_ ?_
    · exact lt_iff.2 (.inr ⟨rfl, by simp⟩)
    · exact lt_iff.2 (.inr ⟨hi, hlt⟩)

private theorem covBy_mk {i : I} {n : ℤ} (h : (c i).Mem n) (h' : (c i).Mem (n + 1)) :
    mk i n h ⋖ mk i (n + 1) h' := by
  refine ⟨lt_iff.2 (.inr ⟨rfl, by simp⟩), fun z hz hz' ↦ ?_⟩
  rcases lt_iff.1 hz with h₁ | ⟨h₁, h₂⟩
  · exact (h₁.trans_le (idx_le hz'.le)).false
  · rcases lt_iff.1 hz' with h₃ | ⟨-, h₄⟩
    · exact (h₃.trans_eq h₁).false
    · simp only [pos_mk] at h₂ h₄
      omega

private theorem apply_mk (hc : Separated c) (g : BlockSum c ≃o BlockSum c) {i : I} {n : ℤ}
    (h : (c i).Mem n) : (g (mk i n h)).idx = (g (mk i 0 (OrderBlock.mem_zero _))).idx ∧
      (g (mk i n h)).pos = (g (mk i 0 (OrderBlock.mem_zero _))).pos + n := by
  induction n using Int.induction_on with
  | zero => simp
  | succ n ih =>
    have h' : (c i).Mem n :=
      OrderBlock.mem_of_between (OrderBlock.mem_zero _) h (by omega) (by omega)
    obtain ⟨h₁, h₂⟩ := ih h'
    obtain ⟨h₃, h₄⟩ := idx_eq_of_covBy hc ((apply_covBy_apply_iff g).2 (covBy_mk h' h))
    exact ⟨h₃.symm.trans h₁, by rw [h₄, h₂, add_assoc]⟩
  | pred n ih =>
    have h' : (c i).Mem (-n) :=
      OrderBlock.mem_of_between h (OrderBlock.mem_zero _) (by omega) (by omega)
    obtain ⟨h₁, h₂⟩ := ih h'
    have e : -(n : ℤ) - 1 + 1 = -n := by ring
    have := covBy_mk h (by rwa [e])
    obtain ⟨h₃, h₄⟩ := idx_eq_of_covBy hc ((apply_covBy_apply_iff g).2 this)
    simp only [e] at h₃ h₄
    exact ⟨h₃.trans h₁, by linarith⟩

/-- Every homeomorphism of a separated sum consists of an automorphism of the index order that
preserves the kinds of blocks and translations of the copies of the integers. -/
theorem exists_form (hc : Separated c) (h : BlockSum c ≃ₜ BlockSum c) :
    ∃ (φ : I ≃o I) (s : I → ℤ), Preserves c φ ∧ (∀ i, c i ≠ .int → s i = 0) ∧
      ∀ x, (h x).idx = φ x.idx ∧ (h x).pos = x.pos + s x.idx := by
  obtain ⟨g, hg⟩ := ChainSpace.exists_iso isOpen_iff h
  let base (i : I) : BlockSum c := mk i 0 (OrderBlock.mem_zero _)
  let f (g : BlockSum c ≃o BlockSum c) (i : I) : I := (g (base i)).idx
  have key (g : BlockSum c ≃o BlockSum c) (x : BlockSum c) :
      (g x).idx = f g x.idx ∧ (g x).pos = (g (base x.idx)).pos + x.pos := apply_mk hc g x.mem
  have inv (g : BlockSum c ≃o BlockSum c) (i : I) : f g.symm (f g i) = i := by
    rw [← (key g.symm (g (base i))).1, g.symm_apply_apply]
    rfl
  have mono (g : BlockSum c ≃o BlockSum c) : Monotone (f g) := fun i j hij ↦ by
    refine idx_le (g.monotone (le_iff.2 ?_))
    exact hij.lt_or_eq.imp id fun h ↦ ⟨h, le_rfl⟩
  let φ : I ≃o I :=
    { toFun := f g
      invFun := f g.symm
      left_inv := inv g
      right_inv := inv g.symm
      map_rel_iff' := fun {i j} ↦ ⟨fun h ↦ by
        have := mono g.symm h
        change f g.symm (f g i) ≤ f g.symm (f g j) at this
        rwa [inv, inv] at this, fun h ↦ mono g h⟩ }
  have trans (i : I) : c i = c (φ i) ∧ (c i ≠ .int → (g (base i)).pos = 0) := by
    refine OrderBlock.eq_of_translate fun n ↦ ⟨fun hn ↦ ?_, fun hn ↦ ?_⟩
    · have := (g (mk i n hn)).mem
      rwa [(key g _).1, (key g _).2, add_comm] at this
    · have h₁ := key g.symm (mk (φ i) _ hn)
      have h₂ := key g.symm (g (base i))
      rw [g.symm_apply_apply] at h₂
      have h₃ := (g.symm (mk (φ i) _ hn)).mem
      have e₁ : (g.symm (mk (φ i) _ hn)).idx = i := h₁.1.trans (inv g i)
      have e₂ : (g.symm (mk (φ i) _ hn)).pos = n := by
        have : (0 : ℤ) = (g.symm (base (φ i))).pos + (g (base i)).pos := h₂.2
        rw [h₁.2]
        simp only [idx_mk, pos_mk]
        linarith
      rwa [e₁, e₂] at h₃
  exact ⟨φ, fun i ↦ (g (base i)).pos, fun i ↦ (trans i).1.symm, fun i ↦ (trans i).2, fun x ↦ by
    rw [← hg, add_comm]
    exact key g x⟩

/-! ### The homeomorphism group -/

private theorem shift_support {i j : I} (hi : c i = .int) (n : ℤ) (hj : c j ≠ .int) :
    (if j = i then n else 0) = 0 := by
  rw [ite_eq_right_iff]
  rintro rfl
  exact (hj hi).elim

/-- The translation by one of one copy of the integers. -/
theorem exists_shift {i : I} (hi : c i = .int) : ∃ h : BlockSum c ≃ₜ BlockSum c,
    ∀ x, (h x).idx = x.idx ∧ (h x).pos = x.pos + if x.idx = i then 1 else 0 := by
  classical
  obtain ⟨h, hh⟩ := exists_homeo (preserves_refl (c := c)) (fun j ↦ if j = i then 1 else 0)
    fun j hj ↦ shift_support hi 1 hj
  exact ⟨h, hh⟩

theorem rigidSpace (hc : Separated c) (h : ∀ φ, Preserves c φ → ∀ i, φ i = i)
    (h' : ∀ i, c i ≠ .int) : RigidSpace (BlockSum c) := by
  refine ⟨fun g ↦ Homeomorph.ext fun x ↦ ?_⟩
  obtain ⟨φ, s, hφ, hs, hg⟩ := exists_form hc g
  exact ext ((hg x).1.trans (h φ hφ _)) (by rw [(hg x).2, hs _ (h' _), add_zero]; rfl)

theorem not_rigidSpace_of_int {i : I} (hi : c i = .int) : ¬RigidSpace (BlockSum c) := fun h ↦ by
  obtain ⟨g, hg⟩ := exists_shift hi
  have := (hg (mk i 0 (OrderBlock.mem_zero _))).2
  rw [h.out g] at this
  simp at this

theorem not_rigidSpace_of_moves {φ : I ≃o I} (hφ : Preserves c φ) {i : I} (hi : φ i ≠ i) :
    ¬RigidSpace (BlockSum c) := fun h ↦ by
  obtain ⟨g, hg⟩ := exists_homeo hφ (fun _ ↦ 0) fun _ _ ↦ rfl
  have := (hg (mk i 0 (OrderBlock.mem_zero _))).1
  rw [h.out g] at this
  exact hi this.symm

theorem abelianHomeomorphismGroup (hc : Separated c)
    (h : ∀ φ ψ, Preserves c φ → Preserves c ψ → ∀ i, φ (ψ i) = ψ (φ i))
    (h' : ∀ φ, Preserves c φ → ∀ i, c i = .int → φ i = i) :
    AbelianHomeomorphismGroup (BlockSum c) := by
  refine ⟨fun f g ↦ Homeomorph.ext fun x ↦ ?_⟩
  obtain ⟨φ, s, hφ, hs, hf⟩ := exists_form hc f
  obtain ⟨ψ, t, hψ, ht, hg⟩ := exists_form hc g
  refine ext ?_ ?_
  · simp only [Homeomorph.trans_apply, (hf _).1, (hg _).1]
    exact h ψ φ hψ hφ _
  · simp only [Homeomorph.trans_apply, (hf _).1, (hf _).2, (hg _).1, (hg _).2]
    by_cases hx : c x.idx = .int
    · rw [h' φ hφ _ hx, h' ψ hψ _ hx]
      ring
    · rw [hs _ hx, ht _ hx, hs _ (by rwa [hψ]), ht _ (by rwa [hφ])]

theorem not_abelianHomeomorphismGroup {φ : I ≃o I} (hφ : Preserves c φ) {i : I}
    (hi : c i = .int) (h : φ i ≠ i) : ¬AbelianHomeomorphismGroup (BlockSum c) := fun hab ↦ by
  obtain ⟨g, hg⟩ := exists_homeo hφ (fun _ ↦ 0) fun _ _ ↦ rfl
  obtain ⟨k, hk⟩ := exists_shift hi
  have := congrArg pos (DFunLike.congr_fun (hab.out g k) (mk i 0 (OrderBlock.mem_zero _)))
  simp [hg, hk, h] at this

theorem not_countableHomeomorphismGroup (h : {i | c i = .int}.Infinite) :
    ¬CountableHomeomorphismGroup (BlockSum c) := fun hc ↦ by
  classical
  have := hc.out
  have key (A : Set {i | c i = .int}) : ∃ g : BlockSum c ≃ₜ BlockSum c, ∀ i : {i | c i = .int},
      (g (mk i 0 (OrderBlock.mem_zero _))).pos = if i ∈ A then 1 else 0 := by
    obtain ⟨g, hg⟩ := exists_homeo (preserves_refl (c := c))
      (fun j ↦ if h : c j = .int then if (⟨j, h⟩ : {i | c i = .int}) ∈ A then 1 else 0 else 0)
      fun j hj ↦ dite_eq_right hj
    refine ⟨g, fun i ↦ ?_⟩
    rw [(hg _).2]
    have : c i = .int := i.property
    simp [this]
  choose G hG using key
  have inj : Function.Injective G := fun A B hAB ↦ by
    ext i
    have := (hG A i).symm.trans
      ((congrArg (fun g ↦ (g (mk i 0 (OrderBlock.mem_zero _))).pos) hAB).trans (hG B i))
    split_ifs at this with h₁ h₂ h₂ <;> simp_all
  have := h.to_subtype
  have := inj.countable
  obtain ⟨f, hf⟩ := exists_injective_nat (Set {i | c i = .int})
  exact Function.cantor_injective (fun s ↦ Infinite.natEmbedding {i | c i = .int} (f s))
    ((Infinite.natEmbedding {i | c i = .int}).injective.comp hf)

theorem countableHomeomorphismGroup [Countable (I ≃o I)] (hc : Separated c)
    (h' : {i | c i = .int}.Finite) : CountableHomeomorphismGroup (BlockSum c) := by
  choose Φ s hΦ hs hg using fun g : BlockSum c ≃ₜ BlockSum c ↦ exists_form hc g
  have := h'.to_subtype
  refine ⟨Function.Injective.countable
    (f := fun g ↦ (Φ g, fun j : {i | c i = .int} ↦ s g j)) fun g k hgk ↦ ?_⟩
  have h₁ : Φ g = Φ k := congrArg Prod.fst hgk
  have h₂ (j : I) : s g j = s k j := by
    by_cases hj : c j = .int
    · exact congrFun (congrArg Prod.snd hgk) ⟨j, hj⟩
    · rw [hs g j hj, hs k j hj]
  exact Homeomorph.ext fun x ↦ ext (by rw [(hg g x).1, (hg k x).1, h₁])
    (by rw [(hg g x).2, (hg k x).2, h₂])

theorem exists_trivial_stabiliser (hc : Separated c) (i : I)
    (h : ∀ φ, Preserves c φ → φ i = i → ∀ j, φ j = j) (h' : ∀ j, c j = .int → j = i) :
    ¬∀ x : BlockSum c, ∃ e : BlockSum c ≃ₜ BlockSum c, e x = x ∧ e ≠ Homeomorph.refl _ := by
  intro H
  obtain ⟨g, hx, hne⟩ := H (mk i 0 (OrderBlock.mem_zero _))
  obtain ⟨φ, s, hφ, hs, hg⟩ := exists_form hc g
  have h₁ := (hg (mk i 0 (OrderBlock.mem_zero _))).1
  have h₂ := (hg (mk i 0 (OrderBlock.mem_zero _))).2
  rw [hx] at h₁ h₂
  simp only [idx_mk, pos_mk, zero_add] at h₁ h₂
  refine hne (Homeomorph.ext fun x ↦ ext ((hg x).1.trans (h φ hφ h₁.symm _)) ?_)
  have : s x.idx = 0 := by
    by_cases hx : c x.idx = .int
    · rw [h' _ hx, ← h₂]
    · exact hs _ hx
  rw [(hg x).2, this, add_zero]
  rfl

theorem nontrivial_stabilisers (h : ∀ i, (∃ j, j ≠ i ∧ c j = .int) ∨
    ∃ φ, Preserves c φ ∧ φ i = i ∧ ∃ j, φ j ≠ j) (x : BlockSum c) :
    ∃ e : BlockSum c ≃ₜ BlockSum c, e x = x ∧ e ≠ Homeomorph.refl _ := by
  rcases h x.idx with ⟨j, hj, hj'⟩ | ⟨φ, hφ, hx, j, hj⟩
  · obtain ⟨g, hg⟩ := exists_shift hj'
    refine ⟨g, ext (hg x).1 (by simp [(hg x).2, hj.symm]), fun h ↦ ?_⟩
    have := (hg (mk j 0 (OrderBlock.mem_zero _))).2
    simp [h] at this
  · obtain ⟨g, hg⟩ := exists_homeo hφ (fun _ ↦ 0) fun _ _ ↦ rfl
    refine ⟨g, ext ((hg x).1.trans hx) (by simp [(hg x).2]), fun h ↦ hj ?_⟩
    have := (hg (mk j 0 (OrderBlock.mem_zero _))).1
    rw [h] at this
    exact this.symm

theorem finitelyManyOrbitsSpace {T : Set I} (hT : T.Finite)
    (h : ∀ i, ∃ t ∈ T, ∃ φ, Preserves c φ ∧ φ t = i) (h' : ∀ i, c i = .int ∨ c i = .point) :
    FinitelyManyOrbitsSpace (BlockSum c) := by
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.2
    ⟨(fun i ↦ mk i 0 (OrderBlock.mem_zero _)) '' T, hT.image _, fun x ↦ ?_⟩
  obtain ⟨t, ht, φ, hφ, hx⟩ := h x.idx
  refine ⟨_, mem_image_of_mem _ ht, ?_⟩
  by_cases hi : c x.idx = .int
  · classical
    have hti : c t = .int := by rw [← hφ, hx, hi]
    obtain ⟨g, hg⟩ := exists_homeo hφ (fun j ↦ if j = t then x.pos else 0)
      fun j hj ↦ shift_support hti _ hj
    exact ⟨g, ext ((hg _).1.trans hx) (by simp [(hg _).2])⟩
  · obtain ⟨g, hg⟩ := exists_homeo hφ (fun _ ↦ 0) fun _ _ ↦ rfl
    refine ⟨g, ext ((hg _).1.trans hx) ?_⟩
    have := x.mem
    rw [(h' x.idx).resolve_left hi] at this
    rw [(hg _).2, show x.pos = 0 from this]
    simp

theorem not_finitelyManyOrbitsSpace (hc : Separated c) {i : I} (hi : c i = .up ∨ c i = .down) :
    ¬FinitelyManyOrbitsSpace (BlockSum c) := fun h ↦ by
  obtain ⟨T, hT, h⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.1 h
  have hi' : c i ≠ .int := by rcases hi with h | h <;> simp [h]
  have key (n : ℤ) (hn : (c i).Mem n) : n ∈ pos '' T := by
    obtain ⟨t, ht, g, hg⟩ := h (mk i n hn)
    obtain ⟨φ, s, hφ, hs, hg'⟩ := exists_form hc g
    refine ⟨t, ht, ?_⟩
    have h₁ := (hg' t).1
    have h₂ := (hg' t).2
    rw [hg] at h₁ h₂
    rw [hs _ (by rw [← hφ, ← h₁]; exact hi'), add_zero] at h₂
    exact h₂.symm
  rcases hi with hi | hi
  · exact infinite_of_injective_forall_mem (f := fun n : ℕ ↦ (n : ℤ)) Nat.cast_injective
      (fun n ↦ key n (by simp [hi, OrderBlock.Mem])) (hT.image pos)
  · exact infinite_of_injective_forall_mem (f := fun n : ℕ ↦ -(n : ℤ))
      (neg_injective.comp Nat.cast_injective) (fun n ↦ key _ (by simp [hi, OrderBlock.Mem]))
      (hT.image pos)

theorem homeomorphismFixedPointProperty (hc : Separated c) {i : I} (hi : c i ≠ .int)
    (h : ∀ φ, Preserves c φ → φ i = i) : HomeomorphismFixedPointProperty (BlockSum c) := by
  refine ⟨fun g ↦ ⟨mk i 0 (OrderBlock.mem_zero _), ?_⟩⟩
  obtain ⟨φ, s, hφ, hs, hg⟩ := exists_form hc g
  exact ext ((hg _).1.trans (h φ hφ)) ((hg _).2.trans (by simp [hs i hi]))

theorem not_homeomorphismFixedPointProperty {φ : I ≃o I} (hφ : Preserves c φ)
    (h : ∀ i, φ i ≠ i ∨ c i = .int) : ¬HomeomorphismFixedPointProperty (BlockSum c) := fun H ↦ by
  classical
  obtain ⟨g, hg⟩ := exists_homeo hφ (fun j ↦ if c j = .int then 1 else 0)
    fun j hj ↦ ite_eq_right hj
  obtain ⟨x, hx⟩ := H.out g
  have h₁ := (hg x).1
  have h₂ := (hg x).2
  rw [hx] at h₁ h₂
  rcases h x.idx with h | h
  · exact h h₁.symm
  · simp [h] at h₂

theorem homogeneousSpace (h : ∀ i j, ∃ φ, Preserves c φ ∧ φ i = j) (h' : ∀ i, c i = .int) :
    HomogeneousSpace (BlockSum c) := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨φ, hφ, hxy⟩ := h x.idx y.idx
  obtain ⟨g, hg⟩ := exists_homeo hφ (fun _ ↦ y.pos - x.pos) fun j hj ↦ (hj (h' j)).elim
  exact ⟨g, ext ((hg x).1.trans hxy) (by simp [(hg x).2])⟩

theorem not_homogeneousSpace (hc : Separated c) {i j : I} (h : ∀ φ, Preserves c φ → φ i ≠ j) :
    ¬HomogeneousSpace (BlockSum c) := fun H ↦ by
  obtain ⟨g, hg⟩ := H.out (mk i 0 (OrderBlock.mem_zero _)) (mk j 0 (OrderBlock.mem_zero _))
  obtain ⟨φ, s, hφ, -, hg'⟩ := exists_form hc g
  refine h φ hφ ?_
  have := (hg' (mk i 0 (OrderBlock.mem_zero _))).1
  rw [hg] at this
  exact this.symm

/-! ### The order -/

/-- An element preceding a copy of the negative integers and zero, together with that copy, is an
infinite compact set. -/
theorem not_anticompactSpace {i j : I} (hij : i < j) (hj : c j = .down) :
    ¬AnticompactSpace (BlockSum c) := fun h ↦ by
  let f (n : ℕ) : BlockSum c := mk j (-n) (by simp [hj, OrderBlock.Mem])
  have hc : IsCompact (insert (mk i 0 (OrderBlock.mem_zero _)) (range f)) := by
    refine ChainSpace.isCompact_of_isLeast isOpen_iff (m := mk i 0 (OrderBlock.mem_zero _))
      ⟨mem_insert _ _, ?_⟩
    rintro _ (rfl | ⟨n, rfl⟩)
    · exact le_rfl
    · exact le_iff.2 (.inl hij)
  refine (infinite_range_of_injective (f := f) fun m n h ↦ ?_).mono (subset_insert _ _)
    (h.finite_of_isCompact _ hc)
  have : -(m : ℤ) = -n := congrArg pos h
  omega

theorem noetherianSpace [WellFoundedLT I] (h : ∀ i, (c i).hasMin = true) :
    TopologicalSpace.NoetherianSpace (BlockSum c) := by
  have : StrictMono fun x : BlockSum c ↦ toLex (x.idx, x.pos.toNat) := fun x y hxy ↦ by
    refine Prod.Lex.lt_iff.2 ((lt_iff.1 hxy).imp id fun ⟨h₁, h₂⟩ ↦ ⟨h₁, ?_⟩)
    have := OrderBlock.zero_le (h _) x.mem
    exact (Int.toNat_lt_toNat (by omega)).2 h₂
  have := this.wellFoundedLT
  exact ChainSpace.noetherianSpace isOpen_iff

theorem not_noetherianSpace_of_index (h : ¬WellFoundedLT I) :
    ¬TopologicalSpace.NoetherianSpace (BlockSum c) := fun H ↦ by
  have := ChainSpace.wellFoundedLT isOpen_iff H
  refine h (StrictMono.wellFoundedLT (f := fun i ↦ mk (c := c) i 0 (OrderBlock.mem_zero _)) ?_)
  exact fun i j hij ↦ lt_iff.2 (.inl hij)

theorem not_noetherianSpace_of_block {i : I} (h : (c i).hasMin = false) :
    ¬TopologicalSpace.NoetherianSpace (BlockSum c) := fun H ↦ by
  have := ChainSpace.wellFoundedLT isOpen_iff H
  have hm (n : ℕ) : (c i).Mem (-n) := by
    revert h
    cases c i <;> simp [OrderBlock.Mem, OrderBlock.hasMin]
  exact not_strictAnti_of_wellFoundedLT (fun n : ℕ ↦ mk (c := c) i (-n) (hm n))
    fun m n hmn ↦ lt_iff.2 (.inr ⟨rfl, by simpa using hmn⟩)

theorem quasiSober [WellFoundedGT I] (h : ∀ i, (c i).hasMax = true) :
    QuasiSober (BlockSum c) := by
  have : StrictAnti fun x : BlockSum c ↦ toLex (OrderDual.toDual x.idx, (-x.pos).toNat) :=
    fun x y hxy ↦ by
      refine Prod.Lex.lt_iff.2 ((lt_iff.1 hxy).imp OrderDual.toDual_lt_toDual.2
        fun ⟨h₁, h₂⟩ ↦ ⟨congrArg OrderDual.toDual h₁.symm, ?_⟩)
      have := OrderBlock.le_zero (h _) y.mem
      exact (Int.toNat_lt_toNat (by omega)).2 (by simpa using h₂)
  have := this.wellFoundedGT
  exact ChainSpace.quasiSober_of_wellFoundedGT isOpen_iff

theorem not_quasiSober_of_index (h : ¬WellFoundedGT I) : ¬QuasiSober (BlockSum c) := fun H ↦ by
  have := ChainSpace.wellFoundedGT isOpen_iff H
  refine h (StrictMono.wellFoundedGT (f := fun i ↦ mk (c := c) i 0 (OrderBlock.mem_zero _)) ?_)
  exact fun i j hij ↦ lt_iff.2 (.inl hij)

theorem not_quasiSober_of_block {i : I} (h : (c i).hasMax = false) :
    ¬QuasiSober (BlockSum c) := fun H ↦ by
  have := ChainSpace.wellFoundedGT isOpen_iff H
  have hm (n : ℕ) : (c i).Mem n := by
    revert h
    cases c i <;> simp [OrderBlock.Mem, OrderBlock.hasMax]
  exact not_strictMono_of_wellFoundedGT (fun n : ℕ ↦ mk (c := c) i n (hm n))
    fun m n hmn ↦ lt_iff.2 (.inr ⟨rfl, by simpa using hmn⟩)

theorem compactSpace {i : I} (hi : IsBot i) (h : (c i).hasMin = true) :
    CompactSpace (BlockSum c) := by
  refine ChainSpace.compactSpace_of_isBot isOpen_iff
    (m := mk i 0 (OrderBlock.mem_zero _)) fun x ↦ ?_
  refine le_iff.2 ((hi x.idx).lt_or_eq.imp id fun h' ↦
    ⟨h', OrderBlock.zero_le (b := c x.idx) ?_ x.mem⟩)
  rw [← h']
  exact h

theorem not_compactSpace [Nonempty I] (h : ∀ i, IsBot i → (c i).hasMin = false) :
    ¬CompactSpace (BlockSum c) := fun _ ↦ by
  have : Nonempty (BlockSum c) := ⟨mk (Classical.arbitrary I) 0 (OrderBlock.mem_zero _)⟩
  obtain ⟨m, hm⟩ := ChainSpace.exists_isBot (X := BlockSum c) isOpen_iff
  have hb : IsBot m.idx := fun i ↦ idx_le (hm (mk i 0 (OrderBlock.mem_zero _)))
  have := hm (mk m.idx (m.pos - 1) (OrderBlock.mem_pred (h _ hb) m.mem))
  rcases le_iff.1 this with h | h
  · exact h.false
  · simp at h

theorem hasGenericPoint {i : I} (hi : IsTop i) (h : (c i).hasMax = true) :
    HasGenericPoint (BlockSum c) := by
  refine (ChainSpace.hasGenericPoint_iff isOpen_iff).2 ⟨mk i 0 (OrderBlock.mem_zero _), fun x ↦ ?_⟩
  refine le_iff.2 ((hi x.idx).lt_or_eq.imp id fun h' ↦
    ⟨h', OrderBlock.le_zero (b := c x.idx) ?_ x.mem⟩)
  rw [h']
  exact h

theorem not_hasGenericPoint (h : ∀ i, IsTop i → (c i).hasMax = false) :
    ¬HasGenericPoint (BlockSum c) := fun H ↦ by
  obtain ⟨m, hm⟩ := (ChainSpace.hasGenericPoint_iff isOpen_iff).1 H
  have hb : IsTop m.idx := fun i ↦ idx_le (hm (mk i 0 (OrderBlock.mem_zero _)))
  have := hm (mk m.idx (m.pos + 1) (OrderBlock.mem_succ (h _ hb) m.mem))
  rcases le_iff.1 this with h | h
  · exact h.false
  · simp at h

theorem scottTopologySpace (h : ∀ i, (c i).hasMin = true → IsMin i) :
    ScottTopologySpace (BlockSum c) := by
  refine (ChainSpace.scottTopologySpace_iff isOpen_iff).2 fun x hx ↦ ?_
  by_cases h' : (c x.idx).Mem (x.pos - 1)
  · have e : x.pos - 1 + 1 = x.pos := sub_add_cancel _ _
    refine ⟨mk x.idx (x.pos - 1) h', ?_⟩
    have := covBy_mk h' (by rw [e]; exact x.mem)
    have hx' : mk x.idx (x.pos - 1 + 1) (by rw [e]; exact x.mem) = x := ext rfl e
    rwa [hx'] at this
  · have hm : (c x.idx).hasMin = true := by
      by_contra hm
      exact h' (OrderBlock.mem_pred (by simpa using hm) x.mem)
    refine (hx fun y hy ↦ ?_).elim
    have hi : x.idx = y.idx := ((h _ hm).eq_of_le (idx_le hy)).symm
    refine le_iff.2 (.inr ⟨hi, ?_⟩)
    have h₀ := OrderBlock.zero_le hm x.mem
    have h₁ : 0 ≤ y.pos := OrderBlock.zero_le (b := c y.idx) (hi ▸ hm) y.mem
    by_contra! hlt
    exact h' (OrderBlock.mem_of_between (OrderBlock.mem_zero _) x.mem (by omega) (by omega))

theorem not_scottTopologySpace (hc : Separated c) {i : I} (hi : (c i).hasMin = true)
    (h : ¬IsMin i) : ¬ScottTopologySpace (BlockSum c) := fun H ↦ by
  obtain ⟨j, hj⟩ := not_isMin_iff.1 h
  obtain ⟨p, hp⟩ := (ChainSpace.scottTopologySpace_iff isOpen_iff).1 H
    (mk i 0 (OrderBlock.mem_zero _))
    (not_isMin_iff.2 ⟨mk j 0 (OrderBlock.mem_zero _), lt_iff.2 (.inl hj)⟩)
  obtain ⟨h₁, h₂⟩ := idx_eq_of_covBy hc hp
  have := OrderBlock.zero_le (b := c p.idx) (h₁ ▸ hi) p.mem
  simp only [pos_mk] at h₂
  omega

/-- The fixed-point property, from a condition on the initial segments of the index order. -/
theorem fixedPointProperty {i : I} (hi : IsBot i) (hm : (c i).hasMin = true)
    (h : ∀ J : Set I, IsLowerSet J → J.Nonempty →
      (∃ j, IsGreatest J j ∧ (c j).hasMax = true) ∨ ∃ j, IsLeast Jᶜ j ∧ (c j).hasMin = true) :
    FixedPointProperty (BlockSum c) := by
  have hbot : IsBot (mk (c := c) i 0 (OrderBlock.mem_zero _)) := fun x ↦ by
    refine le_iff.2 ((hi x.idx).lt_or_eq.imp id fun h' ↦
      ⟨h', OrderBlock.zero_le (b := c x.idx) ?_ x.mem⟩)
    rw [← h']
    exact hm
  refine ⟨fun f hf ↦ CountableChain.exists_fixed_point hbot (fun A hA ↦ ?_)
    ((ChainSpace.continuous_iff isOpen_iff).1 hf)⟩
  let J : Set I := {i | ∃ a ∈ A, i ≤ a.idx}
  have hJ : IsLowerSet J := fun a b hba ⟨x, hx, h⟩ ↦ ⟨x, hx, hba.trans h⟩
  obtain ⟨a₀, ha₀⟩ := hA
  -- If the least index outside `J` starts a block with a least element, use that element.
  have next {j : I} (hj : IsLeast Jᶜ j) (hj' : (c j).hasMin = true)
      (hu : ∀ u ∈ upperBounds A, u.idx ∉ J) : ∃ u, IsLUB A u := by
    refine ⟨mk j 0 (OrderBlock.mem_zero _), fun x hx ↦ le_iff.2 (.inl ?_), fun u hu' ↦ ?_⟩
    · by_contra! hlt
      exact hj.1 ⟨x, hx, hlt⟩
    · refine le_iff.2 ((hj.2 (hu u hu')).lt_or_eq.imp id fun h' ↦ ⟨h', ?_⟩)
      exact OrderBlock.zero_le (b := c u.idx) (h' ▸ hj') u.mem
  by_cases hg : ∃ j, IsGreatest J j ∧ ∃ u ∈ upperBounds A, u.idx = j
  · obtain ⟨j, hj, u, hu, huj⟩ := hg
    obtain ⟨a, ha, hja⟩ := hj.1
    have haj : a.idx = j := le_antisymm (hj.2 ⟨a, ha, le_rfl⟩) hja
    let P : Set ℤ := {n | ∃ a ∈ A, a.idx = j ∧ a.pos = n}
    have hP : BddAbove P := ⟨u.pos, by
      rintro _ ⟨b, hb, hbj, rfl⟩
      rcases le_iff.1 (hu hb) with h | h
      · exact (h.ne (hbj.trans huj.symm)).elim
      · exact h.2⟩
    obtain ⟨n, hn, hmax⟩ := Int.exists_greatest_of_bdd (P := (· ∈ P))
      (hP.imp fun b hb z hz ↦ hb hz) ⟨a.pos, a, ha, haj, rfl⟩
    obtain ⟨b, hb, hbj, rfl⟩ := hn
    refine ⟨b, fun x hx ↦ ?_, fun v hv ↦ hv hb⟩
    have : x.idx ≤ j := hj.2 ⟨x, hx, le_rfl⟩
    exact le_iff.2 ((this.trans_eq hbj.symm).lt_or_eq.imp id fun h ↦
      ⟨h, hmax _ ⟨x, hx, h.trans hbj, rfl⟩⟩)
  · push Not at hg
    have hu (u) (hu : u ∈ upperBounds A) : u.idx ∉ J := fun h' ↦ by
      refine hg u.idx ⟨h', fun k ⟨a, ha, hka⟩ ↦ hka.trans (idx_le (hu ha))⟩ u hu rfl
    rcases h J hJ ⟨a₀.idx, a₀, ha₀, le_rfl⟩ with ⟨j, hj, hj'⟩ | ⟨j, hj, hj'⟩
    · refine (hg j hj (mk j 0 (OrderBlock.mem_zero _)) (fun x hx ↦ ?_) rfl).elim
      exact le_iff.2 ((hj.2 ⟨x, hx, le_rfl⟩).lt_or_eq.imp id fun h ↦
        ⟨h, OrderBlock.le_zero (b := c x.idx) (by rw [show x.idx = j from h]; exact hj') x.mem⟩)
    · exact next hj hj' hu

/-- A gap in the sum refutes the fixed-point property. -/
theorem not_fixedPointProperty {J : Set I} (hJ : IsLowerSet J)
    (h : ∀ j, IsGreatest J j → (c j).hasMax = false)
    (h' : ∀ j, IsLeast Jᶜ j → (c j).hasMin = false) : ¬FixedPointProperty (BlockSum c) := by
  refine ChainSpace.not_fixedPointProperty_of_gap isOpen_iff (C := {x | x.idx ∈ J})
    (fun x y hyx hx ↦ hJ (idx_le hyx) hx) (fun x hx ↦ ?_) fun x hx ↦ ?_
  · by_cases hg : IsGreatest J x.idx
    · exact ⟨mk x.idx (x.pos + 1) (OrderBlock.mem_succ (h _ hg) x.mem), hx,
        lt_iff.2 (.inr ⟨rfl, by simp⟩)⟩
    · obtain ⟨j, hj, hxj⟩ : ∃ j ∈ J, x.idx < j := by
        by_contra! hn
        exact hg ⟨hx, hn⟩
      exact ⟨mk j 0 (OrderBlock.mem_zero _), hj, lt_iff.2 (.inl hxj)⟩
  · by_cases hg : IsLeast Jᶜ x.idx
    · exact ⟨mk x.idx (x.pos - 1) (OrderBlock.mem_pred (h' _ hg) x.mem), hx,
        lt_iff.2 (.inr ⟨rfl, by simp⟩)⟩
    · obtain ⟨j, hj, hxj⟩ : ∃ j ∈ Jᶜ, j < x.idx := by
        by_contra! hn
        exact hg ⟨hx, hn⟩
      exact ⟨mk j 0 (OrderBlock.mem_zero _), hj, lt_iff.2 (.inl hxj)⟩

end BlockSum

end TopologyByExample
