/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ExtensionZFC
public import TopologyByExample.Forcing.Internal.Cardinals

/-!
# Complete Embeddings, Product Forcing, and Poset Automorphisms

This file provides the structural Tier 0/1 forcing seam inside any `[TransitiveModel M]`:

* **`CompleteEmbedding Q P`**: an order- and incompatibility-preserving map `i ∈ M` from `Q` to
  `P` with the reduction property. Proves:
  - `CompleteEmbedding.preimage_isGeneric`: pulling back an `M`-generic filter on `P` along `i`
    yields an `M`-generic filter on `Q`.
  - `CompleteEmbedding.mapName`: pushing `Q`-names forward to `P`-names gives `M[i⁻¹(G)] ⊆ M[G]`
    (`CompleteEmbedding.genericExtension_subset`).
* **`prodPoset P Q`**: the product forcing poset `(P × Q, ≤_P × ≤_Q, (1_P, 1_Q))` in `M`, with
  canonical complete embeddings `prodInl` and `prodInr` and generic filter splitting
  (`prod_generic_split`).
* **`PosetAutomorphism poset`**: an order-automorphism `π ∈ M` of `poset`, its induced name
  automorphism `autName π`, and the **Symmetry Lemma** (`forces_autName_iff`):
  `Forces poset φ p ρ ↔ Forces poset φ (apply π p) (autName π ∘ ρ)`, together with the
  weak-homogeneity corollary (`homogeneity_decides_check`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Complete Embeddings -/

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

/-- `i.mapName τ` belongs to `M` whenever `τ ∈ M`. -/
theorem mapName_mem (i : CompleteEmbedding Q P) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    i.mapName τ ∈ M := by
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
    rw [← hAgree F hF τ hdom]
    exact apply_mem hFM hτM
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

/-- For a complete embedding `i : Q → P` and `M`-generic `G` on `P`, `M[i⁻¹(G)] ⊆ M[G]`. -/
theorem genericExtension_subset (i : CompleteEmbedding Q P) (G : Set ZFSet.{u}) :
    genericExtension M Q.P (i.preimage G) ⊆ genericExtension M P.P G := by
  rintro x ⟨τ, hτM, hτName, rfl⟩
  exact ⟨i.mapName τ, i.mapName_mem hτM, i.isName_mapName hτName, i.val_mapName hτName⟩

end CompleteEmbedding

/-! ### Product Forcing -/

/-- The product forcing poset `P × Q` inside `M`, with coordinatewise order and top `(1_P, 1_Q)`. -/
def prodPoset (P Q : ForcingPoset M) : ForcingPoset M where
  P := ZFSet.prod P.P Q.P
  le := ZFSet.sep (fun pr => ∃ p₁ ∈ P.P, ∃ q₁ ∈ Q.P, ∃ p₂ ∈ P.P, ∃ q₂ ∈ Q.P,
      pr = ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∧ P.Le p₁ p₂ ∧ Q.Le q₁ q₂)
    (ZFSet.prod (ZFSet.prod P.P Q.P) (ZFSet.prod P.P Q.P))
  one := ZFSet.pair P.one Q.one
  P_mem := TransitiveModel.prod_mem P.P_mem Q.P_mem
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hP : Definable1 M (fun pr => ∃ p₁ ∈ P.P, ∃ q₁ ∈ Q.P, ∃ p₂ ∈ P.P, ∃ q₂ ∈ Q.P,
        (∃ u ∈ M, u = ZFSet.pair p₁ q₁ ∧ ∃ v ∈ M, v = ZFSet.pair p₂ q₂ ∧ pr = ZFSet.pair u v) ∧
        P.Le p₁ p₂ ∧ Q.Le q₁ q₂) :=
      DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.P_mem
        (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.P_mem
          ((DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 4 3 0).toDefinable.and
            (DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 3 2 0).toDefinable.and
              (Delta0Pred.isPair hTrans hNe 1 0 6).toDefinable)))).and
            ((P.delta0_le 3 1).toDefinable.and (Q.delta0_le 2 0).toDefinable)))))
    have hP' : Definable1 M (fun pr => ∃ p₁ ∈ P.P, ∃ q₁ ∈ Q.P, ∃ p₂ ∈ P.P, ∃ q₂ ∈ Q.P,
        pr = ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∧ P.Le p₁ p₂ ∧ Q.Le q₁ q₂) := by
      refine hP.of_iff fun ρ _ => exists_congr fun p₁ => and_congr_right fun hp₁ =>
        exists_congr fun q₁ => and_congr_right fun hq₁ =>
        exists_congr fun p₂ => and_congr_right fun hp₂ =>
        exists_congr fun q₂ => and_congr_right fun hq₂ => and_congr_left fun _ => ?_
      exact ⟨fun ⟨u, _, hu, v, _, hv, hpr⟩ => hu ▸ hv ▸ hpr, fun hpr =>
        ⟨_, TransitiveModel.pair_mem (hTrans P.P_mem hp₁) (hTrans Q.P_mem hq₁), rfl,
         _, TransitiveModel.pair_mem (hTrans P.P_mem hp₂) (hTrans Q.P_mem hq₂), rfl, hpr⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem P.P_mem Q.P_mem)
        (TransitiveModel.prod_mem P.P_mem Q.P_mem))
  one_mem := TransitiveModel.pair_mem P.one_mem Q.one_mem
  one_mem_P := ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, Q.one_mem_P⟩
  le_subset := ZFSet.sep_subset
  le_refl := fun x hx => by
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩,
      p, hp, q, hq, p, hp, q, hq, rfl, P.le_refl p hp, Q.le_refl q hq⟩
  le_trans := fun x y z hxy hyz => by
    obtain ⟨_, p₁, hp₁, q₁, hq₁, p₂, hp₂, q₂, hq₂, hp1, hP1, hQ1⟩ := ZFSet.mem_sep.mp hxy
    obtain ⟨_, p₂', _, q₂', _, p₃, hp₃, q₃, hq₃, hp2, hP2, hQ2⟩ := ZFSet.mem_sep.mp hyz
    obtain ⟨rfl, hy1⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨hy2, rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hy1.symm.trans hy2)
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hp₁, hq₁⟩, ZFSet.pair_mem_prod.mpr ⟨hp₃, hq₃⟩⟩,
      p₁, hp₁, q₁, hq₁, p₃, hp₃, q₃, hq₃, rfl, hP1.trans hP2, hQ1.trans hQ2⟩
  le_one := fun x hx => by
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hx, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, Q.one_mem_P⟩⟩,
      p, hp, q, hq, P.one, P.one_mem_P, Q.one, Q.one_mem_P, rfl, P.le_one p hp, Q.le_one q hq⟩

