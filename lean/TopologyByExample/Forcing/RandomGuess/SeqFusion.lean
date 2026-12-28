/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Tree
public import TopologyByExample.Forcing.StringMeasure.Points

/-!
# Fusion for the coding forcing

A state at time `k` is a number with a node and a condition which contains the node. A plan gives
for each state a node above it and a finite list of successors of this node with states at time
`k + 1`. The initial segments of the nodes of all states which are reached from a given state form a
tree. We describe the successors of its nodes, and we show that the tree is a condition, if the
strings which it follows alone or omits lie in a light set and are controlled at countably many
points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.RandomGuess

open PartitionTight Encodable
open scoped ENNReal

/-- A node and a list of terms with states. -/
abbrev Plan := Seq × List (Str × ℕ)

variable {𝒱 𝒲 : Set (Set ℕ)} {ι : Type*} {x : ι → ℕ → Bool} {Y : Set ι} {S : Set Str}
  {F E : ℕ → Set ι} {cn : ℕ → Set Seq} {nd : ℕ → Seq} {a : ℕ → ℕ → Plan} {V : ℕ → ℕ → Prop}
  {o i j k m p : ℕ} {s t : Seq} {v w : Str} {l : ι}

/-- The states which are reached from the state `o` along the plan `a`. -/
inductive Reach (a : ℕ → ℕ → Plan) (o : ℕ) : ℕ → ℕ → Prop
  | zero : Reach a o 0 o
  | succ {k i j : ℕ} {v : Str} : Reach a o k i → (v, j) ∈ (a k i).2 → Reach a o (k + 1) j

/-- The initial segments of the nodes of all reached states. -/
def tree (nd : ℕ → Seq) (a : ℕ → ℕ → Plan) (o : ℕ) : Set Seq :=
  {t | ∃ k i, Reach a o k i ∧ t <+: nd i}

/-- The states at time `k` satisfy `V k`, and the plan leads from states to states. -/
structure Fuses (nd : ℕ → Seq) (cn : ℕ → Set Seq) (a : ℕ → ℕ → Plan) (V : ℕ → ℕ → Prop) (o : ℕ) :
    Prop where
  start : V 0 o
  closed : ∀ {k i}, V k i → ∀ s v, s ++ [v] ∈ cn i → s ∈ cn i ∧ v.length = len s.length
  node : ∀ {k i}, V k i → nd i ∈ cn i
  above : ∀ {k i}, V k i → nd i <+: (a k i).1
  next : ∀ {k i j v}, V k i → (v, j) ∈ (a k i).2 →
    V (k + 1) j ∧ nd j = (a k i).1 ++ [v] ∧ cn j ⊆ cn i
  two : ∀ {k i}, V k i → ∃ v w j m, ¬ v = w ∧ (v, j) ∈ (a k i).2 ∧ (w, m) ∈ (a k i).2
  func : ∀ {k i j m v}, V k i → (v, j) ∈ (a k i).2 → (v, m) ∈ (a k i).2 → j = m

/-- Sets closed under removing the last term are closed under initial segments. -/
theorem mem_of_isPrefix {T : Set Seq} (hT : ∀ s v, s ++ [v] ∈ T → s ∈ T) (ht : t ∈ T)
    (hs : s <+: t) : s ∈ T := by
  obtain ⟨r, rfl⟩ := hs
  induction r using List.reverseRecOn with
  | nil => simpa using ht
  | append_singleton r v ih => exact ih (hT _ v (by simpa using ht))

/-- Initial segments of nodes of the tree. -/
theorem prefix_tree (ht : t ∈ tree nd a o) (hs : s <+: t) : s ∈ tree nd a o :=
  let ⟨m, j, hj, htj⟩ := ht
  ⟨m, j, hj, hs.trans htj⟩

/-- Finitely many states are reached at each time. -/
theorem finite_reach (a : ℕ → ℕ → Plan) (o k : ℕ) : {i | Reach a o k i}.Finite := by
  induction k with
  | zero => exact (Set.finite_singleton o).subset fun i hi ↦ by cases hi; rfl
  | succ k ih =>
    refine (ih.biUnion fun i _ ↦ ((a k i).2.map Prod.snd).toFinset.finite_toSet).subset ?_
    rintro j (_ | ⟨hi, hv⟩)
    exact Set.mem_biUnion hi (by simpa using ⟨_, hv⟩)

namespace Fuses

variable (h : Fuses nd cn a V o)

include h

