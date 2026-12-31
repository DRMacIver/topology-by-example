/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinRecursion
import TopologyByExample.Theorems.CountableChainCondition

/-!
# Luzin traces with columns of isolated points

Replace each natural point of the Ψ-space of a Luzin family by a column
of isolated points. At each tip a neighbourhood must contain a tail in
all but finitely many columns of its trace. The heights of the tails
are unrestricted, so compact sets are finite.

Partitioners for countable subfamilies give clopen separation of
disjoint closed sets when one is countable. Yet the uncountable closed
discrete set of tips has no disjoint open expansion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinColumns

/-- The traces are those of the Luzin family with separated initial segments. -/
noncomputable abbrev traces := LuzinTraces.exampleFamily.data

/-- Isolated points in countably many columns and one tip for each trace. -/
inductive Space
  | dot (n k : ℕ)
  | tip (i : LuzinTraces.I)

open Space

instance : Nontrivial Space := ⟨dot 0 0, dot 0 1, by simp⟩

theorem dot_injective (n : ℕ) : Function.Injective (dot n) := fun _ _ h ↦ (dot.inj h).2

theorem tip_injective : Function.Injective tip := fun _ _ h ↦ tip.inj h

instance : TopologicalSpace Space where
  IsOpen U := ∀ i, tip i ∈ U → ∀ᶠ n in cofinite,
    n ∈ traces.trace i → ∀ᶠ k in cofinite, dot n k ∈ U
  isOpen_univ _ _ := Eventually.of_forall fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial
  isOpen_inter _ _ hu hv i hi := by
    filter_upwards [hu i hi.1, hv i hi.2] with n hn hm ha
    exact (hn ha).and (hm ha)
  isOpen_sUnion _ h i hi := by
    obtain ⟨U, hu, ht⟩ := mem_sUnion.mp hi
    filter_upwards [h U hu i ht] with n hn ha
    exact (hn ha).mono fun _ hk ↦ mem_sUnion.mpr ⟨U, hu, hk⟩

/-- The tail height may be specified independently in each column. -/
theorem isOpen_iff {U : Set Space} : IsOpen U ↔ ∀ i, tip i ∈ U →
    ∃ E : Set ℕ, E.Finite ∧ ∃ f : ℕ → ℕ,
      ∀ n ∈ traces.trace i \ E, ∀ k ≥ f n, dot n k ∈ U := by
  constructor
  · intro hu i hi
    let E := {n | ¬ (n ∈ traces.trace i → ∀ᶠ k in cofinite, dot n k ∈ U)}
    have he (n) (hn : n ∈ traces.trace i \ E) : ∀ᶠ k in atTop, dot n k ∈ U := by
      rw [← Nat.cofinite_eq_atTop]
      exact (not_not.mp hn.2) hn.1
    choose! f hf using fun n hn ↦ eventually_atTop.mp (he n hn)
    exact ⟨E, eventually_cofinite.mp (hu i hi), f, hf⟩
  intro h i hi
  obtain ⟨E, hfin, f, hf⟩ := h i hi
  filter_upwards [hfin.eventually_cofinite_notMem] with n hn ha
  rw [Nat.cofinite_eq_atTop]
  exact eventually_atTop.mpr ⟨f n, hf n ⟨ha, hn⟩⟩

/-- The set of all tips. -/
def tips : Set Space := range tip

/-- The countable ground of isolated points. -/
def ground : Set Space := tipsᶜ

theorem dot_mem_ground (n k : ℕ) : dot n k ∈ ground := by
  rintro ⟨_, h⟩
  cases h

theorem countable_ground : ground.Countable := by
  apply (countable_range fun p : ℕ × ℕ ↦ dot p.1 p.2).mono
  intro x hx
  cases x with
  | dot n k => exact ⟨(n, k), rfl⟩
  | tip i => exact (hx (mem_range_self i)).elim

theorem dense_ground : Dense ground := by
  apply dense_iff_inter_open.mpr
  rintro U hu ⟨x, hx⟩
  cases x with
  | dot n k => exact ⟨_, hx, dot_mem_ground n k⟩
  | tip i =>
    obtain ⟨n, hn, h⟩ :=
      (traces.infinite i).exists_notMem_finite (eventually_cofinite.mp (hu i hx))
    obtain ⟨k, hk⟩ := ((not_not.mp h) hn).exists
    exact ⟨_, hk, dot_mem_ground n k⟩

