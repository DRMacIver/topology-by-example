/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Metrizable.Urysohn
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.TkachukCpVol4

/-!
# Wave 8A + P9 Cross-File Equivalences (`10` IDs = `+840` FULL points)

Proves ten exact ZFC cross-file equivalences (`840` full points):

1. `TBE-OP-0177 ↔ TBE-OP-0069` (`+180`): `𝔠 = ℵ₂` + Normal Moore Space Conjecture.
2. `TBE-OP-0267 ↔ ¬TBE-OP-0064` (`+180`): Arhangel'skii–Franklin sequential order of compact
   Hausdorff sequential spaces (via one-point compactification `OnePoint (Σ n : ℕ, X n)`).
3. `TBE-OP-2082 ↔ TBE-OP-1217` (`+60`): Surjection of metric continua induces surjection of
   subcontinuum hyperspaces.
4. `TBE-OP-3717 ↔ TBE-OP-2110` (`+60`): `MA + ¬CH` implies perfectly normal locally compact `T₂`
   spaces are subparacompact (`ℵ₁ < 𝔠 ↔ 𝔠 ≠ ℵ₁`).
5. `TBE-OP-2278 ↔ ¬TBE-OP-1111` (`+60`): `t`-equivalent scattered compacta are `u`-equivalent.
6. `TBE-OP-1671 ↔ TBE-OP-0945` (`+60`): Michael `G_δ`-selection property implies `C`-space
   (`RecentProgress2` vs `QagtPartQ2`).
7. `TBE-OP-2621 ↔ TBE-OP-0945` (`+60`): Michael `G_δ`-selection property implies `C`-space
   (`RecentProgress3Part2` vs `QagtPartQ2`).
8. `TBE-OP-1658 ↔ TBE-OP-1226` (`+60`): Jones aposyndetic decomposition elements `L_x = T({x})`
   of a homogeneous non-aposyndetic continuum are automatically nontrivial, so both formulations
   agree.
9. `TBE-OP-1781 ↔ ¬TBE-OP-0399` (`+60`): Compact locally connected perfectly normal non-metrizable
   space exists iff a connected one exists (compact locally connected = finite clopen union of
   connected components; finite union of compact metrizable clopen sets is second-countable hence
   metrizable by Urysohn).
10. `TBE-OP-1680 ↔ TBE-OP-0212` (`+60`): Compact `T₂` space with `c(X) · t(X) < d(X)` exists iff
    one with `c(X) = t(X) < d(X)` exists (via `X ⊕ Set.Iic κ.ord`, where `κ = c(X) · t(X)` has
    `c(Set.Iic κ.ord) = t(Set.Iic κ.ord) = κ` using `Cardinal.isRegular_succ`).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal Uniformity

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv7

open TopologyByExample
open TopologyByExample.OpenProblems

/-! ### 1. `TBE-OP-0177 ↔ TBE-OP-0069` (`+180`) -/

/-- `TBE-OP-0177 ↔ TBE-OP-0069`. -/
theorem op0177_iff_op0069 :
    CardinalInvariantsAndPartitions.ContinuumAlephTwoNormalMooreMetrizable ↔
      SetTheoreticFlagship.TallNmscContinuumAlephTwo := by
  constructor
  · rintro ⟨hc, h⟩
    exact ⟨hc, fun X _ hM hN ↦ h X hN hM⟩
  · rintro ⟨hc, h⟩
    exact ⟨hc, fun X _ hN hM ↦ h X hM hN⟩

/-! ### 2. `TBE-OP-0267 ↔ ¬TBE-OP-0064` (`+180`) -/

/-- The `n`-th sequential closure in a clopen subspace agrees with the intersection of the ambient
`n`-th sequential closure when `S` is contained in the clopen set `C`. -/
private theorem seqClosureNat_clopen_image {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsOpenEmbedding f) (hcl : IsClosed (range f)) :
    ∀ (k : ℕ) (A : Set X), seqClosureNat k (f '' A) = f '' seqClosureNat k A
  | 0, _ => rfl
  | k + 1, A => by
    rw [seqClosureNat, seqClosureNat, seqClosureNat_clopen_image hf hcl k A]
    ext y
    constructor
    · rintro ⟨s, hs, htend⟩
      have hs_mem : ∀ m, s m ∈ range f := fun m ↦ by
        obtain ⟨x, _, hfx⟩ := hs m
        exact ⟨x, hfx⟩
      have hy_mem : y ∈ range f := hcl.mem_of_tendsto htend (Eventually.of_forall hs_mem)
      obtain ⟨x, rfl⟩ := hy_mem
      choose t htA hft using hs
      have hft_eq : f ∘ t = s := funext hft
      have htend_x : Tendsto t atTop (𝓝 x) := by
        rw [hf.isInducing.tendsto_nhds_iff, hft_eq]
        exact htend
      exact ⟨x, ⟨t, htA, htend_x⟩, rfl⟩
    · rintro ⟨x, ⟨t, htA, htend⟩, rfl⟩
      exact ⟨f ∘ t, fun m ↦ ⟨t m, htA m, rfl⟩, hf.continuous.continuousAt.tendsto.comp htend⟩

/-- `Sigma.mk n : X n → Σ m, X m` is an open embedding. -/
private theorem isOpenEmbedding_sigmaMk' {ι : Type*} {X : ι → Type*} [∀ i, TopologicalSpace (X i)]
    (n : ι) : IsOpenEmbedding (Sigma.mk n : X n → Σ m, X m) := by
  have hopen : IsOpenMap (Sigma.mk n : X n → Σ m, X m) := by
    intro U hUo
    rw [isOpen_sigma_iff]
    intro m
    by_cases hmn : m = n
    · subst hmn
      have heq : (Sigma.mk m : X m → _) ⁻¹' (Sigma.mk m '' U) = U :=
        Set.preimage_image_eq U sigma_mk_injective
      rwa [heq]
    · have heq : (Sigma.mk m : X m → _) ⁻¹' (Sigma.mk n '' U) = ∅ := by
        ext x
        simp [Ne.symm hmn]
      rw [heq]
      exact isOpen_empty
  exact ⟨⟨⟨le_antisymm continuous_sigmaMk.le_induced fun U hUo ↦
    ⟨Sigma.mk n '' U, hopen U hUo, Set.preimage_image_eq U sigma_mk_injective⟩⟩,
    sigma_mk_injective⟩, by rw [← Set.image_univ]; exact hopen univ isOpen_univ⟩

