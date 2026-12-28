/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.BridgeForces
public import TopologyByExample.Forcing.Boolean.Elementary.Generic
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.HThetaTruth

/-!
# Ground intersection and generic lifting of `ElemBridge`

1. `bridge_forcesInHTheta`: transfers `ForcesInHTheta` for every `ZFFormula` across
   any `ElemBridge V W θ K`.
2. `truth_elemGeneric_iff`: under `IsElemGeneric P K (G ∩ K)`, forcing truth for
   `H(θ)^{M[G]}` formulas with name parameters in `K` is decided in `G ∩ K`.
3. `genericSubmodel_inter_htheta` and `genericSubmodel_inter_ground : K[G] ∩ M = K`.
4. `ElemBridge.lift` (works for both `CountableElemModel` and `ℵ₁`-sized `Pane`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

/-! ### 1. `ForcesInHTheta` transfer across `ElemBridge` -/

/-- `M`-independent `PureFormula` expressing `ForcesInHTheta` on names inside `H(θ)`
(indices: `0 = P.P, 1 = P.le, 2 = p, i + 3 = ρ i`). -/
theorem pureFormula_forcesInHTheta (φ : ZFFormula) :
    ∃ ψ : ZFFormula, ∀ {U : Set ZFSet.{u}} [TransitiveModel U] {θ : ZFSet.{u}}
      (_s : HThetaSize U θ) (R : ForcingPoset U),
      TransitiveModel.powersetIn U R.P ∈ HThetaSpace U θ →
      R.le ∈ HThetaSpace U θ →
      ∀ {p : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}},
      p ∈ HThetaSpace U θ → (∀ i, ρ i ∈ HThetaSpace U θ) → (∀ i, IsName R.P (ρ i)) →
      (Realize (HThetaSpace U θ) ψ (envCons R.P (envCons R.le (envCons p ρ))) ↔
        ForcesInHTheta R θ φ p ρ) := by
  induction φ with
  | eq i j =>
    obtain ⟨φEq, hφEq⟩ := pureFormula_forcesEq_on_names
    let sh : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => i + 3 | _ => j + 3
    refine ⟨φEq.reindex sh, fun {U} _ {θ} s R hPow hRL {p ρ} hpH hρH hρN ↦ ?_⟩
    have hRP := s.down hPow ((mem_powersetIn R.P_mem).mpr ⟨R.P_mem, fun _ h ↦ h⟩)
    rw [realize_reindex]
    exact hφEq s R hPow hRL hpH (hρH i) (hρH j) (hρN i) (hρN j)
      (envCons R.P (envCons R.le (envCons p ρ)) ∘ sh) rfl rfl rfl rfl rfl
      (fun k ↦ by rcases k with _ | _ | _ | _ | _ <;>
        first | exact hRP | exact hRL | exact hpH | exact hρH _)
  | mem i j =>
    obtain ⟨φEq, hφEq⟩ := pureFormula_forcesEq_on_names
    let shEq : ℕ → ℕ := fun | 0 => 6 | 1 => 7 | 2 => 5 | 3 => 9 | _ => 2
    have hPairPF : PureFormula fun T (η : ℕ → ZFSet.{u}) ↦
        ∃ u ∈ η 0, ∃ a ∈ u, ∃ v ∈ η 0, ∃ t ∈ v,
          η 0 = ZFSet.pair a t ∧ ZFSet.pair (η 1) t ∈ η 3 ∧
            Realize T φEq (fun | 0 => η 2 | 1 => η 3 | 2 => η 1 | 3 => η 5 | _ => a) := by
      have hAtom : PureFormula fun T (η : ℕ → ZFSet.{u}) ↦
          η 4 = ZFSet.pair (η 2) (η 0) ∧ ZFSet.pair (η 5) (η 0) ∈ η 7 ∧
            Realize T φEq (η ∘ shEq) :=
        (PureDelta0.isPair 2 0 4).toPureFormula.and
          ((PureDelta0.pair_mem 5 0 7).toPureFormula.and
            ⟨φEq.reindex shEq, fun T _ η _ ↦ realize_reindex T shEq φEq η⟩)
      let hB := PureFormula.bex 0 (PureFormula.bex 0 (PureFormula.bex 2 (PureFormula.bex 0 hAtom)))
      exact hB.of_iff fun T _ η _ ↦ by
        simp only [envCons_zero, envCons_succ, shEq]
        refine exists_congr fun u ↦ and_congr_right fun _ ↦
          exists_congr fun a ↦ and_congr_right fun _ ↦
          exists_congr fun v ↦ and_congr_right fun _ ↦
          exists_congr fun t ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦
          iff_of_eq (congrArg (Realize T φEq) (funext fun k ↦ by
            rcases k with _ | _ | _ | _ | _ <;> rfl))
    have hPF : PureFormula fun T (η : ℕ → ZFSet.{u}) ↦
        η 2 ∈ η 0 ∧ ∀ q ∈ η 0, ZFSet.pair q (η 2) ∈ η 1 →
          ∃ r ∈ η 0, ZFSet.pair r q ∈ η 1 ∧
            ∃ pr ∈ η 4, ∃ u ∈ pr, ∃ a ∈ u, ∃ v ∈ pr, ∃ t ∈ v,
              pr = ZFSet.pair a t ∧ ZFSet.pair r t ∈ η 1 ∧
                Realize T φEq (fun | 0 => η 0 | 1 => η 1 | 2 => r | 3 => η 3 | _ => a) :=
      (PureDelta0.mem 2 0).toPureFormula.and
        (PureFormula.ball 0 ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp
          (PureFormula.bex 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.and
            (PureFormula.bex 6 (hPairPF.reindex fun
              | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 4 | 4 => 5 | _ => 6))))))
    obtain ⟨φM, hφM⟩ := hPF
    let sh : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => i + 3 | _ => j + 3
    refine ⟨φM.reindex sh, fun {U} _ {θ} s R hPow hRL {p ρ} hpH hρH hρN ↦ ?_⟩
    have hRP := s.down hPow ((mem_powersetIn R.P_mem).mpr ⟨R.P_mem, fun _ h ↦ h⟩)
    rw [realize_reindex, hφM (HThetaSpace _ θ) (fun _ _ hu hv ↦ s.down hu hv) _
      (fun k ↦ by rcases k with _ | _ | _ | _ | _ <;>
        first | exact hRP | exact hRL | exact hpH | exact hρH _)]
    change (_ ∧ ∀ q ∈ R.P, R.Le q p → ∃ r ∈ R.P, R.Le r q ∧
      ∃ pr ∈ ρ j, ∃ u ∈ pr, ∃ a ∈ u, ∃ v ∈ pr, ∃ t ∈ v,
        pr = ZFSet.pair a t ∧ R.Le r t ∧
          Realize (HThetaSpace _ θ) φEq (fun | 0 => R.P | 1 => R.le | 2 => r | 3 => ρ i | _ => a)) ↔
      ForcesMem R p (ρ i) (ρ j)
    unfold ForcesMem
    refine and_congr_right fun _ ↦ forall_congr' fun q ↦ forall_congr' fun _ ↦
      imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun hrR ↦
      and_congr_right fun _ ↦ ?_
    constructor
    · rintro ⟨pr, hpr, _, _, a, _, _, _, t, _, rfl, hrt, hEq⟩
      have haH := s.down (s.down (s.down (hρH j) hpr) (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_pair.mpr (.inl rfl))
      have haN : IsName R.P a := by
        obtain ⟨a', _, e, -, hN'⟩ := (isName_iff.mp (hρN j)) _ hpr
        exact (ZFSet.pair_inj.mp e).1 ▸ hN'
      exact ⟨a, t, hpr, hrt.mem_right, hrt,
        (hφEq s R hPow hRL (s.down hRP hrR) (hρH i) haH (hρN i) haN _ rfl rfl rfl rfl rfl
          (fun k ↦ by rcases k with _ | _ | _ | _ | _ <;>
            first | exact hRP | exact hRL | exact s.down hRP hrR | exact hρH i | exact haH)).mp hEq⟩
    · rintro ⟨a, t, hpr, -, hrt, hFE⟩
      have haH := s.down (s.down (s.down (hρH j) hpr) (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_pair.mpr (.inl rfl))
      have haN : IsName R.P a := by
        obtain ⟨a', _, e, -, hN'⟩ := (isName_iff.mp (hρN j)) _ hpr
        exact (ZFSet.pair_inj.mp e).1 ▸ hN'
      exact ⟨ZFSet.pair a t, hpr, {a}, ZFSet.mem_insert _ _, a, ZFSet.mem_singleton.mpr rfl,
        {a, t}, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
        t, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl, hrt,
        (hφEq s R hPow hRL (s.down hRP hrR) (hρH i) haH (hρN i) haN _ rfl rfl rfl rfl rfl
          fun k ↦ by rcases k with _ | _ | _ | _ | _ <;>
            first | exact hRP | exact hRL | exact s.down hRP hrR | exact hρH i | exact haH).mpr
          hFE⟩
  | not φ ih =>
    obtain ⟨ψ, hψ⟩ := ih
    let sh : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 4
    have hPF : PureFormula fun T (η : ℕ → ZFSet.{u}) ↦
        η 2 ∈ η 0 ∧ ∀ q ∈ η 0, ZFSet.pair q (η 2) ∈ η 1 →
          ¬ Realize T ψ (envCons (η 0) (envCons (η 1) (envCons q (fun n ↦ η (n + 3))))) := by
      have hB := (PureDelta0.mem 2 0).toPureFormula.and
        (PureFormula.ball 0 ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp
          (PureFormula.not ⟨ψ.reindex sh, fun T _ ζ _ ↦ realize_reindex T sh ψ ζ⟩)))
      exact hB.of_iff fun T _ η _ ↦ by
        simp only [envCons_zero, envCons_succ]
        refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun _ ↦
          imp_congr_right fun _ ↦ not_congr (iff_of_eq (congrArg (Realize T ψ) (funext fun k ↦ by
            rcases k with _ | _ | _ | k <;> rfl)))
    obtain ⟨χ, hχ⟩ := hPF
    refine ⟨χ, fun {U} _ {θ} s R hPow hRL {p ρ} hpH hρH hρN ↦ ?_⟩
    have hRP := s.down hPow ((mem_powersetIn R.P_mem).mpr ⟨R.P_mem, fun _ h ↦ h⟩)
    rw [hχ (HThetaSpace _ θ) (fun _ _ hu hv ↦ s.down hu hv) _
      (fun k ↦ by rcases k with _ | _ | _ | k <;>
        first | exact hRP | exact hRL | exact hpH | exact hρH _)]
    change (p ∈ R.P ∧ ∀ q ∈ R.P, R.Le q p →
      ¬ Realize (HThetaSpace _ θ) ψ (envCons R.P (envCons R.le (envCons q ρ)))) ↔
      ForcesInHTheta R θ (.not φ) p ρ
    exact and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun hqR ↦
      imp_congr_right fun _ ↦ not_congr (hψ s R hPow hRL (s.down hRP hqR) hρH hρN)
  | and φ₁ φ₂ ih₁ ih₂ =>
    obtain ⟨ψ₁, hψ₁⟩ := ih₁; obtain ⟨ψ₂, hψ₂⟩ := ih₂
    exact ⟨ψ₁.and ψ₂, fun {U} _ {θ} s R hPow hRL {p ρ} hpH hρH hρN ↦
      and_congr (hψ₁ s R hPow hRL hpH hρH hρN) (hψ₂ s R hPow hRL hpH hρH hρN)⟩
  | ex φ ih =>
    obtain ⟨ψ, hψ⟩ := ih
    obtain ⟨φN, hφN⟩ := pureFormula_isName
    let shN : ℕ → ℕ := fun | 0 => 3 | _ => 0
    let shP : ℕ → ℕ := fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 0 | n + 4 => n + 6
    have hPF : PureFormula fun T (η : ℕ → ZFSet.{u}) ↦
        η 2 ∈ η 0 ∧ ∀ q ∈ η 0, ZFSet.pair q (η 2) ∈ η 1 →
          ∃ r ∈ η 0, ZFSet.pair r q ∈ η 1 ∧
            ∃ σ ∈ T, Realize T φN (fun | 0 => η 0 | _ => σ) ∧
              Realize T ψ (envCons (η 0) (envCons (η 1)
                (envCons r (envCons σ (fun n ↦ η (n + 3)))))) := by
      have hPFN : PureFormula fun T (ζ : ℕ → ZFSet.{u}) ↦ Realize T φN (ζ ∘ shN) :=
        ⟨φN.reindex shN, fun T _ ζ _ ↦ realize_reindex T shN φN ζ⟩
      have hPFP : PureFormula fun T (ζ : ℕ → ZFSet.{u}) ↦ Realize T ψ (ζ ∘ shP) :=
        ⟨ψ.reindex shP, fun T _ ζ _ ↦ realize_reindex T shP ψ ζ⟩
      have hB := (PureDelta0.mem 2 0).toPureFormula.and
        (PureFormula.ball 0 ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp
          (PureFormula.bex 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.and
            (PureFormula.ex (hPFN.and hPFP))))))
      exact hB.of_iff fun T _ η _ ↦ by
        simp only [envCons_zero, envCons_succ]
        refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun _ ↦
          imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ exists_congr fun σ ↦ and_congr_right fun _ ↦
          and_congr (iff_of_eq (congrArg (Realize T φN) (funext fun k ↦ by cases k <;> rfl)))
            (iff_of_eq (congrArg (Realize T ψ) (funext fun k ↦ by
              rcases k with _ | _ | _ | _ | k <;> rfl)))
    obtain ⟨χ, hχ⟩ := hPF
    refine ⟨χ, fun {U} _ {θ} s R hPow hRL {p ρ} hpH hρH hρN ↦ ?_⟩
    have hRP := s.down hPow ((mem_powersetIn R.P_mem).mpr ⟨R.P_mem, fun _ h ↦ h⟩)
    rw [hχ (HThetaSpace _ θ) (fun _ _ hu hv ↦ s.down hu hv) _
      (fun k ↦ by rcases k with _ | _ | _ | k <;>
        first | exact hRP | exact hRL | exact hpH | exact hρH _)]
    change (p ∈ R.P ∧ ∀ q ∈ R.P, R.Le q p → ∃ r ∈ R.P, R.Le r q ∧
      ∃ σ ∈ HThetaSpace _ θ, Realize (HThetaSpace _ θ) φN (fun | 0 => R.P | _ => σ) ∧
        Realize (HThetaSpace _ θ) ψ (envCons R.P (envCons R.le (envCons r (envCons σ ρ))))) ↔
      ForcesInHTheta R θ (.ex φ) p ρ
    refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun _ ↦
      imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun hrR ↦
      and_congr_right fun _ ↦ exists_congr fun σ ↦ and_congr_right fun hσH ↦ ?_
    have hNIff : Realize (HThetaSpace _ θ) φN (fun | 0 => R.P | _ => σ) ↔ IsName R.P σ :=
      (hφN (HThetaSpace _ θ) (fun _ _ hu hv ↦ s.down hu hv) _
        (fun k ↦ by cases k <;> [exact hRP; exact hσH])).trans (isName_iff_pure s R.P_mem hσH)
    exact ⟨fun ⟨h1, h2⟩ ↦
        have hσN := hNIff.mp h1
        ⟨hσN, (hψ s R hPow hRL (s.down hRP hrR) (fun k ↦ by cases k <;> [exact hσH; exact hρH _])
          (fun k ↦ by cases k <;> [exact hσN; exact hρN _])).mp h2⟩,
      fun ⟨hσN, h2⟩ ↦
        ⟨hNIff.mpr hσN, (hψ s R hPow hRL (s.down hRP hrR)
          (fun k ↦ by cases k <;> [exact hσH; exact hρH _])
          (fun k ↦ by cases k <;> [exact hσN; exact hρN _])).mpr h2⟩⟩

