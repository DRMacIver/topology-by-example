/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Transfer
public import TopologyByExample.Forcing.Preservation.Closed

/-!
# Preservation of sequential compactness by closed forcing

Countable closure protects a pre-existing bad sequence, since its new convergent
subsequences would require new reals. If the forcing is closed through the size of the
index set as well, the points and sequences do not change. The equivalence uses the
coordinate test so no equality of the sets of opens is assumed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  {κ δ I : ZFSet.{u}}

/-- Under agreement on the points and absence of new countable sequences of ground
elements, the two models agree on sequential compactness of the cube. -/
theorem seqCompact_iff_of_same_points (h : ShortSequences M N κ) (hω : ZFSet.omega ∈ κ)
    (hI : I ∈ M) (he : powersetIn N I = powersetIn M I) :
    Internal.SeqCompact N (powersetIn N I) (opens N I) ↔
      Internal.SeqCompact M (powersetIn M I) (opens M I) := by
  rw [seqCompact_cube_iff (h.subset hI), seqCompact_cube_iff hI]
  have hp := powersetIn_mem hI
  have hf : funsIn N ZFSet.omega (powersetIn M I) = funsIn M ZFSet.omega (powersetIn M I) := by
    apply ZFSet.ext
    intro f
    rw [mem_funsIn omega_mem (h.subset hp), mem_funsIn omega_mem hp]
    exact ⟨fun ⟨hf, hg⟩ ↦ ⟨h.mem hω hp hf hg, hg⟩, fun ⟨hf, hg⟩ ↦ ⟨h.subset hf, hg⟩⟩
  unfold SeqCompact
  rw [he, hf, h.powersetIn_eq hω omega_mem (hasInjectionIn_refl omega_mem)]

/-- The size of the coordinates alone suffices to apply the preservation theorem. -/
theorem seqCompact_iff_of_shortSequences (h : ShortSequences M N κ) (hω : ZFSet.omega ∈ κ)
    (hd : δ ∈ κ) (hI : I ∈ M) (hi : HasInjectionIn M I δ) :
    Internal.SeqCompact N (powersetIn N I) (opens N I) ↔
      Internal.SeqCompact M (powersetIn M I) (opens M I) :=
  seqCompact_iff_of_same_points h hω hI (h.powersetIn_eq hd hI hi)

/-- Countably closed forcing preserves any counterexample to sequential compactness of
a binary cube on ground-model coordinates, even if it adds points to the cube. -/
theorem countablyClosed_not_seqCompact (M : CTM.{u}) {P : ForcingPoset M.carrier}
    (hc : IsCountablyClosedIn M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hI : I ∈ M.carrier) (hm : ¬ Internal.SeqCompact M.carrier (powersetIn M.carrier I)
      (opens M.carrier I)) :
    let N := (M.extend P hG).carrier
    ¬ Internal.SeqCompact N (powersetIn N I) (opens N I) :=
  not_seqCompact_of_same_reals (hc.sequences hG).subset hI
    (countablyClosed_powersetIn_omega_eq M P hc hG) hm

/-- Closure below `ω₂` gives preservation in both directions for the first uncountable
cube, using each model's own first uncountable ordinal. -/
theorem closedBelowAlephTwo_seqCompact_iff (M : CTM.{u}) {P : ForcingPoset M.carrier}
    (hc : ClosedBelow P (aleph2In M.carrier)) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    let N := (M.extend P hG).carrier
    Internal.SeqCompact N (powersetIn N (aleph1In N)) (opens N (aleph1In N)) ↔
      Internal.SeqCompact M.carrier (powersetIn M.carrier (aleph1In M.carrier))
        (opens M.carrier (aleph1In M.carrier)) := by
  intro N
  have h := hc.sequences aleph2In_mem isOrdinal_aleph2In hG
  have hw : ZFSet.omega ∈ aleph2In M.carrier :=
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In
  rw [h.aleph1 hw]
  exact seqCompact_iff_of_shortSequences h hw aleph1In_mem_aleph2In aleph1In_mem
    (hasInjectionIn_refl aleph1In_mem)

end TopologyByExample.Forcing.InternalCube
