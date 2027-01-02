/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.CompactBound
public import TopologyByExample.Forcing.Internal.UpperTests

/-!
# Using an upper model of Choice for first countable spaces

The assignment of local bases and the closing argument take place upstairs.
Only small closed parts need be compact there. The resulting size bound
descends to the original model. Once the carrier has this bound, even its
topology is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

section

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveModel N] {e : Agreement M N}
  {S : Space M}

theorem FirstCountable.small_of_closed_of_upper (hf : FirstCountable M S.carrier S.opens)
    (h : e.Protects (powersetIn M ZFSet.omega))
    (hc : ∀ A : S.Part, Small M A.val → A.IsClosed → Compact M A.val A.traces)
    (hh : Hausdorff S.carrier S.opens) : Small M S.carrier := by
  have hs := (S.firstCountable_extend e.subset hf).small_of_closed (S := S.extend e.subset)
    (S.compact_small_closed h hc) ((S.hausdorff_extend_iff e.subset).mpr hh)
  rw [Small, e.reals] at hs
  exact (h.carrier.injection_into S.carrier_mem).mp hs

theorem FirstCountable.small_of_upper (hf : FirstCountable M S.carrier S.opens)
    (h : e.Protects (powersetIn M ZFSet.omega)) (hc : Compact M S.carrier S.opens)
    (hh : Hausdorff S.carrier S.opens) : Small M S.carrier :=
  hf.small_of_closed_of_upper (S := S) h (fun _ _ hd ↦ hc.closed_subspace hd) hh

theorem FirstCountable.compact_extend (hf : FirstCountable M S.carrier S.opens)
    (h : e.Protects (powersetIn M ZFSet.omega)) (hc : Compact M S.carrier S.opens)
    (hh : Hausdorff S.carrier S.opens) : Compact N S.carrier (S.extend e.subset).opens := by
  have hs := h.of_injection S.carrier_mem (hf.small_of_upper (S := S) h hc hh)
  have he : (S.extend e.subset).opens = S.opens := by
    ext U
    exact ⟨fun hu ↦ (S.old_open_iff e.subset (hs.carrier.recover
      (trans (S.extend e.subset).opens_mem hu) ((S.extend e.subset).topology.subset hu))).mp hu,
      fun hu ↦ S.opens_subset e.subset hu⟩
  rw [he]
  exact (Agreement.OnSpace.of_carrier hs.carrier hs.parts S.opens_mem S.topology).compact.mpr hc

end

/-- The size bound in the upper model reduces L to small tests in the original model. -/
theorem L.reduces : SpaceLaw.Reduces.{u} L.law TestBound.reals := by
  intro M N _ _ e h hp
  let : ModelOf CountableChoiceIn M :=
    { holds := e.countableChoice TransitiveModel.countableChoice }
  refine ForSpaces.iff_forall.mpr fun S hc hh hn ↦ ?_
  have hcc : CountablyCompact M S.carrier S.opens := fun A ha _ ↦ hc A ha
  have hs := (hn.firstCountable (S := S) hcc).small_of_upper (S := S) h hc hh
  exact hp _ S.carrier_mem _ S.opens_mem S.topology hs hc hh hn

theorem L.middle {G : CTM.{u}} {E : Symmetric.Interval G}
    (h : E.Protects (powersetIn G.carrier ZFSet.omega)) : L E.middle.carrier ↔ L G.carrier :=
  L.reduces.middle h

end TopologyByExample.Forcing.Internal
