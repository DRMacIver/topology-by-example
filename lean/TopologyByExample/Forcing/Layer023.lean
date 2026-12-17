/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.AxiomConsistency
public import TopologyByExample.Forcing.Examples.CountablyClosedForcing
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Forcing.Internal.HTheta
public import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# `TopologyByExample.Forcing.Layer023`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Examples.LargePowerModel
section _Consolidated_003

/-!
# Adding finitely indexed alephs of Cohen reals over CH

If CH holds, each uncountable finite-index aleph κ satisfies κ^ω = κ.
A ccc poset of size at most κ therefore has at most κ antichains, and
the same bound holds for countable sequences of antichains. Applying
this to the names for reals gives the upper bound for the continuum
after adding κ Cohen reals. In particular, we can make the continuum
ℵ₇ even when the ground model has a large power set of ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem definable2_funsIn_omega :
    Definable2 M (fun β F => F = TransitiveModel.funsIn M ZFSet.omega β) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hDef : DefinablePred M (fun ρ =>
      ∀ f ∈ M, f ∈ ρ 1 ↔ ZFSet.IsFunc ZFSet.omega (ρ 0) f) :=
    DefinablePred.all (((Delta0Pred.mem hNe 0 2).iff
      ((Delta0Pred.isFunc hT hNe 0 2 1).spec hW)).toDefinable)
  refine hDef.of_iff fun ρ hρ => ?_
  constructor
  · intro h
    ext f
    rw [TransitiveModel.mem_funsIn hW (hρ 0)]
    exact ⟨fun hf => ⟨hT (hρ 1) hf, (h f (hT (hρ 1) hf)).mp hf⟩,
      fun ⟨hfM, hf⟩ => (h f hfM).mpr hf⟩
  · intro h f hf
    rw [h, TransitiveModel.mem_funsIn hW (hρ 0)]
    exact and_iff_right hf

/-- If κ is infinite and κ^ω = κ, then (κ⁺)^ω = κ⁺ by boundedness in κ⁺. -/
private theorem hasInjectionIn_funsIn_omega_cardSucc {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hκ : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ)
    (hPow : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) κ) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (cardSuccIn M κ))
      (cardSuccIn M κ) := by
  let θ := cardSuccIn M κ
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hθM : θ ∈ M := cardSuccIn_mem hκM
  obtain ⟨hReg, hWθ⟩ := isRegularCardinalIn_cardSuccIn hκM hκ hωκ
  have hWsub : ZFSet.omega ⊆ θ := hReg.1.1.isTransitive _ hWθ
  have hκθ : κ ⊆ θ := hReg.1.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκ.1)
  obtain ⟨F, hFM, hFn, hDom, hApp⟩ := mkFuncIn_mem hθM
    (fun β hβ => TransitiveModel.funsIn_mem hW (hT hθM hβ)) definable2_funsIn_omega
  have hSub : TransitiveModel.funsIn M ZFSet.omega θ ⊆ ZFSet.sUnion (ran F) := by
    intro f hf
    obtain ⟨hfM, hfFn⟩ := (TransitiveModel.mem_funsIn hW hθM).mp hf
    obtain ⟨β, hβ, hb⟩ := hReg.2.2 ZFSet.omega hWθ f hfM hfFn
    have hβM := hT hθM hβ
    refine ZFSet.mem_sUnion.mpr ⟨apply F β, mem_ran.mpr
      ⟨β, pair_apply_mem hFn (by rw [hDom]; exact hβ)⟩, ?_⟩
    rw [hApp β hβ, TransitiveModel.mem_funsIn hW hβM]
    refine ⟨hfM, fun z hz => ?_, hfFn.2⟩
    obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfFn.1 hz)
    have hy : y = apply f n := (apply_eq_of_mem (isFunction_of_isFunc hfFn) hz).symm
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy.symm ▸ hb n hn⟩
  refine hasInjectionIn_trans (TransitiveModel.funsIn_mem hW hθM)
    (TransitiveModel.sUnion_mem (ran_mem hFM)) hθM
    (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem hW hθM) hSub)
    (hasInjectionIn_sUnion_of_indexed_card hθM hReg.1 hWsub hθM (hasInjectionIn_refl hθM)
      hFM hFn hDom fun β hβ => ?_)
  rw [hApp β hβ]
  have hβM := hT hθM hβ
  exact hasInjectionIn_trans (TransitiveModel.funsIn_mem hW hβM)
    (TransitiveModel.funsIn_mem hW hκM) hθM
    (hasInjectionIn_funsIn_of_codomain hW hβM hκM (hasInjectionIn_of_mem_cardSuccIn hκM hβ))
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem hW hκM) hκM hθM hPow
      (hasInjectionIn_of_subset hκM hκθ))

