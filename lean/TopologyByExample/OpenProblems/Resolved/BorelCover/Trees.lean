/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
public import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Data.List.OfFn

/-!
# Deciding Borel sets on trees with ultrafilter branching

From any finite stem there is a homogeneous tree for a Borel subset
of Baire space, with every set of successors belonging to the prescribed
ultrafilter. At a stem where no positive tree exists, the same is true
at almost all immediate successors. For countable unions we stay at such
stems and start the individual negative strategies one at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.BorelCover

open Set Filter

/-- Finite initial segment of a sequence. -/
def pre (x : ℕ → ℕ) (n : ℕ) : List ℕ := List.ofFn fun i : Fin n ↦ x i

@[simp] theorem length_pre (x : ℕ → ℕ) (n : ℕ) : (pre x n).length = n :=
  List.length_ofFn

theorem pre_succ (x : ℕ → ℕ) (n : ℕ) : pre x (n + 1) = pre x n ++ [x n] := by
  rw [pre, List.ofFn_succ', List.concat_eq_append]
  rfl

theorem take_pre (x : ℕ → ℕ) {i n : ℕ} (h : i ≤ n) : (pre x n).take i = pre x i := by
  induction n, h using Nat.le_induction with
  | base => simp
  | succ n h ih =>
    rw [pre_succ, List.take_append_of_le_length (by simpa using h), ih]

theorem nth_pre (x : ℕ → ℕ) {i n : ℕ} (h : i < n) :
    ((pre x n)[i]?).getD 0 = x i := by
  simp [pre, h]

theorem cylinder_in_open {A : Set (ℕ → ℕ)} (ho : IsOpen A) {x} (hx : x ∈ A) :
    ∃ n, ∀ y, pre y n = pre x n → y ∈ A := by
  obtain ⟨_, ⟨z, n, rfl⟩, hxz, hsub⟩ :=
    (PiNat.isTopologicalBasis_cylinders fun _ : ℕ ↦ ℕ).exists_subset_of_mem_open hx ho
  refine ⟨n, fun y he ↦ hsub (PiNat.mem_cylinder_iff.mpr fun i hi ↦ ?_)⟩
  rw [← nth_pre y hi, he, nth_pre x hi]
  exact PiNat.mem_cylinder_iff.mp hxz i hi

/-- The tree represented by its permissible immediate successors at each node. -/
abbrev Tree (u : Ultrafilter ℕ) := List ℕ → {B : Set ℕ // B ∈ u}

variable {u : Ultrafilter ℕ} {s : List ℕ} {A : Set (ℕ → ℕ)}

/-- The branch obeys the successor rule from its nth term onwards. -/
def Follows (T : Tree u) (x : ℕ → ℕ) (n : ℕ) : Prop :=
  ∀ m ≥ n, x m ∈ (T (pre x m)).val

/-- A tree above the specified stem with every branch in the given set. -/
def Wins (u : Ultrafilter ℕ) (s : List ℕ) (A : Set (ℕ → ℕ)) : Prop :=
  ∃ T : Tree u, ∀ x n, pre x n = s → Follows T x n → x ∈ A

private theorem graft (h : {k | Wins u (s ++ [k]) A} ∈ u) : Wins u s A := by
  classical
  have hT (k : ℕ) : ∃ T : Tree u, Wins u (s ++ [k]) A →
      ∀ x n, pre x n = s ++ [k] → Follows T x n → x ∈ A := by
    by_cases hk : Wins u (s ++ [k]) A
    · obtain ⟨T, hT⟩ := hk
      exact ⟨T, fun _ ↦ hT⟩
    exact ⟨fun _ ↦ ⟨univ, univ_mem⟩, fun h ↦ (hk h).elim⟩
  choose T ht using hT
  let S : Tree u := fun t ↦ if t = s then ⟨_, h⟩ else T ((t[s.length]?).getD 0) t
  refine ⟨S, fun x n he hx ↦ ?_⟩
  have hn : s.length = n := by rw [← he, length_pre]
  have hwin : Wins u (s ++ [x n]) A := by
    have h' := hx n le_rfl
    rw [he, show S s = ⟨_, h⟩ by simp [S]] at h'
    exact h'
  refine ht (x n) hwin x (n + 1) (by rw [pre_succ, he]) ?_
  intro m hm
  have hne : pre x m ≠ s := fun h ↦ by
    have h' := congrArg List.length h
    rw [length_pre, hn] at h'
    omega
  have h' := hx m (by omega)
  simpa only [S, ite_eq_right hne, hn, nth_pre x (show n < m from hm)] using h'


private def stay (u : Ultrafilter ℕ) (A : Set (ℕ → ℕ)) : Tree u :=
  fun t ↦ ⟨{k | ¬ Wins u t A → ¬ Wins u (t ++ [k]) A}, by
    by_cases ht : Wins u t A
    · exact mem_of_superset univ_mem fun _ _ hn ↦ (hn ht).elim
    have h : {k | Wins u (t ++ [k]) A}ᶜ ∈ u :=
      Ultrafilter.compl_mem_iff_notMem.mpr fun h ↦ ht (graft h)
    exact mem_of_superset h fun _ hk _ ↦ hk⟩

private lemma stays {x : ℕ → ℕ} {n : ℕ} (h : ¬ Wins u (pre x n) A)
    (hx : Follows (stay u A) x n) : ∀ m ≥ n, ¬ Wins u (pre x m) A := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => exact h
  | succ m hm ih =>
    rw [pre_succ]
    exact hx m hm ih

private def Decides (u : Ultrafilter ℕ) (A : Set (ℕ → ℕ)) : Prop :=
  ∀ s, Wins u s A ∨ Wins u s Aᶜ

private lemma open_decides (u : Ultrafilter ℕ) (ho : IsOpen A) : Decides u A := by
  intro s
  refine or_iff_not_imp_left.mpr fun h ↦ ⟨stay u A, ?_⟩
  rintro x n rfl hx ha
  obtain ⟨i, hi⟩ := cylinder_in_open ho ha
  apply stays h hx (max i n) (le_max_right _ _)
  refine ⟨stay u A, fun y m he _ ↦ hi y ?_⟩
  have hm : m = max i n := by simpa using congrArg List.length he
  subst m
  simpa only [take_pre _ (le_max_left i n)] using congrArg (List.take i) he

private lemma union_decides {A : ℕ → Set (ℕ → ℕ)}
    (hA : ∀ i, Decides u (A i)) : Decides u (⋃ i, A i) := by
  intro s
  refine or_iff_not_imp_left.mpr fun h ↦ ?_
  have hs (t : List ℕ) (i : ℕ) : ∃ T : Tree u, ¬ Wins u t (⋃ i, A i) →
      ∀ x n, pre x n = t → Follows T x n → x ∉ A i := by
    rcases hA i t with ⟨T, ht⟩ | ⟨T, ht⟩
    · exact ⟨T, fun hn ↦ (hn ⟨T, fun x n he hx ↦ mem_iUnion.mpr ⟨i, ht x n he hx⟩⟩).elim⟩
    · exact ⟨T, fun _ ↦ ht⟩
  choose T ht using hs
  let S : Tree u := fun t ↦
    ⟨(stay u (⋃ i, A i) t).val ∩
      ⋂ j ∈ Iic t.length, ⋂ i ∈ Iic j, (T (t.take j) i t).val,
      inter_mem (stay _ _ _).property ((biInter_mem (finite_Iic _)).mpr fun j _ ↦
        (biInter_mem (finite_Iic _)).mpr fun i _ ↦ (T _ _ _).property)⟩
  refine ⟨S, ?_⟩
  rintro x n rfl hx ha
  obtain ⟨i, hi⟩ := mem_iUnion.mp ha
  let k := max n i
  have hk := stays h (fun m hm ↦ (hx m hm).1) k (le_max_left _ _)
  refine ht (pre x k) i hk x k rfl (fun m hm ↦ ?_) hi
  have h' := mem_iInter₂.mp (mem_iInter₂.mp (hx m (le_max_left n i |>.trans hm)).2 k
    (show k ≤ (pre x m).length by simpa using hm)) i (le_max_right n i)
  rwa [take_pre _ hm] at h'

/-- Every Borel set can be decided by an ultrafilter tree above any given stem. -/
theorem decides (u : Ultrafilter ℕ) (h : MeasurableSet A) (s : List ℕ) :
    Wins u s A ∨ Wins u s Aᶜ := by
  suffices Decides u A from this s
  rw [BorelSpace.measurable_eq (α := ℕ → ℕ)] at h
  change MeasurableSpace.GenerateMeasurable {B : Set (ℕ → ℕ) | IsOpen B} A at h
  induction h with
  | basic _ h => exact open_decides u h
  | empty => exact open_decides u isOpen_empty
  | compl A _ ih =>
    intro t
    rw [compl_compl]
    exact (ih t).symm
  | iUnion _ _ ih => exact union_decides ih

end TopologyByExample.OpenProblems.Resolved.BorelCover
