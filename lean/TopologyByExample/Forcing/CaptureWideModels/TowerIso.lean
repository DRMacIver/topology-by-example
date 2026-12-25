/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanTower
public import TopologyByExample.Forcing.CaptureTheta.ReadTable
public import TopologyByExample.Forcing.CaptureWideModels.RoNormEquiv

/-!
# Transporting `ReadTableTower` across order-isomorphic forcing posets

Packages a single reusable transport lemma `readTableTower_of_iso` converting
any `T : ReadTableTower M X` (with `T.order n = roPoset (P n)` or any poset
order-isomorphic to `Q n`) into a `ReadTableTower M X` whose `order n` is
**literally** `roPoset (Q n)` and whose `forget n k` is **literally**
`roProjGraph (embQ n k)`.

This eliminates any poset-mismatch boilerplate when attaching:
- `BaseTowerLift.baseTowerLift` at `δ = 0` (`extraZeroLift ≃ (S₀.iters n).poset`),
- `FanStepFull.ReadTableTower.fan_step_of_ultra` at `L` steps,
- `TowerStepAdapters.readTableTower_case1_tree_step` at Case 1 `S` steps,
- `TowerStepAdapters.readTableTower_case2_borel_step` at Case 2 `C_l ↾ B` steps.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureTheta CaptureBorelStep

/-- An internal order isomorphism between two forcing posets over `M.carrier`,
giving mutual `CompleteEmbedding`s with exact pointwise inverses. -/
structure ForcingOrderIso {M : CTM.{u}} (P Q : ForcingPoset M.carrier) where
  /-- Forward embedding `P → Q`. -/
  toEmb : CompleteEmbedding P Q
  /-- Backward embedding `Q → P`. -/
  invEmb : CompleteEmbedding Q P
  /-- Left inverse identity on `P.P`. -/
  left_inv : ∀ p ∈ P.P, apply invEmb.fn (apply toEmb.fn p) = p
  /-- Right inverse identity on `Q.P`. -/
  right_inv : ∀ q ∈ Q.P, apply toEmb.fn (apply invEmb.fn q) = q

namespace ForcingOrderIso

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier}

/-- Push a generic filter along `e : ForcingOrderIso P Q`. -/
def pushFilter (e : ForcingOrderIso P Q) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  e.invEmb.preimage G

/-- `e.pushFilter G` is generic for `Q` whenever `G` is generic for `P`. -/
theorem pushFilter_generic (e : ForcingOrderIso P Q) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) : IsGeneric Q (e.pushFilter G) :=
  e.invEmb.preimage_isGeneric hG

/-- Pullback identity `e.toEmb.preimage (e.pushFilter G) = G`. -/
theorem preimage_pushFilter (e : ForcingOrderIso P Q) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) : e.toEmb.preimage (e.pushFilter G) = G := by
  ext p; constructor
  · rintro ⟨hp, _, hmem⟩
    rwa [e.left_inv p hp] at hmem
  · intro hp
    have hpP := hG.subset hp
    exact ⟨hpP, e.toEmb.apply_mem_P hpP, by rwa [e.left_inv p hpP]⟩

/-- Pushforward identity `e.pushFilter (e.toEmb.preimage H) = H`. -/
theorem pushFilter_preimage (e : ForcingOrderIso P Q) {H : Set ZFSet.{u}}
    (hH : IsGeneric Q H) : e.pushFilter (e.toEmb.preimage H) = H := by
  ext q; constructor
  · rintro ⟨hq, _, hmem⟩
    rwa [e.right_inv q hq] at hmem
  · intro hq
    have hqQ := hH.subset hq
    exact ⟨hqQ, e.invEmb.apply_mem_P hqQ, by rwa [e.right_inv q hqQ]⟩

/-- `e.toEmb.preimage` preserves the generic extension carrier identically. -/
theorem extend_preimage_eq (e : ForcingOrderIso P Q) {H : Set ZFSet.{u}}
    (hH : IsGeneric Q H) :
    (M.extend P (e.toEmb.preimage_isGeneric hH)).carrier = (M.extend Q hH).carrier := by
  refine Set.Subset.antisymm (fun x hx ↦ ?_) (fun x hx ↦ ?_)
  · obtain ⟨τ, hτm, hτn, rfl⟩ := hx
    exact ⟨e.toEmb.mapName τ, e.toEmb.mapName_mem hτm, e.toEmb.isName_mapName hτn,
      e.toEmb.val_mapName hτn⟩
  · obtain ⟨τ, hτm, hτn, rfl⟩ := hx
    refine ⟨e.invEmb.mapName τ, e.invEmb.mapName_mem hτm, e.invEmb.isName_mapName hτn, ?_⟩
    rw [e.invEmb.val_mapName hτn]
    exact congrArg (fun F ↦ val F τ) (e.pushFilter_preimage hH)

/-- `e.pushFilter` preserves the generic extension carrier identically. -/
theorem extend_pushFilter_eq (e : ForcingOrderIso P Q) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) :
    (M.extend Q (e.pushFilter_generic hG)).carrier = (M.extend P hG).carrier := by
  refine Set.Subset.antisymm (fun x hx ↦ ?_) (fun x hx ↦ ?_)
  · obtain ⟨τ, hτm, hτn, rfl⟩ := hx
    exact ⟨e.invEmb.mapName τ, e.invEmb.mapName_mem hτm, e.invEmb.isName_mapName hτn,
      e.invEmb.val_mapName hτn⟩
  · obtain ⟨τ, hτm, hτn, rfl⟩ := hx
    refine ⟨e.toEmb.mapName τ, e.toEmb.mapName_mem hτm, e.toEmb.isName_mapName hτn, ?_⟩
    rw [e.toEmb.val_mapName hτn]
    exact congrArg (fun F ↦ val F τ) (e.preimage_pushFilter hG)

