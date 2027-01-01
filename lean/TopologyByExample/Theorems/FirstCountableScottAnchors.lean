/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FirstCountableScottPieces
public import TopologyByExample.Theorems.ScottBranching
import TopologyByExample.Theorems.SparseTwin051

/-!
# Refinements that preserve a common lower bound

Let a point of a compact piece be above a point `d` of an earlier
open set. We would like to refine the piece in any neighbourhood of
the point while retaining compatibility with `d`. A strong anchor
makes this possible even if an arbitrary further refinement intervenes.

For each level of the earlier compact exhaustion we can separately
restrict to points satisfying the required condition. Otherwise
successive failures give a sequence contrary to the Scott lower
bound lemma. To meet all the conditions at once, use the branching
lemma and first countability.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open TopologyByExample.ScottBranching TopologyByExample.ScottDenseLower

namespace TopologyByExample.FirstCountableScott

/-- Decreasing open neighbourhood bases. -/
structure Bases (X : Type*) [TopologicalSpace X] where
  /-- The basic open neighbourhoods of each point. -/
  nbhd : X → ℕ → Set X
  isOpen : ∀ x n, IsOpen (nbhd x n)
  mem : ∀ x n, x ∈ nbhd x n
  anti : ∀ x, Antitone (nbhd x)
  small : ∀ x U, IsOpen U → x ∈ U → ∃ n, nbhd x n ⊆ U

variable {X : Type*} [TopologicalSpace X] {W V : Window X}

namespace Bases

/-- First countability supplies the neighbourhood bases. -/
theorem exists_bases [FirstCountableTopology X] : Nonempty (Bases X) := by
  obtain ⟨B, ho, hm, ha, hb⟩ :=
    FirstCountableWellFilteredSober.exists_open_antitone_basis (X := X)
  exact ⟨⟨B, ho, hm, ha, fun x _ hu hx ↦ hb x _ (hu.mem_nhds hx)⟩⟩

/-- A sufficiently small neighbourhood of the upper point is inside
the indicated neighbourhood of the lower point. -/
theorem fit (B : Bases X) {x y : X} (h : SpecLE x y) (i : ℕ) :
    ∃ n ≥ i, B.nbhd y n ⊆ B.nbhd x i := by
  obtain ⟨n, hn⟩ := B.small y _ (B.isOpen x i)
    (specLE_iff_forall_isOpen.mp h _ (B.isOpen x i) (B.mem x i))
  exact ⟨max i n, le_max_left _ _, (B.anti _ (le_max_right _ _)).trans hn⟩

/-- The bases detect the specialization order. -/
theorem spec (B : Bases X) {x y : X} (h : ∀ i, y ∈ B.nbhd x i) : SpecLE x y := by
  refine specLE_iff_forall_isOpen.mpr fun U hu hx ↦ ?_
  obtain ⟨i, hi⟩ := B.small x _ hu hx
  exact hi (h i)

end Bases

/-- Points having a common predecessor with `d` in `S`. -/
@[expose] def compatible (S : Set X) (d : X) : Set X :=
  {x | ∃ c ∈ S, SpecLE c d ∧ SpecLE c x}

/-- The next anchor may be unrestricted, or required to share a
predecessor in the earlier window with a specified point below `x`. -/
@[expose] def Request (V : Window X) (x : X) (D : Set X) : Prop :=
  D = univ ∨ ∃ d ∈ V.region, SpecLE d x ∧ D = compatible V.region d

namespace Piece

variable {p q : Piece W}

/-- Even after restricting the piece further, some point satisfies
the requirement. -/
@[expose] def Persists (p : Piece W) (D : Set X) : Prop :=
  ∀ q : Piece W, q.Refines p → (q.carrier ∩ D).Nonempty

/-- If an earlier point `d` in level `n` lies below `x`, we can refine
inside any neighbourhood of `x` so that compatibility with `d` in level
`n + 1` persists. -/
@[expose] def GoodAt (p : Piece W) (V : Window X) (n : ℕ) (x : X) : Prop :=
  ∀ d ∈ V.level n, SpecLE d x → ∀ U : Set X, IsOpen U → x ∈ U →
    ∃ q : Piece W, q.Refines p ∧ q.carrier ⊆ U ∧
      q.Persists (compatible (V.level (n + 1)) d)

/-- An anchor satisfying the compatibility condition on every level. -/
@[expose] def Strong (p : Piece W) (V : Window X) (x : X) : Prop :=
  p.Anchor x ∧ ∀ n, p.GoodAt V n x

variable [ScottTopologySpace X]

