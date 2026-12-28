/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Nat.Pairing
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic

/-!
# Codes of countable sets and large families

Every sequence of functions `ℕ → ℕ` is coded by one such function. Each code `N` sees a countable
set `seen N` of codes: itself, the members of the coded sequence, their members, and so on. A
family of codes is large if every code is seen by a member of the family. The families which are not
large form a `σ`-ideal.

We number the codes seen by `N`. Given countably many large families `A j` and numbers `m j`, there
are different `N j` in `A j` such that `N i` is seen by `N j` for `i < j` and has a number at least
`m i` and `m j` there.

Let `S` be a set of finite sequences of codes. A finite sequence has type `0` if it is in `S`, and
type `n + 1` if a large family of its extensions by one term has type `n`. If each sequence in which
every term sees the previous term has an initial segment in one of countably many sets, then the
empty sequence has some type for one of these sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.LocallyCountableBase

/-- Codes of countable sets. -/
abbrev Obj : Type := ℕ → ℕ

/-- The members of the sequence coded by `N`. -/
def entry (N : Obj) (n : ℕ) : Obj := fun m ↦ N (Nat.pair n m)

/-- The code of a sequence. -/
def code (x : ℕ → Obj) : Obj := fun k ↦ x k.unpair.1 k.unpair.2

theorem entry_code (x : ℕ → Obj) (n : ℕ) : entry (code x) n = x n := by
  funext m
  simp [entry, code]

theorem code_injective : Injective code := fun x y h ↦ funext fun n ↦ by
  rw [← entry_code x, h, entry_code]

/-- The codes which can be reached from `N`. -/
def seen (N : Obj) : Set Obj := range fun l : List ℕ ↦ l.foldl entry N

theorem countable_seen (N : Obj) : (seen N).Countable := countable_range _

theorem mem_seen_self (N : Obj) : N ∈ seen N := ⟨[], rfl⟩

theorem seen_subset {M N : Obj} (h : M ∈ seen N) : seen M ⊆ seen N := by
  obtain ⟨l, rfl⟩ := h
  rintro _ ⟨l', rfl⟩
  exact ⟨l ++ l', by simp [List.foldl_append]⟩

theorem mem_seen_of_code {x : ℕ → Obj} {N : Obj} (h : code x ∈ seen N) (n : ℕ) : x n ∈ seen N :=
  seen_subset h ⟨[n], entry_code x n⟩

/-- A numbering of the codes seen by `N`. -/
noncomputable def idx (N : Obj) : Obj → ℕ :=
  (Set.countable_iff_exists_injOn.1 (countable_seen N)).choose

theorem injOn_idx (N : Obj) : InjOn (idx N) (seen N) :=
  (Set.countable_iff_exists_injOn.1 (countable_seen N)).choose_spec

/-! ### Large families -/

/-- Every code is seen by some member of the family. -/
def Large (A : Set Obj) : Prop := ∀ h, ∃ N ∈ A, h ∈ seen N

theorem large_univ : Large univ := fun h ↦ ⟨h, mem_univ h, mem_seen_self h⟩

theorem Large.mono {A B : Set Obj} (hA : Large A) (h : A ⊆ B) : Large B := fun x ↦
  (hA x).imp fun _ hN ↦ ⟨h hN.1, hN.2⟩

/-- The code of a pair. -/
def pair (x y : Obj) : Obj := code fun n ↦ if n = 0 then x else y

theorem mem_seen_of_pair {x y N : Obj} (h : pair x y ∈ seen N) : x ∈ seen N ∧ y ∈ seen N :=
  ⟨by simpa using mem_seen_of_code h 0, by simpa using mem_seen_of_code h 1⟩

theorem Large.seeing {A : Set Obj} (hA : Large A) (x : Obj) : Large {N ∈ A | x ∈ seen N} :=
  fun h ↦ by
    obtain ⟨N, hN, hs⟩ := hA (pair x h)
    exact ⟨N, ⟨hN, (mem_seen_of_pair hs).1⟩, (mem_seen_of_pair hs).2⟩

theorem Large.diff_iUnion {A : Set Obj} (hA : Large A) {ι : Type*} [Countable ι] {B : ι → Set Obj}
    (hB : ∀ i, ¬ Large (B i)) : Large (A \ ⋃ i, B i) := fun h ↦ by
  simp only [Large, not_forall, not_exists, not_and] at hB
  choose w hw using hB
  obtain ⟨N, hN, hs, hc⟩ : ∃ N ∈ A, h ∈ seen N ∧ ∀ i, w i ∈ seen N := by
    rcases isEmpty_or_nonempty ι with hι | hι
    · obtain ⟨N, hN, hs⟩ := hA h
      exact ⟨N, hN, hs, fun i ↦ isEmptyElim i⟩
    · obtain ⟨f, hf⟩ := exists_surjective_nat ι
      obtain ⟨N, hN, hs⟩ := hA (pair h (code (w ∘ f)))
      refine ⟨N, hN, (mem_seen_of_pair hs).1, fun i ↦ ?_⟩
      obtain ⟨n, rfl⟩ := hf i
      exact mem_seen_of_code (mem_seen_of_pair hs).2 n
  refine ⟨N, ⟨hN, fun hU ↦ ?_⟩, hs⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 hU
  exact hw i N hi (hc i)

