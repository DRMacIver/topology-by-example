/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UrysohnSphere.Continuity.Closure
public import TopologyByExample.Theorems.UrysohnSphere.Continuity.Amalgamation
public import TopologyByExample.Theorems.UrysohnSphere.Continuity.Diagonal
import Mathlib.Data.Finset.Powerset

/-!
# A countable dense subspace for a prescribed cover

Given a cover by translates of a set of isometries, close a countable dense subspace under
the translations, finite isometry witnesses, and putative counterexamples to the stabilizer
conclusion. This gives the reduction of Sabok, *Automatic continuity for isometry groups*,
Lemma 6.1 directly for metric spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open scoped Pointwise

namespace TopologyByExample.Urysohn

variable {U : Type} [MetricSpace U] {D : Set U}

private def GoodGraph (R : Finset (U × U)) : Prop :=
  ∀ p ∈ R, ∀ q ∈ R, dist p.1 q.1 = dist p.2 q.2

private theorem graph_witness (h : Sphere U) (R : Finset (U × U)) :
    ∃ g : U ≃ᵢ U, GoodGraph R → ∀ p ∈ R, g p.1 = p.2 := by
  by_cases hr : GoodGraph R
  · obtain ⟨g, hg⟩ := h.match_tuple (a := fun p : R ↦ p.val.1) (b := fun p : R ↦ p.val.2)
      (fun p q ↦ hr p p.property q q.property)
    exact ⟨g, fun _ p hp ↦ hg ⟨p, hp⟩⟩
  · exact ⟨1, fun h' ↦ (hr h').elim⟩

private theorem homogeneous_subspace
    (hw : ∀ R : Finset (U × U), (∀ p ∈ R, p.1 ∈ D ∧ p.2 ∈ D) → GoodGraph R →
      ∃ g : U ≃ᵢ U, Stable D g ∧ ∀ p ∈ R, g p.1 = p.2) : FiniteHomogeneous D := by
  intro I _ a b he
  let graph := fun i ↦ ((a i).val, (b i).val)
  let R := (Set.finite_range graph).toFinset
  have hR (p : U × U) : p ∈ R ↔ p ∈ Set.range graph := Set.Finite.mem_toFinset _
  have hs : ∀ p ∈ R, p.1 ∈ D ∧ p.2 ∈ D := by
    intro p hp
    obtain ⟨i, rfl⟩ := (hR p).mp hp
    exact ⟨(a i).property, (b i).property⟩
  have hr : GoodGraph R := by
    intro p hp q hq
    obtain ⟨i, rfl⟩ := (hR p).mp hp
    obtain ⟨j, rfl⟩ := (hR q).mp hq
    exact he i j
  obtain ⟨g, hg, h⟩ := hw R hs hr
  exact ⟨hg.restrict, fun i ↦ Subtype.ext (h _ ((hR _).mpr ⟨i, rfl⟩))⟩

