/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.StageFormula
public import TopologyByExample.Wip.GoodnessModels3.Stage
import TopologyByExample.Forcing.CanjarIteration.Definable

/-!
# The formula for the iterands

At limit stages the iterand is the order of the finite partial functions. At the other stages it is
a copy of the Mathias–Prikry forcing of an ultrafilter which treats the guessed proposals at all
good places. Which sets are guessed, which points are hit and which sets must belong to the
ultrafilter is read from the generic filter by means of fixed sets of the ground model. This is a
first-order property of the iterand, the generic filter, the stage and these sets.

* `StageSetup`: the sets of the ground model;
* `IsFam`, `IsHit`, `IsBase`: what is read from the generic filter;
* `IsTab`, `IsSafeStep`, `TreatsAll`: the requirements and the ultrafilter;
* `StageSetup.IsStage`: the property of the iterand;
* `exists_setup_formula`: it is described by a formula.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel IndependentSplitting

/-! ### What is read from the generic filter -/

section Definitions

variable (T : Set ZFSet.{u})

/-- The set `x` of members of `J` is read from the filter `g` with the code `r` at the place `δ`
and the number `ξ`. -/
def ReadBy (J g r x δ ξ : ZFSet.{u}) : Prop :=
  ∀ i ∈ J, i ∈ x ↔ ∃ q ∈ g,
    ZFSet.pair (ZFSet.pair (ZFSet.pair q δ) ξ) i ∈ r