theorem not_large_of_countable {C : Set Obj} (hC : C.Countable) : ¬ Large C := fun h ↦ by
  have h1 : (⋃ N ∈ C, seen N).Countable := hC.biUnion fun N _ ↦ countable_seen N
  have h2 : (⋃ N ∈ C, seen N) = univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨N, hN, hx⟩ := h x
    exact mem_biUnion hN hx
  rw [h2, countable_univ_iff, ← Cardinal.mk_le_aleph0_iff] at h1
  simp only [Cardinal.mk_pi, Cardinal.mk_nat, Cardinal.prod_const, Cardinal.lift_id,
    Cardinal.aleph0_power_aleph0] at h1
  exact absurd h1 (not_le.2 Cardinal.aleph0_lt_continuum)

theorem Large.diff_singleton {A : Set Obj} (hA : Large A) (x : Obj) : Large (A \ {x}) := by
  simpa using hA.diff_iUnion (ι := Unit) (B := fun _ ↦ {x})
    fun _ ↦ not_large_of_countable (countable_singleton x)

/-- The members of `A` which see `x` with a number at least `m`. -/
def above (A : Set Obj) (x : Obj) (m : ℕ) : Set Obj := {N ∈ A | x ∈ seen N ∧ m ≤ idx N x}

theorem finite_not_large_above {A : Set Obj} (hA : Large A) (m : ℕ) :
    {x | ¬ Large (above A x m)}.Finite := by
  by_contra hinf
  let x := Set.Infinite.natEmbedding _ hinf
  have hx : ∀ n, ∃ h, ∀ N ∈ above A (x n).val m, h ∉ seen N := fun n ↦ by
    simpa only [Large, not_forall, not_exists, not_and, mem_ofPred_eq] using (x n).property
  choose w hw using hx
  obtain ⟨N, hN, hs⟩ := hA (code fun n ↦ pair (x n).val (w n))
  have h1 : ∀ n, (x n).val ∈ seen N ∧ w n ∈ seen N := fun n ↦
    mem_seen_of_pair (mem_seen_of_code hs n)
  have h2 : ∀ n, idx N (x n).val < m := fun n ↦ by
    by_contra! h
    exact hw n N ⟨hN, (h1 n).1, h⟩ (h1 n).2
  refine not_injective_infinite_finite (fun n ↦ (⟨idx N (x n).val, h2 n⟩ : Fin m)) fun i j h ↦ ?_
  exact x.injective (Subtype.ext (injOn_idx N (h1 i).1 (h1 j).1 (Fin.mk.inj h)))

theorem exists_good {A : ℕ → Set Obj} (hA : ∀ j, Large (A j)) {B : Set Obj} (hB : Large B) :
    ∃ x ∈ B, ∀ j m, Large (above (A j) x m) := by
  by_contra! hcon
  refine not_large_of_countable (C := ⋃ j, ⋃ m, {x | ¬ Large (above (A j) x m)})
    (countable_iUnion fun j ↦ countable_iUnion fun m ↦ (finite_not_large_above (hA j) m).countable)
    (hB.mono fun x hx ↦ ?_)
  obtain ⟨j, m, h⟩ := hcon x hx
  exact mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨m, h⟩⟩

