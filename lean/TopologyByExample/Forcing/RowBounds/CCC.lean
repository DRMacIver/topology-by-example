/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Agreement
public import TopologyByExample.Forcing.Preservation.PropertyK
import TopologyByExample.Forcing.Combinatorics.DeltaSystem
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The comparison forcing has the Knaster property

Apply the delta-system lemma to the supports. Enlarge their common
root by the natural numbers before taking restrictions. There are
only countably many such restrictions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

namespace System

variable {V : Set ZFSet.{u}} [TransitiveModel V] (S : System V)

private theorem root {ρ : ZFSet.{u}} (hρ : ρ ∈ V)
    (hρf : ZFSet.IsFunc (aleph1In V) S.poset.P ρ) :
    ∃ W ∈ V, W ⊆ aleph1In V ∧ ¬ IsCountableIn V W ∧
    ∃ d ∈ V, IsCountableIn V d ∧ ZFSet.omega ⊆ d ∧
      ∀ ξ ∈ W, ∀ η ∈ W, ξ ≠ η → supp (apply ρ ξ) ∩ supp (apply ρ η) ⊆ d := by
  have hO := aleph1In_mem (M := V)
  have hκ := aleph2In_mem (M := V)
  obtain ⟨D, hD, hDf, hDs⟩ := exists_selector_of_definable hO (finSubsetsIn_mem hκ)
    (P := fun ξ d ↦ d = supp (apply ρ ξ)) (by unfold supp; zfdef) fun ξ hξ ↦ by
      have h := S.mem_iff.mp (apply_mem_codomain hρf hξ)
      exact ⟨_, mem_finSubsetsIn_of_finite hκ (supp_finite h.finite) h.supp_sub, rfl⟩
  obtain ⟨W, hW, hWO, hWc, r, hr, hrf, -, hWr⟩ :=
    exists_uncountable_delta_subset hO hκ hD not_isCountableIn_aleph1In hDf
  refine ⟨W, hW, hWO, hWc, _, union_mem hr omega_mem, isCountableIn_union hr omega_mem
    (isCountableIn_of_isFiniteIn hr hrf) isCountableIn_omega,
    fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz), fun ξ hξ η hη hne ↦ ?_⟩
  have he := hWr ξ hξ η hη hne
  rw [hDs ξ (hWO hξ), hDs η (hWO hη)] at he
  exact fun _ hz ↦ ZFSet.mem_union.mpr (.inl (he ▸ hz))

private theorem restriction {d p : ZFSet.{u}} (hd : d ∈ V) (hp : p ∈ S.poset.P) :
    restrict p (ZFSet.prod d d) ∈ finSubsetsIn V (entries d) := by
  have ht := S.mem_iff.mp hp
  refine mem_finSubsetsIn_of_finite (entries_mem hd)
    (ht.finite.subset fun _ hz ↦ (mem_restrict.mp hz).1) ?_
  intro z hz
  obtain ⟨h, x, hx, y, rfl⟩ := mem_restrict.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (ht.sub h)).2⟩

/-- Every sequence of length the first uncountable cardinal has an
uncountable subsequence of pairwise compatible conditions. -/
theorem knaster : HasPropertyKIn V S.poset := by
  intro ρ hρ hρf
  obtain ⟨W, hW, hWO, hWc, d, hd, hdc, hw, hWr⟩ := S.root hρ hρf
  have hce : IsCountableIn V (entries d) := isCountableIn_prod (prod_mem hd hd)
    (prod_mem omega_mem omega_mem) (isCountableIn_prod hd hd hdc hdc)
    (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega)
  have hE := entries_mem hd
  obtain ⟨c, hc, hu⟩ := exists_uncountable_fibre
    (R := fun c ξ ↦ c = restrict (apply ρ ξ) (ZFSet.prod d d))
    hW (finSubsetsIn_mem hE) hWc (isCountableIn_finSubsetsIn hE hce) (by zfdef) fun ξ hξ ↦
      ⟨_, S.restriction hd (apply_mem_codomain hρf (hWO hξ)), rfl⟩
  have hcV := trans (finSubsetsIn_mem hE) hc
  refine ⟨_, sep_mem_of_definable (by zfdef) hW, fun _ h ↦ hWO (ZFSet.mem_sep.mp h).1,
    hu, fun ξ hξ η hη ↦ ?_⟩
  obtain ⟨hx, hx'⟩ := ZFSet.mem_sep.mp hξ
  obtain ⟨hy, hy'⟩ := ZFSet.mem_sep.mp hη
  have hp := apply_mem_codomain hρf (hWO hx)
  by_cases he : ξ = η
  · exact he ▸ .refl hp
  exact S.compat hp (apply_mem_codomain hρf (hWO hy))
    (agree_of_restrict (hWr ξ hx η hy he) hw (hx'.symm.trans hy'))
    (agree_of_restrict (hWr η hy ξ hx (Ne.symm he)) hw (hy'.symm.trans hx'))

/-- The comparison forcing has the countable chain condition. -/
theorem ccc : HasCCC V S.poset := S.knaster.hasCCC

end System

end TopologyByExample.Forcing.RowBounds

end
