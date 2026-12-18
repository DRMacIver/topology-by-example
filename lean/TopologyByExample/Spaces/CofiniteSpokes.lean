/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Cofinite spokes with a dense tip neighbourhood

The rows have the cofinite topology. At the tip all but finitely many
points other than the first point of each row must be present.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofiniteSpokes

/-- A marked point at index zero in every row, and a common tip. -/
inductive Space
  | tip
  | pt (i j : ℕ)

open Space

instance : Nontrivial Space := ⟨tip, pt 0 0, by simp⟩

instance : Countable Space := by
  let f : Space → Option (ℕ × ℕ)
    | tip => none
    | pt i j => some (i, j)
  apply Function.Injective.countable (f := f)
  rintro (_ | _) (_ | _) h <;> simp_all [f]

/-- A row, including its marked point. -/
def row (i : ℕ) : Set Space := range (pt i)

/-- The set in which neighbourhoods of a point must be cofinite. -/
def zone : Space → Set Space
  | tip => (range fun i ↦ pt i 0)ᶜ
  | pt i _ => row i

@[simp] theorem mem_row {i j k : ℕ} : pt i j ∈ row k ↔ i = k := by simp [row, eq_comm]

@[simp] theorem self_zone (x : Space) : x ∈ zone x := by cases x <;> simp [zone]

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, (zone x \ U).Finite
  isOpen_univ := by simp
  isOpen_inter _ _ hu hv := by
    intro x hx
    refine ((hu x hx.1).union (hv x hx.2)).subset ?_
    exact fun y hy ↦ or_iff_not_imp_left.mpr fun hn ↦
      ⟨hy.1, fun hv' ↦ hn ⟨hy.1, fun hu' ↦ hy.2 ⟨hu', hv'⟩⟩⟩
  isOpen_sUnion _ h := by
    rintro x ⟨U, hu, hx⟩
    exact (h U hu x hx).subset fun _ hy ↦ ⟨hy.1, fun hy' ↦ hy.2 (mem_sUnion_of_mem hy' hu)⟩

instance : T1Space Space where
  t1 x := isOpen_compl_iff.mp fun _ _ ↦ (finite_singleton x).subset
    fun _ h ↦ not_not.mp h.2

theorem open_zone (x : Space) : IsOpen (zone x) := by
  intro y hy
  cases x with
  | tip =>
    cases y with
    | tip => simp
    | pt i j =>
      refine (finite_singleton (pt i 0)).subset ?_
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      simp [zone] at hk
      simp [hk]
  | pt i j =>
    obtain ⟨k, rfl⟩ := hy
    simp [zone]

theorem open_row (i : ℕ) : IsOpen (row i) := open_zone (pt i 0)

instance : FirstCountableTopology Space where
  nhds_generated_countable x := by
    have hb : (𝓝 x).HasBasis (fun F : Finset Space ↦ x ∉ F)
        (fun F ↦ zone x \ (F : Set Space)) := by
      rw [hasBasis_iff]
      intro V
      constructor
      · intro hv
        obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
        have hf := ho x hx
        refine ⟨hf.toFinset, by simp [hx], fun y hy ↦ hu ?_⟩
        exact of_not_not fun hn ↦ hy.2 (hf.mem_toFinset.mpr ⟨hy.1, hn⟩)
      rintro ⟨F, hf, hs⟩
      exact mem_of_superset (((open_zone x).sdiff F.finite_toSet.isClosed).mem_nhds
        ⟨self_zone x, hf⟩) hs
    exact hb.isCountablyGenerated

