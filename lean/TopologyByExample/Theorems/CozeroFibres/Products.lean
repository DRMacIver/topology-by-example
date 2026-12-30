/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroFibres.Projection

/-!
# Products preserving zero-set separation and cozero closure properties

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CozeroFibres

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

private theorem zeroSetF_of_empty [IsEmpty X] : ZeroSetFSpace X := by
  have : BasicallyDisconnectedSpace X := stronglyConnected_basicallyDisconnected
  exact basicallyDisconnected_zeroSetF

private theorem zeroSetF_fSpace_of_empty [IsEmpty X] : FSpace X := by
  have : ZeroSetFSpace X := zeroSetF_of_empty
  exact zeroSetF_fSpace

private theorem stronglyZero_of_empty [IsEmpty X] : StronglyZeroDimensionalSpace X :=
  ⟨fun _ _ _ _ _ ↦ ⟨∅, isClopen_empty, fun x ↦ isEmptyElim x, fun x ↦ isEmptyElim x⟩⟩

/-- A strongly connected second factor preserves basic disconnectedness. -/
theorem basic_prod_fst (hx : BasicallyDisconnectedSpace X)
    (hy : StronglyConnectedSpace Y) : BasicallyDisconnectedSpace (X × Y) := by
  rcases isEmpty_or_nonempty Y with h | h
  · exact stronglyConnected_basicallyDisconnected
  exact ((fst_real hy).basic_iff isOpenMap_fst).mpr hx

/-- A strongly connected first factor preserves basic disconnectedness. -/
theorem basic_prod_snd (hx : StronglyConnectedSpace X)
    (hy : BasicallyDisconnectedSpace Y) : BasicallyDisconnectedSpace (X × Y) := by
  rcases isEmpty_or_nonempty X with h | h
  · exact stronglyConnected_basicallyDisconnected
  exact ((snd_real hx).basic_iff isOpenMap_snd).mpr hy

/-- A strongly connected second factor preserves the F-space property. -/
theorem fSpace_prod_fst (hx : FSpace X)
    (hy : StronglyConnectedSpace Y) : FSpace (X × Y) := by
  rcases isEmpty_or_nonempty Y with h | h
  · exact zeroSetF_fSpace_of_empty
  exact ((fst_real hy).fSpace_iff isOpenMap_fst).mpr hx

/-- A strongly connected first factor preserves the F-space property. -/
theorem fSpace_prod_snd (hx : StronglyConnectedSpace X)
    (hy : FSpace Y) : FSpace (X × Y) := by
  rcases isEmpty_or_nonempty X with h | h
  · exact zeroSetF_fSpace_of_empty
  exact ((snd_real hx).fSpace_iff isOpenMap_snd).mpr hy

/-- A strongly connected second factor preserves the zero-set F-space property. -/
theorem zeroSetF_prod_fst (hx : ZeroSetFSpace X)
    (hy : StronglyConnectedSpace Y) : ZeroSetFSpace (X × Y) := by
  rcases isEmpty_or_nonempty Y with h | h
  · exact zeroSetF_of_empty
  exact ((fst_real hy).zeroSetF_iff).mpr hx

/-- A strongly connected first factor preserves the zero-set F-space property. -/
theorem zeroSetF_prod_snd (hx : StronglyConnectedSpace X)
    (hy : ZeroSetFSpace Y) : ZeroSetFSpace (X × Y) := by
  rcases isEmpty_or_nonempty X with h | h
  · exact zeroSetF_of_empty
  exact ((snd_real hx).zeroSetF_iff).mpr hy

/-- A strongly connected second factor preserves strong zero-dimensionality. -/
theorem stronglyZero_prod_fst (hx : StronglyZeroDimensionalSpace X)
    (hy : StronglyConnectedSpace Y) : StronglyZeroDimensionalSpace (X × Y) := by
  rcases isEmpty_or_nonempty Y with h | h
  · exact stronglyZero_of_empty
  exact ((fst_real hy).stronglyZero_iff).mpr hx

/-- A strongly connected first factor preserves strong zero-dimensionality. -/
theorem stronglyZero_prod_snd (hx : StronglyConnectedSpace X)
    (hy : StronglyZeroDimensionalSpace Y) : StronglyZeroDimensionalSpace (X × Y) := by
  rcases isEmpty_or_nonempty X with h | h
  · exact stronglyZero_of_empty
  exact ((snd_real hx).stronglyZero_iff).mpr hy

end TopologyByExample.CozeroFibres
