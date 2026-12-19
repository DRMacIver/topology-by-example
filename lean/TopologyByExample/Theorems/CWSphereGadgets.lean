/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.OrderRealizationOrbits
public import TopologyByExample.Spaces.CWGadgetVariants
public import TopologyByExample.Theorems.TinyBundle066
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
public import TopologyByExample.Theorems.TinyBundle069
public import TopologyByExample.Theorems.Consolidated.Sweep30Part03
public import TopologyByExample.Theorems.BinaryHomology

/-!
# Transfer results for gadgets on products with spheres

General statements used to build many study witnesses at once.

* `HasFiniteIsotopyReps`: every point is the image of one of finitely many representatives under
  the end of an isotopy starting at the identity. The realization of a finite order complex has
  it (`McCord.Realization.exists_isotopy`).
* `finiteStabilizerOrbits_prod`: if `B` has finite isotopy representatives and the stabilizer of
  `s₁` in `M` has finitely many orbits, with a motion of `M` from a homeomorphism fixing `s₁` to
  a fixed-point-free one, then the stabilizer of every point `(b₁, s₁)` of `B × M` has finitely
  many orbits. (Points over `s ≠ s₁` are reached by isotoping `B` over a Urysohn function that
  vanishes at `s₁`; points over `s₁` are then moved over by the motion of `M`, run over a
  Urysohn function on `B` that vanishes at `b₁`.)
* Homology of `B × Sᵏ` (`k ≥ 2`) from the library's Mayer–Vietoris splitting, and rational
  homology of products with a factor that is not rationally acyclic.
* The cylinder `Y × I`: homotopy equivalent to `Y`, and without the homeomorphism fixed-point
  property when `Y` has a fixed-point-free homeomorphism.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory
open scoped unitInterval

namespace TopologyByExample.SphereGadgets

open CWComplexes CWManifolds Wild GraphStick CWGadgetVariants

/-! ### Isotopy representatives and stabilizers of products -/

