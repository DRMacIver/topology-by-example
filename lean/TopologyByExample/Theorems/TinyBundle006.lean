/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Pairing
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Order.Filter.Ultrafilter.Defs
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Maps.Basic
public import Mathlib.Topology.NhdsSet
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Perfect
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin038
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.TinyBundle003
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.TinyBundle005

/-!
# `TopologyByExample.Theorems.TinyBundle006`

Antichain bundle of 6 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.SparseTwin066
section _Consolidated_001

/-!
# `TopologyByExample.Theorems.SparseTwin066`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.GammaSelections
section _Consolidated_001

/-!
# Point-cofinite selections and sigma compactness

A sequence of proper sets which eventually contains every point determines
an actual gamma-cover family. Its range must be infinite: every finite set
of points is eventually covered together, and a finite omega cover would
contain the whole space. Increasing compact exhaustions then give the
Hurewicz property of sigma-compact spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u}

/-- An eventually covering sequence of proper sets has an omega-cover range. -/
theorem isOmegaCover_range_of_eventually (U : ℕ → Set X) (hp : ∀ n, U n ≠ univ)
    (hc : ∀ x, ∀ᶠ n in atTop, x ∈ U n) : IsOmegaCover (range U) := by
  classical
  refine ⟨⟨range_nonempty U, ?_, ?_⟩, ?_⟩
  · intro x
    obtain ⟨n, hn⟩ := (hc x).exists
    exact ⟨U n, mem_range_self n, hn⟩
  · rintro ⟨n, hn⟩
    exact hp n hn
  · intro F
    have hf : ∀ᶠ n in atTop, ∀ x ∈ F, x ∈ U n :=
      F.eventually_all.mpr (fun x _ ↦ hc x)
    obtain ⟨n, hn⟩ := hf.exists
    exact ⟨U n, mem_range_self n, hn⟩

/-- Eventual pointwise coverage yields a gamma family even if the sequence has repetitions. -/
theorem isGammaCover_range_of_eventually (U : ℕ → Set X) (hp : ∀ n, U n ≠ univ)
    (hc : ∀ x, ∀ᶠ n in atTop, x ∈ U n) : IsGammaCover (range U) := by
  classical
  have ho := isOmegaCover_range_of_eventually U hp hc
  refine ⟨ho.toIsCover, ho.infinite, ?_⟩
  intro x
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hc x)
  apply ((finite_Iio N).image U).subset
  rintro V ⟨⟨n, rfl⟩, hx⟩
  exact ⟨n, lt_of_not_ge (fun hn ↦ hx (hN n hn)), rfl⟩

variable [TopologicalSpace X]

/-- Finite unions selected from an open cover are open. -/
theorem isOpen_sUnion_selection {𝒰 : Set (Set X)} (h𝒰 : IsOpenCover 𝒰)
    {F : Finset (Set X)} (hF : (↑F : Set (Set X)) ⊆ 𝒰) :
    IsOpen (⋃₀ (↑F : Set (Set X))) := isOpen_sUnion (fun U hU ↦ h𝒰.isOpen U (hF hU))

/-- Eventually covering finite unions give the Hurewicz output with no finite-subcover loophole. -/
theorem gammaCovers_of_eventual_finite_selections
    {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n))
    (hn : ∀ n, NoFiniteSubcover (𝒰 n)) (F : ℕ → Finset (Set X))
    (hF : ∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n)
    (hc : ∀ x, ∀ᶠ n in atTop, x ∈ ⋃₀ (↑(F n) : Set (Set X))) :
    range (fun n ↦ ⋃₀ (↑(F n) : Set (Set X))) ∈ gammaCovers X := by
  have hg := isGammaCover_range_of_eventually _ (fun n ↦ hn n (F n) (hF n)) hc
  refine ⟨⟨hg.toIsCover, ?_⟩, hg⟩
  rintro U ⟨n, rfl⟩
  exact isOpen_sUnion_selection (h𝒰 n) (hF n)

/-- Sigma-compact spaces have the Hurewicz covering property. -/
theorem hurewicz_of_sigmaCompact [SigmaCompactSpace X] : Hurewicz X := by
  classical
  intro 𝒰 h𝒰 hn
  obtain ⟨K, hK, hcov⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  let L : ℕ → Set X := fun n ↦ ⋃ k ∈ Finset.range (n + 1), K k
  have hL (n : ℕ) : IsCompact (L n) :=
    (Finset.range (n + 1)).finite_toSet.isCompact_biUnion (fun k _ ↦ hK k)
  have he : ∀ n, ∃ F : Finset (𝒰 n), L n ⊆ ⋃ U ∈ F, (U : Set X) := by
    intro n
    apply (hL n).elim_finite_subcover (fun U : 𝒰 n ↦ U.val)
      (fun U ↦ (h𝒰 n).isOpen _ U.property)
    intro x _
    obtain ⟨U, hU, hx⟩ := (h𝒰 n).covers x
    exact mem_iUnion.mpr ⟨⟨U, hU⟩, hx⟩
  choose F hF using he
  let G : ℕ → Finset (Set X) := fun n ↦ (F n).image Subtype.val
  have hG : ∀ n, (↑(G n) : Set (Set X)) ⊆ 𝒰 n := by
    intro n U hU
    obtain ⟨V, _, rfl⟩ := Finset.mem_image.mp hU
    exact V.property
  refine ⟨G, hG, gammaCovers_of_eventual_finite_selections h𝒰 hn G hG ?_⟩
  intro x
  obtain ⟨k, hx⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ x)
  filter_upwards [eventually_ge_atTop k] with n hkn
  have hxL : x ∈ L n := mem_iUnion₂.mpr
    ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hkn), hx⟩
  obtain ⟨U, hU, hxU⟩ := mem_iUnion₂.mp (hF n hxL)
  exact ⟨U.val, Finset.mem_image.mpr ⟨U, hU, rfl⟩, hxU⟩

