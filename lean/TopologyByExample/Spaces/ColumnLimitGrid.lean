/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.DomainTheoryCore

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
  isOpen_univ := by simp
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
    · exact (show Function.Injective (fun k ↦ grid (n, k)) by simp [Function.Injective]
        ).tendsto_cofinite.eventually (eventually_cofinite_ne x)

private theorem isolated (p : ℕ × ℕ) : IsOpen ({grid p} : Set ColumnLimitGrid) :=
  ⟨by simp, by simp⟩

private theorem compactCone {ι : Type} (f : ι → ColumnLimitGrid) (x : ColumnLimitGrid)
    (h : ∀ U : Set ColumnLimitGrid, IsOpen U → x ∈ U → ∀ᶠ p in cofinite, f p ∈ U)
    (S : Set ι) : IsCompact (insert x (f '' S)) := by
  have hf : Tendsto f cofinite (𝓝 x) := tendsto_nhds.mpr h
  have hc := (hf.comp (Subtype.val_injective (p := (· ∈ S))).tendsto_cofinite
    ).isCompact_insert_range_of_cofinite
  simpa [Set.range_comp] using hc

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
      have he : m = n := by simpa [f] using hm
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
      have he : m = n := by simpa using hm
      subst m
      exact (eventually_mem_set.mpr hS).mono fun i hi ↦ Or.inr ⟨i, hi, rfl⟩

/-- Each column converges to two distinct points. -/
theorem not_uniqueSequentialLimitsSpace : ¬ UniqueSequentialLimitsSpace ColumnLimitGrid := by
  intro h
  have ht : Tendsto grid cofinite (𝓝 corner) := tendsto_nhds.mpr fun _ h ↦ h.1
  have hi : Function.Injective (fun i : ℕ ↦ (0, i) : ℕ → ℕ × ℕ) := by simp [Function.Injective]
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
    simpa using OnePoint.isOpen_image_coe.mpr (isolated (n, k n))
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
