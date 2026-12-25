/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelUniv

/-!
# `towerRO_case2_borel_step`: complete `TowerRO` transport for Case 2 steps

Assembles `towerRO_case2_borel_step : TowerRO S'` for a Case 2 Borel-cone
(`C_l ↾ B`) successor step `S' : RemapStageData s c P_tag (insert δ δ)` over
`S : RemapStageData s c P_tag δ`:

1. Regular-open helpers (`roElem_mem_roFilter_iff`, `roForceSet_le_qb`,
   `andQbMem`, `exists_roEmbed_graph`, `exists_ro_tbl_map`, `swap_pos_of_pos`).
2. `uniform_concat_mem`: `TreePoset.Uniform` formula expressing
   `∀ u ∈ T_X, u ∈ τ → concatTuple l n u z ∈ A_r0` using `shiftIdxMap l n`.
3. `towerRO_case2_borel_step`: builds dense, monotone, compatibility-reflecting
   maps `f n : (S'.iters n).poset → roPoset (Ts.order n)` via `roForceSet`,
   verifies nonemptiness via `exists_univ_code_of_name` and
   `positive_of_fiber_pos`, proves `hmono`, `hinc`, `hden`, `hcompat`, `hz_eq`,
   and calls `towerRO_of_dense_roMap_tower`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet CaptureFormula

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. Regular-open helpers and ground map builders -/

/-- `roElem P p ∈ roFilter P G ↔ p ∈ G` for every generic `G` of `P`. -/
theorem roElem_mem_roFilter_iff {M : CTM.{u}} (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {p : ZFSet.{u}} (hp : p ∈ P.P) :
    roElem P p ∈ roFilter P G ↔ p ∈ G := by
  constructor
  · rintro ⟨_, q, hqG, hqr⟩
    have hqP := hG.subset hqG
    let D := ZFSet.sep (fun w ↦ P.Le w p ∨ ¬ P.Compat w p) P.P
    have hDm : D ∈ M.carrier := by
      have _ := P.P_mem; have _ := P.le_mem; have _ := TransitiveModel.trans P.P_mem hp
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def P, compat_def P]) P.P_mem
    have hDd : P.IsDense D := fun r hr ↦ by
      by_cases hc : P.Compat r p
      · obtain ⟨w, hw, hwr, hwp⟩ := hc
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hwp⟩, hwr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, P.le_refl r hr⟩
    obtain ⟨w, hwG, hwD⟩ := hG.meets_dense D hDm hDd
    obtain ⟨v, hvG, hvw, hvq⟩ := hG.directed hwG hqG
    rcases (ZFSet.mem_sep.mp hwD).2 with hwp | hinc
    · exact hG.upward hvG hp (hvw.trans hwp)
    · obtain ⟨t, ht, htv, htp⟩ := (mem_roElem.mp hqr).2 v (hG.subset hvG) hvq
      exact (hinc ⟨t, ht, htv.trans hvw, htp⟩).elim
  · intro hpG
    exact ⟨roElem_mem_ro P hp, p, hpG, mem_roElem_self P hp⟩

/-- For `Q = roPoset P`, `∀ q ∈ Q.P, Q.Le q r → Q.Compat q qb` implies `Q.Le r qb`. -/
theorem roPoset_le_of_dense_compat {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {r qb : ZFSet.{u}} (hr : r ∈ (roPoset P).P) (hqb : qb ∈ (roPoset P).P)
    (hden : ∀ q ∈ (roPoset P).P, (roPoset P).Le q r → (roPoset P).Compat q qb) :
    (roPoset P).Le r qb := by
  refine roPoset_le.mpr ⟨hr, hqb, fun x hx ↦ ?_⟩
  refine (mem_roCarrier.mp hqb).2.2.2 x ((mem_roCarrier.mp hr).2.1 hx) fun y hy hyx ↦ ?_
  have hcr : (roPoset P).Le (roElem P y) r :=
    roPoset_le.mpr ⟨roElem_mem_ro P hy, hr, fun u hu ↦
      (mem_roCarrier.mp hr).2.2.2 u (mem_roElem.mp hu).1 fun v hv hvu ↦ by
        obtain ⟨w, hw, hwv, hwy⟩ := (mem_roElem.mp hu).2 v hv hvu
        exact ⟨w, (mem_roCarrier.mp hr).2.2.2 w hw fun z hz hzw ↦
          ⟨z, (mem_roCarrier.mp hr).2.2.2 z hz (fun t ht htz ↦
            ⟨t, ro_down hr hx (htz.trans (hzw.trans (hwy.trans hyx))),
              t, ht, P.le_refl t ht, P.le_refl t ht⟩),
           z, hz, P.le_refl z hz, P.le_refl z hz⟩,
         w, hw, hwv, P.le_refl w hw⟩⟩
  obtain ⟨W, hW, hWy, hWqb⟩ := hden (roElem P y) (roElem_mem_ro P hy) hcr
  obtain ⟨w, hwW⟩ := ro_nonempty hW
  have hwP := (mem_roCarrier.mp hW).2.1 hwW
  obtain ⟨v, hv, hvw, hvy⟩ := (mem_roElem.mp ((roPoset_le.mp hWy).2.2 hwW)).2 w hwP
    (P.le_refl w hwP)
  exact ⟨v, ro_down hqb ((roPoset_le.mp hWqb).2.2 hwW) hvw, v, hv, hvy, P.le_refl v hv⟩

/-- If `Realize φ` implies `qb ∈ G`, then `r ∈ roForceSet (roPoset P) φ ρ → Le r qb`. -/
theorem roForceSet_le_qb {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {qb : ZFSet.{u}} (hqb : qb ∈ (roPoset P).P) {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}}
    (hρM : ∀ i, ρ i ∈ M.carrier) (hρN : ∀ i, IsName (roPoset P).P (ρ i))
    (himp : ∀ G, ∀ hG : IsGeneric (roPoset P) G,
      Realize (M.extend (roPoset P) hG).carrier φ (val G ∘ ρ) → qb ∈ G) :
    ∀ r ∈ roForceSet (roPoset P) φ ρ, (roPoset P).Le r qb := fun r hr ↦ by
  obtain ⟨hrQ, hrn⟩ := mem_roForceSet.mp hr
  refine roPoset_le_of_dense_compat hrQ hqb fun q hq hqr ↦ ?_
  obtain ⟨G, hG, hqG⟩ := exists_generic M (roPoset P) hq
  have hreal : Realize (M.extend (roPoset P) hG).carrier φ (val G ∘ ρ) := by
    by_contra hnot
    obtain ⟨q₁, hq₁G, hfq₁⟩ := (truth_lemma hG φ.not hρM hρN).mp hnot
    obtain ⟨w, hwG, hwr, hw1⟩ := hG.directed hqG hq₁G
    exact hrn w (hG.subset hwG) (hwr.trans hqr) (hfq₁.mono hw1)
  obtain ⟨w, hwG, hwq, hwqb⟩ := hG.directed hqG (himp G hG hreal)
  exact ⟨w, hG.subset hwG, hwq, hwqb⟩

/-- Conjoin `ρ 0 ∈ ρ 1` onto `φ.reindex (· + 2)`. -/
def andQbMem (φ : ZFFormula) : ZFFormula :=
  ZFFormula.and (φ.reindex (· + 2)) (ZFFormula.mem 0 1)

/-- Realization of `andQbMem φ`. -/
@[nolint unusedArguments]
theorem realize_andQbMem {W : Set ZFSet.{u}} [TransitiveModel W]
    (φ : ZFFormula) {qb g : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}} :
    Realize W (andQbMem φ) (envCons qb (envCons g ρ)) ↔ Realize W φ ρ ∧ qb ∈ g := by
  unfold andQbMem
  have h1 : Realize W (φ.reindex (· + 2)) (envCons qb (envCons g ρ)) ↔ Realize W φ ρ := by
    rw [Forcing.realize_reindex]
    have heq : envCons qb (envCons g ρ) ∘ (· + 2) = ρ := by funext _; rfl
    rw [heq]
  exact and_congr h1 Iff.rfl