/-- Compact spaces in particular have the Hurewicz property. -/
theorem hurewicz_of_compact [CompactSpace X] : Hurewicz X := hurewicz_of_sigmaCompact

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.OmegaRothberger
section _Consolidated_002

/-!
# Omega selection implies the Rothberger property

Partition the input sequence into countably many infinite blocks. Finite
unions of one choice from each member of a block form an omega cover unless
one such union already covers the space. Selecting among these block covers
then supplies one choice from every original cover. Disjoint block indices
prevent incompatible choices at the same input position.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u} [TopologicalSpace X]

/-- A selected open family is a nontrivial open cover when it covers every point. -/
theorem isOpenCover_range_selection {𝒰 : ℕ → Set (Set X)}
    (h𝒰 : ∀ n, IsOpenCover (𝒰 n)) {U : ℕ → Set X} (hU : ∀ n, U n ∈ 𝒰 n)
    (hc : ∀ x, ∃ n, x ∈ U n) : IsOpenCover (range U) := by
  refine ⟨⟨range_nonempty U, ?_, ?_⟩, ?_⟩
  · intro x
    obtain ⟨n, hn⟩ := hc x
    exact ⟨U n, mem_range_self n, hn⟩
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).not_univ (hn ▸ hU n)
  · rintro V ⟨n, rfl⟩
    exact (h𝒰 n).isOpen _ (hU n)

namespace OmegaRothberger

/-- Finite unions of single choices from one infinite block of the inputs. -/
def blockFamily (𝒰 : ℕ → Set (Set X)) (n : ℕ) : Set (Set X) :=
  {W | ∃ U : ℕ → Set X, (∀ k, U k ∈ 𝒰 (Nat.pair n k)) ∧
    ∃ F : Finset ℕ, W = ⋃ k ∈ F, U k}

/-- A block family contains a member covering any prescribed finite set. -/
theorem block_covers_finite {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n))
    (n : ℕ) (F : Finset X) :
    ∃ W ∈ blockFamily 𝒰 n, (↑F : Set X) ⊆ W := by
  classical
  obtain ⟨e, he⟩ := exists_injective_nat F
  have hex : ∀ k, ∃ U ∈ 𝒰 (Nat.pair n k), ∀ x : F, e x = k → x.val ∈ U := by
    intro k
    by_cases hk : k ∈ range e
    · obtain ⟨x, rfl⟩ := hk
      obtain ⟨U, hU, hx⟩ := (h𝒰 (Nat.pair n (e x))).covers x.val
      refine ⟨U, hU, ?_⟩
      intro y hy
      simpa only [he hy] using hx
    · obtain ⟨U, hU⟩ := (h𝒰 (Nat.pair n k)).nonempty
      exact ⟨U, hU, fun x hx ↦ (hk ⟨x, hx⟩).elim⟩
  choose U hU hx using hex
  let J : Finset ℕ := Finset.univ.image e
  refine ⟨⋃ k ∈ J, U k, ⟨U, hU, J, rfl⟩, ?_⟩
  intro x hxF
  exact mem_iUnion₂.mpr ⟨e ⟨x, hxF⟩,
    Finset.mem_image.mpr ⟨⟨x, hxF⟩, Finset.mem_univ _, rfl⟩, hx _ ⟨x, hxF⟩ rfl⟩

/-- Every block union is open. -/
theorem isOpen_of_mem_block {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n))
    {n : ℕ} {W : Set X} (hW : W ∈ blockFamily 𝒰 n) : IsOpen W := by
  obtain ⟨U, hU, F, rfl⟩ := hW
  exact isOpen_iUnion (fun k ↦ isOpen_iUnion (fun _ ↦ (h𝒰 _).isOpen _ (hU k)))

/-- If no block union covers the whole space, the block family is an open omega cover. -/
theorem block_isOmega {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n))
    (n : ℕ) (hn : univ ∉ blockFamily 𝒰 n) : blockFamily 𝒰 n ∈ omegaCovers X := by
  have hc : IsCover (blockFamily 𝒰 n) := by
    refine ⟨?_, ?_, hn⟩
    · obtain ⟨W, hW, _⟩ := block_covers_finite h𝒰 n ∅
      exact ⟨W, hW⟩
    · intro x
      obtain ⟨W, hW, hx⟩ := block_covers_finite h𝒰 n {x}
      exact ⟨W, hW, hx (Finset.mem_singleton_self x)⟩
  exact ⟨⟨hc, fun _ h ↦ isOpen_of_mem_block h𝒰 h⟩,
    ⟨hc, block_covers_finite h𝒰 n⟩⟩

/-- Choice functions on all blocks combine into one choice function on the original sequence. -/
theorem exists_selection_of_blocks {𝒰 : ℕ → Set (Set X)}
    (h𝒰 : ∀ n, IsOpenCover (𝒰 n)) (U : ℕ → ℕ → Set X)
    (hU : ∀ n k, U n k ∈ 𝒰 (Nat.pair n k))
    (hc : ∀ x, ∃ n k, x ∈ U n k) :
    ∃ V : ℕ → Set X, (∀ n, V n ∈ 𝒰 n) ∧ range V ∈ openCovers X := by
  let V : ℕ → Set X := fun m ↦ U (Nat.unpair m).1 (Nat.unpair m).2
  have hV : ∀ m, V m ∈ 𝒰 m := by
    intro m
    simpa only [Nat.pair_unpair] using hU (Nat.unpair m).1 (Nat.unpair m).2
  refine ⟨V, hV, isOpenCover_range_selection h𝒰 hV ?_⟩
  intro x
  obtain ⟨n, k, hx⟩ := hc x
  exact ⟨Nat.pair n k, by simpa only [V, Nat.unpair_pair] using hx⟩

