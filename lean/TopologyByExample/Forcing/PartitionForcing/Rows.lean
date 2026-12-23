/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Avoid
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Partitions of Cantor space and perfect trees

A partition of Cantor space into `ℵ₁` closed sets is coded by a relation between countable
ordinals and finite binary sequences. The points with no neighbourhood covered by countably many
pieces form a perfect set in which every piece is nowhere dense. It follows that there is no such
partition when point-countable families omit points, and that CH fails.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel

variable {K : Set ZFSet.{u}} [TransitiveModel K]

/-- The rows of `R` are disjoint closed sets which cover Cantor space, and they are nowhere dense in
the perfect tree `T`. -/
structure Partitions (K : Set ZFSet.{u}) [TransitiveModel K] (R T : ZFSet.{u}) : Prop where
  mem : R ∈ K
  sub : R ⊆ ZFSet.prod (aleph1In K) rndBinSeqs
  cover : ∀ x ∈ K, IsPoint x → ∃ i ∈ aleph1In K, RowBranch R i x
  uniq : ∀ x ∈ K, IsPoint x → ∀ i j, RowBranch R i x → RowBranch R j x → i = j
  thin : IsThin K (aleph1In K) R T

/-- A partition of Cantor space into `ℵ₁` closed sets gives a perfect tree in which all pieces are
nowhere dense. -/
theorem exists_partitions (h : ClosedPartitionIn K) : ∃ R T, Partitions K R T := by
  obtain ⟨C, hC, ⟨j, hj, hjf, hji⟩, hunc, hne, hpart⟩ := h
  have hB := rndBinSeqs_mem (M := K)
  have h1 := aleph1In_mem (M := K)
  have hX := cantorRealsIn_mem (M := K)
  have hjm {T} (hT : T ∈ C) : ∃ i ∈ aleph1In K, ZFSet.pair T i ∈ j := by
    obtain ⟨i, hi, -⟩ := hjf.2 T hT
    exact ⟨i, (ZFSet.pair_mem_prod.mp (hjf.1 hi)).2, hi⟩
  let R := ZFSet.pairSep (fun i t ↦ ∃ T ∈ C, ZFSet.pair T i ∈ j ∧
    ∀ u ∈ rndBinSeqs.{u}, u ⊆ t → u ∈ T) (aleph1In K) rndBinSeqs.{u}
  have hR : R ∈ K := pairSep_mem (by zfdef) h1 hB
  have hRi {i t} : ZFSet.pair i t ∈ R ↔ i ∈ aleph1In K ∧ t ∈ rndBinSeqs.{u} ∧
      ∃ T ∈ C, ZFSet.pair T i ∈ j ∧ ∀ u ∈ rndBinSeqs.{u}, u ⊆ t → u ∈ T := by
    constructor
    · intro h
      obtain ⟨_, hi, _, ht, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hi, ht, h⟩
    · exact fun ⟨hi, ht, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨i, hi, t, ht, rfl, h⟩
  have hclosed {i t u} (hu : u ∈ rndBinSeqs.{u}) (hut : u ⊆ t) (h : ZFSet.pair i t ∈ R) :
      ZFSet.pair i u ∈ R := by
    obtain ⟨hi, -, T, hT, hTi, h⟩ := hRi.mp h
    exact hRi.mpr ⟨hi, hu, T, hT, hTi, fun v hv hvu ↦ h v hv fun _ hz ↦ hut (hvu hz)⟩
  have hrow {i x} : RowBranch R i x ↔ ∃ T ∈ C, ZFSet.pair T i ∈ j ∧ InTreeBody x T := by
    constructor
    · intro h
      obtain ⟨-, -, T, hT, hTi, -⟩ := hRi.mp (h ∅ empty_mem_rndBinSeqs (ZFSet.empty_subset x))
      refine ⟨T, hT, hTi, fun t ht htx ↦ ?_⟩
      obtain ⟨hi, -, T', hT', hTi', h⟩ := hRi.mp (h t ht htx)
      obtain rfl := hji T hT T' hT' i hi hTi hTi'
      exact h t ht fun _ h ↦ h
    · rintro ⟨T, hT, hTi, h⟩ t ht htx
      exact hRi.mpr ⟨(ZFSet.pair_mem_prod.mp (hjf.1 hTi)).2, ht, T, hT, hTi,
        fun u hu hut ↦ h u hu fun _ hz ↦ htx (hut hz)⟩
  have hpt {x} : x ∈ cantorRealsIn K ↔ x ∈ K ∧ IsPoint x := mem_cantorRealsIn
  have hcover : ∀ x ∈ K, IsPoint x → ∃ i ∈ aleph1In K, RowBranch R i x := fun x hx hp ↦ by
    obtain ⟨T, ⟨hT, hxT⟩, -⟩ := hpart x (hpt.mpr ⟨hx, hp⟩)
    obtain ⟨i, hi, hTi⟩ := hjm hT
    exact ⟨i, hi, hrow.mpr ⟨T, hT, hTi, hxT⟩⟩
  have huniq : ∀ x ∈ K, IsPoint x → ∀ i j, RowBranch R i x → RowBranch R j x → i = j := by
    intro x hx hp i i' hi hi'
    obtain ⟨T, hT, hTi, hxT⟩ := hrow.mp hi
    obtain ⟨T', hT', hTi', hxT'⟩ := hrow.mp hi'
    obtain rfl := (hpart x (hpt.mpr ⟨hx, hp⟩)).unique ⟨hT, hxT⟩ ⟨hT', hxT'⟩
    exact (isFunction_of_isFunc hjf).2 _ _ _ hTi hTi'
  have hdr := definable_rowBranch hR
  let Low (t γ : ZFSet.{u}) := ∀ x ∈ cantorRealsIn K, t ⊆ x → ∃ i ∈ γ, RowBranch R i x
  have hLow : Definable2 K Low := by dsimp only [Low]; zfdef [hdr]
  let T := ZFSet.sep (fun t ↦ ¬∃ γ ∈ aleph1In K, Low t γ) rndBinSeqs.{u}
  have hT : T ∈ K := sep_mem_of_definable (by zfdef [hLow]) hB
  have hTB : T ⊆ rndBinSeqs.{u} := ZFSet.sep_subset
  have ho := isOrdinal_aleph1In (M := K)
  -- Above each node of the tree there are points in all but countably many pieces.
  have key {t} (ht : t ∈ T) {γ} (hγ : γ ∈ aleph1In K) : ∃ x ∈ K, IsPoint x ∧ t ⊆ x ∧
      (∀ u ∈ rndBinSeqs.{u}, u ⊆ x → u ∈ T) ∧ ∀ i ∈ γ, ¬RowBranch R i x := by
    obtain ⟨htB, hnt⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨δ, hδ, hb⟩ := exists_countable_bound (N := K) hB isCountableIn_rndBinSeqs
      (R := fun t γ ↦ (∃ γ ∈ aleph1In K, Low t γ) → Low t γ) (by zfdef [hLow]) fun t _ ↦ by
        by_cases h : ∃ γ ∈ aleph1In K, Low t γ
        · obtain ⟨γ, hγ, h⟩ := h
          exact ⟨γ, hγ, fun _ ↦ h⟩
        · exact ⟨γ, hγ, fun h' ↦ (h h').elim⟩
    obtain ⟨ε, hε, hγε, hδε⟩ : ∃ ε ∈ aleph1In K, γ ⊆ ε ∧ δ ⊆ ε := by
      rcases (ho.mem hγ).mem_trichotomous (ho.mem hδ) with h | rfl | h
      · exact ⟨δ, hδ, (ho.mem hδ).isTransitive _ h, fun _ h ↦ h⟩
      · exact ⟨γ, hγ, fun _ h ↦ h, fun _ h ↦ h⟩
      · exact ⟨γ, hγ, fun _ h ↦ h, (ho.mem hγ).isTransitive _ h⟩
    have hn : ¬Low t ε := fun h ↦ hnt ⟨ε, hε, h⟩
    dsimp only [Low] at hn
    push Not at hn
    obtain ⟨x, hx, htx, hxε⟩ := hn
    refine ⟨x, (hpt.mp hx).1, (hpt.mp hx).2, htx, fun u hu hux ↦ ?_, fun i hi ↦ hxε i (hγε hi)⟩
    refine ZFSet.mem_sep.mpr ⟨hu, fun hl ↦ ?_⟩
    obtain ⟨η, hη, h⟩ := hb u hu
    obtain ⟨i, hi, hix⟩ := h hl x hx hux
    exact hxε i (hδε ((ho.mem hδ).isTransitive _ hη hi)) hix
  have hsucc {i} (hi : i ∈ aleph1In K) : insert i i ∈ aleph1In K :=
    isLimitOrdinal_aleph1In.2.2 i hi
  refine ⟨R, T, hR, fun z hz ↦ ?_, hcover, huniq, ⟨hT, hTB, ?_, ?_, ?_⟩, fun i hi t ht ↦ ?_⟩
  · obtain ⟨i, hi, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩
  · refine ZFSet.mem_sep.mpr ⟨empty_mem_rndBinSeqs, fun ⟨γ, hγ, hl⟩ ↦ hunc ?_⟩
    have hsub : ∀ T ∈ C, ∃ i ∈ γ, ZFSet.pair T i ∈ j := fun T hT ↦ by
      obtain ⟨x, hx, hxT⟩ := hne T hT
      obtain ⟨i, hi, hix⟩ := hl x hx (ZFSet.empty_subset x)
      obtain ⟨T', hT', hTi, hxT'⟩ := hrow.mp hix
      obtain rfl := (hpart x hx).unique ⟨hT, hxT⟩ ⟨hT', hxT'⟩
      exact ⟨i, hi, hTi⟩
    have hγK := trans h1 hγ
    refine hasInjectionIn_trans hC hγK omega_mem ⟨j, hj, ⟨fun z hz ↦ ?_, hjf.2⟩,
      fun a ha b hb i hi ↦ hji a ha b hb i (ho.isTransitive _ hγ hi)⟩
      (isCountableIn_of_mem_aleph1In hγ)
    obtain ⟨T, hT, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hjf.1 hz)
    obtain ⟨i', hi', h⟩ := hsub T hT
    obtain rfl := (isFunction_of_isFunc hjf).2 _ _ _ h hz
    exact ZFSet.pair_mem_prod.mpr ⟨hT, hi'⟩
  · intro t ht u hu hut
    have huB : u ∈ rndBinSeqs.{u} := prefix_mem_rndBinSeqs (hTB ht) hu hut
    refine ZFSet.mem_sep.mpr ⟨huB, fun ⟨γ, hγ, hl⟩ ↦ (ZFSet.mem_sep.mp ht).2 ⟨γ, hγ, ?_⟩⟩
    exact fun x hx htx ↦ hl x hx fun _ hz ↦ htx (hut hz)
  · intro t ht
    obtain ⟨x, hx, hxp, htx, hxT, -⟩ := key ht (γ := ∅)
      (omega_subset_alephNatIn 1 ZFSet.omega_zero)
    obtain ⟨i, hi, hix⟩ := hcover x hx hxp
    obtain ⟨y, hy, hyp, hty, hyT, hyi⟩ := key ht (hsucc hi)
    have hxy : x ≠ y := fun h ↦ hyi i (ZFSet.mem_insert _ _) (h ▸ hix)
    obtain ⟨v, hv, hvx, hvy⟩ : ∃ v ∈ rndBinSeqs.{u}, v ⊆ x ∧ ¬v ⊆ y := by
      by_contra! h
      exact hxy (point_eq hxp hyp h)
    obtain ⟨n, hn, -⟩ := node_isFunc hv
    obtain ⟨w, hw, hwy, hnw, htw⟩ := exists_node_above hyp (hTB ht) n
    obtain ⟨v', hv', hvx', hnv', htv'⟩ := exists_node_above hxp (hTB ht) n
    have hxf := isFunction_of_isFunc hxp
    have hyf := isFunction_of_isFunc hyp
    have hvv : v ⊆ v' := node_subset hxf hv hvx hvx' (hn ▸ hnv')
    refine split_of_incomparable (fun v hv w hw hwv ↦ ?_) hTB (hTB ht) (hxT v' hv' hvx')
      (hyT w hw hwy) (node_subset hxf (hTB ht) htx hvx' htv')
      (node_subset hyf (hTB ht) hty hwy htw) (fun h ↦ hvy fun _ hz ↦ hwy (h (hvv hz)))
      fun h ↦ hvy ?_
    · refine ZFSet.mem_sep.mpr ⟨hw, fun ⟨γ, hγ, hl⟩ ↦ (ZFSet.mem_sep.mp hv).2 ⟨γ, hγ, ?_⟩⟩
      exact fun x hx htx ↦ hl x hx fun _ hz ↦ htx (hwv hz)
    · exact fun _ hz ↦ hwy (node_subset hxf hv hvx (fun _ hz ↦ hvx' (h hz)) (hn ▸ hnw) hz)
  · obtain ⟨x, hx, hxp, htx, hxT, hxi⟩ := key ht (hsucc hi)
    have hn := hxi i (ZFSet.mem_insert _ _)
    simp only [RowBranch, not_forall] at hn
    obtain ⟨u, hu, hux, hiu⟩ := hn
    rcases node_comparable (isFunction_of_isFunc hxp) (hTB ht) hu htx hux with h | h
    · exact ⟨u, hxT u hu hux, h, hiu⟩
    · exact ⟨t, ht, fun _ h ↦ h, fun h' ↦ hiu (hclosed hu h h')⟩

/-- The continuum hypothesis fails when point-countable families omit points. -/
theorem Avoiding.not_ch (h : Avoiding K) : ¬CHIn K := by
  intro hCH
  have hB := rndBinSeqs_mem (M := K)
  have h1 := aleph1In_mem (M := K)
  have hX := cantorRealsIn_mem (M := K)
  obtain ⟨j, hj, hjf, hji⟩ := hasInjectionIn_trans hX (powersetIn_mem omega_mem) h1
    hasInjectionIn_cantorRealsIn_powerset_omega hCH
  let R := ZFSet.pairSep (fun i t ↦ ∃ x ∈ cantorRealsIn K, ZFSet.pair x i ∈ j ∧ t ⊆ x)
    (aleph1In K) rndBinSeqs.{u}
  have hR : R ∈ K := pairSep_mem (by zfdef) h1 hB
  have hRi {i t} : ZFSet.pair i t ∈ R ↔ i ∈ aleph1In K ∧ t ∈ rndBinSeqs.{u} ∧
      ∃ x ∈ cantorRealsIn K, ZFSet.pair x i ∈ j ∧ t ⊆ x := by
    constructor
    · intro h
      obtain ⟨_, hi, _, ht, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hi, ht, h⟩
    · exact fun ⟨hi, ht, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨i, hi, t, ht, rfl, h⟩
  have hpt {x} : x ∈ cantorRealsIn K ↔ x ∈ K ∧ IsPoint x := mem_cantorRealsIn
  have hrow {i x} (hx : IsPoint x) (h : RowBranch R i x) : ZFSet.pair x i ∈ j := by
    obtain ⟨hi, -, y, hy, hyi, -⟩ := hRi.mp (h ∅ empty_mem_rndBinSeqs (ZFSet.empty_subset x))
    refine point_eq hx (hpt.mp hy).2 (fun t ht htx ↦ ?_) ▸ hyi
    obtain ⟨-, -, y', hy', hyi', hty⟩ := hRi.mp (h t ht htx)
    exact hji y hy y' hy' i hi hyi hyi' ▸ hty
  have hbranch {i x} (hx : x ∈ cantorRealsIn K) (h : ZFSet.pair x i ∈ j) : RowBranch R i x :=
    fun t ht htx ↦ hRi.mpr ⟨(ZFSet.pair_mem_prod.mp (hjf.1 h)).2, ht, x, hx, h, htx⟩
  have hpc : PointCountable K (aleph1In K) R := by
    refine ⟨fun i hi t ht s hs hst hit ↦ ?_, fun x hx hxp ↦ ?_⟩
    · obtain ⟨-, -, x, hx, hxi, htx⟩ := hRi.mp hit
      exact hRi.mpr ⟨hi, hs, x, hx, hxi, fun _ hz ↦ htx (hst hz)⟩
    · obtain ⟨i, hi, -⟩ := hjf.2 x (hpt.mpr ⟨hx, hxp⟩)
      have hi1 := (ZFSet.pair_mem_prod.mp (hjf.1 hi)).2
      have hiK := trans h1 hi1
      refine ⟨ZFSet.prod ZFSet.omega {i}, prod_mem omega_mem (singleton_mem hiK),
        ⟨fun z hz ↦ ?_, fun n hn ↦ ⟨i, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
          fun k hk ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hk).2⟩⟩, fun k _ hk ↦ ?_⟩
      · obtain ⟨n, hn, k, hk, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hk ▸ hi1⟩
      · obtain rfl := (isFunction_of_isFunc hjf).2 _ _ _ hi (hrow hxp hk)
        exact ⟨∅, ZFSet.omega_zero, ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.omega_zero, ZFSet.mem_singleton.mpr rfl⟩⟩
  have hthin : IsThin K (aleph1In K) R rndBinSeqs.{u} := by
    refine ⟨rndBinSeqs_isSacksTree, fun i hi t ht ↦ ?_⟩
    have h0 := snoc_mem_rndBinSeqs ht empty_mem_zfNat_two
    have h1 := snoc_mem_rndBinSeqs ht one_mem_zfNat_two
    have hsub (b : ZFSet.{u}) : t ⊆ snoc t b := fun _ h ↦ mem_snoc.mpr (.inr h)
    by_cases h : ZFSet.pair i (snoc t ∅) ∈ R
    · refine ⟨_, h1, hsub _, fun h' ↦ ?_⟩
      obtain ⟨-, -, x, hx, hxi, hx0⟩ := hRi.mp h
      obtain ⟨-, -, y, hy, hyi, hy1⟩ := hRi.mp h'
      obtain rfl := hji x hx y hy i hi hxi hyi
      exact empty_ne_zfNat_one ((isFunction_of_isFunc (hpt.mp hx).2).2 _ _ _
        (hx0 (mem_snoc.mpr (.inl rfl))) (hy1 (mem_snoc.mpr (.inl rfl))))
    · exact ⟨_, h0, hsub _, h⟩
  obtain ⟨y, hy, hyp, hn⟩ := h R hR hpc ⟨_, hthin⟩
  obtain ⟨i, hi, -⟩ := hjf.2 y (hpt.mpr ⟨hy, hyp⟩)
  exact hn i (ZFSet.pair_mem_prod.mp (hjf.1 hi)).2 (hbranch (hpt.mpr ⟨hy, hyp⟩) hi)

end TopologyByExample.Forcing.PartitionForcing
