/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Instances.Irrational
public import TopologyByExample.Spaces.MysiorPlane
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin044

/-!
# `TopologyByExample.Spaces.TinyBundle007`

Antichain bundle of 3 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.MysiorPlaneCovering
section _Consolidated_001

/-!
# Closed sets on the axis of the Mysior plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.MysiorPlane

/-- Every subset of the axis is closed in the plane. -/
theorem isClosed_axis_image (s : Set ℝ) : IsClosed (axis '' s) := by
  rw [← isOpen_compl_iff]
  intro x hx
  refine ⟨1, by norm_num, ?_⟩
  rintro p hp ⟨y, hy, rfl⟩
  have hyx := (axis_mem_basic_iff (by norm_num : (0 : ℝ) < 1)).1 hp
  exact hx ⟨y, hy, congrArg axis hyx⟩

/-- An open neighbourhood of a Euclidean dense set of axis points has closure
containing a residual set of axis coordinates. -/
theorem eventually_axis_mem_closure {s : Set ℝ} (hd : Dense s)
    {G : Set MysiorPlane} (hG : IsOpen G) (hs : axis '' s ⊆ G) :
    ∀ᶠ x in residual ℝ, axis x ∈ closure G := by
  have hopen (q : s) : ∃ δ > 0, basic q δ ⊆ G := hG q (hs ⟨q, q.property, rfl⟩)
  choose δ hδ hsub using hopen
  let D (n : ℕ) : Set ℝ := ⋃ q : s, Ioo (q.val + 1) (q.val + 1 + min (δ q) (1 / (n + 1 : ℝ)))
  have hres (n : ℕ) : D n ∈ residual ℝ := by
    apply residual_of_dense_open (isOpen_iUnion fun _ ↦ isOpen_Ioo)
    apply dense_of_exists_between
    intro a b hab
    obtain ⟨q, hqs, haq, hqb⟩ := hd.exists_between (show a - 1 < b - 1 by linarith)
    let q' : s := ⟨q, hqs⟩
    have hpos : 0 < min (δ q') (1 / (n + 1 : ℝ)) := lt_min (hδ q') (by positivity)
    obtain ⟨z, hz₁, hz₂⟩ := exists_between (lt_min (show q + 1 < b by linarith)
      (show q + 1 < q + 1 + min (δ q') (1 / (n + 1 : ℝ)) by linarith))
    exact ⟨z, mem_iUnion.2 ⟨q', hz₁, lt_of_lt_of_le hz₂ (min_le_right _ _)⟩,
      (show a < q + 1 by linarith).trans hz₁, lt_of_lt_of_le hz₂ (min_le_left _ _)⟩
  filter_upwards [eventually_countable_forall.2 hres] with x hx
  refine (mem_closure_iff_nhds_basis' (hasBasis_axis x)).2 fun ε hε ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨q, hqx⟩ := mem_iUnion.1 (hx n)
  let t := x - (q.val + 1)
  have ht : 0 < t := sub_pos.2 hqx.1
  have htm : t < min (δ q) (1 / (n + 1 : ℝ)) := by
    have := hqx.2
    dsimp [t]
    linarith
  refine ⟨point x t, Or.inl ⟨rfl, ?_⟩, hsub q (Or.inr (Or.inl ⟨?_, ht, ?_⟩))⟩
  · change |t| < ε
    rw [abs_of_pos ht]
    exact (htm.trans_le (min_le_right _ _)).trans hn
  · change x = q.val + 1 + t
    dsimp [t]
    ring
  · exact htm.trans_le (min_le_left _ _)

/-- The rational and irrational parts of the horizontal axis cannot be separated. -/
theorem not_normalSpace : ¬ NormalSpace MysiorPlane := by
  intro hN
  let Q := range ((↑) : ℚ → ℝ)
  have hdisj : axis '' Q ⊆ (axis '' Qᶜ)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    have hyx : y = x := congrArg horizontal he
    exact hy (hyx.symm ▸ hx)
  obtain ⟨G, hG, hQG, hcl⟩ := normal_exists_closure_subset (isClosed_axis_image Q)
    (isClosed_axis_image Qᶜ).isOpen_compl hdisj
  obtain ⟨x, hxc, hxi⟩ := (dense_of_mem_residual
    ((eventually_axis_mem_closure Rat.denseRange_cast hG hQG).and
      eventually_residual_irrational)).nonempty
  exact hcl hxc ⟨x, hxi, rfl⟩

/-- The tails of an enumeration of the rational axis points violate the closed-set condition
for countable paracompactness. -/
theorem not_countablyParacompactSpace : ¬ CountablyParacompactSpace MysiorPlane := by
  intro hcp
  obtain ⟨e, he⟩ := exists_surjective_nat ℚ
  let f (n : ℕ) : ℝ := e n
  let S (n : ℕ) := range ((↑) : ℚ → ℝ) \ f '' Iio n
  let F (n : ℕ) := axis '' S n
  have hFc (n : ℕ) : IsClosed (F n) := isClosed_axis_image _
  have hd (n : ℕ) : Dense (S n) := Rat.denseRange_cast.sdiff_finite ((finite_Iio n).image f)
  have hFa : Antitone F := by
    intro m n hmn
    apply image_mono
    exact fun _ hx ↦ ⟨hx.1, fun hy ↦ hx.2 (image_mono (Iio_subset_Iio hmn) hy)⟩
  have hF : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun p hp ↦ ?_
    obtain ⟨x, ⟨⟨q, rfl⟩, _⟩, rfl⟩ := mem_iInter.1 hp 0
    obtain ⟨k, rfl⟩ := he q
    obtain ⟨y, hy, hyq⟩ := mem_iInter.1 hp (k + 1)
    have heq := congrArg horizontal hyq
    exact hy.2 ⟨k, Nat.lt_succ_self k, (show y = f k from heq).symm⟩
  obtain ⟨G, hG, hFG, _, hcl⟩ := hcp.exists_open_iInter_closure_eq_empty hFc hFa hF
  have hr (n : ℕ) : ∀ᶠ x in residual ℝ, axis x ∈ closure (G n) :=
    eventually_axis_mem_closure (hd n) (hG n) (hFG n)
  obtain ⟨x, hx⟩ := (dense_of_mem_residual (eventually_countable_forall.2 hr)).nonempty
  exact (show axis x ∉ ⋂ n, closure (G n) by rw [hcl]; exact notMem_empty _) (mem_iInter.2 hx)

end TopologyByExample.MysiorPlane
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.PsiSpace
section _Consolidated_002

/-!
# Spaces associated to almost disjoint families

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-- The naturals together with one additional point for each member of a family of subsets. -/
inductive PsiSpace (𝒜 : Set (Set ℕ))
  /-- An isolated natural-number point. -/
  | nat (n : ℕ)
  /-- The point attached to a member of the family. -/
  | point (A : 𝒜)

namespace PsiSpace

variable {𝒜 : Set (Set ℕ)}

/-- Every family space contains the natural point zero. -/
instance nonempty : Nonempty (PsiSpace 𝒜) := ⟨nat 0⟩

/-- Open sets contain a cofinite tail of every family member whose added point they contain. -/
instance : TopologicalSpace (PsiSpace 𝒜) where
  IsOpen U := ∀ A : 𝒜, point A ∈ U → (A.val \ nat ⁻¹' U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hU hV := by
    intro A hA
    simpa only [preimage_inter, sdiff_inter] using (hU A hA.1).union (hV A hA.2)
  isOpen_sUnion S hS := by
    intro A hA
    obtain ⟨U, hUS, hAU⟩ := hA
    apply (hS U hUS A hAU).subset
    intro n hn
    exact ⟨hn.1, fun h => hn.2 ⟨U, hUS, h⟩⟩

/-- The defining criterion for openness. -/
theorem isOpen_iff {U : Set (PsiSpace 𝒜)} :
    IsOpen U ↔ ∀ A : 𝒜, point A ∈ U → (A.val \ nat ⁻¹' U).Finite := Iff.rfl

/-- Natural-number points are isolated. -/
theorem isOpen_singleton_nat (n : ℕ) : IsOpen ({nat n} : Set (PsiSpace 𝒜)) := by
  intro A hA
  simp at hA

/-- A basic neighbourhood of an added point, after omitting finitely many natural points. -/
def basic (A : 𝒜) (F : Finset ℕ) : Set (PsiSpace 𝒜) :=
  {point A} ∪ nat '' (A.val \ (F : Set ℕ))

/-- The added point belongs to each of its basic neighbourhoods. -/
theorem mem_basic (A : 𝒜) (F : Finset ℕ) : point A ∈ basic A F :=
  Or.inl rfl

/-- No other added point belongs to a basic neighbourhood. -/
theorem inr_mem_basic_iff {A B : 𝒜} {F : Finset ℕ} :
    point B ∈ basic A F ↔ B = A := by
  simp [basic]

/-- The natural points in a basic neighbourhood are precisely the specified tail. -/
theorem inl_mem_basic_iff {A : 𝒜} {F : Finset ℕ} {n : ℕ} :
    nat n ∈ basic A F ↔ n ∈ A.val ∧ n ∉ F := by
  simp [basic]

/-- Basic neighbourhoods are open, without any almost-disjointness assumption. -/
theorem isOpen_basic (A : 𝒜) (F : Finset ℕ) : IsOpen (basic A F) := by
  intro B hB
  have hBA := inr_mem_basic_iff.mp hB
  subst B
  apply F.finite_toSet.subset
  intro n hn
  by_contra hnF
  exact hn.2 (inl_mem_basic_iff.mpr ⟨hn.1, hnF⟩)

/-- Every open neighbourhood of an added point contains a basic neighbourhood. -/
theorem exists_basic_subset {A : 𝒜} {U : Set (PsiSpace 𝒜)}
    (hU : IsOpen U) (hA : point A ∈ U) : ∃ F : Finset ℕ, basic A F ⊆ U := by
  classical
  let F := (hU A hA).toFinset
  refine ⟨F, ?_⟩
  intro x hx
  rcases hx with hx | ⟨n, hn, rfl⟩
  · simpa only [mem_singleton_iff.mp hx] using hA
  · by_contra hnu
    exact hn.2 (by simpa [F] using (show n ∈ A.val \ nat ⁻¹' U from ⟨hn.1, hnu⟩))

/-- Every singleton is closed in the family space. -/
instance t1Space : T1Space (PsiSpace 𝒜) := by
  constructor
  intro x
  apply isOpen_compl_iff.mp
  cases x with
  | nat n =>
    intro A hA
    apply (finite_singleton n).subset
    intro m hm
    simpa using not_not.mp hm.2
  | point B =>
    intro A hA
    convert finite_empty (α := ℕ) using 1
    ext n
    simp

/-- If every family member is infinite, the natural-number points are dense. -/
theorem denseRange_nat (h𝒜 : ∀ A ∈ 𝒜, A.Infinite) :
    DenseRange (nat : ℕ → PsiSpace 𝒜) := by
  apply dense_iff_inter_open.mpr
  intro U hU hne
  obtain ⟨x, hx⟩ := hne
  cases x with
  | nat n => exact ⟨nat n, hx, ⟨n, rfl⟩⟩
  | point A =>
    obtain ⟨n, hnA, hn⟩ := (h𝒜 A.val A.property).exists_notMem_finite (hU A hx)
    have hnu : nat n ∈ U := by
      by_contra h
      exact hn ⟨hnA, h⟩
    exact ⟨nat n, hnu, ⟨n, rfl⟩⟩

/-- An infinite-member family space is separable. -/
theorem separableSpace (h𝒜 : ∀ A ∈ 𝒜, A.Infinite) : SeparableSpace (PsiSpace 𝒜) :=
  SeparableSpace.of_denseRange nat (denseRange_nat h𝒜)

/-- Almost-disjoint family members have disjoint basic neighbourhoods. -/
theorem disjoint_basic_of_finite_inter {A B : 𝒜} (hAB : A ≠ B)
    (hfin : (A.val ∩ B.val).Finite) :
    Disjoint (basic A hfin.toFinset) (basic B ∅) := by
  classical
  apply Set.disjoint_left.mpr
  intro x hx hy
  cases x with
  | nat n =>
    have hnA := inl_mem_basic_iff.mp hx
    have hnB := inl_mem_basic_iff.mp hy
    exact hnA.2 (by simpa using (show n ∈ A.val ∩ B.val from ⟨hnA.1, hnB.1⟩))
  | point C =>
    exact hAB ((inr_mem_basic_iff.mp hx).symm.trans (inr_mem_basic_iff.mp hy))

/-- An almost-disjoint family produces a Hausdorff space. -/
theorem t2Space (h𝒜 : 𝒜.Pairwise fun A B => (A ∩ B).Finite) : T2Space (PsiSpace 𝒜) := by
  classical
  constructor
  intro x y hxy
  cases x with
  | nat n =>
    cases y with
    | nat m =>
      exact ⟨{nat n}, {nat m}, isOpen_singleton_nat n, isOpen_singleton_nat m,
        rfl, rfl, disjoint_singleton.mpr hxy⟩
    | point A =>
      refine ⟨{nat n}, basic A {n}, isOpen_singleton_nat n, isOpen_basic A {n},
        rfl, mem_basic A {n}, ?_⟩
      exact disjoint_singleton_left.mpr (by simp [inl_mem_basic_iff])
  | point A =>
    cases y with
    | nat n =>
      refine ⟨basic A {n}, {nat n}, isOpen_basic A {n}, isOpen_singleton_nat n,
        mem_basic A {n}, rfl, ?_⟩
      exact disjoint_singleton_right.mpr (by simp [inl_mem_basic_iff])
    | point B =>
      have hAB : A ≠ B := fun h => hxy (congrArg point h)
      have hfin := h𝒜 A.property B.property (fun h => hAB (Subtype.ext h))
      exact ⟨basic A hfin.toFinset, basic B ∅, isOpen_basic A _, isOpen_basic B _,
        mem_basic A _, mem_basic B _, disjoint_basic_of_finite_inter hAB hfin⟩

/-- A neighbourhood of an added point contains one of its finite-tail basic sets. -/
theorem mem_nhds_point_iff {A : 𝒜} {U : Set (PsiSpace 𝒜)} :
    U ∈ 𝓝 (point A) ↔ ∃ F : Finset ℕ, basic A F ⊆ U := by
  constructor
  · intro hU
    obtain ⟨V, hVU, hV, hAV⟩ := mem_nhds_iff.mp hU
    obtain ⟨F, hF⟩ := exists_basic_subset hV hAV
    exact ⟨F, hF.trans hVU⟩
  · rintro ⟨F, hF⟩
    exact mem_of_superset ((isOpen_basic A F).mem_nhds (mem_basic A F)) hF

/-- The finite-tail sets are a countable neighbourhood basis at an added point. -/
theorem nhds_point_hasBasis (A : 𝒜) :
    (𝓝 (point A)).HasBasis (fun _ : Finset ℕ => True) (basic A) := by
  constructor
  intro U
  simp only [mem_nhds_point_iff, true_and]

/-- Every family space is first countable. -/
instance firstCountableTopology : FirstCountableTopology (PsiSpace 𝒜) where
  nhds_generated_countable x := by
    cases x with
    | nat n =>
      rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (isOpen_singleton_nat n)]
      infer_instance
    | point A => exact (nhds_point_hasBasis A).isCountablyGenerated

/-- The cofinite filter on a tail converges to its attached point. -/
theorem tendsto_nat_cofinite (A : 𝒜) (F : Finset ℕ) :
    Tendsto (fun n : (A.val \ (F : Set ℕ) : Set ℕ) => nat n.val) cofinite (𝓝 (point A)) := by
  classical
  apply tendsto_def.mpr
  intro U hU
  obtain ⟨G, hG⟩ := mem_nhds_point_iff.mp hU
  apply mem_cofinite.mpr
  apply (G.finite_toSet.preimage Subtype.val_injective.injOn).subset
  intro n hn
  by_contra hnG
  exact hn (hG (inl_mem_basic_iff.mpr ⟨n.property.1, hnG⟩))

/-- Every basic neighbourhood of an added point is compact. -/
theorem isCompact_basic (A : 𝒜) (F : Finset ℕ) : IsCompact (basic A F) := by
  have h := (tendsto_nat_cofinite A F).isCompact_insert_range_of_cofinite
  convert h using 1
  ext x
  simp [basic, Set.mem_range, Set.mem_image]

/-- Every family space has a compact neighbourhood at each point. -/
instance weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace (PsiSpace 𝒜) where
  exists_compact_mem_nhds x := by
    cases x with
    | nat n => exact ⟨{nat n}, isCompact_singleton,
        (isOpen_singleton_nat n).mem_nhds rfl⟩
    | point A => exact ⟨basic A ∅, isCompact_basic A ∅,
        (isOpen_basic A ∅).mem_nhds (mem_basic A ∅)⟩

/-- Under almost-disjointness, the compact basic neighbourhoods are clopen. -/
theorem isClopen_basic (h𝒜 : 𝒜.Pairwise fun A B => (A ∩ B).Finite)
    (A : 𝒜) (F : Finset ℕ) : IsClopen (basic A F) := by
  let := t2Space h𝒜
  exact ⟨(isCompact_basic A F).isClosed, isOpen_basic A F⟩

/-- Almost-disjoint family spaces are zero-dimensional. -/
theorem zeroDimensionalSpace (h𝒜 : 𝒜.Pairwise fun A B => (A ∩ B).Finite) :
    ZeroDimensionalSpace (PsiSpace 𝒜) := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro x
  refine ⟨fun U => ⟨fun hU => ?_, ?_⟩⟩
  · cases x with
    | nat n =>
      exact ⟨{nat n}, ⟨⟨isClosed_singleton, isOpen_singleton_nat n⟩, rfl⟩,
        singleton_subset_iff.mpr (mem_of_mem_nhds hU)⟩
    | point A =>
      obtain ⟨F, hF⟩ := mem_nhds_point_iff.mp hU
      exact ⟨basic A F, ⟨isClopen_basic h𝒜 A F, mem_basic A F⟩, hF⟩
  · rintro ⟨V, ⟨hV, hxV⟩, hVU⟩
    exact mem_of_superset (hV.isOpen.mem_nhds hxV) hVU

/-- Every subset of the added-point set is closed. -/
theorem isClosed_image_point (S : Set 𝒜) : IsClosed (point '' S) := by
  apply isOpen_compl_iff.mp
  intro A hA
  convert finite_empty (α := ℕ) using 1
  ext n
  simp

/-- The added points form a closed discrete subspace. -/
theorem isClosedEmbedding_point [TopologicalSpace 𝒜] [DiscreteTopology 𝒜] :
    IsClosedEmbedding (point : 𝒜 → PsiSpace 𝒜) :=
  .of_continuous_injective_isClosedMap continuous_of_discreteTopology
    (fun _ _ h => point.inj h) (fun S _ => isClosed_image_point S)

/-- The subset consisting of all the added points. -/
def addedPoints : Set (PsiSpace 𝒜) := range point

/-- The added-point set is closed. -/
theorem isClosed_addedPoints : IsClosed (addedPoints (𝒜 := 𝒜)) := by
  simpa only [image_univ, addedPoints] using isClosed_image_point (𝒜 := 𝒜) univ

/-- The subspace of added points has the discrete topology. -/
instance discreteTopology_addedPoints : DiscreteTopology (addedPoints (𝒜 := 𝒜)) := by
  let : TopologicalSpace 𝒜 := ⊥
  let : DiscreteTopology 𝒜 := ⟨rfl⟩
  exact isDiscrete_iff_discreteTopology.mp isClosedEmbedding_point.isInducing.isDiscrete_range

/-- Only the natural points lie outside the added-point set. -/
theorem countable_compl_addedPoints : (addedPoints (𝒜 := 𝒜))ᶜ.Countable := by
  have he : (addedPoints (𝒜 := 𝒜))ᶜ = range nat := by
    ext x
    cases x <;> simp [addedPoints]
  rw [he]
  exact countable_range _

/-- Every family space is countably metacompact. -/
instance countablyMetacompactSpace : CountablyMetacompactSpace (PsiSpace 𝒜) :=
  countablyMetacompactSpace_of_closed_discrete_countable_compl isClosed_addedPoints
    (isDiscrete_iff_discreteTopology.mpr inferInstance) countable_compl_addedPoints

/-- Every nonempty subset of a family space has an isolated point. -/
instance scatteredSpace : ScatteredSpace (PsiSpace 𝒜) := by
  refine ⟨fun s hs => eq_empty_iff_forall_notMem.mpr fun z hz => ?_⟩
  have hnat (n : ℕ) (hn : nat n ∈ s) : False := by
    obtain ⟨y, ⟨hy, _⟩, hne⟩ := accPt_iff_nhds.mp (hs _ hn) _
      ((isOpen_singleton_nat n).mem_nhds rfl)
    exact hne hy
  cases z with
  | nat n => exact hnat n hz
  | point A =>
    obtain ⟨y, ⟨hy, hys⟩, hne⟩ := accPt_iff_nhds.mp (hs _ hz) _
      ((isOpen_basic A ∅).mem_nhds (mem_basic A ∅))
    cases y with
    | nat n => exact hnat n hys
    | point B => exact hne (congrArg point (inr_mem_basic_iff.mp hy))

end PsiSpace
end TopologyByExample
end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.DeletedOrdinalSquare
section _Consolidated_003

/-!
# The deleted ordinal square

The square of the closed ordinal interval `[0, ω₁]`, with its top corner
removed, is locally compact and ω-bounded. The bounded-strip argument keeps
the closure of every countable subset away from the missing corner.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample

/-- The square of the closed first uncountable ordinal with the top corner removed. -/
abbrev DeletedOrdinalSquare :=
  ↥({((⊤, ⊤) : WithTop OmegaOne × WithTop OmegaOne)}ᶜ :
    Set (WithTop OmegaOne × WithTop OmegaOne))

namespace DeletedOrdinalSquare

/-- The compact square containing the deleted ordinal square. -/
abbrev Compactification := WithTop OmegaOne × WithTop OmegaOne

/-- The closed first uncountable ordinal is compact. -/
instance : CompactSpace (WithTop OmegaOne) :=
  OmegaOnePlusOne.homeomorphWithTop.compactSpace

/-- A point with a finite first coordinate. -/
def left (a : OmegaOne) (b : WithTop OmegaOne) : DeletedOrdinalSquare :=
  ⟨(a, b), by simp⟩

/-- A point with a finite second coordinate. -/
def right (a : WithTop OmegaOne) (b : OmegaOne) : DeletedOrdinalSquare :=
  ⟨(a, b), by simp⟩

/-- A point on the diagonal below the deleted corner. -/
def diagonal (a : OmegaOne) : DeletedOrdinalSquare := left a a

/-- The inclusion of the strip with finite first coordinate is continuous. -/
theorem continuous_left : Continuous fun p : OmegaOne × WithTop OmegaOne ↦ left p.1 p.2 :=
  ((WithTop.continuous_coe.comp continuous_fst).prodMk continuous_snd).subtype_mk _

/-- The inclusion of the strip with finite second coordinate is continuous. -/
theorem continuous_right : Continuous fun p : WithTop OmegaOne × OmegaOne ↦ right p.1 p.2 :=
  (continuous_fst.prodMk (WithTop.continuous_coe.comp continuous_snd)).subtype_mk _

/-- The diagonal map is continuous. -/
theorem continuous_diagonal : Continuous diagonal :=
  continuous_left.comp (continuous_id.prodMk WithTop.continuous_coe)

/-- The deleted square is inhabited. -/
instance : Nonempty DeletedOrdinalSquare := ⟨diagonal ⊥⟩

/-- The deleted square has distinct points. -/
instance : Nontrivial DeletedOrdinalSquare :=
  ⟨⟨left ⊥ ⊤, right ⊤ ⊥, fun h ↦ WithTop.coe_ne_top
    (congrArg (fun p : DeletedOrdinalSquare ↦ p.val.1) h)⟩⟩

/-- The deleted square is an open subspace of the compact square. -/
theorem isOpen_underlying : IsOpen ({((⊤, ⊤) : Compactification)}ᶜ) :=
  isClosed_singleton.isOpen_compl

/-- The deleted square is locally compact. -/
instance : LocallyCompactSpace DeletedOrdinalSquare := isOpen_underlying.locallyCompactSpace

/-- The union of the two closed strips bounded by a countable ordinal. -/
def strip (a : OmegaOne) : Set Compactification :=
  {p | p.1 ≤ (a : WithTop OmegaOne) ∨ p.2 ≤ (a : WithTop OmegaOne)}

/-- A bounded strip is closed. -/
theorem isClosed_strip (a : OmegaOne) : IsClosed (strip a) :=
  (isClosed_le continuous_fst continuous_const).union
    (isClosed_le continuous_snd continuous_const)

/-- A bounded strip is compact. -/
theorem isCompact_strip (a : OmegaOne) : IsCompact (strip a) := (isClosed_strip a).isCompact

/-- The bounded strips avoid the deleted corner. -/
theorem strip_subset_range (a : OmegaOne) :
    strip a ⊆ range (Subtype.val : DeletedOrdinalSquare → Compactification) := by
  intro p hp
  refine ⟨⟨p, ?_⟩, rfl⟩
  intro he
  subst p
  simp [strip] at hp

/-- Every countable subset is contained in one bounded strip. -/
theorem exists_strip_of_countable {s : Set DeletedOrdinalSquare} (hs : s.Countable) :
    ∃ a : OmegaOne, s ⊆ Subtype.val ⁻¹' strip a := by
  have h₁ : (((↑) : OmegaOne → WithTop OmegaOne) ⁻¹' ((fun p ↦ p.val.1) '' s)).Countable :=
    (hs.image _).preimage WithTop.coe_injective
  have h₂ : (((↑) : OmegaOne → WithTop OmegaOne) ⁻¹' ((fun p ↦ p.val.2) '' s)).Countable :=
    (hs.image _).preimage WithTop.coe_injective
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (h₁.union h₂)
  refine ⟨a, fun p hp ↦ ?_⟩
  rcases p with ⟨⟨x, y⟩, hxy⟩
  induction x using WithTop.recTopCoe with
  | coe x =>
    exact Or.inl (WithTop.coe_le_coe.mpr (ha (Or.inl ⟨_, hp, rfl⟩)))
  | top =>
    induction y using WithTop.recTopCoe with
    | top => exact False.elim (hxy rfl)
    | coe y =>
      exact Or.inr (WithTop.coe_le_coe.mpr (ha (Or.inr ⟨_, hp, rfl⟩)))

/-- Every countable subset has compact closure. -/
theorem omegaBounded (s : Set DeletedOrdinalSquare) (hs : s.Countable) : IsCompact (closure s) := by
  obtain ⟨a, ha⟩ := exists_strip_of_countable hs
  have hK := IsInducing.subtypeVal.isCompact_preimage' (isCompact_strip a) (strip_subset_range a)
  exact hK.of_isClosed_subset isClosed_closure
    (closure_minimal ha ((isClosed_strip a).preimage continuous_subtypeVal))

/-- The deleted ordinal square is countably compact. -/
instance : CountablyCompactSpace DeletedOrdinalSquare :=
  countablyCompactSpace_of_omegaBounded omegaBounded

/-- The deleted ordinal square is pseudocompact. -/
theorem pseudocompactSpace : PseudocompactSpace DeletedOrdinalSquare := inferInstance

/-- The missing corner belongs to the closure of the deleted square. -/
theorem corner_mem_closure :
    (⊤, ⊤) ∈ closure (range (Subtype.val : DeletedOrdinalSquare → Compactification)) := by
  apply mem_closure_of_tendsto
    (WithTop.tendsto_coe_atTop.prodMk_nhds WithTop.tendsto_coe_atTop)
  exact Eventually.of_forall fun a : OmegaOne ↦ ⟨diagonal a, rfl⟩

/-- The deleted ordinal square is not compact. -/
theorem not_compactSpace : ¬CompactSpace DeletedOrdinalSquare := by
  intro h
  have hclosed : IsClosed (range (Subtype.val : DeletedOrdinalSquare → Compactification)) :=
    (isCompact_range continuous_subtypeVal).isClosed
  obtain ⟨p, hp⟩ := hclosed.closure_eq ▸ corner_mem_closure
  exact p.property hp

end DeletedOrdinalSquare
end TopologyByExample
end

end _Consolidated_003
