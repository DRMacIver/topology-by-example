/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Products

/-!
# Embedding order of products of the chosen axes

The family of all subproducts realizes the inclusion order
of families of sets of reals, both by embeddings and by
continuous surjections in reverse.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

namespace Products

open Selection

variable {L : Set ℝ} {E : Set ℝ → Set ℝ} {A B : Set (Set ℝ)}

private theorem split (hs : A ⊆ B) :
    ∃ e : Box E A → Box E B, ∃ r : Box E B → Box E A,
      Continuous e ∧ Continuous r ∧ LeftInverse r e := by
  classical
  let e (x : Box E A) : Box E B :=
    fun i ↦ if h : i.val ∈ A then x ⟨_, h⟩ else atPos _ 0 (by simp)
  let r (y : Box E B) : Box E A := fun i ↦ y ⟨_, hs i.property⟩
  refine ⟨e, r, continuous_pi fun i ↦ ?_, continuous_pi fun _ ↦ continuous_apply _,
    fun x ↦ funext fun i ↦ ?_⟩
  · by_cases hi : i.val ∈ A
    · simp only [e, dite_eq_left hi]
      exact continuous_apply _
    simp only [e, dite_eq_right hi]
    exact continuous_const
  simp [e, r, i.property]

variable (h : Family L E)
include h

/-- Each subproduct has the same rigidity, connectivity and fixed-point properties. -/
theorem properties (A : Set (Set ℝ)) :
    ConnectedSpace (Box E A) ∧ PunctiformSpace (Box E A) ∧ RigidSpace (Box E A) ∧
    FixedPointProperty (Box E A) := by
  have : ∀ i : A, ConnectedSpace (Points (E i.val)) := fun i ↦ connected (h.member i)
  refine ⟨inferInstance, ⟨fun K hk hc x hx y hy ↦ funext fun i ↦ ?_⟩,
    ⟨fun e ↦ Homeomorph.ext fun x ↦ e.injective (idempotent h e.continuous x)⟩,
    ⟨fun f hf ↦ ⟨f (fun _ ↦ atPos _ 0 (by simp)), idempotent h hf _⟩⟩⟩
  exact (punctiform (h.member i.val) (h.throughout _)).out _
    (hk.image (continuous_apply i)) (hc.image _ (continuous_apply i).continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

/-- An embedding must retain every input coordinate. -/
theorem embeds :
    (∃ e : Box E A → Box E B, IsEmbedding e) ↔ A ⊆ B := by
  classical
  constructor
  · rintro ⟨f, hf⟩ j hj
    by_contra hn
    let i : A := ⟨j, hj⟩
    let a : Box E A := fun _ ↦ atPos _ 0 (by simp)
    let b : Box E A := update a i (atPos _ 1 (by simp))
    have he : f a = f b := by
      funext k
      apply agree h ((continuous_apply k).comp hf.continuous)
      intro l hl
      have hne : l ≠ i := fun e ↦
        hn ((show k.val = j from hl.symm.trans (congrArg Subtype.val e)) ▸ k.property)
      exact (update_of_ne hne _ _).symm
    have he' : a i = b i := congrFun (hf.injective he) i
    rw [show b i = _ from update_self i _ _] at he'
    exact zero_ne_one (congrArg pos he')
  intro hs
  obtain ⟨e, r, he, hr, hi⟩ := split (E := E) hs
  exact ⟨e, hi.isEmbedding hr he⟩

/-- A continuous surjection can only use the available coordinates. -/
theorem surjects :
    (∃ f : Box E B → Box E A, Continuous f ∧ Surjective f) ↔ A ⊆ B := by
  classical
  constructor
  · rintro ⟨f, hf, hs⟩ j hj
    by_contra hn
    let i : A := ⟨j, hj⟩
    let a : Box E A := fun _ ↦ atPos _ 0 (by simp)
    let b : Box E A := fun _ ↦ atPos _ 1 (by simp)
    obtain ⟨x, hx⟩ := hs a
    obtain ⟨y, hy⟩ := hs b
    have he : f x i = f y i :=
      agree h ((continuous_apply i).comp hf) fun k hk ↦
        (hn ((show k.val = j from hk) ▸ k.property)).elim
    rw [hx, hy] at he
    exact zero_ne_one (congrArg pos he)
  intro hs
  obtain ⟨e, r, he, hr, hi⟩ := split (E := E) hs
  exact ⟨r, hr, hi.surjective⟩

/-- All self-maps are independent clamps, and every choice is continuous. -/
theorem classification (F : Box E A → Box E A) :
    Continuous F ↔ ∀ i : A, ∃ a b : Points (E i.val), pos a ≤ pos b ∧
      ∀ x, F x i = clip a b (x i) := by
  refine ⟨fun hf i ↦ coordinate h hf i, fun hc ↦ continuous_pi fun i ↦ ?_⟩
  obtain ⟨a, b, hab, he⟩ := hc i
  rw [show (fun x ↦ F x i) = (fun x ↦ clip a b (x i)) from funext he]
  exact (continuous_clip _ _ hab).comp (continuous_apply i)

/-- The self-maps of a subproduct, together with its topological properties. -/
theorem classification_properties (A : Set (Set ℝ)) :
    (∀ F : Box E A → Box E A, Continuous F ↔ ∀ i : A, ∃ a b : Points (E i.val),
      pos a ≤ pos b ∧ ∀ x, F x i = clip a b (x i)) ∧
    ConnectedSpace (Box E A) ∧ PunctiformSpace (Box E A) ∧ RigidSpace (Box E A) ∧
    FixedPointProperty (Box E A) :=
  ⟨fun F ↦ classification h F, properties h A⟩

/-- Embedding, retraction and reverse surjection all recover the same order. -/
theorem order (A B : Set (Set ℝ)) :
    ((∃ e : Box E A → Box E B, IsEmbedding e) ↔ A ⊆ B) ∧
    ((∃ e : Box E A → Box E B, ∃ r : Box E B → Box E A, Continuous e ∧ Continuous r ∧
      LeftInverse r e) ↔ A ⊆ B) ∧
    ((∃ f : Box E B → Box E A, Continuous f ∧ Surjective f) ↔ A ⊆ B) := by
  refine ⟨embeds h, ⟨?_, split⟩, surjects h⟩
  rintro ⟨e, r, he, hr, hi⟩
  exact (embeds h).mp ⟨e, hi.isEmbedding hr he⟩

omit h in
/-- All subproducts are pairwise nonhomeomorphic under CH. -/
theorem many (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ E : Set ℝ → Set ℝ, (∀ A, ConnectedSpace (Box E A) ∧ PunctiformSpace (Box E A) ∧
      RigidSpace (Box E A) ∧ FixedPointProperty (Box E A)) ∧
      ∀ A B, Nonempty (Box E A ≃ₜ Box E B) → A = B := by
  obtain ⟨L, E, h⟩ := family ch
  refine ⟨E, properties h, ?_⟩
  rintro A B ⟨e⟩
  exact Subset.antisymm ((embeds h).mp ⟨e, e.isEmbedding⟩)
    ((embeds h).mp ⟨e.symm, e.symm.isEmbedding⟩)

end Products

end Axis

end TopologyByExample.LuzinResolution
