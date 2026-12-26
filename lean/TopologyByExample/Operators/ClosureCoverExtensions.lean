/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiRegular
public import TopologyByExample.Theorems.CofiniteRow
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.TinyBundle027
public import TopologyByExample.Spaces.NonUrysohn
public import TopologyByExample.Spaces.CountableClosureExtras
import all TopologyByExample.Spaces.CountableClosureExtras
import all TopologyByExample.Spaces.CountableClosureInterval
import Mathlib.Tactic.TypeStar

/-!
# Quasi-H-closed and quasi-regular extensions

The common sequence in a cofinite row and the ordinary open sets in a
refined interval each provide a dense union after a finite selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

namespace CofiniteRow

variable {X : Type*} [TopologicalSpace X]

/-- The isolated row is dense. -/
theorem dense_dot : Dense (range (dot : ℕ → CofiniteRow X)) := by
  rintro (x | n)
  · exact mem_closure_of_tendsto (tendsto_dot x) (Eventually.of_forall fun n ↦ mem_range_self n)
  exact subset_closure (mem_range_self n)

/-- The clopen singletons on the dense row give quasi-regularity. -/
theorem quasiRegular : QuasiRegularSpace (CofiniteRow X) :=
  QuasiRegularSpace.of_dense_clopen (dense_dot.mono (range_subset_iff.mpr clopen_dot))

/-- A nonempty base makes the row extension quasi-H-closed. -/
theorem quasiHClosed [Nonempty X] : QuasiHClosedSpace (CofiniteRow X) := by
  classical
  refine QuasiHClosedSpace.iff_dense.mpr fun 𝒰 ho hc ↦ ?_
  obtain ⟨x⟩ := ‹Nonempty X›
  choose U hu hx using fun p : CofiniteRow X ↦ mem_sUnion.mp
    (hc.symm ▸ mem_univ p : p ∈ ⋃₀ 𝒰)
  obtain ⟨m, hm⟩ := eventually_atTop.mp
    ((ho _ (hu (base x))).2 x (hx (base x)))
  let s : Finset (Set (CofiniteRow X)) := (Finset.range m).image (U ∘ dot)
  refine ⟨insert (U (base x)) s, ?_, dense_dot.mono (range_subset_iff.mpr fun n ↦ ?_)⟩
  · intro V hV
    rcases Finset.mem_insert.mp hV with rfl | hv
    · exact hu _
    obtain ⟨k, -, rfl⟩ := Finset.mem_image.mp hv
    exact hu _
  rcases lt_or_ge n m with h | h
  · exact mem_iUnion₂.mpr ⟨_, Finset.mem_insert_of_mem (Finset.mem_image_of_mem
      (U ∘ dot) (Finset.mem_range.mpr h)), hx (dot n)⟩
  exact mem_iUnion₂.mpr ⟨_, Finset.mem_insert_self _ _, hm n h⟩

end CofiniteRow

namespace CountableClosureInterval

open Space

/-- The finitely selected union omits at most countably many points, hence is dense. -/
theorem quasiHClosed : QuasiHClosedSpace Space := by
  classical
  refine QuasiHClosedSpace.iff_dense.mpr fun 𝒰 ho hc ↦ ?_
  obtain ⟨s, W, B, hw, hcnt⟩ := select ho hc
  refine ⟨s.image W, ?_, dense_iff_inter_open.mpr fun U hu hn ↦ ?_⟩
  · intro V hv
    obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hv
    exact (hw x).1
  obtain ⟨V, hv, hne, hsub⟩ := ordinary hu hn
  have hlarge := many hv hne
  by_contra he
  have hin : V ⊆ val '' (⋃ y ∈ s, val ⁻¹' B y)ᶜ := by
    intro x hx
    refine ⟨mk x, fun hm ↦ ?_, rfl⟩
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hm
    exact he ⟨mk x, hsub hx, mem_iUnion₂.mpr
      ⟨W y, Finset.mem_image_of_mem _ hy, (hw y).2.2 hxy⟩⟩
  exact hlarge ((hcnt.image val).mono hin)

/-- Every new open set contains a nonempty ordinary open set if it is nonempty. -/
theorem quasiRegular : QuasiRegularSpace Space := by
  intro U hu hn
  obtain ⟨V, hv, hne, hsub⟩ := ordinary hu hn
  obtain ⟨W, hw, ⟨x, hx⟩, hs⟩ := QuasiRegularSpace.of_regular V hv hne
  exact ⟨_, hw.preimage continuous_val, ⟨mk x, hx⟩,
    (continuous_val.closure_preimage_subset W).trans ((preimage_mono hs).trans hsub)⟩

end CountableClosureInterval

/-- Scattered T₁ spaces have dense clopen singletons. -/
theorem QuasiRegularSpace.of_scattered {X : Type*} [TopologicalSpace X] [T1Space X]
    [ScatteredSpace X] : QuasiRegularSpace X := by
  refine of_dense_clopen (dense_iff_inter_open.mpr fun U hu hn ↦ ?_)
  obtain ⟨x, hx, V, hv, hs⟩ := scatteredSpace_iff_exists_isolated.mp
    (inferInstance : ScatteredSpace X) U hn
  obtain ⟨W, hw, ho, hxw⟩ := mem_nhds_iff.mp hv
  have he : W ∩ U = {x} :=
    ((inter_subset_inter hw Subset.rfl).trans hs).antisymm (singleton_subset_iff.mpr ⟨hxw, hx⟩)
  exact ⟨x, hx, _root_.isClosed_singleton, (congrArg IsOpen he).mp (ho.inter hu)⟩

namespace NonUrysohn

/-- The two pole neighbourhoods have closures covering all but finitely many compact columns. -/
theorem quasiHClosed : QuasiHClosedSpace NonUrysohn := by
  intro 𝒰 ho hc
  choose U hu hx using fun i : Bool ↦
    mem_sUnion.mp (hc.symm ▸ mem_univ (pole i) : pole i ∈ ⋃₀ 𝒰)
  choose N _ hN using fun i ↦ (hasBasis_nhds_pole i).mem_iff.mp
    ((ho _ (hu i)).mem_nhds (hx i))
  let M := max (N false) (N true)
  have hm (i : Bool) : N i ≤ M := by
    cases i
    · exact le_max_left _ _
    · exact le_max_right _ _
  let K := ⋃ n < M, (insert (mid n) (range (iso false n)) ∪ insert (mid n) (range (iso true n)))
  have hK : IsCompact K := (finite_lt_nat M).isCompact_biUnion fun n _ ↦ isCompact_column n
  obtain ⟨s, hs, hf, hcov⟩ := hK.elim_finite_subcover_image (c := id) ho
    (by simp only [id, ← sUnion_eq_biUnion, hc, subset_univ])
  refine ⟨s ∪ range U, union_subset hs (range_subset_iff.mpr hu), hf.union (finite_range _), ?_⟩
  have hk (x : NonUrysohn) (h : x ∈ K) : ∃ V ∈ s ∪ range U, x ∈ closure V := by
    obtain ⟨V, hv, hx⟩ := mem_iUnion₂.mp (hcov h)
    exact ⟨V, .inl hv, subset_closure hx⟩
  rintro (i | n | ⟨i, n, m⟩)
  · exact ⟨U i, .inr (mem_range_self i), subset_closure (hx i)⟩
  · rcases lt_or_ge n M with h | h
    · exact hk _ (mem_iUnion₂.mpr ⟨n, h, .inl (mem_insert _ _)⟩)
    exact ⟨U false, .inr (mem_range_self _),
      closure_mono (hN false) (mid_mem_closure_poleNhd ((hm false).trans h))⟩
  · rcases lt_or_ge n M with h | h
    · refine hk _ (mem_iUnion₂.mpr ⟨n, h, ?_⟩)
      cases i
      · exact .inl (.inr (mem_range_self m))
      · exact .inr (.inr (mem_range_self m))
    exact ⟨U i, .inr (mem_range_self i),
      subset_closure (hN i (iso_mem_poleNhd.mpr ⟨rfl, (hm i).trans h⟩))⟩

private theorem pole_no_compact_neighbourhood (i : Bool) (K : Set NonUrysohn)
    (hk : IsCompact K) : K ∉ 𝓝 (pole i) := by
  intro h
  obtain ⟨N, -, hn⟩ := (hasBasis_nhds_pole i).mem_iff.mp h
  have hm (n : ℕ) : mid (n + N) ∈ K :=
    closure_minimal hn hk.isClosed (mid_mem_closure_poleNhd (Nat.le_add_left _ _))
  obtain ⟨x, -, hx⟩ := hk.isCountablyCompact.seq_clusterPt (fun n ↦ mid (n + N))
    (Eventually.of_forall hm)
  obtain ⟨U, hu, he⟩ := exists_mem_nhds_eventually_mid_notMem x
  obtain ⟨n, hn, hm⟩ := ((hx.frequently hu).and_eventually
    ((tendsto_add_atTop_nat N).eventually he)).exists
  exact hm hn

/-- Inversion in the compact-open topology fails at the identity. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup NonUrysohn := by
  refine HomeoGroups.not_compactOpenHomeoGroup_of_dense_isolated_of_ne
    (dense_iff_inter_open.mpr ?_) (show pole false ≠ pole true by simp)
    (pole_no_compact_neighbourhood false) (pole_no_compact_neighbourhood true)
  rintro U hu ⟨i | n | ⟨i, n, m⟩, hx⟩
  · obtain ⟨n, hn⟩ := ((isOpen_iff.mp hu).1 i hx).exists
    exact ⟨_, hn 0, isOpen_singleton_iso _ _ _⟩
  · obtain ⟨m, hm⟩ := ((isOpen_iff.mp hu).2 n hx).exists
    exact ⟨_, hm false, isOpen_singleton_iso _ _ _⟩
  exact ⟨_, hx, isOpen_singleton_iso _ _ _⟩

end NonUrysohn

namespace CofiniteRow

variable {X : Type*} [TopologicalSpace X]

/-- The base is a subspace of the cofinite row extension. -/
theorem r0_of_extension [R0Space (CofiniteRow X)] : R0Space X :=
  closed_base.isEmbedding.isInducing.r0Space

private theorem saturated_base {S : Set X} (hs : IsSaturated S) :
    IsSaturated (base '' S) := by
  refine isSaturated_iff_forall_specLE.mpr ?_
  rintro _ ⟨x, hx, rfl⟩ (y | n) hy
  · refine mem_image_of_mem _ (isSaturated_iff_forall_specLE.mp hs _ hx y
      (specLE_iff_forall_isOpen.mpr fun U hu hU ↦ ?_))
    obtain ⟨V, hv, rfl⟩ := closed_base.isEmbedding.isInducing.isOpen_iff.mp hu
    exact specLE_iff_forall_isOpen.mp hy V hv hU
  · exact (specLE_iff_forall_isOpen.mp hy _ (clopen_dot n).isClosed.isOpen_compl
      (by simp) rfl).elim

/-- Coherence of the cofinite row extension implies coherence of the base. -/
theorem coherent_of_extension [CoherentSpace (CofiniteRow X)] : CoherentSpace X where
  isCompact_inter K L hk hks hl hls := by
    refine closed_base.isEmbedding.isCompact_iff.mpr ?_
    rw [image_inter closed_base.injective]
    exact CoherentSpace.isCompact_inter _ _ (hk.image continuous_base) (saturated_base hks)
      (hl.image continuous_base) (saturated_base hls)

/-- Well-filteredness of the cofinite row extension implies well-filteredness of the base. -/
theorem wellFiltered_of_extension [WellFilteredSpace (CofiniteRow X)] : WellFilteredSpace X where
  exists_subset_of_sInter_subset 𝒦 hn hd hk U hu hs := by
    obtain ⟨V, hv, rfl⟩ := closed_base.isEmbedding.isInducing.isOpen_iff.mp hu
    have hd' : DirectedOn (· ⊇ ·) (image base '' 𝒦) := by
      rintro _ ⟨K, hK, rfl⟩ _ ⟨L, hL, rfl⟩
      obtain ⟨M, hM, hm, hm'⟩ := hd K hK L hL
      exact ⟨_, mem_image_of_mem _ hM, image_mono hm, image_mono hm'⟩
    have hi : ⋂₀ (image base '' 𝒦) ⊆ V := by
      intro z hz
      obtain ⟨K, hK⟩ := hn
      obtain ⟨x, -, rfl⟩ := hz _ (mem_image_of_mem _ hK)
      exact hs (fun L hL ↦ closed_base.injective.mem_set_image.mp (hz _ (mem_image_of_mem _ hL)))
    obtain ⟨_, ⟨K, hK, rfl⟩, hs'⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
      (image base '' 𝒦) (hn.image _) hd' (forall_mem_image.mpr fun A ha ↦
        ⟨(hk A ha).1.image continuous_base, saturated_base (hk A ha).2⟩) V hv hi
    exact ⟨K, hK, image_subset_iff.mp hs'⟩

end CofiniteRow
end TopologyByExample
