/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerAssembly
public import TopologyByExample.Spaces.MartinPowerLimit

/-!
# Reading the common matching from the coordinate limits

The first component of every vertical limit is the projection.
The matching equations then remain valid when these maps are
assembled with the limiting homeomorphism on the first factor.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower

namespace Plan

variable {M X L J B D E : Type} [TopologicalSpace M] [TopologicalSpace X]
  {T : Tests M L} {S : Tests X J} (P : Plan T S B D E)
  [CompactSpace M] [CompactSpace X] [T2Space M]

theorem vertical_limit (R : Set (D × E)) (i : B) (h : ∃ v, (P.side i).Realizes R v) :
    ∃ f : M × X ≃ₜ M × X, (∀ p, (f p).1 = p.1) ∧
      ∀ a ∈ R, f ((P.d a.1).1, (P.d a.1).2 i) = ((P.d a.1).1, (P.e a.2).2 i) := by
  obtain ⟨v, hv⟩ := h
  obtain ⟨f, hf, ht⟩ := (vertical T (P.u i)).matched
    (fun p ↦ ((P.d p.1).1, (P.d p.1).2 i)) (fun p ↦ ((P.d p.1).1, (P.e p.2).2 i))
    R hv
  refine ⟨f, fun p ↦ ?_, hf⟩
  refine tendsto_nhds_unique ((continuous_fst.tendsto _).comp (ht p)) ?_
  exact tendsto_const_nhds.congr (fun n ↦ (Vertical.fst
    (T := T) (c := P.u i) (v n) p).symm)

theorem realize (R : Set (D × E)) (h : ∀ i, ∃ v, (P.slots i).Realizes R v) :
    ∃ f : Total M B X ≃ₜ Total M B X, ∀ p ∈ R, f (P.d p.1) = P.e p.2 := by
  obtain ⟨v, hv⟩ := h none
  obtain ⟨f, hf, _⟩ := (master P.c).matched (fun p ↦ (P.d p.1).1) (fun p ↦ (P.e p.2).1)
    R hv
  choose g hg he using fun i ↦ P.vertical_limit R i (h (some i))
  exact ⟨assembly f g hg, fun p hp ↦ Prod.ext (hf p hp)
    (funext fun i ↦ congrArg Prod.snd (he i p hp))⟩

end Plan

end TopologyByExample.MartinPower
