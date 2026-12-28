/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.States
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Data.Set.Finite.List

/-!
# Nodes which are kept for a point

Let a tree read a sequence of tests. From some level on, we choose for every string `z`, every node
and every sequence of values a set of successors with their values, such that the measure of the
nodes which fit the string and the values does not become too small. The nodes obtained in this way
from given nodes at the first level are the nodes which are kept for `z`.

At each level the strings for which this is not possible, the fixed points of the chosen sets of
labels and the chosen values form one test which is small for a rate which does not depend on the
tree. If none of these tests is bad for a point, then the nodes which are kept for the point form
a tree, with large sets of labels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.MeasuredQSet

open PartitionTight CreatureQSet RandomKept PointKept Filter
open RandomGuess hiding Le
open scoped ENNReal

/-- A tree which reads a sequence of tests, a level `l`, for each level `i` the length `lv i` of the
nodes and the length `ht i` of the strings under consideration, the nodes and values `St` which are
given for each string at the level `l`, and a choice `cf` of successors and values. -/
structure Run where
  /-- The first level. -/
  l : ℕ
  /-- The sets of labels of the tree. -/
  O : List ℕ → Finset ℕ
  /-- The tests which are decided by the nodes. -/
  dec : List ℕ → ℕ → Test → Prop
  /-- The length of the nodes which decide the tests under consideration. -/
  lv : ℕ → ℕ
  /-- A bound for the length of the strings in these tests. -/
  ht : ℕ → ℕ
  /-- The nodes and values at the first level. -/
  St : Str → List ℕ → List (List ℕ) → Prop
  /-- The choice of the successors and their values. -/
  cf : ℕ → Str → List ℕ → List (List ℕ) → List (ℕ × List ℕ)

variable {B : ℕ → ℕ → Finset ℕ → Prop} {F : ℕ → Finset ℕ → Set ℕ} {κ E : ℕ} {D : Run}

