/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SelectorLadder

/-!
# A Khalimsky ray with a limit of its vertices

The vertices converge to the tip, but the edges form an infinite closed
discrete set. Every connected set joining the tip to the first vertex must
contain every edge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RayTip

/-- A ray and a limit of the vertices alone. -/
inductive Space
  /-- The limit point. -/
  | tip
  /-- The isolated points. -/
  | vertex (n : ℕ)
  /-- The edge between two successive vertices. -/
  | edge (n : ℕ)

open Space

instance : Nontrivial Space := ⟨tip, vertex 0, by simp⟩

instance : Countable Space := by
  let f : Space → Option (ℕ ⊕ ℕ)
    | tip => none
    | vertex n => some (.inl n)
    | edge n => some (.inr n)
  apply Function.Injective.countable (f := f)
  intro x y
  cases x <;> cases y <;> simp [f]

instance : TopologicalSpace Space where
  IsOpen U := (∀ n, edge n ∈ U → vertex n ∈ U ∧ vertex (n + 1) ∈ U) ∧
    (tip ∈ U → ∀ᶠ n in atTop, vertex n ∈ U)
  isOpen_univ := ⟨fun _ _ ↦ ⟨trivial, trivial⟩, fun _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun n h ↦ ?_, fun h ↦ (hu.2 h.1).and (hv.2 h.2)⟩
    exact ⟨⟨(hu.1 _ h.1).1, (hv.1 _ h.2).1⟩, (hu.1 _ h.1).2, (hv.1 _ h.2).2⟩
  isOpen_sUnion S hs := by
    constructor
    · rintro n ⟨U, hu, h⟩
      exact ⟨⟨U, hu, ((hs U hu).1 _ h).1⟩, U, hu, ((hs U hu).1 _ h).2⟩
    rintro ⟨U, hu, h⟩
    exact ((hs U hu).2 h).mono fun _ hn ↦ ⟨U, hu, hn⟩

private def span (n : ℕ) : Set Space := {edge n, vertex n, vertex (n + 1)}

private def tail (N : ℕ) : Set Space := {x | match x with
  | tip => True
  | vertex i => N ≤ i
  | edge _ => False}

private theorem open_vertex (n : ℕ) : IsOpen ({vertex n} : Set Space) := by
  constructor <;> simp

private theorem open_span (n : ℕ) : IsOpen (span n) := by
  refine ⟨fun i h ↦ ?_, by simp [span]⟩
  obtain rfl : i = n := by simpa [span] using h
  simp [span]

private theorem open_tail (n : ℕ) : IsOpen (tail n) :=
  ⟨fun _ h ↦ False.elim h, fun _ ↦ eventually_ge_atTop n⟩

private theorem minimal {U : Set Space} (ho : IsOpen U) {n : ℕ}
    (h : edge n ∈ U) : span n ⊆ U := by
  rintro _ (rfl | rfl | rfl)
  · exact h
  · exact (ho.1 _ h).1
  exact (ho.1 _ h).2

instance : ScatteredSpace Space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases hv : ∃ n, vertex n ∈ S
  · obtain ⟨n, hn⟩ := hv
    exact ⟨_, hn, _, (open_vertex n).mem_nhds rfl, inter_subset_left⟩
  by_cases he : ∃ n, edge n ∈ S
  · obtain ⟨n, h⟩ := he
    refine ⟨_, h, _, (open_span n).mem_nhds (.inl rfl), ?_⟩
    rintro _ ⟨(rfl | rfl | rfl), hy⟩
    · rfl
    · exact (hv ⟨_, hy⟩).elim
    exact (hv ⟨_, hy⟩).elim
  have ht : S ⊆ {tip} := by
    rintro (_ | n | n) h
    · rfl
    · exact (hv ⟨_, h⟩).elim
    exact (he ⟨_, h⟩).elim
  obtain ⟨x, hx⟩ := hs
  exact ⟨x, hx, univ, univ_mem, inter_subset_right.trans
    (by rwa [mem_singleton_iff.mp (ht hx)])⟩

private def basic : Space → ℕ → Set Space
  | tip => tail
  | vertex i => fun _ ↦ {vertex i}
  | edge i => fun _ ↦ span i

