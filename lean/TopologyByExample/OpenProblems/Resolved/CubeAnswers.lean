/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeGraph
public import TopologyByExample.OpenProblems.Resolved.CubeCells
public import TopologyByExample.OpenProblems.Resolved.CubeAspherical
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Theorems.CWLefschetz
import TopologyByExample.Theorems.CWTorsion
import TopologyByExample.Theorems.CwManifoldAcyclic
import TopologyByExample.Theorems.WeakSphere
import TopologyByExample.Theorems.LeafBundle024
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# A closed aspherical manifold which is rationally acyclic

There is a closed connected aspherical manifold of dimension four all of whose rational
homology vanishes in positive degrees. It is the quotient of the cubical space of a graph on
eleven vertices, a flag triangulation of the three-sphere, by a finite group of sign changes
acting freely;
this is a small cover in the sense of Davis and Januszkiewicz. As a closed connected manifold
it is homogeneous.

By the Lefschetz theorem every continuous self-map has a fixed point. The fundamental group
is infinite: it is torsion-free because the space is a finite-dimensional aspherical complex,
so if it were finite, the space would be simply connected and hence acyclic, which no closed
manifold with more than one point is.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CubeManifold

open CWComplexes

/-- The colours of the vertices of a clique are independent. -/
theorem group_free : Free graph group := by
  have key : ∀ s : Finset Vert, (∀ u ∈ s, ∀ v ∈ s, u ≠ v → graph u v) →
      (∀ i, Even {v ∈ s | colour v i = true}.card) → s = ∅ := by
    decide +kernel
  intro g hg hc
  have hs := key {v | g v ≠ 1} (fun u hu v hv huv ↦ hc u v huv (by simpa using hu)
    (by simpa using hv)) fun i ↦ ?_
  · funext v
    by_contra hv
    have : v ∈ ({v | g v ≠ 1} : Finset Vert) := by simpa using hv
    rw [hs] at this
    simp at this
  · have h := hg i
    have hp : ∏ v, (if colour v i then g v else 1) =
        ∏ v, if (g v ≠ 1 ∧ colour v i = true) then (-1 : ℤˣ) else 1 := by
      refine Finset.prod_congr rfl fun v _ ↦ ?_
      rcases Int.units_eq_one_or (g v) with e | e <;> simp [e]
    rw [hp, ← Finset.prod_filter, Finset.prod_const] at h
    rw [Finset.filter_filter]
    by_contra ho
    rw [Nat.not_even_iff_odd] at ho
    rw [ho.neg_one_pow] at h
    exact absurd h (by decide)

/-- Every set of vertices is the support of a linear functional or is detected by the group. -/
theorem characters (S : Set Vert) : (∃ g ∈ group, ∃ s : Finset Vert, (∀ v, v ∈ s ↔ v ∈ S) ∧
    ∏ v ∈ s, g v = -1) ∨ ∀ n, 1 ≤ n → Vanish graph univ S n := by
  classical
  have key : ∀ s : Finset Vert, (∃ W ∈ words, ∏ v ∈ s, word W v = -1) ∨
      s ∈ table.map Prod.fst := by
    decide +kernel
  let s : Finset Vert := {v | v ∈ S}
  have hs (v : Vert) : v ∈ s ↔ v ∈ S := by simp [s]
  rcases key s with ⟨W, hW, hp⟩ | h
  · exact Or.inl ⟨word W, word_mem W hW, s, hs, hp⟩
  · right
    intro n hn
    obtain ⟨p, hp, hps⟩ := List.mem_map.mp h
    have := vanish_of_check p.1 p.2 Finset.univ (table_check p hp) n hn
    rw [hps, show (↑s : Set Vert) = S from Set.ext hs, Finset.coe_univ] at this
    exact this

/-- The manifold. -/
abbrev Small : Type := Base graph group

theorem small_cw : CWComplexSpace Small := cwComplexSpace group_free

theorem small_rational : RationallyAcyclicSpace Small :=
  rationallyAcyclic group_free characters

theorem small_aspherical : AsphericalSpace Small :=
  base_aspherical (fun _ _ ↦ rel_symm) group_free

theorem small_manifold : LocalModels.Manifold false Small := base_manifold group_free fanHomeo

theorem small_connected : PathConnectedSpace Small := small_rational.pathConnected

theorem small_homogeneous : HomogeneousSpace Small := by
  have := small_connected
  exact LocalModels.homogeneous (LocalModels.dimension small_manifold)

theorem small_nontrivial : ¬Subsingleton Small := by
  intro h
  have he : proj group (⟨1, one_mem⟩ : Full graph) = proj group
      ⟨Function.update 1 0 0, by
        refine mem_of_clique {0} (fun v ↦ ?_) (fun v hv ↦ absurd (mem_univ v) hv)
          (fun u hu v hv huv ↦ absurd (hu.trans hv.symm) huv) fun v hv ↦ ?_
        · by_cases e : v = 0
          · subst e; simp
          · simp [e]
        · by_contra e
          exact hv (by simp [show v ≠ 0 from e])⟩ := h.elim _ _
  obtain ⟨g, hg⟩ := MulAction.orbitRel_apply.mp (Quotient.exact he)
  have := congrArg abs (congrFun (congrArg Subtype.val hg) 0)
  change |(g.val • (⟨Function.update 1 0 0, _⟩ : Full graph)).val 0| = |(1 : ℝ)| at this
  rw [smul_val, abs_mul, unit_abs, one_mul] at this
  simp at this

theorem small_infinite : ¬FiniteFundamentalGroupSpace Small := by
  intro h
  have := small_connected
  have := small_cw
  have := small_aspherical
  have : TorsionFreeFundamentalGroupSpace Small := cw_compact_connected_aspherical_torsionFree
  have : SimplyConnectedSpace Small := pathConnected_finite_torsionFree_simplyConnected
  exact LocalModels.Manifold.not_acyclic small_manifold small_nontrivial
    LocalHomotopy.acyclic_of_simple

/-- A nontrivial rationally acyclic homogeneous aspherical finite complex exists. -/
theorem op11645 : FrontierMined.CWObstructionRowMUA11645 := by
  have := small_connected
  exact ⟨Small, inferInstance, small_cw, inferInstance, inferInstance, small_aspherical,
    small_rational, small_nontrivial, small_homogeneous⟩

/-- A homogeneous finite complex with infinite fundamental group can have the fixed point
property. -/
theorem op11637 : FrontierMined.CWObstructionRowMUA11637 := by
  have := small_connected
  have := small_cw
  have := small_rational
  have hf : FixedPointProperty Small := cw_compact_rationallyAcyclic_fixedPointProperty
  refine ⟨Small, inferInstance, small_cw, inferInstance, inferInstance, small_infinite,
    small_homogeneous, ?_⟩
  exact ⟨fun h ↦ hf.out h h.continuous⟩

end TopologyByExample.OpenProblems.Resolved.CubeManifold
