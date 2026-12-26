/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Quasigroup
public import Mathlib.Topology.Algebra.Group.Defs
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Instances.ZMod
import TopologyByExample.Theorems.PolishSpacesZeroDimChar

/-!
# A factor of a compact zero-dimensional quasigroup

Let `R` be a closed congruence of a compact quasigroup and let `𝒞` be a countable family of clopen
sets that determines a congruence `T`. There is a continuous map `φ` of the quasigroup to a compact
group such that two points in the same class of `R` are in the same class of `T` if and only if
they have the same value, and such that `φ` maps every class of `R` onto the group. The group is
the quotient of a class of `R` by `T`. This is a homogeneous compact metrizable space, so
it is finite or homeomorphic to the Cantor set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Quasigroup

/-- A nonempty compact space with a countable base in which all points or no points are isolated is
homeomorphic to a compact topological group. -/
theorem exists_group {F : Type} [TopologicalSpace F] [CompactSpace F] [T2Space F]
    [ZeroDimensionalSpace F] [SecondCountableTopology F] [Nonempty F]
    (h : ∀ x y : F, IsOpen {x} → IsOpen {y}) : ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ CompactSpace G ∧ Nonempty (F ≃ₜ G) := by
  by_cases hi : HasIsolatedPoint F
  · obtain ⟨x, hx⟩ := hi.exists_isOpen_singleton
    have h1 : DiscreteTopology F := discreteTopology_iff_isOpen_singleton.2 fun y ↦ h x y hx
    have h2 : Finite F := finite_of_compact_of_discrete
    obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin F
    have hn : NeZero n := ⟨fun h0 ↦ by
      subst h0
      exact (e x).elim0⟩
    have e' : F ≃ Multiplicative (ZMod n) :=
      (e.trans (ZMod.finEquiv n).toEquiv).trans Multiplicative.ofAdd
    have h3 : Finite (Multiplicative (ZMod n)) := Finite.of_equiv F e'
    exact ⟨Multiplicative (ZMod n), inferInstance, inferInstance, inferInstance, inferInstance,
      inferInstance, ⟨⟨e', continuous_of_discreteTopology, continuous_of_discreteTopology⟩⟩⟩
  · obtain ⟨e⟩ :=
      PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint hi
    have b : Bool ≃ Multiplicative (ZMod 2) := finTwoEquiv.symm.trans Multiplicative.ofAdd
    let b' : Bool ≃ₜ Multiplicative (ZMod 2) :=
      ⟨b, continuous_of_discreteTopology, continuous_of_discreteTopology⟩
    have h3 : Finite (Multiplicative (ZMod 2)) := Finite.of_equiv Bool b
    exact ⟨ℕ → Multiplicative (ZMod 2), inferInstance, inferInstance, inferInstance, inferInstance,
      inferInstance, ⟨e.trans (Homeomorph.piCongrRight fun _ ↦ b')⟩⟩

variable {X : Type} [TopologicalSpace X] {𝒞 : Set (Set X)}

omit [TopologicalSpace X] in
/-- The function has clopen preimages of the sets of the family. -/
theorem eventually_iff {Z : Type} [TopologicalSpace Z] {f : Z → X} {C : Set X}
    (hf : IsClopen (f ⁻¹' C)) (z : Z) : ∀ᶠ z' in 𝓝 z, (f z ∈ C ↔ f z' ∈ C) := by
  by_cases h : f z ∈ C
  · filter_upwards [hf.2.mem_nhds h] with z' hz'
    exact iff_of_true h hz'
  · filter_upwards [hf.compl.2.mem_nhds h] with z' hz'
    exact iff_of_false h hz'

omit [TopologicalSpace X] in
theorem isClopen_of_eventually {Z : Type} [TopologicalSpace Z] {f : Z → X} {C : Set X}
    (hf : ∀ z, ∀ᶠ z' in 𝓝 z, (f z ∈ C ↔ f z' ∈ C)) : IsClopen (f ⁻¹' C) := by
  refine ⟨isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun z hz ↦ ?_),
    isOpen_iff_mem_nhds.2 fun z hz ↦ ?_⟩
  · filter_upwards [hf z] with z' h h1
    exact hz (h.2 h1)
  · filter_upwards [hf z] with z' h
    exact h.1 hz

omit [TopologicalSpace X] in
theorem Determines.eventually {o : X → X → X} (h : Determines 𝒞 o) {Z : Type} [TopologicalSpace Z]
    {f g : Z → X} (hf : ∀ C ∈ 𝒞, ∀ z, ∀ᶠ z' in 𝓝 z, (f z ∈ C ↔ f z' ∈ C))
    (hg : ∀ C ∈ 𝒞, ∀ z, ∀ᶠ z' in 𝓝 z, (g z ∈ C ↔ g z' ∈ C)) :
    ∀ C ∈ 𝒞, ∀ z, ∀ᶠ z' in 𝓝 z, (o (f z) (g z) ∈ C ↔ o (f z') (g z') ∈ C) := by
  intro C hC z
  obtain ⟨𝓕, h𝓕, hfin, h1⟩ := h C hC
  have h2 : ∀ᶠ z' in 𝓝 z, ∀ D ∈ 𝓕, (f z ∈ D ↔ f z' ∈ D) ∧ (g z ∈ D ↔ g z' ∈ D) :=
    hfin.eventually_all.2 fun D hD ↦ (hf D (h𝓕 hD) z).and (hg D (h𝓕 hD) z)
  filter_upwards [h2] with z' hz'
  exact h1 _ _ _ _ hz'

open Classical in
/-- The characteristic function of a point for the family. -/
noncomputable def char (𝒞 : Set (Set X)) (x : X) (C : 𝒞) : Bool := decide (x ∈ (C : Set X))

omit [TopologicalSpace X] in
theorem char_eq {x y : X} : char 𝒞 x = char 𝒞 y ↔ Same 𝒞 x y := by
  simp [funext_iff, char, Same]

omit [TopologicalSpace X] in
theorem continuous_char {Z : Type} [TopologicalSpace Z] {f : Z → X}
    (hf : ∀ C ∈ 𝒞, ∀ z, ∀ᶠ z' in 𝓝 z, (f z ∈ C ↔ f z' ∈ C)) :
    Continuous fun z ↦ char 𝒞 (f z) := by
  refine continuous_pi fun C ↦ continuous_iff_continuousAt.2 fun z ↦ ?_
  refine (continuousAt_const (y := char 𝒞 (f z) C)).congr ?_
  filter_upwards [hf C C.property z] with z' hz'
  simp [char, hz']

variable [CompactSpace X] [T2Space X] {q : Quasi X} {R : X → X → Prop} (hR : IsCong q R)
  (hc : IsClosed {p : X × X | R p.1 p.2}) (h𝒞 : Good q 𝒞)
include hR hc h𝒞

omit [T2Space X] in
theorem exists_factor (a₀ : X) : ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G)
    (φ : X → G), IsTopologicalGroup G ∧ T2Space G ∧ CompactSpace G ∧ Continuous φ ∧
      (∀ x y, R x y → (φ x = φ y ↔ Same 𝒞 x y)) ∧ ∀ x c, ∃ y, R x y ∧ φ y = c := by
  have : Nonempty X := ⟨a₀⟩
  have hT := h𝒞.isCong
  obtain ⟨t, htR, ht, htc⟩ := exists_selection hR hc h𝒞.countable h𝒞.clopen
  let g (x : X) : X := q.rdiv (t a₀) (t x)
  let u (x : X) : X := q.mul (g x) x
  have hg (x : X) : R (g x) (q.rdiv a₀ x) :=
    hR.rdiv _ _ _ _ (hR.equiv.symm (htR a₀)) (hR.equiv.symm (htR x))
  have hu (x : X) : R a₀ (u x) := by
    have h1 := hR.mul _ _ _ _ (hg x) (hR.equiv.refl x)
    rw [q.rdiv_mul] at h1
    exact hR.equiv.symm h1
  have hcC (Z : Type) [TopologicalSpace Z] (f : Z → X) (hf : Continuous f) :
      ∀ C ∈ 𝒞, ∀ z, ∀ᶠ z' in 𝓝 z, (f z ∈ C ↔ f z' ∈ C) :=
    fun C hC ↦ eventually_iff ((h𝒞.clopen C hC).preimage hf)
  have huC : ∀ C ∈ 𝒞, ∀ z, ∀ᶠ z' in 𝓝 z, (u z ∈ C ↔ u z' ∈ C) :=
    h𝒞.mul.eventually (h𝒞.rdiv.eventually (fun C _ z ↦ Eventually.of_forall fun _ ↦ Iff.rfl)
      fun C hC ↦ eventually_iff (htc C hC)) (hcC X id continuous_id)
  let A : Type := {y // R a₀ y}
  have hA : CompactSpace A :=
    isCompact_iff_compactSpace.1 (hc.preimage (Continuous.prodMk_right a₀)).isCompact
  let p : A → (𝒞 → Bool) := fun y ↦ char 𝒞 y.val
  have hp : Continuous p := continuous_char (hcC A _ continuous_subtypeVal)
  have hcount : Countable 𝒞 := h𝒞.countable.to_subtype
  let F : Type := range p
  have hF : CompactSpace F := isCompact_iff_compactSpace.1 (isCompact_range hp)
  have hFne : Nonempty F := ⟨⟨_, ⟨a₀, hR.equiv.refl a₀⟩, rfl⟩⟩
  have hrf : Continuous (rangeFactorization p) := hp.subtype_mk _
  have hquot : IsQuotientMap (rangeFactorization p) :=
    hrf.isClosedMap.isQuotientMap hrf rangeFactorization_surjective
  have hiso (x y : F) (hx : IsOpen {x}) : IsOpen {y} := by
    obtain ⟨⟨z, hz⟩, rfl⟩ := rangeFactorization_surjective (f := p) x
    obtain ⟨⟨w, hw⟩, rfl⟩ := rangeFactorization_surjective (f := p) y
    have h1 (w' : A) : R a₀ (q.mul (q.rdiv z w) w'.val) := by
      have h2 := hR.mul _ _ _ _ (hR.rdiv _ _ _ _ hz hw) w'.property
      rwa [q.rdiv_mul] at h2
    let m : A → A := fun w' ↦ ⟨q.mul (q.rdiv z w) w'.val, h1 w'⟩
    have hm : Continuous m :=
      (q.continuous_mul.comp (continuous_const.prodMk continuous_subtypeVal)).subtype_mk _
    rw [← hquot.isOpen_preimage]
    convert hx.preimage (hrf.comp hm) using 1
    ext w'
    have h3 : Same 𝒞 w'.val w ↔ Same 𝒞 (q.mul (q.rdiv z w) w'.val) z := by
      constructor
      · intro h4
        have h5 := hT.mul _ _ _ _ (hT.equiv.refl (q.rdiv z w)) h4
        rwa [q.rdiv_mul] at h5
      · intro h4
        have h5 := hT.ldiv _ _ _ _ (hT.equiv.refl (q.rdiv z w)) h4
        rw [q.ldiv_mul] at h5
        have h6 : q.ldiv (q.rdiv z w) z = w := by
          have h7 := q.ldiv_mul w (q.rdiv z w)
          rwa [q.rdiv_mul] at h7
        rwa [h6] at h5
    refine Iff.trans ?_ (h3.trans ?_)
    · exact Subtype.ext_iff.trans char_eq
    · exact (Subtype.ext_iff.trans char_eq).symm
  obtain ⟨G, hG, tG, h1, h2, h3, ⟨e⟩⟩ := exists_group hiso
  let ψ : X → F := fun x ↦ rangeFactorization p ⟨u x, hu x⟩
  have hψ : Continuous ψ := (continuous_char huC).subtype_mk _
  have hψe (x y : X) : ψ x = ψ y ↔ Same 𝒞 (u x) (u y) := Subtype.ext_iff.trans char_eq
  refine ⟨G, hG, tG, fun x ↦ e (ψ x), h1, h2, h3, e.continuous.comp hψ, fun x y hxy ↦ ?_,
    fun x c ↦ ?_⟩
  · have h4 : g x = g y := congrArg (q.rdiv (t a₀)) (ht x y hxy)
    rw [e.injective.eq_iff, hψe]
    constructor
    · intro h5
      have h6 := hT.ldiv _ _ _ _ (hT.equiv.refl (g x)) h5
      simp only [u] at h6
      rwa [← h4, q.ldiv_mul, q.ldiv_mul] at h6
    · intro h5
      have h6 := hT.mul _ _ _ _ (hT.equiv.refl (g x)) h5
      simp only [u]
      rwa [← h4]
  · obtain ⟨d, rfl⟩ := e.surjective c
    obtain ⟨⟨z, hz⟩, rfl⟩ := rangeFactorization_surjective (f := p) d
    have h4 : R x (q.ldiv (g x) z) := by
      have h5 := hR.ldiv _ _ _ _ (hg x) (hR.equiv.symm hz)
      have h6 := q.ldiv_mul x (q.rdiv a₀ x)
      rw [q.rdiv_mul] at h6
      rw [h6] at h5
      exact hR.equiv.symm h5
    refine ⟨q.ldiv (g x) z, h4, congrArg e ?_⟩
    have h5 : g (q.ldiv (g x) z) = g x := congrArg (q.rdiv (t a₀)) (ht _ _ h4).symm
    have h6 : u (q.ldiv (g x) z) = z := by
      change q.mul (g (q.ldiv (g x) z)) _ = z
      rw [h5, q.mul_ldiv]
    have h7 : Same 𝒞 (u (q.ldiv (g x) z)) z := by
      rw [h6]
      exact hT.equiv.refl z
    exact Subtype.ext (char_eq.2 h7)

end TopologyByExample.OpenProblems.Resolved.Quasigroup
