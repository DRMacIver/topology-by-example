/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Generic

/-!
# Capturing existential witnesses from the generic filter

Total properness permits simultaneous choices of witnesses below one
condition for a countable family of requirements on the generic filter.
We will use this for projected tuples from spaces outside the chosen
safe family in the construction of Eisworth, Nyikos and Shelah.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open RowHitting

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {X A f : ZFSet.{u}}

/-- Each member of a countable subset of a ground set is witnessed in the
generic filter. Then all the witnesses can be taken above a single condition. -/
theorem capture_forall (ht : TotallyProper M.carrier P) (hg : IsGeneric P G)
    (hx : X ∈ M.carrier) (ha : A ∈ (M.extend _ hg).carrier) (hs : A ⊆ X)
    (hc : IsCountableIn (M.extend _ hg).carrier A)
    {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 M.carrier Q)
    (hw : ∀ x ∈ A, ∃ p ∈ G, Q x p) :
    ∃ p ∈ G, ∀ x ∈ A, ∃ q ∈ P.P, P.Le p q ∧ Q x q := by
  have := M.model
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, h⟩
  · exact ⟨_, hg.one_mem, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨f, hf, hfx, hr⟩ := ground_enum ht hg hx ha hs hc h
  let D := ZFSet.pairSep (fun p n ↦ ∃ x ∈ X, ZFSet.pair n x ∈ f ∧
    ∃ q ∈ P.P, P.Le p q ∧ Q x q) P.P ZFSet.omega
  have hP := P.P_mem
  have hD : D ∈ M.carrier := pairSep_mem (by zfdef [hd, definable_le P]) P.P_mem omega_mem
  obtain ⟨p, hp, hm⟩ := settles ht hg hD
  refine ⟨p, hp, fun x hx' ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_ran.mp (show x ∈ ran f from hr.symm ▸ hx')
  obtain ⟨hn', hxb⟩ := ZFSet.pair_mem_prod.mp (hfx.1 hn)
  obtain ⟨r, hrg, hxr⟩ := hw x hx'
  obtain ⟨q, -, hpq, hdq⟩ := (hm n hn').resolve_right fun hno ↦ by
    obtain ⟨s, -, hsp, hsr⟩ := hg.directed hp hrg
    exact hno s hsp.mem_left hsp (TreePoset.pair_mem_sep.mpr
      ⟨hsp.mem_left, hn', x, hxb, hn, r, hsr.mem_right, hsr, hxr⟩)
  obtain ⟨-, -, y, -, hy, u, hu, hqu, hyq⟩ := TreePoset.pair_mem_sep.mp hdq
  obtain rfl := (isFunction_of_isFunc hfx).2 _ _ _ hn hy
  exact ⟨u, hu, hpq.trans hqu, hyq⟩

end TopologyByExample.Forcing.ENS
