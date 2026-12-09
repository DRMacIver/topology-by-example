/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.BackForth
public import TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.CpBasics
public import TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Pseudocompact

/-!
# Cofinally Polish and pseudocomplete `C_p(X, [0, 1])` is pseudocompact

For a Tychonoff space `X` we prove that each of the following makes `C(X, [0, 1])` `ω`-full in
`[0, 1]^X` (every function on a countable subset of `X` extends continuously), and hence makes
`C_p(X, [0, 1])` pseudocompact:

* `C_p(X, [0, 1])` has a dense cofinally Polish subspace (`omegaFull_of_dense_isCofinallyPolish`);
* `C_p(X, [0, 1])` is cofinally Polish (`omegaFull_of_isCofinallyPolish`);
* `C_p(X, [0, 1])` is pseudocomplete (`omegaFull_of_isPseudocomplete`).

These are implications of Theorem 4.3 of A. V. Osipov, *On properties close to Polish cofinality
in spaces of Baire-one and continuous functions*, arXiv:2610.04487v1 (2026), an arXiv preprint,
read in full. Osipov's proof cites results we did not read (V. V. Tkachuk, RACSAM 115 (2021),
Theorem 3.3, for the dense cofinally Polish case; T. Banakh and O. Hryniv, Visnyk Lviv. Univ.
(2018), T. Banakh and S. Gabriyelyan, Topology Appl. 272 (2020), and Lemma 3.1 of another paper
of Osipov, for the pseudocomplete case). The proof here does not use them; it is the agents' own,
borrowing from Osipov's proof of the pseudocomplete case the idea of wrapping `[0, 1]` around the
circle: for a countable `A ⊆ X`, the map `f ↦ (2π f(a))_{a ∈ A}` into the torus `𝕋^A` sends open
sets of the dense subspace to somewhere dense sets, and a back-and-forth construction
(`exists_eq_of_isPseudocomplete`) then shows that every point of `𝕋^A` is a difference of two
such images; composing with `θ ↦ (1 - cos θ) / 2` extends any function on `A`. The results are
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CpIntervalPseudocompact

open OpenProblems.QagtPartQ3 (CpUnitInterval IsCofinallyPolish)
open OpenProblems.TkachukCpOpenProblems (IsPseudocomplete)

/-- If a map `φ` from a nonempty regular pseudocomplete space to a metrizable topological group
is continuous, has dense range, and sends nonempty open sets to somewhere dense sets, then every
element `u` of the group satisfies `φ p = u + φ q` for some `p`, `q`. -/
theorem exists_eq_add_of_isPseudocomplete {P Y : Type*} [TopologicalSpace P] [RegularSpace P]
    [Nonempty P] [TopologicalSpace Y] [AddGroup Y] [IsTopologicalAddGroup Y] [MetrizableSpace Y]
    (hP : IsPseudocomplete P) {φ : P → Y} (hφ : Continuous φ)
    (sd : ∀ V : Set P, IsOpen V → V.Nonempty → (interior (closure (φ '' V))).Nonempty)
    (hd : DenseRange φ) (u : Y) : ∃ p q, φ p = u + φ q := by
  let τ := Homeomorph.addLeft u
  refine exists_eq_of_isPseudocomplete hP hP hφ (continuous_const.add hφ) sd
    (fun W hW hWn ↦ ?_) ?_
  · have himg : (fun q ↦ u + φ q) '' W = τ '' (φ '' W) := by
      rw [image_image]; rfl
    rw [himg, ← τ.image_closure, ← τ.image_interior]
    exact (sd W hW hWn).image _
  · have : (fun q ↦ u + φ q) = τ ∘ φ := rfl
    rw [this]
    exact τ.surjective.denseRange.comp hd τ.continuous

variable {X : Type} [TopologicalSpace X]

/-- The constant function `0` shows that `C_p(X, [0, 1])` is nonempty. -/
instance : Nonempty (CpUnitInterval X) := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩

/-- If `C_p(X, [0, 1])` is pseudocomplete, then `C(X, [0, 1])` is `ω`-full in `[0, 1]^X`. -/
theorem omegaFull_of_isPseudocomplete [T35Space X] (h : IsPseudocomplete (CpUnitInterval X)) :
    OmegaFull X := by
  intro A hA s
  have : Countable A := hA.to_subtype
  refine exists_cp_eq_on_of_forall_angle A (fun u ↦ ?_) s
  obtain ⟨p, q, hpq⟩ := exists_eq_add_of_isPseudocomplete h (continuous_angleMap A)
    (fun V hV hVn ↦ by
      simpa using nonempty_interior_closure_angleMap dense_univ A hV (by simpa using hVn))
    (by simpa [DenseRange, image_univ] using dense_angleMap_image dense_univ A) u
  exact ⟨p, q, fun a ↦ congrFun hpq a⟩

