/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CompactRecolour
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.FiniteCovers

/-!
# Small essential loops in two-point extensions

The pseudocircle on any two original points of a countable T₁ space
and the two isolated tips supports an essential loop. A nullhomotopy
could be recoloured to give a nullhomotopy in the pseudocircle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TwoOpenPoints

open Pseudocircle

private theorem exists_loop : ∃ p : Path a₀ a₀, ¬ p.Homotopic (Path.refl a₀) := by
  by_contra! h
  obtain ⟨e⟩ := Pseudocircle.fundamentalGroup a₀
  obtain ⟨u, hu⟩ := exists_ne (1 : Multiplicative ℤ)
  obtain ⟨v, hv⟩ := e.surjective u
  have ho (w : Path.Homotopic.Quotient a₀ a₀) : FundamentalGroup.fromPath w = 1 :=
    Quotient.inductionOn w fun p ↦ congrArg FundamentalGroup.fromPath
      (Quotient.sound (h p))
  exact hu (hv.symm.trans ((congrArg e (ho v.toPath)).trans e.map_one))

variable {X : Type*} [TopologicalSpace X] [T1Space X]

private theorem loop_essential (ht : PartitionTest X (unitInterval × unitInterval))
    {x y : X} (hne : x ≠ y) (p : Path a₀ a₀)
    (hp : ¬ p.Homotopic (Path.refl a₀)) :
    ¬ (p.map (corners x y).continuous).Homotopic (Path.refl (old x)) := by
  rintro ⟨H⟩
  obtain ⟨g, hg⟩ := recolour_of_partitionTest ht H.continuous hne
  exact hp ⟨{
    toFun := g
    continuous_toFun := g.continuous
    map_zero_left := fun t ↦ hg _ _ (H.apply_zero t)
    map_one_left := fun t ↦ hg _ _ (H.apply_one t)
    prop' := fun t u hu ↦ hg _ _ (H.prop' t u hu)
  }⟩

/-- Under the partition test, each nonisolated point has arbitrarily small
loops that remain essential in the whole extension. -/
theorem not_semiSimple_of_partitionTest (ht : PartitionTest X (unitInterval × unitInterval))
    (h : ¬ DiscreteTopology X) :
    ¬ LocalHomotopy.SemiSimple (TwoOpenPoints X) := by
  intro hsemi
  obtain ⟨x, hx⟩ := not_forall.mp (mt discreteTopology_iff_isOpen_singleton.mpr h)
  obtain ⟨U, hu, hc⟩ := hsemi (old x)
  obtain ⟨V, hsub, ho, hxv⟩ := mem_nhds_iff.mp hu
  have hn : ¬ old ⁻¹' V ⊆ {x} := by
    intro hs
    have he := hs.antisymm (singleton_subset_iff.mpr hxv)
    exact hx (he ▸ ho.1)
  obtain ⟨y, hy, hyx⟩ := not_subset.mp hn
  obtain ⟨p, hp⟩ := exists_loop
  have hi (z : Pseudocircle) : corners x y z ∈ U := by
    apply hsub
    cases z with
    | a₀ => exact hxv
    | a₁ => exact hy
    | b₀ => exact ho.2 x hxv false
    | b₁ => exact ho.2 x hxv true
  exact loop_essential ht (Ne.symm hyx) p hp (hc _ fun t ↦ hi (p t))

/-- For countable nondiscrete T₁ spaces the extension is not semilocally simply connected. -/
theorem not_semiSimple_of_countable [Countable X] (h : ¬ DiscreteTopology X) :
    ¬ LocalHomotopy.SemiSimple (TwoOpenPoints X) :=
  not_semiSimple_of_partitionTest partitionTest_countable h

end TopologyByExample.TwoOpenPoints
