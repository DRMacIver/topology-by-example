/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0809.Basic

/-!
# Separating two families of tails

The use of tails is inspired by Hernández-Gutiérrez and Szeptycki,
*Wijsman hyperspaces of non-separable metric spaces* (arXiv:1312.1705). Here a fixed set
can remain in every tail, and all ambient probes participate in the finite tests.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0809

open Set Metric Topology TopologicalSpace Function

noncomputable section


variable {X : Type} [MetricSpace X] {f : Spaced O X} {M S : Set O}

/-- A marked part S and a common part M. An extra test excludes M as a limit
whenever M is nonempty. -/
structure Split (f : Spaced O X) (M S : Set O) : Prop where
  /-- The marked part contains unboundedly many points. -/
  large : ¬S.Countable
  /-- The marked points are outside the common part. -/
  sep : Disjoint S M
  /-- The unmarked part also persists. -/
  rest : ¬(M ∪ S)ᶜ.Countable
  /-- Exclusion of the potential extra limit. -/
  guard : M = ∅ ∨ ∃ p, Disjoint (trace f p) M ∧ ¬(near f p \ S).Countable

/-- Membership in a marked tail keeps all subsequent unmarked points. -/
private def Final (M S : Set O) (A : Spot f) : Prop :=
  M ⊆ A.s ∧ Disjoint S A.s ∧
    ∀ i j, i ≤ j → i ∉ M → j ∉ S → i ∈ A.s → j ∈ A.s

private def tails (f : Spaced O X) (M S : Set O) :=
  {A : Spot f | Final M S A ∧ ¬A.s ⊆ M}

private theorem final_closed (f : Spaced O X) (M S : Set O) :
    IsClosed {A : Spot f | Final M S A} := by
  refine closed_and ?_ (closed_and ?_ ?_)
  · change IsClosed {A : Spot f | ∀ i : O, i ∈ M → i ∈ A.s}
    exact closed_all fun i ↦ closed_all fun _ ↦ closed_bit i
  · simp only [disjoint_left]
    exact closed_all fun i ↦ closed_all fun _ ↦ closed_miss i
  · exact closed_all fun _ ↦ closed_all fun _ ↦ closed_all fun _ ↦
      closed_all fun _ ↦ closed_all fun _ ↦ closed_imp (closed_miss _) (closed_bit _)

