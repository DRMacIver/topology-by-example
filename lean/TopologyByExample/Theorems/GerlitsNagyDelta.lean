/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpGamma
import all TopologyByExample.Theorems.CoverGames

/-!
# The liminf property and separable metrizable images

The Gerlits–Nagy δ property passes to continuous images and implies that
each open ω-cover contains a countable ω-subcover. Under this last hypothesis
on a completely regular space, the γ property can be tested on its separable
metrizable continuous images. A countable family of separating functions
codes the cover into one such image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

open CoverGames

/-- The Gerlits–Nagy δ property. Starting with any open ω-cover and closing
under lower limits of sequences of sets gives the entire space as a member. -/
def GerlitsNagyDelta (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 ∈ omegaCovers X, ∀ ℒ : Set (Set X), 𝒰 ⊆ ℒ →
    (∀ A : ℕ → Set X, (∀ n, A n ∈ ℒ) →
      (⋃ n : ℕ, ⋂ k : {m : ℕ // n ≤ m}, A k.val) ∈ ℒ) →
    (univ : Set X) ∈ ℒ

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An injective sequence from a γ-subcover has the whole space as lower limit. -/
theorem OmegaGamma.delta (h : OmegaGamma X) : GerlitsNagyDelta X := by
  intro 𝒰 hu ℒ hsub hlim
  obtain ⟨𝒱, hv, hγ⟩ := h 𝒰 hu
  obtain ⟨U, hm, hi⟩ := hγ.2.exists_injective_seq
  have he : (⋃ n : ℕ, ⋂ k : {m : ℕ // n ≤ m}, U k.val) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, hn⟩ := eventually_atTop.mp (hγ.2.eventually_mem_of_injective hm hi x)
    exact mem_iUnion.mpr ⟨n, mem_iInter.mpr fun k ↦ hn _ k.property⟩
  exact he ▸ hlim U (fun n ↦ hsub (hv (hm n)))

/-- Continuous images preserve the δ property. -/
theorem GerlitsNagyDelta.image (h : GerlitsNagyDelta X) {f : X → Y} (hf : Continuous f)
    (hs : Surjective f) : GerlitsNagyDelta Y := by
  intro 𝒰 h𝒰 ℒ hsub hlim
  have hw := image_preimage_mem_omegaCovers_of_ne_univ hf h𝒰 (by
    intro U hu he
    apply h𝒰.1.not_univ
    have : U = univ := by
      rw [← image_preimage_eq U hs, he, image_univ, hs.range_eq]
    exact this ▸ hu)
  have hmem := h _ hw ((f ⁻¹' ·) '' ℒ) (image_mono hsub) (by
    intro A hA
    choose B hb he using hA
    refine ⟨_, hlim B hb, ?_⟩
    simp only [preimage_iUnion, preimage_iInter, he])
  obtain ⟨U, hu, he⟩ := hmem
  change f ⁻¹' U = univ at he
  rwa [← image_preimage_eq U hs, he, image_univ, hs.range_eq] at hu

/-- The δ property implies ω-Lindelöfness. A countable family covering
all finite parts of a set can be combined across the terms of a lower limit. -/
theorem GerlitsNagyDelta.omegaLindelof (h : GerlitsNagyDelta X) :
    CountableSubcover .omega X := by
  constructor
  intro 𝒰 h𝒰
  have hw : 𝒰 ∈ omegaCovers X :=
    mem_omegaCovers_of_forall_finset_subset h𝒰.2.1 (h𝒰.2.2.1 (by intro h'; cases h'))
      fun F ↦ h𝒰.2.2.2 F F.finite_toSet
  let ℒ : Set (Set X) := {B | ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧
    ∀ s : Set X, s.Finite → s ⊆ B → ∃ V ∈ 𝒱, s ⊆ V}
  have hsub : 𝒰 ⊆ ℒ := fun U hu ↦
    ⟨{U}, singleton_subset_iff.mpr hu, countable_singleton _, fun _ _ hs ↦ ⟨U, rfl, hs⟩⟩
  have hlim : ∀ A : ℕ → Set X, (∀ n, A n ∈ ℒ) →
      (⋃ n : ℕ, ⋂ k : {m : ℕ // n ≤ m}, A k.val) ∈ ℒ := by
    intro A hA
    choose V hv hc hf using hA
    refine ⟨⋃ n, V n, iUnion_subset hv, countable_iUnion hc, fun s hs hsa ↦ ?_⟩
    have hev : ∀ᶠ k in atTop, ∀ x ∈ s, x ∈ A k := by
      apply (eventually_all_finite hs).mpr
      intro x hx
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hsa hx)
      exact eventually_atTop.mpr ⟨n, fun k hk ↦ mem_iInter.mp hn ⟨k, hk⟩⟩
    obtain ⟨k, hk⟩ := hev.exists
    obtain ⟨W, hw', hsw⟩ := hf k s hs (fun x ↦ hk x)
    exact ⟨W, mem_iUnion.mpr ⟨k, hw'⟩, hsw⟩
  obtain ⟨V, hv, hc, hf⟩ := h _ hw ℒ hsub hlim
  exact ⟨V, hv, hc, fun s hs ↦ hf s hs (subset_univ s)⟩

/-- For a completely regular ω-Lindelöf space it suffices to test the γ property
on separable metrizable images. -/
theorem omegaGamma_of_projective [CompletelyRegularSpace X]
    (h : CountableSubcover .omega X)
    (hp : ∀ (Y : Type) [TopologicalSpace Y] [SeparableSpace Y] [MetrizableSpace Y],
      ∀ f : X → Y, Continuous f → Surjective f → OmegaGamma Y) :
    OmegaGamma X := by
  classical
  intro 𝒰 h𝒰
  let T := {f : C(X, unitInterval) | ∃ U ∈ 𝒰, ∀ x ∉ U, f x = 1}
  let V (f : T) := {x | f.val x ≠ 1}
  have ho (f : T) : IsOpen (V f) :=
    isOpen_ne_fun f.val.continuous continuous_const
  have hc (s : Set X) (hs : s.Finite) : ∃ f : T, s ⊆ V f := by
    obtain ⟨U, hu, hsu⟩ := h𝒰.2.finite_subset hs.toFinset
    obtain ⟨f, hz, he⟩ := PointwiseFunctionSpace.exists_path_interpolant Path.id hs
      (h𝒰.1.isOpen _ hu) (by simpa only [hs.coe_toFinset] using hsu)
    exact ⟨⟨f.toContinuousMap, U, hu, he⟩, fun x hx ↦ (hz x hx).trans_ne zero_ne_one⟩
  obtain ⟨I, hi, hI⟩ := h.thin_omega V ho hc
  obtain ⟨i, hi', -⟩ := hI ∅ finite_empty
  obtain ⟨u, hu⟩ := hi.exists_eq_range ⟨i, hi'⟩
  let e (x : X) (n : ℕ) := (u n).val x
  have he : Continuous e := continuous_pi fun n ↦ (u n).val.continuous
  have hg := hp (range e) (rangeFactorization e) he.rangeFactorization
    rangeFactorization_surjective
  let W (n : ℕ) := {y : range e | y.val n ≠ 1}
  have hw (n : ℕ) : IsOpen (W n) :=
    isOpen_ne_fun ((continuous_apply n).comp continuous_subtypeVal) continuous_const
  have hcov (F : Finset (range e)) : ∃ n, (F : Set (range e)) ⊆ W n := by
    obtain ⟨r, hr⟩ := (rangeFactorization_surjective (f := e)).hasRightInverse
    obtain ⟨t, ht, hst⟩ := hI _ (F.finite_toSet.image r)
    rw [hu] at ht
    obtain ⟨n, rfl⟩ := ht
    refine ⟨n, fun y hy ↦ ?_⟩
    have : rangeFactorization e (r y) ∈ W n := hst (mem_image_of_mem r hy)
    rwa [hr y] at this
  obtain ⟨v, hv⟩ := hg.eventually_mem W hw hcov
  choose U hm hout using fun n ↦ (u (v n)).property
  refine ⟨range U, range_subset_iff.mpr hm, range_mem_gammaCovers_of_eventually _
    (fun n ↦ h𝒰.1.isOpen _ (hm n)) (fun n heq ↦ h𝒰.1.not_univ (heq ▸ hm n)) ?_⟩
  intro x
  exact (hv (rangeFactorization e x)).mono fun n hn ↦ by_contra fun hx ↦ hn (hout n x hx)

end TopologyByExample.SelectionPrinciples
