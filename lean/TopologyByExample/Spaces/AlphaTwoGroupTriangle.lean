/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoGroupLabels

/-!
# Eliminating the exceptional columns in reverse order

A finite mask already kills all sufficiently late selected columns.
Correct the exceptional columns one by one. Interpolation uses only
detectors that vanish in all later columns and on every reserved row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.RamseyGroup

/-- The set of entries strictly above the diagonal on a set of indices. -/
def triangle (x : ℕ → ℕ → V) (M : Set ℕ) : Set V :=
  {v | ∃ i ∈ M, ∃ j ∈ M, i < j ∧ x i j = v}

theorem triangle_mono (x : ℕ → ℕ → V) {M N : Set ℕ} (h : M ⊆ N) :
    triangle x M ⊆ triangle x N := by
  rintro _ ⟨i, hi, j, hj, hij, rfl⟩
  exact ⟨i, h hi, j, h hj, hij, rfl⟩

private def Tail (x : ℕ → ℕ → V) (f : ℕ → ℕ) (I : Set ℕ) (n : ℕ) (c : C) : Prop :=
  ∀ j ∈ I, n ≤ j → ∀ i ∈ I, i < j → c (x (f i) (f j)) = 0

variable {T : Type} [DecidableEq T] {L : T → C} {x : ℕ → ℕ → V}
    {p : ℕ → ℕ → T} {a : ℕ → T} {f : ℕ → ℕ} {I : Set ℕ} {r : T → ℕ} {R : Set ℕ}

private theorem eventually_kills (hf : StrictMono f)
    (h : ∀ j, Column L x p a (prior f j) (f j)) (I : Set ℕ) {c : C} (hc : Mask c) :
    ∃ n, Tail x f I n c := by
  obtain ⟨s, hs⟩ := hc
  obtain ⟨b, hb⟩ := (s.finite_toSet.image (fun t ↦ Nat.pair t.1 t.2)).bddAbove
  refine ⟨b + 2, fun j _ hj i _ hij ↦ hs _ fun t ht ↦ ?_⟩
  have he : Nat.pair t.1 t.2 ≤ b := hb (mem_image_of_mem _ ht)
  have hm : Nat.pair t.1 t.2 < f (b + 1) := (Nat.lt_succ_of_le he).trans_le (hf.id_le _)
  simpa only [Nat.unpair_pair] using (h j).small _ (prior_mem hij) _ (prior_mem hj) _ hm

private theorem clear_one (h : ∀ j, Column L x p a (prior f j) (f j))
    (hr : ∀ j ∈ I, r (a (f j)) ∉ R ∧ ∀ i ∈ I, i < j → r (p (f i) (f j)) ∉ R)
    (n : ℕ) (hn : n ∈ I) (c : C) (hc : Built L c) :
    ∃ d, Built L d ∧ (∀ v, (∀ t, r t ∉ R → L t v = 0) → d v = 0) ∧
      (∀ i ∈ I, i < n → d (x (f i) (f n)) = c (x (f i) (f n))) ∧ Tail x f I (n + 1) d := by
  classical
  let s := ((Finset.range n).filter fun i ↦ i ∈ I).image f
  have hs : s ⊆ prior f n := Finset.image_subset_image (Finset.filter_subset _ _)
  obtain ⟨d, hd, he⟩ := (h n).fit s hs c hc
  refine ⟨d, hd.built, fun v hv ↦ hd v fun t ht ↦ hv t ?_, fun i hi hin ↦
    he _ (Finset.mem_image.mpr ⟨i, Finset.mem_filter.mpr
      ⟨Finset.mem_range.mpr hin, hi⟩, rfl⟩), ?_⟩
  · rcases Finset.mem_insert.mp ht with rfl | ht
    · exact (hr n hn).1
    obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp ht
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hk
    obtain ⟨hi, hi'⟩ := Finset.mem_filter.mp hi
    exact (hr n hn).2 i hi' (Finset.mem_range.mp hi)
  intro j _ hj i _ hij
  apply hd
  intro t ht
  refine (h j).kill _ (prior_mem hij) _ (prior_mem hj) t ?_
  have hsub : prior f n ⊆ prior f j :=
    Finset.image_subset_image (Finset.range_mono (Nat.le_of_succ_le hj))
  exact Finset.insert_subset_insert _ (Finset.image_subset_image (hs.trans hsub)) ht