/-- The members of the proposal `x` can be extended for all indices at the place `δ`. The set `gr`
consists of the triples `((Y', Y), H)` such that the patterns in `Y'` extend those in `Y`. -/
def CanGrow (fw st ps fO ind gr x δ : ZFSet.{u}) : Prop :=
  ∀ s ∈ fw, ∀ σ ∈ st, ∀ Y ∈ ps, ZFSet.pair s (ZFSet.pair σ Y) ∈ x → ∀ H ∈ fO,
    ZFSet.pair H δ ∈ ind → ∃ Y' ∈ ps, ZFSet.pair s (ZFSet.pair σ Y') ∈ x ∧
      ZFSet.pair (ZFSet.pair Y' Y) H ∈ gr

/-- The set `fam` consists of the pairs of a guessed proposal and its place. -/
def IsFam (O J g r fw st ps fO ind gr fam : ZFSet.{u}) : Prop :=
  ∀ x ∈ T, ∀ δ ∈ T, ZFSet.pair x δ ∈ fam ↔ δ ∈ O ∧ x ⊆ J ∧
    (∃ ξ ∈ δ, ReadBy J g r x δ ξ) ∧ CanGrow fw st ps fO ind gr x δ

/-- The set `hit` consists of the pairs of a point and a place at which it is hit. The point `y` is
hit at `δ` if some number `n` with `((y, δ), n) ∈ sh` has the bit which is given by the coin. -/
def IsHit (O w pt sh b₁ b₂ g hit : ZFSet.{u}) : Prop :=
  ∀ y ∈ T, ∀ δ ∈ T, ZFSet.pair y δ ∈ hit ↔ δ ∈ O ∧ y ∈ pt ∧ ∃ n ∈ w,
    ZFSet.pair (ZFSet.pair y δ) n ∈ sh ∧
      ((∃ p ∈ g, ZFSet.pair (ZFSet.pair p δ) n ∈ b₁) ↔ ∃ p ∈ g, ZFSet.pair p δ ∈ b₂)

/-- The set `A` is cofinite, or it is given by a member of `ind₁` with the number `ξ` in `X`, or by
a member of `ind₂` with a number which is not in `X`. -/
def InBase (O w ind₁ ind₂ : ZFSet.{u}) (X : ZFSet.{u} → Prop) (A : ZFSet.{u}) : Prop :=
  A ⊆ w ∧ ((∃ k ∈ w, ∀ n ∈ w, n ∈ A ↔ ¬ n ∈ k) ∨ ∃ ξ ∈ O, (X ξ ∧ ZFSet.pair ξ A ∈ ind₁) ∨
    (¬ X ξ ∧ ZFSet.pair ξ A ∈ ind₂))

/-- The set `B` consists of the sets which must belong to the ultrafilter. -/
def IsBase (O w ind₁ ind₂ a g B : ZFSet.{u}) : Prop :=
  ∀ A ∈ T, A ∈ B ↔ InBase O w ind₁ ind₂ (fun ξ ↦ ∃ p ∈ g, ZFSet.pair p ξ ∈ a) A

/-! ### The requirements -/

/-- The set `σ` is a stem of the label `z`. -/
def StemRaw (w fw z σ : ZFSet.{u}) : Prop :=
  ∃ n ∈ w, ∃ a ∈ fw, σ = ZFSet.pair n a ∧ ∀ x ∈ w, x ∈ a ↔ x ∈ z ∧ x ∈ n

/-- The set `s` belongs to the requirement of the index `H`. -/
def ReqRaw (w fw U mis g z δ H s : ZFSet.{u}) : Prop :=
  ∃ σ ∈ U, ∃ Y ∈ U, ZFSet.pair s (ZFSet.pair σ Y) ∈ g ∧ StemRaw w fw z σ ∧
    ∀ y ∈ Y, ZFSet.pair (ZFSet.pair y H) δ ∈ mis

/-- The set `s` belongs to the requirement for the hit points. -/
def HitsRaw (w fw U V ind mis hit g z δ s : ZFSet.{u}) : Prop :=
  ∃ H ∈ V, ZFSet.pair H δ ∈ ind ∧ ∃ σ ∈ U, ∃ Y ∈ U, ZFSet.pair s (ZFSet.pair σ Y) ∈ g ∧
    StemRaw w fw z σ ∧ (∀ y ∈ Y, ZFSet.pair (ZFSet.pair y H) δ ∈ mis) ∧
      ∀ y ∈ Y, ZFSet.pair y δ ∈ hit

/-- The set `q` is the triple of `x`, `z` and `δ`. -/
def IsTriple (q x z δ : ZFSet.{u}) : Prop := ∃ v ∈ T, v = ZFSet.pair x z ∧ q = ZFSet.pair v δ

/-- The four sets consist of the proposals with labels and places, of their places, and of their
requirements. -/
def IsTab (O SS w fw U V fam lab ind mis hit Q at' rq ht : ZFSet.{u}) : Prop :=
  (∀ x ∈ T, ∀ z ∈ T, ∀ δ ∈ O, ZFSet.pair (ZFSet.pair x z) δ ∈ Q ↔
    ZFSet.pair x δ ∈ fam ∧ z ∈ lab) ∧
  (∀ q ∈ T, ∀ δ ∈ T, ZFSet.pair q δ ∈ at' ↔ δ ∈ O ∧ ∃ x ∈ T, ∃ z ∈ T, IsTriple T q x z δ ∧
    ZFSet.pair x δ ∈ fam ∧ z ∈ lab) ∧
  (∀ q ∈ Q, ∀ x ∈ T, ∀ z ∈ T, ∀ δ ∈ T, IsTriple T q x z δ → ∀ S ∈ T, ZFSet.pair q S ∈ rq ↔
    S ∈ SS ∧ ∃ H ∈ T, ZFSet.pair H δ ∈ ind ∧ ∀ s ∈ fw, s ∈ S ↔ ReqRaw w fw U mis x z δ H s) ∧
  (∀ q ∈ Q, ∀ x ∈ T, ∀ z ∈ T, ∀ δ ∈ T, IsTriple T q x z δ → ∀ S ∈ T, ZFSet.pair q S ∈ ht ↔
    S ∈ SS ∧ ∀ s ∈ fw, s ∈ S ↔ HitsRaw w fw U V ind mis hit x z δ s) ∧
  ∀ q ∈ T, ∀ S ∈ T, ZFSet.pair q S ∈ ht → S ∈ SS

/-! ### Ultrafilters -/

/-- The set `D` is a nonprincipal ultrafilter on `w` for the sets in `T`. -/
def IsUltra (w D : ZFSet.{u}) : Prop :=
  (∀ A ∈ D, A ⊆ w ∧ ∀ k ∈ w, ∃ n ∈ A, k ∈ n) ∧
  (∀ A ∈ D, ∀ A' ∈ D, ∃ C ∈ D, ∀ n ∈ w, n ∈ C ↔ n ∈ A ∧ n ∈ A') ∧
  (∀ A ∈ D, ∀ C ∈ T, C ⊆ w → A ⊆ C → C ∈ D) ∧
  ∀ A ∈ T, A ⊆ w → A ∈ D ∨ ∃ C ∈ D, ∀ n ∈ w, n ∈ C ↔ ¬ n ∈ A

/-- Some member of `S` is a subset of `A` without elements in `k`, for each number `k`. -/
def MeetRaw (w S A : ZFSet.{u}) : Prop := ∀ k ∈ w, ∃ s ∈ S, ∀ n ∈ s, n ∈ A ∧ ¬ n ∈ k

/-- Some ultrafilter contains `B` and meets the requirements in `R`. -/
def ConRaw (w B R : ZFSet.{u}) : Prop :=
  ∃ D ∈ T, IsUltra T w D ∧ (∀ A ∈ B, A ∈ D) ∧ ∀ S ∈ R, ∀ A ∈ D, MeetRaw w S A

/-- The place `δ` is safe. -/
def IsSafeStep (SS w B Q at' rq ht δ : ZFSet.{u}) : Prop :=
  ∀ F ∈ T, ∀ y₁ ∈ T, ∀ y₂ ∈ T, (∀ d ∈ F, d ∈ Q ∧ ZFSet.pair d δ ∈ at') →
    (∀ S ∈ y₁, S ∈ SS ∧ ((∃ ξ ∈ δ, ∃ d ∈ Q, ZFSet.pair d ξ ∈ at' ∧
      (ZFSet.pair d S ∈ rq ∨ ZFSet.pair d S ∈ ht)) ∨ ∃ d ∈ F, ZFSet.pair d S ∈ rq)) →
    (∀ S ∈ SS, ∀ d ∈ F, ZFSet.pair d S ∈ rq → S ∈ y₁) →
    (∀ S ∈ y₂, S ∈ y₁ ∨ ∃ d ∈ F, ZFSet.pair d S ∈ ht) → ConRaw T w B y₁ → ConRaw T w B y₂

/-- The set `D` treats the proposals at all safe places. -/
def TreatsAll (O SS w B Q at' rq ht D : ZFSet.{u}) : Prop :=
  ∀ δ ∈ O, IsSafeStep T SS w B Q at' rq ht δ → ∀ q ∈ Q, ZFSet.pair q δ ∈ at' →
    (∀ S ∈ SS, ZFSet.pair q S ∈ rq → ∀ A ∈ D, MeetRaw w S A) →
      ∀ S ∈ SS, ZFSet.pair q S ∈ ht → ∀ A ∈ D, MeetRaw w S A

/-- The relation `R` on `O` is the order of the Mathias–Prikry forcing of `D`, where `e` codes the
conditions. -/
def IsOrder (O w fw D e R : ZFSet.{u}) : Prop :=
  (∀ x ∈ e, ∃ ξ ∈ O, ∃ t ∈ fw, ∃ A ∈ D, ∃ v ∈ T, v = ZFSet.pair t A ∧ x = ZFSet.pair ξ v) ∧
  (∀ ξ ∈ O, ∃ t ∈ fw, ∃ A ∈ D, ZFSet.pair ξ (ZFSet.pair t A) ∈ e) ∧
  (∀ t ∈ fw, ∀ A ∈ D, ∃ ξ ∈ O, ZFSet.pair ξ (ZFSet.pair t A) ∈ e) ∧
  (∃ z ∈ O, (∀ x ∈ z, ¬ x ∈ z) ∧ ZFSet.pair z (ZFSet.pair z w) ∈ e) ∧
  ∀ η ∈ O, ∀ ξ ∈ O, ∀ t ∈ fw, ∀ A' ∈ D, ∀ s ∈ fw, ∀ A ∈ D, ZFSet.pair η (ZFSet.pair t A') ∈ e →
    ZFSet.pair ξ (ZFSet.pair s A) ∈ e → (ZFSet.pair η ξ ∈ R ↔
      s ⊆ t ∧ (∀ k ∈ t, k ∈ s ∨ k ∈ A) ∧ A' ⊆ A)

end Definitions

/-! ### The property -/

/-- The sets of the ground model which describe the iteration. -/
structure StageSetup (M : CTM.{u}) where
  /-- The codes of the finite partial functions. -/
  c : ZFSet.{u}
  /-- The labels. -/
  lab : ZFSet.{u}
  /-- The pairs of an index and its place. -/
  ind : ZFSet.{u}
  /-- The triples of a point, an index which it misses, and a place. -/
  mis : ZFSet.{u}
  /-- The triples of a point, a place and a number which shows that the point is hit. -/
  sh : ZFSet.{u}
  /-- The triples of two sets of patterns, the first of which extends the second, and an index. -/
  gr : ZFSet.{u}
  /-- The independent family. -/
  ind₁ : ZFSet.{u}
  /-- The complements of its members. -/
  ind₂ : ZFSet.{u}
  /-- The codes `(a, (r, (b₁, b₂)))` for the stages. -/
  dat : ZFSet.{u}
  code : IsCohenCode M c
  code_unique : ∀ ξ p q, ZFSet.pair ξ p ∈ c → ZFSet.pair ξ q ∈ c → p = q
  code_zero : ZFSet.pair ∅ ∅ ∈ c
  lab_mem : lab ∈ M.carrier
  ind_mem : ind ∈ M.carrier
  mis_mem : mis ∈ M.carrier
  sh_mem : sh ∈ M.carrier
  gr_mem : gr ∈ M.carrier
  ind₁_mem : ind₁ ∈ M.carrier
  ind₂_mem : ind₂ ∈ M.carrier
  dat_mem : dat ∈ M.carrier
  dat_total : ∀ α ∈ aleph2In M.carrier, ∃ a r b₁ b₂,
    ZFSet.pair α (ZFSet.pair a (ZFSet.pair r (ZFSet.pair b₁ b₂))) ∈ dat
  dat_unique : ∀ α x y, ZFSet.pair α x ∈ dat → ZFSet.pair α y ∈ dat → x = y
  /-- The members of the independent family and the complements of the others are consistent. -/
  free : ∀ X, Consistent (nset '' {A | InBase (aleph1In M.carrier) ZFSet.omega ind₁ ind₂ X A}) ∅

namespace StageSetup

variable {M : CTM.{u}} (S : StageSetup M)

/-- The proposals, the hit points and the other sets at a stage. -/
noncomputable def data (fam hit : ZFSet.{u}) : GuessData.{u} where
  places := aleph1In M.carrier
  labels := S.lab
  family := fam
  items := items (aleph1In M.carrier)
  indices := S.ind
  missing := S.mis
  hitting := hit

/-- What is read from the filter `g` at the stage `α`: the proposals, the hit points, and the sets
which must belong to the ultrafilter. -/
def IsReading (T : Set ZFSet.{u}) (g α fam hit B : ZFSet.{u}) : Prop :=
  ∃ a ∈ T, ∃ r ∈ T, ∃ b₁ ∈ T, ∃ b₂ ∈ T, ∃ v ∈ T, ∃ v' ∈ T, v' = ZFSet.pair b₁ b₂ ∧
    v = ZFSet.pair r v' ∧ ZFSet.pair α (ZFSet.pair a v) ∈ S.dat ∧
    IsFam T (aleph1In M.carrier) (ZFSet.prod (fins ZFSet.omega) (items (aleph1In M.carrier))) g r
      (fins ZFSet.omega) stemSet (fins (patterns (aleph1In M.carrier))) (fins (aleph1In M.carrier))
        S.ind S.gr fam ∧
    IsHit T (aleph1In M.carrier) ZFSet.omega (patterns (aleph1In M.carrier)) S.sh b₁ b₂ g hit ∧
    IsBase T (aleph1In M.carrier) ZFSet.omega S.ind₁ S.ind₂ a g B

/-- The relation `R` is a copy of the Mathias–Prikry forcing of an ultrafilter which treats all
guessed proposals at the stage `α`. -/
def IsTreating (N : Set ZFSet.{u}) [TransitiveModel N] (g α R : ZFSet.{u}) : Prop :=
  ∃ fam ∈ N, ∃ hit ∈ N, ∃ B ∈ N, S.IsReading N g α fam hit B ∧
    ∃ SS ∈ N, (∀ X ∈ N, X ∈ SS ↔ X ⊆ fins ZFSet.omega) ∧
    ∃ Q ∈ N, ∃ at' ∈ N, ∃ rq ∈ N, ∃ ht ∈ N,
      IsTab N (aleph1In M.carrier) SS ZFSet.omega (fins ZFSet.omega)
        (ZFSet.sUnion (ZFSet.sUnion (items (aleph1In M.carrier))))
          (ZFSet.sUnion (ZFSet.sUnion S.ind)) fam S.lab S.ind S.mis hit Q at' rq ht ∧
    ∃ D ∈ N, IsUltra N ZFSet.omega D ∧ (∀ A ∈ B, A ∈ D) ∧
      TreatsAll N (aleph1In M.carrier) SS ZFSet.omega B Q at' rq ht D ∧
    ∃ e ∈ N, IsOrder N (aleph1In M.carrier) ZFSet.omega (fins ZFSet.omega) D e R

/-- The property of the iterand at the stage `α`. -/
def IsStage (N : Set ZFSet.{u}) [TransitiveModel N] (g α R : ZFSet.{u}) : Prop :=
  (IsLim α ∧ IsCohenOrder M S.c R) ∨ (¬ IsLim α ∧ S.IsTreating N g α R)

/-- The parameters of the iteration as a list. -/
noncomputable def params : List ZFSet.{u} :=
  [ZFSet.omega, fins ZFSet.omega, ZFSet.prod (fins ZFSet.omega) (items (aleph1In M.carrier)),
    stemSet, fins (patterns (aleph1In M.carrier)), fins (aleph1In M.carrier),
    patterns (aleph1In M.carrier), ZFSet.sUnion (ZFSet.sUnion (items (aleph1In M.carrier))),
    ZFSet.sUnion (ZFSet.sUnion S.ind), S.lab, S.ind, S.mis, S.sh, S.gr, S.ind₁, S.ind₂, S.c,
    cohen M.carrier, S.dat]

end StageSetup

/-! ### Formulas -/

private theorem eq_def (i j : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦ ρ i = ρ j) :=
  (PureDelta0.eq i j).toPureFormula

private theorem isPair_def (i j k : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    ρ k = ZFSet.pair (ρ i) (ρ j)) := (PureDelta0.isPair i j k).toPureFormula

private theorem left_pair_mem {T : Set ZFSet.{u}} (hT : IsTransitiveClass T) {x y z : ZFSet.{u}}
    (hz : z ∈ T) (h : ZFSet.pair x y ∈ z) : x ∈ T :=
  hT (hT (hT hz h) (show ({x} : ZFSet.{u}) ∈ ZFSet.pair x y by simp [ZFSet.pair])) (by simp)

private theorem triple_def (i j k l : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    ZFSet.pair (ZFSet.pair (ρ i) (ρ j)) (ρ k) ∈ ρ l) := by
  refine (((isPair_def (i + 1) (j + 1) 0).and
    (PureDelta0.pair_mem 0 (k + 1) (l + 1)).toPureFormula).ex).of_iff fun T hT ρ hρ ↦
      ⟨fun ⟨w, _, h, h'⟩ ↦ ?_, fun h ↦ ⟨_, left_pair_mem hT (hρ l) h, rfl, h⟩⟩
  change w = ZFSet.pair (ρ i) (ρ j) at h
  exact h ▸ h'

private theorem quad_def (i j k l m : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    ZFSet.pair (ZFSet.pair (ZFSet.pair (ρ i) (ρ j)) (ρ k)) (ρ l) ∈ ρ m) := by
  refine (((isPair_def (i + 1) (j + 1) 0).and
    (triple_def 0 (k + 1) (l + 1) (m + 1))).ex).of_iff fun T hT ρ hρ ↦
      ⟨fun ⟨w, _, h, h'⟩ ↦ ?_, fun h ↦ ⟨_, ?_, rfl, h⟩⟩
  · change w = ZFSet.pair (ρ i) (ρ j) at h
    exact h ▸ h'
  · have h1 := left_pair_mem hT (hρ m) h
    have h2 : ({ZFSet.pair (ρ i) (ρ j)} : ZFSet.{u}) ∈
      ZFSet.pair (ZFSet.pair (ρ i) (ρ j)) (ρ k) := ZFSet.mem_pair.mpr (.inl rfl)
    exact hT (hT h1 h2) (ZFSet.mem_singleton.mpr rfl)

/-- Prove that a formula built from the pieces is uniformly definable. -/
local syntax "raw_terms" "[" term,* "]" : tactic

open Lean in
local macro_rules
  | `(tactic| raw_terms [$hs,*]) => do
    let alts ← hs.getElems.mapM fun h ↦ `(tactic| with_reducible exact $h)
    let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
      `(tactic| first | ($a:tactic) | ($b:tactic))
    `(tactic| repeat' first
      | ($user:tactic)
      | with_reducible refine PureFormula.iff ?_ ?_
      | with_reducible exact triple_def _ _ _ _
      | with_reducible exact quad_def _ _ _ _ _
      | with_reducible exact isPair_def _ _ _
      | with_reducible exact eq_def _ _
      | fail_if_no_progress (open CanjarIteration in pure_terms))

private theorem canGrow_def (fw st ps fO ind gr x δ : ℕ) :
    PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦ CanGrow (ρ fw) (ρ st) (ρ ps) (ρ fO) (ρ ind) (ρ gr)
      (ρ x) (ρ δ)) := by
  unfold CanGrow
  raw_terms []

private theorem readBy_def (J g r x δ ξ : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    ReadBy (ρ J) (ρ g) (ρ r) (ρ x) (ρ δ) (ρ ξ)) := by
  unfold ReadBy
  raw_terms []

private theorem isFam_def (O J g r fw st ps fO ind gr fam : ℕ) :
    PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ IsFam T (ρ O) (ρ J) (ρ g) (ρ r) (ρ fw) (ρ st) (ρ ps)
      (ρ fO) (ρ ind) (ρ gr) (ρ fam)) := by
  unfold IsFam
  raw_terms [canGrow_def .., readBy_def ..]

private theorem isHit_def (O w pt sh b₁ b₂ g hit : ℕ) :
    PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ IsHit T (ρ O) (ρ w) (ρ pt) (ρ sh) (ρ b₁) (ρ b₂) (ρ g)
      (ρ hit)) := by
  unfold IsHit
  raw_terms []

private theorem isBase_def (O w ind₁ ind₂ a g B : ℕ) :
    PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ IsBase T (ρ O) (ρ w) (ρ ind₁) (ρ ind₂) (ρ a) (ρ g)
      (ρ B)) := by
  unfold IsBase InBase
  raw_terms []

private theorem stemRaw_def (w fw z σ : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    StemRaw (ρ w) (ρ fw) (ρ z) (ρ σ)) := by
  unfold StemRaw
  raw_terms []

private theorem reqRaw_def (w fw U mis g z δ H s : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    ReqRaw (ρ w) (ρ fw) (ρ U) (ρ mis) (ρ g) (ρ z) (ρ δ) (ρ H) (ρ s)) := by
  unfold ReqRaw
  raw_terms [stemRaw_def ..]

private theorem hitsRaw_def (w fw U V ind mis hit g z δ s : ℕ) :
    PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦ HitsRaw (ρ w) (ρ fw) (ρ U) (ρ V) (ρ ind) (ρ mis)
      (ρ hit) (ρ g) (ρ z) (ρ δ) (ρ s)) := by
  unfold HitsRaw
  raw_terms [stemRaw_def ..]

