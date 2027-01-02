/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CayleyTopology
public import TopologyByExample.Spaces.CayleyExamples
import TopologyByExample.Spaces.CayleyAction
import TopologyByExample.Theorems.HomeomorphismPieces.StoneCechHomeomorphisms

/-!
# The Stone–Čech compactification of a network with two homeomorphisms

We consider a connected separable metrizable network whose homeomorphism group has two elements. Its
nodes are the two elements of the group, which are interchanged, and `n` further nodes, which are
fixed. The Stone–Čech compactification of the network is a nonmetrizable continuum with a
homeomorphism group of order two. If `n = 1`, then both homeomorphisms have a fixed point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open StoneCechHomeomorphisms

/-- The Stone–Čech compactification of the network for the group of order two with `n` fixed
nodes. -/
abbrev CayleyStoneCech (n : ℕ) : Type :=
  StoneCech (Cayley.Space (Multiplicative (ZMod 2)) n ℕ false)

namespace CayleyStoneCech

variable (n : ℕ)

private abbrev Network : Type := Cayley.Space (Multiplicative (ZMod 2)) n ℕ false

private instance : MetrizableSpace (Network n) := Cayley.metrizable _ n ℕ

private theorem network_not_compact : ¬CompactSpace (Network n) := Cayley.noncompact _ n ℕ false

instance : Nonempty (CayleyStoneCech n) :=
  ⟨stoneCechUnit (Cayley.origin (Multiplicative (ZMod 2)) n ℕ false)⟩

/-- The network with one fixed vertex is metrizable, separable and connected, but not compact. It
has exactly two homeomorphisms. The second one interchanges the edges with the same label, preserves
the points of the rigid square, interchanges the two vertices that belong to the group and fixes the
other vertex. -/
theorem network :
    let P := Cayley.graph (Multiplicative (ZMod 2)) 1 ℕ false
    let s : Multiplicative (ZMod 2) := .ofAdd 1
    MetrizableSpace P.Space ∧ SeparableSpace P.Space ∧ ConnectedSpace P.Space ∧
      ¬CompactSpace P.Space ∧ ∃ h : P.Space ≃ₜ P.Space, h ≠ .refl _ ∧
        (∀ f : P.Space ≃ₜ P.Space, f = .refl _ ∨ f = h) ∧
        (∀ g l x, h (P.put (g, l) x) = P.put (s * g, l) x) ∧
        h (P.vertex (.inl 1)) = P.vertex (.inl s) ∧ h (P.vertex (.inl s)) = P.vertex (.inl 1) ∧
        h (P.vertex (.inr 0)) = P.vertex (.inr 0) := by
  intro P s
  have hb := Cayley.shift_bijective (Multiplicative (ZMod 2)) 1 ℕ false
  have h1 (a) (v) : Cayley.shift _ 1 ℕ false a (P.vertex v) = P.vertex (Cayley.slide _ 1 a v) :=
    Cayley.shift_vertex (Multiplicative (ZMod 2)) 1 ℕ false a v
  have h2 (a : Multiplicative (ZMod 2)) : a = 1 ∨ a = s := by
    revert a
    decide
  have h3 : Cayley.shift (Multiplicative (ZMod 2)) 1 ℕ false 1 = .refl _ := by
    obtain ⟨a, ha⟩ := hb.2 (.refl _)
    have h4 : P.vertex (.inl a) = P.vertex (.inl 1) :=
      (Cayley.shift_origin (Multiplicative (ZMod 2)) 1 ℕ false a).symm.trans
        (DFunLike.congr_fun ha _)
    rw [← Sum.inl_injective (P.vertex_injective h4)]
    exact ha
  have hs : s ≠ 1 := by decide
  have : Countable (Cayley.Arrows (Multiplicative (ZMod 2)) 1 ℕ) := inferInstance
  refine ⟨Cayley.metrizable _ 1 ℕ, ?_, ?_, Cayley.noncompact _ 1 ℕ false,
    Cayley.shift _ 1 ℕ false s, fun h ↦ hs (hb.1 (h.trans h3.symm)), fun f ↦ ?_,
    fun g l x ↦ Cayley.shift_put _ 1 ℕ false s (g, l) x, ?_, ?_, ?_⟩
  · have := RigidSquare.secondCountableTopology
    have h4 : IsSeparable (⋃ e, range (P.put e)) :=
      .iUnion fun e ↦ isSeparable_range (P.continuous_put e)
    have h5 : ⋃ e, range (P.put e) = univ := eq_univ_of_forall fun z ↦ by
      obtain ⟨e, x, h⟩ := P.edge_cases z
      exact mem_iUnion.2 ⟨e, x, h⟩
    rw [h5] at h4
    have := Cayley.metrizable (Multiplicative (ZMod 2)) 1 ℕ
    exact isSeparable_univ_iff.1 h4
  · have := Cayley.connected (Multiplicative (ZMod 2)) 1 ℕ false
    exact ⟨inferInstance⟩
  · obtain ⟨a, rfl⟩ := hb.2 f
    rcases h2 a with rfl | rfl
    · exact .inl h3
    · exact .inr rfl
  · exact (h1 s _).trans (congrArg (fun a ↦ P.vertex (.inl a)) (by decide : s * 1 = s))
  · exact (h1 s _).trans (congrArg (fun a ↦ P.vertex (.inl a)) (by decide : s * s = 1))
  · exact h1 s _

/-- The space is compact. -/
theorem compactSpace : CompactSpace (CayleyStoneCech n) := inferInstance

/-- The space is Hausdorff. -/
theorem t2Space : T2Space (CayleyStoneCech n) := inferInstance

/-- The space is connected. -/
theorem preconnectedSpace : PreconnectedSpace (CayleyStoneCech n) :=
  have : PreconnectedSpace (Network n) := Cayley.connected _ n ℕ false
  denseRange_stoneCechUnit.preconnectedSpace continuous_stoneCechUnit

/-- The space is not metrizable. -/
theorem not_metrizable : ¬MetrizableSpace (CayleyStoneCech n) :=
  not_metrizableSpace (network_not_compact n)

/-- The homeomorphism group is finite. -/
theorem finiteHomeo : FiniteHomeomorphismGroup (CayleyStoneCech n) :=
  have : Finite (Network n ≃ₜ Network n) := (Cayley.homeo_finite _ n ℕ false).out
  ⟨finite_homeomorph⟩

/-- The homeomorphism group is not trivial. -/
theorem not_rigid : ¬RigidSpace (CayleyStoneCech n) :=
  not_rigidSpace (Cayley.homeo_nontrivial _ n ℕ false)

/-- The homeomorphism group is abelian. -/
theorem abelian : AbelianHomeomorphismGroup (CayleyStoneCech n) :=
  StoneCechHomeomorphisms.abelian (Cayley.homeo_abelian _ n ℕ false mul_comm)

/-- If there is one fixed node, then every homeomorphism has a fixed point. -/
theorem fixedPoint : HomeomorphismFixedPointProperty (CayleyStoneCech 1) :=
  StoneCechHomeomorphisms.fixedPoint (Cayley.fixed _ ℕ false)

/-- The space is not countable dense homogeneous. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace (CayleyStoneCech n) :=
  have : SeparableSpace (Network n) := Cayley.separable _ n ℕ false
  not_countableDenseHomogeneousSpace (network_not_compact n)

end CayleyStoneCech

end TopologyByExample
