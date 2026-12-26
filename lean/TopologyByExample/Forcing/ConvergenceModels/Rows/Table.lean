/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.MartinAxiom
public import TopologyByExample.Forcing.LaverHitting.Read
public import TopologyByExample.Forcing.PPoint.LimitGeneric
import all TopologyByExample.Forcing.Iteration.CountableSupport
import all TopologyByExample.Forcing.LaverHitting.Read

/-!
# Tables of names meeting every row

A table E on a poset names a relation e between a fixed set J and ω. Its rows are, for m in J, the
sets of i with (m,i) in e. The set J need not be countable. The table D of a name for a set of
natural numbers is a row table if the set is forced to meet every row of e. This replaces
unboundedness of the set in the treatment of the hitting sets of the Laver model, which is adapted
here.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.IndexedRows

open TransitiveModel ZFFormula PPointLimit
open LaverHitting (reflect_relation positive pair_positive positive_mem positive_submodel
  truth_positive choices choices_mem Joint Reads definable_joint)

/-- Membership of a triple of variables in a variable is bounded. -/
theorem pureDelta0_triple (a b c d : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ d) :=
  (PureDelta0.bex_pair_mem d ((PureDelta0.eq 1 (a + 2)).and
    (PureDelta0.isPair (b + 2) (c + 2) 0))).of_iff fun ρ ↦
      ⟨fun ⟨x, y, h, hx, hy⟩ ↦ by
        simp only [envCons_zero, envCons_succ] at hx hy
        rwa [hx, hy] at h, fun h ↦ ⟨_, _, h, rfl, rfl⟩⟩

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {J θ N E D X p a b m i : ZFSet.{u}}

/-- The condition a lies below an entry of E placing i in row m. -/
def InRow (Q : ForcingPoset V) (E a m i : ZFSet.{u}) : Prop :=
  ∃ c ∈ Q.P, Q.Le a c ∧ ZFSet.pair c (ZFSet.pair m i) ∈ E

theorem InRow.mono (h : InRow Q E a m i) (hb : Q.Le b a) : InRow Q E b m i := by
  obtain ⟨c, hc, hac, he⟩ := h
  exact ⟨c, hc, hb.trans hac, he⟩

/-- Every row of E can be entered below every condition. -/
def Full (J : ZFSet.{u}) (Q : ForcingPoset V) (E : ZFSet.{u}) : Prop :=
  ∀ R ∈ Q.P, ∀ m ∈ J, ∃ i ∈ ZFSet.omega, ∃ a, Q.Le a R ∧ InRow Q E a m i

/-- Every condition can be strengthened to put an element of the given row into the set
named by D. -/
def RowTable (J : ZFSet.{u}) (Q : ForcingPoset V) (E D : ZFSet.{u}) : Prop :=
  ∀ R ∈ Q.P, ∀ m ∈ J, ∃ i ∈ ZFSet.omega,
    ∃ a ∈ Q.P, Q.Le a R ∧ InRow Q E a m i ∧ ZFSet.pair a i ∈ D

theorem definable_rowTable (Q : ForcingPoset V) (hj : J ∈ V) (he : E ∈ V) :
    Definable1 V (RowTable J Q E) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ R ∈ ρ 1, ∀ m ∈ ρ 5, ∃ i ∈ ρ 4, ∃ a ∈ ρ 1, ZFSet.pair a R ∈ ρ 2 ∧
        (∃ c ∈ ρ 1, ZFSet.pair a c ∈ ρ 2 ∧ ZFSet.pair c (ZFSet.pair m i) ∈ ρ 3) ∧
          ZFSet.pair a i ∈ ρ 0) :=
    PureDelta0.ball 1 (PureDelta0.ball 6 (PureDelta0.bex 6 (PureDelta0.bex 4
      ((PureDelta0.pair_mem 0 3 6).and ((PureDelta0.bex 5
        ((PureDelta0.pair_mem 1 0 7).and (pureDelta0_triple 0 3 2 8))).and
          (PureDelta0.pair_mem 0 1 4))))))
  refine (h.toDefinable1 [Q.P, Q.le, E, ZFSet.omega, J] ?_).of_iff fun _ _ ↦ Iff.rfl
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  simp only [List.mem_cons, List.not_mem_nil, or_false]
  rintro _ (rfl | rfl | rfl | rfl | rfl)
  all_goals first | assumption | exact Q.P_mem | exact Q.le_mem

