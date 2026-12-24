/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtZero
public import TopologyByExample.Forcing.CaptureTheta.RectBorel
public import TopologyByExample.Forcing.CaptureTheta.StartTower

/-!
# Unconditional `δ = ∅` base case `IndExtState.zero` for `2 Q S`

Proves every field of `IndExtState` at the empty cut `δ = ∅`:

1. `zero_iter_carrier_eq`: forcing with `((RemapStageData.zero s c P_tag).iters 0).poset`
   leaves `s.middle.carrier` unchanged (via `baseIsoZero` and
   `extraZero_zero_lift_ext`).
2. `hasPosExt_zero`, `sections_zero`, `localizes_zero`: transported across
   `fixed_closed (chain_prep aleph2In_mem) s.generic` from
   `HasPosExt.of_construction c`, `CaptureTraces.sections c`, and
   `LocalizesIn.refl`.
3. `elemSubmodel_subset_of_isCountableIn`: every countable set `A ∈ N`
   (for `N ≺ H(θ)^V` with `aleph1In V ∈ θ`) satisfies `A ⊆ N`.
4. `exists_elem_max_antichain_countable`: under `HasCCC V P`, every dense
   `E ∈ N` contains a maximal antichain `A ∈ N` with `A ⊆ N`.
5. `hasIndGen_zero`: for every distinct `x ∈ tuples s.middle c.X n` avoiding
   `N`, the filter `{ (a, ∅) | a ∈ N ∧ On (zfNat n) x a }` is
   `(S₀.iters n).poset`-generic over `N` (proved via maximal antichain `A ∈ N`,
   `CaptureTraces.represent`, and `CaptureTraces.late_rectangle`).
6. `hasElemExt_zero`: proved via `CaptureTraces.late_rectangle` on the tail
   `dropFirst n k a_q` of `q = (a_q, ∅)`.
