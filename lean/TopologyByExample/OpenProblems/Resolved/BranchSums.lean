/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Order.Preorder.Chain
public import Mathlib.Order.Zorn
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Two copies of the branch space of a tree

The points are the maximal chains of a normal binary Souslin tree, in two disjoint copies. The
basic open sets are the cones: all maximal chains, in one of the copies, which contain a given
node. The space is Hausdorff and the cones are clopen. We also show that a dense and upwards closed
set of nodes contains all nodes above some level.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.BranchSums

open SuslinLine

variable {T : BinarySouslinTree}

/-- Two nodes are comparable if one is an initial segment of the other. -/
def Comp (s t : T.Node) : Prop := T.Prefix s t ∨ T.Prefix t s

theorem Comp.of_prefix {s t u : T.Node} (hs : T.Prefix s u) (ht : T.Prefix t u) : Comp s t := by
  rcases le_total (T.height s) (T.height t) with h | h
  · exact Or.inl ⟨h, fun a ha ↦ (hs.2 a ha).trans (ht.2 a (ha.trans_le h)).symm⟩
  · exact Or.inr ⟨h, fun a ha ↦ (ht.2 a ha).trans (hs.2 a (ha.trans_le h)).symm⟩

theorem prefix_of_height_le {s t u : T.Node} (hs : T.Prefix s u) (ht : T.Prefix t u)
    (h : T.height s ≤ T.height t) : T.Prefix s t :=
  ⟨h, fun a ha ↦ (hs.2 a ha).trans (ht.2 a (ha.trans_le h)).symm⟩

theorem not_comp_children {u x y : T.Node} (hx : T.Prefix (T.left u) x)
    (hy : T.Prefix (T.right u) y) : ¬ Comp x y := by
  have hl : T.height u < T.height (T.left u) := by rw [T.height_left]; exact Order.lt_succ _
  have hr : T.height u < T.height (T.right u) := by rw [T.height_right]; exact Order.lt_succ _
  have h1 : x.val (T.height u) = -1 := by rw [← hx.2 _ hl, T.left_value]
  have h2 : y.val (T.height u) = 1 := by rw [← hy.2 _ hr, T.right_value]
  rintro (h | h)
  · have := h.2 _ (hl.trans_le hx.1)
    rw [h1, h2] at this
    norm_num at this
  · have := h.2 _ (hr.trans_le hy.1)
    rw [h1, h2] at this
    norm_num at this

/-- Any two nodes have incomparable extensions. -/
theorem exists_not_comp (s t : T.Node) :
    ∃ s' t', T.Prefix s s' ∧ T.Prefix t t' ∧ ¬ Comp s' t' := by
  by_cases h : Comp s t
  · rcases h with h | h
    · exact ⟨T.left t, T.right t, T.prefix_trans h (T.prefix_left t), T.prefix_right t,
        not_comp_children (T.prefix_refl _) (T.prefix_refl _)⟩
    · exact ⟨T.left s, T.right s, T.prefix_left s, T.prefix_trans h (T.prefix_right s),
        not_comp_children (T.prefix_refl _) (T.prefix_refl _)⟩
  · exact ⟨s, t, T.prefix_refl s, T.prefix_refl t, h⟩