/-- Build a `ForcingOrderIso` from a pair of mutually inverse order-preserving
`M.carrier`-definable maps preserving `one`. -/
def ofMutual {toFn invFn : ZFSet.{u}}
    (hto_m : toFn ∈ M.carrier) (hinv_m : invFn ∈ M.carrier)
    (hto_f : ZFSet.IsFunc P.P Q.P toFn) (hinv_f : ZFSet.IsFunc Q.P P.P invFn)
    (hto_one : apply toFn P.one = Q.one) (hinv_one : apply invFn Q.one = P.one)
    (hto_mono : ∀ p ∈ P.P, ∀ p' ∈ P.P, P.Le p p' → Q.Le (apply toFn p) (apply toFn p'))
    (hinv_mono : ∀ q ∈ Q.P, ∀ q' ∈ Q.P, Q.Le q q' → P.Le (apply invFn q) (apply invFn q'))
    (hli : ∀ p ∈ P.P, apply invFn (apply toFn p) = p)
    (hri : ∀ q ∈ Q.P, apply toFn (apply invFn q) = q) :
    ForcingOrderIso P Q where
  toEmb :=
    { fn := toFn
      fn_mem := hto_m
      isFunc := hto_f
      map_one := hto_one
      mono := hto_mono
      incompat := fun p hp p' hp' hnc ⟨w, hw, h1, h2⟩ ↦
        hnc ⟨apply invFn w, apply_mem_codomain hinv_f hw,
          by rw [← hli p hp]; exact hinv_mono w hw _ (apply_mem_codomain hto_f hp) h1,
          by rw [← hli p' hp']; exact hinv_mono w hw _ (apply_mem_codomain hto_f hp') h2⟩
      reduction := fun q hq ↦
        ⟨apply invFn q, apply_mem_codomain hinv_f hq, fun p hp hle ↦
          ⟨apply toFn p, apply_mem_codomain hto_f hp, Q.le_refl _ (apply_mem_codomain hto_f hp),
            by rw [← hri q hq]; exact hto_mono p hp _ (apply_mem_codomain hinv_f hq) hle⟩⟩ }
  invEmb :=
    { fn := invFn
      fn_mem := hinv_m
      isFunc := hinv_f
      map_one := hinv_one
      mono := hinv_mono
      incompat := fun q hq q' hq' hnc ⟨w, hw, h1, h2⟩ ↦
        hnc ⟨apply toFn w, apply_mem_codomain hto_f hw,
          by rw [← hri q hq]; exact hto_mono w hw _ (apply_mem_codomain hinv_f hq) h1,
          by rw [← hri q' hq']; exact hto_mono w hw _ (apply_mem_codomain hinv_f hq') h2⟩
      reduction := fun p hp ↦
        ⟨apply toFn p, apply_mem_codomain hto_f hp, fun q hq hle ↦
          ⟨apply invFn q, apply_mem_codomain hinv_f hq, P.le_refl _ (apply_mem_codomain hinv_f hq),
            by rw [← hli p hp]; exact hinv_mono q hq _ (apply_mem_codomain hto_f hp) hle⟩⟩ }
  left_inv := hli
  right_inv := hri

/-- `ForcingOrderIso` transfers `HasCCC` from `P` to `Q`. -/
theorem hasCCC (e : ForcingOrderIso P Q) (hc : HasCCC M.carrier P) :
    HasCCC M.carrier Q := by
  intro A hA hanti
  let B := ZFSet.sep (fun p ↦ apply e.toEmb.fn p ∈ A) P.P
  have hBm : B ∈ M.carrier := by
    have _ := e.toEmb.fn_mem; have _ := hA
    exact sep_mem_of_definable (by zfdef [def_app, app_mem]) P.P_mem
  have hBanti : P.IsAntichain B :=
    ⟨ZFSet.sep_subset, fun p₁ hp₁ p₂ hp₂ hne ⟨w, hw, h1, h2⟩ ↦
      hanti.2 _ (ZFSet.mem_sep.mp hp₁).2 _ (ZFSet.mem_sep.mp hp₂).2
        (fun he ↦ hne (by
          rw [← e.left_inv p₁ (ZFSet.mem_sep.mp hp₁).1,
              ← e.left_inv p₂ (ZFSet.mem_sep.mp hp₂).1, he]))
        ⟨apply e.toEmb.fn w, e.toEmb.apply_mem_P hw,
          e.toEmb.mono w hw p₁ (ZFSet.mem_sep.mp hp₁).1 h1,
          e.toEmb.mono w hw p₂ (ZFSet.mem_sep.mp hp₂).1 h2⟩⟩
  have hBc := hc B hBm hBanti
  let g := ZFSet.pairSep (fun q p ↦ p = apply e.invEmb.fn q) A B
  have hgm : g ∈ M.carrier := by
    have _ := e.invEmb.fn_mem; exact pairSep_mem (by zfdef [def_app, app_mem]) hA hBm
  have hgi : IsInjection A B g :=
    ⟨⟨Filling.pairSep_subset, fun q hq ↦
        ⟨apply e.invEmb.fn q, Filling.pair_mem_pairSep.mpr
          ⟨hq, ZFSet.mem_sep.mpr ⟨e.invEmb.apply_mem_P (hanti.1 hq),
            by rwa [e.right_inv q (hanti.1 hq)]⟩, rfl⟩,
         fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩,
     fun q₁ hq₁ q₂ hq₂ _ _ h1 h2 ↦ by
      have he : apply e.invEmb.fn q₁ = apply e.invEmb.fn q₂ :=
        (Filling.pair_mem_pairSep.mp h1).2.2.symm.trans (Filling.pair_mem_pairSep.mp h2).2.2
      rw [← e.right_inv q₁ (hanti.1 hq₁), ← e.right_inv q₂ (hanti.1 hq₂), he]⟩
  exact hasInjectionIn_trans hA hBm omega_mem ⟨g, hgm, hgi⟩ hBc

/-- Build a `roPoset` name for `τ` by mapping along `roEmbedFn`? No — simply
replace each condition `p` with `roCone P p` (`roEmbedName`). -/
noncomputable def roEmbedName (P : ForcingPoset M.carrier) (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun z :
      ZFSet.sep (fun w ↦ ∃ σ ∈ dom τ, ∃ p ∈ P.P, w = ZFSet.pair σ p) τ ↦
    let σ := ZFSet.sUnion (ZFSet.sep (fun σ' ↦ ∃ p ∈ P.P, z.val = ZFSet.pair σ' p) (dom τ))
    let p := ZFSet.sUnion (ZFSet.sep (fun p' ↦ ∃ σ' ∈ dom τ, z.val = ZFSet.pair σ' p') P.P)
    ZFSet.pair (roEmbedName P σ) (roCone P p)
termination_by τ.rank
decreasing_by
  have hp := z.property
  obtain ⟨_, σ', hσ'dom, p', hp'P, hpeq⟩ := ZFSet.mem_sep.mp hp
  have heq : ZFSet.sUnion (ZFSet.sep (fun s ↦ ∃ p ∈ P.P, z.val = ZFSet.pair s p) (dom τ)) = σ' := by
    have hsep : ZFSet.sep (fun s ↦ ∃ p ∈ P.P, z.val = ZFSet.pair s p) (dom τ) = {σ'} := by
      ext s; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
      exact ⟨fun ⟨_, p, _, hp'⟩ ↦ (ZFSet.pair_inj.mp (hp'.symm.trans hpeq)).1,
        fun h ↦ h ▸ ⟨hσ'dom, p', hp'P, hpeq⟩⟩
    rw [hsep, ZFSet.sUnion_singleton]
  rw [heq]; exact rank_lt_of_mem_dom hσ'dom

/-- Exact membership characterization of `roEmbedName`. -/
theorem mem_roEmbedName (P : ForcingPoset M.carrier) {τ z : ZFSet.{u}} :
    z ∈ roEmbedName P τ ↔
      ∃ σ p, ZFSet.pair σ p ∈ τ ∧ p ∈ P.P ∧ z = ZFSet.pair (roEmbedName P σ) (roCone P p) := by
  rw [roEmbedName, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨w, hw⟩, rfl⟩
    obtain ⟨hwτ, σ, hσd, p, hpP, hweq⟩ := ZFSet.mem_sep.mp hw
    have hσeq :
        ZFSet.sUnion (ZFSet.sep (fun σ' ↦ ∃ p' ∈ P.P, w = ZFSet.pair σ' p') (dom τ)) = σ := by
      have hsep : ZFSet.sep (fun σ' ↦ ∃ p' ∈ P.P, w = ZFSet.pair σ' p') (dom τ) = {σ} := by
        ext σ'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, p', _, hp'⟩ ↦ (ZFSet.pair_inj.mp (hp'.symm.trans hweq)).1,
          fun h ↦ h ▸ ⟨hσd, p, hpP, hweq⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    have hpeq : ZFSet.sUnion (ZFSet.sep (fun p' ↦ ∃ σ' ∈ dom τ, w = ZFSet.pair σ' p') P.P) = p := by
      have hsep : ZFSet.sep (fun p' ↦ ∃ σ' ∈ dom τ, w = ZFSet.pair σ' p') P.P = {p} := by
        ext p'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, σ', _, hp'⟩ ↦ (ZFSet.pair_inj.mp (hp'.symm.trans hweq)).2,
          fun h ↦ h ▸ ⟨hpP, σ, hσd, hweq⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    dsimp only; rw [hσeq, hpeq]
    exact ⟨σ, p, hweq ▸ hwτ, hpP, rfl⟩
  · rintro ⟨σ, p, hσp, hpP, rfl⟩
    have hσd : σ ∈ dom τ := mem_dom.mpr ⟨p, hσp⟩
    have hσeq : ZFSet.sUnion
        (ZFSet.sep (fun σ' ↦ ∃ p' ∈ P.P, ZFSet.pair σ p = ZFSet.pair σ' p') (dom τ)) = σ := by
      have hsep : ZFSet.sep
          (fun σ' ↦ ∃ p' ∈ P.P, ZFSet.pair σ p = ZFSet.pair σ' p') (dom τ) = {σ} := by
        ext σ'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, _, _, hp'⟩ ↦ (ZFSet.pair_inj.mp hp').1.symm,
          fun h ↦ h.symm ▸ ⟨hσd, p, hpP, rfl⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    have hpeq : ZFSet.sUnion
        (ZFSet.sep (fun p' ↦ ∃ σ' ∈ dom τ, ZFSet.pair σ p = ZFSet.pair σ' p') P.P) = p := by
      have hsep : ZFSet.sep
          (fun p' ↦ ∃ σ' ∈ dom τ, ZFSet.pair σ p = ZFSet.pair σ' p') P.P = {p} := by
        ext p'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, _, _, hp'⟩ ↦ (ZFSet.pair_inj.mp hp').2.symm,
          fun h ↦ h.symm ▸ ⟨hpP, σ, hσd, rfl⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    exact ⟨⟨ZFSet.pair σ p, ZFSet.mem_sep.mpr ⟨hσp, σ, hσd, p, hpP, rfl⟩⟩, by
      dsimp only; rw [hσeq, hpeq]⟩

/-- `roEmbedName P τ` is a valid `IsName (roPoset P).P`. -/
theorem roEmbedName_isName (P : ForcingPoset M.carrier) {τ : ZFSet.{u}}
    (hτ : IsName P.P τ) : IsName (roPoset P).P (roEmbedName P τ) := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    refine isName_iff.mpr fun z hz ↦ ?_
    obtain ⟨σ, p, hσp, hpP, rfl⟩ := (mem_roEmbedName P).mp hz
    obtain ⟨_, _, hpair, -, hσn⟩ := isName_iff.mp hτ (ZFSet.pair σ p) hσp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have hlt : σ.rank < α := hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hσp⟩)
    exact ⟨roEmbedName P σ, roCone P p, rfl, roCone_mem_ro hpP, ih σ.rank hlt hσn rfl⟩

/-- `val (roFilter P G) (roEmbedName P τ) = val G τ` for every `P`-generic `G`. -/
theorem val_roEmbedName (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {τ : ZFSet.{u}} (hτ : IsName P.P τ) :
    val (roFilter P G) (roEmbedName P τ) = val G τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    ext x; rw [Forcing.mem_val, Forcing.mem_val]
    constructor
    · rintro ⟨w, A, hwA, hAro, rfl⟩
      obtain ⟨σ, p, hσp, hpP, hpair⟩ := (mem_roEmbedName P).mp hwA
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      obtain ⟨_, _, hpe, -, hσn⟩ := isName_iff.mp hτ (ZFSet.pair σ p) hσp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      have hpG : p ∈ G := by
        have h : p ∈ roPreFilter P (roFilter P G) := ⟨hpP, hAro⟩
        rwa [roPreFilter_roFilter_eq hG] at h
      have hlt : σ.rank < α := hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hσp⟩)
      exact ⟨σ, p, hσp, hpG, (ih σ.rank hlt hσn rfl).symm⟩
    · rintro ⟨σ, p, hσp, hpG, rfl⟩
      obtain ⟨_, _, hpe, hpP, hσn⟩ := isName_iff.mp hτ (ZFSet.pair σ p) hσp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      have hlt : σ.rank < α := hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hσp⟩)
      exact ⟨roEmbedName P σ, roCone P p, (mem_roEmbedName P).mpr ⟨σ, p, hσp, hpP, rfl⟩,
        ⟨roCone_mem_ro hpP, p, hpG, mem_roCone_self hpP⟩, ih σ.rank hlt hσn rfl⟩

/-- Finite-depth approximation table for `roEmbedName P` inside `M.carrier`. -/
private def IsRoEmbedApprox (P : ForcingPoset M.carrier) (F : ZFSet.{u}) : Prop :=
  IsFunction F ∧
  (∀ x ∈ dom F, ∀ σ ∈ dom x, σ ∈ dom F) ∧
  (∀ x ∈ dom F, ∀ z, z ∈ apply F x ↔
    ∃ σ ∈ dom x, ∃ p ∈ P.P, ZFSet.pair σ p ∈ x ∧ z = ZFSet.pair (apply F σ) (roCone P p))

private theorem def_eq_roCone (P : ForcingPoset M.carrier) :
    Definable2 M.carrier fun p B ↦ p ∈ P.P ∧ B = roCone P p := by
  have _ := P.P_mem; have _ := P.le_mem
  have h : Definable2 M.carrier fun p B ↦ p ∈ P.P ∧ ∀ q ∈ M.carrier,
      q ∈ B ↔ q ∈ P.P ∧ ∀ q' ∈ P.P, P.Le q' q → ∃ r ∈ P.P, P.Le r q' ∧ P.Le r p := by
    zfdef [CapturePatterns.le_def P]
  refine h.of_iff fun ρ hρ ↦ and_congr_right fun hpP ↦ ?_
  have hcm : roCone P (ρ 0) ∈ M.carrier :=
    TransitiveModel.trans (roPoset P).P_mem (roCone_mem_ro hpP)
  have hmem : ∀ q, q ∈ roCone P (ρ 0) ↔
      q ∈ P.P ∧ ∀ q' ∈ P.P, P.Le q' q → ∃ r ∈ P.P, P.Le r q' ∧ P.Le r (ρ 0) := fun q ↦ by
    change q ∈ roClose P {ρ 0} ↔ _
    rw [mem_roClose]
    exact and_congr_right fun _ ↦ forall₂_congr fun q' _ ↦ forall_congr' fun _ ↦
      ⟨fun ⟨a, ha, r, hr, h1, h2⟩ ↦ ⟨r, hr, h1, ZFSet.mem_singleton.mp ha ▸ h2⟩,
       fun ⟨r, hr, h1, h2⟩ ↦ ⟨ρ 0, ZFSet.mem_singleton.mpr rfl, r, hr, h1, h2⟩⟩
  constructor
  · intro hall; exact ZFSet.ext fun q ↦ by
      by_cases hq : q ∈ M.carrier
      · exact (hall q hq).trans (hmem q).symm
      · exact ⟨fun h1 ↦ (hq (trans (hρ 1) h1)).elim, fun h1 ↦ (hq (trans hcm h1)).elim⟩
  · intro he q _; rw [he]; exact hmem q

private theorem definable1_isRoEmbedApprox (P : ForcingPoset M.carrier) :
    Definable1 M.carrier (IsRoEmbedApprox P) := by
  have _ := P.P_mem; have hrc := def_eq_roCone P
  have h1 : Definable1 M.carrier fun F ↦
      (∀ pr ∈ F, ∃ a ∈ M.carrier, ∃ b ∈ M.carrier, pr = ZFSet.pair a b) ∧
      (∀ a ∈ M.carrier, ∀ b₁ ∈ M.carrier, ∀ b₂ ∈ M.carrier,
        ZFSet.pair a b₁ ∈ F → ZFSet.pair a b₂ ∈ F → b₁ = b₂) ∧
      (∀ x ∈ dom F, ∀ σ ∈ dom x, σ ∈ dom F) ∧
      (∀ x ∈ dom F, ∀ z ∈ M.carrier, z ∈ apply F x ↔
        ∃ σ ∈ dom x, ∃ p ∈ P.P, ∃ B ∈ M.carrier, (p ∈ P.P ∧ B = roCone P p) ∧
          ZFSet.pair σ p ∈ x ∧ z = ZFSet.pair (apply F σ) B) := by
    zfdef [def_app, app_mem, hrc]
  exact h1.of_iff fun ρ hρ ↦ by
    have hfn_iff : IsFunction (ρ 0) ↔
        (∀ pr ∈ ρ 0, ∃ a ∈ M.carrier, ∃ b ∈ M.carrier, pr = ZFSet.pair a b) ∧
        (∀ a ∈ M.carrier, ∀ b₁ ∈ M.carrier, ∀ b₂ ∈ M.carrier,
          ZFSet.pair a b₁ ∈ ρ 0 → ZFSet.pair a b₂ ∈ ρ 0 → b₁ = b₂) :=
      ⟨fun ⟨h1', h2'⟩ ↦ ⟨fun pr hpr ↦ by
            obtain ⟨a, b, rfl⟩ := h1' pr hpr
            exact ⟨a, trans (dom_mem (hρ 0)) (mem_dom.mpr ⟨b, hpr⟩),
              b, trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨a, hpr⟩), rfl⟩,
          fun a _ b₁ _ b₂ _ h₁ h₂ ↦ h2' a b₁ b₂ h₁ h₂⟩,
       fun ⟨h1', h2'⟩ ↦ ⟨fun pr hpr ↦ by
            obtain ⟨a, _, b, _, rfl⟩ := h1' pr hpr; exact ⟨a, b, rfl⟩,
          fun a b₁ b₂ h₁ h₂ ↦ h2' a (trans (dom_mem (hρ 0)) (mem_dom.mpr ⟨b₁, h₁⟩))
            b₁ (trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨a, h₁⟩))
            b₂ (trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨a, h₂⟩)) h₁ h₂⟩⟩
    change _ ↔ IsFunction (ρ 0) ∧ _
    rw [hfn_iff, and_assoc]
    refine and_congr_right fun hfn ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ forall₂_congr fun x hx ↦ ?_
    have hxm := trans (dom_mem (hρ 0)) hx
    have haxm := apply_mem (hρ 0) hxm
    constructor
    · intro hall z
      by_cases hz : z ∈ M.carrier
      · rw [hall z hz]
        exact exists_congr fun σ ↦ and_congr_right fun _ ↦ exists_congr fun p ↦
          and_congr_right fun hp ↦
            ⟨fun ⟨_, _, ⟨_, rfl⟩, h⟩ ↦ h,
             fun h ↦ ⟨roCone P p, trans (roPoset P).P_mem (roCone_mem_ro hp), ⟨hp, rfl⟩, h⟩⟩
      · refine ⟨fun h ↦ (hz (trans haxm h)).elim, ?_⟩
        rintro ⟨σ, hσd, p, hp, -, rfl⟩
        exact (hz (pair_mem (apply_mem (hρ 0) (trans (dom_mem hxm) hσd))
          (trans (roPoset P).P_mem (roCone_mem_ro hp)))).elim
    · intro hall z _
      rw [hall z]
      exact exists_congr fun σ ↦ and_congr_right fun _ ↦ exists_congr fun p ↦
        and_congr_right fun hp ↦
          ⟨fun h ↦ ⟨roCone P p, trans (roPoset P).P_mem (roCone_mem_ro hp), ⟨hp, rfl⟩, h⟩,
           fun ⟨_, _, ⟨_, rfl⟩, h⟩ ↦ h⟩

