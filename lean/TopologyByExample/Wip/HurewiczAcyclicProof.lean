/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.KanHomotopyHomology
public import TopologyByExample.Wip.HurewiczPiConverse
public import TopologyByExample.Wip.FiniteT0FullHurewiczStatement

/-!
# Acyclic simply connected spaces are aspherical

A simply connected space whose reduced integral singular homology vanishes has trivial homotopy
groups in every degree (`TopologyByExample.hurewiczAcyclic`). The proof is by induction on the
degree, through the singular simplicial set, which is a Kan complex: if the homotopy groups
vanish below degree `n + 2`, the vanishing of the homology in degree `n + 2` forces the vanishing
of the homotopy group in that degree
(`TopologyByExample.KanHomotopy.mk_eq_one_of_isZero_homology`).

The hypotheses `TopologyByExample.HurewiczAcyclic` and `TopologyByExample.FiniteHurewiczAcyclic`
therefore hold, and the exclusion rule `TopologyByExample.FinitePoset.hurewiczRule` holds
unconditionally (`TopologyByExample.FinitePoset.hurewiczRule_sound`).

## References

* A. Hatcher, *Algebraic Topology*, Theorem 4.32.
* J. P. May, *Simplicial Objects in Algebraic Topology*, Theorem 13.6 (not checked against the
  source).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Convexity Limits Simplicial SSet

universe u

namespace TopologyByExample

namespace HurewiczKan

open PiComparison KanHomotopy SingKan

variable {X : Type u} [TopologicalSpace X]

/-- In the singular simplicial set of a path-connected space, every vertex is joined to the base
vertex by an edge. -/
theorem exists_edge [PathConnectedSpace X] (x₀ : X)
    (v : (TopCat.toSSet.obj (TopCat.of X)) _⦋0⦌) :
    ∃ e : (TopCat.toSSet.obj (TopCat.of X)) _⦋0 + 1⦌,
      fc 0 e = v ∧ fc 1 e = pt (basePt (X := TopCat.of X) x₀) 0 := by
  obtain ⟨y, rfl⟩ : ∃ y : X, basePt (X := TopCat.of X) y = v :=
    ⟨TopCat.toSSetObj₀Equiv v, by simp [basePt]⟩
  let γ := PathConnectedSpace.somePath x₀ y
  have hw (z : StdSimplex ℝ (Fin 2)) : z.weights 1 ∈ unitInterval := by
    have h := sum_weights z
    rw [Fin.sum_univ_two] at h
    exact ⟨z.weights_nonneg 1, by linarith [z.weights_nonneg 0]⟩
  let φ : C(StdSimplex ℝ (Fin 2), TopCat.of X) :=
    ⟨fun z ↦ γ ⟨z.weights 1, hw z⟩, γ.continuous.comp
      ((StdSimplex.continuous_weights_apply ℝ 1).subtype_mk _)⟩
  let e : (TopCat.toSSet.obj (TopCat.of X)) _⦋0 + 1⦌ := ((TopCat.of X).toSSetObjEquiv _).symm φ
  have key (i : Fin 2) (z : StdSimplex ℝ (Fin 1)) :
      realize (SSet.yonedaEquiv.symm (fc i e)) z = γ ⟨(face i z).weights 1, hw _⟩ := by
    rw [← δ_comp_yonedaEquiv_symm_fc, realize_δ, realize_symm]
    rfl
  have h₁ (z : StdSimplex ℝ (Fin 1)) : z.weights 0 = 1 := by
    simp
  refine ⟨e, ?_, ?_⟩
  · apply SSet.yonedaEquiv.symm.injective
    apply realize_injective
    ext z
    have := key 0 z
    simp only [Fin.val_zero] at this
    rw [this, yonedaEquiv_symm_zero, realize_const]
    have h₂ : (face 0 z).weights 1 = 1 := by
      rw [show (1 : Fin 2) = (0 : Fin 2).succAbove 0 from rfl, face_weights_succAbove, h₁]
    simp only [h₂]
    exact γ.target
  · apply SSet.yonedaEquiv.symm.injective
    apply realize_injective
    ext z
    have := key 1 z
    simp only [Fin.val_one] at this
    rw [this, yonedaEquiv_symm_pt, realize_const]
    simp only [face_weights_self]
    exact γ.source

/-- In the singular simplicial set of an acyclic simply connected space, every pointed simplex
of positive dimension is null. -/
theorem nonempty_relStruct [AcyclicSpace X] [SimplyConnectedSpace X] (x₀ : X) (k : ℕ)
    (s : (TopCat.toSSet.obj (TopCat.of X)).PtSimplex (k + 1) (basePt (X := TopCat.of X) x₀)) :
    Nonempty (s.RelStruct₀ .const) := by
  have : PathConnectedSpace X := AcyclicSpace.pathConnected
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k, s, ih with
    | 0, s, _ =>
      have h₁ : Subsingleton (HomotopyGroup.Pi 1 X x₀) :=
        (HomotopyGroup.pi1EquivFundamentalGroup (x := x₀)).injective.subsingleton
      have : Subsingleton (HomotopyGroup.Pi (0 + 1) (TopCat.of X) x₀) := h₁
      exact (subsingleton_homotopyGroup_iff (X := TopCat.of X) x₀ (n := 0)).1 this s
    | n + 1, s, ih =>
      have : Subsingleton
          (((TopCat.toSSet.obj (TopCat.of X)).homology intModule.{u} (n + 2) :
            ModuleCat.{u} ℤ) : Type u) :=
        (AcyclicSpace.vanish (X := X) (n + 2) (by omega) :)
      have h₀ : IsZero ((TopCat.toSSet.obj (TopCat.of X)).homology intModule.{u} (n + 2)) :=
        ModuleCat.isZero_of_subsingleton _
      exact (π.mk_eq_one_iff s).1 (mk_eq_one_of_isZero_homology _ (exists_edge x₀)
        (fun k hk e ↦ ih k (by omega) e) h₀ s)

end HurewiczKan

/-- **Acyclic simply connected spaces are aspherical**, a consequence of the Hurewicz theorem. -/
theorem hurewiczAcyclic : HurewiczAcyclic.{u} := by
  intro X _ hA hS
  refine ⟨fun x n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  exact (PiComparison.subsingleton_homotopyGroup_iff (X := TopCat.of X) x).2
    (HurewiczKan.nonempty_relStruct x n)

/-- Acyclic simply connected finite T₀ spaces are aspherical. -/
theorem finiteHurewiczAcyclic : FiniteHurewiczAcyclic.{u} :=
  hurewiczAcyclic.finite

/-- The exclusion rule "acyclic and simply connected imply aspherical" holds unconditionally. -/
theorem FinitePoset.hurewiczRule_sound {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    (hp : ∀ l ∈ FinitePoset.hurewiczRule.{u}.premises, l.holds X) :
    FinitePoset.hurewiczRule.{u}.conclusion.holds X :=
  FinitePoset.hurewiczRule.sound X finiteHurewiczAcyclic hp

assert_standard_axioms hurewiczAcyclic
assert_standard_axioms finiteHurewiczAcyclic

end TopologyByExample
