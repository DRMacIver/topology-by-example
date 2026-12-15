/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import TopologyByExample.Theorems.ClosedRetracts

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
