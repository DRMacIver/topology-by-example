/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.StoneCechClosedCopies
public import TopologyByExample.Theorems.CompatibleGroupSeparation

/-!
# Sequential compactness and copies of `βℕ`

Establishes a sharp separation threshold for sequentially compact spaces containing a topological
copy of `βℕ` (`Ultrafilter ℕ`):

1. **Obstruction (6 ZFC disproofs)**: No sequentially compact space that is either `KCSpace` or
   `R1Space` (in particular, `RegularSpace`, `CompletelyRegularSpace`, `ZeroDimensionalSpace`,
   `AdmitsTopologicalGroupStructure`, or `KCSquare`) can contain a topological copy of `βℕ`.
   This disproves `TBE-OP-8501, 10569, 10571, 10664, 10666, 10743`.
2. **Sharp witness (3 ZFC proofs)**: The cofinite one-point extension `BetaCofinite` of
   `Ultrafilter ℕ` is `T1Space`, `SeqCompactSpace`, `ContainsBetaNat`,
   `UniqueSequentialLimitsSpace`, and `TotallyPathDisconnectedSpace`.
   This proves `TBE-OP-10210, 10667, 10835`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesBetaSeqCompact

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-! ### Part 1: General obstructions for `KCSpace` and `R1Space` -/

/-- No sequentially compact `KC`-space contains a topological copy of `Ultrafilter ℕ`. -/
theorem not_containsBetaNat_of_kcSpace_seqCompactSpace {X : Type*} [TopologicalSpace X]
    [KCSpace X] [SeqCompactSpace X] : ¬ ContainsBetaNat X := by
  rintro ⟨e, he⟩
  have hclosed : IsClosed (range e) :=
    KCSpace.isClosed_of_isCompact _ (isCompact_range he.continuous)
  obtain ⟨y, _, φ, hφ, hlim⟩ := isSeqCompact_univ (x := fun n : ℕ ↦ e (pure n))
    (fun _ ↦ mem_univ _)
  have hy_range : y ∈ range e :=
    hclosed.mem_of_tendsto hlim (Eventually.of_forall fun k ↦ mem_range_self _)
  obtain ⟨u, rfl⟩ := hy_range
  have hlim_beta : Tendsto (fun k : ℕ ↦ (pure (φ k) : Ultrafilter ℕ)) atTop (𝓝 u) :=
    he.isInducing.tendsto_nhds_iff.mpr hlim
  have hinj : Function.Injective (fun k : ℕ ↦ (pure (φ k) : Ultrafilter ℕ)) :=
    Ultrafilter.pure_injective.comp hφ.injective
  exact StoneCechNaturals.not_injective_of_tendsto hlim_beta hinj