private theorem basis (x : Space) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    cases x with
    | vertex i => exact ⟨0, trivial, singleton_subset_iff.mpr (hv hx)⟩
    | edge i => exact ⟨0, trivial, (minimal ho hx).trans hv⟩
    | tip =>
      obtain ⟨N, hn⟩ := eventually_atTop.mp (ho.2 hx)
      refine ⟨N, trivial, Subset.trans ?_ hv⟩
      rintro (_ | i | i) hi
      · exact hx
      · exact hn i hi
      exact False.elim hi
  rintro ⟨N, _, h⟩
  apply mem_of_superset _ h
  cases x with
  | vertex i => exact (open_vertex i).mem_nhds rfl
  | edge i => exact (open_span i).mem_nhds (.inl rfl)
  | tip => exact (open_tail N).mem_nhds trivial

instance : FirstCountableTopology Space where
  nhds_generated_countable x := (basis x).isCountablyGenerated

private theorem compact_tail (N : ℕ) : IsCompact (tail N) := by
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (show tip ∈ tail N from trivial))
  obtain ⟨m, hm⟩ := eventually_atTop.mp ((ho i).2 hi)
  have hf : (tail N \ U i).Finite := by
    refine ((finite_Iio m).image vertex).subset ?_
    rintro (_ | n | n) h
    · exact (h.2 hi).elim
    · exact ⟨n, lt_of_not_ge (fun hn ↦ h.2 (hm n hn)), rfl⟩
    exact False.elim h.1
  obtain ⟨F, hF⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hc)
  classical
  refine ⟨insert i F, fun x hx ↦ ?_⟩
  by_cases h : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, hv⟩ := mem_iUnion₂.mp (hF ⟨hx, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hv⟩

instance : LocallyCompactSpace Space where
  local_compact_nhds x U hu := by
    obtain ⟨n, ht, hn⟩ := (basis x).mem_iff.mp hu
    refine ⟨_, (basis x).mem_of_mem ht, hn, ?_⟩
    cases x with
    | tip => exact compact_tail n
    | vertex i => exact isCompact_singleton
    | edge i => exact (show (span i).Finite by simp [span]).isCompact

private theorem finite_away {K : Set Space} (hk : IsCompact K) (ht : tip ∉ K) :
    K.Finite := by
  have cov : K ⊆ ⋃ i, span i := by
    rintro (_ | n | n) hx
    · exact (ht hx).elim
    · exact mem_iUnion.mpr ⟨n, .inr (.inl rfl)⟩
    exact mem_iUnion.mpr ⟨n, .inl rfl⟩
  obtain ⟨t, h⟩ := hk.elim_finite_subcover span open_span cov
  exact (t.finite_toSet.biUnion (fun i _ ↦ show (span i).Finite by simp [span])).subset h

instance : CoherentSpace Space := by
  constructor
  intro K L hk _ hl _
  by_cases ht : tip ∈ K ∩ L
  · refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
    obtain ⟨a, ha⟩ := mem_iUnion.mp (hc ht)
    have hs : ((K ∩ L) \ U a).Finite :=
      (finite_away (hk.diff (ho a)) (fun h ↦ h.2 ha)).subset
        (fun _ h ↦ ⟨h.1.1, h.2⟩)
    obtain ⟨F, hf⟩ := hs.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hc)
    classical
    refine ⟨insert a F, fun x hx ↦ ?_⟩
    by_cases h : x ∈ U a
    · exact mem_iUnion₂.mpr ⟨a, Finset.mem_insert_self _ _, h⟩
    obtain ⟨j, hj, hv⟩ := mem_iUnion₂.mp (hf ⟨hx, h⟩)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hv⟩
  by_cases h : tip ∈ K
  · exact ((finite_away hl (fun hi ↦ ht ⟨h, hi⟩)).subset inter_subset_right).isCompact
  exact ((finite_away hk h).subset inter_subset_left).isCompact

