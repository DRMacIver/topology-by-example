/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.GenericLift
public import TopologyByExample.Forcing.Boolean.Elementary.Size
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Model.ListSets
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Souslin.TreeSize

/-!
# Pane bridges, `ℵ₂`-cc generic lifting, and uniform forcing formulas

Provides:
- `Fits`, `unpair_mem_space`, `args`, `Fits.args_mem`,
- `Represents`, `formula` (drop-in match for `CaptureHull.formula`, with no `IsName` assumption),
- `PaneBridge` (`ElemBridge` + `Pane` + `fixed`/`first_fix`), `refl`, `small`, `fixed_set`,
  `ordinal`, `check_eq`, `name`, `fixes_node`, `fixes_binary_souslin_tree`,
- `isNGenericIn_one_of_aleph2CC`, `lift_pane`, `lift_bridge`, `hullGen_inter_kappa_eq`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel FormulaMeta

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M N : CTM.{u}} {θ K x y f A B : ZFSet.{u}}

/-- A forcing poset small enough for its forcing relation to be computed in `H(θ)^V`. -/
structure Fits (P : ForcingPoset V) (θ : ZFSet.{u}) : Prop extends HThetaSize V θ where
  /-- Poset carrier belongs to `H(θ)^V`. -/
  points : P.P ∈ HThetaSpace V θ
  /-- Poset order belongs to `H(θ)^V`. -/
  order : P.le ∈ HThetaSpace V θ
  /-- Internal powerset of the poset carrier belongs to `H(θ)^V`. -/
  power : TransitiveModel.powersetIn V P.P ∈ HThetaSpace V θ

/-- Coordinate extraction for a Kuratowski pair in `H(θ)^V`. -/
theorem unpair_mem_space {θ x y : ZFSet.{u}} (h : HThetaSize V θ)
    (hp : ZFSet.pair x y ∈ HThetaSpace V θ) :
    x ∈ HThetaSpace V θ ∧ y ∈ HThetaSpace V θ :=
  ⟨h.down (h.down hp (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
    h.down (h.down hp (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))⟩

/-- Standard argument environment `(P.P, P.le, p, ρ 0, ρ 1, ...)` for forcing formulas. -/
abbrev args (P : ForcingPoset V) (p : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u} :=
  envCons P.P (envCons P.le (envCons p ρ))

/-- Every entry of `args P p ρ` lies in `H(θ)^V` when `P` fits and parameters do. -/
theorem Fits.args_mem {P : ForcingPoset V} {θ p : ZFSet.{u}} (h : Fits P θ)
    (hp : p ∈ HThetaSpace V θ) {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ HThetaSpace V θ) (i : ℕ) :
    args P p ρ i ∈ HThetaSpace V θ := by
  rcases i with _ | _ | _ | i
  exacts [h.points, h.order, hp, hρ i]

/-- A formula `ψ` uniformly represents `ForcesInHTheta P θ φ` (no `IsName` assumption). -/
def Represents (φ ψ : ZFFormula) : Prop :=
  ∀ {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V) {θ}, Fits P θ →
    ∀ {p : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}, p ∈ HThetaSpace V θ →
    (∀ i, ρ i ∈ HThetaSpace V θ) →
    (Realize (HThetaSpace V θ) ψ (args P p ρ) ↔ ForcesInHTheta P θ φ p ρ)

private theorem pair_test_d0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ∃ w ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair (ρ 4) (ρ 5)) w ∈ ρ 0 ∧ ρ 3 ∈ w := by
  have hv : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ZFSet.pair (ρ 5) (ρ 6)) (ρ 0) ∈ ρ 1 :=
    (PureDelta0.bex_pair_mem 1 ((PureDelta0.isPair 7 8 1).and (PureDelta0.eq 0 2))).of_iff
      fun ρ ↦ ⟨fun ⟨_, _, h, e, e'⟩ ↦ by
        simp only [envCons_zero, envCons_succ] at e e'; rwa [e, e'] at h,
        fun h ↦ ⟨_, _, h, rfl, rfl⟩⟩
  exact .bex_ran 0 (hv.and (PureDelta0.mem 4 0))

