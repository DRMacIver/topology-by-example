/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.ZFC.Ordinal
public import TopologyByExample.Forcing.Logic.Realize

/-!
# Transitive models of ZFC

A transitive model of ZFC is a transitive class of sets which satisfies the axioms
(`TransitiveModel`); a countable transitive model is a `CTM`. The file proves closure under pairs,
unions and separation, defines the power set in the model, and derives functional replacement from
collection. The class of all sets is a transitive model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

theorem realize_ball_of_transitive {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {k : ℕ} {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hk : ρ k ∈ M) :
    Realize M (ball k φ) ρ ↔ ∀ x ∈ ρ k, Realize M φ (envCons x ρ) := by
  rw [realize_ball]
  exact ⟨fun h x hx => h x (hM hk hx) hx, fun h x _ hx => h x hx⟩

/-- A transitive subclass `M ⊆ ZFSet.{u}` satisfying all axioms of first-order ZFC.
Extensionality and Foundation are inherited automatically from `ZFSet.{u}`. -/
class TransitiveModel (M : Set ZFSet.{u}) : Prop where
  /-- Transitivity: `x ∈ M` and `y ∈ x` imply `y ∈ M`. -/
  trans : IsTransitiveClass M
  /-- Nonemptiness (ensures `∅ ∈ M`). -/
  nonempty : M.Nonempty
  /-- Pairing: for `x, y ∈ M`, the unordered pair `{x, y}` lies in `M`. -/
  upair_mem : ∀ ⦃x y : ZFSet.{u}⦄, x ∈ M → y ∈ M → ({x, y} : ZFSet.{u}) ∈ M
  /-- Union: for `x ∈ M`, `⋃₀ x` lies in `M`. -/
  sUnion_mem : ∀ ⦃x : ZFSet.{u}⦄, x ∈ M → ZFSet.sUnion x ∈ M
  /-- Infinity: the von Neumann ordinal `ω` lies in `M`. -/
  omega_mem : ZFSet.omega ∈ M
  /-- Powerset: for `x ∈ M`, the set `{y ∈ M | y ⊆ x}` lies in `M`. -/
  powerset : ∀ ⦃x : ZFSet.{u}⦄, x ∈ M → ∃ p ∈ M, ∀ y : ZFSet.{u}, y ∈ p ↔ y ∈ M ∧ y ⊆ x
  /-- Separation schema for all first-order formulas with parameters in `M`. -/
  separation : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ M) → ∀ a ∈ M,
    ∃ b ∈ M, ∀ x : ZFSet.{u}, x ∈ b ↔ x ∈ a ∧ Realize M φ (envCons x ρ)
  /-- Collection schema for all first-order formulas with parameters in `M`. -/
  collection : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ M) → ∀ a ∈ M,
    (∀ x ∈ a, ∃ y ∈ M, Realize M φ (envCons x (envCons y ρ))) →
    ∃ b ∈ M, ∀ x ∈ a, ∃ y ∈ b, Realize M φ (envCons x (envCons y ρ))
  /-- Choice: every set `a ∈ M` is the surjective image inside `M` of some ordinal `α ∈ M`. -/
  choice : ∀ ⦃a : ZFSet.{u}⦄, a ∈ M →
    ∃ α ∈ M, ZFSet.IsOrdinal α ∧ ∃ f ∈ M, ZFSet.IsFunc α a f ∧
      ∀ y ∈ a, ∃ ξ ∈ α, ZFSet.pair ξ y ∈ f

namespace TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Every transitive model of ZFC contains `∅`. -/
theorem empty_mem (M : Set ZFSet.{u}) [TransitiveModel M] : (∅ : ZFSet.{u}) ∈ M :=
  TransitiveModel.trans (M := M) (TransitiveModel.omega_mem (M := M)) ZFSet.omega_zero

/-- Singletons of elements of `M` belong to `M`. -/
theorem singleton_mem {x : ZFSet.{u}} (hx : x ∈ M) : ({x} : ZFSet.{u}) ∈ M := by
  simpa using TransitiveModel.upair_mem hx hx

/-- Kuratowski ordered pairs of elements of `M` belong to `M`. -/
theorem pair_mem {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) : ZFSet.pair x y ∈ M :=
  TransitiveModel.upair_mem (singleton_mem hx) (TransitiveModel.upair_mem hx hy)

/-- Binary unions of elements of `M` belong to `M`. -/
theorem union_mem {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) : x ∪ y ∈ M :=
  TransitiveModel.sUnion_mem (TransitiveModel.upair_mem hx hy)

