/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.SyncMeet
public import TopologyByExample.Forcing.Boolean.Elementary.Model
import TopologyByExample.Forcing.Cohen.CCC
import TopologyByExample.Forcing.HechlerSplitting.Pairing
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Simultaneous generics for the Cohen coordinate

Every condition coded in the elementary submodel is supported on its low rows.
Consequently any two synchronized sides are compatible with each other's tests
from the submodel. Together with the dense extension lemma this gives a family
of generics agreeing on those tests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.FreeQSet.Sync

open TransitiveModel Elementary

variable {M : CTM.{u}} {R e ξ m θ K : ZFSet.{u}} {ι : Type v} {c : ι → Bool} {p : ι → ZFSet.{u}}

private theorem test (ha : Sync M e (K ∩ aleph1In M.carrier) ξ m c p)
    (h : CohenCopy M R e) (hk : CountableElemModel M.carrier θ K) (he : e ∈ K)
    (hp : ∀ i, p i ∈ aleph1In M.carrier) (i j : ι) (t : ZFSet.{u})
    (ht : t ∈ K ∩ aleph1In M.carrier) (hle : ZFSet.pair (p i) t ∈ R) :
    ∃ a, ZFSet.pair a (p j) ∈ R ∧ ZFSet.pair a t ∈ R := by
  obtain ⟨htK, htW⟩ := ZFSet.mem_inter.mp ht
  have hw : zeroRows M ∈ M.carrier := prod_mem zfNat_two_mem aleph1In_mem
  have hP := apply_mem_codomain h.func htW
  obtain ⟨htM, hs, hf, hd⟩ := (mem_cohenPoset_P hw).mp hP
  have hsub := hk.countable_sub (hk.lookup he htK)
    (isCountableIn_of_isFiniteIn htM (isFiniteIn_of_isFunction_dom_finite htM hf hd))
  have hc : (zeroPoset M).Compat (apply e (p j)) (apply e t) := by
    refine cohenPoset_union_compat hw (apply_mem_codomain h.func (hp j)) hP ?_
    intro x l r hl hr
    obtain ⟨bη, hbη, n, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hs hr)).1
    obtain ⟨b, -, η, hη, rfl⟩ := ZFSet.mem_prod.mp hbη
    have hηK := (hk.unpair (hk.unpair (hk.unpair (hsub hr)).1).1).2
    exact ha.low j i (ZFSet.mem_inter.mpr ⟨hηK, hη⟩) hl ((h.le _ (hp i) _ htW).mp hle hr)
  obtain ⟨q, hq, hqj, hqt⟩ := hc
  obtain ⟨a, ha, rfl⟩ := h.onto q hq
  exact ⟨a, (h.le _ ha _ (hp j)).mpr ((cohenPoset_le_iff hw).mp hqj).2.2,
    (h.le _ ha _ htW).mpr ((cohenPoset_le_iff hw).mp hqt).2.2⟩

/-- Any synchronized tuple extends to coordinate generics agreeing on the submodel
and containing cofinally many synchronized tuples. -/
theorem exists_family [Finite ι] [Nonempty ι]
    (ha : Sync M e (K ∩ aleph1In M.carrier) ξ m c p) (h : CohenCopy M R e)
    (hR : R ∈ M.carrier) (hpre : Hechler.IsPre (aleph1In M.carrier) R)
    (hk : CountableElemModel M.carrier θ K) (he : e ∈ K)
    (hξ : ξ ∉ K ∩ aleph1In M.carrier) (hp : ∀ i, p i ∈ aleph1In M.carrier) :
    ∃ g : ι → ZFSet.{u},
      (∀ i, Hechler.IsGenericSet M.carrier (aleph1In M.carrier) R (g i)) ∧
      (∀ i, p i ∈ g i) ∧
      (∀ i j, ∀ t ∈ K ∩ aleph1In M.carrier, t ∈ g i → t ∈ g j) ∧
      ∀ x : ι → ZFSet.{u}, (∀ i, x i ∈ g i) → ∃ y, (∀ i, y i ∈ g i) ∧
        (∀ i, ZFSet.pair (y i) (x i) ∈ R) ∧ Sync M e (K ∩ aleph1In M.carrier) ξ m c y := by
  obtain ⟨g, hg, h₁, h₂, h₃, -⟩ := Pairing.exists_family
    (V := fun _ : ι ↦ M.carrier) (R := fun _ ↦ R) (K := K ∩ aleph1In M.carrier)
    (A := Sync M e (K ∩ aleph1In M.carrier) ξ m c)
    (fun _ ↦ M.countable) (fun _ ↦ aleph1In_mem) (fun _ ↦ hR) (fun _ ↦ hpre)
    (fun _ hx hx' i _ _ hd ↦ by
      obtain ⟨y, hy, hs, hm⟩ := hx'.meet h hpre hx hξ i hd
      exact ⟨y, hy, hs, y i, hm, hpre.refl _ (hpre.left (hy i))⟩)
    (fun _ hx hx' ↦ hx'.test h hk he hx)
    (fun (_ : Empty) _ ↦ True) (fun _ _ _ k ↦ nomatch k) hp ha
  exact ⟨g, hg, h₁, h₂, h₃⟩

assert_standard_axioms exists_family

end TopologyByExample.Forcing.FreeQSet.Sync
