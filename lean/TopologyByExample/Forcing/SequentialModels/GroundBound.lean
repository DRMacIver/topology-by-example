/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.ClosureOrdinals
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Preservation.Aleph2CC
import TopologyByExample.Forcing.Proper.CountableCover
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Ground-model bounds for functions on `ω₂`

If a poset has the `ℵ₂`-chain condition, then the witnesses below `ω₂` for a relation on `ω₂` which
is definable in the extension are bounded by a function of the ground model. For, each value of a
function in the extension has at most `ℵ₁` candidates. If the poset is proper, then an ordinal whose
countable subsets are bounded in the ground model has this property in the extension.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel MillerReflect PureDelta0

variable {M : CTM.{u}} (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}}

/-- The set `z` is a pair `(ρ, β)` in `σ` for the least possible `β`. -/
private def Least (z σ : ZFSet.{u}) : Prop :=
  z ∈ σ ∧ ∃ t ∈ z, ∃ ρ ∈ t, ∃ s ∈ z, ∃ β ∈ s, z = ZFSet.pair ρ β ∧
    ∀ β' ∈ β, ¬ ZFSet.pair ρ β' ∈ σ

private theorem least_def (z σ : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Least (ρ z) (ρ σ)) :=
  (mem z σ).and (bex z (bex 0 (bex (z + 2) (bex 0 ((isPair 2 0 (z + 4)).and
    (ball 0 (pair_mem 3 0 (σ + 5)).not))))))

private theorem least_iff {ρ β σ : ZFSet.{u}} : Least (ZFSet.pair ρ β) σ ↔
    ZFSet.pair ρ β ∈ σ ∧ ∀ β' ∈ β, ¬ ZFSet.pair ρ β' ∈ σ := by
  refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨-, -, ρ', -, -, -, β', -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · refine ⟨{ρ}, by simp [ZFSet.pair], ρ, by simp, {ρ, β}, by simp [ZFSet.pair], β, by simp,
      rfl, h⟩