instance : PreconnectedSpace Space := by
  have aux {U V : Set Space} (hu : IsOpen U) (hv : IsOpen V)
      (hc : univ ⊆ U ∪ V) (ht : tip ∈ U) (hm : (univ ∩ V).Nonempty) :
      (univ ∩ (U ∩ V)).Nonempty := by
    by_contra he
    have vert : ∃ i, vertex i ∈ V := by
      obtain ⟨x, _, hy⟩ := hm
      cases x with
      | tip => exact (he ⟨tip, trivial, ht, hy⟩).elim
      | vertex i => exact ⟨i, hy⟩
      | edge i => exact ⟨i, (hv.1 i hy).1⟩
    obtain ⟨i, hv₀⟩ := vert
    have all (n : ℕ) (hn : i ≤ n) : vertex n ∈ V := by
      induction n, hn using Nat.le_induction with
      | base => exact hv₀
      | succ n hn ih =>
        rcases hc (mem_univ (edge n)) with hb | hb
        · exact (he ⟨vertex n, trivial, (hu.1 n hb).1, ih⟩).elim
        exact (hv.1 _ hb).2
    obtain ⟨n, hn, hn'⟩ := ((hu.2 ht).and (eventually_ge_atTop i)).exists
    exact he ⟨vertex n, trivial, hn, all n hn'⟩
  constructor
  intro U V hu hv hc hU hV
  rcases hc (mem_univ tip) with ht | ht
  · exact aux hu hv hc ht hV
  rw [inter_comm U V]
  exact aux hv hu (by rwa [union_comm]) ht hU

private def initial (n : ℕ) : Set Space := {x | match x with
  | tip => False
  | vertex k => k ≤ n
  | edge k => k < n}

private def finalPart (n : ℕ) : Set Space := {x | match x with
  | tip => True
  | vertex k | edge k => n < k}

private theorem crosses {K : Set Space} (hc : IsPreconnected K) (hb : vertex 0 ∈ K)
    (ht : tip ∈ K) (n : ℕ) : edge n ∈ K := by
  by_contra hn
  have hi : IsOpen (initial n) :=
    ⟨fun k h ↦ ⟨Nat.le_of_lt h, h⟩, fun h ↦ False.elim h⟩
  have hf : IsOpen (finalPart n) :=
    ⟨fun k h ↦ ⟨h, Nat.lt_succ_of_lt h⟩, fun _ ↦ eventually_gt_atTop n⟩
  have hcov : K ⊆ initial n ∪ finalPart n := by
    rintro (_ | k | k) hk
    · exact .inr trivial
    · exact le_or_gt k n
    exact lt_or_gt_of_ne (show k ≠ n by rintro rfl; exact hn hk)
  obtain ⟨x, _, hu, hv⟩ := hc _ _ hi hf hcov
    ⟨vertex 0, hb, Nat.zero_le n⟩ ⟨tip, ht, trivial⟩
  cases x with
  | tip => exact hu
  | vertex k => exact (not_lt_of_ge (show k ≤ n from hu)) hv
  | edge k => exact lt_asymm (show k < n from hu) hv

private theorem no_edges {K : Set Space} (hk : IsCompact K) (he : range edge ⊆ K) : False := by
  have hf := finite_away (hk.diff (open_tail 0)) (fun h ↦ h.2 trivial)
  apply infinite_range_of_injective (f := edge) (fun _ _ h ↦ edge.inj h)
  refine hf.subset ?_
  rintro _ ⟨n, rfl⟩
  exact ⟨he (mem_range_self _), id⟩

/-- A path to the tip would cross infinitely many edges in a compact set. -/
theorem not_pathConnected : ¬ PathPreconnectedSpace Space := by
  intro h
  obtain ⟨p⟩ := h.joined (vertex 0) tip
  apply no_edges (isCompact_range p.continuous)
  exact range_subset_iff.mpr (crosses (isPreconnected_range p.continuous)
    ⟨0, p.source⟩ ⟨1, p.target⟩)

/-- The closed discrete set of edges is infinite. -/
theorem not_compact : ¬ CompactSpace Space :=
  fun _ ↦ no_edges isCompact_univ (subset_univ _)