/-- `roEmbedName P τ` belongs to `M.carrier` whenever `τ ∈ M.carrier`. -/
theorem roEmbedName_mem (P : ForcingPoset M.carrier) {τ : ZFSet.{u}} (hτM : τ ∈ M.carrier) :
    roEmbedName P τ ∈ M.carrier := by
  have hAgree : ∀ F, IsRoEmbedApprox P F → ∀ x ∈ dom F, apply F x = roEmbedName P x := by
    intro F hF x hx
    induction hr : x.rank using WellFoundedLT.induction generalizing x with
    | ind α ih =>
      ext z; rw [hF.2.2 x hx z, mem_roEmbedName P]
      constructor
      · rintro ⟨σ, hσd, p, hpP, hσp, rfl⟩
        rw [ih σ.rank (hr ▸ rank_lt_of_mem_dom hσd) σ (hF.2.1 x hx σ hσd) rfl]
        exact ⟨σ, p, hσp, hpP, rfl⟩
      · rintro ⟨σ, p, hσp, hpP, rfl⟩
        have hσd : σ ∈ dom x := mem_dom.mpr ⟨p, hσp⟩
        rw [← ih σ.rank (hr ▸ rank_lt_of_mem_dom hσd) σ (hF.2.1 x hx σ hσd) rfl]
        exact ⟨σ, hσd, p, hpP, hσp, rfl⟩
  have hAD := definable1_isRoEmbedApprox P
  suffices hEx : ∀ x ∈ M.carrier, ∃ F ∈ M.carrier, IsRoEmbedApprox P F ∧ x ∈ dom F by
    obtain ⟨F, hFM, hF, hd⟩ := hEx τ hτM
    rw [← hAgree F hF τ hd]
    exact apply_mem hFM hτM
  intro x hxM
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    have hPDef : Definable2 M.carrier fun σ F ↦ IsRoEmbedApprox P F ∧ σ ∈ dom F := by
      zfdef [hAD]
    obtain ⟨B, hBM, hB⟩ := collection_of_definable hPDef (dom_mem hxM)
      fun σ hσ ↦ ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) σ (trans (dom_mem hxM) hσ) rfl
    let B' := ZFSet.sep (IsRoEmbedApprox P) B
    have hB'M : B' ∈ M.carrier := sep_mem_of_definable hAD hBM
    let F₀ := ZFSet.sUnion B'
    have hF₀M : F₀ ∈ M.carrier := sUnion_mem hB'M
    have hF₀fn : IsFunction F₀ := by
      refine ⟨fun p hp ↦ ?_, fun a b₁ b₂ h₁ h₂ ↦ ?_⟩
      · obtain ⟨F, hFB', hpF⟩ := ZFSet.mem_sUnion.mp hp
        exact (ZFSet.mem_sep.mp hFB').2.1.1 p hpF
      · obtain ⟨F₁, hF₁, hp₁⟩ := ZFSet.mem_sUnion.mp h₁
        obtain ⟨F₂, hF₂, hp₂⟩ := ZFSet.mem_sUnion.mp h₂
        rw [← apply_eq_of_mem (ZFSet.mem_sep.mp hF₁).2.1 hp₁,
            ← apply_eq_of_mem (ZFSet.mem_sep.mp hF₂).2.1 hp₂,
            hAgree F₁ (ZFSet.mem_sep.mp hF₁).2 a (mem_dom.mpr ⟨b₁, hp₁⟩),
            hAgree F₂ (ZFSet.mem_sep.mp hF₂).2 a (mem_dom.mpr ⟨b₂, hp₂⟩)]
    have hdom_sub : ∀ F ∈ B', dom F ⊆ dom F₀ := fun F hFB' a ha ↦ by
      obtain ⟨b, hb⟩ := mem_dom.mp ha
      exact mem_dom.mpr ⟨b, ZFSet.mem_sUnion.mpr ⟨F, hFB', hb⟩⟩
    have hdom_x : ∀ σ ∈ dom x, σ ∈ dom F₀ := fun σ hσ ↦ by
      obtain ⟨F, hFB, hFa, hσF⟩ := hB σ hσ
      exact hdom_sub F (ZFSet.mem_sep.mpr ⟨hFB, hFa⟩) hσF
    have hF₀_app : ∀ a ∈ dom F₀, apply F₀ a = roEmbedName P a := fun a ha ↦ by
      obtain ⟨b, hb⟩ := mem_dom.mp ha
      obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
      have hFa := (ZFSet.mem_sep.mp hFB').2
      rw [apply_eq_of_mem hF₀fn hb, ← apply_eq_of_mem hFa.1 hbF,
        hAgree F hFa a (mem_dom.mpr ⟨b, hbF⟩)]
    by_cases hxF : x ∈ dom F₀
    · refine ⟨F₀, hF₀M, ⟨hF₀fn, ?_, ?_⟩, hxF⟩
      · intro a ha σ hσ
        obtain ⟨b, hb⟩ := mem_dom.mp ha
        obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
        exact hdom_sub F hFB' ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσ)
      · intro a ha z
        rw [hF₀_app a ha, mem_roEmbedName P]
        constructor
        · rintro ⟨σ, p, hσp, hpP, rfl⟩
          have hσd : σ ∈ dom a := mem_dom.mpr ⟨p, hσp⟩
          have hσF : σ ∈ dom F₀ := by
            obtain ⟨b, hb⟩ := mem_dom.mp ha
            obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
            exact hdom_sub F hFB' ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσd)
          exact ⟨σ, hσd, p, hpP, hσp, by rw [hF₀_app σ hσF]⟩
        · rintro ⟨σ, hσd, p, hpP, hσp, rfl⟩
          have hσF : σ ∈ dom F₀ := by
            obtain ⟨b, hb⟩ := mem_dom.mp ha
            obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
            exact hdom_sub F hFB' ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσd)
          exact ⟨σ, p, hσp, hpP, by rw [hF₀_app σ hσF]⟩
    · have hrc := def_eq_roCone P
      have _ := P.P_mem; have _ := (roPoset P).P_mem
      let val_x := ZFSet.sep (fun z ↦ ∃ σ ∈ dom x, ∃ p ∈ P.P, ∃ B ∈ M.carrier,
          (p ∈ P.P ∧ B = roCone P p) ∧ ZFSet.pair σ p ∈ x ∧ z = ZFSet.pair (apply F₀ σ) B)
        (ZFSet.prod (ran F₀) (roPoset P).P)
      have hvx_m : val_x ∈ M.carrier := by
        have _ := ran_mem hF₀M
        exact sep_mem_of_definable (by zfdef [def_app, app_mem, hrc])
          (prod_mem (ran_mem hF₀M) (roPoset P).P_mem)
      let F₁ := insert (ZFSet.pair x val_x) F₀
      have hF₁m : F₁ ∈ M.carrier := insert_mem (pair_mem hxM hvx_m) hF₀M
      have hF₁fn : IsFunction F₁ := by
        refine ⟨fun p hp ↦ (ZFSet.mem_insert_iff.mp hp).elim
            (fun h ↦ h ▸ ⟨x, val_x, rfl⟩) (hF₀fn.1 p),
          fun a b₁ b₂ h₁ h₂ ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp h₁ with h₁ | h₁ <;>
        rcases ZFSet.mem_insert_iff.mp h₂ with h₂ | h₂
        · exact (ZFSet.pair_inj.mp h₁).2.trans (ZFSet.pair_inj.mp h₂).2.symm
        · exact (hxF (mem_dom.mpr ⟨b₂, (ZFSet.pair_inj.mp h₁).1 ▸ h₂⟩)).elim
        · exact (hxF (mem_dom.mpr ⟨b₁, (ZFSet.pair_inj.mp h₂).1 ▸ h₁⟩)).elim
        · exact hF₀fn.2 a b₁ b₂ h₁ h₂
      have hF₁_app_old : ∀ a ∈ dom F₀, apply F₁ a = apply F₀ a := fun a ha ↦
        apply_eq_of_mem hF₁fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hF₀fn ha))
      have hF₁_app_x : apply F₁ x = val_x := apply_eq_of_mem hF₁fn (ZFSet.mem_insert _ _)
      refine ⟨F₁, hF₁m, ⟨hF₁fn, ?_, ?_⟩, mem_dom.mpr ⟨val_x, ZFSet.mem_insert _ _⟩⟩
      · intro a ha σ hσ
        obtain ⟨b, hb⟩ := mem_dom.mp ha
        rcases ZFSet.mem_insert_iff.mp hb with hb | hb
        · have hax : a = x := (ZFSet.pair_inj.mp hb).1
          rw [hax] at hσ
          obtain ⟨c, hc⟩ := mem_dom.mp (hdom_x σ hσ)
          exact mem_dom.mpr ⟨c, ZFSet.mem_insert_of_mem _ hc⟩
        · obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
          obtain ⟨c, hc⟩ := mem_dom.mp (hdom_sub F hFB'
            ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσ))
          exact mem_dom.mpr ⟨c, ZFSet.mem_insert_of_mem _ hc⟩
      · intro a ha z
        obtain ⟨b, hb⟩ := mem_dom.mp ha
        rcases ZFSet.mem_insert_iff.mp hb with hb | hb
        · have hax : a = x := (ZFSet.pair_inj.mp hb).1
          subst hax
          rw [hF₁_app_x, ZFSet.mem_sep]
          constructor
          · rintro ⟨-, σ, hσd, p, hpP, -, -, ⟨-, rfl⟩, hσp, rfl⟩
            exact ⟨σ, hσd, p, hpP, hσp, by rw [hF₁_app_old σ (hdom_x σ hσd)]⟩
          · rintro ⟨σ, hσd, p, hpP, hσp, rfl⟩
            have hσF := hdom_x σ hσd
            rw [hF₁_app_old σ hσF]
            exact ⟨ZFSet.pair_mem_prod.mpr
                ⟨mem_ran.mpr ⟨σ, pair_apply_mem hF₀fn hσF⟩, roCone_mem_ro hpP⟩,
              σ, hσd, p, hpP, roCone P p, trans (roPoset P).P_mem (roCone_mem_ro hpP),
              ⟨hpP, rfl⟩, hσp, rfl⟩
        · have haF₀ : a ∈ dom F₀ := mem_dom.mpr ⟨b, hb⟩
          rw [hF₁_app_old a haF₀, hF₀_app a haF₀, mem_roEmbedName P]
          constructor
          · rintro ⟨σ, p, hσp, hpP, rfl⟩
            have hσd : σ ∈ dom a := mem_dom.mpr ⟨p, hσp⟩
            have hσF₀ : σ ∈ dom F₀ := by
              obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
              exact hdom_sub F hFB' ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσd)
            exact ⟨σ, hσd, p, hpP, hσp, by rw [hF₁_app_old σ hσF₀, hF₀_app σ hσF₀]⟩
          · rintro ⟨σ, hσd, p, hpP, hσp, rfl⟩
            have hσF₀ : σ ∈ dom F₀ := by
              obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
              exact hdom_sub F hFB' ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσd)
            exact ⟨σ, p, hσp, hpP, by rw [hF₁_app_old σ hσF₀, hF₀_app σ hσF₀]⟩

