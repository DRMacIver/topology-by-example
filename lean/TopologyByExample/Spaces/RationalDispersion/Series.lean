/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalDispersion.Rim
public import Mathlib.Data.Nat.Pairing

/-!
# A countable system of cuts with controlled traces

Alternate neighbourhood refinements with separations of pairs of finite
intersections of earlier closed sides. A new cut meets the earlier frontiers
in a finite set, or on these frontiers it exactly copies the truth of an
earlier finite intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.RationalDispersion

/-! ## Refining an open neighbourhood around a discrete set

Produce a countable family of basic open sets covering one closed set
and avoiding another. Each closure meets a specified closed discrete set
at most once. The positive-index closures are pairwise disjoint and the
union of all the frontiers remains closed discrete.
-/

section

variable {X : Type} [TopologicalSpace X]

/-- One stage of the countable construction. -/
structure Sparse (U : ℕ → Set X) : Prop where
  /-- All the sets are open. -/
  opened (k : ℕ) : IsOpen (U k)
  /-- At positive indices the closures are pairwise disjoint. -/
  apart (j k : ℕ) (hne : j ≠ k) : Disjoint (closure (U (j+1))) (closure (U (k+1)))
  /-- The whole stage adds only a closed discrete set of boundary points. -/
  edges : Thin (⋃ k, frontier (U k))

/-- A stage with just a single cut. -/
def single (U : Set X) : ℕ → Set X
  | 0 => U
  | _+1 => ∅

theorem sparse_single {U : Set X} (ho : IsOpen U) (ht : Thin (frontier U)) :
    Sparse (single U) where
  opened k := by
    cases k
    · exact ho
    exact isOpen_empty
  apart _ _ _ := by simp only [single, closure_empty, disjoint_empty]
  edges := ht.mono (iUnion_subset fun k ↦ by cases k <;> simp [single])

variable [SecondCountableTopology X] [Nonempty X] [T1Space X]

private theorem neighbourhoods (hr : Rim X) {D : Set X} (hd : Thin D) :
    ∃ (f : ℕ → X) (U : ℕ → Set X), (∀ n, IsOpen (U n)) ∧ (∀ n, f n ∈ U n) ∧
      (∀ x, ∃ n, x ∈ U n) ∧ ∀ n, ∀ x ∈ D, x ∈ closure (U n) → x = f n := by
  have h (x : X) : ∃ U, IsOpen U ∧ x ∈ U ∧ closure U ⊆ (D \ {x})ᶜ := by
    have hc := (hd.mono (sdiff_subset (s := D) (t := {x}))).closed
    obtain ⟨U, h₁, h₂, h₃, _⟩ := hr x _ (hc.isOpen_compl.mem_nhds (by simp))
    exact ⟨U, h₁, h₂, h₃⟩
  choose V hv hx hsub using h
  obtain ⟨A, ha, he⟩ := countable_cover_nhds fun x ↦ (hv x).mem_nhds (hx x)
  have he' (x : X) : ∃ a ∈ A, x ∈ V a := by
    have hm : x ∈ ⋃ y ∈ A, V y := he.symm ▸ mem_univ x
    obtain ⟨a, ha', hxa⟩ := mem_iUnion₂.mp hm
    exact ⟨a, ha', hxa⟩
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨a, ha', _⟩ := he' x
  obtain ⟨f, hf⟩ := ha.exists_eq_range ⟨a, ha'⟩
  refine ⟨f, V ∘ f, fun _ ↦ hv _, fun _ ↦ hx _, ?_, ?_⟩
  · intro y
    obtain ⟨b, hb, hy⟩ := he' y
    rw [hf] at hb
    obtain ⟨n, rfl⟩ := hb
    exact ⟨n, hy⟩
  exact fun n y hy hy' ↦ Classical.byContradiction fun hne ↦ hsub _ hy' ⟨hy, hne⟩

