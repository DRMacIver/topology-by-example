/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Defs
public import TopologyByExample.Forcing.MartinAxiom.Centred
public import TopologyByExample.Forcing.RandomSouslin.Unbounded
public import TopologyByExample.Forcing.OrbitProduct.Basic

/-!
# A test for compatibility at finitely many coordinates

Thin a family of conditions on an unbounded set of indices. Ask that along every uniform
ultrafilter on the resulting set, almost every condition be compatible with almost every
condition. The test persists under further thinning. At a σ-centred coordinate it suffices
to choose one centred class.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitProduct

open TransitiveModel Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R J Z : ZFSet.{u}}

local notation "W" => aleph1In V

/-- Two coordinate values have a common extension. -/
@[expose] def Meet (O R i j : ZFSet.{u}) : Prop :=
  ∃ k ∈ O, ZFSet.pair k i ∈ R ∧ ZFSet.pair k j ∈ R

/-- Almost all pairs are compatible for any uniform ultrafilter on these indices. -/
@[expose] def Large (V : Set ZFSet.{u}) [TransitiveModel V] (J : ZFSet.{u})
    (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ U, IsUniformUltrafilterIn V U → J ∈ U → ∀ 𝒰 : Ultrafilter ZFSet.{u},
    (∀ X ∈ U, ∀ᶠ i in 𝒰, i ∈ X) → ∀ᶠ i in 𝒰, ∀ᶠ j in 𝒰, P i j

theorem Large.mono {P : ZFSet.{u} → ZFSet.{u} → Prop} {I : ZFSet.{u}}
    (h : Large V J P) (hj : J ∈ V) (hs : J ⊆ W) (hi : I ⊆ J) : Large V I P :=
  fun U hu hk ↦ h U hu (hu.upward _ hk _ hj hs hi)

/-- Restrict the indices to one centred class. -/
theorem centred {P : ForcingPoset V} (hp : P.P = W) (hr : P.le = R) (hs : IsSigmaCentredIn V P)
    (hj : J ∈ V) (hsub : J ⊆ W) (hc : IsCofinalAleph1In V J)
    (hz : Z ∈ V) (hf : ZFSet.IsFunc J W Z) :
    ∃ K ∈ V, K ⊆ J ∧ IsCofinalAleph1In V K ∧
      Large V K fun i j ↦ Meet W R (apply Z i) (apply Z j) := by
  obtain ⟨C, hC, hcnt, hcent, hcov⟩ := hs
  obtain ⟨B, hb, hkc⟩ := hc.exists_fibre hj hsub hC hcnt
    (K := fun i B ↦ apply Z i ∈ B) (by zfdef) fun i hi ↦
      hcov _ (hp.symm ▸ apply_mem_codomain hf hi)
  have hv := trans hC hb
  refine ⟨_, sep_mem_of_definable (by zfdef) hj, ZFSet.sep_subset, hkc, ?_⟩
  intro U _ hk 𝒰 he
  refine (he _ hk).mono fun i hi ↦ (he _ hk).mono fun j hj' ↦ ?_
  have hi' := (ZFSet.mem_sep.mp hi).2
  have hj'' := (ZFSet.mem_sep.mp hj').2
  have hpq := upair_mem (trans hv hi') (trans hv hj'')
  obtain ⟨k, hkp, hl⟩ := (hcent B hb).2 _ hpq
    (fun x hx ↦ (ZFSet.mem_pair.mp hx).elim (· ▸ hi') (· ▸ hj''))
    (isFiniteIn_of_finite hpq ((Set.toFinite {apply Z i, apply Z j}).subset
      fun _ hx ↦ ZFSet.mem_pair.mp hx))
  subst R
  exact ⟨k, hp ▸ hkp, hl _ (ZFSet.mem_pair.mpr (.inl rfl)), hl _ (ZFSet.mem_pair.mpr (.inr rfl))⟩

end TopologyByExample.Forcing.OrbitProduct