/-- Reached states are states. -/
theorem valid (hi : Reach a o k i) : V k i := by
  induction hi with
  | zero => exact h.start
  | succ _ hv ih => exact (h.next ih hv).1

/-- Reached states with nodes below a common node are equal. -/
theorem unique (hi : Reach a o k i) (hj : Reach a o k j) (h1 : nd i <+: t) (h2 : nd j <+: t) :
    i = j := by
  induction hi generalizing j with
  | zero =>
    cases hj
    rfl
  | @succ k p i v hp hv ih =>
    obtain _ | ⟨hq, hw⟩ := hj
    have hpV := h.valid hp
    have hqV := h.valid hq
    obtain ⟨-, h3, -⟩ := h.next hpV hv
    obtain ⟨-, h4, -⟩ := h.next hqV hw
    rw [h3] at h1
    rw [h4] at h2
    obtain rfl := ih hq (((h.above hpV).trans (List.prefix_append ..)).trans h1)
      (((h.above hqV).trans (List.prefix_append ..)).trans h2)
    have h5 := (List.prefix_of_prefix_length_le h1 h2 (by simp)).eq_of_length (by simp)
    obtain rfl : v = _ := by simpa using h5
    exact h.func hpV hv hw

/-- Reached states have predecessors at all earlier times. -/
theorem ancestor (hj : Reach a o m j) (hk : k ≤ m) :
    ∃ i, Reach a o k i ∧ nd i <+: nd j ∧ cn j ⊆ cn i := by
  induction hj with
  | zero =>
    obtain rfl : k = 0 := by omega
    exact ⟨o, .zero, List.prefix_rfl, subset_rfl⟩
  | @succ m p j v hp hv ih =>
    rcases Nat.lt_or_ge m k with hm | hm
    · obtain rfl : k = m + 1 := by omega
      exact ⟨j, .succ hp hv, List.prefix_rfl, subset_rfl⟩
    · obtain ⟨i, hi, h1, h2⟩ := ih hm
      obtain ⟨-, h3, h4⟩ := h.next (h.valid hp) hv
      exact ⟨i, hi, h1.trans ((h.above (h.valid hp)).trans (h3 ▸ List.prefix_append ..)),
        h4.trans h2⟩

/-- Reached states have successors at all later times. -/
theorem extend (hi : Reach a o k i) (hk : k ≤ m) : ∃ j, Reach a o m j ∧ nd i <+: nd j := by
  induction m, hk using Nat.le_induction with
  | base => exact ⟨i, hi, List.prefix_rfl⟩
  | succ m _ ih =>
    obtain ⟨j, hj, h1⟩ := ih
    have hjV := h.valid hj
    obtain ⟨v, -, p, -, -, hv, -⟩ := h.two hjV
    exact ⟨p, .succ hj hv, h1.trans ((h.above hjV).trans
      ((h.next hjV hv).2.1 ▸ List.prefix_append ..))⟩

/-- The nodes of the tree above a reached state belong to its condition. -/
theorem mem_cn (hi : Reach a o k i) (ht : t ∈ tree nd a o) (hit : nd i <+: t) : t ∈ cn i := by
  obtain ⟨m, j, hj, htj⟩ := ht
  obtain ⟨p, hp, h1⟩ := h.extend hj (le_max_left m k)
  obtain ⟨q, hq, h2, h3⟩ := h.ancestor hp (le_max_right m k)
  obtain rfl := h.unique hi hq (hit.trans (htj.trans h1)) h2
  exact mem_of_isPrefix (fun s v hs ↦ (h.closed (h.valid hi) s v hs).1)
    (h3 (h.node (h.valid hp))) (htj.trans h1)

/-- All nodes of the tree belong to the first condition. -/
theorem tree_subset : tree nd a o ⊆ cn o := by
  rintro t ⟨m, j, hj, htj⟩
  obtain ⟨p, hp, -, h1⟩ := h.ancestor hj (Nat.zero_le m)
  cases hp
  exact mem_of_isPrefix (fun s v hs ↦ (h.closed h.start s v hs).1) (h1 (h.node (h.valid hj))) htj