/-- Transport a `ForcingOrderIso P Q` to `ForcingOrderIso (roPoset P) (roPoset Q)`. -/
def roIso (e : ForcingOrderIso P Q) : ForcingOrderIso (roPoset P) (roPoset Q) := by
  let fwd (A : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun q ↦ apply e.invEmb.fn q ∈ A) Q.P
  let bwd (B : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun p ↦ apply e.toEmb.fn p ∈ B) P.P
  have hfwd_mem : ∀ A ∈ (roPoset P).P, fwd A ∈ (roPoset Q).P := fun A hA ↦ by
    obtain ⟨_, hAsub, hAne, hAreg⟩ := mem_roCarrier.mp hA
    have _ := e.invEmb.fn_mem; have _ := trans (roPoset P).P_mem hA
    refine mem_roCarrier.mpr ⟨sep_mem_of_definable (by zfdef [def_app, app_mem]) Q.P_mem,
      ZFSet.sep_subset, ?_, ?_⟩
    · obtain ⟨p, hpA⟩ : ∃ p, p ∈ A := by
        by_contra h; apply hAne; ext x
        exact ⟨fun hx ↦ (h ⟨x, hx⟩).elim, fun hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
      intro he
      have hm : apply e.toEmb.fn p ∈ fwd A := ZFSet.mem_sep.mpr
        ⟨e.toEmb.apply_mem_P (hAsub hpA), by rwa [e.left_inv p (hAsub hpA)]⟩
      exact ZFSet.notMem_empty _ (he ▸ hm)
    · intro q hq hdense
      refine ZFSet.mem_sep.mpr ⟨hq, hAreg _ (e.invEmb.apply_mem_P hq) fun p hp hple ↦ ?_⟩
      obtain ⟨a, ha, w, hwQ, hwr, hwa⟩ := hdense (apply e.toEmb.fn p) (e.toEmb.apply_mem_P hp)
        (by rw [← e.right_inv q hq]; exact e.toEmb.mono p hp _ (e.invEmb.apply_mem_P hq) hple)
      exact ⟨apply e.invEmb.fn a, (ZFSet.mem_sep.mp ha).2,
        apply e.invEmb.fn w, e.invEmb.apply_mem_P hwQ,
        by rw [← e.left_inv p hp]; exact e.invEmb.mono w hwQ _ (e.toEmb.apply_mem_P hp) hwr,
        e.invEmb.mono w hwQ _ (ZFSet.mem_sep.mp ha).1 hwa⟩
  have hbwd_mem : ∀ B ∈ (roPoset Q).P, bwd B ∈ (roPoset P).P := fun B hB ↦ by
    obtain ⟨_, hBsub, hBne, hBreg⟩ := mem_roCarrier.mp hB
    have _ := e.toEmb.fn_mem; have _ := trans (roPoset Q).P_mem hB
    refine mem_roCarrier.mpr ⟨sep_mem_of_definable (by zfdef [def_app, app_mem]) P.P_mem,
      ZFSet.sep_subset, ?_, ?_⟩
    · obtain ⟨q, hqB⟩ : ∃ q, q ∈ B := by
        by_contra h; apply hBne; ext x
        exact ⟨fun hx ↦ (h ⟨x, hx⟩).elim, fun hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
      intro he
      have hm : apply e.invEmb.fn q ∈ bwd B := ZFSet.mem_sep.mpr
        ⟨e.invEmb.apply_mem_P (hBsub hqB), by rwa [e.right_inv q (hBsub hqB)]⟩
      exact ZFSet.notMem_empty _ (he ▸ hm)
    · intro p hp hdense
      refine ZFSet.mem_sep.mpr ⟨hp, hBreg _ (e.toEmb.apply_mem_P hp) fun q hq hqle ↦ ?_⟩
      obtain ⟨a, ha, w, hwP, hwr, hwa⟩ := hdense (apply e.invEmb.fn q) (e.invEmb.apply_mem_P hq)
        (by rw [← e.left_inv p hp]; exact e.invEmb.mono q hq _ (e.toEmb.apply_mem_P hp) hqle)
      exact ⟨apply e.toEmb.fn a, (ZFSet.mem_sep.mp ha).2,
        apply e.toEmb.fn w, e.toEmb.apply_mem_P hwP,
        by rw [← e.right_inv q hq]; exact e.toEmb.mono w hwP _ (e.invEmb.apply_mem_P hq) hwr,
        e.toEmb.mono w hwP _ (ZFSet.mem_sep.mp ha).1 hwa⟩
  have hdef_f : Definable2 M.carrier fun A B ↦ A ∈ (roPoset P).P ∧ B = fwd A := by
    have _ := (roPoset P).P_mem; have _ := Q.P_mem; have _ := e.invEmb.fn_mem
    have h : Definable2 M.carrier fun A B ↦ A ∈ (roPoset P).P ∧
        ∀ q ∈ M.carrier, q ∈ B ↔ q ∈ Q.P ∧ apply e.invEmb.fn q ∈ A := by
      zfdef [def_app, app_mem]
    refine h.of_iff fun ρ hρ ↦ and_congr_right fun hA ↦ ?_
    have hfm : fwd (ρ 0) ∈ M.carrier := trans (roPoset Q).P_mem (hfwd_mem _ hA)
    constructor
    · intro hall; exact ZFSet.ext fun q ↦ by
        by_cases hq : q ∈ M.carrier
        · exact (hall q hq).trans (ZFSet.mem_sep (p := fun q ↦ apply e.invEmb.fn q ∈ ρ 0)).symm
        · exact ⟨fun h1 ↦ (hq (trans (hρ 1) h1)).elim, fun h1 ↦ (hq (trans hfm h1)).elim⟩
    · intro he q _; rw [he]; exact ZFSet.mem_sep
  have hdef_b : Definable2 M.carrier fun B A ↦ B ∈ (roPoset Q).P ∧ A = bwd B := by
    have _ := (roPoset Q).P_mem; have _ := P.P_mem; have _ := e.toEmb.fn_mem
    have h : Definable2 M.carrier fun B A ↦ B ∈ (roPoset Q).P ∧
        ∀ p ∈ M.carrier, p ∈ A ↔ p ∈ P.P ∧ apply e.toEmb.fn p ∈ B := by
      zfdef [def_app, app_mem]
    refine h.of_iff fun ρ hρ ↦ and_congr_right fun hB ↦ ?_
    have hbm : bwd (ρ 0) ∈ M.carrier := trans (roPoset P).P_mem (hbwd_mem _ hB)
    constructor
    · intro hall; exact ZFSet.ext fun p ↦ by
        by_cases hp : p ∈ M.carrier
        · exact (hall p hp).trans (ZFSet.mem_sep (p := fun p ↦ apply e.toEmb.fn p ∈ ρ 0)).symm
        · exact ⟨fun h1 ↦ (hp (trans (hρ 1) h1)).elim, fun h1 ↦ (hp (trans hbm h1)).elim⟩
    · intro he p _; rw [he]; exact ZFSet.mem_sep
  let toFn := ZFSet.pairSep (fun A B ↦ A ∈ (roPoset P).P ∧ B = fwd A) (roPoset P).P (roPoset Q).P
  let invFn := ZFSet.pairSep (fun B A ↦ B ∈ (roPoset Q).P ∧ A = bwd B) (roPoset Q).P (roPoset P).P
  have hto_f : ZFSet.IsFunc (roPoset P).P (roPoset Q).P toFn :=
    ⟨Filling.pairSep_subset, fun A hA ↦
      ⟨fwd A, Filling.pair_mem_pairSep.mpr ⟨hA, hfwd_mem A hA, hA, rfl⟩,
       fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.2⟩⟩
  have hinv_f : ZFSet.IsFunc (roPoset Q).P (roPoset P).P invFn :=
    ⟨Filling.pairSep_subset, fun B hB ↦
      ⟨bwd B, Filling.pair_mem_pairSep.mpr ⟨hB, hbwd_mem B hB, hB, rfl⟩,
       fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.2⟩⟩
  have hto_app : ∀ A ∈ (roPoset P).P, apply toFn A = fwd A := fun A hA ↦
    apply_eq_of_mem (isFunction_of_isFunc hto_f)
      (Filling.pair_mem_pairSep.mpr ⟨hA, hfwd_mem A hA, hA, rfl⟩)
  have hinv_app : ∀ B ∈ (roPoset Q).P, apply invFn B = bwd B := fun B hB ↦
    apply_eq_of_mem (isFunction_of_isFunc hinv_f)
      (Filling.pair_mem_pairSep.mpr ⟨hB, hbwd_mem B hB, hB, rfl⟩)
  exact ofMutual
    (pairSep_mem hdef_f (roPoset P).P_mem (roPoset Q).P_mem)
    (pairSep_mem hdef_b (roPoset Q).P_mem (roPoset P).P_mem)
    hto_f hinv_f
    (by
      rw [hto_app _ (roPoset P).one_mem_P]
      ext q; exact ⟨fun h ↦ (ZFSet.mem_sep.mp h).1,
        fun h ↦ ZFSet.mem_sep.mpr ⟨h, e.invEmb.apply_mem_P h⟩⟩)
    (by
      rw [hinv_app _ (roPoset Q).one_mem_P]
      ext p; exact ⟨fun h ↦ (ZFSet.mem_sep.mp h).1,
        fun h ↦ ZFSet.mem_sep.mpr ⟨h, e.toEmb.apply_mem_P h⟩⟩)
    (fun A hA A' hA' hle ↦ by
      rw [hto_app A hA, hto_app A' hA']
      exact roPoset_le.mpr ⟨hfwd_mem A hA, hfwd_mem A' hA', fun q hq ↦
        ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hq).1,
          (roPoset_le.mp hle).2.2 (ZFSet.mem_sep.mp hq).2⟩⟩)
    (fun B hB B' hB' hle ↦ by
      rw [hinv_app B hB, hinv_app B' hB']
      exact roPoset_le.mpr ⟨hbwd_mem B hB, hbwd_mem B' hB', fun p hp ↦
        ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hp).1,
          (roPoset_le.mp hle).2.2 (ZFSet.mem_sep.mp hp).2⟩⟩)
    (fun A hA ↦ by
      rw [hto_app A hA, hinv_app _ (hfwd_mem A hA)]
      ext p; constructor
      · intro hp
        have h1 := (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hp).2).2
        rwa [e.left_inv p (ZFSet.mem_sep.mp hp).1] at h1
      · intro hp
        have hpP := (mem_roCarrier.mp hA).2.1 hp
        exact ZFSet.mem_sep.mpr ⟨hpP, ZFSet.mem_sep.mpr
          ⟨e.toEmb.apply_mem_P hpP, by rwa [e.left_inv p hpP]⟩⟩)
    (fun B hB ↦ by
      rw [hinv_app B hB, hto_app _ (hbwd_mem B hB)]
      ext q; constructor
      · intro hq
        have h1 := (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hq).2).2
        rwa [e.right_inv q (ZFSet.mem_sep.mp hq).1] at h1
      · intro hq
        have hqQ := (mem_roCarrier.mp hB).2.1 hq
        exact ZFSet.mem_sep.mpr ⟨hqQ, ZFSet.mem_sep.mpr
          ⟨e.invEmb.apply_mem_P hqQ, by rwa [e.right_inv q hqQ]⟩⟩)

