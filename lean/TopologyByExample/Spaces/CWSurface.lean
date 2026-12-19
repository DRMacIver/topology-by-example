/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSurfaceBase
public import TopologyByExample.Spaces.CWSurfaceAsph
public import TopologyByExample.Spaces.CWSurfaceCharts
public import TopologyByExample.Spaces.CWSurfaceHomology
public import TopologyByExample.Spaces.CWSurfaceLinks
public import TopologyByExample.Spaces.CWHigmanDoubleSymmetry
public import TopologyByExample.Theorems.OrderRealizationCW
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.CWTorus
public import TopologyByExample.Theorems.CWLefschetz

/-!
# Two closed aspherical surfaces with free involutions

The order complexes have cyclic vertex links. Plane charts on their open
stars make them compact connected surfaces without boundary. Both have
Euler characteristic minus two. Reversing one circle introduces torsion
in homology. Both surfaces admit a free involution.

Exchange the two theta graphs and permute their last two edges. In the
untwisted case also exchange the vertices of each graph. This interchanges
the last two circles. The first circle is preserved and turns through half a
turn, since either the gluing or the graph map exchanges its vertices.
No point of the finite order is fixed. A fixed point in the realisation
would give an invariant nonempty chain, so the realisation action is free.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWSurface

open FinitePoset FinitePoset.DoubleCylinder CWComplexes

variable (twisted : Bool)

/-- The cells are the open simplices, indexed by chains. -/
theorem cw : CWComplexSpace (Space twisted) := McCord.Realization.cwComplexSpace

/-- A finite number of closed simplices covers the complex. -/
theorem compact : CompactSpace (Space twisted) := McCord.compactSpace_realization

/-- Each circle joins the two theta graphs. -/
theorem pathConnected : PathConnectedSpace (Space twisted) :=
  ((comparison twisted).pathConnectedSpace_iff.trans
    (upper twisted).pathConnectedSpace_iff).mpr (modelConnected twisted)

/-- Path connectedness gives connectedness. -/
theorem connected : PreconnectedSpace (Space twisted) :=
  have := pathConnected twisted
  inferInstance

/-- Permute the edges labelled one and two, also swapping vertices in the
untwisted case. -/
def targetSwap (x : Θ) : Θ :=
  let idx (b : Bool) (a : Θ) :=
    (if b then [0, 1, 2, 4, 3] else [1, 0, 2, 4, 3]).getD a.val 0
  ⟨idx twisted x, (show ∀ b a, idx b a < theta.n by decide +kernel) twisted x⟩

/-- Half-turn on the first circle, exchange of the last two circles with
their two edges reversed. -/
def sourceSwap (x : A) : A :=
  let idx (b : Bool) (a : A) :=
    (if b then [1, 0, 3, 2, 8, 9, 11, 10, 4, 5, 7, 6]
      else [1, 0, 3, 2, 9, 8, 11, 10, 5, 4, 7, 6]).getD a.val 0
  ⟨idx twisted x, (show ∀ b a, idx b a < seams.n by decide +kernel) twisted x⟩

/-- The permutation of the face order exchanges the two theta graphs. -/
def swap : Model twisted → Model twisted
  | left x => right (targetSwap twisted x)
  | right x => left (targetSwap twisted x)
  | mid x => mid (sourceSwap twisted x)

/-- Each exchange has order two. -/
theorem swap_twice (x : Model twisted) : swap twisted (swap twisted x) = x := by
  have ht : ∀ b a, targetSwap b (targetSwap b a) = a := by decide +kernel
  have hs : ∀ b a, sourceSwap b (sourceSwap b a) = a := by decide +kernel
  cases x <;> simp only [swap, ht, hs]

/-- The only circle mapped to itself turns through half a turn. -/
theorem swap_ne (x : Model twisted) : swap twisted x ≠ x := by
  have hs : ∀ b a, sourceSwap b a ≠ a := by decide +kernel
  cases x with
  | left _ => exact fun h ↦ nomatch h
  | right _ => exact fun h ↦ nomatch h
  | mid c => exact fun h ↦ hs twisted c (mid.inj h)

