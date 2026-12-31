/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.StarCovering
import TopologyByExample.Theorems.Disconnectedness

/-!
# Convergent columns with a punctured ultrafilter remainder

Each column of a countable array converges to its own end. Free ultrafilters on
the column numbers, apart from one omitted point, provide cluster points for
sequences crossing infinitely many columns. The column ends have neighbourhoods
avoiding this entire remainder. Omitting a single free ultrafilter allows one
cover to defeat all finite star selections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.StoneCechRemainder

namespace TopologyByExample.PuncturedColumns

/-- A free ultrafilter to omit. -/
noncomputable def pole : StoneCechRemainder := Classical.arbitrary _

/-- The punctured remainder. -/
abbrev Remote := {q : StoneCechRemainder // q ≠ pole}

/-- The isolated cells, the ends of the columns and the points at free ultrafilters. -/
inductive Point
  | cell (i : ℕ × ℕ)
  | tip (n : ℕ)
  | remote (q : Remote)

open Point

/-- Indices of columns all of whose isolated points belong to a set. -/
def full (U : Set Point) : Set ℕ := {n | ∀ k, cell (n, k) ∈ U}

instance : TopologicalSpace Point where
  IsOpen U := IsOpen (remote ⁻¹' U) ∧
    (∀ n, tip n ∈ U → ∀ᶠ k in atTop, cell (n, k) ∈ U) ∧
    ∀ q, remote q ∈ U → full U ∈ q.val.val
  isOpen_univ := by
    refine ⟨by simp, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial, fun _ _ ↦ ?_⟩
    exact univ_mem' fun _ _ ↦ trivial
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun n hn ↦ (hU.2.1 n hn.1).and (hV.2.1 n hn.2), ?_⟩
    intro q hq
    exact mem_of_superset (inter_mem (hU.2.2 q hq.1) (hV.2.2 q hq.2))
      fun _ h k ↦ ⟨h.1 k, h.2 k⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rintro n ⟨U, hU, hn⟩
      exact ((hS U hU).2.1 n hn).mono fun _ h ↦ mem_sUnion_of_mem h hU
    · rintro q ⟨U, hU, hq⟩
      exact mem_of_superset ((hS U hU).2.2 q hq)
        fun _ h k ↦ mem_sUnion_of_mem (h k) hU

theorem isOpen_iff {U : Set Point} : IsOpen U ↔ IsOpen (remote ⁻¹' U) ∧
    (∀ n, tip n ∈ U → ∀ᶠ k in atTop, cell (n, k) ∈ U) ∧
    ∀ q, remote q ∈ U → full U ∈ q.val.val := Iff.rfl

instance : T1Space Point := by
  constructor
  intro x
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨?_, ?_, ?_⟩
  · cases x with
    | cell i => simp [preimage]
    | tip n => simp [preimage]
    | remote q =>
      rw [show remote ⁻¹' {remote q}ᶜ = {q}ᶜ by ext; simp]
      exact isClosed_singleton.isOpen_compl
  · intro n _
    cases x with
    | cell i =>
      filter_upwards [eventually_gt_atTop i.2] with k hk
      rintro h
      exact hk.ne' (congrArg Prod.snd (Point.cell.inj h))
    | tip m => simp
    | remote q => simp
  · intro q _
    cases x with
    | cell i =>
      refine mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr
        (notMem_of_finite q.val (finite_singleton i.1))) ?_
      intro n hn k h
      exact hn (congrArg Prod.fst (Point.cell.inj h))
    | tip m => exact univ_mem' fun _ _ ↦ by simp
    | remote r => exact univ_mem' fun _ _ ↦ by simp

theorem isOpen_cell (i : ℕ × ℕ) : IsOpen ({cell i} : Set Point) := by
  rw [isOpen_iff]
  simp [preimage]

theorem dense_cells : Dense (range cell) := by
  rw [dense_iff_inter_open]
  rintro U ho ⟨x, hx⟩
  cases x with
  | cell i => exact ⟨cell i, hx, mem_range_self i⟩
  | tip n =>
    obtain ⟨k, hk⟩ := ((isOpen_iff.mp ho).2.1 n hx).exists
    exact ⟨cell (n, k), hk, mem_range_self _⟩
  | remote q =>
    obtain ⟨n, hn⟩ := Filter.nonempty_of_mem ((isOpen_iff.mp ho).2.2 q hx)
    exact ⟨cell (n, 0), hn 0, mem_range_self _⟩

theorem separable : SeparableSpace Point := ⟨⟨_, countable_range _, dense_cells⟩⟩

theorem denseIsolatedPoints : DenseIsolatedPoints Point :=
  dense_cells.mono (range_subset_iff.mpr isOpen_cell)

/-- A sequence avoiding a point cannot have just that point as a cluster point. -/
private theorem punctured {Z : Type*} [TopologicalSpace Z] [CompactSpace Z]
    [SequentiallyDiscreteSpace Z] (p : Z) : IsCountablyCompact {z | z ≠ p} := by
  apply IsCountablyCompact.of_seq_clusterPt
  intro u hu
  by_contra! h
  have ht : Tendsto u atTop (𝓝 p) :=
    tendsto_nhds_of_unique_mapClusterPt fun z hz ↦ by
      by_contra hn
      exact h z hn hz
  obtain ⟨k, hk, he⟩ := (hu.and
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u p ht)).exists
  exact hk he

/-- The remote points form a continuous image of the punctured remainder. -/
theorem countablyCompact_remote : IsCountablyCompact (range remote) := by
  have hc : IsCountablyCompact (univ : Set Remote) :=
    isCountablyCompact_iff_isCountablyCompact_univ.mp (punctured pole)
  have h : Continuous remote := continuous_def.mpr fun _ ho ↦ (isOpen_iff.mp ho).1
  simpa only [image_univ] using hc.image h

theorem countableExtent (S : Set Point) (hS : ¬S.Countable) : ∃ x, AccPt x (𝓟 S) := by
  have hi : (S ∩ range remote).Infinite := by
    intro hf
    apply hS
    apply (hf.countable.union ((countable_range cell).union (countable_range tip))).mono
    rintro (i | n | q) hx
    · exact Or.inr (Or.inl (mem_range_self i))
    · exact Or.inr (Or.inr (mem_range_self n))
    · exact Or.inl ⟨hx, mem_range_self q⟩
  obtain ⟨x, -, hx⟩ := countablyCompact_remote.exists_accPt_of_infinite inter_subset_right hi
  exact ⟨x, hx.mono (principal_mono.mpr inter_subset_left)⟩

/-- A whole column, including its limit. -/
def column (n : ℕ) : Set Point := insert (tip n) (range fun k ↦ cell (n, k))

theorem isCompact_column (n : ℕ) : IsCompact (column n) := by
  have ht : Tendsto (fun k ↦ cell (n, k)) atTop (𝓝 (tip n)) :=
    tendsto_nhds.mpr fun _ ho hn ↦ (isOpen_iff.mp ho).2.1 n hn
  exact ht.isCompact_insert_range

/-- Project a sequence to the column numbers in the Stone–Čech compactification.
A free cluster ultrafilter gives a remote cluster point. A principal one gives
a column which is visited infinitely often. -/
theorem countablyPracompact : CountablyPracompactSpace Point := by
  refine ⟨range cell, dense_cells, ?_⟩
  intro u hu
  choose a ha using hu
  let v : ℕ → Ultrafilter ℕ := fun k ↦ pure (a k).1
  let := extremallyDisconnected_ultrafilter ℕ
  let := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
  have hv : ∀ᶠ k in atTop, v k ∈ {z | z ≠ pole.val} :=
    Eventually.of_forall fun k he ↦ pole.property ⟨_, he⟩
  obtain ⟨q, hn, hq⟩ := (punctured pole.val).seq_clusterPt v hv
  by_cases hp : q ∈ range (pure : ℕ → Ultrafilter ℕ)
  · obtain ⟨n, rfl⟩ := hp
    have hf : ∃ᶠ k in atTop, u k ∈ column n := by
      refine (mapClusterPt_iff_frequently.mp hq _
        ((ultrafilter_isOpen_basic {n}).mem_nhds (by simp))).mono ?_
      intro k hk
      have he : (a k).1 = n := by simpa [v] using hk
      rw [← ha k, ← he]
      exact Or.inr ⟨(a k).2, rfl⟩
    obtain ⟨x, -, hx⟩ := (isCompact_column n).exists_mapClusterPt_of_frequently hf
    exact ⟨x, hx⟩
  · let r : Remote := ⟨⟨q, hp⟩, fun he ↦ hn (congrArg Subtype.val he)⟩
    refine ⟨remote r, mapClusterPt_iff_frequently.mpr fun V hv ↦ ?_⟩
    obtain ⟨U, hUV, ho, hx⟩ := mem_nhds_iff.mp hv
    have hm : full U ∈ q := (isOpen_iff.mp ho).2.2 r hx
    refine (mapClusterPt_iff_frequently.mp hq _
      ((ultrafilter_isOpen_basic (full U)).mem_nhds hm)).mono ?_
    intro k hk
    have hk' : (a k).1 ∈ full U := by simpa [v] using hk
    rw [← ha k]
    exact hUV (hk' (a k).2)

/-- The remote basic open set over a set of column numbers. -/
def patch (A : Set ℕ) : Set Point := {x | match x with
  | cell i => i.1 ∈ A
  | tip _ => False
  | remote q => A ∈ q.val.val}

theorem isOpen_patch (A : Set ℕ) : IsOpen (patch A) := by
  rw [isOpen_iff]
  refine ⟨(isClopen_basicSet A).isOpen.preimage continuous_subtypeVal,
    fun _ h ↦ False.elim h, fun _ h ↦ ?_⟩
  exact mem_of_superset h fun _ hn _ ↦ hn

theorem isOpen_column (n : ℕ) : IsOpen (column n) := by
  rw [isOpen_iff]
  refine ⟨by simp [column, preimage], ?_, by simp [column]⟩
  intro i hi
  have hi' : i = n := by simpa [column] using hi
  subst i
  exact Eventually.of_forall fun k ↦ Or.inr ⟨k, rfl⟩

/-- The set of column numbers whose columns meet a given set. -/
private def hits (U : Set Point) : Set ℕ := {n | (column n ∩ U).Nonempty}

private def cover : Set (Set Point) :=
  {U | IsOpen U ∧ hits U ∉ pole.val ∧ ∀ n, tip n ∈ U → U = column n}

private theorem column_mem_cover (n : ℕ) : column n ∈ cover := by
  refine ⟨isOpen_column n, notMem_of_finite pole ((finite_singleton n).subset ?_), ?_⟩
  · rintro i ⟨x, hx, hy⟩
    rcases hx with rfl | ⟨k, rfl⟩ <;> simpa [column, eq_comm] using hy
  · intro i hi
    exact congrArg column (by simpa [column, eq_comm] using hi)

private theorem patch_mem_cover (A : Set ℕ) (hA : A ∉ pole.val) : patch A ∈ cover := by
  refine ⟨isOpen_patch A, fun h ↦ hA (mem_of_superset h ?_), fun _ h ↦ False.elim h⟩
  rintro i ⟨x, hx, hy⟩
  rcases hx with rfl | ⟨k, rfl⟩
  · exact False.elim hy
  · exact hy

private theorem sUnion_cover : ⋃₀ cover = univ := by
  refine eq_univ_of_forall ?_
  rintro (⟨n, k⟩ | n | q)
  · exact ⟨_, column_mem_cover n, Or.inr ⟨k, rfl⟩⟩
  · exact ⟨_, column_mem_cover n, Or.inl rfl⟩
  · obtain ⟨_, ⟨A, rfl⟩, hq, hs⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp
      (isClosed_singleton.isOpen_compl.mem_nhds
        (show q.val ∈ {pole}ᶜ from q.property))
    exact ⟨_, patch_mem_cover A (fun hm ↦ hs hm rfl), hq⟩

/-- Every member meets only a small set of columns for the omitted ultrafilter.
Only the column itself covers its end. -/
theorem not_starCompact : ¬StarCover.StarCompact Point := by
  intro h
  obtain ⟨V, hv, hf, he⟩ := h cover (fun _ hU ↦ hU.1) sUnion_cover
  have ht : (⋂ U ∈ V, (hits U)ᶜ) ∈ pole.val :=
    (Filter.biInter_mem (show V.Finite from hf)).mpr fun _ hu ↦
      Ultrafilter.compl_mem_iff_notMem.mpr (hv hu).2.1
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem ht
  obtain ⟨U, hU, hu, W, hw, hm⟩ := StarCover.mem_family_star.mp
    (he.symm ▸ mem_univ (tip n) : tip n ∈ StarCover.star (⋃₀ V) cover)
  rw [hU.2.2 n hu] at hm
  exact mem_iInter₂.mp hn W hw hm
/-- Include the column ends as well as the isolated cells above a set of indices. -/
def band (A : Set ℕ) : Set Point := {x | match x with
  | cell i => i.1 ∈ A
  | tip n => n ∈ A
  | remote q => A ∈ q.val.val}

theorem isOpen_band (A : Set ℕ) : IsOpen (band A) := by
  rw [isOpen_iff]
  exact ⟨(isClopen_basicSet A).isOpen.preimage continuous_subtypeVal,
    fun _ h ↦ Eventually.of_forall fun _ ↦ h, fun _ h ↦ mem_of_superset h fun _ hn _ ↦ hn⟩

theorem isClopen_band (A : Set ℕ) : IsClopen (band A) := by
  refine ⟨isOpen_compl_iff.mp ?_, isOpen_band A⟩
  have he : (band A)ᶜ = band Aᶜ := by
    ext x
    cases x with
    | cell i => rfl
    | tip n => rfl
    | remote q => exact Ultrafilter.compl_mem_iff_notMem.symm
  exact he.symm ▸ isOpen_band Aᶜ

instance : TotallySeparatedSpace Point := by
  have hc (i) : IsClopen ({cell i} : Set Point) := ⟨isClosed_singleton, isOpen_cell i⟩
  refine totallySeparatedSpace_iff_exists_isClopen.mpr ?_
  rintro (i | n | q) (j | m | r) he
  · exact ⟨_, hc i, rfl, he.symm⟩
  · exact ⟨_, hc i, rfl, he.symm⟩
  · exact ⟨_, hc i, rfl, he.symm⟩
  · exact ⟨_, (hc j).compl, he, fun h ↦ h rfl⟩
  · exact ⟨_, isClopen_band {n}, rfl, fun h ↦ he (congrArg tip (Eq.symm h))⟩
  · exact ⟨_, isClopen_band {n}, rfl, notMem_of_finite r.val (finite_singleton n)⟩
  · exact ⟨_, (hc j).compl, he, fun h ↦ h rfl⟩
  · exact ⟨_, (isClopen_band {m}).compl, notMem_of_finite q.val (finite_singleton m),
      fun h ↦ h rfl⟩
  · obtain ⟨_, ⟨A, rfl⟩, hq, hs⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp
      (isClosed_singleton.isOpen_compl.mem_nhds
        (show q.val ∈ {r.val}ᶜ from fun h ↦ he (congrArg remote (Subtype.ext h))))
    exact ⟨_, isClopen_band A, hq, fun hr ↦ hs hr rfl⟩

instance : Nontrivial Point := ⟨tip 0, tip 1, by simp⟩

end TopologyByExample.PuncturedColumns
