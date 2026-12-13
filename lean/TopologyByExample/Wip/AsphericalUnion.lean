/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullHurewiczStatement
public import TopologyByExample.Wip.FiniteT0FullWedgeAspherical

/-!
# Whitehead's union theorem for open covers

Let `X = U ∪ V` with `U` and `V` open. Suppose that `U`, `V` and `U ∩ V` are aspherical (at every
point, so they may be disconnected) and that each of them is `π₁`-injective in `X`: two loops in
the piece that are homotopic in `X` are already homotopic in the piece. Then `X` is aspherical.

This is the open-cover form of a theorem of J. H. C. Whitehead (1939) on unions of aspherical
complexes (not checked against the source). It covers both amalgamated free products (`U ∩ V`
connected) and HNN extensions (`U ∩ V` with two components), as in Hatcher, *Algebraic Topology*,
§1.B, Theorem 1B.11 and the preceding discussion of graphs of groups (statements checked, proofs
not checked against the source).

## Proof

Let `π : E → X` be a simply connected covering. For each piece `S`, the preimage `π⁻¹ S` covers
`S`, so its higher homotopy groups vanish. Its fundamental groups vanish too: a loop in `π⁻¹ S`
is null-homotopic in `E`, so its image is null-homotopic in `X`, hence, by `π₁`-injectivity, in
`S`, and the null-homotopy lifts to `π⁻¹ S`. So every path component of each preimage has
trivial homotopy groups, and hence trivial homology in positive degrees. The Mayer–Vietoris
sequence of the open cover of `E` by the preimages of `U` and `V` then shows that `E` has no
homology in degrees at least two, and it has none in degree one because it is simply connected.
So `E` is acyclic. The proof does not use that the nerve of the cover of `E` is a tree.

The Hurewicz theorem (a simply connected acyclic space is aspherical) is not yet available in
this library; it enters as the explicit hypothesis `TopologyByExample.HurewiczAcyclic`. With it
`E` is aspherical, hence so is `X`.

The wedge case (`U ∩ V` a point) is `Wip/FiniteT0FullWedgeAspherical.lean`, whose proof this
file follows.

## Main definitions and results

* `TopologyByExample.AsphericalUnion.PiOneInjective`: `π₁`-injectivity of a subspace.
* `TopologyByExample.AsphericalUnion.acyclicSpace_coveringSpace`: a simply connected covering
  of such a union is acyclic (no hypothesis).
* `TopologyByExample.AsphericalUnion.asphericalSpace`: the union is aspherical, given the
  Hurewicz input.
* `TopologyByExample.AsphericalUnion.asphericalSpace_of_finite`: the same for a path-connected
  finite T₀ space, using its regular universal cover.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory Limits

namespace TopologyByExample.AsphericalUnion

open Wedge Wedge.IsOpenWedge

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A subspace `S` is `π₁`-injective: loops in `S` that are homotopic in the whole space are
homotopic in `S`. -/
def PiOneInjective (S : Set X) : Prop :=
  ∀ (s : S) (f g : GenLoop (Fin 1) S s),
    GenLoop.Homotopic (mapGenLoop (incl S) f) (mapGenLoop (incl S) g) → GenLoop.Homotopic f g

variable {E : Type u} [TopologicalSpace E] {π : E → X}

