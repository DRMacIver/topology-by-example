/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UrysohnSphere.Continuity.Fusion

/-!
# Conjugating tuples of isometries

A tuple of isometries is called generic here if the orbits of the generated subgroup
are finite and any prescribed finite extension of an invariant finite part embeds over it.
The back-and-forth argument gives conjugacy over any common invariant finite part.
Compare Sabok, *Automatic continuity for isometry groups*, Lemma 5.1.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Urysohn.FiniteAgreement

variable {D ι : Type} [MetricSpace D]

/-- The set is invariant under every member of the tuple. -/
def Invariant (u : ι → (D ≃ᵢ D)) (A : Finset D) : Prop :=
  ∀ i, ∀ x ∈ A, u i x ∈ A

/-- The map `t` carries the action of `v` on `A` to that of `u`. -/
def Intertwines (v u : ι → (D ≃ᵢ D)) (A : Finset D) (t : D ≃ᵢ D) : Prop :=
  ∀ i, ∀ x ∈ A, u i (t x) = t (v i x)

/-- A specified finite extension of `u` on `A` admits an embedding fixing `A`. -/
def EmbedsOver (u v : ι → (D ≃ᵢ D)) (A B : Finset D) : Prop :=
  A ⊆ B → Invariant u A → Invariant v B → (∀ i, Agree A (u i) (v i)) →
    ∃ t : D ≃ᵢ D, Fixes A t ∧ Intertwines v u B t

/-- A tuple with finite orbits and the extension property for invariant finite sets. -/
structure Generic (u : ι → (D ≃ᵢ D)) : Prop where
  /-- Every finite set fits in a finite invariant set. -/
  finiteOrbit : ∀ E, ∃ A, E ⊆ A ∧ Invariant u A
  /-- Embeddings of finite extensions can be chosen over their base. -/
  extend : ∀ (A B : Finset D) (v : ι → (D ≃ᵢ D)), EmbedsOver u v A B

/-- There are no constraints for the empty tuple. -/
theorem generic_empty (u : Empty → (D ≃ᵢ D)) : Generic u where
  finiteOrbit E := ⟨E, fun _ h ↦ h, fun i ↦ i.elim⟩
  extend _ _ _ _ _ _ _ := ⟨1, fun _ _ ↦ rfl, fun i ↦ i.elim⟩

variable {u v : ι → (D ≃ᵢ D)} {A : Finset D} {g : D ≃ᵢ D}

/-- The image of an invariant set under an intertwining map is invariant. -/
theorem Intertwines.invariant [DecidableEq D] (h : Intertwines u v A g) (ha : Invariant u A) :
    Invariant v (A.image g) := by
  intro i y hy
  obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hy
  rw [h i x hx]
  exact Finset.mem_image_of_mem _ (ha i x hx)

/-- Reversing the roles of the two tuples. -/
theorem Intertwines.inv [DecidableEq D] (h : Intertwines u v A g) :
    Intertwines v u (A.image g) g⁻¹ := by
  intro i y hy
  obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hy
  rw [h i x hx, IsometryEquiv.inv_apply_self, IsometryEquiv.inv_apply_self]

/-- Transporting an entire tuple along an isometry. -/
def transport (u : ι → (D ≃ᵢ D)) (g : D ≃ᵢ D) (i : ι) : D ≃ᵢ D := g * u i * g⁻¹

/-- A coordinate of the transported tuple. -/
theorem transport_apply (u : ι → (D ≃ᵢ D)) (g : D ≃ᵢ D) (i : ι) (x : D) :
    transport u g i (g x) = g (u i x) := by
  change g (u i (g⁻¹ (g x))) = _
  rw [IsometryEquiv.inv_apply_self]

/-- Extend the domain of a finite matching by a prescribed finite set. -/
theorem Generic.forward (hu : Generic u) (hv : Generic v) (ha : Invariant u A)
    (hg : Intertwines u v A g) (E : Finset D) :
    ∃ (B : Finset D) (k : D ≃ᵢ D), A ⊆ B ∧ E ⊆ B ∧ Invariant u B ∧
      Intertwines u v B k ∧ Agree A k g := by
  classical
  obtain ⟨B, hsub, hb⟩ := hu.finiteOrbit (A ∪ E)
  have hab : A ⊆ B := Finset.subset_union_left.trans hsub
  have htr : Intertwines u (transport u g) B g := fun i x _ ↦ transport_apply _ _ _ _
  have heq : ∀ i, Agree (A.image g) (v i) (transport u g i) := by
    intro i y hy
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hy
    rw [transport_apply, hg i x hx]
  obtain ⟨t, ht, htv⟩ := hv.extend _ _ _ (Finset.image_subset_image hab)
    (hg.invariant ha) (htr.invariant hb) heq
  refine ⟨B, t * g, hab, Finset.subset_union_right.trans hsub, hb, ?_,
    fun x hx ↦ ht _ (Finset.mem_image_of_mem _ hx)⟩
  intro i x hx
  change v i (t (g x)) = t (g (u i x))
  rw [htv i _ (Finset.mem_image_of_mem _ hx), transport_apply]

