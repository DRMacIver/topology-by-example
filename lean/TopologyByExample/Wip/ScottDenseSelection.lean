/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottDenseLower
public import TopologyByExample.Theorems.ScottBranching
public import Mathlib.Topology.GDelta.Basic
import TopologyByExample.Theorems.SparseTwin051

/-!
# Countable selections in a compact set

A countable family of selected points can be chosen so that every
countable intersection of open sets containing the selection meets
all the lower sets indexed by the selection simultaneously. The same
conclusion persists on a sufficiently rich subfamily. In particular,
after assigning arbitrary labels in a compact neighbourhood in a Scott
space, one can keep a subfamily whose labels have a common lower bound.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open TopologyByExample.FirstCountableWellFilteredSober
open TopologyByExample.ScottBranching

namespace TopologyByExample.ScottDenseLower

variable {X : Type} [TopologicalSpace X] {D : X → Set X} {Y K : Set X}

/-- No countable intersection of opens containing `A` misses all the
points of `K` satisfying the requirements indexed by `S`. -/
@[expose] def Hits (D : X → Set X) (K S A : Set X) : Prop :=
  ∀ W : Set X, IsGδ W → A ⊆ W → ∃ y ∈ K ∩ W, ∀ x ∈ S, y ∈ D x

/-- Even after the labels are assigned, a subfamily whose labels have
a common lower bound can be used in the conclusion of `Hits`. -/
@[expose] def Selection (D : X → Set X) (K S : Set X) : Prop :=
  S.Countable ∧ S.Nonempty ∧ S ⊆ K ∧ Hits D K S S ∧ (∀ x ∈ S, ∃ y ∈ S, y ∈ D x) ∧
    ∀ (f : X → X) (L U : Set X), IsCompact L → IsOpen U → L ⊆ U → MapsTo f S L →
      ∃ d ∈ U, ∃ A ⊆ S, A.Nonempty ∧ (∀ x ∈ A, SpecLE d (f x)) ∧ Hits D K S A

/-- A closed restriction, together with a witness for the coverage. -/
private structure Piece (K Y : Set X) where
  carrier : Set X
  closed : IsClosed carrier
  bound : X
  mem : bound ∈ Y
  cover : Covers Y bound (K ∩ carrier)

private theorem Piece.inhabited (p : Piece K Y) : (K ∩ p.carrier).Nonempty := by
  obtain ⟨x, hx, -⟩ := p.cover _ p.mem (specLE_refl _)
  exact ⟨x, hx⟩

private theorem pieces (hk : IsCompact K) (hr : Refines D Y)
    (hl : ∀ i, ∀ x ∈ D i, ∀ z, SpecLE z x → z ∈ D i) :
    ∃ p : Piece K Y → X, (∀ a, p a ∈ K ∩ a.carrier) ∧
      ∀ a, ∀ U : Set X, IsOpen U → p a ∈ U → ∀ x : X, ∃ b : Piece K Y,
        b.carrier ⊆ a.carrier ∧ K ∩ b.carrier ⊆ U ∩ D x := by
  choose p hp hex using fun a : Piece K Y ↦
    compact_choice a.mem (hk.inter_right a.closed) a.cover
  refine ⟨p, hp, fun a U hu hx x ↦ ?_⟩
  obtain ⟨C, hc, hs, y, hy, -, hcov⟩ := hex a U hu hx
  obtain ⟨z, hz, hzy, h⟩ := hr.step y hy {x} (countable_singleton _)
  let F := a.carrier ∩ C ∩ closure {z}
  have cover : Covers Y z (K ∩ F) := by
    intro w hw hwz
    obtain ⟨v, ⟨⟨hv, hva⟩, hvC⟩, hvw⟩ := hcov w hw (hwz.trans hzy)
    exact ⟨v, ⟨hv, ⟨hva, hvC⟩, hvw.trans hwz⟩, hvw⟩
  refine ⟨⟨F, (a.closed.inter hc).inter isClosed_closure, z, hz, cover⟩,
    inter_subset_left.trans inter_subset_left, fun v hv ↦ ?_⟩
  exact ⟨hs ⟨⟨hv.1, hv.2.1.1⟩, hv.2.1.2⟩, hl x z (h x (mem_singleton _)) v hv.2.2⟩

