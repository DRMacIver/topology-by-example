/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.RealCodes
public import TopologyByExample.Forcing.IndependentSplitting.Extension

/-!
# Decisions of natural numbers in a generic extension

For a function from a numbered type to the natural numbers in an extension, we take a
table of decisions for the members of its graph. Below one member of the generic filter,
decisions are dense at every argument. Moreover, a ground model test passed at every
argument in the extension is passed by all decisions below one such condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller IndependentSplitting

variable {U V : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel V]
  {P R Y : ZFSet.{u}} {H : Set ZFSet.{u}} {α : Type} [Coded α]

/-- The condition `p` decides the value at `i` to be `v` according to the table `Y`. -/
def Decides (Y p : ZFSet.{u}) (i : α) (v : ℕ) : Prop := ZFSet.pair p (en (i, v)) ∈ Y

theorem definable_decides {p : (ℕ → ZFSet.{u}) → ZFSet.{u}} {i : (ℕ → ZFSet.{u}) → α}
    {v : (ℕ → ZFSet.{u}) → ℕ} (hY : Y ∈ U) (hp : DefTerm U p)
    (hi : Term U i) (hv : Term U v) :
    DefinablePred U fun ρ ↦ Decides Y (p ρ) (i ρ) (v ρ) :=
  .mem' (hp.pair (defTerm_en (hi.prodMk hv))) (.const hY)

/-- For every stronger condition and every argument there is a further extension
deciding the value at that argument. -/
def DenseDecisions (α : Type) [Coded α] (P R Y p : ZFSet.{u}) : Prop :=
  ∀ q ∈ P, ZFSet.pair q p ∈ R → ∀ i : α, ∃ s ∈ P, ZFSet.pair s q ∈ R ∧
    ∃ v, Decides Y s i v

theorem exists_table_dense (hX : IsGenExt U V P R H) {f : α → ℕ}
    (hf : Real V {p : α × ℕ | p.2 = f p.1}) :
    ∃ Y ∈ U, IsTable P R H (aleph1In U) (st {p : α × ℕ | p.2 = f p.1}) Y ∧
      ∃ p ∈ H, DenseDecisions α P R Y p := by
  obtain ⟨Y, hY, hT⟩ := hX.exists_table hf
  refine ⟨Y, hY, hT, ?_⟩
  have hP := hX.P_mem
  have hR := hX.R_mem
  let Φ (q : ZFSet.{u}) :=
    ∃ i : α, ¬ ∃ s ∈ P, ZFSet.pair s q ∈ R ∧ ∃ v, Decides Y s i v
  have hΦ : Definable1 U Φ :=
    ex_coded (.not (.bex' (.const hP) (.and (by zfdef)
      (ex_coded (definable_decides hY (.var 1) (.ofDef (.var 2)) (.ofDef (.var 0)))))))
  have h : ∀ q ∈ H, ¬ Φ q := by
    rintro q hq ⟨i, hi⟩
    obtain ⟨r, hr, hrD⟩ := (hT.mem_iff _ (omega_subset_aleph1In
      (en_mem_omega (i, f i)))).mp (en_mem_st.mpr rfl)
    obtain ⟨s, hs, hsq, hsr⟩ := hX.directed q hq r hr
    exact hi ⟨s, hX.subset s hs, hsq, f i,
      hT.mono r (hX.subset r hr) s (hX.subset s hs) _ hsr hrD⟩
  obtain ⟨p, hp, hd⟩ := hX.exists_avoiding hΦ h
  exact ⟨p, hp, fun q hq hqp i ↦ not_not.mp fun hi ↦ hd q hq hqp ⟨i, hi⟩⟩

/-- Apply a ground model test to future decisions, staying below any given condition
of the generic filter. -/
theorem exists_below_passing (hX : IsGenExt U V P R H) {f : α → ℕ}
    (hY : Y ∈ U) (hT : IsTable P R H (aleph1In U) (st {p : α × ℕ | p.2 = f p.1}) Y)
    {T : ZFSet.{u} → α → ℕ → Prop}
    (hTest : DefinablePred U fun ρ ↦ T (ρ 2) (de α (ρ 1)) (de ℕ (ρ 0)))
    (h : ∀ q ∈ H, ∀ i, T q i (f i))
    {p₀ : ZFSet.{u}} (hp₀ : p₀ ∈ H) :
    ∃ p ∈ H, ZFSet.pair p p₀ ∈ R ∧ ∀ q ∈ P, ZFSet.pair q p ∈ R →
      ∀ i v, Decides Y q i v → T q i v := by
  let Φ (q : ZFSet.{u}) := ∃ i v, Decides Y q i v ∧ ¬ T q i v
  have hΦ : Definable1 U Φ :=
    ex_coded (ex_coded (.and
      (definable_decides hY (.var 2) (.ofDef (.var 1)) (.ofDef (.var 0)))
      hTest.not))
  have ha : ∀ q ∈ H, ¬ Φ q := by
    rintro q hq ⟨i, v, hd, hb⟩
    have hv : v = f i := en_mem_st.mp <| (hT.mem_iff _ (omega_subset_aleph1In
      (en_mem_omega (i, v)))).mpr ⟨q, hq, hd⟩
    exact hb (hv ▸ h q hq i)
  obtain ⟨r, hr, hrΦ⟩ := hX.exists_avoiding hΦ ha
  obtain ⟨p, hp, hp₀', hpr⟩ := hX.directed p₀ hp₀ r hr
  refine ⟨p, hp, hp₀', fun q hq hqp i v hd ↦ ?_⟩
  exact not_not.mp fun hb ↦ hrΦ q hq (hX.le_trans q hq p (hX.subset p hp) r
    (hX.subset r hr) hqp hpr) ⟨i, v, hd, hb⟩

end TopologyByExample.RandomAutomorphisms