/-- Each node of the tree above the first node lies between the node of a reached state and the next
node of the plan. -/
theorem locate (ht : t ∈ tree nd a o) (hl : (nd o).length ≤ t.length) :
    ∃ k i, Reach a o k i ∧ nd i <+: t ∧ t <+: (a k i).1 := by
  obtain ⟨m, j, hj, htj⟩ := ht
  induction hj with
  | zero =>
    obtain rfl := htj.eq_of_length (le_antisymm htj.length_le hl)
    exact ⟨0, o, .zero, List.prefix_rfl, h.above h.start⟩
  | @succ m p j v hp hv ih =>
    have hpV := h.valid hp
    obtain ⟨hjV, h1, -⟩ := h.next hpV hv
    by_cases he : t = nd j
    · exact ⟨m + 1, j, .succ hp hv, he ▸ List.prefix_rfl, he ▸ h.above hjV⟩
    · have h2 : t <+: (a m p).1 := by
        rw [h1] at he htj
        exact (List.prefix_concat_iff.mp htj).resolve_left he
      rcases List.prefix_or_prefix_of_prefix (h.above hpV) h2 with h3 | h3
      · exact ⟨m, p, hp, h3, h2⟩
      · exact ih h3

/-- The successors of a node of the tree. -/
theorem succ_cases (hi : Reach a o k i) (h1 : nd i <+: t) (h2 : t <+: (a k i).1)
    (ht : t ++ [v] ∈ tree nd a o) :
    (t = (a k i).1 ∧ ∃ j, (v, j) ∈ (a k i).2) ∨ t ++ [v] <+: (a k i).1 := by
  obtain ⟨m, j, hj, htj⟩ := ht
  obtain ⟨p, hp, h3⟩ := h.extend hj (le_max_left m (k + 1))
  obtain ⟨q, hq, h4, -⟩ := h.ancestor hp (le_max_right m (k + 1))
  obtain _ | ⟨hr, hw⟩ := hq
  rename_i r w
  have hrV := h.valid hr
  obtain ⟨-, h5, -⟩ := h.next hrV hw
  have h6 := htj.trans h3
  rw [h5] at h4
  obtain rfl := h.unique hi hr (h1.trans ((List.prefix_append ..).trans h6))
    ((h.above hrV).trans ((List.prefix_append ..).trans h4))
  rcases h2.length_le.lt_or_eq with h7 | h7
  · exact .inr (List.prefix_of_prefix_length_le h6 ((List.prefix_append ..).trans h4)
      (by simpa using h7))
  · obtain rfl := h2.eq_of_length h7
    have h8 := (List.prefix_of_prefix_length_le h6 h4 (by simp)).eq_of_length (by simp)
    obtain rfl : v = w := by simpa using h8
    exact .inl ⟨rfl, _, hw⟩

/-- The nodes of the plan belong to the tree. -/
theorem plan_mem (hi : Reach a o k i) : (a k i).1 ∈ tree nd a o := by
  have hV := h.valid hi
  obtain ⟨v, -, p, -, -, hv, -⟩ := h.two hV
  exact ⟨k + 1, p, .succ hi hv, (h.next hV hv).2.1 ▸ List.prefix_append ..⟩

/-- The terms of the plan give successors. -/
theorem succ_mem (hi : Reach a o k i) (hv : (v, j) ∈ (a k i).2) :
    (a k i).1 ++ [v] ∈ tree nd a o :=
  ⟨k + 1, j, .succ hi hv, (h.next (h.valid hi) hv).2.1 ▸ List.prefix_rfl⟩

/-- The nodes of the plan are big. -/
theorem big_plan (hi : Reach a o k i) : Big (tree nd a o) (a k i).1 := by
  obtain ⟨v, w, j, m, hvw, hv, hw⟩ := h.two (h.valid hi)
  exact ⟨v, w, hvw, h.succ_mem hi hv, h.succ_mem hi hw⟩

/-- The other nodes are not big. -/
theorem eq_of_big (hi : Reach a o k i) (h1 : nd i <+: t) (h2 : t <+: (a k i).1)
    (hb : Big (tree nd a o) t) : t = (a k i).1 := by
  obtain ⟨v, w, hvw, hv, hw⟩ := hb
  rcases h.succ_cases hi h1 h2 hv with h3 | h3
  · exact h3.1
  rcases h.succ_cases hi h1 h2 hw with h4 | h4
  · exact h4.1
  have h5 := (List.prefix_of_prefix_length_le h3 h4 (by simp)).eq_of_length (by simp)
  exact absurd (by simpa using h5) hvw

