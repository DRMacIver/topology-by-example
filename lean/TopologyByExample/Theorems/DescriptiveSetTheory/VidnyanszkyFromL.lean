/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Ambient.Cardinals
public import TopologyByExample.Forcing.Constructible.GCH
public import TopologyByExample.Theorems.DescriptiveSetTheory.KondoUniformization
public import TopologyByExample.Theorems.PolishBiconnectedVL.CoanalyticInduction
import Mathlib.Tactic.TypeStar

/-!
# Vidnyánszky's Coanalytic Induction Principle from `V = L`

This file proves that Gödel's axiom of constructibility (`Satisfies (Set.univ : Set ZFSet.{0}) axL`)
implies `TopologyByExample.VidnyanszkyCoanalyticInduction` (Theorem 1.3 of Zoltán Vidnyánszky,
*Transfinite inductions producing coanalytic sets*, arXiv:1209.4267).

## Proof overview

1. **Coding countable models of `axL` as reals**: a real `c : Cantor` encodes a binary relation
   `relOfReal c i j := c (Nat.pair i j) = true` on `ℕ`. Well-foundedness of `relOfReal c` is
   coanalytic (`Π¹₁`), while extensionality, `RealizeNat (relOfReal c) axL`, and node `0`
   representing `realToZF p` are Borel. By Mostowski collapse and `condensation_set`, every such
   `c` collapses to a countable limit stage `lStage lam` (`ω < lam < ω₁`) containing `realToZF p`.
2. **First-order `<_L` comparison**: using `pureFormula_isLOrderSeq`, a fixed `ZFFormula`
   `ltLFormula` defines `lOrder lam` inside every limit stage `lStage lam`. By
   `lOrder_end_extension`, the nodes of `(ℕ, relOfReal c)` satisfying `isPrevRealNode c n` decode
   precisely to `{q : Cantor | ltL q p}`.
3. **Kondo uniformization**: under `Satisfies Set.univ axL`, every `p : Cantor` lies in `lStage ω₁`
   (by `powersetIn_subset_lStage_cardSucc`) and has a countable model code `c` (by
   `hasInjectionIn_lStage_card`). Kondo's `Π¹₁`-uniformization selects a unique coanalytic model
   code `c(p)` for each `p`, and a unique coanalytic step output `F(A, p, w)` satisfying
   `(A, p, a) ∈ R` with `w` embedded as a linear slice of `a`.
4. **Coanalytic recursion**: defining `a(p) := F(A_p, p, encodeW c(p) A_p)` along the well-order
   `ltL` on `Cantor`, the range `S = range a` is recognized by a `Π¹₁` formula checking that a
   linear slice `(c, A)` of `x` satisfies `(p, c) ∈ C`, is locally consistent with `C` and `Q'` on
   every predecessor node `n`, and satisfies `(A, p, encodeW c A, x) ∈ Q'`.