/-- If `C_p(X, [0, 1])` has a dense cofinally Polish subspace, then `C(X, [0, 1])` is `ω`-full
in `[0, 1]^X`. -/
theorem omegaFull_of_dense_isCofinallyPolish [T35Space X] {D : Set (CpUnitInterval X)}
    (hD : Dense D) (hDc : IsCofinallyPolish D) : OmegaFull X := by
  intro A hA s
  have : Countable A := hA.to_subtype
  -- the restriction map to `A`, onto its range `M`
  let r : D → (A → Icc (0 : ℝ) 1) := fun d a ↦ d.val.val a
  have hr : Continuous r := continuous_pi fun a ↦
    ((continuous_apply (a : X)).comp continuous_subtypeVal).comp continuous_subtypeVal
  obtain ⟨P, _, g, h, hP, hg, hgs, hh, -, hhg⟩ :=
    hDc (range r) (rangeFactorization r) inferInstance inferInstance
      (hr.subtype_mk _) rangeFactorization_surjective
  have hP' : IsPseudocomplete P := isPseudocomplete_of_polishSpace
  have hDne : D.Nonempty := hD.nonempty
  have : Nonempty P := ⟨g ⟨hDne.some, hDne.some_mem⟩⟩
  let φ : P → A → Real.Angle := fun p a ↦ angleOf ((h p).val a)
  have hφ : Continuous φ := continuous_pi fun a ↦ continuous_angleOf.comp
    ((continuous_apply a).comp (continuous_subtypeVal.comp hh))
  have hφg : ∀ d : D, φ (g d) = angleMap A d.val := fun d ↦ by
    funext a
    simp only [φ, angleMap, hhg d]
    rfl
  -- images of open sets of `P` are images of relatively open sets of `D`
  have himg : ∀ V : Set P, φ '' V = angleMap A '' (Subtype.val '' (g ⁻¹' V)) := by
    intro V
    ext y
    constructor
    · rintro ⟨p, hp, rfl⟩
      obtain ⟨d, rfl⟩ := hgs p
      exact ⟨d.val, ⟨d, hp, rfl⟩, (hφg d).symm⟩
    · rintro ⟨_, ⟨d, hd, rfl⟩, rfl⟩
      exact ⟨g d, hd, hφg d⟩
  refine exists_cp_eq_on_of_forall_angle A (fun u ↦ ?_) s
  obtain ⟨p, q, hpq⟩ := exists_eq_add_of_isPseudocomplete hP' hφ (fun V hV hVn ↦ by
      obtain ⟨O, hO, hOV⟩ := isOpen_induced_iff.1 (hV.preimage hg)
      have hval : Subtype.val '' (g ⁻¹' V) = O ∩ D := by
        rw [← hOV]
        ext x
        simp [and_comm]
      obtain ⟨p, hp⟩ := hVn
      obtain ⟨d, rfl⟩ := hgs p
      rw [himg, hval]
      refine nonempty_interior_closure_angleMap hD A hO ⟨d.val, ?_, d.property⟩
      have : d.val ∈ Subtype.val '' (g ⁻¹' V) := ⟨d, hp, rfl⟩
      rw [hval] at this
      exact this.1)
    (by
      have : range φ = angleMap A '' D := by
        rw [← image_univ, himg, preimage_univ, image_univ, Subtype.range_coe]
      rw [DenseRange, this]
      exact dense_angleMap_image hD A) u
  obtain ⟨d₁, rfl⟩ := hgs p
  obtain ⟨d₂, rfl⟩ := hgs q
  rw [hφg, hφg] at hpq
  exact ⟨d₁.val, d₂.val, fun a ↦ congrFun hpq a⟩

/-- A cofinally Polish space is cofinally Polish as the subspace `univ` of itself. -/
theorem isCofinallyPolish_univ {Z : Type} [TopologicalSpace Z] (h : IsCofinallyPolish Z) :
    IsCofinallyPolish (univ : Set Z) := by
  intro M _ f hM hM' hf hfs
  obtain ⟨P, _, g, k, hP, hg, hgs, hk, hks, hkg⟩ :=
    h M (fun z ↦ f ⟨z, trivial⟩) hM hM' (hf.comp (continuous_id.subtype_mk _))
      (fun m ↦ by obtain ⟨⟨z, -⟩, rfl⟩ := hfs m; exact ⟨z, rfl⟩)
  exact ⟨P, inferInstance, g ∘ Subtype.val, k, hP, hg.comp continuous_subtypeVal,
    fun p ↦ by obtain ⟨z, rfl⟩ := hgs p; exact ⟨⟨z, trivial⟩, rfl⟩, hk, hks,
    fun z ↦ hkg z.val⟩

/-- If `C_p(X, [0, 1])` is cofinally Polish, then `C(X, [0, 1])` is `ω`-full in `[0, 1]^X`. -/
theorem omegaFull_of_isCofinallyPolish [T35Space X] (h : IsCofinallyPolish (CpUnitInterval X)) :
    OmegaFull X :=
  omegaFull_of_dense_isCofinallyPolish dense_univ (isCofinallyPolish_univ h)

end TopologyByExample.CpIntervalPseudocompact
