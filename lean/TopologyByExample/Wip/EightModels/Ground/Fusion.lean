/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Ground.FusionStep

/-!
# The fusion which adds new trees

Let a countable admissible family of perfect trees, countably many predense sequences of tuples and
a finite tuple of trees be given. For a sequence of further predense sequences and bounds `h j`
which tend to infinity, we find a smaller tuple of perfect trees and sets of at most `h j` rows of
the sequence `j` which cover this tuple. All given sequences remain predense when the new trees and
their restrictions are added to the family. Here we take the limit of a given sequence of steps.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.EightModels

open PartitionTight Encodable

variable {J : ℕ → Set Str} {𝒜 B : ℕ → Family} {h : ℕ → ℕ} {l : ℕ} {𝒩 : Set (Set ℕ)}

/-- The family of trees together with the restrictions of the first `l` new trees. -/
def adjoin (J : ℕ → Set Str) (l : ℕ) (T : ℕ → Set Str) : Set (Set Str) :=
  Set.range J ∪ {R | ∃ i < l, ∃ s ∈ T i, R = below (T i) s}

/-- The new trees given by a sequence of states. -/
def limitTree (J : ℕ → Set Str) (g : ℕ → State) (i : ℕ) : Set Str :=
  {t | ∃ n w a s, Leaf (g n) i w a ∧ IsStem (J a) s ∧ t <+: s}

private theorem mem_of_leaf {g : ℕ → State} {n i a : ℕ} {s w : Str} (ha : Leaf (g n) i w a)
    (hs : IsStem (J a) s) : s ∈ limitTree J g i := ⟨n, w, a, s, ha, hs, List.prefix_rfl⟩

private theorem closed {g : ℕ → State} {i : ℕ} {s t : Str} (ht : t ∈ limitTree J g i)
    (hs : s <+: t) : s ∈ limitTree J g i :=
  let ⟨n, w, a, r, h₁, h₂, h₃⟩ := ht
  ⟨n, w, a, r, h₁, h₂, hs.trans h₃⟩

