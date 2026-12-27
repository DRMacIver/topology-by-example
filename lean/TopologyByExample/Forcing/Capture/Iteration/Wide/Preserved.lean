/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.FinitePowers
public import TopologyByExample.Forcing.Capture.Iteration.Locate.Projects
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Presentation

/-!
# The prefix induction for wide traces

Store the conclusions for each prefix at once, independently of the
types of steps already taken. All finite powers use the same data.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {i f X : ZFSet.{u}}

namespace CaptureIteration.Plan.Iter

variable {wide : Bool} {C : Plan M.carrier wide} (I : C.Iter f ∅)
include I

/-- No extension at the empty cut. -/
theorem zero_extension (hg : IsGeneric I.poset G) : (M.extend _ hg).carrier = M.carrier := by
  refine Set.Subset.antisymm ?_ (subset_genericExtension _ hg.one_mem)
  have he : genericSet I.poset G = I.poset.P := by
    ext z
    rw [mem_genericSet hg.subset]
    exact ⟨fun h ↦ hg.subset h, fun h ↦ (CaptureStart.zero_trivial I _ h).symm ▸ hg.one_mem⟩
  exact genericExtension_subset_of_mem _ hg.subset (Set.Subset.refl _) (he.symm ▸ I.poset.P_mem)

/-- The empty cut has the countable chain condition. -/
theorem zero_ccc : HasCCC M.carrier I.poset :=
  fun _ ha h ↦ isCountableIn_of_subset ha (singleton_mem I.poset.one_mem)
    (fun _ hp ↦ ZFSet.mem_singleton.mpr (CaptureStart.zero_trivial I _ (h.1 hp)))
    (isCountableIn_singleton I.poset.one_mem)

end CaptureIteration.Plan.Iter

namespace CaptureWide

open CaptureTraces CaptureProjection CaptureLocate

variable {C : Plan M.carrier true} {I : C.Iter f i}

/-- The preservation statements used throughout the wide iteration. -/
structure Preserved (I : C.Iter f i) (X : ZFSet.{u}) : Prop where
  /-- The earlier presentation including the vertices. -/
  presentation : Presentation I X
  /-- The ordinary chain condition. -/
  ccc : HasCCC M.carrier I.poset
  /-- Stability at every earlier cut including the current one. -/
  sound : C.Sound f i
  /-- Realization of assignments. -/
  mixing : Mixing I
  /-- One-step pure decisions up to this cut. -/
  answers : ∀ j, ∀ J : C.Iter f (insert j j), insert j j ⊆ i → Answers J.prev J
  /-- Projection to every earlier cut preserves Borel tests. -/
  below : Below I X
  /-- Positive Borel events admit positive patterns. -/
  descends : Descends I X
  /-- Trace conditions hold in every ordinary prefix extension. -/
  full : ∀ G, ∀ hg : IsGeneric I.poset G, Full (M.extend _ hg).carrier X

namespace Preserved

/-- A preserved prefix is safe. -/
theorem safe (h : Preserved I X) : Safe I := ⟨h.presentation.prepared, h.ccc⟩

/-- A preserved prefix has stable trace ccc. -/
theorem stable (h : Preserved I X) : TraceStable I X :=
  h.presentation.traceStable h.ccc fun _ hg ↦ (h.full _ hg).ccc

/-- Start the induction at the empty cut. -/
theorem zero {K : C.Iter f ∅} (p : Presentation K X) (h : Full M.carrier X) :
    Preserved K X where
  presentation := p
  ccc := K.zero_ccc
  sound := sound_of_safe ⟨p.prepared, K.zero_ccc⟩ fun _ hj ↦ (ZFSet.notMem_empty _ hj).elim
  mixing := fun _ hj ↦ (ZFSet.notMem_empty _ hj).elim
  answers := fun j _ hj ↦ (ZFSet.notMem_empty _ (hj (ZFSet.mem_insert j j))).elim
  below := by
    intro j J hj m hm
    rcases J.ord.eq_or_mem_of_subset K.ord hj with rfl | h'
    · exact CaptureLocate.self K p.vertices hm
    exact (ZFSet.notMem_empty _ h').elim
  descends := descends_zero K X
  full := fun _ hg ↦ Full.of_eq (K.zero_extension hg) h

end Preserved

end CaptureWide

end TopologyByExample.Forcing
