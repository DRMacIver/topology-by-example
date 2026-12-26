/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.IterFormula
public import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Examples.DominatingNumberBase
import TopologyByExample.Forcing.Internal.InfiniteSets
import TopologyByExample.Forcing.Iteration.PowerExtension

/-!
# First-order characterization of a good prediction book

Defines `GoodBookIn V f B_e κ` asserting that `f` is a valid prediction book for the
plain pattern system `(κ, B_e)` AND that some regular cardinal `θ ∈ V` forces the
horizontal profile sentence `horSentence` in `H(θ)` for `I.poset`.

Proves:
1. `exists_goodBook_formula`: `GoodBookIn V f B_e κ` is expressed by a single
   universe-independent `ZFFormula`.
2. `exists_goodBookIn_of_horProfile`: any valid ccc iteration whose extensions all
   satisfy `HorProfile` yields a witness `θ` for `GoodBookIn`.
3. `horProfile_of_goodBookIn`: conversely, any `I.poset`-generic extension of a model
   satisfying `GoodBookIn` satisfies `HorProfile`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel PureDelta0 CapturePatterns CaptureIteration CaptureIteration.Plan
open Elementary

/-! ### Relativizing any `ZFFormula` to a set parameter `H` -/

/-- Relativize all quantifiers of `φ` to the set `ρ h`. -/
def relativize (h : ℕ) : ZFFormula → ZFFormula
  | .eq i j => .eq i j
  | .mem i j => .mem i j
  | .and φ ψ => .and (relativize h φ) (relativize h ψ)
  | .not φ => .not (relativize h φ)
  | .ex φ => .ex (.and (.mem 0 (h + 1)) (relativize (h + 1) φ))

/-- Semantics of `relativize`. -/
theorem realize_relativize {V : Set ZFSet.{u}} (φ : ZFFormula) (h : ℕ) (ρ : ℕ → ZFSet.{u})
    (htr : ∀ z ∈ ρ h, z ∈ V) :
    Realize V (relativize h φ) ρ ↔ Realize { z | z ∈ ρ h } φ ρ := by
  induction φ generalizing h ρ with
  | eq i j => rfl
  | mem i j => rfl
  | and φ ψ ih₁ ih₂ =>
    simp only [relativize, Realize, ih₁ h ρ htr, ih₂ h ρ htr]
  | not φ ih =>
    simp only [relativize, Realize, ih h ρ htr]
  | ex φ ih =>
    simp only [relativize, Realize]
    constructor
    · rintro ⟨z, -, hzH, hφ⟩
      exact ⟨z, hzH, (ih (h + 1) (envCons z ρ) htr).mp hφ⟩
    · rintro ⟨z, hzH, hφ⟩
      exact ⟨z, htr z hzH, hzH, (ih (h + 1) (envCons z ρ) htr).mpr hφ⟩

/-- The canonical closed `ZFFormula` expressing `HorProfile`. -/
def horSentence : ZFFormula :=
  (exists_horProfile_sentence.{u}).choose

/-- `horSentence` characterizes `HorProfile` in any sufficiently large `H(θ)`. -/
theorem horSentence_HTheta_iff {V : Set ZFSet.{u}} [TransitiveModel V] {θ : ZFSet.{u}}
    (hθ : θ ∈ V) (hreg : IsRegularCardinalIn V θ) (h3θ : alephNatIn V 3 ∈ θ)
    (hP1 : powersetIn V (aleph1In V) ∈ heredCardLtIn V θ)
    (hP0 : powersetIn V ZFSet.omega ∈ heredCardLtIn V θ)
    (hPS : powersetIn V rndBinSeqs.{u} ∈ heredCardLtIn V θ)
    (hW : omegaFunsIn V ∈ heredCardLtIn V θ)
    (hC : cantorRealsIn V ∈ heredCardLtIn V θ)
    (hS : rndBinSeqs.{u} ∈ heredCardLtIn V θ) :
    Realize { z | z ∈ heredCardLtIn V θ } horSentence.{u} (fun _ ↦ ∅) ↔ HorProfile V :=
  (exists_horProfile_sentence.{u}).choose_spec.2.2 V hθ hreg h3θ hP1 hP0 hPS hW hC hS

/-! ### `GoodBookIn` predicate and its first-order formula -/

/-- A book `f` in `V` is good for `(κ, B_e)` if it gives a valid prediction iteration
`I : C.Iter f κ` and some regular cardinal `θ ∈ V` witnesses `ForcesInHTheta I.poset θ
horSentence.not.not ∅ _` with `Fits I.poset θ`, `ω₃ ∈ θ`, and
`powersetIn V (ω₁ × I.poset.P) ∈ H(θ)^V`. -/
def GoodBookIn (V : Set ZFSet.{u}) [TransitiveModel V] (f B_e κ : ZFSet.{u}) : Prop :=
  f ∈ V ∧ B_e ∈ V ∧ κ ∈ V ∧
  ∃ (S : System V κ B_e false) (ho : κ.IsOrdinal),
    let C : Plan V false := ⟨κ, B_e, S, ho⟩
    ∃ I : C.Iter f κ,
      ∃ θ ∈ V, IsRegularCardinalIn V θ ∧ alephNatIn V 3 ∈ θ ∧
        Fits I.poset θ ∧
        powersetIn V (ZFSet.prod (aleph1In V) I.poset.P) ∈ heredCardLtIn V θ ∧
        ForcesInHTheta I.poset θ horSentence.{u}.not.not ∅ (fun _ ↦ ∅)

/-- `PureFormula` checking `Realize { z | z ∈ ρ H } χ (envCons (ρ P) (envCons (ρ L) _))`. -/
private theorem pf_horForces (P L H e : ℕ) :
    PureFormula (fun _ : Set ZFSet.{u} ↦ fun ρ ↦
      Realize { z | z ∈ ρ H } (Elementary.formula horSentence.{u}.not.not).choose
        (envCons (ρ P) (envCons (ρ L) (envCons (ρ e) (fun _ ↦ ρ e))))) := by
  let χ := (Elementary.formula horSentence.{u}.not.not).choose
  let shift : ℕ → ℕ := fun | 0 => P | 1 => L | _ => e
  refine ⟨relativize H (χ.reindex shift), fun V htr ρ hρ ↦ ?_⟩
  rw [realize_relativize _ H ρ (fun z hz ↦ htr (hρ H) hz), realize_reindex]
  have he : ρ ∘ shift = envCons (ρ P) (envCons (ρ L) (envCons (ρ e) (fun _ ↦ ρ e))) := by
    funext i; rcases i with _ | _ | _ | i <;> rfl
  rw [he]

/-- If `P` is ccc and fits in `H(θ)`, and `ω₃ ∈ θ` and the power set of `ω₁ × P` is in `H(θ)`,
then the sentence has its meaning in `H(θ)` of every extension by `P`. -/
private theorem horSentence_extension_iff (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hcc : HasCCC M.carrier P) {θ : ZFSet.{u}} (h : Fits P θ) (h3 : alephNatIn M.carrier 3 ∈ θ)
    (hp : powersetIn M.carrier (ZFSet.prod (aleph1In M.carrier) P.P) ∈ heredCardLtIn M.carrier θ)
    {H : Set ZFSet.{u}} (hH : IsGeneric P H) :
    Realize { z | z ∈ heredCardLtIn (M.extend P hH).carrier θ } horSentence.{u} (fun _ ↦ ∅) ↔
      HorProfile (M.extend P hH).carrier := by
  have hs : M.carrier ⊆ (M.extend P hH).carrier := subset_genericExtension P hH.one_mem
  have hr := isRegularCardinalIn_of_mem_heredCardLtIn M P h.mem h.regular h.omega h.points hH
  have hω := omega_mem_heredCardLtIn h.mem h.regular.1 h.omega
  have pow {A : ZFSet.{u}} (hA : A ∈ heredCardLtIn M.carrier θ)
      (hi : HasInjectionIn M.carrier A (aleph1In M.carrier)) :
      powersetIn (M.extend P hH).carrier A ∈ heredCardLtIn (M.extend P hH).carrier θ :=
    powersetIn_mem_heredCardLtIn_extension M P h.mem h.regular h.omega hA h.power
      (powersetIn_mem_heredCardLtIn_of_injection h.mem h.regular h.omega (h.prod hA h.points)
        (prod_mem aleph1In_mem P.P_mem)
        (hasInjectionIn_prod_right (h.mem_V hA) aleph1In_mem P.P_mem hi) hp) hH
  have count {A : ZFSet.{u}} (hA : A ∈ heredCardLtIn M.carrier θ)
      (hc : IsCountableIn M.carrier A) :=
    pow hA (hasInjectionIn_trans (h.mem_V hA) omega_mem aleph1In_mem hc
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  have hsq := count (h.prod hω hω) hasInjectionIn_omega_prod_omega
  have sub {A : ZFSet.{u}} (hA : A ∈ (M.extend P hH).carrier)
      (h' : A ⊆ powersetIn (M.extend P hH).carrier (ZFSet.prod ZFSet.omega ZFSet.omega)) :=
    subset_mem_heredCardLtIn_of_mem (hs h.mem) hr.1 hA hsq h'
  have hS := count (finSeqs_mem_heredCardLtIn h.mem h.regular h.omega
    (h.down hω (zfNat_mem_omega 2))) isCountableIn_rndBinSeqs
  refine horSentence_HTheta_iff (hs h.mem) hr (ccc_alephNatIn_eq M P hcc hH 3 ▸ h3)
    (ccc_aleph1In_eq M P hcc hH ▸ pow (aleph1In_mem_heredCardLtIn h.mem h.regular.1 h.large)
      (hasInjectionIn_refl aleph1In_mem))
    (count hω isCountableIn_omega) hS (sub omegaFunsIn_mem fun f hf ↦ ?_)
    (sub cantorRealsIn_mem fun f hf ↦ ?_) (heredCardLtIn_isTransitive (hs h.mem) hr.1 _ hS
      ((mem_powersetIn rndBinSeqs_mem).mpr ⟨rndBinSeqs_mem, fun _ h ↦ h⟩))
  · obtain ⟨hf, hf', -⟩ := mem_omegaFunsIn.mp hf
    exact (mem_powersetIn (prod_mem omega_mem omega_mem)).mpr ⟨hf, hf'⟩
  · obtain ⟨hf, hf', -⟩ := mem_cantorRealsIn.mp hf
    refine (mem_powersetIn (prod_mem omega_mem omega_mem)).mpr ⟨hf, fun z hz ↦ ?_⟩
    obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf' hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩

/-- `GoodBookIn` implies `HorProfile` in every `I.poset`-generic extension when `I.poset` is ccc. -/
theorem horProfile_of_goodBookIn {M : CTM.{u}} {f B_e κ : ZFSet.{u}}
    (hgb : GoodBookIn M.carrier f B_e κ)
    {S : System M.carrier κ B_e false} {ho : κ.IsOrdinal}
    (I : (⟨κ, B_e, S, ho⟩ : Plan M.carrier false).Iter f κ)
    (hI_ccc : HasCCC M.carrier I.poset)
    {H : Set ZFSet.{u}} (hH : IsGeneric I.poset H) :
    HorProfile (M.extend I.poset hH).carrier := by
  obtain ⟨-, -, -, S', ho', I', θ, hθM, hθReg, h3θ, hfits, hP1P, hforce⟩ := hgb
  have hPeq : I'.poset = I.poset := by congr 1
  rw [hPeq] at hfits hP1P hforce
  have hreal := (truth_lemma_heredCardLtIn M I.poset hθM hθReg hfits.omega hfits.power hH
    horSentence.{u}.not.not (ρ := fun _ ↦ ∅)
    (fun _ ↦ empty_mem_heredCardLtIn hθM hθReg.1 hfits.omega)
    (fun _ ↦ isName_empty I.poset.P)).mpr ⟨∅, hH.one_mem, hforce⟩
  rw [show val H ∘ (fun _ : ℕ ↦ (∅ : ZFSet.{u})) = fun _ ↦ ∅ from funext fun _ ↦ val_empty H]
    at hreal
  exact (horSentence_extension_iff M I.poset hI_ccc hfits h3θ hP1P hH).mp (not_not.mp hreal)

/-- Conversely, any valid ccc iteration whose extensions all satisfy `HorProfile` yields a
regular cardinal `θ` witnessing `GoodBookIn`. -/
theorem exists_goodBookIn_of_horProfile {M : CTM.{u}} {f B_e κ : ZFSet.{u}}
    {S : System M.carrier κ B_e false} {ho : κ.IsOrdinal}
    (I : (⟨κ, B_e, S, ho⟩ : Plan M.carrier false).Iter f κ)
    (hI_ccc : HasCCC M.carrier I.poset)
    (hprof : ∀ H, ∀ hH : IsGeneric I.poset H, HorProfile (M.extend I.poset hH).carrier) :
    GoodBookIn M.carrier f B_e κ := by
  let : TransitiveModel M.carrier := M.model
  let Z : ZFSet.{u} :=
    {alephNatIn M.carrier 3, I.poset.P, I.poset.le,
      powersetIn M.carrier I.poset.P,
      powersetIn M.carrier (ZFSet.prod (aleph1In M.carrier) I.poset.P)}
  have hZM : Z ∈ M.carrier :=
    insert_mem (alephNatIn_mem 3)
      (insert_mem I.poset.P_mem
        (insert_mem I.poset.le_mem
          (insert_mem (powersetIn_mem I.poset.P_mem)
            (singleton_mem (powersetIn_mem (prod_mem aleph1In_mem I.poset.P_mem))))))
  obtain ⟨θ, hθM, hθReg, ha1θ, hZθ⟩ := exists_regular_uncountable_cardinal_with hZM
  have hmemZ {x : ZFSet.{u}} (hx : x ∈ Z) : x ∈ heredCardLtIn M.carrier θ :=
    heredCardLtIn_isTransitive hθM hθReg.1 _ hZθ hx
  have h3θ : alephNatIn M.carrier 3 ∈ θ :=
    mem_of_isOrdinal_of_mem_heredCardLtIn hθM hθReg.1 (isOrdinal_alephNatIn 3)
      (hmemZ (ZFSet.mem_insert _ _))
  have hfits : Fits I.poset θ :=
    ⟨⟨hθM, hθReg, ha1θ⟩, hmemZ (by simp [Z]), hmemZ (by simp [Z]), hmemZ (by simp [Z])⟩
  have hP1P : powersetIn M.carrier (ZFSet.prod (aleph1In M.carrier) I.poset.P) ∈
      heredCardLtIn M.carrier θ := hmemZ (by simp [Z])
  have hforce : ForcesInHTheta I.poset θ horSentence.{u}.not.not ∅ (fun _ ↦ ∅) := by
    refine ⟨I.poset.one_mem_P, fun q hq _ hnq ↦ ?_⟩
    obtain ⟨H, hH, hqH⟩ := exists_generic M I.poset hq
    have hreal := (horSentence_extension_iff M I.poset hI_ccc hfits h3θ hP1P hH).mpr (hprof H hH)
    have hcomp : val H ∘ (fun _ : ℕ ↦ (∅ : ZFSet.{u})) = (fun _ : ℕ ↦ ∅) := by
      funext _; exact val_empty H
    obtain ⟨p, hpH, hpF⟩ := (truth_lemma_heredCardLtIn M I.poset hθM hθReg hfits.omega
      hfits.power hH horSentence.{u} (ρ := fun _ ↦ ∅)
      (fun _ ↦ empty_mem_heredCardLtIn hθM hθReg.1 hfits.omega)
      (fun _ ↦ isName_empty I.poset.P)).mp (hcomp.symm ▸ hreal)
    obtain ⟨r, hrH, hrq, hrp⟩ := hH.directed hqH hpH
    exact hnq.2 r (hH.subset hrH) hrq (hpF.mono hrp)
  exact ⟨I.book, S.mem, I.mem, S, ho, I, θ, hθM, hθReg, h3θ, hfits, hP1P, hforce⟩

/-- There is a single universe-independent `ZFFormula` characterizing `GoodBookIn V f B_e κ`. -/
theorem exists_goodBook_formula :
    ∃ ψ : ZFFormula,
      ∀ (V : Set ZFSet.{u}) [TransitiveModel V] {f B_e κ : ZFSet.{u}},
        f ∈ V → B_e ∈ V → κ ∈ V →
        (Realize V ψ (envCons f (envCons B_e (envCons κ (fun _ ↦ ∅)))) ↔
          GoodBookIn V f B_e κ) := by
  let hbody : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      IsIterAt T (ρ 11) (ρ 10) (ρ 7) (ρ 14) (ρ 15) (ρ 13) ∧
      IsPlanPosetAt T (ρ 11) (ρ 7) (ρ 14) (ρ 15) (ρ 13) (ρ 4) (ρ 3) ∧
      IsRegAt T (ρ 11) (ρ 6) ∧
      ρ 8 ∈ ρ 6 ∧
      (∀ z ∈ T, z ∈ ρ 5 ↔ InHThetaAt T (ρ 6) z) ∧
      ρ 4 ∈ ρ 5 ∧ ρ 3 ∈ ρ 5 ∧ ρ 2 ∈ ρ 5 ∧ ρ 0 ∈ ρ 5 ∧
      (∀ x ∈ T, x ∈ ρ 2 ↔ x ⊆ ρ 4) ∧
      ρ 1 = ZFSet.prod (ρ 10) (ρ 4) ∧
      (∀ x ∈ T, x ∈ ρ 0 ↔ x ⊆ ρ 1) ∧
      Realize { z | z ∈ ρ 5 } (Elementary.formula horSentence.{u}.not.not).choose
        (envCons (ρ 4) (envCons (ρ 3) (envCons (ρ 12) (fun _ ↦ ρ 12))))) := by
    refine (pf_isIter 11 10 7 14 15 13).and
      ((pf_isPlanPoset 11 7 14 15 13 4 3).and
      ((pf_isReg 11 6).and
      ((PureDelta0.mem 8 6).toPureFormula.and
      ((PureFormula.all ((PureDelta0.mem 0 6).toPureFormula.iff (pf_inHTheta 7 0))).and
      ((PureDelta0.mem 4 5).toPureFormula.and
      ((PureDelta0.mem 3 5).toPureFormula.and
      ((PureDelta0.mem 2 5).toPureFormula.and
      ((PureDelta0.mem 0 5).toPureFormula.and
      ((pf_isPow 4 2).and
      ((pf_isProd 1 10 4).toPureFormula.and
      ((pf_isPow 1 0).and (pf_horForces 4 3 5 12))))))))))))
  let pf := PureFormula.ex ((pf_isEmpty 0).toPureFormula.and
    (PureFormula.ex ((PureDelta0.isOmega 0).toPureFormula.and
    (PureFormula.ex ((pf_isCardSucc 1 0).and
    (PureFormula.ex ((pf_isCardSucc 1 0).and
    (PureFormula.ex ((pf_isCardSucc 1 0).and
    (PureFormula.ex ((pf_isProd 0 4 3).toPureFormula.and
    (PureFormula.ex (PureFormula.ex (PureFormula.ex (PureFormula.ex
    (PureFormula.ex (PureFormula.ex (PureFormula.ex hbody))))))))))))))))))
  obtain ⟨ψ, hψ⟩ := pf.exists_formula
  refine ⟨ψ, fun V _ f B_e κ hf hBe hκ ↦ ?_⟩
  have harg : ∀ i, envCons f (envCons B_e (envCons κ (fun _ ↦ ∅))) i ∈ V := fun i ↦ by
    rcases i with _ | _ | _ | i <;> [exact hf; exact hBe; exact hκ; exact empty_mem V]
  rw [hψ V trans _ harg]
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨e, -, rfl, w, -, rfl, a₁, -, ha₁, a₂, -, ha₂, a₃, -, ha₃,
      E, -, rfl, θ, hθV, H, hHV, P, hPV, L, hLV, P_P, hPPm, A, -, P_A, hPAm,
      hiter, hpos, hreg, h3θ, hHiff, hPH, hLH, hPPH, hPAH, hPPdef, rfl, hPAdef, hfor⟩
    have ha1_eq : a₁ = aleph1In V := (cardSucc_spec_iff omega_mem).mp ha₁
    have ha2_eq : a₂ = aleph2In V := by
      subst ha1_eq; exact (cardSucc_spec_iff aleph1In_mem).mp ha₂
    have ha3_eq : a₃ = alephNatIn V 3 := by
      subst ha1_eq; subst ha2_eq; exact (cardSucc_spec_iff aleph2In_mem).mp ha₃
    subst ha1_eq; subst ha2_eq; subst ha3_eq
    obtain ⟨S, ho, I⟩ := (isIterAt_iff hBe hκ hf).mp hiter
    let C : Plan V false := ⟨κ, B_e, S, ho⟩
    obtain ⟨hPeq, hLeq⟩ := (isPlanPosetAt_iff (C := C) I hPV hLV).mp hpos
    subst hPeq; subst hLeq
    obtain ⟨hθReg, hωθ⟩ := isRegAt_iff.mp hreg
    have hHeq : H = heredCardLtIn V θ := by
      rw [internal_ext hHV (heredCardLtIn_mem hθV)]
      intro z hz; rw [hHiff z hz, inHThetaAt_iff hθV hθReg.1 hz]
    subst hHeq
    have hPP_eq : P_P = powersetIn V I.poset.P := by
      rw [internal_ext hPPm (powersetIn_mem I.poset.P_mem)]
      intro x hx; rw [hPPdef x hx, mem_powersetIn I.poset.P_mem]
      exact ⟨fun h ↦ ⟨hx, h⟩, And.right⟩
    have hPA_eq : P_A = powersetIn V (ZFSet.prod (aleph1In V) I.poset.P) := by
      rw [internal_ext hPAm (powersetIn_mem (prod_mem aleph1In_mem I.poset.P_mem))]
      intro x hx; rw [hPAdef x hx, mem_powersetIn (prod_mem aleph1In_mem I.poset.P_mem)]
      exact ⟨fun h ↦ ⟨hx, h⟩, And.right⟩
    subst hPP_eq; subst hPA_eq
    have ha1θ : aleph1In V ∈ θ :=
      hθReg.1.1.mem_trans aleph1In_mem_aleph2In
        (hθReg.1.1.mem_trans
          (mem_cardSuccIn_of_isOrdinal (M := V) aleph2In_mem isOrdinal_aleph2In) h3θ)
    have hfits : Fits I.poset θ := ⟨⟨hθV, hθReg, ha1θ⟩, hPH, hLH, hPPH⟩
    have hfor' : ForcesInHTheta I.poset θ horSentence.{u}.not.not ∅ (fun _ ↦ ∅) := by
      have hemH := empty_mem_heredCardLtIn (M := V) hθV hθReg.1 hωθ
      exact ((Elementary.formula horSentence.{u}.not.not).choose_spec
        I.poset hfits hemH (fun _ ↦ hemH)).mp hfor
    exact ⟨hf, hBe, hκ, S, ho, I, θ, hθV, hθReg, h3θ, hfits, hPAH, hfor'⟩
  · rintro ⟨-, -, -, S, ho, I, θ, hθV, hθReg, h3θ, hfits, hPAH, hfor⟩
    have hωθ := hfits.omega
    have ha1θ : aleph1In V ∈ θ :=
      hθReg.1.1.mem_trans aleph1In_mem_aleph2In
        (hθReg.1.1.mem_trans
          (mem_cardSuccIn_of_isOrdinal (M := V) aleph2In_mem isOrdinal_aleph2In) h3θ)
    refine ⟨∅, empty_mem V, rfl, ZFSet.omega, omega_mem, rfl,
      aleph1In V, aleph1In_mem, (cardSucc_spec_iff omega_mem).mpr rfl,
      aleph2In V, aleph2In_mem, (cardSucc_spec_iff aleph1In_mem).mpr rfl,
      alephNatIn V 3, alephNatIn_mem 3, (cardSucc_spec_iff aleph2In_mem).mpr rfl,
      entries V false, entries_mem false, rfl,
      θ, hθV, heredCardLtIn V θ, heredCardLtIn_mem hθV,
      I.poset.P, I.poset.P_mem, I.poset.le, I.poset.le_mem,
      powersetIn V I.poset.P, powersetIn_mem I.poset.P_mem,
      ZFSet.prod (aleph1In V) I.poset.P, prod_mem aleph1In_mem I.poset.P_mem,
      powersetIn V (ZFSet.prod (aleph1In V) I.poset.P),
        powersetIn_mem (prod_mem aleph1In_mem I.poset.P_mem),
      (isIterAt_iff hBe hκ hf).mpr ⟨S, ho, I⟩,
      (isPlanPosetAt_iff I I.poset.P_mem I.poset.le_mem).mpr ⟨rfl, rfl⟩,
      isRegAt_iff.mpr ⟨hθReg, hωθ⟩, h3θ,
      fun z hz ↦ (inHThetaAt_iff hθV hθReg.1 hz).symm,
      hfits.points, hfits.order, hfits.power, hPAH,
      fun x hx ↦ by rw [mem_powersetIn I.poset.P_mem]; exact ⟨And.right, fun h ↦ ⟨hx, h⟩⟩,
      rfl,
      fun x hx ↦ by
        rw [mem_powersetIn (prod_mem aleph1In_mem I.poset.P_mem)]
        exact ⟨And.right, fun h ↦ ⟨hx, h⟩⟩, ?_⟩
    exact ((Elementary.formula horSentence.{u}.not.not).choose_spec I.poset hfits
      (empty_mem_heredCardLtIn hθV hθReg.1 hωθ)
      (fun _ ↦ empty_mem_heredCardLtIn hθV hθReg.1 hωθ)).mpr hfor

end TopologyByExample.Forcing.CaptureSymmetry