/-- `roElem P p ≤ A` whenever `p ∈ A ∈ (roPoset P).P`. -/
theorem roCone_of_mem_ro {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {A : ZFSet.{u}} (hA : A ∈ (roPoset P).P) {p : ZFSet.{u}} (hp : p ∈ A) :
    (roPoset P).Le (roElem P p) A :=
  roPoset_le.mpr ⟨roElem_mem_ro P ((mem_roCarrier.mp hA).2.1 hp), hA, fun u hu ↦
    (mem_roCarrier.mp hA).2.2.2 u (mem_roElem.mp hu).1 fun v hv hvu ↦ by
      obtain ⟨w, hw, hwv, hwp⟩ := (mem_roElem.mp hu).2 v hv hvu
      exact ⟨w, ro_down hA hp hwp, w, hw, hwv, P.le_refl w hw⟩⟩

/-- `A ∈ (roPoset (belowPoset (roPoset P) hqb)).P` when `A ∈ roPoset (roPoset P)` lies `≤ qb`. -/
theorem mem_ro_below_ro {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {qb A : ZFSet.{u}} (hqb : qb ∈ (roPoset P).P)
    (hA : A ∈ (roPoset (roPoset P)).P) (hsub : ∀ r ∈ A, (roPoset P).Le r qb) :
    A ∈ (roPoset (belowPoset (roPoset P) hqb)).P := by
  obtain ⟨hAm, hAQ, hAne, hAreg⟩ := mem_roCarrier.mp hA
  refine mem_roCarrier.mpr ⟨hAm, fun x hx ↦
    (show x ∈ ZFSet.sep (fun r ↦ (roPoset P).Le r qb) (roPoset P).P from
      ZFSet.mem_sep.mpr ⟨hAQ hx, hsub x hx⟩), hAne, fun p hp hden ↦ ?_⟩
  obtain ⟨hpQ, hple⟩ := ZFSet.mem_sep.mp
    (by change p ∈ ZFSet.sep (fun r ↦ (roPoset P).Le r qb) (roPoset P).P at hp; exact hp)
  refine hAreg p hpQ fun q hq hqp ↦ ?_
  have hqb' : q ∈ (belowPoset (roPoset P) hqb).P :=
    (show q ∈ ZFSet.sep (fun r ↦ (roPoset P).Le r qb) (roPoset P).P from
      ZFSet.mem_sep.mpr ⟨hq, hqp.trans hple⟩)
  obtain ⟨u, hu, huc⟩ := hden q hqb'
    ((belowPoset_le (hB := hqb)).mpr ⟨hqp, hqp.trans hple, hple⟩)
  obtain ⟨w, hw, hwq, hwu⟩ := huc
  obtain ⟨hwQ, _⟩ := ZFSet.mem_sep.mp
    (by change w ∈ ZFSet.sep (fun r ↦ (roPoset P).Le r qb) (roPoset P).P at hw; exact hw)
  exact ⟨u, hu, w, hwQ,
    ((belowPoset_le (hB := hqb)).mp hwq).1, ((belowPoset_le (hB := hqb)).mp hwu).1⟩

/-- Ground graph of `roCompleteEmbed (S.emb 0 m)`. -/
theorem exists_roEmbed_graph {S : RemapStageData s c P_tag δ} (m : ℕ) :
    let R₀ := roPoset (S.iters 0).poset
    let Rₘ := roPoset (S.iters m).poset
    ∃ f ∈ s.middle.carrier, ZFSet.IsFunc R₀.P Rₘ.P f ∧
      ∀ r ∈ R₀.P, apply f r = apply (roCompleteEmbed (S.emb 0 m)).fn r := by
  intro R₀ Rₘ
  have hcast : ∀ {a b : ℕ} (_ : a = b) (x : ZFSet.{u}),
      x ∈ (roPoset (S.iters a).poset).P ↔ x ∈ (roPoset (S.iters b).poset).P := by
    rintro _ _ rfl _; exact Iff.rfl
  let emb := roCompleteEmbed (S.emb 0 m)
  have _ := emb.fn_mem; have _ := R₀.P_mem; have _ := Rₘ.P_mem
  have hsub : ∀ r ∈ R₀.P, apply emb.fn r ∈ Rₘ.P := fun r hr ↦
    (hcast (Nat.zero_add m) _).mp (emb.apply_mem_P hr)
  let f := ZFSet.pairSep (fun r y ↦ r ∈ R₀.P ∧ y = apply emb.fn r) R₀.P Rₘ.P
  have hf_m : f ∈ s.middle.carrier := pairSep_mem (by zfdef [def_app, app_mem]) R₀.P_mem Rₘ.P_mem
  have hf_f : ZFSet.IsFunc R₀.P Rₘ.P f :=
    ⟨Filling.pairSep_subset, fun r hr ↦
      ⟨apply emb.fn r, Filling.pair_mem_pairSep.mpr ⟨hr, hsub r hr, hr, rfl⟩,
       fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.2⟩⟩
  exact ⟨f, hf_m, hf_f, fun r hr ↦
    apply_eq_of_mem (isFunction_of_isFunc hf_f)
      (Filling.pair_mem_pairSep.mpr ⟨hr, hsub r hr, hr, rfl⟩)⟩

/-- Ground function translating each `BorelTable` entry `e ∈ entries true` into a nice
`roPoset (S.iters n).poset`-name evaluating to `val (normFilter _ G) (apply (T n) e)`. -/
theorem exists_ro_tbl_map {S : RemapStageData s c P_tag δ}
    {l : ℕ} {B T : ℕ → ZFSet.{u}} {n : ℕ}
    (tbl : BorelTable (normPoset (S.iters n).poset) c.X (zfNat l) (B n) (T n)) :
    let Rₙ := roPoset (S.iters n).poset
    let Tx := tuples s.middle.carrier c.X (zfNat l)
    let nicePool := powersetIn s.middle.carrier (ZFSet.prod (dom (check Rₙ.one Tx)) Rₙ.P)
    ∃ τ_map ∈ s.middle.carrier, ZFSet.IsFunc (entries s.middle.carrier true) nicePool τ_map ∧
      ∀ e ∈ entries s.middle.carrier true,
        IsName Rₙ.P (apply τ_map e) ∧
        ∀ G, ∀ _hG : IsGeneric (S.iters n).poset G,
          val (roFilter (S.iters n).poset G) (apply τ_map e) =
            val (normFilter (S.iters n).poset G) (apply (T n) e) := by
  intro Rₙ Tx nicePool
  let Pₙ := (S.iters n).poset
  have hEm : entries s.middle.carrier true ∈ s.middle.carrier := entries_mem true
  have hTxm : Tx ∈ s.middle.carrier :=
    tuples_mem _ (s.ground_sub c.mem_X) _ (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
  have hprodM : ZFSet.prod (dom (check Rₙ.one Tx)) Rₙ.P ∈ s.middle.carrier :=
    prod_mem (dom_mem (check_mem Rₙ.one_mem hTxm)) Rₙ.P_mem
  have hnpM : nicePool ∈ s.middle.carrier := powersetIn_mem hprodM
  let tr : ZFSet.{u} → ZFSet.{u} := fun e ↦
    ZFSet.sep (fun z ↦ ∃ t ∈ Tx, ∃ p ∈ Pₙ.P,
      ZFSet.pair (check ∅ t) (normElem Pₙ.one p) ∈ apply (T n) e ∧
      z = ZFSet.pair (check Rₙ.one t) (roElem Pₙ p))
      (ZFSet.prod (dom (check Rₙ.one Tx)) Rₙ.P)
  have hck0 := definable2_check (M := s.middle.carrier) (empty_mem s.middle.carrier)
  have hckR := definable2_check (M := s.middle.carrier) Rₙ.one_mem
  have hne : Definable2 s.middle.carrier fun y p ↦ y = normElem Pₙ.one p := by
    have _ := Pₙ.one_mem
    refine (by zfdef : Definable2 s.middle.carrier fun y p ↦
      (p = Pₙ.one ∧ y = ∅) ∨ (p ≠ Pₙ.one ∧ (∀ x ∈ y, x = p) ∧ p ∈ y)).of_iff fun ρ _ ↦ by
      unfold normElem; by_cases h : ρ 1 = Pₙ.one
      · simp [h]
      · simp only [h, ite_false, false_and, false_or, ne_eq, not_false_eq_true, true_and]
        exact ⟨fun ⟨ha, hb⟩ ↦ ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_singleton.mpr (ha x hx),
            fun hx ↦ ZFSet.mem_singleton.mp hx ▸ hb⟩,
          fun he ↦ ⟨fun x hx ↦ ZFSet.mem_singleton.mp (he ▸ hx),
            he ▸ ZFSet.mem_singleton.mpr rfl⟩⟩
  have hre : Definable2 s.middle.carrier fun y p ↦ y = roElem Pₙ p := by
    have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
    have hle := CapturePatterns.le_def Pₙ; have hcp := compat_def Pₙ
    refine (by zfdef [hle, hcp] : Definable2 s.middle.carrier fun y p ↦
      (∀ x ∈ y, x ∈ Pₙ.P) ∧
      ∀ x ∈ Pₙ.P, x ∈ y ↔ ∀ q ∈ Pₙ.P, Pₙ.Le q x → Pₙ.Compat q p).of_iff
      fun ρ _ ↦ ⟨fun ⟨hsub, h⟩ ↦ ZFSet.ext fun x ↦ ⟨fun hx ↦ mem_roElem.mpr
          ⟨hsub x hx, (h x (hsub x hx)).mp hx⟩, fun hx ↦ (h x (mem_roElem.mp hx).1).mpr
          (mem_roElem.mp hx).2⟩,
        fun h ↦ ⟨fun _ hx ↦ (mem_roElem.mp (h ▸ hx)).1,
          fun x hx ↦ by rw [h, mem_roElem]; exact ⟨fun h2 ↦ h2.2, fun h2 ↦ ⟨hx, h2⟩⟩⟩⟩
  have htr_m : ∀ e ∈ entries s.middle.carrier true, tr e ∈ nicePool := fun e he ↦ by
    have _ := tbl.mem; have _ := Pₙ.P_mem; have _ := Rₙ.P_mem
    have _ : apply (T n) e ∈ s.middle.carrier := apply_mem tbl.mem (TransitiveModel.trans hEm he)
    have hd : Definable1 s.middle.carrier fun z ↦
        ∃ t ∈ Tx, ∃ p ∈ Pₙ.P,
          ∃ c0 ∈ s.middle.carrier, c0 = check ∅ t ∧
          ∃ np ∈ s.middle.carrier, np = normElem Pₙ.one p ∧
          ZFSet.pair c0 np ∈ apply (T n) e ∧
          ∃ cR ∈ s.middle.carrier, cR = check Rₙ.one t ∧
          ∃ rp ∈ s.middle.carrier, rp = roElem Pₙ p ∧
          z = ZFSet.pair cR rp := by zfdef [hck0, hckR, hne, hre]
    have hiff : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ s.middle.carrier) →
        ((∃ t ∈ Tx, ∃ p ∈ Pₙ.P,
          ∃ c0 ∈ s.middle.carrier, c0 = check ∅ t ∧
          ∃ np ∈ s.middle.carrier, np = normElem Pₙ.one p ∧
          ZFSet.pair c0 np ∈ apply (T n) e ∧
          ∃ cR ∈ s.middle.carrier, cR = check Rₙ.one t ∧
          ∃ rp ∈ s.middle.carrier, rp = roElem Pₙ p ∧
          ρ 0 = ZFSet.pair cR rp) ↔
         (∃ t ∈ Tx, ∃ p ∈ Pₙ.P,
          ZFSet.pair (check ∅ t) (normElem Pₙ.one p) ∈ apply (T n) e ∧
          ρ 0 = ZFSet.pair (check Rₙ.one t) (roElem Pₙ p))) := fun _ _ ↦
      exists_congr fun t ↦ and_congr_right fun ht ↦
      exists_congr fun p ↦ and_congr_right fun hp ↦
      ⟨fun ⟨_, _, h1, _, _, h2, h3, _, _, h4, _, _, h5, h6⟩ ↦ ⟨h1 ▸ h2 ▸ h3, h4 ▸ h5 ▸ h6⟩,
       fun ⟨h1, h2⟩ ↦ ⟨_, check_mem (empty_mem _) (TransitiveModel.trans hTxm ht), rfl,
         _, normElem_mem' (TransitiveModel.trans Pₙ.P_mem hp), rfl, h1,
         _, check_mem Rₙ.one_mem (TransitiveModel.trans hTxm ht), rfl,
         _, (mem_roCarrier.mp (roElem_mem_ro Pₙ hp)).1, rfl, h2⟩⟩
    exact (mem_powersetIn hprodM).mpr
      ⟨sep_mem_of_definable (hd.of_iff hiff) hprodM, ZFSet.sep_subset⟩
  let τ_map := ZFSet.pairSep (fun e σ ↦ e ∈ entries s.middle.carrier true ∧ σ = tr e)
    (entries s.middle.carrier true) nicePool
  have hdef_map : Definable2 s.middle.carrier fun e σ ↦
      e ∈ entries s.middle.carrier true ∧
      ∀ z ∈ ZFSet.prod (dom (check Rₙ.one Tx)) Rₙ.P, z ∈ σ ↔
        ∃ t ∈ Tx, ∃ p ∈ Pₙ.P,
          ∃ c0 ∈ s.middle.carrier, c0 = check ∅ t ∧
          ∃ np ∈ s.middle.carrier, np = normElem Pₙ.one p ∧
          ZFSet.pair c0 np ∈ apply (T n) e ∧
          ∃ cR ∈ s.middle.carrier, cR = check Rₙ.one t ∧
          ∃ rp ∈ s.middle.carrier, rp = roElem Pₙ p ∧
          z = ZFSet.pair cR rp := by
    have _ := tbl.mem; have _ := Pₙ.P_mem; have _ := Rₙ.P_mem
    zfdef [hck0, hckR, hne, hre, def_app, app_mem]
  have hτ_m : τ_map ∈ s.middle.carrier := by
    let τ' := ZFSet.pairSep (fun e σ ↦
      e ∈ entries s.middle.carrier true ∧ σ ⊆ ZFSet.prod (dom (check Rₙ.one Tx)) Rₙ.P ∧
      ∀ z ∈ ZFSet.prod (dom (check Rₙ.one Tx)) Rₙ.P, z ∈ σ ↔
        ∃ t ∈ Tx, ∃ p ∈ Pₙ.P,
          ZFSet.pair (check ∅ t) (normElem Pₙ.one p) ∈ apply (T n) e ∧
          z = ZFSet.pair (check Rₙ.one t) (roElem Pₙ p))
      (entries s.middle.carrier true) nicePool
    have heq : τ_map = τ' := ZFSet.ext fun w ↦ by
      constructor <;> intro hw
      · obtain ⟨e, he, σ, hσ, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hw)
        obtain ⟨_, _, _, h1⟩ := Filling.pair_mem_pairSep.mp hw
        exact Filling.pair_mem_pairSep.mpr ⟨he, hσ, he, h1 ▸ ZFSet.sep_subset, fun z hz ↦ by
          rw [h1]; change z ∈ ZFSet.sep _ _ ↔ _; rw [ZFSet.mem_sep]
          exact ⟨And.right, fun h ↦ ⟨hz, h⟩⟩⟩
      · obtain ⟨e, he, σ, hσ, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hw)
        obtain ⟨_, _, _, hsub, hiff⟩ := Filling.pair_mem_pairSep.mp hw
        exact Filling.pair_mem_pairSep.mpr ⟨he, hσ, he,
          ZFSet.ext fun z ↦ ⟨fun hz ↦ ZFSet.mem_sep.mpr ⟨hsub hz, (hiff z (hsub hz)).mp hz⟩,
            fun hz ↦ (hiff z (ZFSet.mem_sep.mp hz).1).mpr (ZFSet.mem_sep.mp hz).2⟩⟩
    rw [heq]
    have hdm' : Definable2 s.middle.carrier fun e σ ↦
        e ∈ entries s.middle.carrier true ∧ σ ⊆ ZFSet.prod (dom (check Rₙ.one Tx)) Rₙ.P ∧
        ∀ z ∈ ZFSet.prod (dom (check Rₙ.one Tx)) Rₙ.P, z ∈ σ ↔
          ∃ t ∈ Tx, ∃ p ∈ Pₙ.P,
            ZFSet.pair (check ∅ t) (normElem Pₙ.one p) ∈ apply (T n) e ∧
            z = ZFSet.pair (check Rₙ.one t) (roElem Pₙ p) := by
      have h2 : Definable2 s.middle.carrier fun e σ ↦
          e ∈ entries s.middle.carrier true ∧
          ∀ z ∈ ZFSet.prod (dom (check Rₙ.one Tx)) Rₙ.P, z ∈ σ ↔
            ∃ t ∈ Tx, ∃ p ∈ Pₙ.P,
              ZFSet.pair (check ∅ t) (normElem Pₙ.one p) ∈ apply (T n) e ∧
              z = ZFSet.pair (check Rₙ.one t) (roElem Pₙ p) :=
        hdef_map.of_iff fun ρ _ ↦ and_congr_right fun _ ↦
          forall₂_congr fun z _ ↦ iff_congr Iff.rfl <|
            exists_congr fun t ↦ and_congr_right fun ht ↦
            exists_congr fun p ↦ and_congr_right fun hp ↦
            ⟨fun ⟨_, _, h1, _, _, h2, h3, _, _, h4, _, _, h5, h6⟩ ↦ ⟨h1 ▸ h2 ▸ h3, h4 ▸ h5 ▸ h6⟩,
             fun ⟨h1, h2⟩ ↦ ⟨_, check_mem (empty_mem _) (TransitiveModel.trans hTxm ht), rfl,
               _, normElem_mem' (TransitiveModel.trans Pₙ.P_mem hp), rfl, h1,
               _, check_mem Rₙ.one_mem (TransitiveModel.trans hTxm ht), rfl,
               _, (mem_roCarrier.mp (roElem_mem_ro Pₙ hp)).1, rfl, h2⟩⟩
      have _ := hprodM
      exact (by zfdef [h2] : Definable2 s.middle.carrier fun e σ ↦
        σ ⊆ ZFSet.prod (dom (check Rₙ.one Tx)) Rₙ.P ∧
        e ∈ entries s.middle.carrier true ∧
        ∀ z ∈ ZFSet.prod (dom (check Rₙ.one Tx)) Rₙ.P, z ∈ σ ↔
          ∃ t ∈ Tx, ∃ p ∈ Pₙ.P,
            ZFSet.pair (check ∅ t) (normElem Pₙ.one p) ∈ apply (T n) e ∧
            z = ZFSet.pair (check Rₙ.one t) (roElem Pₙ p)).of_iff fun _ _ ↦ by tauto
    exact pairSep_mem hdm' hEm hnpM
  have hτ_f : ZFSet.IsFunc (entries s.middle.carrier true) nicePool τ_map :=
    ⟨Filling.pairSep_subset, fun e he ↦
      ⟨tr e, Filling.pair_mem_pairSep.mpr ⟨he, htr_m e he, he, rfl⟩,
       fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.2⟩⟩
  refine ⟨τ_map, hτ_m, hτ_f, fun e he ↦ ?_⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hτ_f)
    (Filling.pair_mem_pairSep.mpr ⟨he, htr_m e he, he, rfl⟩)]
  refine ⟨isName_iff.mpr fun z hz ↦ ?_, fun G hG ↦ ?_⟩
  · obtain ⟨c', hc', r, hr, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
    obtain ⟨_, hx⟩ := mem_dom.mp hc'
    obtain ⟨y, _, he'⟩ := mem_check.mp hx
    exact ⟨_, _, rfl, hr, (ZFSet.pair_inj.mp he').1 ▸ isName_check Rₙ.one_mem_P y⟩
  · have hGr := (Tools.ro_generic_of hG).1
    have hGn := normFilter_generic hG
    refine ZFSet.ext fun t ↦ ⟨fun ht ↦ ?_, fun ht ↦ ?_⟩
    · obtain ⟨c', r, hcr, hrG, rfl⟩ := Forcing.mem_val.mp ht
      obtain ⟨_, t', _, p, hpP, hmem, he'⟩ := ZFSet.mem_sep.mp hcr
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      have h1_r : Rₙ.one ∈ roFilter Pₙ G := hGr.one_mem
      have h1_n : (∅ : ZFSet.{u}) ∈ normFilter Pₙ G := hGn.one_mem
      rw [val_check h1_r]
      exact Forcing.mem_val.mpr ⟨check ∅ t', normElem Pₙ.one p, hmem,
        ⟨p, (roElem_mem_roFilter_iff Pₙ hG hpP).mp hrG, rfl⟩,
        val_check h1_n t'⟩
    · obtain ⟨c', u, hcu, ⟨p, hpG, rfl⟩, rfl⟩ := Forcing.mem_val.mp ht
      have hinc := ((mem_powersetIn (prod_mem (RandomGuess.checks_mem (empty_mem _) hTxm)
        (normPoset Pₙ).P_mem)).mp (tbl.in_checks he)).2 hcu
      obtain ⟨t', htT, rfl⟩ := RandomGuess.mem_checks.mp (ZFSet.pair_mem_prod.mp hinc).1
      have h1_r : Rₙ.one ∈ roFilter Pₙ G := hGr.one_mem
      have h1_n : (∅ : ZFSet.{u}) ∈ normFilter Pₙ G := hGn.one_mem
      rw [val_check h1_n]
      exact Forcing.mem_val.mpr ⟨check Rₙ.one t', roElem Pₙ p,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨mem_dom.mpr ⟨Rₙ.one, mem_check.mpr ⟨t', htT, rfl⟩⟩, roElem_mem_ro Pₙ (hG.subset hpG)⟩,
          t', htT, p, hG.subset hpG, hcu, rfl⟩,
        (roElem_mem_roFilter_iff Pₙ hG (hG.subset hpG)).mpr hpG,
        val_check h1_r t'⟩

/-- Swap a positive `W₀`-code `C_tot` of arity `n + l` into a positive `W₀`-code
`swapBlocksCode n l C_tot` of arity `l + n` using `HasPosExt.pos_ext_swap`. -/
theorem swap_pos_of_pos {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    {X : ZFSet.{u}} (hx₀ : X ∈ W₀) (hXsub₀ : X ⊆ cantorRealsIn W₀)
    (_hpe : HasPosExt W₀ X) {n l : ℕ} {C_tot A_tot : ZFSet.{u}}
    (hCm : C_tot ∈ W₀) (hEv : HasEval W₀ (cantorRealsIn W₀) (zfNat (n + l)) C_tot A_tot)
    (hpos : Positive W₀ X (zfNat (n + l)) (A_tot ∩ tuples W₀ X (zfNat (n + l)))) :
    ∃ A_sw ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (l + n)) (swapBlocksCode n l C_tot) A_sw ∧
      Positive W₀ X (zfNat (l + n)) (A_sw ∩ tuples W₀ X (zfNat (l + n))) := by
  obtain ⟨A_sw, hAsw_m, hAsw_ev, hAsw_iff⟩ := hasEval_swapBlocksCode hCm hEv
  refine ⟨A_sw, hAsw_m, hAsw_ev, fun E hEm hEX hEc ↦ ?_⟩
  obtain ⟨t, htt, htd, hta, htA⟩ := hpos E hEm hEX hEc
  let z := dropLast n t; let u := dropFirst n l t
  have hzt : z ∈ tuples W₀ X (zfNat n) := dropLast_mem_tuples hx₀ htt
  have hut : u ∈ tuples W₀ X (zfNat l) := dropFirst_mem_tuples hx₀ htt
  have hct_ln := concatTuple_mem_tuples hx₀ hut hzt
  have hz_cr := tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega n) hzt
  have hu_cr := tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega l) hut
  have hswap_t : concatTuple n l z u = t := concatTuple_drop hx₀ htt
  have hval : ∀ {a : ℕ} (ha : a < l + n),
      ∃ b : ℕ, b < n + l ∧
        (a < l → b = n + a) ∧ (¬ a < l → b = a - l) ∧
        apply (concatTuple l n u z) (zfNat a) = apply t (zfNat b) := fun {a} ha ↦ by
    by_cases h : a < l
    · refine ⟨n + a, by omega, fun _ ↦ rfl, fun h' ↦ (h' h).elim, ?_⟩
      rw [apply_concatTuple_lt' h]
      exact apply_dropFirst (i := ⟨a, h⟩)
    · refine ⟨a - l, by omega, fun h' ↦ (h h').elim, fun _ ↦ rfl, ?_⟩
      have h1 := apply_concatTuple_add' (l := l) (n := n) (z_l := u) (v := z)
        (i := a - l) (by omega)
      rw [show l + (a - l) = a by omega] at h1
      rw [h1, apply_dropLast ((mem_tuples hx₀ (zfNat_mem_omega (n + l))).mp htt)
        (zfNat_mem_iff.mpr (by omega))]
  refine ⟨concatTuple l n u z, hct_ln, ?_, ?_,
    ZFSet.mem_inter.mpr ⟨(hAsw_iff u hu_cr z hz_cr).mpr (hswap_t ▸ (ZFSet.mem_inter.mp htA).1),
      hct_ln⟩⟩
  · intro i hi j hj hij
    obtain ⟨i', rfl⟩ := index_cases hi; obtain ⟨j', rfl⟩ := index_cases hj
    obtain ⟨bi, hbi, hbi1, hbi2, hei⟩ := hval i'.isLt
    obtain ⟨bj, hbj, hbj1, hbj2, hej⟩ := hval j'.isLt
    rw [hei, hej] at hij
    have hb_eq := zfNat_injective (htd _ (zfNat_mem_iff.mpr hbi) _ (zfNat_mem_iff.mpr hbj) hij)
    congr 1; by_cases h1 : i'.val < l <;> by_cases h2 : j'.val < l
    · have := hbi1 h1; have := hbj1 h2; omega
    · have := hbi1 h1; have := hbj2 h2; omega
    · have := hbi2 h1; have := hbj1 h2; omega
    · have := hbi2 h1; have := hbj2 h2; omega
  · intro i hi hm
    obtain ⟨i', rfl⟩ := index_cases hi
    obtain ⟨bi, hbi, -, -, hei⟩ := hval i'.isLt
    rw [hei] at hm
    exact hta _ (zfNat_mem_iff.mpr hbi) hm