/-- `roIso` maps `roFilter P G` to `roFilter Q (e.pushFilter G)`. -/
theorem roIso_pushFilter (e : ForcingOrderIso P Q) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) :
    (roIso e).pushFilter (roFilter P G) = roFilter Q (e.pushFilter G) := by
  let bwd (B : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun p ↦ apply e.toEmb.fn p ∈ B) P.P
  have happ : ∀ B ∈ (roPoset Q).P, apply (roIso e).invEmb.fn B = bwd B := by
    intro B hB
    have hmem := pair_apply_mem (isFunction_of_isFunc (roIso e).invEmb.isFunc)
      ((dom_eq_of_isFunc (roIso e).invEmb.isFunc).symm ▸ hB)
    exact (Filling.pair_mem_pairSep.mp hmem).2.2.2
  ext B; constructor
  · rintro ⟨hB, hmem⟩
    obtain ⟨_, q, hqG, hqB⟩ := hmem
    rw [happ B hB] at hqB
    refine ⟨hB, apply e.toEmb.fn q, ⟨e.toEmb.apply_mem_P (hG.subset hqG),
      by rwa [e.left_inv q (hG.subset hqG)]⟩, (ZFSet.mem_sep.mp hqB).2⟩
  · rintro ⟨hB, q, hqF, hqB⟩
    have hqQ := (e.pushFilter_generic hG).subset hqF
    refine ⟨hB, (roIso e).invEmb.apply_mem_P hB, apply e.invEmb.fn q, hqF.2, ?_⟩
    rw [happ B hB]
    exact ZFSet.mem_sep.mpr ⟨e.invEmb.apply_mem_P hqQ, by rwa [e.right_inv q hqQ]⟩

