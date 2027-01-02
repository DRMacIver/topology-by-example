/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Internal.PiCover
public import TopologyByExample.Forcing.Internal.SeparableBound
public import TopologyByExample.Forcing.Internal.AgreementSequences

/-!
# A bounded closed subspace with no countable π-character

Meet a small family of tests and close the chosen points in the
original model. The resulting compact subspace can be much larger than
a separable space, but still has a uniform bound. Only at this stage
do we use a minimal closed set in the larger model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}
  {x y U V A B : ZFSet.{u}}


/-- The triple power set of ω bounds the closure of a set of size at
most the continuum in a Hausdorff space. -/
def piBound (M : Set ZFSet.{u}) [TransitiveZF M] := powersetIn M (sepBound M)

theorem piBound_mem : piBound M ∈ M := powersetIn_mem sepBound_mem

theorem Small.closure_bound {D : S.Part} (hs : Small M D.val)
    (hh : Hausdorff S.carrier S.opens) : HasInjectionIn M D.closure.val (piBound M) := by
  have hd := powersetIn_mem D.mem
  have hr := powersetIn_mem (omega_mem (M := M))
  exact hasInjectionIn_trans D.closure.mem (powersetIn_mem hd) piBound_mem
    ((hh.subspace D.closure).injection_of_dense D.closure.mem D.closure.traces_mem
      D.closure.traces_topology D.mem fun _ hx ↦
      (D.closure.adherent_iff D.subset_closure hx).mpr (D.mem_closure_val.mp hx).2)
    (hasInjectionIn_powersetIn_of_hasInjectionIn hd (powersetIn_mem hr)
      (hasInjectionIn_powersetIn_of_hasInjectionIn D.mem hr hs))

section

variable {N : Set ZFSet.{u}} [TransitiveZF N] {e : Agreement M N}

omit [TransitiveZF N] in
theorem protects_separable (h : e.Protects (piBound M)) : e.Protects (sepBound M) :=
  h.of_injection sepBound_mem (hasInjectionIn_self_powersetIn sepBound_mem)

theorem piBound_eq (h : e.Protects (piBound M)) : piBound N = piBound M := by
  rw [piBound, sepBound_eq (protects_separable h), (protects_separable h).carrier.powerset]
  rfl

theorem Space.Part.pi_extend (Y : S.Part) (h : e.Protects Y.val) (x : ZFSet.{u}) :
    CountablePiCharacter N (Y.extend e.subset).traces x ↔ CountablePiCharacter M Y.traces x := by
  rw [Y.traces_extend h.carrier]
  have hs := Agreement.OnSpace.of_carrier h.carrier h.parts Y.traces_mem Y.traces_topology
  exact hs.piCharacter x

end

variable {N : Set ZFSet.{u}} [TransitiveModel N] {e : Agreement M N} {𝒰 : ZFSet.{u}}

/-- Any small family of old nonempty opens can be met inside a
bounded compact subspace of the extension. -/
theorem Compact.meet_small (hc : Compact M S.carrier S.opens) (hh : Hausdorff S.carrier S.opens)
    (h : e.Protects (piBound M)) (hu : 𝒰 ∈ powersetIn N S.positive) (hs : Small N 𝒰) :
    ∃ K : S.Part, HasInjectionIn M K.val (piBound M) ∧ K.IsClosed ∧
      Compact N K.val (K.extend e.subset).traces ∧ ∀ U ∈ 𝒰, ∃ x ∈ K.val, x ∈ U := by
  obtain ⟨hm, hus⟩ := (mem_powersetIn (e.subset S.positive_mem)).mp hu
  obtain ⟨D, hd, hds, hD⟩ := hs.witnesses hm (e.subset S.carrier_mem) (P := fun U x ↦ x ∈ U)
  rw [Small, e.reals] at hds
  obtain ⟨A, he, _⟩ := Space.Part.recover (protects_reals (protects_separable h))
    ((S.extend e.subset).part hd) hds
  have he : D = A.val := congrArg Space.Part.val he
  subst D
  have hs : Small M A.val :=
    ((protects_reals (protects_separable h)).carrier.injection_into A.mem).mp hds
  have hi := hs.closure_bound (D := A) hh
  refine ⟨A.closure, hi, A.isClosed_closure,
    (A.closure.compact_extend (h.of_injection A.closure.mem hi)).mpr
      (hc.closed_subspace A.isClosed_closure), fun U hu ↦ ?_⟩
  obtain ⟨ho, hn⟩ := Space.mem_positive.mp (hus hu)
  obtain ⟨x, hx, hxu⟩ := hD U hu (by
    by_contra h
    exact hn (ZFSet.ext fun x ↦ ⟨fun hx ↦ (h ⟨x, S.topology.subset ho hx, hx⟩).elim,
      fun hx ↦ (ZFSet.notMem_empty _ hx).elim⟩))
  exact ⟨x, A.subset_closure hx, hxu⟩

/-- Reflect the absence of points of countable π-character to a
bounded infinite closed subspace, using Choice only in `N`. -/
theorem Compact.no_pi_subspace (hc : Compact M S.carrier S.opens)
    (hh : Hausdorff S.carrier S.opens) (h : e.Protects (piBound M)) (hx : S.carrier ≠ ∅)
    (hn : ∀ x ∈ S.carrier, ¬ CountablePiCharacter M S.opens x) :
    ∃ Y : S.Part, HasInjectionIn M Y.val (piBound M) ∧ Y.IsClosed ∧
      ¬ IsFiniteIn M Y.val ∧ ∀ x ∈ Y.val, ¬ CountablePiCharacter M Y.traces x := by
  obtain ⟨𝒰, hu, hX, hs, ha⟩ := hc.avoid_hull (S := S) hh hn e hx
  obtain ⟨K, hi, hk, hkc, hmeet⟩ := hc.meet_small (S := S) hh h hu hs
  have hb := h.of_injection K.mem hi
  obtain ⟨hm, hus⟩ := (mem_powersetIn (e.subset S.positive_mem)).mp hu
  have ho : 𝒰 ⊆ (S.extend e.subset).opens := fun _ hv ↦
    S.opens_subset e.subset (Space.mem_positive.mp (hus hv)).1
  obtain ⟨Y, hys, hy, hits⟩ := hkc.hitting (K := K.extend e.subset)
    ((K.closed_extend e.subset).mpr hk) (wellOrderableIn (S.extend e.subset).opens_mem) hm ho hmeet
  obtain ⟨A, rfl, hp⟩ := Space.Part.recover hb Y (hasInjectionIn_of_subset Y.mem hys)
  have hnp : ∀ x ∈ A.val, ¬ CountablePiCharacter M A.traces x :=
    fun x hx hp' ↦ hits.no_pi hm ha hx ((A.pi_extend hp x).mpr hp')
  refine ⟨A, hasInjectionIn_trans A.mem K.mem piBound_mem (hasInjectionIn_of_subset A.mem hys) hi,
    (A.closed_extend e.subset).mp hy, fun hf ↦ ?_, hnp⟩
  obtain ⟨x, hx, _⟩ := hits.meets S.carrier hX
  exact hnp x hx ((hh.subspace A).t1.pi_of_finite (S := A.subspace) hf hx)

end TopologyByExample.Forcing.Internal