/-- The two incidence maps are exchanged, preserving all face relations. -/
theorem swap_order (x y : Model twisted) : swap twisted x ≤ swap twisted y ↔ x ≤ y := by
  have ht : ∀ b u v, targetSwap b u ≤ targetSwap b v ↔ u ≤ v := by decide +kernel
  have hs : ∀ b u v, sourceSwap b u ≤ sourceSwap b v ↔ u ≤ v := by decide +kernel
  have h₁ : ∀ b a, g b (sourceSwap b a) = targetSwap b (f a) := by decide +kernel
  have h₂ : ∀ b a, f (sourceSwap b a) = targetSwap b (g b a) := by decide +kernel
  cases x <;> cases y <;> try exact Iff.rfl
  · exact ht _ _ _
  · rename_i a c
    change targetSwap twisted a ≤ g twisted (sourceSwap twisted c) ↔ a ≤ f c
    rw [h₁, ht]
  · exact ht _ _ _
  · rename_i a c
    change targetSwap twisted a ≤ f (sourceSwap twisted c) ↔ a ≤ g twisted c
    rw [h₂, ht]
  · exact hs _ _ _

/-- The induced involution acts freely on the order complex. -/
theorem exists_free : ∃ e : Space twisted ≃ₜ Space twisted,
    (∀ z, e (e z) = z) ∧ ∀ z, e z ≠ z :=
  CWHigmanDouble.free_realization (swap twisted) (swap_twice twisted)
    (swap_order twisted) (swap_ne twisted)

/-- A fixed-point-free involution of the surface. -/
def free : Space twisted ≃ₜ Space twisted := (exists_free twisted).choose

/-- The involution has square the identity. -/
theorem free_twice (z : Space twisted) : free twisted (free twisted z) = z :=
  (exists_free twisted).choose_spec.1 z

/-- The involution moves every point. -/
theorem free_ne (z : Space twisted) : free twisted z ≠ z :=
  (exists_free twisted).choose_spec.2 z

/-- The involution witnesses failure of the homeomorphism fixed-point property. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty (Space twisted) := by
  intro h
  obtain ⟨z, hz⟩ := h.out (free twisted)
  exact free_ne twisted z hz

/-- Forgetting the inverse gives a continuous self-map with no fixed point. -/
theorem fpp : ¬FixedPointProperty (Space twisted) :=
  fun _ ↦ hfpp twisted HomeoGroups.fixedPointProperty_hfpp

/-- Each orbit of this involution contains two distinct points. -/
theorem nontrivial : Nontrivial (Space twisted) :=
  have := pathConnected twisted
  let z := Classical.arbitrary (Space twisted)
  ⟨free twisted z, z, free_ne twisted z⟩

attribute [local instance] cw compact pathConnected connected asph

/-- The open star of any vertex supporting a point gives a plane chart there. -/
theorem charts (z : Space twisted) : LocalModels.At z (Fin 2 → ℝ) :=
  CWSurfaceCharts.charts (links twisted) z

/-- Each surface is a manifold without boundary. -/
theorem manifold : LocalModels.Manifold false (Space twisted) :=
  CWSurfaceCharts.manifold (links twisted)

/-- Chart neighbourhoods and connectedness give homogeneity. -/
theorem homogeneous : HomogeneousSpace (Space twisted) :=
  CWSurfaceCharts.homogeneous (links twisted)

/-- Transitivity leaves just one orbit. -/
theorem orbits : FinitelyManyOrbitsSpace (Space twisted) :=
  have := homogeneous twisted
  HomeoGroups.homogeneous_finitelyManyOrbits

/-- Compact asphericity rules out torsion in the fundamental group. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace (Space twisted) :=
  cw_compact_connected_aspherical_torsionFree

/-- The involution rules out rational acyclicity by Lefschetz. -/
theorem notRational : ¬RationallyAcyclicSpace (Space twisted) :=
  fun _ ↦ fpp twisted cw_compact_rationallyAcyclic_fixedPointProperty

/-- An abelian fundamental group would force Euler characteristic zero
since the first homology is nontrivial. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace (Space twisted) := by
  intro h
  refine euler twisted (cw_abelian_aspherical_eulerZero fun _ ↦ ?_)
  have : AcyclicSpace (Space twisted) := contractible_acyclic
  exact first twisted acyclic_trivialFirstHomology

/-- A finite torsion-free group would be trivial. -/
theorem infinite : ¬FiniteFundamentalGroupSpace (Space twisted) := by
  intro h
  have := torsionFree twisted
  have : SimplyConnectedSpace (Space twisted) := pathConnected_finite_torsionFree_simplyConnected
  exact nonabelian twisted simplyConnected_abelianFundamentalGroup

end TopologyByExample.CWSurface
