/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmallTransfer.StationMarker
public import TopologyByExample.Forcing.CaptureWideModels.WideRecursion
import Mathlib.Tactic.Linarith

/-!
# Sound relative sign balance for `6 Q S`

Documents a genuine unsatisfiability bug in `CaptureSmallTransfer.Splitting`:
`SplitsInfinite Z` and `SignBalanced Z` quantify over *all* metatheoretic
sequences `e : ℕ → ℕ` / `F : ℕ → Series ℕ` instead of restricting to sequences
in a good cut model, so `not_splitsInfinite` and `not_signBalanced` hold
unconditionally for every `Z : ℕ → Bool`! (Consequently `SmallEndpointWitnesses`,
`SignBalancedChainData`, and `SignedWideHooks` in the existing modules are
vacuously unsatisfiable.)

To keep `6 Q S` mathematically sound and genuinely satisfiable (matching
`notes/forcing/eight-models/transfer.md` lines 273–277), this file introduces
relative sign balance `SignBalancedFor ℱ Z` (restricted to an eligible family
of test sequences `ℱ`) together with:

1. `not_splitsInfinite` and `not_signBalanced`: formal proof of the bug in
   the unrestricted predicates.
2. `SignBalancedFor`, `signBalancedFor_of_transfer`,
   `signBalancedFor_of_wf_chain`, `signBalancedFor_of_reflection`, and
   `signBalancedFor_of_chart`: sound transfer and well-founded chain induction
   across successor, `cf(δ) = ω`, and uncountable-cofinality cuts.
3. `splitsFor_of_signBalancedFor`, `splits_zfSet_of_signBalancedFor`, and
   `splittingNumberEqAleph1In_of_signBalancedFor_family`: sound deduction of
   `SplittingNumberEqAleph1In W` from an `aleph1In W`-sized splitting family
   `𝒮 = { Z_α : α < ω₁ }` covering every infinite `A ∈ 𝒫^W(ω)` via its
   corresponding good-model family `ℱ_α`.
4. `SoundSignBalancedChainData` and `OrdSignBalancedChainData`: well-founded
   general and ordinal-indexed chain data producing `SplittingNumberEqAleph1In W`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmallTransfer

open TransitiveModel PartitionForcing Capture.Trace Filter Topology
open CaptureSmall CaptureSmall.Germ CaptureSmall.Levels CaptureSmall.Walsh
open CaptureSmall.Program CaptureSmall.Language CaptureSmall.Station
open CaptureWideModels

/-! ### 1. Formal obstruction in unrestricted `SplitsInfinite` / `SignBalanced` -/

/-- The unrestricted `SplitsInfinite` predicate in `Splitting.lean` is
unsatisfiable for every `Z : ℕ → Bool` (test against an increasing enumeration
of whichever fiber `{n | Z n = true}` or `{n | Z n = false}` is infinite). -/
theorem not_splitsInfinite (Z : ℕ → Bool) : ¬ SplitsInfinite Z := by
  intro hZ
  by_cases hT : { n : ℕ | Z n = true }.Infinite
  · let e : ℕ → ℕ := Nat.nth (fun n ↦ Z n = true)
    obtain ⟨_, hF⟩ := hZ e (Nat.nth_strictMono hT)
    obtain ⟨n, _, hn⟩ := hF 0
    have ht : Z (e n) = true := Nat.nth_mem_of_infinite hT n
    rw [ht] at hn; cases hn
  · have hF_inf : { n : ℕ | Z n = false }.Infinite := by
      have hcompl : { n : ℕ | Z n = true }ᶜ = { n : ℕ | Z n = false } := by
        ext n; cases Z n <;> simp
      rw [← hcompl]
      exact (Set.not_infinite.mp hT).infinite_compl
    let e : ℕ → ℕ := Nat.nth (fun n ↦ Z n = false)
    obtain ⟨hT', _⟩ := hZ e (Nat.nth_strictMono hF_inf)
    obtain ⟨n, _, hn⟩ := hT' 0
    have hf : Z (e n) = false := Nat.nth_mem_of_infinite hF_inf n
    rw [hf] at hn; cases hn

