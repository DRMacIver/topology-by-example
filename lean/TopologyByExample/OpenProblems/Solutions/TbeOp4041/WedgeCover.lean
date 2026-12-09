/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp4041.WedgeSpace
public import TopologyByExample.OpenProblems.Solutions.TreeLike.TreeCover

/-!
# Refining open covers of the finite wedge

A tree cover can be adjusted so the base point belongs to one specified set.
After this adjustment, three copies of the cover can be joined at that vertex.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Function Topology TopologyByExample.TreeLike
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

variable {X V : Type} [TopologicalSpace X] {p : X} {r : V} {G : SimpleGraph V}
  {U : V → Set X}

/-- Removing the base point from a nonempty open set leaves a point in a nondegenerate
connected Hausdorff space. -/
theorem exists_ne_mem_open [ConnectedSpace X] [T1Space X] [Nontrivial X]
    (p : X) {S : Set X} (ho : IsOpen S) (hne : S.Nonempty) : ∃ x ∈ S, x ≠ p := by
  by_contra! hh
  obtain ⟨a, ha⟩ := hne
  have heq : S = {p} := Set.Subset.antisymm (fun x hx => hh x hx)
    (Set.singleton_subset_iff.mpr (hh a ha ▸ ha))
  have hne : S.Nonempty := ⟨a, ha⟩
  have hfull := (show IsClopen S from ⟨heq ▸ isClosed_singleton, ho⟩).eq_univ hne
  obtain ⟨x, hx⟩ := exists_ne p
  exact hx (hh x (hfull ▸ Set.mem_univ _))

/-- A finite cover with only one member containing the base point. -/
def clean (p : X) (r : V) (U : V → Set X) (a : V) : Set X :=
  {x | x ∈ U a ∧ (a = r ∨ x ≠ p)}

theorem clean_treeCover [ConnectedSpace X] [T1Space X] [Nontrivial X]
    (hU : IsTreeCover G U) (hp : p ∈ U r) : IsTreeCover G (clean p r U) where
  isTree := hU.isTree
  isOpen a := by
    by_cases h : a = r
    · simpa [clean, h] using hU.isOpen r
    · simpa [clean, h, Set.sdiff_eq, Set.inter_def] using (hU.isOpen a).sdiff
        (isClosed_singleton (X := X) (x := p))
  nonempty a := by
    obtain ⟨x, hx, hn⟩ := exists_ne_mem_open p (hU.isOpen a) (hU.nonempty a)
    exact ⟨x, hx, Or.inr hn⟩
  iUnion_eq := by
    apply Set.iUnion_eq_univ_iff.mpr
    intro x
    by_cases hx : x = p
    · exact ⟨r, hx ▸ hp, Or.inl rfl⟩
    · obtain ⟨a, ha⟩ := Set.iUnion_eq_univ_iff.mp hU.iUnion_eq x
      exact ⟨a, ha, Or.inr hx⟩
  adj_iff a b hab := by
    rw [hU.adj_iff a b hab]
    constructor
    · intro h
      obtain ⟨x, ⟨ha, hb⟩, hn⟩ := exists_ne_mem_open p ((hU.isOpen a).inter (hU.isOpen b)) h
      exact ⟨x, ⟨ha, Or.inr hn⟩, hb, Or.inr hn⟩
    · exact fun ⟨x, ha, hb⟩ => ⟨x, ha.1, hb.1⟩
  inter_inter_eq_empty a b c hab hbc hac := by
    apply Set.eq_empty_iff_forall_notMem.mpr
    intro x hx
    exact Set.notMem_empty x (hU.inter_inter_eq_empty a b c hab hbc hac ▸
      (show x ∈ U a ∩ U b ∩ U c from ⟨⟨hx.1.1.1, hx.1.2.1⟩, hx.2.1⟩))

/-- The union of the copies of each cover member with the prescribed vertex label. -/
def member (p : X) (r : V) (U : V → Set X) (v : Nodes r) : Set (Space p) :=
  {z | ∃ i a x, put r i a = v ∧ x ∈ U a ∧ put p i x = z}