theorem prodPoset_le_iff {P Q : ForcingPoset M} {p₁ q₁ p₂ q₂ : ZFSet.{u}} :
    (prodPoset P Q).Le (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ↔ P.Le p₁ p₂ ∧ Q.Le q₁ q₂ := by
  change ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∈ (prodPoset P Q).le ↔ _
  simp only [prodPoset, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, a₁, _, b₁, _, a₂, _, b₂, _, hp, hP, hQ⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hP, hQ⟩
  · rintro ⟨hP, hQ⟩
    exact ⟨⟨⟨hP.mem_left, hQ.mem_left⟩, hP.mem_right, hQ.mem_right⟩,
      p₁, hP.mem_left, q₁, hQ.mem_left, p₂, hP.mem_right, q₂, hQ.mem_right, rfl, hP, hQ⟩

/-- Left canonical complete embedding `p ↦ (p, 1_Q)` from `P` into `P × Q`. -/
def prodInl (P Q : ForcingPoset M) : CompleteEmbedding P (prodPoset P Q) where
  fn := ZFSet.sep (fun pr => ∃ p ∈ P.P, pr = ZFSet.pair p (ZFSet.pair p Q.one))
    (ZFSet.prod P.P (prodPoset P Q).P)
  fn_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hP : Definable1 M (fun pr => ∃ p ∈ P.P, ∃ u ∈ M, u = ZFSet.pair p Q.one ∧
        pr = ZFSet.pair p u) :=
      (DefinablePred.bex_const hTrans P.P_mem
        (DefinablePred.ex (((Delta0Pred.isPair hTrans hNe 2 0 1).spec Q.one_mem).toDefinable.and
          (Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun pr => ∃ p ∈ P.P, pr = ZFSet.pair p (ZFSet.pair p Q.one)) := by
      refine hP.of_iff fun ρ _ => exists_congr fun p => and_congr_right fun hp => ?_
      exact ⟨fun ⟨u, _, hu, hpr⟩ => hu ▸ hpr, fun hpr =>
        ⟨_, TransitiveModel.pair_mem (hTrans P.P_mem hp) Q.one_mem, rfl, hpr⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem P.P_mem (prodPoset P Q).P_mem)
  isFunc := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    refine ⟨ZFSet.pair p Q.one, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩⟩, p, hp, rfl⟩, fun y hy => ?_⟩
    obtain ⟨_, p', _, hpair⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    rfl
  map_one := by
    have hfn : IsFunction (ZFSet.sep (fun pr => ∃ p ∈ P.P, pr = ZFSet.pair p (ZFSet.pair p Q.one))
        (ZFSet.prod P.P (prodPoset P Q).P)) := by
      refine ⟨fun x hx => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
      · obtain ⟨_, p, _, rfl⟩ := ZFSet.mem_sep.mp hx; exact ⟨p, ZFSet.pair p Q.one, rfl⟩
      · obtain ⟨_, p₁, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
        obtain ⟨_, p₂, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl
    exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨P.one_mem_P, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, Q.one_mem_P⟩⟩, P.one, P.one_mem_P, rfl⟩)
  mono := fun p₁ hp₁ p₂ hp₂ hle => by
    have happ : ∀ p ∈ P.P, apply (ZFSet.sep (fun pr => ∃ p ∈ P.P,
        pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) p =
        ZFSet.pair p Q.one := fun p hp => by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ p ∈ P.P,
          pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair a Q.one, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩⟩, p, hp, rfl⟩)
    rw [happ p₁ hp₁, happ p₂ hp₂, prodPoset_le_iff]
    exact ⟨hle, Q.le_refl Q.one Q.one_mem_P⟩
  incompat := fun p₁ hp₁ p₂ hp₂ hinc ⟨r, hr, hr1, hr2⟩ => by
    have happ : ∀ p ∈ P.P, apply (ZFSet.sep (fun pr => ∃ p ∈ P.P,
        pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) p =
        ZFSet.pair p Q.one := fun p hp => by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ p ∈ P.P,
          pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair a Q.one, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩⟩, p, hp, rfl⟩)
    obtain ⟨rp, hrp, rq, _, rfl⟩ := ZFSet.mem_prod.mp hr
    rw [happ p₁ hp₁, prodPoset_le_iff] at hr1
    rw [happ p₂ hp₂, prodPoset_le_iff] at hr2
    exact hinc ⟨rp, hrp, hr1.1, hr2.1⟩
  reduction := fun x hx => by
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨p, hp, fun p' hp' hp'p => ?_⟩
    have happ : apply (ZFSet.sep (fun pr => ∃ p ∈ P.P,
        pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) p' =
        ZFSet.pair p' Q.one := by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ p ∈ P.P,
          pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair a Q.one, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hp', ZFSet.pair_mem_prod.mpr ⟨hp', Q.one_mem_P⟩⟩, p', hp', rfl⟩)
    rw [happ]
    exact ⟨ZFSet.pair p' q, ZFSet.pair_mem_prod.mpr ⟨hp', hq⟩,
      prodPoset_le_iff.mpr ⟨P.le_refl p' hp', Q.le_one q hq⟩,
      prodPoset_le_iff.mpr ⟨hp'p, Q.le_refl q hq⟩⟩

/-- Right canonical complete embedding `q ↦ (1_P, q)` from `Q` into `P × Q`. -/
def prodInr (P Q : ForcingPoset M) : CompleteEmbedding Q (prodPoset P Q) where
  fn := ZFSet.sep (fun pr => ∃ q ∈ Q.P, pr = ZFSet.pair q (ZFSet.pair P.one q))
    (ZFSet.prod Q.P (prodPoset P Q).P)
  fn_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hP : Definable1 M (fun pr => ∃ q ∈ Q.P, ∃ u ∈ M, u = ZFSet.pair P.one q ∧
        pr = ZFSet.pair q u) :=
      (DefinablePred.bex_const hTrans Q.P_mem
        (DefinablePred.ex (((Delta0Pred.isPair hTrans hNe 0 2 1).spec P.one_mem).toDefinable.and
          (Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun pr => ∃ q ∈ Q.P, pr = ZFSet.pair q (ZFSet.pair P.one q)) := by
      refine hP.of_iff fun ρ _ => exists_congr fun q => and_congr_right fun hq => ?_
      exact ⟨fun ⟨u, _, hu, hpr⟩ => hu ▸ hpr, fun hpr =>
        ⟨_, TransitiveModel.pair_mem P.one_mem (hTrans Q.P_mem hq), rfl, hpr⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem Q.P_mem (prodPoset P Q).P_mem)
  isFunc := by
    refine ⟨ZFSet.sep_subset, fun q hq => ?_⟩
    refine ⟨ZFSet.pair P.one q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hq, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq⟩⟩, q, hq, rfl⟩, fun y hy => ?_⟩
    obtain ⟨_, q', _, hpair⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair; rfl
  map_one := by
    have hfn : IsFunction (ZFSet.sep (fun pr => ∃ q ∈ Q.P, pr = ZFSet.pair q (ZFSet.pair P.one q))
        (ZFSet.prod Q.P (prodPoset P Q).P)) :=
      ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair P.one a, h⟩,
       fun _ _ _ h₁ h₂ => by
         obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
         obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
         obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
         obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
    exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨Q.one_mem_P, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, Q.one_mem_P⟩⟩, Q.one, Q.one_mem_P, rfl⟩)
  mono := fun q₁ hq₁ q₂ hq₂ hle => by
    have happ : ∀ q ∈ Q.P, apply (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
        pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) q =
        ZFSet.pair P.one q := fun q hq => by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
          pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair P.one a, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hq, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq⟩⟩, q, hq, rfl⟩)
    rw [happ q₁ hq₁, happ q₂ hq₂, prodPoset_le_iff]
    exact ⟨P.le_refl P.one P.one_mem_P, hle⟩
  incompat := fun q₁ hq₁ q₂ hq₂ hinc ⟨r, hr, hr1, hr2⟩ => by
    have happ : ∀ q ∈ Q.P, apply (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
        pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) q =
        ZFSet.pair P.one q := fun q hq => by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
          pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair P.one a, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hq, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq⟩⟩, q, hq, rfl⟩)
    obtain ⟨rp, _, rq, hrq, rfl⟩ := ZFSet.mem_prod.mp hr
    rw [happ q₁ hq₁, prodPoset_le_iff] at hr1
    rw [happ q₂ hq₂, prodPoset_le_iff] at hr2
    exact hinc ⟨rq, hrq, hr1.2, hr2.2⟩
  reduction := fun x hx => by
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨q, hq, fun q' hq' hq'q => ?_⟩
    have happ : apply (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
        pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) q' =
        ZFSet.pair P.one q' := by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
          pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair P.one a, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hq', ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq'⟩⟩, q', hq', rfl⟩)
    rw [happ]
    exact ⟨ZFSet.pair p q', ZFSet.pair_mem_prod.mpr ⟨hp, hq'⟩,
      prodPoset_le_iff.mpr ⟨P.le_one p hp, Q.le_refl q' hq'⟩,
      prodPoset_le_iff.mpr ⟨P.le_refl p hp, hq'q⟩⟩

/-- Every `M`-generic filter `G` on `P × Q` splits into `M`-generic filters `G₁` on `P` and `G₂`
on `Q` with `(p, q) ∈ G ↔ p ∈ G₁ ∧ q ∈ G₂`. -/
theorem prod_generic_split {P Q : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric (prodPoset P Q) G) :
    IsGeneric P ((prodInl P Q).preimage G) ∧ IsGeneric Q ((prodInr P Q).preimage G) ∧
      ∀ p q, ZFSet.pair p q ∈ G ↔
        p ∈ (prodInl P Q).preimage G ∧ q ∈ (prodInr P Q).preimage G := by
  have h1 := (prodInl P Q).preimage_isGeneric hG
  have h2 := (prodInr P Q).preimage_isGeneric hG
  have happL : ∀ p ∈ P.P, apply (prodInl P Q).fn p = ZFSet.pair p Q.one := fun p hp => by
    refine apply_eq_of_mem (isFunction_of_isFunc (prodInl P Q).isFunc) ?_
    dsimp only [prodInl]
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩⟩, p, hp, rfl⟩
  have happR : ∀ q ∈ Q.P, apply (prodInr P Q).fn q = ZFSet.pair P.one q := fun q hq => by
    refine apply_eq_of_mem (isFunction_of_isFunc (prodInr P Q).isFunc) ?_
    dsimp only [prodInr]
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hq, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq⟩⟩, q, hq, rfl⟩
  refine ⟨h1, h2, fun p q => ?_⟩
  constructor
  · intro hpq
    obtain ⟨hp, hq⟩ := ZFSet.pair_mem_prod.mp (hG.subset hpq)
    refine ⟨⟨hp, ?_⟩, ⟨hq, ?_⟩⟩
    · rw [happL p hp]
      exact hG.upward hpq (ZFSet.pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩)
        (prodPoset_le_iff.mpr ⟨P.le_refl p hp, Q.le_one q hq⟩)
    · rw [happR q hq]
      exact hG.upward hpq (ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq⟩)
        (prodPoset_le_iff.mpr ⟨P.le_one p hp, Q.le_refl q hq⟩)
  · rintro ⟨⟨hp, hpG⟩, ⟨hq, hqG⟩⟩
    rw [happL p hp] at hpG
    rw [happR q hq] at hqG
    obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed hpG hqG
    obtain ⟨rp, hrp, rq, hrq, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hrG)
    rw [prodPoset_le_iff] at hr1 hr2
    exact hG.upward hrG (ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩)
      (prodPoset_le_iff.mpr ⟨hr1.1, hr2.2⟩)

