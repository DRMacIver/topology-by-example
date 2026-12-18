/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatterBase
public import Mathlib.Order.Filter.CountableInter
public import Mathlib.Topology.Bases

/-!
# Countable approximations for the scattered space

We work with full assignments at every stage, ignoring root entries from later stages.
This makes restrictions implicit. The order on rows is eventual extension throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace

namespace TopologyByExample.Scatter

/-- An approximation prescribes countably many traces and countably many commands per rank. -/
structure Cond where
  /-- The open trace recorded at each decided coordinate. -/
  root : Set (Tag × Set ℝ)
  /-- Commands to be obeyed at a given rank. -/
  row : Rank → Set (Tag × Cmd)
  root_countable : root.Countable
  row_countable (a : Rank) : (row a).Countable
  root_unique {i P Q} : (i, P) ∈ root → (i, Q) ∈ root → P = Q
  row_unique {a i c d} : (i, c) ∈ row a → (i, d) ∈ row a → c = d
  bounded (i : Tag) : ∀ᶠ a in atTop, ∀ c, (i, c) ∉ row a

namespace Cond

variable {p q s : Cond} {ξ η : Stage} {i : Tag} {P : Set ℝ} {W : Set X}

/-- The approximation with no prescriptions. -/
def empty : Cond where
  root := ∅
  row _ := ∅
  root_countable := countable_empty
  row_countable _ := countable_empty
  root_unique h := False.elim h
  row_unique h := False.elim h
  bounded _ := Eventually.of_forall fun _ _ h ↦ h

/-- Strengthening. -/
def Extends (p q : Cond) : Prop :=
  q.root ⊆ p.root ∧ ∀ᶠ a in atTop, q.row a ⊆ p.row a

theorem Extends.refl (p : Cond) : p.Extends p :=
  ⟨Subset.rfl, Eventually.of_forall fun _ ↦ Subset.rfl⟩

theorem Extends.trans (hp : p.Extends q) (hq : q.Extends s) : p.Extends s :=
  ⟨hq.1.trans hp.1, (hp.2.and hq.2).mono fun _ h ↦ h.2.trans h.1⟩

/-- Strengthening up to a specified stage. -/
def ExtAt (p q : Cond) (ξ : Stage) : Prop :=
  (∀ i P, (i, P) ∈ q.root → i.stage < ξ → (i, P) ∈ p.root) ∧
    ∀ᶠ a in atTop, q.row a ⊆ p.row a

theorem Extends.atStage (hp : p.Extends q) (ξ : Stage) : p.ExtAt q ξ :=
  ⟨fun _ _ h _ ↦ hp.1 h, hp.2⟩

theorem ExtAt.mono (hp : p.ExtAt q ξ) (h : η ≤ ξ) : p.ExtAt q η :=
  ⟨fun _ _ hi hl ↦ hp.1 _ _ hi (hl.trans_le h), hp.2⟩

theorem ExtAt.trans (hp : p.ExtAt q ξ) (hq : q.ExtAt s ξ) : p.ExtAt s ξ :=
  ⟨fun _ _ hi hl ↦ hp.1 _ _ (hq.1 _ _ hi hl) hl,
    (hp.2.and hq.2).mono fun _ h ↦ h.2.trans h.1⟩

/-- The point satisfies the prescribed tests up to stage ξ. -/
def E (p : Cond) (ξ : Stage) (x : X) : Prop :=
  (∀ i P, (i, P) ∈ p.root → i.stage < ξ → test i x = target i P (h x)) ∧
    ∀ i c, (i, c) ∈ p.row (r x) → i.stage < ξ → read x i = c

/-- The open intervals on which membership in W follows from the tests on a tail. -/
def trace (p : Cond) (ξ : Stage) (W : Set X) : Set ℝ :=
  {t | ∃ J ∈ countableBasis ℝ, t ∈ J ∧
    ∀ᶠ a in atTop, ∀ x, r x = a → p.E ξ x → h x ∈ J → x ∈ W}

theorem trace_open (p : Cond) (ξ : Stage) (W : Set X) : IsOpen (p.trace ξ W) := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro t ⟨J, hJ, ht, he⟩
  exact ⟨J, fun _ hu ↦ ⟨J, hJ, hu, he⟩, isOpen_of_mem_countableBasis hJ, ht⟩

