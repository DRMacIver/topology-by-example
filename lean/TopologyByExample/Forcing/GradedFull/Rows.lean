/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
public import TopologyByExample.Forcing.TreePoset.Model
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Hitting the members of a submodel which meet all rows

Let `e` be a relation between `J` and `I`, and let `H` be a set of pairs of a natural number and an
element of `I`. We consider the subsets `W` of `I` which meet every row of `e`, and which belong to
a countable elementary submodel `N` or to its extension by a generic set. The condition `q` is
guarded if it forces that each column of `H` meets each such set. We formulate this with tables:
sets of pairs of a condition and an element of `I`.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver, and its version for relations with
many rows in `ConvergenceModels`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel ZFFormula PPointLimit

section Definitions

variable {V : Set ZFSet.{u}} [TransitiveModel V] (I J e H : ZFSet.{u}) (Q : ForcingPoset V)

/-- The set `W` meets every row of `e`. -/
def Meets (W : ZFSet.{u}) : Prop := W ⊆ I ∧ ∀ m ∈ J, ∃ i ∈ W, ZFSet.pair m i ∈ e

/-- Below every condition some element of each row of `e` can be put into the set named by `D`. -/
def Table (D : ZFSet.{u}) : Prop :=
  ∀ R ∈ Q.P, ∀ m ∈ J, ∃ i ∈ I, ZFSet.pair m i ∈ e ∧ ∃ a ∈ Q.P, Q.Le a R ∧ ZFSet.pair a i ∈ D