/-! ### 2. `TreePoset.Uniform` concat-inclusion formula for `hden` -/

/-- `u ⊆ t ∧ ∀ q ∈ m, ∀ r ∈ z, ∀ i j y, q = pair i j → r = pair i y → pair j y ∈ t`. -/
def IsConcatIn (u z m t : ZFSet.{u}) : Prop :=
  (∀ p ∈ u, p ∈ t) ∧
  (∀ q ∈ m, ∀ r ∈ z, ∀ i j y,
    q = ZFSet.pair i j → r = ZFSet.pair i y → ZFSet.pair j y ∈ t)

/-- Characterization of `IsConcatIn` on `shiftIdxMap l n`. -/
theorem isConcatIn_iff {W : Set ZFSet.{u}} [TransitiveModel W]
    {X : ZFSet.{u}} (hx : X ∈ W) {l n : ℕ} {u z t : ZFSet.{u}}
    (hu : u ∈ tuples W X (zfNat l)) (hz : z ∈ tuples W (cantorRealsIn W) (zfNat n))
    (ht : t ∈ tuples W (cantorRealsIn W) (zfNat (l + n))) (hXsub : X ⊆ cantorRealsIn W) :
    IsConcatIn u z (shiftIdxMap.{u} l n) t ↔ t = concatTuple l n u z := by
  have huf := (mem_tuples hx (zfNat_mem_omega l)).mp hu
  have hzf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hz
  have htf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp ht
  have hcf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp
    (concatTuple_mem_cantor (tuples_sub_cantor hx hXsub _ (zfNat_mem_omega l) hu) hz)
  constructor
  · rintro ⟨h1, h2⟩
    refine func_ext htf hcf fun idx hidx ↦ ?_
    obtain ⟨k, rfl⟩ := index_cases hidx
    by_cases hk : k.val < l
    · rw [apply_concatTuple_lt' hk]
      exact apply_eq_of_mem (isFunction_of_isFunc htf)
        (h1 _ (pair_apply_mem (isFunction_of_isFunc huf)
          ((dom_eq_of_isFunc huf).symm ▸ zfNat_mem_iff.mpr hk)))
    · have hj : k.val - l < n := by omega
      have h' := apply_concatTuple_add' (l := l) (n := n) (z_l := u) (v := z) (i := k.val - l) hj
      rw [show l + (k.val - l) = k.val by omega] at h'
      rw [h']
      have hm := h2 _ (mem_shiftIdxMap.mpr ⟨⟨k.val - l, hj⟩, rfl,
        congrArg zfNat (by change k.val = l + (k.val - l); omega)⟩)
        _ (pair_apply_mem (isFunction_of_isFunc hzf)
          ((dom_eq_of_isFunc hzf).symm ▸ zfNat_mem_iff.mpr hj))
        _ _ _ rfl rfl
      exact apply_eq_of_mem (isFunction_of_isFunc htf) hm
  · rintro rfl
    refine ⟨fun p hp ↦ ?_, fun q hqm r hrz i j y hq hr ↦ ?_⟩
    · obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (huf.1 hp)
      obtain ⟨k, rfl⟩ := index_cases ha
      have he := apply_eq_of_mem (isFunction_of_isFunc huf) hp
      rw [← he, ← apply_concatTuple_lt' k.isLt]
      exact pair_apply_mem (isFunction_of_isFunc hcf)
        ((dom_eq_of_isFunc hcf).symm ▸ zfNat_mem_iff.mpr (by omega))
    · subst hq; subst hr
      obtain ⟨k, rfl, rfl⟩ := mem_shiftIdxMap.mp hqm
      have he := apply_eq_of_mem (isFunction_of_isFunc hzf) hrz
      rw [← he, ← apply_concatTuple_add' (l := l) (n := n) (z_l := u) (v := z) k.isLt]
      exact pair_apply_mem (isFunction_of_isFunc hcf)
        ((dom_eq_of_isFunc hcf).symm ▸ zfNat_mem_iff.mpr (by omega))

/-- `TreePoset.Uniform` formula for `∀ u ∈ ρ 0, u ∈ ρ 1 → ∃ t ∈ ρ 4, IsConcatIn u (ρ 2) (ρ 3) t`. -/
theorem uniform_concat_sub :
    TreePoset.Uniform.{u} fun _ _ ρ ↦
      ∀ u ∈ ρ 0, u ∈ ρ 1 → ∃ t ∈ ρ 4, IsConcatIn u (ρ 2) (ρ 3) t := by
  have hp_mem : ∀ a b f : ℕ, Forcing.PureDelta0.{u} fun ρ ↦ ZFSet.pair (ρ a) (ρ b) ∈ ρ f :=
    fun a b f ↦ (Forcing.PureDelta0.bex f (Forcing.PureDelta0.isPair (a + 1) (b + 1) 0)).of_iff
      fun ρ ↦ ⟨fun ⟨_, hp, he⟩ ↦ (he : _ = ZFSet.pair (ρ a) (ρ b)) ▸ hp,
        fun hp ↦ ⟨_, hp, rfl⟩⟩
  have hci : Forcing.PureDelta0.{u} fun ρ ↦ IsConcatIn (ρ 1) (ρ 4) (ρ 5) (ρ 0) :=
    ((Forcing.PureDelta0.ball 1 (Forcing.PureDelta0.mem 0 1)).and
      (Forcing.PureDelta0.ball 5 (Forcing.PureDelta0.ball 5 (Forcing.PureDelta0.ball 1
        (Forcing.PureDelta0.ball 0 (Forcing.PureDelta0.ball 3 (Forcing.PureDelta0.ball 0
          (Forcing.PureDelta0.ball 4 (Forcing.PureDelta0.ball 0
            (Forcing.PureDelta0.imp (Forcing.PureDelta0.isPair 4 2 7)
              (Forcing.PureDelta0.imp (Forcing.PureDelta0.isPair 4 0 6)
                (hp_mem 2 0 8)))))))))))).of_iff fun ρ ↦ by
      simp only [envCons]
      refine and_congr_right fun _ ↦ ⟨fun h q hq r hr i j y hq' hr' ↦ ?_,
        fun h q hq r hr _ _ i _ _ _ j _ _ _ y _ hq' hr' ↦ h q hq r hr i j y hq' hr'⟩
      have h1 : {i, j} ∈ q := hq' ▸ (by
        unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      have h2 : {i, y} ∈ r := hr' ▸ (by
        unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      exact h q hq r hr {i, j} h1 i (ZFSet.mem_insert _ _) {i, j} h1 j
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
        {i, y} h2 y (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)) hq' hr'
  exact (TreePoset.Uniform.bounded (Forcing.PureDelta0.ball 0
    (Forcing.PureDelta0.imp (Forcing.PureDelta0.mem 0 2)
      (Forcing.PureDelta0.bex 5 hci)))).of_iff fun _ _ _ _ ↦ by simp only [envCons]

/-! ### 3. Zero-arity corollaries and `towerRO_case2_borel_step` -/

/-- `n = 0` version of `code_imp_of_sub_padLeft`, directly from `R.code_nonpos_false 0 l`. -/
theorem code_imp_of_sub_zero {S : RemapStageData s c P_tag δ} (R : TowerRO S)
    {l : ℕ} {G₀ G_l : Set ZFSet.{u}}
    (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    (hG_l : IsGeneric (roPoset (S.iters (l + 0)).poset) G_l)
    (hproj₀ : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + 0))) G_l = G₀)
    {C₁ A₁ C₂ A₂ : ZFSet.{u}}
    (hC₁ : C₁ ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
    (hC₂ : C₂ ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
    (hE₁ : HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier) (zfNat l) C₁ A₁)
    (hE₂ : HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier) (zfNat l) C₂ A₂)
    (hsub : A₁ ∩ tuples (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X (zfNat l) ⊆
      A₂ ∩ tuples (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X (zfNat l))
    (h1 : evalCodeOn (s.middle.extend (roPoset (S.iters (l + 0)).poset) hG_l).carrier l C₁
      (takeFirst l 0 (val G_l (iterZName S (l + 0))))) :
    evalCodeOn (s.middle.extend (roPoset (S.iters (l + 0)).poset) hG_l).carrier l C₂
      (takeFirst l 0 (val G_l (iterZName S (l + 0)))) := by
  let W₀ := (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
  let W_l := (s.middle.extend (roPoset (S.iters (l + 0)).poset) hG_l).carrier
  have hMW₀ : s.middle.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  have hW₀_l : W₀ ⊆ W_l := by
    have hπ := R.toReadTableTower.proj 0 (l + 0)
    have hGc : IsGeneric (roPoset (S.iters (0 + (l + 0))).poset) G_l := by
      simpa [Nat.zero_add] using hG_l
    have hs := projImage_ext_sub hπ hGc
    have h1' : W₀ = (s.middle.extend _ (projImage_generic hπ hGc)).carrier := by
      have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (_ : H₁ = H₂)
          (a : IsGeneric (roPoset (S.iters 0).poset) H₁)
          (b : IsGeneric (roPoset (S.iters 0).poset) H₂),
          (s.middle.extend _ a).carrier = (s.middle.extend _ b).carrier := by
        rintro _ _ rfl _ _; rfl
      exact aux hproj₀.symm hG₀ (projImage_generic hπ hGc)
    have h2' : (s.middle.extend _ hGc).carrier = W_l := by
      have aux : ∀ {a b : ℕ} (_ : a = b)
          (a1 : IsGeneric (roPoset (S.iters a).poset) G_l)
          (a2 : IsGeneric (roPoset (S.iters b).poset) G_l),
          (s.middle.extend _ a1).carrier = (s.middle.extend _ a2).carrier := by
        rintro _ _ rfl _ _; rfl
      exact aux (Nat.zero_add (l + 0)) hGc hG_l
    exact fun x hx ↦ h2' ▸ hs (h1' ▸ hx)
  by_contra h2
  have hx₀ : c.X ∈ W₀ := hMW₀ (s.ground_sub c.mem_X)
  have hXsub₀ : c.X ⊆ cantorRealsIn W₀ :=
    (baseTowerLift s c).X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMW₀)
  let Cd := pairInterCode W₀ l C₁ (negCode C₂)
  have hCd_ev := hasEval_pairInterCode cantorRealsIn_mem hC₁ (negCode_mem hC₂) hE₁
    (hasEval_negCode cantorRealsIn_mem hE₂)
  have hnp : ¬ Positive W₀ c.X (zfNat l)
      ((A₁ ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat l) \ A₂)) ∩ tuples W₀ c.X (zfNat l)) :=
    fun hp ↦ by
      obtain ⟨t, htt, _, _, ht⟩ := hp ∅ (empty_mem W₀) (ZFSet.empty_subset _) isCountableIn_empty
      exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp ht).1).2).2
        (ZFSet.mem_inter.mp (hsub (ZFSet.mem_inter.mpr
          ⟨(ZFSet.mem_inter.mp (ZFSet.mem_inter.mp ht).1).1, htt⟩))).1
  have hGc : IsGeneric (roPoset (S.iters (0 + l)).poset) G_l := by
    have aux : ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G_l →
        IsGeneric (roPoset (S.iters b).poset) G_l := by rintro _ _ rfl; exact id
    exact aux (by omega) hG_l
  have hpr : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 l)) G_l = G₀ := by
    have aux : ∀ {a b : ℕ} (_ : a = b),
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 a)) G_l =
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 b)) G_l := by
      rintro _ _ rfl; rfl
    exact (aux (by omega)).trans hproj₀
  have hfail := R.code_nonpos_false 0 l G₀ hG₀ Cd _
    (pairInterCode_mem_bcl hC₁ (negCode_mem hC₂))
    (hasEval_trace hx₀ hXsub₀ hCd_ev) hnp G_l hGc hpr
  have htf_eq : takeFirst l 0 (val G_l (iterZName S (l + 0))) =
      dropFirst 0 l (val G_l (iterZName S (0 + l))) := by
    have aux : ∀ {a b : ℕ} (_ : a = b) (hb : b = l)
        (h1 : IsGeneric (roPoset (S.iters a).poset) G_l)
        (h2 : IsGeneric (roPoset (S.iters b).poset) G_l),
        takeFirst l 0 (val G_l (iterZName S a)) = dropFirst 0 l (val G_l (iterZName S b)) := by
      rintro _ _ rfl rfl h1 h2
      have hz := iterZName_mem_tuples S _ h1
      rw [dropFirst_zero_eq_fls cantorRealsIn_mem hz]
      exact func_ext
        ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mpr (tuple_func fun i : Fin _ ↦
            apply_mem_codomain ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp hz)
              (index_mem ⟨i.val, by omega⟩))))
        ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp hz) fun idx hi ↦ by
          obtain ⟨k, rfl⟩ := index_cases hi
          change apply (zfFinSeq _ fun j ↦ apply (val G_l (iterZName S _)) (zfNat j.val))
            (zfNat k.val) = _
          exact tuple_apply _ k
    exact aux (by omega) (Nat.zero_add l) hG_l hGc
  have hcast : ∀ {a b : ℕ} (_ : a = b) (h1 : IsGeneric (roPoset (S.iters a).poset) G_l)
      (h2 : IsGeneric (roPoset (S.iters b).poset) G_l) (z : ZFSet.{u}),
      evalCodeOn (s.middle.extend (roPoset (S.iters a).poset) h1).carrier l Cd z →
      evalCodeOn (s.middle.extend (roPoset (S.iters b).poset) h2).carrier l Cd z := by
    rintro _ _ rfl _ _ _; exact id
  apply hfail
  rw [← htf_eq]
  refine hcast (by omega) hG_l hGc _ ?_
  obtain ⟨_, _, hE₂_l⟩ := hasEval_cantor_lift hW₀_l hC₂ hE₂
  have htf_cr : takeFirst l 0 (val G_l (iterZName S (l + 0))) ∈
      tuples W_l (cantorRealsIn W_l) (zfNat l) :=
    (mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mpr (tuple_func fun i : Fin l ↦
      apply_mem_codomain ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + 0))).mp
        (iterZName_mem_tuples S (l + 0) hG_l)) (index_mem ⟨i.val, by omega⟩))
  exact (evalCodeOn_pairInterCode_sub hW₀_l l hC₁ (negCode_mem hC₂) hE₁
    (hasEval_negCode cantorRealsIn_mem hE₂)).mpr
    ⟨h1, (evalCodeOn_negCode hE₂_l htf_cr).mpr h2⟩