/-- Over an aspherical `π₁`-injective subspace, a simply connected covering has trivial
homotopy groups in every positive degree at every point. -/
theorem subsingleton_homotopyGroup_preimage {S : Set X} (hS : PiOneInjective S)
    [hA : AsphericalSpace S] (hπ : IsCoveringMap π) [SimplyConnectedSpace E] (e : π ⁻¹' S)
    (n : ℕ) (hn : 0 < n) : Subsingleton (HomotopyGroup.Pi n (π ⁻¹' S) e) := by
  have hπS : IsCoveringMap (S.restrictPreimage π) := hπ.restrictPreimage S
  rcases Nat.lt_or_ge n 2 with hn2 | hn2
  · obtain rfl : n = 1 := by omega
    refine ⟨fun x y ↦ ?_⟩
    obtain ⟨f, rfl⟩ := Quotient.exists_rep x
    obtain ⟨g, rfl⟩ := Quotient.exists_rep y
    apply Quotient.sound
    apply homotopic_of_isCoveringMap hπS zero_lt_one
    refine hS _ _ _ ?_
    have hE : Subsingleton (HomotopyGroup.Pi 1 E e.val) :=
      (HomotopyGroup.pi1EquivFundamentalGroup (x := e.val)).injective.subsingleton
    exact mapGenLoop_homotopic ⟨π, hπ.continuous⟩ (Quotient.exact
      (hE.elim (Quotient.mk _ (mapGenLoop (incl _) f)) (Quotient.mk _ (mapGenLoop (incl _) g))))
  · exact subsingleton_homotopyGroup_of_isCoveringMap hπS e n (by omega) (hA.out _ n hn2)

/-- Over an aspherical `π₁`-injective subspace, a simply connected covering has no
positive-degree singular homology. -/
theorem singularHomology_isZero_preimage {S : Set X} (hS : PiOneInjective S) [AsphericalSpace S]
    (hπ : IsCoveringMap π) [SimplyConnectedSpace E] (R : Type) [CommRing R] (n : ℕ) :
    IsZero (SingularHomology R (π ⁻¹' S) (n + 1)) :=
  singularHomology_isZero_succ_of_subsingleton_homotopyGroup R
    (fun e k hk ↦ subsingleton_homotopyGroup_preimage hS hπ e k hk) n

variable {U V : Set X}

/-- A simply connected covering of the union of two open sets which, with their intersection,
are aspherical and `π₁`-injective, has no singular homology in degrees at least two. -/
theorem subsingleton_singularHomology_coveringSpace (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ∪ V = univ) [AsphericalSpace U] [AsphericalSpace V]
    [AsphericalSpace (U ∩ V : Set X)] (iU : PiOneInjective U) (iV : PiOneInjective V)
    (iUV : PiOneInjective (U ∩ V)) (hπ : IsCoveringMap π) [SimplyConnectedSpace E]
    (R : Type) [CommRing R] (n : ℕ) : Subsingleton (SingularHomology R E (n + 2)) := by
  let U' : Set E := π ⁻¹' U
  let V' : Set E := π ⁻¹' V
  have hU' : IsOpen U' := hU.preimage hπ.continuous
  have hV' : IsOpen V' := hV.preimage hπ.continuous
  have hUV' : U' ∪ V' = univ := by rw [← preimage_union, hUV, preimage_univ]
  have hD : Subsingleton (SingularHomology R (U' ∩ V' : Set E) (n + 1)) := by
    have heq : U' ∩ V' = π ⁻¹' (U ∩ V) := by rw [← preimage_inter]
    rw [heq]
    exact ModuleCat.isZero_iff_subsingleton.mp (singularHomology_isZero_preimage iUV hπ R n)
  have hA0 := ModuleCat.isZero_iff_subsingleton.mp
    (singularHomology_isZero_preimage iU hπ R (n + 1))
  have hB0 := ModuleCat.isZero_iff_subsingleton.mp
    (singularHomology_isZero_preimage iV hπ R (n + 1))
  have hzero (z : SingularHomology R E (n + 2)) : z = 0 := by
    obtain ⟨⟨a, b⟩, hab⟩ := (mayerVietoris_exact_right R hU' hV' hUV' (n + 1) z).1
      (Subsingleton.elim _ _)
    rw [← hab, hA0.elim a 0, hB0.elim b 0]
    exact map_zero _
  exact ⟨fun x y ↦ (hzero x).trans (hzero y).symm⟩

/-- A simply connected covering of the union of two open sets which, with their intersection,
are aspherical and `π₁`-injective, is acyclic. -/
theorem acyclicSpace_coveringSpace (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [AsphericalSpace U] [AsphericalSpace V] [AsphericalSpace (U ∩ V : Set X)]
    (iU : PiOneInjective U) (iV : PiOneInjective V) (iUV : PiOneInjective (U ∩ V))
    (hπ : IsCoveringMap π) [SimplyConnectedSpace E] : AcyclicSpace E where
  pathConnected := inferInstance
  vanish n hn := by
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    cases k with
    | zero => exact (simplyConnected_trivialFirstHomology (X := E)).out
    | succ k =>
      exact subsingleton_singularHomology_coveringSpace hU hV hUV iU iV iUV hπ ℤ k

/-- **Whitehead's union theorem**, given the Hurewicz input: the union of two open sets which,
with their intersection, are aspherical and `π₁`-injective, is aspherical, provided it has a
surjective simply connected covering. -/
theorem asphericalSpace (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [AsphericalSpace U] [AsphericalSpace V] [AsphericalSpace (U ∩ V : Set X)]
    (iU : PiOneInjective U) (iV : PiOneInjective V) (iUV : PiOneInjective (U ∩ V))
    (hπ : IsCoveringMap π) (hsurj : Function.Surjective π) [SimplyConnectedSpace E]
    (hur : HurewiczAcyclic.{u}) : AsphericalSpace X where
  out x n hn := by
    obtain ⟨e, rfl⟩ := hsurj x
    have := (hur E (acyclicSpace_coveringSpace hU hV hUV iU iV iUV hπ) inferInstance).out e n hn
    exact (CWComplexes.coveringHomotopyGroupEquiv hπ e hn).symm.injective.subsingleton

/-- **Whitehead's union theorem** for a path-connected finite T₀ space, given the Hurewicz
input. -/
theorem asphericalSpace_of_finite [Finite X] [T0Space X] [PathConnectedSpace X]
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [AsphericalSpace U] [AsphericalSpace V] [AsphericalSpace (U ∩ V : Set X)]
    (iU : PiOneInjective U) (iV : PiOneInjective V) (iUV : PiOneInjective (U ∩ V))
    (hur : HurewiczAcyclic.{u}) : AsphericalSpace X := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  let D := FinitePoset.regularUniversalCoverOfFiniteT0 x
  have := D.simplyConnectedSpace
  exact asphericalSpace hU hV hUV iU iV iUV D.isQuotientCoveringMap.isCoveringMap
    D.isQuotientCoveringMap.toIsQuotientMap.surjective hur

end TopologyByExample.AsphericalUnion
