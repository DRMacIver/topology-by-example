/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# `TopologyByExample.Spaces.SparseTwin023`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.ColumnLimitGrid
section _Consolidated_001

/-!
# A grid whose one-point extension fails core compactness

Each column of isolated points has its own limit, and the cofinite filter on the
whole grid has a further limit. Every point has a basis of compact open sets.
In the one-point extension, each neighbourhood of infinity contains a diagonal
meeting infinitely many columns. Deleting the whole-grid limit makes that
diagonal closed and discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample

/-- Isolated grid points with column limits and one additional cofinite limit. -/
inductive ColumnLimitGrid
  | corner
  | col (n : ℕ)
  | grid (p : ℕ × ℕ)

namespace ColumnLimitGrid

private def code : ColumnLimitGrid → Option (ℕ ⊕ ℕ × ℕ)
  | corner => none
  | col n => some (.inl n)
  | grid p => some (.inr p)

instance instCountable : Countable ColumnLimitGrid :=
  (show Function.Injective code by
    intro x y
    cases x <;> cases y <;> simp [code]).countable

instance : TopologicalSpace ColumnLimitGrid where
  IsOpen U := (corner ∈ U → ∀ᶠ p in cofinite, grid p ∈ U) ∧
    ∀ n, col n ∈ U → ∀ᶠ k in cofinite, grid (n, k) ∈ U
  isOpen_univ := by simp only [mem_univ, eventually_cofinite, not_true_eq_false, ofPred_false,
      finite_empty, imp_self, implies_true, and_self]
  isOpen_inter _ _ h g := ⟨fun h₀ ↦ (h.1 h₀.1).and (g.1 h₀.2),
    fun n hn ↦ (h.2 n hn.1).and (g.2 n hn.2)⟩
  isOpen_sUnion S h := by
    constructor
    · rintro ⟨U, hu, hx⟩
      exact ((h U hu).1 hx).mono fun _ hp ↦ mem_sUnion_of_mem hp hu
    · rintro n ⟨U, hu, hx⟩
      exact ((h U hu).2 n hx).mono fun _ hp ↦ mem_sUnion_of_mem hp hu

instance instT1Space : T1Space ColumnLimitGrid where
  t1 x := by
    apply isOpen_compl_iff.mp
    refine ⟨fun _ ↦ ?_, fun n _ ↦ ?_⟩
    · exact (show Function.Injective grid from fun _ _ ↦ grid.inj).tendsto_cofinite.eventually
        (eventually_cofinite_ne x)
    · exact (show Function.Injective (fun k ↦ grid (n, k)) by simp only [Function.Injective,
        grid.injEq, Prod.mk.injEq, true_and, imp_self, implies_true]
        ).tendsto_cofinite.eventually (eventually_cofinite_ne x)

private theorem isolated (p : ℕ × ℕ) : IsOpen ({grid p} : Set ColumnLimitGrid) :=
  ⟨by simp, by simp⟩

private theorem compactCone {ι : Type} (f : ι → ColumnLimitGrid) (x : ColumnLimitGrid)
    (h : ∀ U : Set ColumnLimitGrid, IsOpen U → x ∈ U → ∀ᶠ p in cofinite, f p ∈ U)
    (S : Set ι) : IsCompact (insert x (f '' S)) := by
  have hf : Tendsto f cofinite (𝓝 x) := tendsto_nhds.mpr h
  have hc := (hf.comp (Subtype.val_injective (p := (· ∈ S))).tendsto_cofinite
    ).isCompact_insert_range_of_cofinite
  simpa only [range_comp, Subtype.range_coe_subtype, ofPred_mem_eq] using hc

