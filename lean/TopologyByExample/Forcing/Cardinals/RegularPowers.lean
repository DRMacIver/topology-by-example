/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.Regular
public import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Powers of regular cardinals

A function from `θ` into a regular cardinal `κ > θ` is bounded. So there are at most `κ` functions
from `θ` to `κ` if there are at most `κ` functions from `θ` to each member of `κ`; in particular,
if there are at most `κ⁺` functions from `θ ≤ κ` to `κ`, then there are at most `κ⁺` functions from
`θ` to `κ⁺`.

Assume GCH. If `κ` is a regular uncountable cardinal and `θ < κ`, then there are at most `κ`
functions from `θ` into a set of size `κ`, and at most `κ` subsets of size at most `θ` of such a
set. The cases for `ℵ₁`, `ℵ₂` and `ℵ₃` are stated separately.

This file was written by Gemini (Google's AI model), refactored by Antigravity (Google's AI model),
and rewritten by Claude (Anthropic's AI model), working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Let `κ` be an uncountable regular cardinal, and let `θ ∈ κ` be such that for every `δ ∈ κ` there
are at most `κ` functions from `θ` to `δ`. Then there are at most `κ` functions from `θ` to `κ`,
since each of them is bounded. -/
theorem hasInjectionIn_funsIn_of_regular {κ θ : ZFSet.{u}} (hκ : κ ∈ M)
    (hr : IsRegularCardinalIn M κ) (hθ : θ ∈ κ)
    (h : ∀ δ ∈ κ, HasInjectionIn M (funsIn M θ δ) κ) : HasInjectionIn M (funsIn M θ κ) κ := by
  have hθM := trans hκ hθ
  have hF := funsIn_mem hθM hκ
  refine hasInjectionIn_of_cover (R := fun δ f ↦ ∀ x ∈ θ, apply f x ∈ δ) hκ hr.1 hr.2.1 hF hκ
    (hasInjectionIn_refl hκ) (by zfdef) (fun f hf ↦ ?_) fun δ hδ ↦ ?_
  · obtain ⟨hf, hfn⟩ := (mem_funsIn hθM hκ).mp hf
    exact hr.2.2 θ hθ f hf hfn
  · have hδM := trans hκ hδ
    refine hasInjectionIn_trans (sep_mem_of_definable (by zfdef) hF) (funsIn_mem hθM hδM) hκ
      (hasInjectionIn_of_subset (sep_mem_of_definable (by zfdef) hF) fun f hf ↦ ?_) (h δ hδ)
    obtain ⟨hf, hb⟩ := ZFSet.mem_sep.mp hf
    obtain ⟨hf, hfn⟩ := (mem_funsIn hθM hκ).mp hf
    refine (mem_funsIn hθM hδM).mpr ⟨hf, fun z hz ↦ ?_, hfn.2⟩
    obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, apply_eq_of_mem (isFunction_of_isFunc hfn) hz ▸ hb x hx⟩

/-- Let `κ` be an infinite cardinal and let `θ` have size at most `κ`. If there are at most `κ⁺`
functions from `θ` to `κ`, then there are at most `κ⁺` functions from `θ` to `κ⁺`. -/
theorem hasInjectionIn_funsIn_cardSuccIn {κ θ : ZFSet.{u}} (hκM : κ ∈ M) (hκ : IsCardinalIn M κ)
    (hωκ : ZFSet.omega ⊆ κ) (hθ : θ ∈ cardSuccIn M κ)
    (h : HasInjectionIn M (funsIn M θ κ) (cardSuccIn M κ)) :
    HasInjectionIn M (funsIn M θ (cardSuccIn M κ)) (cardSuccIn M κ) := by
  have hs := cardSuccIn_mem hκM
  have hθM := trans hs hθ
  refine hasInjectionIn_funsIn_of_regular hs (isRegularCardinalIn_cardSuccIn hκM hκ hωκ).1 hθ
    fun δ hδ ↦ ?_
  have hδM := trans hs hδ
  exact hasInjectionIn_trans (funsIn_mem hθM hδM) (funsIn_mem hθM hκM) hs
    (hasInjectionIn_funsIn_of_codomain hθM hδM hκM (hasInjectionIn_of_mem_cardSuccIn hκM hδ)) h

/-! ### The generalized continuum hypothesis -/

/-- If `2 ^ μ = μ⁺`, then a set of at most `μ⁺` elements has at most `μ⁺` subsets of size at most
`μ`. -/
theorem hasInjectionIn_small_subsets_of_power {μ S X : ZFSet.{u}} (hμ : μ ∈ M)
    (hc : IsCardinalIn M μ) (hω : ZFSet.omega ⊆ μ)
    (hp : HasInjectionIn M (powersetIn M μ) (cardSuccIn M μ)) (hS : S ∈ M) (hX : X ∈ M)
    (hXν : HasInjectionIn M X (cardSuccIn M μ)) (hSX : ∀ A ∈ S, A ⊆ X)
    (h : ∀ A ∈ S, HasInjectionIn M A μ) : HasInjectionIn M S (cardSuccIn M μ) := by
  have hν := cardSuccIn_mem hμ
  have hμν := mem_cardSuccIn_of_isOrdinal hμ hc.1
  have hων := hω.trans ((isOrdinal_cardSuccIn hμ).isTransitive _ hμν)
  have hμμ := prod_mem hμ hμ
  have hXM := insert_mem hX hX
  have hfμ : HasInjectionIn M (funsIn M μ μ) (cardSuccIn M μ) :=
    hasInjectionIn_trans (funsIn_mem hμ hμ) (powersetIn_mem hμμ) hν
      (hasInjectionIn_funsIn_powersetIn_prod hμ hμ) (hasInjectionIn_trans (powersetIn_mem hμμ)
        (powersetIn_mem hμ) hν (hasInjectionIn_powersetIn_of_hasInjectionIn hμμ hμ
          (hasInjectionIn_card_prod_self hμ hc hω)) hp)
  have hXν' : HasInjectionIn M (insert X X) (cardSuccIn M μ) :=
    hasInjectionIn_insert_of_infinite hν (hasInjectionIn_of_subset omega_mem hων) hX hX hXν
  exact hasInjectionIn_trans hS (funsIn_mem hμ hXM) hν
    (hasInjectionIn_subsets_funsIn hS hX hμ hSX h)
    (hasInjectionIn_trans (funsIn_mem hμ hXM) (funsIn_mem hμ hν) hν
      (hasInjectionIn_funsIn_of_codomain hμ hXM hν hXν')
      (hasInjectionIn_funsIn_cardSuccIn hμ hc hω hμν hfμ))

/-- Under GCH, `|b| ^ |a| ≤ κ⁺` for an infinite cardinal `κ` and all sets `a` and `b` of size at
most `κ`. -/
theorem hasInjectionIn_funsIn_of_gch (hGCH : GCHIn M) {κ a b : ZFSet.{u}} (hκM : κ ∈ M)
    (hκ : IsCardinalIn M κ) (hωκ : ZFSet.omega.{u} ⊆ κ) (ha : a ∈ M) (hb : b ∈ M)
    (haκ : HasInjectionIn M a κ) (hbκ : HasInjectionIn M b κ) :
    HasInjectionIn M (funsIn M a b) (cardSuccIn M κ) := by
  have hab := prod_mem ha hb
  have hF := funsIn_mem ha hb
  have hS := cardSuccIn_mem hκM
  exact hasInjectionIn_trans hF (powersetIn_mem hab) hS
    (hasInjectionIn_funsIn_powersetIn_prod ha hb)
    (hasInjectionIn_trans (powersetIn_mem hab) (powersetIn_mem hκM) hS
      (hasInjectionIn_powersetIn_of_hasInjectionIn hab hκM
        (hasInjectionIn_prod_of_bounds hκM hκ hωκ ha hb haκ hbκ)) (hGCH κ hκM hκ hωκ))

/-- If `κ` is a regular uncountable cardinal in `M` and `GCHIn M` holds, then for every
`θ ∈ κ` and every `A ∈ M` injecting into `κ`, `funsIn M θ A` injects into `κ`. -/
theorem hasInjectionIn_funsIn_of_gch_regular (hGCH : GCHIn M)
    {κ θ A : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hθκ : θ ∈ κ) (hAM : A ∈ M) (hAκ : HasInjectionIn M A κ) :
    HasInjectionIn M (TransitiveModel.funsIn M θ A) κ := by
  have hθM := trans hκM hθκ
  have ho := hκReg.1.1
  refine hasInjectionIn_trans (funsIn_mem hθM hAM) (funsIn_mem hθM hκM) hκM
    (hasInjectionIn_funsIn_of_codomain hθM hAM hκM hAκ)
    (hasInjectionIn_funsIn_of_regular hκM hκReg hθκ fun δ hδ ↦ ?_)
  -- the functions from `θ` to `δ` are subsets of a product of size at most `μ < κ`
  have hδM := trans hκM hδ
  have hn := union_mem_of_isOrdinal ho (union_mem_of_isOrdinal ho hWκ hθκ) hδ
  obtain ⟨μ, hμ, hμM, hc, hωμ, hnμ⟩ := exists_infinite_cardinal_mem hκM ho hn fun z hz ↦ by
    simp [hz]
  have hsub {x : ZFSet.{u}} (h : x ⊆ ZFSet.omega ∪ θ ∪ δ) (hxM : x ∈ M) : HasInjectionIn M x μ :=
    hasInjectionIn_trans hxM (trans hκM hn) hμM (hasInjectionIn_of_subset hxM h) hnμ
  have hp := prod_mem hθM hδM
  have hP := powersetIn_mem hp
  have hPμ := powersetIn_mem hμM
  refine hasInjectionIn_trans (funsIn_mem hθM hδM) hP hκM
    (hasInjectionIn_funsIn_powersetIn_prod hθM hδM) (hasInjectionIn_trans hP hPμ hκM
      (hasInjectionIn_powersetIn_of_hasInjectionIn hp hμM (hasInjectionIn_prod_of_bounds hμM hc hωμ
        hθM hδM (hsub (fun z hz ↦ by simp [hz]) hθM) (hsub (fun z hz ↦ by simp [hz]) hδM)))
      (hasInjectionIn_trans hPμ (cardSuccIn_mem hμM) hκM (hGCH μ hμM hc hωμ)
        (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hκM hμM (hκReg.1.2 μ hμ))))

/-- Under GCH, let `κ` be a regular uncountable cardinal and `θ ∈ κ`. A set of subsets of `X`, all
of size at most `θ`, has size at most `κ` if `X` has size at most `κ`. -/
theorem hasInjectionIn_subsets_of_gch_regular (hGCH : GCHIn M) {κ θ S X : ZFSet.{u}} (hκM : κ ∈ M)
    (hκReg : IsRegularCardinalIn M κ) (hWκ : ZFSet.omega.{u} ∈ κ) (hθκ : θ ∈ κ) (hSM : S ∈ M)
    (hXM : X ∈ M) (hXκ : HasInjectionIn M X κ) (hSX : ∀ A ∈ S, A ⊆ X)
    (hS : ∀ A ∈ S, HasInjectionIn M A θ) : HasInjectionIn M S κ := by
  have hi := insert_mem hXM hXM
  have hω := hasInjectionIn_of_subset (M := M) omega_mem (hκReg.1.1.isTransitive _ hWκ)
  exact hasInjectionIn_trans hSM (funsIn_mem (trans hκM hθκ) hi) hκM
    (hasInjectionIn_subsets_funsIn hSM hXM (trans hκM hθκ) hSX hS)
    (hasInjectionIn_funsIn_of_gch_regular hGCH hκM hκReg hWκ hθκ hi
      (hasInjectionIn_insert_of_infinite hκM hω hXM hXM hXκ))

/-- Under `GCHIn M`, for any regular uncountable cardinal `κ ∈ M` and `A ∈ M` with
`HasInjectionIn M A κ`, the set `cntSubsetsIn M A` of countable subsets of `A` injects into `κ`. -/
theorem hasInjectionIn_cntSubsetsIn_of_gch_regular (hGCH : GCHIn M) {κ A : ZFSet.{u}}
    (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    (hAM : A ∈ M) (hAInj : HasInjectionIn M A κ) :
    HasInjectionIn M (cntSubsetsIn M A) κ :=
  hasInjectionIn_subsets_of_gch_regular hGCH hκM hκReg hWκLt hWκLt (cntSubsetsIn_mem hAM) hAM hAInj
    (fun _ h ↦ ((mem_cntSubsetsIn hAM).mp h).2.1) fun _ h ↦ ((mem_cntSubsetsIn hAM).mp h).2.2

/-- Under `GCHIn M`, `funsIn M ω₁^M ω₂^M` injects into `ω₂^M`. -/
theorem hasInjectionIn_funsIn_aleph1_aleph2_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) (aleph2In M)) (aleph2In M) :=
  have h := isRegularCardinalIn_alephNatIn (M := M) 1
  hasInjectionIn_funsIn_of_gch_regular hGCH aleph2In_mem h.1 h.2 aleph1In_mem_aleph2In aleph2In_mem
    (hasInjectionIn_refl aleph2In_mem)

/-- Under `GCHIn M`, `funsIn M ω ω₂^M` injects into `ω₂^M`. -/
theorem hasInjectionIn_funsIn_omega_aleph2_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph2In M)) (aleph2In M) :=
  have h := isRegularCardinalIn_alephNatIn (M := M) 1
  hasInjectionIn_funsIn_of_gch_regular hGCH aleph2In_mem h.1 h.2 h.2 aleph2In_mem
    (hasInjectionIn_refl aleph2In_mem)