/-- **The witnesses for a relation in the extension are bounded in the ground model.** -/
theorem exists_ground_bound (hcc : HasAleph2CC M.carrier P) (hG : IsGeneric P G)
    {H : ZFSet.{u} → ZFSet.{u} → Prop} (hH : Definable2 (M.extend P hG).carrier H)
    (hex : ∀ ρ ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, H ρ β) :
    ∃ g ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) (aleph2In M.carrier) g ∧
      ∀ ρ ∈ aleph2In M.carrier, ∃ β ∈ apply g ρ, H ρ β := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  have hκo : ZFSet.IsOrdinal κ := isOrdinal_aleph2In
  have hκκ := prod_mem hκ hκ
  have hPM := P.P_mem
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hreg : IsRegularCardinalIn M.carrier κ :=
    (isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)).1
  have h12 : aleph1In M.carrier ∈ κ := aleph1In_mem_aleph2In
  obtain ⟨σ, hσ, hσn, hσv⟩ : ZFSet.pairSep H κ κ ∈ (M.extend P hG).carrier :=
    pairSep_mem hH (hsub hκ) (hsub hκ)
  obtain ⟨E, hE, hEf, hEt⟩ := exists_forcing_relation M P (names := [σ]) (consts := [])
    (least_def 0 2).toPureFormula hκκ (by simpa using ⟨hσ, hσn⟩) (by simp)
  have hEf' {p ρ β : ZFSet.{u}} (h : ZFSet.pair p (ZFSet.pair ρ β) ∈ E) :
      p ∈ P.P ∧ ρ ∈ κ ∧ β ∈ κ ∧ ∀ A, IsGeneric P A → p ∈ A →
        Least (ZFSet.pair ρ β) (val A σ) := by
    obtain ⟨hp, hz, h⟩ := (hEf _ _).mp h
    exact ⟨hp, (ZFSet.pair_mem_prod.mp hz).1, (ZFSet.pair_mem_prod.mp hz).2, h⟩
  let R (ρ β : ZFSet.{u}) := ∃ p ∈ P.P, ZFSet.pair p (ZFSet.pair ρ β) ∈ E
  have hbound (ρ : ZFSet.{u}) (hρ : ρ ∈ κ) : ∃ b ∈ κ, ∀ β ∈ κ, R ρ β → β ∈ b := by
    have hρM := trans hκ hρ
    let X := ZFSet.sep (R ρ) κ
    have hX : X ∈ M.carrier := sep_mem_of_definable (by unfold R; zfdef) hκ
    have hXi : HasInjectionIn M.carrier X (aleph1In M.carrier) := by
      refine Singular.bound_by_cc P hcc hX
        (R := fun β p ↦ ZFSet.pair p (ZFSet.pair ρ β) ∈ E) (by zfdef)
        (fun β hβ ↦ (ZFSet.mem_sep.mp hβ).2) fun β hβ β' hβ' p _ q _ h h' ⟨r, hr, hrp, hrq⟩ ↦ ?_
      obtain ⟨A, hA, hrA⟩ := exists_generic M P hr
      obtain ⟨hp, -, hb, h⟩ := hEf' h
      obtain ⟨hq, -, hb', h'⟩ := hEf' h'
      obtain ⟨h2, h3⟩ := least_iff.mp (h A hA (hA.upward hrA hp hrp))
      obtain ⟨h4, h5⟩ := least_iff.mp (h' A hA (hA.upward hrA hq hrq))
      rcases (hκo.mem hb).mem_trichotomous (hκo.mem hb') with hl | hl | hl
      exacts [(h5 _ hl h2).elim, hl, (h3 _ hl h4).elim]
    obtain ⟨b, hb, h⟩ := regular_bound hκ hreg h12 hX hXi (P := fun x y ↦ x = y) (by zfdef)
      fun x hx ↦ ⟨x, (ZFSet.mem_sep.mp hx).1, rfl⟩
    refine ⟨b, hb, fun β hβ hR ↦ ?_⟩
    obtain ⟨y, hy, rfl⟩ := h β (ZFSet.mem_sep.mpr ⟨hβ, hR⟩)
    exact hy
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable
    (P := fun ρ b ↦ ∀ β ∈ κ, R ρ β → β ∈ b) hκ hκ (by unfold R; zfdef) hbound
  refine ⟨g, hg, hgf, fun ρ hρ ↦ ?_⟩
  -- The least witness.
  obtain ⟨β, hβ, hβm⟩ := ZFSet.regularity (ZFSet.sep (H ρ) κ) (by
    obtain ⟨β, hβ, h⟩ := hex ρ hρ
    exact fun h' ↦ ZFSet.notMem_empty β (h' ▸ ZFSet.mem_sep.mpr ⟨hβ, h⟩))
  obtain ⟨hβκ, hβH⟩ := ZFSet.mem_sep.mp hβ
  have hpair {ρ β : ZFSet.{u}} : ZFSet.pair ρ β ∈ val G σ ↔ ρ ∈ κ ∧ β ∈ κ ∧ H ρ β := by
    rw [hσv, ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, ha, b, hb, h, hH⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨ha, hb, hH⟩
    · exact fun ⟨ha, hb, hH⟩ ↦ ⟨ρ, ha, β, hb, rfl, hH⟩
  obtain ⟨p, hp, hpE⟩ := (hEt G hG (ZFSet.pair ρ β) (ZFSet.pair_mem_prod.mpr ⟨hρ, hβκ⟩)).mp
    (least_iff.mpr ⟨hpair.mpr ⟨hρ, hβκ, hβH⟩, fun β' hβ' h ↦ by
      obtain ⟨-, h4, h5⟩ := hpair.mp h
      exact ZFSet.notMem_empty β' (hβm ▸
        ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨h4, h5⟩, hβ'⟩)⟩)
  exact ⟨β, hgs ρ hρ β hβκ ⟨p, hG.subset hp, hpE⟩, hβH⟩

/-- **Boundedness of countable subsets passes to extensions by proper posets.** -/
theorem _root_.TopologyByExample.Forcing.MillerReflect.CountablyBounded.extend
    (hP : IsProperIn M.carrier P) (hG : IsGeneric P G) {α : ZFSet.{u}} (hα : α ∈ M.carrier)
    (h : CountablyBounded M.carrier α) : CountablyBounded (M.extend P hG).carrier α := by
  intro A hA hAα hc
  obtain ⟨B, hB, hBc, hAB⟩ := proper_countable_cover M P hP hG hα hA hAα hc
  have hBα := inter_mem hB hα
  obtain ⟨β, hβ, hs⟩ := h _ hBα (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
    (isCountableIn_of_subset hBα hB (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hBc)
  exact ⟨β, hβ, fun x hx ↦ hs (ZFSet.mem_inter.mpr ⟨hAB hx, hAα hx⟩)⟩

/-- Below the old `ω₂`, preservation of `ω₁` suffices for preserving uncountable
cofinality. Use an old injection into `ω₁` and bound the image of the new
countable set. -/
theorem MillerReflect.CountablyBounded.of_preserves {V N : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel N] {α : ZFSet.{u}} (h : CountablyBounded V α)
    (hα : α ∈ aleph2In V) (hsub : V ⊆ N) (he : aleph1In N = aleph1In V) :
    CountablyBounded N α := by
  intro A hA hs hc
  obtain ⟨f, hf, hi⟩ := hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hα
  have hf' := hsub hf
  obtain ⟨b, hb, hbound⟩ := exists_countable_bound hA hc
    (R := fun x i ↦ ZFSet.pair x i ∈ f) (by zfdef) fun x hx ↦ by
      rw [he]
      exact ⟨_, apply_mem_codomain hi.1 (hs hx),
        pair_apply_mem (isFunction_of_isFunc hi.1) ((dom_eq_of_isFunc hi.1).symm ▸ hs hx)⟩
  rw [he] at hb
  have hbV := trans aleph1In_mem hb
  let B := ZFSet.sep (fun x ↦ ∃ i ∈ b, ZFSet.pair x i ∈ f) α
  have hB : B ∈ V := sep_mem_of_definable (by zfdef) (trans aleph2In_mem hα)
  have hbc := isCountableIn_of_injective hB hbV (isCountableIn_of_mem_aleph1In hb)
    (R := fun i x ↦ ZFSet.pair x i ∈ f) (by zfdef) (fun _ hx ↦ (ZFSet.mem_sep.mp hx).2)
    fun i hi' x hx y hy ↦ hi.2 x (ZFSet.mem_sep.mp hx).1 y (ZFSet.mem_sep.mp hy).1 i
      (isOrdinal_aleph1In.mem_trans hi' hb)
  obtain ⟨β, hβ, ht⟩ := h B hB ZFSet.sep_subset hbc
  exact ⟨β, hβ, fun x hx ↦ ht (ZFSet.mem_sep.mpr ⟨hs hx, hbound x hx⟩)⟩

end TopologyByExample.Forcing
