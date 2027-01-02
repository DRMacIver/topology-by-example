/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Thinning

/-!
# Sequential compactness of countably indexed Cantor cubes

An injection of the coordinates into ω suffices. Each coordinate
question has its own row in the binary relation to which we apply
the diagonal lemma. Rows outside the injection's image are false.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology.Cube

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {w I : M.Domain}

/-- In the structure, any countably indexed binary cube is sequentially compact. -/
theorem seqCompact_of_countable (hw : M.Naturals w) (hi : M.BoundedBy I w) :
    SeqCompact M w (M.power I) (opens w I) := by
  obtain ⟨e, he⟩ := hi.witness
  refine (seqCompact_iff_stable hw I).mpr fun f _ => ?_
  obtain ⟨A, ha, hc, hs⟩ := constant_diagonal hw
    (fun k n => ∃ i, M.Edge e i k ∧ Bit M f n i)
  refine ⟨A, ha, hc, fun i hi => ?_⟩
  obtain ⟨k, hk, hik⟩ := he.1.total hi
  rcases hs k hk with h | h
  · left
    refine h.weaken ?_
    rintro n _ ⟨j, hjk, hj⟩
    exact he.unique hjk hik ▸ hj
  · exact .inr (h.weaken fun _ _ hn hbit => hn ⟨i, hik, hbit⟩)

theorem not_splitting_of_countable (hw : M.Naturals w) (hi : M.BoundedBy I w) :
    ¬ HasSplitting M w I :=
  (seqCompact_iff hw _).mp (seqCompact_of_countable hw hi)

/-- Cantor space is sequentially compact. -/
theorem cantor_seqCompact (hw : M.Naturals w) : SeqCompact M w (M.power w) (opens w w) :=
  seqCompact_of_countable hw (BoundedBy.of_subset (subset_refl w))

end Topology.Cube

end TopologyByExample.Forcing.MembershipModel