theorem not_comp_mono {s t s' t' : T.Node} (h : ¬ Comp s t) (hs : T.Prefix s s')
    (ht : T.Prefix t t') : ¬ Comp s' t' := by
  rintro (h' | h')
  · exact h (Comp.of_prefix (T.prefix_trans hs h') ht)
  · exact h (Comp.of_prefix hs (T.prefix_trans ht h'))

/-- A dense and upwards closed set of nodes contains all nodes of large height. -/
theorem exists_level {D : Set T.Node} (hup : ∀ s ∈ D, ∀ t, T.Prefix s t → t ∈ D)
    (hd : ∀ s, ∃ t ∈ D, T.Prefix s t) : ∃ α, ∀ t, α ≤ T.height t → t ∈ D := by
  let A : Set T.Node := {t ∈ D | ∀ s ∈ D, T.Prefix s t → s = t}
  have hA : A.Countable := T.antichains A fun s hs t ht hst h ↦ hst (ht.2 s hs.1 h)
  have hmin (t) (ht : t ∈ D) : ∃ m ∈ A, T.Prefix m t := by
    obtain ⟨m, ⟨hm, hmt⟩, hmin⟩ := WellFounded.has_min
      (InvImage.wf T.height wellFounded_lt) {m | m ∈ D ∧ T.Prefix m t} ⟨t, ht, T.prefix_refl t⟩
    refine ⟨m, ⟨hm, fun s hs hsm ↦ ?_⟩, hmt⟩
    have h1 : T.height m ≤ T.height s := not_lt.1 (hmin s ⟨hs, T.prefix_trans hsm hmt⟩)
    have h2 : T.height s = T.height m := le_antisymm hsm.1 h1
    refine Subtype.ext (funext fun a ↦ ?_)
    by_cases ha : a < T.height s
    · exact hsm.2 a ha
    · rw [T.zero s a (not_lt.1 ha), T.zero m a (h2 ▸ not_lt.1 ha)]
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (hA.image T.height)
  refine ⟨α, fun t ht ↦ ?_⟩
  obtain ⟨t', ht', htt'⟩ := hd t
  obtain ⟨m, hm, hmt'⟩ := hmin t' ht'
  exact hup m hm.1 t (prefix_of_height_le hmt' htt' ((hα (mem_image_of_mem _ hm)).trans ht))

/-- Every level of the tree is countable. -/
theorem countable_level (α : OmegaOne) : {t : T.Node | T.height t = α}.Countable :=
  T.antichains _ fun s hs t ht hst h ↦ hst (Subtype.ext (funext fun a ↦ by
    by_cases ha : a < T.height s
    · exact h.2 a ha
    · rw [T.zero s a (not_lt.1 ha), T.zero t a (by rw [ht.out, ← hs.out]; exact not_lt.1 ha)]))

variable (T) in
/-- Two copies of the space of maximal chains. -/
structure Space where
  /-- The copy. -/
  side : Bool
  /-- The maximal chain. -/
  branch : Set T.Node
  /-- The set is a maximal chain. -/
  isMaxChain : IsMaxChain T.Prefix branch

theorem mem_of_prefix {b : Set T.Node} (hb : IsMaxChain T.Prefix b) {s t : T.Node} (ht : t ∈ b)
    (hst : T.Prefix s t) : s ∈ b := by
  by_contra hs
  refine hs (hb.2 (hb.1.insert fun u hu _ ↦ ?_) (subset_insert s b) ▸ mem_insert s b)
  rcases eq_or_ne t u with rfl | htu
  · exact Or.inl hst
  · rcases hb.1 ht hu htu with h | h
    · exact Or.inl (T.prefix_trans hst h)
    · exact Comp.of_prefix hst h

theorem exists_mem {b : Set T.Node} (hb : IsMaxChain T.Prefix b) : b.Nonempty := by
  by_contra h
  rw [not_nonempty_iff_eq_empty] at h
  subst h
  have t : T.Node := Classical.arbitrary _
  exact (singleton_nonempty t).ne_empty (hb.2 subsingleton_singleton.isChain (empty_subset _)).symm

/-- The cone of a node in one of the copies. -/
def cone (i : Bool) (t : T.Node) : Set (Space T) := {p | p.side = i ∧ t ∈ p.branch}

instance : TopologicalSpace (Space T) where
  IsOpen V := ∀ p ∈ V, ∃ t ∈ p.branch, cone p.side t ⊆ V
  isOpen_univ p _ := by
    obtain ⟨t, ht⟩ := exists_mem p.isMaxChain
    exact ⟨t, ht, subset_univ _⟩
  isOpen_inter U V hU hV p hp := by
    obtain ⟨s, hs, hsU⟩ := hU p hp.1
    obtain ⟨t, ht, htV⟩ := hV p hp.2
    have h : Comp s t := by
      rcases eq_or_ne s t with rfl | hst
      · exact Or.inl (T.prefix_refl s)
      · exact p.isMaxChain.1 hs ht hst
    rcases h with h | h
    · exact ⟨t, ht, fun q hq ↦ ⟨hsU ⟨hq.1, mem_of_prefix q.isMaxChain hq.2 h⟩, htV hq⟩⟩
    · exact ⟨s, hs, fun q hq ↦ ⟨hsU hq, htV ⟨hq.1, mem_of_prefix q.isMaxChain hq.2 h⟩⟩⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨V, hV, hpV⟩ := hp
    obtain ⟨t, ht, h⟩ := hS V hV p hpV
    exact ⟨t, ht, h.trans (subset_sUnion_of_mem hV)⟩

theorem isOpen_cone (i : Bool) (t : T.Node) : IsOpen (cone i t) := fun _ hp ↦
  ⟨t, hp.2, fun _ hq ↦ ⟨hq.1.trans hp.1, hq.2⟩⟩

theorem cone_nonempty (i : Bool) (t : T.Node) : (cone i t).Nonempty := by
  obtain ⟨b, hb, htb⟩ := 
    (subsingleton_singleton (a := t)).isChain (r := T.Prefix) |>.exists_maxChain
  exact ⟨⟨i, b, hb⟩, rfl, htb rfl⟩

theorem cone_mono (i : Bool) {s t : T.Node} (h : T.Prefix s t) : cone i t ⊆ cone i s :=
  fun q hq ↦ ⟨hq.1, mem_of_prefix q.isMaxChain hq.2 h⟩

theorem exists_cone_subset {V : Set (Space T)} (hV : IsOpen V) (hne : V.Nonempty) :
    ∃ i t, cone i t ⊆ V := by
  obtain ⟨p, hp⟩ := hne
  obtain ⟨t, -, h⟩ := hV p hp
  exact ⟨p.side, t, h⟩

theorem comp_of_mem {i j : Bool} {s t : T.Node} {p : Space T} (hs : p ∈ cone i s)
    (ht : p ∈ cone j t) : Comp s t := by
  rcases eq_or_ne s t with rfl | hst
  · exact Or.inl (T.prefix_refl s)
  · exact p.isMaxChain.1 hs.2 ht.2 hst

/-- The cones are clopen. -/
theorem isClopen_cone (i : Bool) (t : T.Node) : IsClopen (cone i t) := by
  refine ⟨⟨fun p hp ↦ ?_⟩, isOpen_cone i t⟩
  by_cases hi : p.side = i
  · have htp : t ∉ p.branch := fun h ↦ hp ⟨hi, h⟩
    obtain ⟨s, hs, hst⟩ : ∃ s ∈ p.branch, ¬ Comp t s := by
      by_contra! hcon
      exact htp (p.isMaxChain.2 (p.isMaxChain.1.insert fun u hu _ ↦ hcon u hu)
        (subset_insert t _) ▸ mem_insert t _)
    exact ⟨s, hs, fun q hq hq' ↦ hst (comp_of_mem hq' hq)⟩
  · obtain ⟨s, hs⟩ := exists_mem p.isMaxChain
    exact ⟨s, hs, fun q hq hq' ↦ hi (hq.1.symm.trans hq'.1)⟩

instance : T2Space (Space T) := by
  have key (p q : Space T) (h : ∃ i t, p ∈ cone i t ∧ q ∉ cone i t) :
      ∃ U V : Set (Space T), IsOpen U ∧ IsOpen V ∧ p ∈ U ∧ q ∈ V ∧ Disjoint U V := by
    obtain ⟨i, t, hp, hq⟩ := h
    exact ⟨cone i t, (cone i t)ᶜ, isOpen_cone i t, (isClopen_cone i t).compl.isOpen, hp, hq,
      disjoint_compl_right⟩
  refine ⟨fun p q hpq ↦ key p q ?_⟩
  by_contra! hcon
  have h1 : ∀ t ∈ p.branch, q.side = p.side ∧ t ∈ q.branch := fun t ht ↦
    hcon p.side t ⟨rfl, ht⟩
  obtain ⟨t, ht⟩ := exists_mem p.isMaxChain
  have h2 : p.branch = q.branch := p.isMaxChain.2 q.isMaxChain.1 fun t ht ↦ (h1 t ht).2
  obtain ⟨i, b, hb⟩ := p
  obtain ⟨j, c, hc⟩ := q
  have h3 : j = i := (h1 t ht).1
  subst h3
  change b = c at h2
  subst h2
  exact hpq rfl

end TopologyByExample.OpenProblems.Resolved.BranchSums

end
