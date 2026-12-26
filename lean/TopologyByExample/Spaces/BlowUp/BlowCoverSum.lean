/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SmallCover.CubePower
public import TopologyByExample.Spaces.BlowUp.BlowTubeInvariants
public import TopologyByExample.Theorems.ManifoldHomotopyDimension
import TopologyByExample.Theorems.CWLefschetz

/-!
# Closed rationally acyclic manifolds containing face-complex retracts

Take a power of the four-dimensional small cover and add the pair
manifold of a finite order in the matching dimension. The new manifold
retains rational acyclicity whenever the order complex is rationally
acyclic. The face-order realisation is a retract, and the fundamental
group gains the fundamental group of the order complex as a free factor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped Monoid.Coprod

namespace TopologyByExample.BlowUp.Around.CoverSum

open McCord CWComplexes CubeManifold LocalModels

variable (P : Type) [PartialOrder P] [Fintype P] [PathConnectedSpace (Realization P)] (r : ℕ)

/-- One less than the required power of the small cover. -/
def index := Fintype.card P / 4 + r

/-- The first summand in the connected sum. -/
abbrev Base := Power.Space (index P r)

omit [PartialOrder P] [PathConnectedSpace (Realization P)] in
theorem dim : 4 * (index P r + 1) = 2 * (m P r + 1) := by unfold m index; omega

/-- The power of the marked cube has the dimension of the pair manifold. -/
def disk : {b : Ball (Base P r) (m P r + 1) // Nonempty (Outside b)} :=
  (small_marked.power (index P r)).ball (dim P r)

/-- Use the product cell decomposition outside the chosen disk. -/
def outside : Outside (disk P r).val := (disk P r).property.some

/-- The connected sum of the small cover power with the pair manifold. -/
abbrev Space := Sum.Space P r (outside P r)

attribute [local instance] Power.homogeneous Power.path Power.rational

theorem compact : CompactSpace (Space P r) := Sum.compact P r (outside P r)

theorem cw : CWComplexSpace (Space P r) := Sum.cw P r (outside P r)

theorem path : PathConnectedSpace (Space P r) := Sum.path P r (outside P r)

theorem homogeneous : HomogeneousSpace (Space P r) := Sum.homogeneous P r (outside P r)

theorem manifold : Manifold false (Space P r) := Sum.manifold P r (outside P r)

theorem chart (x : Space P r) : At x (Fin (2 * m P r + 1 + 1) → ℝ) :=
  Sum.chart P r (outside P r) x

/-- The realised order of nonempty chains of the original order is a retract. -/
theorem retract :
    ∃ (s : C(Realization (CWTube.Faces (core P r)), Space P r))
      (p : C(Space P r, Realization (CWTube.Faces (core P r)))), Function.LeftInverse p s :=
  ⟨_, _, Sum.left_inverse P r (outside P r)⟩

/-- The new manifold inherits any obstruction to asphericity of the order complex. -/
theorem not_aspherical (h : ¬AsphericalSpace (Realization P)) : ¬AsphericalSpace (Space P r) :=
  fun _ ↦ h (Sum.aspherical P r (outside P r))

/-- Integral homology torsion in the original order complex is preserved. -/
theorem torsion (h : ¬TorsionFreeHomologySpace (Realization P)) :
    ¬TorsionFreeHomologySpace (Space P r) :=
  fun _ ↦ h (Sum.torsion P r (outside P r))

/-- The two fundamental groups enter as free factors. -/
theorem pi (z : Space P r) (x : Base P r) (p : Realization P) :
    Nonempty (FundamentalGroup (Space P r) z ≃*
      (FundamentalGroup (Base P r) x ∗ FundamentalGroup (Realization P) p)) :=
  Sum.pi P r (outside P r) z x p

/-- For a simply connected input, the group of the power is unchanged. -/
theorem pi_of_simple [SimplyConnectedSpace (Realization P)] (z : Space P r) (x : Base P r) :
    Nonempty (FundamentalGroup (Space P r) z ≃* FundamentalGroup (Base P r) x) :=
  Sum.pi_of_simple P r (outside P r) z x

attribute [local instance] compact cw path

local instance : T2Space (Space P r) := CWComplexSpace.t2

theorem nonabelian : ¬AbelianFundamentalGroupSpace (Space P r) := by
  obtain ⟨e⟩ := pi P r (Classical.arbitrary _) (Classical.arbitrary _) (Classical.arbitrary _)
  intro h
  apply Power.nonabelian (index P r)
  rcases (FreeProductGroup.abelian e).mp h with h' | h'
  · have := h'.1
    exact simplyConnected_abelianFundamentalGroup
  · exact h'.2

theorem torsionFree_iff :
    TorsionFreeFundamentalGroupSpace (Space P r) ↔
      TorsionFreeFundamentalGroupSpace (Realization P) := by
  obtain ⟨e⟩ := pi P r (Classical.arbitrary _) (Classical.arbitrary _) (Classical.arbitrary _)
  exact (FreeProductGroup.torsionFree e).trans (and_iff_right (Power.torsionFree _))

/-- Mod-two top homology distinguishes the parameters. -/
theorem parameter {s : ℕ} (e : ContinuousMap.HomotopyEquiv (Space P r) (Space P s)) : r = s := by
  have he := dimension_eq_of_homotopyEquiv (d := 2 * m P r + 1) (k := 2 * m P s + 1)
    (by omega) (by omega) (chart P r) (chart P s) e
  unfold m at he
  omega

variable (hp : RationallyAcyclicSpace (Realization P))

include hp

/-- The connected sum is rationally acyclic. -/
theorem rational : RationallyAcyclicSpace (Space P r) :=
  Sum.rational P r (outside P r) hp

/-- Every continuous self-map fixes a point. -/
theorem fixed : FixedPointProperty (Space P r) := by
  have := rational P r hp
  exact cw_compact_rationallyAcyclic_fixedPointProperty

/-- The first integral homology cannot vanish, since this would give
a rational orientation class. -/
theorem not_first : ¬TrivialFirstHomologySpace (Space P r) := by
  intro h
  exact (not_nontrivial_iff_subsingleton.mpr
    ((rational P r hp).vanish (2 * m P r + 1 + 1) (by omega)))
    (Fundamental.top_of_trivialFirstHomology ℚ (by omega) (chart P r))

end TopologyByExample.BlowUp.Around.CoverSum