/-- No sequentially compact `R₁`-space contains a topological copy of `Ultrafilter ℕ`. -/
theorem not_containsBetaNat_of_r1Space_seqCompactSpace {X : Type*} [TopologicalSpace X]
    [R1Space X] [SeqCompactSpace X] : ¬ ContainsBetaNat X := by
  rintro ⟨e, he⟩
  obtain ⟨y, _, φ, hφ, hlim⟩ := isSeqCompact_univ (x := fun n : ℕ ↦ e (pure n))
    (fun _ ↦ mem_univ _)
  have hex : ∃ u : Ultrafilter ℕ, Specializes y (e u) := by
    by_contra hno
    push Not at hno
    have hsep : ∀ u : Ultrafilter ℕ, ∃ U V : Set X,
        IsOpen U ∧ IsOpen V ∧ y ∈ U ∧ e u ∈ V ∧ Disjoint U V := fun u ↦ by
      have hdisj : Disjoint (𝓝 y) (𝓝 (e u)) :=
        (specializes_or_disjoint_nhds y (e u)).resolve_left (hno u)
      obtain ⟨U, hUy, V, hVu, hUV⟩ := Filter.disjoint_iff.mp hdisj
      obtain ⟨U', hU'sub, hU'o, hyU'⟩ := mem_nhds_iff.mp hUy
      obtain ⟨V', hV'sub, hV'o, huV'⟩ := mem_nhds_iff.mp hVu
      exact ⟨U', V', hU'o, hV'o, hyU', huV', hUV.mono hU'sub hV'sub⟩
    choose U V hUo hVo hyU huV hUV using hsep
    have hcov : (Set.univ : Set (Ultrafilter ℕ)) ⊆ ⋃ u : Ultrafilter ℕ, e ⁻¹' V u := by
      intro u _
      exact mem_iUnion.mpr ⟨u, huV u⟩
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun u ↦ e ⁻¹' V u)
      (fun u ↦ (hVo u).preimage he.continuous) hcov
    let W : Set X := ⋂ u ∈ t, U u
    have hWo : IsOpen W := isOpen_biInter_finset fun u _ ↦ hUo u
    have hyW : y ∈ W := mem_iInter₂.mpr fun u _ ↦ hyU u
    have hmem : ∀ᶠ k in atTop, e (pure (φ k)) ∈ W := hlim.eventually (hWo.mem_nhds hyW)
    obtain ⟨k, hk⟩ := hmem.exists
    have hcov_k : (pure (φ k) : Ultrafilter ℕ) ∈ ⋃ u ∈ t, e ⁻¹' V u := ht (mem_univ _)
    obtain ⟨u, hut, hku⟩ := mem_iUnion₂.mp hcov_k
    exact Set.disjoint_left.mp (hUV u) (mem_iInter₂.mp hk u hut) hku
  obtain ⟨u, hsp⟩ := hex
  have hlim_u : Tendsto (fun k : ℕ ↦ e (pure (φ k))) atTop (𝓝 (e u)) :=
    hlim.mono_right hsp
  have hlim_beta : Tendsto (fun k : ℕ ↦ (pure (φ k) : Ultrafilter ℕ)) atTop (𝓝 u) :=
    he.isInducing.tendsto_nhds_iff.mpr hlim_u
  have hinj : Function.Injective (fun k : ℕ ↦ (pure (φ k) : Ultrafilter ℕ)) :=
    Ultrafilter.pure_injective.comp hφ.injective
  exact StoneCechNaturals.not_injective_of_tendsto hlim_beta hinj

/-! ### Part 2: Cofinite one-point extension `BetaCofinite` of `Ultrafilter ℕ` -/

/-- Cofinite one-point extension of `Ultrafilter ℕ`: open sets not containing `none` are open in
`Ultrafilter ℕ`, while open sets containing `none` have finite complement in `Ultrafilter ℕ`. -/
structure BetaCofinite where
  /-- Underlying value in `Option (Ultrafilter ℕ)`. -/
  val : Option (Ultrafilter ℕ)

namespace BetaCofinite

instance instTopologicalSpace : TopologicalSpace BetaCofinite where
  IsOpen U :=
    IsOpen {u : Ultrafilter ℕ | BetaCofinite.mk (some u) ∈ U} ∧
    (BetaCofinite.mk none ∈ U → {u : Ultrafilter ℕ | BetaCofinite.mk (some u) ∉ U}.Finite)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h ↦ ?_⟩
    have hsub : {u : Ultrafilter ℕ | BetaCofinite.mk (some u) ∉ U ∩ V} ⊆
        {u : Ultrafilter ℕ | BetaCofinite.mk (some u) ∉ U} ∪
        {u : Ultrafilter ℕ | BetaCofinite.mk (some u) ∉ V} := by
      intro u hu
      simp only [mem_ofPred_eq, mem_inter_iff, not_and_or, mem_union] at hu ⊢
      exact hu
    exact ((hU.2 h.1).union (hV.2 h.2)).subset hsub
  isOpen_sUnion S hS := by
    refine ⟨?_, fun h ↦ ?_⟩
    · have heq : {u : Ultrafilter ℕ | BetaCofinite.mk (some u) ∈ ⋃₀ S} =
          ⋃ U ∈ S, {u : Ultrafilter ℕ | BetaCofinite.mk (some u) ∈ U} := by
        ext u
        simp
      rw [heq]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.mp h
      exact (hS U hUS).2 hU |>.subset fun u hu hmem ↦ hu (mem_sUnion.mpr ⟨U, hUS, hmem⟩)

/-- Canonical inclusion of `Ultrafilter ℕ` into `BetaCofinite`. -/
def ofBeta (u : Ultrafilter ℕ) : BetaCofinite := BetaCofinite.mk (some u)

