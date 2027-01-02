/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Names.Valuation

/-!
# Complete embeddings of forcing posets

Complete embeddings between forcing posets. A generic filter pulls back to a generic filter, names
are pushed forward, and the smaller extension is contained in the larger one.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- A complete embedding `i : Q → P` between two forcing posets in `M`, formulated via the
standard reduction property (Kunen VII.7.1). -/
structure CompleteEmbedding (Q P : ForcingPoset M) : Type (u + 1) where
  /-- The underlying function `i : Q.P → P.P`. -/
  fn : ZFSet.{u}
  /-- `i ∈ M`. -/
  fn_mem : fn ∈ M
  /-- `i` is a function from `Q.P` to `P.P`. -/
  isFunc : ZFSet.IsFunc Q.P P.P fn
  /-- `i(1_Q) = 1_P`. -/
  map_one : apply fn Q.one = P.one
  /-- Order preservation: `q₁ ≤_Q q₂ → i(q₁) ≤_P i(q₂)`. -/
  mono : ∀ q₁ ∈ Q.P, ∀ q₂ ∈ Q.P, Q.Le q₁ q₂ → P.Le (apply fn q₁) (apply fn q₂)
  /-- Incompatibility preservation: `q₁ ⊥_Q q₂ → i(q₁) ⊥_P i(q₂)`. -/
  incompat : ∀ q₁ ∈ Q.P, ∀ q₂ ∈ Q.P, Q.Incompat q₁ q₂ → P.Incompat (apply fn q₁) (apply fn q₂)
  /-- Reduction property: every `p ∈ P.P` has a reduction `q ∈ Q.P` such that every `q' ≤_Q q`
  maps to a condition compatible with `p`. -/
  reduction : ∀ p ∈ P.P, ∃ q ∈ Q.P, ∀ q' ∈ Q.P, Q.Le q' q → P.Compat (apply fn q') p

namespace CompleteEmbedding

variable {Q P : ForcingPoset M}

theorem apply_mem_P (i : CompleteEmbedding Q P) {q : ZFSet.{u}} (hq : q ∈ Q.P) :
    apply i.fn q ∈ P.P :=
  apply_mem_codomain i.isFunc hq

/-- Pullback of a filter `G ⊆ P.P` along a complete embedding `i : Q → P`. -/
def preimage (i : CompleteEmbedding Q P) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { q | q ∈ Q.P ∧ apply i.fn q ∈ G }

/-- Pulling back an `M`-generic filter on `P` along a complete embedding `i : Q → P` yields an
`M`-generic filter on `Q`. -/
theorem preimage_isGeneric (i : CompleteEmbedding Q P) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    IsGeneric Q (i.preimage G) where
  subset := fun _ h => h.1
  one_mem := ⟨Q.one_mem_P, i.map_one.symm ▸ hG.one_mem⟩
  upward := fun q₁ q₂ hq₁ hq₂ hle =>
    ⟨hq₂, hG.upward hq₁.2 (i.apply_mem_P hq₂) (i.mono q₁ hq₁.1 q₂ hq₂ hle)⟩
  directed := fun q₁ q₂ hq₁ hq₂ => by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hq₁M : q₁ ∈ M := hTrans Q.P_mem hq₁.1
    have hq₂M : q₂ ∈ M := hTrans Q.P_mem hq₂.1
    obtain ⟨p₀, hp₀G, hp₀1, hp₀2⟩ := hG.directed hq₁.2 hq₂.2
    -- `D = { p ∈ P.P | ∃ q ∈ Q.P, q ≤ q₁ ∧ q ≤ q₂ ∧ p ≤ i(q) }` is dense below `p₀`!
    let D := ZFSet.sep (fun p => ∃ q ∈ Q.P, Q.Le q q₁ ∧ Q.Le q q₂ ∧
      ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧ P.Le p r) P.P
    have hDM : D ∈ M := by
      have hP : Definable1 M (fun p => ∃ q ∈ Q.P, Q.Le q q₁ ∧ Q.Le q q₂ ∧
          ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧ P.Le p r) :=
        ((Delta0Pred.bex_const hTrans Q.P_mem
          (((Q.delta0_le 1 0).spec hq₁M).and
            (((Q.delta0_le 1 0).spec hq₂M).and
              (Delta0Pred.bex_const hTrans P.P_mem
                ((Delta0Pred.pair_mem_const hTrans hNe i.fn_mem 1 0).and
                  (P.delta0_le 2 0)))))).toDefinable).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP P.P_mem
    have hDdense : P.IsDenseBelow p₀ D := by
      intro p hpP hpp₀
      obtain ⟨q, hqQ, hred⟩ := i.reduction p hpP
      have hcomp1 : Q.Compat q q₁ := by
        by_contra hinc
        exact i.incompat q hqQ q₁ hq₁.1 hinc
          (let ⟨s, hs, hsq, hsp⟩ := hred q hqQ (Q.le_refl q hqQ)
           ⟨s, hs, hsq, hsp.trans (hpp₀.trans hp₀1)⟩)
      obtain ⟨r₁, hr₁Q, hr₁q, hr₁1⟩ := hcomp1
      have hcomp2 : Q.Compat r₁ q₂ := by
        by_contra hinc
        exact i.incompat r₁ hr₁Q q₂ hq₂.1 hinc
          (let ⟨s, hs, hsr, hsp⟩ := hred r₁ hr₁Q hr₁q
           ⟨s, hs, hsr, hsp.trans (hpp₀.trans hp₀2)⟩)
      obtain ⟨r, hrQ, hrr₁, hr2⟩ := hcomp2
      have hrq : Q.Le r q := hrr₁.trans hr₁q
      have hr1 : Q.Le r q₁ := hrr₁.trans hr₁1
      obtain ⟨s, hsP, hsi, hsp⟩ := hred r hrQ hrq
      have hfn := isFunction_of_isFunc i.isFunc
      have hpair : ZFSet.pair r (apply i.fn r) ∈ i.fn :=
        pair_apply_mem hfn ((dom_eq_of_isFunc i.isFunc).symm ▸ hrQ)
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, r, hrQ, hr1, hr2, apply i.fn r, i.apply_mem_P hrQ,
        hpair, hsi⟩, hsp⟩
    obtain ⟨p, hpG, hpD, _⟩ := hG.meets_denseBelow hp₀G hDM hDdense
    obtain ⟨_, q, hqQ, hqq₁, hqq₂, r, hrP, hqr, hpr⟩ := ZFSet.mem_sep.mp hpD
    have hreq : r = apply i.fn q := (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hqr).symm
    exact ⟨q, ⟨hqQ, hG.upward hpG (hreq ▸ hrP) (hreq ▸ hpr)⟩, hqq₁, hqq₂⟩
  meets_dense := fun D hDM hDdense => by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    -- `E = { p ∈ P.P | ∃ q ∈ D, q ∈ Q.P ∧ P.Le p (apply i.fn q) }` is dense in `P`!
    let E := ZFSet.sep (fun p => ∃ q ∈ D, q ∈ Q.P ∧
      ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧ P.Le p r) P.P
    have hEM : E ∈ M := by
      have hP : Definable1 M (fun p => ∃ q ∈ D, q ∈ Q.P ∧
          ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧ P.Le p r) :=
        (Delta0Pred.bex_const hTrans hDM
          ((Delta0Pred.mem_const Q.P_mem 0).and
            (Delta0Pred.bex_const hTrans P.P_mem
              ((Delta0Pred.pair_mem_const hTrans hNe i.fn_mem 1 0).and
                (P.delta0_le 2 0))))).toDefinable
      exact TransitiveModel.sep_mem_of_definable hP P.P_mem
    have hEdense : P.IsDense E := by
      intro p hpP
      obtain ⟨q, hqQ, hred⟩ := i.reduction p hpP
      obtain ⟨q', hq'D, hq'q⟩ := hDdense q hqQ
      have hq'Q : q' ∈ Q.P := hq'q.mem_left
      obtain ⟨s, hsP, hsi, hsp⟩ := hred q' hq'Q hq'q
      have hpair : ZFSet.pair q' (apply i.fn q') ∈ i.fn :=
        pair_apply_mem (isFunction_of_isFunc i.isFunc) ((dom_eq_of_isFunc i.isFunc).symm ▸ hq'Q)
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, q', hq'D, hq'Q, apply i.fn q', i.apply_mem_P hq'Q,
        hpair, hsi⟩, hsp⟩
    obtain ⟨p, hpG, hpE⟩ := hG.meets_dense E hEM hEdense
    obtain ⟨_, q, hqD, hqQ, r, hrP, hqr, hpr⟩ := ZFSet.mem_sep.mp hpE
    have hreq : r = apply i.fn q := (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hqr).symm
    exact ⟨q, ⟨hqQ, hG.upward hpG (hreq ▸ hrP) (hreq ▸ hpr)⟩, hqD⟩

/-- Push a `Q`-name `τ` forward to a `P`-name `i.mapName τ` by recursion on `τ`:
`i.mapName τ = { (i.mapName σ, i(q)) | (σ, q) ∈ τ, q ∈ Q.P }`. -/
def mapName (i : CompleteEmbedding Q P) (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun p : ZFSet.sep (fun z => ∃ σ ∈ dom τ, ∃ q ∈ Q.P, z = ZFSet.pair σ q) τ =>
    ZFSet.pair (i.mapName (ZFSet.sUnion (ZFSet.sep (fun σ => ∃ q ∈ Q.P, p.val = ZFSet.pair σ q)
      (dom τ)))) (apply i.fn (ZFSet.sUnion (ZFSet.sep (fun q => ∃ σ ∈ dom τ, p.val = ZFSet.pair σ q)
      Q.P))))
termination_by τ.rank
decreasing_by
  have hp := p.property
  obtain ⟨_, σ, hσdom, q, hqQ, hpeq⟩ := ZFSet.mem_sep.mp hp
  have heq : ZFSet.sUnion
      (ZFSet.sep (fun σ' => ∃ q' ∈ Q.P, p.val = ZFSet.pair σ' q') (dom τ)) = σ := by
    have hsep : ZFSet.sep (fun σ' => ∃ q' ∈ Q.P, p.val = ZFSet.pair σ' q') (dom τ) = {σ} := by
      ext σ'
      rw [ZFSet.mem_sep, ZFSet.mem_singleton]
      exact ⟨fun ⟨_, q', _, hp'⟩ => (ZFSet.pair_inj.mp (hp'.symm.trans hpeq)).1,
        fun h => h ▸ ⟨hσdom, q, hqQ, hpeq⟩⟩
    rw [hsep, ZFSet.sUnion_singleton]
  rw [heq]
  exact rank_lt_of_mem_dom hσdom

theorem mem_mapName (i : CompleteEmbedding Q P) {τ z : ZFSet.{u}} :
    z ∈ i.mapName τ ↔ ∃ σ q, ZFSet.pair σ q ∈ τ ∧ q ∈ Q.P ∧
      z = ZFSet.pair (i.mapName σ) (apply i.fn q) := by
  rw [mapName, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨p, hp⟩, rfl⟩
    obtain ⟨hpτ, σ, hσdom, q, hqQ, hpeq⟩ := ZFSet.mem_sep.mp hp
    have hσeq : ZFSet.sUnion
        (ZFSet.sep (fun σ' => ∃ q' ∈ Q.P, p = ZFSet.pair σ' q') (dom τ)) = σ := by
      have hsep : ZFSet.sep (fun σ' => ∃ q' ∈ Q.P, p = ZFSet.pair σ' q') (dom τ) = {σ} := by
        ext σ'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, q', _, hp'⟩ => (ZFSet.pair_inj.mp (hp'.symm.trans hpeq)).1,
          fun h => h ▸ ⟨hσdom, q, hqQ, hpeq⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    have hqeq : ZFSet.sUnion
        (ZFSet.sep (fun q' => ∃ σ' ∈ dom τ, p = ZFSet.pair σ' q') Q.P) = q := by
      have hsep : ZFSet.sep (fun q' => ∃ σ' ∈ dom τ, p = ZFSet.pair σ' q') Q.P = {q} := by
        ext q'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, σ', _, hp'⟩ => (ZFSet.pair_inj.mp (hp'.symm.trans hpeq)).2,
          fun h => h ▸ ⟨hqQ, σ, hσdom, hpeq⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    rw [hσeq, hqeq]
    exact ⟨σ, q, hpeq ▸ hpτ, hqQ, rfl⟩
  · rintro ⟨σ, q, hσq, hqQ, rfl⟩
    have hσdom : σ ∈ dom τ := mem_dom.mpr ⟨q, hσq⟩
    have hmem : ZFSet.pair σ q ∈
        ZFSet.sep (fun z => ∃ σ' ∈ dom τ, ∃ q' ∈ Q.P, z = ZFSet.pair σ' q') τ :=
      ZFSet.mem_sep.mpr ⟨hσq, σ, hσdom, q, hqQ, rfl⟩
    refine ⟨⟨ZFSet.pair σ q, hmem⟩, ?_⟩
    have hσeq : ZFSet.sUnion
        (ZFSet.sep (fun σ' => ∃ q' ∈ Q.P, ZFSet.pair σ q = ZFSet.pair σ' q') (dom τ)) = σ := by
      have hsep : ZFSet.sep (fun σ' => ∃ q' ∈ Q.P, ZFSet.pair σ q = ZFSet.pair σ' q')
          (dom τ) = {σ} := by
        ext σ'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, q', _, hp'⟩ => (ZFSet.pair_inj.mp hp'.symm).1,
          fun h => by subst h; exact ⟨hσdom, q, hqQ, rfl⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    have hqeq : ZFSet.sUnion
        (ZFSet.sep (fun q' => ∃ σ' ∈ dom τ, ZFSet.pair σ q = ZFSet.pair σ' q') Q.P) = q := by
      have hsep : ZFSet.sep (fun q' => ∃ σ' ∈ dom τ, ZFSet.pair σ q = ZFSet.pair σ' q')
          Q.P = {q} := by
        ext q'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, σ', _, hp'⟩ => (ZFSet.pair_inj.mp hp'.symm).2,
          fun h => by subst h; exact ⟨hqQ, σ, hσdom, rfl⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    rw [hσeq, hqeq]

