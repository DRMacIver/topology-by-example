/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.Axioms.Independence.PFA
import TopologyByExample.Forcing.Certificates.Sentence
import TopologyByExample.Forcing.Combinatorics.ClubRegular
import TopologyByExample.Forcing.CountablePower.Sentence
import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Forcing.Extension.Decisions
import TopologyByExample.Forcing.LargeCardinals.Supercompact
import TopologyByExample.Forcing.Poset.Inclusion
import TopologyByExample.Forcing.Preservation.Closed
import TopologyByExample.Forcing.Preservation.KappaCC
import TopologyByExample.Forcing.Principles.Coding
import TopologyByExample.Forcing.Principles.Sentences
import all TopologyByExample.OpenProblems.Resolved.DyadicBoxes
import TopologyByExample.OpenProblems.Resolved.UltrametricLength
import TopologyByExample.Theorems.NyikosExtensions.Basic
import Mathlib.Topology.Instances.ZMod

/-!
# Failure of the density formula for dense pseudocompact subgroups

For an infinite compact group `K` let `δ` be the least cardinal such that the weight of `K` is at
most `2 ^ δ`. Under the generalized continuum hypothesis the least size of a dense pseudocompact
subgroup of `K` is `δ ^ ℵ₀`. We show that this formula is not a theorem of ZFC, relative to a
supercompact cardinal. In the model there is a cardinal `κ` such that `μ < κ` implies `2 ^ μ < κ`,
and a dense pseudocompact subgroup of the group of all functions from `κ` to the group with two
elements which has fewer than `κ ^ ℵ₀` elements.

It is sufficient to have a set `E` of functions from `κ` to `{0, 1}` which has fewer than `κ ^ ℵ₀`
elements and which realizes every function on every countable subset of `κ`: the subgroup generated
by `E` is dense and pseudocompact (`bound_of_formula`). The model is a forcing extension of a model
in which `κ` is supercompact.

* Let `X` be the set of partial functions of size at most `κ` from a set `D` of coordinates to a set
  of `κ` values. Take a normal measure on the set of small subsets `y` of a large set `A`. Each `y`
  gives a step, which is a map of `X` into itself that changes only values at coordinates in `y`.
  A condition is a nonempty subset of `X` which is closed under extension and which contains almost
  all steps of each of its members (`Cond`). Conditions are ordered by inclusion.
* A nonempty intersection of fewer than `κ` conditions is a condition. Every partial function has an
  extension which decides everything about the functions which differ from it at fewer than `κ`
  places (`Sys.fusion`). It follows that there are no new functions between sets of size less than
  `κ` (`Sys.no_new`), so that `κ` is still a strong limit cardinal (`Sys.limit`).
* The coordinates of the first kind are indexed by the double power set of `κ`. Their values are
  finite sequences in `κ`, and a step along `y` adds to such a sequence a member of `κ` outside `y`.
  In the extension these coordinates give different sequences of length `ω` (`Cap.separate`). By the
  chain condition (`Sys.cc`) there are still more of them than members of the power set of `κ` in
  the ground model (`Cap.many`).
* The coordinates of the second kind are called columns. In the ground model there are at most
  `2 ^ κ` columns. The value of a column is a set of fewer than `κ` pairs, and it changes along
  `y` by a rule which depends on the values at the columns of smaller level. Suppose that a
  condition forces that `e` is a sequence in `κ`. The possible values of `e` have at most `κ`
  states, which are determined by the states after almost all steps (`states`). By normality a
  state is given by a code which almost always is the same (`Cap.column`), and so there is a
  column whose value follows the states. This column shows, for each `n`, whether `e n` belongs to
  a given set (`Cap.dense`, `Cap.capture`).