theorem isOpenEmbedding_ofBeta : IsOpenEmbedding ofBeta := by
  refine ⟨⟨?_, fun u v h ↦ Option.some.inj (BetaCofinite.mk.inj h)⟩, ?_⟩
  · rw [isInducing_iff]
    ext V
    constructor
    · intro hVo
      refine ⟨ofBeta '' V, ⟨?_, fun hnone ↦ by rcases hnone with ⟨u, _, hu⟩; simp [ofBeta] at hu⟩,
        ?_⟩
      · convert hVo using 1
        ext u
        simp [ofBeta]
      · ext u
        simp [ofBeta]
    · rintro ⟨U, hUo, rfl⟩
      exact hUo.1
  · refine ⟨?_, fun h ↦ ?_⟩
    · convert isOpen_univ using 1
      ext u
      simp [ofBeta]
    · rcases h with ⟨u, hu⟩
      simp [ofBeta] at hu

theorem containsBetaNat : ContainsBetaNat BetaCofinite :=
  ⟨ofBeta, isOpenEmbedding_ofBeta.isEmbedding⟩

instance instT1Space : T1Space BetaCofinite := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  rcases x with ⟨_ | u⟩
  · refine ⟨?_, fun h ↦ False.elim (h rfl)⟩
    convert isOpen_univ using 1
    ext u
    simp
  · refine ⟨?_, fun _ ↦ ?_⟩
    · have heq : {v : Ultrafilter ℕ |
          BetaCofinite.mk (some v) ∈ ({BetaCofinite.mk (some u)} : Set BetaCofinite)ᶜ} =
          ({u} : Set (Ultrafilter ℕ))ᶜ := by
        ext v
        simp
      rw [heq]
      exact isClosed_singleton.isOpen_compl
    · have hsub : {v : Ultrafilter ℕ |
          BetaCofinite.mk (some v) ∉ ({BetaCofinite.mk (some u)} : Set BetaCofinite)ᶜ} ⊆ {u} := by
        intro v hv
        simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not] at hv
        exact Option.some.inj (BetaCofinite.mk.inj hv)
      exact (Set.finite_singleton u).subset hsub

/-- Any sequence converging to a point `ofBeta u` in `BetaCofinite` is eventually constant. -/
theorem eventually_eq_of_tendsto_ofBeta {s : ℕ → BetaCofinite} {u : Ultrafilter ℕ}
    (hs : Tendsto s atTop (𝓝 (ofBeta u))) : ∀ᶠ n in atTop, s n = ofBeta u := by
  have hopen : range ofBeta ∈ 𝓝 (ofBeta u) :=
    isOpenEmbedding_ofBeta.isOpen_range.mem_nhds (mem_range_self u)
  have hmem : ∀ᶠ n in atTop, s n ∈ range ofBeta := hs.eventually hopen
  obtain ⟨N, hN⟩ := eventually_atTop.mp hmem
  let g : ℕ → Ultrafilter ℕ := fun n ↦
    match (s (n + N)).val with
    | some v => v
    | none => u
  have hg_eq : ∀ n : ℕ, ofBeta (g n) = s (n + N) := fun n ↦ by
    obtain ⟨v, hv⟩ := hN (n + N) (Nat.le_add_left N n)
    simp only [g, ← hv, ofBeta]
  have hlim_shift : Tendsto (fun n ↦ ofBeta (g n)) atTop (𝓝 (ofBeta u)) := by
    have h1 := hs.comp (tendsto_add_atTop_nat N)
    exact h1.congr fun n ↦ (hg_eq n).symm
  have hlim_beta : Tendsto g atTop (𝓝 u) :=
    isOpenEmbedding_ofBeta.isInducing.tendsto_nhds_iff.mpr hlim_shift
  have _ : ExtremallyDisconnected (Ultrafilter ℕ) :=
    StoneCechNaturals.extremallyDisconnected
  have _ : SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
    SequentiallyDiscreteSpace.of_extremallyDisconnected
  have hev_g : ∀ᶠ n in atTop, g n = u :=
    SequentiallyDiscreteSpace.eventually_eq_of_tendsto g u hlim_beta
  obtain ⟨M, hM⟩ := eventually_atTop.mp hev_g
  refine eventually_atTop.mpr ⟨M + N, fun k hk ↦ ?_⟩
  have hsub : k = (k - N) + N := (Nat.sub_add_cancel (le_trans (Nat.le_add_left N M) hk)).symm
  rw [hsub, ← hg_eq (k - N), hM (k - N) (Nat.le_sub_of_add_le hk)]