/-- Under CH, every positive finite-index aleph is closed under countable powers. -/
theorem hasInjectionIn_funsIn_omega_alephNat_of_ch (hCH : CHIn M) (n : ℕ) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (alephNatIn M (n + 1)))
      (alephNatIn M (n + 1)) := by
  induction n with
  | zero => exact hasInjectionIn_funsIn_omega_aleph1_of_ch hCH
  | succ n ih =>
    exact hasInjectionIn_funsIn_omega_cardSucc (alephNatIn_mem (n + 1))
      (isCardinalIn_alephNatIn (n + 1)) (omega_subset_alephNatIn (n + 1)) ih

private theorem definable2_rangeMap : Definable2 M (fun f S => S = ran f) := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 1, z ∈ ran (ρ 0)) ∧ (∀ z ∈ ran (ρ 0), z ∈ ρ 1)) :=
    (PureDelta0.ball 1 (PureDelta0.mem_ran 0 1)).and
      (PureDelta0.ball_ran 0 (PureDelta0.mem 0 2))
  refine (hRaw.toDefinablePred (M := M)).of_iff fun _ _ => ?_
  exact ⟨fun ⟨h, h'⟩ => ZFSet.ext fun z => ⟨h z, h' z⟩,
    fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩

/-- A ccc poset of size at most κ has at most κ antichains when κ^ω = κ. -/
theorem hasInjectionIn_antichains_of_countable_power {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hκ : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ)
    (hPow : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) κ)
    (P : ForcingPoset M) (hccc : HasCCC M P) (hP : HasInjectionIn M P.P κ) :
    HasInjectionIn M (antichainsIn M P) κ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hF := TransitiveModel.funsIn_mem hW P.P_mem
  have hFκ := hasInjectionIn_trans hF (TransitiveModel.funsIn_mem hW hκM) hκM
    (hasInjectionIn_funsIn_of_codomain hW P.P_mem hκM hP) hPow
  obtain ⟨R, hRM, hFn, hDom, hApp⟩ := mkFuncIn_mem hF
    (fun f hf => ran_mem (TransitiveModel.trans hF hf)) definable2_rangeMap
  have hSurj : HasSurjectionIn M (TransitiveModel.funsIn M ZFSet.omega P.P) (ran R) := by
    rw [← hDom]
    refine ⟨R, hRM, hFn.isFunc_dom_ran, fun S hS => ?_⟩
    obtain ⟨f, hf⟩ := mem_ran.mp hS
    exact ⟨f, mem_dom.mpr ⟨S, hf⟩, hf⟩
  have hRκ := hasInjectionIn_trans (ran_mem hRM) hF hκM
    (hasInjectionIn_of_hasSurjectionIn (ran_mem hRM) hF hSurj) hFκ
  have hSing := TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
  have hSingκ : HasInjectionIn M ({(∅ : ZFSet.{u})} : ZFSet.{u}) κ :=
    hasInjectionIn_of_subset hSing fun x hx => (ZFSet.mem_singleton.mp hx) ▸ hωκ ZFSet.omega_zero
  have hSub : antichainsIn M P ⊆ {∅} ∪ ran R := by
    intro A hA
    obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn P).mp hA
    rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, ha⟩
    · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_singleton.mpr rfl))
    obtain ⟨f, hf, hr⟩ :=
      exists_funsIn_ran_eq_of_isCountableIn hAM P.P_mem hAnti.1 (hccc A hAM hAnti) ha
    refine ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr ⟨f, ?_⟩))
    rw [← hr, ← hApp f hf]
    exact pair_apply_mem hFn (by rw [hDom]; exact hf)
  exact hasInjectionIn_trans (antichainsIn_mem P) (TransitiveModel.union_mem hSing (ran_mem hRM))
    hκM (hasInjectionIn_of_subset (antichainsIn_mem P) hSub)
    (hasInjectionIn_union_of_card hκM hκ hωκ hSing (ran_mem hRM) hSingκ hRκ)

