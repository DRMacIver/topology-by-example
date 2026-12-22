/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.Miller
public import TopologyByExample.Forcing.TreeIteration.Souslin
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Souslin trees survive the Miller iteration

Let `D` be a dense set of pairs of a Miller condition and a node of a Souslin tree. There are
countably many grafting sites at a given fusion level. So one node of the Souslin tree is
paired in `D` with a condition below the cone at every site, and these conditions can be
grafted together.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TreeIterLocal

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S T D x₀ : ZFSet.{u}}

private theorem miller_predense_row (hS : S ∈ N) (hB : IsBinarySouslinTreeIn N S)
    (hT : IsMillerTree N T) (hD : D ∈ N)
    (hd : ∀ r, (millerPoset N).Le r T → ∀ x ∈ S,
      ∃ r' y, (millerPoset N).Le r' r ∧ y ∈ S ∧ x ⊆ y ∧ ZFSet.pair r' y ∈ D)
    (hm : ∀ r y z, ZFSet.pair r y ∈ D → y ⊆ z → z ∈ S → ZFSet.pair r z ∈ D) (n : ℕ)
    (hx : x₀ ∈ S) :
    ∃ x ∈ S, x₀ ⊆ x ∧ ∃ q, MillerLeAt N (zfNat n) q T ∧
      IsPredenseBelow (millerPoset N) (row (millerPoset N).P D x) q := by
  let P := millerPoset N
  have hn : zfNat n ∈ N := trans omega_mem (zfNat_mem_omega n)
  let I := ZFSet.sep (MillerSite (zfNat n) T) T
  have hI : I ∈ N := sep_mem_of_definable
    ((((DefinablePred.millerSite 0 1 2).spec hn).spec hT.1).of_iff fun _ _ ↦ Iff.rfl) hT.1
  have hQ : DefinablePred N (fun ρ ↦ P.Le (ρ 0) (millerSubtree T (ρ 1)) ∧
      ZFSet.pair (ρ 0) (ρ 2) ∈ D) :=
    ((DefinablePred.ex (((PureDelta0.millerSubtree 0 3 1).toDefinablePred.spec hT.1).and
      (P.delta0_le 1 0).toDefinable)).of_iff fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h,
          fun h ↦ ⟨_, laverSubtree_mem hT.1 (hρ 1), rfl, h⟩⟩).and
      (Delta0Pred.pair_mem_const trans nonempty hD 0 2).toDefinable
  obtain ⟨x, hxS, hx0, h⟩ := hB.exists_common hS hI
    (isCountableIn_of_subset hI (finSeqs_mem_of_mem omega_mem)
      (fun _ h ↦ hT.2.1 (ZFSet.sep_subset h)) isCountableIn_finSeqs_omega)
    (P := fun v x ↦ ∃ q ∈ P.P, P.Le q (millerSubtree T v) ∧ ZFSet.pair q x ∈ D)
    ((DefinablePred.bex_const trans P.P_mem hQ).of_iff fun _ _ ↦ Iff.rfl)
    (fun v _ y _ z hz hyz ⟨q, hq, hle, h⟩ ↦ ⟨q, hq, hle, hm _ _ _ h hyz hz⟩)
    (fun v hv x hx ↦ by
      obtain ⟨q, y, hq, hy, hxy, h⟩ := hd _ (millerSubtree_le hT (ZFSet.sep_subset hv)) x hx
      exact ⟨y, hy, hxy, q, hq.mem_left, hq, h⟩) hx
  obtain ⟨F, hF, hf, hFs⟩ := Singular.select_rel hI P.P_mem
    (R := fun v q ↦ P.Le q (millerSubtree T v) ∧ ZFSet.pair q x ∈ D)
    (((hQ.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).spec (trans hS hxS)).of_iff
      fun _ _ ↦ by simp only [Function.comp_apply, envCons_zero, envCons_succ]) h
  have hFa {v} (hv : v ∈ I) := hFs v _
    (pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hv))
  have hg : MillerGraft N (zfNat n) T I F :=
    ⟨hT, millerSites_all T (zfNat_mem_omega n), hF, hf, fun v hv ↦ (hFa hv).1⟩
  refine ⟨x, hxS, hx0, _, hg.leAt, fun r hr ↦ ?_⟩
  obtain ⟨v, hv, hc⟩ := hg.predense (zfNat_mem_omega n) hr
  exact ⟨_, ZFSet.mem_sep.mpr ⟨(hFa hv).1.mem_left, (hFa hv).2⟩, hc⟩

/-- Miller forcing decides dense sets of pairs with nodes of a Souslin tree. -/
theorem miller_souslinDecides :
    letI := millerTreeIteration.{u}; TreeIteration.SouslinDecides.{u} :=
  letI := millerTreeIteration.{u}
  .of_predense (fun h h' ↦ MillerLeAt.trans h h')
    fun n hS hB hp hD hd hm hx ↦ miller_predense_row hS hB (mem_millerP.mp hp) hD hd hm n hx

/-- The countable-support iteration of Miller forcing keeps every normal binary Souslin tree
Souslin. -/
theorem millerIter_preserves_binarySouslinTree (M : CTM.{u}) (hS : S ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (millerIterPoset M) G) :
    IsBinarySouslinTreeIn (M.extend (millerIterPoset M) hG).carrier S :=
  letI := millerTreeIteration.{u}
  haveI := miller_souslinDecides.{u}
  treeIter_preserves_binarySouslinTree M (ZFSet.mem_insert _ _) hS hT hG

end TopologyByExample.Forcing
