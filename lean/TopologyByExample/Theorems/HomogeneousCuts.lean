/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Cut points of homogeneous separable spaces

Working with open partitions of punctures, rather than assuming components
are open, removes the local connectedness hypothesis from the countability
argument. An ordered triple from a dense set determines the puncture.

This file generalises the cut-point argument in `PolishSpacesExclusionsV3`,
written by Gemini (Google's AI model) working under the direction of
David R. MacIver. This file was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.HomogeneousCuts

variable {X : Type*} [TopologicalSpace X] {x y : X} {U V W : Set X}

/-- Removing this point leaves a partition into three nonempty sets open in the
ambient space. For a `T₁` space openness in the puncture suffices. -/
def HasTripleCut (x : X) : Prop :=
  ∃ U V W : Set X, IsOpen U ∧ IsOpen V ∧ IsOpen W ∧
    U.Nonempty ∧ V.Nonempty ∧ W.Nonempty ∧
    Disjoint U V ∧ Disjoint U W ∧ Disjoint V W ∧ U ∪ V ∪ W = {x}ᶜ

private def Side (x : X) (U : Set X) : Prop :=
  IsOpen U ∧ IsClosed (insert x U) ∧ x ∉ U

private theorem side_of_partition (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) (he : U ∪ V = {x}ᶜ) : Side x U := by
  have hs : insert x U = Vᶜ := by
    ext z
    have h := Set.ext_iff.mp he z
    have h' : z ∈ U → z ∈ V → False := fun hz ↦ disjoint_left.mp hd hz
    simp only [mem_union, mem_compl_iff, mem_singleton_iff, mem_insert_iff] at h ⊢
    tauto
  exact ⟨hu, hs.symm ▸ hv.isClosed_compl, fun hx ↦
    (he.subset (Or.inl hx)) (mem_singleton x)⟩

private theorem Side.cross [PreconnectedSpace X] (hu : Side x U) (hv : Side y V)
    (hne : x ≠ y) (hi : (U ∩ V).Nonempty) : y ∈ U ∨ x ∈ V := by
  by_contra! h
  have he : U ∩ V = insert x U ∩ insert y V := by
    apply Subset.antisymm (inter_subset_inter (subset_insert _ _) (subset_insert _ _))
    rintro z ⟨rfl | hz, hy⟩
    · exact (h.2 (hy.resolve_left hne)).elim
    · exact ⟨hz, hy.resolve_left fun e ↦ h.1 (e ▸ hz)⟩
  have hc : IsClopen (U ∩ V) :=
    ⟨he.symm ▸ hu.2.1.inter hv.2.1, hu.1.inter hv.1⟩
  exact hu.2.2 ((hc.eq_univ hi).symm.subset (mem_univ x)).1

private theorem HasTripleCut.witness {D : Set X} (hd : Dense D) (h : HasTripleCut x) :
    ∃ (t : D × D × D) (U V W : Set X), Side x U ∧ Side x V ∧ Side x W ∧
      Disjoint U V ∧ Disjoint U W ∧ Disjoint V W ∧
      t.1.val ∈ U ∧ t.2.1.val ∈ V ∧ t.2.2.val ∈ W := by
  obtain ⟨U, V, W, hu, hv, hw, nu, nv, nw, huv, huw, hvw, he⟩ := h
  obtain ⟨a, ha, ha'⟩ := hd.exists_mem_open hu nu
  obtain ⟨b, hb, hb'⟩ := hd.exists_mem_open hv nv
  obtain ⟨c, hc, hc'⟩ := hd.exists_mem_open hw nw
  refine ⟨(⟨a, ha⟩, ⟨b, hb⟩, ⟨c, hc⟩), U, V, W, ?_, ?_, ?_, huv, huw, hvw, ha', hb', hc'⟩
  · exact side_of_partition hu (hv.union hw) (disjoint_union_right.mpr ⟨huv, huw⟩)
      ((union_assoc U V W).symm.trans he)
  · exact side_of_partition hv (hu.union hw) (disjoint_union_right.mpr ⟨huv.symm, hvw⟩)
      (by rw [← union_assoc, union_comm V U, he])
  · exact side_of_partition hw (hu.union hv) (disjoint_union_right.mpr ⟨huw.symm, hvw.symm⟩)
      ((union_comm W _).trans he)

/-- In a separable connected space, at most countably many punctures admit a
partition into three nonempty sets open in the space. -/
theorem countable_cutPoints_ge_three (X : Type*) [TopologicalSpace X] [PreconnectedSpace X]
    [SeparableSpace X] : {x : X | HasTripleCut x}.Countable := by
  obtain ⟨D, hD, hd⟩ := exists_countable_dense X
  have := hD.to_subtype
  let S := {x : X | HasTripleCut x}
  choose t U V W hu hv hw huv huw hvw ha hb hc using
    fun x : S ↦ HasTripleCut.witness hd x.property
  suffices Function.Injective t from countable_coe_iff.mp this.countable
  intro x y h
  by_contra hxy
  have hn : x.val ≠ y.val := fun e ↦ hxy (Subtype.ext e)
  have a := (hu x).cross (hu y) hn ⟨_, ha x, h.symm ▸ ha y⟩
  have b := (hv x).cross (hv y) hn ⟨_, hb x, h.symm ▸ hb y⟩
  have c := (hw x).cross (hw y) hn ⟨_, hc x, h.symm ▸ hc y⟩
  rcases a with a | a
  · exact disjoint_left.mp (hvw y)
      (b.resolve_left (disjoint_left.mp (huv x) a))
      (c.resolve_left (disjoint_left.mp (huw x) a))
  · exact disjoint_left.mp (hvw x)
      (b.resolve_right (disjoint_left.mp (huv y) a))
      (c.resolve_right (disjoint_left.mp (huw y) a))

private theorem partition {S : Set X} (ho : IsOpen S) (h : ¬IsPreconnected S) :
    ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ A.Nonempty ∧ B.Nonempty ∧ Disjoint A B ∧
      A ∪ B = S := by
  unfold IsPreconnected at h
  push Not at h
  obtain ⟨U, V, hu, hv, hs, hU, hV, hd⟩ := h
  refine ⟨S ∩ U, S ∩ V, ho.inter hu, ho.inter hv, hU, hV, ?_, ?_⟩
  · exact disjoint_left.mpr fun z hz hz' ↦
      not_nonempty_iff_eq_empty.mpr hd ⟨z, hz.1, hz.2, hz'.2⟩
  · rw [← inter_union_distrib_left, inter_eq_self_of_subset_left hs]

private theorem side_connected (ht : ¬HasTripleCut x) (hu : IsOpen U) (hv : IsOpen V)
    (nu : U.Nonempty) (nv : V.Nonempty) (hd : Disjoint U V) (he : U ∪ V = {x}ᶜ) :
    IsConnected U := by
  refine ⟨nu, ?_⟩
  by_contra h
  obtain ⟨A, B, ha, hb, na, nb, hd', rfl⟩ := partition hu h
  obtain ⟨hav, hbv⟩ := disjoint_union_left.mp hd
  exact ht ⟨A, B, V, ha, hb, hv, na, nb, nv, hd', hav, hbv, he⟩

/-- A cut point of a `T₁` space with no three-way open partition of its puncture
splits the space into two open connected sets. -/
theorem exists_two_of_not_hasTripleCut [T1Space X] (h : ¬IsPreconnected ({x}ᶜ : Set X))
    (ht : ¬HasTripleCut x) :
    ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ IsConnected A ∧ IsConnected B ∧
      Disjoint A B ∧ A ∪ B = {x}ᶜ := by
  obtain ⟨A, B, ha, hb, na, nb, hd, he⟩ := partition isClosed_singleton.isOpen_compl h
  exact ⟨A, B, ha, hb, side_connected ht ha hb na nb hd he,
    side_connected ht hb ha nb na hd.symm ((union_comm _ _).trans he), hd, he⟩

/-- In an uncountable connected separable homogeneous `T₁` space with a cut
point every puncture has two open connected components. -/
theorem exists_exact_two_components_of_cutPoint_of_uncountable
    [PreconnectedSpace X] [T1Space X] [SeparableSpace X] [Uncountable X] [HomogeneousSpace X]
    (hcut_one : ∃ p : X, ¬IsPreconnected (({p} : Set X)ᶜ)) :
    (∀ p : X, ¬IsPreconnected (({p} : Set X)ᶜ)) ∧
    (∀ x : X, ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ IsConnected A ∧ IsConnected B ∧
      Disjoint A B ∧ A ∪ B = ({x} : Set X)ᶜ) := by
  have hcut : ∀ p : X, ¬IsPreconnected (({p} : Set X)ᶜ) := by
    intro p hp
    obtain ⟨q, hq⟩ := hcut_one
    obtain ⟨e, rfl⟩ := HomogeneousSpace.out p q
    apply hq
    apply e.isPreconnected_preimage.mp
    have he : e ⁻¹' {e p} = {p} := by ext; simp
    rwa [preimage_compl, he]
  obtain ⟨p, ht⟩ : ∃ p : X, ¬HasTripleCut p := by
    by_contra! hall
    exact not_countable_univ ((countable_cutPoints_ge_three X).mono fun x _ ↦ hall x)
  obtain ⟨U, V, hu, hv, cu, cv, hd, he⟩ := exists_two_of_not_hasTripleCut (hcut p) ht
  refine ⟨hcut, fun x ↦ ?_⟩
  obtain ⟨f, rfl⟩ := HomogeneousSpace.out x p
  exact ⟨f ⁻¹' U, f ⁻¹' V, hu.preimage f.continuous, hv.preimage f.continuous,
    f.isConnected_preimage.mpr cu, f.isConnected_preimage.mpr cv, hd.preimage f,
    by rw [← preimage_union, he, preimage_compl]; congr 1; ext; simp⟩

/-- A nontrivial connected Baire `T₁` space is uncountable. -/
theorem uncountable_of_baire (X : Type*) [TopologicalSpace X] [PreconnectedSpace X]
    [T1Space X] [Nontrivial X] [BaireSpace X] : Uncountable X := by
  apply not_countable_iff.mp
  intro hc
  have hd : Dense (⋂ x : X, ({x} : Set X)ᶜ) :=
    dense_iInter_of_isOpen (fun _ ↦ isClosed_singleton.isOpen_compl) fun x ↦ by
      apply dense_compl_singleton_iff_not_open.mpr
      intro ho
      have hs : IsClopen ({x} : Set X) := ⟨isClosed_singleton, ho⟩
      obtain ⟨y, hy⟩ := exists_ne x
      exact hy ((hs.eq_univ (singleton_nonempty x)).symm.subset (mem_univ y))
  obtain ⟨x, hx⟩ := hd.nonempty_iff.mpr inferInstance
  exact mem_iInter.mp hx x rfl

/-- In a nontrivial connected separable homogeneous Baire `T₁` space with a cut
point every puncture has two open connected components. -/
theorem exists_exact_two_components_of_cutPoint [PreconnectedSpace X] [T1Space X]
    [SeparableSpace X] [BaireSpace X] [HomogeneousSpace X] [Nontrivial X]
    (hcut_one : ∃ p : X, ¬IsPreconnected (({p} : Set X)ᶜ)) :
    (∀ p : X, ¬IsPreconnected (({p} : Set X)ᶜ)) ∧
    (∀ x : X, ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ IsConnected A ∧ IsConnected B ∧
      Disjoint A B ∧ A ∪ B = ({x} : Set X)ᶜ) := by
  have := uncountable_of_baire X
  exact exists_exact_two_components_of_cutPoint_of_uncountable hcut_one

end TopologyByExample.HomogeneousCuts
