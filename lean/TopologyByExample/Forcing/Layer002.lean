/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.ZFC.Ordinal
public import TopologyByExample.Forcing.Layer001

/-!
# Semantics of first-order set theory and transitive models of ZFC

This file defines Tarski satisfaction `Realize M φ ρ` of `ZFFormula` in a subclass
`M : Set ZFSet.{u}`, together with the core model abstractions:

* `TransitiveModel M`: a transitive subclass of `ZFSet.{u}` satisfying all ZFC axioms.
* `TransitiveSubmodel M N`: an inclusion `M ⊆ N` between two transitive models.
* `CTM`: a bundled countable transitive model of ZFC.

Representing transitive models as subclasses of `ZFSet.{u}` means every element of `M`, `M[G]`,
and `ZFSet.{u}` has the same Lean type `ZFSet.{u}`, avoiding coercion maps between models while
inheriting extensionality and foundation automatically.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- Prepend a value `x` to a variable assignment `ρ : ℕ → ZFSet.{u}` at de Bruijn index `0`,
shifting existing indices up by `1`. -/
def envCons (x : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => x
  | n + 1 => ρ n

@[simp]
theorem envCons_zero (x : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : envCons x ρ 0 = x := rfl

@[simp]
theorem envCons_succ (x : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (n : ℕ) :
    envCons x ρ (n + 1) = ρ n := rfl

theorem envCons_comp_liftMap (x : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (f : ℕ → ℕ) :
    envCons x ρ ∘ liftMap f = envCons x (ρ ∘ f) := by
  funext n
  cases n <;> rfl

/-- Convert a list of sets into a total assignment, padding unused indices with `∅`. -/
def envOfList (l : List ZFSet.{u}) : ℕ → ZFSet.{u} :=
  fun i => l.getD i ∅

@[simp]
theorem envOfList_cons (x : ZFSet.{u}) (l : List ZFSet.{u}) :
    envOfList (x :: l) = envCons x (envOfList l) := by
  funext n
  cases n <;> rfl

/-- Tarski satisfaction of a `ZFFormula` in a class `M : Set ZFSet.{u}` under assignment `ρ`. -/
def Realize (M : Set ZFSet.{u}) : ZFFormula → (ℕ → ZFSet.{u}) → Prop
  | .mem i j, ρ => ρ i ∈ ρ j
  | .eq i j, ρ => ρ i = ρ j
  | .not φ, ρ => ¬ Realize M φ ρ
  | .and φ ψ, ρ => Realize M φ ρ ∧ Realize M ψ ρ
  | .ex φ, ρ => ∃ x ∈ M, Realize M φ (envCons x ρ)

/-- Satisfaction of a sentence (or formula with empty assignment) in `M`. -/
def Satisfies (M : Set ZFSet.{u}) (φ : ZFFormula) : Prop :=
  Realize M φ (fun _ => ∅)

@[simp]
theorem realize_mem (M : Set ZFSet.{u}) (i j : ℕ) (ρ : ℕ → ZFSet.{u}) :
    Realize M (.mem i j) ρ ↔ ρ i ∈ ρ j := Iff.rfl

@[simp]
theorem realize_eq (M : Set ZFSet.{u}) (i j : ℕ) (ρ : ℕ → ZFSet.{u}) :
    Realize M (.eq i j) ρ ↔ ρ i = ρ j := Iff.rfl

@[simp]
theorem realize_not (M : Set ZFSet.{u}) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (.not φ) ρ ↔ ¬ Realize M φ ρ := Iff.rfl

@[simp]
theorem realize_and (M : Set ZFSet.{u}) (φ ψ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (.and φ ψ) ρ ↔ Realize M φ ρ ∧ Realize M ψ ρ := Iff.rfl

@[simp]
theorem realize_ex (M : Set ZFSet.{u}) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (.ex φ) ρ ↔ ∃ x ∈ M, Realize M φ (envCons x ρ) := Iff.rfl

theorem realize_top (M : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) :
    Realize M top ρ := rfl

theorem realize_bot (M : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) :
    ¬ Realize M bot ρ := fun h => h rfl

@[simp]
theorem realize_or (M : Set ZFSet.{u}) (φ ψ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (φ.or ψ) ρ ↔ Realize M φ ρ ∨ Realize M ψ ρ := by
  simp only [ZFFormula.or, realize_not, realize_and]
  tauto

@[simp]
theorem realize_imp (M : Set ZFSet.{u}) (φ ψ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (φ.imp ψ) ρ ↔ (Realize M φ ρ → Realize M ψ ρ) := by
  simp only [ZFFormula.imp, realize_not, realize_and]
  tauto

@[simp]
theorem realize_iff (M : Set ZFSet.{u}) (φ ψ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (φ.iff ψ) ρ ↔ (Realize M φ ρ ↔ Realize M ψ ρ) := by
  simp only [ZFFormula.iff, realize_and, realize_imp]
  tauto

@[simp]
theorem realize_all (M : Set ZFSet.{u}) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M φ.all ρ ↔ ∀ x ∈ M, Realize M φ (envCons x ρ) := by
  simp only [ZFFormula.all, realize_not, realize_ex, not_exists, not_and, not_not]

theorem realize_bex (M : Set ZFSet.{u}) (k : ℕ) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (bex k φ) ρ ↔ ∃ x ∈ M, x ∈ ρ k ∧ Realize M φ (envCons x ρ) := by
  simp [bex]

theorem realize_ball (M : Set ZFSet.{u}) (k : ℕ) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (ball k φ) ρ ↔ ∀ x ∈ M, x ∈ ρ k → Realize M φ (envCons x ρ) := by
  simp [ball, bex]

/-- Reindexing a formula corresponds to precomposing the assignment. -/
@[simp]
theorem realize_reindex (M : Set ZFSet.{u}) (f : ℕ → ℕ) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (φ.reindex f) ρ ↔ Realize M φ (ρ ∘ f) := by
  induction φ generalizing f ρ with
  | mem i j => rfl
  | eq i j => rfl
  | not φ ih => simp [reindex, ih]
  | and φ ψ ih₁ ih₂ => simp [reindex, ih₁, ih₂]
  | ex φ ih =>
    simp only [reindex, realize_ex]
    refine exists_congr fun x => and_congr_right fun _ => ?_
    rw [ih, envCons_comp_liftMap]

/-- Satisfaction depends only on the assignment at free variables strictly below `φ.freeBound`. -/
theorem realize_congr {M : Set ZFSet.{u}} {φ : ZFFormula} {ρ₁ ρ₂ : ℕ → ZFSet.{u}}
    (h : ∀ i < φ.freeBound, ρ₁ i = ρ₂ i) :
    Realize M φ ρ₁ ↔ Realize M φ ρ₂ := by
  induction φ generalizing ρ₁ ρ₂ with
  | mem i j =>
    have hi := h i (lt_of_lt_of_le (Nat.lt_succ_self i) (le_max_left _ _))
    have hj := h j (lt_of_lt_of_le (Nat.lt_succ_self j) (le_max_right _ _))
    simp [hi, hj]
  | eq i j =>
    have hi := h i (lt_of_lt_of_le (Nat.lt_succ_self i) (le_max_left _ _))
    have hj := h j (lt_of_lt_of_le (Nat.lt_succ_self j) (le_max_right _ _))
    simp [hi, hj]
  | not φ ih =>
    exact not_congr (ih h)
  | and φ ψ ih₁ ih₂ =>
    refine and_congr ?_ ?_
    · exact ih₁ fun i hi => h i (lt_of_lt_of_le hi (le_max_left _ _))
    · exact ih₂ fun i hi => h i (lt_of_lt_of_le hi (le_max_right _ _))
  | ex φ ih =>
    refine exists_congr fun x => and_congr_right fun _ => ih fun i hi => ?_
    cases i with
    | zero => rfl
    | succ i =>
      exact h i (Nat.lt_sub_of_add_lt hi)

/-- A sentence has the same truth value under every assignment. -/
theorem realize_of_isSentence {M : Set ZFSet.{u}} {φ : ZFFormula} (hφ : φ.IsSentence)
    (ρ : ℕ → ZFSet.{u}) : Realize M φ ρ ↔ Satisfies M φ :=
  realize_congr fun _ hi => (Nat.not_lt_zero _ (hφ ▸ hi)).elim

/-- A class `M : Set ZFSet.{u}` is transitive if every element of an element of `M` lies in `M`. -/
def IsTransitiveClass (M : Set ZFSet.{u}) : Prop :=
  ∀ ⦃x y : ZFSet.{u}⦄, x ∈ M → y ∈ x → y ∈ M

theorem realize_bex_of_transitive {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {k : ℕ} {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hk : ρ k ∈ M) :
    Realize M (bex k φ) ρ ↔ ∃ x ∈ ρ k, Realize M φ (envCons x ρ) := by
  rw [realize_bex]
  exact ⟨fun ⟨x, _, hx, hφ⟩ => ⟨x, hx, hφ⟩, fun ⟨x, hx, hφ⟩ => ⟨x, hM hk hx, hx, hφ⟩⟩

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
