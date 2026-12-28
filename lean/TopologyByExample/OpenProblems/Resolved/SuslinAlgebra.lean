/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RegularSets
public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# A Boolean algebra from a Suslin tree

The regular sets in the disjoint union of `ℵ₁` copies of a Suslin tree form an atomless complete
Boolean algebra with more than `ℵ₁` elements. Every dense upper set of the tree contains all nodes
from some countable level on, and the minimal elements of such a set form a countable antichain.
This gives the countable distributive law and countable bounds for `ω₁` families, and disjoint
families have at most `ℵ₁` members, since the set of all nodes has size `ℵ₁`.

That the regular open algebra of a Suslin tree is countably distributive and satisfies the countable
chain condition is classical; see K. Kunen, *Set Theory* (2011), Chapter V.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SuslinAlgebra

open SuslinLine RegularSet

/-- A node in one of `ℵ₁` copies of a tree. -/
structure Point (T : BinarySouslinTree) where
  /-- The index of the copy. -/
  index : OmegaOne
  /-- The node. -/
  node : T.Node

variable {T : BinarySouslinTree}

/-- Points in the same copy are ordered by extension. -/
instance instPreorderPoint : Preorder (Point T) where
  le p q := p.index = q.index ∧ T.Prefix p.node q.node
  le_refl p := ⟨rfl, T.prefix_refl _⟩
  le_trans _ _ _ h h' := ⟨h.1.trans h'.1, T.prefix_trans h.2 h'.2⟩

/-- The order of points, spelled out. -/
theorem point_le {p q : Point T} : p ≤ q ↔ p.index = q.index ∧ T.Prefix p.node q.node := Iff.rfl

/-- Two initial segments of a node are comparable. -/
theorem prefix_of_height_le {s t u : T.Node} (hs : T.Prefix s u) (ht : T.Prefix t u)
    (h : T.height s ≤ T.height t) : T.Prefix s t :=
  ⟨h, fun a ha ↦ (hs.2 a ha).trans (ht.2 a (ha.trans_le h)).symm⟩

/-- The minimal members of a set of nodes. -/
def minimal (D : Set T.Node) : Set T.Node :=
  {t ∈ D | ∀ s ∈ D, T.Prefix s t → T.height t ≤ T.height s}

/-- The minimal members of a set of nodes form a countable antichain. -/
theorem countable_minimal (D : Set T.Node) : (minimal D).Countable := by
  refine T.antichains _ fun s hs t ht hst h ↦ hst ?_
  have h1 : T.height s = T.height t := le_antisymm h.1 (ht.2 s hs.1 h)
  refine Subtype.ext (funext fun a ↦ ?_)
  rcases lt_or_ge a (T.height s) with ha | ha
  · exact h.2 a ha
  · exact (T.zero s a ha).trans (T.zero t a (h1 ▸ ha)).symm

/-- Every member of a set of nodes extends a minimal member. -/
theorem exists_minimal {D : Set T.Node} {t : T.Node} (ht : t ∈ D) :
    ∃ s ∈ minimal D, T.Prefix s t := by
  obtain ⟨s, ⟨hs, hst⟩, hmin⟩ := (InvImage.wf T.height wellFounded_lt).has_min
    {s ∈ D | T.Prefix s t} ⟨t, ht, T.prefix_refl t⟩
  exact ⟨s, ⟨hs, fun r hr hrs ↦ not_lt.mp (hmin r ⟨hr, T.prefix_trans hrs hst⟩)⟩, hst⟩

/-- Countably many dense upper sets of nodes have a common extension of any node. -/
theorem exists_common {D : ℕ → Set T.Node} (hu : ∀ n s t, s ∈ D n → T.Prefix s t → t ∈ D n)
    (hd : ∀ n s, ∃ t ∈ D n, T.Prefix s t) (s : T.Node) : ∃ t, T.Prefix s t ∧ ∀ n, t ∈ D n := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    (countable_iUnion fun n ↦ (countable_minimal (D n)).image T.height)
  obtain ⟨t, ht, hst⟩ := T.normal s (max b (T.height s)) (le_max_right _ _)
  refine ⟨t, hst, fun n ↦ ?_⟩
  obtain ⟨v, hv, htv⟩ := hd n t
  obtain ⟨m, hm, hmv⟩ := exists_minimal hv
  refine hu n m t hm.1 (prefix_of_height_le hmv htv ?_)
  rw [ht]
  exact (hb (mem_iUnion.mpr ⟨n, mem_image_of_mem _ hm⟩)).trans (le_max_left _ _)

/-- The nodes that lie in a member of a family of regular sets, in a given copy. -/
def slice {ι : Type*} (f : ι → RegularSet (Point T)) (i : OmegaOne) : Set T.Node :=
  {s | ∃ j, (⟨i, s⟩ : Point T) ∈ f j}

