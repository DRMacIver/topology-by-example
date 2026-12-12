/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4

/-!
# A compactum with no local embedding into a disjoint set

Given a sequence of pairwise incomparable connected compacta, add an isolated
blank to each and take a closed subspace of their product. Each nonblank
coordinate prescribes all preceding coordinates. The prescriptions repeat
dense subsets of all previous pieces arbitrarily late. Thus every nonempty
open set contains a whole piece. A connected subset varying at one coordinate
has to lie in the corresponding piece.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Op0646
namespace Pieces

variable (G : ℕ → Type)

/-- Each coordinate is either blank or a point in the corresponding piece. -/
abbrev Product := ∀ n, Unit ⊕ G n

/-- Take the prefix prescribed at index `n`, insert a point, and leave the tail blank. -/
def insertPoint (n : ℕ) (p : Product G) (x : G n) : Product G :=
  update (fun i ↦ if i < n then p i else Sum.inl ()) n (Sum.inr x)

theorem insertPoint_of_lt {n i : ℕ} (p : Product G) (x : G n) (hi : i < n) :
    insertPoint G n p x i = p i := by
  simp [insertPoint, update_of_ne hi.ne, hi]

theorem insertPoint_of_gt {n i : ℕ} (p : Product G) (x : G n) (hi : n < i) :
    insertPoint G n p x i = Sum.inl () := by
  simp [insertPoint, update_of_ne hi.ne', hi.not_gt]

@[simp] theorem insertPoint_same (n : ℕ) (p : Product G) (x : G n) :
    insertPoint G n p x n = Sum.inr x := by simp [insertPoint]

variable [∀ n, TopologicalSpace (G n)] [∀ n, CompactSpace (G n)] [∀ n, MetrizableSpace (G n)]
  [∀ n, ConnectedSpace (G n)]

/-- Densely sample one piece using the second entry as the sample index. -/
def sample (a : ℕ × ℕ) := denseSeq (G a.1) a.2

/-- Code a blank prescription by zero and a previous piece and a dense point
by a positive integer. The second coordinate of the outer pair allows repetition. -/
def anchor (n : ℕ) : Product G :=
  match _h : n.unpair.1 with
  | 0 => fun _ ↦ Sum.inl ()
  | k + 1 => insertPoint G k.unpair.1 (anchor k.unpair.1) (sample G k.unpair)
termination_by n
decreasing_by
  have h₁ : n.unpair.1 ≤ n := Nat.unpair_left_le n
  have h₂ : k.unpair.1 ≤ k := Nat.unpair_left_le k
  omega

/-- The points compatible with all the prescribed prefixes. -/
def space : Set (Product G) :=
  {p | ∀ n, p n = Sum.inl () ∨ ∀ i < n, p i = anchor G n i}

theorem isClosed_space : IsClosed (space G) := by
  simp only [space, ofPred_forall, ofPred_or]
  refine isClosed_iInter fun n ↦ IsClosed.union
    (isClosed_eq (continuous_apply n) continuous_const) ?_
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply i) continuous_const

theorem insert_mem (n : ℕ) {p : Product G} (hp : p ∈ space G)
    (he : ∀ i < n, p i = anchor G n i) (x : G n) :
    insertPoint G n p x ∈ space G := by
  intro i
  rcases lt_trichotomy i n with h | rfl | h
  · rw [insertPoint_of_lt G p x h]
    exact (hp i).imp_right fun hi j hj ↦ (insertPoint_of_lt G p x (hj.trans h)).trans (hi j hj)
  · exact Or.inr fun j hj ↦ (insertPoint_of_lt G p x hj).trans (he j hj)
  · exact Or.inl (insertPoint_of_gt G p x h)

theorem prefix_mem (n : ℕ) : anchor G n ∈ space G := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    rw [anchor]
    split
    · exact fun _ ↦ Or.inl rfl
    · rename_i k e
      have h₁ := Nat.unpair_left_le n
      have h₂ := Nat.unpair_left_le k
      exact insert_mem G _ (ih _ (show k.unpair.1 < n by omega)) (fun _ _ ↦ rfl) _

/-- The entire nth piece, with the prefix attached. -/
def sheet (n : ℕ) (x : G n) : space G :=
  ⟨insertPoint G n (anchor G n) x, insert_mem G n (prefix_mem G n) (fun _ _ ↦ rfl) x⟩

theorem sheet_injective (n : ℕ) : Injective (sheet G n) := by
  intro x y h
  have := congrArg (fun p : space G ↦ p.val n) h
  simpa [sheet] using this

