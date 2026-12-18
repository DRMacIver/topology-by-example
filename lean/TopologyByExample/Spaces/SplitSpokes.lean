/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.Metacompactness
public import Mathlib.Topology.DiscreteSubset

/-!
# Split spokes

There are two colours of isolated points on each row. Each row and each
colour has a limit with cofinite neighbourhoods. The two compact colour
sets have dense union, but the row limits form an infinite closed discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.SplitSpokes

/-- Row limits, colour limits and isolated points. -/
inductive Space
  /-- Limit of a row. -/
  | row (i : ℕ)
  /-- Limit of one colour. -/
  | pole (b : Bool)
  /-- An isolated point. -/
  | dot (i n : ℕ) (b : Bool)

open Space

instance : Countable Space := by
  let f : Space → ℕ ⊕ Bool ⊕ ℕ × ℕ × Bool
    | row i => .inl i
    | pole b => .inr (.inl b)
    | dot i n b => .inr (.inr (i, n, b))
  apply Function.Injective.countable (f := f)
  rintro (_ | _ | _) (_ | _ | _) h <;> simp_all [f]

instance : Nontrivial Space := ⟨row 0, pole false, by simp⟩

/-- The distinguished neighbourhood before any finite deletions. -/
def patch (x : Space) : Set Space :=
  insert x {z | match z with
    | dot i _ b => x = row i ∨ x = pole b
    | _ => False}

@[simp] theorem self_patch (x : Space) : x ∈ patch x := Or.inl rfl

@[simp] theorem row_mem {x : Space} {i : ℕ} : row i ∈ patch x ↔ row i = x := by
  simp [patch]

@[simp] theorem pole_mem {x : Space} {b : Bool} : pole b ∈ patch x ↔ pole b = x := by
  simp [patch]

@[simp] theorem dot_mem {x : Space} {i n : ℕ} {b : Bool} :
    dot i n b ∈ patch x ↔ dot i n b = x ∨ x = row i ∨ x = pole b := Iff.rfl

private theorem patch_dot (i n : ℕ) (b : Bool) : patch (dot i n b) = {dot i n b} := by
  ext z
  cases z <;> simp

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, (patch x \ U).Finite
  isOpen_univ := by simp
  isOpen_inter _ _ hu hv := by
    rintro x ⟨hx, hy⟩
    exact ((hu x hx).union (hv x hy)).subset (by grind)
  isOpen_sUnion _ h := by
    rintro x ⟨U, hu, hx⟩
    exact (h U hu x hx).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

private theorem open_patch (x : Space) : IsOpen (patch x) := by
  rintro (i | b | ⟨i, n, b⟩) h
  · rw [row_mem.mp h, sdiff_self]; exact finite_empty
  · rw [pole_mem.mp h, sdiff_self]; exact finite_empty
  rw [patch_dot]
  exact (finite_singleton _).subset sdiff_subset

private theorem open_dot (i n : ℕ) (b : Bool) : IsOpen {dot i n b} :=
  patch_dot i n b ▸ open_patch (dot i n b)

instance : T1Space Space where
  t1 x := isOpen_compl_iff.mp fun _ _ ↦ (finite_singleton x).subset
    fun _ h ↦ not_not.mp h.2

instance : FirstCountableTopology Space := by
  constructor
  intro x
  have hb : (𝓝 x).HasBasis (fun F : Finset Space ↦ x ∉ F)
      (fun F ↦ patch x \ (F : Set Space)) := by
    constructor
    intro U
    constructor
    · intro h
      obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
      have hf := ho x hx
      exact ⟨hf.toFinset, by simpa using (show x ∉ patch x \ V from fun h ↦ h.2 hx),
        fun y hy ↦ hv (Classical.byContradiction fun hn ↦
          hy.2 (hf.mem_toFinset.mpr ⟨hy.1, hn⟩))⟩
    rintro ⟨F, hf, hs⟩
    exact mem_of_superset (((open_patch x).sdiff F.finite_toSet.isClosed).mem_nhds
      ⟨self_patch _, hf⟩) hs
  exact hb.isCountablyGenerated

private theorem compact_part {x : Space} {U : Set Space} (hx : x ∈ U) (hs : U ⊆ patch x) :
    IsCompact U := by
  refine isCompact_iff_ultrafilter_le_nhds.mpr fun f hf ↦ ?_
  have hm := le_principal_iff.mp hf
  rcases f.le_cofinite_or_eq_pure with hc | ⟨y, rfl⟩
  · refine ⟨x, hx, ?_⟩
    intro W hw
    obtain ⟨V, hv, ho, hxv⟩ := mem_nhds_iff.mp hw
    have h := hc (ho x hxv).compl_mem_cofinite
    exact mem_of_superset (inter_mem hm h) fun z hz ↦ hv (Classical.byContradiction
      fun hn ↦ hz.2 ⟨hs hz.1, hn⟩)
  exact ⟨y, hm, pure_le_nhds _⟩