/-! ### Poset Automorphisms and the Symmetry Lemma -/

/-- An order-automorphism of a forcing poset `poset` inside `M`. -/
structure PosetAutomorphism (poset : ForcingPoset M) : Type (u + 1) where
  /-- The underlying bijection `π : P → P`. -/
  fn : ZFSet.{u}
  /-- `π ∈ M`. -/
  fn_mem : fn ∈ M
  /-- `π` is a bijection on `poset.P`. -/
  isBij : IsBijection poset.P poset.P fn
  /-- `π(1) = 1`. -/
  map_one : apply fn poset.one = poset.one
  /-- Order isomorphism: `p ≤ q ↔ π(p) ≤ π(q)`. -/
  le_iff : ∀ p ∈ poset.P, ∀ q ∈ poset.P,
    poset.Le p q ↔ poset.Le (apply fn p) (apply fn q)

namespace PosetAutomorphism

variable {poset : ForcingPoset M}

theorem apply_mem_P (π : PosetAutomorphism poset) {p : ZFSet.{u}} (hp : p ∈ poset.P) :
    apply π.fn p ∈ poset.P :=
  apply_mem_codomain π.isBij.1.1 hp

/-- Every poset automorphism is a complete embedding `poset → poset`. -/
def toCompleteEmbedding (π : PosetAutomorphism poset) : CompleteEmbedding poset poset where
  fn := π.fn
  fn_mem := π.fn_mem
  isFunc := π.isBij.1.1
  map_one := π.map_one
  mono := fun p hp q hq h => (π.le_iff p hp q hq).mp h
  incompat := fun p hp q hq hinc ⟨r, hr, hr1, hr2⟩ => by
    obtain ⟨r₀, hr₀P, hr₀r⟩ := π.isBij.2.2 r hr
    have hr₀eq : apply π.fn r₀ = r := apply_eq_of_mem (isFunction_of_isFunc π.isBij.1.1) hr₀r
    exact hinc ⟨r₀, hr₀P, (π.le_iff r₀ hr₀P p hp).mpr (hr₀eq.symm ▸ hr1),
      (π.le_iff r₀ hr₀P q hq).mpr (hr₀eq.symm ▸ hr2)⟩
  reduction := fun p hp => by
    obtain ⟨q, hqP, hqp⟩ := π.isBij.2.2 p hp
    have hqeq : apply π.fn q = p := apply_eq_of_mem (isFunction_of_isFunc π.isBij.1.1) hqp
    exact ⟨q, hqP, fun q' hq' hq'q =>
      ⟨apply π.fn q', π.apply_mem_P hq', poset.le_refl _ (π.apply_mem_P hq'),
        hqeq ▸ (π.le_iff q' hq' q hqP).mp hq'q⟩⟩

/-- Inverse automorphism `π⁻¹`. -/
def symm (π : PosetAutomorphism poset) : PosetAutomorphism poset where
  fn := invFunc poset.P poset.P π.fn
  fn_mem := invFunc_mem poset.P_mem poset.P_mem π.fn_mem
  isBij := by
    have hfunc : ZFSet.IsFunc poset.P poset.P (invFunc poset.P poset.P π.fn) := by
      refine ⟨ZFSet.sep_subset, fun y hy => ?_⟩
      obtain ⟨x, hx, hxy⟩ := π.isBij.2.2 y hy
      refine ⟨x, pair_mem_invFunc.mpr ⟨hx, hy, hxy⟩, fun x' hx' => ?_⟩
      obtain ⟨hx', _, hx'y⟩ := pair_mem_invFunc.mp hx'
      exact π.isBij.1.2 x' hx' x hx y hy hx'y hxy
    refine ⟨⟨hfunc, fun y₁ _ y₂ _ x _ h₁ h₂ =>
        (isFunction_of_isFunc π.isBij.1.1).2 x y₁ y₂
          (pair_mem_invFunc.mp h₁).2.2 (pair_mem_invFunc.mp h₂).2.2⟩,
      hfunc, fun x hx => ?_⟩
    obtain ⟨y, hxy, _⟩ := π.isBij.1.1.2 x hx
    have hyP := (ZFSet.pair_mem_prod.mp (π.isBij.1.1.1 hxy)).2
    exact ⟨y, hyP, pair_mem_invFunc.mpr ⟨hx, hyP, hxy⟩⟩
  map_one := by
    have h1 : ZFSet.pair poset.one poset.one ∈ π.fn := by
      have hp := pair_apply_mem (isFunction_of_isFunc π.isBij.1.1)
        ((dom_eq_of_isFunc π.isBij.1.1).symm ▸ poset.one_mem_P)
      rwa [π.map_one] at hp
    have hfn : IsFunction (invFunc poset.P poset.P π.fn) := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
      · obtain ⟨y, _, x, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp); exact ⟨y, x, rfl⟩
      · obtain ⟨hb₁, ha, h1⟩ := pair_mem_invFunc.mp h₁
        obtain ⟨hb₂, _, h2⟩ := pair_mem_invFunc.mp h₂
        exact π.isBij.1.2 b₁ hb₁ b₂ hb₂ a ha h1 h2
    exact apply_eq_of_mem hfn (pair_mem_invFunc.mpr ⟨poset.one_mem_P, poset.one_mem_P, h1⟩)
  le_iff := fun p hp q hq => by
    obtain ⟨p₀, hp₀, hp₀p⟩ := π.isBij.2.2 p hp
    obtain ⟨q₀, hq₀, hq₀q⟩ := π.isBij.2.2 q hq
    have hfn : IsFunction (invFunc poset.P poset.P π.fn) := by
      refine ⟨fun z hz => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
      · obtain ⟨y, _, x, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz); exact ⟨y, x, rfl⟩
      · obtain ⟨hb₁, ha, h1⟩ := pair_mem_invFunc.mp h₁
        obtain ⟨hb₂, _, h2⟩ := pair_mem_invFunc.mp h₂
        exact π.isBij.1.2 b₁ hb₁ b₂ hb₂ a ha h1 h2
    have h1 : apply (invFunc poset.P poset.P π.fn) p = p₀ :=
      apply_eq_of_mem hfn (pair_mem_invFunc.mpr ⟨hp₀, hp, hp₀p⟩)
    have h2 : apply (invFunc poset.P poset.P π.fn) q = q₀ :=
      apply_eq_of_mem hfn (pair_mem_invFunc.mpr ⟨hq₀, hq, hq₀q⟩)
    have h1' : apply π.fn p₀ = p := apply_eq_of_mem (isFunction_of_isFunc π.isBij.1.1) hp₀p
    have h2' : apply π.fn q₀ = q := apply_eq_of_mem (isFunction_of_isFunc π.isBij.1.1) hq₀q
    rw [h1, h2]
    exact (h1' ▸ h2' ▸ π.le_iff p₀ hp₀ q₀ hq₀).symm

