/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.GoodSets
public import TopologyByExample.Forcing.FarRelationRows.Promise
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Sequence.NaturalNumbers

/-!
# Families of relations of being far

We consider a set `E` of relations of being far between sets of natural numbers, any two of which
are contained in a third, with one list `k` of `ω₁` ultrafilters and one decreasing sequence `B` of
length `ω₁`. A second set `Z` of ultrafilters may be larger. The conditions on `Z` are as follows.

* No relation in `E` has a free sequence of length `ω₁`.
* If a countable family of nonempty countable sets of numbers of ultrafilters is directed
  downwards, then some ultrafilter in `Z` is a limit of the family: each of its members belongs to
  some ultrafilter with number in each set of the family.
* Each promise has a bound `β`: each ultrafilter in `Z` which contains the set with number `β` of
  the sequence is around uncountably many sets of the promise.
* Each ultrafilter in `Z` contains a set which is far from a set almost containing a member of the
  sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E Z k B : ZFSet.{u}}

/-- Each member of `z` belongs, for each set `Y` in the family `𝒩`, to an ultrafilter with number
in `Y`. -/
def IsLimitOf (k 𝒩 z : ZFSet.{u}) : Prop :=
  ∀ F ∈ z, ∀ Y ∈ 𝒩, ∃ ξ ∈ Y, In k ξ F

/-- A directed set `E` of relations of being far, with the ultrafilters given by `k`, a decreasing
sequence `B` and a set `Z` of ultrafilters. -/
structure JointSetting (V : Set ZFSet.{u}) [TransitiveModel V] (E Z k B : ZFSet.{u}) : Prop where
  /-- The set of relations belongs to the model. -/
  rels_mem : E ∈ V
  /-- There is a relation. -/
  rels_nonempty : ∃ R, R ∈ E
  /-- Each relation is as in the definition of `Setting`. -/
  setting : ∀ R ∈ E, Setting V R k B
  /-- Two relations are contained in a third. -/
  directed : ∀ R ∈ E, ∀ R' ∈ E, ∃ S ∈ E, R ⊆ S ∧ R' ⊆ S
  /-- The set of ultrafilters belongs to the model. -/
  ults_mem : Z ∈ V
  /-- There is an ultrafilter in the set. -/
  ults_nonempty : ∃ z, z ∈ Z
  /-- The ultrafilters consist of sets of natural numbers. -/
  ults_sub : ∀ z ∈ Z, z ⊆ realsIn V
  /-- The ultrafilters are closed under intersections. -/
  ults_inter : ∀ z ∈ Z, ∀ F ∈ z, ∀ F' ∈ z, F ∩ F' ∈ z
  /-- One of each set and its complement belongs to the ultrafilter. -/
  ults_ultra : ∀ z ∈ Z, ∀ F ∈ realsIn V, F ∈ z ∨ co F ∈ z

/-- The hypotheses on the relations and the ultrafilters which make the poset totally proper. -/
structure Tame (V : Set ZFSet.{u}) [TransitiveModel V] (E Z k B : ZFSet.{u}) : Prop
    extends JointSetting V E Z k B where
  /-- No relation has a free sequence. -/
  no_free : ∀ R ∈ E, NoFree V R
  /-- Directed countable families of countable sets have limits. -/
  exists_limit : ∀ 𝒩 ∈ V, IsCountableIn V 𝒩 → (∃ Y, Y ∈ 𝒩) → ∀ δ ∈ aleph1In V,
    (∀ Y ∈ 𝒩, Y ⊆ δ ∧ ∃ ξ, ξ ∈ Y) → (∀ Y ∈ 𝒩, ∀ Y' ∈ 𝒩, ∃ X ∈ 𝒩, X ⊆ Y ∧ X ⊆ Y') →
      ∃ z ∈ Z, IsLimitOf k 𝒩 z
  /-- Promises have bounds. -/
  exists_bound : ∀ R ∈ E, ∀ f ∈ V, IsPromise V R k B f → ∃ β ∈ aleph1In V, ∀ z ∈ Z,
    apply B β ∈ z → Often V (Around V R z) f
  /-- The ultrafilters are apart from the sequence. -/
  exists_apart : ∀ R ∈ E, ∀ z ∈ Z, ∃ W ∈ z, ∃ b ∈ realsIn V, Far R W b ∧
    ∃ γ ∈ aleph1In V, AlmostSubset (apply B γ) b