private theorem compact_patch (x : Space) : IsCompact (patch x) :=
  compact_part (self_patch _) Subset.rfl

instance : LocallyCompactSpace Space := by
  refine ⟨fun x U hu ↦ ?_⟩
  exact ⟨_, inter_mem hu ((open_patch x).mem_nhds (self_patch x)), inter_subset_left,
    compact_part ⟨mem_of_mem_nhds hu, self_patch x⟩ inter_subset_right⟩

private theorem infinite_line (i : ℕ) (b : Bool) :
    (range (fun n : ℕ ↦ dot i n b)).Infinite :=
  infinite_range_of_injective (by intro m n h; exact (dot.inj h).2.1)

private theorem line_avoiding {x y : Space} (h : y ≠ x) (hy : ∀ i n b, y ≠ dot i n b) :
    ∃ i b, ∀ n, dot i n b ∈ patch y ∧ dot i n b ∉ patch x := by
  cases y with
  | dot i n b => exact (hy i n b rfl).elim
  | row i =>
    cases x with
    | row j => exact ⟨i, true, by simp_all [ne_comm]⟩
    | pole b => exact ⟨i, !b, by simp⟩
    | dot j m b => exact ⟨i, !b, by simp⟩
  | pole b =>
    cases x with
    | row j => exact ⟨j + 1, b, by simp⟩
    | pole c => exact ⟨0, b, by simp_all [ne_comm]⟩
    | dot j m c => exact ⟨j + 1, b, by simp⟩

private theorem regular_part {x : Space} {U : Set Space} (hx : x ∈ U)
    (ho : IsOpen U) (hs : U ⊆ patch x) : IsRegularOpen U := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure ho)
  intro y hy
  have hd {i n b} (hm : dot i n b ∈ closure U) : dot i n b ∈ U := by
    obtain ⟨_, rfl, hu⟩ := mem_closure_iff.mp hm _ (open_dot i n b) rfl
    exact hu
  by_contra hn
  obtain ⟨i, b, h⟩ := line_avoiding (show y ≠ x from fun e ↦ hn (e.symm ▸ hx))
    (by rintro i n b rfl; exact hn (hd (interior_subset hy)))
  have hi : IsOpen (interior (closure U)) := isOpen_interior
  apply infinite_line i b
  refine (hi y hy).subset ?_
  rintro _ ⟨n, rfl⟩
  exact ⟨(h n).1, fun he ↦ (h n).2 (hs (hd (interior_subset he)))⟩

instance : SemiregularSpace Space := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  intro x U hx ho
  have hm := show x ∈ U ∩ patch x from ⟨hx, self_patch _⟩
  exact ⟨_, regular_part hm (ho.inter (open_patch x)) inter_subset_right, hm, inter_subset_left⟩

instance : ScatteredSpace Space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases hd : ∃ i n b, dot i n b ∈ S
  · obtain ⟨i, n, b, h⟩ := hd
    exact ⟨_, h, _, (open_dot i n b).mem_nhds rfl, inter_subset_left⟩
  obtain ⟨x, hx⟩ := hs
  refine ⟨_, hx, _, (open_patch x).mem_nhds (self_patch x), ?_⟩
  rintro (i | b | ⟨i, n, b⟩) ⟨h, hm⟩
  · exact row_mem.mp h
  · exact pole_mem.mp h
  exact (hd ⟨_, _, _, hm⟩).elim

private theorem common {U V : Set Space} {i : ℕ} {b : Bool}
    (ho : IsOpen U) (hu : row i ∈ U) (hp : IsOpen V) (hv : pole b ∈ V) :
    (U ∩ V).Nonempty := by
  have hf := (ho _ hu).union (hp _ hv)
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := ((infinite_line i b).sdiff hf).nonempty
  exact ⟨dot i n b, Classical.byContradiction fun h ↦ hn (Or.inl ⟨by simp, h⟩),
    Classical.byContradiction fun h ↦ hn (Or.inr ⟨by simp, h⟩)⟩

private theorem adheres {U : Set Space} {b : Bool} (ho : IsOpen U) (hu : pole b ∈ U) :
    range row ⊆ closure U := by
  rintro _ ⟨i, rfl⟩
  exact mem_closure_iff.mpr fun _ hp hv ↦ common hp hv ho hu

instance : PseudocompactSpace Space := by
  let K := patch (pole false) ∪ patch (pole true)
  have hk : IsCompact K := (compact_patch _).union (compact_patch _)
  have hd : Dense K := by
    rintro (i | b | ⟨i, n, b⟩)
    · exact adheres ((open_patch (pole false)).union (open_patch _))
        (Or.inl (self_patch _)) (mem_range_self i)
    · cases b <;> apply subset_closure <;> simp [K]
    cases b <;> apply subset_closure <;> simp [K]
  constructor
  intro f
  have hc := hk.image f.continuous
  have hs : range f ⊆ f '' K := by
    rintro _ ⟨x, rfl⟩
    exact hc.isClosed.closure_subset
      (image_closure_subset_closure_image f.continuous ⟨x, hd x, rfl⟩)
  exact ⟨hc.bddAbove.mono hs, hc.bddBelow.mono hs⟩