theorem apply_symm_apply (π : PosetAutomorphism poset) {p : ZFSet.{u}} (hp : p ∈ poset.P) :
    apply π.symm.fn (apply π.fn p) = p := by
  have hpair : ZFSet.pair p (apply π.fn p) ∈ π.fn :=
    pair_apply_mem (isFunction_of_isFunc π.isBij.1.1) ((dom_eq_of_isFunc π.isBij.1.1).symm ▸ hp)
  exact apply_eq_of_mem (isFunction_of_isFunc π.symm.isBij.1.1)
    (pair_mem_invFunc.mpr ⟨hp, π.apply_mem_P hp, hpair⟩)

theorem apply_apply_symm (π : PosetAutomorphism poset) {p : ZFSet.{u}} (hp : p ∈ poset.P) :
    apply π.fn (apply π.symm.fn p) = p := by
  have hpair : ZFSet.pair p (apply π.symm.fn p) ∈ π.symm.fn :=
    pair_apply_mem (isFunction_of_isFunc π.symm.isBij.1.1)
      ((dom_eq_of_isFunc π.symm.isBij.1.1).symm ▸ hp)
  exact apply_eq_of_mem (isFunction_of_isFunc π.isBij.1.1) (pair_mem_invFunc.mp hpair).2.2

/-- The induced name automorphism `autName π τ := π.toCompleteEmbedding.mapName τ`. -/
def autName (π : PosetAutomorphism poset) (τ : ZFSet.{u}) : ZFSet.{u} :=
  π.toCompleteEmbedding.mapName τ