/-- A single block covering the whole space already solves the original selection problem. -/
theorem exists_selection_of_univ_block {𝒰 : ℕ → Set (Set X)}
    (h𝒰 : ∀ n, IsOpenCover (𝒰 n)) {n : ℕ} (hn : univ ∈ blockFamily 𝒰 n) :
    ∃ V : ℕ → Set X, (∀ n, V n ∈ 𝒰 n) ∧ range V ∈ openCovers X := by
  classical
  obtain ⟨U, hU, F, hc⟩ := hn
  choose D hD using fun m ↦ (h𝒰 m).nonempty
  let W : ℕ → ℕ → Set X := fun i k ↦ if i = n then U k else D (Nat.pair i k)
  apply exists_selection_of_blocks h𝒰 W
  · intro i k
    by_cases hi : i = n
    · simpa [W, hi] using hU k
    · simpa [W, hi] using hD (Nat.pair i k)
  · intro x
    have hx : x ∈ ⋃ k ∈ F, U k := hc ▸ mem_univ x
    obtain ⟨k, _, hxk⟩ := mem_iUnion₂.mp hx
    exact ⟨n, k, by simpa [W] using hxk⟩

end OmegaRothberger

/-- Single omega-to-omega selection implies the Rothberger property. -/
theorem rothberger_of_sOne_omega_omega
    (h : SOne (omegaCovers X) (omegaCovers X)) : Rothberger X := by
  classical
  intro 𝒰 h𝒰
  by_cases hex : ∃ n, univ ∈ OmegaRothberger.blockFamily 𝒰 n
  · obtain ⟨n, hn⟩ := hex
    exact OmegaRothberger.exists_selection_of_univ_block h𝒰 hn
  · have hn : ∀ n, univ ∉ OmegaRothberger.blockFamily 𝒰 n := by simpa using hex
    obtain ⟨W, hW, hc⟩ := h (OmegaRothberger.blockFamily 𝒰)
      (fun n ↦ OmegaRothberger.block_isOmega h𝒰 n (hn n))
    choose U hU F hF using hW
    apply OmegaRothberger.exists_selection_of_blocks h𝒰 U hU
    intro x
    obtain ⟨V, ⟨n, rfl⟩, hx⟩ := hc.1.covers x
    rw [hF n] at hx
    obtain ⟨k, _, hxk⟩ := mem_iUnion₂.mp hx
    exact ⟨n, k, hxk⟩

/-- The Gerlits–Nagy gamma property implies the Rothberger property. -/
theorem GerlitsNagy.rothberger (h : GerlitsNagy X) : Rothberger X :=
  rothberger_of_sOne_omega_omega h.sOne_omega_omega

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_002

end _Consolidated_001

-- Source: TopologyByExample.Theorems.WeightConstructions
section _Consolidated_002

