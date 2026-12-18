/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Analysis.Real.Cardinality

/-!
# Separating zero sets by a level with empty interior

Only countably many levels can have nonempty interior under the countable chain
condition. The F-space condition separates the two sides of any remaining level.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The countable chain condition gives a thin level even without continuity. -/
theorem exists_emptyInterior_level
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) (u : X → ℝ) :
    ∃ t ∈ Ioo (0 : ℝ) 1, interior {x | u x = t} = ∅ := by
  let F (t : ℝ) := interior {x | u x = t}
  by_contra! h
  have hn (t : ℝ) (ht : t ∈ Ioo (0 : ℝ) 1) : (F t).Nonempty :=
    h t ht
  have he {a b : ℝ} {x : X} (ha : x ∈ F a) (hb : x ∈ F b) : a = b :=
    (show u x = a from interior_subset ha).symm.trans (interior_subset hb)
  have hc' : (F '' Ioo (0 : ℝ) 1).Countable := by
    apply hc
    · rintro _ ⟨a, ha, rfl⟩
      exact ⟨isOpen_interior, hn a ha⟩
    rintro _ ⟨a, _, rfl⟩ _ ⟨b, _, rfl⟩ hne
    exact disjoint_left.mpr fun _ ha hb ↦ hne (congrArg F (he ha hb))
  have hi : InjOn F (Ioo (0 : ℝ) 1) := by
    intro a ha b _ hab
    obtain ⟨x, hx⟩ := hn a ha
    exact he hx (hab ▸ hx)
  have hle := ((mapsTo_image F _).countable_of_injOn hi hc').le_aleph0
  rw [Cardinal.mk_Ioo_real (show (0 : ℝ) < 1 from zero_lt_one)] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle

/-- A level with empty interior gives a clopen cut in an F-space. -/
theorem stronglyZeroDimensional_of_ccc_fSpace
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) [FSpace X] : StronglyZeroDimensionalSpace X := by
  constructor
  rintro _ _ ⟨f, hf, rfl⟩ ⟨g, hg, rfl⟩ hd
  have nz (x : X) : |f x| + |g x| ≠ 0 := by
    by_cases h : f x = 0
    · have h' : g x ≠ 0 := fun hg ↦ disjoint_left.mp hd (show x ∈ f ⁻¹' {0} from h) hg
      simp [h, h']
    exact (add_pos_of_pos_of_nonneg (abs_pos.mpr h) (abs_nonneg _)).ne'
  let u (x : X) := |f x| / (|f x| + |g x|)
  have hu : Continuous u := hf.abs.div (hf.abs.add hg.abs) nz
  obtain ⟨t, ⟨ht, ht'⟩, he⟩ := exists_emptyInterior_level hc u
  let p : C(X, ℝ) := ⟨fun x ↦ max (t - u x) 0, (continuous_const.sub hu).max continuous_const⟩
  let q : C(X, ℝ) := ⟨fun x ↦ max (u x - t) 0, (hu.sub continuous_const).max continuous_const⟩
  have hp : {x | p x ≠ 0} = {x | u x < t} := by ext; simp [p]
  have hq : {x | q x ≠ 0} = {x | t < u x} := by ext; simp [q]
  have hd' := FSpace.out p q
  rw [hp, hq] at hd'
  specialize hd' (disjoint_left.mpr fun x hx hy ↦ lt_asymm (show u x < t from hx) hy)
  have heq : {x | u x = t}ᶜ = {x | u x < t} ∪ {x | t < u x} := by
    ext x
    exact ne_iff_lt_or_gt
  have hdense := (interior_eq_empty_iff_dense_compl.mp he).closure_eq
  rw [heq, closure_union] at hdense
  have hcl : closure {x | u x < t} = (closure {x | t < u x})ᶜ := by
    ext x
    refine ⟨fun hx ↦ disjoint_left.mp hd' hx, fun hx ↦ ?_⟩
    have hu : x ∈ closure {x | u x < t} ∪ closure {x | t < u x} := by rw [hdense]; trivial
    exact hu.resolve_right hx
  refine ⟨_, ⟨isClosed_closure, by rw [hcl]; exact isClosed_closure.isOpen_compl⟩, ?_, ?_⟩
  · intro x (hx : f x = 0)
    apply subset_closure
    change u x < t
    simpa [u, hx] using ht
  · intro x (hx : g x = 0)
    have h : f x ≠ 0 := fun hf ↦ disjoint_left.mp hd (show x ∈ f ⁻¹' {0} from hf) hx
    intro ha
    refine disjoint_left.mp hd' ha (subset_closure ?_)
    change t < u x
    simpa [u, hx, h] using ht'

end TopologyByExample