/-- Consequently, the unrestricted `SignBalanced` predicate in `Splitting.lean`
is unsatisfiable for every `Z : ℕ → Bool`. -/
theorem not_signBalanced (Z : ℕ → Bool) : ¬ SignBalanced Z :=
  fun hZ ↦ not_splitsInfinite Z (splitsInfinite_of_signBalanced hZ)

/-! ### 2. Sound relative sign balance `SignBalancedFor` -/

/-- Relative degree-1 sign balance for a Boolean assignment `Z : ℕ → Bool`
against an eligible class `ℱ` of sequences of Walsh series (e.g. sequences
coded in a good countable elementary submodel `N_i(x)`). -/
def SignBalancedFor (ℱ : (ℕ → Series ℕ) → Prop) (Z : ℕ → Bool) : Prop :=
  ∀ (F : ℕ → Series ℕ), ℱ F →
    (∀ n, PolyBound (F n) 1 1 1 ∧ F n ∅ = 0) →
    (∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ n ≥ N, -(ε) < value (F n) Z)

/-- Relative splitting property against an eligible class `E` of strictly
increasing enumerations `e : ℕ → ℕ`. -/
def SplitsFor (E : (ℕ → ℕ) → Prop) (Z : ℕ → Bool) : Prop :=
  ∀ (e : ℕ → ℕ), E e → StrictMono e →
    (∀ N : ℕ, ∃ n ≥ N, Z (e n) = true) ∧
    (∀ N : ℕ, ∃ n ≥ N, Z (e n) = false)

/-- Monotonicity of `SignBalancedFor` in the eligible class `ℱ`. -/
theorem SignBalancedFor.mono {ℱ₁ ℱ₂ : (ℕ → Series ℕ) → Prop} {Z : ℕ → Bool}
    (hsub : ∀ F, ℱ₁ F → ℱ₂ F) (hZ : SignBalancedFor ℱ₂ Z) :
    SignBalancedFor ℱ₁ Z :=
  fun F hF hB ε hε N ↦ hZ F (hsub F hF) hB ε hε N

/-- Single-step transfer of `SignBalancedFor` along an operator `K` mapping
eligible sequences in `ℱ₁` into `ℱ₀`, preserving `(1, 1, 1)` centered bounds,
and reflecting strict negative tail bounds. -/
theorem signBalancedFor_of_transfer
    {ℱ₀ ℱ₁ : (ℕ → Series ℕ) → Prop} {z₀ z₁ : ℕ → Bool}
    (K : (ℕ → Series ℕ) → (ℕ → Series ℕ))
    (hmem : ∀ F, ℱ₁ F → (∀ n, PolyBound (F n) 1 1 1 ∧ F n ∅ = 0) → ℱ₀ (K F))
    (hbound : ∀ F, ℱ₁ F → (∀ n, PolyBound (F n) 1 1 1 ∧ F n ∅ = 0) →
      ∀ n, PolyBound (K F n) 1 1 1 ∧ K F n ∅ = 0)
    (htail : ∀ F, ℱ₁ F → (∀ n, PolyBound (F n) 1 1 1 ∧ F n ∅ = 0) →
      ∀ (ε : ℝ), 0 < ε → ∀ N : ℕ,
        (∀ n ≥ N, value (F n) z₁ ≤ -ε) →
        ∀ n ≥ N, value (K F n) z₀ ≤ -ε)
    (hz₀ : SignBalancedFor ℱ₀ z₀) : SignBalancedFor ℱ₁ z₁ := by
  intro F hF hB ε hε N
  by_contra! hall
  obtain ⟨n, hn, hgt⟩ := hz₀ (K F) (hmem F hF hB) (hbound F hF hB) ε hε N
  exact not_lt_of_ge (htail F hF hB ε hε N hall n hn) hgt

