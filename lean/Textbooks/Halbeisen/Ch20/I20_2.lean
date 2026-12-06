/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20
import Halbeisen.Ch20.I20_1

/-!
# Halbeisen 20.2: Suslin lines and Suslin trees

The item says that a Suslin line exists exactly when a Suslin tree exists. Both notions are the
glossary's `IsSuslinLine` and `OrderTree.IsSuslinTree`, and the claim is stated for linear orders and
trees living in the universe `u`, as the chapter's general notions are. The existence of a Suslin line
is the existence of a linear order `P` with an instance `LinearOrder P` satisfying `IsSuslinLine`, and
the existence of a Suslin tree is the existence of a relation `lt` on a type `T` satisfying
`OrderTree.IsSuslinTree`. The statement takes no hypothesis. Nothing from the item is deferred.

The proof of (⇒) follows the book: non-degenerate closed intervals are chosen along `ω₁`, each
avoiding the endpoints of the earlier ones, and with an added root they form a Suslin tree, an
interval lying below the intervals inside its interior. The chain condition bounds anti-chains and
branches, and the height is `ω₁` because the tree is uncountable while its levels are countable.

The proof of (⇐) keeps the book's plan (a linear order on paths through the tree, made complete by
Lemma 20.1) but replaces the normalisation of the tree by a direct choice of points. Call a node
big when uncountably many nodes lie above it. The points are the predecessor sets shared by two
distinct big nodes; every node gets a non-zero integer label, injective on each level, and of the
two big nodes over each point one is labelled positively and the other negatively. Points are
compared lexicographically by the labels of their nodes, level by level. The points through a node
form a convex set, and every non-empty open interval contains all points through some big node;
this gives density, unboundedness and the chain condition. Non-separability comes from big nodes at
arbitrarily high levels.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

open Set OrderTree

/-! ### General facts about trees -/

section TreeFacts

variable {T : Type u} {lt : T → T → Prop}

