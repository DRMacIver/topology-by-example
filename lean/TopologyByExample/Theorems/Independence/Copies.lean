/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.Punctured
public import TopologyByExample.Theorems.CorsonCcc.Poset

/-!
# Repeating vertices in ccc complexes

A countable-to-one pullback preserves the ccc complex axioms. We use the
projection from a product with the natural numbers to give each vertex
countably many copies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CorsonCcc

namespace Punctured

variable {E A : Type} [DecidableEq E] {C : Set (Finset E)}

/-- Pull back the system of faces along a countable-to-one map. -/
theorem lift_complex (h : IsCccComplex C) (f : A → E) (hf : ∀ i, (f ⁻¹' {i}).Countable) :
    IsCccComplex {F : Finset A | F.image f ∈ C} where
  hereditary F G hg hfg := h.hereditary hg (Finset.image_mono f hfg)
  singleton_mem a := by simpa using h.singleton_mem (f a)
  ccc S hs hn := by
    classical
    let π (F : Finset A) := F.image f
    suffices ∃ F ∈ S, ∃ G ∈ S, F ≠ G ∧ π F ∪ π G ∈ C by
      obtain ⟨F, hF, G, hG, hne, hu⟩ := this
      exact ⟨F, hF, G, hG, hne, F ∪ G, by simpa [π, Finset.image_union] using hu,
        Finset.subset_union_left, Finset.subset_union_right⟩
    by_cases hi : InjOn π S
    · obtain ⟨_, ⟨F, hF, rfl⟩, _, ⟨G, hG, rfl⟩, hne, K, hk, hf, hg⟩ :=
        h.ccc (π '' S) (by rintro _ ⟨F, hF, rfl⟩; exact hs hF)
          (fun hc ↦ hn (countable_of_injective_of_countable_image hi hc))
      exact ⟨F, hF, G, hG, fun he ↦ hne (congrArg π he),
        h.hereditary hk (Finset.union_subset hf hg)⟩
    · simp only [InjOn, not_forall] at hi
      obtain ⟨F, hF, G, hG, he, hne⟩ := hi
      exact ⟨F, hF, G, hG, hne, by rw [he, Finset.union_self]; exact hs hG⟩
  countable_of_homogeneous B hb := by
    classical
    have hc : (f '' B).Countable := by
      refine h.countable_of_homogeneous _ fun F hF ↦ ?_
      obtain ⟨G, hg, rfl⟩ := Finset.subset_set_image_iff.mp hF
      exact hb G hg
    exact (hc.biUnion fun i _ ↦ hf i).mono fun a ha ↦
      mem_biUnion (mem_image_of_mem f ha) rfl

/-- A finite set of tagged vertices is a face iff its projection is a face. -/
def copies (C : Set (Finset E)) : Set (Finset (E × ℕ)) :=
  {F | F.image Prod.fst ∈ C}

theorem copies_complex (h : IsCccComplex C) : IsCccComplex (copies C) := by
  refine lift_complex (A := E × ℕ) h Prod.fst fun i ↦ ?_
  refine (countable_range (fun n : ℕ ↦ (i, n))).mono ?_
  intro x hx
  exact mem_range.mpr ⟨x.2, Prod.ext (show x.1 = i from hx).symm rfl⟩

/-- A nonempty tagged support gives a point when its projection is homogeneous. -/
theorem realize {S : Set (E × ℕ)} (hs : S.Nonempty)
    (hc : ∀ F : Finset E, (F : Set E) ⊆ Prod.fst '' S → F ∈ C) :
    ∃ x : Space (copies C), ∀ i, bits x i = true ↔ i ∈ S := by
  classical
  let f (i : E × ℕ) := decide (i ∈ S)
  have hf : f ∈ cccComplexCarrier (copies C) := by
    intro T ht
    refine hc _ ?_
    intro a ha
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp ha
    exact mem_image_of_mem _ (of_decide_eq_true (ht i hi))
  obtain ⟨i, hi⟩ := hs
  exact ⟨⟨⟨f, hf⟩, i, decide_eq_true hi⟩, fun j ↦ decide_eq_true_iff⟩

theorem realize_finite (h : IsCccComplex C) {S : Set (E × ℕ)} (hs : S.Nonempty)
    {F : Finset E} (hf : F ∈ C) (hsub : Prod.fst '' S ⊆ F) :
    ∃ x : Space (copies C), ∀ i, bits x i = true ↔ i ∈ S :=
  realize hs fun _ ht ↦ h.hereditary hf (ht.trans hsub)

end Punctured

end TopologyByExample.Independence
