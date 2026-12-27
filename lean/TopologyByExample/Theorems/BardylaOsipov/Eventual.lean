/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BardylaOsipov.Plank
public import TopologyByExample.Cardinals.TinyBundle004
import Mathlib.Topology.Order.MonotoneConvergence

/-!
# Eventual constancy under a pseudocharacter bound

A continuous map on a sufficiently long ordinal interval is constant on a
tail. Pairs with distinct images, chosen past all their predecessors,
would converge to the same point. At their common limit we only have to
bound the thresholds for a family of open sets isolating one image point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology Cardinal Order

namespace TopologyByExample.BardylaOsipov

open Cardinals

variable {κ : Cardinal.{0}} {R : Type} [TopologicalSpace R] [T1Space R]

/-- Convergence along a linear order in which every family of at most κ
elements is bounded forces eventual equality at points of pseudocharacter ≤ κ. -/
theorem eventually_eq_of_tendsto {L : Type} [LinearOrder L] [Nonempty L] (hκ : ℵ₀ ≤ κ)
    (hL : ∀ {ι : Type}, #ι ≤ κ → ∀ u : ι → L, BddAbove (range u))
    (hR : pseudocharacter R ≤ κ) {f : L → R} {y : R} (hf : Tendsto f atTop (𝓝 y)) :
    ∀ᶠ i in atTop, f i = y := by
  obtain ⟨U, ho, he, hc⟩ := (pseudocharacter_le_iff hκ).mp hR y
  have h : ∀ u : U, ∃ i : L, ∀ j ≥ i, f j ∈ u.val := by
    intro u
    have hy : y ∈ ⋂₀ U := he.symm ▸ mem_singleton y
    exact eventually_atTop.1 (hf.eventually ((ho _ u.property).mem_nhds
      (mem_sInter.1 hy _ u.property)))
  choose i hi using h
  obtain ⟨b, hb⟩ := hL hc i
  refine eventually_atTop.2 ⟨b, fun j hj ↦ mem_singleton_iff.mp ?_⟩
  rw [← he]
  exact mem_sInter.2 fun u hu ↦ hi ⟨u, hu⟩ j ((hb (mem_range_self _)).trans hj)

variable {M : Type} [CompleteLinearOrder M] [TopologicalSpace M] [OrderTopology M]

/-- If no set of at most κ⁺ points below the top is cofinal, continuous maps
from the interval below the top into a T₁ space of pseudocharacter at most κ
are constant on a tail. -/
theorem eventually_const_of_pseudocharacter [Nontrivial M] (hκ : ℵ₀ ≤ κ)
    (hM : ∀ {ι : Type}, #ι ≤ succ κ → SupLtTop M ι) (hR : pseudocharacter R ≤ κ)
    {f : Iio (⊤ : M) → R} (hf : Continuous f) : ∃ y, ∀ᶠ x in atTop, f x = y := by
  by_contra h
  have step : ∀ z : Iio (⊤ : M), ∃ x, z ≤ x ∧ f x ≠ f z := by
    intro z
    by_contra! hc
    exact h ⟨f z, eventually_atTop.2 ⟨z, hc⟩⟩
  choose next hle hne using step
  let L := (succ κ).ord.ToType
  have hr := isRegular_succ hκ
  have : Nonempty L := nonempty_ord_toType hr.ne_zero
  have : NoMaxOrder L := noMaxOrder_toType hr
  have hc : #L = succ κ := mk_ord_toType _
  let I := Iio (⊤ : M)
  let bound (i : L) (v : ∀ j : L, j < i → I) : I :=
    ⟨⨆ j : Iio i, (next (v j j.property)).val,
      hM ((mk_set_le (Iio i)).trans_eq hc) _ fun j ↦ (next (v j j.property)).property⟩
  let u : L → I := wellFounded_lt.fix bound
  let a : L → M := fun i ↦ (u i).val
  let b : L → M := fun i ↦ (next (u i)).val
  have hab (i) : a i ≤ b i := hle _
  have hba {i j} (hij : i < j) : b i ≤ a j := by
    have hj : u j = bound j (fun k _ ↦ u k) := WellFounded.fix_eq _ _ _
    unfold a
    rw [hj]
    exact le_iSup (fun k : Iio j ↦ b k) ⟨i, hij⟩
  have ha : Monotone a := monotone_iff_forall_lt.mpr fun i _ hij ↦ (hab i).trans (hba hij)
  have hb : Monotone b := monotone_iff_forall_lt.mpr fun _ j hij ↦ (hba hij).trans (hab j)
  have he : ⨆ i, b i = ⨆ i, a i := by
    apply le_antisymm _ (iSup_mono hab)
    refine iSup_le fun i ↦ ?_
    obtain ⟨j, hj⟩ := exists_gt i
    exact (hba hj).trans (le_iSup a j)
  let z : I := ⟨⨆ i, a i, hM hc.le a fun i ↦ (u i).property⟩
  have ta : Tendsto u atTop (𝓝 z) := by
    rw [tendsto_subtype_rng]
    exact tendsto_atTop_iSup ha
  have tb : Tendsto (fun i ↦ next (u i)) atTop (𝓝 z) := by
    rw [tendsto_subtype_rng]
    change Tendsto b atTop (𝓝 (⨆ i, a i))
    rw [← he]
    exact tendsto_atTop_iSup hb
  have hL : ∀ {ι : Type}, #ι ≤ κ → ∀ v : ι → L, BddAbove (range v) :=
    fun {_} hi ↦ bddAbove_range_toType hr (hi.trans_lt (lt_succ _))
  obtain ⟨i, hi, hi'⟩ :=
    ((eventually_eq_of_tendsto hκ hL hR ((hf.tendsto _).comp ta)).and
      (eventually_eq_of_tendsto hκ hL hR ((hf.tendsto _).comp tb))).exists
  exact hne (u i) (hi'.trans hi.symm)

end TopologyByExample.BardylaOsipov