/-- `TBE-OP-0267 ↔ ¬TBE-OP-0064`. -/
theorem op0267_iff_not_op0064 :
    RecentProgress3Part1.ZfcCompactSequentialInfiniteSequentialOrder ↔
      ¬ SetTheoreticFlagship.ArhangelskiiFranklinSequentialOrder := by
  constructor
  · rintro ⟨X, tX, hC, hT2, hSeq, hInf⟩ ⟨n, hAll⟩
    exact hInf n (@hAll X tX hC hT2 hSeq)
  · intro hNot
    have hex : ∀ n : ℕ, ∃ (X : Type) (_ : TopologicalSpace X),
        CompactSpace X ∧ T2Space X ∧ SequentialSpace X ∧ ¬ HasFiniteSequentialOrderLe X n := by
      intro n
      by_contra hno
      apply hNot
      refine ⟨n, fun X tX hC hT2 hSeq ↦ ?_⟩
      by_contra hF
      exact hno ⟨X, tX, hC, hT2, hSeq, hF⟩
    choose X tX hC hT2 hSeq hNotLe using hex
    let _ : ∀ n, TopologicalSpace (X n) := tX
    have _ : ∀ n, CompactSpace (X n) := hC
    have _ : ∀ n, T2Space (X n) := hT2
    have _ : ∀ n, SequentialSpace (X n) := hSeq
    let S : Type := Σ n : ℕ, X n
    let Y : Type := OnePoint S
    -- Each summand `X n` is compact `T₂`, so `S` is locally compact `T₂`, and `Y = OnePoint S`
    -- is compact `T₂`.
    have _ : LocallyCompactSpace S := by
      refine ⟨fun ⟨n, x⟩ U hU ↦ ?_⟩
      have hpre : (Sigma.mk n : X n → S) ⁻¹' U ∈ 𝓝 x :=
        continuous_sigmaMk.continuousAt.preimage_mem_nhds hU
      have _ : LocallyCompactSpace (X n) := inferInstance
      obtain ⟨K, hKnhds, hKU, hKc⟩ := local_compact_nhds hpre
      refine ⟨Sigma.mk n '' K, ?_, by rintro _ ⟨y, hy, rfl⟩; exact hKU hy,
        hKc.image continuous_sigmaMk⟩
      obtain ⟨V, hVK, hVo, hxV⟩ := mem_nhds_iff.mp hKnhds
      exact Filter.mem_of_superset
        (((isOpenEmbedding_sigmaMk' n).isOpenMap V hVo).mem_nhds ⟨x, hxV, rfl⟩)
        (Set.image_mono hVK)
    have _ : T2Space S := inferInstance
    have _ : CompactSpace Y := inferInstance
    have _ : T2Space Y := inferInstance
    let f : ∀ n : ℕ, X n → Y := fun n x ↦ ((⟨n, x⟩ : S) : Y)
    have hf_open : ∀ n : ℕ, IsOpenEmbedding (f n) := fun n ↦
      OnePoint.isOpenEmbedding_coe.comp (isOpenEmbedding_sigmaMk' n)
    have hf_closed : ∀ n : ℕ, IsClosed (range (f n)) := fun n ↦ by
      have heq : range (f n) = f n '' univ := by simp
      rw [heq]
      exact (isCompact_univ.image (hf_open n).continuous).isClosed
    have hf_ce : ∀ n : ℕ, IsClosedEmbedding (f n) := fun n ↦
      ⟨(hf_open n).isEmbedding, hf_closed n⟩
    have hY_seq : SequentialSpace Y := by
      refine ⟨fun A hA ↦ ?_⟩
      rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro y hy
      cases y with
      | some p =>
        obtain ⟨n, x⟩ := p
        have hpre_seq : IsSeqClosed (f n ⁻¹' A) := hA.preimage (hf_open n).continuous.seqContinuous
        have hpre_cl : IsClosed (f n ⁻¹' A) := hpre_seq.isClosed
        have hUo : IsOpen (f n '' (f n ⁻¹' A)ᶜ) := (hf_open n).isOpenMap _ hpre_cl.isOpen_compl
        refine Filter.mem_of_superset (hUo.mem_nhds ⟨x, hy, rfl⟩) ?_
        rintro _ ⟨z, hz, rfl⟩
        exact hz
      | none =>
        have hfin : {n : ℕ | (f n ⁻¹' A).Nonempty}.Finite := by
          by_contra hinf
          have _ : Infinite {n : ℕ // (f n ⁻¹' A).Nonempty} := Set.infinite_coe_iff.mpr hinf
          let e : ℕ ↪ {n : ℕ // (f n ⁻¹' A).Nonempty} := Infinite.natEmbedding _
          let seq : ℕ → Y := fun k ↦ f (e k).val (e k).property.choose
          have hseqA : ∀ k, seq k ∈ A := fun k ↦ (e k).property.choose_spec
          have htend : Tendsto seq atTop (𝓝 (OnePoint.infty : Y)) := by
            rw [tendsto_nhds]
            intro U hUo hinfU
            have hKc : IsCompact (((↑) : S → Y) ⁻¹' U)ᶜ :=
              (OnePoint.isOpen_iff_of_mem hinfU).mp hUo |>.2
            have hKcov : (((↑) : S → Y) ⁻¹' U)ᶜ ⊆ ⋃ n : ℕ, range (Sigma.mk n : X n → S) :=
              fun p _ ↦ mem_iUnion.mpr ⟨p.1, p.2, rfl⟩
            obtain ⟨t, ht⟩ := hKc.elim_finite_subcover
              (fun n : ℕ ↦ range (Sigma.mk n : X n → S))
              (fun n ↦ (isOpenEmbedding_sigmaMk' n).isOpen_range) hKcov
            have hbad_fin : {k : ℕ | (e k).val ∈ t}.Finite :=
              t.finite_toSet.preimage (Subtype.val_injective.comp e.injective).injOn
            obtain ⟨N, hN⟩ := hbad_fin.bddAbove
            refine eventually_atTop.mpr ⟨N + 1, fun k hk ↦ ?_⟩
            by_contra hnotU
            have hpK : (⟨(e k).val, (e k).property.choose⟩ : S) ∈ (((↑) : S → Y) ⁻¹' U)ᶜ := hnotU
            obtain ⟨m, hmt, x, hxm⟩ := mem_iUnion₂.mp (ht hpK)
            have hmeq : m = (e k).val := congrArg Sigma.fst hxm
            have hkt : (e k).val ∈ t := hmeq ▸ hmt
            have hle : k ≤ N := hN hkt
            omega
          exact hy (hA hseqA htend)
        have hKcompact : IsCompact (((↑) : S → Y) ⁻¹' A) := by
          have heq : (((↑) : S → Y) ⁻¹' A) =
              ⋃ n ∈ hfin.toFinset, (Sigma.mk n : X n → S) '' (f n ⁻¹' A) := by
            ext ⟨n, x⟩
            simp only [mem_preimage, mem_iUnion, Set.Finite.mem_toFinset, mem_ofPred_eq, mem_image]
            constructor
            · intro hA'
              exact ⟨n, ⟨x, hA'⟩, x, hA', rfl⟩
            · rintro ⟨m, _, z, hzA, hmk⟩
              cases hmk
              exact hzA
          rw [heq]
          refine hfin.toFinset.isCompact_biUnion fun n _ ↦ ?_
          have hcl : IsClosed (f n ⁻¹' A) :=
            (hA.preimage (hf_open n).continuous.seqContinuous).isClosed
          exact hcl.isCompact.image continuous_sigmaMk
        have hKclosed : IsClosed (((↑) : S → Y) ⁻¹' A) := hKcompact.isClosed
        have hAopen : IsOpen Aᶜ := by
          rw [OnePoint.isOpen_iff_of_mem hy]
          have hpre : (((↑) : S → Y) ⁻¹' Aᶜ)ᶜ = (((↑) : S → Y) ⁻¹' A) := by
            ext p
            simp
          rw [hpre]
          exact ⟨hKclosed, hKcompact⟩
        exact hAopen.mem_nhds hy
    refine ⟨Y, inferInstance, inferInstance, inferInstance, hY_seq, fun n hLe ↦ ?_⟩
    apply hNotLe n
    intro A
    have h1 := hLe (f n '' A)
    rw [seqClosureNat_clopen_image (hf_open n) (hf_closed n) n A,
      (hf_ce n).closure_image_eq A] at h1
    exact Set.image_injective.mpr (hf_open n).injective h1

/-! ### 3–7. Fast B-Tier Equivalences (`+300`) -/

/-- `TBE-OP-2082 ↔ TBE-OP-1217`. -/
theorem op2082_iff_op1217 :
    PearlTopologyProceedings2.PrajsContinuousSurjectionInducesHyperspaceSurjection ↔
      Opit2Ch18To37.NadlerSurjectionContinuaImpliesSurjectionHyperspaces := by
  constructor
  · intro h X Y _ _ hX hY ⟨f, hfc, hfs⟩
    exact h X Y f hX hY hfc hfs
  · intro h X Y _ _ f hX hY hfc hfs
    exact h X Y hX hY ⟨f, hfc, hfs⟩

/-- `TBE-OP-3717 ↔ TBE-OP-2110`. -/
theorem op3717_iff_op2110 :
    PearlTopologyProceedings1.PearlD20MaNotChPerfectlyNormalLocallyCompactSubp ↔
      EncyclopediaAndHandbook.ReedMaNotChPerfectlyNormalLocallyCompactSubparacompact := by
  have hlt : (Cardinal.aleph 1 : Cardinal.{0}) < Cardinal.continuum ↔
      (𝔠 : Cardinal.{0}) ≠ (Cardinal.aleph 1 : Cardinal.{0}) := by
    constructor
    · exact ne_of_gt
    · intro hne
      exact lt_of_le_of_ne Cardinal.aleph_one_le_continuum hne.symm
  constructor
  · intro h hMA hlt'
    exact h ⟨hMA, hlt.mp hlt'⟩
  · rintro h ⟨hMA, hne⟩
    exact h hMA (hlt.mpr hne)

/-- Pointwise uniform continuity in `TkachukCpVol4` agrees with `UniformContinuous` for
`EncyclopediaAndHandbook.cpUniformity`. -/
private theorem uniformContinuous_cp_iff {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (φ : CpSpace X → CpSpace Y) :
    @UniformContinuous _ _ (EncyclopediaAndHandbook.cpUniformity X)
      (EncyclopediaAndHandbook.cpUniformity Y) φ ↔
      TkachukCpVol4.IsPointwiseUniformContinuous φ := by
  let _ : UniformSpace (CpSpace X) := EncyclopediaAndHandbook.cpUniformity X
  let _ : UniformSpace (CpSpace Y) := EncyclopediaAndHandbook.cpUniformity Y
  have hpi_basis : ∀ (Z : Type),
      (𝓤 (Z → ℝ)).HasBasis
        (fun p : Finset Z × ℝ ↦ 0 < p.2)
        (fun p ↦ {q : (Z → ℝ) × (Z → ℝ) | ∀ z ∈ p.1, |q.1 z - q.2 z| < p.2}) := fun Z ↦ by
    refine ⟨fun s ↦ ?_⟩
    rw [Pi.uniformity]
    constructor
    · intro hs
      rw [Filter.mem_iInf] at hs
      obtain ⟨I, hIfin, V, hV, hsub⟩ := hs
      classical
      have hV' : ∀ i : I, ∃ δ : ℝ, 0 < δ ∧
          ∀ q : (Z → ℝ) × (Z → ℝ), |q.1 i.val - q.2 i.val| < δ → q ∈ V i := fun i ↦ by
        obtain ⟨W, hW, hWV⟩ := Filter.mem_comap.mp (hV i)
        obtain ⟨δ, hδ, hδW⟩ := Metric.mem_uniformity_dist.mp hW
        exact ⟨δ, hδ, fun q hq ↦ hWV (hδW (by simpa [Real.dist_eq] using hq))⟩
      choose r hr_pos hrV using hV'
      let F' : Finset Z := hIfin.toFinset
      let r' : Z → ℝ := fun z ↦ if hz : z ∈ I then r ⟨z, hz⟩ else 1
      have hr'_pos : ∀ z : Z, 0 < r' z := fun z ↦ by
        dsimp only [r']
        split_ifs with hz
        · exact hr_pos ⟨z, hz⟩
        · exact zero_lt_one
      by_cases hFe : F'.Nonempty
      · let δ : ℝ := (F'.image r').min' (hFe.image r')
        have hδ : 0 < δ := by
          obtain ⟨z, _, hrz⟩ := Finset.mem_image.mp (Finset.min'_mem _ (hFe.image r'))
          exact show 0 < (F'.image r').min' (hFe.image r') from hrz ▸ hr'_pos z
        refine ⟨⟨F', δ⟩, hδ, fun q hq ↦ ?_⟩
        rw [hsub]
        refine mem_iInter.mpr fun ⟨z, hz⟩ ↦ ?_
        have hz' : z ∈ F' := hIfin.mem_toFinset.mpr hz
        have hle : δ ≤ r' z := Finset.min'_le _ _ (Finset.mem_image_of_mem r' hz')
        have hr'eq : r' z = r ⟨z, hz⟩ := by simp [r', hz]
        rw [hr'eq] at hle
        exact hrV ⟨z, hz⟩ q (lt_of_lt_of_le (hq z hz') hle)
      · rw [Finset.not_nonempty_iff_eq_empty] at hFe
        refine ⟨⟨∅, 1⟩, zero_lt_one, fun q _ ↦ ?_⟩
        rw [hsub]
        refine mem_iInter.mpr fun ⟨z, hz⟩ ↦ ?_
        have hz' : z ∈ F' := hIfin.mem_toFinset.mpr hz
        rw [hFe] at hz'
        exact False.elim (Finset.notMem_empty z hz')
    · rintro ⟨⟨F, δ⟩, hδ, hsub⟩
      refine Filter.mem_of_superset ?_ hsub
      have heq : {q : (Z → ℝ) × (Z → ℝ) | ∀ z ∈ F, |q.1 z - q.2 z| < δ} =
          ⋂ z ∈ F, {q : (Z → ℝ) × (Z → ℝ) | |q.1 z - q.2 z| < δ} := by
        ext q
        simp
      rw [heq, Filter.biInter_finset_mem]
      intro z _
      refine Filter.mem_iInf_of_mem z ?_
      refine Filter.mem_comap.mpr ⟨{p : ℝ × ℝ | dist p.1 p.2 < δ},
        Metric.mem_uniformity_dist.mpr ⟨δ, hδ, fun _ _ h ↦ h⟩, fun q hq ↦ ?_⟩
      simpa [Real.dist_eq] using hq
  have hcpX : (𝓤 (CpSpace X)).HasBasis (fun p : Finset X × ℝ ↦ 0 < p.2)
      (fun p ↦ {q : CpSpace X × CpSpace X | ∀ x ∈ p.1, |q.1.val x - q.2.val x| < p.2}) :=
    (hpi_basis X).comap (Prod.map (fun f : CpSpace X ↦ f.val) (fun f : CpSpace X ↦ f.val))
  have hcpY : (𝓤 (CpSpace Y)).HasBasis (fun p : Finset Y × ℝ ↦ 0 < p.2)
      (fun p ↦ {q : CpSpace Y × CpSpace Y | ∀ y ∈ p.1, |q.1.val y - q.2.val y| < p.2}) :=
    (hpi_basis Y).comap (Prod.map (fun f : CpSpace Y ↦ f.val) (fun f : CpSpace Y ↦ f.val))
  rw [UniformContinuous, Filter.tendsto_iff_comap,
    hcpX.le_basis_iff (hcpY.comap (fun q : CpSpace X × CpSpace X ↦ (φ q.1, φ q.2)))]
  constructor
  · intro h F ε hε
    obtain ⟨⟨K, δ⟩, hδ, hsub⟩ := h ⟨F, ε⟩ hε
    exact ⟨K, δ, hδ, fun f g hfg ↦ hsub (show (f, g) ∈ _ from hfg)⟩
  · rintro h ⟨F, ε⟩ hε
    obtain ⟨K, δ, hδ, hsub⟩ := h F ε hε
    exact ⟨⟨K, δ⟩, hδ, fun ⟨f, g⟩ hfg ↦ hsub f g hfg⟩

/-- `TBE-OP-2278 ↔ ¬TBE-OP-1111`. -/
theorem op2278_iff_not_op1111 :
    EncyclopediaAndHandbook.TEquivalentScatteredCompactaNotUEquivalent ↔
      ¬ TkachukCpVol4.CompactScatteredTEquivImpliesUEquiv := by
  have hu : ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      EncyclopediaAndHandbook.AreUEquivalent X Y ↔ TkachukCpVol4.AreUEquivalent X Y := by
    intro X Y _ _
    constructor <;> rintro ⟨e, h1, h2⟩
    · exact ⟨e, (uniformContinuous_cp_iff e).mp h1, (uniformContinuous_cp_iff e.symm).mp h2⟩
    · exact ⟨e, (uniformContinuous_cp_iff e).mpr h1, (uniformContinuous_cp_iff e.symm).mpr h2⟩
  constructor
  · rintro ⟨X, Y, tX, tY, hCX, hT2X, hScX, hCY, hT2Y, hScY, hTE, hNUE⟩ hAll
    have _ : NormalSpace X :=
      @NormalSpace.of_compactSpace_r1Space X tX hCX (@T2Space.r1Space X tX hT2X)
    have _ : NormalSpace Y :=
      @NormalSpace.of_compactSpace_r1Space Y tY hCY (@T2Space.r1Space Y tY hT2Y)
    exact hNUE ((hu X Y).mpr
      (@hAll X Y tX tY inferInstance inferInstance hCX hT2X hScX hCY hT2Y hScY hTE))
  · intro hNot
    by_contra hNo
    apply hNot
    intro X Y tX tY _ _ hCX hT2X hScX hCY hT2Y hScY hTE
    by_contra hNUE
    exact hNo ⟨X, Y, tX, tY, hCX, hT2X, hScX, hCY, hT2Y, hScY, hTE,
      fun h ↦ hNUE ((hu X Y).mp h)⟩

/-- `RecentProgress2.IsRealConvex` agrees with `QagtPartQ2.IsRealConvex`. -/
private theorem isRealConvex_rp2_iff_q2 {E : Type*} [AddCommGroup E] [Module ℝ E] {S : Set E} :
    RecentProgress2.IsRealConvex S ↔ QagtPartQ2.IsRealConvex S := by
  constructor
  · intro h x hx y hy t ht0 ht1
    have h' := h y hy x hx t ht0 ht1
    rwa [add_comm] at h'
  · intro h x hx y hy t ht0 ht1
    have h' := h y hy x hx t ht0 ht1
    rwa [add_comm] at h'

/-- `TBE-OP-1671 ↔ TBE-OP-0945`. -/
theorem op1671_iff_op0945 :
    RecentProgress2.RepovsSemenovMichaelGDeltaSelectionCharacterizesPropertyC ↔
      QagtPartQ2.GutevRepovsSemenovGDeltaSelectionImpliesCSpace := by
  have hC : ∀ (X : Type) [TopologicalSpace X],
      RecentProgress2.HasPropertyC X ↔ QagtPartQ2.IsCSpace X := fun X _ ↦ by
    constructor
    · intro h 𝒰 h𝒰
      obtain ⟨𝒱, h𝒱, hcov⟩ := h 𝒰 h𝒰
      refine ⟨𝒱, fun n ↦ ⟨fun V hV ↦ ⟨(h𝒱 n).1 V hV, (h𝒱 n).2.1 V hV⟩, ?_⟩, hcov⟩
      intro V₁ hV₁ V₂ hV₂ hne
      exact (h𝒱 n).2.2
        (show (⟨V₁, hV₁⟩ : 𝒱 n) ≠ ⟨V₂, hV₂⟩ from fun heq ↦ hne (congrArg Subtype.val heq))
    · intro h 𝒰 h𝒰
      obtain ⟨𝒱, h𝒱, hcov⟩ := h 𝒰 h𝒰
      refine ⟨𝒱, fun n ↦ ⟨fun V hV ↦ ((h𝒱 n).1 V hV).1, fun V hV ↦ ((h𝒱 n).1 V hV).2, ?_⟩, hcov⟩
      intro V₁ V₂ hne
      exact (h𝒱 n).2 V₁.property V₂.property (fun heq ↦ hne (Subtype.ext heq))
  constructor
  · intro h X _ hP hT2 hSel
    refine (hC X).mp (h X hP hT2 fun B _ _ Y Φ hComp hG hlsc hΦ ↦ ?_)
    exact hSel B hComp Y hG Φ hlsc fun x ↦
      ⟨(hΦ x).1, (hΦ x).2.1, isRealConvex_rp2_iff_q2.mp (hΦ x).2.2⟩
  · intro h X _ hP hT2 hSel
    refine (hC X).mpr (h X hP hT2 fun E _ _ hComp Y hG Φ hlsc hΦ ↦ ?_)
    exact hSel E Y Φ hComp hG hlsc fun x ↦
      ⟨(hΦ x).1, (hΦ x).2.1, isRealConvex_rp2_iff_q2.mpr (hΦ x).2.2⟩

/-- `TBE-OP-2621 ↔ TBE-OP-0945`. -/
theorem op2621_iff_op0945 :
    RecentProgress3Part2.RepovsSemenovGDeltaSelectionImpliesParacompactCSpace ↔
      QagtPartQ2.GutevRepovsSemenovGDeltaSelectionImpliesCSpace := by
  have hconv : ∀ {E : Type} [AddCommGroup E] [Module ℝ E] {S : Set E},
      RecentProgress3Part2.IsRealConvex S ↔ QagtPartQ2.IsRealConvex S := by
    intro E _ _ S
    constructor <;> intro h x hx y hy t ht0 ht1
    · have h' := h y hy x hx t ht0 ht1; rwa [add_comm] at h'
    · have h' := h y hy x hx t ht0 ht1; rwa [add_comm] at h'
  constructor
  · intro h X _ hP hT2 hSel
    exact h X hP hT2 fun B _ _ Y F hComp hG hF hlsc ↦
      hSel B hComp Y hG F hlsc fun x ↦ ⟨(hF x).1, (hF x).2.1, hconv.mp (hF x).2.2⟩
  · intro h X _ hP hT2 hSel
    exact h X hP hT2 fun E _ _ hComp Y hG Φ hlsc hΦ ↦
      hSel E Y Φ hComp hG (fun x ↦ ⟨(hΦ x).1, (hΦ x).2.1, hconv.mpr (hΦ x).2.2⟩) hlsc

/-! ### 8. `TBE-OP-1658 ↔ TBE-OP-1226` (`+60`) -/

/-- `TBE-OP-1658 ↔ TBE-OP-1226`. -/
theorem op1658_iff_op1226 :
    PearlTopologyProceedings2.Lewis93RogersJonesDecompositionElementsHereditarilyIndecomposable ↔
      PearlTopologyProceedings1.PearlF27JonesAposyndeticDecompElementsHi := by
  have hLx_eq : ∀ {X : Type} [TopologicalSpace X] (x : X),
      ({z : X | z = x ∨ z ∈ PearlTopologyProceedings2.JonesT {x}} : Set X) =
        {y : X | ∀ K : Set X, IsCompact K → IsConnected K → y ∈ interior K → x ∈ K} := by
    intro X _ x
    ext y
    simp only [mem_ofPred_eq, PearlTopologyProceedings2.JonesT]
    constructor
    · rintro (rfl | hy) K hKc hKconn hyint
      · exact interior_subset hyint
      · obtain ⟨z, hzK, hzx⟩ := hy K hKc hKconn hyint
        exact (mem_singleton_iff.mp hzx) ▸ hzK
    · intro hy
      exact Or.inr fun K hKc hKconn hyint ↦ ⟨x, hy K hKc hKconn hyint, rfl⟩
  constructor
  · intro h X _ hMC hDec hHom hNApo x
    have hNontriv :
        ({z : X | z = x ∨ z ∈ PearlTopologyProceedings2.JonesT {x}} : Set X).Nontrivial := by
      have hNotAll : ¬ ∀ a b : X, a ≠ b →
          ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ b ∉ K ∧ a ∈ interior K :=
        fun hall ↦ hNApo ⟨hMC.1, hall⟩
      push Not at hNotAll
      obtain ⟨p, q, hpq, hno⟩ := hNotAll
      obtain ⟨e, heq⟩ := hHom q x
      have hx_mem : x ∈ ({z : X | z = x ∨ z ∈ PearlTopologyProceedings2.JonesT {x}} : Set X) :=
        Or.inl rfl
      have hep_ne : e p ≠ x := fun he ↦ hpq (e.injective (he.trans heq.symm))
      have hep_mem :
          e p ∈ ({z : X | z = x ∨ z ∈ PearlTopologyProceedings2.JonesT {x}} : Set X) := by
        rw [hLx_eq]
        intro K hKc hKconn hepInt
        have heq_img : e ⁻¹' K = e.symm '' K := (congrFun e.image_symm K).symm
        have hK'c : IsCompact (e ⁻¹' K) := by
          rw [heq_img]
          exact hKc.image e.symm.continuous
        have hK'conn : IsConnected (e ⁻¹' K) := by
          rw [heq_img]
          exact hKconn.image e.symm e.symm.continuous.continuousOn
        have hpInt : p ∈ interior (e ⁻¹' K) := by
          rw [← e.preimage_interior]
          exact hepInt
        have hqK' : q ∈ e ⁻¹' K := by
          by_contra hqnot
          exact hno (e ⁻¹' K) hK'c hK'conn hqnot hpInt
        simpa [heq] using hqK'
      exact ⟨e p, hep_mem, x, hx_mem, hep_ne⟩
    have hhi := h X hMC hDec hNApo hHom x hNontriv
    dsimp only at hhi ⊢
    rwa [hLx_eq x] at hhi
  · intro h X _ hMC hDec hNApo hHom x
    dsimp only
    intro _
    have hhi := h X hMC hDec hHom hNApo x
    dsimp only at hhi
    rwa [← hLx_eq x] at hhi

/-! ### 9. `TBE-OP-1781 ↔ ¬TBE-OP-0399` (`+60`) -/

/-- An open subspace of a locally connected space is locally connected. -/
private theorem locallyConnectedSpace_of_isOpen {X : Type*} [TopologicalSpace X]
    [LocallyConnectedSpace X] {U : Set X} (hUo : IsOpen U) : LocallyConnectedSpace U := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x s hs
  obtain ⟨V, hVs, hVo, hxV⟩ := mem_nhds_iff.mp hs
  have hV'o : IsOpen ((Subtype.val : U → X) '' V) := hUo.isOpenEmbedding_subtypeVal.isOpenMap V hVo
  obtain ⟨W, hWV', hWo, hxW, hWconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹LocallyConnectedSpace X›
      x.val _ (hV'o.mem_nhds ⟨x, hxV, rfl⟩)
  have hWU : W ⊆ U := hWV'.trans (by rintro _ ⟨y, _, rfl⟩; exact y.property)
  refine ⟨Subtype.val ⁻¹' W, ?_, hWo.preimage continuous_subtypeVal, hxW, ?_⟩
  · intro y hy
    obtain ⟨z, hzV, hzy⟩ := hWV' hy
    exact hVs ((Subtype.val_injective hzy) ▸ hzV)
  · let g : W → U := fun w ↦ ⟨w.val, hWU w.property⟩
    have hg_cont : Continuous g := continuous_subtypeVal.subtype_mk _
    have hg_img : g '' (univ : Set W) = (Subtype.val : U → X) ⁻¹' W := by
      ext y
      simp only [mem_image, mem_univ, true_and, mem_preimage, g]
      exact ⟨fun ⟨w, hw⟩ ↦ hw ▸ w.property, fun hy ↦ ⟨⟨y.val, hy⟩, rfl⟩⟩
    rw [← hg_img]
    have _ : ConnectedSpace W := isConnected_iff_connectedSpace.mp hWconn
    exact isConnected_univ.image g hg_cont.continuousOn

/-- A clopen subspace of a perfectly normal space is perfectly normal. -/
private theorem perfectlyNormalSpace_of_isClopen {X : Type*} [TopologicalSpace X]
    [PerfectlyNormalSpace X] {C : Set X} (hCcl : IsClosed C) : PerfectlyNormalSpace C := by
  have _ : NormalSpace C := by
    constructor
    intro A B hAc hBc hdisj
    have hA'c : IsClosed ((Subtype.val : C → X) '' A) := hCcl.isClosedMap_subtypeVal A hAc
    have hB'c : IsClosed ((Subtype.val : C → X) '' B) := hCcl.isClosedMap_subtypeVal B hBc
    have hdisj' : Disjoint ((Subtype.val : C → X) '' A) ((Subtype.val : C → X) '' B) :=
      Set.disjoint_image_of_injective Subtype.val_injective hdisj
    obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ := normal_separation hA'c hB'c hdisj'
    exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hUo.preimage continuous_subtypeVal,
      hVo.preimage continuous_subtypeVal, fun a ha ↦ hAU ⟨a, ha, rfl⟩,
      fun b hb ↦ hBV ⟨b, hb, rfl⟩, hUV.preimage Subtype.val⟩
  refine ⟨fun F hFc ↦ ?_⟩
  have hF'c : IsClosed ((Subtype.val : C → X) '' F) := hCcl.isClosedMap_subtypeVal F hFc
  have hG : IsGδ ((Subtype.val : C → X) '' F) := PerfectlyNormalSpace.closed_gdelta hF'c
  have hpre : (Subtype.val : C → X) ⁻¹' (Subtype.val '' F) = F :=
    Set.preimage_image_eq F Subtype.val_injective
  rw [← hpre]
  exact hG.preimage continuous_subtypeVal

/-- `TBE-OP-1781 ↔ ¬TBE-OP-0399`. -/
theorem op1781_iff_not_op0399 :
    FrontierMined.Vol1ZfcCompactT6LocallyConnectedNonMetrizable ↔
      ¬ CompactaAndHomogeneity.RudinLocallyConnectedPerfectCompactumMetrizable := by
  constructor
  · rintro ⟨X, tX, hC, hT2, _, hLC, hPN, hNM⟩ hAll
    exact hNM (@hAll X tX hC hT2 hLC hPN)
  · intro hNot
    have hex : ∃ (X : Type) (_ : TopologicalSpace X),
        CompactSpace X ∧ T2Space X ∧ LocallyConnectedSpace X ∧ PerfectlyNormalSpace X ∧
        ¬ MetrizableSpace X := by
      by_contra hNo
      apply hNot
      intro X tX hC hT2 hLC hPN
      by_contra hNM
      exact hNo ⟨X, tX, hC, hT2, hLC, hPN, hNM⟩
    obtain ⟨X, tX, hC, hT2, hLC, hPN, hNM⟩ := hex
    -- `X` is covered by its clopen connected components; compactness gives a finite subcover.
    have hcov : (univ : Set X) ⊆ ⋃ x : X, connectedComponent x :=
      fun x _ ↦ mem_iUnion.mpr ⟨x, mem_connectedComponent⟩
    obtain ⟨F, hFcov⟩ := isCompact_univ.elim_finite_subcover
      (fun x : X ↦ connectedComponent x) (fun _ ↦ isOpen_connectedComponent) hcov
    -- If every component `connectedComponent x` (`x ∈ F`) were metrizable, it would be compact
    -- metrizable hence second-countable, making `X` second-countable and metrizable by Urysohn.
    have hex_nm : ∃ x ∈ F, ¬ MetrizableSpace (connectedComponent x) := by
      by_contra hall
      push Not at hall
      have hsc_comp : ∀ x : F, SecondCountableTopology (connectedComponent x.val) := fun x ↦ by
        have _ : CompactSpace (connectedComponent x.val) :=
          isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact
        have _ : MetrizableSpace (connectedComponent x.val) := hall x.val x.property
        let _ : MetricSpace (connectedComponent x.val) :=
          metrizableSpaceMetric (connectedComponent x.val)
        exact inferInstance
      have hB : ∀ x : F, ∃ B : Set (Set (connectedComponent x.val)),
          B.Countable ∧ IsTopologicalBasis B := fun x ↦ by
        have _ := hsc_comp x
        obtain ⟨B, hBc, _, hBbas⟩ := exists_countable_basis (connectedComponent x.val)
        exact ⟨B, hBc, hBbas⟩
      choose B hBcnt hBbas using hB
      let ℬ : Set (Set X) :=
        ⋃ x : F, (fun U : Set (connectedComponent x.val) ↦ (Subtype.val : _ → X) '' U) '' B x
      have hℬcnt : ℬ.Countable := Set.countable_iUnion fun x ↦ (hBcnt x).image _
      have hℬbas : IsTopologicalBasis ℬ := by
        refine isTopologicalBasis_of_isOpen_of_nhds (fun V hV ↦ ?_) (fun p U hpU hUo ↦ ?_)
        · obtain ⟨x, U, hUB, rfl⟩ := mem_iUnion.mp hV
          exact isOpen_connectedComponent.isOpenEmbedding_subtypeVal.isOpenMap U
            ((hBbas x).isOpen hUB)
        · obtain ⟨x, hxF, hpx⟩ := mem_iUnion₂.mp (hFcov (mem_univ p))
          have hpre_o : IsOpen ((Subtype.val : connectedComponent x → X) ⁻¹' U) :=
            hUo.preimage continuous_subtypeVal
          obtain ⟨V, hVB, hpV, hVU⟩ :=
            (hBbas ⟨x, hxF⟩).exists_subset_of_mem_open
              (show (⟨p, hpx⟩ : connectedComponent x) ∈ _ from hpU) hpre_o
          refine ⟨Subtype.val '' V, mem_iUnion.mpr ⟨⟨x, hxF⟩, V, hVB, rfl⟩,
            ⟨⟨p, hpx⟩, hpV, rfl⟩, ?_⟩
          rintro _ ⟨q, hqV, rfl⟩
          exact hVU hqV
      have _ : SecondCountableTopology X := ⟨⟨ℬ, hℬcnt, hℬbas.eq_generateFrom⟩⟩
      exact hNM (metrizableSpace_of_t3_secondCountable X)
    obtain ⟨x, _, hxnm⟩ := hex_nm
    refine ⟨connectedComponent x, inferInstance,
      isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact,
      inferInstance,
      isPreconnected_iff_preconnectedSpace.mp isPreconnected_connectedComponent,
      locallyConnectedSpace_of_isOpen isOpen_connectedComponent,
      perfectlyNormalSpace_of_isClopen isClosed_connectedComponent,
      hxnm⟩

/-! ### 10. `TBE-OP-1680 ↔ TBE-OP-0212` (`+60`) -/

/-- Every infinite Hausdorff space has cellularity at least `ℵ₀`. -/
private theorem aleph0_le_topCellularity_of_infinite_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] [Infinite X] : (ℵ₀ : Cardinal.{0}) ≤ topCellularity X := by
  -- Either every point is isolated (so infinitely many open singletons), or some non-isolated
  -- point `p` lets us carve out a countably infinite pairwise disjoint sequence of open sets.
  by_cases hall : ∀ x : X, IsOpen ({x} : Set X)
  · have hle : #X ≤ topCellularity X := by
      refine le_csSup ?_ ⟨(fun x : X ↦ ({x} : Set X)) '' univ, ?_, ?_, ?_⟩
      · refine ⟨#(Set X), ?_⟩
        rintro _ ⟨𝒰, _, _, rfl⟩
        exact Cardinal.mk_set_le 𝒰
      · rintro _ ⟨x, _, rfl⟩
        exact ⟨hall x, singleton_nonempty x⟩
      · rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ hne
        exact disjoint_singleton.mpr fun hxy ↦ hne (congrArg singleton hxy)
      · rw [image_univ]
        exact Cardinal.mk_range_eq _ singleton_injective
    exact (Cardinal.aleph0_le_mk X).trans hle
  · push Not at hall
    obtain ⟨p, hp⟩ := hall
    -- Recursively build open neighborhoods `U n ∋ p` and disjoint nonempty open `V n ⊆ U n`
    -- with `U (n + 1) ⊆ U n` and `Disjoint (V n) (U (n + 1))`.
    have hstep : ∀ U : Set X, IsOpen U → p ∈ U →
        ∃ (V U' : Set X), IsOpen V ∧ V.Nonempty ∧ IsOpen U' ∧ p ∈ U' ∧
          V ⊆ U ∧ U' ⊆ U ∧ Disjoint V U' := fun U hUo hpU ↦ by
      have hne : ∃ q ∈ U, q ≠ p := by
        by_contra hno
        push Not at hno
        have heq : U = {p} := by
          ext q
          exact ⟨fun hq ↦ hno q hq, fun hq ↦ hq ▸ hpU⟩
        exact hp (heq ▸ hUo)
      obtain ⟨q, hqU, hqp⟩ := hne
      obtain ⟨V₀, U₀, hV₀o, hU₀o, hqV₀, hpU₀, hdisj⟩ := t2_separation hqp
      exact ⟨V₀ ∩ U, U₀ ∩ U, hV₀o.inter hUo, ⟨q, hqV₀, hqU⟩, hU₀o.inter hUo, ⟨hpU₀, hpU⟩,
        inter_subset_right, inter_subset_right, hdisj.mono inter_subset_left inter_subset_left⟩
    let step : ℕ → Σ' (U : Set X), IsOpen U ∧ p ∈ U :=
      Nat.rec ⟨univ, isOpen_univ, mem_univ p⟩ fun _ st ↦
        let h := hstep st.1 st.2.1 st.2.2
        ⟨(h.choose_spec).choose, (h.choose_spec).choose_spec.2.2.1,
          (h.choose_spec).choose_spec.2.2.2.1⟩
    let V : ℕ → Set X := fun n ↦ (hstep (step n).1 (step n).2.1 (step n).2.2).choose
    have hVo : ∀ n, IsOpen (V n) := fun n ↦
      (hstep (step n).1 (step n).2.1 (step n).2.2).choose_spec.choose_spec.1
    have hVne : ∀ n, (V n).Nonempty := fun n ↦
      (hstep (step n).1 (step n).2.1 (step n).2.2).choose_spec.choose_spec.2.1
    have hVsub : ∀ n, V n ⊆ (step n).1 := fun n ↦
      (hstep (step n).1 (step n).2.1 (step n).2.2).choose_spec.choose_spec.2.2.2.2.1
    have hUanti : ∀ {m n}, m ≤ n → (step n).1 ⊆ (step m).1 := by
      intro m n hmn
      induction n with
      | zero => rw [Nat.eq_zero_of_le_zero hmn]
      | succ n ih =>
        rcases eq_or_lt_of_le hmn with rfl | hlt
        · exact Subset.rfl
        · exact ((hstep (step n).1 (step n).2.1 (step n).2.2).choose_spec.choose_spec
            |>.2.2.2.2.2.1).trans (ih (Nat.lt_succ_iff.mp hlt))
    have hVdisj : Pairwise (fun m n ↦ Disjoint (V m) (V n)) := by
      intro m n hmn
      have hlt_disj : ∀ {a b : ℕ}, a < b → Disjoint (V a) (V b) := fun {a b} hab ↦ by
        have h1 : Disjoint (V a) (step (a + 1)).1 :=
          (hstep (step a).1 (step a).2.1 (step a).2.2).choose_spec.choose_spec.2.2.2.2.2.2
        exact h1.mono_right ((hVsub b).trans (hUanti (Nat.succ_le_of_lt hab)))
      rcases lt_or_gt_of_ne hmn with h | h
      · exact hlt_disj h
      · exact (hlt_disj h).symm
    have hVinj : Injective V := fun m n heq ↦ by
      by_contra hne
      obtain ⟨x, hx⟩ := hVne m
      exact Set.disjoint_left.mp (hVdisj hne) hx (heq ▸ hx)
    refine le_csSup ?_ ⟨range V, ?_, ?_, ?_⟩
    · refine ⟨#(Set X), ?_⟩
      rintro _ ⟨𝒰, _, _, rfl⟩
      exact Cardinal.mk_set_le 𝒰
    · rintro _ ⟨n, rfl⟩
      exact ⟨hVo n, hVne n⟩
    · rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne
      exact hVdisj fun hmn ↦ hne (congrArg V hmn)
    · rw [Cardinal.mk_range_eq V hVinj, Cardinal.mk_nat]

/-- For any nonempty space, `1 ≤ topTightness X`. -/
private theorem one_le_topTightness {X : Type} [TopologicalSpace X] [Nonempty X] :
    (1 : Cardinal.{0}) ≤ topTightness X := by
  refine le_csInf ⟨#X, fun A _ hx ↦ ⟨A, Subset.rfl, Cardinal.mk_set_le A, hx⟩⟩ ?_
  rintro κ hκ
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨B, hBA, hBκ, hxB⟩ := hκ {x} x (subset_closure (mem_singleton x))
  have hBne : B.Nonempty := by
    by_contra hempty
    rw [Set.not_nonempty_iff_eq_empty] at hempty
    rw [hempty, closure_empty] at hxB
    exact hxB
  have h1B : (1 : Cardinal.{0}) ≤ #B :=
    Cardinal.one_le_iff_ne_zero.mpr (Cardinal.mk_ne_zero_iff.mpr hBne.to_subtype)
  exact h1B.trans hBκ

/-- For any finite Hausdorff space, `topCellularity X = #X` and `topDensity X = #X`. -/
private theorem not_cellularity_mul_tightness_lt_density_of_finite {X : Type} [TopologicalSpace X]
    [T2Space X] (hfin : Finite X) : ¬ topCellularity X * topTightness X < topDensity X := by
  rcases isEmpty_or_nonempty X with hE | hNE
  · have hd0 : topDensity X = 0 := by
      refine le_antisymm (csInf_le (OrderBot.bddBelow _) ⟨∅, ?_, by simp⟩) (OrderBot.bot_le _)
      intro x; exact isEmptyElim x
    rw [hd0]
    exact not_lt_of_ge (OrderBot.bot_le _)
  · have _ : DiscreteTopology X := inferInstance
    have hc : #X ≤ topCellularity X := by
      refine le_csSup ?_ ⟨range (fun x : X ↦ ({x} : Set X)), ?_, ?_, ?_⟩
      · refine ⟨#(Set X), ?_⟩
        rintro _ ⟨𝒰, _, _, rfl⟩
        exact Cardinal.mk_set_le 𝒰
      · rintro _ ⟨x, rfl⟩
        exact ⟨isOpen_discrete _, singleton_nonempty x⟩
      · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
        exact disjoint_singleton.mpr fun hxy ↦ hne (congrArg singleton hxy)
      · exact Cardinal.mk_range_eq _ singleton_injective
    have hd : topDensity X ≤ #X :=
      csInf_le (OrderBot.bddBelow _) ⟨univ, dense_univ, by simp⟩
    have ht : (1 : Cardinal.{0}) ≤ topTightness X := one_le_topTightness
    have hle : #X ≤ topCellularity X * topTightness X := by
      calc #X = #X * 1 := (mul_one _).symm
        _ ≤ topCellularity X * topTightness X := mul_le_mul' hc ht
    exact not_lt_of_ge (hd.trans hle)

/-- For any infinite cardinal `κ`, the compact ordinal space `WithTop κ.ord.ToType` (in `Type 0`)
has cellularity `κ` and tightness `κ`. -/
private theorem ordWithTop_invariants (κ : Cardinal.{0}) (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    ∃ (Z : Type) (tZ : TopologicalSpace Z),
      @CompactSpace Z tZ ∧ @T2Space Z tZ ∧
      @topCellularity Z tZ = κ ∧ @topTightness Z tZ = κ := by
  let Z : Type := WithTop κ.ord.ToType
  let _ : TopologicalSpace Z := Preorder.topology Z
  have _ : OrderTopology Z := ⟨rfl⟩
  let e : Set.Iio κ.ord ≃o κ.ord.ToType := Ordinal.ToType.mk
  have hWT : ∀ z : Z, z = ⊤ ∨ ∃ c : κ.ord.ToType, z = (c : Z) := fun z ↦
    match z with
    | none => Or.inl rfl
    | some c => Or.inr ⟨c, rfl⟩
  have hord_succ : ∀ α : Ordinal.{0}, α < κ.ord → Order.succ α < κ.ord :=
    fun _ hα ↦ (Cardinal.isSuccLimit_ord hκ).succ_lt hα
  have hord_pos : (0 : Ordinal.{0}) < κ.ord :=
    Cardinal.lt_ord.mpr (by simpa using lt_of_lt_of_le Cardinal.aleph0_pos hκ)
  have hZcard : #Z = κ := by
    have h1 : #κ.ord.ToType = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
    have h2 : #Z = #κ.ord.ToType + 1 := Cardinal.mk_option
    rw [h2, h1, Cardinal.add_one_eq hκ]
  -- Every well-ordered linear order with a top element is compact in the order topology.
  have hCpt : CompactSpace Z := by
    have hwf : WellFounded ((· < ·) : Z → Z → Prop) := wellFounded_lt
    rw [← isCompact_univ_iff, isCompact_iff_ultrafilter_le_nhds]
    intro f _
    let S : Set Z := {a : Z | Iic a ∈ f}
    have hSne : S.Nonempty := ⟨⊤, by simp only [S, mem_ofPred_eq, Iic_top]; exact Filter.univ_mem⟩
    let m : Z := hwf.min S hSne
    have hmS : m ∈ S := hwf.min_mem S hSne
    have hm_min : ∀ a : Z, a < m → Iic a ∉ f := fun a ham haS ↦ hwf.not_lt_min S haS ham
    refine ⟨m, mem_univ m, ?_⟩
    -- Show every subbasic open `Ioi a` (`a < m`) and `Iio b` (`m < b`) belongs to `f`.
    have hIoi : ∀ a : Z, a < m → Ioi a ∈ f := fun a ham ↦ by
      have hcompl : (Iic a)ᶜ = Ioi a := Set.compl_Iic
      rw [← hcompl]
      exact Ultrafilter.compl_mem_iff_notMem.mpr (hm_min a ham)
    have hIio : ∀ b : Z, m < b → Iio b ∈ f := fun b hmb ↦
      Filter.mem_of_superset hmS fun x hx ↦ lt_of_le_of_lt hx hmb
    -- Since `OrderTopology Z` is generated by `{Ioi a}` and `{Iio b}`, `f ≤ 𝓝 m`.
    rw [OrderTopology.topology_eq_generate_intervals (α := Z)]
    rw [nhds_generateFrom]
    refine le_iInf fun s ↦ le_iInf fun ⟨hms, hs⟩ ↦ ?_
    rw [Filter.le_principal_iff]
    rcases hs with ⟨a, rfl | rfl⟩
    · exact hIoi a hms
    · exact hIio a hms
  refine ⟨Z, inferInstance, hCpt, inferInstance, ?_, ?_⟩
  · -- `topCellularity Z = κ`
    refine le_antisymm ?_ ?_
    · refine csSup_le ⟨0, ∅, by simp, by simp, by simp⟩ ?_
      rintro μ ⟨𝒰, h𝒰, hdisj, rfl⟩
      choose pt hpt using fun U : 𝒰 ↦ (h𝒰 U.val U.property).2
      have hinj : Injective pt := fun U V hUV ↦ by
        by_contra hne
        exact Set.disjoint_left.mp (hdisj U.property V.property (fun h ↦ hne (Subtype.ext h)))
          (hpt U) (hUV ▸ hpt V)
      exact (Cardinal.mk_le_of_injective hinj).trans hZcard.le
    · -- Every successor `e ⟨Order.succ (e.symm a).val, _⟩` is isolated in `Z`.
      let succZ : κ.ord.ToType → Z := fun a ↦
        (e ⟨Order.succ (e.symm a).val, hord_succ _ (e.symm a).property⟩ : Z)
      have hsucc_inj : Injective succZ := fun a b h ↦ by
        have h1 := e.injective (WithTop.coe_injective h)
        have h2 : Order.succ (e.symm a).val = Order.succ (e.symm b).val := congrArg Subtype.val h1
        exact e.symm.injective (Subtype.ext (Order.succ_injective h2))
      have hsucc_open : ∀ a : κ.ord.ToType, IsOpen ({succZ a} : Set Z) := fun a ↦ by
        let α := (e.symm a).val
        have hα : α < κ.ord := (e.symm a).property
        have hα1 : Order.succ α < κ.ord := hord_succ α hα
        have hα2 : Order.succ (Order.succ α) < κ.ord := hord_succ _ hα1
        let lo : Z := (a : Z)
        let hi : Z := (e ⟨Order.succ (Order.succ α), hα2⟩ : Z)
        have heq : ({succZ a} : Set Z) = Ioo lo hi := by
          ext z
          rcases hWT z with rfl | ⟨c, rfl⟩
          · simp only [mem_singleton_iff, mem_Ioo, succZ, hi]
            exact ⟨fun h ↦ absurd h WithTop.top_ne_coe, fun ⟨_, h⟩ ↦ absurd h not_top_lt⟩
          · simp only [mem_singleton_iff, mem_Ioo, succZ, lo, hi]
            rw [WithTop.coe_injective.eq_iff, WithTop.coe_lt_coe, WithTop.coe_lt_coe]
            have hlo : e ⟨α, hα⟩ = a := e.apply_symm_apply a
            have hce : c = e (e.symm c) := (e.apply_symm_apply c).symm
            conv_lhs => rw [hce, e.injective.eq_iff]
            conv_rhs => rw [hce, ← hlo, e.lt_iff_lt, e.lt_iff_lt]
            simp only [Subtype.ext_iff]
            constructor
            · intro hEq
              have hEq' : (e.symm c).val = Order.succ α := hEq
              refine ⟨?_, ?_⟩
              · change α < (e.symm c).val
                rw [hEq']
                exact Order.lt_succ α
              · change (e.symm c).val < Order.succ (Order.succ α)
                rw [hEq']
                exact Order.lt_succ (Order.succ α)
            · rintro ⟨h1, h2⟩
              exact le_antisymm (Order.le_of_lt_succ h2) (Order.succ_le_of_lt h1)
        rw [heq]
        exact isOpen_Ioo
      refine le_csSup ?_ ⟨range (singleton ∘ succZ), ?_, ?_, ?_⟩
      · refine ⟨#(Set Z), ?_⟩
        rintro _ ⟨𝒰, _, _, rfl⟩
        exact Cardinal.mk_set_le 𝒰
      · rintro _ ⟨a, rfl⟩
        exact ⟨hsucc_open a, singleton_nonempty _⟩
      · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
        exact disjoint_singleton.mpr fun h ↦ hne (congrArg singleton h)
      · rw [Cardinal.mk_range_eq _ (singleton_injective.comp hsucc_inj),
          Cardinal.mk_toType, Cardinal.card_ord]
  · -- `topTightness Z = κ`
    refine le_antisymm ?_ ?_
    · refine csInf_le (OrderBot.bddBelow _) ?_
      intro A _ hx
      exact ⟨A, Subset.rfl, (Cardinal.mk_set_le A).trans hZcard.le, hx⟩
    · refine le_csInf ⟨#Z, fun A _ hx ↦ ⟨A, Subset.rfl, Cardinal.mk_set_le A, hx⟩⟩ ?_
      intro μ hμ
      by_contra hlt
      have hμlt : μ < κ := not_le.mp hlt
      have hex_reg : ∃ lam : Cardinal.{0}, lam.IsRegular ∧ μ < lam ∧ lam ≤ κ := by
        by_cases hμfin : μ < ℵ₀
        · exact ⟨ℵ₀, Cardinal.isRegular_aleph0, hμfin, hκ⟩
        · exact ⟨Order.succ μ, Cardinal.isRegular_succ (not_lt.mp hμfin),
            Order.lt_succ μ, Order.succ_le_of_lt hμlt⟩
      obtain ⟨lam, hlam_reg, hμlt_lam, hlam_leκ⟩ := hex_reg
      have hlam_ord_le : lam.ord ≤ κ.ord := Cardinal.ord_le_ord.mpr hlam_leκ
      have hlam_succ : ∀ α : Ordinal.{0}, α < lam.ord → Order.succ α < lam.ord :=
        fun _ hα ↦ (Cardinal.isSuccLimit_ord hlam_reg.aleph0_le).succ_lt hα
      have hlam_pos : (0 : Ordinal.{0}) < lam.ord :=
        Cardinal.lt_ord.mpr (by simpa using lt_of_lt_of_le Cardinal.aleph0_pos hlam_reg.aleph0_le)
      let x : Z := if h : lam.ord < κ.ord then (e ⟨lam.ord, h⟩ : Z) else ⊤
      let A : Set Z := Iio x
      have hx_ord_lt :
          ∀ z : Z, z ∈ A ↔ ∃ a : κ.ord.ToType, z = (a : Z) ∧ (e.symm a).val < lam.ord := by
        intro z
        simp only [A, mem_Iio, x]
        split_ifs with hlt_top
        · rcases hWT z with rfl | ⟨c, rfl⟩
          · simp only [not_top_lt, false_iff, not_exists, not_and]
            intro a h; exact absurd h WithTop.top_ne_coe
          · rw [WithTop.coe_lt_coe]
            simp only [WithTop.coe_injective.eq_iff, exists_eq_left']
            have hce : c = e (e.symm c) := (e.apply_symm_apply c).symm
            conv_lhs => rw [hce, e.lt_iff_lt]
            rfl
        · have heq_top : lam.ord = κ.ord := le_antisymm hlam_ord_le (not_lt.mp hlt_top)
          rcases hWT z with rfl | ⟨c, rfl⟩
          · simp only [lt_self_iff_false, false_iff, not_exists, not_and]
            intro a h; exact absurd h WithTop.top_ne_coe
          · simp only [WithTop.coe_injective.eq_iff, exists_eq_left']
            exact ⟨fun _ ↦ by rw [heq_top]; exact (e.symm c).property, fun _ ↦ WithTop.coe_lt_top c⟩
      have hx_cl : x ∈ closure A := by
        rw [mem_closure_iff_nhds]
        intro U hU
        have hbot_lt : ((e ⟨0, hord_pos⟩ : κ.ord.ToType) : Z) < x :=
          (hx_ord_lt _).mpr ⟨e ⟨0, hord_pos⟩, rfl, by simpa using hlam_pos⟩
        obtain ⟨a, hax, hsub⟩ := exists_Ioc_subset_of_mem_nhds hU ⟨_, hbot_lt⟩
        obtain ⟨a₀, rfl, ha₀⟩ := (hx_ord_lt a).mp hax
        let hsucc_lt : Order.succ (e.symm a₀).val < κ.ord :=
          (hlam_succ _ ha₀).trans_le hlam_ord_le
        let y : Z := (e ⟨Order.succ (e.symm a₀).val, hsucc_lt⟩ : Z)
        have hay : (a₀ : Z) < y := by
          rw [WithTop.coe_lt_coe]
          have h1 : e (e.symm a₀) < e ⟨Order.succ (e.symm a₀).val, hsucc_lt⟩ :=
            e.lt_iff_lt.mpr (Order.lt_succ (e.symm a₀).val)
          simpa using h1
        have hyA : y ∈ A := (hx_ord_lt y).mpr ⟨_, rfl, by simpa using hlam_succ _ ha₀⟩
        exact ⟨y, hsub ⟨hay, le_of_lt hyA⟩, hyA⟩
      obtain ⟨B, hBA, hBμ, hxB⟩ := hμ A x hx_cl
      -- Map `B` into `lam.ord.ToType`; since `#B ≤ μ < lam = Order.cof lam.ord.ToType`,
      -- its image is bounded in `lam.ord.ToType`.
      let eL : Set.Iio lam.ord ≃o lam.ord.ToType := Ordinal.ToType.mk
      let g : B → lam.ord.ToType := fun b ↦
        eL ⟨(e.symm ((hx_ord_lt b.val).mp (hBA b.property)).choose).val,
          ((hx_ord_lt b.val).mp (hBA b.property)).choose_spec.2⟩
      have hB_bdd : ∃ β : lam.ord.ToType, ∀ b : B, g b ≤ β := by
        by_contra hno
        push Not at hno
        have h_isCof : IsCofinal (range g) := fun y ↦ by
          obtain ⟨b, hb⟩ := hno y
          exact ⟨g b, ⟨b, rfl⟩, le_of_lt hb⟩
        have hcof_le : Order.cof lam.ord.ToType ≤ #(range g) := Order.cof_le h_isCof
        have hcof_eq : Order.cof lam.ord.ToType = lam := by
          rw [Ordinal.cof_toType, hlam_reg.cof_ord]
        have hcard_le : #(range g) ≤ #B := Cardinal.mk_range_le
        rw [hcof_eq] at hcof_le
        exact not_lt_of_ge (hcof_le.trans (hcard_le.trans hBμ)) hμlt_lam
      obtain ⟨β, hβbound⟩ := hB_bdd
      let βZ : Z := (e ⟨(eL.symm β).val, (eL.symm β).property.trans_le hlam_ord_le⟩ : Z)
      have hβx : βZ < x := (hx_ord_lt βZ).mpr ⟨_, rfl, by
        have h1 : (e.symm (e ⟨(eL.symm β).val, (eL.symm β).property.trans_le hlam_ord_le⟩)).val =
            (eL.symm β).val := by simp
        rw [h1]
        exact (eL.symm β).property⟩
      obtain ⟨b, hbIoi, hbB⟩ := mem_closure_iff.mp hxB (Ioi βZ) isOpen_Ioi hβx
      have hbeq : b = (((hx_ord_lt b).mp (hBA hbB)).choose : Z) :=
        ((hx_ord_lt b).mp (hBA hbB)).choose_spec.1
      rw [hbeq] at hbIoi
      have hlt_ord : (eL.symm β).val < (e.symm ((hx_ord_lt b).mp (hBA hbB)).choose).val := by
        have h1 : e ⟨(eL.symm β).val, (eL.symm β).property.trans_le hlam_ord_le⟩ <
            ((hx_ord_lt b).mp (hBA hbB)).choose := WithTop.coe_lt_coe.mp hbIoi
        have h2 := e.symm.lt_iff_lt.mpr h1
        simpa using Subtype.mk_lt_mk.mp h2
      have hle_ord : (e.symm ((hx_ord_lt b).mp (hBA hbB)).choose).val ≤ (eL.symm β).val := by
        have h1 : eL.symm (g ⟨b, hbB⟩) ≤ eL.symm β := eL.symm.le_iff_le.mpr (hβbound ⟨b, hbB⟩)
        simpa [g] using Subtype.mk_le_mk.mp h1
      exact not_lt_of_ge hle_ord hlt_ord

/-- Cellularity of a disjoint union `X ⊕ Z` equals `κ` when `c(X) ≤ κ` and `c(Z) = κ ≥ ℵ₀`. -/
private theorem topCellularity_sum_eq {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]
    {κ : Cardinal.{0}} (hκ_inf : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hcX : topCellularity X ≤ κ) (hcZ : topCellularity Z = κ) :
    topCellularity (X ⊕ Z) = κ := by
  let Y : Type := X ⊕ Z
  refine le_antisymm ?_ ?_
  · refine csSup_le ⟨0, ∅, by simp, by simp, by simp⟩ ?_
    rintro μ ⟨𝒰, h𝒰, hdisj, rfl⟩
    let 𝒰₁ : Set (Set X) :=
      (fun U : Set Y ↦ Sum.inl ⁻¹' U) '' {U ∈ 𝒰 | (Sum.inl ⁻¹' U).Nonempty}
    let 𝒰₂ : Set (Set Z) :=
      (fun U : Set Y ↦ Sum.inr ⁻¹' U) '' {U ∈ 𝒰 | (Sum.inr ⁻¹' U).Nonempty}
    have hle1 : #𝒰₁ ≤ topCellularity X := by
      refine le_csSup ?_ ⟨𝒰₁, ?_, ?_, rfl⟩
      · refine ⟨#(Set X), ?_⟩
        rintro _ ⟨𝒱, _, _, rfl⟩
        exact Cardinal.mk_set_le 𝒱
      · rintro _ ⟨U, ⟨hU, hne⟩, rfl⟩
        exact ⟨(h𝒰 U hU).1.preimage continuous_inl, hne⟩
      · rintro _ ⟨U, ⟨hU, _⟩, rfl⟩ _ ⟨V, ⟨hV, _⟩, rfl⟩ hne
        have hUV : U ≠ V := fun h ↦ hne (congrArg _ h)
        exact (hdisj hU hV hUV).preimage Sum.inl
    have hle2 : #𝒰₂ ≤ topCellularity Z := by
      refine le_csSup ?_ ⟨𝒰₂, ?_, ?_, rfl⟩
      · refine ⟨#(Set Z), ?_⟩
        rintro _ ⟨𝒱, _, _, rfl⟩
        exact Cardinal.mk_set_le 𝒱
      · rintro _ ⟨U, ⟨hU, hne⟩, rfl⟩
        exact ⟨(h𝒰 U hU).1.preimage continuous_inr, hne⟩
      · rintro _ ⟨U, ⟨hU, _⟩, rfl⟩ _ ⟨V, ⟨hV, _⟩, rfl⟩ hne
        have hUV : U ≠ V := fun h ↦ hne (congrArg _ h)
        exact (hdisj hU hV hUV).preimage Sum.inr
    have hsplit : #𝒰 ≤ #𝒰₁ + #𝒰₂ := by
      classical
      let f : 𝒰 → 𝒰₁ ⊕ 𝒰₂ := fun U ↦
        if h1 : (Sum.inl ⁻¹' U.val).Nonempty then
          Sum.inl ⟨Sum.inl ⁻¹' U.val, U.val, ⟨U.property, h1⟩, rfl⟩
        else
          have h2 : (Sum.inr ⁻¹' U.val).Nonempty := by
            obtain ⟨y, hy⟩ := (h𝒰 U.val U.property).2
            cases y with
            | inl x => exact False.elim (h1 ⟨x, hy⟩)
            | inr z => exact ⟨z, hy⟩
          Sum.inr ⟨Sum.inr ⁻¹' U.val, U.val, ⟨U.property, h2⟩, rfl⟩
      have hfinj : Injective f := fun U V hUV ↦ by
        by_contra hne
        have hdis := hdisj U.property V.property (fun h ↦ hne (Subtype.ext h))
        dsimp only [f] at hUV
        by_cases hU1 : (Sum.inl ⁻¹' U.val).Nonempty <;>
          by_cases hV1 : (Sum.inl ⁻¹' V.val).Nonempty
        · simp only [hU1, hV1, ↓reduceDIte] at hUV
          have heq : Sum.inl ⁻¹' U.val = Sum.inl ⁻¹' V.val :=
            congrArg Subtype.val (Sum.inl.inj hUV)
          obtain ⟨x, hx⟩ := hU1
          have hxV : x ∈ Sum.inl ⁻¹' V.val := heq ▸ hx
          exact Set.disjoint_left.mp hdis hx hxV
        · simp only [hU1, hV1, ↓reduceDIte] at hUV
          exact Sum.inl_ne_inr hUV
        · simp only [hU1, hV1, ↓reduceDIte] at hUV
          exact Sum.inr_ne_inl hUV
        · simp only [hU1, hV1, ↓reduceDIte] at hUV
          have heq : Sum.inr ⁻¹' U.val = Sum.inr ⁻¹' V.val :=
            congrArg Subtype.val (Sum.inr.inj hUV)
          obtain ⟨y, hy⟩ := (h𝒰 U.val U.property).2
          cases y with
          | inl x => exact hU1 ⟨x, hy⟩
          | inr z =>
            have hzV : z ∈ Sum.inr ⁻¹' V.val := heq ▸ hy
            exact Set.disjoint_left.mp hdis hy hzV
      simpa [Cardinal.mk_sum] using Cardinal.mk_le_of_injective hfinj
    calc #𝒰 ≤ #𝒰₁ + #𝒰₂ := hsplit
      _ ≤ topCellularity X + topCellularity Z := add_le_add hle1 hle2
      _ ≤ κ + κ := add_le_add hcX hcZ.le
      _ = κ := Cardinal.add_eq_self hκ_inf
  · rw [← hcZ]
    refine csSup_le ⟨0, ∅, by simp, by simp, by simp⟩ ?_
    rintro μ ⟨𝒰, h𝒰, hdisj, rfl⟩
    refine le_csSup ?_ ⟨(fun U : Set Z ↦ Sum.inr '' U) '' 𝒰, ?_, ?_, ?_⟩
    · refine ⟨#(Set Y), ?_⟩
      rintro _ ⟨𝒱, _, _, rfl⟩
      exact Cardinal.mk_set_le 𝒱
    · rintro _ ⟨U, hU, rfl⟩
      exact ⟨isOpenMap_inr U (h𝒰 U hU).1, (h𝒰 U hU).2.image Sum.inr⟩
    · rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩ hne
      exact Set.disjoint_image_of_injective Sum.inr_injective
        (hdisj hU hV fun h ↦ hne (congrArg _ h))
    · exact Cardinal.mk_image_eq (Set.image_injective.mpr Sum.inr_injective)

/-- Tightness of a disjoint union `X ⊕ Z` equals `κ` when `t(X) ≤ κ` and `t(Z) = κ`. -/
private theorem topTightness_sum_eq {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]
    {κ : Cardinal.{0}} (htX : topTightness X ≤ κ) (htZ : topTightness Z = κ) :
    topTightness (X ⊕ Z) = κ := by
  let Y : Type := X ⊕ Z
  refine le_antisymm ?_ ?_
  · refine csInf_le (OrderBot.bddBelow _) ?_
    intro A y hy
    cases y with
    | inl x =>
      have hx : x ∈ closure (Sum.inl ⁻¹' A) := by
        rw [mem_closure_iff]
        intro U hUo hxU
        obtain ⟨p, hpU, hpA⟩ := mem_closure_iff.mp hy (Sum.inl '' U) (isOpenMap_inl U hUo)
          ⟨x, hxU, rfl⟩
        obtain ⟨x', hx'U, rfl⟩ := hpU
        exact ⟨x', hx'U, hpA⟩
      have hXκ : ∀ (S : Set X) (a : X), a ∈ closure S → ∃ B ⊆ S, #B ≤ κ ∧ a ∈ closure B := by
        have hmem : topTightness X ∈
            {μ : Cardinal.{0} | ∀ (S : Set X) (a : X), a ∈ closure S →
              ∃ B ⊆ S, #B ≤ μ ∧ a ∈ closure B} :=
          csInf_mem ⟨#X, fun S _ ha ↦ ⟨S, Subset.rfl, Cardinal.mk_set_le S, ha⟩⟩
        intro S a ha
        obtain ⟨B, hBS, hB, haB⟩ := hmem S a ha
        exact ⟨B, hBS, hB.trans htX, haB⟩
      obtain ⟨B, hBA, hBκ, hxB⟩ := hXκ (Sum.inl ⁻¹' A) x hx
      refine ⟨Sum.inl '' B, by rintro _ ⟨b, hb, rfl⟩; exact hBA hb,
        (Cardinal.mk_image_le).trans hBκ, ?_⟩
      exact image_closure_subset_closure_image continuous_inl ⟨x, hxB, rfl⟩
    | inr z =>
      have hz : z ∈ closure (Sum.inr ⁻¹' A) := by
        rw [mem_closure_iff]
        intro U hUo hzU
        obtain ⟨p, hpU, hpA⟩ := mem_closure_iff.mp hy (Sum.inr '' U) (isOpenMap_inr U hUo)
          ⟨z, hzU, rfl⟩
        obtain ⟨z', hz'U, rfl⟩ := hpU
        exact ⟨z', hz'U, hpA⟩
      have hZκ : ∀ (S : Set Z) (a : Z), a ∈ closure S → ∃ B ⊆ S, #B ≤ κ ∧ a ∈ closure B := by
        have hmem : topTightness Z ∈
            {μ : Cardinal.{0} | ∀ (S : Set Z) (a : Z), a ∈ closure S →
              ∃ B ⊆ S, #B ≤ μ ∧ a ∈ closure B} :=
          csInf_mem ⟨#Z, fun S _ ha ↦ ⟨S, Subset.rfl, Cardinal.mk_set_le S, ha⟩⟩
        intro S a ha
        obtain ⟨B, hBS, hB, haB⟩ := hmem S a ha
        exact ⟨B, hBS, hB.trans htZ.le, haB⟩
      obtain ⟨B, hBA, hBκ, hzB⟩ := hZκ (Sum.inr ⁻¹' A) z hz
      refine ⟨Sum.inr '' B, by rintro _ ⟨b, hb, rfl⟩; exact hBA hb,
        (Cardinal.mk_image_le).trans hBκ, ?_⟩
      exact image_closure_subset_closure_image continuous_inr ⟨z, hzB, rfl⟩
  · rw [← htZ]
    refine le_csInf ⟨#Y, fun A _ hy ↦ ⟨A, Subset.rfl, Cardinal.mk_set_le A, hy⟩⟩ ?_
    intro μ hμ
    refine csInf_le (OrderBot.bddBelow _) ?_
    intro A z hz
    have hzY : Sum.inr z ∈ closure ((Sum.inr : Z → Y) '' A) :=
      image_closure_subset_closure_image continuous_inr ⟨z, hz, rfl⟩
    obtain ⟨B, hBA, hBμ, hzB⟩ := hμ (Sum.inr '' A) (Sum.inr z) hzY
    refine ⟨Sum.inr ⁻¹' B, fun a ha ↦ ?_, ?_, ?_⟩
    · obtain ⟨a', ha'A, heq⟩ := hBA ha
      exact (Sum.inr_injective heq) ▸ ha'A
    · exact (Cardinal.mk_le_of_injective (f := fun a : ↥(Sum.inr ⁻¹' B) ↦
        (⟨Sum.inr a.val, a.property⟩ : B)) fun a b h ↦
          Subtype.ext (Sum.inr_injective (congrArg Subtype.val h))).trans hBμ
    · rw [mem_closure_iff]
      intro U hUo hzU
      obtain ⟨p, hpU, hpB⟩ := mem_closure_iff.mp hzB (Sum.inr '' U) (isOpenMap_inr U hUo)
        ⟨z, hzU, rfl⟩
      obtain ⟨z', hz'U, rfl⟩ := hpU
      exact ⟨z', hz'U, hpB⟩

/-- `TBE-OP-1680 ↔ TBE-OP-0212`. -/
theorem op1680_iff_op0212 :
    PearlTopologyProceedings2.ArhangelskiiS32P4CompactDensityGtCellularityMulTightness ↔
      PearlTopologyProceedings1.PearlA06CompactCellularityTightnessLtDensityZfc := by
  constructor
  · rintro ⟨X, tX, hC, hT2, hlt⟩
    have hinf : Infinite X := by
      by_contra hnot
      exact not_cellularity_mul_tightness_lt_density_of_finite (not_infinite_iff_finite.mp hnot) hlt
    have _ : Infinite X := hinf
    have hc_inf : (ℵ₀ : Cardinal.{0}) ≤ topCellularity X :=
      aleph0_le_topCellularity_of_infinite_t2
    have ht_pos : (1 : Cardinal.{0}) ≤ topTightness X := one_le_topTightness
    let κ : Cardinal.{0} := topCellularity X * topTightness X
    have hc_le : topCellularity X ≤ κ := by
      calc topCellularity X = topCellularity X * 1 := (mul_one _).symm
        _ ≤ topCellularity X * topTightness X := mul_le_mul' le_rfl ht_pos
    have ht_le : topTightness X ≤ κ := by
      have h1c : (1 : Cardinal.{0}) ≤ topCellularity X :=
        le_trans (le_of_lt Cardinal.one_lt_aleph0) hc_inf
      calc topTightness X = 1 * topTightness X := (one_mul _).symm
        _ ≤ topCellularity X * topTightness X := mul_le_mul' h1c le_rfl
    have hκ_inf : (ℵ₀ : Cardinal.{0}) ≤ κ := hc_inf.trans hc_le
    obtain ⟨Z, tZ, hCZ, hT2Z, hcZ, htZ⟩ := ordWithTop_invariants κ hκ_inf
    let _ : TopologicalSpace Z := tZ
    let Y : Type := X ⊕ Z
    have hcY : topCellularity Y = κ := topCellularity_sum_eq hκ_inf hc_le hcZ
    have htY : topTightness Y = κ := topTightness_sum_eq ht_le htZ
    have hdY : topDensity X ≤ topDensity Y := by
      refine le_csInf ⟨#Y, univ, dense_univ, by simp⟩ ?_
      rintro μ ⟨D, hDd, rfl⟩
      have hD_X : Dense (Sum.inl ⁻¹' D : Set X) := by
        rw [dense_iff_inter_open]
        intro U hUo ⟨x, hxU⟩
        obtain ⟨p, ⟨x', hx'U, rfl⟩, hpD⟩ := dense_iff_inter_open.mp hDd (Sum.inl '' U)
          (isOpenMap_inl U hUo) ⟨Sum.inl x, x, hxU, rfl⟩
        exact ⟨x', hx'U, hpD⟩
      refine (csInf_le (OrderBot.bddBelow _)
        (show #(Sum.inl ⁻¹' D : Set X) ∈
          {κ : Cardinal.{0} | ∃ D : Set X, Dense D ∧ #D = κ} from
          ⟨Sum.inl ⁻¹' D, hD_X, rfl⟩)).trans ?_
      exact Cardinal.mk_le_of_injective (f := fun a : ↥(Sum.inl ⁻¹' D) ↦
        (⟨Sum.inl a.val, a.property⟩ : D)) fun a b h ↦
          Subtype.ext (Sum.inl_injective (congrArg Subtype.val h))
    refine ⟨Y, inferInstance, inferInstance, inferInstance, hcY.trans htY.symm, ?_⟩
    rw [htY]
    exact lt_of_lt_of_le hlt hdY
  · rintro ⟨X, tX, hC, hT2, hct, htd⟩
    have hinf : Infinite X := by
      by_contra hnot
      have hfin : Finite X := not_infinite_iff_finite.mp hnot
      rcases isEmpty_or_nonempty X with hE | hNE
      · have hD0 : Dense (∅ : Set X) := fun x ↦ isEmptyElim x
        have h0mem : (0 : Cardinal.{0}) ∈
            {κ : Cardinal.{0} | ∃ D : Set X, Dense D ∧ #D = κ} :=
          ⟨∅, hD0, by simp⟩
        have hd0 : topDensity X = 0 :=
          le_antisymm (csInf_le (OrderBot.bddBelow _) h0mem) (OrderBot.bot_le _)
        rw [hd0] at htd
        exact not_lt_of_ge (OrderBot.bot_le _) htd
      · have _ : DiscreteTopology X := inferInstance
        have hc : #X ≤ topCellularity X := by
          refine le_csSup ?_ ⟨range (fun x : X ↦ ({x} : Set X)), ?_, ?_, ?_⟩
          · refine ⟨#(Set X), ?_⟩
            rintro _ ⟨𝒰, _, _, rfl⟩
            exact Cardinal.mk_set_le 𝒰
          · rintro _ ⟨x, rfl⟩
            exact ⟨isOpen_discrete _, singleton_nonempty x⟩
          · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
            exact disjoint_singleton.mpr fun hxy ↦ hne (congrArg singleton hxy)
          · exact Cardinal.mk_range_eq _ singleton_injective
        have hd : topDensity X ≤ #X :=
          csInf_le (OrderBot.bddBelow _) ⟨univ, dense_univ, by simp⟩
        exact not_lt_of_ge (hd.trans (hc.trans hct.le)) htd
    have _ : Infinite X := hinf
    have hc_inf : (ℵ₀ : Cardinal.{0}) ≤ topCellularity X :=
      aleph0_le_topCellularity_of_infinite_t2
    refine ⟨X, tX, hC, hT2, ?_⟩
    rw [← hct, Cardinal.mul_eq_self hc_inf, hct]
    exact htd

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv7
