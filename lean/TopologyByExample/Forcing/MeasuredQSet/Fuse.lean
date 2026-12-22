/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Stages

/-!
# The limit of a sequence of stages

Let a sequence of stages be given, such that no test of any stage is bad for the point `a`. The
limit of the sequence consists of the nodes which are kept for `a`, where each stage is used for the
levels between its first level and the first level of the next stage. The limit is contained in all
trees of the sequence. Its sets of labels are well chosen, and their fixed points are caught. No
node of the limit decides a test which is bad for `a`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.MeasuredQSet

open PartitionTight CreatureQSet RandomKept PointKept

variable {O : List ℕ → Finset ℕ} {G : List ℕ → Prop} {e : ℕ} {u : List ℕ}

/-- An event with a positive measure happens at some node, which has all properties of `u` that are
inherited by successors. -/
theorem exists_of_mass_pos (hu : u.length ≤ e) (h : 0 < mass O G e u) : ∃ w, w.length = e ∧ G w ∧
    ∀ P : List ℕ → Prop, (∀ v, ∀ d ∈ O v, P v → P (app v d)) → P u → P w := by
  classical
  unfold mass at h
  obtain ⟨n, hn⟩ : ∃ n, e - u.length = n := ⟨_, rfl⟩
  rw [hn] at h
  induction n generalizing u with
  | zero =>
    refine ⟨u, by omega, ?_, fun P _ h ↦ h⟩
    by_contra hG
    simp [meas, hG] at h
  | succ n ih =>
    rw [meas_succ] at h
    have h1 : ∃ d ∈ O u, 0 < meas app O G n (app u d) := by
      by_contra hc
      push Not at hc
      have h2 := Finset.sum_nonpos hc
      have h3 : (∑ d ∈ O u, meas app O G n (app u d)) / ((O u).card : ℝ) ≤ 0 :=
        div_nonpos_of_nonpos_of_nonneg h2 (Nat.cast_nonneg _)
      linarith
    obtain ⟨d, hd, h1⟩ := h1
    obtain ⟨w, hw, hG, hP⟩ := ih (u := app u d) (by rw [length_app]; omega) h1
      (by rw [length_app]; omega)
    exact ⟨w, hw, hG, fun P hs hu ↦ hP P hs (hs u d hd hu)⟩