instance : SeparableSpace Space := ⟨ground, countable_ground, dense_ground⟩

theorem isOpen_dot (n k : ℕ) : IsOpen ({dot n k} : Set Space) := by
  intro i h
  cases h

theorem discrete_of_subset_ground {S : Set Space} (hs : S ⊆ ground) : IsDiscrete S := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro x hx
  cases x with
  | dot n k =>
    exact ⟨_, isOpen_dot n k, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  | tip i => exact (hs hx (mem_range_self i)).elim

/-- A set meeting each column finitely is closed, regardless of its tips. -/
theorem isClosed_of_finite_columns {C : Set Space} (hc : ∀ n, (dot n ⁻¹' C).Finite) :
    IsClosed C := by
  apply isOpen_compl_iff.mp
  exact fun _ _ ↦ Eventually.of_forall fun n _ ↦ (hc n).eventually_cofinite_notMem

instance : T1Space Space where
  t1 x := isClosed_of_finite_columns fun n ↦
    (finite_singleton x).preimage (dot_injective n).injOn

theorem isClosed_of_subset_tips {S : Set Space} (hs : S ⊆ tips) : IsClosed S :=
  isClosed_of_finite_columns fun n ↦ finite_empty.subset fun k hk ↦
    (dot_mem_ground n k (hs hk)).elim

theorem isClosed_tips : IsClosed tips := isClosed_of_subset_tips subset_rfl

theorem isDiscrete_tips : IsDiscrete tips := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro x hx
  refine ⟨(tips \ {x})ᶜ, (isClosed_of_subset_tips sdiff_subset).isOpen_compl,
    Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr ?_)⟩
  · exact by_contra fun hn ↦ hy.1 ⟨hy.2, hn⟩
  exact ⟨fun h ↦ h.2 rfl, hx⟩

theorem not_countable_tips : ¬ tips.Countable := by
  intro h
  obtain ⟨i, hi⟩ := OrdinalCombinatorics.exists_bound_of_countable (h.preimage tip_injective)
  exact lt_irrefl i (hi (mem_range_self i))

theorem not_countableExtent :
    ¬ ∀ S : Set Space, ¬ S.Countable → ∃ x, AccPt x (𝓟 S) := by
  intro h
  obtain ⟨x, hx⟩ := h tips not_countable_tips
  exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨isClosed_tips, isDiscrete_tips⟩ x hx

theorem not_collectionwiseHausdorff : ¬ CollectionwiseHausdorffSpace Space := by
  intro h
  exact not_countableExtent
    (countableExtent_of_collectionwiseHausdorff countableChainCondition_of_separableSpace)

/-- Take every point of each column whose index belongs to Z. -/
def columns (Z : Set ℕ) : Set Space :=
  {x | match x with
    | dot n _ => n ∈ Z
    | tip _ => False}

/-- The partitioner for the tips in F prescribes whole columns. Add F
and remove G to handle the two closed sets on the ground. -/
theorem exists_clopen {F G : Set Space} (hc : F.Countable) (hf : IsClosed F)
    (hg : IsClosed G) (hd : Disjoint F G) :
    ∃ H : Set Space, IsClopen H ∧ F ⊆ H ∧ G ⊆ Hᶜ := by
  obtain ⟨Z, hz, hm⟩ :=
    LuzinTraces.exampleFamily.countablySeparated _ (hc.preimage tip_injective)
  let H := F ∪ (columns Z \ G)
  have ht (i) : tip i ∈ H ↔ tip i ∈ F :=
    ⟨fun h ↦ h.elim id (fun h' ↦ False.elim h'.1), Or.inl⟩
  refine ⟨H, ⟨isOpen_compl_iff.mp ?_, ?_⟩, subset_union_left, ?_⟩
  · intro i hi
    have hn := mt (ht i).mpr hi
    filter_upwards [(hm i hn).eventually_cofinite_notMem, hf.isOpen_compl i hn] with n he hv ha
    filter_upwards [hv ha] with k hk
    rintro (h | h)
    · exact hk h
    exact he ⟨ha, h.1⟩
  · intro i hi
    have h := (ht i).mp hi
    have hn := disjoint_left.mp hd h
    filter_upwards [(hz i h).eventually_cofinite_notMem, hg.isOpen_compl i hn] with n he hv ha
    have hnz : n ∈ Z := by_contra fun h' ↦ he ⟨ha, h'⟩
    exact (hv ha).mono fun _ hk ↦ Or.inr ⟨hnz, hk⟩
  rintro x hx (h | h)
  · exact disjoint_left.mp hd h hx
  exact h.2 hx

instance : PseudonormalSpace Space where
  out _ _ hc hf hg hd := by
    obtain ⟨H, hh, hF, hG⟩ := exists_clopen hc hf hg hd
    exact ⟨H, Hᶜ, hh.isOpen, hh.isClosed.isOpen_compl, hF, hG, disjoint_compl_right⟩

instance : ZeroDimensionalSpace Space := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro x
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, fun ⟨V, ⟨hv, hx⟩, hs⟩ ↦ mem_of_superset
    (hv.isOpen.mem_nhds hx) hs⟩⟩
  obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨H, hh, hF, hG⟩ := exists_clopen (countable_singleton x) isClosed_singleton
    hv.isClosed_compl (disjoint_compl_right.mono_left (singleton_subset_iff.mpr hx))
  exact ⟨H, ⟨hh, hF rfl⟩, (compl_subset_compl.mp hG).trans hs⟩

theorem column_subset_ground (n : ℕ) : range (dot n) ⊆ ground :=
  range_subset_iff.mpr (dot_mem_ground n)

/-- A tip may omit a whole column. -/
theorem isClopen_column (n : ℕ) : IsClopen (range (dot n)) := by
  refine ⟨isOpen_compl_iff.mp ?_, fun i hi ↦ (column_subset_ground n hi (mem_range_self i)).elim⟩
  intro i _
  filter_upwards [eventually_cofinite_ne n] with m hm _
  refine Eventually.of_forall fun k ↦ ?_
  rintro ⟨j, h⟩
  exact hm (dot.inj h).1.symm

/-- The tips and the individual columns form a closed discrete cover. -/
instance : SigmaClosedDiscreteSpace Space := by
  let D : ℕ → Set Space
    | 0 => tips
    | n + 1 => range (dot n)
  refine ⟨D, eq_univ_of_forall ?_, ?_⟩
  · intro x
    cases x with
    | dot n k => exact mem_iUnion.mpr ⟨n + 1, mem_range_self k⟩
    | tip i => exact mem_iUnion.mpr ⟨0, mem_range_self i⟩
  rintro (_ | n)
  · exact ⟨isClosed_tips, isDiscrete_tips⟩
  exact ⟨(isClopen_column n).isClosed, discrete_of_subset_ground (column_subset_ground n)⟩

theorem finite_column {K : Set Space} (hk : IsCompact K) (n : ℕ) : (dot n ⁻¹' K).Finite := by
  have hf := (hk.inter_right (isClopen_column n).isClosed).finite
    (discrete_of_subset_ground (inter_subset_right.trans (column_subset_ground n)))
  exact (hf.preimage (dot_injective n).injOn).subset fun k h ↦ ⟨h, mem_range_self k⟩

/-- The ground part of a compact set meets each column finitely and is
therefore closed. Both it and the tips in the compact set are discrete. -/
theorem finite_of_isCompact {K : Set Space} (hk : IsCompact K) : K.Finite := by
  have hc : IsClosed (K ∩ ground) := isClosed_of_finite_columns fun n ↦
    (finite_column hk n).subset (preimage_mono inter_subset_left)
  have hg := (hk.of_isClosed_subset hc inter_subset_left).finite
    (discrete_of_subset_ground inter_subset_right)
  have ht := (hk.inter_right isClosed_tips).finite (isDiscrete_tips.mono inter_subset_right)
  apply (ht.union hg).subset
  intro x hx
  exact (em (x ∈ tips)).imp (fun h ↦ ⟨hx, h⟩) (fun h ↦ ⟨hx, h⟩)

instance : AnticompactSpace Space := ⟨fun _ hk ↦ finite_of_isCompact hk⟩

end TopologyByExample.LuzinColumns
