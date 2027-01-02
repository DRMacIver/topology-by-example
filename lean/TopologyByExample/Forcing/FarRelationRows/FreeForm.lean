/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.CopyForm
public import TopologyByExample.Forcing.SequentialModels.ForcedFormula
public import TopologyByExample.Forcing.SequentialModels.FreeTransfer
public import TopologyByExample.Forcing.SequentialModels.GuessedRelations
public import TopologyByExample.Forcing.SequentialModels.LeastOrder

/-!
# A formula for orders which add a free sequence

One formula says that an order satisfies the isomorphism condition, is totally proper, and adds a
free sequence of length `ω₁` for the relation which is described by a set of triples of ordinals.

This file was written by Claude (Anthropic's AI model) and extended by Codex (OpenAI's AI
model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration CanjarIteration NamedOrder RowHitting StageReflect

/-- The set `x` consists of a cardinal, a set of sets of natural numbers and a relation, and the
relation has a free sequence. -/
def HasFreeF (T : Set ZFSet.{u}) (x : ZFSet.{u}) : Prop :=
  ∃ o ∈ T, ∃ p ∈ T, ∃ q ∈ T, ∃ R ∈ T, q = ZFSet.pair o p ∧ x = ZFSet.pair q R ∧
    ∃ w ∈ T, w = ZFSet.omega ∧ ∃ A ∈ T, ∃ B ∈ T, IsFreeSequenceOn T o p w R A B

theorem pure_hasFreeF : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ HasFreeF T (ρ 0) := by
  unfold HasFreeF
  exact pure_ex (pure_ex (pure_ex (pure_ex ((PureDelta0.isPair 3 2 1).toPureFormula.and
    ((PureDelta0.isPair 1 0 4).toPureFormula.and (pure_ex ((PureDelta0.isOmega 0).toPureFormula.and
      (pure_ex (pure_ex (isFreeSequenceOn_def 6 5 2 3 1 0))))))))))

theorem hasFreeF_iff {T : Set ZFSet.{u}} [TransitiveModel T] {o p R : ZFSet.{u}} (ho : o ∈ T)
    (hp : p ∈ T) (hR : R ∈ T) : HasFreeF T (ZFSet.pair (ZFSet.pair o p) R) ↔
      ∃ A ∈ T, ∃ B ∈ T, IsFreeSequenceOn T o p ZFSet.omega R A B := by
  constructor
  · rintro ⟨o', -, p', -, _, -, R', -, rfl, h, _, -, rfl, h'⟩
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    exact h'
  · exact fun h ↦ ⟨o, ho, p, hp, _, pair_mem ho hp, R, hR, rfl, rfl, _, omega_mem, rfl, h⟩

/-- The formula which says that each generic extension has a free sequence. -/
noncomputable def freePsi : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop :=
  (modelFormula_forcedF.{u} (pure_hasFreeF.{u}).exists_formula.choose 0 1 2).choose

theorem freePsi_iff (N : CTM.{u}) (P : ForcingPoset N.carrier) (ho : P.one = ∅)
    {x : ZFSet.{u}} (hx : x ∈ N.carrier) :
    freePsi N.carrier (envCons P.P (envCons P.le fun _ ↦ x)) ↔
      ∀ H (hH : IsGeneric P H), HasFreeF (N.extend P hH).carrier x := by
  have hs := (modelFormula_forcedF.{u} (pure_hasFreeF.{u}).exists_formula.choose 0 1 2).choose_spec
  refine (hs.2 N.carrier N.model _ ?_).trans
    (forcedF_iff (fun T _ ↦
      (pure_hasFreeF.{u}).exists_formula.choose_spec T TransitiveModel.trans) N P ho hx)
  rintro (_ | _ | i)
  exacts [P.P_mem, P.le_mem, hx]

/-- The order with carrier `P`, relation `le` and top `∅` adds a free sequence for the
relation encoded in `x`, using the ground values of the cardinals and reals encoded there. -/
def ForcesFree (T : Set ZFSet.{u}) (P le x : ZFSet.{u}) : Prop :=
  freePsi T (envCons P (envCons le fun _ ↦ x))

theorem pure_forcesFree (p l x : ℕ) :
    PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ ForcesFree T (ρ p) (ρ l) (ρ x) := by
  have hpsi : PureFormula (freePsi.{u}) :=
    (modelFormula_forcedF.{u} (pure_hasFreeF.{u}).exists_formula.choose 0 1 2).choose_spec.1
  refine (hpsi.reindex (fun | 0 => p | 1 => l | _ => x)).of_iff fun T _ ρ _ ↦ ?_
  refine Iff.of_eq (congrArg _ (funext fun i ↦ ?_))
  rcases i with _ | _ | i <;> rfl

theorem forcesFree_iff {K : Set ZFSet.{u}} [TransitiveModel K] {N : CTM.{u}}
    {P : ForcingPoset N.carrier} (ho : P.one = ∅) (hs : K ⊆ N.carrier) {R} (hR : R ∈ K) :
    ForcesFree N.carrier P.P P.le (ZFSet.pair (ZFSet.pair (aleph1In K)
      (powersetIn K ZFSet.omega)) R) ↔
      ∀ H (hH : IsGeneric P H), HasFreeSequenceOver K (N.extend P hH).carrier R := by
  have hp := powersetIn_mem (M := K) omega_mem
  refine (freePsi_iff N P ho (hs (pair_mem (pair_mem aleph1In_mem hp) hR))).trans ?_
  refine forall₂_congr fun H hH ↦ ?_
  have ht := hs.trans (subset_genericExtension _ hH.one_mem)
  exact hasFreeF_iff (T := (N.extend P hH).carrier) (ht aleph1In_mem) (ht hp) (ht hR)

/-- The set `p` consists of all sets of natural numbers, and `R` is the relation described by
`Y`. -/
def DecodeF (T : Set ZFSet.{u}) (w e α Y p R : ZFSet.{u}) : Prop :=
  (∀ z ∈ T, z ∈ p ↔ z ⊆ w) ∧ ∀ z ∈ T, z ∈ R ↔ ∃ a ∈ p, ∃ b ∈ p, z = ZFSet.pair a b ∧
    ∃ x ∈ α, ∃ y ∈ α, (∃ t ∈ T, t = ZFSet.pair y w ∧ ZFSet.pair x t ∈ Y) ∧
      (∀ k ∈ w, k ∈ a ↔ ∃ t ∈ T, t = ZFSet.pair k e ∧ ZFSet.pair x t ∈ Y) ∧
        ∀ k ∈ w, k ∈ b ↔ ∃ t ∈ T, t = ZFSet.pair k e ∧ ZFSet.pair y t ∈ Y

theorem decodeF_iff {T : Set ZFSet.{u}} [TransitiveModel T] {α Y p R : ZFSet.{u}} (hα : α ∈ T)
    (hp : p ∈ T) (hR : R ∈ T) : DecodeF T ZFSet.omega ∅ α Y p R ↔
      p = powersetIn T ZFSet.omega ∧ R = decodeRel T α Y := by
  have hw : ZFSet.omega.{u} ∈ T := omega_mem
  have h0 := empty_mem T
  have hP := powersetIn_mem hw
  have ht {k x e : ZFSet.{u}} (hk : k ∈ T) (he : e ∈ T) :
      (∃ t ∈ T, t = ZFSet.pair k e ∧ ZFSet.pair x t ∈ Y) ↔ ZFSet.pair x (ZFSet.pair k e) ∈ Y :=
    ⟨fun ⟨_, _, h, h'⟩ ↦ h ▸ h', fun h ↦ ⟨_, pair_mem hk he, rfl, h⟩⟩
  have hd {z : ZFSet.{u}} : z ∈ decodeRel T α Y ↔ ∃ a ∈ powersetIn T ZFSet.omega,
      ∃ b ∈ powersetIn T ZFSet.omega, z = ZFSet.pair a b ∧
        ∃ x ∈ α, ∃ y ∈ α, (∃ t ∈ T, t = ZFSet.pair y ZFSet.omega ∧ ZFSet.pair x t ∈ Y) ∧
          (∀ k ∈ ZFSet.omega, k ∈ a ↔ ∃ t ∈ T, t = ZFSet.pair k ∅ ∧ ZFSet.pair x t ∈ Y) ∧
            ∀ k ∈ ZFSet.omega, k ∈ b ↔ ∃ t ∈ T, t = ZFSet.pair k ∅ ∧ ZFSet.pair y t ∈ Y := by
    unfold decodeRel
    refine ZFSet.mem_sep.trans ((and_iff_right_of_imp ?_).trans ?_)
    · rintro ⟨a, ha, b, hb, rfl, -⟩
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · refine exists_congr fun a ↦ and_congr_right fun _ ↦ exists_congr fun b ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun x ↦
          and_congr_right fun _ ↦ exists_congr fun y ↦ and_congr_right fun hy ↦ ?_
      refine and_congr (ht (trans hα hy) hw).symm (and_congr ?_ ?_) <;>
        exact forall₂_congr fun k hk ↦ iff_congr Iff.rfl (ht (trans hw hk) h0).symm
  constructor
  · rintro ⟨h1, h2⟩
    obtain rfl : p = powersetIn T ZFSet.omega := ZFSet.ext fun z ↦ by
      rw [mem_powersetIn hw]
      exact ⟨fun hz ↦ ⟨trans hp hz, (h1 z (trans hp hz)).mp hz⟩, fun hz ↦ (h1 z hz.1).mpr hz.2⟩
    refine ⟨rfl, ZFSet.ext fun z ↦ ⟨fun hz ↦ hd.mpr ((h2 z (trans hR hz)).mp hz), fun hz ↦ ?_⟩⟩
    have hzT : z ∈ T := by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := hd.mp hz
      exact pair_mem (trans hP ha) (trans hP hb)
    exact (h2 z hzT).mpr (hd.mp hz)
  · rintro ⟨rfl, rfl⟩
    exact ⟨fun z hz ↦ (mem_powersetIn hw).trans (and_iff_right hz), fun z _ ↦ hd⟩

theorem pure_decodeF (w e α Y p R : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
    DecodeF T (ρ w) (ρ e) (ρ α) (ρ Y) (ρ p) (ρ R) := by
  unfold DecodeF
  have h (x y w Y : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
      ∃ t ∈ T, t = ZFSet.pair (ρ y) (ρ w) ∧ ZFSet.pair (ρ x) t ∈ ρ Y :=
    pure_ex ((PureDelta0.isPair (y + 1) (w + 1) 0).toPureFormula.and
      (PureDelta0.pair_mem (x + 1) 0 (Y + 1)).toPureFormula)
  refine .and (pure_all ((PureDelta0.mem 0 (p + 1)).toPureFormula.iff
    (PureDelta0.subset 0 (w + 1)).toPureFormula)) (pure_all ((PureDelta0.mem 0
      (R + 1)).toPureFormula.iff (pure_bex (p + 1) (pure_bex (p + 2) (.and
        (PureDelta0.isPair 1 0 2).toPureFormula (pure_bex (α + 3) (pure_bex (α + 4) (.and
          (h 1 0 (w + 5) (Y + 5)) (.and ?_ ?_)))))))))
  · exact pure_ball (w + 5) ((PureDelta0.mem 0 4).toPureFormula.iff (h 2 0 (e + 6) (Y + 6)))
  · exact pure_ball (w + 5) ((PureDelta0.mem 0 3).toPureFormula.iff (h 1 0 (e + 6) (Y + 6)))

/-- **The formula for the orders which add a free sequence.** The variables are the order, the pair
of an ordinal and a set of triples, the set `ω` and the cardinal `ω₁`. -/
def FreeForm (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ R ∈ T, (FieldF T (ρ 0) R ∧ PicF T R (ρ 0) ∧ TotF T R (ρ 0)) ∧ ∃ α ∈ T, ∃ Y ∈ T,
    ρ 1 = ZFSet.pair α Y ∧ ∃ e ∈ T, e = ∅ ∧ ∃ p ∈ T, ∃ F ∈ T, DecodeF T (ρ 2) e α Y p F ∧
      ∃ q ∈ T, q = ZFSet.pair (ρ 3) p ∧ ∃ x ∈ T, x = ZFSet.pair q F ∧
        freePsi T (envCons R (envCons (ρ 0) fun _ ↦ x))

theorem pure_freeForm : PureFormula (FreeForm.{u}) := by
  exact pure_ex (.and (.and (pure_fieldF 1 0) (.and (pure_picF 0 1) (pure_totF 0 1)))
    (pure_ex (pure_ex (.and (PureDelta0.isPair 1 0 4).toPureFormula (pure_ex (.and
      (PureDelta0.isEmpty 0).toPureFormula (pure_ex (pure_ex (.and (pure_decodeF 8 2 4 3 1 0)
        (pure_ex (.and (PureDelta0.isPair 10 2 0).toPureFormula (pure_ex (.and
          (PureDelta0.isPair 1 2 0).toPureFormula (pure_forcesFree 7 8 0))))))))))))))

/-- The orders satisfy the isomorphism condition and are totally proper. -/
theorem FreeForm.good {V : Set ZFSet.{u}} [TransitiveModel V] {X r a : ZFSet.{u}}
    {par : ℕ → ZFSet.{u}} (hX : X ∈ V) (hr : r ∈ V) (ho : IsOrderOn X r)
    (h : FreeForm V (vars r a par)) :
    IsPicIn V (orderPoset hX hr ho) ∧ TotallyProper V (orderPoset hX hr ho) := by
  obtain ⟨R, hR, ⟨hf, h2, h3⟩, -⟩ := h
  obtain rfl := (fieldF_iff hX hr ho hR).mp hf
  exact ⟨(picF_iff (orderPoset hX hr ho)).mp h2, (totF_iff (orderPoset hX hr ho)).mp h3⟩

/-- **The meaning of the formula.** -/
theorem freeForm_iff (N : CTM.{u}) {X r α Y : ZFSet.{u}} {par : ℕ → ZFSet.{u}}
    (h0 : par 0 = ZFSet.omega) (h1 : par 1 = aleph1In N.carrier) (hX : X ∈ N.carrier)
    (hr : r ∈ N.carrier) (ho : IsOrderOn X r) (hα : α ∈ N.carrier) (hY : Y ∈ N.carrier) :
    FreeForm N.carrier (vars r (ZFSet.pair α Y) par) ↔
      (IsPicIn N.carrier (orderPoset hX hr ho) ∧ TotallyProper N.carrier (orderPoset hX hr ho)) ∧
        ∀ H (hH : IsGeneric (orderPoset hX hr ho) H),
          HasFreeSequenceOver N.carrier (N.extend _ hH).carrier (decodeRel N.carrier α Y) := by
  let Q := orderPoset hX hr ho
  have hP : powersetIn N.carrier ZFSet.omega ∈ N.carrier := powersetIn_mem omega_mem
  have hF : decodeRel N.carrier α Y ∈ N.carrier := decodeRel_mem hα hY
  have ho1 : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hx := pair_mem (pair_mem ho1 hP) hF
  have key : freePsi N.carrier (envCons Q.P (envCons r fun _ ↦ ZFSet.pair (ZFSet.pair
      (aleph1In N.carrier) (powersetIn N.carrier ZFSet.omega)) (decodeRel N.carrier α Y))) ↔
        ∀ H (hH : IsGeneric Q H),
          HasFreeSequenceOver N.carrier (N.extend _ hH).carrier (decodeRel N.carrier α Y) := by
    refine (freePsi_iff N Q rfl hx).trans (forall₂_congr fun H hH ↦ ?_)
    have hs := subset_genericExtension Q hH.one_mem
    exact hasFreeF_iff (T := (N.extend Q hH).carrier) (hs ho1) (hs hP) (hs hF)
  unfold FreeForm
  constructor
  · rintro ⟨R, hR, ⟨hf, h2, h3⟩, α', -, Y', -, he, _, -, rfl, p, hp, F, hFN, hd, _, -, rfl, _, -,
      rfl, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair α Y = ZFSet.pair α' Y' from he)
    obtain rfl := (fieldF_iff hX hr ho hR).mp hf
    change DecodeF N.carrier (par 0) ∅ α Y p F at hd
    rw [h0, decodeF_iff hα hp hFN] at hd
    obtain ⟨rfl, rfl⟩ := hd
    refine ⟨⟨(picF_iff Q).mp h2, (totF_iff Q).mp h3⟩, key.mp ?_⟩
    rw [← h1]
    exact h
  · rintro ⟨⟨h2, h3⟩, h⟩
    refine ⟨Q.P, Q.P_mem, ⟨(fieldF_iff hX hr ho Q.P_mem).mpr rfl, (picF_iff Q).mpr h2,
      (totF_iff Q).mpr h3⟩, α, hα, Y, hY, rfl, ∅, empty_mem _, rfl, _, hP, _, hF, ?_, _,
        pair_mem ho1 hP, ?_, _, hx, rfl, key.mpr h⟩
    · change DecodeF N.carrier (par 0) ∅ α Y _ _
      rw [h0, decodeF_iff hα hP hF]
      exact ⟨rfl, rfl⟩
    · exact congrArg (fun o ↦ ZFSet.pair o _) h1.symm

end TopologyByExample.Forcing.FarRelationRows