private theorem countable_closure {ι : Type} (a : ι) (f : ι → ι → ℕ → ι) :
    ∃ S : Set ι, S.Countable ∧ S.Nonempty ∧ ∀ i ∈ S, ∀ j ∈ S, ∀ k, f i j k ∈ S := by
  let A : ℕ → Set ι := Nat.rec {a} fun _ T ↦ T ∪ ⋃ i ∈ T, ⋃ j ∈ T, range (f i j)
  have hm : Monotone A := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hc (n) : (A n).Countable := by
    induction n with
    | zero => exact countable_singleton _
    | succ n ih =>
      exact ih.union (ih.biUnion fun _ _ ↦ ih.biUnion fun _ _ ↦ countable_range _)
  refine ⟨⋃ n, A n, countable_iUnion hc, ⟨a, mem_iUnion.mpr ⟨0, mem_singleton _⟩⟩, ?_⟩
  intro i hi j hj k
  obtain ⟨n, hn⟩ := mem_iUnion.mp hi
  obtain ⟨m, hm'⟩ := mem_iUnion.mp hj
  refine mem_iUnion.mpr ⟨max n m + 1, Or.inr ?_⟩
  exact mem_iUnion₂.mpr ⟨i, hm (le_max_left _ _) hn,
    mem_iUnion₂.mpr ⟨j, hm (le_max_right _ _) hm', mem_range_self k⟩⟩

variable [FirstCountableTopology X]