/-- The requirements for the data. -/
structure Run.Valid (B : ℕ → ℕ → Finset ℕ → Prop) (κ E : ℕ) (D : Run) : Prop where
  reads : ReadsT D.O D.dec κ E
  one_le : 1 ≤ D.l
  le_pow : κ ≤ 2 ^ D.l
  gro_le : ∀ i ≥ D.l, gro i ≤ Num.C i
  lab : ∀ u, ∀ d ∈ D.O u, d < labels u.length
  lv_mono : Monotone D.lv
  le_lv : ∀ i ≥ D.l, i ≤ D.lv i
  decided : ∀ i ≥ D.l, Decided D.dec (bd i) (D.lv i)
  ht_mono : Monotone D.ht
  bd_le : ∀ i ≥ D.l, bd i ≤ D.ht i
  short : ∀ i ≥ D.l, ∀ w : List ℕ, w.length = D.lv i → ∀ m < bd i, ∀ t, D.dec w m t →
    (∀ s ∈ t.1, s.length ≤ D.ht i) ∧ ∀ q s v, (q, s, v) ∈ t.2 → s.length ≤ D.ht i
  start : ∀ {z u s}, D.St z u s → Full u ∧ u.length = D.l ∧ s.length = D.l
  start_unique : ∀ {z u s s'}, D.St z u s → D.St z u s' → s = s'
  start_congr : ∀ {z z' : Str} {u s}, z <+: z' → D.ht D.l ≤ z.length → (D.St z u s ↔ D.St z' u s)
  next : ∀ i ≥ D.l, ∀ z u s, (∃ c, IsNext B D.O D.dec (D.lv (i + 1)) i z u s c) →
    IsNext B D.O D.dec (D.lv (i + 1)) i z u s (D.cf i z u s)
  next_nil : ∀ i ≥ D.l, ∀ z u s, (¬ ∃ c, IsNext B D.O D.dec (D.lv (i + 1)) i z u s c) →
    D.cf i z u s = []

namespace Run

/-- The successors which are chosen for the string `z`. -/
def succ (D : Run) (z : Str) (u : List ℕ) (s : List (List ℕ)) : List (ℕ × List ℕ) :=
  D.cf u.length (z.take (D.ht (u.length + 1))) u s

/-- The nodes which are kept for the string `z`, with their values. -/
inductive Kept (D : Run) (z : Str) : List ℕ → List (List ℕ) → Prop
  | start {u s} : D.St z u s → Kept D z u s
  | next {u s d v} : Kept D z u s → (d, v) ∈ D.succ z u s → Kept D z (app u d) (s ++ [v])

variable {z z' : Str} {u : List ℕ} {s s' : List (List ℕ)} {i : ℕ}

/-- The chosen successors are good, or there are none. -/
theorem Valid.succ_cases (h : D.Valid B κ E) (hu : D.l ≤ u.length) :
    IsNext B D.O D.dec (D.lv (u.length + 1)) u.length (z.take (D.ht (u.length + 1))) u s
      (D.succ z u s) ∨ D.succ z u s = [] := by
  by_cases hc : ∃ c, IsNext B D.O D.dec (D.lv (u.length + 1)) u.length
      (z.take (D.ht (u.length + 1))) u s c
  · exact .inl (h.next _ hu _ _ _ hc)
  · exact .inr (h.next_nil _ hu _ _ _ hc)

/-- Kept nodes are sequences of labels, and there are values for all levels. -/
theorem Valid.kept_full (h : D.Valid B κ E) (hk : D.Kept z u s) :
    Full u ∧ D.l ≤ u.length ∧ s.length = u.length := by
  induction hk with
  | start hs => exact ⟨(h.start hs).1, (h.start hs).2.1.ge, (h.start hs).2.2.trans
      (h.start hs).2.1.symm⟩
  | @next u s d v hk hd ih =>
    obtain ⟨h1, h2, h3⟩ := ih
    refine ⟨fun i e he ↦ ?_, by rw [length_app]; omega, by simp [h3]⟩
    rcases Nat.lt_or_ge i u.length with hi | hi
    · rw [app, List.getElem?_append_left hi] at he
      exact h1 i e he
    · have hlt := (List.getElem?_eq_some_iff.mp he).1
      rw [length_app] at hlt
      obtain rfl : i = u.length := by omega
      rw [app, List.getElem?_concat_length, Option.some.injEq] at he
      subst he
      rcases h.succ_cases (z := z) (s := s) h2 with hc | hc
      · exact h.lab u d (hc.sub _ hd)
      · rw [hc] at hd
        exact absurd hd List.not_mem_nil

/-- A kept node above the first level is a successor of a kept node. -/
theorem Valid.kept_app (h : D.Valid B κ E) (hu : D.l ≤ u.length) {d : ℕ} :
    D.Kept z (app u d) s' ↔ ∃ s v, s' = s ++ [v] ∧ D.Kept z u s ∧ (d, v) ∈ D.succ z u s := by
  constructor
  · intro hk
    generalize hw : app u d = w at hk
    cases hk with
    | start hs =>
      have := (h.start hs).2.1
      rw [← hw, length_app] at this
      omega
    | @next u' s d' v hk hd =>
      obtain ⟨rfl, hd'⟩ := List.append_inj' hw rfl
      obtain rfl : d = d' := by simpa using hd'
      exact ⟨s, v, rfl, hk, hd⟩
  · rintro ⟨s, v, rfl, hk, hd⟩
    exact hk.next hd

/-- The kept nodes of the first level are the given ones. -/
theorem Valid.kept_start (h : D.Valid B κ E) (hu : u.length = D.l) :
    D.Kept z u s ↔ D.St z u s := by
  refine ⟨fun hk ↦ ?_, .start⟩
  cases hk with
  | start hs => exact hs
  | next hk hd =>
    have := (h.kept_full hk).2.1
    rw [length_app] at hu
    omega

private theorem exists_app (hu : D.l + 1 ≤ u.length) : ∃ u' d, u = app u' d := by
  have hne : u ≠ [] := by rintro rfl; simp at hu
  exact ⟨_, _, (List.dropLast_append_getLast hne).symm⟩

/-- Induction on the length of nodes above the first level. -/
theorem node_induction {P : List ℕ → Prop} (h0 : ∀ u, u.length = D.l → P u)
    (h1 : ∀ u d, D.l ≤ u.length → P u → P (app u d)) (hu : D.l ≤ u.length) : P u := by
  obtain ⟨n, hn⟩ : ∃ n, u.length = D.l + n := ⟨u.length - D.l, by omega⟩
  induction n generalizing u with
  | zero => exact h0 u hn
  | succ n ih =>
    obtain ⟨u', d, rfl⟩ := exists_app (D := D) (u := u) (by omega)
    rw [length_app] at hn
    exact h1 u' d (by omega) (ih (by omega) (by omega))

/-- The values at a kept node are determined by the string. -/
theorem Valid.kept_unique (h : D.Valid B κ E) (hk : D.Kept z u s) (hk' : D.Kept z u s') :
    s = s' := by
  refine node_induction (D := D) (P := fun u ↦ ∀ s s', D.Kept z u s → D.Kept z u s' → s = s')
    (fun u hu s s' h1 h2 ↦ ?_) (fun u d hu ih s s' h1 h2 ↦ ?_) (h.kept_full hk).2.1 s s' hk hk'
  · exact h.start_unique ((h.kept_start hu).mp h1) ((h.kept_start hu).mp h2)
  · obtain ⟨s, v, rfl, h3, h4⟩ := (h.kept_app hu).mp h1
    obtain ⟨s', v', rfl, h5, h6⟩ := (h.kept_app hu).mp h2
    obtain rfl := ih s s' h3 h5
    rcases h.succ_cases (z := z) (s := s) hu with hc | hc
    · have := List.inj_on_of_nodup_map hc.nodup h4 h6 rfl
      rw [(Prod.mk.inj this).2]
    · rw [hc] at h4
      exact absurd h4 List.not_mem_nil

/-- Longer strings have the same successors. -/
theorem succ_congr (hz : z <+: z') (hl : D.ht (u.length + 1) ≤ z.length) :
    D.succ z u s = D.succ z' u s := by
  obtain ⟨w, rfl⟩ := hz
  rw [succ, succ, List.take_append_of_le_length hl]

/-- Longer strings have the same kept nodes. -/
theorem Valid.kept_congr (h : D.Valid B κ E) (hz : z <+: z') (hu : D.l ≤ u.length)
    (hl : D.ht u.length ≤ z.length) : D.Kept z u s ↔ D.Kept z' u s := by
  refine node_induction (D := D) (P := fun u ↦ D.ht u.length ≤ z.length → ∀ s,
    (D.Kept z u s ↔ D.Kept z' u s)) (fun u hu hl s ↦ ?_) (fun u d hu ih hl s ↦ ?_) hu hl s
  · rw [h.kept_start hu, h.kept_start hu, h.start_congr hz (hu ▸ hl)]
  · rw [length_app] at hl
    rw [h.kept_app hu, h.kept_app hu]
    refine exists_congr fun s ↦ exists_congr fun v ↦ and_congr_right fun _ ↦ ?_
    rw [ih ((h.ht_mono (Nat.le_succ _)).trans hl), succ_congr hz hl]

/-! ### The tests -/

/-- The set of the chosen labels. -/
def labs (c : List (ℕ × List ℕ)) : Finset ℕ := (c.map Prod.fst).toFinset

/-- The points which have to be caught for the choice `c`: the chosen values and, if the set of
labels is big, its fixed points. -/
def Pts (B : ℕ → ℕ → Finset ℕ → Prop) (F : ℕ → Finset ℕ → Set ℕ) (i : ℕ) (c : List (ℕ × List ℕ))
    (v : ℕ) : Prop := (∃ p ∈ c, v ∈ p.2) ∨ (c ≠ [] ∧ B i 0 (labs c) ∧ v ∈ F i (labs c))

/-- The test at the level `i`. -/
def IsTst (B : ℕ → ℕ → Finset ℕ → Prop) (F : ℕ → Finset ℕ → Set ℕ) (D : Run) (i : ℕ) (t : Test) :
    Prop :=
  (∀ z, z ∈ t.1 ↔ z.length = D.ht (i + 1) ∧ Meets D.O D.dec (D.lv (i + 1)) i z) ∧
    ∀ q z v, (q, z, v) ∈ t.2 ↔ q = i ∧ z.length = D.ht (i + 1) ∧
      ∃ u s, u.length = i ∧ D.Kept z u s ∧ Pts B F i (D.succ z u s) v

/-- A bound for the number of points in the tests. -/
def ptsWidth (E i : ℕ) : ℕ := nodes i * ((i + 2) * maxWidth E i)

/-- The bound for the number of points is narrow. -/
theorem narrow_ptsWidth (E : ℕ) : Narrow (ptsWidth E) :=
  narrow_nodes.mul (((narrow_two_pow 1).mono (.of_forall fun j ↦ by
    rw [pow_one]
    exact Nat.lt_two_pow_self.le)).mul (narrow_width E))

/-- The fixed points of big sets of labels. -/
structure Fixes (B : ℕ → ℕ → Finset ℕ → Prop) (F : ℕ → Finset ℕ → Set ℕ) : Prop where
  lt : ∀ i O, ∀ v ∈ F i O, v < Num.P i
  card : ∀ i O, B i 0 O → (F i O).encard ≤ patt i

private theorem encard_iUnion_le' {ι : Type*} {T : Set ι} {a b : ℕ} (hT : T.encard ≤ a)
    {f : ι → Set ℕ} (hf : ∀ x ∈ T, (f x).encard ≤ b) : (⋃ x ∈ T, f x).encard ≤ (a * b : ℕ) := by
  have hfin : T.Finite := Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) hT)
  rw [hfin.encard_eq_coe_toFinset_card, Nat.cast_le] at hT
  have h1 : (⋃ x ∈ T, f x) = ⋃ x ∈ hfin.toFinset, f x := by simp
  rw [h1]
  refine (Finset.set_encard_biUnion_le _ _).trans ((Finset.sum_le_card_nsmul _ _ (b : ℕ∞)
    fun x hx ↦ hf x (hfin.mem_toFinset.mp hx)).trans ?_)
  rw [nsmul_eq_mul]
  exact_mod_cast Nat.mul_le_mul_right _ hT

/-- There are few points at a node. -/
theorem Valid.encard_pts_le (h : D.Valid B κ E) (hF : Fixes B F) (hu : D.l ≤ u.length)
    (hE : E ≤ u.length) (hs : s.length = u.length) :
    {v | Pts B F u.length (D.succ z u s) v}.encard ≤
      (patt u.length + labels u.length * ((u.length + 1) * maxWidth E u.length) : ℕ) := by
  rcases h.succ_cases (z := z) (s := s) hu with hc | hc
  swap
  · have : {v | Pts B F u.length (D.succ z u s) v} = ∅ :=
      Set.eq_empty_iff_forall_notMem.mpr fun v hv ↦ by
        rcases hv with ⟨p, hp, -⟩ | ⟨hne, -⟩
        · rw [hc] at hp
          exact absurd hp List.not_mem_nil
        · exact hne hc
    rw [this, Set.encard_empty]
    exact zero_le
  generalize hce : D.succ z u s = c at hc
  have h1 : {v | Pts B F u.length c v} ⊆ {v | B u.length 0 (labs c) ∧ v ∈ F u.length (labs c)} ∪
      ⋃ p ∈ {p | p ∈ c}, {v | v ∈ p.2} := by
    rintro v (⟨p, hp, hv⟩ | ⟨-, hB, hv⟩)
    · exact .inr (Set.mem_biUnion hp hv)
    · exact .inl ⟨hB, hv⟩
  refine (Set.encard_le_encard h1).trans ((Set.encard_union_le _ _).trans ?_)
  rw [Nat.cast_add]
  refine add_le_add ?_ (encard_iUnion_le' ?_ fun p hp ↦ hc.encard_le h.reads hs hE hp)
  · by_cases hB : B u.length 0 (labs c)
    · refine (Set.encard_le_encard ?_).trans (hF.card _ _ hB)
      exact fun v hv ↦ hv.2
    · simp [hB]
  · have h2 : {p | p ∈ c}.encard = (Prod.fst '' {p | p ∈ c}).encard :=
      (Set.InjOn.encard_image fun p hp q hq hpq ↦ List.inj_on_of_nodup_map hc.nodup hp hq hpq).symm
    rw [h2]
    refine (Set.encard_le_encard (t := (Finset.range (labels u.length) : Set ℕ)) ?_).trans
      (by rw [Set.encard_coe_eq_coe_finsetCard, Finset.card_range])
    rintro _ ⟨p, hp, rfl⟩
    exact Finset.mem_coe.mpr (Finset.mem_range.mpr (h.lab u _ (hc.sub p hp)))

/-- **The tests are small** for a rate which depends only on the rate of the given tests. -/
theorem exists_rate (E : ℕ) : ∃ E', ∀ {B : ℕ → ℕ → Finset ℕ → Prop} {F : ℕ → Finset ℕ → Set ℕ}
    {κ : ℕ} {D : Run}, D.Valid B κ E → Fixes B F → ∀ {i : ℕ}, D.l ≤ i → ∀ {t : Test},
      IsTst B F D i t → Small E' i t := by
  obtain ⟨E', hE, h'⟩ := (narrow_ptsWidth E).exists_le_width E
  refine ⟨E', fun {B F κ D} h hF {i} hi {t} ht ↦ ⟨?_, fun q z v hq ↦ ?_, fun q hq w ↦ ?_⟩⟩
  · have h1 : {z | z ∈ t.1} = {z | z.length = D.ht (i + 1) ∧
      Meets D.O D.dec (D.lv (i + 1)) i z} := Set.ext ht.1
    rw [h1]
    exact h.reads.weight_meets_le (h.le_pow.trans (Nat.pow_le_pow_right two_pos hi))
      ((h.bd_le i hi).trans (h.ht_mono (Nat.le_succ i)))
  · obtain ⟨rfl, hz, u, s, hu, hk, hp⟩ := (ht.2 q z v).mp hq
    refine ⟨le_rfl, ?_⟩
    rcases hp with ⟨p, hp, hv⟩ | ⟨-, -, hv⟩
    · subst hu
      rcases h.succ_cases (z := z) (s := s) hi with hc | hc
      · have hs := (h.kept_full hk).2.2
        by_contra hlt
        have h1 : ¬ ∃ w, Fits D.dec (bd (u.length + 1)) (s ++ [p.2])
            (z.take (D.ht (u.length + 1))) w := by
          rintro ⟨w, hw⟩
          obtain ⟨m, -, t', ht', s', hs', -⟩ := (hw.2 u.length (by simp [hs]) v).mp (by
            rw [← hs, List.getElem?_concat_length]
            exact hv)
          exact hlt (h.reads.level ht' hs').2
        exact h1 (hc.exists_fits h.reads hp)
      · rw [hc] at hp
        exact absurd hp List.not_mem_nil
    · exact hF.lt _ _ v hv
  · by_cases hqi : q = i
    swap
    · have : fib t q w = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun v ⟨s, hs, _⟩ ↦
        hqi ((ht.2 q s v).mp hs).1
      rw [this, Set.encard_empty]
      exact zero_le
    subst hqi
    refine le_trans ?_ (Nat.cast_le.mpr (h' q hq))
    let z := w.take (D.ht (q + 1))
    have h1 : fib t q w ⊆ ⋃ u ∈ {u | Full u ∧ u.length = q},
        {v | ∃ s, D.Kept z u s ∧ Pts B F q (D.succ z u s) v} := by
      rintro v ⟨z', hz', hw⟩
      obtain ⟨-, hl, u, s, hu, hk, hp⟩ := (ht.2 q z' v).mp hz'
      obtain rfl : z' = z := by rw [List.prefix_iff_eq_take.mp hw, hl]
      exact Set.mem_biUnion (x := u) ⟨(h.kept_full hk).1, hu⟩ ⟨s, hk, hp⟩
    refine (Set.encard_le_encard h1).trans ((encard_iUnion_le' (encard_full_le q)
      (b := patt q + labels q * ((q + 1) * maxWidth E q)) fun u hu ↦ ?_).trans (Nat.cast_le.mpr ?_))
    · obtain ⟨-, rfl⟩ := hu
      by_cases hk : ∃ s, D.Kept z u s
      · obtain ⟨s, hk⟩ := hk
        refine (Set.encard_le_encard ?_).trans (h.encard_pts_le (z := z) hF hi (hE.trans hq)
          (h.kept_full hk).2.2)
        rintro v ⟨s', hk', hp⟩
        exact h.kept_unique hk' hk ▸ hp
      · have : {v | ∃ s, D.Kept z u s ∧ Pts B F u.length (D.succ z u s) v} = ∅ :=
          Set.eq_empty_iff_forall_notMem.mpr fun v ⟨s, hs, _⟩ ↦ hk ⟨s, hs⟩
        rw [this, Set.encard_empty]
        exact zero_le
    · have hp1 : 1 ≤ patt q := by unfold patt; omega
      have hw1 : 1 ≤ maxWidth E q := Nat.two_pow_pos _
      have hl1 := labels_pos q
      rw [ptsWidth, nodes, Finset.prod_range_succ]
      generalize (∏ j ∈ Finset.range q, labels j) = a
      generalize labels q = b at hl1
      generalize patt q = c at hp1
      generalize maxWidth E q = d at hw1
      have h2 : c + b * ((q + 1) * d) ≤ b * c * (q + 1) * ((q + 2) * d) := by
        have h3 : c ≤ b * c * (q + 1) * d := by
          calc c = 1 * c * 1 * 1 := by ring
            _ ≤ _ := by gcongr <;> omega
        have h4 : b * ((q + 1) * d) ≤ b * c * (q + 1) * ((q + 1) * d) := by
          calc b * ((q + 1) * d) = b * 1 * 1 * ((q + 1) * d) := by ring
            _ ≤ _ := by gcongr; omega
        calc _ ≤ b * c * (q + 1) * d + b * c * (q + 1) * ((q + 1) * d) := add_le_add h3 h4
          _ = _ := by ring
      calc a * (c + b * ((q + 1) * d)) ≤ a * (b * c * (q + 1) * ((q + 2) * d)) :=
            Nat.mul_le_mul_left _ h2
        _ = _ := by ring

/-- Tests at all levels exist. -/
theorem Valid.exists_isTst (h : D.Valid B κ E) (hF : Fixes B F) (hi : D.l ≤ i) :
    ∃ t, IsTst B F D i t := by
  classical
  have hf : {z : Str | z.length = D.ht (i + 1)}.Finite := List.finite_length_eq _ _
  have h1 : {z : Str | z.length = D.ht (i + 1) ∧ Meets D.O D.dec (D.lv (i + 1)) i z}.Finite :=
    hf.subset fun z hz ↦ hz.1
  have h2 : {p : Str × ℕ | p.1.length = D.ht (i + 1) ∧ ∃ u s, u.length = i ∧ D.Kept p.1 u s ∧
      Pts B F i (D.succ p.1 u s) p.2}.Finite := by
    have h3 : ∀ z : Str, {v | ∃ u s, u.length = i ∧ D.Kept z u s ∧
        Pts B F i (D.succ z u s) v}.Finite := by
      intro z
      have hfu : {u : List ℕ | Full u ∧ u.length = i}.Finite := Set.encard_ne_top_iff.mp
        (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (encard_full_le i))
      refine (hfu.biUnion (t := fun u ↦ {v | ∃ s, D.Kept z u s ∧ Pts B F i (D.succ z u s) v})
        fun u hu ↦ ?_).subset ?_
      · by_cases hk : ∃ s, D.Kept z u s
        · obtain ⟨s, hk⟩ := hk
          have h4 : {v | Pts B F i (D.succ z u s) v}.Finite := by
            have h5 : {v | v ∈ F i (labs (D.succ z u s))}.Finite :=
              (Set.finite_lt_nat (Num.P i)).subset fun v hv ↦ hF.lt _ _ v hv
            refine ((D.succ z u s).finite_toSet.biUnion (t := fun p ↦ {v | v ∈ p.2})
              fun p _ ↦ p.2.finite_toSet).union h5 |>.subset ?_
            rintro v (⟨p, hp, hv⟩ | ⟨-, -, hv⟩)
            · exact .inl (Set.mem_biUnion (x := p) hp hv)
            · exact .inr hv
          refine h4.subset ?_
          rintro v ⟨s', hk', hp⟩
          exact h.kept_unique hk' hk ▸ hp
        · refine Set.Finite.subset Set.finite_empty ?_
          rintro v ⟨s, hs, _⟩
          exact hk ⟨s, hs⟩
      · rintro v ⟨u, s, hu, hk, hp⟩
        exact Set.mem_biUnion (x := u) ⟨(h.kept_full hk).1, hu⟩ ⟨s, hk, hp⟩
    refine (hf.biUnion (t := fun z ↦ (Prod.mk z) '' {v | ∃ u s, u.length = i ∧ D.Kept z u s ∧
      Pts B F i (D.succ z u s) v}) fun z _ ↦ (h3 z).image _).subset ?_
    rintro ⟨z, v⟩ ⟨hz, h⟩
    exact Set.mem_biUnion (x := z) hz ⟨v, h, rfl⟩
  refine ⟨(h1.toFinset.toList, h2.toFinset.toList.map fun p ↦ (i, p.1, p.2)), fun z ↦ by simp,
    fun q z v ↦ ?_⟩
  simp only [List.mem_map, Finset.mem_toList, Set.Finite.mem_toFinset, Set.mem_ofPred_eq,
    Prod.mk.injEq]
  constructor
  · rintro ⟨⟨z', v'⟩, h, rfl, rfl, rfl⟩
    exact ⟨rfl, h⟩
  · rintro ⟨rfl, h⟩
    exact ⟨(z, v), h, rfl, rfl, rfl⟩

/-! ### The nodes which are kept for a point -/

/-- The node is kept for the point `a`. -/
def KeptAt (D : Run) (a : ℕ → Bool) (u : List ℕ) (s : List (List ℕ)) : Prop :=
  D.Kept (seg a (D.ht u.length)) u s

/-- The measure of the nodes which fit the point is not too small. -/
def Pos (D : Run) (a : ℕ → Bool) (u : List ℕ) (s : List (List ℕ)) : Prop :=
  (1 : ℝ) ≤ gro u.length * mass D.O (Fits D.dec (bd u.length) s (seg a (D.ht u.length)))
    (D.lv u.length) u

/-- The successors which are chosen for the point. -/
def succAt (D : Run) (a : ℕ → Bool) (u : List ℕ) (s : List (List ℕ)) : List (ℕ × List ℕ) :=
  D.cf u.length (seg a (D.ht (u.length + 1))) u s

variable {a : ℕ → Bool} {S : ℕ → Set ℕ}

/-- The successors of nodes which are kept for a point. -/
theorem Valid.keptAt_app (h : D.Valid B κ E) (hu : D.l ≤ u.length) {d : ℕ} :
    D.KeptAt a (app u d) s' ↔ ∃ s v, s' = s ++ [v] ∧ D.KeptAt a u s ∧
      (d, v) ∈ D.succAt a u s := by
  rw [KeptAt, h.kept_app hu, length_app]
  refine exists_congr fun s ↦ exists_congr fun v ↦ and_congr_right fun _ ↦ and_congr ?_ ?_
  · refine (h.kept_congr (seg_prefix a (h.ht_mono (Nat.le_succ _))) hu ?_).symm
    rw [length_seg]
  · rw [succ, succAt, List.take_of_length_le (by rw [length_seg])]

/-- **The nodes which are kept for a point.** If no test is bad for the point, then the measures at
the kept nodes are not too small, their successors are well chosen, and the chosen values and the
fixed points are caught. -/
theorem Valid.keptAt (h : D.Valid B κ E) (hF : Fixes B F) (hB : Thins B)
    (ht : ∀ i ≥ D.l, ∀ t, IsTst B F D i t → ¬ Bad a S t)
    (h0 : ∀ u s, u.length = D.l → D.KeptAt a u s → D.Pos a u s) {u : List ℕ} {s : List (List ℕ)}
    (hk : D.KeptAt a u s) :
    D.Pos a u s ∧ IsNext B D.O D.dec (D.lv (u.length + 1)) u.length
      (seg a (D.ht (u.length + 1))) u s (D.succAt a u s) ∧
      ∀ v, Pts B F u.length (D.succAt a u s) v → v ∈ S u.length := by
  have key (u : List ℕ) (s : List (List ℕ)) (hu : D.l ≤ u.length) (hk : D.KeptAt a u s)
      (hp : D.Pos a u s) : IsNext B D.O D.dec (D.lv (u.length + 1)) u.length
        (seg a (D.ht (u.length + 1))) u s (D.succAt a u s) ∧
        ∀ v, Pts B F u.length (D.succAt a u s) v → v ∈ S u.length := by
    obtain ⟨t, htt⟩ := h.exists_isTst hF hu
    have hb := ht _ hu t htt
    have hfull := h.kept_full hk
    have hpre : seg a (D.ht u.length) <+: seg a (D.ht (u.length + 1)) :=
      seg_prefix a (h.ht_mono (Nat.le_succ _))
    have hsh := h.short u.length hu
    refine ⟨h.next _ hu _ _ _ (h.reads.exists_isNext hB (h.one_le.trans hu) (h.gro_le _ hu)
      (h.lv_mono (Nat.le_succ _)) (h.decided _ hu) (h.decided _ (hu.trans (Nat.le_succ _)))
      (h.le_lv _ hu) rfl hfull.2.2 ?_ fun hm ↦ hb (.inl ⟨seg a (D.ht (u.length + 1)),
        (htt.1 _).mpr ⟨length_seg _ _, u, hfull.1, rfl, hm⟩, by rw [length_seg]⟩)), fun v hv ↦ ?_⟩
    · rw [← mass_congr_level (h.le_lv _ hu) fun w hw ↦ fits_congr hpre
        (by rw [length_seg]) (hfull.2.2.trans_le (le_bd _)) fun m hm t ht ↦ hsh w hw m hm t ht]
      exact hp
    · by_contra hvS
      refine hb (.inr ⟨u.length, seg a (D.ht (u.length + 1)), v, (htt.2 _ _ _).mpr ⟨rfl,
        length_seg _ _, u, s, rfl, (h.kept_congr hpre hu (by rw [length_seg])).mp hk, ?_⟩,
        by rw [length_seg], hvS⟩)
      rwa [succ, List.take_of_length_le (by rw [length_seg])]
  have hpos : D.Pos a u s := by
    refine node_induction (D := D) (P := fun u ↦ ∀ s, D.KeptAt a u s → D.Pos a u s)
      (fun u hu s hk ↦ h0 u s hu hk) (fun u d hu ih s' hk ↦ ?_) (h.kept_full hk).2.1 s hk
    obtain ⟨s, v, rfl, hk, hd⟩ := (h.keptAt_app hu).mp hk
    have := (key u s hu hk (ih s hk)).1.state _ hd
    rw [Pos, length_app]
    exact this
  exact ⟨hpos, key u s (h.kept_full hk).2.1 hk hpos⟩

end Run

end TopologyByExample.Forcing.MeasuredQSet
