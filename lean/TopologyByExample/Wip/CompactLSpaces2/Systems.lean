/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Data.Set.Finite.Lattice
public import TopologyByExample.Forcing.CompactLSpaces.SouslinThin

/-!
# Systems of nodes

A node is a pair `(E, a)` of finite subsets of a tree with `a ⊆ E`, where `a` is an antichain. It
describes the sets whose intersection with `E` is `a`. A system consists of finite levels of nodes,
which form a tree with one root. Each node has many successors: for each set of `n` elements of the
tree there is a successor which contains no new element below one of them, where `n` tends to
infinity with the level. The systems are the conditions of a forcing which adds an uncountable
antichain to the tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

variable {T R p q r E E' E'' F a a' a'' b x y : ZFSet.{u}} {i j k l m n : ℕ}

/-- The pair `(E, a)` is a node of level `j` of `p`. -/
def Nd (p : ZFSet.{u}) (j : ℕ) (E a : ZFSet.{u}) : Prop :=
  ZFSet.pair (zfNat j) (ZFSet.pair E a) ∈ p

/-- The node `(E', a')` is above the node `(E, a)`. -/
def Above (E a E' a' : ZFSet.{u}) : Prop := E ⊆ E' ∧ ∀ x ∈ E, x ∈ a' ↔ x ∈ a

theorem Above.refl : Above E a E a := ⟨fun _ h ↦ h, fun _ _ ↦ Iff.rfl⟩

theorem Above.trans (h : Above E a E' a') (h' : Above E' a' E'' a'') : Above E a E'' a'' :=
  ⟨fun _ hx ↦ h'.1 (h.1 hx), fun x hx ↦ (h'.2 x (h.1 hx)).trans (h.2 x hx)⟩

/-- No element of `a` outside `E` is below an element of `Y`. -/
def Off (R a E : ZFSet.{u}) (Y : Set ZFSet.{u}) : Prop :=
  ∀ x ∈ a, x ∉ E → ∀ y ∈ Y, ZFSet.pair x y ∉ R

/-- The element `x` belongs to the first coordinate of a node of `p`. -/
def InDom (p x : ZFSet.{u}) : Prop := ∃ j E a, Nd p j E a ∧ x ∈ E

/-- For each set of at most `n` elements of `T` the node `(E, a)` of level `j` has a successor
without new elements below one of them. -/
def Norm (T R p : ZFSet.{u}) (n j : ℕ) (E a : ZFSet.{u}) : Prop :=
  ∀ Y : Set ZFSet.{u}, (∀ y ∈ Y, y ∈ T) → Y.encard ≤ n →
    ∃ E' a', Nd p (j + 1) E' a' ∧ Above E a E' a' ∧ Off R a' E Y

theorem Norm.mono (h : Norm T R p n j E a) (hm : m ≤ n) : Norm T R p m j E a :=
  fun Y hY hc ↦ h Y hY (hc.trans (by exact_mod_cast hm))

/-- Systems of nodes. -/
structure IsSys (T R p : ZFSet.{u}) : Prop where
  shape : ∀ z ∈ p, ∃ j E a, z = ZFSet.pair (zfNat j) (ZFSet.pair E a)
  sub : ∀ {j E a}, Nd p j E a → E ⊆ T
  fin : ∀ {j E a}, Nd p j E a → {x | x ∈ E}.Finite
  mem : ∀ {j E a}, Nd p j E a → a ⊆ E
  anti : ∀ {j E a}, Nd p j E a → ∀ x ∈ a, ∀ y ∈ a, ZFSet.pair x y ∈ R → x = y
  root : ∃ E a, Nd p 0 E a ∧ ∀ E' a', Nd p 0 E' a' → E' = E ∧ a' = a
  level : ∀ j, {z | ∃ E a, z = ZFSet.pair E a ∧ Nd p j E a}.Finite
  pred : ∀ {j E' a'}, Nd p (j + 1) E' a' → ∃ E a, Nd p j E a ∧ Above E a E' a'
  sep : ∀ {j E a E' a'}, Nd p j E a → Nd p j E' a' → (∀ x ∈ E, x ∈ E' → (x ∈ a ↔ x ∈ a')) →
    E = E' ∧ a = a'
  norm : ∀ n, ∃ i, ∀ j ≥ i, ∀ {E a}, Nd p j E a → Norm T R p n j E a
  succ : ∀ {j E a}, Nd p j E a → Norm T R p 0 j E a
  full : ∀ {x}, InDom p x → ∃ i, ∀ {E a}, Nd p i E a → x ∈ E
  down : ∀ {x y}, InDom p x → y ∈ T → ZFSet.pair y x ∈ R → InDom p y

