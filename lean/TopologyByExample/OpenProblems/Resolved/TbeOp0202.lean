/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Axioms.Independence.BinarySouslinTree
import TopologyByExample.OpenProblems.Resolved.GeneralAndOrdered
import TopologyByExample.Spaces.SouslinDowker.Tree
import all TopologyByExample.OpenProblems.Resolved.NonproperIntersection
import Mathlib.Order.Filter.Cocardinal

/-!
# Two ccc ideal forcings with a nonproper product

Given a binary Souslin tree, code a branch and a specializing relation by two
separate almost disjoint codings. We interpret Borel tests on those codes by
meeting countably many dense families. In the product, each natural number can
name at most one node of the branch, but arbitrarily high nodes get named.

The closure argument uses the hull lemma from NonproperIntersection, written by Codex
(OpenAI's AI model) under the direction of David R. MacIver. The coding of countable
predense sets follows the proof for vertical sections in TbeOp0769.
This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Function TopologyByExample.IdealForcing TopologyByExample.SouslinDowker
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0202

noncomputable section

private abbrev X := ℕ → Bool

private structure Graph (L : Type) where
  legal : Finset L → Prop
  empty : legal ∅
  code : L → Set ℕ
  inf : ∀ l, (code l).Infinite
  ad : ∀ a b, a ≠ b → (code a ∩ code b).Finite

variable {L : Type} (H : Graph L)

private structure C where
  stem : Finset ℕ
  labels : Finset L
  valid : H.legal labels

private instance : Nonempty (C H) := ⟨⟨∅, ∅, H.empty⟩⟩

private instance : Preorder (C H) where
  le p q := q.stem ⊆ p.stem ∧ q.labels ⊆ p.labels ∧
    ∀ n ∈ p.stem, n ∉ q.stem → ∀ l ∈ q.labels, n ∉ H.code l
  le_refl _ := ⟨Finset.Subset.refl _, Finset.Subset.refl _, fun _ h hn ↦ (hn h).elim⟩
  le_trans p q r h k := by
    refine ⟨k.1.trans h.1, k.2.1.trans h.2.1, ?_⟩
    intro n hn hnr l hl
    by_cases hq : n ∈ q.stem
    · exact k.2.2 n hq hnr l hl
    exact h.2.2 n hn hq l (k.2.1 hl)

private def req (D : Set (C H)) : Prop := ∀ p, ∃ q ∈ D, q ≤ p

private def hit (G D : Set (C H)) : Prop := ∃ p ∈ G, p ∈ D

-- A countable family of dense requirements suffices for each Borel assertion.
private def gen : Filter (Set (C H)) :=
  Filter.countableGenerate {s | ∃ D, req H D ∧ s = {G | hit H G D}}

private instance : CountableInterFilter (gen H) := by unfold gen; infer_instance

private theorem meet {D : Set (C H)} (hD : req H D) :
    ∀ᶠ G in gen H, hit H G D :=
  Filter.CountableGenerateSets.basic ⟨D, hD, rfl⟩

private def run (G : Set (C H)) : Prop :=
  DirectedOn (· ≥ ·) G ∧ ∀ p ∈ G, ∀ q, p ≤ q → q ∈ G

-- Countably many requirements can always be met below a prescribed condition.
private theorem realize (p : C H) {A : Set (C H) → Prop} (ha : ∀ᶠ G in gen H, A G) :
    ∃ G, p ∈ G ∧ run H G ∧ A G := by
  obtain ⟨S, hs, hc, h⟩ := Filter.mem_countableGenerate_iff.mp ha
  have hu : insert univ S ⊆ {s | ∃ D, req H D ∧ s = {G | hit H G D}} ∪ {univ} :=
    insert_subset (Or.inr rfl) (hs.trans subset_union_left)
  obtain ⟨f, hf⟩ := (hc.insert univ).exists_eq_range (insert_nonempty _ _)
  have step (n : ℕ) (q : C H) : ∃ r ≤ q, ∀ G : Set (C H), r ∈ G → G ∈ f n := by
    rcases hu (hf.symm ▸ mem_range_self n : f n ∈ insert univ S) with ⟨D, hd, he⟩ | he
    · obtain ⟨r, hr, hrq⟩ := hd q
      exact ⟨r, hrq, fun _ hm ↦ he.symm ▸ show hit H _ D from ⟨r, hm, hr⟩⟩
    · rw [show f n = univ from he]
      exact ⟨q, le_rfl, fun _ _ ↦ trivial⟩
  choose g hg hg' using step
  let z : ℕ → C H := Nat.rec p g
  have hz : Antitone z := antitone_nat_of_succ_le fun n ↦ hg n (z n)
  let G := {q | ∃ n, z n ≤ q}
  refine ⟨G, ⟨0, le_rfl⟩, ⟨?_, ?_⟩, h ?_⟩
  · rintro _ ⟨n, hn⟩ _ ⟨m, hm⟩
    exact ⟨z (max n m), ⟨_, le_rfl⟩, (hz (le_max_left _ _)).trans hn,
      (hz (le_max_right _ _)).trans hm⟩
  · rintro _ ⟨n, hn⟩ _ hq
    exact ⟨n, hn.trans hq⟩
  intro s hs'
  obtain ⟨n, rfl⟩ := (show s ∈ range f from hf ▸ mem_insert_of_mem _ hs')
  exact hg' n (z n) _ ⟨n + 1, le_refl (z (n + 1))⟩

private def out (G : Set (C H)) : X := by
  classical
  exact fun n ↦ decide (∃ p ∈ G, n ∈ p.stem)

-- Membership in a readable set is witnessed by one condition on a generic run.
private def readable (A : Set X) : Prop :=
  ∃ D : Set (C H), ∀ᶠ G in gen H, run H G → (out H G ∈ A ↔ hit H G D)


private theorem read_compl {A : Set X} (ha : readable H A) : readable H Aᶜ := by
  obtain ⟨D, hd⟩ := ha
  let E := {p : C H | ∀ q ∈ D, ¬ ∃ r, r ≤ p ∧ r ≤ q}
  have hde : req H ({p | ∃ q ∈ D, p ≤ q} ∪ E) := by
    intro p
    by_cases h : p ∈ E
    · exact ⟨p, Or.inr h, le_rfl⟩
    simp only [E, mem_ofPred_eq, not_forall, not_not] at h
    obtain ⟨q, hq, r, hr, hr'⟩ := h
    exact ⟨r, Or.inl ⟨q, hq, hr'⟩, hr⟩
  refine ⟨E, ?_⟩
  filter_upwards [hd, meet H hde] with G he hm hr
  rw [mem_compl_iff, he hr]
  constructor
  · intro hn
    obtain ⟨p, hp, hpd | hpe⟩ := hm
    · obtain ⟨q, hq, hl⟩ := hpd
      exact (hn ⟨q, hr.2 p hp q hl, hq⟩).elim
    exact ⟨p, hp, hpe⟩
  rintro ⟨p, hp, hpe⟩ ⟨q, hq, hqd⟩
  obtain ⟨r, _, h1, h2⟩ := hr.1 p hp q hq
  exact hpe q hqd ⟨r, h1, h2⟩

private def small : Set (Set X) :=
  {A | ∃ B, IsBorelSet B ∧ A ⊆ B ∧ ∀ᶠ G in gen H, run H G → out H G ∉ B}

private theorem avoids {A : Set X} (ha : A ∈ small H) :
    ∀ᶠ G in gen H, run H G → out H G ∉ A := by
  obtain ⟨_, _, hs, h⟩ := ha
  exact h.mono fun _ hx hg hy ↦ hx hg (hs hy)

private theorem ideal : IsBorelSigmaIdeal (small H) := by
  refine ⟨⟨⟨∅, fun _ ho _ _ ↦ ho _ isOpen_empty, Subset.rfl,
    Eventually.of_forall fun _ _ ↦ id⟩, ?_, ?_, ?_⟩, ?_⟩
  · intro h
    obtain ⟨_, _, hg, he⟩ := realize H (Classical.arbitrary _) (avoids H h)
    exact he hg trivial
  · rintro A B ⟨D, hd, hs, h⟩ hab
    exact ⟨D, hd, hab.trans hs, h⟩
  · intro f hf
    choose B hb hs ha using hf
    refine ⟨⋃ n, B n, fun S ho hc hu ↦ hu B fun n ↦ hb n S ho hc hu,
      iUnion_mono hs, ?_⟩
    filter_upwards [eventually_countable_forall.mpr ha] with G hG hr h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact hG n hr hn
  · rintro A ⟨B, hb, hs, h⟩
    exact ⟨B, hb, ⟨B, hb, Subset.rfl, h⟩, hs⟩


private abbrev sigma : MeasurableSpace X :=
    { MeasurableSet' := readable H
      measurableSet_empty := ⟨∅, Eventually.of_forall fun _ _ ↦
        ⟨fun h ↦ h.elim, fun ⟨_, _, h⟩ ↦ h⟩⟩
      measurableSet_compl := fun _ ↦ read_compl H
      measurableSet_iUnion := by
        intro f hf
        choose D hd using hf
        refine ⟨⋃ n, D n, ?_⟩
        filter_upwards [eventually_countable_forall.mpr hd] with G hg hr
        constructor
        · intro h
          obtain ⟨n, hn⟩ := mem_iUnion.mp h
          obtain ⟨p, hp, hm⟩ := (hg n hr).mp hn
          exact ⟨p, hp, mem_iUnion.mpr ⟨n, hm⟩⟩
        rintro ⟨p, hp, hm⟩
        obtain ⟨n, hn⟩ := mem_iUnion.mp hm
        exact mem_iUnion.mpr ⟨n, (hg n hr).mpr ⟨p, hp, hn⟩⟩ }
private theorem readable_borel {A : Set X} (ha : IsBorelSet A) : readable H A := by
  classical
  have hid : @Measurable X X (sigma H) inferInstance id := by
    refine @Measurable.of_eval X ℕ (fun _ ↦ Bool) (sigma H) _ id ?_
    intro n
    refine @measurable_to_countable' Bool X _ _ (sigma H) _ ?_
    have ht : readable H {x | x n = true} := by
      refine ⟨{p | n ∈ p.stem}, Eventually.of_forall fun G _ ↦ ?_⟩
      change out H G n = true ↔ ∃ p ∈ G, n ∈ p.stem
      exact decide_eq_true_iff
    rintro (_ | _)
    · change readable H {x | x n = false}
      simpa only [Set.compl_ofPred, Bool.not_eq_true] using read_compl H ht
    exact ht
  exact hid (borel_iff.mp ha)

private abbrev P := IdealPoset X (small H)

private def supports (p : C H) (A : Set X) : Prop :=
  ∀ᶠ G in gen H, run H G → p ∈ G → out H G ∈ A

private theorem supports_pos {p : C H} {A : Set X} (h : supports H p A) : A ∉ small H := by
  intro hn
  obtain ⟨G, hp, hr, hm, ha⟩ := realize H p (h.and (avoids H hn))
  exact ha hr (hm hr hp)

private theorem support (A : P H) : ∃ p, supports H p A.val := by
  obtain ⟨D, hd⟩ := readable_borel H A.property.1
  obtain ⟨p, hp⟩ : D.Nonempty := by
    by_contra h
    exact A.property.2 ⟨_, A.property.1, Subset.rfl, hd.mono fun _ he hr ha ↦
      h (let ⟨q, _, hq⟩ := (he hr).mp ha; ⟨q, hq⟩)⟩
  exact ⟨p, hd.mono fun _ he hr hm ↦ (he hr).mpr ⟨_, hm, hp⟩⟩

private theorem le_sub {A B : P H} (hs : A.val ⊆ B.val) : IdealLe A B := by
  change A.val \ B.val ∈ small H
  rw [sdiff_eq_empty.mpr hs]
  exact (ideal H).1.1

private theorem trans_le {A B D : P H} (hab : IdealLe A B) (hbd : IdealLe B D) :
    IdealLe A D := by
  refine ⟨_, borel_iff.mpr ((borel_iff.mp A.property.1).diff (borel_iff.mp D.property.1)),
    Subset.rfl, ?_⟩
  filter_upwards [avoids H hab, avoids H hbd] with G h h' hr ha
  exact h hr ⟨ha.1, fun hb ↦ h' hr ⟨hb, ha.2⟩⟩


-- The real records a label by meeting its almost disjoint code only finitely often.
private def test (l : L) : Set X :=
  ⋃ N : ℕ, ⋂ n : ℕ, ⋂ (_ : N ≤ n), ⋂ (_ : n ∈ H.code l), {x | x n ≠ true}

private theorem test_borel (l : L) : IsBorelSet (test H l) := by
  refine borel_iff.mpr (MeasurableSet.iUnion fun N ↦ MeasurableSet.iInter fun n ↦
    MeasurableSet.iInter fun _ ↦ MeasurableSet.iInter fun _ ↦ ?_)
  exact ((measurableSet_singleton true).preimage (measurable_pi_apply n)).compl

private theorem test_read (l : L) : ∀ᶠ G in gen H, run H G →
    (out H G ∈ test H l ↔ ∃ p ∈ G, l ∈ p.labels) := by
  classical
  let D (N : ℕ) := {p : C H | l ∈ p.labels ∨ ∃ n ∈ p.stem, N ≤ n ∧ n ∈ H.code l}
  have hd (N) : req H (D N) := by
    intro p
    by_cases hl : l ∈ p.labels
    · exact ⟨p, Or.inl hl, le_rfl⟩
    have hf : (Iic N ∪ ⋃ a ∈ (p.labels : Set L), H.code l ∩ H.code a).Finite :=
      (finite_Iic N).union (p.labels.finite_toSet.biUnion fun a ha ↦
        H.ad l a fun e ↦ hl (e.symm ▸ ha))
    obtain ⟨n, hn, h⟩ := ((H.inf l).sdiff hf).nonempty
    have hn' := not_le.mp (show ¬n ≤ N from fun he ↦ h (Or.inl he))
    refine ⟨⟨insert n p.stem, p.labels, p.valid⟩,
      Or.inr ⟨n, Finset.mem_insert_self _ _, hn'.le, hn⟩, Finset.subset_insert _ _,
      Finset.Subset.refl _, ?_⟩
    intro m hm hmp a ha ham
    rcases Finset.mem_insert.mp hm with rfl | hm
    · exact h (Or.inr (mem_iUnion₂.mpr ⟨a, ha, hn, ham⟩))
    exact hmp hm
  filter_upwards [eventually_countable_forall.mpr (fun n ↦ meet H (hd n))] with G hg hr
  constructor
  · intro ht
    obtain ⟨N, hn⟩ := mem_iUnion.mp ht
    obtain ⟨p, hp, hl | ⟨n, hm, hle, hc⟩⟩ := hg N
    · exact ⟨p, hp, hl⟩
    have hnot : out H G n ≠ true := mem_iInter.mp (mem_iInter.mp (mem_iInter.mp hn n) hle) hc
    exact (hnot (decide_eq_true ⟨p, hp, hm⟩)).elim
  rintro ⟨p, hp, hl⟩
  obtain ⟨N, hn⟩ := p.stem.finite_toSet.bddAbove
  refine mem_iUnion.mpr ⟨N + 1, mem_iInter.mpr fun n ↦ mem_iInter.mpr fun hle ↦
    mem_iInter.mpr fun hc ↦ ?_⟩
  change out H G n ≠ true
  intro h
  obtain ⟨q, hq, hm⟩ := of_decide_eq_true h
  obtain ⟨r, _, hrp, hrq⟩ := hr.1 p hp q hq
  exact hrp.2.2 n (hrq.1 hm) (fun h ↦ (Nat.not_succ_le_self N) (hle.trans (hn h))) l hl hc

private theorem refine_test (A : P H) (p : C H) (hp : supports H p A.val)
    (l : L) [DecidableEq L] (hl : H.legal (insert l p.labels)) :
    ∃ B : P H, IdealLe B A ∧ B.val ⊆ test H l := by
  let q : C H := ⟨p.stem, insert l p.labels, hl⟩
  have hqp : q ≤ p := ⟨Finset.Subset.refl _, Finset.subset_insert _ _,
    fun _ hm hn ↦ (hn hm).elim⟩
  have hs : supports H q (A.val ∩ test H l) := by
    filter_upwards [hp, test_read H l] with G hg ht hr hq
    exact ⟨hg hr (hr.2 _ hq _ hqp), (ht hr).mpr ⟨q, hq, Finset.mem_insert_self _ _⟩⟩
  exact ⟨⟨_, borel_iff.mpr ((borel_iff.mp A.property.1).inter (borel_iff.mp (test_borel H l))),
    supports_pos H hs⟩, le_sub H inter_subset_left, inter_subset_right⟩

private def sees (A : P H) (l : L) : Prop := A.val \ test H l ∈ small H

private theorem together {A : P H} {l k : L} (hl : sees H A l) (hk : sees H A k) :
    ∃ p : C H, l ∈ p.labels ∧ k ∈ p.labels := by
  obtain ⟨p, hp⟩ := support H A
  obtain ⟨G, hg, hr, ⟨⟨⟨⟨hm, h1⟩, h2⟩, h3⟩, h4⟩⟩ :=
    realize H p ((((hp.and (avoids H hl)).and (avoids H hk)).and
      (test_read H l)).and (test_read H k))
  obtain ⟨q, hq, hq'⟩ := (h3 hr).mp (by_contra fun h ↦ h1 hr ⟨hm hr hg, h⟩)
  obtain ⟨r, hr', hr''⟩ := (h4 hr).mp (by_contra fun h ↦ h2 hr ⟨hm hr hg, h⟩)
  obtain ⟨s, _, hsq, hsr⟩ := hr.1 q hq r hr'
  exact ⟨s, hsq.2.1 hq', hsr.2.1 hr''⟩


private theorem thin {ι J : Type} [Countable J] (S : Set ι) (hs : ¬S.Countable) (f : ι → J) :
    ∃ j, ¬ {i ∈ S | f i = j}.Countable := by
  by_contra! h
  apply hs
  refine (countable_iUnion (t := fun j ↦ {i ∈ S | f i = j}) h).mono ?_
  intro i hi
  exact mem_iUnion.mpr ⟨f i, hi, rfl⟩

private def Good [DecidableEq L] (legal : Finset L → Prop) : Prop :=
  ∀ {ι : Type} (S : Set ι) (f : ι → Finset L), (∀ i ∈ S, legal (f i)) →
    S.Pairwise (fun i j ↦ ¬ legal (f i ∪ f j)) → S.Countable

private def Comp (A B : P H) := ∃ E : P H, IdealLe E A ∧ IdealLe E B

private theorem ccc [DecidableEq L] (good : Good H.legal) {S : Set (P H)}
    (hs : S.Pairwise fun a b ↦ ¬Comp H a b) : S.Countable := by
  choose p hp using support H
  by_contra h
  obtain ⟨s, hu⟩ := thin S h (fun A ↦ (p A).stem)
  apply hu
  refine good _ (fun A ↦ (p A).labels) (fun _ _ ↦ C.valid _) ?_
  intro a ha b hb hn hl
  apply hs ha.1 hb.1 hn
  let q : C H := ⟨s, _, hl⟩
  have hqa : q ≤ p a :=
    ⟨le_of_eq ha.2, Finset.subset_union_left, fun _ hm hno ↦ (hno (ha.2.symm ▸ hm)).elim⟩
  have hqb : q ≤ p b :=
    ⟨le_of_eq hb.2, Finset.subset_union_right, fun _ hm hno ↦ (hno (hb.2.symm ▸ hm)).elim⟩
  have hq : supports H q (a.val ∩ b.val) := by
    filter_upwards [hp a, hp b] with G h1 h2 hr hG
    exact ⟨h1 hr (hr.2 q hG _ hqa), h2 hr (hr.2 q hG _ hqb)⟩
  exact ⟨⟨_, borel_iff.mpr ((borel_iff.mp a.property.1).inter (borel_iff.mp b.property.1)),
    supports_pos H hq⟩, le_sub H inter_subset_left, le_sub H inter_subset_right⟩

private theorem reps [DecidableEq L] (good : Good H.legal) {D : Set (P H)}
    (hd : ∀ p, ∃ d ∈ D, IdealLe d p) :
    ∃ f : ℕ → P H, (∀ n, f n ∈ D) ∧ ∀ p, ∃ n, Comp H p (f n) := by
  let S := {A : Set (P H) | A ⊆ D ∧ A.Pairwise fun a b ↦ ¬Comp H a b}
  obtain ⟨M, hm, hmax⟩ := zorn_subset S (by
    intro c hc hchain
    refine ⟨⋃₀ c, ⟨sUnion_subset fun a ha ↦ (hc ha).1, ?_⟩, fun a ha ↦ subset_sUnion_of_mem ha⟩
    intro x hx y hy hn
    obtain ⟨a, ha, hx⟩ := mem_sUnion.mp hx
    obtain ⟨b, hb, hy⟩ := mem_sUnion.mp hy
    rcases hchain.total ha hb with h | h
    · exact (hc hb).2 (h hx) hy hn
    exact (hc ha).2 hx (h hy) hn)
  have hit' (p : P H) : ∃ x ∈ M, Comp H p x := by
    by_contra! h
    obtain ⟨d, hd', hle⟩ := hd p
    have hn (x) (hx : x ∈ M) : ¬ Comp H d x := by
      rintro ⟨w, hw, hw'⟩
      exact h _ hx ⟨_, trans_le H hw hle, hw'⟩
    have hi : insert d M ∈ S :=
      ⟨insert_subset hd' hm.1, hm.2.insert fun x hx _ ↦
        ⟨hn x hx, fun ⟨w, h1, h2⟩ ↦ hn x hx ⟨w, h2, h1⟩⟩⟩
    exact hn d (hmax hi (subset_insert _ _) (mem_insert _ _))
      ⟨d, le_sub H Subset.rfl, le_sub H Subset.rfl⟩
  obtain ⟨x, hx, _⟩ := hit' ⟨univ, fun _ ho _ _ ↦ ho _ isOpen_univ, (ideal H).1.2.1⟩
  obtain ⟨f, hf⟩ := (ccc H good hm.2).exists_eq_range ⟨x, hx⟩
  refine ⟨f, fun n ↦ hm.1 (hf.symm ▸ mem_range_self n), ?_⟩
  intro p
  obtain ⟨b, hb, hc⟩ := hit' p
  obtain ⟨n, rfl⟩ := (show b ∈ range f from hf ▸ hb)
  exact ⟨n, hc⟩

private theorem proper [DecidableEq L] (good : Good H.legal) :
    IsProperIdealForcing X (small H) := by
  classical
  intro Ds hd
  choose f hf hrep using fun D : Ds ↦ reps H good (hd D.val D.property).1
  let F : List (P H ⊕ Set (P H)) → P H ⊕ Set (P H)
    | .inr d :: l => if h : d ∈ Ds then .inl (f ⟨d, h⟩ l.length) else .inr ∅
    | _ => .inr ∅
  refine ⟨F, ?_⟩
  intro M _ hM p _
  refine ⟨p, le_sub H Subset.rfl, ?_⟩
  intro d hd' hm r _
  obtain ⟨n, hc⟩ := hrep ⟨d, hd'⟩ r
  refine ⟨_, hf ⟨d, hd'⟩ n, ?_, hc⟩
  have h := hM (List.replicate (n + 1) (.inr d)) fun _ hx ↦
    (List.mem_replicate.mp hx).2.symm ▸ hm
  simpa [F, List.replicate_succ, hd'] using h


variable (T : Tree)

private def chain (F : Finset T.Node) := ∃ z, ∀ x ∈ F, T.Prefix x z

private def colors (F : Finset (T.Node × ℕ)) :=
  ∀ a ∈ F, ∀ b ∈ F, a.2 = b.2 → T.Prefix a.1 b.1 → a.1 = b.1

private theorem good_chain [DecidableEq T.Node] : Good (chain T) := by
  intro ι S f hf h
  choose z hz using fun i : S ↦ hf i i.property
  have hn (i j : S) (hp : T.Prefix (z i) (z j)) : i = j := by
    by_contra he
    refine h i.property j.property (fun e ↦ he (Subtype.ext e)) ⟨z j, ?_⟩
    intro x hx
    rcases Finset.mem_union.mp hx with hx | hx
    · exact T.trans (hz i _ hx) hp
    exact hz j _ hx
  have hc : (range z).Countable := T.antichains _ (by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he hp
    exact he (congrArg z (hn _ _ hp)))
  exact (countable_univ_iff (α := S)).mp (countable_of_injective_of_countable_image
    (show Injective z from fun i j he ↦ hn i j (he ▸ T.refl _)).injOn (by rwa [image_univ]))

-- For each coordinate, the nodes below an ultrafilter-large set of entries form
-- a bounded chain, since otherwise the tree would have a cofinal branch.
private theorem frequent {ι : Type} (U : Ultrafilter ι) (f : ι → T.Node) :
    {x | ∀ᶠ i in (U : Filter ι), T.Prefix x (f i)}.Countable := by
  let S := {x | ∀ᶠ i in (U : Filter ι), T.Prefix x (f i)}
  by_cases h : BddAbove (T.height '' S)
  · obtain ⟨b, hb⟩ := h
    exact (T.countable_below b).mono fun x hx ↦ hb (mem_image_of_mem _ hx)
  have he (a : OmegaOne) : ∃ x ∈ S, T.height x = a := by
    obtain ⟨_, ⟨y, hy, rfl⟩, ha⟩ := not_bddAbove_iff.mp h a
    obtain ⟨x, hx, hp⟩ := T.initial y a ha.le
    exact ⟨x, Eventually.mono hy fun _ ↦ T.trans hp, hx⟩
  choose b hb hh using he
  refine (T.no_branch b hh ?_).elim
  intro a d hle
  obtain ⟨i, ha, hd⟩ := (Eventually.and (hb a) (hb d)).exists
  exact T.compare ha hd (by rwa [hh, hh])

private theorem avoid {ι : Type} [Uncountable ι] {n : ℕ} (b : ι → Fin n → T.Node)
    (hc : ∀ x : T.Node, ∀ k, {i | b i k = x}.Countable) :
    ∃ i j : ι, i ≠ j ∧ ∀ k l, ¬T.Prefix (b i k) (b j l) ∧ ¬T.Prefix (b j l) (b i k) := by
  have : (cocountable : Filter ι).NeBot := by
    refine ⟨fun h ↦ ?_⟩
    have he : (∅ : Set ι) ∈ cocountable := by rw [h]; exact mem_bot
    rw [mem_cocountable, compl_empty] at he
    exact not_countable_univ he
  let U := Ultrafilter.of (cocountable : Filter ι)
  have ev (k : Fin n) {S : Set T.Node} (hs : S.Countable) :
      ∀ᶠ i in (U : Filter ι), b i k ∉ S := by
    apply (Ultrafilter.of_le _)
    rw [mem_cocountable]
    refine (hs.biUnion (fun x _ ↦ hc x k)).mono fun i hi ↦ ?_
    exact mem_iUnion₂.mpr ⟨b i k, not_not.mp hi, rfl⟩
  have hi (k l : Fin n) :
      ∀ᶠ i in (U : Filter ι), ¬∀ᶠ j in (U : Filter ι), T.Prefix (b i k) (b j l) :=
    ev k (frequent T U fun j ↦ b j l)
  obtain ⟨i, hi⟩ := (eventually_all.mpr fun k ↦ eventually_all.mpr (hi k)).exists
  have h (k l : Fin n) : ∀ᶠ j in (U : Filter ι),
      ¬T.Prefix (b i k) (b j l) ∧ ¬T.Prefix (b j l) (b i k) := by
    have h1 : ∀ᶠ j in (U : Filter ι), ¬T.Prefix (b i k) (b j l) :=
      Ultrafilter.frequently_iff_eventually.mp (not_eventually.mp (hi k l))
    exact h1.and ((ev l (T.countable_below (T.height (b i k)))).mono
      fun _ hn hp ↦ hn (T.height_le hp))
  have hn : ∀ᶠ j in (U : Filter ι), j ≠ i :=
    (eventually_cocardinal_ne i).filter_mono (Ultrafilter.of_le _)
  obtain ⟨j, hne, hj⟩ := (hn.and (eventually_all.mpr fun k ↦ eventually_all.mpr (h k))).exists
  exact ⟨i, j, hne.symm, hj⟩

-- Remove a label repeated uncountably often. When none remains, almost all
-- pairs in the sense of the iterated ultrafilter have no cross-comparabilities.
private theorem good_colors_aux [DecidableEq T.Node] {ι : Type} (n : ℕ) (S : Set ι)
    (f : ι → Finset (T.Node × ℕ)) (hf : ∀ i ∈ S, colors T (f i))
    (h : S.Pairwise (fun i j ↦ ¬ colors T (f i ∪ f j)))
    (hn : ∀ i ∈ S, (f i).card = n) : S.Countable := by
  induction n generalizing S f with
  | zero =>
    apply Set.Subsingleton.countable
    intro i hi j hj
    by_contra he
    apply h hi hj he
    rw [Finset.card_eq_zero.mp (hn i hi), Finset.empty_union]
    exact hf j hj
  | succ n ih =>
    by_cases hex : ∃ a, ¬ {i ∈ S | a ∈ f i}.Countable
    · obtain ⟨a, ha⟩ := hex
      exfalso
      apply ha
      refine ih _ (fun i ↦ (f i).erase a) ?_ ?_ ?_
      · exact fun i hi b hb c hc ↦ hf i hi.1 b (Finset.mem_of_mem_erase hb)
          c (Finset.mem_of_mem_erase hc)
      · intro i hi j hj he hg
        apply h hi.1 hj.1 he
        intro b hb c hc
        by_cases hba : b = a
        · subst b
          rcases Finset.mem_union.mp hc with hc | hc
          · exact hf i hi.1 _ hi.2 _ hc
          exact hf j hj.1 _ hj.2 _ hc
        by_cases hca : c = a
        · subst c
          rcases Finset.mem_union.mp hb with hb | hb
          · exact hf i hi.1 _ hb _ hi.2
          exact hf j hj.1 _ hb _ hj.2
        have sub {x : T.Node × ℕ} (hne : x ≠ a) (hx : x ∈ f i ∪ f j) :
            x ∈ (f i).erase a ∪ (f j).erase a := by
          rw [← Finset.erase_union_distrib]
          exact Finset.mem_erase.mpr ⟨hne, hx⟩
        exact hg _ (sub hba hb) _ (sub hca hc)
      · intro i hi
        rw [Finset.card_erase_of_mem hi.2, hn i hi.1]
        rfl
    push Not at hex
    by_contra hu
    have : Uncountable S := ⟨hu⟩
    let e (i : S) := ((f i).equivFin.trans (finCongr (hn i i.property))).symm
    let b (i : S) (k : Fin (n+1)) := (e i k).val.1
    have hc (x : T.Node) (k : Fin (n+1)) : {i | b i k = x}.Countable := by
      refine countable_of_injective_of_countable_image Subtype.val_injective.injOn ?_
      refine (countable_iUnion (t := fun j ↦ {i ∈ S | (x,j) ∈ f i})
        (fun j ↦ hex (x, j))).mono ?_
      rintro _ ⟨i, hi, rfl⟩
      change (e i k).val.1 = x at hi
      exact mem_iUnion.mpr ⟨(e i k).val.2, i.property, hi ▸ (e i k).property⟩
    obtain ⟨i, j, he, hij⟩ := avoid T b hc
    apply h i.property j.property (fun h' ↦ he (Subtype.ext h'))
    intro a ha c hc'
    rcases Finset.mem_union.mp ha with ha | ha <;> rcases Finset.mem_union.mp hc' with hc' | hc'
    · exact hf _ i.property _ ha _ hc'
    · obtain ⟨k, hk⟩ := (e i).surjective ⟨a, ha⟩
      obtain ⟨l, hl⟩ := (e j).surjective ⟨c, hc'⟩
      have hh := (hij k l).1
      simp only [b, hk, hl] at hh
      exact fun _ hp ↦ (hh hp).elim
    · obtain ⟨k, hk⟩ := (e i).surjective ⟨c, hc'⟩
      obtain ⟨l, hl⟩ := (e j).surjective ⟨a, ha⟩
      have hh := (hij k l).2
      simp only [b, hk, hl] at hh
      exact fun _ hp ↦ (hh hp).elim
    exact hf _ j.property _ ha _ hc'

private theorem good_colors [DecidableEq T.Node] : Good (colors T) := by
  intro ι S f hf h
  by_contra hu
  obtain ⟨n, hn⟩ := thin S hu (fun i ↦ (f i).card)
  exact hn (good_colors_aux T n _ f (fun i hi ↦ hf i hi.1)
    (h.mono fun _ hi ↦ hi.1) fun _ hi ↦ hi.2)


private theorem mk_nodes : Cardinal.mk T.Node ≤ Cardinal.aleph 1 := by
  choose f hf using fun a ↦ Set.countable_iff_exists_injective.mp (T.countable_level a)
  let g (x : T.Node) : OmegaOne × ℕ := ⟨T.height x, f _ ⟨x, rfl⟩⟩
  have hi : Injective g := by
    intro x y he
    have he' : T.height x = T.height y := congrArg Prod.fst he
    have hh := congrArg Prod.snd he
    change f (T.height x) ⟨x, rfl⟩ = f (T.height y) ⟨y, rfl⟩ at hh
    have eq : f (T.height y) ⟨x, he'⟩ = f (T.height x) ⟨x, rfl⟩ := by
      generalize T.height y = a at he' ⊢
      subst a
      rfl
    exact congrArg Subtype.val (hf _ (eq.trans hh))
  apply (Cardinal.mk_le_of_injective hi).trans
  have ho : Cardinal.mk OmegaOne = Cardinal.aleph 1 := by
    change Cardinal.mk (Ordinal.omega (1 : Ordinal.{0})).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  simp only [Cardinal.mk_prod, Cardinal.lift_id, ho, Cardinal.mk_nat,
    Cardinal.mul_aleph0_eq Cardinal.aleph0_lt_aleph_one.le, le_refl]

private def make (legal : Finset L → Prop) (he : legal ∅)
    (hc : Cardinal.mk L ≤ Cardinal.aleph 1) : Graph L :=
  let a := Solutions.TbeOp4756.exists_almostDisjointFamily_mk_eq_aleph_one
  let A := a.choose
  let e : L ↪ A := Classical.choice (hc.trans_eq a.choose_spec.2.symm)
  ⟨legal, he, fun l ↦ (e l).val, fun l ↦ a.choose_spec.1.infinite_members _ (e l).property,
    fun l k h ↦ a.choose_spec.1.finite_inter (e l).property (e k).property
      (fun he ↦ h (e.injective (Subtype.ext he)))⟩

private def leftG : Graph T.Node :=
  make (chain T) ⟨T.nonempty.some, by simp⟩ (mk_nodes T)

private def rightG : Graph (T.Node × ℕ) :=
  make (colors T) (by simp [colors]) (by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
    exact (mul_le_mul_of_nonneg_right (mk_nodes T) zero_le).trans_eq
      (Cardinal.mul_aleph0_eq Cardinal.aleph0_lt_aleph_one.le))

private abbrev Pair := P (leftG T) × P (rightG T)

private def stronger (p q : Pair T) : Prop := IdealLe p.1 q.1 ∧ IdealLe p.2 q.2

private theorem refl (p : Pair T) : stronger T p p :=
  ⟨le_sub _ Subset.rfl, le_sub _ Subset.rfl⟩

private theorem trans {p q r : Pair T} (hp : stronger T p q) (hq : stronger T q r) :
    stronger T p r := ⟨trans_le _ hp.1 hq.1, trans_le _ hp.2 hq.2⟩

private def names (p : Pair T) (n : ℕ) (x : T.Node) : Prop :=
  sees (leftG T) p.1 x ∧ sees (rightG T) p.2 (x,n)

private theorem sees_mono {A B : P H} {l : L} (hab : IdealLe A B) (hb : sees H B l) :
    sees H A l := by
  refine ⟨_, borel_iff.mpr ((borel_iff.mp A.property.1).diff (borel_iff.mp (test_borel H l))),
    Subset.rfl, ?_⟩
  filter_upwards [avoids H hab, avoids H hb] with G h h' hr ha
  exact h hr ⟨ha.1, fun hx ↦ h' hr ⟨hx, ha.2⟩⟩

private theorem names_mono {p q : Pair T} {n x} (hp : stronger T p q) (hq : names T q n x) :
    names T p n x := ⟨sees_mono _ hp.1 hq.1, sees_mono _ hp.2 hq.2⟩

private theorem names_unique {p : Pair T} {n x y}
    (hx : names T p n x) (hy : names T p n y) : x = y := by
  obtain ⟨a, ha, ha'⟩ := together _ hx.1 hy.1
  obtain ⟨b, hb, hb'⟩ := together _ hx.2 hy.2
  obtain ⟨z, hz⟩ := (show chain T a.labels from a.valid)
  have h : colors T b.labels := b.valid
  rcases le_total (T.height x) (T.height y) with he | he
  · exact h _ hb _ hb' rfl (T.compare (hz _ ha) (hz _ ha') he)
  exact (h _ hb' _ hb rfl (T.compare (hz _ ha') (hz _ ha) he)).symm

