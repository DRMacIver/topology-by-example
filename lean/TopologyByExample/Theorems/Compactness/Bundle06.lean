/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Logic.Equiv.Nat
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Operators.ConsolidatedPart04
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle10
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.General.Bundle04
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle06
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle09
public import TopologyByExample.Spaces.SetTheoretic.Bundle08
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle07
public import TopologyByExample.Spaces.DomainTheory.Bundle03
public import TopologyByExample.Spaces.Polish.Bundle04
public import TopologyByExample.Spaces.Polish.Bundle09
public import TopologyByExample.Spaces.SetTheoretic.Bundle06
public import TopologyByExample.Spaces.General.Bundle20
public import TopologyByExample.Spaces.General.Bundle23
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle10
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle04
public import TopologyByExample.Spaces.Polish.Bundle14
public import TopologyByExample.Spaces.General.Bundle11
import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle05
public import TopologyByExample.Theorems.DomainTheory.Bundle01
public import TopologyByExample.Theorems.DomainTheory.Bundle03
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle20
public import TopologyByExample.Theorems.General.Bundle21
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle03
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle04
public import TopologyByExample.Theorems.MetricAndDimension.Bundle05
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle16
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle01
import TopologyByExample.Theorems.Separation.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.Compactness.Bundle06`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ChaberCountablyCompact
section _Consolidated_001

/-!
# Spaces with a `G_δ`-diagonal

A countably compact space with a `G_δ`-diagonal is compact (Chaber), so a Hausdorff space with a
`G_δ`-diagonal is strongly KC. A compactly generated space with a `G_δ`-diagonal is sequential.

The compactness theorem is first proved for an abstract sequence of "star" operations
(`compact_of_stars`), which is then instantiated by the neighbourhoods of the diagonal. The
sequentiality theorem uses, for a continuous map out of a compact Hausdorff space, a sequence of
Urysohn functions separating the diagonal from the complements of the pulled-back neighbourhoods.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.SatG

universe u

section Chaber

variable {X : Type u} [TopologicalSpace X]

/-- The abstract form of Chaber's theorem: if a countably compact space carries, for each `n`, an
operation `S n` assigning to each point an open "star" containing it, such that the stars are
symmetric, each point has a neighbourhood all of whose points lie in each other's stars, and the
stars of a point have only that point in common, then the space is compact. -/
theorem compact_of_stars [CountablyCompactSpace X] (S : ℕ → X → Set X)
    (hSo : ∀ n x, IsOpen (S n x)) (hSs : ∀ n x, x ∈ S n x)
    (hSsymm : ∀ n x y, y ∈ S n x → x ∈ S n y)
    (hSn : ∀ n z, ∃ U, IsOpen U ∧ z ∈ U ∧ ∀ x ∈ U, ∀ y ∈ U, y ∈ S n x)
    (hSe : ∀ x y, (∀ n, y ∈ S n x) → y = x) : CompactSpace X := by
  classical
  by_contra hnc
  -- an open cover with no finite subcover
  obtain ⟨𝒰, hUo, hUc, hUf⟩ : ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧ ⋃₀ 𝒰 = univ ∧
      ∀ F ⊆ 𝒰, F.Finite → ⋃₀ F ≠ univ := by
    by_contra! h
    refine hnc ⟨isCompact_of_finite_subcover fun {ι} U hU hcov => ?_⟩
    obtain ⟨F, hF𝒰, hFfin, hFcov⟩ := h (range U) (by rintro _ ⟨i, rfl⟩; exact hU i)
      (eq_univ_of_forall fun x => by
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ x))
        exact ⟨U i, mem_range_self i, hi⟩)
    have := hFfin.fintype
    choose g hg using fun A : F => hF𝒰 A.property
    refine ⟨Finset.univ.image g, fun x _ => ?_⟩
    obtain ⟨A, hA, hxA⟩ : x ∈ ⋃₀ F := hFcov ▸ mem_univ x
    exact mem_iUnion₂.2 ⟨g ⟨A, hA⟩, Finset.mem_image_of_mem _ (Finset.mem_univ _),
      (hg ⟨A, hA⟩) ▸ hxA⟩
  -- a maximal such family
  let P : Set (Set (Set X)) := {M | (∀ U ∈ M, IsOpen U) ∧ ∀ F ⊆ M, F.Finite → ⋃₀ F ≠ univ}
  obtain ⟨M, h𝒰M, hM⟩ := zorn_subset_nonempty P (fun c hcP hch hne => by
    refine ⟨⋃₀ c, ⟨fun U ⟨N, hN, hU⟩ => (hcP hN).1 U hU, fun F hFc hFfin hF => ?_⟩,
      fun s hs => subset_sUnion_of_mem hs⟩
    obtain ⟨N, hN, hFN⟩ := DirectedOn.exists_mem_subset_of_finite_of_subset_sUnion hne
      hch.directedOn hFfin hFc
    exact (hcP hN).2 F hFN hFfin hF) 𝒰 ⟨hUo, hUf⟩
  have hMo : ∀ U ∈ M, IsOpen U := hM.1.1
  have hMf : ∀ F ⊆ M, F.Finite → ⋃₀ F ≠ univ := hM.1.2
  have hMcov : ⋃₀ M = univ :=
    eq_univ_of_univ_subset (hUc ▸ sUnion_mono h𝒰M)
  have hmax : ∀ U, IsOpen U → U ∉ M → ∃ F ⊆ M, F.Finite ∧ U ∪ ⋃₀ F = univ := by
    intro U hUo' hUM
    by_contra! hn
    have hins : insert U M ∈ P := by
      refine ⟨?_, fun F hFM hFfin hF => ?_⟩
      · intro V hV
        rcases hV with rfl | hV
        · exact hUo'
        · exact hMo V hV
      · refine hn (F \ {U}) (fun V hV => ?_) (hFfin.subset sdiff_subset) ?_
        · rcases hFM hV.1 with h | h
          · exact (hV.2 h).elim
          · exact h
        · refine eq_univ_of_forall fun x => ?_
          obtain ⟨A, hA, hxA⟩ : x ∈ ⋃₀ F := hF ▸ mem_univ x
          by_cases hAU : A = U
          · exact Or.inl (hAU ▸ hxA)
          · exact Or.inr ⟨A, ⟨hA, hAU⟩, hxA⟩
    exact hUM (hM.2 hins (subset_insert _ _) (mem_insert _ _))
  have hnc' : ∀ T : Set (Set X), T ⊆ M → T.Countable → ⋃₀ T ≠ univ := by
    intro T hTM hTc hT
    have := hTc.to_subtype
    obtain ⟨t, ht⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).elim_finite_subcover
      (U := fun A : T => (A : Set X)) (fun A => hMo A (hTM A.property))
      (by rw [← sUnion_eq_iUnion, hT])
    refine hMf ((fun A : T => (A : Set X)) '' (t : Set T)) ?_ (t.finite_toSet.image _) ?_
    · rintro _ ⟨A, _, rfl⟩; exact hTM A.property
    · refine eq_univ_of_forall fun x => ?_
      obtain ⟨A, hA, hxA⟩ := mem_iUnion₂.1 (ht (mem_univ x))
      exact ⟨A, ⟨A, hA, rfl⟩, hxA⟩
  -- every point has a star in the family
  have ha : ∀ x, ∃ n, S n x ∈ M := by
    intro x
    by_contra! hx
    choose F hFM hFfin hFcov using fun n => hmax (S n x) (hSo n x) (hx n)
    obtain ⟨M0, hM0, hxM0⟩ : x ∈ ⋃₀ M := hMcov ▸ mem_univ x
    refine hnc' (insert M0 (⋃ n, F n)) (insert_subset hM0 (iUnion_subset hFM))
      ((countable_iUnion fun n => (hFfin n).countable).insert M0) (eq_univ_of_forall fun y => ?_)
    by_cases hy : y = x
    · exact ⟨M0, mem_insert _ _, hy ▸ hxM0⟩
    · obtain ⟨n, hn⟩ : ∃ n, y ∉ S n x := by
        by_contra! h
        exact hy (hSe x y h)
      have hyU : y ∈ S n x ∪ ⋃₀ F n := hFcov n ▸ mem_univ y
      rcases hyU with h | ⟨A, hA, hyA⟩
      · exact (hn h).elim
      · exact ⟨A, mem_insert_of_mem _ (mem_iUnion.2 ⟨n, hA⟩), hyA⟩
  -- the points with a given star in the family are covered by finitely many members
  have hb : ∀ n, ∃ F ⊆ M, F.Finite ∧ {x | S n x ∈ M} ⊆ ⋃₀ F := by
    intro n
    let Q : Set (Set X) := {s | s ⊆ {x | S n x ∈ M} ∧ ∀ x ∈ s, ∀ y ∈ s, x ≠ y → y ∉ S n x}
    obtain ⟨s, hs⟩ := zorn_subset Q fun c hcQ hch => by
      refine ⟨⋃₀ c, ⟨sUnion_subset fun t ht => (hcQ ht).1, ?_⟩,
        fun t ht => subset_sUnion_of_mem ht⟩
      rintro x ⟨t, ht, hx⟩ y ⟨t', ht', hy⟩ hne
      rcases hch.total ht ht' with h | h
      · exact (hcQ ht').2 x (h hx) y hy hne
      · exact (hcQ ht).2 x hx y (h hy) hne
    have hsfin : s.Finite := by
      by_contra hinf
      let f := (Set.not_finite.1 hinf |>.natEmbedding)
      let x : ℕ → X := fun k => (f k : X)
      have hxinj : Function.Injective x := Subtype.val_injective.comp f.injective
      obtain ⟨z, -, hz⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt x
        (Eventually.of_forall fun _ => mem_univ _)
      obtain ⟨U, hUo', hzU, hU⟩ := hSn n z
      have hfreq := mapClusterPt_iff_frequently.1 hz U (hUo'.mem_nhds hzU)
      obtain ⟨i, hi⟩ := hfreq.exists
      obtain ⟨k, hik, hk⟩ := (frequently_atTop.1 hfreq) (i + 1)
      have hne : x i ≠ x k := fun h => by have := hxinj h; omega
      exact hs.1.2 (x i) (f i).property (x k) (f k).property hne (hU _ hi _ hk)
    refine ⟨(fun y => S n y) '' s, ?_, hsfin.image _, ?_⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact hs.1.1 hy
    · intro y hy
      by_cases hys : y ∈ s
      · exact ⟨S n y, ⟨y, hys, rfl⟩, hSs n y⟩
      · have hnot : insert y s ∉ Q := fun hq => hys (hs.2 hq (subset_insert _ _) (mem_insert _ _))
        replace hnot : ¬ (insert y s ⊆ {x | S n x ∈ M} ∧
            ∀ x ∈ insert y s, ∀ x' ∈ insert y s, x ≠ x' → x' ∉ S n x) := hnot
        rw [not_and_or] at hnot
        rcases hnot with h | h
        · exact absurd (insert_subset hy hs.1.1) h
        · push Not at h
          obtain ⟨a, ha', b, hb', hne, hba⟩ := h
          rcases ha' with rfl | ha'
          · rcases hb' with rfl | hb'
            · exact (hne rfl).elim
            · exact ⟨S n b, ⟨b, hb', rfl⟩, hSsymm n _ _ hba⟩
          · rcases hb' with rfl | hb'
            · exact ⟨S n a, ⟨a, ha', rfl⟩, hba⟩
            · exact absurd hba (hs.1.2 a ha' b hb' hne)
  choose F hFM hFfin hFcov using hb
  refine hnc' (⋃ n, F n) (iUnion_subset hFM) (countable_iUnion fun n => (hFfin n).countable)
    (eq_univ_of_forall fun x => ?_)
  obtain ⟨n, hn⟩ := ha x
  obtain ⟨A, hA, hxA⟩ := hFcov n hn
  exact ⟨A, mem_iUnion.2 ⟨n, hA⟩, hxA⟩

/-- Around each point, a box on which the open neighbourhood `W` of the diagonal holds. -/
theorem exists_box {W : Set (X × X)} (hW : IsOpen W) (hΔ : diagonal X ⊆ W) (z : X) :
    ∃ U, IsOpen U ∧ z ∈ U ∧ U ×ˢ U ⊆ W := by
  obtain ⟨u, v, hu, hv, hzu, hzv, huv⟩ := isOpen_prod_iff.1 hW z z (hΔ rfl)
  exact ⟨u ∩ v, hu.inter hv, ⟨hzu, hzv⟩, fun p hp => huv ⟨hp.1.1, hp.2.2⟩⟩

/-- **Chaber's theorem.** A countably compact space with a `G_δ`-diagonal is compact. -/
theorem compact_of_countablyCompact_gdelta_diagonal [CountablyCompactSpace X]
    (h : IsGδ (diagonal X)) : CompactSpace X := by
  obtain ⟨W, hWo, hW⟩ := isGδ_iff_eq_iInter_nat.1 h
  have hΔ : ∀ n, diagonal X ⊆ W n := fun n => hW ▸ iInter_subset _ n
  let S : ℕ → X → Set X := fun n x => ⋃₀ {U | IsOpen U ∧ U ×ˢ U ⊆ W n ∧ x ∈ U}
  refine compact_of_stars S (fun n x => isOpen_sUnion fun U hU => hU.1) (fun n x => ?_)
    (fun n x y hy => ?_) (fun n z => ?_) (fun x y hxy => ?_)
  · obtain ⟨U, hU, hxU, hUW⟩ := exists_box (hWo n) (hΔ n) x
    exact ⟨U, ⟨hU, hUW, hxU⟩, hxU⟩
  · obtain ⟨U, ⟨hU, hUW, hxU⟩, hyU⟩ := hy
    exact ⟨U, ⟨hU, hUW, hyU⟩, hxU⟩
  · obtain ⟨U, hU, hzU, hUW⟩ := exists_box (hWo n) (hΔ n) z
    exact ⟨U, hU, hzU, fun x hx y hy => ⟨U, ⟨hU, hUW, hx⟩, hy⟩⟩
  · have hmem : (x, y) ∈ ⋂ n, W n := by
      refine mem_iInter.2 fun n => ?_
      obtain ⟨U, ⟨-, hUW, hxU⟩, hyU⟩ := hxy n
      exact hUW ⟨hxU, hyU⟩
    exact (hW ▸ hmem : (x, y) ∈ diagonal X).symm

/-- A Hausdorff space with a `G_δ`-diagonal is strongly KC: each countably compact subset is
closed. -/
theorem stronglyKC_of_gdelta_diagonal [T2Space X] (h : IsGδ (diagonal X)) : StronglyKCSpace X := by
  refine ⟨fun A hA => ?_⟩
  have : CountablyCompactSpace A := isCountablyCompact_iff_countablyCompactSpace.1 hA
  have hΔ : IsGδ (diagonal A) := by
    have : diagonal A = Prod.map (Subtype.val : A → X) Subtype.val ⁻¹' diagonal X := by
      ext p
      simp [Subtype.ext_iff]
    rw [this]
    exact h.preimage (continuous_subtypeVal.prodMap continuous_subtypeVal)
  have := compact_of_countablyCompact_gdelta_diagonal hΔ
  exact (isCompact_iff_compactSpace.2 this).isClosed

end Chaber

section CompactlyGenerated

variable {X : Type u} [TopologicalSpace X]

/-- If a space has a `G_δ`-diagonal, a sequentially closed set pulls back to a closed set along
every continuous map from a compact Hausdorff space. -/
theorem isClosed_preimage_of_isSeqClosed {K : Type u} [TopologicalSpace K] [CompactSpace K]
    [T2Space K] {f : K → X} (hf : Continuous f) (hΔ : IsGδ (diagonal X)) {A : Set X}
    (hA : IsSeqClosed A) : IsClosed (f ⁻¹' A) := by
  obtain ⟨O, hOo, hO⟩ := isGδ_iff_eq_iInter_nat.1 hΔ
  -- Urysohn functions on `K × K`
  have hex : ∀ n, ∃ e : C(K × K, ℝ), EqOn e 0 (diagonal K) ∧
      EqOn e 1 ((Prod.map f f ⁻¹' O n)ᶜ) ∧ ∀ x, e x ∈ Icc (0 : ℝ) 1 := by
    intro n
    refine exists_continuous_zero_one_of_isClosed isClosed_diagonal
      ((hOo n).preimage (hf.prodMap hf)).isClosed_compl ?_
    rw [Set.disjoint_left]
    rintro ⟨a, b⟩ (hab : a = b) hnot
    subst hab
    exact hnot (by
      have : (f a, f a) ∈ diagonal X := rfl
      rw [hO] at this
      exact mem_iInter.1 this n)
  choose e he0 he1 heI using hex
  -- `e n (a, b) = 0` forces `(f a, f b) ∈ O n`
  have hzero : ∀ n a b, e n (a, b) = 0 → (f a, f b) ∈ O n := by
    intro n a b hab
    by_contra hnot
    have h1 : e n (a, b) = 1 := by
      simpa using he1 n (show (a, b) ∈ (Prod.map f f ⁻¹' O n)ᶜ from hnot)
    rw [h1] at hab
    exact one_ne_zero hab
  refine isClosed_of_closure_subset fun t ht => ?_
  -- a sequence in the set approaching `t` for every `e n`
  have hnb : ∀ k : ℕ, ∃ b, f b ∈ A ∧ ∀ n ≤ k, e n (b, t) < 1 / ((k : ℝ) + 1) := by
    intro k
    have hopen : IsOpen {x : K | ∀ n ≤ k, e n (x, t) < 1 / ((k : ℝ) + 1)} := by
      have : {x : K | ∀ n ≤ k, e n (x, t) < 1 / ((k : ℝ) + 1)} =
          ⋂ n ∈ Finset.range (k + 1), {x | e n (x, t) < 1 / ((k : ℝ) + 1)} := by
        ext x; simp
      rw [this]
      exact isOpen_biInter_finset fun n _ =>
        isOpen_lt ((e n).continuous.comp (continuous_id.prodMk continuous_const)) continuous_const
    have htmem : t ∈ {x : K | ∀ n ≤ k, e n (x, t) < 1 / ((k : ℝ) + 1)} := by
      intro n _
      have : e n (t, t) = 0 := he0 n (show (t, t) ∈ diagonal K from rfl)
      rw [this]; positivity
    obtain ⟨b, hb, hbA⟩ := mem_closure_iff.1 ht _ hopen htmem
    exact ⟨b, hbA, hb⟩
  choose b hbA hbe using hnb
  have hlim : Tendsto (fun k => f (b k)) atTop (𝓝 (f t)) := by
    rw [tendsto_nhds]
    intro U hU hfU
    by_contra hev
    have hfreq : ∃ᶠ k in atTop, b k ∈ (f ⁻¹' U)ᶜ := by
      refine (not_eventually.1 hev).mono fun k hk => ?_
      exact hk
    have hC : IsCompact (f ⁻¹' U)ᶜ := (hU.preimage hf).isClosed_compl.isCompact
    have hne : NeBot (atTop ⊓ 𝓟 {k | b k ∈ (f ⁻¹' U)ᶜ}) := by
      rw [inf_principal_neBot_iff]
      intro V hV
      obtain ⟨k, hkV, hk⟩ := frequently_iff.1 hfreq hV
      exact ⟨k, hkV, hk⟩
    obtain ⟨c, hcC, hc⟩ := hC.exists_mapClusterPt (f := atTop ⊓ 𝓟 {k | b k ∈ (f ⁻¹' U)ᶜ})
      (u := b) (by
        rw [le_principal_iff]
        exact mem_inf_of_right (mem_principal.2 fun k hk => hk))
    have hcz : ∀ n, e n (c, t) = 0 := by
      intro n
      by_contra hn
      have hpos : 0 < e n (c, t) := lt_of_le_of_ne (heI n _).1 (Ne.symm hn)
      have hopen : {x : K | e n (c, t) / 2 < e n (x, t)} ∈ 𝓝 c := by
        refine (isOpen_lt continuous_const
          ((e n).continuous.comp (continuous_id.prodMk continuous_const))).mem_nhds ?_
        change e n (c, t) / 2 < e n (c, t)
        linarith
      have h1 := (mapClusterPt_iff_frequently.1 hc _ hopen).filter_mono inf_le_left
      obtain ⟨m, hm⟩ := exists_nat_gt (2 / e n (c, t))
      have h2 : ∀ᶠ k in atTop, e n (b k, t) < e n (c, t) / 2 := by
        filter_upwards [eventually_ge_atTop (max n m)] with k hk
        refine (hbe k n (le_trans (le_max_left _ _) hk)).trans_le ?_
        rw [div_le_iff₀ (by positivity)]
        have hmk : (m : ℝ) ≤ k := by exact_mod_cast (le_trans (le_max_right _ _) hk)
        rw [div_lt_iff₀ hpos] at hm
        nlinarith
      obtain ⟨k, hk1, hk2⟩ := (h1.and_eventually h2).exists
      have hk1' : e n (c, t) / 2 < e n (b k, t) := hk1
      linarith
    have hfc : f c = f t := by
      have : (f c, f t) ∈ diagonal X := by
        rw [hO]
        exact mem_iInter.2 fun n => hzero n c t (hcz n)
      exact this
    exact hcC (show f c ∈ U from hfc ▸ hfU)
  exact hA (fun k => hbA k) hlim

/-- A compactly generated space with a `G_δ`-diagonal is sequential. -/
theorem sequentialSpace_of_compactlyGenerated_gdelta_diagonal [CompactlyGeneratedSpace X]
    (hΔ : IsGδ (diagonal X)) : SequentialSpace X := by
  refine ⟨fun A hA => ?_⟩
  exact CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf =>
    isClosed_preimage_of_isSeqClosed hf hΔ hA

end CompactlyGenerated

end TopologyByExample.SatG

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactComponentSumRealisation
section _Consolidated_002

/-!
# Separating open orbits by sums with compact components

A noncompact uniquely homogeneous non-Hausdorff space is connected. In its
sum with a countable space having compact connected components, the first
summand is therefore intrinsic. Homeomorphisms act independently on the
two summands.

Use one or two isolated points to get two open orbits, with or without a
common fixed point. For infinitely many open orbits take countably many
compact, pairwise nonhomeomorphic incidence spaces, optionally with an
isolated point. In both cases the second summand has an abelian torsion
homeomorphism group with continuous operations.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.HomeoGroups

/-- There is a noncompact, non-Hausdorff, uniquely homogeneous T₁ space with uncountably many
homeomorphisms forming a torsion group, which is abelian exactly when `ab`, has continuous
operations in the compact-open topology exactly when `cog`, and is countable dense homogeneous
exactly when `cdh`. -/
def NoncompactUniquelyHomogeneousProfile (ab cog cdh : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), UniquelyHomogeneousSpace X ∧
    ¬ CompactSpace X ∧ ¬ T2Space X ∧ T1Space X ∧ ¬ CountableHomeomorphismGroup X ∧
    (AbelianHomeomorphismGroup X ↔ ab) ∧ TorsionHomeomorphismGroup X ∧
    (CompactOpenHomeoGroup X ↔ cog) ∧ (CountableDenseHomogeneousSpace X ↔ cdh)

/-- There is a non-homogeneous, noncompact, non-Hausdorff T₁ space with open orbits, uncountably
many homeomorphisms forming a torsion group, and no strong local homogeneity, whose
homeomorphism group is abelian exactly when `ab` and has continuous operations exactly when
`cog`, which is countable dense homogeneous exactly when `cdh`, has finitely many orbits
exactly when `few`, and has the fixed point property for homeomorphisms exactly when
`fixed`. -/
def CompactComponentSumProfile (ab cog cdh few fixed : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), T1Space X ∧ ¬ T2Space X ∧ ¬ CompactSpace X ∧
    ¬ MetrizableSpace X ∧ ¬ CountableHomeomorphismGroup X ∧
    (AbelianHomeomorphismGroup X ↔ ab) ∧ TorsionHomeomorphismGroup X ∧
    (CompactOpenHomeoGroup X ↔ cog) ∧ ¬ HomogeneousSpace X ∧
    (FinitelyManyOrbitsSpace X ↔ few) ∧ OpenOrbitsSpace X ∧
    (HomeomorphismFixedPointProperty X ↔ fixed) ∧ ¬ StronglyLocallyHomogeneousSpace X ∧
    (CountableDenseHomogeneousSpace X ↔ cdh)

variable {ab cog cdh few fixed : Prop}

/-- The sum of a noncompact uniquely homogeneous non-Hausdorff space with a countable T₁ space
whose components are compact, whose homeomorphism group is abelian, torsion and continuous in
the compact-open topology, and whose orbits are open, separates the two summands. -/
theorem compactComponentSumProfile_of_sum (base : NoncompactUniquelyHomogeneousProfile ab cog cdh)
    (Y : Type) [TopologicalSpace Y] [T1Space Y] [Nonempty Y] [Countable Y]
    [AbelianHomeomorphismGroup Y] [TorsionHomeomorphismGroup Y]
    [CompactOpenHomeoGroup Y] [OpenOrbitsSpace Y]
    (hc : ∀ y : Y, IsCompact (connectedComponent y))
    (hf : FinitelyManyOrbitsSpace Y ↔ few) (hp : HomeomorphismFixedPointProperty Y ↔ fixed) :
    CompactComponentSumProfile ab cog cdh few fixed := by
  obtain ⟨X, tx, hu, hn, ht, t₁, hg, ha, htor, hk, hd⟩ := base
  have : Nonempty X := not_isEmpty_iff.mp fun _ ↦ hn inferInstance
  have : HomogeneousSpace X := uniquelyHomogeneous_homogeneous
  have : OpenOrbitsSpace X := homogeneous_openOrbits
  have : FinitelyManyOrbitsSpace X := homogeneous_finitelyManyOrbits
  have nd : ¬ DiscreteTopology X := fun _ ↦ ht inferInstance
  have : PreconnectedSpace X := by_contra fun h ↦ nd (uniquelyHomogeneous_disconnected_discrete h)
  have : ConnectedSpace X := { toNonempty := inferInstance }
  have inv := sum_invariant_of_compact_components hn hc
  have nt : ¬ T2Space (X ⊕ Y) := fun h ↦ ht (t2Space_sum_iff.mp h).1
  have nofix : ¬ HomeomorphismFixedPointProperty X := by
    intro h
    have : Subsingleton X := uniquelyHomogeneous_hfpp_subsingleton
    exact ht inferInstance
  refine ⟨X ⊕ Y, inferInstance, inferInstance, nt, fun h ↦ hn (compactSpace_sum_iff.mp h).1,
    fun _ ↦ nt inferInstance, fun _ ↦ hg (sum_countableHomeo_reflects (Y := Y)).1,
    Iff.trans ?_ ha, sum_torsion_of_inv inv, Iff.trans ?_ hk, sum_not_homogeneous_of_inv inv,
    Iff.trans ?_ hf, sum_openOrbits, Iff.trans ?_ hp, ?_, Iff.trans ?_ hd⟩
  · exact ⟨fun _ ↦ (sum_abelian_reflects (X := X) (Y := Y)).1,
      fun _ ↦ sum_abelian_of_inv inv⟩
  · exact ⟨fun _ ↦ sum_compactOpenHomeoGroup_reflects_left (Y := Y),
      fun _ ↦ sum_compactOpenHomeoGroup_of_inv inv⟩
  · exact ⟨fun _ ↦ (sum_finitelyManyOrbits_reflects_of_inv inv).2,
      fun _ ↦ sum_finitelyManyOrbits⟩
  · exact ⟨fun h ↦ by_contra fun hy ↦ sum_not_hfpp_of_both nofix hy h,
      fun _ ↦ sum_hfpp_of_right_of_inv inv⟩
  · intro h
    have := (sum_slh_iff.mp h).1
    exact nd slh_uniquelyHomogeneous_t0_discrete
  · refine ⟨sum_cdh_left_of_inv_countable inv, fun h ↦ ?_⟩
    constructor
    intro D _ hd₁ hd₂ _ _
    have hs : SeparableSpace (X ⊕ Y) := ⟨D, hd₁, hd₂⟩
    have : SeparableSpace X := (separableSpace_sum_iff.mp hs).1
    exact (nd separable_cdh_uniquelyHomogeneous_discrete).elim

/-- Adding one isolated point gives two open orbits and a common fixed point. -/
theorem compactComponentSumProfile_unit (base : NoncompactUniquelyHomogeneousProfile ab cog cdh) :
    CompactComponentSumProfile ab cog cdh True True := by
  have : AbelianHomeomorphismGroup Unit := subsingleton_abelianHomeomorphismGroup
  have : TorsionHomeomorphismGroup Unit := subsingleton_torsionHomeomorphismGroup
  have : CompactOpenHomeoGroup Unit := discrete_compactOpenHomeoGroup
  have : OpenOrbitsSpace Unit := subsingleton_openOrbitsSpace
  have hp : HomeomorphismFixedPointProperty Unit := ⟨fun e ↦ ⟨(), Subsingleton.elim _ _⟩⟩
  exact compactComponentSumProfile_of_sum base Unit (fun _ ↦ (Set.toFinite _).isCompact)
    (iff_true_intro finite_finitelyManyOrbits) (iff_true_intro hp)

/-- Adding two isolated points gives two open orbits and no common fixed point. -/
theorem compactComponentSumProfile_bool (base : NoncompactUniquelyHomogeneousProfile ab cog cdh) :
    CompactComponentSumProfile ab cog cdh True False := by
  have := bool_abelian
  have := bool_uniquelyHomogeneous
  have : HomogeneousSpace Bool := uniquelyHomogeneous_homogeneous
  have : OpenOrbitsSpace Bool := homogeneous_openOrbits
  have : FiniteHomeomorphismGroup Bool := finite_finiteHomeomorphismGroup
  have : TorsionHomeomorphismGroup Bool := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  have : CompactOpenHomeoGroup Bool := discrete_compactOpenHomeoGroup
  have hp : ¬ HomeomorphismFixedPointProperty Bool := fun _ ↦
    not_subsingleton Bool discrete_hfpp_subsingleton
  exact compactComponentSumProfile_of_sum base Bool (fun _ ↦ (Set.toFinite _).isCompact)
    (iff_true_intro finite_finitelyManyOrbits) (iff_false_intro hp)

open Spaces.Incidence CountSpec in
/-- Adding countably many compact, pairwise nonhomeomorphic incidence spaces gives infinitely
many open orbits, either with no common fixed point or, with an extra isolated point, with
one. -/
theorem compactComponentSumProfile_spectrum
    (base : NoncompactUniquelyHomogeneousProfile ab cog cdh) :
    CompactComponentSumProfile ab cog cdh False False ∧
      CompactComponentSumProfile ab cog cdh False True := by
  have := S.inhabitedSum
  have := S.separated
  have := small
  have := S.commutative
  have := S.periodic
  have := S.orbits
  have := S.compactOpenGroup
  refine ⟨compactComponentSumProfile_of_sum base X compact_component (iff_false_intro S.many)
    (iff_false_intro S.moves), ?_⟩
  obtain ⟨a, t, o', n, c⟩ := sum_unit_components S.crowded S.many compact_component
  have inv := sum_preserves_inl_of_noIso_discrete (Y := Unit) S.crowded
  have : CompactOpenHomeoGroup Unit := discrete_compactOpenHomeoGroup
  have : CompactOpenHomeoGroup (X ⊕ Unit) := sum_compactOpenHomeoGroup_of_inv inv
  have : HomeomorphismFixedPointProperty Unit := ⟨fun e ↦ ⟨(), Subsingleton.elim _ _⟩⟩
  exact compactComponentSumProfile_of_sum base (X ⊕ Unit) c (iff_false_intro n)
    (iff_true_intro (sum_hfpp_of_right_of_inv inv))

end TopologyByExample.HomeoGroups

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompactParacompactProfiles
section _Consolidated_003

/-!
# Compactness and paracompactness profiles for Phase 1C (30-property extension)

This file settles the missing `CompactSpace` and `ParacompactSpace` facts across the catalogue
spaces needed for extending `connectedness-separation-covering` from 28 to 30 properties:

* `TopologyByExample.CompactParacompactProfiles.hewittStarDoubledCircle_not_paracompactSpace`
* `TopologyByExample.CompactParacompactProfiles.hewittTelophase_not_paracompactSpace`
* `TopologyByExample.CompactParacompactProfiles.khalimskyOmegaOne_compactSpace`
* `TopologyByExample.CompactParacompactProfiles.scatteredOmegaOneInterval_not_compactSpace`
* `TopologyByExample.CompactParacompactProfiles.scatteredOmegaOneDoubleTop_not_compactSpace`
* `TopologyByExample.CompactParacompactProfiles.ultrafilterDoubledRationals_not_paracompactSpace`
* `TopologyByExample.CompactParacompactProfiles.millerTwoLimit_not_compactSpace`
* `TopologyByExample.CompactParacompactProfiles.millerTwoLimit_paracompactSpace`
* `TopologyByExample.CompactParacompactProfiles.knasterOmegaOneBouquet_not_paracompactSpace`
* `TopologyByExample.CompactParacompactProfiles.knasterTychonoffPlankBouquet_paracompactSpace`
* `TopologyByExample.CompactParacompactProfiles.millerArensFort_paracompactSpace`
* `TopologyByExample.CompactParacompactProfiles.millerDiamondCompact_paracompactSpace`
* `TopologyByExample.CompactParacompactProfiles.millerFranklinPower_not_paracompactSpace`
* `TopologyByExample.CompactParacompactProfiles.ultrafilterCap_not_paracompactSpace`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.CompactParacompactProfiles

/-! ### 1 & 2: Hewitt star condensations are not paracompact -/

/-- `BernsteinNiemytzkiCorkscrew.Space` is not paracompact: it is Hausdorff, so paracompactness
would imply normality and hence separation of its two ideal ends by a continuous real-valued
function. -/
theorem bernsteinNiemytzkiCorkscrew_not_paracompactSpace :
    ¬ParacompactSpace BernsteinNiemytzkiCorkscrew.Space := by
  intro _
  let _ : T2Space BernsteinNiemytzkiCorkscrew.Space := BernsteinNiemytzkiCorkscrew.t2Space
  let _ : NormalSpace BernsteinNiemytzkiCorkscrew.Space :=
    normalSpace_of_paracompactSpace_of_t2Space
  have hne : (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos := by
    intro h; cases h
  obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space)))
    (isClosed_singleton (x := (DoubleJones.Space.pos : BernsteinNiemytzkiCorkscrew.Space)))
    (disjoint_singleton.mpr hne)
  have heq := BernsteinNiemytzkiCorkscrew.ideal_values_eq f
  have hf0 : f .neg = 0 := h0 rfl
  have hf1 : f .pos = 1 := h1 rfl
  linarith

/-- Any corkscrew copy whose two ends are attached to distinct points outside that copy embeds
as a closed subspace of `HewittBaseCondensation.Condensed B attach` whenever `B` is `T₁`. -/
theorem hewittBaseCondensation_isClosedEmbedding_copy {B : Type} [TopologicalSpace B] [T1Space B]
    {attach : (B ⊕ ℝ) → HewittBaseCondensation.RawPoint B × HewittBaseCondensation.RawPoint B}
    {i : B ⊕ ℝ}
    (hne : (attach i).1 ≠ (attach i).2)
    (h1 : ∀ k y, (attach i).1 ≠ .cork i k y)
    (h2 : ∀ k y, (attach i).2 ≠ .cork i k y) :
    IsClosedEmbedding (HewittBaseCondensation.copy attach i) := by
  have hinj : Function.Injective (HewittBaseCondensation.copy attach i) := by
    rintro (_ | _ | ⟨k₁, y₁⟩) (_ | _ | ⟨k₂, y₂⟩) h
    · rfl
    · exact (hne (congrArg HewittBaseCondensation.Condensed.toRaw h).symm).elim
    · exact (h2 k₂ y₂ (congrArg HewittBaseCondensation.Condensed.toRaw h)).elim
    · exact (hne (congrArg HewittBaseCondensation.Condensed.toRaw h)).elim
    · rfl
    · exact (h1 k₂ y₂ (congrArg HewittBaseCondensation.Condensed.toRaw h)).elim
    · exact (h2 k₁ y₁ (congrArg HewittBaseCondensation.Condensed.toRaw h).symm).elim
    · exact (h1 k₁ y₁ (congrArg HewittBaseCondensation.Condensed.toRaw h).symm).elim
    · have hraw := congrArg HewittBaseCondensation.Condensed.toRaw h
      cases hraw
      rfl
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    (HewittBaseCondensation.continuous_copy i) hinj fun F hF ↦ ?_
  refine HewittBaseCondensation.isClosed_iff.mpr ⟨?_, fun j ↦ ?_⟩
  · apply Set.Finite.isClosed
    have hfin : ({⟨(attach i).1⟩, ⟨(attach i).2⟩} :
        Set (HewittBaseCondensation.Condensed B attach)).Finite := by simp
    refine (hfin.preimage HewittBaseCondensation.base_injective.injOn).subset ?_
    rintro b ⟨w, -, hw⟩
    cases w with
    | neg => exact Or.inr hw.symm
    | pos => exact Or.inl hw.symm
    | point k y => cases hw
  · by_cases hji : j = i
    · subst hji
      rwa [hinj.preimage_image]
    · apply Set.Finite.isClosed
      let S : Set BernsteinNiemytzkiCorkscrew.Space :=
        {DoubleJones.Space.neg, .pos} ∪
        {w | HewittBaseCondensation.copy attach j w ∈
          ({⟨(attach i).1⟩, ⟨(attach i).2⟩} : Set (HewittBaseCondensation.Condensed B attach))}
      have hSfin : S.Finite := by
        refine (show ({DoubleJones.Space.neg, .pos} :
            Set BernsteinNiemytzkiCorkscrew.Space).Finite by simp).union ?_
        have hsub : {w | HewittBaseCondensation.copy attach j w ∈
            ({⟨(attach i).1⟩, ⟨(attach i).2⟩} : Set (HewittBaseCondensation.Condensed B attach))} ⊆
            {DoubleJones.Space.neg, .pos} ∪
            (fun p : ℤ × Niemytzki ↦ DoubleJones.Space.point p.1 p.2) ''
              {p : ℤ × Niemytzki | HewittBaseCondensation.RawPoint.cork j p.1 p.2 = (attach i).1 ∨
                HewittBaseCondensation.RawPoint.cork j p.1 p.2 = (attach i).2} := by
          rintro (_ | _ | ⟨k, y⟩) hw
          · exact Or.inl (Or.inl rfl)
          · exact Or.inl (Or.inr rfl)
          · refine Or.inr ⟨(k, y), ?_, rfl⟩
            rcases hw with hw | hw
            · exact Or.inl (congrArg HewittBaseCondensation.Condensed.toRaw hw)
            · exact Or.inr (congrArg HewittBaseCondensation.Condensed.toRaw hw)
        refine ((show ({DoubleJones.Space.neg, .pos} :
            Set BernsteinNiemytzkiCorkscrew.Space).Finite by simp).union ?_).subset hsub
        have hpinj : Function.Injective (fun p : ℤ × Niemytzki ↦
            HewittBaseCondensation.RawPoint.cork (B := B) j p.1 p.2) := by
          rintro ⟨k₁, y₁⟩ ⟨k₂, y₂⟩ h
          cases h
          rfl
        have hfin2 : ({(attach i).1, (attach i).2} :
            Set (HewittBaseCondensation.RawPoint B)).Finite := by simp
        exact (hfin2.preimage hpinj.injOn).image _
      refine hSfin.subset ?_
      rintro (_ | _ | ⟨k, y⟩) ⟨w, -, hw⟩
      · exact Or.inl (Or.inl rfl)
      · exact Or.inl (Or.inr rfl)
      · cases w with
        | neg => exact Or.inr (Or.inr hw.symm)
        | pos => exact Or.inr (Or.inl hw.symm)
        | point k' y' =>
          have hraw := congrArg HewittBaseCondensation.Condensed.toRaw hw
          cases hraw
          exact (hji rfl).elim

/-- The Hewitt star condensation over the doubled-sequence circle is not paracompact. -/
theorem hewittStarDoubledCircle_not_paracompactSpace :
    ¬ParacompactSpace HewittStarDoubledCircle := by
  intro _
  have h1ne : (1 : Circle) ≠ -1 := by
    intro h
    have hc := congrArg (fun z : Circle ↦ (z : ℂ).re) h
    norm_num at hc
  let x₀ : HewittStarDoubledCircle.NonAnchor :=
    ⟨.base (.pt 1), fun h ↦
      h1ne (CircleDoubledSequence.pt.inj (HewittBaseCondensation.RawPoint.base.inj h))⟩
  let i₀ : CircleDoubledSequence ⊕ ℝ := HewittStarDoubledCircle.starEnum.symm (0, x₀)
  have h1 : (HewittStarDoubledCircle.starAttach i₀).1 = .base (.pt 1) := by
    simp [HewittStarDoubledCircle.starAttach, i₀, x₀]
  have h2 : (HewittStarDoubledCircle.starAttach i₀).2 = .base (.pt (-1)) := rfl
  have hemb : IsClosedEmbedding
      (HewittBaseCondensation.copy HewittStarDoubledCircle.starAttach i₀) := by
    apply hewittBaseCondensation_isClosedEmbedding_copy
    · rw [h1, h2]
      exact fun h ↦ h1ne (CircleDoubledSequence.pt.inj (HewittBaseCondensation.RawPoint.base.inj h))
    · rw [h1]; intro k y h; cases h
    · rw [h2]; intro k y h; cases h
  exact bernsteinNiemytzkiCorkscrew_not_paracompactSpace hemb.paracompactSpace

/-- The Hewitt star condensation over the telophase space is not paracompact. -/
theorem hewittTelophase_not_paracompactSpace :
    ¬ParacompactSpace HewittTelophase := by
  intro _
  let halfPt : Ioc (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
  have hhalf_ne : halfPt ≠ TelophaseBase.onePt := by
    intro h
    have hv := congrArg Subtype.val h
    norm_num [halfPt, TelophaseBase.onePt] at hv
  let x₀ : HewittTelophase.Attachable :=
    ⟨.base (.pos halfPt),
      ⟨(fun h ↦ by cases h), (fun h ↦ by cases h),
        fun h ↦ hhalf_ne (TelophaseBase.pos.inj (HewittBaseCondensation.RawPoint.base.inj h))⟩⟩
  let i₀ : TelophaseBase ⊕ ℝ := HewittTelophase.starEnum.symm x₀
  have h1 : (HewittTelophase.starAttach i₀).1 = .base (.pos halfPt) := by
    simp [HewittTelophase.starAttach, i₀, x₀]
  have h2 : (HewittTelophase.starAttach i₀).2 = .base (.pos TelophaseBase.onePt) := rfl
  have hemb : IsClosedEmbedding
      (HewittBaseCondensation.copy HewittTelophase.starAttach i₀) := by
    apply hewittBaseCondensation_isClosedEmbedding_copy
    · rw [h1, h2]
      exact fun h ↦ hhalf_ne (TelophaseBase.pos.inj (HewittBaseCondensation.RawPoint.base.inj h))
    · rw [h1]; intro k y h; cases h
    · rw [h2]; intro k y h; cases h
  exact bernsteinNiemytzkiCorkscrew_not_paracompactSpace hemb.paracompactSpace

/-! ### 3: The Khalimsky topology on `ω₁ + 1` is compact -/

/-- The identity map from `ω₁ + 1` with the order topology to `KhalimskyOmegaOne` is continuous. -/
theorem continuous_khalimskyOmegaOne_mk :
    Continuous (KhalimskyOmegaOne.mk : WithTop OmegaOne → KhalimskyOmegaOne) := by
  rw [continuous_def]
  intro U hU
  rw [isOpen_iff_mem_nhds]
  intro x hx
  cases x with
  | top =>
    obtain ⟨β, hβ⟩ := hU.1 hx
    refine mem_of_superset (isOpen_Ioi.mem_nhds (WithTop.coe_lt_top β)) ?_
    intro y hy
    cases y with
    | top => exact hx
    | coe γ => exact hβ γ (WithTop.coe_lt_coe.mp hy)
  | coe α =>
    rcases KhalimskyOmegaOne.ord_cases α with rfl | ⟨β, rfl⟩ | hlim
    · have hlt : ((⊥ : OmegaOne) : WithTop OmegaOne) <
          ((Order.succ ⊥ : OmegaOne) : WithTop OmegaOne) :=
        WithTop.coe_lt_coe.mpr (Order.lt_succ ⊥)
      refine mem_of_superset (isOpen_Iio.mem_nhds hlt) ?_
      intro y hy
      cases y with
      | top => exact (not_lt_of_ge le_top (mem_Iio.mp hy)).elim
      | coe γ =>
        have hγle : γ ≤ ⊥ := Order.le_of_lt_succ (WithTop.coe_lt_coe.mp hy)
        have hγ : γ = ⊥ := le_antisymm hγle bot_le
        simpa [hγ] using hx
    · have hmem : ((Order.succ β : OmegaOne) : WithTop OmegaOne) ∈
          Ioo (β : WithTop OmegaOne) ((Order.succ (Order.succ β) : OmegaOne) : WithTop OmegaOne) :=
        ⟨WithTop.coe_lt_coe.mpr (Order.lt_succ β),
         WithTop.coe_lt_coe.mpr (Order.lt_succ (Order.succ β))⟩
      refine mem_of_superset (isOpen_Ioo.mem_nhds hmem) ?_
      intro y hy
      cases y with
      | top => exact (not_lt_of_ge le_top hy.2).elim
      | coe γ =>
        have h1 : Order.succ β ≤ γ := Order.succ_le_of_lt (WithTop.coe_lt_coe.mp hy.1)
        have h2 : γ ≤ Order.succ β := Order.le_of_lt_succ (WithTop.coe_lt_coe.mp hy.2)
        have hγ : γ = Order.succ β := le_antisymm h2 h1
        simpa [hγ] using hx
    · have heven : ¬KhalimskyOmegaOne.isOdd α := KhalimskyOmegaOne.not_isOdd_of_isSuccLimit hlim
      obtain ⟨β, hβα, hβ⟩ := (hU.2 α hx heven).2.2 hlim
      have hmem : (α : WithTop OmegaOne) ∈
          Ioo (β : WithTop OmegaOne) ((Order.succ α : OmegaOne) : WithTop OmegaOne) :=
        ⟨WithTop.coe_lt_coe.mpr hβα, WithTop.coe_lt_coe.mpr (Order.lt_succ α)⟩
      refine mem_of_superset (isOpen_Ioo.mem_nhds hmem) ?_
      intro y hy
      cases y with
      | top => exact (not_lt_of_ge le_top hy.2).elim
      | coe γ =>
        have h1 : β < γ := WithTop.coe_lt_coe.mp hy.1
        have h2 : γ ≤ α := Order.le_of_lt_succ (WithTop.coe_lt_coe.mp hy.2)
        rcases eq_or_lt_of_le h2 with rfl | hlt
        · exact hx
        · exact hβ γ h1 hlt

/-- The Khalimsky topology on `ω₁ + 1` is compact, being a continuous image of `ω₁ + 1` with the
order topology. -/
theorem khalimskyOmegaOne_compactSpace : CompactSpace KhalimskyOmegaOne := by
  have _ : CompactSpace (WithTop OmegaOne) := (onePointHomeomorphWithTop OmegaOne).compactSpace
  have hsurj : Function.Surjective (KhalimskyOmegaOne.mk : WithTop OmegaOne → KhalimskyOmegaOne) :=
    fun ⟨x⟩ ↦ ⟨x, rfl⟩
  rw [← isCompact_univ_iff, ← hsurj.range_eq, ← image_univ]
  exact isCompact_univ.image continuous_khalimskyOmegaOne_mk

/-! ### 4 & 5: Scattered products of `[0, 1]` and `ω₁` are not compact -/

/-- For each `α : OmegaOne`, the strict initial-level set `{p | p.level < α}` is open in
`ScatteredOmegaOneInterval`. -/
private theorem isOpen_level_lt (α : OmegaOne) :
    IsOpen ({p : ScatteredOmegaOneInterval | p.level < α}) :=
  ⟨fun _ _ _ h hβα ↦ hβα.trans h,
   fun t _ h _ ↦ ⟨univ, isOpen_univ, mem_univ t, fun _ _ _ hβα ↦ hβα.trans h⟩⟩

/-- `ScatteredOmegaOneInterval` is not compact: the open sets `{p | p.level < α}` cover the space
with no finite subcover. -/
theorem scatteredOmegaOneInterval_not_compactSpace :
    ¬CompactSpace ScatteredOmegaOneInterval := by
  intro _
  let U : OmegaOne → Set ScatteredOmegaOneInterval := fun α ↦ {p | p.level < α}
  have hcov : (univ : Set ScatteredOmegaOneInterval) ⊆ ⋃ α : OmegaOne, U α := fun p _ ↦
    mem_iUnion.mpr ⟨Order.succ p.level, Order.lt_succ p.level⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U isOpen_level_lt hcov
  obtain ⟨α₀, hα₀⟩ := OmegaOne.bddAbove_of_countable s.countable_toSet
  obtain ⟨α, hαs, hlt⟩ := mem_iUnion₂.mp (hs (mem_univ ⟨0, Order.succ α₀⟩))
  exact not_lt_of_ge (hα₀ hαs) ((Order.lt_succ α₀).trans hlt)

/-- `ScatteredOmegaOneDoubleTop` is not compact: the open set `{x | proj x < 1 / 2}` together with
`base '' {p | p.level < α}` (`α : OmegaOne`) covers the space with no finite subcover. -/
theorem scatteredOmegaOneDoubleTop_not_compactSpace :
    ¬CompactSpace ScatteredOmegaOneDoubleTop := by
  intro _
  let Utop : Set ScatteredOmegaOneDoubleTop :=
    {x | ((ScatteredOmegaOneDoubleTop.proj x : unitInterval) : ℝ) < 1 / 2}
  have hUtop : IsOpen Utop :=
    (isOpen_Iio.preimage continuous_subtypeVal).preimage ScatteredOmegaOneDoubleTop.continuous_proj
  let Uord : OmegaOne → Set ScatteredOmegaOneDoubleTop :=
    fun α ↦ ScatteredOmegaOneDoubleTop.base '' {p | p.level < α}
  have hUord (α : OmegaOne) : IsOpen (Uord α) := by
    refine ⟨?_, fun b ⟨_, _, h⟩ ↦ by cases h⟩
    rw [preimage_image_eq _ ScatteredOmegaOneDoubleTop.base_injective]
    exact isOpen_level_lt α
  let U : Option OmegaOne → Set ScatteredOmegaOneDoubleTop
    | none => Utop
    | some α => Uord α
  have hUo : ∀ i, IsOpen (U i)
    | none => hUtop
    | some α => hUord α
  have hcov : (univ : Set ScatteredOmegaOneDoubleTop) ⊆ ⋃ i : Option OmegaOne, U i := by
    intro x _
    cases x with
    | top b =>
      refine mem_iUnion.mpr ⟨none, ?_⟩
      change ((0 : unitInterval) : ℝ) < 1 / 2
      norm_num
    | base p =>
      exact mem_iUnion.mpr ⟨some (Order.succ p.level), ⟨p, Order.lt_succ p.level, rfl⟩⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U hUo hcov
  let A : Set OmegaOne := {α | some α ∈ s}
  have hAc : A.Countable := s.countable_toSet.preimage (Option.some_injective OmegaOne)
  obtain ⟨α₀, hα₀⟩ := OmegaOne.bddAbove_of_countable hAc
  obtain ⟨i, his, hi⟩ := mem_iUnion₂.mp
    (hs (mem_univ (ScatteredOmegaOneDoubleTop.base ⟨1, Order.succ α₀⟩)))
  cases i with
  | none =>
    change ((1 : unitInterval) : ℝ) < 1 / 2 at hi
    norm_num at hi
  | some α =>
    obtain ⟨p, hp, hpeq⟩ := hi
    have hp1 := ScatteredOmegaOneDoubleTop.base_injective hpeq
    rw [hp1] at hp
    exact not_lt_of_ge (hα₀ his) ((Order.lt_succ α₀).trans hp)

/-! ### 6: `UltrafilterDoubledRationals` is not paracompact -/

/-- `UltrafilterDoubledRationals` is not paracompact: the open cover removing all duplicate points
except one has no locally finite open refinement because every open set containing a duplicate
point meets `range nat` in a member of `hyperfilter ℕ`. -/
theorem ultrafilterDoubledRationals_not_paracompactSpace :
    ¬ParacompactSpace T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals := by
  intro _
  let U : ℚ → Set T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals :=
    fun q ↦ {x | match x with
      | .nat _ => True
      | .base _ => True
      | .dup u => u = q}
  have hUo (q : ℚ) : IsOpen (U q) :=
    T1NonLocallyConnectedBiconnected.UltrafilterDoubleSpace.isOpen_iff.mpr
      ⟨Or.inl univ_mem, isOpen_univ, fun u _ ↦
        ⟨univ_mem, Set.univ, isOpen_univ, trivial, fun _ _ ↦ trivial⟩⟩
  have hcov : (⋃ q : ℚ, U q) = univ := eq_univ_of_forall fun x ↦ by
    cases x with
    | nat _ => exact mem_iUnion.mpr ⟨0, trivial⟩
    | base _ => exact mem_iUnion.mpr ⟨0, trivial⟩
    | dup q => exact mem_iUnion.mpr ⟨q, rfl⟩
  obtain ⟨V, hVo, hVcov, hVlf, hVU⟩ := precise_refinement U hUo hcov
  have hdup (q : ℚ) :
      T1NonLocallyConnectedBiconnected.UltrafilterDoubleSpace.dup q ∈ V q := by
    obtain ⟨r, hr⟩ := mem_iUnion.mp (hVcov.symm ▸ mem_univ
      (T1NonLocallyConnectedBiconnected.UltrafilterDoubleSpace.dup q))
    have hqr : q = r := hVU r hr
    simpa [hqr] using hr
  obtain ⟨N, hN, hNfin⟩ := hVlf (.nat 0)
  obtain ⟨O, hON, hOo, h0O⟩ := mem_nhds_iff.mp hN
  have hOf : (T1NonLocallyConnectedBiconnected.UltrafilterDoubleSpace.nat (U := ℚ) ⁻¹' O) ∈
      (hyperfilter ℕ : Filter ℕ) :=
    T1NonLocallyConnectedBiconnected.UltrafilterDoubleSpace.nat_preimage_mem_of_isOpen hOo h0O
  have hall : {q : ℚ | (V q ∩ N).Nonempty} = univ := by
    apply eq_univ_of_forall
    intro q
    have hVf : (T1NonLocallyConnectedBiconnected.UltrafilterDoubleSpace.nat (U := ℚ) ⁻¹' V q) ∈
        (hyperfilter ℕ : Filter ℕ) :=
      ((T1NonLocallyConnectedBiconnected.UltrafilterDoubleSpace.isOpen_iff.mp
        (hVo q)).2.2 q (hdup q)).1
    obtain ⟨m, hmV, hmO⟩ := (hyperfilter ℕ).nonempty_of_mem (inter_mem hVf hOf)
    exact ⟨.nat m, hmV, hON hmO⟩
  rw [hall] at hNfin
  exact Set.infinite_univ hNfin

/-! ### 8 & 9: Knaster–Kuratowski bouquets -/

/-- The Knaster–Kuratowski bouquet over `ω₁` is not paracompact, since `ω₁` embeds as a closed
subspace and is countably compact but not compact. -/
theorem knasterOmegaOneBouquet_not_paracompactSpace :
    ¬ParacompactSpace KnasterOmegaOneBouquet := by
  intro _
  let _ : ParacompactSpace OmegaOne := KnasterDowkerBouquet.isClosedEmbedding_base.paracompactSpace
  exact OmegaOne.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-- The Knaster–Kuratowski bouquet over any compact space `D` is paracompact. -/
theorem knasterDowkerBouquet_paracompactSpace_of_compactSpace {D : Type*} [TopologicalSpace D]
    [CompactSpace D] : ParacompactSpace (KnasterDowkerBouquet D) := by
  classical
  refine paracompactSpace_iff_sets.mpr fun U hUo hU ↦ ?_
  obtain ⟨Uapex, hUapex_mem, hapex⟩ := mem_sUnion.mp (hU ▸ mem_univ (KnasterDowkerBouquet.apex :
    KnasterDowkerBouquet D))
  obtain ⟨r₀, hr₀_pos, hr₀_sub⟩ := (hUo Uapex hUapex_mem).1 hapex
  let r : ℝ := min r₀ (KnasterDowkerBouquet.d0 / 3)
  have hr_pos : 0 < r := lt_min hr₀_pos (by linarith [KnasterDowkerBouquet.d0_pos])
  have hr_sub : KnasterDowkerBouquet.apexBall (D := D) r ⊆ Uapex := fun x hx ↦ by
    cases x with
    | apex => exact hapex
    | base _ => exact False.elim hx
    | petal d z => exact hr₀_sub d z (lt_of_lt_of_le hx (min_le_left _ _))
  rcases isEmpty_or_nonempty D with hE | hNE
  · refine ⟨{KnasterDowkerBouquet.apexBall r}, ?_, ?_, locallyFinite_of_finite _, ?_⟩
    · rintro _ rfl
      exact KnasterDowkerBouquet.isOpen_apexBall hr_pos
    · apply eq_univ_of_forall
      intro x
      cases x with
      | apex => exact mem_sUnion.mpr ⟨_, rfl, trivial⟩
      | base d => exact isEmptyElim d
      | petal d _ => exact isEmptyElim d
    · rintro _ rfl
      exact ⟨Uapex, hUapex_mem, hr_sub⟩
  · have hbase (d : D) : ∃ (u : Set (KnasterDowkerBouquet D)) (V : Set D) (ε : ℝ),
        u ∈ U ∧ IsOpen V ∧ d ∈ V ∧ 0 < ε ∧ KnasterDowkerBouquet.baseNbhd V ε ⊆ u := by
      obtain ⟨u, huU, hdu⟩ := mem_sUnion.mp (hU ▸ mem_univ (KnasterDowkerBouquet.base d))
      obtain ⟨V, hVo, hdV, ε, hε, hVsub, hPsub⟩ := (hUo u huU).2.1 d hdu
      refine ⟨u, V, ε, huU, hVo, hdV, hε, fun x hx ↦ ?_⟩
      cases x with
      | apex => exact False.elim hx
      | base d' => exact hVsub d' hx
      | petal d' z => exact hPsub d' hx.1 z hx.2
    choose Ubase Vbase εbase hUbase_mem hVbase_o hdVbase hεbase_pos hbase_sub using hbase
    have hDcov : (univ : Set D) ⊆ ⋃ d : D, Vbase d := fun d _ ↦
      mem_iUnion.mpr ⟨d, hdVbase d⟩
    obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover Vbase hVbase_o hDcov
    have hsne : s.Nonempty := by
      obtain ⟨d₀⟩ := hNE
      obtain ⟨d, hds, -⟩ := mem_iUnion₂.mp (hs (mem_univ d₀))
      exact ⟨d, hds⟩
    let ε : ℝ := s.inf' hsne εbase
    have hε_pos : 0 < ε := (Finset.lt_inf'_iff hsne).mpr fun d _ ↦ hεbase_pos d
    have hε_le : ∀ d ∈ s, ε ≤ εbase d := fun d hd ↦ Finset.inf'_le εbase hd
    let F : Set KnasterDowkerBouquet.KInner :=
      {z | r ≤ dist z.val KnasterDowkerBouquet.kApex ∧
           ε ≤ dist z.val KnasterDowkerBouquet.kBase}
    have hFc : IsClosed F :=
      (isClosed_le continuous_const (continuous_subtypeVal.dist continuous_const)).inter
        (isClosed_le continuous_const (continuous_subtypeVal.dist continuous_const))
    let G : Set KnasterDowkerBouquet.KInner :=
      {z | r / 2 < dist z.val KnasterDowkerBouquet.kApex ∧
           ε / 2 < dist z.val KnasterDowkerBouquet.kBase}
    have hGo : IsOpen G :=
      (isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const)).inter
        (isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const))
    have hFG : F ⊆ G := fun z hz ↦ ⟨by linarith [hz.1, hr_pos], by linarith [hz.2, hε_pos]⟩
    have hKpara : ParacompactSpace KnasterDowkerBouquet.KInner := inferInstance
    have href (d : D) : ∃ W : Set (Set KnasterDowkerBouquet.KInner),
        (∀ w ∈ W, IsOpen w) ∧
        (∀ z ∈ F, ∃ w ∈ W, z ∈ w) ∧
        LocallyFinite (fun w : W ↦ (w : Set KnasterDowkerBouquet.KInner)) ∧
        (∀ w ∈ W, w ⊆ G ∧ ∃ u ∈ U, KnasterDowkerBouquet.petal d '' w ⊆ u) := by
      let Cd : Set (Set KnasterDowkerBouquet.KInner) :=
        insert Fᶜ ((fun u ↦ KnasterDowkerBouquet.petal d ⁻¹' u ∩ G) '' U)
      have hCdo : ∀ c ∈ Cd, IsOpen c := by
        rintro c (rfl | ⟨u, huU, rfl⟩)
        · exact hFc.isOpen_compl
        · exact ((hUo u huU).preimage (KnasterDowkerBouquet.continuous_petal d)).inter hGo
      have hCdcov : ⋃₀ Cd = univ := eq_univ_of_forall fun z ↦ by
        by_cases hzF : z ∈ F
        · obtain ⟨u, huU, hzu⟩ := mem_sUnion.mp (hU ▸ mem_univ (KnasterDowkerBouquet.petal d z))
          exact mem_sUnion.mpr ⟨_, Or.inr ⟨u, huU, rfl⟩, hzu, hFG hzF⟩
        · exact mem_sUnion.mpr ⟨Fᶜ, Or.inl rfl, hzF⟩
      obtain ⟨R, hRo, hRcov, hRlf, hRref⟩ := paracompactSpace_iff_sets.mp hKpara Cd hCdo hCdcov
      let W : Set (Set KnasterDowkerBouquet.KInner) :=
        {w ∈ R | w ⊆ G ∧ ∃ u ∈ U, KnasterDowkerBouquet.petal d '' w ⊆ u}
      refine ⟨W, fun w hw ↦ hRo w hw.1, ?_, ?_, fun w hw ↦ hw.2⟩
      · intro z hzF
        obtain ⟨w, hwR, hzw⟩ := mem_sUnion.mp (hRcov ▸ mem_univ z)
        obtain ⟨c, hcCd, hwc⟩ := hRref w hwR
        rcases hcCd with rfl | ⟨u, huU, rfl⟩
        · exact (hwc hzw hzF).elim
        · refine ⟨w, ⟨hwR, fun y hy ↦ (hwc hy).2, u, huU, ?_⟩, hzw⟩
          rintro _ ⟨y, hy, rfl⟩
          exact (hwc hy).1
      · rw [locallyFinite_subtype_iff] at hRlf ⊢
        intro z
        obtain ⟨t, ht, hfin⟩ := hRlf z
        exact ⟨t, ht, hfin.subset fun w ⟨hwW, hwt⟩ ↦ ⟨hwW.1, hwt⟩⟩
    choose Wd hWdo hWdcov hWdlfin hWdsub using href
    let V0 : Set (Set (KnasterDowkerBouquet D)) := {KnasterDowkerBouquet.apexBall r}
    let V1 : Set (Set (KnasterDowkerBouquet D)) :=
      (fun d ↦ KnasterDowkerBouquet.baseNbhd (Vbase d) (εbase d)) '' (s : Set D)
    let V2 : Set (Set (KnasterDowkerBouquet D)) :=
      ⋃ d : D, (fun w ↦ KnasterDowkerBouquet.petal d '' w) '' Wd d
    refine ⟨V0 ∪ V1 ∪ V2, ?_, ?_, ?_, ?_⟩
    · rintro v ((rfl | ⟨d, -, rfl⟩) | hv)
      · exact KnasterDowkerBouquet.isOpen_apexBall hr_pos
      · exact KnasterDowkerBouquet.isOpen_baseNbhd (hVbase_o d) (hεbase_pos d)
      · obtain ⟨d, w, hw, rfl⟩ := by simpa [V2] using hv
        exact (KnasterDowkerBouquet.isOpenEmbedding_petal d).isOpenMap w (hWdo d w hw)
    · apply eq_univ_of_forall
      intro x
      cases x with
      | apex => exact mem_sUnion.mpr ⟨_, Or.inl (Or.inl rfl), trivial⟩
      | base d =>
        obtain ⟨d', hd's, hdV⟩ := mem_iUnion₂.mp (hs (mem_univ d))
        exact mem_sUnion.mpr ⟨_, Or.inl (Or.inr ⟨d', hd's, rfl⟩), hdV⟩
      | petal d z =>
        by_cases hr_lt : dist z.val KnasterDowkerBouquet.kApex < r
        · exact mem_sUnion.mpr ⟨_, Or.inl (Or.inl rfl), hr_lt⟩
        · by_cases hε_lt : dist z.val KnasterDowkerBouquet.kBase < ε
          · obtain ⟨d', hd's, hdV⟩ := mem_iUnion₂.mp (hs (mem_univ d))
            exact mem_sUnion.mpr ⟨_, Or.inl (Or.inr ⟨d', hd's, rfl⟩),
              hdV, lt_of_lt_of_le hε_lt (hε_le d' hd's)⟩
          · obtain ⟨w, hwW, hzw⟩ := hWdcov d z ⟨not_lt.mp hr_lt, not_lt.mp hε_lt⟩
            exact mem_sUnion.mpr ⟨_, Or.inr (mem_iUnion.mpr ⟨d, ⟨w, hwW, rfl⟩⟩), ⟨z, hzw, rfl⟩⟩
    · rw [locallyFinite_subtype_iff]
      intro x
      have h01fin : (V0 ∪ V1).Finite :=
        (finite_singleton _).union (s.finite_toSet.image _)
      have hV2lf : ∃ t ∈ 𝓝 x, {v ∈ V2 | (v ∩ t).Nonempty}.Finite := by
        cases x with
        | apex =>
          refine ⟨KnasterDowkerBouquet.apexBall (r / 2),
            (KnasterDowkerBouquet.isOpen_apexBall (half_pos hr_pos)).mem_nhds trivial, ?_⟩
          have hemp : {v ∈ V2 | (v ∩ KnasterDowkerBouquet.apexBall (r / 2)).Nonempty} = ∅ := by
            ext v
            simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
            rintro hv ⟨y, hy1, hy2⟩
            obtain ⟨d, w, hw, rfl⟩ := by simpa [V2] using hv
            obtain ⟨z, hzw, rfl⟩ := hy1
            exact not_lt_of_ge (le_of_lt ((hWdsub d w hw).1 hzw).1) hy2
          rw [hemp]
          exact finite_empty
        | base d₀ =>
          refine ⟨KnasterDowkerBouquet.baseNbhd univ (ε / 2),
            (KnasterDowkerBouquet.isOpen_baseNbhd isOpen_univ (half_pos hε_pos)).mem_nhds trivial,
            ?_⟩
          have hemp :
              {v ∈ V2 | (v ∩ KnasterDowkerBouquet.baseNbhd univ (ε / 2)).Nonempty} = ∅ := by
            ext v
            simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
            rintro hv ⟨y, hy1, hy2⟩
            obtain ⟨d, w, hw, rfl⟩ := by simpa [V2] using hv
            obtain ⟨z, hzw, rfl⟩ := hy1
            exact not_lt_of_ge (le_of_lt ((hWdsub d w hw).1 hzw).2) hy2.2
          rw [hemp]
          exact finite_empty
        | petal d₀ z₀ =>
          obtain ⟨t, ht, hfin⟩ := locallyFinite_subtype_iff.mp (hWdlfin d₀) z₀
          obtain ⟨O, hOt, hOo, hz₀O⟩ := mem_nhds_iff.mp ht
          refine ⟨KnasterDowkerBouquet.petal d₀ '' O,
            ((KnasterDowkerBouquet.isOpenEmbedding_petal d₀).isOpenMap O hOo).mem_nhds
              ⟨z₀, hz₀O, rfl⟩, ?_⟩
          have hsub : {v ∈ V2 | (v ∩ KnasterDowkerBouquet.petal d₀ '' O).Nonempty} ⊆
              (fun w ↦ KnasterDowkerBouquet.petal d₀ '' w) ''
                {w ∈ Wd d₀ | (w ∩ t).Nonempty} := by
            rintro v ⟨hv, ⟨y, hy1, ⟨z, hzO, rfl⟩⟩⟩
            obtain ⟨d, w, hw, rfl⟩ := by simpa [V2] using hv
            obtain ⟨z', hz'w, heq⟩ := hy1
            cases heq
            exact ⟨w, ⟨hw, ⟨z, hz'w, hOt hzO⟩⟩, rfl⟩
          exact (hfin.image _).subset hsub
      obtain ⟨t, ht, hV2fin⟩ := hV2lf
      refine ⟨t, ht, (h01fin.union hV2fin).subset ?_⟩
      rintro v ⟨(h01 | hv2), hne⟩
      · exact Or.inl h01
      · exact Or.inr ⟨hv2, hne⟩
    · rintro v ((rfl | ⟨d, -, rfl⟩) | hv)
      · exact ⟨Uapex, hUapex_mem, hr_sub⟩
      · exact ⟨Ubase d, hUbase_mem d, hbase_sub d⟩
      · obtain ⟨d, w, hw, rfl⟩ := by simpa [V2] using hv
        exact (hWdsub d w hw).2

/-- The Knaster–Kuratowski bouquet over the Tychonoff plank is paracompact. -/
theorem knasterTychonoffPlankBouquet_paracompactSpace :
    ParacompactSpace KnasterTychonoffPlankBouquet :=
  knasterDowkerBouquet_paracompactSpace_of_compactSpace

/-! ### 7, 10, 11, 12: Miller attachment spaces -/

/-- For any nonempty separable `D`, `MillerAttach hCH D` is not compact: its canonical projection
onto `MillerBiconnectedSet` is continuous and surjective, while `MillerBiconnectedSet` is a
nontrivial Hausdorff biconnected space and hence not compact. -/
theorem millerAttach_not_compactSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} {D : Type*}
    [TopologicalSpace D] [SeparableSpace D] [Nonempty D] :
    ¬CompactSpace (S2MillerRefinements.MillerAttach hCH D) := by
  intro _
  have hsurj :
      Function.Surjective (S2MillerRefinements.MillerAttach.proj (hCH := hCH) (D := D)) := by
    intro m
    by_cases hm : m = S2MillerRefinements.millerOffSeedPoint hCH
    · exact ⟨.rem (Classical.arbitrary D), hm.symm⟩
    · exact ⟨.old ⟨m, hm⟩, rfl⟩
  have _ : CompactSpace MillerBiconnectedSet := by
    rw [← isCompact_univ_iff, ← hsurj.range_eq, ← image_univ]
    exact isCompact_univ.image S2MillerRefinements.MillerAttach.continuous_proj
  let _ : BiconnectedSpace MillerBiconnectedSet := MillerBiconnectedSet.biconnectedSpace hCH
  have _ : Subsingleton MillerBiconnectedSet :=
    subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace
  have hnt : Nontrivial MillerBiconnectedSet :=
    ⟨⟨(S2MillerRefinements.MillerAttach.ann hCH).center 0,
      S2MillerRefinements.millerOffSeedPoint hCH,
      (S2MillerRefinements.MillerAttach.ann hCH).center_ne_base 0⟩⟩
  exact not_subsingleton_iff_nontrivial.mpr hnt inferInstance

/-- `MillerTwoLimit` is not compact. -/
theorem millerTwoLimit_not_compactSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬CompactSpace (T1NonLocallyConnectedBiconnected.MillerTwoLimit hCH) := by
  let _ : Nonempty TwoLimitSequence := ⟨.nat 0⟩
  exact millerAttach_not_compactSpace

/-- Shrinking the ambient radius and slot-ball scale of a full collar puts its closure inside
the original full collar. -/
private theorem closure_collar_univ_subset {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}
    {D : Type*} [TopologicalSpace D] [SeparableSpace D] {ε s : ℝ}
    (hε : 0 < ε) (hs : 0 < s) (hsle : s ≤ 1) :
    closure (S2MillerRefinements.MillerAttach.collar (hCH := hCH) (D := D) univ (ε / 2) (s / 2)) ⊆
      S2MillerRefinements.MillerAttach.collar (hCH := hCH) (D := D) univ ε s := by
  classical
  intro x hx
  cases x with
  | rem d => exact trivial
  | old z =>
    set p₀ := S2MillerRefinements.millerOffSeedPoint hCH
    set ann := S2MillerRefinements.MillerAttach.ann hCH
    have hδ : 0 < dist z.val p₀ := dist_pos.mpr z.property
    obtain ⟨M, hM⟩ := Metric.tendsto_atTop.mp ann.tendsto_outerRad (dist z.val p₀ / 2) (half_pos hδ)
    have hMlt : ∀ m ≥ M, ann.outerRad m < dist z.val p₀ / 2 := fun m hm ↦ by
      have h := hM m hm
      rwa [Real.dist_eq, sub_zero, abs_of_pos (ann.outerRad_pos m)] at h
    let B : Set (S2MillerRefinements.MillerAttach hCH D) :=
      S2MillerRefinements.MillerAttach.old ''
        (Subtype.val ⁻¹' Metric.ball z.val (dist z.val p₀ / 2))
    have hBo : IsOpen B :=
      S2MillerRefinements.MillerAttach.isOpenEmbedding_old.isOpenMap _
        (Metric.isOpen_ball.preimage continuous_subtypeVal)
    have hzB : S2MillerRefinements.MillerAttach.old z ∈ B :=
      ⟨z, Metric.mem_ball_self (half_pos hδ), rfl⟩
    let piece (m : ℕ) : Set (S2MillerRefinements.MillerAttach hCH D) :=
      S2MillerRefinements.MillerAttach.old ''
        (Subtype.val ⁻¹' (Metric.ball p₀ (ε / 2) ∩
          S2MillerRefinements.MillerAttach.slotBall hCH (Nat.unpair m).1 (Nat.unpair m).2 (s / 2)))
    let I : Finset ℕ := (Finset.range M).filter fun m ↦
      S2MillerRefinements.MillerAttach.denseMem (D := D) univ (Nat.unpair m).1
    have hsub : B ∩ S2MillerRefinements.MillerAttach.collar (hCH := hCH) (D := D)
        univ (ε / 2) (s / 2) ⊆ ⋃ m ∈ (I : Set ℕ), piece m := by
      rintro _ ⟨⟨w, hwB, rfl⟩, hwε, n, k, hdn, hwb⟩
      have hpair_lt : Nat.pair n k < M := by
        by_contra hge
        have hout := hMlt (Nat.pair n k) (not_lt.mp hge)
        have hann := S2MillerRefinements.MillerAttach.slotBall_subset_annulus
          (by linarith : s / 2 ≤ 2) hwb
        have hlt_out : dist w.val p₀ < dist z.val p₀ / 2 := hann.2.trans hout
        have htri : dist z.val p₀ ≤ dist z.val w.val + dist w.val p₀ := dist_triangle _ _ _
        have hzw : dist z.val w.val < dist z.val p₀ / 2 := by
          rw [dist_comm]
          exact Metric.mem_ball.mp hwB
        linarith
      refine mem_iUnion₂.mpr ⟨Nat.pair n k, ?_, w, ⟨hwε, ?_⟩, rfl⟩
      · exact Finset.mem_coe.mpr (Finset.mem_filter.mpr
          ⟨Finset.mem_range.mpr hpair_lt, by simpa using hdn⟩)
      · simpa using hwb
    have hzcl : S2MillerRefinements.MillerAttach.old z ∈
        closure (⋃ m ∈ (I : Set ℕ), piece m) := by
      refine closure_mono hsub ?_
      rw [mem_closure_iff] at hx ⊢
      intro O hOo hzO
      obtain ⟨y, hyOB, hyC⟩ := hx (O ∩ B) (hOo.inter hBo) ⟨hzO, hzB⟩
      exact ⟨y, hyOB.1, hyOB.2, hyC⟩
    rw [Set.Finite.closure_biUnion (Finset.finite_toSet I)] at hzcl
    obtain ⟨m, hmI, hzm⟩ := mem_iUnion₂.mp hzcl
    have hdn : S2MillerRefinements.MillerAttach.denseMem (D := D) univ (Nat.unpair m).1 :=
      (Finset.mem_filter.mp (Finset.mem_coe.mp hmI)).2
    have hz_in_cl : z.val ∈ closure (Metric.ball p₀ (ε / 2) ∩
        S2MillerRefinements.MillerAttach.slotBall hCH
          (Nat.unpair m).1 (Nat.unpair m).2 (s / 2)) := by
      rw [mem_closure_iff]
      intro V hVo hzV
      let O : Set (S2MillerRefinements.MillerAttach hCH D) :=
        S2MillerRefinements.MillerAttach.old '' (Subtype.val ⁻¹' V)
      have hOo : IsOpen O :=
        S2MillerRefinements.MillerAttach.isOpenEmbedding_old.isOpenMap _
          (hVo.preimage continuous_subtypeVal)
      obtain ⟨_, ⟨w, hwV, rfl⟩, ⟨w', hw'p, hweq⟩⟩ :=
        mem_closure_iff.mp hzm O hOo ⟨z, hzV, rfl⟩
      cases hweq
      exact ⟨w.val, hwV, hw'p⟩
    have hz_ball : z.val ∈ Metric.ball p₀ ε := by
      have h1 : z.val ∈ closure (Metric.ball p₀ (ε / 2)) :=
        closure_mono inter_subset_left hz_in_cl
      have h2 : z.val ∈ Metric.closedBall p₀ (ε / 2) := Metric.closure_ball_subset_closedBall h1
      exact Metric.mem_ball.mpr (lt_of_le_of_lt (Metric.mem_closedBall.mp h2) (half_lt_self hε))
    have hz_slot : z.val ∈ S2MillerRefinements.MillerAttach.slotBall hCH
        (Nat.unpair m).1 (Nat.unpair m).2 s := by
      have h1 : z.val ∈ closure (S2MillerRefinements.MillerAttach.slotBall hCH
          (Nat.unpair m).1 (Nat.unpair m).2 (s / 2)) :=
        closure_mono inter_subset_right hz_in_cl
      have h2 : z.val ∈ S2MillerRefinements.MillerAttach.slotClosedBall hCH
          (Nat.unpair m).1 (Nat.unpair m).2 (s / 2) :=
        Metric.closure_ball_subset_closedBall h1
      have hrad : 0 < ann.rad (Nat.pair (Nat.unpair m).1 (Nat.unpair m).2) := ann.rad_pos _
      have hlt : (s / 2) * ann.rad (Nat.pair (Nat.unpair m).1 (Nat.unpair m).2) <
          s * ann.rad (Nat.pair (Nat.unpair m).1 (Nat.unpair m).2) :=
        mul_lt_mul_of_pos_right (half_lt_self hs) hrad
      exact Metric.mem_ball.mpr (lt_of_le_of_lt (Metric.mem_closedBall.mp h2) hlt)
    exact ⟨hz_ball, (Nat.unpair m).1, (Nat.unpair m).2, hdn, hz_slot⟩

/-- Whenever `D` is compact and separable, `MillerAttach hCH D` is paracompact. -/
theorem millerAttach_paracompactSpace_of_compactSpace
    {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}
    {D : Type*} [TopologicalSpace D] [SeparableSpace D] [CompactSpace D] :
    ParacompactSpace (S2MillerRefinements.MillerAttach hCH D) := by
  classical
  rcases isEmpty_or_nonempty D with hE | hNE
  · let e : S2MillerRefinements.Punctured hCH ≃ₜ S2MillerRefinements.MillerAttach hCH D :=
      S2MillerRefinements.MillerAttach.isOpenEmbedding_old.toHomeomorphOfSurjective fun x ↦ by
        cases x with
        | old z => exact ⟨z, rfl⟩
        | rem d => exact isEmptyElim d
    exact e.symm.isClosedEmbedding.paracompactSpace
  · refine paracompactSpace_iff_sets.mpr fun U hUo hU ↦ ?_
    have hrem_compact : IsCompact
        (range (S2MillerRefinements.MillerAttach.rem (hCH := hCH) (D := D))) := by
      rw [← image_univ]
      exact isCompact_univ.image S2MillerRefinements.MillerAttach.continuous_rem
    obtain ⟨Fcov, hFcov_sub, hFcov_fin, hFcov_cov⟩ :=
      hrem_compact.elim_finite_subcover_image (c := id) hUo
        (by simp [← sUnion_eq_biUnion, hU])
    let W : Set (S2MillerRefinements.MillerAttach hCH D) := ⋃₀ Fcov
    have hWo : IsOpen W := isOpen_sUnion fun u hu ↦ hUo u (hFcov_sub hu)
    have hremW : range (S2MillerRefinements.MillerAttach.rem (hCH := hCH) (D := D)) ⊆ W := by
      simpa [W, sUnion_eq_biUnion] using hFcov_cov
    have hcol (d : D) : ∃ (V : Set D) (ε s : ℝ), IsOpen V ∧ d ∈ V ∧ 0 < ε ∧ 0 < s ∧ s ≤ 1 ∧
        S2MillerRefinements.MillerAttach.collar (hCH := hCH) V ε s ⊆ W :=
      (S2MillerRefinements.MillerAttach.isOpen_iff.mp hWo).2 d (hremW ⟨d, rfl⟩)
    choose Vd εd sd hVdo hdVd hεd hsd hsd1 hcolW using hcol
    obtain ⟨sf, hsf⟩ := isCompact_univ.elim_finite_subcover Vd hVdo
      (fun d _ ↦ mem_iUnion.mpr ⟨d, hdVd d⟩)
    have hsfne : sf.Nonempty := by
      obtain ⟨d₀⟩ := hNE
      obtain ⟨d, hds, -⟩ := mem_iUnion₂.mp (hsf (mem_univ d₀))
      exact ⟨d, hds⟩
    let ε : ℝ := sf.inf' hsfne εd
    let s : ℝ := sf.inf' hsfne sd
    have hε_pos : 0 < ε := (Finset.lt_inf'_iff hsfne).mpr fun d _ ↦ hεd d
    have hs_pos : 0 < s := (Finset.lt_inf'_iff hsfne).mpr fun d _ ↦ hsd d
    have hs_le1 : s ≤ 1 := by
      obtain ⟨d, hds⟩ := hsfne
      exact (Finset.inf'_le sd hds).trans (hsd1 d)
    let G₁ : Set (S2MillerRefinements.MillerAttach hCH D) :=
      S2MillerRefinements.MillerAttach.collar (hCH := hCH) univ (ε / 2) (s / 2)
    let G₂ : Set (S2MillerRefinements.MillerAttach hCH D) :=
      S2MillerRefinements.MillerAttach.collar (hCH := hCH) univ ε s
    have hG₁o : IsOpen G₁ :=
      S2MillerRefinements.MillerAttach.isOpen_collar isOpen_univ (half_pos hε_pos) (half_pos hs_pos)
        (by linarith)
    have hG₂o : IsOpen G₂ :=
      S2MillerRefinements.MillerAttach.isOpen_collar isOpen_univ hε_pos hs_pos hs_le1
    have hclG₁ : closure G₁ ⊆ G₂ := closure_collar_univ_subset hε_pos hs_pos hs_le1
    have hG₂W : G₂ ⊆ W := by
      intro x hx
      cases x with
      | rem d => exact hremW ⟨d, rfl⟩
      | old z =>
        obtain ⟨hzε, n, k, ⟨d, -, hseq⟩, hzs⟩ := hx
        obtain ⟨d', hd's, hdd'⟩ := mem_iUnion₂.mp (hsf (mem_univ d))
        refine hcolW d' ⟨Metric.ball_subset_ball (Finset.inf'_le εd hd's) hzε,
          n, k, ⟨d, hdd', hseq⟩, ?_⟩
        exact Metric.ball_subset_ball
          (mul_le_mul_of_nonneg_right (Finset.inf'_le sd hd's)
            ((S2MillerRefinements.MillerAttach.ann hCH).rad_pos _).le) hzs
    let P := S2MillerRefinements.Punctured hCH
    let Ocl : Set P := S2MillerRefinements.MillerAttach.old ⁻¹' (closure G₁)ᶜ
    have hOclo : IsOpen Ocl :=
      isClosed_closure.isOpen_compl.preimage S2MillerRefinements.MillerAttach.continuous_old
    let Og₂ : Set P := S2MillerRefinements.MillerAttach.old ⁻¹' G₂
    have hOg₂o : IsOpen Og₂ := hG₂o.preimage S2MillerRefinements.MillerAttach.continuous_old
    let C : Set (Set P) :=
      insert Og₂ ((fun u ↦ S2MillerRefinements.MillerAttach.old ⁻¹' u ∩ Ocl) '' U)
    have hCo : ∀ c ∈ C, IsOpen c := by
      rintro c (rfl | ⟨u, huU, rfl⟩)
      · exact hOg₂o
      · exact ((hUo u huU).preimage S2MillerRefinements.MillerAttach.continuous_old).inter hOclo
    have hCcov : ⋃₀ C = univ := eq_univ_of_forall fun z ↦ by
      by_cases hzcl : S2MillerRefinements.MillerAttach.old z ∈ closure G₁
      · exact mem_sUnion.mpr ⟨Og₂, Or.inl rfl, hclG₁ hzcl⟩
      · obtain ⟨u, huU, hzu⟩ :=
          mem_sUnion.mp (hU ▸ mem_univ (S2MillerRefinements.MillerAttach.old z))
        exact mem_sUnion.mpr ⟨_, Or.inr ⟨u, huU, rfl⟩, hzu, hzcl⟩
    have hPpara : ParacompactSpace P := inferInstance
    obtain ⟨R, hRo, hRcov, hRlf, hRref⟩ := paracompactSpace_iff_sets.mp hPpara C hCo hCcov
    let Wp : Set (Set P) :=
      {r ∈ R | r ⊆ Ocl ∧ ∃ u ∈ U, S2MillerRefinements.MillerAttach.old '' r ⊆ u}
    let V1 : Set (Set (S2MillerRefinements.MillerAttach hCH D)) := (fun u ↦ u ∩ G₂) '' Fcov
    let V2 : Set (Set (S2MillerRefinements.MillerAttach hCH D)) :=
      (fun r ↦ S2MillerRefinements.MillerAttach.old '' r) '' Wp
    refine ⟨V1 ∪ V2, ?_, ?_, ?_, ?_⟩
    · rintro v (⟨u, huF, rfl⟩ | ⟨r, hrWp, rfl⟩)
      · exact (hUo u (hFcov_sub huF)).inter hG₂o
      · exact S2MillerRefinements.MillerAttach.isOpenEmbedding_old.isOpenMap r (hRo r hrWp.1)
    · apply eq_univ_of_forall
      intro x
      by_cases hxG₂ : x ∈ G₂
      · obtain ⟨u, huF, hxu⟩ := mem_sUnion.mp (hG₂W hxG₂)
        exact mem_sUnion.mpr ⟨u ∩ G₂, Or.inl ⟨u, huF, rfl⟩, hxu, hxG₂⟩
      · cases x with
        | rem d => exact (hxG₂ trivial).elim
        | old z =>
          obtain ⟨r, hrR, hzr⟩ := mem_sUnion.mp (hRcov ▸ mem_univ z)
          obtain ⟨c, hcC, hrc⟩ := hRref r hrR
          rcases hcC with rfl | ⟨u, huU, rfl⟩
          · exact (hxG₂ (hrc hzr)).elim
          · refine mem_sUnion.mpr ⟨_, Or.inr ⟨r, ⟨hrR, fun w hw ↦ (hrc hw).2, u, huU, ?_⟩, rfl⟩,
              ⟨z, hzr, rfl⟩⟩
            rintro _ ⟨w, hw, rfl⟩
            exact (hrc hw).1
    · rw [locallyFinite_subtype_iff]
      intro x
      have hV1fin : V1.Finite := hFcov_fin.image _
      have hV2lf : ∃ t ∈ 𝓝 x, {v ∈ V2 | (v ∩ t).Nonempty}.Finite := by
        cases x with
        | rem d =>
          refine ⟨G₁, hG₁o.mem_nhds trivial, ?_⟩
          have hemp : {v ∈ V2 | (v ∩ G₁).Nonempty} = ∅ := by
            ext v
            simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
            rintro ⟨r, hrWp, rfl⟩ ⟨_, ⟨z, hzr, rfl⟩, hzG₁⟩
            exact hrWp.2.1 hzr (subset_closure hzG₁)
          rw [hemp]
          exact finite_empty
        | old z =>
          obtain ⟨t, ht, hfin⟩ := locallyFinite_subtype_iff.mp hRlf z
          obtain ⟨O, hOt, hOo, hzO⟩ := mem_nhds_iff.mp ht
          refine ⟨S2MillerRefinements.MillerAttach.old '' O,
            S2MillerRefinements.MillerAttach.isOpenEmbedding_old.isOpenMap O hOo |>.mem_nhds
              ⟨z, hzO, rfl⟩, ?_⟩
          have hsub : {v ∈ V2 | (v ∩ S2MillerRefinements.MillerAttach.old '' O).Nonempty} ⊆
              (fun r ↦ S2MillerRefinements.MillerAttach.old '' r) ''
                {r ∈ R | (r ∩ t).Nonempty} := by
            rintro v ⟨⟨r, hrWp, rfl⟩, ⟨_, ⟨z₁, hz₁r, rfl⟩, ⟨z₂, hz₂O, heq⟩⟩⟩
            cases heq
            exact ⟨r, ⟨hrWp.1, ⟨z₁, hz₁r, hOt hz₂O⟩⟩, rfl⟩
          exact (hfin.image _).subset hsub
      obtain ⟨t, ht, hV2fin⟩ := hV2lf
      refine ⟨t, ht, (hV1fin.union hV2fin).subset ?_⟩
      rintro v ⟨(h1 | h2), hne⟩
      · exact Or.inl h1
      · exact Or.inr ⟨h2, hne⟩
    · rintro v (⟨u, huF, rfl⟩ | ⟨r, hrWp, rfl⟩)
      · exact ⟨u, hFcov_sub huF, inter_subset_left⟩
      · exact hrWp.2.2

/-- `MillerTwoLimit` is paracompact. -/
theorem millerTwoLimit_paracompactSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ParacompactSpace (T1NonLocallyConnectedBiconnected.MillerTwoLimit hCH) :=
  millerAttach_paracompactSpace_of_compactSpace

/-- Whenever `D` is Lindelöf and separable, `MillerAttach hCH D` is Lindelöf. -/
theorem millerAttach_lindelofSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} {D : Type*}
    [TopologicalSpace D] [SeparableSpace D] [LindelofSpace D] :
    LindelofSpace (S2MillerRefinements.MillerAttach hCH D) := by
  rw [← isLindelof_univ_iff]
  have huniv : (univ : Set (S2MillerRefinements.MillerAttach hCH D)) =
      range (S2MillerRefinements.MillerAttach.old (hCH := hCH) (D := D)) ∪
      range (S2MillerRefinements.MillerAttach.rem (hCH := hCH) (D := D)) := by
    ext x
    cases x <;> simp
  rw [huniv]
  have hold : IsLindelof (range (S2MillerRefinements.MillerAttach.old (hCH := hCH) (D := D))) := by
    rw [← image_univ]
    exact isLindelof_univ.image S2MillerRefinements.MillerAttach.continuous_old
  have hrem : IsLindelof (range (S2MillerRefinements.MillerAttach.rem (hCH := hCH) (D := D))) := by
    rw [← image_univ]
    exact isLindelof_univ.image S2MillerRefinements.MillerAttach.continuous_rem
  exact hold.union hrem

/-- `MillerArensFort` is paracompact, being Lindelöf and perfectly normal (hence countably
paracompact). -/
theorem millerArensFort_paracompactSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ParacompactSpace (S2MillerRefinements.MillerArensFort hCH) := by
  let _ : LindelofSpace (S2MillerRefinements.MillerArensFort hCH) := millerAttach_lindelofSpace
  let _ : PerfectlyNormalSpace (S2MillerRefinements.MillerArensFort hCH) :=
    S2MillerRefinements.MillerArensFort.perfectlyNormalSpace hCH
  let _ : CountablyParacompactSpace (S2MillerRefinements.MillerArensFort hCH) :=
    countablyParacompactSpace_of_perfectlyNormalSpace
  exact paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace

/-- `MillerDiamondCompact` is paracompact, since its attached remainder is compact. -/
theorem millerDiamondCompact_paracompactSpace (hdiam : OrdinalCombinatorics.Diamond) :
    ParacompactSpace (S2MillerRefinements.MillerDiamondCompact hdiam) :=
  millerAttach_paracompactSpace_of_compactSpace

/-- `MillerFranklinPower` is not paracompact: its closed remainder `ℕ → FranklinRajagopalan`
is sequentially compact (hence countably compact) and not compact, so not paracompact. -/
theorem millerFranklinPower_not_paracompactSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ParacompactSpace (S2MillerRefinements.MillerFranklinPower hCH) := by
  intro _
  let _ : ParacompactSpace (ℕ → FranklinRajagopalan) :=
    S2MillerRefinements.MillerAttach.isClosedEmbedding_rem.paracompactSpace
  let _ : SeqCompactSpace (ℕ → FranklinRajagopalan) := inferInstance
  let _ : CountablyCompactSpace (ℕ → FranklinRajagopalan) :=
    isCountablyCompact_univ_iff.mp isSeqCompact_univ.isCountablyCompact
  exact FranklinRajagopalanPower.not_compactSpace
    compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-! ### 12: `UltrafilterCap` (and the punctured-fan ultrafilter attachment) is not paracompact -/

/-- Every ultrafilter cap `UltrafilterCap K` fails paracompactness: choosing an infinite set
`B ⊆ ℕ` whose complement lies in `hyperfilter ℕ`, the open cover `{(natPt '' (B \ {b}))ᶜ | b ∈ B}`
has no locally finite open refinement because every pair of open neighbourhoods of points in `ℕ`
intersects. -/
theorem ultrafilterCap_not_paracompactSpace {D : Type} [TopologicalSpace D] {K : Set D} :
    ¬ParacompactSpace (UltrafilterCap K) := by
  intro _
  let E : Set ℕ := {n | Even n}
  have hEinf : E.Infinite := Set.infinite_of_injective_forall_mem
    (f := fun n : ℕ ↦ 2 * n) (fun m n h ↦ by dsimp at h; omega)
    (fun n ↦ ⟨n, by omega⟩)
  have hEcinf : Eᶜ.Infinite := Set.infinite_of_injective_forall_mem
    (f := fun n : ℕ ↦ 2 * n + 1) (fun m n h ↦ by dsimp at h; omega)
    (fun n h ↦ by rcases h with ⟨k, hk⟩; omega)
  obtain ⟨B, hBinf, hBc⟩ : ∃ B : Set ℕ, B.Infinite ∧ Bᶜ ∈ Filter.hyperfilter ℕ := by
    by_cases hE : E ∈ Filter.hyperfilter ℕ
    · exact ⟨Eᶜ, hEcinf, by simpa using hE⟩
    · exact ⟨E, hEinf, Ultrafilter.compl_mem_iff_notMem.mpr hE⟩
  let W : B → Set (UltrafilterCap K) := fun b ↦ (UltrafilterCap.natPt '' (B \ {b.val}))ᶜ
  have hWopen : ∀ b : B, IsOpen (W b) := fun b ↦ by
    apply UltrafilterCap.isOpen_of_large
    · rw [preimage_compl]
      have hemp : UltrafilterCap.basePt (K := K) ⁻¹'
          (UltrafilterCap.natPt '' (B \ {b.val})) = ∅ := by
        ext d
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
        intro _ _ h
        exact Sum.inl_ne_inr h
      rw [hemp, compl_empty]
      exact isOpen_univ
    · exact Filter.mem_of_superset hBc fun n hn ⟨m, hm, heq⟩ ↦ hn (Sum.inl.inj heq ▸ hm.1)
  have hWcov : ⋃ b : B, W b = univ := by
    obtain ⟨b₀, hb₀⟩ := hBinf.nonempty
    refine eq_univ_of_forall fun x ↦ ?_
    cases x with
    | inr d =>
      refine mem_iUnion.mpr ⟨⟨b₀, hb₀⟩, ?_⟩
      rintro ⟨n, _, h⟩
      exact Sum.inl_ne_inr h
    | inl n =>
      by_cases hn : n ∈ B
      · refine mem_iUnion.mpr ⟨⟨n, hn⟩, ?_⟩
        rintro ⟨m, ⟨_, hmn⟩, h⟩
        exact hmn (Sum.inl.inj h)
      · refine mem_iUnion.mpr ⟨⟨b₀, hb₀⟩, ?_⟩
        rintro ⟨m, ⟨hmB, _⟩, h⟩
        exact hn (Sum.inl.inj h ▸ hmB)
  obtain ⟨V, hVo, hVcov, hVlf, hVW⟩ := precise_refinement W hWopen hWcov
  have hmem (b : B) : UltrafilterCap.natPt b.val ∈ V b := by
    obtain ⟨b', hb'⟩ := mem_iUnion.mp (hVcov.symm ▸ mem_univ (UltrafilterCap.natPt b.val))
    have hbb' : b = b' := by
      by_contra hne
      exact hVW b' hb' ⟨b.val, ⟨b.property, fun h ↦ hne (Subtype.ext h)⟩, rfl⟩
    simpa [hbb'] using hb'
  obtain ⟨O, hOmem, hOfin⟩ := hVlf (UltrafilterCap.natPt 0)
  obtain ⟨O', hO'sub, hO'open, h0O'⟩ := mem_nhds_iff.mp hOmem
  have hall : {b : B | (V b ∩ O).Nonempty} = univ := eq_univ_of_forall fun b ↦ by
    obtain ⟨x, hxV, hxO'⟩ := UltrafilterCap.meets_of_attached (x := UltrafilterCap.natPt b.val)
      (y := UltrafilterCap.natPt 0) trivial trivial (hVo b) hO'open (hmem b) h0O'
    exact ⟨x, hxV, hO'sub hxO'⟩
  rw [hall] at hOfin
  exact hBinf (Set.finite_coe_iff.mp (Set.finite_univ_iff.mp hOfin))

/-- The ultrafilter attachment of the punctured Knaster–Kuratowski fan with a point is not
paracompact. -/
theorem ultrafilterAttachmentPuncturedFanPoint_not_paracompactSpace :
    ¬ParacompactSpace UltrafilterCap.fanPoint :=
  ultrafilterCap_not_paracompactSpace

end TopologyByExample.CompactParacompactProfiles

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompactParacompactTransfers
section _Consolidated_004

/-!
# Compactness, paracompactness, and perfect normality operator transfers

This file establishes compactness and paracompactness transfers for closed-point wedge sums,
indiscrete tail and loop blow-ups, pathless cones, uniform-height cones, products, and countable
powers, together with unconditional normality (for normal countably paracompact bases) and
perfect normality transfers for the uniform-height cone.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

universe u v

/-! ### Compactness and paracompactness along surjective inducing maps -/

namespace Topology.IsInducing

variable {X' : Type u} {X : Type v} [TopologicalSpace X'] [TopologicalSpace X] {f : X' → X}

/-- Along a surjective inducing map, the domain is compact if and only if the codomain is. -/
theorem compactSpace_iff_of_surjective (hf : IsInducing f) (hs : Surjective f) :
    CompactSpace X' ↔ CompactSpace X := by
  rw [← isCompact_univ_iff, ← isCompact_univ_iff, hf.isCompact_iff, image_univ_of_surjective hs]

/-- Along a surjective inducing map, the domain is paracompact if and only if the codomain is. -/
theorem paracompactSpace_iff_of_surjective (hf : IsInducing f) (hs : Surjective f) :
    ParacompactSpace X' ↔ ParacompactSpace X := by
  have ho := hf.isOpenMap_of_surjective hs
  rw [TopologyByExample.paracompactSpace_iff_sets, TopologyByExample.paracompactSpace_iff_sets]
  refine ⟨fun h U hUo hU ↦ ?_, fun h U' hU'o hU' ↦ ?_⟩
  · obtain ⟨V, hVo, hV, hVf, hVU⟩ := h (preimage f '' U)
      (forall_mem_image.2 fun u hu ↦ (hUo u hu).preimage hf.continuous)
      (by rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hU, preimage_univ])
    refine ⟨image f '' V, forall_mem_image.2 fun v hv ↦ ho _ (hVo v hv), ?_, ?_, ?_⟩
    · refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨x', rfl⟩ := hs x
      obtain ⟨v, hv, hx'⟩ := mem_sUnion.1 (hV ▸ mem_univ x' : x' ∈ ⋃₀ V)
      exact mem_sUnion.2 ⟨f '' v, mem_image_of_mem _ hv, mem_image_of_mem _ hx'⟩
    · refine TopologyByExample.locallyFinite_subtype_iff.2 fun x ↦ ?_
      obtain ⟨x', rfl⟩ := hs x
      obtain ⟨t, ht, htf⟩ := TopologyByExample.locallyFinite_subtype_iff.1 hVf x'
      obtain ⟨t', ht't, ht'o, hx't'⟩ := mem_nhds_iff.1 ht
      have hfin : {v ∈ V | (v ∩ t').Nonempty}.Finite :=
        htf.subset fun v hv ↦ ⟨hv.1, hv.2.mono (inter_subset_inter_right _ ht't)⟩
      refine ⟨f '' t', ho.image_mem_nhds (ht'o.mem_nhds hx't'), (hfin.image (image f)).subset ?_⟩
      rintro _ ⟨⟨v, hv, rfl⟩, _, ⟨a, ha, rfl⟩, b, hb, hab⟩
      exact ⟨v, ⟨hv, b, hf.mem_of_isOpen_of_eq (hVo v hv) hab.symm ha, hb⟩, rfl⟩
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
      exact ⟨u, hu, (image_mono hvu).trans (image_preimage_subset f u)⟩
  · obtain ⟨V, hVo, hV, hVf, hVU⟩ := h (image f '' U')
      (forall_mem_image.2 fun u hu ↦ ho _ (hU'o u hu)) (by
        refine eq_univ_of_forall fun x ↦ ?_
        obtain ⟨x', rfl⟩ := hs x
        obtain ⟨u, hu, hx'⟩ := mem_sUnion.1 (hU' ▸ mem_univ x' : x' ∈ ⋃₀ U')
        exact mem_sUnion.2 ⟨f '' u, mem_image_of_mem _ hu, mem_image_of_mem _ hx'⟩)
    refine ⟨preimage f '' V, forall_mem_image.2 fun v hv ↦ (hVo v hv).preimage hf.continuous,
      ?_, ?_, ?_⟩
    · rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hV, preimage_univ]
    · refine TopologyByExample.locallyFinite_subtype_iff.2 fun x' ↦ ?_
      obtain ⟨t, ht, htf⟩ := TopologyByExample.locallyFinite_subtype_iff.1 hVf (f x')
      refine ⟨f ⁻¹' t, hf.continuous.continuousAt.preimage_mem_nhds ht,
        (htf.image (preimage f)).subset ?_⟩
      rintro _ ⟨⟨v, hv, rfl⟩, z, hzv, hzt⟩
      exact ⟨v, ⟨hv, f z, hzv, hzt⟩, rfl⟩
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
      refine ⟨u, hu, fun a ha ↦ ?_⟩
      obtain ⟨b, hb, hab⟩ := hvu ha
      exact hf.mem_of_isOpen_of_eq (hU'o u hu) hab hb

end Topology.IsInducing

namespace TopologyByExample

/-! ### Wedge sum: compactness and paracompactness -/

namespace WedgeAt

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {x₀ : X} {y₀ : Y}

/-- A wedge sum `WedgeAt X Y x₀ y₀` is compact if and only if both summands are compact. -/
theorem compactSpace_iff :
    CompactSpace (WedgeAt X Y x₀ y₀) ↔ CompactSpace X ∧ CompactSpace Y := by
  constructor
  · intro _
    have hL : Surjective (retractLeft (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)) :=
      fun x ↦ ⟨inl x, retractLeft_inl x⟩
    have hR : Surjective (retractRight (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)) :=
      fun y ↦ ⟨inr y, retractRight_inr y⟩
    exact ⟨hL.compactSpace continuous_retractLeft, hR.compactSpace continuous_retractRight⟩
  · rintro ⟨_, _⟩
    rw [← isCompact_univ_iff, ← range_inl_union_range_inr (x₀ := x₀) (y₀ := y₀)]
    exact (isCompact_range continuous_inl).union (isCompact_range continuous_inr)

/-- A wedge sum at closed basepoints is paracompact if and only if both summands are
paracompact. -/
theorem paracompactSpace_iff (hx₀ : IsClosed ({x₀} : Set X)) (hy₀ : IsClosed ({y₀} : Set Y)) :
    ParacompactSpace (WedgeAt X Y x₀ y₀) ↔ ParacompactSpace X ∧ ParacompactSpace Y := by
  classical
  constructor
  · intro _
    exact ⟨(isClosedEmbedding_inl (x₀ := x₀) hy₀).paracompactSpace,
      (isClosedEmbedding_inr (y₀ := y₀) hx₀).paracompactSpace⟩
  · rintro ⟨hPX, hPY⟩
    refine paracompactSpace_iff_sets.2 fun U hUo hU ↦ ?_
    obtain ⟨VX, hVXo, hVXcov, hVXlf, hVXref⟩ := paracompactSpace_iff_sets.1 hPX
      (preimage (inl (x₀ := x₀) (y₀ := y₀)) '' U)
      (forall_mem_image.2 fun u hu ↦ (hUo u hu).preimage continuous_inl)
      (by rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hU, preimage_univ])
    obtain ⟨VY, hVYo, hVYcov, hVYlf, hVYref⟩ := paracompactSpace_iff_sets.1 hPY
      (preimage (inr (x₀ := x₀) (y₀ := y₀)) '' U)
      (forall_mem_image.2 fun u hu ↦ (hUo u hu).preimage continuous_inr)
      (by rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hU, preimage_univ])
    have hUX : ∀ v ∈ VX, ∃ u ∈ U, v ⊆ inl (x₀ := x₀) (y₀ := y₀) ⁻¹' u := fun v hv ↦ by
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVXref v hv
      exact ⟨u, hu, hvu⟩
    have hUY : ∀ v ∈ VY, ∃ u ∈ U, v ⊆ inr (x₀ := x₀) (y₀ := y₀) ⁻¹' u := fun v hv ↦ by
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVYref v hv
      exact ⟨u, hu, hvu⟩
    choose! uX huX hvX using hUX
    choose! uY huY hvY using hUY
    let FX : Set (Set X) := {v ∈ VX | x₀ ∈ v}
    let FY : Set (Set Y) := {v ∈ VY | y₀ ∈ v}
    have hFXfin : FX.Finite := by
      obtain ⟨t, ht, htf⟩ := locallyFinite_subtype_iff.1 hVXlf x₀
      exact htf.subset fun v ⟨hv, hv0⟩ ↦ ⟨hv, x₀, hv0, mem_of_mem_nhds ht⟩
    have hFYfin : FY.Finite := by
      obtain ⟨t, ht, htf⟩ := locallyFinite_subtype_iff.1 hVYlf y₀
      exact htf.subset fun v ⟨hv, hv0⟩ ↦ ⟨hv, y₀, hv0, mem_of_mem_nhds ht⟩
    let liftX (v : Set X) : Set (WedgeAt X Y x₀ y₀) :=
      inl '' v ∪ inr '' (inr ⁻¹' uX v)
    let liftY (v : Set Y) : Set (WedgeAt X Y x₀ y₀) :=
      inl '' (inl ⁻¹' uY v) ∪ inr '' v
    let W₁ : Set (Set (WedgeAt X Y x₀ y₀)) :=
      (fun v ↦ inl '' v) '' {v ∈ VX | x₀ ∉ v}
    let W₂ : Set (Set (WedgeAt X Y x₀ y₀)) := liftX '' FX
    let W₃ : Set (Set (WedgeAt X Y x₀ y₀)) :=
      (fun v ↦ inr '' v) '' {v ∈ VY | y₀ ∉ v}
    let W₄ : Set (Set (WedgeAt X Y x₀ y₀)) := liftY '' FY
    refine ⟨(W₁ ∪ W₂) ∪ (W₃ ∪ W₄), ?_, ?_, ?_, ?_⟩
    · rintro w ((⟨v, ⟨hv, hv0⟩, rfl⟩ | ⟨v, ⟨hv, hv0⟩, rfl⟩) |
        (⟨v, ⟨hv, hv0⟩, rfl⟩ | ⟨v, ⟨hv, hv0⟩, rfl⟩))
      · exact isOpen_image_inl_of_notMem (hVXo v hv) hv0
      · have hglue : (glue : WedgeAt X Y x₀ y₀) ∈ uX v := by
          simpa only [mem_preimage, inl_base] using hvX v hv hv0
        exact isOpen_union_image (hVXo v hv) ((hUo _ (huX v hv)).preimage continuous_inr) hv0
          (by simpa only [mem_preimage, inr_base] using hglue)
      · exact isOpen_image_inr_of_notMem (hVYo v hv) hv0
      · have hglue : (glue : WedgeAt X Y x₀ y₀) ∈ uY v := by
          simpa only [mem_preimage, inr_base] using hvY v hv hv0
        exact isOpen_union_image ((hUo _ (huY v hv)).preimage continuous_inl) (hVYo v hv)
          (by simpa only [mem_preimage, inl_base] using hglue) hv0
    · refine eq_univ_of_forall fun z ↦ ?_
      cases z with
      | glue =>
        obtain ⟨v, hv, hx0v⟩ := mem_sUnion.1 (hVXcov.symm ▸ mem_univ x₀ : x₀ ∈ ⋃₀ VX)
        exact mem_sUnion.2 ⟨liftX v, Or.inl (Or.inr ⟨v, ⟨hv, hx0v⟩, rfl⟩),
          Or.inl ⟨x₀, hx0v, inl_base⟩⟩
      | left x =>
        obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVXcov.symm ▸ mem_univ x.val : x.val ∈ ⋃₀ VX)
        by_cases hx0v : x₀ ∈ v
        · exact mem_sUnion.2 ⟨liftX v, Or.inl (Or.inr ⟨v, ⟨hv, hx0v⟩, rfl⟩),
            Or.inl ⟨x.val, hxv, inl_of_ne x.property⟩⟩
        · exact mem_sUnion.2 ⟨inl '' v, Or.inl (Or.inl ⟨v, ⟨hv, hx0v⟩, rfl⟩),
            ⟨x.val, hxv, inl_of_ne x.property⟩⟩
      | right y =>
        obtain ⟨v, hv, hyv⟩ := mem_sUnion.1 (hVYcov.symm ▸ mem_univ y.val : y.val ∈ ⋃₀ VY)
        by_cases hy0v : y₀ ∈ v
        · exact mem_sUnion.2 ⟨liftY v, Or.inr (Or.inr ⟨v, ⟨hv, hy0v⟩, rfl⟩),
            Or.inr ⟨y.val, hyv, inr_of_ne y.property⟩⟩
        · exact mem_sUnion.2 ⟨inr '' v, Or.inr (Or.inl ⟨v, ⟨hv, hy0v⟩, rfl⟩),
            ⟨y.val, hyv, inr_of_ne y.property⟩⟩
    · refine locallyFinite_subtype_iff.2 fun z ↦ ?_
      have hW₂fin : W₂.Finite := hFXfin.image liftX
      have hW₄fin : W₄.Finite := hFYfin.image liftY
      cases z with
      | glue =>
        obtain ⟨tX, htX, htfX⟩ := locallyFinite_subtype_iff.1 hVXlf x₀
        obtain ⟨tY, htY, htfY⟩ := locallyFinite_subtype_iff.1 hVYlf y₀
        obtain ⟨oX, hoXtX, hoXo, hx0oX⟩ := mem_nhds_iff.1 htX
        obtain ⟨oY, hoYtY, hoYo, hy0oY⟩ := mem_nhds_iff.1 htY
        let N : Set (WedgeAt X Y x₀ y₀) := inl '' oX ∪ inr '' oY
        have hNo : IsOpen N := isOpen_union_image hoXo hoYo hx0oX hy0oY
        have hglueN : (glue : WedgeAt X Y x₀ y₀) ∈ N := Or.inl ⟨x₀, hx0oX, inl_base⟩
        refine ⟨N, hNo.mem_nhds hglueN,
          (((htfX.image (image inl)).union hW₂fin).union
            ((htfY.image (image inr)).union hW₄fin)).subset ?_⟩
        rintro w ⟨(hw1 | hw2) | (hw3 | hw4), y, hyw, hyN⟩
        · obtain ⟨v, ⟨hv, hv0⟩, rfl⟩ := hw1
          obtain ⟨x, hxv, rfl⟩ := hyw
          refine Or.inl (Or.inl ⟨v, ⟨hv, x, hxv, ?_⟩, rfl⟩)
          rcases hyN with ⟨x', hx'o, hxx'⟩ | ⟨y', hy'o, hxy'⟩
          · exact hoXtX (inl_injective hxx' ▸ hx'o)
          · exact False.elim (hv0 ((inl_eq_inr_iff.mp hxy'.symm).1 ▸ hxv))
        · exact Or.inl (Or.inr hw2)
        · obtain ⟨v, ⟨hv, hv0⟩, rfl⟩ := hw3
          obtain ⟨y', hy'v, rfl⟩ := hyw
          refine Or.inr (Or.inl ⟨v, ⟨hv, y', hy'v, ?_⟩, rfl⟩)
          rcases hyN with ⟨x', hx'o, hxy'⟩ | ⟨y'', hy''o, hyy''⟩
          · exact False.elim (hv0 ((inl_eq_inr_iff.mp hxy').2 ▸ hy'v))
          · exact hoYtY (inr_injective hyy'' ▸ hy''o)
        · exact Or.inr (Or.inr hw4)
      | left x =>
        obtain ⟨tX, htX, htfX⟩ := locallyFinite_subtype_iff.1 hVXlf x.val
        obtain ⟨oX, hoXtX, hoXo, hxoX⟩ := mem_nhds_iff.1 htX
        let oX' : Set X := oX ∩ {x₀}ᶜ
        have hoX'o : IsOpen oX' := hoXo.inter hx₀.isOpen_compl
        have hxoX' : x.val ∈ oX' := ⟨hxoX, x.property⟩
        have hx0not : x₀ ∉ oX' := fun h ↦ h.2 rfl
        let N : Set (WedgeAt X Y x₀ y₀) := inl '' oX'
        have hNo : IsOpen N := isOpen_image_inl_of_notMem hoX'o hx0not
        have hxN : left x ∈ N := ⟨x.val, hxoX', inl_of_ne x.property⟩
        refine ⟨N, hNo.mem_nhds hxN,
          (((htfX.image (image inl)).union hW₂fin).union hW₄fin).subset ?_⟩
        rintro w ⟨(hw1 | hw2) | (hw3 | hw4), y, hyw, hyN⟩
        · obtain ⟨v, ⟨hv, hv0⟩, rfl⟩ := hw1
          obtain ⟨a, hav, rfl⟩ := hyw
          obtain ⟨b, hbo, hba⟩ := hyN
          have hab : a = b := inl_injective hba.symm
          exact Or.inl (Or.inl ⟨v, ⟨hv, a, hav, hoXtX (hab ▸ hbo.1)⟩, rfl⟩)
        · exact Or.inl (Or.inr hw2)
        · obtain ⟨v, ⟨_, hv0⟩, rfl⟩ := hw3
          obtain ⟨a, hav, rfl⟩ := hyw
          obtain ⟨b, hbo, hba⟩ := hyN
          exact False.elim (hbo.2 (inl_eq_inr_iff.mp hba).1)
        · exact Or.inr hw4
      | right y =>
        obtain ⟨tY, htY, htfY⟩ := locallyFinite_subtype_iff.1 hVYlf y.val
        obtain ⟨oY, hoYtY, hoYo, hyoY⟩ := mem_nhds_iff.1 htY
        let oY' : Set Y := oY ∩ {y₀}ᶜ
        have hoY'o : IsOpen oY' := hoYo.inter hy₀.isOpen_compl
        have hyoY' : y.val ∈ oY' := ⟨hyoY, y.property⟩
        have hy0not : y₀ ∉ oY' := fun h ↦ h.2 rfl
        let N : Set (WedgeAt X Y x₀ y₀) := inr '' oY'
        have hNo : IsOpen N := isOpen_image_inr_of_notMem hoY'o hy0not
        have hyN : right y ∈ N := ⟨y.val, hyoY', inr_of_ne y.property⟩
        refine ⟨N, hNo.mem_nhds hyN,
          (((htfY.image (image inr)).union hW₂fin).union hW₄fin).subset ?_⟩
        rintro w ⟨(hw1 | hw2) | (hw3 | hw4), z', hz'w, hz'N⟩
        · obtain ⟨v, ⟨_, hv0⟩, rfl⟩ := hw1
          obtain ⟨a, hav, rfl⟩ := hz'w
          obtain ⟨b, hbo, hba⟩ := hz'N
          exact False.elim (hbo.2 (inl_eq_inr_iff.mp hba.symm).2)
        · exact Or.inl (Or.inr hw2)
        · obtain ⟨v, ⟨hv, hv0⟩, rfl⟩ := hw3
          obtain ⟨a, hav, rfl⟩ := hz'w
          obtain ⟨b, hbo, hba⟩ := hz'N
          have hab : a = b := inr_injective hba.symm
          exact Or.inl (Or.inl ⟨v, ⟨hv, a, hav, hoYtY (hab ▸ hbo.1)⟩, rfl⟩)
        · exact Or.inr hw4
    · rintro w ((⟨v, ⟨hv, _⟩, rfl⟩ | ⟨v, ⟨hv, _⟩, rfl⟩) |
        (⟨v, ⟨hv, _⟩, rfl⟩ | ⟨v, ⟨hv, _⟩, rfl⟩))
      · exact ⟨uX v, huX v hv, image_subset_iff.2 (hvX v hv)⟩
      · exact ⟨uX v, huX v hv, union_subset (image_subset_iff.2 (hvX v hv))
          (image_preimage_subset _ _)⟩
      · exact ⟨uY v, huY v hv, image_subset_iff.2 (hvY v hv)⟩
      · exact ⟨uY v, huY v hv, union_subset (image_preimage_subset _ _)
          (image_subset_iff.2 (hvY v hv))⟩

end WedgeAt

namespace ClosedPointWedge

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
variable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- A closed-point wedge sum is compact if and only if both summands are compact. -/
theorem compactSpace_iff :
    CompactSpace (ClosedPointWedge X Y) ↔ CompactSpace X ∧ CompactSpace Y :=
  (Homeomorph.compactSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans WedgeAt.compactSpace_iff

/-- A closed-point wedge sum is paracompact if and only if both summands are paracompact. -/
theorem paracompactSpace_iff :
    ParacompactSpace (ClosedPointWedge X Y) ↔ ParacompactSpace X ∧ ParacompactSpace Y :=
  (Homeomorph.paracompactSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.paracompactSpace_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

end ClosedPointWedge

/-! ### Single-point blow-up, tail blow-up, and loop blow-up -/

namespace PointBlowUp

variable {X : Type u} [TopologicalSpace X] {p : X}

/-- Compactness is preserved and reflected by `PointBlowUp`. -/
theorem compactSpace_iff : CompactSpace (PointBlowUp X p) ↔ CompactSpace X :=
  isInducing_retract.compactSpace_iff_of_surjective retract_surjective

/-- Paracompactness is preserved and reflected by `PointBlowUp`. -/
theorem paracompactSpace_iff : ParacompactSpace (PointBlowUp X p) ↔ ParacompactSpace X :=
  isInducing_retract.paracompactSpace_iff_of_surjective retract_surjective

end PointBlowUp

namespace IndiscreteTailBlowUp

variable {X : Type u} [TopologicalSpace X] [hX : HasClosedPoint X]

/-- Compactness is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem compactSpace_iff : CompactSpace (IndiscreteTailBlowUp X) ↔ CompactSpace X := by
  rw [Homeomorph.compactSpace_iff (equivBlowUp (X := X)), PointBlowUp.compactSpace_iff,
    WedgeAt.compactSpace_iff]
  exact and_iff_left inferInstance

/-- Paracompactness is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem paracompactSpace_iff : ParacompactSpace (IndiscreteTailBlowUp X) ↔ ParacompactSpace X := by
  rw [Homeomorph.paracompactSpace_iff (equivBlowUp (X := X)), PointBlowUp.paracompactSpace_iff,
    WedgeAt.paracompactSpace_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

end IndiscreteTailBlowUp

namespace IndiscreteLoopBlowUp

variable {X : Type u} [TopologicalSpace X] [hX : HasClosedPoint X]

/-- Compactness is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem compactSpace_iff : CompactSpace (IndiscreteLoopBlowUp X) ↔ CompactSpace X := by
  rw [Homeomorph.compactSpace_iff (equivBlowUp (X := X)), PointBlowUp.compactSpace_iff,
    WedgeAt.compactSpace_iff]
  exact and_iff_left inferInstance

/-- Paracompactness is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem paracompactSpace_iff : ParacompactSpace (IndiscreteLoopBlowUp X) ↔ ParacompactSpace X := by
  rw [Homeomorph.paracompactSpace_iff (equivBlowUp (X := X)), PointBlowUp.paracompactSpace_iff,
    WedgeAt.paracompactSpace_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

end IndiscreteLoopBlowUp

/-! ### Pathless cone: compactness and paracompactness -/

namespace PathlessCone

variable {X : Type u} [TopologicalSpace X]

/-- Embed a closed positive-height slab `X × [δ, ⊤]` into `PathlessCone X`. -/
private def slabMap' (δ : LexicographicHilbertCube) (hδ : ⊥ < δ)
    (p : X × Ici δ) : PathlessCone X :=
  of (p.1, ⟨p.2.val, lt_of_lt_of_le hδ p.2.property⟩)

private theorem isEmbedding_slabMap' (δ : LexicographicHilbertCube) (hδ : ⊥ < δ) :
    IsEmbedding (slabMap' (X := X) δ hδ) := by
  have hsub : Ici δ ⊆ Ioi (⊥ : LexicographicHilbertCube) := fun _ ht ↦ lt_of_lt_of_le hδ ht
  exact isOpenEmbedding_of.isEmbedding.comp
    (IsEmbedding.id.prodMap (IsEmbedding.inclusion hsub))

omit [TopologicalSpace X] in
private theorem range_slabMap' (δ : LexicographicHilbertCube) (hδ : ⊥ < δ) :
    range (slabMap' (X := X) δ hδ) = {z | δ ≤ height z} := by
  ext z
  constructor
  · rintro ⟨p, rfl⟩; exact p.2.property
  · intro hz
    cases z with
    | none => exact False.elim (hδ.not_ge hz)
    | some p => exact ⟨(p.1, ⟨p.2.val, hz⟩), rfl⟩

/-- The uniform cone with lexicographic height is compact if and only if its base is compact. -/
theorem compactSpace_iff : CompactSpace (PathlessCone X) ↔ CompactSpace X := by
  classical
  constructor
  · intro _
    exact isClosedEmbedding_base.compactSpace
  · intro _
    refine ⟨isCompact_of_finite_subcover fun {ι} U hUo hU ↦ ?_⟩
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hU (mem_univ (apex : PathlessCone X)))
    obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset ((hUo i₀).mem_nhds hi₀)
    have hIci : CompactSpace (Ici ε) :=
      isCompact_iff_compactSpace.mp isClosed_Ici.isCompact
    have hScomp : IsCompact {z : PathlessCone X | ε ≤ height z} := by
      rw [← range_slabMap' ε hε]
      exact isCompact_range (isEmbedding_slabMap' ε hε).continuous
    obtain ⟨t, ht⟩ := hScomp.elim_finite_subcover U hUo fun z _ ↦ hU (mem_univ z)
    refine ⟨insert i₀ t, fun z _ ↦ ?_⟩
    by_cases hz : height z < ε
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hstrip hz⟩
    · obtain ⟨i, hit, hzi⟩ := mem_iUnion₂.1 (ht (not_lt.mp hz))
      exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hit, hzi⟩

/-- The uniform cone with lexicographic height is paracompact if and only if its base is
paracompact. -/
theorem paracompactSpace_iff : ParacompactSpace (PathlessCone X) ↔ ParacompactSpace X := by
  constructor
  · intro _
    exact isClosedEmbedding_base.paracompactSpace
  · intro _
    refine paracompactSpace_iff_sets.2 fun U hUo hU ↦ ?_
    obtain ⟨u₀, hu₀, hapex⟩ := mem_sUnion.1 (hU.symm ▸ mem_univ (apex : PathlessCone X))
    obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset ((hUo u₀ hu₀).mem_nhds hapex)
    obtain ⟨δ, hδ0, hδε⟩ := exists_between hε
    let S : Set (PathlessCone X) := {z | δ ≤ height z}
    let O : Set (PathlessCone X) := {z | δ < height z}
    have hOo : IsOpen O := isOpen_lt continuous_const continuous_height
    have hOS : O ⊆ S := fun _ (h : δ < _) ↦ le_of_lt h
    have hIci : CompactSpace (Ici δ) :=
      isCompact_iff_compactSpace.mp isClosed_Ici.isCompact
    have hPprod : ParacompactSpace (X × Ici δ) := inferInstance
    have hPS : ParacompactSpace S := by
      have he : X × Ici δ ≃ₜ S :=
        (isEmbedding_slabMap' (X := X) δ hδ0).toHomeomorph.trans
          (Homeomorph.setCongr (range_slabMap' (X := X) δ hδ0))
      exact (Homeomorph.paracompactSpace_iff he).1 hPprod
    obtain ⟨VS, hVSo, hVScov, hVSlf, hVSref⟩ := paracompactSpace_iff_sets.1 hPS
      (preimage (Subtype.val : S → PathlessCone X) '' U)
      (forall_mem_image.2 fun u hu ↦ (hUo u hu).preimage continuous_subtypeVal)
      (by rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hU, preimage_univ])
    let φ (v : Set S) : Set (PathlessCone X) := Subtype.val '' v ∩ O
    let strip : Set (PathlessCone X) := {z | height z < ε}
    refine ⟨insert strip (φ '' VS), ?_, ?_, ?_, ?_⟩
    · rintro w (rfl | ⟨v, hv, rfl⟩)
      · exact isOpen_lt continuous_height continuous_const
      · obtain ⟨W, hWo, hWv⟩ := isOpen_induced_iff.1 (hVSo v hv)
        have heq : φ v = W ∩ O := by
          ext z
          constructor
          · rintro ⟨⟨s, hsv, rfl⟩, hzO⟩
            rw [← hWv] at hsv
            exact ⟨hsv, hzO⟩
          · rintro ⟨hzW, hzO⟩
            refine ⟨⟨⟨z, hOS hzO⟩, ?_, rfl⟩, hzO⟩
            rw [← hWv]
            exact hzW
        rw [heq]
        exact hWo.inter hOo
    · refine eq_univ_of_forall fun z ↦ ?_
      by_cases hz : height z < ε
      · exact mem_sUnion.2 ⟨strip, mem_insert _ _, hz⟩
      · have hzO : z ∈ O := lt_of_lt_of_le hδε (not_lt.mp hz)
        obtain ⟨v, hv, hzv⟩ := mem_sUnion.1
          (hVScov.symm ▸ mem_univ (⟨z, hOS hzO⟩ : S) : (⟨z, hOS hzO⟩ : S) ∈ ⋃₀ VS)
        exact mem_sUnion.2 ⟨φ v, mem_insert_of_mem _ (mem_image_of_mem _ hv),
          ⟨⟨z, hOS hzO⟩, hzv, rfl⟩, hzO⟩
    · refine locallyFinite_subtype_iff.2 fun z ↦ ?_
      by_cases hz : height z < δ
      · refine ⟨{w | height w < δ}, (isOpen_lt continuous_height continuous_const).mem_nhds hz,
          (finite_singleton strip).subset ?_⟩
        rintro w ⟨rfl | ⟨v, _, rfl⟩, y, hyw, hyt⟩
        · exact mem_singleton _
        · exact False.elim (lt_asymm (show height y < δ from hyt) (show δ < height y from hyw.2))
      · have hzS : z ∈ S := not_lt.mp hz
        obtain ⟨tS, htS, htf⟩ := locallyFinite_subtype_iff.1 hVSlf ⟨z, hzS⟩
        obtain ⟨t, ht, htSub⟩ := mem_nhds_induced Subtype.val ⟨z, hzS⟩ tS |>.1 htS
        refine ⟨t, ht, ((htf.image φ).insert strip).subset ?_⟩
        rintro w ⟨rfl | ⟨v, hv, rfl⟩, y, hyw, hyt⟩
        · exact mem_insert _ _
        · refine mem_insert_of_mem _ ⟨v, ⟨hv, ⟨y, hOS hyw.2⟩, ?_, htSub hyt⟩, rfl⟩
          obtain ⟨s, hsv, hsy⟩ := hyw.1
          rwa [show (⟨y, hOS hyw.2⟩ : S) = s from Subtype.ext hsy.symm]
    · rintro w (rfl | ⟨v, hv, rfl⟩)
      · exact ⟨u₀, hu₀, hstrip⟩
      · obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVSref v hv
        exact ⟨u, hu, inter_subset_left.trans (image_subset_iff.2 hvu)⟩

end PathlessCone

/-! ### Uniform-height cone: compactness, paracompactness, normality, and perfect normality -/

namespace UniformCone

variable {X : Type u} [TopologicalSpace X]

/-- The uniform-height cone is compact if and only if its base is compact. -/
theorem compactSpace_iff : CompactSpace (UniformCone X) ↔ CompactSpace X := by
  classical
  constructor
  · intro _
    exact isClosedEmbedding_base.compactSpace
  · intro _
    refine ⟨isCompact_of_finite_subcover fun {ι} U hUo hU ↦ ?_⟩
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hU (mem_univ (apex : UniformCone X)))
    obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset ((hUo i₀).mem_nhds hi₀)
    have hIcc : CompactSpace (Icc ε 1) :=
      isCompact_iff_compactSpace.mp isCompact_Icc
    have hScomp : IsCompact {z : UniformCone X | ε ≤ height z} := by
      rw [← range_slabMap ε hε]
      exact isCompact_range (isEmbedding_slabMap ε hε).continuous
    obtain ⟨t, ht⟩ := hScomp.elim_finite_subcover U hUo fun z _ ↦ hU (mem_univ z)
    refine ⟨insert i₀ t, fun z _ ↦ ?_⟩
    by_cases hz : height z < ε
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hstrip hz⟩
    · obtain ⟨i, hit, hzi⟩ := mem_iUnion₂.1 (ht (not_lt.mp hz))
      exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hit, hzi⟩

/-- The uniform-height cone is paracompact if and only if its base is paracompact. -/
theorem paracompactSpace_iff : ParacompactSpace (UniformCone X) ↔ ParacompactSpace X := by
  constructor
  · intro _
    exact isClosedEmbedding_base.paracompactSpace
  · intro _
    refine paracompactSpace_iff_sets.2 fun U hUo hU ↦ ?_
    obtain ⟨u₀, hu₀, hapex⟩ := mem_sUnion.1 (hU.symm ▸ mem_univ (apex : UniformCone X))
    obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset ((hUo u₀ hu₀).mem_nhds hapex)
    let δ : ℝ := ε / 2
    have hδ0 : 0 < δ := half_pos hε
    have hδε : δ < ε := half_lt_self hε
    let S : Set (UniformCone X) := {z | δ ≤ height z}
    let O : Set (UniformCone X) := {z | δ < height z}
    have hOo : IsOpen O := isOpen_lt continuous_const continuous_height
    have hOS : O ⊆ S := fun _ (h : δ < _) ↦ le_of_lt h
    have hIcc : CompactSpace (Icc δ 1) :=
      isCompact_iff_compactSpace.mp isCompact_Icc
    have hPprod : ParacompactSpace (X × Icc δ 1) := inferInstance
    have hPS : ParacompactSpace S := by
      have he : X × Icc δ 1 ≃ₜ S :=
        (isEmbedding_slabMap (X := X) δ hδ0).toHomeomorph.trans
          (Homeomorph.setCongr (range_slabMap (X := X) δ hδ0))
      exact (Homeomorph.paracompactSpace_iff he).1 hPprod
    obtain ⟨VS, hVSo, hVScov, hVSlf, hVSref⟩ := paracompactSpace_iff_sets.1 hPS
      (preimage (Subtype.val : S → UniformCone X) '' U)
      (forall_mem_image.2 fun u hu ↦ (hUo u hu).preimage continuous_subtypeVal)
      (by rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hU, preimage_univ])
    let φ (v : Set S) : Set (UniformCone X) := Subtype.val '' v ∩ O
    let strip : Set (UniformCone X) := {z | height z < ε}
    refine ⟨insert strip (φ '' VS), ?_, ?_, ?_, ?_⟩
    · rintro w (rfl | ⟨v, hv, rfl⟩)
      · exact isOpen_lt continuous_height continuous_const
      · obtain ⟨W, hWo, hWv⟩ := isOpen_induced_iff.1 (hVSo v hv)
        have heq : φ v = W ∩ O := by
          ext z
          constructor
          · rintro ⟨⟨s, hsv, rfl⟩, hzO⟩
            rw [← hWv] at hsv
            exact ⟨hsv, hzO⟩
          · rintro ⟨hzW, hzO⟩
            refine ⟨⟨⟨z, hOS hzO⟩, ?_, rfl⟩, hzO⟩
            rw [← hWv]
            exact hzW
        rw [heq]
        exact hWo.inter hOo
    · refine eq_univ_of_forall fun z ↦ ?_
      by_cases hz : height z < ε
      · exact mem_sUnion.2 ⟨strip, mem_insert _ _, hz⟩
      · have hzO : z ∈ O := lt_of_lt_of_le hδε (not_lt.mp hz)
        obtain ⟨v, hv, hzv⟩ := mem_sUnion.1
          (hVScov.symm ▸ mem_univ (⟨z, hOS hzO⟩ : S) : (⟨z, hOS hzO⟩ : S) ∈ ⋃₀ VS)
        exact mem_sUnion.2 ⟨φ v, mem_insert_of_mem _ (mem_image_of_mem _ hv),
          ⟨⟨z, hOS hzO⟩, hzv, rfl⟩, hzO⟩
    · refine locallyFinite_subtype_iff.2 fun z ↦ ?_
      by_cases hz : height z < δ
      · refine ⟨{w | height w < δ}, (isOpen_lt continuous_height continuous_const).mem_nhds hz,
          (finite_singleton strip).subset ?_⟩
        rintro w ⟨rfl | ⟨v, _, rfl⟩, y, hyw, hyt⟩
        · exact mem_singleton _
        · exact False.elim (lt_asymm (show height y < δ from hyt) (show δ < height y from hyw.2))
      · have hzS : z ∈ S := not_lt.mp hz
        obtain ⟨tS, htS, htf⟩ := locallyFinite_subtype_iff.1 hVSlf ⟨z, hzS⟩
        obtain ⟨t, ht, htSub⟩ := mem_nhds_induced Subtype.val ⟨z, hzS⟩ tS |>.1 htS
        refine ⟨t, ht, ((htf.image φ).insert strip).subset ?_⟩
        rintro w ⟨rfl | ⟨v, hv, rfl⟩, y, hyw, hyt⟩
        · exact mem_insert _ _
        · refine mem_insert_of_mem _ ⟨v, ⟨hv, ⟨y, hOS hyw.2⟩, ?_, htSub hyt⟩, rfl⟩
          obtain ⟨s, hsv, hsy⟩ := hyw.1
          rwa [show (⟨y, hOS hyw.2⟩ : S) = s from Subtype.ext hsy.symm]
    · rintro w (rfl | ⟨v, hv, rfl⟩)
      · exact ⟨u₀, hu₀, hstrip⟩
      · obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVSref v hv
        exact ⟨u, hu, inter_subset_left.trans (image_subset_iff.2 hvu)⟩

/-- Helper: separating two disjoint closed sets in `UniformCone X` when `apex ∉ B` and every
closed positive-height slab `X × [δ, 1]` is normal. -/
private theorem separate_of_apex_notMem_right
    [NormalSpace X] [CountablyParacompactSpace X]
    {A B : Set (UniformCone X)} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : Disjoint A B) (hBapex : apex ∉ B) :
    ∃ U V : Set (UniformCone X), IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V := by
  obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset (hB.isOpen_compl.mem_nhds hBapex)
  let δ : ℝ := ε / 2
  have hδ0 : 0 < δ := half_pos hε
  have hδε : δ < ε := half_lt_self hε
  let S : Set (UniformCone X) := {z | δ ≤ height z}
  let O : Set (UniformCone X) := {z | δ < height z}
  have hOo : IsOpen O := isOpen_lt continuous_const continuous_height
  have hOS : O ⊆ S := fun _ (h : δ < _) ↦ le_of_lt h
  have hIcc : CompactSpace (Icc δ 1) := isCompact_iff_compactSpace.mp isCompact_Icc
  have hNprod : NormalSpace (X × Icc δ 1) :=
    normalSpace_prod_of_countablyParacompactSpace
  have hNS : NormalSpace S := by
    have he : X × Icc δ 1 ≃ₜ S :=
      (isEmbedding_slabMap (X := X) δ hδ0).toHomeomorph.trans
        (Homeomorph.setCongr (range_slabMap (X := X) δ hδ0))
    exact (Homeomorph.normalSpace_iff he).1 hNprod
  have hAS : IsClosed ((Subtype.val : S → UniformCone X) ⁻¹' A) :=
    hA.preimage continuous_subtypeVal
  have hBS : IsClosed ((Subtype.val : S → UniformCone X) ⁻¹' B) :=
    hB.preimage continuous_subtypeVal
  have hdisS : Disjoint ((Subtype.val : S → UniformCone X) ⁻¹' A)
      ((Subtype.val : S → UniformCone X) ⁻¹' B) := hAB.preimage Subtype.val
  obtain ⟨US, VS, hUSo, hVSo, hAUS, hBVS, hUVS⟩ := normal_separation hAS hBS hdisS
  obtain ⟨WU, hWUo, hWUS⟩ := isOpen_induced_iff.1 hUSo
  obtain ⟨WV, hWVo, hWVS⟩ := isOpen_induced_iff.1 hVSo
  refine ⟨{z | height z < δ} ∪ WU, WV ∩ O,
    (isOpen_lt continuous_height continuous_const).union hWUo, hWVo.inter hOo, ?_, ?_, ?_⟩
  · intro z hzA
    by_cases hz : height z < δ
    · exact Or.inl hz
    · have hzS : z ∈ S := not_lt.mp hz
      have : (⟨z, hzS⟩ : S) ∈ US := hAUS hzA
      rw [← hWUS] at this
      exact Or.inr this
  · intro z hzB
    have hze : ε ≤ height z := not_lt.mp fun h ↦ hstrip h hzB
    have hzO : z ∈ O := lt_of_lt_of_le hδε hze
    have : (⟨z, hOS hzO⟩ : S) ∈ VS := hBVS hzB
    rw [← hWVS] at this
    exact ⟨this, hzO⟩
  · rw [disjoint_left]
    rintro z (hzlt | hzWU) ⟨hzWV, hzO⟩
    · exact lt_asymm (show height z < δ from hzlt) (show δ < height z from hzO)
    · have hzS : z ∈ S := hOS hzO
      have h1 : (⟨z, hzS⟩ : S) ∈ US := by rwa [← hWUS]
      have h2 : (⟨z, hzS⟩ : S) ∈ VS := by rwa [← hWVS]
      exact disjoint_left.1 hUVS h1 h2

/-- If `X` is normal and countably paracompact, then `UniformCone X` is normal. -/
theorem normalSpace_of_countablyParacompactSpace
    [NormalSpace X] [CountablyParacompactSpace X] : NormalSpace (UniformCone X) := by
  refine ⟨fun A B hA hB hAB ↦ ?_⟩
  by_cases hBapex : apex ∈ B
  · have hAapex : apex ∉ A := fun h ↦ disjoint_left.1 hAB h hBapex
    obtain ⟨U, V, hU, hV, hBU, hAV, hUV⟩ :=
      separate_of_apex_notMem_right hB hA hAB.symm hAapex
    exact ⟨V, U, hV, hU, hAV, hBU, hUV.symm⟩
  · exact separate_of_apex_notMem_right hA hB hAB hBapex

/-- The uniform-height cone is perfectly normal if and only if its base is perfectly normal. -/
theorem perfectlyNormalSpace_iff :
    PerfectlyNormalSpace (UniformCone X) ↔ PerfectlyNormalSpace X := by
  refine ⟨fun _ ↦ perfectlyNormalSpace_of, fun hPN ↦ ?_⟩
  have : NormalSpace (UniformCone X) := normalSpace_of_countablyParacompactSpace
  refine ⟨fun F hF ↦ ?_⟩
  have hF0 : IsGδ ((of : X × ConeHeight → UniformCone X) ⁻¹' F) :=
    isGδ_closed_prod_of_secondCountable_right
      (fun K hK ↦ hK.isGδ) (fun K hK ↦ hK.isGδ) (hF.preimage continuous_of)
  obtain ⟨U, hUo, hUeq⟩ := hF0.eq_iInter_nat
  by_cases hapex : apex ∈ F
  · let V (n : ℕ) : Set (X × ConeHeight) := ⋂ k ≤ n, U k
    have hVo (n : ℕ) : IsOpen (V n) :=
      (finite_le_nat n).isOpen_biInter fun k _ ↦ hUo k
    let G (n : ℕ) : Set (UniformCone X) :=
      of '' V n ∪ {z | height z < 1 / ((n : ℝ) + 1)}
    have hGo (n : ℕ) : IsOpen (G n) :=
      (isOpen_image_of (hVo n)).union (isOpen_lt continuous_height continuous_const)
    have hFeq : F = ⋂ n : ℕ, G n := by
      ext z
      constructor
      · intro hzF
        refine mem_iInter.2 fun n ↦ ?_
        cases z with
        | none =>
          refine Or.inr ?_
          change (0 : ℝ) < 1 / ((n : ℝ) + 1)
          positivity
        | some p =>
          refine Or.inl ⟨p, mem_iInter₂.2 fun k _ ↦ ?_, rfl⟩
          have hp : p ∈ ⋂ m, U m := hUeq ▸ hzF
          exact mem_iInter.1 hp k
      · intro hzG
        cases z with
        | none => exact hapex
        | some p =>
          have hp : p ∈ ⋂ m, U m := by
            refine mem_iInter.2 fun m ↦ ?_
            obtain ⟨N, hN⟩ := exists_nat_one_div_lt p.2.property.1
            let n : ℕ := max m N
            have hle1 : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by
              have hNle : (N : ℝ) + 1 ≤ (n : ℝ) + 1 := by
                exact_mod_cast Nat.succ_le_succ (le_max_right m N)
              exact one_div_le_one_div_of_le (by positivity) hNle
            have hnotlt : ¬(p.2.val < 1 / ((n : ℝ) + 1)) := not_lt.2 (hle1.trans hN.le)
            rcases mem_iInter.1 hzG n with ⟨q, hq, hqp⟩ | hlt
            · rw [of_injective hqp] at hq
              exact mem_iInter₂.1 hq m (le_max_left m N)
            · exact False.elim (hnotlt hlt)
          rw [← hUeq] at hp
          exact hp
    rw [hFeq]
    exact .iInter fun n ↦ (hGo n).isGδ
  · have hFeq : F = ⋂ n : ℕ, of '' U n := by
      ext z
      constructor
      · intro hzF
        cases z with
        | none => exact False.elim (hapex hzF)
        | some p =>
          have hp : p ∈ ⋂ n, U n := hUeq ▸ hzF
          exact mem_iInter.2 fun n ↦ ⟨p, mem_iInter.1 hp n, rfl⟩
      · intro hzU
        cases z with
        | none =>
          obtain ⟨p, _, hp⟩ := mem_iInter.1 hzU 0
          exact False.elim (of_ne_apex p hp)
        | some p =>
          have hp : p ∈ ⋂ n, U n := mem_iInter.2 fun n ↦ by
            obtain ⟨q, hq, hqp⟩ := mem_iInter.1 hzU n
            exact of_injective hqp ▸ hq
          rw [← hUeq] at hp
          exact hp
    rw [hFeq]
    exact .iInter fun n ↦ (isOpen_image_of (hUo n)).isGδ

end UniformCone

/-! ### Products and countable powers: paracompactness transfers -/

section ProductParacompact

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- A product of a compact space and a paracompact space is paracompact. -/
theorem paracompactSpace_prod_of_compactSpace_left [CompactSpace X] [ParacompactSpace Y] :
    ParacompactSpace (X × Y) :=
  (Homeomorph.paracompactSpace_iff (Homeomorph.prodComm X Y)).2 inferInstance

/-- If `X × Y` is paracompact and `Y` has a closed point, then `X` is paracompact. -/
theorem paracompactSpace_of_prod_left [hY : HasClosedPoint Y] [ParacompactSpace (X × Y)] :
    ParacompactSpace X := by
  obtain ⟨y₀, hy₀⟩ := hY.exists_isClosed
  have hce : IsClosedEmbedding (fun x : X ↦ (x, y₀)) := by
    refine ⟨isEmbedding_prodMkLeft y₀, ?_⟩
    have hr : range (fun x : X ↦ (x, y₀)) = Prod.snd ⁻¹' {y₀} := by
      ext ⟨x, y⟩
      simp [eq_comm]
    rw [hr]
    exact hy₀.preimage continuous_snd
  exact hce.paracompactSpace

/-- If `X × Y` is paracompact and `X` has a closed point, then `Y` is paracompact. -/
theorem paracompactSpace_of_prod_right [hX : HasClosedPoint X] [ParacompactSpace (X × Y)] :
    ParacompactSpace Y := by
  obtain ⟨x₀, hx₀⟩ := hX.exists_isClosed
  have hce : IsClosedEmbedding (Prod.mk x₀ : Y → X × Y) := by
    refine ⟨isEmbedding_prodMkRight x₀, ?_⟩
    have hr : range (Prod.mk x₀ : Y → X × Y) = Prod.fst ⁻¹' {x₀} := by
      ext ⟨x, y⟩
      simp [eq_comm]
    rw [hr]
    exact hx₀.preimage continuous_fst
  exact hce.paracompactSpace

/-- If `Y` is indiscrete and nonempty, `X × Y` is paracompact if and only if `X` is. -/
theorem paracompactSpace_prod_iff_of_indiscreteTopology [IndiscreteTopology Y] [Nonempty Y] :
    ParacompactSpace (X × Y) ↔ ParacompactSpace X :=
  isInducing_fst_of_indiscreteTopology.paracompactSpace_iff_of_surjective Prod.fst_surjective

/-- If `X` is indiscrete and nonempty, `X × Y` is paracompact if and only if `Y` is. -/
theorem paracompactSpace_prod_iff_of_indiscreteTopology_left [IndiscreteTopology X] [Nonempty X] :
    ParacompactSpace (X × Y) ↔ ParacompactSpace Y :=
  (Homeomorph.paracompactSpace_iff (Homeomorph.prodComm X Y)).trans
    paracompactSpace_prod_iff_of_indiscreteTopology

/-- If the countable power `ℕ → X` is paracompact and `X` has a closed point, then `X` is
paracompact. -/
theorem paracompactSpace_of_paracompactSpace_pi_nat [hX : HasClosedPoint X]
    [ParacompactSpace (ℕ → X)] : ParacompactSpace X := by
  obtain ⟨x₀, hx₀⟩ := hX.exists_isClosed
  let f : X → (ℕ → X) := fun x n ↦ if n = 0 then x else x₀
  have hfc : Continuous f := continuous_pi fun n ↦ by
    by_cases hn : n = 0
    · convert continuous_id using 1
      ext x
      simp [f, hn]
    · convert continuous_const (y := x₀) using 1
      ext x
      simp [f, hn]
  have hfemb : IsEmbedding f :=
    ⟨.of_comp hfc (continuous_apply 0) IsInducing.id, fun a b hab ↦ by
      simpa only [f, ↓reduceIte] using congrFun hab 0⟩
  have hfrange : range f =
      ⋂ (n : {n : ℕ // n ≠ 0}), (Function.eval n.val : (ℕ → X) → X) ⁻¹' ({x₀} : Set X) := by
    ext g
    constructor
    · rintro ⟨x, rfl⟩
      refine mem_iInter.2 fun n ↦ ?_
      change f x n.val = x₀
      simp [f, n.property]
    · intro hg
      refine ⟨g 0, funext fun n ↦ ?_⟩
      by_cases hn : n = 0
      · simp [f, hn]
      · have hgn : g n = x₀ := mem_iInter.1 hg ⟨n, hn⟩
        simp [f, hn, hgn]
  have hce : IsClosedEmbedding f :=
    ⟨hfemb, hfrange ▸ isClosed_iInter fun n ↦ hx₀.preimage (continuous_apply n.val)⟩
  exact hce.paracompactSpace

end ProductParacompact

/-- If `X` is not compact, then its one-point compactification `OnePoint X` is not discrete. -/
theorem not_discreteTopology_onePoint_of_not_compactSpace {X : Type*} [TopologicalSpace X]
    (hX : ¬CompactSpace X) : ¬DiscreteTopology (OnePoint X) := by
  intro hD
  have hopen : IsOpen ({OnePoint.infty} : Set (OnePoint X)) := isOpen_discrete _
  have hcomp : IsCompact (((↑) : X → OnePoint X) ⁻¹' ({OnePoint.infty} : Set (OnePoint X))ᶜ) :=
    ((OnePoint.isOpen_iff_of_mem (rfl : OnePoint.infty ∈ ({OnePoint.infty} : Set (OnePoint X)))).mp
      hopen).2
  have huniv :
      ((↑) : X → OnePoint X) ⁻¹' ({OnePoint.infty} : Set (OnePoint X))ᶜ = (Set.univ : Set X) := by
    ext x
    simp
  rw [huniv] at hcomp
  exact hX ⟨hcomp⟩

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CompactTests
section _Consolidated_005

/-!
# Compact tests for closed sets and the diagonal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample.CompactTests

universe u

/-- All compact Hausdorff subspaces together detect closedness. -/
class KThree (X : Type*) [TopologicalSpace X] : Prop where
  /-- Closedness is determined by the compact Hausdorff subspaces. -/
  out : ∀ A : Set X, (∀ K : Set X, IsCompact K → T2Space K →
    IsClosed ((Subtype.val : K → X) ⁻¹' A)) → IsClosed A

/-- Every compact subspace is Hausdorff. -/
class KOneHausdorff (X : Type*) [TopologicalSpace X] : Prop where
  /-- Hausdorffness on each test space. -/
  out : ∀ K : Set X, IsCompact K → T2Space K

/-- Coincidence sets on compact Hausdorff domains are closed. -/
class KTwoHausdorff (X : Type u) [TopologicalSpace X] : Prop where
  /-- Test a pair of maps. -/
  out : ∀ (K : Type u) [TopologicalSpace K] [CompactSpace K] [T2Space K],
    ∀ f g : K → X, Continuous f → Continuous g → IsClosed {x | f x = g x}

/-- A countable cofinal family of compact sets. -/
class Hemicompact (X : Type*) [TopologicalSpace X] : Prop where
  /-- Each compact set is contained in one member. -/
  out : ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ ∀ A, IsCompact A → ∃ n, A ⊆ K n

/-- An increasing compact cover detecting closedness. The flag requires Hausdorff stages. -/
class KOmega (haus : Bool) (X : Type*) [TopologicalSpace X] : Prop where
  /-- A witnessing sequence of compacta. -/
  out : ∃ K : ℕ → Set X, Monotone K ∧ (∀ n, IsCompact (K n)) ∧
    (haus = true → ∀ n, T2Space (K n)) ∧ (⋃ n, K n) = univ ∧
    ∀ A : Set X, (∀ n, IsClosed ((Subtype.val : K n → X) ⁻¹' A)) → IsClosed A

variable {X : Type u} {Y : Type*} [τ : TopologicalSpace X] [TopologicalSpace Y] {b : Bool}

private theorem coherent_map (e : X ≃ₜ Y) [CompactlyCoherentSpace X] :
    CompactlyCoherentSpace Y := by
  apply CompactlyCoherentSpace.of_isClosed
  intro A h
  apply e.isClosed_preimage.mp
  apply (CompactlyCoherentSpace.isClosed_iff _).mpr
  intro K hk
  exact (h _ (hk.image e.continuous)).preimage (e.image K).continuous

/-- Compact coherence is invariant under homeomorphism. -/
theorem coherent_iff (e : X ≃ₜ Y) : CompactlyCoherentSpace X ↔ CompactlyCoherentSpace Y :=
  ⟨fun _ ↦ coherent_map e, fun _ ↦ coherent_map e.symm⟩

private theorem three_map (e : X ≃ₜ Y) [h : KThree X] : KThree Y := by
  constructor
  intro A ha
  apply e.isClosed_preimage.mp
  apply h.out
  intro K hk _
  exact (ha _ (hk.image e.continuous) (e.image K).t2Space).preimage (e.image K).continuous

/-- The compact Hausdorff subspace test is invariant under homeomorphism. -/
theorem three_iff (e : X ≃ₜ Y) : KThree X ↔ KThree Y :=
  ⟨fun _ ↦ three_map e, fun _ ↦ three_map e.symm⟩

private theorem k1h_map (e : X ≃ₜ Y) [h : KOneHausdorff Y] : KOneHausdorff X :=
  ⟨fun K hk ↦ by
    have := h.out _ (hk.image e.continuous)
    exact (e.image K).symm.t2Space⟩

/-- Compact Hausdorffness of compact subspaces is invariant under homeomorphism. -/
theorem k1h_iff (e : X ≃ₜ Y) : KOneHausdorff X ↔ KOneHausdorff Y :=
  ⟨fun _ ↦ k1h_map e.symm, fun _ ↦ k1h_map e⟩

private theorem k2h_map (e : X ≃ₜ Y) [h : KTwoHausdorff Y] : KTwoHausdorff X := by
  constructor
  intro K _ _ _ f g hf hg
  have hc : IsClosed ((fun x ↦ (e (f x), e (g x))) ⁻¹' diagonal Y) :=
    isClosed_preimage_of_compact_tests (s := diagonal Y) (fun A _ _ _ k hk ↦
      h.out A _ _ hk.fst hk.snd) ((e.continuous.comp hf).prodMk (e.continuous.comp hg))
  simpa only [diagonal, preimage_ofPred_eq, e.injective.eq_iff] using hc

/-- The coincidence set test is invariant under homeomorphism. -/
theorem k2h_iff (e : X ≃ₜ Y) : KTwoHausdorff X ↔ KTwoHausdorff Y :=
  ⟨fun _ ↦ k2h_map e.symm, fun _ ↦ k2h_map e⟩

private theorem hemi_map (e : X ≃ₜ Y) [h : Hemicompact X] : Hemicompact Y := by
  obtain ⟨K, hk, hco⟩ := h.out
  constructor
  refine ⟨fun n ↦ e '' K n, fun n ↦ (hk n).image e.continuous, ?_⟩
  intro A ha
  obtain ⟨n, hn⟩ := hco _ (e.isCompact_preimage.mpr ha)
  exact ⟨n, fun y hy ↦ ⟨e.symm y, hn (by simpa), e.apply_symm_apply _⟩⟩

/-- Hemicompactness is invariant under homeomorphism. -/
theorem hemi_iff (e : X ≃ₜ Y) : Hemicompact X ↔ Hemicompact Y :=
  ⟨fun _ ↦ hemi_map e, fun _ ↦ hemi_map e.symm⟩

private theorem omega_map (e : X ≃ₜ Y) [h : KOmega b X] : KOmega b Y := by
  obtain ⟨K, hm, hk, ht, hu, ha⟩ := h.out
  constructor
  refine ⟨fun n ↦ e '' K n, fun _ _ h ↦ image_mono (hm h), fun n ↦ (hk n).image e.continuous,
    fun hb n ↦ by have := ht hb n; exact (e.image _).t2Space, ?_, ?_⟩
  · rw [← image_iUnion, hu, image_univ_of_surjective e.surjective]
  · intro A hA
    exact e.isClosed_preimage.mp (ha _ fun n ↦ (hA n).preimage (e.image (K n)).continuous)

/-- Transport the compact stages along a homeomorphism. -/
theorem omega_iff (e : X ≃ₜ Y) : KOmega b X ↔ KOmega b Y :=
  ⟨fun _ ↦ omega_map e, fun _ ↦ omega_map e.symm⟩

/-- Subspace inclusions are particular continuous maps. -/
theorem three_two [h : KThree X] : CompactlyGeneratedSpace X := by
  apply compactlyGeneratedSpace_of_isClosed
  intro A ha
  apply h.out
  intro K hk _
  have := isCompact_iff_compactSpace.mp hk
  exact ha K _ continuous_subtypeVal

/-- Compact images are compact. -/
theorem two_one [CompactlyGeneratedSpace X] : CompactlyCoherentSpace X := inferInstance

/-- If all compact subspaces are Hausdorff the two subspace tests agree. -/
theorem one_three [CompactlyCoherentSpace X] [h : KOneHausdorff X] : KThree X :=
  ⟨fun A ha ↦ (CompactlyCoherentSpace.isClosed_iff A).mpr fun K hk ↦ ha K hk (h.out K hk)⟩

/-- Hausdorffness restricts to each compact subset. -/
theorem t2_k1h [T2Space X] : KOneHausdorff X := ⟨fun _ _ ↦ inferInstance⟩

/-- Two maps out of a compact space take their values in a common compactum. -/
theorem k1h_k2h [h : KOneHausdorff X] : KTwoHausdorff X := by
  constructor
  intro K _ _ _ f g hf hg
  let A := range f ∪ range g
  have := h.out A ((isCompact_range hf).union (isCompact_range hg))
  have hf' : Continuous (fun x ↦ (⟨f x, .inl (mem_range_self x)⟩ : A)) := hf.subtype_mk _
  have hg' : Continuous (fun x ↦ (⟨g x, .inr (mem_range_self x)⟩ : A)) := hg.subtype_mk _
  convert isClosed_eq hf' hg' using 1
  ext z
  exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩

/-- Adjoining one point preserves compactness, so a compact subset can be separated
from any exterior point inside a Hausdorff compact subspace. -/
theorem k1h_kc [h : KOneHausdorff X] : KCSpace X := by
  constructor
  intro A ha
  apply isClosed_of_closure_subset
  intro x hx
  let K := insert x A
  have := h.out K (ha.insert x)
  let f : A → K := Set.inclusion (subset_insert x A)
  have := isCompact_iff_compactSpace.mp ha
  have hc : IsClosed (range f) := (isCompact_range (continuous_inclusion _)).isClosed
  obtain ⟨C,hC,he⟩ := isClosed_induced_iff.mp hc
  have hs : A ⊆ C := by
    intro y hy
    have hmem : f ⟨y,hy⟩ ∈ Subtype.val ⁻¹' C := he.symm ▸ mem_range_self _
    exact hmem
  have hx' : (⟨x,mem_insert _ _⟩ : K) ∈ Subtype.val ⁻¹' C := hC.closure_subset_iff.mpr hs hx
  rw [he] at hx'
  obtain ⟨y,hy⟩ := hx'
  exact (show y.val = x from congrArg Subtype.val hy) ▸ y.property

/-- Forget the Hausdorff assumption on the testing sequence. -/
theorem omega_weaken (h : KOmega true X) : KOmega false X := by
  obtain ⟨K, hm, hk, _, hu, ha⟩ := h.out
  exact ⟨K, hm, hk, by simp, hu, ha⟩

/-- Hausdorff stages test closedness on compact Hausdorff subspaces. -/
theorem omega_three (h : KOmega true X) : KThree X := by
  obtain ⟨K, _, hk, ht, _, ha⟩ := h.out
  exact ⟨fun A hA ↦ ha A (fun n ↦ hA _ (hk n) (ht rfl n))⟩

/-- A compact testing sequence implies compact coherence. -/
theorem omega_one (h : KOmega false X) : CompactlyCoherentSpace X := by
  obtain ⟨K, _, hk, _, _, ha⟩ := h.out
  exact .of_isClosed fun A hA ↦ ha A (fun n ↦ hA _ (hk n))

/-- In a k₁-Hausdorff space every compact stage is Hausdorff. -/
theorem omega_strong (h : KOmega false X) [ht : KOneHausdorff X] : KOmega true X := by
  obtain ⟨K, hm, hk, _, hu, ha⟩ := h.out
  exact ⟨K, hm, hk, fun _ n ↦ ht.out _ (hk n), hu, ha⟩

/-- A compact space admits the constant testing sequence. -/
theorem compact_omega [CompactSpace X] : KOmega false X := by
  constructor
  refine ⟨fun _ : ℕ ↦ (univ : Set X), monotone_const, fun _ ↦ isCompact_univ, by simp,
    eq_univ_of_forall (fun x ↦ mem_iUnion.mpr ⟨0, mem_univ x⟩), fun _ h ↦ ?_⟩
  exact (Homeomorph.Set.univ X).isClosed_preimage.mp (h 0)

/-- A weakly locally compact σ-compact space has a cofinal compact exhaustion. -/
theorem weak_sigma_hemi [WeaklyLocallyCompactSpace X] [SigmaCompactSpace X] : Hemicompact X :=
  ⟨CompactExhaustion.choice X, (CompactExhaustion.choice X).isCompact,
    fun _ h ↦ (CompactExhaustion.choice X).exists_superset_of_isCompact h⟩

/-- The cofinal compacta cover since each singleton is compact. -/
theorem hemi_sigma [h : Hemicompact X] : SigmaCompactSpace X := by
  obtain ⟨K, hk, hc⟩ := h.out
  refine ⟨K, hk, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc _ (isCompact_singleton (x := x))
  exact mem_iUnion.mpr ⟨n, hn (mem_singleton _)⟩

/-- Make a compact cover increasing by taking finite unions. -/
theorem omega_of_cover {K : ℕ → Set X} (hk : ∀ n, IsCompact (K n)) (hu : ⋃ n, K n = univ)
    (ha : ∀ A : Set X, (∀ n, IsClosed ((Subtype.val : K n → X) ⁻¹' A)) → IsClosed A) :
    KOmega false X := by
  let F (n : ℕ) := ⋃ i ∈ Iic n, K i
  have hsub (n : ℕ) : K n ⊆ F n := fun _ hz ↦ mem_iUnion₂.mpr ⟨n, mem_Iic.mpr le_rfl, hz⟩
  constructor
  refine ⟨F, fun _ _ h ↦ biUnion_subset_biUnion_left (Iic_subset_Iic.mpr h),
    fun n ↦ (finite_Iic n).isCompact_biUnion fun i _ ↦ hk i, by simp,
    eq_univ_of_subset (iUnion_mono hsub) hu, fun A h ↦ ha A fun n ↦ ?_⟩
  exact (h n).preimage (continuous_inclusion (hsub n))

/-- Cofinality makes the countably many compact tests sufficient. -/
theorem one_hemi_omega [CompactlyCoherentSpace X] [h : Hemicompact X] : KOmega false X := by
  obtain ⟨K, hk, hc⟩ := h.out
  have hu : (⋃ n, K n) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, hn⟩ := hc _ (isCompact_singleton (x := x))
    exact mem_iUnion.mpr ⟨n, hn (mem_singleton _)⟩
  apply omega_of_cover hk hu
  intro A ha
  apply (CompactlyCoherentSpace.isClosed_iff _).mpr
  intro B hb
  obtain ⟨n, hn⟩ := hc B hb
  exact (ha n).preimage (continuous_inclusion hn)

private theorem one_seq [CompactlyCoherentSpace X] [MetrizableSpace Y]
    {f : X → Y} (hf : Continuous f) (hi : Injective f) : SequentialSpace X := by
  constructor
  intro A ha
  apply (CompactlyCoherentSpace.isClosed_iff _).mpr
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  have : MetrizableSpace K :=
    ((hf.comp continuous_subtypeVal).isClosedEmbedding
      (hi.comp Subtype.val_injective)).isEmbedding.metrizableSpace
  apply IsSeqClosed.isClosed
  exact fun _ _ hx ht ↦ ha hx (continuous_subtypeVal.continuousAt.tendsto.comp ht)

/-- Compact metrizable subspaces are sequential. -/
theorem one_submetric_seq [CompactlyCoherentSpace X] [SubmetrizableSpace X] :
    SequentialSpace X := by
  obtain ⟨t, hle, hm⟩ := SubmetrizableSpace.exists_metrizable_le (X := X)
  exact @one_seq X X τ t _ hm id (continuous_id_iff_le.mpr hle)
    injective_id

/-- Weak compactness implies norm boundedness, while closed balls are weakly compact. -/
theorem weakHilbert : Hemicompact WeakHilbert.Space := by
  constructor
  refine ⟨fun n ↦ WeakHilbert.ball n, fun _ ↦ WeakHilbert.isCompact_ball _, ?_⟩
  intro A ha
  obtain ⟨r, hr⟩ := WeakHilbert.norm_bounded_of_isCompact ha
  obtain ⟨n, hn⟩ := exists_nat_ge r
  exact ⟨n, fun x hx ↦ (hr x hx).trans hn⟩

/-- Compact sets meet only finitely many spines away from the vertex. -/
theorem sequentialFan : Hemicompact SequentialFan :=
  ⟨SequentialFan.initialSpines, SequentialFan.isCompact_initialSpines,
    fun _ ↦ SequentialFan.exists_spine_bound_of_isCompact⟩


private theorem cofinal_of_tests [T1Space X] {K : ℕ → Set X}
    (hm : Monotone K) (hu : (⋃ n, K n) = univ)
    (ha : ∀ A : Set X, (∀ n, IsClosed ((Subtype.val : K n → X) ⁻¹' A)) → IsClosed A) :
    ∀ A, IsCompact A → ∃ n, A ⊆ K n := by
  intro A hc
  by_contra! hn
  choose x hx hx' using fun n ↦ not_subset.mp (hn n)
  let U (m : ℕ) := (x '' Ici m)ᶜ
  have ho (m : ℕ) : IsOpen (U m) := by
    apply isOpen_compl_iff.mpr
    apply ha
    intro n
    apply Set.Finite.isClosed
    refine (((finite_Iio n).image x).preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨y,hy⟩ ⟨i, _, hi⟩
    refine ⟨i, mem_Iio.mpr (lt_of_not_ge fun hni ↦ hx' i (hm hni ?_)), hi⟩
    exact (show x i = y from hi).symm ▸ hy
  have hcov : A ⊆ ⋃ m, U m := by
    intro z _
    obtain ⟨m, hz⟩ := mem_iUnion.mp (show z ∈ ⋃ n, K n by rw [hu]; trivial)
    refine mem_iUnion.mpr ⟨m, ?_⟩
    rintro ⟨i, hmi, rfl⟩
    exact hx' i (hm hmi hz)
  have hmon : Monotone U := fun _ _ h ↦ compl_subset_compl.mpr (image_mono (Ici_subset_Ici.mpr h))
  obtain ⟨n, hsub⟩ := hc.elim_directed_cover U ho hcov hmon.directed_le
  exact hsub (hx n) (mem_image_of_mem _ (mem_Ici.mpr le_rfl))

/-- A compact testing sequence in a T₁ space is cofinal among compact subspaces. -/
theorem omega_hemi (h : KOmega false X) [T1Space X] : Hemicompact X := by
  obtain ⟨K, hm, hk, _, hu, ha⟩ := h.out
  constructor
  exact ⟨K, hk, cofinal_of_tests hm hu ha⟩

/-- A quotient of a space admitting a compact testing sequence has such a sequence. -/
theorem omega_quotient {f : X → Y} (hf : IsQuotientMap f) (h : KOmega false X) :
    KOmega false Y := by
  obtain ⟨K, _, hk, _, hu, ha⟩ := h.out
  apply omega_of_cover (K := fun n ↦ f '' K n) (fun n ↦ (hk n).image hf.continuous)
  · rw [← image_iUnion, hu, image_univ_of_surjective hf.surjective]
  · intro A hA
    apply hf.isClosed_preimage.mp
    apply ha
    intro n
    exact (hA n).preimage ((hf.continuous.comp continuous_subtypeVal).subtype_mk
      (fun z : K n ↦ mem_image_of_mem f z.property))

/-- The bouquet is the quotient of the line collapsing its integer points. -/
theorem bouquet : KOmega false CountableBouquet := by
  have := weak_sigma_hemi (X := ℝ)
  exact omega_quotient Collapse.isQuotientMap_mk one_hemi_omega

open ArensSpace in
/-- Each column together with its limit and the sequence of all column limits
together with the final limit are compact tests for Arens space. -/
theorem arens : KOmega false ArensSpace := by
  let K : ℕ → Set ArensSpace
    | 0 => insert top (range ArensSpace.lim)
    | m + 1 => insert (ArensSpace.lim m) (range (pt m))
  have hk : ∀ n, IsCompact (K n)
    | 0 => (tendsto_lim_top injective_id).isCompact_insert_range
    | m + 1 => (tendsto_pt_lim m injective_id).isCompact_insert_range
  have hu : ⋃ n, K n = univ := by
    apply eq_univ_of_forall
    intro x
    cases x with
    | top => exact mem_iUnion.mpr ⟨0, .inl rfl⟩
    | lim m => exact mem_iUnion.mpr ⟨0, .inr (mem_range_self m)⟩
    | pt m n => exact mem_iUnion.mpr ⟨m+1, .inr (mem_range_self n)⟩
  apply omega_of_cover hk hu
  intro A hA
  have h (n : ℕ) : ∃ V, IsOpen V ∧ ∀ x ∈ K n, x ∈ V ↔ x ∉ A := by
    obtain ⟨C,hc,he⟩ := isClosed_induced_iff.mp (hA n)
    exact ⟨Cᶜ, hc.isOpen_compl, fun x hx ↦ not_congr
      (Set.ext_iff.mp he (⟨x,hx⟩ : K n))⟩
  apply isOpen_compl_iff.mp
  constructor
  · intro m hm
    obtain ⟨V,hv,he⟩ := h (m+1)
    exact (hv.1 m ((he _ (.inl rfl)).mpr hm)).mono fun n hn ↦
      (he _ (.inr (mem_range_self n))).mp hn
  · intro ht
    obtain ⟨V,hv,he⟩ := h 0
    exact (hv.2 ((he _ (.inl rfl)).mpr ht)).mono fun n hn ↦
      (he _ (.inr (mem_range_self n))).mp hn

open RealsCocountablePoint in
/-- Test the real trace on compact intervals, retaining the cocountable point at every stage. -/
theorem reals : KOmega false RealsCocountablePoint := by
  let B := CompactExhaustion.choice ℝ
  let K (n : ℕ) := insert infty (ofReal '' B n)
  have hk (n : ℕ) : IsCompact (K n) := ((B.isCompact n).image continuous_ofReal).insert _
  apply omega_of_cover hk
  · apply eq_univ_of_forall
    intro x
    rcases eq_infty_or_exists x with rfl | ⟨r, rfl⟩
    · exact mem_iUnion.mpr ⟨0, .inl rfl⟩
    obtain ⟨n,hn⟩ := B.exists_mem r
    exact mem_iUnion.mpr ⟨n, .inr (mem_image_of_mem _ hn)⟩
  intro A hA
  have h (n : ℕ) : ∃ C, IsClosed C ∧ ∀ x ∈ K n, x ∈ C ↔ x ∈ A := by
    obtain ⟨C,hc,he⟩ := isClosed_induced_iff.mp (hA n)
    exact ⟨C,hc,fun x hx ↦ Set.ext_iff.mp he (⟨x,hx⟩ : K n)⟩
  apply isOpen_compl_iff.mp
  rw [RealsCocountablePoint.isOpen_iff]
  constructor
  · apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨n,hn⟩ := B.exists_mem x
    obtain ⟨C,hc,he⟩ := h (n+1)
    have hb := B.subset_interior_succ n hn
    have hxc : ofReal x ∉ C :=
      mt (he _ (.inr (mem_image_of_mem ofReal (interior_subset hb)))).mp hx
    exact mem_of_superset (inter_mem (mem_interior_iff_mem_nhds.mp hb)
      (continuous_ofReal.continuousAt.preimage_mem_nhds (hc.isOpen_compl.mem_nhds hxc)))
      fun y hy ↦ mt (he _ (.inr (mem_image_of_mem ofReal hy.1))).mpr hy.2
  · intro hi
    choose C hc he using h
    have hcount (n : ℕ) : (ofReal ⁻¹' C n).Countable := by
      have hu := (hc n).isOpen_compl
      have h' := hu.2 (mt (he n _ (.inl rfl)).mp hi)
      simpa using h'
    rw [preimage_compl, compl_compl]
    apply (countable_iUnion hcount).mono
    intro x hx
    obtain ⟨n, hn⟩ := B.exists_mem x
    exact mem_iUnion.mpr ⟨n, (he n _ (.inr (mem_image_of_mem _ hn))).mpr hx⟩


open scoped _root_.OnePoint

/-- The two extensions of a sequence to its proposed limits agree on a dense subset
of the convergent sequence space. -/
theorem k2h_us [h : KTwoHausdorff X] : UniqueSequentialLimitsSpace X := by
  constructor
  intro f x y hx hy
  let g (a : X) (z : OnePoint ℕ) := OnePoint.elim z a f
  have cx : Continuous (g x) := (OnePoint.continuous_iff_from_nat _).mpr hx
  have cy : Continuous (g y) := (OnePoint.continuous_iff_from_nat _).mpr hy
  let e : ULift.{u} (OnePoint ℕ) ≃ₜ OnePoint ℕ := Homeomorph.ulift
  have hc := h.out _ _ _ (cx.comp e.continuous) (cy.comp e.continuous)
  have he : IsClosed {z | g x z = g y z} := e.isClosed_preimage.mp hc
  exact he.closure_subset_iff.mpr (show range ((↑) : ℕ → OnePoint ℕ) ⊆ _ from by
    rintro _ ⟨n, rfl⟩; rfl) (OnePoint.denseRange_coe ∞)

private def Avoids (x y : X) :=
  ∃ U ∈ 𝓝 y, ∀ K : Set X, IsCompact K → K ⊆ U → x ∉ closure K

private theorem k2h_of_avoids (h : ∀ x y : X, x ≠ y → Avoids x y ∨ Avoids y x) :
    KTwoHausdorff X := by
  constructor
  intro K _ _ _ f g hf hg
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro z hz
  have aux (u v : K → X) (hu : Continuous u) (hv : Continuous v)
      (ha : Avoids (u z) (v z)) : {w | u w ≠ v w} ∈ 𝓝 z := by
    obtain ⟨U, hU, hsep⟩ := ha
    obtain ⟨C, hc, hcc, hsub⟩ := exists_mem_nhds_isClosed_subset
      (hv.continuousAt.preimage_mem_nhds hU)
    have hz' := hsep _ (hcc.isCompact.image hv) (image_subset_iff.mpr hsub)
    refine mem_of_superset (inter_mem hc (hu.continuousAt.preimage_mem_nhds
      (isClosed_closure.isOpen_compl.mem_nhds hz'))) ?_
    rintro w ⟨hw,hw'⟩ he
    exact hw' (subset_closure ⟨w,hw,he.symm⟩)
  rcases h _ _ (show f z ≠ g z from hz) with h' | h'
  · exact aux f g hf hg h'
  · exact mem_of_superset (aux g f hg hf h') fun _ h ↦ Ne.symm h

open RealsCocountablePoint in
private theorem real_trace_closed {K : Set RealsCocountablePoint} (hk : IsCompact K) :
    IsClosed (ofReal ⁻¹' K) := by
  apply IsSeqClosed.isClosed
  intro u x hu ht
  let D := insert x (range u)
  have hd : IsClosed (ofReal '' D) := isClosed_image_of_countable
    ht.isCompact_insert_range.isClosed ((countable_range _).insert _)
  have hc : IsCompact (ofReal ⁻¹' K ∩ D) := by
    apply isOpenEmbedding_ofReal.isEmbedding.isCompact_iff.mpr
    rw [image_preimage_inter]
    exact hk.inter_right hd
  exact (hc.isClosed.mem_of_tendsto ht
    (.of_forall fun n ↦ ⟨hu n, .inr (mem_range_self n)⟩)).1

open RealsCocountablePoint in
/-- Compact images missing a prescribed real point avoid a whole interval about it. -/
theorem reals_k2h : KTwoHausdorff RealsCocountablePoint := by
  have h (x : ℝ) (y : RealsCocountablePoint) (hne : y ≠ ofReal x) : Avoids (ofReal x) y := by
    refine ⟨_, compl_singleton_mem_nhds hne, fun K hk hs ↦ ?_⟩
    have ho := isOpenEmbedding_ofReal.isOpenMap _ (real_trace_closed hk).isOpen_compl
    intro hx
    obtain ⟨_, ⟨t,ht,rfl⟩, htk⟩ := mem_closure_iff.mp hx _ ho
      ⟨x, fun h ↦ hs h rfl, rfl⟩
    exact ht htk
  apply k2h_of_avoids
  intro x y hxy
  rcases eq_infty_or_exists x with rfl | ⟨x,rfl⟩
  · rcases eq_infty_or_exists y with rfl | ⟨y,rfl⟩
    · exact (hxy rfl).elim
    · exact .inr (h _ _ hxy)
  · exact .inl (h _ _ hxy.symm)

/-- In the original Arens–Fort space compact subsets are finite. -/
theorem arens_k2h : KTwoHausdorff (OnePoint ArensFort) := by
  have h (x : OnePoint ArensFort) (y : ArensFort) (hne : (y : OnePoint ArensFort) ≠ x) :
      Avoids x y := by
    let f := ((↑) : ArensFort → OnePoint ArensFort)
    refine ⟨_, inter_mem (OnePoint.isOpenEmbedding_coe.isOpen_range.mem_nhds
      (mem_range_self y)) (compl_singleton_mem_nhds hne), fun K hk hs ↦ ?_⟩
    have he : f '' (f ⁻¹' K) = K := image_preimage_eq_of_subset (hs.trans inter_subset_left)
    have hc : IsCompact (f ⁻¹' K) :=
      OnePoint.isOpenEmbedding_coe.isEmbedding.isCompact_iff.mpr (by rwa [he])
    have hfin := (ArensFort.finite_of_isCompact hc).image f
    rw [he] at hfin
    rw [hfin.isClosed.closure_eq]
    exact fun hx ↦ (hs hx).2 rfl
  apply k2h_of_avoids
  intro x y hxy
  cases y using OnePoint.rec with
  | coe y => exact .inl (h x y hxy.symm)
  | infty =>
    cases x using OnePoint.rec with
    | infty => exact (hxy rfl).elim
    | coe x => exact .inr (h _ x hxy)

open CompactComplement in
/-- Two distinct points separated inside a subspace force the subspace to lie in
the union of two Euclidean compact sets. -/
theorem complement_not_three : ¬KThree CompactComplement := by
  intro h
  let A := toReal ⁻¹' Ici 0
  have hA : IsClosed A := by
    apply h.out
    intro K _ ht
    by_cases hn : Nontrivial K
    · obtain ⟨x,y,hxy⟩ := exists_pair_ne K
      obtain ⟨U,V,hu,hv,hx,hy,hd⟩ := t2_separation hxy
      obtain ⟨P,hp,rfl⟩ := isOpen_induced_iff.mp hu
      obtain ⟨Q,hq,rfl⟩ := isOpen_induced_iff.mp hv
      let B := Pᶜ ∪ Qᶜ
      have hb : K ⊆ B := by
        intro z hz
        by_cases hzp : z ∈ P
        · exact .inr (fun hzq ↦ disjoint_left.mp hd
            (show (⟨z,hz⟩ : K) ∈ Subtype.val ⁻¹' P from hzp) hzq)
        · exact .inl hzp
      have hc : IsClosed (B ∩ A) := by
        apply CompactComplement.isClosed_iff.mpr
        right
        rw [preimage_inter, show ofReal ⁻¹' A = Ici (0 : ℝ) from rfl, preimage_union]
        exact ((isCompact_compl_of_isOpen hp ⟨_,hx⟩).union
          (isCompact_compl_of_isOpen hq ⟨_,hy⟩)).inter_right isClosed_Ici
      have he : (Subtype.val : K → CompactComplement) ⁻¹' (B ∩ A) = Subtype.val ⁻¹' A :=
        ext fun z ↦ and_iff_right (hb z.property)
      rw [← he]
      exact hc.preimage continuous_subtypeVal
    · have := not_nontrivial_iff_subsingleton.mp hn
      exact Set.toFinite _ |>.isClosed
  rcases CompactComplement.isClosed_iff.mp hA with he | he
  · have hh : ofReal (-1) ∈ A := he.symm ▸ mem_univ _
    exact (by norm_num : ¬(0 : ℝ) ≤ -1) hh
  · exact not_bddAbove_Ici (a := (0 : ℝ)) he.isBounded.bddAbove

/-- The deleted plank has a closed row on which compact subsets are finite. -/
theorem deleted : ¬CompactlyCoherentSpace DeletedDieudonnePlank := by
  intro h
  let f := fun z ↦ DeletedDieudonnePlank.mkNat z 0
  have hf : IsClosedEmbedding f := DeletedDieudonnePlank.isClosedEmbedding_mkNat_zero
  let A : Set (Fortissimo OmegaOne) := {Fortissimo.point}ᶜ
  have hc : IsClosed (f '' A) := by
    apply (CompactlyCoherentSpace.isClosed_iff _).mpr
    intro K hk
    have hfin := (Fortissimo.isCompact_iff_finite.mp (hf.isCompact_preimage hk)).image f
    apply Set.Finite.isClosed
    refine (hfin.preimage Subtype.val_injective.injOn).subset ?_
    rintro z ⟨y,_,hy⟩
    exact ⟨y, by change f y ∈ K; rw [hy]; exact z.property, hy⟩
  have hh := hc.preimage hf.continuous
  rw [preimage_image_eq _ hf.injective] at hh
  exact Fortissimo.not_isOpen_singleton_point (isClosed_compl_iff.mp hh)


open BoxRealPower in
/-- Convergence in the box topology forces eventual membership in one eventual-equality class. -/
theorem box_not_sequential : ¬SequentialSpace BoxRealPower.Space := by
  intro h
  let z : BoxRealPower.Space := ⟨fun _ ↦ 0⟩
  let A := {y | toNabla y ≠ toNabla z}
  have hc : IsClosed A := by
    apply IsSeqClosed.isClosed
    intro u x hu ht
    have hmem := (nabla_isClosed_range (toNabla ∘ u)).mem_of_tendsto
      ((isQuotientMap_toNabla.continuous.tendsto x).comp ht)
      (Eventually.of_forall fun n ↦ mem_range_self n)
    obtain ⟨n, hn⟩ := hmem
    exact fun he ↦ hu n (hn.trans he)
  obtain ⟨_, ⟨U,hu,rfl⟩, hz, hsub⟩ :=
    basis.mem_nhds_iff.mp (hc.isOpen_compl.mem_nhds (show z ∉ A from fun h ↦ h rfl))
  have hpick (n : ℕ) : ∃ t : ℝ, t ∈ U n ∧ t ≠ z.coord n := by
    obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.mp ((hu n).mem_nhds (hz n))
    refine ⟨ε/2, hb ?_, (half_pos hε).ne'⟩
    simp only [Metric.mem_ball, Real.dist_eq, z, sub_zero, abs_of_pos (half_pos hε)]
    linarith
  choose t ht hn using hpick
  have he : toNabla ⟨t⟩ = toNabla z := not_not.mp (hsub (show
    (⟨t⟩ : BoxRealPower.Space) ∈ box U from ht))
  obtain ⟨N, hN⟩ := (show EventuallyEqual ⟨t⟩ z from Quotient.exact he)
  exact hn N (hN N le_rfl)

private theorem not_coherent_power (I : Type*) [Uncountable I] :
    ¬CompactlyCoherentSpace (I → ℕ) := by
  classical
  intro h
  let A (n : ℕ) : Set (I → ℕ) :=
    {f | ∀ S : Finset I, n < S.card → ∃ i ∈ S, n < f i}
  have hc (n : ℕ) : IsClosed (A n) := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_mem_nhds.mpr
    intro f hf
    change ¬∀ S : Finset I, n < S.card → ∃ i ∈ S, n < f i at hf
    push Not at hf
    obtain ⟨S, hs, hf⟩ := hf
    have ho : IsOpen (⋂ i ∈ S, {g : I → ℕ | g i = f i}) :=
      isOpen_biInter_finset fun i _ ↦ by
        exact (isOpen_discrete ({f i} : Set ℕ)).preimage (continuous_apply (A := fun _ : I ↦ ℕ) i)
    refine mem_of_superset (ho.mem_nhds (by simp)) ?_
    intro g hg hga
    obtain ⟨i,hi,hgi⟩ := hga S hs
    exact (hf i hi).not_gt (by rwa [← show g i = f i from mem_iInter₂.mp hg i hi])
  have hcompact (K : Set (I → ℕ)) (hk : IsCompact K) :
      ∃ N, ∀ f ∈ K, ∀ n, f ∈ A n → n ≤ N := by
    choose b hb using fun i : I ↦ (hk.image (continuous_apply i)).finite_of_discrete.bddAbove
    have hex : ∃ N, (b ⁻¹' {N}).Infinite := by
      by_contra! hn
      have hcov : (⋃ n, b ⁻¹' {n}) = univ :=
        eq_univ_of_forall fun i ↦ mem_iUnion.mpr ⟨b i, rfl⟩
      have hh := countable_iUnion (fun n ↦ (hn n).countable)
      rw [hcov] at hh
      exact not_countable (countable_univ_iff.mp hh)
    obtain ⟨N,hN⟩ := hex
    refine ⟨N, fun f hf n hn ↦ ?_⟩
    let e := hN.natEmbedding
    let S := (Finset.range (n+1)).map (e.trans (Function.Embedding.subtype _))
    obtain ⟨i,hi,hfi⟩ := hn S (by simp [S])
    obtain ⟨j, _, rfl⟩ := Finset.mem_map.mp hi
    have hl := hb (e j).val (mem_image_of_mem _ hf)
    exact hfi.le.trans (hl.trans_eq (e j).property)
  have hclosed : IsClosed (⋃ n, A n) := by
    apply (CompactlyCoherentSpace.isClosed_iff _).mpr
    intro K hk
    obtain ⟨N, hN⟩ := hcompact K hk
    have he : (Subtype.val : K → I → ℕ) ⁻¹' (⋃ n, A n) =
        Subtype.val ⁻¹' (⋃ n ∈ Iic N, A n) := by
      ext f
      exact ⟨fun hf ↦ by
        obtain ⟨n,hn⟩ := mem_iUnion.mp hf
        exact mem_iUnion₂.mpr ⟨n,hN _ f.property n hn,hn⟩,
        fun hf ↦ by
          obtain ⟨n,_,hn⟩ := mem_iUnion₂.mp hf
          exact mem_iUnion.mpr ⟨n,hn⟩⟩
    rw [he]
    exact ((finite_Iic N).isClosed_biUnion fun i _ ↦ hc i).preimage continuous_subtypeVal
  let z : I → ℕ := fun _ ↦ 0
  have hz : z ∉ ⋃ n, A n := by
    intro he
    obtain ⟨n,hn⟩ := mem_iUnion.mp he
    obtain ⟨i,_,hi⟩ := hn ((Finset.range (n+1)).map (Infinite.natEmbedding I)) (by simp)
    exact (Nat.not_lt_zero n) hi
  obtain ⟨F, U, hu, hsub⟩ := isOpen_pi_iff.mp hclosed.isOpen_compl z hz
  let f : I → ℕ := fun i ↦ if i ∈ F then 0 else F.card + 1
  have hf : f ∈ A F.card := by
    intro S hs
    obtain ⟨i,hi,hif⟩ := Finset.not_subset.mp (mt Finset.card_le_card hs.not_ge)
    exact ⟨i,hi,by simp [f,hif]⟩
  refine hsub (show f ∈ _ from fun i hi ↦ ?_) (mem_iUnion.mpr ⟨_,hf⟩)
  change f i ∈ U i
  rw [show f i = z i from ite_eq_left hi]
  exact (hu i hi).2

/-- The continuum power of discrete naturals is not compactly coherent. -/
theorem naturals : ¬CompactlyCoherentSpace NaturalsContinuumPower := by
  have : Uncountable unitInterval := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_unitInterval]
    exact Cardinal.aleph0_lt_continuum
  exact not_coherent_power _

/-- The power indexed by subsets of the interval is not compactly coherent. -/
theorem supercontinuum : ¬CompactlyCoherentSpace NaturalsSupercontinuumPower := by
  have : Uncountable unitInterval := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_unitInterval]
    exact Cardinal.aleph0_lt_continuum
  have : Uncountable (Set unitInterval) := singleton_injective.uncountable
  exact not_coherent_power _


open FiniteSupportOrdinalPower in
/-- No compact set can contain a whole finite-support tail. Escaping the nth compactum
while fixing the first n coordinates produces a convergent sequence. -/
theorem finiteSupport : ¬Hemicompact FiniteSupportOrdinalPower.Space := by
  intro h
  obtain ⟨K,hk,hco⟩ := h.out
  let z : FiniteSupportOrdinalPower.Space := ⟨fun _ ↦ base, 0, fun _ _ ↦ rfl⟩
  have hex (n : ℕ) : ∃ x : FiniteSupportOrdinalPower.Space,
      x ∉ K n ∧ ∀ i < n, x.val i = base := by
    let f (i : ℕ) : Coord := if i < n then base else ∞
    let g (m : ℕ) := pad m (fun i ↦ f i)
    have ht : Tendsto (fun m ↦ (g m).val) atTop (𝓝 f) := by
      apply tendsto_pi_nhds.mpr
      intro i
      exact tendsto_const_nhds.congr' ((eventually_gt_atTop i).mono fun m hm ↦ by
        simp [g, pad, hm])
    have hfix (m i : ℕ) (hi : i < n) : (g m).val i = base := by
      by_cases him : i < m <;> simp [g, pad, him, f, hi]
    by_contra! h'
    have hc := ((hk n).image (continuous_subtypeVal (p := fun x : ℕ → Coord ↦
      ∃ m, ∀ i ≥ m, x i = base))).isClosed
    obtain ⟨x, _, he⟩ := hc.mem_of_tendsto ht (.of_forall fun m ↦
      ⟨g m, by by_contra hm; obtain ⟨i, hi, hne⟩ := h' _ hm; exact hne (hfix m i hi), rfl⟩)
    obtain ⟨m, hm⟩ := x.property
    have h1 := hm (max n m) (le_max_right _ _)
    rw [show x.val = f from he] at h1
    simp [f, base] at h1
  choose x hx hy using hex
  have ht : Tendsto x atTop (𝓝 z) := by
    apply IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr
    apply tendsto_pi_nhds.mpr
    intro i
    exact tendsto_const_nhds.congr' ((eventually_gt_atTop i).mono fun m hm ↦ (hy m i hm).symm)
  obtain ⟨n, hn⟩ := hco _ ht.isCompact_insert_range
  exact hx n (hn (.inr (mem_range_self n)))


/-- A Hausdorff compact test cover already forces singletons to be closed. -/
theorem omega_t1 (h : KOmega true X) : T1Space X := by
  obtain ⟨K, _, _, ht, _, ha⟩ := h.out
  constructor
  intro x
  apply ha
  intro n
  have := ht rfl n
  exact ((finite_singleton x).preimage Subtype.val_injective.injOn).isClosed

/-- In a Hausdorff compact testing sequence every compact subspace lies in a stage. -/
theorem omega_k1h (h : KOmega true X) : KOneHausdorff X := by
  have := omega_t1 h
  obtain ⟨K, hm, hk, ht, hu, ha⟩ := h.out
  constructor
  intro A hc
  obtain ⟨n,hn⟩ := cofinal_of_tests hm hu ha A hc
  have := ht rfl n
  exact (IsEmbedding.inclusion hn).t2Space

/-- A first countable hemicompact space has compact neighbourhoods. -/
theorem first_hemi [FirstCountableTopology X] [h : Hemicompact X] :
    WeaklyLocallyCompactSpace X := by
  obtain ⟨K, hk, hc⟩ := h.out
  constructor
  intro x
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  by_contra! hn
  have hex (n : ℕ) : ∃ y ∈ U n, y ∉ K n := by
    by_contra! h'
    exact hn (K n) (hk n) (mem_of_superset (hu.mem n) (fun _ hy ↦ h' _ hy))
  choose y hy hy' using hex
  have ht : Tendsto y atTop (𝓝 x) := by
    intro V hv
    obtain ⟨N,hN⟩ := hu.mem_iff.mp hv
    exact mem_map.mpr (mem_of_superset (Ici_mem_atTop N) fun n hn ↦ hN (hu.antitone hn (hy n)))
  obtain ⟨n, hn⟩ := hc _ ht.isCompact_insert_range
  exact hy' n (hn (.inr (mem_range_self n)))

/-- Compact tests on finite T₁ subspaces impose no restriction. -/
theorem anticompact_discrete [CompactlyCoherentSpace X] [h : AnticompactSpace X] [T1Space X] :
    DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  apply CompactlyCoherentSpace.isOpen_iff.mpr
  intro K hk
  have := (h.finite_of_isCompact K hk).isDiscrete.to_subtype
  exact isOpen_discrete _

end TopologyByExample.CompactTests

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.ClosedCompactTests
section _Consolidated_006

/-!
# Countably compact sets and countable pseudocharacter

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

/-- In regular spaces of countable pseudocharacter countably compact subsets are closed. -/
theorem stronglyKC_of_regular_gdeltaPoints {X : Type*} [TopologicalSpace X] [RegularSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : StronglyKCSpace X := by
  constructor
  intro A hA
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
  obtain ⟨U, ho, he⟩ := (hg x).eq_iInter_nat
  choose V hv hc hs using fun i ↦ exists_mem_nhds_isClosed_subset
    ((ho i).mem_nhds (mem_iInter.mp (he ▸ mem_singleton x) i))
  have hcov : A ⊆ ⋃ i, (V i)ᶜ := by
    intro y hy
    by_contra hn
    have hm : y ∈ ⋂ i, U i := mem_iInter.mpr fun i ↦ hs i
      (Classical.byContradiction fun h ↦ hn (mem_iUnion.mpr ⟨i, h⟩))
    rw [← he, mem_singleton_iff] at hm
    exact hx (hm ▸ hy)
  obtain ⟨t, ht⟩ := hA.elim_finite_subcover (fun i ↦ (hc i).isOpen_compl) hcov
  refine mem_of_superset ((biInter_finset_mem t).mpr fun i _ ↦ hv i) fun y hy ha ↦ ?_
  obtain ⟨i, hi, hn⟩ := mem_iUnion₂.mp (ht ha)
  exact hn (mem_iInter₂.mp hy i hi)

/-- Weak Hausdorffness makes the compact Hausdorff tests themselves closed. -/
theorem kc_of_three_weak {X : Type*} [TopologicalSpace X] [h : CompactTests.KThree X]
    [hw : WeakHausdorffSpace X] : KCSpace X := by
  constructor
  intro A hA
  apply h.out
  intro K hk ht
  have := isCompact_iff_compactSpace.mp hk
  have hcl : IsClosed K := by simpa using hw.out K (Subtype.val : K → X) continuous_subtypeVal
  apply IsCompact.isClosed
  rw [Topology.IsInducing.subtypeVal.isCompact_iff, image_preimage_eq_inter_range,
    Subtype.range_coe_subtype]
  exact hA.inter_right hcl

/-- Restrict a filtered family to a single compact member. A closed irreducible witness
inside that member is compact and hence a singleton in a punctiform space. -/
theorem wellFiltered_of_punctiform {X : Type*} [TopologicalSpace X] [hp : PunctiformSpace X] :
    WellFilteredSpace X := by
  constructor
  intro S hne hd hc U ho hs
  by_contra! hn
  obtain ⟨K, hk⟩ := hne
  let T := {A : Set K | Subtype.val '' A ∈ S}
  have lift (L : Set X) (hl : L ∈ S) (h : L ⊆ K) :
      ∃ A ∈ T, Subtype.val '' A = L := by
    have he : Subtype.val '' ((Subtype.val : K → X) ⁻¹' L) = L :=
      image_preimage_eq_of_subset (by simpa using h)
    exact ⟨_, (show Subtype.val '' ((Subtype.val : K → X) ⁻¹' L) ∈ S by rw [he]; exact hl), he⟩
  have ht : T.Nonempty := by
    obtain ⟨A, ha, -⟩ := lift K hk subset_rfl
    exact ⟨A, ha⟩
  have htd : DirectedOn (· ⊇ ·) T := by
    intro A ha B hb
    obtain ⟨L, hl, hla, hlb⟩ := hd _ ha _ hb
    obtain ⟨C, he, rfl⟩ := lift L hl (hla.trans (image_subset_iff.mpr fun x _ ↦ x.property))
    exact ⟨C, he, (image_subset_image_iff Subtype.val_injective).mp hla,
      (image_subset_image_iff Subtype.val_injective).mp hlb⟩
  have htc (A : Set K) (ha : A ∈ T) : IsCompact A := Subtype.isCompact_iff.mpr (hc _ ha).1
  let F := (Subtype.val : K → X) ⁻¹' Uᶜ
  have hf : IsClosed F := ho.isClosed_compl.preimage continuous_subtypeVal
  have meet (A : Set K) (ha : A ∈ T) : (A ∩ F).Nonempty := by
    obtain ⟨_, ⟨x, hx, rfl⟩, hy⟩ := not_subset.mp (hn _ ha)
    exact ⟨x, hx, hy⟩
  obtain ⟨A, ha, hcl, hirr, hm⟩ :=
    exists_irreducible_closed_inter_nonempty_of_isCompact ht htd htc hf meet
  have := isCompact_iff_compactSpace.mp (hc K hk).1
  have hsub := hp.out _ (hcl.isCompact.image continuous_subtypeVal)
    (hirr.isPreirreducible.isPreconnected.image _ continuous_subtypeVal.continuousOn)
  obtain ⟨x, hx⟩ := hirr.nonempty
  apply ha hx
  apply hs
  intro L hl
  obtain ⟨M, hM, hmk, hml⟩ := hd K hk L hl
  obtain ⟨B, hb, he⟩ := lift M hM hmk
  obtain ⟨y, hy, hya⟩ := hm B hb
  rw [hsub (mem_image_of_mem _ hx) (mem_image_of_mem _ hya)]
  exact hml (he ▸ mem_image_of_mem Subtype.val hy)

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.ConcentratedSelection
section _Consolidated_007

/-!
# Single gamma-cover selections for concentrated spaces

A set d-concentrated on a nonempty countable core has S1(Gamma,O).
One subsequence covers the core, leaving fewer than d points outside the
resulting open set. On the other subsequence, a missed domination target
selects members covering those remaining points. In particular every actual
d-scale with finite supports is Menger.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- Concentration on a countable core gives single gamma-to-open selections. -/
theorem sOne_gamma_open_of_concentrated {A Q : Set (ℕ → Bool)}
    (hA : ConcentratedOn A Q dominatingNumber) (hQ : Q.Countable) (hQn : Q.Nonempty)
    (hQA : Q ⊆ A) : SOne (gammaCovers A) (openCovers A) := by
  classical
  intro 𝒰 h𝒰
  let E := Equiv.natSumNatEquivNat
  obtain ⟨q, hq⟩ := hQ.exists_eq_range hQn
  have hqQ (n : ℕ) : q n ∈ Q := hq ▸ mem_range_self n
  let qa (n : ℕ) : A := ⟨q n, hQA (hqQ n)⟩
  choose V hV hqV using fun n ↦ (h𝒰 (E (Sum.inl n))).1.covers (qa n)
  have hVo : IsOpen (⋃ n, V n) := isOpen_iUnion fun n ↦
    (h𝒰 (E (Sum.inl n))).1.isOpen _ (hV n)
  obtain ⟨W, hWo, hWV⟩ := isOpen_induced_iff.mp hVo
  have hQW : Q ⊆ W := by
    intro x hx
    obtain ⟨n, rfl⟩ := hq ▸ hx
    have hm : qa n ∈ ⋃ k, V k := mem_iUnion.mpr ⟨n, hqV n⟩
    rw [← hWV] at hm
    exact hm
  let R := A \ W
  have hR : #R < dominatingNumber := hA W hWo hQW
  choose U hU hi using fun n ↦ (h𝒰 (E (Sum.inr n))).2.exists_injective_sequence
  let ra (x : R) : A := ⟨x.val, x.property.1⟩
  have he (x : R) (n : ℕ) : ∃ k, ∀ m ≥ k, ra x ∈ U n m :=
    eventually_atTop.mp ((h𝒰 (E (Sum.inr n))).2.eventually_mem_of_injective
      (hU n) (hi n) (ra x))
  choose f hf using he
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt
    (mk_range_le.trans_lt hR : #(range f) < dominatingNumber)
  let T : ℕ ⊕ ℕ → Set A := Sum.elim V (fun n ↦ U n (g n))
  have hT (s : ℕ ⊕ ℕ) : T s ∈ 𝒰 (E s) := by
    cases s with
    | inl n => exact hV n
    | inr n => exact hU n (g n)
  let S (n : ℕ) := T (E.symm n)
  have hS (n : ℕ) : S n ∈ 𝒰 n := by
    simpa only [S, E.apply_symm_apply] using hT (E.symm n)
  refine ⟨S, hS, ⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩⟩
  · intro x
    by_cases hx : x ∈ ⋃ n, V n
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      refine ⟨S (E (Sum.inl n)), mem_range_self _, ?_⟩
      simpa only [S, E.symm_apply_apply, T, Sum.elim_inl] using hn
    · have hxW : x.val ∉ W := by
        intro h
        exact hx (hWV ▸ h)
      let r : R := ⟨x.val, x.property, hxW⟩
      obtain ⟨n, hn⟩ : ∃ n, f r n ≤ g n := by
        by_contra! h
        exact hg (f r) (mem_range_self r) (Eventually.of_forall fun n ↦ (h n).le)
      refine ⟨S (E (Sum.inr n)), mem_range_self _, ?_⟩
      simpa only [S, E.symm_apply_apply, T, Sum.elim_inr] using hf r n (g n) hn
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).1.not_univ (hn ▸ hS n)
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).1.isOpen _ (hS n)

/-- The finite-support core is nonempty. -/
theorem finiteSupport_nonempty : finiteSupport.Nonempty := by
  refine ⟨fun _ ↦ false, ?_⟩
  change (support (fun _ ↦ false)).Finite
  simp [support]

/-- Every d-scale with finite supports has S1(Gamma,O). -/
theorem sOne_gamma_open_dominatingScale (f : DominatingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ¬f b ≤ᶠ[atTop] f a)
    (hd : IsDominating (range f)) :
    SOne (gammaCovers (withFiniteSupport f)) (openCovers (withFiniteSupport f)) :=
  sOne_gamma_open_of_concentrated (concentrated_dominatingScale f hf hi hd)
    countable_finiteSupport finiteSupport_nonempty (finiteSupport_subset_withFiniteSupport f)

/-- Every d-scale with finite supports is Menger. -/
theorem menger_dominatingScale (f : DominatingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ¬f b ≤ᶠ[atTop] f a)
    (hd : IsDominating (range f)) : Menger (withFiniteSupport f) :=
  menger_of_sOne_gamma_open (sOne_gamma_open_dominatingScale f hf hi hd)

end TopologyByExample.ScaleSets

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.CoreCompactTransfers
section _Consolidated_008

/-!
# Core-compactness of retracts, wedges and one-point compactifications

The finite subcover condition passes to continuous images of pairs of sets.
This controls the two branches of the wedge independently, even at the glued point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The open-cover condition passes to images, which need not themselves be open. -/
theorem WayBelowOpen.image {V U : Set X} (h : WayBelowOpen V U) {f : X → Y}
    (hf : Continuous f) : WayBelowOpen (f '' V) (f '' U) := by
  refine ⟨image_mono h.1, fun 𝒰 ho hc ↦ ?_⟩
  have hc' : U ⊆ ⋃₀ (preimage f '' 𝒰) := by
    intro x hx
    obtain ⟨W, hw, hxw⟩ := hc (mem_image_of_mem f hx)
    exact ⟨_, ⟨W, hw, rfl⟩, hxw⟩
  have h' := h.2 _ (by rintro _ ⟨W, hw, rfl⟩; exact (ho W hw).preimage hf) hc'
  obtain ⟨ℱ, hs, hfin, hcov⟩ :=
    (exists_subset_image_finite_and (p := fun t ↦ V ⊆ ⋃₀ t)).mp h'
  refine ⟨ℱ, hs, hfin, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨_, ⟨W, hw, rfl⟩, hwx⟩ := hcov hx
  exact ⟨W, hw, hwx⟩

/-- A retract of a core-compact space is core-compact. -/
theorem coreCompactSpace_of_retract (s : X → Y) (r : Y → X) (hs : Continuous s)
    (hr : Continuous r) (h : Function.LeftInverse r s) [CoreCompactSpace Y] :
    CoreCompactSpace X where
  exists_wayBelowOpen U ho x hx := by
    obtain ⟨V, hv, hxv, hway⟩ := CoreCompactSpace.exists_wayBelowOpen _ (ho.preimage hr) (s x)
      (show r (s x) ∈ U by rwa [h x])
    have hsub : s ⁻¹' V ⊆ r '' V := fun z hz ↦ ⟨s z, hz, h z⟩
    exact ⟨_, hv.preimage hs, hxv, WayBelowOpen.mono hsub (hway.image hr)
      (image_preimage_subset r U)⟩

/-- Open subspaces of core-compact spaces are core-compact. -/
theorem coreCompactSpace_of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f)
    [CoreCompactSpace Y] : CoreCompactSpace X where
  exists_wayBelowOpen U ho x hx := by
    obtain ⟨V, hv, hxv, hway⟩ := CoreCompactSpace.exists_wayBelowOpen _ (hf.isOpenMap U ho)
      (f x) (mem_image_of_mem f hx)
    refine ⟨_, hv.preimage hf.continuous, hxv, ?_, fun 𝒰 hopen hc ↦ ?_⟩
    · exact (preimage_mono hway.1).trans (hf.injective.preimage_image U).le
    have hc' : f '' U ⊆ ⋃₀ (image f '' 𝒰) := by
      rintro _ ⟨y, hy, rfl⟩
      obtain ⟨W, hw, hyw⟩ := hc hy
      exact ⟨_, ⟨W, hw, rfl⟩, mem_image_of_mem f hyw⟩
    have h' := hway.2 _ (by rintro _ ⟨W, hw, rfl⟩; exact hf.isOpenMap W (hopen W hw)) hc'
    obtain ⟨ℱ, hs, hfin, hcov⟩ :=
      (exists_subset_image_finite_and (p := fun t ↦ V ⊆ ⋃₀ t)).mp h'
    refine ⟨ℱ, hs, hfin, fun z hz ↦ ?_⟩
    obtain ⟨_, ⟨W, hw, rfl⟩, hwz⟩ := hcov hz
    exact ⟨W, hw, hf.injective.mem_set_image.mp hwz⟩

/-- The codomain is a retract via evaluation and constant maps. -/
theorem PointwiseFunctionSpace.reflectCoreCompactSpace [Nonempty X]
    (h : CoreCompactSpace (PointwiseFunctionSpace X Y)) : CoreCompactSpace Y :=
  coreCompactSpace_of_retract (fun y ↦ ⟨ContinuousMap.const X y⟩)
    (fun f : PointwiseFunctionSpace X Y ↦ f.toFun (Classical.arbitrary X))
    (continuous_induced_rng.mpr (continuous_pi fun _ ↦ continuous_id))
    ((continuous_apply _).comp PointwiseFunctionSpace.isEmbedding_toFun.continuous)
    (fun _ ↦ rfl)

namespace WedgeAt

/-- A wedge at closed points is core-compact exactly when both summands are. -/
theorem coreCompactSpace_iff {a : X} {b : Y} (ha : IsClosed ({a} : Set X))
    (hb : IsClosed ({b} : Set Y)) :
    CoreCompactSpace (WedgeAt X Y a b) ↔ CoreCompactSpace X ∧ CoreCompactSpace Y := by
  constructor
  · intro h
    exact ⟨coreCompactSpace_of_retract _ _ continuous_inl continuous_retractLeft
      (retractLeft_inl (x₀ := a) (y₀ := b)),
      coreCompactSpace_of_retract _ _ continuous_inr continuous_retractRight
        (retractRight_inr (x₀ := a) (y₀ := b))⟩
  rintro ⟨hX, hY⟩
  constructor
  intro U ho p hp
  have hl := ho.preimage continuous_inl
  have hr := ho.preimage continuous_inr
  cases p with
  | left x =>
    obtain ⟨V, hv, hx, hw⟩ := hX.exists_wayBelowOpen _ (hl.inter ha.isOpen_compl) x.val
      ⟨by simpa [inl_of_ne x.property], x.property⟩
    exact ⟨_, isOpen_image_inl_of_notMem hv (fun h ↦ (hw.1 h).2 rfl),
      ⟨x.val, hx, inl_of_ne x.property⟩, WayBelowOpen.mono subset_rfl
        (hw.image continuous_inl) (image_subset_iff.mpr inter_subset_left)⟩
  | right y =>
    obtain ⟨W, hw, hy, hw'⟩ := hY.exists_wayBelowOpen _ (hr.inter hb.isOpen_compl) y.val
      ⟨by simpa [inr_of_ne y.property], y.property⟩
    exact ⟨_, isOpen_image_inr_of_notMem hw (fun h ↦ (hw'.1 h).2 rfl),
      ⟨y.val, hy, inr_of_ne y.property⟩, WayBelowOpen.mono subset_rfl
        (hw'.image continuous_inr) (image_subset_iff.mpr inter_subset_left)⟩
  | glue =>
    obtain ⟨V, hv, hav, hv'⟩ := hX.exists_wayBelowOpen _ hl a (by simpa)
    obtain ⟨W, hw, hbw, hw'⟩ := hY.exists_wayBelowOpen _ hr b (by simpa)
    have h₁ := WayBelowOpen.mono subset_rfl (hv'.image continuous_inl)
      (image_preimage_subset _ U)
    have h₂ := WayBelowOpen.mono subset_rfl (hw'.image continuous_inr)
      (image_preimage_subset _ U)
    refine ⟨_, isOpen_union_image hv hw hav hbw, Or.inl ⟨a, hav, inl_base⟩,
      union_subset h₁.1 h₂.1, fun 𝒰 hopen hc ↦ ?_⟩
    obtain ⟨A, ha, hfa, hca⟩ := h₁.2 𝒰 hopen hc
    obtain ⟨B, hb, hfb, hcb⟩ := h₂.2 𝒰 hopen hc
    exact ⟨A ∪ B, union_subset ha hb, hfa.union hfb, by
      rw [sUnion_union]
      exact union_subset_union hca hcb⟩

end WedgeAt

/-- Core-compactness of a closed-point wedge is equivalent to that of both summands. -/
theorem ClosedPointWedge.coreCompactSpace_iff [hX : HasClosedPoint X] [hY : HasClosedPoint Y] :
    CoreCompactSpace (ClosedPointWedge X Y) ↔ CoreCompactSpace X ∧ CoreCompactSpace Y :=
  (Homeomorph.coreCompactSpace_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.coreCompactSpace_iff (ClosedPointWedge.isClosed_canonicalBasepoint hX)
      (ClosedPointWedge.isClosed_canonicalBasepoint hY))

/-- The open inclusion in the one-point compactification reflects core-compactness. -/
theorem coreCompactSpace_of_onePoint (h : CoreCompactSpace (OnePoint X)) :
    CoreCompactSpace X :=
  coreCompactSpace_of_isOpenEmbedding OnePoint.isOpenEmbedding_coe

/-- A closed compact enlargement of the complement of a neighbourhood of infinity
gives a compact neighbourhood inside it. -/
theorem coreCompactSpace_onePoint_of_enlargement [CoreCompactSpace X]
    (h : ∀ K : Set X, IsClosed K → IsCompact K →
      ∃ L : Set X, IsClosed L ∧ IsCompact L ∧ K ⊆ interior L) :
    CoreCompactSpace (OnePoint X) where
  exists_wayBelowOpen U ho p hp := by
    induction p using OnePoint.rec with
    | coe x =>
      obtain ⟨V, hv, hx, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _
        (ho.preimage OnePoint.continuous_coe) x hp
      exact ⟨_, OnePoint.isOpen_image_coe.mpr hv, mem_image_of_mem _ hx,
        WayBelowOpen.mono subset_rfl (hw.image OnePoint.continuous_coe)
          (image_preimage_subset _ U)⟩
    | infty =>
      obtain ⟨hk, hkc⟩ := (OnePoint.isOpen_iff_of_mem hp).mp ho
      obtain ⟨L, hl, hlc, hsub⟩ := h _ hk hkc
      let i : X → OnePoint X := (↑)
      have hK : IsCompact (i '' interior L)ᶜ :=
        (OnePoint.isOpen_image_coe.mpr isOpen_interior).isClosed_compl.isCompact
      have hku : (i '' interior L)ᶜ ⊆ U := by
        intro q hq
        induction q using OnePoint.rec with
        | infty => exact hp
        | coe y =>
          by_contra hy
          exact hq ⟨y, hsub hy, rfl⟩
      have hvk : (i '' L)ᶜ ⊆ (i '' interior L)ᶜ :=
        compl_subset_compl.mpr (image_mono interior_subset)
      refine ⟨_, OnePoint.isOpen_compl_image_coe.mpr ⟨hl, hlc⟩,
        OnePoint.infty_notMem_image_coe, hvk.trans hku, fun 𝒰 hopen hc ↦ ?_⟩
      obtain ⟨ℱ, hsub, hfin, hcov⟩ := hK.elim_finite_subcover_image hopen
        (by simpa only [sUnion_eq_biUnion] using hku.trans hc)
      exact ⟨ℱ, hsub, hfin, hvk.trans (by simpa only [sUnion_eq_biUnion] using hcov)⟩

/-- Core-compactness passes to the one-point compactification of a compact space. -/
theorem coreCompactSpace_onePoint_of_compact [CompactSpace X] [CoreCompactSpace X] :
    CoreCompactSpace (OnePoint X) :=
  coreCompactSpace_onePoint_of_enlargement fun _ _ _ ↦
    ⟨univ, isClosed_univ, isCompact_univ, by simp⟩

/-- Core-compactness passes to the one-point compactification of a KC space. -/
theorem coreCompactSpace_onePoint_of_kc [KCSpace X] [CoreCompactSpace X] :
    CoreCompactSpace (OnePoint X) := by
  have : T1Space X := ⟨fun _ ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  have : WellFilteredSpace X := wellFilteredSpace_of_kcSpace
  have : LocallyCompactSpace X := locallyCompactSpace_of_wellFiltered_of_coreCompact
  apply coreCompactSpace_onePoint_of_enlargement
  intro K _ hk
  obtain ⟨L, hl, hsub⟩ := exists_compact_superset hk
  exact ⟨L, KCSpace.isClosed_of_isCompact L hl, hl, hsub⟩

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.CoreCompactPower
section _Consolidated_009

/-!
# Core-compactness of countable powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem compact_iff_wayBelowOpen_self {S : Set X} : IsCompact S ↔ WayBelowOpen S S := by
  classical
  constructor
  · intro hs
    refine ⟨subset_rfl, fun 𝒰 ho hc ↦ ?_⟩
    obtain ⟨F, hF, hf, h⟩ := hs.elim_finite_subcover_image ho
      (by simpa only [sUnion_eq_biUnion] using hc)
    exact ⟨F, hF, hf, by simpa only [sUnion_eq_biUnion] using h⟩
  · intro h
    apply isCompact_of_finite_subcover
    intro ι U ho hc
    obtain ⟨F, hF, hf, hsub⟩ := h.2 (range U)
      (by rintro _ ⟨i, rfl⟩; exact ho i) (by rwa [sUnion_range])
    choose f hfe using fun A : F ↦ hF A.property
    have : Finite F := hf.to_subtype
    refine ⟨(finite_range f).toFinset, fun x hx ↦ ?_⟩
    obtain ⟨B, hb, hxb⟩ := hsub hx
    exact mem_iUnion₂.mpr ⟨f ⟨B, hb⟩, by simp, by rwa [hfe]⟩

private theorem wayBelowOpen_cylinder [CompactSpace X] {U V : ℕ → Set X}
    (s : Finset ℕ) (h : ∀ i ∈ s, WayBelowOpen (V i) (U i)) :
    WayBelowOpen ((s : Set ℕ).pi V) ((s : Set ℕ).pi U) := by
  induction s using Finset.induction_on with
  | empty =>
    simpa using (compact_iff_wayBelowOpen_self.mp
      (show IsCompact (univ : Set (ℕ → X)) from isCompact_univ))
  | @insert i s hi ih =>
    let f : (ℕ → X) × X → (ℕ → X) := fun p ↦ Function.update p.1 i p.2
    have hprod := (ih fun j hj ↦ h j (Finset.mem_insert_of_mem hj)).prod
      (h i (Finset.mem_insert_self i s))
    refine WayBelowOpen.mono ?_ (hprod.image (show Continuous f from continuous_update i)) ?_
    · intro x hx
      exact ⟨(x, x i), ⟨fun j hj ↦ hx j (Finset.mem_insert_of_mem hj),
        hx i (Finset.mem_insert_self i s)⟩, Function.update_eq_self i x⟩
    · rintro _ ⟨⟨x, y⟩, ⟨hx, hy⟩, rfl⟩ j hj
      rcases Finset.mem_insert.mp hj with rfl | hj
      · simpa [f] using hy
      · simpa [f, Function.update_of_ne (ne_of_mem_of_not_mem hj hi)] using hx j hj

/-- A countable power is core-compact exactly for compact core-compact factors. -/
theorem coreCompactSpace_pi_nat_iff :
    CoreCompactSpace (ℕ → X) ↔ CoreCompactSpace X ∧ CompactSpace X := by
  constructor
  · intro h
    refine ⟨coreCompactSpace_of_retract (fun x _ ↦ x) (Function.eval 0)
      (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) (fun _ ↦ rfl), ?_⟩
    rcases isEmpty_or_nonempty X with _ | hX
    · infer_instance
    obtain ⟨x⟩ := hX
    obtain ⟨V, ho, hx, hw⟩ := h.exists_wayBelowOpen _ isOpen_univ (fun _ ↦ x) trivial
    obtain ⟨_, ⟨U, s, _, rfl⟩, hu, hsub⟩ :=
      (isTopologicalBasis_pi fun _ : ℕ ↦ isTopologicalBasis_opens).exists_subset_of_mem_open hx ho
    obtain ⟨i, hi⟩ := s.finite_toSet.exists_notMem
    refine isCompact_univ_iff.mp (compact_iff_wayBelowOpen_self.mpr
      (WayBelowOpen.mono ?_ (hw.image (continuous_apply i)) (subset_univ _)))
    intro y _
    refine ⟨Function.update (fun _ ↦ x) i y, hsub (fun j hj ↦ ?_), by simp⟩
    rw [Function.update_of_ne (ne_of_mem_of_not_mem hj hi)]
    exact hu j hj
  · rintro ⟨h, _⟩
    refine ⟨fun W ho x hx ↦ ?_⟩
    obtain ⟨_, ⟨U, s, hu, rfl⟩, hxu, hsub⟩ :=
      (isTopologicalBasis_pi fun _ : ℕ ↦ isTopologicalBasis_opens).exists_subset_of_mem_open hx ho
    choose! V hv hxv hw using fun i (hi : i ∈ s) ↦
      h.exists_wayBelowOpen (U i) (hu i hi) (x i) (hxu i hi)
    exact ⟨_, isOpen_set_pi s.finite_toSet hv, hxv,
      WayBelowOpen.mono subset_rfl (wayBelowOpen_cylinder s hw) hsub⟩

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.GoSpaceAndStronglyParacompact
section _Consolidated_010

/-!
# Values on the doubled ultrafilter space

The space `βℕ` with a free ultrafilter doubled has a basis of compact open sets, is not
`k₂`-Hausdorff and is not weak Hausdorff.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.SatV1

section DoubleUltrafilter

open DoubleUltrafilter

/-- `βℕ` has a basis of compact open sets: the clopen sets of a compact totally disconnected
Hausdorff space. -/
theorem prespectral_ultrafilter : PrespectralSpace (Ultrafilter ℕ) := by
  have : TotallyDisconnectedSpace (Ultrafilter ℕ) := inferInstance
  refine PrespectralSpace.of_isTopologicalBasis (isTopologicalBasis_isClopen) fun U hU => ?_
  exact hU.isClosed.isCompact

/-- Doubling a point of a `T₁` space with a basis of compact open sets keeps that property: a
compact open set of a sheet is compact, and open because sheets are open maps. -/
theorem prespectral_withOrigins {X I : Type*} [TopologicalSpace X] [T1Space X]
    [PrespectralSpace X] {p : X} : PrespectralSpace (WithOrigins X p I) := by
  refine PrespectralSpace.of_isTopologicalBasis
    (B := {s | ∃ (i : I) (U : Set X), IsOpen U ∧ IsCompact U ∧ s = WithOrigins.chart i '' U})
    (isTopologicalBasis_of_isOpen_of_nhds ?_ ?_) ?_
  · rintro _ ⟨i, U, hU, -, rfl⟩
    exact WithOrigins.isOpenMap_chart i U hU
  · intro a u ha hu
    obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk a
    obtain ⟨U, ⟨hUo, hUc⟩, hxU, hUsub⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
        (a := x) (show x ∈ WithOrigins.chart i ⁻¹' u from ha)
        (hu.preimage (WithOrigins.continuous_chart i))
    refine ⟨WithOrigins.chart i '' U, ⟨i, U, hUo, hUc, rfl⟩, ⟨x, hxU, rfl⟩, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    exact hUsub hy
  · rintro _ ⟨i, U, -, hU, rfl⟩
    exact hU.image (WithOrigins.continuous_chart i)

/-- The doubled ultrafilter space has a basis of compact open sets. -/
theorem doubleUltrafilter_prespectralSpace : PrespectralSpace Space := by
  have := prespectral_ultrafilter
  exact prespectral_withOrigins

/-- The doubled point is a limit of the other points. -/
theorem nhdsNE_neBot : (𝓝[≠] point).NeBot := by
  apply mem_closure_iff_nhdsWithin_neBot.mp
  refine closure_mono ?_ (denseRange_pure point)
  exact fun _ hx he ↦ point_notMem_range_pure (he ▸ hx)

/-- The two sheets of the doubled ultrafilter space are two continuous maps from the compact
Hausdorff space `βℕ` whose coincidence set is the complement of the doubled point, which is not
closed. -/
theorem doubleUltrafilter_not_kTwoHausdorff : ¬CompactTests.KTwoHausdorff Space := by
  intro h
  have := nhdsNE_neBot
  have hc := h.out (Ultrafilter ℕ) (WithOrigins.chart false : Ultrafilter ℕ → Space)
    (WithOrigins.chart true) (WithOrigins.continuous_chart false)
    (WithOrigins.continuous_chart true)
  have heq : {x | (WithOrigins.chart false : Ultrafilter ℕ → Space) x =
      WithOrigins.chart true x} = {point}ᶜ := by
    ext x
    simp only [mem_ofPred_eq, WithOrigins.chart_apply, WithOrigins.mk_eq_mk_iff, true_and,
      mem_compl_iff, mem_singleton_iff]
    constructor
    · intro hx hxp
      exact Bool.false_ne_true (hx hxp)
    · intro hx hxp
      exact absurd hxp hx
  rw [heq, isClosed_compl_iff] at hc
  exact this.ne ((isOpen_singleton_iff_punctured_nhds _).1 hc)

/-- The image of one sheet is not closed: it is missed by the other copy of the doubled point,
which lies in its closure. -/
theorem doubleUltrafilter_not_weakHausdorffSpace : ¬WeakHausdorffSpace Space := by
  intro h
  have := nhdsNE_neBot
  have hc := h.out (Ultrafilter ℕ) (WithOrigins.chart false : Ultrafilter ℕ → Space)
    (WithOrigins.continuous_chart false)
  have hm : (WithOrigins.origin true : Space) ∈ closure (range (WithOrigins.chart false)) :=
    WithOrigins.origin_mem_closure
      ((WithOrigins.isOpen_range_chart false).mem_nhds ⟨_, rfl⟩) true
  rw [hc.closure_eq] at hm
  have := WithOrigins.origin_mem_range_chart_iff.1 hm
  exact Bool.false_ne_true this.symm

end DoubleUltrafilter

section GeneralizedOrdered

variable {X : Type*} [TopologicalSpace X]

/-- In a generalized ordered space the open rays are open: a convex neighbourhood of `x`
avoiding `b` cannot reach past `b`. -/
theorem isOpen_Iio_of_convex_nhds [LinearOrder X] [T1Space X]
    (ho : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U) (b : X) :
    IsOpen (Iio b) := by
  refine isOpen_iff_mem_nhds.2 fun x hx => ?_
  obtain ⟨V, hV, hVc, hVU⟩ := ho x {b}ᶜ (isOpen_compl_singleton.mem_nhds (ne_of_lt hx))
  refine Filter.mem_of_superset hV fun y hy => ?_
  by_contra hyb
  have hby : b ≤ y := not_lt.1 hyb
  have hbV : b ∈ V := hVc.out (mem_of_mem_nhds hV) hy ⟨hx.le, hby⟩
  exact hVU hbV rfl

/-- The dual statement for the upper rays. -/
theorem isOpen_Ioi_of_convex_nhds [LinearOrder X] [T1Space X]
    (ho : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U) (b : X) :
    IsOpen (Ioi b) := by
  refine isOpen_iff_mem_nhds.2 fun x hx => ?_
  obtain ⟨V, hV, hVc, hVU⟩ := ho x {b}ᶜ (isOpen_compl_singleton.mem_nhds (ne_of_gt hx))
  refine Filter.mem_of_superset hV fun y hy => ?_
  by_contra hyb
  have hby : y ≤ b := not_lt.1 hyb
  have hbV : b ∈ V := hVc.out hy (mem_of_mem_nhds hV) ⟨hby, hx.le⟩
  exact hVU hbV rfl

/-- A connected generalized ordered space with two points has a cut point. -/
theorem hasCutPoint_of_generalizedOrdered [GeneralizedOrderedSpace X] [PreconnectedSpace X]
    (hne : ¬Subsingleton X) : HasCutPoint X := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hne
  obtain ⟨o, ho⟩ := GeneralizedOrderedSpace.out (X := X)
  let _ := o
  have hIio := isOpen_Iio_of_convex_nhds ho
  have hIoi := isOpen_Ioi_of_convex_nhds ho
  -- no two points are consecutive, otherwise the two rays separate the space
  have hdense : ∀ a b : X, a < b → ∃ p, a < p ∧ p < b := by
    intro a b hab
    by_contra hno
    have hno' : ∀ x, ¬(a < x ∧ x < b) := fun x hx => hno ⟨x, hx⟩
    have h := PreconnectedSpace.isPreconnected_univ (α := X)
    have hcov : (univ : Set X) ⊆ Iio b ∪ Ioi a := fun x _ => by
      by_cases hx : x < b
      · exact Or.inl hx
      · refine Or.inr ?_
        by_contra hxa
        exact hx (lt_of_le_of_lt (not_lt.1 hxa) hab)
    obtain ⟨x, -, hx1, hx2⟩ := h (Iio b) (Ioi a) (hIio b) (hIoi a) hcov ⟨a, trivial, hab⟩
      ⟨b, trivial, hab⟩
    exact hno' x ⟨hx2, hx1⟩
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  have hbetween : ∃ p : X, (∃ x, x < p) ∧ (∃ y, p < y) := by
    rcases lt_or_gt_of_ne hab with h | h
    · obtain ⟨p, hap, hpb⟩ := hdense a b h
      exact ⟨p, ⟨a, hap⟩, ⟨b, hpb⟩⟩
    · obtain ⟨p, hap, hpb⟩ := hdense b a h
      exact ⟨p, ⟨b, hap⟩, ⟨a, hpb⟩⟩
  obtain ⟨p, ⟨x, hx⟩, ⟨y, hy⟩⟩ := hbetween
  refine ⟨p, fun hpc => ?_⟩
  have hcov : ({p}ᶜ : Set X) ⊆ Iio p ∪ Ioi p := fun z hz => by
    rcases lt_trichotomy z p with h | h | h
    · exact Or.inl h
    · exact absurd h hz
    · exact Or.inr h
  obtain ⟨z, -, hz1, hz2⟩ := hpc (Iio p) (Ioi p) (hIio p) (hIoi p) hcov
    ⟨x, ne_of_lt hx, hx⟩ ⟨y, ne_of_gt hy, hy⟩
  exact lt_asymm hz1 hz2

end GeneralizedOrdered

end TopologyByExample.SatV1

end

end _Consolidated_010
