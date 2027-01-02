/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.CompactComparison
public import TopologyByExample.Forcing.Internal.ClosedParts
public import TopologyByExample.Forcing.Internal.KolmogorovNormal
public import TopologyByExample.Forcing.Internal.KolmogorovCovers

/-!
# Testing N on small closed subspaces

First pass to the Kolmogorov quotient. It is Hausdorff and first
countable. If all its small closed subspaces are compact the cardinal
bound applies upstairs, and the quotient is itself small. Compactness
then follows from the hypothesis on small spaces and passes back to
the original, possibly non-T₁ space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

theorem N.reduces : SpaceLaw.Reduces.{u} N.law TestBound.reals := by
  intro M W _ _ e h hp
  let : ModelOf CountableChoiceIn M :=
    { holds := e.countableChoice TransitiveModel.countableChoice }
  refine ForSpaces.iff_forall.mpr fun S hn hc ↦ ?_
  let T := Space.Kolmogorov.space S
  have hn' := (Space.Kolmogorov.perfectlyNormal S).mpr hn
  have hc' := (Space.Kolmogorov.countablyCompact S).mpr hc
  have ht := Space.Kolmogorov.t1 S hn
  have hh := hn'.1.hausdorff (S := T) ht
  have hf := hn'.firstCountable (S := T) hc'
  have hs : Small M T.carrier := by
    refine hf.small_of_closed_of_upper (S := T) h (fun A hsm hd ↦ ?_) hh
    exact hp _ A.mem _ A.traces_mem A.traces_topology hsm
      (hn'.closed_subspace hd) (hc'.closed_subspace hd)
  exact (Space.Kolmogorov.compact S).mp (hp _ T.carrier_mem _ T.opens_mem T.topology hs hn' hc')

theorem N.middle {G : CTM.{u}} {E : Symmetric.Interval G}
    (h : E.Protects (powersetIn G.carrier ZFSet.omega)) : N E.middle.carrier ↔ N G.carrier :=
  N.reduces.middle h

end TopologyByExample.Forcing.Internal