theorem autName_mem (π : PosetAutomorphism poset) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    π.autName τ ∈ M :=
  π.toCompleteEmbedding.mapName_mem hτM

theorem isName_autName (π : PosetAutomorphism poset) {τ : ZFSet.{u}} (hτ : IsName poset.P τ) :
    IsName poset.P (π.autName τ) :=
  π.toCompleteEmbedding.isName_mapName hτ

/-- Name automorphisms fix every check name `check poset.one x`. -/
theorem autName_check (π : PosetAutomorphism poset) (x : ZFSet.{u}) :
    π.autName (check poset.one x) = check poset.one x := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    ext z
    rw [autName, CompleteEmbedding.mem_mapName, mem_check]
    constructor
    · rintro ⟨σ, q, hσq, _, rfl⟩
      obtain ⟨y, hyx, hpair⟩ := mem_check.mp hσq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      exact ⟨y, hyx, by
        change ZFSet.pair (π.autName (check poset.one y)) (apply π.fn poset.one) = _
        rw [ih y hyx, π.map_one]⟩
    · rintro ⟨y, hyx, rfl⟩
      exact ⟨check poset.one y, poset.one, mem_check.mpr ⟨y, hyx, rfl⟩, poset.one_mem_P, by
        change _ = ZFSet.pair (π.autName (check poset.one y)) (apply π.fn poset.one)
        rw [ih y hyx, π.map_one]⟩

