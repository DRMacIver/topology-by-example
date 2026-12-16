/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Order
import Mathlib.Topology.Order.LowerUpperTopology
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.RealAndMetric.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle04
public import TopologyByExample.Spaces.DomainTheory.Bundle01
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
public import TopologyByExample.Spaces.General.Bundle11
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.Connectedness.Bundle03
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.General.Bundle07
import all TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle03
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Vendor.TallIdealPart01

/-!
# `TopologyByExample.Theorems.General.Bundle08`

Consolidated from 20 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.HyperconnectedSobriety
section _Consolidated_001

/-!
# Sobriety of hyperconnected T₁ spaces

The whole space, when nonempty, must have a generic point. The T₁ axiom
forces the space to consist of this point alone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- A hyperconnected sober T₁ space has at most one point. -/
theorem subsingleton_of_hyperconnected_t1_sober {X : Type*} [TopologicalSpace X]
    [PreirreducibleSpace X] [T1Space X] [SoberSpace X] : Subsingleton X := by
  rcases subsingleton_or_nontrivial X with h | h
  · exact h
  · exact (OpenProblems.Solutions.Sweep29BSober.not_soberSpace_of_preirreducibleSpace
      (X := X) inferInstance).elim

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.IsolatedComposition
section _Consolidated_002

/-!
# Failure of compact-open composition with dense isolated points

At a point without a compact neighbourhood, a convergent sequence of isolated points
supplies a compact test set. A transposition close to the identity can send one of its
points outside all compact sets currently controlled. A second transposition fixes those
sets and sends the moved point outside the target open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [T2Space X]

private theorem move_isolated {a b : X} (ha : IsOpen ({a} : Set X))
    (hb : IsOpen ({b} : Set X)) :
    ∃ h : X ≃ₜ X, h a = b ∧ ∀ y, y ≠ a → y ≠ b → h y = y := by
  classical
  have hc : Continuous (Equiv.swap a b : X → X) := by
    rw [continuous_iff_continuousAt]
    intro y
    by_cases hy : y ∈ ({a, b} : Set X)
    · have ho : IsOpen ({y} : Set X) := by
        rcases hy with rfl | hy
        · exact ha
        · exact (show y = b from hy).symm ▸ hb
      rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp ho, tendsto_pure_left]
      exact fun _ h ↦ mem_of_mem_nhds h
    · apply continuousAt_id.congr
      filter_upwards [(isClosed_singleton.union isClosed_singleton).isOpen_compl.mem_nhds
        (show y ∈ ({a, b}ᶜ : Set X) from hy)] with z hz
      exact (Equiv.swap_apply_of_ne_of_ne (fun h ↦ hz (Or.inl h)) (fun h ↦ hz (Or.inr h))).symm
  exact ⟨⟨Equiv.swap a b, hc, by simpa [Equiv.symm_swap] using hc⟩,
    Equiv.swap_apply_left a b, fun _ h₁ h₂ ↦ Equiv.swap_apply_of_ne_of_ne h₁ h₂⟩

omit [T2Space X] in
private theorem noncompact_exterior [RegularSpace X] (x : X)
    (hx : ¬∃ K, IsCompact K ∧ K ∈ 𝓝 x) :
    ∃ C ∈ 𝓝 x, IsClosed C ∧ ∀ K : Set X, IsCompact K → ¬Cᶜ ⊆ K := by
  by_contra! h
  apply hx
  refine ⟨univ, isCompact_iff_ultrafilter_le_nhds'.mpr ?_, univ_mem⟩
  intro f _
  by_cases hf : (f : Filter X) ≤ 𝓝 x
  · exact ⟨x, trivial, hf⟩
  rw [Filter.le_def] at hf
  push Not at hf
  obtain ⟨S, hS, hn⟩ := hf
  obtain ⟨C, hC, hc, hsub⟩ := exists_mem_nhds_isClosed_subset hS
  obtain ⟨K, hK, hCK⟩ := h C hC hc
  have hm : K ∈ f := Filter.mem_of_superset
    (Ultrafilter.compl_mem_iff_notMem.mpr hn) ((compl_subset_compl.mpr hsub).trans hCK)
  obtain ⟨y, _, hy⟩ := hK.ultrafilter_le_nhds' f hm
  exact ⟨y, trivial, hy⟩

/-- A point without a compact neighbourhood that is approached by a sequence of isolated
points obstructs continuity of composition when isolated points are dense. -/
theorem not_compactOpenHomeoGroup_of_isolated_limit [RegularSpace X]
    (hd : Dense {x : X | IsOpen ({x} : Set X)}) (x : X)
    (hx : ¬∃ K, IsCompact K ∧ K ∈ 𝓝 x)
    (hseq : ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ u : ℕ → X, (∀ n, u n ∈ U ∩ {y : X | IsOpen ({y} : Set X)}) ∧
        Tendsto u atTop (𝓝 x)) : ¬CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  obtain ⟨C, hC, hc, hCK⟩ := noncompact_exterior x hx
  have hxi := mem_interior_iff_mem_nhds.mpr hC
  obtain ⟨u, hu, ht⟩ := hseq _ isOpen_interior hxi
  let L := insert x (range u)
  have hL : IsCompact L := ht.isCompact_insert_range
  have hsub : L ⊆ interior C := insert_subset hxi (range_subset_iff.mpr fun n ↦ (hu n).1)
  let B := Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f L (interior C)}
  have ho : IsOpen B :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hL isOpen_interior).preimage continuous_induced_dom
  have hcomp := ho.preimage h.continuous_comp
  rw [isOpen_prod_iff] at hcomp
  obtain ⟨A, D, hA, hD, ha, hd', sub⟩ :=
    hcomp (Homeomorph.refl X) (Homeomorph.refl X) (show MapsTo id L (interior C) from hsub)
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp (hA.inter hD)
  have hi : Homeomorph.refl X ∈ A ∩ D := ⟨ha, hd'⟩
  rw [← he] at hi
  obtain ⟨K, V, hK, hV, hxV, test⟩ := compactOpenControl x hs hi
  obtain ⟨n, hnV⟩ := (ht.eventually (hV.eventually_mem hxV)).exists
  have hb : (V \ K).Nonempty := Set.not_subset.mp fun hVK ↦
    hx ⟨K, hK, mem_of_superset (hV.mem_nhds hxV) hVK⟩
  obtain ⟨b, ⟨hbV, hbK⟩, hbo⟩ := hd.inter_open_nonempty _ (hV.sdiff hK.isClosed) hb
  obtain ⟨c, ⟨hcC, hcK⟩, hco⟩ := hd.inter_open_nonempty _
    (hc.isOpen_compl.sdiff hK.isClosed) (Set.not_subset.mp (hCK K hK))
  obtain ⟨f, hf, hfix⟩ := move_isolated (hu n).2 hbo
  obtain ⟨g, hg, gfix⟩ := move_isolated hbo hco
  have hfA : f ∈ A ∩ D := by
    rw [← he]
    apply test
    intro y hy
    by_cases heq : y = u n
    · exact .inr ⟨heq.symm ▸ hnV, by rwa [heq, hf]⟩
    · exact .inl (hfix y heq (fun h ↦ hbK (h ▸ hy)))
  have hgD : g ∈ A ∩ D := by
    rw [← he]
    exact test g fun y hy ↦ .inl (gfix y (fun h ↦ hbK (h ▸ hy)) (fun h ↦ hcK (h ▸ hy)))
  have hm : MapsTo (g ∘ f) L (interior C) := sub (show (f, g) ∈ A ×ˢ D from ⟨hfA.1, hgD.2⟩)
  have hmem : g (f (u n)) ∈ C := interior_subset (hm (mem_insert_of_mem _ (mem_range_self n)))
  rw [hf, hg] at hmem
  exact hcC hmem

/-- In a regular Hausdorff Fréchet–Urysohn space with dense isolated points, continuity of
the compact-open group operations forces every point to have a compact neighbourhood. -/
theorem not_compactOpenHomeoGroup_of_dense_isolated [RegularSpace X] [FrechetUrysohnSpace X]
    (hd : Dense {x : X | IsOpen ({x} : Set X)}) (hn : ¬WeaklyLocallyCompactSpace X) :
    ¬CompactOpenHomeoGroup X := by
  intro h
  have hn' : ¬∀ x : X, ∃ K, IsCompact K ∧ K ∈ 𝓝 x := fun he ↦ hn ⟨he⟩
  obtain ⟨x, hx⟩ := not_forall.mp hn'
  apply not_compactOpenHomeoGroup_of_isolated_limit hd x hx _ h
  exact fun _ hU hu ↦ mem_closure_iff_seq_limit.mp (hd.open_subset_closure_inter hU hu)

omit [T2Space X] in
/-- In a regular scattered Fréchet–Urysohn space the compact-open group property
implies weak local compactness. -/
theorem weaklyLocallyCompactSpace_of_scattered_compactOpenHomeoGroup [ScatteredSpace X]
    [RegularSpace X] [FrechetUrysohnSpace X] [CompactOpenHomeoGroup X] :
    WeaklyLocallyCompactSpace X := by
  by_contra hn
  refine not_compactOpenHomeoGroup_of_dense_isolated ?_ hn inferInstance
  rw [dense_iff_inter_open]
  intro U hU ne
  obtain ⟨x, hx, W, hw, hs⟩ := ScatteredSpace.exists_isolated ne
  refine ⟨x, hx, isOpen_iff_mem_nhds.mpr ?_⟩
  rintro y (rfl : y = x)
  exact mem_of_superset (inter_mem hw (hU.mem_nhds hx)) hs

/-- Composition is discontinuous on the Michael line's compact-open homeomorphism group. -/
theorem michaelLine_not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup MichaelLine :=
  not_compactOpenHomeoGroup_of_dense_isolated
    (MichaelLine.dense_irrationals.mono fun _ hx ↦ MichaelLine.isOpen_singleton hx)
    MichaelLine.not_weaklyLocallyCompactSpace

/-- Composition is discontinuous for the discrete rational extension of the real line. -/
theorem discreteRationalExtension_not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup DiscreteRationalExtension := by
  refine not_compactOpenHomeoGroup_of_dense_isolated ?_ (fun _ ↦
    DiscreteRationalExtension.not_sigmaCompactSpace inferInstance)
  rw [dense_iff_inter_open]
  intro U hU hne
  obtain ⟨x, hx⟩ := hne
  by_cases hq : DiscreteExtension.toReal x ∈ range ((↑) : ℚ → ℝ)
  · exact ⟨x, hx, DiscreteExtension.isOpen_singleton hq⟩
  have hn := hU.mem_nhds hx
  rw [DiscreteExtension.nhds_of_notMem hq, mem_comap] at hn
  obtain ⟨V, hv, hvu⟩ := hn
  obtain ⟨r, hr, hrV⟩ := Rat.denseRange_cast.inter_nhds_nonempty hv
  refine ⟨DiscreteExtension.toReal.symm r, hvu ?_, DiscreteExtension.isOpen_singleton ?_⟩
  · simpa using hrV
  · simpa using hr

end TopologyByExample.HomeoGroups

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.Katetov
section _Consolidated_003

/-!
# Katětov's theorem on completely normal products

If `X × Y` is completely normal and `Y` is a T₁ space with a convergent sequence of points
`y n → y₀`, none equal to its limit, then every closed set of `X` is a $G_\delta$ set, so `X` is
perfectly normal. This is one half of a theorem of Katětov. It shows, for instance, that the
product of a normal space that is not perfectly normal with the unit interval is not completely
normal.

The proof: let `F` be closed in `X`. The sets `A = Fᶜ × {y₀}` and `B = F × {y n | n}` are
separated (each is disjoint from the closure of the other), so they have disjoint open
neighbourhoods `U` and `V`. Let `G m` be the set of `x` with `(x, y n) ∈ V` for some `n ≥ m`;
it is open and contains `F`. A point `x ∉ F` has `(x, y₀) ∈ U`, so `(x, y n) ∈ U` for all large
`n`, and then `x ∉ G m` for large `m`. Hence `F` is the intersection of the `G m`.

## Main statements

* `TopologyByExample.isGδ_of_completelyNormalSpace_prod`: closed sets of `X` are $G_\delta$.
* `TopologyByExample.perfectlyNormalSpace_of_completelyNormalSpace_prod`: `X` is perfectly
  normal.
* `TopologyByExample.not_completelyNormalSpace_prod`: if `X` is not perfectly normal, then
  `X × Y` is not completely normal.

## References

M. Katětov, *Complete normality of Cartesian products*, Fund. Math. 35 (1948), 271–274.

## Tags

