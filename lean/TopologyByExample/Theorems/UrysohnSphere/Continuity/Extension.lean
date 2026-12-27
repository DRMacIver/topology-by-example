/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UrysohnSphere.Continuity.Generic
public import Mathlib.Data.Fintype.Option

/-!
# Extending a generic tuple by one isometry

We use finite extension of partial isometries and amalgamation to impose the requirements
directly on the last coordinate of the tuple. Thus the set of generic extensions is comeagre
without an appeal to a general theorem about sections of comeagre sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Urysohn

/-- An isometric copy of `B` over `A` can be chosen so that compatible automorphisms of
`C` and `B` act simultaneously on `C` and the copy. -/
def HasAmalgamation (D : Type) [MetricSpace D] : Prop :=
  ∀ A B C : Finset D, A ⊆ B → A ⊆ C →
    ∃ t : D ≃ᵢ D, Fixes A t ∧ ∀ f g : D ≃ᵢ D,
      (∀ x ∈ C, f x ∈ C) → (∀ x ∈ B, g x ∈ B) → (∀ x ∈ A, f x ∈ A) →
      Agree A f g → ∃ k : D ≃ᵢ D, Agree C k f ∧ ∀ x ∈ B, k (t x) = t (g x)

namespace FiniteAgreement

variable {D ι : Type} [MetricSpace D]

/-- Adjoin one coordinate to a tuple. -/
def adjoin (u : ι → (D ≃ᵢ D)) (x : D ≃ᵢ D) : Option ι → (D ≃ᵢ D)
  | none => x
  | some i => u i

variable {A B : Finset D} {u v : ι → (D ≃ᵢ D)}

/-- A tuple preserves a set if it agrees there with a tuple preserving it. -/
theorem Invariant.of_agree (h : Invariant v A) (heq : ∀ i, Agree A (u i) (v i)) :
    Invariant u A := by
  intro i z hz
  rw [heq i z hz]
  exact h i z hz

/-- Agreement on the new coordinate suffices for agreement on the whole tuple. -/
theorem agree_adjoin (u : ι → (D ≃ᵢ D)) {x y : D ≃ᵢ D} (h : Agree A x y) :
    ∀ i, Agree A (adjoin u x i) (adjoin u y i)
  | none => h
  | some _ => fun _ _ ↦ rfl

/-- Embed a finite extension on the original coordinates and transport the last
coordinate by the embedding. -/
theorem Generic.lift (hu : Generic u) (f : Option ι → (D ≃ᵢ D))
    (hs : A ⊆ B) (ha : Invariant u A) (hb : Invariant f B)
    (heq : ∀ i, Agree A (u i) (f (some i))) :
    ∃ (t x : D ≃ᵢ D), Fixes A t ∧ Intertwines f (adjoin u x) B t := by
  obtain ⟨t, ht, hf⟩ := hu.extend A B (fun i ↦ f (some i)) hs ha
    (fun i ↦ hb (some i)) heq
  refine ⟨t, transport f t none, ht, ?_⟩
  rintro (_ | i) z hz
  · exact transport_apply _ _ _ _
  · exact hf i z hz

/-- Given a finite prescription for a new isometry, it may be chosen to preserve
a common finite orbit with the original tuple. -/
theorem Generic.close (hu : Generic u) (he : HasEPPA D) (x : D ≃ᵢ D) (E : Finset D) :
    ∃ (B : Finset D) (y : D ≃ᵢ D), E ⊆ B ∧ Agree E y x ∧ Invariant (adjoin u y) B := by
  classical
  obtain ⟨C, hc, hC⟩ := hu.finiteOrbit (E ∪ E.image x)
  obtain ⟨B, hs, hall⟩ := he C
  choose f hf hfb using fun i ↦ hall (adjoin u x i)
  have hcompat : ∀ i, Agree C (u i) (f (some i)) :=
    fun i z hz ↦ (hf (some i) z hz (hC i z hz)).symm
  obtain ⟨t, y, ht, hty⟩ := hu.lift f hs hC hfb hcompat
  have hsub : E ⊆ C := Finset.subset_union_left.trans hc
  refine ⟨B.image t, y, fun z hz ↦ Finset.mem_image.mpr
    ⟨z, hs (hsub hz), ht _ (hsub hz)⟩, ?_, hty.invariant hfb⟩
  intro z hz
  have hm : x z ∈ C := hc (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hz))
  have h := hty none z (hs (hsub hz))
  change y (t z) = t (f none z) at h
  have heq : f none z = x z := hf none z (hsub hz) hm
  rwa [ht z (hsub hz), heq, ht _ hm] at h

/-- Each single finite orbit requirement holds on a dense open set. -/
theorem Generic.dense_orbit (hu : Generic u) (he : HasEPPA D) (L : Finset D) :
    DenseCondition (fun x ↦ ∃ B, L ⊆ B ∧ Invariant (adjoin u x) B) := by
  classical
  intro x E
  obtain ⟨B, y, hB, hy, hb⟩ := hu.close he x (E ∪ L)
  exact ⟨y, B, hy.mono Finset.subset_union_left, fun z hz ↦
    ⟨B, Finset.subset_union_right.trans hB, hb.of_agree (agree_adjoin _ hz)⟩⟩

/-- Amalgamate the two prescribed finite actions over the base and then transport the
result to the original tuple. -/
theorem Generic.amalgamate (hu : Generic u) (ham : HasAmalgamation D)
    (v : Option ι → (D ≃ᵢ D)) (x : D ≃ᵢ D) {C : Finset D}
    (hab : A ⊆ B) (hac : A ⊆ C) (ha : Invariant (adjoin u x) A)
    (hb : Invariant v B) (hc : Invariant (adjoin u x) C)
    (heq : ∀ i, Agree A (adjoin u x i) (v i)) :
    ∃ (y t : D ≃ᵢ D), Agree C y x ∧ Fixes A t ∧ Intertwines v (adjoin u y) B t := by
  classical
  obtain ⟨t, ht, hjoin⟩ := ham A B C hab hac
  choose f hf hft using fun i ↦ hjoin (adjoin u x i) (v i) (hc i) (hb i) (ha i) (heq i)
  have hF : Invariant f (C ∪ B.image t) := by
    intro i z hz
    rcases Finset.mem_union.mp hz with hz | hz
    · rw [hf i z hz]
      exact Finset.mem_union_left _ (hc i z hz)
    · obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hz
      rw [hft i w hw]
      exact Finset.mem_union_right _ (Finset.mem_image_of_mem _ (hb i w hw))
  obtain ⟨j, y, hj, hjf⟩ := hu.lift f Finset.subset_union_left
    (fun i ↦ hc (some i)) hF (fun i ↦ (hf (some i)).symm)
  refine ⟨y, j * t, ?_, ?_, ?_⟩
  · intro z hz
    have h := hjf none z (Finset.mem_union_left _ hz)
    change y (j z) = j (f none z) at h
    have he : f none z = x z := hf none z hz
    rwa [hj z hz, he, hj (x z) (hc none z hz)] at h
  · intro z hz
    change j (t z) = z
    rw [ht z hz, hj z (hac hz)]
  · intro i z hz
    change adjoin u y i (j (t z)) = j (t (v i z))
    rw [hjf i _ (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hz)), hft i z hz]

/-- A single extension requirement is dense. Incompatibility is witnessed on the
finite base and a successful embedding is witnessed on a finite image. -/
theorem Generic.dense_extension (hu : Generic u) (he : HasEPPA D)
    (ham : HasAmalgamation D) (A B : Finset D) (v : Option ι → (D ≃ᵢ D)) :
    DenseCondition (fun x ↦ EmbedsOver (adjoin u x) v A B) := by
  classical
  intro x E
  obtain ⟨C, y, hC, hy, hc⟩ := hu.close he x (A ∪ E)
  have hac : A ⊆ C := Finset.subset_union_left.trans hC
  have hec : E ⊆ C := Finset.subset_union_right.trans hC
  by_cases h : A ⊆ B ∧ Invariant (adjoin u y) A ∧ Invariant v B ∧
      ∀ i, Agree A (adjoin u y i) (v i)
  · obtain ⟨hab, ha, hb, heq⟩ := h
    obtain ⟨z, t, hz, ht, htv⟩ := hu.amalgamate ham v y hab hac ha hb hc heq
    refine ⟨z, B.image t, (hz.mono hec).trans (hy.mono Finset.subset_union_right),
      fun k hk _ _ _ _ ↦ ⟨t, ht, fun i w hw ↦ ?_⟩⟩
    exact (agree_adjoin u hk i _ (Finset.mem_image_of_mem _ hw)).trans (htv i w hw)
  · refine ⟨y, A, hy.mono Finset.subset_union_right, fun k hk hs ha hb heq ↦ ?_⟩
    have he' := agree_adjoin u hk.symm
    exact (h ⟨hs, ha.of_agree he', hb, fun i ↦ (he' i).trans (heq i)⟩).elim

/-- The finite tuple of restrictions to `B` suffices for testing the extension property. -/
theorem EmbedsOver.of_agree {w : ι → (D ≃ᵢ D)} (h : EmbedsOver u v A B)
    (heq : ∀ i, Agree B (v i) (w i)) : EmbedsOver u w A B := by
  intro hs ha hb h'
  obtain ⟨t, ht, htv⟩ := h hs ha (hb.of_agree heq)
    (fun i ↦ (h' i).trans ((heq i).symm.mono hs))
  refine ⟨t, ht, fun i x hx ↦ ?_⟩
  rw [htv i x hx, heq i x hx]

/-- Only countably many finite prescriptions occur. -/
theorem Generic.large_extension [Countable D] [Finite ι] (hu : Generic u) (he : HasEPPA D)
    (ham : HasAmalgamation D) (A B : Finset D) :
    Large (fun x ↦ ∀ v, EmbedsOver (adjoin u x) v A B) := by
  let code := fun (v : Option ι → (D ≃ᵢ D)) (i : Option ι) (b : B) ↦ v i b
  choose rep hrep using fun p : Set.range code ↦ p.property
  refine (large_forall fun p ↦ (hu.dense_extension he ham A B (rep p)).large).mono
    fun x hx v ↦ ?_
  let p : Set.range code := ⟨code v, v, rfl⟩
  refine (hx p).of_agree fun i z hz ↦ ?_
  exact congrFun (congrFun (hrep p) i) ⟨z, hz⟩

/-- A generic tuple has comeagrely many generic one-coordinate extensions. -/
theorem Generic.large_adjoin [Countable D] [Finite ι] (hu : Generic u) (he : HasEPPA D)
    (ham : HasAmalgamation D) : Large (fun x ↦ Generic (adjoin u x)) := by
  have ho := large_forall fun L ↦ (hu.dense_orbit he L).large
  have ht := large_forall fun A ↦ large_forall fun B ↦ hu.large_extension he ham A B
  exact (ho.and ht).mono fun _ h ↦ ⟨h.1, h.2⟩

end FiniteAgreement

end TopologyByExample.Urysohn
