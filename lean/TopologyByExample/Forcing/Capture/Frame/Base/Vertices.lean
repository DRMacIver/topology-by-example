/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Decisions

/-!
# Vertices of configurations

Configurations are finite sets built over a set of distinguished reals. Regard
the reals as atoms. The support consists of the atoms used to build a configuration.
An outer parameter and a countable set of vertices may be fixed, leaving finitely
many other vertices in each configuration. These are the variables of the induction
for simultaneous choices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}

variable {X D C a b t z w : ZFSet.{u}}

/-- A countable supply of constants from the set of vertices. -/
structure Constants (V : Set ZFSet.{u}) (X B D : ZFSet.{u}) : Prop where
  /-- Constants are vertices. -/
  sub : D ⊆ X
  /-- The constants form one test. -/
  test : D ∈ B
  /-- They form a countable set in the model. -/
  count : IsCountableIn V D

/-- The operations needed for extending decisions by one fresh vertex. -/
structure Frame (V : Set ZFSet.{u}) (S X B : ZFSet.{u}) where
  /-- First-order closure of the tests. -/
  alg : Algebra S B
  /-- The natural numbers form a test. -/
  naturals : ZFSet.omega ∈ B
  /-- The vertices form a test. -/
  vertices : X ∈ B
  /-- Exactly the configurations other than the vertices are finite. -/
  small : ∀ ⦃a⦄, a ∈ S → (Small S a ↔ a ∉ X)
  /-- The atoms used in a configuration. -/
  supp : ZFSet.{u} → Set ZFSet.{u}
  /-- The support is finite. -/
  finite : ∀ ⦃a⦄, a ∈ S → (supp a).Finite
  /-- Only vertices occur in supports. -/
  atom : ∀ ⦃a⦄, a ∈ S → ∀ ⦃x⦄, x ∈ supp a → x ∈ X
  /-- A vertex has itself as support. -/
  singleton : ∀ ⦃x⦄, x ∈ X → supp x = {x}
  /-- The support of a finite set is the union of its constituents' supports. -/
  members : ∀ ⦃u⦄, Small S u → ∀ x, x ∈ supp u ↔ ∃ y ∈ u, x ∈ supp y
  /-- Pairing collects supports. -/
  pair : ∀ ⦃a b⦄, a ∈ S → b ∈ S → supp (ZFSet.pair a b) = supp a ∪ supp b
  /-- Support membership is a test. -/
  occurs : Binary S B fun x z ↦ x ∈ supp z
  /-- Transposing two vertices. -/
  swap : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}
  /-- Transposition preserves the domain. -/
  moved : ∀ ⦃y d z⦄, y ∈ S → d ∈ S → z ∈ S → swap y d z ∈ S
  /-- Transposition acts pointwise on finite sets. -/
  image : ∀ ⦃y d z⦄, y ∈ X → d ∈ X → Small S z →
    {w | w ∈ swap y d z} = swap y d '' {w | w ∈ z}
  /-- Transposition does not change unrelated configurations. -/
  fixed : ∀ ⦃y d z⦄, y ∈ X → d ∈ X → z ∈ S → y ∉ supp z → d ∉ supp z → swap y d z = z
  /-- Replacing a vertex by a fresh one removes it from the support. -/
  replace : ∀ ⦃y d z⦄, y ∈ X → d ∈ X → z ∈ S → d ∉ supp z →
    supp (swap y d z) ⊆ insert d (supp z \ {y})
  /-- The graph of transposition is a test. -/
  graph : Ternary S B fun y d z ↦ (unpack z).2 = swap y d (unpack z).1
  /-- A linear ordering, used to distinguish one vertex of a finite set. -/
  le : ZFSet.{u} → ZFSet.{u} → Prop
  /-- Comparisons are tests. -/
  comp : Binary S B le
  /-- There is at most one greatest element. -/
  antisymm : ∀ ⦃x y⦄, x ∈ X → y ∈ X → le x y → le y x → x = y
  /-- Every nonempty finite set of vertices has a greatest element. -/
  greatest : ∀ F : Set ZFSet.{u}, F.Finite → F.Nonempty → (∀ x ∈ F, x ∈ X) →
    ∃ y ∈ F, ∀ x ∈ F, le x y
  /-- Tuples with no new vertices can be enumerated uniformly. -/
  list : ∀ D, Constants V X B D → ∃ E, Listing S B E ∧
    ∀ a ∈ S, ∀ u ∈ S, (∀ x ∈ supp u, x ∈ D ∨ x ∈ supp a) →
      ∃ i ∈ ZFSet.omega, E a i u
  /-- Countably many vertices suffice as witnesses in any section of a given test. -/
  sections : ∀ D, Constants V X B D → ∀ R, Binary S B R →
    ∃ E, Constants V X B E ∧ D ⊆ E ∧
      ∀ u ∈ S, ∀ y ∈ X, y ∉ supp u → R u y → ∃ d ∈ E, d ∉ supp u ∧ R u d

  /-- Transposing the distinguished vertex acts on both entries of a pair. -/
  swap_pair : ∀ ⦃y d a b⦄, y ∈ X → d ∈ X → a ∈ S → b ∈ S →
    swap y d (ZFSet.pair a b) = ZFSet.pair (swap y d a) (swap y d b)
  /-- A fresh constant can replace any vertex outside the enlarged supply. -/
  substitute : ∀ D, Constants V X B D → ∀ R, Unary S B R →
    ∃ E, Constants V X B E ∧ D ⊆ E ∧
      ∀ u ∈ S, ∀ y ∈ X, y ∉ E → R u → ∃ d ∈ E, d ∉ supp u ∧ R (swap y d u)

