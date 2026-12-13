/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Wip.FiniteT0FullWedgeComponents
public import TopologyByExample.Wip.FiniteT0FullWedgeRetract

/-!
# Wedges of aspherical spaces along an open point

Let `W` be the union of open sets `A` and `B` meeting exactly in a point `p`, and let `E → W` be a
simply connected covering. Over `A` the covering restricts to a covering of `A`; since `A` is a
retract of `W`, the fundamental group of `A` injects into that of `W`, so every path component of
the preimage of `A` is simply connected, and, as a covering space of `A`, aspherical when `A` is.
The preimages of `A` and `B` therefore have no positive-degree homology, while their intersection
is the fibre over `p`, which is discrete. The Mayer–Vietoris sequence shows that `E` has no
homology in degrees at least two, and in degree one it has none because it is simply connected.

So the universal cover of a wedge of aspherical spaces is acyclic. By the Hurewicz theorem a simply
connected acyclic space is aspherical; with that input the universal cover is aspherical, and then
so is `W`. The classical statement for CW complexes is the case of a graph of groups with trivial
edge groups in Hatcher, *Algebraic Topology*, Theorem 1B.11 (see Example 1B.10): a wedge of
`K(G, 1)` and `K(H, 1)` is a `K(G ∗ H, 1)` (statements checked, proof not checked against the
source). Here the universal cover is shown to be acyclic by Mayer–Vietoris. The Hurewicz theorem is
not yet available in this library, so it enters as an explicit hypothesis `hur` (it is
`TopologyByExample.HurewiczAcyclic` of `Wip/FiniteT0FullHurewiczStatement.lean`, restated here
to avoid depending on another work-in-progress file). The converse direction, that the pieces of
an aspherical wedge are aspherical, needs no hypothesis (`Wip/FiniteT0FullWedgeRetract.lean`).

For a finite T₀ space with the upper-set topology, an open wedge is a one-point union of two
spaces glued at a point that is maximal in each (`isOpenWedge_of_isUpperSet`). Gluing at a
minimal point gives the opposite order, whose weak homotopy type is the same.

## Main results

* `TopologyByExample.Wedge.IsOpenWedge.subsingleton_singularHomology_coveringSpace`: a simply
  connected covering of an open wedge of aspherical spaces has no homology in degrees `≥ 2`.
* `TopologyByExample.Wedge.IsOpenWedge.acyclicSpace_coveringSpace`: it is acyclic.
* `TopologyByExample.Wedge.IsOpenWedge.asphericalSpace`: given the Hurewicz input for the
  covering space, the open wedge of aspherical spaces is aspherical.
* `TopologyByExample.Wedge.IsOpenWedge.asphericalSpace_iff_of_finite`: for a path-connected
  finite T₀ space, given the Hurewicz input, an open wedge is aspherical exactly when both pieces
  are.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology CategoryTheory Limits

namespace TopologyByExample.Wedge

universe u v

section Covering

variable {E : Type u} {X : Type v} [TopologicalSpace E] [TopologicalSpace X] {π : E → X}

/-- A covering map is injective on homotopy classes of generalized loops of positive dimension. -/
theorem homotopic_of_isCoveringMap (hπ : IsCoveringMap π) {n : ℕ} (hn : 0 < n) {e : E}
    {f g : GenLoop (Fin n) E e}
    (h : GenLoop.Homotopic (mapGenLoop ⟨π, hπ.continuous⟩ f) (mapGenLoop ⟨π, hπ.continuous⟩ g)) :
    GenLoop.Homotopic f g := by
  have h0 : (fun _ : Fin n ↦ (0 : unitInterval)) ∈ Cube.boundary (Fin n) :=
    ⟨⟨0, hn⟩, Or.inl rfl⟩
  exact (hπ.homotopicRel_iff_comp (S := Cube.boundary (Fin n))
    ⟨_, h0, (f.property _ h0).trans (g.property _ h0).symm⟩).mpr h

end Covering

namespace IsOpenWedge

