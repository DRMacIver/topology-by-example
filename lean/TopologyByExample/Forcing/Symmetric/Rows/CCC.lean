/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Rows.Unions
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Countable unions under the countable chain condition

A sequence of representatives need not itself belong to the ground.
A countable ground cover of its range suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Symmetric

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {S : System P} {G : Set ZFSet.{u}}
  {a X : ZFSet.{u}}

/-- Countability descends through a ccc extension on sets admitting
pointwise supported representatives. -/
theorem System.Pointwise.countable_of_ccc (h : S.Pointwise G a X)
    (hG : IsGeneric P G) (hc : HasCCC M.carrier P) (hx : X ∈ S.extension G)
    (hs : IsCountableIn (genericExtension M.carrier P.P G) X) :
    IsCountableIn (S.extension G) X := by
  let inst := transitiveModel_genericExtension hG
  let inst' := S.model hG
  rcases (isCountableIn_iff_empty_or_surj (S.subset_generic G hx)).mp hs with
    rfl | ⟨f, hf, hfn, hon⟩
  · exact isCountableIn_empty
  obtain ⟨ha, τ, ht, hsub, hsup⟩ := h
  obtain ⟨g, hg, hgn, he⟩ := System.lift_graph hG ht omega_mem hf (isFunc_mono hfn hsub)
  obtain ⟨F, hF, hn, hd, hsmall, hi⟩ :=
    ccc_countable_approx M P hc hG omega_mem (dom_mem ht.mem) hg hgn
  have hr : IsCountableIn M.carrier (ran F) :=
    isCountableIn_ran_of_isFunc_omega hF (hd ▸ hn.isFunc_dom_ran)
  have hk (B) (hb : B ∈ ran F) : B ⊆ dom τ ∧ IsCountableIn M.carrier B := by
    obtain ⟨i, hu, rfl⟩ := (mem_ran_iff hn).mp hb
    exact hsmall i (hd ▸ hu)
  have hD := sUnion_mem (ran_mem hF)
  have hcount := TransitiveModel.countableChoice.unions _ (ran_mem hF) hr
    (fun B hb ↦ (hk B hb).2)
  have hd' : ZFSet.sUnion (ran F) ⊆ dom τ := by
    intro t h
    obtain ⟨B, hb, ht⟩ := ZFSet.mem_sUnion.mp h
    exact (hk _ hb).1 ht
  refine isCountableIn_of_hasInjectionIn hx (S.subset hG hD)
    (System.supported_injection hG ha hx hD (hcount.wellOrderable hD)
      (fun _ h ↦ ht.child (hd' h)) (fun _ h ↦ hsup _ (hd' h)) ?_)
    (HasInjectionIn.mono hcount (S.subset hG))
  intro x h
  obtain ⟨i, hω, he'⟩ := hon x h
  exact ⟨_, ZFSet.mem_sUnion.mpr ⟨_, (mem_ran_iff hn).mpr ⟨i, hd.symm ▸ hω, rfl⟩, hi i hω⟩,
    (he i hω).trans (apply_eq_of_mem (isFunction_of_isFunc hfn) he')⟩

theorem RowForcing.FiniteSupports.unions_of_ccc {R : RowForcing M.carrier}
    (hs : R.FiniteSupports) (hG : IsGeneric R.poset G) (hc : HasCCC M.carrier R.poset) :
    CountableUnionsIn (R.system.extension G) :=
  hs.unions_of_reflection M.countable hG fun h ↦ h.countable_of_ccc hG hc

end TopologyByExample.Forcing.Symmetric
