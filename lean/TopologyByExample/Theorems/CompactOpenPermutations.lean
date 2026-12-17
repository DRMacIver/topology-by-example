/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Tactic.TypeStar

/-!
# Finite tests for the compact-open topology on homeomorphisms

If the target of a compact-open test has finite complement, agreement on the preimages of
those finitely many points determines whether a permutation passes the test. When the source
is finite, agreement on its points suffices. This gives continuity of the group operations
when evaluation at each individual point is locally constant.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.CompactOpenPermutations

variable {X : Type*} [TopologicalSpace X]

/-- Give the homeomorphisms their compact-open topology throughout this section. -/
local instance compactOpenTopology : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X

/-- The compact-open topology on homeomorphisms is a group topology if point evaluations are
locally constant and every compact-open test containing the identity has finite source or finite
complement of its target. -/
theorem of_finite_tests
    (agrees : ∀ (h : X ≃ₜ X) (x : X), ∀ᶠ g in 𝓝 h, g x = h x)
    (finite_test : ∀ {K U : Set X}, IsCompact K → IsOpen U → K ⊆ U → K.Finite ∨ Uᶜ.Finite) :
    CompactOpenHomeoGroup X := by
  have cont_of_agrees {Y : Type _} [TopologicalSpace Y] {f : Y → (X ≃ₜ X)}
      (hf : ∀ y x, ∀ᶠ z in 𝓝 y, f z x = f y x) : Continuous f := by
    rw [continuous_induced_rng, continuous_iff_continuousAt]
    intro y
    apply ContinuousMap.tendsto_nhds_compactOpen.mpr
    intro K hK U hU hKU
    have hsub : f y '' K ⊆ U := image_subset_iff.mpr hKU
    rcases finite_test (hK.image (f y).continuous) hU hsub with hfin | hfin
    · have hk : K.Finite := hfin.of_finite_image (f y).injective.injOn
      filter_upwards [(eventually_all_finite hk).mpr (fun x _ ↦ hf y x)] with z hz
      intro x hx
      exact hz x hx ▸ hKU hx
    · filter_upwards [(eventually_all_finite hfin).mpr (fun b _ ↦ hf y ((f y).symm b))] with z hz
      intro x hx
      by_contra hno
      have h := hz (f z x) hno
      rw [(f y).apply_symm_apply] at h
      have heq := (f z).injective h
      have eq : f z x = f y x :=
        ((f y).apply_symm_apply (f z x)).symm.trans (congrArg (f y) heq)
      exact hno (eq.symm ▸ hKU hx)
  constructor
  · apply cont_of_agrees
    rintro ⟨h, k⟩ x
    filter_upwards [(continuous_fst.continuousAt (x := (h, k))).tendsto (agrees h x),
      (continuous_snd.continuousAt (x := (h, k))).tendsto (agrees k (h x))] with p hp hq
    change p.2 (p.1 x) = k (h x)
    rw [show p.1 x = h x from hp, show p.2 (h x) = k (h x) from hq]
  · apply cont_of_agrees
    intro h x
    filter_upwards [agrees h (h.symm x)] with k hk
    exact k.symm_apply_eq.mpr (by simpa using hk.symm)

/-- In a scattered space every homeomorphism orbit is discrete as a subspace. Thus compact-open
convergence of homeomorphisms is eventually pointwise equality at each individual point. -/
theorem eventually_agrees [ScatteredSpace X] (h : X ≃ₜ X) (x : X) :
    ∀ᶠ k : X ≃ₜ X in 𝓝 h, k x = h x := by
  let S := {z | ∃ e : X ≃ₜ X, e x = z}
  obtain ⟨y, ⟨e, he⟩, U, hU, hiso⟩ := ScatteredSpace.exists_isolated (s := S)
    ⟨x, Homeomorph.refl X, rfl⟩
  let t := h.symm.trans e
  have hty : t (h x) = y := by simp [t, he]
  have hev : Continuous (fun k : X ≃ₜ X ↦ t (k x)) := t.continuous.comp <|
    (continuous_eval_const (F := C(X, X)) x).comp (show Continuous
      (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from continuous_induced_dom)
  filter_upwards [hev.continuousAt.tendsto (hty.symm ▸ hU)] with k hk
  apply t.injective
  exact (hiso ⟨hk, ⟨k.trans t, rfl⟩⟩ : t (k x) = y).trans hty.symm

/-- A sufficient compact-open criterion for scattered spaces. For each compact set in an open
set it suffices that the compact set or the complement of the open set be finite. -/
theorem of_scattered [ScatteredSpace X]
    (finite_test : ∀ {K U : Set X}, IsCompact K → IsOpen U → K ⊆ U → K.Finite ∨ Uᶜ.Finite) :
    CompactOpenHomeoGroup X := of_finite_tests eventually_agrees finite_test

/-- A compact set made entirely of isolated points is finite. -/
theorem finite_of_isolated {K : Set X} (hK : IsCompact K) (iso : ∀ x ∈ K, IsOpen ({x} : Set X)) :
    K.Finite := by
  obtain ⟨t, _, ht, cover⟩ := hK.elim_finite_subcover_image (b := K) (c := fun a ↦ {a})
    iso (fun a ha ↦ mem_iUnion₂.mpr ⟨a, ha, rfl⟩)
  exact ht.subset fun x hx ↦ by simpa using cover hx

end TopologyByExample.OpenProblems.Solutions.CompactOpenPermutations