/-- Below p the set named by D misses one of the rows. -/
def MissesAt (J : ZFSet.{u}) (Q : ForcingPoset V) (E D p : ZFSet.{u}) : Prop :=
  ∃ m ∈ J, ∀ i ∈ ZFSet.omega, ∀ r ∈ Q.P, Q.Le r p → InRow Q E r m i →
    ZFSet.pair r i ∉ D

/-- Complete a table by admitting every index where a row is missed. -/
def complete (J : ZFSet.{u}) (Q : ForcingPoset V) (E D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p i ↦ ZFSet.pair p i ∈ D ∨ MissesAt J Q E D p) Q.P ZFSet.omega

theorem pair_complete :
    ZFSet.pair p i ∈ complete J Q E D ↔
      p ∈ Q.P ∧ i ∈ ZFSet.omega ∧ (ZFSet.pair p i ∈ D ∨ MissesAt J Q E D p) := by
  constructor
  · intro h
    obtain ⟨_, hp, _, hi, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hp, hi, h⟩
  exact fun ⟨hp, hi, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hp, _, hi, rfl, h⟩

theorem rowTable_complete (hf : Full J Q E) (D : ZFSet.{u}) :
    RowTable J Q E (complete J Q E D) := by
  intro R hr m hm
  by_cases h : MissesAt J Q E D R
  · obtain ⟨i, hi, a, ha, hrow⟩ := hf R hr m hm
    obtain ⟨n, hn, hmiss⟩ := h
    exact ⟨i, hi, a, ha.mem_left, ha, hrow, pair_complete.mpr ⟨ha.mem_left, hi,
      .inr ⟨n, hn, fun j hj r hr' hle ↦ hmiss j hj r hr' (hle.trans ha)⟩⟩⟩
  unfold MissesAt at h
  push Not at h
  obtain ⟨i, hi, r, hr', hle, hrow, hd⟩ := h m hm
  exact ⟨i, hi, r, hr', hle, hrow, pair_complete.mpr ⟨hr', hi, .inl hd⟩⟩

private theorem complete_formula : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 6 ∨ ∃ m ∈ ρ 7, ∀ i ∈ ρ 5, ∀ r ∈ ρ 2, ZFSet.pair r (ρ 1) ∈ ρ 3 →
      (∃ c ∈ ρ 2, ZFSet.pair r c ∈ ρ 3 ∧ ZFSet.pair c (ZFSet.pair m i) ∈ ρ 4) →
        ZFSet.pair r i ∉ ρ 6) :=
  (PureDelta0.pair_mem 1 0 6).or (PureDelta0.bex 7 (PureDelta0.ball 6 (PureDelta0.ball 4
    ((PureDelta0.pair_mem 0 4 6).imp ((PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 7).and
      (pureDelta0_triple 0 3 2 8))).imp (PureDelta0.pair_mem 0 1 9).not)))))

theorem complete_submodel (h : Model V θ N) (hj : J ∈ N) (hP : Q.P ∈ N) (hl : Q.le ∈ N) (he : E ∈ N)
    (hd : D ∈ N) : complete J Q E D ∈ N := by
  have hω := elemSubmodel_omega_mem h.mem h.regular h.omega h.elem.2.2 ⟨_, hP⟩
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  let ρ : ℕ → ZFSet.{u} := fun | 0 => Q.P | 1 => Q.le | 2 => E | 3 => ZFSet.omega | 4 => D | _ => J
  have hρ (j) : ρ j ∈ N := by rcases j with _ | _ | _ | _ | _ | _ <;> assumption
  have hdef : Definable2 V (fun p i ↦ ZFSet.pair p i ∈ D ∨ MissesAt J Q E D p) := by
    let f : ℕ → ℕ := fun
      | 0 => 7 | 1 => 6 | 2 => 5 | 3 => 4 | 4 => 3 | 5 => 2 | 6 => 1 | _ => 0
    exact (((((((complete_formula.toDefinablePred (M := V)).reindex f).spec (h.trans hj)).spec
      (h.trans hd)).spec
      hw).spec (h.trans he)).spec Q.le_mem).spec Q.P_mem
  exact reflect_relation h.mem h.regular h.omega h.elem.2.2 hP hω hdef
    complete_formula.toPureFormula hρ (fun _ _ _ _ ↦ Iff.rfl)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {τ q : ZFSet.{u}}