/-- Over CH, adding ℵ_(n+1) Cohen reals makes the continuum exactly ℵ_(n+1). -/
theorem cohenPoset_alephNat_continuumEqAlephNat_of_ch (M : CTM.{u}) (hCH : CHIn M.carrier)
    (n : ℕ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (alephNatIn M.carrier (n + 1))
      (alephNatIn_mem (n + 1))) G) :
    let N := (M.extend (cohenPoset M.carrier (alephNatIn M.carrier (n + 1))
      (alephNatIn_mem (n + 1))) hG).carrier
    HasInjectionIn N (alephNatIn N (n + 1)) (TransitiveModel.powersetIn N ZFSet.omega) ∧
    HasInjectionIn N (TransitiveModel.powersetIn N ZFSet.omega) (alephNatIn N (n + 1)) := by
  have hκM := alephNatIn_mem (M := M.carrier) (n + 1)
  have hκ := isCardinalIn_alephNatIn (M := M.carrier) (n + 1)
  have hωκ := omega_subset_alephNatIn (M := M.carrier) (n + 1)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  let P := cohenPoset M.carrier (alephNatIn M.carrier (n + 1)) hκM
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hκM
  have hPow := hasInjectionIn_funsIn_omega_alephNat_of_ch hCH n
  have hAnt := hasInjectionIn_antichains_of_countable_power hκM hκ hωκ hPow P hccc
    (hasInjectionIn_cohenPoset_card hκM hκ hωκ)
  have hNames := TransitiveModel.funsIn_mem hW (antichainsIn_mem P)
  obtain ⟨f, hfM, hfInj⟩ := hasInjectionIn_trans hNames (TransitiveModel.funsIn_mem hW hκM) hκM
    (hasInjectionIn_funsIn_of_codomain hW (antichainsIn_mem P) hκM hAnt) hPow
  have hUpper := ccc_powersetIn_injects_funsIn_antichains M P hG hW
  have hLower := cohenPoset_hasInjectionIn_powersetIn_omega M hκM hG
  have hEq := ccc_alephNatIn_eq M P hccc hG (n + 1)
  dsimp only
  rw [hEq]
  exact ⟨hLower, hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    (subset_genericExtension P hG.one_mem hNames) (subset_genericExtension P hG.one_mem hκM)
    hUpper ⟨f, subset_genericExtension P hG.one_mem hfM, hfInj⟩⟩

/-- The ℵ₇ case used for the large power of the continuum. -/
theorem cohenPoset_aleph7_continuumEqAleph7_of_ch (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (alephNatIn M.carrier 7) (alephNatIn_mem 7)) G) :
    let N := (M.extend (cohenPoset M.carrier (alephNatIn M.carrier 7)
      (alephNatIn_mem 7)) hG).carrier
    HasInjectionIn N (alephNatIn N 7) (TransitiveModel.powersetIn N ZFSet.omega) ∧
    HasInjectionIn N (TransitiveModel.powersetIn N ZFSet.omega) (alephNatIn N 7) :=
  cohenPoset_alephNat_continuumEqAlephNat_of_ch M hCH 6 hG

