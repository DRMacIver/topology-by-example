/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteTreeCompact
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.DispersionPoint

/-!
# Covers and connected partitions of trees of filter blocks

A point belongs to only finitely many cones of descendants. In contrast,
every open set meeting a child block meets each open neighbourhood of
that block's parent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofiniteTree

variable {F : Filter ℕ}

private def origin : Tree F := []

private def ancestors : List (Bool × ℕ) → Set (Tree F × Bool)
  | [] => ∅
  | (b, _) :: x => insert (x, b) (ancestors x)

private def cone (i : Tree F × Bool) : Set (Tree F) := {z | i ∈ ancestors z}

private theorem cone_child (i : Tree F × Bool) (x : Tree F) (b : Bool) (n : ℕ) :
    child x b n ∈ cone i ↔ i = (x, b) ∨ x ∈ cone i := Iff.rfl

private theorem cone_open (i : Tree F × Bool) : IsOpen (cone i) := by
  rintro x b ⟨z, rfl | ⟨n, rfl⟩, hz⟩
  · exact Eventually.of_forall fun _ ↦ Or.inr hz
  exact Eventually.of_forall fun _ ↦ hz

private theorem ancestors_finite (x : List (Bool × ℕ)) : (ancestors (F := atTop) x).Finite := by
  induction x with
  | nil => exact finite_empty
  | cons p x ih => exact ih.insert (x, p.1)

private theorem compact_siblings (i : Space × Bool) : IsCompact (range (child i.1 i.2)) := by
  apply compact_iff.mpr
  refine (finite_singleton i.1).subset ?_
  rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
  rfl

instance : MetacompactSpace Space := by
  classical
  constructor
  intro U ho hc
  let o : Space := origin
  obtain ⟨W, hw, hr⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ o : o ∈ ⋃₀ U)
  have localCover (i : Space × Bool) : ∃ F : Set (Set Space), F.Finite ∧ F ⊆ U ∧
      range (child i.1 i.2) ⊆ ⋃₀ F := by
    obtain ⟨F, hf, hfin, hs⟩ := (compact_siblings i).elim_finite_subcover_image
      (c := id) ho
      (by simpa only [id_eq, ← sUnion_eq_biUnion, hc] using
        (subset_univ (range (child i.1 i.2))))
    exact ⟨F, hfin, hf, by simpa only [id_eq, ← sUnion_eq_biUnion] using hs⟩
  choose F hf hs hcov using localCover
  let V := fun i ↦ (fun v ↦ v ∩ cone i) '' F i
  refine ⟨insert W (⋃ i, V i), ?_, ?_, ?_, ?_⟩
  · rintro _ (rfl | h)
    · exact ho _ hw
    obtain ⟨i, v, hv, rfl⟩ := mem_iUnion.mp h
    exact (ho v (hs i hv)).inter (cone_open i)
  · apply eq_univ_of_forall
    intro z
    change List (Bool × ℕ) at z
    cases z with
    | nil => exact mem_sUnion.mpr ⟨W, Or.inl rfl, hr⟩
    | cons a x =>
      obtain ⟨v, hv, hz⟩ := mem_sUnion.mp (hcov (x, a.1) (mem_range_self a.2))
      exact mem_sUnion.mpr ⟨_, Or.inr (mem_iUnion.mpr ⟨(x, a.1), v, hv, rfl⟩), hz, Or.inl rfl⟩
  · intro z
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    have hfin := (ancestors_finite z).biUnion (fun i _ ↦ (hf i).image (fun v ↦ v ∩ cone i))
    refine (hfin.insert W).subset ?_
    rintro _ ⟨⟨v, hv⟩, hz, rfl⟩
    rcases hv with rfl | hv
    · exact Or.inl rfl
    obtain ⟨i, u, hu, rfl⟩ := mem_iUnion.mp hv
    exact Or.inr (mem_iUnion₂.mpr ⟨i, hz.2, _, hu, rfl⟩)
  rintro v (rfl | hv)
  · exact ⟨_, hw, Subset.rfl⟩
  obtain ⟨i, u, hu, rfl⟩ := mem_iUnion.mp hv
  exact ⟨u, hs i hu, inter_subset_left⟩

local notation "root" => (origin (F := F))

private def marker (n : ℕ) : Tree F := child (child root false n) false 0

section

variable [F.NeBot]

/-- A locally finite refinement cannot cover markers above all the children of one block. -/
theorem tree_not_countablyParacompact [Fact (F ≤ atTop)] :
    ¬ CountablyParacompactSpace (Tree F) := by
  intro h
  let U := fun k : ℕ ↦ {z : Tree F | ∀ n, z = marker n → n < k}
  have ho (k) : IsOpen (U k) := by
    intro x b _
    refine ((eventually_gt_atTop 0).filter_mono (Fact.out : F ≤ atTop)).mono fun i hi n he ↦ ?_
    exact (hi.ne (child_inj.mp he).2.2.symm).elim
  have hc : ⋃₀ range U = univ := by
    apply eq_univ_of_forall
    intro z
    by_cases hz : ∃ n, z = marker n
    · obtain ⟨n, rfl⟩ := hz
      refine mem_sUnion.mpr ⟨_, mem_range_self (n + 1), fun m he ↦ ?_⟩
      have he' := (child_inj.mp (child_inj.mp he).1).2.2
      omega
    exact mem_sUnion.mpr ⟨_, mem_range_self 0, fun n he ↦ (hz ⟨n, he⟩).elim⟩
  obtain ⟨V, hv, hcov, hf, hr⟩ := h.locallyFinite_refinement _ (countable_range U)
    (forall_mem_range.mpr ho) hc
  obtain ⟨W, hw, hfin⟩ := hf root
  obtain ⟨O, hs, hop, hx⟩ := mem_nhds_iff.mp hw
  have he := hop root false ⟨root, self_mem_block _ _, hx⟩
  choose k hk using fun v : V ↦ show ∃ i, v.val ⊆ U i from by
    obtain ⟨_, ⟨i, rfl⟩, hsub⟩ := hr _ v.property
    exact ⟨i, hsub⟩
  obtain ⟨N, hn⟩ := (hfin.image k).bddAbove
  obtain ⟨n, hno, hge⟩ := (he.and ((eventually_ge_atTop N).filter_mono
    (Fact.out : F ≤ atTop))).exists
  obtain ⟨v, hvm, hm⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ (marker n) : marker n ∈ ⋃₀ V)
  let y := child root false n
  obtain ⟨i, hi, hi'⟩ := ((hv v hvm y false ⟨marker n, child_mem_block _ _ _, hm⟩).and
    (hop y false ⟨y, self_mem_block _ _, hno⟩)).exists
  have hle : k ⟨v, hvm⟩ ≤ N := hn ⟨⟨v, hvm⟩, ⟨_, hi, hs hi'⟩, rfl⟩
  exact (not_lt_of_ge (hle.trans hge)) (hk ⟨v, hvm⟩ hm n rfl)