/-- The set W meets every row of the relation named by E. -/
def MeetsRows (J : ZFSet.{u}) (G : Set ZFSet.{u}) (E W : ZFSet.{u}) : Prop :=
  W ⊆ ZFSet.omega ∧ ∀ m ∈ J, ∃ i ∈ W, ∃ c ∈ G, ZFSet.pair c (ZFSet.pair m i) ∈ E

/-- The interpretation of τ meets every set in the generic submodel which meets all rows of
the relation named by E. -/
def HitAt (J : ZFSet.{u}) (M : CTM.{u}) (P : ForcingPoset M.carrier) (N E τ q : ZFSet.{u}) :
    Prop :=
  ∀ G : Set ZFSet.{u}, IsGeneric P G → q ∈ G →
    ∀ W ∈ genericSubmodel P N G, MeetsRows J G E W → ∃ i ∈ W, i ∈ val G τ

theorem table_read (hm : Model M.carrier θ N) (hP : P.P ∈ N) (ho : P.one = ∅)
    (hj : J ∈ M.carrier) (he : E ∈ M.carrier) (hD : D ∈ N) (hu : RowTable J P E D)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric P G) :
    ∃ A ∈ genericSubmodel P N G, MeetsRows J G E A ∧
      ∀ i ∈ A, ∃ p ∈ G, ZFSet.pair p i ∈ D := by
  obtain ⟨σ, hσ, hs⟩ := LaverHitting.table_name (Q := P) hm hP hD
  have hz : (∅ : ZFSet.{u}) ∈ G := ho ▸ hg.one_mem
  have hn : IsName P.P σ := by
    refine isName_iff.mpr fun z h ↦ ?_
    obtain ⟨p, hp, i, _, _, rfl⟩ := (hs _).mp h
    exact ⟨_, p, rfl, hp, isName_check (ho ▸ P.one_mem_P) _⟩
  have hread (i) (hi : i ∈ val G σ) :
      i ∈ ZFSet.omega ∧ ∃ p ∈ G, ZFSet.pair p i ∈ D := by
    obtain ⟨c, p, hc, hp, rfl⟩ := mem_val.mp hi
    obtain ⟨r, _, j, hj, hd, heq⟩ := (hs _).mp hc
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    rw [val_check hz]
    exact ⟨hj, _, hp, hd⟩
  refine ⟨_, (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨σ, hσ, hn, rfl⟩,
    ⟨fun _ hi ↦ (hread _ hi).1, fun m hm' ↦ ?_⟩, fun _ hi ↦ (hread _ hi).2⟩
  let Z := ZFSet.sep (fun a ↦ ∃ i ∈ ZFSet.omega, InRow P E a m i ∧ ZFSet.pair a i ∈ D) P.P
  have hZ : Z ∈ M.carrier := by
    have hf : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ i ∈ ρ 4,
        (∃ c ∈ ρ 1, ZFSet.pair (ρ 0) c ∈ ρ 2 ∧ ZFSet.pair c (ZFSet.pair (ρ 5) i) ∈ ρ 3) ∧
          ZFSet.pair (ρ 0) i ∈ ρ 6) :=
      PureDelta0.bex 4 ((PureDelta0.bex 2 ((PureDelta0.pair_mem 2 0 4).and
        (pureDelta0_triple 0 7 1 5))).and (PureDelta0.pair_mem 1 0 7))
    refine sep_mem_of_definable ((hf.toDefinable1 [P.P, P.le, E, ZFSet.omega, m, D] ?_).of_iff
      fun _ _ ↦ Iff.rfl) P.P_mem
    have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
    have hmM := M.model.trans hj hm'
    have hdM := hm.trans hD
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
    all_goals first | assumption | exact P.P_mem | exact P.le_mem
  have hd : P.IsDense Z := by
    intro r hr
    obtain ⟨i, hi, p, hp, hpr, hrow, hpi⟩ := hu r hr m hm'
    exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, i, hi, hrow, hpi⟩, hpr⟩
  obtain ⟨p, hp, hc⟩ := hg.meets_dense _ hZ hd
  obtain ⟨hp', i, hi, ⟨c, hc, hpc, hce⟩, hpi⟩ := ZFSet.mem_sep.mp hc
  exact ⟨i, mem_val.mpr ⟨_, p, (hs _).mpr ⟨p, hp', i, hi, hpi, rfl⟩, hp, val_check hz _⟩,
    c, hg.upward hp hc hpc, hce⟩

