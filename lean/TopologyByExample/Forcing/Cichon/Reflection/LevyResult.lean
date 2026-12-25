/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.LevyClosed
public import TopologyByExample.Forcing.Cichon.Reflection.ClosedSequences
import TopologyByExample.Forcing.Internal.Selector

/-!
# The cardinal bound in the generic extension

Every prescribed value is attained by some condition in the generic.
Choice in the extension gives a right inverse, and directedness gives
injectivity. As in the internal power collapse, the witness is built in
the extension by selection from the union of the generic filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection.Levy

universe u

open ZFSet TransitiveModel

variable {M : CTM.{u}} {κ A : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem injection (hk : κ ∈ M.carrier) (hr : IsRegularCardinalIn M.carrier κ)
    (ha : A ∈ M.carrier) (hg : IsGeneric (poset hk hr ha) G) :
    HasInjectionIn (M.extend (poset hk hr ha) hg).carrier A κ := by
  let P := poset hk hr ha
  let N := (M.extend P hg).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension P hg.one_mem
  let F := sUnion (genericSet P G)
  have hf : F ∈ N := sUnion_mem (genericSet_mem_genericExtension P hg.toIsFilter)
  have he {z : ZFSet.{u}} : z ∈ F ↔ ∃ p ∈ G, z ∈ p := by
    rw [mem_sUnion]
    exact exists_congr fun _ => and_congr_left fun _ => mem_genericSet hg.subset
  have honto (a) (h : a ∈ A) : ∃ i ∈ κ, pair i a ∈ F := by
    have hq : Definable1 M.carrier (fun p => ∃ i ∈ κ, pair i a ∈ p) := by
      have h' : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ i ∈ ρ 1, pair i (ρ 2) ∈ ρ 0) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 0 3 1)
      exact (h'.toDefinable1 (M := M.carrier) [κ, a] (by simp [hk, trans ha h])).of_iff
        fun _ _ => Iff.rfl
    obtain ⟨p, hp, ⟨i, hi, hi'⟩, _⟩ := hg.meets_definable_denseBelow hg.one_mem hq
      fun _ hp _ => contains_value hk hr ha hp h
    exact ⟨i, hi, he.mpr ⟨p, hp, hi'⟩⟩
  have hfun (i a b) (hia : pair i a ∈ F) (hib : pair i b ∈ F) : a = b := by
    obtain ⟨p, hp, hp'⟩ := he.mp hia
    obtain ⟨q, hq, hq'⟩ := he.mp hib
    obtain ⟨r, hrg, hrp, hrq⟩ := hg.directed hp hq
    have hu := ((mem_conditions hk ha).mp (hg.subset hrg)).2.2.1
    exact hu.2 i a b (((le_iff hk hr ha).mp hrp).2.2 hp') (((le_iff hk hr ha).mp hrq).2.2 hq')
  have hd : Definable2 N (fun a i => pair i a ∈ F) :=
    (Delta0Pred.pair_mem_const trans nonempty hf 1 0).toDefinable
  obtain ⟨g, hgn, hu, hx⟩ := exists_selector_of_definable (hs ha) (hs hk) hd honto
  refine ⟨g, hgn, hu, fun x hxa y hya i _ hxi hyi => hfun i x y ?_ ?_⟩
  · exact apply_eq_of_mem (isFunction_of_isFunc hu) hxi ▸ hx x hxa
  · exact apply_eq_of_mem (isFunction_of_isFunc hu) hyi ▸ hx y hya

/-- Uniform preservation and collapse, for every generic. -/
theorem result (hk : κ ∈ M.carrier) (hr : IsRegularCardinalIn M.carrier κ)
    (ha : A ∈ M.carrier) (hg : IsGeneric (poset hk hr ha) G) :
    let N := (M.extend (poset hk hr ha) hg).carrier
    ShortSequences M.carrier N κ ∧ IsRegularCardinalIn N κ ∧ HasInjectionIn N A κ := by
  have hs := (closed hk hr ha).sequences hk hr.1.1 hg
  exact ⟨hs, hs.regular hk (fun _ h => h) hr, injection hk hr ha hg⟩

end TopologyByExample.Forcing.Reflection.Levy
