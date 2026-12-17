/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Metrizable.Urysohn
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.SparseTwin024
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle013

/-!
# `TopologyByExample.Theorems.TinyBundle020`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ScatteredZeroDimensional
section _Consolidated_001

/-!
# Zero-dimensionality of scattered metric spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology Metric TopologicalSpace
namespace TopologyByExample

/-- A uniformly separated set in a metric space is closed. -/
theorem isClosed_of_dist_lower_bound {X : Type*} [MetricSpace X] {s : Set X}
    {δ : ℝ} (hδ : 0 < δ) (hsep : s.Pairwise fun x y ↦ δ ≤ dist x y) : IsClosed s := by
  rw [isClosed_iff_derivedSet_subset]
  intro z hz
  exfalso
  have hz' := accPt_iff_nhds.mp hz
  obtain ⟨y, ⟨hyball, hys⟩, hyz⟩ := hz' (ball z (δ / 3)) (ball_mem_nhds z (by positivity))
  have hpos : 0 < min (δ / 3) (dist y z) := lt_min (by positivity) (dist_pos.mpr hyz)
  obtain ⟨w, ⟨hwball, hws⟩, _⟩ := hz' (ball z _) (ball_mem_nhds z hpos)
  change dist w z < min (δ / 3) (dist y z) at hwball
  have hwy : w ≠ y := by
    intro he
    have := lt_of_lt_of_le hwball (min_le_right _ _)
    simp [he] at this
  have hbound := hsep hws hys hwy
  have hwsmall := lt_of_lt_of_le hwball (min_le_left _ _)
  have htri := dist_triangle w z y
  rw [dist_comm z y] at htri
  change dist y z < δ / 3 at hyball
  linarith

/-- A scattered metric space is covered by countably many sets all of whose subsets are closed. -/
theorem exists_closed_discrete_cover_of_scatteredSpace {X : Type*} [MetricSpace X]
    [ScatteredSpace X] : ∃ D : ℕ → Set X,
      (∀ n, ∀ s ⊆ D n, IsClosed s) ∧ ⋃ n, D n = univ := by
  classical
  obtain ⟨r, hr, ε, hε, hlocal⟩ := exists_wellFounded_metric_neighbourhoods (X := X)
  let D : ℕ → Set X := fun n ↦ {x | 1 / (n + 1 : ℝ) ≤ ε x}
  refine ⟨D, ?_, ?_⟩
  · intro n s hs
    apply isClosed_of_dist_lower_bound (δ := 1 / (n + 1 : ℝ)) (by positivity)
    intro x hx y hy hxy
    by_contra hdist
    have hd : dist x y < 1 / (n + 1 : ℝ) := lt_of_not_ge hdist
    have hxy' : r x y := hlocal y x hxy (lt_of_lt_of_le hd (hs hy))
    have hyx' : r y x := hlocal x y hxy.symm (by
      rw [dist_comm]
      exact lt_of_lt_of_le hd (hs hx))
    exact hr.asymmetric x y hxy' hyx'
  · apply eq_univ_of_forall
    intro x
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (hε x)
    exact mem_iUnion.mpr ⟨n, hn.le⟩

private structure ClosedDisjointPair (X : Type*) [TopologicalSpace X] where
  left : Set X
  right : Set X
  closed_left : IsClosed left
  closed_right : IsClosed right
  disjoint : Disjoint left right

private theorem extend_closed_pair {X : Type*} [TopologicalSpace X] [NormalSpace X]
    (p : ClosedDisjointPair X) (D : Set X) (hD : ∀ s ⊆ D, IsClosed s) :
    ∃ q : ClosedDisjointPair X, p.left ⊆ interior q.left ∧
      p.right ⊆ interior q.right ∧ D ⊆ interior q.left ∪ interior q.right := by
  let L := p.left ∪ (D \ p.right)
  have hL : IsClosed L := p.closed_left.union (hD _ sdiff_subset)
  have hdis : Disjoint L p.right := by
    simp only [L, disjoint_union_left]
    exact ⟨p.disjoint, disjoint_sdiff_left⟩
  obtain ⟨U, V, hU, hV, hLU, hRV, hUV⟩ := normal_separation hL p.closed_right hdis
  obtain ⟨U', hU', hLU', hU'U⟩ := normal_exists_closure_subset hL hU hLU
  obtain ⟨V', hV', hRV', hV'V⟩ := normal_exists_closure_subset p.closed_right hV hRV
  refine ⟨⟨closure U', closure V', isClosed_closure, isClosed_closure,
    hUV.mono hU'U hV'V⟩, ?_, ?_, ?_⟩
  · exact subset_union_left.trans (hLU'.trans hU'.subset_interior_closure)
  · exact hRV'.trans hV'.subset_interior_closure
  · intro x hx
    by_cases hr : x ∈ p.right
    · exact Or.inr (hV'.subset_interior_closure (hRV' hr))
    · exact Or.inl (hU'.subset_interior_closure (hLU' (Or.inr ⟨hx, hr⟩)))