private theorem isTriple_def (q x z δ : ℕ) : PureFormula (fun (T : Set ZFSet.{u}) ρ ↦
    IsTriple T (ρ q) (ρ x) (ρ z) (ρ δ)) := by
  unfold IsTriple
  raw_terms []

private theorem isTab_def (O SS w fw U V fam lab ind mis hit Q at' rq ht : ℕ) :
    PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ IsTab T (ρ O) (ρ SS) (ρ w) (ρ fw) (ρ U) (ρ V) (ρ fam)
      (ρ lab) (ρ ind) (ρ mis) (ρ hit) (ρ Q) (ρ at') (ρ rq) (ρ ht)) := by
  unfold IsTab
  raw_terms [isTriple_def .., reqRaw_def .., hitsRaw_def ..]

private theorem isUltra_def (w D : ℕ) : PureFormula (fun (T : Set ZFSet.{u}) ρ ↦
    IsUltra T (ρ w) (ρ D)) := by
  unfold IsUltra
  raw_terms []

private theorem meetRaw_def (w S A : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    MeetRaw (ρ w) (ρ S) (ρ A)) := by
  unfold MeetRaw
  raw_terms []

private theorem conRaw_def (w B R : ℕ) : PureFormula (fun (T : Set ZFSet.{u}) ρ ↦
    ConRaw T (ρ w) (ρ B) (ρ R)) := by
  unfold ConRaw
  raw_terms [isUltra_def .., meetRaw_def ..]

private theorem isSafeStep_def (SS w B Q at' rq ht δ : ℕ) :
    PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ IsSafeStep T (ρ SS) (ρ w) (ρ B) (ρ Q) (ρ at') (ρ rq)
      (ρ ht) (ρ δ)) := by
  unfold IsSafeStep
  raw_terms [conRaw_def ..]

private theorem treatsAll_def (O SS w B Q at' rq ht D : ℕ) :
    PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ TreatsAll T (ρ O) (ρ SS) (ρ w) (ρ B) (ρ Q) (ρ at')
      (ρ rq) (ρ ht) (ρ D)) := by
  unfold TreatsAll
  raw_terms [isSafeStep_def .., meetRaw_def ..]

private theorem isOrder_def (O w fw D e R : ℕ) : PureFormula (fun (T : Set ZFSet.{u}) ρ ↦
    IsOrder T (ρ O) (ρ w) (ρ fw) (ρ D) (ρ e) (ρ R)) := by
  unfold IsOrder
  raw_terms []

private def LimRaw (a : ZFSet.{u}) : Prop :=
  ∀ β ∈ a, ∃ γ ∈ a, β ∈ γ ∧ (∀ δ ∈ β, δ ∈ γ) ∧ ∀ δ ∈ γ, δ = β ∨ δ ∈ β

private theorem limRaw_def (a : ℕ) :
    PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦ LimRaw (ρ a)) := by
  unfold LimRaw
  raw_terms []

private theorem limRaw_iff {a : ZFSet.{u}} : LimRaw a ↔ IsLim a := by
  refine forall₂_congr fun β _ ↦ ⟨fun ⟨γ, h1, h2, h3, h4⟩ ↦ ?_,
    fun h ↦ ⟨_, h, ZFSet.mem_insert _ _, fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
      fun _ h ↦ ZFSet.mem_insert_iff.mp h⟩⟩
  suffices insert β β = γ from this ▸ h1
  ext δ
  exact ZFSet.mem_insert_iff.trans ⟨fun h ↦ h.elim (· ▸ h2) (h3 δ), h4 δ⟩

/-- The iterands are described by a first-order formula. -/
theorem exists_setup_formula (M : CTM.{u}) : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop,
    PureFormula Φ ∧ ∀ (S : StageSetup M) (N : Set ZFSet.{u}) [TransitiveModel N], ∀ R g α,
      (Φ N (stageEnv R g (aleph1In M.carrier) (ZFSet.pair α (tuple S.params))) ↔
        S.IsStage N g α R) := by
  have h1 : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦ LimRaw (ρ 19) ∧
      ∀ ξ ∈ ρ 22, ∀ η ∈ ρ 22, ZFSet.pair ξ η ∈ ρ 20 ↔ ∃ p ∈ ρ 1, ∃ q ∈ ρ 1,
        ZFSet.pair ξ p ∈ ρ 2 ∧ ZFSet.pair η q ∈ ρ 2 ∧ q ⊆ p) := by
    raw_terms [limRaw_def ..]
  have h2 : PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ ∃ fam ∈ T, ∃ hit ∈ T, ∃ B ∈ T,
      (∃ a ∈ T, ∃ r ∈ T, ∃ b₁ ∈ T, ∃ b₂ ∈ T, ∃ v ∈ T, ∃ v' ∈ T, v' = ZFSet.pair b₁ b₂ ∧
        v = ZFSet.pair r v' ∧ ZFSet.pair (ρ 19) (ZFSet.pair a v) ∈ ρ 0 ∧
        IsFam T (ρ 22) (ρ 16) (ρ 21) r (ρ 17) (ρ 15) (ρ 14) (ρ 13) (ρ 8) (ρ 5) fam ∧
        IsHit T (ρ 22) (ρ 18) (ρ 12) (ρ 6) b₁ b₂ (ρ 21) hit ∧
        IsBase T (ρ 22) (ρ 18) (ρ 4) (ρ 3) a (ρ 21) B) ∧
      ∃ SS ∈ T, (∀ X ∈ T, X ∈ SS ↔ X ⊆ ρ 17) ∧ ∃ Q ∈ T, ∃ at' ∈ T, ∃ rq ∈ T, ∃ ht ∈ T,
        IsTab T (ρ 22) SS (ρ 18) (ρ 17) (ρ 11) (ρ 10) fam (ρ 9) (ρ 8) (ρ 7) hit Q at' rq ht ∧
      ∃ D ∈ T, IsUltra T (ρ 18) D ∧ (∀ A ∈ B, A ∈ D) ∧
        TreatsAll T (ρ 22) SS (ρ 18) B Q at' rq ht D ∧
      ∃ e ∈ T, IsOrder T (ρ 22) (ρ 18) (ρ 17) D e (ρ 20)) := by
    raw_terms [isFam_def .., isHit_def .., isBase_def .., isTab_def .., isUltra_def ..,
      treatsAll_def .., isOrder_def ..]
  obtain ⟨Ψ, hΨ, h⟩ := exists_tuple_formula (h1.or ((limRaw_def.{u} 19).not.and h2)) 20
  refine ⟨_, hΨ.reindex (fun | 0 => 3 | n + 1 => n), fun S N _ R g α ↦ ?_⟩
  have he : (stageEnv R g (aleph1In M.carrier) (ZFSet.pair α (tuple S.params))) ∘
      (fun | 0 => 3 | n + 1 => n : ℕ → ℕ) = envCons (tuple (α :: S.params))
        (stageEnv R g (aleph1In M.carrier) (ZFSet.pair α (tuple S.params))) := by
    funext i
    match i with
    | 0 => rfl
    | _ + 1 => rfl
  simp only [he]
  exact (h N _ _ rfl).trans (or_congr (and_congr limRaw_iff Iff.rfl)
    (and_congr (not_congr limRaw_iff) Iff.rfl))

end TopologyByExample.GoodnessModels