namespace Frame

variable {V : Set ZFSet.{u}} (F : Frame V S X B)

include F in
/-- Vertices are configurations. -/
theorem vertex (hx : x ∈ X) : x ∈ S := F.alg.sub F.vertices hx

/-- A finite set of configurations stays finite on exchanging two vertices. -/
theorem swapped_small (hy : y ∈ X) (hd : z ∈ X) (ht : Small S t) : Small S (F.swap y z t) :=
  ⟨by rw [F.image hy hd ht]; exact ht.1.image _, F.alg.trans
    (F.moved (F.vertex hy) (F.vertex hd) (ht.mem F.alg.toDomain))⟩

/-- Take a finite union of supports. -/
theorem supp_union (ha : Small S a) (hb : Small S b) :
    F.supp (a ∪ b) = F.supp a ∪ F.supp b := by
  ext x
  simp only [F.members (ha.union hb), Set.mem_union, F.members ha, F.members hb, ZFSet.mem_union]
  grind

/-- The support of the empty set is empty. -/
theorem supp_empty : F.supp ∅ = ∅ := by
  ext x
  simp [F.members Small.empty]

/-- Vertices other than constants and ingredients of the outer parameter. -/
def free (D a x : ZFSet.{u}) : Prop := x ∈ X ∧ x ∉ D ∧ x ∉ F.supp a

/-- The vertices of `u` which are still free. -/
def vars (D a u : ZFSet.{u}) : Set ZFSet.{u} :=
  {x | x ∈ F.supp u ∧ F.free D a x}

/-- The free vertices form a finite set. -/
theorem vars_finite (ht : t ∈ S) : (F.vars D a t).Finite :=
  (F.finite ht).subset fun _ h ↦ h.1

/-- The number of free vertices is at most `m`. -/
def Level (D : ZFSet.{u}) (m : ℕ) (a t : ZFSet.{u}) : Prop :=
  (F.vars D a t).ncard ≤ m

/-- Fixing more constants cannot increase the number of free vertices. -/
theorem level_mono {m : ℕ} (h : D ⊆ C) (ht : t ∈ S) (hl : F.Level D m a t) : F.Level C m a t :=
  (Set.ncard_le_ncard (s := F.vars C a t) (t := F.vars D a t)
    (fun _ hx ↦ ⟨hx.1, hx.2.1, fun he ↦ hx.2.2.1 (h he), hx.2.2.2⟩)
    (F.vars_finite ht)).trans hl

/-- A configuration at the first level needs only vertices from the parameters and constants. -/
theorem level_zero (ht : t ∈ S) :
    F.Level D 0 a t ↔ ∀ x ∈ F.supp t, x ∈ D ∨ x ∈ F.supp a := by
  rw [Level, Nat.le_zero, Set.ncard_eq_zero (F.vars_finite ht), Set.eq_empty_iff_forall_notMem]
  exact ⟨fun h x hx ↦ or_iff_not_imp_left.mpr fun hd ↦ Classical.byContradiction fun ha ↦
    h x ⟨hx, F.atom ht hx, hd, ha⟩, fun h x hx ↦ (h x hx.1).elim hx.2.2.1 hx.2.2.2⟩

/-- Moving a free vertex to the parameter reduces the number of free vertices by one. -/
theorem vars_pair (ha : a ∈ S) (hy : y ∈ X) :
    F.vars D (ZFSet.pair a y) t = F.vars D a t \ {y} := by
  ext x
  simp only [vars, free, Set.mem_ofPred_eq, F.pair ha (F.vertex hy), F.singleton hy,
    Set.mem_union, Set.mem_singleton_iff, Set.mem_sdiff]
  tauto

/-- The induction step for the number of variables. -/
theorem level_succ {m : ℕ} (ha : a ∈ S) :
    F.Level D (m+1) a t ↔ F.Level D m a t ∨
      ∃ y ∈ X, y ∈ F.vars D a t ∧ F.Level D m (ZFSet.pair a y) t := by
  constructor
  · intro h
    by_cases hm : F.Level D m a t
    · exact .inl hm
    have hn : (F.vars D a t).Nonempty := by
      by_contra! he
      exact hm (by simp [Level, he])
    obtain ⟨y, hy⟩ := hn
    refine .inr ⟨y, hy.2.1, hy, ?_⟩
    rw [Level, F.vars_pair ha hy.2.1, Set.ncard_sdiff_singleton_of_mem hy]
    exact Nat.sub_le_iff_le_add.mpr h
  · rintro (h | ⟨y, hy, hv, hl⟩)
    · exact le_trans h m.le_succ
    rw [Level, F.vars_pair ha hy, Set.ncard_sdiff_singleton_of_mem hv] at hl
    exact Nat.sub_le_iff_le_add.mp hl

end Frame

end Trace

end TopologyByExample.Forcing.Capture