/-- A normal space covered by countably many closed discrete sets separates closed sets
by clopen sets. -/
theorem exists_isClopen_separator_of_closed_discrete_cover {X : Type*}
    [TopologicalSpace X] [NormalSpace X] (D : ℕ → Set X)
    (hD : ∀ n, ∀ s ⊆ D n, IsClosed s) (hcover : ⋃ n, D n = univ)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ Disjoint U B := by
  classical
  choose next hnext using fun (n : ℕ) (p : ClosedDisjointPair X) ↦
    extend_closed_pair p (D n) (hD n)
  let S : ℕ → ClosedDisjointPair X := Nat.rec ⟨A, B, hA, hB, hAB⟩ next
  have hstep (n : ℕ) : (S n).left ⊆ interior (S (n + 1)).left ∧
      (S n).right ⊆ interior (S (n + 1)).right ∧
      D n ⊆ interior (S (n + 1)).left ∪ interior (S (n + 1)).right := hnext n (S n)
  have hmonoL : Monotone (fun n ↦ (S n).left) :=
    monotone_nat_of_le_succ fun n ↦ (hstep n).1.trans interior_subset
  have hmonoR : Monotone (fun n ↦ (S n).right) :=
    monotone_nat_of_le_succ fun n ↦ (hstep n).2.1.trans interior_subset
  let U := ⋃ n, interior (S n).left
  let V := ⋃ n, interior (S n).right
  have hUV : Disjoint U V := by
    apply disjoint_left.mpr
    intro x hxU hxV
    obtain ⟨n, hn⟩ := mem_iUnion.mp hxU
    obtain ⟨m, hm⟩ := mem_iUnion.mp hxV
    exact (S (max n m)).disjoint.le_bot
      ⟨hmonoL (le_max_left _ _) (interior_subset hn),
        hmonoR (le_max_right _ _) (interior_subset hm)⟩
  have hfull : U ∪ V = univ := by
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃ n, D n := hcover.symm ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    rcases (hstep n).2.2 hn with h | h
    · exact Or.inl (mem_iUnion.mpr ⟨n + 1, h⟩)
    · exact Or.inr (mem_iUnion.mpr ⟨n + 1, h⟩)
  have hcomp : Uᶜ = V := by
    ext x
    have hf : x ∈ U ∪ V := hfull.symm ▸ mem_univ x
    exact ⟨fun hx ↦ hf.resolve_left hx, fun hx hxu ↦ hUV.le_bot ⟨hxu, hx⟩⟩
  have hBU : B ⊆ V := fun x hx ↦ mem_iUnion.mpr ⟨1, (hstep 0).2.1 hx⟩
  refine ⟨U, ⟨?_, isOpen_iUnion fun _ ↦ isOpen_interior⟩, ?_, hUV.mono_right hBU⟩
  · rw [← isOpen_compl_iff, hcomp]
    exact isOpen_iUnion fun _ ↦ isOpen_interior
  · exact fun x hx ↦ mem_iUnion.mpr ⟨1, (hstep 0).1 hx⟩

/-- A scattered metrizable space has a basis of clopen sets. -/
theorem zeroDimensionalSpace_of_scatteredSpace_of_metrizableSpace {X : Type*}
    [TopologicalSpace X] [MetrizableSpace X] [ScatteredSpace X] : ZeroDimensionalSpace X := by
  let := metrizableSpaceMetric X
  obtain ⟨D, hD, hcover⟩ := exists_closed_discrete_cover_of_scatteredSpace (X := X)
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
  intro x U hx hU
  obtain ⟨V, hV, hxV, hVU⟩ := exists_isClopen_separator_of_closed_discrete_cover
    D hD hcover isClosed_singleton hU.isClosed_compl
    (by simpa using hx : Disjoint ({x} : Set X) Uᶜ)
  exact ⟨V, hV, hxV (mem_singleton x), fun y hy ↦ by
    by_contra hyU
    exact hVU.le_bot ⟨hy, hyU⟩⟩

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ScottDefinitions
section _Consolidated_002

/-!
# Scott topologies and co-sobriety

These definitions were written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.SpmAndArxivSurveys

universe u

/-- Specialization preorder `x ≤_τ y` in a topological space (`x ∈ closure {y}`). -/
abbrev SpecLe {X : Type u} [TopologicalSpace X] (x y : X) : Prop :=
  x ∈ closure ({y} : Set X)

/-- A poset `P` is a *dcpo* if every nonempty directed subset has a least upper bound. -/
abbrev IsDCPO (P : Type u) [PartialOrder P] : Prop :=
  ∀ D : Set P, D.Nonempty → DirectedOn (· ≤ ·) D → ∃ s : P, IsLUB D s

/-- A subset `U` of a poset `P` is *Scott open*. -/
abbrev IsScottOpen {P : Type u} [PartialOrder P] (U : Set P) : Prop :=
  (∀ x ∈ U, ∀ y : P, x ≤ y → y ∈ U) ∧
  ∀ D : Set P, D.Nonempty → DirectedOn (· ≤ ·) D → ∀ s : P, IsLUB D s → s ∈ U → (D ∩ U).Nonempty

/-- A topology `t` on a poset `P` is its *Scott topology* `ΣP`. -/
abbrev IsScottTopology {P : Type u} [PartialOrder P] (t : TopologicalSpace P) : Prop :=
  ∀ U : Set P, @IsOpen P t U ↔ IsScottOpen U