instance instPrespectralSpace : PrespectralSpace ColumnLimitGrid where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hx hU ↦ ?_
    cases x with
    | grid p => exact ⟨_, ⟨isolated p, isCompact_singleton⟩, rfl, singleton_subset_iff.mpr hx⟩
    | corner =>
      refine ⟨_, ⟨?_, compactCone grid corner (fun _ h ↦ h.1) (grid ⁻¹' U)⟩,
        mem_insert _ _, insert_subset hx (image_preimage_subset _ _)⟩
      exact ⟨fun _ ↦ (hU.1 hx).mono fun p hp ↦ Or.inr ⟨p, hp, rfl⟩, by simp⟩
    | col n =>
      let f := fun k ↦ grid (n, k)
      refine ⟨_, ⟨?_, compactCone f (col n) (fun _ h ↦ h.2 n) (f ⁻¹' U)⟩,
        mem_insert _ _, insert_subset hx (image_preimage_subset _ _)⟩
      refine ⟨by simp [f], fun m hm ↦ ?_⟩
      have he : m = n := by simpa only [mem_insert_iff, col.injEq, mem_image, mem_preimage,
          reduceCtorEq, and_false, exists_const, or_false] using hm
      subst m
      exact (hU.2 n hx).mono fun k hk ↦ Or.inr ⟨k, hk, rfl⟩

instance : Nontrivial ColumnLimitGrid := ⟨corner, col 0, by simp⟩

private theorem coneCountable {ι : Type} [Countable ι] (f : ι → ColumnLimitGrid)
    (x : ColumnLimitGrid)
    (h : ∀ U : Set ColumnLimitGrid, IsOpen U → x ∈ U → ∀ᶠ p in cofinite, f p ∈ U)
    (ho : ∀ S ∈ (cofinite : Filter ι), IsOpen (insert x (f '' S))) :
    (𝓝 x).IsCountablyGenerated := by
  have he : 𝓝 x = pure x ⊔ map f cofinite := by
    refine le_antisymm ?_ (sup_le (pure_le_nhds _) (tendsto_nhds.mpr h))
    intro U hu
    exact mem_of_superset ((ho _ hu.2).mem_nhds (mem_insert _ _))
      (insert_subset hu.1 (image_preimage_subset _ _))
  have : (cofinite : Filter ι).IsCountablyGenerated :=
    (HasCountableBasis.mk hasBasis_cofinite Countable.ofPred_finite).isCountablyGenerated
  rw [he]
  infer_instance

instance : FirstCountableTopology ColumnLimitGrid where
  nhds_generated_countable
    | grid p => by
      rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (isolated p)]
      infer_instance
    | corner => coneCountable grid corner (fun _ h ↦ h.1) fun S hS ↦
      ⟨fun _ ↦ (eventually_mem_set.mpr hS).mono fun p hp ↦ Or.inr ⟨p, hp, rfl⟩, by simp⟩
    | col n => by
      apply coneCountable (fun i ↦ grid (n, i)) (col n) (fun _ h ↦ h.2 n)
      intro S hS
      refine ⟨by simp, fun m hm ↦ ?_⟩
      have he : m = n := by simpa only [mem_insert_iff, col.injEq, mem_image, reduceCtorEq,
          and_false, exists_const, or_false] using hm
      subst m
      exact (eventually_mem_set.mpr hS).mono fun i hi ↦ Or.inr ⟨i, hi, rfl⟩

/-- Each column converges to two distinct points. -/
theorem not_uniqueSequentialLimitsSpace : ¬ UniqueSequentialLimitsSpace ColumnLimitGrid := by
  intro h
  have ht : Tendsto grid cofinite (𝓝 corner) := tendsto_nhds.mpr fun _ h ↦ h.1
  have hi : Function.Injective (fun i : ℕ ↦ (0, i) : ℕ → ℕ × ℕ) := by simp only [
      Function.Injective, Prod.mk.injEq, true_and, imp_self, implies_true]
  have hc : Tendsto (fun i ↦ grid (0, i)) cofinite (𝓝 (col 0)) :=
    tendsto_nhds.mpr fun _ h ↦ h.2 0
  have hg := ht.comp hi.tendsto_cofinite
  rw [Nat.cofinite_eq_atTop] at hg hc
  cases h.eq_of_tendsto hg hc

private theorem finiteColumns {K : Set ColumnLimitGrid} (hK : IsCompact K) :
    (col ⁻¹' K).Finite := by
  let P := fun n : ℕ ↦ {x : ColumnLimitGrid | ∀ m, x = col m → m = n}
  have ho : ∀ n, IsOpen (P n) := fun n ↦ ⟨by simp [P], by simp [P]⟩
  have hc : K ⊆ ⋃ n, P n := by
    intro x _
    cases x with
    | col n => exact mem_iUnion.mpr ⟨n, by simp [P]⟩
    | _ => exact mem_iUnion.mpr ⟨0, by simp [P]⟩
  obtain ⟨I, hI⟩ := hK.elim_finite_subcover P ho hc
  apply I.finite_toSet.subset
  intro m hm
  obtain ⟨n, hn, hx⟩ := mem_iUnion₂.mp (hI hm)
  exact (hx m rfl).symm ▸ hn

/-- The grid is not compact, as it contains infinitely many column limits. -/
theorem not_compactSpace : ¬ CompactSpace ColumnLimitGrid := by
  intro h
  exact infinite_univ (α := ℕ) (by simpa using finiteColumns (K := univ) isCompact_univ)

private theorem closedDiagonal (k : ℕ → ℕ) (S : Set ℕ) :
    IsClosed (insert corner (grid '' ((fun n ↦ (n, k n)) '' S))) := by
  apply isOpen_compl_iff.mp
  refine ⟨by simp, fun n _ ↦ (eventually_cofinite_ne (k n)).mono fun i hi ↦ ?_⟩
  rintro (h | ⟨p, ⟨m, _, rfl⟩, he⟩)
  · cases h
  · cases grid.inj he
    exact hi rfl

/-- The point at infinity is distinct from the cofinite limit. -/
theorem nontrivial_onePoint : Nontrivial (OnePoint ColumnLimitGrid) :=
  ⟨∞, corner, by simp⟩

/-- The one-point extension of the column-limit grid is not core compact. -/
theorem not_coreCompactSpace_onePoint : ¬ CoreCompactSpace (OnePoint ColumnLimitGrid) := by
  classical
  intro h
  let U := ({(corner : OnePoint ColumnLimitGrid)} : Set (OnePoint ColumnLimitGrid))ᶜ
  have hu : IsOpen U := isClosed_singleton.isOpen_compl
  obtain ⟨V, hv, hx, hw⟩ := CoreCompactSpace.exists_wayBelowOpen U hu ∞ (by simp [U])
  let O := ((↑) : ColumnLimitGrid → OnePoint ColumnLimitGrid) ⁻¹' V
  obtain ⟨hc, ho⟩ := (OnePoint.isOpen_iff_of_mem' hx).mp hv
  let S := col ⁻¹' O
  have hs : S.Infinite := by
    intro hf
    apply infinite_univ (α := ℕ)
    rw [← union_compl_self S]
    exact hf.union (finiteColumns hc)
  have hsel : ∀ n ∈ S, ∃ i, grid (n, i) ∈ O := fun n hn ↦ (ho.2 n hn).exists
  choose! k hk using hsel
  let D := (fun n ↦ (n, k n)) '' S
  let C := insert corner (grid '' D)
  let W := (((↑) : ColumnLimitGrid → OnePoint ColumnLimitGrid) '' C)ᶜ
  have hW : IsOpen W := OnePoint.isOpen_compl_image_coe.mpr
    ⟨closedDiagonal k S, compactCone grid corner (fun _ h ↦ h.1) D⟩
  let P := fun n ↦ W ∪ {(grid (n, k n) : OnePoint ColumnLimitGrid)}
  have hP : ∀ n, IsOpen (P n) := by
    intro n
    apply hW.union
    simpa only [image_singleton] using OnePoint.isOpen_image_coe.mpr (isolated (n, k n))
  have hcov : U ⊆ ⋃₀ (P '' univ) := by
    intro x hxu
    by_cases hxw : x ∈ W
    · exact mem_sUnion.mpr ⟨P 0, ⟨0, trivial, rfl⟩, Or.inl hxw⟩
    obtain ⟨y, hy, rfl⟩ := not_not.mp hxw
    rcases hy with rfl | ⟨p, ⟨n, _, rfl⟩, rfl⟩
    · exact (hxu rfl).elim
    · exact mem_sUnion.mpr ⟨P n, ⟨n, trivial, rfl⟩, Or.inr rfl⟩
  obtain ⟨T, ht, hf, hvt⟩ := hw.2 (P '' univ) (by rintro _ ⟨n, _, rfl⟩; exact hP n) hcov
  obtain ⟨I, _, hI, rfl⟩ := hf.exists_subset_finite_image_eq ht
  apply hs
  apply hI.subset
  intro n hn
  obtain ⟨_, ⟨m, hm, rfl⟩, hp⟩ := mem_sUnion.mp (hvt (hk n hn))
  rcases hp with hw | he
  · exact (hw ⟨grid (n, k n), Or.inr ⟨_, ⟨n, hn, rfl⟩, rfl⟩, rfl⟩).elim
  · have hmn : n = m := congrArg Prod.fst (grid.inj (OnePoint.coe_injective he))
    exact hmn.symm ▸ hm

/-- Even on countable locally compact T₁ spaces, the one-point extension can fail
core compactness. -/
theorem exists_counterexample : ∃ X : Type, ∃ _ : TopologicalSpace X,
    Countable X ∧ T1Space X ∧ LocallyCompactSpace X ∧ ¬ CoreCompactSpace (OnePoint X) :=
  ⟨ColumnLimitGrid, inferInstance, inferInstance, inferInstance, inferInstance,
    not_coreCompactSpace_onePoint⟩

end ColumnLimitGrid

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.ConvergentRows
section _Consolidated_002

/-!
# Convergent rows with a common tail of cells

Every neighbourhood contains all the ordinary points of sufficiently late
rows. At a row end it also contains the ends of late rows and a tail of
the row itself. Compactness can be tested one row at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ConvergentRows

/-- A grid with one extra point at the end of each row. -/
inductive Point
  | cell (i j : ℕ)
  | tip (i : ℕ)


open Point

instance : Nontrivial Point := ⟨tip 0, tip 1, by simp⟩

instance : Countable Point :=
  (show Function.Injective (fun x : Point ↦ match x with
    | cell i j => (i, some j)
    | tip i => (i, none)) by
      intro x y
      cases x <;> cases y <;> simp).countable

/-- The neighbourhood of index n at x. -/
def hood (x : Point) (n : ℕ) : Set Point :=
  {y | y = x ∨ (∃ i j, n ≤ i ∧ y = cell i j) ∨
    ∃ i, x = tip i ∧ ((∃ k, n ≤ k ∧ y = tip k) ∨ (∃ j, n ≤ j ∧ y = cell i j))}

private theorem mono (x : Point) {n m : ℕ} (h : n ≤ m) : hood x m ⊆ hood x n := by
  unfold hood
  simp only [subset_def, mem_ofPred_eq]
  grind

instance : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∃ n, hood x n ⊆ U
  isOpen_univ x _ := ⟨0, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨n, hn⟩ := hu x hx.1
    obtain ⟨m, hm⟩ := hv x hx.2
    exact ⟨max n m, subset_inter ((mono x (le_max_left _ _)).trans hn)
      ((mono x (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion S h x hx := by
    obtain ⟨U, hu, hx⟩ := hx
    obtain ⟨n, hn⟩ := h U hu x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

private theorem basic (x : Point) (n : ℕ) : IsOpen (hood x n) := by
  intro y hy
  refine ⟨n, ?_⟩
  intro z hz
  rcases hz with rfl | h | ⟨i, rfl, h⟩
  · exact hy
  · exact Or.inr (Or.inl h)
  rcases hy with rfl | ⟨a, b, _, he⟩ | ⟨j, rfl, ⟨k, hk, he⟩ | ⟨k, _, he⟩⟩
  · exact Or.inr (Or.inr ⟨i, rfl, h⟩)
  · contradiction
  · cases he
    rcases h with h | ⟨b, _, rfl⟩
    · exact Or.inr (Or.inr ⟨j, rfl, Or.inl h⟩)
    exact Or.inr (Or.inl ⟨i, b, hk, rfl⟩)
  · contradiction

instance : SecondCountableTopology Point := by
  refine IsTopologicalBasis.secondCountableTopology ?_
    (countable_range fun p : Point × ℕ ↦ hood p.1 p.2)
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨p, rfl⟩
    exact basic _ _
  intro x U hx hu
  obtain ⟨n, hn⟩ := hu x hx
  exact ⟨_, ⟨(x, n), rfl⟩, Or.inl rfl, hn⟩

instance : T1Space Point where
  t1 x := by
    apply isOpen_compl_iff.mp
    intro y hy
    change y ≠ x at hy
    cases x with
    | cell i j =>
      refine ⟨i+j+1, ?_⟩
      rintro z hz (rfl : z = _)
      simp only [hood, Order.add_one_le_iff, exists_and_left, mem_ofPred_eq, cell.injEq,
          ↓existsAndEq, and_true, exists_eq_right', add_lt_iff_neg_left, not_lt_zero, reduceCtorEq,
          and_false, exists_const, exists_eq_right_right', add_lt_iff_neg_right, false_and,
          or_self, or_false] at hz
      grind
    | tip i =>
      refine ⟨i+1, ?_⟩
      rintro z hz (rfl : z = _)
      simp only [hood, Order.add_one_le_iff, exists_and_left, mem_ofPred_eq, reduceCtorEq,
          exists_const, and_false, tip.injEq, exists_eq_right', lt_self_iff_false, or_self,
          or_false] at hz
      grind

instance : PreirreducibleSpace Point where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨n, hn⟩ := hu x hx
    obtain ⟨m, hm⟩ := hv y hy
    exact ⟨cell (max n m) 0, trivial, hn (Or.inr (Or.inl ⟨_, _, le_max_left _ _, rfl⟩)),
      hm (Or.inr (Or.inl ⟨_, _, le_max_right _ _, rfl⟩))⟩

private theorem compact_at {K : Set Point} {x : Point} (hx : x ∈ K)
    (h : ∀ n, ∃ S ⊆ K, IsCompact S ∧ K \ hood x n ⊆ S) : IsCompact K := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  obtain ⟨n, hn⟩ := ho i x hi
  obtain ⟨S, hs, hk, he⟩ := h n
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover _ ho (hs.trans hc)
  refine ⟨insert i F, fun y hy ↦ ?_⟩
  by_cases h' : y ∈ hood x n
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hn h'⟩
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hf (he ⟨hy, h'⟩))
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hyj⟩

private theorem compact_tips (K : Set Point) : IsCompact (K ∩ range tip) := by
  rcases (K ∩ range tip).eq_empty_or_nonempty with h | ⟨_, hx, i, rfl⟩
  · exact h.symm ▸ isCompact_empty
  refine compact_at (show tip i ∈ K ∩ range tip from ⟨hx, mem_range_self i⟩) fun n ↦
    ⟨_, inter_subset_left, (((finite_lt_nat n).image tip).inter_of_right _).isCompact, ?_⟩
  rintro _ ⟨⟨hy, j, rfl⟩, h⟩
  exact ⟨⟨hy, mem_range_self j⟩, j, lt_of_not_ge fun hj ↦
    h (Or.inr (Or.inr ⟨i, rfl, Or.inl ⟨j, hj, rfl⟩⟩)), rfl⟩

private def row (K : Set Point) (i : ℕ) := K ∩ insert (tip i) (range (cell i))

private theorem compact_row {K : Set Point} (i : ℕ)
    (h : tip i ∉ K → {j | cell i j ∈ K}.Finite) : IsCompact (row K i) := by
  by_cases ha : tip i ∈ K
  · refine compact_at (show tip i ∈ row K i from ⟨ha, Or.inl rfl⟩) fun n ↦
      ⟨_, inter_subset_left, (((finite_lt_nat n).image (cell i)).inter_of_right _).isCompact, ?_⟩
    rintro y ⟨hy, hn⟩
    refine ⟨hy, ?_⟩
    rcases hy.2 with rfl | ⟨j, rfl⟩
    · exact (hn (Or.inl rfl)).elim
    exact ⟨j, lt_of_not_ge fun hj ↦ hn (Or.inr (Or.inr ⟨i, rfl, Or.inr ⟨j, hj, rfl⟩⟩)), rfl⟩
  apply Set.Finite.isCompact
  apply ((h ha).image (cell i)).subset
  rintro y ⟨hy, rfl | ⟨j, rfl⟩⟩
  · exact (ha hy).elim
  exact ⟨j, hy, rfl⟩

/-- A set is compact precisely when each infinite row trace has its tip. -/
theorem compact_iff (K : Set Point) :
    IsCompact K ↔ ∀ i, tip i ∉ K → {j | cell i j ∈ K}.Finite := by
  constructor
  · intro hk i hi
    let U (n : ℕ) := {x : Point | x ≠ tip i ∧ ∀ j, x = cell i j → j ≤ n}
    have ho (n : ℕ) : IsOpen (U n) := by
      intro x hx
      refine ⟨i+1, fun y hy ↦ ?_⟩
      simp only [U, hood, mem_ofPred_eq] at *
      grind
    have hc : K ⊆ ⋃ n, U n := by
      intro x hx
      have hn : x ≠ tip i := fun e ↦ hi (e ▸ hx)
      cases x with
      | cell a b => exact mem_iUnion.mpr ⟨b, hn, by simp⟩
      | tip a => exact mem_iUnion.mpr ⟨0, hn, by simp⟩
    obtain ⟨n, hn⟩ := hk.elim_directed_cover U ho hc (by
      intro a b
      exact ⟨max a b, fun x h ↦ ⟨h.1, fun j hj ↦ (h.2 j hj).trans (le_max_left _ _)⟩,
        fun x h ↦ ⟨h.1, fun j hj ↦ (h.2 j hj).trans (le_max_right _ _)⟩⟩)
    exact (finite_le_nat n).subset fun j hj ↦ (hn hj).2 j rfl
  intro h
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine compact_at hx fun n ↦ ⟨(K ∩ range tip) ∪ ⋃ i ∈ Set.Iio n, row K i,
    union_subset inter_subset_left (iUnion₂_subset fun _ _ ↦ inter_subset_left),
    (compact_tips K).union ((finite_lt_nat n).isCompact_biUnion
      (fun i _ ↦ compact_row i (h i))), ?_⟩
  rintro y ⟨hy, hn⟩
  cases y with
  | tip i => exact Or.inl ⟨hy, mem_range_self i⟩
  | cell i j =>
    exact Or.inr (mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun hi ↦ hn
      (Or.inr (Or.inl ⟨i, j, hi, rfl⟩)), hy, Or.inr (mem_range_self j)⟩)

instance : CompactSpace Point :=
  ⟨(compact_iff _).mpr fun _ h ↦ (h (mem_univ _)).elim⟩

instance : CoherentSpace Point where
  isCompact_inter K L hk _ hl _ := by
    apply (compact_iff _).mpr
    intro i h
    by_cases hi : tip i ∈ K
    · exact ((compact_iff _).mp hl i fun hi' ↦ h ⟨hi, hi'⟩).subset fun _ hx ↦ hx.2
    exact ((compact_iff _).mp hk i hi).subset fun _ hx ↦ hx.1

/-- An open set of cells cannot contain a compact neighbourhood of a cell. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace Point := by
  intro h
  let U := {x : Point | ∃ i j, x = cell i j}
  have ho : IsOpen U := by
    rintro _ ⟨i, j, rfl⟩
    refine ⟨0, ?_⟩
    rintro y (rfl | ⟨k, l, _, rfl⟩ | ⟨k, he, _⟩)
    · exact ⟨i, j, rfl⟩
    · exact ⟨k, l, rfl⟩
    · contradiction
  obtain ⟨K, hk, hn, hs⟩ := exists_compact_subset ho (show cell 0 0 ∈ U from ⟨0, 0, rfl⟩)
  obtain ⟨V, hv, hv', hx⟩ := mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hn)
  obtain ⟨n, hm⟩ := hv' _ hx
  have hf := (compact_iff K).mp hk n (by
    intro h
    obtain ⟨i, j, e⟩ := hs h
    contradiction)
  exact Set.infinite_univ (hf.subset fun j _ ↦ hv (hm (Or.inr (Or.inl ⟨n, j, le_rfl, rfl⟩))))

end TopologyByExample.ConvergentRows

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.CountableCoreExampleBranches
section _Consolidated_003

/-!
# Almost disjoint branches on a countable set of rational heights

A set meeting each fibre at sufficiently low heights, but missing some fibre,
defines a cut. Its branch consists of selected points of the set approaching
the cut from below and points outside the set approaching it from above or at
the cut. Prefix codes guarantee that different branches have finite intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.CountableCoreExample

/-- A rational level with countably many infinite fibres. -/
structure Point where
  /-- The height. -/
  q : ℚ
  /-- The fibre at this height. -/
  i : ℕ
  /-- The label within the fibre. -/
  j : ℕ

instance : Countable Point :=
  Function.Injective.countable (f := fun x : Point ↦ (x.q, x.i, x.j)) (by
    rintro ⟨q, i, j⟩ ⟨r, m, n⟩
    simp)

/-- Real-valued height of a point. -/
@[expose] def height (x : Point) : ℝ := x.q

/-- Heights where the set misses a whole fibre. -/
@[expose] def bad (K : Set Point) : Set ℝ :=
  {r | ∃ q : ℚ, (q : ℝ) = r ∧ ∃ i, ∀ j, (⟨q, i, j⟩ : Point) ∉ K}

/-- A set for which the missed fibres determine a finite cut. -/
structure Index where
  /-- The set addressed by this branch. -/
  carrier : Set Point
  /-- At least one fibre is missed. -/
  nonempty : (bad carrier).Nonempty
  /-- All sufficiently low fibres are met. -/
  bdd : BddBelow (bad carrier)

/-- The infimum of heights of missed fibres. -/
@[expose] def cut (k : Index) : ℝ := sInf (bad k.carrier)

private def idx : Point → ℕ := (Countable.exists_injective_nat Point).choose

private def prefixSet (k : Index) (n : ℕ) : Finset ℕ := by
  classical
  exact (Finset.range n).filter (· ∈ idx '' k.carrier)

private theorem prefix_mem (k : Index) (x : Point) {n : ℕ} (hn : idx x < n) :
    idx x ∈ prefixSet k n ↔ x ∈ k.carrier := by
  classical
  have hi : Function.Injective idx := (Countable.exists_injective_nat Point).choose_spec
  simp only [prefixSet, Finset.mem_filter, Finset.mem_range, hn, true_and]
  exact hi.mem_set_image

private def encode : ℕ × Finset ℕ → ℕ :=
  (Countable.exists_injective_nat (ℕ × Finset ℕ)).choose

private def code (k : Index) (n : ℕ) : ℕ := encode (n, prefixSet k n)

private theorem code_eq {k l : Index} {n m : ℕ} (he : code k n = code l m) :
    n = m ∧ prefixSet k n = prefixSet l m := by
  have hi : Function.Injective encode :=
    (Countable.exists_injective_nat (ℕ × Finset ℕ)).choose_spec
  exact Prod.mk.inj (hi he)

private theorem code_bound {k l : Index} (h : k ≠ l) :
    ∃ N : ℕ, ∀ n m : ℕ, code k n = code l m → n ≤ N := by
  have hne : k.carrier ≠ l.carrier := by
    intro he
    apply h
    cases k
    cases l
    congr
  obtain ⟨x, hx⟩ : ∃ x : Point, ¬(x ∈ k.carrier ↔ x ∈ l.carrier) := by
    by_contra! he
    exact hne (Set.ext he)
  refine ⟨idx x, fun n m he ↦ ?_⟩
  obtain ⟨rfl, hp⟩ := code_eq he
  by_contra! hn
  exact hx (by rw [← prefix_mem k x hn, ← prefix_mem l x hn, hp])

private theorem exists_lower (k : Index) (n : ℕ) :
    ∃ x ∈ k.carrier, x.i = code k n ∧ cut k - 1 / (n + 1 : ℝ) < height x ∧ height x < cut k := by
  obtain ⟨q, hlo, hhi⟩ := exists_rat_btwn
    (show cut k - 1 / (n + 1 : ℝ) < cut k from sub_lt_self _ (by positivity))
  have : ∃ j, (⟨q, code k n, j⟩ : Point) ∈ k.carrier := by
    by_contra! h
    exact hhi.not_ge (csInf_le k.bdd ⟨q, rfl, code k n, h⟩)
  obtain ⟨j, hj⟩ := this
  exact ⟨_, hj, rfl, hlo, hhi⟩

private theorem exists_upper (k : Index) (n : ℕ) :
    ∃ x : Point, x ∉ k.carrier ∧ x.j = 2 * code k n ∧ cut k ≤ height x ∧
      height x < cut k + 1 / (n + 1 : ℝ) := by
  obtain ⟨r, hr, hhi⟩ := exists_lt_of_csInf_lt k.nonempty
    (show cut k < cut k + 1 / (n + 1 : ℝ) from lt_add_of_pos_right _ (by positivity))
  have hlo := csInf_le k.bdd hr
  obtain ⟨q, rfl, i, hi⟩ := hr
  exact ⟨_, hi _, rfl, hlo, hhi⟩

/-- Points inside the indexed set, approaching the cut strictly from below. -/
def lower (k : Index) (n : ℕ) : Point := (exists_lower k n).choose

/-- Points outside the indexed set, approaching the cut weakly from above. -/
def upper (k : Index) (n : ℕ) : Point := (exists_upper k n).choose

/-- The two sequences at a cut. -/
@[expose] def branch (k : Index) := range (lower k) ∪ range (upper k)

/-- The lower sequence is selected from the indexed set. -/
theorem lower_mem (k : Index) (n : ℕ) : lower k n ∈ k.carrier :=
  (exists_lower k n).choose_spec.1

/-- The upper sequence avoids the indexed set. -/
theorem upper_notMem (k : Index) (n : ℕ) : upper k n ∉ k.carrier :=
  (exists_upper k n).choose_spec.1

/-- The lower points lie strictly below the cut. -/
theorem lower_lt (k : Index) (n : ℕ) : height (lower k n) < cut k :=
  (exists_lower k n).choose_spec.2.2.2

/-- The upper points lie at or above the cut. -/
theorem le_upper (k : Index) (n : ℕ) : cut k ≤ height (upper k n) :=
  (exists_upper k n).choose_spec.2.2.1

private theorem lower_i (k : Index) (n : ℕ) : (lower k n).i = code k n :=
  (exists_lower k n).choose_spec.2.1

private theorem upper_j (k : Index) (n : ℕ) : (upper k n).j = 2 * code k n :=
  (exists_upper k n).choose_spec.2.1

/-- The upper sequence has no repetitions. -/
theorem upper_injective (k : Index) : Function.Injective (upper k) := by
  intro m n h
  have he := congrArg Point.j h
  rw [upper_j, upper_j] at he
  exact (code_eq (show code k m = code k n by omega)).1

/-- The lower heights tend to the cut. -/
theorem lower_tendsto (k : Index) : Tendsto (fun n ↦ height (lower k n)) atTop (𝓝 (cut k)) := by
  have ht : Tendsto (fun n : ℕ ↦ cut k - 1 / (n + 1 : ℝ)) atTop (𝓝 (cut k)) := by
    simpa using (tendsto_const_nhds (x := cut k)).sub
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le ht tendsto_const_nhds
    (fun n ↦ (exists_lower k n).choose_spec.2.2.1.le) (fun n ↦ (lower_lt k n).le)

/-- The upper heights tend to the cut. -/
theorem upper_tendsto (k : Index) : Tendsto (fun n ↦ height (upper k n)) atTop (𝓝 (cut k)) := by
  have ht : Tendsto (fun n : ℕ ↦ cut k + 1 / (n + 1 : ℝ)) atTop (𝓝 (cut k)) := by
    simpa using (tendsto_const_nhds (x := cut k)).add
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ht
    (le_upper k) (fun n ↦ (exists_upper k n).choose_spec.2.2.2.le)

private theorem lower_upper_finite (k l : Index) : (range (lower k) ∩ range (upper l)).Finite := by
  by_cases h : cut k ≤ cut l
  · refine finite_empty.subset ?_
    rintro _ ⟨⟨m, rfl⟩, ⟨n, he⟩⟩
    exact ((lower_lt k m).not_ge (h.trans (he ▸ le_upper l n))).elim
  obtain ⟨r, hr, hr'⟩ := exists_between (lt_of_not_ge h)
  obtain ⟨M, hM⟩ := eventually_atTop.mp ((lower_tendsto k).eventually (lt_mem_nhds hr'))
  obtain ⟨N, hN⟩ := eventually_atTop.mp ((upper_tendsto l).eventually (gt_mem_nhds hr))
  refine (((finite_Iio M).image (lower k)).union ((finite_Iio N).image (upper l))).subset ?_
  rintro _ ⟨⟨m, rfl⟩, ⟨n, he⟩⟩
  rcases lt_or_ge m M with hm | hm
  · exact Or.inl ⟨m, hm, rfl⟩
  rcases lt_or_ge n N with hn | hn
  · exact Or.inr ⟨n, hn, he⟩
  have hlow : r < height (lower k m) := hM m hm
  have hhigh : height (upper l n) < r := hN n hn
  rw [he] at hhigh
  exact (hlow.not_ge hhigh.le).elim

/-- Different branches have only finitely many common points. -/
theorem branch_inter_finite {k l : Index} (h : k ≠ l) : (branch k ∩ branch l).Finite := by
  obtain ⟨N, hN⟩ := code_bound h
  have hlo : (range (lower k) ∩ range (lower l)).Finite := by
    refine ((finite_Iic N).image (lower k)).subset ?_
    rintro _ ⟨⟨m, rfl⟩, ⟨n, he⟩⟩
    exact ⟨m, hN m n (by rw [← lower_i, ← lower_i, he]), rfl⟩
  have hhi : (range (upper k) ∩ range (upper l)).Finite := by
    refine ((finite_Iic N).image (upper k)).subset ?_
    rintro _ ⟨⟨m, rfl⟩, ⟨n, he⟩⟩
    have hc := congrArg Point.j he
    rw [upper_j, upper_j] at hc
    exact ⟨m, hN m n (by omega), rfl⟩
  rw [branch, branch, union_inter_distrib_right, inter_union_distrib_left,
    inter_union_distrib_left, inter_comm (range (upper k)) (range (lower l))]
  exact (hlo.union (lower_upper_finite k l)).union ((lower_upper_finite l k).union hhi)

private theorem finite_lower_level (k : Index) (q : ℚ) :
    {x ∈ range (lower k) | x.q = q}.Finite := by
  by_cases h : (q : ℝ) < cut k
  · obtain ⟨N, hN⟩ := eventually_atTop.mp ((lower_tendsto k).eventually (lt_mem_nhds h))
    refine ((finite_Iio N).image (lower k)).subset ?_
    rintro _ ⟨⟨m, rfl⟩, he⟩
    refine ⟨m, show m < N from lt_of_not_ge fun hm ↦ ?_, rfl⟩
    have hh : (q : ℝ) < height (lower k m) := hN m hm
    simp only [height, he, lt_self_iff_false] at hh
  · refine finite_empty.subset ?_
    rintro _ ⟨⟨m, rfl⟩, he⟩
    exact (h (by simpa [height, he] using lower_lt k m)).elim

/-- Deleting finitely many points and finitely many branches leaves each fibre nonempty. -/
theorem fresh (q : ℚ) (i : ℕ) (s : Finset Index) (F : Finset Point) :
    ∃ j, (⟨q, i, j⟩ : Point) ∉ F ∧ ∀ k ∈ s, (⟨q, i, j⟩ : Point) ∉ branch k := by
  let A := ⋃ k ∈ s, {x ∈ range (lower k) | x.q = q}
  have hA : A.Finite := s.finite_toSet.biUnion fun k _ ↦ finite_lower_level k q
  obtain ⟨N, hN⟩ := ((F.finite_toSet.union hA).image Point.j).bddAbove
  let x : Point := ⟨q, i, 2 * N + 1⟩
  have hx : x ∉ (F : Set Point) ∪ A := by
    intro h
    have : 2 * N + 1 ≤ N := hN (mem_image_of_mem Point.j h)
    omega
  refine ⟨x.j, fun h ↦ hx (.inl h), fun k hk h ↦ ?_⟩
  rcases h with h | ⟨n, he⟩
  · exact hx (.inr (mem_iUnion₂.mpr ⟨k, hk, h, rfl⟩))
  · have hbad : (upper k n).j = 2 * N + 1 := congrArg Point.j he
    rw [upper_j] at hbad
    omega

end TopologyByExample.CountableCoreExample

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.CountableCoreExampleTopology
section _Consolidated_004

/-!
# Core compactness for a countable space of rational heights

Lowering the cutoff gives a way-below neighbourhood. Each exceptional branch
either has finite trace below the new cutoff or contains an upper point covered
by an open set which misses only finitely many points of that branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableCoreExample

/-- A lower ray with finitely many points and branches removed. -/
def basic (a : ℝ) (s : Finset Index) (F : Finset Point) : Set Point :=
  {x | height x < a ∧ x ∉ F ∧ ∀ k ∈ s, x ∉ branch k}

instance : TopologicalSpace Point :=
  generateFrom {U | ∃ a s F, U = basic a s F}

/-- The punctured lower rays form a basis. -/
theorem basis : IsTopologicalBasis {U | ∃ a s F, U = basic a s F} := by
  classical
  refine ⟨?_, ?_, rfl⟩
  · rintro _ ⟨a, s, F, rfl⟩ _ ⟨b, t, G, rfl⟩ x ⟨hx, hy⟩
    refine ⟨_, ⟨min a b, s ∪ t, F ∪ G, rfl⟩, ?_, ?_⟩
    · refine ⟨lt_min hx.1 hy.1, ?_, fun k hk ↦ ?_⟩
      · simp only [Finset.mem_union, hx.2.1, hy.2.1, or_self, not_false_eq_true]
      · exact (Finset.mem_union.mp hk).elim (hx.2.2 k) (hy.2.2 k)
    · rintro y ⟨h, hF, hs⟩
      simp only [Finset.mem_union, not_or] at hF
      exact ⟨⟨(lt_min_iff.mp h).1, hF.1, fun k hk ↦ hs k (Finset.mem_union_left _ hk)⟩,
        ⟨(lt_min_iff.mp h).2, hF.2, fun k hk ↦ hs k (Finset.mem_union_right _ hk)⟩⟩
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, ⟨height x + 1, ∅, ∅, rfl⟩, ?_⟩
    simp only [basic, Finset.notMem_empty, not_false_eq_true, IsEmpty.forall_iff, implies_true,
        and_self, and_true, mem_ofPred_eq, lt_add_iff_pos_right, zero_lt_one]

/-- Every punctured lower ray is open. -/
theorem isOpen_basic (a : ℝ) (s : Finset Index) (F : Finset Point) :
    IsOpen (basic a s F) := basis.isOpen ⟨a, s, F, rfl⟩

instance instT1Space : T1Space Point where
  t1 x := by
    classical
    refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun y hy ↦
      ⟨_, ?_, isOpen_basic (height y + 1) ∅ {x}, ?_⟩)
    · exact fun z hz ↦ by simpa only [mem_compl_iff, mem_singleton_iff,
        Finset.mem_singleton] using hz.2.1
    · simp_all only [mem_compl_iff, mem_singleton_iff, basic, Finset.mem_singleton,
        Finset.notMem_empty, IsEmpty.forall_iff, implies_true, and_true, mem_ofPred_eq,
        lt_add_iff_pos_right, zero_lt_one, not_false_eq_true, and_self]

private theorem finite_exceptions (k : Index) (s : Finset Index) (F : Finset Point)
    (hk : k ∉ s) :
    {x ∈ branch k | x ∈ F ∨ ∃ l ∈ s, x ∈ branch l}.Finite := by
  have h : (⋃ l ∈ (s : Set Index), branch k ∩ branch l).Finite :=
    s.finite_toSet.biUnion fun l hl ↦ branch_inter_finite (by rintro rfl; exact hk hl)
  refine (F.finite_toSet.union h).subset ?_
  rintro x ⟨hx, hF | ⟨l, hl, hxl⟩⟩
  · exact Or.inl hF
  · exact Or.inr (mem_iUnion₂.mpr ⟨l, hl, hx, hxl⟩)

private theorem branch_eventually (k : Index) {p : Point → Prop}
    (hl : ∀ᶠ n in atTop, p (lower k n)) (hu : ∀ᶠ n in atTop, p (upper k n)) :
    {x ∈ branch k | ¬p x}.Finite := by
  rw [← Nat.cofinite_eq_atTop, eventually_cofinite] at hl hu
  refine ((hl.image (lower k)).union (hu.image (upper k))).subset ?_
  rintro _ ⟨(⟨n, rfl⟩ | ⟨n, rfl⟩), h⟩
  · exact Or.inl ⟨n, h, rfl⟩
  · exact Or.inr ⟨n, h, rfl⟩

/-- A ray above the cut misses only finitely many points of any undeleted branch. -/
theorem finite_missed {k : Index} {a : ℝ} {s : Finset Index} {F : Finset Point}
    (ht : cut k < a) (hk : k ∉ s) : (branch k \ basic a s F).Finite := by
  have h := branch_eventually k (p := fun x ↦ height x < a)
    ((lower_tendsto k).eventually_lt_const ht) ((upper_tendsto k).eventually_lt_const ht)
  refine (h.union (finite_exceptions k s F hk)).subset fun x hx ↦ ?_
  by_cases ha : height x < a
  · right
    refine ⟨hx.1, ?_⟩
    by_contra! he
    exact hx.2 ⟨ha, he.1, he.2⟩
  · exact Or.inl ⟨hx.1, ha⟩

private theorem cover_branch {a b : ℝ} (hba : b < a) (s : Finset Index) (F : Finset Point)
    {𝒰 : Set (Set Point)} (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : basic a s F ⊆ ⋃₀ 𝒰)
    (k : Index) : ∃ W ∈ 𝒰, ((branch k ∩ basic b s F) \ W).Finite := by
  obtain ⟨q, _, hqa⟩ := exists_rat_btwn hba
  obtain ⟨j, hj⟩ := fresh q 0 s F
  obtain ⟨U, hU, _⟩ := mem_sUnion.mp (hc (show (⟨q, 0, j⟩ : Point) ∈ basic a s F from ⟨hqa, hj⟩))
  by_cases hk : k ∈ s
  · exact ⟨U, hU, finite_empty.subset fun x hx ↦ (hx.1.2.2.2 k hk hx.1.1).elim⟩
  by_cases ht : cut k < a
  · have hf := (finite_missed (F := F) ht hk).preimage (upper_injective k).injOn
    obtain ⟨n, hn⟩ := hf.exists_notMem
    have hn' : upper k n ∈ basic a s F :=
      by_contra fun h ↦ hn ⟨Or.inr ⟨n, rfl⟩, h⟩
    obtain ⟨W, hw, hnw⟩ := mem_sUnion.mp (hc hn')
    obtain ⟨_, ⟨c, t, G, rfl⟩, h, hsub⟩ := basis.exists_subset_of_mem_open hnw (ho W hw)
    have hkt : k ∉ t := fun he ↦ h.2.2 k he (Or.inr ⟨n, rfl⟩)
    exact ⟨W, hw, (finite_missed (F := G) ((le_upper k n).trans_lt h.1) hkt).subset
      fun _ hx ↦ ⟨hx.1.1, fun he ↦ hx.2 (hsub he)⟩⟩
  · have hb := hba.trans_le (le_of_not_gt ht)
    have hf := branch_eventually k (p := fun x ↦ b < height x)
      ((lower_tendsto k).eventually_const_lt hb) ((upper_tendsto k).eventually_const_lt hb)
    exact ⟨U, hU, hf.subset fun _ hx ↦ ⟨hx.1.1, not_lt_of_ge hx.1.2.1.le⟩⟩

instance instCoreCompactSpace : CoreCompactSpace Point where
  exists_wayBelowOpen U hU x hx := by
    obtain ⟨_, ⟨a, s, F, rfl⟩, hxa, hsub⟩ := basis.exists_subset_of_mem_open hx hU
    obtain ⟨b, hxb, hba⟩ := exists_between hxa.1
    have hsmall : basic b s F ⊆ U := fun _ h ↦ hsub ⟨h.1.trans hba, h.2⟩
    refine ⟨_, isOpen_basic b s F, ⟨hxb, hxa.2⟩, hsmall, fun 𝒰 ho hc ↦ ?_⟩
    obtain ⟨q, hbq, hqa⟩ := exists_rat_btwn hba
    obtain ⟨j, hj⟩ := fresh q 0 s F
    have hy : (⟨q, 0, j⟩ : Point) ∈ basic a s F := ⟨hqa, hj⟩
    obtain ⟨W, hw, hyw⟩ := mem_sUnion.mp (hc (hsub hy))
    obtain ⟨_, ⟨c, t, G, rfl⟩, hyc, hW⟩ := basis.exists_subset_of_mem_open hyw (ho W hw)
    choose A hA hf using cover_branch hba s F ho (hsub.trans hc)
    let B := insert W (A '' (t : Set Index))
    have hB : B ⊆ 𝒰 := insert_subset hw (image_subset_iff.mpr fun k _ ↦ hA k)
    have hfin : B.Finite := (t.finite_toSet.image A).insert W
    have hrest : (basic b s F \ ⋃₀ B).Finite := by
      refine (G.finite_toSet.union (t.finite_toSet.biUnion
        (t := fun k ↦ (branch k ∩ basic b s F) \ A k) fun k _ ↦ hf k)).subset ?_
      rintro z ⟨hz, hn⟩
      by_cases hg : z ∈ G
      · exact Or.inl hg
      right
      by_contra he
      refine hn (mem_sUnion.mpr ⟨W, Or.inl rfl, hW ⟨hz.1.trans (hbq.trans hyc.1), hg, ?_⟩⟩)
      intro k hk hzk
      apply he
      exact mem_iUnion₂.mpr ⟨k, hk, ⟨hzk, hz⟩,
        fun h ↦ hn (mem_sUnion.mpr ⟨A k, Or.inr ⟨k, hk, rfl⟩, h⟩)⟩
    have hcov' : basic b s F \ ⋃₀ B ⊆ ⋃ W ∈ 𝒰, W := by
      rw [← sUnion_eq_biUnion]
      exact sdiff_subset.trans (hsmall.trans hc)
    obtain ⟨D, hd, hd', hcov⟩ := hrest.isCompact.elim_finite_subcover_image ho hcov'
    refine ⟨B ∪ D, union_subset hB hd, hfin.union hd', ?_⟩
    rw [sUnion_union]
    have hr : basic b s F \ ⋃₀ B ⊆ ⋃₀ D := by simpa only [sUnion_eq_biUnion,
        sdiff_le_iff] using hcov
    exact fun z hz ↦ or_iff_not_imp_left.mpr fun h ↦ hr ⟨hz, h⟩

end TopologyByExample.CountableCoreExample

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.HeightTails
section _Consolidated_005

/-!
# A coherent locally compact countable space with no nonempty compact open set

Label the natural numbers with rational heights, using each height infinitely
often. A basic neighbourhood at a tag consists of all tags from there on whose
height is strictly below a bound above the given height. Compactness of a
nonempty subset amounts to attainment of the greatest height. For saturated
sets, repetition of heights makes this criterion stable under intersection.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.HeightTails

/-- A point is determined by its position in the enumeration. -/
@[ext] structure X where
  /-- Index in a list of rational heights. -/
  tag : ℕ

namespace X

instance : Countable X := Function.Injective.countable (f := tag) fun _ _ h ↦ X.ext h

/-- Pair natural tags with rational heights and repetition indices. -/
noncomputable def enumeration : ℕ ≃ ℚ × ℕ := nonempty_equiv_of_countable.some

/-- The first coordinate supplies the height and the second gives repetitions. -/
noncomputable def height (x : X) : ℚ := (enumeration x.tag).1

theorem later (m : ℕ) (q : ℚ) : ∃ x : X, m < x.tag ∧ x.height = q := by
  let f (n : ℕ) := enumeration.symm (q, n)
  have hi : Function.Injective f := fun _ _ h ↦ congrArg Prod.snd (enumeration.symm.injective h)
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := (infinite_range_of_injective hi).exists_gt m
  exact ⟨⟨f k⟩, hk, by simp [height, f]⟩

/-- A horizontal cut in a tail of the enumeration. -/
def basic (n : ℕ) (q : ℚ) : Set X := {y | n ≤ y.tag ∧ y.height < q}

instance : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ q, x.height < q ∧ basic x.tag q ⊆ U
  isOpen_univ x _ := ⟨_, lt_add_one x.height, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨q, hq, h⟩ := hu x hx.1
    obtain ⟨r, hr, k⟩ := hv x hx.2
    exact ⟨min q r, lt_min hq hr, fun _ hy ↦
      ⟨h ⟨hy.1, (lt_min_iff.mp hy.2).1⟩, k ⟨hy.1, (lt_min_iff.mp hy.2).2⟩⟩⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨q, hq, k⟩ := h _ hu x hx
    exact ⟨q, hq, k.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_basic (n : ℕ) (q : ℚ) : IsOpen (basic n q) :=
  fun _ hx ↦ ⟨q, hx.2, fun _ hy ↦ ⟨hx.1.trans hy.1, hy.2⟩⟩

theorem isOpen_tail (n : ℕ) : IsOpen {x : X | n ≤ x.tag} :=
  fun x hx ↦ ⟨_, lt_add_one x.height, fun _ hy ↦ le_trans hx hy.1⟩

instance : TDSpace X where
  isLocallyClosed_singleton x := by
    refine ⟨_, _, isOpen_tail x.tag, (isOpen_tail (x.tag+1)).isClosed_compl, ?_⟩
    ext y
    simp only [mem_singleton_iff, mem_inter_iff, mem_ofPred_eq, mem_compl_iff]
    exact ⟨fun h ↦ by subst y; omega, fun h ↦ X.ext (by omega)⟩

instance : T0Space X := t0Space_of_tdSpace

instance : SecondCountableTopology X := by
  let B := range fun p : ℕ × ℚ ↦ basic p.1 p.2
  have hb : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hU ↦ ?_
    · rintro _ ⟨⟨n, q⟩, rfl⟩
      exact isOpen_basic n q
    obtain ⟨q, hq, h⟩ := hU x hx
    exact ⟨_, ⟨(x.tag, q), rfl⟩, ⟨le_rfl, hq⟩, h⟩
  exact ⟨⟨B, countable_range _, hb.eq_generateFrom⟩⟩

theorem spec {x y : X} (hn : x.tag ≤ y.tag) (hq : y.height ≤ x.height) : SpecLE x y := by
  apply specLE_iff_forall_isOpen.mpr
  intro U hU hx
  obtain ⟨q, hq', h⟩ := hU x hx
  exact h ⟨hn, hq.trans_lt hq'⟩

/-- An open set covering a highest point covers all but finitely many members. -/
theorem compact_of_max {K : Set X} {x : X} (hx : x ∈ K)
    (hm : ∀ y ∈ K, y.height ≤ x.height) : IsCompact K := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  have hf : (K \ U i).Finite := by
    refine ((finite_Iio x.tag).preimage (show Function.Injective tag from
      fun _ _ h ↦ X.ext h).injOn).subset ?_
    intro y hy
    exact lt_of_not_ge fun hn ↦ hy.2
      (specLE_iff_forall_isOpen.mp (spec hn (hm y hy.1)) _ (hU i) hi)
  obtain ⟨s, hs⟩ := hf.isCompact.elim_finite_subcover U hU (sdiff_subset.trans hcov)
  refine ⟨insert i s, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_biUnion (Finset.mem_insert_self _ _) h
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hs ⟨hy, h⟩)
  exact mem_biUnion (Finset.mem_insert_of_mem hj) hyj

/-- The cover by strict cuts would otherwise have no finite subcover. -/
theorem max_of_compact {K : Set X} (hk : IsCompact K) (he : K.Nonempty) :
    ∃ x ∈ K, ∀ y ∈ K, y.height ≤ x.height := by
  by_contra h
  push Not at h
  have hc : K ⊆ ⋃ z ∈ K, basic 0 z.height := by
    intro y hy
    obtain ⟨z, hz, hlt⟩ := h y hy
    exact mem_biUnion hz ⟨Nat.zero_le _, hlt⟩
  obtain ⟨s, hsub, hfin, hs⟩ := hk.elim_finite_subcover_image
    (fun z _ ↦ isOpen_basic 0 z.height) hc
  obtain ⟨y, hy⟩ := he
  obtain ⟨z, hz, _⟩ := mem_iUnion₂.mp (hs hy)
  obtain ⟨m, hm, hmax⟩ := hfin.toFinset.exists_max_image height
    (hfin.toFinset_nonempty.mpr ⟨z, hz⟩)
  obtain ⟨w, hw, hmw⟩ := mem_iUnion₂.mp (hs (hsub (hfin.mem_toFinset.mp hm)))
  exact (hmax w (hfin.mem_toFinset.mpr hw)).not_gt hmw.2

instance : LocallyCompactSpace X where
  local_compact_nhds x U hu := by
    obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨q, hq, h⟩ := ho x hx
    obtain ⟨r, hxr, hr⟩ := exists_between hq
    let K := {y : X | x.tag ≤ y.tag ∧ y.height ≤ r}
    have hk : K ∈ 𝓝 x := Filter.mem_of_superset
      ((isOpen_basic x.tag r).mem_nhds ⟨le_rfl, hxr⟩) fun _ hy ↦ ⟨hy.1, hy.2.le⟩
    obtain ⟨z, hz, he⟩ := later x.tag r
    exact ⟨K, hk, fun _ hy ↦ hw (h ⟨hy.1, hy.2.trans_lt hr⟩),
      compact_of_max (x := z) ⟨hz.le, he.le⟩ fun _ hy ↦ hy.2.trans he.ge⟩

instance : CoherentSpace X where
  isCompact_inter K L hk sk hl sl := by
    rcases K.eq_empty_or_nonempty with h | h
    · simp only [h, empty_subset, inf_of_le_left, finite_empty, Finite.isCompact]
    rcases L.eq_empty_or_nonempty with k | k
    · simp only [k, empty_subset, inf_of_le_right, finite_empty, Finite.isCompact]
    obtain ⟨x, hx, hm⟩ := max_of_compact hk h
    obtain ⟨y, hy, hn⟩ := max_of_compact hl k
    obtain ⟨z, hz, he⟩ := later (max x.tag y.tag) (min x.height y.height)
    have hkz := isSaturated_iff_forall_specLE.mp sk x hx z
      (spec ((le_max_left _ _).trans hz.le) (he.le.trans (min_le_left _ _)))
    have hlz := isSaturated_iff_forall_specLE.mp sl y hy z
      (spec ((le_max_right _ _).trans hz.le) (he.le.trans (min_le_right _ _)))
    exact compact_of_max (x := z) ⟨hkz, hlz⟩ fun w hw ↦
      (le_min (hm w hw.1) (hn w hw.2)).trans he.ge

/-- Every nonempty open set admits a strict increase of height at every member. -/
theorem not_compact_open {U : Set X} (hu : IsOpen U) (he : U.Nonempty) : ¬IsCompact U := by
  intro h
  obtain ⟨x, hx, hm⟩ := max_of_compact h he
  obtain ⟨q, hq, hs⟩ := hu x hx
  obtain ⟨r, hxr, hr⟩ := exists_between hq
  obtain ⟨z, hz, e⟩ := later x.tag r
  exact hxr.not_ge (e.ge.trans (hm z (hs ⟨hz.le, e.trans_lt hr⟩)))

theorem not_compactSpace : ¬CompactSpace X := fun _ ↦
  not_compact_open isOpen_univ ⟨⟨0⟩, trivial⟩ isCompact_univ

theorem not_prespectralSpace : ¬PrespectralSpace X := by
  intro h
  obtain ⟨K, ⟨ho, hk⟩, hx, _⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (mem_univ (⟨0⟩ : X)) isOpen_univ
  exact not_compact_open ho ⟨_, hx⟩ hk

theorem not_scottTopologySpace : ¬ScottTopologySpace X := by
  intro h
  have : AlexandrovDiscrete X := alexandrovDiscrete_of_tdSpace_of_scott
  have : BSpace X := bSpace_of_alexandrovDiscrete
  exact not_prespectralSpace prespectralSpace_of_bSpace

/-- The whole space is directed under specialization and has no upper bound. -/
theorem not_dSpace : ¬DSpace X := by
  intro hd
  have dir : DirectedOn SpecLE (univ : Set X) := by
    intro x _ y _
    obtain ⟨z, hz, he⟩ := later (max x.tag y.tag) (min x.height y.height)
    exact ⟨z, trivial, spec ((le_max_left _ _).trans hz.le) (he.le.trans (min_le_left _ _)),
      spec ((le_max_right _ _).trans hz.le) (he.le.trans (min_le_right _ _))⟩
  obtain ⟨s, hs, _⟩ := hd.exists_lub_and_mem_closure univ ⟨⟨0⟩, trivial⟩ dir
  exact Nat.not_succ_le_self s.tag (specLE_iff_forall_isOpen.mp
    (hs.1 ⟨s.tag + 1⟩ trivial) _ (isOpen_tail _) (le_refl (s.tag+1)))

theorem not_baireSpace : ¬BaireSpace X := by
  intro hb
  let f (n : ℕ) := {x : X | n ≤ x.tag}
  have dense (n : ℕ) : Dense (f n) := by
    rw [dense_iff_inter_open]
    rintro U hu ⟨x, hx⟩
    obtain ⟨q, hq, hs⟩ := hu x hx
    obtain ⟨z, hz, he⟩ := later (max x.tag n) x.height
    exact ⟨z, hs ⟨(le_max_left _ _).trans hz.le, he.trans_lt hq⟩, (le_max_right _ _).trans hz.le⟩
  have : Nonempty X := ⟨⟨0⟩⟩
  obtain ⟨x, hx⟩ := (hb.baire_property f isOpen_tail dense).nonempty
  exact Nat.not_succ_le_self x.tag (mem_iInter.mp hx (x.tag + 1))

end X
end TopologyByExample.Spaces.HeightTails

end
end _Consolidated_005
