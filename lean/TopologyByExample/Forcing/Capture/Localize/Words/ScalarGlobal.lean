/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Global.UniformGround
public import TopologyByExample.Forcing.Capture.Localize.Words.Wide

/-!
# Global localization for scalar names

Each finite power of the empty parameter set has at most one tuple.
Consequently ordinary localization gives simultaneous lists there.
The chain condition makes this equivalent to global localization on
the empty parameter set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces CaptureIteration CaptureIteration.Plan
open CaptureVertices (app_mem graph)

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {X i j f : ZFSet.{u}} {J : C.Iter f j}

/-- Ordinary localization bounds each word separately. -/
theorem PrefixLocalizes.pointwise (h : PrefixLocalizes J) (hx : X ∈ M.carrier) :
    Pointwise J X := by
  intro G hg m hm c hw Y H ha F hf t ht
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have htv := trans (tuples_mem _ (hv hx) _ (trans omega_mem hm)) ht
  have hfun := hf.value (hv ha.values) ht
  obtain ⟨β, hβ⟩ := hw.code
  obtain ⟨L, hl, hh⟩ := h _ hg _ _ hβ hw.grows hw.one
    (Capture.Trace.widths_wide_iff.mpr hw.wide) _ ha.values _ ha.mem ha.sub ha.bound
    _ (apply_mem hf.mem htv) hfun (hf.allowed _ ht)
  exact ⟨_, hl, Filter.Eventually.of_forall fun n ↦ hh (graph hfun (zfNat_mem_omega n))⟩

/-- At a ccc cut, ordinary localization is equivalent to a uniform
ground list for each scalar name. -/
theorem global_empty_iff (hc : HasCCC M.carrier J.poset) :
    Global J ∅ ↔ PrefixLocalizes J := by
  refine ⟨fun h ↦ h.prefixLocalizes hc (empty_mem _), fun h ↦
    Global.of_ground hc (empty_mem _) ?_⟩
  intro G hg m hm c hw Y H ha F hf
  by_cases h0 : m = ∅
  · subst m
    have eq := tuples_zero (empty_mem (M.extend _ hg).carrier)
    have ht : ∅ ∈ tuples (M.extend _ hg).carrier ∅ ∅ := by
      rw [eq]
      exact ZFSet.mem_singleton.mpr rfl
    obtain ⟨L, hl, hh⟩ := h.pointwise (empty_mem _) _ hg _ hm _ hw _ _ ha _ hf _ ht
    refine ⟨_, hl, fun t ht' ↦ ?_⟩
    obtain rfl := ZFSet.mem_singleton.mp (eq ▸ ht')
    exact hh
  exact ⟨_, slim_empty, fun _ ht ↦ (h0 (arity_eq_zero hm ht)).elim⟩

variable {C : Plan M.carrier true} {I : C.Iter f i} {J : C.Iter f j}

/-- The scalar conclusion of the interval induction can be made
uniform over all upper generics, starting at any localizing prefix. -/
theorem WideSteps.global (h : WideSteps J i X) (hi : i ⊆ j) (mix : Mixing I)
    (hs : C.Sound f j) (hx : X ∈ M.carrier) (hl : PrefixLocalizes I) :
    Global J ∅ :=
  (global_empty_iff (hs.ccc J)).mpr (h.localizes hi mix hs hx hl).2

end TopologyByExample.Forcing.CaptureWords