instance instSeqCompactSpace : SeqCompactSpace BetaCofinite := by
  classical
  refine ⟨fun s _ ↦ ?_⟩
  by_cases hrep : ∃ x : BetaCofinite, {n : ℕ | s n = x}.Infinite
  · obtain ⟨x, hxinf⟩ := hrep
    have hex : ∀ k : ℕ, ∃ n > k, s n = x := fun k ↦ by
      by_contra hno
      push Not at hno
      have hsub : {n : ℕ | s n = x} ⊆ Set.Iic k := fun n hn ↦ by
        by_contra hgt
        exact hno n (not_le.mp hgt) hn
      exact hxinf ((Set.finite_Iic k).subset hsub)
    let φ : ℕ → ℕ := Nat.rec (Classical.choose (hex 0))
      (fun _ prev ↦ Classical.choose (hex prev))
    have hφ_strict : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦
      (Classical.choose_spec (hex (φ k))).1
    have hφ_eq : ∀ k : ℕ, s (φ k) = x := fun k ↦ by
      cases k with
      | zero => exact (Classical.choose_spec (hex 0)).2
      | succ k => exact (Classical.choose_spec (hex (φ k))).2
    exact ⟨x, mem_univ x, φ, hφ_strict, by simp [Function.comp_def, hφ_eq]⟩
  · push Not at hrep
    -- Every value occurs finitely often; build a strictly monotone injective subsequence.
    have hex : ∀ (k : ℕ) (S : Finset BetaCofinite), ∃ n > k, s n ∉ S := fun k S ↦ by
      have hfin : (⋃ x ∈ S, {n : ℕ | s n = x}).Finite :=
        S.finite_toSet.biUnion fun x _ ↦ hrep x
      have hfin' : ((Set.Iic k) ∪ (⋃ x ∈ S, {n : ℕ | s n = x})).Finite :=
        (Set.finite_Iic k).union hfin
      obtain ⟨n, hn⟩ := (Set.infinite_univ.sdiff hfin').nonempty
      refine ⟨n, ?_, ?_⟩
      · by_contra hle
        exact hn.2 (Or.inl (not_lt.mp hle))
      · intro hnS
        exact hn.2 (Or.inr (mem_iUnion₂.mpr ⟨s n, hnS, rfl⟩))
    let build : ℕ → Σ' (n : ℕ), Finset BetaCofinite :=
      Nat.rec ⟨0, {s 0}⟩ fun _ p ↦
        let m := Classical.choose (hex p.1 p.2)
        ⟨m, insert (s m) p.2⟩
    let φ : ℕ → ℕ := fun k ↦ (build k).1
    have hφ_strict : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦
      (Classical.choose_spec (hex (build k).1 (build k).2)).1
    have hmem_S : ∀ {i j : ℕ}, i ≤ j → s (φ i) ∈ (build j).2 := by
      intro i j hij
      induction j with
      | zero =>
        have hi0 : i = 0 := Nat.eq_zero_of_le_zero hij
        subst hi0
        simp [build, φ]
      | succ j ih =>
        rcases eq_or_lt_of_le hij with rfl | hlt
        · exact Finset.mem_insert_self _ _
        · exact Finset.mem_insert_of_mem (ih (Nat.lt_succ_iff.mp hlt))
    have hinj : Function.Injective (s ∘ φ) := by
      intro i j hij
      change s (φ i) = s (φ j) at hij
      rcases lt_trichotomy i j with hlt | rfl | hgt
      · exfalso
        have hnot : s (φ j) ∉ (build (j - 1)).2 := by
          have hj : j = (j - 1) + 1 := by omega
          rw [hj]
          exact (Classical.choose_spec (hex (build (j - 1)).1 (build (j - 1)).2)).2
        have hin : s (φ i) ∈ (build (j - 1)).2 := hmem_S (by omega)
        exact hnot (hij ▸ hin)
      · rfl
      · exfalso
        have hnot : s (φ i) ∉ (build (i - 1)).2 := by
          have hi : i = (i - 1) + 1 := by omega
          rw [hi]
          exact (Classical.choose_spec (hex (build (i - 1)).1 (build (i - 1)).2)).2
        have hin : s (φ j) ∈ (build (i - 1)).2 := hmem_S (by omega)
        exact hnot (hij.symm ▸ hin)
    -- Every injective sequence converges to `mk none`.
    refine ⟨BetaCofinite.mk none, mem_univ _, φ, hφ_strict, ?_⟩
    rw [tendsto_nhds]
    intro U hUo hnoneU
    have hcompl_fin : Uᶜ.Finite := by
      have hsub : Uᶜ ⊆ ofBeta '' {u : Ultrafilter ℕ | ofBeta u ∉ U} := by
        rintro ⟨_ | u⟩ hx
        · exact False.elim (hx hnoneU)
        · exact ⟨u, hx, rfl⟩
      exact ((hUo.2 hnoneU).image ofBeta).subset hsub
    have hpre_fin : ((s ∘ φ) ⁻¹' Uᶜ).Finite := hcompl_fin.preimage hinj.injOn
    obtain ⟨M, hM⟩ := hpre_fin.bddAbove
    refine eventually_atTop.mpr ⟨M + 1, fun k hk ↦ ?_⟩
    by_contra hnotU
    have hle : k ≤ M := hM hnotU
    omega

theorem uniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace BetaCofinite where
  eq_of_tendsto := fun {s a b} ha hb ↦ by
    rcases a with ⟨_ | u⟩ <;> rcases b with ⟨_ | v⟩
    · rfl
    · have hev := eventually_eq_of_tendsto_ofBeta hb
      have hopen : ({ofBeta v} : Set BetaCofinite)ᶜ ∈ 𝓝 (BetaCofinite.mk none) :=
        isClosed_singleton.isOpen_compl.mem_nhds (by simp [ofBeta])
      obtain ⟨n, hn1, hn2⟩ := (hev.and (ha.eventually hopen)).exists
      exact False.elim (hn2 hn1)
    · have hev := eventually_eq_of_tendsto_ofBeta ha
      have hopen : ({ofBeta u} : Set BetaCofinite)ᶜ ∈ 𝓝 (BetaCofinite.mk none) :=
        isClosed_singleton.isOpen_compl.mem_nhds (by simp [ofBeta])
      obtain ⟨n, hn1, hn2⟩ := (hev.and (hb.eventually hopen)).exists
      exact False.elim (hn2 hn1)
    · have heva := eventually_eq_of_tendsto_ofBeta ha
      have hevb := eventually_eq_of_tendsto_ofBeta hb
      obtain ⟨n, hna, hnb⟩ := (heva.and hevb).exists
      exact hna.symm.trans hnb

theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace BetaCofinite where
  eq_of_joined := fun x y ⟨γ⟩ ↦ by
    have hclopen : ∀ u : Ultrafilter ℕ, IsClopen (γ ⁻¹' {ofBeta u}) := fun u ↦ by
      refine ⟨isClosed_singleton.preimage γ.continuous, ?_⟩
      rw [isOpen_iff_mem_nhds]
      intro t ht
      by_contra hnot
      have hne : ∀ n : ℕ, ∃ t' : unitInterval,
          dist t' t < (1 : ℝ) / ((n + 1 : ℕ) : ℝ) ∧ γ t' ≠ ofBeta u := fun n ↦ by
        by_contra hall
        push Not at hall
        apply hnot
        refine Filter.mem_of_superset
          (Metric.ball_mem_nhds t (show (0 : ℝ) < 1 / ((n + 1 : ℕ) : ℝ) by positivity))
          fun t' ht' ↦ ?_
        exact hall t' ht'
      choose seq hdist hne_u using hne
      have htend_I : Tendsto seq atTop (𝓝 t) := by
        rw [Metric.tendsto_atTop]
        intro ε hε
        obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
        refine ⟨N, fun n hn ↦ lt_trans (hdist n) ?_⟩
        exact lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity)
          (by exact_mod_cast Nat.add_le_add_right hn 1)) hN
      have htend_X : Tendsto (fun n ↦ γ (seq n)) atTop (𝓝 (ofBeta u)) := by
        have h1 : Tendsto (γ ∘ seq) atTop (𝓝 (γ t)) :=
          γ.continuous.continuousAt.tendsto.comp htend_I
        simpa [Function.comp_def, show γ t = ofBeta u from ht] using h1
      obtain ⟨n, hn⟩ := (eventually_eq_of_tendsto_ofBeta htend_X).exists
      exact hne_u n hn
    rcases x with ⟨_ | u⟩
    · rcases y with ⟨_ | v⟩
      · rfl
      · have hcl := hclopen v
        have h1 : (1 : unitInterval) ∈ γ ⁻¹' {ofBeta v} := γ.target
        have huniv : γ ⁻¹' {ofBeta v} = univ :=
          isClopen_iff.mp hcl |>.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨1, h1⟩)
        have h0 : (0 : unitInterval) ∈ γ ⁻¹' {ofBeta v} := huniv.symm ▸ mem_univ 0
        have h0' : γ 0 = ofBeta v := h0
        rw [γ.source] at h0'
        exact h0'
    · have hcl := hclopen u
      have h0 : (0 : unitInterval) ∈ γ ⁻¹' {ofBeta u} := γ.source
      have huniv : γ ⁻¹' {ofBeta u} = univ :=
        isClopen_iff.mp hcl |>.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨0, h0⟩)
      have h1 : (1 : unitInterval) ∈ γ ⁻¹' {ofBeta u} := huniv.symm ▸ mem_univ 1
      have h1' : γ 1 = ofBeta u := h1
      rw [γ.target] at h1'
      exact h1'.symm