This file was written by Antigravity (Google DeepMind's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter MeasureTheory TopologicalSpace
open TopologyByExample.Forcing

namespace TopologyByExample.DescriptiveSetTheory

/-! ### Cantor-space homeomorphisms and linear slices -/

/-- Homeomorphism `Cantor × Cantor ≃ₜ Cantor` interleaving even and odd bits. -/
def cantorPairHomeo : Cantor × Cantor ≃ₜ Cantor where
  toFun p n := if n % 2 = 0 then p.1 (n / 2) else p.2 (n / 2)
  invFun z := (fun n ↦ z (2 * n), fun n ↦ z (2 * n + 1))
  left_inv p := by
    ext n
    · have h1 : (2 * n) % 2 = 0 := Nat.mul_mod_right 2 n
      have h2 : (2 * n) / 2 = n := by omega
      simp only [h1, ↓reduceIte, h2]
    · have h1 : (2 * n + 1) % 2 ≠ 0 := by omega
      have h2 : (2 * n + 1) / 2 = n := by omega
      simp only [h1, ↓reduceIte, h2]
  right_inv z := by
    ext n
    by_cases h : n % 2 = 0
    · simp only [h, ↓reduceIte]; congr 1; omega
    · simp only [h, ↓reduceIte]; congr 1; omega
  continuous_toFun := continuous_pi fun n ↦ by
    by_cases h : n % 2 = 0
    · simp only [h, ↓reduceIte]
      exact (continuous_apply (n / 2)).comp continuous_fst
    · simp only [h, ↓reduceIte]
      exact (continuous_apply (n / 2)).comp continuous_snd
  continuous_invFun :=
    (continuous_pi fun n ↦ continuous_apply (2 * n)).prodMk
      (continuous_pi fun n ↦ continuous_apply (2 * n + 1))

/-- Homeomorphism `(ℕ → Bool × Cantor) ≃ₜ Cantor` via `Nat.pair`. -/
def cantorSeqHomeo : (ℕ → Bool × Cantor) ≃ₜ Cantor where
  toFun A n :=
    let p := Nat.unpair n
    if p.2 = 0 then (A p.1).1 else (A p.1).2 (p.2 - 1)
  invFun z i := (z (Nat.pair i 0), fun j ↦ z (Nat.pair i (j + 1)))
  left_inv A := by
    ext i
    · simp only [Nat.unpair_pair, ↓reduceIte]
    · simp only [Nat.unpair_pair, Nat.add_eq_zero_iff, one_ne_zero, and_false, ↓reduceIte,
        add_tsub_cancel_right]
  right_inv z := by
    ext n
    dsimp only
    by_cases h : (Nat.unpair n).2 = 0
    · simp only [h, ↓reduceIte]
      have hp : Nat.pair (Nat.unpair n).1 0 = n := by
        simpa only [h] using Nat.pair_unpair n
      rw [hp]
    · simp only [h, ↓reduceIte]
      have hsucc : (Nat.unpair n).2 - 1 + 1 = (Nat.unpair n).2 :=
        Nat.sub_add_cancel (Nat.pos_of_ne_zero h)
      rw [hsucc, Nat.pair_unpair]
  continuous_toFun := continuous_pi fun n ↦ by
    dsimp only
    by_cases h : (Nat.unpair n).2 = 0
    · simp only [h, ↓reduceIte]
      exact continuous_fst.comp (continuous_apply (Nat.unpair n).1)
    · simp only [h, ↓reduceIte]
      exact (continuous_apply ((Nat.unpair n).2 - 1)).comp
        (continuous_snd.comp (continuous_apply (Nat.unpair n).1))
  continuous_invFun := continuous_pi fun i ↦
    (continuous_apply (Nat.pair i 0)).prodMk
      (continuous_pi fun j ↦ continuous_apply (Nat.pair i (j + 1)))

/-- Homeomorphism `Cantor × (ℕ → Bool × Cantor) ≃ₜ Cantor`. -/
def cantorStateHomeo : Cantor × (ℕ → Bool × Cantor) ≃ₜ Cantor :=
  ((Homeomorph.refl Cantor).prodCongr cantorSeqHomeo).trans cantorPairHomeo

/-- Homeomorphism `((ℕ → Bool × Cantor) × Cantor × Cantor) ≃ₜ Cantor`. -/
def cantorInputHomeo : ((ℕ → Bool × Cantor) × Cantor × Cantor) ≃ₜ Cantor :=
  (cantorSeqHomeo.prodCongr cantorPairHomeo).trans cantorPairHomeo

/-- Linear slice `n ↦ x (k * n + m)` of a real `x : Cantor`. -/
def linearSlice (k m : ℕ) (x : Cantor) : Cantor :=
  fun n ↦ x (k * n + m)

theorem continuous_linearSlice (k m : ℕ) : Continuous (linearSlice k m) :=
  continuous_pi fun n ↦ continuous_apply (k * n + m)

private theorem polishSpace_cantor_local : PolishSpace Cantor := by
  have : IsCompletelyMetrizableSpace Bool := inferInstance
  have : IsCompletelyMetrizableSpace Cantor := inferInstance
  have : SecondCountableTopology Cantor := inferInstance
  exact {}

private theorem polishSpace_cantorSeq_local : PolishSpace (ℕ → Bool × Cantor) := by
  have := polishSpace_cantor_local
  exact cantorSeqHomeo.isClosedEmbedding.polishSpace

private theorem polishSpace_cantor2_local : PolishSpace (Cantor × Cantor) := by
  have := polishSpace_cantor_local
  exact cantorPairHomeo.isClosedEmbedding.polishSpace

/-! ### Encoding reals as subsets of `ZFSet.omega` -/

/-- Encode a real `x : Cantor` as a subset of `ZFSet.omega.{0}`. -/
def realToZF (x : Cantor) : ZFSet.{0} :=
  ZFSet.sep (fun z ↦ ∃ n : ℕ, z = zfNat.{0} n ∧ x n = true) ZFSet.omega.{0}

theorem realToZF_subset_omega (x : Cantor) : realToZF x ⊆ ZFSet.omega.{0} :=
  ZFSet.sep_subset

theorem zfNat_mem_realToZF_iff (x : Cantor) (n : ℕ) :
    zfNat.{0} n ∈ realToZF x ↔ x n = true := by
  rw [realToZF, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, m, hm, hxm⟩
    have hnm : n = m := zfNat_injective hm
    exact hnm ▸ hxm
  · intro hx
    exact ⟨zfNat_mem_omega n, n, rfl, hx⟩

theorem realToZF_injective : Function.Injective realToZF := by
  intro x y hxy
  ext n
  have h1 := zfNat_mem_realToZF_iff x n
  have h2 := zfNat_mem_realToZF_iff y n
  rw [hxy] at h1
  cases hx : x n <;> cases hy : y n <;> simp_all

/-- Decode a subset of `ZFSet.omega.{0}` back to a real `Cantor`. -/
def zfToReal (s : ZFSet.{0}) : Cantor :=
  fun n ↦ @decide (zfNat.{0} n ∈ s) (Classical.propDecidable _)

theorem zfToReal_realToZF (x : Cantor) : zfToReal (realToZF x) = x := by
  ext n
  simp only [zfToReal, zfNat_mem_realToZF_iff, Bool.decide_eq_true]

theorem realToZF_zfToReal {s : ZFSet.{0}} (hs : s ⊆ ZFSet.omega.{0}) :
    realToZF (zfToReal s) = s := by
  ext z
  rw [realToZF, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, n, rfl, h⟩
    simpa only [zfToReal, decide_eq_true_eq] using h
  · intro hz
    have hzw : z ∈ ZFSet.omega.{0} := hs hz
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hzw
    exact ⟨hzw, n, rfl, by simpa [zfToReal] using hz⟩

/-! ### First-order formula `ltLFormula` defining `lOrder` inside limit stages `lStage lam` -/

/-- Every element of `lStage δ` has rank strictly below `δ`. -/
private theorem rank_lt_of_mem_lStage (δ : Ordinal.{0}) :
    ∀ x ∈ lStage δ, x.rank < δ := by
  refine WellFounded.induction
    (C := fun δ : Ordinal.{0} ↦ ∀ x ∈ lStage δ, x.rank < δ)
    (wellFounded_lt (α := Ordinal.{0})) δ fun δ ih x hx ↦ ?_
  by_cases h0 : δ = 0
  · subst h0
    rw [lStage_zero] at hx
    exact (ZFSet.notMem_empty _ hx).elim
  · by_cases hS : ∃ γ, δ = Order.succ γ
    · obtain ⟨γ, rfl⟩ := hS
      rw [lStage_succ] at hx
      have hsub : x ⊆ lStage γ := (mem_defPowerset.mp hx).1
      have hle : x.rank ≤ γ := by
        rw [ZFSet.rank_le_iff]
        intro y hy
        exact ih γ (Order.lt_succ γ) y (hsub hy)
      exact Order.lt_succ_of_le hle
    · have hns : ∀ γ, δ ≠ Order.succ γ := fun γ h ↦ hS ⟨γ, h⟩
      obtain ⟨β, hβ, hxβ⟩ := (mem_lStage_limit h0 hns).mp hx
      exact lt_trans (ih β hβ x hxβ) hβ

/-- Semantic predicate defining `ZFSet.pair (ρ 0) (ρ 1) ∈ lOrder` inside a transitive class `T`. -/
def LtLProp (T : Set ZFSet.{0}) (ρ : ℕ → ZFSet.{0}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega.{0} ∧
  ∃ C ∈ T, IsCodedFormulas T w C ∧
  ∃ D ∈ T, IsFormDepth w C D ∧
  ∃ O ∈ T, IsFormOrder w C D O ∧
  ∃ α ∈ T, ∃ L ∈ T, IsLOrderSeq T w C O α L ∧
  ∃ X Y, ZFSet.pair α (ZFSet.pair X Y) ∈ L ∧ ZFSet.pair (ρ 0) (ρ 1) ∈ Y

/-- `LtLProp` is expressible by a pure first-order `ZFFormula`. -/
theorem pureFormula_ltLProp : PureFormula LtLProp := by
  have hMemY : PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦
      ∃ X Y, ZFSet.pair (ρ 1) (ZFSet.pair X Y) ∈ ρ 0 ∧ ZFSet.pair (ρ 6) (ρ 7) ∈ Y) :=
    (PureDelta0.bex_pair_mem 0
      ((PureDelta0.eq 1 3).and (PureDelta0.bex_pair 0 (PureDelta0.pair_mem 10 11 0)))).of_iff
      fun ρ ↦
        ⟨fun ⟨a, P, hP, hα, X, Y, hXY, hxy⟩ ↦ by
          simp only [envCons_zero, envCons_succ] at hα hXY hxy
          rw [hα, hXY] at hP
          exact ⟨X, Y, hP, hxy⟩,
         fun ⟨X, Y, hXY, hxy⟩ ↦ ⟨ρ 1, ZFSet.pair X Y, hXY, rfl, X, Y, rfl, hxy⟩⟩
  have hInner : PureFormula (fun T ρ ↦
      ∃ α ∈ T, ∃ L ∈ T, IsLOrderSeq T (ρ 3) (ρ 2) (ρ 0) α L ∧
        ∃ X Y, ZFSet.pair α (ZFSet.pair X Y) ∈ L ∧ ZFSet.pair (ρ 4) (ρ 5) ∈ Y) :=
    PureFormula.ex (PureFormula.ex
      ((pureFormula_isLOrderSeq 5 4 2 1 0).and hMemY.toPureFormula))
  exact (PureFormula.ex ((PureDelta0.isOmega 0).toPureFormula.and
    (PureFormula.ex ((pureFormula_isCodedFormulas 1 0).and
      (PureFormula.ex ((pureDelta0_isFormDepth 2 1 0).toPureFormula.and
        (PureFormula.ex ((pureDelta0_isFormOrder 3 2 1 0).toPureFormula.and hInner)))))))).of_iff
    fun _ _ _ _ ↦ Iff.rfl

/-- Fixed first-order `ZFFormula` defining `x <_L y` (in free variables `0` and `1`) inside any
limit stage `lStage lam` with `Ordinal.omega0 < lam`. -/
def ltLFormula : ZFFormula :=
  pureFormula_ltLProp.exists_formula.choose

private theorem realize_ltLFormula_iff {T : Set ZFSet.{0}} (hT : IsTransitiveClass T)
    {ρ : ℕ → ZFSet.{0}} (hρ : ∀ i, ρ i ∈ T) :
    Realize T ltLFormula ρ ↔ LtLProp T ρ :=
  pureFormula_ltLProp.exists_formula.choose_spec T hT ρ hρ

/-- Inside any limit stage `lStage lam` (`ω < lam`), `ltLFormula` defines `lOrder lam`. -/
theorem realize_ltLFormula_lStage_limit {lam : Ordinal.{0}}
    (hLim : Order.IsSuccLimit lam) (hOm : Ordinal.omega0.{0} < lam)
    {ρ : ℕ → ZFSet.{0}} (hρ : ∀ i, ρ i ∈ lStage lam) :
    Realize {z | z ∈ lStage lam} ltLFormula ρ ↔ ZFSet.pair (ρ 0) (ρ 1) ∈ lOrder lam := by
  have h0 : lam ≠ 0 := ne_of_gt (lt_trans Ordinal.omega0_pos hOm)
  have hns : ∀ β, lam ≠ Order.succ β :=
    fun β h ↦ hLim.isSuccPrelimit β (h ▸ Order.covBy_succ β)
  have hT : IsTransitiveClass {z : ZFSet.{0} | z ∈ lStage lam} :=
    fun _ _ ha hb ↦ isTransitive_lStage lam _ ha hb
  have hAx : SatisfiesAxLProp {z : ZFSet.{0} | z ∈ lStage lam} :=
    satisfiesAxLProp_lStage_limit hOm hns
  have hPair' : ∀ a ∈ lStage lam, ∀ b ∈ lStage lam, ({a, b} : ZFSet.{0}) ∈ lStage lam :=
    fun a ha b hb ↦ by obtain ⟨u, hu, rfl⟩ := hAx.1 a ha b hb; exact hu
  have hUn' : ∀ a ∈ lStage lam, ZFSet.sUnion a ∈ lStage lam :=
    fun a ha ↦ by obtain ⟨u, hu, rfl⟩ := hAx.2.1 a ha; exact hu
  rw [realize_ltLFormula_iff hT hρ]
  constructor
  · rintro ⟨w, hwT, rfl, C, _, hIsC, D, _, hIsD, O, _, hIsO, α, hαT, L, _, hIsL, X, Y, hXY, hxy⟩
    have hCEq : C = codedFormulas.{0} := (isCodedFormulas_iff hT hwT hPair' hUn').mp hIsC
    subst hCEq
    have hDEq : D = formDepth.{0} := isFormDepth_iff.mp hIsD
    subst hDEq
    have hOEq : O = formOrder.{0} := isFormOrder_iff.mp hIsO
    subst hOEq
    have hOrd := hIsL.1
    rw [← hOrd.toZFSet_rank_eq] at hαT hIsL hXY
    have hLeq : L = lOrderSeq α.rank := isLOrderSeq_eq hIsL
    subst hLeq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq le_rfl).mp hXY)
    have hlt : α.rank < lam := by
      have hrk := rank_lt_of_mem_lStage lam α.rank.toZFSet hαT
      simpa only [gt_iff_lt, Ordinal.rank_toZFSet] using hrk
    exact (lOrder_end_extension hlt).1 _ hxy
  · intro hmem
    obtain ⟨α, hαlt, hxyα⟩ := (mem_lOrder_limit h0 hns).mp hmem
    have hαT : α.toZFSet ∈ lStage lam := toZFSet_mem_lStage_of_lt hαlt
    obtain ⟨_, _, w, hwT, rfl, C, hCT, hIsC, D, hDT, hIsD, O, hOT, hIsO,
      _, _, _, _, hSeqEx, _⟩ := hAx
    have hCEq : C = codedFormulas.{0} := (isCodedFormulas_iff hT hwT hPair' hUn').mp hIsC
    subst hCEq
    have hDEq : D = formDepth.{0} := isFormDepth_iff.mp hIsD
    subst hDEq
    have hOEq : O = formOrder.{0} := isFormOrder_iff.mp hIsO
    subst hOEq
    obtain ⟨L, hLT, hIsL⟩ := hSeqEx α.toZFSet hαT (ZFSet.isOrdinal_toZFSet α)
    have hLeq : L = lOrderSeq α := isLOrderSeq_eq hIsL
    subst hLeq
    exact ⟨ZFSet.omega.{0}, hwT, rfl, codedFormulas.{0}, hCT, hIsC, formDepth.{0}, hDT, hIsD,
      formOrder.{0}, hOT, hIsO, α.toZFSet, hαT, lOrderSeq α, hLT, hIsL,
      lStage α, lOrder α, (pair_mem_lOrderSeq le_rfl).mpr rfl, hxyα⟩

/-! ### Countable models `(ℕ, E)` encoded by reals in `Cantor` -/

/-- Binary relation on `ℕ` encoded by `c : Cantor`. -/
def relOfReal (c : Cantor) (i j : ℕ) : Prop :=
  c (Nat.pair i j) = true

/-- Environment cons on `ℕ → ℕ`. -/
def natEnvCons (a : ℕ) (ρ : ℕ → ℕ) : ℕ → ℕ
  | 0 => a
  | n + 1 => ρ n

/-- Satisfaction of a `ZFFormula` in `(ℕ, E)`. -/
def RealizeNat (E : ℕ → ℕ → Prop) : ZFFormula → (ℕ → ℕ) → Prop
  | .mem i j, ρ => E (ρ i) (ρ j)
  | .eq i j, ρ => ρ i = ρ j
  | .not φ, ρ => ¬ RealizeNat E φ ρ
  | .and φ ψ, ρ => RealizeNat E φ ρ ∧ RealizeNat E ψ ρ
  | .ex φ, ρ => ∃ x : ℕ, RealizeNat E φ (natEnvCons x ρ)

private theorem isOpen_relOfReal (i j : ℕ) : IsOpen {c : Cantor | relOfReal c i j} := by
  change IsOpen ((fun c : Cantor ↦ c (Nat.pair i j)) ⁻¹' ({true} : Set Bool))
  exact (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (Nat.pair i j))

theorem measurableSet_realizeNat (φ : ZFFormula) :
    ∀ ρ : ℕ → ℕ, MeasurableSet {c : Cantor | RealizeNat (relOfReal c) φ ρ} := by
  induction φ with
  | mem i j =>
    intro ρ
    exact (isOpen_relOfReal (ρ i) (ρ j)).measurableSet
  | eq i j =>
    intro ρ
    by_cases h : ρ i = ρ j
    · simp only [RealizeNat, h, ofPred_true, MeasurableSet.univ]
    · simp only [RealizeNat, h, ofPred_false, MeasurableSet.empty]
  | not φ ih =>
    intro ρ
    exact (ih ρ).compl
  | and φ ψ ih1 ih2 =>
    intro ρ
    exact (ih1 ρ).inter (ih2 ρ)
  | ex φ ih =>
    intro ρ
    have heq : {c : Cantor | RealizeNat (relOfReal c) (.ex φ) ρ} =
        ⋃ x : ℕ, {c : Cantor | RealizeNat (relOfReal c) φ (natEnvCons x ρ)} := by
      ext c; simp only [RealizeNat, mem_ofPred_eq, mem_iUnion]
    rw [heq]
    exact MeasurableSet.iUnion fun x : ℕ ↦ ih (natEnvCons x ρ)

theorem realizeNat_iff_realize {E : ℕ → ℕ → Prop} {π : ℕ → ZFSet.{0}}
    (hinj : Function.Injective π) (hmem : ∀ i j, π i ∈ π j ↔ E i j) :
    ∀ (φ : ZFFormula) (ρ : ℕ → ℕ),
      RealizeNat E φ ρ ↔ Realize (range π) φ (π ∘ ρ) := by
  intro φ
  induction φ with
  | mem i j =>
    intro ρ
    simp only [RealizeNat, Realize, Function.comp_apply, hmem]
  | eq i j =>
    intro ρ
    simp only [RealizeNat, Realize, Function.comp_apply, hinj.eq_iff]
  | not φ ih =>
    intro ρ
    simp only [RealizeNat, ih, Realize]
  | and φ ψ ih1 ih2 =>
    intro ρ
    simp only [RealizeNat, ih1, ih2, Realize]
  | ex φ ih =>
    intro ρ
    simp only [RealizeNat, Realize, mem_range]
    constructor
    · rintro ⟨x, hx⟩
      refine ⟨π x, ⟨x, rfl⟩, ?_⟩
      have hcomp : envCons (π x) (π ∘ ρ) = π ∘ natEnvCons x ρ := by
        funext i; cases i <;> rfl
      rw [hcomp]
      exact (ih (natEnvCons x ρ)).mp hx
    · rintro ⟨_, ⟨x, rfl⟩, hx⟩
      refine ⟨x, (ih (natEnvCons x ρ)).mpr ?_⟩
      have hcomp : envCons (π x) (π ∘ ρ) = π ∘ natEnvCons x ρ := by
        funext i; cases i <;> rfl
      rw [← hcomp]
      exact hx

/-- Mostowski collapse of a well-founded binary relation `E` on `ℕ`. -/
def collapseNat (E : ℕ → ℕ → Prop) (hWF : WellFounded E) : ℕ → ZFSet.{0} :=
  hWF.fix fun j rec ↦ ZFSet.range fun i : {i : ℕ // E i j} ↦ rec i.val i.property

theorem mem_collapseNat {E : ℕ → ℕ → Prop} (hWF : WellFounded E) (j : ℕ) (z : ZFSet.{0}) :
    z ∈ collapseNat E hWF j ↔ ∃ i : ℕ, E i j ∧ collapseNat E hWF i = z := by
  rw [collapseNat, WellFounded.fix_eq, ZFSet.mem_range]
  exact ⟨fun ⟨⟨i, hi⟩, h⟩ ↦ ⟨i, hi, h⟩, fun ⟨i, hi, h⟩ ↦ ⟨⟨i, hi⟩, h⟩⟩

theorem collapseNat_injective {E : ℕ → ℕ → Prop} (hWF : WellFounded E)
    (hExt : ∀ i j, (∀ u, E u i ↔ E u j) → i = j) :
    Function.Injective (collapseNat E hWF) := by
  intro i
  induction i using hWF.induction with
  | h i ih =>
    intro j hij
    refine hExt i j fun u ↦ ⟨fun hui ↦ ?_, fun huj ↦ ?_⟩
    · have hmem : collapseNat E hWF u ∈ collapseNat E hWF j :=
        hij ▸ (mem_collapseNat hWF i _).mpr ⟨u, hui, rfl⟩
      obtain ⟨v, hvj, hv⟩ := (mem_collapseNat hWF j _).mp hmem
      have huv : u = v := ih u hui hv.symm
      exact huv ▸ hvj
    · have hmem : collapseNat E hWF u ∈ collapseNat E hWF i :=
        hij.symm ▸ (mem_collapseNat hWF j _).mpr ⟨u, huj, rfl⟩
      obtain ⟨v, hvi, hv⟩ := (mem_collapseNat hWF i _).mp hmem
      have hvu : v = u := ih v hvi hv
      exact hvu ▸ hvi

theorem collapseNat_mem_iff {E : ℕ → ℕ → Prop} (hWF : WellFounded E)
    (hExt : ∀ i j, (∀ u, E u i ↔ E u j) → i = j) (i j : ℕ) :
    collapseNat E hWF i ∈ collapseNat E hWF j ↔ E i j := by
  rw [mem_collapseNat]
  exact ⟨fun ⟨k, hkj, hk⟩ ↦ (collapseNat_injective hWF hExt hk) ▸ hkj,
    fun hij ↦ ⟨i, hij, rfl⟩⟩

/-- The transitive `ZFSet` image of `collapseNat E hWF`. -/
def collapseSet (E : ℕ → ℕ → Prop) (hWF : WellFounded E) : ZFSet.{0} :=
  ZFSet.range (collapseNat E hWF)

theorem isTransitive_collapseSet {E : ℕ → ℕ → Prop} (hWF : WellFounded E) :
    ZFSet.IsTransitive (collapseSet E hWF) := by
  intro x hx y hy
  rw [collapseSet, ZFSet.mem_range] at hx ⊢
  obtain ⟨j, rfl⟩ := hx
  obtain ⟨i, _, rfl⟩ := (mem_collapseNat hWF j y).mp hy
  exact ⟨i, rfl⟩

/-- First-order predicate saying node `u` represents `zfNat n` inside `(ℕ, E)`. -/
def natNode (E : ℕ → ℕ → Prop) : ℕ → ℕ → Prop
  | 0, u => ∀ v : ℕ, ¬ E v u
  | n + 1, u => ∃ w : ℕ, natNode E n w ∧ ∀ v : ℕ, E v u ↔ E v w ∨ v = w

theorem measurableSet_natNode (n : ℕ) :
    ∀ u : ℕ, MeasurableSet {c : Cantor | natNode (relOfReal c) n u} := by
  induction n with
  | zero =>
    intro u
    have heq : {c : Cantor | natNode (relOfReal c) 0 u} =
        ⋂ v : ℕ, {c : Cantor | relOfReal c v u}ᶜ := by
      ext c; simp only [natNode, mem_ofPred_eq, mem_iInter, mem_compl_iff]
    rw [heq]
    exact MeasurableSet.iInter fun v : ℕ ↦ (isOpen_relOfReal v u).measurableSet.compl
  | succ n ih =>
    intro u
    have heq0 : {c : Cantor | natNode (relOfReal c) (n + 1) u} =
        ⋃ w : ℕ, ({c | natNode (relOfReal c) n w} ∩
          ⋂ v : ℕ, {c : Cantor | relOfReal c v u ↔ relOfReal c v w ∨ v = w}) := by
      ext c; simp only [natNode, mem_ofPred_eq, mem_iUnion, mem_inter_iff, mem_iInter]
    rw [heq0]
    refine MeasurableSet.iUnion fun w : ℕ ↦ (ih w).inter (MeasurableSet.iInter fun v : ℕ ↦ ?_)
    have h1 : MeasurableSet {c : Cantor | relOfReal c v u} := (isOpen_relOfReal v u).measurableSet
    have h2 : MeasurableSet {c : Cantor | relOfReal c v w ∨ v = w} := by
      by_cases hv : v = w
      · simp only [hv, or_true, ofPred_true, MeasurableSet.univ]
      · simpa only [hv, or_false,
          measurableSet_setOfPred] using (isOpen_relOfReal v w).measurableSet
    have heq : {c : Cantor | relOfReal c v u ↔ relOfReal c v w ∨ v = w} =
        ({c | relOfReal c v u} ∩ {c | relOfReal c v w ∨ v = w}) ∪
        ({c | relOfReal c v u}ᶜ ∩ {c | relOfReal c v w ∨ v = w}ᶜ) := by
      ext c; simp only [iff_iff_and_or_not_and_not, not_or, mem_ofPred_eq, mem_union,
          mem_inter_iff, mem_compl_iff]
    rw [heq]
    exact (h1.inter h2).union (h1.compl.inter h2.compl)

theorem natNode_iff_collapseNat {E : ℕ → ℕ → Prop} (hWF : WellFounded E)
    (hExt : ∀ i j, (∀ u, E u i ↔ E u j) → i = j) :
    ∀ (n u : ℕ), natNode E n u ↔ collapseNat E hWF u = zfNat.{0} n := by
  intro n
  induction n with
  | zero =>
    intro u
    simp only [natNode, zfNat]
    constructor
    · intro h
      ext z
      rw [mem_collapseNat]
      simp only [ZFSet.notMem_empty, iff_false, not_exists, not_and]
      intro i hi _; exact h i hi
    · intro h v hv
      have hmem : collapseNat E hWF v ∈ (∅ : ZFSet.{0}) :=
        h ▸ (collapseNat_mem_iff hWF hExt v u).mpr hv
      exact ZFSet.notMem_empty _ hmem
  | succ n ih =>
    intro u
    simp only [natNode, zfNat]
    constructor
    · rintro ⟨w, hw, hvu⟩
      have hweq : collapseNat E hWF w = zfNat.{0} n := (ih w).mp hw
      ext z
      rw [mem_collapseNat, ZFSet.mem_insert_iff]
      constructor
      · rintro ⟨v, hvu', rfl⟩
        rcases (hvu v).mp hvu' with hvw | rfl
        · exact Or.inr (hweq ▸ (collapseNat_mem_iff hWF hExt v w).mpr hvw)
        · exact Or.inl hweq
      · rintro (rfl | hz)
        · exact ⟨w, (hvu w).mpr (Or.inr rfl), hweq⟩
        · rw [← hweq, mem_collapseNat] at hz
          obtain ⟨v, hvw, rfl⟩ := hz
          exact ⟨v, (hvu v).mpr (Or.inl hvw), rfl⟩
    · intro hu
      have hwmem : zfNat.{0} n ∈ collapseNat E hWF u :=
        hu ▸ ZFSet.mem_insert (zfNat.{0} n) (zfNat.{0} n)
      obtain ⟨w, _, hweq⟩ := (mem_collapseNat hWF u _).mp hwmem
      refine ⟨w, (ih w).mpr hweq, fun v ↦ ?_⟩
      rw [← collapseNat_mem_iff hWF hExt v u, ← collapseNat_mem_iff hWF hExt v w,
        hu, ZFSet.mem_insert_iff, ← hweq, (collapseNat_injective hWF hExt).eq_iff]
      exact or_comm

/-- Predicate saying node `n` in `(ℕ, E)` has only finite-ordinal members (i.e. codes a real). -/
def isRealNode (E : ℕ → ℕ → Prop) (n : ℕ) : Prop :=
  ∀ u : ℕ, E u n → ∃ t : ℕ, natNode E t u

theorem measurableSet_isRealNode (n : ℕ) :
    MeasurableSet {c : Cantor | isRealNode (relOfReal c) n} := by
  have heq0 : {c : Cantor | isRealNode (relOfReal c) n} =
      ⋂ u : ℕ, {c : Cantor | relOfReal c u n → ∃ t : ℕ, natNode (relOfReal c) t u} := by
    ext c; simp only [mem_iInter, mem_ofPred_eq, isRealNode]
  rw [heq0]
  refine MeasurableSet.iInter fun u : ℕ ↦ ?_
  have heq : {c : Cantor | relOfReal c u n → ∃ t : ℕ, natNode (relOfReal c) t u} =
      {c | relOfReal c u n}ᶜ ∪ ⋃ t : ℕ, {c | natNode (relOfReal c) t u} := by
    ext c; simp only [imp_iff_not_or, mem_ofPred_eq, mem_union, mem_compl_iff, mem_iUnion]
  rw [heq]
  exact (isOpen_relOfReal u n).measurableSet.compl.union
    (MeasurableSet.iUnion fun t : ℕ ↦ measurableSet_natNode t u)

/-- Borel decoding of the real represented by node `n` in `(ℕ, relOfReal c)`. -/
def decodeNodeReal (c : Cantor) (n : ℕ) : Cantor :=
  fun t ↦ @decide (∃ u : ℕ, natNode (relOfReal c) t u ∧ relOfReal c u n) (Classical.propDecidable _)

theorem measurable_decodeNodeReal (n : ℕ) : Measurable (fun c : Cantor ↦ decodeNodeReal c n) := by
  refine measurable_pi_iff.mpr fun t ↦ ?_
  have ht : MeasurableSet {c : Cantor | decodeNodeReal c n t = true} := by
    have heq : {c : Cantor | decodeNodeReal c n t = true} =
        ⋃ u : ℕ, ({c | natNode (relOfReal c) t u} ∩ {c | relOfReal c u n}) := by
      ext c; simp only [decodeNodeReal, decide_eq_true_eq, mem_ofPred_eq, mem_iUnion, mem_inter_iff]
    rw [heq]
    exact MeasurableSet.iUnion fun u : ℕ ↦
      (measurableSet_natNode t u).inter (isOpen_relOfReal u n).measurableSet
  intro s _
  classical
  have hpre : (fun c : Cantor ↦ decodeNodeReal c n t) ⁻¹' s =
      (if false ∈ s then {c : Cantor | decodeNodeReal c n t = true}ᶜ else ∅) ∪
      (if true ∈ s then {c : Cantor | decodeNodeReal c n t = true} else ∅) := by
    ext c
    cases h : decodeNodeReal c n t <;> simp [h]
  rw [hpre]
  have hf :
      MeasurableSet (if false ∈ s then {c : Cantor | decodeNodeReal c n t = true}ᶜ else ∅) := by
    split_ifs
    · exact ht.compl
    · exact MeasurableSet.empty
  have htr :
      MeasurableSet (if true ∈ s then {c : Cantor | decodeNodeReal c n t = true} else ∅) := by
    split_ifs
    · exact ht
    · exact MeasurableSet.empty
  exact hf.union htr

/-- Predicate saying node `n` codes a real `<_L`-below node `0` inside `(ℕ, relOfReal c)`. -/
def isPrevRealNode (c : Cantor) (n : ℕ) : Prop :=
  isRealNode (relOfReal c) n ∧
    RealizeNat (relOfReal c) ltLFormula (natEnvCons n (natEnvCons 0 (fun _ ↦ 0)))

theorem measurableSet_isPrevRealNode (n : ℕ) :
    MeasurableSet {c : Cantor | isPrevRealNode c n} :=
  (measurableSet_isRealNode n).inter
    (measurableSet_realizeNat ltLFormula (natEnvCons n (natEnvCons 0 (fun _ ↦ 0))))

/-- Coanalyticity of `{c : Cantor | WellFounded (relOfReal c)}`. -/
theorem coanalytic_wellFounded_relOfReal :
    AnalyticSet {c : Cantor | WellFounded (relOfReal c)}ᶜ := by
  have : PolishSpace (Cantor × (ℕ → ℕ)) := by
    have := polishSpace_cantor_local
    have : IsCompletelyMetrizableSpace (ℕ → ℕ) := inferInstance
    have : IsCompletelyMetrizableSpace (Cantor × (ℕ → ℕ)) := inferInstance
    have : SecondCountableTopology (Cantor × (ℕ → ℕ)) := inferInstance
    exact {}
  let D : Set (Cantor × (ℕ → ℕ)) :=
    ⋂ n : ℕ, {p : Cantor × (ℕ → ℕ) | relOfReal p.1 (p.2 (n + 1)) (p.2 n)}
  have hD_meas : MeasurableSet D := by
    refine MeasurableSet.iInter fun n : ℕ ↦ ?_
    have heq : {p : Cantor × (ℕ → ℕ) | relOfReal p.1 (p.2 (n + 1)) (p.2 n)} =
        ⋃ i : ℕ, ⋃ j : ℕ,
          ({p : Cantor × (ℕ → ℕ) | p.2 (n + 1) = i} ∩
           {p : Cantor × (ℕ → ℕ) | p.2 n = j} ∩
           {p : Cantor × (ℕ → ℕ) | relOfReal p.1 i j}) := by
      ext ⟨c, g⟩
      simp only [mem_ofPred_eq, mem_iUnion, mem_inter_iff]
      exact ⟨fun h ↦ ⟨g (n + 1), g n, ⟨rfl, rfl⟩, h⟩,
        fun ⟨i, j, ⟨h1, h2⟩, h⟩ ↦ h1 ▸ h2 ▸ h⟩
    rw [heq]
    refine MeasurableSet.iUnion fun i : ℕ ↦ MeasurableSet.iUnion fun j : ℕ ↦ ?_
    have h1 : MeasurableSet {p : Cantor × (ℕ → ℕ) | p.2 (n + 1) = i} := by
      change MeasurableSet ((fun p : Cantor × (ℕ → ℕ) ↦ p.2 (n + 1)) ⁻¹' ({i} : Set ℕ))
      exact ((isOpen_discrete ({i} : Set ℕ)).preimage
        ((continuous_apply (n + 1)).comp continuous_snd)).measurableSet
    have h2 : MeasurableSet {p : Cantor × (ℕ → ℕ) | p.2 n = j} := by
      change MeasurableSet ((fun p : Cantor × (ℕ → ℕ) ↦ p.2 n) ⁻¹' ({j} : Set ℕ))
      exact ((isOpen_discrete ({j} : Set ℕ)).preimage
        ((continuous_apply n).comp continuous_snd)).measurableSet
    have h3 : MeasurableSet {p : Cantor × (ℕ → ℕ) | relOfReal p.1 i j} :=
      ((isOpen_relOfReal i j).preimage continuous_fst).measurableSet
    exact (h1.inter h2).inter h3
  have himg : Prod.fst '' D = {c : Cantor | WellFounded (relOfReal c)}ᶜ := by
    ext c
    simp only [mem_image, mem_compl_iff, mem_ofPred_eq, Prod.exists, D, mem_iInter]
    constructor
    · rintro ⟨_, g, hg, rfl⟩ hWF
      let S : Set ℕ := range g
      have hne : S.Nonempty := ⟨g 0, 0, rfl⟩
      have hmin : hWF.min S hne ∈ S := hWF.min_mem S hne
      obtain ⟨n, hn⟩ := hmin
      have hlt : relOfReal _ (g (n + 1)) (hWF.min S hne) := hn ▸ hg n
      exact hWF.not_lt_min S (⟨n + 1, rfl⟩ : g (n + 1) ∈ S) hlt
    · intro hnotwf
      have hex : ∃ a : ℕ, ¬ Acc (relOfReal c) a := by
        by_contra hall
        push Not at hall
        exact hnotwf ⟨hall⟩
      obtain ⟨a₀, ha₀⟩ := hex
      have hstep : ∀ a : ℕ, ¬ Acc (relOfReal c) a →
          ∃ b : ℕ, relOfReal c b a ∧ ¬ Acc (relOfReal c) b := by
        intro a ha
        by_contra hnone
        push Not at hnone
        exact ha (Acc.intro a hnone)
      let next : {a : ℕ // ¬ Acc (relOfReal c) a} → {a : ℕ // ¬ Acc (relOfReal c) a} := fun s ↦
        ⟨(hstep s.val s.property).choose, (hstep s.val s.property).choose_spec.2⟩
      refine ⟨c, fun n ↦ (next^[n] ⟨a₀, ha₀⟩).val, fun n ↦ ?_, rfl⟩
      have hdef : next^[n + 1] ⟨a₀, ha₀⟩ = next (next^[n] ⟨a₀, ha₀⟩) :=
        Function.iterate_succ_apply' next n _
      dsimp only
      rw [hdef]
      exact (hstep (next^[n] ⟨a₀, ha₀⟩).val (next^[n] ⟨a₀, ha₀⟩).property).choose_spec.1
  rw [← himg]
  exact hD_meas.analyticSet.image_of_continuous continuous_fst

/-- Coanalytic relation `ModelCode p c`: `c` codes a countable transitive model `lStage lam`
(`ω < lam < ω₁`) satisfying `axL` in which node `0` represents `realToZF p`. -/
def ModelCode : Set (Cantor × Cantor) :=
  {q | WellFounded (relOfReal q.2) ∧
    (∀ i j : ℕ, (∀ u : ℕ, relOfReal q.2 u i ↔ relOfReal q.2 u j) → i = j) ∧
    (∃ z : ℕ, natNode (relOfReal q.2) 0 z) ∧
    RealizeNat (relOfReal q.2) axL.{0} (fun _ ↦ 0) ∧
    isRealNode (relOfReal q.2) 0 ∧
    decodeNodeReal q.2 0 = q.1}

theorem coanalytic_modelCode : AnalyticSet ModelCodeᶜ := by
  have : PolishSpace Cantor := polishSpace_cantor_local
  have : PolishSpace (Cantor × Cantor) := polishSpace_cantor2_local
  have h1 : AnalyticSet {q : Cantor × Cantor | WellFounded (relOfReal q.2)}ᶜ :=
    coanalytic_preimage_of_continuous continuous_snd coanalytic_wellFounded_relOfReal
  have h2 : MeasurableSet {q : Cantor × Cantor |
      ∀ i j : ℕ, (∀ u : ℕ, relOfReal q.2 u i ↔ relOfReal q.2 u j) → i = j} := by
    have heq0 : {q : Cantor × Cantor |
        ∀ i j : ℕ, (∀ u : ℕ, relOfReal q.2 u i ↔ relOfReal q.2 u j) → i = j} =
        ⋂ i : ℕ, ⋂ j : ℕ,
          {q : Cantor × Cantor | (∀ u : ℕ, relOfReal q.2 u i ↔ relOfReal q.2 u j) → i = j} := by
      ext q; simp
    rw [heq0]
    refine MeasurableSet.iInter fun i : ℕ ↦ MeasurableSet.iInter fun j : ℕ ↦ ?_
    by_cases hij : i = j
    · simp [hij]
    · have heq : {q : Cantor × Cantor |
          (∀ u : ℕ, relOfReal q.2 u i ↔ relOfReal q.2 u j) → i = j} =
          (⋂ u : ℕ, {q : Cantor × Cantor | relOfReal q.2 u i ↔ relOfReal q.2 u j})ᶜ := by
        ext q; simp only [hij, imp_false, not_forall, mem_ofPred_eq, compl_iInter, mem_iUnion,
            mem_compl_iff]
      rw [heq]
      refine (MeasurableSet.iInter fun u : ℕ ↦ ?_).compl
      have ha : MeasurableSet {q : Cantor × Cantor | relOfReal q.2 u i} :=
        ((isOpen_relOfReal u i).preimage continuous_snd).measurableSet
      have hb : MeasurableSet {q : Cantor × Cantor | relOfReal q.2 u j} :=
        ((isOpen_relOfReal u j).preimage continuous_snd).measurableSet
      have hiff : {q : Cantor × Cantor | relOfReal q.2 u i ↔ relOfReal q.2 u j} =
          ({q | relOfReal q.2 u i} ∩ {q | relOfReal q.2 u j}) ∪
          ({q | relOfReal q.2 u i}ᶜ ∩ {q | relOfReal q.2 u j}ᶜ) := by
        ext q; simp only [iff_iff_and_or_not_and_not, mem_ofPred_eq, mem_union, mem_inter_iff,
            mem_compl_iff]
      rw [hiff]
      exact (ha.inter hb).union (ha.compl.inter hb.compl)
  have h3 : MeasurableSet {q : Cantor × Cantor | ∃ z : ℕ, natNode (relOfReal q.2) 0 z} := by
    have heq : {q : Cantor × Cantor | ∃ z : ℕ, natNode (relOfReal q.2) 0 z} =
        ⋃ z : ℕ, {q : Cantor × Cantor | natNode (relOfReal q.2) 0 z} := by
      ext q; simp only [mem_ofPred_eq, mem_iUnion]
    rw [heq]
    exact MeasurableSet.iUnion fun z : ℕ ↦ (measurableSet_natNode 0 z).preimage measurable_snd
  have h4 : MeasurableSet {q : Cantor × Cantor | RealizeNat (relOfReal q.2) axL.{0} (fun _ ↦ 0)} :=
    (measurableSet_realizeNat axL.{0} (fun _ ↦ 0)).preimage measurable_snd
  have h5 : MeasurableSet {q : Cantor × Cantor | isRealNode (relOfReal q.2) 0} :=
    (measurableSet_isRealNode 0).preimage measurable_snd
  have h6 : MeasurableSet {q : Cantor × Cantor | decodeNodeReal q.2 0 = q.1} :=
    measurableSet_eq_fun ((measurable_decodeNodeReal 0).comp measurable_snd) measurable_fst
  have hBorel : MeasurableSet {q : Cantor × Cantor |
      (∀ i j : ℕ, (∀ u : ℕ, relOfReal q.2 u i ↔ relOfReal q.2 u j) → i = j) ∧
      (∃ z : ℕ, natNode (relOfReal q.2) 0 z) ∧
      RealizeNat (relOfReal q.2) axL.{0} (fun _ ↦ 0) ∧
      isRealNode (relOfReal q.2) 0 ∧
      decodeNodeReal q.2 0 = q.1} :=
    h2.inter (h3.inter (h4.inter (h5.inter h6)))
  have hEq : ModelCode = {q : Cantor × Cantor | WellFounded (relOfReal q.2)} ∩
      {q : Cantor × Cantor |
        (∀ i j : ℕ, (∀ u : ℕ, relOfReal q.2 u i ↔ relOfReal q.2 u j) → i = j) ∧
        (∃ z : ℕ, natNode (relOfReal q.2) 0 z) ∧
        RealizeNat (relOfReal q.2) axL.{0} (fun _ ↦ 0) ∧
        isRealNode (relOfReal q.2) 0 ∧
        decodeNodeReal q.2 0 = q.1} := by
    ext q; simp only [ModelCode, mem_ofPred_eq, mem_inter_iff]
  rw [hEq]
  exact coanalytic_inter h1 (coanalytic_of_measurableSet hBorel)

/-- Canonical `<_L`-order on reals in `Cantor` using `lOrder (Ordinal.omega 1)`. -/
def ltL (p q : Cantor) : Prop :=
  ZFSet.pair (realToZF p) (realToZF q) ∈ lOrder (Ordinal.omega.{0} 1)

private theorem zfSet_card_le_of_subset {a b : ZFSet.{0}} (h : a ⊆ b) :
    ZFSet.card a ≤ ZFSet.card b := by
  refine Cardinal.mk_le_of_injective
    (f := fun x : Shrink.{0, 1} a ↦
      equivShrink b ⟨((equivShrink a).symm x).val, h ((equivShrink a).symm x).property⟩) ?_
  intro x y heq
  have h1 := (equivShrink b).injective heq
  have h2 : ((equivShrink a).symm x).val = ((equivShrink a).symm y).val :=
    congrArg (Subtype.val : b → ZFSet.{0}) h1
  exact (equivShrink a).symm.injective (Subtype.ext h2)

/-- Consequences of `ModelCode p c`: `(ℕ, relOfReal c)` collapses to `lStage lam` with
`ω < lam < ω₁`, node `0` collapses to `realToZF p`, and `isPrevRealNode c n` enumerates
`{q : Cantor | ltL q p}` injectively via `decodeNodeReal c`. -/
theorem modelCode_spec {p c : Cantor} (hc : (p, c) ∈ ModelCode) :
    (∀ n : ℕ, isPrevRealNode c n → ltL (decodeNodeReal c n) p) ∧
    (∀ q : Cantor, ltL q p → ∃ n : ℕ, isPrevRealNode c n ∧ decodeNodeReal c n = q) ∧
    (∀ n₁ n₂ : ℕ, isPrevRealNode c n₁ → isPrevRealNode c n₂ →
      decodeNodeReal c n₁ = decodeNodeReal c n₂ → n₁ = n₂) := by
  dsimp only [ModelCode, mem_ofPred_eq] at hc
  obtain ⟨hWF, hExt, ⟨z0, hz0⟩, hAxNat, hReal0, hDec0⟩ := hc
  let π := collapseNat (relOfReal c) hWF
  let M := collapseSet (relOfReal c) hWF
  have hinj : Function.Injective π := collapseNat_injective hWF hExt
  have hmem : ∀ i j, π i ∈ π j ↔ relOfReal c i j := collapseNat_mem_iff hWF hExt
  have hM_range : {z : ZFSet.{0} | z ∈ M} = range π := by
    ext z; simp only [collapseSet, ZFSet.mem_range, mem_ofPred_eq, mem_range, M, π]
  have h0M : (∅ : ZFSet.{0}) ∈ M := by
    change (∅ : ZFSet.{0}) ∈ ZFSet.range π
    rw [ZFSet.mem_range]
    exact ⟨z0, (natNode_iff_collapseNat hWF hExt 0 z0).mp hz0⟩
  have hAxM : Satisfies {z : ZFSet.{0} | z ∈ M} axL.{0} := by
    rw [hM_range]
    have hR := (realizeNat_iff_realize hinj hmem axL.{0} (fun _ ↦ 0)).mp hAxNat
    exact (realize_of_isSentence isSentence_axL (π ∘ fun _ ↦ 0)).mp hR
  obtain ⟨lam, hLim, hOm, hMeq⟩ := condensation_set (isTransitive_collapseSet hWF) h0M hAxM
  have hMeq' : M = lStage lam := hMeq
  have hlam_lt : lam < Ordinal.omega.{0} 1 := by
    by_contra hge
    have hle : Ordinal.omega.{0} 1 ≤ lam := le_of_not_gt hge
    have hsub : (Ordinal.omega.{0} 1).toZFSet ⊆ M := by
      intro x hx
      rw [hMeq']
      obtain ⟨γ, hγ, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hx
      exact toZFSet_mem_lStage_of_lt (lt_of_lt_of_le hγ hle)
    have hcardM : ZFSet.card M ≤ Cardinal.aleph0 := by
      change Cardinal.mk (Shrink.{0, 1} M) ≤ Cardinal.aleph0
      have hsurj : Function.Surjective (fun n : ℕ ↦
          equivShrink M ⟨π n, ZFSet.mem_range.mpr ⟨n, rfl⟩⟩) := fun y ↦ by
        obtain ⟨n, hn⟩ := ZFSet.mem_range.mp ((equivShrink M).symm y).property
        refine ⟨n, ?_⟩
        apply (equivShrink M).symm.injective
        rw [Equiv.symm_apply_apply]
        exact Subtype.ext hn
      have h1 : Cardinal.mk (Shrink.{0, 1} M) ≤ Cardinal.mk ℕ := Cardinal.mk_le_of_surjective hsurj
      simpa only [ge_iff_le, Cardinal.mk_eq_aleph0] using h1
    have hcard1 : Cardinal.aleph 1 ≤ ZFSet.card M := by
      have h := zfSet_card_le_of_subset hsub
      rw [Ordinal.card_toZFSet, Ordinal.card_omega] at h
      exact h
    exact not_lt_of_ge (hcard1.trans hcardM) Cardinal.aleph0_lt_aleph_one
  have hzfNat_in_M : ∀ t : ℕ, ∃ u : ℕ, π u = zfNat.{0} t := fun t ↦ by
    have hmemt : zfNat.{0} t ∈ M := by
      rw [hMeq']
      exact lStage_mono (le_of_lt hOm) (zfNat_mem_lStage_omega t)
    exact ZFSet.mem_range.mp hmemt
  have hdecode_eq : ∀ n : ℕ, isRealNode (relOfReal c) n → realToZF (decodeNodeReal c n) = π n := by
    intro n hrn
    have hsub : π n ⊆ ZFSet.omega.{0} := by
      intro z hz
      obtain ⟨u, hun, rfl⟩ := (mem_collapseNat hWF n z).mp hz
      obtain ⟨t, ht⟩ := hrn u hun
      rw [(natNode_iff_collapseNat hWF hExt t u).mp ht]
      exact zfNat_mem_omega t
    rw [← realToZF_zfToReal hsub]
    congr 1
    ext t
    simp only [decodeNodeReal, zfToReal, decide_eq_decide]
    constructor
    · rintro ⟨u, htu, hun⟩
      rw [← (natNode_iff_collapseNat hWF hExt t u).mp htu]
      exact (hmem u n).mpr hun
    · intro htn
      obtain ⟨u, hu⟩ := hzfNat_in_M t
      exact ⟨u, (natNode_iff_collapseNat hWF hExt t u).mpr hu, (hmem u n).mp (hu.symm ▸ htn)⟩
  have hπ0 : π 0 = realToZF p := by
    rw [← hDec0]
    exact (hdecode_eq 0 hReal0).symm
  have hPrev_iff : ∀ n : ℕ, isPrevRealNode c n ↔
      isRealNode (relOfReal c) n ∧ ZFSet.pair (π n) (realToZF p) ∈ lOrder lam := by
    intro n
    simp only [isPrevRealNode]
    refine and_congr_right fun _ ↦ ?_
    rw [realizeNat_iff_realize hinj hmem, ← hM_range, hMeq']
    have hρM : ∀ i, (π ∘ natEnvCons n (natEnvCons 0 (fun _ ↦ 0))) i ∈ lStage lam := fun i ↦ by
      rw [← hMeq']; exact ZFSet.mem_range.mpr ⟨_, rfl⟩
    rw [realize_ltLFormula_lStage_limit hLim hOm hρM]
    simp only [Function.comp_apply, natEnvCons, hπ0]
  refine ⟨?_, ?_, ?_⟩
  · intro n hn
    obtain ⟨hrn, hord⟩ := (hPrev_iff n).mp hn
    rw [ltL, hdecode_eq n hrn]
    exact (lOrder_end_extension hlam_lt).1 _ hord
  · intro q hqp
    have hpM : realToZF p ∈ lStage lam := by
      rw [← hMeq', ← hπ0]; exact ZFSet.mem_range.mpr ⟨0, rfl⟩
    have hq_stage : realToZF q ∈ lStage (Ordinal.omega.{0} 1) :=
      (ZFSet.pair_mem_prod.mp ((isStrictWellOrder_lOrder (Ordinal.omega.{0} 1)).1 hqp)).1
    obtain ⟨hq_lam, hqp_lam⟩ := (lOrder_end_extension hlam_lt).2 _ hq_stage _ hpM hqp
    obtain ⟨n, hn⟩ := ZFSet.mem_range.mp (hMeq'.symm ▸ hq_lam)
    have hrn : isRealNode (relOfReal c) n := by
      intro u hun
      have hmemq : π u ∈ realToZF q := hn ▸ (hmem u n).mpr hun
      obtain ⟨t, ht⟩ := mem_omega_iff.mp (realToZF_subset_omega q hmemq)
      exact ⟨t, (natNode_iff_collapseNat hWF hExt t u).mpr ht⟩
    have hdec : decodeNodeReal c n = q :=
      realToZF_injective ((hdecode_eq n hrn).trans hn)
    have hord_n : ZFSet.pair (π n) (realToZF p) ∈ lOrder lam := by
      dsimp only [π]; rw [hn]; exact hqp_lam
    exact ⟨n, (hPrev_iff n).mpr ⟨hrn, hord_n⟩, hdec⟩
  · intro n₁ n₂ hn₁ hn₂ heq
    have h1 := hdecode_eq n₁ hn₁.1
    have h2 := hdecode_eq n₂ hn₂.1
    exact hinj (h1.symm.trans ((congrArg realToZF heq).trans h2))

/-! ### Existence of `ModelCode` and well-ordering of `Cantor` under `Satisfies Set.univ axL` -/

private theorem isCardinalIn_omega_univ :
    IsCardinalIn (Set.univ : Set ZFSet.{0}) ZFSet.omega.{0} := by
  refine ⟨omega0_toZFSet_eq_omega ▸ ZFSet.isOrdinal_toZFSet Ordinal.omega0.{0},
    fun α hα ⟨f, _, hfinj⟩ ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hα
  have hle : ZFSet.card ZFSet.omega.{0} ≤ ZFSet.card (zfNat.{0} n) :=
    card_le_of_isInjection hfinj
  rw [card_omega, zfNat_eq_toZFSet, Ordinal.card_toZFSet, Ordinal.card_nat] at hle
  exact not_lt_of_ge hle (Cardinal.natCast_lt_aleph0 (n := n))

theorem realToZF_mem_lStage_omegaOne (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0})
    (p : Cantor) : realToZF p ∈ lStage (Ordinal.omega.{0} 1) := by
  have hAx : SatisfiesAxLProp (Set.univ : Set ZFSet.{0}) :=
    (satisfies_axL_iff (fun _ _ _ _ ↦ trivial) trivial).mp hL
  have hSub :=
    powersetIn_subset_lStage_cardSucc (M := Set.univ) hAx trivial isCardinalIn_omega_univ subset_rfl
  have hEq1 :
      (cardSuccIn (Set.univ : Set ZFSet.{0}) ZFSet.omega.{0}).rank = Ordinal.omega.{0} 1 := by
    have h : cardSuccIn (Set.univ : Set ZFSet.{0}) ZFSet.omega.{0} =
        aleph1In (Set.univ : Set ZFSet.{0}) := rfl
    rw [h, aleph1In_univ, toZFSet_rank_self]
  rw [hEq1, powersetIn_univ] at hSub
  exact hSub (ZFSet.mem_powerset.mpr (realToZF_subset_omega p))

theorem exists_modelCode_of_satisfies_axL (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0})
    (p : Cantor) : ∃ c : Cantor, (p, c) ∈ ModelCode := by
  have hAx : SatisfiesAxLProp (Set.univ : Set ZFSet.{0}) :=
    (satisfies_axL_iff (fun _ _ _ _ ↦ trivial) trivial).mp hL
  have hp_mem : realToZF p ∈ lStage (Ordinal.omega.{0} 1) := realToZF_mem_lStage_omegaOne hL p
  have hLim1 : Order.IsSuccLimit (Ordinal.omega.{0} 1) := by
    rw [← Cardinal.ord_aleph]
    exact Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph 1)
  have h0_1 : Ordinal.omega.{0} 1 ≠ 0 := ne_of_gt (Ordinal.omega_pos 1)
  have hns_1 : ∀ β, Ordinal.omega.{0} 1 ≠ Order.succ β :=
    fun β h ↦ hLim1.isSuccPrelimit β (h ▸ Order.covBy_succ β)
  obtain ⟨α, hα1, hpα⟩ := (mem_lStage_limit h0_1 hns_1).mp hp_mem
  let c₀ : Ordinal.{0} := max α Ordinal.omega0.{0}
  let lam : Ordinal.{0} := c₀ + Ordinal.omega0.{0}
  have hc₀_lt : c₀ < lam := lt_add_of_pos_right c₀ Ordinal.omega0_pos
  have hOm_lt : Ordinal.omega0.{0} < lam :=
    lt_of_le_of_lt (le_max_right α Ordinal.omega0.{0}) hc₀_lt
  have hα_lt : α < lam :=
    lt_of_le_of_lt (le_max_left α Ordinal.omega0.{0}) hc₀_lt
  have hns_lam : ∀ β, lam ≠ Order.succ β := by
    intro β hβ
    rcases lt_or_ge β c₀ with hlt | hle
    · have h1 : Order.succ β ≤ c₀ := Order.succ_le_of_lt hlt
      exact not_lt_of_ge (hβ ▸ h1) hc₀_lt
    · have hsub : c₀ + (β - c₀) = β := Ordinal.add_sub_cancel_of_le hle
      have h2 : c₀ + Ordinal.omega0.{0} = c₀ + Order.succ (β - c₀) := by
        rw [Order.succ_eq_add_one, ← add_assoc, hsub, ← Order.succ_eq_add_one]; exact hβ
      have h3 : Ordinal.omega0.{0} = Order.succ (β - c₀) := add_left_cancel h2
      exact Ordinal.isSuccLimit_omega0.isSuccPrelimit (β - c₀) (h3 ▸ Order.covBy_succ _)
  have hlam_lt : lam < Ordinal.omega.{0} 1 := by
    have hOm1 : Ordinal.omega0.{0} < Ordinal.omega.{0} 1 := by
      have h01 : (0 : Ordinal.{0}) < 1 := zero_lt_one
      simpa only [Ordinal.omega_zero] using Ordinal.omega_strictMono h01
    have hmx : max α Ordinal.omega0.{0} < Ordinal.omega.{0} 1 := max_lt hα1 hOm1
    have hcard : lam.card < Cardinal.aleph 1 := by
      dsimp only [lam]
      rw [Ordinal.card_add, Ordinal.card_omega0]
      have h1 : (max α Ordinal.omega0.{0}).card < Cardinal.aleph 1 := by
        rw [← Cardinal.ord_aleph] at hmx
        exact Cardinal.lt_ord.mp hmx
      exact Cardinal.add_lt_of_lt (Cardinal.aleph0_le_aleph 1) h1 Cardinal.aleph0_lt_aleph_one
    rw [← Cardinal.ord_aleph]
    exact Cardinal.lt_ord.mpr hcard
  have hlam_inj : HasInjectionIn (Set.univ : Set ZFSet.{0}) lam.toZFSet ZFSet.omega.{0} := by
    rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, card_omega]
    have hlt : lam.card < Cardinal.aleph 1 := by
      rw [← Cardinal.ord_aleph] at hlam_lt
      exact Cardinal.lt_ord.mp hlam_lt
    exact Order.lt_succ_iff.mp (by simpa [Cardinal.succ_aleph0] using hlt)
  have hL_cnt : ZFSet.card (lStage lam) ≤ Cardinal.aleph0 := by
    have h := hasInjectionIn_lStage_card (M := Set.univ) hAx trivial isCardinalIn_omega_univ
      subset_rfl trivial (ZFSet.isOrdinal_toZFSet lam) hlam_inj
    rw [toZFSet_rank_self, hasInjectionIn_univ_iff, card_omega] at h
    exact h
  have hL_inf : Cardinal.aleph0 ≤ ZFSet.card (lStage lam) := by
    have hsub : ZFSet.omega.{0} ⊆ lStage lam := fun z hz ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hz
      exact lStage_mono (le_of_lt hOm_lt) (zfNat_mem_lStage_omega n)
    have h := zfSet_card_le_of_subset hsub
    rwa [card_omega] at h
  have hcard_eq : Cardinal.mk (Shrink.{0, 1} (lStage lam)) = Cardinal.mk ℕ := by
    have h1 : ZFSet.card (lStage lam) = Cardinal.aleph0 := le_antisymm hL_cnt hL_inf
    simpa only [Cardinal.mk_eq_aleph0, ZFSet.card] using h1
  obtain ⟨e1⟩ := Cardinal.eq.mp hcard_eq.symm
  let e₀ : ℕ ≃ {z : ZFSet.{0} // z ∈ lStage lam} := e1.trans (equivShrink (lStage lam)).symm
  have hp_lam : realToZF p ∈ lStage lam := lStage_mono (le_of_lt hα_lt) hpα
  let idx0 : ℕ := e₀.symm ⟨realToZF p, hp_lam⟩
  let e : ℕ ≃ {z : ZFSet.{0} // z ∈ lStage lam} := (Equiv.swap 0 idx0).trans e₀
  have he0 : (e 0).val = realToZF p := by
    simp only [Equiv.trans_apply, Equiv.swap_apply_left, Equiv.apply_symm_apply, e, idx0]
  let c : Cantor := fun k ↦
    @decide ((e (Nat.unpair k).1).val ∈ (e (Nat.unpair k).2).val) (Classical.propDecidable _)
  have hrel : ∀ i j, relOfReal c i j ↔ (e i).val ∈ (e j).val := fun i j ↦ by
    simp only [relOfReal, Nat.unpair_pair, decide_eq_true_eq, c]
  have hWF : WellFounded (relOfReal c) :=
    Subrelation.wf (fun {i j} h ↦ (hrel i j).mp h)
      (InvImage.wf (fun i ↦ (e i).val) ZFSet.mem_wf)
  have hExt : ∀ i j, (∀ u, relOfReal c u i ↔ relOfReal c u j) → i = j := by
    intro i j hij
    apply e.injective
    apply Subtype.ext
    ext z
    constructor
    · intro hz
      have hzM : z ∈ lStage lam := isTransitive_lStage lam _ (e i).property hz
      let u := e.symm ⟨z, hzM⟩
      have hu : (e u).val = z := congrArg Subtype.val (e.apply_symm_apply ⟨z, hzM⟩)
      rw [← hu]
      exact (hrel u j).mp ((hij u).mp ((hrel u i).mpr (hu.symm ▸ hz)))
    · intro hz
      have hzM : z ∈ lStage lam := isTransitive_lStage lam _ (e j).property hz
      let u := e.symm ⟨z, hzM⟩
      have hu : (e u).val = z := congrArg Subtype.val (e.apply_symm_apply ⟨z, hzM⟩)
      rw [← hu]
      exact (hrel u i).mp ((hij u).mpr ((hrel u j).mpr (hu.symm ▸ hz)))
  have hπ_eq : ∀ i, collapseNat (relOfReal c) hWF i = (e i).val := by
    intro i
    induction i using hWF.induction with
    | h i ih =>
      ext z
      rw [mem_collapseNat]
      constructor
      · rintro ⟨u, hui, rfl⟩
        rw [ih u hui]
        exact (hrel u i).mp hui
      · intro hz
        have hzM : z ∈ lStage lam := isTransitive_lStage lam _ (e i).property hz
        let u := e.symm ⟨z, hzM⟩
        have hu : (e u).val = z := congrArg Subtype.val (e.apply_symm_apply ⟨z, hzM⟩)
        have hui : relOfReal c u i := (hrel u i).mpr (hu.symm ▸ hz)
        exact ⟨u, hui, (ih u hui).trans hu⟩
  have hrange : range (collapseNat (relOfReal c) hWF) = {z : ZFSet.{0} | z ∈ lStage lam} := by
    ext z
    simp only [mem_range, mem_ofPred_eq]
    constructor
    · rintro ⟨i, rfl⟩; rw [hπ_eq i]; exact (e i).property
    · intro hz; exact ⟨e.symm ⟨z, hz⟩, by rw [hπ_eq]; simp⟩
  have h0mem : (∅ : ZFSet.{0}) ∈ lStage lam :=
    lStage_mono (le_of_lt hOm_lt) empty_mem_lStage_omega
  refine ⟨c, hWF, hExt, ?_, ?_, ?_, ?_⟩
  · refine ⟨e.symm ⟨∅, h0mem⟩, (natNode_iff_collapseNat hWF hExt 0 _).mpr ?_⟩
    rw [hπ_eq]; simp only [Equiv.apply_symm_apply, zfNat]
  · rw [realizeNat_iff_realize (collapseNat_injective hWF hExt) (collapseNat_mem_iff hWF hExt),
      hrange]
    exact (realize_of_isSentence isSentence_axL _).mpr (satisfies_axL_lStage_limit hOm_lt hns_lam)
  · intro u hu0
    have hmemp : (e u).val ∈ realToZF p := he0 ▸ (hrel u 0).mp hu0
    obtain ⟨t, ht⟩ := mem_omega_iff.mp (realToZF_subset_omega p hmemp)
    exact ⟨t, (natNode_iff_collapseNat hWF hExt t u).mpr ((hπ_eq u).trans ht)⟩
  · ext t
    simp only [decodeNodeReal]
    rw [Bool.eq_iff_iff]
    simp only [decide_eq_true_eq, ← zfNat_mem_realToZF_iff p t]
    constructor
    · rintro ⟨u, htu, hu0⟩
      have hu : (e u).val = zfNat.{0} t :=
        (hπ_eq u).symm.trans ((natNode_iff_collapseNat hWF hExt t u).mp htu)
      exact hu ▸ he0 ▸ (hrel u 0).mp hu0
    · intro hmemt
      have htM : zfNat.{0} t ∈ lStage lam :=
        lStage_mono (le_of_lt hOm_lt) (zfNat_mem_lStage_omega t)
      let u := e.symm ⟨zfNat.{0} t, htM⟩
      have hu : (e u).val = zfNat.{0} t :=
        congrArg Subtype.val (e.apply_symm_apply ⟨zfNat.{0} t, htM⟩)
      exact ⟨u, (natNode_iff_collapseNat hWF hExt t u).mpr ((hπ_eq u).trans hu),
        (hrel u 0).mpr (by rw [hu, he0]; exact hmemt)⟩

/-- Strict linear well-order properties of `ltL` on `Cantor` under `V = L`. -/
theorem ltL_wellOrder (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}) :
    (∀ x, ¬ ltL x x) ∧
    (∀ x y z, ltL x y → ltL y z → ltL x z) ∧
    (∀ x y, ltL x y ∨ x = y ∨ ltL y x) ∧
    WellFounded ltL := by
  have hWO := isStrictWellOrder_lOrder (Ordinal.omega.{0} 1)
  have hmem : ∀ x : Cantor, realToZF x ∈ lStage (Ordinal.omega.{0} 1) :=
    realToZF_mem_lStage_omegaOne hL
  refine ⟨fun x h ↦ hWO.2.1 _ (hmem x) h,
    fun x y z h1 h2 ↦ hWO.2.2.1 _ (hmem x) _ (hmem y) _ (hmem z) h1 h2,
    fun x y ↦ ?_,
    Subrelation.wf (fun {x y} (h : ltL x y) ↦ h)
      (InvImage.wf (fun x : Cantor ↦ (⟨realToZF x, hmem x⟩ :
        {z : ZFSet.{0} // z ∈ lStage (Ordinal.omega.{0} 1)})) hWO.2.2.2.2)⟩
  rcases hWO.2.2.2.1 _ (hmem x) _ (hmem y) with h1 | h2 | h3
  · exact Or.inl h1
  · exact Or.inr (Or.inl (realToZF_injective h2))
  · exact Or.inr (Or.inr h3)

/-- Build a `LinearOrder Cantor` from `ltL` under `V = L`. -/
private theorem exists_linearOrder_ltL (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}) :
    ∃ lo : LinearOrder Cantor, ∀ x y : Cantor, @LT.lt Cantor lo.toLT x y ↔ ltL x y := by
  have hWO := ltL_wellOrder hL
  have hSTO : IsStrictTotalOrder Cantor ltL :=
    { irrefl := hWO.1
      trans := hWO.2.1
      trichotomous := fun a b h1 h2 ↦ (hWO.2.2.1 a b).resolve_left h1 |>.resolve_right h2 }
  exact ⟨@linearOrderOfSTO Cantor ltL hSTO (Classical.decRel ltL), fun _ _ ↦ Iff.rfl⟩

/-! ### Main Theorem: `V = L → VidnyanszkyCoanalyticInduction` -/

/-- The `Π¹₁` set `S` defined from uniformizations `C` and `Q'`. -/
private def vidnyanszkySet (C Q' : Set (Cantor × Cantor)) : Set Cantor :=
  ⋃ p : ℕ × ℕ,
    {x : Cantor |
      let w := linearSlice (p.1 + 1) p.2 x
      let c := (cantorStateHomeo.symm w).1
      let A := (cantorStateHomeo.symm w).2
      let target := decodeNodeReal c 0
      (target, c) ∈ C ∧
      (∀ n : ℕ,
        (¬ isPrevRealNode c n → A n = (false, fun _ ↦ false)) ∧
        (isPrevRealNode c n →
          (A n).1 = true ∧
          ∃ p' : ℕ × ℕ,
            let w' := linearSlice (p'.1 + 1) p'.2 (A n).2
            let c' := (cantorStateHomeo.symm w').1
            let A' := (cantorStateHomeo.symm w').2
            let pn := decodeNodeReal c n
            (pn, c') ∈ C ∧
            (∀ j : ℕ,
              (¬ isPrevRealNode c' j → A' j = (false, fun _ ↦ false)) ∧
              (isPrevRealNode c' j →
                ∃ n' : ℕ, isPrevRealNode c n' ∧
                  decodeNodeReal c n' = decodeNodeReal c' j ∧ A' j = A n')) ∧
            (cantorInputHomeo (A', pn, w'), (A n).2) ∈ Q')) ∧
      (cantorInputHomeo (A, target, w), x) ∈ Q'}

/-- Helper proving coanalyticity of `vidnyanszkySet C Q'`. -/
private theorem coanalytic_vidnyanszkySet
    (C Q' : Set (Cantor × Cantor))
    (hC : AnalyticSet Cᶜ) (hQ' : AnalyticSet Q'ᶜ) :
    AnalyticSet (vidnyanszkySet C Q')ᶜ := by
  have : PolishSpace Cantor := polishSpace_cantor_local
  have : PolishSpace (Cantor × Cantor) := polishSpace_cantor2_local
  have : PolishSpace (ℕ → Bool × Cantor) := polishSpace_cantorSeq_local
  refine coanalytic_iUnion fun ⟨k0, m⟩ ↦ ?_
  let fw : Cantor → Cantor := linearSlice (k0 + 1) m
  have hfw : Continuous fw := continuous_linearSlice (k0 + 1) m
  let fc : Cantor → Cantor := fun x ↦ (cantorStateHomeo.symm (fw x)).1
  let fA : Cantor → (ℕ → Bool × Cantor) := fun x ↦ (cantorStateHomeo.symm (fw x)).2
  have hfc : Continuous fc := continuous_fst.comp (cantorStateHomeo.symm.continuous.comp hfw)
  have hfA : Continuous fA := continuous_snd.comp (cantorStateHomeo.symm.continuous.comp hfw)
  have hfTarget : Measurable (fun x ↦ decodeNodeReal (fc x) 0) :=
    (measurable_decodeNodeReal 0).comp hfc.measurable
  have h1 : AnalyticSet {x : Cantor | (decodeNodeReal (fc x) 0, fc x) ∈ C}ᶜ :=
    coanalytic_preimage_of_measurable (hfTarget.prodMk hfc.measurable) hC
  have h3 : AnalyticSet {x : Cantor |
      (cantorInputHomeo (fA x, decodeNodeReal (fc x) 0, fw x), x) ∈ Q'}ᶜ := by
    have hm : Measurable (fun x ↦
        (cantorInputHomeo (fA x, decodeNodeReal (fc x) 0, fw x), x)) :=
      (cantorInputHomeo.continuous.measurable.comp
        (hfA.measurable.prodMk (hfTarget.prodMk hfw.measurable))).prodMk measurable_id
    exact coanalytic_preimage_of_measurable hm hQ'
  have h2 : AnalyticSet {x : Cantor |
      ∀ n : ℕ,
        (¬ isPrevRealNode (fc x) n → fA x n = (false, fun _ ↦ false)) ∧
        (isPrevRealNode (fc x) n →
          (fA x n).1 = true ∧
          ∃ p' : ℕ × ℕ,
            let w' := linearSlice (p'.1 + 1) p'.2 (fA x n).2
            let c' := (cantorStateHomeo.symm w').1
            let A' := (cantorStateHomeo.symm w').2
            let pn := decodeNodeReal (fc x) n
            (pn, c') ∈ C ∧
            (∀ j : ℕ,
              (¬ isPrevRealNode c' j → A' j = (false, fun _ ↦ false)) ∧
              (isPrevRealNode c' j →
                ∃ n' : ℕ, isPrevRealNode (fc x) n' ∧
                  decodeNodeReal (fc x) n' = decodeNodeReal c' j ∧ A' j = fA x n')) ∧
            (cantorInputHomeo (A', pn, w'), (fA x n).2) ∈ Q')}ᶜ := by
    have heq_all : {x : Cantor |
        ∀ n : ℕ,
          (¬ isPrevRealNode (fc x) n → fA x n = (false, fun _ ↦ false)) ∧
          (isPrevRealNode (fc x) n →
            (fA x n).1 = true ∧
            ∃ p' : ℕ × ℕ,
              let w' := linearSlice (p'.1 + 1) p'.2 (fA x n).2
              let c' := (cantorStateHomeo.symm w').1
              let A' := (cantorStateHomeo.symm w').2
              let pn := decodeNodeReal (fc x) n
              (pn, c') ∈ C ∧
              (∀ j : ℕ,
                (¬ isPrevRealNode c' j → A' j = (false, fun _ ↦ false)) ∧
                (isPrevRealNode c' j →
                  ∃ n' : ℕ, isPrevRealNode (fc x) n' ∧
                    decodeNodeReal (fc x) n' = decodeNodeReal c' j ∧ A' j = fA x n')) ∧
              (cantorInputHomeo (A', pn, w'), (fA x n).2) ∈ Q')} =
        ⋂ n : ℕ,
          ({x : Cantor | ¬ isPrevRealNode (fc x) n → fA x n = (false, fun _ ↦ false)} ∩
           {x : Cantor | isPrevRealNode (fc x) n →
            (fA x n).1 = true ∧
            ∃ p' : ℕ × ℕ,
              let w' := linearSlice (p'.1 + 1) p'.2 (fA x n).2
              let c' := (cantorStateHomeo.symm w').1
              let A' := (cantorStateHomeo.symm w').2
              let pn := decodeNodeReal (fc x) n
              (pn, c') ∈ C ∧
              (∀ j : ℕ,
                (¬ isPrevRealNode c' j → A' j = (false, fun _ ↦ false)) ∧
                (isPrevRealNode c' j →
                  ∃ n' : ℕ, isPrevRealNode (fc x) n' ∧
                    decodeNodeReal (fc x) n' = decodeNodeReal c' j ∧ A' j = fA x n')) ∧
              (cantorInputHomeo (A', pn, w'), (fA x n).2) ∈ Q'}) := by
      ext x; simp only [Prod.exists, mem_ofPred_eq, mem_iInter, mem_inter_iff]
    rw [heq_all]
    refine coanalytic_iInter fun n : ℕ ↦ coanalytic_inter ?_ ?_
    · have hprev : MeasurableSet {x : Cantor | isPrevRealNode (fc x) n} :=
        (measurableSet_isPrevRealNode n).preimage hfc.measurable
      have heq0 : MeasurableSet {x : Cantor | fA x n = (false, fun _ ↦ false)} :=
        measurableSet_eq_fun ((continuous_apply n).comp hfA).measurable measurable_const
      have hset : {x : Cantor | ¬ isPrevRealNode (fc x) n → fA x n = (false, fun _ ↦ false)} =
          {x | isPrevRealNode (fc x) n} ∪ {x | fA x n = (false, fun _ ↦ false)} := by
        ext x; simp only [imp_iff_not_or, not_not, mem_ofPred_eq, mem_union]
      rw [hset]
      exact coanalytic_of_measurableSet (hprev.union heq0)
    · have hprev : MeasurableSet {x : Cantor | isPrevRealNode (fc x) n} :=
        (measurableSet_isPrevRealNode n).preimage hfc.measurable
      have hset_imp : {x : Cantor | isPrevRealNode (fc x) n →
          (fA x n).1 = true ∧
          ∃ p' : ℕ × ℕ,
            let w' := linearSlice (p'.1 + 1) p'.2 (fA x n).2
            let c' := (cantorStateHomeo.symm w').1
            let A' := (cantorStateHomeo.symm w').2
            let pn := decodeNodeReal (fc x) n
            (pn, c') ∈ C ∧
            (∀ j : ℕ,
              (¬ isPrevRealNode c' j → A' j = (false, fun _ ↦ false)) ∧
              (isPrevRealNode c' j →
                ∃ n' : ℕ, isPrevRealNode (fc x) n' ∧
                  decodeNodeReal (fc x) n' = decodeNodeReal c' j ∧ A' j = fA x n')) ∧
            (cantorInputHomeo (A', pn, w'), (fA x n).2) ∈ Q'} =
          {x | isPrevRealNode (fc x) n}ᶜ ∪
          ({x | (fA x n).1 = true} ∩
            ⋃ p' : ℕ × ℕ,
              let w' := fun x ↦ linearSlice (p'.1 + 1) p'.2 (fA x n).2
              let c' := fun x ↦ (cantorStateHomeo.symm (w' x)).1
              let A' := fun x ↦ (cantorStateHomeo.symm (w' x)).2
              let pn := fun x ↦ decodeNodeReal (fc x) n
              {x | (pn x, c' x) ∈ C} ∩
              (⋂ j : ℕ,
                {x | ¬ isPrevRealNode (c' x) j → A' x j = (false, fun _ ↦ false)} ∩
                {x | isPrevRealNode (c' x) j →
                  ∃ n' : ℕ, isPrevRealNode (fc x) n' ∧
                    decodeNodeReal (fc x) n' = decodeNodeReal (c' x) j ∧ A' x j = fA x n'}) ∩
              {x | (cantorInputHomeo (A' x, pn x, w' x), (fA x n).2) ∈ Q'}) := by
        ext x
        simp only [mem_ofPred_eq, mem_union, mem_compl_iff, mem_inter_iff, mem_iUnion, mem_iInter]
        tauto
      rw [hset_imp]
      refine coanalytic_union (coanalytic_of_measurableSet hprev.compl) (coanalytic_inter ?_ ?_)
      · have htrue : MeasurableSet {x : Cantor | (fA x n).1 = true} := by
          change MeasurableSet ((fun x ↦ (fA x n).1) ⁻¹' ({true} : Set Bool))
          exact ((isOpen_discrete ({true} : Set Bool)).preimage
            (continuous_fst.comp ((continuous_apply n).comp hfA))).measurableSet
        exact coanalytic_of_measurableSet htrue
      · refine coanalytic_iUnion fun ⟨k0', m'⟩ ↦ ?_
        let fw' : Cantor → Cantor := fun x ↦ linearSlice (k0' + 1) m' (fA x n).2
        have hfw' : Continuous fw' :=
          (continuous_linearSlice (k0' + 1) m').comp
            (continuous_snd.comp ((continuous_apply n).comp hfA))
        let fc' : Cantor → Cantor := fun x ↦ (cantorStateHomeo.symm (fw' x)).1
        let fA' : Cantor → (ℕ → Bool × Cantor) := fun x ↦ (cantorStateHomeo.symm (fw' x)).2
        have hfc' : Continuous fc' :=
          continuous_fst.comp (cantorStateHomeo.symm.continuous.comp hfw')
        have hfA' : Continuous fA' :=
          continuous_snd.comp (cantorStateHomeo.symm.continuous.comp hfw')
        have hpn : Measurable (fun x ↦ decodeNodeReal (fc x) n) :=
          (measurable_decodeNodeReal n).comp hfc.measurable
        have hC' : AnalyticSet {x : Cantor | (decodeNodeReal (fc x) n, fc' x) ∈ C}ᶜ :=
          coanalytic_preimage_of_measurable (hpn.prodMk hfc'.measurable) hC
        have hQ'' : AnalyticSet {x : Cantor |
            (cantorInputHomeo (fA' x, decodeNodeReal (fc x) n, fw' x), (fA x n).2) ∈ Q'}ᶜ := by
          have hm : Measurable (fun x ↦
              (cantorInputHomeo (fA' x, decodeNodeReal (fc x) n, fw' x), (fA x n).2)) :=
            (cantorInputHomeo.continuous.measurable.comp
              (hfA'.measurable.prodMk (hpn.prodMk hfw'.measurable))).prodMk
              (continuous_snd.comp ((continuous_apply n).comp hfA)).measurable
          exact coanalytic_preimage_of_measurable hm hQ'
        have hAgree : MeasurableSet (⋂ j : ℕ,
            {x : Cantor | ¬ isPrevRealNode (fc' x) j → fA' x j = (false, fun _ ↦ false)} ∩
            {x : Cantor | isPrevRealNode (fc' x) j →
              ∃ n' : ℕ, isPrevRealNode (fc x) n' ∧
                decodeNodeReal (fc x) n' = decodeNodeReal (fc' x) j ∧ fA' x j = fA x n'}) := by
          refine MeasurableSet.iInter fun j : ℕ ↦ MeasurableSet.inter ?_ ?_
          · have hpj : MeasurableSet {x : Cantor | isPrevRealNode (fc' x) j} :=
              (measurableSet_isPrevRealNode j).preimage hfc'.measurable
            have heqj : MeasurableSet {x : Cantor | fA' x j = (false, fun _ ↦ false)} :=
              measurableSet_eq_fun ((continuous_apply j).comp hfA').measurable measurable_const
            have hset : {x : Cantor | ¬ isPrevRealNode (fc' x) j →
                fA' x j = (false, fun _ ↦ false)} =
                {x | isPrevRealNode (fc' x) j} ∪ {x | fA' x j = (false, fun _ ↦ false)} := by
              ext x; simp only [imp_iff_not_or, not_not, mem_ofPred_eq, mem_union]
            rw [hset]
            exact hpj.union heqj
          · have hpj : MeasurableSet {x : Cantor | isPrevRealNode (fc' x) j} :=
              (measurableSet_isPrevRealNode j).preimage hfc'.measurable
            have hset : {x : Cantor | isPrevRealNode (fc' x) j →
                ∃ n' : ℕ, isPrevRealNode (fc x) n' ∧
                  decodeNodeReal (fc x) n' = decodeNodeReal (fc' x) j ∧ fA' x j = fA x n'} =
                {x | isPrevRealNode (fc' x) j}ᶜ ∪
                ⋃ n' : ℕ,
                  ({x | isPrevRealNode (fc x) n'} ∩
                   {x | decodeNodeReal (fc x) n' = decodeNodeReal (fc' x) j} ∩
                   {x | fA' x j = fA x n'}) := by
              ext x
              simp only [mem_ofPred_eq, mem_union, mem_compl_iff, mem_iUnion, mem_inter_iff]
              tauto
            rw [hset]
            refine hpj.compl.union (MeasurableSet.iUnion fun n' : ℕ ↦ ?_)
            have h1' : MeasurableSet {x : Cantor | isPrevRealNode (fc x) n'} :=
              (measurableSet_isPrevRealNode n').preimage hfc.measurable
            have h2' : MeasurableSet {x : Cantor |
                decodeNodeReal (fc x) n' = decodeNodeReal (fc' x) j} :=
              measurableSet_eq_fun ((measurable_decodeNodeReal n').comp hfc.measurable)
                ((measurable_decodeNodeReal j).comp hfc'.measurable)
            have h3' : MeasurableSet {x : Cantor | fA' x j = fA x n'} :=
              measurableSet_eq_fun ((continuous_apply j).comp hfA').measurable
                ((continuous_apply n').comp hfA).measurable
            exact (h1'.inter h2').inter h3'
        exact coanalytic_inter (coanalytic_inter hC' (coanalytic_of_measurableSet hAgree)) hQ''
  exact coanalytic_inter h1 (coanalytic_inter h2 h3)

/-- Helper proving `range a = vidnyanszkySet C Q'` for the recursive sequence `a`. -/
private theorem range_eq_vidnyanszkySet
    (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0})
    (C Q' : Set (Cantor × Cantor))
    (hC_sub : C ⊆ ModelCode)
    (cOf : Cantor → Cantor)
    (hcOf_mem : ∀ p, (p, cOf p) ∈ C)
    (hcOf_uniq : ∀ p c, (p, c) ∈ C → c = cOf p)
    (stepFun : Cantor → Cantor)
    (hstep_mem : ∀ u, (u, stepFun u) ∈ Q')
    (hstep_uniq : ∀ u a, (u, a) ∈ Q' → a = stepFun u)
    (hQ'_slice : ∀ u y, (u, y) ∈ Q' →
      ∃ k m : ℕ, 0 < k ∧ linearSlice k m y = (cantorInputHomeo.symm u).2.2)
    (a : Cantor → Cantor)
    (AOf : Cantor → ℕ → Bool × Cantor)
    (hAOf : ∀ p n, AOf p n =
      @dite _ (isPrevRealNode (cOf p) n) (Classical.propDecidable _)
        (fun _ ↦ (true, a (decodeNodeReal (cOf p) n)))
        (fun _ ↦ (false, fun _ ↦ false)))
    (ha_eq : ∀ p, a p = stepFun (cantorInputHomeo (AOf p, p, cantorStateHomeo (cOf p, AOf p)))) :
    range a = vidnyanszkySet C Q' := by
  have hWF_ltL : WellFounded ltL := (ltL_wellOrder hL).2.2.2
  let wOf (p : Cantor) : Cantor := cantorStateHomeo (cOf p, AOf p)
  ext x
  constructor
  · rintro ⟨p, rfl⟩
    have hQstep : (cantorInputHomeo (AOf p, p, wOf p), a p) ∈ Q' := by
      rw [ha_eq p]; exact hstep_mem _
    obtain ⟨k, m, hk, hslice⟩ := hQ'_slice _ _ hQstep
    simp only [Homeomorph.symm_apply_apply] at hslice
    refine mem_iUnion.mpr ⟨(k - 1, m), ?_⟩
    dsimp only [mem_ofPred_eq]
    have hwk : linearSlice (k - 1 + 1) m (a p) = wOf p := by rwa [Nat.sub_add_cancel hk]
    have hdec0 : decodeNodeReal (cOf p) 0 = p := (hC_sub (hcOf_mem p)).2.2.2.2.2
    rw [hwk]
    simp only [wOf, Homeomorph.symm_apply_apply, hdec0]
    refine ⟨hcOf_mem p, fun n ↦ ⟨fun hnot ↦ by rw [hAOf p n]; simp [hnot], fun hn ↦ ?_⟩, hQstep⟩
    have hAn : AOf p n = (true, a (decodeNodeReal (cOf p) n)) := by rw [hAOf p n]; simp only [hn,
        ↓reduceDIte]
    rw [hAn]
    refine ⟨rfl, ?_⟩
    let q := decodeNodeReal (cOf p) n
    have hqp : ltL q p := (modelCode_spec (hC_sub (hcOf_mem p))).1 n hn
    have hQq : (cantorInputHomeo (AOf q, q, wOf q), a q) ∈ Q' := by
      rw [ha_eq q]; exact hstep_mem _
    obtain ⟨k', m', hk', hslice'⟩ := hQ'_slice _ _ hQq
    simp only [Homeomorph.symm_apply_apply] at hslice'
    refine ⟨(k' - 1, m'), ?_⟩
    dsimp only
    have hwk' : linearSlice (k' - 1 + 1) m' (a q) = wOf q := by rwa [Nat.sub_add_cancel hk']
    rw [hwk']
    simp only [wOf, Homeomorph.symm_apply_apply]
    refine ⟨hcOf_mem q, fun j ↦ ⟨fun hnotj ↦ by rw [hAOf q j]; simp [hnotj], fun hj ↦ ?_⟩, hQq⟩
    let r := decodeNodeReal (cOf q) j
    have hrq : ltL r q := (modelCode_spec (hC_sub (hcOf_mem q))).1 j hj
    have hrp : ltL r p := (ltL_wellOrder hL).2.1 r q p hrq hqp
    obtain ⟨n', hn', hdecn'⟩ := (modelCode_spec (hC_sub (hcOf_mem p))).2.1 r hrp
    refine ⟨n', hn', hdecn', ?_⟩
    rw [hAOf q j, hAOf p n']
    simp only [hj, ↓reduceDIte, hn', hdecn', r]
  · intro hx
    obtain ⟨⟨k0, m⟩, hmem⟩ := mem_iUnion.mp hx
    dsimp only [mem_ofPred_eq] at hmem
    obtain ⟨hCmem, hPrev, hQmem⟩ := hmem
    let w := linearSlice (k0 + 1) m x
    let c := (cantorStateHomeo.symm w).1
    let A := (cantorStateHomeo.symm w).2
    let p := decodeNodeReal c 0
    have hc_eq : c = cOf p := hcOf_uniq p c hCmem
    have hA_eq : A = AOf p := by
      have hInd : ∀ q : Cantor, ltL q p →
          ∀ n : ℕ, isPrevRealNode c n → decodeNodeReal c n = q → A n = (true, a q) := by
        intro q
        induction q using hWF_ltL.induction with
        | h q ih =>
          intro hqp n hn hqn
          obtain ⟨hAn1, ⟨k0', m'⟩, hC', hAgree', hQ'n⟩ := (hPrev n).2 hn
          dsimp only at hC' hAgree' hQ'n
          let w' := linearSlice (k0' + 1) m' (A n).2
          let c' := (cantorStateHomeo.symm w').1
          let A' := (cantorStateHomeo.symm w').2
          have hc'_eq : c' = cOf q := hcOf_uniq q c' (hqn ▸ hC')
          have hA'_eq : A' = AOf q := by
            funext j
            by_cases hj : isPrevRealNode (cOf q) j
            · have hj' : isPrevRealNode c' j := hc'_eq.symm ▸ hj
              obtain ⟨n', hn', hdeq, hAj⟩ := (hAgree' j).2 hj'
              let r := decodeNodeReal (cOf q) j
              have hrq : ltL r q := (modelCode_spec (hC_sub (hcOf_mem q))).1 j hj
              have hrp : ltL r p := (ltL_wellOrder hL).2.1 r q p hrq hqp
              have hdeq' : decodeNodeReal c n' = r := by
                change decodeNodeReal c n' = decodeNodeReal c' j at hdeq
                rw [hdeq, hc'_eq]
              have hAn' : A n' = (true, a r) := ih r hrq hrp n' hn' hdeq'
              rw [hAOf q j]
              simp only [hj, dite_true]
              exact hAj.trans hAn'
            · have hj' : ¬ isPrevRealNode c' j := hc'_eq.symm ▸ hj
              rw [hAOf q j]
              simp only [hj, dite_false]
              exact (hAgree' j).1 hj'
          have hw'_eq : w' = wOf q := by
            have h1 : w' = cantorStateHomeo (c', A') := (cantorStateHomeo.apply_symm_apply w').symm
            rw [h1, hc'_eq, hA'_eq]
          have hQ'n2 : (cantorInputHomeo (AOf q, q, wOf q), (A n).2) ∈ Q' := by
            change (cantorInputHomeo (A', decodeNodeReal c n, w'), (A n).2) ∈ Q' at hQ'n
            rwa [hA'_eq, hqn, hw'_eq] at hQ'n
          have hAn2 : (A n).2 = a q := (hstep_uniq _ _ hQ'n2).trans (ha_eq q).symm
          exact Prod.ext hAn1 hAn2
      funext n
      by_cases hn : isPrevRealNode (cOf p) n
      · have hnc : isPrevRealNode c n := hc_eq.symm ▸ hn
        let q := decodeNodeReal c n
        have hqp : ltL q p := (modelCode_spec (hC_sub hCmem)).1 n hnc
        have hAn := hInd q hqp n hnc rfl
        rw [hAOf p n]
        simp only [hn, dite_true]
        simpa [q, hc_eq] using hAn
      · have hnc : ¬ isPrevRealNode c n := hc_eq.symm ▸ hn
        rw [hAOf p n]
        simp only [hn, dite_false]
        exact (hPrev n).1 hnc
    have hw_eq : w = wOf p := by
      have h1 : w = cantorStateHomeo (c, A) := (cantorStateHomeo.apply_symm_apply w).symm
      rw [h1, hc_eq, hA_eq]
    have hQmem2 : (cantorInputHomeo (AOf p, p, wOf p), x) ∈ Q' := by
      change (cantorInputHomeo (A, p, w), x) ∈ Q' at hQmem
      rwa [hA_eq, hw_eq] at hQmem
    exact ⟨p, (ha_eq p).trans (hstep_uniq _ _ hQmem2).symm⟩

/-- **Vidnyánszky's Coanalytic Induction Principle holds in `V = L`**
(`Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}`). -/
theorem vidnyanszkyCoanalyticInduction_of_satisfies_axL
    (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}) :
    TopologyByExample.VidnyanszkyCoanalyticInduction := by
  intro P _ _ hP R hRc hR_ext
  have : PolishSpace Cantor := polishSpace_cantor_local
  have : PolishSpace (Cantor × Cantor) := polishSpace_cantor2_local
  have : PolishSpace (ℕ → Bool × Cantor) := polishSpace_cantorSeq_local
  let _ : MeasurableSpace P := borel P
  have _ : BorelSpace P := ⟨rfl⟩
  let eP : P ≃ᵐ Cantor := PolishSpace.measurableEquivNatBoolOfNotCountable hP
  -- Uniformize `ModelCode` into `C`.
  obtain ⟨C, hCc, hC_sub, hC_uniq⟩ := exists_coanalytic_uniformization coanalytic_modelCode
  have hC_ex : ∀ p : Cantor, ∃! c : Cantor, (p, c) ∈ C :=
    fun p ↦ hC_uniq p (exists_modelCode_of_satisfies_axL hL p)
  let cOf : Cantor → Cantor := fun p ↦ (hC_ex p).choose
  have hcOf_mem : ∀ p, (p, cOf p) ∈ C := fun p ↦ (hC_ex p).choose_spec.1
  have hcOf_uniq : ∀ p c, (p, c) ∈ C → c = cOf p := fun p c hc ↦ (hC_ex p).choose_spec.2 c hc
  -- Build coanalytic step relation `Q` on `Cantor × Cantor` and uniformize into `Q'`.
  let Q : Set (Cantor × Cantor) :=
    {q | let inp := cantorInputHomeo.symm q.1
      (inp.1, eP.symm inp.2.1, q.2) ∈ R ∧
      ∃ k m : ℕ, 0 < k ∧ linearSlice k m q.2 = inp.2.2}
  have hQc : AnalyticSet Qᶜ := by
    let fR : Cantor × Cantor → (ℕ → Bool × Cantor) × P × Cantor := fun q ↦
      let inp := cantorInputHomeo.symm q.1
      (inp.1, eP.symm inp.2.1, q.2)
    have hfR : Measurable fR :=
      (continuous_fst.comp (cantorInputHomeo.symm.continuous.comp continuous_fst)).measurable.prodMk
        ((eP.symm.measurable.comp
          (continuous_fst.comp (continuous_snd.comp
            (cantorInputHomeo.symm.continuous.comp continuous_fst))).measurable).prodMk
          measurable_snd)
    have h1 : AnalyticSet {q : Cantor × Cantor | fR q ∈ R}ᶜ :=
      coanalytic_preimage_of_measurable hfR hRc
    have h2 : MeasurableSet {q : Cantor × Cantor |
        ∃ k m : ℕ, 0 < k ∧ linearSlice k m q.2 = (cantorInputHomeo.symm q.1).2.2} := by
      have heq : {q : Cantor × Cantor |
          ∃ k m : ℕ, 0 < k ∧ linearSlice k m q.2 = (cantorInputHomeo.symm q.1).2.2} =
          ⋃ p : ℕ × ℕ,
            {q : Cantor × Cantor |
              linearSlice (p.1 + 1) p.2 q.2 = (cantorInputHomeo.symm q.1).2.2} := by
        ext q
        simp only [mem_ofPred_eq, mem_iUnion, Prod.exists]
        exact ⟨fun ⟨k, m, hk, h⟩ ↦ ⟨k - 1, m, by rwa [Nat.sub_add_cancel hk]⟩,
          fun ⟨k0, m, h⟩ ↦ ⟨k0 + 1, m, Nat.succ_pos k0, h⟩⟩
      rw [heq]
      refine MeasurableSet.iUnion fun p ↦ measurableSet_eq_fun
        ((continuous_linearSlice (p.1 + 1) p.2).comp continuous_snd).measurable
        (continuous_snd.comp (continuous_snd.comp
          (cantorInputHomeo.symm.continuous.comp continuous_fst))).measurable
    exact coanalytic_inter h1 (coanalytic_of_measurableSet h2)
  obtain ⟨Q', hQ'c, hQ'_sub, hQ'_uniq⟩ := exists_coanalytic_uniformization hQc
  have hQ'_ex : ∀ u : Cantor, ∃! a : Cantor, (u, a) ∈ Q' := by
    intro u
    refine hQ'_uniq u ?_
    let inp := cantorInputHomeo.symm u
    obtain ⟨a, haR, k, m, hk, hslice⟩ := hR_ext inp.1 (eP.symm inp.2.1) inp.2.2
    exact ⟨a, haR, k, m, hk, funext hslice⟩
  let stepFun : Cantor → Cantor := fun u ↦ (hQ'_ex u).choose
  have hstep_mem : ∀ u, (u, stepFun u) ∈ Q' := fun u ↦ (hQ'_ex u).choose_spec.1
  have hstep_uniq : ∀ u a, (u, a) ∈ Q' → a = stepFun u :=
    fun u a ha ↦ (hQ'_ex u).choose_spec.2 a ha
  -- Define `a : Cantor → Cantor` by well-founded recursion along `ltL`.
  have hWF_ltL : WellFounded ltL := (ltL_wellOrder hL).2.2.2
  let a : Cantor → Cantor :=
    hWF_ltL.fix fun p rec ↦
      let c := cOf p
      let A : ℕ → Bool × Cantor := fun n ↦
        @dite _ (isPrevRealNode c n) (Classical.propDecidable _)
          (fun h ↦ (true, rec (decodeNodeReal c n) ((modelCode_spec (hC_sub (hcOf_mem p))).1 n h)))
          (fun _ ↦ (false, fun _ ↦ false))
      stepFun (cantorInputHomeo (A, p, cantorStateHomeo (c, A)))
  let AOf (p : Cantor) : ℕ → Bool × Cantor := fun n ↦
    @dite _ (isPrevRealNode (cOf p) n) (Classical.propDecidable _)
      (fun _ ↦ (true, a (decodeNodeReal (cOf p) n)))
      (fun _ ↦ (false, fun _ ↦ false))
  have ha_eq : ∀ p : Cantor,
      a p = stepFun (cantorInputHomeo (AOf p, p, cantorStateHomeo (cOf p, AOf p))) := by
    intro p
    dsimp only [a]
    rw [WellFounded.fix_eq]
  have hrange_eq : range a = vidnyanszkySet C Q' :=
    range_eq_vidnyanszkySet hL C Q' hC_sub cOf hcOf_mem hcOf_uniq stepFun hstep_mem hstep_uniq
      (fun u y h ↦ (hQ'_sub h).2) a AOf (fun _ _ ↦ rfl) ha_eq
  obtain ⟨lo, hlo⟩ := exists_linearOrder_ltL hL
  refine ⟨vidnyanszkySet C Q', Cantor, lo, eP.symm, a,
    coanalytic_vidnyanszkySet C Q' hCc hQ'c, eP.symm.surjective, hrange_eq, ?_⟩
  intro p
  refine ⟨AOf p, ?_, ?_, ?_⟩
  · intro q hqp
    obtain ⟨n, hn, hdec⟩ := (modelCode_spec (hC_sub (hcOf_mem p))).2.1 q ((hlo q p).mp hqp)
    exact ⟨n, by simp [AOf, hn, hdec]⟩
  · intro n v hnv
    by_cases hn : isPrevRealNode (cOf p) n
    · have hAn : AOf p n = (true, a (decodeNodeReal (cOf p) n)) := by simp only [dite_eq_ite, hn,
        ↓reduceIte, AOf]
      rw [hAn] at hnv
      exact ⟨decodeNodeReal (cOf p) n,
        (hlo _ p).mpr ((modelCode_spec (hC_sub (hcOf_mem p))).1 n hn), (Prod.mk.inj hnv).2⟩
    · have hAn : AOf p n = (false, fun _ ↦ false) := by simp only [dite_eq_ite, hn, ↓reduceIte, AOf]
      rw [hAn] at hnv
      exact absurd (Prod.mk.inj hnv).1 Bool.false_ne_true
  · have hQstep : (cantorInputHomeo (AOf p, p, cantorStateHomeo (cOf p, AOf p)), a p) ∈ Q' := by
      rw [ha_eq p]; exact hstep_mem _
    simpa only [Homeomorph.symm_apply_apply] using (hQ'_sub hQstep).1

end TopologyByExample.DescriptiveSetTheory
