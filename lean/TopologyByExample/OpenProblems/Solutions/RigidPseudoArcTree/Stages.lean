/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.RigidPseudoArcTree.Basic

/-!
# Finite stages of a tree of pointed continua

The last active coordinate locates a point of a finite stage on a single copy
of the factor. Each copy meets the preceding stage at its attachment point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.RigidPseudoArcTree

variable {P : Type*} {o : P} {parent : ℕ → ℕ} {attachment : ℕ → P}
variable (hp : ∀ n ≠ 0, parent n < n)

/-- Coordinates of a point on a finite branch. -/
noncomputable def pieceSeq (hp : ∀ n ≠ 0, parent n < n) (o : P) (attachment : ℕ → P)
    (n : ℕ) (t : P) : ℕ → P :=
  if _hn : n = 0 then update (fun _ ↦ o) n t
  else update (pieceSeq hp o attachment (parent n) (attachment n)) n t
termination_by n
decreasing_by exact hp n _hn

include hp

private theorem pieceSeq_self (n : ℕ) (t : P) : pieceSeq hp o attachment n t n = t := by
  rw [pieceSeq]
  split <;> simp

private theorem pieceSeq_above {n i : ℕ} (h : n < i) (t : P) :
    pieceSeq hp o attachment n t i = o := by
  induction n using Nat.strong_induction_on generalizing t with
  | ind n ih =>
    rw [pieceSeq]
    split
    · simp [h.ne']
    · rename_i hn
      simpa [h.ne'] using ih _ (hp n hn) ((hp n hn).trans h) (attachment n)

/-- The ancestor coordinates satisfy compatibility. -/
theorem pieceSeq_compatible (n : ℕ) (t : P) :
    Compatible o parent attachment (pieceSeq hp o attachment n t) := by
  classical
  induction n using Nat.strong_induction_on generalizing t with
  | ind n ih =>
    rw [pieceSeq]
    split
    · rename_i hn
      subst n
      exact ⟨fun i hi ↦ Or.inl (by simp [hi]), fun i j hi _ _ _ ↦ Or.inl (by simp [hi])⟩
    · rename_i hn
      let x := pieceSeq hp o attachment (parent n) (attachment n)
      have hx : Compatible o parent attachment x := ih _ (hp n hn) _
      constructor
      · intro i hi
        by_cases hin : i = n
        · subst i
          right
          simp [update_of_ne (hp n hi).ne, pieceSeq_self]
        · by_cases hpi : parent i = n
          · left
            rw [update_of_ne hin]
            apply pieceSeq_above hp
            exact (hp n hn).trans (hpi ▸ hp i hi)
          · simpa [hin, hpi] using hx.1 i hi
      · intro i j hi hj hij hs
        by_cases hin : i = n
        · subst i
          right
          rw [update_of_ne hij.symm]
          apply pieceSeq_above hp
          exact hs ▸ hp j hj
        · by_cases hjn : j = n
          · subst j
            left
            rw [update_of_ne hin]
            apply pieceSeq_above hp
            exact hs ▸ hp i hi
          · simpa [hin, hjn] using hx.2 i j hi hj hij hs

/-- Parametrization of the copy at node `n`. -/
noncomputable def stagePiece (hp : ∀ n ≠ 0, parent n < n) (o : P) (attachment : ℕ → P)
    (n : ℕ) (t : P) :
    Attached o parent attachment :=
  ⟨pieceSeq hp o attachment n t, pieceSeq_compatible hp n t⟩

/-- The varying coordinate recovers the parameter. -/
theorem stagePiece_self (n : ℕ) (t : P) :
    (stagePiece hp o attachment n t).val n = t := pieceSeq_self hp n t

/-- The copy at node `n` lies in stage `n + 1`. -/
theorem stagePiece_mem (n : ℕ) (t : P) : stagePiece hp o attachment n t ∈ finiteStage (n + 1) :=
  fun _ hi ↦ pieceSeq_above hp hi t

/-- The base point of a non-root piece is its parent's point of attachment. -/
theorem stagePiece_base {n : ℕ} (hn : n ≠ 0) :
    stagePiece hp o attachment n o = stagePiece hp o attachment (parent n) (attachment n) := by
  apply Subtype.ext
  funext i
  change pieceSeq .. = _
  rw [pieceSeq, dite_eq_right hn]
  by_cases hi : i = n
  · subst i
    exact (update_self ..).trans (pieceSeq_above hp (hp n hn) _).symm
  · exact update_of_ne hi ..

/-- Two active coordinates occur successively along one branch. -/
theorem le_parent_of_active (ha : ∀ n ≠ 0, attachment n ≠ o)
    (x : Attached o parent attachment) {n k : ℕ} (hkn : k < n)
    (hk : x.val k ≠ o) (hn : x.val n ≠ o) : k ≤ parent n := by
  classical
  induction n using Nat.strong_induction_on generalizing k with
  | ind n ih =>
    by_contra! hgap
    have hsearch : ∃ i : ℕ, parent n < i ∧ i < n ∧ x.val i ≠ o := ⟨k, hgap, hkn, hk⟩
    let j := Nat.find hsearch
    obtain ⟨hlj, hjn, hj⟩ := Nat.find_spec hsearch
    have hj0 : j ≠ 0 := Nat.ne_of_gt ((Nat.zero_le _).trans_lt hlj)
    have hn0 : n ≠ 0 := Nat.ne_of_gt ((Nat.zero_le _).trans_lt hkn)
    have hactive {m : ℕ} (hm : m ≠ 0) (h : x.val m ≠ o) : x.val (parent m) ≠ o := by
      rw [(x.property.1 m hm).resolve_left h]
      exact ha m hm
    rcases lt_trichotomy (parent j) (parent n) with hlt | heq | hgt
    · exact hlt.not_ge (ih j hjn hlj (hactive hn0 hn) hj)
    · exact hn ((x.property.2 j n hj0 hn0 hjn.ne heq).resolve_left hj)
    · exact Nat.find_min hsearch (hp j hj0) ⟨hgt, (hp j hj0).trans hjn, hactive hj0 hj⟩

/-- The last active coordinate identifies its finite-stage point. -/
theorem eq_stagePiece_of_active (ha : ∀ n ≠ 0, attachment n ≠ o)
    {x : Attached o parent attachment} {n : ℕ} (hx : x ∈ finiteStage (n + 1))
    (hn : x.val n ≠ o) : x = stagePiece hp o attachment n (x.val n) := by
  induction n using Nat.strong_induction_on generalizing x with
  | ind n ih =>
    by_cases h0 : n = 0
    · subst n
      apply Subtype.ext
      funext i
      rcases Nat.eq_zero_or_pos i with rfl | hi
      · exact (stagePiece_self hp _ _).symm
      · exact (hx i hi).trans (pieceSeq_above hp hi _).symm
    · let k := parent n
      have hk : k < n := hp n h0
      have ha' : x.val k = attachment n := (x.property.1 n h0).resolve_left hn
      let y := trunc hp n x
      have hy : y ∈ finiteStage (k + 1) := by
        intro j hj
        by_cases hjn : j < n
        · have he : x.val j = o := by
            by_contra hne
            exact (Nat.not_le_of_lt hj) (le_parent_of_active hp ha x hjn hne hn)
          simp [y, trunc, hjn, he]
        · simp [y, trunc, hjn]
      have hyk : y.val k = attachment n := by simpa [y, trunc, hk] using ha'
      have he := ih k hk hy (hyk ▸ ha n h0)
      rw [hyk] at he
      apply Subtype.ext
      funext i
      change x.val i = pieceSeq hp o attachment n (x.val n) i
      rw [pieceSeq, dite_eq_right h0]
      by_cases hin : i = n
      · subst i
        simp
      · rw [update_of_ne hin]
        by_cases hi : i < n
        · have h := congrArg (fun z : Attached o parent attachment ↦ z.val i) he
          simpa [y, trunc, hi, stagePiece, k] using h
        · have hni : n < i := lt_of_le_of_ne (le_of_not_gt hi) (Ne.symm hin)
          exact (hx i hni).trans (pieceSeq_above hp (hk.trans hni) _).symm

/-- Changing the parameter changes the point on a fixed piece. -/
theorem stagePiece_injective (n : ℕ) : Injective (stagePiece hp o attachment n) := by
  intro s t he
  simpa only [stagePiece_self] using congrArg (fun x : Attached o parent attachment ↦ x.val n) he

/-- Non-base parameters on distinct pieces give distinct points. -/
theorem stagePiece_index_eq {n m : ℕ} {s t : P} (hs : s ≠ o) (ht : t ≠ o)
    (he : stagePiece hp o attachment n s = stagePiece hp o attachment m t) : n = m := by
  rcases lt_trichotomy n m with h | h | h
  · have hval := stagePiece_mem (o := o) (attachment := attachment) hp n s m h
    rw [he, stagePiece_self] at hval
    exact (ht hval).elim
  · exact h
  · have hval := stagePiece_mem (o := o) (attachment := attachment) hp m t n h
    rw [← he, stagePiece_self] at hval
    exact (hs hval).elim

/-- Removing the last coordinate from a piece gives its base point. -/
theorem trunc_stagePiece (n : ℕ) (t : P) :
    trunc hp n (stagePiece hp o attachment n t) = stagePiece hp o attachment n o := by
  apply Subtype.ext
  funext i
  by_cases hin : i < n
  · change (if i < n then pieceSeq hp o attachment n t i else o) = pieceSeq hp o attachment n o i
    rw [ite_eq_left hin, pieceSeq, pieceSeq.eq_def hp o attachment n o]
    split <;> simp [hin.ne]
  · rcases lt_or_eq_of_le (le_of_not_gt hin) with hni | rfl
    · exact (ite_eq_right hin).trans (pieceSeq_above hp hni _).symm
    · exact (ite_eq_right hin).trans (stagePiece_self hp n o).symm

/-- The root piece fills the first nontrivial stage. -/
theorem finiteStage_one_eq : finiteStage (o := o) (parent := parent) (attachment := attachment) 1 =
    range (stagePiece hp o attachment 0) := by
  refine Subset.antisymm (fun x hx ↦ ⟨x.val 0, ?_⟩)
    (range_subset_iff.mpr (stagePiece_mem hp 0))
  apply Subtype.ext
  funext i
  rcases Nat.eq_zero_or_pos i with rfl | hi
  · exact stagePiece_self hp 0 _
  · exact (pieceSeq_above hp hi _).trans (hx i hi).symm

/-- One copy of the factor is attached at each successor stage. -/
theorem finiteStage_succ_eq (ha : ∀ n ≠ 0, attachment n ≠ o) (n : ℕ) :
    finiteStage (n + 1) = finiteStage n ∪ range (stagePiece hp o attachment n) := by
  apply Subset.antisymm
  · intro x hx
    by_cases h : x.val n = o
    · exact Or.inl fun i hi ↦ (lt_or_eq_of_le hi).elim (hx i) (fun he ↦ he ▸ h)
    · exact Or.inr ⟨_, (eq_stagePiece_of_active hp ha hx h).symm⟩
  · rintro x (hx | ⟨t, rfl⟩)
    · exact fun i hi ↦ hx i (by omega)
    · exact stagePiece_mem hp n t

/-- A new piece meets earlier pieces only at its attachment point. -/
theorem finiteStage_inter_piece (n : ℕ) :
    finiteStage n ∩ range (stagePiece hp o attachment n) = {stagePiece hp o attachment n o} := by
  ext x
  constructor
  · rintro ⟨hx, t, rfl⟩
    have h := hx n le_rfl
    rw [stagePiece_self] at h
    rw [h]
    rfl
  · rintro rfl
    refine ⟨fun i hi ↦ ?_, o, rfl⟩
    rcases lt_or_eq_of_le hi with h | rfl
    · exact pieceSeq_above hp h _
    · exact stagePiece_self hp n o

variable [TopologicalSpace P]

/-- A finite branch is a continuous copy of the factor. -/
theorem continuous_stagePiece (n : ℕ) : Continuous (stagePiece hp o attachment n) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  change Continuous (fun t : P ↦ pieceSeq hp o attachment n t i)
  by_cases h : i = n
  · subst i
    simp only [pieceSeq_self]
    exact continuous_id
  · by_cases hn : n = 0
    · subst n
      simpa [pieceSeq, h] using (continuous_const : Continuous (fun _ : P ↦ o))
    · have he (t : P) : pieceSeq hp o attachment n t i =
          pieceSeq hp o attachment (parent n) (attachment n) i := by
        rw [pieceSeq, dite_eq_right hn, update_of_ne h]
      simp only [he]
      exact continuous_const

/-- Finite stages exhaust a dense subspace of the countable product model. -/
theorem dense_iUnion_stagePiece (ha : ∀ n ≠ 0, attachment n ≠ o) :
    Dense (⋃ n, range (stagePiece hp o attachment n)) := by
  intro x
  apply mem_closure_of_tendsto (tendsto_trunc hp x)
  filter_upwards [Filter.eventually_gt_atTop 0] with n hn
  have hsubset (m : ℕ) (hm : 0 < m) :
      finiteStage m ⊆ ⋃ i, range (stagePiece hp o attachment i) := by
    induction m with
    | zero => omega
    | succ m ih =>
      by_cases hz : m = 0
      · simpa [hz, finiteStage_one_eq hp] using
          subset_iUnion (fun i ↦ range (stagePiece hp o attachment i)) 0
      · rw [finiteStage_succ_eq hp ha]
        exact union_subset (ih (by omega))
          (subset_iUnion (fun i ↦ range (stagePiece hp o attachment i)) m)
  apply hsubset n hn
  intro i hi
  simp [trunc, hi.not_gt]

omit hp in
/-- A stage is closed because it is cut out by coordinate equations. -/
theorem isClosed_finiteStage [T1Space P] (n : ℕ) :
    IsClosed (finiteStage (o := o) (parent := parent) (attachment := attachment) n) := by
  have he : finiteStage (o := o) (parent := parent) (attachment := attachment) n =
      ⋂ i, ⋂ (_ : n ≤ i), {x | x.val i ∈ ({o} : Set P)} := by
    ext
    simp [finiteStage]
  rw [he]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_singleton.preimage ((continuous_apply i).comp continuous_subtypeVal)


end TopologyByExample.RigidPseudoArcTree