assert_standard_axioms cohenPoset_aleph7_continuumEqAleph7_of_ch

end TopologyByExample.Forcing

end
end _Consolidated_003

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Sentence
section _Consolidated_004

/-!
# A closure-free square principle on `ω₂` inside a transitive model: predicate and sentence

`SquareOmegaOneIn M` says that, inside the transitive model `M`, there is a sequence
`C : ω₂ → 𝒫(ω₂)` such that for every `β ∈ ω₂`

* `C β ⊆ β`;
* `C β` is cofinal in `β`, in the sense that every `ξ ∈ β` lies below some element of `C β`;
* every proper initial segment `C β ∩ c` with `c ∈ C β` is countable;
* `C μ = C β ∩ μ` for every accumulation point `μ ∈ β` of `C β`.

This is a closure-free variant of Jensen's `□_{ω₁}`: the sets `C β` are not required to be closed,
nor to be defined only at limit ordinals. The file defines the single-ordinal clause
`SqClause M C β`, the principle `SquareOmegaOneIn M`, a closed first-order sentence
`squareOmegaOneSentence`, and proves that the sentence holds in a transitive model exactly when
the principle holds in it. The clause formula `sqClauseF` is also used to prove that the
conditions of the forcing in `Forcing/Examples/SquareOmegaOne/Poset.lean` are definable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section Predicate

/-- `μ` is an accumulation point of `x`: every `ν ∈ μ` lies below an element of `x` below `μ`.
The empty set is vacuously an accumulation point of every `x`. -/
def IsAccIn (x μ : ZFSet.{u}) : Prop :=
  ∀ ν ∈ μ, ∃ c ∈ x, ν ∈ c ∧ c ∈ μ

/-- The clause of the closure-free square principle at the ordinal `β`, for the function `C`:
`C β ⊆ β`, `C β` is cofinal in `β`, the proper initial segments of `C β` are countable in `M`,
and `C μ = C β ∩ μ` at every accumulation point `μ ∈ β` of `C β`. -/
def SqClause (M : Set ZFSet.{u}) (C β : ZFSet.{u}) : Prop :=
  apply C β ⊆ β ∧
  (∀ ξ ∈ β, ∃ c ∈ apply C β, ξ ⊆ c) ∧
  (∀ c ∈ apply C β, IsCountableIn M (apply C β ∩ c)) ∧
  (∀ μ ∈ β, IsAccIn (apply C β) μ → apply C μ = apply C β ∩ μ)

/-- The clause at `β` depends only on the values of `C` at `β` and below. -/
theorem sqClause_congr {M : Set ZFSet.{u}} {C D β : ZFSet.{u}}
    (h : ∀ μ ∈ zfSucc β, apply C μ = apply D μ) : SqClause M C β ↔ SqClause M D β := by
  have hβ : apply C β = apply D β := h β (mem_zfSucc_self β)
  have hμ : ∀ μ ∈ β, apply C μ = apply D μ := fun μ hμ => h μ (mem_zfSucc.mpr (Or.inr hμ))
  unfold SqClause
  rw [hβ]
  refine and_congr Iff.rfl (and_congr Iff.rfl (and_congr Iff.rfl ?_))
  refine forall_congr' fun μ => imp_congr_right fun hμβ => imp_congr_right fun _ => ?_
  rw [hμ μ hμβ]

/-- The closure-free square principle on `ω₂^M`, inside `M`. -/
def SquareOmegaOneIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ C ∈ M, ZFSet.IsFunc (aleph2In M) (TransitiveModel.powersetIn M (aleph2In M)) C ∧
    ∀ β ∈ aleph2In M, SqClause M C β

end Predicate

