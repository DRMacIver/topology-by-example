/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FlatCells
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.Theorems.LeafBundle024
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.SingularHomologyHurewicz
import Mathlib.Topology.Homotopy.Lifting

/-!
# The flat manifold of a free group of grid automorphisms

The quotient of a real vector space by a free group of automorphisms of the integer grid is a
closed manifold covered by the vector space. It is therefore homogeneous and aspherical, and
its fundamental group is the given group up to inversion. If the group is perfect then the
first homology vanishes.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.OpenProblems.Resolved.FlatGrid

/-- A perfect group has no nontrivial homomorphism to a commutative group. -/
theorem hom_trivial {G A : Type} [Group G] [CommGroup A] (h : commutator G = ⊤) (f : G →* A)
    (g : G) : f g = 1 := by
  have h1 := Group.Abelianization.commutator_le_ker f
  rw [h] at h1
  exact h1 (Subgroup.mem_top g)

variable (I N : Type) [Group N] [MulAction N (I → ℝ)] [Finite I] [Grid I N]

theorem fixed : LocalModels.Fixed false (Orbits I N) := by
  have := Fintype.ofFinite I
  refine ⟨Fintype.card I, fun x ↦ ?_⟩
  obtain ⟨u, rfl⟩ := (covering (I := I) (N := N)).surjective x
  obtain ⟨f, hf, hp⟩ := (covering (I := I) (N := N)).isCoveringMap.isLocalHomeomorph u
  let e : (I → ℝ) ≃ₜ (Fin (Fintype.card I) → ℝ) :=
    Homeomorph.piCongrLeft (Y := fun _ ↦ ℝ) (Fintype.equivFin I)
  have h : LocalModels.At (proj (N := N) u) (Fin (Fintype.card I) → ℝ) := by
    refine ⟨f.symm.trans e.toOpenPartialHomeomorph, ?_⟩
    rw [hp, OpenPartialHomeomorph.trans_source]
    exact ⟨f.map_source hf, mem_univ _⟩
  exact h

theorem homogeneous : HomogeneousSpace (Orbits I N) := LocalModels.homogeneous (fixed I N)

theorem aspherical : AsphericalSpace (Orbits I N) := by
  have : AsphericalSpace (I → ℝ) := CWComplexes.contractible_aspherical
  exact CWComplexes.isCoveringMap_aspherical_of_aspherical
    (covering (I := I) (N := N)).isCoveringMap covering.surjective

/-- The first homology vanishes when the group is perfect. -/
theorem first (h : commutator N = ⊤) : TrivialFirstHomologySpace (Orbits I N) := by
  let x : Orbits I N := proj 0
  let e := (covering (I := I) (N := N)).fundamentalGroupEquiv (x := x) ⟨0, rfl⟩
  have key (a : FundamentalGroup (Orbits I N) x) :
      Group.Abelianization.of a = 1 := by
    let f : N →* Group.Abelianization (FundamentalGroup (Orbits I N) x) :=
      { toFun n := Group.Abelianization.of (e.symm (MulOpposite.op n))
        map_one' := by simp
        map_mul' m n := by rw [MulOpposite.op_mul, map_mul, map_mul, mul_comm] }
    have h1 := hom_trivial h f (e a).unop
    change Group.Abelianization.of (e.symm (e a)) = 1 at h1
    rwa [e.symm_apply_apply] at h1
  have : Subsingleton (Group.Abelianization (FundamentalGroup (Orbits I N) x)) := by
    refine ⟨fun a b ↦ ?_⟩
    obtain ⟨a, rfl⟩ := Group.Abelianization.surjective_of _ a
    obtain ⟨b, rfl⟩ := Group.Abelianization.surjective_of _ b
    rw [key, key]
  have h2 : Subsingleton (Multiplicative (SingularHomology ℤ (Orbits I N) 1)) :=
    (hurewiczH1 x).symm.toEquiv.subsingleton
  exact ⟨h2⟩

omit [Finite I] in
theorem nontrivial [Finite I] [Nonempty I] : ¬Subsingleton (Orbits I N) := by
  intro h
  obtain ⟨g, hg⟩ := proj_eq.mp (h.elim (proj (N := N) (0 : I → ℝ)) (proj fun _ ↦ 1 / 2))
  obtain ⟨σ, e, t, H⟩ := Grid.form (I := I) g
  let i := Classical.arbitrary I
  have h1 := H 0 i
  rw [hg, Pi.zero_apply, mul_zero, zero_add] at h1
  have h2 : ((2 * t i : ℤ) : ℝ) = ((1 : ℤ) : ℝ) := by
    push_cast
    rw [← h1]
    norm_num
  have h3 : 2 * t i = 1 := by exact_mod_cast h2
  omega

/-- A perfect free group of grid automorphisms gives a homogeneous aspherical complex with
vanishing first homology. -/
theorem exists_space [Nonempty I] (h : commutator N = ⊤) :
    FrontierMined.CWObstructionRowMUA11641 :=
  ⟨Orbits I N, inferInstance, cwComplexSpace I N, inferInstance, inferInstance,
    aspherical I N, first I N h, nontrivial I N, homogeneous I N⟩

end TopologyByExample.OpenProblems.Resolved.FlatGrid