end ForcingOrderIso

/-- Helper: quotient link transported across a family of `ForcingOrderIso`s. -/
theorem readTableTower_of_iso_quot {M : CTM.{u}} {X : ZFSet.{u}}
    (T : ReadTableTower M X)
    (Q : ℕ → ForcingPoset M.carrier)
    (forgetQ : ℕ → ℕ → ZFSet.{u})
    (projQ : ∀ n k, HasProjection (Q n) (Q (n + k)) (forgetQ n k))
    (e : ∀ n, ForcingOrderIso (T.order n) (Q n))
    (hforget_comm : ∀ n k q, q ∈ (Q (n + k)).P →
      apply (forgetQ n k) q =
        apply (e n).toEmb.fn (apply (T.forget n k) (apply (e (n + k)).invEmb.fn q)))
    (n : ℕ) (G : Set ZFSet.{u}) (hG : IsGeneric (Q n) G) (k : ℕ) :
    ∃ f' ∈ (M.extend (Q n) hG).carrier,
      ZFSet.IsFunc (positives (M.extend (Q n) hG).carrier X (zfNat k))
        (quotientCarrier (Q n) (Q (n + k)) (forgetQ n k) G) f' ∧
      ∀ A ∈ positives (M.extend (Q n) hG).carrier X (zfNat k),
        ∀ B ∈ positives (M.extend (Q n) hG).carrier X (zfNat k),
          (quotientPoset (Q n) (Q (n + k)) (forgetQ n k) (projQ n k) hG).Compat
            (apply f' A) (apply f' B) →
          Positive (M.extend (Q n) hG).carrier X (zfNat k) (A ∩ B) := by
  let G₀ : Set ZFSet.{u} := (e n).toEmb.preimage G
  have hG₀ : IsGeneric (T.order n) G₀ := (e n).toEmb.preimage_isGeneric hG
  have hCE : (M.extend (T.order n) hG₀).carrier = (M.extend (Q n) hG).carrier :=
    (e n).extend_preimage_eq hG
  obtain ⟨f, hfm, hff, hcompat⟩ := T.quotient n G₀ hG₀ k
  have hPos_eq : positives (M.extend (Q n) hG).carrier X (zfNat k) =
      positives (M.extend (T.order n) hG₀).carrier X (zfNat k) := by
    have aux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
        W₁ = W₂ → positives W₁ X (zfNat k) = positives W₂ X (zfNat k) := by
      rintro _ _ _ _ rfl; rfl
    exact aux hCE.symm
  let P_set := positives (M.extend (Q n) hG).carrier X (zfNat k)
  let Q_set := quotientCarrier (Q n) (Q (n + k)) (forgetQ n k) G
  let f' := ZFSet.pairSep (fun A q ↦ q = apply (e (n + k)).toEmb.fn (apply f A)) P_set Q_set
  have hq_mem : ∀ A ∈ P_set, apply (e (n + k)).toEmb.fn (apply f A) ∈ Q_set := fun A hA ↦ by
    have hA' : A ∈ positives (M.extend (T.order n) hG₀).carrier X (zfNat k) := hPos_eq ▸ hA
    obtain ⟨htP, htfG⟩ := (mem_quotientCarrier (hπ := T.proj n k) hG₀).mp
      (apply_mem_codomain hff hA')
    refine (mem_quotientCarrier (hπ := projQ n k) hG).mpr
      ⟨(e (n + k)).toEmb.apply_mem_P htP, ?_⟩
    rw [hforget_comm n k _ ((e (n + k)).toEmb.apply_mem_P htP),
      (e (n + k)).left_inv (apply f A) htP]
    exact htfG.2
  have hP_m : P_set ∈ (M.extend (Q n) hG).carrier :=
    positives_mem (subset_genericExtension (Q n) hG.one_mem T.X_mem)
      (TransitiveModel.trans (M := (M.extend (Q n) hG).carrier) omega_mem (zfNat_mem_omega k))
  have hQ_m : Q_set ∈ (M.extend (Q n) hG).carrier := by
    have _ : genericSet (Q n) G ∈ (M.extend (Q n) hG).carrier :=
      genericSet_mem_genericExtension (Q n) hG.toIsFilter
    have _ : (Q (n + k)).P ∈ (M.extend (Q n) hG).carrier :=
      subset_genericExtension (Q n) hG.one_mem (Q (n + k)).P_mem
    have _ : forgetQ n k ∈ (M.extend (Q n) hG).carrier :=
      subset_genericExtension (Q n) hG.one_mem (projQ n k).mem
    exact sep_mem_of_definable (by zfdef)
      (subset_genericExtension (Q n) hG.one_mem (Q (n + k)).P_mem)
  have hf'_m : f' ∈ (M.extend (Q n) hG).carrier := by
    have _ : (e (n + k)).toEmb.fn ∈ (M.extend (Q n) hG).carrier :=
      subset_genericExtension (Q n) hG.one_mem (e (n + k)).toEmb.fn_mem
    have _ : f ∈ (M.extend (Q n) hG).carrier := hCE ▸ hfm
    exact pairSep_mem (by zfdef [def_app, app_mem]) hP_m hQ_m
  have hf'_f : ZFSet.IsFunc P_set Q_set f' :=
    ⟨Filling.pairSep_subset, fun A hA ↦
      ⟨apply (e (n + k)).toEmb.fn (apply f A),
       Filling.pair_mem_pairSep.mpr ⟨hA, hq_mem A hA, rfl⟩,
       fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
  refine ⟨f', hf'_m, hf'_f, fun A hA B hB ⟨w, hw, hwA, hwB⟩ ↦ ?_⟩
  have hA' : A ∈ positives (M.extend (T.order n) hG₀).carrier X (zfNat k) := hPos_eq ▸ hA
  have hB' : B ∈ positives (M.extend (T.order n) hG₀).carrier X (zfNat k) := hPos_eq ▸ hB
  have hfA : apply f' A = apply (e (n + k)).toEmb.fn (apply f A) :=
    apply_eq_of_mem (isFunction_of_isFunc hf'_f)
      (Filling.pair_mem_pairSep.mpr ⟨hA, hq_mem A hA, rfl⟩)
  have hfB : apply f' B = apply (e (n + k)).toEmb.fn (apply f B) :=
    apply_eq_of_mem (isFunction_of_isFunc hf'_f)
      (Filling.pair_mem_pairSep.mpr ⟨hB, hq_mem B hB, rfl⟩)
  obtain ⟨hwQ, hwfG⟩ := (mem_quotientCarrier (hπ := projQ n k) hG).mp hw
  have hw'_mem : apply (e (n + k)).invEmb.fn w ∈
      quotientCarrier (T.order n) (T.order (n + k)) (T.forget n k) G₀ := by
    refine (mem_quotientCarrier (hπ := T.proj n k) hG₀).mpr
      ⟨(e (n + k)).invEmb.apply_mem_P hwQ,
        apply_mem_codomain (T.proj n k).func ((e (n + k)).invEmb.apply_mem_P hwQ), ?_⟩
    rwa [← hforget_comm n k w hwQ]
  have hwA' : (Q (n + k)).Le w (apply (e (n + k)).toEmb.fn (apply f A)) :=
    hfA ▸ ((quotientPoset_le (hπ := projQ n k) hG).mp hwA).1
  have hwB' : (Q (n + k)).Le w (apply (e (n + k)).toEmb.fn (apply f B)) :=
    hfB ▸ ((quotientPoset_le (hπ := projQ n k) hG).mp hwB).1
  have hA_mem_q := apply_mem_codomain hff hA'
  have hB_mem_q := apply_mem_codomain hff hB'
  have hA_p := ((mem_quotientCarrier (hπ := T.proj n k) hG₀).mp hA_mem_q).1
  have hB_p := ((mem_quotientCarrier (hπ := T.proj n k) hG₀).mp hB_mem_q).1
  have hpos' := hcompat A hA' B hB'
    ⟨apply (e (n + k)).invEmb.fn w, hw'_mem,
      (quotientPoset_le (hπ := T.proj n k) hG₀).mpr ⟨by
        have h := (e (n + k)).invEmb.mono w hwQ _ ((e (n + k)).toEmb.apply_mem_P hA_p) hwA'
        rwa [(e (n + k)).left_inv _ hA_p] at h,
        hw'_mem, hA_mem_q⟩,
      (quotientPoset_le (hπ := T.proj n k) hG₀).mpr ⟨by
        have h := (e (n + k)).invEmb.mono w hwQ _ ((e (n + k)).toEmb.apply_mem_P hB_p) hwB'
        rwa [(e (n + k)).left_inv _ hB_p] at h,
        hw'_mem, hB_mem_q⟩⟩
  have aux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → Positive W₁ X (zfNat k) (A ∩ B) → Positive W₂ X (zfNat k) (A ∩ B) := by
    rintro _ _ _ _ rfl; exact id
  exact aux hCE hpos'

set_option linter.longDeclaration false in
/-- Transport a `ReadTableTower M X` along a family of `ForcingOrderIso`s
onto any target poset tower `(Q, forgetQ, projQ)` with commuting projections. -/
@[nolint defsWithUnderscore]
def ForcingOrderIso.readTableTower_of_iso {M : CTM.{u}} {X : ZFSet.{u}}
    (T : ReadTableTower M X)
    (Q : ℕ → ForcingPoset M.carrier)
    (forgetQ : ℕ → ℕ → ZFSet.{u})
    (projQ : ∀ n k, HasProjection (Q n) (Q (n + k)) (forgetQ n k))
    (e : ∀ n, ForcingOrderIso (T.order n) (Q n))
    (hforget_comm : ∀ n k q, q ∈ (Q (n + k)).P →
      apply (forgetQ n k) q =
        apply (e n).toEmb.fn (apply (T.forget n k) (apply (e (n + k)).invEmb.fn q))) :
    ReadTableTower M X :=
  have hproj_eq : ∀ n k {H : Set ZFSet.{u}}, IsGeneric (Q (n + k)) H →
      projImage (T.order n) (T.forget n k) ((e (n + k)).toEmb.preimage H) =
        (e n).toEmb.preimage (projImage (Q n) (forgetQ n k) H) := by
    intro n k H hH
    ext p; constructor
    · rintro ⟨hp, t, ⟨htP, htH⟩, hle⟩
      refine ⟨hp, (e n).toEmb.apply_mem_P hp, apply (e (n + k)).toEmb.fn t, htH, ?_⟩
      rw [hforget_comm n k _ ((e (n + k)).toEmb.apply_mem_P htP),
        (e (n + k)).left_inv t htP]
      exact (e n).toEmb.mono _ (apply_mem_codomain (T.proj n k).func htP) p hp hle
    · rintro ⟨hp, _, q, hqH, hle⟩
      have hqQ := hH.subset hqH
      refine ⟨hp, apply (e (n + k)).invEmb.fn q,
        ⟨(e (n + k)).invEmb.apply_mem_P hqQ, by rwa [(e (n + k)).right_inv q hqQ]⟩, ?_⟩
      rw [hforget_comm n k q hqQ] at hle
      have h := (e n).invEmb.mono _
        ((e n).toEmb.apply_mem_P
          (apply_mem_codomain (T.proj n k).func ((e (n + k)).invEmb.apply_mem_P hqQ)))
        _ ((e n).toEmb.apply_mem_P hp) hle
      rwa [(e n).left_inv _ (apply_mem_codomain (T.proj n k).func
            ((e (n + k)).invEmb.apply_mem_P hqQ)),
          (e n).left_inv p hp] at h
  have hproj_eq_zero : ∀ n {H : Set ZFSet.{u}}, IsGeneric (Q n) H →
      projImage (T.order 0) (T.forget 0 n) ((e n).toEmb.preimage H) =
        (e 0).toEmb.preimage (projImage (Q 0) (forgetQ 0 n) H) := by
    intro n H hH
    have haux : ∀ m, m = 0 + n → ∀ hHm : IsGeneric (Q m) H,
        projImage (T.order 0) (T.forget 0 n) ((e m).toEmb.preimage H) =
          (e 0).toEmb.preimage (projImage (Q 0) (forgetQ 0 n) H) := by
      rintro _ rfl hHm; exact hproj_eq 0 n hHm
    exact haux n (Nat.zero_add n).symm hH
  { order := Q
    forget := forgetQ
    ccc := fun n ↦ (e n).hasCCC (T.ccc n)
    proj := projQ
    quotient := readTableTower_of_iso_quot T Q forgetQ projQ e hforget_comm
    embed := fun n k q ↦ apply (e (n + k)).toEmb.fn (T.embed n k (apply (e n).invEmb.fn q))
    embed_mem := fun n k q hq ↦ (e (n + k)).toEmb.apply_mem_P
      (T.embed_mem n k _ ((e n).invEmb.apply_mem_P hq))
    embed_mono := fun n k p q hle ↦ (e (n + k)).toEmb.mono _
      (T.embed_mem n k _ ((e n).invEmb.apply_mem_P hle.mem_left)) _
      (T.embed_mem n k _ ((e n).invEmb.apply_mem_P hle.mem_right))
      (T.embed_mono n k _ _ ((e n).invEmb.mono p hle.mem_left q hle.mem_right hle))
    embed_def := fun n k ↦ by
      have _ := (Q n).P_mem; have _ := (e n).invEmb.fn_mem
      have _ := (e (n + k)).toEmb.fn_mem; have hed := T.embed_def n k
      have h : Definable2 M.carrier fun q r ↦ q ∈ (Q n).P ∧
          ∃ a ∈ M.carrier, a = apply (e n).invEmb.fn q ∧
          ∃ b ∈ M.carrier, (a ∈ (T.order n).P ∧ b = T.embed n k a) ∧
          r = apply (e (n + k)).toEmb.fn b := by
        zfdef [def_app, app_mem, hed]
      exact h.of_iff fun ρ _ ↦ and_congr_right fun hq ↦
        ⟨fun ⟨_, _, ha, _, _, ⟨_, hb⟩, hr⟩ ↦ by subst ha; subst hb; exact hr,
         fun hr ↦ ⟨apply (e n).invEmb.fn (ρ 0),
           trans (T.order n).P_mem ((e n).invEmb.apply_mem_P hq), rfl,
           T.embed n k (apply (e n).invEmb.fn (ρ 0)),
           trans (T.order (n + k)).P_mem (T.embed_mem n k _ ((e n).invEmb.apply_mem_P hq)),
           ⟨(e n).invEmb.apply_mem_P hq, rfl⟩, hr⟩⟩
    embed_add := fun n k r q hq ↦ by
      have ht := T.embed_mem n k _ ((e n).invEmb.apply_mem_P hq)
      rw [(e (n + k)).left_inv _ ht, ← T.embed_add n k r _ ((e n).invEmb.apply_mem_P hq)]
      have hcast : ∀ {a b : ℕ} (h : a = b) (x : ZFSet.{u}),
          apply (e a).toEmb.fn x = apply (e b).toEmb.fn x := by
        rintro _ _ rfl _; rfl
      exact hcast (Nat.add_assoc n k r).symm _
    forget_embed := fun n k q hq ↦ by
      have ht := T.embed_mem n k _ ((e n).invEmb.apply_mem_P hq)
      rw [hforget_comm n k _ ((e (n + k)).toEmb.apply_mem_P ht),
        (e (n + k)).left_inv _ ht,
        T.forget_embed n k _ ((e n).invEmb.apply_mem_P hq),
        (e n).right_inv q hq]
    pull_cone := fun n k b q hb hq hle ↦ by
      rw [hforget_comm n k b hb] at hle
      have h1 := (e n).invEmb.mono _
        ((e n).toEmb.apply_mem_P
          (apply_mem_codomain (T.proj n k).func ((e (n + k)).invEmb.apply_mem_P hb))) q hq hle
      rw [(e n).left_inv _ (apply_mem_codomain (T.proj n k).func
        ((e (n + k)).invEmb.apply_mem_P hb))] at h1
      have h2 := T.pull_cone n k _ _ ((e (n + k)).invEmb.apply_mem_P hb)
        ((e n).invEmb.apply_mem_P hq) h1
      have h3 := (e (n + k)).toEmb.mono _ ((e (n + k)).invEmb.apply_mem_P hb) _
        (T.embed_mem n k _ ((e n).invEmb.apply_mem_P hq)) h2
      rwa [(e (n + k)).right_inv b hb] at h3
    X_mem := T.X_mem
    X_sub_cantor := T.X_sub_cantor
    z_name := fun n ↦ (e n).toEmb.mapName (T.z_name n)
    z_isName := fun n ↦
      ⟨(e n).toEmb.mapName_mem (T.z_isName n).mem,
       (e n).toEmb.isName_mapName (T.z_isName n).isName⟩
    z_mem_tuples := fun n G hG ↦ by
      rw [(e n).toEmb.val_mapName (T.z_isName n).isName]
      have aux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → ∀ {z}, z ∈ tuples W₁ (cantorRealsIn W₁) (zfNat n) →
            z ∈ tuples W₂ (cantorRealsIn W₂) (zfNat n) := by
        rintro _ _ _ _ rfl _ h; exact h
      exact aux ((e n).extend_preimage_eq hG)
        (T.z_mem_tuples n _ ((e n).toEmb.preimage_isGeneric hG))
    z_dropLast := fun n k G hG ↦ by
      rw [(e (n + k)).toEmb.val_mapName (T.z_isName (n + k)).isName,
        (e n).toEmb.val_mapName (T.z_isName n).isName,
        T.z_dropLast n k _ ((e (n + k)).toEmb.preimage_isGeneric hG),
        hproj_eq n k hG]
    code_nonpos_false := fun n k G₀ hG₀ C B hCm hev hnp G₁ hG₁ hproj ↦ by
      have hG₀' := (e n).toEmb.preimage_isGeneric hG₀
      have hG₁' := (e (n + k)).toEmb.preimage_isGeneric hG₁
      have hCE₀ := (e n).extend_preimage_eq hG₀
      have hCE₁ := (e (n + k)).extend_preimage_eq hG₁
      have aux_ev : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → HasEval W₁ X (zfNat k) C B → HasEval W₂ X (zfNat k) C B := by
        rintro _ _ _ _ rfl h; exact h
      have aux_np : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → ¬ Positive W₁ X (zfNat k) B → ¬ Positive W₂ X (zfNat k) B := by
        rintro _ _ _ _ rfl h; exact h
      have aux_ec : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → ∀ {z}, evalCodeOn W₁ k C z → evalCodeOn W₂ k C z := by
        rintro _ _ _ _ rfl _ h; exact h
      intro hec
      rw [(e (n + k)).toEmb.val_mapName (T.z_isName (n + k)).isName] at hec
      exact T.code_nonpos_false n k _ hG₀' C B (hCE₀.symm ▸ hCm)
        (aux_ev hCE₀.symm hev) (aux_np hCE₀.symm hnp) _ hG₁'
        ((hproj_eq n k hG₁).trans (congrArg (e n).toEmb.preimage hproj))
        (aux_ec hCE₁.symm hec)
    code_pos_mem_quotient := fun n k G₀ hG₀ C B hCm hev hpos ↦ by
      have hG₀' := (e n).toEmb.preimage_isGeneric hG₀
      have hCE₀ := (e n).extend_preimage_eq hG₀
      have aux_ev : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → HasEval W₁ X (zfNat k) C B → HasEval W₂ X (zfNat k) C B := by
        rintro _ _ _ _ rfl h; exact h
      have aux_p : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → Positive W₁ X (zfNat k) B → Positive W₂ X (zfNat k) B := by
        rintro _ _ _ _ rfl h; exact h
      have aux_ec : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → ∀ {z}, evalCodeOn W₁ k C z → evalCodeOn W₂ k C z := by
        rintro _ _ _ _ rfl _ h; exact h
      obtain ⟨r, hrQ, hhit⟩ := T.code_pos_mem_quotient n k _ hG₀' C B (hCE₀.symm ▸ hCm)
        (aux_ev hCE₀.symm hev) (aux_p hCE₀.symm hpos)
      obtain ⟨hrP, hrfG⟩ := (mem_quotientCarrier (hπ := T.proj n k) hG₀').mp hrQ
      refine ⟨apply (e (n + k)).toEmb.fn r,
        (mem_quotientCarrier (hπ := projQ n k) hG₀).mpr
          ⟨(e (n + k)).toEmb.apply_mem_P hrP, by
            rw [hforget_comm n k _ ((e (n + k)).toEmb.apply_mem_P hrP),
              (e (n + k)).left_inv r hrP]
            exact hrfG.2⟩,
        fun G₁ hG₁ hrG₁ hproj ↦ ?_⟩
      have hG₁' := (e (n + k)).toEmb.preimage_isGeneric hG₁
      have hCE₁ := (e (n + k)).extend_preimage_eq hG₁
      have hec := hhit _ hG₁' ⟨hrP, hrG₁⟩
        ((hproj_eq n k hG₁).trans (congrArg (e n).toEmb.preimage hproj))
      rw [(e (n + k)).toEmb.val_mapName (T.z_isName (n + k)).isName]
      exact aux_ec hCE₁ hec
    forget_add_zero := fun m q hq ↦ by
      rw [hforget_comm m 0 q hq,
        T.forget_add_zero m _ ((e (m + 0)).invEmb.apply_mem_P hq)]
      exact (e m).right_inv q hq
    forget_comp := fun m n k q hq ↦ by
      have hq' : q ∈ (Q (m + n + k)).P := (Nat.add_assoc m n k).symm ▸ hq
      have ht := (e (m + (n + k))).invEmb.apply_mem_P hq
      have ht' : apply (e (m + n + k)).invEmb.fn q ∈ (T.order (m + n + k)).P :=
        (e (m + n + k)).invEmb.apply_mem_P hq'
      have h1 := hforget_comm (m + n) k q hq'
      have h2 := apply_mem_codomain (T.proj (m + n) k).func ht'
      have h3 := hforget_comm m n _ ((e (m + n)).toEmb.apply_mem_P h2)
      rw [hforget_comm m (n + k) q hq, T.forget_comp m n k _ ht, h1, h3,
        (e (m + n)).left_inv _ h2]
      have hcast : ∀ {a b : ℕ} (h : a = b),
          apply (e a).invEmb.fn q = apply (e b).invEmb.fn q := by
        rintro _ _ rfl; rfl
      rw [hcast (Nat.add_assoc m n k).symm]
    read_cond := fun n hn q hq G₀ hG₀ ↦ by
      have hG₀' := (e 0).toEmb.preimage_isGeneric hG₀
      have hCE₀ := (e 0).extend_preimage_eq hG₀
      obtain ⟨C, hCm, hCsub, hCev, hiff⟩ :=
        T.read_cond n hn (apply (e n).invEmb.fn q) ((e n).invEmb.apply_mem_P hq) _ hG₀'
      have haux_ev : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → (∃ A ∈ W₁, HasEval W₁ (cantorRealsIn W₁) (zfNat n) C A) →
          (∃ A ∈ W₂, HasEval W₂ (cantorRealsIn W₂) (zfNat n) C A) := by
        rintro _ _ _ _ rfl h; exact h
      refine ⟨C, hCE₀ ▸ hCm, hCsub, haux_ev hCE₀ hCev, fun G hG hproj ↦ ?_⟩
      have hG' := (e n).toEmb.preimage_isGeneric hG
      have hCE := (e n).extend_preimage_eq hG
      have hmem_iff : q ∈ G ↔ apply (e n).invEmb.fn q ∈ (e n).toEmb.preimage G :=
        ⟨fun h ↦ ⟨(e n).invEmb.apply_mem_P hq, by rwa [(e n).right_inv q hq]⟩,
         fun ⟨_, h⟩ ↦ by rwa [(e n).right_inv q hq] at h⟩
      have haux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → ∀ {z}, evalCodeOn W₁ n C z ↔ evalCodeOn W₂ n C z := by
        rintro _ _ _ _ rfl _; exact Iff.rfl
      rw [hmem_iff, hiff _ hG' ((hproj_eq_zero n hG).trans (congrArg (e 0).toEmb.preimage hproj)),
        (e n).toEmb.val_mapName (T.z_isName n).isName]
      exact haux hCE
    read_tab := fun n hn G₀ hG₀ ↦ by
      have hG₀' := (e 0).toEmb.preimage_isGeneric hG₀
      have hCE₀ := (e 0).extend_preimage_eq hG₀
      obtain ⟨f, hfm, hff, hfev, hfiff⟩ := T.read_tab n hn _ hG₀'
      let R_set := powersetIn (M.extend (Q 0) hG₀).carrier (codeBase (zfNat n))
      have hR_eq : R_set = powersetIn (M.extend (T.order 0) hG₀').carrier (codeBase (zfNat n)) := by
        have aux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
            W₁ = W₂ → powersetIn W₁ (codeBase (zfNat n)) =
              powersetIn W₂ (codeBase (zfNat n)) := by
          rintro _ _ _ _ rfl; rfl
        exact aux hCE₀.symm
      let f' := ZFSet.pairSep (fun q C ↦ C = apply f (apply (e n).invEmb.fn q)) (Q n).P R_set
      have hR_m : R_set ∈ (M.extend (Q 0) hG₀).carrier :=
        powersetIn_mem (codeBase_mem (TransitiveModel.trans (M := (M.extend (Q 0) hG₀).carrier)
          omega_mem (zfNat_mem_omega n)))
      have hf'_m : f' ∈ (M.extend (Q 0) hG₀).carrier := by
        have _ : (e n).invEmb.fn ∈ (M.extend (Q 0) hG₀).carrier :=
          subset_genericExtension (Q 0) hG₀.one_mem (e n).invEmb.fn_mem
        have _ : f ∈ (M.extend (Q 0) hG₀).carrier := hCE₀ ▸ hfm
        exact pairSep_mem (by zfdef [def_app, app_mem])
          (subset_genericExtension (Q 0) hG₀.one_mem (Q n).P_mem) hR_m
      have hf'_f : ZFSet.IsFunc (Q n).P R_set f' :=
        ⟨Filling.pairSep_subset, fun q hq ↦
          ⟨apply f (apply (e n).invEmb.fn q),
           Filling.pair_mem_pairSep.mpr ⟨hq,
             hR_eq ▸ apply_mem_codomain hff ((e n).invEmb.apply_mem_P hq), rfl⟩,
           fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
      have hf'_app : ∀ q ∈ (Q n).P, apply f' q = apply f (apply (e n).invEmb.fn q) := fun q hq ↦
        apply_eq_of_mem (isFunction_of_isFunc hf'_f)
          (Filling.pair_mem_pairSep.mpr ⟨hq,
            hR_eq ▸ apply_mem_codomain hff ((e n).invEmb.apply_mem_P hq), rfl⟩)
      have haux_ev : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → ∀ {C}, (∃ A ∈ W₁, HasEval W₁ (cantorRealsIn W₁) (zfNat n) C A) →
          (∃ A ∈ W₂, HasEval W₂ (cantorRealsIn W₂) (zfNat n) C A) := by
        rintro _ _ _ _ rfl _ h; exact h
      refine ⟨f', hf'_m, hf'_f, fun q hq ↦ by
        rw [hf'_app q hq]
        exact haux_ev hCE₀ (hfev _ ((e n).invEmb.apply_mem_P hq)),
        fun G hG hproj q hq ↦ ?_⟩
      have hG' := (e n).toEmb.preimage_isGeneric hG
      have hCE := (e n).extend_preimage_eq hG
      have hmem_iff : q ∈ G ↔ apply (e n).invEmb.fn q ∈ (e n).toEmb.preimage G :=
        ⟨fun h ↦ ⟨(e n).invEmb.apply_mem_P hq, by rwa [(e n).right_inv q hq]⟩,
         fun ⟨_, h⟩ ↦ by rwa [(e n).right_inv q hq] at h⟩
      have haux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → ∀ {C z}, evalCodeOn W₁ n C z ↔ evalCodeOn W₂ n C z := by
        rintro _ _ _ _ rfl _ _; exact Iff.rfl
      rw [hmem_iff, hf'_app q hq,
        hfiff _ hG' ((hproj_eq_zero n hG).trans (congrArg (e 0).toEmb.preimage hproj))
          _ ((e n).invEmb.apply_mem_P hq),
        (e n).toEmb.val_mapName (T.z_isName n).isName]
      exact haux hCE }

end TopologyByExample.Forcing.CaptureWideModels