private theorem cone_side (b : Bool) {A B : Set (Tree F)} (ha : IsOpen A) (hb : IsOpen B)
    (hc : cone (root, b) ⊆ A ∪ B) (hd : ¬ (cone (root, b) ∩ (A ∩ B)).Nonempty)
    (h : child root b 0 ∈ A) : cone (root, b) ⊆ A := by
  intro z
  change List (Bool × ℕ) at z
  induction z with
  | nil => exact fun he ↦ False.elim he
  | cons p x ih =>
    rcases p with ⟨c, n⟩
    intro hz
    refine (hc hz).resolve_right fun hzb ↦ ?_
    have hm : (block x c ∩ A).Nonempty := by
      rcases (cone_child (root, b) x c n).mp hz with he | hx
      · rw [← (Prod.mk.inj he).1, ← (Prod.mk.inj he).2]
        exact ⟨_, child_mem_block _ _ _, h⟩
      exact ⟨_, self_mem_block x c, ih hx⟩
    obtain ⟨k, hk⟩ := ((ha x c hm).and
      (hb x c ⟨child x c n, child_mem_block x c n, hzb⟩)).exists
    exact hd ⟨child x c k, hz, hk⟩

private theorem cone_preconnected (b : Bool) : IsPreconnected (cone (root, b)) := by
  rintro A B ha hb hc ⟨u, hu, hua⟩ ⟨v, hv, hvb⟩
  by_contra hd
  rcases hc (show child root b 0 ∈ cone (root, b) from Or.inl rfl) with h | h
  · exact hd ⟨v, hv, cone_side b ha hb hc hd h hv, hvb⟩
  have hsub := cone_side b hb ha (by rwa [union_comm]) (by rwa [inter_comm B A]) h
  exact hd ⟨u, hu, hua, hsub hu⟩

omit [F.NeBot] in
private theorem split_cones : (cone (root, false))ᶜ = insert root (cone (root, true)) := by
  ext z
  change List (Bool × ℕ) at z
  induction z with
  | nil => exact iff_of_true (fun h ↦ h) (Or.inl rfl)
  | cons p x ih =>
    rcases p with ⟨b, n⟩
    change (Tree F) at x
    have hn : child x b n ≠ root := fun h ↦ List.cons_ne_nil _ _ h
    change child x b n ∈ (cone (root, false))ᶜ ↔
      child x b n ∈ insert root (cone (root, true))
    rw [mem_compl_iff, mem_insert_iff, or_iff_right hn, cone_child, cone_child]
    by_cases hx : x = root
    · subst x
      have h (c : Bool) : root ∉ cone (root, c) := fun h ↦ h
      cases b <;> simp [h]
    rw [mem_compl_iff, mem_insert_iff, or_iff_right hx] at ih
    simpa [Ne.symm hx] using ih

/-- Split the tree at the root and keep the root on one side. -/
theorem tree_not_biconnected : ¬ BiconnectedSpace (Tree F) := by
  intro h
  have hr : root ∈ closure (cone (root, true)) := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨n, hn⟩ := (ho root true ⟨root, self_mem_block _ _, hu⟩).exists
    exact ⟨child root true n, hn, Or.inl rfl⟩
  have hc : IsPreconnected (cone (root, false))ᶜ := by
    rw [split_cones]
    exact (cone_preconnected true).subset_closure (subset_insert _ _)
      (insert_subset hr subset_closure)
  have many (b : Bool) : ¬ (cone (root, b)).Subsingleton := by
    intro hs
    have he := hs (show child root b 0 ∈ cone (root, b) from Or.inl rfl)
      (show child root b 1 ∈ cone (root, b) from Or.inl rfl)
    simp at he
  have hh := (h.partition_subsingleton _ _ (cone_preconnected false) hc disjoint_compl_right
    (union_compl_self _)).resolve_left (many false)
  rw [split_cones] at hh
  exact many true fun _ ha _ hb ↦ hh (Or.inr ha) (Or.inr hb)

end

/-- The tree of cofinite blocks is not countably paracompact. -/
theorem not_countablyParacompact : ¬ CountablyParacompactSpace Space :=
  tree_not_countablyParacompact

/-- The tree of cofinite blocks splits into two infinite connected pieces. -/
theorem not_biconnected : ¬ BiconnectedSpace Space := tree_not_biconnected

end TopologyByExample.CofiniteTree
