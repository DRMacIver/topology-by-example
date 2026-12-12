/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5Restoration

/-!
# Consequences of a bound on disjoint dispersion sets

Consider a family of n disjoint countable dispersion sets on a candidate
in Lipham's question. If no candidate admits n + 1 such sets, then any
two Polish subcandidates intersect on the union of the family. Moreover,
for every partition of one member of the family, each Polish subcandidate
has a further one meeting only one side. These are the two maximality
arguments of the finite packing note in the connectedness study.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

open Conj5Restoration

/-- A witness with n disjoint countable dispersion sets. -/
def HasPacking (n : ℕ) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), PolishSpace X ∧ Nontrivial X ∧
    BiconnectedSpace X ∧ ¬HasDispersionPoint X ∧ ∃ d : Fin n → Set X,
      Pairwise (fun i j ↦ Disjoint (d i) (d j)) ∧
      ∀ i, (d i).Countable ∧ IsTotallyDisconnected (d i)ᶜ

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [BiconnectedSpace X]
  {n : ℕ} {d : Fin n → Set X} {Z : Set X}

omit [PolishSpace X] [BiconnectedSpace X] in
/-- Restrict an ambient dispersion set to a subspace. -/
theorem dispersion_subtype {D : Set X} (h : IsTotallyDisconnected (Z \ D)) :
    IsTotallyDisconnected (Subtype.val ⁻¹' D : Set Z)ᶜ := by
  rw [← IsEmbedding.subtypeVal.isTotallyDisconnected_image, ← preimage_compl,
    image_preimage_eq_inter_range, Subtype.range_coe, inter_comm, ← sdiff_eq]
  exact h

/-- Adjoin one further dispersion set. Only its restriction and the
restrictions of the original family to the same subspace need disperse. -/
theorem pack_cons (hZ : Good Z)
    (hp : Pairwise fun i j ↦ Disjoint (d i) (d j))
    (hd : ∀ i, (d i).Countable ∧ IsTotallyDisconnected (Z \ d i))
    {E : Set X} (he : E.Countable) (hs : ∀ i, Disjoint E (d i))
    (ht : IsTotallyDisconnected (Z \ E)) : HasPacking (n + 1) := by
  obtain ⟨_, hc, hn, hnd⟩ := hZ.profile
  have : BiconnectedSpace Z := biconnectedSpace_of_isPreconnected hc.isPreconnected
  let e : Fin (n + 1) → Set X := Fin.cons E d
  have pair : Pairwise fun i j ↦ Disjoint (e i) (e j) := by
    rw [pairwise_fin_succ_iff]
    simp only [e, Fin.cons_succ, Fin.cons_zero]
    exact ⟨fun i ↦ (hs i).symm, hs, hp⟩
  have one (i) : (e i).Countable ∧ IsTotallyDisconnected (Z \ e i) := by
    cases i using Fin.cases with
    | zero => exact ⟨he, ht⟩
    | succ i => simpa only [e, Fin.cons_succ] using hd i
  exact ⟨Z, inferInstance, inferInstance, hn.coe_sort, inferInstance, hnd,
    fun i ↦ Subtype.val ⁻¹' e i, fun _ _ h ↦ (pair h).preimage _,
    fun i ↦ ⟨(one i).1.preimage Subtype.val_injective, dispersion_subtype (one i).2⟩⟩

/-- Two Polish subcandidates cannot meet only outside a maximal family. -/
theorem packing_link (hno : ¬HasPacking (n + 1))
    (hp : Pairwise fun i j ↦ Disjoint (d i) (d j))
    (hd : ∀ i, (d i).Countable ∧ IsTotallyDisconnected (d i)ᶜ)
    (A B : Set X) (ha : Good A) (hb : Good B) : (A ∩ B ∩ ⋃ i, d i).Nonempty := by
  by_contra h
  have : PolishSpace A := ha.1.polishSpace
  have : PolishSpace B := hb.1.polishSpace
  obtain ⟨E, he, hs, ht⟩ :=
    exists_countable_dispersion_subset_inter_of_polish_biconnected ha.2.1 hb.2.1
  have hdis (i) : Disjoint E (d i) :=
    disjoint_left.mpr fun x hx hy ↦ h ⟨x, hs hx, mem_iUnion.mpr ⟨i, hy⟩⟩
  have aux (C : Set X) (i) : (d i).Countable ∧ IsTotallyDisconnected (C \ d i) :=
    ⟨(hd i).1, totallyDisconnected_mono (hd i).2 fun _ hx ↦ hx.2⟩
  exact hno (ht.elim (pack_cons ha hp (aux A) he hdis) (pack_cons hb hp (aux B) he hdis))

/-- In a maximal family, splitting one member cannot give two dispersion
sets even after passing to a Polish subcandidate and deleting finitely
many points. Thus a subcandidate can be found on one side. -/
theorem packing_split (hno : ¬HasPacking (n + 1))
    (hp : Pairwise fun i j ↦ Disjoint (d i) (d j))
    (hd : ∀ i, (d i).Countable ∧ IsTotallyDisconnected (d i)ᶜ)
    (i : Fin n) (hZ : Good Z) (P : Set X) :
    ∃ A : Set X, A ⊆ Z ∧ Good A ∧ (A ∩ d i ⊆ P ∨ Disjoint (A ∩ d i) P) := by
  let L := d i ∩ P
  let R := d i \ P
  have hl : L.Countable := (hd i).1.mono inter_subset_left
  have hr : R.Countable := (hd i).1.mono sdiff_subset
  by_cases h₁ : Small (Z \ L)
  case neg =>
    obtain ⟨A, ha, hg⟩ := exists_good_component (hZ.1.inter hl.isGδ_compl) h₁
    exact ⟨A, ha.trans sdiff_subset, hg, Or.inr
      (disjoint_left.mpr fun _ hx hy ↦ (ha hx.1).2 ⟨hx.2, hy⟩)⟩
  by_cases h₂ : Small (Z \ R)
  case neg =>
    obtain ⟨A, ha, hg⟩ := exists_good_component (hZ.1.inter hr.isGδ_compl) h₂
    exact ⟨A, ha.trans sdiff_subset, hg, Or.inl fun _ hx ↦
      by_contra fun hy ↦ (ha hx.1).2 ⟨hx.2, hy⟩⟩
  obtain ⟨F, hf, hF⟩ := h₁
  obtain ⟨G, hg, hG⟩ := h₂
  let C := Z \ (F ∪ G)
  have hC : Good C := hZ.diff_finite (hf.union hg)
  let e : Fin n → Set X := fun j ↦ if j = i then L else d j
  have sub (j) : e j ⊆ d j := by
    by_cases h : j = i
    · subst j
      rw [show e i = L from ite_eq_left rfl]
      exact inter_subset_left
    exact (ite_eq_right h : e j = d j).subset
  have he : Pairwise fun j k ↦ Disjoint (e j) (e k) :=
    fun j k hjk ↦ (hp hjk).mono (sub j) (sub k)
  have ht (j) : (e j).Countable ∧ IsTotallyDisconnected (C \ e j) := by
    refine ⟨(hd j).1.mono (sub j), ?_⟩
    by_cases h : j = i
    · rw [show e j = L from ite_eq_left h]
      exact totallyDisconnected_mono hF fun _ hx ↦
        ⟨⟨hx.1.1, hx.2⟩, fun ha ↦ hx.1.2 (Or.inl ha)⟩
    rw [show e j = d j from ite_eq_right h]
    exact totallyDisconnected_mono (hd j).2 fun _ hx ↦ hx.2
  have hdis (j) : Disjoint R (e j) := by
    by_cases h : j = i
    · rw [show e j = L from ite_eq_left h]
      exact disjoint_left.mpr fun _ hx hy ↦ hx.2 hy.2
    exact (hp (Ne.symm h)).mono sdiff_subset (sub j)
  exact (hno (pack_cons hC he ht hr hdis (totallyDisconnected_mono hG fun _ hx ↦
    ⟨⟨hx.1.1, hx.2⟩, fun ha ↦ hx.1.2 (Or.inr ha)⟩))).elim

end TopologyByExample.Conj5Bridge
