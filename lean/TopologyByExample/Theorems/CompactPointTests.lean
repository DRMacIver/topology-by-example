/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableClosedPointSeparation
public import TopologyByExample.Theorems.LeafBundle008
public import TopologyByExample.Theorems.FiniteDimensionTorsion
import all TopologyByExample.Theorems.NetworkMultiplicity
import all TopologyByExample.Theorems.CurveTestsPoints
import TopologyByExample.Operators.KolmogorovQuotient
import Mathlib.Tactic.TypeStar

/-!
# Compact point closures, singular simplices and splicing paths

With countable separation on the Kolmogorov quotient, the closed
specialisations of the image of a simplex form a compact set. Its
saturation contains the closure of that image. Pairs in the closure
of the diagonal have a common specialisation by the same separation
of distinct closed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CompactPointClosures

variable {X : Type*} [TopologicalSpace X]

/-- The Kolmogorov quotient of a T₀ space has singleton fibres. -/
theorem fibres_t0 [T0Space X] (x : X) : {y : X | Inseparable y x}.Countable :=
  (countable_singleton x).mono fun _ h ↦ (show Inseparable _ x from h).eq

/-- Permuting a class gives homeomorphisms, so an abelian group bounds its size by two. -/
theorem fibres_abelian [AbelianHomeomorphismGroup X] (x : X) :
    {y : X | Inseparable y x}.Countable :=
  NetworkMultiplicity.abelian x

/-- With countably many homeomorphisms each class lies in a countable orbit. -/
theorem fibres_countable [CountableHomeomorphismGroup X] (x : X) :
    {y : X | Inseparable y x}.Countable :=
  NetworkMultiplicity.countable x

/-- An infinite class would allow a permutation of infinite order. -/
theorem fibres_torsion [TorsionHomeomorphismGroup X] (x : X) :
    {y : X | Inseparable y x}.Countable :=
  NetworkMultiplicity.torsion x

end TopologyByExample.CompactPointClosures

open SeparationQuotient Topology Convexity

namespace TopologyByExample.CountableClosedPointSeparation

open CWComplexes.CyclicChains KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X]

private theorem compact_range_closure {A : Type*} [TopologicalSpace A] [SequentialSpace A]
    [CompactSpace A] (hs : CurveTests.Separates X)
    (pts : ∀ x : X, ∃ y : X, IsClosed ({y} : Set X) ∧ x ⤳ y)
    {f : A → X} (hf : Continuous f) : IsCompact (closure (range f)) := by
  choose r hr using fun a ↦ pts (f a)
  have hk := isCompact_range (hs.continuous hf (fun x _ ↦ pts x) hr)
  apply (IsCompact.saturation hk).of_isClosed_subset isClosed_closure
  intro x hx
  obtain ⟨y, hy, hxy⟩ := pts x
  refine mem_saturation_iff.mpr ⟨y, ?_, hxy.mem_closure⟩
  by_contra hn
  have hsep : SeparatedNhds {y} (range r) := by
    rw [separatedNhds_iff_disjoint, hk.disjoint_nhdsSet_right]
    rintro _ ⟨t, rfl⟩
    have hne : y ≠ r t := fun he ↦ hn ⟨t, he.symm⟩
    simpa only [nhdsSet_singleton] using (hs.pair hy (hr t).1 hne).disjoint_nhdsSet
  obtain ⟨U, V, hu, hv, hyu, hrv, huv⟩ := hsep
  obtain ⟨_, hz, t, rfl⟩ := mem_closure_iff.mp hx U hu (hxy.mem_open hu (hyu rfl))
  exact disjoint_left.mp huv hz ((hr t).2.mem_open hv (hrv (mem_range_self _)))

/-- Images of compact sequential spaces have compact closure, including when the
original space has no closed points. -/
theorem compactClosure {A : Type*} [TopologicalSpace A] [SequentialSpace A] [CompactSpace A]
    (h : CountableClosedPointSeparation X) (hc : CompactPointClosures X)
    {f : A → X} (hf : Continuous f) : IsCompact (closure (range f)) := by
  rw [isInducing_mk.isCompact_iff, image_mk_closure, ← range_comp]
  exact compact_range_closure h (CompactPointClosures.quotient_iff.mpr hc).points
    (continuous_mk.comp hf)

/-- Every standard simplex is compact and first countable. -/
theorem simplex (h : CountableClosedPointSeparation X) (hc : CompactPointClosures X) :
    CompactSimplexClosures X := by
  intro j s
  have := (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (j + 1))).firstCountableTopology
  exact h.compactClosure hc s.continuous

/-- Inseparability by open neighbourhoods forces a common specialisation. -/
theorem diagonal (h : CountableClosedPointSeparation X) (hc : CompactPointClosures X)
    {x y : X} (hxy : (x, y) ∈ closure (Set.diagonal X)) :
    (closure {x} ∩ closure {y}).Nonempty := by
  have hp := (CompactPointClosures.quotient_iff.mpr hc).points
  obtain ⟨a, ha, hxa⟩ := hp (mk x)
  obtain ⟨b, hb, hyb⟩ := hp (mk y)
  have eq : a = b := by
    by_contra hn
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := CurveTests.Separates.pair h ha hb hn
    obtain ⟨⟨z, w⟩, ⟨hz, hw⟩, he⟩ := mem_closure_iff.mp hxy ((mk ⁻¹' U) ×ˢ (mk ⁻¹' V))
      ((hu.preimage continuous_mk).prod (hv.preimage continuous_mk))
      ⟨hxa.mem_open hu (hx rfl), hyb.mem_open hv (hy rfl)⟩
    change z = w at he
    exact disjoint_left.mp hd (show mk z ∈ U from hz) (he.symm ▸ (show mk w ∈ V from hw))
  subst b
  have spec (z : X) (hz : mk z ⤳ a) : z ⤳ mkSection a :=
    (mk_eq_mk.mp (mk_mkSection (mk z)).symm).specializes.trans (hz.map continuous_mkSection)
  exact ⟨mkSection a, (spec x hxa).mem_closure, (spec y hyb).mem_closure⟩

/-- Local injective path connectedness and connectedness suffice for splicing. -/
theorem paths [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X]
    (h : CountableClosedPointSeparation X) (hc : CompactPointClosures X) :
    InjectivelyPathConnectedSpace X :=
  injectivelyPathConnectedSpace_of_closure_diagonal (h.diagonal hc)

end TopologyByExample.CountableClosedPointSeparation