theorem trace_tail (p : Cond) (ξ : Stage) (W : Set X) :
    ∀ᶠ a in atTop, ∀ x, r x = a → p.E ξ x → h x ∈ p.trace ξ W → x ∈ W := by
  have H : ∀ᶠ a in (atTop : Filter Rank), ∀ J : countableBasis ℝ,
      (∀ᶠ b in atTop, ∀ x, r x = b → p.E ξ x → h x ∈ J.val → x ∈ W) →
      ∀ x, r x = a → p.E ξ x → h x ∈ J.val → x ∈ W := by
    apply eventually_countable_forall.mpr
    intro J
    by_cases hJ : ∀ᶠ b in atTop, ∀ x, r x = b → p.E ξ x → h x ∈ J.val → x ∈ W
    · exact hJ.mono fun _ h' _ ↦ h'
    · exact Eventually.of_forall fun _ h' ↦ (hJ h').elim
  refine H.mono fun _ ha x hx he ht ↦ ?_
  obtain ⟨J, hJ, ht, hU⟩ := ht
  exact ha ⟨J, hJ⟩ hU x hx he ht

theorem subset_trace (p : Cond) (ξ : Stage) (W : Set X) {J : Set ℝ} (ho : IsOpen J)
    (he : ∀ᶠ a in atTop, ∀ x, r x = a → p.E ξ x → h x ∈ J → x ∈ W) :
    J ⊆ p.trace ξ W := by
  intro t ht
  obtain ⟨K, hK, htK, hKJ⟩ :=
    (isBasis_countableBasis ℝ).exists_subset_of_mem_open ht ho
  exact ⟨K, hK, htK, he.mono fun _ ha x hx hE hu ↦ ha x hx hE (hKJ hu)⟩

theorem ExtAt.trace_mono (he : q.ExtAt p ξ) (W : Set X) : p.trace ξ W ⊆ q.trace ξ W := by
  rintro t ⟨J, hJ, ht, hW⟩
  refine ⟨J, hJ, ht, (hW.and he.2).mono fun a ha x hx hE ↦ ha.1 x hx ?_⟩
  exact ⟨fun i P hi hl ↦ hE.1 i P (he.1 i P hi hl) hl,
    fun i c hi hl ↦ hE.2 i c ((hx.symm ▸ ha.2 : p.row (r x) ⊆ q.row (r x)) hi) hl⟩

/-- Every recorded trace was decided in the order for its input stage. -/
def Legal (p : Cond) (ξ : Stage) : Prop :=
  ∀ i P, (i, P) ∈ p.root → i.stage < ξ → Valid i ∧
    ∀ q : Cond, q.ExtAt p i.stage → q.Legal i.stage → q.trace i.stage i.input = P
termination_by ξ

/-- All legal extensions give the same open trace. -/
def Decides (p : Cond) (ξ : Stage) (W : Set X) : Prop :=
  ∀ q : Cond, q.ExtAt p ξ → q.Legal ξ → q.trace ξ W = p.trace ξ W

theorem empty_legal (ξ : Stage) : empty.Legal ξ := by
  rw [Legal]
  exact fun _ _ hi ↦ False.elim hi

theorem Legal.mono (hp : p.Legal ξ) (h : η ≤ ξ) : p.Legal η := by
  rw [Legal] at hp ⊢
  exact fun i P hi hl ↦ hp i P hi (hl.trans_le h)

theorem Legal.root_iff (hp : p.Legal ξ) (hi : (i, P) ∈ p.root) (hlt : i.stage < ξ) :
    Valid i ∧ p.Decides i.stage i.input ∧ p.trace i.stage i.input = P := by
  have h := hp.mono hlt.le
  rw [Legal] at hp
  obtain ⟨hv, hd⟩ := hp i P hi hlt
  have ht := hd p ((Extends.refl p).atStage _) h
  exact ⟨hv, fun t he ht' ↦ (hd t he ht').trans ht.symm, ht⟩

theorem Decides.eq (hd : p.Decides ξ W) (hq : q.Legal ξ) (he : q.Extends p) :
    q.trace ξ W = p.trace ξ W :=
  hd q (he.atStage _) hq

