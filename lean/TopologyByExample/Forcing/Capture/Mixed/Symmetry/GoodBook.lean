/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.PaneBridge
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.IterFormula
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.ProfileFormula
public import TopologyByExample.Forcing.FormulaMeta.HTheta
public import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Iteration.PowerExtension
import TopologyByExample.Forcing.Submodels.HTheta

/-!
# Books which give the horizontal profile

A book `f` for a system `B_e` of assignments on `κ` is good, `GoodBookIn V f B_e κ`, if it
determines an iteration of length `κ`, and the order of this iteration forces the sentence
`horSentence` for the horizontal profile in some large enough `H(θ)`.

* `uniform_goodBookIn`: one formula, the same for all transitive models, expresses that a book is
  good.
* `horProfile_of_goodBookIn`: if the iteration of a good book satisfies the countable chain
  condition, then its extensions have the horizontal profile.
* `exists_goodBookIn_of_horProfile`: conversely, the book of an iteration with the countable chain
  condition is good if all extensions have the horizontal profile.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CaptureFormula FormulaMeta CapturePatterns
open CaptureIteration CaptureIteration.Plan Elementary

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
        (hasInjectionIn_prod_map (h.mem_V hA) P.P_mem aleph1In_mem P.P_mem hi
          (hasInjectionIn_refl P.P_mem)) hp) hH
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

/-- Satisfaction of a fixed formula in a set of the model is uniformly definable. -/
theorem uniform_realize (φ : ZFFormula) :
    Uniform.{u} fun _ _ ρ ↦ Realize { z | z ∈ ρ 0 } φ (fun i ↦ ρ (i + 1)) :=
  ⟨relativize 0 (φ.reindex (· + 1)), fun V _ ρ hρ ↦ by
    rw [realize_relativize _ _ _ fun z hz ↦ TransitiveModel.trans (hρ 0) hz, realize_reindex]; rfl⟩

/-- Being a good book is uniformly definable. -/
theorem uniform_goodBookIn :
    Uniform.{u} fun V _ ρ ↦ GoodBookIn V (ρ 0) (ρ 1) (ρ 2) := by
  let χ := (Elementary.formula horSentence.{u}.not.not).choose
  have hχ : Uniform.{u} fun V _ ρ ↦ Realize { z | z ∈ heredCardLtIn V (ρ 0) } χ
      (envCons (ρ 2) (envCons (ρ 1) (envCons ∅ fun _ ↦ ∅))) := by
    have h := (uniform_realize.{u} χ).substitute
      (.cons (term_heredCardLtIn (.var 0)) (.cons (.var 2) (.cons (.var 1)
        (.cons .empty (.last .empty)))))
    exact h
  have h3 : Term.{u} fun V _ _ ↦ alephNatIn V 3 := term_cardSuccIn term_aleph2
  have hv : Uniform.{u} fun V _ ρ ↦ ∀ p ∈ V, p ∈ ρ 0 ↔ ValidAt V (ρ 3) (ρ 2) (ρ 3) p :=
    all ((mem (.var 0) (.var 1)).iff (uniform_valid.reindex
      fun | 0 => 4 | 1 => 3 | 2 => 4 | _ => 0))
  have h : Uniform.{u} fun V _ ρ ↦ IterAt V (ρ 2) (ρ 1) (ρ 0) ∧
      ∃ P ∈ V, (∀ p ∈ V, p ∈ P ↔ ValidAt V (ρ 2) (ρ 1) (ρ 2) p) ∧
      ∃ L ∈ V, (∀ z ∈ V, z ∈ L ↔ ∃ p ∈ P, ∃ q ∈ P, z = ZFSet.pair p q ∧ Extends (ρ 0) p q) ∧
      ∃ θ ∈ V, IsRegularCardinalIn V θ ∧ alephNatIn V 3 ∈ θ ∧ P ∈ heredCardLtIn V θ ∧
        L ∈ heredCardLtIn V θ ∧ powersetIn V P ∈ heredCardLtIn V θ ∧
        powersetIn V (ZFSet.prod (aleph1In V) P) ∈ heredCardLtIn V θ ∧
        Realize { z | z ∈ heredCardLtIn V θ } χ
          (envCons P (envCons L (envCons ∅ fun _ ↦ ∅))) := by
    refine .and (uniform_iter.reindex fun | 0 => 2 | 1 => 1 | _ => 0) (ex (hv.and (ex (.and ?_
      (ex (.and ?_ (.and ?_ (.and ?_ (.and ?_ (.and ?_ (.and ?_ ?_))))))))))) <;>
    uform_auto [uniform_extends, h3, hχ]
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  have hω {θ} (hθ : IsRegularCardinalIn V θ) (h : alephNatIn V 3 ∈ θ) : aleph1In V ∈ θ :=
    hθ.1.1.mem_trans aleph1In_mem_aleph2In (hθ.1.1.mem_trans
      (mem_cardSuccIn_of_isOrdinal (M := V) aleph2In_mem isOrdinal_aleph2In) h)
  rw [GoodBookIn, iterAt_iff (hρ 2) (hρ 1) (hρ 0)]
  constructor
  · rintro ⟨⟨S, ho, I⟩, P, hP, hPe, L, hL, hLe, θ, hθ, hr, h3, hp, hl, hpp, hp1, hf⟩
    obtain rfl : P = I.poset.P := (eq_iff_forall_mem hP I.poset.P_mem).mpr fun p hp ↦
      (hPe p hp).trans (mem_iter_iff I hp).symm
    obtain rfl : L = I.poset.le := (eq_iff_forall_mem hL I.poset.le_mem).mpr fun z hz ↦
      (hLe z hz).trans (mem_iter_le_iff I).symm
    have hF : Fits I.poset θ := ⟨⟨hθ, hr, hω hr h3⟩, hp, hl, hpp⟩
    have h0 := empty_mem_heredCardLtIn hθ hr.1 hF.omega
    exact ⟨hρ 0, hρ 1, hρ 2, S, ho, I, θ, hθ, hr, h3, hF, hp1,
      ((Elementary.formula horSentence.{u}.not.not).choose_spec I.poset hF h0 fun _ ↦ h0).mp hf⟩
  · rintro ⟨-, -, -, S, ho, I, θ, hθ, hr, h3, hF, hp1, hf⟩
    have h0 := empty_mem_heredCardLtIn hθ hr.1 hF.omega
    exact ⟨⟨S, ho, I⟩, _, I.poset.P_mem, fun p hp ↦ mem_iter_iff I hp, _, I.poset.le_mem,
      fun z _ ↦ mem_iter_le_iff I, θ, hθ, hr, h3, hF.points, hF.order, hF.power, hp1,
      ((Elementary.formula horSentence.{u}.not.not).choose_spec I.poset hF h0 fun _ ↦ h0).mpr hf⟩

end TopologyByExample.Forcing.CaptureSymmetry
