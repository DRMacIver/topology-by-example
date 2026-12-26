/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.Resolved.Sobrification
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Completely normal core-compact spaces are locally compact

Let `X` be completely normal and core-compact. The sobrification `Y` of `X` is locally compact, and
in the specialization order of `Y` the points below a given point form a chain. Let `x` be a point
of `X` in an open set `U` of `Y`, and take compact neighbourhoods `C₀` and `C₁` of `x` with
`C₀ ⊆ interior C₁` and `C₁ ⊆ U`. Below each minimal point of `C₀` there is exactly one minimal point
of `C₁`, and only finitely many of these points are not in `X`. We replace them by smaller points
of `X` in `U`. The set of the points of `X` above the points obtained in this way is a compact
neighbourhood of `x`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CompletelyNormalCoreCompact

variable {Y : Type} [TopologicalSpace Y]

/-- The minimal points of a set in the specialization order. -/
private def Min (C : Set Y) : Set Y := {m ∈ C | ∀ c ∈ C, m ⤳ c → c ⤳ m}

private theorem exists_min {C : Set Y} (hC : IsCompact C) {y : Y} (hy : y ∈ C) :
    ∃ m ∈ Min C, y ⤳ m := by
  let 𝒮 : Set (Set Y) := {F | ∃ d ∈ C, y ⤳ d ∧ F = closure {d}}
  obtain ⟨_, -, ⟨m, hm, hym, rfl⟩, hmin⟩ := zorn_superset_nonempty 𝒮 (fun c hc hch hne ↦ by
    have hne' : (C ∩ ⋂₀ c).Nonempty := by
      by_contra h
      have hcov : C ⊆ ⋃ F ∈ c, Fᶜ := fun z hz ↦ by
        by_contra hz'
        simp only [mem_iUnion, not_exists, notMem_compl_iff] at hz'
        exact h ⟨z, hz, fun F hF ↦ hz' F hF⟩
      obtain ⟨t, htc, ht, hCt⟩ := hC.elim_finite_subcover_image (b := c) (c := compl)
        (fun F hF ↦ by
          obtain ⟨d, -, -, rfl⟩ := hc hF
          exact isClosed_closure.isOpen_compl) hcov
      have ht' : t.Nonempty := by
        by_contra h'
        rw [not_nonempty_iff_eq_empty.mp h'] at hCt
        simpa using hCt hy
      have : ∃ F ∈ t, ∀ G ∈ t, F ⊆ G := by
        obtain ⟨F, hF, h'⟩ := ht.exists_minimal ht'
        exact ⟨F, hF, fun G hG ↦ ((hch.total (htc hF) (htc hG))).elim id fun hGF ↦ h' hG hGF⟩
      obtain ⟨F, hF, hF'⟩ := this
      obtain ⟨d, hd, -, rfl⟩ := hc (htc hF)
      obtain ⟨G, hG, hdG⟩ := mem_iUnion₂.mp (hCt hd)
      exact hdG (hF' G hG (subset_closure rfl))
    obtain ⟨z, hz, hz'⟩ := hne'
    obtain ⟨F, hF⟩ := hne
    have hzF {G : Set Y} (hG : G ∈ c) : closure {z} ⊆ G := by
      obtain ⟨d, -, -, rfl⟩ := hc hG
      exact closure_minimal (singleton_subset_iff.mpr (hz' _ hG)) isClosed_closure
    refine ⟨closure {z}, ⟨z, hz, ?_, rfl⟩, fun G hG ↦ hzF hG⟩
    obtain ⟨d, -, hyd, rfl⟩ := hc hF
    exact hyd.trans (specializes_iff_mem_closure.mpr (hz' _ hF)))
    (closure {y}) ⟨y, hy, specializes_rfl, rfl⟩
  refine ⟨m, ⟨hm, fun c hc hmc ↦ ?_⟩, hym⟩
  have h1 : closure {c} ⊆ closure {m} := closure_minimal
    (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp hmc)) isClosed_closure
  exact specializes_iff_mem_closure.mpr
    (hmin ⟨c, hc, hym.trans hmc, rfl⟩ h1 (subset_closure rfl))

/-- The separation property that a completely normal space transfers to its sobrification. -/
private def Sep (Y : Type) [TopologicalSpace Y] : Prop := ∀ G H : Set Y, IsOpen G → IsOpen H →
  ∃ A B : Set Y, IsOpen A ∧ IsOpen B ∧ Disjoint A B ∧ G \ H ⊆ A ∧ H \ G ⊆ B

private theorem chain (hs : Sep Y) {w y z : Y} (hy : w ⤳ y) (hz : w ⤳ z) : y ⤳ z ∨ z ⤳ y := by
  by_contra! h
  obtain ⟨A, B, hA, hB, hd, h1, h2⟩ := hs (closure {z})ᶜ (closure {y})ᶜ
    isClosed_closure.isOpen_compl isClosed_closure.isOpen_compl
  have hyA : y ∈ A := h1 ⟨fun h' ↦ h.2 (specializes_iff_mem_closure.mpr h'),
    fun h' ↦ h' (subset_closure rfl)⟩
  have hzB : z ∈ B := h2 ⟨fun h' ↦ h.1 (specializes_iff_mem_closure.mpr h'),
    fun h' ↦ h' (subset_closure rfl)⟩
  exact disjoint_left.mp hd (hy.mem_open hA hyA) (hz.mem_open hB hzB)

private theorem exists_nhd (hs : Sep Y) {O : Set Y} (hO : IsOpen O) {y : Y} (hy : y ∈ O) :
    ∃ O' : Set Y, IsOpen O' ∧ y ∈ O' ∧ ∀ w ∈ O', ∀ a, w ⤳ a → ¬y ⤳ a → a ∈ O := by
  obtain ⟨A, B, hA, hB, hd, h1, h2⟩ := hs O (closure {y})ᶜ hO isClosed_closure.isOpen_compl
  refine ⟨A, hA, h1 ⟨hy, fun h ↦ h (subset_closure rfl)⟩, fun w hw a hwa hya ↦ ?_⟩
  by_contra haO
  have haB : a ∈ B := h2 ⟨fun h ↦ hya (specializes_iff_mem_closure.mpr h), haO⟩
  exact disjoint_left.mp hd hw (hwa.mem_open hB haB)

/-- Every nonempty difference of open sets meets the set `R`. -/
private def Strong (R : Set Y) : Prop := ∀ y : Y, y ∉ R → ∀ O : Set Y, IsOpen O → y ∈ O →
  ∃ x ∈ R, x ∈ O ∧ y ⤳ x

private theorem finite_exceptions [T0Space Y] (hs : Sep Y) {R : Set Y} (hR : Strong R)
    {C₀ C₁ : Set Y} (h0 : IsCompact C₀) (h01 : C₀ ⊆ interior C₁) :
    {m | m ∈ Min C₁ ∧ m ∉ R ∧ ∃ y ∈ Min C₀, y ⤳ m}.Finite := by
  by_contra hinf
  let e := Set.Infinite.natEmbedding _ hinf
  choose he1 he2 y hy hye using fun k ↦ (e k).property
  obtain ⟨c, hc, hcy⟩ := h0.exists_mapClusterPt (f := atTop) (u := y)
    (tendsto_principal.mpr (Eventually.of_forall fun k ↦ (hy k).1))
  obtain ⟨z, hz, hcz⟩ := exists_min h0 hc
  obtain ⟨O', hO', hzO', h'⟩ := exists_nhd hs isOpen_interior (h01 hz.1)
  have hf : ∃ᶠ k in atTop, y k ∈ O' :=
    hcy.frequently (hO'.mem_nhds (hcz.mem_open hO' hzO'))
  have hlow (k : ℕ) (hk : y k ∈ O') : z ⤳ (e k).val := by
    by_contra hn
    obtain ⟨x, hxR, hx, hx'⟩ := hR _ (he2 k) _ isOpen_interior (h' _ hk _ (hye k) hn)
    have h1 := (he1 k).2 x (interior_subset hx) hx'
    exact he2 k ((h1.antisymm hx').eq ▸ hxR)
  obtain ⟨k, hk⟩ := hf.exists
  obtain ⟨l, hl, hkl⟩ := (hf.and_eventually (eventually_gt_atTop k)).exists
  have heq : e k = e l := by
    refine Subtype.ext ?_
    rcases chain hs (hlow k hk) (hlow l hl) with h1 | h1
    · exact (h1.antisymm ((he1 k).2 _ (he1 l).1 h1)).eq
    · exact ((h1.antisymm ((he1 l).2 _ (he1 k).1 h1)).eq).symm
  exact hkl.ne (e.injective heq)

/-- The main step. -/
private theorem exists_base [T0Space Y] [LocallyCompactSpace Y] (hs : Sep Y) {R : Set Y}
    (hR : Strong R) {U : Set Y} (hU : IsOpen U) {x : Y} (hx : x ∈ U) :
    ∃ Q ⊆ R ∩ U, IsCompact Q ∧ {v | ∃ q ∈ Q, v ⤳ q} ∈ 𝓝 x := by
  obtain ⟨C₁, hC₁, hC₁U, h1⟩ := local_compact_nhds (hU.mem_nhds hx)
  obtain ⟨C₀, hC₀, hC₀₁, h0⟩ := local_compact_nhds (interior_mem_nhds.mpr hC₁)
  let S : Set Y := {m | m ∈ Min C₁ ∧ m ∉ R ∧ ∃ y ∈ Min C₀, y ⤳ m}
  have hS : S.Finite := finite_exceptions hs hR h0 hC₀₁
  have hz (m : Y) : ∃ z, m ∈ S → z ∈ R ∧ z ∈ U ∧ m ⤳ z := by
    by_cases hm : m ∈ S
    · obtain ⟨z, h⟩ := hR m hm.2.1 U hU (hC₁U hm.1.1)
      exact ⟨z, fun _ ↦ h⟩
    · exact ⟨m, fun h ↦ absurd h hm⟩
  choose z hz using hz
  let Q₀ : Set Y := {m | m ∈ Min C₁ ∧ m ∈ R ∧ ∃ y ∈ Min C₀, y ⤳ m} ∪ z '' S
  have hQ₀ : Q₀ ⊆ R ∩ U := by
    rintro q (h | ⟨m, hm, rfl⟩)
    · exact ⟨h.2.1, hC₁U h.1.1⟩
    · exact ⟨(hz m hm).1, (hz m hm).2.1⟩
  have hbelow {q : Y} (h : q ∈ Q₀) : ∃ y ∈ Min C₀, y ⤳ q := by
    rcases h with h | ⟨m, hm, rfl⟩
    · exact h.2.2
    · obtain ⟨y, hy, hym⟩ := hm.2.2
      exact ⟨y, hy, hym.trans (hz m hm).2.2⟩
  have hq (y : Y) (hy : y ∈ Min C₀) : ∃ q ∈ Min Q₀, y ⤳ q := by
    obtain ⟨m, hm, hym⟩ := exists_min h1 (interior_subset (hC₀₁ hy.1))
    have hfin : (Q₀ ∩ {q | y ⤳ q}).Finite := by
      refine ((finite_singleton m).union (hS.image z)).subset ?_
      rintro q ⟨h | h, hyq⟩
      · refine Or.inl ?_
        rcases chain hs hym hyq with h2 | h2
        · exact ((h2.antisymm (hm.2 _ h.1.1 h2)).eq).symm
        · exact (h2.antisymm (h.1.2 _ hm.1 h2)).eq
      · exact Or.inr h
    obtain ⟨q₀, hq₀, hyq₀⟩ : ∃ q ∈ Q₀, y ⤳ q := by
      by_cases hmR : m ∈ R
      · exact ⟨m, Or.inl ⟨hm, hmR, y, hy, hym⟩, hym⟩
      · have hmS : m ∈ S := ⟨hm, hmR, y, hy, hym⟩
        exact ⟨z m, Or.inr ⟨m, hmS, rfl⟩, hym.trans (hz m hmS).2.2⟩
    obtain ⟨q, hq, -⟩ := exists_min hfin.isCompact (y := q₀) ⟨hq₀, hyq₀⟩
    exact ⟨q, ⟨hq.1.1, fun c hc hqc ↦ hq.2 c ⟨hc, hq.1.2.trans hqc⟩ hqc⟩, hq.1.2⟩
  refine ⟨Min Q₀, fun q h ↦ hQ₀ h.1, ?_, ?_⟩
  · refine isCompact_of_finite_subcover fun {ι} W hW hc ↦ ?_
    have hy (y : Y) : ∃ (i : ι) (O' : Set Y), y ∈ Min C₀ → IsOpen O' ∧ y ∈ O' ∧
        (∀ w ∈ O', ∀ a, w ⤳ a → ¬y ⤳ a → a ∈ W i) ∧ ∃ q ∈ Min Q₀, y ⤳ q ∧ q ∈ W i := by
      by_cases hy : y ∈ Min C₀
      · obtain ⟨q, hq, hyq⟩ := hq y hy
        obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hq)
        obtain ⟨O', h2, h3, h4⟩ := exists_nhd hs (hW i) (hyq.mem_open (hW i) hi)
        exact ⟨i, O', fun _ ↦ ⟨h2, h3, h4, q, hq, hyq, hi⟩⟩
      · obtain ⟨y', hy', -⟩ := exists_min h0 (mem_of_mem_nhds hC₀)
        obtain ⟨q, hq, -⟩ := hq y' hy'
        obtain ⟨i, -⟩ := mem_iUnion.mp (hc hq)
        exact ⟨i, univ, fun h ↦ absurd h hy⟩
    choose i O' hO' using hy
    obtain ⟨t, ht, htf, hCt⟩ := h0.elim_finite_subcover_image (b := Min C₀) (c := O')
      (fun y hy ↦ (hO' y hy).1) fun c hc ↦ by
        obtain ⟨y, hy, hcy⟩ := exists_min h0 hc
        exact mem_biUnion hy (hcy.mem_open (hO' y hy).1 (hO' y hy).2.1)
    classical
    refine ⟨(htf.toFinset).image i, fun q hq' ↦ ?_⟩
    obtain ⟨y', hy', hyq⟩ := hbelow hq'.1
    obtain ⟨y, hyt, hy⟩ := mem_iUnion₂.mp (hCt hy'.1)
    refine mem_iUnion₂.mpr ⟨i y, Finset.mem_image_of_mem _ (htf.mem_toFinset.mpr hyt), ?_⟩
    obtain ⟨-, -, h2, r, hr, hyr, hri⟩ := hO' y (ht hyt)
    by_cases h3 : y ⤳ q
    · have : q = r := by
        rcases chain hs h3 hyr with h4 | h4
        · exact (h4.antisymm (hq'.2 _ hr.1 h4)).eq
        · exact ((h4.antisymm (hr.2 _ hq'.1 h4)).eq).symm
      rwa [this]
    · exact h2 _ hy _ hyq h3
  · filter_upwards [hC₀] with v hv
    obtain ⟨y, hy, hvy⟩ := exists_min h0 hv
    obtain ⟨q, hq, hyq⟩ := hq y hy
    exact ⟨q, hq, hvy.trans hyq⟩

open Sobrification

/-- Every completely normal core-compact space is locally compact. -/
theorem locallyCompactSpace {X : Type} [TopologicalSpace X] [CompletelyNormalSpace X]
    [CoreCompactSpace X] : LocallyCompactSpace X := by
  have : CoreCompactSpace (Sob X) := coreCompactSpace
  have : SoberSpace (Sob X) := {}
  have : LocallyCompactSpace (Sob X) :=
    locallyCompactSpace_of_sober_of_coreCompact
  have hs : Sep (Sob X) := by
    rintro _ _ ⟨G, hG, rfl⟩ ⟨H, hH, rfl⟩
    have h1 : Disjoint (closure (G \ H)) (H \ G) := by
      refine disjoint_left.mpr fun x hx hx' ↦ ?_
      obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx H hH hx'.1
      exact hy'.2 hy
    have h2 : Disjoint (G \ H) (closure (H \ G)) := by
      refine disjoint_left.mpr fun x hx' hx ↦ ?_
      obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx G hG hx'.1
      exact hy'.2 hy
    obtain ⟨A, B, hA, hB, h3, h4, hd⟩ :=
      separatedNhds_iff_disjoint.mpr (completely_normal h1 h2)
    have hsub {G H A : Set X} (hG : IsOpen G) (hA : IsOpen A) (hH : IsOpen H) (h : G \ H ⊆ A) :
        hit G \ hit H ⊆ hit A := by
      rintro C ⟨⟨x, hxC, hxG⟩, hCH⟩
      exact ⟨x, hxC, h ⟨hxG, fun hxH ↦ hCH ⟨x, hxC, hxH⟩⟩⟩
    refine ⟨hit A, hit B, isOpen_hit hA, isOpen_hit hB, disjoint_left.mpr fun C h5 h6 ↦ ?_,
      hsub hG hA hH h3, hsub hH hB hG h4⟩
    obtain ⟨x, -, h7, h8⟩ := C.irred.isPreirreducible A B hA hB h5 h6
    exact disjoint_left.mp hd h7 h8
  have hR : Strong (range (unit : X → Sob X)) := by
    rintro C - _ ⟨O, hO, rfl⟩ ⟨x, hxC, hxO⟩
    exact ⟨unit x, mem_range_self x, (unit_mem_hit hO).mpr hxO,
      specializes_iff.mpr (closure_minimal (singleton_subset_iff.mpr hxC) C.closed)⟩
  refine ⟨fun x n hn ↦ ?_⟩
  obtain ⟨O, hOn, hO, hxO⟩ := mem_nhds_iff.mp hn
  obtain ⟨Q, hQ, hQc, hQx⟩ := exists_base hs hR (isOpen_hit hO) ((unit_mem_hit hO).mpr hxO)
  refine ⟨{v | ∃ q ∈ Q, unit v ⤳ q}, isInducing_unit.continuous.continuousAt.preimage_mem_nhds hQx,
    ?_, ?_⟩
  · rintro v ⟨q, hq, hvq⟩
    exact hOn ((unit_mem_hit hO).mp (hvq.mem_open (isOpen_hit hO) (hQ hq).2))
  · refine isCompact_of_finite_subcover fun {ι} V hV hc ↦ ?_
    obtain ⟨t, ht⟩ := hQc.elim_finite_subcover (fun i ↦ hit (V i)) (fun i ↦ isOpen_hit (hV i))
      fun q hq ↦ by
        obtain ⟨v, rfl⟩ := (hQ hq).1
        obtain ⟨i, hi⟩ := mem_iUnion.mp (hc ⟨_, hq, specializes_rfl⟩)
        exact mem_iUnion.mpr ⟨i, (unit_mem_hit (hV i)).mpr hi⟩
    refine ⟨t, ?_⟩
    rintro v ⟨q, hq, hvq⟩
    obtain ⟨i, hi, hqi⟩ := mem_iUnion₂.mp (ht hq)
    exact mem_iUnion₂.mpr ⟨i, hi, (unit_mem_hit (hV i)).mp
      (hvq.mem_open (isOpen_hit (hV i)) hqi)⟩

/-- There is no completely normal core-compact space that is not locally compact. -/
public theorem op10958 : ¬ FrontierMined.Curated100Frontier10958 := by
  rintro ⟨X, _, _, _, h⟩
  exact h locallyCompactSpace

end TopologyByExample.OpenProblems.Resolved.CompletelyNormalCoreCompact
