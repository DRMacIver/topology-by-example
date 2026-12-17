/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

import Mathlib.Topology.Separation.DisjointCover
import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.Algebra.Group.Defs
public import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Order.CompletePartialOrder
import Mathlib.Topology.Sets.OpenCover
import Mathlib.Topology.UniformSpace.Uniformizable
import TopologyByExample.Theorems.Consolidated.GeneralLayer014
public import TopologyByExample.OpenProblems.Resolved.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer013

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.GeneralAndOrderedPart02`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: WeakSelections/SeqCompact.lean
section _Consolidated_001

/-!
# Countably compact spaces with a continuous weak selection are sequentially compact

This is van Douwen's theorem (*Mappings from hyperspaces and convergent sequences*, Topology
Appl. 34 (1990), Thm 2), as quoted by Motooka (*Weak selections and countable compactness*,
Topology Proc. 53 (2019), Thm 2.3). Van Douwen's paper was not read; the proof below is a
reconstruction made for this file, for an abstract tournament with the separation property
(`Basic.lean`), and may differ from van Douwen's. The infinite Ramsey theorem for pairs is
`TbeOp3455.exists_strictMono_const`.

* By the infinite Ramsey theorem for pairs, every sequence has a subsequence that is constant,
  strictly increasing or strictly decreasing for the tournament.
* A strictly increasing sequence has at most one cluster point: if `s ≠ t` were cluster points
  with `R s t`, take neighbourhoods `G` of `s` and `H` of `t` with `G` below `H`, a term in `H`
  and a later term in `G`; the later term would be both above and below the earlier one.
* In a countably compact space a sequence with exactly one cluster point converges to it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WeakSelections

variable {X : Type*} [TopologicalSpace X] {R : X → X → Prop}

/-- A strictly increasing sequence for a tournament with the separation property has at most one
cluster point. -/
theorem eq_of_mapClusterPt (hR : IsTourn R) (hS : Sep R) {z : ℕ → X}
    (hz : ∀ i j, i < j → R (z i) (z j) ∧ z i ≠ z j) {s t : X}
    (hs : MapClusterPt s atTop z) (ht : MapClusterPt t atTop z) : s = t := by
  by_contra hne
  wlog hst : R s t generalizing s t
  · exact this ht hs (Ne.symm hne) ((hR.total s t).resolve_left hst)
  obtain ⟨G, hG, H, hH, hGH⟩ := hS s t hst hne
  obtain ⟨n, hn⟩ := (ht.frequently hH).exists
  obtain ⟨m, hmG, hm⟩ := ((hs.frequently hG).and_eventually (eventually_gt_atTop n)).exists
  have h1 := hGH _ hmG _ hn
  exact h1.2 (hR.antisymm _ _ h1.1 (hz n m hm).1)

/-- In a countably compact space, a strictly increasing sequence for a tournament with the
separation property converges. -/
theorem exists_tendsto_of_increasing [CountablyCompactSpace X] (hR : IsTourn R) (hS : Sep R)
    {z : ℕ → X} (hz : ∀ i j, i < j → R (z i) (z j) ∧ z i ≠ z j) :
    ∃ a, Tendsto z atTop (𝓝 a) := by
  have hcc := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt
  obtain ⟨a, -, ha⟩ := hcc z (Eventually.of_forall fun _ => mem_univ _)
  refine ⟨a, ?_⟩
  by_contra hnot
  rw [tendsto_nhds] at hnot
  push Not at hnot
  obtain ⟨W, hWo, haW, hW⟩ := hnot
  have hfr : ∃ᶠ n in atTop, z n ∈ Wᶜ := by
    rw [Filter.Frequently]
    intro h
    exact hW (h.mono fun n hn => not_not.1 hn)
  obtain ⟨φ, hφ, hφW⟩ := extraction_of_frequently_atTop hfr
  obtain ⟨b, -, hb⟩ := hcc (z ∘ φ) (Eventually.of_forall fun _ => mem_univ _)
  have hb' : MapClusterPt b atTop z := hb.of_comp hφ.tendsto_atTop
  have hbW : b ∈ Wᶜ := hWo.isClosed_compl.mem_of_mapClusterPt hb (Eventually.of_forall hφW)
  exact hbW (eq_of_mapClusterPt hR hS hz ha hb' ▸ haW)

/-- **Van Douwen.** A countably compact space carrying a tournament with the separation property
is sequentially compact. -/
theorem seqCompactSpace_of_tourn [CountablyCompactSpace X] (hR : IsTourn R) (hS : Sep R) :
    SeqCompactSpace X := by
  classical
  refine ⟨fun x _ => ?_⟩
  let c : ℕ → ℕ → Bool × Bool := fun i j => (decide (x i = x j), decide (R (x i) (x j)))
  obtain ⟨φ, ⟨b₁, b₂⟩, hφ, hk⟩ := TbeOp3455.exists_strictMono_const c
  suffices h : ∃ a, Tendsto (x ∘ φ) atTop (𝓝 a) by
    obtain ⟨a, ha⟩ := h
    exact ⟨a, mem_univ _, φ, hφ, ha⟩
  have hk' : ∀ i j, i < j → decide (x (φ i) = x (φ j)) = b₁ ∧
      decide (R (x (φ i)) (x (φ j))) = b₂ := fun i j h => Prod.mk.inj (hk i j h)
  cases b₁ with
  | true =>
    refine ⟨x (φ 0), tendsto_atTop_of_eventually_const (i₀ := 1) fun i hi => ?_⟩
    have := (hk' 0 i (by omega)).1
    simp only [decide_eq_true_eq] at this
    exact this.symm
  | false =>
    cases b₂ with
    | true =>
      refine exists_tendsto_of_increasing hR hS fun i j h => ?_
      have := hk' i j h
      simp only [decide_eq_false_iff_not, decide_eq_true_eq] at this
      exact ⟨this.2, this.1⟩
    | false =>
      refine exists_tendsto_of_increasing hR.flip hS.flip fun i j h => ?_
      have := hk' i j h
      simp only [decide_eq_false_iff_not] at this
      exact ⟨((hR.total _ _).resolve_left this.2 : R (x (φ j)) (x (φ i))), this.1⟩

/-- **Van Douwen.** A countably compact Hausdorff space with a continuous weak selection is
sequentially compact. -/
theorem seqCompactSpace_of_hasWeakSelection [T2Space X] [CountablyCompactSpace X]
    (h : TopologyByExample.OpenProblems.HasWeakSelection X) : SeqCompactSpace X := by
  obtain ⟨R, hR, hS⟩ := exists_tourn_sep h
  exact seqCompactSpace_of_tourn hR hS

end TopologyByExample.OpenProblems.Solutions.WeakSelections

end
end _Consolidated_001

-- Source: LSigmaGroup/Group.lean
section _Consolidated_002

/-!
# `LΣ(≤ n)` topological groups have a countable network

A Hausdorff topological group `G` is completely regular. If it is an `LΣ(≤ n)`-space, it has a
`G_δ` point, hence by homogeneity `{1} = ⋂ⱼ Uⱼ` with each `Uⱼ` open. For each `j` choose a closed
symmetric neighbourhood `Vⱼ` of `1` with `Vⱼ * Vⱼ ⊆ Uⱼ`. Since `G` is Lindelöf, countably many
translates of the interiors of the `Vⱼ` cover `G`, and these translates separate points in the
sense needed for a countable network.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.GeneralAndOrdered

namespace TopologyByExample.OpenProblems.Solutions.LSigmaGroup

universe u

/-- A Hausdorff topological group that is an `LΣ(≤ n)`-space has a countable network. -/
theorem exists_countable_network_of_group {G : Type u} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] {n : ℕ} (h : IsLSigmaLeFin G n) :
    ∃ 𝒩 : Set (Set G), 𝒩.Countable ∧ IsNetwork 𝒩 := by
  obtain ⟨M, _, _, Φ, hcover, hΦ, husc⟩ := h
  have : CompletelyRegularSpace G := by
    let _ := IsTopologicalGroup.rightUniformSpace G
    infer_instance
  have hfin : ∀ m, (Φ m).Finite := fun m => (hΦ m).2.1
  obtain ⟨g, hg⟩ := exists_isGδ_singleton hcover hfin (fun m => (hΦ m).2.2) husc
  have h1 : IsGδ ({1} : Set G) := by
    have : ({1} : Set G) = (fun h => g * h) ⁻¹' {g} := by ext; simp
    rw [this]
    exact hg.preimage (continuous_const.mul continuous_id)
  obtain ⟨U, hUo, hU⟩ := h1.eq_iInter_nat
  have h1U : ∀ j, (1 : G) ∈ U j := fun j => mem_iInter.1 (hU ▸ mem_singleton 1) j
  choose V hV hVc hVinv hVU using
    fun j => exists_closed_nhds_one_inv_eq_mul_subset ((hUo j).mem_nhds (h1U j))
  have hcov : ∀ j, ∃ S : Set G, S.Countable ∧
      ⋃ s ∈ S, (fun h => s⁻¹ * h) ⁻¹' interior (V j) = univ := fun j =>
    exists_countable_cover hcover hfin husc _
      (fun _ => isOpen_interior.preimage (continuous_const.mul continuous_id))
      (fun _ => by simpa using mem_interior_iff_mem_nhds.2 (hV j))
  choose S hS hScov using hcov
  refine exists_countable_network hcover hfin husc
    (𝒲 := ⋃ j, (fun s => (fun h => s⁻¹ * h) ⁻¹' interior (V j)) '' S j)
    (countable_iUnion fun j => (hS j).image _) ?_
  intro x y hxy
  have hne : x⁻¹ * y ∉ ({1} : Set G) := by
    simpa [inv_mul_eq_one] using hxy
  rw [hU, mem_iInter, not_forall] at hne
  obtain ⟨j, hj⟩ := hne
  have hx : x ∈ ⋃ s ∈ S j, (fun h => s⁻¹ * h) ⁻¹' interior (V j) := hScov j ▸ mem_univ x
  obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx
  refine ⟨_, mem_iUnion.2 ⟨j, mem_image_of_mem _ hs⟩, hxs, fun hy => hj ?_⟩
  have hcl : closure ((fun h => s⁻¹ * h) ⁻¹' interior (V j)) ⊆ (fun h => s⁻¹ * h) ⁻¹' V j :=
    closure_minimal (preimage_mono interior_subset)
      ((hVc j).preimage (continuous_const.mul continuous_id))
  have hy' : s⁻¹ * y ∈ V j := hcl hy
  have hx' : s⁻¹ * x ∈ V j := interior_subset hxs
  have heq : x⁻¹ * y = (s⁻¹ * x)⁻¹ * (s⁻¹ * y) := by group
  rw [heq]
  refine hVU j (Set.mul_mem_mul ?_ hy')
  rw [← hVinv j, Set.mem_inv, inv_inv]
  exact hx'

end TopologyByExample.OpenProblems.Solutions.LSigmaGroup

end
end _Consolidated_002

-- Source: TbeOp2660.lean
section _Consolidated_003

/-!
# Topological groups of class `LΣ(≤ n)` have a countable network

Every Hausdorff topological group that is an `LΣ(≤ n)`-space for some `n : ℕ` has a countable
network. Such a group is completely regular; it has a point that is a `G_δ` set (proved by
induction on `n`), hence `{1}` is a `G_δ` set; it is Lindelöf; and countably many translates of
small neighbourhoods of `1` separate its points, which together with the upper semicontinuous
map gives a countable network.

Source of the question: O. Okunev, `LΣ(κ)`-spaces, in Open Problems in Topology II (E. Pearl,
ed.), Elsevier 2007, Chapter 6, Problem 4, p. 48. The positive answer is Corollary 7 of
O. Okunev and A. Hernández Rendón, On `LΣ(n)`-spaces: `G_δ`-points and tightness, Topology Appl.
157 (2010) 1491–1494. Their proof finds a `G_δ` point through a decomposition of an `LΣ(≤ n)`-space
into `n` pieces of countable pseudocharacter (their Theorem 3, by induction on `n` using the
intersections of pairs of values). A topological group with a `G_δ` point is submetrizable; being
Lindelöf, it then admits a continuous bijection onto a second-countable space, and a theorem of
Arhangel'skii on Lindelöf `Σ`-spaces gives the countable network.

The proof here is different: the `G_δ` point comes from an induction on the sizes of the traces
of the values on closed `G_δ` sets, using countably many separating continuous functions, and the
countable network comes directly from a countable family of translates that separates points. This
argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.GeneralAndOrdered

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2660

/-- Every Hausdorff topological group of class `LΣ(≤ n)` for some `n : ℕ` has a countable
network. -/
theorem proved : LSigmaFiniteGroupCountableNetwork := by
  intro G _ _ _ _ ⟨n, hn⟩
  exact TopologyByExample.OpenProblems.Solutions.LSigmaGroup.exists_countable_network_of_group hn

end TopologyByExample.OpenProblems.Solutions.TbeOp2660

end
end _Consolidated_003

-- Source: TbeOp3457.lean
section _Consolidated_004

/-!
# If `C_p(X)` is of class `LΣ(≤ n)`, then `X` has a countable network

Let `X` be a Tychonoff space such that `C_p(X)` is an `LΣ(≤ n)`-space for some `n : ℕ`. Under
pointwise addition `C_p(X)` is a Hausdorff topological group (a subgroup of `ℝ ^ X`), so it has a
countable network `𝒩`. For `N ∈ 𝒩` let `P(N)` be the set of points `y` of `X` at which every
function of `N` exceeds `1 / 2`. Given `x` in an open set `U`, take a continuous `φ : X → ℝ` with
`φ x = 1` and `φ = 0` off `U`; a member `N` of `𝒩` with `φ ∈ N` inside the open set of functions
exceeding `1 / 2` at `x` gives `x ∈ P(N) ⊆ U`. So the sets `P(N)` form a countable network of `X`.

Source of the question: O. Okunev, `LΣ(κ)`-spaces, in Open Problems in Topology II (E. Pearl,
ed.), Elsevier 2007, Chapter 6, Problem 5, p. 48. The positive answer is given by Corollary 7 of
O. Okunev and A. Hernández Rendón, On `LΣ(n)`-spaces: `G_δ`-points and tightness, Topology Appl.
157 (2010) 1491–1494, which is stated for topological groups; the paper notes that it answers
both Problems 4 and 5. The passage from `C_p(X)` to `X`, not written out in the paper, is the
standard one given above. Their proof of the group case finds a `G_δ` point through a decomposition
of an `LΣ(≤ n)`-space into `n` pieces of countable pseudocharacter (their Theorem 3, by induction on
`n` using the intersections of pairs of values). A topological group with a `G_δ` point is
submetrizable; being Lindelöf, it then admits a continuous bijection onto a second-countable space,
and a theorem of Arhangel'skii on Lindelöf `Σ`-spaces gives the countable network.

The proof of the group case used here is different: the `G_δ` point comes from an induction on
the sizes of the traces of the values on closed `G_δ` sets, using countably many separating
continuous functions, and the countable network comes directly from a countable family of
translates that separates points. This
argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.GeneralAndOrdered

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3457

/-- If `X` is Tychonoff and `C_p(X)` is of class `LΣ(≤ n)` for some `n : ℕ`, then `X` has a
countable network. -/
theorem proved : LSigmaCpSpaceCountableNetwork := by
  intro X _ _ ⟨n, hn⟩
  let S : AddSubgroup (X → ℝ) :=
    { carrier := {f | Continuous f}
      add_mem' := fun ha hb => ha.add hb
      zero_mem' := continuous_const
      neg_mem' := fun ha => ha.neg }
  have hn' : IsLSigmaLeFin (Multiplicative S) n := hn
  have : T2Space (Multiplicative S) := (inferInstance : T2Space S)
  obtain ⟨𝒩, h𝒩c, h𝒩⟩ :=
    TopologyByExample.OpenProblems.Solutions.LSigmaGroup.exists_countable_network_of_group hn'
  let P : Set (Multiplicative S) → Set X :=
    fun N => {y | ∀ g ∈ N, 1 / 2 < (Multiplicative.toAdd g).val y}
  refine ⟨P '' 𝒩, h𝒩c.image _, ?_⟩
  intro U hU x hxU
  obtain ⟨f, hfc, hfx, hf1⟩ := CompletelyRegularSpace.completely_regular x Uᶜ
    hU.isClosed_compl (not_not.2 hxU)
  let φ : X → ℝ := fun y => 1 - (f y : ℝ)
  have hφc : Continuous φ := continuous_const.sub (continuous_subtypeVal.comp hfc)
  let φS : Multiplicative S := Multiplicative.ofAdd ⟨φ, hφc⟩
  have hO : IsOpen {g : Multiplicative S | 1 / 2 < (Multiplicative.toAdd g).val x} :=
    isOpen_lt continuous_const ((continuous_apply x).comp continuous_subtypeVal)
  obtain ⟨N, hN, hφN, hNO⟩ := h𝒩 _ hO φS (by simp [φS, φ, hfx]; norm_num)
  refine ⟨P N, mem_image_of_mem _ hN, fun g hg => hNO hg, fun y hy => ?_⟩
  by_contra hyU
  have h1 := hy φS hφN
  have h2 : (f y : ℝ) = 1 := by simpa using congrArg Subtype.val (hf1 hyU)
  simp only [φS, φ, toAdd_ofAdd, h2] at h1
  norm_num at h1

end TopologyByExample.OpenProblems.Solutions.TbeOp3457

end
end _Consolidated_004

-- Source: TbeOp2212.lean
section _Consolidated_005

/-!
# TBE-OP-2212: covering dimension of compacta cleavable over a dimension class

We prove `proved : ArhangelskiiCompactCleavableOverCoveringDim`: a compact Hausdorff space
cleavable over a Hausdorff space of covering dimension at most `n` has covering dimension at
most `n`. The stronger `coveringDimLe_of_cleavable_over_class` lets the target depend on the
subset being cleaved, which is cleavability over the class of compacta of dimension at most `n`.

Each finite open cover factors through a separable metric space. Cleaving the inverse image
of a subset splitting its nondegenerate continua yields totally disconnected fiber images.
Their clopen refinements combine with a refinement on the target of the cleaving map.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2212

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] {k : ℕ}
  {U : Fin k → Set X}

private theorem encode_cover (hU : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ (p : X → Fin k → ℝ) (Z : Fin k → Set (Fin k → ℝ)), Continuous p ∧
      (∀ i, IsOpen (Z i)) ∧ (∀ x, ∃ i, p x ∈ Z i) ∧ ∀ i, p ⁻¹' Z i ⊆ U i := by
  obtain ⟨W, _, hw, hcov⟩ := TbeOp1242.normal_finite_shrinking' U hU hc
  choose g hg₀ hg₁ _ using fun i ↦ exists_continuous_zero_one_of_isClosed
    (isClosed_closure (s := W i)) (hU i).isClosed_compl
    (disjoint_left.mpr fun _ hx hn ↦ hn (hw i hx))
  refine ⟨fun x i ↦ g i x, fun i ↦ {v | v i < 1}, continuous_pi fun i ↦ (g i).continuous,
    fun i ↦ isOpen_lt (continuous_apply i) continuous_const, fun x ↦ ?_, fun i x hx ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ▸ mem_univ x)
    exact ⟨i, (hg₀ i (subset_closure hi)).trans_lt zero_lt_one⟩
  · by_contra hn
    exact (hg₁ i hn).not_lt hx

omit [TopologicalSpace X] [CompactSpace X] [T2Space X] in
private theorem fiber_monochromatic {Y M : Type} (p : X → M) (S : Set M)
    (f : X → Y) (hcleave : f ⁻¹' (f '' (p ⁻¹' S)) = p ⁻¹' S) (y : range f) :
    p '' (rangeFactorization f ⁻¹' {y}) ⊆ S ∨ p '' (rangeFactorization f ⁻¹' {y}) ⊆ Sᶜ := by
  classical
  by_cases h : y.val ∈ f '' (p ⁻¹' S)
  · left
    rintro _ ⟨x, hx, rfl⟩
    change rangeFactorization f x = y at hx
    have he : f x = y.val := congrArg Subtype.val hx
    have hxF : f x ∈ f '' (p ⁻¹' S) := he.symm ▸ h
    exact show x ∈ p ⁻¹' S from hcleave ▸ hxF
  · right
    rintro _ ⟨x, hx, rfl⟩ hp
    exact h ⟨x, hp, congrArg Subtype.val (show rangeFactorization f x = y from hx)⟩

omit [T2Space X] in
private theorem partitions_of_totallyDisconnected_image {Y M : Type} [TopologicalSpace Y]
    [T2Space Y] [MetricSpace M] (p : X → M) (hp : Continuous p)
    (Z : Fin k → Set M) (hZ : ∀ i, IsOpen (Z i)) (hZc : ∀ x, ∃ i, p x ∈ Z i)
    (hZU : ∀ i, p ⁻¹' Z i ⊆ U i) (f : X → Y) (hf : Continuous f) (y : Y)
    (ht : TotallyDisconnectedSpace (p '' (f ⁻¹' {y}))) :
    ∃ (m : ℕ) (C : Fin m → Set X), (∀ j, IsClosed (C j) ∧ ∃ i, C j ⊆ U i) ∧
      Pairwise (Disjoint on C) ∧ f ⁻¹' {y} ⊆ ⋃ j, C j := by
  classical
  let F := f ⁻¹' {y}
  have hF : IsClosed F := isClosed_singleton.preimage hf
  let K := p '' F
  let : CompactSpace K := isCompact_iff_compactSpace.mp (hF.isCompact.image hp)
  let : TotallyDisconnectedSpace K := ht
  let q (x : F) : K := ⟨p x.val, ⟨x.val, x.property, rfl⟩⟩
  have hq : Continuous q := (hp.comp continuous_subtypeVal).subtype_mk _
  let V (i : Fin k) : Set K := Subtype.val ⁻¹' Z i
  have hV i : IsOpen (V i) := (hZ i).preimage continuous_subtypeVal
  have hVc : (⋃ i, V i) = univ := by
    apply eq_univ_of_forall
    rintro ⟨_, x, _, rfl⟩
    exact mem_iUnion.mpr (hZc x)
  obtain ⟨m, W, hW, hWc, hdis⟩ :=
    (IsOpenCover.of_sets hV hVc).exists_finite_nonempty_disjoint_clopen_cover
  let C (j : Fin m) : Set X := Subtype.val '' (q ⁻¹' (W j : Set K))
  refine ⟨m, C, fun j ↦ ⟨hF.isClosedMap_subtypeVal _ ((W j).isClosed.preimage hq), ?_⟩,
    fun i j hij ↦ disjoint_left.mpr ?_, ?_⟩
  · obtain ⟨i, hi⟩ := (hW j).2
    exact ⟨i, fun _ ⟨x, hx, he⟩ ↦ he ▸ hZU i (hi hx)⟩
  · rintro _ ⟨x, hx, rfl⟩ ⟨x', hx', he⟩
    have he' : x' = x := Subtype.ext he
    subst x'
    exact disjoint_left.1 (Clopens.coe_disjoint.mpr (hdis hij)) hx hx'
  · intro x hx
    let z : F := ⟨x, hx⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hWc (mem_univ (q z)))
    exact mem_iUnion.mpr ⟨j, z, hj, rfl⟩

/-- The covering dimension bound holds even when the Hausdorff target of dimension at most
`n` may be chosen separately for every subset of the compact Hausdorff domain. -/
theorem coveringDimLe_of_cleavable_over_class (n : ℕ)
    (h : ∀ A : Set X, ∃ (Y : Type) (_ : TopologicalSpace Y) (_ : T2Space Y) (f : X → Y),
      CoveringDimLe n Y ∧ Continuous f ∧ f ⁻¹' (f '' A) = A) : CoveringDimLe n X := by
  apply TbeOp1242.coveringDimLe_of_finite_refinement
  intro k U hU hc
  obtain ⟨p, Z, hp, hZ, hZc, hZU⟩ := encode_cover hU hc
  obtain ⟨S, hS⟩ := exists_splitting_set (Fin k → ℝ)
  obtain ⟨Y, tY, hY, f, hdim, hf, hcleave⟩ := h (p ⁻¹' S)
  have hR : IsCompact (range f) := isCompact_range hf
  let : CompactSpace (range f) := isCompact_iff_compactSpace.mp hR
  apply refine_of_fiber_partitions hf.rangeFactorization
    (TbeOp1242.coveringDimLe_subspace_of_isClosed hdim hR.isClosed) hU
  intro y
  apply partitions_of_totallyDisconnected_image p hp Z hZ hZc hZU
    (rangeFactorization f) hf.rangeFactorization y
  apply totallyDisconnected_of_splitting _ hS (fiber_monochromatic p S f hcleave y)
  exact (isClosed_singleton.preimage hf.rangeFactorization).isCompact.image hp

/-- A compact Hausdorff space cleavable over a Hausdorff space of dimension at most `n`
has covering dimension at most `n`. -/
theorem proved : GeneralAndOrdered.ArhangelskiiCompactCleavableOverCoveringDim := by
  intro n X Y _ _ _ _ _ hd h
  apply coveringDimLe_of_cleavable_over_class n
  intro A
  obtain ⟨f, hf, he⟩ := h A
  exact ⟨Y, inferInstance, inferInstance, f, hd, hf, he⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2212

end
end _Consolidated_005
