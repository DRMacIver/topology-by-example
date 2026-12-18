/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.TinyBundle024
public import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.SparseTwin006

/-!
# Two wedges with dispersion points and no regular open basis

In the first summand a point has only dense neighbourhoods. Any regular
open neighbourhood in the wedge then contains the punctured summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace OnePoint

namespace TopologyByExample.DispersionWedges

open WedgeAt ClosedPointWedge

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem obstruction {a b c x : X} (hd : ∀ U : Set X, IsOpen U → a ∈ U → Dense U)
    (hb : IsClosed ({b} : Set X)) (hc : IsClosed ({c} : Set X))
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    {f : X → Y} (hf : IsClosedEmbedding f) (ho : IsOpen (f '' {x}ᶜ)) :
    ¬ SemiregularSpace Y := by
  intro h
  have hw := (hf.isClosedMap _ (hb.union hc)).isOpen_compl
  have ha : f a ∈ (f '' ({b} ∪ {c}))ᶜ := by
    rintro ⟨z, hz, he⟩
    obtain rfl := hf.injective he
    exact hz.elim hab hac
  obtain ⟨V, hv, haV, hs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open ha hw
  have hr : IsRegularOpen V := hv
  have hden := hd _ (hr.isOpen.preimage hf.continuous) haV
  have hsub : f '' {x}ᶜ ⊆ closure V := by
    rintro _ ⟨z, _, rfl⟩
    exact hf.continuous.closure_preimage_subset V (hden z)
  have hmem : f '' {x}ᶜ ⊆ V := by
    rw [← isRegularOpen_iff.mp hr]
    exact interior_maximal hsub ho
  by_cases he : b = x
  · exact hs (hmem ⟨c, he ▸ hbc.symm, rfl⟩) ⟨c, Or.inr rfl, rfl⟩
  exact hs (hmem ⟨b, he, rfl⟩) ⟨b, Or.inl rfl, rfl⟩

private theorem wedge_obstruction [hx : HasClosedPoint X] [hy : HasClosedPoint Y]
    {a b c : X} (hd : ∀ U : Set X, IsOpen U → a ∈ U → Dense U)
    (hb : IsClosed ({b} : Set X)) (hc : IsClosed ({c} : Set X))
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : ¬ SemiregularSpace (ClosedPointWedge X Y) := by
  rw [Homeomorph.semiregularSpace_iff equivWedgeAt]
  have hw := isClosed_canonicalBasepoint hx
  exact obstruction hd hb hc hab hac hbc
    (isClosedEmbedding_inl (x₀ := canonicalBasepoint hx) (isClosed_canonicalBasepoint hy))
    (isOpen_image_inl_of_notMem hw.isOpen_compl (by simp))

private theorem open_closed : HasClosedPoint (OpenExtension X) :=
  ⟨OpenExtension.point, OpenExtension.isClosed_singleton_point⟩

/-- The dispersion tail wedged with the open extension of a disjoint sum. -/
abbrev TailWedge := ClosedPointWedge DispersionTailNat (OpenExtension (ℚ ⊕ ArensSpace))

/-- The compactified rationals wedged with the open extension of Arens space. -/
abbrev RationalWedge := ClosedPointWedge (OnePoint ℚ) (OpenExtension ArensSpace)

open DispersionTail

private theorem dense_apex (U : Set DispersionTailNat) (ho : IsOpen U) (hx : apex ∈ U) :
    Dense U := by
  have hm := (DispersionTail.isOpen_iff.mp ho).2 hx
  intro x
  cases x with
  | apex => exact subset_closure hx
  | iso r n => exact subset_closure (hm r n)
  | lim r =>
    exact mem_closure_of_tendsto (tendsto_iso_lim r) (Filter.Eventually.of_forall (hm r))

/-- A regular open neighbourhood of the apex cannot omit both limits. -/
theorem tail_not_semiregular : ¬ SemiregularSpace TailWedge := by
  have := open_closed (X := ℚ ⊕ ArensSpace)
  have h (i : ℕ) : IsClosed ({lim i} : Set DispersionTailNat) := by
    simpa using isClosedEmbedding_lim.isClosedMap _ (isClosed_singleton (x := i))
  exact wedge_obstruction dense_apex (h 0) (h 1) (by simp) (by simp) (by simp)

/-- A regular open neighbourhood of infinity cannot omit both rationals. -/
theorem opc_wedge_not_semiregular :
    ¬ SemiregularSpace (ClosedPointWedge (OnePoint ℚ) (OpenExtension X)) := by
  have := open_closed (X := X)
  have : HasClosedPoint (OnePoint ℚ) := ⟨∞, isClosed_singleton⟩
  exact wedge_obstruction (a := ∞) (b := ↑(0 : ℚ)) (c := ↑(1 : ℚ))
    (fun _ ho ha ↦ OpcRationals.dense_of_mem_nhds_infty (ho.mem_nhds ha))
    isClosed_singleton isClosed_singleton (by simp) (by simp) (by simp)

/-- The wedge using Arens space fails semiregularity. -/
theorem rational_not_semiregular : ¬ SemiregularSpace RationalWedge :=
  opc_wedge_not_semiregular

/-- The wedge using the rationals fails semiregularity. -/
theorem double_not_semiregular :
    ¬ SemiregularSpace (ClosedPointWedge (OnePoint ℚ) (OpenExtension ℚ)) :=
  opc_wedge_not_semiregular

/-- Both summands have closed dispersion points. -/
theorem tail_dispersion : HasDispersionPoint TailWedge := by
  have := open_closed (X := ℚ ⊕ ArensSpace)
  have := ArensSpace.scatteredSpace
  have ht : TotallyDisconnectedSpace (ℚ ⊕ ArensSpace) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  have := OpenExtension.hasDispersionPoint_iff.mpr ht
  exact hasDispersionPoint_of_exists_closed_dispersion
    ⟨apex, isClosed_singleton_apex, isTotallyDisconnected_compl_apex⟩
    exists_closed_dispersion_of_ultraconnected

end TopologyByExample.DispersionWedges