variable {W : Type u} [TopologicalSpace W] {A B : Set W} {p : W}
  {E : Type u} [TopologicalSpace E] {π : E → W}

/-- Over a piece of an open wedge, a simply connected covering has trivial homotopy groups in
every positive degree at every point. -/
theorem subsingleton_homotopyGroup_preimage (h : IsOpenWedge A B p) [hA : AsphericalSpace A]
    (hπ : IsCoveringMap π) [SimplyConnectedSpace E] (e : π ⁻¹' A) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n (π ⁻¹' A) e) := by
  have hπA : IsCoveringMap (A.restrictPreimage π) := hπ.restrictPreimage A
  rcases Nat.lt_or_ge n 2 with hn2 | hn2
  · obtain rfl : n = 1 := by omega
    refine ⟨fun x y ↦ ?_⟩
    obtain ⟨f, rfl⟩ := Quotient.exists_rep x
    obtain ⟨g, rfl⟩ := Quotient.exists_rep y
    apply Quotient.sound
    apply homotopic_of_isCoveringMap hπA zero_lt_one
    apply h.homotopic_of_incl
    have hE : Subsingleton (HomotopyGroup.Pi 1 E e.val) :=
      (HomotopyGroup.pi1EquivFundamentalGroup (x := e.val)).injective.subsingleton
    exact mapGenLoop_homotopic ⟨π, hπ.continuous⟩ (Quotient.exact
      (hE.elim (Quotient.mk _ (mapGenLoop (incl _) f)) (Quotient.mk _ (mapGenLoop (incl _) g))))
  · exact subsingleton_homotopyGroup_of_isCoveringMap hπA e n (by omega) (hA.out _ n hn2)