omit [TopologicalSpace X] in
theorem mem_member (hr : ∀ a, p ∈ U a ↔ a = r) (i : Fin 3) (x : X) (v : Nodes r) :
    put p i x ∈ member p r U v ↔ ∃ a, put r i a = v ∧ x ∈ U a := by
  constructor
  · rintro ⟨j, a, z, ha, hz, he⟩
    obtain ⟨rfl, h | hp⟩ := put_eq.mp he
    · exact ⟨a, h ▸ ha, hz⟩
    · subst z
      have har := (hr a).mp hz
      subst a
      exact ⟨r, by simpa using ha, hz⟩
  · rintro ⟨a, ha, hx⟩
    exact ⟨i, a, x, ha, hx, rfl⟩

theorem member_treeCover [Finite V] [CompactSpace X] [T2Space X]
    (hU : IsTreeCover G U) (hr : ∀ a, p ∈ U a ↔ a = r) :
    IsTreeCover (graph G r) (member p r U) where
  isTree := graph_isTree hU.isTree r
  isOpen v := by
    apply (isOpen_wedge_iff p _).mpr
    intro i
    have heq : (fun x => put p i x) ⁻¹' member p r U v =
        ⋃ a : {z : V // put r i z = v}, U a.val := by
      ext x
      change (put p i x ∈ member p r U v) ↔ _
      simp only [mem_member hr, Set.mem_iUnion, Subtype.exists, exists_prop]
    rw [heq]
    exact isOpen_iUnion fun a => hU.isOpen _
  nonempty v := by
    obtain ⟨i, a, rfl⟩ := exists_put v
    obtain ⟨x, hx⟩ := hU.nonempty a
    exact ⟨put p i x, i, a, x, rfl, hx, rfl⟩
  iUnion_eq := by
    apply Set.iUnion_eq_univ_iff.mpr
    intro z
    obtain ⟨i, x, rfl⟩ := exists_put (p := p) z
    obtain ⟨a, ha⟩ := Set.iUnion_eq_univ_iff.mp hU.iUnion_eq x
    exact ⟨put r i a, i, a, x, rfl, ha, rfl⟩
  adj_iff v w hvw := by
    constructor
    · rintro ⟨i, a, b, rfl, rfl, hab⟩
      obtain ⟨x, ha, hb⟩ := (hU.adj_iff a b hab.ne).mp hab
      exact ⟨put p i x, ⟨i, a, x, rfl, ha, rfl⟩, i, b, x, rfl, hb, rfl⟩
    · rintro ⟨z, hv, hw⟩
      obtain ⟨i, x, rfl⟩ := exists_put (p := p) z
      obtain ⟨a, rfl, ha⟩ := (mem_member hr i x v).mp hv
      obtain ⟨b, rfl, hb⟩ := (mem_member hr i x w).mp hw
      have hab : a ≠ b := fun he => hvw (congrArg (put r i) he)
      exact ⟨i, a, b, rfl, rfl, (hU.adj_iff a b hab).mpr ⟨x, ha, hb⟩⟩
  inter_inter_eq_empty v w t hvw hwt hvt := by
    apply Set.eq_empty_iff_forall_notMem.mpr
    rintro z ⟨⟨hv, hw⟩, ht⟩
    obtain ⟨i, x, rfl⟩ := exists_put (p := p) z
    obtain ⟨a, rfl, ha⟩ := (mem_member hr i x v).mp hv
    obtain ⟨b, rfl, hb⟩ := (mem_member hr i x w).mp hw
    obtain ⟨c, rfl, hc⟩ := (mem_member hr i x t).mp ht
    have heq := hU.inter_inter_eq_empty a b c (fun h => hvw (h ▸ rfl))
      (fun h => hwt (h ▸ rfl)) (fun h => hvt (h ▸ rfl))
    exact Set.notMem_empty x (heq ▸ (show x ∈ U a ∩ U b ∩ U c from ⟨⟨ha, hb⟩, hc⟩))

end TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge
