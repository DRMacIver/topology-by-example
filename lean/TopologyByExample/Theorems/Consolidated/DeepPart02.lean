/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Theorems.TinyBundle010
import TopologyByExample.Spaces.OmegaOneTimesSuccessor
import TopologyByExample.Theorems.Submetrizable
import Aesop.Main
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.DeepPart02`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Deep1OtherPropsSpaces.lean
section _Consolidated_001

/-!
# Shared ZFC constructions for Other Properties frontier problems

This module collects eight self-contained ZFC topological constructions witnessing twelve
frontier problems from the "Other properties: countability, compactness, separation, and
connectedness" monograph:

1. `AlteredLongStrip` (`TBE-OP-5163`, `TBE-OP-5167`): `LongRay × unitInterval` plus an ideal
   point `infty` whose neighbourhoods exclude the closed cofinal set `{ofOmegaOne β} × {0}`.
   It is Hausdorff, not regular, locally connected, and sequentially (hence countably) compact.
2. `LongConeProduct` (`TBE-OP-5177`, `TBE-OP-5180`): `LongRay × OnePoint (LongRay × Ioc 0 1)`.
   It is completely regular, locally path connected, sequentially compact, and not normal.
3. `OrdinalSquareCorkscrew` (`TBE-OP-5254`): the double Jones construction on
   `DeletedOrdinalSquare`. It is Urysohn (in fact regular Hausdorff), countably compact,
   totally disconnected (in fact scattered), and not totally separated.
4. `LeftRayCard.NormConnSpace` (`TBE-OP-5212`):
   `ContinuumCube × PseudoArc × (ℕ → LeftRayCard bigCard)` for a regular cardinal
   `bigCard > 2 ^ #(ContinuumCube × PseudoArc)`. The projection onto the compact factor is closed,
   making the product normal, connected, not path connected, countably compact, not sequentially
   compact, and not weakly locally compact.
5. `PrueferHalfPlane` (`TBE-OP-5295`): `(ℝ × Ioi 0) ⊕ (ℝ × ℝ)` with slanted half-disk
   neighbourhoods along the boundary. It is completely regular, connected, first countable,
   separable, weakly locally compact, and not `σ`-compact.
6. `BetaHalfLine.Punctured` and `BetaHalfLine.BetaHalfLineProduct` (`TBE-OP-5299`,
   `TBE-OP-5268`): for `remPt ∈ β[0, ∞) \ [0, ∞)`, `Punctured = β[0, ∞) \ {remPt}` is completely
   regular, connected, separable, weakly locally compact, countably compact, and not Lindelöf;
   `Punctured × β[0, ∞)` is in addition not normal via
   `not_normalSpace_prod_of_countablyCompact_dense`.
7. `CubeClosure.CubeClosureProduct` (`TBE-OP-5201`): closing a countable dense subset of
   `ContinuumCube` over `ω₁` steps under sequential cluster points and convex segments yields a
   separable, locally connected, countably compact proper dense subspace `carrier ⊆ ContinuumCube`;
   then `carrier × ContinuumCube` is regular, not normal, locally connected, separable, and
   countably compact.
8. `AlteredContinuumCube.AlteredContinuumProduct` (`TBE-OP-5312`, `TBE-OP-5346`): refining
   `ContinuumCube` by declaring its `Σ`-product closed gives a Urysohn, non-regular, connected,
   separable, countably compact, non-sequentially-compact space; multiplying by `PseudoArc` breaks
   path connectedness.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval Cardinal

namespace TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-! ## General helper lemmas -/

/-- A continuous surjection from a path-preconnected space makes the target path-preconnected. -/
theorem pathPreconnectedSpace_of_surjective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [PathPreconnectedSpace X] {f : X → Y} (hf : Continuous f)
    (hsurj : Surjective f) : PathPreconnectedSpace Y where
  joined y₁ y₂ := by
    obtain ⟨x₁, rfl⟩ := hsurj y₁
    obtain ⟨x₂, rfl⟩ := hsurj y₂
    exact (PathPreconnectedSpace.joined x₁ x₂).map hf

/-- A continuous surjection from a sequentially compact space makes the target sequentially
compact. -/
theorem seqCompactSpace_of_surjective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [SeqCompactSpace X] {f : X → Y} (hf : Continuous f)
    (hsurj : Surjective f) : SeqCompactSpace Y := by
  rw [← isSeqCompact_univ_iff]
  have h := (isSeqCompact_univ (X := X)).image hf.seqContinuous
  simpa only [image_univ, hsurj.range_eq] using h