theorem isName_mapName (i : CompleteEmbedding Q P) {τ : ZFSet.{u}} (hτ : IsName Q.P τ) :
    IsName P.P (i.mapName τ) := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    rw [isName_iff]
    intro z hz
    obtain ⟨σ, q, hσq, hqQ, rfl⟩ := i.mem_mapName.mp hz
    exact ⟨i.mapName σ, apply i.fn q, rfl, i.apply_mem_P hqQ,
      ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨q, hσq⟩)) (hτ.of_pair_mem hσq).1 rfl⟩

/-- Pushing a `Q`-name forward via `i.mapName` and evaluating at `G` agrees with evaluating at
the pulled-back filter `i.preimage G`. -/
theorem val_mapName (i : CompleteEmbedding Q P) {G : Set ZFSet.{u}}
    {τ : ZFSet.{u}} (hτ : IsName Q.P τ) :
    val G (i.mapName τ) = val (i.preimage G) τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    ext z
    rw [mem_val, mem_val]
    constructor
    · rintro ⟨σ', p, hσ'p, hpG, rfl⟩
      obtain ⟨σ, q, hσq, hqQ, hpair⟩ := i.mem_mapName.mp hσ'p
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨q, hσq⟩))
        (hτ.of_pair_mem hσq).1 rfl
      exact ⟨σ, q, hσq, ⟨hqQ, hpG⟩, hih.symm⟩
    · rintro ⟨σ, q, hσq, ⟨hqQ, hiqG⟩, rfl⟩
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨q, hσq⟩))
        (hτ.of_pair_mem hσq).1 rfl
      exact ⟨i.mapName σ, apply i.fn q, i.mem_mapName.mpr ⟨σ, q, hσq, hqQ, rfl⟩, hiqG, hih⟩