/-- A countable system of closed restrictions. At the `n`th request
we are inside the `n`th basic neighbourhood of the current point, and
have met the first `n + 1` requirements from the whole system. -/
private theorem system (hk : IsCompact K) (hr : Refines D Y)
    (hl : ∀ i, ∀ x ∈ D i, ∀ z, SpecLE z x → z ∈ D i)
    {y : X} (hy : y ∈ Y) (hc : Covers Y y K) :
    ∃ (R : System ℕ) (q : ℕ → X), (∀ i, q i ∈ K) ∧ (∀ i, ∃ j, q j ∈ D (q i)) ∧
      ∀ A : Set ℕ, A.Nonempty → (∀ i ∈ A, ∀ n, ∃ j ∈ R.next i n, j ∈ A) →
        Hits D K (range q) (q '' A) := by
  obtain ⟨p, hp, he⟩ := pieces hk hr hl
  obtain ⟨U, hu, hU, hm, hb⟩ := exists_open_antitone_basis (X := X)
  choose f hf hf' using fun (a b : Piece K Y) (n : ℕ) ↦
    he a _ (hu (p a) n) (hU _ _) (p b)
  let start : Piece K Y := ⟨univ, isClosed_univ, y, hy, by rwa [inter_univ]⟩
  obtain ⟨S, hs, hn, hcl⟩ := countable_closure start f
  obtain ⟨e, heq⟩ := hs.exists_eq_range hn
  let F (i : ℕ) := (e i).carrier
  let q (i : ℕ) := p (e i)
  have go (i j n : ℕ) : ∃ k, F k ⊆ F i ∧ K ∩ F k ⊆ U (q i) n ∩ D (q j) := by
    have em (l) : e l ∈ S := heq.symm ▸ mem_range_self l
    have h := hcl _ (em i) _ (em j) n
    rw [heq] at h
    obtain ⟨k, hk⟩ := h
    exact ⟨k, by rw [show F k = _ from congrArg Piece.carrier hk]; exact hf _ _ _,
      by rw [show F k = _ from congrArg Piece.carrier hk]; exact hf' _ _ _⟩
  let N (i n : ℕ) := {k | F k ⊆ F i ∧ K ∩ F k ⊆ U (q i) n ∧
    ∀ j ≤ n, K ∩ F k ⊆ D (q j)}
  have hanti (i) : Antitone (N i) := by
    intro n m h k hk
    exact ⟨hk.1, hk.2.1.trans (hm _ h), fun j hj ↦ hk.2.2 j (hj.trans h)⟩
  have hne (i n) : (N i n).Nonempty := by
    have step (m) : ∃ k, F k ⊆ F i ∧ K ∩ F k ⊆ U (q i) n ∧ ∀ j ≤ m, K ∩ F k ⊆ D (q j) := by
      induction m with
      | zero =>
        obtain ⟨k, hk, h⟩ := go i 0 n
        exact ⟨k, hk, h.trans inter_subset_left, fun j hj ↦
          (Nat.eq_zero_of_le_zero hj).symm ▸ h.trans inter_subset_right⟩
      | succ m ih =>
        obtain ⟨k, hk, h, hh⟩ := ih
        obtain ⟨l, hl, hl'⟩ := go k (m + 1) 0
        refine ⟨l, hl.trans hk, (inter_subset_inter_right _ hl).trans h, fun j hj ↦ ?_⟩
        rcases hj.eq_or_lt with rfl | hlt
        · exact hl'.trans inter_subset_right
        exact (inter_subset_inter_right _ hl).trans (hh j (Nat.le_of_lt_succ hlt))
    exact step n
  have hre (i n) (j) (h : j ∈ N i n) : ∃ m, N j m ⊆ N i n := by
    exact ⟨n, fun k hk ↦ ⟨hk.1.trans h.1, (inter_subset_inter_right _ hk.1).trans h.2.1,
      fun l hl ↦ hk.2.2 l hl⟩⟩
  refine ⟨⟨N, hanti, hne, hre⟩, q, fun i ↦ (hp (e i)).1, ?_, ?_⟩
  · intro i
    obtain ⟨j, -, hj⟩ := go i i 0
    exact ⟨j, (hj (hp (e j))).2⟩
  intro A hA hnext W hw hsW
  obtain ⟨V, hv, rfl⟩ := hw.eq_iInter_nat
  have step (n : ℕ) (i : A) : ∃ j : A, F j.val ⊆ F i.val ∧
      K ∩ F j.val ⊆ V n ∩ D (q n) := by
    have h : q i.val ∈ ⋂ k, V k := hsW (mem_image_of_mem _ i.property)
    obtain ⟨l, hl⟩ := hb _ _ ((hv n).mem_nhds (mem_iInter.mp h n))
    obtain ⟨j, hj, hj'⟩ := hnext i.val i.property (max l n)
    exact ⟨⟨j, hj'⟩, hj.1, subset_inter (hj.2.1.trans ((hm _ (le_max_left _ _)).trans hl))
      (hj.2.2 n (le_max_right _ _))⟩
  choose next hn hn' using step
  let a : ℕ → A := Nat.rec ⟨hA.some, hA.some_mem⟩ next
  have hdec : Antitone (fun i ↦ F (a i).val) := antitone_nat_of_succ_le fun i ↦ hn i (a i)
  have fin (s : Finset ℕ) : (K ∩ ⋂ n ∈ s, F (a n).val).Nonempty := by
    obtain ⟨v, hv, hv'⟩ := (e (a (s.sup id)).val).inhabited
    exact ⟨v, hv, mem_iInter₂.mpr fun i hi ↦ hdec (Finset.le_sup (f := id) hi) hv'⟩
  obtain ⟨z, hz, hz'⟩ := hk.inter_iInter_nonempty _ (fun i ↦ (e (a i).val).closed) fin
  have ok (n) := hn' n (a n)
    (show z ∈ K ∩ F (a (n + 1)).val from ⟨hz, mem_iInter.mp hz' (n + 1)⟩)
  refine ⟨z, ⟨hz, mem_iInter.mpr fun n ↦ (ok n).1⟩, ?_⟩
  rintro _ ⟨i, rfl⟩
  exact (ok i).2

variable [ScottTopologySpace X] [LocallyCompactSpace X]

/-- Keep all the requirements even when the labels are thinned by
the common lower bound lemma. -/
theorem select_dense (hk : IsCompact K) (hr : Refines D Y)
    (hl : ∀ i, ∀ x ∈ D i, ∀ z, SpecLE z x → z ∈ D i)
    {y : X} (hy : y ∈ Y) (hc : Covers Y y K) :
    ∃ S, Selection D K S := by
  obtain ⟨R, q, hq, hd, hh⟩ := system hk hr hl hy hc
  have whole : Hits D K (range q) (range q) := by
    simpa using hh univ univ_nonempty (fun i _ n ↦
      let ⟨j, hj⟩ := R.inhabited i n
      ⟨j, hj, mem_univ _⟩)
  refine ⟨range q, countable_range q, range_nonempty q, range_subset_iff.mpr hq, whole, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    obtain ⟨j, hj⟩ := hd i
    exact ⟨q j, mem_range_self j, hj⟩
  intro f L U hL hU hLU hm
  obtain ⟨d, hd, A, hn, -, hda, h⟩ :=
    select R (f ∘ q) hL (fun i ↦ hm (mem_range_self i)) hU hLU 0 0
  exact ⟨d, hd, q '' A, image_subset_range _ _, hn.image _, forall_mem_image.mpr hda, hh A hn h⟩

end TopologyByExample.ScottDenseLower