/-- A larger test is bad if a smaller one is. -/
theorem Bad.mono {a : ℕ → Bool} {S : ℕ → Set ℕ} {t t' : Test} (h : Bad a S t) (h1 : t.1 ⊆ t'.1)
    (h2 : t.2 ⊆ t'.2) : Bad a S t' := by
  rcases h with ⟨s, hs, h⟩ | ⟨q, s, v, hs, h⟩
  · exact .inl ⟨s, h1 hs, h⟩
  · exact .inr ⟨q, s, v, h2 hs, h⟩

/-- All values belong to the sets `S j`. -/
def Caught (S : ℕ → Set ℕ) (s : List (List ℕ)) : Prop :=
  ∀ j < s.length, ∀ v ∈ s[j]?.getD [], v ∈ S j

/-- A sequence of stages which begins with the node `w`, such that no test is bad for the point `a`
and the sequence `S` of sets. -/
structure Fusion (B : ℕ → ℕ → Finset ℕ → Prop) (F : ℕ → Finset ℕ → Set ℕ) (a : ℕ → Bool)
    (S : ℕ → Set ℕ) (w : List ℕ) (σ : ℕ → Stage) (D : ℕ → List ℕ → ℕ → Test → Prop)
    (κ E : ℕ → ℕ) : Prop where
  ok : ∀ n, (σ n).Ok (κ n) (E n)
  free : ∀ n, ∀ i ≥ (σ n).l, ∀ t, Run.IsTst B F ((σ n).run B) i t → ¬ Bad a S t
  length : w.length = (σ 0).l
  start : ∃ s, ((σ 0).run B).KeptAt a w s
  start' : ∀ u s, u.length = (σ 0).l → ((σ 0).run B).KeptAt a u s →
    u = w ∧ ((σ 0).run B).Pos a u s ∧ Caught S s
  extends_ : ∀ n, ∃ E', Stage.Extends E' (σ n) (σ (n + 1)).S (D n) ((σ n).lv (σ (n + 1)).l)
  step : ∀ n, σ (n + 1) = (σ n).step B (σ (n + 1)).S (D n) (σ (n + 1)).l
  lt : ∀ n, (σ n).l < (σ (n + 1)).l

namespace Fusion

variable {B : ℕ → ℕ → Finset ℕ → Prop} {F : ℕ → Finset ℕ → Set ℕ} {a : ℕ → Bool} {S : ℕ → Set ℕ}
  {w : List ℕ} {σ : ℕ → Stage} {D : ℕ → List ℕ → ℕ → Test → Prop} {κ E : ℕ → ℕ} {n m : ℕ}
  {s : List (List ℕ)}

/-- The nodes which are kept in the limit. -/
def Limit (B : ℕ → ℕ → Finset ℕ → Prop) (a : ℕ → Bool) (w : List ℕ) (σ : ℕ → Stage) (u : List ℕ) :
    Prop :=
  u <+: w ∨ ∃ n s, (σ n).l ≤ u.length ∧ u.length ≤ (σ (n + 1)).l ∧ ((σ n).run B).KeptAt a u s

/-- The first levels of the stages increase. -/
theorem strictMono (h : Fusion B F a S w σ D κ E) : StrictMono fun n ↦ (σ n).l :=
  strictMono_nat_of_lt_succ h.lt

/-- At the first level of a stage the kept nodes are those of the previous stage. -/
theorem keptAt_succ (h : Fusion B F a S w σ D κ E) (hu : u.length = (σ (n + 1)).l) :
    ((σ (n + 1)).run B).KeptAt a u s ↔ ((σ n).run B).KeptAt a u s := by
  have h1 := h.ok (n + 1)
  rw [h.step n] at h1 ⊢
  exact h1.keptAt_step hu

private theorem caught_append {v : List ℕ} (h : Caught S s) (hv : ∀ x ∈ v, x ∈ S s.length) :
    Caught S (s ++ [v]) := by
  intro j hj x hx
  rw [List.length_append, List.length_singleton] at hj
  rcases Nat.lt_or_ge j s.length with hj' | hj'
  · rw [List.getElem?_append_left hj'] at hx
    exact h j hj' x hx
  · obtain rfl : j = s.length := by omega
    rw [List.getElem?_concat_length] at hx
    exact hv x hx

private theorem caught (h : Fusion B F a S w σ D κ E) (hF : Run.Fixes B F) (hB : Thins B)
    (h0 : ∀ u s, u.length = (σ n).l → ((σ n).run B).KeptAt a u s →
      ((σ n).run B).Pos a u s ∧ Caught S s) (hk : ((σ n).run B).KeptAt a u s) : Caught S s := by
  have hv := (h.ok n).valid (B := B)
  refine Run.node_induction (D := (σ n).run B) (P := fun u ↦ ∀ s, ((σ n).run B).KeptAt a u s →
    Caught S s) (fun u hu s hk ↦ (h0 u s hu hk).2) (fun u d hu ih s' hk ↦ ?_)
    (hv.kept_full hk).2.1 s hk
  obtain ⟨s, v, rfl, hk, hd⟩ := (hv.keptAt_app hu).mp hk
  refine caught_append (ih s hk) fun x hx ↦ ?_
  rw [(hv.kept_full hk).2.2]
  exact (hv.keptAt hF hB (h.free n) (fun u s hu hk ↦ (h0 u s hu hk).1) hk).2.2 x (.inl ⟨_, hd, hx⟩)

/-- At the first level of each stage the measures are not too small, and the values are caught. -/
theorem init (h : Fusion B F a S w σ D κ E) (hF : Run.Fixes B F) (hB : Thins B) (n : ℕ) :
    ∀ u s, u.length = (σ n).l → ((σ n).run B).KeptAt a u s →
      ((σ n).run B).Pos a u s ∧ Caught S s := by
  induction n with
  | zero => exact fun u s hu hk ↦ (h.start' u s hu hk).2
  | succ n ih =>
    intro u s hu hk
    have hk' := (h.keptAt_succ hu).mp hk
    have hv := (h.ok n).valid (B := B)
    refine ⟨?_, h.caught hF hB ih hk'⟩
    obtain ⟨E', hE⟩ := h.extends_ n
    have h1 := h.ok (n + 1)
    rw [h.step n] at h1 ⊢
    refine ((h.ok n).pos_step hE (h.lt n).le h1 hu ((hv.kept_full hk').2.2.trans hu)).mpr ?_
    exact (hv.keptAt hF hB (h.free n) (fun u s hu hk ↦ (ih u s hu hk).1) hk').1

/-- The properties of the nodes which are kept in a stage. -/
theorem keptAt (h : Fusion B F a S w σ D κ E) (hF : Run.Fixes B F) (hB : Thins B)
    (hk : ((σ n).run B).KeptAt a u s) :
    ((σ n).run B).Pos a u s ∧ IsNext B (lbls (σ n).S) (σ n).rd ((σ n).lv (u.length + 1)) u.length
      (seg a ((σ n).ht (u.length + 1))) u s (((σ n).run B).succAt a u s) ∧
      (∀ v, Run.Pts B F u.length (((σ n).run B).succAt a u s) v → v ∈ S u.length) ∧ Caught S s := by
  have h1 := h.init hF hB n
  have h2 := ((h.ok n).valid (B := B)).keptAt hF hB (h.free n) (fun u s hu hk ↦ (h1 u s hu hk).1) hk
  exact ⟨h2.1, h2.2.1, h2.2.2, h.caught hF hB h1 hk⟩

/-- The trees are decreasing. -/
theorem sub (h : Fusion B F a S w σ D κ E) (hn : n ≤ m) (hu : (σ m).S u) : (σ n).S u := by
  induction m, hn using Nat.le_induction with
  | base => exact hu
  | succ m _ ih =>
    obtain ⟨E', hE⟩ := h.extends_ m
    exact ih (hE.sub hu)

/-- Short nodes remain in the trees. -/
theorem low (h : Fusion B F a S w σ D κ E) (hn : n ≤ m) (hu : (σ n).S u)
    (hl : u.length ≤ (σ (n + 1)).l) : (σ m).S u := by
  induction m, hn using Nat.le_induction with
  | base => exact hu
  | succ m hm ih =>
    obtain ⟨E', hE⟩ := h.extends_ m
    refine hE.low ih (hl.trans ((h.strictMono.monotone (Nat.succ_le_succ hm)).trans ?_))
    exact ((h.ok m).lv_mem (h.lt m).le).2.1

/-- The stage to which a level belongs. -/
theorem exists_stage (h : Fusion B F a S w σ D κ E) {i : ℕ} (hi : (σ 0).l ≤ i) :
    ∃ n, (σ n).l ≤ i ∧ i < (σ (n + 1)).l := by
  classical
  have h1 : ∃ n, i < (σ (n + 1)).l :=
    ⟨i, (Nat.lt_succ_self i).trans_le (h.strictMono.le_apply (x := i + 1))⟩
  refine ⟨Nat.find h1, ?_, Nat.find_spec h1⟩
  rcases hc : Nat.find h1 with _ | n
  · exact hi
  · exact not_lt.mp (Nat.find_min h1 (m := n) (by omega))

private theorem stage_unique (h : Fusion B F a S w σ D κ E) {i : ℕ} (h1 : (σ n).l ≤ i)
    (h2 : i ≤ (σ (n + 1)).l) (h3 : (σ m).l ≤ i) (h4 : i ≤ (σ (m + 1)).l) :
    n = m ∨ (n = m + 1 ∧ i = (σ n).l) ∨ (m = n + 1 ∧ i = (σ m).l) := by
  have h5 : n ≤ m + 1 := h.strictMono.le_iff_le.mp (h1.trans h4)
  have h6 : m ≤ n + 1 := h.strictMono.le_iff_le.mp (h3.trans h2)
  rcases Nat.lt_trichotomy n m with h7 | h7 | h7
  · obtain rfl : m = n + 1 := by omega
    exact .inr (.inr ⟨rfl, le_antisymm h2 h3⟩)
  · exact .inl h7
  · obtain rfl : n = m + 1 := by omega
    exact .inr (.inl ⟨rfl, le_antisymm h4 h1⟩)

/-- Nodes of the limit above the first level are kept in the stage of their level. -/
theorem limit_iff (h : Fusion B F a S w σ D κ E) (h1 : (σ n).l ≤ u.length)
    (h2 : u.length ≤ (σ (n + 1)).l) :
    Limit B a w σ u ↔ ∃ s, ((σ n).run B).KeptAt a u s := by
  refine ⟨?_, fun ⟨s, hs⟩ ↦ .inr ⟨n, s, h1, h2, hs⟩⟩
  have key {m : ℕ} (h3 : (σ m).l ≤ u.length) (h4 : u.length ≤ (σ (m + 1)).l)
      (hk : ∃ s, ((σ m).run B).KeptAt a u s) : ∃ s, ((σ n).run B).KeptAt a u s := by
    rcases h.stage_unique h1 h2 h3 h4 with rfl | ⟨rfl, h5⟩ | ⟨rfl, h5⟩
    · exact hk
    · exact hk.imp fun s ↦ (h.keptAt_succ h5).mpr
    · exact hk.imp fun s ↦ (h.keptAt_succ h5).mp
  rintro (hu | ⟨m, s, h3, h4, hk⟩)
  · have h3 : u.length ≤ (σ 0).l := hu.length_le.trans h.length.le
    have h4 : (σ 0).l ≤ u.length := (h.strictMono.monotone (Nat.zero_le n)).trans h1
    obtain rfl : u = w := hu.eq_of_length (le_antisymm hu.length_le (h.length.trans_le h4))
    exact key h4 (h3.trans (h.lt 0).le) h.start
  · exact key h3 h4 ⟨s, hk⟩

/-- The limit is closed under initial segments. -/
theorem limit_down (h : Fusion B F a S w σ D κ E) {d : ℕ} (hu : Limit B a w σ (app u d)) :
    Limit B a w σ u := by
  rcases hu with hu | ⟨n, s, h1, h2, hk⟩
  · exact .inl ((List.prefix_append _ _).trans hu)
  rcases Nat.lt_or_ge u.length (σ n).l with h3 | h3
  · have h4 : (app u d).length = (σ n).l := by
      rw [length_app] at h1 ⊢
      omega
    cases n with
    | zero =>
      refine .inl ?_
      rw [← (h.start' _ s h4 hk).1]
      exact List.prefix_append _ _
    | succ n =>
      have h5 := h.lt n
      have hk' := (h.keptAt_succ h4).mp hk
      rw [length_app] at h4
      have h6 : (σ n).l ≤ u.length := by omega
      obtain ⟨s, -, -, hk, -⟩ := (((h.ok n).valid (B := B)).keptAt_app h6).mp hk'
      exact .inr ⟨n, s, h6, by omega, hk⟩
  · obtain ⟨s, -, -, hk, -⟩ := (((h.ok n).valid (B := B)).keptAt_app h3).mp hk
    rw [length_app] at h2
    exact .inr ⟨n, s, h3, by omega, hk⟩

/-- The empty sequence belongs to the limit. -/
theorem limit_nil : Limit B a w σ [] := .inl List.nil_prefix

/-- The limit is contained in all trees. -/
theorem limit_sub (h : Fusion B F a S w σ D κ E) (hu : Limit B a w σ u) (n : ℕ) : (σ n).S u := by
  have key {m : ℕ} {u : List ℕ} (h1 : (σ m).S u) (h2 : u.length ≤ (σ (m + 1)).l) : (σ n).S u := by
    rcases le_total n m with hn | hn
    · exact h.sub hn h1
    · exact h.low hn h1 h2
  have hdown {u v : List ℕ} (hv : (σ 0).S v) (huv : u <+: v) : (σ 0).S u := by
    obtain ⟨r, rfl⟩ := huv
    induction r using List.reverseRecOn with
    | nil => simpa using hv
    | append_singleton r d ih =>
      exact ih ((h.ok 0).down (d := d) (by simpa [app] using hv))
  rcases hu with hu | ⟨m, s, h1, h2, hk⟩
  · obtain ⟨s, hs⟩ := h.start
    exact key (hdown ((h.ok 0).mem_of_kept hs) hu)
      (hu.length_le.trans (h.length.trans_le (h.lt 0).le))
  · exact key ((h.ok m).mem_of_kept hk) h2

/-- **The labels of the limit.** At the levels of a stage the labels are well chosen, and the fixed
points of big sets of labels are caught. -/
theorem limit_labels (h : Fusion B F a S w σ D κ E) (hF : Run.Fixes B F) (hB : Thins B)
    (h1 : (σ n).l ≤ u.length) (h2 : u.length < (σ (n + 1)).l) (hu : Limit B a w σ u) :
    ∃ A : Finset ℕ, A.Nonempty ∧ (∀ d, d ∈ A ↔ Limit B a w σ (app u d)) ∧
      (∀ m, B u.length (m + 1) (lbls (σ n).S u) → B u.length m A) ∧
        (B u.length 0 A → F u.length A ⊆ S u.length) := by
  obtain ⟨s, hk⟩ := (h.limit_iff h1 h2.le).mp hu
  obtain ⟨-, hc, hP, -⟩ := h.keptAt hF hB hk
  have hv := (h.ok n).valid (B := B)
  refine ⟨Run.labs (((σ n).run B).succAt a u s), ?_, fun d ↦ ?_, hc.big, fun hb v hv ↦
    hP v (.inr ⟨hc.ne, hb, hv⟩)⟩
  · obtain ⟨p, hp⟩ := List.exists_mem_of_ne_nil _ hc.ne
    exact ⟨p.1, List.mem_toFinset.mpr (List.mem_map_of_mem hp)⟩
  · rw [h.limit_iff (n := n) (by rw [length_app]; omega) (by rw [length_app]; omega), Run.labs,
      List.mem_toFinset, List.mem_map]
    constructor
    · rintro ⟨⟨d, v⟩, hp, rfl⟩
      exact ⟨_, (hv.keptAt_app h1).mpr ⟨s, v, rfl, hk, hp⟩⟩
    · rintro ⟨s', hs'⟩
      obtain ⟨s'', v, -, hk', hp⟩ := (hv.keptAt_app h1).mp hs'
      obtain rfl := hv.kept_unique hk' hk
      exact ⟨_, hp, rfl⟩

/-- Every node of the limit has an immediate successor. -/
theorem limit_next (h : Fusion B F a S w σ D κ E) (hF : Run.Fixes B F) (hB : Thins B)
    (hu : Limit B a w σ u) : ∃ d, Limit B a w σ (app u d) := by
  rcases Nat.lt_or_ge u.length (σ 0).l with h1 | h1
  · rcases hu with hu | ⟨n, s, h2, -⟩
    · obtain ⟨r, rfl⟩ := hu
      cases r with
      | nil =>
        have := h.length
        rw [List.append_nil] at this
        omega
      | cons d r => exact ⟨d, .inl ⟨r, by simp [app]⟩⟩
    · exact absurd ((h.strictMono.monotone (Nat.zero_le n)).trans h2) (not_le.mpr h1)
  · obtain ⟨n, h2, h3⟩ := h.exists_stage h1
    obtain ⟨A, ⟨d, hd⟩, hA, -⟩ := h.limit_labels hF hB h2 h3 hu
    exact ⟨d, (hA d).mp hd⟩

/-- Nodes of the limit have arbitrarily long extensions. -/
theorem limit_extend (h : Fusion B F a S w σ D κ E) (hF : Run.Fixes B F) (hB : Thins B)
    (hu : Limit B a w σ u) (N : ℕ) : ∃ v, Limit B a w σ v ∧ u <+: v ∧ N ≤ v.length := by
  induction N with
  | zero => exact ⟨u, hu, List.prefix_rfl, Nat.zero_le _⟩
  | succ N ih =>
    obtain ⟨v, hv, huv, hl⟩ := ih
    obtain ⟨d, hd⟩ := h.limit_next hF hB hv
    exact ⟨_, hd, huv.trans (List.prefix_append _ _), by rw [length_app]; omega⟩

/-! ### Tests which are decided -/

/-- Tests which are decided in a tree remain decided at longer nodes. -/
theorem dec_mono (h : Fusion B F a S w σ D κ E) {v : List ℕ} (huv : u <+: v) (hv : (σ n).S v)
    {t : Test} (ht : (σ n).dec u m t) : (σ n).dec v m t := by
  obtain ⟨r, rfl⟩ := huv
  induction r using List.reverseRecOn with
  | nil => simpa using ht
  | append_singleton r d ih =>
    have hv' : (σ n).S (app (u ++ r) d) := by simpa [app] using hv
    have := (h.ok n).mono hv' (ih ((h.ok n).down hv'))
    simpa [app] using this

/-- The tests of later stages contain those of earlier ones, and at small places they agree. -/
theorem dec_le (h : Fusion B F a S w σ D κ E) {N : ℕ} (hN : n ≤ N) (hu : (σ N).S u) {t : Test}
    (ht : (σ n).dec u m t) : (m < bd (σ (n + 1)).l → (σ N).dec u m t) ∧
      ∀ t', (σ N).dec u m t' → t.1 ⊆ t'.1 ∧ t.2 ⊆ t'.2 := by
  induction N, hN using Nat.le_induction with
  | base => exact ⟨fun _ ↦ ht, fun t' ht' ↦ by
      rw [(h.ok n).unique hu ht ht']
      exact ⟨fun _ h ↦ h, fun _ h ↦ h⟩⟩
  | succ N hN ih =>
    obtain ⟨h1, h2⟩ := ih (h.sub (Nat.le_succ N) hu)
    rw [h.step N]
    refine ⟨fun hm ↦ .inl ⟨hm.trans_le (bd_mono (h.strictMono.monotone (Nat.succ_le_succ hN))),
      h1 hm⟩, fun t' ht' ↦ ?_⟩
    rcases ht' with ⟨-, ht'⟩ | ⟨-, t₀, t₁, h3, -, rfl⟩
    · exact h2 t' ht'
    · exact ⟨fun _ hx ↦ List.mem_append_left _ ((h2 t₀ h3).1 hx),
        fun _ hx ↦ List.mem_append_left _ ((h2 t₀ h3).2 hx)⟩

/-- **A test is not bad if it is decided at a node of the limit** which is longer than all levels
in the test. -/
theorem not_bad_of_level (h : Fusion B F a S w σ D κ E) (hF : Run.Fixes B F) (hB : Thins B)
    (h1 : (σ n).l ≤ u.length) (h2 : u.length ≤ (σ (n + 1)).l) (hu : Limit B a w σ u)
    (hm : m < bd u.length) {t : Test} (ht : (σ n).dec u m t)
    (hq : ∀ q s v, (q, s, v) ∈ t.2 → q < u.length) : ¬ Bad a S t := by
  obtain ⟨s, hk⟩ := (h.limit_iff h1 h2).mp hu
  obtain ⟨hP, -, -, hC⟩ := h.keptAt hF hB hk
  have hO := h.ok n
  have hv := hO.valid (B := B)
  have hrd : (σ n).rd u m t := .inl ⟨h.limit_sub hu n, ht⟩
  have hpos : 0 < mass (lbls (σ n).S) (Fits (σ n).rd (bd u.length) s (seg a ((σ n).ht u.length)))
      ((σ n).lv u.length) u := by
    by_contra hc
    have h3 := mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg (α := ℝ) (gro u.length))
      (not_lt.mp hc)
    have h4 : (1 : ℝ) ≤ 0 := le_trans hP h3
    norm_num at h4
  obtain ⟨v, -, ⟨hv1, hv2⟩, hv3⟩ := exists_of_mass_pos (hO.lv_mem h1).2.1 hpos
  have hvt : (σ n).rd v m t := hv3 (fun v ↦ (σ n).rd v m t)
    (fun v d hd hv ↦ hO.reads.mono hv hd) hrd
  have hshort := (hO.ht_mem h1).2.2 u (hO.lv_mem h1).2.1 m hm t hrd
  rintro (⟨r, hr, he⟩ | ⟨q, r, x, hr, he, hx⟩)
  · obtain ⟨t', ht', hn⟩ := hv1 m hm
    obtain rfl := hO.reads.unique hvt ht'
    exact hn ⟨r, hr, he ▸ seg_prefix a (hshort.1 r hr)⟩
  · have hqu := hq q r x hr
    have hmq := (hO.reads.level hrd hr).1
    have hsl := (hv.kept_full hk).2.2
    exact hx (hC q (by omega) x ((hv2 q (by omega) x).mpr ⟨m, hmq, t, hvt, r, hr,
      he ▸ seg_prefix a (hshort.2 q r x hr)⟩))

/-- **No node of the limit decides a bad test.** -/
theorem not_bad (h : Fusion B F a S w σ D κ E) (hF : Run.Fixes B F) (hB : Thins B)
    (hu : Limit B a w σ u) {t : Test} (ht : (σ n).dec u m t) : ¬ Bad a S t := by
  -- a stage in which the test with the index `m` is not changed any more
  obtain ⟨N, hN, hmN⟩ : ∃ N ≥ n, m < bd (σ (N + 1)).l := by
    refine ⟨max n m, le_max_left _ _, lt_of_lt_of_le (Nat.lt_succ_self m) ((?_ : m + 1 ≤ _).trans
      (le_bd _))⟩
    exact le_trans (by omega) (h.strictMono.le_apply (x := max n m + 1))
  obtain ⟨e, he⟩ := (h.ok N).total m
  obtain ⟨u₁, hu₁, h1, hl₁⟩ := h.limit_extend hF hB hu e
  obtain ⟨t', ht'⟩ := he u₁ (h.limit_sub hu₁ N) hl₁
  have h2 := (h.dec_le hN (h.limit_sub hu₁ N) (h.dec_mono h1 (h.limit_sub hu₁ n) ht)).2 t' ht'
  obtain ⟨u₂, hu₂, h3, hl₂⟩ := h.limit_extend hF hB hu₁
    ((σ N).l + m + 1 + (t'.2.map fun p ↦ p.1).sum)
  obtain ⟨k, hk1, hk2⟩ := h.exists_stage (i := u₂.length)
    ((h.strictMono.monotone (Nat.zero_le N)).trans (by omega))
  have hNk : N ≤ k := by
    have h4 : (σ N).l < (σ (k + 1)).l := lt_of_le_of_lt (by omega) hk2
    exact Nat.lt_succ_iff.mp (h.strictMono.lt_iff_lt.mp h4)
  refine fun hb ↦ h.not_bad_of_level hF hB hk1 hk2.le hu₂ (m := m) (t := t')
    ((by omega : m < u₂.length).trans_le (le_bd _))
    ((h.dec_le hNk (h.limit_sub hu₂ k) (h.dec_mono h3 (h.limit_sub hu₂ N) ht')).1 hmN)
    (fun q s v hq ↦ ?_) (hb.mono h2.1 h2.2)
  have h5 : q ≤ (t'.2.map fun p ↦ p.1).sum :=
    List.single_le_sum (fun _ _ ↦ Nat.zero_le _) _ (List.mem_map_of_mem
      (f := fun p : ℕ × Str × ℕ ↦ p.1) hq)
  omega

/-- **No node of the limit decides a bad test in one of the added sequences.** -/
theorem not_bad_row (h : Fusion B F a S w σ D κ E) (hF : Run.Fixes B F) (hB : Thins B)
    (hu : Limit B a w σ u) (hm : bd (σ (n + 1)).l ≤ m) {t : Test} (ht : D n u m t) :
    ¬ Bad a S t := by
  obtain ⟨E', hE⟩ := h.extends_ n
  obtain ⟨e, he⟩ := (h.ok n).total m
  obtain ⟨v, hv, ⟨r, rfl⟩, hl⟩ := h.limit_extend hF hB hu e
  obtain ⟨t₀, ht₀⟩ := he _ (h.limit_sub hv n) hl
  have h1 : ∀ r, (σ (n + 1)).S (u ++ r) → D n (u ++ r) m t := by
    intro r
    induction r using List.reverseRecOn with
    | nil => simpa using fun _ ↦ ht
    | append_singleton r d ih =>
      intro hr
      have hr' : (σ (n + 1)).S (app (u ++ r) d) := by simpa [app] using hr
      simpa [app] using hE.mono hr' (ih (hE.down hr'))
  have h2 : (σ (n + 1)).dec (u ++ r) m (t₀.1 ++ t.1, t₀.2 ++ t.2) := by
    rw [h.step n]
    exact .inr ⟨hm, t₀, t, ht₀, h1 r (h.limit_sub hv _), rfl⟩
  exact fun hb ↦ h.not_bad hF hB hv h2 (hb.mono (fun _ hx ↦ List.mem_append_right _ hx)
    fun _ hx ↦ List.mem_append_right _ hx)

end Fusion

end TopologyByExample.Forcing.MeasuredQSet