completely normal, perfectly normal, product, Katětov

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- **Katětov's theorem** (one half). If `X × Y` is completely normal and the T₁ space `Y` has a
sequence `y n → y₀` with no term equal to `y₀`, then every closed set of `X` is a $G_\delta$
set. -/
theorem isGδ_of_completelyNormalSpace_prod [CompletelyNormalSpace (X × Y)] [T1Space Y]
    {y : ℕ → Y} {y₀ : Y} (hy : Tendsto y atTop (𝓝 y₀)) (hne : ∀ n, y n ≠ y₀) {F : Set X}
    (hF : IsClosed F) : IsGδ F := by
  have h₁ : Disjoint (closure (Fᶜ ×ˢ {y₀})) (F ×ˢ range y) := by
    rw [closure_prod_eq, closure_singleton]
    exact disjoint_left.2 fun p hpA hpB ↦ by
      obtain ⟨n, hn⟩ := hpB.2
      exact hne n (hn.trans hpA.2)
  have h₂ : Disjoint (Fᶜ ×ˢ {y₀}) (closure (F ×ˢ range y)) := by
    rw [closure_prod_eq, hF.closure_eq]
    exact disjoint_left.2 fun p hpA hpB ↦ hpA.1 hpB.1
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (completely_normal h₁ h₂)
  have hG (m : ℕ) : IsOpen (⋃ n ≥ m, {x : X | (x, y n) ∈ V}) :=
    isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦
      hV.preimage (continuous_id.prodMk (continuous_const (y := y n)))
  have hF' : F = ⋂ m : ℕ, ⋃ n ≥ m, {x : X | (x, y n) ∈ V} := by
    ext x
    simp only [mem_iInter, mem_iUnion, mem_ofPred_eq, exists_prop]
    refine ⟨fun hx m ↦ ⟨m, le_rfl, hBV ⟨hx, mem_range_self m⟩⟩, fun h ↦ by_contra fun hx ↦ ?_⟩
    have hxU : U ∈ 𝓝 (x, y₀) := hU.mem_nhds (hAU ⟨hx, rfl⟩)
    obtain ⟨m, hm⟩ := mem_atTop_sets.1
      ((((continuous_const (y := x)).prodMk continuous_id).tendsto y₀).comp hy hxU)
    obtain ⟨n, hn, hnV⟩ := h m
    exact hUV.ne_of_mem (hm n hn) hnV rfl
  rw [hF']
  exact .iInter_of_isOpen hG

/-- If `X × Y` is completely normal and the T₁ space `Y` has a sequence `y n → y₀` with no term
equal to `y₀`, then `X` is perfectly normal. -/
theorem perfectlyNormalSpace_of_completelyNormalSpace_prod [CompletelyNormalSpace (X × Y)]
    [T1Space Y] {y : ℕ → Y} {y₀ : Y} (hy : Tendsto y atTop (𝓝 y₀)) (hne : ∀ n, y n ≠ y₀) :
    PerfectlyNormalSpace X :=
  have : Nonempty Y := ⟨y₀⟩
  have := completelyNormalSpace_of_completelyNormalSpace_prod_left (X := X) (Y := Y)
  { closed_gdelta := fun _ hF ↦ isGδ_of_completelyNormalSpace_prod hy hne hF }

/-- If `X` is not perfectly normal and the T₁ space `Y` has a sequence `y n → y₀` with no term
equal to `y₀`, then `X × Y` is not completely normal. -/
theorem not_completelyNormalSpace_prod [T1Space Y] (hX : ¬PerfectlyNormalSpace X) {y : ℕ → Y}
    {y₀ : Y} (hy : Tendsto y atTop (𝓝 y₀)) (hne : ∀ n, y n ≠ y₀) :
    ¬CompletelyNormalSpace (X × Y) :=
  fun _ ↦ hX (perfectlyNormalSpace_of_completelyNormalSpace_prod hy hne)

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.KatetovSequence
section _Consolidated_004

/-!
# Katětov's obstruction with a nondiscrete Fréchet–Urysohn factor

A nondiscrete Fréchet–Urysohn space has a sequence converging to a point that is
different from every term. Katětov's product theorem therefore applies whenever
one factor is not perfectly normal and the other is nondiscrete, Fréchet–Urysohn
and T₁. First countability gives an immediate specialization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- A nondiscrete Fréchet–Urysohn space has a convergent sequence none of whose terms
equals its limit. -/
theorem exists_tendsto_ne_of_not_discreteTopology [FrechetUrysohnSpace Y]
    (hY : ¬DiscreteTopology Y) :
    ∃ (y : ℕ → Y) (y₀ : Y), Tendsto y atTop (𝓝 y₀) ∧ ∀ n, y n ≠ y₀ := by
  obtain ⟨y₀, hy₀⟩ : ∃ y₀ : Y, ¬IsOpen ({y₀} : Set Y) := by
    simpa only [discreteTopology_iff_isOpen_singleton, not_forall] using hY
  have hclosure : y₀ ∈ closure ({y₀}ᶜ : Set Y) := by
    rw [mem_closure_iff_nhdsWithin_neBot, neBot_iff]
    exact mt (isOpen_singleton_iff_punctured_nhds y₀).mpr hy₀
  obtain ⟨y, hy, hlim⟩ := mem_closure_iff_seq_limit.mp hclosure
  exact ⟨y, y₀, hlim, fun n ↦ hy n⟩

/-- A product is not completely normal if its first factor is not perfectly normal
and its second factor is a nondiscrete Fréchet–Urysohn T₁ space. -/
theorem not_completelyNormalSpace_prod_of_frechetUrysohn [T1Space Y]
    [FrechetUrysohnSpace Y] (hX : ¬PerfectlyNormalSpace X) (hY : ¬DiscreteTopology Y) :
    ¬CompletelyNormalSpace (X × Y) := by
  obtain ⟨y, y₀, hlim, hne⟩ := exists_tendsto_ne_of_not_discreteTopology hY
  exact not_completelyNormalSpace_prod hX hlim hne

/-- A product is not completely normal if its second factor is not perfectly normal
and its first factor is a nondiscrete Fréchet–Urysohn T₁ space. -/
theorem not_completelyNormalSpace_prod_of_frechetUrysohn_left [T1Space X]
    [FrechetUrysohnSpace X] (hY : ¬PerfectlyNormalSpace Y) (hX : ¬DiscreteTopology X) :
    ¬CompletelyNormalSpace (X × Y) := by
  intro h
  have : CompletelyNormalSpace (Y × X) :=
    (Homeomorph.prodComm Y X).isInducing.completelyNormalSpace
  exact not_completelyNormalSpace_prod_of_frechetUrysohn hY hX inferInstance

/-- A product is not completely normal if its first factor is not perfectly normal
and its second factor is a nondiscrete first-countable T₁ space. -/
theorem not_completelyNormalSpace_prod_of_firstCountable [T1Space Y]
    [FirstCountableTopology Y] (hX : ¬PerfectlyNormalSpace X) (hY : ¬DiscreteTopology Y) :
    ¬CompletelyNormalSpace (X × Y) :=
  not_completelyNormalSpace_prod_of_frechetUrysohn hX hY

/-- A product is not completely normal if its second factor is not perfectly normal
and its first factor is a nondiscrete first-countable T₁ space. -/
theorem not_completelyNormalSpace_prod_of_firstCountable_left [T1Space X]
    [FirstCountableTopology X] (hY : ¬PerfectlyNormalSpace Y) (hX : ¬DiscreteTopology X) :
    ¬CompletelyNormalSpace (X × Y) :=
  not_completelyNormalSpace_prod_of_frechetUrysohn_left hY hX

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.NagataSmirnov
section _Consolidated_005

/-!
# Nagata–Smirnov metrization: sufficiency

A regular space with a sigma-locally finite basis maps into a countable product
of uniform function spaces. For each pair of basis layers, Urysohn functions
separate the closed inner cores from the complements of outer basis members.
Local finiteness makes each uniform-function coordinate continuous, and the
closed cores recover every neighbourhood. The resulting inducing map yields a
compatible pseudometric; the T0 hypothesis makes the space metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric
open scoped BoundedContinuousFunction

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [RegularSpace X] [SigmaLocallyFiniteBase X]

/-- A regular space with a sigma-locally finite basis is pseudometrizable. -/
theorem pseudoMetrizableSpace_of_sigmaLocallyFiniteBase : PseudoMetrizableSpace X := by
  classical
  let := normalSpace_of_sigmaLocallyFiniteBase (X := X)
  obtain ⟨B, hB, hBf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  let Core (m : ℕ) (U : Set X) := closure (SigmaLocallyFiniteBase.innerUnion B m U)
  have hCore m U : Core m U ⊆ U :=
    SigmaLocallyFiniteBase.closure_innerUnion_subset B hBf m U
  have hex (k : ℕ × ℕ) (U : B k.1) : ∃ f : C(X, ℝ),
      (∀ x, x ∉ U.val → f x = 0) ∧
      (∀ x, x ∈ Core k.2 U.val → f x = 1) ∧ ∀ x, f x ∈ Icc (0 : ℝ) 1 := by
    obtain ⟨f, hzero, hone, hbound⟩ := exists_continuous_zero_one_of_isClosed
      (hB.isOpen (mem_iUnion.2 ⟨k.1, U.property⟩)).isClosed_compl
      (isClosed_closure (s := SigmaLocallyFiniteBase.innerUnion B k.2 U.val))
      (disjoint_left.2 fun _ hx hc ↦ hx (hCore k.2 U.val hc))
    exact ⟨f, hzero, hone, hbound⟩
  choose f hfzero hfone hfbound using hex
  let (n : ℕ) : TopologicalSpace (B n) := ⊥
  let (n : ℕ) : DiscreteTopology (B n) := ⟨rfl⟩
  let Y := ∀ k : ℕ × ℕ, B k.1 →ᵇ ℝ
  let F : X → Y := fun x k ↦ boundedFamilyMap (f k) (hfbound k) x
  have hF : Continuous F := continuous_pi fun k ↦
    continuous_boundedFamilyMap (f k) (hfbound k) Subtype.val (hBf k.1) (hfzero k)
  have hFind : IsInducing F := by
    apply isInducing_iff_nhds.2
    intro x
    apply le_antisymm (hF.continuousAt.le_comap)
    apply hB.nhds_hasBasis.ge_iff.2
    rintro U ⟨hU, hxU⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 hU
    obtain ⟨V, hV, hxV, hVU⟩ := hB.exists_closure_subset (hB.mem_nhds hU hxU)
    obtain ⟨m, hm⟩ := mem_iUnion.1 hV
    let u : B n := ⟨U, hn⟩
    have hxCore : x ∈ Core m U := subset_closure
      (mem_iUnion.2 ⟨⟨⟨V, hm⟩, hVU⟩, hxV⟩)
    have hxOne : F x (n, m) u = 1 := hfone (n, m) u x hxCore
    have hev : Continuous (fun y : Y ↦ y (n, m) u) :=
      (BoundedContinuousFunction.lipschitz_eval_const u).continuous.comp
        (continuous_apply (n, m))
    have hnh : {y : Y | 0 < y (n, m) u} ∈ 𝓝 (F x) :=
      (isOpen_lt continuous_const hev).mem_nhds (by
        change 0 < F x (n, m) u
        rw [hxOne]
        exact zero_lt_one)
    apply Filter.mem_of_superset (Filter.preimage_mem_comap hnh)
    intro y hy
    change 0 < f (n, m) u y at hy
    by_contra hyU
    rw [hfzero (n, m) u y hyU] at hy
    exact lt_irrefl _ hy
  exact hFind.pseudoMetrizableSpace

/-- Nagata–Smirnov sufficiency: a regular T0 space with a sigma-locally finite
basis is metrizable. -/
theorem metrizableSpace_of_sigmaLocallyFiniteBase [T0Space X] : MetrizableSpace X := by
  let := pseudoMetrizableSpace_of_sigmaLocallyFiniteBase (X := X)
  infer_instance

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.NestedSubcontinua
section _Consolidated_006

/-!
# Consequences of hereditary indecomposability

A compact locally connected continuum with nested intersecting subcontinua has
at most one point. Applying this to continuous images of the unit interval
rules out nonconstant paths in a hereditarily indecomposable continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- Any intersecting compact preconnected subsets are nested. -/
def HasNestedSubcontinua (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A B : Set X, IsCompact A → IsPreconnected A → IsCompact B → IsPreconnected B →
    (A ∩ B).Nonempty → A ⊆ B ∨ B ⊆ A

/-- Continuous injections inherit the nesting property for subcontinua. -/
theorem HasNestedSubcontinua.of_injective {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (h : HasNestedSubcontinua X) {f : Y → X} (hf : Continuous f) (hi : Function.Injective f) :
    HasNestedSubcontinua Y := by
  intro A B hAc hA hBc hB hAB
  obtain ⟨x, hxA, hxB⟩ := hAB
  have himages := h (f '' A) (f '' B) (hAc.image hf) (hA.image f hf.continuousOn)
    (hBc.image hf) (hB.image f hf.continuousOn)
    ⟨f x, mem_image_of_mem f hxA, mem_image_of_mem f hxB⟩
  exact himages.imp ((Set.image_subset_image_iff hi).mp) ((Set.image_subset_image_iff hi).mp)

/-- A locally connected compact Hausdorff space with nested subcontinua is degenerate. -/
theorem HasNestedSubcontinua.subsingleton_of_locallyConnected {X : Type*}
    [TopologicalSpace X] [T2Space X] [CompactSpace X] [PreconnectedSpace X]
    [LocallyConnectedSpace X] (h : HasNestedSubcontinua X) : Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨U, hUx, hUc, hUy⟩ := exists_mem_nhds_isClosed_subset
    (isClosed_singleton.isOpen_compl.mem_nhds (show x ∈ ({y} : Set X)ᶜ from hxy))
  obtain ⟨V, hVU, hVo, hxV, hVc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹LocallyConnectedSpace X› x U hUx
  let C := closure V
  have hCcompact : IsCompact C := isClosed_closure.isCompact
  have hCconn : IsPreconnected C := hVc.isPreconnected.closure
  have hxC : x ∈ C := subset_closure hxV
  have hyC : y ∉ C := fun hy ↦ (hUy (closure_minimal hVU hUc hy)) rfl
  have hCproper : C ≠ univ := fun he ↦ hyC (he ▸ mem_univ y)
  obtain ⟨z, hz⟩ := nonempty_frontier_iff.mpr ⟨⟨x, hxC⟩, hCproper⟩
  have hzC : z ∈ C := by simpa [C] using hz.1
  have hzint : z ∉ interior C := hz.2
  have hzx : z ≠ x := by
    intro he
    exact hzint (he ▸ hVo.subset_interior_closure hxV)
  obtain ⟨U', hU'z, hU'c, hU'x⟩ := exists_mem_nhds_isClosed_subset
    (isClosed_singleton.isOpen_compl.mem_nhds (show z ∈ ({x} : Set X)ᶜ from hzx))
  obtain ⟨W, hWU, hWo, hzW, hWc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹LocallyConnectedSpace X› z U' hU'z
  have hxW : x ∉ closure W := fun hx ↦ hU'x (closure_minimal hWU hU'c hx) rfl
  rcases h C (closure W) hCcompact hCconn isClosed_closure.isCompact
      hWc.isPreconnected.closure ⟨z, hzC, subset_closure hzW⟩ with hCW | hWC
  · exact hxW (hCW hxC)
  · exact hzint ((hWo.subset_interior_iff.mpr (subset_closure.trans hWC)) hzW)

/-- A continuous map from a compact locally connected connected space has constant image. -/
theorem HasNestedSubcontinua.eq_of_continuous {X D : Type*}
    [TopologicalSpace X] [T2Space X] [TopologicalSpace D] [CompactSpace D]
    [ConnectedSpace D] [LocallyConnectedSpace D] (h : HasNestedSubcontinua X)
    {f : D → X} (hf : Continuous f) (x y : D) : f x = f y := by
  let R := Set.range f
  have hRc : IsCompact R := isCompact_range hf
  have hRconn : IsConnected R := isConnected_range hf
  let : CompactSpace R := isCompact_iff_compactSpace.mp hRc
  let : ConnectedSpace R := isConnected_iff_connectedSpace.mp hRconn
  let g : D → R := fun t ↦ ⟨f t, mem_range_self t⟩
  have hg : Continuous g := hf.subtype_mk _
  have hgs : Function.Surjective g := by rintro ⟨_, t, rfl⟩; exact ⟨t, rfl⟩
  let : LocallyConnectedSpace R :=
    (Topology.IsQuotientMap.of_surjective_continuous hgs hg).isCoinducing.locallyConnectedSpace
  have hR : HasNestedSubcontinua R := h.of_injective continuous_subtypeVal Subtype.val_injective
  have hs := hR.subsingleton_of_locallyConnected
  exact congrArg Subtype.val (hs.elim (g x) (g y))

/-- A Hausdorff space with nested subcontinua has no nonconstant paths. -/
theorem HasNestedSubcontinua.totallyPathDisconnectedSpace {X : Type*}
    [TopologicalSpace X] [T2Space X] (h : HasNestedSubcontinua X) :
    TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  simpa using h.eq_of_continuous p.continuous 0 1

/-- Boundary bumping gives a nondegenerate connected subset in a small closed ball. -/
theorem exists_nontrivial_preconnected_closedBall {X : Type*} [MetricSpace X]
    [CompactSpace X] [ConnectedSpace X] (x y : X) {r : ℝ} (hr : 0 < r)
    (hxy : r < dist x y) :
    ∃ C ⊆ Metric.closedBall x r, IsPreconnected C ∧ ¬C.Subsingleton := by
  let U := (Metric.closedBall x r)ᶜ
  have hU : IsOpen U := Metric.isClosed_closedBall.isOpen_compl
  have hyU : y ∈ U := by simpa [U, Metric.mem_closedBall, dist_comm] using hxy
  have hx : x ∈ (univ : Set X) \ U := by simp [U, hr.le]
  obtain ⟨z, hzC, hzU⟩ := connectedComponentIn_diff_inter_closure_nonempty
    isPreconnected_univ isCompact_univ hU ⟨y, trivial, hyU⟩ hx
  let C := connectedComponentIn ((univ : Set X) \ U) x
  have hC : C ⊆ Metric.closedBall x r := by
    have h := connectedComponentIn_subset ((univ : Set X) \ U) x
    simpa [C, U] using h
  have hznot : z ∉ Metric.ball x r := by
    apply closure_minimal (s := U) (t := (Metric.ball x r)ᶜ) _ Metric.isOpen_ball.isClosed_compl hzU
    exact compl_subset_compl.mpr Metric.ball_subset_closedBall
  refine ⟨C, hC, isPreconnected_connectedComponentIn, ?_⟩
  intro hs
  have he : z = x := hs hzC (mem_connectedComponentIn hx)
  exact hznot (he ▸ Metric.mem_ball_self hr)

/-- A nondegenerate compact metric continuum is not biconnected. -/
theorem not_biconnected_of_compact_metric {X : Type*} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [Nontrivial X] : ¬BiconnectedSpace X := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  let r := dist x y / 4
  have hd : 0 < dist x y := dist_pos.mpr hxy
  have hr : 0 < r := by dsimp [r]; positivity
  obtain ⟨A, hA, hAc, hAn⟩ := exists_nontrivial_preconnected_closedBall x y hr
    (by dsimp [r]; linarith)
  obtain ⟨B, hB, hBc, hBn⟩ := exists_nontrivial_preconnected_closedBall y x hr
    (by rw [dist_comm y x]; dsimp [r]; linarith)
  have hdis : Disjoint A B := by
    apply disjoint_left.mpr
    intro z hzA hzB
    have hz₁ := hA hzA
    have hz₂ := hB hzB
    simp only [Metric.mem_closedBall] at hz₁ hz₂
    have htri := dist_triangle x z y
    rw [dist_comm x z] at htri
    dsimp [r] at hz₁ hz₂
    linarith
  exact (BiconnectedSpace.subsingleton_or_subsingleton hAc hBc hdis).elim hAn hBn

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.Networks
section _Consolidated_007

/-!
# Networks and k-networks

Both notions are hereditary, with no separation assumptions. Countability and
σ-local finiteness give two hierarchies which coincide on Lindelöf spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open Cardinals

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every compact subset of an open set is covered inside it by finitely many members. -/
def IsKNetwork (N : Set (Set X)) : Prop :=
  ∀ K : Set X, IsCompact K → ∀ U : Set X, IsOpen U → K ⊆ U →
    ∃ F ⊆ N, F.Finite ∧ K ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U

/-- A space admitting a countable network. -/
class CountableNetwork (X : Type*) [TopologicalSpace X] : Prop where
  /-- A countable family refining the open neighbourhoods of every point. -/
  out : ∃ N : Set (Set X), N.Countable ∧ IsNetwork N

/-- A space admitting a countable k-network. -/
class CountableKNetwork (X : Type*) [TopologicalSpace X] : Prop where
  /-- A countable family giving finite covers inside open sets. -/
  out : ∃ N : Set (Set X), N.Countable ∧ IsKNetwork N

/-- A network formed from countably many locally finite families. -/
class SigmaLocallyFiniteNetwork (X : Type*) [TopologicalSpace X] : Prop where
  /-- The layers, locally finite in the ambient topology. -/
  out : ∃ B : ℕ → Set (Set X), IsNetwork (⋃ n, B n) ∧
    ∀ n, LocallyFinite (fun b : B n ↦ (b : Set X))

/-- A k-network formed from countably many locally finite families. -/
class SigmaLocallyFiniteKNetwork (X : Type*) [TopologicalSpace X] : Prop where
  /-- The layers, locally finite in the ambient topology. -/
  out : ∃ B : ℕ → Set (Set X), IsKNetwork (⋃ n, B n) ∧
    ∀ n, LocallyFinite (fun b : B n ↦ (b : Set X))

variable {N : Set (Set X)}

/-- Apply the k-network property to a singleton. -/
theorem IsKNetwork.network (h : IsKNetwork N) : IsNetwork N := by
  intro x U ho hx
  obtain ⟨F, hf, _, hc, hu⟩ := h _ isCompact_singleton U ho (singleton_subset_iff.2 hx)
  obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp (hc (mem_singleton x))
  exact ⟨s, hf hs, hxs, (subset_sUnion_of_mem hs).trans hu⟩

/-- A basis supplies the finite covers required of a k-network. -/
theorem IsKNetwork.of_basis (h : IsTopologicalBasis N) : IsKNetwork N := by
  intro K hK U ho hKU
  let I := {s ∈ N | s ⊆ U}
  have hc : K ⊆ ⋃ s : I, s.val := by
    intro x hx
    obtain ⟨s, hs, hxs, hsu⟩ := h.exists_subset_of_mem_open (hKU hx) ho
    exact mem_iUnion.mpr ⟨⟨s, hs, hsu⟩, hxs⟩
  obtain ⟨F, hf⟩ := hK.elim_finite_subcover _ (fun s ↦ h.isOpen s.property.1) hc
  refine ⟨Subtype.val '' (F : Set I), image_subset_iff.mpr fun s _ ↦ s.property.1,
    F.finite_toSet.image _, ?_, sUnion_subset fun _ hs ↦ ?_⟩
  · simpa only [sUnion_image, Finset.mem_coe] using hf
  · obtain ⟨s, _, rfl⟩ := hs
    exact s.property.2

/-- With only finite compact sets, networks already suffice. -/
theorem IsKNetwork.of_anticompact [AnticompactSpace X] (h : IsNetwork N) : IsKNetwork N := by
  intro K hK U ho hKU
  choose s hs hx hu using fun x : K ↦ h x.val U ho (hKU x.property)
  have : Finite K := (AnticompactSpace.finite_of_isCompact K hK).to_subtype
  refine ⟨range s, range_subset_iff.mpr hs, finite_range _, fun x hKx ↦ ?_,
    sUnion_subset (forall_mem_range.mpr hu)⟩
  exact mem_sUnion.mpr ⟨_, mem_range_self _, hx ⟨x, hKx⟩⟩

/-- Pull a network back along an inducing map. -/
theorem network_preimage {f : Y → X} (hf : IsInducing f) (h : IsNetwork N) :
    IsNetwork (Set.preimage f '' N) := by
  intro y U ho hy
  obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp ho
  obtain ⟨s, hs, hys, hsv⟩ := h (f y) V hv hy
  exact ⟨_, mem_image_of_mem _ hs, hys, preimage_mono hsv⟩

/-- Pull a k-network back along an inducing map. -/
theorem IsKNetwork.preimage {f : Y → X} (hf : IsInducing f) (h : IsKNetwork N) :
    IsKNetwork (Set.preimage f '' N) := by
  intro K hK U ho hKU
  obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp ho
  obtain ⟨F, hfN, hfin, hc, hu⟩ :=
    h _ (hK.image hf.continuous) V hv (image_subset_iff.mpr hKU)
  refine ⟨_, image_mono hfN, hfin.image (Set.preimage f), ?_⟩
  rw [sUnion_image, ← preimage_sUnion]
  exact ⟨image_subset_iff.mp hc, preimage_mono hu⟩

/-- Inducing maps preserve local finiteness of the pulled back layers. -/
theorem locallyFinite_preimage_layer {f : Y → X} (hf : Continuous f)
    (h : LocallyFinite (fun a : N ↦ (a : Set X))) :
    LocallyFinite (fun a : Set.preimage f '' N ↦ (a : Set Y)) := by
  have he : Set.preimage f '' N = range (fun b : N ↦ f ⁻¹' (b : Set X)) := by
    ext s
    simp
  rw [he]
  exact (h.preimage_continuous hf).on_range

/-- A locally finite family of subsets of a Lindelöf space is countable. -/
theorem countable_layer [LindelofSpace X] (h : LocallyFinite (fun a : N ↦ (a : Set X))) :
    N.Countable := by
  choose U hu hf using h
  obtain ⟨D, hd, hc⟩ := countable_cover_nhds hu
  have hcount := hd.biUnion (fun x _ ↦ (hf x).countable)
  refine ((hcount.image Subtype.val).insert ∅).mono fun s hs ↦ ?_
  rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact mem_insert _ _
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ y ∈ D, U y)
  exact mem_insert_of_mem _ ⟨⟨s, hs⟩, mem_iUnion₂.mpr ⟨y, hy, ⟨x, hx, hxy⟩⟩, rfl⟩

omit [TopologicalSpace X] in
/-- Split a countable family into finite layers. -/
theorem finite_layers (hc : N.Countable) :
    ∃ B : ℕ → Set (Set X), (⋃ n, B n) = N ∧ ∀ n, (B n).Finite := by
  let _ := hc.to_subtype
  obtain ⟨i, hi⟩ := Countable.exists_injective_nat N
  let B := fun n ↦ Subtype.val '' {s : N | i s = n}
  refine ⟨B, Subset.antisymm (iUnion_subset fun n ↦ image_subset_iff.mpr fun s _ ↦ s.property)
    (fun s hs ↦ mem_iUnion.mpr ⟨i ⟨s, hs⟩, ⟨s, hs⟩, rfl, rfl⟩), fun n ↦ ?_⟩
  exact (Set.Subsingleton.finite (s := {s : N | i s = n})
    fun _ ha _ hb ↦ hi (Eq.trans ha (Eq.symm hb))).image _

namespace CountableNetwork

/-- An inducing map pulls back a countable network. -/
theorem of_isInducing {f : Y → X} (hf : IsInducing f) [CountableNetwork X] :
    CountableNetwork Y := by
  obtain ⟨N, hc, hn⟩ := out (X := X)
  exact ⟨⟨_, hc.image _, network_preimage hf hn⟩⟩

/-- Invariance of the existence of a countable network. -/
theorem invariant (e : X ≃ₜ Y) : CountableNetwork X ↔ CountableNetwork Y :=
  ⟨fun _ ↦ of_isInducing e.symm.isInducing, fun _ ↦ of_isInducing e.isInducing⟩

end CountableNetwork

namespace Networks.Cosmic

/-- Invariance of the regular Hausdorff version. -/
theorem invariant (e : X ≃ₜ Y) :
    ((RegularSpace X ∧ T2Space X) ∧ CountableNetwork X) ↔
      (RegularSpace Y ∧ T2Space Y) ∧ CountableNetwork Y :=
  and_congr (PropertyCombinations.RegularHausdorff.invariant e) (CountableNetwork.invariant e)

/-- Combine the separation and network conditions. -/
theorem intro [CountableNetwork X] (h : RegularSpace X ∧ T2Space X) :
    (RegularSpace X ∧ T2Space X) ∧ CountableNetwork X :=
  ⟨h, inferInstance⟩

/-- Extract the separation condition. -/
theorem regularHausdorff (h : (RegularSpace X ∧ T2Space X) ∧ CountableNetwork X) :
    RegularSpace X ∧ T2Space X := h.1

/-- Extract the network condition. -/
theorem network (h : (RegularSpace X ∧ T2Space X) ∧ CountableNetwork X) :
    CountableNetwork X := h.2

end Networks.Cosmic

namespace CountableKNetwork

/-- An inducing map pulls back a countable k-network. -/
theorem of_isInducing {f : Y → X} (hf : IsInducing f) [CountableKNetwork X] :
    CountableKNetwork Y := by
  obtain ⟨N, hc, hn⟩ := out (X := X)
  exact ⟨⟨_, hc.image _, IsKNetwork.preimage hf hn⟩⟩

/-- Invariance of the existence of a countable k-network. -/
theorem invariant (e : X ≃ₜ Y) : CountableKNetwork X ↔ CountableKNetwork Y :=
  ⟨fun _ ↦ of_isInducing e.symm.isInducing, fun _ ↦ of_isInducing e.isInducing⟩

end CountableKNetwork

namespace Networks.AlephZero

/-- Invariance of the regular Hausdorff version. -/
theorem invariant (e : X ≃ₜ Y) :
    ((RegularSpace X ∧ T2Space X) ∧ CountableKNetwork X) ↔
      (RegularSpace Y ∧ T2Space Y) ∧ CountableKNetwork Y :=
  and_congr (PropertyCombinations.RegularHausdorff.invariant e) (CountableKNetwork.invariant e)

/-- Combine the separation and network conditions. -/
theorem intro [CountableKNetwork X] (h : RegularSpace X ∧ T2Space X) :
    (RegularSpace X ∧ T2Space X) ∧ CountableKNetwork X :=
  ⟨h, inferInstance⟩

/-- Extract the separation condition. -/
theorem regularHausdorff (h : (RegularSpace X ∧ T2Space X) ∧ CountableKNetwork X) :
    RegularSpace X ∧ T2Space X := h.1

/-- Extract the network condition. -/
theorem network (h : (RegularSpace X ∧ T2Space X) ∧ CountableKNetwork X) :
    CountableKNetwork X := h.2

end Networks.AlephZero

namespace SigmaLocallyFiniteNetwork

/-- An inducing map pulls back a σ-locally finite network. -/
theorem of_isInducing {f : Y → X} (hf : IsInducing f) [SigmaLocallyFiniteNetwork X] :
    SigmaLocallyFiniteNetwork Y := by
  obtain ⟨B, hn, hfB⟩ := out (X := X)
  refine ⟨⟨fun n ↦ Set.preimage f '' B n, ?_, fun n ↦
    locallyFinite_preimage_layer hf.continuous (hfB n)⟩⟩
  simpa only [image_iUnion] using network_preimage hf hn

/-- Countable families can be split into finite layers. -/
theorem of_countable [CountableNetwork X] : SigmaLocallyFiniteNetwork X := by
  obtain ⟨N, hc, hn⟩ := CountableNetwork.out (X := X)
  obtain ⟨B, he, hf⟩ := finite_layers hc
  refine ⟨⟨B, he.symm ▸ hn, fun n ↦ ?_⟩⟩
  have := (hf n).to_subtype
  exact locallyFinite_of_finite _

/-- In a Lindelöf space each layer is countable. -/
theorem countable_of_lindelof [SigmaLocallyFiniteNetwork X] [LindelofSpace X] :
    CountableNetwork X := by
  obtain ⟨B, hn, hf⟩ := out (X := X)
  exact ⟨⟨_, countable_iUnion fun n ↦ countable_layer (hf n), hn⟩⟩

/-- Invariance of the existence of a σ-locally finite network. -/
theorem invariant (e : X ≃ₜ Y) : SigmaLocallyFiniteNetwork X ↔ SigmaLocallyFiniteNetwork Y :=
  ⟨fun _ ↦ of_isInducing e.symm.isInducing, fun _ ↦ of_isInducing e.isInducing⟩

end SigmaLocallyFiniteNetwork

namespace Networks.Sigma

/-- Invariance of the regular Hausdorff version. -/
theorem invariant (e : X ≃ₜ Y) :
    ((RegularSpace X ∧ T2Space X) ∧ SigmaLocallyFiniteNetwork X) ↔
      (RegularSpace Y ∧ T2Space Y) ∧ SigmaLocallyFiniteNetwork Y :=
  and_congr (PropertyCombinations.RegularHausdorff.invariant e)
    (SigmaLocallyFiniteNetwork.invariant e)

/-- Combine the separation and network conditions. -/
theorem intro [SigmaLocallyFiniteNetwork X] (h : RegularSpace X ∧ T2Space X) :
    (RegularSpace X ∧ T2Space X) ∧ SigmaLocallyFiniteNetwork X :=
  ⟨h, inferInstance⟩

/-- Extract the separation condition. -/
theorem regularHausdorff (h : (RegularSpace X ∧ T2Space X) ∧ SigmaLocallyFiniteNetwork X) :
    RegularSpace X ∧ T2Space X := h.1

/-- Extract the network condition. -/
theorem network (h : (RegularSpace X ∧ T2Space X) ∧ SigmaLocallyFiniteNetwork X) :
    SigmaLocallyFiniteNetwork X := h.2

end Networks.Sigma

namespace SigmaLocallyFiniteKNetwork

/-- An inducing map pulls back a σ-locally finite k-network. -/
theorem of_isInducing {f : Y → X} (hf : IsInducing f) [SigmaLocallyFiniteKNetwork X] :
    SigmaLocallyFiniteKNetwork Y := by
  obtain ⟨B, hn, hfB⟩ := out (X := X)
  refine ⟨⟨fun n ↦ Set.preimage f '' B n, ?_, fun n ↦
    locallyFinite_preimage_layer hf.continuous (hfB n)⟩⟩
  simpa only [image_iUnion] using IsKNetwork.preimage hf hn

/-- Countable families can be split into finite layers. -/
theorem of_countable [CountableKNetwork X] : SigmaLocallyFiniteKNetwork X := by
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.out (X := X)
  obtain ⟨B, he, hf⟩ := finite_layers hc
  refine ⟨⟨B, he.symm ▸ hn, fun n ↦ ?_⟩⟩
  have := (hf n).to_subtype
  exact locallyFinite_of_finite _

/-- In a Lindelöf space each layer is countable. -/
theorem countable_of_lindelof [SigmaLocallyFiniteKNetwork X] [LindelofSpace X] :
    CountableKNetwork X := by
  obtain ⟨B, hn, hf⟩ := out (X := X)
  exact ⟨⟨_, countable_iUnion fun n ↦ countable_layer (hf n), hn⟩⟩

/-- Invariance of the existence of a σ-locally finite k-network. -/
theorem invariant (e : X ≃ₜ Y) : SigmaLocallyFiniteKNetwork X ↔ SigmaLocallyFiniteKNetwork Y :=
  ⟨fun _ ↦ of_isInducing e.symm.isInducing, fun _ ↦ of_isInducing e.isInducing⟩

end SigmaLocallyFiniteKNetwork

namespace Networks.Aleph

/-- Invariance of the regular Hausdorff version. -/
theorem invariant (e : X ≃ₜ Y) :
    ((RegularSpace X ∧ T2Space X) ∧ SigmaLocallyFiniteKNetwork X) ↔
      (RegularSpace Y ∧ T2Space Y) ∧ SigmaLocallyFiniteKNetwork Y :=
  and_congr (PropertyCombinations.RegularHausdorff.invariant e)
    (SigmaLocallyFiniteKNetwork.invariant e)

/-- Combine the separation and network conditions. -/
theorem intro [SigmaLocallyFiniteKNetwork X] (h : RegularSpace X ∧ T2Space X) :
    (RegularSpace X ∧ T2Space X) ∧ SigmaLocallyFiniteKNetwork X :=
  ⟨h, inferInstance⟩

/-- Extract the separation condition. -/
theorem regularHausdorff (h : (RegularSpace X ∧ T2Space X) ∧ SigmaLocallyFiniteKNetwork X) :
    RegularSpace X ∧ T2Space X := h.1

/-- Extract the network condition. -/
theorem network (h : (RegularSpace X ∧ T2Space X) ∧ SigmaLocallyFiniteKNetwork X) :
    SigmaLocallyFiniteKNetwork X := h.2

end Networks.Aleph

/-- The singletons form a countable network on any countable space. -/
theorem CountableNetwork.of_countable [Countable X] : CountableNetwork X :=
  ⟨⟨_, countable_range (fun x : X ↦ ({x} : Set X)),
    fun x _ _ hx ↦ ⟨_, mem_range_self x, rfl, singleton_subset_iff.mpr hx⟩⟩⟩

/-- A countable basis is a countable k-network. -/
theorem CountableKNetwork.of_secondCountable [SecondCountableTopology X] : CountableKNetwork X :=
  ⟨⟨_, countable_countableBasis X, IsKNetwork.of_basis (isBasis_countableBasis X)⟩⟩

/-- A σ-locally finite basis is a σ-locally finite k-network. -/
theorem SigmaLocallyFiniteKNetwork.of_basis [SigmaLocallyFiniteBase X] :
    SigmaLocallyFiniteKNetwork X := by
  obtain ⟨B, hb, hf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  exact ⟨⟨B, IsKNetwork.of_basis hb, hf⟩⟩

/-- A countable k-network is a countable network. -/
theorem CountableKNetwork.network [CountableKNetwork X] : CountableNetwork X := by
  obtain ⟨_, hc, hn⟩ := out (X := X)
  exact ⟨⟨_, hc, hn.network⟩⟩

/-- A σ-locally finite k-network is a σ-locally finite network. -/
theorem SigmaLocallyFiniteKNetwork.network [SigmaLocallyFiniteKNetwork X] :
    SigmaLocallyFiniteNetwork X := by
  obtain ⟨_, hn, hf⟩ := out (X := X)
  exact ⟨⟨_, hn.network, hf⟩⟩

/-- In an anticompact space every countable network is a countable k-network. -/
theorem CountableKNetwork.of_anticompact [AnticompactSpace X] [CountableNetwork X] :
    CountableKNetwork X := by
  obtain ⟨_, hc, hn⟩ := CountableNetwork.out (X := X)
  exact ⟨⟨_, hc, IsKNetwork.of_anticompact hn⟩⟩

/-- In an anticompact space every σ-locally finite network is a σ-locally finite k-network. -/
theorem SigmaLocallyFiniteKNetwork.of_anticompact [AnticompactSpace X]
    [SigmaLocallyFiniteNetwork X] : SigmaLocallyFiniteKNetwork X := by
  obtain ⟨_, hn, hf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  exact ⟨⟨_, IsKNetwork.of_anticompact hn, hf⟩⟩

open Cardinal in
/-- A countable network bounds the network weight by ℵ₀. -/
theorem CountableNetwork.weight [CountableNetwork X] : networkWeight X ≤ ℵ₀ := by
  obtain ⟨N, hc, hn⟩ := out (X := X)
  exact (networkWeight_le_iff le_rfl).2 ⟨N, hn, Cardinal.mk_le_aleph0_iff.mpr hc⟩

/-- Spaces with a countable network are hereditarily separable. -/
theorem CountableNetwork.hereditarilySeparable [CountableNetwork X] :
    HereditarilySeparableSpace X := by
  refine ⟨fun S ↦ ?_⟩
  have := of_isInducing (IsInducing.subtypeVal (t := S))
  exact density_eq_aleph0_iff.mp
    (le_antisymm ((density_le_networkWeight S).trans weight) (aleph0_le_density _))

/-- Spaces with a countable network are hereditarily Lindelöf. -/
theorem CountableNetwork.hereditarilyLindelof [CountableNetwork X] :
    HereditarilyLindelofSpace X := by
  refine ⟨fun S _ ↦ ?_⟩
  have := of_isInducing (IsInducing.subtypeVal (t := S))
  exact isLindelof_iff_lindelofSpace.mpr (lindelofDegree_eq_aleph0_iff.mp
    (le_antisymm ((lindelofDegree_le_networkWeight S).trans weight) (aleph0_le_lindelofDegree _)))

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.BlockWords
section _Consolidated_008

/-!
# Finite words in a space with two functionally inseparable points

Attach the two ends of a block to the root and to each word. The
remaining points of this block are the children of that word. A
separate isolated sequence converging to the root cannot have a
cozero complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BlockWords

variable {B : Type} [TopologicalSpace B]

/-- The data needed from a two-ended space. -/
structure Block (B : Type) [TopologicalSpace B] where
  /-- The two ends. -/
  pole : Bool → B
  /-- Their chosen open neighbourhoods. -/
  tail : Bool → ℕ → Set B
  /-- Tails are open. -/
  op : ∀ e n, IsOpen (tail e n)
  /-- Each tail contains its end. -/
  mem : ∀ e n, pole e ∈ tail e n
  /-- Successive tails have closures inside their predecessors. -/
  shrink : ∀ e n, closure (tail e (n + 1)) ⊆ tail e n
  /-- The two directions are disjoint. -/
  dis : Disjoint (tail true 0) (tail false 0)
  /-- The tails form neighbourhood bases at the ends. -/
  basis : ∀ e U, IsOpen U → pole e ∈ U → ∃ n, tail e n ⊆ U
  /-- Letters have clopen neighbourhoods avoiding both ends. -/
  patch : ∀ a, (∀ e, a ≠ pole e) → ∀ U, IsOpen U → a ∈ U →
    ∃ V, IsClopen V ∧ a ∈ V ∧ V ⊆ U ∧ ∀ e, pole e ∉ V
  /-- The ends cannot be separated by a continuous real function. -/
  agree : ∀ f : C(B, ℝ), f (pole true) = f (pole false)

namespace Block

variable (s : Block B)

/-- The letters are the points other than the two ends. -/
abbrev Letter := {a : B // ∀ e, a ≠ s.pole e}

/-- Finite words and an auxiliary sequence. -/
inductive Space
  /-- An isolated point. -/
  | dot (n : ℕ)
  /-- A word, including the empty word. -/
  | word (w : List s.Letter)

open Space

instance : Nontrivial s.Space := ⟨dot 0, word [], by simp⟩

/-- The letters placing a child of w in S. -/
def fiber (S : Set s.Space) (w : List s.Letter) := {a | word (a :: w) ∈ S}

/-- A basic set with a uniform threshold for propagation to children. -/
structure Basic (n : ℕ) (S : Set s.Space) : Prop where
  /-- Open on each family of siblings. -/
  op : ∀ w, IsOpen (s.fiber S w)
  /-- Propagation to positive children. -/
  pos : ∀ w, word w ∈ S → ∀ a : s.Letter, a.val ∈ s.tail true n → word (a :: w) ∈ S
  /-- A neighbourhood of the root includes negative children everywhere. -/
  neg : word [] ∈ S → ∀ w, ∀ a : s.Letter, a.val ∈ s.tail false n → word (a :: w) ∈ S
  /-- At the root include almost all isolated points. -/
  dots : word [] ∈ S → ∀ i ≥ n, dot i ∈ S

private theorem mono (e) : Antitone (s.tail e) :=
  antitone_nat_of_succ_le fun n ↦ subset_closure.trans (s.shrink e n)

private theorem disjoint (n m) : Disjoint (s.tail true n) (s.tail false m) :=
  s.dis.mono (s.mono true (Nat.zero_le n)) (s.mono false (Nat.zero_le m))

private theorem Basic.raise {s : Block B} {S : Set s.Space} {n m : ℕ}
    (h : s.Basic n S) (he : n ≤ m) : s.Basic m S :=
  ⟨h.op, fun w hw a ha ↦ h.pos w hw a (s.mono true he ha),
    fun hr w a ha ↦ h.neg hr w a (s.mono false he ha),
    fun hr i hi ↦ h.dots hr i (he.trans hi)⟩

instance : TopologicalSpace s.Space where
  IsOpen S := ∀ x ∈ S, ∃ n V, s.Basic n V ∧ x ∈ V ∧ V ⊆ S
  isOpen_univ x _ := ⟨0, univ, ⟨fun _ ↦ isOpen_univ, fun _ _ _ _ ↦ trivial,
    fun _ _ _ _ ↦ trivial, fun _ _ _ ↦ trivial⟩, trivial, Subset.rfl⟩
  isOpen_inter S T hs ht x hx := by
    obtain ⟨n, V, hv, hxv, hvs⟩ := hs x hx.1
    obtain ⟨m, W, hw, hxw, hwt⟩ := ht x hx.2
    have h := hv.raise (le_max_left n m)
    have g := hw.raise (le_max_right n m)
    refine ⟨max n m, V ∩ W, ⟨fun w ↦ (h.op w).inter (g.op w), ?_, ?_, ?_⟩, ⟨hxv, hxw⟩,
      inter_subset_inter hvs hwt⟩
    · exact fun w hh a ha ↦ ⟨h.pos w hh.1 a ha, g.pos w hh.2 a ha⟩
    · exact fun hr w a ha ↦ ⟨h.neg hr.1 w a ha, g.neg hr.2 w a ha⟩
    exact fun hr i hi ↦ ⟨h.dots hr.1 i hi, g.dots hr.2 i hi⟩
  isOpen_sUnion S hs x hx := by
    obtain ⟨V, hv, hx⟩ := mem_sUnion.mp hx
    obtain ⟨n, W, hw, hxw, hsub⟩ := hs V hv x hx
    exact ⟨n, W, hw, hxw, hsub.trans (subset_sUnion_of_mem hv)⟩

private theorem Basic.isOpen {s : Block B} {S : Set s.Space} {n}
    (h : s.Basic n S) : IsOpen S := fun _ hx ↦ ⟨n, S, h, hx, Subset.rfl⟩

private theorem dot_open (n : ℕ) : IsOpen ({dot n} : Set s.Space) := by
  apply Basic.isOpen (n := 0)
  refine ⟨fun w ↦ ?_, by simp, by simp, by simp⟩
  simp [fiber]

private theorem avoid {V : Set B} (hv : IsClosed V) (he : ∀ e, s.pole e ∉ V) :
    ∃ n, ∀ e, Disjoint (s.tail e n) V := by
  choose k hk using fun e ↦ s.basis e Vᶜ hv.isOpen_compl (he e)
  refine ⟨max (k true) (k false), fun e ↦ disjoint_left.mpr fun x h hx ↦ ?_⟩
  exact hk e (s.mono e (by cases e <;> simp) h) hx

private def rooted (P N : Set B) : List s.Letter → Prop
  | [] => True
  | a :: w => a.val ∈ N ∨ (a.val ∈ P ∧ rooted P N w)

private def root (P N : Set B) (n : ℕ) : Set s.Space :=
  {z | match z with
  | dot i => n ≤ i
  | word w => s.rooted P N w}

private def over (P G : Set B) (w : List s.Letter) : List s.Letter → Prop
  | [] => False
  | a :: v => (v = w ∧ a.val ∈ G) ∨ (a.val ∈ P ∧ over P G w v)

private def cone (P G : Set B) (w : List s.Letter) : Set s.Space :=
  {z | match z with
  | dot _ => False
  | word v => s.over P G w v}

private theorem cone_mono {P G P' G' : Set B} (hp : P ⊆ P') (hg : G ⊆ G')
    (w : List s.Letter) : s.cone P G w ⊆ s.cone P' G' w := by
  rintro (_ | v) h
  · exact h
  change s.over P G w v at h
  change s.over P' G' w v
  induction v with
  | nil => exact h
  | cons a v ih =>
    exact h.imp (And.imp_right fun ha ↦ hg ha) (And.imp (fun ha ↦ hp ha) ih)

private theorem root_mono {P N P' N' : Set B} {i j : ℕ} (hp : P ⊆ P')
    (hn : N ⊆ N') (hij : i ≤ j) : s.root P N j ⊆ s.root P' N' i := by
  rintro (_ | v) h
  · exact hij.trans h
  change s.rooted P N v at h
  change s.rooted P' N' v
  induction v with
  | nil => trivial
  | cons a v ih => exact h.imp (fun ha ↦ hn ha) (And.imp (fun ha ↦ hp ha) ih)

open scoped Classical in
private theorem fiber_cone (P G : Set B) (w v : List s.Letter) :
    s.fiber (s.cone P G w) v =
      (if v = w then Subtype.val ⁻¹' G else ∅) ∪
      (if s.over P G w v then Subtype.val ⁻¹' P else ∅) := by
  classical
  ext a
  change ((v = w ∧ a.val ∈ G) ∨ (a.val ∈ P ∧ s.over P G w v)) ↔ _
  by_cases h : v = w <;> by_cases h' : s.over P G w v <;> simp [h', h] at * <;> grind

open scoped Classical in
private theorem fiber_root (P N : Set B) (n : ℕ) (v : List s.Letter) :
    s.fiber (s.root P N n) v = Subtype.val ⁻¹' N ∪
      (if s.rooted P N v then Subtype.val ⁻¹' P else ∅) := by
  classical
  ext a
  change (a.val ∈ N ∨ (a.val ∈ P ∧ s.rooted P N v)) ↔ _
  by_cases h : s.rooted P N v <;> simp [h]

private theorem open_cone {G : Set B} (hg : IsOpen G) (n : ℕ) (w : List s.Letter) :
    IsOpen (s.cone (s.tail true n) G w) := by
  classical
  apply Basic.isOpen (n := n)
  refine ⟨fun v ↦ ?_, fun _ h _ ha ↦ Or.inr ⟨ha, h⟩,
    fun h ↦ False.elim h, fun h ↦ False.elim h⟩
  rw [s.fiber_cone]
  apply IsOpen.union
  · split
    · exact hg.preimage continuous_subtypeVal
    exact isOpen_empty
  split
  · exact (s.op _ _).preimage continuous_subtypeVal
  exact isOpen_empty

private theorem open_root (n : ℕ) : IsOpen (s.root (s.tail true n) (s.tail false n) n) := by
  classical
  apply Basic.isOpen (n := n)
  refine ⟨fun v ↦ ?_, fun _ h _ ha ↦ Or.inr ⟨ha, h⟩,
    fun _ _ _ ha ↦ Or.inl ha, fun _ _ hi ↦ hi⟩
  rw [s.fiber_root]
  apply IsOpen.union ((s.op _ _).preimage continuous_subtypeVal)
  split
  · exact (s.op _ _).preimage continuous_subtypeVal
  exact isOpen_empty

private theorem closed_cone {G : Set B} (hg : IsClosed G)
    (he : ∀ e, s.pole e ∉ G) (n : ℕ) (w : List s.Letter) :
    IsClosed (s.cone (closure (s.tail true (n + 1))) G w) := by
  classical
  obtain ⟨m, hm⟩ := s.avoid hg he
  apply isOpen_compl_iff.mp
  apply Basic.isOpen (n := m)
  refine ⟨fun v ↦ ?_, ?_, ?_, fun _ _ _ h ↦ h⟩
  · change IsOpen (s.fiber (s.cone (closure (s.tail true (n + 1))) G w) v)ᶜ
    rw [isOpen_compl_iff, s.fiber_cone]
    apply IsClosed.union
    · split
      · exact hg.preimage continuous_subtypeVal
      exact isClosed_empty
    split
    · exact isClosed_closure.preimage continuous_subtypeVal
    exact isClosed_empty
  · rintro v hv a ha (⟨_, h⟩ | ⟨_, h⟩)
    · exact disjoint_left.mp (hm _) ha h
    exact hv h
  rintro _ v a ha (⟨_, h⟩ | ⟨h, _⟩)
  · exact disjoint_left.mp (hm _) ha h
  exact disjoint_left.mp (s.disjoint n m) (s.shrink true n h) ha

private theorem closed_root (n : ℕ) :
    IsClosed (s.root (closure (s.tail true (n + 1))) (closure (s.tail false (n + 1))) n) := by
  classical
  apply isOpen_compl_iff.mp
  apply Basic.isOpen (n := n)
  refine ⟨fun v ↦ ?_, ?_, fun h ↦ (h trivial).elim, fun h ↦ (h trivial).elim⟩
  · change IsOpen (s.fiber
      (s.root (closure (s.tail true (n + 1))) (closure (s.tail false (n + 1))) n) v)ᶜ
    rw [isOpen_compl_iff, s.fiber_root]
    apply IsClosed.union (isClosed_closure.preimage continuous_subtypeVal)
    split
    · exact isClosed_closure.preimage continuous_subtypeVal
    exact isClosed_empty
  rintro v hv a ha (h | ⟨_, h⟩)
  · exact disjoint_left.mp (s.disjoint n n) ha (s.shrink false n h)
  exact hv h

private theorem root_sub {n : ℕ} {S : Set s.Space} (h : s.Basic n S)
    (h₀ : word [] ∈ S) : s.root (s.tail true n) (s.tail false n) n ⊆ S := by
  rintro (_ | v) hv
  · exact h.dots h₀ _ hv
  change s.rooted _ _ v at hv
  induction v with
  | nil => exact h₀
  | cons a v ih =>
    exact hv.elim (h.neg h₀ v a) (fun hh ↦ h.pos v (ih hh.2) a hh.1)

private theorem cone_sub {n : ℕ} {S : Set s.Space} (h : s.Basic n S)
    {G : Set B} {w : List s.Letter} (hg : Subtype.val ⁻¹' G ⊆ s.fiber S w) :
    s.cone (s.tail true n) G w ⊆ S := by
  rintro (_ | v) hv
  · exact False.elim hv
  change s.over _ _ _ v at hv
  induction v with
  | nil => exact False.elim hv
  | cons a v ih =>
    rcases hv with ⟨rfl, ha⟩ | ⟨ha, h'⟩
    · exact hg (show a ∈ Subtype.val ⁻¹' G from ha)
    exact h.pos v (ih h') a ha

private theorem basics {x : s.Space} {S : Set s.Space} (hs : S ∈ 𝓝 x) :
    ∃ n V, s.Basic n V ∧ x ∈ V ∧ V ⊆ S := by
  obtain ⟨U, hus, hu, hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨n, V, hv, hxv, hsub⟩ := hu _ hx
  exact ⟨n, V, hv, hxv, hsub.trans hus⟩

private theorem patch_sub {a : s.Letter} {w : List s.Letter} {S : Set s.Space}
    {n : ℕ} (h : s.Basic n S) (hx : word (a :: w) ∈ S) :
    ∃ G : Set B, IsClopen G ∧ a.val ∈ G ∧ (∀ e, s.pole e ∉ G) ∧
      s.cone (s.tail true n) G w ⊆ S := by
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp (h.op w)
  obtain ⟨G, hg, ha, hsub, hp⟩ := s.patch a.val a.property U hu
    (show a ∈ Subtype.val ⁻¹' U from he.symm ▸ hx)
  exact ⟨G, hg, ha, hp, s.cone_sub h ((preimage_mono hsub).trans_eq he)⟩

variable [T1Space B]

instance : T1Space s.Space := by
  constructor
  intro x
  apply isOpen_compl_iff.mp
  have hop (w : List s.Letter) : IsOpen (s.fiber {x}ᶜ w) := by
    change IsOpen ((fun a : s.Letter ↦ word (a :: w)) ⁻¹' {x}ᶜ)
    rw [preimage_compl, isOpen_compl_iff]
    apply Set.Finite.isClosed
    refine (finite_singleton x).preimage (Function.Injective.injOn ?_)
    intro a b h
    simpa using h
  have aux (n : ℕ) (hd : ∀ i ≥ n, dot i ≠ x)
      (ha : ∀ e, ∀ a : s.Letter, a.val ∈ s.tail e n → ∀ w, word (a :: w) ≠ x) :
      IsOpen ({x}ᶜ : Set s.Space) :=
    Basic.isOpen (n := n) ⟨hop, fun w _ a h ↦ ha true a h w,
      fun _ w a h ↦ ha false a h w, fun _ i hi ↦ hd i hi⟩
  rcases x with i | (_ | ⟨a, w⟩)
  · exact aux (i + 1) (by simp; omega) (by simp)
  · exact aux 0 (by simp) (by simp)
  obtain ⟨n, hn⟩ := s.avoid (V := {a.val}) isClosed_singleton
    (fun e h ↦ a.property e (show s.pole e = a.val from h).symm)
  refine aux n (by simp) ?_
  intro e b hb v he
  have he' : b = a := (List.cons.inj (word.inj he)).1
  subst b
  exact disjoint_left.mp (hn e) hb rfl

instance : RegularSpace s.Space := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x S hs
  obtain ⟨n, V, hv, hx, hsub⟩ := s.basics hs
  rcases x with i | (_ | ⟨a, w⟩)
  · exact ⟨_, (s.dot_open i).mem_nhds rfl, isClosed_singleton,
      singleton_subset_iff.mpr (hsub hx)⟩
  · refine ⟨_, mem_of_superset ((s.open_root (n + 1)).mem_nhds (show word [] ∈ _ from
      trivial)) (s.root_mono subset_closure subset_closure (Nat.le_succ n)), s.closed_root n, ?_⟩
    exact (s.root_mono (s.shrink true n) (s.shrink false n) le_rfl).trans
      ((s.root_sub hv hx).trans hsub)
  obtain ⟨G, hg, ha, he, hG⟩ := s.patch_sub hv hx
  refine ⟨_, mem_of_superset ((s.open_cone hg.2 (n + 1) w).mem_nhds ?_)
    (s.cone_mono subset_closure Subset.rfl w), s.closed_cone hg.1 he n w, ?_⟩
  · exact Or.inl ⟨rfl, ha⟩
  exact (s.cone_mono (s.shrink true n) Subset.rfl w).trans (hG.trans hsub)

/-- The word space over a T₁ block is regular Hausdorff. -/
theorem regular : RegularSpace s.Space ∧ T2Space s.Space := ⟨inferInstance, inferInstance⟩

omit [T1Space B] in
private theorem ne : s.pole true ≠ s.pole false :=
  fun h ↦ disjoint_left.mp s.dis (s.mem true 0) (h.symm ▸ s.mem false 0)

open scoped Classical in
private def attach (w : List s.Letter) (b : B) : s.Space :=
  if h : ∀ e, b ≠ s.pole e then word (⟨b, h⟩ :: w)
  else if b = s.pole true then word w else word []

omit [T1Space B] in
private theorem attach_left (w : List s.Letter) : s.attach w (s.pole true) = word w := by
  simp [attach]

omit [T1Space B] in
private theorem attach_right (w : List s.Letter) : s.attach w (s.pole false) = word [] := by
  simp [attach, s.ne.symm]

omit [T1Space B] in
private theorem attach_letter (w : List s.Letter) (a : s.Letter) :
    s.attach w a.val = word (a :: w) := by simp [attach, a.property]

omit [T1Space B] in
private theorem continuous_attach (w : List s.Letter) : Continuous (s.attach w) := by
  apply continuous_def.mpr
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  intro b hb
  obtain ⟨n, V, hv, hx, hsub⟩ := hu (s.attach w b) hb
  by_cases ha : ∀ e, b ≠ s.pole e
  · obtain ⟨G, hg, hG, hV, he⟩ := s.patch_sub hv
      (show word (⟨b, ha⟩ :: w) ∈ V from (s.attach_letter w ⟨b, ha⟩) ▸ hx)
    refine ⟨G, ?_, hg.2, hG⟩
    intro y hy
    let a : s.Letter := ⟨y, fun e h ↦ hV e (h ▸ hy)⟩
    change s.attach w a.val ∈ U
    rw [s.attach_letter]
    exact hsub (he (Or.inl ⟨rfl, hy⟩))
  push Not at ha
  obtain ⟨e, rfl⟩ := ha
  refine ⟨_, ?_, s.op e n, s.mem e n⟩
  intro y hy
  apply hsub
  by_cases h : ∀ d, y ≠ s.pole d
  · rw [s.attach_letter w ⟨y, h⟩]
    cases e
    · rw [s.attach_right] at hx
      exact hv.neg hx w _ hy
    rw [s.attach_left] at hx
    exact hv.pos w hx _ hy
  push Not at h
  obtain ⟨d, rfl⟩ := h
  cases d <;> cases e
  · exact hx
  · exact (disjoint_left.mp (s.disjoint n n) hy (s.mem false n)).elim
  · exact (disjoint_left.mp (s.disjoint n n) (s.mem true n) hy).elim
  exact hx

omit [T1Space B] in
/-- Every real-valued continuous function is constant on the words. -/
theorem same (f : C(s.Space, ℝ)) (w : List s.Letter) : f (word w) = f (word []) := by
  have h : f (s.attach w (s.pole true)) = f (s.attach w (s.pole false)) :=
    s.agree (f.comp ⟨s.attach w, s.continuous_attach w⟩)
  rwa [s.attach_left, s.attach_right] at h

/-- The isolated sequence has no cozero complement. -/
theorem not_cozero [Nonempty s.Letter] : ¬ CozeroComplementedSpace s.Space := by
  intro h
  let U := ⋃₀ range fun i ↦ ({dot i} : Set s.Space)
  have hu : IsCozero U := isCozero_sUnion (countable_range _) (forall_mem_range.mpr
    fun i ↦ clopen_zero (IsClopen.compl ⟨isClosed_singleton, s.dot_open i⟩))
  obtain ⟨V, hv, hd, hden⟩ := h.out _ hu
  have hr : word [] ∉ V := by
    intro hr
    obtain ⟨n, W, hw, hh, hW⟩ := hv.isOpen _ hr
    exact disjoint_left.mp hd (mem_sUnion.mpr ⟨_, mem_range_self n, rfl⟩)
      (hW (hw.dots hh n le_rfl))
  obtain ⟨f, hf⟩ := cozero_repr hv
  have miss (w : List s.Letter) : word w ∉ U ∪ V := by
    rintro (h | h)
    · obtain ⟨_, ⟨n, rfl⟩, he⟩ := mem_sUnion.mp h
      change word w = dot n at he
      cases he
    rw [← hf] at h hr
    exact hr (show f (word []) ≠ 0 by rwa [← s.same f w])
  let a := Classical.arbitrary s.Letter
  obtain ⟨z, hz, hm⟩ := mem_closure_iff.mp (hden (word [a])) _
    (s.open_cone isOpen_univ 0 []) (Or.inl ⟨rfl, trivial⟩)
  cases z with
  | dot _ => exact hz
  | word w => exact miss w hm

/-- A sequence of open covers in which each letter eventually has a unique centre. -/
structure Assignment where
  /-- Open sets centred on letters. -/
  W : ℕ → s.Letter → Set B
  /-- Openness. -/
  op : ∀ n a, IsOpen (W n a)
  /-- Membership. -/
  mem : ∀ n a, a.val ∈ W n a
  /-- Decreasing. -/
  mono : ∀ a, Antitone fun n ↦ W n a
  /-- Local bases. -/
  basis : ∀ a U, IsOpen U → a.val ∈ U → ∃ n, W n a ⊆ U
  /-- Eventual uniqueness. -/
  unique : ∀ a : s.Letter, ∃ n, ∀ b, a.val ∈ W n b → b = a

variable (s : Block B)

private def dev (d : s.Assignment) (n : ℕ) : s.Space → Set s.Space
  | dot i => {dot i}
  | word [] => s.root (s.tail true n) (s.tail false n) n
  | word (a :: w) => s.cone (s.tail true n) (d.W n a) w

omit [T1Space B] in
private theorem dev_op (d : s.Assignment) (n) (x : s.Space) :
    IsOpen (s.dev d n x) ∧ x ∈ s.dev d n x := by
  rcases x with (i | (_ | ⟨a, w⟩))
  · exact ⟨s.dot_open i, rfl⟩
  · exact ⟨s.open_root n, trivial⟩
  exact ⟨s.open_cone (d.op _ _) n w, Or.inl ⟨rfl, d.mem n a⟩⟩

omit [T1Space B] in
private theorem dev_mono (d : s.Assignment) (x : s.Space) : Antitone fun n ↦ s.dev d n x := by
  intro n m h
  rcases x with (i | (_ | ⟨a, w⟩))
  · exact Subset.rfl
  · exact s.root_mono (s.mono true h) (s.mono false h) h
  exact s.cone_mono (s.mono true h) (d.mono a h) w

private theorem dev_unique (d : s.Assignment) (x : s.Space) :
    ∃ n, ∀ y, x ∈ s.dev d n y → y = x := by
  rcases x with (i | (_ | ⟨a, w⟩))
  · refine ⟨i + 1, ?_⟩
    rintro (j | (_ | ⟨b, v⟩)) h
    · exact (show dot i = dot j from h).symm
    · exact (Nat.not_succ_le_self i h).elim
    exact False.elim h
  · refine ⟨0, ?_⟩
    rintro (j | (_ | ⟨b, v⟩)) h
    · simp [dev] at h
    · rfl
    exact False.elim h
  obtain ⟨n, hn⟩ := d.unique a
  obtain ⟨m, hm⟩ := s.avoid (V := {a.val}) isClosed_singleton
    (fun e h ↦ a.property e (show s.pole e = a.val from h).symm)
  have he (e) : a.val ∉ s.tail e (max n m) := fun h ↦
    disjoint_left.mp (hm e) (s.mono e (le_max_right _ _) h) rfl
  refine ⟨max n m, ?_⟩
  rintro (j | (_ | ⟨b, v⟩)) h
  · simp [dev] at h
  · exact (h.elim (he false) (fun h ↦ he true h.1)).elim
  rcases h with ⟨rfl, hb⟩ | ⟨h, _⟩
  · rw [hn b (d.mono b (le_max_left n m) hb)]
  exact (he true h).elim

/-- A block with the indicated covers gives a Moore space of words. -/
theorem moore (d : s.Assignment) : Develop.Moore s.Space := by
  refine ⟨⟨inferInstance, inferInstance⟩, ⟨s.dev d, s.dev_op d, ?_⟩⟩
  intro x U hu
  obtain ⟨n, hn⟩ := s.dev_unique d x
  have aux : ∃ m, s.dev d m x ⊆ U := by
    obtain ⟨k, S, hs, hx, hsub⟩ := s.basics hu
    rcases x with (i | (_ | ⟨a, w⟩))
    · exact ⟨0, singleton_subset_iff.mpr (hsub hx)⟩
    · exact ⟨k, (s.root_sub hs hx).trans hsub⟩
    obtain ⟨G, hg, ha, _, hG⟩ := s.patch_sub hs hx
    obtain ⟨m, hm⟩ := d.basis a _ hg.2 ha
    exact ⟨max k m, (s.cone_mono (s.mono true (le_max_left _ _))
      ((d.mono a (le_max_right _ _)).trans hm) w).trans (hG.trans hsub)⟩
  obtain ⟨m, hm⟩ := aux
  refine ⟨max n m, fun y hy ↦ ?_⟩
  rw [hn y (s.dev_mono d y (le_max_left n m) hy)]
  exact (s.dev_mono d x (le_max_right n m)).trans hm

/-- The singleton network splits into locally finite levels by the first stage
at which the centre is unique. -/
theorem sigma (d : s.Assignment) : SigmaLocallyFiniteNetwork s.Space := by
  let D (n : ℕ) := {x : s.Space | ∀ y, x ∈ s.dev d n y → y = x}
  let L (n) := (fun x ↦ ({x} : Set s.Space)) '' D n
  refine ⟨⟨L, ?_, ?_⟩⟩
  · intro x U _ hx
    obtain ⟨n, hn⟩ := s.dev_unique d x
    exact ⟨_, mem_iUnion.mpr ⟨n, x, hn, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩
  intro n x
  obtain ⟨ho, hx⟩ := s.dev_op d n x
  refine ⟨_, ho.mem_nhds hx, ?_⟩
  have he (a : L n) (h : (a.val ∩ s.dev d n x).Nonempty) : a.val = {x} := by
    obtain ⟨y, hy, h'⟩ := a.property
    obtain ⟨z, hz, hz'⟩ := h
    rw [← h'] at hz ⊢
    obtain rfl := mem_singleton_iff.mp hz
    rw [hy x hz']
  exact Set.Subsingleton.finite fun a ha b hb ↦ Subtype.ext ((he a ha).trans (he b hb).symm)

end Block

end TopologyByExample.BlockWords

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.NetworkRadial
section _Consolidated_009

/-!
# Networks in the radial interval topology

Work in the presentation as a wedge of uncountably many lines.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RadialInterval

open Collapse

/-- The common point of the lines in the wedge. -/
def vertex : Wedge := mk zeroSet (0, Slope.vertical)

/-- The line of direction d in the wedge. -/
def branch (d : Slope) (t : ℝ) : Wedge := mk zeroSet (t, d)

/-- Each branch parametrization is continuous. -/
theorem continuous_branch (d : Slope) : Continuous (branch d) :=
  continuous_mk.comp (continuous_id.prodMk continuous_const)

/-- All zero coordinates give the same point. -/
theorem branch_zero (d : Slope) : branch d 0 = vertex := mk_eq_mk_of_mem rfl rfl

/-- For a fixed real basic set bounded away from zero the copies on all lines are locally finite. -/
theorem locallyFinite_branches {B : Set ℝ} (hb : 0 ∉ closure B) :
    LocallyFinite (fun d ↦ branch d '' B) := by
  intro q
  obtain ⟨⟨t, d⟩, rfl⟩ := surjective_mk q
  by_cases ht : t = 0
  · subst t
    let E : Set (ℝ × Slope) := closure B ×ˢ univ
    have hc : IsClosed (mk zeroSet '' E) :=
      isClosedMap_mk isClosed_zeroSet _ (isClosed_closure.prod isClosed_univ)
    have hn : mk zeroSet (0, d) ∉ mk zeroSet '' E := by
      rintro ⟨p, hp, he⟩
      exact hb ((show p.1 = 0 from mem_of_mk_eq_mk_of_mem he rfl) ▸ hp.1)
    refine ⟨_, hc.isOpen_compl.mem_nhds hn, (finite_empty).subset ?_⟩
    rintro e ⟨_, ⟨x, hx, rfl⟩, h⟩
    exact (h ⟨(x, e), ⟨subset_closure hx, trivial⟩, rfl⟩).elim
  · let V : Set (ℝ × Slope) := {0}ᶜ ×ˢ {d}
    have ho : IsOpen (mk zeroSet '' V) := isOpen_image_mk
      (isOpen_compl_singleton.prod (isOpen_discrete _)) fun _ hv ha ↦ (hv.1 ha).elim
    refine ⟨_, ho.mem_nhds (mem_image_of_mem _ (show (t, d) ∈ V from ⟨ht, rfl⟩)),
      (finite_singleton d).subset ?_⟩
    rintro e ⟨_, ⟨x, hx, rfl⟩, p, hp, he⟩
    have he' : p = (x, e) := eq_of_mk_eq_mk_of_notMem he hp.1
    subst p
    exact hp.2

/-- The noncentral basic sets and the central singleton form a σ-locally finite network. -/
theorem sigmaLocallyFiniteNetwork : SigmaLocallyFiniteNetwork RadialInterval := by
  classical
  apply (SigmaLocallyFiniteNetwork.invariant homeomorphWedge).mpr
  obtain ⟨b, hb⟩ := exists_seq_basis ℝ
  let L := fun n ↦ if 0 ∈ closure (b n) then ∅ else range fun d ↦ branch d '' b n
  let C := fun n ↦ Nat.casesOn (motive := fun _ ↦ Set (Set Wedge)) n {({vertex} : Set Wedge)} L
  refine ⟨⟨C, ?_, ?_⟩⟩
  · intro q U ho hx
    obtain ⟨⟨t, d⟩, rfl⟩ := surjective_mk q
    change branch d t ∈ U at hx
    change ∃ V ∈ ⋃ n, C n, branch d t ∈ V ∧ V ⊆ U
    by_cases ht : t = 0
    · rw [ht, branch_zero] at hx ⊢
      exact ⟨{vertex}, mem_iUnion.mpr ⟨0, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩
    have hn : branch d ⁻¹' U ∩ {0}ᶜ ∈ 𝓝 t :=
      inter_mem ((ho.preimage (continuous_branch d)).mem_nhds hx)
        (isOpen_compl_singleton.mem_nhds ht)
    obtain ⟨_, ⟨n, rfl⟩, htn, hs⟩ := hb.exists_closure_subset hn
    have hz : 0 ∉ closure (b n) := fun h ↦ (hs h).2 rfl
    refine ⟨_, mem_iUnion.mpr ⟨n + 1, ?_⟩, mem_image_of_mem (branch d) htn,
      image_subset_iff.mpr fun _ h ↦ (hs (subset_closure h)).1⟩
    change branch d '' b n ∈ L n
    rw [show L n = _ from ite_eq_right hz]
    exact mem_range_self d
  · rintro (_ | n)
    · change LocallyFinite (fun b : ({({vertex} : Set Wedge)} : Set (Set Wedge)) ↦ b.val)
      exact locallyFinite_of_finite _
    · change LocallyFinite (fun b : L n ↦ b.val)
      by_cases hz : 0 ∈ closure (b n)
      · rw [show L n = ∅ from ite_eq_left hz]
        exact locallyFinite_of_finite _
      · rw [show L n = _ from ite_eq_right hz]
        exact (locallyFinite_branches hz).on_range

/-- The directions met away from the vertex. -/
def directions (A : Set Wedge) : Set Slope := {d | ∃ t ≠ 0, branch d t ∈ A}

/-- Choose distinct directions from an infinite set at each step. -/
private noncomputable def select (D : ℕ → Set Slope) (h : ∀ n, (D n).Infinite) :
    ℕ → Slope
  | n => ((h n).exists_notMem_finite (finite_range fun i : Fin n ↦ select D h i.val)).choose

private theorem select_spec (D : ℕ → Set Slope) (h : ∀ n, (D n).Infinite) (n : ℕ) :
    select D h n ∈ D n ∧ ∀ m < n, select D h m ≠ select D h n := by
  have hs :=
    ((h n).exists_notMem_finite (finite_range fun i : Fin n ↦ select D h i.val)).choose_spec
  rw [select]
  exact ⟨hs.1, fun m hm he ↦ hs.2 ⟨⟨m, hm⟩, he⟩⟩

/-- A countable family of sets meeting infinitely many directions can be pierced by a closed
set missing the vertex. -/
theorem closed_transversal {N : Set (Set Wedge)} (hc : N.Countable)
    (hn : ∀ A ∈ N, (directions A).Infinite) :
    ∃ F : Set Wedge, IsClosed F ∧ vertex ∉ F ∧ ∀ A ∈ N, (A ∩ F).Nonempty := by
  rcases N.eq_empty_or_nonempty with rfl | hh
  · exact ⟨∅, isClosed_empty, notMem_empty _, by simp⟩
  obtain ⟨A, ha⟩ := hc.exists_surjective hh
  let D := fun n ↦ directions (A n).val
  have hd (n : ℕ) : (D n).Infinite := hn _ (A n).property
  let d := select D hd
  have hi : Function.Injective d := by
    intro i j he
    rcases lt_trichotomy i j with h | h | h
    · exact ((select_spec D hd j).2 i h he).elim
    · exact h
    · exact ((select_spec D hd i).2 j h he.symm).elim
  choose t ht htA using fun n ↦ (show ∃ t ≠ 0, branch (d n) t ∈ (A n).val from
    (select_spec D hd n).1)
  let S := range fun n ↦ (t n, d n)
  have hs : IsClosed S := by
    refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)
    rintro ⟨r, u⟩ hr
    let T := {x : ℝ | (x, u) ∈ S}
    have hT : T.Subsingleton := by
      rintro x ⟨i, he⟩ y ⟨j, he'⟩
      obtain ⟨rfl, hu⟩ := Prod.mk.inj he
      obtain ⟨rfl, hu'⟩ := Prod.mk.inj he'
      rw [hi (hu.trans hu'.symm)]
    refine mem_of_superset ((hT.isClosed.isOpen_compl.prod (isOpen_discrete {u})).mem_nhds
      (show (r, u) ∈ Tᶜ ×ˢ {u} from ⟨hr, rfl⟩)) ?_
    rintro ⟨x, v⟩ ⟨h, hv⟩
    exact (show v = u from hv).symm ▸ h
  refine ⟨_, isClosedMap_mk isClosed_zeroSet S hs, ?_, ?_⟩
  · rintro ⟨_, ⟨n, rfl⟩, he⟩
    exact ht n (mem_of_mk_eq_mk_of_mem he rfl)
  · intro B hb
    obtain ⟨n, he⟩ := ha ⟨B, hb⟩
    have hm : branch (d n) (t n) ∈ B := by
      have h := htA n
      rwa [he] at h
    exact ⟨_, hm, _, mem_range_self n, rfl⟩

/-- A k-network must provide a member accumulating at the vertex along a prescribed branch. -/
theorem exists_member_on_branch {N : Set (Set Wedge)} (hn : IsKNetwork N)
    (d : Slope) {U : Set Wedge} (ho : IsOpen U) (hv : vertex ∈ U) :
    ∃ A ∈ N, vertex ∈ closure A ∧ A ⊆ U ∧ d ∈ directions A := by
  have hx : branch d ⁻¹' U ∈ 𝓝 0 :=
    (ho.preimage (continuous_branch d)).mem_nhds (show branch d 0 ∈ U by rwa [branch_zero])
  obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp hx
  let r := ε / 2
  have hr : 0 < r := half_pos hε
  have hs : branch d '' Icc 0 r ⊆ U := by
    refine image_subset_iff.mpr fun t ht ↦ he ?_
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg ht.1]
    exact ht.2.trans_lt (half_lt_self hε)
  obtain ⟨F, hf, hfin, hc, hu⟩ := hn _ (isCompact_Icc.image (continuous_branch d)) U ho hs
  let G := {A ∈ F | d ∈ directions A}
  have hsub : branch d '' Ioc 0 r ⊆ ⋃₀ G := by
    rintro _ ⟨t, ht, rfl⟩
    obtain ⟨A, ha, hm⟩ := mem_sUnion.mp (hc (mem_image_of_mem _ (Ioc_subset_Icc_self ht)))
    exact mem_sUnion.mpr ⟨A, ⟨ha, t, ht.1.ne', hm⟩, hm⟩
  have hmem : vertex ∈ closure (⋃₀ G) :=
    closure_mono hsub (image_closure_subset_closure_image (continuous_branch d)
      ⟨0, by rw [closure_Ioc hr.ne]; exact ⟨le_rfl, hr.le⟩, branch_zero d⟩)
  have hg : G.Finite := hfin.subset fun _ h ↦ h.1
  rw [hg.closure_sUnion] at hmem
  obtain ⟨A, ha, hcl⟩ := mem_iUnion₂.mp hmem
  exact ⟨A, hf ha.1, hcl, (subset_sUnion_of_mem ha.1).trans hu, ha.2⟩

/-- No σ-locally finite k-network exists on the radial interval space. -/
theorem not_sigmaLocallyFiniteKNetwork : ¬SigmaLocallyFiniteKNetwork RadialInterval := by
  intro h
  obtain ⟨B, hn, hb⟩ := (SigmaLocallyFiniteKNetwork.invariant homeomorphWedge).mp h
  let N := {A ∈ ⋃ n, B n | vertex ∈ closure A}
  have hc : N.Countable := by
    have hf (n : ℕ) := ((hb n).closure.point_finite vertex).countable.image Subtype.val
    refine (countable_iUnion hf).mono ?_
    rintro A ⟨ha, hv⟩
    obtain ⟨n, hA⟩ := mem_iUnion.mp ha
    exact mem_iUnion.mpr ⟨n, ⟨A, hA⟩, hv, rfl⟩
  let M := {A ∈ N | (directions A).Infinite}
  obtain ⟨F, hF, hv, hp⟩ := closed_transversal (N := M) (hc.mono fun _ h ↦ h.1)
    (fun _ h ↦ h.2)
  have hfin (A : Set Wedge) (ha : A ∈ N \ M) : (directions A).Countable :=
    Set.Finite.countable (by_contra fun hh ↦ ha.2 ⟨ha.1, hh⟩)
  have hd := (hc.mono (sdiff_subset (t := M))).biUnion hfin
  have hall : (univ : Set Slope).Countable := by
    refine hd.mono fun d _ ↦ ?_
    obtain ⟨A, ha, hv', hu, hda⟩ := exists_member_on_branch hn d hF.isOpen_compl hv
    refine mem_iUnion₂.mpr ⟨A, ⟨⟨ha, hv'⟩, fun hm ↦ ?_⟩, hda⟩
    obtain ⟨x, hx, hxf⟩ := hp A hm
    exact hu hx hxf
  have := countable_univ_iff.mp hall
  exact Cardinal.not_countable_real (countable_univ_iff.mpr injective_slope.countable)

end TopologyByExample.RadialInterval

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.NetworkValues
section _Consolidated_010

/-!
# Examples of networks

Countable covers by second-countable pieces give networks. A stronger condition,
that every compact set lies in one piece, gives a k-network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- Pull an open set back to the domain and take an image of a basic neighbourhood. -/
theorem network_piece [SecondCountableTopology Y] {f : Y → X} (hf : Continuous f) :
    ∃ N : Set (Set X), N.Countable ∧ ∀ x ∈ range f, ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ V ∈ N, x ∈ V ∧ V ⊆ U := by
  refine ⟨Set.image f '' countableBasis Y, (countable_countableBasis Y).image _, ?_⟩
  rintro _ ⟨y, rfl⟩ U ho hy
  obtain ⟨s, hs, hys, hsu⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open
    (show y ∈ f ⁻¹' U from hy) (ho.preimage hf)
  exact ⟨_, mem_image_of_mem _ hs, mem_image_of_mem _ hys, image_subset_iff.mpr hsu⟩

/-- Two continuous images of second-countable spaces suffice. -/
theorem CountableNetwork.of_two_pieces [SecondCountableTopology Y] [SecondCountableTopology Z]
    {f : Y → X} {g : Z → X} (hf : Continuous f) (hg : Continuous g)
    (he : range f ∪ range g = univ) : CountableNetwork X := by
  obtain ⟨N, hn, hN⟩ := network_piece hf
  obtain ⟨M, hm, hM⟩ := network_piece hg
  refine ⟨⟨_, hn.union hm, fun x U ho hx ↦ ?_⟩⟩
  rcases (he.symm ▸ mem_univ x : x ∈ range f ∪ range g) with h | h
  · obtain ⟨s, hs, hp⟩ := hN x h U ho hx
    exact ⟨s, Or.inl hs, hp⟩
  · obtain ⟨s, hs, hp⟩ := hM x h U ho hx
    exact ⟨s, Or.inr hs, hp⟩

/-- The butterfly space splits into the axis and upper half-plane. -/
theorem Butterfly.countableNetwork : CountableNetwork Butterfly :=
  .of_two_pieces continuous_axisPt continuous_ofUpper range_axisPt_union_range_ofUpper

open Cardinal in
/-- An injection into the reals pulls the usual countable basis back to a cofinite network. -/
theorem CofiniteTopology.countableNetwork {A : Type*} (h : #A = 𝔠) :
    CountableNetwork (_root_.CofiniteTopology A) := by
  obtain ⟨f⟩ : Nonempty (_root_.CofiniteTopology A ↪ ℝ) := by
    rw [← lift_mk_le', mk_real, lift_continuum, lift_uzero]
    exact (mk_congr (_root_.CofiniteTopology.of (X := A))).symm.le.trans h.le
  refine ⟨⟨_, (countable_countableBasis ℝ).image (Set.preimage f), fun x U ho hx ↦ ?_⟩⟩
  have hc := ((_root_.CofiniteTopology.isOpen_iff.mp ho ⟨x, hx⟩).image f).isClosed
  have hn : f x ∈ (f '' Uᶜ)ᶜ := by simpa using hx
  obtain ⟨s, hs, hxs, hsu⟩ :=
    (isBasis_countableBasis ℝ).exists_subset_of_mem_open hn hc.isOpen_compl
  exact ⟨_, mem_image_of_mem _ hs, hxs, fun y hy ↦ by_contra fun hu ↦
    hsu hy (mem_image_of_mem _ hu)⟩

/-- The real cofinite example has a countable network. -/
theorem CofiniteReal.countableNetwork : CountableNetwork (_root_.CofiniteTopology ℝ) :=
  CofiniteTopology.countableNetwork Cardinal.mk_real

/-- The least elements of network members on the lower-limit line exhaust the line. -/
theorem SorgenfreyLine.not_countableNetwork : ¬CountableNetwork SorgenfreyLine := by
  rintro ⟨N, hc, hn⟩
  choose s hs hxs hsx using fun x ↦ hn x _ (isOpen_Ici x) self_mem_Ici
  have := hc.to_subtype
  have : Countable SorgenfreyLine :=
    Function.Injective.countable (f := fun x ↦ (⟨s x, hs x⟩ : N)) fun x y h ↦ by
      have he : s x = s y := congrArg Subtype.val h
      exact le_antisymm (hsx x (he ▸ hxs y)) (hsx y (he ▸ hxs x))
  exact Cardinal.not_countable_real (countable_univ_iff.2 toReal.symm.injective.countable)

/-- A horizontal line would inherit a σ-locally finite network and hence a countable one. -/
theorem SorgenfreyLine.not_sigmaLocallyFiniteNetwork_prod :
    ¬SigmaLocallyFiniteNetwork (SorgenfreyLine × SorgenfreyLine) := by
  intro _
  have := SigmaLocallyFiniteNetwork.of_isInducing
    (isEmbedding_prodMkLeft (0 : SorgenfreyLine) (X := SorgenfreyLine)).isInducing
  exact not_countableNetwork SigmaLocallyFiniteNetwork.countable_of_lindelof

namespace DeletedRadius

open DeletedDiscPlane

/-- A network must distinguish points along the deleted radii. -/
theorem not_countableNetwork : ¬CountableNetwork DeletedRadius := by
  rintro ⟨N, hc, hn⟩
  choose B hb hx hs using fun x : ℝ ↦ hn (ofPlane (x, 0)) _ (isOpen_nbhd add_notMem (x, 0) 1)
    ⟨(x, 0), mem_nbhd_self zero_notMem _ one_pos, rfl⟩
  have hle : ∀ x y : ℝ, B x = B y → y ≤ x := by
    intro x y hxy
    obtain ⟨w, hw, hw'⟩ := hs x (hxy ▸ hx y)
    have he : w = (y, 0) := hw'
    subst w
    by_contra hlt
    exact hw.2 ⟨rfl, by simpa using hlt⟩
  have hinj : InjOn B univ := fun x _ y _ hxy ↦ le_antisymm (hle y x hxy.symm) (hle x y hxy)
  exact Cardinal.not_countable_real
    (Set.MapsTo.countable_of_injOn (f := B) (s := univ) (t := N) (fun x _ ↦ hb x) hinj hc)

end DeletedRadius

/-- Singletons of a closed discrete subspace form a locally finite family. -/
theorem locallyFinite_closed_discrete {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D) :
    LocallyFinite (fun d : D ↦ ({d.val} : Set X)) := by
  intro x
  have ho := isClosed_of_subset_discrete_closed (sdiff_subset (s := D) (t := {x})) hd hc
  refine ⟨_, ho.isOpen_compl.mem_nhds (show x ∈ (D \ {x})ᶜ from fun h ↦ h.2 rfl), ?_⟩
  refine Set.Subsingleton.finite fun a ha b hb ↦ Subtype.ext ?_
  have eq (d : D) (h : (({d.val} : Set X) ∩ (D \ {x})ᶜ).Nonempty) : d.val = x := by
    obtain ⟨_, rfl, hv⟩ := h
    exact by_contra fun hn ↦ hv ⟨d.property, hn⟩
  exact (eq a ha).trans (eq b hb).symm

/-- Adjoin the singletons of a closed discrete set to countable network data off it. -/
theorem SigmaLocallyFiniteNetwork.of_discrete_piece {D : Set X} (hc : IsClosed D)
    (hd : IsDiscrete D) {N : Set (Set X)} (hn : N.Countable)
    (h : ∀ x ∈ Dᶜ, ∀ U : Set X, IsOpen U → x ∈ U → ∃ V ∈ N, x ∈ V ∧ V ⊆ U) :
    SigmaLocallyFiniteNetwork X := by
  obtain ⟨B, he, hf⟩ := finite_layers hn
  let A : ℕ → Set (Set X) := fun n ↦
    Nat.casesOn (motive := fun _ ↦ Set (Set X)) n (range fun d : D ↦ ({d.val} : Set X)) B
  refine ⟨⟨A, fun x U ho hx ↦ ?_, ?_⟩⟩
  · by_cases hxD : x ∈ D
    · exact ⟨{x}, mem_iUnion.mpr ⟨0, (⟨⟨x, hxD⟩, rfl⟩ : {x} ∈ range
        fun d : D ↦ ({d.val} : Set X))⟩, rfl, singleton_subset_iff.mpr hx⟩
    obtain ⟨V, hv, hp⟩ := h x hxD U ho hx
    rw [← he] at hv
    obtain ⟨n, hv⟩ := mem_iUnion.mp hv
    exact ⟨V, mem_iUnion.mpr ⟨n + 1, hv⟩, hp⟩
  · rintro (_ | n)
    · exact (locallyFinite_closed_discrete hc hd).on_range
    · have : Finite (A (n + 1)) := (hf n).to_subtype
      exact locallyFinite_of_finite _

/-- A closed discrete set and a countable complement suffice. -/
theorem SigmaLocallyFiniteNetwork.of_countable_compl {D : Set X}
    (hc : IsClosed D) (hd : IsDiscrete D) (hn : Dᶜ.Countable) :
    SigmaLocallyFiniteNetwork X :=
  of_discrete_piece hc hd (hn.image fun x ↦ ({x} : Set X)) fun _ hx _ _ h ↦
    ⟨_, mem_image_of_mem _ hx, rfl, singleton_subset_iff.mpr h⟩

/-- A countable basis on the open half-plane and singletons on the axis suffice. -/
theorem Niemytzki.sigmaLocallyFiniteNetwork : SigmaLocallyFiniteNetwork Niemytzki := by
  obtain ⟨N, hn, h⟩ := network_piece isOpenEmbedding_ofUpper.continuous
  rw [range_ofUpper] at h
  exact .of_discrete_piece isClosed_axis (isDiscrete_iff_discreteTopology.2 discreteTopology_axis)
    hn h

/-- Lower-line basic sets and upper-line singletons. -/
theorem EverywhereDoubledLine.sigmaLocallyFiniteNetwork :
    SigmaLocallyFiniteNetwork EverywhereDoubledLine := by
  obtain ⟨N, hn, h⟩ := network_piece continuous_lower
  refine .of_discrete_piece isClosed_upper isDiscrete_upper hn fun q hq ↦ h q ?_
  obtain ⟨⟨t, b⟩, rfl⟩ := toProd.symm.surjective q
  cases b
  · exact ⟨t, rfl⟩
  · exact False.elim (hq ⟨t, rfl⟩)

/-- The irrationals are closed discrete and their complement is countable. -/
theorem RationalSequence.sigmaLocallyFiniteNetwork : SigmaLocallyFiniteNetwork RationalSequence :=
  .of_countable_compl isClosed_irrationals isDiscrete_irrationals countable_compl_irrationals

namespace StrongUltrafilter

/-- The free ultrafilters form a closed discrete set with countable complement. -/
theorem sigmaLocallyFiniteNetwork : SigmaLocallyFiniteNetwork StrongUltrafilter := by
  refine .of_countable_compl (D := range free) ?_ ?_ ?_
  · exact isOpen_compl_iff.1 fun F hF ↦ absurd ⟨F, rfl⟩ hF
  · refine isDiscrete_iff_forall_mem_exists_isOpen.2 ?_
    rintro _ ⟨F, rfl⟩
    refine ⟨_, isOpen_insert_free_range_nat F, ?_⟩
    ext y
    constructor
    · rintro ⟨hy, G, rfl⟩
      rcases hy with hy | ⟨n, hn⟩
      · exact hy
      · exact absurd hn (nat_ne_free n G)
    · rintro rfl
      exact ⟨mem_insert _ _, F, rfl⟩
  · refine (countable_range nat).mono ?_
    rintro (n | F) h
    · exact ⟨n, rfl⟩
    · exact False.elim (h ⟨F, rfl⟩)

end StrongUltrafilter

/-- A countable family of second-countable subspaces cofinal among compact sets suffices. -/
theorem CountableKNetwork.of_stages (A : ℕ → Set X)
    (ha : ∀ n, SecondCountableTopology (A n))
    (hb : ∀ K : Set X, IsCompact K → ∃ n, K ⊆ A n) : CountableKNetwork X := by
  let N := fun n ↦ Set.image (Subtype.val : A n → X) '' countableBasis (A n)
  have hc (n : ℕ) : (N n).Countable := (countable_countableBasis _).image _
  refine ⟨⟨_, countable_iUnion hc, fun K hK U ho hKU ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := hb K hK
  let f : A n → X := Subtype.val
  have he : f '' (f ⁻¹' K) = K := image_preimage_eq_of_subset (by simpa [f] using hn)
  have hk : IsCompact (f ⁻¹' K) := IsEmbedding.subtypeVal.isCompact_iff.mpr (by rwa [he])
  obtain ⟨F, hf, hfin, hcover, hsub⟩ :=
    IsKNetwork.of_basis (isBasis_countableBasis (A n)) _ hk _
      (ho.preimage continuous_subtypeVal) (preimage_mono hKU)
  refine ⟨_, (image_mono hf).trans (subset_iUnion N n), hfin.image (Set.image f), ?_⟩
  rw [← image_sUnion]
  exact ⟨he ▸ image_mono hcover, image_subset_iff.mpr hsub⟩

/-- Compact subsets of the sequential fan lie in compact countable finite-spine subfans. -/
theorem SequentialFan.countableKNetwork : CountableKNetwork SequentialFan := by
  refine .of_stages initialSpines (fun n ↦ ?_) fun _ ↦ exists_spine_bound_of_isCompact
  have : CompactSpace (initialSpines n) := isCompact_iff_compactSpace.mp (isCompact_initialSpines n)
  exact secondCountableTopology_of_countable_of_locallyCompact_of_t2

namespace WeakHilbert

/-- Norm balls exhaust the weak Hilbert space and carry the topology of their coordinates. -/
theorem countableKNetwork : CountableKNetwork Space := by
  refine .of_stages (fun n ↦ ball n) (fun n ↦ ?_) fun K hk ↦ ?_
  · have : CompactSpace (ball n) := isCompact_iff_compactSpace.mp (isCompact_ball n)
    have hc : Continuous coordinates := by
      apply continuous_pi
      intro i
      exact LinearMap.IsWeak.continuous_eval (WeakSpace.pairing ℝ H)
        (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 i)
    have hi : Function.Injective coordinates :=
      fun _ _ h ↦ (toWeakSpace ℝ H).symm.injective (Subtype.ext h)
    exact ((hc.comp (continuous_subtypeVal (p := fun x ↦ x ∈ ball n))).isClosedEmbedding
      (hi.comp Subtype.val_injective)).isEmbedding.secondCountableTopology
  · obtain ⟨C, hc⟩ := norm_bounded_of_isCompact hk
    obtain ⟨n, hn⟩ := exists_nat_gt C
    exact ⟨n, fun x hx ↦ (hc x hx).trans hn.le⟩

end WeakHilbert

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.OpenNatExtension
section _Consolidated_011

/-!
# Extending a space by an upward-closed tail `ℕ`

Given any topological space `B`, `TopologyByExample.OpenNatExtension B` equips the disjoint union
`B ⊕ ℕ` with the topology in which `U` is open if and only if:

* `Sum.inl ⁻¹' U` is open in `B`,
* `Sum.inr ⁻¹' U` is downward closed in `ℕ` (`m ≤ n → inr n ∈ U → inr m ∈ U`), and
* whenever `U` meets `range Sum.inr`, it contains all of `range Sum.inl`.

Equivalently, the open sets are the open subsets of `B`, the sets `B ⊔ {k | k ≤ n}` (`n : ℕ`), and
the whole space.

This functor turns `B` into a non-T₁, ultraconnected (hence normal, strongly connected, and path
connected), non-biconnected, non-countably-metacompact space while preserving and reflecting `T₀`,
complete normality, local connectedness, local path connectedness, and scatteredness, preserving
arc connectedness (for nontrivial `B`), reflecting local arc connectedness, and refuting arc
connectedness whenever `B` admits a continuous map with countable fibres into a totally
path-disconnected space.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace unitInterval
open scoped Cardinal

universe u

namespace TopologyByExample

/-- Extending a topological space `B` by an open embedding into `B ⊕ ℕ` with a downward-closed
open tail on `ℕ`. -/
def OpenNatExtension (B : Type u) : Type u := B ⊕ ℕ

namespace OpenNatExtension

variable {B : Type u}

/-- Inclusion of `B` into `OpenNatExtension B`. -/
def inl (b : B) : OpenNatExtension B := Sum.inl b

/-- Inclusion of `ℕ` into `OpenNatExtension B`. -/
def inr (n : ℕ) : OpenNatExtension B := Sum.inr n

/-- `inl` is injective. -/
theorem inl_injective : Function.Injective (inl : B → OpenNatExtension B) := Sum.inl_injective

/-- `inr` is injective. -/
theorem inr_injective : Function.Injective (inr : ℕ → OpenNatExtension B) := Sum.inr_injective

/-- Images of `inl` and `inr` are disjoint. -/
theorem inl_ne_inr (b : B) (n : ℕ) : inl b ≠ inr n := Sum.inl_ne_inr

/-- `OpenNatExtension B` is always nonempty. -/
instance nonempty : Nonempty (OpenNatExtension B) := ⟨inr 0⟩

/-- `OpenNatExtension B` is always nontrivial. -/
instance nontrivial : Nontrivial (OpenNatExtension B) :=
  ⟨⟨inr 0, inr 1, fun h ↦ by cases inr_injective h⟩⟩

variable [TopologicalSpace B]

/-- Open-set predicate defining the topology on `OpenNatExtension B`. -/
def IsOpenSet (U : Set (OpenNatExtension B)) : Prop :=
  IsOpen (inl ⁻¹' U) ∧
  (∀ n m : ℕ, m ≤ n → inr n ∈ U → inr m ∈ U) ∧
  ((∃ n : ℕ, inr n ∈ U) → ∀ b : B, inl b ∈ U)

instance instTopologicalSpace : TopologicalSpace (OpenNatExtension B) where
  IsOpen := IsOpenSet
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ _ ↦ trivial, fun _ _ ↦ trivial⟩
  isOpen_inter U V hU hV :=
    ⟨hU.1.inter hV.1,
      fun n m hmn ⟨hnU, hnV⟩ ↦ ⟨hU.2.1 n m hmn hnU, hV.2.1 n m hmn hnV⟩,
      fun ⟨n, hnU, hnV⟩ b ↦ ⟨hU.2.2 ⟨n, hnU⟩ b, hV.2.2 ⟨n, hnV⟩ b⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun n m hmn hn ↦ ?_, fun ⟨n, hn⟩ b ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hU, hnU⟩ := mem_sUnion.1 hn
      exact mem_sUnion.2 ⟨U, hU, (hS U hU).2.1 n m hmn hnU⟩
    · obtain ⟨U, hU, hnU⟩ := mem_sUnion.1 hn
      exact mem_sUnion.2 ⟨U, hU, (hS U hU).2.2 ⟨n, hnU⟩ b⟩

/-- Characterisation of open sets in `OpenNatExtension B`. -/
theorem isOpen_iff {U : Set (OpenNatExtension B)} : IsOpen U ↔ IsOpenSet U := Iff.rfl

/-- Canonical basic open set `B ⊔ {k | k ≤ n}` in `OpenNatExtension B`. -/
def upTo (n : ℕ) : Set (OpenNatExtension B) :=
  { z | match z with
    | Sum.inl _ => True
    | Sum.inr k => k ≤ n }

/-- Every basic set `upTo n` is open. -/
theorem isOpen_upTo (n : ℕ) : IsOpen (upTo (B := B) n) :=
  ⟨isOpen_univ, fun _ _ hmk hkn ↦ hmk.trans hkn, fun _ _ ↦ trivial⟩

/-- `inl : B → OpenNatExtension B` is continuous. -/
theorem continuous_inl : Continuous (inl : B → OpenNatExtension B) :=
  continuous_def.2 fun _ hU ↦ hU.1

/-- `inl : B → OpenNatExtension B` is an open embedding. -/
theorem isOpenEmbedding_inl : IsOpenEmbedding (inl : B → OpenNatExtension B) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_inl inl_injective
    fun U hU ↦ ?_
  refine ⟨?_, fun n _ _ hn ↦ ?_, fun ⟨n, hn⟩ ↦ ?_⟩
  · rwa [preimage_image_eq U inl_injective]
  · obtain ⟨b, _, hbn⟩ := hn
    exact (inl_ne_inr b n hbn).elim
  · obtain ⟨b, _, hbn⟩ := hn
    exact (inl_ne_inr b n hbn).elim

/-- Every `inr n` is in the closure of `{inl b}`. -/
theorem specializes_inl_inr (b : B) (n : ℕ) :
    (inl b : OpenNatExtension B) ⤳ inr n := by
  rw [specializes_iff_forall_open]
  intro U hU hn
  exact hU.2.2 ⟨n, hn⟩ b

/-- If `m ≤ n`, then `inr n` is in the closure of `{inr m}`. -/
theorem specializes_inr_inr {m n : ℕ} (hmn : m ≤ n) :
    (inr m : OpenNatExtension B) ⤳ inr n := by
  rw [specializes_iff_forall_open]
  intro U hU hn
  exact hU.2.1 n m hmn hn

/-- `OpenNatExtension B` is `T₀` if and only if `B` is `T₀`. -/
theorem t0Space_iff : T0Space (OpenNatExtension B) ↔ T0Space B := by
  refine ⟨fun _ ↦ isOpenEmbedding_inl.isEmbedding.t0Space, fun _ ↦ ⟨fun z₁ z₂ hin ↦ ?_⟩⟩
  rcases z₁ with b₁ | m <;> rcases z₂ with b₂ | n
  · have hb : Inseparable b₁ b₂ :=
      (isOpenEmbedding_inl.isEmbedding.isInducing.inseparable_iff).1 hin
    exact congrArg inl hb.eq
  · exfalso
    have hmem : inr n ∈ range (inl : B → OpenNatExtension B) :=
      (hin.mem_open_iff isOpenEmbedding_inl.isOpen_range).1 ⟨b₁, rfl⟩
    obtain ⟨b, hb⟩ := hmem
    exact inl_ne_inr b n hb
  · exfalso
    have hmem : inr m ∈ range (inl : B → OpenNatExtension B) :=
      (hin.mem_open_iff isOpenEmbedding_inl.isOpen_range).2 ⟨b₂, rfl⟩
    obtain ⟨b, hb⟩ := hmem
    exact inl_ne_inr b m hb
  · have h1 : n ≤ m :=
      (inseparable_iff_forall_isOpen.1 hin (upTo m) (isOpen_upTo m)).1 (le_rfl : m ≤ m)
    have h2 : m ≤ n :=
      (inseparable_iff_forall_isOpen.1 hin (upTo n) (isOpen_upTo n)).2 (le_rfl : n ≤ n)
    exact congrArg inr (le_antisymm h2 h1)

/-- `OpenNatExtension B` is `T₀` whenever `B` is `T₀`. -/
instance t0Space [T0Space B] : T0Space (OpenNatExtension B) :=
  t0Space_iff.2 inferInstance

/-- If `B` is not `T₀`, then `OpenNatExtension B` is not `T₀`. -/
theorem not_t0Space_of_not (h : ¬T0Space B) : ¬T0Space (OpenNatExtension B) :=
  fun h' ↦ h (t0Space_iff.1 h')

/-- `OpenNatExtension B` is never `T₁`. -/
theorem not_t1Space : ¬T1Space (OpenNatExtension B) := fun _ ↦ by
  have heq : (inr 0 : OpenNatExtension B) = inr 1 :=
    (specializes_inr_inr (B := B) (Nat.zero_le 1)).eq
  cases inr_injective heq

/-- `OpenNatExtension B` is always ultraconnected (hence normal, strongly connected, and
path connected). -/
instance ultraconnectedSpace : UltraconnectedSpace (OpenNatExtension B) := by
  rw [ultraconnectedSpace_iff_exists_specializes]
  intro z₁ z₂
  rcases z₁ with b₁ | m <;> rcases z₂ with b₂ | n
  · exact ⟨inr 0, specializes_inl_inr b₁ 0, specializes_inl_inr b₂ 0⟩
  · exact ⟨inr n, specializes_inl_inr b₁ n, specializes_rfl⟩
  · exact ⟨inr m, specializes_rfl, specializes_inl_inr b₂ m⟩
  · exact ⟨inr (max m n), specializes_inr_inr (le_max_left _ _),
      specializes_inr_inr (le_max_right _ _)⟩

/-- `OpenNatExtension B` is always connected. -/
instance connectedSpace : ConnectedSpace (OpenNatExtension B) where
  isPreconnected_univ :=
    (inferInstance : PreconnectedSpace (OpenNatExtension B)).isPreconnected_univ
  toNonempty := inferInstance

/-- `OpenNatExtension B` is always path connected. -/
instance pathConnectedSpace : PathConnectedSpace (OpenNatExtension B) :=
  PathPreconnectedSpace.pathConnectedSpace

/-- `OpenNatExtension B` is completely normal if and only if `B` is completely normal. -/
theorem completelyNormalSpace_iff :
    CompletelyNormalSpace (OpenNatExtension B) ↔ CompletelyNormalSpace B := by
  refine ⟨fun _ ↦ isOpenEmbedding_inl.isInducing.completelyNormalSpace,
    fun _ ↦ ⟨fun A C hAC hCA ↦ separatedNhds_iff_disjoint.1 ?_⟩⟩
  rcases A.eq_empty_or_nonempty with rfl | ⟨a, haA⟩
  · exact ⟨∅, univ, isOpen_empty, isOpen_univ, Subset.rfl, subset_univ _, empty_disjoint univ⟩
  rcases C.eq_empty_or_nonempty with rfl | ⟨c, hcC⟩
  · exact ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, Subset.rfl, disjoint_empty univ⟩
  have hno_inr : ∀ {S T : Set (OpenNatExtension B)}, Disjoint (closure S) T →
      Disjoint S (closure T) → S.Nonempty → ∀ n : ℕ, inr n ∉ T := by
    intro S T hST hTS ⟨s, hsS⟩ n hnT
    rcases s with b | m
    · exact disjoint_left.1 hST
        (closure_mono (singleton_subset_iff.2 hsS) (specializes_inl_inr b n).mem_closure) hnT
    · rcases le_total m n with hmn | hnm
      · exact disjoint_left.1 hST
          (closure_mono (singleton_subset_iff.2 hsS) (specializes_inr_inr hmn).mem_closure) hnT
      · exact disjoint_left.1 hTS hsS
          (closure_mono (singleton_subset_iff.2 hnT) (specializes_inr_inr hnm).mem_closure)
  have hA_sub : A ⊆ range inl := fun z hz ↦ by
    rcases z with b | n
    · exact ⟨b, rfl⟩
    · exact (hno_inr hCA.symm hAC.symm ⟨c, hcC⟩ n hz).elim
  have hC_sub : C ⊆ range inl := fun z hz ↦ by
    rcases z with b | n
    · exact ⟨b, rfl⟩
    · exact (hno_inr hAC hCA ⟨a, haA⟩ n hz).elim
  have h1 : Disjoint (closure (inl ⁻¹' A)) (inl ⁻¹' C) :=
    (hAC.preimage inl).mono_left (continuous_inl.closure_preimage_subset A)
  have h2 : Disjoint (inl ⁻¹' A) (closure (inl ⁻¹' C)) :=
    (hCA.preimage inl).mono_right (continuous_inl.closure_preimage_subset C)
  obtain ⟨U, V, hU, hV, hAU, hCV, hUV⟩ := separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
  refine ⟨inl '' U, inl '' V,
    isOpenEmbedding_inl.isOpenMap U hU, isOpenEmbedding_inl.isOpenMap V hV,
    fun z hz ↦ ?_, fun z hz ↦ ?_, disjoint_image_of_injective inl_injective hUV⟩
  · obtain ⟨b, rfl⟩ := hA_sub hz
    exact ⟨b, hAU hz, rfl⟩
  · obtain ⟨b, rfl⟩ := hC_sub hz
    exact ⟨b, hCV hz, rfl⟩

/-- `OpenNatExtension B` is completely normal whenever `B` is. -/
instance completelyNormalSpace [CompletelyNormalSpace B] :
    CompletelyNormalSpace (OpenNatExtension B) :=
  completelyNormalSpace_iff.2 inferInstance

/-- `OpenNatExtension B` is never countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace (OpenNatExtension B) := by
  classical
  intro hCM
  let U : Set (Set (OpenNatExtension B)) := range (upTo : ℕ → Set (OpenNatExtension B))
  have hUc : U.Countable := countable_range _
  have hUo : ∀ u ∈ U, IsOpen u := by
    rintro _ ⟨n, rfl⟩
    exact isOpen_upTo n
  have hUcov : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    rcases z with b | n
    · exact mem_sUnion.2 ⟨upTo 0, ⟨0, rfl⟩, trivial⟩
    · exact mem_sUnion.2 ⟨upTo n, ⟨n, rfl⟩, (le_rfl : n ≤ n)⟩
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := hCM.pointFinite_refinement U hUc hUo hUcov
  have hbound : ∀ v : V, ∃ n : ℕ, (v : Set (OpenNatExtension B)) ⊆ upTo n := fun v ↦ by
    obtain ⟨_, ⟨n, rfl⟩, hvn⟩ := hVref v v.property
    exact ⟨n, hvn⟩
  choose nOf hnOf using hbound
  let F : Set V := { v : V | inr 0 ∈ (v : Set (OpenNatExtension B)) }
  have hF_fin : F.Finite := hVpf (inr 0)
  let M : ℕ := hF_fin.toFinset.sup nOf + 1
  obtain ⟨v₀, hv₀, hmemM⟩ := mem_sUnion.1 (hVcov ▸ mem_univ (inr M) : inr M ∈ ⋃₀ V)
  have hmem0 : inr 0 ∈ v₀ := (hVo v₀ hv₀).2.1 M 0 (Nat.zero_le M) hmemM
  have hv₀F : (⟨v₀, hv₀⟩ : V) ∈ hF_fin.toFinset := hF_fin.mem_toFinset.2 hmem0
  have hle : nOf ⟨v₀, hv₀⟩ ≤ hF_fin.toFinset.sup nOf := Finset.le_sup hv₀F
  have hM : M ≤ nOf ⟨v₀, hv₀⟩ := hnOf ⟨v₀, hv₀⟩ hmemM
  omega

/-- `OpenNatExtension B` is never biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace (OpenNatExtension B) := fun _ ↦ by
  let S₁ : Set (OpenNatExtension B) := {inr 0, inr 1}
  let S₂ : Set (OpenNatExtension B) := {inr 2, inr 3}
  have hpc₁ : IsPathConnected S₁ :=
    isPathConnected_iff.2 ⟨⟨inr 0, Or.inl rfl⟩, fun a ha b hb ↦ by
      have h0 : ∀ z ∈ S₁, JoinedIn S₁ (inr 0) z := fun z hz ↦ by
        rcases hz with rfl | rfl
        · exact JoinedIn.refl (Or.inl rfl)
        · exact (specializes_inr_inr (Nat.zero_le 1)).joinedIn (Or.inl rfl) (Or.inr rfl)
      exact (h0 a ha).symm.trans (h0 b hb)⟩
  have hpc₂ : IsPathConnected S₂ :=
    isPathConnected_iff.2 ⟨⟨inr 2, Or.inl rfl⟩, fun a ha b hb ↦ by
      have h2 : ∀ z ∈ S₂, JoinedIn S₂ (inr 2) z := fun z hz ↦ by
        rcases hz with rfl | rfl
        · exact JoinedIn.refl (Or.inl rfl)
        · exact (specializes_inr_inr (by decide : 2 ≤ 3)).joinedIn (Or.inl rfl) (Or.inr rfl)
      exact (h2 a ha).symm.trans (h2 b hb)⟩
  have hdisj : Disjoint S₁ S₂ := by
    rw [disjoint_left]
    rintro _ (rfl | rfl) (h | h) <;> cases inr_injective h
  have hnt₁ : S₁.Nontrivial :=
    ⟨inr 0, Or.inl rfl, inr 1, Or.inr rfl, fun h ↦ by cases inr_injective h⟩
  have hnt₂ : S₂.Nontrivial :=
    ⟨inr 2, Or.inl rfl, inr 3, Or.inr rfl, fun h ↦ by cases inr_injective h⟩
  rcases BiconnectedSpace.subsingleton_or_subsingleton
      hpc₁.isConnected.isPreconnected hpc₂.isConnected.isPreconnected hdisj with hs | hs
  · exact hnt₁.not_subsingleton hs
  · exact hnt₂.not_subsingleton hs

/-- Every basic open set `upTo n` is path connected. -/
theorem isPathConnected_upTo (n : ℕ) : IsPathConnected (upTo (B := B) n) := by
  refine ⟨inr n, (le_rfl : n ≤ n), fun z hz ↦ ?_⟩
  rcases z with b | k
  · exact ((specializes_inl_inr b n).joinedIn (F := upTo n) trivial (le_rfl : n ≤ n)).symm
  · exact ((specializes_inr_inr hz).joinedIn (F := upTo n) hz (le_rfl : n ≤ n)).symm

/-- `OpenNatExtension B` is locally connected if and only if `B` is locally connected. -/
theorem locallyConnectedSpace_iff :
    LocallyConnectedSpace (OpenNatExtension B) ↔ LocallyConnectedSpace B := by
  refine ⟨fun _ ↦ isOpenEmbedding_inl.locallyConnectedSpace, fun _ ↦ ?_⟩
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro z S hS
  obtain ⟨W, hWS, hW, hzW⟩ := mem_nhds_iff.1 hS
  rcases z with b | n
  · obtain ⟨V, hVnhds, hVconn, hVW⟩ :=
      locallyConnectedSpace_iff_connected_subsets.1 ‹_› b (inl ⁻¹' W) (hW.1.mem_nhds hzW)
    refine ⟨inl '' V, ?_, hVconn.image inl continuous_inl.continuousOn, ?_⟩
    · change inl '' V ∈ 𝓝 (inl b)
      rw [← isOpenEmbedding_inl.map_nhds_eq b]
      exact Filter.image_mem_map hVnhds
    · rintro _ ⟨u, hu, rfl⟩
      exact hWS (hVW hu)
  · refine ⟨upTo n, (isOpen_upTo n).mem_nhds (le_rfl : n ≤ n),
      (isPathConnected_upTo n).isConnected.isPreconnected, ?_⟩
    intro w hw
    rcases w with b | k
    · exact hWS (hW.2.2 ⟨n, hzW⟩ b)
    · exact hWS (hW.2.1 n k hw hzW)

/-- `OpenNatExtension B` is locally path connected if and only if `B` is locally path
connected. -/
theorem locallyPathConnectedSpace_iff :
    LocallyPathConnectedSpace (OpenNatExtension B) ↔ LocallyPathConnectedSpace B := by
  refine ⟨fun _ ↦ isOpenEmbedding_inl.locallyPathConnectedSpace, fun _ ↦ ?_⟩
  constructor
  intro z
  rw [hasBasis_self]
  intro S hS
  obtain ⟨W, hWS, hW, hzW⟩ := mem_nhds_iff.1 hS
  rcases z with b | n
  · obtain ⟨V, hVnhds, hVpc, hVW⟩ :=
      (hasBasis_self.1 (LocallyPathConnectedSpace.path_connected_basis b)) (inl ⁻¹' W)
        (hW.1.mem_nhds hzW)
    refine ⟨inl '' V, ?_, hVpc.image continuous_inl, ?_⟩
    · change inl '' V ∈ 𝓝 (inl b)
      rw [← isOpenEmbedding_inl.map_nhds_eq b]
      exact Filter.image_mem_map hVnhds
    · rintro _ ⟨u, hu, rfl⟩
      exact hWS (hVW hu)
  · refine ⟨upTo n, (isOpen_upTo n).mem_nhds (le_rfl : n ≤ n), isPathConnected_upTo n, ?_⟩
    intro w hw
    rcases w with b | k
    · exact hWS (hW.2.2 ⟨n, hzW⟩ b)
    · exact hWS (hW.2.1 n k hw hzW)

/-- If `B` is not locally arc connected, then `OpenNatExtension B` is not locally arc connected. -/
theorem not_locallyInjectivelyPathConnectedSpace_of_not
    (h : ¬LocallyInjectivelyPathConnectedSpace B) :
    ¬LocallyInjectivelyPathConnectedSpace (OpenNatExtension B) := by
  intro h'
  apply h
  refine ⟨fun b U hU hbU ↦ ?_⟩
  obtain ⟨V, hVopen, hbV, hVU, hVarc⟩ :=
    h'.exists_open (inl b) (inl '' U) (isOpenEmbedding_inl.isOpenMap U hU) ⟨b, hbU, rfl⟩
  refine ⟨inl ⁻¹' V, hVopen.preimage continuous_inl, hbV, fun x hx ↦ ?_, ?_⟩
  · obtain ⟨y, hyU, hyx⟩ := hVU hx
    rwa [← inl_injective hyx]
  · refine ⟨fun x y hxy ↦ ?_⟩
    have hne : (⟨inl x.val, x.property⟩ : V) ≠ ⟨inl y.val, y.property⟩ := fun heq ↦
      hxy (Subtype.ext (inl_injective (congrArg Subtype.val heq)))
    obtain ⟨p, hp⟩ :=
      hVarc.exists_injective_path ⟨inl x.val, x.property⟩ ⟨inl y.val, y.property⟩ hne
    have hsub : ∀ t, ∃ u, inl u = (p t).val := fun t ↦ by
      obtain ⟨u, _, hu⟩ := hVU (p t).property
      exact ⟨u, hu⟩
    choose q hq using hsub
    have hq_cont : Continuous q := by
      rw [isOpenEmbedding_inl.isEmbedding.continuous_iff]
      have hcomp : inl ∘ q = fun t ↦ (p t).val := funext hq
      rw [hcomp]
      exact continuous_subtypeVal.comp p.continuous
    have hqV : ∀ t, q t ∈ inl ⁻¹' V := fun t ↦ by
      change inl (q t) ∈ V
      rw [hq t]
      exact (p t).property
    have hq0 : q 0 = x.val :=
      inl_injective ((hq 0).trans (congrArg Subtype.val p.source))
    have hq1 : q 1 = y.val :=
      inl_injective ((hq 1).trans (congrArg Subtype.val p.target))
    refine ⟨{ toFun := fun t ↦ ⟨q t, hqV t⟩
              continuous_toFun := hq_cont.subtype_mk _
              source' := Subtype.ext hq0
              target' := Subtype.ext hq1 },
      fun t₁ t₂ ht ↦ hp (Subtype.ext ((hq t₁).symm.trans
        ((congrArg (fun v : inl ⁻¹' V ↦ inl v.val) ht).trans (hq t₂))))⟩

/-- `OpenNatExtension B` is scattered if and only if `B` is scattered. -/
theorem scatteredSpace_iff : ScatteredSpace (OpenNatExtension B) ↔ ScatteredSpace B := by
  classical
  refine ⟨fun _ ↦ ScatteredSpace.of_injective inl_injective continuous_inl,
    fun hS ↦ ⟨fun S hpp ↦ ?_⟩⟩
  by_contra hne
  obtain ⟨z, hz⟩ := Set.ne_empty_iff_nonempty.1 hne
  by_cases hB : (inl ⁻¹' S).Nonempty
  · obtain ⟨b, hbS, U, hU, hUiso⟩ := ScatteredSpace.exists_isolated hB
    obtain ⟨V, hVU, hV, hbV⟩ := mem_nhds_iff.1 hU
    obtain ⟨w, ⟨hwV, hwS⟩, hwb⟩ := (accPt_iff_nhds.1 (hpp (inl b) hbS)) (inl '' V)
      ((isOpenEmbedding_inl.isOpenMap V hV).mem_nhds ⟨b, hbV, rfl⟩)
    obtain ⟨y, hyV, rfl⟩ := hwV
    exact hwb (congrArg inl (hUiso ⟨hVU hyV, hwS⟩))
  · have hnat : ∃ n : ℕ, inr n ∈ S := by
      rcases z with b | n
      · exact (hB ⟨b, hz⟩).elim
      · exact ⟨n, hz⟩
    let m : ℕ := Nat.find hnat
    have hmS : inr m ∈ S := Nat.find_spec hnat
    obtain ⟨w, ⟨hwU, hwS⟩, hwm⟩ := (accPt_iff_nhds.1 (hpp (inr m) hmS)) (upTo m)
      ((isOpen_upTo m).mem_nhds (le_rfl : m ≤ m))
    rcases w with b | k
    · exact hB ⟨b, hwS⟩
    · have hkm : k ≤ m := hwU
      have hmk : m ≤ k := Nat.find_min' hnat hwS
      exact hwm (congrArg inr (le_antisymm hkm hmk))

/-- `OpenNatExtension B` is scattered whenever `B` is scattered. -/
instance scatteredSpace [ScatteredSpace B] : ScatteredSpace (OpenNatExtension B) :=
  scatteredSpace_iff.2 inferInstance

/-- Helper: injective path from `inl b` to `inr n` when `B` is arc connected and nontrivial. -/
private theorem exists_injective_path_inl_inr [Nontrivial B] [InjectivelyPathConnectedSpace B]
    (b : B) (n : ℕ) :
    ∃ p : Path (inl b) (inr n), Function.Injective p := by
  obtain ⟨b', hbb'⟩ := exists_ne b
  obtain ⟨α, hα⟩ := InjectivelyPathConnectedSpace.exists_injective_path b b' hbb'.symm
  let g : unitInterval → OpenNatExtension B := fun t ↦ if t.val < 1 then inl (α t) else inr n
  have hg_cont : Continuous g := by
    rw [continuous_def]
    intro W hW
    by_cases hmeet : ∃ k : ℕ, inr k ∈ W
    · by_cases hnW : inr n ∈ W
      · have hpre : g ⁻¹' W = univ := by
          ext t
          simp only [mem_preimage, mem_univ, iff_true, g]
          split_ifs
          · exact hW.2.2 hmeet _
          · exact hnW
        rw [hpre]
        exact isOpen_univ
      · have hpre : g ⁻¹' W = { t : unitInterval | t.val < 1 } := by
          ext t
          simp only [mem_preimage, mem_ofPred_eq, g]
          split_ifs with hlt
          · exact ⟨fun _ ↦ hlt, fun _ ↦ hW.2.2 hmeet _⟩
          · exact ⟨fun h ↦ (hnW h).elim, fun h ↦ (hlt h).elim⟩
        rw [hpre]
        exact isOpen_lt continuous_subtypeVal continuous_const
    · push Not at hmeet
      have hpre : g ⁻¹' W = { t : unitInterval | t.val < 1 } ∩ α ⁻¹' (inl ⁻¹' W) := by
        ext t
        simp only [mem_preimage, mem_inter_iff, mem_ofPred_eq, g]
        split_ifs with hlt
        · exact ⟨fun h ↦ ⟨hlt, h⟩, fun ⟨_, h⟩ ↦ h⟩
        · exact ⟨fun h ↦ (hmeet n h).elim, fun ⟨h, _⟩ ↦ (hlt h).elim⟩
      rw [hpre]
      exact (isOpen_lt continuous_subtypeVal continuous_const).inter (hW.1.preimage α.continuous)
  have hg_inj : Function.Injective g := by
    intro t₁ t₂ h
    dsimp only [g] at h
    split_ifs at h with h1 h2 h2
    · exact hα (inl_injective h)
    · exact (inl_ne_inr _ _ h).elim
    · exact (inl_ne_inr _ _ h.symm).elim
    · exact Subtype.ext (le_antisymm (t₁.property.2.trans (le_of_not_gt h2))
        (t₂.property.2.trans (le_of_not_gt h1)))
  refine ⟨{ toFun := g
            continuous_toFun := hg_cont
            source' := by simp [g, α.source]
            target' := by simp [g] }, hg_inj⟩

/-- `OpenNatExtension B` is arc connected whenever `B` is nontrivial and arc connected. -/
instance injectivelyPathConnectedSpace [Nontrivial B] [InjectivelyPathConnectedSpace B] :
    InjectivelyPathConnectedSpace (OpenNatExtension B) := by
  refine ⟨fun z₁ z₂ hne ↦ ?_⟩
  rcases z₁ with b₁ | m <;> rcases z₂ with b₂ | n
  · have hb : b₁ ≠ b₂ := fun h ↦ hne (congrArg inl h)
    obtain ⟨α, hα⟩ := InjectivelyPathConnectedSpace.exists_injective_path b₁ b₂ hb
    exact ⟨α.map continuous_inl, inl_injective.comp hα⟩
  · exact exists_injective_path_inl_inr b₁ n
  · obtain ⟨p, hp⟩ := exists_injective_path_inl_inr b₂ m
    refine ⟨p.symm, fun t₁ t₂ h ↦ ?_⟩
    have h1 := hp h
    exact Subtype.ext (by
      have := congrArg Subtype.val h1
      change 1 - t₁.val = 1 - t₂.val at this
      linarith)
  · have hmn : m ≠ n := fun h ↦ hne (congrArg inr h)
    obtain ⟨b₁, b₂, hb⟩ := exists_pair_ne B
    obtain ⟨α, hα⟩ := InjectivelyPathConnectedSpace.exists_injective_path b₁ b₂ hb
    let g : unitInterval → OpenNatExtension B := fun t ↦
      if t.val = 0 then inr m else if t.val = 1 then inr n else inl (α t)
    have hg_cont : Continuous g := by
      rw [continuous_def]
      intro W hW
      by_cases hmeet : ∃ k : ℕ, inr k ∈ W
      · by_cases hmW : inr m ∈ W <;> by_cases hnW : inr n ∈ W
        · have hpre : g ⁻¹' W = univ := by
            ext t
            simp only [mem_preimage, mem_univ, iff_true, g]
            split_ifs
            · exact hmW
            · exact hnW
            · exact hW.2.2 hmeet _
          rw [hpre]
          exact isOpen_univ
        · have hpre : g ⁻¹' W = { t : unitInterval | t.val < 1 } := by
            ext t
            simp only [mem_preimage, mem_ofPred_eq, g]
            split_ifs with h0 h1
            · exact ⟨fun _ ↦ by linarith, fun _ ↦ hmW⟩
            · exact ⟨fun h ↦ (hnW h).elim, fun h ↦ (h.ne h1).elim⟩
            · exact ⟨fun _ ↦ lt_of_le_of_ne t.property.2 h1, fun _ ↦ hW.2.2 hmeet _⟩
          rw [hpre]
          exact isOpen_lt continuous_subtypeVal continuous_const
        · have hpre : g ⁻¹' W = { t : unitInterval | 0 < t.val } := by
            ext t
            simp only [mem_preimage, mem_ofPred_eq, g]
            split_ifs with h0 h1
            · exact ⟨fun h ↦ (hmW h).elim, fun h ↦ (h.ne' h0).elim⟩
            · exact ⟨fun _ ↦ by linarith, fun _ ↦ hnW⟩
            · exact ⟨fun _ ↦ lt_of_le_of_ne t.property.1 (Ne.symm h0), fun _ ↦ hW.2.2 hmeet _⟩
          rw [hpre]
          exact isOpen_lt continuous_const continuous_subtypeVal
        · have hpre : g ⁻¹' W = { t : unitInterval | 0 < t.val ∧ t.val < 1 } := by
            ext t
            simp only [mem_preimage, mem_ofPred_eq, g]
            split_ifs with h0 h1
            · exact ⟨fun h ↦ (hmW h).elim, fun ⟨h, _⟩ ↦ (h.ne' h0).elim⟩
            · exact ⟨fun h ↦ (hnW h).elim, fun ⟨_, h⟩ ↦ (h.ne h1).elim⟩
            · exact ⟨fun _ ↦ ⟨lt_of_le_of_ne t.property.1 (Ne.symm h0),
                lt_of_le_of_ne t.property.2 h1⟩, fun _ ↦ hW.2.2 hmeet _⟩
          rw [hpre]
          exact (isOpen_lt continuous_const continuous_subtypeVal).inter
            (isOpen_lt continuous_subtypeVal continuous_const)
      · push Not at hmeet
        have hpre : g ⁻¹' W =
            ({ t : unitInterval | 0 < t.val } ∩ { t : unitInterval | t.val < 1 }) ∩
              α ⁻¹' (inl ⁻¹' W) := by
          ext t
          simp only [mem_preimage, mem_inter_iff, mem_ofPred_eq, g]
          split_ifs with h0 h1
          · exact ⟨fun h ↦ (hmeet m h).elim, fun ⟨⟨h, _⟩, _⟩ ↦ (h.ne' h0).elim⟩
          · exact ⟨fun h ↦ (hmeet n h).elim, fun ⟨⟨_, h⟩, _⟩ ↦ (h.ne h1).elim⟩
          · exact ⟨fun h ↦ ⟨⟨lt_of_le_of_ne t.property.1 (Ne.symm h0),
              lt_of_le_of_ne t.property.2 h1⟩, h⟩, fun ⟨_, h⟩ ↦ h⟩
        rw [hpre]
        exact ((isOpen_lt continuous_const continuous_subtypeVal).inter
          (isOpen_lt continuous_subtypeVal continuous_const)).inter (hW.1.preimage α.continuous)
    have hg_inj : Function.Injective g := by
      intro t₁ t₂ h
      dsimp only [g] at h
      split_ifs at h with h10 h20 h21 h11 h20' h21' h20'' h21''
      · exact Subtype.ext (h10.trans h20.symm)
      · exact (hmn (inr_injective h)).elim
      · exact (inl_ne_inr _ _ h.symm).elim
      · exact (hmn (inr_injective h).symm).elim
      · exact Subtype.ext (h11.trans h21'.symm)
      · exact (inl_ne_inr _ _ h.symm).elim
      · exact (inl_ne_inr _ _ h).elim
      · exact (inl_ne_inr _ _ h).elim
      · exact hα (inl_injective h)
    exact ⟨{ toFun := g
             continuous_toFun := hg_cont
             source' := by simp [g]; rfl
             target' := by simp [g]; rfl }, hg_inj⟩

/-- If `B` admits a continuous map with countable fibres into a totally path-disconnected space,
then `OpenNatExtension B` is not arc connected. -/
theorem not_injectivelyPathConnectedSpace_of_tpd_map {T : Type*} [TopologicalSpace T]
    [TotallyPathDisconnectedSpace T] (f : B → T) (hf : Continuous f)
    (hcnt : ∀ t : T, (f ⁻¹' {t}).Countable) :
    ¬InjectivelyPathConnectedSpace (OpenNatExtension B) := by
  intro hArc
  obtain ⟨γ, hγ⟩ := hArc.exists_injective_path (inr 0) (inr 1) (fun h ↦ by cases inr_injective h)
  let W : Set unitInterval := γ ⁻¹' range (inl : B → OpenNatExtension B)
  have hWopen : IsOpen W := isOpenEmbedding_inl.isOpen_range.preimage γ.continuous
  have hWcompl_cnt : Wᶜ.Countable := by
    have hsub : Wᶜ ⊆ γ ⁻¹' range (inr : ℕ → OpenNatExtension B) := by
      intro t ht
      change γ t ∉ range inl at ht
      rcases h : γ t with b | k
      · exact (ht ⟨b, h.symm⟩).elim
      · exact ⟨k, h.symm⟩
    exact ((countable_range inr).preimage hγ).mono hsub
  have hWne : W.Nonempty := by
    by_contra hWe
    rw [not_nonempty_iff_eq_empty] at hWe
    have huniv_cnt : (univ : Set unitInterval).Countable := by
      simpa [hWe] using hWcompl_cnt
    have hcard : #unitInterval ≤ ℵ₀ := by
      rw [← Cardinal.mk_univ, Cardinal.le_aleph0_iff_set_countable]
      exact huniv_cnt
    rw [Cardinal.mk_unitInterval] at hcard
    exact not_le_of_gt Cardinal.aleph0_lt_continuum hcard
  obtain ⟨t₀, ht₀⟩ := hWne
  obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hWopen t₀ ht₀
  have hex : ∃ a b : ℝ, 0 ≤ a ∧ a < b ∧ b ≤ 1 ∧
      ∀ t : unitInterval, a ≤ t.val ∧ t.val ≤ b → t ∈ W := by
    by_cases h1 : t₀.val < 1
    · refine ⟨t₀.val, min 1 (t₀.val + ε / 2), t₀.property.1,
        lt_min h1 (by linarith), min_le_left _ _, fun t ht ↦ hball ?_⟩
      change |t.val - t₀.val| < ε
      rw [abs_lt]
      have htb : t.val ≤ t₀.val + ε / 2 := ht.2.trans (min_le_right _ _)
      constructor <;> linarith [ht.1]
    · have ht01 : t₀.val = 1 := le_antisymm t₀.property.2 (le_of_not_gt h1)
      refine ⟨max 0 (1 - ε / 2), 1, le_max_left _ _,
        max_lt zero_lt_one (by linarith), le_rfl, fun t ht ↦ hball ?_⟩
      change |t.val - t₀.val| < ε
      rw [ht01, abs_lt]
      have hta : 1 - ε / 2 ≤ t.val := (le_max_right _ _).trans ht.1
      constructor <;> linarith [ht.2]
  obtain ⟨a, b, ha0, hab, hb1, hIccW⟩ := hex
  let seg : unitInterval → unitInterval := fun s ↦
    ⟨a + s.val * (b - a),
      by nlinarith [s.property.1, s.property.2],
      by nlinarith [s.property.1, s.property.2]⟩
  have hseg_cont : Continuous seg :=
    (continuous_const.add (continuous_subtypeVal.mul continuous_const)).subtype_mk _
  have hseg_inj : Function.Injective seg := fun s₁ s₂ h ↦ by
    have hval : a + s₁.val * (b - a) = a + s₂.val * (b - a) := congrArg Subtype.val h
    have hmul : (s₁.val - s₂.val) * (b - a) = 0 := by linarith
    rcases mul_eq_zero.1 hmul with hs | hba
    · exact Subtype.ext (by linarith)
    · linarith
  have hseg_mem : ∀ s : unitInterval, ∃ u : B, inl u = γ (seg s) := fun s ↦
    hIccW (seg s) ⟨by dsimp only [seg]; nlinarith [s.property.1],
      by dsimp only [seg]; nlinarith [s.property.2]⟩
  choose g hg using hseg_mem
  have hg_cont : Continuous g := by
    rw [isOpenEmbedding_inl.isEmbedding.continuous_iff]
    have hcomp : inl ∘ g = fun s ↦ γ (seg s) := funext hg
    rw [hcomp]
    exact γ.continuous.comp hseg_cont
  have hg_inj : Function.Injective g := fun s₁ s₂ h ↦
    hseg_inj (hγ ((hg s₁).symm.trans ((congrArg inl h).trans (hg s₂))))
  have hconst : ∀ s : unitInterval, f (g s) = f (g 0) := fun s ↦ by
    let p : Path (f (g 0)) (f (g s)) :=
      { toFun := fun u ↦ f (g ⟨u.val * s.val,
          mul_nonneg u.property.1 s.property.1,
          by nlinarith [u.property.1, u.property.2, s.property.1, s.property.2]⟩)
        continuous_toFun := hf.comp (hg_cont.comp
          ((continuous_subtypeVal.mul continuous_const).subtype_mk _))
        source' := by
          have h0 : (⟨(0 : unitInterval).val * s.val,
              mul_nonneg (0 : unitInterval).property.1 s.property.1,
              by nlinarith [(0 : unitInterval).property.1, (0 : unitInterval).property.2,
                s.property.1, s.property.2]⟩ : unitInterval) = 0 := Subtype.ext (by simp)
          exact congrArg (fun x ↦ f (g x)) h0
        target' := by
          have h1 : (⟨(1 : unitInterval).val * s.val,
              mul_nonneg (1 : unitInterval).property.1 s.property.1,
              by nlinarith [(1 : unitInterval).property.1, (1 : unitInterval).property.2,
                s.property.1, s.property.2]⟩ : unitInterval) = s := Subtype.ext (by simp)
          exact congrArg (fun x ↦ f (g x)) h1 }
    exact (TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨p⟩).symm
  have hsub : range g ⊆ f ⁻¹' {f (g 0)} := by
    rintro _ ⟨s, rfl⟩
    exact hconst s
  have hcnt_range : (range g).Countable := (hcnt (f (g 0))).mono hsub
  have huniv_cnt : (univ : Set unitInterval).Countable := by
    have : univ = g ⁻¹' range g := by ext s; simp
    rw [this]
    exact hcnt_range.preimage hg_inj
  have hcard : #unitInterval ≤ ℵ₀ := by
    rw [← Cardinal.mk_univ, Cardinal.le_aleph0_iff_set_countable]
    exact huniv_cnt
  rw [Cardinal.mk_unitInterval] at hcard
  exact not_le_of_gt Cardinal.aleph0_lt_continuum hcard

end OpenNatExtension

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.PLimitClosure
section _Consolidated_012

/-!
# A large anticompact countably compact space

Fix a free ultrafilter `p` on `ℕ` and a set `D` of cardinality `2 ^ 2 ^ 𝔠`. Close the principal
ultrafilters of `βD` under `p`-limits of sequences. The `p`-limit of a sequence is a cluster
point of it, so the closure `S` is countably compact, and it has more than `2 ^ 𝔠` points.

Every point of `S` contains a countable subset of `D`. If a point contains a countable set `B`,
then it is the value of a term all of whose leaves lie in `B`: the `p`-limit only depends on the
terms of the sequence on a `p`-large set of indices, and the other terms may be replaced by a
fixed point of `B`. Hence at most `𝔠` points of `S` contain `B`. An infinite compact subset of
`S` would contain a countable infinite set, which lies in the closed slice of points containing
one countable set `B`, giving an infinite compact subset of `βD` with at most `𝔠` points; but
such sets have at least `2 ^ 𝔠` points. So every compact subset of `S` is finite.

This settles TBE-OP-10513 positively.

The declarations are in the namespace `TopologyByExample.PLimitClosure`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function Cardinal

namespace TopologyByExample.PLimitClosure

variable {D : Type}

/-- The limit of a sequence of ultrafilters along the free ultrafilter `hyperfilter ℕ`. -/
noncomputable def plim (s : ℕ → Ultrafilter D) : Ultrafilter D := (hyperfilter ℕ).bind s

/-- Membership in a `p`-limit. -/
theorem mem_plim {s : ℕ → Ultrafilter D} {A : Set D} :
    A ∈ plim s ↔ {n | A ∈ s n} ∈ hyperfilter ℕ :=
  Filter.mem_bind'

/-- The `p`-limit only depends on a `p`-large set of terms. -/
theorem plim_congr {s s' : ℕ → Ultrafilter D} (h : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), s n = s' n) :
    plim s = plim s' := by
  ext A
  rw [mem_plim, mem_plim]
  exact Filter.eventually_congr (h.mono fun n hn ↦ by rw [hn])

/-- The `p`-limit of a sequence is a cluster point of it. -/
theorem mapClusterPt_plim (s : ℕ → Ultrafilter D) : MapClusterPt (plim s) atTop s := by
  rw [mapClusterPt_iff_frequently]
  intro U hU
  obtain ⟨_, ⟨A, rfl⟩, hA, hAU⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hU
  have h : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), A ∈ s n := mem_plim.mp hA
  refine (h.frequently.filter_mono ?_).mono fun n hn ↦ hAU hn
  rw [← Nat.cofinite_eq_atTop]
  exact hyperfilter_le_cofinite

/-- Well-founded terms with leaves in `L`, built by the countable operation of `p`-limits. -/
inductive Term (L : Type) : Type
  /-- A leaf. -/
  | base (l : L) : Term L
  /-- The `p`-limit of a sequence of terms. -/
  | lim (s : ℕ → Term L) : Term L

/-- The value of a term in `βD`, given the values of the leaves. -/
noncomputable def Term.eval {L : Type} (f : L → D) : Term L → Ultrafilter D
  | .base l => pure (f l)
  | .lim s => plim fun n ↦ (s n).eval f

/-- The labelled tree of a term. -/
def Term.code {L : Type} : Term L → List ℕ → Option (Option L)
  | .base l, [] => some (some l)
  | .base _, _ :: _ => none
  | .lim _, [] => some none
  | .lim s, n :: l => (s n).code l

/-- A term is determined by its labelled tree. -/
theorem Term.code_injective {L : Type} : Injective (Term.code (L := L)) := by
  intro t
  induction t with
  | base b =>
    intro t' h
    cases t' with
    | base b' => have := congrFun h []; simp_all [Term.code]
    | lim s' => have := congrFun h []; simp [Term.code] at this
  | lim s ih =>
    intro t' h
    cases t' with
    | base b' => have := congrFun h []; simp [Term.code] at this
    | lim s' =>
      congr 1
      funext n
      exact ih n (funext fun l ↦ congrFun h (n :: l))

/-- There are at most `𝔠` terms with leaves in a countable type. -/
theorem Term.mk_le {L : Type} [Countable L] : #(Term L) ≤ 𝔠 := by
  refine (mk_le_of_injective Term.code_injective).trans ?_
  rw [← power_def, mk_list_eq_aleph0, ← aleph0_power_aleph0]
  exact power_le_power_right mk_le_aleph0

/-- Every term contains a countable subset of `D`. -/
theorem exists_support (t : Term D) : ∃ A : Set D, A.Countable ∧ A ∈ t.eval id := by
  induction t with
  | base d => exact ⟨{d}, countable_singleton d, Ultrafilter.mem_pure.mpr rfl⟩
  | lim s ih =>
    choose A hA hAs using ih
    refine ⟨⋃ n, A n, countable_iUnion hA, mem_plim.mpr (univ_mem' fun n ↦ ?_)⟩
    exact mem_of_superset (hAs n) (subset_iUnion A n)

/-- A term whose value contains `B` has the same value as a term with leaves in `B`. -/
theorem exists_term_of_mem (B : Set D) (b : D) (hb : b ∈ B) (t : Term D) (h : B ∈ t.eval id) :
    ∃ t' : Term B, t'.eval Subtype.val = t.eval id := by
  classical
  induction t with
  | base d => exact ⟨.base ⟨d, Ultrafilter.mem_pure.mp h⟩, rfl⟩
  | lim s ih =>
    let s' : ℕ → Term B := fun n ↦
      if hn : B ∈ (s n).eval id then (ih n hn).choose else .base ⟨b, hb⟩
    refine ⟨.lim s', plim_congr ?_⟩
    filter_upwards [mem_plim.mp h] with n hn
    simp only [s', hn, ↓reduceDIte]
    exact (ih n hn).choose_spec

/-- The index set, of cardinality `2 ^ 2 ^ 𝔠`. -/
abbrev Big : Type := Set (Set (Set ℕ))

/-- The closure of the principal ultrafilters on `Big` under `p`-limits. -/
abbrev Space : Type := range (Term.eval (D := Big) id)

/-- The closure is countably compact. -/
theorem countablyCompactSpace : CountablyCompactSpace Space := by
  refine isCountablyCompact_univ_iff.1 (isCountablyCompact_iff_seq_clusterPt.2 fun x _ ↦ ?_)
  choose τ hτ using fun n ↦ (x n).property
  refine ⟨⟨(Term.lim τ).eval id, mem_range_self _⟩, mem_univ _, ?_⟩
  refine Topology.IsInducing.subtypeVal.mapClusterPt_iff.1 ?_
  have : (Subtype.val ∘ x) = fun n ↦ (τ n).eval id := funext fun n ↦ (hτ n).symm
  change MapClusterPt (plim fun n ↦ (τ n).eval id) atTop (Subtype.val ∘ x)
  rw [this]
  exact mapClusterPt_plim _

/-- The closure has more than `2 ^ 𝔠` points. -/
theorem not_mk_space_le : ¬ #Space ≤ 2 ^ 𝔠 := by
  intro h
  have hinj : Injective fun d : Big ↦ (⟨(Term.base d).eval id, mem_range_self _⟩ : Space) :=
    fun d d' hd ↦ Ultrafilter.pure_injective (congrArg Subtype.val hd)
  have h1 := (mk_le_of_injective hinj).trans h
  have h2 : #Big = (2 : Cardinal) ^ (2 : Cardinal) ^ 𝔠 := by simp
  rw [h2] at h1
  exact (cantor (2 ^ 𝔠)).not_ge h1

/-- Every compact subset of the closure is finite. -/
theorem anticompactSpace : AnticompactSpace Space := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  obtain ⟨E, hEK, hEinf, hEc⟩ : ∃ E ⊆ K, E.Infinite ∧ E.Countable := by
    let e := Set.Infinite.natEmbedding K hinf
    obtain ⟨f, hf⟩ : ∃ f : ℕ → K, Injective f := ⟨e, e.injective⟩
    refine ⟨range (Subtype.val ∘ f), range_subset_iff.mpr fun n ↦ (f n).property,
      infinite_range_of_injective (Subtype.val_injective.comp hf), countable_range _⟩
  have hsupp : ∀ p : Space, ∃ A : Set Big, A.Countable ∧ A ∈ p.val := fun p ↦ by
    obtain ⟨t, ht⟩ := p.property
    rw [← ht]
    exact exists_support t
  choose A hA hAp using hsupp
  let B : Set Big := ⋃ p ∈ E, A p
  have hB : B.Countable := hEc.biUnion fun p _ ↦ hA p
  obtain ⟨p₀, hp₀⟩ := hEinf.nonempty
  obtain ⟨b, hb⟩ := (p₀.val).nonempty_of_mem (hAp p₀)
  have hbB : b ∈ B := mem_biUnion hp₀ hb
  let F : Set Space := {q | B ∈ q.val}
  have hFc : IsClosed F := (ultrafilter_isClosed_basic B).preimage continuous_subtypeVal
  have hEF : E ⊆ F := fun p hp ↦ mem_of_superset (hAp p) (subset_biUnion_of_mem hp)
  have hKF : IsCompact (K ∩ F) := hK.inter_right hFc
  have hKFinf : (K ∩ F).Infinite := hEinf.mono fun p hp ↦ ⟨hEK hp, hEF hp⟩
  have himg : IsCompact (Subtype.val '' (K ∩ F) : Set (Ultrafilter Big)) :=
    hKF.image continuous_subtypeVal
  have h1 := CountableSupportCoarse.mk_ultrafilter_le_of_isCompact himg
    (hKFinf.image Subtype.val_injective.injOn)
  have hsub : (Subtype.val '' (K ∩ F) : Set (Ultrafilter Big)) ⊆
      range (Term.eval (L := B) Subtype.val) := by
    rintro _ ⟨q, ⟨_, hqF⟩, rfl⟩
    obtain ⟨t, ht⟩ := q.property
    obtain ⟨t', ht'⟩ := exists_term_of_mem B b hbB t (by rw [ht]; exact hqF)
    exact ⟨t', ht'.trans ht⟩
  have : Countable B := hB.to_subtype
  have h2 := (mk_le_mk_of_subset hsub).trans (mk_range_le.trans Term.mk_le)
  have h3 := h1.trans h2
  rw [UltrafilterCardinalities.stoneCech] at h3
  exact (cantor 𝔠).not_ge h3

end TopologyByExample.PLimitClosure

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.PSpaceAnticompact
section _Consolidated_013

/-!
# P-spaces without nontrivial convergent sequences are anticompact

We prove that every P-space without nontrivial convergent sequences is anticompact (every compact
subset is finite), and hence both coherent and well-filtered.

The argument requires no separation axiom: if `K` is an infinite compact set and `y : ℕ → K` is an
injective sequence, then each tail union `C n = ⋃ k ≥ n, closure {y k}` is closed because countable
unions of closed sets are closed in a P-space; any point `z ∈ ⋂ n, C n` lies in `closure {y (k j)}`
for a strictly increasing subsequence `k`, giving an injective sequence converging to `z`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every P-space without nontrivial convergent sequences is anticompact: every compact subset is
finite. -/
theorem anticompactSpace_of_pSpace_of_not_hasNontrivialConvergentSequence
    [PSpace X] (hno : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  have : Infinite K := Set.infinite_coe_iff.2 hinf
  let y : ℕ ↪ K := Infinite.natEmbedding K
  have hy_inj : Function.Injective y := y.injective
  let C : ℕ → Set X := fun n ↦ ⋃ k : {k : ℕ // n ≤ k}, closure ({(y k.val).val} : Set X)
  have hC_closed : ∀ n, IsClosed (C n) := fun n ↦ by
    rw [← isOpen_compl_iff]
    have heq : (C n)ᶜ = ⋂ k : {k : ℕ // n ≤ k}, (closure ({(y k.val).val} : Set X))ᶜ := by
      ext z; simp [C]
    rw [heq]
    exact PSpace.isOpen_iInter _ fun _ ↦ isClosed_closure.isOpen_compl
  have hC_anti : ∀ {m n : ℕ}, m ≤ n → C n ⊆ C m := by
    intro m n hmn z hz
    obtain ⟨⟨k, hk⟩, hzk⟩ := mem_iUnion.1 hz
    exact mem_iUnion.2 ⟨⟨k, hmn.trans hk⟩, hzk⟩
  have hInter_empty : (⋂ n : ℕ, C n) = ∅ := by
    ext z
    simp only [mem_iInter, mem_empty_iff_false, iff_false]
    intro hz
    have hstep : ∀ n : ℕ, ∃ k : ℕ, n ≤ k ∧ z ∈ closure ({(y k).val} : Set X) := fun n ↦ by
      obtain ⟨⟨k, hk⟩, hzk⟩ := mem_iUnion.1 (hz n)
      exact ⟨k, hk, hzk⟩
    let k : ℕ → ℕ := Nat.rec (hstep 0).choose fun _ prev ↦ (hstep (prev + 1)).choose
    have hk_strict : StrictMono k := strictMono_nat_of_lt_succ fun j ↦
      Nat.lt_of_succ_le (hstep (k j + 1)).choose_spec.1
    have hk_mem : ∀ j : ℕ, z ∈ closure ({(y (k j)).val} : Set X) := by
      intro j
      cases j with
      | zero => exact (hstep 0).choose_spec.2
      | succ j => exact (hstep (k j + 1)).choose_spec.2
    apply hno
    refine ⟨fun j ↦ (y (k j)).val, z, ?_, ?_⟩
    · intro i j hij
      exact hk_strict.injective (hy_inj (Subtype.ext hij))
    · rw [tendsto_nhds]
      intro U hUo hzU
      refine Eventually.of_forall fun j ↦ ?_
      obtain ⟨w, hwU, hw_eq⟩ := mem_closure_iff.1 (hk_mem j) U hUo hzU
      rwa [mem_singleton_iff.1 hw_eq] at hwU
  have hcov : K ⊆ ⋃ n : ℕ, (C n)ᶜ := by
    intro z _
    by_contra hnot
    have hz : z ∈ ⋂ n : ℕ, C n := mem_iInter.2 fun n ↦ by
      by_contra hnc
      exact hnot (mem_iUnion.2 ⟨n, hnc⟩)
    rw [hInter_empty] at hz
    exact hz
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun n ↦ (C n)ᶜ)
    (fun n ↦ (hC_closed n).isOpen_compl) hcov
  let N : ℕ := t.sup id + 1
  have hyN_mem : (y N).val ∈ ⋃ n ∈ t, (C n)ᶜ := ht (y N).property
  obtain ⟨n, hnt, hyN_not⟩ := mem_iUnion₂.1 hyN_mem
  have hn_le : n ≤ N := le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _)
  apply hyN_not
  exact hC_anti hn_le (mem_iUnion.2 ⟨⟨N, le_rfl⟩, subset_closure rfl⟩)

/-- Every anticompact space is well-filtered: a filtered family of finite sets has a minimum
element. -/
theorem wellFilteredSpace_of_anticompactSpace [AnticompactSpace X] : WellFilteredSpace X where
  exists_subset_of_sInter_subset 𝒦 h𝒦ne h𝒦dir h𝒦comp U _ hsub := by
    obtain ⟨K₀, hK₀⟩ := h𝒦ne
    have hK₀fin : K₀.Finite := AnticompactSpace.finite_of_isCompact K₀ (h𝒦comp K₀ hK₀).1
    have hrem : (K₀ \ U).Finite := hK₀fin.sdiff
    have hchoose : ∀ x : ↑(K₀ \ U), ∃ K ∈ 𝒦, x.val ∉ K := fun x ↦ by
      by_contra h
      push Not at h
      exact x.property.2 (hsub (mem_sInter.2 h))
    choose g hg𝒦 hgx using hchoose
    let : Fintype ↑(K₀ \ U) := hrem.fintype
    -- Find a lower bound `K ∈ 𝒦` below `K₀` and all `g x` for `x : K₀ \ U`.
    have hfin_bound : ∀ s : Finset ↑(K₀ \ U), ∃ K ∈ 𝒦, K ⊆ K₀ ∧ ∀ x ∈ s, K ⊆ g x := by
      intro s
      induction s using Finset.cons_induction with
      | empty => exact ⟨K₀, hK₀, Subset.rfl, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
      | cons a s ha ih =>
        obtain ⟨K₁, hK₁𝒦, hK₁sub, hK₁s⟩ := ih
        obtain ⟨K₂, hK₂𝒦, hK₂K₁, hK₂ga⟩ := h𝒦dir K₁ hK₁𝒦 (g a) (hg𝒦 a)
        refine ⟨K₂, hK₂𝒦, hK₂K₁.trans hK₁sub, fun x hx ↦ ?_⟩
        rcases Finset.mem_cons.1 hx with rfl | hxs
        · exact hK₂ga
        · exact hK₂K₁.trans (hK₁s x hxs)
    obtain ⟨K, hK𝒦, hKK₀, hKg⟩ := hfin_bound Finset.univ
    refine ⟨K, hK𝒦, fun x hxK ↦ ?_⟩
    by_contra hxU
    have hxmem : x ∈ K₀ \ U := ⟨hKK₀ hxK, hxU⟩
    exact hgx ⟨x, hxmem⟩ (hKg ⟨x, hxmem⟩ (Finset.mem_univ _) hxK)

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.PSpacesPermanence
section _Consolidated_014

/-!
# Permanence and Lindelöf properties of P-spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The neighbourhood filter of a point in a P-space is closed under countable intersections. -/
instance PSpace.countableInterFilter_nhds [PSpace X] (x : X) :
    CountableInterFilter (𝓝 x) where
  countable_sInter_mem S hS hmem := by
    classical
    let := hS.to_subtype
    choose U hU hUs using fun s : S => (nhds_basis_opens x).mem_iff.mp (hmem s s.property)
    have ho : IsOpen (⋂ s : S, U s) := PSpace.isOpen_iInter U (fun s => (hU s).2)
    apply mem_of_superset (ho.mem_nhds (mem_iInter.mpr (fun s => (hU s).1)))
    intro y hy s hs
    exact hUs ⟨s, hs⟩ (mem_iInter.mp hy ⟨s, hs⟩)

/-- Countable-intersection neighbourhood filters characterize P-spaces. -/
theorem pSpace_iff_countableInterFilter_nhds :
    PSpace X ↔ ∀ x : X, CountableInterFilter (𝓝 x) := by
  constructor
  · intro h x
    let := h
    infer_instance
  · intro h
    refine ⟨fun s hs => ?_⟩
    obtain ⟨U, hUo, rfl⟩ := hs.eq_iInter_nat
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    let := h x
    exact countable_iInter_mem.mpr fun n => (hUo n).mem_nhds (mem_iInter.mp hx n)

/-- Binary products of P-spaces are P-spaces. -/
instance PSpace.prod [PSpace X] [PSpace Y] : PSpace (X × Y) := by
  rw [pSpace_iff_countableInterFilter_nhds]
  intro x
  rw [nhds_prod_eq]
  change CountableInterFilter (comap Prod.fst (𝓝 x.1) ⊓ comap Prod.snd (𝓝 x.2))
  infer_instance

omit [TopologicalSpace X] in
/-- Finite infima of countably intersection-closed filters have the same property. -/
private theorem countableInterFilter_iInf_finite {ι : Type*} [Finite ι]
    (f : ι → Filter X) [∀ i, CountableInterFilter (f i)] :
    CountableInterFilter (⨅ i, f i) := by
  classical
  let := Fintype.ofFinite ι
  have aux (s : Finset ι) : CountableInterFilter (⨅ i ∈ s, f i) := by
    induction s using Finset.induction_on with
    | empty => simp only [Finset.notMem_empty, iInf_false, iInf_top]; infer_instance
    | @insert i s hi ih =>
      rw [Finset.iInf_insert]
      let := ih
      infer_instance
  simpa using aux Finset.univ

/-- Finite products of P-spaces are P-spaces. -/
instance PSpace.pi {ι : Type*} [Finite ι] {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, PSpace (Z i)] : PSpace (∀ i, Z i) := by
  rw [pSpace_iff_countableInterFilter_nhds]
  intro x
  rw [nhds_pi]
  exact countableInterFilter_iInf_finite _

/-- A topological sum of P-spaces is a P-space. -/
instance PSpace.sum [PSpace X] [PSpace Y] : PSpace (X ⊕ Y) := by
  rw [pSpace_iff_countableInterFilter_nhds]
  intro x
  cases x with
  | inl x => rw [nhds_inl]; infer_instance
  | inr y => rw [nhds_inr]; infer_instance

/-- Arbitrary disjoint unions of P-spaces are P-spaces. -/
instance PSpace.sigma {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, PSpace (Z i)] : PSpace (Σ i, Z i) := by
  rw [pSpace_iff_countableInterFilter_nhds]
  rintro ⟨i, z⟩
  rw [Sigma.nhds_mk]
  infer_instance

/-- Lindelöf subsets of Hausdorff P-spaces are closed. -/
theorem PSpace.isClosed_of_isLindelof [PSpace X] [T2Space X] {s : Set X}
    (hs : IsLindelof s) : IsClosed s := by
  apply isClosed_iff_clusterPt.mpr
  intro x hx
  let : NeBot (𝓝 x ⊓ 𝓟 s) := hx
  obtain ⟨y, hys, hy⟩ := hs (f := 𝓝 x ⊓ 𝓟 s) inf_le_right
  have hyx : y = x := eq_of_nhds_neBot (hy.mono inf_le_left)
  exact hyx ▸ hys

/-- A weakly locally compact T₁ P-space is discrete. -/
theorem PSpace.discreteTopology_of_weaklyLocallyCompactSpace [PSpace X] [T1Space X]
    [WeaklyLocallyCompactSpace X] : DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨K, hK, hxK⟩ := exists_compact_mem_nhds x
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let : Finite K := PSpace.finite_of_countablyCompactSpace
  exact isOpen_singleton_of_finite_mem_nhds x hxK (Set.toFinite K)

/-- The product of a Lindelöf P-space and any Lindelöf space is Lindelöf. -/
theorem PSpace.lindelofSpace_prod [PSpace X] [LindelofSpace X] [LindelofSpace Y] :
    LindelofSpace (X × Y) where
  isLindelof_univ := by
    intro F hF hcount _
    obtain ⟨x, hx⟩ := cluster_point_of_Lindelof (map Prod.fst F)
    let G : Filter (X × Y) := comap Prod.fst (𝓝 x) ⊓ F
    have hG : NeBot G := neBot_inf_comap_iff_map'.mpr hx
    let := hG
    obtain ⟨y, hy⟩ := cluster_point_of_Lindelof (map Prod.snd G)
    have hxy : NeBot (comap Prod.snd (𝓝 y) ⊓ G) :=
      neBot_inf_comap_iff_map'.mpr hy
    refine ⟨(x, y), mem_univ _, ?_⟩
    change NeBot (𝓝 (x, y) ⊓ F)
    rw [nhds_prod_eq, Filter.prod_eq_inf]
    simpa only [G, inf_assoc, inf_left_comm, inf_comm] using hxy

/-- Finite products of Lindelöf P-spaces are Lindelöf. -/
theorem PSpace.lindelofSpace_pi {ι : Type*} [Finite ι] {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] [∀ i, PSpace (Z i)] [∀ i, LindelofSpace (Z i)] :
    LindelofSpace (∀ i, Z i) := by
  induction ι using Finite.induction_empty_option with
  | of_equiv e ih =>
    let := ih (Z := fun i => Z (e i))
    exact LindelofSpace.of_continuous_surjective
      (Homeomorph.piCongrLeft e).continuous (Homeomorph.piCongrLeft e).surjective
  | h_empty => infer_instance
  | @h_option ι _ ih =>
    let := ih (Z := fun i => Z (some i))
    let := PSpace.lindelofSpace_prod (X := Z none) (Y := ∀ i, Z (some i))
    apply LindelofSpace.of_continuous_surjective
      (f := (Equiv.piOptionEquivProd (β := Z)).symm)
    · apply continuous_pi
      intro i
      cases i with
      | none => exact continuous_fst
      | some i => exact (continuous_apply i).comp continuous_snd
    · exact (Equiv.piOptionEquivProd (β := Z)).symm.surjective

/-- A Hausdorff Lindelöf P-space is regular. -/
theorem PSpace.regularSpace_of_lindelofSpace [PSpace X] [T2Space X]
    [LindelofSpace X] : RegularSpace X := by
  classical
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x t ht
  obtain ⟨O, ⟨hxO, hO⟩, hOt⟩ := (nhds_basis_opens x).mem_iff.mp ht
  have hsep (y : (Oᶜ : Set X)) : x ≠ (y : X) := fun he => y.property (he ▸ hxO)
  choose U V hU hV hxU hyV hUV using fun y : (Oᶜ : Set X) => t2_separation (hsep y)
  have hcover : Oᶜ ⊆ ⋃ y : (Oᶜ : Set X), V y := by
    intro y hy
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, hyV ⟨y, hy⟩⟩
  obtain ⟨r, hr, hrcov⟩ := hO.isClosed_compl.isLindelof.elim_countable_subcover V hV hcover
  let W : Set X := ⋂ y ∈ r, U y
  let D : Set X := ⋃ y ∈ r, V y
  have hWo : IsOpen W := TopologyByExample.isOpen_of_isGδ
    (IsGδ.biInter_of_isOpen hr (fun y _ => hU y))
  have hxW : x ∈ W := mem_iInter.mpr fun y => mem_iInter.mpr fun _ => hxU y
  have hDo : IsOpen D := isOpen_iUnion fun y => isOpen_iUnion fun _ => hV y
  have hWD : W ⊆ Dᶜ := by
    intro z hz hzD
    obtain ⟨y, hyr, hzV⟩ := mem_iUnion₂.mp hzD
    exact Set.disjoint_left.mp (hUV y) (mem_iInter₂.mp hz y hyr) hzV
  refine ⟨Dᶜ, mem_of_superset (hWo.mem_nhds hxW) hWD, hDo.isClosed_compl, ?_⟩
  exact (compl_subset_comm.mpr hrcov).trans hOt

/-- Every Hausdorff Lindelöf P-space is normal. -/
theorem PSpace.normalSpace_of_lindelofSpace [PSpace X] [T2Space X]
    [LindelofSpace X] : NormalSpace X := by
  let := PSpace.regularSpace_of_lindelofSpace (X := X)
  infer_instance

/-- An infinite product of nontrivial T₁ spaces is not a P-space. -/
theorem not_pSpace_pi_infinite {ι : Type*} [Infinite ι] {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] [∀ i, T1Space (Z i)] [∀ i, Nontrivial (Z i)] :
    ¬ PSpace (∀ i, Z i) := by
  classical
  intro hp
  let := hp
  let a : ∀ i, Z i := fun i => Classical.arbitrary (Z i)
  choose b hb using fun i => exists_ne (a i)
  let e : ℕ ↪ ι := Infinite.natEmbedding ι
  let u : ℕ → ∀ i, Z i := fun n => Function.update a (e n) (b (e n))
  have hlim : Tendsto u atTop (𝓝 a) := by
    apply tendsto_pi_nhds.mpr
    intro i
    have heq : ∀ᶠ n in atTop, u n i = a i := by
      by_cases hi : ∃ m, e m = i
      · obtain ⟨m, rfl⟩ := hi
        filter_upwards [eventually_ne_atTop m] with n hn
        simp only [u, Function.update_of_ne (Ne.symm (fun he => hn (e.injective he)))]
      · exact Eventually.of_forall fun n => Function.update_of_ne
          (fun he => hi ⟨n, he.symm⟩) _ _
    exact tendsto_const_nhds.congr' (Filter.Eventually.mono heq fun _ h => h.symm)
  let := PSpace.sequentiallyDiscreteSpace (X := ∀ i, Z i)
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u a hlim).exists
  have h := congrFun hn (e n)
  exact hb (e n) (by simpa [u] using h)

end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.PointAttachment
section _Consolidated_015

/-!
# Attaching an open point above a specified point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Topology Filter TopologicalSpace
namespace TopologyByExample

/-- Attach one open point to `X`, specializing to `p`. -/
def PointAttachment {X : Type*} (p : X) :=
  {z : X × Prop // z.2 → z.1 = p}

namespace PointAttachment
variable {X : Type*} [TopologicalSpace X] (p : X)

instance : TopologicalSpace (PointAttachment p) := inferInstanceAs (TopologicalSpace
  {z : X × Prop // z.2 → z.1 = p})

/-- The original copy of the space. -/
def base (x : X) : PointAttachment p := ⟨(x, False), False.elim⟩

/-- The attached point. -/
def point : PointAttachment p := ⟨(p, True), fun _ ↦ rfl⟩

/-- Collapse the new point to its attachment point. -/
def retract (z : PointAttachment p) : X := z.val.1

/-- The two-point fibre over the attachment point. -/
def fibre (b : Prop) : PointAttachment p := ⟨(p, b), fun _ ↦ rfl⟩

/-- The original inclusion is continuous. -/
theorem continuous_base : Continuous (base p) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- The collapse map is continuous. -/
theorem continuous_retract : Continuous (retract p) :=
  continuous_fst.comp continuous_subtypeVal

/-- The fibre inclusion is continuous. -/
theorem continuous_fibre : Continuous (fibre p) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

omit [TopologicalSpace X] in
/-- Every point is old or is the attached point. -/
theorem eq_base_or_point (z : PointAttachment p) :
    (∃ x, z = base p x) ∨ z = point p := by
  rcases Classical.propComplete z.val.2 with h | h
  · right
    apply Subtype.ext
    exact Prod.ext (z.property (h.mpr trivial)) h
  · left
    exact ⟨z.val.1, Subtype.ext (Prod.ext rfl h)⟩

/-- The new point specializes to the old attachment point. -/
theorem point_specializes_base : point p ⤳ base p p := by
  apply (subtype_specializes_iff _ _).mpr
  exact specializes_rfl.prod (Sierpinski.true_specializes False)

/-- The attachment is never T₁. -/
theorem not_t1Space : ¬ T1Space (PointAttachment p) := by
  intro _
  have h := (point_specializes_base p).eq
  have := congrArg (fun z : PointAttachment p ↦ z.val.2) h
  exact true_ne_false this

/-- Attaching this point preserves connectedness. -/
instance [PreconnectedSpace X] : PreconnectedSpace (PointAttachment p) where
  isPreconnected_univ := by
    let : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
    have hc := (isPreconnected_range (continuous_base p)).union (base p p)
      (mem_range_self p) (show base p p ∈ range (fibre p) from ⟨False, rfl⟩)
      (isPreconnected_range (continuous_fibre p))
    have he : range (base p) ∪ range (fibre p) = univ := by
      apply eq_univ_of_forall
      intro z
      rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
      · exact Or.inl (mem_range_self x)
      · exact Or.inr ⟨True, rfl⟩
    rwa [he] at hc

omit [TopologicalSpace X] in
/-- The collapse map is onto. -/
theorem retract_surjective : Function.Surjective (retract p) :=
  fun x ↦ ⟨base p x, rfl⟩

/-- Strong connectedness of the attachment would imply it for the base. -/
theorem stronglyConnectedSpace_base [StronglyConnectedSpace (PointAttachment p)] :
    StronglyConnectedSpace X :=
  stronglyConnectedSpace_of_surjective (retract_surjective p) (continuous_retract p)

/-- Path connectedness of the attachment would imply it for the base. -/
theorem pathPreconnectedSpace_base [PathPreconnectedSpace (PointAttachment p)] :
    PathPreconnectedSpace X :=
  pathPreconnectedSpace_of_surjective (retract_surjective p) (continuous_retract p)

/-- The added point is open. -/
theorem isOpen_point : IsOpen ({point p} : Set (PointAttachment p)) := by
  have he : ({point p} : Set (PointAttachment p)) =
      (fun z : PointAttachment p ↦ z.val.2) ⁻¹' {True} := by
    ext z
    change z = point p ↔ z.val.2 = True
    constructor
    · rintro rfl
      rfl
    · intro h
      exact Subtype.ext (Prod.ext (z.property (h.mpr trivial)) h)
  rw [he]
  exact isOpen_singleton_true.preimage (continuous_snd.comp continuous_subtypeVal)

/-- A dispersion point remains a dispersion point after the attachment. -/
theorem isTotallyDisconnected_compl_base [T1Space X]
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) :
    IsTotallyDisconnected ({base p p}ᶜ : Set (PointAttachment p)) := by
  intro s hs hc
  let v : Set (PointAttachment p) := retract p ⁻¹' ({p}ᶜ : Set X)
  have hv : IsOpen v := isClosed_singleton.isOpen_compl.preimage (continuous_retract p)
  have hd : Disjoint ({point p} : Set (PointAttachment p)) v := by
    rw [Set.disjoint_singleton_left]
    change ¬ p ≠ p
    exact not_not_intro rfl
  have hcov : s ⊆ {point p} ∪ v := by
    intro z hz
    rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
    · right
      change x ≠ p
      intro h
      subst x
      exact hs hz rfl
    · exact Or.inl rfl
  by_cases hn : point p ∈ s
  · have h := hc.subset_left_of_subset_union (isOpen_point p) hv hd hcov
      ⟨point p, hn, rfl⟩
    intro a ha b hb
    exact (show a = point p from h ha).trans (show b = point p from h hb).symm
  · have himg : retract p '' s ⊆ ({p}ᶜ : Set X) := by
      rintro _ ⟨z, hz, rfl⟩
      exact (hcov hz).resolve_left (fun h ↦ hn (h ▸ hz))
    have hsub := hp _ himg (hc.image _ (continuous_retract p).continuousOn)
    intro a ha b hb
    have hab := hsub (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
    rcases eq_base_or_point p a with ⟨x, rfl⟩ | rfl
    · rcases eq_base_or_point p b with ⟨y, rfl⟩ | rfl
      · exact congrArg (base p) hab
      · exact (hn hb).elim
    · exact (hn ha).elim

/-- The old dispersion point witnesses dispersion in the attachment. -/
theorem hasDispersionPoint [T1Space X] [PreconnectedSpace X]
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) :
    HasDispersionPoint (PointAttachment p) where
  exists_point := ⟨base p p, isTotallyDisconnected_compl_base p hp⟩

/-- Every point specializes to its image in the old copy. -/
theorem specializes_base_retract (z : PointAttachment p) :
    z ⤳ base p (retract p z) := by
  rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
  · exact specializes_rfl
  · exact point_specializes_base p

/-- The base is embedded as a closed subspace. -/
theorem isClosedEmbedding_base : IsClosedEmbedding (base p) := by
  refine ⟨Function.LeftInverse.isEmbedding (show Function.LeftInverse (retract p)
    (base p) from fun _ ↦ rfl) (continuous_retract p) (continuous_base p), ?_⟩
  have he : range (base p) = ({point p} : Set (PointAttachment p))ᶜ := by
    ext z
    constructor
    · rintro ⟨x, rfl⟩ h
      have hh := congrArg (fun z : PointAttachment p ↦ z.val.2) h
      exact false_ne_true hh
    · intro h
      rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
      · exact mem_range_self x
      · exact (h rfl).elim
  rw [he]
  exact (isOpen_point p).isClosed_compl

/-- Paracompact refinements lift through the retraction. -/
instance [ParacompactSpace X] : ParacompactSpace (PointAttachment p) where
  locallyFinite_refinement ι u huo huc := by
    have hbc : ⋃ i, base p ⁻¹' u i = univ := by
      rw [← preimage_iUnion, huc, preimage_univ]
    obtain ⟨v, hvo, hvc, hvf, hvu⟩ := precise_refinement (fun i ↦ base p ⁻¹' u i)
      (fun i ↦ (huo i).preimage (continuous_base p)) hbc
    refine ⟨ι, fun i ↦ retract p ⁻¹' v i,
      fun i ↦ (hvo i).preimage (continuous_retract p), ?_,
      hvf.preimage_continuous (continuous_retract p), ?_⟩
    · rw [← preimage_iUnion, hvc, preimage_univ]
    · intro i
      refine ⟨i, fun z hz ↦ ?_⟩
      exact (specializes_base_retract p z).mem_open (huo i) (hvu i hz)

/-- Normal separation lifts from the original space. -/
instance [NormalSpace X] : NormalSpace (PointAttachment p) where
  normal s t hs ht hd := by
    obtain ⟨u, v, hu, hv, hsu, htv, huv⟩ := normal_separation
      (hs.preimage (continuous_base p)) (ht.preimage (continuous_base p))
      (hd.preimage (base p))
    refine ⟨retract p ⁻¹' u, retract p ⁻¹' v,
      hu.preimage (continuous_retract p), hv.preimage (continuous_retract p),
      ?_, ?_, huv.preimage (retract p)⟩
    · intro z hz
      exact hsu ((specializes_base_retract p z).mem_closed hs hz)
    · intro z hz
      exact htv ((specializes_base_retract p z).mem_closed ht hz)

private theorem separatedNhds_of_point_left [T1Space X]
    {s t : Set (PointAttachment p)} (ht : point p ∉ t) (hpt : base p p ∉ t)
    (h : SeparatedNhds (base p ⁻¹' s) (base p ⁻¹' t)) : SeparatedNhds s t := by
  obtain ⟨u, v, hu, hv, hsu, htv, huv⟩ := h
  refine ⟨retract p ⁻¹' u ∪ {point p}, retract p ⁻¹' (v \ {p}),
    (hu.preimage (continuous_retract p)).union (isOpen_point p),
    (hv.sdiff isClosed_singleton).preimage (continuous_retract p), ?_, ?_, ?_⟩
  · intro z hz
    rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
    · exact Or.inl (hsu hz)
    · exact Or.inr rfl
  · intro z hz
    rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
    · refine ⟨htv hz, ?_⟩
      intro hxp
      change x = p at hxp
      subst x
      exact hpt hz
    · exact (ht hz).elim
  · apply Set.disjoint_left.mpr
    intro z hz hzv
    rcases hz with hzu | rfl
    · exact Set.disjoint_left.mp huv hzu hzv.1
    · exact hzv.2 rfl

/-- Complete normality is preserved for a T₁ original space. -/
instance [T1Space X] [CompletelyNormalSpace X] :
    CompletelyNormalSpace (PointAttachment p) where
  completely_normal {s t} hst hts := by
    have hbase : SeparatedNhds (base p ⁻¹' s) (base p ⁻¹' t) := by
      apply separatedNhds_iff_disjoint.mpr
      apply completely_normal
      · exact (hst.preimage (base p)).mono_left ((continuous_base p).closure_preimage_subset s)
      · exact (hts.preimage (base p)).mono_right ((continuous_base p).closure_preimage_subset t)
    apply separatedNhds_iff_disjoint.mp
    by_cases hps : point p ∈ s
    · apply separatedNhds_of_point_left p ?_ ?_ hbase
      · exact fun hpt ↦ Set.disjoint_left.mp hst (subset_closure hps) hpt
      · intro hpt
        exact Set.disjoint_left.mp hst
          ((specializes_base_retract p (point p)).mem_closed isClosed_closure
            (subset_closure hps)) hpt
    · by_cases hpt : point p ∈ t
      · apply SeparatedNhds.symm
        apply separatedNhds_of_point_left p hps ?_ hbase.symm
        intro hsp
        exact Set.disjoint_left.mp hts hsp
          ((specializes_base_retract p (point p)).mem_closed isClosed_closure
            (subset_closure hpt))
      · obtain ⟨u, v, hu, hv, hsu, htv, huv⟩ := hbase
        refine ⟨retract p ⁻¹' u, retract p ⁻¹' v,
          hu.preimage (continuous_retract p), hv.preimage (continuous_retract p),
          ?_, ?_, huv.preimage (retract p)⟩
        · intro z hz
          rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
          · exact hsu hz
          · exact (hps hz).elim
        · intro z hz
          rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
          · exact htv hz
          · exact (hpt hz).elim

/-- The attachment is T₀ when the original space is T₀. -/
instance [T0Space X] : T0Space (PointAttachment p) :=
  inferInstanceAs (T0Space {z : X × Prop // z.2 → z.1 = p})

/-- A countable base restricts from the product with the Sierpiński space. -/
instance [SecondCountableTopology X] : SecondCountableTopology (PointAttachment p) := by
  let : SecondCountableTopology Prop := inferInstance
  let : SecondCountableTopology (X × Prop) := inferInstance
  exact TopologicalSpace.Subtype.secondCountableTopology {z : X × Prop | z.2 → z.1 = p}

/-- The retraction is a quotient map, using its continuous section. -/
theorem isQuotientMap_retract : IsQuotientMap (retract p) :=
  IsQuotientMap.of_inverse (continuous_base p) (continuous_retract p) (fun _ ↦ rfl)

/-- Local connectedness of the attachment implies it for the original space. -/
theorem locallyConnectedSpace_base [LocallyConnectedSpace (PointAttachment p)] :
    LocallyConnectedSpace X := (isQuotientMap_retract p).isCoinducing.locallyConnectedSpace

/-- Limit point compactness restricts to the old closed copy. -/
theorem limitPointCompact_base
    (h : ∀ s : Set (PointAttachment p), s.Infinite → ∃ z, AccPt z (𝓟 s)) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  let e := isClosedEmbedding_base p
  obtain ⟨z, hz⟩ := h (base p '' s) (hs.image e.injective.injOn)
  have hr : z ∈ range (base p) :=
    closure_minimal (image_subset_range _ _) e.isClosed_range
      (hz.clusterPt.mem_closure_of_mem _ (mem_principal_self _))
  obtain ⟨x, rfl⟩ := hr
  refine ⟨x, accPt_iff_nhds.mpr ?_⟩
  intro u hu
  rw [e.isInducing.nhds_eq_comap] at hu
  obtain ⟨v, hv, hvu⟩ := hu
  obtain ⟨z, ⟨hzv, y, hys, rfl⟩, hyx⟩ := accPt_iff_nhds.mp hz v hv
  exact ⟨y, ⟨hvu hzv, hys⟩, fun hxy ↦ hyx (congrArg (base p) hxy)⟩

/-- The added singleton is regular open when the old point is not isolated. -/
theorem isRegularOpen_point [T1Space X] (hp : ¬ IsOpen ({p} : Set X)) :
    IsRegularOpen ({point p} : Set (PointAttachment p)) := by
  have hc : closure ({point p} : Set (PointAttachment p)) ⊆ retract p ⁻¹' {p} := by
    apply closure_minimal
    · rintro z rfl
      rfl
    · exact isClosed_singleton.preimage (continuous_retract p)
  apply isRegularOpen_iff.mpr
  apply subset_antisymm ?_ (isOpen_point p).subset_interior_closure
  intro z hz
  rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
  · have hxp : x = p := hc (interior_subset hz)
    subst x
    exfalso
    apply hp
    have he : base p ⁻¹' interior (closure ({point p} : Set (PointAttachment p))) = {p} := by
      apply subset_antisymm
      · intro x hx
        exact hc (interior_subset hx)
      · rintro x rfl
        exact hz
    exact he ▸ isOpen_interior.preimage (continuous_base p)
  · rfl

/-- A regular T₁ original space gives a semiregular attachment at a nonisolated point. -/
theorem semiregularSpace [RegularSpace X] [T1Space X] (hp : ¬ IsOpen ({p} : Set X)) :
    SemiregularSpace (PointAttachment p) := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ IsRegularOpen.isOpen hs)
    fun z u hz hu ↦ ?_
  rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
  · obtain ⟨t, ht, htc, htu⟩ := exists_mem_nhds_isClosed_subset
      ((hu.preimage (continuous_base p)).mem_nhds hz)
    let v : Set (PointAttachment p) := retract p ⁻¹' interior t
    have hv : IsOpen v := isOpen_interior.preimage (continuous_retract p)
    refine ⟨interior (closure v), isRegularOpen_interior_closure _, ?_, ?_⟩
    · exact hv.subset_interior_closure (mem_interior_iff_mem_nhds.mpr ht)
    · have hcv : closure v ⊆ retract p ⁻¹' t :=
        closure_minimal (preimage_mono interior_subset)
          (htc.preimage (continuous_retract p))
      intro z hz
      exact (specializes_base_retract p z).mem_open hu (htu (hcv (interior_subset hz)))
  · exact ⟨{point p}, isRegularOpen_point p hp, rfl, singleton_subset_iff.mpr hz⟩

end PointAttachment
end TopologyByExample

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.PointClosureGDelta
section _Consolidated_016

/-!
# Spaces in which the closure of every point is a Gδ set

In a perfectly normal space every closed set is a Gδ set; in particular the closure of every point
is one. Without the T₁ axiom a singleton need not be closed, so the arguments that use
"points are Gδ" have to be run with point closures instead. This file does that for two classical
facts about sequences. No separation axiom below normality is assumed anywhere.

## Main statements

* `TopologyByExample.r0Space_of_isGδ_closure_singleton`: if the closure of every point is a Gδ
  set, then specialization is symmetric (the space is R₀).
* `TopologyByExample.RadialSpace.frechetUrysohnSpace_of_isGδ_closure_singleton`: a radial space in
  which the closure of every point is a Gδ set is Fréchet–Urysohn. This extends
  `TopologyByExample.RadialSpace.frechetUrysohn_of_isGδ`, which assumes that singletons are Gδ.
* `TopologyByExample.RadialSpace.frechetUrysohnSpace_of_perfectlyNormalSpace`: a radial perfectly
  normal space is Fréchet–Urysohn, hence sequential.
* `IsCompact.exists_injective_tendsto_of_infinite`: in a normal space in which the closure of every
  point is a Gδ set, every infinite compact set `K` contains an injective sequence converging to a
  point of `K`.
* `TopologyByExample.hasNontrivialConvergentSequence_of_not_anticompactSpace`: a perfectly normal
  space with an infinite compact subset has a nontrivial convergent sequence.

## Tags

perfectly normal, radial, Fréchet–Urysohn, convergent sequence, anticompact

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If the closure of every point is a Gδ set, then specialization is symmetric. Indeed, let `y`
lie in the closure of `x` and write `closure {y} = ⋂ n, U n` with `U n` open. Each `U n` is an open
set containing `y`, so it contains `x`; hence `x` lies in the closure of `y`. -/
theorem r0Space_of_isGδ_closure_singleton (hg : ∀ x : X, IsGδ (closure ({x} : Set X))) :
    R0Space X := by
  refine ⟨⟨fun x y h ↦ ?_⟩⟩
  obtain ⟨U, hUo, hUe⟩ := (hg y).eq_iInter_nat
  rw [specializes_iff_mem_closure, hUe, mem_iInter]
  exact fun n ↦ h.mem_open (hUo n) (mem_iInter.1 (hUe.subset (subset_closure rfl)) n)

/-- A radial space in which the closure of every point is a Gδ set is Fréchet–Urysohn.

Let `x ∈ closure A`. If `A` meets `closure {x}` in a point `a`, then the constant sequence `a`
converges to `x`, since the space is R₀. Otherwise write `closure {x} = ⋂ n, U n` with `U n` open
and take a well-ordered subset `S ⊆ A` converging to `x`: each `U n` contains a tail of `S`, and
no point of `S` lies in all the `U n`, so the tails give a cofinal sequence in `S`. -/
theorem RadialSpace.frechetUrysohnSpace_of_isGδ_closure_singleton [hr : RadialSpace X]
    (hg : ∀ x : X, IsGδ (closure ({x} : Set X))) : FrechetUrysohnSpace X := by
  have := r0Space_of_isGδ_closure_singleton hg
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases ha : ∃ a ∈ A, a ∈ closure ({x} : Set X)
  · obtain ⟨a, haA, hax⟩ := ha
    have h : a ⤳ x := (specializes_iff_mem_closure.2 hax).symm
    exact ⟨fun _ ↦ a, fun _ ↦ haA, tendsto_const_nhds.mono_right h⟩
  obtain ⟨S, _, _, _, hs, ht⟩ := hr.out A x hx
  obtain ⟨U, ho, he⟩ := (hg x).eq_iInter_nat
  have hxU : ∀ n, x ∈ U n := mem_iInter.mp (he.subset (subset_closure rfl))
  choose s h using fun n ↦ mem_atTop_sets.mp (tendsto_nhds.mp ht (U n) (ho n) (hxU n))
  let r (n : ℕ) := (Finset.range (n + 1)).sup' ⟨n, Finset.mem_range.mpr (Nat.lt_succ_self n)⟩ s
  have hr' : Tendsto r atTop atTop := by
    refine tendsto_atTop.mpr fun t ↦ ?_
    have hne : t.val ∉ ⋂ n, U n := by
      rw [← he]
      exact fun htx ↦ ha ⟨t.val, hs t.prop, htx⟩
    obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hne)
    have hlt : t < s n := lt_of_not_ge (fun hle ↦ hn (h n t hle))
    exact eventually_atTop.mpr ⟨n, fun m hm ↦ hlt.le.trans <|
      Finset.le_sup' s (Finset.mem_range.mpr (Nat.lt_succ_of_le hm))⟩
  exact ⟨fun n ↦ (r n).val, fun n ↦ hs (r n).prop, ht.comp hr'⟩

/-- A radial perfectly normal space is Fréchet–Urysohn (no T₁ assumption). -/
theorem RadialSpace.frechetUrysohnSpace_of_perfectlyNormalSpace [PerfectlyNormalSpace X]
    [RadialSpace X] : FrechetUrysohnSpace X :=
  RadialSpace.frechetUrysohnSpace_of_isGδ_closure_singleton fun _ ↦
    PerfectlyNormalSpace.closed_gdelta isClosed_closure

/-- In a normal space in which the closure of every point is a Gδ set, every infinite compact set
`K` contains an injective sequence converging to a point of `K`.

By compactness some `x ∈ K` has every neighbourhood meeting `K` in an infinite set. Write
`closure {x} = ⋂ n, U n` with `U n` open and use normality to choose open `V n` with
`closure {x} ⊆ V n` and `closure (V n) ⊆ U n`. The finite intersections `W n = V 0 ∩ ⋯ ∩ V n`
form a neighbourhood base of `x` relative to `K`: if `G` is an open neighbourhood of `x` then
`closure {x} ⊆ G` (the space is R₀), so the compact set `K \ G` is covered by the open sets
`(closure (V n))ᶜ` and finitely many of them suffice. Choosing a fresh point of `K ∩ W n` at each
step gives the sequence. -/
theorem _root_.IsCompact.exists_injective_tendsto_of_infinite [NormalSpace X]
    (hg : ∀ x : X, IsGδ (closure ({x} : Set X))) {K : Set X} (hK : IsCompact K)
    (hinf : K.Infinite) :
    ∃ (f : ℕ → X) (x : X), x ∈ K ∧ (∀ n, f n ∈ K) ∧ Injective f ∧ Tendsto f atTop (𝓝 x) := by
  classical
  have := r0Space_of_isGδ_closure_singleton hg
  -- A point of `K` all of whose neighbourhoods meet `K` in an infinite set.
  obtain ⟨x, hxK, hx⟩ : ∃ x ∈ K, ∀ U ∈ 𝓝 x, (K ∩ U).Infinite := by
    by_contra hcon
    have hcon' : ∀ y ∈ K, ∃ U ∈ 𝓝 y, (K ∩ U).Finite := fun y hy ↦ by
      by_contra h
      exact hcon ⟨y, hy, fun U hU hf ↦ h ⟨U, hU, hf⟩⟩
    choose! U hU hfin using hcon'
    obtain ⟨t, htK, hcover⟩ := hK.elim_nhds_subcover U hU
    refine hinf ((t.finite_toSet.biUnion fun y hy ↦ hfin y (htK y hy)).subset fun y hy ↦ ?_)
    obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.1 (hcover hy)
    exact mem_iUnion₂.2 ⟨z, Finset.mem_coe.2 hz, hy, hyz⟩
  -- Open sets `V n` around `closure {x}` whose closures cut out `closure {x}`.
  obtain ⟨U, hUo, hUe⟩ := (hg x).eq_iInter_nat
  choose V hVo hxV hVU using fun n ↦
    normal_exists_closure_subset isClosed_closure (hUo n) (hUe.subset.trans (iInter_subset U n))
  let W : ℕ → Set X := fun n ↦ ⋂ i ∈ Iic n, V i
  have hWo : ∀ n, IsOpen (W n) := fun n ↦ (finite_Iic n).isOpen_biInter fun i _ ↦ hVo i
  have hxW : ∀ n, x ∈ W n := fun n ↦ mem_iInter₂.2 fun i _ ↦ hxV i (subset_closure rfl)
  have hWanti : ∀ {m n}, m ≤ n → W n ⊆ W m := fun hmn y hy ↦
    mem_iInter₂.2 fun i hi ↦ mem_iInter₂.1 hy i (le_trans hi hmn)
  have hWinf : ∀ n, (K ∩ W n).Infinite := fun n ↦ hx _ ((hWo n).mem_nhds (hxW n))
  -- The sets `K ∩ W n` are eventually inside every open neighbourhood of `x`.
  have hkey : ∀ G, IsOpen G → x ∈ G → ∃ n, K ∩ W n ⊆ G := by
    intro G hGo hxG
    have hcov : K \ G ⊆ ⋃ n, (closure (V n))ᶜ := by
      rintro y ⟨hyK, hyG⟩
      have hy : y ∉ closure ({x} : Set X) := fun hyx ↦
        hyG ((specializes_iff_mem_closure.2 hyx).symm.mem_open hGo hxG)
      rw [hUe] at hy
      obtain ⟨n, hn⟩ := not_forall.1 (mt mem_iInter.2 hy)
      exact mem_iUnion.2 ⟨n, fun hyV ↦ hn (hVU n hyV)⟩
    obtain ⟨t, ht⟩ := (hK.diff hGo).elim_finite_subcover _
      (fun n ↦ isClosed_closure.isOpen_compl) hcov
    obtain ⟨N, hN⟩ := t.exists_nat_subset_range
    refine ⟨N, fun y hy ↦ by_contra fun hyG ↦ ?_⟩
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (ht ⟨hy.1, hyG⟩)
    exact hyi (subset_closure (mem_iInter₂.1 hy.2 i (Finset.mem_range.1 (hN hi)).le))
  -- Choose a fresh point of `K ∩ W n` at each step.
  have hfresh : ∀ (F : Finset X) (n : ℕ), ∃ y, y ∈ K ∩ W n ∧ y ∉ F := fun F n ↦
    ((hWinf n).sdiff F.finite_toSet).nonempty.imp fun y hy ↦
      ⟨hy.1, fun h ↦ hy.2 (Finset.mem_coe.2 h)⟩
  choose g hg₁ hg₂ using hfresh
  let F : ℕ → Finset X := fun n ↦ Nat.rec ∅ (fun k Fk ↦ insert (g Fk k) Fk) n
  let f : ℕ → X := fun n ↦ g (F n) n
  have hFsucc : ∀ n, F (n + 1) = insert (f n) (F n) := fun n ↦ rfl
  have hFmono : Monotone F := monotone_nat_of_le_succ fun n ↦ by
    rw [hFsucc]
    exact Finset.subset_insert _ _
  have hfF : ∀ {m n}, m < n → f m ∈ F n := fun {m n} hmn ↦
    hFmono (Nat.succ_le_of_lt hmn) (by rw [hFsucc]; exact Finset.mem_insert_self _ _)
  refine ⟨f, x, hxK, fun n ↦ (hg₁ _ n).1, .of_lt_imp_ne fun m n hmn he ↦
    hg₂ (F n) n (show f n ∈ F n from he ▸ hfF hmn), tendsto_nhds.2 fun G hGo hxG ↦ ?_⟩
  obtain ⟨N, hN⟩ := hkey G hGo hxG
  exact mem_atTop_sets.2 ⟨N, fun n hn ↦ hN ⟨(hg₁ _ n).1, hWanti hn (hg₁ _ n).2⟩⟩

/-- A perfectly normal space with an infinite compact subset has a nontrivial convergent
sequence (no T₁ assumption). -/
theorem hasNontrivialConvergentSequence_of_not_anticompactSpace [PerfectlyNormalSpace X]
    (h : ¬AnticompactSpace X) : HasNontrivialConvergentSequence X := by
  obtain ⟨K, hK, hKinf⟩ : ∃ K : Set X, IsCompact K ∧ K.Infinite := by
    by_contra hcon
    exact h ⟨fun s hs ↦ by_contra fun hfin ↦ hcon ⟨s, hs, hfin⟩⟩
  obtain ⟨f, x, -, -, hf, hfx⟩ := hK.exists_injective_tendsto_of_infinite
    (fun _ ↦ PerfectlyNormalSpace.closed_gdelta isClosed_closure) hKinf
  exact ⟨⟨f, x, hf, hfx⟩⟩

end TopologyByExample

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.RadialPSpace
section _Consolidated_017

/-!
# Radial spaces without nontrivial convergent sequences are P-spaces

Let `G = ⋂ₙ Uₙ` be a countable intersection of open sets in a radial space, and suppose a point
`x ∈ G` lies in the closure of the complement of `G`. Radiality gives a linearly ordered subset
`S` of the complement converging to `x`. Each `Uₙ` eventually contains `S`, so the points of `S`
outside `Uₙ` lie below some bound `bₙ ∈ S`; since every point of `S` lies outside some `Uₙ`, the
bounds `bₙ` are cofinal in `S` and every point of `S` lies strictly below one of them. A strictly
increasing sequence in `S` dominating the bounds is then cofinal, so it converges to `x`, and it
is injective. Hence a radial space with no nontrivial convergent sequence is a P-space. No
separation axiom and no well-foundedness of the order is used.

Main result: `TopologyByExample.pSpace_of_radial_of_not_hasNontrivialConvergentSequence`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type} [TopologicalSpace X]

/-- A radial space with no injective convergent sequence is a P-space. -/
theorem pSpace_of_radial_of_not_hasNontrivialConvergentSequence [RadialSpace X]
    (h : ¬ HasNontrivialConvergentSequence X) : PSpace X := by
  refine ⟨fun G hG ↦ ?_⟩
  obtain ⟨T, hTo, hTc, rfl⟩ := hG
  rw [← isClosed_compl_iff, ← closure_subset_iff_isClosed]
  intro x hx
  by_contra hxs
  rw [mem_compl_iff, not_not, mem_sInter] at hxs
  obtain ⟨S, hne, lo, -, hSA, hS⟩ := RadialSpace.out _ x hx
  have hb : ∀ t : T, ∃ b : S, ∀ a : S, (a : X) ∉ (t : Set X) → a < b := by
    intro t
    obtain ⟨b, hb⟩ := eventually_atTop.1 (hS ((hTo t t.property).mem_nhds (hxs t t.property)))
    exact ⟨b, fun a ha ↦ lt_of_not_ge fun hab ↦ ha (hb a hab)⟩
  choose b hb using hb
  have hcov : ∀ a : S, ∃ t : T, a < b t := by
    intro a
    have ha : (a : X) ∉ ⋂₀ T := hSA a.property
    rw [mem_sInter] at ha
    push Not at ha
    obtain ⟨t, ht, hat⟩ := ha
    exact ⟨⟨t, ht⟩, hb _ a hat⟩
  obtain ⟨a₀⟩ := hne
  have : Nonempty T := ⟨(hcov a₀).choose⟩
  have := hTc.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat T
  have hnext : ∀ a : S, ∃ n, a < b (e n) := fun a ↦ by
    obtain ⟨t, ht⟩ := hcov a
    obtain ⟨n, rfl⟩ := he t
    exact ⟨n, ht⟩
  choose k hk using hnext
  let s : ℕ → S := fun n ↦ Nat.rec (b (e 0)) (fun n sn ↦ b (e (k (max sn (b (e (n + 1))))))) n
  have hsucc : ∀ n, max (s n) (b (e (n + 1))) < s (n + 1) := fun n ↦ hk _
  have hmono : StrictMono s :=
    strictMono_nat_of_lt_succ fun n ↦ (le_max_left _ _).trans_lt (hsucc n)
  have hbs : ∀ n, b (e n) ≤ s n := by
    intro n
    cases n with
    | zero => exact le_rfl
    | succ n => exact ((le_max_right _ _).trans_lt (hsucc n)).le
  have htend : Tendsto s atTop atTop := by
    rw [tendsto_atTop_atTop]
    exact fun a ↦ ⟨k a, fun m hm ↦ ((hk a).trans_le (hbs _)).le.trans (hmono.monotone hm)⟩
  exact h ⟨Subtype.val ∘ s, x, Subtype.val_injective.comp hmono.injective, hS.comp htend⟩

end TopologyByExample

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.SelectivePoints
section _Consolidated_018

/-!
# Selectivity and P-points of the remainder

A selective free ultrafilter is a P-point of the Stone–Čech remainder, and hence
a weak P-point. These implications do not identify the three notions and do
not assert the existence of a selective ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.UltrafilterProperties
open StoneCechRemainder SpecialPoints

/-- A selective free ultrafilter is a topological P-point of the remainder. -/
theorem IsSelective.isPPoint {p : StoneCechRemainder} (hp : IsSelective p.val) : IsPPoint p := by
  classical
  refine ⟨fun S hS hSn ↦ ?_⟩
  cases S.eq_empty_or_nonempty with
  | inl h => simp [h]
  | inr h =>
    let : Countable S := hS.to_subtype
    let : Nonempty S := h.to_subtype
    let : Encodable S := Encodable.ofCountable S
    let e : ℕ → S := fun n ↦ (Encodable.decode (α := S) n).getD (Classical.arbitrary S)
    have he : Function.Surjective e := fun s ↦ ⟨Encodable.encode s, by simp [e]⟩
    have hb (s : S) : ∃ A : Set ℕ, A ∈ p.val ∧ basicSet A ⊆ s.val := by
      obtain ⟨_, ⟨A, rfl⟩, hpA, hAs⟩ :=
        isTopologicalBasis_basic.mem_nhds_iff.mp (hSn s.val s.property)
      exact ⟨A, hpA, hAs⟩
    choose A hA hAs using hb
    obtain ⟨H, hH, hHA⟩ := hp.pseudointersection (fun n ↦ A (e n)) (fun n ↦ hA (e n))
    apply mem_of_superset ((isClopen_basicSet H).isOpen.mem_nhds hH)
    intro q hq
    apply mem_sInter.mpr
    intro s hs
    obtain ⟨n, hn⟩ := he ⟨s, hs⟩
    exact hAs ⟨s, hs⟩ ((basic_subset_iff H (A ⟨s, hs⟩)).mpr
      (by simpa only [hn] using hHA n) hq)

/-- A selective free ultrafilter is also a weak P-point of the remainder. -/
theorem IsSelective.isWeakPPoint {p : StoneCechRemainder} (hp : IsSelective p.val) :
    IsWeakPPoint p := hp.isPPoint.isWeakPPoint

end TopologyByExample.UltrafilterProperties

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.DistanceRamsey
section _Consolidated_019

/-!
# Distance colourings detect selectivity

Following Mira, *ℤ-Ramsey ultrafilters, distinct distances, and selectivity*
(https://github.com/Mira-Cult/math/tree/8bc23435450aedaf8129b23060f337bc13eb6cc9/notes/set-theory/z-ramsey-ultrafilters),
we prove the natural-number and integer versions. A ternary colouring forces eventual
congruence. A second colouring then gives a member on which each positive
distance identifies its endpoints. This is an independent formalization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter
namespace TopologyByExample.UltrafilterProperties

/-- Every two-colouring of distances is constant on the positive gaps of some member. -/
def IsDistanceRamsey (U : Ultrafilter ℕ) : Prop :=
  ∀ C : Set ℕ, ∃ A ∈ U, ∃ b : Prop, ∀ x ∈ A, ∀ y ∈ A, x < y → (y - x ∈ C ↔ b)

private def digit (n : ℕ) : Prop :=
  if 0 < n ∧ n % 3 = 0 then digit (n / 3) else n % 3 = 1
termination_by n
decreasing_by omega

/-- Two gaps with the same first nonzero ternary digit cannot cancel at that digit. -/
private theorem no_cancel {a b : ℕ} (ha : 0 < a) (hb : 0 < b)
    (he : digit a ↔ digit b) (k : ℕ) (hs : 3 ^ k ∣ a + b) : 3 ^ k ∣ a := by
  induction k generalizing a b with
  | zero => simp
  | succ k ih =>
    rw [pow_succ'] at hs ⊢
    obtain ⟨t, ht⟩ := hs
    rw [mul_assoc] at ht
    have h : (a + b) % 3 = 0 := by rw [ht, Nat.mul_mod_right]
    rw [digit.eq_def a, digit.eq_def b] at he
    have ha' : a % 3 = 0 := by
      by_contra hn
      rw [ite_eq_right (by omega), ite_eq_right (by omega)] at he
      omega
    have hb' : b % 3 = 0 := by omega
    rw [ite_eq_left ⟨ha, ha'⟩, ite_eq_left ⟨hb, hb'⟩] at he
    obtain ⟨u, hu⟩ := ih (a := a / 3) (b := b / 3) (by omega) (by omega) he
      ⟨t, by omega⟩
    exact ⟨u, by rw [mul_assoc]; omega⟩

open StoneCechRemainder

private theorem later {p : StoneCechRemainder} {A : Set ℕ} (hA : A ∈ p.val) (n : ℕ) :
    ∃ x ∈ A, n < x :=
  (show A.Infinite from fun hf ↦ notMem_of_finite p hf hA).exists_gt n

private theorem congruent_tail {p : StoneCechRemainder} (hp : IsDistanceRamsey p.val) :
    ∃ A ∈ p.val, ∀ k : ℕ, ∃ N : ℕ, ∀ x ∈ A, ∀ y ∈ A,
      N < x → x < y → 3 ^ k ∣ y - x := by
  obtain ⟨A, hA, b, h⟩ := hp {n | digit n}
  refine ⟨A, hA, fun k ↦ ?_⟩
  let r (x : ℕ) : Fin (3 ^ k) := ⟨x % 3 ^ k, Nat.mod_lt _ (by positivity)⟩
  obtain ⟨i, hi⟩ := exists_constant_member (U := p.val) r
  obtain ⟨u, hu, -⟩ := later (p := p) (inter_mem hA hi) 0
  have aux (v : ℕ) (hv : v ∈ A) (huv : u < v) : 3 ^ k ∣ v - u := by
    obtain ⟨w, hw, hvw⟩ := later (p := p) (inter_mem hA hi) v
    have hm : u ≡ w [MOD 3 ^ k] :=
      congrArg Fin.val ((show r u = i from hu.2).trans (show r w = i from hw.2).symm)
    apply no_cancel (b := w - v) (by omega) (by omega)
      ((h u hu.1 v hv huv).trans (h v hv w hw.1 hvw).symm)
    rw [show v - u + (w - v) = w - u by omega]
    exact (Nat.modEq_iff_dvd' (by omega : u ≤ w)).mp hm
  refine ⟨u, fun x hx y hy hux hxy ↦ ?_⟩
  rw [show y - x = y - u - (x - u) by omega]
  exact Nat.dvd_sub (aux y hy (by omega)) (aux x hx hux)

/-- On a suitable member every increasing pair more than doubles. -/
theorem IsDistanceRamsey.doubling {p : StoneCechRemainder} (hp : IsDistanceRamsey p.val) :
    ∃ H ∈ p.val, ∀ x ∈ H, ∀ y ∈ H, x < y → 2 * x < y := by
  obtain ⟨A, hA, ht⟩ := congruent_tail hp
  let C := {d : ℕ | ∃ x ∈ A, ∃ y ∈ A, x < y ∧ y ≤ 2 * x ∧ y - x = d}
  obtain ⟨B, hB, b, h⟩ := hp C
  have hn : ¬ b := by
    intro hb
    obtain ⟨x, hx, -⟩ := later (p := p) hB 0
    obtain ⟨y, hy, hxy⟩ := later (p := p) hB x
    obtain ⟨N, hN⟩ := ht y
    obtain ⟨z, hz, hz'⟩ := later (p := p) hB (N + y)
    have aux (u : ℕ) (hu : u ∈ B) (hu' : u ≤ y) : 3 ^ y ∣ z - u := by
      obtain ⟨v, hv, w, hw, hvw, _, he⟩ := (h u hu z hz (by omega)).mpr hb
      rw [← he]
      exact hN v hv w hw (by omega) hvw
    have hd := Nat.dvd_sub (aux x hx hxy.le) (aux y hy le_rfl)
    rw [show z - x - (z - y) = y - x by omega] at hd
    have := Nat.le_of_dvd (by omega : 0 < y - x) hd
    have := Nat.lt_two_pow_self (n := y)
    have := Nat.pow_le_pow_left (by decide : 2 ≤ 3) y
    omega
  refine ⟨A ∩ B, inter_mem hA hB, fun x hx y hy hxy ↦ ?_⟩
  exact lt_of_not_ge fun he ↦ hn ((h x hx.2 y hy.2 hxy).mp ⟨x, hx.1, y, hy.1, hxy, he, rfl⟩)

/-- A distance colouring can encode equality of function values on a doubling set. -/
theorem IsDistanceRamsey.isSelective {p : StoneCechRemainder} (hp : IsDistanceRamsey p.val) :
    IsSelective p.val := by
  intro f
  obtain ⟨A, hA, gap⟩ := hp.doubling
  let C := {d : ℕ | ∃ u ∈ A, ∃ v ∈ A, u < v ∧ f u = f v ∧ v - u = d}
  obtain ⟨B, hB, b, h⟩ := hp C
  have decode (x : ℕ) (hx : x ∈ A ∩ B) (y : ℕ) (hy : y ∈ A ∩ B) (hlt : x < y) :
      f x = f y ↔ b := by
    rw [← h x hx.2 y hy.2 hlt]
    refine ⟨fun he ↦ ⟨x, hx.1, y, hy.1, hlt, he, rfl⟩, ?_⟩
    rintro ⟨u, hu, v, hv, huv, he, hd⟩
    have h₁ := gap x hx.1 y hy.1 hlt
    have h₂ := gap u hu v hv huv
    have hvy : v = y := by
      rcases lt_trichotomy v y with hl | heq | hl
      · have := gap v hv y hy.1 hl
        omega
      · exact heq
      · have := gap y hy.1 v hv hl
        omega
    rwa [show x = u by omega, ← hvy]
  have test (x : ℕ) (hx : x ∈ A ∩ B) (y : ℕ) (hy : y ∈ A ∩ B) (hne : x ≠ y) :
      f x = f y ↔ b := by
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact decode x hx y hy hlt
    · exact eq_comm.trans (decode y hy x hx hlt)
  refine ⟨A ∩ B, inter_mem hA hB, ?_⟩
  by_cases hb : b
  · obtain ⟨x, hx⟩ := Ultrafilter.nonempty_of_mem (inter_mem hA hB)
    refine Or.inl ⟨f x, fun y hy ↦ ?_⟩
    by_cases he : y = x
    · rw [he]
    exact (test y hy x hx he).mpr hb
  · exact Or.inr fun x hx y hy he ↦ by_contra fun hn ↦ hb ((test x hx y hy hn).mp he)

/-- For free ultrafilters on the naturals, binary distance tests suffice for selectivity. -/
theorem distanceRamsey_iff_selective (p : StoneCechRemainder) :
    IsDistanceRamsey p.val ↔ IsSelective p.val := by
  classical
  refine ⟨IsDistanceRamsey.isSelective, fun hs C ↦ ?_⟩
  let c (s : Finset ℕ) : Fin 2 :=
    if ∃ x ∈ s, ∃ y ∈ s, x < y ∧ y - x ∈ C then 0 else 1
  obtain ⟨A, hA, i, hi⟩ := (isSelective_iff_finiteRamsey _).mp hs 2 2 c
  refine ⟨A, hA, i = 0, fun x hx y hy hxy ↦ ?_⟩
  have he := hi {x, y} (by simpa only [Finset.coe_insert, Finset.coe_singleton,
    insert_subset_iff, singleton_subset_iff] using And.intro hx hy) (Finset.card_pair hxy.ne)
  rw [← he]
  simp [c, hxy, not_lt_of_ge hxy.le]

/-- Metric Ramsey ultrafilters are topological P-points in the Stone–Čech remainder. -/
theorem IsDistanceRamsey.isPPoint {p : StoneCechRemainder} (hp : IsDistanceRamsey p.val) :
    SpecialPoints.IsPPoint p := hp.isSelective.isPPoint

/-- A binary colouring of unordered integer pairs invariant under translations
is determined by the absolute difference of the endpoints. -/
def IsIntegerRamsey (U : Ultrafilter ℤ) : Prop :=
  ∀ C : Set ℕ, ∃ A ∈ U, ∃ b : Prop, ∀ x ∈ A, ∀ y ∈ A, x ≠ y → ((y - x).natAbs ∈ C ↔ b)

private theorem half_line (U : Ultrafilter ℤ) :
    ∃ S ∈ U, ∃ e : ℕ → ℤ, ∀ z ∈ S, e z.natAbs = z ∧
      ∀ w ∈ S, z.natAbs < w.natAbs → (w - z).natAbs = w.natAbs - z.natAbs := by
  rcases U.mem_or_compl_mem {z | 0 ≤ z} with h | h
  · refine ⟨_, h, fun n ↦ n, fun z hz ↦ ?_⟩
    change 0 ≤ z at hz
    exact ⟨by dsimp; omega, fun w hw _ ↦ by change 0 ≤ w at hw; omega⟩
  · refine ⟨_, h, fun n ↦ -(n : ℤ), fun z hz ↦ ?_⟩
    change ¬ 0 ≤ z at hz
    exact ⟨by dsimp; omega, fun w hw _ ↦ by change ¬ 0 ≤ w at hw; omega⟩

/-- Absolute value takes a free ℤ-Ramsey ultrafilter to a selective point of ℕ*.
The original ultrafilter is selective as well. -/
theorem IsIntegerRamsey.selective {U : Ultrafilter ℤ} (h : IsIntegerRamsey U)
    (hf : U ∉ range (pure : ℤ → Ultrafilter ℤ)) :
    (∃ p : StoneCechRemainder, p.val = U.map Int.natAbs ∧ IsSelective p.val) ∧
      ∀ f : ℤ → ℕ, ∃ A ∈ U, (∃ k, ∀ z ∈ A, f z = k) ∨ InjOn f A := by
  obtain ⟨S, hS, e, he⟩ := half_line U
  have free : U.map Int.natAbs ∉ range (pure : ℕ → Ultrafilter ℕ) := by
    rintro ⟨n, hn⟩
    have hn' : {n} ∈ U.map Int.natAbs := hn ▸ Ultrafilter.mem_pure.mpr rfl
    have hm : {e n} ∈ U := by
      apply mem_of_superset (inter_mem hS (Ultrafilter.mem_map.mp hn'))
      rintro z ⟨hz, hz'⟩
      change z.natAbs = n at hz'
      exact show z = e n by rw [← hz', (he z hz).1]
    obtain ⟨z, _, hz⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton _) hm
    exact hf ⟨z, hz.symm⟩
  let p : StoneCechRemainder := ⟨U.map Int.natAbs, free⟩
  have hp : IsDistanceRamsey p.val := by
    intro C
    obtain ⟨A, hA, b, hb⟩ := h C
    refine ⟨Int.natAbs '' (S ∩ A), Ultrafilter.mem_map.mpr
      (mem_of_superset (inter_mem hS hA) (subset_preimage_image _ _)), b, ?_⟩
    rintro _ ⟨z, hz, rfl⟩ _ ⟨w, hw, rfl⟩ hlt
    rw [← (he z hz.1).2 w hw.1 hlt]
    exact hb z hz.2 w hw.2 (by omega)
  refine ⟨⟨p, rfl, hp.isSelective⟩, fun f ↦ ?_⟩
  obtain ⟨B, hB, hc⟩ := hp.isSelective (f ∘ e)
  refine ⟨S ∩ Int.natAbs ⁻¹' B, inter_mem hS (Ultrafilter.mem_map.mp hB), ?_⟩
  rcases hc with ⟨k, hk⟩ | hi
  · refine Or.inl ⟨k, ?_⟩
    intro z hz
    simpa only [Function.comp_apply, (he z hz.1).1] using hk z.natAbs hz.2
  · right
    intro z hz w hw hzw
    have heq : z.natAbs = w.natAbs := hi hz.2 hw.2 (by
      simp only [Function.comp_apply, (he z hz.1).1, (he w hw.1).1, hzw])
    exact (he z hz.1).1.symm.trans ((congrArg e heq).trans (he w hw.1).1)

end TopologyByExample.UltrafilterProperties

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.SelectiveAvoidance
section _Consolidated_020

/-!
# Avoiding selective points of the Stone–Čech remainder

A family of free ultrafilters determines the ideal of subsets of ℕ missed
by every member. Nowhere density gives tallness, while selectivity gives the
hereditary positive Ramsey property. Mira's theorem then rules out analyticity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter MeasureTheory

namespace TopologyByExample.UltrafilterProperties
open StoneCechRemainder

/-- The sets whose corresponding basic clopen misses a family of free ultrafilters. -/
def avoidanceIdeal (F : Set StoneCechRemainder) : Set (Set ℕ) :=
  {A | ∀ p ∈ F, A ∉ p.val}

/-- A nonempty family gives a proper ideal containing all finite sets. -/
theorem avoidanceIdeal_law {F : Set StoneCechRemainder} (hne : F.Nonempty) :
    TallIdeal.Law (avoidanceIdeal F) where
  proper := by
    obtain ⟨p, hp⟩ := hne
    exact fun h ↦ h p hp univ_mem
  lower := fun hst ht p hp hs ↦ ht p hp (mem_of_superset hs hst)
  union := fun hs ht p hp h ↦ (Ultrafilter.union_mem_iff.mp h).elim (hs p hp) (ht p hp)
  finite := fun hs p _ ↦ notMem_of_finite p hs

/-- Every infinite set can be thinned to avoid a nowhere dense family. -/
theorem avoidanceIdeal_tall {F : Set StoneCechRemainder} (hd : IsNowhereDense F) :
    TallIdeal.Tall (avoidanceIdeal F) := by
  intro A hA
  obtain ⟨ho, hden⟩ := isClosed_isNowhereDense_iff_compl.mp ⟨isClosed_closure, hd.closure⟩
  obtain ⟨p, hp, hp'⟩ := hden.inter_open_nonempty (basicSet A)
    (isClopen_basicSet A).isOpen (basic_nonempty_of_infinite hA)
  obtain ⟨_, ⟨B, rfl⟩, hb, hsub⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp (ho.mem_nhds hp')
  refine ⟨A ∩ B, inter_subset_left, (basicSet_nonempty_iff _).mp ⟨p, inter_mem hp hb⟩, ?_⟩
  exact fun q hq h ↦ hsub (show q ∈ basicSet B from mem_of_superset h inter_subset_right)
    (subset_closure hq)

/-- A positive set belongs to one of the selective ultrafilters. Use diagonal
selection there to find a homogeneous subset that is still positive. -/
theorem avoidanceIdeal_ramsey {F : Set StoneCechRemainder} (hs : ∀ p ∈ F, IsSelective p.val) :
    TallIdeal.Ramsey (avoidanceIdeal F) := by
  classical
  intro A hA c
  simp only [avoidanceIdeal, mem_ofPred_eq, not_forall, not_not] at hA
  obtain ⟨p, hp, ha⟩ := hA
  choose d hd using fun i ↦ exists_constant_member (U := p.val) (c i)
  obtain ⟨b, hb⟩ := exists_constant_member (U := p.val) d
  obtain ⟨H, hH, hdiag⟩ := (hs p hp).diagonalSelection (fun i ↦ {j | c i j = d i}) hd
  refine ⟨A ∩ ({i | d i = b} ∩ H), inter_subset_left,
    fun h ↦ h p hp (inter_mem ha (inter_mem hb hH)), b, ?_⟩
  intro i hi j hj hij
  exact (show c i j = d i from hdiag i hi.2.2 j hj.2.2 hij).trans hi.2.1

/-- A nonempty nowhere dense family of selective points has a nonanalytic
avoidance ideal, coded by characteristic functions in Cantor space. -/
theorem avoidanceIdeal_not_analytic {F : Set StoneCechRemainder}
    (hne : F.Nonempty) (hd : IsNowhereDense F) (hs : ∀ p ∈ F, IsSelective p.val) :
    ¬ AnalyticSet (TallIdeal.codes (avoidanceIdeal F)) :=
  fun ha ↦ TallIdeal.noTallAnalyticRamsey ⟨_, avoidanceIdeal_law hne, avoidanceIdeal_tall hd,
    ha, avoidanceIdeal_ramsey hs⟩

/-- The ideal of sets missed by a nonempty nowhere dense family of distance
Ramsey points cannot be Borel. -/
theorem avoidanceIdeal_not_borel_of_distanceRamsey {F : Set StoneCechRemainder}
    (hne : F.Nonempty) (hd : IsNowhereDense F) (hr : ∀ p ∈ F, IsDistanceRamsey p.val) :
    ¬ MeasurableSet (TallIdeal.codes (avoidanceIdeal F)) :=
  fun hb ↦ avoidanceIdeal_not_analytic hne hd (fun p hp ↦ (hr p hp).isSelective)
    (TallIdeal.codes_analytic hb)

end TopologyByExample.UltrafilterProperties

end

end _Consolidated_020