end BetaCofinite

/-! ### Part 3: Resolution of all 9 `Curated100` open problems -/

/-- `TBE-OP-8501`: no sequentially compact topological group contains `βℕ`. -/
theorem op8501 : ¬ Curated100Frontier8501 := by
  rintro ⟨X, _, hgrp, hbeta, hsc⟩
  have _ : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  exact not_containsBetaNat_of_r1Space_seqCompactSpace hbeta

/-- `TBE-OP-10210`: `BetaCofinite` is `T₁`, sequentially compact, and contains `βℕ`. -/
theorem op10210 : Curated100Frontier10210 :=
  ⟨BetaCofinite, inferInstance, BetaCofinite.containsBetaNat, inferInstance, inferInstance⟩

/-- `TBE-OP-10569`: no sequentially compact `KC`-square space contains `βℕ`. -/
theorem op10569 : ¬ Curated100Frontier10569 := by
  rintro ⟨X, _, hbeta, hkc2, hsc⟩
  obtain ⟨e, he⟩ := hbeta
  let x₀ : X := e (pure 0)
  have _ : KCSpace X := ⟨fun s hs ↦ by
    have hprod : IsClosed (s ×ˢ ({x₀} : Set X)) :=
      hkc2.kc.isClosed_of_isCompact _ (hs.prod isCompact_singleton)
    have heq : s = (fun x : X ↦ (x, x₀)) ⁻¹' (s ×ˢ ({x₀} : Set X)) := by
      ext x
      simp
    rw [heq]
    exact hprod.preimage (continuous_id.prodMk continuous_const)⟩
  exact not_containsBetaNat_of_kcSpace_seqCompactSpace ⟨e, he⟩