private theorem eppa_subspace (h : Sphere U) (hh : FiniteHomogeneous D)
    (hw : ∀ A : Finset D, ∃ B : Finset U, (B : Set U) ⊆ D ∧ ambient A ⊆ B ∧
      ∀ g : U ≃ᵢ U, ∃ f : U ≃ᵢ U, (∀ x ∈ ambient A, g x ∈ ambient A → f x = g x) ∧
        (∀ x ∈ B, f x ∈ B)) : HasEPPA D := by
  intro A
  obtain ⟨B, hB, hs, hp⟩ := hw A
  obtain ⟨C, rfl⟩ := exists_ambient B hB
  have hac := ambient_mono.mp hs
  refine ⟨C, hac, fun g ↦ ?_⟩
  obtain ⟨l, hl⟩ := h.match_tuple (a := fun x : A ↦ x.val.val)
    (b := fun x : A ↦ (g x).val) (fun x y ↦ (g.dist_eq _ _).symm)
  obtain ⟨f, hf, hfc⟩ := hp l
  let b : C → D := fun x ↦ ⟨f x.val, hB (hfc _ (val_mem_ambient.mpr x.property))⟩
  obtain ⟨k, hk⟩ := hh (a := fun x : C ↦ x.val) (b := b) (fun x y ↦ (f.dist_eq _ _).symm)
  have heq (x : D) (hx : x ∈ C) : (k x).val = f x :=
    congrArg (Subtype.val : D → U) (hk ⟨x, hx⟩)
  refine ⟨k, ?_, fun x hx ↦ val_mem_ambient.mp ?_⟩
  · intro x hx hg
    have hl' : l x = (g x).val := hl ⟨x, hx⟩
    apply Subtype.ext
    rw [heq x (hac hx), hf x (val_mem_ambient.mpr hx), hl']
    rwa [hl', val_mem_ambient]
  · rw [heq _ hx]
    exact hfc _ (val_mem_ambient.mpr hx)

private theorem free_subspace
    (hw : ∀ A B : Finset D, A ⊆ B → ∃ t : U ≃ᵢ U, Stable D t ∧ Fixes (ambient A) t ∧
      ∀ x ∈ ambient B, ∀ y ∈ ambient B, Across (ambient A) x y (dist x (t y))) :
    HasFreeCopies D := by
  intro A B hs
  obtain ⟨t, ht, hfix, hc⟩ := hw A B hs
  refine ⟨ht.restrict, fun x hx ↦ Subtype.ext (hfix _ (val_mem_ambient.mpr hx)), ?_⟩
  intro x hx y hy r
  change dist x.val (t y) ≤ r ↔ _
  rw [hc x (val_mem_ambient.mpr hx) y (val_mem_ambient.mpr hy) r]
  apply or_congr_right
  constructor
  · rintro ⟨a, ha, he⟩
    obtain ⟨z, hz, rfl⟩ := mem_ambient.mp ha
    exact ⟨z, hz, he⟩
  · rintro ⟨a, ha, he⟩
    exact ⟨a, val_mem_ambient.mpr ha, he⟩

private theorem copy_witness (h : Sphere U) (B A : Finset U) :
    ∃ t : U ≃ᵢ U, A ⊆ B → Fixes A t ∧ ∀ x ∈ B, ∀ y ∈ B, Across A x y (dist x (t y)) := by
  by_cases hs : A ⊆ B
  · obtain ⟨t, ht⟩ := h.hasFreeCopies A B hs
    exact ⟨t, fun _ ↦ ht⟩
  · exact ⟨1, fun h' ↦ (hs h').elim⟩

/-- A countable dense subspace with the finite extension and amalgamation properties,
preserved by a prescribed sequence of isometries and one isometry per finite subset. -/
theorem Sphere.countable_model (h : Sphere U) (he : HasEPPA U)
    (l : ℕ → (U ≃ᵢ U)) (f : Finset U → (U ≃ᵢ U)) :
    ∃ D : Set U, D.Countable ∧ Dense D ∧ HasEPPA D ∧ HasAmalgamation D ∧
      (∀ n, Stable D (l n)) ∧ ∀ A : Finset D, Stable D (f (ambient A)) := by
  classical
  have := h.2.1
  obtain ⟨E, hE, hd⟩ := TopologicalSpace.exists_countable_dense U
  choose grow hg hgp using he
  choose copy hcopy using copy_witness h
  choose witness hw using graph_witness h
  let G := fun B : Finset U ↦
    insert (f B) (Set.range l) ∪ copy B '' (B.powerset : Set (Finset U)) ∪
      witness '' ((B ×ˢ B).powerset : Set (Finset (U × U)))
  have hG (B) : (G B).Countable :=
    (((Set.countable_range l).insert _).union
      (B.powerset.finite_toSet.countable.image _)).union
        ((B ×ˢ B).powerset.finite_toSet.countable.image _)
  obtain ⟨D, hs, hD, hclosed⟩ := countable_closure hE grow G hG
  have hhom : FiniteHomogeneous D := by
    apply homogeneous_subspace
    intro R hR hr
    let B := R.image Prod.fst ∪ R.image Prod.snd
    have hB : (B : Set U) ⊆ D := by
      intro x hx
      rcases Finset.mem_union.mp hx with hx | hx
      · obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hx
        exact (hR _ hp).1
      · obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hx
        exact (hR _ hp).2
    have hsub : R ⊆ B ×ˢ B := fun p hp ↦ Finset.mem_product.mpr
      ⟨Finset.mem_union_left _ (Finset.mem_image_of_mem _ hp),
        Finset.mem_union_right _ (Finset.mem_image_of_mem _ hp)⟩
    exact ⟨witness R, (hclosed B hB).2 _ (.inr ⟨R, Finset.mem_powerset.mpr hsub, rfl⟩), hw R hr⟩
  have hfree : HasFreeCopies D := by
    apply free_subspace
    intro A B hab
    have hsub := ambient_mono.mpr hab
    exact ⟨copy (ambient B) (ambient A), (hclosed _ (ambient_subset B)).2 _
      (.inl (.inr ⟨ambient A, Finset.mem_powerset.mpr hsub, rfl⟩)), hcopy _ _ hsub⟩
  refine ⟨D, hD, hd.mono hs, eppa_subspace h hhom ?_, hfree.amalgamation hhom, ?_, ?_⟩
  · exact fun A ↦ ⟨_, (hclosed _ (ambient_subset A)).1, hg _, hgp _⟩
  · exact fun n ↦ (hclosed ∅ (by simp only [Finset.coe_empty, Set.empty_subset])).2 _
      (.inl (.inl (.inr ⟨n, rfl⟩)))
  · exact fun A ↦ (hclosed _ (ambient_subset A)).2 _ (.inl (.inl (.inl rfl)))

/-- The tenth power of a symmetric countably syndetic subset contains the stabilizer
of some finite set, now for the full group of the complete space. -/
theorem Sphere.exists_stabilizer (h : Sphere U) (he : HasEPPA U)
    {W : Set (U ≃ᵢ U)} {l : ℕ → (U ≃ᵢ U)} (hs : ∀ g ∈ W, g⁻¹ ∈ W)
    (hc : ∀ g, ∃ n, (l n)⁻¹ * g ∈ W) :
    ∃ A : Finset U, ∀ g, Fixes A g → g ∈ W ^ 10 := by
  by_contra! hbad
  choose f hf hf' using hbad
  obtain ⟨D, hD, hd, he', ham, hl, hfm⟩ := h.countable_model he l f
  have : Countable D := hD
  have := h.1
  obtain ⟨e, _, heq⟩ := extension_hom hd
  let W' := e ⁻¹' W
  let l' := fun n ↦ (hl n).restrict
  have hs' (g) (hg : g ∈ W') : g⁻¹ ∈ W' := by
    change e g⁻¹ ∈ W
    rw [map_inv]
    exact hs _ hg
  have hc' (g) : ∃ n, (l' n)⁻¹ * g ∈ W' := by
    obtain ⟨n, hn⟩ := hc (e g)
    refine ⟨n, ?_⟩
    change e ((hl n).restrict⁻¹ * g) ∈ W
    rwa [map_mul, map_inv, heq]
  obtain ⟨A, hA⟩ := FiniteAgreement.exists_stabilizer he' ham hs' hc'
  have hfix : Fixes A (hfm A).restrict :=
    fun x hx ↦ Subtype.ext (hf _ x (val_mem_ambient.mpr hx))
  have hmem : e (hfm A).restrict ∈ W ^ 10 :=
    Set.preimage_pow_subset e W 10 (hA _ hfix)
  rw [heq] at hmem
  exact hf' _ hmem

end TopologyByExample.Urysohn