/-- A `T₀` space `X` is *co-sober* if every `k`-irreducible nonempty compact saturated set is
the upper set `↑x` of a unique point `x ∈ X`. -/
abbrev IsCoSoberSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T0Space X ∧ ∀ K : Set X, K.Nonempty → IsCompact K → IsSaturatedSet K →
    (∀ K₁ K₂ : Set X, K₁.Nonempty → IsCompact K₁ → IsSaturatedSet K₁ →
      K₂.Nonempty → IsCompact K₂ → IsSaturatedSet K₂ → K = K₁ ∪ K₂ → K = K₁ ∨ K = K₂) →
    ∃! x : X, K = {y : X | SpecLe x y}

end TopologyByExample.OpenProblems.SpmAndArxivSurveys
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SparseTwin019
section _Consolidated_003

/-!
# `TopologyByExample.Theorems.SparseTwin019`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ArcSubspaceTools
section _Consolidated_001

/-!
# Arcs in images and open subspaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Metric

namespace TopologyByExample

/-- An injection continuous on an arc-connected subspace has arc-connected image there. -/
theorem injectivelyPathConnectedSpace_image_of_continuousOn {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {s : Set X} {f : X → Y} (hf : ContinuousOn f s)
    (hi : InjOn f s) (hs : InjectivelyPathConnectedSpace s) : InjectivelyPathConnectedSpace (f '' s)
        := by
  let g : s → f '' s := fun x ↦ ⟨f x, mem_image_of_mem _ x.property⟩
  apply injectivelyPathConnectedSpace_of_continuous_bijective (f := g) (hf.domRestrict.subtype_mk _)
  · exact fun x y h ↦ Subtype.ext (hi x.property y.property (congrArg Subtype.val h))
  · rintro ⟨_, x, hx, rfl⟩
    exact ⟨⟨x, hx⟩, rfl⟩

/-- An open chart carries a local basis of arc-connected open sets to its image. -/
theorem LocallyInjectivelyPathConnectedSpace.exists_open_image {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [LocallyInjectivelyPathConnectedSpace X]
    {f : X → Y} (hf : IsOpenEmbedding f) (x : X) {U : Set Y} (hU : IsOpen U) (hx : f x ∈ U) :
    ∃ V : Set Y, IsOpen V ∧ f x ∈ V ∧ V ⊆ U ∧ InjectivelyPathConnectedSpace V := by
  obtain ⟨W, hW, hxW, hWU, hA⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x (f ⁻¹' U)
    (hU.preimage hf.continuous) hx
  exact ⟨f '' W, hf.isOpenMap W hW, mem_image_of_mem _ hxW, image_subset_iff.mpr hWU,
    (Homeomorph.injectivelyPathConnectedSpace_iff (hf.isEmbedding.homeomorphImage W)).mp hA⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.HausdorffPathImage
section _Consolidated_002

/-!
# Hausdorff path images

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample
/-- A Hausdorff continuous image of a compact second-countable space is second countable. -/
theorem secondCountable_of_compact_surjection {A B : Type*}
    [TopologicalSpace A] [TopologicalSpace B] [CompactSpace A]
    [SecondCountableTopology A] [T2Space B] {f : A → B}
    (hf : Continuous f) (hs : Function.Surjective f) : SecondCountableTopology B := by
  classical
  let C := countableBasis A
  have hC := isBasis_countableBasis A
  let D := sUnion '' {s : Set (Set A) | s.Finite ∧ s ⊆ C}
  have hDc : D.Countable := (countable_ofPred_finite_subset (countable_countableBasis A)).image _
  let g : Set A → Set B := fun U ↦ (f '' Uᶜ)ᶜ
  have hbase : IsTopologicalBasis (g '' D) := by
    apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨U, ⟨s, ⟨hfin, hsub⟩, rfl⟩, rfl⟩
      exact (hf.isClosedMap _
        (isOpen_sUnion (fun V hV ↦ hC.isOpen (hsub hV))).isClosed_compl).isOpen_compl
    · intro y V hy hV
      let E := {U ∈ C | U ⊆ f ⁻¹' V}
      have hcover : f ⁻¹' {y} ⊆ ⋃ U ∈ E, U := by
        intro x hx
        have hxV : x ∈ f ⁻¹' V := by
          have he : f x = y := hx
          simpa [he] using hy
        obtain ⟨U, hUC, hxU, hUV⟩ := hC.mem_nhds_iff.mp ((hV.preimage hf).mem_nhds hxV)
        exact mem_iUnion₂.mpr ⟨U, ⟨hUC, hUV⟩, hxU⟩
      obtain ⟨s, hsE, hsfin, hscov⟩ :=
        (isClosed_singleton.preimage hf).isCompact.elim_finite_subcover_image (b := E) (c := id)
          (fun U hU ↦ hC.isOpen hU.1) hcover
      let U := ⋃₀ s
      have hUD : U ∈ D := ⟨s, ⟨hsfin, fun W hW ↦ (hsE hW).1⟩, rfl⟩
      refine ⟨g U, mem_image_of_mem g hUD, ?_, ?_⟩
      · rintro ⟨x, hx, hxy⟩
        exact hx (by
          simpa only [U, sUnion_eq_biUnion, id_eq] using
            hscov (show x ∈ f ⁻¹' {y} from hxy))
      · intro z hz
        obtain ⟨x, rfl⟩ := hs z
        have hxU : x ∈ U := by
          by_contra hx
          exact hz ⟨x, hx, rfl⟩
        obtain ⟨W, hWs, hxW⟩ := hxU
        exact (hsE hWs).2 hxW
  exact hbase.secondCountableTopology (hDc.image g)

variable {X : Type*} [TopologicalSpace X] [T2Space X] {x y : X}

/-- A path into a Hausdorff space is a quotient map onto its image. -/
theorem Path.isQuotientMap_rangeFactorization (p : Path x y) :
    IsQuotientMap (Set.rangeFactorization p) := by
  exact IsQuotientMap.of_surjective_continuous Set.rangeFactorization_surjective
    (p.continuous.subtype_mk (fun t ↦ mem_range_self t))

/-- The image of a path in a Hausdorff space is locally path connected. -/
theorem Path.locallyPathConnectedSpace_range (p : Path x y) :
    LocallyPathConnectedSpace (Set.range p) := by
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  exact (Path.isQuotientMap_rangeFactorization p).locallyPathConnectedSpace

omit [T2Space X] in
/-- The image of a path is compact. -/
theorem Path.compactSpace_range (p : Path x y) : CompactSpace (Set.range p) :=
  isCompact_iff_compactSpace.mp (isCompact_range p.continuous)

/-- The image of a path in a Hausdorff space is second countable. -/
theorem Path.secondCountableTopology_range (p : Path x y) :
    SecondCountableTopology (Set.range p) :=
  secondCountable_of_compact_surjection
    (p.continuous.subtype_mk (fun t ↦ mem_range_self t)) Set.rangeFactorization_surjective

/-- The image of a path in a Hausdorff space is metrizable. -/
theorem Path.metrizableSpace_range (p : Path x y) : MetrizableSpace (Set.range p) := by
  let := Path.compactSpace_range p
  let := Path.secondCountableTopology_range p
  infer_instance

omit [T2Space X] in
/-- If the image of a path is arc connected, its endpoints can be joined by an arc
in the ambient space. -/
theorem Path.arcJoined_of_injectivelyPathConnectedSpace_range (p : Path x y)
    [InjectivelyPathConnectedSpace (Set.range p)] : ArcJoined x y := by
  let a : Set.range p := ⟨x, ⟨0, p.source⟩⟩
  let b : Set.range p := ⟨y, ⟨1, p.target⟩⟩
  exact (show ArcJoined a b from InjectivelyPathConnectedSpace.exists_injective_path a b).map
    continuous_subtypeVal Subtype.val_injective

end TopologyByExample

end
end _Consolidated_002

end _Consolidated_003

-- Source: TopologyByExample.Theorems.BiconnectedWellFiltered
section _Consolidated_004

/-!
# Biconnected spaces are well-filtered

A biconnected space is a connected space that contains no two disjoint connected sets with more
than one point each. Every such space is well-filtered; no separation axiom is assumed.

Suppose a filtered family `𝒦` of compact saturated sets and an open set `U` witness the contrary:
`⋂₀ 𝒦 ⊆ U`, yet no member of `𝒦` lies in `U`. Zorn's lemma gives an irreducible closed set `A`
disjoint from `U` that meets every member of `𝒦`, and `A` is not the closure of one of its points.
Call a set *big* if it contains a nonempty relatively open subset of `A`.

* A set whose complement is not big meets `A` in a dense subset of `A`, which is connected and has
  more than one point. As the space is biconnected, of a set and its complement one is big, and a
  set that is not big contains no connected set with more than one point.
* Hence every big set contains `K ∩ A` for some `K ∈ 𝒦`: otherwise a second application of Zorn's
  lemma gives an irreducible closed set that is not big and meets every member of `𝒦`; it is a
  single point, which then lies in `⋂₀ 𝒦 ⊆ U` and in `A`.
* The complements of the points are big and have an intersection that is not big. Take a family
  `𝒮` of big sets of least cardinality whose intersection `N` is not big, and index it by the
  initial ordinal of its cardinality. By recursion choose `M i ∈ 𝒦` with `M i ∩ A` inside the
  `i`-th member of `𝒮`, outside `N`, and inside `M j ∩ A` for all `j < i`; the intersection of
  the earlier traces is big because there are fewer of them than members of `𝒮`. The traces
  `M i ∩ A` form a decreasing family of nonempty compact sets with empty intersection.
* A decreasing family of nonempty sets indexed by a well-order, with empty intersection, is split
  by some set `E`: both `E` and its complement meet every member
  (`exists_forall_inter_nonempty_and_diff_nonempty`). One of the two is not big, so it lies in a
  closed set that is not big and meets every trace. A third application of Zorn's lemma gives a
  point in every trace, a contradiction.

## Main results

* `exists_forall_inter_nonempty_and_diff_nonempty`: the splitting lemma for well-ordered
  decreasing families.
* `BiconnectedSpace.wellFilteredSpace`: every biconnected space is well-filtered.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample

universe u

/-- A decreasing family of nonempty sets indexed by a well-order, with empty intersection, is
split by some set: the set and its complement both meet every member of the family. -/
theorem exists_forall_inter_nonempty_and_diff_nonempty {ι α : Type*} [LinearOrder ι]
    [WellFoundedLT ι] {T : ι → Set α} (hanti : Antitone T) (hne : ∀ i, (T i).Nonempty)
    (hempty : ∀ x, ∃ i, x ∉ T i) :
    ∃ E : Set α, ∀ i, (T i ∩ E).Nonempty ∧ (T i \ E).Nonempty := by
  -- `ρ x` is the least index whose set omits `x`.
  let ρ : α → ι := fun x ↦ wellFounded_lt.min {i | x ∉ T i} (hempty x)
  have hρ_notMem (x : α) : x ∉ T (ρ x) := wellFounded_lt.min_mem {i | x ∉ T i} (hempty x)
  have hρ_lt {x : α} {i : ι} (hx : x ∈ T i) : i < ρ x := by
    by_contra h
    exact hρ_notMem x (hanti (not_lt.1 h) hx)
  have hρ_mem {x : α} {i : ι} (hi : i < ρ x) : x ∈ T i := by
    by_contra h
    exact wellFounded_lt.not_lt_min {i | x ∉ T i} h hi
  -- `s i` is the least value of `ρ` on `T i`; it is the least value of `ρ` above `i`.
  let s : ι → ι := fun i ↦ wellFounded_lt.min (ρ '' T i) ((hne i).image ρ)
  have hs_mem (i : ι) : ∃ x ∈ T i, ρ x = s i :=
    wellFounded_lt.min_mem (ρ '' T i) ((hne i).image ρ)
  have hs_le {i : ι} {x : α} (hx : x ∈ T i) : s i ≤ ρ x :=
    not_lt.1 (wellFounded_lt.not_lt_min (ρ '' T i) (mem_image_of_mem ρ hx))
  have hs_lt (i : ι) : i < s i := by
    obtain ⟨x, hx, hxs⟩ := hs_mem i
    exact hxs ▸ hρ_lt hx
  have hs_strict {j₁ j₂ : ι} (h₂ : j₂ ∈ range ρ) (hlt : j₁ < j₂) : s j₁ < s j₂ := by
    obtain ⟨y, rfl⟩ := h₂
    exact (hs_le (hρ_mem hlt)).trans_lt (hs_lt _)
  have hs_inj {j₁ j₂ : ι} (h₁ : j₁ ∈ range ρ) (h₂ : j₂ ∈ range ρ) (h : s j₁ = s j₂) :
      j₁ = j₂ := by
    rcases lt_trichotomy j₁ j₂ with hlt | heq | hgt
    · exact absurd h (hs_strict h₂ hlt).ne
    · exact heq
    · exact absurd h (hs_strict h₁ hgt).ne'
  -- A predicate on the indices that `s` flips on the range of `ρ`.
  obtain ⟨P, hP⟩ : ∃ P : ι → Prop, ∀ m, P m ↔ ∀ j, j < m → j ∈ range ρ → s j = m → ¬P j :=
    ⟨wellFounded_lt.fix fun m ih ↦ ∀ j (hj : j < m), j ∈ range ρ → s j = m → ¬ih j hj,
      fun m ↦ by rw [WellFounded.fix_eq]⟩
  have hPs {j : ι} (hj : j ∈ range ρ) : P (s j) ↔ ¬P j := by
    rw [hP (s j)]
    refine ⟨fun h ↦ h j (hs_lt j) hj rfl, fun h j' _ hj' hjj' ↦ ?_⟩
    rwa [hs_inj hj' hj hjj']
  refine ⟨{x | P (ρ x)}, fun i ↦ ?_⟩
  obtain ⟨x, hx, hxs⟩ := hs_mem i
  obtain ⟨x', hx', hxs'⟩ := hs_mem (s i)
  have hx'i : x' ∈ T i := hanti (hs_lt i).le hx'
  have hsi : s i ∈ range ρ := ⟨x, hxs⟩
  by_cases h : P (s i)
  · refine ⟨⟨x, hx, ?_⟩, ⟨x', hx'i, ?_⟩⟩
    · rwa [mem_ofPred_eq, hxs]
    · rw [mem_ofPred_eq, hxs']
      exact fun h' ↦ (hPs hsi).1 h' h
  · refine ⟨⟨x', hx'i, ?_⟩, ⟨x, hx, ?_⟩⟩
    · rw [mem_ofPred_eq, hxs']
      exact (hPs hsi).2 h
    · rwa [mem_ofPred_eq, hxs]

variable {X : Type u} [TopologicalSpace X]

/-- Every biconnected space is well-filtered. -/
theorem BiconnectedSpace.wellFilteredSpace [BiconnectedSpace X] : WellFilteredSpace X where
  exists_subset_of_sInter_subset 𝒦 h𝒦ne h𝒦dir h𝒦 U hU hsub := by
    by_contra hcon
    push Not at hcon
    have hmeetU : ∀ K ∈ 𝒦, (K ∩ Uᶜ).Nonempty := fun K hK ↦ by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty] at hempty
      exact hcon K hK (sdiff_eq_empty.1 hempty)
    obtain ⟨A, hAU, hAcl, hAirr, hAmeet⟩ :=
      exists_irreducible_closed_inter_nonempty h𝒦ne h𝒦dir h𝒦 hU.isClosed_compl hmeetU
    -- A point common to all members of `𝒦` cannot lie in `A`.
    have hcommon {c : X} (hcA : c ∈ A) (hc : ∀ K ∈ 𝒦, c ∈ K) : False := hAU hcA (hsub hc)
    -- `A` is not the closure of one of its points.
    have hgen {a : X} (haA : a ∈ A) (hsubA : A ⊆ closure {a}) : False :=
      hcommon haA fun K hK ↦ by
        obtain ⟨y, hyK, hyA⟩ := hAmeet K hK
        exact isSaturated_iff_forall_specLE.1 (h𝒦 K hK).2 y hyK a (hsubA hyA)
    -- A set is big if it contains a nonempty relatively open subset of `A`.
    let Big : Set X → Prop := fun D ↦ ∃ O, IsOpen O ∧ (A ∩ O).Nonempty ∧ A ∩ O ⊆ D
    have big_inter {D D' : Set X} (h : Big D) (h' : Big D') : Big (D ∩ D') := by
      obtain ⟨O, hO, hne, hOD⟩ := h
      obtain ⟨O', hO', hne', hOD'⟩ := h'
      exact ⟨O ∩ O', hO.inter hO', hAirr.2 O O' hO hO' hne hne',
        fun x hx ↦ ⟨hOD ⟨hx.1, hx.2.1⟩, hOD' ⟨hx.1, hx.2.2⟩⟩⟩
    have big_univ : Big univ := ⟨univ, isOpen_univ, by simpa using hAirr.1, subset_univ _⟩
    have big_nonempty {D : Set X} (h : Big D) : D.Nonempty := by
      obtain ⟨O, -, ⟨x, hx⟩, hOD⟩ := h
      exact ⟨x, hOD hx⟩
    have not_big_of_disjoint {D D' : Set X} (h : Big D) (hd : Disjoint D D') : ¬Big D' :=
      fun h' ↦ by
        obtain ⟨x, hx⟩ := big_nonempty (big_inter h h')
        exact Set.disjoint_left.1 hd hx.1 hx.2
    -- If the complement of `D` is not big then `A ∩ D` is dense in `A`.
    have dense_part (D : Set X) (hD : ¬Big Dᶜ) :
        IsPreconnected (A ∩ D) ∧ ¬(A ∩ D).Subsingleton := by
      have hdense (O : Set X) (hO : IsOpen O) (hne : (A ∩ O).Nonempty) : ∃ z ∈ A ∩ O, z ∈ D := by
        by_contra h
        push Not at h
        exact hD ⟨O, hO, hne, h⟩
      refine ⟨IsPreirreducible.isPreconnected ?_, fun hss ↦ ?_⟩
      · rintro u v hu hv ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
        obtain ⟨z, hz, hzD⟩ := hdense (u ∩ v) (hu.inter hv)
          (hAirr.2 u v hu hv ⟨x, hx.1, hxu⟩ ⟨y, hy.1, hyv⟩)
        exact ⟨z, ⟨hz.1, hzD⟩, hz.2⟩
      · obtain ⟨z, hz, hzD⟩ := hdense univ isOpen_univ (by simpa using hAirr.1)
        refine hgen hz.1 fun y hy ↦ mem_closure_iff.2 fun o ho hyo ↦ ?_
        obtain ⟨w, hw, hwD⟩ := hdense o ho ⟨y, hy, hyo⟩
        have hwz : w = z := hss ⟨hw.1, hwD⟩ ⟨hz.1, hzD⟩
        exact ⟨z, hwz ▸ hw.2, rfl⟩
    have big_or (D : Set X) : Big D ∨ Big Dᶜ := by
      by_contra h
      push Not at h
      obtain ⟨hP, hPn⟩ := dense_part D h.2
      obtain ⟨hQ, hQn⟩ := dense_part Dᶜ (by rw [compl_compl]; exact h.1)
      have hd : Disjoint (A ∩ D) (A ∩ Dᶜ) := Set.disjoint_left.2 fun x hx hx' ↦ hx'.2 hx.2
      rcases BiconnectedSpace.subsingleton_or_subsingleton hP hQ hd with h | h
      exacts [hPn h, hQn h]
    have subsingleton_of_not_big {D : Set X} (hD : ¬Big D) (hpre : IsPreconnected D) :
        D.Subsingleton := by
      obtain ⟨hQ, hQn⟩ := dense_part Dᶜ (by rwa [compl_compl])
      have hd : Disjoint D (A ∩ Dᶜ) := Set.disjoint_left.2 fun x hx hx' ↦ hx'.2 hx
      exact (BiconnectedSpace.subsingleton_or_subsingleton hpre hQ hd).resolve_right hQn
    -- An irreducible closed set that is not big cannot meet every member of a family of
    -- subsets of `A` unless the family has a common point.
    have exists_common {ℱ : Set (Set X)} (hℱne : ℱ.Nonempty) (hℱdir : DirectedOn (· ⊇ ·) ℱ)
        (hℱ : ∀ K ∈ ℱ, IsCompact K) {O : Set X} (hO : IsOpen O) (hne : (A ∩ O).Nonempty)
        (hmeet : ∀ K ∈ ℱ, (K ∩ (A ∩ Oᶜ)).Nonempty) : ∃ c ∈ A, ∀ K ∈ ℱ, c ∈ K := by
      obtain ⟨B, hBsub, -, hBirr, hBmeet⟩ := exists_irreducible_closed_inter_nonempty_of_isCompact
        hℱne hℱdir hℱ (hAcl.inter hO.isClosed_compl) hmeet
      have hBnb : ¬Big B := not_big_of_disjoint ⟨O, hO, hne, inter_subset_right⟩
        (Set.disjoint_left.2 fun x hxO hxB ↦ (hBsub hxB).2 hxO)
      have hBss : B.Subsingleton := subsingleton_of_not_big hBnb hBirr.2.isPreconnected
      obtain ⟨c, hc⟩ := hBirr.1
      refine ⟨c, (hBsub hc).1, fun K hK ↦ ?_⟩
      obtain ⟨y, hyK, hyB⟩ := hBmeet K hK
      exact hBss hyB hc ▸ hyK
    -- Every big set contains the trace on `A` of a member of `𝒦`.
    have exists_trace_subset {D : Set X} (h : Big D) : ∃ K ∈ 𝒦, K ∩ A ⊆ D := by
      obtain ⟨O, hO, hne, hOD⟩ := h
      by_contra hno
      push Not at hno
      have hmeet : ∀ K ∈ 𝒦, (K ∩ (A ∩ Oᶜ)).Nonempty := fun K hK ↦ by
        by_contra hempty
        refine hno K hK fun x hx ↦ hOD ⟨hx.2, ?_⟩
        by_contra hxO
        exact hempty ⟨x, hx.1, hx.2, hxO⟩
      obtain ⟨c, hcA, hc⟩ := exists_common h𝒦ne h𝒦dir (fun K hK ↦ (h𝒦 K hK).1) hO hne hmeet
      exact hcommon hcA hc
    have big_trace {K : Set X} (hK : K ∈ 𝒦) : Big (K ∩ A) := by
      refine (big_or (K ∩ A)).resolve_right fun h ↦ ?_
      obtain ⟨K', hK', hsub'⟩ := exists_trace_subset h
      obtain ⟨K'', hK'', h1, h2⟩ := h𝒦dir K hK K' hK'
      obtain ⟨x, hxK, hxA⟩ := hAmeet K'' hK''
      exact hsub' ⟨h2 hxK, hxA⟩ ⟨h1 hxK, hxA⟩
    have big_compl_singleton (a : X) : Big {a}ᶜ := by
      refine (big_or {a}ᶜ).resolve_right fun h ↦ ?_
      rw [compl_compl] at h
      obtain ⟨O, hO, ⟨b, hb⟩, hOa⟩ := h
      obtain rfl : b = a := hOa hb
      refine hgen hb.1 fun y hy ↦ mem_closure_iff.2 fun o ho hyo ↦ ?_
      obtain ⟨z, hz⟩ := hAirr.2 O o hO ho ⟨b, hb⟩ ⟨y, hy, hyo⟩
      have hzb : z = b := hOa ⟨hz.1, hz.2.1⟩
      exact ⟨b, hzb ▸ hz.2.2, rfl⟩
    -- A family of big sets of least cardinality whose intersection is not big.
    let Bad : Set (Set (Set X)) := {𝒮 | (∀ S ∈ 𝒮, Big S) ∧ ¬Big (⋂₀ 𝒮)}
    have hBad : Bad.Nonempty := by
      refine ⟨range fun a : X ↦ ({a}ᶜ : Set X), ?_, fun h ↦ ?_⟩
      · rintro _ ⟨a, rfl⟩
        exact big_compl_singleton a
      · obtain ⟨x, hx⟩ := big_nonempty h
        exact hx _ ⟨x, rfl⟩ rfl
    obtain ⟨𝒮, h𝒮, h𝒮min⟩ : ∃ 𝒮 ∈ Bad, ∀ 𝒮' ∈ Bad, #𝒮 ≤ #𝒮' :=
      ⟨Function.argminOn (fun 𝒮 : Set (Set X) ↦ #𝒮) Bad hBad, Function.argminOn_mem _ _ hBad,
        fun 𝒮' h' ↦ Function.argminOn_le (fun 𝒮 : Set (Set X) ↦ #𝒮) Bad h'⟩
    have hsmall (𝒮' : Set (Set X)) (h' : ∀ S ∈ 𝒮', Big S) (hlt : #𝒮' < #𝒮) : Big (⋂₀ 𝒮') := by
      by_contra hnb
      exact (h𝒮min 𝒮' ⟨h', hnb⟩).not_gt hlt
    have hNnb : ¬Big (⋂₀ 𝒮) := h𝒮.2
    have hNc : Big (⋂₀ 𝒮)ᶜ := (big_or _).resolve_left hNnb
    -- Index the family by the initial ordinal of its cardinality.
    obtain ⟨e⟩ : Nonempty ((#𝒮).ord.ToType ≃ 𝒮) := Cardinal.eq.1 (mk_ord_toType _)
    have hIio (i : (#𝒮).ord.ToType) : #(Iio i) < #𝒮 := by
      have h := mk_Iio_lt i (by simp)
      rwa [mk_ord_toType] at h
    have hι : Nonempty (#𝒮).ord.ToType := by
      by_contra hemp
      rw [not_nonempty_iff] at hemp
      have h𝒮e : 𝒮 = ∅ := eq_empty_of_forall_notMem fun S hS ↦ hemp.false (e.symm ⟨S, hS⟩)
      exact hNnb (by rw [h𝒮e, sInter_empty]; exact big_univ)
    -- The recursion step.
    have key (i : (#𝒮).ord.ToType) (f : ∀ j, j < i → Set X) (hf : ∀ j hj, f j hj ∈ 𝒦) :
        ∃ K, K ∈ 𝒦 ∧ K ∩ A ⊆ (e i : Set X) ∩ (⋂₀ 𝒮)ᶜ ∧ ∀ j hj, K ∩ A ⊆ f j hj := by
      have hfam : Big (⋂₀ range fun j : Iio i ↦ f j j.property ∩ A) := by
        refine hsmall _ ?_ (mk_range_le.trans_lt (hIio i))
        rintro _ ⟨j, rfl⟩
        exact big_trace (hf j j.property)
      obtain ⟨K, hK, hKsub⟩ :=
        exists_trace_subset (big_inter (big_inter (h𝒮.1 _ (e i).property) hNc) hfam)
      exact ⟨K, hK, fun x hx ↦ (hKsub hx).1,
        fun j hj x hx ↦ ((hKsub hx).2 _ ⟨⟨j, hj⟩, rfl⟩).1⟩
    classical
    obtain ⟨M, hMeq⟩ : ∃ M : (#𝒮).ord.ToType → Set X, ∀ i, M i =
        if h : ∃ K, K ∈ 𝒦 ∧ K ∩ A ⊆ (e i : Set X) ∩ (⋂₀ 𝒮)ᶜ ∧ ∀ j, j < i → K ∩ A ⊆ M j
        then h.choose else ∅ := by
      exact ⟨wellFounded_lt.fix fun i f ↦
        if h : ∃ K, K ∈ 𝒦 ∧ K ∩ A ⊆ (e i : Set X) ∩ (⋂₀ 𝒮)ᶜ ∧ ∀ j hj, K ∩ A ⊆ f j hj
        then h.choose else ∅, fun i ↦ WellFounded.fix_eq _ _ i⟩
    have hM (i : (#𝒮).ord.ToType) :
        M i ∈ 𝒦 ∧ M i ∩ A ⊆ (e i : Set X) ∩ (⋂₀ 𝒮)ᶜ ∧ ∀ j, j < i → M i ∩ A ⊆ M j := by
      induction i using WellFoundedLT.induction with
      | ind i ih =>
        have h := key i (fun j _ ↦ M j) fun j hj ↦ (ih j hj).1
        rw [hMeq i, dite_eq_left h]
        exact h.choose_spec
    -- The traces form a decreasing family of nonempty compact sets with empty intersection.
    let T : (#𝒮).ord.ToType → Set X := fun i ↦ M i ∩ A
    have hTanti : Antitone T := fun i j hij x hx ↦ by
      rcases hij.eq_or_lt with rfl | hlt
      · exact hx
      · exact ⟨(hM j).2.2 i hlt hx, hx.2⟩
    have hTne (i : (#𝒮).ord.ToType) : (T i).Nonempty := hAmeet _ (hM i).1
    have hTempty (x : X) : ∃ i, x ∉ T i := by
      by_contra h
      push Not at h
      obtain ⟨i⟩ := hι
      refine ((hM i).2.1 (h i)).2 fun S hS ↦ ?_
      obtain ⟨j, hj⟩ := e.surjective ⟨S, hS⟩
      have hxj : x ∈ (e j : Set X) := ((hM j).2.1 (h j)).1
      rwa [hj] at hxj
    obtain ⟨E, hE⟩ := exists_forall_inter_nonempty_and_diff_nonempty hTanti hTne hTempty
    obtain ⟨E', hE'nb, hE'meet⟩ : ∃ E' : Set X, ¬Big E' ∧ ∀ i, (T i ∩ E').Nonempty := by
      rcases big_or E with h | h
      · exact ⟨Eᶜ, not_big_of_disjoint h disjoint_compl_right, fun i ↦ (hE i).2⟩
      · exact ⟨E, not_big_of_disjoint h disjoint_compl_left, fun i ↦ (hE i).1⟩
    obtain ⟨O, hO, hOne, hOsub⟩ := (big_or E').resolve_left hE'nb
    have hTdir : DirectedOn (· ⊇ ·) (range T) := by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
      exact ⟨T (max i j), ⟨_, rfl⟩, hTanti (le_max_left i j), hTanti (le_max_right i j)⟩
    have hTcomp : ∀ K ∈ range T, IsCompact K := by
      rintro _ ⟨i, rfl⟩
      exact (h𝒦 _ (hM i).1).1.inter_right hAcl
    have hTmeet : ∀ K ∈ range T, (K ∩ (A ∩ Oᶜ)).Nonempty := by
      rintro _ ⟨i, rfl⟩
      obtain ⟨x, hxT, hxE⟩ := hE'meet i
      exact ⟨x, hxT, hxT.2, fun hxO ↦ hOsub ⟨hxT.2, hxO⟩ hxE⟩
    obtain ⟨c, -, hc⟩ := exists_common (range_nonempty T) hTdir hTcomp hO hOne hTmeet
    obtain ⟨i, hi⟩ := hTempty c
    exact hi (hc _ ⟨i, rfl⟩)

end TopologyByExample
end

end _Consolidated_004