/-- `ElemBridge` preserves and reflects `ForcesInHTheta` for every `ZFFormula`. -/
theorem bridge_forcesInHTheta {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {θ K p : ZFSet.{u}} (b0 : ElemBridge V W θ K)
    {P : ForcingPoset V} {Q : ForcingPoset W}
    (hPK : P.P ∈ K) (hPL : P.le ∈ K) (hpK : p ∈ K)
    (hPm : b0.map P.P = Q.P) (hLm : b0.map P.le = Q.le)
    (hPowV : TransitiveModel.powersetIn V P.P ∈ HThetaSpace V θ)
    (hPowW : TransitiveModel.powersetIn W Q.P ∈ HThetaSpace W θ)
    (φ : ZFFormula) {τs : ℕ → ZFSet.{u}} (hτsK : ∀ i, τs i ∈ K) (hτsN : ∀ i, IsName P.P (τs i)) :
    ForcesInHTheta P θ φ p τs ↔ ForcesInHTheta Q θ φ (b0.map p) (b0.map ∘ τs) := by
  obtain ⟨ψ, hψ⟩ := pureFormula_forcesInHTheta φ
  let η := envCons P.P (envCons P.le (envCons p τs))
  have hηK k : η k ∈ K := by
    rcases k with _ | _ | _ | k <;> [exact hPK; exact hPL; exact hpK; exact hτsK k]
  rw [← hψ b0.source.toHThetaSize P hPowV (b0.source.member hPL)
        (b0.source.member hpK) (fun i ↦ b0.source.member (hτsK i)) hτsN,
      b0.transfer ψ η hηK]
  have hcomp : b0.map ∘ η = envCons Q.P (envCons Q.le (envCons (b0.map p) (b0.map ∘ τs))) := by
    funext k; rcases k with _ | _ | _ | k <;> simp [η, hPm, hLm]
  rw [hcomp]
  exact hψ b0.target Q hPowW (hLm ▸ b0.image hPL) (b0.image hpK)
    (fun i ↦ b0.image (hτsK i)) (fun i ↦ bridge_isName b0 hPK hPm (hτsK i) (hτsN i))

/-! ### 2. Ground truth decision, `K[G] ∩ M = K`, and `ElemBridge.lift` -/

/-- Under `IsElemGeneric P K (G ∩ K)`, every `H(θ)^{M[G]}` formula with name parameters
in `K` is decided by a condition in `G ∩ K`. -/
theorem truth_elemGeneric_iff (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {θ K : ZFSet.{u}} (hK : ElemModel M.carrier θ K)
    (hPowH : TransitiveModel.powersetIn M.carrier P.P ∈ HThetaSpace M.carrier θ)
    (hPN : P.P ∈ K) (hLN : P.le ∈ K)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hGK : IsElemGeneric P K { p | p ∈ G ∧ p ∈ K })
    (φ : ZFFormula) {τs : ℕ → ZFSet.{u}} (hτsK : ∀ i, τs i ∈ K)
    (hτsN : ∀ i, IsName P.P (τs i)) :
    Realize (HThetaSpace (M.extend P hG).carrier θ) φ (val G ∘ τs) ↔
      ∃ r ∈ G, r ∈ K ∧ ForcesInHTheta P θ φ r τs := by
  have : TransitiveModel M.carrier := M.model
  have hτsH i := hK.member (hτsK i)
  have hτsM i := hK.inside (hτsK i)
  constructor
  · intro hR
    obtain ⟨p₀, hp₀G, hp₀F⟩ :=
      (truth_lemma_heredCardLtIn M P hK.mem hK.regular hK.omega hPowH hG φ hτsH hτsN).mp hR
    let D := ZFSet.sep (fun r ↦
      ForcesInHTheta P θ φ r τs ∨ ForcesInHTheta P θ (.not φ) r τs) P.P
    have hDM : D ∈ M.carrier := sep_mem_of_definable
      (((definable1_forcesInHTheta P hK.mem φ hτsM).or
        (definable1_forcesInHTheta P hK.mem (.not φ) hτsM)).of_iff fun _ _ ↦ Iff.rfl) P.P_mem
    obtain ⟨ψP, hψP⟩ := exists_formula_forcesInHTheta (M := M.carrier) φ
    obtain ⟨ψN, hψN⟩ := exists_formula_forcesInHTheta (M := M.carrier) (.not φ)
    let sh : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 3
    let params := envCons P.P (envCons P.le τs)
    have hParK i : params i ∈ K := by
      rcases i with _ | _ | i <;> [exact hPN; exact hLN; exact hτsK i]
    have hDK : D ∈ K := elemSubmodel_sep_mem hK.elem
      (heredCardLtIn_isTransitive hK.mem hK.regular.1)
      (φ := (ψP.reindex sh).or (ψN.reindex sh)) hParK hPN
      (hK.subset hDM (hK.member hPN) ZFSet.sep_subset) ZFSet.sep_subset fun r hrP ↦ by
        have hrH := hK.down (hK.member hPN) hrP
        rw [ZFSet.mem_sep, and_iff_right hrP]
        simp only [realize_or, realize_reindex]
        have hc : envCons r params ∘ sh = envCons P.P (envCons P.le (envCons r τs)) := by
          funext k; rcases k with _ | _ | _ | k <;> rfl
        rw [hc, hψP hK.mem hK.regular hK.omega P hPowH (hK.member hLN) hrH hτsH,
          hψN hK.mem hK.regular hK.omega P hPowH (hK.member hLN) hrH hτsH]
    have hDD : P.IsDense D := fun u huP ↦ by
      by_cases h : ∃ v ∈ P.P, P.Le v u ∧ ForcesInHTheta P θ φ v τs
      · obtain ⟨v, hvP, hvu, hvF⟩ := h; exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, .inl hvF⟩, hvu⟩
      · push Not at h; exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, .inr ⟨huP, h⟩⟩, P.le_refl u huP⟩
    obtain ⟨r, ⟨hrG, hrK⟩, hrD⟩ := hGK.meets_dense D hDK hDD
    rcases (ZFSet.mem_sep.mp hrD).2 with hrF | hrN
    · exact ⟨r, hrG, hrK, hrF⟩
    · obtain ⟨w, hwG, hwr, hwp₀⟩ := hG.directed hrG hp₀G
      exact (hrN.2 w (hG.subset hwG) hwr (hp₀F.mono hwp₀)).elim
  · rintro ⟨r, hrG, -, hrF⟩
    exact (truth_lemma_heredCardLtIn M P hK.mem hK.regular hK.omega hPowH hG φ hτsH hτsN).mpr
      ⟨r, hrG, hrF⟩

/-- The lifted map sending `val G τ` (`τ ∈ K`, `IsName P.P τ`) to `val H (b.map τ)`. -/
def liftMap {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {θ K : ZFSet.{u}} (b : ElemBridge V W θ K) (P : ForcingPoset V)
    (G H : Set ZFSet.{u}) (x : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if h : ∃ τ ∈ K, IsName P.P τ ∧ val G τ = x then val H (b.map h.choose) else ∅

/-- Generic lifting of `ElemBridge V W θ K` along compatible generics `G, H`
(works uniformly for both `CountableElemModel` and `ℵ₁`-sized `Pane`). -/
def ElemBridge.lift {V W : CTM.{u}} {θ K : ZFSet.{u}} (b : ElemBridge V.carrier W.carrier θ K)
    {P : ForcingPoset V.carrier} {Q : ForcingPoset W.carrier}
    (hPK : P.P ∈ K) (hLK : P.le ∈ K)
    (hPm : b.map P.P = Q.P) (hLm : b.map P.le = Q.le)
    (hPowV : TransitiveModel.powersetIn V.carrier P.P ∈ HThetaSpace V.carrier θ)
    (hPowW : TransitiveModel.powersetIn W.carrier Q.P ∈ HThetaSpace W.carrier θ)
    {G H : Set ZFSet.{u}} (hG : IsGeneric P G) (hH : IsGeneric Q H)
    (hGK : IsElemGeneric P K { p | p ∈ G ∧ p ∈ K })
    (hmap : ∀ p ∈ P.P, p ∈ K → (p ∈ G → b.map p ∈ H))
    (hKG : ElemModel (V.extend P hG).carrier θ (genericSubmodel P K G))
    (hSizeW' : HThetaSize (W.extend Q hH).carrier θ) :
    ElemBridge (V.extend P hG).carrier (W.extend Q hH).carrier θ (genericSubmodel P K G) where
  source := hKG
  target := hSizeW'
  map := liftMap b P G H
  image := fun hx ↦ by
    classical
    have hEx : ∃ τ ∈ K, IsName P.P τ ∧ val G τ = _ :=
      (mem_genericSubmodel_iff P hG.one_mem).mp hx
    simp only [liftMap, hEx, ↓reduceDIte]
    exact val_mem_heredCardLtIn W Q b.target.mem b.target.regular b.target.omega
      (hPm ▸ b.image hPK) hH (b.image hEx.choose_spec.1)
      (bridge_isName b hPK hPm hEx.choose_spec.1 hEx.choose_spec.2.1)
  transfer := fun φ ρ hρ ↦ by
    classical
    have hPick (i) : ∃ τ ∈ K, IsName P.P τ ∧ val G τ = ρ i :=
      (mem_genericSubmodel_iff P hG.one_mem).mp (hρ i)
    let τs i := (hPick i).choose
    have hτsK i := (hPick i).choose_spec.1
    have hτsN i := (hPick i).choose_spec.2.1
    have hτsV : val G ∘ τs = ρ := funext fun i ↦ (hPick i).choose_spec.2.2
    have hMcomp : liftMap b P G H ∘ ρ = val H ∘ (b.map ∘ τs) := funext fun i ↦ by
      have hEx := hPick i; simp only [Function.comp_apply, liftMap, hEx, ↓reduceDIte]
      exact congrArg (fun x ↦ val H (b.map x)) (by congr)
    rw [hMcomp, ← hτsV]
    have hfwd (ψ : ZFFormula) :
        Realize (HThetaSpace (V.extend P hG).carrier θ) ψ (val G ∘ τs) →
        Realize (HThetaSpace (W.extend Q hH).carrier θ) ψ (val H ∘ (b.map ∘ τs)) := fun hR ↦ by
      obtain ⟨r, hrG, hrK, hrF⟩ :=
        (truth_elemGeneric_iff V P b.source hPowV hPK hLK hG hGK ψ hτsK hτsN).mp hR
      have hrFW := (bridge_forcesInHTheta b hPK hLK hrK hPm hLm hPowV hPowW ψ hτsK hτsN).mp hrF
      exact (truth_lemma_heredCardLtIn W Q b.target.mem b.target.regular b.target.omega hPowW hH ψ
        (fun i ↦ b.image (hτsK i)) (fun i ↦ bridge_isName b hPK hPm (hτsK i) (hτsN i))).mpr
        ⟨b.map r, hmap r (hG.subset hrG) hrK hrG, hrFW⟩
    exact ⟨hfwd φ, fun hW ↦ by_contra fun hV ↦ hfwd (.not φ) hV hW⟩

/-- Ground intersection inside `H(θ)^M`: `K[G] ∩ H(θ)^M = K`. -/
theorem genericSubmodel_inter_htheta (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {θ K : ZFSet.{u}} (hK : ElemModel M.carrier θ K)
    (hPowH : TransitiveModel.powersetIn M.carrier P.P ∈ HThetaSpace M.carrier θ)
    (hPK : P.P ∈ K) (hLK : P.le ∈ K) (h1K : P.one ∈ K)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hGK : IsElemGeneric P K { p | p ∈ G ∧ p ∈ K }) {x : ZFSet.{u}} :
    x ∈ genericSubmodel P K G ∧ x ∈ HThetaSpace M.carrier θ ↔ x ∈ K := by
  have : TransitiveModel M.carrier := M.model
  have hPH := hK.member hPK; have hLH := hK.member hLK; have h1H := hK.member h1K
  constructor
  · rintro ⟨hxKG, hxH⟩
    obtain ⟨τ, hτK, hτN, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hxKG
    have hτH := hK.member hτK; have hτM := hK.inside hτK
    obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_eq hG hτM (check_mem P.one_mem (hK.toHThetaSize.mem_V hxH))
      hτN (isName_check P.one_mem_P _)).mp (val_check hG.one_mem _).symm
    obtain ⟨φEq, hφEq⟩ := pureFormula_forcesEq_on_names
    obtain ⟨φChk, hφChk⟩ := pureFormula_isCheck
    have hBodyPF : PureFormula fun T (η : ℕ → ZFSet.{u}) ↦
        ∃ c ∈ T, Realize T φChk (fun | 0 => η 2 | 1 => η 5 | _ => c) ∧
          Realize T φEq (fun | 0 => η 0 | 1 => η 1 | 2 => η 3 | 3 => η 4 | _ => c) := by
      have hC : PureFormula fun T (ζ : ℕ → ZFSet.{u}) ↦
          Realize T φChk (ζ ∘ fun | 0 => 3 | 1 => 6 | _ => 0) :=
        ⟨φChk.reindex (fun | 0 => 3 | 1 => 6 | _ => 0),
          fun T _ ζ _ ↦ realize_reindex T _ φChk ζ⟩
      have hE : PureFormula fun T (ζ : ℕ → ZFSet.{u}) ↦
          Realize T φEq (ζ ∘ fun | 0 => 1 | 1 => 2 | 2 => 4 | 3 => 5 | _ => 0) :=
        ⟨φEq.reindex (fun | 0 => 1 | 1 => 2 | 2 => 4 | 3 => 5 | _ => 0),
          fun T _ ζ _ ↦ realize_reindex T _ φEq ζ⟩
      exact (PureFormula.ex (hC.and hE)).of_iff fun T _ η _ ↦ by
        refine exists_congr fun c ↦ and_congr_right fun _ ↦
          and_congr (iff_of_eq (congrArg (Realize T φChk) (funext fun k ↦ by
            rcases k with _ | _ | _ <;> rfl)))
            (iff_of_eq (congrArg (Realize T φEq) (funext fun k ↦ by
              rcases k with _ | _ | _ | _ | _ <;> rfl)))
    obtain ⟨φBody, hφBody⟩ := hBodyPF
    have hBody_iff (r y) (hrH : r ∈ HThetaSpace M.carrier θ) (hyH : y ∈ HThetaSpace M.carrier θ) :
        Realize (HThetaSpace M.carrier θ) φBody
          (fun | 0 => P.P | 1 => P.le | 2 => P.one | 3 => r | 4 => τ | _ => y) ↔
        ForcesEq P r τ (check P.one y) := by
      rw [hφBody (HThetaSpace _ θ) (fun _ _ hu hv ↦ hK.down hu hv) _
        (fun k ↦ by rcases k with _ | _ | _ | _ | _ | _ <;>
          first | exact hPH | exact hLH | exact h1H | exact hrH | exact hτH | exact hyH)]
      have hcH := check_mem_heredCardLtIn hK.mem hK.regular hK.omega h1H hyH
      have hCIff c (hcH' : c ∈ HThetaSpace M.carrier θ) :
          Realize (HThetaSpace M.carrier θ) φChk (fun | 0 => P.one | 1 => y | _ => c) ↔
            c = check P.one y := by
        rw [hφChk (HThetaSpace M.carrier θ) (fun _ _ hu hv ↦ hK.down hu hv) _
          (fun k ↦ by rcases k with _ | _ | _ <;> first | exact h1H | exact hyH | exact hcH')]
        constructor
        · rintro ⟨f, -, hf, hyD, hyz⟩; exact (apply_eq_of_mem hf.1 hyz).symm.trans (hf.apply_eq hyD)
        · rintro rfl; exact exists_checkApprox_mem_heredCardLtIn hK.mem hK.regular hK.omega h1H hyH
      constructor
      · rintro ⟨c, hcH', hC, hE⟩
        obtain rfl := (hCIff c hcH').mp hC
        exact (hφEq hK.toHThetaSize P hPowH hLH hrH hτH hcH hτN (isName_check P.one_mem_P y) _
          rfl rfl rfl rfl rfl (fun k ↦ by rcases k with _ | _ | _ | _ | _ <;>
            first | exact hPH | exact hLH | exact hrH | exact hτH | exact hcH)).mp hE
      · intro hF
        exact ⟨check P.one y, hcH, (hCIff _ hcH).mpr rfl,
          (hφEq hK.toHThetaSize P hPowH hLH hrH hτH hcH hτN (isName_check P.one_mem_P y) _
            rfl rfl rfl rfl rfl (fun k ↦ by rcases k with _ | _ | _ | _ | _ <;>
              first | exact hPH | exact hLH | exact hrH | exact hτH | exact hcH)).mpr hF⟩
    let Q r := ∃ y ∈ HThetaSpace M.carrier θ, ForcesEq P r τ (check P.one y)
    let D := ZFSet.sep (fun r ↦ Q r ∨ ∀ q ∈ P.P, P.Le q r → ¬ Q q) P.P
    have hQDef : Definable1 M.carrier Q := by
      have hFE : Definable2 M.carrier (fun r c ↦ ForcesEq P r τ c) :=
        (DefinablePred.bex_const trans (singleton_mem hτM)
          ((definable3_forcesEq P).reindex (fun | 0 => 1 | 1 => 0 | _ => 2))).of_iff fun ρ _ ↦ by
          simp only [Function.comp_apply, envCons_zero, envCons_succ, ZFSet.mem_singleton,
            exists_eq_left]
      exact (DefinablePred.bex_const trans hK.space_mem
        ((DefinablePred.ex ((definable2_check P.one_mem).reindex (fun | 0 => 1 | _ => 0) |>.and
          (hFE.reindex (fun | 0 => 2 | _ => 0)))).of_iff fun _ _ ↦ by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]; rfl)).of_iff fun ρ _ ↦
        exists_congr fun y ↦ and_congr_right fun hyH ↦ by
          constructor
          · rintro ⟨c, _, hc, hF⟩; exact hc ▸ hF
          · intro hF; exact ⟨_, check_mem P.one_mem (trans hK.space_mem hyH), rfl, hF⟩
    have hDM : D ∈ M.carrier := by
      have hNeg : Definable1 M.carrier (fun r ↦ ∀ q ∈ P.P, P.Le q r → ¬ Q q) := by
        obtain ⟨φL, hφL⟩ := (PureDelta0.pair_mem 0 1 2).toPureFormula
        have hL : Definable2 M.carrier (fun q r ↦ P.Le q r) :=
          ⟨φL.reindex (fun | 0 => 0 | 1 => 2 | _ => 1), fun _ ↦ P.le, fun _ ↦ P.le_mem,
            fun ρ hρ ↦ by
              rw [realize_reindex, hφL M.carrier (fun _ _ hu hv ↦ trans hu hv) _
                (fun k ↦ by rcases k with _ | _ | _ <;> [exact hρ 0; exact hρ 1; exact P.le_mem])]
              rfl⟩
        exact (DefinablePred.ball_const trans P.P_mem (hL.imp (hQDef.reindex (fun _ ↦ 0)).not))
          |>.of_iff fun _ _ ↦ forall_congr' fun q ↦ imp_congr_right fun _ ↦
            by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact sep_mem_of_definable ((hQDef.or hNeg).of_iff fun _ _ ↦ Iff.rfl) P.P_mem
    let shB : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | _ => 0
    let φQ : ZFFormula := φBody.reindex shB |>.ex
    have hQEval s (hsH : s ∈ HThetaSpace M.carrier θ) :
        Realize (HThetaSpace M.carrier θ) φQ
          (fun | 0 => P.P | 1 => P.le | 2 => P.one | 3 => s | _ => τ) ↔ Q s := by
      simp only [φQ, realize_ex, realize_reindex, Set.mem_ofPred_eq]
      refine exists_congr fun y ↦ and_congr_right fun hyH ↦ ?_
      have hc : envCons y (fun | 0 => P.P | 1 => P.le | 2 => P.one | 3 => s | _ => τ) ∘ shB =
          fun | 0 => P.P | 1 => P.le | 2 => P.one | 3 => s | 4 => τ | _ => y :=
        funext fun k ↦ by rcases k with _ | _ | _ | _ | _ | _ <;> rfl
      rw [hc]; exact hBody_iff s y hsH hyH
    have hDK : D ∈ K := by
      let shQ : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 0 | _ => 4
      let shN : ℕ → ℕ := fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 0 | _ => 5
      have hPF : PureFormula fun T (η : ℕ → ZFSet.{u}) ↦
          Realize T φQ (η ∘ shQ) ∨
            ∀ q ∈ η 1, ZFSet.pair q (η 0) ∈ η 2 → ¬ Realize T φQ (envCons q η ∘ shN) :=
        (⟨φQ.reindex shQ, fun T _ η _ ↦ realize_reindex T shQ φQ η⟩ : PureFormula _).or
          (PureFormula.ball 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.imp
            (PureFormula.not ⟨φQ.reindex shN, fun T _ ζ _ ↦ realize_reindex T shN φQ ζ⟩)))
      obtain ⟨χ, hχ⟩ := hPF
      let params : ℕ → ZFSet.{u} := fun | 0 => P.P | 1 => P.le | 2 => P.one | _ => τ
      have hParK i : params i ∈ K := by rcases i with _ | _ | _ | _ <;> assumption
      refine elemSubmodel_sep_mem hK.elem (heredCardLtIn_isTransitive hK.mem hK.regular.1)
        (φ := χ) hParK hPK (hK.subset hDM hPH ZFSet.sep_subset) ZFSet.sep_subset fun r hrP ↦ ?_
      have hrH := hK.down hPH hrP
      rw [ZFSet.mem_sep, and_iff_right hrP, hχ (HThetaSpace _ θ) (fun _ _ hu hv ↦ hK.down hu hv) _
        (fun k ↦ by rcases k with _ | _ | _ | _ | _ <;>
          first | exact hrH | exact hPH | exact hLH | exact h1H | exact hτH)]
      have hc1 : envCons r params ∘ shQ =
          fun | 0 => P.P | 1 => P.le | 2 => P.one | 3 => r | _ => τ :=
        funext fun k ↦ by rcases k with _ | _ | _ | _ | _ <;> rfl
      rw [hc1, hQEval r hrH]
      refine or_congr_right (forall_congr' fun q ↦ imp_congr_right fun hqP ↦
        imp_congr_right fun _ ↦ not_congr ?_)
      have hc2 : envCons q (envCons r params) ∘ shN =
          fun | 0 => P.P | 1 => P.le | 2 => P.one | 3 => q | _ => τ :=
        funext fun k ↦ by rcases k with _ | _ | _ | _ | _ <;> rfl
      rw [hc2]; exact (hQEval q (hK.down hPH hqP)).symm
    have hDD : P.IsDense D := fun u huP ↦ by
      by_cases h : ∃ v ∈ P.P, P.Le v u ∧ Q v
      · obtain ⟨v, hvP, hvu, hvQ⟩ := h; exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, .inl hvQ⟩, hvu⟩
      · push Not at h; exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, .inr h⟩, P.le_refl u huP⟩
    obtain ⟨r, ⟨hrG, hrK⟩, hrD⟩ := hGK.meets_dense D hDK hDD
    rcases (ZFSet.mem_sep.mp hrD).2 with hrQ | hrNo
    · have hrH := hK.member hrK
      obtain ⟨y, hyK, hyR⟩ := elemSubmodel_witness hK.elem (φ := φBody.reindex shB)
        (ρ := fun | 0 => P.P | 1 => P.le | 2 => P.one | 3 => r | _ => τ)
        (fun i ↦ by rcases i with _ | _ | _ | _ | _ <;> assumption)
        (by
          obtain ⟨y₀, hy₀H, hy₀F⟩ := hrQ
          refine ⟨y₀, hy₀H, ?_⟩
          rw [realize_reindex]
          have hc : envCons y₀ (fun | 0 => P.P | 1 => P.le | 2 => P.one | 3 => r | _ => τ) ∘ shB =
              fun | 0 => P.P | 1 => P.le | 2 => P.one | 3 => r | 4 => τ | _ => y₀ :=
            funext fun k ↦ by rcases k with _ | _ | _ | _ | _ | _ <;> rfl
          rw [hc]; exact (hBody_iff r y₀ hrH hy₀H).mpr hy₀F)
      have hc : envCons y (fun | 0 => P.P | 1 => P.le | 2 => P.one | 3 => r | _ => τ) ∘ shB =
          fun | 0 => P.P | 1 => P.le | 2 => P.one | 3 => r | 4 => τ | _ => y :=
        funext fun k ↦ by rcases k with _ | _ | _ | _ | _ | _ <;> rfl
      have hyF := (hBody_iff r y hrH (hK.member hyK)).mp (by rwa [realize_reindex, hc] at hyR)
      have hyeq : val G τ = y :=
        ((truth_eq hG hτM (check_mem P.one_mem (hK.inside hyK)) hτN
          (isName_check P.one_mem_P y)).mpr ⟨r, hrG, hyF⟩).trans (val_check hG.one_mem y)
      rwa [hyeq]
    · obtain ⟨w, hwG, hwr, hwp₀⟩ := hG.directed hrG hp₀G
      exact (hrNo w (hG.subset hwG) hwr ⟨val G τ, hxH, hp₀F.mono hwp₀⟩).elim
  · intro hxK
    exact ⟨(mem_genericSubmodel_iff P hG.one_mem).mpr
        ⟨check P.one x, check_mem_model hK h1K hxK, isName_check P.one_mem_P x,
          val_check hG.one_mem x⟩,
      hK.member hxK⟩

/-- Ground intersection: `K[G] ∩ M = K` whenever `P ∈ K`, `𝒫^M(P) ∈ H(θ)^M`, and
`G ∩ K` is `(K, P)`-generic. -/
theorem genericSubmodel_inter_ground (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {θ K : ZFSet.{u}} (hK : ElemModel M.carrier θ K)
    (hPowH : TransitiveModel.powersetIn M.carrier P.P ∈ HThetaSpace M.carrier θ)
    (hPK : P.P ∈ K) (hLK : P.le ∈ K) (h1K : P.one ∈ K)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hGK : IsElemGeneric P K { p | p ∈ G ∧ p ∈ K }) {x : ZFSet.{u}} :
    x ∈ genericSubmodel P K G ∧ x ∈ M.carrier ↔ x ∈ K := by
  have : TransitiveModel M.carrier := M.model
  refine ⟨fun ⟨hxKG, hxM⟩ ↦ ?_, fun hxK ↦
    ⟨(genericSubmodel_inter_htheta M P hK hPowH hPK hLK h1K hG hGK).mpr hxK |>.1,
     hK.inside hxK⟩⟩
  refine (genericSubmodel_inter_htheta M P hK hPowH hPK hLK h1K hG hGK).mp ⟨hxKG, ?_⟩
  obtain ⟨τ, hτK, hτN, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hxKG
  have hτH := hK.member hτK; have hτM := hK.inside hτK
  have hPH := hK.member hPK
  have htcτH := tc_mem_heredCardLtIn hK.mem hK.regular.1 hτH
  let A := ZFSet.prod P.P (tc τ)
  have hAH : A ∈ HThetaSpace M.carrier θ := hK.toHThetaSize.prod hPH htcτH
  have hAM : A ∈ M.carrier := hK.toHThetaSize.mem_V hAH
  obtain ⟨-, κ, hκθ, htcAκ⟩ := (mem_heredCardLtIn hK.mem hK.regular.1).mp hAH
  have hκM := trans hK.mem hκθ
  have hAκ : HasInjectionIn M.carrier A κ :=
    hasInjectionIn_trans hAM (tc_mem hAM) hκM (hasInjectionIn_of_subset hAM (subset_tc A)) htcAκ
  let R (u w : ZFSet.{u}) : Prop :=
    ∃ p ∈ P.P, ∃ σ ∈ tc τ, u = ZFSet.pair p σ ∧ IsName P.P σ ∧ ForcesEq P p σ (check P.one w)
  have hRDef : Definable2 M.carrier R := by
    have hD : DefinablePred M.carrier (fun ρ ↦
        ∃ p ∈ P.P, ∃ σ ∈ tc τ, ρ 0 = ZFSet.pair p σ ∧ IsName P.P σ ∧
          ∃ c ∈ M.carrier, c = check P.one (ρ 1) ∧ ForcesEq P p σ c) :=
      DefinablePred.bex_const trans P.P_mem
        (DefinablePred.bex_const trans (tc_mem hτM)
          ((Delta0Pred.isPair trans nonempty 1 0 2).toDefinable.and
            (((definable1_isName P.P_mem).reindex (fun _ ↦ 0)).and
              (DefinablePred.ex
                (((definable2_check P.one_mem).reindex (fun | 0 => 4 | _ => 0)).and
                 ((definable3_forcesEq P).reindex (fun | 0 => 2 | 1 => 1 | _ => 0)))))))
        |>.of_iff fun _ _ ↦ by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact hD.of_iff fun ρ hρ ↦ exists_congr fun p ↦ and_congr_right fun _ ↦
      exists_congr fun σ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦
        ⟨fun ⟨c, _, hc, hF⟩ ↦ hc ▸ hF, fun hF ↦ ⟨_, check_mem P.one_mem (hρ 1), rfl, hF⟩⟩
  have hRUniq (u w₁ w₂) (hw₁M : w₁ ∈ M.carrier) (hw₂M : w₂ ∈ M.carrier)
      (h₁ : R u w₁) (h₂ : R u w₂) : w₁ = w₂ := by
    obtain ⟨p, hpP, σ, hστ, rfl, hσN, hF₁⟩ := h₁
    obtain ⟨p', -, σ', -, he, -, hF₂⟩ := h₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨H, hH, hpH⟩ := exists_generic M P hpP
    have hσM := TransitiveModel.trans (tc_mem hτM) hστ
    have e1 := (truth_eq hH hσM (check_mem P.one_mem hw₁M) hσN
      (isName_check P.one_mem_P w₁)).mpr ⟨p, hpH, hF₁⟩
    have e2 := (truth_eq hH hσM (check_mem P.one_mem hw₂M) hσN
      (isName_check P.one_mem_P w₂)).mpr ⟨p, hpH, hF₂⟩
    exact (val_check hH.one_mem w₁).symm.trans (e1.symm.trans (e2.trans (val_check hH.one_mem w₂)))
  let S := ZFSet.sep (fun u ↦ ∃ w ∈ M.carrier, R u w) A
  have hSM : S ∈ M.carrier :=
    sep_mem_of_definable ((DefinablePred.ex (hRDef.reindex (fun | 0 => 1 | _ => 0))).of_iff
      fun _ _ ↦ by simp only [Function.comp_apply, envCons_zero, envCons_succ]) hAM
  obtain ⟨W, hWM, hWmem⟩ := replacement_of_definable hRDef hSM fun u huS ↦
    let ⟨w, hwM, hwR⟩ := (ZFSet.mem_sep.mp huS).2
    ⟨w, ⟨hwM, hwR⟩, fun w' ⟨hw'M, hw'R⟩ ↦ hRUniq u w' w hw'M hwM hw'R hwR⟩
  have htcSub : tc (val G τ) ⊆ W := fun z hz ↦ by
    have hzM := TransitiveModel.trans (tc_mem hxM) hz
    obtain ⟨σ, hστ, hσN, hσval⟩ := mem_tc_val_exists_mem_tc hτN z hz
    have hσM := TransitiveModel.trans (tc_mem hτM) hστ
    obtain ⟨p, hpG, hpF⟩ := (truth_eq hG hσM (check_mem P.one_mem hzM) hσN
      (isName_check P.one_mem_P z)).mp (hσval.trans (val_check hG.one_mem z).symm)
    have hRps : R (ZFSet.pair p σ) z := ⟨p, hG.subset hpG, σ, hστ, rfl, hσN, hpF⟩
    exact (hWmem z).mpr ⟨hzM, ZFSet.pair p σ,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hG.subset hpG, hστ⟩, z, hzM, hRps⟩, hRps⟩
  let g := ZFSet.sep (fun pr ↦ ∃ u ∈ S, ∃ w ∈ W, pr = ZFSet.pair u w ∧ R u w) (ZFSet.prod S W)
  have hgM : g ∈ M.carrier :=
    sep_mem_of_definable
      (DefinablePred.bex_const trans hSM
        (DefinablePred.bex_const trans hWM
          ((Delta0Pred.isPair trans nonempty 1 0 2).toDefinable.and
            (hRDef.reindex (fun | 0 => 1 | _ => 0))))
        |>.of_iff fun _ _ ↦ by
          simp only [Function.comp_apply, envCons_zero, envCons_succ])
      (prod_mem hSM hWM)
  have hSurj : HasSurjectionIn M.carrier S W := by
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun u huS ↦ ?_⟩, fun w hwW ↦ ?_⟩
    · obtain ⟨w, hwM, hwR⟩ := (ZFSet.mem_sep.mp huS).2
      have hwW : w ∈ W := (hWmem w).mpr ⟨hwM, u, huS, hwR⟩
      exact ⟨w, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huS, hwW⟩, u, huS, w, hwW, rfl, hwR⟩,
        fun w' hw' ↦ by
          obtain ⟨_, u', _, w'', hw''W, he, hR'⟩ := ZFSet.mem_sep.mp hw'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact hRUniq u w' w (TransitiveModel.trans hWM hw''W) hwM hR' hwR⟩
    · obtain ⟨-, u, huS, huR⟩ := (hWmem w).mp hwW
      exact ⟨u, huS, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨huS, hwW⟩, u, huS, w, hwW, rfl, huR⟩⟩
  have hWS : HasInjectionIn M.carrier W S := hasInjectionIn_of_hasSurjectionIn hWM hSM hSurj
  have hSκ : HasInjectionIn M.carrier S κ :=
    hasInjectionIn_trans hSM hAM hκM (hasInjectionIn_of_subset hSM ZFSet.sep_subset) hAκ
  have hWκ : HasInjectionIn M.carrier W κ := hasInjectionIn_trans hWM hSM hκM hWS hSκ
  exact (mem_heredCardLtIn hK.mem hK.regular.1).mpr
    ⟨hxM, κ, hκθ, hasInjectionIn_trans (tc_mem hxM) hWM hκM
      (hasInjectionIn_of_subset (tc_mem hxM) htcSub) hWκ⟩

/-- Generic lifting of `ElemBridge` for a `CountableElemModel`. -/
@[nolint defsWithUnderscore]
def ElemBridge.lift_countable {V W : CTM.{u}} {θ K : ZFSet.{u}}
    (hK : CountableElemModel V.carrier θ K) (b : ElemBridge V.carrier W.carrier θ K)
    {P : ForcingPoset V.carrier} {Q : ForcingPoset W.carrier}
    (hPK : P.P ∈ K) (hLK : P.le ∈ K)
    (hPm : b.map P.P = Q.P) (hLm : b.map P.le = Q.le)
    (hPowV : TransitiveModel.powersetIn V.carrier P.P ∈ HThetaSpace V.carrier θ)
    (hPowW : TransitiveModel.powersetIn W.carrier Q.P ∈ HThetaSpace W.carrier θ)
    {G H : Set ZFSet.{u}} (hG : IsGeneric P G) (hH : IsGeneric Q H)
    (hGK : IsElemGeneric P K { p | p ∈ G ∧ p ∈ K })
    (hmap : ∀ p ∈ P.P, p ∈ K → (p ∈ G → b.map p ∈ H))
    (hKG : ElemModel (V.extend P hG).carrier θ (genericSubmodel P K G))
    (hSizeW' : HThetaSize (W.extend Q hH).carrier θ) :
    ElemBridge (V.extend P hG).carrier (W.extend Q hH).carrier θ (genericSubmodel P K G) :=
  let _ := hK
  b.lift hPK hLK hPm hLm hPowV hPowW hG hH hGK hmap hKG hSizeW'

/-- Generic lifting of `ElemBridge` for an `ℵ₁`-sized `Pane`. -/
@[nolint defsWithUnderscore]
def ElemBridge.lift_pane {V W : CTM.{u}} {θ K : ZFSet.{u}}
    (hK : Pane V.carrier θ K) (b : ElemBridge V.carrier W.carrier θ K)
    {P : ForcingPoset V.carrier} {Q : ForcingPoset W.carrier}
    (hPK : P.P ∈ K) (hLK : P.le ∈ K)
    (hPm : b.map P.P = Q.P) (hLm : b.map P.le = Q.le)
    (hPowV : TransitiveModel.powersetIn V.carrier P.P ∈ HThetaSpace V.carrier θ)
    (hPowW : TransitiveModel.powersetIn W.carrier Q.P ∈ HThetaSpace W.carrier θ)
    {G H : Set ZFSet.{u}} (hG : IsGeneric P G) (hH : IsGeneric Q H)
    (hGK : IsElemGeneric P K { p | p ∈ G ∧ p ∈ K })
    (hmap : ∀ p ∈ P.P, p ∈ K → (p ∈ G → b.map p ∈ H))
    (hKG : ElemModel (V.extend P hG).carrier θ (genericSubmodel P K G))
    (hSizeW' : HThetaSize (W.extend Q hH).carrier θ) :
    ElemBridge (V.extend P hG).carrier (W.extend Q hH).carrier θ (genericSubmodel P K G) :=
  let _ := hK
  b.lift hPK hLK hPm hLm hPowV hPowW hG hH hGK hmap hKG hSizeW'

end TopologyByExample.Forcing.Elementary