7. `IndExtState.zero`: packages all fields into `IndExtState s c P_tag ∅ θ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet ZFFormula

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {θ : ZFSet.{u}}

/-! ### 1. Reusable `H(θ)` elementarity helpers -/

/-- Every set `A ∈ N` (with `N ≺ H(θ)^V`, `θ` regular uncountable,
`ω ∈ θ`) that is countable in `V` satisfies `A ⊆ N`. -/
theorem elemSubmodel_subset_of_isCountableIn {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ N A : ZFSet.{u}} (hθM : θ ∈ V) (hθReg : IsRegularCardinalIn V θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn V θ) N)
    (hAN : A ∈ N) (hAc : IsCountableIn V A) : A ⊆ N :=
  elemSubmodel_countable_subset hθM hθReg hωθ hEl hAN hAc

/-- Helper: `ω ∈ θ` whenever `aleph1In V ∈ θ` and `θ` is a cardinal in `V`. -/
theorem omega_mem_of_aleph1_mem {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ : ZFSet.{u}} (hθReg : IsRegularCardinalIn V θ) (h1θ : aleph1In V ∈ θ) :
    ZFSet.omega.{u} ∈ θ := by
  have hω1 : ZFSet.omega.{u} ∈ aleph1In V := by
    rcases isOrdinal_omega.mem_trichotomous (isOrdinal_aleph1In (M := V)) with h | h | h
    · exact h
    · exact (not_isCountableIn_aleph1In (h ▸ isCountableIn_omega)).elim
    · exact (not_isCountableIn_aleph1In (M := V) (isCountableIn_of_subset (M := V) aleph1In_mem
        (TransitiveModel.omega_mem (M := V))
        (isOrdinal_omega.isTransitive _ h) (isCountableIn_omega (M := V)))).elim
  exact hθReg.1.1.isTransitive (aleph1In V) h1θ hω1

/-- Under `HasCCC V P`, every dense subset `E ∈ N` of `P` (with `P.P, P.le ∈ N`)
contains a maximal antichain `A ∈ N` of `P` satisfying `A ⊆ N`. -/
theorem exists_elem_max_antichain_countable {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : ForcingPoset V} (hccc : HasCCC V P)
    {θ N E : ZFSet.{u}} (hθM : θ ∈ V) (hθReg : IsRegularCardinalIn V θ)
    (h1θ : aleph1In V ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn V θ) N)
    (hPN : P.P ∈ N) (hLN : P.le ∈ N) (hEN : E ∈ N)
    (hEP : E ⊆ P.P) (hED : P.IsDense E) :
    ∃ A ∈ N, A ⊆ E ∧ A ⊆ N ∧ IsCountableIn V A ∧ P.IsAntichain A ∧
      ∀ r ∈ P.P, ∃ a ∈ A, P.Compat r a := by
  let H := heredCardLtIn V θ
  have hHTrans : H.IsTransitive := heredCardLtIn_isTransitive hθM hθReg.1
  have hωθ : ZFSet.omega.{u} ∈ θ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEM : E ∈ V := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hEN)).1
  have hPM : P.P ∈ V := P.P_mem
  have hLM : P.le ∈ V := P.le_mem
  -- PureDelta0 encoding of maximal antichain contained in `E`:
  -- params: `0 ↦ A, 1 ↦ E, 2 ↦ P.P, 3 ↦ P.le`.
  have hMA : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ a ∈ ρ 0, a ∈ ρ 1) ∧
      (∀ p ∈ ρ 0, ∀ q ∈ ρ 0, p ≠ q →
        ¬ ∃ w ∈ ρ 2, ZFSet.pair w p ∈ ρ 3 ∧ ZFSet.pair w q ∈ ρ 3) ∧
      (∀ r ∈ ρ 2, ∃ a ∈ ρ 0, ∃ w ∈ ρ 2, ZFSet.pair w r ∈ ρ 3 ∧ ZFSet.pair w a ∈ ρ 3) :=
    ((PureDelta0.ball 0 (PureDelta0.mem 0 2)).and
      ((PureDelta0.ball 0 (PureDelta0.ball 1
        (PureDelta0.imp (PureDelta0.not (PureDelta0.eq 1 0))
          (PureDelta0.not (PureDelta0.bex 4
            ((PureDelta0.pair_mem 0 2 6).and (PureDelta0.pair_mem 0 1 6))))))).and
       (PureDelta0.ball 2 (PureDelta0.bex 1
         (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 2 6).and (PureDelta0.pair_mem 0 1 6))))))).of_iff
      fun ρ ↦ by
        simp only [envCons_zero, envCons_succ]
  obtain ⟨φ, -, hφ⟩ := hMA
  let ρ : ℕ → ZFSet.{u} := fun i ↦ match i with | 0 => E | 1 => P.P | _ => P.le
  have hρN : ∀ i, ρ i ∈ N := fun i ↦ by rcases i with _ | _ | _ <;> assumption
  have hρH : ∀ i, ρ i ∈ H := fun i ↦ hEl.1 (hρN i)
  obtain ⟨A₀, hA₀a, hA₀E, hA₀m⟩ := exists_max_antichain_in_subset P hEM hEP
  have hA₀_all : ∀ r ∈ P.P, ∃ a ∈ A₀, P.Compat r a := fun r hr ↦ by
    obtain ⟨e, heE, her⟩ := hED r hr
    obtain ⟨a, haA, w, hw, hwe, hwa⟩ := hA₀m e heE
    exact ⟨a, haA, w, hw, hwe.trans her, hwa⟩
  have hA₀c : IsCountableIn V A₀ := hccc A₀ (by
    exact ((mem_antichainsIn P).mp hA₀a).1) ((mem_antichainsIn P).mp hA₀a).2
  have hA₀H : A₀ ∈ H :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 ((mem_antichainsIn P).mp hA₀a).1 (hEl.1 hEN) hA₀E
  have hExH : ∃ A ∈ H, Realize { z | z ∈ H } φ (envCons A ρ) := by
    refine ⟨A₀, hA₀H, (hφ { z | z ∈ H } (fun _ _ hu hv ↦ hHTrans _ hu hv) (envCons A₀ ρ)
      (fun i ↦ by cases i with | zero => exact hA₀H | succ j => exact hρH j)).mpr ?_⟩
    exact ⟨hA₀E, fun p hp q hq hne ⟨w, hw, hwp, hwq⟩ ↦
      ((mem_antichainsIn P).mp hA₀a).2.2 p hp q hq hne ⟨w, hw, hwp, hwq⟩,
      fun r hr ↦ hA₀_all r hr⟩
  obtain ⟨A, hAN, hAReal⟩ := elemSubmodel_witness hEl hρN hExH
  have hAprop := (hφ { z | z ∈ H } (fun _ _ hu hv ↦ hHTrans _ hu hv) (envCons A ρ)
    (fun i ↦ by cases i with | zero => exact hEl.1 hAN | succ j => exact hρH j)).mp hAReal
  have hAE : A ⊆ E := fun a ha ↦ hAprop.1 a ha
  have hAac : P.IsAntichain A :=
    ⟨fun a ha ↦ hEP (hAE ha), fun p hp q hq hne ⟨w, hw, hwp, hwq⟩ ↦
      hAprop.2.1 p hp q hq hne ⟨w, hw, hwp, hwq⟩⟩
  have hAM : A ∈ V := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
  have hAc : IsCountableIn V A := hccc A hAM hAac
  have hAsubN : A ⊆ N :=
    elemSubmodel_countable_subset hθM hθReg hωθ hEl hAN hAc
  exact ⟨A, hAN, hAE, hAsubN, hAc, hAac, fun r hr ↦ hAprop.2.2 r hr⟩

/-- Helper: `PureDelta0` encoding of `t ∈ tuples V X (zfNat n) ∧ Distinct (zfNat n) t`. -/
private theorem pureDelta0_isTupleDistinct (n : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.IsFunc (ρ 1) (ρ 2) (ρ 0) ∧
      ∀ i ∈ ρ 1, ∀ j ∈ ρ 1,
        (∀ y ∈ ρ 2, ZFSet.pair i y ∈ ρ 0 → ZFSet.pair j y ∈ ρ 0 → i = j) := by
  have _ := n
  exact ((PureDelta0.isFunc 1 2 0).and
    (PureDelta0.ball 1 (PureDelta0.ball 2
      (PureDelta0.ball 4
        (PureDelta0.imp (PureDelta0.pair_mem 2 0 3)
          (PureDelta0.imp (PureDelta0.pair_mem 1 0 3) (PureDelta0.eq 2 1))))))).of_iff
    fun _ ↦ Iff.rfl

/-- Helper: `rndBinSeqs ∈ H(θ)^V` and `rndBinSeqs ∈ N` for any countable
`N ≺ H(θ)^V` with `aleph1In V ∈ θ`. -/
theorem rndBinSeqs_mem_elemSubmodel {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ N : ZFSet.{u}} (hθM : θ ∈ V) (hθReg : IsRegularCardinalIn V θ)
    (h1θ : aleph1In V ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn V θ) N)
    (hNe : ∃ a, a ∈ N) :
    rndBinSeqs.{u} ∈ N := by
  let H := heredCardLtIn V θ
  have hHTrans : H.IsTransitive := heredCardLtIn_isTransitive hθM hθReg.1
  have hωθ : ZFSet.omega.{u} ∈ θ := omega_mem_of_aleph1_mem hθReg h1θ
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl hNe
  have h2N : zfNat.{u} 2 ∈ N :=
    elemSubmodel_omega_subset hθM hθReg hωθ hEl hNe (zfNat_mem_omega 2)
  have h2H : zfNat.{u} 2 ∈ H := hEl.1 h2N
  have hωH : ZFSet.omega.{u} ∈ H := hEl.1 hωN
  have hrndH : rndBinSeqs.{u} ∈ H := finSeqs_mem_heredCardLtIn hθM hθReg hωθ h2H
  have hQ : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∃ k ∈ ρ 2, ZFSet.IsFunc k (ρ 3) (ρ 0) :=
    (PureDelta0.bex 2 (PureDelta0.isFunc 0 4 1)).of_iff fun ρ ↦ by
      simp only [envCons_zero, envCons_succ]
  obtain ⟨χ, -, hχ⟩ := hQ
  let ρ : ℕ → ZFSet.{u} := fun i ↦ match i with | 0 => ZFSet.omega.{u} | _ => zfNat.{u} 2
  have hρN : ∀ i, ρ i ∈ N := fun i ↦ by cases i <;> assumption
  have hρH : ∀ i, ρ i ∈ H := fun i ↦ hEl.1 (hρN i)
  obtain ⟨F, hFN, hF⟩ := elemSubmodel_witness hEl (φ := .all (.iff (.mem 0 1) χ))
    (ρ := ρ) hρN ⟨rndBinSeqs.{u}, hrndH, by
      simp only [realize_all, realize_iff, realize_mem, Set.mem_ofPred_eq,
        envCons_zero, envCons_succ]
      intro s hsH
      rw [rndBinSeqs, mem_finSeqs]
      exact (hχ { z | z ∈ H } (fun _ _ hu hv ↦ hHTrans _ hu hv)
        (envCons s (envCons rndBinSeqs.{u} ρ))
        (fun i ↦ by rcases i with _ | _ | j <;>
          first | exact hsH | exact hrndH | exact hρH j)).symm⟩
  have hFeq : F = rndBinSeqs.{u} := ZFSet.ext fun s ↦ by
    by_cases hsH : s ∈ H
    · have h := (realize_all { z | z ∈ H } _ _).mp hF s hsH
      simp only [realize_iff, realize_mem, envCons_zero, envCons_succ] at h
      rw [h, rndBinSeqs, mem_finSeqs]
      exact hχ { z | z ∈ H } (fun _ _ hu hv ↦ hHTrans _ hu hv)
        (envCons s (envCons F ρ))
        (fun i ↦ by rcases i with _ | _ | j <;>
          first | exact hsH | exact hEl.1 hFN | exact hρH j)
    · exact ⟨fun h1 ↦ (hsH (hHTrans _ (hEl.1 hFN) h1)).elim,
        fun h1 ↦ (hsH (hHTrans _ hrndH h1)).elim⟩
  rwa [← hFeq]

/-! ### 2. `δ = ∅` extension invariance and trace properties -/

/-- Forcing with `((RemapStageData.zero s c P_tag).iters 0).poset` leaves
`s.middle.carrier` unchanged. -/
theorem zero_iter_carrier_eq (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle)
    {G₀ : Set ZFSet.{u}}
    (hG₀ : IsGeneric ((RemapStageData.zero s c P_tag).iters 0).poset G₀) :
    (s.middle.extend ((RemapStageData.zero s c P_tag).iters 0).poset hG₀).carrier =
      s.middle.carrier := by
  have h1 := ((baseIsoZero s c P_tag 0).extend_preimage_eq hG₀).symm
  have h2 := extraZero_zero_lift_ext c s.ground_sub
    ((baseIsoZero s c P_tag 0).toEmb.preimage_isGeneric hG₀)
  exact h1.trans h2

/-- `HasPosExt` holds at `δ = ∅` in every stage-0 generic extension. -/
theorem hasPosExt_zero (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle)
    (G₀ : Set ZFSet.{u})
    (hG₀ : IsGeneric ((RemapStageData.zero s c P_tag).iters 0).poset G₀) :
    HasPosExt (s.middle.extend ((RemapStageData.zero s c P_tag).iters 0).poset hG₀).carrier
      c.X := by
  have hfix : FixedCounts s.ground.carrier s.middle.carrier :=
    fixed_closed (chain_prep aleph2In_mem) s.generic
  have hpe_m : HasPosExt s.middle.carrier c.X := by
    intro r l S hS
    have hrlw := zfNat_mem_omega (r + l)
    have hlw := zfNat_mem_omega l
    rw [hfix.borel_eq c.mem_X hrlw] at hS
    obtain ⟨D₀, hD₀g, hD₀X, hD₀c, hext⟩ := HasPosExt.of_construction c r l S hS
    refine ⟨D₀, hfix.sub hD₀g, hD₀X, hfix.up hD₀c, fun x hx ↦ ?_⟩
    rw [CaptureEvents.tuples_ext hfix.sub c.mem_X (zfNat_mem_omega r)] at hx
    rw [CaptureEvents.tuples_ext hfix.sub c.mem_X hlw,
      hfix.positive_iff c.mem_X hlw]
    exact hext x hx
  exact hasPosExt_cast_eq (zero_iter_carrier_eq s c P_tag hG₀).symm hpe_m

/-- `Sections` holds at `δ = ∅` in every stage-0 generic extension. -/
theorem sections_zero (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle)
    (G₀ : Set ZFSet.{u})
    (hG₀ : IsGeneric ((RemapStageData.zero s c P_tag).iters 0).poset G₀) :
    CaptureTraces.Sections
      (s.middle.extend ((RemapStageData.zero s c P_tag).iters 0).poset hG₀).carrier c.X := by
  have hfix : FixedCounts s.ground.carrier s.middle.carrier :=
    fixed_closed (chain_prep aleph2In_mem) s.generic
  have hsec_m : CaptureTraces.Sections s.middle.carrier c.X :=
    hfix.sections c.mem_X (CaptureTraces.sections c)
  have haux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → CaptureTraces.Sections W₁ c.X → CaptureTraces.Sections W₂ c.X := by
    rintro _ _ _ _ rfl; exact id
  exact haux (zero_iter_carrier_eq s c P_tag hG₀).symm hsec_m

/-- `LocalizesIn` holds trivially at `δ = ∅` in every stage-0 generic extension. -/
theorem localizes_zero (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle)
    (G₀ : Set ZFSet.{u})
    (hG₀ : IsGeneric ((RemapStageData.zero s c P_tag).iters 0).poset G₀) :
    LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
      (s.middle.extend ((RemapStageData.zero s c P_tag).iters 0).poset hG₀).carrier := by
  have haux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ →
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier W₁ →
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier W₂ := by
    rintro _ _ _ _ rfl; exact id
  exact haux (zero_iter_carrier_eq s c P_tag hG₀).symm LocalizesIn.refl

/-! ### 3. Base-stage Statements 2 and 3 (`hasIndGen_zero`, `hasElemExt_zero`) -/

/-- Helper: `PureDelta0` encoding of `InTreeBody` + `On`:
`∀ i ∈ n, ∀ s ∈ rndBinSeqs, (∀ p ∈ s, ∀ y, p = (k, v) → ...)` — simply
`∀ i ∈ n, ∀ s ∈ rndBinSeqs, s ⊆ apply t i → s ∈ apply a i`,
with params `0 ↦ t, 1 ↦ a, 2 ↦ n, 3 ↦ rndBinSeqs, 4 ↦ X, 5 ↦ J`. -/
private theorem pureDelta0_on :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ i ∈ ρ 2, ∀ s ∈ ρ 3, ∀ y ∈ ρ 4, ∀ T ∈ ρ 5,
        ZFSet.pair i y ∈ ρ 0 → ZFSet.pair i T ∈ ρ 1 →
        (∀ w ∈ s, w ∈ y) → s ∈ T :=
  (PureDelta0.ball 2
    (PureDelta0.ball 4
      (PureDelta0.ball 6
        (PureDelta0.ball 8
          (PureDelta0.imp (PureDelta0.pair_mem 3 1 4)
            (PureDelta0.imp (PureDelta0.pair_mem 3 0 5)
              (PureDelta0.imp (PureDelta0.ball 2 (PureDelta0.mem 0 2))
                (PureDelta0.mem 2 0)))))))).of_iff fun _ ↦ Iff.rfl

set_option linter.longDeclaration false in
/-- Given a maximal antichain `A ∈ N` of `extraZeroLift s c n` (with `A ⊆ N`
and `IsCountableIn s.middle A`), every distinct tuple `x ∈ tuples s.middle c.X n`
avoiding `N` lies on some condition `a ∈ A`. -/
private theorem elem_rect_union_hit {gm : GoodCutModel s θ}
    {S₀ : RemapStageData s c P_tag ∅} {params : ZFSet.{u}} (mp : ModelParams S₀ params gm)
    {n : ℕ} {A : ZFSet.{u}} (hAN : A ∈ gm.middleSubmodel)
    (hAsub : A ⊆ (extraZeroLift s c n).P) (_hAsubN : A ⊆ gm.middleSubmodel)
    (hA_cnt : IsCountableIn s.middle.carrier A)
    (hAmax : ∀ r ∈ (extraZeroLift s c n).P, ∃ a ∈ A, (extraZeroLift s c n).Compat r a) :
    ∀ x ∈ tuples s.middle.carrier c.X (zfNat n),
      Distinct (zfNat n) x →
      CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel →
      ∃ a ∈ A, On (zfNat n) x a := by
  let N := gm.middleSubmodel
  let H := heredCardLtIn s.middle.carrier θ
  have hθM : θ ∈ s.middle.carrier := subset_genericExtension _ s.generic.one_mem gm.theta_mem
  have hθReg : IsRegularCardinalIn s.middle.carrier θ := mp.theta_reg_M
  have h1θ : aleph1In s.middle.carrier ∈ θ := mp.aleph1_lt_theta
  have hωθ : ZFSet.omega.{u} ∈ θ := omega_mem_of_aleph1_mem hθReg h1θ
  have hHTrans : H.IsTransitive := heredCardLtIn_isTransitive hθM hθReg.1
  have hfix : FixedCounts s.ground.carrier s.middle.carrier :=
    fixed_closed (chain_prep aleph2In_mem) s.generic
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnm : zfNat.{u} n ∈ s.middle.carrier := TransitiveModel.trans omega_mem hnw
  have hnN : zfNat.{u} n ∈ N :=
    elemSubmodel_omega_subset hθM hθReg hωθ mp.elem.2.2 ⟨A, hAN⟩ hnw
  have hXN : c.X ∈ N := gm.M₀_subset_middleSubmodel (by
    have h1 := hfix.aleph1; rwa [h1] at h1θ) mp.X_mem
  have hJN : c.J ∈ N := gm.M₀_subset_middleSubmodel (by
    have h1 := hfix.aleph1; rwa [h1] at h1θ) mp.forest_mem
  have hrndN : rndBinSeqs.{u} ∈ N :=
    rndBinSeqs_mem_elemSubmodel hθM hθReg h1θ mp.elem.2.2 ⟨A, hAN⟩
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ mp.elem.2.2 ⟨A, hAN⟩
  have hAM : A ∈ s.middle.carrier :=
    ((mem_heredCardLtIn hθM hθReg.1).mp (mp.elem.2.2.1 hAN)).1
  have hA_g : A ∈ s.ground.carrier :=
    hfix.old _ (extraZero c n).P_mem A hAM hAsub hA_cnt
  have hA_cnt_g : IsCountableIn s.ground.carrier A := hfix.down hA_g hA_cnt
  -- Show in `s.ground` that the complement of `⋃_{a ∈ A} rectSet c n a` is omitted above some `β`.
  have hcov_ex : ∃ D₀ ∈ s.middle.carrier, D₀ ⊆ c.X ∧ IsCountableIn s.middle.carrier D₀ ∧
      ∀ t ∈ tuples s.middle.carrier c.X (zfNat n), Distinct (zfNat n) t →
        CaptureVertices.Avoids (zfNat n) t D₀ → ∃ a ∈ A, On (zfNat n) t a := by
    let F_rect := ZFSet.pairSep (fun a R ↦ R = rectSet c n a) A
      (borel s.ground.carrier c.X (zfNat n))
    have hFr_m : F_rect ∈ s.ground.carrier := by
      have _ := hA_g
      have hBm : borel s.ground.carrier c.X (zfNat n) ∈ s.ground.carrier :=
        borel_mem c.X c.mem_X (zfNat n) (TransitiveModel.trans (M := s.ground.carrier)
          (TransitiveModel.omega_mem (M := s.ground.carrier)) hnw)
      have _ := hBm
      have hTm : tuples s.ground.carrier c.X (zfNat n) ∈ s.ground.carrier :=
        tuples_mem c.X c.mem_X (zfNat n) (TransitiveModel.trans (M := s.ground.carrier)
          (TransitiveModel.omega_mem (M := s.ground.carrier)) hnw)
      have _ := hTm
      have h_on : Definable3 s.ground.carrier On := definable_on (V := s.ground.carrier)
      have h_nm : zfNat.{u} n ∈ s.ground.carrier :=
        TransitiveModel.trans (M := s.ground.carrier)
          (TransitiveModel.omega_mem (M := s.ground.carrier)) hnw
      have _ := h_nm
      have hdef : Definable2 s.ground.carrier fun R a ↦
          ∀ t ∈ s.ground.carrier, t ∈ R ↔
            t ∈ tuples s.ground.carrier c.X (zfNat n) ∧ On (zfNat n) t a := by
        let _ : TransitiveModel s.ground.carrier := s.ground.model
        zfdef [h_on]
      exact pairSep_mem ((hdef.reindex (fun i ↦ match i with | 0 => 1 | _ => 0)).of_iff
        fun ρ hρ ↦ by
          have hrm := rectSet_mem c (n := n) (hρ 0)
          simp only [Function.comp_apply]
          change (∀ t ∈ s.ground.carrier, t ∈ ρ 1 ↔
              t ∈ tuples s.ground.carrier c.X (zfNat n) ∧ On (zfNat n) t (ρ 0)) ↔
            ρ 1 = rectSet c n (ρ 0)
          constructor
          · intro hall; exact ZFSet.ext fun t ↦ by
              by_cases ht : t ∈ s.ground.carrier
              · exact (hall t ht).trans mem_rectSet.symm
              · exact ⟨fun h ↦ (ht (TransitiveModel.trans (hρ 1) h)).elim,
                  fun h ↦ (ht (TransitiveModel.trans hrm h)).elim⟩
          · intro he t _; rw [he, mem_rectSet]) hA_g hBm
    have hFr_f : ZFSet.IsFunc A (borel s.ground.carrier c.X (zfNat n)) F_rect :=
      ⟨Filling.pairSep_subset, fun a ha ↦
        ⟨rectSet c n a, Filling.pair_mem_pairSep.mpr
          ⟨ha, rectSet_borel c (hAsub ha), rfl⟩,
         fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
    let U := ZFSet.sUnion (ran F_rect)
    have hU_b : U ∈ borel s.ground.carrier c.X (zfNat n) :=
      (borel_closed c.mem_X (TransitiveModel.trans omega_mem hnw)).join (ran F_rect)
        (ran_mem hFr_m) (fun R hR ↦ by
          obtain ⟨a, ha⟩ := mem_ran.mp hR; exact (ZFSet.pair_mem_prod.mp (hFr_f.1 ha)).2)
        (countable_range hA_g hA_cnt_g hFr_m hFr_f)
    have hU_mem : ∀ t ∈ tuples s.ground.carrier c.X (zfNat n),
        t ∈ U ↔ ∃ a ∈ A, On (zfNat n) t a := fun t ht ↦ by
      rw [ZFSet.mem_sUnion]; constructor
      · rintro ⟨R, hR, htR⟩
        obtain ⟨a, ha⟩ := mem_ran.mp hR
        have haA := (ZFSet.pair_mem_prod.mp (hFr_f.1 ha)).1
        have hReq : R = rectSet c n a := (Filling.pair_mem_pairSep.mp ha).2.2
        exact ⟨a, haA, (mem_rectSet.mp (hReq ▸ htR)).2⟩
      · rintro ⟨a, ha, hon⟩
        exact ⟨rectSet c n a,
          mem_ran.mpr ⟨a, Filling.pair_mem_pairSep.mpr ⟨ha, rectSet_borel c (hAsub ha), rfl⟩⟩,
          mem_rectSet.mpr ⟨ht, hon⟩⟩
    let R := neg (tuples s.ground.carrier c.X (zfNat n)) U
    have hR_b : R ∈ borel s.ground.carrier c.X (zfNat n) :=
      (borel_closed c.mem_X (TransitiveModel.trans omega_mem hnw)).compl U hU_b
    have hR_np : ¬ Positive s.ground.carrier c.X (zfNat n) R := by
      intro hpos
      obtain ⟨r, hr, hens⟩ := ensures_of_positive c hnw hR_b hpos
      have hrP : r ∈ (extraZero c n).P := c.forest.mem_power.mpr (ZFSet.mem_funs.mp hr)
      obtain ⟨a, ha, w, hw, hwr, hwa⟩ := hAmax r hrP
      obtain ⟨γ, hγ, hE⟩ := hens
      obtain ⟨t, ht_late, hon_w⟩ := late_rectangle c hnw (c.forest.mem_power.mp hw) hγ
      have ht_R : t ∈ R := hE t ht_late (hon_w.mono (c.forest.le_iff.mp hwr).2.2)
      exact (mem_neg.mp ht_R).2 ((hU_mem t ht_late.1).mpr
        ⟨a, ha, hon_w.mono (c.forest.le_iff.mp hwa).2.2⟩)
    have hR_m : R ∈ s.ground.carrier :=
      TransitiveModel.trans (borel_mem _ c.mem_X _ (TransitiveModel.trans omega_mem hnw)) hR_b
    obtain ⟨β, hβ, hrep⟩ := (resolved c hnw hR_b).omit hnw
      (c.forest.mem_power.mp (c.forest.power n).one_mem_P) hR_m
      fun r hr _ hens ↦ hR_np (hens.positive hnw hr)
    refine ⟨c.old β, hfix.sub (c.mem_old hβ), c.old_sub hβ, hfix.up (c.count_old hβ),
      fun t ht hd hav ↦ ?_⟩
    rw [CaptureEvents.tuples_ext hfix.sub c.mem_X hnw] at ht
    have ht_late : Late c (zfNat n) β t := ⟨ht, hd, hav⟩
    have ht_notR := (mem_neg.mp (hrep t ht_late (on_full c n t))).2
    have ht_U : t ∈ U := by
      by_contra hno; exact ht_notR (mem_neg.mpr ⟨ht, hno⟩)
    exact (hU_mem t ht).mp ht_U
  -- Reflect `D₀` and its injection `inj : D₀ ↪ ω` into `N` via `elemSubmodel_witness`!
  -- Params: `0 ↦ D, 1 ↦ inj, 2 ↦ c.X, 3 ↦ ω, 4 ↦ zfNat n, 5 ↦ A, 6 ↦ rndBinSeqs, 7 ↦ c.J`.
  obtain ⟨D₀, hD₀m, hD₀X, hD₀c, hD₀cov⟩ := hcov_ex
  have hD₀H : D₀ ∈ H :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hD₀m (mp.elem.2.2.1 hXN) hD₀X
  obtain ⟨inj₀, hinj₀M, hinj₀⟩ := hD₀c
  have hωH : ZFSet.omega.{u} ∈ H := omega_mem_heredCardLtIn hθM hθReg.1 hωθ
  have hinj₀H : inj₀ ∈ H :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hinj₀M
      (prod_mem_heredCardLtIn hθM hθReg hωθ hD₀H hωH) hinj₀.1.1
  have hP_inj : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ d ∈ ρ 0, d ∈ ρ 2) ∧
      (ZFSet.IsFunc (ρ 0) (ρ 3) (ρ 1) ∧
        ∀ a₁ ∈ ρ 0, ∀ a₂ ∈ ρ 0, ∀ y ∈ ρ 3,
          ZFSet.pair a₁ y ∈ ρ 1 → ZFSet.pair a₂ y ∈ ρ 1 → a₁ = a₂) :=
    ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).and
      ((PureDelta0.isFunc 0 3 1).and
        (PureDelta0.ball 0 (PureDelta0.ball 1
          (PureDelta0.ball 5
            (PureDelta0.imp (PureDelta0.pair_mem 2 0 4)
              (PureDelta0.imp (PureDelta0.pair_mem 1 0 4) (PureDelta0.eq 2 1)))))))).of_iff
      fun _ ↦ Iff.rfl
  have hP_td := pureDelta0_isTupleDistinct.{u} n
  have hP_on := pureDelta0_on.{u}
  obtain ⟨φ_i, -, hφ_i⟩ := hP_inj
  obtain ⟨φ_td, -, hφ_td⟩ := hP_td
  obtain ⟨φ_on, -, hφ_on⟩ := hP_on
  -- Free env: `0 ↦ D, 1 ↦ c.X, 2 ↦ ω, 3 ↦ zfNat n, 4 ↦ A, 5 ↦ rndBinSeqs, 6 ↦ c.J`.
  -- Use `φ_i` on `0 ↦ inj, 1 ↦ D` via reindex, then `all` on `t`.
  have hP_cov : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ d ∈ ρ 1, d ∈ ρ 2) ∧
      (ZFSet.IsFunc (ρ 1) (ρ 3) (ρ 0) ∧
        ∀ a₁ ∈ ρ 1, ∀ a₂ ∈ ρ 1, ∀ y ∈ ρ 3,
          ZFSet.pair a₁ y ∈ ρ 0 → ZFSet.pair a₂ y ∈ ρ 0 → a₁ = a₂) :=
    ((PureDelta0.ball 1 (PureDelta0.mem 0 3)).and
      ((PureDelta0.isFunc 1 3 0).and
        (PureDelta0.ball 1 (PureDelta0.ball 2
          (PureDelta0.ball 5
            (PureDelta0.imp (PureDelta0.pair_mem 2 0 3)
              (PureDelta0.imp (PureDelta0.pair_mem 1 0 3) (PureDelta0.eq 2 1)))))))).of_iff
      fun ρ ↦ by simp only [envCons_zero, envCons_succ]
  have hP_hit : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (ZFSet.IsFunc (ρ 3) (ρ 1) (ρ 0) ∧
        ∀ i ∈ ρ 3, ∀ j ∈ ρ 3,
          (∀ y ∈ ρ 1, ZFSet.pair i y ∈ ρ 0 → ZFSet.pair j y ∈ ρ 0 → i = j)) →
      (∀ i ∈ ρ 3, ∀ y ∈ ρ 2, ZFSet.pair i y ∈ ρ 0 → False) →
      ∃ a ∈ ρ 4,
        ∀ i ∈ ρ 3, ∀ w ∈ ρ 5, ∀ y ∈ ρ 1, ∀ T ∈ ρ 6,
          ZFSet.pair i y ∈ ρ 0 → ZFSet.pair i T ∈ a → (∀ u ∈ w, u ∈ y) → w ∈ T :=
    (((PureDelta0.isFunc 3 1 0).and
        (PureDelta0.ball 3 (PureDelta0.ball 4
          (PureDelta0.ball 3
            (PureDelta0.imp (PureDelta0.pair_mem 2 0 3)
              (PureDelta0.imp (PureDelta0.pair_mem 1 0 3) (PureDelta0.eq 2 1))))))).imp
      ((PureDelta0.ball 3 (PureDelta0.ball 3
          (PureDelta0.imp (PureDelta0.pair_mem 1 0 2) (PureDelta0.not (PureDelta0.eq 0 0))))).imp
        (PureDelta0.bex 4
          (PureDelta0.ball 4 (PureDelta0.ball 7 (PureDelta0.ball 4 (PureDelta0.ball 10
            (PureDelta0.imp (PureDelta0.pair_mem 3 1 5)
              (PureDelta0.imp (PureDelta0.pair_mem 3 0 4)
                (PureDelta0.imp (PureDelta0.ball 2 (PureDelta0.mem 0 2))
                  (PureDelta0.mem 2 0))))))))))).of_iff fun _ ↦ by
      simp only [not_true_eq_false, imp_false]
      exact Iff.rfl
  obtain ⟨χ_i, -, hχ_i⟩ := hP_cov
  obtain ⟨χ_h, -, hχ_h⟩ := hP_hit
  -- Bundle `(D, inj)` as a single pair `p = ZFSet.pair D inj`!
  let Φ : ZFFormula :=
    .ex (.ex (.and (isPair 1 0 2)
      (.and (χ_i.reindex (fun i ↦ match i with | 0 => 0 | 1 => 1 | 2 => 3 | _ => 4))
            (.all (χ_h.reindex (fun i ↦ match i with
              | 0 => 0 | 1 => 4 | 2 => 2 | 3 => 6 | 4 => 7 | 5 => 8 | _ => 9))))))
  let ρ : ℕ → ZFSet.{u} := fun i ↦ match i with
    | 0 => c.X | 1 => ZFSet.omega.{u} | 2 => zfNat n | 3 => A
    | 4 => rndBinSeqs.{u} | _ => c.J
  have hρN : ∀ i, ρ i ∈ N := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ <;> assumption
  have hρH : ∀ i, ρ i ∈ H := fun i ↦ mp.elem.2.2.1 (hρN i)
  have hΦ_iff : ∀ p ∈ H,
      Realize { z | z ∈ H } Φ (envCons p ρ) ↔
      ∃ D ∈ H, ∃ inj ∈ H, p = ZFSet.pair D inj ∧
        D ⊆ c.X ∧ IsInjection D ZFSet.omega.{u} inj ∧
        ∀ t ∈ H, ZFSet.IsFunc (zfNat n) c.X t → Distinct (zfNat n) t →
          CaptureVertices.Avoids (zfNat n) t D → ∃ a ∈ A, On (zfNat n) t a := by
    intro p hpH
    have hT : IsTransitiveClass { z | z ∈ H } := fun _ _ hu hv ↦ hHTrans _ hu hv
    simp only [Φ, realize_ex, realize_and, realize_all, Set.mem_ofPred_eq]
    refine exists_congr fun D ↦ and_congr_right fun hDH ↦
      exists_congr fun inj ↦ and_congr_right fun hinjH ↦ ?_
    have hpe := realize_isPair (M := { z | z ∈ H }) hT (x := 1) (y := 0) (p := 2)
      (ρ := envCons inj (envCons D (envCons p ρ))) hpH
    refine and_congr hpe (Iff.trans (and_congr ?_ ?_) (and_assoc (a := D ⊆ c.X)))
    · let ρ_i : ℕ → ZFSet.{u} := fun i ↦ match i with
        | 0 => inj | 1 => D | 2 => c.X | _ => ZFSet.omega.{u}
      let m_i : ℕ → ℕ := fun i ↦ match i with
        | 0 => 0 | 1 => 1 | 2 => 3 | _ => 4
      have h := hχ_i { z | z ∈ H } hT ρ_i
        (fun i ↦ by rcases i with _ | _ | _ | _ <;>
          first | exact hinjH | exact hDH | exact hρH 0 | exact hρH 1)
      have hren : (envCons inj (envCons D (envCons p ρ))) ∘ m_i = ρ_i := by
        funext i; rcases i with _ | _ | _ | _ <;> rfl
      change Realize { z | z ∈ H } (χ_i.reindex m_i) _ ↔ _
      rw [realize_reindex, hren]
      exact h
    · refine forall₂_congr fun t htH ↦ ?_
      let m_h : ℕ → ℕ := fun i ↦ match i with
        | 0 => 0 | 1 => 4 | 2 => 2 | 3 => 6 | 4 => 7 | 5 => 8 | _ => 9
      let ρ_h : ℕ → ZFSet.{u} := fun i ↦ match i with
        | 0 => t | 1 => c.X | 2 => D | 3 => zfNat n | 4 => A
        | 5 => rndBinSeqs.{u} | _ => c.J
      have henv : (envCons t (envCons inj (envCons D (envCons p ρ)))) ∘ m_h = ρ_h := by
        funext i; rcases i with _ | _ | _ | _ | _ | _ | _ <;> rfl
      change Realize { z | z ∈ H } (χ_h.reindex m_h) _ ↔ _
      rw [realize_reindex, henv]
      have h := hχ_h { z | z ∈ H } hT ρ_h
        (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _ <;>
          first | exact htH | exact hDH | exact hρH 0 | exact hρH 2
                | exact hρH 3 | exact hρH 4 | exact hρH 5)
      rw [h]
      constructor
      · intro h0 htf htd hta
        have h1 : ∀ i ∈ zfNat n, ∀ j ∈ zfNat n, ∀ y ∈ c.X,
            ZFSet.pair i y ∈ t → ZFSet.pair j y ∈ t → i = j :=
          fun i hi j hj y _ h1' h2' ↦
            htd i hi j hj ((apply_eq_of_mem (isFunction_of_isFunc htf) h1').trans
              (apply_eq_of_mem (isFunction_of_isFunc htf) h2').symm)
        have h2 : ∀ i ∈ zfNat n, ∀ y ∈ D, ZFSet.pair i y ∈ t → False :=
          fun i hi y hy hiy ↦
            hta i hi ((apply_eq_of_mem (isFunction_of_isFunc htf) hiy) ▸ hy)
        obtain ⟨a, haA, hon⟩ := h0 ⟨htf, h1⟩ h2
        refine ⟨a, haA, fun i hi w hw hsub ↦ ?_⟩
        have hyX : apply t i ∈ c.X := apply_mem_codomain htf hi
        have hiy : ZFSet.pair i (apply t i) ∈ t :=
          pair_apply_mem (isFunction_of_isFunc htf) ((dom_eq_of_isFunc htf).symm ▸ hi)
        have hTJ : apply a i ∈ c.J := apply_mem_codomain (c.forest.mem_power.mp (hAsub haA)) hi
        have hiT : ZFSet.pair i (apply a i) ∈ a :=
          pair_apply_mem (isFunction_of_isFunc (c.forest.mem_power.mp (hAsub haA)))
            ((dom_eq_of_isFunc (c.forest.mem_power.mp (hAsub haA))).symm ▸ hi)
        exact hon i hi w hw (apply t i) hyX (apply a i) hTJ hiy hiT hsub
      · rintro h0 ⟨htf, h1⟩ h2
        have htd : Distinct (zfNat n) t := fun i hi j hj heq ↦
          h1 i hi j hj (apply t i) (apply_mem_codomain htf hi)
            (pair_apply_mem (isFunction_of_isFunc htf) ((dom_eq_of_isFunc htf).symm ▸ hi))
            (heq ▸ pair_apply_mem (isFunction_of_isFunc htf) ((dom_eq_of_isFunc htf).symm ▸ hj))
        have hta : CaptureVertices.Avoids (zfNat n) t D := fun i hi hD ↦
          h2 i hi (apply t i) hD
            (pair_apply_mem (isFunction_of_isFunc htf) ((dom_eq_of_isFunc htf).symm ▸ hi))
        obtain ⟨a, haA, hon⟩ := h0 htf htd hta
        refine ⟨a, haA, fun i hi w hw y _ T _ hiy hiT hsub ↦ ?_⟩
        have hy_eq := (apply_eq_of_mem (isFunction_of_isFunc htf) hiy).symm
        have hT_eq := (apply_eq_of_mem
          (isFunction_of_isFunc (c.forest.mem_power.mp (hAsub haA))) hiT).symm
        rw [hT_eq]; exact hon i hi w hw (hy_eq ▸ hsub)
  have hp₀H : ZFSet.pair D₀ inj₀ ∈ H := pair_mem_heredCardLtIn hθM hθReg hωθ hD₀H hinj₀H
  obtain ⟨p, hpN, hpR⟩ := elemSubmodel_witness mp.elem.2.2 hρN
    ⟨ZFSet.pair D₀ inj₀, hp₀H, (hΦ_iff _ hp₀H).mpr
      ⟨D₀, hD₀H, inj₀, hinj₀H, rfl, hD₀X, hinj₀,
        fun t htH htf htd hta ↦ hD₀cov t ((mem_tuples (hfix.sub c.mem_X) hnw).mpr htf) htd hta⟩⟩
  obtain ⟨D, hDH, inj, hinjH, hpeq_d, hDX, hinj, hDcov⟩ := (hΦ_iff p (mp.elem.2.2.1 hpN)).mp hpR
  have hDN : D ∈ N := (elemSubmodel_pair_proj_mem hθM hθReg mp.elem.2.2 (hpeq_d ▸ hpN)).1
  have hDc : IsCountableIn s.middle.carrier D :=
    ⟨inj, ((mem_heredCardLtIn hθM hθReg.1).mp hinjH).1, hinj⟩
  have hDsubN : D ⊆ N := elemSubmodel_countable_subset hθM hθReg hωθ mp.elem.2.2 hDN hDc
  intro x hx hd hav
  have hxH : x ∈ H := by
    have hxf := (mem_tuples (hfix.sub c.mem_X) hnw).mp hx
    have hxm : x ∈ s.middle.carrier :=
      TransitiveModel.trans (tuples_mem _ (hfix.sub c.mem_X) _ hnm) hx
    exact subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hxm
      (prod_mem_heredCardLtIn hθM hθReg hωθ (mp.elem.2.2.1 hnN) (mp.elem.2.2.1 hXN)) hxf.1
  exact hDcov x hxH ((mem_tuples (hfix.sub c.mem_X) hnw).mp hx) hd
    fun i hi hD ↦ hav i hi (hDsubN hD)

/-- Helper: `elem_ind_zero_set` for `x ∈ tuples s.middle c.X n` over `N`. -/
private def zeroIndSet (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (n : ℕ) (N x : ZFSet.{u}) : Set ZFSet.{u} :=
  { p | ∃ a ∈ (extraZeroLift s c n).P, a ∈ N ∧ p = ZFSet.pair a ∅ ∧ On (zfNat n) x a }

set_option linter.longDeclaration false in
/-- Base-stage Statement 2 (`IndGenAt`) at `δ = ∅` with `V₀ = ∅`, proved from
`exists_elem_max_antichain_countable`, `elem_rect_union_hit`, and
`incompat_rectSet_empty`. -/
theorem indGenAt_zero (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle) (θ : ZFSet.{u})
    (gm : GoodCutModel s θ) (mp : ModelParams (RemapStageData.zero s c P_tag) ∅ gm)
    (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric ((RemapStageData.zero s c P_tag).iters 0).poset G₀) :
    IndGenAt (RemapStageData.zero s c P_tag) gm G₀ hG₀ ∅ := by
  let S₀ := RemapStageData.zero s c P_tag
  have h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool ∅ := mem_pool.mpr (s.base.empty_valid ∅)
  intro n x hx hd hav _hav0
  let N := gm.middleSubmodel
  let H := heredCardLtIn s.middle.carrier θ
  have hθM : θ ∈ s.middle.carrier := subset_genericExtension _ s.generic.one_mem gm.theta_mem
  have hθReg : IsRegularCardinalIn s.middle.carrier θ := mp.theta_reg_M
  have h1θ : aleph1In s.middle.carrier ∈ θ := mp.aleph1_lt_theta
  have hωθ : ZFSet.omega.{u} ∈ θ := omega_mem_of_aleph1_mem hθReg h1θ
  have hHTrans : H.IsTransitive := heredCardLtIn_isTransitive hθM hθReg.1
  have hfix : FixedCounts s.ground.carrier s.middle.carrier :=
    fixed_closed (chain_prep aleph2In_mem) s.generic
  have h0N : (∅ : ZFSet.{u}) ∈ N := gm.empty_mem_middleSubmodel
  let G_x := zeroIndSet s c n N x
  have hBP_N : (extraZeroLift s c n).P ∈ N := mp.baseP_mem n
  have hBL_N : (extraZeroLift s c n).le ∈ N := mp.baseLe_mem n
  have hsub : ∀ p ∈ G_x, p ∈ (S₀.iters n).poset.P ∧ p ∈ N := by
    rintro p ⟨a, ha, haN, rfl, -⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩,
      elemSubmodel_pair_mem hθM hθReg hωθ mp.elem.2.2 haN h0N⟩
  have hmeets : ∀ E ∈ N, (S₀.iters n).poset.IsDense E → ∃ p ∈ G_x, p ∈ E := by
    intro E hEN hED
    let E₀ := ZFSet.sep (fun a ↦ ZFSet.pair a ∅ ∈ E) (extraZeroLift s c n).P
    have hE₀_m : E₀ ∈ s.middle.carrier := by
      have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (mp.elem.2.2.1 hEN)).1
      have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
      exact sep_mem_of_definable (by zfdef) (extraZeroLift s c n).P_mem
    have hE₀_H : E₀ ∈ H :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hE₀_m (mp.elem.2.2.1 hBP_N) ZFSet.sep_subset
    have hE₀_N : E₀ ∈ N := by
      let φ : ZFFormula := .ex (.and (isPair 1 2 0) (.mem 0 3))
      let ρ_e : ℕ → ZFSet.{u} := fun i ↦ match i with | 0 => ∅ | _ => E
      refine elemSubmodel_sep_mem mp.elem.2.2 hHTrans (φ := φ)
        (ρ := ρ_e) (fun i ↦ by cases i <;> assumption) hBP_N hE₀_H
        ZFSet.sep_subset fun a ha ↦ ?_
      have haH : a ∈ H := hHTrans _ (mp.elem.2.2.1 hBP_N) ha
      have h0H : (∅ : ZFSet.{u}) ∈ H := mp.elem.2.2.1 h0N
      have hpH : ZFSet.pair a ∅ ∈ H := pair_mem_heredCardLtIn hθM hθReg hωθ haH h0H
      simp only [φ, realize_ex, realize_and, realize_mem, Set.mem_ofPred_eq,
        envCons_zero, envCons_succ, E₀, ZFSet.mem_sep]
      refine ⟨fun ⟨_, hm⟩ ↦ ⟨ZFSet.pair a ∅, hpH,
          (realize_isPair (M := { z | z ∈ H }) (fun _ _ hu hv ↦ hHTrans _ hu hv)
            (x := 1) (y := 2) (p := 0)
            (ρ := envCons (ZFSet.pair a ∅) (envCons a ρ_e)) hpH).mpr (by
              simp only [envCons_zero, envCons_succ, ρ_e]),
          hm⟩,
        fun ⟨p, hpH', hpp, hm⟩ ↦ ⟨ha, by
          have heq := (realize_isPair (M := { z | z ∈ H }) (fun _ _ hu hv ↦ hHTrans _ hu hv)
            (x := 1) (y := 2) (p := 0)
            (ρ := envCons p (envCons a ρ_e)) hpH').mp hpp
          simp only [envCons_zero, envCons_succ, ρ_e] at heq
          exact heq ▸ hm⟩⟩
    have hE₀_D : (extraZeroLift s c n).IsDense E₀ := by
      intro a ha
      obtain ⟨p, hpE, hpa⟩ := hED (ZFSet.pair a ∅) (ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩)
      obtain ⟨b, hb, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpa.mem_left
      have hu0 := eq_empty_of_mem_pool_empty hu; subst hu0
      exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, hpE⟩, (PairIter.zero_le_iff _ _).mp hpa⟩
    obtain ⟨A, hAN, hAE₀, hAsubN, hAc, -, hAmax⟩ :=
      exists_elem_max_antichain_countable (extraZeroLift_ccc s c n)
        hθM hθReg h1θ mp.elem.2.2 hBP_N hBL_N hE₀_N ZFSet.sep_subset hE₀_D
    have hAsub : A ⊆ (extraZeroLift s c n).P := fun a ha ↦ (ZFSet.mem_sep.mp (hAE₀ ha)).1
    obtain ⟨a, haA, hon⟩ := elem_rect_union_hit mp hAN hAsub hAsubN hAc hAmax x hx hd hav
    exact ⟨ZFSet.pair a ∅, ⟨a, hAsub haA, hAsubN haA, rfl, hon⟩,
      (ZFSet.mem_sep.mp (hAE₀ haA)).2⟩
  have hone_mem : (S₀.iters n).poset.one ∈ G_x := by
    have h1_base : (extraZeroLift s c n).one ∈ N := by
      have h1_eq : (extraZeroLift s c n).one =
          zfFinSeq n fun _ ↦ rndBinSeqs.{u} := rfl
      -- `one` is the unique top element of `extraZeroLift s c n`!
      have h1H : (extraZeroLift s c n).one ∈ H :=
        hHTrans _ (mp.elem.2.2.1 hBP_N) (extraZeroLift s c n).one_mem_P
      have hP_top : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
          ρ 0 ∈ ρ 1 ∧ ∀ a ∈ ρ 1, ZFSet.pair a (ρ 0) ∈ ρ 2 :=
        ((PureDelta0.mem 0 1).and (PureDelta0.ball 1 (PureDelta0.pair_mem 0 1 3))).of_iff
          fun _ ↦ Iff.rfl
      obtain ⟨φ, -, hφ⟩ := hP_top
      let ρ : ℕ → ZFSet.{u} := fun i ↦ match i with
        | 0 => (extraZeroLift s c n).P | _ => (extraZeroLift s c n).le
      have hρN : ∀ i, ρ i ∈ N := fun i ↦ by cases i <;> assumption
      obtain ⟨o, hoN, hoR⟩ := elemSubmodel_witness mp.elem.2.2 hρN
        ⟨(extraZeroLift s c n).one, h1H,
          (hφ { z | z ∈ H } (fun _ _ hu hv ↦ hHTrans _ hu hv) (envCons _ ρ)
            (fun i ↦ by cases i with
              | zero => exact h1H
              | succ j => exact mp.elem.2.2.1 (hρN j))).mpr
            ⟨(extraZeroLift s c n).one_mem_P, fun a ha ↦ (extraZeroLift s c n).le_one a ha⟩⟩
      have hoP := ((hφ { z | z ∈ H } (fun _ _ hu hv ↦ hHTrans _ hu hv) (envCons o ρ)
        (fun i ↦ by cases i with
          | zero => exact mp.elem.2.2.1 hoN
          | succ j => exact mp.elem.2.2.1 (hρN j))).mp hoR)
      have hoeq : o = (extraZeroLift s c n).one := by
        have h1 : (c.forest.power n).Le (extraZeroLift s c n).one o :=
          hoP.2 _ (extraZeroLift s c n).one_mem_P
        have h2 : (c.forest.power n).Le o (extraZeroLift s c n).one :=
          (extraZeroLift s c n).le_one o hoP.1
        refine func_ext (c.forest.mem_power.mp hoP.1)
          (c.forest.mem_power.mp (extraZeroLift s c n).one_mem_P) fun i hi ↦ ?_
        exact ZFSet.ext fun z ↦
          ⟨fun hz ↦ (c.forest.le_iff.mp h2).2.2 i hi hz,
           fun hz ↦ (c.forest.le_iff.mp h1).2.2 i hi hz⟩
      rwa [← hoeq]
    have hone_pair : (S₀.iters n).poset.one = ZFSet.pair (extraZeroLift s c n).one ∅ := rfl
    refine ⟨(extraZeroLift s c n).one, (extraZeroLift s c n).one_mem_P, h1_base, hone_pair, ?_⟩
    rw [CaptureEvents.tuples_ext hfix.sub c.mem_X (zfNat_mem_omega n)] at hx
    exact on_full c n x
  have hup : ∀ {p q}, p ∈ G_x → q ∈ (S₀.iters n).poset.P → q ∈ N →
      (S₀.iters n).poset.Le p q → q ∈ G_x := by
    rintro p q ⟨a, ha, -, rfl, hon⟩ hqP hqN hle
    obtain ⟨b, hb, u, hu, rfl⟩ := ZFSet.mem_prod.mp hqP
    have hu0 := eq_empty_of_mem_pool_empty hu; subst hu0
    have hbN : b ∈ N := (elemSubmodel_pair_proj_mem hθM hθReg mp.elem.2.2 hqN).1
    have hle' := (PairIter.zero_le_iff _ _).mp hle
    exact ⟨b, hb, hbN, rfl, hon.mono (c.forest.le_iff.mp hle').2.2⟩
  have hdir : ∀ {p q}, p ∈ G_x → q ∈ G_x →
      ∃ r ∈ G_x, (S₀.iters n).poset.Le r p ∧ (S₀.iters n).poset.Le r q := by
    rintro p q ⟨a, ha, haN, rfl, hona⟩ ⟨b, hb, hbN, rfl, honb⟩
    have hpN : ZFSet.pair a ∅ ∈ N :=
      elemSubmodel_pair_mem hθM hθReg hωθ mp.elem.2.2 haN h0N
    have hqN : ZFSet.pair b ∅ ∈ N :=
      elemSubmodel_pair_mem hθM hθReg hωθ mp.elem.2.2 hbN h0N
    let D := ZFSet.sep (fun r ↦
      ((S₀.iters n).poset.Le r (ZFSet.pair a ∅) ∧ (S₀.iters n).poset.Le r (ZFSet.pair b ∅)) ∨
      ¬ (S₀.iters n).poset.Compat r (ZFSet.pair a ∅) ∨
      ¬ (S₀.iters n).poset.Compat r (ZFSet.pair b ∅)) (S₀.iters n).poset.P
    have hDm : D ∈ s.middle.carrier := by
      have _ := (S₀.iters n).poset.P_mem; have _ := (S₀.iters n).poset.le_mem
      have _ : ZFSet.pair a ∅ ∈ s.middle.carrier :=
        TransitiveModel.trans (S₀.iters n).poset.P_mem (ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩)
      have _ : ZFSet.pair b ∅ ∈ s.middle.carrier :=
        TransitiveModel.trans (S₀.iters n).poset.P_mem (ZFSet.pair_mem_prod.mpr ⟨hb, h0_pool⟩)
      exact sep_mem_of_definable
        (by zfdef [CapturePatterns.le_def (S₀.iters n).poset, compat_def (S₀.iters n).poset])
        (S₀.iters n).poset.P_mem
    have hDH : D ∈ H :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDm
        (mp.elem.2.2.1 (mp.iterP_mem n)) ZFSet.sep_subset
    have hDN : D ∈ N := by
      have hP_d : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
          (ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 4 ∧ ZFSet.pair (ρ 0) (ρ 2) ∈ ρ 4) ∨
          (¬ ∃ w ∈ ρ 3, ZFSet.pair w (ρ 0) ∈ ρ 4 ∧ ZFSet.pair w (ρ 1) ∈ ρ 4) ∨
          (¬ ∃ w ∈ ρ 3, ZFSet.pair w (ρ 0) ∈ ρ 4 ∧ ZFSet.pair w (ρ 2) ∈ ρ 4) :=
        (((PureDelta0.pair_mem 0 1 4).and (PureDelta0.pair_mem 0 2 4)).or
          ((PureDelta0.not (PureDelta0.bex 3
            ((PureDelta0.pair_mem 0 1 5).and (PureDelta0.pair_mem 0 2 5)))).or
           (PureDelta0.not (PureDelta0.bex 3
            ((PureDelta0.pair_mem 0 1 5).and (PureDelta0.pair_mem 0 3 5)))))).of_iff
          fun _ ↦ Iff.rfl
      obtain ⟨φ, -, hφ⟩ := hP_d
      let ρ : ℕ → ZFSet.{u} := fun i ↦ match i with
        | 0 => ZFSet.pair a ∅ | 1 => ZFSet.pair b ∅
        | 2 => (S₀.iters n).poset.P | _ => (S₀.iters n).poset.le
      have hρN : ∀ i, ρ i ∈ N := fun i ↦ by
        rcases i with _ | _ | _ | _ <;>
          first | exact hpN | exact hqN | exact mp.iterP_mem n | exact mp.iterLe_mem n
      refine elemSubmodel_sep_mem mp.elem.2.2 hHTrans (φ := φ) hρN (mp.iterP_mem n) hDH
        ZFSet.sep_subset fun r hr ↦ ?_
      rw [ZFSet.mem_sep]
      have h1 := hφ { z | z ∈ H } (fun _ _ hu hv ↦ hHTrans _ hu hv) (envCons r ρ)
        (fun i ↦ by cases i with
          | zero => exact hHTrans _ (mp.elem.2.2.1 (mp.iterP_mem n)) hr
          | succ j => exact mp.elem.2.2.1 (hρN j))
      rw [h1]; exact and_iff_right hr
    have hD_dense : (S₀.iters n).poset.IsDense D := by
      intro w hw
      by_cases h1 : (S₀.iters n).poset.Compat w (ZFSet.pair a ∅)
      · obtain ⟨w₁, hw₁, hw₁w, hw₁a⟩ := h1
        by_cases h2 : (S₀.iters n).poset.Compat w₁ (ZFSet.pair b ∅)
        · obtain ⟨w₂, hw₂, hw₂1, hw₂b⟩ := h2
          exact ⟨w₂, ZFSet.mem_sep.mpr ⟨hw₂, .inl ⟨hw₂1.trans hw₁a, hw₂b⟩⟩, hw₂1.trans hw₁w⟩
        · exact ⟨w₁, ZFSet.mem_sep.mpr ⟨hw₁, .inr (.inr h2)⟩, hw₁w⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inr (.inl h1)⟩, (S₀.iters n).poset.le_refl w hw⟩
    obtain ⟨r, hrG, hrD⟩ := hmeets D hDN hD_dense
    obtain ⟨d, hd_m, hdN, rfl, hond⟩ := hrG
    have hno_inc : ∀ {e}, e ∈ (extraZeroLift s c n).P → e ∈ N → On (zfNat n) x e →
        (S₀.iters n).poset.Compat (ZFSet.pair d ∅) (ZFSet.pair e ∅) := by
      intro e he heN hone
      by_contra hnc
      have hnc_b : ¬ (extraZero c n).Compat d e := fun ⟨w, hw, hwd, hwe⟩ ↦
        hnc ⟨ZFSet.pair w ∅, ZFSet.pair_mem_prod.mpr ⟨hw, h0_pool⟩,
          (PairIter.zero_le_iff _ _).mpr hwd, (PairIter.zero_le_iff _ _).mpr hwe⟩
      obtain ⟨α, hα, hdisj⟩ := incompat_rectSet_empty c hd_m he hnc_b
      -- Reflect `∃ D ∈ H(θ), D ⊆ c.X ∧ IsCountableIn D ∧ ∀ t, ... → ¬ (On t d ∧ On t e)`!
      have hP_d_inc : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
          (ZFSet.IsFunc (ρ 3) (ρ 1) (ρ 0) ∧
            ∀ i ∈ ρ 3, ∀ j ∈ ρ 3,
              (∀ y ∈ ρ 1, ZFSet.pair i y ∈ ρ 0 → ZFSet.pair j y ∈ ρ 0 → i = j)) →
          (∀ i ∈ ρ 3, ∀ y ∈ ρ 2, ZFSet.pair i y ∈ ρ 0 → False) →
          ¬ ((∀ i ∈ ρ 3, ∀ w ∈ ρ 4, ∀ y ∈ ρ 1, ∀ T ∈ ρ 5,
                ZFSet.pair i y ∈ ρ 0 → ZFSet.pair i T ∈ ρ 6 → (∀ u ∈ w, u ∈ y) → w ∈ T) ∧
             (∀ i ∈ ρ 3, ∀ w ∈ ρ 4, ∀ y ∈ ρ 1, ∀ T ∈ ρ 5,
                ZFSet.pair i y ∈ ρ 0 → ZFSet.pair i T ∈ ρ 7 → (∀ u ∈ w, u ∈ y) → w ∈ T)) :=
        (((PureDelta0.isFunc 3 1 0).and
            (PureDelta0.ball 3 (PureDelta0.ball 4
              (PureDelta0.ball 3
                (PureDelta0.imp (PureDelta0.pair_mem 2 0 3)
                  (PureDelta0.imp (PureDelta0.pair_mem 1 0 3) (PureDelta0.eq 2 1))))))).imp
          ((PureDelta0.ball 3 (PureDelta0.ball 3
              (PureDelta0.imp (PureDelta0.pair_mem 1 0 2)
                (PureDelta0.not (PureDelta0.eq 0 0))))).imp
            (PureDelta0.not
              ((PureDelta0.ball 3 (PureDelta0.ball 5 (PureDelta0.ball 3 (PureDelta0.ball 8
                (PureDelta0.imp (PureDelta0.pair_mem 3 1 4)
                  (PureDelta0.imp (PureDelta0.pair_mem 3 0 10)
                    (PureDelta0.imp (PureDelta0.ball 2 (PureDelta0.mem 0 2))
                      (PureDelta0.mem 2 0)))))))).and
               (PureDelta0.ball 3 (PureDelta0.ball 5 (PureDelta0.ball 3 (PureDelta0.ball 8
                (PureDelta0.imp (PureDelta0.pair_mem 3 1 4)
                  (PureDelta0.imp (PureDelta0.pair_mem 3 0 11)
                    (PureDelta0.imp (PureDelta0.ball 2 (PureDelta0.mem 0 2))
                      (PureDelta0.mem 2 0)))))))))))).of_iff fun _ ↦ by
          simp only [not_true_eq_false, imp_false]; exact Iff.rfl
      have hP_inj : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
          (∀ z ∈ ρ 1, z ∈ ρ 2) ∧
          (ZFSet.IsFunc (ρ 1) (ρ 3) (ρ 0) ∧
            ∀ a₁ ∈ ρ 1, ∀ a₂ ∈ ρ 1, ∀ y ∈ ρ 3,
              ZFSet.pair a₁ y ∈ ρ 0 → ZFSet.pair a₂ y ∈ ρ 0 → a₁ = a₂) :=
        ((PureDelta0.ball 1 (PureDelta0.mem 0 3)).and
          ((PureDelta0.isFunc 1 3 0).and
            (PureDelta0.ball 1 (PureDelta0.ball 2
              (PureDelta0.ball 5
                (PureDelta0.imp (PureDelta0.pair_mem 2 0 3)
                  (PureDelta0.imp (PureDelta0.pair_mem 1 0 3) (PureDelta0.eq 2 1)))))))).of_iff
          fun ρ ↦ by simp only [envCons_zero, envCons_succ]
      obtain ⟨χ_d, -, hχ_d⟩ := hP_d_inc
      obtain ⟨χ_i, -, hχ_i⟩ := hP_inj
      have hXN : c.X ∈ N := gm.M₀_subset_middleSubmodel (by
        have h1 := hfix.aleph1; rwa [h1] at h1θ) mp.X_mem
      have hJN : c.J ∈ N := gm.M₀_subset_middleSubmodel (by
        have h1 := hfix.aleph1; rwa [h1] at h1θ) mp.forest_mem
      have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ mp.elem.2.2 ⟨d, hdN⟩
      have hnN : zfNat.{u} n ∈ N :=
        elemSubmodel_omega_subset hθM hθReg hωθ mp.elem.2.2 ⟨d, hdN⟩ (zfNat_mem_omega n)
      have hrndN : rndBinSeqs.{u} ∈ N :=
        rndBinSeqs_mem_elemSubmodel hθM hθReg h1θ mp.elem.2.2 ⟨d, hdN⟩
      let m_i : ℕ → ℕ := fun i ↦ match i with | 0 => 0 | 1 => 1 | 2 => 3 | _ => 4
      let m_d : ℕ → ℕ := fun i ↦ match i with
        | 0 => 0 | 1 => 4 | 2 => 2 | 3 => 6 | 4 => 7 | 5 => 8 | 6 => 9 | _ => 10
      let Φ : ZFFormula :=
        .ex (.ex (.and (isPair 1 0 2)
          (.and (χ_i.reindex m_i) (.all (χ_d.reindex m_d)))))
      let ρ : ℕ → ZFSet.{u} := fun i ↦ match i with
        | 0 => c.X | 1 => ZFSet.omega.{u} | 2 => zfNat n
        | 3 => rndBinSeqs.{u} | 4 => c.J | 5 => d | _ => e
      have hρN : ∀ i, ρ i ∈ N := fun i ↦ by
        rcases i with _ | _ | _ | _ | _ | _ | _ <;> assumption
      have hρH : ∀ i, ρ i ∈ H := fun i ↦ mp.elem.2.2.1 (hρN i)
      have hnw := zfNat_mem_omega n
      have hD₀m : c.old α ∈ s.middle.carrier := hfix.sub (c.mem_old hα)
      have hD₀H : c.old α ∈ H :=
        subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hD₀m (mp.elem.2.2.1 hXN) (c.old_sub hα)
      obtain ⟨inj₀, hinj₀M, hinj₀⟩ := hfix.up (c.count_old hα)
      have hinj₀H : inj₀ ∈ H :=
        subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hinj₀M
          (prod_mem_heredCardLtIn hθM hθReg hωθ hD₀H (mp.elem.2.2.1 hωN)) hinj₀.1.1
      have hT : IsTransitiveClass { z | z ∈ H } := fun _ _ hu hv ↦ hHTrans _ hu hv
      have hp₀H : ZFSet.pair (c.old α) inj₀ ∈ H :=
        pair_mem_heredCardLtIn hθM hθReg hωθ hD₀H hinj₀H
      have hΦ_iff : ∀ p ∈ H, Realize { z | z ∈ H } Φ (envCons p ρ) ↔
          ∃ D ∈ H, ∃ inj ∈ H, p = ZFSet.pair D inj ∧
            D ⊆ c.X ∧ IsInjection D ZFSet.omega.{u} inj ∧
            ∀ t ∈ H, ZFSet.IsFunc (zfNat n) c.X t → Distinct (zfNat n) t →
              CaptureVertices.Avoids (zfNat n) t D →
              ¬ (On (zfNat n) t d ∧ On (zfNat n) t e) := by
        intro p hpH
        simp only [Φ, realize_ex, realize_and, realize_all, Set.mem_ofPred_eq]
        refine exists_congr fun D ↦ and_congr_right fun hDH ↦
          exists_congr fun inj ↦ and_congr_right fun hinjH ↦
            and_congr (realize_isPair hT hpH) (Iff.trans (and_congr ?_ ?_)
              (and_assoc (a := D ⊆ c.X)))
        · let ρ_i : ℕ → ZFSet.{u} := fun i ↦ match i with
            | 0 => inj | 1 => D | 2 => c.X | _ => ZFSet.omega.{u}
          have hren : (envCons inj (envCons D (envCons p ρ))) ∘ m_i = ρ_i := by
            funext i; rcases i with _ | _ | _ | _ <;> rfl
          change Realize { z | z ∈ H } (χ_i.reindex m_i) _ ↔ _
          rw [realize_reindex, hren]
          exact hχ_i { z | z ∈ H } hT ρ_i (fun i ↦ by
            rcases i with _ | _ | _ | _ <;>
              first | exact hinjH | exact hDH | exact hρH 0 | exact hρH 1)
        · refine forall₂_congr fun t htH ↦ ?_
          let ρ_d : ℕ → ZFSet.{u} := fun i ↦ match i with
            | 0 => t | 1 => c.X | 2 => D | 3 => zfNat n | 4 => rndBinSeqs.{u}
            | 5 => c.J | 6 => d | _ => e
          have henv : (envCons t (envCons inj (envCons D (envCons p ρ)))) ∘ m_d = ρ_d := by
            funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ <;> rfl
          change Realize { z | z ∈ H } (χ_d.reindex m_d) _ ↔ _
          rw [realize_reindex, henv]
          rw [hχ_d { z | z ∈ H } hT ρ_d (fun i ↦ by
            rcases i with _ | _ | _ | _ | _ | _ | _ | _ <;>
              first | exact htH | exact hDH | exact hρH 0 | exact hρH 2 | exact hρH 3
                    | exact hρH 4 | exact hρH 5 | exact hρH 6)]
          constructor
          · intro h0 htf htd hta
            have h1 : ∀ i ∈ zfNat n, ∀ j ∈ zfNat n, ∀ y ∈ c.X,
                ZFSet.pair i y ∈ t → ZFSet.pair j y ∈ t → i = j :=
              fun i hi j hj y _ h1' h2' ↦
                htd i hi j hj ((apply_eq_of_mem (isFunction_of_isFunc htf) h1').trans
                  (apply_eq_of_mem (isFunction_of_isFunc htf) h2').symm)
            have h2 : ∀ i ∈ zfNat n, ∀ y ∈ D, ZFSet.pair i y ∈ t → False :=
              fun i hi y hy hiy ↦
                hta i hi ((apply_eq_of_mem (isFunction_of_isFunc htf) hiy) ▸ hy)
            refine fun ⟨hd1, he1⟩ ↦ h0 ⟨htf, h1⟩ h2 ⟨?_, ?_⟩
            · intro i hi w hw y _ T _ hiy hiT hsub
              have hy_eq := (apply_eq_of_mem (isFunction_of_isFunc htf) hiy).symm
              have hT_eq := (apply_eq_of_mem
                (isFunction_of_isFunc (c.forest.mem_power.mp hd_m)) hiT).symm
              rw [hT_eq]; exact hd1 i hi w hw (hy_eq ▸ hsub)
            · intro i hi w hw y _ T _ hiy hiT hsub
              have hy_eq := (apply_eq_of_mem (isFunction_of_isFunc htf) hiy).symm
              have hT_eq := (apply_eq_of_mem
                (isFunction_of_isFunc (c.forest.mem_power.mp he)) hiT).symm
              rw [hT_eq]; exact he1 i hi w hw (hy_eq ▸ hsub)
          · rintro h0 ⟨htf, h1⟩ h2 ⟨hd1, he1⟩
            have htd : Distinct (zfNat n) t := fun i hi j hj heq ↦
              h1 i hi j hj (apply t i) (apply_mem_codomain htf hi)
                (pair_apply_mem (isFunction_of_isFunc htf) ((dom_eq_of_isFunc htf).symm ▸ hi))
                (heq ▸ pair_apply_mem (isFunction_of_isFunc htf)
                  ((dom_eq_of_isFunc htf).symm ▸ hj))
            have hta : CaptureVertices.Avoids (zfNat n) t D := fun i hi hD ↦
              h2 i hi (apply t i) hD
                (pair_apply_mem (isFunction_of_isFunc htf) ((dom_eq_of_isFunc htf).symm ▸ hi))
            refine h0 htf htd hta ⟨?_, ?_⟩
            · intro i hi w hw hsub
              have hiy := pair_apply_mem (isFunction_of_isFunc htf)
                (by rw [dom_eq_of_isFunc htf]; exact hi)
              have hiT := pair_apply_mem (isFunction_of_isFunc (c.forest.mem_power.mp hd_m))
                (by rw [dom_eq_of_isFunc (c.forest.mem_power.mp hd_m)]; exact hi)
              exact hd1 i hi w hw _ (apply_mem_codomain htf hi) _
                (apply_mem_codomain (c.forest.mem_power.mp hd_m) hi) hiy hiT hsub
            · intro i hi w hw hsub
              have hiy := pair_apply_mem (isFunction_of_isFunc htf)
                (by rw [dom_eq_of_isFunc htf]; exact hi)
              have hiT := pair_apply_mem (isFunction_of_isFunc (c.forest.mem_power.mp he))
                (by rw [dom_eq_of_isFunc (c.forest.mem_power.mp he)]; exact hi)
              exact he1 i hi w hw _ (apply_mem_codomain htf hi) _
                (apply_mem_codomain (c.forest.mem_power.mp he) hi) hiy hiT hsub
      obtain ⟨p_d, hpdN, hpdR⟩ := elemSubmodel_witness mp.elem.2.2 hρN
        ⟨ZFSet.pair (c.old α) inj₀, hp₀H, (hΦ_iff _ hp₀H).mpr
          ⟨c.old α, hD₀H, inj₀, hinj₀H, rfl, c.old_sub hα, hinj₀,
            fun t _ htf htd hta ↦
              hdisj t ⟨(mem_tuples c.mem_X hnw).mpr htf, htd, hta⟩⟩⟩
      obtain ⟨D_w, _, inj_w, hinjH_w, hpeq, _, hinj_w, hDcov⟩ :=
        (hΦ_iff p_d (mp.elem.2.2.1 hpdN)).mp hpdR
      have hDwN : D_w ∈ N := (elemSubmodel_pair_proj_mem hθM hθReg mp.elem.2.2 (hpeq ▸ hpdN)).1
      have hDw_sub : D_w ⊆ N :=
        elemSubmodel_countable_subset hθM hθReg hωθ mp.elem.2.2 hDwN
          ⟨inj_w, ((mem_heredCardLtIn hθM hθReg.1).mp hinjH_w).1, hinj_w⟩
      have hxH : x ∈ H := by
        have hxf := (mem_tuples (hfix.sub c.mem_X) hnw).mp hx
        have hxm := TransitiveModel.trans
          (tuples_mem _ (hfix.sub c.mem_X) _ (TransitiveModel.trans omega_mem hnw)) hx
        exact subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hxm
          (prod_mem_heredCardLtIn hθM hθReg hωθ (mp.elem.2.2.1 hnN) (mp.elem.2.2.1 hXN)) hxf.1
      have hDcov_res := hDcov x hxH ((mem_tuples (hfix.sub c.mem_X) hnw).mp hx) hd
        (fun i hi hm ↦ hav i hi (hDw_sub hm))
      exact (hDcov_res ⟨hond, hone⟩).elim
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨h1, h2⟩ | h1 | h2
    · exact ⟨ZFSet.pair d ∅, ⟨d, hd_m, hdN, rfl, hond⟩, h1, h2⟩
    · exact (h1 (hno_inc ha haN hona)).elim
    · exact (h2 (hno_inc hb hbN honb)).elim
  have hGx_mem : ∃ g ∈ (s.middle.extend (S₀.iters 0).poset hG₀).carrier,
      ∀ p, p ∈ G_x ↔ p ∈ g := by
    have hgm_M : ZFSet.sep (fun p ↦ ∃ a ∈ (extraZeroLift s c n).P,
        a ∈ N ∧ p = ZFSet.pair a ∅ ∧ On (zfNat n) x a) (S₀.iters n).poset.P ∈ s.middle.carrier := by
      have _ : N ∈ s.middle.carrier := mp.elem.1
      have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
      have _ := (extraZeroLift s c n).P_mem
      have _ : zfNat.{u} n ∈ s.middle.carrier :=
        TransitiveModel.trans omega_mem (zfNat_mem_omega n)
      have _ : x ∈ s.middle.carrier :=
        TransitiveModel.trans (tuples_mem _ (hfix.sub c.mem_X) _
          (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) hx
      have h_on : Definable3 s.middle.carrier On := definable_on (V := s.middle.carrier)
      exact sep_mem_of_definable (by zfdef [h_on]) (S₀.iters n).poset.P_mem
    refine ⟨_, subset_genericExtension _ hG₀.one_mem hgm_M, fun p ↦ ?_⟩
    rw [ZFSet.mem_sep]
    exact ⟨fun hp ↦ ⟨(hsub p hp).1, hp⟩, fun ⟨_, hp⟩ ↦ hp⟩
  refine ⟨G_x, hGx_mem, ⟨hsub, hone_mem, hup, hdir, hmeets⟩, ?_, ?_⟩
  · intro a ha haN
    constructor
    · rintro ⟨a', -, -, heq, hon⟩
      exact (ZFSet.pair_inj.mp heq).1 ▸ hon
    · intro hon; exact ⟨a, ha, haN, rfl, hon⟩
  · intro p hp hpN
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    have hu0 := eq_empty_of_mem_pool_empty hu; subst hu0
    have ha0 : a = ∅ := ZFSet.mem_singleton.mp (extraZero_zero_eq_singleton c ▸ ha)
    subst ha0
    have h1_G₀ : ZFSet.pair ∅ ∅ ∈ G₀ := by
      have : (S₀.iters 0).poset.one = ZFSet.pair ∅ ∅ := by
        have h1 : (extraZero c 0).one = ∅ :=
          ZFSet.mem_singleton.mp (extraZero_zero_eq_singleton c ▸ (extraZero c 0).one_mem_P)
        exact congrArg (fun x ↦ ZFSet.pair x ∅) h1
      exact this ▸ hG₀.one_mem
    have h1_emb : apply (S₀.emb 0 n).fn (ZFSet.pair ∅ ∅) = (S₀.iters n).poset.one := by
      have : (S₀.iters 0).poset.one = ZFSet.pair ∅ ∅ := by
        have h1 : (extraZero c 0).one = ∅ :=
          ZFSet.mem_singleton.mp (extraZero_zero_eq_singleton c ▸ (extraZero c 0).one_mem_P)
        exact congrArg (fun x ↦ ZFSet.pair x ∅) h1
      rw [← this, (S₀.emb 0 n).map_one]; exact by
        have aux : ∀ {a b : ℕ}, a = b → (S₀.iters a).poset.one = (S₀.iters b).poset.one := by
          intro a b h; subst h; rfl
        exact aux (Nat.zero_add n)
    exact ⟨fun _ ↦ ⟨(S₀.iters n).poset.one, hone_mem,
        by rw [h1_emb]; exact (S₀.iters n).poset.le_refl _ (S₀.iters n).poset.one_mem_P⟩,
      fun _ ↦ h1_G₀⟩

set_option linter.longDeclaration false in
/-- Base-stage Statement 3 (`ElemExtAt`) at `δ = ∅` with `V₀ = ∅`, proved via
`CaptureTraces.late_rectangle` on `dropFirst n k a_q`. -/
theorem elemExtAt_zero (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle) (θ : ZFSet.{u})
    (gm : GoodCutModel s θ) (mp : ModelParams (RemapStageData.zero s c P_tag) ∅ gm)
    (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric ((RemapStageData.zero s c P_tag).iters 0).poset G₀) :
    ElemExtAt (RemapStageData.zero s c P_tag) gm G₀ hG₀ ∅ := by
  let S₀ := RemapStageData.zero s c P_tag
  have h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool ∅ := mem_pool.mpr (s.base.empty_valid ∅)
  intro n k q hqP hqN x hx hxd hxav _hxav0 G_x _hGx_m hGx hmb _hext0 hproj E₀ hE₀m hE₀X hE₀c
  obtain ⟨a_q, ha_q, u_q, hu_q, rfl⟩ := ZFSet.mem_prod.mp hqP
  have huq0 := eq_empty_of_mem_pool_empty hu_q; subst huq0
  have hθM : θ ∈ s.middle.carrier := subset_genericExtension _ s.generic.one_mem gm.theta_mem
  have hθReg : IsRegularCardinalIn s.middle.carrier θ := mp.theta_reg_M
  have h1θ : aleph1In s.middle.carrier ∈ θ := mp.aleph1_lt_theta
  have hωθ : ZFSet.omega.{u} ∈ θ := omega_mem_of_aleph1_mem hθReg h1θ
  have hfix : FixedCounts s.ground.carrier s.middle.carrier :=
    fixed_closed (chain_prep aleph2In_mem) s.generic
  have ha_q_N : a_q ∈ gm.middleSubmodel :=
    (elemSubmodel_pair_proj_mem hθM hθReg mp.elem.2.2 hqN).1
  -- The projection `r = forgetZero c n k a_q` lies in `G_x`, so `On (zfNat n) x r`.
  let r := apply (forgetZero c n k) a_q
  have hrP : r ∈ (extraZeroLift s c n).P :=
    apply_mem_codomain ((baseTowerLift s c).proj n k).func ha_q
  have hrN : r ∈ gm.middleSubmodel := by
    have h1H : r ∈ heredCardLtIn s.middle.carrier θ :=
      heredCardLtIn_isTransitive hθM hθReg.1 _ (mp.elem.2.2.1 (mp.baseP_mem n)) hrP
    -- `r` is the restriction of `a_q ∈ N` to `zfNat n ∈ N`!
    have hreq : r = restrict a_q (zfNat n) := by
      dsimp only [r]
      rw [apply_forgetZero c ha_q]
      have hdl_f : ZFSet.IsFunc (zfNat n) c.J (dropLast n a_q) :=
        (mem_tuples c.forest.mem (zfNat_mem_omega n)).mp
          (dropLast_mem_tuples c.forest.mem
            ((mem_tuples c.forest.mem (zfNat_mem_omega (n + k))).mpr
              (c.forest.mem_power.mp ha_q)))
      refine func_ext (Y := c.J) hdl_f ?_ fun i hi ↦ ?_
      · exact ⟨fun z hz ↦ by
            obtain ⟨hz1, j, hj, v, heq⟩ := mem_restrict.mp hz
            have hv := (ZFSet.pair_mem_prod.mp ((c.forest.mem_power.mp ha_q).1 (heq ▸ hz1))).2
            exact heq ▸ ZFSet.pair_mem_prod.mpr ⟨hj, hv⟩,
          fun j hj ↦ by
            have hjn : j ∈ zfNat (n + k) := by
              obtain ⟨idx, rfl⟩ := index_cases hj
              exact zfNat_mem_iff.mpr (by omega)
            obtain ⟨v, hv, hu⟩ := (c.forest.mem_power.mp ha_q).2 j hjn
            exact ⟨v, pair_mem_restrict.mpr ⟨hv, hj⟩, fun v' hv' ↦ hu v' (mem_restrict.mp hv').1⟩⟩
      · obtain ⟨idx, rfl⟩ := index_cases hi
        rw [apply_dropLast (c.forest.mem_power.mp ha_q) hi]
        have hrf : IsFunction (restrict a_q (zfNat n)) :=
          ⟨fun z hz ↦ (isFunction_of_isFunc (c.forest.mem_power.mp ha_q)).1 z
              (mem_restrict.mp hz).1,
           fun u v₁ v₂ h1 h2 ↦ (isFunction_of_isFunc (c.forest.mem_power.mp ha_q)).2 u v₁ v₂
             (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
        exact (apply_eq_of_mem hrf
          (pair_mem_restrict.mpr ⟨pair_apply_mem
            (isFunction_of_isFunc (c.forest.mem_power.mp ha_q))
            ((dom_eq_of_isFunc (c.forest.mem_power.mp ha_q)).symm ▸
              zfNat_mem_iff.mpr (by omega)), hi⟩)).symm
    have hresH : restrict a_q (zfNat n) ∈ heredCardLtIn s.middle.carrier θ := hreq ▸ h1H
    rw [hreq]
    have hHT := heredCardLtIn_isTransitive hθM hθReg.1
    have hT : IsTransitiveClass { z | z ∈ heredCardLtIn s.middle.carrier θ } :=
      fun _ _ hu hv ↦ hHT _ hu hv
    exact elemSubmodel_sep_mem mp.elem.2.2 hHT
      (φ := .ex (.ex (.and (isPair 1 0 2) (.mem 1 3))))
      (ρ := fun _ ↦ zfNat n)
      (fun _ ↦ elemSubmodel_omega_subset hθM hθReg hωθ mp.elem.2.2 ⟨a_q, ha_q_N⟩
        (zfNat_mem_omega n))
      ha_q_N hresH (fun _ h ↦ (mem_restrict.mp h).1)
      fun z hz ↦ by
        rw [mem_restrict]
        simp only [realize_ex, realize_and, realize_mem, Set.mem_ofPred_eq,
          envCons_zero, envCons_succ]
        have hzH := hHT _ (mp.elem.2.2.1 ha_q_N) hz
        constructor
        · rintro ⟨-, i, hi, v, heq⟩
          have hpair := heq ▸ hzH
          have hiH := hHT _ (hHT _ hpair (ZFSet.mem_pair.mpr (.inl rfl)))
            (ZFSet.mem_singleton.mpr rfl)
          have hvH := hHT _ (hHT _ hpair (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_pair.mpr (.inr rfl))
          exact ⟨i, hiH, v, hvH, (realize_isPair hT hzH).mpr heq, hi⟩
        · rintro ⟨i, -, v, -, hp, hi⟩
          exact ⟨hz, i, hi, v, (realize_isPair hT hzH).mp hp⟩
  have hr_pair_in_Gx : ZFSet.pair r ∅ ∈ G_x := by
    let P_n := (S₀.iters n).poset
    let N := gm.middleSubmodel
    let H := heredCardLtIn s.middle.carrier θ
    have hHTrans : H.IsTransitive := heredCardLtIn_isTransitive hθM hθReg.1
    have hrpP : ZFSet.pair r ∅ ∈ P_n.P := ZFSet.pair_mem_prod.mpr ⟨hrP, h0_pool⟩
    have hrpN : ZFSet.pair r ∅ ∈ N :=
      elemSubmodel_pair_mem hθM hθReg hωθ mp.elem.2.2 hrN gm.empty_mem_middleSubmodel
    let E_r := ZFSet.sep (fun z ↦ P_n.Le z (ZFSet.pair r ∅) ∨ ¬ P_n.Compat z (ZFSet.pair r ∅)) P_n.P
    have hEr_m : E_r ∈ s.middle.carrier := by
      have _ := P_n.P_mem; have _ := P_n.le_mem
      have _ : ZFSet.pair r ∅ ∈ s.middle.carrier := TransitiveModel.trans P_n.P_mem hrpP
      exact sep_mem_of_definable
        (by zfdef [CapturePatterns.le_def P_n, compat_def P_n]) P_n.P_mem
    have hEr_H : E_r ∈ H :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hEr_m (mp.elem.2.2.1 (mp.iterP_mem n))
        ZFSet.sep_subset
    have hEr_N : E_r ∈ N := by
      have hPd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
          ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 3 ∨
          ¬ ∃ w ∈ ρ 2, ZFSet.pair w (ρ 0) ∈ ρ 3 ∧ ZFSet.pair w (ρ 1) ∈ ρ 3 :=
        ((PureDelta0.pair_mem 0 1 3).or
          (PureDelta0.not (PureDelta0.bex 2
            ((PureDelta0.pair_mem 0 1 4).and (PureDelta0.pair_mem 0 2 4))))).of_iff
          fun _ ↦ Iff.rfl
      obtain ⟨φ, -, hφ⟩ := hPd
      let ρ : ℕ → ZFSet.{u} := fun i ↦ match i with
        | 0 => ZFSet.pair r ∅ | 1 => P_n.P | _ => P_n.le
      have hρN : ∀ i, ρ i ∈ N := fun i ↦ by
        rcases i with _ | _ | _ <;>
          first | exact hrpN | exact mp.iterP_mem n | exact mp.iterLe_mem n
      refine elemSubmodel_sep_mem mp.elem.2.2 hHTrans (φ := φ) hρN (mp.iterP_mem n) hEr_H
        ZFSet.sep_subset fun z hz ↦ ?_
      rw [ZFSet.mem_sep, hφ { z | z ∈ H } (fun _ _ hu hv ↦ hHTrans _ hu hv) (envCons z ρ)
        (fun i ↦ by cases i with
          | zero => exact hHTrans _ (mp.elem.2.2.1 (mp.iterP_mem n)) hz
          | succ j => exact mp.elem.2.2.1 (hρN j))]
      exact and_iff_right hz
    have hEr_d : P_n.IsDense E_r := fun w hw ↦ by
      by_cases hc : P_n.Compat w (ZFSet.pair r ∅)
      · obtain ⟨v, hv, hvw, hvr⟩ := hc
        exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inl hvr⟩, hvw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inr hc⟩, P_n.le_refl w hw⟩
    obtain ⟨z, hzG, hzE⟩ := hGx.meets_dense E_r hEr_N hEr_d
    rcases (ZFSet.mem_sep.mp hzE).2 with hzr | hnc
    · exact hGx.upward hzG hrpP hrpN hzr
    · exfalso
      obtain ⟨b, hb, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hGx.subset z hzG).1
      have hu0 := eq_empty_of_mem_pool_empty hu; subst hu0
      obtain ⟨w, hw, hwb, hwa⟩ := hproj (ZFSet.pair b ∅) hzG
      obtain ⟨cw, hcw, uw, huw, rfl⟩ := ZFSet.mem_prod.mp hw
      have huw0 := eq_empty_of_mem_pool_empty huw; subst huw0
      have hcomm : apply (S₀.emb n k).fn (ZFSet.pair b ∅) =
          ZFSet.pair (apply (padRightEmbedLift s c n k).fn b) ∅ := by
        have h := baseEmbedIter_comm S₀ n k hb
        rw [apply_baseEmbedIter S₀ n hb,
          apply_baseEmbedIter S₀ (n + k)
            (apply_mem_codomain (padRightEmbedLift s c n k).isFunc hb)] at h
        exact h
      rw [hcomm] at hwb
      have hle_b := (PairIter.zero_le_iff _ _).mp hwb
      have hle_a := (PairIter.zero_le_iff _ _).mp hwa
      have hfn : (padRightEmbedLift s c n k).fn = padZeroGraph c n k := rfl
      rw [hfn, apply_padZeroGraph c hb] at hle_b
      let d_c := apply (forgetZero c n k) cw
      have hdP : d_c ∈ (extraZeroLift s c n).P :=
        apply_mem_codomain ((baseTowerLift s c).proj n k).func hcw
      have hdb : (extraZeroLift s c n).Le d_c b := (c.forest.le_iff (m := n)).mpr
        ⟨c.forest.mem_power.mp hdP, c.forest.mem_power.mp hb, fun i hi ↦ by
          obtain ⟨idx, rfl⟩ := index_cases hi
          have h1 := (c.forest.le_iff.mp hle_b).2.2 (zfNat idx.val) (zfNat_mem_iff.mpr (by omega))
          rw [show d_c = dropLast n cw from apply_forgetZero c hcw,
            apply_dropLast (c.forest.mem_power.mp hcw) hi]
          unfold padRight at h1
          rwa [tuple_apply (i := ⟨idx.val, by omega⟩), ite_eq_left idx.isLt] at h1⟩
      have hdr : (extraZeroLift s c n).Le d_c r := (c.forest.le_iff (m := n)).mpr
        ⟨c.forest.mem_power.mp hdP, c.forest.mem_power.mp hrP, fun i hi ↦ by
          have h1 := (c.forest.le_iff.mp hle_a).2.2 i
            (by obtain ⟨idx, rfl⟩ := index_cases hi; exact zfNat_mem_iff.mpr (by omega))
          rw [show d_c = dropLast n cw from apply_forgetZero c hcw,
            apply_dropLast (c.forest.mem_power.mp hcw) hi,
            show r = dropLast n a_q from apply_forgetZero c ha_q,
            apply_dropLast (c.forest.mem_power.mp ha_q) hi]
          exact h1⟩
      exact hnc ⟨ZFSet.pair d_c ∅, ZFSet.pair_mem_prod.mpr ⟨hdP, h0_pool⟩,
        (PairIter.zero_le_iff _ _).mpr hdb, (PairIter.zero_le_iff _ _).mpr hdr⟩
  have hon_r : On (zfNat n) x r := (hmb r hrP hrN).mp hr_pair_in_Gx
  -- Use `late_rectangle` on `tail := dropFirst n k a_q` avoiding `E₀ ∪ (N ∩ c.X) ∪ ran x`.
  let tail := zfFinSeq k fun j : Fin k ↦ apply a_q (zfNat (n + j.val))
  have htail_f : ZFSet.IsFunc (zfNat k) c.J tail :=
    tuple_func fun j ↦ apply_mem_codomain (c.forest.mem_power.mp ha_q)
      (zfNat_mem_iff.mpr (by omega))
  let D_N := ZFSet.sep (fun z ↦ z ∈ gm.middleSubmodel) c.X
  have hDN_m : D_N ∈ s.middle.carrier := by
    have _ : gm.middleSubmodel ∈ s.middle.carrier := mp.elem.1
    exact sep_mem_of_definable (by zfdef) (hfix.sub c.mem_X)
  have hDN_c : IsCountableIn s.middle.carrier D_N :=
    isCountableIn_of_subset hDN_m mp.elem.1 (fun _ h ↦ (ZFSet.mem_sep.mp h).2) mp.elem.2.1
  have hnm := TransitiveModel.trans (M := s.middle.carrier) omega_mem (zfNat_mem_omega n)
  have hxm := TransitiveModel.trans (tuples_mem _ (hfix.sub c.mem_X) _ hnm) hx
  have hrx_m : ran x ∈ s.middle.carrier := ran_mem hxm
  have hrx_X : ran x ⊆ c.X := fun z hz ↦ by
    obtain ⟨i, hi⟩ := mem_ran.mp hz
    exact (ZFSet.pair_mem_prod.mp
      (((mem_tuples (hfix.sub c.mem_X) (zfNat_mem_omega n)).mp hx).1 hi)).2
  have hrx_c : IsCountableIn s.middle.carrier (ran x) :=
    countable_range hnm (isCountableIn_of_subset hnm omega_mem
      (fun _ h ↦ isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) h) isCountableIn_omega)
      hxm ((mem_tuples (hfix.sub c.mem_X) (zfNat_mem_omega n)).mp hx)
  let D_all := E₀ ∪ D_N ∪ ran x
  have hDa_m : D_all ∈ s.middle.carrier := union_mem (union_mem hE₀m hDN_m) hrx_m
  have hDa_X : D_all ⊆ c.X := fun z hz ↦ (ZFSet.mem_union.mp hz).elim
    (fun h ↦ (ZFSet.mem_union.mp h).elim (hE₀X ·) (ZFSet.sep_subset ·)) (hrx_X ·)
  have hDa_c : IsCountableIn s.middle.carrier D_all :=
    isCountableIn_union (union_mem hE₀m hDN_m) hrx_m
      (isCountableIn_union hE₀m hDN_m hE₀c hDN_c) hrx_c
  have hDa_g : D_all ∈ s.ground.carrier := hfix.old _ c.mem_X D_all hDa_m hDa_X hDa_c
  obtain ⟨γ, hγ, hsub_γ⟩ := c.bound hDa_g (hfix.down hDa_g hDa_c) hDa_X
  obtain ⟨y, hy_late, hon_tail⟩ := late_rectangle c (zfNat_mem_omega k) htail_f hγ
  have hy_t : y ∈ tuples s.middle.carrier c.X (zfNat k) := by
    rw [CaptureEvents.tuples_ext hfix.sub c.mem_X (zfNat_mem_omega k)]; exact hy_late.1
  have hya_E₀ : CaptureVertices.Avoids (zfNat k) y E₀ := fun j hj h ↦
    hy_late.2.2 j hj (hsub_γ (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl h)))))
  have hya_N : CaptureVertices.Avoids (zfNat k) y gm.middleSubmodel := fun j hj h ↦
    hy_late.2.2 j hj (hsub_γ (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr
      (ZFSet.mem_sep.mpr ⟨apply_mem_codomain ((mem_tuples c.mem_X (zfNat_mem_omega k)).mp
        hy_late.1) hj, h⟩))))))
  have hdisj : ∀ i ∈ zfNat n, ∀ j ∈ zfNat k, apply x i ≠ apply y j := fun i hi j hj heq ↦
    hy_late.2.2 j hj (hsub_γ (ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨i, heq ▸
      pair_apply_mem (isFunction_of_isFunc ((mem_tuples (hfix.sub c.mem_X)
        (zfNat_mem_omega n)).mp hx))
        ((dom_eq_of_isFunc ((mem_tuples (hfix.sub c.mem_X)
          (zfNat_mem_omega n)).mp hx)).symm ▸ hi)⟩))))
  have hxy_t : concatTuple n k x y ∈ tuples s.middle.carrier c.X (zfNat (n + k)) :=
    concatTuple_mem_tuples (hfix.sub c.mem_X) hx hy_t
  have hxy_d : Distinct (zfNat (n + k)) (concatTuple n k x y) := by
    intro i hi j hj heq
    obtain ⟨i', rfl⟩ := index_cases hi
    obtain ⟨j', rfl⟩ := index_cases hj
    have h1 := tuple_apply (f := fun t : Fin (n + k) ↦
      if t.val < n then apply x (zfNat t.val) else apply y (zfNat (t.val - n))) i'
    have h2 := tuple_apply (f := fun t : Fin (n + k) ↦
      if t.val < n then apply x (zfNat t.val) else apply y (zfNat (t.val - n))) j'
    change apply (zfFinSeq (n + k) _) (zfNat i'.val) =
      apply (zfFinSeq (n + k) _) (zfNat j'.val) at heq
    rw [h1, h2] at heq
    split_ifs at heq with hi1 hj1 hj1
    · exact hxd (zfNat i'.val) (zfNat_mem_iff.mpr hi1)
        (zfNat j'.val) (zfNat_mem_iff.mpr hj1) heq
    · exact (hdisj (zfNat i'.val) (zfNat_mem_iff.mpr hi1)
        (zfNat (j'.val - n)) (zfNat_mem_iff.mpr (by omega)) heq).elim
    · exact (hdisj (zfNat j'.val) (zfNat_mem_iff.mpr hj1)
        (zfNat (i'.val - n)) (zfNat_mem_iff.mpr (by omega)) heq.symm).elim
    · have := zfNat_injective (hy_late.2.1 (zfNat (i'.val - n)) (zfNat_mem_iff.mpr (by omega))
        (zfNat (j'.val - n)) (zfNat_mem_iff.mpr (by omega)) heq)
      exact congrArg zfNat (by omega)
  have hxy_av : CaptureVertices.Avoids (zfNat (n + k)) (concatTuple n k x y) gm.middleSubmodel := by
    intro i hi hmem
    obtain ⟨i', rfl⟩ := index_cases hi
    have h1 := tuple_apply (f := fun t : Fin (n + k) ↦
      if t.val < n then apply x (zfNat t.val) else apply y (zfNat (t.val - n))) i'
    change apply (zfFinSeq (n + k) _) (zfNat i'.val) ∈ gm.middleSubmodel at hmem
    rw [h1] at hmem
    split_ifs at hmem with hi1
    · exact hxav (zfNat i'.val) (zfNat_mem_iff.mpr hi1) hmem
    · exact hya_N (zfNat (i'.val - n)) (zfNat_mem_iff.mpr (by omega)) hmem
  have hon_xy : On (zfNat (n + k)) (concatTuple n k x y) a_q := by
    intro i hi
    obtain ⟨i', rfl⟩ := index_cases hi
    change InTreeBody (apply (zfFinSeq (n + k) fun t : Fin (n + k) ↦
      if t.val < n then apply x (zfNat t.val) else apply y (zfNat (t.val - n))) (zfNat i'.val))
      (apply a_q (zfNat i'.val))
    rw [tuple_apply]
    split_ifs with hlt
    · have h := hon_r (zfNat i'.val) (zfNat_mem_iff.mpr hlt)
      rwa [show r = dropLast n a_q from apply_forgetZero c ha_q,
        apply_dropLast (c.forest.mem_power.mp ha_q) (zfNat_mem_iff.mpr hlt)] at h
    · have h := hon_tail (zfNat (i'.val - n)) (zfNat_mem_iff.mpr (by omega))
      have ht_app : apply tail (zfNat (i'.val - n)) = apply a_q (zfNat i'.val) := by
        change apply (zfFinSeq k fun j : Fin k ↦ apply a_q (zfNat (n + j.val)))
          (zfNat (i'.val - n)) = _
        rw [tuple_apply (i := ⟨i'.val - n, by omega⟩)]
        simp only; congr 2; omega
      rwa [ht_app] at h
  obtain ⟨G_xy, hGxy_m, hGxy, hmb_xy, hext0_xy⟩ :=
    indGenAt_zero s c P_tag θ gm mp G₀ hG₀ (n + k) (concatTuple n k x y) hxy_t hxy_d hxy_av
      (fun _ _ h ↦ ZFSet.notMem_empty _ h)
  refine ⟨y, hy_t, hy_late.2.1, hya_E₀, hya_N, (fun _ _ h ↦ ZFSet.notMem_empty _ h),
    hdisj, G_xy, hGxy_m, hGxy, hmb_xy,
    (by simpa [ExtendsElem, Nat.zero_add] using hext0_xy),
    (hmb_xy a_q ha_q ha_q_N).mpr hon_xy, ?_⟩
  intro p hp hpN
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
  have hu0 := eq_empty_of_mem_pool_empty hu; subst hu0
  have haN : a ∈ gm.middleSubmodel := (elemSubmodel_pair_proj_mem hθM hθReg mp.elem.2.2 hpN).1
  have hcomm : apply (S₀.emb n k).fn (ZFSet.pair a ∅) =
      ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) ∅ := by
    have h := baseEmbedIter_comm S₀ n k ha
    rw [apply_baseEmbedIter S₀ n ha,
      apply_baseEmbedIter S₀ (n + k)
        (apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha)] at h
    exact h
  have hpad_on : On (zfNat (n + k)) (concatTuple n k x y)
      (apply (padRightEmbedLift s c n k).fn a) ↔ On (zfNat n) x a := by
    have hfn : (padRightEmbedLift s c n k).fn = padZeroGraph c n k := rfl
    rw [hfn, apply_padZeroGraph c ha]
    constructor
    · intro h i hi
      obtain ⟨i', rfl⟩ := index_cases hi
      have h1 := h (zfNat i'.val) (zfNat_mem_iff.mpr (by omega))
      change InTreeBody (apply (zfFinSeq (n + k) fun t : Fin (n + k) ↦
        if t.val < n then apply x (zfNat t.val) else apply y (zfNat (t.val - n))) (zfNat i'.val))
        (apply (zfFinSeq (n + k) fun t : Fin (n + k) ↦
          if t.val < n then apply a (zfNat t.val) else rndBinSeqs) (zfNat i'.val)) at h1
      rwa [tuple_apply (i := ⟨i'.val, by omega⟩), tuple_apply (i := ⟨i'.val, by omega⟩),
        ite_eq_left i'.isLt, ite_eq_left i'.isLt] at h1
    · intro h i hi
      obtain ⟨i', rfl⟩ := index_cases hi
      change InTreeBody (apply (zfFinSeq (n + k) fun t : Fin (n + k) ↦
        if t.val < n then apply x (zfNat t.val) else apply y (zfNat (t.val - n))) (zfNat i'.val))
        (apply (zfFinSeq (n + k) fun t : Fin (n + k) ↦
          if t.val < n then apply a (zfNat t.val) else rndBinSeqs) (zfNat i'.val))
      rw [tuple_apply, tuple_apply]
      split_ifs with hlt
      · exact h (zfNat i'.val) (zfNat_mem_iff.mpr hlt)
      · exact fun _ hs _ ↦ hs
  have hpadN : apply (padRightEmbedLift s c n k).fn a ∈ gm.middleSubmodel := by
    have hfn : (padRightEmbedLift s c n k).fn = padZeroGraph c n k := rfl
    let pw := apply (padRightEmbedLift s c n k).fn a
    let H := heredCardLtIn s.middle.carrier θ
    have hHTrans : H.IsTransitive := heredCardLtIn_isTransitive hθM hθReg.1
    have hT : IsTransitiveClass { z | z ∈ H } := fun _ _ hu hv ↦ hHTrans _ hu hv
    have hpwP : pw ∈ (extraZeroLift s c (n + k)).P :=
      apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha
    have hpwH : pw ∈ H := hHTrans _ (mp.elem.2.2.1 (mp.baseP_mem (n + k))) hpwP
    have hpw_eq : pw = zfFinSeq (n + k) fun i : Fin (n + k) ↦
        if i.val < n then apply a (zfNat i.val) else rndBinSeqs.{u} := by
      change apply (padZeroGraph c n k) a = _
      exact apply_padZeroGraph c ha
    have hpw_f : ZFSet.IsFunc (zfNat (n + k)) c.J pw := c.forest.mem_power.mp hpwP
    have hnN : zfNat.{u} n ∈ gm.middleSubmodel :=
      elemSubmodel_omega_subset hθM hθReg hωθ mp.elem.2.2 ⟨a, haN⟩ (zfNat_mem_omega n)
    have hnkN : zfNat.{u} (n + k) ∈ gm.middleSubmodel :=
      elemSubmodel_omega_subset hθM hθReg hωθ mp.elem.2.2 ⟨a, haN⟩ (zfNat_mem_omega (n + k))
    have hJN : c.J ∈ gm.middleSubmodel := gm.M₀_subset_middleSubmodel (by
      have h1 := hfix.aleph1; rwa [h1] at h1θ) mp.forest_mem
    have hrndN : rndBinSeqs.{u} ∈ gm.middleSubmodel :=
      rndBinSeqs_mem_elemSubmodel hθM hθReg h1θ mp.elem.2.2 ⟨a, haN⟩
    have hP_pad : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ZFSet.IsFunc (ρ 3) (ρ 5) (ρ 0) ∧
        (∀ i ∈ ρ 2, ∀ T ∈ ρ 5, ZFSet.pair i T ∈ ρ 1 → ZFSet.pair i T ∈ ρ 0) ∧
        (∀ i ∈ ρ 3, i ∉ ρ 2 → ZFSet.pair i (ρ 4) ∈ ρ 0) :=
      ((PureDelta0.isFunc 3 5 0).and
        ((PureDelta0.ball 2 (PureDelta0.ball 6
          (PureDelta0.imp (PureDelta0.pair_mem 1 0 3) (PureDelta0.pair_mem 1 0 2)))).and
         (PureDelta0.ball 3 (PureDelta0.imp (PureDelta0.not (PureDelta0.mem 0 3))
           (PureDelta0.pair_mem 0 5 1))))).of_iff fun _ ↦ Iff.rfl
    obtain ⟨φ, -, hφ⟩ := hP_pad
    let ρ : ℕ → ZFSet.{u} := fun i ↦ match i with
      | 0 => a | 1 => zfNat n | 2 => zfNat (n + k)
      | 3 => rndBinSeqs.{u} | _ => c.J
    have hρN : ∀ i, ρ i ∈ gm.middleSubmodel := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ <;> assumption
    have hρH : ∀ i, ρ i ∈ H := fun i ↦ mp.elem.2.2.1 (hρN i)
    obtain ⟨w, hwN, hwR⟩ := elemSubmodel_witness mp.elem.2.2 hρN ⟨pw, hpwH,
      (hφ { z | z ∈ H } hT (envCons pw ρ)
        (fun i ↦ by cases i with | zero => exact hpwH | succ j => exact hρH j)).mpr
        ⟨hpw_f, fun i hi T _ hiT ↦ by
          obtain ⟨idx, rfl⟩ := index_cases hi
          have hT_eq := (apply_eq_of_mem (isFunction_of_isFunc (c.forest.mem_power.mp ha)) hiT).symm
          have hpw_app : apply pw (zfNat idx.val) = apply a (zfNat idx.val) := by
            rw [hpw_eq, tuple_apply (i := ⟨idx.val, by omega⟩)]
            simp [idx.isLt]
          rw [hT_eq, ← hpw_app]
          exact pair_apply_mem (isFunction_of_isFunc hpw_f)
            ((dom_eq_of_isFunc hpw_f).symm ▸ zfNat_mem_iff.mpr (by omega)),
         fun i hi hni ↦ by
          obtain ⟨idx, rfl⟩ := index_cases hi
          have hge : ¬ idx.val < n := fun hlt ↦ hni (zfNat_mem_iff.mpr hlt)
          have hpw_app : apply pw (zfNat idx.val) = rndBinSeqs.{u} := by
            rw [hpw_eq, tuple_apply (i := idx)]
            simp [hge]
          change ZFSet.pair (zfNat idx.val) rndBinSeqs.{u} ∈ pw
          rw [← hpw_app]
          exact pair_apply_mem (isFunction_of_isFunc hpw_f)
            ((dom_eq_of_isFunc hpw_f).symm ▸ hi)⟩⟩
    have hwp := (hφ { z | z ∈ H } hT (envCons w ρ)
      (fun i ↦ by cases i with | zero => exact mp.elem.2.2.1 hwN | succ j => exact hρH j)).mp hwR
    have hweq : w = pw := func_ext hwp.1 hpw_f fun i hi ↦ by
      obtain ⟨idx, rfl⟩ := index_cases hi
      by_cases hlt : idx.val < n
      · have hin : zfNat idx.val ∈ zfNat n := zfNat_mem_iff.mpr hlt
        have ha_pair := pair_apply_mem (isFunction_of_isFunc (c.forest.mem_power.mp ha))
          ((dom_eq_of_isFunc (c.forest.mem_power.mp ha)).symm ▸ hin)
        have hwa := hwp.2.1 _ hin _ (apply_mem_codomain (c.forest.mem_power.mp ha) hin) ha_pair
        have h1 := apply_eq_of_mem (isFunction_of_isFunc hwp.1) hwa
        have hpw_app : apply pw (zfNat idx.val) = apply a (zfNat idx.val) := by
          rw [hpw_eq, tuple_apply (i := idx)]; simp [hlt]
        exact h1.trans hpw_app.symm
      · have hni : zfNat idx.val ∉ zfNat n := fun h ↦ hlt (zfNat_mem_iff.mp h)
        have h1 := apply_eq_of_mem (isFunction_of_isFunc hwp.1) (hwp.2.2 _ hi hni)
        have hpw_app : apply pw (zfNat idx.val) = rndBinSeqs.{u} := by
          rw [hpw_eq, tuple_apply (i := idx)]; simp [hlt]
        exact h1.trans hpw_app.symm
    change pw ∈ gm.middleSubmodel
    rwa [← hweq]
  rw [hmb a ha haN, hcomm]
  constructor
  · intro hon
    exact ⟨ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) ∅,
      (hmb_xy _ (apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha) hpadN).mpr
        (hpad_on.mpr hon),
      (S₀.iters (n + k)).poset.le_refl _ (ZFSet.pair_mem_prod.mpr
        ⟨apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha, h0_pool⟩)⟩
  · rintro ⟨w, hw, hle⟩
    have hmem := hGxy.upward hw
      (ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha, h0_pool⟩)
      (elemSubmodel_pair_mem hθM hθReg hωθ mp.elem.2.2 hpadN gm.empty_mem_middleSubmodel) hle
    exact hpad_on.mp ((hmb_xy _ (apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha)
      hpadN).mp hmem)

/-- Combined base-stage Statements 2 & 3 (`HasIndExt`) at `δ = ∅` with `V₀ = ∅`. -/
theorem hasIndExt_zero (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle) (θ : ZFSet.{u}) :
    HasIndExt (RemapStageData.zero s c P_tag) ∅ θ := fun gm mp G₀ hG₀ ↦
  ⟨∅, empty_mem _, ZFSet.empty_subset _, isCountableIn_empty,
    indGenAt_zero s c P_tag θ gm mp G₀ hG₀,
    elemExtAt_zero s c P_tag θ gm mp G₀ hG₀⟩

/-- Unconditional `δ = ∅` base state `IndExtState.zero`. -/
def IndExtState.zero (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle) (θ : ZFSet.{u}) :
    IndExtState s c P_tag ∅ θ where
  stage := RemapStageData.zero s c P_tag
  params := ∅
  params_mem := empty_mem _
  towerRO := TowerRO.zero s c P_tag
  hasPosExt := hasPosExt_zero s c P_tag
  sections := sections_zero s c P_tag
  localizes := localizes_zero s c P_tag
  ind_ext := hasIndExt_zero s c P_tag θ

end TopologyByExample.Forcing.CaptureWideModels
