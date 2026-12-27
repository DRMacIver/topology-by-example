/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Locate.Projects
public import TopologyByExample.Forcing.Capture.Localize.Words.Join
public import TopologyByExample.Forcing.Capture.Localize.Words.Limit
public import TopologyByExample.Forcing.Capture.Localize.Words.Link
public import TopologyByExample.Forcing.Model.Elements

/-!
# Exact discrepancy bounds from any initial cut

At a successor the proof of the one-step estimate may use all the
previous segment estimates. This allows it to use a localization theorem
for the prefix without building a global localization hypothesis into
the limit argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureIteration CaptureIteration.Plan CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {b j f X : ZFSet.{u}} {J : C.Iter f j}

/-- Exact bounds on every subinterval of `[b,j]`, by induction from
one-step bounds. The initial forcing up to `b` may be arbitrary. -/
theorem segments_from (B : LocalizationHypotheses J b X) (hx : X ∈ M.carrier)
    (step : ∀ k, ∀ K : C.Iter f (insert k k), b ⊆ k → insert k k ⊆ j →
      SegmentsFrom K.prev b X → Strong K.prev K X) :
    SegmentsFrom J b X := by
  suffices ∀ k, ∀ K : C.Iter f k, k ⊆ j → SegmentsFrom K b X from
    this _ J (fun _ h ↦ h)
  intro k
  induction k using ZFSet.inductionOn with
  | h k ih =>
    intro K hk i I hb hi
    rcases I.ord.eq_or_mem_of_subset K.ord hi with rfl | h
    · exact strong_self I hx
    have BK := B.cut K hk
    by_cases he : ∃ m, k = insert m m
    · obtain ⟨m, rfl⟩ := he
      have hm := ZFSet.mem_insert m m
      have him : i ⊆ m := (ZFSet.mem_insert_iff.mp h).elim
        (fun e ↦ e ▸ (fun _ h ↦ h : m ⊆ m)) (K.prev.ord.isTransitive i)
      have h' := ih _ hm K.prev (J.ord.isTransitive _ (hk hm))
      exact compose BK I K.prev hb him (subset_insert_self _) hx (h' _ I hb him)
        (step _ K (fun _ ha ↦ him (hb ha)) hk h')
    have hl : ∀ m ∈ k, insert m m ∈ k := by
      intro m hm
      have hs : insert m m ⊆ k := fun _ ha ↦ (ZFSet.mem_insert_iff.mp ha).elim
        (fun e ↦ e ▸ hm) (fun ha ↦ K.ord.isTransitive _ hm ha)
      exact ((ZFSet.isOrdinal_succ (K.ord.mem hm)).eq_or_mem_of_subset K.ord hs).resolve_left
        fun e ↦ he ⟨_, e.symm⟩
    exact strong_limit BK I hb h hl hx fun _ hm ↦
      ih _ hm (K.stage _ hm) (J.ord.isTransitive _ (hk hm))

/-- Lift the one-step estimates to segment bounds. Localization at a prefix
may be deduced from the segment bounds ending at that prefix. -/
theorem segments_of_local (B : LocalizationHypotheses J b X) (hx : X ∈ M.carrier)
    (step : ∀ k, ∀ K : C.Iter f (insert k k), b ⊆ k → insert k k ⊆ j →
      CaptureStep.LocalEstimate K X)
    (loc : ∀ k, ∀ K : C.Iter f k, b ⊆ k → k ∈ j →
      SegmentsFrom K b X → PrefixLocalizes K) :
    SegmentsFrom J b X := by
  refine segments_from B hx fun k K hb hk ih ↦ ?_
  have B' := B.cut K hk
  exact link (step _ K hb hk) (loc _ K.prev hb (hk (ZFSet.mem_insert k k)) ih)
    B'.mixing B'.sound hx

/-- Wide guides may use the Borel projection theorem at each prefix. -/
theorem LocalizationHypotheses.of_wide {C : Plan M.carrier true} {J : C.Iter f j}
    (hx : X ∈ M.carrier) (mix : Mixing J) (sound : C.Sound f j)
    (below : ∀ k, ∀ K : C.Iter f k, k ⊆ j → b ⊆ k → CaptureLocate.Below K X)
    (answers : ∀ k, ∀ K : C.Iter f (insert k k), b ⊆ k → insert k k ⊆ j → Answers K.prev K) :
    LocalizationHypotheses J b X := by
  refine ⟨mix, sound, answers, ?_⟩
  intro k K hk i I hb hi
  exact projectsBorel_of_augmented hx (below _ K hk (fun _ ha ↦ hi (hb ha)) _ I hi)

end TopologyByExample.Forcing.CaptureWords