private theorem clear_tail (h : ∀ j, Column L x p a (prior f j) (f j))
    (hr : ∀ j ∈ I, r (a (f j)) ∉ R ∧ ∀ i ∈ I, i < j → r (p (f i) (f j)) ∉ R)
    (n : ℕ) (c : C) (hc : Built L c) (ht : Tail x f I n c) :
    ∃ d, Built L d ∧ (∀ v, (∀ t, r t ∉ R → L t v = 0) → d v = c v) ∧ Tail x f I 0 d := by
  induction n generalizing c with
  | zero => exact ⟨c, hc, fun _ _ ↦ rfl, ht⟩
  | succ n ih =>
    by_cases hn : n ∈ I
    swap
    · exact ih c hc fun j hj hj' ↦ ht j hj (lt_of_le_of_ne hj' fun he ↦ hn (he.symm ▸ hj))
    obtain ⟨w, hw, he, hmatch, hw'⟩ := clear_one h hr n hn c hc
    have ht' : Tail x f I n (c - w) := by
      intro j hj hnj i hi hij
      rw [AddMonoidHom.sub_apply]
      rcases hnj.eq_or_lt with rfl | hnj
      · rw [hmatch i hi hij, sub_self]
      rw [ht j hj hnj i hi hij, hw' j hj hnj i hi hij, sub_zero]
    obtain ⟨d, hd, hv, hd'⟩ := ih (c - w) (hc.sub hw) ht'
    exact ⟨d, hd, fun v h' ↦ by rw [hv v h', AddMonoidHom.sub_apply, he v h', sub_zero], hd'⟩

/-- Simultaneous thinning for one vanishing requirement P. The selected
triangle preserves the ability to read every coordinate on a large
family of rows using finite masks. -/
theorem Free.thin {P : Set V} (hp : Free P) (hx : RowsNull x) {S : Set ℕ} (hs : S.Infinite) :
    ∃ M ⊆ S, M.Infinite ∧ Free (P ∪ triangle x M) := by
  obtain ⟨R, hr, L, hm, hk, he⟩ := hp
  obtain ⟨b, hb⟩ := Ultrafilter.nonempty_of_mem hr
  have : Nonempty (Pos R) := ⟨⟨(b, 0), hb⟩⟩
  let r (t : Pos R) := t.val.1
  obtain ⟨p, a, f, hf, hs', h, I, hi, U, hu, ha⟩ := prepare L hm r x hx hs
  let j (t : Pos (R ∩ U)) : Pos R := ⟨t.val, t.property.1⟩
  have hex (t : Pos (R ∩ U)) : ∃ d, Built L d ∧
      (∀ v, (∀ i, r i ∉ U → L i v = 0) → d v = L (j t) v) ∧ Tail x f I 0 d := by
    obtain ⟨n, hn⟩ := eventually_kills hf h I (hm (j t))
    exact clear_tail h ha n _ (Built.read L _) hn
  choose d hd hv ht using hex
  refine ⟨f '' I, image_subset_iff.mpr (fun i _ ↦ hs' i), hi.image hf.injective.injOn,
    R ∩ U, inter_mem hr hu, d, fun t ↦ (hd t).trans hm, ?_, ?_⟩
  · rintro t v (hv | hv)
    · exact (hd t).zero_of fun i ↦ hk i _ hv
    obtain ⟨_, ⟨i, hi, rfl⟩, _, ⟨l, hl, rfl⟩, hil, rfl⟩ := hv
    exact ht t l hl (Nat.zero_le _) i hi (hf.lt_iff_lt.mp hil)
  intro t s
  apply (hv t _ ?_).trans (he (j t) (j s))
  intro i hi
  rw [he i (j s), coord_e, ite_eq_right]
  intro h'
  apply hi
  change i.val.1 ∈ U
  rw [← h']
  exact s.property.2

end TopologyByExample.Alpha.RamseyGroup
