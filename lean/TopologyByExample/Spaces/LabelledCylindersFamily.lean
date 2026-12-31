/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledCylindersRows
public import Mathlib.Topology.UnitInterval
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Order.Zorn

/-!
# A maximal family of labelled rows carrying a height function

Select rows on whose tails a prescribed coordinate function converges uniformly to
one value. Every row admits such a refinement, by compactness of the unit interval.
Two subfamilies can be prescribed before taking a maximal family. Sparse rows split
at the first letter. Rows splitting at the second letter with a fixed suffix will
test whether a clopen set can separate the heights zero and one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace PiNat
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample.LabelledCylinders

variable {ι : Type} [Infinite ι]

/-- Countably many distinct letters for each point of the interval. -/
def code (ι : Type) [Infinite ι] : I × ℕ ↪ Letter ι := by
  have h : #(I × ℕ) ≤ #(Letter ι) := by
    rw [mk_prod, lift_id, lift_id, mk_nat, mk_Icc_real zero_lt_one,
      mul_aleph0_eq aleph0_le_continuum]
    exact continuum_le_letter ι
  exact Classical.choice h

/-- Use the letter in position one to record a height inside the first-letter
cylinder of the default letter. Outside this cylinder the height is zero. -/
def height (d : Word ι) : I := by
  classical
  exact if d 0 = default then extend (code ι) Prod.fst (fun _ ↦ 0) (d 1) else 0

/-- The height is constant on cylinders of length two. -/
theorem height_eq {d e : Word ι} (h : d ∈ cylinder e 2) : height d = height e := by
  unfold height
  rw [h 0 (by decide), h 1 (by decide)]

namespace Row

/-- The heights of all words in the cells converge to a common limit. -/
def Valid (r : Row ι) : Prop :=
  ∃ t : I, ∀ U ∈ 𝓝 t, ∃ k, r.tail k ⊆ height ⁻¹' U

/-- Convergence of the heights of the centres suffices for long enough cylinders. -/
theorem valid_of_tendsto {r : Row ι} (hl : ∀ n, 2 ≤ r.len n) {t : I}
    (ht : Tendsto (height ∘ r.word) atTop (𝓝 t)) : r.Valid := by
  refine ⟨t, fun U hu ↦ ?_⟩
  obtain ⟨k, hk⟩ := eventually_atTop.mp (ht hu)
  refine ⟨k, ?_⟩
  rintro d ⟨n, hn, hd⟩
  change height d ∈ U
  exact (height_eq (cylinder_anti _ (hl n) (r.cell_subset n hd))).symm ▸ (hk n hn)

/-- Rows splitting at the first letter eventually avoid the exceptional cylinder. -/
theorem valid_of_split_zero {r : Row ι} (hr : r.split = 0) : r.Valid := by
  obtain ⟨k, hk⟩ := r.avoids default
  rw [hr] at hk
  refine ⟨0, fun U hu ↦ ⟨k, fun d hd ↦ ?_⟩⟩
  have hne : d 0 ≠ default := by
    intro h
    apply disjoint_left.mp hk hd
    intro i hi
    obtain rfl : i = 0 := by omega
    exact h
  change height d ∈ U
  rw [height, ite_eq_right hne]
  exact mem_of_mem_nhds hu

/-- Refine a subsequence of the labelled cells so the heights converge. -/
theorem valid_refinement (r : Row ι) : ∃ s : Row ι, s.Valid ∧ ∀ k, s.tail k ⊆ r.tail k := by
  choose d hd using r.cell_nonempty
  obtain ⟨t, _, u, hu, ht⟩ := isCompact_univ.tendsto_subseq (fun n ↦ mem_univ (height (d n)))
  let s : Row ι := {
    split := r.split
    word := d ∘ u
    len := fun n ↦ r.len (u n) + 1
    common := fun n i hi ↦ (agrees (hd (u n)) i hi).trans (agrees (hd (u 0)) i hi).symm
    distinct := by
      intro i j hij
      exact hu.injective (r.distinct ((split_eq (hd (u i))).symm.trans
        (hij.trans (split_eq (hd (u j))))))
    lt_len := fun n ↦ (r.lt_len _).trans (Nat.lt_succ_self _)
  }
  refine ⟨s, valid_of_tendsto (fun n ↦ Nat.succ_le_succ
    ((Nat.zero_le _).trans_lt (r.lt_len (u n)))) ht, fun k ↦ ?_⟩
  rintro w ⟨n, hn, hw⟩
  exact ⟨u n, hn.trans (hu.id_le n), (mem_cylinder_iff_eq.mp (hd (u n))).subset
    (s.cell_subset n hw)⟩