theorem continuous_sheet (n : ℕ) : Continuous (sheet G n) := by
  apply Continuous.subtype_mk
  refine continuous_pi fun i ↦ ?_
  by_cases hi : i = n
  · subst i
    simpa using (continuous_inr : Continuous (Sum.inr : G n → Unit ⊕ G n))
  · simp only [insertPoint, update_of_ne hi]
    exact continuous_const

/-- Approximate any compatible prefix with one prescribed at a later stage. -/
theorem approx (p : space G) (I : Finset ℕ) (V : ∀ i, Set (Unit ⊕ G i))
    (hV : ∀ i ∈ I, IsOpen (V i) ∧ p.val i ∈ V i) :
    ∃ n, ∀ i ∈ I, i < n ∧ anchor G n i ∈ V i := by
  classical
  obtain ⟨s, hs⟩ := I.finite_toSet.bddAbove
  have le : ∀ i ∈ I, i < s+1 := fun _ hi ↦ Nat.lt_succ_of_le (hs hi)
  let J := I.filter fun i ↦ p.val i ≠ Sum.inl ()
  by_cases hJ : J.Nonempty
  · let i := J.max' hJ
    obtain ⟨hi, hx⟩ := Finset.mem_filter.mp (J.max'_mem hJ)
    obtain ⟨x, ex⟩ : ∃ x : G i, p.val i = Sum.inr x := by
      cases e : p.val i with
      | inl t => exact (hx (e.trans (by cases t; rfl))).elim
      | inr x => exact ⟨x, rfl⟩
    obtain ⟨k, hk⟩ := (denseRange_denseSeq (G i)).exists_mem_open
      ((hV i hi).1.preimage (continuous_inr (X := Unit)))
      ⟨x, by rw [mem_preimage, ← ex]; exact (hV i hi).2⟩
    refine ⟨Nat.pair (Nat.pair i k + 1) (s+1), fun j hj ↦
      ⟨(le j hj).trans_le (Nat.right_le_pair _ _), ?_⟩⟩
    rw [anchor, Nat.unpair_pair]
    dsimp only
    rw [Nat.unpair_pair]
    rcases lt_trichotomy j i with h | rfl | h
    · rw [insertPoint_of_lt G _ _ h, ← (p.property i).resolve_left hx j h]
      exact (hV j hj).2
    · rw [insertPoint_same]
      exact hk
    · rw [insertPoint_of_gt G _ _ h]
      have hj' : p.val j = Sum.inl () := by
        by_contra hne
        exact h.not_ge (J.le_max' _ (Finset.mem_filter.mpr ⟨hj, hne⟩))
      simpa only [hj'] using (hV j hj).2
  · refine ⟨Nat.pair 0 (s+1), fun j hj ↦
      ⟨(le j hj).trans_le (Nat.right_le_pair _ _), ?_⟩⟩
    have hj' : p.val j = Sum.inl () := by
      by_contra hne
      exact hJ ⟨j, Finset.mem_filter.mpr ⟨hj, hne⟩⟩
    rw [anchor, Nat.unpair_pair]
    simpa only [hj'] using (hV j hj).2

theorem contains_sheet {U : Set (space G)} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ n, ∀ x, sheet G n x ∈ U := by
  obtain ⟨S, hs, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨p, hp⟩ := hu
  obtain ⟨I, V, hV, hS⟩ := isOpen_pi_iff.mp hs p.val hp
  obtain ⟨n, hn⟩ := approx G p I V hV
  refine ⟨n, fun x ↦ hS ?_⟩
  intro i hi
  change insertPoint G n _ x i ∈ V i
  rw [insertPoint_of_lt G _ _ (hn i hi).1]
  exact (hn i hi).2

theorem infinite_space : Infinite (space G) := by
  let f : ℕ → space G := fun n ↦ sheet G n (denseSeq (G n) 0)
  have ne : ∀ n m, n < m → f n ≠ f m := by
    intro n m h e
    have := congrArg (fun p : space G ↦ p.val m) e
    simp only [f, sheet, insertPoint_of_gt G _ _ h, insertPoint_same] at this
    contradiction
  refine Infinite.of_injective f fun n m h ↦ ?_
  exact le_antisymm (le_of_not_gt fun e ↦ ne m n e h.symm) (le_of_not_gt fun e ↦ ne n m e h)

/-- For a continuously embedded connected piece, some coordinate varies,
and the image is contained in the sheet at this coordinate. -/
theorem lands_in_sheet {n : ℕ} [Nontrivial (G n)] (f : G n → space G)
    (hc : Continuous f) (hf : Injective f) :
    ∃ m, ∃ g : G n → G m, Continuous g ∧ Injective g ∧ ∀ x, f x = sheet G m (g x) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne (G n)
  have e : ∃ m, (f a).val m ≠ (f b).val m := by
    by_contra! h
    exact hab (hf (Subtype.ext (funext h)))
  obtain ⟨m, hm⟩ := e
  have mem (j : ℕ) (x : G n) (h : (f x).val j ≠ Sum.inl ()) :
      ∀ y, (f y).val j ≠ Sum.inl () := by
    let E : Set (G n) := {y | (f y).val j ≠ Sum.inl ()}
    have he : IsClopen E := by
      have hb : IsClopen ({Sum.inl ()} : Set (Unit ⊕ G j)) := by
        convert (isClopen_range_inl : IsClopen (range (Sum.inl : Unit → Unit ⊕ G j))) using 1
        ext z
        cases z <;> simp
      exact hb.compl.preimage ((continuous_apply j).comp (continuous_subtypeVal.comp hc))
    intro y
    exact (show y ∈ E from he.eq_univ ⟨x, h⟩ ▸ mem_univ y)
  have hm' (x : G n) : (f x).val m ≠ Sum.inl () := by
    by_cases ha : (f a).val m = Sum.inl ()
    · exact mem m b (fun e ↦ hm (ha.trans e.symm)) x
    · exact mem m a ha x
  let r : Unit ⊕ G m → G m := Sum.elim (fun _ ↦ denseSeq (G m) 0) id
  have hr : Continuous r := continuous_const.sumElim continuous_id
  let g : G n → G m := fun x ↦ r ((f x).val m)
  have hfg (x : G n) : f x = sheet G m (g x) := by
    apply Subtype.ext
    funext i
    change (f x).val i = insertPoint G m _ _ i
    rcases lt_trichotomy i m with h | rfl | h
    · rw [insertPoint_of_lt G _ _ h]
      exact ((f x).property m).resolve_left (hm' x) i h
    · rw [insertPoint_same]
      unfold g
      cases e : (f x).val i with
      | inl t => exact (hm' x (e.trans (by cases t; rfl))).elim
      | inr y => rfl
    · rw [insertPoint_of_gt G _ _ h]
      by_contra hne
      have all := mem i x hne
      have aux (y : G n) := ((f y).property i).resolve_left (all y) m h
      exact hm ((aux a).trans (aux b).symm)
  refine ⟨m, g, hr.comp ((continuous_apply m).comp (continuous_subtypeVal.comp hc)), ?_, hfg⟩
  intro x y e
  apply hf
  rw [hfg x, hfg y, e]

end Pieces

open Pieces

/-- An antichain of nontrivial connected metrizable compacta produces a compact
metric space in which no nonempty open set embeds off itself. -/
theorem exists_compact_no_disjoint_injection (G : ℕ → Type) [∀ n, TopologicalSpace (G n)]
    [∀ n, CompactSpace (G n)]
    [∀ n, MetrizableSpace (G n)] [∀ n, ConnectedSpace (G n)] [∀ n, Nontrivial (G n)]
    (h : ∀ n m, ∀ f : G n → G m, Continuous f → Injective f → n = m) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ CompactSpace X ∧ MetrizableSpace X ∧
      ∀ U : Set X, IsOpen U → U.Nonempty → ∀ f : U → X,
        Continuous f → Injective f → ∃ x : U, f x ∈ U := by
  refine ⟨space G, inferInstance, infinite_space G, isCompact_iff_compactSpace.mp
    (isClosed_space G).isCompact, inferInstance, ?_⟩
  intro U ho hu f hc hf
  obtain ⟨n, hn⟩ := contains_sheet G ho hu
  let e : G n → U := fun x ↦ ⟨sheet G n x, hn x⟩
  have he : Continuous e := (continuous_sheet G n).subtype_mk _
  have hi : Injective e := fun _ _ h ↦ sheet_injective G n (congrArg Subtype.val h)
  obtain ⟨m, g, hg, hj, heq⟩ := lands_in_sheet G (f ∘ e) (hc.comp he) (hf.comp hi)
  obtain rfl := h n m g hg hj
  obtain ⟨x⟩ := (inferInstance : Nonempty (G n))
  refine ⟨e x, ?_⟩
  change (f ∘ e) x ∈ U
  rw [heq]
  exact hn _

end TopologyByExample.OpenProblems.Op0646
