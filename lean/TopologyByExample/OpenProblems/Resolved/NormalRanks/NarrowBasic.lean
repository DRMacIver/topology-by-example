/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Square.Closure
public import TopologyByExample.Forcing.Preservation.Closed
public import TopologyByExample.Forcing.Poset.Superset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Small predecessor sets at the successor of a singular cardinal

An initial segment assigns each index a small set of predecessors. For
every ordinal in the domain some cofinal subset has each pair of its
points recorded by the later one. The witnesses are allowed to have
arbitrary cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Narrow

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The cardinal for the size bounds. -/
abbrev width (M : Set ZFSet.{u}) [TransitiveModel M] := alephOmegaIn M

/-- Length of the desired sequence. -/
abbrev height (M : Set ZFSet.{u}) [TransitiveModel M] := cardSuccIn M (width M)

theorem width_mem : width M ∈ M := alephOmegaIn_mem

theorem height_mem : height M ∈ M := cardSuccIn_mem width_mem

theorem width_inf : omega ⊆ width M := alephNatIn_subset_alephOmegaIn 0

theorem width_lt : width M ∈ height M :=
  mem_cardSuccIn_of_isOrdinal width_mem isOrdinal_alephOmegaIn

theorem height_reg : IsRegularCardinalIn M (height M) :=
  (isRegularCardinalIn_cardSuccIn width_mem isCardinalIn_alephOmegaIn width_inf).1

theorem height_ord : (height M).IsOrdinal := height_reg.1.1

theorem height_succ {δ : ZFSet.{u}} (hδ : δ ∈ height M) : zfSucc δ ∈ height M :=
  (isLimitOrdinal_of_isCardinalIn height_mem height_reg.1 height_reg.2.1).2.2 _ hδ

/-- The cofinal set of predecessors at an ordinal in the domain. -/
def Hits (M : Set ZFSet.{u}) (p δ : ZFSet.{u}) : Prop :=
  ∃ A ∈ M, A ⊆ δ ∧ (∀ γ ∈ δ, ∃ β ∈ A, γ ⊆ β) ∧
    ∀ β ∈ A, ∀ γ ∈ A, γ ∈ β → γ ∈ apply p β

/-- A value has cardinality less than ℵω. -/
def Small (M : Set ZFSet.{u}) [TransitiveModel M] (s : ZFSet.{u}) : Prop :=
  ∃ i ∈ width M, HasInjectionIn M s i

/-- The internal form of the principle used in the forcing extension. -/
def InModel (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (powersetIn M (width M)) (height M) ∧
    ∃ p ∈ M, IsFunc (height M) (powersetIn M (height M)) p ∧
      ∀ δ ∈ height M, Small M (apply p δ) ∧ Hits M p δ

variable {p q δ a : ZFSet.{u}}

theorem small_zero : Small M ∅ :=
  ⟨∅, width_inf omega_zero, hasInjectionIn_refl (empty_mem _)⟩

theorem hits_zero (M : Set ZFSet.{u}) [TransitiveModel M] (p : ZFSet.{u}) :
    Hits M p ∅ :=
  ⟨∅, empty_mem _, subset_rfl, fun _ h ↦ (notMem_empty _ h).elim,
    fun _ h ↦ (notMem_empty _ h).elim⟩

theorem hits_succ (hδ : δ ∈ M) (ho : δ.IsOrdinal) (p : ZFSet.{u}) :
    Hits M p (zfSucc δ) := by
  refine ⟨{δ}, singleton_mem hδ, fun _ h ↦ (mem_singleton.mp h).symm ▸ mem_zfSucc_self _,
    fun γ hγ ↦ ⟨δ, mem_singleton.mpr rfl, ?_⟩, ?_⟩
  · rcases mem_zfSucc.mp hγ with rfl | h
    · exact subset_rfl
    exact ho.subset_of_mem h
  · simp only [mem_singleton, forall_eq]
    exact fun h ↦ (mem_irrefl δ h).elim

omit [TransitiveModel M] in
theorem Hits.extend (h : Hits M p δ) (hp : IsFunction p) (hq : IsFunction q)
    (hsub : p ⊆ q) (hd : δ ⊆ dom p) : Hits M q δ := by
  obtain ⟨A, ha, hs, hc, he⟩ := h
  refine ⟨A, ha, hs, hc, fun β hβ γ hγ hlt ↦ ?_⟩
  rw [apply_eq_of_subset hp hq hsub (hd (hs hβ))]
  exact he _ hβ _ hγ hlt

/-- The requirement at a point of the domain of a condition. -/
def GoodAt (M : Set ZFSet.{u}) [TransitiveModel M] (p δ : ZFSet.{u}) : Prop :=
  apply p δ ⊆ δ ∧ Small M (apply p δ) ∧ Hits M p δ

/-- The conditions have nonempty successor domains, with last point below ℵω₊₁. -/
def Cond (M : Set ZFSet.{u}) [TransitiveModel M] (p : ZFSet.{u}) : Prop :=
  IsFunction p ∧ (∃ δ ∈ height M, dom p = zfSucc δ) ∧ ∀ β ∈ dom p, GoodAt M p β

theorem definable_hits : Definable2 M (Hits M) := by
  unfold Hits
  zfdef

theorem definable_small : Definable1 M (Small M) := by
  have := width_mem (M := M)
  unfold Small HasInjectionIn IsInjection
  zfdef

theorem definable_cond : Definable1 M (Cond M) := by
  have hh := height_mem (M := M)
  have hi : Definable1 M IsFunction :=
    (Delta0Pred.isFunction trans nonempty 0).toDefinable
  unfold Cond GoodAt zfSucc
  zfdef [hi, definable_hits, definable_small]

end TopologyByExample.Forcing.Narrow
