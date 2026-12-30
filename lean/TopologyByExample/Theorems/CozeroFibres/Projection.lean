/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroFibres.Open

/-!
# Products with a strongly connected factor

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CozeroFibres

open ZeroSets

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- The first projection forgets only coordinates invisible to real functions. -/
theorem fst_real [Nonempty Y] (h : StronglyConnectedSpace Y) :
    RealQuotient (Prod.fst : X × Y → X) := by
  refine ⟨isQuotientMap_fst, ?_⟩
  rintro f ⟨x, y⟩ ⟨z, t⟩ he
  change x = z at he
  subst z
  exact h.apply_eq_apply ⟨fun u ↦ f (x, u),
    f.continuous.comp (continuous_const.prodMk continuous_id)⟩ y t

/-- The corresponding assertion for the second projection. -/
theorem snd_real [Nonempty X] (h : StronglyConnectedSpace X) :
    RealQuotient (Prod.snd : X × Y → Y) := by
  refine ⟨isQuotientMap_snd, ?_⟩
  rintro f ⟨x, y⟩ ⟨z, t⟩ he
  change y = t at he
  subst t
  exact h.apply_eq_apply ⟨fun u ↦ f (u, y),
    f.continuous.comp (continuous_id.prodMk continuous_const)⟩ x z

/-- A retract inherits zero-set separation of cozero sets. -/
theorem zeroSetF_retract {r : X → Y} {s : Y → X}
    (hr : Continuous r) (hs : Continuous s) (he : LeftInverse r s)
    (hx : ZeroSetFSpace X) : ZeroSetFSpace Y := by
  constructor
  intro U V hu hv hd
  obtain ⟨A, B, ha, hb, hu', hv', hd'⟩ :=
    hx.out _ _ (hu.preimage hr) (hv.preimage hr) (hd.preimage r)
  refine ⟨_, _, ha.preimage hs, hb.preimage hs, ?_, ?_, hd'.preimage s⟩
  · exact fun y hy ↦ hu' (show r (s y) ∈ U from (he y).symm ▸ hy)
  · exact fun y hy ↦ hv' (show r (s y) ∈ V from (he y).symm ▸ hy)

/-- A retract inherits strong zero-dimensionality. -/
theorem stronglyZero_retract {r : X → Y} {s : Y → X}
    (hr : Continuous r) (hs : Continuous s) (he : LeftInverse r s)
    (hx : StronglyZeroDimensionalSpace X) : StronglyZeroDimensionalSpace Y := by
  constructor
  intro U V hu hv hd
  obtain ⟨A, ha, hu', hv'⟩ := hx.out _ _ (hu.preimage hr) (hv.preimage hr) (hd.preimage r)
  refine ⟨_, ha.preimage hs, ?_, ?_⟩
  · exact fun y hy ↦ hu' (show r (s y) ∈ U from (he y).symm ▸ hy)
  · exact fun y hy ↦ hv' (show r (s y) ∈ V from (he y).symm ▸ hy)

/-- The first factor inherits basic disconnectedness if the other factor is nonempty. -/
theorem basic_fst [Nonempty Y] :
    BasicallyDisconnectedSpace (X × Y) → BasicallyDisconnectedSpace X :=
  basic_image isQuotientMap_fst isOpenMap_fst

/-- The second factor inherits basic disconnectedness if the other factor is nonempty. -/
theorem basic_snd [Nonempty X] :
    BasicallyDisconnectedSpace (X × Y) → BasicallyDisconnectedSpace Y :=
  basic_image isQuotientMap_snd isOpenMap_snd

/-- The first factor inherits zero-set F if the other factor is nonempty. -/
theorem zeroSetF_fst [Nonempty Y] : ZeroSetFSpace (X × Y) → ZeroSetFSpace X :=
  zeroSetF_retract continuous_fst
    (continuous_id.prodMk (continuous_const (y := Classical.arbitrary Y))) fun _ ↦ rfl

/-- The second factor inherits zero-set F if the other factor is nonempty. -/
theorem zeroSetF_snd [Nonempty X] : ZeroSetFSpace (X × Y) → ZeroSetFSpace Y :=
  zeroSetF_retract continuous_snd
    ((continuous_const (y := Classical.arbitrary X)).prodMk continuous_id) fun _ ↦ rfl

/-- The first factor inherits strong zero-dimensionality if the other factor is nonempty. -/
theorem stronglyZero_fst [Nonempty Y] :
    StronglyZeroDimensionalSpace (X × Y) → StronglyZeroDimensionalSpace X :=
  stronglyZero_retract continuous_fst
    (continuous_id.prodMk (continuous_const (y := Classical.arbitrary Y))) fun _ ↦ rfl

/-- The second factor inherits strong zero-dimensionality if the other factor is nonempty. -/
theorem stronglyZero_snd [Nonempty X] :
    StronglyZeroDimensionalSpace (X × Y) → StronglyZeroDimensionalSpace Y :=
  stronglyZero_retract continuous_snd
    ((continuous_const (y := Classical.arbitrary X)).prodMk continuous_id) fun _ ↦ rfl

/-- Cozero complementation reflects to the first factor for strongly connected second factors. -/
theorem complemented_fst [Nonempty Y] (h : CozeroComplementedSpace (X × Y))
    (hy : StronglyConnectedSpace Y) : CozeroComplementedSpace X :=
  ((fst_real hy).complemented_iff isOpenMap_fst).mp h

/-- Cozero complementation reflects to the second factor for strongly connected first factors. -/
theorem complemented_snd [Nonempty X] (h : CozeroComplementedSpace (X × Y))
    (hx : StronglyConnectedSpace X) : CozeroComplementedSpace Y :=
  ((snd_real hx).complemented_iff isOpenMap_snd).mp h

end TopologyByExample.CozeroFibres
