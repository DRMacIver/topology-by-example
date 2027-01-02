/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Uncountable.Basic

/-!
# Positive boxes in a countable power of Cantor space

On a binary tree of positive closed sets, decide at depth `i` whether
to fix coordinate `i` or to separate the two children by that coordinate
at every subsequent split. In the latter case the coordinate recovers
the branch locally, so richness can be applied simultaneously to all
these coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Transversal.UncountableCutoff

open Paths

/-- Agreement in the first `n` bits of the first `n` coordinates. -/
private def square (x : ℕ → Path) (n : ℕ) : Set (ℕ → Path) :=
  {y | ∀ i < n, ∀ j < n, y i j = x i j}

/-- Square restrictions preserve closedness. -/
private theorem closed_square (x : ℕ → Path) (n : ℕ) : IsClosed (square x n) := by
  simp only [square, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun j ↦
    isClosed_iInter fun _ ↦ isClosed_eq ((continuous_apply j).comp (continuous_apply i))
      continuous_const

/-- Every fibre at this coordinate is small inside the given set. -/
private def Free (J : Set (Set (ℕ → Path))) (K : Set (ℕ → Path)) (i : ℕ) : Prop :=
  ∀ z : Path, {x ∈ K | x i = z} ∈ J

/-- Closed positive sets serve as nodes. -/
private abbrev Piece (J : Set (Set (ℕ → Path))) :=
  {K : Set (ℕ → Path) // IsClosed K ∧ K ∉ J}

variable {J : Set (Set (ℕ → Path))} {K L : Set (ℕ → Path)}

/-- A free coordinate stays free at every descendant. -/
private theorem Free.mono {i : ℕ} (h : Free J K i) (hJ : SmallLaw J) (hl : L ⊆ K) :
    Free J L i := by
  intro z
  refine hJ.lower ?_ (h z)
  exact fun _ hx ↦ ⟨hl hx.1, hx.2⟩

/-- Every square about the chosen point meets `K` positively. At free
coordinates we may also avoid one prescribed value per coordinate. -/
private theorem good_point (hJ : SmallLaw J) (hk : K ∉ J) (z : ℕ → Path) :
    ∃ x : ℕ → Path, (∀ i, Free J K i → x i ≠ z i) ∧ ∀ n, K ∩ square x n ∉ J := by
  let C := ⋃ n, range fun x ↦ K ∩ square x n
  have hc : C.Countable := by
    refine countable_iUnion fun n ↦ ?_
    let cell (w : Fin n → Fin n → Bool) := {y : ℕ → Path | ∀ i j : Fin n, y i j = w i j}
    refine (countable_range (fun w ↦ K ∩ cell w)).mono ?_
    rintro _ ⟨x, rfl⟩
    refine ⟨fun i j ↦ x i j, congrArg (K ∩ ·) ?_⟩
    ext y
    exact ⟨fun h i hi j hj ↦ h ⟨i, hi⟩ ⟨j, hj⟩, fun h i j ↦ h i i.isLt j j.isLt⟩
  let B := C ∪ range fun i ↦ {x ∈ K | x i = z i}
  have hb : B.Countable := hc.union (countable_range _)
  have : Countable (B ∩ J : Set _) := (hb.mono inter_subset_left).to_subtype
  have hs : (⋃ U : ↥(B ∩ J), U.val) ∈ J := hJ.unions _ fun U ↦ U.property.2
  obtain ⟨x, hx, hn⟩ := not_subset.mp fun h ↦ hk (hJ.lower h hs)
  refine ⟨x, fun i hi he ↦ hn (mem_iUnion.mpr ?_), fun n hm ↦ hn (mem_iUnion.mpr ?_)⟩
  · exact ⟨⟨_, .inr (mem_range_self i), hi (z i)⟩, hx, he⟩
  · exact ⟨⟨_, .inl (mem_iUnion.mpr ⟨n, mem_range_self x⟩), hm⟩, hx, fun _ _ _ _ ↦ rfl⟩

/-- Fix the new coordinate whenever there is a positive fibre. -/
private theorem restrict (n : ℕ) (u : Piece J) :
    ∃ q : Piece J, q.val ⊆ u.val ∧
      (¬Free J u.val n → ∀ x ∈ q.val, ∀ y ∈ q.val, x n = y n) := by
  by_cases h : Free J u.val n
  · exact ⟨u, Subset.rfl, fun hn ↦ (hn h).elim⟩
  obtain ⟨z, hz⟩ := not_forall.mp h
  have hc : IsClosed {x ∈ u.val | x n = z} :=
    u.property.1.inter (isClosed_eq (continuous_apply n) continuous_const)
  exact ⟨⟨_, hc, hz⟩, fun _ hx ↦ hx.1, fun _ _ hx _ hy ↦ hx.2.trans hy.2.symm⟩

/-- At a split, separate the siblings in all free coordinates up to `n`.
Within either child all tuples agree on the square of side `n + 1`. -/
private theorem children (hJ : SmallLaw J) (n : ℕ) (u : Piece J) :
    ∃ v : Bool → Piece J, (∀ b, (v b).val ⊆ u.val) ∧
      (∀ b, ∀ x ∈ (v b).val, ∀ y ∈ (v b).val, y ∈ square x (n + 1)) ∧
      (¬Free J u.val n → ∀ b, ∀ x ∈ (v b).val, ∀ y ∈ (v b).val, x n = y n) ∧
      ∀ i ≤ n, Free J u.val i → ∀ b c, ∀ x ∈ (v b).val, ∀ y ∈ (v c).val,
        x i = y i → b = c := by
  obtain ⟨q, hq, hfix⟩ := restrict n u
  obtain ⟨x, -, hx⟩ := good_point hJ q.property.2 default
  obtain ⟨y, hdiff, hy⟩ := good_point hJ q.property.2 x
  let I := {i : Fin (n + 1) // Free J u.val i}
  have diff (i : I) : ∃ j, x i.val j ≠ y i.val j :=
    Function.ne_iff.mp (hdiff _ (i.property.mono hJ hq)).symm
  choose k hk using diff
  obtain ⟨m, hm⟩ := (finite_range k).bddAbove
  let d := n + m + 1
  let p (b : Bool) := cond b x y
  let v (b : Bool) : Piece J := ⟨q.val ∩ square (p b) d,
    q.property.1.inter (closed_square _ _), by cases b <;> first | exact hy d | exact hx d⟩
  have hd : n < d := Nat.lt_succ_of_le (Nat.le_add_right _ _)
  refine ⟨v, fun _ ↦ inter_subset_left.trans hq, ?_, ?_, ?_⟩
  · intro b s hs t ht i hi j hj
    have hi' : i < d := lt_of_le_of_lt (Nat.le_of_lt_succ hi) hd
    have hj' : j < d := lt_of_le_of_lt (Nat.le_of_lt_succ hj) hd
    exact (ht.2 i hi' j hj').trans (hs.2 i hi' j hj').symm
  · exact fun hn _ s hs t ht ↦ hfix hn s hs.1 t ht.1
  intro i hi hf b c s hs t ht he
  let a : I := ⟨⟨i, Nat.lt_succ_of_le hi⟩, hf⟩
  have hl : k a < d := Nat.lt_succ_of_le ((hm (mem_range_self a)).trans (Nat.le_add_left _ _))
  have hi' := hi.trans_lt hd
  have heq : p b i (k a) = p c i (k a) :=
    (hs.2 i hi' _ hl).symm.trans ((congrFun he _).trans (ht.2 i hi' _ hl))
  cases b <;> cases c
  · rfl
  · exact (hk a heq.symm).elim
  · exact (hk a heq).elim
  · rfl

/-- Every proper ideal satisfying the countable union law has a tuple
all of whose boxes are positive, provided the safe paths are rich. -/
theorem Rich.positive {S : Set Path} (h : Rich S) : PositiveBoxes S := by
  intro J hJ hproper
  choose v hsub hagree hfix hsep using fun n (u : Piece J) ↦ children hJ n u
  let root : Piece J := ⟨univ, isClosed_univ, hproper⟩
  let F (t : Path) := Nat.rec (motive := fun _ ↦ Piece J) root (fun n u ↦ v n u (t n))
  have step (t : Path) (n : ℕ) : F t (n + 1) = v n (F t n) (t n) := rfl
  have anti (t : Path) : Antitone fun n ↦ (F t n).val :=
    antitone_nat_of_succ_le fun n ↦ hsub n (F t n) (t n)
  have same (u t : Path) (n) (hu : ∀ j < n, u j = t j) : F u n = F t n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [step, step, hu n (Nat.lt_succ_self n), ih (fun j hj ↦ hu j (Nat.lt_succ_of_lt hj))]
  have point (t : Path) : ∃ x, ∀ n, x ∈ (F t n).val := by
    have hn (n) : (F t n).val.Nonempty :=
      ne_empty_iff_nonempty.mp fun he ↦ (F t n).property.2 (he.symm ▸ hJ.empty)
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ (F t n).val) (fun n ↦ hsub n (F t n) (t n)) hn isCompact_univ
      (fun n ↦ (F t n).property.1)
    exact ⟨x, mem_iInter.mp hx⟩
  choose g hg using point
  have cont (i : ℕ) : Continuous fun t ↦ g t i := by
    refine continuous_pi fun j ↦ continuous_iff_continuousAt.mpr fun t ↦
      tendsto_nhds_of_eventually_eq ?_
    let n := max i j
    filter_upwards [(PiNat.isOpen_cylinder (fun _ ↦ Bool) t (n + 1)).mem_nhds
      (PiNat.self_mem_cylinder t _)] with u hu
    have hm := hg u (n + 1)
    rw [same u t _ (PiNat.mem_cylinder_iff.mp hu)] at hm
    exact hagree n (F t n) (t n) _ (hg t (n + 1)) _ hm i (Nat.lt_succ_of_le (le_max_left _ _))
      j (Nat.lt_succ_of_le (le_max_right _ _))
  obtain ⟨t, ht⟩ := h (fun i t ↦ g t i) cont
  refine ⟨g t, fun n hbox ↦ (F t n).property.2 (hJ.lower ?_ hbox)⟩
  intro x hx i hi
  refine ⟨?_, fun hbad ↦ hfix i (F t i) ?_ (t i) x (anti t hi hx) _ (hg t (i + 1))⟩
  · cases n with
    | zero => exact (Nat.not_lt_zero i hi).elim
    | succ n => exact hagree n (F t n) (t n) _ (hg t (n + 1)) _ hx i hi
  -- A free coordinate distinguishes the branches from their first split onwards.
  intro hfree
  apply hbad
  apply ht i
  refine ⟨i, fun u hu he ↦ ?_⟩
  have recover (m) (hi : i ≤ m) (hm : F u m = F t m) : u m = t m := by
    have hx := hg u (m + 1)
    rw [step, hm] at hx
    exact hsep m (F t m) i hi (hfree.mono hJ (anti t hi)) (u m) (t m) _ hx _ (hg t (m + 1)) he
  funext m
  rcases lt_or_ge m i with hm | hm
  · exact hu m hm
  apply recover m hm
  induction m, hm using Nat.le_induction with
  | base => exact same u t i hu
  | succ m hm ih => rw [step, step, recover m hm ih, ih]

end TopologyByExample.Alpha.Transversal.UncountableCutoff