/-- Reserve a letter that cannot label any row splitting at the second letter. -/
def spareRow (ι : Type) [Infinite ι] : Row ι where
  split := 0
  word := fun n _ ↦ Infinite.natEmbedding (Letter ι) n
  len := fun _ ↦ 1
  common := fun _ _ h ↦ (Nat.not_lt_zero _ h).elim
  distinct := (Infinite.natEmbedding _).injective
  lt_len := fun _ ↦ Nat.zero_lt_one

/-- A row splitting at the second letter, with fixed suffix and convergent heights. -/
def Test (r : Row ι) : Prop :=
  r.split = 1 ∧ (∀ n i, 2 ≤ i → r.word n i = label ι (spareRow ι)) ∧ r.Valid

private theorem test_len {r : Row ι} (hr : r.Test) (n : ℕ) : 2 ≤ r.len n :=
  hr.1.symm.trans_lt (r.lt_len n)

private theorem test_not_lt {r s : Row ι} (hr : r.Test) (hs : s.Test)
    {i j : ℕ} {w : Word ι} (hi : w ∈ r.cell i) (hj : w ∈ s.cell j) :
    ¬ r.len i < s.len j := by
  intro h
  have he := (label ι).injective ((letter_eq hi).symm.trans
    ((s.cell_subset j hj _ h).trans (hs.2.1 j _ (test_len hr i))))
  exact Nat.zero_ne_one ((congrArg split he).symm.trans hr.1)

/-- Different test rows have disjoint cells. At the first of the two marking
coordinates there is either a different label or the reserved letter. -/
theorem test_separated {r s : Row ι} (hr : r.Test) (hs : s.Test) (h : r ≠ s) :
    r.Separated s := by
  refine ⟨0, 0, disjoint_left.mpr ?_⟩
  rintro w ⟨i, _, hi⟩ ⟨j, _, hj⟩
  have he : r.len i = s.len j :=
    le_antisymm (not_lt.mp (test_not_lt hs hr hj hi)) (not_lt.mp (test_not_lt hr hs hi hj))
  exact h ((label ι).injective ((letter_eq hi).symm.trans
    ((congrArg w he).trans (letter_eq hj))))

private theorem seed_test {r s : Row ι} (hr : r ∈ seeds ι) (hs : s.Test) :
    r.Separated s := by
  obtain ⟨d, hd, m, rfl⟩ := hr
  obtain ⟨a, ha⟩ := (seed d hd m).avoids (s.word 0)
  refine ⟨a, 0, ha.mono_right ?_⟩
  rintro w ⟨n, -, hw⟩
  change w ∈ cylinder _ 1
  rw [← hs.1]
  exact agrees hw

/-- The prescribed family contains both the sparse rows and the test rows. -/
def prescribed (ι : Type) [Infinite ι] : Set (Row ι) := seeds ι ∪ {r | r.Test}

/-- Every prescribed row has a limiting height. -/
theorem prescribed_valid {r : Row ι} (h : r ∈ prescribed ι) : r.Valid := by
  rcases h with ⟨d, hd, m, rfl⟩ | h
  · exact valid_of_split_zero rfl
  · exact h.2.2