/-- Long nodes of the tree lie above reached states of late times. -/
theorem exists_reach (k : ℕ) : ∃ n, (nd o).length ≤ n ∧ ∀ t ∈ tree nd a o, n ≤ t.length →
    ∃ m i, k ≤ m ∧ Reach a o m i ∧ nd i <+: t ∧ t <+: (a m i).1 := by
  obtain ⟨n, hn⟩ : ∃ n, ∀ m ≤ k, ∀ i, Reach a o m i → (nd i).length ≤ n := by
    have := (Set.finite_Iic k).biUnion fun m _ ↦ (finite_reach a o m).image fun i ↦ (nd i).length
    obtain ⟨n, hn⟩ := this.bddAbove
    exact ⟨n, fun m hm i hi ↦ hn (Set.mem_biUnion (Set.mem_Iic.mpr hm) ⟨i, hi, rfl⟩)⟩
  refine ⟨n, hn 0 (Nat.zero_le k) o .zero, fun t ht hl ↦ ?_⟩
  obtain ⟨m, i, hi, h1, h2⟩ := h.locate ht (le_trans (hn 0 (Nat.zero_le k) o .zero) hl)
  refine ⟨m, i, ?_, hi, h1, h2⟩
  by_contra! hm
  obtain ⟨v, -, p, -, -, hv, -⟩ := h.two (h.valid hi)
  have h3 := hn (m + 1) hm p (.succ hi hv)
  rw [(h.next (h.valid hi) hv).2.1] at h3
  have h4 := h2.length_le
  simp only [List.length_append, List.length_singleton] at h3
  omega

/-- Long nodes of the tree lie above a reached state of the time `k`. -/
theorem exists_at (k : ℕ) : ∃ n, ∀ t ∈ tree nd a o, n ≤ t.length → ∃ i, Reach a o k i ∧
    nd i <+: t := by
  obtain ⟨n, -, hn⟩ := h.exists_reach k
  refine ⟨n, fun t ht hl ↦ ?_⟩
  obtain ⟨m, i, hk, hi, h1, -⟩ := hn t ht hl
  obtain ⟨j, hj, h2, -⟩ := h.ancestor hi hk
  exact ⟨j, hj, h2.trans h1⟩

end Fuses

/-- The tree is arithmetical in the plan. -/
theorem ar_tree (h𝒲 : ArithClosed 𝒲) (hn : Ar 𝒲 fun p : ℕ × Seq ↦ nd p.1 = p.2)
    (ha : Ar 𝒲 fun p : (ℕ × ℕ) × Plan ↦ a p.1.1 p.1.2 = p.2) :
    Ar 𝒲 fun t ↦ t ∈ tree nd a o := by
  have key (k i : ℕ) : Reach a o k i ↔ ∃ L : List ℕ, L[0]? = some o ∧ L[k]? = some i ∧
      ∀ m : ℕ, m < k → ∃ (j p : ℕ) (b : Plan) (v : Str), L[m]? = some j ∧ L[m + 1]? = some p ∧
        a m j = b ∧ (v, p) ∈ b.2 := by
    constructor
    · intro hi
      suffices ∃ L : List ℕ, L.length = k + 1 ∧ L[0]? = some o ∧ L[k]? = some i ∧
          ∀ m : ℕ, m < k → ∃ (j p : ℕ) (b : Plan) (v : Str), L[m]? = some j ∧
            L[m + 1]? = some p ∧ a m j = b ∧ (v, p) ∈ b.2 from
        this.imp fun L hL ↦ hL.2
      induction hi with
      | zero => exact ⟨[o], rfl, rfl, rfl, fun m hm ↦ by omega⟩
      | @succ k i j v _ hv ih =>
        obtain ⟨L, hl, h0, hk, hL⟩ := ih
        refine ⟨L ++ [j], by simp [hl], ?_, ?_, fun m hm ↦ ?_⟩
        · rwa [List.getElem?_append_left (by omega)]
        · rw [List.getElem?_append_right (by omega)]
          simp [hl]
        · rcases Nat.lt_succ_iff_lt_or_eq.mp hm with hm | rfl
          · obtain ⟨p, q, b, w, h1, h2, h3⟩ := hL m hm
            exact ⟨p, q, b, w, by rwa [List.getElem?_append_left (by omega)],
              by rwa [List.getElem?_append_left (by omega)], h3⟩
          · refine ⟨i, j, _, v, by rwa [List.getElem?_append_left (by omega)], ?_, rfl, hv⟩
            rw [List.getElem?_append_right (by omega)]
            simp [hl]
    · rintro ⟨L, h0, hk, hL⟩
      induction k generalizing i with
      | zero =>
        obtain rfl : o = i := by simpa [h0] using hk
        exact .zero
      | succ k ih =>
        obtain ⟨j, p, b, v, h1, h2, rfl, h3⟩ := hL k (by omega)
        obtain rfl : p = i := by simpa [h2] using hk
        exact .succ (ih j h1 fun m hm ↦ hL m (by omega)) h3
  obtain ⟨P, hP, hPn⟩ : ∃ P : ℕ × Seq → Prop, Ar 𝒲 P ∧ ∀ i s, nd i = s ↔ P (i, s) :=
    ⟨_, hn, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨A, hA, hAa⟩ : ∃ A : (ℕ × ℕ) × Plan → Prop, Ar 𝒲 A ∧ ∀ i j b, a i j = b ↔ A ((i, j), b) :=
    ⟨_, ha, fun _ _ _ ↦ Iff.rfl⟩
  have : Ar 𝒲 fun t : Seq ↦ ∃ (k i : ℕ) (s : Seq), P (i, s) ∧ t <+: s ∧
      ∃ L : List ℕ, L[0]? = some o ∧ L[k]? = some i ∧ ∀ m : ℕ, m < k →
        ∃ (j p : ℕ) (b : Plan) (v : Str), L[m]? = some j ∧ L[m + 1]? = some p ∧
          A ((m, j), b) ∧ (v, p) ∈ b.2 := by
    arith h𝒲 [hP, hA]
  refine this.of_iff fun t ↦ ?_
  simp only [tree, Set.mem_ofPred_eq, key, hAa]
  constructor
  · rintro ⟨k, i, s, h1, h2, h3⟩
    exact ⟨k, i, h3, (hPn _ _).mpr h1 ▸ h2⟩
  · rintro ⟨k, i, h1, h2⟩
    exact ⟨k, i, _, (hPn _ _).mp rfl, h2, h1⟩