The reduction to families of functions (`bound_of_formula`) is adapted from an earlier partial
result on this question, written by Codex (OpenAI's AI model) working under the direction of Deklan
Webster. The proof of the chain condition (`disagree`) is adapted from the theorem
`hasInjectionIn_of_disagree` of `TopologyByExample.Forcing.Preservation.PartialFunctions`, written
by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under the direction of
David R. MacIver.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1532

open Forcing Forcing.TransitiveModel

private abbrev Z := ZFSet.{0}

variable {M : Set Z} [TransitiveModel M]

/-! ### Small sets and measures -/

/-- The set has size below `κ` in the model. -/
private abbrev Lt (M : Set Z) (κ a : Z) : Prop := ∃ γ ∈ κ, HasInjectionIn M a γ

private theorem Lt.of_inj {κ a b : Z} (hκ : κ ∈ M) (ha : a ∈ M) (hb : b ∈ M)
    (h : HasInjectionIn M a b) (hs : Lt M κ b) : Lt M κ a :=
  let ⟨γ, hγ, h'⟩ := hs
  ⟨γ, hγ, hasInjectionIn_trans ha hb (trans hκ hγ) h h'⟩

private theorem Lt.sub {κ a b : Z} (hκ : κ ∈ M) (ha : a ∈ M) (hb : b ∈ M)
    (h : a ⊆ b) (hs : Lt M κ b) : Lt M κ a :=
  hs.of_inj hκ ha hb (hasInjectionIn_of_subset ha h)

private theorem def_inj : Definable2 M (HasInjectionIn M) := definable_hasInjectionIn

private theorem def_function : Definable1 M IsFunction :=
  (Delta0Pred.isFunction TransitiveModel.trans TransitiveModel.nonempty 0).toDefinable

/-- A `κ`-complete ultrafilter of the model. -/
private structure Meas (M : Set Z) [TransitiveModel M] (κ Y U : Z) : Prop where
  kM : κ ∈ M
  YM : Y ∈ M
  UM : U ∈ M
  sub : ∀ A ∈ U, A ⊆ Y
  ne : ∅ ∉ U
  top : Y ∈ U
  inter : ∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U
  up : ∀ A ∈ U, ∀ B ∈ M, A ⊆ B → B ⊆ Y → B ∈ U
  ultra : ∀ B ∈ M, B ⊆ Y → B ∈ U ∨ Y \ B ∈ U
  complete : ∀ γ ∈ κ, ∀ g ∈ M, ZFSet.IsFunc γ U g →
    ZFSet.sep (fun x ↦ ∀ ξ ∈ γ, x ∈ apply g ξ) Y ∈ U

/-- Almost everywhere for a measure. -/
private abbrev AE (U : Z) (P : Z → Prop) : Prop := ∃ A ∈ U, ∀ y ∈ A, P y

section Measure

variable {κ Y U : Z}

private theorem AE.mono {P Q : Z → Prop} (h : AE U P) (hq : ∀ y, P y → Q y) : AE U Q :=
  let ⟨A, hA, h⟩ := h; ⟨A, hA, fun y hy ↦ hq y (h y hy)⟩

private theorem AE.and (m : Meas M κ Y U) {P Q : Z → Prop} (h : AE U P) (h' : AE U Q) :
    AE U fun y ↦ P y ∧ Q y :=
  let ⟨A, hA, h⟩ := h
  let ⟨B, hB, h'⟩ := h'
  ⟨_, m.inter A hA B hB, fun y hy ↦
    ⟨h y (ZFSet.mem_inter.mp hy).1, h' y (ZFSet.mem_inter.mp hy).2⟩⟩

private theorem Meas.all (m : Meas M κ Y U) {P : Z → Prop} (h : ∀ y ∈ Y, P y) : AE U P :=
  ⟨Y, m.top, h⟩

private theorem Meas.dom (m : Meas M κ Y U) {P : Z → Prop} (h : AE U P) :
    AE U fun y ↦ y ∈ Y ∧ P y :=
  let ⟨A, hA, h⟩ := h; ⟨A, hA, fun y hy ↦ ⟨m.sub A hA hy, h y hy⟩⟩

private theorem Meas.ex (m : Meas M κ Y U) {P : Z → Prop} (h : AE U P) : ∃ y ∈ Y, P y := by
  obtain ⟨A, hA, h⟩ := h
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨y, hy⟩
  · exact (m.ne hA).elim
  · exact ⟨y, m.sub A hA hy, h y hy⟩

private theorem Meas.or (m : Meas M κ Y U) {P : Z → Prop} (hp : Definable1 M P) :
    AE U P ∨ AE U fun y ↦ ¬ P y := by
  rcases m.ultra (ZFSet.sep P Y) (sep_mem_of_definable hp m.YM) ZFSet.sep_subset with h | h
  · exact .inl ⟨_, h, fun y hy ↦ (ZFSet.mem_sep.mp hy).2⟩
  · refine .inr ⟨_, h, fun y hy hP ↦ ?_⟩
    obtain ⟨h1, h2⟩ := ZFSet.mem_sdiff.mp hy
    exact h2 (ZFSet.mem_sep.mpr ⟨h1, hP⟩)

private theorem Meas.forall_lt (m : Meas M κ Y U) {I : Z} (hI : I ∈ M) (hs : Lt M κ I)
    {P : Z → Z → Prop} (hp : Definable2 M P) (h : ∀ i ∈ I, AE U (P i)) :
    AE U fun y ↦ ∀ i ∈ I, P i y := by
  have hU := m.UM
  rcases ZFSet.eq_empty_or_nonempty I with rfl | ⟨i₀, hi₀⟩
  · exact ⟨Y, m.top, fun y _ i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
  obtain ⟨γ, hγ, hi⟩ := hs
  have hγM := trans m.kM hγ
  obtain ⟨s, hs, hsf, hss⟩ := hasSurjectionIn_of_hasInjectionIn hI hγM hi₀ hi
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hγM hU
    (P := fun ξ A ↦ ∀ y ∈ A, P (apply s ξ) y) (by zfdef [hp])
    fun ξ hξ ↦ h _ (apply_mem_codomain hsf hξ)
  refine ⟨_, m.complete γ hγ F hF hFf, fun y hy i hi ↦ ?_⟩
  obtain ⟨ξ, hξ, he⟩ := hss i hi
  rw [← apply_eq_of_mem (isFunction_of_isFunc hsf) he]
  exact hFs ξ hξ y ((ZFSet.mem_sep.mp hy).2 ξ hξ)

private theorem Meas.exists_lt (m : Meas M κ Y U) {I : Z} (hI : I ∈ M) (hs : Lt M κ I)
    {P : Z → Z → Prop} (hp : Definable2 M P) (h : AE U fun y ↦ ∃ i ∈ I, P i y) :
    ∃ i ∈ I, AE U (P i) := by
  by_contra hn
  have h1 : AE U fun y ↦ ∀ i ∈ I, ¬ P i y := by
    refine m.forall_lt hI hs (by zfdef [hp]) fun i hi ↦ ?_
    have hiM := trans hI hi
    exact (m.or (P := P i) (by zfdef [hp])).resolve_left fun h ↦ hn ⟨i, hi, h⟩
  obtain ⟨y, -, ⟨i, hi, h2⟩, h3⟩ := m.ex (h.and m h1)
  exact h3 i hi h2

end Measure

/-- A set of size at most `κ` has at most `κ` subsets of size below `κ`, if `κ` is inaccessible. -/
private theorem small_subsets {κ B S : Z} (hκ : κ ∈ M) (hr : IsRegularUncountableIn M κ)
    (hl : ∀ μ ∈ κ, ∀ α ∈ κ, HasInjectionIn M (funsIn M α μ) κ) (hB : B ∈ M)
    (hBκ : HasInjectionIn M B κ) (hS : S ∈ M) (hSB : ∀ s ∈ S, s ⊆ B) (hs : ∀ s ∈ S, Lt M κ s) :
    HasInjectionIn M S κ := by
  have hi := def_inj (M := M)
  have hω := hr.1.2.1
  have hBB := insert_mem hB hB
  refine hasInjectionIn_of_cover hκ hr.1.1 hω hS hκ (hasInjectionIn_refl hκ)
    (R := fun θ s ↦ HasInjectionIn M s θ) (by zfdef [hi]) hs fun θ hθ ↦ ?_
  have hθM := trans hκ hθ
  have hT : ZFSet.sep (fun s ↦ HasInjectionIn M s θ) S ∈ M :=
    sep_mem_of_definable (by zfdef [hi]) hS
  refine hasInjectionIn_trans hT (funsIn_mem hθM hBB) hκ
    (hasInjectionIn_subsets_funsIn hT hB hθM (fun A hA ↦ hSB A (ZFSet.mem_sep.mp hA).1)
      fun A hA ↦ (ZFSet.mem_sep.mp hA).2) ?_
  exact hasInjectionIn_trans (funsIn_mem hθM hBB) (funsIn_mem hθM hκ) hκ
    (hasInjectionIn_funsIn_of_codomain hθM hBB hκ (hasInjectionIn_insert_of_infinite hκ
      (hasInjectionIn_of_subset omega_mem hω) hB hB hBκ))
    (hasInjectionIn_funsIn_of_regular hκ hr.1 hθ fun δ hδ ↦ hl δ hδ θ hθ)

/-! ### Step systems -/

/-- The value of a step function. -/
private abbrev val (T y a z : Z) : Z := apply T (ZFSet.pair (ZFSet.pair y a) z)

/-- The step along `y`, applied to each value of a partial function. -/
private def act (T R y g : Z) : Z :=
  ZFSet.sep (fun p ↦ ∃ a ∈ dom g, p = ZFSet.pair a (val T y a (apply g a))) R

private theorem _root_.TopologyByExample.Forcing.DefTerm.act1532 {T R : Z} (hT : T ∈ M) (hR : R ∈ M)
    {s t : (ℕ → Z) → Z} (hs : DefTerm M s) (ht : DefTerm M t) :
    DefTerm M fun ρ ↦ act T R (s ρ) (t ρ) := by
  refine DefTerm.app2 (F := act T R) (by unfold act; zfdef) (fun y hy g hg ↦ ?_) hs ht
  exact sep_mem_of_definable (by zfdef) hR

macro_rules
| `(tactic| zfdef_const) =>
  `(tactic| with_reducible refine DefTerm.act1532 (by assumption) (by assumption) ?_ ?_)

/-- Partial functions of size at most `κ` contained in `R`. -/
private def X (M : Set Z) [TransitiveModel M] (κ R : Z) : Z :=
  ZFSet.sep (fun g ↦ IsFunction g ∧ HasInjectionIn M (dom g) κ) (powersetIn M R)

/-- A system of steps on the partial functions of size at most `κ` contained in `R`. -/
private structure Sys (M : Set Z) [TransitiveModel M] (κ D V R Y U T : Z) : Prop where
  meas : Meas M κ Y U
  reg : IsRegularUncountableIn M κ
  pow : ∀ μ ∈ κ, Lt M κ (powersetIn M μ)
  funs : ∀ μ ∈ κ, ∀ α ∈ κ, HasInjectionIn M (funsIn M α μ) κ
  DM : D ∈ M
  VM : V ∈ M
  RM : R ∈ M
  TM : T ∈ M
  RDV : R ⊆ ZFSet.prod D V
  Vk : HasInjectionIn M V κ
  small : ∀ y ∈ Y, Lt M κ y
  typ : ∀ y ∈ Y, ∀ a z, ZFSet.pair a z ∈ R → ZFSet.pair a (val T y a z) ∈ R
  fix : ∀ y ∈ Y, ∀ a z, ZFSet.pair a z ∈ R → a ∉ y → val T y a z = z

section System

private theorem apply_of_subset {g h a : Z} (hg : IsFunction g) (hh : IsFunction h) (hs : g ⊆ h)
    (ha : a ∈ dom g) : apply h a = apply g a :=
  apply_eq_of_mem hh (hs (pair_apply_mem hg ha))

private theorem dom_mono {g h : Z} (hs : g ⊆ h) : dom g ⊆ dom h := fun _ ha ↦
  let ⟨b, hb⟩ := mem_dom.mp ha; mem_dom.mpr ⟨b, hs hb⟩
variable {κ D V R Y U T : Z} (S : Sys M κ D V R Y U T)
include S

private theorem Sys.kM : κ ∈ M := S.meas.kM
private theorem Sys.kc : IsCardinalIn M κ := S.reg.1.1
private theorem Sys.kω : ZFSet.omega ⊆ κ := S.reg.1.2.1

private theorem Sys.XM : X M κ R ∈ M := by
  have h1 := def_inj (M := M)
  have h2 := def_function (M := M)
  have h3 := S.kM
  exact sep_mem_of_definable (by zfdef [h1, h2]) (powersetIn_mem S.RM)

private theorem Sys.mem_X {g : Z} :
    g ∈ X M κ R ↔ g ∈ M ∧ g ⊆ R ∧ IsFunction g ∧ HasInjectionIn M (dom g) κ := by
  rw [X, ZFSet.mem_sep, mem_powersetIn S.RM, and_assoc]

private theorem Sys.rel {g a : Z} (hg : g ∈ X M κ R) (ha : a ∈ dom g) :
    ZFSet.pair a (apply g a) ∈ R :=
  (S.mem_X.mp hg).2.1 (pair_apply_mem (S.mem_X.mp hg).2.2.1 ha)

private theorem Sys.pair_act {y g a z : Z} (hy : y ∈ Y) (hg : g ∈ X M κ R) :
    ZFSet.pair a z ∈ act T R y g ↔ a ∈ dom g ∧ z = val T y a (apply g a) := by
  rw [act, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, b, hb, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hb, rfl⟩
  · rintro ⟨ha, rfl⟩
    exact ⟨S.typ y hy a _ (S.rel hg ha), a, ha, rfl⟩

private theorem Sys.act_fun {y g : Z} (hy : y ∈ Y) (hg : g ∈ X M κ R) :
    IsFunction (act T R y g) := by
  refine ⟨fun p hp ↦ ?_, fun a b b' h h' ↦ ?_⟩
  · obtain ⟨-, a, -, rfl⟩ := ZFSet.mem_sep.mp hp
    exact ⟨_, _, rfl⟩
  · rw [((S.pair_act hy hg).mp h).2, ((S.pair_act hy hg).mp h').2]

private theorem Sys.dom_act {y g : Z} (hy : y ∈ Y) (hg : g ∈ X M κ R) :
    dom (act T R y g) = dom g := by
  ext a
  rw [mem_dom]
  exact ⟨fun ⟨z, hz⟩ ↦ ((S.pair_act hy hg).mp hz).1, fun h ↦ ⟨_, (S.pair_act hy hg).mpr ⟨h, rfl⟩⟩⟩

private theorem Sys.apply_act {y g a : Z} (hy : y ∈ Y) (hg : g ∈ X M κ R) (ha : a ∈ dom g) :
    apply (act T R y g) a = val T y a (apply g a) :=
  apply_eq_of_mem (S.act_fun hy hg) ((S.pair_act hy hg).mpr ⟨ha, rfl⟩)

private theorem Sys.act_mem {y g : Z} (hy : y ∈ Y) (hg : g ∈ X M κ R) :
    act T R y g ∈ X M κ R := by
  have h1 := trans S.meas.YM hy
  have h2 := S.TM
  have h3 := S.RM
  have h4 := trans S.XM hg
  refine S.mem_X.mpr ⟨sep_mem_of_definable (by zfdef) h3, ZFSet.sep_subset, S.act_fun hy hg, ?_⟩
  rw [S.dom_act hy hg]
  exact (S.mem_X.mp hg).2.2.2

private theorem Sys.act_mono {y g h : Z} (hy : y ∈ Y) (hg : g ∈ X M κ R) (hh : h ∈ X M κ R)
    (hs : g ⊆ h) : act T R y g ⊆ act T R y h := by
  intro p hp
  obtain ⟨a, z, rfl⟩ := (S.act_fun hy hg).1 p hp
  obtain ⟨ha, rfl⟩ := (S.pair_act hy hg).mp hp
  refine (S.pair_act hy hh).mpr ⟨dom_mono hs ha, ?_⟩
  rw [apply_of_subset (S.mem_X.mp hg).2.2.1 (S.mem_X.mp hh).2.2.1 hs ha]

/-! ### Conditions -/

/-- The open sets: closed under extension and, almost everywhere, under steps. -/
private abbrev Op (M : Set Z) [TransitiveModel M] (κ R U T B : Z) : Prop :=
  (∀ g ∈ B, ∀ h ∈ X M κ R, g ⊆ h → h ∈ B) ∧ ∀ g ∈ B, AE U fun y ↦ act T R y g ∈ B

private def Cond (M : Set Z) [TransitiveModel M] (κ R U T : Z) : Z :=
  ZFSet.sep (fun B ↦ (∃ g, g ∈ B) ∧ Op M κ R U T B) (powersetIn M (X M κ R))

private theorem Sys.CM : Cond M κ R U T ∈ M := by
  have h1 := S.XM
  have h2 := S.TM
  have h3 := S.RM
  have h4 := S.meas.UM
  have h : Cond M κ R U T = ZFSet.sep (fun B ↦ (∃ g ∈ B, g = g) ∧ Op M κ R U T B)
      (powersetIn M (X M κ R)) := by simp [Cond]
  rw [h]
  exact sep_mem_of_definable (by zfdef) (powersetIn_mem h1)

private theorem Sys.mem_C {B : Z} :
    B ∈ Cond M κ R U T ↔ B ∈ M ∧ B ⊆ X M κ R ∧ (∃ g, g ∈ B) ∧ Op M κ R U T B := by
  rw [Cond, ZFSet.mem_sep, mem_powersetIn S.XM, and_assoc]

private theorem Sys.empty_X : ∅ ∈ X M κ R := by
  refine S.mem_X.mpr ⟨empty_mem M, ZFSet.empty_subset _, isFunction_empty, ?_⟩
  rw [dom_empty]
  exact hasInjectionIn_of_subset (empty_mem M) (ZFSet.empty_subset _)

private theorem Sys.top_C : X M κ R ∈ Cond M κ R U T :=
  S.mem_C.mpr ⟨S.XM, fun _ h ↦ h, ⟨∅, S.empty_X⟩, fun _ _ _ hh _ ↦ hh,
    fun _ hg ↦ S.meas.all fun _ hy ↦ S.act_mem hy hg⟩

/-- The forcing by nonempty open sets. -/
private def Sys.P : ForcingPoset M :=
  .ofInclusion S.CM S.top_C fun _ hB ↦ (S.mem_C.mp hB).2.1

private theorem Sys.le_iff {B C : Z} :
    S.P.Le B C ↔ B ∈ Cond M κ R U T ∧ C ∈ Cond M κ R U T ∧ B ⊆ C :=
  ForcingPoset.ofInclusion_le

private theorem Sys.P_iff {B : Z} :
    B ∈ S.P.P ↔ B ∈ M ∧ B ⊆ X M κ R ∧ (∃ g, g ∈ B) ∧ Op M κ R U T B := S.mem_C

/-- The intersection of fewer than `κ` conditions, given by a definable relation. -/
private theorem Sys.inter_C {W I f : Z} (hW : W ∈ S.P.P) (hI : I ∈ M) (hs : Lt M κ I)
    {Q : Z → Z → Prop} (hq : Definable2 M Q) (hf : f ∈ W) (hfQ : ∀ i ∈ I, Q i f)
    (hop : ∀ i ∈ I, Op M κ R U T (ZFSet.sep (Q i) (X M κ R))) :
    ZFSet.sep (fun g ↦ ∀ i ∈ I, Q i g) W ∈ S.P.P := by
  obtain ⟨hWM, hWX, -, hu, ha⟩ := S.P_iff.mp hW
  have h2 := S.TM
  have h3 := S.RM
  refine S.P_iff.mpr ⟨sep_mem_of_definable (by zfdef [hq]) hWM,
    fun g hg ↦ hWX (ZFSet.mem_sep.mp hg).1, ⟨f, ZFSet.mem_sep.mpr ⟨hf, hfQ⟩⟩, ?_, ?_⟩
  · intro g hg h hh hgh
    obtain ⟨hg, hgQ⟩ := ZFSet.mem_sep.mp hg
    exact ZFSet.mem_sep.mpr ⟨hu g hg h hh hgh, fun i hi ↦ (ZFSet.mem_sep.mp
      ((hop i hi).1 g (ZFSet.mem_sep.mpr ⟨hWX hg, hgQ i hi⟩) h hh hgh)).2⟩
  · intro g hg
    obtain ⟨hg, hgQ⟩ := ZFSet.mem_sep.mp hg
    have hgM := trans hWM hg
    have h := S.meas.forall_lt hI hs (P := fun i y ↦ Q i (act T R y g)) (by zfdef [hq])
      fun i hi ↦ ((hop i hi).2 g (ZFSet.mem_sep.mpr ⟨hWX hg, hgQ i hi⟩)).mono
        fun y hy ↦ (ZFSet.mem_sep.mp hy).2
    exact ((ha g hg).and S.meas h).mono fun y hy ↦ ZFSet.mem_sep.mpr hy

private theorem Sys.inter2 {B C f : Z} (hB : B ∈ S.P.P) (hC : C ∈ S.P.P) (h1 : f ∈ B)
    (h2 : f ∈ C) : B ∩ C ∈ S.P.P := by
  obtain ⟨hBM, hBX, -, hu, ha⟩ := S.P_iff.mp hB
  obtain ⟨hCM, hCX, -, hu', ha'⟩ := S.P_iff.mp hC
  refine S.P_iff.mpr ⟨inter_mem hBM hCM, fun g hg ↦ hBX (ZFSet.mem_inter.mp hg).1,
    ⟨f, ZFSet.mem_inter.mpr ⟨h1, h2⟩⟩, fun g hg h hh hgh ↦ ?_, fun g hg ↦ ?_⟩
  · obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hg
    exact ZFSet.mem_inter.mpr ⟨hu g h1 h hh hgh, hu' g h2 h hh hgh⟩
  · obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hg
    exact ((ha g h1).and S.meas (ha' g h2)).mono fun y hy ↦ ZFSet.mem_inter.mpr hy

private theorem Sys.compat_iff {B C : Z} (hB : B ∈ S.P.P) (hC : C ∈ S.P.P) :
    S.P.Compat B C ↔ ∃ f, f ∈ B ∧ f ∈ C := by
  constructor
  · rintro ⟨r, hr, h1, h2⟩
    obtain ⟨-, -, ⟨f, hf⟩, -⟩ := S.P_iff.mp hr
    exact ⟨f, (S.le_iff.mp h1).2.2 hf, (S.le_iff.mp h2).2.2 hf⟩
  · rintro ⟨f, h1, h2⟩
    have h := S.inter2 hB hC h1 h2
    exact ⟨_, h, S.le_iff.mpr ⟨h, hB, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩,
      S.le_iff.mpr ⟨h, hC, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩⟩

/-- The union of the conditions below `W` which satisfy `Q`. -/
private def Un (P : ForcingPoset M) (Q : Z → Prop) (W : Z) : Z :=
  ZFSet.sep (fun f ↦ ∃ B ∈ P.P, P.Le B W ∧ Q B ∧ f ∈ B) W

/-- A property of conditions which is inherited by stronger ones and is local. -/
private structure Reg (P : ForcingPoset M) (Q : Z → Prop) : Prop where
  df : Definable1 M Q
  mono : ∀ B C, P.Le C B → Q B → Q C
  dense : ∀ B ∈ P.P, (∀ C ∈ P.P, P.Le C B → ∃ E ∈ P.P, P.Le E C ∧ Q E) → Q B

omit S in
private theorem mem_Un {P : ForcingPoset M} {Q : Z → Prop} {W f : Z} (hf : f ∈ W) :
    f ∈ Un P Q W ↔ ∃ B ∈ P.P, P.Le B W ∧ Q B ∧ f ∈ B := by
  rw [Un, ZFSet.mem_sep, and_iff_right hf]

private theorem Sys.Un_op {Q : Z → Prop} {W : Z} (hW : W ∈ S.P.P) :
    Op M κ R U T (Un S.P Q W) := by
  obtain ⟨hWM, hWX, -, hu, ha⟩ := S.P_iff.mp hW
  refine ⟨fun g hg h hh hgh ↦ ?_, fun g hg ↦ ?_⟩
  · obtain ⟨hg, B, hB, hBW, hQ, hgB⟩ := ZFSet.mem_sep.mp hg
    exact ZFSet.mem_sep.mpr ⟨hu g hg h hh hgh, B, hB, hBW, hQ,
      (S.P_iff.mp hB).2.2.2.1 g hgB h hh hgh⟩
  · obtain ⟨hg, B, hB, hBW, hQ, hgB⟩ := ZFSet.mem_sep.mp hg
    exact ((ha g hg).and S.meas ((S.P_iff.mp hB).2.2.2.2 g hgB)).mono fun y hy ↦
      ZFSet.mem_sep.mpr ⟨hy.1, B, hB, hBW, hQ, hy.2⟩

private theorem Sys.Un_mem {Q : Z → Prop} (hQ : Definable1 M Q) {W : Z} (hW : W ∈ M) :
    Un S.P Q W ∈ M := by
  have h1 := S.P.P_mem
  have h2 := definable_le S.P
  exact sep_mem_of_definable (by zfdef [h2, hQ]) hW

/-- A nonempty union of conditions with a local property has that property. -/
private theorem Sys.Un_cond {Q : Z → Prop} (hQ : Reg S.P Q) {W f : Z} (hW : W ∈ S.P.P)
    (hf : f ∈ Un S.P Q W) : Un S.P Q W ∈ S.P.P ∧ Q (Un S.P Q W) := by
  obtain ⟨hWM, hWX, -, hu, ha⟩ := S.P_iff.mp hW
  have h : Un S.P Q W ∈ S.P.P := S.P_iff.mpr
    ⟨S.Un_mem hQ.df hWM, fun g hg ↦ hWX (ZFSet.mem_sep.mp hg).1, ⟨f, hf⟩, S.Un_op hW⟩
  refine ⟨h, hQ.dense _ h fun C hC hCU ↦ ?_⟩
  obtain ⟨-, -, ⟨g, hg⟩, -⟩ := S.P_iff.mp hC
  obtain ⟨-, B, hB, hBW, hQB, hgB⟩ := ZFSet.mem_sep.mp ((S.le_iff.mp hCU).2.2 hg)
  have hi := S.inter2 hC hB hg hgB
  exact ⟨_, hi, S.le_iff.mpr ⟨hi, hC, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩,
    hQ.mono _ _ (S.le_iff.mpr ⟨hi, hB, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩) hQB⟩

/-- If almost all steps of `g` lie in the region of a local property, so does `g`. -/
private theorem Sys.back {Q : Z → Prop} (hQ : Reg S.P Q) {W g : Z} (hW : W ∈ S.P.P) (hg : g ∈ W)
    (h : AE U fun y ↦ act T R y g ∈ Un S.P Q W) : g ∈ Un S.P Q W := by
  obtain ⟨hWM, hWX, -, hu, ha⟩ := S.P_iff.mp hW
  have hO := S.Un_mem hQ.df hWM
  have hop := S.Un_op (Q := Q) hW
  have hgM := trans hWM hg
  obtain ⟨y₀, -, hy₀⟩ := S.meas.ex h
  obtain ⟨-, hQO⟩ := S.Un_cond hQ hW hy₀
  have hOP := (S.Un_cond hQ hW hy₀).1
  let O' := ZFSet.sep (fun h ↦ h ∈ Un S.P Q W ∨ g ⊆ h) W
  have hO' : O' ∈ S.P.P := by
    refine S.P_iff.mpr ⟨sep_mem_of_definable (by zfdef) hWM,
      fun g hg ↦ hWX (ZFSet.mem_sep.mp hg).1, ⟨g, ZFSet.mem_sep.mpr ⟨hg, .inr fun _ h ↦ h⟩⟩,
      fun k hk l hl hkl ↦ ?_, fun k hk ↦ ?_⟩
    · obtain ⟨hk, h | h⟩ := ZFSet.mem_sep.mp hk
      · exact ZFSet.mem_sep.mpr ⟨hu k hk l hl hkl, .inl (hop.1 k h l hl hkl)⟩
      · exact ZFSet.mem_sep.mpr ⟨hu k hk l hl hkl, .inr fun _ hz ↦ hkl (h hz)⟩
    · obtain ⟨hk, h' | h'⟩ := ZFSet.mem_sep.mp hk
      · exact ((ha k hk).and S.meas (hop.2 k h')).mono fun y hy ↦
          ZFSet.mem_sep.mpr ⟨hy.1, .inl hy.2⟩
      · refine ((ha k hk).and S.meas (S.meas.dom h)).mono fun y hy ↦
          ZFSet.mem_sep.mpr ⟨hy.1, .inl ?_⟩
        exact hop.1 _ hy.2.2 _ (hWX hy.1) (S.act_mono hy.2.1 (hWX hg) (hWX hk) h')
  refine ZFSet.mem_sep.mpr ⟨hg, O', hO', S.le_iff.mpr ⟨hO', hW, ZFSet.sep_subset⟩,
    hQ.dense _ hO' fun C hC hCO ↦ ?_, ZFSet.mem_sep.mpr ⟨hg, .inr fun _ h ↦ h⟩⟩
  have hmeet : ∃ k, k ∈ C ∧ k ∈ Un S.P Q W := by
    obtain ⟨-, hCX, ⟨k, hk⟩, hCu, hCa⟩ := S.P_iff.mp hC
    obtain ⟨hkW, h' | h'⟩ := ZFSet.mem_sep.mp ((S.le_iff.mp hCO).2.2 hk)
    · exact ⟨k, hk, h'⟩
    · obtain ⟨y, hy, h1, h2⟩ := S.meas.ex ((hCa k hk).and S.meas h)
      exact ⟨_, h1, hop.1 _ h2 _ (hCX h1) (S.act_mono hy (hWX hg) (hWX hkW) h')⟩
  obtain ⟨k, h1, h2⟩ := hmeet
  have hi := S.inter2 hC hOP h1 h2
  exact ⟨_, hi, S.le_iff.mpr ⟨hi, hC, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩,
    hQ.mono _ _ (S.le_iff.mpr ⟨hi, hOP, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩) hQO⟩

/-! ### Reachable functions -/

omit S in
private theorem fun_ext {g h : Z} (hg : IsFunction g) (hh : IsFunction h) (hd : dom g = dom h)
    (h' : ∀ a ∈ dom g, apply g a = apply h a) : g = h := by
  refine ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩
  · obtain ⟨a, b, rfl⟩ := hg.1 p hp
    have ha := mem_dom.mpr ⟨b, hp⟩
    rw [← apply_eq_of_mem hg hp, h' a ha]
    exact pair_apply_mem hh (hd ▸ ha)
  · obtain ⟨a, b, rfl⟩ := hh.1 p hp
    have ha : a ∈ dom g := hd ▸ mem_dom.mpr ⟨b, hp⟩
    rw [← apply_eq_of_mem hh hp, ← h' a ha]
    exact pair_apply_mem hg ha

/-- The functions with the domain of `f` which differ from `f` at fewer than `κ` places. -/
private def Reach (M : Set Z) [TransitiveModel M] (κ R f : Z) : Z :=
  ZFSet.sep (fun g ↦ dom g = dom f ∧
    Lt M κ (ZFSet.sep (fun a ↦ apply g a ≠ apply f a) (dom f))) (X M κ R)

omit S in
private theorem mem_Reach {f g : Z} : g ∈ Reach M κ R f ↔ g ∈ X M κ R ∧ dom g = dom f ∧
    Lt M κ (ZFSet.sep (fun a ↦ apply g a ≠ apply f a) (dom f)) := ZFSet.mem_sep

omit S in
private theorem X_M (hκ : κ ∈ M) (hR : R ∈ M) : X M κ R ∈ M := by
  have h1 := def_inj (M := M)
  have h2 := def_function (M := M)
  exact sep_mem_of_definable (by zfdef [h1, h2]) (powersetIn_mem hR)

omit S in
private theorem reach_M (hκ : κ ∈ M) (hR : R ∈ M) {f : Z} (hf : f ∈ M) : Reach M κ R f ∈ M := by
  have h1 := X_M hκ hR
  have h2 := def_inj (M := M)
  exact sep_mem_of_definable (by zfdef [h2]) h1

omit S in
private theorem _root_.TopologyByExample.Forcing.DefTerm.reach1532 (hκ : κ ∈ M) (hR : R ∈ M)
    {u : (ℕ → Z) → Z} (hu : DefTerm M u) : DefTerm M fun ρ ↦ Reach M κ R (u ρ) := by
  have h1 := X_M hκ hR
  have h2 := def_inj (M := M)
  exact DefTerm.app1 (F := Reach M κ R) (by unfold Reach; zfdef [h2])
    (fun f hf ↦ reach_M hκ hR hf) hu

macro_rules
| `(tactic| zfdef_const) =>
  `(tactic| with_reducible refine DefTerm.reach1532 (by assumption) (by assumption) ?_)

private theorem Sys.reach_M {f : Z} (hf : f ∈ M) : Reach M κ R f ∈ M :=
  TbeOp1532.reach_M S.kM S.RM hf

private theorem Sys.lt_empty : Lt M κ ∅ :=
  ⟨∅, S.kω ZFSet.omega_zero, hasInjectionIn_refl (empty_mem M)⟩

omit S in
private theorem lt_union' (hκ : κ ∈ M) (hr : IsRegularUncountableIn M κ) {a b : Z} (ha : a ∈ M)
    (hb : b ∈ M) (h : Lt M κ a) (h' : Lt M κ b) : Lt M κ (a ∪ b) := by
  have h2 : Lt M κ ({a, b} : Z) := ⟨ZFSet.omega, hr.2, isCountableIn_upair ha hb⟩
  have h2M : ({a, b} : Z) ∈ M := insert_mem ha (singleton_mem hb)
  have := hasInjectionIn_sUnion_lt_of_regular hκ hr.1 hr.2 h2M h2 (by
    intro x hx
    rcases ZFSet.mem_pair.mp hx with rfl | rfl <;> assumption)
  rwa [ZFSet.sUnion_pair] at this

private theorem Sys.lt_union {a b : Z} (ha : a ∈ M) (hb : b ∈ M) (h : Lt M κ a) (h' : Lt M κ b) :
    Lt M κ (a ∪ b) := lt_union' S.kM S.reg ha hb h h'

private theorem Sys.reach_self {f : Z} (hf : f ∈ X M κ R) : f ∈ Reach M κ R f := by
  refine mem_Reach.mpr ⟨hf, rfl, ?_⟩
  convert S.lt_empty
  ext a
  simp [ZFSet.mem_sep]

private theorem Sys.reach_act {f g y : Z} (hy : y ∈ Y) (hf : f ∈ M) (hg : g ∈ Reach M κ R f) :
    act T R y g ∈ Reach M κ R f := by
  obtain ⟨hgX, hd, hs⟩ := mem_Reach.mp hg
  have ha := S.act_mem hy hgX
  have hgM := trans S.XM hgX
  have haM := trans S.XM ha
  have hyM := trans S.meas.YM hy
  have hdM := dom_mem hf
  have h1 : ZFSet.sep (fun a ↦ apply g a ≠ apply f a) (dom f) ∈ M :=
    sep_mem_of_definable (by zfdef) hdM
  refine mem_Reach.mpr ⟨ha, (S.dom_act hy hgX).trans hd, (S.lt_union h1 hyM hs
    (S.small y hy)).sub S.kM (sep_mem_of_definable (by zfdef) hdM) (union_mem h1 hyM) ?_⟩
  intro a h
  obtain ⟨had, hne⟩ := ZFSet.mem_sep.mp h
  by_cases hay : a ∈ y
  · exact ZFSet.mem_union.mpr (.inr hay)
  · rw [S.apply_act hy hgX (hd ▸ had), S.fix y hy a _ (S.rel hgX (hd ▸ had)) hay] at hne
    exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr ⟨had, hne⟩))

private theorem Sys.reach_card {f : Z} (hf : f ∈ X M κ R) :
    HasInjectionIn M (Reach M κ R f) κ := by
  have hfM := trans S.XM hf
  have hkM := S.kM
  have hVM := S.VM
  have hff := (S.mem_X.mp hf).2.2.1
  have hR := S.reach_M hfM
  have hdM := dom_mem hfM
  have hB := prod_mem hdM hVM
  have hi := def_inj (M := M)
  let E := ZFSet.sep (fun s ↦ Lt M κ s) (powersetIn M (ZFSet.prod (dom f) V))
  have hE : E ∈ M := sep_mem_of_definable (by zfdef [hi]) (powersetIn_mem hB)
  have hEk : HasInjectionIn M E κ := small_subsets hkM S.reg S.funs hB
    (hasInjectionIn_prod_of_bounds hkM S.kc S.kω hdM hVM (S.mem_X.mp hf).2.2.2 S.Vk) hE
    (fun s hs ↦ ((mem_powersetIn hB).mp (ZFSet.mem_sep.mp hs).1).2)
    fun s hs ↦ (ZFSet.mem_sep.mp hs).2
  refine hasInjectionIn_trans hR hE hkM (hasInjectionIn_of_selector hR hE
    (P := fun g s ↦ (∀ z ∈ s, z ∈ g ∧ z ∉ f) ∧ ∀ z ∈ g, z ∉ f → z ∈ s) (by zfdef)
    (fun g hg ↦ ?_) ?_) hEk
  · obtain ⟨hgX, hd, hs⟩ := mem_Reach.mp hg
    have hgM := trans S.XM hgX
    have hgf := (S.mem_X.mp hgX).2.2.1
    have hsd := sdiff_mem hgM hfM
    have hdf : ZFSet.sep (fun a ↦ apply g a ≠ apply f a) (dom f) ∈ M :=
      sep_mem_of_definable (by zfdef) hdM
    refine ⟨g \ f, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hB).mpr ⟨hsd, fun z hz ↦ ?_⟩, ?_⟩,
      fun z hz ↦ ZFSet.mem_sdiff.mp hz, fun z hz h ↦ ZFSet.mem_sdiff.mpr ⟨hz, h⟩⟩
    · have hz := (ZFSet.mem_sdiff.mp hz).1
      obtain ⟨a, b, rfl⟩ := hgf.1 z hz
      exact ZFSet.pair_mem_prod.mpr ⟨hd ▸ mem_dom.mpr ⟨b, hz⟩,
        (ZFSet.pair_mem_prod.mp (S.RDV ((S.mem_X.mp hgX).2.1 hz))).2⟩
    · refine hs.of_inj hkM hsd hdf (hasInjectionIn_of_selector hsd hdf
        (P := fun z a ↦ z = ZFSet.pair a (apply g a)) (by zfdef) (fun z hz ↦ ?_)
        fun z _ z' _ a _ h h' ↦ h.trans h'.symm)
      obtain ⟨hz, hzf⟩ := ZFSet.mem_sdiff.mp hz
      obtain ⟨a, b, rfl⟩ := hgf.1 z hz
      have ha : a ∈ dom f := hd ▸ mem_dom.mpr ⟨b, hz⟩
      have hb := apply_eq_of_mem hgf hz
      exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, fun h ↦ hzf (hb ▸ h ▸ pair_apply_mem hff ha)⟩, by rw [hb]⟩
  · have key {g g' s : Z} (hg : g ∈ Reach M κ R f) (hg' : g' ∈ Reach M κ R f)
        (h1 : ∀ z ∈ g, z ∉ f → z ∈ s) (h2 : ∀ z ∈ s, z ∈ g' ∧ z ∉ f)
        (h3 : ∀ z ∈ g', z ∉ f → z ∈ s) (h4 : ∀ z ∈ s, z ∈ g ∧ z ∉ f) : g = g' := by
      obtain ⟨hgX, hd, -⟩ := mem_Reach.mp hg
      obtain ⟨hgX', hd', -⟩ := mem_Reach.mp hg'
      have hgf := (S.mem_X.mp hgX).2.2.1
      have hgf' := (S.mem_X.mp hgX').2.2.1
      refine fun_ext hgf hgf' (hd.trans hd'.symm) fun a ha ↦ ?_
      have hp := pair_apply_mem hgf ha
      have hp' := pair_apply_mem hgf' (hd' ▸ hd ▸ ha)
      by_cases h : ZFSet.pair a (apply g a) ∈ f
      · by_cases h' : ZFSet.pair a (apply g' a) ∈ f
        · exact hff.2 _ _ _ h h'
        · exact hgf.2 _ _ _ hp (h4 _ (h3 _ hp' h')).1
      · exact hgf'.2 _ _ _ (h2 _ (h1 _ hp h)).1 hp'
    exact fun g hg g' hg' s _ h h' ↦ key hg hg' h.2 h'.1 h'.2 h.1

/-! ### Fusion -/

/-- The function `g`, extended by the part of `p` outside `d`. -/
private abbrev ov (g d p : Z) : Z :=
  g ∪ ZFSet.sep (fun z ↦ ∀ a ∈ d, ∀ b ∈ ran p, z ≠ ZFSet.pair a b) p

omit S in
private theorem mem_ov {g d p a b : Z} :
    ZFSet.pair a b ∈ ov g d p ↔ ZFSet.pair a b ∈ g ∨ ZFSet.pair a b ∈ p ∧ a ∉ d := by
  rw [ZFSet.mem_union, ZFSet.mem_sep]
  refine or_congr_right (and_congr_right fun h ↦ ⟨fun h' ha ↦ h' a ha b (mem_ran.mpr ⟨a, h⟩) rfl,
    fun h' c hc e _ he ↦ h' ?_⟩)
  rwa [(ZFSet.pair_inj.mp he).1]

private theorem Sys.ov_X {g p : Z} (hg : g ∈ X M κ R) (hp : p ∈ X M κ R) :
    ov g (dom g) p ∈ X M κ R := by
  obtain ⟨hgM, hgR, hgf, hgc⟩ := S.mem_X.mp hg
  obtain ⟨hpM, hpR, hpf, hpc⟩ := S.mem_X.mp hp
  have hdM := dom_mem hgM
  have hdM' := dom_mem hpM
  have ho : ov g (dom g) p ∈ M := union_mem hgM (sep_mem_of_definable (by zfdef) hpM)
  refine S.mem_X.mpr ⟨ho, fun z hz ↦ ?_, ⟨fun z hz ↦ ?_, fun a b b' h h' ↦ ?_⟩, ?_⟩
  · exact (ZFSet.mem_union.mp hz).elim (hgR ·) fun h ↦ hpR (ZFSet.mem_sep.mp h).1
  · exact (ZFSet.mem_union.mp hz).elim (hgf.1 z ·) fun h ↦ hpf.1 z (ZFSet.mem_sep.mp h).1
  · rcases mem_ov.mp h with h | ⟨h, hn⟩ <;> rcases mem_ov.mp h' with h' | ⟨h', hn'⟩
    · exact hgf.2 _ _ _ h h'
    · exact (hn' (mem_dom.mpr ⟨_, h⟩)).elim
    · exact (hn (mem_dom.mpr ⟨_, h'⟩)).elim
    · exact hpf.2 _ _ _ h h'
  · refine hasInjectionIn_trans (dom_mem ho) (union_mem hdM hdM') S.kM (hasInjectionIn_of_subset
      (dom_mem ho) fun a ha ↦ ?_) (hasInjectionIn_union_of_card S.kM S.kc S.kω hdM hdM' hgc hpc)
    obtain ⟨b, hb⟩ := mem_dom.mp ha
    exact ZFSet.mem_union.mpr ((mem_ov.mp hb).imp (fun h ↦ mem_dom.mpr ⟨b, h⟩)
      fun h ↦ mem_dom.mpr ⟨b, h.1⟩)

omit S in
private theorem ov_mono {g d p r : Z} (hp : IsFunction p) (hg : IsFunction g) (h : p ⊆ r) :
    ov g d p ⊆ ov g d r := by
  intro z hz
  obtain ⟨a, b, rfl⟩ : ∃ a b, z = ZFSet.pair a b :=
    (ZFSet.mem_union.mp hz).elim (hg.1 z ·) fun h ↦ hp.1 z (ZFSet.mem_sep.mp h).1
  exact mem_ov.mpr ((mem_ov.mp hz).imp_right fun h' ↦ ⟨h h'.1, h'.2⟩)

omit S in
private theorem ov_subset {g d p r : Z} (hp : IsFunction p) (hg : IsFunction g) (h : g ⊆ r)
    (h' : ∀ a b, ZFSet.pair a b ∈ p → a ∉ d → ZFSet.pair a b ∈ r) : ov g d p ⊆ r := by
  intro z hz
  obtain ⟨a, b, rfl⟩ : ∃ a b, z = ZFSet.pair a b :=
    (ZFSet.mem_union.mp hz).elim (hg.1 z ·) fun h ↦ hp.1 z (ZFSet.mem_sep.mp h).1
  exact (mem_ov.mp hz).elim (h ·) fun hz ↦ h' a b hz.1 hz.2

/-- A definable family of sets of functions closed under extension. -/
private structure Fam (M : Set Z) [TransitiveModel M] (κ R I : Z) (O : Z → Z → Prop) : Prop where
  IM : I ∈ M
  card : HasInjectionIn M I κ
  df : Definable2 M O
  up : ∀ i ∈ I, ∀ g ∈ X M κ R, ∀ h ∈ X M κ R, g ⊆ h → O i g → O i h

/-- The function `p` decides, for the reachable changes of `u`, whether they have extensions in
the members of the family. -/
private abbrev Dec1 (M : Set Z) [TransitiveModel M] (κ R I : Z) (O : Z → Z → Prop) (u p : Z) :
    Prop :=
  ∀ g ∈ Reach M κ R u, ∀ i ∈ I, (∃ h ∈ X M κ R, ov g (dom u) p ⊆ h ∧ O i h) →
    O i (ov g (dom u) p)

private theorem Sys.one_step {I : Z} {O : Z → Z → Prop} (F : Fam M κ R I O) {u : Z}
    (hu : u ∈ X M κ R) : ∃ p ∈ X M κ R, u ⊆ p ∧ Dec1 M κ R I O u p := by
  rcases ZFSet.eq_empty_or_nonempty I with rfl | ⟨i₀, hi₀⟩
  · exact ⟨u, hu, fun _ h ↦ h, fun _ _ i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
  have hkM := S.kM
  have huM := trans S.XM hu
  have huf := (S.mem_X.mp hu).2.2.1
  have hR := S.reach_M huM
  have hJ := prod_mem hR F.IM
  have hIM := F.IM
  have hO := F.df
  obtain ⟨q, hq, hqf, hqs⟩ := hasSurjectionIn_of_hasInjectionIn hJ hkM
    (ZFSet.pair_mem_prod.mpr ⟨S.reach_self hu, hi₀⟩)
    (hasInjectionIn_prod_of_bounds hkM S.kc S.kω hR hIM (S.reach_card hu) F.card)
  let Q := ForcingPoset.ofExtension S.XM S.empty_X
  have hle {p r : Z} : Q.Le p r ↔ p ∈ X M κ R ∧ r ∈ X M κ R ∧ r ⊆ p := ForcingPoset.ofExtension_le
  have hdist : Distributive Q κ := (ClosedBelow.of_partial_functions (P := Q) (D := R) hkM S.kc
    S.kω S.mem_X hle).distributive (cardSuccIn_mem hkM) (isOrdinal_cardSuccIn hkM)
      (mem_cardSuccIn_of_isOrdinal hkM S.kc.1)
  have hov {g p : Z} (hg : g ∈ Reach M κ R u) (hp : p ∈ X M κ R) :
      ov g (dom u) p ∈ X M κ R := by
    obtain ⟨hg, hd, -⟩ := mem_Reach.mp hg
    exact hd ▸ S.ov_X hg hp
  have hgf {g : Z} (hg : g ∈ Reach M κ R u) : IsFunction g :=
    (S.mem_X.mp (mem_Reach.mp hg).1).2.2.1
  obtain ⟨p, hp, hpu, hd⟩ := hdist (fun ξ p ↦ u ⊆ p ∧ ∃ g ∈ Reach M κ R u, ∃ i ∈ I,
      apply q ξ = ZFSet.pair g i ∧ O i (ov g (dom u) p)) (by zfdef [hO])
    (fun ξ _ p hp r hr hrp ⟨h1, g, hg, i, hi, he, h2⟩ ↦
      ⟨fun _ h ↦ (hle.mp hrp).2.2 (h1 h), g, hg, i, hi, he, F.up i hi _ (hov hg hp) _ (hov hg hr)
        (ov_mono (S.mem_X.mp hp).2.2.1 (hgf hg) (hle.mp hrp).2.2) h2⟩) u hu
  have hup := (hle.mp hpu).2.2
  have hpf := (S.mem_X.mp hp).2.2.1
  refine ⟨p, hp, hup, fun g hg i hi ⟨h, hh, hgh, hOh⟩ ↦ ?_⟩
  obtain ⟨ξ, hξ, he⟩ := hqs _ (ZFSet.pair_mem_prod.mpr ⟨hg, hi⟩)
  have he := apply_eq_of_mem (isFunction_of_isFunc hqf) he
  have hhf := (S.mem_X.mp hh).2.2.1
  rcases hd ξ hξ with ⟨-, g', -, i', -, he', h'⟩ | h'
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans he')
    exact h'
  · exfalso
    have hr := S.ov_X hu hh
    refine h' _ hr (hle.mpr ⟨hr, hp, fun z hz ↦ ?_⟩) ⟨fun z hz ↦ ZFSet.mem_union.mpr (.inl hz),
      g, hg, i, hi, he, F.up i hi h hh _ (hov hg hr) (fun z hz ↦ ?_) hOh⟩
    · obtain ⟨a, b, rfl⟩ := hpf.1 z hz
      by_cases ha : a ∈ dom u
      · refine mem_ov.mpr (.inl ?_)
        obtain ⟨c, hc⟩ := mem_dom.mp ha
        rwa [hpf.2 _ _ _ hz (hup hc)]
      · exact mem_ov.mpr (.inr ⟨hgh (mem_ov.mpr (.inr ⟨hz, ha⟩)), ha⟩)
    · obtain ⟨a, b, rfl⟩ := hhf.1 z hz
      by_cases ha : a ∈ dom u
      · refine mem_ov.mpr (.inl ?_)
        obtain ⟨c, hc⟩ := mem_dom.mp ((mem_Reach.mp hg).2.1 ▸ ha)
        rwa [hhf.2 _ _ _ hz (hgh (mem_ov.mpr (.inl hc)))]
      · exact mem_ov.mpr (.inr ⟨mem_ov.mpr (.inr ⟨hz, ha⟩), ha⟩)

/-- The union of a chain of at most `κ` functions. -/
private theorem Sys.chain_X {A : Z} (hA : A ∈ M) (hAX : A ⊆ X M κ R) (hc : HasInjectionIn M A κ)
    (ht : ∀ p ∈ A, ∀ q ∈ A, p ⊆ q ∨ q ⊆ p) : ZFSet.sUnion A ∈ X M κ R := by
  have h {p : Z} (hp : p ∈ A) := S.mem_X.mp (hAX hp)
  refine S.mem_X.mpr ⟨sUnion_mem hA, fun z hz ↦ ?_, isFunction_sUnion (fun p hp ↦ (h hp).2.2.1) ht,
    hasInjectionIn_dom_sUnion S.kM S.kc S.kω hA hc fun p hp ↦ (h hp).2.2.2⟩
  obtain ⟨p, hp, hz⟩ := ZFSet.mem_sUnion.mp hz
  exact (h hp).2.1 hz

/-- Every function has an extension `p` such that a reachable change of `p` with an extension in a
member of the family lies in this member. -/
private theorem Sys.fusion {I : Z} {O : Z → Z → Prop} (F : Fam M κ R I O) {f : Z}
    (hf : f ∈ X M κ R) : ∃ p ∈ X M κ R, f ⊆ p ∧ ∀ g ∈ Reach M κ R p, ∀ i ∈ I,
      (∃ h ∈ X M κ R, g ⊆ h ∧ O i h) → O i g := by
  have hkM := S.kM
  have hXM := S.XM
  have hfM := trans hXM hf
  have hRM := S.RM
  have hIM := F.IM
  have hO := F.df
  have hko := S.kc.1
  let Step (α r y : Z) := (∀ β ∈ α, apply r β ⊆ y) ∧ f ⊆ y ∧
    Dec1 M κ R I O (ZFSet.sUnion (insert f (ran r))) y
  have hrc {α r : Z} (hα : α ⊆ κ) (hαM : α ∈ M) (hr : r ∈ M) (hrf : ZFSet.IsFunc α (X M κ R) r)
      (h1 : ∀ β ∈ α, f ⊆ apply r β) (h2 : ∀ β ∈ α, ∀ γ ∈ β, γ ∈ α → apply r γ ⊆ apply r β) :
      ZFSet.sUnion (insert f (ran r)) ∈ X M κ R := by
    have hrF := isFunction_of_isFunc hrf
    have hd := dom_eq_of_isFunc hrf
    have hrr := ran_mem hr
    refine S.chain_X (insert_mem hfM hrr) ?_ ?_ ?_
    · intro p hp
      rcases ZFSet.mem_insert_iff.mp hp with rfl | hp
      · exact hf
      · exact ran_subset_of_isFunc hrf hp
    · refine hasInjectionIn_insert_of_infinite hkM (hasInjectionIn_of_subset omega_mem S.kω) hrr hfM
        (hasInjectionIn_trans hrr hαM hkM (hasInjectionIn_ran_of_func hαM hr hrf)
          (hasInjectionIn_of_subset hαM hα))
    · intro p hp q hq
      rcases ZFSet.mem_insert_iff.mp hp with he | hp <;>
        rcases ZFSet.mem_insert_iff.mp hq with he' | hq
      · exact .inl (he.trans he'.symm ▸ fun _ h ↦ h)
      · obtain ⟨β, hβ, rfl⟩ := (mem_ran_iff hrF).mp hq
        exact .inl (he ▸ h1 β (hd ▸ hβ))
      · obtain ⟨β, hβ, rfl⟩ := (mem_ran_iff hrF).mp hp
        exact .inr (he' ▸ h1 β (hd ▸ hβ))
      · obtain ⟨β, hβ, rfl⟩ := (mem_ran_iff hrF).mp hp
        obtain ⟨γ, hγ, rfl⟩ := (mem_ran_iff hrF).mp hq
        rw [hd] at hβ hγ
        rcases (hko.mem (hα hβ)).mem_trichotomous (hko.mem (hα hγ)) with h | rfl | h
        · exact .inl (h2 γ hγ β h hβ)
        · exact .inl fun _ h ↦ h
        · exact .inr (h2 β hβ γ h hγ)
  have hsub {r β : Z} (hr : IsFunction r) (hβ : β ∈ dom r) : apply r β ⊆ ZFSet.sUnion
      (insert f (ran r)) := fun z hz ↦ ZFSet.mem_sUnion.mpr
    ⟨_, ZFSet.mem_insert_iff.mpr (.inr ((mem_ran_iff hr).mpr ⟨β, hβ, rfl⟩)), hz⟩
  obtain ⟨s, hs, hst⟩ := exists_ord_seq_of_step hkM hko hXM hf (Step := Step) (by zfdef [hO])
    fun α hα r hr hrf hrs ↦ by
      have hrF := isFunction_of_isFunc hrf
      have hd := dom_eq_of_isFunc hrf
      have hu := hrc (hko.isTransitive _ hα) (trans hkM hα) hr hrf (fun β hβ ↦ (hrs β hβ).2.1)
        fun β hβ γ hγ hγα ↦ by
          have := (hrs β hβ).1 γ hγ
          rwa [apply_restrict hrF (hd ▸ hγα) hγ] at this
      obtain ⟨p, hp, hup, h⟩ := S.one_step F hu
      exact ⟨p, hp, fun β hβ _ hz ↦ hup (hsub hrF (hd ▸ hβ) hz), fun z hz ↦ hup
        (ZFSet.mem_sUnion.mpr ⟨f, ZFSet.mem_insert _ _, hz⟩), h⟩
  obtain ⟨hsM, hsf⟩ := (mem_funsIn hkM hXM).mp hs
  have hsF := isFunction_of_isFunc hsf
  have hd := dom_eq_of_isFunc hsf
  have hmono (β : Z) (hβ : β ∈ κ) (γ : Z) (hγ : γ ∈ β) : apply s γ ⊆ apply s β := by
    have := (hst β hβ).1 γ hγ
    rwa [apply_restrict hsF (hd ▸ hko.isTransitive _ hβ hγ) hγ] at this
  have hpX := hrc (fun _ h ↦ h) hkM hsM hsf (fun β hβ ↦ (hst β hβ).2.1)
    fun β hβ γ hγ _ ↦ hmono β hβ γ hγ
  refine ⟨_, hpX, fun z hz ↦ ZFSet.mem_sUnion.mpr ⟨f, ZFSet.mem_insert _ _, hz⟩, ?_⟩
  set p := ZFSet.sUnion (insert f (ran s)) with hpd
  have hpM := trans hXM hpX
  have hpf := (S.mem_X.mp hpX).2.2.1
  intro g hg i hi ⟨h, hh, hgh, hOh⟩
  obtain ⟨hgX, hgd, hgs⟩ := mem_Reach.mp hg
  have hgM := trans hXM hgX
  have hgf := (S.mem_X.mp hgX).2.2.1
  have hdM := dom_mem hpM
  have hEM : ZFSet.sep (fun a ↦ apply g a ≠ apply p a) (dom p) ∈ M :=
    sep_mem_of_definable (by zfdef) hdM
  have h0 := S.kω ZFSet.omega_zero
  -- the changes lie in the domain of an earlier function
  obtain ⟨β, hβ, hE⟩ := exists_bound_of_regular hkM S.reg hEM hgs
    (R := fun a γ ↦ a ∈ dom (apply s γ)) (by zfdef) fun a ha ↦ by
      obtain ⟨b, hb⟩ := mem_dom.mp (ZFSet.mem_sep.mp ha).1
      obtain ⟨q, hq, hb⟩ := ZFSet.mem_sUnion.mp hb
      rcases ZFSet.mem_insert_iff.mp hq with he | hq
      · exact ⟨∅, h0, mem_dom.mpr ⟨b, (hst ∅ h0).2.1 (he ▸ hb)⟩⟩
      · obtain ⟨γ, hγ, rfl⟩ := (mem_ran_iff hsF).mp hq
        exact ⟨γ, hd ▸ hγ, mem_dom.mpr ⟨b, hb⟩⟩
  obtain ⟨-, -, hD⟩ := hst β hβ
  have hrs := restrict_mem hsM (trans hkM hβ)
  have hrsf : ZFSet.IsFunc β (X M κ R) (restrict s β) :=
    isFunc_restrict_of_subset hsf (hko.isTransitive _ hβ)
  have hrsF := isFunction_of_isFunc hrsf
  have hrsd := dom_eq_of_isFunc hrsf
  have hval {γ : Z} (hγ : γ ∈ β) : apply (restrict s β) γ = apply s γ :=
    apply_restrict hsF (hd ▸ hko.isTransitive _ hβ hγ) hγ
  set u := ZFSet.sUnion (insert f (ran (restrict s β))) with hud
  have huX : u ∈ X M κ R := hrc (hko.isTransitive _ hβ) (trans hkM hβ) hrs hrsf
    (fun γ hγ ↦ hval hγ ▸ (hst γ (hko.isTransitive _ hβ hγ)).2.1) fun γ hγ δ hδ hδβ ↦ by
      rw [hval hγ, hval hδβ]
      exact hmono γ (hko.isTransitive _ hβ hγ) δ hδ
  have hup : u ⊆ p := by
    intro z hz
    obtain ⟨q, hq, hz⟩ := ZFSet.mem_sUnion.mp hz
    rcases ZFSet.mem_insert_iff.mp hq with he | hq
    · exact ZFSet.mem_sUnion.mpr ⟨f, ZFSet.mem_insert _ _, he ▸ hz⟩
    · obtain ⟨γ, hγ, rfl⟩ := (mem_ran_iff hrsF).mp hq
      rw [hrsd] at hγ
      exact hsub hsF (hd ▸ hko.isTransitive _ hβ hγ) (hval hγ ▸ hz)
  have hEu : ∀ a ∈ dom p, apply g a ≠ apply p a → a ∈ dom u := by
    intro a ha hne
    obtain ⟨γ, hγ, hag⟩ := hE a (ZFSet.mem_sep.mpr ⟨ha, hne⟩)
    have := hsub hrsF (hrsd.symm ▸ hγ)
    rw [hval hγ] at this
    exact dom_mono this hag
  have huM := trans hXM huX
  have huf := (S.mem_X.mp huX).2.2.1
  have hduM := dom_mem huM
  have hdu : dom u ⊆ dom p := dom_mono hup
  have hg'd : dom (restrict g (dom u)) = dom u := by
    rw [dom_restrict, hgd]
    ext a
    rw [ZFSet.mem_inter]
    exact ⟨fun h ↦ h.2, fun h ↦ ⟨hdu h, h⟩⟩
  have hg'M := restrict_mem hgM hduM
  have hg'f := isFunction_restrict (a := dom u) hgf
  have hg's : restrict g (dom u) ⊆ g := fun _ h ↦ (mem_restrict.mp h).1
  have hg' : restrict g (dom u) ∈ Reach M κ R u := by
    refine mem_Reach.mpr ⟨S.mem_X.mpr ⟨hg'M, fun _ h ↦ (S.mem_X.mp hgX).2.1 (hg's h), hg'f, ?_⟩,
      hg'd, hgs.sub hkM (sep_mem_of_definable (by zfdef) hduM) hEM fun a ha ↦ ?_⟩
    · rw [hg'd]
      exact (S.mem_X.mp huX).2.2.2
    · obtain ⟨ha, hne⟩ := ZFSet.mem_sep.mp ha
      refine ZFSet.mem_sep.mpr ⟨hdu ha, ?_⟩
      rwa [apply_restrict hgf (hgd ▸ hdu ha) ha, ← apply_of_subset huf hpf hup ha] at hne
  have hsβ : apply s β ∈ X M κ R := apply_mem_codomain hsf hβ
  have hsβp : apply s β ⊆ p := hsub hsF (hd ▸ hβ)
  have hog : ov (restrict g (dom u)) (dom u) (apply s β) ⊆ g := by
    refine ov_subset (S.mem_X.mp hsβ).2.2.1 hg'f hg's fun a b hab ha ↦ ?_
    have hap : a ∈ dom p := mem_dom.mpr ⟨b, hsβp hab⟩
    have := by_contra fun h ↦ ha (hEu a hap h)
    rw [← apply_eq_of_mem hpf (hsβp hab), ← this]
    exact pair_apply_mem hgf (hgd ▸ hap)
  have hoX : ov (restrict g (dom u)) (dom u) (apply s β) ∈ X M κ R := by
    have := S.ov_X (mem_Reach.mp hg').1 hsβ
    rwa [hg'd] at this
  exact F.up i hi _ hoX _ hgX hog (hD _ hg' i hi ⟨h, hh, fun _ hz ↦ hgh (hog hz), hOh⟩)

/-! ### Small functions -/

omit S in
/-- The conditions which decide the members of a set in the extension, as local properties. -/
private theorem regions (M : CTM.{0}) (P : ForcingPoset M.carrier) {G : Set Z}
    (hG : IsGeneric P G) {A E : Z} (hE : E ∈ M.carrier) (hA : A ∈ (M.extend P hG).carrier) :
    ∃ Q : Z → Z → Prop, Definable2 M.carrier Q ∧ (∀ z ∈ E, Reg P (Q z)) ∧
      ∀ z ∈ E, z ∈ A ↔ ∃ B ∈ G, Q z B := by
  obtain ⟨F, hF, hm, ht⟩ := exists_decisions M P hG hA hE
  have h1 := P.P_mem
  have h2 := definable_le P
  let Q (z B : Z) := B ∈ P.P ∧ ∀ C ∈ P.P, P.Le C B → ∃ D ∈ P.P, P.Le D C ∧ ZFSet.pair D z ∈ F
  have hQ : Definable2 M.carrier Q := by zfdef [h2]
  refine ⟨Q, hQ, fun z hz ↦ ?_, fun z hz ↦ (ht z hz).trans ⟨?_, ?_⟩⟩
  · have hzM := trans hE hz
    refine ⟨by zfdef [h2], fun B C hCB hB ↦ ⟨hCB.mem_left, fun D hD hDC ↦
      hB.2 D hD (hDC.trans hCB)⟩, fun B hB h ↦ ⟨hB, fun C hC hCB ↦ ?_⟩⟩
    obtain ⟨D, hD, hDC, hQD⟩ := h C hC hCB
    obtain ⟨D', hD', hDD, h⟩ := hQD.2 D hD (.refl hD)
    exact ⟨D', hD', hDD.trans hDC, h⟩
  · rintro ⟨B, hB, h⟩
    exact ⟨B, hB, hG.subset hB, fun C hC hCB ↦ ⟨C, hC, .refl hC, hm _ _ _ hCB h⟩⟩
  · rintro ⟨B, hB, h⟩
    have hzM := trans hE hz
    obtain ⟨C, hC, h, -⟩ := hG.meets_definable_denseBelow hB
      (Q := fun D ↦ ZFSet.pair D z ∈ F) (by zfdef) fun C hC hCB ↦ h.2 C hC hCB
    exact ⟨C, hC, h⟩

omit S in
private theorem def_Un {P : ForcingPoset M} {Q : Z → Z → Prop} (hQ : Definable2 M Q) {W : Z}
    (hW : W ∈ M) : Definable2 M fun z g ↦ g ∈ Un P (Q z) W := by
  have h1 := P.P_mem
  have h2 := definable_le P
  unfold Un
  zfdef [h2, hQ]

private theorem Sys.fam {Q : Z → Z → Prop} (hQ : Definable2 M Q) {W I : Z} (hW : W ∈ S.P.P)
    (hI : I ∈ M) (hIk : HasInjectionIn M I κ) :
    Fam M κ R I fun z g ↦ g ∈ Un S.P (Q z) W :=
  ⟨hI, hIk, def_Un hQ (trans S.P.P_mem hW), fun _ _ g _ h hh hgh hg ↦ (S.Un_op hW).1 g hg h hh hgh⟩

/-- The extensions of a set of functions which is closed under steps form a condition. -/
private theorem Sys.gen_C {W N : Z} (hW : W ∈ S.P.P) (hN : N ∈ M) (hNW : N ⊆ W) {g₀ : Z}
    (h₀ : g₀ ∈ N) (hs : ∀ g ∈ N, AE U fun y ↦ act T R y g ∈ N) :
    ZFSet.sep (fun h ↦ ∃ g ∈ N, g ⊆ h) W ∈ S.P.P := by
  obtain ⟨hWM, hWX, -, hu, ha⟩ := S.P_iff.mp hW
  refine S.P_iff.mpr ⟨sep_mem_of_definable (by zfdef) hWM, fun g hg ↦ hWX (ZFSet.mem_sep.mp hg).1,
    ⟨g₀, ZFSet.mem_sep.mpr ⟨hNW h₀, g₀, h₀, fun _ h ↦ h⟩⟩, fun h hh k hk hhk ↦ ?_, fun h hh ↦ ?_⟩
  · obtain ⟨hh, g, hg, hgh⟩ := ZFSet.mem_sep.mp hh
    exact ZFSet.mem_sep.mpr ⟨hu h hh k hk hhk, g, hg, fun _ hz ↦ hhk (hgh hz)⟩
  · obtain ⟨hh, g, hg, hgh⟩ := ZFSet.mem_sep.mp hh
    exact ((ha h hh).and S.meas (S.meas.dom (hs g hg))).mono fun y hy ↦ ZFSet.mem_sep.mpr
      ⟨hy.1, _, hy.2.2, S.act_mono hy.2.1 (hWX (hNW hg)) (hWX hh) hgh⟩

end System

section Extension

variable {M : CTM.{0}} {κ D V R Y U T : Z} (S : Sys M.carrier κ D V R Y U T)
include S

/-- The forcing adds no functions between sets of size less than `κ`. -/
private theorem Sys.no_new {G : Set Z} (hG : IsGeneric S.P G) {A C e : Z} (hA : A ∈ M.carrier)
    (hC : C ∈ M.carrier) (hAk : Lt M.carrier κ A) (hCk : Lt M.carrier κ C)
    (he : e ∈ (M.extend S.P hG).carrier) (hef : ZFSet.IsFunc A C e) : e ∈ M.carrier := by
  have hkM := S.kM
  have hRM := S.RM
  have hTM := S.TM
  have hPM := S.P.P_mem
  have hle := definable_le S.P
  have hE := prod_mem hA hC
  obtain ⟨Q, hQ, hQr, hQt⟩ := regions M S.P hG hE he
  have hz {a c : Z} (ha : a ∈ A) (hc : c ∈ C) := ZFSet.pair_mem_prod.mpr ⟨ha, hc⟩
  -- a condition below which the values are decided densely
  obtain ⟨W, hWG, -, hW⟩ := hG.exists_decides hG.one_mem (Q := fun r ↦ ∃ a ∈ A, ∀ c ∈ C,
    ∀ r' ∈ S.P.P, S.P.Le r' r → ¬ Q (ZFSet.pair a c) r') (by zfdef [hle, hQ])
  have hW : ∀ r ∈ S.P.P, S.P.Le r W → ∀ a ∈ A, ∃ c ∈ C, ∃ r' ∈ S.P.P, S.P.Le r' r ∧
      Q (ZFSet.pair a c) r' := by
    rcases hW with ⟨a, ha, h⟩ | h
    · exfalso
      obtain ⟨c, hc, -⟩ := hef.2 a ha
      obtain ⟨B, hB, hQB⟩ := (hQt _ (hef.1 hc)).mp hc
      obtain ⟨r, hr, h1, h2⟩ := hG.directed hWG hB
      exact h c (ZFSet.pair_mem_prod.mp (hef.1 hc)).2 r (hG.subset hr) h1
        ((hQr _ (hef.1 hc)).mono _ _ h2 hQB)
    · intro r hr hrW a ha
      by_contra! hn
      exact h r hr hrW ⟨a, ha, hn⟩
  have hWP := hG.subset hWG
  have hWM := trans hPM hWP
  have hUn := def_Un (P := S.P) hQ hWM
  -- below it a condition decides all values
  obtain ⟨B, hB, ⟨c, hc, h⟩, -⟩ := hG.meets_definable_denseBelow hWG
    (Q := fun B ↦ ∃ c ∈ funsIn M.carrier A C, ∀ a ∈ A, Q (ZFSet.pair a (apply c a)) B)
    (by zfdef [hQ]) fun B hBP hBW ↦ by
      obtain ⟨hBM, hBX, ⟨f, hf⟩, hBu, hBa⟩ := S.P_iff.mp hBP
      have hBW' := (S.le_iff.mp hBW).2.2
      obtain ⟨hAκ, hCκ⟩ : HasInjectionIn M.carrier A κ ∧ HasInjectionIn M.carrier C κ := by
        constructor
        · obtain ⟨γ, hγ, h⟩ := hAk
          exact hasInjectionIn_trans hA (trans hkM hγ) hkM h
            (hasInjectionIn_of_subset (trans hkM hγ) (S.kc.1.isTransitive _ hγ))
        · obtain ⟨γ, hγ, h⟩ := hCk
          exact hasInjectionIn_trans hC (trans hkM hγ) hkM h
            (hasInjectionIn_of_subset (trans hkM hγ) (S.kc.1.isTransitive _ hγ))
      obtain ⟨p, hpX, hfp, hp⟩ := S.fusion (S.fam hQ hWP hE
        (hasInjectionIn_prod_of_bounds hkM S.kc S.kω hA hC hAκ hCκ)) (hBX hf)
      have hpB := hBu f hf p hpX hfp
      have hpM := trans hBM hpB
      have hRp := S.reach_M hpM
      have key (a : Z) (ha : a ∈ A) : ∃ c ∈ C, p ∈ Un S.P (Q (ZFSet.pair a c)) W := by
        by_contra! hn
        have haM := trans hA ha
        let N := ZFSet.sep (fun g ↦ g ∈ B ∧ ∀ c ∈ C, g ∉ Un S.P (Q (ZFSet.pair a c)) W)
          (Reach M.carrier κ R p)
        have hN : N ∈ M.carrier := sep_mem_of_definable (by zfdef [hUn]) hRp
        have hNB : N ⊆ B := fun g hg ↦ (ZFSet.mem_sep.mp hg).2.1
        have hB' := S.gen_C hBP hN hNB
          (ZFSet.mem_sep.mpr ⟨S.reach_self hpX, hpB, hn⟩) fun g hg ↦ by
            obtain ⟨hgR, hgB, hgn⟩ := ZFSet.mem_sep.mp hg
            have hgM := trans hBM hgB
            have h1 := S.meas.forall_lt hC hCk
              (P := fun c y ↦ act T R y g ∉ Un S.P (Q (ZFSet.pair a c)) W) (by zfdef [hUn])
              fun c hc ↦ by
                have hcM := trans hC hc
                exact (S.meas.or (P := fun y ↦ act T R y g ∈ Un S.P (Q (ZFSet.pair a c)) W)
                  (by zfdef [hUn])).resolve_left fun h ↦
                    hgn c hc (S.back (hQr _ (hz ha hc)) hWP (hBW' hgB) h)
            exact (((hBa g hgB).and S.meas h1).and S.meas (S.meas.all fun y hy ↦
              S.reach_act hy hpM hgR)).mono fun y hy ↦ ZFSet.mem_sep.mpr ⟨hy.2, hy.1.1, hy.1.2⟩
        obtain ⟨c, hc, r, hr, hrB, hQr'⟩ := hW _ hB'
          (S.le_iff.mpr ⟨hB', hWP, fun _ h ↦ hBW' (ZFSet.mem_sep.mp h).1⟩) a ha
        obtain ⟨-, hrX, ⟨h, hh⟩, -⟩ := S.P_iff.mp hr
        obtain ⟨hhB, g, hg, hgh⟩ := ZFSet.mem_sep.mp ((S.le_iff.mp hrB).2.2 hh)
        obtain ⟨hgR, hgB, hgn⟩ := ZFSet.mem_sep.mp hg
        exact hgn c hc (hp g hgR _ (hz ha hc) ⟨h, hrX hh, hgh, ZFSet.mem_sep.mpr ⟨hBW' hhB, r, hr,
          S.le_iff.mpr ⟨hr, hWP, fun _ h ↦ hBW' (ZFSet.mem_sep.mp ((S.le_iff.mp hrB).2.2 h)).1⟩,
          hQr', hh⟩⟩)
      obtain ⟨c, hcM, hcf, hcs⟩ := exists_selector_of_definable hA hC
        (P := fun a c ↦ p ∈ Un S.P (Q (ZFSet.pair a c)) W) (by zfdef [hUn]) key
      have hca {a : Z} (ha : a ∈ A) := hz ha (apply_mem_codomain hcf ha)
      have hB' := S.inter_C hBP hA hAk
        (Q := fun a g ↦ g ∈ Un S.P (Q (ZFSet.pair a (apply c a))) W) (by zfdef [hUn]) hpB hcs
        fun a ha ↦ by
          have : ZFSet.sep (· ∈ Un S.P (Q (ZFSet.pair a (apply c a))) W) (X M.carrier κ R) =
              Un S.P (Q (ZFSet.pair a (apply c a))) W := sep_mem_eq_of_subset fun _ h ↦
            (S.P_iff.mp hWP).2.1 (ZFSet.mem_sep.mp h).1
          rw [this]
          exact S.Un_op hWP
      refine ⟨_, hB', S.le_iff.mpr ⟨hB', hBP, ZFSet.sep_subset⟩, c,
        (mem_funsIn hA hC).mpr ⟨hcM, hcf⟩, fun a ha ↦ ?_⟩
      obtain ⟨h1, h2⟩ := S.Un_cond (hQr _ (hca ha)) hWP (hcs a ha)
      exact (hQr _ (hca ha)).mono _ _ (S.le_iff.mpr ⟨hB', h1, fun _ h ↦
        (ZFSet.mem_sep.mp h).2 a ha⟩) h2
  obtain ⟨hcM, hcf⟩ := (mem_funsIn hA hC).mp hc
  have : e = c := isFunc_ext hef hcf fun a ha ↦ apply_eq_of_mem (isFunction_of_isFunc hef)
    ((hQt _ (hz ha (apply_mem_codomain hcf ha))).mpr ⟨B, hB, h a ha⟩)
  exact this ▸ hcM

end Extension

/-! ### The chain condition -/

section Chain

variable {κ θ : Z} (hθ : θ ∈ M) (hc : IsCardinalIn M θ) (hω : ZFSet.omega ⊆ θ) (hκ : κ ∈ M)
  (hp : HasInjectionIn M (funsIn M κ θ) θ)
include hθ hω hκ hp

private theorem subsets_bound {A S : Z} (hA : A ∈ M) (hAθ : HasInjectionIn M A θ) (hS : S ∈ M)
    (hSA : ∀ s ∈ S, s ⊆ A) (h : ∀ s ∈ S, HasInjectionIn M s κ) : HasInjectionIn M S θ := by
  have hAA := insert_mem hA hA
  exact hasInjectionIn_trans hS (funsIn_mem hκ hAA) hθ
    (hasInjectionIn_subsets_funsIn hS hA hκ hSA h)
    (hasInjectionIn_trans (funsIn_mem hκ hAA) (funsIn_mem hκ hθ) hθ
      (hasInjectionIn_funsIn_of_codomain hκ hAA hθ (hasInjectionIn_insert_of_infinite hθ
        (hasInjectionIn_of_subset omega_mem hω) hA hA hAθ)) hp)

include hc in
/-- A set of partial functions of size at most `κ` which disagree pairwise has size at most `θ`,
if `θ ^ κ = θ`. This is a variant of the theorem `hasInjectionIn_of_disagree` of the library. -/
private theorem disagree {B V : Z} (hκc : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ)
    (hκθ : HasInjectionIn M κ θ) (hB : B ∈ M) (hV : V ∈ M) (hVθ : HasInjectionIn M V θ)
    (hBf : ∀ p ∈ B, IsFunction p) (hBd : ∀ p ∈ B, HasInjectionIn M (dom p) κ)
    (hBV : ∀ p ∈ B, ran p ⊆ V) (h : ∀ p ∈ B, ∀ q ∈ B, p ≠ q →
      ∃ x b b', ZFSet.pair x b ∈ p ∧ ZFSet.pair x b' ∈ q ∧ b ≠ b') : HasInjectionIn M B θ := by
  have hν' := cardSuccIn_mem hθ
  have hν'c := isCardinalIn_cardSuccIn hθ
  have hθν := hasInjectionIn_of_subset hθ (hν'c.1.isTransitive _
    (mem_cardSuccIn_of_isOrdinal hθ hc.1))
  by_contra hno
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hB hθ hno
  have hBf' := ran_mem hf
  have hfB : ran f ⊆ B := fun p hp ↦
    let ⟨_, hx⟩ := mem_ran.mp hp; (ZFSet.pair_mem_prod.mp (hfi.1.1 hx)).2
  have hD := dom_mem (sUnion_mem hBf')
  obtain ⟨e, he, hei⟩ := hasInjectionIn_trans hD hν' (powersetIn_mem hθ)
    (hasInjectionIn_dom_sUnion hν' hν'c (hω.trans (hν'c.1.isTransitive _
      (mem_cardSuccIn_of_isOrdinal hθ hc.1))) hBf'
      (hasInjectionIn_ran_of_func hν' hf hfi.1) fun p hp ↦
        hasInjectionIn_trans (dom_mem (trans hBf' hp)) hκ hν' (hBd p (hfB hp))
          (hasInjectionIn_trans hκ hθ hν' hκθ hθν))
    (hasInjectionIn_cardSuccIn_powersetIn hθ)
  have hpD {p x : Z} (hp : p ∈ ran f) (hx : x ∈ dom p) : x ∈ dom (ZFSet.sUnion (ran f)) :=
    let ⟨b, hb⟩ := mem_dom.mp hx; mem_dom.mpr ⟨b, ZFSet.mem_sUnion.mpr ⟨p, hp, hb⟩⟩
  have heν {p x : Z} (hp : p ∈ ran f) (hx : x ∈ dom p) : apply e x ⊆ θ :=
    ((mem_powersetIn hθ).mp (apply_mem_codomain hei.1 (hpD hp hx))).2
  have hi := definable_hasInjectionIn (V := M)
  have hPθ := powersetIn_mem hθ
  -- the small subsets of `θ`
  let W := ZFSet.sep (fun s ↦ HasInjectionIn M s κ) (powersetIn M θ)
  have hW : W ∈ M := sep_mem_of_definable (by zfdef [hi]) hPθ
  have hWθ : HasInjectionIn M W θ := subsets_bound hθ hω hκ hp hθ (hasInjectionIn_refl hθ) hW
    (fun s hs ↦ ((mem_powersetIn hθ).mp (ZFSet.mem_sep.mp hs).1).2)
    fun s hs ↦ (ZFSet.mem_sep.mp hs).2
  have hWV := prod_mem hW hV
  have hPW := powersetIn_mem hWV
  let E := ZFSet.sep (fun s ↦ HasInjectionIn M s κ) (powersetIn M (ZFSet.prod W V))
  have hE : E ∈ M := sep_mem_of_definable (by zfdef [hi]) hPW
  have hEθ : HasInjectionIn M E θ := subsets_bound hθ hω hκ hp hWV
    (hasInjectionIn_prod_of_bounds hθ hc hω hW hV hWθ hVθ) hE
    (fun s hs ↦ ((mem_powersetIn hWV).mp (ZFSet.mem_sep.mp hs).1).2)
    fun s hs ↦ (ZFSet.mem_sep.mp hs).2
  have hCθ := hasInjectionIn_prod_of_bounds hθ hc hω hW hE hWθ hEθ
  refine not_hasInjectionIn_cardSuccIn hθ (hasInjectionIn_trans hν' hBf' hθ
    ⟨f, hf, dom_eq_of_isFunc hfi.1 ▸ (isFunction_of_isFunc hfi.1).isFunc_dom_ran,
      fun x hx y hy z hz ↦ hfi.2 x hx y hy z (hfB hz)⟩
    (hasInjectionIn_trans hBf' (prod_mem hW hE) hθ ?_ hCθ))
  refine hasInjectionIn_of_selector hBf' (prod_mem hW hE) (P := fun p c ↦ ∃ δ ∈ W, ∃ s ∈ E,
      c = ZFSet.pair δ s ∧ (∀ z ∈ W, ∀ b ∈ V, ∀ b' ∈ V, ZFSet.pair z b ∈ s → ZFSet.pair z b' ∈ s →
        b = b') ∧ ∀ x ∈ dom p, ZFSet.pair (apply e x ∩ δ) (apply p x) ∈ s) (by zfdef)
    (fun p hp ↦ ?_) ?_
  · have hpM := trans hBf' hp
    have hd := dom_mem hpM
    have hpf := hBf p (hfB hp)
    have hdκ := hBd p (hfB hp)
    have hdd := prod_mem hd hd
    obtain ⟨t, ht, htf, hts⟩ := exists_selector_of_definable hdd hθ
      (P := fun i γ ↦ ∀ x ∈ dom p, ∀ y ∈ dom p, i = ZFSet.pair x y → x ≠ y →
        ¬ (γ ∈ apply e x ↔ γ ∈ apply e y)) (by zfdef) fun i hi ↦ by
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hi
        by_cases hxy : x = y
        · refine ⟨∅, hω ZFSet.omega_zero, fun x' _ y' _ hi hn ↦ (hn ?_).elim⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi
          exact hxy
        · obtain ⟨γ, hγ⟩ : ∃ γ, ¬ (γ ∈ apply e x ↔ γ ∈ apply e y) := by
            by_contra! hno
            exact hxy (hei.apply_inj (hpD hp hx) (hpD hp hy) (ZFSet.ext hno))
          refine ⟨γ, ?_, fun x' _ y' _ hi _ ↦ ?_⟩
          · by_contra hn
            exact hγ (iff_of_false (fun h ↦ hn (heν hp hx h)) fun h ↦ hn (heν hp hy h))
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi
            exact hγ
    have hδM := ran_mem ht
    have hδκ : HasInjectionIn M (ran t) κ := hasInjectionIn_trans hδM hdd hκ
      (hasInjectionIn_ran_of_func hdd ht htf)
      (hasInjectionIn_prod_of_bounds hκ hκc hωκ hd hd hdκ hdκ)
    have hδ : ran t ∈ W := ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn hθ).mpr ⟨hδM, ran_subset_of_isFunc htf⟩, hδκ⟩
    have hδp {x y : Z} (hx : x ∈ dom p) (hy : y ∈ dom p) (hxy : x ≠ y) :
        ∃ γ ∈ ran t, ¬ (γ ∈ apply e x ↔ γ ∈ apply e y) :=
      have hi := ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
      ⟨_, apply_mem_ran_of_isFunc htf hi, hts _ hi x hx y hy rfl hxy⟩
    set δ := ran t
    have hxS {x : Z} (hx : x ∈ dom p) :
        ZFSet.pair (apply e x ∩ δ) (apply p x) ∈ ZFSet.prod W V := by
      have hm := inter_mem (trans hPθ (apply_mem_codomain hei.1 (hpD hp hx))) hδM
      refine ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨(mem_powersetIn hθ).mpr
        ⟨hm, fun z hz ↦ heν hp hx (ZFSet.mem_inter.mp hz).1⟩, hasInjectionIn_trans hm hδM hκ
          (hasInjectionIn_of_subset hm fun z hz ↦ (ZFSet.mem_inter.mp hz).2) hδκ⟩,
        hBV p (hfB hp) (mem_ran.mpr ⟨x, pair_apply_mem hpf hx⟩)⟩
    let s := ZFSet.sep (fun z ↦ ∃ x ∈ dom p, z = ZFSet.pair (apply e x ∩ δ) (apply p x))
      (ZFSet.prod W V)
    have hs : s ∈ M := sep_mem_of_definable (by zfdef) hWV
    have hsκ : HasInjectionIn M s κ := hasInjectionIn_trans hs hd hκ
      (hasInjectionIn_of_selector hs hd
        (P := fun z x ↦ z = ZFSet.pair (apply e x ∩ δ) (apply p x)) (by zfdef)
        (fun z hz ↦ (ZFSet.mem_sep.mp hz).2) fun z _ z' _ x _ h h' ↦ h.trans h'.symm) hdκ
    have hsE : s ∈ E := ZFSet.mem_sep.mpr ⟨(mem_powersetIn hWV).mpr ⟨hs, ZFSet.sep_subset⟩, hsκ⟩
    refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hδ, hsE⟩, δ, hδ, s, hsE, rfl,
      fun z _ b _ b' _ hb hb' ↦ ?_, fun x hx ↦ ZFSet.mem_sep.mpr ⟨hxS hx, x, hx, rfl⟩⟩
    obtain ⟨-, x, hx, h1⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨-, y, hy, h2⟩ := ZFSet.mem_sep.mp hb'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp h2
    by_cases hxy : x = y
    · rw [hxy]
    · obtain ⟨γ, hγ, h⟩ := hδp hx hy hxy
      refine (h ⟨fun h ↦ ?_, fun h ↦ ?_⟩).elim
      · exact (ZFSet.mem_inter.mp (h3 ▸ ZFSet.mem_inter.mpr ⟨h, hγ⟩)).1
      · exact (ZFSet.mem_inter.mp (h3 ▸ ZFSet.mem_inter.mpr ⟨h, hγ⟩)).1
  · rintro p hp q hq _ - ⟨δ, -, s, hs, rfl, hsf, hps⟩ ⟨δ', -, s', -, hc, -, hqs⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hc
    by_contra hpq
    obtain ⟨x, b, b', hb, hb', hne⟩ := h p (hfB hp) q (hfB hq) hpq
    have h1 := hps x (mem_dom.mpr ⟨b, hb⟩)
    have h2 := hqs x (mem_dom.mpr ⟨b', hb'⟩)
    rw [apply_eq_of_mem (hBf p (hfB hp)) hb] at h1
    rw [apply_eq_of_mem (hBf q (hfB hq)) hb'] at h2
    have hsS := ((mem_powersetIn hWV).mp (ZFSet.mem_sep.mp hs).1).2
    exact hne (hsf _ (ZFSet.pair_mem_prod.mp (hsS h1)).1 _ (ZFSet.pair_mem_prod.mp (hsS h1)).2 _
      (ZFSet.pair_mem_prod.mp (hsS h2)).2 h1 h2)

include hc in
/-- The forcing by open sets has the `θ⁺`-chain condition. -/
private theorem Sys.cc {D V R Y U T : Z} (S : Sys M κ D V R Y U T)
    (hκθ : HasInjectionIn M κ θ) : HasKappaCC M S.P (cardSuccIn M θ) := by
  intro A hA hAa
  refine ⟨θ, mem_cardSuccIn_of_isOrdinal hθ hc.1, ?_⟩
  have hX := S.XM
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hA hX (P := fun B f ↦ f ∈ B) (by zfdef)
    fun B hB ↦ by
      obtain ⟨-, hBX, ⟨f, hf⟩, -⟩ := S.P_iff.mp (hAa.1 hB)
      exact ⟨f, hBX hf, hf⟩
  have hFF := isFunction_of_isFunc hFf
  have hFd := dom_eq_of_isFunc hFf
  have hAP {B : Z} (hB : B ∈ A) := hAa.1 hB
  -- different members have no common function
  have hdis {B C h : Z} (hB : B ∈ A) (hC : C ∈ A) (h1 : h ∈ B) (h2 : h ∈ C) : B = C := by
    by_contra hne
    exact hAa.2 B hB C hC hne ((S.compat_iff (hAP hB) (hAP hC)).mpr ⟨h, h1, h2⟩)
  have hr := ran_mem hF
  have hrX := ran_subset_of_isFunc hFf
  refine hasInjectionIn_trans hA hr hθ ⟨F, hF, hFd ▸ hFF.isFunc_dom_ran,
    fun B hB C hC f _ h1 h2 ↦ hdis hB hC (apply_eq_of_mem hFF h1 ▸ hFs B hB)
      (apply_eq_of_mem hFF h2 ▸ hFs C hC)⟩ ?_
  have hm {f : Z} (hf : f ∈ ran F) := S.mem_X.mp (hrX hf)
  refine disagree hθ hc hω hκ hp S.kc S.kω hκθ hr S.VM
    (hasInjectionIn_trans S.VM hκ hθ S.Vk hκθ) (fun p hp ↦ (hm hp).2.2.1)
    (fun p hp ↦ (hm hp).2.2.2) (fun p hp b hb ↦ ?_) fun p hp q hq hpq ↦ ?_
  · obtain ⟨a, ha⟩ := mem_ran.mp hb
    exact (ZFSet.pair_mem_prod.mp (S.RDV ((hm hp).2.1 ha))).2
  · by_contra! hn
    obtain ⟨B, hB⟩ := mem_ran.mp hp
    obtain ⟨C, hC⟩ := mem_ran.mp hq
    have hBA := (ZFSet.pair_mem_prod.mp (hFf.1 hB)).1
    have hCA := (ZFSet.pair_mem_prod.mp (hFf.1 hC)).1
    have hpB := hFs B hBA
    have hqC := hFs C hCA
    rw [apply_eq_of_mem hFF hB] at hpB
    rw [apply_eq_of_mem hFF hC] at hqC
    have ho := S.ov_X (hrX hp) (hrX hq)
    have h1 := (S.P_iff.mp (hAP hBA)).2.2.2.1 p hpB _ ho fun z hz ↦ ZFSet.mem_union.mpr (.inl hz)
    have h2 := (S.P_iff.mp (hAP hCA)).2.2.2.1 q hqC _ ho fun z hz ↦ by
      obtain ⟨a, b, rfl⟩ := (hm hq).2.2.1.1 z hz
      by_cases ha : a ∈ dom p
      · obtain ⟨c, hc⟩ := mem_dom.mp ha
        exact mem_ov.mpr (.inl (hn a c b hc hz ▸ hc))
      · exact mem_ov.mpr (.inr ⟨hz, ha⟩)
    obtain rfl := hdis hBA hCA h1 h2
    exact hpq (hFF.2 _ _ _ hB hC)

end Chain

/-! ### Normal measures -/

/-- A normal fine measure on small subsets of an arbitrary set of the model. -/
private structure Normal (M : Set Z) [TransitiveModel M] (κ A Y U : Z) : Prop where
  meas : Meas M κ Y U
  sub : ∀ y ∈ Y, y ⊆ A
  small : ∀ y ∈ Y, Lt M κ y
  fine : ∀ a ∈ A, AE U fun y ↦ a ∈ y
  normal : ∀ P : Z → Z → Prop, Definable2 M P → (AE U fun y ↦ ∃ a ∈ y, P y a) →
    ∃ a ∈ A, AE U fun y ↦ P y a

private theorem exists_normal {κ A : Z} (hκ : IsSupercompactIn M κ) (hA : A ∈ M) :
    ∃ Y U, Normal M κ A Y U := by
  obtain ⟨hkM, hωk, hr, hsc⟩ := hκ
  obtain ⟨α, hα, hαo, hAα⟩ := exists_ordinal_hasInjectionIn hA
  have hl := union_mem hα hkM
  have hlo := isOrdinal_union hαo hr.1.1
  obtain ⟨J, hJ, hJi⟩ := hasInjectionIn_trans hA hα hl hAα
    (hasInjectionIn_of_subset hα fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  obtain ⟨U₀, hU₀, hU⟩ := hsc _ hl hlo fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  set l := α ∪ κ
  have hP := pKappaLambdaIn_mem hkM hl
  set P₀ := pKappaLambdaIn M κ l
  have m : Meas M κ P₀ U₀ :=
    ⟨hkM, hP, hU₀, fun A hA ↦ (hU.mem_subset_pKappaLambda hkM hl hA).2, hU.empty_notMem, hU.top_mem,
      hU.inter_mem, fun A hA B hB h h' ↦ hU.upward A hA B ((mem_powersetIn hP).mpr ⟨hB, h'⟩) h,
      fun B hB h ↦ hU.ultra B ((mem_powersetIn hP).mpr ⟨hB, h⟩), hU.kappa_complete⟩
  have hi := def_inj (M := M)
  let Y := ZFSet.sep (Lt M κ) (powersetIn M A)
  have hY : Y ∈ M := sep_mem_of_definable (by zfdef [hi]) (powersetIn_mem hA)
  have mY {y : Z} : y ∈ Y ↔ y ∈ M ∧ y ⊆ A ∧ Lt M κ y := by
    rw [ZFSet.mem_sep, mem_powersetIn hA, and_assoc]
  let q (x : Z) := ZFSet.sep (fun a ↦ apply J a ∈ x) A
  have hq {x : Z} (hx : x ∈ P₀) : q x ∈ Y := by
    obtain ⟨hxM, -, hxs⟩ := (mem_pKappaLambdaIn hl).mp hx
    have h : q x ∈ M := sep_mem_of_definable (by zfdef) hA
    refine mY.mpr ⟨h, ZFSet.sep_subset, Lt.of_inj hkM h hxM (hasInjectionIn_of_selector h hxM
      (P := fun a b ↦ b = apply J a) (by zfdef) (fun a ha ↦ ⟨_, (ZFSet.mem_sep.mp ha).2, rfl⟩)
      fun a ha b hb c _ h h' ↦ hJi.apply_inj (ZFSet.mem_sep.mp ha).1 (ZFSet.mem_sep.mp hb).1
        (h.symm.trans h')) hxs⟩
  let U := ZFSet.sep (fun B ↦ ∃ C ∈ U₀, ∀ x ∈ C, q x ∈ B) (powersetIn M Y)
  have hUM : U ∈ M := sep_mem_of_definable (by zfdef) (powersetIn_mem hY)
  have mU {B : Z} : B ∈ U ↔ B ∈ M ∧ B ⊆ Y ∧ AE U₀ fun x ↦ q x ∈ B := by
    rw [ZFSet.mem_sep, mem_powersetIn hY, and_assoc]
  have push {P : Z → Prop} (h : AE U P) : AE U₀ fun x ↦ P (q x) :=
    let ⟨B, hB, h⟩ := h
    (mU.mp hB).2.2.mono fun x hx ↦ h _ hx
  have pull {P : Z → Prop} (hP : Definable1 M P) (h : AE U₀ fun x ↦ P (q x)) : AE U P :=
    ⟨ZFSet.sep P Y, mU.mpr ⟨sep_mem_of_definable hP hY, ZFSet.sep_subset,
      (m.dom h).mono fun x hx ↦ ZFSet.mem_sep.mpr ⟨hq hx.1, hx.2⟩⟩,
      fun y hy ↦ (ZFSet.mem_sep.mp hy).2⟩
  refine ⟨Y, U, ⟨hkM, hY, hUM, fun B hB ↦ (mU.mp hB).2.1, fun h ↦ ?_, ?_, fun B hB C hC ↦ ?_,
    fun B hB C hC h h' ↦ ?_, fun B hB h ↦ ?_, fun γ hγ g hg hgf ↦ ?_⟩, fun y hy ↦ (mY.mp hy).2.1,
    fun y hy ↦ (mY.mp hy).2.2, fun a ha ↦ ?_, fun P hP h ↦ ?_⟩
  · obtain ⟨x, -, hx⟩ := m.ex (mU.mp h).2.2
    exact ZFSet.notMem_empty _ hx
  · exact mU.mpr ⟨hY, fun _ h ↦ h, m.all fun x hx ↦ hq hx⟩
  · obtain ⟨hBM, hBY, hB⟩ := mU.mp hB
    obtain ⟨hCM, hCY, hC⟩ := mU.mp hC
    exact mU.mpr ⟨inter_mem hBM hCM, fun _ h ↦ hBY (ZFSet.mem_inter.mp h).1,
      (hB.and m hC).mono fun _ h ↦ ZFSet.mem_inter.mpr h⟩
  · exact mU.mpr ⟨hC, h', (mU.mp hB).2.2.mono fun _ hx ↦ h hx⟩
  · rcases m.or (P := fun x ↦ q x ∈ B) (by zfdef) with h' | h'
    · exact .inl (mU.mpr ⟨hB, h, h'⟩)
    · exact .inr (mU.mpr ⟨sdiff_mem hY hB, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1,
        (m.dom h').mono fun x hx ↦ ZFSet.mem_sdiff.mpr ⟨hq hx.1, hx.2⟩⟩)
  · have hγM := trans hkM hγ
    refine mU.mpr ⟨sep_mem_of_definable (by zfdef) hY, ZFSet.sep_subset, ?_⟩
    refine ((m.dom (m.forall_lt hγM ⟨γ, hγ, hasInjectionIn_refl hγM⟩
      (P := fun ξ x ↦ q x ∈ apply g ξ) (by zfdef) fun ξ hξ ↦
        (mU.mp (apply_mem_codomain hgf hξ)).2.2)).mono fun x hx ↦
          ZFSet.mem_sep.mpr ⟨hq hx.1, hx.2⟩)
  · have haM := trans hA ha
    refine pull (by zfdef) ⟨_, hU.fine _ (apply_mem_codomain hJi.1 ha), fun x hx ↦
      ZFSet.mem_sep.mpr ⟨ha, (ZFSet.mem_sep.mp hx).2⟩⟩
  · obtain ⟨B, hB, h⟩ := push h
    have hBM := trans hU₀ hB
    obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hBM hl
      (P := fun x ξ ↦ ξ ∈ x ∧ ∃ a ∈ A, ξ = apply J a ∧ P (q x) a) (by zfdef [hP]) fun x hx ↦ by
        obtain ⟨a, ha, h⟩ := h x hx
        obtain ⟨ha, h'⟩ := ZFSet.mem_sep.mp ha
        exact ⟨_, apply_mem_codomain hJi.1 ha, h', a, ha, rfl, h⟩
    obtain ⟨ξ, -, hξ⟩ := hU.normal B hB g hg hgf fun x hx ↦ (hgs x hx).1
    obtain ⟨x, hx⟩ := hU.nonempty_of_mem hξ
    obtain ⟨hx, he⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨-, a, ha, he', -⟩ := hgs x hx
    have haM := trans hA ha
    refine ⟨a, ha, pull (by zfdef [hP]) ⟨_, hξ, fun x hx ↦ ?_⟩⟩
    obtain ⟨hx, hex⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨-, b, hb, heb, h⟩ := hgs x hx
    have : a = b := hJi.apply_inj ha hb (by rw [← he', ← heb, he, hex])
    exact this ▸ h

/-! ### Cardinal bounds and parameters -/

private theorem subsets_bound' {κ θ A S : Z} (hθ : θ ∈ M) (hω : HasInjectionIn M ZFSet.omega θ)
    (hκ : κ ∈ M) (hp : HasInjectionIn M (funsIn M κ θ) θ) (hA : A ∈ M)
    (hAθ : HasInjectionIn M A θ) (hS : S ∈ M) (hSA : ∀ s ∈ S, s ⊆ A)
    (h : ∀ s ∈ S, HasInjectionIn M s κ) : HasInjectionIn M S θ := by
  have hAA := insert_mem hA hA
  exact hasInjectionIn_trans hS (funsIn_mem hκ hAA) hθ
    (hasInjectionIn_subsets_funsIn hS hA hκ hSA h)
    (hasInjectionIn_trans (funsIn_mem hκ hAA) (funsIn_mem hκ hθ) hθ
      (hasInjectionIn_funsIn_of_codomain hκ hAA hθ
        (hasInjectionIn_insert_of_infinite hθ hω hA hA hAθ)) hp)

/-- A power set of a set which absorbs products with `κ` absorbs functions on `κ`. -/
private theorem funs_power {κ B : Z} (hκ : κ ∈ M) (hB : B ∈ M)
    (h : HasInjectionIn M (ZFSet.prod κ B) B) :
    HasInjectionIn M (funsIn M κ (powersetIn M B)) (powersetIn M B) :=
  have hP := powersetIn_mem hB
  have hk := prod_mem hκ hB
  hasInjectionIn_trans (funsIn_mem hκ hP) (powersetIn_mem hk) hP
    (hasInjectionIn_funsIn_powersetIn hκ hB) (hasInjectionIn_powersetIn_of_hasInjectionIn hk hB h)

/-- A partial function has at most the size of its domain. -/
private theorem graph_card {g κ : Z} (hg : g ∈ M) (hf : IsFunction g) (hκ : κ ∈ M)
    (h : HasInjectionIn M (dom g) κ) : HasInjectionIn M g κ := by
  have hd := dom_mem hg
  refine hasInjectionIn_trans hg hd hκ (hasInjectionIn_of_selector hg hd
    (P := fun z a ↦ z = ZFSet.pair a (apply g a)) (by zfdef) (fun z hz ↦ ?_)
    fun z _ z' _ a _ h h' ↦ h.trans h'.symm) h
  obtain ⟨a, b, rfl⟩ := hf.1 z hz
  exact ⟨a, mem_dom.mpr ⟨b, hz⟩, by rw [apply_eq_of_mem hf hz]⟩

private abbrev Pts (κ : Z) : Z := ZFSet.prod κ κ

/-- The parameters of the columns. -/
private def Pi (M : Set Z) [TransitiveModel M] (κ : Z) : Z :=
  ZFSet.prod (funsIn M κ (powersetIn M κ)) (funsIn M κ (ZFSet.prod (powersetIn M κ) (Pts κ)))

section Card

variable {κ : Z} (hκ : κ ∈ M) (hc : IsCardinalIn M κ) (hω : ZFSet.omega ⊆ κ)
include hκ hc hω

omit hc hω in
private theorem Pi_M : Pi M κ ∈ M :=
  have h := powersetIn_mem hκ
  prod_mem (funsIn_mem hκ h) (funsIn_mem hκ (prod_mem h (prod_mem hκ hκ)))

private theorem card_T : HasInjectionIn M ZFSet.omega (powersetIn M κ) ∧
    HasInjectionIn M κ (powersetIn M κ) ∧
    HasInjectionIn M (funsIn M κ (powersetIn M κ)) (powersetIn M κ) := by
  have h1 := hasInjectionIn_self_powersetIn hκ
  exact ⟨hasInjectionIn_trans omega_mem hκ (powersetIn_mem hκ)
    (hasInjectionIn_of_subset omega_mem hω) h1, h1,
    funs_power hκ hκ (hasInjectionIn_card_prod_self hκ hc hω)⟩

private theorem card_Pi : HasInjectionIn M (Pi M κ) (powersetIn M κ) := by
  have hT := powersetIn_mem hκ
  obtain ⟨h1, h2, h3⟩ := card_T hκ hc hω
  have hP := prod_mem hκ hκ
  have hTP := prod_mem hT hP
  refine hasInjectionIn_prod_of_infinite hT h1 (funsIn_mem hκ hT) (funsIn_mem hκ hTP) h3
    (hasInjectionIn_trans (funsIn_mem hκ hTP) (funsIn_mem hκ hT) hT
      (hasInjectionIn_funsIn_of_codomain hκ hTP hT (hasInjectionIn_prod_of_infinite hT h1 hT hP
        (hasInjectionIn_refl hT) (hasInjectionIn_trans hP hκ hT
          (hasInjectionIn_card_prod_self hκ hc hω) h2))) h3)

private theorem card_L : HasInjectionIn M ZFSet.omega (powersetIn M (powersetIn M κ)) ∧
    HasInjectionIn M (powersetIn M κ) (powersetIn M (powersetIn M κ)) ∧
    HasInjectionIn M (funsIn M κ (powersetIn M (powersetIn M κ)))
      (powersetIn M (powersetIn M κ)) := by
  have hT := powersetIn_mem hκ
  obtain ⟨h1, h2, h3⟩ := card_T hκ hc hω
  have h := hasInjectionIn_self_powersetIn hT
  exact ⟨hasInjectionIn_trans omega_mem hT (powersetIn_mem hT) h1 h, h, funs_power hκ hT
    (hasInjectionIn_prod_of_infinite hT h1 hκ hT h2 (hasInjectionIn_refl hT))⟩

/-- Few parameters realise all functions on small subsets of a set as large as a double power. -/
private theorem params {C : Z} (hC : C ∈ M)
    (hCL : HasInjectionIn M C (powersetIn M (powersetIn M κ))) :
    ∃ ρ ∈ M, ∀ E ∈ M, E ⊆ C → HasInjectionIn M E κ → ∀ φ ∈ M, ZFSet.IsFunc E (Pts κ) φ →
      ∃ π ∈ Pi M κ, ∀ x ∈ E, apply ρ (ZFSet.pair π x) = apply φ x := by
  obtain ⟨c, hcM, hci⟩ := hCL
  have hT := powersetIn_mem hκ
  have hP : Pts κ ∈ M := prod_mem hκ hκ
  have hTP := prod_mem hT hP
  have hF1 := funsIn_mem hκ hT
  have hF2 := funsIn_mem hκ hTP
  have hPi := Pi_M hκ
  have h0 : ∅ ∈ κ := hω ZFSet.omega_zero
  have hp0 : ZFSet.pair ∅ ∅ ∈ Pts κ := ZFSet.pair_mem_prod.mpr ⟨h0, h0⟩
  have hT0 : ∅ ∈ powersetIn M κ := (mem_powersetIn hκ).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩
  let H (o r x s : Z) := ∃ i ∈ κ, ∃ b ∈ powersetIn M κ, apply r i = ZFSet.pair b s ∧
    ∀ j ∈ κ, j ∈ b ↔ apply o j ∈ apply c x
  obtain ⟨ρ, hρ, hρf, hρs⟩ := exists_selector_of_definable (prod_mem hPi hC) hP
    (P := fun q s ↦ ∀ o ∈ funsIn M κ (powersetIn M κ),
      ∀ r ∈ funsIn M κ (ZFSet.prod (powersetIn M κ) (Pts κ)), ∀ x ∈ C,
      q = ZFSet.pair (ZFSet.pair o r) x → (∃ s ∈ Pts κ, H o r x s) → H o r x s) (by zfdef)
    fun q hq ↦ by
      obtain ⟨π, hπ, x, hx, rfl⟩ := ZFSet.mem_prod.mp hq
      obtain ⟨o, ho, r, hr, rfl⟩ := ZFSet.mem_prod.mp hπ
      by_cases h : ∃ s ∈ Pts κ, H o r x s
      · obtain ⟨s, hs, h⟩ := h
        refine ⟨s, hs, fun o' _ r' _ x' _ he _ ↦ ?_⟩
        obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
        exact h
      · refine ⟨_, hp0, fun o' _ r' _ x' _ he h' ↦ (h ?_).elim⟩
        obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
        exact h'
  refine ⟨ρ, hρ, fun E hE hEC hEk φ hφ hφf ↦ ?_⟩
  rcases ZFSet.eq_empty_or_nonempty E with rfl | ⟨e₀, he₀⟩
  · obtain ⟨o, ho, hof, -⟩ := exists_selector_of_definable hκ hT (P := fun _ _ ↦ True)
      (by zfdef) fun _ _ ↦ ⟨∅, hT0, trivial⟩
    obtain ⟨r, hr, hrf, -⟩ := exists_selector_of_definable hκ hTP (P := fun _ _ ↦ True)
      (by zfdef) fun _ _ ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hT0, hp0⟩, trivial⟩
    exact ⟨ZFSet.pair o r, ZFSet.pair_mem_prod.mpr ⟨(mem_funsIn hκ hT).mpr ⟨ho, hof⟩,
      (mem_funsIn hκ hTP).mpr ⟨hr, hrf⟩⟩, fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩
  have hEE := prod_mem hE hE
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hE hκ he₀ hEk
  obtain ⟨d, hd, hdf, hds⟩ := hasSurjectionIn_of_hasInjectionIn hEE hκ
    (ZFSet.pair_mem_prod.mpr ⟨he₀, he₀⟩) (hasInjectionIn_prod_of_bounds hκ hc hω hE hE hEk hEk)
  -- points which separate the codes of the members of `E`
  obtain ⟨o, ho, hof, hos⟩ := exists_selector_of_definable hκ hT
    (P := fun j t ↦ ∀ x ∈ E, ∀ x' ∈ E, apply d j = ZFSet.pair x x' → x ≠ x' →
      ¬ (t ∈ apply c x ↔ t ∈ apply c x')) (by zfdef) fun j hj ↦ by
      obtain ⟨x, hx, x', hx', hxx⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hdf hj)
      by_cases h : x = x'
      · refine ⟨∅, hT0, fun z _ z' _ hz hn ↦ (hn ?_).elim⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hxx.symm.trans hz)
        exact h
      · obtain ⟨t, ht⟩ : ∃ t, ¬ (t ∈ apply c x ↔ t ∈ apply c x') := by
          by_contra! hno
          exact h (hci.apply_inj (hEC hx) (hEC hx') (ZFSet.ext hno))
        have hs {x : Z} (hx : x ∈ E) : apply c x ⊆ powersetIn M κ :=
          ((mem_powersetIn hT).mp (apply_mem_codomain hci.1 (hEC hx))).2
        refine ⟨t, ?_, fun z _ z' _ hz _ ↦ ?_⟩
        · by_contra hn
          exact ht (iff_of_false (fun h ↦ hn (hs hx h)) fun h ↦ hn (hs hx' h))
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hxx.symm.trans hz)
          exact ht
  obtain ⟨r, hr, hrf, hrs⟩ := exists_selector_of_definable hκ hTP
    (P := fun i q ↦ ∃ b ∈ powersetIn M κ, q = ZFSet.pair b (apply φ (apply e i)) ∧
      ∀ j ∈ κ, j ∈ b ↔ apply o j ∈ apply c (apply e i)) (by zfdef) fun i hi ↦ by
      have hiM := trans hκ hi
      have hb : ZFSet.sep (fun j ↦ apply o j ∈ apply c (apply e i)) κ ∈ powersetIn M κ :=
        (mem_powersetIn hκ).mpr ⟨sep_mem_of_definable (by zfdef) hκ, ZFSet.sep_subset⟩
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hb, apply_mem_codomain hφf (apply_mem_codomain hef hi)⟩,
        _, hb, rfl, fun j hj ↦ by rw [ZFSet.mem_sep, and_iff_right hj]⟩
  have hoF := (mem_funsIn hκ hT).mpr ⟨ho, hof⟩
  have hrF := (mem_funsIn hκ hTP).mpr ⟨hr, hrf⟩
  have hπ : ZFSet.pair o r ∈ Pi M κ := ZFSet.pair_mem_prod.mpr ⟨hoF, hrF⟩
  refine ⟨_, hπ, fun x hx ↦ ?_⟩
  obtain ⟨i, hi, hix⟩ := hes x hx
  have hix := apply_eq_of_mem (isFunction_of_isFunc hef) hix
  obtain ⟨b, hb, hbe, hbt⟩ := hrs i hi
  rw [hix] at hbe hbt
  obtain ⟨i', hi', b', hb', hbe', hbt'⟩ := hρs _ (ZFSet.pair_mem_prod.mpr ⟨hπ, hEC hx⟩) o hoF r hrF
    x (hEC hx) rfl ⟨_, apply_mem_codomain hφf hx, i, hi, b, hb, hbe, hbt⟩
  obtain ⟨b'', -, h1, h2⟩ := hrs i' hi'
  obtain ⟨rfl, h3⟩ := ZFSet.pair_inj.mp (hbe'.symm.trans h1)
  have hx' := apply_mem_codomain hef hi'
  have : x = apply e i' := by
    by_contra hne
    obtain ⟨j, hj, hjd⟩ := hds _ (ZFSet.pair_mem_prod.mpr ⟨hx, hx'⟩)
    exact hos j hj x hx _ hx' (apply_eq_of_mem (isFunction_of_isFunc hdf) hjd) hne
      ((hbt' j hj).symm.trans (h2 j hj))
  rw [h3, ← this]

end Card

/-! ### The step function -/

private abbrev Lam (M : Set Z) [TransitiveModel M] (κ : Z) : Z := powersetIn M (powersetIn M κ)

/-- Finite sequences in `κ`. -/
private def Sq (M : Set Z) [TransitiveModel M] (κ : Z) : Z :=
  ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega, ZFSet.IsFunc n κ z)
    (powersetIn M (ZFSet.prod ZFSet.omega κ))

/-- Sets of fewer than `κ` pairs. -/
private def Sm (M : Set Z) [TransitiveModel M] (κ : Z) : Z :=
  ZFSet.sep (Lt M κ) (powersetIn M (Pts κ))

private abbrev kp (M : Set Z) [TransitiveModel M] (κ : Z) : Z := cardSuccIn M κ

private def Dm (M : Set Z) [TransitiveModel M] (κ : Z) : Z :=
  ZFSet.prod {kp M κ} (Lam M κ) ∪ ZFSet.prod (kp M κ) (Pi M κ)

private def Vl (M : Set Z) [TransitiveModel M] (κ : Z) : Z := Sq M κ ∪ Sm M κ

private def Rl (M : Set Z) [TransitiveModel M] (κ : Z) : Z :=
  ZFSet.prod (ZFSet.prod {kp M κ} (Lam M κ)) (Sq M κ) ∪
    ZFSet.prod (ZFSet.prod (kp M κ) (Pi M κ)) (Sm M κ)

private def Tm (M : Set Z) [TransitiveModel M] (κ : Z) : Z :=
  ZFSet.sep (fun t ↦ IsFunction t ∧ HasInjectionIn M t κ)
    (powersetIn M (ZFSet.prod (X M κ (Rl M κ)) (Pts κ)))

/-- Codes: a partial function and a map from partial functions to pairs. -/
private def Cd (M : Set Z) [TransitiveModel M] (κ : Z) : Z :=
  ZFSet.prod (X M κ (Rl M κ)) (Tm M κ)

private def Am (M : Set Z) [TransitiveModel M] (κ : Z) : Z := κ ∪ Dm M κ ∪ Cd M κ

/-- The columns in the domain of the first part of the code have index below `β`. -/
private abbrev Lev (M : Set Z) [TransitiveModel M] (κ β x : Z) : Prop :=
  ∃ g ∈ X M κ (Rl M κ), ∃ t ∈ Tm M κ, x = ZFSet.pair g t ∧
    ∀ a ∈ dom g, ∀ γ ∈ kp M κ, ∀ π ∈ Pi M κ, a = ZFSet.pair γ π → γ ∈ β

/-- The code `x` has the value `s` at `y`, where `A` is the step along `y`. -/
private abbrev Ev (M : Set Z) [TransitiveModel M] (κ : Z) (A : Z → Z) (x s : Z) : Prop :=
  ∃ g ∈ X M κ (Rl M κ), ∃ t ∈ Tm M κ, x = ZFSet.pair g t ∧ ZFSet.pair (A g) s ∈ t

/-- The rule for the new value of a column. -/
private abbrev Rule (M : Set Z) [TransitiveModel M] (κ ρ W : Z) (A : Z → Z) (y β π K s : Z) :
    Prop :=
  ∃ x ∈ Cd M κ, x ∈ y ∧ Lev M κ β x ∧ Ev M κ A x s ∧
    (∀ x' ∈ Cd M κ, x' ∈ y → Lev M κ β x' → Ev M κ A x' s → x' = x ∨ ZFSet.pair x x' ∈ W) ∧
    apply ρ (ZFSet.pair π x) ∈ K

/-- The system of steps, with the rules which determine it. -/
private structure Cap (M : Set Z) [TransitiveModel M] (κ ρ ι W Y U T : Z) : Prop where
  S : Sys M κ (Dm M κ) (Vl M κ) (Rl M κ) Y U T
  N : Normal M κ (Am M κ) Y U
  ρM : ρ ∈ M
  WM : W ∈ M
  WC : IsStrictWellOrder (Cd M κ) W
  seq : ∀ y ∈ Y, ∀ l ∈ Lam M κ, ∀ z ∈ Sq M κ, ZFSet.pair (kp M κ) l ∈ y →
    val T y (ZFSet.pair (kp M κ) l) z =
      insert (ZFSet.pair (dom z) (apply (apply ι y) (ZFSet.pair (kp M κ) l))) z
  par : ∀ E ∈ M, E ⊆ Cd M κ → HasInjectionIn M E κ → ∀ φ ∈ M, ZFSet.IsFunc E (Pts κ) φ →
    ∃ π ∈ Pi M κ, ∀ x ∈ E, apply ρ (ZFSet.pair π x) = apply φ x
  ιk : ∀ y ∈ Y, ∀ a ∈ y, apply (apply ι y) a ∈ κ ∧ apply (apply ι y) a ∉ y
  ιi : ∀ y ∈ Y, ∀ a ∈ y, ∀ b ∈ y, apply (apply ι y) a = apply (apply ι y) b → a = b
  col : ∀ y ∈ Y, ∀ β ∈ kp M κ, ∀ π ∈ Pi M κ, ∀ K ∈ Sm M κ, ZFSet.pair β π ∈ y → ∀ s,
    s ∈ val T y (ZFSet.pair β π) K ↔ s ∈ Pts κ ∧ Rule M κ ρ W (act T (Rl M κ) y) y β π K s

section Construct

variable {κ : Z} (hκ : κ ∈ M)
include hκ

private theorem Lam_M : Lam M κ ∈ M := powersetIn_mem (powersetIn_mem hκ)
private theorem kp_M : kp M κ ∈ M := cardSuccIn_mem hκ
private theorem Sq_M : Sq M κ ∈ M :=
  sep_mem_of_definable (by zfdef) (powersetIn_mem (prod_mem omega_mem hκ))
private theorem Sm_M : Sm M κ ∈ M := by
  have h := def_inj (M := M)
  exact sep_mem_of_definable (by zfdef [h]) (powersetIn_mem (prod_mem hκ hκ))
private theorem Dm_M : Dm M κ ∈ M :=
  union_mem (prod_mem (singleton_mem (kp_M hκ)) (Lam_M hκ)) (prod_mem (kp_M hκ) (Pi_M hκ))
private theorem Vl_M : Vl M κ ∈ M := union_mem (Sq_M hκ) (Sm_M hκ)
private theorem Rl_M : Rl M κ ∈ M :=
  union_mem (prod_mem (prod_mem (singleton_mem (kp_M hκ)) (Lam_M hκ)) (Sq_M hκ))
    (prod_mem (prod_mem (kp_M hκ) (Pi_M hκ)) (Sm_M hκ))
private theorem Xl_M : X M κ (Rl M κ) ∈ M := X_M hκ (Rl_M hκ)
private theorem Tm_M : Tm M κ ∈ M := by
  have h := def_inj (M := M)
  have h' := def_function (M := M)
  exact sep_mem_of_definable (by zfdef [h, h']) (powersetIn_mem (prod_mem (Xl_M hκ)
    (prod_mem hκ hκ)))
private theorem Cd_M : Cd M κ ∈ M := prod_mem (Xl_M hκ) (Tm_M hκ)
private theorem Am_M : Am M κ ∈ M := union_mem (union_mem hκ (Dm_M hκ)) (Cd_M hκ)

private theorem mem_Sq {z : Z} : z ∈ Sq M κ ↔ z ∈ M ∧ ∃ n ∈ ZFSet.omega, ZFSet.IsFunc n κ z := by
  have ho : ZFSet.omega ∈ M := omega_mem
  have hp := prod_mem ho hκ
  rw [Sq, ZFSet.mem_sep, mem_powersetIn hp, and_assoc]
  refine and_congr_right fun _ ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨?_, h⟩⟩
  obtain ⟨n, hn, h⟩ := h
  intro p hp
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn ha, hb⟩

private theorem mem_Sm {K : Z} : K ∈ Sm M κ ↔ K ∈ M ∧ K ⊆ Pts κ ∧ Lt M κ K := by
  rw [Sm, ZFSet.mem_sep, mem_powersetIn (prod_mem hκ hκ), and_assoc]

private theorem mem_Tm {t : Z} : t ∈ Tm M κ ↔ t ∈ M ∧ t ⊆ ZFSet.prod (X M κ (Rl M κ)) (Pts κ) ∧
    IsFunction t ∧ HasInjectionIn M t κ := by
  rw [Tm, ZFSet.mem_sep, mem_powersetIn (prod_mem (Xl_M hκ) (prod_mem hκ hκ)), and_assoc]

omit hκ in
private theorem mem_Rl {a z : Z} : ZFSet.pair a z ∈ Rl M κ ↔
    ((∃ l ∈ Lam M κ, a = ZFSet.pair (kp M κ) l) ∧ z ∈ Sq M κ) ∨
    ((∃ β ∈ kp M κ, ∃ π ∈ Pi M κ, a = ZFSet.pair β π) ∧ z ∈ Sm M κ) := by
  rw [Rl, ZFSet.mem_union, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, ZFSet.mem_prod,
    ZFSet.mem_prod]
  simp only [ZFSet.mem_singleton, exists_eq_left]

omit hκ in
private theorem mem_Dm {a : Z} : a ∈ Dm M κ ↔ (∃ l ∈ Lam M κ, a = ZFSet.pair (kp M κ) l) ∨
    ∃ β ∈ kp M κ, ∃ π ∈ Pi M κ, a = ZFSet.pair β π := by
  rw [Dm, ZFSet.mem_union, ZFSet.mem_prod, ZFSet.mem_prod]
  simp only [ZFSet.mem_singleton, exists_eq_left]

/-- There are at most as many codes as members of the double power. -/
private theorem card_Cd (hr : IsRegularUncountableIn M κ)
    (hl : ∀ μ ∈ κ, ∀ α ∈ κ, HasInjectionIn M (funsIn M α μ) κ) :
    HasInjectionIn M (Vl M κ) κ ∧ HasInjectionIn M (Cd M κ) (Lam M κ) := by
  have hc := hr.1.1
  have hω := hr.1.2.1
  have ho : ZFSet.omega ∈ M := omega_mem
  have hP := prod_mem hκ hκ
  have hPk := hasInjectionIn_card_prod_self hκ hc hω
  have hoP : ZFSet.prod ZFSet.omega κ ⊆ Pts κ := fun p hp ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hω ha, hb⟩
  have hV : HasInjectionIn M (Vl M κ) κ := by
    refine small_subsets hκ hr hl hP hPk (Vl_M hκ) (fun z hz ↦ ?_) fun z hz ↦ ?_
    · rcases ZFSet.mem_union.mp hz with h | h
      · exact fun p hp ↦ hoP (((mem_powersetIn (prod_mem ho hκ)).mp (ZFSet.mem_sep.mp h).1).2 hp)
      · exact ((mem_Sm hκ).mp h).2.1
    · rcases ZFSet.mem_union.mp hz with h | h
      · obtain ⟨hzM, n, hn, hf⟩ := (mem_Sq hκ).mp h
        have hnM := trans ho hn
        refine ⟨n, hω hn, graph_card hzM (isFunction_of_isFunc hf) hnM ?_⟩
        rw [dom_eq_of_isFunc hf]
        exact hasInjectionIn_refl hnM
      · exact ((mem_Sm hκ).mp h).2.2
  refine ⟨hV, ?_⟩
  have hL := Lam_M hκ
  obtain ⟨h1, h2, h3⟩ := card_L hκ hc hω
  obtain ⟨-, h4, -⟩ := card_T hκ hc hω
  have hT := powersetIn_mem hκ
  have hkL := hasInjectionIn_trans hκ hT hL h4 h2
  have hPi := Pi_M hκ
  have hkp := kp_M hκ
  have hPiL := hasInjectionIn_trans hPi hT hL (card_Pi hκ hc hω) h2
  have hkpL := hasInjectionIn_trans hkp hT hL (hasInjectionIn_cardSuccIn_powersetIn hκ) h2
  have hVL := hasInjectionIn_trans (Vl_M hκ) hκ hL hV hkL
  have hs := singleton_mem hkp
  have hsL : HasInjectionIn M {kp M κ} (Lam M κ) := hasInjectionIn_singleton hkp hL
    ((mem_powersetIn hT).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩)
  have hD : HasInjectionIn M (Dm M κ) (Lam M κ) := hasInjectionIn_union_of_infinite hL h1
    (prod_mem hs hL) (prod_mem hkp hPi)
    (hasInjectionIn_prod_of_infinite hL h1 hs hL hsL (hasInjectionIn_refl hL))
    (hasInjectionIn_prod_of_infinite hL h1 hkp hPi hkpL hPiL)
  have hR : HasInjectionIn M (Rl M κ) (Lam M κ) := by
    refine hasInjectionIn_trans (Rl_M hκ) (prod_mem (Dm_M hκ) (Vl_M hκ)) hL
      (hasInjectionIn_of_subset (Rl_M hκ) fun p hp ↦ ?_)
      (hasInjectionIn_prod_of_infinite hL h1 (Dm_M hκ) (Vl_M hκ) hD hVL)
    have : ∃ a z, p = ZFSet.pair a z := by
      rcases ZFSet.mem_union.mp hp with h | h <;>
        obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp h <;> exact ⟨a, b, rfl⟩
    obtain ⟨a, z, rfl⟩ := this
    refine ZFSet.pair_mem_prod.mpr ((mem_Rl.mp hp).elim (fun h ↦ ⟨mem_Dm.mpr (.inl h.1),
      ZFSet.mem_union.mpr (.inl h.2)⟩) fun h ↦ ⟨mem_Dm.mpr (.inr h.1),
      ZFSet.mem_union.mpr (.inr h.2)⟩)
  have hX : HasInjectionIn M (X M κ (Rl M κ)) (Lam M κ) := by
    have h {g : Z} (hg : g ∈ X M κ (Rl M κ)) := ZFSet.mem_sep.mp hg
    exact subsets_bound' hL h1 hκ h3 (Rl_M hκ) hR (Xl_M hκ)
      (fun g hg ↦ ((mem_powersetIn (Rl_M hκ)).mp (h hg).1).2)
      fun g hg ↦ graph_card (trans (Xl_M hκ) hg) (h hg).2.1 hκ (h hg).2.2
  have hXP := prod_mem (Xl_M hκ) hP
  have hTm : HasInjectionIn M (Tm M κ) (Lam M κ) := subsets_bound' hL h1 hκ h3 hXP
    (hasInjectionIn_prod_of_infinite hL h1 (Xl_M hκ) hP hX (hasInjectionIn_trans hP hκ hL hPk hkL))
    (Tm_M hκ) (fun t ht ↦ ((mem_Tm hκ).mp ht).2.1) fun t ht ↦ ((mem_Tm hκ).mp ht).2.2.2
  exact hasInjectionIn_prod_of_infinite hL h1 (Xl_M hκ) (Tm_M hκ) hX hTm

end Construct

/-- The new value at `a`, when the rules for the columns are given by `r`. -/
private abbrev nv (M : Set Z) [TransitiveModel M] (κ ι r y a z : Z) : Z :=
  ZFSet.sep (fun s ↦ (a ∉ y ∧ s ∈ z) ∨
    (a ∈ y ∧ (∃ l ∈ Lam M κ, a = ZFSet.pair (kp M κ) l) ∧
      (s ∈ z ∨ s = ZFSet.pair (dom z) (apply (apply ι y) a))) ∨
    (a ∈ y ∧ ∃ γ ∈ kp M κ, ∃ π ∈ Pi M κ, a = ZFSet.pair γ π ∧
      ZFSet.pair (ZFSet.pair y π) (ZFSet.pair z s) ∈ apply r γ)) (Pts κ)

/-- The step along `y`, when the rules for the columns are given by `r`. -/
private abbrev ar (M : Set Z) [TransitiveModel M] (κ ι r y g : Z) : Z :=
  ZFSet.sep (fun p ↦ ∃ a ∈ dom g, p = ZFSet.pair a (nv M κ ι r y a (apply g a))) (Rl M κ)

/-- The recursion for the rules of the columns. -/
private def gr (M : Set Z) [TransitiveModel M] (κ ρ ι W Y β r : Z) : Z :=
  ZFSet.sep (fun q ↦ ∃ y ∈ Y, ∃ π ∈ Pi M κ, ∃ K ∈ Sm M κ, ∃ s ∈ Pts κ,
      q = ZFSet.pair (ZFSet.pair y π) (ZFSet.pair K s) ∧ Rule M κ ρ W (ar M κ ι r y) y β π K s)
    (ZFSet.prod (ZFSet.prod Y (Pi M κ)) (ZFSet.prod (Sm M κ) (Pts κ)))

private theorem sep_congr {P Q : Z → Prop} {A : Z} (h : ∀ x ∈ A, P x ↔ Q x) :
    ZFSet.sep P A = ZFSet.sep Q A := by
  ext x
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  exact and_congr_right (h x)

section Construct

variable {κ ρ ι W Y : Z} (hκ : κ ∈ M) (hρ : ρ ∈ M) (hι : ι ∈ M) (hW : W ∈ M) (hY : Y ∈ M)
include hκ hρ hι hW hY

private theorem gr_def : Definable3 M fun β r z ↦ z = gr M κ ρ ι W Y β r := by
  have h1 := Lam_M hκ
  have h2 := kp_M hκ
  have h3 := Pi_M hκ
  have h4 := Sm_M hκ
  have h5 := Xl_M hκ
  have h6 := Tm_M hκ
  have h7 := Cd_M hκ
  have h8 := Rl_M hκ
  unfold gr
  zfdef

private theorem gr_mem (β : Z) (hβ : β ∈ M) (r : Z) (hr : r ∈ M) :
    gr M κ ρ ι W Y β r ∈ M := by
  have h1 := Lam_M hκ
  have h2 := kp_M hκ
  have h3 := Pi_M hκ
  have h4 := Sm_M hκ
  have h5 := Xl_M hκ
  have h6 := Tm_M hκ
  have h7 := Cd_M hκ
  have h8 := Rl_M hκ
  unfold gr
  exact sep_mem_of_definable (by zfdef) (prod_mem (prod_mem hY h3)
    (prod_mem h4 (prod_mem hκ hκ)))

end Construct

/-- Members of a small set have different codes in the complement. -/
private theorem exists_indices {κ A Y : Z} (hκ : κ ∈ M) (hr : IsRegularUncountableIn M κ)
    (hA : A ∈ M) (hY : Y ∈ M) (hYA : ∀ y ∈ Y, y ⊆ A) (hs : ∀ y ∈ Y, Lt M κ y) :
    ∃ ι ∈ M, (∀ y ∈ Y, ∀ a ∈ y, apply (apply ι y) a ∈ κ ∧ apply (apply ι y) a ∉ y) ∧
      ∀ y ∈ Y, ∀ a ∈ y, ∀ b ∈ y, apply (apply ι y) a = apply (apply ι y) b → a = b := by
  have hB := powersetIn_mem (prod_mem hA hκ)
  obtain ⟨ι, hι, -, h⟩ := exists_selector_of_definable hY hB
    (P := fun y f ↦ (∀ a ∈ y, apply f a ∈ κ ∧ apply f a ∉ y) ∧
      ∀ a ∈ y, ∀ b ∈ y, apply f a = apply f b → a = b) (by zfdef) fun y hy ↦ by
      have hyM := trans hY hy
      have hd := sdiff_mem hκ hyM
      have hk : HasInjectionIn M κ (κ \ y) := by
        by_contra hn
        obtain ⟨γ, hγ, h⟩ := exists_mem_hasInjectionIn_of_not_hasInjectionIn hκ hr.1.1.1 hd hn
        obtain ⟨δ, hδ, h⟩ := (lt_union' hκ hr hd hyM ⟨γ, hγ, h⟩ (hs y hy)).sub hκ hκ
          (union_mem hd hyM) fun x hx ↦ by
            by_cases hxy : x ∈ y
            · exact ZFSet.mem_union.mpr (.inr hxy)
            · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sdiff.mpr ⟨hx, hxy⟩))
        exact hr.1.1.2 δ hδ h
      obtain ⟨γ, hγ, h⟩ := hs y hy
      have hγM := trans hκ hγ
      obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans hyM hγM hd h (hasInjectionIn_trans hγM hκ hd
        (hasInjectionIn_of_subset hγM (hr.1.1.1.isTransitive _ hγ)) hk)
      refine ⟨f, (mem_powersetIn (prod_mem hA hκ)).mpr ⟨hf, fun p hp ↦ ?_⟩, fun a ha ↦
        ZFSet.mem_sdiff.mp (apply_mem_codomain hfi.1 ha), fun a ha b hb ↦ hfi.apply_inj ha hb⟩
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfi.1.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hYA y hy ha, (ZFSet.mem_sdiff.mp hb).1⟩
  exact ⟨ι, hι, fun y hy ↦ (h y hy).1, fun y hy ↦ (h y hy).2⟩

private theorem exists_cap {κ : Z} (hsc : IsSupercompactIn M κ) :
    ∃ ρ ι W Y U T, Cap M κ ρ ι W Y U T := by
  obtain ⟨hreg, hpow, -, -, hfuns, -, -⟩ := isStronglyInaccessibleIn_of_isSupercompactIn hsc
  have hr : IsRegularUncountableIn M κ := ⟨hreg, hsc.2.1⟩
  have hκ := hsc.1
  have hc := hr.1.1
  have hω := hr.1.2.1
  have hC := Cd_M hκ
  have hA := Am_M hκ
  obtain ⟨hVκ, hCL⟩ := card_Cd hκ hr hfuns
  obtain ⟨Y, U, N⟩ := exists_normal hsc hA
  have hY := N.meas.YM
  obtain ⟨ι, hι, hιk, hιi⟩ := exists_indices hκ hr hA hY N.sub N.small
  obtain ⟨W, hW, hWC⟩ := exists_strictWellOrder_mem hC
  obtain ⟨ρ, hρ, hpar⟩ := params hκ hc hω hC hCL
  have h1 := Lam_M hκ
  have h2 := kp_M hκ
  have h3 := Pi_M hκ
  have h4 := Sm_M hκ
  have h5 := Xl_M hκ
  have h6 := Tm_M hκ
  have h8 := Rl_M hκ
  have h9 := Dm_M hκ
  have h10 := Vl_M hκ
  let G := gr M κ ρ ι W Y
  let r := wfRecGraph G (kp M κ)
  have hrM : r ∈ M := wfRecGraph_mem (gr_mem hκ hρ hι hW hY) (gr_def hκ hρ hι hW hY) h2
  have hrv (β : Z) (hβ : β ∈ kp M κ) : apply r β = G β (wfRecGraph G β) := by
    rw [(wfRecGraph_props G _).2.2 β hβ, wfRec_eq]
  have hko := isOrdinal_cardSuccIn hκ
  -- the earlier rules determine the steps of codes of lower level
  have agree {β y a z : Z} (hβ : β ∈ kp M κ)
      (ha : ∀ γ ∈ kp M κ, ∀ π ∈ Pi M κ, a = ZFSet.pair γ π → γ ∈ β) :
      nv M κ ι (wfRecGraph G β) y a z = nv M κ ι r y a z := by
    refine sep_congr fun s _ ↦ or_congr_right (or_congr_right (and_congr_right fun _ ↦
      exists_congr fun γ ↦ and_congr_right fun hγ ↦ exists_congr fun π ↦ and_congr_right fun hπ ↦
        and_congr_right fun he ↦ ?_))
    rw [(wfRecGraph_props G β).2.2 γ (ha γ hγ π hπ he), (wfRecGraph_props G _).2.2 γ hγ]
  have ev {β y x s : Z} (hβ : β ∈ kp M κ) (hx : Lev M κ β x) :
      Ev M κ (ar M κ ι (wfRecGraph G β) y) x s ↔ Ev M κ (ar M κ ι r y) x s := by
    obtain ⟨g, -, t, -, rfl, hl⟩ := hx
    refine exists_congr fun g' ↦ and_congr_right fun _ ↦ exists_congr fun t' ↦
      and_congr_right fun _ ↦ and_congr_right fun he ↦ ?_
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have : ar M κ ι (wfRecGraph G β) y g = ar M κ ι r y g :=
      sep_congr fun p _ ↦ exists_congr fun a ↦ and_congr_right fun ha ↦ by
        rw [agree hβ (hl a ha)]
    rw [this]
  have rule {β y π K s : Z} (hβ : β ∈ kp M κ) :
      Rule M κ ρ W (ar M κ ι (wfRecGraph G β) y) y β π K s ↔
        Rule M κ ρ W (ar M κ ι r y) y β π K s :=
    exists_congr fun x ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun hl ↦
      and_congr (ev hβ hl) (and_congr_left' (forall₂_congr fun x' _ ↦ forall₂_congr fun _ hl' ↦
        imp_congr_left (ev hβ hl')))
  have hkk {γ : Z} (h : γ ∈ kp M κ) : kp M κ ≠ γ := fun he ↦ ZFSet.mem_irrefl γ (he ▸ h)
  -- the values of the steps
  have hSqP {z : Z} (hz : z ∈ Sq M κ) : z ⊆ Pts κ := by
    obtain ⟨-, n, hn, hf⟩ := (mem_Sq hκ).mp hz
    intro p hp
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hω (isOrdinal_omega.isTransitive _ hn ha), hb⟩
  have nv0 {y a z : Z} (hz : z ⊆ Pts κ) (ha : a ∉ y) : nv M κ ι r y a z = z := by
    ext s
    rw [ZFSet.mem_sep]
    refine ⟨?_, fun h ↦ ⟨hz h, .inl ⟨ha, h⟩⟩⟩
    rintro ⟨-, h | h | h⟩
    exacts [h.2, (ha h.1).elim, (ha h.1).elim]
  have nv1 {y l z : Z} (hy : y ∈ Y) (hl : l ∈ Lam M κ) (hz : z ∈ Sq M κ)
      (ha : ZFSet.pair (kp M κ) l ∈ y) : nv M κ ι r y (ZFSet.pair (kp M κ) l) z =
        insert (ZFSet.pair (dom z) (apply (apply ι y) (ZFSet.pair (kp M κ) l))) z := by
    obtain ⟨-, n, hn, hf⟩ := (mem_Sq hκ).mp hz
    ext s
    rw [ZFSet.mem_sep, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨-, h | h | ⟨-, γ, hγ, π, -, he, -⟩⟩
      · exact (h.1 ha).elim
      · exact h.2.2.symm
      · exact (hkk hγ (ZFSet.pair_inj.mp he).1).elim
    · intro h
      refine ⟨?_, .inr (.inl ⟨ha, ⟨l, hl, rfl⟩, h.symm⟩)⟩
      rcases h with rfl | h
      · rw [dom_eq_of_isFunc hf]
        exact ZFSet.pair_mem_prod.mpr ⟨hω hn, (hιk y hy _ ha).1⟩
      · exact hSqP hz h
  have nv2 {y β π K s : Z} (hy : y ∈ Y) (hβ : β ∈ kp M κ) (hπ : π ∈ Pi M κ) (hK : K ∈ Sm M κ)
      (ha : ZFSet.pair β π ∈ y) : s ∈ nv M κ ι r y (ZFSet.pair β π) K ↔
        s ∈ Pts κ ∧ Rule M κ ρ W (ar M κ ι r y) y β π K s := by
    rw [ZFSet.mem_sep]
    refine and_congr_right fun hs ↦ ⟨?_, fun h ↦ .inr (.inr ⟨ha, β, hβ, π, hπ, rfl, ?_⟩)⟩
    · rintro (h | ⟨-, ⟨l, -, he⟩, -⟩ | ⟨-, γ, hγ, π', hπ', he, h⟩)
      · exact (h.1 ha).elim
      · exact (hkk hβ (ZFSet.pair_inj.mp he).1.symm).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rw [hrv _ hβ] at h
        obtain ⟨-, y', -, π', -, K', -, s', -, he, h⟩ := ZFSet.mem_sep.mp h
        obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp he
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
        exact (rule hβ).mp h
    · rw [hrv _ hβ]
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hπ⟩,
        ZFSet.pair_mem_prod.mpr ⟨hK, hs⟩⟩, y, hy, π, hπ, K, hK, s, hs, rfl, (rule hβ).mpr h⟩
  have nvR {y a z : Z} (hy : y ∈ Y) (haz : ZFSet.pair a z ∈ Rl M κ) :
      ZFSet.pair a (nv M κ ι r y a z) ∈ Rl M κ := by
    have hyM := trans hY hy
    rcases mem_Rl.mp haz with ⟨⟨l, hl, rfl⟩, hz⟩ | ⟨⟨β, hβ, π, hπ, rfl⟩, hz⟩
    · by_cases ha : ZFSet.pair (kp M κ) l ∈ y
      · refine mem_Rl.mpr (.inl ⟨⟨l, hl, rfl⟩, ?_⟩)
        rw [nv1 hy hl hz ha]
        obtain ⟨hzM, n, hn, hf⟩ := (mem_Sq hκ).mp hz
        have hd := dom_eq_of_isFunc hf
        have hv := (hιk y hy _ ha).1
        have hfn := isFunction_insert_pair (b := apply (apply ι y) (ZFSet.pair (kp M κ) l))
          (isFunction_of_isFunc hf) (hd ▸ ZFSet.mem_irrefl n)
        have h' := hfn.isFunc_dom_ran
        rw [hd, dom_insert_pair, hd] at h'
        rw [hd]
        refine (mem_Sq hκ).mpr ⟨insert_mem (pair_mem (trans omega_mem hn) (trans hκ hv)) hzM, _,
          ZFSet.omega_succ hn, isFunc_mono h' fun b hb ↦ ?_⟩
        obtain ⟨a, h⟩ := mem_ran.mp hb
        rcases ZFSet.mem_insert_iff.mp h with h | h
        · exact (ZFSet.pair_inj.mp h).2 ▸ hv
        · exact (ZFSet.pair_mem_prod.mp (hf.1 h)).2
      · rw [nv0 (hSqP hz) ha]
        exact haz
    · by_cases ha : ZFSet.pair β π ∈ y
      · refine mem_Rl.mpr (.inr ⟨⟨β, hβ, π, hπ, rfl⟩, ?_⟩)
        have hzM := trans h4 hz
        have hβM := trans h2 hβ
        have hπM := trans h3 hπ
        have hm : nv M κ ι r y (ZFSet.pair β π) z ∈ M :=
          sep_mem_of_definable (by zfdef) (prod_mem hκ hκ)
        refine (mem_Sm hκ).mpr ⟨hm, ZFSet.sep_subset, (N.small y hy).of_inj hκ hm hyM
          (hasInjectionIn_of_selector hm hyM (P := fun s x ↦ Ev M κ (ar M κ ι r y) x s)
            (by zfdef) (fun s hs ↦ ?_) ?_)⟩
        · obtain ⟨-, x, -, hx, -, h, -⟩ := (nv2 hy hβ hπ hz ha).mp hs
          exact ⟨x, hx, h⟩
        · rintro s - s' - x - ⟨g, -, t, ht, rfl, h⟩ ⟨g', -, t', -, he, h'⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact ((mem_Tm hκ).mp ht).2.2.1.2 _ _ _ h h'
      · rw [nv0 ((mem_Sm hκ).mp hz).2.1 ha]
        exact haz
  have RDV {a z : Z} (h : ZFSet.pair a z ∈ Rl M κ) : a ∈ Dm M κ ∧ z ∈ Vl M κ :=
    (mem_Rl.mp h).elim (fun h ↦ ⟨mem_Dm.mpr (.inl h.1), ZFSet.mem_union.mpr (.inl h.2)⟩)
      fun h ↦ ⟨mem_Dm.mpr (.inr h.1), ZFSet.mem_union.mpr (.inr h.2)⟩
  let T := ZFSet.sep (fun p ↦ ∃ y ∈ Y, ∃ a ∈ Dm M κ, ∃ z ∈ Vl M κ, ZFSet.pair a z ∈ Rl M κ ∧
      p = ZFSet.pair (ZFSet.pair (ZFSet.pair y a) z) (nv M κ ι r y a z))
    (ZFSet.prod (ZFSet.prod (ZFSet.prod Y (Dm M κ)) (Vl M κ)) (Vl M κ))
  have hT : T ∈ M := sep_mem_of_definable (by zfdef) (prod_mem (prod_mem (prod_mem hY h9) h10) h10)
  have hTf : IsFunction T := by
    refine ⟨fun p hp ↦ ?_, fun q b b' h h' ↦ ?_⟩
    · obtain ⟨-, y, -, a, -, z, -, -, rfl⟩ := ZFSet.mem_sep.mp hp
      exact ⟨_, _, rfl⟩
    · obtain ⟨-, y, -, a, -, z, -, -, he⟩ := ZFSet.mem_sep.mp h
      obtain ⟨-, y', -, a', -, z', -, -, he'⟩ := ZFSet.mem_sep.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨he1, rfl⟩ := ZFSet.pair_inj.mp he'
      obtain ⟨he2, rfl⟩ := ZFSet.pair_inj.mp he1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
      rfl
  have hv {y a z : Z} (hy : y ∈ Y) (h : ZFSet.pair a z ∈ Rl M κ) :
      val T y a z = nv M κ ι r y a z := by
    refine apply_eq_of_mem hTf (ZFSet.mem_sep.mpr ⟨?_, y, hy, a, (RDV h).1, z, (RDV h).2, h, rfl⟩)
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hy, (RDV h).1⟩, (RDV h).2⟩, (RDV (nvR hy h)).2⟩
  have hSX {g : Z} (hg : g ∈ X M κ (Rl M κ)) : g ⊆ Rl M κ ∧ IsFunction g :=
    ⟨((mem_powersetIn h8).mp (ZFSet.mem_sep.mp hg).1).2, (ZFSet.mem_sep.mp hg).2.1⟩
  have hact {y g : Z} (hy : y ∈ Y) (hg : g ∈ X M κ (Rl M κ)) :
      act T (Rl M κ) y g = ar M κ ι r y g :=
    sep_congr fun p _ ↦ exists_congr fun a ↦ and_congr_right fun ha ↦ by
      rw [hv hy ((hSX hg).1 (pair_apply_mem (hSX hg).2 ha))]
  have evT {y x s : Z} (hy : y ∈ Y) :
      Ev M κ (act T (Rl M κ) y) x s ↔ Ev M κ (ar M κ ι r y) x s :=
    exists_congr fun g ↦ and_congr_right fun hg ↦ by rw [hact hy hg]
  have ruleT {β y π K s : Z} (hy : y ∈ Y) :
      Rule M κ ρ W (act T (Rl M κ) y) y β π K s ↔ Rule M κ ρ W (ar M κ ι r y) y β π K s :=
    exists_congr fun x ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr (evT hy) (and_congr_left' (forall₂_congr fun x' _ ↦ forall₂_congr fun _ _ ↦
        imp_congr_left (evT hy)))
  refine ⟨ρ, ι, W, Y, U, T, ⟨N.meas, hr, hpow, hfuns, h9, h10, h8, hT, fun p hp ↦ ?_, hVκ,
    N.small, fun y hy a z h ↦ ?_, fun y hy a z h ha ↦ ?_⟩, N, hρ, hW, hWC, ?_, hpar, hιk, hιi, ?_⟩
  · have : ∃ a z, p = ZFSet.pair a z := by
      rcases ZFSet.mem_union.mp hp with h | h <;>
        obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp h <;> exact ⟨a, b, rfl⟩
    obtain ⟨a, z, rfl⟩ := this
    exact ZFSet.pair_mem_prod.mpr (RDV hp)
  · rw [hv hy h]
    exact nvR hy h
  · rw [hv hy h]
    refine nv0 ?_ ha
    rcases mem_Rl.mp h with h | h
    exacts [hSqP h.2, ((mem_Sm hκ).mp h.2).2.1]
  · intro y hy l hl z hz ha
    rw [hv hy (mem_Rl.mpr (.inl ⟨⟨l, hl, rfl⟩, hz⟩))]
    exact nv1 hy hl hz ha
  · intro y hy β hβ π hπ K hK ha s
    rw [hv hy (mem_Rl.mpr (.inr ⟨⟨β, hβ, π, hπ, rfl⟩, hK⟩)), nv2 hy hβ hπ hK ha]
    exact and_congr_right fun _ ↦ (ruleT hy).symm

/-! ### States -/

/-- The least relation on pairs of a function and an index which relates pairs deciding the same
value and is closed under almost all steps, with its basic properties. -/
private theorem relation {κ D V R Y U T : Z} (S : Sys M κ D V R Y U T) {N : Z} (hN : N ∈ M)
    (hNs : ∀ g ∈ N, AE U fun y ↦ act T R y g ∈ N) {dec : Z → Z → Z → Prop}
    (hd : Definable3 M dec) {v : Z → Prop} (hv : Definable1 M v)
    (d1 : ∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ ν ∈ κ, dec g i ν → AE U fun y ↦ dec (act T R y g) i ν)
    (d2 : ∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ ν ∈ κ, (AE U fun y ↦ dec (act T R y g) i ν) → dec g i ν)
    (d3 : ∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ ν ∈ κ, ∀ ν' ∈ κ, dec g i ν → dec g i ν' → ν = ν')
    (d4 : ∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ∀ ν ∈ κ, dec g i ν → dec g j ν →
      (v i ↔ v j)) :
    ∃ Q ∈ M, (∀ u ∈ ZFSet.prod N ZFSet.omega, ZFSet.pair u u ∈ Q) ∧
      (∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ g' ∈ N, ∀ i' ∈ ZFSet.omega, ∀ ν ∈ κ, dec g i ν →
        dec g' i' ν → ZFSet.pair (ZFSet.pair g i) (ZFSet.pair g' i') ∈ Q) ∧
      (∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ g' ∈ N, ∀ i' ∈ ZFSet.omega,
        (AE U fun y ↦ ZFSet.pair (ZFSet.pair (act T R y g) i)
          (ZFSet.pair (act T R y g') i') ∈ Q) →
        ZFSet.pair (ZFSet.pair g i) (ZFSet.pair g' i') ∈ Q) ∧
      (∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ g' ∈ N, ∀ i' ∈ ZFSet.omega, ∀ ν ∈ κ,
        ZFSet.pair (ZFSet.pair g i) (ZFSet.pair g' i') ∈ Q → (dec g i ν ↔ dec g' i' ν)) ∧
      (∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ i' ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair g i) (ZFSet.pair g i') ∈ Q → (v i ↔ v i')) ∧
      (∀ u w, ZFSet.pair u w ∈ Q → ZFSet.pair w u ∈ Q) ∧
      ∀ u w, ∀ x ∈ ZFSet.prod N ZFSet.omega, ZFSet.pair u w ∈ Q → ZFSet.pair w x ∈ Q →
        ZFSet.pair u x ∈ Q := by
  have hκ := S.kM
  have hR := S.RM
  have hT := S.TM
  have hU := S.meas.UM
  have ho : ZFSet.omega ∈ M := omega_mem
  have hE := prod_mem hN ho
  have hEE := prod_mem hE hE
  set E := ZFSet.prod N ZFSet.omega with hEdef
  have mE {g i : Z} (hg : g ∈ N) (hi : i ∈ ZFSet.omega) : ZFSet.pair g i ∈ E :=
    ZFSet.pair_mem_prod.mpr ⟨hg, hi⟩
  let Closed (r : Z) := (∀ u ∈ E, ZFSet.pair u u ∈ r) ∧
    (∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ g' ∈ N, ∀ i' ∈ ZFSet.omega, ∀ ν ∈ κ, dec g i ν → dec g' i' ν →
      ZFSet.pair (ZFSet.pair g i) (ZFSet.pair g' i') ∈ r) ∧
    ∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ g' ∈ N, ∀ i' ∈ ZFSet.omega,
      (AE U fun y ↦ ZFSet.pair (ZFSet.pair (act T R y g) i) (ZFSet.pair (act T R y g') i') ∈ r) →
      ZFSet.pair (ZFSet.pair g i) (ZFSet.pair g' i') ∈ r
  let Q := ZFSet.sep (fun p ↦ ∀ r ∈ powersetIn M (ZFSet.prod E E), Closed r → p ∈ r)
    (ZFSet.prod E E)
  have hPE := powersetIn_mem hEE
  have hQ : Q ∈ M := sep_mem_of_definable (by zfdef [hd]) hEE
  have mQ {u w : Z} (hu : u ∈ E) (hw : w ∈ E) : ZFSet.pair u w ∈ Q ↔
      ∀ r ∈ powersetIn M (ZFSet.prod E E), Closed r → ZFSet.pair u w ∈ r := by
    rw [ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hu, hw⟩)]
  have c0 {u : Z} (hu : u ∈ E) : ZFSet.pair u u ∈ Q := (mQ hu hu).mpr fun r _ h ↦ h.1 u hu
  have c1 {g i g' i' ν : Z} (hg : g ∈ N) (hi : i ∈ ZFSet.omega) (hg' : g' ∈ N)
      (hi' : i' ∈ ZFSet.omega) (hν : ν ∈ κ) (h : dec g i ν) (h' : dec g' i' ν) :
      ZFSet.pair (ZFSet.pair g i) (ZFSet.pair g' i') ∈ Q :=
    (mQ (mE hg hi) (mE hg' hi')).mpr fun r _ hr ↦ hr.2.1 g hg i hi g' hg' i' hi' ν hν h h'
  have c2 {g i g' i' : Z} (hg : g ∈ N) (hi : i ∈ ZFSet.omega) (hg' : g' ∈ N)
      (hi' : i' ∈ ZFSet.omega) (h : AE U fun y ↦ ZFSet.pair (ZFSet.pair (act T R y g) i)
        (ZFSet.pair (act T R y g') i') ∈ Q) : ZFSet.pair (ZFSet.pair g i) (ZFSet.pair g' i') ∈ Q :=
    (mQ (mE hg hi) (mE hg' hi')).mpr fun r hr hc ↦ hc.2.2 g hg i hi g' hg' i' hi'
      (h.mono fun y hy ↦ (ZFSet.mem_sep.mp hy).2 r hr hc)
  -- the relation is contained in every closed definable relation
  have ind {P : Z → Z → Prop} (hP : Definable2 M P) (p0 : ∀ u ∈ E, P u u)
      (p1 : ∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ g' ∈ N, ∀ i' ∈ ZFSet.omega, ∀ ν ∈ κ, dec g i ν →
        dec g' i' ν → P (ZFSet.pair g i) (ZFSet.pair g' i'))
      (p2 : ∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ g' ∈ N, ∀ i' ∈ ZFSet.omega,
        (AE U fun y ↦ (act T R y g ∈ N ∧ act T R y g' ∈ N) ∧
          P (ZFSet.pair (act T R y g) i) (ZFSet.pair (act T R y g') i')) →
        P (ZFSet.pair g i) (ZFSet.pair g' i')) {u w : Z} (h : ZFSet.pair u w ∈ Q) : P u w := by
    obtain ⟨huw, h⟩ := ZFSet.mem_sep.mp h
    let r := ZFSet.sep (fun p ↦ ∃ u ∈ E, ∃ w ∈ E, p = ZFSet.pair u w ∧ P u w) (ZFSet.prod E E)
    have hr : r ∈ M := sep_mem_of_definable (by zfdef [hP]) hEE
    have mr {u w : Z} : ZFSet.pair u w ∈ r ↔ (u ∈ E ∧ w ∈ E) ∧ P u w := by
      rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
      refine and_congr_right fun ⟨hu, hw⟩ ↦ ⟨?_, fun h ↦ ⟨u, hu, w, hw, rfl, h⟩⟩
      rintro ⟨u', -, w', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    refine (mr.mp (h r ((mem_powersetIn hEE).mpr ⟨hr, ZFSet.sep_subset⟩)
      ⟨fun u hu ↦ mr.mpr ⟨⟨hu, hu⟩, p0 u hu⟩, fun g hg i hi g' hg' i' hi' ν hν h h' ↦
        mr.mpr ⟨⟨mE hg hi, mE hg' hi'⟩, p1 g hg i hi g' hg' i' hi' ν hν h h'⟩,
        fun g hg i hi g' hg' i' hi' h ↦ mr.mpr ⟨⟨mE hg hi, mE hg' hi'⟩,
          p2 g hg i hi g' hg' i' hi' (h.mono fun y hy ↦ ?_)⟩⟩)).2
    obtain ⟨⟨h1, h2⟩, h3⟩ := mr.mp hy
    exact ⟨⟨(ZFSet.pair_mem_prod.mp h1).1, (ZFSet.pair_mem_prod.mp h2).1⟩, h3⟩
  -- related pairs decide the same values
  have e1 {g i g' i' ν : Z} (hg : g ∈ N) (hi : i ∈ ZFSet.omega) (hg' : g' ∈ N)
      (hi' : i' ∈ ZFSet.omega) (hν : ν ∈ κ)
      (h : ZFSet.pair (ZFSet.pair g i) (ZFSet.pair g' i') ∈ Q) : dec g i ν ↔ dec g' i' ν := by
    refine ind (P := fun u w ↦ ∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ g' ∈ N, ∀ i' ∈ ZFSet.omega, ∀ ν ∈ κ,
      u = ZFSet.pair g i → w = ZFSet.pair g' i' → (dec g i ν ↔ dec g' i' ν)) (by zfdef [hd])
      ?_ ?_ ?_ h g hg i hi g' hg' i' hi' ν hν rfl rfl
    · rintro u - g - i - g' - i' - ν - rfl he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rfl
    · intro g hg i hi g' hg' i' hi' ν hν h h' a _ b _ a' _ b' _ ν' hν' he he'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      constructor <;> intro h2
      · exact d3 _ hg _ hi _ hν _ hν' h h2 ▸ h'
      · exact d3 _ hg' _ hi' _ hν _ hν' h' h2 ▸ h
    · intro g hg i hi g' hg' i' hi' h a _ b _ a' _ b' _ ν hν he he'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      constructor <;> intro h2
      · exact d2 _ hg' _ hi' ν hν ((h.and S.meas (d1 _ hg _ hi ν hν h2)).mono fun y hy ↦
          (hy.1.2 _ hy.1.1.1 _ hi _ hy.1.1.2 _ hi' ν hν rfl rfl).mp hy.2)
      · exact d2 _ hg _ hi ν hν ((h.and S.meas (d1 _ hg' _ hi' ν hν h2)).mono fun y hy ↦
          (hy.1.2 _ hy.1.1.1 _ hi _ hy.1.1.2 _ hi' ν hν rfl rfl).mpr hy.2)
  have e2 {g i i' : Z} (hg : g ∈ N) (hi : i ∈ ZFSet.omega) (hi' : i' ∈ ZFSet.omega)
      (h : ZFSet.pair (ZFSet.pair g i) (ZFSet.pair g i') ∈ Q) : v i ↔ v i' := by
    refine ind (P := fun u w ↦ ∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ i' ∈ ZFSet.omega,
      u = ZFSet.pair g i → w = ZFSet.pair g i' → (v i ↔ v i')) (by zfdef [hv])
      ?_ ?_ ?_ h g hg i hi i' hi' rfl rfl
    · rintro u - g - i - i' - rfl he
      rw [(ZFSet.pair_inj.mp he).2]
    · intro g hg i hi g' hg' i' hi' ν hν h h' a _ b _ b' _ he he'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact d4 _ hg _ hi _ hi' ν hν h h'
    · intro g hg i hi g' hg' i' hi' h a _ b _ b' _ he he'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      obtain ⟨y, -, hy⟩ := S.meas.ex h
      exact hy.2 _ hy.1.1 _ hi _ hi' rfl rfl
  have e3 {g i g' i' : Z} (hg : g ∈ N) (hi : i ∈ ZFSet.omega) (hg' : g' ∈ N)
      (hi' : i' ∈ ZFSet.omega) (h : ZFSet.pair (ZFSet.pair g i) (ZFSet.pair g' i') ∈ Q) :
      AE U fun y ↦ ZFSet.pair (ZFSet.pair (act T R y g) i) (ZFSet.pair (act T R y g') i') ∈ Q := by
    refine ind (P := fun u w ↦ ∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ g' ∈ N, ∀ i' ∈ ZFSet.omega,
      u = ZFSet.pair g i → w = ZFSet.pair g' i' → AE U fun y ↦
        ZFSet.pair (ZFSet.pair (act T R y g) i) (ZFSet.pair (act T R y g') i') ∈ Q) (by zfdef)
      ?_ ?_ ?_ h g hg i hi g' hg' i' hi' rfl rfl
    · rintro u - g hg i hi g' - i' - rfl he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (hNs g hg).mono fun y hy ↦ c0 (mE hy hi)
    · intro g hg i hi g' hg' i' hi' ν hν h h' a _ b _ a' _ b' _ he he'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact (((hNs _ hg).and S.meas (hNs _ hg')).and S.meas ((d1 _ hg _ hi ν hν h).and S.meas
        (d1 _ hg' _ hi' ν hν h'))).mono fun y hy ↦ c1 hy.1.1 hi hy.1.2 hi' hν hy.2.1 hy.2.2
    · intro g hg i hi g' hg' i' hi' h a _ b _ a' _ b' _ he he'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact h.mono fun y hy ↦ c2 hy.1.1 hi hy.1.2 hi'
        (hy.2 _ hy.1.1 _ hi _ hy.1.2 _ hi' rfl rfl)
  have e4 {u w : Z} (h : ZFSet.pair u w ∈ Q) : ZFSet.pair w u ∈ Q := by
    refine ind (P := fun u w ↦ ZFSet.pair w u ∈ Q) (by zfdef) (fun u hu ↦ c0 hu)
      (fun g hg i hi g' hg' i' hi' ν hν h h' ↦ c1 hg' hi' hg hi hν h' h)
      (fun g hg i hi g' hg' i' hi' h ↦ c2 hg' hi' hg hi (h.mono fun y hy ↦ hy.2)) h
  have e5 {u w x : Z} (hx : x ∈ E) (h : ZFSet.pair u w ∈ Q) (h' : ZFSet.pair w x ∈ Q) :
      ZFSet.pair u x ∈ Q := by
    refine ind (P := fun u w ↦ ∀ x ∈ E, ZFSet.pair w x ∈ Q → ZFSet.pair u x ∈ Q) (by zfdef)
      (fun u _ x _ h ↦ h) (fun g hg i hi g' hg' i' hi' ν hν h h' x hx h2 ↦ ?_)
      (fun g hg i hi g' hg' i' hi' h x hx h2 ↦ ?_) h x hx h'
    · obtain ⟨g'', hg'', i'', hi'', rfl⟩ := ZFSet.mem_prod.mp hx
      exact c1 hg hi hg'' hi'' hν h ((e1 hg' hi' hg'' hi'' hν h2).mp h')
    · obtain ⟨g'', hg'', i'', hi'', rfl⟩ := ZFSet.mem_prod.mp hx
      exact c2 hg hi hg'' hi'' (((h.and S.meas (e3 hg' hi' hg'' hi'' h2)).and S.meas
        (hNs g'' hg'')).mono fun y hy ↦ hy.1.1.2 _ (mE hy.2 hi'') hy.1.2)
  exact ⟨Q, hQ, fun _ ↦ c0, fun _ hg _ hi _ hg' _ hi' _ hν ↦ c1 hg hi hg' hi' hν,
    fun _ hg _ hi _ hg' _ hi' ↦ c2 hg hi hg' hi', fun _ hg _ hi _ hg' _ hi' _ hν ↦
    e1 hg hi hg' hi' hν, fun _ hg _ hi _ hi' ↦ e2 hg hi hi', fun _ _ ↦ e4, fun _ _ _ hx ↦ e5 hx⟩

/-- The states of an undecided sequence. Let a set `N` of functions be closed under almost all
steps, and let functions decide values of a sequence, consistently with a pattern `v`. Then there
are at most `κ` states which show the decided values, which are determined by the states after
almost all steps, and which respect the pattern. -/
private theorem states {κ D V R Y U T : Z} (S : Sys M κ D V R Y U T) {N : Z} (hN : N ∈ M)
    (hNX : N ⊆ X M κ R) (hNk : HasInjectionIn M N κ)
    (hNs : ∀ g ∈ N, AE U fun y ↦ act T R y g ∈ N) {dec : Z → Z → Z → Prop}
    (hd : Definable3 M dec) {v : Z → Prop} (hv : Definable1 M v)
    (d1 : ∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ ν ∈ κ, dec g i ν → AE U fun y ↦ dec (act T R y g) i ν)
    (d2 : ∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ ν ∈ κ, (AE U fun y ↦ dec (act T R y g) i ν) → dec g i ν)
    (d3 : ∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ ν ∈ κ, ∀ ν' ∈ κ, dec g i ν → dec g i ν' → ν = ν')
    (d4 : ∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ∀ ν ∈ κ, dec g i ν → dec g j ν →
      (v i ↔ v j)) :
    ∃ st ∈ M, ZFSet.IsFunc (ZFSet.prod N ZFSet.omega) (Pts κ) st ∧
      (∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ ν ∈ κ, dec g i ν →
        apply st (ZFSet.pair g i) = ZFSet.pair ∅ ν) ∧
      (∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ g' ∈ N, ∀ i' ∈ ZFSet.omega,
        (AE U fun y ↦ apply st (ZFSet.pair (act T R y g) i) =
          apply st (ZFSet.pair (act T R y g') i')) →
        apply st (ZFSet.pair g i) = apply st (ZFSet.pair g' i')) ∧
      ∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
        apply st (ZFSet.pair g i) = apply st (ZFSet.pair g j) → (v i ↔ v j) := by
  have hκ := S.kM
  have hR := S.RM
  have hT := S.TM
  have hU := S.meas.UM
  have ho : ZFSet.omega ∈ M := omega_mem
  have hE := prod_mem hN ho
  set E := ZFSet.prod N ZFSet.omega with hEdef
  have mE {g i : Z} (hg : g ∈ N) (hi : i ∈ ZFSet.omega) : ZFSet.pair g i ∈ E :=
    ZFSet.pair_mem_prod.mpr ⟨hg, hi⟩
  obtain ⟨Q, hQ, c0, c1, c2, e1, e2, e4, e5⟩ := relation S hN hNs hd hv d1 d2 d3 d4
  -- the states
  have h0 : ∅ ∈ κ := S.kω ZFSet.omega_zero
  rcases ZFSet.eq_empty_or_nonempty N with rfl | ⟨g₀, hg₀⟩
  · have h : ZFSet.pair ∅ ∅ ∈ Pts κ := ZFSet.pair_mem_prod.mpr ⟨h0, h0⟩
    have hP : Pts κ ∈ M := prod_mem hκ hκ
    obtain ⟨st, hst, hsf, -⟩ := exists_selector_of_definable hE hP (P := fun _ _ ↦ True)
      (by zfdef) fun _ _ ↦ ⟨_, h, trivial⟩
    exact ⟨st, hst, hsf, fun g hg ↦ (ZFSet.notMem_empty g hg).elim,
      fun g hg ↦ (ZFSet.notMem_empty g hg).elim, fun g hg ↦ (ZFSet.notMem_empty g hg).elim⟩
  obtain ⟨q, hq, hqf, hqs⟩ := hasSurjectionIn_of_hasInjectionIn hE hκ (mE hg₀ ZFSet.omega_zero)
    (hasInjectionIn_prod_of_bounds hκ S.kc S.kω hN ho hNk (hasInjectionIn_of_subset ho S.kω))
  obtain ⟨o, hok, hon⟩ : ∃ o ∈ κ, o ≠ ∅ :=
    ⟨_, S.kω singleton_empty_mem_omega,
      fun h ↦ ZFSet.notMem_empty ∅ (by
        have h' : (∅ : Z) ∈ ({∅} : Z) := ZFSet.mem_singleton.mpr rfl
        rwa [h] at h')⟩
  have hoM := trans hκ hok
  have hP : Pts κ ∈ M := prod_mem hκ hκ
  let St (g i s : Z) := (∃ ν ∈ κ, dec g i ν ∧ s = ZFSet.pair ∅ ν) ∨
    ((∀ ν ∈ κ, ¬ dec g i ν) ∧ ∃ j ∈ κ, s = ZFSet.pair o j ∧
      ZFSet.pair (apply q j) (ZFSet.pair g i) ∈ Q ∧
      ∀ k ∈ j, ZFSet.pair (apply q k) (ZFSet.pair g i) ∉ Q)
  obtain ⟨st, hst, hsf, hss⟩ := exists_selector_of_definable hE hP
    (P := fun u s ↦ ∀ g ∈ N, ∀ i ∈ ZFSet.omega, u = ZFSet.pair g i → St g i s)
    (by zfdef [hd]) fun u hu ↦ by
      obtain ⟨g, hg, i, hi, rfl⟩ := ZFSet.mem_prod.mp hu
      have hgM := trans hN hg
      have hiM := trans ho hi
      have : ∃ s ∈ Pts κ, St g i s := by
        by_cases h : ∃ ν ∈ κ, dec g i ν
        · obtain ⟨ν, hν, h⟩ := h
          exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨h0, hν⟩, .inl ⟨ν, hν, h, rfl⟩⟩
        · push Not at h
          let J := ZFSet.sep (fun j ↦ ZFSet.pair (apply q j) (ZFSet.pair g i) ∈ Q) κ
          have hJ : J ≠ ∅ := by
            obtain ⟨j, hj, hjq⟩ := hqs _ hu
            intro he
            refine ZFSet.notMem_empty j (he ▸ ZFSet.mem_sep.mpr ⟨hj, ?_⟩)
            rw [apply_eq_of_mem (isFunction_of_isFunc hqf) hjq]
            exact c0 _ hu
          obtain ⟨j, hj, hjm⟩ := ZFSet.regularity J hJ
          obtain ⟨hjk, hjQ⟩ := ZFSet.mem_sep.mp hj
          refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hok, hjk⟩, .inr ⟨h, j, hjk, rfl, hjQ, fun k hk hkQ ↦
            ZFSet.notMem_empty k (hjm ▸ ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr
              ⟨S.kc.1.isTransitive _ hjk hk, hkQ⟩, hk⟩)⟩⟩
      obtain ⟨s, hs, h⟩ := this
      refine ⟨s, hs, fun g' _ i' _ he ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
  have hs {g i : Z} (hg : g ∈ N) (hi : i ∈ ZFSet.omega) : St g i (apply st (ZFSet.pair g i)) :=
    hss _ (mE hg hi) g hg i hi rfl
  have s1 {g i ν : Z} (hg : g ∈ N) (hi : i ∈ ZFSet.omega) (hν : ν ∈ κ) (h : dec g i ν) :
      apply st (ZFSet.pair g i) = ZFSet.pair ∅ ν := by
    rcases hs hg hi with ⟨ν', hν', h', he⟩ | ⟨h', -⟩
    · rw [he, d3 g hg i hi ν hν ν' hν' h h']
    · exact (h' ν hν h).elim
  have s2 {g i g' i' : Z} (hg : g ∈ N) (hi : i ∈ ZFSet.omega) (hg' : g' ∈ N)
      (hi' : i' ∈ ZFSet.omega)
      (h : apply st (ZFSet.pair g i) = apply st (ZFSet.pair g' i')) :
      ZFSet.pair (ZFSet.pair g i) (ZFSet.pair g' i') ∈ Q := by
    rcases hs hg hi with ⟨ν, hν, h1, he⟩ | ⟨-, j, -, he, h1, -⟩ <;>
      rcases hs hg' hi' with ⟨ν', hν', h1', he'⟩ | ⟨-, j', -, he', h1', -⟩ <;>
      obtain ⟨h2, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans (h.trans he'))
    · exact c1 _ hg _ hi _ hg' _ hi' _ hν h1 h1'
    · exact (hon h2.symm).elim
    · exact (hon h2).elim
    · exact e5 _ _ _ (mE hg' hi') (e4 _ _ h1) h1'
  have s3 {g i g' i' : Z} (hg : g ∈ N) (hi : i ∈ ZFSet.omega) (hg' : g' ∈ N)
      (hi' : i' ∈ ZFSet.omega) (h : ZFSet.pair (ZFSet.pair g i) (ZFSet.pair g' i') ∈ Q) :
      apply st (ZFSet.pair g i) = apply st (ZFSet.pair g' i') := by
    rcases hs hg hi with ⟨ν, hν, h1, he⟩ | ⟨hn, j, hj, he, h1, hm⟩
    · rw [he, s1 hg' hi' hν ((e1 _ hg _ hi _ hg' _ hi' _ hν h).mp h1)]
    · rcases hs hg' hi' with ⟨ν', hν', h1', he'⟩ | ⟨-, j', hj', he', h1', hm'⟩
      · exact (hn ν' hν' ((e1 _ hg _ hi _ hg' _ hi' _ hν' h).mpr h1')).elim
      · rcases (S.kc.1.mem hj).mem_trichotomous (S.kc.1.mem hj') with h2 | rfl | h2
        · exact (hm' j h2 (e5 _ _ _ (mE hg' hi') h1 h)).elim
        · rw [he, he']
        · exact (hm j' h2 (e5 _ _ _ (mE hg hi) h1' (e4 _ _ h))).elim
  exact ⟨st, hst, hsf, fun g hg i hi ν hν h ↦ s1 hg hi hν h, fun g hg i hi g' hg' i' hi' h ↦
    s3 hg hi hg' hi' (c2 _ hg _ hi _ hg' _ hi'
      (((hNs g hg).and S.meas (hNs g' hg')).and S.meas h |>.mono
      fun y hy ↦ s2 hy.1.1 hi hy.1.2 hi' hy.2)),
    fun g hg i hi j hj h ↦ e2 _ hg _ hi _ hj (s2 hg hi hg hj h)⟩

/-! ### A column which records a pattern -/

private theorem Sys.act_insert {κ D V R Y U T : Z} (S : Sys M κ D V R Y U T) {y g ζ K : Z}
    (hy : y ∈ Y) (hg : g ∈ X M κ R) (hi : insert (ZFSet.pair ζ K) g ∈ X M κ R) (hζ : ζ ∉ dom g) :
    act T R y (insert (ZFSet.pair ζ K) g) = insert (ZFSet.pair ζ (val T y ζ K)) (act T R y g) := by
  have hf := (S.mem_X.mp hi).2.2.1
  have hgf := (S.mem_X.mp hg).2.2.1
  have hv : apply (insert (ZFSet.pair ζ K) g) ζ = K := apply_eq_of_mem hf (ZFSet.mem_insert _ _)
  have hs : g ⊆ insert (ZFSet.pair ζ K) g := fun _ h ↦ ZFSet.mem_insert_iff.mpr (.inr h)
  ext p
  constructor
  · intro hp
    obtain ⟨a, b, rfl⟩ := (S.act_fun hy hi).1 p hp
    obtain ⟨ha, rfl⟩ := (S.pair_act hy hi).mp hp
    rw [dom_insert_pair, ZFSet.mem_insert_iff] at ha
    rcases ha with rfl | ha
    · rw [hv]
      exact ZFSet.mem_insert _ _
    · rw [apply_of_subset hgf hf hs ha]
      exact ZFSet.mem_insert_iff.mpr (.inr ((S.pair_act hy hg).mpr ⟨ha, rfl⟩))
  · intro hp
    rcases ZFSet.mem_insert_iff.mp hp with rfl | hp
    · refine (S.pair_act hy hi).mpr ⟨?_, by rw [hv]⟩
      rw [dom_insert_pair]
      exact ZFSet.mem_insert _ _
    · exact S.act_mono hy hg hi hs hp

/-- The code `x` is the first one of level `β` in `y` with the value `s`. -/
private abbrev Fst (M : Set Z) [TransitiveModel M] (κ W : Z) (A : Z → Z) (y β s x : Z) : Prop :=
  x ∈ Cd M κ ∧ x ∈ y ∧ Lev M κ β x ∧ Ev M κ A x s ∧
    ∀ x' ∈ Cd M κ, x' ∈ y → Lev M κ β x' → Ev M κ A x' s → x' = x ∨ ZFSet.pair x x' ∈ W

private theorem Fst.unique {κ W y β s x x' : Z} {A : Z → Z} (hW : IsStrictWellOrder (Cd M κ) W)
    (h : Fst M κ W A y β s x) (h' : Fst M κ W A y β s x') : x = x' := by
  rcases h.2.2.2.2 x' h'.1 h'.2.1 h'.2.2.1 h'.2.2.2.1 with h1 | h1
  · exact h1.symm
  · rcases h'.2.2.2.2 x h.1 h.2.1 h.2.2.1 h.2.2.2.1 with h2 | h2
    · exact h2
    · exact (hW.2.1 x h.1 (hW.2.2.1 x h.1 x' h'.1 x h.1 h1 h2)).elim

private theorem Fst.exists {κ W y β s x : Z} {A : Z → Z} (hW : IsStrictWellOrder (Cd M κ) W)
    (hx : x ∈ Cd M κ) (hy : x ∈ y) (hl : Lev M κ β x) (he : Ev M κ A x s) :
    ∃ x, Fst M κ W A y β s x := by
  let J : Set {z : Z // z ∈ Cd M κ} := {x | x.val ∈ y ∧ Lev M κ β x.val ∧ Ev M κ A x.val s}
  have hJ : J.Nonempty := ⟨⟨x, hx⟩, hy, hl, he⟩
  obtain ⟨h1, h2, h3⟩ := hW.2.2.2.2.min_mem J hJ
  refine ⟨_, (hW.2.2.2.2.min J hJ).property, h1, h2, h3, fun x' hx' hy' hl' he' ↦ ?_⟩
  have hn := hW.2.2.2.2.not_lt_min J (x := ⟨x', hx'⟩) ⟨hy', hl', he'⟩
  rcases hW.2.2.2.1 x' hx' _ (hW.2.2.2.2.min J hJ).property with h | h | h
  exacts [(hn h).elim, .inl h, .inr h]

private theorem Ev.unique {κ x s s' : Z} (hκ : κ ∈ M) {A : Z → Z} (h : Ev M κ A x s)
    (h' : Ev M κ A x s') : s = s' := by
  obtain ⟨g, -, t, ht, rfl, h⟩ := h
  obtain ⟨g', -, t', -, he, h'⟩ := h'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ((mem_Tm hκ).mp ht).2.2.1.2 _ _ _ h h'

section Capture

variable {κ ρ ι W Y U T : Z} (c : Cap M κ ρ ι W Y U T)
include c

/-- Let a set `N` of functions of the domain of `p` be closed under almost all steps, and let `st`
be states for `N`. Then the states are transmitted by a column outside the domain of `p`. -/
private theorem Cap.column {N p st : Z} (hN : N ∈ M) (hNX : N ⊆ X M κ (Rl M κ))
    (hNk : HasInjectionIn M N κ) (hNs : ∀ g ∈ N, AE U fun y ↦ act T (Rl M κ) y g ∈ N)
    (hNp : ∀ g ∈ N, dom g = dom p) (hp : p ∈ X M κ (Rl M κ)) (hst : st ∈ M)
    (hsf : ZFSet.IsFunc (ZFSet.prod N ZFSet.omega) (Pts κ) st)
    (hb : ∀ g ∈ N, ∀ i ∈ ZFSet.omega, ∀ g' ∈ N, ∀ i' ∈ ZFSet.omega,
      (AE U fun y ↦ apply st (ZFSet.pair (act T (Rl M κ) y g) i) =
        apply st (ZFSet.pair (act T (Rl M κ) y g') i')) →
      apply st (ZFSet.pair g i) = apply st (ZFSet.pair g' i')) :
    ∃ β ∈ kp M κ, ∃ π ∈ Pi M κ, ZFSet.pair β π ∉ dom p ∧ ∀ g ∈ N, ∀ K ∈ Sm M κ,
      AE U fun y ↦ act T (Rl M κ) y g ∈ N ∧ val T y (ZFSet.pair β π) K ∈ Sm M κ ∧
        ∀ i ∈ ZFSet.omega, apply st (ZFSet.pair (act T (Rl M κ) y g) i) ∈
          val T y (ZFSet.pair β π) K ↔ apply st (ZFSet.pair g i) ∈ K := by
  have S := c.S
  have hκ := S.kM
  have h1 := Lam_M hκ
  have h2 := kp_M hκ
  have h3 := Pi_M hκ
  have h4 := Sm_M hκ
  have h5 := Xl_M hκ
  have h6 := Tm_M hκ
  have h7 := Cd_M hκ
  have h8 := Rl_M hκ
  have hT := S.TM
  have hU := S.meas.UM
  have hW := c.WM
  have ho : ZFSet.omega ∈ M := omega_mem
  have hP : Pts κ ∈ M := prod_mem hκ hκ
  have hE := prod_mem hN ho
  have hEk := hasInjectionIn_prod_of_bounds hκ S.kc S.kω hN ho hNk
    (hasInjectionIn_of_subset ho S.kω)
  have hpM := trans h5 hp
  have hdM := dom_mem hpM
  have hsv {g i : Z} (hg : g ∈ N) (hi : i ∈ ZFSet.omega) : apply st (ZFSet.pair g i) ∈ Pts κ :=
    apply_mem_codomain hsf (ZFSet.pair_mem_prod.mpr ⟨hg, hi⟩)
  -- a level above the domain of `p`
  obtain ⟨β, hβ, hβb⟩ := exists_bound_of_regular h2
    (isRegularCardinalIn_cardSuccIn hκ S.kc S.kω) hdM
    ⟨κ, mem_cardSuccIn_of_isOrdinal hκ S.kc.1, (S.mem_X.mp hp).2.2.2⟩
    (R := fun a γ ↦ ∀ γ' ∈ kp M κ, ∀ π ∈ Pi M κ, a = ZFSet.pair γ' π → γ' = γ) (by zfdef)
    fun a _ ↦ by
      by_cases h : ∃ γ ∈ kp M κ, ∃ π ∈ Pi M κ, a = ZFSet.pair γ π
      · obtain ⟨γ, hγ, π, -, rfl⟩ := h
        exact ⟨γ, hγ, fun γ' _ π' _ he ↦ (ZFSet.pair_inj.mp he).1.symm⟩
      · have h0 : ∅ ∈ kp M κ := (isOrdinal_cardSuccIn hκ).isTransitive _
          (mem_cardSuccIn_of_isOrdinal hκ S.kc.1) (S.kω ZFSet.omega_zero)
        exact ⟨∅, h0, fun γ hγ π hπ he ↦ (h ⟨γ, hγ, π, hπ, he⟩).elim⟩
  have hβM := trans h2 hβ
  have hlev {g t : Z} (hg : g ∈ N) (ht : t ∈ Tm M κ) : Lev M κ β (ZFSet.pair g t) := by
    refine ⟨g, hNX hg, t, ht, rfl, fun a ha γ hγ π hπ he ↦ ?_⟩
    obtain ⟨δ, hδ, h⟩ := hβb a (hNp g hg ▸ ha)
    exact h γ hγ π hπ he ▸ hδ
  -- codes for the states
  have hcode (g : Z) (hg : g ∈ N) (i : Z) (hi : i ∈ ZFSet.omega) : ∃ x ∈ Cd M κ, Lev M κ β x ∧
      ∀ y, act T (Rl M κ) y g ∈ N → Ev M κ (act T (Rl M κ) y) x
        (apply st (ZFSet.pair (act T (Rl M κ) y g) i)) := by
    have hiM := trans ho hi
    let t := ZFSet.sep (fun q ↦ ∃ h ∈ N, q = ZFSet.pair h (apply st (ZFSet.pair h i)))
      (ZFSet.prod N (Pts κ))
    have ht : t ∈ M := sep_mem_of_definable (by zfdef) (prod_mem hN hP)
    have mt {h s : Z} : ZFSet.pair h s ∈ t ↔ h ∈ N ∧ s = apply st (ZFSet.pair h i) := by
      rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
      constructor
      · rintro ⟨-, h', hh, he⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨hh, rfl⟩
      · rintro ⟨hh, rfl⟩
        exact ⟨⟨hh, hsv hh hi⟩, h, hh, rfl⟩
    have htf : IsFunction t := by
      refine ⟨fun q hq ↦ ?_, fun a b b' hb hb' ↦ by rw [(mt.mp hb).2, (mt.mp hb').2]⟩
      obtain ⟨-, h, -, rfl⟩ := ZFSet.mem_sep.mp hq
      exact ⟨_, _, rfl⟩
    have htT : t ∈ Tm M κ := by
      refine (mem_Tm hκ).mpr ⟨ht, fun q hq ↦ ?_, htf, graph_card ht htf hκ
        (hasInjectionIn_trans (dom_mem ht) hN hκ (hasInjectionIn_of_subset (dom_mem ht)
          fun a ha ↦ ?_) hNk)⟩
      · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hq).1
        exact ZFSet.pair_mem_prod.mpr ⟨hNX ha, hb⟩
      · obtain ⟨b, hb⟩ := mem_dom.mp ha
        exact (mt.mp hb).1
    exact ⟨ZFSet.pair g t, ZFSet.pair_mem_prod.mpr ⟨hNX hg, htT⟩, hlev hg htT, fun y hy ↦
      ⟨g, hNX hg, t, htT, rfl, mt.mpr ⟨hy, rfl⟩⟩⟩
  -- the first codes with given values are almost constant
  obtain ⟨m, hm, hmf, hms⟩ := exists_selector_of_definable hE h7
    (P := fun u x ↦ ∀ g ∈ N, ∀ i ∈ ZFSet.omega, u = ZFSet.pair g i → AE U fun y ↦
      Fst M κ W (act T (Rl M κ) y) y β (apply st (ZFSet.pair (act T (Rl M κ) y g) i)) x)
    (by zfdef) fun u hu ↦ by
      obtain ⟨g, hg, i, hi, rfl⟩ := ZFSet.mem_prod.mp hu
      have hgM := trans hN hg
      have hiM := trans ho hi
      obtain ⟨x, hx, hxl, hxe⟩ := hcode g hg i hi
      obtain ⟨a, -, ha⟩ := c.N.normal (fun y x ↦ Fst M κ W (act T (Rl M κ) y) y β
        (apply st (ZFSet.pair (act T (Rl M κ) y g) i)) x) (by zfdef)
        (((c.N.fine x (ZFSet.mem_union.mpr (.inr hx))).and S.meas (hNs g hg)).mono fun y hy ↦
          let ⟨x', h⟩ := Fst.exists c.WC hx hy.1 hxl (hxe y hy.2)
          ⟨x', h.2.1, h⟩)
      obtain ⟨y, -, hy⟩ := S.meas.ex ha
      refine ⟨a, hy.1, fun g' _ i' _ he ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ha
  have hmE := dom_eq_of_isFunc hmf
  have hmF := isFunction_of_isFunc hmf
  have hrm := ran_mem hm
  -- the state before the step is a function of the first code
  obtain ⟨φ, hφ, hφf, hφs⟩ := exists_selector_of_definable hrm hP
    (P := fun x s ↦ ∀ u ∈ ZFSet.prod N ZFSet.omega, apply m u = x → apply st u = s) (by zfdef)
    fun x hx ↦ by
      obtain ⟨u, hu, rfl⟩ := (mem_ran_iff hmF).mp hx
      rw [hmE] at hu
      refine ⟨_, apply_mem_codomain hsf hu, fun w hw he ↦ ?_⟩
      obtain ⟨g, hg, i, hi, rfl⟩ := ZFSet.mem_prod.mp hu
      obtain ⟨g', hg', i', hi', rfl⟩ := ZFSet.mem_prod.mp hw
      refine hb g' hg' i' hi' g hg i hi (((hms _ hw g' hg' i' hi' rfl).and S.meas
        (hms _ hu g hg i hi rfl)).mono fun y hy ↦ ?_)
      rw [he] at hy
      exact Ev.unique hκ hy.1.2.2.2.1 hy.2.2.2.2.1
  obtain ⟨π, hπ, hπs⟩ := c.par _ hrm (ran_subset_of_isFunc hmf) (hasInjectionIn_trans hrm hE hκ
    (hasInjectionIn_ran_of_func hE hm hmf) hEk) φ hφ hφf
  have hπs {u : Z} (hu : u ∈ ZFSet.prod N ZFSet.omega) :
      apply ρ (ZFSet.pair π (apply m u)) = apply st u := by
    have h := (mem_ran_iff hmF).mpr ⟨u, hmE ▸ hu, rfl⟩
    rw [hπs _ h, hφs _ h u hu rfl]
  have hπM := trans h3 hπ
  refine ⟨β, hβ, π, hπ, fun h ↦ ?_, fun g hg K hK ↦ ?_⟩
  · obtain ⟨γ, hγ, h⟩ := hβb _ h
    exact ZFSet.mem_irrefl _ (h β hβ π hπ rfl ▸ hγ)
  have hgM := trans hN hg
  have hζA : ZFSet.pair β π ∈ Am M κ := ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
    (.inr (mem_Dm.mpr (.inr ⟨β, hβ, π, hπ, rfl⟩)))))
  have hζK : ZFSet.pair (ZFSet.pair β π) K ∈ Rl M κ :=
    mem_Rl.mpr (.inr ⟨⟨β, hβ, π, hπ, rfl⟩, hK⟩)
  have hfirst := S.meas.forall_lt ho ⟨_, S.reg.2, hasInjectionIn_refl ho⟩
    (P := fun i y ↦ Fst M κ W (act T (Rl M κ) y) y β
      (apply st (ZFSet.pair (act T (Rl M κ) y g) i)) (apply m (ZFSet.pair g i))) (by zfdef)
    fun i hi ↦ hms _ (ZFSet.pair_mem_prod.mpr ⟨hg, hi⟩) g hg i hi rfl
  refine (S.meas.dom (((c.N.fine _ hζA).and S.meas (hNs g hg)).and S.meas hfirst)).mono
    fun y ⟨hy, ⟨hζy, hgy⟩, hf⟩ ↦ ⟨hgy, ?_, fun i hi ↦ ?_⟩
  · rcases mem_Rl.mp (S.typ y hy _ _ hζK) with ⟨⟨l, -, he⟩, -⟩ | ⟨-, h⟩
    · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp he).1 ▸ hβ)).elim
    · exact h
  · have hu := ZFSet.pair_mem_prod.mpr ⟨hg, hi⟩
    rw [c.col y hy β hβ π hπ K hK hζy]
    constructor
    · rintro ⟨-, x, hx, hxy, hxl, hxe, hxm, hxK⟩
      rw [Fst.unique c.WC ⟨hx, hxy, hxl, hxe, hxm⟩ (hf i hi), hπs hu] at hxK
      exact hxK
    · obtain ⟨hx, hxy, hxl, hxe, hxm⟩ := hf i hi
      exact fun h ↦ ⟨hsv hgy hi, _, hx, hxy, hxl, hxe, hxm, (hπs hu).symm ▸ h⟩

end Capture

private theorem Sys.insert_X {κ D V R Y U T : Z} (S : Sys M κ D V R Y U T) {g ζ K : Z}
    (hg : g ∈ X M κ R) (hζM : ζ ∈ M) (hζ : ζ ∉ dom g) (hK : ZFSet.pair ζ K ∈ R) :
    insert (ZFSet.pair ζ K) g ∈ X M κ R := by
  obtain ⟨hgM, hgR, hgf, hgk⟩ := S.mem_X.mp hg
  have hpM := trans S.RM hK
  refine S.mem_X.mpr ⟨insert_mem hpM hgM, fun q hq ↦ ?_, isFunction_insert_pair hgf hζ, ?_⟩
  · exact (ZFSet.mem_insert_iff.mp hq).elim (fun h ↦ h ▸ hK) fun h ↦ hgR h
  · rw [dom_insert_pair]
    exact hasInjectionIn_insert_of_infinite S.kM (hasInjectionIn_of_subset omega_mem S.kω)
      (dom_mem hgM) hζM hgk

/-- Below a condition which decides a sequence consistently with a pattern there are densely many
conditions which have a column showing the pattern along the sequence. -/
private theorem Cap.dense {κ ρ ι W Y U T : Z} (c : Cap M κ ρ ι W Y U T) {Q : Z → Z → Prop}
    (hQ : Definable2 M Q) (hQr : ∀ z ∈ ZFSet.prod ZFSet.omega κ, Reg c.S.P (Q z))
    {v : Z → Prop} (hv : Definable1 M v) {C B : Z} (hC : C ∈ c.S.P.P) (hBC : c.S.P.Le B C)
    (w1 : ∀ r ∈ c.S.P.P, c.S.P.Le r C → ∀ i ∈ ZFSet.omega, ∀ ν ∈ κ, ∀ ν' ∈ κ,
      Q (ZFSet.pair i ν) r → Q (ZFSet.pair i ν') r → ν = ν')
    (w2 : ∀ r ∈ c.S.P.P, c.S.P.Le r C → ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ∀ ν ∈ κ,
      Q (ZFSet.pair i ν) r → Q (ZFSet.pair j ν) r → (v i ↔ v j)) :
    ∃ B' ∈ c.S.P.P, c.S.P.Le B' B ∧ ∃ ζ ∈ ZFSet.prod (kp M κ) (Pi M κ), ∀ h ∈ B', ζ ∈ dom h ∧
      ∀ i ∈ ZFSet.omega, ∀ ν ∈ κ, h ∈ Un c.S.P (Q (ZFSet.pair i ν)) C →
        (ZFSet.pair ∅ ν ∈ apply h ζ ↔ v i) := by
  have S := c.S
  have hκ := S.kM
  have ho : ZFSet.omega ∈ M := omega_mem
  have hBP := hBC.mem_left
  have hBC' := (S.le_iff.mp hBC).2.2
  have hCM := trans S.P.P_mem hC
  have hUn := def_Un (P := S.P) hQ hCM
  have hI := prod_mem ho hκ
  have hz {i ν : Z} (hi : i ∈ ZFSet.omega) (hν : ν ∈ κ) := ZFSet.pair_mem_prod.mpr ⟨hi, hν⟩
  obtain ⟨hBM, hBX, ⟨f, hf⟩, hBu, hBa⟩ := S.P_iff.mp hBP
  obtain ⟨p, hpX, hfp, hp⟩ := S.fusion (S.fam hQ hC hI (hasInjectionIn_prod_of_bounds hκ S.kc S.kω
    ho hκ (hasInjectionIn_of_subset ho S.kω) (hasInjectionIn_refl hκ))) (hBX hf)
  have hpB := hBu f hf p hpX hfp
  have hpM := trans hBM hpB
  have hRp := S.reach_M hpM
  let N := ZFSet.sep (· ∈ B) (Reach M κ (Rl M κ) p)
  have hN : N ∈ M := sep_mem_of_definable (by zfdef) hRp
  have hNB {g : Z} (hg : g ∈ N) : g ∈ B := (ZFSet.mem_sep.mp hg).2
  have hNR {g : Z} (hg : g ∈ N) := (ZFSet.mem_sep.mp hg).1
  have hNX : N ⊆ X M κ (Rl M κ) := fun g hg ↦ hBX (hNB hg)
  have hpN : p ∈ N := ZFSet.mem_sep.mpr ⟨S.reach_self hpX, hpB⟩
  have hNs (g : Z) (hg : g ∈ N) : AE U fun y ↦ act T (Rl M κ) y g ∈ N :=
    (S.meas.dom (hBa g (hNB hg))).mono fun y hy ↦
      ZFSet.mem_sep.mpr ⟨S.reach_act hy.1 hpM (hNR hg), hy.2⟩
  have hNk : HasInjectionIn M N κ := hasInjectionIn_trans hN hRp hκ
    (hasInjectionIn_of_subset hN ZFSet.sep_subset) (S.reach_card hpX)
  -- the common refinement of two regions
  have both {g z z' : Z} (hzE : z ∈ ZFSet.prod ZFSet.omega κ) (hzE' : z' ∈ ZFSet.prod ZFSet.omega κ)
      (h : g ∈ Un S.P (Q z) C) (h' : g ∈ Un S.P (Q z') C) :
      ∃ r ∈ S.P.P, S.P.Le r C ∧ Q z r ∧ Q z' r := by
    obtain ⟨-, B₁, h1, h1C, hQ1, hg1⟩ := ZFSet.mem_sep.mp h
    obtain ⟨-, B₂, h2, h2C, hQ2, hg2⟩ := ZFSet.mem_sep.mp h'
    have hi := S.inter2 h1 h2 hg1 hg2
    have hl := S.le_iff.mpr ⟨hi, h1, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
    exact ⟨_, hi, hl.trans h1C, (hQr z hzE).mono _ _ hl hQ1, (hQr z' hzE').mono _ _
      (S.le_iff.mpr ⟨hi, h2, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩) hQ2⟩
  obtain ⟨st, hst, hsf, s1, s2, s3⟩ := states S hN hNX hNk hNs
    (dec := fun g i ν ↦ g ∈ Un S.P (Q (ZFSet.pair i ν)) C) (by zfdef [hUn]) hv
    (fun g _ i _ ν _ h ↦ (S.Un_op hC).2 g h)
    (fun g hg i hi ν hν h ↦ S.back (hQr _ (hz hi hν)) hC (hBC' (hNB hg)) h)
    (fun g _ i hi ν hν ν' hν' h h' ↦ by
      obtain ⟨r, hr, hrC, h1, h2⟩ := both (hz hi hν) (hz hi hν') h h'
      exact w1 r hr hrC i hi ν hν ν' hν' h1 h2)
    fun g _ i hi j hj ν hν h h' ↦ by
      obtain ⟨r, hr, hrC, h1, h2⟩ := both (hz hi hν) (hz hj hν) h h'
      exact w2 r hr hrC i hi j hj ν hν h1 h2
  obtain ⟨β, hβ, π, hπ, hζ, hcol⟩ := c.column hN hNX hNk hNs
    (fun g hg ↦ (mem_Reach.mp (hNR hg)).2.1) hpX hst hsf s2
  have hζD := ZFSet.pair_mem_prod.mpr ⟨hβ, hπ⟩
  have hζM := trans (prod_mem (kp_M hκ) (Pi_M hκ)) hζD
  have hSm := Sm_M hκ
  set ζ := ZFSet.pair β π
  have hζg {g : Z} (hg : g ∈ N) : ζ ∉ dom g := (mem_Reach.mp (hNR hg)).2.1 ▸ hζ
  have hiX {g K : Z} (hg : g ∈ N) (hK : K ∈ Sm M κ) :
      insert (ZFSet.pair ζ K) g ∈ X M κ (Rl M κ) :=
    S.insert_X (hNX hg) hζM (hζg hg) (mem_Rl.mpr (.inr ⟨⟨β, hβ, π, hπ, rfl⟩, hK⟩))
  let Good (g K : Z) := ∀ i ∈ ZFSet.omega, apply st (ZFSet.pair g i) ∈ K ↔ v i
  let N' := ZFSet.sep (fun h ↦ ∃ g ∈ N, ∃ K ∈ Sm M κ, Good g K ∧ h = insert (ZFSet.pair ζ K) g) B
  have hN' : N' ∈ M := sep_mem_of_definable (by zfdef [hv]) hBM
  have mk {g K : Z} (hg : g ∈ N) (hK : K ∈ Sm M κ) (h : Good g K) :
      insert (ZFSet.pair ζ K) g ∈ N' := ZFSet.mem_sep.mpr ⟨hBu g (hNB hg) _ (hiX hg hK)
    fun _ h ↦ ZFSet.mem_insert_iff.mpr (.inr h), g, hg, K, hK, h, rfl⟩
  -- a good value for `p`
  let K₀ := ZFSet.sep (fun s ↦ ∃ i ∈ ZFSet.omega, s = apply st (ZFSet.pair p i) ∧ v i) (Pts κ)
  have hK₀ : K₀ ∈ M := sep_mem_of_definable (by zfdef [hv]) (prod_mem hκ hκ)
  have hK₀S : K₀ ∈ Sm M κ := (mem_Sm hκ).mpr ⟨hK₀, ZFSet.sep_subset, ZFSet.omega, S.reg.2,
    hasInjectionIn_of_selector hK₀ ho (P := fun s i ↦ s = apply st (ZFSet.pair p i)) (by zfdef)
      (fun s hs ↦ let ⟨_, i, hi, h, _⟩ := ZFSet.mem_sep.mp hs; ⟨i, hi, h⟩)
      fun s _ s' _ i _ h h' ↦ h.trans h'.symm⟩
  have hg₀ : Good p K₀ := fun i hi ↦ by
    constructor
    · intro h
      obtain ⟨-, j, hj, h, hvj⟩ := ZFSet.mem_sep.mp h
      exact (s3 p hpN i hi j hj h).mpr hvj
    · exact fun h ↦ ZFSet.mem_sep.mpr
        ⟨apply_mem_codomain hsf (ZFSet.pair_mem_prod.mpr ⟨hpN, hi⟩), i, hi, rfl, h⟩
  have hB' := S.gen_C hBP hN' (fun _ h ↦ (ZFSet.mem_sep.mp h).1) (mk hpN hK₀S hg₀) fun h hh ↦ by
    obtain ⟨-, g, hg, K, hK, hG, rfl⟩ := ZFSet.mem_sep.mp hh
    refine (S.meas.dom (hcol g hg K hK)).mono fun y ⟨hy, h1, h2, h3⟩ ↦ ?_
    rw [S.act_insert hy (hNX hg) (hiX hg hK) (hζg hg)]
    exact mk h1 h2 fun i hi ↦ (h3 i hi).trans (hG i hi)
  refine ⟨_, hB', S.le_iff.mpr ⟨hB', hBP, ZFSet.sep_subset⟩, ζ, hζD, fun h hh ↦ ?_⟩
  obtain ⟨hhB, h', hh', hs⟩ := ZFSet.mem_sep.mp hh
  obtain ⟨-, g, hg, K, hK, hG, rfl⟩ := ZFSet.mem_sep.mp hh'
  have hm : ZFSet.pair ζ K ∈ h := hs (ZFSet.mem_insert _ _)
  have hhX := hBX hhB
  refine ⟨mem_dom.mpr ⟨K, hm⟩, fun i hi ν hν hd ↦ ?_⟩
  have hgU := hp g (hNR hg) _ (hz hi hν)
    ⟨h, hhX, fun _ h ↦ hs (ZFSet.mem_insert_iff.mpr (.inr h)), hd⟩
  rw [apply_eq_of_mem (S.mem_X.mp hhX).2.2.1 hm, ← s1 g hg i hi ν hν hgU]
  exact hG i hi

/-! ### Properties of the extension -/

section Final

variable {M : CTM.{0}} {κ ρ ι W Y U T : Z} (c : Cap M.carrier κ ρ ι W Y U T)
include c

/-- In the extension a relation between columns and `κ` realizes all countable patterns. -/
private theorem Cap.capture {G : Set Z} (hG : IsGeneric c.S.P G) :
    ∃ F ∈ (M.extend c.S.P hG).carrier, ∀ e ∈ (M.extend c.S.P hG).carrier,
      ZFSet.IsFunc ZFSet.omega κ e → ∀ v ∈ (M.extend c.S.P hG).carrier,
      ZFSet.IsFunc ZFSet.omega (zfNat 2) v → (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
        apply e i = apply e j → apply v i = apply v j) →
      ∃ ζ ∈ ZFSet.prod (kp M.carrier κ) (Pi M.carrier κ), ∀ i ∈ ZFSet.omega,
        ZFSet.pair ζ (apply e i) ∈ F ↔ apply v i = ∅ := by
  have S := c.S
  have hκ := S.kM
  have hm : M.carrier ⊆ (M.extend S.P hG).carrier := subset_genericExtension S.P hG.one_mem
  have ho : ZFSet.omega ∈ M.carrier := omega_mem
  have h2 : zfNat 2 ∈ M.carrier := zfNat_mem 2
  have hle := definable_le S.P
  have hPM := S.P.P_mem
  have hE := prod_mem ho hκ
  have hS := prod_mem (kp_M hκ) (Pi_M hκ)
  set S₀ := ZFSet.prod (kp M.carrier κ) (Pi M.carrier κ)
  have hΓ : genericSet S.P G ∈ (M.extend S.P hG).carrier :=
    genericSet_mem_genericExtension S.P hG.toIsFilter
  have mΓ {B : Z} : B ∈ genericSet S.P G ↔ B ∈ G := mem_genericSet hG.subset
  let F := ZFSet.sep (fun p ↦ ∃ ζ ∈ S₀, ∃ ν ∈ κ, p = ZFSet.pair ζ ν ∧ ∃ B ∈ genericSet S.P G,
    ∀ h ∈ B, ζ ∈ dom h ∧ ZFSet.pair ∅ ν ∈ apply h ζ) (ZFSet.prod S₀ κ)
  have hF : F ∈ (M.extend S.P hG).carrier := by
    have h1 := hm hS
    have h2 := hm hκ
    exact sep_mem_of_definable (by zfdef) (prod_mem h1 h2)
  refine ⟨F, hF, fun e he hef v hv hvf hev ↦ ?_⟩
  have hvM : v ∈ M.carrier := S.no_new hG ho h2 ⟨_, S.reg.2, hasInjectionIn_refl ho⟩
    ⟨_, S.kω (zfNat_mem_omega 2), hasInjectionIn_refl h2⟩ hv hvf
  obtain ⟨Q, hQ, hQr, hQt⟩ := regions M S.P hG hE he
  have hz {i ν : Z} (hi : i ∈ ZFSet.omega) (hν : ν ∈ κ) := ZFSet.pair_mem_prod.mpr ⟨hi, hν⟩
  have hin {r i ν : Z} (hr : r ∈ G) (hi : i ∈ ZFSet.omega) (hν : ν ∈ κ)
      (h : Q (ZFSet.pair i ν) r) : apply e i = ν :=
    apply_eq_of_mem (isFunction_of_isFunc hef) ((hQt _ (hz hi hν)).mpr ⟨r, hr, h⟩)
  -- a condition below which the values are consistent
  obtain ⟨C, hCG, -, hC⟩ := hG.exists_decides hG.one_mem (Q := fun r ↦
    (∃ i ∈ ZFSet.omega, ∃ ν ∈ κ, ∃ ν' ∈ κ, Q (ZFSet.pair i ν) r ∧ Q (ZFSet.pair i ν') r ∧ ν ≠ ν') ∨
    ∃ i ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, ∃ ν ∈ κ, Q (ZFSet.pair i ν) r ∧ Q (ZFSet.pair j ν) r ∧
      ¬ (apply v i = ∅ ↔ apply v j = ∅)) (by zfdef [hQ])
  have hC := hC.resolve_left (by
    rintro (⟨i, hi, ν, hν, ν', hν', h1, h2, h⟩ | ⟨i, hi, j, hj, ν, hν, h1, h2, h⟩)
    · exact h ((hin hCG hi hν h1).symm.trans (hin hCG hi hν' h2))
    · rw [hev i hi j hj ((hin hCG hi hν h1).trans (hin hCG hj hν h2).symm)] at h
      exact h .rfl)
  have hCP := hG.subset hCG
  have hCM := trans hPM hCP
  have hUn := def_Un (P := S.P) hQ hCM
  obtain ⟨B, hBG, ⟨ζ, hζ, hB⟩, -⟩ := hG.meets_definable_denseBelow hCG
    (Q := fun B ↦ ∃ ζ ∈ S₀, ∀ h ∈ B, ζ ∈ dom h ∧ ∀ i ∈ ZFSet.omega, ∀ ν ∈ κ,
      h ∈ Un S.P (Q (ZFSet.pair i ν)) C → (ZFSet.pair ∅ ν ∈ apply h ζ ↔ apply v i = ∅))
    (by zfdef [hUn]) fun B _ hBC ↦ by
      obtain ⟨B', hB', hl, h⟩ := c.dense hQ hQr (v := fun i ↦ apply v i = ∅) (by zfdef) hCP hBC
        (fun r hr hrC i hi ν hν ν' hν' h1 h2 ↦ by
          by_contra h
          exact hC r hr hrC (.inl ⟨i, hi, ν, hν, ν', hν', h1, h2, h⟩))
        fun r hr hrC i hi j hj ν hν h1 h2 ↦ by
          by_contra h
          exact hC r hr hrC (.inr ⟨i, hi, j, hj, ν, hν, h1, h2, h⟩)
      exact ⟨B', hB', hl, h⟩
  refine ⟨ζ, hζ, fun i hi ↦ ?_⟩
  have hν := apply_mem_codomain hef hi
  obtain ⟨B₁, hB₁, hQ₁⟩ := (hQt _ (hz hi hν)).mp (pair_apply_mem_of_isFunc hef hi)
  obtain ⟨r₁, hr₁, h1, h1C⟩ := hG.directed hB₁ hCG
  obtain ⟨r, hr, h2, h2B⟩ := hG.directed hr₁ hBG
  have hrU {h : Z} (hh : h ∈ r) : h ∈ Un S.P (Q (ZFSet.pair i (apply e i))) C := by
    have hrC := h2.trans h1C
    exact ZFSet.mem_sep.mpr ⟨(S.le_iff.mp hrC).2.2 hh, r, hG.subset hr, hrC,
      (hQr _ (hz hi hν)).mono _ _ (h2.trans h1) hQ₁, hh⟩
  constructor
  · intro h
    obtain ⟨-, ζ', -, ν, -, hp, B₃, hB₃, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨r', hr', h3, h4⟩ := hG.directed hr (mΓ.mp hB₃)
    obtain ⟨-, -, ⟨k, hk⟩, -⟩ := S.P_iff.mp (hG.subset hr')
    have hkr := (S.le_iff.mp h3).2.2 hk
    exact ((hB k ((S.le_iff.mp h2B).2.2 hkr)).2 i hi _ hν (hrU hkr)).mp
      (h k ((S.le_iff.mp h4).2.2 hk)).2
  · intro h
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hζ, hν⟩, ζ, hζ, _, hν, rfl, r, mΓ.mpr hr,
      fun k hk ↦ ?_⟩
    have hkB := hB k ((S.le_iff.mp h2B).2.2 hk)
    exact ⟨hkB.1, (hkB.2 i hi _ hν (hrU hk)).mpr h⟩

/-- The first column has finite sequences as values. -/
private theorem Cap.val_Sq {l h : Z} (hh : h ∈ X M.carrier κ (Rl M.carrier κ))
    (ha : ZFSet.pair (kp M.carrier κ) l ∈ dom h) :
    apply h (ZFSet.pair (kp M.carrier κ) l) ∈ Sq M.carrier κ := by
  rcases mem_Rl.mp (c.S.rel hh ha) with h | ⟨⟨β, hβ, π, -, he⟩, -⟩
  · exact h.2
  · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp he).1 ▸ hβ)).elim

/-- The members of a condition whose value at a coordinate contains a given set form a
condition. -/
private theorem Cap.part_C {B l t h : Z} (hB : B ∈ c.S.P.P) (hl : l ∈ Lam M.carrier κ)
    (ht : t ∈ M.carrier) (hh : h ∈ B) (ha : ZFSet.pair (kp M.carrier κ) l ∈ dom h)
    (hth : ∀ z ∈ t, z ∈ apply h (ZFSet.pair (kp M.carrier κ) l)) :
    ZFSet.sep (fun h ↦ ZFSet.pair (kp M.carrier κ) l ∈ dom h ∧
      ∀ z ∈ t, z ∈ apply h (ZFSet.pair (kp M.carrier κ) l)) B ∈ c.S.P.P := by
  have S := c.S
  have hκ := S.kM
  have hkp := kp_M hκ
  have hlM := trans (Lam_M hκ) hl
  obtain ⟨hBM, hBX, -, hBu, hBa⟩ := S.P_iff.mp hB
  refine S.P_iff.mpr ⟨sep_mem_of_definable (by zfdef) hBM, fun g hg ↦ hBX (ZFSet.mem_sep.mp hg).1,
    ⟨h, ZFSet.mem_sep.mpr ⟨hh, ha, hth⟩⟩, fun g hg k hk hgk ↦ ?_, fun g hg ↦ ?_⟩
  · obtain ⟨hg, ha, ht⟩ := ZFSet.mem_sep.mp hg
    refine ZFSet.mem_sep.mpr ⟨hBu g hg k hk hgk, dom_mono hgk ha, ?_⟩
    rwa [apply_of_subset (S.mem_X.mp (hBX hg)).2.2.1 (S.mem_X.mp hk).2.2.1 hgk ha]
  · obtain ⟨hg, ha, ht⟩ := ZFSet.mem_sep.mp hg
    refine ((S.meas.dom (hBa g hg)).and S.meas (c.N.fine _ (ZFSet.mem_union.mpr (.inl
      (ZFSet.mem_union.mpr (.inr (mem_Dm.mpr (.inl ⟨l, hl, rfl⟩)))))))).mono
        fun y ⟨⟨hy, hyB⟩, hay⟩ ↦ ZFSet.mem_sep.mpr ⟨hyB, S.dom_act hy (hBX hg) ▸ ha, ?_⟩
    rw [S.apply_act hy (hBX hg) ha, c.seq y hy l hl _ (c.val_Sq (hBX hg) ha) hay]
    exact fun z hz ↦ ZFSet.mem_insert_iff.mpr (.inr (ht z hz))

private theorem Cap.start {B l h : Z} (hB : B ∈ c.S.P.P) (hl : l ∈ Lam M.carrier κ) (hh : h ∈ B) :
    ∃ h' ∈ B, h ⊆ h' ∧ ZFSet.pair (kp M.carrier κ) l ∈ dom h' := by
  have S := c.S
  have hκ := S.kM
  obtain ⟨hBM, hBX, -, hBu, hBa⟩ := S.P_iff.mp hB
  by_cases ha : ZFSet.pair (kp M.carrier κ) l ∈ dom h
  · exact ⟨h, hh, fun _ h ↦ h, ha⟩
  · have hs : h ⊆ insert (ZFSet.pair (ZFSet.pair (kp M.carrier κ) l) ∅) h :=
      fun _ h ↦ ZFSet.mem_insert_iff.mpr (.inr h)
    refine ⟨_, hBu h hh _ (S.insert_X (hBX hh) (pair_mem (kp_M hκ) (trans (Lam_M hκ) hl)) ha
      (mem_Rl.mpr (.inl ⟨⟨l, hl, rfl⟩, (mem_Sq hκ).mpr ⟨empty_mem _, ∅, ZFSet.omega_zero,
        ?_⟩⟩))) hs, hs, mem_dom.mpr ⟨_, ZFSet.mem_insert _ _⟩⟩
    exact ⟨ZFSet.empty_subset _, fun z hz ↦ (ZFSet.notMem_empty z hz).elim⟩

/-- The sequences become infinite. -/
private theorem Cap.total {B l n : Z} (hB : B ∈ c.S.P.P) (hl : l ∈ Lam M.carrier κ)
    (hn : n ∈ ZFSet.omega) : ∃ B' ∈ c.S.P.P, c.S.P.Le B' B ∧ ∃ ν ∈ κ, ∀ h ∈ B',
      ZFSet.pair (kp M.carrier κ) l ∈ dom h ∧
        ZFSet.pair n ν ∈ apply h (ZFSet.pair (kp M.carrier κ) l) := by
  have S := c.S
  have hκ := S.kM
  obtain ⟨hBM, hBX, ⟨f, hf⟩, hBu, hBa⟩ := S.P_iff.mp hB
  set a := ZFSet.pair (kp M.carrier κ) l with haD
  have key (k : ℕ) : ∃ h ∈ B, a ∈ dom h ∧ zfNat k ⊆ dom (apply h a) := by
    induction k with
    | zero =>
      obtain ⟨h, hh, -, ha⟩ := c.start hB hl hf
      exact ⟨h, hh, ha, ZFSet.empty_subset _⟩
    | succ k ih =>
      obtain ⟨h, hh, ha, hk⟩ := ih
      have hz := c.val_Sq (hBX hh) ha
      obtain ⟨y, hy, hyB, hay⟩ := S.meas.ex ((hBa h hh).and S.meas (c.N.fine a
        (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr (mem_Dm.mpr
          (.inl ⟨l, hl, rfl⟩))))))))
      refine ⟨_, hyB, S.dom_act hy (hBX hh) ▸ ha, ?_⟩
      rw [S.apply_act hy (hBX hh) ha, c.seq y hy l hl _ hz hay, dom_insert_pair]
      obtain ⟨-, m, hm, hmf⟩ := (mem_Sq hκ).mp hz
      rw [dom_eq_of_isFunc hmf] at hk ⊢
      intro x hx
      rcases ZFSet.mem_insert_iff.mp (show x ∈ insert (zfNat k) (zfNat k) from hx) with rfl | hx
      · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
        rcases (isOrdinal_zfNat k).mem_trichotomous (isOrdinal_zfNat m) with h | h | h
        · exact ZFSet.mem_insert_iff.mpr (.inr h)
        · exact ZFSet.mem_insert_iff.mpr (.inl h)
        · exact (ZFSet.mem_irrefl _ (hk h)).elim
      · exact ZFSet.mem_insert_iff.mpr (.inr (hk hx))
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨h, hh, ha, hk⟩ := key (n + 1)
  obtain ⟨hzM, m, hm, hmf⟩ := (mem_Sq hκ).mp (c.val_Sq (hBX hh) ha)
  have hnm : zfNat n ∈ dom (apply h a) := hk (ZFSet.mem_insert (zfNat n) (zfNat n))
  obtain ⟨ν, hν⟩ := mem_dom.mp hnm
  have hp := trans hzM hν
  have hB' := c.part_C hB hl (t := {ZFSet.pair (zfNat n) ν}) (singleton_mem hp) hh ha
    fun z hz ↦ ZFSet.mem_singleton.mp hz ▸ hν
  exact ⟨_, hB', S.le_iff.mpr ⟨hB', hB, ZFSet.sep_subset⟩, ν,
    (ZFSet.pair_mem_prod.mp (hmf.1 hν)).2, fun k hk ↦ ⟨(ZFSet.mem_sep.mp hk).2.1,
      (ZFSet.mem_sep.mp hk).2.2 _ (ZFSet.mem_singleton.mpr rfl)⟩⟩

private theorem Cap.differ {l l' h : Z} (hh : h ∈ X M.carrier κ (Rl M.carrier κ))
    (hl : l ∈ Lam M.carrier κ) (hl' : l' ∈ Lam M.carrier κ) (hne : l ≠ l')
    (ha : ZFSet.pair (kp M.carrier κ) l ∈ dom h) (hb : ZFSet.pair (kp M.carrier κ) l' ∈ dom h)
    (hd : dom (apply h (ZFSet.pair (kp M.carrier κ) l)) ⊆
      dom (apply h (ZFSet.pair (kp M.carrier κ) l'))) :
    AE U fun y ↦ ∃ n ∈ ZFSet.omega, ∃ ν ∈ κ, ∃ ν' ∈ κ, ν ≠ ν' ∧
      ZFSet.pair n ν ∈ apply (act T (Rl M.carrier κ) y h) (ZFSet.pair (kp M.carrier κ) l) ∧
      ZFSet.pair n ν' ∈ apply (act T (Rl M.carrier κ) y h) (ZFSet.pair (kp M.carrier κ) l') := by
  have S := c.S
  have hκ := S.kM
  have ho : ZFSet.omega ∈ M.carrier := omega_mem
  have hz := c.val_Sq hh ha
  have hw := c.val_Sq hh hb
  have hA {l : Z} (hl : l ∈ Lam M.carrier κ) := c.N.fine (ZFSet.pair (kp M.carrier κ) l)
    (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr (mem_Dm.mpr (.inl ⟨l, hl, rfl⟩))))))
  obtain ⟨-, m, hm, hmf⟩ := (mem_Sq hκ).mp hz
  obtain ⟨hwM, k, hk, hkf⟩ := (mem_Sq hκ).mp hw
  have hkM := trans ho hk
  have hr := S.meas.forall_lt hkM ⟨k, S.kω hk, hasInjectionIn_refl hkM⟩
    (P := fun n y ↦ apply (apply h (ZFSet.pair (kp M.carrier κ) l')) n ∈ y) (by zfdef)
    fun n hn ↦ c.N.fine _ (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
      (.inl (apply_mem_codomain hkf hn)))))
  refine (S.meas.dom (((hA hl).and S.meas (hA hl')).and S.meas hr)).mono
    fun y ⟨hy, ⟨hay, hby⟩, hry⟩ ↦ ?_
  have hi := c.ιk y hy _ hay
  have hi' := c.ιk y hy _ hby
  rw [S.apply_act hy hh ha, S.apply_act hy hh hb, c.seq y hy l hl _ hz hay,
    c.seq y hy l' hl' _ hw hby, dom_eq_of_isFunc hmf, dom_eq_of_isFunc hkf]
  rw [dom_eq_of_isFunc hmf, dom_eq_of_isFunc hkf] at hd
  refine ⟨m, hm, _, hi.1, ?_⟩
  by_cases hmk : m ∈ k
  · exact ⟨_, apply_mem_codomain hkf hmk, fun h ↦ hi.2 (h ▸ hry m hmk), ZFSet.mem_insert _ _,
      ZFSet.mem_insert_iff.mpr (.inr (pair_apply_mem_of_isFunc hkf hmk))⟩
  · have : m = k := by
      rcases (isOrdinal_omega.mem hm).mem_trichotomous (isOrdinal_omega.mem hk) with h | h | h
      · exact (hmk h).elim
      · exact h
      · exact (ZFSet.mem_irrefl _ (hd h)).elim
    subst this
    exact ⟨_, hi'.1, fun h ↦ hne (ZFSet.pair_inj.mp (c.ιi y hy _ hay _ hby h)).2,
      ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩

/-- Different sequences are separated. -/
private theorem Cap.separate {B l l' : Z} (hB : B ∈ c.S.P.P) (hl : l ∈ Lam M.carrier κ)
    (hl' : l' ∈ Lam M.carrier κ) (hne : l ≠ l') : ∃ B' ∈ c.S.P.P, c.S.P.Le B' B ∧
      ∃ n ∈ ZFSet.omega, ∃ ν ∈ κ, ∃ ν' ∈ κ, ν ≠ ν' ∧ ∀ h ∈ B',
        (ZFSet.pair (kp M.carrier κ) l ∈ dom h ∧
          ZFSet.pair n ν ∈ apply h (ZFSet.pair (kp M.carrier κ) l)) ∧
        ZFSet.pair (kp M.carrier κ) l' ∈ dom h ∧
          ZFSet.pair n ν' ∈ apply h (ZFSet.pair (kp M.carrier κ) l') := by
  have S := c.S
  have hκ := S.kM
  obtain ⟨hBM, hBX, ⟨f, hf⟩, hBu, hBa⟩ := S.P_iff.mp hB
  obtain ⟨h₁, hh₁, -, ha₁⟩ := c.start hB hl hf
  obtain ⟨h, hh, hs, hb⟩ := c.start hB hl' hh₁
  have ha := dom_mono hs ha₁
  obtain ⟨-, m, hm, hmf⟩ := (mem_Sq hκ).mp (c.val_Sq (hBX hh) ha)
  obtain ⟨-, k, hk, hkf⟩ := (mem_Sq hκ).mp (c.val_Sq (hBX hh) hb)
  have hd : AE U fun y ↦ ∃ n ∈ ZFSet.omega, ∃ ν ∈ κ, ∃ ν' ∈ κ, ν ≠ ν' ∧
      ZFSet.pair n ν ∈ apply (act T (Rl M.carrier κ) y h) (ZFSet.pair (kp M.carrier κ) l) ∧
      ZFSet.pair n ν' ∈ apply (act T (Rl M.carrier κ) y h) (ZFSet.pair (kp M.carrier κ) l') := by
    have hmo := isOrdinal_omega.mem hm
    have hko := isOrdinal_omega.mem hk
    have hc : m ⊆ k ∨ k ⊆ m := by
      rcases hmo.mem_trichotomous hko with h | rfl | h
      exacts [.inl (hko.isTransitive _ h), .inl fun _ h ↦ h, .inr (hmo.isTransitive _ h)]
    rcases hc with h' | h'
    · exact c.differ (hBX hh) hl hl' hne ha hb
        (by rwa [dom_eq_of_isFunc hmf, dom_eq_of_isFunc hkf])
    · refine (c.differ (hBX hh) hl' hl hne.symm hb ha
        (by rwa [dom_eq_of_isFunc hmf, dom_eq_of_isFunc hkf])).mono ?_
      rintro y ⟨n, hn, ν, hν, ν', hν', h, h1, h2⟩
      exact ⟨n, hn, ν', hν', ν, hν, h.symm, h2, h1⟩
  obtain ⟨y, hy, hyB, n, hn, ν, hν, ν', hν', hne, h1, h2⟩ := S.meas.ex ((hBa h hh).and S.meas hd)
  have hnM : n ∈ M.carrier := trans omega_mem hn
  have hd1 := S.dom_act hy (hBX hh) ▸ ha
  have hd2 := S.dom_act hy (hBX hh) ▸ hb
  have hs {n ν : Z} : ∀ z ∈ ({ZFSet.pair n ν} : Z), z = ZFSet.pair n ν :=
    fun _ h ↦ ZFSet.mem_singleton.mp h
  have hC := c.part_C hB hl (t := {ZFSet.pair n ν}) (singleton_mem (pair_mem hnM (trans hκ hν)))
    hyB hd1 fun z hz ↦ hs z hz ▸ h1
  have hC' := c.part_C hC hl' (t := {ZFSet.pair n ν'})
    (singleton_mem (pair_mem hnM (trans hκ hν'))) (ZFSet.mem_sep.mpr
      ⟨hyB, hd1, fun z hz ↦ hs z hz ▸ h1⟩) hd2 fun z hz ↦ hs z hz ▸ h2
  refine ⟨_, hC', S.le_iff.mpr ⟨hC', hB, fun _ h ↦ (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp h).1).1⟩,
    n, hn, ν, hν, ν', hν', hne, fun k hk ↦ ?_⟩
  obtain ⟨hk, hk2, hk2'⟩ := ZFSet.mem_sep.mp hk
  obtain ⟨-, hk1, hk1'⟩ := ZFSet.mem_sep.mp hk
  exact ⟨⟨hk1, hk1' _ (ZFSet.mem_singleton.mpr rfl)⟩, hk2, hk2' _ (ZFSet.mem_singleton.mpr rfl)⟩

/-- In the extension there are more sequences in `κ` than columns. -/
private theorem Cap.many {G : Set Z} (hG : IsGeneric c.S.P G) :
    ¬ HasInjectionIn (M.extend c.S.P hG).carrier
      (funsIn (M.extend c.S.P hG).carrier ZFSet.omega κ)
      (ZFSet.prod (kp M.carrier κ) (Pi M.carrier κ)) := by
  intro hinj
  have S := c.S
  have hκ := S.kM
  have hm : M.carrier ⊆ (M.extend S.P hG).carrier := subset_genericExtension S.P hG.one_mem
  have hT := powersetIn_mem hκ
  have hL := Lam_M hκ
  have hPi := Pi_M hκ
  have hkp := kp_M hκ
  have hS := prod_mem hkp hPi
  have hκN := hm hκ
  have hkpN := hm hkp
  have hLN := hm hL
  have hoN : ZFSet.omega ∈ (M.extend S.P hG).carrier := omega_mem
  have hfN := funsIn_mem hoN hκN
  have hΓ : genericSet S.P G ∈ (M.extend S.P hG).carrier :=
    genericSet_mem_genericExtension S.P hG.toIsFilter
  have mΓ {B : Z} : B ∈ genericSet S.P G ↔ B ∈ G := mem_genericSet hG.subset
  obtain ⟨h1, h2, h3⟩ := card_T hκ S.kc S.kω
  -- the sequences
  let P (l n ν : Z) := ∃ B ∈ genericSet S.P G, ∀ h ∈ B, ZFSet.pair (kp M.carrier κ) l ∈ dom h ∧
    ZFSet.pair n ν ∈ apply h (ZFSet.pair (kp M.carrier κ) l)
  have hPu {l n ν ν' : Z} (h : P l n ν) (h' : P l n ν') : ν = ν' := by
    obtain ⟨B, hB, h⟩ := h
    obtain ⟨B', hB', h'⟩ := h'
    obtain ⟨r, hr, h4, h5⟩ := hG.directed (mΓ.mp hB) (mΓ.mp hB')
    obtain ⟨-, hrX, ⟨k, hk⟩, -⟩ := S.P_iff.mp (hG.subset hr)
    obtain ⟨hd, h6⟩ := h k ((S.le_iff.mp h4).2.2 hk)
    obtain ⟨-, m, -, hf⟩ := (mem_Sq hκ).mp (c.val_Sq (hrX hk) hd)
    exact (isFunction_of_isFunc hf).2 _ _ _ h6 (h' k ((S.le_iff.mp h5).2.2 hk)).2
  have hLf : HasInjectionIn (M.extend S.P hG).carrier (Lam M.carrier κ)
      (funsIn (M.extend S.P hG).carrier ZFSet.omega κ) := by
    refine hasInjectionIn_of_selector hLN hfN (P := fun l s ↦ ∀ n ∈ ZFSet.omega, P l n (apply s n))
      (by zfdef) (fun l hl ↦ ?_) fun l hl l' hl' s hs h h' ↦ ?_
    · have hlM := trans hL hl
      have hlN := hm hlM
      obtain ⟨s, hs, hsf, h⟩ := exists_selector_of_definable hoN hκN (P := P l) (by zfdef)
        fun n hn ↦ by
          have hnM : n ∈ M.carrier := trans omega_mem hn
          obtain ⟨B, hB, ⟨ν, hν, h⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
            (Q := fun B ↦ ∃ ν ∈ κ, ∀ h ∈ B, ZFSet.pair (kp M.carrier κ) l ∈ dom h ∧
              ZFSet.pair n ν ∈ apply h (ZFSet.pair (kp M.carrier κ) l)) (by zfdef)
            fun B hB _ ↦ c.total hB hl hn
          exact ⟨ν, hν, B, mΓ.mpr hB, h⟩
      exact ⟨s, (mem_funsIn hoN hκN).mpr ⟨hs, hsf⟩, h⟩
    · by_contra hne
      have hlM := trans hL hl
      have hlM' := trans hL hl'
      obtain ⟨B, hB, ⟨n, hn, ν, hν, ν', hν', hνν, h4⟩, -⟩ := hG.meets_definable_denseBelow
        hG.one_mem (Q := fun B ↦ ∃ n ∈ ZFSet.omega, ∃ ν ∈ κ, ∃ ν' ∈ κ, ν ≠ ν' ∧ ∀ h ∈ B,
          (ZFSet.pair (kp M.carrier κ) l ∈ dom h ∧
            ZFSet.pair n ν ∈ apply h (ZFSet.pair (kp M.carrier κ) l)) ∧
          ZFSet.pair (kp M.carrier κ) l' ∈ dom h ∧
            ZFSet.pair n ν' ∈ apply h (ZFSet.pair (kp M.carrier κ) l')) (by zfdef)
        fun B hB _ ↦ c.separate hB hl hl' hne
      exact hνν ((hPu ⟨B, mΓ.mpr hB, fun k hk ↦ (h4 k hk).1⟩ (h n hn)).trans
        (hPu ⟨B, mΓ.mpr hB, fun k hk ↦ (h4 k hk).2⟩ (h' n hn)).symm)
  -- a cardinal of the ground model which is preserved
  have hθ := cardIn_mem hT
  have hθc := isCardinalIn_cardIn hT
  have hTθ := hasInjectionIn_cardIn hT
  have hθT := hasInjectionIn_cardIn_rev hT
  have hωθ := omega_subset_cardIn hT h1
  set θ := cardIn M.carrier (powersetIn M.carrier κ)
  have hθ' := cardSuccIn_mem hθ
  have hκθ := hasInjectionIn_trans hκ hT hθ h2 hTθ
  have hSθ : HasInjectionIn M.carrier (ZFSet.prod (kp M.carrier κ) (Pi M.carrier κ)) θ :=
    hasInjectionIn_trans hS hT hθ (hasInjectionIn_prod_of_infinite hT h1 hkp hPi
      (hasInjectionIn_cardSuccIn_powersetIn hκ) (card_Pi hκ S.kc S.kω)) hTθ
  have hp : HasInjectionIn M.carrier (funsIn M.carrier κ θ) θ :=
    hasInjectionIn_trans (funsIn_mem hκ hθ) (funsIn_mem hκ hT) hθ
      (hasInjectionIn_funsIn_of_codomain hκ hθ hT hθT)
      (hasInjectionIn_trans (funsIn_mem hκ hT) hT hθ h3 hTθ)
  have hcc := S.cc hθ hθc hωθ hκ hp hκθ
  have hmem := mem_cardSuccIn_of_isOrdinal hθ hθc.1
  have hreg := isRegularCardinalIn_cardSuccIn hθ hθc hωθ
  have hcard := hasKappaCC_preserves_cardinals_ge M S.P hθ' hreg.1 hreg.2 hcc hG hθ'
    (isCardinalIn_cardSuccIn hθ) fun _ h ↦ h
  have h4 := hasInjectionIn_trans hθ' (powersetIn_mem hθ) hL
    (hasInjectionIn_cardSuccIn_powersetIn hθ) (hasInjectionIn_powersetIn_of_hasInjectionIn hθ hT
      hθT)
  exact hcard.2 θ hmem (hasInjectionIn_trans (hm hθ') hLN (hm hθ) (h4.mono hm)
    (hasInjectionIn_trans hLN hfN (hm hθ) hLf
      (hasInjectionIn_trans hfN (hm hS) (hm hθ) hinj (hSθ.mono hm))))

omit c in
/-- In the extension `κ` does not inject into the power set of a smaller cardinal. -/
private theorem Sys.limit {D V R : Z} (S : Sys M.carrier κ D V R Y U T) {G : Set Z}
    (hG : IsGeneric S.P G) : ∀ μ ∈ κ, ¬ HasInjectionIn (M.extend S.P hG).carrier κ
      (powersetIn (M.extend S.P hG).carrier μ) := by
  rintro μ hμ ⟨j, hj, hji⟩
  have hjf := hji.1
  have hκ := S.kM
  have hm : M.carrier ⊆ (M.extend S.P hG).carrier := subset_genericExtension S.P hG.one_mem
  have hμM := trans hκ hμ
  have hPμ := powersetIn_mem hμM
  have ho : ZFSet.omega ∈ M.carrier := omega_mem
  have h2 : zfNat 2 ∈ M.carrier := zfNat_mem 2
  obtain ⟨γ, hγ, hμγ⟩ := S.pow μ hμ
  have hγM := trans hκ hγ
  have hν := cardSuccIn_mem hγM
  set ν := cardSuccIn M.carrier γ with hνdef
  obtain ⟨δ, hδ, hγδ⟩ := S.pow γ hγ
  have hδM := trans hκ hδ
  have hνδ := hasInjectionIn_trans hν (powersetIn_mem hγM) hδM
    (hasInjectionIn_cardSuccIn_powersetIn hγM) hγδ
  have hνκ : ν ∈ κ := by
    rcases (isOrdinal_cardSuccIn hγM).mem_trichotomous S.kc.1 with h | h | h
    · exact h
    · exact (S.kc.2 δ hδ (h ▸ hνδ)).elim
    · exact (S.kc.2 δ hδ (hasInjectionIn_trans hκ hν hδM (hasInjectionIn_of_subset hκ
        ((isOrdinal_cardSuccIn hγM).isTransitive _ h)) hνδ)).elim
  have hsub : ν ⊆ κ := S.kc.1.isTransitive _ hνκ
  have hE := prod_mem hν hμM
  have hEN := hm hE
  have h2N := hm h2
  have hνN := hm hν
  have hμN := hm hμM
  let P (p t : Z) := ∃ a ∈ ν, ∃ b ∈ μ, p = ZFSet.pair a b ∧ (t = ∅ ↔ b ∈ apply j a)
  obtain ⟨e, he, hef, hes⟩ := exists_selector_of_definable hEN h2N (P := P) (by zfdef)
    fun p hp ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hp
      by_cases h : b ∈ apply j a
      · exact ⟨∅, mem_zfNat_two.mpr (.inl rfl), a, ha, b, hb, rfl, by simp [h]⟩
      · refine ⟨zfNat 1, mem_zfNat_two.mpr (.inr rfl), a, ha, b, hb, rfl, ?_⟩
        simpa only [h, iff_false] using zfNat_one_ne_empty
  have hes {a b : Z} (ha : a ∈ ν) (hb : b ∈ μ) :
      apply e (ZFSet.pair a b) = ∅ ↔ b ∈ apply j a := by
    obtain ⟨a', -, b', -, hp, h⟩ := hes _ (ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact h
  have hEs : Lt M.carrier κ (ZFSet.prod ν μ) := by
    have h1 := union_mem ho hν
    have h2 := union_mem h1 hμM
    refine Lt.of_inj hκ hE h2 (hasInjectionIn_prod_of_infinite h2
      (hasInjectionIn_of_subset ho fun _ h ↦ ZFSet.mem_union.mpr
        (.inl (ZFSet.mem_union.mpr (.inl h)))) hν hμM
      (hasInjectionIn_of_subset hν fun _ h ↦ ZFSet.mem_union.mpr
        (.inl (ZFSet.mem_union.mpr (.inr h))))
      (hasInjectionIn_of_subset hμM fun _ h ↦ ZFSet.mem_union.mpr (.inr h)))
      (S.lt_union h1 hμM (S.lt_union ho hν ⟨_, S.reg.2, hasInjectionIn_refl ho⟩
        ⟨_, hνκ, hasInjectionIn_refl hν⟩) ⟨_, hμ, hasInjectionIn_refl hμM⟩)
  have heM := S.no_new hG hE h2 hEs ⟨_, S.kω (zfNat_mem_omega 2), hasInjectionIn_refl h2⟩ he hef
  refine not_hasInjectionIn_cardSuccIn hγM (hasInjectionIn_trans hν hPμ hγM
    (hasInjectionIn_of_selector hν hPμ
      (P := fun a s ↦ ∀ b ∈ μ, b ∈ s ↔ apply e (ZFSet.pair a b) = ∅) (by zfdef)
      (fun a ha ↦ ?_) fun a ha a' ha' s _ h h' ↦ ?_) hμγ)
  · have haM := trans hν ha
    exact ⟨ZFSet.sep (fun b ↦ apply e (ZFSet.pair a b) = ∅) μ, (mem_powersetIn hμM).mpr
      ⟨sep_mem_of_definable (by zfdef) hμM, ZFSet.sep_subset⟩, fun b hb ↦ by
        rw [ZFSet.mem_sep, and_iff_right hb]⟩
  · have hs {x : Z} (hx : x ∈ ν) :=
      ((mem_powersetIn hμN).mp (apply_mem_codomain hjf (hsub hx))).2
    have : apply j a = apply j a' := ZFSet.ext fun b ↦
      ⟨fun hb ↦ (hes ha' (hs ha hb)).mp ((h' b (hs ha hb)).mp ((h b (hs ha hb)).mpr
        ((hes ha (hs ha hb)).mpr hb))),
      fun hb ↦ (hes ha (hs ha' hb)).mp ((h b (hs ha' hb)).mp ((h' b (hs ha' hb)).mpr
        ((hes ha' (hs ha' hb)).mpr hb)))⟩
    exact hji.apply_inj (hsub ha) (hsub ha') this

end Final

/-! ### The certificate -/

/-- There are an infinite ordinal `κ` which does not inject into the power set of a smaller ordinal,
and a relation between a set `S` and `κ`, such that `S` is smaller than the set of sequences in `κ`
and the sections of the relation realize all countable patterns on `κ`. -/
private def PatternsIn (V : Set Z) [TransitiveModel V] : Prop :=
  ∃ κ ∈ V, ∃ S ∈ V, ∃ F ∈ V, κ.IsOrdinal ∧ ZFSet.omega ⊆ κ ∧
    (∀ μ ∈ κ, ¬ HasInjectionIn V κ (powersetIn V μ)) ∧
    ¬ HasInjectionIn V (funsIn V ZFSet.omega κ) S ∧
    ∀ e ∈ funsIn V ZFSet.omega κ, ∀ v ∈ funsIn V ZFSet.omega (zfNat 2),
      (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, apply e i = apply e j → apply v i = apply v j) →
      ∃ ζ ∈ S, ∀ i ∈ ZFSet.omega, ZFSet.pair ζ (apply e i) ∈ F ↔ apply v i = ∅

set_option maxHeartbeats 2000000 in
-- Forming the closed formula requires composing three nested existential quantifiers.
private theorem sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ (M : Set Z) [TransitiveModel M]
      (ρ : ℕ → Z), (∀ i, ρ i ∈ M) → (Realize M φ ρ ↔ PatternsIn M) := by
  unfold PatternsIn
  zf_sentence

/-- The failure of the cardinal bound for families of countable patterns. -/
public def Hypothesis : Prop := PatternsIn Set.univ

private theorem model (M : CTM.{0}) {κ : Z} (h : IsSupercompactIn M.carrier κ) :
    ∃ N : CTM.{0}, PatternsIn N.carrier := by
  obtain ⟨ρ, ι, W, Y, U, T, c⟩ := exists_cap h
  obtain ⟨G, hG, -⟩ := exists_generic M c.S.P c.S.P.one_mem_P
  have hκ := c.S.kM
  have hm : M.carrier ⊆ (M.extend c.S.P hG).carrier := subset_genericExtension c.S.P hG.one_mem
  have ho : ZFSet.omega ∈ (M.extend c.S.P hG).carrier := omega_mem
  obtain ⟨F, hF, hFs⟩ := c.capture hG
  refine ⟨M.extend c.S.P hG, κ, hm hκ, _, hm (prod_mem (kp_M hκ) (Pi_M hκ)), F, hF, c.S.kc.1,
    c.S.kω, c.S.limit hG, c.many hG, fun e he v hv hev ↦ ?_⟩
  obtain ⟨he, hef⟩ := (mem_funsIn ho (hm hκ)).mp he
  obtain ⟨hv, hvf⟩ := (mem_funsIn ho (zfNat_mem 2)).mp hv
  exact hFs e he hef v hv hvf hev

/-- The hypothesis holds in a forcing extension of any countable transitive model with a
supercompact cardinal. -/
public noncomputable def consistent : ConsistentRelativeToSupercompact Hypothesis := by
  apply Classical.choice
  obtain ⟨φ, hs, hφ⟩ := sentence
  refine ⟨φ, hs, hφ _ (fun _ ↦ ∅) (fun _ ↦ empty_mem _), ?_⟩
  intro M κ h
  obtain ⟨N, hn⟩ := model M h
  exact ⟨N, (hφ _ (fun _ ↦ ∅) (fun _ ↦ empty_mem _)).mpr hn⟩

/-! ### Compact groups -/

open Set Function Cardinal Topology TopologicalSpace
open Opit1GeneralContinuaAlgCp PseudocompactDensity

/-- A family of binary functions which realizes all countable patterns. -/
private def Full {I : Type} (E : Set (I → Bool)) : Prop :=
  ∀ C : Set I, C.Countable → ∀ z : I → Bool, ∃ x ∈ E, ∀ i ∈ C, x i = z i

private def lg (κ : Cardinal.{0}) := sInf {δ : Cardinal.{0} | κ ≤ 2 ^ δ}

private abbrev Two := Multiplicative (ZMod 2)

private instance : DiscreteTopology Two := (inferInstance : DiscreteTopology (ZMod 2))

private def bit (b : Bool) : Two := Multiplicative.ofAdd (if b then 1 else 0)

private theorem onto : Surjective bit := by
  intro t
  have : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide
  rcases this t.toAdd with h | h
  · exact ⟨false, congrArg Multiplicative.ofAdd h.symm⟩
  · exact ⟨true, congrArg Multiplicative.ofAdd h.symm⟩

private theorem weight (I : Type) : #I ≤ topWeight (I → Two) := by
  classical
  obtain ⟨B, hb, hc⟩ := Nyikos.exists_basis (I → Two)
  let x (i j : I) := bit (decide (i = j))
  have ho (i : I) : IsOpen {f : I → Two | f i = bit true} := by
    have h : IsOpen ({bit true} : Set Two) := isOpen_discrete _
    exact h.preimage (show Continuous (fun y : I → Two ↦ y i) from continuous_apply i)
  choose u hu hx hs using fun i ↦ hb.exists_subset_of_mem_open
    (show x i ∈ {f : I → Two | f i = bit true} by simp [x]) (ho i)
  rw [← hc]
  apply mk_le_of_injective (f := fun i ↦ (⟨u i, hu i⟩ : B))
  intro i j he
  have eq : u i = u j := congrArg Subtype.val he
  have h : x i j = bit true := hs j (eq ▸ hx i)
  by_contra hn
  simp only [x, hn, decide_false] at h
  exact zero_ne_one (α := ZMod 2) (congrArg Multiplicative.toAdd h)

/-- The density formula gives a lower bound for the size of a family which realizes all countable
patterns. -/
private theorem bound_of_formula (h : ComfortRobertsonPseudocompactDensityFormulaZfc)
    {I : Type} [Infinite I] (E : Set (I → Bool)) (hp : Full E) :
    lg (#I) ^ (ℵ₀ : Cardinal.{0}) ≤ #E := by
  by_contra! he
  let K := I → Two
  have : Infinite K := by
    classical
    refine Infinite.of_injective (fun i : I ↦ fun j : I ↦ bit (decide (i = j))) ?_
    intro i j hij
    by_contra hn
    have h := congrFun hij j
    simp only [hn, decide_false, decide_true] at h
    exact zero_ne_one (α := ZMod 2) (congrArg Multiplicative.toAdd h)
  let f (w : I → Bool) (i : I) := bit (w i)
  have hf : Continuous f := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := bit)).comp (continuous_apply i)
  have hs : Surjective f := by
    intro y
    choose x hx using fun i ↦ onto (y i)
    exact ⟨x, funext hx⟩
  let G := Subgroup.closure (f '' E)
  have hg (C : Set I) (hc : C.Countable) (z : I → Bool) :
      ∃ x : I → Bool, (∀ i ∈ C, x i = z i) ∧ f x ∈ (G : Set K) := by
    obtain ⟨x, hx, hh⟩ := hp C hc z
    exact ⟨x, hh, Subgroup.subset_closure (mem_image_of_mem _ hx)⟩
  let D := {κ : Cardinal.{0} | ∃ A : Subgroup K,
    Dense (A : Set K) ∧ PseudocompactSpace (A : Set K) ∧ #(A : Set K) = κ}
  have hm : #(G : Set K) ∈ D :=
    ⟨G, dense_of_boxes hf hs hg, pseudocompactSpace_of_boxes hf hs hg, rfl⟩
  let L := sInf {κ : Cardinal.{0} | topWeight K ≤ 2 ^ κ}
  have hw : topWeight K ≤ 2 ^ L :=
    csInf_mem (s := {κ : Cardinal.{0} | topWeight K ≤ 2 ^ κ}) ⟨topWeight K, (cantor _).le⟩
  have hl : lg (#I) ≤ L := csInf_le' ((weight I).trans hw)
  have ha : ℵ₀ ≤ lg (#I) := by
    have hh : #I ≤ 2 ^ lg (#I) :=
      csInf_mem (s := {δ : Cardinal.{0} | #I ≤ 2 ^ δ}) ⟨#I, (cantor (#I)).le⟩
    exact le_of_not_gt fun hn ↦ ((aleph0_le_mk I).trans hh).not_gt
      (power_lt_aleph0 (ofNat_lt_aleph0 (n := 2)) hn)
  have hω : ℵ₀ < lg (#I) ^ (ℵ₀ : Cardinal.{0}) :=
    (cantor _).trans_le (power_le_power_right ((ofNat_lt_aleph0 (n := 2)).le.trans ha))
  have hlt : sInf D < L ^ (ℵ₀ : Cardinal.{0}) :=
    ((csInf_le' hm).trans (UltrametricLength.mk_closure_le _)).trans_lt
      ((max_lt (mk_image_le.trans_lt he) hω).trans_le (power_le_power_right hl))
  exact hlt.ne (h K inferInstance inferInstance inferInstance inferInstance)

/-- The code of the two truth values, with `∅` for true. -/
private def two : UniverseCode Bool (zfNat 2) where
  enc b := if b then ∅ else zfNat 1
  inj := by
    rintro (_ | _) (_ | _) h
    · rfl
    · exact (zfNat_one_ne_empty h).elim
    · exact (zfNat_one_ne_empty h.symm).elim
    · rfl
  mem_iff x := by
    rw [mem_zfNat_two, Bool.exists_bool]
    simp only [Bool.false_eq_true, ite_true, ite_false]
    exact or_comm.trans (or_congr eq_comm eq_comm)

private theorem extract (h : Hypothesis) : ∃ (I : Type) (E : Set (I → Bool)), Infinite I ∧
    Full E ∧ #E < lg (#I) ^ (ℵ₀ : Cardinal.{0}) := by
  classical
  obtain ⟨κ, -, S, -, F, -, hκ, hω, h1, h2, h3⟩ := h
  obtain ⟨I, ⟨t⟩⟩ := UniverseCode.exists_type κ
  obtain ⟨J, ⟨s⟩⟩ := UniverseCode.exists_type S
  have hI : ℵ₀ ≤ #I := by
    rw [← t.card_eq, ← card_omega]
    exact ZFSet.card_mono hω
  have hinf : Infinite I := infinite_iff.mpr hI
  have hlg : #I ≤ lg (#I) := by
    refine le_csInf ⟨#I, (cantor (#I)).le⟩ fun δ hδ ↦ ?_
    by_contra! hlt
    obtain ⟨A, hA⟩ := le_mk_iff_exists_set.mp hlt.le
    have hcA : ZFSet.card (t.subsetCode A) = δ := (t.card_subsetCode A).trans hA
    obtain ⟨μ, hμ, hAμ⟩ := exists_mem_hasInjectionIn_of_not_hasInjectionIn (M := univ)
      (mem_univ κ) hκ (mem_univ (t.subsetCode A)) (by
        rw [hasInjectionIn_univ_iff, hcA, t.card_eq]
        exact hlt.not_ge)
    rw [hasInjectionIn_univ_iff, hcA] at hAμ
    refine h1 μ hμ ?_
    rw [hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, t.card_eq]
    exact (show #I ≤ 2 ^ δ from hδ).trans (power_le_power_left two_ne_zero hAμ)
  let x (j : J) (i : I) := decide (ZFSet.pair (s.enc j) (t.enc i) ∈ F)
  refine ⟨I, range x, hinf, fun C hC z ↦ ?_, ?_⟩
  · obtain ⟨i₀⟩ := (inferInstance : Nonempty I)
    obtain ⟨e, he⟩ := (hC.insert i₀).exists_eq_range (insert_nonempty _ _)
    let N := UniverseCode.nat
    let g (n : ℕ) := z (e n)
    have hfun {X : Type} {Y : Z} (d : UniverseCode X Y) (f : ℕ → X) :
        N.graph d f ∈ funsIn univ ZFSet.omega Y :=
      (mem_funsIn (mem_univ _) (mem_univ _)).mpr ⟨mem_univ _, N.isFunc_graph d f⟩
    obtain ⟨ζ, hζ, h⟩ := h3 (N.graph t e) (hfun t e) (N.graph two g) (hfun two g) (by
      intro i hi j hj h
      obtain ⟨m, rfl⟩ := (N.mem_iff i).mp hi
      obtain ⟨n, rfl⟩ := (N.mem_iff j).mp hj
      rw [N.apply_graph, N.apply_graph] at h ⊢
      exact congrArg (fun i ↦ two.enc (z i)) (t.inj h))
    obtain ⟨j, rfl⟩ := (s.mem_iff _).mp hζ
    refine ⟨x j, mem_range_self _, fun i hi ↦ ?_⟩
    obtain ⟨n, rfl⟩ : i ∈ range e := he ▸ mem_insert_of_mem _ hi
    have hn := h (N.enc n) (N.mem n)
    rw [N.apply_graph, N.apply_graph] at hn
    have h' : two.enc (g n) = ∅ ↔ z (e n) = true := by
      rw [show (∅ : Z) = two.enc true from rfl]
      exact two.inj.eq_iff
    rw [h'] at hn
    exact Bool.eq_iff_iff.mpr (by simpa [x] using hn)
  · refine mk_range_le.trans_lt (lt_of_lt_of_le ?_ (power_le_power_right hlg))
    rw [hasInjectionIn_univ_iff, Singular.card_funsIn_univ, card_omega, t.card_eq,
      s.card_eq, not_le] at h2
    exact h2

/-- In the model the density formula for compact groups fails. -/
public theorem disproved (h : Hypothesis) : ¬ ComfortRobertsonPseudocompactDensityFormulaZfc := by
  intro h'
  obtain ⟨I, E, hI, hE, hlt⟩ := extract h
  exact (bound_of_formula h' E hE).not_gt hlt

end TopologyByExample.OpenProblems.Resolved.TbeOp1532