variable {α β γ ξ : ZFSet.{u}}

/-- A countable ordinal with a member has the member `0`. -/
theorem zero_mem_of_mem (hγ : γ ∈ aleph1In V) (hα : α ∈ γ) : ∅ ∈ γ := by
  have ho := isOrdinal_aleph1In.mem hγ
  rcases ZFSet.IsOrdinal.mem_trichotomous
    ((isOrdinal_aleph1In (M := V)).mem (omega_subset_aleph1In ZFSet.omega_zero)) ho with
    h | rfl | h
  exacts [h, (ZFSet.notMem_empty _ hα).elim, (ZFSet.notMem_empty _ h).elim]

namespace JointSetting

variable (S : JointSetting V E Z k B)

include S

/-! ### The parameters -/

theorem list_mem : k ∈ V :=
  let ⟨R, hR⟩ := S.rels_nonempty
  (S.setting R hR).filt_mem

theorem seq_mem : B ∈ V :=
  let ⟨R, hR⟩ := S.rels_nonempty
  (S.setting R hR).seq_mem

theorem seq_reals (hα : α ∈ aleph1In V) : apply B α ∈ realsIn V :=
  let ⟨R, hR⟩ := S.rels_nonempty
  (S.setting R hR).seq_reals hα

theorem seq_le (hβ : β ∈ aleph1In V) (h : α ⊆ β) (hα : α ∈ aleph1In V) :
    AlmostSubset (apply B β) (apply B α) :=
  let ⟨R, hR⟩ := S.rels_nonempty
  (S.setting R hR).seq_le hβ h hα

theorem up {W W' : ZFSet.{u}} (h : In k ξ W) (hW : W' ∈ realsIn V) (hs : AlmostSubset W W') :
    In k ξ W' :=
  let ⟨R, hR⟩ := S.rels_nonempty
  (S.setting R hR).up h hW hs

theorem inter {W W' : ZFSet.{u}} (h : In k ξ W) (h' : In k ξ W') : In k ξ (W ∩ W') :=
  let ⟨R, hR⟩ := S.rels_nonempty
  (S.setting R hR).inter h h'

end JointSetting

/-! ### Definability -/

variable {t₁ t₂ t₃ : (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- It is definable that an ultrafilter is inside a set, also in the relation. -/
theorem definable_inside (hk : k ∈ V) (h₁ : DefTerm V t₁) (h₂ : DefTerm V t₂)
    (h₃ : DefTerm V t₃) : DefinablePred V fun ρ ↦ Inside V (t₁ ρ) k (t₂ ρ) (t₃ ρ) := by
  unfold Inside In Far
  exact .bex' (.const realsIn_mem) (.and (.mem' (.pair h₂.shift (.var 0)) (.const hk))
    (.mem' (.pair (defTerm_co h₃.shift) (.var 0)) h₁.shift))

/-- It is definable to be a promise, also in the relation. -/
theorem definable_isPromise (hk : k ∈ V) (hB : B ∈ V) :
    Definable2 V fun R f ↦ IsPromise V R k B f := by
  have h1 := aleph1In_mem (M := V)
  have h2 := realsIn_mem (V := V)
  unfold IsPromise Often In
  refine .and (.ball' (.const h1) (.ball' (.const h2) (.imp ?_ (.bex' (.const h1) (.and ?_
    (definable_inside hk (.var 3) (.var 0) (.var 1))))))) ?_
  · exact .mem' (.pair (.var 1) (.var 0)) (.var 3)
  · exact .mem' (.pair (.var 0) (.apply (.const hB) (.var 2))) (.const hk)
  · zfdef

end TopologyByExample.Forcing.FarRelationRows.Joint