private def IsMapNameApprox (i : CompleteEmbedding Q P) (F : ZFSet.{u}) : Prop :=
  IsFunction F ∧
  (∀ x ∈ dom F, dom x ⊆ dom F) ∧
  (∀ x ∈ dom F, ∀ z, z ∈ apply F x ↔
    ∃ σ ∈ dom x, ∃ q ∈ Q.P, ZFSet.pair σ q ∈ x ∧
      z = ZFSet.pair (apply F σ) (apply i.fn q))

private theorem definable1_isMapNameApprox (i : CompleteEmbedding Q P) :
    Definable1 M (IsMapNameApprox i) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hCl : Delta0Pred M (fun ρ =>
      ∀ x ∈ ρ 0, ∀ p ∈ x, ∀ u ∈ p, ∀ σ ∈ u, ∀ v ∈ p, ∀ q ∈ v, p = ZFSet.pair σ q → σ ∈ ρ 0) :=
    Delta0Pred.ball hTrans 0 (Delta0Pred.ball hTrans 0 (Delta0Pred.ball hTrans 0
      (Delta0Pred.ball hTrans 0 (Delta0Pred.ball hTrans 2 (Delta0Pred.ball hTrans 0
        ((Delta0Pred.isPair hTrans hNe 2 0 4).imp (Delta0Pred.mem hNe 2 6)))))))
  have hEq1 : DefinablePred M (fun ρ =>
      ∀ z ∈ ρ 0, ∃ p ∈ ρ 1, ∃ u ∈ p, ∃ σ ∈ u, ∃ v ∈ p, ∃ q ∈ v,
        p = ZFSet.pair σ q ∧ q ∈ Q.P ∧
        ∃ y ∈ M, ZFSet.pair σ y ∈ ρ 3 ∧ ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧
          z = ZFSet.pair y r) :=
    (DefinablePred.ball hTrans 0 (DefinablePred.bex hTrans 2 (DefinablePred.bex hTrans 0
      (DefinablePred.bex hTrans 0 (DefinablePred.bex hTrans 2 (DefinablePred.bex hTrans 0
        ((Delta0Pred.isPair hTrans hNe 2 0 4).toDefinable.and
          ((Delta0Pred.mem_const Q.P_mem 0).toDefinable.and
            (DefinablePred.ex ((Delta0Pred.pair_mem hTrans hNe 3 0 10).toDefinable.and
              (DefinablePred.bex_const hTrans P.P_mem
                ((Delta0Pred.pair_mem_const hTrans hNe i.fn_mem 2 0).toDefinable.and
                  (Delta0Pred.isPair hTrans hNe 1 0 7).toDefinable)))))))))))).of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  have hEq2 : DefinablePred M (fun ρ =>
      ∀ p ∈ ρ 1, ∀ u ∈ p, ∀ σ ∈ u, ∀ v ∈ p, ∀ q ∈ v,
        p = ZFSet.pair σ q → q ∈ Q.P →
        ∀ y ∈ M, ZFSet.pair σ y ∈ ρ 3 → ∀ r ∈ P.P, ZFSet.pair q r ∈ i.fn →
          ZFSet.pair y r ∈ ρ 0) :=
    (DefinablePred.ball hTrans 1 (DefinablePred.ball hTrans 0 (DefinablePred.ball hTrans 0
      (DefinablePred.ball hTrans 2 (DefinablePred.ball hTrans 0
        ((Delta0Pred.isPair hTrans hNe 2 0 4).toDefinable.imp
          ((Delta0Pred.mem_const Q.P_mem 0).toDefinable.imp
            (DefinablePred.all ((Delta0Pred.pair_mem hTrans hNe 3 0 9).toDefinable.imp
              (DefinablePred.ball_const hTrans P.P_mem
                ((Delta0Pred.pair_mem_const hTrans hNe i.fn_mem 2 0).toDefinable.imp
                  (Delta0Pred.pair_mem hTrans hNe 1 0 7).toDefinable))))))))))).of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  have hFull : DefinablePred M (fun ρ =>
      IsFunction (ρ 0) ∧ ∃ D ∈ M, D = dom (ρ 0) ∧
        (∀ x ∈ D, ∀ p ∈ x, ∀ u ∈ p, ∀ σ ∈ u, ∀ v ∈ p, ∀ q ∈ v, p = ZFSet.pair σ q → σ ∈ D) ∧
        ∀ x ∈ D, ∃ w ∈ M, ZFSet.pair x w ∈ ρ 0 ∧
          (∀ z ∈ w, ∃ p ∈ x, ∃ u ∈ p, ∃ σ ∈ u, ∃ v ∈ p, ∃ q ∈ v,
            p = ZFSet.pair σ q ∧ q ∈ Q.P ∧
            ∃ y ∈ M, ZFSet.pair σ y ∈ ρ 0 ∧ ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧
              z = ZFSet.pair y r) ∧
          (∀ p ∈ x, ∀ u ∈ p, ∀ σ ∈ u, ∀ v ∈ p, ∀ q ∈ v,
            p = ZFSet.pair σ q → q ∈ Q.P →
            ∀ y ∈ M, ZFSet.pair σ y ∈ ρ 0 → ∀ r ∈ P.P, ZFSet.pair q r ∈ i.fn →
              ZFSet.pair y r ∈ w)) :=
    ((Delta0Pred.isFunction hTrans hNe 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
        (hCl.toDefinable.and (DefinablePred.ball hTrans 0 (DefinablePred.ex
          ((Delta0Pred.pair_mem hTrans hNe 1 0 3).toDefinable.and (hEq1.and hEq2)))))))).of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  refine hFull.of_iff fun ρ hρ => and_congr_right fun hfn => ?_
  have hfnI := isFunction_of_isFunc i.isFunc
  have hdomI := dom_eq_of_isFunc i.isFunc
  constructor
  · rintro ⟨D, _, rfl, hcl, hball⟩
    have hcl' : ∀ x ∈ dom (ρ 0), dom x ⊆ dom (ρ 0) := by
      intro x hx σ hσ
      obtain ⟨q, hσq⟩ := mem_dom.mp hσ
      exact hcl x hx (ZFSet.pair σ q) hσq {σ} (ZFSet.mem_pair.mpr (Or.inl rfl)) σ
        (ZFSet.mem_singleton.mpr rfl) {σ, q} (ZFSet.mem_pair.mpr (Or.inr rfl)) q
        (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl
    refine ⟨hcl', fun x hx z => ?_⟩
    obtain ⟨w, _, hxw, hf, hb⟩ := hball x hx
    rw [apply_eq_of_mem hfn hxw]
    constructor
    · intro hzw
      obtain ⟨p, hpx, _, _, σ, _, _, _, q, _, hpeq, hqQ, y, _, hσy, r, _, hqr, rfl⟩ := hf z hzw
      rw [← apply_eq_of_mem hfn hσy, ← apply_eq_of_mem hfnI hqr]
      exact ⟨σ, mem_dom.mpr ⟨q, hpeq ▸ hpx⟩, q, hqQ, hpeq ▸ hpx, rfl⟩
    · rintro ⟨σ, hσdom, q, hqQ, hσq, rfl⟩
      have hσF : σ ∈ dom (ρ 0) := hcl' x hx hσdom
      have hyM : apply (ρ 0) σ ∈ M := apply_mem (hρ 0) (hTrans (dom_mem (hρ 0)) hσF)
      exact hb (ZFSet.pair σ q) hσq {σ} (ZFSet.mem_pair.mpr (Or.inl rfl)) σ
        (ZFSet.mem_singleton.mpr rfl) {σ, q} (ZFSet.mem_pair.mpr (Or.inr rfl)) q
        (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl hqQ _ hyM (pair_apply_mem hfn hσF)
        (apply i.fn q) (i.apply_mem_P hqQ) (pair_apply_mem hfnI (hdomI ▸ hqQ))
  · rintro ⟨hcl, hiff⟩
    refine ⟨dom (ρ 0), dom_mem (hρ 0), rfl,
      fun x hx p hp _ _ σ _ _ _ q _ hpeq => hcl x hx (mem_dom.mpr ⟨q, hpeq ▸ hp⟩),
      fun x hx => ?_⟩
    have hxM := hTrans (dom_mem (hρ 0)) hx
    refine ⟨apply (ρ 0) x, apply_mem (hρ 0) hxM, pair_apply_mem hfn hx, fun z hz => ?_,
      fun p hp _ _ σ _ _ _ q _ hpeq hqQ y _ hσy r _ hqr => ?_⟩
    · obtain ⟨σ, hσdom, q, hqQ, hσq, rfl⟩ := (hiff x hx z).mp hz
      have hσF : σ ∈ dom (ρ 0) := hcl x hx hσdom
      exact ⟨ZFSet.pair σ q, hσq, {σ}, ZFSet.mem_pair.mpr (Or.inl rfl), σ,
        ZFSet.mem_singleton.mpr rfl, {σ, q}, ZFSet.mem_pair.mpr (Or.inr rfl), q,
        ZFSet.mem_pair.mpr (Or.inr rfl), rfl, hqQ, apply (ρ 0) σ,
        apply_mem (hρ 0) (hTrans (dom_mem (hρ 0)) hσF), pair_apply_mem hfn hσF,
        apply i.fn q, i.apply_mem_P hqQ, pair_apply_mem hfnI (hdomI ▸ hqQ), rfl⟩
    · rw [hiff x hx, ← apply_eq_of_mem hfn hσy, ← apply_eq_of_mem hfnI hqr]
      exact ⟨σ, mem_dom.mpr ⟨q, hpeq ▸ hp⟩, q, hqQ, hpeq ▸ hp, rfl⟩

/-- The internal recursion records the name map on a set containing the input
and closed under immediate subnames. This also witnesses definability when
the embedding varies. -/
theorem exists_mapNameGraph (i : CompleteEmbedding Q P) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    ∃ F ∈ M, τ ∈ dom F ∧ (∀ x ∈ dom F, dom x ⊆ dom F) ∧
      ∀ x ∈ dom F, apply F x = i.mapName x := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hAgree : ∀ F, IsMapNameApprox i F → ∀ x ∈ dom F, apply F x = i.mapName x := by
    intro F hF x hx
    induction hr : x.rank using WellFoundedLT.induction generalizing x with
    | ind α ih =>
      ext z
      rw [hF.2.2 x hx, i.mem_mapName]
      constructor
      · rintro ⟨σ, hσdom, q, hqQ, hσq, rfl⟩
        rw [ih σ.rank (hr ▸ rank_lt_of_mem_dom hσdom) σ (hF.2.1 x hx hσdom) rfl]
        exact ⟨σ, q, hσq, hqQ, rfl⟩
      · rintro ⟨σ, q, hσq, hqQ, rfl⟩
        have hσdom : σ ∈ dom x := mem_dom.mpr ⟨q, hσq⟩
        rw [← ih σ.rank (hr ▸ rank_lt_of_mem_dom hσdom) σ (hF.2.1 x hx hσdom) rfl]
        exact ⟨σ, hσdom, q, hqQ, hσq, rfl⟩
  have hApproxDef : Definable1 M (IsMapNameApprox i) := definable1_isMapNameApprox i
  suffices hEx : ∀ x ∈ M, ∃ F ∈ M, IsMapNameApprox i F ∧ x ∈ dom F by
    obtain ⟨F, hFM, hF, hdom⟩ := hEx τ hτM
    exact ⟨F, hFM, hdom, hF.2.1, hAgree F hF⟩
  intro x hxM
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    have hPDef : Definable2 M (fun σ F => IsMapNameApprox i F ∧ σ ∈ dom F) :=
      (hApproxDef.reindex (fun | 0 => 1 | n => n)).and
        (Delta0Pred.mem_dom hTrans hNe 0 1).toDefinable
    have hex : ∀ σ ∈ dom x, ∃ F ∈ M, IsMapNameApprox i F ∧ σ ∈ dom F := fun σ hσ =>
      ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) σ (hTrans (dom_mem hxM) hσ) rfl
    obtain ⟨B, hBM, hB⟩ := TransitiveModel.collection_of_definable hPDef (dom_mem hxM) hex
    let B' := ZFSet.sep (IsMapNameApprox i) B
    have hB'M : B' ∈ M := TransitiveModel.sep_mem_of_definable hApproxDef hBM
    let F₀ := ZFSet.sUnion B'
    have hF₀M : F₀ ∈ M := TransitiveModel.sUnion_mem hB'M
    have hF₀fn : IsFunction F₀ := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
      · obtain ⟨F, hFB', hpF⟩ := ZFSet.mem_sUnion.mp hp
        exact (ZFSet.mem_sep.mp hFB').2.1.1 p hpF
      · obtain ⟨F₁, hF₁, hp₁⟩ := ZFSet.mem_sUnion.mp h₁
        obtain ⟨F₂, hF₂, hp₂⟩ := ZFSet.mem_sUnion.mp h₂
        have ha₁ := (ZFSet.mem_sep.mp hF₁).2
        have ha₂ := (ZFSet.mem_sep.mp hF₂).2
        rw [← apply_eq_of_mem ha₁.1 hp₁, ← apply_eq_of_mem ha₂.1 hp₂,
          hAgree F₁ ha₁ a (mem_dom.mpr ⟨b₁, hp₁⟩), hAgree F₂ ha₂ a (mem_dom.mpr ⟨b₂, hp₂⟩)]
    have hdomF₀ : ∀ z, z ∈ dom F₀ ↔ ∃ F ∈ B', z ∈ dom F := by
      intro z; simp only [mem_dom, F₀, ZFSet.mem_sUnion]
      exact ⟨fun ⟨w, F, hF, h⟩ => ⟨F, hF, w, h⟩, fun ⟨F, hF, w, h⟩ => ⟨w, F, hF, h⟩⟩
    have hF₀app : IsMapNameApprox i F₀ := by
      refine ⟨hF₀fn, fun y hy σ hσ => ?_, fun y hy z => ?_⟩
      · obtain ⟨F, hF, hyF⟩ := (hdomF₀ y).mp hy
        exact (hdomF₀ σ).mpr ⟨F, hF, (ZFSet.mem_sep.mp hF).2.2.1 y hyF hσ⟩
      · obtain ⟨F, hF, hyF⟩ := (hdomF₀ y).mp hy
        have haF := (ZFSet.mem_sep.mp hF).2
        have hsub : F ⊆ F₀ := fun p hp => ZFSet.mem_sUnion.mpr ⟨F, hF, hp⟩
        rw [apply_eq_of_mem hF₀fn (hsub (pair_apply_mem haF.1 hyF)), haF.2.2 y hyF]
        refine exists_congr fun σ => and_congr_right fun hσ =>
          exists_congr fun q => and_congr_right fun _ => and_congr_right fun _ => ?_
        rw [apply_eq_of_mem hF₀fn (hsub (pair_apply_mem haF.1 (haF.2.1 y hyF hσ)))]
    by_cases hxdom : x ∈ dom F₀
    · exact ⟨F₀, hF₀M, hF₀app, hxdom⟩
    · have hdxsub : dom x ⊆ dom F₀ := fun σ hσ => by
        obtain ⟨F, hFB, hFa, hσF⟩ := hB σ hσ
        exact (hdomF₀ σ).mpr ⟨F, ZFSet.mem_sep.mpr ⟨hFB, hFa⟩, hσF⟩
      let valx := ZFSet.sep (fun pr => ∃ σ ∈ dom x, ∃ q ∈ Q.P, ZFSet.pair σ q ∈ x ∧
          ∃ y ∈ ran F₀, ZFSet.pair σ y ∈ F₀ ∧ ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧
            pr = ZFSet.pair y r) (ZFSet.prod (ran F₀) P.P)
      have hvalxM : valx ∈ M := by
        have hP : Definable1 M (fun pr => ∃ σ ∈ dom x, ∃ q ∈ Q.P, ZFSet.pair σ q ∈ x ∧
            ∃ y ∈ ran F₀, ZFSet.pair σ y ∈ F₀ ∧ ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧
              pr = ZFSet.pair y r) :=
          (Delta0Pred.bex_const hTrans (dom_mem hxM) (Delta0Pred.bex_const hTrans Q.P_mem
            ((Delta0Pred.pair_mem_const hTrans hNe hxM 1 0).and
              (Delta0Pred.bex_const hTrans (ran_mem hF₀M)
                ((Delta0Pred.pair_mem_const hTrans hNe hF₀M 2 0).and
                  (Delta0Pred.bex_const hTrans P.P_mem
                    ((Delta0Pred.pair_mem_const hTrans hNe i.fn_mem 2 0).and
                      (Delta0Pred.isPair hTrans hNe 1 0 4)))))))).toDefinable
        exact TransitiveModel.sep_mem_of_definable hP
          (TransitiveModel.prod_mem (ran_mem hF₀M) P.P_mem)
      let F₁ := insert (ZFSet.pair x valx) F₀
      have hF₁M : F₁ ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem hxM hvalxM) hF₀M
      have hF₁fn : IsFunction F₁ := by
        refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hp with rfl | h0
          · exact ⟨x, valx, rfl⟩
          · exact hF₀fn.1 p h0
        · rcases ZFSet.mem_insert_iff.mp h₁ with h1 | h1 <;>
            rcases ZFSet.mem_insert_iff.mp h₂ with h2 | h2
          · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1; exact (hxdom (mem_dom.mpr ⟨b₂, h2⟩)).elim
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2; exact (hxdom (mem_dom.mpr ⟨b₁, h1⟩)).elim
          · exact hF₀fn.2 a b₁ b₂ h1 h2
      have hdomF₁ : dom F₁ = insert x (dom F₀) := by
        ext z; simp only [mem_dom, F₁, ZFSet.mem_insert_iff, ZFSet.pair_inj]
        exact ⟨fun ⟨w, h⟩ => h.elim (fun ⟨h1, _⟩ => Or.inl h1) (fun hw => Or.inr ⟨w, hw⟩),
          fun h => h.elim (fun h1 => ⟨valx, Or.inl ⟨h1, rfl⟩⟩) (fun ⟨w, hw⟩ => ⟨w, Or.inr hw⟩)⟩
      have happOld : ∀ y ∈ dom F₀, apply F₁ y = apply F₀ y := fun y hy =>
        apply_eq_of_mem hF₁fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hF₀fn hy))
      refine ⟨F₁, hF₁M, ⟨hF₁fn, fun y hy σ hσ => ?_, fun y hy z => ?_⟩,
        hdomF₁ ▸ ZFSet.mem_insert _ _⟩
      · rw [hdomF₁] at hy ⊢
        rcases ZFSet.mem_insert_iff.mp hy with rfl | hy₀
        · exact ZFSet.mem_insert_of_mem _ (hdxsub hσ)
        · exact ZFSet.mem_insert_of_mem _ (hF₀app.2.1 y hy₀ hσ)
      · rw [hdomF₁] at hy
        rcases ZFSet.mem_insert_iff.mp hy with rfl | hy₀
        · rw [apply_eq_of_mem hF₁fn (ZFSet.mem_insert _ _)]
          simp only [valx, ZFSet.mem_sep]
          have hfnI := isFunction_of_isFunc i.isFunc
          have hdomI := dom_eq_of_isFunc i.isFunc
          constructor
          · rintro ⟨_, σ, hσdom, q, hqQ, hσq, y, _, hσy, r, _, hqr, rfl⟩
            refine ⟨σ, hσdom, q, hqQ, hσq, ?_⟩
            rw [happOld σ (hdxsub hσdom), apply_eq_of_mem hF₀fn hσy, apply_eq_of_mem hfnI hqr]
          · rintro ⟨σ, hσdom, q, hqQ, hσq, rfl⟩
            have hσF : σ ∈ dom F₀ := hdxsub hσdom
            rw [happOld σ hσF]
            have hp0 := pair_apply_mem hF₀fn hσF
            have hpI := pair_apply_mem hfnI (hdomI ▸ hqQ)
            exact ⟨ZFSet.pair_mem_prod.mpr ⟨mem_ran.mpr ⟨σ, hp0⟩, i.apply_mem_P hqQ⟩,
              σ, hσdom, q, hqQ, hσq, apply F₀ σ, mem_ran.mpr ⟨σ, hp0⟩, hp0,
              apply i.fn q, i.apply_mem_P hqQ, hpI, rfl⟩
        · rw [happOld y hy₀, hF₀app.2.2 y hy₀]
          refine exists_congr fun σ => and_congr_right fun hσ =>
            exists_congr fun q => and_congr_right fun _ => and_congr_right fun _ => ?_
          rw [happOld σ (hF₀app.2.1 y hy₀ hσ)]

/-- `i.mapName τ` belongs to `M` whenever `τ ∈ M`. -/
theorem mapName_mem (i : CompleteEmbedding Q P) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    i.mapName τ ∈ M := by
  obtain ⟨F, hFM, hdom, _, hAgree⟩ := i.exists_mapNameGraph hτM
  rw [← hAgree τ hdom]
  exact apply_mem hFM hτM

/-- For a complete embedding `i : Q → P` and `M`-generic `G` on `P`, `M[i⁻¹(G)] ⊆ M[G]`. -/
theorem genericExtension_subset (i : CompleteEmbedding Q P) (G : Set ZFSet.{u}) :
    genericExtension M Q.P (i.preimage G) ⊆ genericExtension M P.P G := by
  rintro x ⟨τ, hτM, hτName, rfl⟩
  exact ⟨i.mapName τ, i.mapName_mem hτM, i.isName_mapName hτName, i.val_mapName hτName⟩

end CompleteEmbedding

end TopologyByExample.Forcing
