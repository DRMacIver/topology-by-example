/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.RemapSucc
public import TopologyByExample.Forcing.CaptureWideModels.WideStepFan
public import TopologyByExample.Forcing.CaptureIteration.Formula
public import TopologyByExample.Forcing.RandomGuess.Basic

/-!
# Generic-extension evaluation maps and fiber-antichain truth lemmas

Shared helpers used by all three `RemapStageData` successor transitions
(`RemapStepTree`, `RemapStepFan`, and `RemapStepBorel`):

1. `generic_sub_mem_ext`: for any `P : ForcingPoset M.carrier` and
   `P`-generic `G`, `ZFSet.sep (· ∈ G) P.P ∈ (M.extend _ (normFilter_generic hG)).carrier`.
2. `val_map_mem_ext`: for any `M.carrier`-function `X` mapping `E_dom ∈ M.carrier`
   to `normPoset P`-names, the graph `e ↦ val G' (apply X e)` lies in
   `(M.extend _ (normFilter_generic hG)).carrier`.
3. `exists_disjoint_fiber_force`: given a maximal antichain `𝒜` of `I₀'`
   such that no `d ∈ 𝒜` with `δ ∉ dom d.2` lies in `G₀`, any condition
   `q ∈ Q₀.P` incompatible with every `val G₀' (apply X (apply u δ))` coming
   from `𝒜` produces a condition `(a, u₀) ∈ G₀` such that
   `(a, insert (pair δ e_q) u₀)` is incompatible with every `d ∈ 𝒜` (giving
   an immediate contradiction with maximality of `𝒜`!).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureFormula
open CaptureIteration CaptureIteration.Plan CaptureTheta

/-! ### 1. First-order definability of `normElem` -/

/-- First-order definability of `x = normElem one p` inside `M.carrier`. -/
theorem def_normElem_eq_rf {M : CTM.{u}} (one : ZFSet.{u}) (hone : one ∈ M.carrier) :
    Definable2 M.carrier fun x p ↦ x = normElem one p := by
  have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hsing : Definable2 M.carrier fun x p ↦ ∀ z ∈ M.carrier, z ∈ x ↔ z = p := by zfdef
  have hd : Definable2 M.carrier fun x p ↦
      (p = one ∧ x = ∅) ∨ (p ≠ one ∧ ∀ z ∈ M.carrier, z ∈ x ↔ z = p) := by zfdef [hsing]
  exact hd.of_iff fun ρ hρ ↦ by
    have hs_iff : (∀ z ∈ M.carrier, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ M.carrier
        · rw [ZFSet.mem_singleton]; exact h z hz
        · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
            fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
      · intro he z _; rw [he, ZFSet.mem_singleton]
    change (_ ∨ _) ↔ ρ 0 = normElem one (ρ 1)
    unfold normElem
    by_cases h1 : ρ 1 = one
    · simp [h1]
    · simp [h1, hs_iff]

/-! ### 2. `G` and `e ↦ val G' (apply X e)` lie in `M[G']` -/

/-- Canonical `normPoset P`-name for `ZFSet.sep (· ∈ G) P.P`. -/
def dotGenSub {M : CTM.{u}} (P : ForcingPoset M.carrier) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ p ∈ P.P, z = ZFSet.pair (check ∅ p) (normElem P.one p))
    (ZFSet.prod (RandomGuess.checks ∅ P.P) (normPoset P).P)