private theorem inherit_legal
    (H : ∀ i P, (i, P) ∈ p.root → i.stage < ξ →
      ∃ q, q.Legal ξ ∧ (i, P) ∈ q.root ∧ p.ExtAt q i.stage) : p.Legal ξ := by
  rw [Legal]
  intro i P hi hl
  obtain ⟨q, hq, hmem, he⟩ := H i P hi hl
  rw [Legal] at hq
  obtain ⟨hv, hd⟩ := hq i P hmem hl
  exact ⟨hv, fun t ht ↦ hd t (ht.trans he)⟩

theorem Legal.same_root (hp : p.Legal ξ) (he : q.Extends p) (hr : q.root = p.root) :
    q.Legal ξ :=
  inherit_legal fun _ _ hi _ ↦ ⟨p, hp, hr ▸ hi, he.atStage _⟩

private theorem chain_limit {u : ℕ → Cond} (hu : ∀ n, (u n).Legal ξ)
    (hs : ∀ n, (u (n + 1)).Extends (u n)) :
    ∃ q : Cond, q.Legal ξ ∧ ∀ n, q.Extends (u n) := by
  let R := ⋃ n, (u n).root
  have hm : Monotone fun n ↦ (u n).root := monotone_nat_of_le_succ fun n ↦ (hs n).1
  have ur : ∀ {i P Q}, (i, P) ∈ R → (i, Q) ∈ R → P = Q := by
    intro i P Q hp hq
    obtain ⟨n, hn⟩ := mem_iUnion.mp hp
    obtain ⟨m, hm'⟩ := mem_iUnion.mp hq
    exact (u (max n m)).root_unique (hm (le_max_left n m) hn) (hm (le_max_right n m) hm')
  let G (a : Rank) := Monotone fun n ↦ (u n).row a
  have hg : ∀ᶠ a in atTop, G a := by
    have h : ∀ᶠ a in atTop, ∀ n, (u n).row a ⊆ (u (n + 1)).row a :=
      eventually_countable_forall.mpr fun n ↦ (hs n).2
    exact h.mono fun _ ha ↦ monotone_nat_of_le_succ ha
  let S (a : Rank) := {v | G a ∧ v ∈ ⋃ n, (u n).row a}
  have us : ∀ {a i c d}, (i, c) ∈ S a → (i, d) ∈ S a → c = d := by
    intro a i c d hc hd
    obtain ⟨n, hn⟩ := mem_iUnion.mp hc.2
    obtain ⟨m, hm'⟩ := mem_iUnion.mp hd.2
    exact (u (max n m)).row_unique (hc.1 (le_max_left n m) hn) (hc.1 (le_max_right n m) hm')
  have hb : ∀ i, ∀ᶠ a in atTop, ∀ c, (i, c) ∉ S a := by
    intro i
    have h : ∀ᶠ a in atTop, ∀ n c, (i, c) ∉ (u n).row a :=
      eventually_countable_forall.mpr fun n ↦ (u n).bounded i
    refine h.mono fun _ ha c hc ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp hc.2
    exact ha n c hn
  let q : Cond := ⟨R, S, countable_iUnion fun n ↦ (u n).root_countable,
    fun a ↦ (countable_iUnion fun n ↦ (u n).row_countable a).mono fun _ h ↦ h.2,
    ur, us, hb⟩
  have he : ∀ n, q.Extends (u n) :=
    fun n ↦ ⟨subset_iUnion (fun m ↦ (u m).root) n,
      hg.mono fun _ ha _ h ↦ ⟨ha, mem_iUnion.mpr ⟨n, h⟩⟩⟩
  refine ⟨q, inherit_legal ?_, he⟩
  intro i P hi _
  obtain ⟨n, hn⟩ := mem_iUnion.mp hi
  exact ⟨u n, hu n, hn, (he n).atStage _⟩

/-- Lift an earlier strengthening by retaining the old later root. -/
private theorem lift_legal (hp : p.Legal ξ) (hq : q.Legal η) (he : q.ExtAt p η) :
    ∃ s : Cond, s.Legal ξ ∧ s.Extends p ∧ s.ExtAt q η := by
  let R := p.root ∪ {v ∈ q.root | v.1.stage < η}
  have ha : ∀ {i P}, (i, P) ∈ R → i.stage < η → (i, P) ∈ q.root := by
    rintro i P (h | h) hl
    · exact he.1 i P h hl
    · exact h.1
  have hb : ∀ {i P}, (i, P) ∈ R → ¬i.stage < η → (i, P) ∈ p.root := by
    rintro i P (h | h) hl
    · exact h
    · exact (hl h.2).elim
  have hu : ∀ {i P Q}, (i, P) ∈ R → (i, Q) ∈ R → P = Q := by
    intro i P Q hP hQ
    by_cases hl : i.stage < η
    · exact q.root_unique (ha hP hl) (ha hQ hl)
    · exact p.root_unique (hb hP hl) (hb hQ hl)
  let s : Cond := ⟨R, q.row, p.root_countable.union (q.root_countable.mono
    fun _ h ↦ h.1), q.row_countable, hu, q.row_unique, q.bounded⟩
  have hs : s.Extends p := ⟨subset_union_left, he.2⟩
  have ht : s.ExtAt q η := ⟨fun _ _ h hl ↦ Or.inr ⟨h, hl⟩, (Extends.refl q).2⟩
  refine ⟨s, ?_, hs, ht⟩
  rw [Legal] at hp hq ⊢
  intro i P hi hl
  by_cases h : i.stage < η
  · obtain ⟨hv, hd⟩ := hq i P (ha hi h) h
    exact ⟨hv, fun t he' ↦ hd t (he'.trans (ht.mono h.le))⟩
  · obtain ⟨hv, hd⟩ := hp i P (hb hi h) hl
    exact ⟨hv, fun t he' ↦ hd t (he'.trans (hs.atStage _))⟩