theorem autName_symm_autName (π : PosetAutomorphism poset) {τ : ZFSet.{u}}
    (hτ : IsName poset.P τ) : π.symm.autName (π.autName τ) = τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    ext z
    rw [autName, CompleteEmbedding.mem_mapName]
    constructor
    · rintro ⟨σ', p', hσ'p', _, rfl⟩
      obtain ⟨σ, p, hσp, hpP, hpair⟩ := π.toCompleteEmbedding.mem_mapName.mp hσ'p'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hσp⟩))
        (hτ.of_pair_mem hσp).1 rfl
      change ZFSet.pair (π.symm.autName (π.autName σ)) (apply π.symm.fn (apply π.fn p)) ∈ τ
      rwa [hih, π.apply_symm_apply hpP]
    · intro hz
      obtain ⟨σ, p, rfl, hpP, hσN⟩ := (isName_iff.mp hτ) z hz
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hz⟩)) hσN rfl
      refine ⟨π.autName σ, apply π.fn p,
        π.toCompleteEmbedding.mem_mapName.mpr ⟨σ, p, hz, hpP, rfl⟩, π.apply_mem_P hpP, ?_⟩
      change ZFSet.pair σ p =
        ZFSet.pair (π.symm.autName (π.autName σ)) (apply π.symm.fn (apply π.fn p))
      rw [hih, π.apply_symm_apply hpP]

theorem autName_autName_symm (π : PosetAutomorphism poset) {τ : ZFSet.{u}}
    (hτ : IsName poset.P τ) : π.autName (π.symm.autName τ) = τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    ext z
    rw [autName, CompleteEmbedding.mem_mapName]
    constructor
    · rintro ⟨σ', p', hσ'p', _, rfl⟩
      obtain ⟨σ, p, hσp, hpP, hpair⟩ := π.symm.toCompleteEmbedding.mem_mapName.mp hσ'p'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hσp⟩))
        (hτ.of_pair_mem hσp).1 rfl
      change ZFSet.pair (π.autName (π.symm.autName σ)) (apply π.fn (apply π.symm.fn p)) ∈ τ
      rwa [hih, π.apply_apply_symm hpP]
    · intro hz
      obtain ⟨σ, p, rfl, hpP, hσN⟩ := (isName_iff.mp hτ) z hz
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hz⟩)) hσN rfl
      refine ⟨π.symm.autName σ, apply π.symm.fn p,
        π.symm.toCompleteEmbedding.mem_mapName.mpr ⟨σ, p, hz, hpP, rfl⟩, π.symm.apply_mem_P hpP, ?_⟩
      change ZFSet.pair σ p =
        ZFSet.pair (π.autName (π.symm.autName σ)) (apply π.fn (apply π.symm.fn p))
      rw [hih, π.apply_apply_symm hpP]