/-!
# Weight bounds from subbases and products

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Finite intersections of a subbasis preserve every infinite cardinal bound. -/
theorem WeightAtMost.of_subbasis {κ : Cardinal} (hκ : ℵ₀ ≤ κ)
    {S : Set (Set X)} (hS : ‹TopologicalSpace X› = generateFrom S) (hc : #S ≤ κ) :
    WeightAtMost X κ := by
  classical
  let B (F : Finset S) : Set X := ⋂ s ∈ F, (s : Set X)
  refine ⟨range B, ?_, ?_⟩
  · refine IsTopologicalBasis.of_isOpen_of_subset ?_ (isTopologicalBasis_of_subbasis hS) ?_
    · rintro _ ⟨F, rfl⟩
      apply isOpen_biInter_finset
      intro s _
      rw [hS]
      exact isOpen_generateFrom_of_mem s.property
    · rintro _ ⟨T, ⟨hTf, hTS⟩, rfl⟩
      let : Fintype T := hTf.fintype
      let f : T → S := fun t ↦ ⟨t.val, hTS t.property⟩
      refine ⟨Finset.univ.image f, ?_⟩
      ext x
      simp only [B, mem_iInter, Finset.mem_image, Finset.mem_univ, true_and,
        forall_exists_index, forall_apply_eq_imp_iff, mem_sInter]
      exact Subtype.forall
  · calc
      #(range B) ≤ #(Finset S) := mk_range_le
      _ ≤ #(List S) := mk_le_of_surjective List.toFinset_surjective
      _ ≤ max ℵ₀ #S := mk_list_le_max _
      _ ≤ κ := max_le hκ hc

/-- A linear order's order topology has weight bounded by its size and aleph zero. -/
theorem WeightAtMost.order [LinearOrder X] [OrderTopology X]
    {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (hc : #X ≤ κ) : WeightAtMost X κ := by
  let S : Set (Set X) := {s | ∃ x, s = Ioi x ∨ s = Iio x}
  apply WeightAtMost.of_subbasis hκ (S := S) OrderTopology.topology_eq_generate_intervals
  have he : S = range (fun x ↦ Ioi x) ∪ range (fun x ↦ Iio x) := by
    ext s
    simp only [S, mem_ofPred_eq, mem_union, mem_range]
    constructor
    · rintro ⟨x, h | h⟩ <;> exact (by first | exact Or.inl ⟨x, h.symm⟩ | exact Or.inr ⟨x, h.symm⟩)
    · rintro (⟨x, rfl⟩ | ⟨x, rfl⟩) <;> exact ⟨x, by simp⟩
  rw [he]
  exact (mk_union_le _ _).trans ((add_le_add (mk_range_le.trans hc) (mk_range_le.trans hc)).trans
    (add_eq_self hκ).le)

/-- A finite product preserves every infinite weight bound. -/
theorem WeightAtMost.prod {κ : Cardinal} (hκ : ℵ₀ ≤ κ)
    (hX : WeightAtMost X κ) (hY : WeightAtMost Y κ) : WeightAtMost (X × Y) κ := by
  obtain ⟨A, hA, hcA⟩ := hX
  obtain ⟨B, hB, hcB⟩ := hY
  exact ⟨image2 (· ×ˢ ·) A B, hA.prod hB,
    mk_image2_le.trans ((mul_le_mul' hcA hcB).trans (mul_eq_self hκ).le)⟩

end TopologyByExample.ClopenPatterns
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.PSets
section _Consolidated_003

/-!
# P-sets and closed maps

A P-set has a neighborhood filter closed under countable intersections.
Closed continuous maps identify the neighborhood filter of a fibre with
the inverse image of the neighborhood filter of its image point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.SpecialPoints

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A P-set is a set whose neighborhoods are closed under countable intersections. -/
def IsPSet (F : Set X) : Prop := CountableInterFilter (𝓝ˢ F)

/-- The fibre of a closed continuous map over a P-point is a P-set. -/
theorem IsPPoint.isPSet_fibre {f : X → Y} (hc : Continuous f) (hf : IsClosedMap f)
    {p : Y} (hp : IsPPoint p) : IsPSet (f ⁻¹' {p}) := by
  let : CountableInterFilter (𝓝 p) := hp
  change CountableInterFilter (𝓝ˢ (f ⁻¹' {p}))
  rw [← hf.comap_nhds_eq hc p]
  infer_instance

/-- A closed continuous surjection sends a P-set fibre to a P-point. -/
theorem IsPSet.isPPoint_image {f : X → Y} (hc : Continuous f) (hf : IsClosedMap f)
    (hs : Function.Surjective f) {p : Y} (hp : IsPSet (f ⁻¹' {p})) : IsPPoint p := by
  let : CountableInterFilter (𝓝ˢ (f ⁻¹' {p})) := hp
  have he : map f (𝓝ˢ (f ⁻¹' {p})) = 𝓝 p := by
    rw [← hf.comap_nhds_eq hc p, map_comap_of_surjective hs]
  change CountableInterFilter (𝓝 p)
  rw [← he]
  infer_instance

/-- A compact P-set avoiding countably many clopens has a clopen neighborhood avoiding all. -/
theorem IsPSet.exists_clopen_avoiding [ZeroDimensionalSpace X] {F : Set X}
    (hp : IsPSet F) (hF : IsCompact F) (A : ℕ → Clopens X)
    (ha : ∀ n, Disjoint F (A n : Set X)) :
    ∃ C : Clopens X, F ⊆ C ∧ Disjoint (C : Set X) (⋃ n, (A n : Set X)) := by
  let : CountableInterFilter (𝓝ˢ F) := hp
  have hn : (⋂ n, (A n : Set X)ᶜ) ∈ 𝓝ˢ F :=
    countable_iInter_mem.mpr fun n ↦
      (A n).isClopen.compl.isOpen.mem_nhdsSet.mpr (ha n).subset_compl_right
  obtain ⟨O, hO, hFO, hOs⟩ := mem_nhdsSet_iff_exists.mp hn
  obtain ⟨C, hFC, hCO⟩ := ClopenPatterns.exists_clopen_between hF hO hFO
  refine ⟨C, hFC, disjoint_left.mpr ?_⟩
  intro x hx hxu
  obtain ⟨n, hn⟩ := mem_iUnion.mp hxu
  exact (mem_iInter.mp (hOs (hCO hx)) n) hn

end TopologyByExample.SpecialPoints
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.PointedClopenExtension
section _Consolidated_004

/-!
# Extending clopen correspondences while preserving a P-point

A countable signature fibre through a P-point is a neighborhood of that point.
A local modification inside this fibre corrects the distinguished membership
without losing any of the finite-pattern witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable signature fibre through a P-point is a neighborhood. -/
theorem fibre_mem_nhds_of_pPoint [Countable ι] (A : ι → Clopens X) {p : X}
    (hp : SpecialPoints.IsPPoint p) : fibre A (signature A p) ∈ 𝓝 p := by
  let : CountableInterFilter (𝓝 p) := hp
  rw [fibre_eq_iInter]
  exact countable_iInter_mem.mpr fun i ↦ (literal A (i, signature A p i)).isOpen.mem_nhds
    ((mem_literal_iff A p (i, signature A p i)).mpr rfl)

/-- A neighbourhood signature fibre contains a clopen piece leaving another point outside. -/
theorem exists_fibre_piece_of_fibre_mem_nhds [ZeroDimensionalSpace X] [T1Space X]
    [PerfectSpace X] (A : ι → Clopens X) {p : X} (hp : fibre A (signature A p) ∈ 𝓝 p)
    (U : Clopens X) (hpU : p ∈ U) :
    ∃ D : Clopens X, p ∈ D ∧ (D : Set X) ⊆ fibre A (signature A p) ∩ (U : Set X) ∧
      ∃ r, r ∈ fibre A (signature A p) ∩ (U : Set X) ∧ r ∉ D := by
  have hn := Filter.inter_mem hp (U.isOpen.mem_nhds hpU)
  obtain ⟨O, hOs, hO, hpO⟩ := mem_nhds_iff.mp hn
  obtain ⟨r, hrO, hrp⟩ := (infinite_of_mem_nhds p (hO.mem_nhds hpO)).nontrivial.exists_ne p
  obtain ⟨D, hD, hpD, hDs⟩ := exists_isClopen_mem_of_isOpen
    (hO.inter (isClosed_singleton (x := r)).isOpen_compl) ⟨hpO, Ne.symm hrp⟩
  exact ⟨⟨D, hD⟩, hpD, fun _ h ↦ hOs (hDs h).1, r, hOs hrO,
    fun h ↦ (hDs h).2 rfl⟩

/-- A local piece around a P-point can leave a second point of the same signature outside. -/
theorem exists_fibre_piece [Countable ι] [ZeroDimensionalSpace X] [T1Space X]
    [PerfectSpace X] (A : ι → Clopens X) {p : X} (hp : SpecialPoints.IsPPoint p)
    (U : Clopens X) (hpU : p ∈ U) :
    ∃ D : Clopens X, p ∈ D ∧ (D : Set X) ⊆ fibre A (signature A p) ∩ (U : Set X) ∧
      ∃ r, r ∈ fibre A (signature A p) ∩ (U : Set X) ∧ r ∉ D :=
  exists_fibre_piece_of_fibre_mem_nhds A (fibre_mem_nhds_of_pPoint A hp) U hpU

/-- Two new clopens split every existing finite pattern in the same way. -/
def MatchedCut (A : ι → Clopens X) (B : ι → Clopens Y) (U : Clopens X) (V : Clopens Y) : Prop :=
  ∀ s : Finset (ι × Bool),
    ((cell A s ∩ (U : Set X)).Nonempty ↔ (cell B s ∩ (V : Set Y)).Nonempty) ∧
    ((cell A s ∩ (U : Set X)ᶜ).Nonempty ↔ (cell B s ∩ (V : Set Y)ᶜ).Nonempty)

/-- Complementing both new clopens preserves their matching property. -/
theorem MatchedCut.compl {A : ι → Clopens X} {B : ι → Clopens Y}
    {U : Clopens X} {V : Clopens Y} (h : MatchedCut A B U V) :
    MatchedCut A B Uᶜ Vᶜ := by
  intro s
  simpa only [Clopens.coe_compl, compl_compl] using ⟨(h s).2, (h s).1⟩

/-- A matched cut can contain a point whose signature fibre is a neighbourhood. -/
theorem MatchedCut.force_mem_of_fibre_mem_nhds [ZeroDimensionalSpace Y] [T1Space Y]
    [PerfectSpace Y] {A : ι → Clopens X} {B : ι → Clopens Y}
    {U : Clopens X} {V : Clopens Y} (h : MatchedCut A B U V)
    {p : X} {q : Y} (hpq : signature A p = signature B q)
    (hq : fibre B (signature B q) ∈ 𝓝 q) (hpU : p ∈ U) :
    ∃ W : Clopens Y, MatchedCut A B U W ∧ q ∈ W := by
  classical
  by_cases hqV : q ∈ V
  · exact ⟨V, h, hqV⟩
  obtain ⟨D, hqD, hDs, r, hr, hrD⟩ := exists_fibre_piece_of_fibre_mem_nhds B hq Vᶜ hqV
  refine ⟨V ⊔ D, ?_, Or.inr hqD⟩
  intro s
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro hs
    obtain ⟨y, hy, hyV⟩ := (h s).1.mp hs
    exact ⟨y, hy, Or.inl hyV⟩
  · rintro ⟨y, hy, hyV | hyD⟩
    · exact (h s).1.mpr ⟨y, hy, hyV⟩
    · have hsig : signature B y = signature A p := (hDs hyD).1.trans hpq.symm
      exact ⟨p, (mem_cell_of_signature_eq hsig s).mp hy, hpU⟩
  · intro hs
    obtain ⟨y, hy, hyV⟩ := (h s).2.mp hs
    by_cases hyD : y ∈ D
    · have hsig : signature B r = signature B y := hr.1.trans (hDs hyD).1.symm
      exact ⟨r, (mem_cell_of_signature_eq hsig s).mpr hy,
        fun hmem ↦ hmem.elim hr.2 hrD⟩
    · exact ⟨y, hy, fun hmem ↦ hmem.elim hyV hyD⟩
  · rintro ⟨y, hy, hyn⟩
    exact (h s).2.mpr ⟨y, hy, fun hV ↦ hyn (Or.inl hV)⟩

/-- A matched cut can be adjusted to contain the target P-point
when it contains the source point. -/
theorem MatchedCut.force_mem [Countable ι] [ZeroDimensionalSpace Y] [T1Space Y]
    [PerfectSpace Y] {A : ι → Clopens X} {B : ι → Clopens Y}
    {U : Clopens X} {V : Clopens Y} (h : MatchedCut A B U V)
    {p : X} {q : Y} (hpq : signature A p = signature B q)
    (hq : SpecialPoints.IsPPoint q) (hpU : p ∈ U) :
    ∃ W : Clopens Y, MatchedCut A B U W ∧ q ∈ W :=
  h.force_mem_of_fibre_mem_nhds hpq (fibre_mem_nhds_of_pPoint B hq) hpU

/-- The countable matching step can preserve the membership pattern of a chosen P-point. -/
theorem exists_matching_clopen_pointed [CompactSpace Y] [ZeroDimensionalSpace Y]
    [T1Space Y] [PerfectSpace Y] [Countable ι]
    (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    {p : X} {q : Y} (hpq : signature A p = signature B q)
    (hq : SpecialPoints.IsPPoint q) (U : Clopens X) :
    ∃ V : Clopens Y, MatchedCut A B U V ∧ (p ∈ U ↔ q ∈ V) := by
  classical
  obtain ⟨V, hV⟩ := exists_matching_clopen hS hG h U
  by_cases hpU : p ∈ U
  · obtain ⟨W, hW, hqW⟩ := MatchedCut.force_mem hV hpq hq hpU
    exact ⟨W, hW, iff_of_true hpU hqW⟩
  · obtain ⟨W, hW, hqW⟩ := MatchedCut.force_mem (MatchedCut.compl hV) hpq hq hpU
    refine ⟨Wᶜ, ?_, iff_of_false hpU ?_⟩
    · simpa only [compl_compl] using hW.compl
    · exact fun h ↦ h hqW

end TopologyByExample.ClopenPatterns
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.MADPartition
section _Consolidated_005

/-!
# A partition into two positive sets

Choose countably many distinct members of an infinite almost-disjoint family,
remove earlier members to make them disjoint, and divide each remainder into
two infinite pieces. The union of one piece from each remainder and its
complement are both positive for the original family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- Every infinite almost-disjoint family admits two complementary positive sets. -/
theorem exists_positive_compl {𝒜 : Set (Set ℕ)}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) (hInf : 𝒜.Infinite) :
    ∃ S : Set ℕ, Positive 𝒜 S ∧ Positive 𝒜 Sᶜ := by
  classical
  let e : ℕ ↪ 𝒜 := hInf.natEmbedding
  let A : ℕ → Set ℕ := fun n ↦ (e n).val
  have hA (n : ℕ) : A n ∈ 𝒜 := (e n).property
  have hi : Function.Injective A := Subtype.val_injective.comp e.injective
  let F : ℕ → Set (Set ℕ) := fun n ↦ A '' Iio n
  let B : ℕ → Set ℕ := fun n ↦ A n \ ⋃₀ F n
  have hBinf (n : ℕ) : (B n).Infinite := by
    have hF : (F n).Finite := (finite_Iio n).image A
    have hFA : F n ⊆ 𝒜 := by
      rintro C ⟨k, _, rfl⟩
      exact hA k
    have hn : A n ∉ F n := by
      rintro ⟨k, hk, heq⟩
      exact (Nat.ne_of_lt hk) (hi heq)
    have hsmall := finite_inter_sUnion h𝒜 hF hFA (hA n) hn
    apply ((h𝒜.infinite_members _ (hA n)).sdiff hsmall).mono
    rintro x ⟨hx, hnot⟩
    exact ⟨hx, fun h ↦ hnot ⟨hx, h⟩⟩
  have hd : Pairwise (fun m n ↦ Disjoint (B m) (B n)) := by
    intro m n hmn
    apply disjoint_left.mpr
    rintro x hxm hxn
    rcases lt_or_gt_of_ne hmn with h | h
    · exact hxn.2 (mem_sUnion.mpr ⟨A m, mem_image_of_mem _ h, hxm.1⟩)
    · exact hxm.2 (mem_sUnion.mpr ⟨A n, mem_image_of_mem _ h, hxn.1⟩)
  choose D hD hDinf hDcomp using fun n ↦ exists_infinite_subset_infinite_sdiff (hBinf n)
  let S : Set ℕ := ⋃ n, D n
  have hS (n : ℕ) : (A n ∩ S).Infinite :=
    (hDinf n).mono (fun x hx ↦ ⟨(hD n hx).1, mem_iUnion.mpr ⟨n, hx⟩⟩)
  have hSc (n : ℕ) : (A n ∩ Sᶜ).Infinite := by
    apply (hDcomp n).mono
    rintro x ⟨hxB, hxD⟩
    refine ⟨hxB.1, ?_⟩
    intro hxS
    obtain ⟨k, hxk⟩ := mem_iUnion.mp hxS
    by_cases hkn : k = n
    · exact hxD (hkn ▸ hxk)
    · exact disjoint_left.mp (hd hkn) (hD k hxk) hxB
  have hr := infinite_range_of_injective hi
  refine ⟨S, hr.mono ?_, hr.mono ?_⟩
  · rintro C ⟨n, rfl⟩
    exact ⟨hA n, hS n⟩
  · rintro C ⟨n, rfl⟩
    exact ⟨hA n, hSc n⟩

end TopologyByExample.MADSlicing
end
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.OKUltrafilters
section _Consolidated_006

/-!
# `TopologyByExample.Theorems.OKUltrafilters`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.LinkedRowFilter
section _Consolidated_001

/-!
# A linked matrix compatible with a non-P-point filter

The ground set consists of rows of finite-function nodes. Restricting row indices
to the node level makes excess intersections globally finite, while every
admissible finite pattern is infinite in every row. The iterated cofinite filter
contains row tails and excludes every set finite in each row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.LinkedMatrix

/-- Countably many rows of finite-function nodes. -/
abbrev Ground := ℕ × Node

/-- The lifted entry is supported only on rows below the node level. -/
def rowEntry (x y : Index) (n : ℕ) : Set Ground :=
  {z | z.1 ≤ z.2.1 ∧ z.2 ∈ entry x y n}

/-- Lifted matrix entries increase with their linking degree. -/
theorem rowEntry_mono (x y : Index) {n m : ℕ} (h : n ≤ m) :
    rowEntry x y n ⊆ rowEntry x y m :=
  fun _ hz ↦ ⟨hz.1, entry_mono x y h hz.2⟩

/-- Each finite collection of nodes permits only finitely many bounded row indices. -/
theorem finite_rows_over {s : Set Node} (hs : s.Finite) :
    {z : Ground | z.2 ∈ s ∧ z.1 ≤ z.2.1}.Finite := by
  apply (hs.biUnion fun z _ ↦ (finite_Iic z.1).image (fun r ↦ (r, z))).subset
  rintro ⟨r, z⟩ ⟨hz, hr⟩
  exact mem_biUnion hz (mem_image_of_mem _ hr)

/-- Excess intersections remain finite after the row lift. -/
theorem row_finite_excess_intersection (y : Index) (n : ℕ) (E : Finset Index)
    (hE : E.card = n + 1) : (⋂ x ∈ E, rowEntry x y n).Finite := by
  apply (finite_rows_over (finite_excess_intersection y n E hE)).subset
  intro z hz
  obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < E.card by omega)
  exact ⟨mem_iInter₂.mpr fun a ha ↦ (mem_iInter₂.mp hz a ha).2,
    (mem_iInter₂.mp hz x hx).1⟩

/-- Every admissible finite pattern is infinite in each row. -/
theorem row_pattern_infinite (r : ℕ) (C : Finset Index) (R : Index → Finset Index)
    (n : Index → ℕ) (hRn : ∀ y ∈ C, (R y).card ≤ n y) :
    {z : Node | ∀ y ∈ C, ∀ x ∈ R y, (r, z) ∈ rowEntry x y (n y)}.Infinite := by
  obtain ⟨K, hK⟩ := realizes_finite_pattern C R n hRn
  let f (k : ℕ) : Node := (hK (k + max K r) (by omega)).choose
  have hf (k : ℕ) := (hK (k + max K r) (by omega)).choose_spec
  have hinj : Function.Injective f := by
    intro i j hij
    have he := congrArg Sigma.fst hij
    change (f i).1 = (f j).1 at he
    rw [(hf i).1, (hf j).1] at he
    omega
  apply (infinite_range_of_injective hinj).mono
  rintro z ⟨k, rfl⟩ y hy x hx
  exact ⟨by rw [(hf k).1]; omega, (hf k).2 y hy x hx⟩

/-- The iterated cofinite filter: almost every row has a cofinite section. -/
def rowFilter : Filter Ground :=
  (cofinite : Filter ℕ).bind fun r ↦ map (Prod.mk r) (cofinite : Filter Node)

/-- Membership in the initial filter is the iterated cofinite condition. -/
theorem mem_rowFilter {s : Set Ground} :
    s ∈ rowFilter ↔ ∀ᶠ r in cofinite, (Prod.mk r ⁻¹' s)ᶜ.Finite := Iff.rfl

/-- The initial filter contains all cofinite sets. -/
theorem rowFilter_le_cofinite : rowFilter ≤ cofinite := by
  intro s hs
  apply mem_rowFilter.mpr
  exact Eventually.of_forall fun r ↦ (mem_cofinite.mp hs).preimage
    (fun _ _ _ _ h ↦ Prod.mk.inj h |>.2)

/-- Every final segment of rows belongs to the initial filter. -/
theorem row_tail_mem (N : ℕ) : {z : Ground | N ≤ z.1} ∈ rowFilter := by
  apply mem_rowFilter.mpr
  filter_upwards [(finite_Iio N).compl_mem_cofinite] with r hr
  have hNr : N ≤ r := by simpa using hr
  simp [hNr]

/-- A set finite in every row has its complement in the initial filter. -/
theorem row_finite_compl_mem {s : Set Ground}
    (hs : ∀ r, (Prod.mk r ⁻¹' s).Finite) : sᶜ ∈ rowFilter := by
  apply mem_rowFilter.mpr
  exact Eventually.of_forall fun r ↦ by simpa using hs r

/-- Every admissible pattern meets every initial-filter member infinitely often. -/
theorem rowFilter_independent {s : Set Ground} (hs : s ∈ rowFilter)
    (C : Finset Index) (R : Index → Finset Index) (n : Index → ℕ)
    (hRn : ∀ y ∈ C, (R y).card ≤ n y) :
    (s ∩ {z | ∀ y ∈ C, ∀ x ∈ R y, z ∈ rowEntry x y (n y)}).Infinite := by
  obtain ⟨r, hr⟩ := (mem_rowFilter.mp hs).exists
  have hi := (row_pattern_infinite r C R n hRn).sdiff hr
  apply (hi.image (f := Prod.mk r) (fun _ _ _ _ h ↦ Prod.mk.inj h |>.2)).mono
  rintro z ⟨a, ⟨ha, hsa⟩, rfl⟩
  exact ⟨by simpa using hsa, ha⟩

/-- A pseudointersection of all row tails is excluded by the initial filter. -/
theorem pseudointersection_row_tails_compl_mem {s : Set Ground}
    (hs : ∀ N, (s \ {z | N ≤ z.1}).Finite) : sᶜ ∈ rowFilter := by
  apply row_finite_compl_mem
  intro r
  apply ((hs (r + 1)).preimage (f := Prod.mk r)
    (fun _ _ _ _ h ↦ Prod.mk.inj h |>.2)).subset
  intro z hz
  exact ⟨hz, by simp⟩

end TopologyByExample.LinkedMatrix

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.OKUltrafilters
section _Consolidated_002

/-!
# A ZFC OK ultrafilter without countable pseudointersections

The continuum-length construction is applied to every countable sequence of
subsets of the countable ground set. Its initial row filter forces the resulting
ultrafilter to have a decreasing sequence with no pseudointersection in the
ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Cardinal
namespace TopologyByExample.LinkedFilters

variable {ι α : Type}

/-- The combinatorial OK property for an ultrafilter. -/
def IsOKUltrafilter (ι : Type) (u : Ultrafilter α) : Prop :=
  ∀ U : ℕ → Set α, (∀ n, U n ∈ u) → ∃ V : ι → Set α,
    (∀ x, V x ∈ u) ∧ ∀ E : Finset ι, E.Nonempty →
      (finiteIntersection V E \ U E.card).Finite

/-- There are at most continuum many sequences of subsets of a countable set. -/
theorem sequences_cardinal_le [Countable α] : #(ℕ → Set α) ≤ 𝔠 := by
  let f (U : ℕ → Set α) : Set (ℕ × α) := {z | z.2 ∈ U z.1}
  have hf : Function.Injective f := by
    intro U V h
    funext n
    ext x
    exact iff_of_eq (congrArg (fun s : Set (ℕ × α) ↦ (n, x) ∈ s) h)
  calc
    #(ℕ → Set α) ≤ #(Set (ℕ × α)) := mk_le_of_injective hf
    _ = 2 ^ #(ℕ × α) := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left (by norm_num) mk_le_aleph0
    _ = 𝔠 := two_power_aleph0

/-- Every sequence of subsets can be scheduled at a continuum-indexed stage. -/
theorem exists_sequence_schedule [Countable α] :
    ∃ e : Stage → ℕ → Set α, Function.Surjective e := by
  have h : #(ℕ → Set α) ≤ #Stage := by
    simpa only [BernsteinRecursion.cardinal_index] using (sequences_cardinal_le (α := α))
  obtain ⟨e⟩ := h
  exact ⟨Function.invFun e, Function.invFun_surjective e.injective⟩

/-- An initially independent continuum-sized linked matrix produces an OK ultrafilter. -/
theorem exists_ok_ultrafilter [Countable α] (A : ι → ι → ℕ → Set α)
    (hmono : ∀ x y, Monotone (A x y))
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    (F : Filter α) (hF : Independent A F univ) (hι : #ι = 𝔠) :
    ∃ u : Ultrafilter α, (u : Filter α) ≤ F ∧ IsOKUltrafilter ι u := by
  obtain ⟨e, he⟩ := exists_sequence_schedule (α := α)
  let p : Programme ι α := ⟨A, hmono, hfinite, F, hF, hι,
    fun a ↦ decreasingSequence (e a), fun a ↦ decreasingSequence_antitone (e a)⟩
  obtain ⟨u, hu⟩ := exists_ultrafilter_iff.mpr p.result_neBot
  refine ⟨u, hu.trans p.result_le_initial, fun U hU ↦ ?_⟩
  obtain ⟨a, ha⟩ := he U
  have hh : SequenceHandled ι (u : Filter α) (decreasingSequence U) := by
    simpa only [p, ha] using (p.result_handles a).mono hu
  rcases hh with ⟨n, hn⟩ | ⟨V, hV, hVU⟩
  · exact False.elim (compl_notMem (decreasingSequence_mem hU n) hn)
  · refine ⟨V, hV, fun E hE ↦ (hVU E hE).subset ?_⟩
    intro z hz
    exact ⟨hz.1, fun hzU ↦ hz.2 (decreasingSequence_subset U E.card hzU)⟩

end TopologyByExample.LinkedFilters

namespace TopologyByExample.LinkedMatrix
open LinkedFilters

/-- The Boolean sequence indices have cardinality continuum. -/
theorem cardinal_index : #Index = 𝔠 := by simp [Index]

/-- The concrete row matrix is independent of the initial row filter. -/
theorem row_matrix_independent : Independent rowEntry rowFilter univ := by
  intro p _
  apply frequently_mem_iff_neBot.mp
  apply frequently_iff_forall_eventually_exists_and.mpr
  intro q hq
  obtain ⟨z, hzq, hzp⟩ :=
    (rowFilter_independent hq p.columns p.rows p.degree p.admissible).nonempty
  exact ⟨z, hzp, hzq⟩

/-- A concrete free OK ultrafilter extends the filter excluding row-finite sets. -/
theorem exists_row_ok_ultrafilter : ∃ u : Ultrafilter Ground,
    (u : Filter Ground) ≤ rowFilter ∧ IsOKUltrafilter Index u :=
  exists_ok_ultrafilter rowEntry (fun x y _ _ h ↦ rowEntry_mono x y h)
    row_finite_excess_intersection rowFilter row_matrix_independent cardinal_index

/-- No ultrafilter extending the row filter has a pseudointersection of all row tails. -/
theorem no_row_pseudointersection {u : Ultrafilter Ground}
    (hu : (u : Filter Ground) ≤ rowFilter) :
    ¬∃ H ∈ u, ∀ N : ℕ, (H \ {z : Ground | N ≤ z.1}).Finite := by
  rintro ⟨H, hH, hHN⟩
  exact compl_notMem hH (hu (pseudointersection_row_tails_compl_mem hHN))

end TopologyByExample.LinkedMatrix

end
end _Consolidated_002

end _Consolidated_006