-- Extend the finite chain above the prescribed level and use a fresh color.
private theorem high (p : Pair T) (a : OmegaOne) :
    ∃ q n x, stronger T q p ∧ names T q n x ∧ a < T.height x := by
  classical
  obtain ⟨r, hr⟩ := support _ p.1
  obtain ⟨s, hs⟩ := support _ p.2
  obtain ⟨z, hz⟩ := (show chain T r.labels from r.valid)
  obtain ⟨b, hb⟩ := exists_gt (max a (T.height z))
  obtain ⟨x, hx, hzx⟩ := T.normal z b ((le_max_right _ _).trans hb.le)
  obtain ⟨n, hn⟩ := (s.labels.image Prod.snd).finite_toSet.exists_notMem
  have hne : ∀ u ∈ s.labels, u.2 ≠ n := fun u hu h ↦
    hn (Finset.mem_image.mpr ⟨u, hu, h⟩)
  obtain ⟨A, ha, ha'⟩ := refine_test _ p.1 r hr x (by
    refine ⟨x, ?_⟩
    intro y hy
    rcases Finset.mem_insert.mp hy with rfl | hy
    · exact T.refl _
    exact T.trans (hz _ hy) hzx)
  obtain ⟨B, hb', hb''⟩ := refine_test _ p.2 s hs (x,n) (by
    have h : colors T s.labels := s.valid
    intro u hu v hv he
    rcases Finset.mem_insert.mp hu with rfl | hu <;> rcases Finset.mem_insert.mp hv with rfl | hv
    · exact fun _ ↦ rfl
    · exact (hne v hv he.symm).elim
    · exact (hne u hu he).elim
    exact h _ hu _ hv he)
  refine ⟨(A,B), n, x, ⟨ha, hb'⟩, ⟨?_, ?_⟩, (le_max_left _ _).trans_lt (hb.trans_eq hx.symm)⟩
  · change A.val \ test (leftG T) x ∈ small _
    rw [sdiff_eq_empty.mpr ha']
    exact (ideal _).1.1
  change B.val \ test (rightG T) (x,n) ∈ small _
  rw [sdiff_eq_empty.mpr hb'']
  exact (ideal _).1.1


private theorem polish {Y : Type} [TopologicalSpace Y] [PolishSpace Y] :
    PorterWoodsMonkSetTheory.IsPolishSpace Y := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable Y
  refine ⟨inferInstance, dist, fun _ _ ↦ dist_nonneg, fun _ _ ↦ dist_eq_zero,
    dist_comm, dist_triangle, ?_, ?_⟩
  · intro U
    rw [Metric.isOpen_iff]
    refine forall₂_congr fun x _ ↦ ?_
    constructor
    · rintro ⟨r, hr, hb⟩
      exact ⟨r, hr, fun y hy ↦ hb (by rwa [Metric.mem_ball, dist_comm])⟩
    rintro ⟨r, hr, hb⟩
    exact ⟨r, hr, fun y hy ↦ hb y (by rwa [Metric.mem_ball, dist_comm] at hy)⟩
  intro u hu
  have hseq : CauchySeq u := Metric.cauchySeq_iff.mpr hu
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete hseq
  exact ⟨x, Metric.tendsto_atTop.mp hx⟩

/-- TBE-OP-0202 fails if there is a binary Souslin tree. Both idealized
forcings in the counterexample satisfy the countable chain condition. -/
public theorem disproved (h : SuslinLine.ExistsBinarySouslinTree) :
    ¬ PorterWoodsMonkSetTheory.ProductOfTwoProperBorelIdealForcingsIsProper := by
  classical
  obtain ⟨B⟩ := h
  let T := ofBinary B
  intro goal
  have : PolishSpace X := {}
  have master := goal X X (small (leftG T)) (small (rightG T)) polish polish
    (ideal _) (ideal _) (proper _ (good_chain T)) (proper _ (good_colors T))
  let D (n : ℕ) := {p : Pair T | (∃ x, names T p n x) ∨
    ¬ ∃ q x, stronger T q p ∧ names T q n x}
  obtain ⟨F, hf⟩ := master (range D) (by
    rintro _ ⟨n, rfl⟩
    constructor
    · intro p
      by_cases he : ∃ q x, stronger T q p ∧ names T q n x
      · obtain ⟨q, x, hq, hx⟩ := he
        exact ⟨q, Or.inl ⟨x, hx⟩, hq⟩
      exact ⟨p, Or.inr he, refl T p⟩
    rintro p (⟨x, hx⟩ | hn) q hq
    · exact Or.inl ⟨x, names_mono T hq hx⟩
    exact Or.inr fun ⟨r, x, hr, hx⟩ ↦ hn ⟨r, x, trans T hr hq, hx⟩)
  let top (L : Type) (H : Graph L) : P H :=
    ⟨univ, fun _ ho _ _ ↦ ho _ isOpen_univ, (ideal H).1.2.1⟩
  let p : Pair T := (top _ (leftG T), top _ (rightG T))
  obtain ⟨M, hc, hs, hm⟩ := NonproperIntersection.hull F
    ((countable_range (fun n ↦ Sum.inr (D n))).insert (.inl p))
  obtain ⟨q, _, hq⟩ := hf M hc hm p (hs (mem_insert _ _))
  let S : Set (Pair T) := {d | Sum.inl d ∈ M}
  have hS : S.Countable := hc.preimage Sum.inl_injective
  let A := ⋃ d ∈ S, ⋃ n : ℕ, {x | names T d n x}
  have hA : A.Countable := hS.biUnion fun d _ ↦ countable_iUnion fun _ ↦
    Set.Subsingleton.countable fun _ hx _ hy ↦ names_unique T hx hy
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hA.image T.height)
  obtain ⟨r, n, x, hr, hx, hgt⟩ := high T q a
  obtain ⟨d, hd, hdM, w, hw, hw'⟩ := hq (D n) (mem_range_self _)
    (hs (mem_insert_of_mem _ (mem_range_self n))) r hr
  have hwx := names_mono T hw hx
  rcases hd with ⟨y, hy⟩ | hn
  · have he := names_unique T hwx (names_mono T hw' hy)
    have hxA : x ∈ A := mem_iUnion₂.mpr ⟨d, hdM, mem_iUnion.mpr ⟨n, he.symm ▸ hy⟩⟩
    exact hgt.not_ge (ha (mem_image_of_mem _ hxA))
  exact hn ⟨w, x, hw', hwx⟩

end

end TopologyByExample.OpenProblems.Resolved.TbeOp0202