/-- Members of countably many large families which see one another with large numbers. -/
theorem exists_family {A : ℕ → Set Obj} (hA : ∀ j, Large (A j)) (m : ℕ → ℕ) (ξ : Obj) :
    ∃ (β : Obj) (N : ℕ → Obj), Injective N ∧
      (∀ j, N j ∈ A j ∧ ξ ∈ seen (N j) ∧ β ∈ seen (N j) ∧ m j ≤ idx (N j) β) ∧
      ∀ i j, i < j → N i ∈ seen (N j) ∧ m i ≤ idx (N j) (N i) ∧ m j ≤ idx (N j) (N i) := by
  obtain ⟨β, -, hβ⟩ := exists_good hA large_univ
  let St : Type := {B : ℕ → Set Obj // ∀ j, Large (B j)}
  have hpick : ∀ (n : ℕ) (B : St), ∃ x ∈ B.val n, ∀ j m, Large (above (B.val j) x m) :=
    fun n B ↦ exists_good B.property (B.property n)
  choose pick hpick hpick' using hpick
  let next (n : ℕ) (B : St) : St :=
    ⟨fun j ↦ above (B.val j) (pick n B) (max (m n) (m j)) \ {pick n B},
      fun j ↦ (hpick' n B j _).diff_singleton _⟩
  let st : ℕ → St := fun n ↦ Nat.rec
    ⟨fun j ↦ {N ∈ above (A j) β (m j) | ξ ∈ seen N}, fun j ↦ (hβ j _).seeing ξ⟩ next n
  have hst : ∀ n, st (n + 1) = next n (st n) := fun _ ↦ rfl
  have hanti : ∀ j, Antitone fun n ↦ (st n).val j := fun j ↦ antitone_nat_of_succ_le fun n N hN ↦ by
    rw [hst] at hN
    exact hN.1.1
  let N (n : ℕ) : Obj := pick n (st n)
  have hN : ∀ n, N n ∈ (st n).val n := fun n ↦ hpick n (st n)
  have hlt : ∀ i j, i < j → N j ∈ above ((st i).val j) (N i) (max (m i) (m j)) \ {N i} :=
    fun i j hij ↦ hanti j (Nat.succ_le_of_lt hij) (hN j)
  refine ⟨β, N, fun i j hij ↦ ?_, fun j ↦ ?_, fun i j hij ↦ ?_⟩
  · by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact (hlt i j h).2 hij.symm
    · exact (hlt j i h).2 hij
  · obtain ⟨⟨h1, h2, h3⟩, h4⟩ := hanti j (Nat.zero_le j) (hN j)
    exact ⟨h1, h4, h2, h3⟩
  · obtain ⟨⟨-, h1, h2⟩, -⟩ := hlt i j hij
    exact ⟨h1, (le_max_left _ _).trans h2, (le_max_right _ _).trans h2⟩

/-! ### Types -/

/-- The finite sequence `s` has type `n` with respect to the set `S`. -/
def Typ (S : Set (List Obj)) : ℕ → List Obj → Prop
  | 0, s => s ∈ S
  | n + 1, s => Large {N | Typ S n (s ++ [N])}

/-- The initial segment of length `m` of a sequence. -/
def res (y : ℕ → Obj) (m : ℕ) : List Obj := (List.range m).map y

theorem res_succ (y : ℕ → Obj) (m : ℕ) : res y (m + 1) = res y m ++ [y m] := by
  simp [res, List.range_succ]

theorem length_res (y : ℕ → Obj) (m : ℕ) : (res y m).length = m := by simp [res]

theorem res_eq_iff {y z : ℕ → Obj} {m : ℕ} : res y m = res z m ↔ ∀ i < m, y i = z i := by
  simp [res, List.map_inj_left]

/-- The sequences in which every term is seen by the next term. -/
def Lower : Type := {y : ℕ → Obj // ∀ n, y n ∈ seen (y (n + 1))}

/-- If every sequence in `Lower` has an initial segment in one of the sets, then the empty sequence
has a type for one of the sets. -/
theorem exists_type {S : ℕ → Set (List Obj)} (hS : ∀ y : Lower, ∃ i m, res y.val m ∈ S i) :
    ∃ i n, Typ (S i) n [] := by
  by_contra! hcon
  let Bad (s : List Obj) : Prop := ∀ i n, ¬ Typ (S i) n s
  have hstep : ∀ st : {st : List Obj × Obj // Bad st.1}, ∃ N, st.val.2 ∈ seen N ∧
      Bad (st.val.1 ++ [N]) := fun st ↦ by
    obtain ⟨N, hN, hs⟩ := large_univ.diff_iUnion (ι := ℕ × ℕ)
      (B := fun p ↦ {N | Typ (S p.1) p.2 (st.val.1 ++ [N])})
      (fun p ↦ st.property p.1 (p.2 + 1)) st.val.2
    exact ⟨N, hs, fun i n h ↦ hN.2 (mem_iUnion.2 ⟨(i, n), h⟩)⟩
  choose N hN hN' using hstep
  let st : ℕ → {st : List Obj × Obj // Bad st.1} := fun n ↦ Nat.rec ⟨([], fun _ ↦ 0), hcon⟩
    (fun _ st ↦ ⟨(st.val.1 ++ [N st], N st), hN' st⟩) n
  let y : Lower := ⟨fun n ↦ N (st n), fun n ↦ hN (st (n + 1))⟩
  have hy : ∀ n, res y.val n = (st n).val.1 := fun n ↦ by
    induction n with
    | zero => rfl
    | succ n ih => rw [res_succ, ih]
  obtain ⟨i, m, him⟩ := hS y
  rw [hy] at him
  exact (st m).property i 0 him

end TopologyByExample.OpenProblems.Resolved.LocallyCountableBase
