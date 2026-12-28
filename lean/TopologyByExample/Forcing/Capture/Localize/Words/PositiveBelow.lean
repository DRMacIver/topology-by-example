/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Possible
public import TopologyByExample.Forcing.Capture.Localize.Words.Positive

/-!
# Positive possibilities below any condition

Restrict a test to the cone below the given condition before
descending to a positive pattern. The resulting localization
witnesses all refine the original condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces CaptureEvents CaptureRank CaptureLists CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureProjection PartitionForcing
open Capture.Trace (Alphabet Budget)

variable {M : CTM.{u}} {X Y H E D j f m p : ZFSet.{u}}

/-- Restriction of a Borel event to any open region is Borel. -/
theorem CaptureEvents.Borel.masking {P : ForcingPoset M.carrier}
    (he : Borel P X m E) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hd : Region P D) : Borel P X m (mask D (tuples M.carrier X m) E) := by
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  refine Borel.of_happens (mask_code ht hd he.toCode) hx hm fun G hg ↦ ?_
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hmv := trans (omega_mem (M := (M.extend _ hg).carrier)) hm
  have h := Test.const (hv hx) hmv (∃ p ∈ G, p ∈ D)
  exact (h.and (he.happens hx hm hg) (hv hx) hmv).of_iff fun _ _ ↦
    (happens_mask hg.toIsFilter hd he.toCode).symm

namespace CaptureWords

variable {C : Plan M.carrier true} {I : C.Iter f ∅} {J : C.Iter f j} {c : ℕ → ℕ}

/-- Below a condition with positive possibilities the localization bound
can be imposed while keeping the possibilities positive. -/
theorem Strong.positive_below (h : Strong I J X) (B : LocalizationHypotheses J ∅ X)
    (hx : X ∈ M.carrier) (hl : Localizes M.carrier M.carrier X)
    (hs : Descends J X) (hm : m ∈ ZFSet.omega) (hc : Budget M.carrier c)
    (ha : Alphabet M.carrier Y H) (he : Names J.poset X m H E)
    (hd : Borel J.poset X m D) (hp : p ∈ J.poset.P)
    (hn : ¬ Thin M.carrier X m (PossibleBelow J.poset (At D) p)) :
    ∃ L, Slim M.carrier Y c L ∧ ¬ Thin M.carrier X m
      (PossibleBelow J.poset (fun q t ↦ At D q t ∧ Captures J Y H E t L q) p) := by
  have hD := hd.masking hx hm (region_cone hp)
  have hpos : ¬ Thin M.carrier X m
      (Realizes J (mask (cone J.poset p) (tuples M.carrier X m) D) ∅) := by
    rintro ⟨A, hA, hs, hc, h⟩
    refine hn ⟨A, hA, hs, hc, ?_⟩
    rintro t ht hd' ha ⟨q, hq, hqp, hqt⟩
    exact h _ ht hd' ha ⟨q, hq, agree_empty.symm, hD.toCode.forces
      ((at_mask hd.toCode).mpr ⟨ZFSet.mem_sep.mpr ⟨hq, hqp⟩, hqt⟩)⟩
  obtain ⟨L, hL, hL'⟩ := h.positive_bound B hx hl hs hm hc ha he hD hpos
  refine ⟨_, hL, ?_⟩
  rintro ⟨A, hA, hs, hc, h⟩
  refine hL' ⟨A, hA, hs, hc, ?_⟩
  rintro t ht hd' ha ⟨q, hq, hqt, hcap⟩
  obtain ⟨hcone, hD⟩ := (at_mask hd.toCode).mp hqt
  exact h _ ht hd' ha ⟨q, hq, (ZFSet.mem_sep.mp hcone).2, hD, hcap⟩

end CaptureWords

end TopologyByExample.Forcing