/-- Insertion of an element of `M` into an element of `M` stays in `M`. -/
theorem insert_mem {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) : insert x y ∈ M := by
  rw [ZFSet.insert_eq]
  exact union_mem (singleton_mem hx) hy

open scoped Classical in
/-- Relative powerset of `x ∈ M` inside `M`: the unique `p ∈ M` whose members are all
subsets of `x` belonging to `M`. -/
def powersetIn (M : Set ZFSet.{u}) [TransitiveModel M] (x : ZFSet.{u}) : ZFSet.{u} :=
  if hx : x ∈ M then Classical.choose (TransitiveModel.powerset hx) else ∅

theorem powersetIn_mem {x : ZFSet.{u}} (hx : x ∈ M) : powersetIn M x ∈ M := by
  simp only [powersetIn, hx, ↓reduceDIte]
  exact (Classical.choose_spec (TransitiveModel.powerset hx)).1

theorem mem_powersetIn {x y : ZFSet.{u}} (hx : x ∈ M) :
    y ∈ powersetIn M x ↔ y ∈ M ∧ y ⊆ x := by
  simp only [powersetIn, hx, ↓reduceDIte]
  exact (Classical.choose_spec (TransitiveModel.powerset hx)).2 y

/-- The separation of `a ∈ M` by a formula `φ` with parameters `ρ` in `M`, as a set in `M`. -/
theorem sep_mem {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M) {a : ZFSet.{u}}
    (ha : a ∈ M) : ZFSet.sep (fun x => Realize M φ (envCons x ρ)) a ∈ M := by
  obtain ⟨b, hbM, hb⟩ := TransitiveModel.separation φ ρ hρ a ha
  have heq : ZFSet.sep (fun x => Realize M φ (envCons x ρ)) a = b := by
    ext x
    rw [ZFSet.mem_sep, hb]
  exact heq ▸ hbM

/-- Functional Replacement derived from Collection and Separation. -/
theorem replacement {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M) {a : ZFSet.{u}}
    (ha : a ∈ M)
    (hfun : ∀ x ∈ a, ∃! y, y ∈ M ∧ Realize M φ (envCons x (envCons y ρ))) :
    ∃ b ∈ M, ∀ y : ZFSet.{u},
      y ∈ b ↔ y ∈ M ∧ ∃ x ∈ a, Realize M φ (envCons x (envCons y ρ)) := by
  have hex : ∀ x ∈ a, ∃ y ∈ M, Realize M φ (envCons x (envCons y ρ)) := fun x hx =>
    let ⟨y, hy, _⟩ := hfun x hx
    ⟨y, hy⟩
  obtain ⟨c, hcM, hc⟩ := TransitiveModel.collection φ ρ hρ a ha hex
  let ψ : ZFFormula :=
    bex 1 (φ.reindex (fun | 0 => 0 | 1 => 1 | n + 2 => n + 3))
  have hρ' : ∀ i, envCons a ρ i ∈ M := fun i => by
    cases i with
    | zero => exact ha
    | succ i => exact hρ i
  obtain ⟨b, hbM, hb⟩ := TransitiveModel.separation ψ (envCons a ρ) hρ' c hcM
  refine ⟨b, hbM, fun y => ?_⟩
  rw [hb]
  have hψ : Realize M ψ (envCons y (envCons a ρ)) ↔
      ∃ x ∈ a, Realize M φ (envCons x (envCons y ρ)) := by
    rw [realize_bex_of_transitive TransitiveModel.trans (by simp [ha])]
    refine exists_congr fun x => and_congr_right fun _ => ?_
    rw [realize_reindex]
    refine realize_congr fun i _ => ?_
    rcases i with _ | _ | i <;> rfl
  rw [hψ]
  refine ⟨fun ⟨hyc, h⟩ => ⟨TransitiveModel.trans hcM hyc, h⟩,
    fun ⟨hyM, x, hx, hxy⟩ => ⟨?_, x, hx, hxy⟩⟩
  obtain ⟨y', hy'c, hxy'⟩ := hc x hx
  have hy'M : y' ∈ M := TransitiveModel.trans hcM hy'c
  obtain ⟨z, _, hzuniq⟩ := hfun x hx
  have hyz : y = z := hzuniq y ⟨hyM, hxy⟩
  have hy'z : y' = z := hzuniq y' ⟨hy'M, hxy'⟩
  exact hyz.symm ▸ hy'z ▸ hy'c