/-- Successive failed choices would produce a sequence of points in
one compact level with no two sharing a lower bound in the next. -/
private theorem refine_level (hqp : q.Refines p) (V : Window X) (n : ℕ) :
    ∃ r : Piece W, r.Refines q ∧ ∀ x ∈ r.carrier, p.GoodAt V n x := by
  by_contra! h
  let T := {r : Piece W // r.Refines q}
  have step (r : T) : ∃ (a d : X) (s : T), a ∈ r.val.carrier ∧ d ∈ V.level n ∧
      SpecLE d a ∧ s.val.Refines r.val ∧
      ∀ y ∈ s.val.carrier, y ∉ compatible (V.level (n + 1)) d := by
    obtain ⟨r', hr', ha'⟩ := r.val.refine_to_anchors
    obtain ⟨a, ha, hbad⟩ := h r' (hr'.trans r.property)
    have hanc := ha' a ha
    unfold GoodAt Persists at hbad
    push Not at hbad
    obtain ⟨d, hd, hda, U, hu, hau, hh⟩ := hbad
    obtain ⟨s, hs, hsu⟩ := hanc.2 U hu hau
    obtain ⟨t, ht, hmiss⟩ := hh s (hs.trans (r.property.trans hqp)) hsu
    refine ⟨a, d, ⟨t, ht.trans (hs.trans r.property)⟩, hanc.1, hd, hda, ht.trans hs,
      fun y hy hy' ↦ ?_⟩
    exact hmiss.subset (show y ∈ t.carrier ∩ compatible (V.level (n + 1)) d from ⟨hy, hy'⟩)
  choose a d s ha hd hda hs hmiss using step
  let r : ℕ → T := Nat.rec ⟨q, Refines.refl _⟩ fun _ ↦ s
  have hm : Antitone (fun i ↦ (r i).val.carrier) :=
    antitone_nat_of_succ_le fun i ↦ (hs (r i)).subset
  obtain ⟨c, hc, hfreq⟩ := CoherentScott.exists_lower_bound isOpen_interior
    (compact_wayBelow (V.compact n) (V.inside n)) (d ∘ r) fun i ↦ hd (r i)
  obtain ⟨i, _, hi⟩ := hfreq 0
  obtain ⟨j, hj, hj'⟩ := hfreq (i + 1)
  exact hmiss (r i) _ (hm hj (ha (r j)))
    ⟨c, interior_subset hc, hi, hj'.trans (hda (r j))⟩

private theorem refine_levels (hqp : q.Refines p) (V : Window X) (n : ℕ) :
    ∃ r : Piece W, r.Refines q ∧ ∀ x ∈ r.carrier, ∀ m ≤ n, p.GoodAt V m x := by
  induction n with
  | zero =>
    obtain ⟨r, hr, h⟩ := refine_level hqp V 0
    exact ⟨r, hr, fun x hx m hm ↦ (Nat.eq_zero_of_le_zero hm).symm ▸ h x hx⟩
  | succ n ih =>
    obtain ⟨r, hr, h⟩ := ih
    obtain ⟨t, ht, hh⟩ := refine_level (hr.trans hqp) V (n + 1)
    refine ⟨t, ht.trans hr, fun x hx m hm ↦ ?_⟩
    rcases hm.eq_or_lt with rfl | hlt
    · exact hh x hx
    exact h x (ht.subset hx) m (Nat.le_of_lt_succ hlt)

variable [LocallyCompactSpace X]

/-- Whenever a common predecessor in a compact set persists, we can
choose a strong anchor with a common predecessor in the surrounding
open set. Use anchors as centres and their predecessors as labels. -/
private theorem select_strong (B : Bases X) (V : Window X) {K U : Set X} {d : X}
    (hk : IsCompact K) (hu : IsOpen U) (hku : K ⊆ U)
    (h : p.Persists (compatible K d)) :
    ∃ x ∈ compatible U d, p.Strong V x := by
  let T := {r : Piece W // r.Refines p}
  have labels (r : T) :
      ∃ a, r.val.Anchor a ∧ ∃ y ∈ K, SpecLE y d ∧ SpecLE y a := by
    obtain ⟨q, hq, ha⟩ := r.val.refine_to_anchors
    obtain ⟨a, ha', hy⟩ := h q (hq.trans r.property)
    exact ⟨a, ha a ha', hy⟩
  choose a ha y hy hyd hya using labels
  let N (r : T) (n : ℕ) := {s : T | s.val.Refines r.val ∧
    s.val.carrier ⊆ B.nbhd (a r) n ∧
    ∀ x ∈ s.val.carrier, p.Anchor x ∧ ∀ m ≤ n, p.GoodAt V m x}
  have hne (r n) : (N r n).Nonempty := by
    obtain ⟨q, hq, hs⟩ := (ha r).2 _ (B.isOpen (a r) n) (B.mem _ _)
    obtain ⟨q', hq', hanc⟩ := q.refine_to_anchors
    have hqp := hq.trans r.property
    obtain ⟨s, hs', hg⟩ := refine_levels (hq'.trans hqp) V n
    exact ⟨⟨s, hs'.trans (hq'.trans hqp)⟩, hs'.trans (hq'.trans hq),
      (hs'.trans hq').subset.trans hs,
      fun x hx ↦ ⟨(hanc x (hs'.subset hx)).mono hqp, hg x hx⟩⟩
  let R : System T :=
    { next := N
      inhabited := hne
      anti := fun r m n hmn s hs ↦ ⟨hs.1, hs.2.1.trans (B.anti _ hmn), fun x hx ↦
        ⟨(hs.2.2 x hx).1, fun i hi ↦ (hs.2.2 x hx).2 i (hi.trans hmn)⟩⟩
      refine := fun r n s hs ↦ ⟨n, fun t ht ↦ ⟨ht.1.trans hs.1,
        ht.1.subset.trans hs.2.1, ht.2.2⟩⟩ }
  obtain ⟨c, hc, A, _, hn, _, hle, hnext⟩ :=
    select_countable R y hk hy hu hku ⟨p, Refines.refl p⟩ 0
  have step (i : ℕ) (r : A) : ∃ s : A, s.val.val.Refines r.val.val ∧
      s.val.val.carrier ⊆ B.nbhd c i ∧
      ∀ x ∈ s.val.val.carrier, p.Anchor x ∧ p.GoodAt V i x := by
    obtain ⟨n, hi, hsub⟩ := B.fit ((hle _ r.property).trans (hya _)) i
    obtain ⟨s, hs, hs'⟩ := hnext _ r.property n
    exact ⟨⟨s, hs'⟩, hs.1, hs.2.1.trans hsub,
      fun x hx ↦ ⟨(hs.2.2 x hx).1, (hs.2.2 x hx).2 i hi⟩⟩
  choose f hf hsub hg using step
  let r : ℕ → A := Nat.rec ⟨hn.some, hn.some_mem⟩ f
  let S (i : ℕ) := (r i).val.val.carrier
  obtain ⟨x, hx⟩ := Restricts.intersection S (r 0).val.val.compact
    (fun i ↦ (r i).val.val.nonempty) fun i ↦ (hf i (r i)).closed
  have good (i : ℕ) := hg i (r i) x (hx (i + 1))
  exact ⟨x, ⟨c, hc, (hle _ hn.some_mem).trans (hyd _),
    B.spec fun i ↦ hsub i (r i) (hx (i + 1))⟩, (good 0).1, fun i ↦ (good i).2⟩

/-- A strong anchor exists in every piece. With no earlier requirement
the labels can be the anchors themselves. -/
theorem exists_strong (p : Piece W) (B : Bases X) (V : Window X) :
    ∃ x, p.Strong V x := by
  have h : p.Persists (compatible p.carrier p.bound) := by
    intro q hq
    obtain ⟨x, hx⟩ := q.nonempty
    exact ⟨x, hx, x, hq.subset hx, p.below x (hq.subset hx), specLE_refl _⟩
  obtain ⟨x, _, hx⟩ := select_strong B V p.compact isOpen_univ (subset_univ _) h
  exact ⟨x, hx⟩

/-- Refine in the indicated neighbourhood. Even after an arbitrary
further refinement, a strong anchor meeting the request can be chosen. -/
theorem Strong.prepare {x : X} (hx : p.Strong V x) (B : Bases X)
    {D U : Set X} (hd : Request V x D) (hu : IsOpen U) (hxu : x ∈ U) :
    ∃ q : Piece W, q.Refines p ∧ q.carrier ⊆ U ∧
      ∀ r : Piece W, r.Refines q → ∃ y ∈ D, r.Strong V y := by
  rcases hd with rfl | ⟨d, hd, hdx, rfl⟩
  · obtain ⟨q, hq, hs⟩ := hx.1.2 U hu hxu
    refine ⟨q, hq, hs, fun r _ ↦ ?_⟩
    obtain ⟨y, hy⟩ := r.exists_strong B V
    exact ⟨y, mem_univ _, hy⟩
  obtain ⟨n, hn⟩ := V.exhausts d hd
  obtain ⟨q, hq, hs, hp⟩ := hx.2 n d hn hdx U hu hxu
  exact ⟨q, hq, hs, fun r hr ↦ select_strong B V (V.compact (n + 1)) V.isOpen
    (V.sub _) (fun s hs ↦ hp s (hs.trans hr))⟩

end Piece

end TopologyByExample.FirstCountableScott
