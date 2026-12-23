/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Formula
public import TopologyByExample.Forcing.RandomGuess.System
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.CohenSymmetry.Syntax

/-!
# Almost disjoint coding along the rows of a tower

Let `A` be a relation between the ordinals in `I` and the natural numbers. A condition is a finite
set of statements about a set `U` of natural numbers: `k ∈ U`, or `k ∉ U`, or a promise that no new
elements of the row `i` of `A` are put into `U`, where `i` belongs to a given set `Y`. The generic
set `U` is almost disjoint from the rows with index in `Y`. If the rows are almost disjoint, then it
meets the other rows in infinite sets.

The conditions are finite subsets of a set of the ground model, and the order is given by a formula
in which `Y` is described by a name and a filter. So these posets can be the iterands of an
iteration with a bookkeeping function.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TowerGuess

open TransitiveModel BoundedQSet CreatureQSet RandomGuess

variable {I A Y c g p q r k i x y : ZFSet.{u}}

/-- The statements about the generic set: `(0, k)` puts `k` into the set, `(2, k)` keeps `k` out of
it, and `(1, i)` is the promise for the row `i`. -/
def items (I : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod {zfNat 0, zfNat 2} ZFSet.omega ∪ ZFSet.prod {zfNat 1} I

/-- The set of statements belongs to the model. -/
theorem items_mem {N : Set ZFSet.{u}} [TransitiveModel N] (hI : I ∈ N) : items I ∈ N :=
  union_mem (prod_mem (insert_mem (nat_mem _) (singleton_mem (nat_mem _))) omega_mem)
    (prod_mem (singleton_mem (nat_mem _)) hI)

/-- The condition `p` forbids to put `k` into the generic set. -/
def Blocked (I A p k : ZFSet.{u}) : Prop :=
  ZFSet.pair (zfNat 2) k ∈ p ∨ ∃ i ∈ I, ZFSet.pair (zfNat 1) i ∈ p ∧ ZFSet.pair i k ∈ A

/-- A finite set of statements with promises for members of `Y` only. -/
structure IsCond (N : Set ZFSet.{u}) (I Y p : ZFSet.{u}) : Prop where
  mem : p ∈ N
  sub : p ⊆ items I
  finite : IsFiniteIn N p
  promise : ∀ i ∈ I, ZFSet.pair (zfNat 1) i ∈ p → i ∈ Y

/-- The condition `p` contains the statements in `q`, and does not put forbidden elements into the
generic set. -/
structure Ext (I A p q : ZFSet.{u}) : Prop where
  sub : q ⊆ p
  keep : ∀ k ∈ ZFSet.omega, ZFSet.pair (zfNat 0) k ∈ p →
    ZFSet.pair (zfNat 0) k ∈ q ∨ ¬ Blocked I A q k

theorem Blocked.mono (h : Blocked I A q k) (hs : q ⊆ p) : Blocked I A p k :=
  h.imp (fun h ↦ hs h) fun ⟨i, hi, h1, h2⟩ ↦ ⟨i, hi, hs h1, h2⟩

theorem Ext.refl (p : ZFSet.{u}) : Ext I A p p := ⟨fun _ h ↦ h, fun _ _ h ↦ .inl h⟩

theorem Ext.trans (h : Ext I A p q) (h' : Ext I A q r) : Ext I A p r :=
  ⟨fun _ hx ↦ h.sub (h'.sub hx), fun k hk hp ↦ (h.keep k hk hp).elim (h'.keep k hk)
    fun hb ↦ .inr fun hb' ↦ hb (hb'.mono h'.sub)⟩

/-! ### The poset -/

section Poset

variable {N : Set ZFSet.{u}} [TransitiveModel N]

theorem isCond_empty : IsCond N I Y ∅ where
  mem := empty_mem N
  sub := ZFSet.empty_subset _
  finite := isFiniteIn_empty
  promise _ _ h := (ZFSet.notMem_empty _ h).elim

theorem ext_empty : Ext I A p ∅ where
  sub := ZFSet.empty_subset _
  keep _ _ _ := .inr fun h ↦ h.elim (ZFSet.notMem_empty _)
    fun ⟨_, _, h, _⟩ ↦ ZFSet.notMem_empty _ h

/-- Being a condition is definable. -/
theorem definable_isCond (hI : I ∈ N) (hY : Y ∈ N) :
    Definable1 N fun p ↦ IsFiniteIn N p ∧ ∀ i ∈ I, ZFSet.pair (zfNat 1) i ∈ p → i ∈ Y := by
  have h : Definable1 N (IsFiniteIn N) := definable1_isFiniteIn
  have h1 : zfNat.{u} 1 ∈ N := nat_mem _
  zfdef [h]

/-- The order is definable. -/
theorem definable_ext (hI : I ∈ N) (hA : A ∈ N) : Definable2 N (Ext I A) := by
  have h0 : zfNat.{u} 0 ∈ N := nat_mem _
  have h1 : zfNat.{u} 1 ∈ N := nat_mem _
  have h2 : zfNat.{u} 2 ∈ N := nat_mem _
  have : Definable2 N fun p q ↦ (∀ x ∈ q, x ∈ p) ∧ ∀ k ∈ ZFSet.omega, ZFSet.pair (zfNat 0) k ∈ p →
      ZFSet.pair (zfNat 0) k ∈ q ∨ ¬ (ZFSet.pair (zfNat 2) k ∈ q ∨
        ∃ i ∈ I, ZFSet.pair (zfNat 1) i ∈ q ∧ ZFSet.pair i k ∈ A) := by zfdef
  exact this.of_iff fun _ _ ↦ ⟨fun h ↦ ⟨fun x hx ↦ h.1 x hx, h.2⟩,
    fun h ↦ ⟨fun _ hx ↦ h.sub hx, h.keep⟩⟩

variable (hI : I ∈ N) (hA : A ∈ N) (hY : Y ∈ N)

/-- **Almost disjoint coding of the set `Y`** along the rows of `A`. -/
def codePoset : ForcingPoset N where
  P := ZFSet.sep (fun p ↦ IsFiniteIn N p ∧ ∀ i ∈ I, ZFSet.pair (zfNat 1) i ∈ p → i ∈ Y)
    (powersetIn N (items I))
  le := ZFSet.pairSep (Ext I A)
    (ZFSet.sep (fun p ↦ IsFiniteIn N p ∧ ∀ i ∈ I, ZFSet.pair (zfNat 1) i ∈ p → i ∈ Y)
      (powersetIn N (items I)))
    (ZFSet.sep (fun p ↦ IsFiniteIn N p ∧ ∀ i ∈ I, ZFSet.pair (zfNat 1) i ∈ p → i ∈ Y)
      (powersetIn N (items I)))
  one := ∅
  P_mem := sep_mem_of_definable (definable_isCond hI hY) (powersetIn_mem (items_mem hI))
  le_mem := by
    have h := sep_mem_of_definable (definable_isCond hI hY) (powersetIn_mem (items_mem hI))
    exact pairSep_mem (definable_ext hI hA) h h
  one_mem := empty_mem N
  one_mem_P := ZFSet.mem_sep.mpr ⟨(mem_powersetIn (items_mem hI)).mpr
    ⟨empty_mem N, ZFSet.empty_subset _⟩, isFiniteIn_empty, fun _ _ h ↦
      (ZFSet.notMem_empty _ h).elim⟩
  le_subset _ hz := by
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  le_refl _ hx := pair_mem_pairSep.mpr ⟨hx, hx, .refl _⟩
  le_trans _ _ _ h h' := by
    obtain ⟨hx, -, h⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, hz, h'⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hx, hz, h.trans h'⟩
  le_one _ hx := pair_mem_pairSep.mpr ⟨hx, ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn (items_mem hI)).mpr ⟨empty_mem N, ZFSet.empty_subset _⟩, isFiniteIn_empty,
      fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, ext_empty⟩

variable {hI hA hY}

/-- The conditions of the coding poset. -/
theorem mem_codePoset : p ∈ (codePoset hI hA hY).P ↔ IsCond N I Y p := by
  change p ∈ ZFSet.sep (fun p ↦ IsFiniteIn N p ∧ ∀ i ∈ I, ZFSet.pair (zfNat 1) i ∈ p → i ∈ Y)
    (powersetIn N (items I)) ↔ _
  rw [ZFSet.mem_sep, mem_powersetIn (items_mem hI)]
  exact ⟨fun ⟨⟨h1, h2⟩, h3, h4⟩ ↦ ⟨h1, h2, h3, h4⟩, fun h ↦ ⟨⟨h.mem, h.sub⟩, h.finite, h.promise⟩⟩

/-- The order of the coding poset. -/
theorem codePoset_le : (codePoset hI hA hY).Le p q ↔
    IsCond N I Y p ∧ IsCond N I Y q ∧ Ext I A p q :=
  pair_mem_pairSep.trans
    (and_congr (mem_codePoset (hI := hI) (hA := hA) (hY := hY))
      (and_congr (mem_codePoset (hI := hI) (hA := hA) (hY := hY)) Iff.rfl))

end Poset

/-! ### The description by a formula -/

/-- The indices described by `c` and `g`. -/
def target (I c g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun ξ ↦ ∃ p ∈ g, ZFSet.pair p ξ ∈ c) I

theorem target_mem {N : Set ZFSet.{u}} [TransitiveModel N] (hI : I ∈ N) (hc : c ∈ N) (hg : g ∈ N) :
    target I c g ∈ N :=
  sep_mem_of_definable (by zfdef) hI

/-- The formula which says that `p` is a condition. -/
def CondOn (T : Set ZFSet.{u}) (X w I one c g p : ZFSet.{u}) : Prop :=
  p ⊆ X ∧ (∃ n ∈ w, HasBijectionIn T n p) ∧ ∀ i ∈ I, ZFSet.pair one i ∈ p →
    ∃ s ∈ g, ZFSet.pair s i ∈ c

/-- The formula for the order. -/
def CodeOn (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  CondOn T (ρ 2) (ρ 4) (ρ 6) (ρ 11) (ρ 9) (ρ 10) (ρ 0) ∧
    CondOn T (ρ 2) (ρ 4) (ρ 6) (ρ 11) (ρ 9) (ρ 10) (ρ 1) ∧ ρ 1 ⊆ ρ 0 ∧
    ∀ k ∈ ρ 4, ZFSet.pair (ρ 8) k ∈ ρ 0 → ZFSet.pair (ρ 8) k ∈ ρ 1 ∨ ¬ (ZFSet.pair (ρ 12) k ∈ ρ 1 ∨
      ∃ i ∈ ρ 6, ZFSet.pair (ρ 11) i ∈ ρ 1 ∧ ZFSet.pair i k ∈ ρ 7)

open CanjarIteration in
/-- The order is given by a formula. -/
theorem pure_codeOn : PureFormula CodeOn.{u} := by
  unfold CodeOn CondOn
  repeat' first
    | with_reducible exact CohenSymmetry.finite_def _ _
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.or ?_ ?_
    | with_reducible refine PureFormula.not ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula

/-- The parameters of the formula. -/
def par (I A : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 2 => items I
  | 4 => ZFSet.omega
  | 6 => I
  | 7 => A
  | 8 => zfNat 0
  | 11 => zfNat 1
  | 12 => zfNat 2
  | _ => ∅

theorem par_mem {N : Set ZFSet.{u}} [TransitiveModel N] (hI : I ∈ N) (hA : A ∈ N) (i : ℕ) :
    par I A i ∈ N := by
  unfold par
  split
  exacts [items_mem hI, omega_mem, hI, hA, nat_mem _, nat_mem _, nat_mem _, empty_mem N]

theorem condOn_iff {N : Set ZFSet.{u}} [TransitiveModel N] (hp : p ∈ N) :
    CondOn N (items I) ZFSet.omega I (zfNat 1) c g p ↔ IsCond N I (target I c g) p := by
  unfold CondOn
  rw [CohenSymmetry.finite_iff]
  exact ⟨fun ⟨h1, h2, h3⟩ ↦ ⟨hp, h1, h2, fun i hi h ↦ ZFSet.mem_sep.mpr ⟨hi, h3 i hi h⟩⟩,
    fun h ↦ ⟨h.sub, h.finite, fun i hi h' ↦ (ZFSet.mem_sep.mp (h.promise i hi h')).2⟩⟩

/-- The coding posets, as posets given by a formula with parameters of the ground model. -/
def codeData {M : Set ZFSet.{u}} [TransitiveModel M] (hI : I ∈ M) (hA : A ∈ M) : Described M where
  form := CodeOn
  par := par I A
  X := items I
  one := ∅
  pure := pure_codeOn
  par_mem := par_mem hI hA
  X_mem := items_mem hI
  one_mem := empty_mem M
  one_subset := ZFSet.empty_subset _
  poset := fun _ _ hN _ _ hc hg ↦ codePoset (hN hI) (hN hA) (target_mem (hN hI) hc hg)
  poset_one := fun _ _ _ _ _ _ _ ↦ rfl
  poset_subset := fun _ _ _ _ _ _ _ _ hp ↦ (mem_codePoset.mp hp).sub
  form_iff := fun N _ _ c g _ _ σ hσ τ hτ ↦ by
    rw [codePoset_le, ← condOn_iff hσ, ← condOn_iff hτ]
    exact and_congr_right fun _ ↦ and_congr_right fun _ ↦
      ⟨fun ⟨h, h'⟩ ↦ ⟨h, h'⟩, fun ⟨h, h'⟩ ↦ ⟨h, h'⟩⟩

end TopologyByExample.Forcing.TowerGuess