/-- The terms which the plan follows alone or omits lie in `S`. They avoid the points in `F k`, and
the terms at big nodes contain the points in `E k ∩ Y`. The conditions avoid the points in `E k`
outside `Y`. -/
structure Controls (x : ι → ℕ → Bool) (Y : Set ι) (S : Set Str) (F E : ℕ → Set ι)
    (nd : ℕ → Seq) (cn : ℕ → Set Seq) (a : ℕ → ℕ → Plan) (V : ℕ → ℕ → Prop) : Prop where
  term : ∀ {k i}, V k i → ∀ (m : ℕ) (v : Str), (nd i).length ≤ m → (a k i).1[m]? = some v →
    v ∈ S ∧ ∀ l ∈ F k, v ≠ lab (x l) m
  miss : ∀ {k i}, V k i → ∀ v : Str, v.length = len (a k i).1.length → (∀ j, (v, j) ∉ (a k i).2) →
    v ∈ S ∧ ∀ l ∈ F k, v ≠ lab (x l) (a k i).1.length
  keep : ∀ {k i}, V k i → ∀ l ∈ E k, l ∈ Y → ∃ j, (lab (x l) (a k i).1.length, j) ∈ (a k i).2
  drop : ∀ {k i}, V k i → ∀ l ∈ E k, l ∉ Y → ∃ n, cn i ⊆ avoid (cn i) (x l) n

/-- The point belongs to almost all members of the sequence. -/
def Finally (F : ℕ → Set ι) (l : ι) : Prop := ∃ k, ∀ m ≥ k, l ∈ F m