/-- `dotGenSub P` is a valid `normPoset P`-name in `M.carrier`. -/
theorem dotGenSub_name {M : CTM.{u}} (P : ForcingPoset M.carrier) :
    Name (normPoset P) (dotGenSub P) := by
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have _ := P.P_mem; have _ := (normPoset P).P_mem
  have hck : Definable2 M.carrier fun c p ↦ c = check ∅ p :=
    ((definable2_check (M := M.carrier) h0m).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hne := def_normElem_eq_rf P.one P.one_mem
  refine ⟨sep_mem_of_definable (by
    have h : Definable1 M.carrier fun z ↦
        ∃ p ∈ P.P, ∃ c ∈ RandomGuess.checks ∅ P.P, c = check ∅ p ∧
          ∃ q ∈ (normPoset P).P, q = normElem P.one p ∧ z = ZFSet.pair c q := by
      have _ := RandomGuess.checks_mem h0m P.P_mem
      zfdef [hck, hne]
    exact h.of_iff fun _ _ ↦ exists_congr fun p ↦ and_congr_right fun hp ↦
      ⟨fun ⟨_, _, hc, _, _, hq, hz⟩ ↦ by rwa [← hc, ← hq],
       fun hz ↦ ⟨check ∅ p, RandomGuess.mem_checks.mpr ⟨p, hp, rfl⟩, rfl,
         normElem P.one p, mem_normDom.mpr ⟨p, hp, rfl⟩, rfl, hz⟩⟩)
    (prod_mem (RandomGuess.checks_mem h0m P.P_mem) (normPoset P).P_mem),
    isName_iff.mpr fun z hz ↦ by
      obtain ⟨_, p, hp, rfl⟩ := ZFSet.mem_sep.mp hz
      exact ⟨check ∅ p, normElem P.one p, rfl,
        mem_normDom.mpr ⟨p, hp, rfl⟩,
        isName_check (normPoset_one P ▸ (normPoset P).one_mem_P) p⟩⟩

/-- Valuation of `dotGenSub P` in `normFilter P G` equals `ZFSet.sep (· ∈ G) P.P`. -/
theorem val_dotGenSub {M : CTM.{u}} (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    val (normFilter P G) (dotGenSub P) = ZFSet.sep (fun p ↦ p ∈ G) P.P := by
  have h0G : (∅ : ZFSet.{u}) ∈ normFilter P G :=
    (normPoset_one P) ▸ (normFilter_generic hG).one_mem
  ext p; rw [ZFSet.mem_sep, mem_val]
  constructor
  · rintro ⟨σ, q, hmem, hqG, heq⟩
    obtain ⟨_, p', hp', hpq⟩ := ZFSet.mem_sep.mp hmem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    rw [val_check h0G p'] at heq; subst heq
    obtain ⟨p'', hp''G, hp''eq⟩ := hqG
    exact ⟨hp', normElem_inj hp''eq ▸ hp''G⟩
  · rintro ⟨hp, hpG⟩
    exact ⟨check ∅ p, normElem P.one p,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨RandomGuess.mem_checks.mpr ⟨p, hp, rfl⟩, mem_normDom.mpr ⟨p, hp, rfl⟩⟩, p, hp, rfl⟩,
      ⟨p, hpG, rfl⟩, val_check h0G p⟩

/-- The subset `sep (· ∈ G) P.P` belongs to `M[normFilter P G]`. -/
theorem generic_sub_mem_ext {M : CTM.{u}} (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    ZFSet.sep (fun p ↦ p ∈ G) P.P ∈ (M.extend _ (normFilter_generic hG)).carrier := by
  rw [← val_dotGenSub P hG]
  exact ⟨dotGenSub P, (dotGenSub_name P).mem, (dotGenSub_name P).isName, rfl⟩

/-- Returns an internal function `g ∈ M[normFilter P G]` mapping every
`e ∈ E_dom` to `val (normFilter P G) (apply X e)`. -/
theorem exists_val_map_in_ext {M : CTM.{u}} (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {E_dom X : ZFSet.{u}} (hEm : E_dom ∈ M.carrier) (hXm : X ∈ M.carrier)
    (hXname : ∀ e ∈ E_dom, Name (normPoset P) (apply X e)) :
    ∃ g ∈ (M.extend _ (normFilter_generic hG)).carrier,
      IsFunction g ∧
      ∀ e ∈ E_dom, ZFSet.pair e (val (normFilter P G) (apply X e)) ∈ g := by
  have hG' := normFilter_generic hG
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have h0G : (∅ : ZFSet.{u}) ∈ normFilter P G := (normPoset_one P) ▸ hG'.one_mem
  have h1m : (normPoset P).one ∈ M.carrier := (normPoset P).one_mem
  have h1P : (normPoset P).one ∈ (normPoset P).P := (normPoset P).one_mem_P
  have h1G : (normPoset P).one ∈ normFilter P G := hG'.one_mem
  let pairName (e : ZFSet.{u}) : ZFSet.{u} :=
    opairName (normPoset P).one (check ∅ e) (apply X e)
  have hpn_m : ∀ e ∈ E_dom, pairName e ∈ M.carrier := fun e he ↦
    opairName_mem h1m (check_mem h0m (TransitiveModel.trans hEm he)) (hXname e he).mem
  have hpn_def : Definable2 M.carrier fun e y ↦ e ∈ E_dom ∧ y = pairName e := by
    have hck : Definable2 M.carrier fun c x ↦ c = check ∅ x :=
      ((definable2_check (M := M.carrier) h0m).reindex
        (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    have hop := definable3_opairName (M := M.carrier) h1m
    have h : Definable2 M.carrier fun e y ↦
        e ∈ E_dom ∧ ∃ c ∈ M.carrier, c = check ∅ e ∧
          ∃ a ∈ M.carrier, a = apply X e ∧ y = opairName (normPoset P).one c a := by
      zfdef [hck, def_app, app_mem, hop]
    exact h.of_iff fun ρ hρ ↦ and_congr_right fun he ↦
      ⟨fun ⟨_, _, hc, _, _, ha, hy⟩ ↦ by rw [hc, ha] at hy; exact hy,
       fun hy ↦ ⟨check ∅ (ρ 0), check_mem h0m (hρ 0), rfl,
         apply X (ρ 0), apply_mem hXm (hρ 0), rfl, hy⟩⟩
  obtain ⟨img, himg_m, himg_iff⟩ :=
    replacement_of_definable hpn_def hEm fun e he ↦
      ⟨pairName e, ⟨hpn_m e he, he, rfl⟩, fun y ⟨_, _, hy⟩ ↦ hy⟩
  have himg_char : ∀ y, y ∈ img ↔ ∃ e ∈ E_dom, y = pairName e := fun y ↦ by
    rw [himg_iff]
    exact ⟨fun ⟨_, e, he, _, hy⟩ ↦ ⟨e, he, hy⟩,
      fun ⟨e, he, hy⟩ ↦ ⟨hy ▸ hpn_m e he, e, he, he, hy⟩⟩
  let nm := ZFSet.prod img {(normPoset P).one}
  have hnm_m : nm ∈ M.carrier := prod_mem himg_m (singleton_mem h1m)
  have hnm_name : IsName (normPoset P).P nm := isName_iff.mpr fun z hz ↦ by
    obtain ⟨σ, hσ, q, hq, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨e, he, rfl⟩ := (himg_char σ).mp hσ
    rw [ZFSet.mem_singleton.mp hq]
    exact ⟨pairName e, (normPoset P).one, rfl, h1P,
      isName_opairName h1P (isName_check (normPoset_one P ▸ h1P) e) (hXname e he).isName⟩
  refine ⟨val (normFilter P G) nm, ⟨nm, hnm_m, hnm_name, rfl⟩, ?_, ?_⟩
  · refine ⟨fun z hz ↦ ?_, fun x y₁ y₂ h1 h2 ↦ ?_⟩
    · obtain ⟨σ, q, hsq, _, rfl⟩ := mem_val.mp hz
      obtain ⟨hσ, _⟩ := ZFSet.pair_mem_prod.mp hsq
      obtain ⟨e, _, rfl⟩ := (himg_char σ).mp hσ
      rw [val_opairName h1G, val_check h0G e]
      exact ⟨e, val (normFilter P G) (apply X e), rfl⟩
    · obtain ⟨σ₁, _, hsq₁, _, he₁⟩ := mem_val.mp h1
      obtain ⟨σ₂, _, hsq₂, _, he₂⟩ := mem_val.mp h2
      obtain ⟨e₁, _, rfl⟩ := (himg_char σ₁).mp (ZFSet.pair_mem_prod.mp hsq₁).1
      obtain ⟨e₂, _, rfl⟩ := (himg_char σ₂).mp (ZFSet.pair_mem_prod.mp hsq₂).1
      rw [val_opairName h1G, val_check h0G e₁] at he₁
      rw [val_opairName h1G, val_check h0G e₂] at he₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨hx, hy⟩ := ZFSet.pair_inj.mp he₂
      subst hx; exact hy
  · intro e he
    refine mem_val.mpr ⟨pairName e, (normPoset P).one,
      ZFSet.pair_mem_prod.mpr ⟨(himg_char _).mpr ⟨e, he, rfl⟩, ZFSet.mem_singleton.mpr rfl⟩,
      h1G, by rw [val_opairName h1G, val_check h0G e]⟩

/-! ### 3. Generic fiber-disjointness truth lemma for `PairIter` -/

/-- Truth lemma specialized to a `PureDelta0` predicate evaluated on
`normFilter P G`-names. -/
theorem truth_of_pureDelta0 {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R)
    {σ : ℕ → ZFSet.{u}} (hσm : ∀ i, σ i ∈ M.carrier)
    (hσn : ∀ i, IsName (normPoset P).P (σ i))
    (h : R (val (normFilter P G) ∘ σ)) :
    ∃ p ∈ G, ∀ H, ∀ _hH : IsGeneric P H, p ∈ H → R (val (normFilter P H) ∘ σ) := by
  let Q := normPoset P
  have hG' := normFilter_generic hG
  obtain ⟨φ, -, hφ⟩ := hR
  have hreal : Realize (M.extend Q hG').carrier φ (val (normFilter P G) ∘ σ) :=
    (hφ (M.extend Q hG').carrier (fun _ _ hx hy ↦ (M.extend Q hG').model.trans hx hy)
      (val (normFilter P G) ∘ σ)
      fun i ↦ ⟨σ i, hσm i, hσn i, rfl⟩).mpr h
  obtain ⟨x, hxG', hxf⟩ := (truth_lemma hG' φ hσm hσn).mp hreal
  obtain ⟨p, hpG, rfl⟩ := hxG'
  refine ⟨p, hpG, fun H hH hpH ↦ ?_⟩
  have hH' := normFilter_generic hH
  have hrealH := (forces_iff_forall_generic M Q φ
    (mem_normDom.mpr ⟨p, hG.subset hpG, rfl⟩) hσm hσn).mp hxf
    (normFilter P H) hH' ⟨p, hpH, rfl⟩
  exact (hφ (M.extend Q hH').carrier (fun _ _ hx hy ↦ (M.extend Q hH').model.trans hx hy)
    (val (normFilter P H) ∘ σ)
    fun i ↦ ⟨σ i, hσm i, hσn i, rfl⟩).mp hrealH

/-- `ZFSet.pair (ρ p) (ZFSet.pair (ρ e₁) (ρ e₂)) ∈ ρ tab` is `PureDelta0`. -/
private theorem d0_pairTest_rf (p e₁ e₂ tab : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ρ p) (ZFSet.pair (ρ e₁) (ρ e₂)) ∈ ρ tab) := by
  have h := PureDelta0.bex tab (PureDelta0.bex 0 (PureDelta0.bex 0
    ((PureDelta0.isPair (e₁ + 3) (e₂ + 3) 0).and (PureDelta0.isPair (p + 3) 0 2))))
  refine h.of_iff fun ρ ↦ ⟨?_, fun hmem ↦ ?_⟩
  · rintro ⟨w, hw, q, -, pr, -, hpr, hwe⟩
    dsimp only [envCons_zero, envCons_succ] at hpr hwe
    rw [← hpr, ← hwe]; exact hw
  · let pr := ZFSet.pair (ρ e₁) (ρ e₂)
    let w := ZFSet.pair (ρ p) pr
    let q := ({ρ p, pr} : ZFSet.{u})
    have hq_w : q ∈ w := by
      change q ∈ ({({ρ p} : ZFSet.{u}), q} : ZFSet.{u})
      exact ZFSet.mem_pair.mpr (.inr rfl)
    have hpr_q : pr ∈ q := ZFSet.mem_pair.mpr (.inr rfl)
    exact ⟨w, hmem, q, hq_w, pr, hpr_q, rfl, rfl⟩

/-- `∃ e_u ∈ ρ ent, ZFSet.pair (ρ δ) e_u ∈ ρ u` is `PureDelta0`. -/
private theorem d0_hasPair_rf (δ u ent : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∃ e_u ∈ ρ ent, ZFSet.pair (ρ δ) e_u ∈ ρ u) :=
  PureDelta0.bex ent (PureDelta0.pair_mem (δ + 1) 0 (u + 1))

/-- `ρ ur ⊆ ρ u ∧ ∀ z ∈ ρ u, z ∈ ρ ur ∨ ∃ e' ∈ ρ ent, z = ZFSet.pair (ρ δ) e'` is `PureDelta0`. -/
private theorem d0_isCut_rf (ur u δ ent : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ρ ur ⊆ ρ u ∧ ∀ z ∈ ρ u, z ∈ ρ ur ∨ ∃ e' ∈ ρ ent, z = ZFSet.pair (ρ δ) e') :=
  (PureDelta0.subset ur u).and (PureDelta0.ball u
    ((PureDelta0.mem 0 (ur + 1)).or
      (PureDelta0.bex (ent + 1) (PureDelta0.isPair (δ + 2) 0 1))))

/-- Fiber-disjointness forcing lemma used by `RemapStepTree`, `RemapStepFan`,
and `RemapStepBorel` to contradict maximality of an antichain `𝒜` of `I₀'`. -/
theorem exists_disjoint_fiber_force
    {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
    {δ f₀ f₀' : ZFSet.{u}}
    (I₀ : PairIter C B f₀ δ) (I₀' : PairIter C B f₀' (insert δ δ))
    (hres : restrict f₀' δ = restrict f₀ δ)
    {G : Set ZFSet.{u}} (hG : IsGeneric I₀.poset G)
    {𝒜 e_q : ZFSet.{u}} (h𝒜m : 𝒜 ∈ M.carrier) (h𝒜sub : 𝒜 ⊆ I₀'.poset.P)
    (heq_m : e_q ∈ entries M.carrier true)
    (hnoδ : ∀ d ∈ 𝒜, ∀ a ∈ B.P, ∀ u ∈ C.pool δ, d = ZFSet.pair a u → ZFSet.pair a u ∉ G)
    (hdisj : ∀ a ∈ B.P, ∀ u ∈ C.pool (insert δ δ), ZFSet.pair a u ∈ 𝒜 →
      δ ∈ dom u → ZFSet.pair a (restrict u δ) ∈ G →
      ¬ ∃ e₃ ∈ entries M.carrier true, ∃ a' ∈ B.P, ∃ u' ∈ C.pool δ,
        ZFSet.pair a' u' ∈ G ∧
        PairTest f₀' δ a' u' e₃ (apply u δ) ∧
        PairTest f₀' δ a' u' e₃ e_q) :
    ∃ a₀ ∈ B.P, ∃ u₀ ∈ C.pool δ, ZFSet.pair a₀ u₀ ∈ G ∧
      ∀ d ∈ 𝒜, ¬ I₀'.poset.Compat
        (ZFSet.pair a₀ (insert (ZFSet.pair δ e_q) u₀)) d := by
  have hδM : δ ∈ M.carrier := TransitiveModel.trans I₀'.mem (ZFSet.mem_insert δ δ)
  have hδK : δ ∈ C.κ := I₀'.sub (ZFSet.mem_insert δ δ)
  have hlt_eq : ∀ l ∈ δ, apply f₀' l = apply f₀ l := fun l hl ↦ by
    have hm := pair_apply_mem I₀.fn (I₀.domain hl)
    have h2 : ZFSet.pair l (apply f₀ l) ∈ restrict f₀' δ := by
      rw [hres]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem I₀'.fn (mem_restrict.mp h2).1
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ d ∈ ρ 1, ∀ a ∈ ρ 3, ∀ u ∈ ρ 5, d = ZFSet.pair a u →
        (∀ e_u ∈ ρ 6, ZFSet.pair (ρ 7) e_u ∈ u →
          ∀ ur ∈ ρ 4,
            (ur ⊆ u ∧ ∀ z ∈ u, z ∈ ur ∨ ∃ e' ∈ ρ 6, z = ZFSet.pair (ρ 7) e') →
            ZFSet.pair a ur ∈ ρ 0 →
            ¬ ∃ e₃ ∈ ρ 6, ∃ p ∈ ρ 0,
              ZFSet.pair p (ZFSet.pair e₃ e_u) ∈ ρ 2 ∧
              ZFSet.pair p (ZFSet.pair e₃ (ρ 8)) ∈ ρ 2) ∧
        ((¬ ∃ e_u ∈ ρ 6, ZFSet.pair (ρ 7) e_u ∈ u) →
          ZFSet.pair a u ∉ ρ 0)) := by
    have hpos := PureDelta0.ball 9
      ((PureDelta0.pair_mem 11 0 1).imp
        (PureDelta0.ball 8
          ((d0_isCut_rf 0 2 12 11).imp
            ((PureDelta0.pair_mem 3 0 5).imp
              (PureDelta0.bex 11 (PureDelta0.bex 6
                ((d0_pairTest_rf 0 1 3 9).and (d0_pairTest_rf 0 1 15 9)))).not))))
    have hneg := (d0_hasPair_rf 10 0 9).not.imp ((PureDelta0.pair_mem 1 0 3).not)
    exact PureDelta0.ball 1 (PureDelta0.ball 4 (PureDelta0.ball 7
      ((PureDelta0.isPair 1 0 2).imp (hpos.and hneg))))
  let σ : ℕ → ZFSet.{u}
    | 0 => dotGenSub I₀.poset
    | 1 => check ∅ 𝒜
    | 2 => check ∅ (apply f₀' δ)
    | 3 => check ∅ B.P
    | 4 => check ∅ (C.pool δ)
    | 5 => check ∅ (C.pool (insert δ δ))
    | 6 => check ∅ (entries M.carrier true)
    | 7 => check ∅ δ
    | _ => check ∅ e_q
  have htab_m : apply f₀' δ ∈ M.carrier := apply_mem I₀'.book hδM
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have h1Q : (normPoset I₀.poset).one = ∅ := normPoset_one I₀.poset
  have hσm : ∀ i, σ i ∈ M.carrier := fun i ↦ by
    match i with
    | 0 => exact (dotGenSub_name I₀.poset).mem
    | 1 => exact check_mem h0m h𝒜m
    | 2 => exact check_mem h0m htab_m
    | 3 => exact check_mem h0m B.P_mem
    | 4 => exact check_mem h0m (C.pool_mem I₀.mem)
    | 5 => exact check_mem h0m (C.pool_mem I₀'.mem)
    | 6 => exact check_mem h0m (entries_mem true)
    | 7 => exact check_mem h0m hδM
    | _ + 8 => exact check_mem h0m (TransitiveModel.trans (entries_mem true) heq_m)
  have hσn : ∀ i, IsName (normPoset I₀.poset).P (σ i) := fun i ↦ by
    match i with
    | 0 => exact (dotGenSub_name I₀.poset).isName
    | 1 | 2 | 3 | 4 | 5 | 6 | 7 | _ + 8 =>
      exact isName_check (h1Q ▸ (normPoset I₀.poset).one_mem_P) _
  have hval_eval : ∀ (H : Set ZFSet.{u}), IsGeneric I₀.poset H →
      (val (normFilter I₀.poset H) ∘ σ) 0 = ZFSet.sep (fun p ↦ p ∈ H) I₀.poset.P ∧
      (val (normFilter I₀.poset H) ∘ σ) 1 = 𝒜 ∧
      (val (normFilter I₀.poset H) ∘ σ) 2 = apply f₀' δ ∧
      (val (normFilter I₀.poset H) ∘ σ) 3 = B.P ∧
      (val (normFilter I₀.poset H) ∘ σ) 4 = C.pool δ ∧
      (val (normFilter I₀.poset H) ∘ σ) 5 = C.pool (insert δ δ) ∧
      (val (normFilter I₀.poset H) ∘ σ) 6 = entries M.carrier true ∧
      (val (normFilter I₀.poset H) ∘ σ) 7 = δ ∧
      (val (normFilter I₀.poset H) ∘ σ) 8 = e_q := fun H hH ↦ by
    have h0H : (∅ : ZFSet.{u}) ∈ normFilter I₀.poset H := h1Q ▸ (normFilter_generic hH).one_mem
    refine ⟨val_dotGenSub I₀.poset hH, val_check h0H _, val_check h0H _, val_check h0H _,
      val_check h0H _, val_check h0H _, val_check h0H _, val_check h0H _, val_check h0H _⟩
  have hholdG : ∀ d ∈ 𝒜, ∀ a ∈ B.P, ∀ u ∈ C.pool (insert δ δ), d = ZFSet.pair a u →
      (∀ e_u ∈ entries M.carrier true, ZFSet.pair δ e_u ∈ u →
        ∀ ur ∈ C.pool δ,
          (ur ⊆ u ∧ ∀ z ∈ u, z ∈ ur ∨ ∃ e' ∈ entries M.carrier true, z = ZFSet.pair δ e') →
          ZFSet.pair a ur ∈ ZFSet.sep (fun p ↦ p ∈ G) I₀.poset.P →
          ¬ ∃ e₃ ∈ entries M.carrier true, ∃ p ∈ ZFSet.sep (fun p ↦ p ∈ G) I₀.poset.P,
            ZFSet.pair p (ZFSet.pair e₃ e_u) ∈ apply f₀' δ ∧
            ZFSet.pair p (ZFSet.pair e₃ e_q) ∈ apply f₀' δ) ∧
      ((¬ ∃ e_u ∈ entries M.carrier true, ZFSet.pair δ e_u ∈ u) →
        ZFSet.pair a u ∉ ZFSet.sep (fun p ↦ p ∈ G) I₀.poset.P) := by
    intro d hd a ha u hu hdeq
    have huv := mem_pool.mp hu
    subst hdeq
    refine ⟨?_, ?_⟩
    · intro e_u he_u hpair ur hur ⟨hsub_u, hcov_u⟩ haurG
      have hδu : δ ∈ dom u := mem_dom.mpr ⟨e_u, hpair⟩
      have heu_eq : e_u = apply u δ := (apply_eq_of_mem huv.fn hpair).symm
      have hur_eq : ur = restrict u δ := by
        refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
        · obtain ⟨l, y, rfl⟩ := (mem_pool.mp hur).fn.1 z hz
          exact pair_mem_restrict.mpr ⟨hsub_u hz, (mem_pool.mp hur).bound (mem_dom.mpr ⟨y, hz⟩)⟩
        · obtain ⟨hzu, l, hl, y, he⟩ := mem_restrict.mp hz
          rcases hcov_u z hzu with h | ⟨e', _, he'⟩
          · exact h
          · exact (ZFSet.mem_irrefl δ (((ZFSet.pair_inj.mp (he.symm.trans he')).1) ▸ hl)).elim
      rw [hur_eq] at haurG
      rintro ⟨e₃, he₃, p, hpG, ht1, ht2⟩
      obtain ⟨a', ha', u', hu', rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hpG).1
      exact hdisj a ha u hu hd hδu (ZFSet.mem_sep.mp haurG).2
        ⟨e₃, he₃, a', ha', u', hu', (ZFSet.mem_sep.mp hpG).2, heu_eq ▸ ht1, ht2⟩
    · intro hno hpG
      have huδ : u ∈ C.pool δ := mem_pool.mpr ⟨huv.mem, huv.sub, huv.fn, fun l hl ↦ by
        rcases ZFSet.mem_insert_iff.mp (huv.bound hl) with rfl | h
        · obtain ⟨e_u, heu⟩ := mem_dom.mp hl
          exact (hno ⟨e_u, (ZFSet.pair_mem_prod.mp (huv.sub heu)).2, heu⟩).elim
        · exact h, huv.pattern⟩
      exact hnoδ _ hd a ha u huδ rfl (ZFSet.mem_sep.mp hpG).2
  obtain ⟨p₀, hp₀G, hforce⟩ := truth_of_pureDelta0 hG hR hσm hσn (by
    obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩ := hval_eval G hG
    rw [h0, h1, h2, h3, h4, h5, h6, h7, h8]
    exact hholdG)
  obtain ⟨a₀, ha₀, u₀, hu₀, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hp₀G)
  refine ⟨a₀, ha₀, u₀, hu₀, hp₀G, fun d hd ⟨r, hr, hrl1, hrl2⟩ ↦ ?_⟩
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (h𝒜sub hd)
  obtain ⟨c, hc, w, hw, rfl⟩ := ZFSet.mem_prod.mp hr
  have hwv := mem_pool.mp hw
  have huv := mem_pool.mp hu
  have hu₀v := mem_pool.mp hu₀
  have hwδ : restrict w δ ∈ C.pool δ := mem_pool.mpr (hwv.cut I₀.mem)
  have h1 := I₀'.le_iff.mp hrl1
  have h2 := I₀'.le_iff.mp hrl2
  have hp₀_v := PairStageData.valid_insert_entry_pub hδK hu₀v heq_m
  have hc_le_p₀ : I₀.poset.Le (ZFSet.pair c (restrict w δ)) (ZFSet.pair a₀ u₀) := by
    have hcut := h1.2.2.2.2.2.cut hwv.fn hp₀_v.fn I₀.ord
    rw [restrict_insert_eq_rs hu₀v] at hcut
    exact I₀.le_iff.mpr ⟨hc, hwδ, ha₀, hu₀, h1.2.2.2.2.1,
      (pairExtends_congr_lt hlt_eq hu₀v).mp hcut⟩
  obtain ⟨H, hH, hcwH⟩ := exists_generic M I₀.poset (ZFSet.pair_mem_prod.mpr ⟨hc, hwδ⟩)
  have hp₀H : ZFSet.pair a₀ u₀ ∈ H := hH.upward hcwH hc_le_p₀.mem_right hc_le_p₀
  obtain ⟨h0, h1e, h2e, h3e, h4e, h5e, h6e, h7e, h8e⟩ := hval_eval H hH
  have hsatH := hforce H hH hp₀H
  rw [h0, h1e, h2e, h3e, h4e, h5e, h6e, h7e, h8e] at hsatH
  obtain ⟨hposH, hnegH⟩ := hsatH _ hd a ha u hu rfl
  by_cases hδu : δ ∈ dom u
  · have hpair_u := pair_apply_mem huv.fn hδu
    have heu_m : apply u δ ∈ entries M.carrier true :=
      (ZFSet.pair_mem_prod.mp (huv.sub hpair_u)).2
    have huδ : restrict u δ ∈ C.pool δ := mem_pool.mpr (huv.cut I₀.mem)
    have hcut_u := h2.2.2.2.2.2.cut hwv.fn huv.fn I₀.ord
    have hc_le_u : I₀.poset.Le (ZFSet.pair c (restrict w δ)) (ZFSet.pair a (restrict u δ)) :=
      I₀.le_iff.mpr ⟨hc, hwδ, ha, huδ, h2.2.2.2.2.1,
        (pairExtends_congr_lt hlt_eq (mem_pool.mp huδ)).mp hcut_u⟩
    have hauH : ZFSet.pair a (restrict u δ) ∈ H :=
      hH.upward hcwH (ZFSet.pair_mem_prod.mpr ⟨ha, huδ⟩) hc_le_u
    have hcut_cov : restrict u δ ⊆ u ∧
        ∀ z ∈ u, z ∈ restrict u δ ∨ ∃ e' ∈ entries M.carrier true, z = ZFSet.pair δ e' :=
      ⟨fun _ hz ↦ (mem_restrict.mp hz).1, fun z hz ↦ by
        obtain ⟨l, y, rfl⟩ := huv.fn.1 z hz
        rcases ZFSet.mem_insert_iff.mp (huv.bound (mem_dom.mpr ⟨y, hz⟩)) with hl | hl
        · exact .inr ⟨y, (ZFSet.pair_mem_prod.mp (huv.sub hz)).2, hl ▸ rfl⟩
        · exact .inl (pair_mem_restrict.mpr ⟨hz, hl⟩)⟩
    have hδw : δ ∈ dom w := h2.2.2.2.2.2.1 hδu
    have he₃_m : apply w δ ∈ entries M.carrier true :=
      (ZFSet.pair_mem_prod.mp (hwv.sub (pair_apply_mem hwv.fn hδw))).2
    have ht_u : PairTest f₀' δ c (restrict w δ) (apply w δ) (apply u δ) :=
      h2.2.2.2.2.2.2 δ hδu
    have ht_q : PairTest f₀' δ c (restrict w δ) (apply w δ) e_q := by
      have h := h1.2.2.2.2.2.2 δ (mem_dom.mpr ⟨e_q, ZFSet.mem_insert _ _⟩)
      rwa [apply_eq_of_mem hp₀_v.fn (ZFSet.mem_insert _ _)] at h
    exact hposH (apply u δ) heu_m hpair_u (restrict u δ) huδ hcut_cov
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, huδ⟩, hauH⟩)
      ⟨apply w δ, he₃_m, ZFSet.pair c (restrict w δ),
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hwδ⟩, hcwH⟩, ht_u, ht_q⟩
  · have hno : ¬ ∃ e_u ∈ entries M.carrier true, ZFSet.pair δ e_u ∈ u := fun ⟨_, _, h⟩ ↦
      hδu (mem_dom.mpr ⟨_, h⟩)
    have hu_eq : u = restrict u δ :=
      ZFSet.ext fun z ↦ ⟨fun hz ↦ by
        obtain ⟨l, y, rfl⟩ := huv.fn.1 z hz
        rcases ZFSet.mem_insert_iff.mp (huv.bound (mem_dom.mpr ⟨y, hz⟩)) with hl | hl
        · exact (hδu (hl ▸ mem_dom.mpr ⟨y, hz⟩)).elim
        · exact pair_mem_restrict.mpr ⟨hz, hl⟩,
        fun hz ↦ (mem_restrict.mp hz).1⟩
    have huδ : u ∈ C.pool δ := hu_eq ▸ mem_pool.mpr (huv.cut I₀.mem)
    have hc_le_u : I₀.poset.Le (ZFSet.pair c (restrict w δ)) (ZFSet.pair a u) := by
      have hcut := h2.2.2.2.2.2.cut hwv.fn huv.fn I₀.ord
      rw [← hu_eq] at hcut
      exact I₀.le_iff.mpr ⟨hc, hwδ, ha, huδ, h2.2.2.2.2.1,
        (pairExtends_congr_lt hlt_eq (mem_pool.mp huδ)).mp hcut⟩
    have hauH : ZFSet.pair a u ∈ H :=
      hH.upward hcwH (ZFSet.pair_mem_prod.mpr ⟨ha, huδ⟩) hc_le_u
    exact hnegH hno (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, huδ⟩, hauH⟩)

end TopologyByExample.Forcing.CaptureWideModels