/-- Every point is the end of an isotopy, starting at the identity, applied to one of finitely many
representatives. -/
def HasFiniteIsotopyReps (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ S : Set X, S.Finite ∧ ∀ x, ∃ r ∈ S, ∃ H : I → X ≃ₜ X,
    Continuous (fun q : I × X ↦ H q.1 q.2) ∧ H 0 = Homeomorph.refl X ∧ H 1 r = x

theorem HasFiniteIsotopyReps.finitelyManyOrbits {X : Type*} [TopologicalSpace X]
    (h : HasFiniteIsotopyReps X) : FinitelyManyOrbitsSpace X := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
  obtain ⟨S, hS, hx⟩ := h
  refine ⟨S, hS, fun x ↦ ?_⟩
  obtain ⟨r, hr, H, -, -, h₁⟩ := hx x
  exact ⟨r, hr, H 1, h₁⟩

theorem realization_hasFiniteIsotopyReps {α : Type*} [PartialOrder α] [Fintype α] :
    HasFiniteIsotopyReps (McCord.Realization α) := by
  refine ⟨McCord.Realization.reps α, McCord.Realization.reps_finite, fun w ↦ ?_⟩
  obtain ⟨r, hr, H, hc, h₀, h₁, -⟩ := McCord.Realization.exists_isotopy w
  exact ⟨r, hr, H, hc, h₀, h₁⟩

/-- A Urysohn function with values in the unit interval separating two distinct points. -/
theorem exists_unit_fun {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {a b : X} (h : a ≠ b) : ∃ f : C(X, I), f a = 0 ∧ f b = 1 := by
  obtain ⟨f, hf0, hf1, hf⟩ := exists_continuous_zero_one_of_isClosed (isClosed_singleton (x := a))
    (isClosed_singleton (x := b)) (disjoint_singleton.2 h)
  refine ⟨⟨fun x ↦ ⟨f x, hf x⟩, by fun_prop⟩, Subtype.ext ?_, Subtype.ext ?_⟩
  · exact hf0 rfl
  · exact hf1 rfl

variable {B M : Type} [TopologicalSpace B] [TopologicalSpace M] [CompactSpace B] [T2Space B]
  [CompactSpace M] [T2Space M]

/-- The fibrewise homeomorphism `(b, s) ↦ (H s b, s)`. -/
def fiberHomeo (H : M → B ≃ₜ B) (hH : Continuous fun q : B × M ↦ H q.2 q.1) : B × M ≃ₜ B × M :=
  Continuous.homeoOfEquivCompactToT2
    (f := ⟨fun q ↦ (H q.2 q.1, q.2), fun q ↦ ((H q.2).symm q.1, q.2),
      fun q ↦ by simp, fun q ↦ by simp⟩)
    (hH.prodMk continuous_snd)

theorem fiberHomeo_apply (H : M → B ≃ₜ B) (hH : Continuous fun q : B × M ↦ H q.2 q.1)
    (q : B × M) : fiberHomeo H hH q = (H q.2 q.1, q.2) := rfl

/-- The fibrewise homeomorphism `(b, s) ↦ (b, G b s)`. -/
def fiberHomeo' (G : B → M ≃ₜ M) (hG : Continuous fun q : B × M ↦ G q.1 q.2) : B × M ≃ₜ B × M :=
  Continuous.homeoOfEquivCompactToT2
    (f := ⟨fun q ↦ (q.1, G q.1 q.2), fun q ↦ (q.1, (G q.1).symm q.2),
      fun q ↦ by simp, fun q ↦ by simp⟩)
    (continuous_fst.prodMk hG)

theorem fiberHomeo'_apply (G : B → M ≃ₜ M) (hG : Continuous fun q : B × M ↦ G q.1 q.2)
    (q : B × M) : fiberHomeo' G hG q = (q.1, G q.1 q.2) := rfl

/-- **Stabilizers of products.** -/
theorem finiteStabilizerOrbits_prod (hB : HasFiniteIsotopyReps B) {s₁ : M}
    (hM : FiniteStabilizerOrbits s₁) {g : I → M ≃ₜ M} (hg : IsFreeMotion s₁ g) (b₁ : B) :
    FiniteStabilizerOrbits (b₁, s₁) := by
  obtain ⟨R, hR, hRx⟩ := hB
  obtain ⟨S, hS, hSx⟩ := hM
  -- Step A: points over `s ≠ s₁`.
  have stepA : ∀ b s, s ≠ s₁ → ∃ a ∈ R ×ˢ S, ∃ f : B × M ≃ₜ B × M,
      f (b₁, s₁) = (b₁, s₁) ∧ f a = (b, s) := by
    intro b s hs
    obtain ⟨a₂, ha₂, φ, hφ₁, hφa⟩ := hSx s
    obtain ⟨r, hr, H, hHc, hH₀, hH₁⟩ := hRx b
    obtain ⟨l, hl₀, hl₁⟩ := exists_unit_fun (Ne.symm hs)
    have hc : Continuous fun q : B × M ↦ H (l q.2) q.1 :=
      hHc.comp ((l.continuous.comp continuous_snd).prodMk continuous_fst)
    refine ⟨(r, a₂), ⟨hr, ha₂⟩,
      ((Homeomorph.refl B).prodCongr φ).trans (fiberHomeo (fun s ↦ H (l s)) hc), ?_, ?_⟩
    · simp only [Homeomorph.trans_apply, Homeomorph.coe_prodCongr, Homeomorph.refl_apply,
        Prod.map, hφ₁, fiberHomeo_apply, hl₀, hH₀, id]
    · simp only [Homeomorph.trans_apply, Homeomorph.coe_prodCongr, Homeomorph.refl_apply,
        Prod.map, hφa, fiberHomeo_apply, hl₁, hH₁, id]
  -- The motion, normalized to start at the identity.
  let g' : I → M ≃ₜ M := fun t ↦ (g t).trans (g 0).symm
  have hg'c : Continuous fun q : I × M ↦ g' q.1 q.2 :=
    (g 0).symm.continuous.comp hg.1
  have hg'₀ (s : M) : g' 0 s = s := by simp [g']
  let s₂ := (g' 1).symm s₁
  have hs₂ : s₂ ≠ s₁ := by
    intro h
    have h₁ : g' 1 s₂ = s₁ := by simp [s₂]
    rw [h] at h₁
    have h₂ : g 1 s₁ = g 0 s₁ := by
      simp only [g', Homeomorph.trans_apply] at h₁
      exact (Homeomorph.symm_apply_eq _).mp h₁
    rw [hg.2.2.1] at h₂
    exact hg.2.2.2 s₁ h₂
  refine ⟨R ×ˢ S ∪ {(b₁, s₁)}, (hR.prod hS).union (finite_singleton _), ?_⟩
  rintro ⟨b, s⟩
  by_cases hs : s = s₁
  · subst hs
    by_cases hb : b = b₁
    · subst hb
      exact ⟨(b, s), Or.inr rfl, Homeomorph.refl _, rfl, rfl⟩
    obtain ⟨a, ha, f, hf₁, hfa⟩ := stepA b s₂ hs₂
    obtain ⟨m, hm₀, hm₁⟩ := exists_unit_fun (Ne.symm hb)
    have hc : Continuous fun q : B × M ↦ g' (m q.1) q.2 :=
      hg'c.comp ((m.continuous.comp continuous_fst).prodMk continuous_snd)
    refine ⟨a, Or.inl ha, f.trans (fiberHomeo' (fun b ↦ g' (m b)) hc), ?_, ?_⟩
    · simp only [Homeomorph.trans_apply, hf₁, fiberHomeo'_apply, hm₀, hg'₀]
    · simp only [Homeomorph.trans_apply, hfa, fiberHomeo'_apply, hm₁, s₂,
        Homeomorph.apply_symm_apply]
  · obtain ⟨a, ha, f, hf₁, hfa⟩ := stepA b s hs
    exact ⟨a, Or.inl ha, f, hf₁, hfa⟩

/-! ### Homology of products with spheres -/

section Homology

variable {B M : Type} [TopologicalSpace B] [TopologicalSpace M]

/-- `H₁(Sᵏ × Y) ≅ H₁(Y)` for `k ≥ 2`. -/
theorem trivialFirstHomology_sphere_prod (Y : Type) [TopologicalSpace Y] [PathConnectedSpace Y]
    [h : TrivialFirstHomologySpace Y] (j : ℕ) :
    TrivialFirstHomologySpace (EuclSphere (j + 2) × Y) := by
  obtain ⟨e, -⟩ := SphereProd.splitting ℤ Y (j + 2) 1
  have : Subsingleton (SphereProd.Extra ℤ Y (j + 2) 1) :=
    inferInstanceAs (Subsingleton PUnit.{1})
  have := h.out
  exact ⟨e.symm.toEquiv.subsingleton⟩

/-- Moving the sphere factor to the front. -/
def sphereSwap {k : ℕ} (hM : M ≃ₜ EuclSphere k) : B × M ≃ₜ EuclSphere k × B :=
  (Homeomorph.prodComm B M).trans (hM.prodCongr (Homeomorph.refl B))

/-- `H₁(B × Sᵏ) = 0` for `k ≥ 2` when `H₁(B) = 0`. -/
theorem trivialFirstHomology_prod_sphere [PathConnectedSpace B] [TrivialFirstHomologySpace B]
    {j : ℕ} (hM : M ≃ₜ EuclSphere (j + 2)) : TrivialFirstHomologySpace (B × M) :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv (sphereSwap hM).toHomotopyEquiv).mpr
    (trivialFirstHomology_sphere_prod B j)

/-- `B × Sᵏ` has torsion-free homology when `B` does. -/
theorem torsionFreeHomology_prod_sphere [PathConnectedSpace B] [TorsionFreeHomologySpace B]
    {k : ℕ} (hM : M ≃ₜ EuclSphere k) : TorsionFreeHomologySpace (B × M) :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv (sphereSwap hM).toHomotopyEquiv).mpr
    (SphereProd.torsionFree B k)

end Homology

/-! ### Profiles of spaces homotopy equivalent to a product -/

section Profile

variable {G B M : Type} [TopologicalSpace G] [TopologicalSpace B] [TopologicalSpace M]
  (e : ContinuousMap.HomotopyEquiv G (B × M))

include e

section Nonempty

variable [Nonempty B] [Nonempty M]

/-- A nonabelian fundamental group of the first factor survives. -/
theorem not_abelian_of_left (h : ¬AbelianFundamentalGroupSpace B) :
    ¬AbelianFundamentalGroupSpace G := by
  rw [abelianFundamentalGroupSpace_iff_of_homotopyEquiv e]
  exact fun hp ↦ h (prod_abelianFundamentalGroup_iff.mp hp).1

/-- A finite fundamental group of the first factor stays finite after a simply connected factor. -/
theorem finite_of_left [SimplyConnectedSpace M] (h : FiniteFundamentalGroupSpace B) :
    FiniteFundamentalGroupSpace G :=
  (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr
    (prod_finiteFundamentalGroup_iff.mpr ⟨h, simplyConnected_finiteFundamentalGroup⟩)

/-- An infinite fundamental group of the first factor survives. -/
theorem not_finite_of_left (h : ¬FiniteFundamentalGroupSpace B) :
    ¬FiniteFundamentalGroupSpace G := by
  rw [FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e]
  exact fun hp ↦ h (prod_finiteFundamentalGroup_iff.mp hp).1

/-- Torsion in the fundamental group of the first factor survives. -/
theorem not_torsionFree_of_left (h : ¬TorsionFreeFundamentalGroupSpace B) :
    ¬TorsionFreeFundamentalGroupSpace G := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e]
  exact fun hp ↦ h (prod_torsionFreeFundamentalGroup_iff.mp hp).1

/-- A nonvanishing higher homotopy group of the second factor survives. -/
theorem not_aspherical_of_right (h : ¬AsphericalSpace M) : ¬AsphericalSpace G := by
  rw [asphericalSpace_iff_of_homotopyEquiv e]
  exact fun hp ↦ h (prod_aspherical_iff.mp hp).2

end Nonempty

/-- The rational homology of the second factor is a retract of that of the product. -/
theorem not_rationallyAcyclic_of_right [Nonempty B] (h : ¬RationallyAcyclicSpace M) :
    ¬RationallyAcyclicSpace G := by
  rw [rationallyAcyclicSpace_iff_of_homotopyEquiv e]
  intro hp
  have := hp.pathConnected
  have : Nonempty M := ⟨(Classical.arbitrary (B × M)).2⟩
  exact h (prod_rationallyAcyclic_reflect.2 hp)

/-- `H₁(B × Sᵏ) ≅ H₁(B)` for `k ≥ 2`. -/
theorem trivialFirstHomology_of_sphere [PathConnectedSpace B] [TrivialFirstHomologySpace B]
    {j : ℕ} (hM : M ≃ₜ EuclSphere (j + 2)) : TrivialFirstHomologySpace G :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr (trivialFirstHomology_prod_sphere hM)

/-- `B × Sᵏ` has torsion-free homology when `B` does. -/
theorem torsionFreeHomology_of_sphere [PathConnectedSpace B] [TorsionFreeHomologySpace B]
    {k : ℕ} (hM : M ≃ₜ EuclSphere k) : TorsionFreeHomologySpace G :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr (torsionFreeHomology_prod_sphere hM)

variable [CWComplexSpace B] [CWComplexSpace M] [CompactSpace B] [CompactSpace M]

/-- The Euler characteristic is multiplicative. -/
theorem eulerCharacteristicZero_of_right (h : EulerCharacteristicZeroSpace M) :
    EulerCharacteristicZeroSpace G :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mpr ((prod_euler_iff B M).mpr (Or.inr h))

/-- The Euler characteristic is multiplicative. -/
theorem not_eulerCharacteristicZero (hB : ¬EulerCharacteristicZeroSpace B)
    (hM : ¬EulerCharacteristicZeroSpace M) : ¬EulerCharacteristicZeroSpace G := by
  rw [eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e, prod_euler_iff]
  exact not_or.mpr ⟨hB, hM⟩

end Profile

/-- A space whose fundamental group is not abelian is not an H-space. -/
theorem not_hSpace_of_not_abelian {G : Type} [TopologicalSpace G] [PathPreconnectedSpace G]
    (h : ¬AbelianFundamentalGroupSpace G) : ¬AdmitsHSpaceStructure G := fun _ ↦
  h pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup

/-- The end of a free motion has no fixed point. -/
theorem not_fixedPointProperty_of_isFreeMotion {M : Type} [TopologicalSpace M] {s : M}
    {g : I → M ≃ₜ M} (hg : IsFreeMotion s g) : ¬FixedPointProperty M := fun h ↦
  let ⟨x, hx⟩ := h.out (g 1) (g 1).continuous
  hg.2.2.2 x hx

/-! ### The cylinder -/

section Cylinder

variable {Y : Type} [TopologicalSpace Y]

/-- A fixed-point-free homeomorphism of the base gives one of the cylinder. -/
theorem cylinder_not_hfpp (f : Y ≃ₜ Y) (hf : ∀ y, f y ≠ y) :
    ¬HomeomorphismFixedPointProperty (Y × I) := fun h ↦
  let ⟨z, hz⟩ := h.out (f.prodCongr (Homeomorph.refl I))
  hf z.1 (congrArg Prod.fst hz)

end Cylinder

/-! ### The stick -/

/-- If no point disconnects `Y`, every homeomorphism of a stick on `Y` fixes the gluing point. -/
theorem cwStick_hfpp {Y : Type} [TopologicalSpace Y] [T1Space Y] [PreconnectedSpace Y]
    [Nontrivial Y] (hY : ∀ y : Y, IsPreconnected ({y}ᶜ : Set Y)) (y₀ : Y) :
    HomeomorphismFixedPointProperty (CWStick Y y₀) :=
  ⟨fun h ↦ ⟨WedgeAt.glue, cwStick_homeo_fixes_glue_of_noCutPoints hY h⟩⟩

/-- An arc attached at a point of a preconnected space gives a space that is not homogeneous: no
homeomorphism takes the free end of the arc, which does not disconnect the space, to an interior
point of the arc, which does. -/
theorem cwStick_not_homogeneous_of_preconnected {Y : Type*} [TopologicalSpace Y]
    [PreconnectedSpace Y] (y₀ : Y) : ¬HomogeneousSpace (CWStick Y y₀) :=
  OpenProblems.Solutions.Sweep30GDoubleStick.cwStick_not_homogeneous_of_preconnected y₀

/-! ### Products with a moving factor -/

section Moving

variable {B M : Type} [TopologicalSpace B] [TopologicalSpace M]

/-- A free motion of the second factor gives a fixed-point-free self-map of the product. -/
theorem prod_not_fixedPointProperty [Nonempty M]
    (hmot : ∀ s : M, ∃ g : I → M ≃ₜ M, IsFreeMotion s g) : ¬FixedPointProperty (B × M) :=
  let ⟨_, hg⟩ := hmot (Classical.arbitrary M)
  PolishSpaces.prod_not_fixedPointProperty_of_right (not_fixedPointProperty_of_isFreeMotion hg)

/-- A free motion of the second factor gives a fixed-point-free homeomorphism of the cylinder
over the product. -/
theorem prod_cylinder_not_hfpp [Nonempty M]
    (hmot : ∀ s : M, ∃ g : I → M ≃ₜ M, IsFreeMotion s g) :
    ¬HomeomorphismFixedPointProperty ((B × M) × I) :=
  let ⟨g, hg⟩ := hmot (Classical.arbitrary M)
  cylinder_not_hfpp ((Homeomorph.refl B).prodCongr (g 1)) fun y h ↦
    hg.2.2.2 y.2 (congrArg Prod.snd h)

variable [CWComplexSpace M] [CompactSpace M] [HomogeneousSpace M] [PreconnectedSpace M]
  [Nontrivial M]

/-- Every point stabilizer of `B × M` has finitely many orbits. -/
theorem prod_finiteStabilizerOrbits [CompactSpace B] [T2Space B] (hB : HasFiniteIsotopyReps B)
    (hmot : ∀ s : M, ∃ g : I → M ≃ₜ M, IsFreeMotion s g) (z : B × M) :
    FiniteStabilizerOrbits z := by
  have : T2Space M := cw_t2
  obtain ⟨g, hg⟩ := hmot z.2
  exact finiteStabilizerOrbits_prod hB (finiteStabilizerOrbits_of_homogeneous _) hg z.1

end Moving

end TopologyByExample.SphereGadgets