/-- Over a piece of an open wedge of aspherical spaces, a simply connected covering has no
positive-degree singular homology. -/
theorem singularHomology_isZero_preimage (h : IsOpenWedge A B p) [AsphericalSpace A]
    (hπ : IsCoveringMap π) [SimplyConnectedSpace E] (R : Type) [CommRing R] (n : ℕ) :
    IsZero (SingularHomology R (π ⁻¹' A) (n + 1)) :=
  singularHomology_isZero_succ_of_subsingleton_homotopyGroup R
    (fun e k hk ↦ h.subsingleton_homotopyGroup_preimage hπ e k hk) n

/-- A simply connected covering of an open wedge of aspherical spaces has no singular homology in
degrees at least two. -/
theorem subsingleton_singularHomology_coveringSpace (h : IsOpenWedge A B p) [AsphericalSpace A]
    [AsphericalSpace B] (hπ : IsCoveringMap π) [SimplyConnectedSpace E] (R : Type) [CommRing R]
    (n : ℕ) : Subsingleton (SingularHomology R E (n + 2)) := by
  let U : Set E := π ⁻¹' A
  let V : Set E := π ⁻¹' B
  have hU : IsOpen U := h.isOpen_left.preimage hπ.continuous
  have hV : IsOpen V := h.isOpen_right.preimage hπ.continuous
  have hUV : U ∪ V = univ := by rw [← preimage_union, h.union_eq, preimage_univ]
  have hD : Subsingleton (SingularHomology R (U ∩ V : Set E) (n + 1)) := by
    have heq : U ∩ V = π ⁻¹' {p} := by rw [← preimage_inter, h.inter_eq]
    have : DiscreteTopology (U ∩ V : Set E) := by
      rw [heq]
      exact (hπ p).discreteTopology_fiber
    exact totallyDisconnected_singularHomology_subsingleton R (by omega)
  have hA0 := ModuleCat.isZero_iff_subsingleton.mp (h.singularHomology_isZero_preimage hπ R (n + 1))
  have hB0 :=
    ModuleCat.isZero_iff_subsingleton.mp (h.symm.singularHomology_isZero_preimage hπ R (n + 1))
  have hzero (z : SingularHomology R E (n + 2)) : z = 0 := by
    obtain ⟨⟨a, b⟩, hab⟩ := (mayerVietoris_exact_right R hU hV hUV (n + 1) z).1
      (Subsingleton.elim _ _)
    rw [← hab, hA0.elim a 0, hB0.elim b 0]
    exact map_zero _
  exact ⟨fun x y ↦ (hzero x).trans (hzero y).symm⟩

/-- A simply connected covering of an open wedge of aspherical spaces is acyclic. -/
theorem acyclicSpace_coveringSpace (h : IsOpenWedge A B p) [AsphericalSpace A]
    [AsphericalSpace B] (hπ : IsCoveringMap π) [SimplyConnectedSpace E] : AcyclicSpace E where
  pathConnected := inferInstance
  vanish n hn := by
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    cases k with
    | zero => exact (simplyConnected_trivialFirstHomology (X := E)).out
    | succ k => exact h.subsingleton_singularHomology_coveringSpace hπ ℤ k

/-- An open wedge of aspherical spaces is aspherical, given a surjective simply connected covering
and the Hurewicz input that the (acyclic, simply connected) covering space is aspherical. -/
theorem asphericalSpace (h : IsOpenWedge A B p) [AsphericalSpace A] [AsphericalSpace B]
    (hπ : IsCoveringMap π) (hsurj : Function.Surjective π) [SimplyConnectedSpace E]
    (hur : AcyclicSpace E → SimplyConnectedSpace E → AsphericalSpace E) : AsphericalSpace W where
  out w n hn := by
    obtain ⟨e, rfl⟩ := hsurj w
    have := (hur (h.acyclicSpace_coveringSpace hπ) inferInstance).out e n hn
    exact (CWComplexes.coveringHomotopyGroupEquiv hπ e hn).symm.injective.subsingleton

/-- For a path-connected finite T₀ space, given the Hurewicz input (every acyclic simply
connected space is aspherical), an open wedge of aspherical spaces is aspherical. -/
theorem asphericalSpace_of_finite [Finite W] [T0Space W] [PathConnectedSpace W]
    (h : IsOpenWedge A B p) [AsphericalSpace A] [AsphericalSpace B]
    (hur : ∀ (Z : Type u) [TopologicalSpace Z], AcyclicSpace Z → SimplyConnectedSpace Z →
      AsphericalSpace Z) :
    AsphericalSpace W := by
  let D := FinitePoset.regularUniversalCoverOfFiniteT0 p
  have := D.simplyConnectedSpace
  exact h.asphericalSpace D.isQuotientCoveringMap.isCoveringMap
    D.isQuotientCoveringMap.toIsQuotientMap.surjective (hur D.TotalSpace)

/-- For a path-connected finite T₀ space, given the Hurewicz input, an open wedge is aspherical
exactly when both of its pieces are. -/
theorem asphericalSpace_iff_of_finite [Finite W] [T0Space W] [PathConnectedSpace W]
    (h : IsOpenWedge A B p)
    (hur : ∀ (Z : Type u) [TopologicalSpace Z], AcyclicSpace Z → SimplyConnectedSpace Z →
      AsphericalSpace Z) :
    AsphericalSpace W ↔ AsphericalSpace A ∧ AsphericalSpace B := by
  refine ⟨fun _ ↦ ⟨h.asphericalSpace_left, h.asphericalSpace_right⟩, fun ⟨_, _⟩ ↦ ?_⟩
  exact h.asphericalSpace_of_finite hur

end IsOpenWedge

/-- In a partial order with the upper-set topology, two upper sets that cover the space and meet
exactly in `p` form an open wedge: the one-point union of two spaces glued at a point maximal in
each. -/
theorem isOpenWedge_of_isUpperSet {α : Type u} [Preorder α] [TopologicalSpace α]
    [Topology.IsUpperSet α] {A B : Set α} {p : α} (hA : IsUpperSet A) (hB : IsUpperSet B)
    (hAB : A ∪ B = univ) (hp : A ∩ B = {p}) : IsOpenWedge A B p :=
  ⟨Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr hA,
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr hB, hAB, hp⟩

end TopologyByExample.Wedge