private theorem decide_here (hp : p.Legal ξ) (W : Set X) :
    ∃ q : Cond, q.Extends p ∧ q.Legal ξ ∧ q.Decides ξ W := by
  obtain ⟨J₀, hJ₀, _⟩ :=
    (isBasis_countableBasis ℝ).exists_subset_of_mem_open (mem_univ (0 : ℝ)) isOpen_univ
  obtain ⟨b, hb⟩ := (countable_countableBasis ℝ).exists_eq_range ⟨J₀, hJ₀⟩
  let T := {q : Cond // q.Legal ξ}
  have step : ∀ (n : ℕ) (s : T), ∃ t : T, t.val.Extends s.val ∧
      (∀ v : Cond, v.Legal ξ → v.ExtAt s.val ξ → b n ⊆ v.trace ξ W → b n ⊆ t.val.trace ξ W) := by
    intro n s
    by_cases h : ∃ v : Cond, v.Legal ξ ∧ v.ExtAt s.val ξ ∧ b n ⊆ v.trace ξ W
    · obtain ⟨v, hv, he, ht⟩ := h
      obtain ⟨t, ht', hs, hv'⟩ := lift_legal s.property hv he
      exact ⟨⟨t, ht'⟩, hs, fun _ _ _ _ ↦ ht.trans (hv'.trace_mono W)⟩
    · exact ⟨s, Extends.refl _, fun v hv he ht ↦ (h ⟨v, hv, he, ht⟩).elim⟩
  choose f hf hg using step
  let u : ℕ → T := Nat.rec ⟨p, hp⟩ f
  obtain ⟨q, hq, he⟩ := chain_limit (u := fun n ↦ (u n).val) (fun n ↦ (u n).property)
    (fun n ↦ hf n (u n))
  refine ⟨q, he 0, hq, fun v hv hv' ↦ Subset.antisymm ?_ (hv.trace_mono W)⟩
  rintro t ⟨J, hJ, ht, hW⟩
  rw [hb] at hJ
  obtain ⟨n, rfl⟩ := hJ
  have hsub : b n ⊆ v.trace ξ W := fun _ h ↦ ⟨b n, hb ▸ mem_range_self n, h, hW⟩
  have hstep := hg n (u n) v hv' (hv.trans ((he n).atStage _)) hsub
  exact ((he (n + 1)).atStage ξ).trace_mono W (hstep ht)

