/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Entries
public import TopologyByExample.Forcing.CohenSymmetry.Maps

/-!
# Finite tests in the ambient universe

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

open Coding

variable {α : Type} {I X : ZFSet.{0}} (e : Coding α I)

private theorem disjoint_image {F G : Finset (Set ℕ)} (hd : Disjoint F G) :
    ∀ x ∈ reals.image (F : Set (Set ℕ)), x ∉ reals.image (G : Set (Set ℕ)) := by
  intro x hx hy
  obtain ⟨S, rfl⟩ := ZFSet.mem_range.mp hx
  exact Finset.disjoint_left.mp hd S.property (reals.mem_image.mp hy)

private theorem disjoint_pre {A B : ZFSet.{0}} (ha : IsFiniteIn Set.univ A)
    (hb : IsFiniteIn Set.univ B) (hd : ∀ x ∈ A, x ∉ B) :
    Disjoint (reals.pre_finite ha).toFinset (reals.pre_finite hb).toFinset := by
  rw [Finset.disjoint_left]
  exact fun S hx hy ↦ hd (reals.enc S)
    ((reals.pre_finite ha).mem_toFinset.mp hx) ((reals.pre_finite hb).mem_toFinset.mp hy)

/-- Transport both finite tests along the presentation of the reals. -/
theorem realises_iff :
    (∃ f ∈ Set.univ, RealisesIn Set.univ (powersetIn Set.univ ZFSet.omega) I X f) ↔
    ∃ u : Set ℕ → α, ∀ F G : Finset (Set ℕ), Disjoint F G →
      ∃ n : ℕ, (∀ S ∈ F, n ∈ entries e X ∅ (u S)) ∧
        (∀ S ∈ G, n ∈ entries e X {∅} (u S)) := by
  classical
  constructor
  · rintro ⟨f, _, hf, ht⟩
    obtain ⟨u, hu⟩ := reals.read_func e hf
    refine ⟨u, fun F G hd ↦ ?_⟩
    obtain ⟨m, hm, ha, hb⟩ := ht _ (Set.mem_univ _) _ (Set.mem_univ _)
      (reals.image_sub _) (reals.image_sub _) (reals.image_finite F.finite_toSet)
      (reals.image_finite G.finite_toSet) (disjoint_image hd)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨n, fun S hs ↦ ha _ (reals.mem_image.mpr hs) _ (e.mem _) (hu S),
      fun S hs ↦ hb _ (reals.mem_image.mpr hs) _ (e.mem _) (hu S)⟩
  rintro ⟨u, hu⟩
  refine ⟨_, Set.mem_univ _, reals.relation_func e u, fun A _ B _ ha hb hfa hfb hd ↦ ?_⟩
  obtain ⟨n, hn, hn'⟩ := hu _ _ (disjoint_pre hfa hfb hd)
  refine ⟨_, zfNat_mem_omega n, fun x hx i _ hi ↦ ?_, fun x hx i _ hi ↦ ?_⟩
  · obtain ⟨S, rfl⟩ := reals.onto _ (ha hx)
    rw [← (reals.mem_relation e).mp hi]
    exact hn S ((reals.pre_finite hfa).mem_toFinset.mpr hx)
  obtain ⟨S, rfl⟩ := reals.onto _ (hb hx)
  rw [← (reals.mem_relation e).mp hi]
  exact hn' S ((reals.pre_finite hfb).mem_toFinset.mpr hx)

end TopologyByExample.Forcing.CohenSymmetry