instance : MetacompactSpace Space := by
  constructor
  intro U ho hu
  obtain ⟨F, hF, hf, hs⟩ := (compact_tail 0).elim_finite_subcover_image (c := id) ho
    (by simpa only [id, ← sUnion_eq_biUnion, hu] using (subset_univ (tail 0)))
  refine ⟨F ∪ range span, ?_, eq_univ_of_forall fun x ↦ ?_, ?_, ?_⟩
  · rintro _ (h | ⟨i, rfl⟩)
    · exact ho _ (hF h)
    exact open_span i
  · by_cases h : x ∈ tail 0
    · obtain ⟨V, hv, hx⟩ := mem_iUnion₂.mp (hs h)
      exact mem_sUnion.mpr ⟨V, Or.inl hv, hx⟩
    cases x with
    | tip => exact (h trivial).elim
    | vertex i => exact (h (Nat.zero_le i)).elim
    | edge i => exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self i), Or.inl rfl⟩
  · intro x
    have hx : {i | x ∈ span i}.Finite := by
      cases x with
      | tip => simp [span]
      | vertex i =>
        refine (finite_Iic i).subset ?_
        intro k hk
        have he : i = k ∨ i = k + 1 := by simpa [span] using hk
        exact show k ≤ i by omega
      | edge i => simp [span]
    refine ((hf.union (hx.image span)).preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨_, h | ⟨i, rfl⟩⟩ hh
    · exact Or.inl h
    exact Or.inr ⟨i, hh, rfl⟩
  rintro V (h | ⟨i, rfl⟩)
  · exact ⟨V, hF h, Subset.rfl⟩
  obtain ⟨W, hw, hx⟩ := mem_sUnion.mp (hu.symm ▸ mem_univ (edge i) : edge i ∈ ⋃₀ U)
  exact ⟨W, hw, minimal (ho W hw) hx⟩

/-- Every sufficiently late edge lies in the interior of the closure. -/
theorem not_semiregular : ¬ SemiregularSpace Space := by
  intro h
  obtain ⟨U, hu, hx, hs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show tip ∈ tail 0 from trivial) (open_tail 0)
  have hU : IsOpen U := IsRegularOpen.isOpen hu
  obtain ⟨n, hn⟩ := eventually_atTop.mp (hU.2 hx)
  have hc : span n ⊆ closure U := by
    rintro _ (rfl | rfl | rfl)
    · exact mem_closure_iff.mpr fun V hv hy ↦ ⟨_, (hv.1 _ hy).1, hn n le_rfl⟩
    · exact subset_closure (hn n le_rfl)
    exact subset_closure (hn _ (Nat.le_succ n))
  have he : interior (closure U) = U := hu
  have hi := interior_maximal hc (open_span n)
  rw [he] at hi
  exact hs (hi (show edge n ∈ span n from .inl rfl))

private theorem closed_edge (i : ℕ) : IsClosed ({edge i} : Set Space) := by
  rw [← isOpen_compl_iff]
  exact ⟨by simp, fun _ ↦ Eventually.of_forall fun _ ↦ by simp⟩

/-- Adjacent closed edges cannot have disjoint neighbourhoods. -/
theorem not_normal : ¬ NormalSpace Space := by
  intro _
  obtain ⟨U, V, hu, hv, hs, ht, hd⟩ :=
    normal_separation (closed_edge 0) (closed_edge 1) (by simp)
  exact disjoint_left.mp hd (hu.1 0 (hs rfl)).2 (hv.1 1 (ht rfl)).1

/-- The edges have no accumulation point. -/
theorem not_limitPointCompact : ¬ ∀ S : Set Space, S.Infinite → ∃ x, AccPt x (𝓟 S) := by
  intro h
  obtain ⟨x, hx⟩ := h _ (infinite_range_of_injective (f := edge) (fun _ _ he ↦ edge.inj he))
  obtain ⟨_, ⟨hy, ⟨n, rfl⟩⟩, hn⟩ := accPt_iff_nhds.mp hx _
    ((basis x).mem_of_mem (i := 0) trivial)
  cases x with
  | tip => exact hy
  | vertex i => cases hy
  | edge i => exact hn (by simpa [basic, span] using hy)