/-- All norms from the level `i` on are at least `n`. -/
def NormFrom (T R p : ZFSet.{u}) (n i : ℕ) : Prop :=
  ∀ j ≥ i, ∀ E a, Nd p j E a → Norm T R p n j E a

theorem NormFrom.mono (h : NormFrom T R p n i) (hm : m ≤ n) (hi : i ≤ k) : NormFrom T R p m k :=
  fun j hj E a hn ↦ (h j (hi.trans hj) E a hn).mono hm

/-- The node `(F, b)` is the trace of `(E, a)` on the elements which occur in `p`. -/
def Trace (p E a F b : ZFSet.{u}) : Prop :=
  F ⊆ E ∧ (∀ x ∈ E, InDom p x → x ∈ F) ∧ ∀ x, InDom p x → (x ∈ a ↔ x ∈ b)

/-- The system `q` is stronger than `p`: all elements of `p` occur in `q`, and the traces of the
nodes of `q` are nodes of `p`. -/
def Below (q p : ZFSet.{u}) : Prop :=
  (∀ x, InDom p x → InDom q x) ∧ ∀ j E a, Nd q j E a → ∃ i F b, Nd p i F b ∧ Trace p E a F b

theorem Nd.inDom (h : Nd p j E a) (hx : x ∈ E) : InDom p x := ⟨j, E, a, h, hx⟩

theorem Trace.self : Trace p E a E a :=
  ⟨fun _ h ↦ h, fun _ hx _ ↦ hx, fun _ _ ↦ Iff.rfl⟩

theorem Below.refl : Below p p := ⟨fun _ h ↦ h, fun j E a h ↦ ⟨j, E, a, h, .self⟩⟩