/-- Extend both the domain and range of a finite matching. -/
theorem Generic.step (hu : Generic u) (hv : Generic v) (ha : Invariant u A)
    (hg : Intertwines u v A g) (E : Finset D) :
    ∃ (C : Finset D) (k : D ≃ᵢ D), A ⊆ C ∧ E ⊆ C ∧ (∀ y ∈ E, k⁻¹ y ∈ C) ∧
      Invariant u C ∧ Intertwines u v C k ∧ Agree A k g := by
  classical
  obtain ⟨B, f, hab, heb, hb, hf, hfg⟩ := hu.forward hv ha hg E
  obtain ⟨L, t, hbl, hel, hl, ht, htf⟩ := hv.forward hu (hf.invariant hb) hf.inv E
  have hb' : B ⊆ L.image t := by
    intro x hx
    have hm : f x ∈ B.image f := Finset.mem_image_of_mem _ hx
    exact Finset.mem_image.mpr ⟨_, hbl hm, (htf _ hm).trans (f.inv_apply_self x)⟩
  refine ⟨L.image t, t⁻¹, hab.trans hb', heb.trans hb',
    fun y hy ↦ Finset.mem_image_of_mem _ (hel hy),
    ht.invariant hl, ht.inv, ?_⟩
  intro x hx
  apply t.injective
  rw [IsometryEquiv.apply_inv_self, ← hfg x hx, htf _ (Finset.mem_image_of_mem _ (hab hx)),
    IsometryEquiv.inv_apply_self]

/-- Generic tuples agreeing on a finite invariant set are simultaneously conjugate by
an isometry fixing that set. -/
theorem Generic.conjugate [Countable D] (hu : Generic u) (hv : Generic v)
    (ha : Invariant u A) (heq : ∀ i, Agree A (v i) (u i)) :
    ∃ f : D ≃ᵢ D, Fixes A f ∧ ∀ i, v i * f = f * u i := by
  obtain ⟨E, hE⟩ := finite_cover D
  let S := {p : Finset D × (D ≃ᵢ D) // Invariant u p.1 ∧ Intertwines u v p.1 p.2}
  have step (n : ℕ) (p : S) :
      ∃ q : S, p.val.1 ⊆ q.val.1 ∧ E n ⊆ q.val.1 ∧
        (∀ y ∈ E n, q.val.2⁻¹ y ∈ q.val.1) ∧ Agree p.val.1 q.val.2 p.val.2 := by
    obtain ⟨C, k, hs, hd, hr, hc, hk, he⟩ := hu.step hv p.property.1 p.property.2 (E n)
    exact ⟨⟨(C, k), hc, hk⟩, hs, hd, hr, he⟩
  choose next hnext using step
  let start : S := ⟨(A, 1), ha, fun i ↦ heq i⟩
  let p : ℕ → S := Nat.rec start next
  have hdom (x : D) : ∃ n, x ∈ (p n).val.1 := by
    obtain ⟨n, hn⟩ := hE x
    exact ⟨n + 1, (hnext n (p n)).2.1 hn⟩
  obtain ⟨f, hf⟩ := exists_limit (fun n ↦ (p n).val.1) (fun n ↦ (p n).val.2)
    (fun n ↦ (hnext n (p n)).1) (fun n ↦ (hnext n (p n)).2.2.2) hdom
    (fun y ↦ by
      obtain ⟨n, hn⟩ := hE y
      exact ⟨n + 1, (hnext n (p n)).2.2.1 y hn⟩)
  refine ⟨f, hf 0, fun i ↦ IsometryEquiv.ext fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hdom x
  change v i (f x) = f (u i x)
  rw [hf n x hn, hf n _ ((p n).property.1 i x hn)]
  exact (p n).property.2 i x hn

end TopologyByExample.Urysohn.FiniteAgreement