/-- All row tables in N can be met together with X densely below q. -/
def Guard (J : ZFSet.{u}) (P : ForcingPoset V) (N E X q : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, RowTable J P E D → ∀ r ∈ P.P, P.Le r q → ∃ v ∈ P.P, P.Le v r ∧ Joint P D X v

theorem HitAt.guard (h : HitAt J M P N E τ q) (hm : Model M.carrier θ N)
    (hP : P.P ∈ N) (ho : P.one = ∅) (hj : J ∈ M.carrier) (he : E ∈ M.carrier)
    (hx : Reads P X τ) :
    Guard J P N E X q := by
  intro D hd hu r hr hrq
  obtain ⟨G, hg, hrg⟩ := exists_generic M P hr
  obtain ⟨A, ha, hai, hread⟩ := table_read hm hP ho hj he hd hu hg
  obtain ⟨i, hi, hi'⟩ := h G hg (hg.upward hrg hrq.mem_right hrq) A ha hai
  obtain ⟨a, hag, hda⟩ := hread i hi
  obtain ⟨b, hbg, hxb⟩ := (hx G hg i (hai.1 hi)).mp hi'
  obtain ⟨w, hw, hwa, hwb⟩ := hg.directed hag hbg
  obtain ⟨v, hv, hvw, hvr⟩ := hg.directed hw hrg
  exact ⟨v, hg.subset hv, hvr, a, hg.subset hag, b, hg.subset hbg, i, hai.1 hi,
    hvw.trans hwa, hvw.trans hwb, hda, hxb⟩

theorem complete_sound {σ : ZFSet.{u}} {G : Set ZFSet.{u}} (hg : IsGeneric P G)
    (hσ : σ ∈ M.carrier) (hn : IsName P.P σ) (hu : MeetsRows J G E (val G σ))
    (hE : ∀ c m i, ZFSet.pair c (ZFSet.pair m i) ∈ E → c ∈ P.P) (hp : p ∈ G)
    (hh : ZFSet.pair p i ∈ complete J P E (positive P σ)) : i ∈ val G σ := by
  obtain ⟨_, hi, h | ⟨m, hm, hc⟩⟩ := pair_complete.mp hh
  · exact (truth_positive hg hσ hn hi).mpr ⟨p, hp, h⟩
  obtain ⟨j, hj, c, hcg, hce⟩ := hu.2 m hm
  obtain ⟨r, hr, hmem⟩ := (truth_positive hg hσ hn (hu.1 hj)).mp hj
  obtain ⟨w, hw, hwp, hwr⟩ := hg.directed hp hr
  obtain ⟨v, _, hvw, hvc⟩ := hg.directed hw hcg
  have hvp := hvw.trans hwp
  exact (hc j (hu.1 hj) v hvp.mem_left hvp ⟨c, hE _ _ _ hce, hvc, hce⟩ (pair_positive.mpr
    ⟨hvp.mem_left, hu.1 hj, ForcesMem.mono (pair_positive.mp hmem).2.2 (hvw.trans hwr)⟩)).elim

theorem Guard.hitAt (h : Guard J P N E X q) (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hP : P.P ∈ N) (hl : P.le ∈ N) (ho : P.one = ∅) (hj : J ∈ N) (he : E ∈ N) (hf : Full J P E)
    (hE : ∀ c m i, ZFSet.pair c (ZFSet.pair m i) ∈ E → c ∈ P.P)
    (hX : X ∈ M.carrier) (hx : Reads P X τ) : HitAt J M P N E τ q := by
  have ho' : P.one ∈ N := ho.symm ▸
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP⟩
  intro G hg hq W hW hu
  obtain ⟨σ, hσ, hn, rfl⟩ := (mem_genericSubmodel_iff P hg.one_mem).mp hW
  have hd := complete_submodel hm hj hP hl he
    (positive_submodel hm.mem hm.regular hm.omega hm.elem.2.2 hpow hP hl ho' hσ)
  obtain ⟨v, hv, ⟨a, ha, b, hb, i, hi, hva, hvb, hda, hxb⟩, -⟩ :=
    hg.meets_definable_denseBelow hq (definable_joint P (hm.trans hd) hX)
      (h _ hd (rowTable_complete hf _))
  exact ⟨i, complete_sound hg (hm.trans hσ) hn hu hE (hg.upward hv ha hva) hda,
    (hx G hg i hi).mpr ⟨b, hg.upward hv hb hvb, hxb⟩⟩

end TopologyByExample.Forcing.IndexedRows