/-- `n = 0` version of `pos_inter_of_both_eval_padLeft`, directly from `R.code_nonpos_false 0 l`. -/
theorem pos_inter_of_both_eval_zero {S : RemapStageData s c P_tag δ} (R : TowerRO S)
    {l : ℕ} {G₀ G_l : Set ZFSet.{u}}
    (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    (hG_l : IsGeneric (roPoset (S.iters (l + 0)).poset) G_l)
    (hproj₀ : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + 0))) G_l = G₀)
    {C₁ A₁ C₂ A₂ : ZFSet.{u}}
    (hC₁ : C₁ ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
    (hC₂ : C₂ ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
    (hE₁ : HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier) (zfNat l) C₁ A₁)
    (hE₂ : HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier) (zfNat l) C₂ A₂)
    (h1 : evalCodeOn (s.middle.extend (roPoset (S.iters (l + 0)).poset) hG_l).carrier l C₁
      (takeFirst l 0 (val G_l (iterZName S (l + 0)))))
    (h2 : evalCodeOn (s.middle.extend (roPoset (S.iters (l + 0)).poset) hG_l).carrier l C₂
      (takeFirst l 0 (val G_l (iterZName S (l + 0))))) :
    Positive (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X (zfNat l)
      ((A₁ ∩ tuples (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X (zfNat l)) ∩
       (A₂ ∩ tuples (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X (zfNat l))) := by
  let W₀ := (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
  let W_l := (s.middle.extend (roPoset (S.iters (l + 0)).poset) hG_l).carrier
  have hMW₀ : s.middle.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  have hW₀_l : W₀ ⊆ W_l := by
    have hπ := R.toReadTableTower.proj 0 (l + 0)
    have hGc : IsGeneric (roPoset (S.iters (0 + (l + 0))).poset) G_l := by
      simpa [Nat.zero_add] using hG_l
    have hs := projImage_ext_sub hπ hGc
    have h1' : W₀ = (s.middle.extend _ (projImage_generic hπ hGc)).carrier := by
      have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (_ : H₁ = H₂)
          (a : IsGeneric (roPoset (S.iters 0).poset) H₁)
          (b : IsGeneric (roPoset (S.iters 0).poset) H₂),
          (s.middle.extend _ a).carrier = (s.middle.extend _ b).carrier := by
        rintro _ _ rfl _ _; rfl
      exact aux hproj₀.symm hG₀ (projImage_generic hπ hGc)
    have h2' : (s.middle.extend _ hGc).carrier = W_l := by
      have aux : ∀ {a b : ℕ} (_ : a = b)
          (a1 : IsGeneric (roPoset (S.iters a).poset) G_l)
          (a2 : IsGeneric (roPoset (S.iters b).poset) G_l),
          (s.middle.extend _ a1).carrier = (s.middle.extend _ a2).carrier := by
        rintro _ _ rfl _ _; rfl
      exact aux (Nat.zero_add (l + 0)) hGc hG_l
    exact fun x hx ↦ h2' ▸ hs (h1' ▸ hx)
  by_contra hnp
  have hx₀ : c.X ∈ W₀ := hMW₀ (s.ground_sub c.mem_X)
  have hXsub₀ : c.X ⊆ cantorRealsIn W₀ :=
    (baseTowerLift s c).X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMW₀)
  let Ci := pairInterCode W₀ l C₁ C₂
  have hCi_ev := hasEval_pairInterCode cantorRealsIn_mem hC₁ hC₂ hE₁ hE₂
  have hnp' : ¬ Positive W₀ c.X (zfNat l) ((A₁ ∩ A₂) ∩ tuples W₀ c.X (zfNat l)) := fun hp ↦
    hnp (positive_mono hp fun _ hz ↦
      ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hz).1).1,
        (ZFSet.mem_inter.mp hz).2⟩,
       ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hz).1).2,
        (ZFSet.mem_inter.mp hz).2⟩⟩)
  have hGc : IsGeneric (roPoset (S.iters (0 + l)).poset) G_l := by
    have aux : ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G_l →
        IsGeneric (roPoset (S.iters b).poset) G_l := by rintro _ _ rfl; exact id
    exact aux (by omega) hG_l
  have hpr : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 l)) G_l = G₀ := by
    have aux : ∀ {a b : ℕ} (_ : a = b),
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 a)) G_l =
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 b)) G_l := by
      rintro _ _ rfl; rfl
    exact (aux (by omega)).trans hproj₀
  have hfail := R.code_nonpos_false 0 l G₀ hG₀ Ci _ (pairInterCode_mem_bcl hC₁ hC₂)
    (hasEval_trace hx₀ hXsub₀ hCi_ev) hnp' G_l hGc hpr
  have htf_eq : takeFirst l 0 (val G_l (iterZName S (l + 0))) =
      dropFirst 0 l (val G_l (iterZName S (0 + l))) := by
    have aux : ∀ {a b : ℕ} (_ : a = b) (hb : b = l)
        (h1 : IsGeneric (roPoset (S.iters a).poset) G_l)
        (h2 : IsGeneric (roPoset (S.iters b).poset) G_l),
        takeFirst l 0 (val G_l (iterZName S a)) = dropFirst 0 l (val G_l (iterZName S b)) := by
      rintro _ _ rfl rfl h1 h2
      have hz := iterZName_mem_tuples S _ h1
      rw [dropFirst_zero_eq_fls cantorRealsIn_mem hz]
      exact func_ext
        ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mpr (tuple_func fun i : Fin _ ↦
            apply_mem_codomain ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp hz)
              (index_mem ⟨i.val, by omega⟩))))
        ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp hz) fun idx hi ↦ by
          obtain ⟨k, rfl⟩ := index_cases hi
          change apply (zfFinSeq _ fun j ↦ apply (val G_l (iterZName S _)) (zfNat j.val))
            (zfNat k.val) = _
          exact tuple_apply _ k
    exact aux (by omega) (Nat.zero_add l) hG_l hGc
  have hcast : ∀ {a b : ℕ} (_ : a = b) (h1 : IsGeneric (roPoset (S.iters a).poset) G_l)
      (h2 : IsGeneric (roPoset (S.iters b).poset) G_l) (z : ZFSet.{u}),
      evalCodeOn (s.middle.extend (roPoset (S.iters a).poset) h1).carrier l Ci z →
      evalCodeOn (s.middle.extend (roPoset (S.iters b).poset) h2).carrier l Ci z := by
    rintro _ _ rfl _ _ _; exact id
  apply hfail
  rw [← htf_eq]
  exact hcast (by omega) hG_l hGc _
    ((evalCodeOn_pairInterCode_sub hW₀_l l hC₁ hC₂ hE₁ hE₂).mpr ⟨h1, h2⟩)

end TopologyByExample.Forcing.CaptureWideModels