/-- The open cover by the spans and the vertex sequence has no locally finite refinement. -/
theorem not_countablyParacompact : ¬ CountablyParacompactSpace Space := by
  intro h
  let U := insert (tail 0) (range span)
  have ho : ∀ u ∈ U, IsOpen u := by
    rintro _ (rfl | ⟨i, rfl⟩)
    · exact open_tail 0
    exact open_span i
  have hc : ⋃₀ U = univ := by
    apply eq_univ_of_forall
    rintro (_ | i | i)
    · exact mem_sUnion.mpr ⟨_, Or.inl rfl, trivial⟩
    · exact mem_sUnion.mpr ⟨_, Or.inl rfl, Nat.zero_le i⟩
    exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self i), Or.inl rfl⟩
  obtain ⟨V, hv, he, hl, hs⟩ := h.locallyFinite_refinement U
    ((countable_range _).insert _) ho hc
  obtain ⟨W, hw, hf⟩ := hl tip
  obtain ⟨N, _, ht⟩ := (basis tip).mem_iff.mp hw
  have aux (v : V) : ∃ n, ∀ i, edge i ∈ v.val → i = n := by
    obtain ⟨_, rfl | ⟨n, rfl⟩, hk⟩ := hs _ v.property
    · exact ⟨0, fun i hi ↦ False.elim (hk hi)⟩
    exact ⟨n, fun i hi ↦ by simpa [span] using hk hi⟩
  choose n hn using aux
  apply infinite_univ (α := ℕ)
  refine ((finite_Iio N).union (hf.image n)).subset fun i _ ↦ ?_
  rcases lt_or_ge i N with hi | hi
  · exact Or.inl hi
  right
  obtain ⟨v, hm, hx⟩ := mem_sUnion.mp (he.symm ▸ mem_univ (edge i) : edge i ∈ ⋃₀ V)
  exact ⟨⟨v, hm⟩, ⟨vertex i, ((hv v hm).1 _ hx).1, ht hi⟩, (hn ⟨v, hm⟩ i hx).symm⟩

private def shift : Space → Space
  | tip => tip
  | vertex n => vertex (n + 1)
  | edge n => edge (n + 1)

/-- Removing the first vertex and edge leaves a continuous image of the ray with tip. -/
theorem not_biconnected : ¬ BiconnectedSpace Space := by
  intro h
  have hs : Continuous shift := by
    rw [continuous_def]
    intro U hu
    refine ⟨fun n hn ↦ hu.1 (n + 1) hn, fun ht ↦ ?_⟩
    obtain ⟨N, hn⟩ := eventually_atTop.mp (hu.2 ht)
    exact (eventually_ge_atTop N).mono fun n h ↦ hn _ (Nat.le_succ_of_le h)
  let U := range shift
  have eq : Uᶜ = {vertex 0, edge 0} := by
    ext x
    have he : x ∈ U ↔ x ≠ vertex 0 ∧ x ≠ edge 0 := by
      constructor
      · rintro ⟨y, rfl⟩
        cases y <;> simp [shift]
      rintro ⟨hx, hy⟩
      cases x with
      | tip => exact ⟨tip, rfl⟩
      | vertex n =>
        cases n with
        | zero => exact (hx rfl).elim
        | succ n => exact ⟨vertex n, rfl⟩
      | edge n =>
        cases n with
        | zero => exact (hy rfl).elim
        | succ n => exact ⟨edge n, rfl⟩
    simp only [mem_compl_iff, he, mem_insert_iff, mem_singleton_iff]
    tauto
  have hc : IsPreconnected Uᶜ := by
    rw [eq]
    have aux (V : Set Space) (hv : IsOpen V)
        (hm : ({vertex 0, edge 0} ∩ V).Nonempty) : vertex 0 ∈ V := by
      obtain ⟨_, rfl | rfl, hy⟩ := hm
      · exact hy
      exact (hv.1 _ hy).1
    exact fun V W hv hw _ hV hW ↦ ⟨_, .inl rfl, aux V hv hV, aux W hw hW⟩
  rcases h.partition_subsingleton U Uᶜ (isPreconnected_range hs) hc
      disjoint_compl_right (union_compl_self _) with hh | hh
  · exact (show tip ≠ vertex 1 by simp)
      (hh ⟨tip, rfl⟩ ⟨vertex 0, rfl⟩)
  rw [eq] at hh
  exact (show vertex 0 ≠ edge 0 by simp) (hh (.inl rfl) (.inr rfl))

end TopologyByExample.RayTip
