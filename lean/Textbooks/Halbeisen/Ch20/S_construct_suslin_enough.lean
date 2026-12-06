/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen 20.S.construct_suslin_enough: a Suslin line from a non-separable ccc dense unbounded order

The item is the remark that producing a Suslin line reduces to producing a linear order that is dense,
unbounded and satisfies the chain condition, but is not separable. The Lean statement is the implication
from the existence of such an order (as a type with a linear order instance, in the glossary's notions) to
the existence of a Suslin line (`Halbeisen.IsSuslinLine`). The completeness required of a Suslin line is
not assumed of the given order; the book obtains it by passing to a completion (its Lemma 20.1).

The book's clause that the order is "not separable" is `¬ Halbeisen.IsSeparableLinOrder`; the other clauses
are `DenselyOrdered`, `Halbeisen.IsUnboundedLinOrder` and `Halbeisen.LinOrderCCC`. No degenerate-case
hypothesis is added: the empty order is separable, so the hypothesis of non-separability excludes it.

The proof takes the Dedekind cuts of the given order whose two sides are both non-empty, ordered by
inclusion of lower sides. These form a complete, dense, unbounded linear order containing the given order
as a dense subset. The chain condition and non-separability pass from the given order to the cuts: an
interval of cuts contains an interval of the given order, and a countable dense set of cuts yields a
countable dense set of the given order.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

section CutCompletion

variable {P : Type u} [LinearOrder P]

/-- The Dedekind cuts of `P` with both sides non-empty. -/
private abbrev hbCutS (P : Type u) [LinearOrder P] : Type u :=
  {c : DedekindCut P // c.left.Nonempty ∧ c.right.Nonempty}

/-- The principal cut of a point, viewed as a cut of `P` with both sides non-empty. -/
private def hbCutEmb (x : P) : hbCutS P :=
  ⟨DedekindCut.principal x, ⟨⟨x, by simp⟩, ⟨x, by simp⟩⟩⟩

private theorem hbCutS_lt_iff {a b : hbCutS P} :
    a < b ↔ (a : DedekindCut P) < (b : DedekindCut P) :=
  Iff.rfl

private theorem hbCutS_le_iff {a b : hbCutS P} :
    a ≤ b ↔ (a : DedekindCut P) ≤ (b : DedekindCut P) :=
  Iff.rfl

private theorem hbCutEmb_lt_iff {x y : P} : hbCutEmb x < hbCutEmb y ↔ x < y :=
  hbCutS_lt_iff.trans DedekindCut.principal_lt_principal

/-- Between two cuts with both sides non-empty there is a principal cut. -/
private theorem hbCutEmb_between [DenselyOrdered P] {s t : hbCutS P} (h : s < t) :
    ∃ x : P, s < hbCutEmb x ∧ hbCutEmb x < t := by
  obtain ⟨u, hsu, hut⟩ := exists_between (hbCutS_lt_iff.mp h)
  obtain ⟨c, hsc, hcu⟩ := DedekindCut.lt_iff_exists.mp hsu
  exact ⟨c, hbCutS_lt_iff.mpr hsc, hbCutS_lt_iff.mpr (lt_of_le_of_lt hcu hut)⟩

private theorem hbCutS_densely [DenselyOrdered P] : DenselyOrdered (hbCutS P) :=
  ⟨fun _ _ h => by
    obtain ⟨x, h1, h2⟩ := hbCutEmb_between h
    exact ⟨hbCutEmb x, h1, h2⟩⟩

private theorem hbCutS_unbounded (hu : IsUnboundedLinOrder P) : IsUnboundedLinOrder (hbCutS P) := by
  unfold IsUnboundedLinOrder
  intro a
  constructor
  · obtain ⟨p, hp⟩ := a.2.1
    obtain ⟨q, hq⟩ := (hu p).1
    exact ⟨hbCutEmb q, hbCutS_lt_iff.mpr (DedekindCut.principal_lt_iff.mpr ⟨p, hp, hq⟩)⟩
  · obtain ⟨r, hr⟩ := a.2.2
    obtain ⟨t, hrt⟩ := (hu r).2
    exact ⟨hbCutEmb t, hbCutS_lt_iff.mpr (DedekindCut.lt_principal_iff.mpr ⟨r, hr, hrt⟩)⟩

private theorem hbCutS_complete : IsCompleteLinOrder (hbCutS P) := by
  unfold IsCompleteLinOrder
  intro T hT hBa hBb
  obtain ⟨t0, ht0⟩ := hT
  obtain ⟨u, hu⟩ := hBa
  obtain ⟨l, hl⟩ := hBb
  have hle : ∀ t ∈ T, (t : DedekindCut P) ≤ sSup (Subtype.val '' T) := fun t ht =>
    le_sSup (Set.mem_image_of_mem Subtype.val ht)
  have hge : ∀ v : hbCutS P, (∀ t ∈ T, t ≤ v) →
      sSup (Subtype.val '' T) ≤ (v : DedekindCut P) := fun v hv =>
    sSup_le (by
      rintro _ ⟨t, ht, rfl⟩
      exact hbCutS_le_iff.mp (hv t ht))
  have hle' : ∀ t ∈ T, (t : DedekindCut P) ≥ sInf (Subtype.val '' T) := fun t ht =>
    sInf_le (Set.mem_image_of_mem Subtype.val ht)
  have hge' : ∀ v : hbCutS P, (∀ t ∈ T, v ≤ t) →
      (v : DedekindCut P) ≤ sInf (Subtype.val '' T) := fun v hv =>
    le_sInf (by
      rintro _ ⟨t, ht, rfl⟩
      exact hbCutS_le_iff.mp (hv t ht))
  have hmem : (sSup (Subtype.val '' T)).left.Nonempty ∧ (sSup (Subtype.val '' T)).right.Nonempty :=
    ⟨Set.Nonempty.mono (DedekindCut.left_subset_left_iff.mpr (hle t0 ht0)) t0.2.1,
      Set.Nonempty.mono (DedekindCut.right_subset_right_iff.mpr (hge u (fun t ht => hu ht))) u.2.2⟩
  have hmem' : (sInf (Subtype.val '' T)).left.Nonempty ∧ (sInf (Subtype.val '' T)).right.Nonempty :=
    ⟨Set.Nonempty.mono (DedekindCut.left_subset_left_iff.mpr (hge' l (fun t ht => hl ht))) l.2.1,
      Set.Nonempty.mono (DedekindCut.right_subset_right_iff.mpr (hle' t0 ht0)) t0.2.2⟩
  refine ⟨⟨⟨sSup (Subtype.val '' T), hmem⟩, ?_, ?_⟩, ⟨⟨sInf (Subtype.val '' T), hmem'⟩, ?_, ?_⟩⟩
  · exact fun t ht => hbCutS_le_iff.mpr (hle t ht)
  · exact fun v hv => hbCutS_le_iff.mpr (hge v (fun t ht => hv ht))
  · exact fun t ht => hbCutS_le_iff.mpr (hle' t ht)
  · exact fun v hv => hbCutS_le_iff.mpr (hge' v (fun t ht => hv ht))

private theorem hbCutS_ccc [DenselyOrdered P] [Nonempty P] (hc : LinOrderCCC P) :
    LinOrderCCC (hbCutS P) := by
  unfold LinOrderCCC
  intro F hF hdisj
  have key : ∀ I : Set (hbCutS P), (∃ a b : hbCutS P, I = Set.Ioo a b) → I.Nonempty →
      ∃ x0 x1 : P, x0 < x1 ∧ ∀ y : P, x0 < y → y < x1 → hbCutEmb y ∈ I := by
    rintro I ⟨a, b, rfl⟩ ⟨c, hac, hcb⟩
    obtain ⟨x0, h0a, h0c⟩ := hbCutEmb_between hac
    obtain ⟨x1, h1c, h1b⟩ := hbCutEmb_between hcb
    have hx : x0 < x1 := hbCutEmb_lt_iff.mp (h0c.trans h1c)
    exact ⟨x0, x1, hx, fun y hy0 hy1 =>
      ⟨h0a.trans (hbCutEmb_lt_iff.mpr hy0), (hbCutEmb_lt_iff.mpr hy1).trans h1b⟩⟩
  choose! g0 g1 hg using key
  have hlt : ∀ I ∈ F, g0 I < g1 I := fun I hI => (hg I (hF I hI).1 (hF I hI).2).1
  have hmem : ∀ I ∈ F, ∀ y : P, g0 I < y → y < g1 I → hbCutEmb y ∈ I := fun I hI y h1 h2 =>
    (hg I (hF I hI).1 (hF I hI).2).2 y h1 h2
  have hG1 : ∀ J ∈ (fun I => Set.Ioo (g0 I) (g1 I)) '' F,
      (∃ a b : P, J = Set.Ioo a b) ∧ J.Nonempty := by
    rintro J ⟨I, hI, rfl⟩
    exact ⟨⟨_, _, rfl⟩, Set.nonempty_Ioo.mpr (hlt I hI)⟩
  have hdisjG : ((fun I => Set.Ioo (g0 I) (g1 I)) '' F).PairwiseDisjoint id := by
    rintro _ ⟨I, hI, rfl⟩ _ ⟨I', hI', rfl⟩ hne
    have hII : I ≠ I' := by
      rintro rfl
      exact hne rfl
    refine Set.disjoint_left.mpr fun y hy1 hy2 => ?_
    exact Set.disjoint_left.mp (hdisj hI hI' hII) (hmem I hI y hy1.1 hy1.2)
      (hmem I' hI' y hy2.1 hy2.2)
  have hGc := hc _ hG1 hdisjG
  have hinj : Set.InjOn (fun I => Set.Ioo (g0 I) (g1 I)) F := by
    intro I hI I' hI' heq
    by_contra hne
    obtain ⟨y, hy⟩ := Set.nonempty_Ioo.mpr (hlt I hI)
    have hy' : y ∈ Set.Ioo (g0 I') (g1 I') := by
      simp only at heq
      rw [← heq]
      exact hy
    exact Set.disjoint_left.mp (hdisj hI hI' hne) (hmem I hI y hy.1 hy.2)
      (hmem I' hI' y hy'.1 hy'.2)
  exact Set.MapsTo.countable_of_injOn (fun I hI => Set.mem_image_of_mem _ hI) hinj hGc

private theorem hbCutS_not_separable [DenselyOrdered P] [Nonempty P]
    (hns : ¬ IsSeparableLinOrder P) : ¬ IsSeparableLinOrder (hbCutS P) := by
  rintro hsep
  unfold IsSeparableLinOrder at hsep
  obtain ⟨C, hC, hCd⟩ := hsep
  have key : ∀ q : hbCutS P × hbCutS P, ∃ x : P,
      q.1 < q.2 → (q.1 < hbCutEmb x ∧ hbCutEmb x < q.2) := by
    rintro ⟨a, b⟩
    by_cases hab : a < b
    · obtain ⟨x, h1, h2⟩ := hbCutEmb_between hab
      exact ⟨x, fun _ => ⟨h1, h2⟩⟩
    · exact ⟨Classical.arbitrary P, fun h => absurd h hab⟩
  choose g hg using key
  apply hns
  unfold IsSeparableLinOrder
  refine ⟨g '' (C ×ˢ C), (hC.prod hC).image g, ?_⟩
  intro x y hxy
  obtain ⟨c, hcC, hxc, hcy⟩ := hCd (hbCutEmb x) (hbCutEmb y) (hbCutEmb_lt_iff.mpr hxy)
  obtain ⟨c1, hc1, hxc1, hc1c⟩ := hCd (hbCutEmb x) c hxc
  obtain ⟨c2, hc2, hcc2, hc2y⟩ := hCd c (hbCutEmb y) hcy
  have h12 : c1 < c2 := hc1c.trans hcc2
  obtain ⟨hl, hr⟩ := hg (c1, c2) h12
  exact ⟨g (c1, c2), ⟨(c1, c2), ⟨hc1, hc2⟩, rfl⟩,
    hbCutEmb_lt_iff.mp (hxc1.trans hl), hbCutEmb_lt_iff.mp (hr.trans hc2y)⟩

end CutCompletion

/-- Halbeisen 20.S.construct_suslin_enough. If some linearly ordered set is dense, unbounded and satisfies
the chain condition but is not separable, then a Suslin line exists. -/
theorem exists_suslinLine_of_dense_unbounded_ccc_not_separable :
    (∃ (P : Type u) (_ : LinearOrder P),
        DenselyOrdered P ∧ IsUnboundedLinOrder P ∧ LinOrderCCC P ∧ ¬ IsSeparableLinOrder P) →
      ∃ (S : Type u) (_ : LinearOrder S), IsSuslinLine S := by
  rintro ⟨P, hP, hd, hu, hc, hns⟩
  have : DenselyOrdered P := hd
  have hne : Nonempty P := by
    by_contra h
    exact hns (by
      unfold IsSeparableLinOrder
      exact ⟨∅, Set.countable_empty, fun a _ _ => (h ⟨a⟩).elim⟩)
  have : Nonempty P := hne
  refine ⟨hbCutS P, inferInstance, ?_⟩
  unfold IsSuslinLine
  exact ⟨hbCutS_densely, hbCutS_unbounded hu, hbCutS_complete, hbCutS_ccc hc,
    hbCutS_not_separable hns⟩

end Halbeisen
