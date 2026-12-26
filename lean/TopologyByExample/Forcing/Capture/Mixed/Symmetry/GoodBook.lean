/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.IterFormula
public import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Examples.DominatingNumberBase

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

/-- `horSentence` is a sentence. -/
theorem horSentence_isSentence : horSentence.{u}.IsSentence :=
  (exists_horProfile_sentence.{u}).choose_spec.1

/-- `horSentence` characterizes `HorProfile` in every transitive model. -/
theorem horSentence_iff {V : Set ZFSet.{u}} [TransitiveModel V] :
    Realize V horSentence.{u} (fun _ ↦ ∅) ↔ HorProfile V :=
  (exists_horProfile_sentence.{u}).choose_spec.2.1 V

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

/-! ### Nice names in `H(θ)` for powersets -/

/-- Canonical names are injective in the encoded set. -/
private theorem check_inj (p : ZFSet.{u}) {x y : ZFSet.{u}} (h : check p x = check p y) :
    x = y := by
  induction x using ZFSet.inductionOn generalizing y with
  | h x ih =>
    ext z; constructor
    · intro hz
      have hm : ZFSet.pair (check p z) p ∈ check p y := h ▸ mem_check.mpr ⟨z, hz, rfl⟩
      obtain ⟨w, hw, he⟩ := mem_check.mp hm
      exact (ih z hz (ZFSet.pair_inj.mp he).1) ▸ hw
    · intro hz
      have hm : ZFSet.pair (check p z) p ∈ check p x := h.symm ▸ mem_check.mpr ⟨z, hz, rfl⟩
      obtain ⟨w, hw, he⟩ := mem_check.mp hm
      exact (ih w hw (ZFSet.pair_inj.mp he).1.symm) ▸ hw

/-- The set of canonical `p`-names of elements of `A`. -/
private def checkImage (p A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun a : A ↦ check p a.val)

/-- Membership in `checkImage`. -/
private theorem mem_checkImage {p A c : ZFSet.{u}} :
    c ∈ checkImage p A ↔ ∃ a ∈ A, check p a = c := by
  unfold checkImage; rw [ZFSet.mem_range]
  exact ⟨fun ⟨⟨a, ha⟩, he⟩ ↦ ⟨a, ha, he⟩, fun ⟨a, ha, he⟩ ↦ ⟨⟨a, ha⟩, he⟩⟩

/-- Helper: `check p x ∈ H(θ)^V` whenever `p ∈ H(θ)^V` and `x ∈ H(θ)^V`. -/
private theorem check_mem_heredCardLtIn {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ p x : ZFSet.{u}} (hθM : θ ∈ V) (hθReg : IsRegularCardinalIn V θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hpH : p ∈ heredCardLtIn V θ) (hxH : x ∈ heredCardLtIn V θ) :
    check p x ∈ heredCardLtIn V θ := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    have hxV : x ∈ V := ((mem_heredCardLtIn hθM hθReg.1).mp hxH).1
    have hpV : p ∈ V := ((mem_heredCardLtIn hθM hθReg.1).mp hpH).1
    have hcm : check p x ∈ V := check_mem hpV hxV
    have hsub : check p x ⊆ heredCardLtIn V θ := fun z hz ↦ by
      obtain ⟨y, hy, rfl⟩ := mem_check.mp hz
      have hyH := heredCardLtIn_isTransitive hθM hθReg.1 x hxH hy
      exact pair_mem_heredCardLtIn hθM hθReg hWθ (ih y hy hyH) hpH
    obtain ⟨-, κ, hκθ, hxκ⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hxH
    have hdef : Definable2 V (fun z y ↦ z = check p y) := by
      obtain ⟨φ, hφ⟩ := CaptureMarks.checked_any.{u}
      refine ⟨φ.reindex (fun | 0 => 0 | 1 => 1 | _ => 2),
        fun _ ↦ p, fun _ ↦ hpV, fun ρ hρ ↦ ?_⟩
      rw [realize_reindex]
      let η : ℕ → ZFSet.{u} := fun | 0 => ρ 0 | 1 => p | _ => ρ 1
      have hcomp : interleave ρ (fun _ ↦ p) ∘ (fun | 0 => 0 | 1 => 1 | _ => 2) = η := by
        funext i; rcases i with _ | _ | _ | i <;> simp [interleave, η]
      rw [hcomp]
      exact (hφ V η (fun i ↦ by
        rcases i with _ | _ | i <;> [exact hρ 0; exact hpV; exact hρ 1])).symm
    let f := ZFSet.pairSep (fun z y ↦ ∃ c ∈ V, c = check p y ∧ z = ZFSet.pair c p)
      (check p x) x
    have hfm : f ∈ V := pairSep_mem (by zfdef [hdef]) hcm hxV
    have hinj : HasInjectionIn V (check p x) x := ⟨f, hfm,
      ⟨Filling.pairSep_subset, fun z hz ↦ by
        obtain ⟨y, hy, rfl⟩ := mem_check.mp hz
        exact ⟨y, Filling.pair_mem_pairSep.mpr ⟨hz, hy, check p y,
          check_mem hpV (trans hxV hy), rfl, rfl⟩, fun y' hy' ↦ by
            obtain ⟨-, -, c, -, rfl, he⟩ := Filling.pair_mem_pairSep.mp hy'
            exact check_inj p ((ZFSet.pair_inj.mp he).1.symm)⟩⟩,
      fun _ _ _ _ _ _ h₁ h₂ ↦ by
        obtain ⟨-, -, c₁, -, rfl, he₁⟩ := Filling.pair_mem_pairSep.mp h₁
        obtain ⟨-, -, c₂, -, rfl, he₂⟩ := Filling.pair_mem_pairSep.mp h₂
        exact he₁.trans he₂.symm⟩
    have hlt : ∃ κ ∈ θ, HasInjectionIn V (check p x) κ :=
      ⟨κ, hκθ, hasInjectionIn_trans hcm (tc_mem hxV) (trans hθM hκθ)
        (hasInjectionIn_trans hcm hxV (tc_mem hxV) hinj
          (hasInjectionIn_of_subset hxV (subset_tc x))) hxκ⟩
    exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hcm hsub hlt

