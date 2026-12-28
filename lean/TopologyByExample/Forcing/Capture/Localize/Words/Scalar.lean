/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Step.Match
public import TopologyByExample.Forcing.Capture.Localize.Words.Join

/-!
# Scalar words without a Borel projection hypothesis

Take the parameter space to be empty. In each finite power there is
at most one tuple, so every event is Borel. The power of arity zero
is still a singleton and provides the ordinary localization theorem.
A one-step estimate over any parameter space gives the scalar estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces CaptureEvents CaptureIteration CaptureIteration.Plan
open CaptureLists (Names)
open CaptureWords

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {X H E i j m f t : ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f j}

/-- The zeroth power is independent of the parameter space. -/
theorem CaptureTraces.tuples_zero {V : Set ZFSet.{u}} [TransitiveModel V] (hx : X ∈ V) :
    tuples V X ∅ = {∅} := by
  ext t
  rw [mem_tuples hx ZFSet.omega_zero, ZFSet.mem_singleton]
  constructor
  · intro h
    ext z
    exact ⟨fun hz ↦ by
      obtain ⟨a, ha, -⟩ := ZFSet.mem_prod.mp (h.1 hz)
      exact (ZFSet.notMem_empty _ ha).elim, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
  rintro rfl
  exact ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- The empty parameter space has no tuples of positive arity. -/
theorem CaptureTraces.arity_eq_zero {V : Set ZFSet.{u}} [TransitiveModel V]
    (hm : m ∈ ZFSet.omega) (ht : t ∈ tuples V ∅ m) : m = ∅ := by
  have hf := (mem_tuples (empty_mem _) hm).mp ht
  ext j
  refine ⟨fun hj ↦ ?_, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨y, hy, -⟩ := hf.2 _ hj
  exact (ZFSet.notMem_empty _ (ZFSet.pair_mem_prod.mp (hf.1 hy)).2).elim

variable {P : ForcingPoset M.carrier}

/-- Every event on a singleton parameter domain is Borel. -/
theorem CaptureEvents.Code.borel_singleton (he : Code P (tuples M.carrier X m) E)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (h : ∀ t ∈ tuples M.carrier X m, t = ∅) : Borel P X m E := by
  refine Borel.of_happens he hx hm fun G hg ↦ ?_
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  refine (Test.const (hv hx) (trans omega_mem hm) (Happens E G ∅)).of_iff fun t ht ↦ ?_
  rw [tuples_ext hv hx hm] at ht
  rw [h _ ht]

/-- A scalar family can be regarded as a family on the zeroth power of any set. -/
theorem CaptureLists.Names.zero (he : Names P ∅ ∅ H E) (hx : X ∈ M.carrier) :
    Names P X ∅ H E := by
  have ht : tuples M.carrier X ∅ = tuples M.carrier ∅ ∅ := by
    rw [tuples_zero hx, tuples_zero (empty_mem _)]
  refine ⟨he.mem, fun a ha ↦ ?_, fun G hg t h ↦ he.reads _ hg _ (ht ▸ h)⟩
  have hc : Code P (tuples M.carrier X ∅) (apply E a) := ht.symm ▸ (he.borel a ha).toCode
  exact hc.borel_singleton hx ZFSet.omega_zero fun _ h ↦
    ZFSet.mem_singleton.mp (tuples_zero hx ▸ h)

/-- A last-step estimate on any parameter space gives the scalar estimate. -/
theorem CaptureStep.LocalEstimate.scalar {K : C.Iter f (insert j j)}
    (h : CaptureStep.LocalEstimate K X) (hx : X ∈ M.carrier) :
    CaptureStep.LocalEstimate K ∅ := by
  intro G hg m hm c hc Y H ha E he s hs
  by_cases hm' : m = ∅
  · subst m
    have ht : tuples M.carrier X ∅ = tuples M.carrier ∅ ∅ := by
      rw [tuples_zero hx, tuples_zero (empty_mem _)]
    obtain ⟨L, hl, hL⟩ := h _ hg _ hm _ hc _ _ ha _ (he.zero hx) s hs
    refine ⟨_, hl, fun t ht' D hd hfin F hf ↦ ?_⟩
    exact hL t (ht.symm ▸ ht') D hd hfin F
      ⟨hf.names.zero hx, fun _ hg _ ht' ↦ hf.iff _ hg _ (ht ▸ ht')⟩
  exact ⟨_, slim_empty, fun _ ht ↦ (hm' (arity_eq_zero hm ht)).elim⟩

/-- Scalar words require no projection theorem for Borel families. -/
theorem CaptureWords.projectsBorel_scalar (I : C.Iter f i) (J : C.Iter f j) :
    ProjectsBorel I J ∅ := by
  refine projectsBorel_of_augmented (empty_mem _) fun m hm E he ↦ ?_
  have ht := tuples_mem _ (empty_mem M.carrier) _ (trans omega_mem hm)
  refine (I.rho_code J ht he.mem).borel_singleton (empty_mem _) hm fun t ht ↦ ?_
  obtain rfl := arity_eq_zero hm ht
  exact ZFSet.mem_singleton.mp (tuples_zero (empty_mem M.carrier) ▸ ht)

end TopologyByExample.Forcing