/-- Pairwise separation within the prescribed family. -/
theorem prescribed_pairwise : (prescribed ι).Pairwise Separated := by
  rintro r (hr | hr) s (hs | hs) hne
  · exact seeds_pairwise hr hs hne
  · exact seed_test hr hs
  · exact Std.Symm.symm _ _ (seed_test hs hr)
  · exact test_separated hr hs hne

end Row

/-- Pairwise separation and validity are preserved under increasing unions. -/
theorem exists_family (ι : Type) [Infinite ι] :
    ∃ M : Set (Row ι), Row.prescribed ι ⊆ M ∧
      Maximal (fun S ↦ S.Pairwise Row.Separated ∧ ∀ r ∈ S, r.Valid) M := by
  refine zorn_subset_nonempty {S : Set (Row ι) | S.Pairwise Row.Separated ∧ ∀ r ∈ S, r.Valid}
    ?_ (Row.prescribed ι) ⟨Row.prescribed_pairwise, fun _ hr ↦ Row.prescribed_valid hr⟩
  intro c hc hchain _
  refine ⟨⋃₀ c, ⟨(pairwise_sUnion hchain.directedOn).mpr fun _ ha ↦ (hc ha).1, ?_⟩,
    fun _ ha ↦ subset_sUnion_of_mem ha⟩
  rintro r hr
  obtain ⟨S, hs, hr⟩ := mem_sUnion.mp hr
  exact (hc hs).2 r hr

/-- A maximal family of valid rows containing all prescribed rows. -/
def family (ι : Type) [Infinite ι] : Set (Row ι) := (exists_family ι).choose

/-- Every prescribed sparse row is present. -/
theorem seed_mem (d : ℕ → Word ι) (hd : Row.Sparse d) (m : ℕ) :
    Row.seed d hd m ∈ family ι :=
  (exists_family ι).choose_spec.1 (Or.inl ⟨d, hd, m, rfl⟩)

/-- The family includes the test rows. -/
theorem test_mem {r : Row ι} (hr : r.Test) : r ∈ family ι :=
  (exists_family ι).choose_spec.1 (Or.inr hr)

/-- Distinct members have disjoint tails. -/
theorem family_pairwise : (family ι).Pairwise Row.Separated :=
  (exists_family ι).choose_spec.2.1.1

/-- Heights converge on every member of the family. -/
theorem family_valid (r : family ι) : r.val.Valid :=
  (exists_family ι).choose_spec.2.1.2 _ r.property

private theorem touches_valid {r : Row ι} (hr : r.Valid) :
    ∃ s : family ι, ∀ a b, (r.tail a ∩ s.val.tail b).Nonempty := by
  suffices ∃ s ∈ family ι, ¬ r.Separated s by
    obtain ⟨s, hs, h⟩ := this
    exact ⟨⟨s, hs⟩, fun a b ↦ not_disjoint_iff_nonempty_inter.mp fun hd ↦ h ⟨a, b, hd⟩⟩
  by_contra! h
  have hp : (insert r (family ι)).Pairwise Row.Separated :=
    pairwise_insert_of_symm.mpr ⟨family_pairwise, fun s hs _ ↦ h s hs⟩
  have hv : ∀ s ∈ insert r (family ι), s.Valid := by
    rintro s (rfl | hs)
    · exact hr
    · exact family_valid ⟨s, hs⟩
  have hm : r ∈ family ι :=
    (exists_family ι).choose_spec.2.2 ⟨hp, hv⟩ (subset_insert _ _) (mem_insert _ _)
  exact r.not_separated_self (h r hm)

/-- Every row meets a member of the family arbitrarily far along both rows. -/
theorem touches (r : Row ι) :
    ∃ s : family ι, ∀ a b, (r.tail a ∩ s.val.tail b).Nonempty := by
  obtain ⟨s, hs, h⟩ := r.valid_refinement
  obtain ⟨t, ht⟩ := touches_valid hs
  exact ⟨t, fun a b ↦ (ht a b).mono (inter_subset_inter (h a) Subset.rfl)⟩

end TopologyByExample.LabelledCylinders