private theorem rows_closed : IsClosed (range row) := by
  apply isOpen_compl_iff.mp
  intro x hx
  refine finite_empty.subset ?_
  rintro y ⟨hy, hn⟩
  obtain ⟨i, rfl⟩ := not_not.mp hn
  exact (hx ⟨i, row_mem.mp hy⟩).elim

private theorem rows_noncompact : ¬ IsCompact (range row) := by
  intro h
  refine infinite_range_of_injective (f := row) (fun _ _ ↦ row.inj) ?_
  refine h.finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)
  rintro _ ⟨i, rfl⟩
  refine ⟨_, open_patch (row i), Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨self_patch _, mem_range_self _⟩)⟩
  rintro _ ⟨h, j, rfl⟩
  exact row_mem.mp h

/-- No neighbourhood of a colour limit has compact closure. -/
theorem not_locallyRelativelyCompact : ¬ LocallyRelativelyCompactSpace Space := by
  intro h
  obtain ⟨U, ho, hu, hc⟩ := h.exists_isOpen_isCompact_closure (pole false)
  exact rows_noncompact (hc.of_isClosed_subset rows_closed (adheres ho hu))

/-- The intersection of a row and a colour patch is an infinite discrete set. -/
theorem not_coherent : ¬ CoherentSpace Space := by
  intro hc
  have hk := hc.isCompact_inter _ _ (compact_patch (row 0))
    (CoherentTotallyDisconnected.isSaturated_of_t1 _)
    (compact_patch (pole false))
    (CoherentTotallyDisconnected.isSaturated_of_t1 _)
  apply infinite_line 0 false
  refine (hk.finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)).subset ?_
  · rintro (i | b | ⟨i, n, b⟩) h
    · simp at h
    · simp at h
    exact ⟨_, open_dot i n b, inter_eq_self_of_subset_left (singleton_subset_iff.mpr h)⟩
  rintro _ ⟨n, rfl⟩
  simp

private theorem finite_incidence (x : Space) : {y | x ∈ patch y}.Finite := by
  cases x with
  | row i => simp
  | pole b => simp
  | dot i n b =>
    refine (((finite_singleton (row i)).insert (pole b)).insert (dot i n b)).subset ?_
    intro y hy
    rcases dot_mem.mp hy with h | h | h <;> simp [h]

instance : MetacompactSpace Space := by
  classical
  constructor
  intro U ho hc
  choose A ha hx using fun x ↦ mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ U)
  let V := fun x ↦ patch x ∩ A x
  refine ⟨range V, forall_mem_range.mpr fun x ↦ (open_patch _).inter (ho _ (ha x)),
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, self_patch _, hx x⟩,
    ?_, forall_mem_range.mpr fun x ↦ ⟨_, ha x, inter_subset_right⟩⟩
  intro x
  refine (((finite_incidence x).image V).preimage Subtype.val_injective.injOn).subset ?_
  rintro ⟨_, y, rfl⟩ h
  exact ⟨y, h.1, rfl⟩

/-- Every open refinement of the patch cover fails local finiteness at the poles. -/
theorem not_countablyParacompact : ¬ CountablyParacompactSpace Space := by
  intro h
  have cov : ⋃₀ range patch = univ := eq_univ_of_forall fun x ↦
    mem_sUnion.mpr ⟨_, mem_range_self x, self_patch x⟩
  obtain ⟨V, ho, hc, hf, hs⟩ := h.locallyFinite_refinement _ (countable_range patch)
    (forall_mem_range.mpr open_patch) cov
  obtain ⟨W, hw, hfin⟩ := hf (pole false)
  obtain ⟨O, hO, hpo, hm⟩ := mem_nhds_iff.mp hw
  have aux (v : V) : ∃ x, v.val ⊆ patch x := by
    obtain ⟨_, ⟨x, rfl⟩, hv⟩ := hs _ v.property
    exact ⟨x, hv⟩
  choose p hp using aux
  refine infinite_range_of_injective (f := row) (fun _ _ ↦ row.inj) ?_
  refine (hfin.image p).subset ?_
  rintro _ ⟨i, rfl⟩
  obtain ⟨v, hv, hvi⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ (row i) : row i ∈ ⋃₀ V)
  obtain ⟨z, hz, hz'⟩ := common (ho _ hv) hvi hpo hm
  exact ⟨⟨v, hv⟩, ⟨z, hz, hO hz'⟩, (row_mem.mp (hp ⟨v, hv⟩ hvi)).symm⟩

end TopologyByExample.SplitSpokes