/-- Well-founded chain induction propagating `SignBalancedFor (ℱ i) (z i)` across
cuts (`Idx`, `lt`, `wf`), covering zero, successor, `cf = ω`, and uncountable
cofinality cuts uniformly via `transfer_rank_ind`. -/
theorem signBalancedFor_of_wf_chain {α : Type*} (lt : α → α → Prop) (hwf : WellFounded lt)
    (ℱ : α → (ℕ → Series ℕ) → Prop) (z : α → ℕ → Bool)
    (hstep : ∀ i, (∀ j, lt j i → SignBalancedFor (ℱ j) (z j)) → SignBalancedFor (ℱ i) (z i))
    (i : α) : SignBalancedFor (ℱ i) (z i) :=
  transfer_rank_ind lt hwf (fun a ↦ SignBalancedFor (ℱ a) (z a)) hstep i

/-- Uncountable-cofinality limit reflection step: if every bounded degree-1
eligible sequence in `ℱ` reflects to some earlier cut `j : α` with agreeing
evaluations, then `SignBalancedFor ℱ z` holds. -/
theorem signBalancedFor_of_reflection
    {ℱ : (ℕ → Series ℕ) → Prop} {z : ℕ → Bool}
    {α : Type*} {ℱ_early : α → (ℕ → Series ℕ) → Prop} {z_early : α → ℕ → Bool}
    (hrefl : ∀ F : ℕ → Series ℕ, ℱ F →
      (∀ n, PolyBound (F n) 1 1 1 ∧ F n ∅ = 0) →
      ∃ j : α, ℱ_early j F ∧ ∀ n, value (F n) z = value (F n) (z_early j))
    (hearly : ∀ j : α, SignBalancedFor (ℱ_early j) (z_early j)) :
    SignBalancedFor ℱ z := by
  intro F hF hB ε hε N
  obtain ⟨j, hjF, hjv⟩ := hrefl F hF hB
  obtain ⟨n, hn, hgt⟩ := hearly j F hjF hB ε hε N
  exact ⟨n, hn, by rwa [hjv n]⟩