private theorem compact_near {K : Set Space} {x : Space} (hx : x ∈ K)
    (hf : (K \ zone x).Finite) : IsCompact K := by
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  have h : (K \ U i).Finite := (hf.union (ho i x hi)).subset fun z hz ↦
    or_iff_not_imp_left.mpr fun hn ↦ ⟨of_not_not fun e ↦ hn ⟨hz.1, e⟩, hz.2⟩
  obtain ⟨F, hF⟩ := h.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hc)
  classical
  refine ⟨insert i F, fun z hz ↦ ?_⟩
  by_cases he : z ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, he⟩
  obtain ⟨j, hj, hzx⟩ := mem_iUnion₂.mp (hF ⟨hz, he⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hzx⟩

instance : LocallyCompactSpace Space where
  local_compact_nhds x U hu := by
    refine ⟨U ∩ zone x, inter_mem hu ((open_zone x).mem_nhds (self_zone x)),
      inter_subset_left, compact_near ⟨mem_of_mem_nhds hu, self_zone x⟩ ?_⟩
    exact finite_empty.subset fun _ h ↦ (h.2 h.1.2).elim

private theorem compact_row {K : Set Space} {i : ℕ} (hs : K ⊆ row i) : IsCompact K := by
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  obtain ⟨j, rfl⟩ := hs hx
  exact compact_near hx (finite_empty.subset fun _ h ↦ (h.2 (hs h.1)).elim)

private theorem compact_rows {K : Set Space} {F : Set ℕ} (hf : F.Finite)
    (hs : K ⊆ ⋃ i ∈ F, row i) : IsCompact K := by
  have he : K = ⋃ i ∈ F, K ∩ row i := by
    rw [← inter_iUnion₂, inter_eq_left.mpr hs]
  exact he ▸ hf.isCompact_biUnion (fun _ _ ↦ compact_row inter_subset_right)

/-- A compact set containing the tip has finitely many marks. Without the tip,
it lies in finitely many rows. -/
theorem compact_iff {K : Set Space} : IsCompact K ↔
    (tip ∈ K ∧ (K \ zone tip).Finite) ∨ ∃ F : Set ℕ, F.Finite ∧ K ⊆ ⋃ i ∈ F, row i := by
  have finite_rows {S : Set Space} (h : IsCompact S) (ht : tip ∉ S) :
      ∃ F : Set ℕ, F.Finite ∧ S ⊆ ⋃ i ∈ F, row i := by
    obtain ⟨F, hf⟩ := h.elim_finite_subcover row open_row (by
      rintro (_ | ⟨i, j⟩) hx
      · exact (ht hx).elim
      exact mem_iUnion.mpr ⟨i, mem_range_self j⟩)
    exact ⟨F, F.finite_toSet, hf⟩
  constructor
  · intro h
    by_cases ht : tip ∈ K
    · refine Or.inl ⟨ht, ?_⟩
      obtain ⟨F, hf, hs⟩ := finite_rows (h.diff (open_zone tip)) fun e ↦ e.2 (self_zone tip)
      refine (hf.image (fun i ↦ pt i 0)).subset fun z hz ↦ ?_
      obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (hs hz)
      obtain ⟨j, rfl⟩ := show z ∈ range (fun j ↦ pt j 0) from not_not.mp hz.2
      exact ⟨j, (mem_row.mp hm).symm ▸ hi, rfl⟩
    exact Or.inr (finite_rows h ht)
  rintro (⟨hx, hf⟩ | ⟨_, hf, hs⟩)
  · exact compact_near hx hf
  exact compact_rows hf hs

instance : CoherentSpace Space where
  isCompact_inter K L hk _ hl _ := by
    rcases compact_iff.mp hk with ⟨ht, hf⟩ | ⟨F, hm, hs⟩
    · rcases compact_iff.mp hl with ⟨ht', _⟩ | ⟨F, hm, hs⟩
      · exact compact_near ⟨ht, ht'⟩ (hf.subset fun _ h ↦ ⟨h.1.1, h.2⟩)
      exact compact_rows hm (inter_subset_right.trans hs)
    exact compact_rows hm (inter_subset_left.trans hs)

/-- The marked points rule out compactness. -/
theorem not_compact : ¬ CompactSpace Space := by
  intro h
  rcases compact_iff.mp (isCompact_univ (X := Space)) with ⟨_, hf⟩ | ⟨_, _, hs⟩
  · apply infinite_range_of_injective (f := fun i ↦ pt i 0) (fun _ _ he ↦ (pt.inj he).1)
    exact hf.subset fun _ hz ↦ ⟨trivial, fun hn ↦ hn hz⟩
  obtain ⟨i, _, j, he⟩ := mem_iUnion₂.mp (hs (mem_univ tip))
  cases he

private theorem tendsto_row (i : ℕ) {x : Space} (hx : x = tip ∨ x ∈ row i) :
    Tendsto (fun n : ℕ ↦ pt i (n + 1)) atTop (𝓝 x) := by
  refine tendsto_nhds.mpr fun U ho hu ↦ ?_
  let f := fun n : ℕ ↦ pt i (n + 1)
  have hi : Function.Injective f := by intro a b h; simpa [f] using h
  have hf := (ho x hu).preimage hi.injOn
  have ht := hf.eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at ht
  refine ht.mono fun n hn ↦ of_not_not fun he ↦ hn ⟨?_, he⟩
  rcases hx with rfl | ⟨j, rfl⟩
  · simp [zone, f]
  exact mem_range_self _

/-- A single row converges to both the tip and its marked point. -/
theorem not_unique : ¬ UniqueSequentialLimitsSpace Space := by
  intro h
  have he := h.eq_of_tendsto (tendsto_row 0 (Or.inl rfl))
    (tendsto_row 0 (Or.inr (mem_range_self 0)))
  cases he

private theorem common_row (x y : Space) (h : y ∈ zone x ∨ x = tip) :
    ∃ i : ℕ, (x = tip ∨ x ∈ row i) ∧ (y = tip ∨ y ∈ row i) := by
  rcases h with hx | rfl
  · cases x with
    | tip =>
      cases y with
      | tip => exact ⟨0, Or.inl rfl, Or.inl rfl⟩
      | pt i j => exact ⟨i, Or.inl rfl, Or.inr (mem_range_self j)⟩
    | pt i j => exact ⟨i, Or.inr (mem_range_self j), Or.inr hx⟩
  cases y with
  | tip => exact ⟨0, Or.inl rfl, Or.inl rfl⟩
  | pt i j => exact ⟨i, Or.inl rfl, Or.inr (mem_range_self j)⟩

private theorem preconnected_at {S : Set Space} {x : Space} (hx : x ∈ S)
    (h : ∀ y ∈ S, ∃ i : ℕ, (x = tip ∨ x ∈ row i) ∧ (y = tip ∨ y ∈ row i) ∧
      ∀ᶠ n in atTop, pt i (n + 1) ∈ S) : IsPreconnected S := by
  have step {U V : Set Space} (hu : IsOpen U) (hv : IsOpen V) (hxu : x ∈ U)
      (hm : (S ∩ V).Nonempty) : (S ∩ (U ∩ V)).Nonempty := by
    obtain ⟨y, hy, hyv⟩ := hm
    obtain ⟨i, hi, hj, he⟩ := h y hy
    obtain ⟨n, hn⟩ := (he.and (((tendsto_row i hi).eventually (hu.eventually_mem hxu)).and
      ((tendsto_row i hj).eventually (hv.eventually_mem hyv)))).exists
    exact ⟨_, hn⟩
  intro U V hu hv hc hm hn
  rcases hc hx with hxu | hxv
  · exact step hu hv hxu hn
  rw [inter_comm U V]
  exact step hv hu hxv hm

private theorem connected_open {S : Set Space} {x : Space} (ho : IsOpen S) (hx : x ∈ S)
    (h : S ⊆ zone x ∨ x = tip) : IsPreconnected S := by
  refine preconnected_at hx fun y hy ↦ ?_
  obtain ⟨i, hi, hj⟩ := common_row x y (h.imp_left fun hs ↦ hs hy)
  exact ⟨i, hi, hj, (tendsto_row i hi).eventually (ho.eventually_mem hx)⟩

instance : PreconnectedSpace Space :=
  ⟨connected_open isOpen_univ (mem_univ tip) (Or.inr rfl)⟩

instance : LocallyConnectedSpace Space := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hu ↦ ?_
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  have hop := ho.inter (open_zone x)
  have hm : x ∈ V ∩ zone x := ⟨hx, self_zone x⟩
  exact ⟨_, hop.mem_nhds hm, connected_open hop hm (Or.inl inter_subset_right),
    inter_subset_left.trans hv⟩

/-- Distinct rows are disjoint open sets. -/
theorem not_hyperconnected : ¬ PreirreducibleSpace Space := by
  intro _
  obtain ⟨_, ⟨n, rfl⟩, h⟩ := nonempty_preirreducible_inter (open_row 0)
    (open_row 1) (range_nonempty _) (range_nonempty _)
  simp at h

/-- A row and its complement are both connected. -/
theorem not_biconnected : ¬ BiconnectedSpace Space := by
  intro h
  have hr := connected_open (open_row 0) (show pt 0 0 ∈ row 0 from mem_range_self _)
    (Or.inl Subset.rfl)
  have ht : tip ∈ (row 0)ᶜ := by simp [row]
  have hc : IsPreconnected (row 0)ᶜ := by
    refine preconnected_at ht ?_
    rintro (_ | ⟨i, j⟩) hy
    · exact ⟨1, Or.inl rfl, Or.inl rfl, Eventually.of_forall fun _ ↦ by simp⟩
    exact ⟨i, Or.inl rfl, Or.inr (mem_range_self j), Eventually.of_forall fun _ ↦
      by simpa using hy⟩
  rcases h.partition_subsingleton _ _ hr hc disjoint_compl_right (union_compl_self _) with h' | h'
  · have he := h' (show pt 0 0 ∈ row 0 by simp) (show pt 0 1 ∈ row 0 by simp)
    cases he
  have he := h' ht (show pt 1 0 ∈ (row 0)ᶜ by simp)
  cases he

private theorem closure_tip {U : Set Space} (ho : IsOpen U) (hx : tip ∈ U) :
    closure U = univ := by
  refine eq_univ_of_forall fun y ↦ mem_closure_iff.mpr fun V hv hy ↦ ?_
  obtain ⟨i, hi, hj⟩ := common_row tip y (Or.inr rfl)
  obtain ⟨n, hn⟩ := (((tendsto_row i hj).eventually (hv.eventually_mem hy)).and
    ((tendsto_row i hi).eventually (ho.eventually_mem hx))).exists
  exact ⟨_, hn⟩

/-- Every open neighbourhood of the tip has noncompact closure. -/
theorem not_locallyRelativelyCompact : ¬ LocallyRelativelyCompactSpace Space := by
  intro h
  obtain ⟨U, ho, hx, hk⟩ := h.exists_isOpen_isCompact_closure tip
  rw [closure_tip ho hx] at hk
  exact not_compact (isCompact_univ_iff.mp hk)

/-- The only regular open neighbourhood of the tip is the whole space. -/
theorem not_semiregular : ¬ SemiregularSpace Space := by
  intro h
  obtain ⟨U, hu, hx, hs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (self_zone tip) (open_zone tip)
  have he := isRegularOpen_iff.mp hu
  rw [closure_tip (IsRegularOpen.isOpen hu) hx, interior_univ] at he
  exact hs (he ▸ mem_univ (pt 0 0)) (mem_range_self 0)

end TopologyByExample.CofiniteSpokes