/-- Under `GCH`, `|funsIn M ω₂ ω₂| ≤ ℵ₃`. -/
theorem hasInjectionIn_funsIn_aleph2_aleph2_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph2In M) (aleph2In M)) (aleph3In M) :=
  hasInjectionIn_funsIn_of_gch hGCH aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
    aleph2In_mem aleph2In_mem (hasInjectionIn_refl aleph2In_mem) (hasInjectionIn_refl aleph2In_mem)

/-- Under `GCH`, a set of subsets of `X` which all have size at most `ℵ₁` has size at most `ℵ₂`, if
`X` has size at most `ℵ₂`. -/
theorem hasInjectionIn_aleph2_of_small_subsets_of_gch (hGCH : GCHIn M) {S X : ZFSet.{u}}
    (hSM : S ∈ M) (hXM : X ∈ M) (hX2 : HasInjectionIn M X (aleph2In M))
    (hSub : S ⊆ TransitiveModel.powersetIn M X)
    (hSmall : ∀ A ∈ S, HasInjectionIn M A (aleph1In M)) : HasInjectionIn M S (aleph2In M) :=
  have h := isRegularCardinalIn_alephNatIn (M := M) 1
  hasInjectionIn_subsets_of_gch_regular hGCH aleph2In_mem h.1 h.2 aleph1In_mem_aleph2In hSM hXM hX2
    (fun _ hA ↦ ((mem_powersetIn hXM).mp (hSub hA)).2) hSmall

end TopologyByExample.Forcing