/-- A strict order whose predecessor sets are well-ordered: a tree without the root requirement. -/
private abbrev TreeLike (lt : T → T → Prop) : Prop :=
  IsStrictOrder T lt ∧ ∀ x : T, IsWellOrder {y // lt y x} (fun a b => lt a.1 b.1)

private theorem treeLike_of_isOrderTree (h : IsOrderTree lt) : TreeLike lt := ⟨h.1, h.2.1⟩

private theorem tl_trans (h : TreeLike lt) {a b c : T} (h1 : lt a b) (h2 : lt b c) : lt a c :=
  h.1.toIsTrans.trans _ _ _ h1 h2

private theorem tl_irrefl (h : TreeLike lt) (a : T) : ¬ lt a a :=
  h.1.toIrrefl.irrefl a

/-- The order type of a predecessor `z` of `y` is its position among the predecessors of `y`. -/
private theorem ht_eq_typein (h : TreeLike lt) {z y : T} (hzy : lt z y) :
    treeOrderType lt z =
      @Ordinal.typein {w // lt w y} (fun a b => lt a.1 b.1) (h.2 y) ⟨z, hzy⟩ := by
  have := h.2 y
  have := h.2 z
  rw [treeOrderType_eq lt z (h.2 z), ← Ordinal.type_subrel]
  exact RelIso.ordinalType_congr
    { toFun := fun w => ⟨⟨w.1, tl_trans h w.2 hzy⟩, w.2⟩
      invFun := fun w => ⟨w.1.1, w.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      map_rel_iff' := Iff.rfl }

private theorem ht_lt (h : TreeLike lt) {x y : T} (hxy : lt x y) :
    treeOrderType lt x < treeOrderType lt y := by
  have := h.2 y
  rw [ht_eq_typein h hxy, treeOrderType_eq lt y (h.2 y)]
  exact Ordinal.typein_lt_type _ _

private theorem exists_pred_ht (h : TreeLike lt) {y : T} {δ : Ordinal.{u}}
    (hδ : δ < treeOrderType lt y) : ∃ w, lt w y ∧ treeOrderType lt w = δ := by
  have := h.2 y
  rw [treeOrderType_eq lt y (h.2 y)] at hδ
  refine ⟨(Ordinal.enum (fun a b : {w // lt w y} => lt a.1 b.1) ⟨δ, hδ⟩).1,
    (Ordinal.enum (fun a b : {w // lt w y} => lt a.1 b.1) ⟨δ, hδ⟩).2, ?_⟩
  rw [ht_eq_typein h (Ordinal.enum (fun a b : {w // lt w y} => lt a.1 b.1) ⟨δ, hδ⟩).2]
  exact Ordinal.typein_enum _ hδ

private theorem preds_trich (h : TreeLike lt) {a b y : T} (ha : lt a y) (hb : lt b y) :
    lt a b ∨ a = b ∨ lt b a := by
  have := h.2 y
  rcases trichotomous_of (fun a b : {w // lt w y} => lt a.1 b.1) ⟨a, ha⟩ ⟨b, hb⟩ with h1 | h1 | h1
  · exact Or.inl h1
  · exact Or.inr (Or.inl (congrArg Subtype.val h1))
  · exact Or.inr (Or.inr h1)

/-- Two elements below or equal to a common element, of smaller and larger order type. -/
private theorem lt_of_le_le_ht (h : TreeLike lt) {a b y : T} (ha : a = y ∨ lt a y)
    (hb : b = y ∨ lt b y) (hab : treeOrderType lt a < treeOrderType lt b) : lt a b := by
  rcases ha with rfl | ha
  · rcases hb with rfl | hb
    · exact absurd hab (lt_irrefl _)
    · exact absurd (ht_lt h hb) (not_lt.2 hab.le)
  · rcases hb with rfl | hb
    · exact ha
    · rcases preds_trich h ha hb with h1 | rfl | h1
      · exact h1
      · exact absurd hab (lt_irrefl _)
      · exact absurd (ht_lt h h1) (not_lt.2 hab.le)

private theorem eq_of_le_le_ht (h : TreeLike lt) {a b y : T} (ha : a = y ∨ lt a y)
    (hb : b = y ∨ lt b y) (hab : treeOrderType lt a = treeOrderType lt b) : a = b := by
  rcases ha with rfl | ha
  · rcases hb with rfl | hb
    · rfl
    · exact absurd hab (ht_lt h hb).ne'
  · rcases hb with rfl | hb
    · exact absurd hab (ht_lt h ha).ne
    · rcases preds_trich h ha hb with h1 | h1 | h1
      · exact absurd hab (ht_lt h h1).ne
      · exact h1
      · exact absurd hab (ht_lt h h1).ne'

private theorem tl_wf (h : TreeLike lt) : WellFounded lt :=
  Subrelation.wf (fun hxy => ht_lt h hxy) (InvImage.wf (treeOrderType lt) wellFounded_lt)

private theorem level_isAntichain (h : TreeLike lt) (α : Ordinal.{u}) :
    IsAntichain lt (level lt α) := fun x hx y hy _ hxy => by
  have hx' : treeOrderType lt x = α := hx
  have hy' : treeOrderType lt y = α := hy
  exact (ht_lt h hxy).ne (hx'.trans hy'.symm)

private theorem ht_lt_height (x : T) : treeOrderType lt x < height lt :=
  lt_of_lt_of_le (lt_add_one _) (le_ciSup Ordinal.bddAbove_of_small x)

/-- A countable linearly ordered subset of a tree is a countable branch in the sense of its
length. -/
private theorem isCountableBranch_of_countable (h : TreeLike lt) {b : Set T}
    (hb : IsLinearSubset lt b) (hc : b.Countable) : IsCountableBranch lt b := by
  have : IsWellOrder ↥b (fun x y : ↥b => lt x y) :=
    { trichotomous := fun x y h1 h2 => by
        by_contra hne
        rcases hb x.1 x.2 y.1 y.2 (fun e => hne (Subtype.ext e)) with h3 | h3
        · exact h1 h3
        · exact h2 h3
      wf := InvImage.wf Subtype.val (tl_wf h) }
  exact (isCountableBranch_iff_countable ⟨inferInstance, rfl⟩).2 hc

end TreeFacts

/-! ### The first uncountable ordinal -/

section OmegaOne

private theorem countable_Iio_of_lt {α : Ordinal.{u}} (hα : α < omegaOneAt.{u}) :
    (Iio α).Countable := by
  rw [← Cardinal.le_aleph0_iff_set_countable, Ordinal.cardinalMk_Iio]
  exact Cardinal.lift_le_aleph0.2 (Cardinal.lt_aleph_one_iff.1 (Cardinal.lt_ord.1 hα))

private theorem not_countable_Iio_omegaOneAt : ¬ (Iio omegaOneAt.{u}).Countable := by
  intro h
  rw [← Cardinal.le_aleph0_iff_set_countable, Ordinal.cardinalMk_Iio, Cardinal.lift_le_aleph0,
    omegaOneAt, Cardinal.card_ord] at h
  exact absurd h (not_le.2 Cardinal.aleph0_lt_aleph_one)

private theorem type_lt_omegaOneAt {α : Type u} (r : α → α → Prop) [IsWellOrder α r]
    [Countable α] : Ordinal.type r < omegaOneAt.{u} :=
  Cardinal.lt_ord.2 (by rw [Ordinal.card_type]; exact Cardinal.lt_aleph_one_iff.2 Cardinal.mk_le_aleph0)

private theorem add_one_lt_omegaOneAt {α : Ordinal.{u}} (hα : α < omegaOneAt.{u}) :
    α + 1 < omegaOneAt.{u} := by
  rw [← Order.succ_eq_add_one]
  exact (Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph 1)).succ_lt hα

private theorem iSup_lt_omegaOneAt {ι : Type u} [Countable ι] (f : ι → Ordinal.{u})
    (hf : ∀ i, f i < omegaOneAt.{u}) : ⨆ i, f i < omegaOneAt.{u} :=
  Ordinal.iSup_lt_of_lt_cof (by
    rw [omegaOneAt, Cardinal.isRegular_aleph_one.cof_ord]
    exact Cardinal.lt_aleph_one_iff.2 Cardinal.mk_le_aleph0) hf

end OmegaOne

/-! ### From a Suslin tree to a Suslin line

The points of the line are the predecessor sets shared by two distinct nodes, each with uncountably
many nodes above it. Each node carries a non-zero integer label, injective on each level; at every
such shared set one of the two nodes is labelled positively and the other negatively. A point is
coded by the function sending a level to the label of its node at that level (zero past its end),
and points are ordered lexicographically by their codes. -/

section TreeToLine

variable {T : Type u} {lt : T → T → Prop}

/-- A node with uncountably many nodes above it. -/
private def Big (lt : T → T → Prop) (x : T) : Prop :=
  ¬ (treeAbove lt x).Countable

private theorem big_of_le (h : TreeLike lt) {w x : T} (hwx : w = x ∨ lt w x) (hx : Big lt x) :
    Big lt w := by
  rcases hwx with rfl | hwx
  · exact hx
  · exact fun hc => hx (hc.mono fun y (hy : lt x y) => (show lt w y from tl_trans h hwx hy))

private theorem ht_lt_omegaOne (hT : IsSuslinTree lt) (x : T) :
    treeOrderType lt x < omegaOneAt.{u} :=
  hT.2.1 ▸ ht_lt_height x

private theorem level_countable (hT : IsSuslinTree lt) (α : Ordinal.{u}) :
    (level lt α).Countable :=
  hT.2.2.2 _ (level_isAntichain (treeLike_of_isOrderTree hT.1) α)

private theorem countable_ht_le (hT : IsSuslinTree lt) {α : Ordinal.{u}}
    (hα : α < omegaOneAt.{u}) : {w : T | treeOrderType lt w ≤ α}.Countable := by
  have hsub : {w : T | treeOrderType lt w ≤ α} ⊆ ⋃ β ∈ Iio (α + 1), level lt β := fun w hw =>
    mem_biUnion (show treeOrderType lt w ∈ Iio (α + 1) from mem_Iio.2 (Order.lt_add_one_iff.2 hw))
      (show w ∈ level lt (treeOrderType lt w) from rfl)
  exact ((countable_Iio_of_lt (add_one_lt_omegaOneAt hα)).biUnion
    fun β _ => level_countable hT β).mono hsub

/-- Above a node with uncountably many successors there is such a node on every higher level
below `ω₁`. -/
private theorem exists_big_above (hT : IsSuslinTree lt) {x : T} (hx : Big lt x)
    {α : Ordinal.{u}} (hxα : treeOrderType lt x < α) (hα : α < omegaOneAt.{u}) :
    ∃ y, lt x y ∧ treeOrderType lt y = α ∧ Big lt y := by
  have h := treeLike_of_isOrderTree hT.1
  by_contra hno
  apply hx
  have hsub : treeAbove lt x ⊆ {w | treeOrderType lt w ≤ α} ∪
      ⋃ y ∈ level lt α ∩ treeAbove lt x, treeAbove lt y := by
    intro w (hw : lt x w)
    by_cases hwα : treeOrderType lt w ≤ α
    · exact Or.inl hwα
    · obtain ⟨y, hyw, hy⟩ := exists_pred_ht h (not_le.1 hwα)
      have hxy : lt x y := lt_of_le_le_ht h (Or.inr hw) (Or.inr hyw) (by rw [hy]; exact hxα)
      exact Or.inr (mem_biUnion (show y ∈ level lt α ∩ treeAbove lt x from ⟨hy, hxy⟩) hyw)
  refine ((countable_ht_le hT hα).union ?_).mono hsub
  refine ((level_countable hT α).mono inter_subset_left).biUnion fun y hy => ?_
  by_contra hc
  exact hno ⟨y, hy.2, hy.1, hc⟩

private theorem root_big (hT : IsSuslinTree lt) {r : T} (hr : level lt 0 = {r}) : Big lt r := by
  have h := treeLike_of_isOrderTree hT.1
  intro hc
  have hall : (univ : Set T) ⊆ insert r (treeAbove lt r) := by
    intro x _
    by_cases hx : treeOrderType lt x = 0
    · left
      have hx' : x ∈ level lt 0 := hx
      rw [hr] at hx'
      exact hx'
    · right
      obtain ⟨w, hwx, hw⟩ := exists_pred_ht h (pos_iff_ne_zero.2 hx)
      have hw' : w ∈ level lt 0 := hw
      rw [hr, mem_singleton_iff] at hw'
      subst hw'
      exact hwx
  have : Countable T := countable_univ_iff.1 ((hc.insert r).mono hall)
  have hlt := iSup_lt_omegaOneAt (fun x : T => treeOrderType lt x + 1)
    fun x => add_one_lt_omegaOneAt (ht_lt_omegaOne hT x)
  exact (ne_of_lt hlt) hT.2.1

private theorem exists_big_gt (hT : IsSuslinTree lt) {α : Ordinal.{u}}
    (hα : α < omegaOneAt.{u}) : ∃ y, Big lt y ∧ α < treeOrderType lt y := by
  obtain ⟨r, hr⟩ := hT.1.2.2
  have hr0 : treeOrderType lt r = 0 := by
    have : r ∈ level lt 0 := by rw [hr]; exact mem_singleton r
    exact this
  obtain ⟨y, -, hy, hyb⟩ := exists_big_above hT (root_big hT hr)
    (show treeOrderType lt r < α + 1 by rw [hr0]; exact (zero_le).trans_lt (lt_add_one α))
    (add_one_lt_omegaOneAt hα)
  exact ⟨y, hyb, by rw [hy]; exact lt_add_one α⟩

/-- In a Suslin tree every linearly ordered set is countable, since it lies in a branch. -/
private theorem linear_countable (hT : IsSuslinTree lt) {K : Set T} (hK : IsLinearSubset lt K) :
    K.Countable := by
  obtain ⟨M, hM, hKM⟩ := IsChain.exists_maxChain (r := lt) (c := K)
    (fun x hx y hy hne => hK x hx y hy hne)
  have hb : IsBranch lt M := ⟨fun x hx y hy hne => hM.1 hx hy hne,
    fun c hc hMc => (hM.2 (fun x hx y hy hne => hc x hx y hy hne) hMc).ge⟩
  obtain ⟨α, hα, hc⟩ := hT.2.2.1 M hb
  exact ((countable_Iio_iff_of_isBranchLength hα).1 hc).mono hKM

private theorem exists_incomparable (hT : IsSuslinTree lt) {y : T} (hy : Big lt y) :
    ∃ u v, (y = u ∨ lt y u) ∧ (y = v ∨ lt y v) ∧ Big lt u ∧ Big lt v ∧ u ≠ v ∧ ¬ lt u v ∧
      ¬ lt v u := by
  by_contra hno
  let K : Set T := {w | (y = w ∨ lt y w) ∧ Big lt w}
  have hK : IsLinearSubset lt K := by
    intro u hu v hv hne
    by_contra hc
    push Not at hc
    exact hno ⟨u, v, hu.1, hv.1, hu.2, hv.2, hne, hc.1, hc.2⟩
  have : Countable ↥K := (linear_countable hT hK).to_subtype
  have hβ := iSup_lt_omegaOneAt (fun w : ↥K => treeOrderType lt w.1)
    fun w => ht_lt_omegaOne hT w.1
  have hyβ : treeOrderType lt y ≤ ⨆ w : ↥K, treeOrderType lt w.1 :=
    le_ciSup (f := fun w : ↥K => treeOrderType lt w.1) Ordinal.bddAbove_of_small
      ⟨y, Or.inl rfl, hy⟩
  obtain ⟨w, hyw, hw, hwb⟩ := exists_big_above hT hy
    (hyβ.trans_lt (lt_add_one _)) (add_one_lt_omegaOneAt hβ)
  have hwβ : treeOrderType lt w ≤ ⨆ w : ↥K, treeOrderType lt w.1 :=
    le_ciSup (f := fun w : ↥K => treeOrderType lt w.1) Ordinal.bddAbove_of_small
      ⟨w, Or.inr hyw, hwb⟩
  rw [hw] at hwβ
  exact absurd hwβ (not_le.2 (lt_add_one _))

private theorem le_trans' (h : TreeLike lt) {a b c : T} (h1 : a = b ∨ lt a b)
    (h2 : b = c ∨ lt b c) : a = c ∨ lt a c := by
  rcases h1 with rfl | h1
  · exact h2
  · rcases h2 with rfl | h2
    · exact Or.inr h1
    · exact Or.inr (tl_trans h h1 h2)

private theorem split_aux (h : TreeLike lt) {y u v w₀ : T} (huv : u ≠ v) (hvu : ¬ lt v u)
    (hyu : y = u ∨ lt y u) (hyv : y = v ∨ lt y v) (hbu : Big lt u) (hbv : Big lt v)
    (hw₀u : w₀ = u ∨ lt w₀ u) (hw₀v : ¬ (w₀ = v ∨ lt w₀ v))
    (hmin : ∀ w, treeOrderType lt w < treeOrderType lt w₀ →
      ((w = u ∨ lt w u) ↔ (w = v ∨ lt w v))) :
    ∃ a b, a ≠ b ∧ Big lt a ∧ Big lt b ∧ predecessors lt a = predecessors lt b ∧ lt y a := by
  have hle : treeOrderType lt w₀ ≤ treeOrderType lt v := by
    by_contra hlt
    rcases (hmin v (not_le.1 hlt)).2 (Or.inl rfl) with h1 | h1
    · exact huv h1.symm
    · exact hvu h1
  obtain ⟨v', hv'v, hv'⟩ : ∃ v', (v' = v ∨ lt v' v) ∧
      treeOrderType lt v' = treeOrderType lt w₀ := by
    rcases hle.lt_or_eq with hlt | heq
    · obtain ⟨v', h1, h2⟩ := exists_pred_ht h hlt
      exact ⟨v', Or.inr h1, h2⟩
    · exact ⟨v, Or.inl rfl, heq.symm⟩
  refine ⟨w₀, v', ?_, big_of_le h hw₀u hbu, big_of_le h hv'v hbv, ?_, ?_⟩
  · rintro rfl
    exact hw₀v hv'v
  · ext w
    constructor
    · intro hw
      have hw' : lt w w₀ := hw
      have hwht := ht_lt h hw'
      have hwv := (hmin w hwht).1 (le_trans' h (Or.inr hw') hw₀u)
      exact lt_of_le_le_ht h hwv hv'v (by rw [hv']; exact hwht)
    · intro hw
      have hw' : lt w v' := hw
      have hwht : treeOrderType lt w < treeOrderType lt w₀ := by
        rw [← hv']; exact ht_lt h hw'
      have hwu := (hmin w hwht).2 (le_trans' h (Or.inr hw') hv'v)
      exact lt_of_le_le_ht h hwu hw₀u hwht
  · have hyht : treeOrderType lt y < treeOrderType lt w₀ := by
      by_contra hge
      rcases (not_lt.1 hge).lt_or_eq with hlt | heq
      · exact hw₀v (le_trans' h (Or.inr (lt_of_le_le_ht h hw₀u hyu hlt)) hyv)
      · have := eq_of_le_le_ht h hw₀u hyu heq
        subst this
        exact hw₀v hyv
    exact lt_of_le_le_ht h hyu hw₀u hyht

/-- Above every node with uncountably many successors, two distinct such nodes share their
predecessors. -/
private theorem exists_split (hT : IsSuslinTree lt) {y : T} (hy : Big lt y) :
    ∃ a b, a ≠ b ∧ Big lt a ∧ Big lt b ∧ predecessors lt a = predecessors lt b ∧ lt y a := by
  have h := treeLike_of_isOrderTree hT.1
  obtain ⟨u, v, hyu, hyv, hbu, hbv, huv, huv', hvu⟩ := exists_incomparable hT hy
  let D : Set Ordinal.{u} := {δ | ∃ w, treeOrderType lt w = δ ∧
    (((w = u ∨ lt w u) ∧ ¬ (w = v ∨ lt w v)) ∨ ((w = v ∨ lt w v) ∧ ¬ (w = u ∨ lt w u)))}
  have hD : D.Nonempty := ⟨_, u, rfl, Or.inl ⟨Or.inl rfl, by
    rintro (h1 | h1)
    · exact huv h1
    · exact huv' h1⟩⟩
  obtain ⟨w₀, hw₀, hw₀'⟩ := csInf_mem hD
  have hmin : ∀ w, treeOrderType lt w < treeOrderType lt w₀ →
      ((w = u ∨ lt w u) ↔ (w = v ∨ lt w v)) := by
    intro w hw
    have hnot : treeOrderType lt w ∉ D :=
      notMem_of_lt_csInf (by rw [← hw₀]; exact hw) (OrderBot.bddBelow D)
    by_contra hne
    exact hnot ⟨w, rfl, by tauto⟩
  rcases hw₀' with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact split_aux h huv hvu hyu hyv hbu hbv h1 h2 hmin
  · exact split_aux h (Ne.symm huv) huv' hyv hyu hbv hbu h1 h2 fun w hw => (hmin w hw).symm

/-- The points of the line: predecessor sets of two distinct nodes with uncountably many nodes
above each. -/
private def lineSet (lt : T → T → Prop) : Set (Set T) :=
  {p | ∃ a b, a ≠ b ∧ Big lt a ∧ Big lt b ∧ predecessors lt a = p ∧ predecessors lt b = p}

/-- The points of the line, as a type. -/
@[ext]
private structure Line (lt : T → T → Prop) : Type u where
  /-- The predecessor set of the point. -/
  val : Set T
  /-- The predecessor set is shared by two suitable nodes. -/
  prop : val ∈ lineSet lt

/-- The node above a point that will be labelled positively. -/
private noncomputable def posExt (p : Line lt) : T :=
  Classical.choose p.2

/-- The node above a point that will be labelled negatively. -/
private noncomputable def negExt (p : Line lt) : T :=
  Classical.choose (Classical.choose_spec p.2)

private theorem ext_spec (p : Line lt) :
    posExt p ≠ negExt p ∧ Big lt (posExt p) ∧ Big lt (negExt p) ∧
      predecessors lt (posExt p) = p.1 ∧ predecessors lt (negExt p) = p.1 :=
  Classical.choose_spec (Classical.choose_spec p.2)

/-- An enumeration of a level by natural numbers, injective when the level is countable. -/
private noncomputable def levelEnum (lt : T → T → Prop) (α : Ordinal.{u}) : T → ℕ :=
  open Classical in
  if h : ∃ f : T → ℕ, InjOn f (level lt α) then Classical.choose h else fun _ => 0

private theorem levelEnum_injOn (hT : IsSuslinTree lt) (α : Ordinal.{u}) :
    InjOn (levelEnum lt α) (level lt α) := by
  have hex := countable_iff_exists_injOn.1 (level_countable hT α)
  unfold levelEnum
  rw [dite_eq_left hex]
  exact Classical.choose_spec hex

/-- The label of a node: non-zero, injective on each level, negative exactly at the nodes chosen
as `negExt`. -/
private noncomputable def label (lt : T → T → Prop) (x : T) : ℤ :=
  open Classical in
  if ∃ hp : predecessors lt x ∈ lineSet lt, negExt (lt := lt) ⟨predecessors lt x, hp⟩ = x then
    -((levelEnum lt (treeOrderType lt x) x : ℤ) + 1)
  else (levelEnum lt (treeOrderType lt x) x : ℤ) + 1

private theorem label_ne_zero (x : T) : label lt x ≠ 0 := by
  unfold label
  split_ifs <;> omega

private theorem label_inj (hT : IsSuslinTree lt) {x y : T}
    (hht : treeOrderType lt x = treeOrderType lt y) (hl : label lt x = label lt y) : x = y := by
  have hc : levelEnum lt (treeOrderType lt x) x = levelEnum lt (treeOrderType lt y) y := by
    unfold label at hl
    split_ifs at hl <;> omega
  rw [← hht] at hc
  exact levelEnum_injOn hT _ (show treeOrderType lt x = treeOrderType lt x from rfl) hht.symm hc

private theorem label_neg (p : Line lt) : label lt (negExt p) < 0 := by
  have hs := ext_spec p
  have hp : predecessors lt (negExt p) ∈ lineSet lt := by rw [hs.2.2.2.2]; exact p.2
  have hq : (⟨predecessors lt (negExt p), hp⟩ : Line lt) = p := Line.ext hs.2.2.2.2
  have hex : ∃ hp : predecessors lt (negExt p) ∈ lineSet lt,
      negExt (lt := lt) ⟨predecessors lt (negExt p), hp⟩ = negExt p := ⟨hp, by rw [hq]⟩
  unfold label
  rw [ite_eq_left hex]
  omega

private theorem label_pos (p : Line lt) : 0 < label lt (posExt p) := by
  have hs := ext_spec p
  have hex : ¬ ∃ hp : predecessors lt (posExt p) ∈ lineSet lt,
      negExt (lt := lt) ⟨predecessors lt (posExt p), hp⟩ = posExt p := by
    rintro ⟨hp, hq⟩
    have hq' : (⟨predecessors lt (posExt p), hp⟩ : Line lt) = p := Line.ext hs.2.2.2.1
    rw [hq'] at hq
    exact hs.1 hq.symm
  unfold label
  rw [ite_eq_right hex]
  omega

/-- The code of a set of nodes: at each level, the label of its node there, or zero. -/
private noncomputable def keyFn (lt : T → T → Prop) (p : Set T) (δ : Ordinal.{u}) : ℤ :=
  open Classical in
  if h : ∃ w ∈ p, treeOrderType lt w = δ then label lt (Classical.choose h) else 0

private theorem keyFn_pred_of_lt (h : TreeLike lt) {w y : T} (hwy : lt w y) :
    keyFn lt (predecessors lt y) (treeOrderType lt w) = label lt w := by
  have hex : ∃ w' ∈ predecessors lt y, treeOrderType lt w' = treeOrderType lt w := ⟨w, hwy, rfl⟩
  unfold keyFn
  rw [dite_eq_left hex]
  obtain ⟨h1, h2⟩ := Classical.choose_spec hex
  rw [eq_of_le_le_ht h (Or.inr h1) (Or.inr hwy) h2]

private theorem keyFn_pred_eq_zero (h : TreeLike lt) {y : T} {δ : Ordinal.{u}}
    (hδ : treeOrderType lt y ≤ δ) : keyFn lt (predecessors lt y) δ = 0 := by
  unfold keyFn
  rw [dite_eq_right]
  rintro ⟨w, hw, rfl⟩
  exact absurd hδ (not_le.2 (ht_lt h hw))

private theorem keyFn_pred_ne_zero_iff (h : TreeLike lt) {y : T} {δ : Ordinal.{u}} :
    keyFn lt (predecessors lt y) δ ≠ 0 ↔ δ < treeOrderType lt y := by
  constructor
  · intro hne
    by_contra hle
    exact hne (keyFn_pred_eq_zero h (not_lt.1 hle))
  · intro hδ
    obtain ⟨w, hw, rfl⟩ := exists_pred_ht h hδ
    rw [keyFn_pred_of_lt h hw]
    exact label_ne_zero w

private theorem keyFn_pred_below (h : TreeLike lt) {z y : T} (hzy : lt z y) {γ : Ordinal.{u}}
    (hγ : γ < treeOrderType lt z) :
    keyFn lt (predecessors lt y) γ = keyFn lt (predecessors lt z) γ := by
  obtain ⟨w, hw, rfl⟩ := exists_pred_ht h hγ
  rw [keyFn_pred_of_lt h hw, keyFn_pred_of_lt h (tl_trans h hw hzy)]

private theorem keyFn_inj (hT : IsSuslinTree lt) {a b : T}
    (hk : keyFn lt (predecessors lt a) = keyFn lt (predecessors lt b)) :
    predecessors lt a = predecessors lt b := by
  have h := treeLike_of_isOrderTree hT.1
  have aux : ∀ {a b : T}, keyFn lt (predecessors lt a) = keyFn lt (predecessors lt b) →
      predecessors lt a ⊆ predecessors lt b := by
    intro a b hk w hw
    have h1 := keyFn_pred_of_lt h (show lt w a from hw)
    rw [hk] at h1
    have hne : keyFn lt (predecessors lt b) (treeOrderType lt w) ≠ 0 := by
      rw [h1]; exact label_ne_zero w
    obtain ⟨w', hw', hht⟩ := exists_pred_ht h ((keyFn_pred_ne_zero_iff h).1 hne)
    rw [← hht, keyFn_pred_of_lt h hw'] at h1
    rw [label_inj hT hht h1] at hw'
    exact hw'
  exact Subset.antisymm (aux hk) (aux hk.symm)

private theorem key_injective (hT : IsSuslinTree lt) :
    Function.Injective (fun p : Line lt => toLex (keyFn lt p.1)) := by
  intro p q hpq
  have hk : keyFn lt p.1 = keyFn lt q.1 := toLex.injective hpq
  apply Line.ext
  rw [← (ext_spec p).2.2.2.1, ← (ext_spec q).2.2.2.1] at hk ⊢
  exact keyFn_inj hT hk

private theorem lex_lt_iff {f g : Ordinal.{u} → ℤ} :
    toLex f < toLex g ↔ ∃ i, (∀ j, j < i → f j = g j) ∧ f i < g i :=
  Iff.rfl

private theorem lex_sandwich {f g k : Ordinal.{u} → ℤ} {ε : Ordinal.{u}}
    (hfk : ∀ j ≤ ε, f j = k j) (h1 : toLex f < toLex g) (h2 : toLex g < toLex k) :
    g ε = f ε := by
  obtain ⟨i, hi, hfg⟩ := lex_lt_iff.1 h1
  obtain ⟨l, hl, hgk⟩ := lex_lt_iff.1 h2
  have hεi : ε < i := by
    by_contra hie
    have hie : i ≤ ε := not_lt.1 hie
    rcases lt_trichotomy l i with hli | rfl | hil
    · rw [← hi l hli, hfk l (hli.le.trans hie)] at hgk
      exact lt_irrefl _ hgk
    · rw [← hfk l hie] at hgk
      exact lt_irrefl _ (hfg.trans hgk)
    · rw [hl i hil, ← hfk i hie] at hfg
      exact lt_irrefl _ hfg
  exact (hi ε hεi).symm

private theorem mem_iff (r : Line lt) (z : T) : z ∈ r.1 ↔ lt z (posExt r) := by
  rw [← (ext_spec r).2.2.2.1]
  rfl

private theorem cone_mono (h : TreeLike lt) {r : Line lt} {z z' : T} (hzz' : lt z z')
    (hz' : z' ∈ r.1) : z ∈ r.1 :=
  (mem_iff r z).2 (tl_trans h hzz' ((mem_iff r z').1 hz'))

private theorem keyFn_of_mem (h : TreeLike lt) {r : Line lt} {z : T} (hz : z ∈ r.1) :
    (∀ γ < treeOrderType lt z, keyFn lt r.1 γ = keyFn lt (predecessors lt z) γ) ∧
      keyFn lt r.1 (treeOrderType lt z) = label lt z := by
  rw [← (ext_spec r).2.2.2.1] at hz ⊢
  exact ⟨fun γ hγ => keyFn_pred_below h hz hγ, keyFn_pred_of_lt h hz⟩

private theorem cone_gt (h : TreeLike lt) (p r : Line lt) (hr : posExt p ∈ r.1) :
    toLex (keyFn lt p.1) < toLex (keyFn lt r.1) := by
  obtain ⟨h1, h2⟩ := keyFn_of_mem h hr
  have hp := (ext_spec p).2.2.2.1
  refine ⟨treeOrderType lt (posExt p), fun j hj => ?_, ?_⟩
  · show keyFn lt p.1 j = keyFn lt r.1 j
    rw [h1 j hj, hp]
  · show keyFn lt p.1 _ < keyFn lt r.1 _
    rw [h2, ← hp, keyFn_pred_eq_zero h le_rfl]
    exact label_pos p

private theorem cone_lt (h : TreeLike lt) (p r : Line lt) (hr : negExt p ∈ r.1) :
    toLex (keyFn lt r.1) < toLex (keyFn lt p.1) := by
  obtain ⟨h1, h2⟩ := keyFn_of_mem h hr
  have hp := (ext_spec p).2.2.2.2
  refine ⟨treeOrderType lt (negExt p), fun j hj => ?_, ?_⟩
  · show keyFn lt r.1 j = keyFn lt p.1 j
    rw [h1 j hj, hp]
  · show keyFn lt r.1 _ < keyFn lt p.1 _
    rw [h2, ← hp, keyFn_pred_eq_zero h le_rfl]
    exact label_neg p

/-- Every non-empty open interval contains all points through some node with uncountably many
nodes above it. -/
private theorem interval_cone (hT : IsSuslinTree lt) {p q : Line lt}
    (hpq : toLex (keyFn lt p.1) < toLex (keyFn lt q.1)) :
    ∃ z, Big lt z ∧ ∀ r : Line lt, z ∈ r.1 →
      toLex (keyFn lt p.1) < toLex (keyFn lt r.1) ∧ toLex (keyFn lt r.1) < toLex (keyFn lt q.1) := by
  have h := treeLike_of_isOrderTree hT.1
  obtain ⟨δ, hδ, hlt⟩ := lex_lt_iff.1 hpq
  by_cases h0 : keyFn lt p.1 δ = 0
  · have hq := (ext_spec q).2.2.2.2
    have hδq : δ < treeOrderType lt (negExt q) := by
      rw [← keyFn_pred_ne_zero_iff h, hq]
      rw [h0] at hlt
      exact hlt.ne'
    refine ⟨negExt q, (ext_spec q).2.2.1, fun r hr => ⟨?_, cone_lt h q r hr⟩⟩
    obtain ⟨h1, -⟩ := keyFn_of_mem h hr
    refine ⟨δ, fun j hj => ?_, ?_⟩
    · show keyFn lt p.1 j = keyFn lt r.1 j
      rw [hδ j hj, h1 j (hj.trans hδq), hq]
    · show keyFn lt p.1 δ < keyFn lt r.1 δ
      rw [h1 δ hδq, hq]
      exact hlt
  · have hp := (ext_spec p).2.2.2.1
    have hδp : δ < treeOrderType lt (posExt p) := by
      rw [← keyFn_pred_ne_zero_iff h, hp]
      exact h0
    refine ⟨posExt p, (ext_spec p).2.1, fun r hr => ⟨cone_gt h p r hr, ?_⟩⟩
    obtain ⟨h1, -⟩ := keyFn_of_mem h hr
    refine ⟨δ, fun j hj => ?_, ?_⟩
    · show keyFn lt r.1 j = keyFn lt q.1 j
      rw [h1 j (hj.trans hδp), hp, hδ j hj]
    · show keyFn lt r.1 δ < keyFn lt q.1 δ
      rw [h1 δ hδp, hp]
      exact hlt

private theorem cone_nonempty (hT : IsSuslinTree lt) {z : T} (hz : Big lt z) :
    ∃ r : Line lt, z ∈ r.1 := by
  obtain ⟨a, b, hab, ha, hb, hpred, hza⟩ := exists_split hT hz
  exact ⟨⟨predecessors lt a, a, b, hab, ha, hb, rfl, hpred.symm⟩, hza⟩

/-- The points through a node form a convex set. -/
private theorem mem_of_between (hT : IsSuslinTree lt) {p q r : Line lt} {z : T} (hp : z ∈ p.1)
    (hq : z ∈ q.1) (h1 : toLex (keyFn lt p.1) < toLex (keyFn lt r.1))
    (h2 : toLex (keyFn lt r.1) < toLex (keyFn lt q.1)) : z ∈ r.1 := by
  have h := treeLike_of_isOrderTree hT.1
  obtain ⟨hp1, hp2⟩ := keyFn_of_mem h hp
  obtain ⟨hq1, hq2⟩ := keyFn_of_mem h hq
  have hagree : ∀ j ≤ treeOrderType lt z, keyFn lt p.1 j = keyFn lt q.1 j := by
    intro j hj
    rcases hj.lt_or_eq with hj | rfl
    · rw [hp1 j hj, hq1 j hj]
    · rw [hp2, hq2]
  have hr := lex_sandwich hagree h1 h2
  rw [hp2] at hr
  rw [← (ext_spec r).2.2.2.1] at hr ⊢
  have hne : keyFn lt (predecessors lt (posExt r)) (treeOrderType lt z) ≠ 0 := by
    rw [hr]; exact label_ne_zero z
  obtain ⟨w, hw, hht⟩ := exists_pred_ht h ((keyFn_pred_ne_zero_iff h).1 hne)
  rw [← hht, keyFn_pred_of_lt h hw] at hr
  rw [← label_inj hT hht hr]
  exact hw

/-- The (⇐) direction: a Suslin tree yields a Suslin line. -/
private theorem exists_suslinLine_of_suslinTree (hT : IsSuslinTree lt) :
    ∃ (P : Type u) (_ : LinearOrder P), IsSuslinLine P := by
  have h := treeLike_of_isOrderTree hT.1
  obtain ⟨r₀, -⟩ := hT.1.2.2
  have : Nonempty T := ⟨r₀⟩
  let _ : LinearOrder (Line lt) :=
    LinearOrder.lift' (fun p => toLex (keyFn lt p.1)) (key_injective hT)
  have hlt : ∀ p q : Line lt, p < q ↔ toLex (keyFn lt p.1) < toLex (keyFn lt q.1) :=
    fun _ _ => Iff.rfl
  have hdense : DenselyOrdered (Line lt) := ⟨fun p q hpq => by
    obtain ⟨z, hz, hcone⟩ := interval_cone hT ((hlt p q).1 hpq)
    obtain ⟨r, hr⟩ := cone_nonempty hT hz
    exact ⟨r, (hlt _ _).2 (hcone r hr).1, (hlt _ _).2 (hcone r hr).2⟩⟩
  have hunb : IsUnboundedLinOrder (Line lt) := fun p => by
    obtain ⟨r₁, hr₁⟩ := cone_nonempty hT (ext_spec p).2.2.1
    obtain ⟨r₂, hr₂⟩ := cone_nonempty hT (ext_spec p).2.1
    exact ⟨⟨r₁, (hlt _ _).2 (cone_lt h p r₁ hr₁)⟩, ⟨r₂, (hlt _ _).2 (cone_gt h p r₂ hr₂)⟩⟩
  have hccc : LinOrderCCC (Line lt) := by
    intro F hF hdisj
    have hsel : ∀ I ∈ F, ∃ z, Big lt z ∧ ∀ r : Line lt, z ∈ r.1 → r ∈ I := by
      intro I hI
      obtain ⟨⟨a, b, rfl⟩, ⟨c, hc⟩⟩ := hF I hI
      obtain ⟨z, hz, hcone⟩ := interval_cone hT ((hlt a b).1 (hc.1.trans hc.2))
      exact ⟨z, hz, fun r hr => ⟨(hlt _ _).2 (hcone r hr).1, (hlt _ _).2 (hcone r hr).2⟩⟩
    choose! φ hφb hφ using hsel
    have key : ∀ I ∈ F, ∀ J ∈ F, (φ I = φ J ∨ lt (φ I) (φ J)) → I = J := by
      intro I hI J hJ hle
      obtain ⟨r, hr⟩ := cone_nonempty hT (hφb J hJ)
      have hrI : r ∈ I := by
        refine hφ I hI r ?_
        rcases hle with he | hl
        · rw [he]; exact hr
        · exact cone_mono h hl hr
      by_contra hne
      exact Set.disjoint_left.1 (hdisj hI hJ hne) hrI (hφ J hJ r hr)
    have hinj : InjOn φ F := fun I hI J hJ he => key I hI J hJ (Or.inl he)
    have hanti : IsAntichain lt (φ '' F) := by
      rintro _ ⟨I, hI, rfl⟩ _ ⟨J, hJ, rfl⟩ hne hl
      exact hne (congrArg φ (key I hI J hJ (Or.inr hl)))
    exact countable_of_injective_of_countable_image hinj (hT.2.2.2 _ hanti)
  have hns : ¬ IsSeparableLinOrder (Line lt) := by
    rintro ⟨C, hC, hCd⟩
    have : Countable ↥C := hC.to_subtype
    have hβ := iSup_lt_omegaOneAt (fun c : ↥C => treeOrderType lt (posExt c.1))
      fun c => ht_lt_omegaOne hT _
    obtain ⟨z, hz, hzβ⟩ := exists_big_gt hT hβ
    obtain ⟨p, hp⟩ := cone_nonempty hT hz
    obtain ⟨q, hq⟩ := cone_nonempty hT (ext_spec p).2.1
    have hpq := cone_gt h p q hq
    have hzq : z ∈ q.1 :=
      (mem_iff q z).2 (tl_trans h ((mem_iff p z).1 hp) ((mem_iff q _).1 hq))
    obtain ⟨c, hcC, hpc, hcq⟩ := hCd p q ((hlt p q).2 hpq)
    have hzc : z ∈ c.1 := mem_of_between hT hp hzq ((hlt _ _).1 hpc) ((hlt _ _).1 hcq)
    have hle : treeOrderType lt (posExt c) ≤ ⨆ c : ↥C, treeOrderType lt (posExt c.1) :=
      le_ciSup (f := fun c : ↥C => treeOrderType lt (posExt c.1)) Ordinal.bddAbove_of_small
        ⟨c, hcC⟩
    exact lt_irrefl _ ((hzβ.trans (ht_lt h ((mem_iff c z).1 hzc))).trans_le hle)
  obtain ⟨P, i, hc, hd, hu, -, hcccP, hnsP⟩ :=
    exists_complete_dense_unbounded_extension_ccc_nonseparable (Line lt) hdense hunb hccc hns
  exact ⟨P, i, hd, hu, hc, hcccP, hnsP⟩

end TreeToLine

/-! ### From a Suslin line to a Suslin tree

Non-degenerate closed intervals are chosen by recursion along `ω₁`, each avoiding the endpoints of
all earlier ones, which is possible because the line is not separable. Ordered so that an interval
lies below the intervals contained in its interior, and with an extra root below all of them, they
form a Suslin tree. -/

section LineToTree

variable {P : Type u} [LinearOrder P]

/-- One step of the recursion: a pair `a < b` whose closed interval avoids all earlier
endpoints, when there is one. -/
private noncomputable def ivStep (x₀ : P) (α : Ordinal.{u})
    (rec : ∀ β : Ordinal.{u}, β < α → P × P) : P × P :=
  open Classical in
  if h : ∃ ab : P × P, ab.1 < ab.2 ∧ ∀ β (hβ : β < α),
      (rec β hβ).1 ∉ Icc ab.1 ab.2 ∧ (rec β hβ).2 ∉ Icc ab.1 ab.2 then
    Classical.choose h
  else (x₀, x₀)

/-- The recursively chosen intervals. -/
private noncomputable def ivSeq (x₀ : P) : Ordinal.{u} → P × P :=
  wellFounded_lt.fix (C := fun _ => P × P) (ivStep x₀)

private theorem ivSeq_eq (x₀ : P) (α : Ordinal.{u}) :
    ivSeq x₀ α = ivStep x₀ α (fun β _ => ivSeq x₀ β) :=
  WellFounded.fix_eq _ _ _

variable [DenselyOrdered P]

private theorem ivSeq_spec (hns : ¬ IsSeparableLinOrder P) (x₀ : P) {α : Ordinal.{u}}
    (hα : α < omegaOneAt.{u}) :
    (ivSeq x₀ α).1 < (ivSeq x₀ α).2 ∧ ∀ β < α,
      (ivSeq x₀ β).1 ∉ Icc (ivSeq x₀ α).1 (ivSeq x₀ α).2 ∧
        (ivSeq x₀ β).2 ∉ Icc (ivSeq x₀ α).1 (ivSeq x₀ α).2 := by
  have hex : ∃ ab : P × P, ab.1 < ab.2 ∧ ∀ β (hβ : β < α),
      (ivSeq x₀ β).1 ∉ Icc ab.1 ab.2 ∧ (ivSeq x₀ β).2 ∉ Icc ab.1 ab.2 := by
    let C : Set P := (fun β => (ivSeq x₀ β).1) '' Iio α ∪ (fun β => (ivSeq x₀ β).2) '' Iio α
    have hC : C.Countable :=
      ((countable_Iio_of_lt hα).image _).union ((countable_Iio_of_lt hα).image _)
    have : ∃ x y : P, x < y ∧ ∀ c ∈ C, ¬ (x < c ∧ c < y) := by
      by_contra hno
      apply hns
      refine ⟨C, hC, fun x y hxy => ?_⟩
      by_contra hc
      exact hno ⟨x, y, hxy, fun c hcC hcxy => hc ⟨c, hcC, hcxy⟩⟩
    obtain ⟨x, y, hxy, hC'⟩ := this
    obtain ⟨a, hxa, hay⟩ := exists_between hxy
    obtain ⟨b, hab, hby⟩ := exists_between hay
    exact ⟨(a, b), hab, fun β hβ =>
      ⟨fun hm => hC' _ (Or.inl ⟨β, hβ, rfl⟩) ⟨hxa.trans_le hm.1, hm.2.trans_lt hby⟩,
        fun hm => hC' _ (Or.inr ⟨β, hβ, rfl⟩) ⟨hxa.trans_le hm.1, hm.2.trans_lt hby⟩⟩⟩
  rw [ivSeq_eq]
  unfold ivStep
  beta_reduce
  rw [dite_eq_left hex]
  exact ⟨(Classical.choose_spec hex).1, fun β hβ => (Classical.choose_spec hex).2 β hβ⟩

/-- A later interval lies in the interior of an earlier one or is disjoint from it. -/
private theorem ivSeq_cases (hns : ¬ IsSeparableLinOrder P) (x₀ : P) {α β : Ordinal.{u}}
    (hα : α < omegaOneAt.{u}) (hβα : β < α) :
    Icc (ivSeq x₀ α).1 (ivSeq x₀ α).2 ⊆ Ioo (ivSeq x₀ β).1 (ivSeq x₀ β).2 ∨
      Disjoint (Icc (ivSeq x₀ α).1 (ivSeq x₀ α).2) (Icc (ivSeq x₀ β).1 (ivSeq x₀ β).2) := by
  obtain ⟨h1, h2⟩ := (ivSeq_spec hns x₀ hα).2 β hβα
  by_cases hd : Disjoint (Icc (ivSeq x₀ α).1 (ivSeq x₀ α).2) (Icc (ivSeq x₀ β).1 (ivSeq x₀ β).2)
  · exact Or.inr hd
  · left
    obtain ⟨e, ⟨hae, heb⟩, ⟨hce, hed⟩⟩ := Set.not_disjoint_iff.1 hd
    have hca : (ivSeq x₀ β).1 < (ivSeq x₀ α).1 := by
      by_contra hac
      exact h1 ⟨not_lt.1 hac, hce.trans heb⟩
    have hbd : (ivSeq x₀ α).2 < (ivSeq x₀ β).2 := by
      by_contra hdb
      exact h2 ⟨hae.trans hed, not_lt.1 hdb⟩
    intro x hx
    exact ⟨hca.trans_le hx.1, hx.2.trans_lt hbd⟩

/-- The chosen intervals, at stages below `ω₁`. -/
private def ivNodes (x₀ : P) : Set (P × P) :=
  {ab | ∃ α < omegaOneAt.{u}, ivSeq x₀ α = ab}

/-- The nodes of the tree: the chosen intervals and an extra root (`none`). -/
private abbrev Node (x₀ : P) : Type u :=
  Option ↥(ivNodes x₀)

/-- The tree order: the root lies below every interval, and an interval lies below the intervals
contained in its interior. -/
private def nodeLt (x₀ : P) : Node x₀ → Node x₀ → Prop
  | none, some _ => True
  | some x, some y => Icc y.1.1 y.1.2 ⊆ Ioo x.1.1 x.1.2
  | _, none => False

/-- The stage at which an interval was chosen. -/
private noncomputable def idx {x₀ : P} (x : ↥(ivNodes x₀)) : Ordinal.{u} :=
  Classical.choose x.2

omit [DenselyOrdered P] in
private theorem idx_spec {x₀ : P} (x : ↥(ivNodes x₀)) :
    idx x < omegaOneAt.{u} ∧ ivSeq x₀ (idx x) = x.1 :=
  Classical.choose_spec x.2

omit [DenselyOrdered P] in
private theorem idx_injective {x₀ : P} : Function.Injective (idx (x₀ := x₀)) := fun x y h =>
  Subtype.ext ((idx_spec x).2.symm.trans (h ▸ (idx_spec y).2))

private theorem node_lt (hns : ¬ IsSeparableLinOrder P) {x₀ : P} (x : ↥(ivNodes x₀)) :
    x.1.1 < x.1.2 := by
  have h := (ivSeq_spec hns x₀ (idx_spec x).1).1
  rwa [(idx_spec x).2] at h

private theorem node_not_sub (hns : ¬ IsSeparableLinOrder P) {x₀ : P} (x : ↥(ivNodes x₀)) :
    ¬ Icc x.1.1 x.1.2 ⊆ Ioo x.1.1 x.1.2 := fun h =>
  lt_irrefl _ (h ⟨le_rfl, (node_lt hns x).le⟩).1

private theorem node_cases (hns : ¬ IsSeparableLinOrder P) {x₀ : P} {x y : ↥(ivNodes x₀)}
    (hxy : x ≠ y) :
    Icc y.1.1 y.1.2 ⊆ Ioo x.1.1 x.1.2 ∨ Icc x.1.1 x.1.2 ⊆ Ioo y.1.1 y.1.2 ∨
      Disjoint (Icc x.1.1 x.1.2) (Icc y.1.1 y.1.2) := by
  have hne : idx x ≠ idx y := fun h => hxy (idx_injective h)
  rcases hne.lt_or_gt with h | h
  · rcases ivSeq_cases hns x₀ (idx_spec y).1 h with h1 | h1
    · rw [(idx_spec x).2, (idx_spec y).2] at h1
      exact Or.inl h1
    · rw [(idx_spec x).2, (idx_spec y).2] at h1
      exact Or.inr (Or.inr h1.symm)
  · rcases ivSeq_cases hns x₀ (idx_spec x).1 h with h1 | h1
    · rw [(idx_spec x).2, (idx_spec y).2] at h1
      exact Or.inr (Or.inl h1)
    · rw [(idx_spec x).2, (idx_spec y).2] at h1
      exact Or.inr (Or.inr h1)

/-- Below in the tree means chosen earlier. -/
private theorem idx_lt_of_nodeLt (hns : ¬ IsSeparableLinOrder P) {x₀ : P}
    {x y : ↥(ivNodes x₀)} (h : nodeLt x₀ (some x) (some y)) : idx x < idx y := by
  have h' : Icc y.1.1 y.1.2 ⊆ Ioo x.1.1 x.1.2 := h
  have hy : y.1.1 ∈ Icc y.1.1 y.1.2 := ⟨le_rfl, (node_lt hns y).le⟩
  rcases lt_trichotomy (idx x) (idx y) with hlt | heq | hgt
  · exact hlt
  · rw [idx_injective heq] at h'
    exact absurd h' (node_not_sub hns y)
  · rcases ivSeq_cases hns x₀ (idx_spec x).1 hgt with h1 | h1
    · rw [(idx_spec x).2, (idx_spec y).2] at h1
      exact absurd (h'.trans (Ioo_subset_Icc_self.trans h1)) (node_not_sub hns y)
    · rw [(idx_spec x).2, (idx_spec y).2] at h1
      exact absurd (Ioo_subset_Icc_self (h' hy)) (Set.disjoint_right.1 h1 hy)

/-- The rank of a node: `⊥` for the root, the stage for an interval. -/
private noncomputable def rk {x₀ : P} : Node x₀ → WithBot Ordinal.{u}
  | none => ⊥
  | some x => (idx x : WithBot Ordinal.{u})

private theorem rk_lt (hns : ¬ IsSeparableLinOrder P) {x₀ : P} {a b : Node x₀}
    (h : nodeLt x₀ a b) : rk a < rk b := by
  rcases a with _ | x <;> rcases b with _ | y
  · exact absurd h id
  · exact WithBot.bot_lt_coe _
  · exact absurd h id
  · exact WithBot.coe_lt_coe.2 (idx_lt_of_nodeLt hns h)

omit [DenselyOrdered P] in
private theorem nodeLt_trans {x₀ : P} {a b c : Node x₀} (h1 : nodeLt x₀ a b)
    (h2 : nodeLt x₀ b c) : nodeLt x₀ a c := by
  rcases a with _ | x <;> rcases b with _ | y <;> rcases c with _ | z
  all_goals first
    | exact trivial
    | exact absurd h1 id
    | exact absurd h2 id
    | exact (show Icc z.1.1 z.1.2 ⊆ Ioo x.1.1 x.1.2 from
        (show Icc z.1.1 z.1.2 ⊆ Ioo y.1.1 y.1.2 from h2).trans
          (Ioo_subset_Icc_self.trans (show Icc y.1.1 y.1.2 ⊆ Ioo x.1.1 x.1.2 from h1)))

private theorem nodeLt_treeLike (hns : ¬ IsSeparableLinOrder P) (x₀ : P) :
    TreeLike (nodeLt x₀) := by
  have hirr : ∀ a : Node x₀, ¬ nodeLt x₀ a a := by
    rintro (_ | x) h
    · exact h
    · exact node_not_sub hns x h
  have hwf : WellFounded (nodeLt x₀) :=
    Subrelation.wf (fun h => rk_lt hns h) (InvImage.wf rk wellFounded_lt)
  refine ⟨{ irrefl := hirr, trans := fun _ _ _ => nodeLt_trans }, fun c => ?_⟩
  refine { trichotomous := fun a b hab hba => ?_, wf := InvImage.wf Subtype.val hwf }
  obtain ⟨a, ha⟩ := a
  obtain ⟨b, hb⟩ := b
  apply Subtype.ext
  change a = b
  rcases c with _ | z
  · exact absurd ha (by rcases a with _ | _ <;> exact id)
  rcases a with _ | x <;> rcases b with _ | y
  · rfl
  · exact absurd trivial hab
  · exact absurd trivial hba
  · by_contra hxy
    have hxy' : x ≠ y := fun e => hxy (e ▸ rfl)
    have hza : Icc z.1.1 z.1.2 ⊆ Ioo x.1.1 x.1.2 := ha
    have hzb : Icc z.1.1 z.1.2 ⊆ Ioo y.1.1 y.1.2 := hb
    have hz : z.1.1 ∈ Icc z.1.1 z.1.2 := ⟨le_rfl, (node_lt hns z).le⟩
    rcases node_cases hns hxy' with h1 | h1 | h1
    · exact hab h1
    · exact hba h1
    · exact Set.disjoint_left.1 h1 (Ioo_subset_Icc_self (hza hz)) (Ioo_subset_Icc_self (hzb hz))

/-- Pairwise disjoint open intervals of interval nodes: countably many, by the chain
condition. -/
private theorem countable_of_disjoint (hccc : LinOrderCCC P)
    {x₀ : P} {S : Set ↥(ivNodes x₀)} (U : ↥(ivNodes x₀) → P × P)
    (hU : ∀ x ∈ S, (U x).1 < (U x).2)
    (hdisj : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → Disjoint (Ioo (U x).1 (U x).2) (Ioo (U y).1 (U y).2)) :
    S.Countable := by
  have hne : ∀ x ∈ S, (Ioo (U x).1 (U x).2).Nonempty := fun x hx => nonempty_Ioo.2 (hU x hx)
  have hinj : InjOn (fun x => Ioo (U x).1 (U x).2) S := by
    intro x hx y hy he
    by_contra hxy
    obtain ⟨p, hp⟩ := hne x hx
    have he' : Ioo (U x).1 (U x).2 = Ioo (U y).1 (U y).2 := he
    exact Set.disjoint_left.1 (hdisj x hx y hy hxy) hp (he' ▸ hp)
  refine countable_of_injective_of_countable_image hinj (hccc _ ?_ ?_)
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨⟨_, _, rfl⟩, hne x hx⟩
  · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne'
    exact hdisj x hx y hy fun e => hne' (e ▸ rfl)

private theorem nodeLt_antichain (hns : ¬ IsSeparableLinOrder P) (hccc : LinOrderCCC P)
    {x₀ : P} {A : Set (Node x₀)} (hA : IsAntichain (nodeLt x₀) A) : A.Countable := by
  let S : Set ↥(ivNodes x₀) := {x | some x ∈ A}
  have hS : S.Countable := by
    refine countable_of_disjoint hccc (fun x => x.1) (fun x _ => node_lt hns x) ?_
    intro x hx y hy hxy
    have hsxy : (some x : Node x₀) ≠ some y := fun e => hxy (Option.some_injective _ e)
    rcases node_cases hns hxy with h1 | h1 | h1
    · exact absurd h1 (hA hx hy hsxy)
    · exact absurd h1 (hA hy hx hsxy.symm)
    · exact h1.mono Ioo_subset_Icc_self Ioo_subset_Icc_self
  refine ((hS.image some).insert none).mono ?_
  rintro (_ | x) ha
  · exact mem_insert _ _
  · exact mem_insert_of_mem _ ⟨x, ha, rfl⟩

private theorem nodeLt_branch (hns : ¬ IsSeparableLinOrder P) (hccc : LinOrderCCC P)
    {x₀ : P} {b : Set (Node x₀)} (hb : IsLinearSubset (nodeLt x₀) b) : b.Countable := by
  have hT := nodeLt_treeLike hns x₀
  have hwfX : WellFounded (fun y y' : ↥(ivNodes x₀) => nodeLt x₀ (some y) (some y')) :=
    InvImage.wf some (tl_wf hT)
  let B : Set ↥(ivNodes x₀) := {x | some x ∈ b}
  let above : ↥(ivNodes x₀) → Set ↥(ivNodes x₀) := fun x => {y | y ∈ B ∧ nodeLt x₀ (some x) (some y)}
  let Bn : Set ↥(ivNodes x₀) := {x | x ∈ B ∧ (above x).Nonempty}
  let Bm : Set ↥(ivNodes x₀) := {x | x ∈ B ∧ ¬ (above x).Nonempty}
  classical
  let nxt : ↥(ivNodes x₀) → ↥(ivNodes x₀) := fun x =>
    if h : (above x).Nonempty then hwfX.min _ h else x
  have hnxt : ∀ x ∈ Bn, nxt x ∈ above x ∧ ∀ y ∈ above x, ¬ nodeLt x₀ (some y) (some (nxt x)) := by
    intro x hx
    have h1 : nxt x = hwfX.min _ hx.2 := dite_eq_left hx.2
    rw [h1]
    exact ⟨hwfX.min_mem _ hx.2, fun y hy => hwfX.not_lt_min _ hy⟩
  -- the left endpoint of the next node is at most that of any node above
  have hle : ∀ x ∈ Bn, ∀ y ∈ above x, (nxt x).1.1 ≤ y.1.1 := by
    intro x hx y hy
    obtain ⟨⟨hnB, -⟩, hmin⟩ := hnxt x hx
    by_cases he : nxt x = y
    · rw [he]
    · rcases hb _ hnB _ hy.1 (fun e => he (Option.some_injective _ e)) with h1 | h1
      · exact ((show Icc y.1.1 y.1.2 ⊆ Ioo (nxt x).1.1 (nxt x).1.2 from h1)
          ⟨le_rfl, (node_lt hns y).le⟩).1.le
      · exact absurd h1 (hmin y hy)
  have hdisj : ∀ x ∈ Bn, ∀ y ∈ Bn, nodeLt x₀ (some x) (some y) →
      Disjoint (Ioo x.1.1 (nxt x).1.1) (Ioo y.1.1 (nxt y).1.1) := by
    intro x hx y hy hxy
    refine Set.disjoint_left.2 fun p hp hq => ?_
    exact lt_irrefl _ (hp.2.trans_le (hle x hx y ⟨hy.1, hxy⟩) |>.trans hq.1)
  have hBn : Bn.Countable := by
    refine countable_of_disjoint hccc (fun x => (x.1.1, (nxt x).1.1)) ?_ ?_
    · intro x hx
      have h1 := (hnxt x hx).1.2
      exact ((show Icc (nxt x).1.1 (nxt x).1.2 ⊆ Ioo x.1.1 x.1.2 from h1)
        ⟨le_rfl, (node_lt hns _).le⟩).1
    · intro x hx y hy hxy
      rcases hb _ hx.1 _ hy.1 (fun e => hxy (Option.some_injective _ e)) with h1 | h1
      · exact hdisj x hx y hy h1
      · exact (hdisj y hy x hx h1).symm
  have hBm : Bm.Subsingleton := by
    intro x hx y hy
    by_contra hxy
    rcases hb _ hx.1 _ hy.1 (fun e => hxy (Option.some_injective _ e)) with h1 | h1
    · exact hx.2 ⟨y, hy.1, h1⟩
    · exact hy.2 ⟨x, hx.1, h1⟩
  refine (((hBn.union hBm.countable).image some).insert none).mono ?_
  rintro (_ | x) ha
  · exact mem_insert _ _
  · refine mem_insert_of_mem _ ⟨x, ?_, rfl⟩
    by_cases hx : (above x).Nonempty
    · exact Or.inl ⟨ha, hx⟩
    · exact Or.inr ⟨ha, hx⟩

/-- The (⇒) direction: a Suslin line yields a Suslin tree. -/
private theorem exists_suslinTree_of_suslinLine' (hns : ¬ IsSeparableLinOrder P)
    (hccc : LinOrderCCC P) (x₀ : P) : IsSuslinTree (nodeLt x₀) := by
  have hT := nodeLt_treeLike hns x₀
  -- the root
  have hnone : treeOrderType (nodeLt x₀) none = 0 := by
    have := hT.2 none
    rw [treeOrderType_eq _ _ (hT.2 none), Ordinal.type_eq_zero_iff_isEmpty]
    exact ⟨fun y => by rcases y with ⟨_ | _, hy⟩ <;> exact hy⟩
  have hroot : level (nodeLt x₀) 0 = {none} := by
    ext a
    rcases a with _ | x
    · exact ⟨fun _ => rfl, fun _ => hnone⟩
    · refine ⟨fun h => ?_, fun h => absurd h (Option.some_ne_none x)⟩
      have h' : treeOrderType (nodeLt x₀) (some x) = 0 := h
      have := ht_lt hT (show nodeLt x₀ none (some x) from trivial)
      rw [hnone, h'] at this
      exact absurd this (lt_irrefl _)
  -- every node has countably many predecessors
  have hpred : ∀ a : Node x₀, treeOrderType (nodeLt x₀) a < omegaOneAt.{u} := by
    intro a
    have hc : (predecessors (nodeLt x₀) a).Countable := by
      rcases a with _ | x
      · refine (countable_empty (α := Node x₀)).mono ?_
        rintro (_ | _) h <;> exact h
      · have hidx : {y : ↥(ivNodes x₀) | idx y < idx x}.Countable :=
          (MapsTo.countable_of_injOn (f := idx) (t := Iio (idx x)) (fun y hy => hy)
            idx_injective.injOn (countable_Iio_of_lt (idx_spec x).1))
        refine ((hidx.image some).insert none).mono ?_
        rintro (_ | y) h
        · exact mem_insert _ _
        · exact mem_insert_of_mem _ ⟨y, idx_lt_of_nodeLt hns h, rfl⟩
    have := hT.2 a
    have : Countable {y // nodeLt x₀ y a} := hc.to_subtype
    rw [treeOrderType_eq _ _ (hT.2 a)]
    exact type_lt_omegaOneAt _
  -- the height
  have hheight : height (nodeLt x₀) = omegaOneAt.{u} := by
    have hle : height (nodeLt x₀) ≤ omegaOneAt.{u} :=
      ciSup_le' fun a => Order.add_one_le_iff.2 (hpred a)
    refine le_antisymm hle (not_lt.1 fun hlt => ?_)
    apply not_countable_Iio_omegaOneAt.{u}
    have huniv : (univ : Set (Node x₀)).Countable := by
      have hsub : (univ : Set (Node x₀)) ⊆ ⋃ β ∈ Iio (height (nodeLt x₀)), level (nodeLt x₀) β :=
        fun a _ => mem_biUnion (show treeOrderType (nodeLt x₀) a ∈ Iio (height (nodeLt x₀)) from
          ht_lt_height a) (show a ∈ level (nodeLt x₀) (treeOrderType (nodeLt x₀) a) from rfl)
      exact ((countable_Iio_of_lt hlt).biUnion fun β _ =>
        nodeLt_antichain hns hccc (level_isAntichain hT β)).mono hsub
    refine MapsTo.countable_of_injOn (f := fun α => if h : α < omegaOneAt.{u} then
      (some ⟨ivSeq x₀ α, α, h, rfl⟩ : Node x₀) else none) (mapsTo_univ _ _) ?_ huniv
    intro α hα β hβ he
    have hα' : α < omegaOneAt.{u} := hα
    have hβ' : β < omegaOneAt.{u} := hβ
    simp only [dite_eq_left hα', dite_eq_left hβ', Option.some.injEq] at he
    have he' : ivSeq x₀ α = ivSeq x₀ β := congrArg Subtype.val he
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · refine ((ivSeq_spec hns x₀ hβ').2 α h).1 ?_
      rw [he']
      exact ⟨le_rfl, (ivSeq_spec hns x₀ hβ').1.le⟩
    · refine ((ivSeq_spec hns x₀ hα').2 β h).1 ?_
      rw [← he']
      exact ⟨le_rfl, (ivSeq_spec hns x₀ hα').1.le⟩
  exact ⟨⟨hT.1, hT.2, none, hroot⟩, hheight,
    fun b hb => isCountableBranch_of_countable hT hb.1 (nodeLt_branch hns hccc hb.1),
    fun A hA => nodeLt_antichain hns hccc hA⟩

end LineToTree

/-- Halbeisen 20.2. A Suslin line exists if and only if a Suslin tree exists. -/
theorem exists_suslinLine_iff_exists_suslinTree :
    (∃ (P : Type u) (_ : LinearOrder P), IsSuslinLine P) ↔
      ∃ (T : Type u) (lt : T → T → Prop), OrderTree.IsSuslinTree lt := by
  constructor
  · rintro ⟨P, _, hd, -, -, hccc, hns⟩
    have : Nonempty P := by
      by_contra hne
      exact hns ⟨∅, countable_empty, fun a _ _ => absurd ⟨a⟩ hne⟩
    obtain ⟨x₀⟩ := this
    exact ⟨_, _, exists_suslinTree_of_suslinLine' hns hccc x₀⟩
  · rintro ⟨T, lt, hT⟩
    exact exists_suslinLine_of_suslinTree hT

end Halbeisen
