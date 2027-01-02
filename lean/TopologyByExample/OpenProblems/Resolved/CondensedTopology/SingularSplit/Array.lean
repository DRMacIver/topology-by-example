/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Factor
public import TopologyByExample.Forcing.Cardinals.FiniteMaps
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Finite support products in a transitive ground model

The individual posets may vary with the label. Only the conditions and
the order have to be uniformly definable. Compatibility is coordinatewise,
and each coordinate of the generic filter is generic for its own factor.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel

open Forcing Forcing.TransitiveModel

/-- A family of forcing posets indexed by labels in I. -/
structure Factors (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- Labels. -/
  I : ZFSet.{u}
  /-- Ground set containing every coordinate condition. -/
  B : ZFSet.{u}
  /-- The labels belong to the model. -/
  memI : I ∈ V
  /-- The common bound belongs to the model. -/
  memB : B ∈ V
  /-- Factor at a label. Values outside I are unused. -/
  part : ZFSet.{u} → ForcingPoset V
  /-- Conditions at each label belong to the bound. -/
  bounded : ∀ i ∈ I, (part i).P ⊆ B
  /-- The domains are uniformly definable. -/
  domain : Definable2 V fun i p ↦ i ∈ I ∧ p ∈ (part i).P
  /-- The factor orders are uniformly definable. -/
  order : Definable3 V fun i p q ↦ i ∈ I ∧ (part i).Le p q

namespace Factors

variable {V : Set ZFSet.{u}} [TransitiveModel V] (A : Factors V)
  {p q r i j x y : ZFSet.{u}}

/-- A condition is a partial function with finite domain and legal values. -/
def conditions : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∀ i ∈ dom p, i ∈ A.I ∧ apply p i ∈ (A.part i).P)
    (finPartialFunsIn V A.I A.B)

/-- All old coordinates are retained and strengthened. -/
def Stronger (p q : ZFSet.{u}) : Prop :=
  ∀ i ∈ dom q, i ∈ dom p ∧ i ∈ A.I ∧ (A.part i).Le (apply p i) (apply q i)

theorem conditions_mem : A.conditions ∈ V := by
  unfold conditions
  refine sep_mem_of_definable ?_ (finPartialFunsIn_mem A.memI A.memB)
  have h := A.memI
  zfdef [A.domain]

theorem def_stronger : Definable2 V A.Stronger := by
  unfold Stronger
  have h := A.memI
  zfdef [A.order]

/-- The product order. -/
def product : ForcingPoset V :=
  ForcingPoset.ofRelation (o := ∅) A.conditions_mem
    (ZFSet.mem_sep.2 ⟨empty_mem_finPartialFunsIn A.memI A.memB, by simp [dom_empty]⟩)
    A.def_stronger
    (fun _ hp i hi ↦ let ⟨h, hx⟩ := (ZFSet.mem_sep.1 hp).2 i hi
      ⟨hi, h, (A.part i).le_refl _ hx⟩)
    (fun _ _ _ _ _ _ h k i hi ↦
      let ⟨h₁, _, h₂⟩ := k i hi
      let ⟨h₃, h₄, h₅⟩ := h i h₁
      ⟨h₃, h₄, h₅.trans h₂⟩)
    (by simp [Stronger, dom_empty])

theorem le_iff :
    A.product.Le p q ↔ p ∈ A.product.P ∧ q ∈ A.product.P ∧ A.Stronger p q :=
  ForcingPoset.mem_relation

theorem mem_iff : p ∈ A.product.P ↔ p ∈ finPartialFunsIn V A.I A.B ∧
    ∀ i ∈ dom p, i ∈ A.I ∧ apply p i ∈ (A.part i).P := by
  change p ∈ A.conditions ↔ _
  exact ZFSet.mem_sep

theorem at_label (hp : p ∈ A.product.P) (hi : i ∈ dom p) :
    i ∈ A.I ∧ apply p i ∈ (A.part i).P := (A.mem_iff.1 hp).2 i hi

theorem isFunction (hp : p ∈ A.product.P) : IsFunction p :=
  ((mem_finPartialFunsIn A.memI A.memB).1 (A.mem_iff.1 hp).1).2.2.1

theorem finite (hp : p ∈ A.product.P) : Set.Finite {i | i ∈ dom p} :=
  ((mem_finPartialFunsIn A.memI A.memB).1 (A.mem_iff.1 hp).1).2.2.2.finite

/-- Assemble arbitrary choices at finitely many labels. -/
theorem assemble {S : Set ZFSet.{u}} (hs : S.Finite) (hi : ∀ i ∈ S, i ∈ A.I)
    (R : ZFSet.{u} → ZFSet.{u} → Prop)
    (hr : ∀ i ∈ S, ∃ x ∈ (A.part i).P, R i x) :
    ∃ p ∈ A.product.P, (∀ i, i ∈ dom p ↔ i ∈ S) ∧ ∀ i ∈ S, R i (apply p i) := by
  choose f hf hr using hr
  let graph (i : S) := ZFSet.pair i.val (f i.val i.property)
  have : Finite S := hs.to_subtype
  obtain ⟨p, hp, he⟩ := exists_mem_finSubsetsIn (prod_mem A.memI A.memB)
    (Set.finite_range graph) (by
      rintro _ ⟨i, rfl⟩
      exact ZFSet.pair_mem_prod.2
        ⟨hi _ i.property, A.bounded _ (hi _ i.property) (hf _ i.property)⟩)
  have heq (i x) : ZFSet.pair i x ∈ p ↔ ∃ h : i ∈ S, f i h = x := by
    rw [he]
    constructor
    · rintro ⟨⟨j, hj⟩, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 h
      exact ⟨hj, rfl⟩
    rintro ⟨h, rfl⟩
    exact ⟨⟨i, h⟩, rfl⟩
  have hfun : IsFunction p := by
    constructor
    · intro z hz
      obtain ⟨i, rfl⟩ := (he _).1 hz
      exact ⟨i.val, _, rfl⟩
    intro i x y hx hy
    obtain ⟨h, rfl⟩ := (heq _ _).1 hx
    obtain ⟨_, rfl⟩ := (heq _ _).1 hy
    rfl
  have hd (i) : i ∈ dom p ↔ i ∈ S := by
    rw [mem_dom]
    exact ⟨fun ⟨_, h⟩ ↦ ((heq _ _).1 h).choose,
      fun h ↦ ⟨_, (heq _ _).2 ⟨h, rfl⟩⟩⟩
  have happ (i) (h : i ∈ S) : apply p i = f i h :=
    apply_eq_of_mem hfun ((heq _ _).2 ⟨h, rfl⟩)
  refine ⟨p, A.mem_iff.2 ⟨(mem_finPartialFunsIn_iff A.memI A.memB).2 ⟨hp, hfun⟩,
    fun i h ↦ ?_⟩, hd, fun i h ↦ ?_⟩
  · have h' := (hd i).1 h
    exact ⟨hi i h', (happ i h').symm ▸ hf i h'⟩
  rw [happ i h]
  exact hr i h

/-- Common extensions exist if and only if the cross-coordinate tests pass. -/
theorem compat_iff (hp : p ∈ A.product.P) (hq : q ∈ A.product.P) :
    A.product.Compat p q ↔ ∀ i ∈ dom p, i ∈ dom q →
      (A.part i).Compat (apply p i) (apply q i) := by
  constructor
  · rintro ⟨r, hr, hrp, hrq⟩ i hpi hqi
    have h := (A.le_iff.1 hrp).2.2 i hpi
    exact ⟨_, (A.at_label hr h.1).2, h.2.2, ((A.le_iff.1 hrq).2.2 i hqi).2.2⟩
  intro h
  let S := {i | i ∈ dom p} ∪ {i | i ∈ dom q}
  have hi (i) (h : i ∈ S) : i ∈ A.I :=
    h.elim (fun h ↦ (A.at_label hp h).1) (fun h ↦ (A.at_label hq h).1)
  let R (i x : ZFSet.{u}) := (i ∈ dom p → (A.part i).Le x (apply p i)) ∧
    (i ∈ dom q → (A.part i).Le x (apply q i))
  obtain ⟨r, hr, hd, he⟩ := A.assemble ((A.finite hp).union (A.finite hq)) hi R (by
    intro i him
    by_cases hpi : i ∈ dom p
    · by_cases hqi : i ∈ dom q
      · obtain ⟨x, hx, hxp, hxq⟩ := h i hpi hqi
        exact ⟨x, hx, fun _ ↦ hxp, fun _ ↦ hxq⟩
      have ht := (A.at_label hp hpi).2
      exact ⟨_, ht, fun _ ↦ (A.part i).le_refl _ ht, fun h ↦ (hqi h).elim⟩
    have hqi := him.resolve_left hpi
    have ht := (A.at_label hq hqi).2
    exact ⟨_, ht, fun h ↦ (hpi h).elim, fun _ ↦ (A.part i).le_refl _ ht⟩)
  exact ⟨r, hr, A.le_iff.2 ⟨hr, hp, fun i h ↦ ⟨(hd i).2 (Or.inl h),
    hi i (Or.inl h), (he i (Or.inl h)).1 h⟩⟩, A.le_iff.2 ⟨hr, hq, fun i h ↦
      ⟨(hd i).2 (Or.inr h), hi i (Or.inr h), (he i (Or.inr h)).2 h⟩⟩⟩

end Factors

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel
