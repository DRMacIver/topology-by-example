/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne

/-!
# Gδ points and diagonals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [τ : TopologicalSpace X] [TopologicalSpace Y]

/-- Gδ points pull back along continuous injections. -/
theorem gdeltaPoints_of_injective {f : X → Y} (hf : Continuous f) (hi : Function.Injective f)
    (h : ∀ y : Y, IsGδ ({y} : Set Y)) (x : X) : IsGδ ({x} : Set X) := by
  have he : f ⁻¹' {f x} = {x} := Set.ext fun _ ↦ hi.eq_iff
  exact he ▸ (h (f x)).preimage hf

/-- Gδ diagonals pull back along continuous injections. -/
theorem gdeltaDiagonal_of_injective {f : X → Y} (hf : Continuous f) (hi : Function.Injective f)
    (h : IsGδ (diagonal Y)) : IsGδ (diagonal X) := by
  have he : Prod.map f f ⁻¹' diagonal Y = diagonal X := by
    ext ⟨x, y⟩
    exact hi.eq_iff
  exact he ▸ h.preimage (hf.prodMap hf)

/-- Having Gδ points is invariant under homeomorphism. -/
theorem Homeomorph.gdeltaPoints_iff (e : X ≃ₜ Y) :
    (∀ x : X, IsGδ ({x} : Set X)) ↔ ∀ y : Y, IsGδ ({y} : Set Y) :=
  ⟨gdeltaPoints_of_injective e.symm.continuous e.symm.injective,
   gdeltaPoints_of_injective e.continuous e.injective⟩

/-- Having a Gδ diagonal is invariant under homeomorphism. -/
theorem Homeomorph.gdeltaDiagonal_iff (e : X ≃ₜ Y) : IsGδ (diagonal X) ↔ IsGδ (diagonal Y) :=
  ⟨gdeltaDiagonal_of_injective e.symm.continuous e.symm.injective,
   gdeltaDiagonal_of_injective e.continuous e.injective⟩

/-- A section of a Gδ diagonal is a Gδ singleton. -/
theorem gdeltaPoints_of_gdeltaDiagonal (h : IsGδ (diagonal X)) (x : X) :
    IsGδ ({x} : Set X) :=
  h.preimage (continuous_id.prodMk (continuous_const (y := x)))

/-- A coarser metrizable topology supplies a Gδ diagonal. -/
theorem gdeltaDiagonal_of_submetrizable [h : SubmetrizableSpace X] : IsGδ (diagonal X) := by
  obtain ⟨t, hle, hm⟩ := h.exists_metrizable_le
  refine @gdeltaDiagonal_of_injective X X τ t id (@continuous_id_of_le X τ t hle)
    Function.injective_id ?_
  let _ := t
  exact isClosed_diagonal.isGδ

/-- In a countable T₁ space the complement of the diagonal is countable and Fσ. -/
theorem gdeltaDiagonal_of_countable [Countable X] [T1Space X] : IsGδ (diagonal X) := by
  simpa only [compl_compl] using (diagonal X)ᶜ.to_countable.isGδ_compl

/-- Gδ points imply the T₁ axiom. -/
theorem t1Space_of_gdeltaPoints (h : ∀ x : X, IsGδ ({x} : Set X)) : T1Space X := by
  refine t1Space_iff_exists_open.2 fun x y hxy ↦ ?_
  obtain ⟨U, ho, he⟩ := (h x).eq_iInter_nat
  have hy : y ∉ ⋂ n, U n := by rw [← he]; exact Ne.symm hxy
  rw [mem_iInter, not_forall] at hy
  obtain ⟨n, hn⟩ := hy
  exact ⟨U n, ho n, mem_iInter.1 (he ▸ mem_singleton x) n, hn⟩

/-- A countable neighbourhood in a T₁ space isolates its centre by countably many opens. -/
theorem gdeltaPoints_of_locallyCountable [h : LocallyCountableSpace X] [T1Space X]
    (x : X) : IsGδ ({x} : Set X) := by
  obtain ⟨s, hs, hc⟩ := h.out x
  have hx := mem_interior_iff_mem_nhds.mpr hs
  have he : {x} = interior s ∩ (s \ {x})ᶜ := by
    ext y
    constructor
    · rintro rfl
      exact ⟨hx, fun hy ↦ hy.2 rfl⟩
    · exact fun hy ↦ by_contra fun hn ↦ hy.2 ⟨interior_subset hy.1, hn⟩
  rw [he]
  exact isOpen_interior.isGδ.inter (hc.mono sdiff_subset).isGδ_compl

/-- A hyperconnected Baire space with Gδ points has at most one point. -/
theorem subsingleton_of_baire_of_preirreducible_of_gdeltaPoints [BaireSpace X]
    [PreirreducibleSpace X] (h : ∀ x : X, IsGδ ({x} : Set X)) : Subsingleton X := by
  let _ := t1Space_of_gdeltaPoints h
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨U, ho, he⟩ := (h y).eq_iInter_nat
  have hd : Dense ({y} : Set X) := by
    rw [he]
    exact dense_iInter_of_isOpen ho fun n ↦
      (ho n).dense ⟨y, mem_iInter.1 (he ▸ mem_singleton y) n⟩
  simpa only [isClosed_singleton.closure_eq, mem_singleton_iff] using hd x

/-- Gδ points in a P-space are open. -/
theorem discreteTopology_of_pSpace_of_gdeltaPoints [PSpace X]
    (h : ∀ x : X, IsGδ ({x} : Set X)) : DiscreteTopology X :=
  discreteTopology_iff_isOpen_singleton.mpr fun x ↦ isOpen_of_isGδ (h x)

/-- A countably compact regular space with Gδ points is first countable. -/
theorem firstCountable_of_countablyCompact_of_gdeltaPoints [CountablyCompactSpace X]
    [RegularSpace X] (h : ∀ x : X, IsGδ ({x} : Set X)) : FirstCountableTopology X := by
  let _ := t1Space_of_gdeltaPoints h
  exact firstCountableTopology_of_regularSpace_of_isGδ_closure
    (fun x ↦ by rw [isClosed_singleton.closure_eq]; exact h x)
    fun _ ↦ ⟨univ, univ_mem, CountablyCompactSpace.isCountablyCompact_univ⟩

/-- A locally compact Hausdorff space with Gδ points is first countable. -/
theorem firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints [WeaklyLocallyCompactSpace X]
    [T2Space X] (h : ∀ x : X, IsGδ ({x} : Set X)) : FirstCountableTopology X :=
  firstCountableTopology_of_regularSpace_of_isGδ_closure
    (fun x ↦ by rw [isClosed_singleton.closure_eq]; exact h x)
    fun x ↦
      let ⟨K, hK, hKx⟩ := exists_compact_mem_nhds x
      ⟨K, hKx, hK.isCountablyCompact⟩

/-- A first-countable T₁ space has Gδ points. -/
theorem gdeltaPoints_of_firstCountable [FirstCountableTopology X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
  IsGδ.singleton

/-- A perfectly normal T₁ space has Gδ points. -/
theorem gdeltaPoints_of_perfectlyNormal [PerfectlyNormalSpace X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
  fun _ ↦ isClosed_singleton.isGδ

namespace ModifiedFort

/-- The exceptional points cannot be singled out by countably many neighbourhoods. -/
theorem not_gdeltaPoints {A : Type*} [Uncountable A] :
    ¬ ∀ x : ModifiedFort A, IsGδ ({x} : Set (ModifiedFort A)) := by
  intro h
  obtain ⟨U, ho, he⟩ := (h (infty false)).eq_iInter_nat
  have hx (n : ℕ) : infty false ∈ U n := mem_iInter.1 (he ▸ mem_singleton _) n
  have hc : (⋃ n, (some ⁻¹' U n)ᶜ).Countable :=
    countable_iUnion fun n ↦ (mem_nhds_infty_iff.1 ((ho n).mem_nhds (hx n))).2.countable
  apply not_countable (α := A)
  apply countable_univ_iff.1
  refine hc.mono fun a _ ↦ ?_
  by_contra ha
  have ha' : some a ∈ ⋂ n, U n :=
    mem_iInter.2 fun n ↦ by_contra fun hn ↦ ha (mem_iUnion.2 ⟨n, hn⟩)
  rw [← he] at ha'
  exact some_ne_infty a false ha'

end ModifiedFort

/-- A principal singleton in Bing's example G fails to be Gδ. -/
theorem BingExampleG.not_gdeltaPoints :
    ¬ ∀ x : BingExampleG.Space, IsGδ ({x} : Set BingExampleG.Space) :=
  fun h ↦ BingExampleG.not_isGδ_singleton_point 0 (h _)

namespace FiniteSupportOrdinalPower

/-- The compact ordinal axis would be first countable if every point were Gδ. -/
theorem not_gdeltaPoints : ¬ ∀ x : Space, IsGδ ({x} : Set Space) :=
  fun h ↦ OmegaOnePlusOne.not_firstCountableTopology
    (firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints
      (gdeltaPoints_of_injective continuous_axis leftInverse_axis.injective h))

end FiniteSupportOrdinalPower

/-- The lexicographic integer power over the countable ordinals is a P-space. -/
theorem LexicographicIntegerOmegaOne.pSpace : PSpace LexicographicIntegerOmegaOne where
  isOpen_of_isGδ s hs := by
    obtain ⟨U, ho, he⟩ := hs.eq_iInter_nat
    rw [he]
    exact LexicographicIntegerOmegaOne.isOpen_iInter U ho

open Cardinal in
/-- Countably many basic neighbourhoods of zero leave a free coordinate. -/
theorem NaturalsContinuumPower.not_gdeltaPoints :
    ¬ ∀ x : NaturalsContinuumPower, IsGδ ({x} : Set NaturalsContinuumPower) := by
  classical
  intro h
  let z : NaturalsContinuumPower := fun _ ↦ 0
  obtain ⟨U, ho, he⟩ := (h z).eq_iInter_nat
  have hx (n : ℕ) : z ∈ U n := mem_iInter.1 (he ▸ mem_singleton _) n
  choose I A hA hsub using fun n ↦ isOpen_pi_iff.mp (ho n) z (hx n)
  have hc : (⋃ n, (I n : Set unitInterval)).Countable :=
    countable_iUnion fun n ↦ (I n).finite_toSet.countable
  obtain ⟨a, ha⟩ : ∃ a, a ∉ ⋃ n, (I n : Set unitInterval) := by
    by_contra! h'
    have : Countable unitInterval := countable_univ_iff.mp (hc.mono fun i _ ↦ h' i)
    have hle := Cardinal.mk_le_aleph0 (α := unitInterval)
    rw [mk_unitInterval] at hle
    exact not_le_of_gt aleph0_lt_continuum hle
  let y : NaturalsContinuumPower := Function.update z a 1
  have hy : y ∈ ⋂ n, U n := by
    refine mem_iInter.2 fun n ↦ hsub n fun i hi ↦ ?_
    have hia : i ≠ a := fun he ↦ ha (mem_iUnion.mpr ⟨n, he ▸ hi⟩)
    simpa only [y, Function.update_of_ne hia] using (hA n i hi).2
  rw [← he, mem_singleton_iff] at hy
  have hbad : y a = 0 := congrFun hy a
  simp [y] at hbad

/-- The larger power contains a copy of the continuum power. -/
theorem NaturalsSupercontinuumPower.not_gdeltaPoints :
    ¬ ∀ x : NaturalsSupercontinuumPower, IsGδ ({x} : Set NaturalsSupercontinuumPower) := by
  intro h
  obtain ⟨f, hf⟩ := NaturalsSupercontinuumPower.exists_isClosedEmbedding
  exact NaturalsContinuumPower.not_gdeltaPoints
    (gdeltaPoints_of_injective hf.continuous hf.injective h)

namespace EverywhereDoubledLine

/-- Restricting coordinate equality to pairs lying in a common chart gives the diagonal. -/
theorem gdeltaDiagonal : IsGδ (diagonal EverywhereDoubledLine) := by
  let V := ⋃ q, range (chart q) ×ˢ range (chart q)
  have ho : IsOpen V := isOpen_iUnion fun q ↦
    (isOpenEmbedding_chart q).isOpen_range.prod (isOpenEmbedding_chart q).isOpen_range
  have he : diagonal EverywhereDoubledLine = V ∩ Prod.map coord coord ⁻¹' diagonal ℝ := by
    ext ⟨x, y⟩
    change x = y ↔ (x, y) ∈ V ∧ coord x = coord y
    constructor
    · rintro rfl
      exact ⟨mem_iUnion.2 ⟨x, ⟨coord x, chart_coord x⟩, ⟨coord x, chart_coord x⟩⟩, rfl⟩
    · rintro ⟨hv, hc⟩
      obtain ⟨q, ⟨a, rfl⟩, ⟨b, rfl⟩⟩ := mem_iUnion.1 hv
      rw [coord_chart, coord_chart] at hc
      exact congrArg (chart q) hc
  rw [he]
  exact ho.isGδ.inter (isClosed_diagonal.isGδ.preimage
    (continuous_coord.prodMap continuous_coord))

end EverywhereDoubledLine

end TopologyByExample