section Formula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The formula `sqClauseF w c b`: with `v_w = ω`, `SqClause M v_c v_b`. -/
def ZFFormula.sqClauseF (w c b : ℕ) : ZFFormula :=
  .ex <|
    .and (isApplyF (c + 1) (b + 1) 0) <|
    .and (subset 0 (b + 1)) <|
    .and (ball (b + 1) (bex 1 (subset 1 0))) <|
    .and (ball 0 (.ex (.and
      (all ((ZFFormula.mem 0 1).iff ((ZFFormula.mem 0 3).and (ZFFormula.mem 0 2))))
      (hasInjectionF 0 (w + 3))))) <|
    ball (b + 1)
      ((ball 0 (bex 2 ((ZFFormula.mem 1 0).and (ZFFormula.mem 0 2)))).imp
        (.ex (.and (isApplyF (c + 3) 1 0)
          (all ((ZFFormula.mem 0 1).iff ((ZFFormula.mem 0 3).and (ZFFormula.mem 0 2)))))))

/-- Inside a transitive class, `y = a ∩ b` can be tested by quantifying over the class. -/
theorem eq_inter_iff_forall {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {y a b : ZFSet.{u}} (hy : y ∈ M) (ha : a ∈ M) :
    (∀ z ∈ M, z ∈ y ↔ z ∈ a ∧ z ∈ b) ↔ y = a ∩ b := by
  constructor
  · intro h
    ext z
    rw [ZFSet.mem_inter]
    by_cases hz : z ∈ M
    · exact h z hz
    · exact ⟨fun hzy => (hz (hM hy hzy)).elim, fun hzab => (hz (hM ha hzab.1)).elim⟩
  · rintro rfl z _
    rw [ZFSet.mem_inter]

theorem realize_sqClauseF {w c b : ℕ} {ρ : ℕ → ZFSet.{u}} (hw : ρ w = ZFSet.omega)
    (hc : ρ c ∈ M) (hb : ρ b ∈ M) :
    Realize M (sqClauseF w c b) ρ ↔ SqClause M (ρ c) (ρ b) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hwM : ρ w ∈ M := hw ▸ hW
  have hxM : apply (ρ c) (ρ b) ∈ M := apply_mem hc hb
  rw [sqClauseF, realize_ex]
  constructor
  · rintro ⟨x, hxM', hApp, hSub, hCof, hCnt, hAcc⟩
    have hx : x = apply (ρ c) (ρ b) := by
      have := (realize_isApplyF (f := c + 1) (x := b + 1) (w := 0) (ρ := envCons x ρ)
        (by simpa using hc) (by simpa using hxM')).mp hApp
      simpa using this
    subst hx
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact (realize_subset hT (i := 0) (j := b + 1) (ρ := envCons (apply (ρ c) (ρ b)) ρ)
        hxM').mp hSub
    · intro ξ hξ
      have h1 := (realize_ball_of_transitive hT (k := b + 1)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hb)).mp hCof ξ hξ
      rw [realize_bex_of_transitive hT (k := 1) (by simpa using hxM')] at h1
      obtain ⟨c', hc', h2⟩ := h1
      refine ⟨c', by simpa using hc', ?_⟩
      have := (realize_subset hT (i := 1) (j := 0)
        (ρ := envCons c' (envCons ξ (envCons (apply (ρ c) (ρ b)) ρ)))
        (by simpa using hT hb hξ)).mp h2
      simpa using this
    · intro c' hc'
      have h1 := (realize_ball_of_transitive hT (k := 0)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hxM')).mp hCnt c' hc'
      rw [realize_ex] at h1
      obtain ⟨y, hyM, h2, h3⟩ := h1
      have hc'M : c' ∈ M := hT hxM hc'
      have hy : y = apply (ρ c) (ρ b) ∩ c' := by
        rw [realize_all] at h2
        refine (eq_inter_iff_forall hT hyM hxM).mp fun z hz => ?_
        have := h2 z hz
        rw [realize_iff] at this
        simpa using this
      subst hy
      have := (realize_hasInjectionF hT (a := 0) (b := w + 3)
        (ρ := envCons (apply (ρ c) (ρ b) ∩ c')
          (envCons c' (envCons (apply (ρ c) (ρ b)) ρ))) hyM (by simpa using hwM)).mp h3
      unfold IsCountableIn
      simpa [hw] using this
    · intro μ hμ hμacc
      have h1 := (realize_ball_of_transitive hT (k := b + 1)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hb)).mp hAcc μ hμ
      rw [realize_imp] at h1
      have hμM : μ ∈ M := hT hb hμ
      have hacc : Realize M (ball 0 (bex 2 ((ZFFormula.mem 1 0).and (ZFFormula.mem 0 2))))
          (envCons μ (envCons (apply (ρ c) (ρ b)) ρ)) := by
        rw [realize_ball_of_transitive hT (k := 0) (by simpa using hμM)]
        intro ν hν
        rw [realize_bex_of_transitive hT (k := 2) (by simpa using hxM')]
        obtain ⟨c', hc', hνc', hc'μ⟩ := hμacc ν hν
        exact ⟨c', by simpa using hc', by simpa using ⟨hνc', hc'μ⟩⟩
      obtain ⟨y, hyM, h2, h3⟩ := (realize_ex _ _ _).mp (h1 hacc)
      have hy : y = apply (ρ c) μ := by
        have := (realize_isApplyF (f := c + 3) (x := 1) (w := 0)
          (ρ := envCons y (envCons μ (envCons (apply (ρ c) (ρ b)) ρ)))
          (by simpa using hc) (by simpa using hyM)).mp h2
        simpa using this
      subst hy
      rw [realize_all] at h3
      refine (eq_inter_iff_forall hT hyM hxM).mp fun z hz => ?_
      have := h3 z hz
      rw [realize_iff] at this
      simpa using this
  · rintro ⟨hSub, hCof, hCnt, hAcc⟩
    refine ⟨apply (ρ c) (ρ b), hxM, ?_, ?_, ?_, ?_, ?_⟩
    · have := (realize_isApplyF (f := c + 1) (x := b + 1) (w := 0)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hc) (by simpa using hxM)).mpr
        (by simp)
      exact this
    · exact (realize_subset hT (i := 0) (j := b + 1)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) hxM).mpr hSub
    · rw [realize_ball_of_transitive hT (k := b + 1)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hb)]
      intro ξ hξ
      rw [realize_bex_of_transitive hT (k := 1) (by simpa using hxM)]
      obtain ⟨c', hc', h⟩ := hCof ξ hξ
      refine ⟨c', by simpa using hc', ?_⟩
      exact (realize_subset hT (i := 1) (j := 0)
        (ρ := envCons c' (envCons ξ (envCons (apply (ρ c) (ρ b)) ρ)))
        (by simpa using hT hb hξ)).mpr (by simpa using h)
    · rw [realize_ball_of_transitive hT (k := 0)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hxM)]
      intro c' hc'
      have hc'M : c' ∈ M := hT hxM hc'
      have hyM : apply (ρ c) (ρ b) ∩ c' ∈ M := TransitiveModel.inter_mem hxM hc'M
      rw [realize_ex]
      refine ⟨_, hyM, ?_, ?_⟩
      · rw [realize_all]
        intro z hz
        rw [realize_iff]
        simp
      · refine (realize_hasInjectionF hT (a := 0) (b := w + 3)
          (ρ := envCons (apply (ρ c) (ρ b) ∩ c')
            (envCons c' (envCons (apply (ρ c) (ρ b)) ρ))) hyM (by simpa using hwM)).mpr ?_
        have := hCnt c' hc'
        unfold IsCountableIn at this
        simpa [hw] using this
    · rw [realize_ball_of_transitive hT (k := b + 1)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hb)]
      intro μ hμ
      have hμM : μ ∈ M := hT hb hμ
      rw [realize_imp]
      intro hμacc
      have hacc : IsAccIn (apply (ρ c) (ρ b)) μ := by
        rw [realize_ball_of_transitive hT (k := 0) (by simpa using hμM)] at hμacc
        intro ν hν
        have := hμacc ν hν
        rw [realize_bex_of_transitive hT (k := 2) (by simpa using hxM)] at this
        obtain ⟨c', hc', h⟩ := this
        exact ⟨c', by simpa using hc', by simpa using h⟩
      have hyM : apply (ρ c) μ ∈ M := apply_mem hc hμM
      rw [realize_ex]
      refine ⟨apply (ρ c) μ, hyM, ?_, ?_⟩
      · exact (realize_isApplyF (f := c + 3) (x := 1) (w := 0)
          (ρ := envCons (apply (ρ c) μ) (envCons μ (envCons (apply (ρ c) (ρ b)) ρ)))
          (by simpa using hc) (by simpa using hyM)).mpr (by simp)
      · rw [realize_all]
        intro z hz
        rw [realize_iff]
        have := (eq_inter_iff_forall hT hyM hxM).mpr (hAcc μ hμ hacc) z hz
        simpa using this

/-- Closed sentence for `SquareOmegaOneIn`: there are `ω`, `ω₁`, `ω₂`, `𝒫(ω₂)` and a function
`C : ω₂ → 𝒫(ω₂)` satisfying the clause at every `β ∈ ω₂`. -/
def squareOmegaOneSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isCardSuccF 1 0)
        (.ex (.and (isPowersetF 1 0)
          (.ex (.and (isFunc 2 1 0) (ball 2 (sqClauseF 5 1 0)))))))))))

theorem isSentence_squareOmegaOneSentence : squareOmegaOneSentence.IsSentence := rfl

theorem satisfies_squareOmegaOneSentence_iff :
    Satisfies M squareOmegaOneSentence ↔ SquareOmegaOneIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hP2 := TransitiveModel.powersetIn_mem (aleph2In_mem (M := M))
  unfold Satisfies squareOmegaOneSentence SquareOmegaOneIn
  constructor
  · rintro ⟨w, hwM, hΩ, w1, hw1M, hW1, w2, hw2M, hW2, P, hPM, hP, C, hCM, hF, hAll⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isCardSuccF_aleph1 rfl hw2M] at hW2
    simp only [envCons_zero] at hW2; subst hW2
    rw [realize_isPowersetF (by simpa using hw2M) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_isFunc hT (by simpa using hw2M) (by simpa using hP2) hCM] at hF
    refine ⟨C, hCM, hF, fun β hβ => ?_⟩
    rw [realize_ball_of_transitive hT (by simpa using hw2M)] at hAll
    have h := hAll β hβ
    exact (realize_sqClauseF (w := 5) (c := 1) (b := 0) rfl (by simpa using hCM)
      (by simpa using hT aleph2In_mem hβ)).mp h
  · rintro ⟨C, hCM, hF, hAll⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, aleph1In M, aleph1In_mem,
      (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl, aleph2In M, aleph2In_mem,
      (realize_isCardSuccF_aleph1 rfl aleph2In_mem).mpr rfl,
      TransitiveModel.powersetIn M (aleph2In M), hP2,
      (realize_isPowersetF (by simpa using aleph2In_mem) hP2).mpr rfl, C, hCM,
      (realize_isFunc hT (by simpa using aleph2In_mem) (by simpa using hP2) hCM).mpr hF, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa using aleph2In_mem)]
    intro β hβ
    exact (realize_sqClauseF (w := 5) (c := 1) (b := 0) rfl (by simpa using hCM)
      (by simpa using hT aleph2In_mem hβ)).mpr (hAll β hβ)

end Formula

end TopologyByExample.Forcing

end
end _Consolidated_004