private theorem tails_closed
    (guard : M = ∅ ∨ ∃ p, Disjoint (trace f p) M ∧ ¬(near f p \ S).Countable) :
    IsClosed (tails f M S) := by
  rcases guard with rfl | ⟨p, hd, hp⟩
  · have eq : tails f ∅ S = {A : Spot f | Final ∅ S A} := by
      ext A
      exact ⟨And.left, fun h ↦ ⟨h, fun he ↦ (A.ne.mono he).ne_empty rfl⟩⟩
    rw [eq]
    exact final_closed _ _ _
  · have eq : tails f M S =
        {A : Spot f | Final M S A ∧ infDist p.x (f.pt '' A.s) ≤ p.r} := by
      ext A
      constructor
      · rintro ⟨ha, hn⟩
        obtain ⟨i, hi, hmi⟩ := not_subset.mp hn
        obtain ⟨j, hj, hji⟩ := fresh hp (OmegaOne.countable_Iio i)
        have hj' := ha.2.2 i j (not_lt.mp hji) hmi hj.2 hi
        exact ⟨ha, (infDist_le_dist_of_mem (mem_image_of_mem f.pt hj')).trans hj.1⟩
      · rintro ⟨ha, hl⟩
        obtain ⟨_, ⟨j, hj, rfl⟩, hh⟩ :=
          (infDist_lt_iff (A.ne.image f.pt)).mp (lt_of_le_of_lt hl p.gap)
        exact ⟨ha, fun sub ↦ disjoint_left.mp hd hh (sub hj)⟩
    rw [eq]
    exact closed_and (final_closed _ _ _) (isClosed_le (spot_cont _) continuous_const)

private theorem disjoint_tails (s : Split f M S) :
    Disjoint (tails f M S) (tails f M ∅) := by
  apply disjoint_left.mpr
  intro A ha hb
  obtain ⟨i, hi, him⟩ := not_subset.mp hb.2
  obtain ⟨j, hj, hji⟩ := fresh s.large (OmegaOne.countable_Iio i)
  exact disjoint_left.mp ha.1.2.1 hj (hb.1.2.2 i j (not_lt.mp hji) him (by simp) hi)

private def tail (f : Spaced O X) (M S : Set O) (h : ¬(M ∪ S)ᶜ.Countable)
    (α : O) : Spot f :=
  ⟨M ∪ (Ici α \ S), by
    obtain ⟨i, hi, hk⟩ := fresh h (OmegaOne.countable_Iio α)
    exact ⟨i, Or.inr ⟨mem_Ici.mpr (not_lt.mp hk), fun hs ↦ hi (Or.inr hs)⟩⟩⟩

private theorem in_tails (h : ¬(M ∪ S)ᶜ.Countable) (d : Disjoint S M) (α : O) :
    tail f M S h α ∈ tails f M S := by
  obtain ⟨i, hi, hk⟩ := fresh h (OmegaOne.countable_Iio α)
  refine ⟨⟨subset_union_left, disjoint_union_right.mpr ⟨d, disjoint_sdiff_right⟩, ?_⟩, ?_⟩
  · intro j k hjk hj hk hj'
    exact Or.inr ⟨le_trans (hj'.resolve_left hj).1 hjk, hk⟩
  · exact fun sub ↦ hi (Or.inl (sub (Or.inr ⟨mem_Ici.mpr (not_lt.mp hk), fun hs ↦ hi (Or.inr hs)⟩)))

private theorem outside_countable {h : ¬(M ∪ S)ᶜ.Countable} {α : O} {p : Probe X}
    (hd : Disjoint (trace f p) (tail f M S h α).s) : (trace f p \ S).Countable := by
  apply Countable.mono _ (OmegaOne.countable_Iio α)
  intro i hi
  change i < α
  exact lt_of_not_ge fun he ↦ disjoint_left.mp hd hi.1 (Or.inr ⟨he, hi.2⟩)

/-- One probe captures an uncountable part of the marking with only countably many
outside exceptions. -/
@[expose] def LargeProbe (f : Spaced O X) (M S : Set O) : Prop :=
  ∃ p, Disjoint (trace f p) M ∧ (trace f p \ S).Countable ∧ ¬(near f p).Countable

/-- Small traces which occur together in finite lists detect any earlier positive test.
The set of exceptions for a positive witness is countable. -/
private def Lists (f : Spaced O X) (M : Set O) : Prop :=
  ∃ T : O → Finset (Probe X),
    (∀ β, ∀ p ∈ T β, Disjoint (trace f p) M ∧ (trace f p).Countable) ∧
    ∀ N : Set O, N.Countable → ∃ F E : Set O, F.Finite ∧ Disjoint F N ∧ E.Countable ∧
      ∀ β ∉ E, ∃ p ∈ T β, ∃ i ∈ F, i ∈ near f p

private theorem get_lists (hn : WNormal X) (s : Split f M S)
    (hl : ¬LargeProbe f M S) : Lists f M := by
  classical
  have inst := normal_spots f hn
  have guard : M = ∅ ∨ ∃ p, Disjoint (trace f p) M ∧ ¬(near f p \ ∅).Countable := by
    rcases s.guard with h | ⟨p, d, hp⟩
    · exact Or.inl h
    · exact Or.inr ⟨p, d, fun hc ↦ hp (Countable.mono sdiff_subset (by simpa using hc))⟩
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := normal_separation (tails_closed s.guard)
    (tails_closed guard) (disjoint_tails s)
  have rest : ¬(M ∪ (∅ : Set O))ᶜ.Countable :=
    fun hc ↦ s.rest (Countable.mono (compl_subset_compl.mpr
      (union_subset_union_right M (empty_subset _))) hc)
  let B := tail f M ∅ rest
  let t (β : O) := (getTests hv (hb (in_tails rest (by simp) β))).some
  refine ⟨fun β ↦ (t β).T, ?_, ?_⟩
  · intro β p hp
    exact ⟨((t β).avoid hp).mono_right subset_union_left,
      by simpa using outside_countable ((t β).avoid hp)⟩
  intro N hN
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hN
  obtain ⟨α, hα⟩ := exists_gt γ
  let A := tail f M S s.rest α
  obtain ⟨u⟩ := getTests hu (ha (in_tails s.rest s.sep α))
  have small (p) (hp : p ∈ u.T) : (near f p).Countable := by
    by_contra h
    exact hl ⟨p, (u.avoid hp).mono_right subset_union_left, outside_countable (u.avoid hp), h⟩
  let W := ⋃ p ∈ (u.T : Set (Probe X)), near f p
  have hw : W.Countable := u.T.countable_toSet.biUnion small
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable hw
  refine ⟨u.F \ M, Iic δ, u.fin.subset sdiff_subset, ?_, OmegaOne.countable_Iic _, ?_⟩
  · apply disjoint_left.mpr
    intro i hi
    have hia := ((u.sub hi.1).resolve_left hi.2).1
    exact fun h ↦ (hα.trans_le hia).not_ge (hγ h)
  intro β hβ
  let C : Spot f := ⟨(B β).s ∪ u.F, (B β).ne.mono subset_union_left⟩
  have hc : C ∈ U := by
    refine u.capture C subset_union_right (fun p hp ↦ disjoint_left.mpr ?_)
    intro i hi hj
    have miss := disjoint_left.mp (u.avoid hp) (near_sub _ _ hi)
    rcases hj with (h | h) | h
    · exact miss (Or.inl h)
    · exact hβ (h.1.trans (hδ (mem_biUnion hp hi)))
    · exact miss (u.sub h)
  by_contra! h
  refine disjoint_left.mp hd hc ((t β).capture C
    ((t β).sub.trans subset_union_left) (fun p hp ↦ disjoint_left.mpr ?_))
  intro i hi hj
  have miss := disjoint_left.mp ((t β).avoid hp) (near_sub _ _ hi)
  exact hj.elim miss fun h' ↦ h p hp i ⟨h', fun hm ↦ miss (Or.inl hm)⟩ hi

/-- If there is no large probe, a single probe with countable outer trace sees an
infinite set of points. Among them we can insist on avoiding any countable list
of exceptional points and any pointwise countable forbidden relation. -/
theorem tails_test (hn : WNormal X) (s : Split f M S) (hl : ¬LargeProbe f M S)
    (N : Set O) (hN : N.Countable) (bad : O → Set O) (hb : ∀ i, (bad i).Countable) :
    ∃ p, Disjoint (trace f p) M ∧ (trace f p).Countable ∧ (near f p).Infinite ∧
      ∃ i ∈ near f p, i ∉ N ∧ ∃ j ∈ near f p, j ∉ bad i := by
  classical
  obtain ⟨T, ht, hx⟩ := get_lists hn s hl
  let J := {z : Set O × Set O // z.1.Finite ∧ z.2.Countable}
  let forbidden (z : J) := ⋃ i ∈ z.val.1, insert i (bad i)
  have small (z : J) : (forbidden z).Countable :=
    z.property.1.countable.biUnion fun i _ ↦ (hb i).insert _
  let P (_ : O) (D : Set O) (z : J) :=
    Disjoint z.val.1 (N ∪ D) ∧
      ∀ β ∉ z.val.2, ∃ p ∈ T β, ∃ i ∈ z.val.1, i ∈ near f p
  have step (i D) (hd : D.Countable) : ∃ z, P i D z := by
    obtain ⟨F, E, h, k, l, m⟩ := hx (N ∪ D) (hN.union hd)
    exact ⟨⟨(F, E), h, l⟩, k, m⟩
  obtain ⟨g, hg⟩ := select forbidden small P step
  let a := Infinite.natEmbedding O
  have hc : (⋃ n, (g (a n)).val.2).Countable :=
    countable_iUnion fun n ↦ (g (a n)).property.2
  obtain ⟨β, _, hβ⟩ := fresh not_countable_univ hc
  choose p hp y hy hy' using fun n ↦
    (hg (a n)).2 β (fun h ↦ hβ (mem_iUnion.mpr ⟨n, h⟩))
  have away {m n : ℕ} (h : a m < a n) : y n ∉ insert (y m) (bad (y m)) :=
    fun h' ↦ disjoint_left.mp (hg (a n)).1 (hy n)
      (Or.inr (mem_iUnion.mpr ⟨a m, mem_iUnion.mpr ⟨h, mem_biUnion (hy m) h'⟩⟩))
  have yi : Injective y := by
    intro m n he
    rcases lt_trichotomy (a m) (a n) with h | h | h
    · exact (away h (Or.inl he.symm)).elim
    · exact a.injective h
    · exact (away h (Or.inl he)).elim
  obtain ⟨q, hq, hi⟩ : ∃ q ∈ T β, {n | p n = q}.Infinite := by
    by_contra! hf
    apply infinite_univ (α := ℕ)
    apply ((T β).finite_toSet.biUnion (t := fun q ↦ {n | p n = q}) hf).subset
    exact fun n _ ↦ mem_biUnion (hp n) rfl
  have sub : y '' {n | p n = q} ⊆ near f q := by
    rintro _ ⟨n, hn, rfl⟩
    exact (show p n = q from hn) ▸ hy' n
  refine ⟨q, (ht _ _ hq).1, (ht _ _ hq).2, (hi.image yi.injOn).mono sub, ?_⟩
  obtain ⟨m, hm, n, hn', hne⟩ := hi.nontrivial
  have pair (j k : ℕ) (hj : p j = q) (hk : p k = q) (h : a j < a k) :
      ∃ i ∈ near f q, i ∉ N ∧ ∃ l ∈ near f q, l ∉ bad i :=
    ⟨y j, hj ▸ hy' j, fun h' ↦ disjoint_left.mp (hg (a j)).1 (hy j) (Or.inl h'),
      y k, hk ▸ hy' k, fun h' ↦ away h (Or.inr h')⟩
  exact (lt_or_gt_of_ne (a.injective.ne hne)).elim (pair m n hm hn') (pair n m hn' hm)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0809