/-- A slice is closed under extensions. -/
theorem slice_mono {ι : Type*} {f : ι → RegularSet (Point T)} {i : OmegaOne} {s t : T.Node}
    (h : s ∈ slice f i) (hst : T.Prefix s t) : t ∈ slice f i :=
  h.imp fun _ hj ↦ mem_mono hj (show (⟨i, s⟩ : Point T) ≤ ⟨i, t⟩ from ⟨rfl, hst⟩)

/-- If a family has supremum `⊤`, then its slices are dense. -/
theorem slice_dense {ι : Type*} {f : ι → RegularSet (Point T)} (h : ⨆ j, f j = ⊤) (i : OmegaOne)
    (s : T.Node) : ∃ t ∈ slice f i, T.Prefix s t := by
  obtain ⟨v, hv, j, hj⟩ := mem_iSup.mp (h ▸ mem_top (⟨i, s⟩ : Point T)) _ le_rfl
  obtain ⟨hi, hsv⟩ := hv
  refine ⟨v.node, ⟨j, ?_⟩, hsv⟩
  rwa [show (⟨i, v.node⟩ : Point T) = v from by cases v; exact congrArg (Point.mk · _) hi]

/-- There are at most `ℵ₁` nodes in all copies. -/
theorem card_point : #(Point T) ≤ aleph 1 := by
  have hmul : aleph 1 * aleph 1 = aleph 1 := mul_eq_self (aleph0_le_aleph 1)
  have hO : #OmegaOne = aleph 1 := by simp [OmegaOne]
  have h1 : #T.Node ≤ aleph 1 := by
    have h2 : (univ : Set T.Node) = ⋃ a : OmegaOne, {t | T.height t = a} := by ext; simp
    rw [← mk_univ, h2]
    refine (mk_iUnion_le _).trans ?_
    refine (mul_le_mul' hO.le (ciSup_le' fun a ↦ ?_)).trans hmul.le
    have h3 : {t | T.height t = a} ⊆ minimal {t | T.height t = a} :=
      fun t ht ↦ ⟨ht, fun s hs _ ↦ (Eq.trans ht (Eq.symm hs)).le⟩
    exact ((countable_minimal _).mono h3).le_aleph0.trans (aleph0_le_aleph 1)
  have h3 : #(Point T) ≤ #(OmegaOne × T.Node) :=
    mk_le_of_injective (f := fun p ↦ (p.index, p.node)) fun p q h ↦ by
      cases p; cases q; simpa using h
  refine h3.trans ?_
  rw [mk_prod, lift_id, lift_id, hO]
  exact (mul_le_mul' le_rfl h1).trans hmul.le

/-- If there is a Suslin tree, then there is an atomless complete Boolean algebra of size more than
`ℵ₁` with the countable distributive law, the `ℵ₂`-chain condition and countable bounds for `ω₁`
families. -/
theorem op1250 (h : ExistsBinarySouslinTree) :
    PorterWoodsMonkSetTheory.OmegaOneRandomLikeForcingAlgebraExists := by
  obtain ⟨T⟩ := h
  have hO : #OmegaOne = aleph 1 := by simp [OmegaOne]
  refine ⟨RegularSet (Point T), inferInstance, OmegaOne, inferInstance, inferInstance,
    ⟨?_, inf_sup, exists_compl⟩, hO, fun a ↦ (OmegaOne.countable_Iio a).le_aleph0, ?_, ?_, ?_, ?_,
    ?_⟩
  · intro h
    let p : Point T := ⟨⊥, Classical.arbitrary _⟩
    exact notMem_bot p (h ▸ mem_top p)
  · have hU (S : Set OmegaOne) : IsUpperSet {p : Point T | p.index ∈ S} :=
      fun p q hpq hp ↦ show q.index ∈ S from hpq.1 ▸ hp
    have h1 : #(Set OmegaOne) ≤ #(RegularSet (Point T)) :=
      mk_le_of_injective (f := fun S ↦ closure _ (hU S)) fun S S' h ↦ by
        ext i
        let p : Point T := ⟨i, Classical.arbitrary _⟩
        have h2 (S : Set OmegaOne) : p ∈ closure _ (hU S) ↔ i ∈ S := by
          refine ⟨fun hp ↦ ?_, fun hi ↦ subset_closure hi⟩
          obtain ⟨v, hv, hvS⟩ := hp p le_rfl
          exact show i ∈ S from (show i = v.index from hv.1) ▸ hvS
        rw [← h2 S, ← h2 S']
        exact iff_of_eq (congrArg (p ∈ ·) h)
    refine lt_of_lt_of_le ?_ h1
    rw [mk_set, hO]
    exact cantor _
  · intro b hb
    obtain ⟨⟨i, t⟩, ht⟩ := ne_bot_iff.mp hb
    have hU : IsUpperSet {p : Point T | (⟨i, T.left t⟩ : Point T) ≤ p} :=
      fun p q hpq hp ↦ le_trans hp hpq
    have htl : (⟨i, t⟩ : Point T) ≤ ⟨i, T.left t⟩ := ⟨rfl, T.prefix_left t⟩
    refine ⟨closure _ hU, ne_bot_iff.mpr ⟨⟨i, T.left t⟩, subset_closure
      (show (⟨i, T.left t⟩ : Point T) ≤ ⟨i, T.left t⟩ from le_rfl)⟩, lt_of_le_of_ne ?_ ?_⟩
    · exact fun p hp ↦ mem_of_dense fun u hu ↦ (hp u hu).imp fun v hv ↦
        ⟨hv.1, mem_mono ht (htl.trans hv.2)⟩
    · intro h
      obtain ⟨v, hv, hv'⟩ := (h ▸ ht : (⟨i, t⟩ : Point T) ∈ closure _ hU) ⟨i, T.right t⟩
        ⟨rfl, T.prefix_right t⟩
      have h1 := T.lt_of_prefix_right hv.2
      exact absurd (T.lt_of_prefix_left hv'.2) h1.asymm
  · intro A hA hd
    have : Nonempty (Point T) := ⟨⟨⊥, Classical.arbitrary _⟩⟩
    choose! p hp using fun a ha ↦ ne_bot_iff.mp (hA a ha)
    have h1 : #A ≤ #(Point T) := mk_le_of_injective (f := fun a : A ↦ p a) fun a b hab ↦ by
      by_contra hne
      have h2 := hd a a.property b b.property fun h ↦ hne (Subtype.ext h)
      refine notMem_bot (p a) (h2 ▸ mem_inf.mpr ⟨hp a a.property, ?_⟩)
      exact (show p a = p b from hab) ▸ hp b b.property
    exact (h1.trans card_point).trans_lt (aleph_lt_aleph.mpr one_lt_two)
  · intro f hf
    refine top_le_iff.mp fun q _ ↦ mem_iSup.mpr fun u _ ↦ ?_
    obtain ⟨t, hut, ht⟩ := exists_common (D := fun n ↦ slice (f n) u.index)
      (fun n s t hs hst ↦ slice_mono hs hst) (fun n s ↦ slice_dense (hf n) _ s) u.node
    choose g hg using ht
    exact ⟨⟨u.index, t⟩, ⟨rfl, hut⟩, g, mem_iInf.mpr hg⟩
  · intro f hf b hb
    obtain ⟨⟨i, t⟩, ht⟩ := ne_bot_iff.mp hb
    have hU : IsUpperSet {p : Point T | p ∈ b ∧ p.index = i} :=
      fun p q hpq hp ↦ ⟨mem_mono hp.1 hpq, hpq.1.symm.trans hp.2⟩
    have hb1 (a : OmegaOne) : ∃ c, ∀ s ∈ minimal (slice (f a) i), ∃ d ≤ c,
        (⟨i, s⟩ : Point T) ∈ f a d := by
      choose! d hd using fun s (hs : s ∈ minimal (slice (f a) i)) ↦ hs.1
      obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable
        ((countable_minimal (slice (f a) i)).image d)
      exact ⟨c, fun s hs ↦ ⟨d s, hc (mem_image_of_mem d hs), hd s hs⟩⟩
    choose g hg using hb1
    refine ⟨closure _ hU, ne_bot_iff.mpr ⟨_, subset_closure ⟨ht, rfl⟩⟩, fun p hp ↦ ?_, g,
      fun a p hp ↦ ?_⟩
    · exact mem_of_dense fun u hu ↦ (hp u hu).imp fun v hv ↦ ⟨hv.1, hv.2.1⟩
    · refine mem_of_dense fun u hu ↦ ?_
      obtain ⟨v, hv, -, hvi⟩ := hp u hu
      obtain ⟨w, hw, hvw⟩ := slice_dense (hf a) i v.node
      obtain ⟨m, hm, hmw⟩ := exists_minimal hw
      obtain ⟨d, hd, hmd⟩ := hg a m hm
      refine ⟨⟨i, w⟩, hv.trans ⟨hvi, hvw⟩, ?_⟩
      exact (le_iSup₂_of_le (f := fun d (_ : d ∈ Iic (g a)) ↦ f a d) d hd le_rfl) _
        (mem_mono hmd ⟨rfl, hmw⟩)

end TopologyByExample.OpenProblems.Resolved.SuslinAlgebra