private theorem atomic_eq : ∃ φ : ZFFormula, ∀ {U : Set ZFSet.{u}} [TransitiveModel U]
    (P : ForcingPoset U) {θ}, Fits P θ → ∀ ρ, (∀ i, ρ i ∈ HThetaSpace U θ) →
    ρ 0 = P.P → ρ 1 = P.le → (Realize (HThetaSpace U θ) φ ρ ↔ ForcesEq P (ρ 2) (ρ 3) (ρ 4)) := by
  obtain ⟨φ, hφ⟩ := (pureDelta0_isForcesEqApprox.{u}.and pair_test_d0).toPureFormula.ex
  refine ⟨φ, fun P θ h ρ hρ he hl ↦ ?_⟩
  rw [hφ _ (fun _ _ hu hv ↦ h.down hu hv) _ hρ]; simp only [envCons_zero, envCons_succ, he, hl]
  refine ⟨fun ⟨F, _, hf, _, _, hw, hp⟩ ↦
      let ht := (isForcesEqApprox_iff_pureDelta0 P F).mpr hf
      (ht.mem_apply_iff (mem_dom.mpr ⟨_, hw⟩)).mp ((apply_eq_of_mem ht.1 hw).symm ▸ hp),
    fun hp ↦ by
      obtain ⟨F, hf, hv, hd⟩ := exists_forcesEqApprox_mem_heredCardLtIn
        h.mem h.regular h.omega P h.power (hρ 3) (hρ 4)
      have hw := pair_apply_mem hv.1 hd
      exact ⟨_, hf, (isForcesEqApprox_iff_pureDelta0 P F).mp hv, _,
        mem_ran.mpr ⟨_, hw⟩, hw, (hv.mem_apply_iff hd).mpr hp⟩⟩

/-- Uniform representation of `ForcesInHTheta` for every `ZFFormula` (no `IsName` hypothesis). -/
theorem formula (φ : ZFFormula) : ∃ ψ, Represents.{u} φ ψ := by
  induction φ with
  | eq i j =>
    obtain ⟨ψ, hψ⟩ := atomic_eq.{u}
    let f : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => i + 3 | _ => j + 3
    exact ⟨ψ.reindex f, fun P _ hP _ _ hp hρ ↦ by
      rw [realize_reindex, ForcesInHTheta]
      exact hψ P hP _ (fun k ↦ hP.args_mem hp hρ (f k)) rfl rfl⟩
  | mem i j =>
    obtain ⟨ψ, hψ⟩ := atomic_eq.{u}
    let sh : ℕ → ℕ := fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 7 | _ => 1
    have hr : PureFormula fun T ρ ↦ Realize T ψ ρ := ⟨ψ, fun _ _ _ _ ↦ Iff.rfl⟩
    obtain ⟨χ, hχ⟩ := (PureDelta0.mem 2 0).toPureFormula.and (PureFormula.ball 0
      ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp (PureFormula.bex 1
        ((PureDelta0.pair_mem 0 1 3).toPureFormula.and (PureFormula.bex_pair_mem 6
          ((PureDelta0.mem 0 4).toPureFormula.and ((PureDelta0.pair_mem 2 0 5).toPureFormula.and
            (hr.reindex sh))))))))
    let f : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => i + 3 | _ => j + 3
    refine ⟨χ.reindex f, fun P _ hP _ _ hp hρ ↦ ?_⟩
    rw [realize_reindex,
      hχ _ (fun _ _ ha hb ↦ hP.down ha hb) (args P _ _ ∘ f) (fun k ↦ hP.args_mem hp hρ (f k)),
      ForcesInHTheta, ForcesMem]
    refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun hq ↦
      imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun hs ↦
      and_congr_right fun _ ↦ exists_congr fun z ↦ exists_congr fun t ↦
      and_congr_right fun hz ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
    have hu := unpair_mem_space hP.toHThetaSize (hP.down (hρ j) hz)
    exact hψ P hP _ (fun k ↦ by
      rw [Function.comp_apply]; rcases sh k with _ | _ | _ | _ | m
      exacts [hu.2, hu.1, hP.down hP.points hs, hP.down hP.points hq,
        hP.args_mem hp hρ (f m)]) rfl rfl
  | and _ _ ih₁ ih₂ =>
    obtain ⟨a, ha⟩ := ih₁; obtain ⟨b, hb⟩ := ih₂
    exact ⟨a.and b, fun P _ hP _ _ hp hρ ↦ by
      rw [realize_and, ForcesInHTheta, ha P hP hp hρ, hb P hP hp hρ]⟩
  | not _ ih =>
    obtain ⟨ψ, hψ⟩ := ih
    let sw : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | k + 3 => k + 4
    have hr : PureFormula fun T ρ ↦ Realize T ψ ρ := ⟨ψ, fun _ _ _ _ ↦ Iff.rfl⟩
    obtain ⟨χ, hχ⟩ := (PureDelta0.mem 2 0).toPureFormula.and (PureFormula.ball 0
      ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp (hr.reindex sw).not))
    refine ⟨χ, fun P _ hP p ρ hp hρ ↦ ?_⟩
    rw [hχ _ (fun _ _ ha hb ↦ hP.down ha hb) _ (hP.args_mem hp hρ), ForcesInHTheta]
    refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun hq ↦
      imp_congr_right fun _ ↦ not_congr ?_
    have he : envCons q (args P p ρ) ∘ sw = args P q ρ :=
      funext fun k ↦ by rcases k with _ | _ | _ | _ <;> rfl
    rw [he]; exact hψ P hP (hP.down hP.points hq) hρ
  | ex _ ih =>
    obtain ⟨ψ, hψ⟩ := ih
    let sh : ℕ → ℕ := fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 0 | k + 4 => k + 6
    obtain ⟨φN, hφN⟩ := pureFormula_isName.{u}
    have hrN : PureFormula fun T ρ ↦ Realize T φN ρ := ⟨φN, fun _ _ _ _ ↦ Iff.rfl⟩
    have hr : PureFormula fun T ρ ↦ Realize T ψ ρ := ⟨ψ, fun _ _ _ _ ↦ Iff.rfl⟩
    obtain ⟨χ, hχ⟩ := (PureDelta0.mem 2 0).toPureFormula.and (PureFormula.ball 0
      ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp (PureFormula.bex 1
        ((PureDelta0.pair_mem 0 1 3).toPureFormula.and (PureFormula.ex
          ((hrN.reindex fun | 0 => 3 | _ => 0).and (hr.reindex sh)))))))
    refine ⟨χ, fun P _ hP p ρ hp hρ ↦ ?_⟩
    rw [hχ _ (fun _ _ ha hb ↦ hP.down ha hb) _ (hP.args_mem hp hρ), ForcesInHTheta]
    refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun _ ↦
      imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun hrP ↦
      and_congr_right fun _ ↦ exists_congr fun σ ↦ and_congr_right fun hσH ↦
      and_congr ?_ ?_
    · rw [hφN _ (fun _ _ ha hb ↦ hP.down ha hb) _ fun k ↦ by
        rcases k with _ | _ <;> first | exact hP.points | exact hσH]
      exact isName_iff_pure hP.toHThetaSize (hP.mem_V hP.points) hσH
    · have he : envCons σ (envCons r (envCons q (args P p ρ))) ∘ sh = args P r (envCons σ ρ) :=
        funext fun k ↦ by rcases k with _ | _ | _ | _ | _ <;> rfl
      rw [he]
      exact hψ P hP (hP.down hP.points hrP) fun k ↦ by cases k <;> [exact hσH; exact hρ _]