/-- The product of a countably compact space with a compact space is countably compact. -/
theorem countablyCompactSpace_prod_of_compact_right {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [CountablyCompactSpace X] [CompactSpace Y] :
    CountablyCompactSpace (X × Y) := by
  classical
  refine ⟨isCountablyCompact_iff_countable_open_cover.2 fun U hUo hcov ↦ ?_⟩
  have hcov' : ∀ x : X, ∃ n : ℕ, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
      V ×ˢ (univ : Set Y) ⊆ ⋃ i < n, U i := by
    intro x
    have hK : IsCompact ({x} ×ˢ (univ : Set Y)) := isCompact_singleton.prod isCompact_univ
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo (subset_trans (subset_univ _) hcov)
    let n := (t.sup id) + 1
    have hsub : {x} ×ˢ (univ : Set Y) ⊆ ⋃ i < n, U i := by
      refine ht.trans ?_
      refine iUnion₂_subset fun i hi ↦ subset_iUnion₂_of_subset i ?_ subset_rfl
      exact Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
    have hopen : IsOpen (⋃ i < n, U i) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hUo i
    obtain ⟨V, W, hVo, _, hxV, hW, hVW⟩ := generalized_tube_lemma isCompact_singleton
      isCompact_univ hopen hsub
    refine ⟨n, V, hVo, hxV (mem_singleton x), ?_⟩
    exact (prod_mono Subset.rfl hW).trans hVW
  choose N V hVo hxV hVsub using hcov'
  let W : ℕ → Set X := fun n ↦ ⋃ (x : X) (_ : N x = n), V x
  have hWo : ∀ n, IsOpen (W n) := fun n ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ hVo x
  have hWcov : (univ : Set X) ⊆ ⋃ n, W n := fun x _ ↦
    mem_iUnion.2 ⟨N x, mem_iUnion₂.2 ⟨x, rfl, hxV x⟩⟩
  obtain ⟨t, ht⟩ :=
    (isCountablyCompact_iff_countable_open_cover.1
      (CountablyCompactSpace.isCountablyCompact_univ (E := X))) W hWo hWcov
  let M := t.sup id
  refine ⟨Finset.range M, fun ⟨x, y⟩ _ ↦ ?_⟩
  obtain ⟨n, hn, hxW⟩ := mem_iUnion₂.1 (ht (mem_univ x))
  obtain ⟨x', hx', hxV'⟩ := mem_iUnion₂.1 hxW
  have hxy : (x, y) ∈ ⋃ i < N x', U i := hVsub x' ⟨hxV', mem_univ y⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 hxy
  exact mem_iUnion₂.2 ⟨i, Finset.mem_range.2 (hi.trans_le (hx'.symm ▸ Finset.le_sup (f := id) hn)),
    hxi⟩

/-- The product of a compact space with a countably compact space is countably compact. -/
theorem countablyCompactSpace_prod_of_compact_left {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [CompactSpace X] [CountablyCompactSpace Y] :
    CountablyCompactSpace (X × Y) := by
  have _ : CountablyCompactSpace (Y × X) := countablyCompactSpace_prod_of_compact_right
  refine ⟨?_⟩
  have h := (CountablyCompactSpace.isCountablyCompact_univ (E := Y × X)).image
    (Homeomorph.prodComm (X := Y) (Y := X)).continuous
  have hsurj : (Homeomorph.prodComm (X := Y) (Y := X)) '' univ = univ :=
    image_univ.trans (Homeomorph.prodComm (X := Y) (Y := X)).surjective.range_eq
  rwa [hsurj] at h

private theorem closure_mono_of_le_topology {α : Type*} {t₁ t₂ : TopologicalSpace α} (hle : t₁ ≤ t₂)
    (s : Set α) : @closure α t₁ s ⊆ @closure α t₂ s :=
  @closure_minimal α t₁ _ _ (@subset_closure α t₂ s)
    (by
      have hc : @IsClosed α t₂ (@closure α t₂ s) := @isClosed_closure α t₂ s
      have ho : @IsOpen α t₂ (@closure α t₂ s)ᶜ := (@isOpen_compl_iff α _ t₂).2 hc
      exact (@isOpen_compl_iff α _ t₁).1 (hle _ ho))

/-- A refined topology over a `T25Space` remains a `T25Space`. -/
theorem t25Space_of_le {X : Type*} {t₁ t₂ : TopologicalSpace X} (hle : t₁ ≤ t₂)
    (h : @T25Space X t₂) : @T25Space X t₁ := by
  let _ : TopologicalSpace X := t₁
  refine ⟨fun x y hxy ↦ ?_⟩
  have hdisj := @T25Space.t2_5 X t₂ h x y hxy
  rw [Filter.disjoint_iff] at hdisj ⊢
  obtain ⟨A, hA, B, hB, hAB⟩ := hdisj
  obtain ⟨U, hU, hUA⟩ := (Filter.mem_lift'_sets (@monotone_closure X t₂)).1 hA
  obtain ⟨V, hV, hVB⟩ := (Filter.mem_lift'_sets (@monotone_closure X t₂)).1 hB
  obtain ⟨U₀, hU₀U, hU₀o, hxU₀⟩ := (@mem_nhds_iff X t₂ _ _).1 hU
  obtain ⟨V₀, hV₀V, hV₀o, hyV₀⟩ := (@mem_nhds_iff X t₂ _ _).1 hV
  have hclU : @closure X t₁ U₀ ⊆ @closure X t₂ U :=
    (@closure_mono X t₁ _ _ hU₀U).trans (closure_mono_of_le_topology hle U)
  have hclV : @closure X t₁ V₀ ⊆ @closure X t₂ V :=
    (@closure_mono X t₁ _ _ hV₀V).trans (closure_mono_of_le_topology hle V)
  refine ⟨@closure X t₁ U₀, ?_, @closure X t₁ V₀, ?_, ?_⟩
  · exact Filter.mem_lift' ((hle _ hU₀o).mem_nhds hxU₀)
  · exact Filter.mem_lift' ((hle _ hV₀o).mem_nhds hyV₀)
  · exact hAB.mono (hclU.trans hUA) (hclV.trans hVB)

/-- **Tamano-style non-normality for countably compact proper dense subspaces of compact
Hausdorff spaces**: if `K` is compact Hausdorff and `X ⊆ K` is a proper dense countably compact
subspace, then `X × K` is not normal. -/
theorem not_normalSpace_prod_of_countablyCompact_dense {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {X : Set K} (hXcc : CountablyCompactSpace X)
    (hXdense : Dense X) {p : K} (hp : p ∉ X) : ¬NormalSpace (X × K) := by
  classical
  intro hN
  let Δ : Set (X × K) := {z | z.1.val = z.2}
  let E : Set (X × K) := univ ×ˢ {p}
  have hΔ : IsClosed Δ := isClosed_eq (continuous_subtypeVal.comp continuous_fst) continuous_snd
  have hE : IsClosed E := isClosed_univ.prod isClosed_singleton
  have hdisj : Disjoint Δ E := disjoint_left.2 fun ⟨⟨x, hx⟩, y⟩ h1 h2 ↦
    hp (show p ∈ X from (h1.trans (mem_singleton_iff.1 h2.2)) ▸ hx)
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed hΔ hE hdisj
  let H : X → C(K, ℝ) := fun x ↦ ⟨fun z ↦ f (x, z), f.continuous.comp (continuous_const.prodMk
    continuous_id)⟩
  have hHcont : Continuous H := by
    rw [continuous_iff_continuousAt]
    intro x₀
    rw [ContinuousAt, Metric.tendsto_nhds]
    intro ε hε
    have htube : ∀ z : K, ∃ U : Set X, ∃ V : Set K, IsOpen U ∧ IsOpen V ∧ x₀ ∈ U ∧ z ∈ V ∧
        ∀ x ∈ U, ∀ w ∈ V, |f (x, w) - f (x₀, w)| < ε / 2 := by
      intro z
      have hcont : ContinuousAt f (x₀, z) := f.continuous.continuousAt
      have hev := Metric.tendsto_nhds.1 hcont (ε / 4) (by linarith)
      obtain ⟨U, hUx, V, hVz, hUV⟩ := mem_nhds_prod_iff.1 hev
      obtain ⟨U₀, hU₀U, hU₀o, hx₀U₀⟩ := mem_nhds_iff.1 hUx
      obtain ⟨V₀, hV₀V, hV₀o, hzV₀⟩ := mem_nhds_iff.1 hVz
      refine ⟨U₀, V₀, hU₀o, hV₀o, hx₀U₀, hzV₀, fun x hx w hw ↦ ?_⟩
      have h1 : |f (x, w) - f (x₀, z)| < ε / 4 := by
        simpa only [Real.dist_eq, mem_ofPred_eq] using hUV ⟨hU₀U hx, hV₀V hw⟩
      have h2 : |f (x₀, w) - f (x₀, z)| < ε / 4 := by
        simpa only [Real.dist_eq, mem_ofPred_eq] using hUV ⟨hU₀U hx₀U₀, hV₀V hw⟩
      have htri : |f (x, w) - f (x₀, w)| ≤ |f (x, w) - f (x₀, z)| + |f (x₀, w) - f (x₀, z)| := by
        have := abs_sub_le (f (x, w)) (f (x₀, z)) (f (x₀, w))
        simpa only [ge_iff_le, abs_sub_comm (f (x₀, z)) (f (x₀, w))] using this
      linarith
    choose U V hUo hVo hxU hzV hUV using htube
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover V hVo (fun z _ ↦ mem_iUnion.2 ⟨z, hzV z⟩)
    let Uall := ⋂ z ∈ t, U z
    have hUall : Uall ∈ 𝓝 x₀ := (isOpen_biInter_finset fun z _ ↦ hUo z).mem_nhds
      (mem_iInter₂.2 fun z _ ↦ hxU z)
    filter_upwards [hUall] with x hx
    rw [ContinuousMap.dist_lt_iff hε]
    intro w
    obtain ⟨z, hzt, hwV⟩ := mem_iUnion₂.1 (ht (mem_univ w))
    have hxw : |f (x, w) - f (x₀, w)| < ε / 2 := hUV z x (mem_iInter₂.1 hx z hzt) w hwV
    simpa [H, Real.dist_eq] using hxw.trans (by linarith)
  have hKcc : IsCountablyCompact (range H) := by
    simpa only [
        image_univ] using (CountablyCompactSpace.isCountablyCompact_univ (E := X)).image hHcont
  have hKseq : IsSeqCompact (range H) := hKcc.isSeqCompact
  have hKcomp : IsCompact (range H) := hKseq.isCompact
  obtain ⟨t, ht_sub, ht_cov⟩ := hKcomp.elim_nhds_subcover (fun g ↦ Metric.ball g (1 / 3))
    (fun g _ ↦ Metric.ball_mem_nhds g (by norm_num))
  choose pt hpt using fun g : {g // g ∈ t} ↦ ht_sub g.val g.property
  let W : Set K := ⋂ g : {g // g ∈ t}, {z : K | 2 / 3 < f (pt g, z)}
  have hWo : IsOpen W := isOpen_iInter_of_finite fun g ↦
    isOpen_lt continuous_const (f.continuous.comp (continuous_const.prodMk continuous_id))
  have hpW : p ∈ W := by
    refine mem_iInter.2 fun g ↦ ?_
    change (2 / 3 : ℝ) < f (pt g, p)
    rw [hf1 ⟨mem_univ _, mem_singleton p⟩]
    norm_num
  obtain ⟨y, hyW, hyX⟩ := hXdense.inter_open_nonempty W hWo ⟨p, hpW⟩
  let y' : X := ⟨y, hyX⟩
  obtain ⟨g, hgt, hball⟩ := mem_iUnion₂.1 (ht_cov (mem_range_self y'))
  let g' : {g // g ∈ t} := ⟨g, hgt⟩
  have hdist : dist (H y') (H (pt g')) < 1 / 3 := by
    simpa [hpt g'] using hball
  have hval : |f (y', y) - f (pt g', y)| < 1 / 3 := by
    have := (ContinuousMap.dist_lt_iff (by norm_num)).1 hdist y
    simpa [H, Real.dist_eq] using this
  have hf0y : f (y', y) = 0 := hf0 rfl
  have hfgt : (2 / 3 : ℝ) < f (pt g', y) := mem_iInter.1 hyW g'
  rw [hf0y] at hval
  rw [zero_sub, abs_neg, abs_of_pos (by linarith)] at hval
  linarith

/-! ## 1. `AlteredLongStrip` (`TBE-OP-5163`, `TBE-OP-5167`) -/

/-- The underlying type of the altered long strip: `LongRay × unitInterval` plus an ideal point
`infty`. -/
inductive AlteredLongStrip : Type where
  /-- The ideal point at the long end. -/
  | infty
  /-- A finite point in `LongRay × unitInterval`. -/
  | finite (p : LongRay × unitInterval)

namespace AlteredLongStrip

/-- The closed cofinal bottom-ordinal set `{ofOmegaOne β} × {0}` excluded from neighbourhoods
of `infty`. -/
def forbidden : Set (LongRay × unitInterval) :=
  range LongRay.ofOmegaOne ×ˢ {(0 : unitInterval)}

/-- The basic open neighbourhood of `infty` indexed by `α : OmegaOne`. -/
def tailNbhd (α : OmegaOne) : Set AlteredLongStrip :=
  {infty} ∪ finite '' {p : LongRay × unitInterval | LongRay.ofOmegaOne α < p.1 ∧ p ∉ forbidden}

/-- The closedness of the forbidden bottom-ordinal set in `LongRay × unitInterval`. -/
theorem isClosed_forbidden : IsClosed forbidden :=
  ContinuumCubeProducts.isClosed_range_ofOmegaOne.prod isClosed_singleton

/-- The finite part of `tailNbhd α` is open in `LongRay × unitInterval`. -/
theorem isOpen_tailFinite (α : OmegaOne) :
    IsOpen {p : LongRay × unitInterval | LongRay.ofOmegaOne α < p.1 ∧ p ∉ forbidden} :=
  (isOpen_Ioi.preimage continuous_fst).inter isClosed_forbidden.isOpen_compl

/-- The altered topology on `AlteredLongStrip`: open sets have open finite trace and, when they
contain `infty`, contain some `tailNbhd α`. -/
instance instTopologicalSpace : TopologicalSpace AlteredLongStrip where
  IsOpen U := IsOpen (finite ⁻¹' U) ∧ (infty ∈ U → ∃ α : OmegaOne, tailNbhd α ⊆ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨⊥, subset_univ _⟩⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun h ↦ by
    obtain ⟨α, hα⟩ := hU.2 h.1
    obtain ⟨β, hβ⟩ := hV.2 h.2
    refine ⟨max α β, fun z hz ↦ ?_⟩
    rcases hz with rfl | ⟨p, ⟨hgt, hnf⟩, rfl⟩
    · exact h
    · have h1 : LongRay.ofOmegaOne α < p.1 :=
        (LongRay.strictMono_ofOmegaOne.monotone (le_max_left α β)).trans_lt hgt
      have h2 : LongRay.ofOmegaOne β < p.1 :=
        (LongRay.strictMono_ofOmegaOne.monotone (le_max_right α β)).trans_lt hgt
      exact ⟨hα (Or.inr ⟨p, ⟨h1, hnf⟩, rfl⟩), hβ (Or.inr ⟨p, ⟨h2, hnf⟩, rfl⟩)⟩⟩
  isOpen_sUnion S hS := ⟨by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ (hS U hU).1, fun h ↦ by
    obtain ⟨U, hU, hnone⟩ := mem_sUnion.1 h
    obtain ⟨α, hα⟩ := (hS U hU).2 hnone
    exact ⟨α, hα.trans (subset_sUnion_of_mem hU)⟩⟩

/-- `finite` is injective. -/
theorem finite_injective : Injective finite := fun _ _ h ↦ by injection h

/-- Each `tailNbhd α` is open in `AlteredLongStrip`. -/
theorem isOpen_tailNbhd (α : OmegaOne) : IsOpen (tailNbhd α) := by
  refine ⟨?_, fun _ ↦ ⟨α, subset_rfl⟩⟩
  have hpre : finite ⁻¹' tailNbhd α =
      {p : LongRay × unitInterval | LongRay.ofOmegaOne α < p.1 ∧ p ∉ forbidden} := by
    ext p
    simp only [tailNbhd, singleton_union, mem_preimage, mem_insert_iff, reduceCtorEq, mem_image,
        mem_ofPred_eq, finite.injEq, exists_eq_right, false_or]
  rw [hpre]
  exact isOpen_tailFinite α

/-- The inclusion `finite : LongRay × unitInterval → AlteredLongStrip` is an open embedding. -/
theorem isOpenEmbedding_finite : IsOpenEmbedding finite :=
  IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.2 fun _ hU ↦ hU.1) finite_injective
    fun U hU ↦ ⟨by simpa only [preimage_image_eq _ finite_injective] using hU,
      fun ⟨_, _, h⟩ ↦ by cases h⟩

/-- The canonical bijection to the one-point compactification of `LongRay × unitInterval`. -/
def toOnePoint : AlteredLongStrip → OnePoint (LongRay × unitInterval)
  | infty => OnePoint.infty
  | finite p => OnePoint.some p

/-- `toOnePoint` is injective. -/
theorem toOnePoint_injective : Injective toOnePoint := by
  intro a b hab
  cases a <;> cases b
  · rfl
  · cases hab
  · cases hab
  · exact congrArg finite (OnePoint.coe_injective hab)

/-- `toOnePoint` is continuous. -/
theorem continuous_toOnePoint : Continuous toOnePoint := by
  rw [continuous_def]
  intro U hU
  refine ⟨?_, fun hinf ↦ ?_⟩
  · have hpre : finite ⁻¹' (toOnePoint ⁻¹' U) =
        (OnePoint.some : LongRay × unitInterval → OnePoint (LongRay × unitInterval)) ⁻¹' U := rfl
    rw [hpre]
    exact OnePoint.continuous_coe.isOpen_preimage U hU
  · have hmem : (OnePoint.infty : OnePoint (LongRay × unitInterval)) ∈ U := hinf
    have hcomp : IsCompact
        ((OnePoint.some : LongRay × unitInterval → OnePoint (LongRay × unitInterval)) ⁻¹' U)ᶜ :=
      (OnePoint.isOpen_iff_of_mem hmem).1 hU |>.2
    have hproj : IsCompact
        (Prod.fst '' ((OnePoint.some : LongRay × unitInterval →
          OnePoint (LongRay × unitInterval)) ⁻¹' U)ᶜ) :=
      hcomp.image continuous_fst
    have hbdd : BddAbove
        (Prod.fst '' ((OnePoint.some : LongRay × unitInterval →
          OnePoint (LongRay × unitInterval)) ⁻¹' U)ᶜ) := by
      rcases (Prod.fst '' ((OnePoint.some : LongRay × unitInterval →
          OnePoint (LongRay × unitInterval)) ⁻¹' U)ᶜ).eq_empty_or_nonempty with hemp | hne
      · exact ⟨⊥, by simp only [hemp, upperBounds_empty, mem_univ]⟩
      · obtain ⟨x, -, hx⟩ := hproj.exists_isMaxOn hne continuousOn_id
        exact ⟨x, fun y hy ↦ hx hy⟩
    obtain ⟨M, hM⟩ := hbdd
    let α : OmegaOne := Order.succ (ofLex M).1
    refine ⟨α, fun z hz ↦ ?_⟩
    rcases hz with rfl | ⟨p, ⟨hgt, -⟩, rfl⟩
    · exact hmem
    · by_contra hp
      have hle : p.1 ≤ M := hM ⟨p, hp, rfl⟩
      have hlt : M < LongRay.ofOmegaOne α := by
        obtain ⟨⟨β, t⟩, rfl⟩ := toLex.surjective M
        exact Prod.Lex.toLex_lt_toLex.2 (Or.inl (Order.lt_succ β))
      exact not_lt_of_ge hle (hlt.trans hgt)

/-- `AlteredLongStrip` is Hausdorff. -/
theorem t2Space : T2Space AlteredLongStrip :=
  T2Space.of_injective_continuous toOnePoint_injective continuous_toOnePoint

/-- `AlteredLongStrip` is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace AlteredLongStrip := by
  refine ⟨fun u _ ↦ ?_⟩
  by_cases hinf : {n : ℕ | u n = infty}.Infinite
  · exact ⟨infty, mem_univ _, Nat.nth (fun n ↦ u n = infty), Nat.nth_strictMono hinf,
      tendsto_const_nhds.congr fun n ↦ (Nat.nth_mem_of_infinite hinf n).symm⟩
  · rw [Set.not_infinite] at hinf
    obtain ⟨N, hN⟩ := hinf.bddAbove
    have hsome : ∀ n, ∃ p : LongRay × unitInterval, u (n + N + 1) = finite p := fun n ↦ by
      cases h : u (n + N + 1) with
      | infty =>
        have hmem : n + N + 1 ∈ {k : ℕ | u k = infty} := h
        have hle : n + N + 1 ≤ N := hN hmem
        omega
      | finite p => exact ⟨p, rfl⟩
    choose p hp using hsome
    obtain ⟨q, -, ψ, hψ, hlim⟩ := (isSeqCompact_univ (X := LongRay × unitInterval))
      (x := p) (fun _ ↦ mem_univ _)
    refine ⟨finite q, mem_univ _, fun k ↦ ψ k + N + 1,
      fun a b hab ↦ Nat.add_lt_add_right (Nat.add_lt_add_right (hψ hab) N) 1, ?_⟩
    have hcont := isOpenEmbedding_finite.continuous.tendsto q |>.comp hlim
    exact hcont.congr fun k ↦ (hp (ψ k)).symm

/-- `AlteredLongStrip` is countably compact. -/
theorem countablyCompactSpace : CountablyCompactSpace AlteredLongStrip :=
  have _ := seqCompactSpace
  inferInstance

/-- `AlteredLongStrip` is not regular: `infty` cannot be separated from `finite '' forbidden`. -/
theorem not_regularSpace : ¬RegularSpace AlteredLongStrip := by
  intro hR
  let F : Set AlteredLongStrip := finite '' forbidden
  have hFc : IsClosed F := by
    rw [← isOpen_compl_iff]
    refine ⟨?_, fun _ ↦ ⟨⊥, fun z hz ↦ ?_⟩⟩
    · have hpre : finite ⁻¹' Fᶜ = forbiddenᶜ := by
        ext p; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_image, finite.injEq,
            exists_eq_right, F]
      rw [hpre]
      exact isClosed_forbidden.isOpen_compl
    · rcases hz with rfl | ⟨p, ⟨-, hnf⟩, rfl⟩
      · rintro ⟨_, _, h⟩; cases h
      · simpa [F] using hnf
  have hnot : (infty : AlteredLongStrip) ∉ F := by rintro ⟨_, _, h⟩; cases h
  have hdisj := hR.regular hFc hnot
  rw [Filter.disjoint_iff] at hdisj
  obtain ⟨W, hW, V, hV, hWV⟩ := hdisj
  obtain ⟨W₀, hW₀o, hFW₀, hW₀W⟩ := mem_nhdsSet_iff_exists.1 hW
  obtain ⟨V₀, hV₀V, hV₀o, hnoneV₀⟩ := mem_nhds_iff.1 hV
  obtain ⟨α, hα⟩ := hV₀o.2 hnoneV₀
  let β := Order.succ α
  let p₀ : LongRay × unitInterval := (LongRay.ofOmegaOne β, 0)
  have hp₀ : p₀ ∈ finite ⁻¹' W₀ := hFW₀ ⟨p₀, ⟨⟨β, rfl⟩, rfl⟩, rfl⟩
  have hW₀pre : IsOpen (finite ⁻¹' W₀) := hW₀o.1
  obtain ⟨U₁, hU₁, U₂, hU₂, hU₁₂⟩ := mem_nhds_prod_iff.1 (hW₀pre.mem_nhds hp₀)
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.mem_nhds_iff.1 hU₂
  let t : unitInterval := ⟨min (ε / 2) 1, ⟨by positivity, min_le_right _ _⟩⟩
  have htpos : (0 : ℝ) < (t : ℝ) := lt_min (by linarith) zero_lt_one
  have htne : t ≠ 0 := fun h ↦ htpos.ne' (congrArg Subtype.val h)
  have htU₂ : t ∈ U₂ := hεsub (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    change |(t : ℝ) - 0| < ε
    rw [sub_zero, abs_of_pos htpos]
    exact (min_le_left _ _).trans_lt (by linarith))
  let p₁ : LongRay × unitInterval := (LongRay.ofOmegaOne β, t)
  have hp₁W : finite p₁ ∈ W := hW₀W (hU₁₂ (mk_mem_prod (mem_of_mem_nhds hU₁) htU₂))
  have hp₁V : finite p₁ ∈ V := hV₀V (hα (Or.inr ⟨p₁,
    ⟨LongRay.strictMono_ofOmegaOne (Order.lt_succ α), fun h ↦ htne h.2⟩, rfl⟩))
  exact disjoint_left.1 hWV hp₁W hp₁V

/-- Each `tailNbhd α` is connected. -/
theorem isConnected_tailNbhd (α : OmegaOne) : IsConnected (tailNbhd α) := by
  let T : Set AlteredLongStrip :=
    finite '' (Ioi (LongRay.ofOmegaOne α) ×ˢ Ioc (0 : unitInterval) 1)
  have hTconn : IsConnected T := by
    have h1 : IsConnected (Ioi (LongRay.ofOmegaOne α)) :=
      ⟨⟨LongRay.ofOmegaOne (Order.succ α), LongRay.strictMono_ofOmegaOne (Order.lt_succ α)⟩,
        isPreconnected_Ioi⟩
    have h2 : IsConnected (Ioc (0 : unitInterval) 1) :=
      ⟨⟨1, zero_lt_one, le_rfl⟩, isPreconnected_Ioc⟩
    exact (h1.prod h2).image _ isOpenEmbedding_finite.continuous.continuousOn
  have hTsub : T ⊆ tailNbhd α := by
    rintro _ ⟨p, ⟨h1, h2, -⟩, rfl⟩
    exact Or.inr ⟨p, ⟨h1, fun h ↦ (ne_of_gt h2) h.2⟩, rfl⟩
  have hsubcl : tailNbhd α ⊆ closure T := by
    rintro z hz
    rw [mem_closure_iff]
    intro O hOo hzO
    rcases hz with rfl | ⟨⟨x, t⟩, ⟨hgt, -⟩, rfl⟩
    · obtain ⟨β, hβ⟩ := hOo.2 hzO
      let γ := Order.succ (max α β)
      let p : LongRay × unitInterval := (LongRay.ofOmegaOne γ, 1)
      refine ⟨finite p, hβ (Or.inr ⟨p, ⟨LongRay.strictMono_ofOmegaOne
        ((le_max_right α β).trans_lt (Order.lt_succ _)), fun h ↦ zero_ne_one h.2.symm⟩, rfl⟩),
        ⟨p, ⟨LongRay.strictMono_ofOmegaOne ((le_max_left α β).trans_lt (Order.lt_succ _)),
          zero_lt_one, le_rfl⟩, rfl⟩⟩
    · obtain ⟨U₁, hU₁, U₂, hU₂, hU₁₂⟩ := mem_nhds_prod_iff.1 (hOo.1.mem_nhds hzO)
      obtain ⟨ε, hεpos, hεsub⟩ := Metric.mem_nhds_iff.1 hU₂
      let t' : unitInterval :=
        if (0 : ℝ) < (t : ℝ) then t
        else ⟨min (ε / 2) 1, ⟨by positivity, min_le_right _ _⟩⟩
      have ht'pos : (0 : unitInterval) < t' := by
        change (0 : ℝ) < (t' : ℝ)
        by_cases h0 : (0 : ℝ) < (t : ℝ)
        · simp only [h0, ↓reduceIte, t']
        · simp only [t', h0, ↓reduceIte]
          exact lt_min (by linarith) zero_lt_one
      have ht'U₂ : t' ∈ U₂ := by
        by_cases h0 : (0 : ℝ) < (t : ℝ)
        · simpa [t', h0] using mem_of_mem_nhds hU₂
        · have ht0 : (t : ℝ) = 0 := le_antisymm (not_lt.1 h0) t.property.1
          apply hεsub
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
          rw [ht0, sub_zero, abs_of_pos ht'pos]
          simp only [t', h0, ↓reduceIte]
          exact (min_le_left _ _).trans_lt (by linarith)
      exact ⟨finite (x, t'), hU₁₂ (mk_mem_prod (mem_of_mem_nhds hU₁) ht'U₂),
        ⟨(x, t'), ⟨hgt, ht'pos, t'.property.2⟩, rfl⟩⟩
  exact ⟨⟨infty, Or.inl rfl⟩, hTconn.isPreconnected.subset_closure hTsub hsubcl⟩

/-- `AlteredLongStrip` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace AlteredLongStrip := by
  have hLC : LocallyConnectedSpace (LongRay × unitInterval) := by
    have _ : LocallyConnectedSpace LongRay := locallyConnectedSpace_of_orderTopology
    have _ : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
    infer_instance
  refine ⟨fun z ↦ ⟨fun U ↦ ?_⟩⟩
  constructor
  · intro hU
    obtain ⟨U₀, hU₀U, hU₀o, hzU₀⟩ := mem_nhds_iff.1 hU
    cases z with
    | infty =>
      obtain ⟨α, hα⟩ := hU₀o.2 hzU₀
      exact ⟨tailNbhd α, ⟨isOpen_tailNbhd α, Or.inl rfl, isConnected_tailNbhd α⟩, hα.trans hU₀U⟩
    | finite p =>
      obtain ⟨V, ⟨hVo, hpV, hVconn⟩, hVU⟩ :=
        (hLC.open_connected_basis p).mem_iff.1 (hU₀o.1.mem_nhds hzU₀)
      refine ⟨finite '' V, ⟨isOpenEmbedding_finite.isOpenMap V hVo, mem_image_of_mem _ hpV,
        hVconn.image _ isOpenEmbedding_finite.continuous.continuousOn⟩, ?_⟩
      rintro _ ⟨q, hq, rfl⟩
      exact hU₀U (hVU hq)
  · rintro ⟨V, ⟨hVo, hzV, -⟩, hVU⟩
    exact mem_of_superset (hVo.mem_nhds hzV) hVU

end AlteredLongStrip

/-! ## 2. `LongConeProduct` (`TBE-OP-5177`, `TBE-OP-5180`) -/

/-- The open-bottom strip `LongRay × Ioc (0 : ℝ) 1`. -/
abbrev LongOpenStrip : Type := LongRay × Ioc (0 : ℝ) 1

/-- The one-point compactification of `LongRay × Ioc (0 : ℝ) 1`. -/
abbrev LongConeOnePoint : Type := OnePoint LongOpenStrip

/-- The product `LongRay × OnePoint (LongRay × Ioc (0 : ℝ) 1)`. -/
abbrev LongConeProduct : Type := LongRay × LongConeOnePoint

namespace LongConeOnePoint

/-- `LongRay` is locally path connected. -/
theorem locallyPathConnectedSpace_longRay : LocallyPathConnectedSpace LongRay := by
  have hIcc : ∀ a b : LongRay, a < b → IsPathConnected (Icc a b) := fun a b hab ↦ by
    obtain ⟨e⟩ := LongRay.nonempty_homeomorph_Icc hab
    have _ : PathConnectedSpace unitInterval :=
      isPathConnected_iff_pathConnectedSpace.1
        ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by norm_num⟩)
    have hpc : IsPathConnected (univ : Set unitInterval) := isPathConnected_univ
    have h1 := hpc.image' (continuous_subtypeVal.comp e.symm.continuous).continuousOn
    have hrange : (Subtype.val ∘ e.symm) '' univ = Icc a b := by
      ext x
      simp only [image_univ, mem_range, Function.comp_def]
      constructor
      · rintro ⟨t, rfl⟩; exact (e.symm t).property
      · intro hx; exact ⟨e ⟨x, hx⟩, by simp only [Homeomorph.symm_apply_apply]⟩
    rwa [hrange] at h1
  refine ⟨fun x ↦ ⟨fun U ↦ ?_⟩⟩
  constructor
  · intro hU
    by_cases hx : x = ⊥
    · subst hx
      obtain ⟨b, hb, hsub⟩ := (nhds_bot_basis (α := LongRay)).mem_iff.1 hU
      refine ⟨Iio b, ⟨isOpen_Iio.mem_nhds hb, ⟨⊥, hb, fun y hy ↦ ?_⟩⟩, hsub⟩
      by_cases hyb : y = ⊥
      · subst hyb; exact JoinedIn.refl hb
      · obtain ⟨γ, hγ⟩ :=
          (hIcc ⊥ y (bot_lt_iff_ne_bot.2 hyb)).joinedIn ⊥ ⟨le_rfl, bot_le⟩ y ⟨bot_le, le_rfl⟩
        exact ⟨γ, fun t ↦ (hγ t).2.trans_lt hy⟩
    · obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, hsub⟩ :=
        (nhds_basis_Ioo' (⟨⊥, bot_lt_iff_ne_bot.2 hx⟩) (exists_gt x)).mem_iff.1 hU
      refine ⟨Ioo a b, ⟨isOpen_Ioo.mem_nhds ⟨ha, hb⟩, ⟨x, ⟨ha, hb⟩, fun y hy ↦ ?_⟩⟩, hsub⟩
      by_cases hxy : x = y
      · subst hxy; exact JoinedIn.refl ⟨ha, hb⟩
      · rcases lt_or_gt_of_ne hxy with hlt | hlt
        · obtain ⟨γ, hγ⟩ := (hIcc x y hlt).joinedIn x ⟨le_rfl, hlt.le⟩ y ⟨hlt.le, le_rfl⟩
          exact ⟨γ, fun t ↦ ⟨ha.trans_le (hγ t).1, (hγ t).2.trans_lt hy.2⟩⟩
        · obtain ⟨γ, hγ⟩ := (hIcc y x hlt).joinedIn x ⟨hlt.le, le_rfl⟩ y ⟨le_rfl, hlt.le⟩
          exact ⟨γ, fun t ↦ ⟨hy.1.trans_le (hγ t).1, (hγ t).2.trans_lt hb⟩⟩
  · rintro ⟨V, ⟨hV, -⟩, hVU⟩
    exact mem_of_superset hV hVU

/-- `Ioc (0 : ℝ) 1` is locally path connected. -/
theorem locallyPathConnectedSpace_Ioc : LocallyPathConnectedSpace (Ioc (0 : ℝ) 1) := by
  refine ⟨fun x ↦ ⟨fun U ↦ ?_⟩⟩
  constructor
  · intro hU
    obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.1 hU
    refine ⟨Metric.ball x ε, ⟨Metric.ball_mem_nhds x hε, ?_⟩, hsub⟩
    refine ⟨x, Metric.mem_ball_self hε, fun y hy ↦ ?_⟩
    let γFun : unitInterval → Ioc (0 : ℝ) 1 := fun t ↦
      ⟨(1 - (t : ℝ)) * x + (t : ℝ) * y, by
        constructor
        · have hx0 : (0 : ℝ) < x := x.property.1
          have hy0 : (0 : ℝ) < y := y.property.1
          have h1 : 0 ≤ (1 - (t : ℝ)) := sub_nonneg.2 t.property.2
          have h2 : 0 ≤ (t : ℝ) := t.property.1
          by_cases ht : (t : ℝ) = 0
          · simpa only [ht, sub_zero, one_mul, zero_mul, add_zero, gt_iff_lt] using hx0
          · have htpos : (0 : ℝ) < t := lt_of_le_of_ne h2 (Ne.symm ht)
            nlinarith
        · have hx1 : (x : ℝ) ≤ 1 := x.property.2
          have hy1 : (y : ℝ) ≤ 1 := y.property.2
          have h1 : 0 ≤ (1 - (t : ℝ)) := sub_nonneg.2 t.property.2
          have h2 : 0 ≤ (t : ℝ) := t.property.1
          nlinarith⟩
    let γ : Path x y :=
      { toFun := γFun
        continuous_toFun := Continuous.subtype_mk
          (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
            (continuous_subtypeVal.mul continuous_const)) _
        source' := by ext; simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero, γFun]
        target' := by ext; simp only [Icc.coe_one, sub_self, zero_mul, one_mul, zero_add, γFun] }
    refine ⟨γ, fun t ↦ ?_⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] at hy ⊢
    change |((1 - (t : ℝ)) * x + (t : ℝ) * y) - x| < ε
    have hcomb : ((1 - (t : ℝ)) * x + (t : ℝ) * y) - x = (t : ℝ) * (y - x) := by ring
    rw [hcomb, abs_mul, abs_of_nonneg t.property.1]
    calc (t : ℝ) * |(y : ℝ) - x| ≤ 1 * |(y : ℝ) - x| :=
          mul_le_mul_of_nonneg_right t.property.2 (abs_nonneg _)
      _ = |(y : ℝ) - x| := one_mul _
      _ < ε := hy
  · rintro ⟨V, ⟨hV, -⟩, hVU⟩
    exact mem_of_superset hV hVU

/-- Every compact subset of `LongRay × Ioc (0 : ℝ) 1` is contained in `Iic α × Icc ε 1` for some
`α : LongRay` and `ε ∈ (0, 1)`. -/
theorem exists_box_of_isCompact {K : Set LongOpenStrip} (hK : IsCompact K) :
    ∃ (α : LongRay) (ε : ℝ), 0 < ε ∧ ε < 1 ∧
      ∀ p ∈ K, p.1 ≤ α ∧ ε ≤ (p.2 : ℝ) := by
  rcases K.eq_empty_or_nonempty with rfl | hne
  · exact ⟨⊥, 1 / 2, by norm_num, by norm_num, by simp⟩
  · obtain ⟨p₁, -, hmax⟩ := (hK.image continuous_fst).exists_isMaxOn (hne.image _) continuousOn_id
    obtain ⟨p₂, hp₂, hmin⟩ :=
      (hK.image (continuous_subtypeVal.comp continuous_snd)).exists_isMinOn
        (hne.image _) continuousOn_id
    obtain ⟨q₂, -, rfl⟩ := hp₂
    have hq2pos : (0 : ℝ) < (q₂.2 : ℝ) := q₂.2.property.1
    refine ⟨p₁, min ((q₂.2 : ℝ) / 2) (1 / 2), lt_min (by linarith) (by norm_num),
      (min_le_right _ _).trans_lt (by norm_num), fun p hp ↦ ⟨hmax ⟨p, hp, rfl⟩, ?_⟩⟩
    have hpge : (q₂.2 : ℝ) ≤ (p.2 : ℝ) := hmin ⟨p, hp, rfl⟩
    exact (min_le_left _ _).trans (by linarith)

/-- `LongConeOnePoint` is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace LongConeOnePoint := by
  refine ⟨fun u _ ↦ ?_⟩
  by_cases hinf : {n : ℕ | u n = OnePoint.infty}.Infinite
  · exact ⟨OnePoint.infty, mem_univ _, Nat.nth (fun n ↦ u n = OnePoint.infty),
      Nat.nth_strictMono hinf,
      tendsto_const_nhds.congr fun n ↦ (Nat.nth_mem_of_infinite hinf n).symm⟩
  · rw [Set.not_infinite] at hinf
    obtain ⟨N, hN⟩ := hinf.bddAbove
    have hcoe : ∀ n, ∃ p : LongOpenStrip, u (n + N + 1) = (p : LongConeOnePoint) := fun n ↦ by
      cases h : u (n + N + 1) using OnePoint.rec with
      | infty =>
        have hmem : n + N + 1 ∈ {k : ℕ | u k = OnePoint.infty} := h
        have hle : n + N + 1 ≤ N := hN hmem
        omega
      | coe p => exact ⟨p, rfl⟩
    choose p hp using hcoe
    by_cases hzero : ∀ ε : ℝ, 0 < ε → {n : ℕ | ((p n).2 : ℝ) < ε}.Infinite
    · let pick : ℕ → ℕ := Nat.rec
        (Classical.choose (hzero 1 one_pos).nonempty)
        (fun k prev ↦
          Classical.choose ((hzero (1 / ((k : ℝ) + 2)) (by positivity)).exists_gt prev))
      have hmono : StrictMono pick := strictMono_nat_of_lt_succ fun k ↦
        (Classical.choose_spec ((hzero (1 / ((k : ℝ) + 2)) (by positivity)).exists_gt (pick k))).2
      have hsmall : ∀ k, ((p (pick (k + 1))).2 : ℝ) < 1 / ((k : ℝ) + 2) := fun k ↦
        (Classical.choose_spec ((hzero (1 / ((k : ℝ) + 2)) (by positivity)).exists_gt (pick k))).1
      refine ⟨OnePoint.infty, mem_univ _, fun k ↦ pick (k + 1) + N + 1,
        fun a b hab ↦
          Nat.add_lt_add_right (Nat.add_lt_add_right (hmono (Nat.add_lt_add_right hab 1)) N) 1, ?_⟩
      rw [Filter.tendsto_iff_forall_eventually_mem]
      intro S hS
      obtain ⟨U₀, hU₀S, hU₀o, hinf⟩ := mem_nhds_iff.1 hS
      have hK : IsCompact ((OnePoint.some : LongOpenStrip → LongConeOnePoint) ⁻¹' U₀)ᶜ :=
        (OnePoint.isOpen_iff_of_mem hinf).1 hU₀o |>.2
      obtain ⟨_, ε, hε, _, hKbox⟩ := exists_box_of_isCompact hK
      obtain ⟨M, hM⟩ := exists_nat_one_div_lt hε
      rw [Filter.eventually_atTop]
      refine ⟨M + 1, fun k hk ↦ ?_⟩
      change u (pick (k + 1) + N + 1) ∈ S
      rw [hp (pick (k + 1))]
      apply hU₀S
      by_contra hqK
      have hge := (hKbox _ hqK).2
      have hlt : ((p (pick (k + 1))).2 : ℝ) < 1 / ((k : ℝ) + 2) := hsmall k
      have hle : 1 / ((k : ℝ) + 2) ≤ 1 / ((M : ℝ) + 1) := by
        apply one_div_le_one_div_of_le (by positivity)
        have : (M : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hk
        linarith
      linarith
    · push Not at hzero
      obtain ⟨ε, hεpos, hfin⟩ := hzero
      obtain ⟨M, hM⟩ := hfin.bddAbove
      let q : ℕ → LongRay × Icc (min ε 1) 1 := fun n ↦
        ((p (n + M + 1)).1, ⟨(p (n + M + 1)).2.val, ⟨(min_le_left _ _).trans (by
          by_contra hlt
          push Not at hlt
          have hmem : n + M + 1 ∈ {k : ℕ | ((p k).2 : ℝ) < ε} := hlt
          have hle : n + M + 1 ≤ M := hM hmem
          omega), (p (n + M + 1)).2.property.2⟩⟩)
      have _ : SeqCompactSpace (Icc (min ε 1) (1 : ℝ)) :=
        isSeqCompact_iff_seqCompactSpace.1 isCompact_Icc.isSeqCompact
      obtain ⟨⟨x, t⟩, -, ψ, hψ, hlim⟩ :=
        (isSeqCompact_univ (X := LongRay × Icc (min ε 1) 1)) (x := q) (fun _ ↦ mem_univ _)
      have htpos : (0 : ℝ) < t.val := (lt_min hεpos zero_lt_one).trans_le t.property.1
      let limPt : LongOpenStrip := (x, ⟨t.val, ⟨htpos, t.property.2⟩⟩)
      refine ⟨(limPt : LongConeOnePoint), mem_univ _, fun k ↦ ψ k + M + 1 + N + 1,
        fun a b hab ↦ Nat.add_lt_add_right (Nat.add_lt_add_right
          (Nat.add_lt_add_right (Nat.add_lt_add_right (hψ hab) M) 1) N) 1, ?_⟩
      let emb : LongRay × Icc (min ε 1) 1 → LongConeOnePoint :=
        fun z ↦ (↑(z.1, (⟨z.2.val, ⟨(lt_min hεpos zero_lt_one).trans_le z.2.property.1,
          z.2.property.2⟩⟩ : Ioc (0 : ℝ) 1)) : LongConeOnePoint)
      have hemb : Continuous emb :=
        OnePoint.continuous_coe.comp (continuous_fst.prodMk
          ((continuous_subtypeVal.comp continuous_snd).subtype_mk _))
      have hconv := (hemb.tendsto (x, t)).comp hlim
      exact hconv.congr fun k ↦ by
        simp only [Function.comp_def, emb, q]
        exact (hp (ψ k + M + 1)).symm

/-- `LongConeOnePoint` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace LongConeOnePoint := by
  have _ : LocallyPathConnectedSpace LongRay := locallyPathConnectedSpace_longRay
  have _ : LocallyPathConnectedSpace (Ioc (0 : ℝ) 1) := locallyPathConnectedSpace_Ioc
  refine ⟨fun z ↦ ⟨fun U ↦ ?_⟩⟩
  cases z using OnePoint.rec with
  | coe p =>
    constructor
    · intro hU
      have hU' : ((↑) : LongOpenStrip → LongConeOnePoint) ⁻¹' U ∈ 𝓝 p :=
        OnePoint.continuous_coe.continuousAt.preimage_mem_nhds hU
      obtain ⟨V, ⟨hVp, hVpc⟩, hVU⟩ :=
        (LocallyPathConnectedSpace.path_connected_basis p).mem_iff.1 hU'
      refine ⟨((↑) : LongOpenStrip → LongConeOnePoint) '' V,
        ⟨?_, hVpc.image' OnePoint.continuous_coe.continuousOn⟩, image_subset_iff.2 hVU⟩
      exact (OnePoint.isOpenEmbedding_coe (X := LongOpenStrip)).isOpenMap.image_mem_nhds hVp
    · rintro ⟨V, ⟨hV, -⟩, hVU⟩; exact mem_of_superset hV hVU
  | infty =>
    constructor
    · intro hU
      obtain ⟨U₀, hU₀U, hU₀o, hinf⟩ := mem_nhds_iff.1 hU
      have hK : IsCompact (((↑) : LongOpenStrip → LongConeOnePoint) ⁻¹' U₀)ᶜ :=
        (OnePoint.isOpen_iff_of_mem hinf).1 hU₀o |>.2
      obtain ⟨α, ε, hε0, -, hKbox⟩ := exists_box_of_isCompact hK
      let W : Set LongConeOnePoint :=
        {OnePoint.infty} ∪ ((↑) : LongOpenStrip → LongConeOnePoint) ''
          {p : LongOpenStrip | α < p.1 ∨ (p.2 : ℝ) < ε}
      have hWo : IsOpen W := by
        rw [OnePoint.isOpen_iff_of_mem (show OnePoint.infty ∈ W from Or.inl rfl)]
        have hpre : ((↑) : LongOpenStrip → LongConeOnePoint) ⁻¹' W =
            {p : LongOpenStrip | α < p.1 ∨ (p.2 : ℝ) < ε} := by
          ext p; simp only [singleton_union, mem_preimage, mem_insert_iff, OnePoint.coe_ne_infty,
              mem_image, mem_ofPred_eq, OnePoint.some_eq_iff, exists_eq_right, false_or, W]
        rw [hpre]
        refine ⟨((isOpen_Ioi.preimage continuous_fst).union
          (isOpen_Iio.preimage (continuous_subtypeVal.comp continuous_snd))).isClosed_compl, ?_⟩
        have hcompl : ({p : LongOpenStrip | α < p.1 ∨ (p.2 : ℝ) < ε})ᶜ =
            Iic α ×ˢ (Subtype.val ⁻¹' Ici ε) := by
          ext p
          simp only [mem_compl_iff, mem_ofPred_eq, not_or, not_lt, mem_prod, mem_Iic, mem_preimage,
              mem_Ici]
        rw [hcompl]
        have h1 : IsCompact (Iic α) := by
          simpa only [Icc_bot] using (isCompact_Icc (a := (⊥ : LongRay)) (b := α))
        have h2 : IsCompact (Subtype.val ⁻¹' Ici ε : Set (Ioc (0 : ℝ) 1)) := by
          have heq : (Subtype.val ⁻¹' Ici ε : Set (Ioc (0 : ℝ) 1)) =
              Subtype.val ⁻¹' Icc ε 1 := by
            ext t; simp only [mem_preimage, mem_Ici, mem_Icc, t.property.2, and_true]
          rw [heq]
          exact IsInducing.subtypeVal.isCompact_preimage' isCompact_Icc
            (fun r hr ↦ ⟨⟨r, hε0.trans_le hr.1, hr.2⟩, rfl⟩)
        exact h1.prod h2
      have hWU : W ⊆ U := fun w hw ↦ hU₀U <| by
        rcases hw with rfl | ⟨p, hp, rfl⟩
        · exact hinf
        · by_contra hnp
          have hbox := hKbox p hnp
          rcases hp with h1 | h2
          · exact not_lt_of_ge hbox.1 h1
          · exact not_lt_of_ge hbox.2 h2
      have hWpc : IsPathConnected W := by
        refine ⟨OnePoint.infty, Or.inl rfl, fun w hw ↦ ?_⟩
        rcases hw with rfl | ⟨⟨x, t⟩, hp, rfl⟩
        · exact JoinedIn.refl (Or.inl rfl)
        · let γFun : unitInterval → LongConeOnePoint := fun s ↦
            if hs : (s : ℝ) = 0 then OnePoint.infty
            else (↑(x, (⟨(s : ℝ) * t, ⟨mul_pos (lt_of_le_of_ne s.property.1 (Ne.symm hs))
              t.property.1, by nlinarith [s.property.2, t.property.1, t.property.2]⟩⟩ :
                Ioc (0 : ℝ) 1)) : LongConeOnePoint)
          let γ : Path (OnePoint.infty : LongConeOnePoint) (↑(x, t) : LongConeOnePoint) :=
            { toFun := γFun
              continuous_toFun := by
                rw [continuous_iff_continuousAt]
                intro s₀
                by_cases hs₀ : (s₀ : ℝ) = 0
                · rw [ContinuousAt]
                  have hval : γFun s₀ = OnePoint.infty := by
                    dsimp only [γFun]; rw [dite_eq_left hs₀]
                  rw [hval, Filter.tendsto_iff_forall_eventually_mem]
                  intro S hS
                  obtain ⟨U₀, hU₀S, hU₀o, hinf⟩ := mem_nhds_iff.1 hS
                  have hK : IsCompact
                      ((OnePoint.some : LongOpenStrip → LongConeOnePoint) ⁻¹' U₀)ᶜ :=
                    (OnePoint.isOpen_iff_of_mem hinf).1 hU₀o |>.2
                  obtain ⟨_, δ, hδ, _, hKbox'⟩ := exists_box_of_isCompact hK
                  have hnhds : {s : unitInterval | (s : ℝ) < δ / (t : ℝ)} ∈ 𝓝 s₀ := by
                    refine (isOpen_Iio.preimage continuous_subtypeVal).mem_nhds ?_
                    change (s₀ : ℝ) < δ / (t : ℝ)
                    rw [hs₀]
                    exact div_pos hδ t.property.1
                  filter_upwards [hnhds] with s hs
                  apply hU₀S
                  by_cases h0 : (s : ℝ) = 0
                  · simp only [γFun, h0, ↓reduceDIte]
                    exact hinf
                  · simp only [γFun, h0, ↓reduceDIte]
                    by_contra hqK
                    have hge := (hKbox' _ hqK).2
                    have hlt : (s : ℝ) * (t : ℝ) < δ := (lt_div_iff₀ t.property.1).1 hs
                    linarith
                · have hopen : IsOpen {s : unitInterval | (s : ℝ) ≠ 0} :=
                    isOpen_ne.preimage continuous_subtypeVal
                  let g : {s : unitInterval // (s : ℝ) ≠ 0} → LongConeOnePoint :=
                    fun s ↦ (↑(x, (⟨(s.val : ℝ) * t,
                      ⟨mul_pos (lt_of_le_of_ne s.val.property.1 (Ne.symm s.property))
                        t.property.1,
                        by nlinarith [s.val.property.2, t.property.1, t.property.2]⟩⟩ :
                        Ioc (0 : ℝ) 1)) : LongConeOnePoint)
                  have hgcont : Continuous g :=
                    OnePoint.continuous_coe.comp (continuous_const.prodMk
                      (((continuous_subtypeVal.comp continuous_subtypeVal).mul
                        continuous_const).subtype_mk _))
                  have hca := hgcont.continuousAt (x := ⟨s₀, hs₀⟩)
                  rw [ContinuousAt, nhds_subtype_eq_comap] at hca
                  rw [ContinuousAt, Filter.tendsto_iff_forall_eventually_mem]
                  intro S hS
                  have hval : γFun s₀ = g ⟨s₀, hs₀⟩ := by
                    dsimp only [γFun, g]; rw [dite_eq_right hs₀]
                  rw [hval] at hS
                  obtain ⟨T, hT, hTsub⟩ := Filter.mem_comap.1 (Filter.mem_map.1 (hca hS))
                  filter_upwards [hT, hopen.mem_nhds hs₀] with s hsT hsne
                  have : γFun s = g ⟨s, hsne⟩ := by
                    dsimp only [γFun, g]; rw [dite_eq_right hsne]
                  rw [this]
                  exact hTsub (a := ⟨s, hsne⟩) hsT
              source' := by simp only [Icc.coe_eq_zero, ↓reduceDIte, γFun]
              target' := by
                have h1 : ((1 : unitInterval) : ℝ) ≠ 0 := one_ne_zero
                simp only [γFun, h1, ↓reduceDIte]
                congr 1
                refine Prod.ext rfl (Subtype.ext ?_)
                simp only [Icc.coe_one, one_mul] }
          refine ⟨γ, fun s ↦ ?_⟩
          by_cases hs : (s : ℝ) = 0
          · change γFun s ∈ W
            simp only [γFun, hs, ↓reduceDIte, W, mem_union, mem_singleton_iff, true_or]
          · simp only [γ, γFun, Path.coe_mk_mk, hs, ↓reduceDIte]
            refine Or.inr ⟨_, ?_, rfl⟩
            rcases hp with h1 | h2
            · exact Or.inl h1
            · exact Or.inr (calc (s : ℝ) * (t : ℝ) ≤ 1 * (t : ℝ) :=
                  mul_le_mul_of_nonneg_right s.property.2 t.property.1.le
                _ = (t : ℝ) := one_mul _
                _ < ε := h2)
      exact ⟨W, ⟨hWo.mem_nhds (Or.inl rfl), hWpc⟩, hWU⟩
    · rintro ⟨V, ⟨hV, -⟩, hVU⟩; exact mem_of_superset hV hVU

/-- The height-`1` embedding of `OnePoint OmegaOne` into `LongConeOnePoint`. -/
def embedOmegaOne : OnePoint OmegaOne → LongConeOnePoint
  | OnePoint.infty => OnePoint.infty
  | OnePoint.some α =>
      OnePoint.some (LongRay.ofOmegaOne α, (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1))

/-- `embedOmegaOne` is a closed embedding. -/
theorem isClosedEmbedding_embedOmegaOne : IsClosedEmbedding embedOmegaOne := by
  have hinj : Injective embedOmegaOne := by
    intro a b hab
    cases a using OnePoint.rec with
    | infty =>
      cases b using OnePoint.rec with
      | infty => rfl
      | coe β => simp only [embedOmegaOne, Ioc.mk_one, OnePoint.infty_ne_coe] at hab
    | coe α =>
      cases b using OnePoint.rec with
      | infty => simp only [embedOmegaOne, Ioc.mk_one, OnePoint.coe_ne_infty] at hab
      | coe β =>
        have h1 := congrArg Prod.fst (OnePoint.coe_injective hab)
        exact congrArg _ (LongRay.strictMono_ofOmegaOne.injective h1)
  have hcont : Continuous embedOmegaOne := by
    rw [continuous_iff_continuousAt]
    intro z
    cases z using OnePoint.rec with
    | coe α =>
      have hopen : Continuous (fun β : OmegaOne ↦
          (↑(LongRay.ofOmegaOne β, (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1)) :
            LongConeOnePoint)) :=
        OnePoint.continuous_coe.comp
          (ContinuumCubeProducts.isClosedEmbedding_ofOmegaOne.continuous.prodMk continuous_const)
      have hca := hopen.continuousAt (x := α)
      rw [ContinuousAt, Filter.tendsto_iff_forall_eventually_mem]
      intro S hS
      have hpre := hca.preimage_mem_nhds hS
      have hmap := OnePoint.isOpenEmbedding_coe.isOpenMap.image_mem_nhds hpre
      filter_upwards [hmap] with w hw
      obtain ⟨β, hβ, rfl⟩ := hw
      exact hβ
    | infty =>
      change Tendsto embedOmegaOne (𝓝 OnePoint.infty) (𝓝 OnePoint.infty)
      rw [Filter.tendsto_iff_forall_eventually_mem]
      intro S hS
      obtain ⟨U₀, hU₀S, hU₀o, hinf⟩ := mem_nhds_iff.1 hS
      have hK : IsCompact ((OnePoint.some : LongOpenStrip → LongConeOnePoint) ⁻¹' U₀)ᶜ :=
        (OnePoint.isOpen_iff_of_mem hinf).1 hU₀o |>.2
      obtain ⟨b, _, _, _, hKbox⟩ := exists_box_of_isCompact hK
      let α : OmegaOne := Order.succ (ofLex b).1
      let W : Set (OnePoint OmegaOne) :=
        {z | z = OnePoint.infty ∨ ∃ β : OmegaOne, z = ↑β ∧ α < β}
      have hWo : IsOpen W := by
        rw [OnePoint.isOpen_iff_of_mem (show OnePoint.infty ∈ W from Or.inl rfl)]
        have hcompl : ((OnePoint.some : OmegaOne → OnePoint OmegaOne) ⁻¹' W)ᶜ = Iic α := by
          ext β; simp only [preimage_ofPred_eq, OnePoint.coe_ne_infty, OnePoint.some_eq_iff,
              exists_eq_left', false_or, mem_compl_iff, mem_ofPred_eq, not_lt, mem_Iic, W]
        rw [hcompl]
        exact ⟨isClosed_Iic, OmegaOne.isCompact_Iic α⟩
      filter_upwards [hWo.mem_nhds (Or.inl rfl)] with z hz
      apply hU₀S
      rcases hz with rfl | ⟨β, rfl, hαβ⟩
      · exact hinf
      · by_contra hqK
        have hle : LongRay.ofOmegaOne β ≤ b := (hKbox _ hqK).1
        have hlt : b < LongRay.ofOmegaOne α := by
          obtain ⟨⟨γ, t⟩, rfl⟩ := toLex.surjective b
          exact Prod.Lex.toLex_lt_toLex.2 (Or.inl (Order.lt_succ γ))
        have hβα : β ≤ α := (LongRay.strictMono_ofOmegaOne.lt_iff_lt.1 (hle.trans_lt hlt)).le
        exact not_lt_of_ge hβα hαβ
  have _ : LocallyCompactSpace (Ioc (0 : ℝ) 1) :=
    (isOpen_Ioi.isLocallyClosed.inter isClosed_Iic.isLocallyClosed).locallyCompactSpace
  have _ : T2Space LongConeOnePoint := inferInstance
  exact hcont.isClosedEmbedding hinj

/-- `LongConeProduct` is completely regular. -/
theorem completelyRegularSpace_prod : CompletelyRegularSpace LongConeProduct := by
  have _ : LocallyCompactSpace (Ioc (0 : ℝ) 1) :=
    (isOpen_Ioi.isLocallyClosed.inter isClosed_Iic.isLocallyClosed).locallyCompactSpace
  have _ : T2Space LongConeOnePoint := inferInstance
  have _ : CompactSpace LongConeOnePoint := inferInstance
  have _ : NormalSpace LongConeOnePoint := inferInstance
  have _ : CompletelyRegularSpace LongConeOnePoint := inferInstance
  infer_instance

/-- `LongConeProduct` is locally path connected. -/
theorem locallyPathConnectedSpace_prod : LocallyPathConnectedSpace LongConeProduct := by
  have _ : LocallyPathConnectedSpace LongRay := locallyPathConnectedSpace_longRay
  have _ : LocallyPathConnectedSpace LongConeOnePoint := locallyPathConnectedSpace
  infer_instance

/-- `LongConeProduct` is sequentially compact. -/
theorem seqCompactSpace_prod : SeqCompactSpace LongConeProduct := by
  have _ : SeqCompactSpace LongConeOnePoint := seqCompactSpace
  exact instSeqCompactSpaceProd

/-- `LongConeProduct` is not normal, as it contains `OmegaOne × OnePoint OmegaOne` as a closed
subspace. -/
theorem not_normalSpace_prod : ¬NormalSpace LongConeProduct := fun _ ↦
  OmegaOneTimesSuccessor.not_normalSpace
    (ContinuumCubeProducts.isClosedEmbedding_ofOmegaOne.prodMap
      isClosedEmbedding_embedOmegaOne).normalSpace

end LongConeOnePoint

/-! ## 3. `OrdinalSquareCorkscrew` (`TBE-OP-5254`) -/

namespace OrdinalSquareCorkscrew

open DoubleJones DeletedOrdinalSquare

/-- The top and right edges of `DeletedOrdinalSquare` are closed and disjoint. -/
def gluing : DoubleJones.Data DeletedOrdinalSquare where
  H := {y | y.val.2 = ⊤}
  K := {y | y.val.1 = ⊤}
  closedH := isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  closedK := isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  disjoint := disjoint_left.2 fun y hH hK ↦ y.property (Prod.ext hK hH)

/-- The double Jones corkscrew built from `DeletedOrdinalSquare`. -/
abbrev Space : Type := DoubleJones.Space gluing

/-- `OrdinalSquareCorkscrew.Space` is regular Hausdorff, hence Urysohn (`T25Space`). -/
theorem t25Space : T25Space Space := by
  have _ : RegularSpace Space := inferInstance
  have _ : T1Space Space := inferInstance
  infer_instance

/-- `OrdinalSquareCorkscrew.Space` is countably compact. -/
theorem countablyCompactSpace : CountablyCompactSpace Space := by
  rw [← isCountablyCompact_univ_iff]
  have h := gluing.isCountablyCompact_compl_levels (s := (∅ : Set DeletedOrdinalSquare))
    (by simpa using CountablyCompactSpace.isCountablyCompact_univ (E := DeletedOrdinalSquare))
  have hempty : gluing.levels (∅ : Set DeletedOrdinalSquare) = ∅ := by
    simp only [Data.levels, image_empty, iUnion_empty]
  simpa only [hempty, compl_empty] using h

/-- `OrdinalSquareCorkscrew.Space` is scattered, hence totally disconnected. -/
theorem totallyDisconnectedSpace : TotallyDisconnectedSpace Space := by
  have _ : ScatteredSpace DeletedOrdinalSquare := DeletedOrdinalSquare.scatteredSpace
  have _ : ScatteredSpace Space := gluing.scatteredSpace
  exact ScatteredSpace.totallyDisconnectedSpace

private theorem eq_top (n : ℤ) (hn : n % 2 = 0) (a : OmegaOne) :
    gluing.chart n (left a ⊤) = gluing.chart (n + 1) (left a ⊤) := by
  simp only [DoubleJones.Data.chart, DoubleJones.Data.slot, gluing, mem_ofPred_eq, left,
    ↓reduceIte, DoubleJones.Space.point.injEq, and_true]
  omega

private theorem eq_side (n : ℤ) (hn : n % 2 ≠ 0) (a : OmegaOne) :
    gluing.chart n (right ⊤ a) = gluing.chart (n + 1) (right ⊤ a) := by
  simp only [DoubleJones.Data.chart, DoubleJones.Data.slot, gluing, mem_ofPred_eq, right,
    WithTop.coe_ne_top, ↓reduceIte, DoubleJones.Space.point.injEq, and_true]
  omega

/-- Every continuous metric-valued function on `OrdinalSquareCorkscrew.Space` takes the same
value at both ideal ends. -/
theorem ideal_values_eq {M : Type*} [MetricSpace M] {f : Space → M} (hf : Continuous f) :
    f .neg = f .pos := by
  let F (n : ℤ) := f ∘ gluing.chart n
  have hF n : Continuous (F n) := hf.comp (gluing.continuous_chart n)
  choose a ha using fun n ↦ exists_forall_tail_eq (hF n)
  let c (n : ℤ) := F n (diagonal (a n))
  have htop (n : ℤ) {b : OmegaOne} (hb : a n ≤ b) : F n (left b ⊤) = c n :=
    ha n (left b ⊤) (WithTop.coe_le_coe.2 hb) le_top
  have hside (n : ℤ) {b : OmegaOne} (hb : a n ≤ b) : F n (right ⊤ b) = c n :=
    ha n (right ⊤ b) le_top (WithTop.coe_le_coe.2 hb)
  have hstep (n : ℤ) : c n = c (n + 1) := by
    let b := max (a n) (a (n + 1))
    by_cases hn : n % 2 = 0
    · calc c n = F n (left b ⊤) := (htop n (le_max_left _ _)).symm
        _ = F (n + 1) (left b ⊤) := congrArg f (eq_top n hn b)
        _ = c (n + 1) := htop (n + 1) (le_max_right _ _)
    · calc c n = F n (right ⊤ b) := (hside n (le_max_left _ _)).symm
        _ = F (n + 1) (right ⊤ b) := congrArg f (eq_side n hn b)
        _ = c (n + 1) := hside (n + 1) (le_max_right _ _)
  have hconst (n : ℤ) : c n = c 0 := by
    induction n using Int.induction_on with
    | zero => rfl
    | succ k ih => exact (hstep k).symm.trans ih
    | pred k ih => exact (hstep (-(k : ℤ) - 1)).trans (by simpa only [sub_add_cancel] using ih)
  have hpos : Tendsto (fun n : ℤ ↦ f (gluing.chart n (diagonal (a n)))) atTop (𝓝 (f .pos)) :=
    (hf.tendsto .pos).comp (gluing.tendsto_pos fun n ↦ diagonal (a n))
  have hneg : Tendsto (fun n : ℤ ↦ f (gluing.chart n (diagonal (a n)))) atBot (𝓝 (f .neg)) :=
    (hf.tendsto .neg).comp (gluing.tendsto_neg fun n ↦ diagonal (a n))
  have hpos_eq : f .pos = c 0 :=
    tendsto_nhds_unique hpos (tendsto_const_nhds.congr fun n ↦ (hconst n).symm)
  have hneg_eq : f .neg = c 0 :=
    tendsto_nhds_unique hneg (tendsto_const_nhds.congr fun n ↦ (hconst n).symm)
  exact hneg_eq.trans hpos_eq.symm

/-- `OrdinalSquareCorkscrew.Space` is not totally separated: no clopen set separates `.neg` from
`.pos`. -/
theorem not_totallySeparatedSpace : ¬TotallySeparatedSpace Space := by
  intro hTS
  obtain ⟨U, V, hUo, hVo, hneg, hpos, hcov, hdisj⟩ :=
    TotallySeparatedSpace.isTotallySeparated_univ (Set.mem_univ (.neg : Space))
      (Set.mem_univ (.pos : Space)) (by intro h; cases h)
  have hUclopen : IsClopen U := by
    refine ⟨?_, hUo⟩
    have heq : Uᶜ = V := by
      ext x
      constructor
      · intro hx
        rcases hcov (mem_univ x) with h | h
        · exact (hx h).elim
        · exact h
      · intro hx hU
        exact disjoint_left.1 hdisj hU hx
    rw [← isOpen_compl_iff, heq]
    exact hVo
  classical
  let ind : Space → ℝ := U.indicator (fun _ ↦ 1)
  have hind : Continuous ind := hUclopen.continuous_indicator continuous_const
  have heq := ideal_values_eq hind
  have h1 : ind .neg = 1 := Set.indicator_of_mem hneg _
  have h0 : ind .pos = 0 := Set.indicator_of_notMem (disjoint_right.1 hdisj hpos) _
  linarith

end OrdinalSquareCorkscrew

/-! ## 4. `LeftRayCard` and `NormConnSpace` (`TBE-OP-5212`) -/

/-- The well-ordered set `κ.ord.ToType` wrapped to carry the downward-closed (left-ray)
topology. -/
@[ext] structure LeftRayCard (κ : Cardinal.{0}) : Type where
  /-- The underlying ordinal index below `κ.ord`. -/
  val : κ.ord.ToType

namespace LeftRayCard

/-- The downward-closed (left-ray) topology on `LeftRayCard κ`. -/
instance instTopologicalSpace (κ : Cardinal.{0}) : TopologicalSpace (LeftRayCard κ) where
  IsOpen U := ∀ x ∈ U, ∀ y : LeftRayCard κ, y.val ≤ x.val → y ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hU hV x hx y hy := ⟨hU x hx.1 y hy, hV x hx.2 y hy⟩
  isOpen_sUnion _ hS x hx y hy := by
    obtain ⟨U, hUS, hxU⟩ := mem_sUnion.1 hx
    exact mem_sUnion.2 ⟨U, hUS, hS U hUS x hxU y hy⟩

/-- `LeftRayCard κ` is hyperconnected, hence preconnected. -/
theorem preconnectedSpace (κ : Cardinal.{0}) : PreconnectedSpace (LeftRayCard κ) := by
  refine ⟨fun U V hUo hVo _ hU hV ↦ ?_⟩
  obtain ⟨x, -, hx⟩ := hU
  obtain ⟨y, -, hy⟩ := hV
  exact ⟨⟨min x.val y.val⟩, mem_univ _,
    hUo x hx _ (min_le_left _ _), hVo y hy _ (min_le_right _ _)⟩

/-- Type-0 cardinals, avoiding nested braces in implicit binders. -/
abbrev SmallCard := Cardinal.{0}

/-- For a regular cardinal `κ`, every family of size `< κ` in `κ.ord.ToType` has a common upper
bound. -/
theorem exists_upper_bound {κ : SmallCard} (hκ : κ.IsRegular) {ι : Type*}
    (hcard : Cardinal.lift.{0} #ι < Cardinal.lift.{_} κ) (f : ι → κ.ord.ToType) :
    ∃ b : κ.ord.ToType, ∀ i, f i ≤ b := by
  have hlt : #(range f) < κ := by
    have h1 := Cardinal.mk_range_le_lift (f := f)
    exact Cardinal.lift_lt.1 (h1.trans_lt (by simpa only [Cardinal.lift_uzero] using hcard))
  have hcof : Order.cof κ.ord.ToType = κ := (Ordinal.cof_toType _).trans hκ.cof_ord
  by_contra hnb
  have hcofinal : IsCofinal (range f) := fun a ↦ by
    by_contra h
    push Not at h
    exact hnb ⟨a, fun i ↦ (h (f i) (mem_range_self i)).le⟩
  have hle : Order.cof κ.ord.ToType ≤ #(range f) := Order.cof_le hcofinal
  rw [hcof] at hle
  exact not_lt_of_ge hle hlt

/-- If `κ` is infinite and regular, then `LeftRayCard κ` is not compact. -/
theorem not_compactSpace {κ : SmallCard} (hκ : κ.IsRegular) :
    ¬CompactSpace (LeftRayCard κ) := by
  intro hc
  have hne : Nonempty κ.ord.ToType := Cardinal.nonempty_ord_toType hκ.ne_zero
  have hnomax : ∀ a : κ.ord.ToType, ∃ b : κ.ord.ToType, a < b := fun a ↦ by
    by_contra h
    push Not at h
    have hcof1 : Order.cof κ.ord.ToType = 1 :=
      Order.cof_eq_one_iff.2 ⟨a, fun b ↦ h b⟩
    have hcofκ : Order.cof κ.ord.ToType = κ := (Ordinal.cof_toType _).trans hκ.cof_ord
    have h1 : (1 : Cardinal.{0}) = κ := hcof1.symm.trans hcofκ
    exact not_le_of_gt Cardinal.one_lt_aleph0 (h1 ▸ hκ.aleph0_le)
  have hcov : (univ : Set (LeftRayCard κ)) ⊆ ⋃ α : κ.ord.ToType, {x | x.val < α} := fun x _ ↦ by
    obtain ⟨y, hy⟩ := hnomax x.val
    exact mem_iUnion.2 ⟨y, hy⟩
  obtain ⟨t, ht⟩ := hc.isCompact_univ.elim_finite_subcover
    (fun α : κ.ord.ToType ↦ {x : LeftRayCard κ | x.val < α})
    (fun α x hx y hy ↦ hy.trans_lt hx) hcov
  have htne : t.Nonempty := by
    by_contra hemp
    rw [Finset.not_nonempty_iff_eq_empty] at hemp
    have x0 : LeftRayCard κ := ⟨Classical.choice hne⟩
    have := ht (mem_univ x0)
    simp only [hemp, Finset.notMem_empty, iUnion_of_empty, iUnion_empty,
        mem_empty_iff_false] at this
  let m : κ.ord.ToType := t.sup' htne id
  obtain ⟨a, ha, hma⟩ := mem_iUnion₂.1 (ht (mem_univ (⟨m⟩ : LeftRayCard κ)))
  exact not_lt_of_ge (Finset.le_sup' (f := id) ha) hma

/-- For any `f, g : ℕ → LeftRayCard κ`, if `(f n).val ≤ (g n).val` for all `n`, then
`g ∈ closure {f}`. -/
theorem mem_closure_singleton_of_le {κ : SmallCard} {f g : ℕ → LeftRayCard κ}
    (hle : ∀ n, (f n).val ≤ (g n).val) : g ∈ closure ({f} : Set (ℕ → LeftRayCard κ)) := by
  rw [mem_closure_iff]
  intro O hOo hgO
  obtain ⟨s, t, hto, hsub⟩ := isOpen_pi_iff.1 hOo g hgO
  exact ⟨f, hsub fun n hn ↦ (hto n hn).1 (g n) (hto n hn).2 (f n) (hle n), rfl⟩

/-- If `κ` is uncountable and regular, `ℕ → LeftRayCard κ` is countably compact. -/
theorem countablyCompactSpace_pi {κ : SmallCard} (hκ : κ.IsRegular) (hunc : ℵ₀ < κ) :
    CountablyCompactSpace (ℕ → LeftRayCard κ) := by
  refine ⟨isCountablyCompact_iff_countable_open_cover.2 fun U hUo hcov ↦ ?_⟩
  by_contra hno
  push Not at hno
  have hne : ∀ m : ℕ, ∃ f : ℕ → LeftRayCard κ, f ∉ ⋃ i < m, U i := fun m ↦ by
    by_contra hall
    push Not at hall
    exact hno (Finset.range m) fun x _ ↦ by
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hall x)
      exact mem_iUnion₂.2 ⟨i, Finset.mem_range.2 hi, hxi⟩
  choose f hf using hne
  have hbd : ∀ n : ℕ, ∃ b : κ.ord.ToType, ∀ m : ℕ, (f m n).val ≤ b := fun n ↦
    exists_upper_bound hκ (by simpa using hunc) (fun m ↦ (f m n).val)
  choose g hg using hbd
  let g' : ℕ → LeftRayCard κ := fun n ↦ ⟨g n⟩
  obtain ⟨k, hgk⟩ := mem_iUnion.1 (hcov (mem_univ g'))
  have hcl := mem_closure_singleton_of_le (f := f (k + 1)) (g := g') (fun n ↦ hg n (k + 1))
  obtain ⟨x, hxU, hxf⟩ := mem_closure_iff.1 hcl (U k) (hUo k) hgk
  rw [mem_singleton_iff] at hxf
  subst hxf
  exact hf (k + 1) (mem_iUnion₂.2 ⟨k, Nat.lt_succ_self k, hxU⟩)

/-- If `κ` is regular, `ℕ → LeftRayCard κ` is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace_pi {κ : SmallCard} (hκ : κ.IsRegular) :
    ¬WeaklyLocallyCompactSpace (ℕ → LeftRayCard κ) := by
  intro hwlc
  have hne : Nonempty κ.ord.ToType := Cardinal.nonempty_ord_toType hκ.ne_zero
  let f₀ : ℕ → LeftRayCard κ := fun _ ↦ ⟨Classical.choice hne⟩
  obtain ⟨K, hKcomp, hKnhds⟩ := hwlc.exists_compact_mem_nhds f₀
  obtain ⟨O, hOK, hOo, hf₀O⟩ := mem_nhds_iff.1 hKnhds
  obtain ⟨s, t, hto, hsub⟩ := isOpen_pi_iff.1 hOo f₀ hf₀O
  let m : ℕ := (s.sup id) + 1
  have hm : m ∉ s := fun h ↦ Nat.not_lt_of_ge (Finset.le_sup (f := id) h) (Nat.lt_succ_self _)
  have hsurj : (fun f : ℕ → LeftRayCard κ ↦ f m) '' K = univ := by
    refine eq_univ_of_forall fun a ↦ ?_
    let g : ℕ → LeftRayCard κ := Function.update f₀ m a
    refine ⟨g, hOK (hsub fun n hn ↦ ?_), by simp [g]⟩
    have hnm : n ≠ m := fun h ↦ hm (h ▸ hn)
    simpa [g, hnm] using (hto n hn).2
  have hcomp : IsCompact (univ : Set (LeftRayCard κ)) :=
    hsurj ▸ hKcomp.image (continuous_apply m)
  exact not_compactSpace hκ ⟨hcomp⟩

/-- The compact Hausdorff connected factor `ContinuumCube × PseudoArcConstruction.Space`. -/
abbrev CompactFactor : Type := ContinuumCube × PseudoArcConstruction.Space

/-- A regular cardinal strictly above `2 ^ #CompactFactor`. -/
abbrev bigCard : Cardinal.{0} := Order.succ ((2 : Cardinal.{0}) ^ #CompactFactor)

private theorem aleph0_le_pow_compactFactor : ℵ₀ ≤ (2 : Cardinal.{0}) ^ #CompactFactor := by
  have hne : Nonempty PseudoArcConstruction.Space :=
    ⟨⟨(0, 0), PseudoArcConstruction.zero_mem_carrier⟩⟩
  have h1 : ℵ₀ ≤ #CompactFactor := by
    have h : #ContinuumCube ≤ #CompactFactor :=
      Cardinal.mk_le_of_injective (f := fun x ↦ (x, Classical.choice hne))
        (fun _ _ h ↦ congrArg Prod.fst h)
    have h2 : ℵ₀ ≤ #ContinuumCube := by
      rw [ContinuumCube.cardinality]
      exact Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le
    exact h2.trans h
  exact (Cardinal.cantor ℵ₀).le.trans (Cardinal.power_le_power_left (by norm_num) h1)

/-- `bigCard` is regular. -/
theorem isRegular_bigCard : bigCard.IsRegular :=
  Cardinal.isRegular_succ aleph0_le_pow_compactFactor

/-- The product space witnessing `TBE-OP-5212`. -/
abbrev NormConnSpace : Type := CompactFactor × (ℕ → LeftRayCard bigCard)

/-- The projection `NormConnSpace → CompactFactor` is a closed map because `bigCard` exceeds the
number of open subsets of `CompactFactor`. -/
theorem isClosedMap_fst : IsClosedMap (Prod.fst : NormConnSpace → CompactFactor) := by
  intro F hFc
  rw [← closure_eq_iff_isClosed]
  refine subset_antisymm ?_ subset_closure
  intro x hx
  have hpick : ∀ U : {U : Set CompactFactor // IsOpen U ∧ x ∈ U},
      ∃ z : NormConnSpace, z ∈ F ∧ z.1 ∈ U.val := fun U ↦ by
    obtain ⟨y, hyU, ⟨z, hzF, rfl⟩⟩ := mem_closure_iff.1 hx U.val U.property.1 U.property.2
    exact ⟨z, hzF, hyU⟩
  choose z hzF hzU using hpick
  have hcard : #{U : Set CompactFactor // IsOpen U ∧ x ∈ U} < bigCard := by
    have h1 : #{U : Set CompactFactor // IsOpen U ∧ x ∈ U} ≤ #(Set CompactFactor) :=
      Cardinal.mk_subtype_le _
    rw [Cardinal.mk_set] at h1
    exact h1.trans_lt (Order.lt_succ _)
  have hbd : ∀ n : ℕ, ∃ b : bigCard.ord.ToType,
      ∀ U : {U : Set CompactFactor // IsOpen U ∧ x ∈ U}, ((z U).2 n).val ≤ b := fun n ↦
    exists_upper_bound isRegular_bigCard (by simpa using hcard) (fun U ↦ ((z U).2 n).val)
  choose y hy using hbd
  let y' : ℕ → LeftRayCard bigCard := fun n ↦ ⟨y n⟩
  refine ⟨(x, y'), ?_, rfl⟩
  rw [← hFc.closure_eq, mem_closure_iff]
  intro O hOo hxyO
  obtain ⟨U, hUx, V, hVy, hUV⟩ := mem_nhds_prod_iff.1 (hOo.mem_nhds hxyO)
  obtain ⟨U₀, hU₀U, hU₀o, hxU₀⟩ := mem_nhds_iff.1 hUx
  let U' : {U : Set CompactFactor // IsOpen U ∧ x ∈ U} := ⟨U₀, hU₀o, hxU₀⟩
  obtain ⟨V₀, hV₀V, hV₀o, hyV₀⟩ := mem_nhds_iff.1 hVy
  have hcl := mem_closure_singleton_of_le (f := (z U').2) (g := y') (fun n ↦ hy n U')
  obtain ⟨w, hwV₀, hweq⟩ := mem_closure_iff.1 hcl V₀ hV₀o hyV₀
  rw [mem_singleton_iff] at hweq
  subst hweq
  exact ⟨z U', hUV ⟨hU₀U (hzU U'), hV₀V hwV₀⟩, hzF U'⟩

/-- `NormConnSpace` is normal. -/
theorem normalSpace_normConn : NormalSpace NormConnSpace := by
  refine ⟨fun F G hFc hGc hdisj ↦ ?_⟩
  have hdisj_proj : Disjoint (Prod.fst '' F) (Prod.fst '' G) := by
    rw [disjoint_left]
    rintro x ⟨⟨x₁, f⟩, hfF, rfl⟩ ⟨⟨x₂, g⟩, hgG, hxe⟩
    dsimp only at hxe
    subst x₂
    let h : ℕ → LeftRayCard bigCard := fun n ↦ ⟨max (f n).val (g n).val⟩
    have h1 : (x₁, h) ∈ F := by
      rw [← hFc.closure_eq, mem_closure_iff]
      intro O hOo hO
      obtain ⟨U, hUx, V, hVh, hUV⟩ := mem_nhds_prod_iff.1 (hOo.mem_nhds hO)
      obtain ⟨V₀, hV₀V, hV₀o, hhV₀⟩ := mem_nhds_iff.1 hVh
      have hcl := mem_closure_singleton_of_le (f := f) (g := h) (fun n ↦ le_max_left _ _)
      obtain ⟨w, hwV₀, rfl⟩ := mem_closure_iff.1 hcl V₀ hV₀o hhV₀
      exact ⟨(x₁, w), hUV ⟨mem_of_mem_nhds hUx, hV₀V hwV₀⟩, hfF⟩
    have h2 : (x₁, h) ∈ G := by
      rw [← hGc.closure_eq, mem_closure_iff]
      intro O hOo hO
      obtain ⟨U, hUx, V, hVh, hUV⟩ := mem_nhds_prod_iff.1 (hOo.mem_nhds hO)
      obtain ⟨V₀, hV₀V, hV₀o, hhV₀⟩ := mem_nhds_iff.1 hVh
      have hcl := mem_closure_singleton_of_le (f := g) (g := h) (fun n ↦ le_max_right _ _)
      obtain ⟨w, hwV₀, rfl⟩ := mem_closure_iff.1 hcl V₀ hV₀o hhV₀
      exact ⟨(x₁, w), hUV ⟨mem_of_mem_nhds hUx, hV₀V hwV₀⟩, hgG⟩
    exact disjoint_left.1 hdisj h1 h2
  have _ : NormalSpace CompactFactor := inferInstance
  obtain ⟨U, V, hUo, hVo, hFU, hGV, hUV⟩ :=
    normal_separation (isClosedMap_fst F hFc) (isClosedMap_fst G hGc) hdisj_proj
  exact separatedNhds_iff_disjoint.2 <| Filter.disjoint_iff.2
    ⟨Prod.fst ⁻¹' U, (hUo.preimage continuous_fst).mem_nhdsSet.2
        (fun z hz ↦ hFU (mem_image_of_mem _ hz)),
      Prod.fst ⁻¹' V, (hVo.preimage continuous_fst).mem_nhdsSet.2
        (fun z hz ↦ hGV (mem_image_of_mem _ hz)),
      hUV.preimage Prod.fst⟩

/-- `NormConnSpace` is preconnected. -/
theorem preconnectedSpace_normConn : PreconnectedSpace NormConnSpace := by
  have _ : PreconnectedSpace (LeftRayCard bigCard) := preconnectedSpace bigCard
  have _ : PreconnectedSpace (ℕ → LeftRayCard bigCard) := inferInstance
  infer_instance

/-- `NormConnSpace` is countably compact. -/
theorem countablyCompactSpace_normConn : CountablyCompactSpace NormConnSpace := by
  have hunc : ℵ₀ < bigCard := aleph0_le_pow_compactFactor.trans_lt (Order.lt_succ _)
  have _ : CountablyCompactSpace (ℕ → LeftRayCard bigCard) :=
    countablyCompactSpace_pi isRegular_bigCard hunc
  exact countablyCompactSpace_prod_of_compact_left

/-- `NormConnSpace` is not path preconnected. -/
theorem not_pathPreconnectedSpace_normConn : ¬PathPreconnectedSpace NormConnSpace := by
  intro _
  have hne : Nonempty bigCard.ord.ToType := Cardinal.nonempty_ord_toType isRegular_bigCard.ne_zero
  let c₀ : LeftRayCard bigCard := ⟨Classical.choice hne⟩
  have _ : PathPreconnectedSpace PseudoArcConstruction.Space :=
    pathPreconnectedSpace_of_surjective (X := NormConnSpace) (continuous_snd.comp continuous_fst)
      (fun y ↦ ⟨((fun _ ↦ 0, y), fun _ ↦ c₀), rfl⟩)
  obtain ⟨a, b, hab⟩ := exists_pair_ne PseudoArcConstruction.Space
  exact hab (PseudoArcConstruction.totallyPathDisconnectedSpace.eq_of_joined a b
    (PathPreconnectedSpace.joined a b))

/-- `NormConnSpace` is not sequentially compact. -/
theorem not_seqCompactSpace_normConn : ¬SeqCompactSpace NormConnSpace := by
  intro _
  have hne : Nonempty PseudoArcConstruction.Space :=
    ⟨⟨(0, 0), PseudoArcConstruction.zero_mem_carrier⟩⟩
  have hne2 : Nonempty bigCard.ord.ToType := Cardinal.nonempty_ord_toType isRegular_bigCard.ne_zero
  let c₀ : LeftRayCard bigCard := ⟨Classical.choice hne2⟩
  exact ContinuumCube.not_seqCompactSpace
    (seqCompactSpace_of_surjective (X := NormConnSpace) (continuous_fst.comp continuous_fst)
      fun x ↦ ⟨((x, Classical.choice hne), fun _ ↦ c₀), rfl⟩)

/-- `NormConnSpace` is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace_normConn : ¬WeaklyLocallyCompactSpace NormConnSpace := by
  intro hwlc
  apply not_weaklyLocallyCompactSpace_pi isRegular_bigCard
  have hne : Nonempty CompactFactor :=
    ⟨(fun _ ↦ 0, ⟨(0, 0), PseudoArcConstruction.zero_mem_carrier⟩)⟩
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨K, hKcomp, hKnhds⟩ := hwlc.exists_compact_mem_nhds (Classical.choice hne, f)
  exact ⟨Prod.snd '' K, hKcomp.image continuous_snd, isOpenMap_snd.image_mem_nhds hKnhds⟩

end LeftRayCard

/-! ## 5. `PrueferHalfPlane` (`TBE-OP-5295`) -/

/-- The Prüfer half-plane: open upper half-plane `ℝ × Ioi 0` with boundary `ℝ × ℝ` attached via
slanted half-disk charts `(u, y) ↦ (a + u * y, y)`. -/
inductive PrueferHalfPlane : Type where
  /-- A point in the open upper half-plane `ℝ × Ioi (0 : ℝ)`. -/
  | upper (p : ℝ × Ioi (0 : ℝ))
  /-- A boundary point `(a, r)` with base `a` and slope `r`. -/
  | bdy (q : ℝ × ℝ)

namespace PrueferHalfPlane

/-- Basic open neighbourhood around a boundary point `(a, r)` of radius `ε > 0`. -/
def bdyBall (a r ε : ℝ) : Set PrueferHalfPlane :=
  {z | match z with
    | upper p => (p.2 : ℝ) < ε ∧ |(p.1 - a) / (p.2 : ℝ) - r| < ε
    | bdy q => q.1 = a ∧ |q.2 - r| < ε}

/-- The chart map from `ℝ × Ici (0 : ℝ)` into `PrueferHalfPlane` centred at `a : ℝ`. -/
def chart (a : ℝ) (p : ℝ × Ici (0 : ℝ)) : PrueferHalfPlane :=
  if h : (0 : ℝ) < p.2 then upper (a + p.1 * (p.2 : ℝ), ⟨p.2, h⟩)
  else bdy (a, p.1)

/-- The topology on `PrueferHalfPlane`: `U` is open iff its upper half-plane trace is open and
every boundary point `(a, r) ∈ U` admits `ε > 0` with `bdyBall a r ε ⊆ U`. -/
instance instTopologicalSpace : TopologicalSpace PrueferHalfPlane where
  IsOpen U :=
    IsOpen (upper ⁻¹' U) ∧
      ∀ a r : ℝ, bdy (a, r) ∈ U → ∃ ε > 0, bdyBall a r ε ⊆ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ ⟨1, one_pos, subset_univ _⟩⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun a r h ↦ by
    obtain ⟨ε₁, hε₁, h1⟩ := hU.2 a r h.1
    obtain ⟨ε₂, hε₂, h2⟩ := hV.2 a r h.2
    refine ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun z hz ↦ ?_⟩
    cases z with
    | upper p =>
      exact ⟨h1 ⟨hz.1.trans_le (min_le_left _ _), hz.2.trans_le (min_le_left _ _)⟩,
        h2 ⟨hz.1.trans_le (min_le_right _ _), hz.2.trans_le (min_le_right _ _)⟩⟩
    | bdy q =>
      exact ⟨h1 ⟨hz.1, hz.2.trans_le (min_le_left _ _)⟩,
        h2 ⟨hz.1, hz.2.trans_le (min_le_right _ _)⟩⟩⟩
  isOpen_sUnion S hS := ⟨by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ (hS U hU).1, fun a r h ↦ by
    obtain ⟨U, hU, har⟩ := mem_sUnion.1 h
    obtain ⟨ε, hε, hsub⟩ := (hS U hU).2 a r har
    exact ⟨ε, hε, hsub.trans (subset_sUnion_of_mem hU)⟩⟩

/-- `upper` is injective. -/
theorem upper_injective : Injective upper := fun _ _ h ↦ by injection h

/-- Each `bdyBall a r ε` is open in `PrueferHalfPlane`. -/
theorem isOpen_bdyBall (a r ε : ℝ) : IsOpen (bdyBall a r ε) := by
  refine ⟨?_, fun a' r' h ↦ ?_⟩
  · have h1 : IsOpen {p : ℝ × Ioi (0 : ℝ) | (p.2 : ℝ) < ε} :=
      isOpen_Iio.preimage (continuous_subtypeVal.comp continuous_snd)
    have h2 : IsOpen {p : ℝ × Ioi (0 : ℝ) | |(p.1 - a) / (p.2 : ℝ) - r| < ε} :=
      isOpen_Iio.preimage ((((continuous_fst.sub continuous_const).div
        (continuous_subtypeVal.comp continuous_snd) fun p ↦ ne_of_gt p.2.property).sub
          continuous_const).abs)
    exact h1.inter h2
  · obtain ⟨ha', hr⟩ := h
    dsimp only at ha' hr
    subst ha'
    let δ := min ε (ε - |r' - r|)
    refine ⟨δ, lt_min (by linarith [abs_nonneg (r' - r)]) (sub_pos.2 hr), fun z hz ↦ ?_⟩
    cases z with
    | upper p =>
      refine ⟨hz.1.trans_le (min_le_left _ _), ?_⟩
      have htri : |(p.1 - a') / (p.2 : ℝ) - r| ≤
          |(p.1 - a') / (p.2 : ℝ) - r'| + |r' - r| := abs_sub_le _ _ _
      have hhz : |(p.1 - a') / (p.2 : ℝ) - r'| < δ := hz.2
      linarith [min_le_right ε (ε - |r' - r|)]
    | bdy q =>
      refine ⟨hz.1, ?_⟩
      have htri : |q.2 - r| ≤ |q.2 - r'| + |r' - r| := abs_sub_le _ _ _
      have hhz : |q.2 - r'| < δ := hz.2
      linarith [min_le_right ε (ε - |r' - r|)]

/-- The upper half-plane embeds openly into `PrueferHalfPlane`. -/
theorem isOpenEmbedding_upper : IsOpenEmbedding upper :=
  IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.2 fun _ hU ↦ hU.1) upper_injective
    fun U hU ↦ ⟨by simpa only [preimage_image_eq _ upper_injective] using hU,
      fun _ _ ⟨_, _, h⟩ ↦ by cases h⟩

/-- The chart `chart a : ℝ × Ici (0 : ℝ) → PrueferHalfPlane` is continuous. -/
theorem continuous_chart (a : ℝ) : Continuous (chart a) := by
  rw [continuous_iff_continuousAt]
  intro ⟨u, y⟩
  by_cases hy : (0 : ℝ) < y
  · have hopen : IsOpen {p : ℝ × Ici (0 : ℝ) | (0 : ℝ) < p.2} :=
      isOpen_Ioi.preimage (continuous_subtypeVal.comp continuous_snd)
    let g : {p : ℝ × Ici (0 : ℝ) // (0 : ℝ) < p.2} → PrueferHalfPlane :=
      fun p ↦ upper (a + p.val.1 * (p.val.2 : ℝ), ⟨p.val.2, p.property⟩)
    have hg : Continuous g :=
      isOpenEmbedding_upper.continuous.comp
        ((continuous_const.add ((continuous_fst.comp continuous_subtypeVal).mul
          (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal)))).prodMk
          ((continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal)).subtype_mk _))
    have hca := hg.continuousAt (x := ⟨(u, y), hy⟩)
    rw [ContinuousAt, nhds_subtype_eq_comap] at hca
    rw [ContinuousAt, Filter.tendsto_iff_forall_eventually_mem]
    intro S hS
    have hval : chart a (u, y) = g ⟨(u, y), hy⟩ := by simp only [chart, hy, ↓reduceDIte, g]
    rw [hval] at hS
    obtain ⟨T, hT, hTsub⟩ := Filter.mem_comap.1 (Filter.mem_map.1 (hca hS))
    filter_upwards [hT, hopen.mem_nhds hy] with p hpT hpy
    have hcp : chart a p = g ⟨p, hpy⟩ := by simp only [chart, hpy, ↓reduceDIte, g]
    rw [hcp]
    exact hTsub (a := ⟨p, hpy⟩) hpT
  · have hy0 : (y : ℝ) = 0 := le_antisymm (not_lt.1 hy) y.property
    rw [ContinuousAt]
    have hval : chart a (u, y) = bdy (a, u) := by simp only [chart, hy, ↓reduceDIte]
    rw [hval, Filter.tendsto_iff_forall_eventually_mem]
    intro S hS
    obtain ⟨U, hUS, hUo, har⟩ := mem_nhds_iff.1 hS
    obtain ⟨ε, hε, hball⟩ := hUo.2 a u har
    have hnhds : {p : ℝ × Ici (0 : ℝ) | |p.1 - u| < ε ∧ (p.2 : ℝ) < ε} ∈ 𝓝 (u, y) :=
      ((isOpen_Iio.preimage ((continuous_fst.sub continuous_const).abs)).inter
        (isOpen_Iio.preimage (continuous_subtypeVal.comp continuous_snd))).mem_nhds
        ⟨by simp [hε], by simpa [hy0] using hε⟩
    filter_upwards [hnhds] with p ⟨hp1, hp2⟩
    apply hUS
    apply hball
    by_cases hpy : (0 : ℝ) < p.2
    · simp only [chart, hpy, ↓reduceDIte, bdyBall, mem_ofPred_eq]
      refine ⟨hp2, ?_⟩
      simpa only [add_sub_cancel_left, mul_div_cancel_right₀ _ (ne_of_gt hpy)] using hp1
    · simp only [chart, hpy, ↓reduceDIte, bdyBall, mem_ofPred_eq]
      exact ⟨trivial, hp1⟩

/-- `PrueferHalfPlane` is Hausdorff. -/
theorem t2Space : T2Space PrueferHalfPlane := by
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | upper p =>
    cases y with
    | upper q =>
      obtain ⟨U, V, hUo, hVo, hpU, hqV, hdisj⟩ := t2_separation fun h ↦ hxy (congrArg upper h)
      exact ⟨upper '' U, upper '' V, isOpenEmbedding_upper.isOpenMap _ hUo,
        isOpenEmbedding_upper.isOpenMap _ hVo, mem_image_of_mem _ hpU, mem_image_of_mem _ hqV,
        disjoint_image_of_injective upper_injective hdisj⟩
    | bdy q =>
      let ε := (p.2 : ℝ) / 2
      have hε : 0 < ε := half_pos p.2.property
      refine ⟨upper '' {w : ℝ × Ioi (0 : ℝ) | ε < (w.2 : ℝ)}, bdyBall q.1 q.2 ε,
        isOpenEmbedding_upper.isOpenMap _ (isOpen_Ioi.preimage
          (continuous_subtypeVal.comp continuous_snd)),
        isOpen_bdyBall _ _ _, mem_image_of_mem _ (by
          change ε < (p.2 : ℝ); have hp2 : (0 : ℝ) < p.2 := p.2.property; dsimp only [ε]; linarith),
        ⟨rfl, by simp only [sub_self, abs_zero, hε]⟩, disjoint_left.2 ?_⟩
      rintro _ ⟨w, hw, rfl⟩ hbw
      exact not_lt_of_ge hbw.1.le hw
  | bdy p =>
    cases y with
    | upper q =>
      let ε := (q.2 : ℝ) / 2
      have hε : 0 < ε := half_pos q.2.property
      refine ⟨bdyBall p.1 p.2 ε, upper '' {w : ℝ × Ioi (0 : ℝ) | ε < (w.2 : ℝ)},
        isOpen_bdyBall _ _ _,
        isOpenEmbedding_upper.isOpenMap _ (isOpen_Ioi.preimage
          (continuous_subtypeVal.comp continuous_snd)),
        ⟨rfl, by simp only [sub_self, abs_zero, hε]⟩, mem_image_of_mem _ (by
          change ε < (q.2 : ℝ); have hq2 : (0 : ℝ) < q.2 := q.2.property; dsimp only [ε]; linarith),
        disjoint_left.2 ?_⟩
      rintro _ hbp ⟨w, hw, rfl⟩
      exact not_lt_of_ge hbp.1.le hw
    | bdy q =>
      by_cases ha : p.1 = q.1
      · have hr : p.2 ≠ q.2 := fun h ↦ hxy (congrArg bdy (Prod.ext ha h))
        let ε := |p.2 - q.2| / 2
        have hε : 0 < ε := half_pos (abs_sub_pos.2 hr)
        refine ⟨bdyBall p.1 p.2 ε, bdyBall q.1 q.2 ε, isOpen_bdyBall _ _ _,
          isOpen_bdyBall _ _ _, ⟨rfl, by simp [hε]⟩, ⟨rfl, by simp [hε]⟩, disjoint_left.2 ?_⟩
        rintro z h1 h2
        cases z with
        | upper w =>
          have htri : |p.2 - q.2| ≤ |((w.1 - p.1) / (w.2 : ℝ)) - p.2| +
              |((w.1 - q.1) / (w.2 : ℝ)) - q.2| := by
            rw [← ha]
            have := abs_sub_le p.2 ((w.1 - p.1) / (w.2 : ℝ)) q.2
            simpa only [abs_sub_comm p.2, ge_iff_le] using this
          have h1' : |(w.1 - p.1) / (w.2 : ℝ) - p.2| < ε := h1.2
          have h2' : |(w.1 - q.1) / (w.2 : ℝ) - q.2| < ε := h2.2
          dsimp only [ε] at h1' h2'
          linarith
        | bdy w =>
          have htri : |p.2 - q.2| ≤ |w.2 - p.2| + |w.2 - q.2| := by
            have := abs_sub_le p.2 w.2 q.2
            simpa only [abs_sub_comm p.2, ge_iff_le] using this
          have h1' : |w.2 - p.2| < ε := h1.2
          have h2' : |w.2 - q.2| < ε := h2.2
          dsimp only [ε] at h1' h2'
          linarith
      · let d := |p.1 - q.1|
        have hd : 0 < d := abs_sub_pos.2 ha
        let M := |p.2 - q.2| + 2
        have hM : 0 < M := by positivity
        let ε := min 1 (d / (2 * M))
        have hε : 0 < ε := lt_min one_pos (div_pos hd (by positivity))
        refine ⟨bdyBall p.1 p.2 ε, bdyBall q.1 q.2 ε, isOpen_bdyBall _ _ _,
          isOpen_bdyBall _ _ _, ⟨rfl, by simp [hε]⟩, ⟨rfl, by simp [hε]⟩, disjoint_left.2 ?_⟩
        rintro z h1 h2
        cases z with
        | bdy w => exact ha (h1.1.symm.trans h2.1)
        | upper w =>
          have hypos : (0 : ℝ) < w.2 := w.2.property
          have hdiff : |(w.1 - p.1) / (w.2 : ℝ) - (w.1 - q.1) / (w.2 : ℝ)| = d / (w.2 : ℝ) := by
            have : (w.1 - p.1) / (w.2 : ℝ) - (w.1 - q.1) / (w.2 : ℝ) = (q.1 - p.1) / (w.2 : ℝ) :=
              by ring
            rw [this, abs_div, abs_of_pos hypos, abs_sub_comm]
          have hle1 : |(w.1 - p.1) / (w.2 : ℝ) - (w.1 - q.1) / (w.2 : ℝ)| ≤
              |(w.1 - p.1) / (w.2 : ℝ) - p.2| + |p.2 - q.2| + |(w.1 - q.1) / (w.2 : ℝ) - q.2| := by
            have t1 := abs_sub_le ((w.1 - p.1) / (w.2 : ℝ)) p.2 ((w.1 - q.1) / (w.2 : ℝ))
            have t2 := abs_sub_le p.2 q.2 ((w.1 - q.1) / (w.2 : ℝ))
            rw [abs_sub_comm q.2] at t2
            linarith
          have hle2 : d / (w.2 : ℝ) < M := by
            rw [← hdiff]
            have hε1 : ε ≤ 1 := min_le_left _ _
            linarith [h1.2, h2.2]
          have hlt3 : d < M * (w.2 : ℝ) := (div_lt_iff₀ hypos).1 hle2
          have hwy : (w.2 : ℝ) < d / (2 * M) := h1.1.trans_le (min_le_right _ _)
          have hlt4 : M * (w.2 : ℝ) < d / 2 := by
            have := mul_lt_mul_of_pos_left hwy hM
            have hsimp : M * (d / (2 * M)) = d / 2 := by field_simp
            linarith
          linarith

/-- `PrueferHalfPlane` is weakly locally compact (in fact locally compact). -/
theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace PrueferHalfPlane := by
  have _ : LocallyCompactSpace (Ioi (0 : ℝ)) := isOpen_Ioi.locallyCompactSpace
  refine ⟨fun z ↦ ?_⟩
  cases z with
  | upper p =>
    obtain ⟨K, hKc, hKn⟩ :=
      (inferInstance : WeaklyLocallyCompactSpace (ℝ × Ioi (0 : ℝ))).exists_compact_mem_nhds p
    exact ⟨upper '' K, hKc.image isOpenEmbedding_upper.continuous,
      isOpenEmbedding_upper.isOpenMap.image_mem_nhds hKn⟩
  | bdy q =>
    let K₀ : Set (ℝ × Ici (0 : ℝ)) := Icc (q.2 - 1) (q.2 + 1) ×ˢ
      (Subtype.val ⁻¹' Icc (0 : ℝ) 1)
    have hK₀ : IsCompact K₀ :=
      isCompact_Icc.prod (IsInducing.subtypeVal.isCompact_preimage' isCompact_Icc
        (fun r hr ↦ ⟨⟨r, hr.1⟩, rfl⟩))
    refine ⟨chart q.1 '' K₀, hK₀.image (continuous_chart q.1), ?_⟩
    refine mem_of_superset ((isOpen_bdyBall q.1 q.2 1).mem_nhds ⟨rfl, by simp⟩) ?_
    rintro z hz
    cases z with
    | upper p =>
      have hppos : (0 : ℝ) < (p.2 : ℝ) := p.2.property
      refine ⟨((p.1 - q.1) / (p.2 : ℝ), ⟨p.2, hppos.le⟩),
        ⟨?_, ⟨hppos.le, hz.1.le⟩⟩, ?_⟩
      · constructor <;> linarith [(abs_lt.1 hz.2).1, (abs_lt.1 hz.2).2]
      · simp only [chart, hppos, ↓reduceDIte]
        congr 1
        refine Prod.ext ?_ rfl
        have hne : (p.2 : ℝ) ≠ 0 := ne_of_gt hppos
        change q.1 + (p.1 - q.1) / (p.2 : ℝ) * (p.2 : ℝ) = p.1
        rw [div_mul_cancel₀ _ hne, add_sub_cancel]
    | bdy w =>
      obtain ⟨hw1, hw2⟩ := hz
      refine ⟨(w.2, ⟨0, le_rfl⟩), ⟨?_, ⟨le_rfl, zero_le_one⟩⟩, ?_⟩
      · constructor <;> linarith [(abs_lt.1 hw2).1, (abs_lt.1 hw2).2]
      · simp only [chart, lt_irrefl, ↓reduceDIte]
        congr 1
        exact Prod.ext hw1.symm rfl

/-- `PrueferHalfPlane` is completely regular (being locally compact Hausdorff). -/
theorem completelyRegularSpace : CompletelyRegularSpace PrueferHalfPlane := by
  have _ : T2Space PrueferHalfPlane := t2Space
  have _ : WeaklyLocallyCompactSpace PrueferHalfPlane := weaklyLocallyCompactSpace
  have _ : LocallyCompactSpace PrueferHalfPlane := inferInstance
  have _ : T3Space PrueferHalfPlane := inferInstance
  have _ : LocallyCompactSpace (OnePoint PrueferHalfPlane) := inferInstance
  have hT2 : T2Space (OnePoint PrueferHalfPlane) := inferInstance
  have _ : NormalSpace (OnePoint PrueferHalfPlane) := inferInstance
  have _ : CompletelyRegularSpace (OnePoint PrueferHalfPlane) := inferInstance
  exact OnePoint.isOpenEmbedding_coe.isEmbedding.isInducing.completelyRegularSpace

/-- `PrueferHalfPlane` is first countable. -/
theorem firstCountableTopology : FirstCountableTopology PrueferHalfPlane := by
  refine ⟨fun z ↦ ?_⟩
  cases z with
  | upper p =>
    obtain ⟨s, hs⟩ := Filter.isCountablyGenerated_iff_exists_antitone_basis.1
      ((inferInstance : FirstCountableTopology (ℝ × Ioi (0 : ℝ))).nhds_generated_countable p)
    rw [← isOpenEmbedding_upper.map_nhds_eq p]
    exact (hs.toHasBasis.map upper).isCountablyGenerated
  | bdy q =>
    have hbas : (𝓝 (bdy q : PrueferHalfPlane)).HasBasis (fun _ : ℕ ↦ True)
        (fun n : ℕ ↦ bdyBall q.1 q.2 (1 / ((n : ℝ) + 1))) := by
      refine ⟨fun U ↦ ?_⟩
      constructor
      · intro hU
        obtain ⟨U₀, hU₀U, hU₀o, hqU₀⟩ := mem_nhds_iff.1 hU
        obtain ⟨ε, hε, hsub⟩ := hU₀o.2 q.1 q.2 hqU₀
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
        refine ⟨n, trivial, fun z hz ↦ hU₀U (hsub ?_)⟩
        cases z with
        | upper p => exact ⟨hz.1.trans hn, hz.2.trans hn⟩
        | bdy w => exact ⟨hz.1, hz.2.trans hn⟩
      · rintro ⟨n, -, hsub⟩
        refine mem_of_superset ((isOpen_bdyBall q.1 q.2 _).mem_nhds ?_) hsub
        exact ⟨rfl, by rw [sub_self, abs_zero]; positivity⟩
    exact hbas.isCountablyGenerated

/-- The upper half-plane is dense in `PrueferHalfPlane`. -/
theorem denseRange_upper : DenseRange upper := by
  intro z
  rw [mem_closure_iff]
  intro U hUo hzU
  cases z with
  | upper p => exact ⟨upper p, hzU, mem_range_self p⟩
  | bdy q =>
    obtain ⟨ε, hε, hsub⟩ := hUo.2 q.1 q.2 hzU
    let y : ℝ := ε / 2
    have hy : 0 < y := half_pos hε
    let p : ℝ × Ioi (0 : ℝ) := (q.1 + q.2 * y, ⟨y, hy⟩)
    refine ⟨upper p, hsub ?_, mem_range_self p⟩
    refine ⟨by dsimp only [p, y]; linarith, ?_⟩
    have hdiv : (q.1 + q.2 * y - q.1) / y = q.2 := by
      rw [add_sub_cancel_left, mul_div_cancel_right₀ _ (ne_of_gt hy)]
    dsimp only [p]
    rw [hdiv, sub_self, abs_zero]
    exact hε

/-- `PrueferHalfPlane` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace PrueferHalfPlane := by
  have _ : PreconnectedSpace (Ioi (0 : ℝ)) :=
    isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioi
  have _ : PreconnectedSpace (ℝ × Ioi (0 : ℝ)) := inferInstance
  exact denseRange_upper.preconnectedSpace isOpenEmbedding_upper.continuous

/-- `PrueferHalfPlane` is separable. -/
theorem separableSpace : TopologicalSpace.SeparableSpace PrueferHalfPlane :=
  denseRange_upper.separableSpace isOpenEmbedding_upper.continuous

/-- `PrueferHalfPlane` is not `σ`-compact, as `{bdy (a, 0) | a : ℝ}` is an uncountable closed
discrete subset. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace PrueferHalfPlane := by
  intro hsc
  let D : Set PrueferHalfPlane := range fun a : ℝ ↦ bdy (a, (0 : ℝ))
  have hDc : IsClosed D := by
    rw [← isOpen_compl_iff]
    refine ⟨?_, fun a r hr ↦ ?_⟩
    · have heq : upper ⁻¹' Dᶜ = univ := by
        ext p
        simp only [mem_preimage, mem_compl_iff, mem_univ, iff_true]
        rintro ⟨a, h⟩; cases h
      rw [heq]; exact isOpen_univ
    · have hr0 : r ≠ 0 := fun h ↦ hr ⟨a, by simp only [h]⟩
      refine ⟨|r|, abs_pos.2 hr0, fun z hz hmem ↦ ?_⟩
      obtain ⟨b, rfl⟩ := hmem
      have : |(0 : ℝ) - r| < |r| := hz.2
      simp only [zero_sub, abs_neg, lt_self_iff_false] at this
  have hDdisc : ∀ a : ℝ, bdyBall a 0 1 ∩ D = {bdy (a, 0)} := fun a ↦ by
    ext z
    simp only [mem_inter_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hb, ⟨b, rfl⟩⟩
      have hba : b = a := hb.1
      subst hba; rfl
    · rintro rfl
      exact ⟨⟨rfl, by simp only [sub_self, abs_zero, zero_lt_one]⟩, ⟨a, rfl⟩⟩
  obtain ⟨K, hKcomp, hKcov⟩ := hsc.isSigmaCompact_univ
  have hfin : ∀ n, (K n ∩ D).Finite := fun n ↦ by
    have hKc : IsCompact (K n ∩ D) := (hKcomp n).inter_right hDc
    obtain ⟨t, ht⟩ := hKc.elim_finite_subcover (fun a : ℝ ↦ bdyBall a 0 1)
      (fun a ↦ isOpen_bdyBall a 0 1)
      (fun z hz ↦ by
        obtain ⟨a, rfl⟩ := hz.2
        exact mem_iUnion.2 ⟨a, ⟨rfl, by simp only [sub_self, abs_zero, zero_lt_one]⟩⟩)
    refine (t.finite_toSet.image fun a : ℝ ↦ bdy (a, (0 : ℝ))).subset ?_
    intro z hz
    obtain ⟨a, ha, hza⟩ := mem_iUnion₂.1 (ht hz)
    have hmem : z ∈ bdyBall a 0 1 ∩ D := ⟨hza, hz.2⟩
    rw [hDdisc a, mem_singleton_iff] at hmem
    exact ⟨a, ha, hmem.symm⟩
  have hDcnt : D.Countable := by
    have heq : D = ⋃ n, (K n ∩ D) := by
      ext z
      simp only [mem_iUnion, mem_inter_iff]
      exact ⟨fun hz ↦ let ⟨n, hn⟩ := mem_iUnion.1 (hKcov ▸ mem_univ z); ⟨n, hn, hz⟩,
        fun ⟨_, _, hz⟩ ↦ hz⟩
    rw [heq]
    exact countable_iUnion fun n ↦ (hfin n).countable
  have hRcnt : (univ : Set ℝ).Countable := by
    have hinj : Injective (fun a : ℝ ↦ bdy (a, (0 : ℝ))) := fun a b h ↦ by
      injection h with h'; exact congrArg Prod.fst h'
    have hpre : ((fun a : ℝ ↦ bdy (a, (0 : ℝ))) ⁻¹' D) = univ :=
      eq_univ_of_forall fun a ↦ ⟨a, rfl⟩
    exact hpre ▸ hDcnt.preimage hinj
  exact Cardinal.not_countable_real hRcnt

end PrueferHalfPlane

/-! ## 6. `BetaHalfLine.Punctured` and `BetaHalfLine.BetaHalfLineProduct` (`TBE-OP-5299`,
`TBE-OP-5268`) -/

namespace BetaHalfLine

/-- The closed half-line `[0, ∞)`. -/
abbrev HalfLine : Type := Ici (0 : ℝ)

/-- The Stone–Čech compactification `β[0, ∞)`. -/
abbrev BetaHalf : Type := StoneCech HalfLine

private theorem isEmbedding_stoneCechUnit : IsEmbedding (stoneCechUnit : HalfLine → BetaHalf) := by
  refine ⟨⟨?_⟩, ?_⟩
  · refine le_antisymm continuous_stoneCechUnit.le_induced ?_
    intro U hU
    rw [isOpen_induced_iff]
    have hopen : ∀ x ∈ U, ∃ V : Set BetaHalf, IsOpen V ∧
        stoneCechUnit x ∈ V ∧ stoneCechUnit ⁻¹' V ⊆ U := fun x hx ↦ by
      obtain ⟨f, hf, hfx, hfc⟩ := CompletelyRegularSpace.completely_regular x Uᶜ
        hU.isClosed_compl (by simpa only [mem_compl_iff, not_not] using hx)
      let F : BetaHalf → unitInterval := stoneCechExtend hf
      refine ⟨F ⁻¹' Iio (⟨1 / 2, by norm_num, by norm_num⟩ : unitInterval),
        isOpen_Iio.preimage (continuous_stoneCechExtend hf), ?_, ?_⟩
      · change F (stoneCechUnit x) < (⟨1 / 2, by norm_num, by norm_num⟩ : unitInterval)
        have hFx : F (stoneCechUnit x) = f x := congrFun (stoneCechExtend_extends hf) x
        rw [hFx, hfx]
        change (0 : ℝ) < 1 / 2; norm_num
      · intro y hy
        by_contra hny
        have hFy : F (stoneCechUnit y) = f y := congrFun (stoneCechExtend_extends hf) y
        have h1 : f y = 1 := hfc hny
        change F (stoneCechUnit y) < (⟨1 / 2, by norm_num, by norm_num⟩ : unitInterval) at hy
        rw [hFy, h1] at hy
        change (1 : ℝ) < 1 / 2 at hy
        linarith
    choose V hVo hxV hVsub using hopen
    refine ⟨⋃ x : U, V x.val x.property, isOpen_iUnion fun x ↦ hVo x.val x.property, ?_⟩
    ext y
    simp only [preimage_iUnion, mem_iUnion]
    constructor
    · rintro ⟨x, hx⟩; exact hVsub x.val x.property hx
    · intro hy; exact ⟨⟨y, hy⟩, hxV y hy⟩
  · intro x y hxy
    by_contra hne
    obtain ⟨f, hf, hfx, hfy⟩ := CompletelyRegularSpace.completely_regular x {y}
      isClosed_singleton (by simpa only [mem_singleton_iff] using hne)
    have h1 := congrArg (stoneCechExtend hf) hxy
    have hx' : stoneCechExtend hf (stoneCechUnit x) = f x :=
      congrFun (stoneCechExtend_extends hf) x
    have hy' : stoneCechExtend hf (stoneCechUnit y) = f y :=
      congrFun (stoneCechExtend_extends hf) y
    rw [hx', hy', hfx, hfy rfl] at h1
    exact zero_ne_one h1

/-- There exists a point in the remainder `β[0, ∞) \ [0, ∞)`. -/
theorem exists_remainder_point :
    ∃ p : BetaHalf, p ∉ range (stoneCechUnit : HalfLine → BetaHalf) := by
  by_contra hall
  push Not at hall
  have _ : CompactSpace HalfLine := by
    let e : HalfLine ≃ₜ BetaHalf :=
      (Equiv.ofBijective stoneCechUnit
        ⟨isEmbedding_stoneCechUnit.injective, hall⟩).toHomeomorphOfIsInducing
        isEmbedding_stoneCechUnit.isInducing
    exact e.symm.compactSpace
  have hbdd := ((isCompact_univ (X := HalfLine)).image continuous_subtypeVal).isBounded
  obtain ⟨R, hR⟩ := (Metric.isBounded_iff_subset_closedBall (0 : ℝ)).1 hbdd
  have hmem : (max R 0 + 1 : ℝ) ∈ Metric.closedBall (0 : ℝ) R :=
    hR ⟨⟨max R 0 + 1, by change (0 : ℝ) ≤ max R 0 + 1; linarith [le_max_right R 0]⟩,
      mem_univ _, rfl⟩
  rw [Metric.mem_closedBall, Real.dist_eq, sub_zero,
    abs_of_pos (by linarith [le_max_right R 0])] at hmem
  linarith [le_max_left R 0]

/-- A fixed point in the remainder `β[0, ∞) \ [0, ∞)`. -/
def remPt : BetaHalf := Classical.choose exists_remainder_point

/-- `remPt` lies outside the embedded half-line `[0, ∞)`. -/
theorem remPt_notMem_range : remPt ∉ range (stoneCechUnit : HalfLine → BetaHalf) :=
  Classical.choose_spec exists_remainder_point

/-- The punctured Stone–Čech compactification `β[0, ∞) \ {remPt}`. -/
abbrev Punctured : Type := ↥({remPt}ᶜ : Set BetaHalf)

/-- A countable union of preimages of closures disjoint from `[0, k]` is closed in `[0, ∞)`. -/
private theorem isClosed_iUnion_preimage_closure (s : ℕ → Set BetaHalf)
    (hs : ∀ k, Disjoint (closure (s k))
      (stoneCechUnit '' (Subtype.val ⁻¹' Icc (0 : ℝ) (k : ℝ)))) :
    IsClosed (⋃ k : ℕ, stoneCechUnit ⁻¹' closure (s k)) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨N, hN⟩ := exists_nat_gt (x : ℝ)
  let W : Set HalfLine := Subtype.val ⁻¹' Iio (N : ℝ)
  have hWo : IsOpen W := isOpen_Iio.preimage continuous_subtypeVal
  have hxW : x ∈ W := hN
  let finClosed : Set HalfLine := ⋃ k ∈ Finset.range N, stoneCechUnit ⁻¹' closure (s k)
  have hfc : IsClosed finClosed :=
    isClosed_biUnion_finset fun k _ ↦ isClosed_closure.preimage continuous_stoneCechUnit
  have hxnot : x ∉ finClosed := fun h ↦ by
    obtain ⟨k, _, hk⟩ := mem_iUnion₂.1 h
    exact hx (mem_iUnion.2 ⟨k, hk⟩)
  refine mem_of_superset ((hWo.inter hfc.isOpen_compl).mem_nhds ⟨hxW, hxnot⟩) ?_
  rintro y ⟨hyW, hyfin⟩ hyU
  obtain ⟨k, hyk⟩ := mem_iUnion.1 hyU
  by_cases hkN : k < N
  · exact hyfin (mem_iUnion₂.2 ⟨k, Finset.mem_range.2 hkN, hyk⟩)
  · have hle : (y : ℝ) ≤ (k : ℝ) := (le_of_lt hyW).trans (by exact_mod_cast not_lt.1 hkN)
    exact disjoint_left.1 (hs k) hyk ⟨y, ⟨y.property, hle⟩, rfl⟩

/-- No injective sequence in `β[0, ∞) \ {remPt}` converges to `remPt`. -/
theorem not_tendsto_remPt_of_injective {u : ℕ → BetaHalf} (_hinj : Injective u)
    (hne : ∀ n, u n ≠ remPt) : ¬Tendsto u atTop (𝓝 remPt) := by
  intro htend
  let K : ℕ → Set BetaHalf := fun n ↦ stoneCechUnit '' (Subtype.val ⁻¹' Icc (0 : ℝ) (n : ℝ))
  have hKc : ∀ n, IsClosed (K n) := fun n ↦ by
    have hcomp : IsCompact (Subtype.val ⁻¹' Icc (0 : ℝ) (n : ℝ) : Set HalfLine) :=
      IsInducing.subtypeVal.isCompact_preimage' isCompact_Icc
        (fun r hr ↦ ⟨⟨r, hr.1⟩, rfl⟩)
    exact (hcomp.image continuous_stoneCechUnit).isClosed
  have hremK : ∀ n, remPt ∉ K n := fun n ⟨x, _, hx⟩ ↦ remPt_notMem_range ⟨x, hx⟩
  have hbuild : ∀ (k N : ℕ) (S : Set BetaHalf), IsClosed S → remPt ∉ S →
      ∃ m > N, ∃ U : Set BetaHalf, IsOpen U ∧ u m ∈ U ∧ remPt ∉ closure U ∧
        Disjoint (closure U) (S ∪ K k) := fun k N S hSc hremS ↦ by
    have hclosed : IsClosed (S ∪ K k) := hSc.union (hKc k)
    have hrem : remPt ∉ S ∪ K k := fun h ↦ h.elim hremS (hremK k)
    obtain ⟨M, hM⟩ := Filter.eventually_atTop.1
      (htend.eventually (hclosed.isOpen_compl.mem_nhds hrem))
    let m : ℕ := max M (N + 1)
    have hmN : m > N := lt_of_lt_of_le (Nat.lt_succ_self N) (le_max_right M (N + 1))
    have hm : u m ∉ S ∪ K k := hM m (le_max_left M (N + 1))
    have hclosed2 : IsClosed ((S ∪ K k) ∪ {remPt}) := hclosed.union isClosed_singleton
    have hnot : u m ∉ (S ∪ K k) ∪ {remPt} := fun h ↦ h.elim hm (hne m)
    obtain ⟨U, V, hUo, hVo, huU, hKV, hdisj⟩ := normal_separation isClosed_singleton hclosed2
      (disjoint_singleton_left.2 hnot)
    refine ⟨m, hmN, U, hUo, huU rfl, ?_, ?_⟩
    · intro hcl
      exact disjoint_left.1 (hdisj.closure_left hVo) hcl (hKV (Or.inr rfl))
    · exact (hdisj.closure_left hVo).mono_right (subset_union_left.trans hKV)
  let seqType (k : ℕ) := {p : ℕ × Set BetaHalf //
      IsOpen p.2 ∧ u p.1 ∈ p.2 ∧ remPt ∉ closure p.2 ∧ Disjoint (closure p.2) (K k)}
  let seqAux : ∀ k : ℕ, {f : Fin (k + 1) → ℕ × Set BetaHalf //
      (∀ j : Fin (k + 1), IsOpen (f j).2 ∧ u (f j).1 ∈ (f j).2 ∧
        remPt ∉ closure (f j).2 ∧ Disjoint (closure (f j).2) (K j)) ∧
      (∀ i j : Fin (k + 1), i < j → (f i).1 < (f j).1 ∧
        Disjoint (closure (f i).2) (closure (f j).2))} :=
    Nat.rec
      (let h := hbuild 0 0 ∅ isClosed_empty (notMem_empty _)
       let hs := Classical.choose_spec (Classical.choose_spec h).2
       ⟨fun _ ↦ (Classical.choose h, Classical.choose (Classical.choose_spec h).2),
        fun j ↦ by
          have hj : (j : ℕ) = 0 := Fin.eq_zero j ▸ rfl
          rw [hj]
          exact ⟨hs.1, hs.2.1, hs.2.2.1, hs.2.2.2.mono_right subset_union_right⟩,
        fun i j hij ↦ absurd ((Fin.eq_zero i).trans (Fin.eq_zero j).symm) (ne_of_lt hij)⟩)
      (fun k prev ↦
        let f := prev.val
        have hf1 := prev.property.1
        have hf2 := prev.property.2
        let S : Set BetaHalf := ⋃ j : Fin (k + 1), closure (f j).2
        have hSc : IsClosed S := isClosed_iUnion_of_finite fun _ ↦ isClosed_closure
        have hremS : remPt ∉ S := fun h ↦ by
          obtain ⟨j, hj⟩ := mem_iUnion.1 h
          exact (hf1 j).2.2.1 hj
        let h := hbuild (k + 1) (f (Fin.last k)).1 S hSc hremS
        let m := Classical.choose h
        let U := Classical.choose (Classical.choose_spec h).2
        have hmgt : (f (Fin.last k)).1 < m := (Classical.choose_spec h).1
        have hs := Classical.choose_spec (Classical.choose_spec h).2
        ⟨Fin.snoc f (m, U),
          fun j ↦ by
            refine Fin.lastCases ?_ (fun i ↦ ?_) j
            · simp only [Fin.snoc_last, Fin.val_last]
              exact ⟨hs.1, hs.2.1, hs.2.2.1, hs.2.2.2.mono_right subset_union_right⟩
            · simp only [Fin.snoc_castSucc, Fin.val_castSucc]
              exact hf1 i,
          fun i j hij ↦ by
            revert hij
            refine Fin.lastCases ?_ (fun j' ↦ ?_) j
            · refine Fin.lastCases (fun h ↦ (lt_irrefl _ h).elim) (fun i' _ ↦ ?_) i
              simp only [Fin.snoc_castSucc, Fin.snoc_last]
              have hi_le : (f i').1 ≤ (f (Fin.last k)).1 := by
                rcases lt_or_eq_of_le (Fin.le_last i') with hlt | heq
                · exact (hf2 i' (Fin.last k) hlt).1.le
                · rw [heq]
              exact ⟨hi_le.trans_lt hmgt,
                (hs.2.2.2.mono_right ((subset_iUnion (fun l : Fin (k + 1) ↦ closure (f l).2)
                  i').trans subset_union_left)).symm⟩
            · refine Fin.lastCases (fun h ↦ ?_) (fun i' hij' ↦ ?_) i
              · exact absurd h (not_lt.2 (Fin.le_last _))
              · simp only [Fin.snoc_castSucc]
                exact hf2 i' j' (Fin.castSucc_lt_castSucc_iff.1 hij')⟩)
  have hseqAux_cast : ∀ k (j : Fin (k + 1)),
      (seqAux (k + 1)).val j.castSucc = (seqAux k).val j := fun k j ↦ by
    simp only [Nat.succ_eq_add_one, Nat.zero_eq, Nat.reduceAdd, gt_iff_lt, empty_subset,
        sup_of_le_right, disjoint_sup_right, disjoint_iUnion_right, Fin.snoc_castSucc, seqAux]
  have hseqAux_eq : ∀ {a b : ℕ} (h : a ≤ b),
      (seqAux b).val ⟨a, Nat.lt_succ_of_le h⟩ = (seqAux a).val (Fin.last a) := by
    intro a b h
    induction h with
    | refl => rfl
    | @step m hle ih =>
      have := hseqAux_cast m ⟨a, Nat.lt_succ_of_le hle⟩
      exact this.trans ih
  let idx : ℕ → ℕ := fun k ↦ ((seqAux k).val (Fin.last k)).1
  let U : ℕ → Set BetaHalf := fun k ↦ ((seqAux k).val (Fin.last k)).2
  have hUo : ∀ k, IsOpen (U k) := fun k ↦ ((seqAux k).property.1 (Fin.last k)).1
  have huU : ∀ k, u (idx k) ∈ U k := fun k ↦ ((seqAux k).property.1 (Fin.last k)).2.1
  have hdisjK : ∀ k, Disjoint (closure (U k)) (K k) := fun k ↦ by
    have := ((seqAux k).property.1 (Fin.last k)).2.2.2
    simpa only [Fin.val_last] using this
  have hidx_mono : StrictMono idx := strictMono_nat_of_lt_succ fun k ↦ by
    have hlt := ((seqAux (k + 1)).property.2 (Fin.last k).castSucc (Fin.last (k + 1))
      (Fin.castSucc_lt_last _)).1
    rwa [hseqAux_cast k (Fin.last k)] at hlt
  have hdisjU : Pairwise fun i j ↦ Disjoint (closure (U i)) (closure (U j)) := by
    intro i j hij
    wlog hlt : i < j generalizing i j
    · exact (this hij.symm (lt_of_le_of_ne (not_lt.1 hlt) hij.symm)).symm
    have hd := ((seqAux j).property.2 ⟨i, Nat.lt_succ_of_lt hlt⟩ (Fin.last j)
      (by simpa only [Fin.lt_def, Fin.val_last] using hlt)).2
    rwa [hseqAux_eq hlt.le] at hd
  let F₀ : Set HalfLine := ⋃ k : ℕ, stoneCechUnit ⁻¹' closure (U (2 * k))
  let F₁ : Set HalfLine := ⋃ k : ℕ, stoneCechUnit ⁻¹' closure (U (2 * k + 1))
  have hF₀c : IsClosed F₀ := isClosed_iUnion_preimage_closure (fun k ↦ U (2 * k)) fun k ↦
    (hdisjK (2 * k)).mono_right (by
      rintro z ⟨x, hx, rfl⟩
      exact ⟨x, ⟨hx.1, hx.2.trans (by exact_mod_cast Nat.le_mul_of_pos_left k two_pos)⟩, rfl⟩)
  have hF₁c : IsClosed F₁ := isClosed_iUnion_preimage_closure (fun k ↦ U (2 * k + 1)) fun k ↦
    (hdisjK (2 * k + 1)).mono_right (by
      rintro z ⟨x, hx, rfl⟩
      exact ⟨x, ⟨hx.1, hx.2.trans (by exact_mod_cast (by omega : k ≤ 2 * k + 1))⟩, rfl⟩)
  have hFdisj : Disjoint F₀ F₁ := by
    rw [disjoint_left]
    intro x h0 h1
    obtain ⟨k, hk⟩ := mem_iUnion.1 h0
    obtain ⟨l, hl⟩ := mem_iUnion.1 h1
    exact disjoint_left.1 (hdisjU (by omega : 2 * k ≠ 2 * l + 1)) hk hl
  obtain ⟨g, hg0, hg1, hg01⟩ := exists_continuous_zero_one_of_isClosed hF₀c hF₁c hFdisj
  let gI : HalfLine → unitInterval := fun x ↦ ⟨g x, hg01 x⟩
  have hgIcont : Continuous gI := g.continuous.subtype_mk _
  let G : BetaHalf → unitInterval := stoneCechExtend hgIcont
  have hGcont : Continuous G := continuous_stoneCechExtend hgIcont
  have hGeven : ∀ k : ℕ, G (u (idx (2 * k))) = 0 := fun k ↦ by
    have hcl : u (idx (2 * k)) ∈
        closure (stoneCechUnit '' (stoneCechUnit ⁻¹' closure (U (2 * k)))) := by
      rw [mem_closure_iff]
      intro O hOo huO
      have hnonempty : (O ∩ U (2 * k)).Nonempty := ⟨u (idx (2 * k)), huO, huU (2 * k)⟩
      obtain ⟨z, hz, ⟨x, rfl⟩⟩ :=
        denseRange_stoneCechUnit.inter_open_nonempty (O ∩ U (2 * k)) (hOo.inter (hUo _)) hnonempty
      exact ⟨stoneCechUnit x, hz.1, ⟨x, subset_closure hz.2, rfl⟩⟩
    have hsub : stoneCechUnit '' (stoneCechUnit ⁻¹' closure (U (2 * k))) ⊆ G ⁻¹' {0} := by
      rintro _ ⟨x, hx, rfl⟩
      change G (stoneCechUnit x) = 0
      ext
      have hGx : G (stoneCechUnit x) = gI x := congrFun (stoneCechExtend_extends hgIcont) x
      change (G (stoneCechUnit x) : ℝ) = 0
      rw [hGx]
      exact hg0 (mem_iUnion.2 ⟨k, hx⟩)
    exact closure_minimal hsub (isClosed_singleton.preimage hGcont) hcl
  have hGodd : ∀ k : ℕ, G (u (idx (2 * k + 1))) = 1 := fun k ↦ by
    have hcl : u (idx (2 * k + 1)) ∈
        closure (stoneCechUnit '' (stoneCechUnit ⁻¹' closure (U (2 * k + 1)))) := by
      rw [mem_closure_iff]
      intro O hOo huO
      have hnonempty : (O ∩ U (2 * k + 1)).Nonempty :=
        ⟨u (idx (2 * k + 1)), huO, huU (2 * k + 1)⟩
      obtain ⟨z, hz, ⟨x, rfl⟩⟩ :=
        denseRange_stoneCechUnit.inter_open_nonempty (O ∩ U (2 * k + 1))
          (hOo.inter (hUo _)) hnonempty
      exact ⟨stoneCechUnit x, hz.1, ⟨x, subset_closure hz.2, rfl⟩⟩
    have hsub : stoneCechUnit '' (stoneCechUnit ⁻¹' closure (U (2 * k + 1))) ⊆ G ⁻¹' {1} := by
      rintro _ ⟨x, hx, rfl⟩
      change G (stoneCechUnit x) = 1
      ext
      have hGx : G (stoneCechUnit x) = gI x := congrFun (stoneCechExtend_extends hgIcont) x
      change (G (stoneCechUnit x) : ℝ) = 1
      rw [hGx]
      exact hg1 (mem_iUnion.2 ⟨k, hx⟩)
    exact closure_minimal hsub (isClosed_singleton.preimage hGcont) hcl
  have hidx_tend : Tendsto idx atTop atTop := hidx_mono.tendsto_atTop
  have h1 : Tendsto (fun k ↦ G (u (idx (2 * k)))) atTop (𝓝 (G remPt)) :=
    (hGcont.tendsto remPt).comp (htend.comp (hidx_tend.comp (tendsto_atTop_mono (fun k : ℕ ↦
      show k ≤ 2 * k by omega) tendsto_id)))
  have h2 : Tendsto (fun k ↦ G (u (idx (2 * k + 1)))) atTop (𝓝 (G remPt)) :=
    (hGcont.tendsto remPt).comp (htend.comp (hidx_tend.comp (tendsto_atTop_mono (fun k : ℕ ↦
      show k ≤ 2 * k + 1 by omega) tendsto_id)))
  have hz0 : G remPt = 0 :=
    tendsto_nhds_unique h1 (tendsto_const_nhds.congr fun k ↦ (hGeven k).symm)
  have hz1 : G remPt = 1 :=
    tendsto_nhds_unique h2 (tendsto_const_nhds.congr fun k ↦ (hGodd k).symm)
  exact zero_ne_one (hz0.symm.trans hz1)

/-- `Punctured = β[0, ∞) \ {remPt}` is countably compact. -/
theorem countablyCompactSpace_punctured : CountablyCompactSpace Punctured := by
  classical
  refine ⟨IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_⟩
  by_contra hno
  push Not at hno
  have hcl_eq : ∀ x : BetaHalf, MapClusterPt x atTop (fun n ↦ (u n).val) → x = remPt :=
    fun x hx ↦ by
      by_contra hne
      have hx' : MapClusterPt (⟨x, hne⟩ : Punctured) atTop u := by
        rw [MapClusterPt, clusterPt_iff_frequently] at hx ⊢
        intro S hS
        have hnhds_eq : 𝓝 (⟨x, hne⟩ : Punctured) =
            Filter.comap (Subtype.val : Punctured → BetaHalf) (𝓝 x) := nhds_subtype_eq_comap
        have hcomap : S ∈ Filter.comap (Subtype.val : Punctured → BetaHalf) (𝓝 x) :=
          hnhds_eq ▸ hS
        obtain ⟨T, hT, hTsub⟩ := Filter.mem_comap.1 hcomap
        have hfreq := hx T hT
        rw [Filter.frequently_map] at hfreq ⊢
        exact hfreq.mono fun n hn ↦ hTsub hn
      exact hno ⟨x, hne⟩ (mem_univ _) hx'
  have htend : Tendsto (fun n ↦ (u n).val) atTop (𝓝 remPt) := by
    rw [tendsto_iff_forall_eventually_mem]
    intro S hS
    obtain ⟨U, hUS, hUo, hremU⟩ := mem_nhds_iff.1 hS
    by_contra hnot
    rw [Filter.not_eventually] at hnot
    have hinf : {n : ℕ | (u n).val ∉ U}.Infinite := by
      rw [Set.infinite_iff_exists_gt]
      intro N
      obtain ⟨m, hm, hmu⟩ := Filter.frequently_atTop.1 hnot (N + 1)
      exact ⟨m, fun h ↦ hmu (hUS h), by omega⟩
    let φ : ℕ → ℕ := Nat.nth (fun n ↦ (u n).val ∉ U)
    have hφ : StrictMono φ := Nat.nth_strictMono hinf
    have hmem : ∀ k, (u (φ k)).val ∉ U := Nat.nth_mem_of_infinite hinf
    obtain ⟨x, hxU, hcl⟩ :=
      (isCompact_univ.inter_right hUo.isClosed_compl).isCountablyCompact.seq_clusterPt
        (fun k ↦ (u (φ k)).val) (Eventually.of_forall fun k ↦ ⟨mem_univ _, hmem k⟩)
    have hcl_u : MapClusterPt x atTop (fun n ↦ (u n).val) := by
      rw [MapClusterPt] at hcl ⊢
      exact hcl.mono (by
        change Filter.map ((fun n ↦ (u n).val) ∘ φ) atTop ≤ _
        rw [← Filter.map_map]
        exact Filter.map_mono hφ.tendsto_atTop)
    have hxrem := hcl_eq x hcl_u
    exact hxU.2 (hxrem ▸ hremU)
  have hinf : (range fun n ↦ (u n).val).Infinite := by
    by_contra hfin
    rw [Set.not_infinite] at hfin
    have _ : Finite (range fun n ↦ (u n).val) := hfin.to_subtype
    obtain ⟨x, hx⟩ := Finite.exists_infinite_fiber (fun n ↦ (⟨(u n).val, mem_range_self n⟩ :
      range fun n ↦ (u n).val))
    have hxinf : ((fun n ↦ (⟨(u n).val, mem_range_self n⟩ : range fun n ↦ (u n).val)) ⁻¹'
        {x}).Infinite := Set.infinite_coe_iff.1 hx
    obtain ⟨n₀, hn₀⟩ := hxinf.nonempty
    have hne : x.val ≠ remPt := by
      have heq : (u n₀).val = x.val := congrArg Subtype.val hn₀
      rw [← heq]; exact (u n₀).property
    have hcl : MapClusterPt x.val atTop (fun n ↦ (u n).val) := by
      rw [MapClusterPt, clusterPt_iff_frequently]
      intro s hs
      rw [Filter.frequently_map, Filter.frequently_atTop]
      intro N
      obtain ⟨m, hm, hmg⟩ := hxinf.exists_gt N
      exact ⟨m, hmg.le, by
        have hxm : (u m).val = x.val := congrArg Subtype.val hm
        rw [hxm]; exact mem_of_mem_nhds hs⟩
    exact hne (hcl_eq x.val hcl)
  have hstep_inj : ∀ (k : ℕ) (S : Finset BetaHalf) (N : ℕ),
      ∃ m > N, (u m).val ∉ S := fun _ S N ↦ by
    have hsub : ((range fun n ↦ (u n).val) \ (S : Set BetaHalf)).Infinite :=
      hinf.sdiff S.finite_toSet
    have hfin2 : (Finset.image (fun n : Fin (N + 1) ↦ (u n).val) Finset.univ :
        Set BetaHalf).Finite := Finset.finite_toSet _
    obtain ⟨_, ⟨⟨m, rfl⟩, hy1⟩, hy2⟩ := (hsub.sdiff hfin2).nonempty
    refine ⟨m, ?_, hy1⟩
    by_contra hle
    exact hy2 (Finset.mem_coe.2 (Finset.mem_image.2 ⟨⟨m, Nat.lt_succ_of_le (not_lt.1 hle)⟩,
      Finset.mem_univ _, rfl⟩))
  let pickAux : ∀ k : ℕ, {f : Fin (k + 1) → ℕ //
      (∀ i j : Fin (k + 1), i < j → f i < f j) ∧
      (∀ i j : Fin (k + 1), i ≠ j → (u (f i)).val ≠ (u (f j)).val)} :=
    Nat.rec
      ⟨fun _ ↦ 0,
        fun i j hij ↦ absurd ((Fin.eq_zero i).trans (Fin.eq_zero j).symm) (ne_of_lt hij),
        fun i j hij ↦ absurd ((Fin.eq_zero i).trans (Fin.eq_zero j).symm) hij⟩
      (fun k prev ↦
        let f := prev.val
        let S : Finset BetaHalf := Finset.image (fun j : Fin (k + 1) ↦ (u (f j)).val) Finset.univ
        let h := hstep_inj k S (f (Fin.last k))
        let m := Classical.choose h
        have hmgt : f (Fin.last k) < m := (Classical.choose_spec h).1
        have hmnot : (u m).val ∉ S := (Classical.choose_spec h).2
        ⟨Fin.snoc f m,
          fun i j hij ↦ by
            revert hij
            refine Fin.lastCases ?_ (fun j' ↦ ?_) j
            · refine Fin.lastCases (fun h ↦ (lt_irrefl _ h).elim) (fun i' _ ↦ ?_) i
              simp only [Fin.snoc_castSucc, Fin.snoc_last]
              rcases lt_or_eq_of_le (Fin.le_last i') with hlt | heq
              · exact (prev.property.1 i' (Fin.last k) hlt).trans hmgt
              · rw [heq]; exact hmgt
            · refine Fin.lastCases (fun h ↦ absurd h (not_lt.2 (Fin.le_last _)))
                (fun i' hij' ↦ ?_) i
              simp only [Fin.snoc_castSucc]
              exact prev.property.1 i' j' (Fin.castSucc_lt_castSucc_iff.1 hij'),
          fun i j hij ↦ by
            revert hij
            refine Fin.lastCases ?_ (fun j' ↦ ?_) j
            · refine Fin.lastCases (fun h ↦ (h rfl).elim) (fun i' _ ↦ ?_) i
              simp only [Fin.snoc_castSucc, Fin.snoc_last]
              intro heq
              exact hmnot (Finset.mem_image.2 ⟨i', Finset.mem_univ _, heq⟩)
            · refine Fin.lastCases (fun _ ↦ ?_) (fun i' hij' ↦ ?_) i
              · simp only [Fin.snoc_castSucc, Fin.snoc_last]
                intro heq
                exact hmnot (Finset.mem_image.2 ⟨j', Finset.mem_univ _, heq.symm⟩)
              · simp only [Fin.snoc_castSucc]
                exact prev.property.2 i' j' fun h ↦ hij' (congrArg Fin.castSucc h)⟩)
  have hpick_cast : ∀ k (j : Fin (k + 1)),
      (pickAux (k + 1)).val j.castSucc = (pickAux k).val j := fun k j ↦ by
    simp only [Nat.succ_eq_add_one, ne_eq, Nat.zero_eq, Nat.reduceAdd, gt_iff_lt, Finset.mem_image,
        Finset.mem_univ, true_and, not_exists, Fin.snoc_castSucc, pickAux]
  have hpick_eq : ∀ {a b : ℕ} (h : a ≤ b),
      (pickAux b).val ⟨a, Nat.lt_succ_of_le h⟩ = (pickAux a).val (Fin.last a) := by
    intro a b h
    induction h with
    | refl => rfl
    | @step m hle ih =>
      exact (hpick_cast m ⟨a, Nat.lt_succ_of_le hle⟩).trans ih
  let pick : ℕ → ℕ := fun k ↦ (pickAux k).val (Fin.last k)
  have hmono : StrictMono pick := strictMono_nat_of_lt_succ fun k ↦ by
    have hlt := (pickAux (k + 1)).property.1 (Fin.last k).castSucc (Fin.last (k + 1))
      (Fin.castSucc_lt_last _)
    rwa [hpick_cast k (Fin.last k)] at hlt
  have hinj : Injective (fun k ↦ (u (pick k)).val) := by
    intro a b hab
    by_contra hne'
    wlog hlt : a < b generalizing a b
    · exact this hab.symm (Ne.symm hne') (lt_of_le_of_ne (not_lt.1 hlt) (Ne.symm hne'))
    have hneq := (pickAux b).property.2 ⟨a, Nat.lt_succ_of_lt hlt⟩ (Fin.last b)
      (by intro h; have := congrArg Fin.val h; exact ne_of_lt hlt this)
    rw [hpick_eq hlt.le] at hneq
    exact hneq hab
  exact not_tendsto_remPt_of_injective hinj (fun k ↦ (u (pick k)).property)
    (htend.comp hmono.tendsto_atTop)

/-- `Punctured` is dense in `BetaHalf`. -/
theorem dense_punctured : Dense ({remPt}ᶜ : Set BetaHalf) :=
  denseRange_stoneCechUnit.mono (by rintro _ ⟨x, rfl⟩ h; exact remPt_notMem_range ⟨x, h⟩)

/-- `Punctured` is preconnected. -/
theorem preconnectedSpace_punctured : PreconnectedSpace Punctured := by
  let f : HalfLine → Punctured := fun x ↦ ⟨stoneCechUnit x, fun h ↦ remPt_notMem_range ⟨x, h⟩⟩
  have hf : Continuous f := continuous_stoneCechUnit.subtype_mk _
  have hd : DenseRange f := by
    rw [DenseRange, Subtype.dense_iff]
    have hrange : Subtype.val '' range f = range (stoneCechUnit : HalfLine → BetaHalf) := by
      ext z
      simp only [mem_image, mem_range, exists_exists_eq_and]
      exact ⟨fun ⟨x, hx⟩ ↦ ⟨x, hx⟩, fun ⟨x, hx⟩ ↦ ⟨x, hx⟩⟩
    rw [hrange]
    exact fun x _ ↦ denseRange_stoneCechUnit x
  have _ : PreconnectedSpace HalfLine := isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ici
  exact hd.preconnectedSpace hf

/-- `Punctured` is separable. -/
theorem separableSpace_punctured : TopologicalSpace.SeparableSpace Punctured := by
  let f : HalfLine → Punctured := fun x ↦ ⟨stoneCechUnit x, fun h ↦ remPt_notMem_range ⟨x, h⟩⟩
  have hf : Continuous f := continuous_stoneCechUnit.subtype_mk _
  have hd : DenseRange f := by
    rw [DenseRange, Subtype.dense_iff]
    have hrange : Subtype.val '' range f = range (stoneCechUnit : HalfLine → BetaHalf) := by
      ext z
      simp only [mem_image, mem_range, exists_exists_eq_and]
      exact ⟨fun ⟨x, hx⟩ ↦ ⟨x, hx⟩, fun ⟨x, hx⟩ ↦ ⟨x, hx⟩⟩
    rw [hrange]
    exact fun x _ ↦ denseRange_stoneCechUnit x
  exact hd.separableSpace hf

/-- `Punctured` is weakly locally compact (open subspace of compact Hausdorff `BetaHalf`). -/
theorem weaklyLocallyCompactSpace_punctured : WeaklyLocallyCompactSpace Punctured := by
  have _ : LocallyCompactSpace Punctured := isClosed_singleton.isOpen_compl.locallyCompactSpace
  infer_instance

/-- `Punctured` is not compact, hence not Lindelöf. -/
theorem not_lindelofSpace_punctured : ¬LindelofSpace Punctured := by
  intro hL
  have _ : CountablyCompactSpace Punctured := countablyCompactSpace_punctured
  have hcomp : IsCompact ({remPt}ᶜ : Set BetaHalf) := by
    rw [isCompact_iff_compactSpace]
    refine ⟨isCompact_iff_finite_subcover.2 fun U hUo hcov ↦ ?_⟩
    obtain ⟨t, htcnt, htcov⟩ := hL.isLindelof_univ.elim_countable_subcover U hUo hcov
    have hne : t.Nonempty := by
      by_contra hemp
      rw [Set.not_nonempty_iff_eq_empty] at hemp
      have x0 : Punctured := ⟨stoneCechUnit ⟨0, le_rfl⟩,
        fun h ↦ remPt_notMem_range ⟨⟨0, le_rfl⟩, h⟩⟩
      have := htcov (mem_univ x0)
      simp only [hemp, mem_empty_iff_false, iUnion_of_empty, iUnion_empty] at this
    obtain ⟨seq, hseq⟩ := htcnt.exists_eq_range hne
    obtain ⟨F, hF⟩ :=
      (isCountablyCompact_iff_countable_open_cover.1
        (CountablyCompactSpace.isCountablyCompact_univ (E := Punctured)))
        (fun n : ℕ ↦ U (seq n))
        (fun n ↦ hUo (seq n))
        (fun x hx ↦ by
          obtain ⟨i, hit, hxi⟩ := mem_iUnion₂.1 (htcov hx)
          rw [hseq] at hit
          obtain ⟨n, rfl⟩ := hit
          exact mem_iUnion.2 ⟨n, hxi⟩)
    classical
    refine ⟨F.image seq, fun x hx ↦ ?_⟩
    obtain ⟨n, hnF, hxn⟩ := mem_iUnion₂.1 (hF hx)
    exact mem_iUnion₂.2 ⟨seq n, Finset.mem_image_of_mem seq hnF, hxn⟩
  have hclosed : IsClosed ({remPt}ᶜ : Set BetaHalf) := hcomp.isClosed
  have hcl : closure ({remPt}ᶜ : Set BetaHalf) = univ := dense_punctured.closure_eq
  rw [hclosed.closure_eq] at hcl
  have : remPt ∈ ({remPt}ᶜ : Set BetaHalf) := hcl.symm ▸ mem_univ remPt
  exact this rfl

/-- The product `Punctured × BetaHalf` witnessing `TBE-OP-5268`. -/
abbrev BetaHalfLineProduct : Type := Punctured × BetaHalf

/-- `BetaHalfLineProduct` is not normal. -/
theorem not_normalSpace_product : ¬NormalSpace BetaHalfLineProduct :=
  not_normalSpace_prod_of_countablyCompact_dense countablyCompactSpace_punctured
    dense_punctured (p := remPt) (by simp)

/-- `BetaHalfLineProduct` is preconnected. -/
theorem preconnectedSpace_product : PreconnectedSpace BetaHalfLineProduct := by
  have _ : PreconnectedSpace Punctured := preconnectedSpace_punctured
  have _ : PreconnectedSpace HalfLine := isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ici
  have _ : PreconnectedSpace BetaHalf := denseRange_stoneCechUnit.preconnectedSpace
    continuous_stoneCechUnit
  infer_instance

/-- `BetaHalfLineProduct` is separable. -/
theorem separableSpace_product : TopologicalSpace.SeparableSpace BetaHalfLineProduct := by
  have _ : TopologicalSpace.SeparableSpace Punctured := separableSpace_punctured
  have _ : TopologicalSpace.SeparableSpace BetaHalf :=
    denseRange_stoneCechUnit.separableSpace continuous_stoneCechUnit
  infer_instance

/-- `BetaHalfLineProduct` is countably compact. -/
theorem countablyCompactSpace_product : CountablyCompactSpace BetaHalfLineProduct := by
  have _ : CountablyCompactSpace Punctured := countablyCompactSpace_punctured
  exact countablyCompactSpace_prod_of_compact_right

/-- `BetaHalfLineProduct` is weakly locally compact. -/
theorem weaklyLocallyCompactSpace_product : WeaklyLocallyCompactSpace BetaHalfLineProduct := by
  have _ : WeaklyLocallyCompactSpace Punctured := weaklyLocallyCompactSpace_punctured
  infer_instance

end BetaHalfLine

/-! ## 7. `CubeClosure.CubeClosureProduct` (`TBE-OP-5201`) -/

namespace CubeClosure

/-- Convex combination of two points of `ContinuumCube`. -/
def segPt (f g : ContinuumCube) (t : unitInterval) : ContinuumCube :=
  fun i ↦ ⟨(1 - (t : ℝ)) * (f i : ℝ) + (t : ℝ) * (g i : ℝ), by
    have h1 : 0 ≤ (1 - (t : ℝ)) := sub_nonneg.2 t.property.2
    have h2 : 0 ≤ (t : ℝ) := t.property.1
    exact ⟨by nlinarith [(f i).property.1, (g i).property.1],
      by nlinarith [(f i).property.2, (g i).property.2]⟩⟩

/-- One closure step on a subset `S ⊆ ContinuumCube`: add all convex segments between points of
`S` and one chosen cluster point for every sequence in `S`. -/
def step (S : Set ContinuumCube) : Set ContinuumCube :=
  S ∪ {h : ContinuumCube | ∃ f ∈ S, ∃ g ∈ S, ∃ t : unitInterval, h = segPt f g t} ∪
    range (fun u : ℕ → S ↦
      Classical.choose (isCompact_univ.isCountablyCompact.seq_clusterPt
        (fun n ↦ (u n).val) (Eventually.of_forall fun _ ↦ mem_univ _)))

/-- A step increases cardinality to at most `𝔠` when `#S ≤ 𝔠`. -/
theorem mk_step_le {S : Set ContinuumCube} (hS : #S ≤ 𝔠) : #(step S) ≤ 𝔠 := by
  have h1 : #{h : ContinuumCube | ∃ f ∈ S, ∃ g ∈ S, ∃ t : unitInterval, h = segPt f g t} ≤ 𝔠 := by
    let φ : (S × S × unitInterval) → ContinuumCube := fun ⟨f, g, t⟩ ↦ segPt f.val g.val t
    have hsub : {h : ContinuumCube | ∃ f ∈ S, ∃ g ∈ S, ∃ t : unitInterval, h = segPt f g t} ⊆
        range φ := by
      rintro h ⟨f, hf, g, hg, t, rfl⟩
      exact ⟨(⟨f, hf⟩, ⟨g, hg⟩, t), rfl⟩
    calc #_ ≤ #(range φ) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #(S × S × unitInterval) := Cardinal.mk_range_le
      _ = #S * (#S * #unitInterval) := by simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, id_eq,
          Cardinal.mk_unitInterval]
      _ ≤ 𝔠 * (𝔠 * 𝔠) := by
          rw [Cardinal.mk_unitInterval]
          exact mul_le_mul' hS (mul_le_mul' hS le_rfl)
      _ = 𝔠 := by
          rw [Cardinal.mul_eq_self Cardinal.aleph0_le_continuum,
            Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
  have h2 : #(range (fun u : ℕ → S ↦
      Classical.choose (isCompact_univ.isCountablyCompact.seq_clusterPt
        (fun n ↦ (u n).val) (Eventually.of_forall fun _ ↦ mem_univ _)))) ≤ 𝔠 := by
    calc #_ ≤ #(ℕ → S) := Cardinal.mk_range_le
      _ = #S ^ ℵ₀ := by simp only [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_eq_id, id_eq,
          Cardinal.mk_eq_aleph0]
      _ ≤ 𝔠 ^ ℵ₀ := Cardinal.power_le_power_right hS
      _ = 𝔠 := Cardinal.continuum_power_aleph0
  let segSet : Set ContinuumCube :=
    {h : ContinuumCube | ∃ f ∈ S, ∃ g ∈ S, ∃ t : unitInterval, h = segPt f g t}
  let clSet : Set ContinuumCube :=
    range (fun u : ℕ → S ↦
      Classical.choose (isCompact_univ.isCountablyCompact.seq_clusterPt
        (fun n ↦ (u n).val) (Eventually.of_forall fun _ ↦ mem_univ _)))
  calc #(step S) ≤ #((S ∪ segSet : Set ContinuumCube)) + #clSet :=
        Cardinal.mk_union_le (S ∪ segSet) clSet
    _ ≤ (#S + #segSet) + 𝔠 :=
        add_le_add (Cardinal.mk_union_le S segSet) h2
    _ ≤ (𝔠 + 𝔠) + 𝔠 := add_le_add (add_le_add hS h1) le_rfl
    _ = 𝔠 := by
        rw [Cardinal.add_eq_self Cardinal.aleph0_le_continuum,
          Cardinal.add_eq_self Cardinal.aleph0_le_continuum]

/-- A fixed countable dense subset of `ContinuumCube`. -/
def baseDense : Set ContinuumCube :=
  Classical.choose ContinuumCube.separableSpace.exists_countable_dense

/-- `baseDense` is countable and dense in `ContinuumCube`. -/
theorem baseDense_spec : baseDense.Countable ∧ Dense baseDense :=
  Classical.choose_spec ContinuumCube.separableSpace.exists_countable_dense

/-- Transfinite `ω₁`-recursion closing `baseDense` under `step`. -/
def stage : OmegaOne → Set ContinuumCube :=
  WellFounded.fix wellFounded_lt fun α ih ↦
    step (baseDense ∪ ⋃ (β : {β : OmegaOne // β < α}), ih β.val β.property)

/-- Each `stage α` is obtained by applying `step` to the union of `baseDense` and earlier stages. -/
theorem stage_eq (α : OmegaOne) :
    stage α = step (baseDense ∪ ⋃ (β : {β : OmegaOne // β < α}), stage β.val) := by
  simpa only [stage] using WellFounded.fix_eq wellFounded_lt
    (fun α ih ↦ step (baseDense ∪ ⋃ (β : {β : OmegaOne // β < α}), ih β.val β.property)) α

/-- Each stage has cardinality at most `𝔠`. -/
theorem mk_stage_le (α : OmegaOne) : #(stage α) ≤ 𝔠 := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    rw [stage_eq α]
    apply mk_step_le
    have hbase : #baseDense ≤ 𝔠 :=
      (Cardinal.mk_le_aleph0_iff.2 baseDense_spec.1).trans Cardinal.aleph0_le_continuum
    let prev : Set ContinuumCube := ⋃ (β : {β : OmegaOne // β < α}), stage β.val
    have hunion : #prev ≤ 𝔠 := by
      have hcnt : #{β : OmegaOne // β < α} ≤ 𝔠 :=
        (Cardinal.mk_subtype_le _).trans (OrdinalCardinalities.omegaOne ▸
          Cardinal.aleph_one_le_continuum)
      calc #prev
          ≤ Cardinal.sum (fun β : {β : OmegaOne // β < α} ↦ #(stage β.val)) :=
            Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _ : {β : OmegaOne // β < α} ↦ 𝔠) :=
            Cardinal.sum_le_sum _ _ fun β ↦ ih β.val β.property
        _ = #{β : OmegaOne // β < α} * 𝔠 := by simp only [Cardinal.sum_const, Cardinal.lift_eq_id,
            id_eq]
        _ ≤ 𝔠 * 𝔠 := mul_le_mul' hcnt le_rfl
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
    calc #((baseDense ∪ prev : Set ContinuumCube))
        ≤ #baseDense + #prev := Cardinal.mk_union_le baseDense prev
      _ ≤ 𝔠 + 𝔠 := add_le_add hbase hunion
      _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_le_continuum

/-- The union `carrier = ⋃ α : OmegaOne, stage α ⊆ ContinuumCube`. -/
def carrier : Set ContinuumCube := ⋃ α : OmegaOne, stage α

/-- `carrier` has cardinality at most `𝔠`, hence is a proper subset of `ContinuumCube`. -/
theorem exists_notMem_carrier : ∃ p : ContinuumCube, p ∉ carrier := by
  have hcard : #carrier ≤ 𝔠 := by
    calc #carrier ≤ Cardinal.sum (fun α : OmegaOne ↦ #(stage α)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : OmegaOne ↦ 𝔠) := Cardinal.sum_le_sum _ _ mk_stage_le
      _ = #OmegaOne * 𝔠 := by simp only [Cardinal.sum_const, Cardinal.lift_eq_id, id_eq]
      _ ≤ 𝔠 * 𝔠 := by
          rw [OrdinalCardinalities.omegaOne]
          exact mul_le_mul' Cardinal.aleph_one_le_continuum le_rfl
      _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
  by_contra hall
  push Not at hall
  have huniv : carrier = univ := eq_univ_of_forall hall
  have hlt : #carrier < #ContinuumCube := by
    rw [ContinuumCube.cardinality]
    exact hcard.trans_lt (Cardinal.cantor 𝔠)
  rw [huniv, Cardinal.mk_univ] at hlt
  exact lt_irrefl _ hlt

/-- `carrier` is dense in `ContinuumCube`. -/
theorem dense_carrier : Dense carrier := by
  refine baseDense_spec.2.mono fun x hx ↦ mem_iUnion.2 ⟨⊥, ?_⟩
  rw [stage_eq ⊥]
  exact Or.inl (Or.inl (Or.inl hx))

/-- `carrier` is separable. -/
theorem separableSpace_carrier : TopologicalSpace.SeparableSpace carrier := by
  refine ⟨⟨Subtype.val ⁻¹' baseDense, baseDense_spec.1.preimage Subtype.val_injective, ?_⟩⟩
  rw [Subtype.dense_iff]
  have heq : Subtype.val '' (Subtype.val ⁻¹' baseDense : Set carrier) = baseDense := by
    ext x
    simp only [mem_image, mem_preimage, Subtype.exists, exists_and_right, exists_eq_right]
    refine ⟨fun ⟨_, hx⟩ ↦ hx, fun hx ↦ ⟨mem_iUnion.2 ⟨⊥, ?_⟩, hx⟩⟩
    rw [stage_eq ⊥]
    exact Or.inl (Or.inl (Or.inl hx))
  rw [heq]
  exact fun x _ ↦ baseDense_spec.2 x

/-- `carrier` is countably compact. -/
theorem countablyCompactSpace_carrier : CountablyCompactSpace carrier := by
  refine ⟨IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_⟩
  choose α hα using fun n ↦ mem_iUnion.1 (u n).property
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
  let γ := Order.succ β
  let S := baseDense ∪ ⋃ (δ : {δ : OmegaOne // δ < γ}), stage δ.val
  have huS : ∀ n, (u n).val ∈ S := fun n ↦
    Or.inr (mem_iUnion.2 ⟨⟨α n, (hβ (mem_range_self n)).trans_lt (Order.lt_succ β)⟩, hα n⟩)
  let u' : ℕ → S := fun n ↦ ⟨(u n).val, huS n⟩
  let p := Classical.choose (isCompact_univ.isCountablyCompact.seq_clusterPt
    (fun n ↦ (u' n).val) (Eventually.of_forall fun _ ↦ mem_univ _))
  have hpcl : MapClusterPt p atTop (fun n ↦ (u n).val) :=
    (Classical.choose_spec (isCompact_univ.isCountablyCompact.seq_clusterPt
      (fun n ↦ (u' n).val) (Eventually.of_forall fun _ ↦ mem_univ _))).2
  have hpcar : p ∈ carrier := mem_iUnion.2 ⟨γ, by
    rw [stage_eq γ]
    exact Or.inr ⟨u', rfl⟩⟩
  refine ⟨⟨p, hpcar⟩, mem_univ _, ?_⟩
  rw [MapClusterPt, clusterPt_iff_frequently] at hpcl ⊢
  intro O hO
  have hnhds_eq : 𝓝 (⟨p, hpcar⟩ : carrier) =
      Filter.comap (Subtype.val : carrier → ContinuumCube) (𝓝 p) := nhds_subtype_eq_comap
  have hcomap : O ∈ Filter.comap (Subtype.val : carrier → ContinuumCube) (𝓝 p) :=
    hnhds_eq ▸ hO
  obtain ⟨T, hT, hTsub⟩ := Filter.mem_comap.1 hcomap
  have hfreq := hpcl T hT
  rw [Filter.frequently_map] at hfreq ⊢
  exact hfreq.mono fun n hn ↦ hTsub hn

/-- `carrier` is convex under `segPt`, hence locally connected. -/
theorem locallyConnectedSpace_carrier : LocallyConnectedSpace carrier := by
  refine ⟨fun x ↦ ⟨fun U ↦ ?_⟩⟩
  constructor
  · intro hU
    obtain ⟨U₀, hU₀U, hU₀o, hxU₀⟩ := mem_nhds_iff.1 hU
    obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hU₀o
    obtain ⟨s, t, hto, hsub⟩ := isOpen_pi_iff.1 hVo x.val hxU₀
    have hIoo : ∀ i ∈ s, ∃ a b : ℝ, a < (x.val i : ℝ) ∧ (x.val i : ℝ) < b ∧
        ∀ r : unitInterval, a < (r : ℝ) → (r : ℝ) < b → r ∈ t i := fun i hi ↦ by
      obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 ((hto i hi).1.mem_nhds (hto i hi).2)
      refine ⟨(x.val i : ℝ) - ε, (x.val i : ℝ) + ε, by linarith, by linarith,
        fun r h1 h2 ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
      constructor <;> linarith
    choose a b ha hb hab using hIoo
    let B : Set ContinuumCube :=
      {f : ContinuumCube | ∀ i (hi : i ∈ s), a i hi < (f i : ℝ) ∧ (f i : ℝ) < b i hi}
    have hBo : IsOpen B := isOpen_pi_iff.2 fun f hf ↦ by
      refine ⟨s, fun i ↦ if hi : i ∈ s then
          {r : unitInterval | a i hi < (r : ℝ) ∧ (r : ℝ) < b i hi} else univ, fun i hi ↦ ?_, ?_⟩
      · simp only [hi, ↓reduceDIte]
        exact ⟨(isOpen_Ioi.preimage continuous_subtypeVal).inter
          (isOpen_Iio.preimage continuous_subtypeVal), hf i hi⟩
      · intro g hg i hi
        have := hg i hi
        simpa only [hi, ↓reduceDIte, mem_ofPred_eq] using this
    have hBsub : B ⊆ V := fun f hf ↦ hsub fun i hi ↦ hab i hi (f i) (hf i hi).1 (hf i hi).2
    have hxB : x.val ∈ B := fun i hi ↦ ⟨ha i hi, hb i hi⟩
    let W : Set carrier := Subtype.val ⁻¹' B
    refine ⟨W, ⟨hBo.preimage continuous_subtypeVal, hxB, ⟨⟨x, hxB⟩, ?_⟩⟩,
      fun y hy ↦ hU₀U (hBsub hy)⟩
    refine (IsPathConnected.isConnected ⟨x, hxB, fun y hy ↦ ?_⟩).isPreconnected
    obtain ⟨α₁, hα₁⟩ := mem_iUnion.1 x.property
    obtain ⟨α₂, hα₂⟩ := mem_iUnion.1 y.property
    let γ := Order.succ (max α₁ α₂)
    have hseg : ∀ r : unitInterval, segPt x.val y.val r ∈ carrier := fun r ↦ by
      refine mem_iUnion.2 ⟨γ, ?_⟩
      rw [stage_eq γ]
      refine Or.inl (Or.inr ⟨x.val, ?_, y.val, ?_, r, rfl⟩)
      · exact Or.inr (mem_iUnion.2 ⟨⟨α₁, (le_max_left _ _).trans_lt (Order.lt_succ _)⟩, hα₁⟩)
      · exact Or.inr (mem_iUnion.2 ⟨⟨α₂, (le_max_right _ _).trans_lt (Order.lt_succ _)⟩, hα₂⟩)
    let path : Path x y :=
      { toFun := fun r ↦ ⟨segPt x.val y.val r, hseg r⟩
        continuous_toFun := Continuous.subtype_mk (continuous_pi fun i ↦
          Continuous.subtype_mk (by continuity) _) _
        source' := by ext i; simp only [segPt, Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero,
            Subtype.coe_eta]
        target' := by ext i; simp [segPt] }
    refine ⟨path, fun r i hi ↦ ?_⟩
    have h1 : 0 ≤ (1 - (r : ℝ)) := sub_nonneg.2 r.property.2
    have h2 : 0 ≤ (r : ℝ) := r.property.1
    have hx1 := (hxB i hi).1
    have hx2 := (hxB i hi).2
    have hy1 := (hy i hi).1
    have hy2 := (hy i hi).2
    change a i hi < (1 - (r : ℝ)) * (x.val i : ℝ) + (r : ℝ) * (y.val i : ℝ) ∧
        (1 - (r : ℝ)) * (x.val i : ℝ) + (r : ℝ) * (y.val i : ℝ) < b i hi
    by_cases hr : (r : ℝ) = 0
    · simpa only [hr, sub_zero, one_mul, zero_mul, add_zero] using ⟨hx1, hx2⟩
    · have hrpos : (0 : ℝ) < r := lt_of_le_of_ne h2 (Ne.symm hr)
      exact ⟨by nlinarith, by nlinarith⟩
  · rintro ⟨W, ⟨hWo, hxW, -⟩, hWU⟩
    exact mem_of_superset (hWo.mem_nhds hxW) hWU

/-- The product `carrier × ContinuumCube` witnessing `TBE-OP-5201`. -/
abbrev CubeClosureProduct : Type := carrier × ContinuumCube

/-- `CubeClosureProduct` is regular (in fact completely regular). -/
theorem regularSpace_product : RegularSpace CubeClosureProduct := inferInstance

/-- `CubeClosureProduct` is not normal. -/
theorem not_normalSpace_product : ¬NormalSpace CubeClosureProduct := by
  obtain ⟨p, hp⟩ := exists_notMem_carrier
  exact not_normalSpace_prod_of_countablyCompact_dense countablyCompactSpace_carrier
    dense_carrier hp

/-- `CubeClosureProduct` is countably compact. -/
theorem countablyCompactSpace_product : CountablyCompactSpace CubeClosureProduct := by
  have _ : CountablyCompactSpace carrier := countablyCompactSpace_carrier
  exact countablyCompactSpace_prod_of_compact_right

/-- `CubeClosureProduct` is separable. -/
theorem separableSpace_product : TopologicalSpace.SeparableSpace CubeClosureProduct := by
  have _ : TopologicalSpace.SeparableSpace carrier := separableSpace_carrier
  have _ : TopologicalSpace.SeparableSpace ContinuumCube := ContinuumCube.separableSpace
  infer_instance

/-- `CubeClosureProduct` is locally connected. -/
theorem locallyConnectedSpace_product : LocallyConnectedSpace CubeClosureProduct := by
  have _ : LocallyConnectedSpace carrier := locallyConnectedSpace_carrier
  have _ : LocallyConnectedSpace ContinuumCube := by
    have _ : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
    have _ : ConnectedSpace unitInterval := inferInstance
    infer_instance
  infer_instance

end CubeClosure

/-! ## 8. `AlteredContinuumCube` and `AlteredContinuumProduct` (`TBE-OP-5312`, `TBE-OP-5346`) -/

/-- `ContinuumCube` wrapped to carry the topology declaring its `Σ`-product closed. -/
@[ext] structure AlteredContinuumCube : Type where
  /-- The underlying point of `ContinuumCube`. -/
  val : ContinuumCube

namespace AlteredContinuumCube

/-- The countable-support `Σ`-product inside `ContinuumCube`. -/
def sigmaSet : Set ContinuumCube :=
  {f : ContinuumCube | {i : unitInterval | f i ≠ 0}.Countable}

/-- The refined topology on `AlteredContinuumCube`: open sets are preimages of `U ∪ (V \ sigmaSet)`
for open `U, V` in `ContinuumCube`. -/
instance instTopologicalSpace : TopologicalSpace AlteredContinuumCube where
  IsOpen W := ∃ U V : Set ContinuumCube, IsOpen U ∧ IsOpen V ∧ W = val ⁻¹' (U ∪ (V \ sigmaSet))
  isOpen_univ := ⟨univ, ∅, isOpen_univ, isOpen_empty, by ext; simp⟩
  isOpen_inter W₁ W₂ h₁ h₂ := by
    obtain ⟨U₁, V₁, hU₁, hV₁, rfl⟩ := h₁
    obtain ⟨U₂, V₂, hU₂, hV₂, rfl⟩ := h₂
    refine ⟨U₁ ∩ U₂, (U₁ ∩ V₂) ∪ (V₁ ∩ U₂) ∪ (V₁ ∩ V₂), hU₁.inter hU₂,
      ((hU₁.inter hV₂).union (hV₁.inter hU₂)).union (hV₁.inter hV₂), ?_⟩
    ext ⟨x⟩
    simp only [mem_inter_iff, mem_preimage, mem_union, Set.mem_sdiff]
    tauto
  isOpen_sUnion S hS := by
    choose U V hU hV hW using fun W : S ↦ hS W.val W.property
    refine ⟨⋃ W : S, U W, ⋃ W : S, V W, isOpen_iUnion hU, isOpen_iUnion hV, ?_⟩
    ext ⟨x⟩
    simp only [mem_sUnion, mem_preimage, mem_union, Set.mem_sdiff, mem_iUnion]
    constructor
    · rintro ⟨W, hWS, hxW⟩
      have hW' := hW ⟨W, hWS⟩
      dsimp only at hW'
      rw [hW'] at hxW
      rcases hxW with hxU | ⟨hxV, hns⟩
      · exact Or.inl ⟨⟨W, hWS⟩, hxU⟩
      · exact Or.inr ⟨⟨⟨W, hWS⟩, hxV⟩, hns⟩
    · rintro (⟨W, hxU⟩ | ⟨⟨W, hxV⟩, hns⟩)
      · exact ⟨W.val, W.property, by rw [hW W]; exact Or.inl hxU⟩
      · exact ⟨W.val, W.property, by rw [hW W]; exact Or.inr ⟨hxV, hns⟩⟩

/-- The map `val : AlteredContinuumCube → ContinuumCube` is continuous. -/
theorem continuous_val : Continuous val :=
  continuous_def.2 fun U hU ↦ ⟨U, ∅, hU, isOpen_empty, by ext; simp⟩

/-- `AlteredContinuumCube` is Urysohn (`T25Space`). -/
theorem t25Space : T25Space AlteredContinuumCube := by
  have hle : (instTopologicalSpace : TopologicalSpace AlteredContinuumCube) ≤
      TopologicalSpace.induced val inferInstance := by
    intro W hW
    obtain ⟨U, hUo, rfl⟩ := isOpen_induced_iff.1 hW
    exact ⟨U, ∅, hUo, isOpen_empty, by ext; simp⟩
  have hT25 : @T25Space AlteredContinuumCube (TopologicalSpace.induced val inferInstance) := by
    let e : AlteredContinuumCube ≃ ContinuumCube :=
      { toFun := val, invFun := mk, left_inv := fun ⟨_⟩ ↦ rfl, right_inv := fun _ ↦ rfl }
    let _ : TopologicalSpace AlteredContinuumCube := TopologicalSpace.induced val inferInstance
    let he : AlteredContinuumCube ≃ₜ ContinuumCube :=
      e.toHomeomorphOfIsInducing ⟨rfl⟩
    exact he.isEmbedding.t25Space
  exact t25Space_of_le hle hT25

/-- `AlteredContinuumCube` is not regular: `const 1` cannot be separated from `val ⁻¹' sigmaSet`. -/
theorem not_regularSpace : ¬RegularSpace AlteredContinuumCube := by
  intro hR
  have hKc : IsClosed (val ⁻¹' sigmaSet : Set AlteredContinuumCube) := by
    rw [← isOpen_compl_iff]
    exact ⟨∅, univ, isOpen_empty, isOpen_univ, by ext; simp⟩
  let p : AlteredContinuumCube := ⟨fun _ ↦ 1⟩
  have hpnot : p ∉ (val ⁻¹' sigmaSet : Set AlteredContinuumCube) := by
    change ¬({i : unitInterval | (1 : unitInterval) ≠ 0}.Countable)
    have heq : {i : unitInterval | (1 : unitInterval) ≠ 0} = univ :=
      eq_univ_of_forall fun _ ↦ one_ne_zero
    rw [heq]
    intro hc
    have hcard := Cardinal.mk_le_aleph0_iff.2 hc
    rw [Cardinal.mk_univ, Cardinal.mk_unitInterval] at hcard
    exact not_le_of_gt Cardinal.aleph0_lt_continuum hcard
  have hdisj := hR.regular hKc hpnot
  rw [Filter.disjoint_iff] at hdisj
  obtain ⟨W, hW, O, hO, hWO⟩ := hdisj
  obtain ⟨W₀, ⟨U₁, V₁, hU₁, _, rfl⟩, hKW₀, hW₀W⟩ := mem_nhdsSet_iff_exists.1 hW
  obtain ⟨O₀, hO₀O, ⟨U₂, V₂, hU₂, hV₂, rfl⟩, hpO₀⟩ := mem_nhds_iff.1 hO
  have hpUV : p.val ∈ U₂ ∪ V₂ := by
    rcases hpO₀ with h | h
    · exact Or.inl h
    · exact Or.inr h.1
  obtain ⟨s, t, hto, hsub⟩ := isOpen_pi_iff.1 (hU₂.union hV₂) p.val hpUV
  classical
  let q : ContinuumCube := fun i ↦ if i ∈ s then 1 else 0
  have hqK : q ∈ sigmaSet := by
    refine s.finite_toSet.countable.mono fun i hi ↦ ?_
    by_contra hns
    have hns' : i ∉ s := hns
    simp only [ne_eq, ite_eq_right_iff, one_ne_zero, imp_false, Decidable.not_not,
        SetLike.setOfPred_mem_eq, SetLike.mem_coe, hns', q] at hi
  have hqU₁ : q ∈ U₁ := by
    have hmem : (⟨q⟩ : AlteredContinuumCube) ∈ val ⁻¹' (U₁ ∪ V₁ \ sigmaSet) := hKW₀ hqK
    rcases hmem with h | h
    · exact h
    · exact (h.2 hqK).elim
  obtain ⟨s', t', hto', hsub'⟩ := isOpen_pi_iff.1 hU₁ q hqU₁
  let r : ContinuumCube := fun i ↦ if i ∈ s then 1 else if i ∈ s' then 0 else 1
  have hrnotK : r ∉ sigmaSet := by
    intro hcnt
    have hsub2 : ((s ∪ s' : Finset unitInterval) : Set unitInterval)ᶜ ⊆
        {i : unitInterval | r i ≠ 0} := fun i hi ↦ by
      simp only [Finset.coe_union, mem_compl_iff, mem_union, Finset.mem_coe, not_or] at hi
      simp only [ne_eq, mem_ofPred_eq, hi.1, ↓reduceIte, hi.2, one_ne_zero, not_false_eq_true, r]
    have h1 : (((s ∪ s' : Finset unitInterval) : Set unitInterval)ᶜ).Countable :=
      hcnt.mono hsub2
    have h2 : (univ : Set unitInterval).Countable := by
      have : (univ : Set unitInterval) =
          ((s ∪ s' : Finset unitInterval) : Set unitInterval) ∪
            ((s ∪ s' : Finset unitInterval) : Set unitInterval)ᶜ := (union_compl_self _).symm
      rw [this]
      exact (Finset.finite_toSet _).countable.union h1
    have hcard := Cardinal.mk_le_aleph0_iff.2 h2
    rw [Cardinal.mk_univ, Cardinal.mk_unitInterval] at hcard
    exact not_le_of_gt Cardinal.aleph0_lt_continuum hcard
  have hrW : (⟨r⟩ : AlteredContinuumCube) ∈ W := by
    apply hW₀W
    refine Or.inl (hsub' fun i hi ↦ ?_)
    have hi' : i ∈ s' := hi
    have heq : r i = q i := by
      by_cases his : i ∈ s
      · simp only [his, ↓reduceIte, r, q]
      · simp only [his, ↓reduceIte, hi', r, q]
    change r i ∈ t' i
    rw [heq]
    exact (hto' i hi).2
  have hrO : (⟨r⟩ : AlteredContinuumCube) ∈ O := by
    apply hO₀O
    have hrUV : r ∈ U₂ ∪ V₂ := hsub fun i hi ↦ by
      have hi' : i ∈ s := hi
      have heq : r i = p.val i := by simp only [hi', ↓reduceIte, r, p]
      rw [heq]
      exact (hto i hi).2
    rcases hrUV with h | h
    · exact Or.inl h
    · exact Or.inr ⟨h, hrnotK⟩
  exact disjoint_left.1 hWO hrW hrO

/-- `sigmaSet` is sequentially compact in `ContinuumCube`. -/
theorem isSeqCompact_sigmaSet : IsSeqCompact sigmaSet := by
  intro u hu
  let S : Set unitInterval := ⋃ n : ℕ, {i : unitInterval | u n i ≠ 0}
  have hScnt : S.Countable := countable_iUnion fun n ↦ hu n
  have _ : Countable S := hScnt.to_subtype
  have _ : SeqCompactSpace (S → unitInterval) := inferInstance
  obtain ⟨g, -, φ, hφ, hlim⟩ := (isSeqCompact_univ (X := S → unitInterval))
    (x := fun n i ↦ u n i.val) (fun _ ↦ mem_univ _)
  classical
  let f : ContinuumCube := fun i ↦ if hi : i ∈ S then g ⟨i, hi⟩ else 0
  have hfK : f ∈ sigmaSet := hScnt.mono fun i hi ↦ by
    by_contra hni
    simp only [ne_eq, dite_eq_right_iff, not_forall, mem_ofPred_eq, hni, IsEmpty.exists_iff,
        f] at hi
  refine ⟨f, hfK, φ, hφ, tendsto_pi_nhds.2 fun i ↦ ?_⟩
  by_cases hi : i ∈ S
  · simpa [f, hi] using (tendsto_pi_nhds.1 hlim ⟨i, hi⟩)
  · have hzero : ∀ n, u (φ n) i = 0 := fun n ↦ by
      by_contra hne
      exact hi (mem_iUnion.2 ⟨φ n, hne⟩)
    simp only [comp_apply, hzero, hi, ↓reduceDIte, tendsto_const_nhds_iff, f]

/-- `AlteredContinuumCube` is countably compact. -/
theorem countablyCompactSpace : CountablyCompactSpace AlteredContinuumCube := by
  refine ⟨IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_⟩
  by_cases hinf : {n : ℕ | (u n).val ∈ sigmaSet}.Infinite
  · let φ : ℕ → ℕ := Nat.nth (fun n ↦ (u n).val ∈ sigmaSet)
    have hφ : StrictMono φ := Nat.nth_strictMono hinf
    have hmem : ∀ k, (u (φ k)).val ∈ sigmaSet := Nat.nth_mem_of_infinite hinf
    obtain ⟨f, hfK, ψ, hψ, hlim⟩ := isSeqCompact_sigmaSet (x := fun k ↦ (u (φ k)).val) hmem
    refine ⟨⟨f⟩, mem_univ _, ?_⟩
    rw [MapClusterPt, clusterPt_iff_frequently]
    intro O hO
    obtain ⟨O₀, hO₀O, ⟨U, V, hUo, _, rfl⟩, hfO₀⟩ := mem_nhds_iff.1 hO
    have hfU : f ∈ U := by
      rcases hfO₀ with h | h
      · exact h
      · exact (h.2 hfK).elim
    have hev := hlim.eventually (hUo.mem_nhds hfU)
    rw [Filter.frequently_map, Filter.frequently_atTop]
    intro N
    obtain ⟨M, hM⟩ := Filter.eventually_atTop.1 hev
    let k := max M N
    refine ⟨φ (ψ k), ?_, hO₀O (Or.inl (hM k (le_max_left M N)))⟩
    exact (le_max_right M N).trans ((hψ.id_le k).trans (hφ.id_le _))
  · rw [Set.not_infinite] at hinf
    obtain ⟨N, hN⟩ := hinf.bddAbove
    obtain ⟨f, -, hcl⟩ := (isCompact_univ (X := ContinuumCube)).isCountablyCompact.seq_clusterPt
      (fun n ↦ (u n).val) (Eventually.of_forall fun _ ↦ mem_univ _)
    refine ⟨⟨f⟩, mem_univ _, ?_⟩
    rw [MapClusterPt, clusterPt_iff_frequently] at hcl ⊢
    intro O hO
    obtain ⟨O₀, hO₀O, ⟨U, V, hUo, hVo, rfl⟩, hfO₀⟩ := mem_nhds_iff.1 hO
    rcases hfO₀ with hfU | ⟨hfV, -⟩
    · have hfreq := hcl U (hUo.mem_nhds hfU)
      rw [Filter.frequently_map] at hfreq ⊢
      exact hfreq.mono fun _ h ↦ hO₀O (Or.inl h)
    · have hfreq := hcl V (hVo.mem_nhds hfV)
      rw [Filter.frequently_map, Filter.frequently_atTop] at hfreq ⊢
      intro M
      obtain ⟨n, hn, huV⟩ := hfreq (max M (N + 1))
      have hnotK : (u n).val ∉ sigmaSet := fun h ↦ by
        have hle : n ≤ N := hN h
        omega
      exact ⟨n, (le_max_left _ _).trans hn, hO₀O (Or.inr ⟨huV, hnotK⟩)⟩

/-- `AlteredContinuumCube` is separable. -/
theorem separableSpace : TopologicalSpace.SeparableSpace AlteredContinuumCube := by
  obtain ⟨D₀, hD₀cnt, hD₀dense⟩ := ContinuumCube.separableSpace.exists_countable_dense
  let shift (n : ℕ) (f : ContinuumCube) : ContinuumCube := fun i ↦
    ⟨(1 - 1 / ((n : ℝ) + 2)) * (f i : ℝ) + 1 / ((n : ℝ) + 2), by
      have h1 : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
      have h2 : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / 2 :=
        one_div_le_one_div_of_le two_pos (by linarith)
      exact ⟨by nlinarith [(f i).property.1], by nlinarith [(f i).property.2]⟩⟩
  let D : Set ContinuumCube := ⋃ (n : ℕ), shift n '' D₀
  have hDcnt : D.Countable := countable_iUnion fun n ↦ hD₀cnt.image _
  have hDnotK : ∀ g ∈ D, g ∉ sigmaSet := by
    rintro g ⟨_, ⟨n, rfl⟩, f, -, rfl⟩ hcnt
    have heq : {i : unitInterval | shift n f i ≠ 0} = univ := eq_univ_of_forall fun i h ↦ by
      have hpos : (0 : ℝ) < (shift n f i : ℝ) := by
        have h1 : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
        have h2 : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / 2 :=
          one_div_le_one_div_of_le two_pos (by linarith)
        change (0 : ℝ) < (1 - 1 / ((n : ℝ) + 2)) * (f i : ℝ) + 1 / ((n : ℝ) + 2)
        nlinarith [(f i).property.1]
      exact hpos.ne' (congrArg Subtype.val h)
    change ({i : unitInterval | shift n f i ≠ 0}).Countable at hcnt
    rw [heq] at hcnt
    have hcard := Cardinal.mk_le_aleph0_iff.2 hcnt
    rw [Cardinal.mk_univ, Cardinal.mk_unitInterval] at hcard
    exact not_le_of_gt Cardinal.aleph0_lt_continuum hcard
  have hDdenseCube : ∀ W : Set ContinuumCube, IsOpen W → W.Nonempty → (W ∩ D).Nonempty := by
    intro W hWo ⟨f, hfW⟩
    obtain ⟨s, t, hto, hsub⟩ := isOpen_pi_iff.1 hWo f hfW
    have hε : ∀ i ∈ s, ∃ δ > 0, ∀ r : unitInterval, |(r : ℝ) - (f i : ℝ)| < δ → r ∈ t i :=
      fun i hi ↦ by
        obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 ((hto i hi).1.mem_nhds (hto i hi).2)
        exact ⟨δ, hδ, fun r hr ↦ hball (by simpa [Subtype.dist_eq, Real.dist_eq] using hr)⟩
    choose δ hδpos hδsub using hε
    let δ₀ : ℝ := if h : s.Nonempty then s.inf' h (fun i ↦ if hi : i ∈ s then δ i hi else 1)
      else 1
    have hδ₀pos : 0 < δ₀ := by
      by_cases h : s.Nonempty
      · simp only [δ₀, h, ↓reduceDIte, Finset.lt_inf'_iff]
        intro i hi
        simp only [hi, ↓reduceDIte, hδpos i hi]
      · simp only [h, ↓reduceDIte, zero_lt_one, δ₀]
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show 0 < δ₀ / 2 by linarith)
    let U' : Set ContinuumCube :=
      {g : ContinuumCube | ∀ i ∈ s, |(g i : ℝ) - (f i : ℝ)| < δ₀ / 2}
    have hU'o : IsOpen U' := isOpen_pi_iff.2 fun g hg ↦
      ⟨s, fun i ↦ {r : unitInterval | |(r : ℝ) - (f i : ℝ)| < δ₀ / 2},
        fun i hi ↦ ⟨isOpen_Iio.preimage ((continuous_subtypeVal.sub continuous_const).abs),
          hg i hi⟩,
        fun h hh i hi ↦ hh i hi⟩
    have hfU' : f ∈ U' := fun i _ ↦ by simp only [sub_self, abs_zero, show 0 < δ₀ / 2 by linarith]
    obtain ⟨g, hgU', hgD₀⟩ := hD₀dense.inter_open_nonempty U' hU'o ⟨f, hfU'⟩
    refine ⟨shift n g, hsub fun i hi ↦ hδsub i hi _ ?_,
      mem_iUnion.2 ⟨n, mem_image_of_mem _ hgD₀⟩⟩
    have hδle : δ₀ ≤ δ i hi := by
      have hi' : i ∈ s := hi
      have hne : s.Nonempty := ⟨i, hi'⟩
      have hle : (s.inf' hne fun j ↦ if hj : j ∈ s then δ j hj else 1) ≤
          (if hj : i ∈ s then δ i hj else 1) := Finset.inf'_le _ hi'
      rw [dite_eq_left hi'] at hle
      simpa only [δ₀, hne, ↓reduceDIte] using hle
    have h1 : |(shift n g i : ℝ) - (g i : ℝ)| ≤ 1 / ((n : ℝ) + 2) := by
      change |((1 - 1 / ((n : ℝ) + 2)) * (g i : ℝ) + 1 / ((n : ℝ) + 2)) - (g i : ℝ)| ≤
        1 / ((n : ℝ) + 2)
      have heq : ((1 - 1 / ((n : ℝ) + 2)) * (g i : ℝ) + 1 / ((n : ℝ) + 2)) - (g i : ℝ) =
          (1 / ((n : ℝ) + 2)) * (1 - (g i : ℝ)) := by ring
      rw [heq, abs_mul, abs_of_pos (by positivity), abs_of_nonneg (sub_nonneg.2 (g i).property.2)]
      nlinarith [(g i).property.1, show (0 : ℝ) < 1 / ((n : ℝ) + 2) by positivity]
    have h2 : (1 : ℝ) / ((n : ℝ) + 2) < δ₀ / 2 :=
      (one_div_le_one_div_of_le (by positivity) (by linarith)).trans_lt hn
    have htri := abs_sub_le (shift n g i : ℝ) (g i : ℝ) (f i : ℝ)
    linarith [hgU' i hi]
  refine ⟨⟨mk '' D, hDcnt.image _, dense_iff_inter_open.2 fun W hWo hWne ↦ ?_⟩⟩
  obtain ⟨U, V, hUo, hVo, rfl⟩ := hWo
  rcases hWne with ⟨⟨x⟩, hxU | ⟨hxV, -⟩⟩
  · obtain ⟨g, hgU, hgD⟩ := hDdenseCube U hUo ⟨x, hxU⟩
    exact ⟨⟨g⟩, Or.inl hgU, mem_image_of_mem _ hgD⟩
  · obtain ⟨g, hgV, hgD⟩ := hDdenseCube V hVo ⟨x, hxV⟩
    exact ⟨⟨g⟩, Or.inr ⟨hgV, hDnotK g hgD⟩, mem_image_of_mem _ hgD⟩

/-- `AlteredContinuumCube` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace AlteredContinuumCube := by
  refine ⟨fun W₁ W₂ hW₁ hW₂ hcov hne₁ hne₂ ↦ ?_⟩
  obtain ⟨U₁, V₁, hU₁, hV₁, rfl⟩ := hW₁
  obtain ⟨U₂, V₂, hU₂, hV₂, rfl⟩ := hW₂
  have hKconn : IsPreconnected (sigmaSet : Set ContinuumCube) := by
    have hpc : IsPathConnected (sigmaSet : Set ContinuumCube) := by
      refine ⟨fun _ ↦ 0, by simp [sigmaSet], fun f hf ↦ ?_⟩
      let γ : Path (fun _ : unitInterval ↦ (0 : unitInterval)) f :=
        { toFun := fun t i ↦ ⟨(t : ℝ) * (f i : ℝ), ⟨mul_nonneg t.property.1 (f i).property.1,
            by nlinarith [t.property.2, (f i).property.1, (f i).property.2]⟩⟩
          continuous_toFun := continuous_pi fun i ↦ Continuous.subtype_mk (by continuity) _
          source' := by ext i; simp only [Icc.coe_zero, zero_mul]
          target' := by ext i; simp only [Icc.coe_one, one_mul] }
      refine ⟨γ, fun t ↦ hf.mono fun i hi ↦ fun h0 ↦ hi (by ext; simp [γ, h0])⟩
    exact hpc.isConnected.isPreconnected
  have hKcov : sigmaSet ⊆ U₁ ∪ U₂ := fun f hf ↦ by
    rcases hcov (mem_univ (⟨f⟩ : AlteredContinuumCube)) with (h | h) | (h | h)
    · exact Or.inl h
    · exact (h.2 hf).elim
    · exact Or.inr h
    · exact (h.2 hf).elim
  have hKdense : Dense (sigmaSet : Set ContinuumCube) := by
    rw [dense_iff_inter_open]
    intro W hWo ⟨f, hfW⟩
    obtain ⟨s, t, hto, hsub⟩ := isOpen_pi_iff.1 hWo f hfW
    classical
    let g : ContinuumCube := fun i ↦ if i ∈ s then f i else 0
    refine ⟨g, hsub fun i hi ↦ ?_, s.finite_toSet.countable.mono fun i hi ↦ ?_⟩
    · have hi' : i ∈ s := hi
      simpa [g, hi'] using (hto i hi').2
    · by_contra hns
      have hns' : i ∉ s := hns
      simp only [ne_eq, ite_eq_right_iff, not_imp, mem_ofPred_eq, hns', false_and, g] at hi
  have hCdense : Dense (sigmaSetᶜ : Set ContinuumCube) := by
    rw [dense_iff_inter_open]
    intro W hWo ⟨f, hfW⟩
    obtain ⟨s, t, hto, hsub⟩ := isOpen_pi_iff.1 hWo f hfW
    classical
    let g : ContinuumCube := fun i ↦ if i ∈ s then f i else 1
    refine ⟨g, hsub fun i hi ↦ ?_, fun hcnt ↦ ?_⟩
    · have hi' : i ∈ s := hi
      simpa [g, hi'] using (hto i hi').2
    · have hsub2 : (s : Set unitInterval)ᶜ ⊆ {i : unitInterval | g i ≠ 0} := fun i hi ↦ by
        have hns' : i ∉ s := hi
        simp only [ne_eq, mem_ofPred_eq, hns', ↓reduceIte, one_ne_zero, not_false_eq_true, g]
      have h2 : (univ : Set unitInterval).Countable := by
        have : (univ : Set unitInterval) = (s : Set unitInterval) ∪ (s : Set unitInterval)ᶜ :=
          (union_compl_self _).symm
        rw [this]
        exact s.finite_toSet.countable.union (hcnt.mono hsub2)
      have hcard := Cardinal.mk_le_aleph0_iff.2 h2
      rw [Cardinal.mk_univ, Cardinal.mk_unitInterval] at hcard
      exact not_le_of_gt Cardinal.aleph0_lt_continuum hcard
  by_cases h1 : (sigmaSet ∩ U₁).Nonempty
  · by_cases h2 : (sigmaSet ∩ U₂).Nonempty
    · obtain ⟨f, _, hf1, hf2⟩ := hKconn U₁ U₂ hU₁ hU₂ hKcov h1 h2
      exact ⟨⟨f⟩, mem_univ _, Or.inl hf1, Or.inl hf2⟩
    · rw [Set.not_nonempty_iff_eq_empty] at h2
      have hKU₁ : sigmaSet ⊆ U₁ := fun f hf ↦ (hKcov hf).elim id fun h ↦
        (Set.eq_empty_iff_forall_notMem.1 h2 f ⟨hf, h⟩).elim
      obtain ⟨⟨x⟩, -, hx2⟩ := hne₂
      have hxUV : x ∈ U₂ ∪ V₂ := hx2.elim Or.inl (fun h ↦ Or.inr h.1)
      obtain ⟨f, hfUV, hfK⟩ := hKdense.inter_open_nonempty (U₂ ∪ V₂) (hU₂.union hV₂) ⟨x, hxUV⟩
      obtain ⟨g, ⟨hgU₁, hgUV⟩, hgnotK⟩ := hCdense.inter_open_nonempty
        (U₁ ∩ (U₂ ∪ V₂)) (hU₁.inter (hU₂.union hV₂)) ⟨f, hKU₁ hfK, hfUV⟩
      exact ⟨⟨g⟩, mem_univ _, Or.inl hgU₁, hgUV.elim Or.inl fun h ↦ Or.inr ⟨h, hgnotK⟩⟩
  · rw [Set.not_nonempty_iff_eq_empty] at h1
    have hKU₂ : sigmaSet ⊆ U₂ := fun f hf ↦ (hKcov hf).elim
      (fun h ↦ (Set.eq_empty_iff_forall_notMem.1 h1 f ⟨hf, h⟩).elim) id
    obtain ⟨⟨x⟩, -, hx1⟩ := hne₁
    have hxUV : x ∈ U₁ ∪ V₁ := hx1.elim Or.inl (fun h ↦ Or.inr h.1)
    obtain ⟨f, hfUV, hfK⟩ := hKdense.inter_open_nonempty (U₁ ∪ V₁) (hU₁.union hV₁) ⟨x, hxUV⟩
    obtain ⟨g, ⟨hgU₂, hgUV⟩, hgnotK⟩ := hCdense.inter_open_nonempty
      (U₂ ∩ (U₁ ∪ V₁)) (hU₂.inter (hU₁.union hV₁)) ⟨f, hKU₂ hfK, hfUV⟩
    exact ⟨⟨g⟩, mem_univ _, hgUV.elim Or.inl fun h ↦ Or.inr ⟨h, hgnotK⟩, Or.inl hgU₂⟩

/-- `AlteredContinuumCube` is not sequentially compact. -/
theorem not_seqCompactSpace : ¬SeqCompactSpace AlteredContinuumCube := fun _ ↦
  ContinuumCube.not_seqCompactSpace
    (seqCompactSpace_of_surjective continuous_val fun x ↦ ⟨⟨x⟩, rfl⟩)

/-- The product `AlteredContinuumCube × PseudoArcConstruction.Space` witnessing `TBE-OP-5312`
and `TBE-OP-5346`. -/
abbrev AlteredContinuumProduct : Type := AlteredContinuumCube × PseudoArcConstruction.Space

/-- `AlteredContinuumProduct` is Urysohn (`T25Space`). -/
theorem t25Space_product : T25Space AlteredContinuumProduct := by
  have _ : T25Space AlteredContinuumCube := t25Space
  infer_instance

/-- `AlteredContinuumProduct` is not regular. -/
theorem not_regularSpace_product : ¬RegularSpace AlteredContinuumProduct := fun _ ↦ by
  let emb : AlteredContinuumCube → AlteredContinuumProduct :=
    fun x ↦ (x, ⟨(0, 0), PseudoArcConstruction.zero_mem_carrier⟩)
  have hemb : IsEmbedding emb := IsEmbedding.of_comp
    (continuous_id.prodMk continuous_const) continuous_fst IsEmbedding.id
  exact not_regularSpace hemb.isInducing.regularSpace

/-- `AlteredContinuumProduct` is preconnected. -/
theorem preconnectedSpace_product : PreconnectedSpace AlteredContinuumProduct := by
  have _ : PreconnectedSpace AlteredContinuumCube := preconnectedSpace
  infer_instance

/-- `AlteredContinuumProduct` is not path preconnected. -/
theorem not_pathPreconnectedSpace_product : ¬PathPreconnectedSpace AlteredContinuumProduct := by
  intro _
  let z₀ : AlteredContinuumCube := ⟨fun _ ↦ 0⟩
  have _ : PathPreconnectedSpace PseudoArcConstruction.Space :=
    pathPreconnectedSpace_of_surjective (X := AlteredContinuumProduct) continuous_snd
      (fun y ↦ ⟨(z₀, y), rfl⟩)
  obtain ⟨a, b, hab⟩ := exists_pair_ne PseudoArcConstruction.Space
  exact hab (PseudoArcConstruction.totallyPathDisconnectedSpace.eq_of_joined a b
    (PathPreconnectedSpace.joined a b))

/-- `AlteredContinuumProduct` is separable. -/
theorem separableSpace_product : TopologicalSpace.SeparableSpace AlteredContinuumProduct := by
  have _ : TopologicalSpace.SeparableSpace AlteredContinuumCube := separableSpace
  infer_instance

/-- `AlteredContinuumProduct` is countably compact. -/
theorem countablyCompactSpace_product : CountablyCompactSpace AlteredContinuumProduct := by
  have _ : CountablyCompactSpace AlteredContinuumCube := countablyCompactSpace
  exact countablyCompactSpace_prod_of_compact_right

/-- `AlteredContinuumProduct` is not sequentially compact. -/
theorem not_seqCompactSpace_product : ¬SeqCompactSpace AlteredContinuumProduct := fun _ ↦
  let p₀ : PseudoArcConstruction.Space := ⟨(0, 0), PseudoArcConstruction.zero_mem_carrier⟩
  not_seqCompactSpace (seqCompactSpace_of_surjective (X := AlteredContinuumProduct) continuous_fst
    fun x ↦ ⟨(x, p₀), rfl⟩)

end AlteredContinuumCube

end TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

end
end
end _Consolidated_001