theorem Legal.decide (hp : p.Legal ξ) (h : η ≤ ξ) (W : Set X) :
    ∃ q : Cond, q.Extends p ∧ q.Legal ξ ∧ q.Decides η W := by
  obtain ⟨q, he, hq, hd⟩ := decide_here (hp.mono h) W
  obtain ⟨s, hs, hs', ht⟩ := lift_legal hp hq (he.atStage η)
  refine ⟨s, hs', hs, fun v hv hv' ↦ ?_⟩
  exact (hd v (hv.trans ht) hv').trans (hd s ht (hs.mono h)).symm

theorem Legal.add_tag (hp : p.Legal ξ) (hi : Valid i) (hlt : i.stage < ξ) :
    ∃ q : Cond, q.Extends p ∧ q.Legal ξ ∧ ∃ P, (i, P) ∈ q.root := by
  obtain ⟨q, he, hq, hd⟩ := hp.decide hlt.le i.input
  by_cases hm : ∃ P, (i, P) ∈ q.root
  · exact ⟨q, he, hq, hm⟩
  let U := q.trace i.stage i.input
  let R := insert (i, U) q.root
  have hu : ∀ {j P Q}, (j, P) ∈ R → (j, Q) ∈ R → P = Q := by
    rintro j P Q (h | h) (k | k)
    · exact (Prod.mk.inj h).2.trans (Prod.mk.inj k).2.symm
    · obtain ⟨rfl, _⟩ := Prod.mk.inj h
      exact (hm ⟨Q, k⟩).elim
    · obtain ⟨rfl, _⟩ := Prod.mk.inj k
      exact (hm ⟨P, h⟩).elim
    · exact q.root_unique h k
  let s : Cond := ⟨R, q.row, q.root_countable.insert _, q.row_countable, hu,
    q.row_unique, q.bounded⟩
  have hs : s.Extends q := ⟨subset_insert _ _, (Extends.refl q).2⟩
  refine ⟨s, hs.trans he, ?_, U, mem_insert _ _⟩
  rw [Legal] at hq ⊢
  rintro j P (h | h) hl
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    exact ⟨hi, fun t ht ↦ hd t (ht.trans (hs.atStage _))⟩
  · obtain ⟨hv, hd'⟩ := hq j P h hl
    exact ⟨hv, fun t ht ↦ hd' t (ht.trans (hs.atStage _))⟩

/-- Incorporate every applicable tag of a countable family in the root. -/
theorem Legal.add_tags (hp : p.Legal ξ) (S : Set Tag) (hs : S.Countable) :
    ∃ q : Cond, q.Extends p ∧ q.Legal ξ ∧
      ∀ i ∈ S, Valid i → i.stage < ξ → ∃ P, (i, P) ∈ q.root := by
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact ⟨p, Extends.refl p, hp, fun _ hi ↦ False.elim hi⟩
  obtain ⟨b, rfl⟩ := hs.exists_eq_range hn
  let T := {q : Cond // q.Legal ξ}
  have step : ∀ (n : ℕ) (s : T), ∃ t : T, t.val.Extends s.val ∧
      (Valid (b n) → (b n).stage < ξ → ∃ P, (b n, P) ∈ t.val.root) := by
    intro n s
    by_cases h : Valid (b n) ∧ (b n).stage < ξ
    · obtain ⟨t, he, ht, hm⟩ := s.property.add_tag h.1 h.2
      exact ⟨⟨t, ht⟩, he, fun _ _ ↦ hm⟩
    · exact ⟨s, Extends.refl _, fun hv hl ↦ (h ⟨hv, hl⟩).elim⟩
  choose f hf hg using step
  let u : ℕ → T := Nat.rec ⟨p, hp⟩ f
  obtain ⟨q, hq, he⟩ := chain_limit (u := fun n ↦ (u n).val) (fun n ↦ (u n).property)
    (fun n ↦ hf n (u n))
  refine ⟨q, he 0, hq, ?_⟩
  rintro _ ⟨n, rfl⟩ hv hl
  obtain ⟨P, hP⟩ := hg n (u n) hv hl
  exact ⟨P, (he (n + 1)).1 hP⟩

end Cond

end TopologyByExample.Scatter