/-- An `ElemBridge` from a `Pane` that fixes `ω₁^V` pointwise and as a set. -/
structure PaneBridge (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (θ K : ZFSet.{u}) extends ElemBridge V W θ K where
  /-- Source elementary submodel contains all countable ordinals. -/
  pane : Pane V θ K
  /-- Fixes every countable ordinal. -/
  fixed : ∀ {α}, α ∈ aleph1In V → map α = α
  /-- Fixes `ω₁^V`. -/
  first_fix : map (aleph1In V) = aleph1In V

namespace PaneBridge

/-- The identity `PaneBridge` on a `Pane`. -/
def refl (h : Pane V θ K) : PaneBridge V V θ K where
  toElemBridge := ElemBridge.refl h.toElemModel
  pane := h
  fixed := fun _ ↦ rfl
  first_fix := rfl

variable (b : PaneBridge V W θ K)
include b

/-- `b` carries any small set in `K` onto the image of its elements. -/
theorem small (ha : A ∈ K) (hs : HasInjectionIn V A (aleph1In V)) :
    y ∈ b.map A ↔ ∃ z ∈ A, b.map z = y :=
  b.toElemBridge.small b.pane b.first_fix b.fixed ha hs

/-- `b` fixes every small set of fixed objects. -/
theorem fixed_set (ha : A ∈ K) (hs : HasInjectionIn V A (aleph1In V))
    (he : ∀ z ∈ A, b.map z = z) : b.map A = A :=
  b.toElemBridge.fixed_set b.pane b.first_fix b.fixed ha hs he

/-- `b` fixes every ordinal below `ω₂^V` in `K`. -/
theorem ordinal (hx : x ∈ K) (ho : x ∈ aleph2In V) : b.map x = x :=
  b.toElemBridge.ordinal b.pane b.first_fix b.fixed hx ho

/-- `b` preserves check names. -/
theorem check_eq {a : ZFSet.{u}} (ha : a ∈ K) (hx : x ∈ K) :
    b.map (check a x) = check (b.map a) (b.map x) := by
  obtain ⟨φ, hφ⟩ := pureFormula_isCheck.{u}
  have hcH := check_mem_heredCardLtIn b.source.mem b.source.regular b.source.omega
    (b.source.member ha) (b.source.member hx)
  have hc_iff : ∀ (U : Set ZFSet.{u}) [TransitiveModel U] {θ' u v c : ZFSet.{u}},
      HThetaSize U θ' → u ∈ HThetaSpace U θ' → v ∈ HThetaSpace U θ' → c ∈ HThetaSpace U θ' →
      (Realize (HThetaSpace U θ') φ (fun | 0 => u | 1 => v | _ => c) ↔ c = check u v) := by
    intro U _ θ' u v c hsz hu hv hc
    rw [hφ (HThetaSpace U θ') (fun _ _ hp hq ↦ hsz.down hp hq) _ fun i ↦ by
      rcases i with _ | _ | _ <;> first | exact hu | exact hv | exact hc]
    exact ⟨fun ⟨_, _, hg, hvD, hvg⟩ ↦ (apply_eq_of_mem hg.1 hvg).symm.trans (hg.apply_eq hvD),
      fun he ↦ he ▸ exists_checkApprox_mem_heredCardLtIn hsz.mem hsz.regular hsz.omega hu hv⟩
  have hcK : check a x ∈ K := elemSubmodel_mem_of_unique_def b.source.elem
    (φ := φ.reindex fun | 0 => 1 | 1 => 2 | _ => 0)
    (ρ := fun | 0 => a | _ => x) (fun i ↦ by cases i <;> assumption) hcH fun z hzH ↦ by
      rw [realize_reindex]
      have hcomp : envCons z (fun | 0 => a | _ => x) ∘ (fun | 0 => 1 | 1 => 2 | _ => 0) =
          (fun | 0 => a | 1 => x | _ => z) := funext fun i ↦ by rcases i with _ | _ | _ <;> rfl
      rw [hcomp]
      exact hc_iff V b.source.toHThetaSize (b.source.member ha) (b.source.member hx) hzH
  have h1 := (hc_iff V b.source.toHThetaSize (b.source.member ha) (b.source.member hx) hcH).mpr rfl
  have h2 := (b.transfer φ (fun | 0 => a | 1 => x | _ => check a x)
    (fun i ↦ by rcases i with _ | _ | _ <;> assumption)).mp h1
  have hcomp : b.map ∘ (fun | 0 => a | 1 => x | _ => check a x) =
      (fun | 0 => b.map a | 1 => b.map x | _ => b.map (check a x)) :=
    funext fun i ↦ by rcases i with _ | _ | _ <;> rfl
  rw [hcomp] at h2
  exact (hc_iff W b.target (b.image ha) (b.image hx) (b.image hcK)).mp h2

/-- `b` preserves `IsName`. -/
theorem name (hb : B ∈ K) (hx : x ∈ K) (hn : IsName B x) :
    IsName (b.map B) (b.map x) := by
  obtain ⟨φ, hφ⟩ := pureFormula_isName.{u}
  have h1 := (isName_iff_pure b.source.toHThetaSize
    (b.source.inside hb) (b.source.member hx)).mpr hn
  have h1' := (hφ (HThetaSpace V θ) (fun _ _ hu hv ↦ b.source.down hu hv)
    (envOfList [B, x]) fun i ↦ b.source.member (b.source.listed (by simp [hb, hx]) i)).mpr h1
  have h2 := (b.transfer φ (envOfList [B, x]) (b.source.listed (by simp [hb, hx]))).mp h1'
  have hcomp : b.map ∘ envOfList [B, x] = envOfList [b.map B, b.map x] := funext fun i ↦ by
    rcases i with _ | _ | i <;> simp [envOfList, b.empty]
  rw [hcomp] at h2
  exact (isName_iff_pure b.target (b.target.mem_V (b.image hb)) (b.image hx)).mp
    ((hφ (HThetaSpace W θ) (fun _ _ hu hv ↦ b.target.down hu hv)
      (envOfList [b.map B, b.map x]) fun i ↦ by
        rcases i with _ | _ | i <;>
          first | exact b.image hb | exact b.image hx | exact b.target.empty).mp h2)

/-- `b` fixes every `2^{<ω₁}` node in `K`. -/
theorem fixes_node (hxK : x ∈ K) (hnode : ∃ α ∈ aleph1In V, ZFSet.IsFunc α (zfNat 2) x) :
    b.map x = x := by
  obtain ⟨α, hα, hfn⟩ := hnode
  have hxV := b.source.inside hxK
  have hαV := trans (M := V) aleph1In_mem hα
  have h2V : zfNat.{u} 2 ∈ V := trans (M := V) omega_mem (zfNat_mem_omega 2)
  let g := ZFSet.pairSep (fun p β ↦ ∃ i ∈ zfNat 2, p = ZFSet.pair β i) x α
  have hx_cnt : IsCountableIn V x :=
    isCountableIn_of_hasInjectionIn hxV hαV ⟨g, pairSep_mem (by zfdef) hxV hαV,
      ⟨⟨fun _ hp ↦ let ⟨_, ha, _, hb, he, _⟩ := ZFSet.mem_pairSep.mp hp
          he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, fun p hp ↦ by
        obtain ⟨β, hβ, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hp)
        exact ⟨β, ZFSet.mem_pairSep.mpr ⟨_, hp, _, hβ, rfl, i, hi, rfl⟩, fun _ hγ ↦ by
          obtain ⟨_, _, _, _, he1, _, _, he2⟩ := ZFSet.mem_pairSep.mp hγ
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1; exact (ZFSet.pair_inj.mp he2).1.symm⟩⟩,
       fun p₁ hp₁ _ _ β _ h₁ h₂ ↦ by
        obtain ⟨_, _, _, _, he1, i₁, _, rfl⟩ := ZFSet.mem_pairSep.mp h₁
        obtain ⟨_, _, _, _, he2, i₂, _, rfl⟩ := ZFSet.mem_pairSep.mp h₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
        have huniq := (hfn.2 β (ZFSet.pair_mem_prod.mp (hfn.1 hp₁)).1).choose_spec.2
        exact congrArg (ZFSet.pair β) ((huniq i₁ hp₁).trans (huniq i₂ (by assumption)).symm)⟩⟩
      (hasInjectionIn_of_mem_cardSuccIn omega_mem hα)
  exact b.fixed_set hxK (hasInjectionIn_trans hxV omega_mem aleph1In_mem hx_cnt
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) fun _ hp ↦ by
      obtain ⟨β, hβ, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hp)
      have hβα : β ∈ aleph1In V := isOrdinal_aleph1In.mem_trans hβ hα
      have hiα : i ∈ aleph1In V := (isOrdinal_aleph1In (M := V)).mem_trans
        (((isOrdinal_aleph1In (M := V)).mem omega_mem_aleph1In).mem_trans hi
          (zfNat_mem_omega.{u} 2))
        omega_mem_aleph1In
      rw [b.pair (b.pane.all hβα) (b.pane.all hiα), b.fixed hβα, b.fixed hiα]

/-- `b` fixes every binary Souslin tree in `K`. -/
theorem fixes_binary_souslin_tree {T : ZFSet.{u}}
    (hTK : T ∈ K) (hT : IsBinarySouslinTreeIn V T) : b.map T = T := by
  have hTsz := hT.hasInjectionIn_aleph1 (b.source.inside hTK)
  exact b.fixed_set hTK hTsz fun t ht ↦ b.fixes_node (b.pane.small hTK hTsz ht) (hT.1 t ht)

end PaneBridge

/-- For any `ℵ₂`-cc poset `P` and any `Pane` `K` containing `P.P, P.le`, `P.one` is
`(K, P)`-generic. -/
theorem isNGenericIn_one_of_aleph2CC {P : ForcingPoset V} (hK : Pane V θ K)
    (hPP : P.P ∈ K) (hPL : P.le ∈ K) (hcc : HasAleph2CC V P) :
    IsNGenericIn V P K P.one :=
  ⟨P.one_mem_P, fun D hDK hDP hDD ↦ by
    obtain ⟨A, hAK, hAMax, hAD⟩ :=
      elemSubmodel_exists_maxAntichain_in hK.mem hK.regular hK.elem P hPP hPL hDK hDP hDD
    have hAsubK : A ⊆ K := hK.small hAK (hcc A (hK.inside hAK) hAMax.1)
    intro r hrP
    obtain ⟨a, haA, u, huP, hur, hua⟩ := hAMax.2 r hrP.mem_left
    exact ⟨a, ZFSet.mem_inter.mpr ⟨hAD haA, hAsubK haA⟩, u, huP, hur, hua⟩⟩

/-- Lifting a `Pane` through an `ℵ₂`-cc forcing that preserves `ℵ₁`. -/
theorem lift_pane {P : ForcingPoset M.carrier} (h₀ : Pane M.carrier θ K)
    (hP : Fits P θ) (hPP : P.P ∈ K) (hPL : P.le ∈ K) (hP1 : P.one ∈ K)
    (hcc : HasAleph2CC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    Pane (M.extend P hG).carrier θ (genericSubmodel P K G) := by
  let : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  have hSize' : HThetaSize (M.extend P hG).carrier θ :=
    ⟨subset_genericExtension P hG.one_mem hP.mem,
     isRegularCardinalIn_of_mem_heredCardLtIn M P hP.mem hP.regular hP.omega hP.points hG,
     h1 ▸ hP.large⟩
  exact ⟨genericSubmodel_elem M P h₀.toElemModel hP.power hPP hPL
    (isNGenericIn_one_of_aleph2CC h₀ hPP hPL hcc) hG hG.one_mem hSize',
    fun α hα ↦ by
      rw [h1] at hα
      exact (mem_genericSubmodel_iff P hG.one_mem).mpr
        ⟨check P.one α, check_mem_model h₀.toElemModel hP1 (h₀.all hα),
          isName_check P.one_mem_P α, val_check hG.one_mem α⟩⟩

/-- Lifting a `PaneBridge` across a pair of `ℵ₂`-cc forcings agreeing along `b₀.map` on
`P.P ∩ K`. -/
theorem lift_bridge {P : ForcingPoset M.carrier} {Q : ForcingPoset N.carrier}
    (b₀ : PaneBridge M.carrier N.carrier θ K)
    (hP : Fits P θ) (hPP : P.P ∈ K) (hPL : P.le ∈ K) (hP1 : P.one ∈ K)
    (hPcc : HasAleph2CC M.carrier P)
    (hQ : Fits Q θ) (hQP : b₀.map P.P = Q.P) (hQL : b₀.map P.le = Q.le) (hQ1 : b₀.map P.one = Q.one)
    {G H : Set ZFSet.{u}} (hG : IsGeneric P G) (hH : IsGeneric Q H)
    (hagree : ∀ p ∈ P.P, p ∈ K → (p ∈ G ↔ b₀.map p ∈ H))
    (h1P : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (h1Q : aleph1In (N.extend Q hH).carrier = aleph1In N.carrier) :
    ∃ b : PaneBridge (M.extend P hG).carrier (N.extend Q hH).carrier θ (genericSubmodel P K G),
      (∀ τ ∈ K, IsName P.P τ → b.map (val G τ) = val H (b₀.map τ)) ∧
      (∀ x ∈ K, b.map x = b₀.map x) := by
  have hpane := lift_pane b₀.pane hP hPP hPL hP1 hPcc hG h1P
  have hGK := isElemGeneric_of_isNGenericIn b₀.source hPP hPL hP1
    (isNGenericIn_one_of_aleph2CC b₀.pane hPP hPL hPcc) hG hG.one_mem
  have hSizeW' : HThetaSize (N.extend Q hH).carrier θ :=
    ⟨subset_genericExtension Q hH.one_mem hQ.mem,
     isRegularCardinalIn_of_mem_heredCardLtIn N Q hQ.mem hQ.regular hQ.omega hQ.points hH,
     h1Q ▸ hQ.large⟩
  let eb := b₀.toElemBridge.lift_pane b₀.pane hPP hPL hQP hQL hP.power hQ.power hG hH hGK
    (fun p hpP hpK hpG ↦ (hagree p hpP hpK).mp hpG) hpane.toElemModel hSizeW'
  have hval_eq : ∀ τ ∈ K, IsName P.P τ → eb.map (val G τ) = val H (b₀.map τ) := fun τ hτK hτN ↦ by
    classical
    have hEx : ∃ σ ∈ K, IsName P.P σ ∧ val G σ = val G τ := ⟨τ, hτK, hτN, rfl⟩
    change liftMap b₀.toElemBridge P G H (val G τ) = val H (b₀.map τ)
    simp only [liftMap, hEx, ↓reduceDIte]
    let ρ : ℕ → ZFSet.{u} := fun | 0 => hEx.choose | _ => τ
    have hρK : ∀ i, ρ i ∈ K := fun i ↦ by
      cases i <;> [exact hEx.choose_spec.1; exact hτK]
    have hρN : ∀ i, IsName P.P (ρ i) := fun i ↦ by
      cases i <;> [exact hEx.choose_spec.2.1; exact hτN]
    obtain ⟨p, hpG, hpK, hpF⟩ := (truth_elemGeneric_iff M P b₀.source hP.power hPP hPL hG hGK
      (.eq 0 1) hρK hρN).mp (show (val G ∘ ρ) 0 = (val G ∘ ρ) 1 from hEx.choose_spec.2.2)
    have hpFW := (bridge_forcesInHTheta b₀.toElemBridge hPP hPL hpK hQP hQL hP.power hQ.power
      (.eq 0 1) hρK hρN).mp hpF
    exact (truth_lemma_heredCardLtIn N Q hQ.mem hQ.regular hQ.omega hQ.power hH (.eq 0 1)
      (fun i ↦ b₀.image (hρK i))
      (fun i ↦ bridge_isName b₀.toElemBridge hPP hQP (hρK i) (hρN i))).mpr
      ⟨b₀.map p, (hagree p (hG.subset hpG) hpK).mp hpG, hpFW⟩
  have hx_eq : ∀ x ∈ K, eb.map x = b₀.map x := fun x hxK ↦ by
    have h1 := hval_eq (check P.one x) (check_mem_model b₀.source hP1 hxK)
      (isName_check P.one_mem_P x)
    rwa [val_check hG.one_mem, b₀.check_eq hP1 hxK, hQ1, val_check hH.one_mem] at h1
  exact ⟨⟨eb, hpane,
    fun hα ↦ by rw [h1P] at hα; exact (hx_eq _ (b₀.pane.all hα)).trans (b₀.fixed hα),
    by rw [h1P]; exact (hx_eq _ b₀.pane.first).trans b₀.first_fix⟩, hval_eq, hx_eq⟩

/-- Lifting a `Pane` through an `ℵ₂`-cc forcing preserving `ℵ₁` and `ℵ₂` preserves `K ∩ ω₂`. -/
theorem hullGen_inter_kappa_eq {P : ForcingPoset M.carrier} (h₀ : Pane M.carrier θ K)
    (hP : Fits P θ) (hPP : P.P ∈ K) (hPL : P.le ∈ K) (hP1 : P.one ∈ K)
    (hcc : HasAleph2CC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h2 : aleph2In (M.extend P hG).carrier = aleph2In M.carrier) :
    genericSubmodel P K G ∩ aleph2In (M.extend P hG).carrier = K ∩ aleph2In M.carrier := by
  have hGK := isElemGeneric_of_isNGenericIn h₀.toElemModel hPP hPL hP1
    (isNGenericIn_one_of_aleph2CC h₀ hPP hPL hcc) hG hG.one_mem
  rw [h2]; ext α; simp only [ZFSet.mem_inter]
  exact ⟨fun ⟨haG, ha2⟩ ↦
      ⟨(genericSubmodel_inter_ground M P h₀.toElemModel hP.power hPP hPL hP1 hG hGK).mp
        ⟨haG, trans aleph2In_mem ha2⟩, ha2⟩,
    fun ⟨haK, ha2⟩ ↦
      ⟨((genericSubmodel_inter_ground M P h₀.toElemModel hP.power hPP hPL hP1 hG hGK).mpr haK).1,
        ha2⟩⟩

end TopologyByExample.Forcing.Elementary