end TransitiveModel

/-- An inclusion `M ⊆ N` between two transitive models of ZFC. -/
class TransitiveSubmodel (M N : Set ZFSet.{u}) [TransitiveModel M] [TransitiveModel N] : Prop where
  /-- Every set in `M` belongs to `N`. -/
  subset : M ⊆ N

/-- A bundled countable transitive model of ZFC. -/
structure CTM : Type (u + 1) where
  /-- The underlying transitive class of sets. -/
  carrier : Set ZFSet.{u}
  /-- Proof that `carrier` is a transitive model of ZFC. -/
  [model : TransitiveModel carrier]
  /-- Countability of the model. -/
  countable : carrier.Countable

attribute [instance] CTM.model

/-- Countable transitive models are determined by their carriers. -/
theorem CTM.eq_of_carrier_eq {M N : CTM.{u}} (h : M.carrier = N.carrier) : M = N := by
  cases M
  cases N
  congr

/-- The ambient universe `Set.univ : Set ZFSet.{u}` is itself a transitive model of ZFC. -/
instance instTransitiveModelUniv : TransitiveModel (Set.univ : Set ZFSet.{u}) where
  trans _ _ _ _ := trivial
  nonempty := ⟨∅, trivial⟩
  upair_mem _ _ _ _ := trivial
  sUnion_mem _ _ := trivial
  omega_mem := trivial
  powerset x _ := ⟨x.powerset, trivial, fun y => by simp⟩
  separation φ ρ _ a _ := ⟨ZFSet.sep (fun x => Realize Set.univ φ (envCons x ρ)) a, trivial,
    fun x => by simp⟩
  collection φ ρ _ a _ hex := by
    let f : a → ZFSet.{u} := fun x => Classical.choose (hex x.val x.property)
    refine ⟨ZFSet.range f, trivial, fun x hx => ?_⟩
    refine ⟨f ⟨x, hx⟩, ZFSet.mem_range_self (⟨x, hx⟩ : a), ?_⟩
    exact (Classical.choose_spec (hex x hx)).2
  choice a _ := by
    let α := Shrink.{u} a
    let r : α → α → Prop := WellOrderingRel
    let o : Ordinal.{u} := Ordinal.type r
    refine ⟨o.toZFSet, trivial, ZFSet.isOrdinal_toZFSet o, ?_⟩
    let toElem : Set.Iio o ≃ a := (Ordinal.enum r).toEquiv.trans (equivShrink a).symm
    open Classical in
    let g : ZFSet.{u} → ZFSet.{u} := fun ξ =>
      if h : ξ ∈ o.toZFSet then
        (toElem ⟨ξ.rank, (Ordinal.toZFSet_mem_toZFSet_iff).mp (by
          rwa [((ZFSet.isOrdinal_toZFSet o).mem h).toZFSet_rank_eq])⟩).val
      else ∅
    have : ZFSet.Definable₁ g := Classical.allZFSetDefinable _
    refine ⟨ZFSet.map g o.toZFSet, trivial, ?_, ?_⟩
    · rw [ZFSet.map_isFunc]
      intro z hz
      simp only [g, hz, ↓reduceDIte]
      exact (toElem _).property
    · intro y hy
      let idx : Set.Iio o := toElem.symm ⟨y, hy⟩
      have hidx_mem : idx.val.toZFSet ∈ o.toZFSet :=
        Ordinal.toZFSet_mem_toZFSet_iff.mpr idx.property
      refine ⟨idx.val.toZFSet, hidx_mem, ?_⟩
      rw [ZFSet.mem_map]
      refine ⟨idx.val.toZFSet, hidx_mem, ?_⟩
      simp only [ZFSet.pair_inj, true_and, g, hidx_mem, ↓reduceDIte]
      have hidx : (⟨idx.val.toZFSet.rank, (Ordinal.toZFSet_mem_toZFSet_iff).mp (by
          rwa [((ZFSet.isOrdinal_toZFSet o).mem hidx_mem).toZFSet_rank_eq])⟩ : Set.Iio o) =
          idx := by
        ext
        simp
      rw [hidx]
      simp [idx]

/-- Every transitive model is a transitive submodel of `Set.univ : Set ZFSet.{u}`. -/
instance instTransitiveSubmodelUniv (M : Set ZFSet.{u}) [TransitiveModel M] :
    TransitiveSubmodel M Set.univ where
  subset := Set.subset_univ M

end TopologyByExample.Forcing