theorem Trace.trans {G c : ZFSet.{u}} (hs : ∀ x, InDom q x → InDom p x) (h : Trace p E a F b)
    (h' : Trace q F b G c) : Trace q E a G c :=
  ⟨fun _ hx ↦ h.1 (h'.1 hx), fun x hx hq ↦ h'.2.1 x (h.2.1 x hx (hs x hq)) hq,
    fun x hq ↦ (h.2.2 x (hs x hq)).trans (h'.2.2 x hq)⟩

theorem Below.trans (h : Below r q) (h' : Below q p) : Below r p := by
  refine ⟨fun x hx ↦ h.1 x (h'.1 x hx), fun j E a hn ↦ ?_⟩
  obtain ⟨i, F, b, hF, ht⟩ := h.2 j E a hn
  obtain ⟨l, G, c, hG, ht'⟩ := h'.2 i F b hF
  exact ⟨l, G, c, hG, ht.trans h'.1 ht'⟩

/-- The trace is determined by the node. -/
theorem Trace.above {E₁ a₁ F₁ b₁ : ZFSet.{u}} (h : Trace p E a F b) (h₁ : Trace p E₁ a₁ F₁ b₁)
    (hF : Nd p i F b) (he : Above E a E₁ a₁) : Above F b F₁ b₁ :=
  ⟨fun x hx ↦ h₁.2.1 x (he.1 (h.1 hx)) (hF.inDom hx), fun x hx ↦
    (h₁.2.2 x (hF.inDom hx)).symm.trans ((he.2 x (h.1 hx)).trans (h.2.2 x (hF.inDom hx)))⟩

namespace IsSys

variable (hp : IsSys T R p)

include hp

/-- Compatible nodes of the same level are equal. -/
theorem eq_of_above (h : Nd p j E a) (h' : Nd p j E' a') (h₁ : Above E a E'' a'')
    (h₂ : Above E' a' E'' a'') : E = E' ∧ a = a' :=
  hp.sep h h' fun x hx hx' ↦ (h₁.2 x hx).symm.trans (h₂.2 x hx')

/-- Each node has predecessors on all lower levels. -/
theorem exists_pred (hij : i ≤ j) (h : Nd p j E' a') : ∃ E a, Nd p i E a ∧ Above E a E' a' := by
  induction j, hij using Nat.le_induction generalizing E' a' with
  | base => exact ⟨E', a', h, .refl⟩
  | succ j _ ih =>
    obtain ⟨E₁, a₁, h₁, ha⟩ := hp.pred h
    obtain ⟨E, a, h, ha'⟩ := ih h₁
    exact ⟨E, a, h, ha'.trans ha⟩

/-- Two nodes below the same node are comparable. -/
theorem above_of_above (hij : i ≤ j) (h : Nd p i E a) (h' : Nd p j E' a')
    (h₁ : Above E a E'' a'') (h₂ : Above E' a' E'' a'') : Above E a E' a' := by
  obtain ⟨E₀, a₀, h₀, ha⟩ := hp.exists_pred hij h'
  obtain ⟨rfl, rfl⟩ := hp.eq_of_above h h₀ h₁ (ha.trans h₂)
  exact ha

/-- Successors on later levels without new elements below given ones. -/
theorem exists_off (hn : NormFrom T R p n i) (hi : i ≤ j) (hjk : j ≤ k) (h : Nd p j E a)
    {Y : Set ZFSet.{u}} (hY : ∀ y ∈ Y, y ∈ T) (hc : Y.encard ≤ n) :
    ∃ E' a', Nd p k E' a' ∧ Above E a E' a' ∧ Off R a' E Y := by
  induction k, hjk using Nat.le_induction with
  | base => exact ⟨E, a, h, .refl, fun x hx hxE ↦ (hxE (hp.mem h hx)).elim⟩
  | succ k hk ih =>
    obtain ⟨E₁, a₁, h₁, ha, ho⟩ := ih
    obtain ⟨E₂, a₂, h₂, ha', ho'⟩ := hn k (hi.trans hk) _ _ h₁ Y hY hc
    refine ⟨E₂, a₂, h₂, ha.trans ha', fun x hx hxE ↦ ?_⟩
    by_cases hx₁ : x ∈ E₁
    exacts [ho x ((ha'.2 x hx₁).mp hx) hxE, ho' x hx hx₁]

/-- Each node has nodes above it on all later levels. -/
theorem exists_above (hjk : j ≤ k) (h : Nd p j E a) : ∃ E' a', Nd p k E' a' ∧ Above E a E' a' := by
  obtain ⟨E', a', h, ha, -⟩ := hp.exists_off (Y := ∅) (n := 0) (i := 0)
    (fun j _ E a h ↦ hp.succ h) (Nat.zero_le j) hjk h (fun _ h ↦ h.elim) (by simp)
  exact ⟨E', a', h, ha⟩

/-- All levels have nodes. -/
theorem exists_nd (j : ℕ) : ∃ E a, Nd p j E a := by
  obtain ⟨E, a, h, -⟩ := hp.root
  obtain ⟨E', a', h, -⟩ := hp.exists_above (Nat.zero_le j) h
  exact ⟨E', a', h⟩

/-- All nodes of a late level contain a given element. -/
theorem exists_full (hx : InDom p x) : ∃ i, ∀ j ≥ i, ∀ E a, Nd p j E a → x ∈ E := by
  obtain ⟨i, hi⟩ := hp.full hx
  refine ⟨i, fun j hj E a h ↦ ?_⟩
  obtain ⟨E₀, a₀, h₀, ha⟩ := hp.exists_pred hj h
  exact ha.1 (hi h₀)

/-- All nodes of a late level contain given finitely many elements. -/
theorem exists_full_finite {A : Set ZFSet.{u}} (hA : A.Finite) (h : ∀ x ∈ A, InDom p x) :
    ∃ i, ∀ j ≥ i, ∀ E a, Nd p j E a → ∀ x ∈ A, x ∈ E := by
  induction A, hA using Set.Finite.induction_on with
  | empty => exact ⟨0, fun _ _ _ _ _ _ h ↦ h.elim⟩
  | @insert y A _ _ ih =>
    obtain ⟨i, hi⟩ := ih fun x hx ↦ h x (.inr hx)
    obtain ⟨i', hi'⟩ := hp.exists_full (h y (.inl rfl))
    refine ⟨max i i', fun j hj E a hn x hx ↦ ?_⟩
    rcases hx with rfl | hx
    · exact hi' j ((le_max_right _ _).trans hj) E a hn
    · exact hi j ((le_max_left _ _).trans hj) E a hn x hx

/-- A node of a level which contains all nodes of a later level belongs to the later level. -/
theorem nd_of_full (hij : i ≤ j) (h : Nd p i E a) (hf : ∀ E' a', Nd p j E' a' → E' ⊆ E) :
    Nd p j E a := by
  obtain ⟨E', a', h', ha⟩ := hp.exists_above hij h
  obtain rfl : E = E' := ZFSet.ext fun x ↦ ⟨fun hx ↦ ha.1 hx, fun hx ↦ hf _ _ h' hx⟩
  obtain rfl : a = a' := ZFSet.ext fun x ↦ ⟨fun hx ↦ (ha.2 x (hp.mem h hx)).mpr hx,
    fun hx ↦ (ha.2 x (hp.mem h' hx)).mp hx⟩
  exact h'

/-- **Late traces.** The traces of the nodes on late levels of a stronger system belong to late
levels. -/
theorem exists_trace (hq : IsSys T R q) (hb : Below q p) (i : ℕ) : ∃ k, ∀ j ≥ k, ∀ E a,
    Nd q j E a → ∃ l ≥ i, ∃ F b, Nd p l F b ∧ Trace p E a F b := by
  have hfin : {x | ∃ E a, Nd p i E a ∧ x ∈ E}.Finite := by
    refine (Set.Finite.biUnion (hp.level i)
      (t := fun z ↦ {x | ∃ E a, z = ZFSet.pair E a ∧ Nd p i E a ∧ x ∈ E}) ?_).subset
        fun x ⟨E, a, h, hx⟩ ↦ Set.mem_biUnion (show ZFSet.pair E a ∈ _ from ⟨E, a, rfl, h⟩)
          ⟨E, a, rfl, h, hx⟩
    rintro _ ⟨E, a, rfl, h⟩
    refine (hp.fin h).subset fun x ⟨E', a', he, _, hx⟩ ↦ ?_
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hx
  obtain ⟨k, hk⟩ := hq.exists_full_finite hfin fun x ⟨E, a, h, hx⟩ ↦ hb.1 x (h.inDom hx)
  refine ⟨k, fun j hj E a h ↦ ?_⟩
  obtain ⟨l, F, b, hF, ht⟩ := hb.2 j E a h
  rcases le_total i l with hil | hli
  · exact ⟨l, hil, F, b, hF, ht⟩
  · exact ⟨i, le_rfl, F, b, hp.nd_of_full hli hF fun E' a' h' x hx ↦
      ht.2.1 x (hk j hj E a h x ⟨E', a', h', hx⟩) (h'.inDom hx), ht⟩

/-- The traces of the nodes above a node are above its trace, on later levels. -/
theorem trace_above (hb : Below q p) (hF : Nd p i F b) (ht : Trace p E a F b)
    (h' : Nd q j E' a') (ha : Above E a E' a') :
    ∃ l ≥ i, ∃ F' b', Nd p l F' b' ∧ Trace p E' a' F' b' ∧ Above F b F' b' := by
  obtain ⟨l, F', b', hF', ht'⟩ := hb.2 j E' a' h'
  have ha' := ht.above ht' hF ha
  rcases le_total i l with hil | hli
  · exact ⟨l, hil, F', b', hF', ht', ha'⟩
  · obtain ⟨F₂, b₂, h₂, ha₂⟩ := hp.exists_above hli hF'
    obtain ⟨rfl, rfl⟩ := hp.eq_of_above hF h₂ (ha'.trans ha₂) .refl
    have hF₀ : F = F' := ZFSet.ext fun x ↦ ⟨fun hx ↦ ha'.1 hx, fun hx ↦ ha₂.1 hx⟩
    subst hF₀
    have hb₀ : b = b' := ZFSet.ext fun x ↦ ⟨fun hx ↦ (ha'.2 x (hp.mem hF hx)).mpr hx,
      fun hx ↦ (ha'.2 x (hp.mem hF' hx)).mp hx⟩
    subst hb₀
    exact ⟨i, le_rfl, F, b, hF, ht', ha'⟩

/-- The norms are at least `n` from some level on. -/
theorem exists_normFrom (n i : ℕ) : ∃ k ≥ i, NormFrom T R p n k := by
  obtain ⟨k, hk⟩ := hp.norm n
  exact ⟨max i k, le_max_left _ _, fun j hj E a h ↦ hk j ((le_max_right _ _).trans hj) h⟩

end IsSys

end TopologyByExample.Forcing.CompactLSpaces
