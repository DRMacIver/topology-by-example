/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests

/-!
# Sequences as compact Hausdorff tests

In a T₁ space, if every term has a neighbourhood missing a tail of the
sequence, adjoining a limit gives a compact Hausdorff subspace. In the
opposite direction, a nonconstant sequence converging to each of its terms
obstructs the compact Hausdorff test for closedness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CompactTests

variable {X : Type*} [TopologicalSpace X] {s : ℕ → X}

/-- If every term has a neighbourhood avoiding all sufficiently late terms,
adjoining a single point to the range gives a Hausdorff subspace. -/
theorem t2_insert_range [T1Space X] (x : X)
    (h : ∀ n, ∃ V ∈ 𝓝 (s n), ∀ᶠ k in atTop, s k ∉ V) :
    T2Space (insert x (range s) : Set X) := by
  let K := insert x (range s)
  have ho (z : K) (hz : z.val ≠ x) : IsOpen {z} := by
    obtain ⟨n, hn⟩ := z.property.resolve_left hz
    obtain ⟨V, hV, ht⟩ := h n
    obtain ⟨m, hm⟩ := eventually_atTop.1 ht
    rw [hn] at hV
    apply isOpen_singleton_of_finite_mem_nhds z (continuous_subtypeVal.continuousAt hV)
    have hf : (insert x (s '' Iio m)).Finite := ((finite_Iio m).image s).insert _
    refine (hf.preimage Subtype.val_injective.injOn).subset ?_
    intro y hy
    rcases y.property with hxy | ⟨k, hk⟩
    · exact .inl hxy
    exact .inr ⟨k, lt_of_not_ge fun hkm ↦ hm k hkm (hk.symm ▸ hy), hk⟩
  constructor
  intro a b hab
  by_cases hax : a.val = x
  · have hbx : b.val ≠ x := fun h ↦ hab (Subtype.ext (hax.trans h.symm))
    exact ⟨_, _, isClosed_singleton.isOpen_compl, ho b hbx, hab, rfl, disjoint_compl_left⟩
  exact ⟨_, _, ho a hax, isClosed_singleton.isOpen_compl, rfl, hab.symm, disjoint_compl_right⟩

/-- A set passing the compact Hausdorff tests contains the limit of any
sequence of its points whose terms have neighbourhoods missing a tail. -/
theorem mem_of_tendsto_of_tests [T1Space X] {A : Set X} {x : X}
    (h : ∀ K : Set X, IsCompact K → T2Space K → IsClosed ((Subtype.val : K → X) ⁻¹' A))
    (ht : Tendsto s atTop (𝓝 x)) (ha : ∀ n, s n ∈ A)
    (ho : ∀ n, ∃ V ∈ 𝓝 (s n), ∀ᶠ k in atTop, s k ∉ V) : x ∈ A := by
  let K := insert x (range s)
  let u (n : ℕ) : K := ⟨s n, .inr (mem_range_self _)⟩
  have hu : Tendsto u atTop (𝓝 (⟨x, .inl rfl⟩ : K)) := tendsto_subtype_rng.2 ht
  exact (h K ht.isCompact_insert_range (t2_insert_range x ho)).mem_of_tendsto hu
    (Eventually.of_forall ha)

/-- If a sequence converges to all its terms, a Hausdorff subspace
meets its range in only finitely many points. -/
theorem finite_trace_of_tendsto_to_terms (hs : ∀ n, Tendsto s atTop (𝓝 (s n)))
    (K : Set X) [T2Space K] : ((Subtype.val : K → X) ⁻¹' range s).Finite := by
  by_cases h : ((Subtype.val : K → X) ⁻¹' range s).Subsingleton
  · exact h.finite
  obtain ⟨a, ⟨i, hi⟩, b, ⟨j, hj⟩, hab⟩ := Set.not_subsingleton_iff.mp h
  obtain ⟨U, V, ho, hp, ha, hb, hd⟩ := t2_separation hab
  obtain ⟨U', hu, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp ho
  obtain ⟨V', hv, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp hp
  have hU : s i ∈ U' := hi.symm ▸ (show a.val ∈ U' from ha)
  have hV : s j ∈ V' := hj.symm ▸ (show b.val ∈ V' from hb)
  obtain ⟨m, hm⟩ := eventually_atTop.1
    (((hs i).eventually (hu.eventually_mem hU)).and ((hs j).eventually (hv.eventually_mem hV)))
  refine (((finite_Iio m).image s).preimage Subtype.val_injective.injOn).subset ?_
  rintro z ⟨n, hn⟩
  refine ⟨n, show n < m from lt_of_not_ge fun hnm ↦ ?_, hn⟩
  have ht : z.val ∈ U' ∩ V' := hn ▸ (hm n hnm)
  exact Set.disjoint_left.mp hd (show z ∈ Subtype.val ⁻¹' U' from ht.1) ht.2

/-- A sequence in a K₃ space converging to every one of its terms is constant. -/
theorem KThree.constant_of_tendsto_to_terms [h : KThree X]
    (hs : ∀ n, Tendsto s atTop (𝓝 (s n))) (i j : ℕ) : s i = s j := by
  have he (k : ℕ) : ∀ᶠ n in atTop, s n = s k := by
    have hc : IsClosed (range s \ {s k}) := by
      apply h.out
      intro K _ _
      exact ((finite_trace_of_tendsto_to_terms hs K).subset
        (preimage_mono sdiff_subset)).isClosed
    have hk : s k ∈ (range s \ {s k})ᶜ := fun h ↦ h.2 rfl
    filter_upwards [(hs k).eventually (hc.isOpen_compl.eventually_mem hk)] with n hn
    exact not_ne_iff.mp fun h ↦ hn ⟨mem_range_self n, h⟩
  obtain ⟨n, hi, hj⟩ := ((he i).and (he j)).exists
  exact hi.symm.trans hj

end TopologyByExample.CompactTests