private theorem neighbourhood_cuts (hr : Rim X) {D B : Set X} (hd : Thin D)
    (hb : IsClosed B) :
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n)) ∧ (D \ B ⊆ ⋃ n, V n) ∧
      (∀ n, Disjoint (closure (V n)) B) ∧ (∀ n, (closure (V n) ∩ D).Finite) ∧
      Pairwise (fun i j ↦ Disjoint (closure (V i)) (closure (V j))) ∧
      Thin (⋃ n, frontier (V n)) := by
  classical
  obtain ⟨f, U, ho, hf, hu, hD⟩ := neighbourhoods hr hd
  let W (n : ℕ) := U n \ (B ∪ ⋃ i < n, closure (U i))
  have hw (n) : IsOpen (W n) :=
    (ho n).sdiff (hb.union ((finite_Iio n).isClosed_biUnion (fun i _ ↦ isClosed_closure)))
  have h (n : ℕ) : ∃ V, IsOpen V ∧ (f n ∈ W n → f n ∈ V) ∧
      closure V ⊆ W n ∧ Thin (frontier V) := by
    by_cases he : f n ∈ W n
    · obtain ⟨V, h₁, h₂, h₃, h₄⟩ := hr _ _ ((hw n).mem_nhds he)
      exact ⟨V, h₁, fun _ ↦ h₂, h₃, h₄⟩
    exact ⟨∅, isOpen_empty, fun h ↦ (he h).elim, by simp, by simpa using (thin_empty (X := X))⟩
  choose V hv hV hs ht using h
  have he {x : X} {i j : ℕ} (hi : x ∈ U i) (hj : x ∈ closure (V j)) : j ≤ i := by
    by_contra! hlt
    exact (hs j hj).2 (Or.inr (mem_iUnion₂.mpr ⟨i, hlt, subset_closure hi⟩))
  refine ⟨V, hv, ?_, ?_, ?_, ?_, ?_⟩
  · rintro x ⟨hx, hx'⟩
    let n := Nat.find (hu x)
    have hn : x ∈ U n := Nat.find_spec (hu x)
    have hxn : x = f n := hD n x hx (subset_closure hn)
    have hw' : x ∈ W n := by
      refine ⟨hn, ?_⟩
      rintro (hb' | hi)
      · exact hx' hb'
      obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hi
      exact Nat.find_min (hu x) hi ((hD i x hx hi').symm ▸ hf i)
    exact mem_iUnion.mpr ⟨n, hxn.symm ▸ hV n (hxn ▸ hw')⟩
  · exact fun n ↦ disjoint_left.mpr fun x h' hx ↦ (hs n h').2 (Or.inl hx)
  · exact fun n ↦ (finite_singleton (f n)).subset fun x hx ↦
      hD n x hx.2 (subset_closure (hs n hx.1).1)
  · intro i j hne
    exact disjoint_left.mpr fun x hi hj ↦ hne
      (le_antisymm (he (hs j hj).1 hi) (he (hs i hi).1 hj))
  intro x
  obtain ⟨n, hn⟩ := hu x
  obtain ⟨T, hT, hfin⟩ := thin_biUnion (finite_Iic n) (fun i _ ↦ ht i) x
  refine ⟨U n ∩ T, inter_mem ((ho n).mem_nhds hn) hT, hfin.subset ?_⟩
  rintro y ⟨hy, hy', hy''⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hy
  exact ⟨mem_iUnion₂.mpr ⟨i, he hy' (frontier_subset_closure hi), hi⟩, hy''⟩

theorem Rim.cover (hr : Rim X) {D A B : Set X} (hd : Thin D)
    (ha : IsClosed A) (hb : IsClosed B) (hab : Disjoint A B) :
    ∃ U : ℕ → Set X, Sparse U ∧ A ⊆ ⋃ k, U k ∧ (∀ k, Disjoint (closure (U k)) B) ∧
      ∀ k, (closure (U k) ∩ D).Finite := by
  obtain ⟨V, hv, hcov, hB, hfin, hap, ht⟩ := neighbourhood_cuts hr hd hb
  have hc : Disjoint (A \ ⋃ i, V i) (B ∪ D) := by
    refine disjoint_left.mpr fun x hx h ↦ ?_
    rcases h with h | h
    · exact disjoint_left.mp hab hx.1 h
    exact hx.2 (hcov ⟨h, disjoint_left.mp hab hx.1⟩)
  obtain ⟨W, hw, hw', hw'', hW⟩ := hr.separate (ha.inter (isOpen_iUnion hv).isClosed_compl)
    (hb.union hd.closed) hc
  let U : ℕ → Set X := fun i ↦ Nat.casesOn (motive := fun _ ↦ Set X) i W V
  refine ⟨U, ⟨?_, fun j k hj ↦ hap hj, ?_⟩, ?_, ?_, ?_⟩
  · rintro (_ | k)
    · exact hw
    exact hv k
  · refine (hW.union ht).mono (iUnion_subset ?_)
    rintro (_ | k)
    · exact subset_union_left
    exact (subset_iUnion (fun i ↦ frontier (V i)) k).trans subset_union_right
  · intro x hx
    by_cases h : x ∈ ⋃ i, V i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨i+1, hi⟩
    exact mem_iUnion.mpr ⟨0, hw' ⟨hx, h⟩⟩
  · rintro (_ | k)
    · exact hw''.mono_right subset_union_left
    exact hB k
  rintro (_ | k)
  · exact finite_empty.subset fun x hx ↦ disjoint_left.mp hw'' hx.1 (Or.inr hx.2)
  exact hfin k

end

/-- An indexed list of countable stages of cuts. -/
abbrev Series (X : Type) := ℕ → ℕ → Set X

/-- A stage, a cut at that stage and the choice of closed side. -/
abbrev Letter := ℕ × ℕ × Bool

/-- A formal finite intersection of closed sides. -/
abbrev Term := Finset Letter

variable {X : Type} [TopologicalSpace X]

/-- The inner closed side is the closure of the cut. The outer one
is the complement of the cut itself. -/
def side (U : Series X) (i : Letter) : Set X :=
  if i.2.2 then closure (U i.1 i.2.1) else (U i.1 i.2.1)ᶜ

/-- A finite intersection of closed sides. -/
def term (U : Series X) (s : Term) : Set X := ⋂ i ∈ s, side U i

/-- All letters of the term precede stage n. -/
def Early (s : Term) (n : ℕ) : Prop := ∀ i ∈ s, i.1 < n

/-- Union of all frontiers added before stage n. -/
def past (U : Series X) (n : ℕ) := ⋃ m < n, ⋃ k, frontier (U m k)

/-- A cut copies one earlier test on the old frontiers, or sees only
finitely many of their points. -/
def Recorded (U : Series X) (n : ℕ) (V : Set X) : Prop :=
  (closure V ∩ past U n).Finite ∨
    ∃ s, Early s n ∧ (closure V ∩ past U n ⊆ term U s) ∧ (term U s ∩ past U n ⊆ V)

/-- The conditions on the countable system of cuts. -/
structure Controlled (U : Series X) : Prop where
  /-- Every stage has discrete boundary and almost disjoint supports. -/
  sparse (n : ℕ) : Sparse (U n)
  /-- The cuts form an open basis refining neighbourhoods by closures. -/
  refines (x : X) (W : Set X) (h : W ∈ 𝓝 x) :
    ∃ n k, x ∈ U n k ∧ closure (U n k) ⊆ W
  /-- Disjoint terms can be separated by cuts. -/
  separates (s t : Term) (h : Disjoint (term U s) (term U t)) :
    ∃ n k, term U s ⊆ U n k ∧ Disjoint (closure (U n k)) (term U t)
  /-- Later tests on old boundaries need only earlier information. -/
  recorded (n k : ℕ) : Recorded U n (U n k)

theorem side_closed {U : Series X} (ho : ∀ n, Sparse (U n)) (i : Letter) :
    IsClosed (side U i) := by
  unfold side
  split
  · exact isClosed_closure
  exact ((ho _).opened _).isClosed_compl

theorem term_closed {U : Series X} {n : ℕ} (ho : ∀ m < n, Sparse (U m)) {s : Term}
    (hs : Early s n) : IsClosed (term U s) := by
  refine isClosed_biInter fun i hi ↦ ?_
  unfold side
  split
  · exact isClosed_closure
  exact ((ho _ (hs i hi)).opened _).isClosed_compl

private def prior (U : Series X) (n : ℕ) : Series X :=
  fun m ↦ if m < n then U m else fun _ ↦ ∅

private theorem prior_past (U : Series X) (n : ℕ) :
    past (prior U n) n = past U n := by
  refine iUnion_congr fun m ↦ iUnion_congr fun hm ↦ ?_
  rw [show prior U n m = U m from ite_eq_left hm]

private theorem prior_term (U : Series X) {s : Term} {n : ℕ} (h : Early s n) :
    term (prior U n) s = term U s := by
  refine iInter_congr fun i ↦ iInter_congr fun hi ↦ ?_
  unfold side
  rw [show prior U n i.1 = U i.1 from ite_eq_left (h i hi)]

private abbrev Task := (ℕ × ℕ) ⊕ (Term × Term)

private def Meets (B : ℕ → Set X) (U : Series X) (n : ℕ) (V : ℕ → Set X) : Task → Prop
  | .inl (i, j) => closure (B i) ⊆ B j →
      closure (B i) ⊆ ⋃ k, V k ∧ ∀ k, closure (V k) ⊆ B j
  | .inr (s, t) => Early s n → Early t n → Disjoint (term U s) (term U t) →
      term U s ⊆ V 0 ∧ Disjoint (closure (V 0)) (term U t)

variable [T1Space X] [SecondCountableTopology X] [Nonempty X]

private theorem next_stage (hr : Rim X) (B : ℕ → Set X) (hB : ∀ j, IsOpen (B j))
    (task : Task) (n : ℕ) (U : Series X) :
    ∃ V : ℕ → Set X, (∀ m < n, Sparse (U m)) →
      Sparse V ∧ (∀ k, Recorded U n (V k)) ∧ Meets B U n V task := by
  classical
  by_cases ho : ∀ m < n, Sparse (U m)
  swap
  · exact ⟨fun _ ↦ ∅, fun h ↦ (ho h).elim⟩
  have hd : Thin (past U n) := thin_biUnion (finite_Iio n) fun m hm ↦ (ho m hm).edges
  have blank : Sparse (single (∅ : Set X)) ∧ ∀ k, Recorded U n (single ∅ k) :=
    ⟨sparse_single isOpen_empty (by simpa using (thin_empty (X := X))),
      fun k ↦ Or.inl (by cases k <;> simp [single])⟩
  rcases task with ⟨i, j⟩ | ⟨s, t⟩
  · by_cases h : closure (B i) ⊆ B j
    swap
    · exact ⟨_, fun _ ↦ ⟨blank.1, blank.2, fun h' ↦ (h h').elim⟩⟩
    have hdis : Disjoint (closure (B i)) (B j)ᶜ :=
      disjoint_left.mpr fun _ hx hy ↦ hy (h hx)
    obtain ⟨V, hv, hc, he, hf⟩ := hr.cover hd isClosed_closure (hB j).isClosed_compl hdis
    exact ⟨V, fun _ ↦ ⟨hv, fun k ↦ Or.inl (hf k), fun _ ↦ ⟨hc, fun k _ hx ↦
      Classical.byContradiction fun h' ↦ disjoint_left.mp (he k) hx h'⟩⟩⟩
  by_cases h : Early s n ∧ Early t n ∧ Disjoint (term U s) (term U t)
  swap
  · exact ⟨_, fun _ ↦ ⟨blank.1, blank.2, fun a b c ↦ (h ⟨a, b, c⟩).elim⟩⟩
  obtain ⟨hs, ht, he⟩ := h
  let T := term U t ∪ (past U n \ term U s)
  have hc : IsClosed T :=
    (term_closed ho ht).union (hd.mono (sdiff_subset (t := term U s))).closed
  have hdis : Disjoint (term U s) T := disjoint_left.mpr fun x hx hT ↦
    hT.elim (disjoint_left.mp he hx) fun h ↦ h.2 hx
  obtain ⟨W, hw, hsub, ha, hf⟩ := hr.separate (term_closed ho hs) hc hdis
  refine ⟨single W, fun _ ↦ ⟨sparse_single hw hf, ?_, fun _ _ _ ↦
    ⟨hsub, ha.mono_right subset_union_left⟩⟩⟩
  rintro (_ | k)
  · refine Or.inr ⟨s, hs, ?_, fun _ hx ↦ hsub hx.1⟩
    exact fun x hx ↦ Classical.byContradiction fun h ↦
      disjoint_left.mp ha hx.1 (Or.inr ⟨hx.2, h⟩)
  exact Or.inl (by simp [single])

private theorem run (hr : Rim X) (B : ℕ → Set X) (hB : ∀ j, IsOpen (B j))
    (task : ℕ → Task) :
    ∃ U : Series X, ∀ n, Sparse (U n) ∧ (∀ k, Recorded U n (U n k)) ∧
      Meets B (prior U n) n (U n) (task n) := by
  let F (n : ℕ) (old : ∀ m, m < n → ℕ → Set X) :=
    (next_stage hr B hB (task n) n
      (fun m ↦ if h : m < n then old m h else fun _ ↦ ∅)).choose
  let U : Series X := fun n ↦ Nat.strongRecOn n F
  refine ⟨U, ?_⟩
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    have hp : ∀ m < n, Sparse (prior U n m) := by
      intro m hm
      rw [show prior U n m = U m from ite_eq_left hm]
      exact (ih m hm).1
    have he : U n = (next_stage hr B hB (task n) n (prior U n)).choose := by
      rw [show U n = F n (fun m _ ↦ U m) from Nat.strongRecOn_eq F n]
      unfold F
      have hfun : (fun m ↦ if _h : m < n then U m else fun _ ↦ ∅) = prior U n := by
        funext m
        simp only [prior, dite_eq_ite]
      exact congrArg (fun V ↦ (next_stage hr B hB (task n) n V).choose) hfun
    obtain ⟨h₁, h₂, h₃⟩ := (next_stage hr B hB (task n) n (prior U n)).choose_spec hp
    rw [he]
    refine ⟨h₁, fun k ↦ ?_, h₃⟩
    have hk := h₂ k
    rw [Recorded, prior_past] at hk
    rcases hk with h | ⟨s, hs, h, h'⟩
    · exact Or.inl h
    rw [prior_term U hs] at h h'
    exact Or.inr ⟨s, hs, h, h'⟩

theorem Rim.exists_controlled (hr : Rim X) : ∃ U : Series X, Controlled U := by
  obtain ⟨B, hb⟩ := exists_seq_basis X
  obtain ⟨g, hg⟩ := exists_surjective_nat Task
  let task (n : ℕ) := g n.unpair.1
  have hall (t : Task) (k : ℕ) : ∃ n ≥ k, task n = t := by
    obtain ⟨i, rfl⟩ := hg t
    exact ⟨Nat.pair i k, Nat.right_le_pair i k, by simp [task]⟩
  obtain ⟨U, hu⟩ := run hr B (fun i ↦ hb.isOpen (mem_range_self i)) task
  refine ⟨U, fun n ↦ (hu n).1, ?_, ?_, fun n ↦ (hu n).2.1⟩
  · intro x W hx
    obtain ⟨_, ⟨j, rfl⟩, hxj, hj⟩ := hb.mem_nhds_iff.mp hx
    obtain ⟨V, hv, hxv, hsub, _⟩ := hr x _
      ((hb.isOpen (mem_range_self j)).mem_nhds hxj)
    obtain ⟨_, ⟨i, rfl⟩, hxi, hi⟩ := hb.exists_subset_of_mem_open hxv hv
    obtain ⟨n, _, hn⟩ := hall (.inl (i, j)) 0
    have h := (hu n).2.2
    rw [hn, Meets] at h
    obtain ⟨hc, he⟩ := h ((closure_mono hi).trans hsub)
    obtain ⟨k, hk⟩ := mem_iUnion.mp (hc (subset_closure hxi))
    exact ⟨n, k, hk, (he k).trans hj⟩
  intro s t hd
  let m := (s ∪ t).sup (fun i ↦ i.1)
  obtain ⟨n, hmn, hn⟩ := hall (.inr (s, t)) (m+1)
  have hs : Early s n := fun i hi ↦ lt_of_le_of_lt
    (Finset.le_sup (f := fun i : Letter ↦ i.1) (Finset.mem_union_left t hi)) hmn
  have ht : Early t n := fun i hi ↦ lt_of_le_of_lt
    (Finset.le_sup (f := fun i : Letter ↦ i.1) (Finset.mem_union_right s hi)) hmn
  have h := (hu n).2.2
  rw [hn, Meets, prior_term U hs, prior_term U ht] at h
  exact ⟨n, 0, h hs ht hd⟩

end TopologyByExample.RationalDispersion