private theorem not_comparable_address {w w' : Str} (hw : w.length = w'.length) {j j' : ℕ}
    (hj : j < j') : ¬ Comparable (w ++ List.replicate j true ++ [false])
      (w' ++ List.replicate j' true ++ [false]) := by
  intro hc
  have hp := hc.prefix_of_length (by simp; omega)
  have h := hp.getElem (i := w.length + j) (by simp)
  rw [List.getElem_append_right (by simp), List.getElem_append_left (by simp; omega),
    List.getElem_append_right (by omega)] at h
  simp at h

namespace FusionSequence

variable {g : ℕ → State}

/-- The sequence of states has been constructed step by step. -/
structure IsFusion (J : ℕ → Set Str) (𝒜 B : ℕ → Family) (h : ℕ → ℕ) (l : ℕ) (g : ℕ → State) :
    Prop where
  admissible : IsAdmissible (Set.range J)
  tendsto : ∀ N, ∃ n, ∀ j, n ≤ j → N ≤ h j
  good : ∀ n, IsGood J h l n (g n)
  step : ∀ n, FusionStep J 𝒜 B h l n (g n) (g (n + 1))

namespace IsFusion

variable {n N i a a' : ℕ} {s s' t w w' : Str} (H : IsFusion J 𝒜 B h l g)

include H

theorem perfect (a : ℕ) : IsPerfect (J a) := H.admissible.perfect _ ⟨a, rfl⟩

theorem depth_mono (hn : n ≤ N) : (g n).1 ≤ (g N).1 :=
  monotone_nat_of_le_succ (f := fun n ↦ (g n).1) (fun n ↦ (H.step n).depth) hn

/-- Every leaf lies below a leaf of each earlier step. -/
theorem exists_ancestor (hn : n ≤ N) (h' : Leaf (g N) i w' a') :
    ∃ w a, w <+: w' ∧ Leaf (g n) i w a ∧ J a' ⊆ J a := by
  induction N, hn using Nat.le_induction generalizing w' a' with
  | base => exact ⟨w', a', List.prefix_rfl, h', subset_rfl⟩
  | succ N hn ih =>
    obtain ⟨hi, hw⟩ := (H.good _).address _ _ _ h'
    have hd := (H.step N).depth
    obtain ⟨b, hb⟩ := (H.good N).total i (w'.take (g N).1) hi (by simp; omega)
    obtain ⟨w, a, hww, ha, hab⟩ := ih hb
    exact ⟨w, a, hww.trans (List.take_prefix _ _), ha,
      ((H.step N).mono _ _ _ h' _ _ hb (List.take_prefix _ _)).trans hab⟩

theorem mono (hn : n ≤ N) (ha : Leaf (g n) i w a) (h' : Leaf (g N) i w' a') (hw : w <+: w') :
    J a' ⊆ J a := by
  obtain ⟨v, b, hv, hb, hab⟩ := H.exists_ancestor hn h'
  obtain rfl : v = w := by
    have h₁ := ((H.good n).address _ _ _ hb).2
    have h₂ := ((H.good n).address _ _ _ ha).2
    exact (List.prefix_of_prefix_length_le hv hw (by omega)).eq_of_length (by omega)
  exact (H.good n).unique _ _ _ _ hb ha ▸ hab

/-- Every leaf has a leaf of each later step below it. -/
theorem exists_later (hn : n ≤ N) (ha : Leaf (g n) i w a) :
    ∃ w' a', w <+: w' ∧ Leaf (g N) i w' a' ∧ J a' ⊆ J a := by
  obtain ⟨hi, hw⟩ := (H.good _).address _ _ _ ha
  obtain ⟨a', ha'⟩ := (H.good N).total i (pad (g N).1 w) hi (length_pad (hw ▸ H.depth_mono hn))
  exact ⟨_, a', prefix_pad _ _, ha', H.mono hn ha ha' (prefix_pad _ _)⟩

/-- The addresses become arbitrarily long. -/
theorem exists_depth (n d : ℕ) : ∃ N, n ≤ N ∧ d ≤ (g N).1 := by
  induction d with
  | zero => exact ⟨n, le_rfl, Nat.zero_le _⟩
  | succ d ih =>
    obtain ⟨M, hM, hd⟩ := ih
    obtain ⟨K, hK⟩ := H.tendsto (2 ^ (((g M).1 + 1) * l))
    have h₁ := H.depth_mono (le_max_left M K)
    rcases Nat.lt_or_ge (g M).1 (g (max M K)).1 with hlt | hge
    · exact ⟨max M K, by omega, by omega⟩
    · have he : (g (max M K)).1 = (g M).1 := le_antisymm hge h₁
      have := (H.step (max M K)).split fun j hj ↦ he ▸ hK j (by omega)
      exact ⟨max M K + 1, by omega, by omega⟩

/-- Every node of a new tree lies below the stem of a leaf at each late step. -/
theorem exists_leaf (ht : t ∈ limitTree J g i) : ∃ n, ∀ N, n ≤ N →
    ∃ w a s, Leaf (g N) i w a ∧ IsStem (J a) s ∧ t <+: s := by
  obtain ⟨n, w, a, s, ha, hs, hts⟩ := ht
  refine ⟨n, fun N hN ↦ ?_⟩
  obtain ⟨w', a', -, ha', hab⟩ := H.exists_later hN ha
  obtain ⟨s', hs'⟩ := (H.perfect a').exists_isStem
  exact ⟨w', a', s', ha', hs', hts.trans (hs.le hs' hab)⟩

/-- **Separation.** Above the stem of a leaf the new tree is contained in the tree of the leaf. -/
theorem below_subset_leaf (ha : Leaf (g n) i w a) (hs : IsStem (J a) s) :
    below (limitTree J g i) s ⊆ J a := by
  rintro t ⟨ht, hts⟩
  obtain ⟨n', hn'⟩ := H.exists_leaf ht
  obtain ⟨w', a', s', ha', hs', hts'⟩ := hn' (max n n') (le_max_right _ _)
  obtain ⟨v, b, hv, hb, hab⟩ := H.exists_ancestor (le_max_left n n') ha'
  have hs'b : s' ∈ J b := hab (hs'.mem (H.perfect a'))
  by_cases hvw : v = w
  · subst hvw
    obtain rfl := (H.good n).unique _ _ _ _ hb ha
    exact (H.perfect _).closed _ hs'b _ hts'
  · obtain ⟨r, hr⟩ := (H.perfect b).exists_isStem
    have hne := (H.good n).apart _ _ _ _ _ _ _ hb ha hvw hr hs
    have hrs := hr.le hs' hab
    rcases hts with h₁ | h₁
    · exact (H.perfect a).closed _ (hs.mem (H.perfect a)) _ h₁
    · refine (hne ?_).elim
      exact (comparable_of_prefix hrs (h₁.trans hts'))

theorem isPerfect (hi : i < l) : IsPerfect (limitTree J g i) := by
  refine ⟨?_, fun t ht s hs ↦ closed ht hs, fun t ht ↦ ?_⟩
  · obtain ⟨a, ha⟩ := (H.good 0).total i (List.replicate (g 0).1 false) hi (by simp)
    obtain ⟨s, hs⟩ := (H.perfect a).exists_isStem
    exact ⟨0, _, a, s, ha, hs, List.nil_prefix⟩
  · obtain ⟨n, w, a, s, ha, hs, hts⟩ := ht
    obtain ⟨N, hN, hd⟩ := H.exists_depth n ((g n).1 + 1)
    have hw := ((H.good n).address _ _ _ ha).2
    have hl (b : Bool) : (w ++ [b]).length ≤ (g N).1 := by simpa [hw] using hd
    have hpre (b : Bool) : w <+: pad (g N).1 (w ++ [b]) :=
      (List.prefix_append _ _).trans (prefix_pad _ _)
    obtain ⟨a₀, h₀⟩ := (H.good N).total i (pad (g N).1 (w ++ [false])) hi (length_pad (hl _))
    obtain ⟨a₁, h₁⟩ := (H.good N).total i (pad (g N).1 (w ++ [true])) hi (length_pad (hl _))
    obtain ⟨s₀, hs₀⟩ := (H.perfect a₀).exists_isStem
    obtain ⟨s₁, hs₁⟩ := (H.perfect a₁).exists_isStem
    refine exists_split_of_not_comparable (fun t ht s hs ↦ closed ht hs) (mem_of_leaf h₀ hs₀)
      (mem_of_leaf h₁ hs₁) ((H.good N).apart _ _ _ _ _ _ _ h₁ h₀ (fun he ↦ ?_) hs₁ hs₀)
      (hts.trans (hs.le hs₀ (H.mono hN ha h₀ (hpre _))))
      (hts.trans (hs.le hs₁ (H.mono hN ha h₁ (hpre _))))
    have := (List.prefix_of_prefix_length_le (prefix_pad (g N).1 (w ++ [true]))
      (he ▸ prefix_pad (g N).1 (w ++ [false])) (by simp)).eq_of_length (by simp)
    simp at this

/-- The new trees are contained in the given trees. -/
theorem subset (ha : Leaf (g 0) i [] a) : limitTree J g i ⊆ J a := by
  rintro t ⟨n, w, b, s, hb, hs, hts⟩
  exact (H.perfect a).closed _
    (H.mono (Nat.zero_le n) ha hb List.nil_prefix (hs.mem (H.perfect b))) _ hts

theorem isAdmissible : IsAdmissible (adjoin J l (limitTree J g)) := by
  refine ⟨?_, .inl H.admissible.full, ?_⟩
  · rintro T (hT | ⟨i, hi, s, hs, rfl⟩)
    · exact H.admissible.perfect T hT
    · exact (H.isPerfect hi).below hs
  · rintro T (hT | ⟨i, hi, s, hs, rfl⟩) t ht
    · exact .inl (H.admissible.below T hT t ht)
    · rcases ht.2 with h₁ | h₁
      · exact .inr ⟨i, hi, s, hs, below_below_of_prefix h₁⟩
      · exact .inr ⟨i, hi, t, ht.1, below_below h₁⟩

/-- **Preservation.** The given sequences are predense in the larger family. -/
theorem predense (m : ℕ) : Predense (adjoin J l (limitTree J g)) (𝒜 m) := by
  rintro p hp ⟨L, hL⟩
  -- a description of the entries of the tuple
  have hd (j : ℕ) : ∃ (b : Bool) (r : ℕ) (s : Str), if b then
      r < l ∧ s ∈ limitTree J g r ∧ p j = below (limitTree J g r) s else p j = J r := by
    rcases hp j with ⟨r, hr⟩ | ⟨i, hi, s, hs, h⟩
    · exact ⟨false, r, [], by simpa using hr.symm⟩
    · exact ⟨true, i, s, by simpa using ⟨hi, hs, h⟩⟩
  choose b r s hd using hd
  have hN (j : ℕ) : ∃ n, b j = true → ∀ N, n ≤ N →
      ∃ w a s', Leaf (g N) (r j) w a ∧ IsStem (J a) s' ∧ s j <+: s' := by
    cases hb : b j with
    | false => exact ⟨0, by simp⟩
    | true =>
      have := hd j
      rw [ite_eq_left hb] at this
      obtain ⟨n, hn⟩ := H.exists_leaf this.2.1
      exact ⟨n, fun _ ↦ hn⟩
  choose ν hν using hN
  let n₀ := (Finset.range L).sup ν
  have hw (j : ℕ) : ∃ w, j < L → b j = true →
      ∃ a s', Leaf (g n₀) (r j) w a ∧ IsStem (J a) s' ∧ s j <+: s' := by
    by_cases hj : j < L ∧ b j = true
    · obtain ⟨w, h⟩ := hν j hj.2 n₀ (Finset.le_sup (Finset.mem_range.mpr hj.1))
      exact ⟨w, fun _ _ ↦ h⟩
    · exact ⟨[], fun h₁ h₂ ↦ (hj ⟨h₁, h₂⟩).elim⟩
  choose w hw using hw
  have hwl {j : ℕ} (hj : j < L) (hb : b j = true) : (w j).length = (g n₀).1 := by
    obtain ⟨a, _, ha, -⟩ := hw j hj hb
    exact ((H.good _).address _ _ _ ha).2
  obtain ⟨M, hM, hMd⟩ := H.exists_depth n₀ ((g n₀).1 + L + 1)
  let u (j : ℕ) : Str := w j ++ List.replicate j true ++ [false]
  let q : Task := (List.range L).map fun j ↦ (if b j then some (u j) else none, r j)
  have hq {j : ℕ} {x : Option Str × ℕ} (h : q[j]? = some x) :
      j < L ∧ x = (if b j then some (u j) else none, r j) := by
    rcases Nat.lt_or_ge j L with hj | hj
    · simp only [q, List.getElem?_map, List.getElem?_range hj, Option.map_some,
        Option.some.injEq] at h
      exact ⟨hj, h.symm⟩
    · rw [List.getElem?_eq_none (by simpa [q] using hj)] at h
      cases h
  have hq' {j : ℕ} (hj : j < L) : q[j]? = some (if b j then some (u j) else none, r j) := by
    simp only [q, List.getElem?_map, List.getElem?_range hj, Option.map_some]
  have hqn {j i : ℕ} {v : Str} (h : q[j]? = some (some v, i)) :
      j < L ∧ b j = true ∧ v = u j ∧ i = r j := by
    obtain ⟨hj, h⟩ := hq h
    cases hb : b j with
    | false => simp [hb] at h
    | true =>
      simp only [hb, ite_true, Prod.mk.injEq, Option.some.injEq] at h
      exact ⟨hj, rfl, h⟩
  let n := encode (m, q, M)
  have hMn : M ≤ n := (Nat.right_le_pair _ _).trans (Nat.right_le_pair m (encode (q, M)))
  have hfit : Fits l (g n) q := by
    refine ⟨fun j v i h ↦ ?_, fun j j' v v' i h h' hne ↦ ?_⟩
    · obtain ⟨hj, hb, rfl, rfl⟩ := hqn h
      have := hd j
      rw [ite_eq_left hb] at this
      refine ⟨this.1, ?_⟩
      have h₁ := hwl hj hb
      have h₂ := H.depth_mono hMn
      simp only [u, List.length_append, List.length_replicate, List.length_singleton]
      omega
    · obtain ⟨hj, hb, rfl, rfl⟩ := hqn h
      obtain ⟨hj', hb', rfl, -⟩ := hqn h'
      have h₁ := hwl hj hb
      have h₂ := hwl hj' hb'
      rcases Nat.lt_or_gt_of_ne hne with hlt | hlt
      · exact not_comparable_address (h₁.trans h₂.symm) hlt
      · exact fun hc ↦ not_comparable_address (h₂.trans h₁.symm) hlt hc.symm
  obtain ⟨k, hk, hkq⟩ := (H.step n).task m q M rfl hfit
  refine ⟨k, fun j ↦ ?_⟩
  have hold (S : Set Str) (h : p j = S) (h' : S = old J q j) :
      Compat (adjoin J l (limitTree J g)) (p j) (𝒜 m k j) :=
    (hk j).mono Set.subset_union_left (h.trans h').superset subset_rfl
  rcases Nat.lt_or_ge j L with hj | hj
  · have hdj := hd j
    have hqj := hq' hj
    cases hb : b j with
    | false =>
      rw [ite_eq_right (by simp [hb])] at hdj
      refine hold _ hdj ?_
      ext t
      simp [old, hqj, hb]
    | true =>
      rw [ite_eq_left hb] at hdj
      rw [hb, ite_eq_left rfl] at hqj
      obtain ⟨hr, hs, hp⟩ := hdj
      obtain ⟨v, huv, hv, hvk⟩ := hkq j _ _ hqj
      obtain ⟨a, s', ha, hs', hss⟩ := hw j hj hb
      obtain ⟨c, hc⟩ := (H.good n).total (r j) v hr hv
      obtain ⟨v', a', hvv, ha', -⟩ := H.exists_later (Nat.le_succ n) hc
      obtain ⟨z, hz⟩ := (H.perfect a').exists_isStem
      have hwv : w j <+: v' := by
        refine List.IsPrefix.trans ?_ (huv.trans hvv)
        simp only [u, List.append_assoc]
        exact List.prefix_append _ _
      have hsz : s j <+: z := hss.trans (hs'.le hz (H.mono (by omega) ha ha' hwv))
      refine ⟨_, .inr ⟨r j, hr, z, mem_of_leaf ha' hz, rfl⟩, ?_, ?_⟩
      · rw [hp]
        exact fun t ht ↦ ⟨ht.1, (ht.2.symm.of_prefix hsz).symm⟩
      · exact (H.below_subset_leaf ha' hz).trans (hvk _ _ hvv ha')
  · refine hold _ (hL j hj) ?_
    have : q[j]? = none := List.getElem?_eq_none (by simpa [q] using hj)
    ext t
    simp [old, this]

/-- **The Sacks property.** The rows chosen at the step `j` cover the product of the new trees. -/
theorem covers (j : ℕ) {c : ℕ → Str} (hc : ∀ i < l, c i ∈ limitTree J g i) :
    ∃ k ∈ (g (j + 1)).2.2, ∀ i < l, c i ∈ B j k i := by
  have hN (i : ℕ) : ∃ n, i < l → ∀ N, n ≤ N →
      ∃ w a s', Leaf (g N) i w a ∧ IsStem (J a) s' ∧ c i <+: s' := by
    by_cases hi : i < l
    · obtain ⟨n, hn⟩ := H.exists_leaf (hc i hi)
      exact ⟨n, fun _ ↦ hn⟩
    · exact ⟨0, fun h ↦ (hi h).elim⟩
  choose ν hν using hN
  have h₁ (i : ℕ) : ∃ v, i < l → v.length = (g j).1 ∧ ∃ w a, v <+: w ∧ Leaf (g (j + 1)) i w a ∧
      c i ∈ J a := by
    by_cases hi : i < l
    · obtain ⟨w, a, s, ha, hs, hcs⟩ := hν i hi _ (le_max_left (ν i) (j + 1))
      obtain ⟨w', a', hw', ha', haa⟩ := H.exists_ancestor (le_max_right (ν i) (j + 1)) ha
      obtain ⟨v, b, hv, hb, -⟩ := H.exists_ancestor (Nat.le_succ j) ha'
      exact ⟨v, fun _ ↦ ⟨((H.good j).address _ _ _ hb).2, w', a', hv, ha',
        (H.perfect a').closed _ (haa (hs.mem (H.perfect a))) _ hcs⟩⟩
    · exact ⟨[], fun h ↦ (hi h).elim⟩
  choose v hv using h₁
  obtain ⟨k, hk, hkc⟩ := (H.step j).sacks.2 ((List.range l).map v) (by simp) (by
    simp only [List.mem_map, List.mem_range]
    rintro _ ⟨i, hi, rfl⟩
    exact (hv i hi).1)
  refine ⟨k, hk, fun i hi ↦ ?_⟩
  obtain ⟨-, w, a, hvw, ha, hca⟩ := hv i hi
  exact hkc i (v i) w a (by simp [List.getElem?_range hi]) hvw ha hca

end IsFusion

end FusionSequence

end TopologyByExample.Forcing.EightModels