/-- `TBE-OP-10571`: no sequentially compact regular space contains `βℕ`. -/
theorem op10571 : ¬ Curated100Frontier10571 := by
  rintro ⟨X, _, hbeta, hreg, hsc⟩
  exact not_containsBetaNat_of_r1Space_seqCompactSpace hbeta

/-- `TBE-OP-10664`: no sequentially compact completely regular space contains `βℕ`. -/
theorem op10664 : ¬ Curated100Frontier10664 := by
  rintro ⟨X, _, hcr, hbeta, hsc⟩
  exact not_containsBetaNat_of_r1Space_seqCompactSpace hbeta

/-- `TBE-OP-10666`: no sequentially compact `KC`-space contains `βℕ`. -/
theorem op10666 : ¬ Curated100Frontier10666 := by
  rintro ⟨X, _, hbeta, hkc, hsc⟩
  exact not_containsBetaNat_of_kcSpace_seqCompactSpace hbeta

/-- `TBE-OP-10667`: `BetaCofinite` is sequentially compact with unique sequential limits and
contains `βℕ`. -/
theorem op10667 : Curated100Frontier10667 :=
  ⟨BetaCofinite, inferInstance, BetaCofinite.containsBetaNat, inferInstance,
    BetaCofinite.uniqueSequentialLimitsSpace⟩

/-- `TBE-OP-10743`: no sequentially compact zero-dimensional space contains `βℕ`. -/
theorem op10743 : ¬ Curated100Frontier10743 := by
  rintro ⟨X, _, hbeta, hsc, hzd⟩
  have _ : RegularSpace X := inferInstance
  exact not_containsBetaNat_of_r1Space_seqCompactSpace hbeta

/-- `TBE-OP-10835`: `BetaCofinite` is sequentially compact, totally path-disconnected, and
contains `βℕ`. -/
theorem op10835 : Curated100Frontier10835 :=
  ⟨BetaCofinite, inferInstance, BetaCofinite.containsBetaNat, inferInstance,
    BetaCofinite.totallyPathDisconnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesBetaSeqCompact
