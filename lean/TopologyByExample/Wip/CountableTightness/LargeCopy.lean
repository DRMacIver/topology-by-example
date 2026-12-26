/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.ProperFormula
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Constructible.Condensation
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.ElementarySeparation

/-!
# Copies of posets on pairs from a given set

Let `S` be a set of the model such that the poset has at most as many hereditary elements as `S`.
Then the poset has a copy which is an order on pairs of elements of `S`. The copy satisfies the
isomorphism condition or is totally proper if the poset has this property. For `S = ω₂` this is
the construction of the module on the order on pairs of ordinals; here `S` may be larger, and its
elements need not be ordinals.

* `exists_lists_of_injection`: the function which lists the hereditary elements.
* `lists_definable`: the poset is definable from the set of conditions of the copy.
* `exists_copy_of_injection`: the copy.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel ProperIteration PartitionForcing TreePoset NamedOrder FarRelationRows
open RowHitting (TotallyProper)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S s : ZFSet.{u}}

/-- The set `S` lists the hereditary elements of a set if there are not more of them. -/
theorem exists_lists_of_injection {x : ZFSet.{u}} (hx : x ∈ V) (hS : S ∈ V)
    (hi : HasInjectionIn V (tc {x}) S) : ∃ s ∈ V, Lists S s x := by
  let D := tc ({x} : ZFSet.{u})
  have hD : D ∈ V := tc_mem (singleton_mem hx)
  have hxD : x ∈ D := subset_tc _ (ZFSet.mem_singleton.mpr rfl)
  have hDx {y : ZFSet.{u}} (hy : y ∈ D) : y = x ∨ y ∈ tc x := by
    rcases mem_tc_iff.mp hy with h | ⟨z, hz, h⟩
    · exact .inl (ZFSet.mem_singleton.mp h)
    · exact .inr (ZFSet.mem_singleton.mp hz ▸ h)
  obtain ⟨s, hs, hsf, hso⟩ := hasSurjectionIn_of_hasInjectionIn hD hS hxD hi
  have hr : ran s = D := by
    ext y
    rw [mem_ran]
    constructor
    · rintro ⟨ξ, h⟩
      exact (ZFSet.pair_mem_prod.mp (hsf.1 h)).2
    · intro hy
      obtain ⟨ξ, -, h⟩ := hso y hy
      exact ⟨ξ, h⟩
  refine ⟨s, hs, hr.symm ▸ hsf, hr ▸ hxD, ?_, ?_, ?_⟩ <;> rw [hr]
  · exact fun y hy z hz ↦ isTransitive_tc _ _ hy hz
  · exact fun y hy hne ↦ (exists_above hy).resolve_left fun h ↦ hne (ZFSet.mem_singleton.mp h)
  · intro y hy hxy
    have h1 := ZFSet.rank_lt_of_mem hxy
    rcases hDx hy with rfl | hy
    · exact lt_irrefl _ h1
    · exact lt_asymm h1 (rank_lt_of_mem_tc hy)

/-- The poset and the map are definable from the set of conditions. -/
theorem lists_definable {Q : ForcingPoset V} (hS : S ∈ V) (hs : s ∈ V) (L : Lists S s (code Q))
    {θ K₁ K₂ h : ZFSet.{u}} (H : IsoPair V θ K₁ K₂ h) (hK : coded s S ∈ K₁)
    (hf : apply h (coded s S) = coded s S) :
    (standsMap Q s S ∈ K₁ ∧ apply h (standsMap Q s S) = standsMap Q s S) ∧
      (Q.P ∈ K₁ ∧ apply h Q.P = Q.P) ∧ Q.le ∈ K₁ ∧ apply h Q.le = Q.le := by
  let P := coded s S
  have hPV : P ∈ V := coded_mem hS hs
  have hθ := H.mem
  have hr := H.regular
  have hHt := heredCardLtIn_isTransitive hθ hr.1
  have hPH : P ∈ heredCardLtIn V θ := H.left.2.2.1 hK
  obtain ⟨-, μ, hμ, hi⟩ := (mem_heredCardLtIn hθ hr.1).mp hPH
  have hμV := trans hθ hμ
  have hSP : S ⊆ tc P := fun ξ hξ ↦ by
    have h1 := subset_tc P (Lists.diag_mem_coded (s := s).mpr hξ)
    exact isTransitive_tc P _ (isTransitive_tc P _ h1 (ZFSet.mem_pair.mpr (.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
  have hSi : HasInjectionIn V S μ := hasInjectionIn_trans hS (tc_mem hPV) hμV
    (hasInjectionIn_of_subset hS hSP) hi
  have hSH : S ∈ heredCardLtIn V θ := (mem_heredCardLtIn hθ hr.1).mpr ⟨hS, μ, hμ,
    hasInjectionIn_trans (tc_mem hS) (tc_mem hPV) hμV
      (hasInjectionIn_of_subset (tc_mem hS) (tc_subset_of_isTransitive hSP (isTransitive_tc P)))
        hi⟩
  have hDH : ran s ∈ heredCardLtIn V θ := by
    have hD := ran_mem hs
    refine (mem_heredCardLtIn hθ hr.1).mpr ⟨hD, μ, hμ, hasInjectionIn_trans (tc_mem hD) hD hμV
      (hasInjectionIn_of_subset (tc_mem hD) (tc_subset_of_isTransitive (fun _ h ↦ h) L.closed))
        (hasInjectionIn_trans hD hS hμV
          (hasInjectionIn_of_hasSurjectionIn hD hS ⟨s, hs, L.func, fun y hy ↦ ?_⟩) hSi)⟩
    obtain ⟨ξ, h⟩ := mem_ran.mp hy
    exact ⟨ξ, (ZFSet.pair_mem_prod.mp (L.func.1 h)).1, h⟩
  have hsH : s ∈ heredCardLtIn V θ := subset_mem_heredCardLtIn_of_mem hθ hr.1 hs
    (prod_mem_heredCardLtIn hθ hr H.omega hSH hDH) L.func.1
  have hAH := hHt _ hDH L.poset_mem.1
  have hoH := hHt _ hAH Q.one_mem_P
  have h1 := mem_and_fixed H Lists.delta_kapF (ρ := fun _ ↦ P) (fun _ ↦ hK) (fun _ ↦ hf) hSH
    fun x ↦ L.kapF_iff
  have h2 := mem_and_fixed H Lists.delta_surF (ρ := fun | 0 => S | _ => P)
    (fun i ↦ by rcases i with _ | i <;> [exact h1.1; exact hK])
    (fun i ↦ by rcases i with _ | i <;> [exact h1.2; exact hf]) hsH fun x ↦ L.surF_iff
  have h3 := mem_and_fixed H ((PureDelta0.mem_ran 0 1).and (PureDelta0.ball_ran 1
    (PureDelta0.mem 1 0).not)) (ρ := fun _ ↦ s) (fun _ ↦ h2.1) (fun _ ↦ h2.2) (hHt _ hDH L.root)
      fun x ↦ L.root_iff
  have h4 := mem_and_fixed H (PureDelta0.tagged_mem 0 0 1) (ρ := fun _ ↦ code Q) (fun _ ↦ h3.1)
    (fun _ ↦ h3.2) hAH fun x ↦ tag_mem_code.1
  have h5 := mem_and_fixed H (PureDelta0.tagged_mem 1 0 1) (ρ := fun _ ↦ code Q) (fun _ ↦ h3.1)
    (fun _ ↦ h3.2) (hHt _ hDH L.poset_mem.2) fun x ↦ tag_mem_code.2.1
  have h6 := mem_and_fixed H (PureDelta0.tagged_mem 2 0 1) (ρ := fun _ ↦ code Q) (fun _ ↦ h3.1)
    (fun _ ↦ h3.2) hoH fun x ↦ tag_mem_code.2.2
  refine ⟨mem_and_fixed H Lists.delta_mapF
    (ρ := fun | 0 => P | 1 => Q.P | 2 => S | 3 => s | _ => Q.one)
    (fun i ↦ by rcases i with _ | _ | _ | _ | i <;> [exact hK; exact h4.1; exact h1.1; exact h2.1;
      exact h6.1])
    (fun i ↦ by rcases i with _ | _ | _ | _ | i <;> [exact hf; exact h4.2; exact h1.2; exact h2.2;
      exact h6.2]) ?_ fun x ↦ Lists.mapF_iff, h4, h5⟩
  exact subset_mem_heredCardLtIn_of_mem hθ hr.1 (standsMap_mem hS hs)
    (prod_mem_heredCardLtIn hθ hr H.omega hPH hAH) L.isFunc_standsMap.1

/-- **Copies on pairs from a given set.** -/
theorem exists_copy_of_injection (Q : ForcingPoset V) (hS : S ∈ V)
    (hi : HasInjectionIn V (tc {code Q}) S) :
    ∃ r, ∃ (hr : r ∈ V) (ho : IsOrderOn (pairs S) r), ∃ π,
      IsCopy (orderPoset (pairs_mem hS) hr ho) Q π ∧
        (IsPicIn V Q → IsPicIn V (orderPoset (pairs_mem hS) hr ho)) ∧
          (TotallyProper V Q → TotallyProper V (orderPoset (pairs_mem hS) hr ho)) := by
  obtain ⟨s, hs, L⟩ := exists_lists_of_injection (code_mem Q) hS hi
  have C := L.isCopy hS hs
  have hP : (orderPoset (pairs_mem hS) (codedOrder_mem hS hs) L.isOrderOn).P = coded s S := by
    ext a
    rw [mem_orderPoset, L.mem_codedOrder]
    exact ⟨fun h ↦ h.2.1, fun h ↦ ⟨(ZFSet.mem_sep.mp h).1, h, h,
      Q.le_refl _ (apply_mem_codomain L.isFunc_standsMap h)⟩⟩
  refine ⟨_, codedOrder_mem hS hs, L.isOrderOn, _, C, fun h ↦ C.isPicIn h ?_,
    fun h ↦ totallyProper_of_copy C h ?_⟩ <;>
  · rw [hP]
    exact fun θ K₁ K₂ h H _ h2 _ h3 _ ↦ lists_definable hS hs L H h2 h3

end TopologyByExample.Forcing.SpacePromise