/-- Below `q` each column of `H` can be made to meet the set named by `D`. -/
def Hit (D q : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ r ∈ Q.P, Q.Le r q → ∃ v ∈ Q.P, Q.Le v r ∧ ∃ a ∈ Q.P, Q.Le v a ∧
    ∃ i ∈ I, ZFSet.pair a i ∈ D ∧ ZFSet.pair n i ∈ H

/-- The condition `q` forces each column of `H` to meet each set with a table in `N`. -/
def Guard (N q : ZFSet.{u}) : Prop := ∀ D ∈ N, Table I J e Q D → Hit I H Q D q

/-- Each column of `H` meets each member of `N` which meets all rows. -/
def Hits (N : ZFSet.{u}) : Prop :=
  ∀ W ∈ N, Meets I J e W → ∀ n ∈ ZFSet.omega.{u}, ∃ i ∈ W, ZFSet.pair n i ∈ H

/-- The parameters of the preservation theorem. -/
structure Ctx (V : Set ZFSet.{u}) [TransitiveModel V] (θ N I J e H : ZFSet.{u}) : Prop where
  model : Model V θ N
  index : I ∈ N
  rows : J ∈ N
  rel : e ∈ N
  hits : H ∈ V
  sub : ∀ n i, ZFSet.pair n i ∈ H → i ∈ N
  full : ∀ m ∈ J, ∃ i ∈ I, ZFSet.pair m i ∈ e

end Definitions

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {I J e H θ N D p q i r : ZFSet.{u}}

theorem Hit.mono (h : Hit I H Q D q) (hr : Q.Le r q) : Hit I H Q D r :=
  fun n hn s hs hsr ↦ h n hn s hs (hsr.trans hr)

/-- A condition is guarded if guarded conditions are dense below it. -/
theorem Guard.of_dense (h : ∀ v, Q.Le v q → ∃ v' q', Q.Le v' v ∧ Q.Le v' q' ∧
    Guard I J e H Q N q') : Guard I J e H Q N q := by
  intro D hD hT n hn r _ hr
  obtain ⟨v, q', hvr, hvq, hg⟩ := h r hr
  obtain ⟨w, hw, hwv, h⟩ := hg D hD hT n hn v hvq.mem_left hvq
  exact ⟨w, hw, hwv.trans hvr, h⟩

/-- Being a table is a bounded property of the parameters. -/
theorem delta0_table (I J e A L D : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ R ∈ ρ A, ∀ m ∈ ρ J, ∃ i ∈ ρ I, ZFSet.pair m i ∈ ρ e ∧
      ∃ a ∈ ρ A, ZFSet.pair a R ∈ ρ L ∧ ZFSet.pair a i ∈ ρ D) :=
  .ball A (.ball (J + 1) (.bex (I + 2) ((PureDelta0.pair_mem 1 0 (e + 3)).and
    (.bex (A + 3) ((PureDelta0.pair_mem 0 3 (L + 4)).and (PureDelta0.pair_mem 0 1 (D + 4)))))))

/-- Below `p` the set named by `D` misses one of the rows. -/
def MissesAt (I J e : ZFSet.{u}) (Q : ForcingPoset V) (D p : ZFSet.{u}) : Prop :=
  ∃ m ∈ J, ∀ i ∈ I, ZFSet.pair m i ∈ e → ∀ r ∈ Q.P, Q.Le r p → ZFSet.pair r i ∉ D

/-- Complete a table by admitting every index where a row is missed. -/
def complete (I J e : ZFSet.{u}) (Q : ForcingPoset V) (D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ p ∈ Q.P, ∃ i ∈ I, z = ZFSet.pair p i ∧
    (ZFSet.pair p i ∈ D ∨ MissesAt I J e Q D p)) (ZFSet.prod Q.P I)

theorem pair_complete : ZFSet.pair p i ∈ complete I J e Q D ↔
    p ∈ Q.P ∧ i ∈ I ∧ (ZFSet.pair p i ∈ D ∨ MissesAt I J e Q D p) := by
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hp, hi, h⟩ ↦
    ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hi⟩, p, hp, i, hi, rfl, h⟩⟩
  rintro ⟨-, p', hp, i', hi, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hp, hi, h⟩

theorem table_complete (hf : ∀ m ∈ J, ∃ i ∈ I, ZFSet.pair m i ∈ e) (D : ZFSet.{u}) :
    Table I J e Q (complete I J e Q D) := by
  intro R hR m hm
  by_cases h : MissesAt I J e Q D R
  · obtain ⟨i, hi, he⟩ := hf m hm
    exact ⟨i, hi, he, R, hR, .refl hR, pair_complete.mpr ⟨hR, hi, .inr h⟩⟩
  unfold MissesAt at h
  push Not at h
  obtain ⟨i, hi, he, r, hr, hle, hd⟩ := h m hm
  exact ⟨i, hi, he, r, hr, hle, pair_complete.mpr ⟨hr, hi, .inl hd⟩⟩

theorem Ctx.prod (h : Ctx V θ N I J e H) {A B : ZFSet.{u}} (hA : A ∈ N) (hB : B ∈ N) :
    ZFSet.prod A B ∈ N := ProperIteration.prod_mem_submodel h.model hA hB

theorem Ctx.complete_mem (h : Ctx V θ N I J e H) (hP : Q.P ∈ N) (hl : Q.le ∈ N) (hD : D ∈ N) :
    complete I J e Q D ∈ N := by
  refine h.model.sep (h.prod hP h.index) (.bex 1 (.bex 3 ((PureDelta0.isPair 1 0 2).and
    ((PureDelta0.pair_mem 1 0 5).or (.bex 6 (.ball 5 ((PureDelta0.pair_mem 1 0 10).imp
      (.ball 5 ((PureDelta0.pair_mem 0 4 10).imp (PureDelta0.pair_mem 0 1 8).not)))))))))
    [Q.P, I, D, J, Q.le, e] ?_ fun _ _ ↦ Iff.rfl
  simp [hP, hl, hD, h.index, h.rows, h.rel]

/-- The table of the positive decisions about a name. -/
def positive (I : ZFSet.{u}) (Q : ForcingPoset V) (σ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p i ↦ ForcesMem Q p (check Q.one i) σ) Q.P I

theorem pair_positive {σ : ZFSet.{u}} : ZFSet.pair p i ∈ positive I Q σ ↔
    p ∈ Q.P ∧ i ∈ I ∧ ForcesMem Q p (check Q.one i) σ := by
  constructor
  · intro h
    obtain ⟨_, hp, _, hi, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hp, hi, h⟩
  exact fun ⟨hp, hi, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hp, _, hi, rfl, h⟩

theorem positive_mem {σ : ZFSet.{u}} (h : Model V θ N) (hI : I ∈ N)
    (hpow : powersetIn V Q.P ∈ heredCardLtIn V θ)
    (hP : Q.P ∈ N) (hl : Q.le ∈ N) (ho : Q.one ∈ N) (hσ : σ ∈ N) : positive I Q σ ∈ N := by
  have hθ := h.mem
  have hr := h.regular
  have hw := h.omega
  have hel := h.elem.2.2
  have hh := heredCardLtIn_isTransitive hθ hr.1
  obtain ⟨φ, hφ⟩ := exists_formula_forcesMem (M := V)
  have hf : PureFormula (fun T ρ ↦ Realize T φ ρ) := ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩
  let ρ : ℕ → ZFSet.{u} := fun | 0 => Q.P | 1 => Q.le | 2 => Q.one | _ => σ
  have hρ (j) : ρ j ∈ N := by rcases j with _ | _ | _ | _ <;> assumption
  let ck : ℕ → ℕ := fun | 0 => 5 | 1 => 1 | _ => 0
  let fm : ℕ → ℕ := fun | 0 => 3 | 1 => 4 | 2 => 2 | 3 => 0 | _ => 6
  refine LaverHitting.reflect_relation hθ hr hw hel hP hI
    (LaverHitting.definable2_positive Q (h.trans hσ))
    (PureFormula.ex ((pureFormula_isCheck.reindex ck).and (hf.reindex fm))) hρ ?_
  intro p hp i hi
  have hp' := hh _ (hel.1 hP) hp
  have hi' := hh _ (hel.1 hI) hi
  have he (c) (hc : c ∈ heredCardLtIn V θ) := hφ hθ hr hw Q hpow (hel.1 hl)
    hp' hc (hel.1 hσ) (envCons c (envCons i (envCons p ρ)) ∘ fm) rfl rfl rfl rfl rfl
    (fun j ↦ by
      rcases j with _ | _ | _ | _ | _
      all_goals first | exact hel.1 hP | exact hel.1 hl | exact hp' | exact hc | exact hel.1 hσ)
  constructor
  · rintro ⟨c, hc, ⟨f, _, hf', hi'', hic⟩, hmem⟩
    have heq : c = check Q.one i :=
      (apply_eq_of_mem hf'.1 hic).symm.trans (hf'.apply_eq hi'')
    exact heq ▸ (he c hc).mp hmem
  intro hmem
  have hc := check_mem_heredCardLtIn hθ hr hw (hel.1 ho) hi'
  obtain ⟨f, hf', hp', hd, hfi⟩ := exists_checkApprox_mem_heredCardLtIn hθ hr hw
    (hel.1 ho) hi'
  exact ⟨_, hc, ⟨f, hf', hp', hd, hfi⟩, (he _ hc).mpr hmem⟩

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

theorem truth_positive {σ : ZFSet.{u}} (hg : IsGeneric P G) (hσ : σ ∈ M.carrier)
    (hn : IsName P.P σ) (hI : I ∈ M.carrier) (hi : i ∈ I) :
    i ∈ val G σ ↔ ∃ p ∈ G, ZFSet.pair p i ∈ positive I P σ := by
  have h := truth_mem hg (check_mem P.one_mem (M.model.trans hI hi)) hσ
    (isName_check P.one_mem_P _) hn
  rw [val_check hg.one_mem] at h
  refine h.trans (exists_congr fun p ↦ and_congr_right fun hp ↦ ?_)
  exact ⟨fun hf ↦ pair_positive.mpr ⟨hg.subset hp, hi, hf⟩, fun hh ↦ (pair_positive.mp hh).2.2⟩

/-- A guarded condition forces that the columns of `H` meet the members of the generic submodel
which meet all rows. -/
theorem Guard.hits (hq : Guard I J e H P N q) (h : Ctx M.carrier θ N I J e H)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hP : P.P ∈ N) (hl : P.le ∈ N) (ho : P.one ∈ N) (hG : IsGeneric P G) (hqG : q ∈ G) :
    Hits I J e H (genericSubmodel P N G) := by
  intro W hW hu n hn
  obtain ⟨σ, hσ, hsn, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hW
  have hσM := h.model.trans hσ
  have hI := h.model.trans h.index
  have hc := h.complete_mem hP hl (positive_mem h.model h.index hpow hP hl ho hσ)
  have hcM := h.model.trans hc
  have hH := h.hits
  have hPM := P.P_mem
  have hnM := M.model.trans omega_mem hn
  obtain ⟨v, hv, ⟨a, ha, hva, i, hi, hai, hni⟩, -⟩ := hG.meets_definable_denseBelow hqG
    (Q := fun v ↦ ∃ a ∈ P.P, P.Le v a ∧ ∃ i ∈ I,
      ZFSet.pair a i ∈ complete I J e P (positive I P σ) ∧ ZFSet.pair n i ∈ H)
    (by zfdef [definable_le P])
    (hq _ hc (table_complete h.full _) n hn)
  refine ⟨i, ?_, hni⟩
  have haG := hG.upward hv ha hva
  obtain ⟨-, -, h' | ⟨m, hm, hmiss⟩⟩ := pair_complete.mp hai
  · exact (truth_positive hG hσM hsn hI hi).mpr ⟨a, haG, h'⟩
  obtain ⟨j, hj, hje⟩ := hu.2 m hm
  obtain ⟨r, hr, hmem⟩ := (truth_positive hG hσM hsn hI (hu.1 hj)).mp hj
  obtain ⟨w, hw, hwa, hwr⟩ := hG.directed haG hr
  exact (hmiss j (hu.1 hj) hje w (hG.subset hw) hwa (pair_positive.mpr
    ⟨hG.subset hw, hu.1 hj, ForcesMem.mono (pair_positive.mp hmem).2.2 hwr⟩)).elim

end TopologyByExample.Forcing.GradedFull
