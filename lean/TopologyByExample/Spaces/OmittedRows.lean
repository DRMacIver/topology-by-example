/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.DiscreteCovers

/-!
# Cofinite rows with finitely many exceptions at the tip

A neighbourhood of the tip includes a common tail of all but finitely
many rows. Each row is clopen. Selections made at increasing heights
lie in a compact set since every subset of a row is compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.OmittedRows

/-- A family of size aleph one. -/
abbrev Index : Type := (aleph 1).out

private instance : Uncountable Index := by
  rw [← aleph0_lt_mk_iff, show #Index = aleph 1 from mk_out _]
  exact aleph0_lt_aleph_one

/-- The rows together with their common tip. -/
inductive Space
  | tip
  | row (i : Index) (m : ℕ)

open Space

instance : Nontrivial Space :=
  ⟨tip, row (Classical.arbitrary Index) 0, by simp⟩

theorem cardinality : #Space = aleph 1 := by
  let e : Space ≃ Option (Index × ℕ) := {
    toFun := fun x ↦ match x with | tip => none | row i n => some (i, n)
    invFun := fun o ↦ match o with | none => tip | some (i, n) => row i n
    left_inv := fun x ↦ by cases x <;> rfl
    right_inv := fun o ↦ by rcases o with _ | ⟨_, _⟩ <;> rfl
  }
  rw [mk_congr e, mk_option, mk_prod, lift_id, lift_id, show #Index = aleph 1 from mk_out _,
    mk_nat, aleph_mul_aleph0, add_one_eq (aleph0_le_aleph 1)]

instance : TopologicalSpace Space where
  IsOpen U := (∀ i n, row i n ∈ U → ∃ k : ℕ, ∀ m ≥ k, row i m ∈ U) ∧
    (tip ∈ U → ∃ F : Set Index, F.Finite ∧ ∃ k : ℕ, ∀ i ∉ F, ∀ m ≥ k, row i m ∈ U)
  isOpen_univ := ⟨fun _ _ _ ↦ ⟨0, fun _ _ ↦ trivial⟩,
    fun _ ↦ ⟨∅, finite_empty, 0, fun _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hu hv := by
    constructor
    · intro i n hn
      obtain ⟨k, hk⟩ := hu.1 i n hn.1
      obtain ⟨l, hl⟩ := hv.1 i n hn.2
      exact ⟨max k l, fun m hm ↦ ⟨hk m (le_of_max_le_left hm), hl m (le_of_max_le_right hm)⟩⟩
    · intro h
      obtain ⟨F, hf, k, hk⟩ := hu.2 h.1
      obtain ⟨G, hg, l, hl⟩ := hv.2 h.2
      exact ⟨F ∪ G, hf.union hg, max k l, fun i hi m hm ↦
        ⟨hk i (fun h ↦ hi (.inl h)) m (le_of_max_le_left hm),
          hl i (fun h ↦ hi (.inr h)) m (le_of_max_le_right hm)⟩⟩
  isOpen_sUnion S h := by
    constructor
    · intro i n hn
      obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hn
      obtain ⟨k, hk⟩ := (h U hu).1 i n hx
      exact ⟨k, fun m hm ↦ mem_sUnion.mpr ⟨U, hu, hk m hm⟩⟩
    · intro ht
      obtain ⟨U, hu, hx⟩ := mem_sUnion.mp ht
      obtain ⟨F, hf, k, hk⟩ := (h U hu).2 hx
      exact ⟨F, hf, k, fun i hi m hm ↦ mem_sUnion.mpr ⟨U, hu, hk i hi m hm⟩⟩

private def height : Space → ℕ
  | tip => 0
  | row _ n => n + 1

private def level (n : ℕ) : Set Space := {x | height x = n}

private theorem level_closed (n : ℕ) : IsClosed (level n) ∧ IsDiscrete (level n) := by
  have ho (U : Set Space) (h : (level n)ᶜ ⊆ U) : IsOpen U := by
    have hm (i : Index) (m : ℕ) (h' : m ≥ n) : row i m ∈ U :=
      h (Nat.ne_of_gt (h'.trans_lt (Nat.lt_succ_self _)))
    exact ⟨fun i _ _ ↦ ⟨n, hm i⟩, fun _ ↦ ⟨∅, finite_empty, n, fun i _ ↦ hm i⟩⟩
  refine ⟨isOpen_compl_iff.mp (ho _ Subset.rfl), ?_⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨insert x (level n)ᶜ, ho _ (subset_insert _ _), ?_⟩
  ext y
  simp only [mem_inter_iff, mem_insert_iff, mem_compl_iff, mem_singleton_iff]
  grind

instance : SigmaClosedDiscreteSpace Space where
  out := ⟨level, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨height x, rfl⟩, level_closed⟩

private theorem clopen (i : Index) : IsClopen (range (row i)) := by
  refine ⟨isOpen_compl_iff.mp ⟨?_, ?_⟩, ?_, ?_⟩
  · intro j n h
    have hn : j ≠ i := fun he ↦ h ⟨n, he ▸ rfl⟩
    exact ⟨0, fun m _ ⟨_, he⟩ ↦ hn (row.inj he).1.symm⟩
  · intro _
    exact ⟨{i}, finite_singleton _, 0, fun j hj m _ ⟨_, he⟩ ↦ hj (row.inj he).1.symm⟩
  · rintro j n ⟨m, h⟩
    obtain rfl := (row.inj h).1
    exact ⟨0, fun m _ ↦ mem_range_self m⟩
  · rintro ⟨m, h⟩
    cases h

theorem many_clopens : ¬ CountablyManyClopenSets Space := by
  intro h
  let f (i : Index) : {U : Set Space | IsClopen U} := ⟨_, clopen i⟩
  refine not_countable (Function.Injective.countable (f := f) ?_)
  intro i j he
  have h' : range (row i) = range (row j) := congrArg Subtype.val he
  have hm : row i 0 ∈ range (row j) := h' ▸ mem_range_self 0
  obtain ⟨m, hm⟩ := hm
  exact (row.inj hm).1.symm

private theorem compact_row (i : Index) {A : Set Space} (hA : A ⊆ range (row i)) :
    IsCompact A := by
  classical
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  obtain ⟨n, rfl⟩ := hA hx
  refine isCompact_of_finite_subcover fun V hv hc ↦ ?_
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hc hx)
  obtain ⟨k, hk⟩ := (hv a).1 i n ha
  have hf : (A \ V a).Finite := by
    refine ((finite_Iio k).image (row i)).subset ?_
    rintro y ⟨hy, h⟩
    obtain ⟨m, rfl⟩ := hA hy
    exact ⟨m, lt_of_not_ge (fun hm ↦ h (hk m hm)), rfl⟩
  obtain ⟨s, hs⟩ := hf.isCompact.elim_finite_subcover V hv (sdiff_subset.trans hc)
  refine ⟨insert a s, fun z hz ↦ ?_⟩
  by_cases h : z ∈ V a
  · exact mem_biUnion (Finset.mem_insert_self _ _) h
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hs ⟨hz, h⟩)
  exact mem_biUnion (Finset.mem_insert_of_mem hj) hj'

private theorem compact_choice (i : ℕ → Index) (m : ℕ → ℕ) (hm : ∀ n, n ≤ m n) :
    IsCompact (insert tip (range fun n ↦ row (i n) (m n))) := by
  classical
  let u (n : ℕ) := row (i n) (m n)
  let K := insert tip (range u)
  refine isCompact_of_finite_subcover fun V hv hc ↦ ?_
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hc (mem_insert tip _))
  obtain ⟨F, hf, k, hk⟩ := (hv a).2 ha
  let D := (⋃ j ∈ F, K ∩ range (row j)) ∪ u '' Iio k
  have hd : IsCompact D :=
    (hf.isCompact_biUnion fun j _ ↦ compact_row j inter_subset_right).union
      ((finite_Iio k).image u).isCompact
  have hs : D ⊆ K := by
    refine union_subset (iUnion₂_subset fun _ _ ↦ inter_subset_left) ?_
    exact (image_subset_range _ _).trans (subset_insert _ _)
  obtain ⟨s, hs⟩ := hd.elim_finite_subcover V hv (hs.trans hc)
  refine ⟨insert a s, fun z hz ↦ ?_⟩
  by_cases h : z ∈ V a
  · exact mem_biUnion (Finset.mem_insert_self _ _) h
  have hD : z ∈ D := by
    rcases hz with rfl | ⟨n, rfl⟩
    · exact (h ha).elim
    by_cases hi : i n ∈ F
    · exact .inl (mem_biUnion hi ⟨mem_insert_of_mem _ (mem_range_self n), mem_range_self _⟩)
    exact .inr ⟨n, lt_of_not_ge (fun hn ↦ h (hk _ hi _ (hn.trans (hm n)))), rfl⟩
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hs hD)
  exact mem_biUnion (Finset.mem_insert_of_mem hj) hj'

theorem compactBounded : CompactBoundedSpace Space := by
  intro U ho hn
  have h (n : ℕ) : ∃ i m, n ≤ m ∧ row i m ∈ U n := by
    obtain ⟨x, hx⟩ := hn n
    cases x with
    | tip =>
      obtain ⟨F, hf, k, hk⟩ := (ho n).2 hx
      obtain ⟨i, hi⟩ := hf.exists_notMem
      exact ⟨i, max n k, le_max_left _ _, hk i hi _ (le_max_right _ _)⟩
    | row i m =>
      obtain ⟨k, hk⟩ := (ho n).1 i m hx
      exact ⟨i, max n k, le_max_left _ _, hk _ (le_max_right _ _)⟩
  choose i m hm hu using h
  exact ⟨_, compact_choice i m hm, fun n ↦
    ⟨_, hu n, mem_insert_of_mem _ (mem_range_self n)⟩⟩

end TopologyByExample.OmittedRows