/-- **Fusion.** The tree of the reached states is a condition. -/
theorem Fuses.isCond (h : Fuses nd cn a V o) (hc : Controls x Y S F E nd cn a V)
    (hS : Small 𝒱 S) (hx : ∀ l, Passes (x l) S ∨ Finally F l ∨ Finally E l) :
    IsCond 𝒱 x Y (tree nd a o) := by
  have hterm {k i t v} (hi : Reach a o k i) (h1 : nd i <+: t) (h2 : t <+: (a k i).1)
      (hb : ¬ Big (tree nd a o) t) (hv : t ++ [v] ∈ tree nd a o) :
      v ∈ S ∧ ∀ l ∈ F k, v ≠ lab (x l) t.length := by
    refine hc.term (h.valid hi) _ _ h1.length_le ?_
    rcases h.succ_cases hi h1 h2 hv with ⟨rfl, -⟩ | ⟨r, hr⟩
    · exact absurd (h.big_plan hi) hb
    · rw [← hr]
      simp
  have hmiss {k i t v} (hi : Reach a o k i) (h1 : nd i <+: t) (h2 : t <+: (a k i).1)
      (hb : Big (tree nd a o) t) (hl : v.length = len t.length) (hv : t ++ [v] ∉ tree nd a o) :
      v ∈ S ∧ ∀ l ∈ F k, v ≠ lab (x l) t.length := by
    obtain rfl := h.eq_of_big hi h1 h2 hb
    exact hc.miss (h.valid hi) v hl fun j hj ↦ hv (h.succ_mem hi hj)
  have hpass {y : ℕ → Bool} (hy : Passes y S) : ∃ n : ℕ, ∀ j, n ≤ j → lab y j ∉ S := by
    obtain ⟨n, hn⟩ := hy
    exact ⟨n, fun j hj ↦ hn _ (hj.trans (le_len j).le)⟩
  refine ⟨⟨0, o, .zero, List.nil_prefix⟩, fun s v hs ↦ ⟨prefix_tree hs (List.prefix_append ..),
    (h.closed h.start s v (h.tree_subset hs)).2⟩, fun s hs ↦ ?_, ⟨S, hS, (nd o).length,
      fun s hs hl v ↦ ?_⟩, fun l hl ↦ ?_, fun l hl ↦ ?_⟩
  · obtain ⟨m, j, hj, hsj⟩ := hs
    exact ⟨_, h.plan_mem hj, hsj.trans (h.above (h.valid hj)), h.big_plan hj⟩
  · obtain ⟨k, i, hi, h1, h2⟩ := h.locate hs hl
    exact ⟨fun hb hv ↦ (hterm hi h1 h2 hb hv).1, fun hb hv hn ↦ (hmiss hi h1 h2 hb hv hn).1⟩
  · rcases hx l with hp | ⟨k, hk⟩ | ⟨k, hk⟩
    · obtain ⟨n, hn⟩ := hpass hp
      refine ⟨n + (nd o).length, fun s hs hns hb hv ↦ ?_⟩
      obtain ⟨k, i, hi, h1, h2⟩ := h.locate hs (by omega)
      exact hn _ (by omega) (hterm hi h1 h2 hb hv).1
    · obtain ⟨n, -, hn⟩ := h.exists_reach k
      refine ⟨n, fun s hs hns hb hv ↦ ?_⟩
      obtain ⟨m, i, hm, hi, h1, h2⟩ := hn s hs hns
      exact (hterm hi h1 h2 hb hv).2 l (hk m hm) rfl
    · obtain ⟨n, hn⟩ := h.exists_at k
      have hex (i : ℕ) : ∃ e, Reach a o k i → cn i ⊆ avoid (cn i) (x l) e := by
        by_cases hi : Reach a o k i
        · obtain ⟨e, he⟩ := hc.drop (h.valid hi) l (hk k le_rfl) hl
          exact ⟨e, fun _ ↦ he⟩
        · exact ⟨0, fun h ↦ (hi h).elim⟩
      choose e he using hex
      obtain ⟨b, hb⟩ := ((finite_reach a o k).image e).bddAbove
      refine ⟨n + b, fun s hs hns _ hv ↦ ?_⟩
      obtain ⟨i, hi, h1⟩ := hn s hs (by omega)
      have h2 := he i hi (h.mem_cn hi hv (h1.trans (List.prefix_append ..)))
      have h3 : e i ≤ b := hb ⟨i, hi, rfl⟩
      exact h2.2 s.length (by omega) (by simp)
  · rcases hx l with hp | ⟨k, hk⟩ | ⟨k, hk⟩
    · obtain ⟨n, hn⟩ := hpass hp
      refine ⟨n + (nd o).length, fun s hs hns hb ↦ ?_⟩
      by_contra hv
      obtain ⟨k, i, hi, h1, h2⟩ := h.locate hs (by omega)
      exact hn _ (by omega) (hmiss hi h1 h2 hb (length_lab ..) hv).1
    · obtain ⟨n, -, hn⟩ := h.exists_reach k
      refine ⟨n, fun s hs hns hb ↦ ?_⟩
      by_contra hv
      obtain ⟨m, i, hm, hi, h1, h2⟩ := hn s hs hns
      exact (hmiss hi h1 h2 hb (length_lab ..) hv).2 l (hk m hm) rfl
    · obtain ⟨n, -, hn⟩ := h.exists_reach k
      refine ⟨n, fun s hs hns hb ↦ ?_⟩
      obtain ⟨m, i, hm, hi, h1, h2⟩ := hn s hs hns
      obtain rfl := h.eq_of_big hi h1 h2 hb
      obtain ⟨j, hj⟩ := hc.keep (h.valid hi) l (hk m hm) hl
      exact h.succ_mem hi hj

end TopologyByExample.Forcing.RandomGuess