private theorem forcesEq_autName_mp (π : PosetAutomorphism poset) {p σ τ : ZFSet.{u}}
    (hσ : IsName poset.P σ) (hτ : IsName poset.P τ)
    (hF : ForcesEq poset p σ τ) :
    ForcesEq poset (apply π.fn p) (π.autName σ) (π.autName τ) := by
  induction hr : σ.rank using WellFoundedLT.induction generalizing p σ τ with
  | ind α ih =>
    rw [forcesEq_iff] at hF ⊢
    obtain ⟨hpP, h1, h2⟩ := hF
    refine ⟨π.apply_mem_P hpP, fun π' s' hπ's' hs'P q' hq'P hq'p hq's => ?_,
      fun ρ' t' hρ't' ht'P q' hq'P hq'p hq't => ?_⟩
    · obtain ⟨σ₁, s, hσ₁s, hsP, hpair⟩ := π.toCompleteEmbedding.mem_mapName.mp hπ's'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      let q := apply π.symm.fn q'
      have hqP : q ∈ poset.P := π.symm.apply_mem_P hq'P
      have hqp : poset.Le q p :=
      (π.le_iff q hqP p hpP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'p)
      have hqs : poset.Le q s :=
        (π.le_iff q hqP s hsP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq's)
      obtain ⟨r, hrP, hrq, ρ₁, t, hρ₁t, htP, hrt, hFr⟩ := h1 σ₁ s hσ₁s hsP q hqP hqp hqs
      refine ⟨apply π.fn r, π.apply_mem_P hrP,
        (by rw [← π.apply_apply_symm hq'P]; exact (π.le_iff r hrP q hqP).mp hrq),
        π.autName ρ₁, apply π.fn t,
        π.toCompleteEmbedding.mem_mapName.mpr ⟨ρ₁, t, hρ₁t, htP, rfl⟩,
        π.apply_mem_P htP, (π.le_iff r hrP t htP).mp hrt,
        ih σ₁.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨s, hσ₁s⟩))
          (hσ.of_pair_mem hσ₁s).1 (hτ.of_pair_mem hρ₁t).1 hFr rfl⟩
    · obtain ⟨ρ₁, t, hρ₁t, htP, hpair⟩ := π.toCompleteEmbedding.mem_mapName.mp hρ't'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      let q := apply π.symm.fn q'
      have hqP : q ∈ poset.P := π.symm.apply_mem_P hq'P
      have hqp : poset.Le q p :=
      (π.le_iff q hqP p hpP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'p)
      have hqt : poset.Le q t :=
        (π.le_iff q hqP t htP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq't)
      obtain ⟨r, hrP, hrq, σ₁, s, hσ₁s, hsP, hrs, hFr⟩ := h2 ρ₁ t hρ₁t htP q hqP hqp hqt
      refine ⟨apply π.fn r, π.apply_mem_P hrP,
        (by rw [← π.apply_apply_symm hq'P]; exact (π.le_iff r hrP q hqP).mp hrq),
        π.autName σ₁, apply π.fn s,
        π.toCompleteEmbedding.mem_mapName.mpr ⟨σ₁, s, hσ₁s, hsP, rfl⟩,
        π.apply_mem_P hsP, (π.le_iff r hrP s hsP).mp hrs,
        ih σ₁.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨s, hσ₁s⟩))
          (hσ.of_pair_mem hσ₁s).1 (hτ.of_pair_mem hρ₁t).1 hFr rfl⟩

/-- Atomic equality forcing is preserved and reflected by poset automorphisms. -/
theorem forcesEq_autName_iff (π : PosetAutomorphism poset) {p σ τ : ZFSet.{u}}
    (hp : p ∈ poset.P) (hσ : IsName poset.P σ) (hτ : IsName poset.P τ) :
    ForcesEq poset p σ τ ↔ ForcesEq poset (apply π.fn p) (π.autName σ) (π.autName τ) := by
  refine ⟨π.forcesEq_autName_mp hσ hτ, fun h => ?_⟩
  have h' := π.symm.forcesEq_autName_mp (π.isName_autName hσ) (π.isName_autName hτ) h
  rwa [π.apply_symm_apply hp, π.autName_symm_autName hσ, π.autName_symm_autName hτ] at h'

/-- Atomic membership forcing is preserved and reflected by poset automorphisms. -/
theorem forcesMem_autName_iff (π : PosetAutomorphism poset) {p σ τ : ZFSet.{u}}
    (hp : p ∈ poset.P) (hσ : IsName poset.P σ) (hτ : IsName poset.P τ) :
    ForcesMem poset p σ τ ↔ ForcesMem poset (apply π.fn p) (π.autName σ) (π.autName τ) := by
  constructor
  · rintro ⟨hpP, h⟩
    refine ⟨π.apply_mem_P hpP, fun q' hq'P hq'p => ?_⟩
    let q := apply π.symm.fn q'
    have hqP : q ∈ poset.P := π.symm.apply_mem_P hq'P
    have hqp : poset.Le q p :=
      (π.le_iff q hqP p hpP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'p)
    obtain ⟨r, hrP, hrq, ρ, t, hρt, htP, hrt, hFr⟩ := h q hqP hqp
    exact ⟨apply π.fn r, π.apply_mem_P hrP,
      (by rw [← π.apply_apply_symm hq'P]; exact (π.le_iff r hrP q hqP).mp hrq),
      π.autName ρ, apply π.fn t,
      π.toCompleteEmbedding.mem_mapName.mpr ⟨ρ, t, hρt, htP, rfl⟩,
      π.apply_mem_P htP, (π.le_iff r hrP t htP).mp hrt,
      (π.forcesEq_autName_iff hrP hσ (hτ.of_pair_mem hρt).1).mp hFr⟩
  · rintro ⟨_, h⟩
    refine ⟨hp, fun q hqP hqp => ?_⟩
    obtain ⟨r', hr'P, hr'q, ρ', t', hρ't', ht'P, hr't, hFr'⟩ :=
      h (apply π.fn q) (π.apply_mem_P hqP) ((π.le_iff q hqP p hp).mp hqp)
    obtain ⟨ρ, t, hρt, htP, hpair⟩ := π.toCompleteEmbedding.mem_mapName.mp hρ't'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    let r := apply π.symm.fn r'
    have hrP : r ∈ poset.P := π.symm.apply_mem_P hr'P
    have hrq : poset.Le r q :=
      (π.le_iff r hrP q hqP).mpr (by rw [π.apply_apply_symm hr'P]; exact hr'q)
    have hrt : poset.Le r t :=
      (π.le_iff r hrP t htP).mpr (by rw [π.apply_apply_symm hr'P]; exact hr't)
    refine ⟨r, hrP, hrq, ρ, t, hρt, htP, hrt, ?_⟩
    rw [π.forcesEq_autName_iff hrP hσ (hτ.of_pair_mem hρt).1, π.apply_apply_symm hr'P]
    exact hFr'

/-- **Symmetry Lemma:** for any poset automorphism `π ∈ M`, any formula `φ`, any condition `p ∈ P`,
and any `P`-name assignment `ρ` in `M`,
`p ⊩* φ(ρ) ↔ π(p) ⊩* φ(π̃ ∘ ρ)`. -/
theorem forces_autName_iff (π : PosetAutomorphism poset) (φ : ZFFormula) {p : ZFSet.{u}}
    (hp : p ∈ poset.P) {ρ : ℕ → ZFSet.{u}}
    (hρM : ∀ i, ρ i ∈ M) (hρN : ∀ i, IsName poset.P (ρ i)) :
    Forces poset φ p ρ ↔ Forces poset φ (apply π.fn p) (π.autName ∘ ρ) := by
  induction φ generalizing p ρ with
  | mem i j => exact π.forcesMem_autName_iff hp (hρN i) (hρN j)
  | eq i j => exact π.forcesEq_autName_iff hp (hρN i) (hρN j)
  | not φ ih =>
    constructor
    · rintro ⟨hpP, h⟩
      refine ⟨π.apply_mem_P hpP, fun q' hq'P hq'p hq'F => ?_⟩
      let q := apply π.symm.fn q'
      have hqP : q ∈ poset.P := π.symm.apply_mem_P hq'P
      have hqp : poset.Le q p :=
      (π.le_iff q hqP p hpP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'p)
      have hqF : Forces poset φ q ρ :=
        (ih hqP hρM hρN).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'F)
      exact h q hqP hqp hqF
    · rintro ⟨_, h⟩
      refine ⟨hp, fun q hqP hqp hqF => ?_⟩
      exact h (apply π.fn q) (π.apply_mem_P hqP) ((π.le_iff q hqP p hp).mp hqp)
        ((ih hqP hρM hρN).mp hqF)
  | and φ ψ ih₁ ih₂ =>
    exact and_congr (ih₁ hp hρM hρN) (ih₂ hp hρM hρN)
  | ex φ ih =>
    constructor
    · rintro ⟨hpP, h⟩
      refine ⟨π.apply_mem_P hpP, fun q' hq'P hq'p => ?_⟩
      let q := apply π.symm.fn q'
      have hqP : q ∈ poset.P := π.symm.apply_mem_P hq'P
      have hqp : poset.Le q p :=
      (π.le_iff q hqP p hpP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'p)
      obtain ⟨r, hrP, hrq, τ, hτM, hτN, hFr⟩ := h q hqP hqp
      have hM' : ∀ i, envCons τ ρ i ∈ M := fun | 0 => hτM | i + 1 => hρM i
      have hN' : ∀ i, IsName poset.P (envCons τ ρ i) := fun | 0 => hτN | i + 1 => hρN i
      have hcomp : π.autName ∘ envCons τ ρ = envCons (π.autName τ) (π.autName ∘ ρ) := by
        funext i; cases i <;> rfl
      refine ⟨apply π.fn r, π.apply_mem_P hrP,
        (by rw [← π.apply_apply_symm hq'P]; exact (π.le_iff r hrP q hqP).mp hrq),
        π.autName τ, π.autName_mem hτM, π.isName_autName hτN, ?_⟩
      rw [← hcomp]
      exact (ih hrP hM' hN').mp hFr
    · rintro ⟨_, h⟩
      refine ⟨hp, fun q hqP hqp => ?_⟩
      obtain ⟨r', hr'P, hr'q, τ', hτ'M, hτ'N, hFr'⟩ :=
        h (apply π.fn q) (π.apply_mem_P hqP) ((π.le_iff q hqP p hp).mp hqp)
      let r := apply π.symm.fn r'
      have hrP : r ∈ poset.P := π.symm.apply_mem_P hr'P
      have hrq : poset.Le r q :=
      (π.le_iff r hrP q hqP).mpr (by rw [π.apply_apply_symm hr'P]; exact hr'q)
      let τ := π.symm.autName τ'
      have hτM : τ ∈ M := π.symm.autName_mem hτ'M
      have hτN : IsName poset.P τ := π.symm.isName_autName hτ'N
      have hM' : ∀ i, envCons τ ρ i ∈ M := fun | 0 => hτM | i + 1 => hρM i
      have hN' : ∀ i, IsName poset.P (envCons τ ρ i) := fun | 0 => hτN | i + 1 => hρN i
      have hcomp : π.autName ∘ envCons τ ρ = envCons τ' (π.autName ∘ ρ) := by
        funext i; cases i with
        | zero => exact π.autName_autName_symm hτ'N
        | succ i => rfl
      refine ⟨r, hrP, hrq, τ, hτM, hτN, ?_⟩
      rw [ih hrP hM' hN', π.apply_apply_symm hr'P, hcomp]
      exact hFr'

/-- A forcing poset is **(weakly) homogeneous** if for any two conditions `p, q ∈ P` there is an
automorphism `π ∈ M` with `π(p)` compatible with `q`. -/
def IsHomogeneous (poset : ForcingPoset M) : Prop :=
  ∀ p ∈ poset.P, ∀ q ∈ poset.P, ∃ π : PosetAutomorphism poset, poset.Compat (apply π.fn p) q

/-- **Weak Homogeneity Theorem:** in a homogeneous forcing poset, the top condition `1` decides
every formula whose parameters are all check names `check poset.one (ρ i)`. -/
theorem homogeneity_decides_check {poset : ForcingPoset M} (hhom : IsHomogeneous poset)
    (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}} (hρM : ∀ i, ρ i ∈ M) :
    Forces poset φ poset.one (check poset.one ∘ ρ) ∨
      Forces poset (.not φ) poset.one (check poset.one ∘ ρ) := by
  have hckM : ∀ i, (check poset.one ∘ ρ) i ∈ M := fun i => check_mem poset.one_mem (hρM i)
  have hckN : ∀ i, IsName poset.P ((check poset.one ∘ ρ) i) := fun i =>
    isName_check poset.one_mem_P (ρ i)
  by_cases hex : ∃ p ∈ poset.P, Forces poset φ p (check poset.one ∘ ρ)
  · left
    obtain ⟨p, hpP, hpF⟩ := hex
    refine Forces.of_dense poset.one_mem_P fun q hqP _ => ?_
    obtain ⟨π, r, hrP, hrπp, hrq⟩ := hhom p hpP q hqP
    have hcomp : π.autName ∘ (check poset.one ∘ ρ) = check poset.one ∘ ρ := by
      funext i; exact π.autName_check (ρ i)
    have hπF : Forces poset φ (apply π.fn p) (check poset.one ∘ ρ) :=
      hcomp ▸ (π.forces_autName_iff φ hpP hckM hckN).mp hpF
    exact ⟨r, hrP, hrq, hπF.mono hrπp⟩
  · right
    push Not at hex
    exact ⟨poset.one_mem_P, fun q hqP _ hqF => hex q hqP hqF⟩

end PosetAutomorphism

end TopologyByExample.Forcing