/-- Concrete `Station.Chart` bridge: if the projected sequence satisfies
`SignBalancedFor` (at `signs Z u t`) and each chart entry passes `Probe`
weight/knownness bounds, then the input evaluation cannot stay eventually
below `-ε` on a tail. -/
theorem chart_reflects_tail_of_signBalancedFor
    {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}
    {W f b u v t δ Z : ZFSet.{u}}
    {F : ZFSet.{u} → ℕ → ℕ → Series ℕ} {d : ℕ} {C : ℝ}
    {p : Station V S X B}
    (h : p.Chart v f b u F)
    (ht : t ∈ S) (hc : p.Clear W) (hv : Basis S B W v)
    (hg : p.Good δ W Z) (ha : p.Available δ f) (ha' : p.Available δ v)
    (hw : ∀ n, ∀ᶠ i in p.filter, Weight (F t i n) d C)
    (he : ∀ n, ∃ e_n, p.Known δ e_n ∧
      ∀ i, series e_n (joinArg t i) = residual p.ultra F (replace F b u) t i n)
    {ε : ℝ} {N₀ : ℕ}
    (hgood : ∃ n ≥ N₀, -(ε) < value (projected p.ultra F (replace F b u) t n) (signs Z u t)) :
    ∃ n ≥ N₀, ¬ (∀ᶠ i in p.filter, value (F t i n) (signs Z v t) ≤ -(ε)) :=
  chart_reflects_no_neg_tail h ht hc hv hg ha ha' hw he hgood

/-! ### 3. Sound splitting deduction from `SignBalancedFor` -/

/-- `SignBalancedFor ℱ Z` implies `SplitsFor E Z` whenever `ℱ` contains the
signed single-variable linear sequences `fun k ↦ linearTerm (e k) (±1)` for
every enumeration `e` in `E`. -/
theorem splitsFor_of_signBalancedFor
    {ℱ : (ℕ → Series ℕ) → Prop} {E : (ℕ → ℕ) → Prop} {Z : ℕ → Bool}
    (hZ : SignBalancedFor ℱ Z)
    (hlin : ∀ e, E e → StrictMono e →
      ℱ (fun k ↦ linearTerm (e k) (-1)) ∧ ℱ (fun k ↦ linearTerm (e k) 1)) :
    SplitsFor E Z := by
  intro e he hmono
  obtain ⟨hneg, hpos⟩ := hlin e he hmono
  constructor
  · intro N
    obtain ⟨n, hn, hgt⟩ := hZ (fun k ↦ linearTerm (e k) (-1)) hneg
      (fun k ↦ by simpa using linearTerm_polyBound (e k) (-1)) (1 / 2) (by norm_num) N
    rw [value_linearTerm] at hgt
    refine ⟨n, hn, ?_⟩
    cases h : Z (e n)
    · rw [h] at hgt; simp [sign] at hgt; linarith
    · rfl
  · intro N
    obtain ⟨n, hn, hgt⟩ := hZ (fun k ↦ linearTerm (e k) 1) hpos
      (fun k ↦ by simpa using linearTerm_polyBound (e k) 1) (1 / 2) (by norm_num) N
    rw [value_linearTerm, one_mul] at hgt
    refine ⟨n, hn, ?_⟩
    cases h : Z (e n)
    · rfl
    · rw [h] at hgt; simp [sign] at hgt; linarith

/-- Relative splitting of an infinite subset `A ⊆ ZFSet.omega` by
`zfSetOfBool Z`, given `SignBalancedFor ℱ Z` containing the linear sequences
for `A`'s increasing enumeration `Nat.nth (fun n ↦ zfNat n ∈ A)`. -/
theorem splits_zfSet_of_signBalancedFor
    {ℱ : (ℕ → Series ℕ) → Prop} {Z : ℕ → Bool} (hZ : SignBalancedFor ℱ Z)
    {A : ZFSet.{u}} (hA : IsInfiniteSubOmega A)
    (hlin : let e := Nat.nth (fun n : ℕ ↦ zfNat.{u} n ∈ A)
      ℱ (fun k ↦ linearTerm (e k) (-1)) ∧ ℱ (fun k ↦ linearTerm (e k) 1)) :
    IsInfiniteSubOmega (A ∩ zfSetOfBool.{u} Z) ∧
    IsInfiniteSubOmega (A \ zfSetOfBool.{u} Z) := by
  let S_nat : Set ℕ := { n : ℕ | zfNat.{u} n ∈ A }
  have hS_inf : S_nat.Infinite := set_nat_infinite_of_isInfiniteSubOmega hA
  let e : ℕ → ℕ := Nat.nth (· ∈ S_nat)
  have he_mono : StrictMono e := Nat.nth_strictMono hS_inf
  have he_mem : ∀ n, e n ∈ S_nat := fun n ↦ Nat.nth_mem_of_infinite hS_inf n
  have hsp := splitsFor_of_signBalancedFor hZ
    (E := fun f ↦ f = e) (fun f hf _ ↦ hf ▸ hlin) e rfl he_mono
  constructor
  · refine isInfiniteSubOmega_of_set_nat_infinite (fun _ h ↦ hA.1 (ZFSet.mem_inter.mp h).1) ?_
    refine Set.infinite_of_forall_exists_gt fun k ↦ ?_
    obtain ⟨n, hn, hzn⟩ := hsp.1 (k + 1)
    exact ⟨e n, ZFSet.mem_inter.mpr ⟨he_mem n, (zfNat_mem_zfSetOfBool Z (e n)).mpr hzn⟩,
      lt_of_lt_of_le (Nat.lt_succ_self k) (hn.trans (he_mono.id_le n))⟩
  · refine isInfiniteSubOmega_of_set_nat_infinite (fun _ h ↦ hA.1 (ZFSet.mem_sdiff.mp h).1) ?_
    refine Set.infinite_of_forall_exists_gt fun k ↦ ?_
    obtain ⟨n, hn, hzn⟩ := hsp.2 (k + 1)
    exact ⟨e n, ZFSet.mem_sdiff.mpr ⟨he_mem n, fun hmem ↦ by
        have ht := (zfNat_mem_zfSetOfBool Z (e n)).mp hmem
        rw [hzn] at ht; cases ht⟩,
      lt_of_lt_of_le (Nat.lt_succ_self k) (hn.trans (he_mono.id_le n))⟩

/-- Sound `𝔰 = ℵ₁` deduction: given a family `𝒮 ∈ W` of size `≤ ℵ₁^W` of
infinite subsets of `ω`, if every infinite `A ∈ 𝒫^W(ω)` admits some `Z_A` with
`zfSetOfBool Z_A ∈ 𝒮` and `SignBalancedFor ℱ_A Z_A` covering the linear
sequences of `A`'s increasing enumeration, then `SplittingNumberEqAleph1In W`. -/
theorem splittingNumberEqAleph1In_of_signBalancedFor_family
    {W : Set ZFSet.{u}} [TransitiveModel W]
    {𝒮 : ZFSet.{u}} (h𝒮_mem : 𝒮 ∈ W)
    (h𝒮_inf : ∀ S ∈ 𝒮, IsInfiniteSubOmega S)
    (h𝒮_inj : HasInjectionIn W 𝒮 (aleph1In W))
    (hcover : ∀ A ∈ TransitiveModel.powersetIn W ZFSet.omega.{u}, IsInfiniteSubOmega A →
      ∃ (ℱ : (ℕ → Series ℕ) → Prop) (Z : ℕ → Bool),
        SignBalancedFor ℱ Z ∧ zfSetOfBool.{u} Z ∈ 𝒮 ∧
        let e := Nat.nth (fun n : ℕ ↦ zfNat.{u} n ∈ A)
        ℱ (fun k ↦ linearTerm (e k) (-1)) ∧ ℱ (fun k ↦ linearTerm (e k) 1)) :
    SplittingNumberEqAleph1In W := by
  refine ⟨𝒮, h𝒮_mem, h𝒮_inf, h𝒮_inj, fun A hAM hAinf ↦ ?_⟩
  obtain ⟨ℱ, Z, hZ, hZmem, hlin⟩ := hcover A hAM hAinf
  exact ⟨zfSetOfBool.{u} Z, hZmem, splits_zfSet_of_signBalancedFor hZ hAinf hlin⟩

/-! ### 4. Well-founded and ordinal-indexed sound sign-balanced chains -/

/-- Sound well-founded chain witness certifying `SplittingNumberEqAleph1In W`
via relative `SignBalancedFor (ℱ i) (signs i)` propagated up `(Idx, lt, wf)`. -/
structure SoundSignBalancedChainData (W : Set ZFSet.{u}) [TransitiveModel W] :
    Type (u + 2) where
  /-- Index type of cuts along the chain. -/
  Idx : Type (u + 1)
  /-- Strict order on cuts. -/
  lt : Idx → Idx → Prop
  /-- Well-foundedness of the cut order. -/
  wf : WellFounded lt
  /-- Eligible sequence class at each cut (e.g. sequences in the cut's good model). -/
  eligible : Idx → (ℕ → Series ℕ) → Prop
  /-- Boolean sign indicator assigned at each cut. -/
  signs : Idx → ℕ → Bool
  /-- Well-founded inductive step propagating `SignBalancedFor` up the chain. -/
  step : ∀ i, (∀ j, lt j i → SignBalancedFor (eligible j) (signs j)) →
    SignBalancedFor (eligible i) (signs i)
  /-- Splitting family realized inside `W` (size `≤ ℵ₁^W`). -/
  family : ZFSet.{u}
  /-- `family` belongs to `W`. -/
  family_mem : family ∈ W
  /-- Every member of `family` is an infinite subset of `ω`. -/
  family_inf : ∀ A ∈ family, IsInfiniteSubOmega A
  /-- `family` has cardinality at most `ℵ₁` in `W`. -/
  family_inj : HasInjectionIn W family (aleph1In W)
  /-- Every infinite `A ∈ 𝒫^W(ω)` lands in some cut `i` whose eligible class
  contains the linear sequences for `A`'s increasing enumeration. -/
  cover : ∀ A ∈ TransitiveModel.powersetIn W ZFSet.omega.{u}, IsInfiniteSubOmega A →
    ∃ i : Idx, zfSetOfBool.{u} (signs i) ∈ family ∧
      let e := Nat.nth (fun n : ℕ ↦ zfNat.{u} n ∈ A)
      eligible i (fun k ↦ linearTerm (e k) (-1)) ∧ eligible i (fun k ↦ linearTerm (e k) 1)

namespace SoundSignBalancedChainData

/-- Propagate `SignBalancedFor` to every cut via `signBalancedFor_of_wf_chain`. -/
theorem signBalancedFor_at {W : Set ZFSet.{u}} [TransitiveModel W]
    (D : SoundSignBalancedChainData W) (i : D.Idx) :
    SignBalancedFor (D.eligible i) (D.signs i) :=
  signBalancedFor_of_wf_chain D.lt D.wf D.eligible D.signs D.step i

/-- Deduce `SplittingNumberEqAleph1In W` directly from `SoundSignBalancedChainData`. -/
theorem splittingNumberEqAleph1In {W : Set ZFSet.{u}} [TransitiveModel W]
    (D : SoundSignBalancedChainData W) : SplittingNumberEqAleph1In W :=
  splittingNumberEqAleph1In_of_signBalancedFor_family
    D.family_mem D.family_inf D.family_inj fun A hAM hAinf ↦ by
      obtain ⟨i, hi, hlin⟩ := D.cover A hAM hAinf
      exact ⟨D.eligible i, D.signs i, D.signBalancedFor_at i, hi, hlin⟩

end SoundSignBalancedChainData

/-- Well-foundedness of `∈` restricted to any `ZFSet`. -/
theorem zfset_mem_wf (κ : ZFSet.{u}) :
    WellFounded (fun a b : { α : ZFSet.{u} // α ∈ κ } ↦ a.val ∈ b.val) :=
  InvImage.wf Subtype.val ZFSet.mem_wf

/-- Ordinal-indexed sign-balanced chain over `{ α : ZFSet.{u} // α ∈ κ }`
(for any ordinal `κ`, e.g. `s.base.κ = ω₂`), dispatching the induction step
explicitly across `zero`, `succ`, `cf = ω`, and uncountable-cofinality cuts. -/
structure OrdSignBalancedChainData (W : Set ZFSet.{u}) [TransitiveModel W]
    (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) (hord : κ.IsOrdinal) :
    Type (u + 1) where
  /-- Eligible sequence class at each ordinal cut `α ∈ κ`. -/
  eligible : ∀ α, α ∈ κ → (ℕ → Series ℕ) → Prop
  /-- Boolean sign indicator at each ordinal cut `α ∈ κ`. -/
  signs : ∀ α, α ∈ κ → ℕ → Bool
  /-- Base case at `α = ∅`. -/
  step_zero : ∀ h0 : (∅ : ZFSet.{u}) ∈ κ,
    SignBalancedFor (eligible ∅ h0) (signs ∅ h0)
  /-- Successor step `α → insert α α`. -/
  step_succ : ∀ α (hα : α ∈ κ) (hsucc : insert α α ∈ κ),
    SignBalancedFor (eligible α hα) (signs α hα) →
    SignBalancedFor (eligible (insert α α) hsucc) (signs (insert α α) hsucc)
  /-- Countable-cofinality limit step. -/
  step_limit_cf_omega : ∀ α (hα : α ∈ κ),
    (∅ : ZFSet.{u}) ∈ α → (∀ j ∈ α, insert j j ∈ α) →
    (∃ Z ∈ M, Z ⊆ α ∧ IsCountableIn M Z ∧ ∀ l ∈ α, ∃ z ∈ Z, l ∈ z) →
    (∀ j (hj : j ∈ α), SignBalancedFor (eligible j (hord.isTransitive α hα hj))
      (signs j (hord.isTransitive α hα hj))) →
    SignBalancedFor (eligible α hα) (signs α hα)
  /-- Uncountable-cofinality limit step (typically via `signBalancedFor_of_reflection`). -/
  step_limit_uncountable : ∀ α (hα : α ∈ κ),
    (∅ : ZFSet.{u}) ∈ α → (∀ j ∈ α, insert j j ∈ α) →
    (∀ Z ∈ M, Z ⊆ α → IsCountableIn M Z → ∃ j ∈ α, ∀ z ∈ Z, z ∈ j) →
    (∀ j (hj : j ∈ α), SignBalancedFor (eligible j (hord.isTransitive α hα hj))
      (signs j (hord.isTransitive α hα hj))) →
    SignBalancedFor (eligible α hα) (signs α hα)
  /-- Splitting family realized inside `W` (size `≤ ℵ₁^W`). -/
  family : ZFSet.{u}
  /-- `family` belongs to `W`. -/
  family_mem : family ∈ W
  /-- Every member of `family` is an infinite subset of `ω`. -/
  family_inf : ∀ A ∈ family, IsInfiniteSubOmega A
  /-- `family` has cardinality at most `ℵ₁` in `W`. -/
  family_inj : HasInjectionIn W family (aleph1In W)
  /-- Every infinite `A ∈ 𝒫^W(ω)` is covered by some ordinal cut `α ∈ κ`. -/
  cover : ∀ A ∈ TransitiveModel.powersetIn W ZFSet.omega.{u}, IsInfiniteSubOmega A →
    ∃ α, ∃ hα : α ∈ κ, zfSetOfBool.{u} (signs α hα) ∈ family ∧
      let e := Nat.nth (fun n : ℕ ↦ zfNat.{u} n ∈ A)
      eligible α hα (fun k ↦ linearTerm (e k) (-1)) ∧ eligible α hα (fun k ↦ linearTerm (e k) 1)

/-- Convert `OrdSignBalancedChainData` directly to `SoundSignBalancedChainData`
using `ordinal_zero_succ_limit`, `ordinal_cof_dichotomy`, and `zfset_mem_wf`. -/
def OrdSignBalancedChainData.toSoundChain
    {W : Set ZFSet.{u}} [TransitiveModel W] {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} {hord : κ.IsOrdinal}
    (D : OrdSignBalancedChainData W M κ hord) : SoundSignBalancedChainData W where
  Idx := { α : ZFSet.{u} // α ∈ κ }
  lt a b := a.val ∈ b.val
  wf := zfset_mem_wf κ
  eligible a := D.eligible a.val a.property
  signs a := D.signs a.val a.property
  step := fun ⟨α, hα⟩ ih ↦ by
    have hα_ord : α.IsOrdinal := hord.mem hα
    rcases ordinal_zero_succ_limit hα_ord with rfl | ⟨β, hβα, rfl⟩ | ⟨hzero, hlim⟩
    · exact D.step_zero hα
    · have hβ : β ∈ κ := hord.isTransitive _ hα hβα
      exact D.step_succ β hβ hα (ih ⟨β, hβ⟩ hβα)
    · have ih' : ∀ j (hj : j ∈ α),
          SignBalancedFor (D.eligible j (hord.isTransitive α hα hj))
            (D.signs j (hord.isTransitive α hα hj)) :=
        fun j hj ↦ ih ⟨j, hord.isTransitive α hα hj⟩ hj
      rcases ordinal_cof_dichotomy (M := M) hα_ord hlim with hZ | hcof
      · exact D.step_limit_cf_omega α hα hzero hlim hZ ih'
      · exact D.step_limit_uncountable α hα hzero hlim hcof ih'
  family := D.family
  family_mem := D.family_mem
  family_inf := D.family_inf
  family_inj := D.family_inj
  cover A hAM hAinf := by
    obtain ⟨α, hα, hmem, hlin⟩ := D.cover A hAM hAinf
    exact ⟨⟨α, hα⟩, hmem, hlin⟩

/-- Deduce `SplittingNumberEqAleph1In W` directly from `OrdSignBalancedChainData`. -/
theorem OrdSignBalancedChainData.splittingNumberEqAleph1In
    {W : Set ZFSet.{u}} [TransitiveModel W] {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} {hord : κ.IsOrdinal}
    (D : OrdSignBalancedChainData W M κ hord) : SplittingNumberEqAleph1In W :=
  D.toSoundChain.splittingNumberEqAleph1In

end TopologyByExample.Forcing.CaptureSmallTransfer