/-- Helper: `checkImage p A ∈ H(θ)^V` whenever `p ∈ H(θ)^V` and `A ∈ H(θ)^V`. -/
private theorem checkImage_mem_heredCardLtIn {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ p A : ZFSet.{u}} (hθM : θ ∈ V) (hθReg : IsRegularCardinalIn V θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hpH : p ∈ heredCardLtIn V θ) (hAH : A ∈ heredCardLtIn V θ) :
    checkImage p A ∈ heredCardLtIn V θ := by
  have hpV : p ∈ V := ((mem_heredCardLtIn hθM hθReg.1).mp hpH).1
  have hAV : A ∈ V := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
  have hdef : Definable2 V (fun y c ↦ c = check p y) := by
    obtain ⟨φ, hφ⟩ := CaptureMarks.checked_any.{u}
    refine ⟨φ.reindex (fun | 0 => 2 | 1 => 1 | _ => 0),
      fun _ ↦ p, fun _ ↦ hpV, fun ρ hρ ↦ ?_⟩
    rw [realize_reindex]
    let η : ℕ → ZFSet.{u} := fun | 0 => ρ 1 | 1 => p | _ => ρ 0
    have hcomp : interleave ρ (fun _ ↦ p) ∘ (fun | 0 => 2 | 1 => 1 | _ => 0) = η := by
      funext i; rcases i with _ | _ | _ | i <;> simp [interleave, η]
    rw [hcomp]
    exact (hφ V η (fun i ↦ by rcases i with _ | _ | i <;> [exact hρ 1; exact hpV; exact hρ 0])).symm
  obtain ⟨R, hRV, hRiff⟩ := replacement_of_definable hdef hAV fun y hy ↦
    ⟨check p y, ⟨check_mem hpV (trans hAV hy), rfl⟩, fun _ h ↦ h.2⟩
  have hReq : checkImage p A = R := by
    ext c; rw [mem_checkImage, hRiff]
    exact ⟨fun ⟨a, ha, he⟩ ↦ ⟨he ▸ check_mem hpV (trans hAV ha), a, ha, he.symm⟩,
      fun ⟨_, a, ha, he⟩ ↦ ⟨a, ha, he.symm⟩⟩
  rw [hReq]
  have hsub : R ⊆ heredCardLtIn V θ := fun c hc ↦ by
    obtain ⟨-, y, hy, rfl⟩ := (hRiff c).mp hc
    exact check_mem_heredCardLtIn hθM hθReg hWθ hpH
      (heredCardLtIn_isTransitive hθM hθReg.1 A hAH hy)
  obtain ⟨-, κ, hκθ, hAκ⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hAH
  have hdef_sym : Definable2 V (fun c y ↦ c = check p y) :=
    (hdef.reindex (fun | 0 => 1 | 1 => 0 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  let f := ZFSet.pairSep (fun c y ↦ c = check p y) R A
  have hinj : HasInjectionIn V R A := ⟨f, pairSep_mem hdef_sym hRV hAV,
    ⟨Filling.pairSep_subset, fun c hc ↦ by
      obtain ⟨-, y, hy, rfl⟩ := (hRiff c).mp hc
      exact ⟨y, Filling.pair_mem_pairSep.mpr ⟨hc, hy, rfl⟩,
        fun y' hy' ↦ check_inj p (Filling.pair_mem_pairSep.mp hy').2.2.symm⟩⟩,
    fun _ _ _ _ _ _ h₁ h₂ ↦ (Filling.pair_mem_pairSep.mp h₁).2.2.trans
      (Filling.pair_mem_pairSep.mp h₂).2.2.symm⟩
  have hlt : ∃ κ ∈ θ, HasInjectionIn V R κ :=
    ⟨κ, hκθ, hasInjectionIn_trans hRV (tc_mem hAV) (trans hθM hκθ)
      (hasInjectionIn_trans hRV hAV (tc_mem hAV) hinj
        (hasInjectionIn_of_subset hAV (subset_tc A))) hAκ⟩
  exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hRV hsub hlt

/-- `σOf` belongs to `V` whenever its parameters do. -/
private theorem σOf_mem {V : Set ZFSet.{u}} [TransitiveModel V] {p A P S : ZFSet.{u}}
    (hp : p ∈ V) (hA : A ∈ V) (hP : P ∈ V) (hchkA : checkImage p A ∈ V) (hS : S ∈ V) :
    ZFSet.sep (fun z ↦ ∃ a ∈ A, ∃ q ∈ P, ZFSet.pair a q ∈ S ∧ z = ZFSet.pair (check p a) q)
      (ZFSet.prod (checkImage p A) P) ∈ V := by
  have hdef_chk : Definable2 V (fun c x ↦ c = check p x) := by
    obtain ⟨φ, hφ⟩ := CaptureMarks.checked_any.{u}
    refine ⟨φ.reindex (fun | 0 => 0 | 1 => 1 | _ => 2),
      fun _ ↦ p, fun _ ↦ hp, fun ρ hρ ↦ ?_⟩
    rw [realize_reindex]
    let η : ℕ → ZFSet.{u} := fun | 0 => ρ 0 | 1 => p | _ => ρ 1
    have hcomp : interleave ρ (fun _ ↦ p) ∘ (fun | 0 => 0 | 1 => 1 | _ => 2) = η := by
      funext i; rcases i with _ | _ | _ | i <;> simp [interleave, η]
    rw [hcomp]
    exact (hφ V η (fun i ↦ by rcases i with _ | _ | i <;> [exact hρ 0; exact hp; exact hρ 1])).symm
  have hchk_int : ∀ x ∈ V, check p x ∈ V := fun _ hx ↦ check_mem hp hx
  have hd : Definable1 V (fun z ↦ ∃ a ∈ A, ∃ q ∈ P, ZFSet.pair a q ∈ S ∧
      ∃ c ∈ V, c = check p a ∧ z = ZFSet.pair c q) := by zfdef [hdef_chk, hchk_int]
  have hd' : Definable1 V (fun z ↦ ∃ a ∈ A, ∃ q ∈ P, ZFSet.pair a q ∈ S ∧
      z = ZFSet.pair (check p a) q) :=
    hd.of_iff fun _ _ ↦ exists_congr fun a ↦ and_congr_right fun ha ↦
      exists_congr fun q ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        ⟨fun ⟨_, _, rfl, hz⟩ ↦ hz, fun hz ↦ ⟨_, check_mem hp (trans hA ha), rfl, hz⟩⟩
  exact sep_mem_of_definable hd' (prod_mem hchkA hP)

/-- Definability of the nice-name builder `σOf`. -/
private theorem definable_σOf {V : Set ZFSet.{u}} [TransitiveModel V] {p A P : ZFSet.{u}}
    (hp : p ∈ V) (hA : A ∈ V) (hP : P ∈ V) (hchkA : checkImage p A ∈ V) :
    Definable2 V (fun S σ ↦ σ = ZFSet.sep
      (fun z ↦ ∃ a ∈ A, ∃ q ∈ P, ZFSet.pair a q ∈ S ∧ z = ZFSet.pair (check p a) q)
      (ZFSet.prod (checkImage p A) P)) := by
  have hdef_chk : Definable2 V (fun c x ↦ c = check p x) := by
    obtain ⟨φ, hφ⟩ := CaptureMarks.checked_any.{u}
    refine ⟨φ.reindex (fun | 0 => 0 | 1 => 1 | _ => 2),
      fun _ ↦ p, fun _ ↦ hp, fun ρ hρ ↦ ?_⟩
    rw [realize_reindex]
    let η : ℕ → ZFSet.{u} := fun | 0 => ρ 0 | 1 => p | _ => ρ 1
    have hcomp : interleave ρ (fun _ ↦ p) ∘ (fun | 0 => 0 | 1 => 1 | _ => 2) = η := by
      funext i; rcases i with _ | _ | _ | i <;> simp [interleave, η]
    rw [hcomp]
    exact (hφ V η (fun i ↦ by rcases i with _ | _ | i <;> [exact hρ 0; exact hp; exact hρ 1])).symm
  have hchk_int : ∀ x ∈ V, check p x ∈ V := fun _ hx ↦ check_mem hp hx
  have hP2 : ZFSet.prod (checkImage p A) P ∈ V := prod_mem hchkA hP
  have h : Definable2 V (fun S σ ↦ ∀ z ∈ V, z ∈ σ ↔
      z ∈ ZFSet.prod (checkImage p A) P ∧
        ∃ a ∈ A, ∃ q ∈ P, ZFSet.pair a q ∈ S ∧
          ∃ c ∈ V, c = check p a ∧ z = ZFSet.pair c q) := by
    zfdef [hdef_chk, hchk_int]
  refine h.of_iff fun ρ hρ ↦ ?_
  have hbd : Definable1 V (fun z ↦ ∃ a ∈ A, ∃ q ∈ P, ZFSet.pair a q ∈ ρ 0 ∧
      ∃ c ∈ V, c = check p a ∧ z = ZFSet.pair c q) := by
    have hS : ρ 0 ∈ V := hρ 0
    zfdef [hdef_chk, hchk_int]
  have hbd' : Definable1 V (fun z ↦ ∃ a ∈ A, ∃ q ∈ P, ZFSet.pair a q ∈ ρ 0 ∧
      z = ZFSet.pair (check p a) q) :=
    hbd.of_iff fun _ _ ↦ exists_congr fun a ↦ and_congr_right fun ha ↦
      exists_congr fun q ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        ⟨fun ⟨_, _, rfl, hz⟩ ↦ hz, fun hz ↦ ⟨_, check_mem hp (trans hA ha), rfl, hz⟩⟩
  have hσm : ZFSet.sep (fun z ↦ ∃ a ∈ A, ∃ q ∈ P, ZFSet.pair a q ∈ ρ 0 ∧
      z = ZFSet.pair (check p a) q) (ZFSet.prod (checkImage p A) P) ∈ V :=
    sep_mem_of_definable hbd' hP2
  change _ ↔ ρ 1 = _
  rw [internal_ext (hρ 1) hσm]
  refine forall₂_congr fun z _ ↦ iff_congr Iff.rfl ?_
  rw [ZFSet.mem_sep]
  exact and_congr_right fun _ ↦ exists_congr fun a ↦ and_congr_right fun ha ↦
    exists_congr fun q ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      ⟨fun ⟨_, _, rfl, hz⟩ ↦ hz, fun hz ↦ ⟨_, check_mem hp (trans hA ha), rfl, hz⟩⟩

/-- Every subset of a ground set `A ∈ H(θ)^M` in a `P`-generic extension has a nice name
in `H(θ)^M`, so `powersetIn (M[H]) A ∈ H(θ)^{M[H]}` whenever `P.P ∈ H(θ)^M`,
`powersetIn M P.P ∈ H(θ)^M`, and `powersetIn M (A × P.P) ∈ H(θ)^M`. -/
theorem powerset_mem_heredCardLtIn_ext (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {θ A : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ)
    (hAH : A ∈ heredCardLtIn M.carrier θ)
    (hPowP : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hPowAP : powersetIn M.carrier (ZFSet.prod A P.P) ∈ heredCardLtIn M.carrier θ)
    {H : Set ZFSet.{u}} (hH : IsGeneric P H) :
    powersetIn (M.extend P hH).carrier A ∈ heredCardLtIn (M.extend P hH).carrier θ := by
  let : TransitiveModel M.carrier := M.model
  let : TransitiveModel (M.extend P hH).carrier := (M.extend P hH).model
  have h1M := P.one_mem
  have h1P := P.one_mem_P
  have hAM : A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
  have hPH : P.P ∈ heredCardLtIn M.carrier θ :=
    heredCardLtIn_isTransitive hθM hθReg.1 _ hPowP
      ((mem_powersetIn P.P_mem).mpr ⟨P.P_mem, fun _ h ↦ h⟩)
  have h1H : P.one ∈ heredCardLtIn M.carrier θ :=
    heredCardLtIn_isTransitive hθM hθReg.1 _ hPH h1P
  have hchkAH : checkImage P.one A ∈ heredCardLtIn M.carrier θ :=
    checkImage_mem_heredCardLtIn hθM hθReg hWθ h1H hAH
  have hchkAM : checkImage P.one A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hchkAH).1
  have hprodH : ZFSet.prod (checkImage P.one A) P.P ∈ heredCardLtIn M.carrier θ :=
    prod_mem_heredCardLtIn hθM hθReg hWθ hchkAH hPH
  have hdef_chk : Definable2 M.carrier (fun c x ↦ c = check P.one x) := by
    obtain ⟨φ, hφ⟩ := CaptureMarks.checked_any.{u}
    refine ⟨φ.reindex (fun | 0 => 0 | 1 => 1 | _ => 2),
      fun _ ↦ P.one, fun _ ↦ h1M, fun ρ hρ ↦ ?_⟩
    rw [realize_reindex]
    let η : ℕ → ZFSet.{u} := fun | 0 => ρ 0 | 1 => P.one | _ => ρ 1
    have hcomp : interleave ρ (fun _ ↦ P.one) ∘ (fun | 0 => 0 | 1 => 1 | _ => 2) = η := by
      funext i; rcases i with _ | _ | _ | i <;> simp [interleave, η]
    rw [hcomp]
    exact (hφ M.carrier η
      (fun i ↦ by rcases i with _ | _ | i <;> [exact hρ 0; exact h1M; exact hρ 1])).symm
  let σOf (S : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun z ↦ ∃ a ∈ A, ∃ p ∈ P.P, ZFSet.pair a p ∈ S ∧ z = ZFSet.pair (check P.one a) p)
      (ZFSet.prod (checkImage P.one A) P.P)
  have hdef_σ : Definable2 M.carrier (fun S σ ↦ σ = σOf S) :=
    definable_σOf h1M hAM P.P_mem hchkAM
  let PAP := powersetIn M.carrier (ZFSet.prod A P.P)
  have hPAPm : PAP ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hPowAP).1
  have hσOf_mem (S : ZFSet.{u}) (hS : S ∈ M.carrier) : σOf S ∈ M.carrier :=
    σOf_mem h1M hAM P.P_mem hchkAM hS
  obtain ⟨N_A, hNAm, hNAiff⟩ := replacement_of_definable hdef_σ hPAPm fun S hS ↦
    ⟨σOf S, ⟨hσOf_mem S (trans hPAPm hS), rfl⟩, fun _ h ↦ h.2⟩
  have hNA_subH : N_A ⊆ heredCardLtIn M.carrier θ := fun σ hσ ↦ by
    obtain ⟨hσM, S, -, he⟩ := (hNAiff σ).mp hσ
    exact subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hσM hprodH (he ▸ ZFSet.sep_subset)
  have hNA_lt : ∃ κ ∈ θ, HasInjectionIn M.carrier N_A κ := by
    obtain ⟨-, κ, hκθ, hκ⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hPowAP
    have hdef_σ' : Definable2 M.carrier (fun σ S ↦ σ = σOf S) :=
      (hdef_σ.reindex (fun | 0 => 1 | 1 => 0 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    let g := ZFSet.pairSep (fun σ S ↦ σ = σOf S) N_A PAP
    have hinj : HasInjectionIn M.carrier N_A PAP :=
      ⟨g, pairSep_mem hdef_σ' hNAm hPAPm,
        ⟨Filling.pairSep_subset, fun σ hσ ↦ by
          obtain ⟨-, S, hS, rfl⟩ := (hNAiff σ).mp hσ
          refine ⟨S, Filling.pair_mem_pairSep.mpr ⟨hσ, hS, rfl⟩, fun S' hS' ↦ ?_⟩
          have heq := (Filling.pair_mem_pairSep.mp hS').2.2
          have hSS' := ((mem_powersetIn (prod_mem hAM P.P_mem)).mp hS).2
          have hS'sub := ((mem_powersetIn (prod_mem hAM P.P_mem)).mp
            (Filling.pair_mem_pairSep.mp hS').2.1).2
          ext z; constructor
          · intro hz
            obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hS'sub hz)
            have hm : ZFSet.pair (check P.one a) p ∈ σOf S := by
              rw [heq]; exact ZFSet.mem_sep.mpr
                ⟨ZFSet.pair_mem_prod.mpr ⟨mem_checkImage.mpr ⟨a, ha, rfl⟩, hp⟩,
                  a, ha, p, hp, hz, rfl⟩
            obtain ⟨-, a', _, p', _, hz', hpe⟩ := ZFSet.mem_sep.mp hm
            obtain ⟨hc, rfl⟩ := ZFSet.pair_inj.mp hpe
            exact (check_inj P.one hc) ▸ hz'
          · intro hz
            obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hSS' hz)
            have hm : ZFSet.pair (check P.one a) p ∈ σOf S' := by
              rw [← heq]; exact ZFSet.mem_sep.mpr
                ⟨ZFSet.pair_mem_prod.mpr ⟨mem_checkImage.mpr ⟨a, ha, rfl⟩, hp⟩,
                  a, ha, p, hp, hz, rfl⟩
            obtain ⟨-, a', _, p', _, hz', hpe⟩ := ZFSet.mem_sep.mp hm
            obtain ⟨hc, rfl⟩ := ZFSet.pair_inj.mp hpe
            exact (check_inj P.one hc) ▸ hz'⟩,
        fun _ _ _ _ _ _ h₁ h₂ ↦ (Filling.pair_mem_pairSep.mp h₁).2.2.trans
          (Filling.pair_mem_pairSep.mp h₂).2.2.symm⟩
    exact ⟨κ, hκθ, hasInjectionIn_trans hNAm (tc_mem hPAPm) (trans hθM hκθ)
      (hasInjectionIn_trans hNAm hPAPm (tc_mem hPAPm) hinj
        (hasInjectionIn_of_subset hPAPm (subset_tc PAP))) hκ⟩
  have hNAH : N_A ∈ heredCardLtIn M.carrier θ :=
    mem_heredCardLtIn_of_subset hθM hθReg hWθ hNAm hNA_subH hNA_lt
  have hNA_name : ∀ σ ∈ N_A, IsName P.P σ := fun σ hσ ↦ by
    obtain ⟨-, -, -, rfl⟩ := (hNAiff σ).mp hσ
    exact isName_iff.mpr fun z hz ↦ by
      obtain ⟨-, a, -, p, hp, -, rfl⟩ := ZFSet.mem_sep.mp hz
      exact ⟨check P.one a, p, rfl, hp, isName_check h1P a⟩
  let τ_P := ZFSet.pairSep (fun σ p ↦ p = P.one) N_A {P.one}
  have hτPm : τ_P ∈ M.carrier := pairSep_mem (by zfdef) hNAm (singleton_mem h1M)
  have hτPn : IsName P.P τ_P := isName_iff.mpr fun z hz ↦ by
    obtain ⟨σ, hσ, p, -, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨σ, P.one, rfl, h1P, hNA_name σ hσ⟩
  have hτPH : τ_P ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hτPm
      (prod_mem_heredCardLtIn hθM hθReg hWθ hNAH
        (singleton_mem_heredCardLtIn hθM hθReg hWθ h1H)) Filling.pairSep_subset
  have hval : val H τ_P = powersetIn (M.extend P hH).carrier A := by
    ext Y
    rw [mem_val, mem_powersetIn (M := (M.extend P hH).carrier)
      (subset_genericExtension P hH.one_mem hAM)]
    constructor
    · rintro ⟨σ, p, hpτ, -, rfl⟩
      obtain ⟨hσN, -, rfl⟩ := Filling.pair_mem_pairSep.mp hpτ
      refine ⟨⟨σ, trans hNAm hσN, hNA_name σ hσN, rfl⟩, fun y hy ↦ ?_⟩
      obtain ⟨c, q, hcq, -, rfl⟩ := mem_val.mp hy
      obtain ⟨-, S, -, rfl⟩ := (hNAiff σ).mp hσN
      obtain ⟨-, a, ha, q', -, -, he⟩ := ZFSet.mem_sep.mp hcq
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
      rwa [val_check hH.one_mem a]
    · rintro ⟨hYW, hYA⟩
      obtain ⟨τ, hτM, hτN, rfl⟩ := hYW
      let S := ZFSet.sep (fun z ↦ ∃ a ∈ A, ∃ p ∈ P.P, z = ZFSet.pair a p ∧
        ForcesMem P p (check P.one a) τ) (ZFSet.prod A P.P)
      have hSm : S ∈ M.carrier := by
        have hfm := definable3_forcesMem P
        have hdef_a : Definable2 M.carrier (fun a p ↦ ForcesMem P p (check P.one a) τ) := by
          have h1 : Definable3 M.carrier (fun c a p ↦ c = check P.one a) :=
            hdef_chk.reindex (fun | 0 => 0 | 1 => 1 | _ => 0) |>.of_iff fun _ _ ↦ Iff.rfl
          have h2 : Definable3 M.carrier (fun c a p ↦ ForcesMem P p c τ) := by
            obtain ⟨φ, σ, hσ, hφ⟩ := hfm
            let g : ℕ → ℕ := fun n ↦
              if n = 0 then 4 else if n = 2 then 0 else if n % 2 = 0 then 1 else n + 2
            refine ⟨φ.reindex g, envCons τ σ, fun i ↦ by cases i <;> [exact hτM; exact hσ _],
              fun ρ hρ ↦ ?_⟩
            rw [realize_reindex]
            have hcomp : interleave ρ (envCons τ σ) ∘ g =
                interleave (fun | 0 => ρ 2 | 1 => ρ 0 | _ => τ) σ := by
              funext n
              rcases n with _ | _ | _ | _ | m
              · simp [g, interleave]
              · simp [g, interleave]
              · simp [g, interleave]
              · simp [g, interleave]
              · simp only [Function.comp_apply, g, show m + 4 ≠ 0 by omega,
                  show m + 4 ≠ 2 by omega, ↓reduceIte]
                by_cases hpar : (m + 4) % 2 = 0
                · simp only [hpar, ↓reduceIte]
                  unfold interleave
                  simp only [hpar, ↓reduceIte]
                  have hk : (m + 4) / 2 ≥ 2 := by omega
                  rcases hk' : (m + 4) / 2 with _ | _ | k <;> simp_all
                · simp only [hpar, ↓reduceIte]
                  unfold interleave
                  have hpar' : (m + 4 + 2) % 2 ≠ 0 := by omega
                  simp only [hpar, hpar', ↓reduceIte]
                  have hd : (m + 4 + 2) / 2 = (m + 4) / 2 + 1 := by omega
                  rw [hd]; rfl
            rw [hcomp]
            exact hφ (fun | 0 => ρ 2 | 1 => ρ 0 | _ => τ)
              (fun i ↦ by rcases i with _ | _ | _ <;> [exact hρ 2; exact hρ 0; exact hτM])
          exact (DefinablePred.ex (h1.and h2)).of_iff fun ρ hρ ↦ by
            simp only [envCons_zero, envCons_succ]
            exact ⟨fun ⟨_, _, he, hf⟩ ↦ he ▸ hf,
              fun hf ↦ ⟨check P.one (ρ 0), check_mem h1M (hρ 0), rfl, hf⟩⟩
        have hdef_a' : Definable3 M.carrier (fun z a p ↦ ForcesMem P p (check P.one a) τ) :=
          (hdef_a.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
        have hd : Definable1 M.carrier (fun z ↦ ∃ a ∈ A, ∃ p ∈ P.P, z = ZFSet.pair a p ∧
            ForcesMem P p (check P.one a) τ) := by
          exact (DefinablePred.bex_const (M := M.carrier) M.model.trans hAM
            (DefinablePred.bex_const (M := M.carrier) M.model.trans P.P_mem
              (((Delta0Pred.isPair M.model.trans M.model.nonempty 1 0 2).toDefinable.and
                (hdef_a'.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | _ => 0)))))).of_iff
            fun ρ hρ ↦ by
              simp only [envCons_zero, envCons_succ, Function.comp_apply]
        exact sep_mem_of_definable hd (prod_mem hAM P.P_mem)
      have hS_PAP : S ∈ PAP := (mem_powersetIn (prod_mem hAM P.P_mem)).mpr ⟨hSm, ZFSet.sep_subset⟩
      have hσN : σOf S ∈ N_A := (hNAiff _).mpr ⟨hσOf_mem S hSm, S, hS_PAP, rfl⟩
      refine ⟨σOf S, P.one,
        Filling.pair_mem_pairSep.mpr ⟨hσN, ZFSet.mem_singleton.mpr rfl, rfl⟩, hH.one_mem, ?_⟩
      ext y
      rw [mem_val]
      constructor
      · rintro ⟨c, p, hcp, hpH, rfl⟩
        obtain ⟨-, a, ha, p', hp', hSmem, he⟩ := ZFSet.mem_sep.mp hcp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨-, a', _, p'', _, he2, hfp⟩ := ZFSet.mem_sep.mp hSmem
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
        exact (truth_mem hH (check_mem h1M (M.model.trans hAM ha)) hτM
          (isName_check h1P a) hτN).mpr ⟨p, hpH, hfp⟩
      · intro hy
        have ha : y ∈ A := hYA hy
        obtain ⟨p, hpH, hfp⟩ := (truth_mem hH (check_mem h1M (trans hAM ha)) hτM
          (isName_check h1P y) hτN).mp (by rwa [val_check hH.one_mem y])
        refine ⟨check P.one y, p, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨mem_checkImage.mpr ⟨y, ha, rfl⟩, hH.subset hpH⟩,
            y, ha, p, hH.subset hpH, ZFSet.mem_sep.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hH.subset hpH⟩, y, ha, p, hH.subset hpH, rfl, hfp⟩,
            rfl⟩, hpH, val_check hH.one_mem y⟩
  rw [← hval]
  exact val_mem_heredCardLtIn M P hθM hθReg hWθ hPH hH hτPH hτPn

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

/-- Helper: if `S` injects into `B` in `V` and `powersetIn V (B × P) ∈ H(θ)^V`, then
`powersetIn V (S × P) ∈ H(θ)^V`. -/
private theorem powerset_prod_mem_heredCardLtIn_of_inj {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ S B P : ZFSet.{u}} (hθM : θ ∈ V) (hθReg : IsRegularCardinalIn V θ)
    (hWθ : ZFSet.omega.{u} ∈ θ)
    (hSM : S ∈ V) (hBM : B ∈ V) (hPM : P ∈ V)
    (hSH : S ∈ heredCardLtIn V θ) (hPH : P ∈ heredCardLtIn V θ)
    (hinj : HasInjectionIn V S B)
    (hPowBP : powersetIn V (ZFSet.prod B P) ∈ heredCardLtIn V θ) :
    powersetIn V (ZFSet.prod S P) ∈ heredCardLtIn V θ := by
  obtain ⟨g, hgM, hgfunc, hginj⟩ := hinj
  have hSPm : ZFSet.prod S P ∈ V := prod_mem hSM hPM
  have hBPm : ZFSet.prod B P ∈ V := prod_mem hBM hPM
  have hPSP_m : powersetIn V (ZFSet.prod S P) ∈ V := powersetIn_mem hSPm
  have hPBP_m : powersetIn V (ZFSet.prod B P) ∈ V := powersetIn_mem hBPm
  have hSPH : ZFSet.prod S P ∈ heredCardLtIn V θ := prod_mem_heredCardLtIn hθM hθReg hWθ hSH hPH
  have hsub : powersetIn V (ZFSet.prod S P) ⊆ heredCardLtIn V θ := fun Y hY ↦ by
    obtain ⟨hYm, hYs⟩ := (mem_powersetIn hSPm).mp hY
    exact subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hYm hSPH hYs
  let img (Y : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun z ↦ ∃ s ∈ S, ∃ p ∈ P, ZFSet.pair s p ∈ Y ∧
      ∃ b ∈ B, ZFSet.pair s b ∈ g ∧ z = ZFSet.pair b p) (ZFSet.prod B P)
  let hmap := ZFSet.pairSep (fun Y Z ↦ Z = img Y) (powersetIn V (ZFSet.prod S P))
    (powersetIn V (ZFSet.prod B P))
  have hdef : Definable2 V (fun Y Z ↦ Z = img Y) := by
    have hd : Definable2 V (fun Y Z ↦ ∀ z ∈ V, z ∈ Z ↔
        z ∈ ZFSet.prod B P ∧ ∃ s ∈ S, ∃ p ∈ P, ZFSet.pair s p ∈ Y ∧
          ∃ b ∈ B, ZFSet.pair s b ∈ g ∧ z = ZFSet.pair b p) := by zfdef
    refine hd.of_iff fun ρ hρ ↦ ?_
    have him : img (ρ 0) ∈ V := by
      have hY : ρ 0 ∈ V := hρ 0
      exact sep_mem_of_definable (by zfdef) hBPm
    change _ ↔ ρ 1 = img (ρ 0)
    rw [internal_ext (hρ 1) him]
    refine forall₂_congr fun z _ ↦ iff_congr Iff.rfl ?_
    rw [ZFSet.mem_sep]
  have hinjP : HasInjectionIn V (powersetIn V (ZFSet.prod S P)) (powersetIn V (ZFSet.prod B P)) :=
    ⟨hmap, pairSep_mem hdef hPSP_m hPBP_m,
      ⟨Filling.pairSep_subset, fun Y hY ↦ by
        have him : img Y ∈ powersetIn V (ZFSet.prod B P) :=
          (mem_powersetIn hBPm).mpr ⟨sep_mem_of_definable (by
            have hYm : Y ∈ V := trans hPSP_m hY
            zfdef) hBPm, ZFSet.sep_subset⟩
        exact ⟨img Y, Filling.pair_mem_pairSep.mpr ⟨hY, him, rfl⟩,
          fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩,
      fun Y₁ hY₁ Y₂ hY₂ Z _ h₁ h₂ ↦ by
        have heq : img Y₁ = img Y₂ := (Filling.pair_mem_pairSep.mp h₁).2.2.symm.trans
          (Filling.pair_mem_pairSep.mp h₂).2.2
        have hs₁ := ((mem_powersetIn hSPm).mp hY₁).2
        have hs₂ := ((mem_powersetIn hSPm).mp hY₂).2
        have hstep {A₁ A₂ : ZFSet.{u}} (hA₁ : A₁ ⊆ ZFSet.prod S P) (hA₂ : A₂ ⊆ ZFSet.prod S P)
            (hsub_i : img A₁ ⊆ img A₂) : A₁ ⊆ A₂ := fun z hz ↦ by
          obtain ⟨s, hs, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hA₁ hz)
          obtain ⟨b, hsb, -⟩ := hgfunc.2 s hs
          have hbB := (ZFSet.pair_mem_prod.mp (hgfunc.1 hsb)).2
          have hm : ZFSet.pair b p ∈ img A₂ := hsub_i (ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hbB, hp⟩, s, hs, p, hp, hz, b, hbB, hsb, rfl⟩)
          obtain ⟨-, s', hs', p', _, hz', b', hb', hs'b', hpe⟩ := ZFSet.mem_sep.mp hm
          obtain ⟨hb_eq, hp_eq⟩ := ZFSet.pair_inj.mp hpe
          have hs_eq := hginj s hs s' hs' b hbB hsb (hb_eq.symm ▸ hs'b')
          exact hs_eq ▸ hp_eq ▸ hz'
        exact ZFSet.ext fun z ↦ ⟨fun hz ↦ hstep hs₁ hs₂ (heq ▸ fun _ h ↦ h) hz,
          fun hz ↦ hstep hs₂ hs₁ (heq.symm ▸ fun _ h ↦ h) hz⟩⟩
  obtain ⟨-, κ, hκθ, hκ⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hPowBP
  have hlt : ∃ κ ∈ θ, HasInjectionIn V (powersetIn V (ZFSet.prod S P)) κ :=
    ⟨κ, hκθ, hasInjectionIn_trans hPSP_m (tc_mem hPBP_m) (trans hθM hκθ)
      (hasInjectionIn_trans hPSP_m hPBP_m (tc_mem hPBP_m) hinjP
        (hasInjectionIn_of_subset hPBP_m (subset_tc _))) hκ⟩
  exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hPSP_m hsub hlt

/-- Helper: if `Y ∈ W` and `Y ⊆ B` with `B ∈ H(θ)^W`, then `Y ∈ H(θ)^W`. -/
private theorem subset_in_heredCardLtIn {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ B Y : ZFSet.{u}} (hθ : θ ∈ V) (hcard : IsCardinalIn V θ)
    (hY : Y ∈ V) (hBH : B ∈ heredCardLtIn V θ) (hYB : Y ⊆ B) : Y ∈ heredCardLtIn V θ :=
  subset_mem_heredCardLtIn_of_mem hθ hcard hY hBH hYB

/-- Helper: check all 6 `H(θ)` hypotheses in `M[H]` from `Fits P θ`, `ω₃ ∈ θ`, and
`powersetIn M (ω₁ × P) ∈ H(θ)^M` when `P` is ccc. -/
private theorem hor_HTheta_hyps (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hP_ccc : HasCCC M.carrier P) {θ : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h3θ : alephNatIn M.carrier 3 ∈ θ) (hfits : Fits P θ)
    (hP1P : powersetIn M.carrier (ZFSet.prod (aleph1In M.carrier) P.P) ∈ heredCardLtIn M.carrier θ)
    {H : Set ZFSet.{u}} (hH : IsGeneric P H) :
    let W := (M.extend P hH).carrier
    let : TransitiveModel W := (M.extend P hH).model
    θ ∈ W ∧ IsRegularCardinalIn W θ ∧ ZFSet.omega.{u} ∈ θ ∧ alephNatIn W 3 ∈ θ ∧
      powersetIn W (aleph1In W) ∈ heredCardLtIn W θ ∧
      powersetIn W ZFSet.omega ∈ heredCardLtIn W θ ∧
      powersetIn W rndBinSeqs.{u} ∈ heredCardLtIn W θ ∧
      omegaFunsIn W ∈ heredCardLtIn W θ ∧
      cantorRealsIn W ∈ heredCardLtIn W θ ∧
      rndBinSeqs.{u} ∈ heredCardLtIn W θ := by
  let : TransitiveModel M.carrier := M.model
  let W := (M.extend P hH).carrier
  let : TransitiveModel W := (M.extend P hH).model
  have hω_lt_3 : ZFSet.omega.{u} ∈ alephNatIn M.carrier 3 :=
    (isOrdinal_alephNatIn 3).mem_trans omega_mem_aleph1In
      ((isOrdinal_alephNatIn 3).mem_trans aleph1In_mem_aleph2In
        (mem_cardSuccIn_of_isOrdinal aleph2In_mem isOrdinal_aleph2In))
  have hωθ : ZFSet.omega.{u} ∈ θ := hθReg.1.1.mem_trans hω_lt_3 h3θ
  have hθRegW : IsRegularCardinalIn W θ :=
    isRegularCardinalIn_of_mem_heredCardLtIn M P hθM hθReg hωθ hfits.points hH
  have hsubMW : M.carrier ⊆ W := subset_genericExtension P hH.one_mem
  have h3θW : alephNatIn W 3 ∈ θ := by rw [ccc_alephNatIn_eq M P hP_ccc hH 3]; exact h3θ
  have ha1_eq : aleph1In W = aleph1In M.carrier := ccc_aleph1In_eq M P hP_ccc hH
  have ha1M_H : aleph1In M.carrier ∈ heredCardLtIn M.carrier θ :=
    aleph1In_mem_heredCardLtIn hθM hθReg.1
      (hθReg.1.1.mem_trans aleph1In_mem_aleph2In
        (hθReg.1.1.mem_trans (mem_cardSuccIn_of_isOrdinal aleph2In_mem isOrdinal_aleph2In) h3θ))
  have hωH_M := omega_mem_heredCardLtIn hθM hθReg.1 hωθ
  have hSH_M := finSeqs_mem_heredCardLtIn hθM hθReg hωθ
    (ordinal_mem_heredCardLtIn hθM hθReg.1 (hθReg.1.1.mem_trans (zfNat_mem_omega 2) hωθ))
  have hSH_W := finSeqs_mem_heredCardLtIn (hsubMW hθM) hθRegW hωθ
    (ordinal_mem_heredCardLtIn (hsubMW hθM) hθRegW.1
      (hθRegW.1.1.mem_trans (zfNat_mem_omega 2) hωθ))
  have hP1W : powersetIn W (aleph1In W) ∈ heredCardLtIn W θ := by
    rw [ha1_eq]
    exact powerset_mem_heredCardLtIn_ext M P hθM hθReg hωθ ha1M_H hfits.power hP1P hH
  have hP0P := powerset_prod_mem_heredCardLtIn_of_inj hθM hθReg hωθ omega_mem aleph1In_mem
    P.P_mem hωH_M hfits.points (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In) hP1P
  have hP0W := powerset_mem_heredCardLtIn_ext M P hθM hθReg hωθ hωH_M hfits.power hP0P hH
  have hPω2P := powerset_prod_mem_heredCardLtIn_of_inj hθM hθReg hωθ
    (prod_mem omega_mem omega_mem) aleph1In_mem P.P_mem
    (prod_mem_heredCardLtIn hθM hθReg hωθ hωH_M hωH_M) hfits.points
    (hasInjectionIn_trans (prod_mem omega_mem omega_mem) omega_mem aleph1In_mem
      hasInjectionIn_omega_prod_omega (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
    hP1P
  have hPω2W := powerset_mem_heredCardLtIn_ext M P hθM hθReg hωθ
    (prod_mem_heredCardLtIn hθM hθReg hωθ hωH_M hωH_M) hfits.power hPω2P hH
  have hPSP := powerset_prod_mem_heredCardLtIn_of_inj hθM hθReg hωθ
    rndBinSeqs_mem aleph1In_mem P.P_mem hSH_M hfits.points
    (hasInjectionIn_trans rndBinSeqs_mem omega_mem aleph1In_mem isCountableIn_rndBinSeqs
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) hP1P
  have hPSW := powerset_mem_heredCardLtIn_ext M P hθM hθReg hωθ hSH_M hfits.power hPSP hH
  have hWW : omegaFunsIn W ∈ heredCardLtIn W θ :=
    subset_in_heredCardLtIn (hsubMW hθM) hθRegW.1 omegaFunsIn_mem hPω2W fun f hf ↦
      (mem_powersetIn (prod_mem omega_mem omega_mem)).mpr
        ⟨(mem_omegaFunsIn.mp hf).1, (mem_omegaFunsIn.mp hf).2.1⟩
  have hCW : cantorRealsIn W ∈ heredCardLtIn W θ :=
    subset_in_heredCardLtIn (hsubMW hθM) hθRegW.1 cantorRealsIn_mem hPω2W fun f hf ↦
      (mem_powersetIn (prod_mem omega_mem omega_mem)).mpr
        ⟨(mem_cantorRealsIn.mp hf).1, fun z hz ↦ by
          obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((mem_cantorRealsIn.mp hf).2.1 hz)
          exact ZFSet.pair_mem_prod.mpr
            ⟨hn, (isOrdinal_omega.subset_of_mem (zfNat_mem_omega 2)) hb⟩⟩
  exact ⟨hsubMW hθM, hθRegW, hωθ, h3θW, hP1W, hP0W, hPSW, hWW, hCW, hSH_W⟩

/-- `GoodBookIn` implies `HorProfile` in every `I.poset`-generic extension when `I.poset` is ccc. -/
theorem horProfile_of_goodBookIn {M : CTM.{u}} {f B_e κ : ZFSet.{u}}
    (hgb : GoodBookIn M.carrier f B_e κ)
    {S : System M.carrier κ B_e false} {ho : κ.IsOrdinal}
    (I : (⟨κ, B_e, S, ho⟩ : Plan M.carrier false).Iter f κ)
    (hI_ccc : HasCCC M.carrier I.poset)
    {H : Set ZFSet.{u}} (hH : IsGeneric I.poset H) :
    HorProfile (M.extend I.poset hH).carrier := by
  let : TransitiveModel M.carrier := M.model
  obtain ⟨-, -, -, S', ho', I', θ, hθM, hθReg, h3θ, hfits, hP1P, hforce⟩ := hgb
  have hPeq : I'.poset = I.poset := by congr 1
  rw [hPeq] at hfits hP1P hforce
  obtain ⟨hθW, hθRegW, hωθ, h3θW, hP1W, hP0W, hPSW, hWW, hCW, hSH_W⟩ :=
    hor_HTheta_hyps M I.poset hI_ccc hθM hθReg h3θ hfits hP1P hH
  have hreal := (truth_lemma_heredCardLtIn M I.poset hθM hθReg hωθ hfits.power hH
    horSentence.{u}.not.not (ρ := fun _ ↦ ∅) (fun _ ↦ empty_mem_heredCardLtIn hθM hθReg.1 hωθ)
    (fun _ ↦ isName_empty I.poset.P)).mpr ⟨∅, hH.one_mem, hforce⟩
  have hcomp : val H ∘ (fun _ : ℕ ↦ (∅ : ZFSet.{u})) = (fun _ : ℕ ↦ ∅) := by
    funext _; exact val_empty H
  rw [hcomp] at hreal
  have hreal' : Realize { z | z ∈ heredCardLtIn (M.extend I.poset hH).carrier θ }
      horSentence.{u} (fun _ ↦ ∅) := not_not.mp hreal
  exact (horSentence_HTheta_iff hθW hθRegW h3θW hP1W hP0W hPSW hWW hCW hSH_W).mp hreal'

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
  have htcZM : tc Z ∈ M.carrier := tc_mem hZM
  let μ := cardIn M.carrier (tc Z)
  have hμM : μ ∈ M.carrier := cardIn_mem htcZM
  have hμCard : IsCardinalIn M.carrier μ := isCardinalIn_cardIn htcZM
  have htcZ_inj : HasInjectionIn M.carrier (tc Z) μ := hasInjectionIn_cardIn htcZM
  let θ := cardSuccIn M.carrier μ
  have hθM : θ ∈ M.carrier := cardSuccIn_mem hμM
  have hω_in_tc : ZFSet.omega.{u} ∈ tc Z :=
    isTransitive_tc Z _ (subset_tc Z (ZFSet.mem_insert _ _))
      ((isOrdinal_alephNatIn 3).mem_trans omega_mem_aleph1In
        ((isOrdinal_alephNatIn 3).mem_trans aleph1In_mem_aleph2In
          (mem_cardSuccIn_of_isOrdinal aleph2In_mem isOrdinal_aleph2In)))
  have hμ_inf : HasInjectionIn M.carrier ZFSet.omega.{u} μ :=
    hasInjectionIn_trans omega_mem (tc_mem hZM) hμM
      (hasInjectionIn_of_subset omega_mem fun x hx ↦ isTransitive_tc Z _ hω_in_tc hx) htcZ_inj
  have hμ_ω : ZFSet.omega.{u} ⊆ μ := by
    by_contra hns
    have hlt : μ ∈ ZFSet.omega.{u} := by
      rcases lt_trichotomy μ.rank ZFSet.omega.{u}.rank with h | h | h
      · have := Ordinal.toZFSet_mem_toZFSet_iff.mpr h
        rwa [hμCard.1.toZFSet_rank_eq, isOrdinal_omega.toZFSet_rank_eq] at this
      · have he : μ = ZFSet.omega.{u} := by
          have := congrArg Ordinal.toZFSet h
          rwa [hμCard.1.toZFSet_rank_eq, isOrdinal_omega.toZFSet_rank_eq] at this
        exact (hns (he ▸ fun _ hx ↦ hx)).elim
      · have hmem : ZFSet.omega.{u} ∈ μ := by
          have := Ordinal.toZFSet_mem_toZFSet_iff.mpr h
          rwa [hμCard.1.toZFSet_rank_eq, isOrdinal_omega.toZFSet_rank_eq] at this
        exact (hns (hμCard.1.subset_of_mem hmem)).elim
    obtain ⟨m, hm⟩ := mem_omega_iff.mp hlt
    rw [hm] at hμ_inf hμM
    have hfin : HasInjectionIn M.carrier (zfNat (m + 1)) (zfNat m) :=
      hasInjectionIn_trans (trans omega_mem (zfNat_mem_omega (m + 1))) omega_mem hμM
        (hasInjectionIn_of_subset (trans omega_mem (zfNat_mem_omega (m + 1)))
          (isOrdinal_omega.subset_of_mem (zfNat_mem_omega (m + 1)))) hμ_inf
    obtain ⟨g, -, hgfunc, hginj⟩ := hfin
    have hmem_zf (k : ℕ) : ∀ x, x ∈ zfNat k ↔ ∃ i : Fin k, x = zfNat i.val := fun x ↦ by
      induction k generalizing x with
      | zero => simp [zfNat]
      | succ k ih =>
        change x ∈ insert (zfNat k) (zfNat k) ↔ _
        rw [ZFSet.mem_insert_iff, ih]
        constructor
        · rintro (rfl | ⟨i, rfl⟩)
          · exact ⟨⟨k, Nat.lt_succ_self k⟩, rfl⟩
          · exact ⟨⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, rfl⟩
        · rintro ⟨⟨i, hi⟩, rfl⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | rfl
          · exact .inr ⟨⟨i, h⟩, rfl⟩
          · exact .inl rfl
    have hzf_inj {a b : ℕ} (h : zfNat.{u} a = zfNat.{u} b) : a = b := by
      have hr : (zfNat.{u} a).rank = (zfNat.{u} b).rank := congrArg ZFSet.rank h
      have hrank : ∀ n : ℕ, (zfNat.{u} n).rank = (n : Ordinal.{u}) := fun n ↦ by
        induction n with
        | zero => simp [zfNat]
        | succ n ih =>
          change (insert (zfNat n) (zfNat n)).rank = ((n + 1 : ℕ) : Ordinal.{u})
          rw [ZFSet.rank_insert, ih]; simp [Order.succ_eq_add_one]
      rw [hrank, hrank] at hr
      exact_mod_cast hr
    let φ : Fin (m + 1) → Fin m := fun i ↦
      have hi : zfNat i.val ∈ zfNat (m + 1) := (hmem_zf (m + 1) _).mpr ⟨i, rfl⟩
      let h := hgfunc.2 (zfNat i.val) hi
      ((hmem_zf m _).mp (ZFSet.pair_mem_prod.mp (hgfunc.1 h.choose_spec.1)).2).choose
    have hφ_inj : Function.Injective φ := fun i₁ i₂ he ↦ by
      have hi₁ : zfNat i₁.val ∈ zfNat (m + 1) := (hmem_zf (m + 1) _).mpr ⟨i₁, rfl⟩
      have hi₂ : zfNat i₂.val ∈ zfNat (m + 1) := (hmem_zf (m + 1) _).mpr ⟨i₂, rfl⟩
      have h₁ := (hgfunc.2 _ hi₁).choose_spec.1
      have h₂ := (hgfunc.2 _ hi₂).choose_spec.1
      have hy₁ := ((hmem_zf m _).mp (ZFSet.pair_mem_prod.mp (hgfunc.1 h₁)).2).choose_spec
      have hy₂ := ((hmem_zf m _).mp (ZFSet.pair_mem_prod.mp (hgfunc.1 h₂)).2).choose_spec
      have hye : (hgfunc.2 _ hi₁).choose = (hgfunc.2 _ hi₂).choose :=
        hy₁.trans ((congrArg (fun k : Fin m ↦ zfNat.{u} k.val) he).trans hy₂.symm)
      have hze := hginj _ hi₁ _ hi₂ _ (ZFSet.pair_mem_prod.mp (hgfunc.1 h₁)).2 h₁ (hye ▸ h₂)
      exact Fin.ext (hzf_inj hze)
    have hle := Fintype.card_le_of_injective φ hφ_inj
    simp at hle
  have hθReg : IsRegularCardinalIn M.carrier θ :=
    (isRegularCardinalIn_cardSuccIn hμM hμCard hμ_ω).1
  have hmemZ {x : ZFSet.{u}} (hx : x ∈ Z) : x ∈ heredCardLtIn M.carrier θ := by
    have hxM := trans hZM hx
    refine (mem_heredCardLtIn hθM hθReg.1).mpr ⟨hxM, μ,
      mem_cardSuccIn_of_isOrdinal hμM hμCard.1,
      hasInjectionIn_trans (tc_mem hxM) htcZM hμM
        (hasInjectionIn_of_subset (tc_mem hxM)
          (tc_subset_of_isTransitive (fun y hy ↦ isTransitive_tc Z _ (subset_tc Z hx) hy)
            (isTransitive_tc Z))) htcZ_inj⟩
  have h3θ : alephNatIn M.carrier 3 ∈ θ := by
    by_contra hnot
    have hsub : θ ⊆ alephNatIn M.carrier 3 := by
      intro x hx
      rcases lt_trichotomy x.rank (alephNatIn M.carrier 3).rank with h | h | h
      · have := Ordinal.toZFSet_mem_toZFSet_iff.mpr h
        rwa [((isOrdinal_cardSuccIn hμM).mem hx).toZFSet_rank_eq,
          (isOrdinal_alephNatIn 3).toZFSet_rank_eq] at this
      · have he : x = alephNatIn M.carrier 3 := by
          have := congrArg Ordinal.toZFSet h
          rwa [((isOrdinal_cardSuccIn hμM).mem hx).toZFSet_rank_eq,
            (isOrdinal_alephNatIn 3).toZFSet_rank_eq] at this
        exact (hnot (he ▸ hx)).elim
      · have hmem : alephNatIn M.carrier 3 ∈ x := by
          have := Ordinal.toZFSet_mem_toZFSet_iff.mpr h
          rwa [((isOrdinal_cardSuccIn hμM).mem hx).toZFSet_rank_eq,
            (isOrdinal_alephNatIn 3).toZFSet_rank_eq] at this
        exact (hnot ((isOrdinal_cardSuccIn hμM).mem_trans hmem hx)).elim
    have hinj : HasInjectionIn M.carrier θ μ :=
      hasInjectionIn_trans hθM htcZM hμM
        (hasInjectionIn_trans hθM (alephNatIn_mem 3) htcZM
          (hasInjectionIn_of_subset hθM hsub)
          (hasInjectionIn_of_subset (alephNatIn_mem 3) fun y hy ↦
            isTransitive_tc Z _ (subset_tc Z (ZFSet.mem_insert _ _)) hy)) htcZ_inj
    exact not_hasInjectionIn_cardSuccIn hμM hinj
  have hω_lt_3 : ZFSet.omega.{u} ∈ alephNatIn M.carrier 3 :=
    (isOrdinal_alephNatIn 3).mem_trans omega_mem_aleph1In
      ((isOrdinal_alephNatIn 3).mem_trans aleph1In_mem_aleph2In
        (mem_cardSuccIn_of_isOrdinal aleph2In_mem isOrdinal_aleph2In))
  have ha1θ : aleph1In M.carrier ∈ θ :=
    hθReg.1.1.mem_trans aleph1In_mem_aleph2In
      (hθReg.1.1.mem_trans (mem_cardSuccIn_of_isOrdinal aleph2In_mem isOrdinal_aleph2In) h3θ)
  have hωθ : ZFSet.omega.{u} ∈ θ := hθReg.1.1.mem_trans hω_lt_3 h3θ
  have hfits : Fits I.poset θ :=
    ⟨⟨hθM, hθReg, ha1θ⟩, hmemZ (by simp [Z]), hmemZ (by simp [Z]), hmemZ (by simp [Z])⟩
  have hP1P : powersetIn M.carrier (ZFSet.prod (aleph1In M.carrier) I.poset.P) ∈
      heredCardLtIn M.carrier θ := hmemZ (by simp [Z])
  have hforce : ForcesInHTheta I.poset θ horSentence.{u}.not.not ∅ (fun _ ↦ ∅) := by
    refine ⟨I.poset.one_mem_P, fun q hq _ hnq ↦ ?_⟩
    obtain ⟨H, hH, hqH⟩ := exists_generic M I.poset hq
    obtain ⟨hθW, hθRegW, -, h3θW, hP1W, hP0W, hPSW, hWW, hCW, hSH_W⟩ :=
      hor_HTheta_hyps M I.poset hI_ccc hθM hθReg h3θ hfits hP1P hH
    have hreal : Realize { z | z ∈ heredCardLtIn (M.extend I.poset hH).carrier θ }
        horSentence.{u} (fun _ ↦ ∅) :=
      (horSentence_HTheta_iff hθW hθRegW h3θW hP1W hP0W hPSW hWW hCW hSH_W).mpr (hprof H hH)
    have hcomp : val H ∘ (fun _ : ℕ ↦ (∅ : ZFSet.{u})) = (fun _ : ℕ ↦ ∅) := by
      funext _; exact val_empty H
    obtain ⟨p, hpH, hpF⟩ := (truth_lemma_heredCardLtIn M I.poset hθM hθReg hωθ hfits.power hH
      horSentence.{u} (ρ := fun _ ↦ ∅) (fun _ ↦ empty_mem_heredCardLtIn hθM hθReg.1 hωθ)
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
