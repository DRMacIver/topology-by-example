/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HewittCondensedBernsteinNiemytzki

/-!
# `TopologyByExample.Spaces.SparseTwin041`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.KModifiedHewittCorkscrew
section _Consolidated_001

/-!
# K-modified Hewitt condensed Bernstein–Niemytzki corkscrew

We construct a Urysohn, non-regular, strongly connected, locally path connected (hence arc
connected and locally arc connected), countably metacompact space
`TopologyByExample.KModifiedHewittCorkscrew.Space`.

Inside level `0` of copy `0` of the Hewitt condensation carrier `Point`, take the interior point
`basePt = (0, 0, (0, 2))` and the discrete sequence `seqSet = {(0, 0, (1 / (n + 2), 2)) | n : ℕ}`
converging to `basePt`. First form the regular, locally path connected Hewitt condensation `Base`
whose attachment map enumerates all ordered pairs of points *outside* `seqSet` (so no corkscrew
end is attached to any point of `seqSet`). Then refine the topology of `Base` by declaring
`seqSet` closed (`U` is open iff `U = V ∪ (W \ seqSet)` for `Base`-open `V, W`).

* Being finer than the regular Hausdorff space `Base`, `Space` is Urysohn (`T25Space`).
* `seqSet` is closed in `Space` and does not contain `basePt`, yet every pair of open
  neighbourhoods of `basePt` and `seqSet` meet near `seqPt n` for large `n`, so `Space` is not
  regular.
* Every corkscrew copy with index `i ≠ 0` misses `seqSet` completely and remains continuous into
  `Space`, so every continuous real function is constant on `Space \ seqSet`, and by density of
  `Space \ seqSet` constant on `Space`.
* On `Space \ {basePt}`, `seqSet` is already closed in `Base`, so the subspace topology agrees
  with `Base \ {basePt}` (yielding local path connectedness off `basePt` and countable
  metacompactness via `countablyMetacompactSpace_of_open_of_countablyCompact_compl`). At `basePt`,
  the path component in `W \ seqSet` stays open after adjoining the nearby points of `seqSet`,
  giving a neighbourhood base of open path-connected sets.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.KModifiedHewittCorkscrew

open DoubleJones
open BernsteinNiemytzkiCorkscrew (gluing)
open HewittCondensedBernsteinNiemytzki

/-! ### The converging sequence and off-sequence attachment map -/

/-- The `n`-th point `(1 / (n + 2), 2)` of the sequence in the Niemytzki plane converging to
`(0, 2)`. -/
def seqPt (n : ℕ) : Niemytzki :=
  Niemytzki.ofPlane (1 / ((n : ℝ) + 2), 2)

/-- The sequence `{(1 / (n + 2), 2) | n : ℕ}` inside the Niemytzki plane. -/
def seqNiemytzki : Set Niemytzki := range seqPt

/-- The sequence inside level `0` of copy `0` in `Point`. -/
def seqPoint : Set Point :=
  {x : Point | x.index = 0 ∧ x.level = 0 ∧ x.coord ∈ seqNiemytzki}

/-- Ordinary points outside `seqPoint`. -/
abbrev OffSeq := {x : Point // x ∉ seqPoint}

/-- `basePt` does not lie in `seqPoint`. -/
theorem basePt_notMem_seqPoint : basePt ∉ seqPoint := by
  rintro ⟨-, -, n, hn⟩
  have h1 := congrArg (fun p : Niemytzki ↦ p.toPlane.1) hn
  dsimp only [seqPt, basePt] at h1
  rw [Niemytzki.toPlane_ofPlane (q := (1 / ((n : ℝ) + 2), 2)) (by norm_num),
    Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)] at h1
  have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
  linarith

/-- The complement of `seqPoint` still has cardinality continuum. -/
theorem cardinal_offSeq : #OffSeq = 𝔠 := by
  apply le_antisymm
  · exact (Cardinal.mk_subtype_le _).trans cardinal_point.le
  · calc 𝔠 = #ℝ := Cardinal.mk_real.symm
      _ ≤ #OffSeq := Cardinal.mk_le_of_injective
          (f := fun r : ℝ ↦
            (⟨⟨1, 0, Niemytzki.axisPt r⟩, fun h ↦ one_ne_zero h.1⟩ : OffSeq))
          fun r s h ↦ BernsteinNiemytzkiCorkscrew.axisPt_injective
            (congrArg (fun z : OffSeq ↦ z.val.coord) h)

/-- A fixed bijection enumerating ordered pairs of points outside `seqPoint` by `ℝ`. -/
noncomputable def pairsOffSeq : ℝ ≃ OffSeq × OffSeq :=
  Classical.choice (Cardinal.eq.mp (by
    rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_uzero, cardinal_offSeq,
      Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]))

/-- The attachment map assigning every corkscrew's ends to points outside `seqPoint`. -/
noncomputable def attachOffSeq (i : ℝ) : Point × Point :=
  ((pairsOffSeq i).1.val, (pairsOffSeq i).2.val)

/-- The underlying regular condensed corkscrew before declaring `seqSet` closed. -/
abbrev Base := Condensed attachOffSeq

/-- The sequence `seqPoint` viewed as a subset of `Base`. -/
def seqSet : Set Base := {x : Base | x.toPoint ∈ seqPoint}

private theorem basePt_notMem_seqSet : (⟨basePt⟩ : Base) ∉ seqSet :=
  basePt_notMem_seqPoint

private theorem seqPt_slot (n : ℕ) : gluing.slot 0 (seqPt n) = 0 :=
  slot_of_pos_snd 0 (by
    rw [seqPt, Niemytzki.toPlane_ofPlane (q := (1 / ((n : ℝ) + 2), 2)) (by norm_num)]
    norm_num)

private theorem basePt_slot : gluing.slot 0 (Niemytzki.ofPlane (0, 2)) = 0 :=
  slot_of_pos_snd 0 (by rw [Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)]; norm_num)

private theorem copy_chart_seqPt (n : ℕ) :
    copy attachOffSeq 0 (gluing.chart 0 (seqPt n)) ∈ seqSet := by
  change (⟨0, gluing.slot 0 (seqPt n), seqPt n⟩ : Point) ∈ seqPoint
  rw [seqPt_slot]
  exact ⟨rfl, rfl, n, rfl⟩

private theorem copy_chart_basePt :
    copy attachOffSeq 0 (gluing.chart 0 (Niemytzki.ofPlane (0, 2))) = (⟨basePt⟩ : Base) := by
  apply Condensed.ext
  change (⟨0, gluing.slot 0 (Niemytzki.ofPlane (0, 2)), Niemytzki.ofPlane (0, 2)⟩ : Point) = basePt
  rw [basePt_slot]
  rfl

private theorem copy_avoid_seqSet {i : ℝ} (hi : i ≠ 0) (t : BernsteinNiemytzkiCorkscrew.Space) :
    copy attachOffSeq i t ∉ seqSet := by
  cases t with
  | neg => exact (pairsOffSeq i).2.property
  | pos => exact (pairsOffSeq i).1.property
  | point k w => exact fun h ↦ hi h.1

private theorem isClosed_insert_seqNiemytzki :
    IsClosed (insert (Niemytzki.ofPlane (0, 2)) seqNiemytzki) := by
  have htend : Tendsto seqPt atTop (𝓝 (Niemytzki.ofPlane (0, 2))) := by
    have hplane : Tendsto (fun n : ℕ ↦ ((1 / ((n : ℝ) + 2), (2 : ℝ)) : ℝ × ℝ))
        atTop (𝓝 (0, 2)) := by
      refine Tendsto.prodMk_nhds ?_ tendsto_const_nhds
      have h1 : Tendsto (fun n : ℕ ↦ (n : ℝ) + 2) atTop atTop :=
        tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
      simpa only [Function.comp_def, one_div] using tendsto_inv_atTop_zero.comp h1
    have hcont : ContinuousAt Niemytzki.ofPlane (0, 2) :=
      Niemytzki.continuousAt_ofPlane (by norm_num)
    exact hcont.tendsto.comp hplane
  have hcomp : IsCompact (insert (Niemytzki.ofPlane (0, 2)) seqNiemytzki) := by
    simpa only [seqNiemytzki] using htend.isCompact_insert_range
  exact hcomp.isClosed

private theorem isClosed_insert_seqSet :
    IsClosed (insert (⟨basePt⟩ : Base) seqSet) := by
  have heq : insert (⟨basePt⟩ : Base) seqSet =
      (copy attachOffSeq 0 ∘ gluing.chart 0) ''
        insert (Niemytzki.ofPlane (0, 2)) seqNiemytzki := by
    ext x
    constructor
    · rintro (rfl | hx)
      · exact ⟨Niemytzki.ofPlane (0, 2), mem_insert _ _, copy_chart_basePt⟩
      · obtain ⟨hi, hl, n, hn⟩ := hx
        refine ⟨seqPt n, mem_insert_of_mem _ ⟨n, rfl⟩, ?_⟩
        apply Condensed.ext
        apply Point.ext
        · exact hi.symm
        · change gluing.slot 0 (seqPt n) = x.toPoint.level
          rw [seqPt_slot, hl]
        · exact hn
    · rintro ⟨p, rfl | ⟨n, rfl⟩, rfl⟩
      · exact Or.inl copy_chart_basePt
      · exact Or.inr (copy_chart_seqPt n)
  rw [heq]
  exact (closedEmbedding_chart 0 0).isClosedMap _ isClosed_insert_seqNiemytzki

/-! ### The K-modified space -/

/-- The K-modified Hewitt condensed Bernstein–Niemytzki corkscrew: the underlying set of `Base`
equipped with the finer topology in which `seqSet` is closed. -/
@[ext]
structure Space where
  /-- The underlying point of `Base`. -/
  toBase : Base

private theorem toBase_injective : Function.Injective Space.toBase :=
  fun _ _ h ↦ Space.ext h

noncomputable instance : TopologicalSpace Space where
  IsOpen U := ∃ V W : Set Base, IsOpen V ∧ IsOpen W ∧
    Space.mk ⁻¹' U = V ∪ (W \ seqSet)
  isOpen_univ := ⟨univ, ∅, isOpen_univ, isOpen_empty, by simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    obtain ⟨V₁, W₁, hV₁, hW₁, he₁⟩ := h₁
    obtain ⟨V₂, W₂, hV₂, hW₂, he₂⟩ := h₂
    refine ⟨V₁ ∩ V₂, (V₁ ∩ W₂) ∪ (W₁ ∩ V₂) ∪ (W₁ ∩ W₂),
      hV₁.inter hV₂, ((hV₁.inter hW₂).union (hW₁.inter hV₂)).union (hW₁.inter hW₂), ?_⟩
    rw [preimage_inter, he₁, he₂]
    ext x
    simp only [mem_inter_iff, mem_union, Set.mem_sdiff]
    tauto
  isOpen_sUnion S hS := by
    choose V W hV hW he using fun s : S ↦ hS s.val s.property
    refine ⟨⋃ s : S, V s, ⋃ s : S, W s, isOpen_iUnion hV, isOpen_iUnion hW, ?_⟩
    ext x
    simp only [mem_preimage, mem_sUnion, mem_union, Set.mem_sdiff, mem_iUnion]
    constructor
    · rintro ⟨s, hs, hx⟩
      have hx' : x ∈ V ⟨s, hs⟩ ∪ (W ⟨s, hs⟩ \ seqSet) := he ⟨s, hs⟩ ▸ hx
      rcases hx' with h | ⟨hw, hnot⟩
      · exact Or.inl ⟨⟨s, hs⟩, h⟩
      · exact Or.inr ⟨⟨⟨s, hs⟩, hw⟩, hnot⟩
    · rintro (⟨s, h⟩ | ⟨⟨s, hw⟩, hnot⟩)
      · have hmem : x ∈ Space.mk ⁻¹' s.val := (he s).symm ▸ Or.inl h
        exact ⟨s.val, s.property, hmem⟩
      · have hmem : x ∈ Space.mk ⁻¹' s.val := (he s).symm ▸ Or.inr ⟨hw, hnot⟩
        exact ⟨s.val, s.property, hmem⟩

instance : Nonempty Space := ⟨⟨⟨⟨0, 0, Niemytzki.axisPt 0⟩⟩⟩⟩

instance : Nontrivial Space :=
  ⟨⟨⟨⟨⟨0, 0, Niemytzki.axisPt 0⟩⟩⟩, ⟨⟨⟨0, 1, Niemytzki.axisPt 0⟩⟩⟩,
    fun h ↦ (by norm_num : (0 : ℤ) ≠ 1) (congrArg (fun x ↦ x.toBase.toPoint.level) h)⟩⟩

/-- Open sets in `Space` have the form `V ∪ (W \ seqSet)` for `Base`-open `V, W`. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ ∃ V W : Set Base, IsOpen V ∧ IsOpen W ∧
      Space.mk ⁻¹' U = V ∪ (W \ seqSet) := Iff.rfl

/-- The identity map to `Base` is continuous (the K-modified topology is finer than `Base`). -/
theorem continuous_toBase : Continuous Space.toBase :=
  continuous_def.mpr fun V hV ↦ ⟨V, ∅, hV, isOpen_empty, by ext x; simp⟩

/-- The distinguished base point `(0, 0, (0, 2))` in `Space`. -/
noncomputable def origin : Space := ⟨⟨basePt⟩⟩

/-! ### Separation axioms: Urysohn and not regular -/

/-- Because the topology is finer than the regular Hausdorff space `Base`, `Space` is Urysohn. -/
theorem t25Space : T25Space Space := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hne : x.toBase ≠ y.toBase := fun h ↦ hxy (Space.ext h)
  have hdisj : Disjoint ((𝓝 x.toBase).lift' closure) ((𝓝 y.toBase).lift' closure) :=
    disjoint_lift'_closure_nhds.mpr hne
  exact (tendsto_lift'_closure_nhds continuous_toBase x).disjoint hdisj
    (tendsto_lift'_closure_nhds continuous_toBase y)

/-- `Space` is not regular: `Space.mk '' seqSet` is closed and excludes `origin`, yet every pair
of open neighbourhoods of `origin` and `Space.mk '' seqSet` intersect. -/
theorem not_regularSpace : ¬RegularSpace Space := by
  intro hreg
  have hK_cl : IsClosed (Space.mk '' seqSet) := by
    rw [← isOpen_compl_iff]
    refine ⟨∅, univ, isOpen_empty, isOpen_univ, ?_⟩
    ext x
    simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_image, Space.mk.injEq,
        exists_eq_right, empty_subset, sup_of_le_right, Set.mem_sdiff, mem_univ, true_and]
  have horigin_notMem : origin ∉ Space.mk '' seqSet := by
    rintro ⟨y, hy, heq⟩
    have hyeq : y = ⟨basePt⟩ := congrArg Space.toBase heq
    exact basePt_notMem_seqSet (hyeq ▸ hy)
  obtain ⟨C, hCnhds, hCcl, hCK⟩ :=
    exists_mem_nhds_isClosed_subset (hK_cl.isOpen_compl.mem_nhds horigin_notMem)
  obtain ⟨U, hUC, hUo, horiginU⟩ := mem_nhds_iff.mp hCnhds
  obtain ⟨V₁, V₂, hV₁, hV₂, hUeq⟩ := isOpen_iff.mp hUo
  obtain ⟨W₁, W₂, hW₁, hW₂, hVeq⟩ := isOpen_iff.mp hCcl.isOpen_compl
  have horigin_V : (⟨basePt⟩ : Base) ∈ V₁ ∪ V₂ := by
    have hmem : (⟨basePt⟩ : Base) ∈ V₁ ∪ (V₂ \ seqSet) := hUeq ▸ horiginU
    rcases hmem with h | ⟨h, -⟩
    · exact Or.inl h
    · exact Or.inr h
  have hseq_W₁ : seqSet ⊆ W₁ := by
    intro y hy
    have hyC : Space.mk y ∈ Cᶜ := fun h ↦ hCK h ⟨y, hy, rfl⟩
    have hmem : y ∈ W₁ ∪ (W₂ \ seqSet) := hVeq ▸ hyC
    rcases hmem with h | ⟨-, hnot⟩
    · exact h
    · exact (hnot hy).elim
  let φ : Niemytzki → Base := copy attachOffSeq 0 ∘ gluing.chart 0
  have hφ_cont : Continuous φ := (closedEmbedding_chart 0 0).continuous
  have hopen_V : IsOpen (φ ⁻¹' (V₁ ∪ V₂)) := (hV₁.union hV₂).preimage hφ_cont
  have hbase_mem : Niemytzki.ofPlane (0, 2) ∈ φ ⁻¹' (V₁ ∪ V₂) := by
    simpa [φ, copy_chart_basePt] using horigin_V
  have hplane_nhds : (Niemytzki.ofPlane ⁻¹' (φ ⁻¹' (V₁ ∪ V₂))) ∈ 𝓝 ((0 : ℝ), (2 : ℝ)) :=
    (Niemytzki.continuousAt_ofPlane (by norm_num)).preimage_mem_nhds (hopen_V.mem_nhds hbase_mem)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hplane_nhds
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have hdist_n : dist ((1 / ((n : ℝ) + 2), (2 : ℝ)) : ℝ × ℝ) (0, 2) < ε := by
    rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq, sub_zero,
      abs_of_pos (by positivity)]
    have hle : (1 : ℝ) / ((n : ℝ) + 2) < 1 / ((n : ℝ) + 1) := by
      apply one_div_lt_one_div_of_lt (by positivity)
      linarith
    exact hle.trans hn
  have hn_in_V : φ (seqPt n) ∈ V₁ ∪ V₂ := hball hdist_n
  have hn_in_W₁ : φ (seqPt n) ∈ W₁ := hseq_W₁ (copy_chart_seqPt n)
  have hopen_both : IsOpen (φ ⁻¹' ((V₁ ∪ V₂) ∩ W₁)) :=
    ((hV₁.union hV₂).inter hW₁).preimage hφ_cont
  have hnhds_n : Niemytzki.ofPlane ⁻¹' (φ ⁻¹' ((V₁ ∪ V₂) ∩ W₁)) ∈
      𝓝 ((1 / ((n : ℝ) + 2), (2 : ℝ)) : ℝ × ℝ) :=
    (Niemytzki.continuousAt_ofPlane (by norm_num)).preimage_mem_nhds
      (hopen_both.mem_nhds ⟨hn_in_V, hn_in_W₁⟩)
  obtain ⟨δ, hδ, hball_n⟩ := Metric.mem_nhds_iff.mp hnhds_n
  let q : Niemytzki := Niemytzki.ofPlane (1 / ((n : ℝ) + 2), 2 + δ / 2)
  have hq_dist : dist ((1 / ((n : ℝ) + 2), 2 + δ / 2) : ℝ × ℝ) (1 / ((n : ℝ) + 2), 2) < δ := by
    rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg, Real.dist_eq]
    have hsub : 2 + δ / 2 - 2 = δ / 2 := by ring
    rw [hsub, abs_of_pos (half_pos hδ)]
    exact half_lt_self hδ
  have hq_mem : φ q ∈ (V₁ ∪ V₂) ∩ W₁ := hball_n hq_dist
  have hq_notSeq : φ q ∉ seqSet := by
    rintro ⟨-, -, m, hm⟩
    have h2 := congrArg (fun p : Niemytzki ↦ p.toPlane.2) hm
    change (seqPt m).toPlane.2 = q.toPlane.2 at h2
    rw [seqPt, Niemytzki.toPlane_ofPlane (q := (1 / ((m : ℝ) + 2), 2)) (by norm_num),
      Niemytzki.toPlane_ofPlane (q := (1 / ((n : ℝ) + 2), 2 + δ / 2)) (by linarith)] at h2
    linarith
  have hq_in_U : Space.mk (φ q) ∈ U := by
    change φ q ∈ Space.mk ⁻¹' U
    rw [hUeq]
    rcases hq_mem.1 with h | h
    · exact Or.inl h
    · exact Or.inr ⟨h, hq_notSeq⟩
  have hq_in_V : Space.mk (φ q) ∈ Cᶜ := by
    change φ q ∈ Space.mk ⁻¹' Cᶜ
    rw [hVeq]
    exact Or.inl hq_mem.2
  exact hq_in_V (hUC hq_in_U)

/-! ### Strong connectedness -/

/-- Every corkscrew copy with index `i ≠ 0` avoids `seqSet` and is continuous into `Space`. -/
private theorem continuous_mk_copy {i : ℝ} (hi : i ≠ 0) :
    Continuous (fun t : BernsteinNiemytzkiCorkscrew.Space ↦ Space.mk (copy attachOffSeq i t)) := by
  refine continuous_def.mpr fun U hU ↦ ?_
  obtain ⟨V, W, hV, hW, hUeq⟩ := isOpen_iff.mp hU
  have heq : (fun t ↦ Space.mk (copy attachOffSeq i t)) ⁻¹' U =
      copy attachOffSeq i ⁻¹' (V ∪ W) := by
    ext t
    change copy attachOffSeq i t ∈ Space.mk ⁻¹' U ↔ copy attachOffSeq i t ∈ V ∪ W
    rw [hUeq]
    have hnot := copy_avoid_seqSet hi t
    simp only [mem_union, Set.mem_sdiff, hnot, not_false_eq_true, and_true]
  rw [heq]
  exact (hV.union hW).preimage (continuous_copy i)

/-- `Space` is strongly connected: continuous real-valued functions are constant on `Space \ seqSet`
via the off-sequence corkscrew copies, and `Space \ seqSet` is dense in `Space`. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace Space := by
  refine ⟨fun f x y ↦ ?_⟩
  have hoff (u v : OffSeq) : f ⟨⟨u.val⟩⟩ = f ⟨⟨v.val⟩⟩ := by
    have hpair (a b : OffSeq) (hi : pairsOffSeq.symm (a, b) ≠ 0) :
        f ⟨⟨a.val⟩⟩ = f ⟨⟨b.val⟩⟩ := by
      let i := pairsOffSeq.symm (a, b)
      have h := BernsteinNiemytzkiCorkscrew.ideal_values_eq
        (f.comp ⟨fun t ↦ Space.mk (copy attachOffSeq i t), continuous_mk_copy hi⟩)
      change f ⟨copy attachOffSeq i .neg⟩ = f ⟨copy attachOffSeq i .pos⟩ at h
      simpa [i, copy, attachOffSeq] using h.symm
    by_cases h0 : pairsOffSeq.symm (u, v) ≠ 0
    · exact hpair u v h0
    · push Not at h0
      let S : Set ℝ := {0, u.val.index, v.val.index}
      have hex : ∃ r : ℝ, r ∉ S := by
        by_contra hall
        push Not at hall
        have huniv : S = univ := eq_univ_of_forall hall
        exact infinite_univ (huniv ▸ (by simp [S] : S.Finite))
      obtain ⟨r, hr⟩ := hex
      have hr0 : r ≠ 0 := fun h ↦ hr (by simp [S, h])
      have hru : r ≠ u.val.index := fun h ↦ hr (by simp [S, h])
      have hrv : r ≠ v.val.index := fun h ↦ hr (by simp [S, h])
      let w : OffSeq := ⟨⟨r, 0, Niemytzki.axisPt 0⟩, fun h ↦ hr0 h.1⟩
      have huw : pairsOffSeq.symm (u, w) ≠ 0 := by
        intro h
        have heq := pairsOffSeq.symm.injective (h.trans h0.symm)
        exact hrv (congrArg (fun z : OffSeq ↦ z.val.index) (congrArg Prod.snd heq))
      have hwv : pairsOffSeq.symm (w, v) ≠ 0 := by
        intro h
        have heq := pairsOffSeq.symm.injective (h.trans h0.symm)
        exact hru (congrArg (fun z : OffSeq ↦ z.val.index) (congrArg Prod.fst heq))
      exact (hpair u w huw).trans (hpair w v hwv)
  have hconst (z : Space) : f z = f origin := by
    by_cases hz : z.toBase ∈ seqSet
    · obtain ⟨hi, hl, n, hn⟩ := hz
      have hzeq : z = Space.mk (copy attachOffSeq 0 (gluing.chart 0 (seqPt n))) := by
        apply Space.ext
        apply Condensed.ext
        apply Point.ext
        · exact hi
        · change z.toBase.toPoint.level = gluing.slot 0 (seqPt n)
          rw [seqPt_slot, hl]
        · exact hn.symm
      let a (k : ℕ) : Space :=
        Space.mk (copy attachOffSeq 0 (gluing.chart 0
          (Niemytzki.ofPlane (1 / ((n : ℝ) + 2), 2 + 1 / ((k : ℝ) + 1)))))
      have ha_notSeq (k : ℕ) : (a k).toBase.toPoint ∉ seqPoint := by
        rintro ⟨-, -, m, hm⟩
        have h2 := congrArg (fun p : Niemytzki ↦ p.toPlane.2) hm
        change (seqPt m).toPlane.2 =
          (Niemytzki.ofPlane (1 / ((n : ℝ) + 2), 2 + 1 / ((k : ℝ) + 1))).toPlane.2 at h2
        rw [seqPt, Niemytzki.toPlane_ofPlane (q := (1 / ((m : ℝ) + 2), 2)) (by norm_num),
          Niemytzki.toPlane_ofPlane (q := (1 / ((n : ℝ) + 2), 2 + 1 / ((k : ℝ) + 1)))
            (by positivity)] at h2
        have hpos : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
        linarith
      have hfa (k : ℕ) : f (a k) = f origin :=
        hoff ⟨(a k).toBase.toPoint, ha_notSeq k⟩ ⟨basePt, basePt_notMem_seqPoint⟩
      have htend : Tendsto a atTop (𝓝 z) := by
        rw [tendsto_nhds]
        intro U hU hzU
        obtain ⟨V, W, hV, -, hUeq⟩ := isOpen_iff.mp hU
        have hz_seq : z.toBase ∈ seqSet := ⟨hi, hl, n, hn⟩
        have hzV : z.toBase ∈ V := by
          have hmem : z.toBase ∈ V ∪ (W \ seqSet) := hUeq ▸ hzU
          rcases hmem with h | ⟨-, hnot⟩
          · exact h
          · exact (hnot hz_seq).elim
        let φ : Niemytzki → Base := copy attachOffSeq 0 ∘ gluing.chart 0
        have hφ_cont : Continuous φ := (closedEmbedding_chart 0 0).continuous
        have hplane : Tendsto (fun k : ℕ ↦ ((1 / ((n : ℝ) + 2), 2 + 1 / ((k : ℝ) + 1)) : ℝ × ℝ))
            atTop (𝓝 (1 / ((n : ℝ) + 2), 2)) := by
          refine Tendsto.prodMk_nhds tendsto_const_nhds ?_
          have h1 : Tendsto (fun k : ℕ ↦ (k : ℝ) + 1) atTop atTop :=
            tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
          have h2 : Tendsto (fun k : ℕ ↦ (2 : ℝ) + 1 / ((k : ℝ) + 1)) atTop (𝓝 (2 + 0)) :=
            tendsto_const_nhds.add
              (by simpa only [Function.comp_def, one_div] using tendsto_inv_atTop_zero.comp h1)
          simpa only [one_div, add_zero] using h2
        have htend_base : Tendsto (fun k ↦ (a k).toBase) atTop (𝓝 z.toBase) := by
          have hcont : ContinuousAt (φ ∘ Niemytzki.ofPlane) (1 / ((n : ℝ) + 2), 2) :=
            hφ_cont.continuousAt.comp (Niemytzki.continuousAt_ofPlane (by norm_num))
          have hzeq_base : φ (seqPt n) = z.toBase := congrArg Space.toBase hzeq.symm
          have hgoal : Tendsto (fun k : ℕ ↦ φ (Niemytzki.ofPlane
              (1 / ((n : ℝ) + 2), 2 + 1 / ((k : ℝ) + 1)))) atTop (𝓝 (φ (seqPt n))) :=
            hcont.tendsto.comp hplane
          rw [hzeq_base] at hgoal
          exact hgoal
        filter_upwards [htend_base.eventually (hV.mem_nhds hzV)] with k hk
        change (a k).toBase ∈ Space.mk ⁻¹' U
        rw [hUeq]
        exact Or.inl hk
      have hftend : Tendsto (fun k ↦ f (a k)) atTop (𝓝 (f z)) :=
        (f.continuous.tendsto z).comp htend
      have hftend' : Tendsto (fun k ↦ f (a k)) atTop (𝓝 (f origin)) := by
        simp only [hfa, tendsto_const_nhds_iff]
      exact tendsto_nhds_unique hftend hftend'
    · exact hoff ⟨z.toBase.toPoint, hz⟩ ⟨basePt, basePt_notMem_seqPoint⟩
  exact (hconst x).trans (hconst y).symm

/-! ### Homeomorphism off the origin, countable metacompactness, and local path connectedness -/

/-- Off `origin`, `Space` is homeomorphic to `Base \ {⟨basePt⟩}`, because `seqSet` is already
closed in `Base \ {⟨basePt⟩}`. -/
noncomputable def complOriginHomeomorph :
    {x : Space // x ≠ origin} ≃ₜ {y : Base // y ≠ ⟨basePt⟩} where
  toFun x := ⟨x.val.toBase, fun h ↦ x.property (Space.ext h)⟩
  invFun y := ⟨⟨y.val⟩, fun h ↦ y.property (congrArg Space.toBase h)⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_toBase.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := by
    refine continuous_induced_rng.mpr (continuous_def.mpr fun U hU ↦ ?_)
    obtain ⟨V, W, hV, hW, hUeq⟩ := isOpen_iff.mp hU
    rw [isOpen_induced_iff]
    refine ⟨V ∪ (W \ insert ⟨basePt⟩ seqSet),
      hV.union (hW.sdiff isClosed_insert_seqSet), ?_⟩
    ext ⟨y, hy⟩
    change y ∈ V ∪ (W \ insert ⟨basePt⟩ seqSet) ↔ y ∈ Space.mk ⁻¹' U
    rw [hUeq]
    simp only [mem_union, Set.mem_sdiff, mem_insert_iff, hy, false_or]

/-- `Space` is countably metacompact: the open complement of `{origin}` is homeomorphic to
`Base \ {⟨basePt⟩}` (countably metacompact) and its complement `{origin}` is finite. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  let _ : T25Space Space := t25Space
  have hO : IsOpen ({origin}ᶜ : Set Space) := isOpen_compl_singleton
  have hcm : CountablyMetacompactSpace ({origin}ᶜ : Set Space) :=
    (Homeomorph.countablyMetacompactSpace_iff complOriginHomeomorph).mpr
      countablyMetacompactSpace_compl_basePt
  have hK : IsCountablyCompact ({origin}ᶜ : Set Space)ᶜ := by
    rw [compl_compl]
    exact isCompact_singleton.isCountablyCompact
  exact countablyMetacompactSpace_of_open_of_countablyCompact_compl hO hK

private theorem joinedIn_ball_sdiff_seq {r : ℝ} (hr0 : 0 < r) (hr1 : r < 1)
    {p : Niemytzki} (hp : dist p.toPlane (0, 2) < r) (hp_not : p ∉ seqNiemytzki) :
    JoinedIn ({q : Niemytzki | dist q.toPlane (0, 2) < r} \ seqNiemytzki)
      (Niemytzki.ofPlane (0, 2)) p := by
  let U : Set Niemytzki := {q : Niemytzki | dist q.toPlane (0, 2) < r} \ seqNiemytzki
  have hseg (a b : ℝ × ℝ) (ha : dist a (0, 2) < r) (hb : dist b (0, 2) < r)
      (havoid : ∀ t : unitInterval,
        Niemytzki.ofPlane ((1 - (t : ℝ)) • a + (t : ℝ) • b) ∉ seqNiemytzki) :
      JoinedIn U (Niemytzki.ofPlane a) (Niemytzki.ofPlane b) := by
    let γfun : unitInterval → ℝ × ℝ := fun t ↦ (1 - (t : ℝ)) • a + (t : ℝ) • b
    have hball_t (t : unitInterval) : dist (γfun t) (0, 2) < r := by
      have hconv := convex_ball ((0 : ℝ), (2 : ℝ)) r
      exact hconv ha hb (sub_nonneg.mpr t.property.2) t.property.1 (sub_add_cancel _ _)
    have hpos_t (t : unitInterval) : 0 < (γfun t).2 := by
      have hd : dist (γfun t).2 (2 : ℝ) < r :=
        (max_lt_iff.mp (by simpa [Prod.dist_eq] using hball_t t)).2
      rw [Real.dist_eq, abs_lt] at hd
      linarith [hd.1]
    have hcont : Continuous (fun t : unitInterval ↦ Niemytzki.ofPlane (γfun t)) := by
      refine continuous_iff_continuousAt.mpr fun t ↦ ?_
      have hγ : Continuous γfun :=
        ((continuous_const.sub continuous_subtypeVal).smul continuous_const).add
          (continuous_subtypeVal.smul continuous_const)
      exact (Niemytzki.continuousAt_ofPlane (hpos_t t)).comp hγ.continuousAt
    refine ⟨{
      toFun := fun t ↦ Niemytzki.ofPlane (γfun t)
      continuous_toFun := hcont
      source' := by simp only [Icc.coe_zero, sub_zero, one_smul, zero_smul, add_zero, γfun]
      target' := by simp [γfun] }, fun t ↦ ?_⟩
    refine ⟨?_, havoid t⟩
    change dist (Niemytzki.ofPlane (γfun t)).toPlane (0, 2) < r
    rw [Niemytzki.toPlane_ofPlane (hpos_t t).le]
    exact hball_t t
  have hpeq : Niemytzki.ofPlane p.toPlane = p := Niemytzki.ofPlane_toPlane p
  rw [← hpeq]
  have h0 : dist ((0 : ℝ), (2 : ℝ)) (0, 2) < r := by simpa only [dist_self] using hr0
  by_cases hcase : p.toPlane.2 ≠ 2 ∨ p.toPlane.1 ≤ 0
  · refine hseg (0, 2) p.toPlane h0 hp fun t ⟨n, hn⟩ ↦ ?_
    have hpos_y : 0 < ((1 - (t : ℝ)) • ((0 : ℝ), (2 : ℝ)) + (t : ℝ) • p.toPlane).2 := by
      have hd : dist ((1 - (t : ℝ)) • ((0 : ℝ), (2 : ℝ)) + (t : ℝ) • p.toPlane) (0, 2) < r :=
        convex_ball ((0 : ℝ), (2 : ℝ)) r h0 hp
          (sub_nonneg.mpr t.property.2) t.property.1 (sub_add_cancel _ _)
      have hd2 : dist ((1 - (t : ℝ)) • ((0 : ℝ), (2 : ℝ)) + (t : ℝ) • p.toPlane).2 (2 : ℝ) < r :=
        (max_lt_iff.mp (by simpa [Prod.dist_eq] using hd)).2
      rw [Real.dist_eq, abs_lt] at hd2
      linarith [hd2.1]
    have h1 := congrArg (fun q : Niemytzki ↦ q.toPlane.1) hn
    have h2 := congrArg (fun q : Niemytzki ↦ q.toPlane.2) hn
    rw [seqPt, Niemytzki.toPlane_ofPlane (q := (1 / ((n : ℝ) + 2), 2)) (by norm_num),
      Niemytzki.toPlane_ofPlane hpos_y.le] at h1 h2
    simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, mul_zero,
      zero_add] at h1 h2
    have hnpos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
    rcases hcase with hy | hx
    · have ht0 : (t : ℝ) = 0 := by
        have : (t : ℝ) * (p.toPlane.2 - 2) = 0 := by linarith
        exact (mul_eq_zero.mp this).resolve_right (sub_ne_zero.mpr hy)
      rw [ht0, zero_mul] at h1
      linarith
    · have hle : (t : ℝ) * p.toPlane.1 ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos t.property.1 hx
      linarith
  · push Not at hcase
    obtain ⟨hy2, hxpos⟩ := hcase
    let mid : ℝ × ℝ := (0, 2 + r / 2)
    have hmid : dist mid (0, 2) < r := by
      rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg, Real.dist_eq]
      have : 2 + r / 2 - 2 = r / 2 := by ring
      rw [this, abs_of_pos (half_pos hr0)]
      exact half_lt_self hr0
    have hseg1 : JoinedIn U (Niemytzki.ofPlane (0, 2)) (Niemytzki.ofPlane mid) := by
      refine hseg (0, 2) mid h0 hmid fun t ⟨n, hn⟩ ↦ ?_
      have hpos_y : 0 < ((1 - (t : ℝ)) • ((0 : ℝ), (2 : ℝ)) + (t : ℝ) • mid).2 := by
        simp only [mid, Prod.snd_add, Prod.smul_snd, smul_eq_mul]
        have := t.property.1
        have := t.property.2
        nlinarith
      have h1 := congrArg (fun q : Niemytzki ↦ q.toPlane.1) hn
      rw [seqPt, Niemytzki.toPlane_ofPlane (q := (1 / ((n : ℝ) + 2), 2)) (by norm_num),
        Niemytzki.toPlane_ofPlane hpos_y.le] at h1
      simp only [mid, Prod.fst_add, Prod.smul_fst, smul_eq_mul, mul_zero, add_zero] at h1
      have hnpos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
      linarith
    have hseg2 : JoinedIn U (Niemytzki.ofPlane mid) (Niemytzki.ofPlane p.toPlane) := by
      refine hseg mid p.toPlane hmid hp fun t ⟨n, hn⟩ ↦ ?_
      have hpos_y : 0 < ((1 - (t : ℝ)) • mid + (t : ℝ) • p.toPlane).2 := by
        simp only [mid, Prod.snd_add, Prod.smul_snd, smul_eq_mul, hy2]
        have := t.property.1
        have := t.property.2
        nlinarith
      have h2 := congrArg (fun q : Niemytzki ↦ q.toPlane.2) hn
      rw [seqPt, Niemytzki.toPlane_ofPlane (q := (1 / ((n : ℝ) + 2), 2)) (by norm_num),
        Niemytzki.toPlane_ofPlane hpos_y.le] at h2
      simp only [mid, Prod.snd_add, Prod.smul_snd, smul_eq_mul, hy2] at h2
      have ht1 : (t : ℝ) = 1 := by
        have : (1 - (t : ℝ)) * (r / 2) = 0 := by linarith
        have hsub0 : 1 - (t : ℝ) = 0 := (mul_eq_zero.mp this).resolve_right (half_pos hr0).ne'
        linarith
      have hpt : ((1 - (t : ℝ)) • mid + (t : ℝ) • p.toPlane) = p.toPlane := by
        simp only [ht1, sub_self, zero_smul, one_smul, zero_add]
      rw [hpt, hpeq] at hn
      exact hp_not ⟨n, hn⟩
    exact hseg1.trans hseg2

private theorem exists_pathConnected_nhds_origin {O : Set Space} (hO : IsOpen O)
    (hxO : origin ∈ O) : ∃ P ∈ 𝓝 origin, IsPathConnected P ∧ P ⊆ O := by
  let _ : LocallyPathConnectedSpace BernsteinNiemytzkiCorkscrew.Space :=
    BernsteinNiemytzkiCorkscrew.locallyPathConnectedSpace
  obtain ⟨V₁, V₂, hV₁, hV₂, hOeq⟩ := isOpen_iff.mp hO
  let W : Set Base := V₁ ∪ V₂
  have hW_open : IsOpen W := hV₁.union hV₂
  have hbase_W : (⟨basePt⟩ : Base) ∈ W := by
    have hmem : (⟨basePt⟩ : Base) ∈ V₁ ∪ (V₂ \ seqSet) := hOeq ▸ hxO
    rcases hmem with h | ⟨h, -⟩
    · exact Or.inl h
    · exact Or.inr h
  have hW_sub : W \ seqSet ⊆ Space.mk ⁻¹' O := by
    rintro y ⟨h1 | h2, hnot⟩
    · exact hOeq ▸ Or.inl h1
    · exact hOeq ▸ Or.inr ⟨h2, hnot⟩
  let φ : Niemytzki → Base := copy attachOffSeq 0 ∘ gluing.chart 0
  have hφ_cont : Continuous φ := (closedEmbedding_chart 0 0).continuous
  have hbase_nhds : Niemytzki.ofPlane ⁻¹' (φ ⁻¹' W) ∈ 𝓝 ((0 : ℝ), (2 : ℝ)) :=
    (Niemytzki.continuousAt_ofPlane (by norm_num)).preimage_mem_nhds
      ((hW_open.preimage hφ_cont).mem_nhds (by simpa [φ, copy_chart_basePt] using hbase_W))
  obtain ⟨r₀, hr₀, hr₀sub⟩ := Metric.mem_nhds_iff.mp hbase_nhds
  let r : ℝ := min (r₀ / 2) (1 / 2)
  have hr_pos : 0 < r := lt_min (half_pos hr₀) (by norm_num)
  have hr_lt_r₀ : r < r₀ := (min_le_left _ _).trans_lt (half_lt_self hr₀)
  have hr_lt_one : r < 1 := (min_le_right _ _).trans_lt (by norm_num)
  let B_niem : Set Niemytzki := {p : Niemytzki | dist p.toPlane (0, 2) < r}
  have hB_open_niem : IsOpen B_niem :=
    isOpen_lt (Niemytzki.continuous_toPlane.dist continuous_const) continuous_const
  have hB_pos : ∀ p ∈ B_niem, 0 < p.toPlane.2 := by
    intro p hp
    have hd : dist p.toPlane.2 (2 : ℝ) < r :=
      (max_lt_iff.mp (by simpa [B_niem, Prod.dist_eq] using hp)).2
    rw [Real.dist_eq, abs_lt] at hd
    linarith [hd.1]
  have hB_disjH : Disjoint B_niem gluing.H := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have hpos := hB_pos p hp
    rw [← hpx, Niemytzki.toPlane_axisPt] at hpos
    exact lt_irrefl 0 hpos
  have hB_disjK : Disjoint B_niem gluing.K := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have hpos := hB_pos p hp
    rw [← hpx, Niemytzki.toPlane_axisPt] at hpos
    exact lt_irrefl 0 hpos
  have hB_W : ∀ p ∈ B_niem, φ p ∈ W := by
    intro p hp
    have hd : dist p.toPlane (0, 2) < r₀ := lt_trans hp hr_lt_r₀
    have hmem : φ (Niemytzki.ofPlane p.toPlane) ∈ W := hr₀sub hd
    simpa only [Niemytzki.ofPlane_toPlane] using hmem
  let B_T : Set BernsteinNiemytzkiCorkscrew.Space := gluing.chart 0 '' B_niem
  have hBT_open : IsOpen B_T := gluing.isOpen_chart_image hB_open_niem hB_disjH hB_disjK 0
  let C : Set Base := {y : Base | JoinedIn (W \ seqSet) ⟨basePt⟩ y}
  let A_r : Set Base := {y : Base | y ∈ seqSet ∧ dist y.toPoint.coord.toPlane (0, 2) < r}
  let W₀ : Set Base := C ∪ A_r
  have hBT_sub : B_T ⊆ copy attachOffSeq 0 ⁻¹' W₀ := by
    rintro _ ⟨p, hp, rfl⟩
    by_cases hpseq : p ∈ seqNiemytzki
    · refine Or.inr ⟨?_, ?_⟩
      · obtain ⟨n, rfl⟩ := hpseq
        exact copy_chart_seqPt n
      · exact hp
    · refine Or.inl ?_
      have hjoin_n := joinedIn_ball_sdiff_seq hr_pos hr_lt_one hp hpseq
      have hjoin_b := hjoin_n.map hφ_cont.continuousOn
      have hsub : φ '' (B_niem \ seqNiemytzki) ⊆ W \ seqSet := by
        rintro _ ⟨q, ⟨hqB, hqnot⟩, rfl⟩
        refine ⟨hB_W q hqB, fun hqseq ↦ hqnot hqseq.2.2⟩
      have hres := hjoin_b.mono hsub
      change JoinedIn (W \ seqSet) ⟨basePt⟩ (φ p)
      simpa [φ, copy_chart_basePt] using hres
  have hW₀_open : IsOpen W₀ := by
    apply HewittCondensedBernsteinNiemytzki.isOpen_iff.mpr
    intro i
    apply isOpen_iff_mem_nhds.mpr
    intro w hw
    by_cases hi : i = 0
    · subst hi
      by_cases hwB : w ∈ B_T
      · exact mem_of_superset (hBT_open.mem_nhds hwB) hBT_sub
      · have hwC : copy attachOffSeq 0 w ∈ C := by
          rcases hw with hc | ha
          · exact hc
          · exfalso
            apply hwB
            cases w with
            | neg => exact ((pairsOffSeq 0).2.property ha.1).elim
            | pos => exact ((pairsOffSeq 0).1.property ha.1).elim
            | point k p =>
              obtain ⟨-, hl, hseq⟩ := ha.1
              change k = 0 at hl
              subst hl
              refine ⟨p, ha.2, ?_⟩
              change gluing.chart 0 p = DoubleJones.Space.point 0 p
              simp only [DoubleJones.Data.chart, DoubleJones.Space.point.injEq, and_true]
              exact slot_of_pos_snd 0 (hB_pos p ha.2)
        let E_T : Set BernsteinNiemytzkiCorkscrew.Space :=
          gluing.chart 0 '' insert (Niemytzki.ofPlane (0, 2)) seqNiemytzki
        have hET_cl : IsClosed E_T :=
          (gluing.closedEmbedding_chart 0).isClosedMap _ isClosed_insert_seqNiemytzki
        have hseq_sub_ET : copy attachOffSeq 0 ⁻¹' seqSet ⊆ E_T := by
          intro t ht
          cases t with
          | neg => exact ((pairsOffSeq 0).2.property ht).elim
          | pos => exact ((pairsOffSeq 0).1.property ht).elim
          | point k p =>
            obtain ⟨-, hl, n, hn⟩ := ht
            change k = 0 at hl
            subst hl
            refine ⟨seqPt n, mem_insert_of_mem _ ⟨n, rfl⟩, ?_⟩
            change gluing.chart 0 (seqPt n) = DoubleJones.Space.point 0 p
            simp only [DoubleJones.Data.chart, seqPt_slot, DoubleJones.Space.point.injEq,
              true_and]
            exact hn
        have hw_notET : w ∉ E_T := by
          rintro ⟨p, rfl | ⟨n, rfl⟩, rfl⟩
          · apply hwB
            refine ⟨Niemytzki.ofPlane (0, 2), ?_, rfl⟩
            change dist (Niemytzki.ofPlane (0, 2)).toPlane (0, 2) < r
            rw [Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num), dist_self]
            exact hr_pos
          · exact hwC.target_mem.2 (copy_chart_seqPt n)
        have hopen_loc : IsOpen ((copy attachOffSeq 0 ⁻¹' W) \ E_T) :=
          (hW_open.preimage (continuous_copy 0)).sdiff hET_cl
        obtain ⟨V, ⟨hVnhds, hVpc⟩, hVsub⟩ :=
          (LocallyPathConnectedSpace.path_connected_basis w).mem_iff.mp
            (hopen_loc.mem_nhds ⟨hwC.target_mem.1, hw_notET⟩)
        refine mem_of_superset hVnhds fun z hz ↦ Or.inl ?_
        have hjoin := hVpc.joinedIn w (mem_of_mem_nhds hVnhds) z hz
        have hmap : JoinedIn (W \ seqSet) (copy attachOffSeq 0 w) (copy attachOffSeq 0 z) :=
          (hjoin.map (continuous_copy 0).continuousOn).mono
            (image_subset_iff.mpr fun u hu ↦
              ⟨(hVsub hu).1, fun huseq ↦ (hVsub hu).2 (hseq_sub_ET huseq)⟩)
        exact hwC.trans hmap
    · have hwC : copy attachOffSeq i w ∈ C := by
        rcases hw with hc | ha
        · exact hc
        · exact (copy_avoid_seqSet hi w ha.1).elim
      have hwW : copy attachOffSeq i w ∈ W := hwC.target_mem.1
      obtain ⟨V, ⟨hVnhds, hVpc⟩, hVW⟩ :=
        (LocallyPathConnectedSpace.path_connected_basis w).mem_iff.mp
          ((hW_open.preimage (continuous_copy i)).mem_nhds hwW)
      refine mem_of_superset hVnhds fun z hz ↦ Or.inl ?_
      have hjoin := hVpc.joinedIn w (mem_of_mem_nhds hVnhds) z hz
      have hmap : JoinedIn (W \ seqSet) (copy attachOffSeq i w) (copy attachOffSeq i z) :=
        (hjoin.map (continuous_copy i).continuousOn).mono
          (image_subset_iff.mpr fun u hu ↦ ⟨hVW hu, copy_avoid_seqSet hi u⟩)
      exact hwC.trans hmap
  have hW₀_diff : W₀ \ seqSet = C := by
    ext y
    constructor
    · rintro ⟨hc | ha, hnot⟩
      · exact hc
      · exact (hnot ha.1).elim
    · intro hc
      exact ⟨Or.inl hc, hc.target_mem.2⟩
  have hC_open : IsOpen (Space.mk '' C) := by
    refine ⟨∅, W₀, isOpen_empty, hW₀_open, ?_⟩
    ext y
    simp only [mem_preimage, mem_image, Space.mk.injEq, exists_eq_right, hW₀_diff, empty_subset,
        sup_of_le_right]
  have horigin_C : origin ∈ Space.mk '' C :=
    ⟨⟨basePt⟩, JoinedIn.refl ⟨hbase_W, basePt_notMem_seqSet⟩, rfl⟩
  have hC_pc : IsPathConnected (Space.mk '' C) := by
    refine ⟨origin, horigin_C, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨γ, hγ⟩ := hy
    have hcont_mk : Continuous (fun t : unitInterval ↦ Space.mk (γ t)) := by
      refine continuous_def.mpr fun S hS ↦ ?_
      obtain ⟨A₁, A₂, hA₁, hA₂, hSeq⟩ := isOpen_iff.mp hS
      have heq : (fun t : unitInterval ↦ Space.mk (γ t)) ⁻¹' S = γ ⁻¹' (A₁ ∪ A₂) := by
        ext t
        change γ t ∈ Space.mk ⁻¹' S ↔ γ t ∈ A₁ ∪ A₂
        rw [hSeq]
        have hnot : γ t ∉ seqSet := (hγ t).2
        simp only [mem_union, Set.mem_sdiff, hnot, not_false_eq_true, and_true]
      rw [heq]
      exact (hA₁.union hA₂).preimage γ.continuous
    let δ : Path origin (Space.mk y) :=
      { toFun := fun t ↦ Space.mk (γ t)
        continuous_toFun := hcont_mk
        source' := by simp only [Path.source, origin]
        target' := by simp only [Path.target] }
    refine ⟨δ, fun t ↦ ⟨γ t, ?_, rfl⟩⟩
    let γt : Path (⟨basePt⟩ : Base) (γ t) :=
      { toFun := fun s ↦ γ ⟨s.val * t.val, mul_nonneg s.property.1 t.property.1,
          (mul_le_of_le_one_left t.property.1 s.property.2).trans t.property.2⟩
        continuous_toFun := γ.continuous.comp
          ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
        source' := by simp only [Icc.coe_zero, zero_mul, Icc.mk_zero, Path.source]
        target' := by simp only [Icc.coe_one, one_mul, Subtype.coe_eta] }
    exact ⟨γt, fun s ↦ hγ _⟩
  refine ⟨Space.mk '' C, hC_open.mem_nhds horigin_C, hC_pc, ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  exact hW_sub hy.target_mem

/-- `Space` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace Space := by
  let _ : T25Space Space := t25Space
  refine ⟨fun x ↦ hasBasis_self.mpr fun U hU ↦ ?_⟩
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.mp hU
  by_cases hx0 : x ≠ origin
  · have hcompl_lpc : LocallyPathConnectedSpace {z : Base // z ≠ ⟨basePt⟩} :=
      isOpen_compl_singleton.isOpenEmbedding_subtypeVal.locallyPathConnectedSpace
    let _ : LocallyPathConnectedSpace {z : Space // z ≠ origin} :=
      complOriginHomeomorph.symm.locallyPathConnectedSpace
    let x' : {z : Space // z ≠ origin} := ⟨x, hx0⟩
    have hO' : Subtype.val ⁻¹' O ∈ 𝓝 x' :=
      (hO.preimage continuous_subtypeVal).mem_nhds hxO
    obtain ⟨V, ⟨hVnhds, hVpc⟩, hVO⟩ :=
      (LocallyPathConnectedSpace.path_connected_basis x').mem_iff.mp hO'
    have hval_open : IsOpenEmbedding (Subtype.val : {z : Space // z ≠ origin} → Space) :=
      isOpen_compl_singleton.isOpenEmbedding_subtypeVal
    refine ⟨Subtype.val '' V, hval_open.isOpenMap.image_mem_nhds hVnhds,
      hVpc.image continuous_subtypeVal, ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    exact hOU (hVO hz)
  · push Not at hx0
    subst hx0
    obtain ⟨P, hPnhds, hPpc, hPO⟩ := exists_pathConnected_nhds_origin hO hxO
    exact ⟨P, hPnhds, hPpc, hPO.trans hOU⟩

end TopologyByExample.KModifiedHewittCorkscrew

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.SplitOriginHewittCorkscrew
section _Consolidated_002

/-!
# Split-origin Hewitt condensed Bernstein–Niemytzki corkscrew

We construct a Hausdorff, non-Urysohn, strongly connected, locally path connected (hence arc
connected and locally arc connected), countably metacompact space
`TopologyByExample.SplitOriginHewittCorkscrew.Space`.

Starting from `HewittCondensedBernsteinNiemytzki.Space`, delete the single interior point
`basePt = (0, 0, (0, 2))` in level `0` of copy `0`, and adjoin two new points `posOrigin` and
`negOrigin`. A subset `U` is open if its trace on the punctured space is open, `posOrigin ∈ U`
implies the open first-quadrant box `(0, ε) × (2, 2 + ε)` (in level `0` of copy `0`) lies in `U`
for some `0 < ε ≤ 1 / 2`, and `negOrigin ∈ U` implies the open fourth-quadrant box
`(0, ε) × (2 - ε, 2)` lies in `U` for some `0 < ε ≤ 1 / 2`.

* Disjoint open neighbourhoods of `posOrigin` and `negOrigin` are grown in the base condensed
  corkscrew from the two disjoint open quadrant boxes using `grow`, giving `T2Space`.
* Any open neighbourhoods of `posOrigin` and `negOrigin` contain quadrant boxes sharing the open
  horizontal segment `(0, min ε η) × {2}` in their closures, so `Space` is not Urysohn.
* The punctured space embeds as an open dense strongly connected subspace, so `Space` is strongly
  connected; since its complement `{posOrigin, negOrigin}` is finite, `Space` is countably
  metacompact by `countablyMetacompactSpace_of_open_of_countablyCompact_compl`.
* Radial segments inside the quadrant boxes join `posOrigin` and `negOrigin` to nearby points,
  making path components of open sets open and yielding `LocallyPathConnectedSpace`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SplitOriginHewittCorkscrew

open DoubleJones
open BernsteinNiemytzkiCorkscrew (gluing)
open HewittCondensedBernsteinNiemytzki

/-- The base Hewitt condensed Bernstein–Niemytzki corkscrew with `basePt` removed. -/
abbrev Punctured := {x : HewittCondensedBernsteinNiemytzki.Space // x ≠ ⟨basePt⟩}

/-- The closed chart embedding of the Niemytzki plane as level `0` of copy `0`. -/
def chartBase (p : Niemytzki) : HewittCondensedBernsteinNiemytzki.Space :=
  copy pairs 0 (gluing.chart 0 p)

private theorem continuous_chartBase : Continuous chartBase :=
  (closedEmbedding_chart 0 0).continuous

private theorem chartBase_basePt :
    chartBase (Niemytzki.ofPlane (0, 2)) =
      (⟨basePt⟩ : HewittCondensedBernsteinNiemytzki.Space) := by
  apply Condensed.ext
  change (⟨0, gluing.slot 0 (Niemytzki.ofPlane (0, 2)), Niemytzki.ofPlane (0, 2)⟩ : Point) = basePt
  rw [slot_of_pos_snd 0 (by rw [Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)]; norm_num)]
  rfl

private theorem chartBase_ne_basePt {p : Niemytzki} (hp : p.toPlane.1 ≠ 0) :
    chartBase p ≠ ⟨basePt⟩ := by
  intro h
  have hcoord : p = Niemytzki.ofPlane (0, 2) :=
    congrArg (fun x : HewittCondensedBernsteinNiemytzki.Space ↦ x.toPoint.coord) h
  rw [hcoord, Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)] at hp
  exact hp rfl

/-- The open first-quadrant box `(0, ε) × (2, 2 + ε)` in the Niemytzki plane. -/
def quadPosNiem (ε : ℝ) : Set Niemytzki :=
  {p | 0 < p.toPlane.1 ∧ p.toPlane.1 < ε ∧ 2 < p.toPlane.2 ∧ p.toPlane.2 < 2 + ε}

/-- The open fourth-quadrant box `(0, ε) × (2 - ε, 2)` in the Niemytzki plane. -/
def quadNegNiem (ε : ℝ) : Set Niemytzki :=
  {p | 0 < p.toPlane.1 ∧ p.toPlane.1 < ε ∧ 2 - ε < p.toPlane.2 ∧ p.toPlane.2 < 2}

/-- The first-quadrant box transferred to `Punctured`. -/
def quadPos (ε : ℝ) : Set Punctured :=
  {z | z.val ∈ chartBase '' quadPosNiem ε}

/-- The fourth-quadrant box transferred to `Punctured`. -/
def quadNeg (ε : ℝ) : Set Punctured :=
  {z | z.val ∈ chartBase '' quadNegNiem ε}

private theorem quadPos_mono {ε₁ ε₂ : ℝ} (h : ε₁ ≤ ε₂) : quadPos ε₁ ⊆ quadPos ε₂ := by
  rintro z ⟨p, ⟨h1, h2, h3, h4⟩, hpz⟩
  exact ⟨p, ⟨h1, h2.trans_le h, h3, h4.trans_le (by linarith)⟩, hpz⟩

private theorem quadNeg_mono {ε₁ ε₂ : ℝ} (h : ε₁ ≤ ε₂) : quadNeg ε₁ ⊆ quadNeg ε₂ := by
  rintro z ⟨p, ⟨h1, h2, h3, h4⟩, hpz⟩
  exact ⟨p, ⟨h1, h2.trans_le h, by linarith, h4⟩, hpz⟩

/-- Carrier of the split-origin Hewitt condensed corkscrew: `Punctured` together with two
replacement origins `posOrigin` and `negOrigin`. -/
inductive Space
  | old (x : Punctured)
  | posOrigin
  | negOrigin

instance : TopologicalSpace Space where
  IsOpen U :=
    IsOpen (Space.old ⁻¹' U) ∧
    (Space.posOrigin ∈ U → ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧ quadPos ε ⊆ Space.old ⁻¹' U) ∧
    (Space.negOrigin ∈ U → ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧ quadNeg ε ⊆ Space.old ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ,
    fun _ ↦ ⟨1 / 2, by norm_num, le_rfl, subset_univ _⟩,
    fun _ ↦ ⟨1 / 2, by norm_num, le_rfl, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, ?_, ?_⟩
    · rintro ⟨hu, hv⟩
      obtain ⟨ε₁, hε₁, hle₁, hs₁⟩ := hU.2.1 hu
      obtain ⟨ε₂, hε₂, hle₂, hs₂⟩ := hV.2.1 hv
      refine ⟨min ε₁ ε₂, lt_min hε₁ hε₂, (min_le_left _ _).trans hle₁, ?_⟩
      exact subset_inter ((quadPos_mono (min_le_left _ _)).trans hs₁)
        ((quadPos_mono (min_le_right _ _)).trans hs₂)
    · rintro ⟨hu, hv⟩
      obtain ⟨ε₁, hε₁, hle₁, hs₁⟩ := hU.2.2 hu
      obtain ⟨ε₂, hε₂, hle₂, hs₂⟩ := hV.2.2 hv
      refine ⟨min ε₁ ε₂, lt_min hε₁ hε₂, (min_le_left _ _).trans hle₁, ?_⟩
      exact subset_inter ((quadNeg_mono (min_le_left _ _)).trans hs₁)
        ((quadNeg_mono (min_le_right _ _)).trans hs₂)
  isOpen_sUnion S hS := by
    refine ⟨by rw [preimage_sUnion]; exact isOpen_biUnion fun U hU ↦ (hS U hU).1, ?_, ?_⟩
    · rintro ⟨U, hU, hpos⟩
      obtain ⟨ε, hε, hle, hsub⟩ := (hS U hU).2.1 hpos
      exact ⟨ε, hε, hle, hsub.trans (preimage_mono (subset_sUnion_of_mem hU))⟩
    · rintro ⟨U, hU, hneg⟩
      obtain ⟨ε, hε, hle, hsub⟩ := (hS U hU).2.2 hneg
      exact ⟨ε, hε, hle, hsub.trans (preimage_mono (subset_sUnion_of_mem hU))⟩

instance : Nonempty Space := ⟨Space.posOrigin⟩

instance : Nontrivial Space := ⟨⟨Space.posOrigin, Space.negOrigin, by intro h; cases h⟩⟩

/-- Characterisation of open sets in `Space`. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔
      IsOpen (Space.old ⁻¹' U) ∧
      (Space.posOrigin ∈ U → ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧ quadPos ε ⊆ Space.old ⁻¹' U) ∧
      (Space.negOrigin ∈ U → ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧ quadNeg ε ⊆ Space.old ⁻¹' U) :=
  Iff.rfl

/-- The punctured condensed corkscrew embeds as an open subspace of `Space`. -/
theorem isOpenEmbedding_old : IsOpenEmbedding Space.old := by
  refine .of_continuous_injective_isOpenMap ?_ ?_ ?_
  · exact continuous_def.mpr fun _ hU ↦ (isOpen_iff.mp hU).1
  · intro x y h
    cases h
    rfl
  · intro V hV
    refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
    · convert hV
      ext x
      simp only [mem_preimage, mem_image, Space.old.injEq, exists_eq_right]
    · rintro ⟨x, -, hx⟩
      cases hx
    · rintro ⟨x, -, hx⟩
      cases hx

/-! ### Hausdorffness and failure of Urysohn -/

private theorem exists_disjoint_open_quadrants :
    ∃ V₁ V₂ : Set HewittCondensedBernsteinNiemytzki.Space,
      IsOpen V₁ ∧ IsOpen V₂ ∧ Disjoint V₁ V₂ ∧
      chartBase '' quadPosNiem (1 / 2) ⊆ V₁ ∧
      chartBase '' quadNegNiem (1 / 2) ⊆ V₂ := by
  classical
  let E_niem : Set Niemytzki :=
    {p | 0 ≤ p.toPlane.1 ∧ p.toPlane.1 ≤ 1 / 2 ∧ 3 / 2 ≤ p.toPlane.2 ∧ p.toPlane.2 ≤ 5 / 2}
  have hE_cl_niem : IsClosed E_niem :=
    (isClosed_le continuous_const (continuous_fst.comp Niemytzki.continuous_toPlane)).inter
      ((isClosed_le (continuous_fst.comp Niemytzki.continuous_toPlane) continuous_const).inter
        ((isClosed_le continuous_const (continuous_snd.comp Niemytzki.continuous_toPlane)).inter
          (isClosed_le (continuous_snd.comp Niemytzki.continuous_toPlane) continuous_const)))
  let E : Set BernsteinNiemytzkiCorkscrew.Space := gluing.chart 0 '' E_niem
  have hE_cl : IsClosed E := (gluing.closedEmbedding_chart 0).isClosedMap _ hE_cl_niem
  have htip_notE (b : Bool) : tip b ∉ E := by
    rintro ⟨p, -, hp⟩
    cases b <;> cases hp
  obtain ⟨L, R, hL, hR, hLtip, hRtip, hLR⟩ :=
    t2_separation (show tip false ≠ tip true by intro h; cases h)
  let tail (b : Bool) : Set BernsteinNiemytzkiCorkscrew.Space := (if b then R else L) \ E
  have htail_open (b : Bool) : IsOpen (tail b) := by
    cases b <;> simp [tail, hL.sdiff hE_cl, hR.sdiff hE_cl]
  have htail_tip (b c : Bool) : tip c ∈ tail b ↔ c = b := by
    cases b <;> cases c
    · simp only [Bool.false_eq_true, ↓reduceIte, Set.mem_sdiff, hLtip, htip_notE false,
        not_false_eq_true, and_self, tail]
    · exact ⟨fun h ↦ (disjoint_left.mp hLR h.1 hRtip).elim, by simp⟩
    · exact ⟨fun h ↦ (disjoint_left.mp hLR hLtip h.1).elim, by simp⟩
    · simp only [↓reduceIte, Set.mem_sdiff, hRtip, htip_notE true, not_false_eq_true, and_self,
        tail]
  have htail_unique {b c : Bool} {t : BernsteinNiemytzkiCorkscrew.Space}
      (hb : t ∈ tail b) (hc : t ∈ tail c) : b = c := by
    cases b <;> cases c
    · rfl
    · exact (disjoint_left.mp hLR hb.1 hc.1).elim
    · exact (disjoint_left.mp hLR hc.1 hb.1).elim
    · rfl
  have hpos_open_niem : IsOpen (quadPosNiem (1 / 2)) :=
    (isOpen_lt continuous_const (continuous_fst.comp Niemytzki.continuous_toPlane)).inter
      ((isOpen_lt (continuous_fst.comp Niemytzki.continuous_toPlane) continuous_const).inter
        ((isOpen_lt continuous_const (continuous_snd.comp Niemytzki.continuous_toPlane)).inter
          (isOpen_lt (continuous_snd.comp Niemytzki.continuous_toPlane) continuous_const)))
  have hneg_open_niem : IsOpen (quadNegNiem (1 / 2)) :=
    (isOpen_lt continuous_const (continuous_fst.comp Niemytzki.continuous_toPlane)).inter
      ((isOpen_lt (continuous_fst.comp Niemytzki.continuous_toPlane) continuous_const).inter
        ((isOpen_lt continuous_const (continuous_snd.comp Niemytzki.continuous_toPlane)).inter
          (isOpen_lt (continuous_snd.comp Niemytzki.continuous_toPlane) continuous_const)))
  have hpos_disjH : Disjoint (quadPosNiem (1 / 2)) gluing.H := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have h2 : 2 < p.toPlane.2 := hp.2.2.1
    rw [← hpx, Niemytzki.toPlane_axisPt] at h2
    linarith
  have hpos_disjK : Disjoint (quadPosNiem (1 / 2)) gluing.K := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have h2 : 2 < p.toPlane.2 := hp.2.2.1
    rw [← hpx, Niemytzki.toPlane_axisPt] at h2
    linarith
  have hneg_disjH : Disjoint (quadNegNiem (1 / 2)) gluing.H := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have h2 : 2 - 1 / 2 < p.toPlane.2 := hp.2.2.1
    rw [← hpx, Niemytzki.toPlane_axisPt] at h2
    linarith
  have hneg_disjK : Disjoint (quadNegNiem (1 / 2)) gluing.K := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have h2 : 2 - 1 / 2 < p.toPlane.2 := hp.2.2.1
    rw [← hpx, Niemytzki.toPlane_axisPt] at h2
    linarith
  let S₁ (i : ℝ) : Set BernsteinNiemytzkiCorkscrew.Space :=
    if i = 0 then gluing.chart 0 '' quadPosNiem (1 / 2) else ∅
  let S₂ (i : ℝ) : Set BernsteinNiemytzkiCorkscrew.Space :=
    if i = 0 then gluing.chart 0 '' quadNegNiem (1 / 2) else ∅
  have hS₁_sub_E (i : ℝ) : S₁ i ⊆ E := by
    dsimp only [S₁]
    split
    · rintro _ ⟨p, ⟨h1, h2, h3, h4⟩, rfl⟩
      exact ⟨p, ⟨h1.le, h2.le, by linarith, by linarith⟩, rfl⟩
    · exact empty_subset _
  have hS₂_sub_E (i : ℝ) : S₂ i ⊆ E := by
    dsimp only [S₂]
    split
    · rintro _ ⟨p, ⟨h1, h2, h3, h4⟩, rfl⟩
      exact ⟨p, ⟨h1.le, h2.le, by linarith, by linarith⟩, rfl⟩
    · exact empty_subset _
  have hS₁_open (i : ℝ) : IsOpen (S₁ i) := by
    dsimp only [S₁]
    split
    · exact gluing.isOpen_chart_image hpos_open_niem hpos_disjH hpos_disjK 0
    · exact isOpen_empty
  have hS₂_open (i : ℝ) : IsOpen (S₂ i) := by
    dsimp only [S₂]
    split
    · exact gluing.isOpen_chart_image hneg_open_niem hneg_disjH hneg_disjK 0
    · exact isOpen_empty
  have hS₁_notip (i : ℝ) (b : Bool) : tip b ∉ S₁ i :=
    fun h ↦ htip_notE b (hS₁_sub_E i h)
  have hS₂_notip (i : ℝ) (b : Bool) : tip b ∉ S₂ i :=
    fun h ↦ htip_notE b (hS₂_sub_E i h)
  let V₁ := grow pairs S₁ (fun _ ↦ tail)
  let V₂ := grow pairs S₂ (fun _ ↦ tail)
  refine ⟨V₁, V₂,
    isOpen_grow hS₁_notip (fun _ ↦ htail_tip) hS₁_open (fun _ ↦ htail_open),
    isOpen_grow hS₂_notip (fun _ ↦ htail_tip) hS₂_open (fun _ ↦ htail_open), ?_, ?_, ?_⟩
  · refine disjoint_left.mpr fun z hz₁ hz₂ ↦ ?_
    change Reached pairs S₁ (fun _ ↦ tail) z at hz₁
    induction hz₁ with
    | seed z hs₁ =>
      cases (show Reached pairs S₂ (fun _ ↦ tail) z from hz₂) with
      | seed _ hs₂ =>
        have hi : z.toPoint.index = 0 := by
          by_contra hne
          simp only [one_div, hne, ↓reduceIte, mem_empty_iff_false, S₁] at hs₁
        simp only [S₁, S₂, hi, ↓reduceIte] at hs₁ hs₂
        obtain ⟨p₁, hp₁, hpeq₁⟩ := hs₁
        obtain ⟨p₂, hp₂, hpeq₂⟩ := hs₂
        have hpeq : p₁ = p₂ :=
          (DoubleJones.Space.point.inj (hpeq₁.trans hpeq₂.symm)).2
        subst hpeq
        linarith [hp₁.2.2.1, hp₂.2.2.2]
      | child _ b _ ht => exact ht.2 (hS₁_sub_E _ hs₁)
    | child z b _ ht ih =>
      cases (show Reached pairs S₂ (fun _ ↦ tail) z from hz₂) with
      | seed _ hs₂ => exact ht.2 (hS₂_sub_E _ hs₂)
      | child _ c hc ht' =>
        obtain rfl := htail_unique ht ht'
        exact ih hc
  · rintro _ ⟨p, hp, rfl⟩
    refine Reached.seed _ ?_
    change ordinary (chartBase p).toPoint ∈ S₁ 0
    simp only [S₁, ↓reduceIte]
    exact ⟨p, hp, rfl⟩
  · rintro _ ⟨p, hp, rfl⟩
    refine Reached.seed _ ?_
    change ordinary (chartBase p).toPoint ∈ S₂ 0
    simp only [S₂, ↓reduceIte]
    exact ⟨p, hp, rfl⟩

/-- `Space` is Hausdorff. -/
theorem t2Space : T2Space Space := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hsep_origin_old (b : Bool) (z : Punctured) :
      ∃ U V : Set Space, IsOpen U ∧ IsOpen V ∧
        (if b then Space.posOrigin else Space.negOrigin) ∈ U ∧
        Space.old z ∈ V ∧ Disjoint U V := by
    obtain ⟨U₀, V₀, hU₀, hV₀, hbaseU₀, hzV₀, hdisj⟩ := t2_separation z.property.symm
    have hnhds : Niemytzki.ofPlane ⁻¹' (chartBase ⁻¹' U₀) ∈ 𝓝 ((0 : ℝ), (2 : ℝ)) :=
      (Niemytzki.continuousAt_ofPlane (by norm_num)).preimage_mem_nhds
        ((hU₀.preimage continuous_chartBase).mem_nhds
          (by simpa only [mem_preimage, chartBase_basePt] using hbaseU₀))
    obtain ⟨ε₀, hε₀, hball⟩ := Metric.mem_nhds_iff.mp hnhds
    let ε : ℝ := min (ε₀ / 2) (1 / 2)
    have hε_pos : 0 < ε := lt_min (half_pos hε₀) (by norm_num)
    have hε_le : ε ≤ 1 / 2 := min_le_right _ _
    have hε_lt : ε < ε₀ := (min_le_left _ _).trans_lt (half_lt_self hε₀)
    let U : Set Space :=
      insert (if b then Space.posOrigin else Space.negOrigin)
        (Space.old '' (Subtype.val ⁻¹' U₀))
    let V : Set Space := Space.old '' (Subtype.val ⁻¹' V₀)
    have hU_open : IsOpen U := by
      refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
      · have heq : Space.old ⁻¹' U = Subtype.val ⁻¹' U₀ := by
          ext w
          cases b <;> simp [U]
        rw [heq]
        exact hU₀.preimage continuous_subtypeVal
      · intro hpos
        cases b
        · simp only [Bool.false_eq_true, ↓reduceIte, mem_insert_iff, reduceCtorEq, mem_image,
            mem_preimage, and_false, exists_false, or_self, U] at hpos
        · refine ⟨ε, hε_pos, hε_le, ?_⟩
          rintro w ⟨p, ⟨h1, h2, h3, h4⟩, hpw⟩
          have hd : dist p.toPlane (0, 2) < ε₀ := by
            rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, sub_zero, abs_of_pos h1,
              abs_of_pos (by linarith)]
            exact ⟨h2.trans hε_lt, by linarith⟩
          have hpU₀ : chartBase p ∈ U₀ := by
            simpa only [mem_preimage, Niemytzki.ofPlane_toPlane] using hball hd
          have hmem : w.val ∈ U₀ := hpw ▸ hpU₀
          exact Or.inr ⟨w, hmem, rfl⟩
      · intro hneg
        cases b
        · refine ⟨ε, hε_pos, hε_le, ?_⟩
          rintro w ⟨p, ⟨h1, h2, h3, h4⟩, hpw⟩
          have hd : dist p.toPlane (0, 2) < ε₀ := by
            rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, sub_zero, abs_of_pos h1,
              abs_of_neg (by linarith)]
            exact ⟨h2.trans hε_lt, by linarith⟩
          have hpU₀ : chartBase p ∈ U₀ := by
            simpa only [mem_preimage, Niemytzki.ofPlane_toPlane] using hball hd
          have hmem : w.val ∈ U₀ := hpw ▸ hpU₀
          exact Or.inr ⟨w, hmem, rfl⟩
        · simp only [↓reduceIte, mem_insert_iff, reduceCtorEq, mem_image, mem_preimage, and_false,
            exists_false, or_self, U] at hneg
    have hV_open : IsOpen V :=
      isOpenEmbedding_old.isOpenMap _ (hV₀.preimage continuous_subtypeVal)
    refine ⟨U, V, hU_open, hV_open, mem_insert _ _, ⟨z, hzV₀, rfl⟩, ?_⟩
    refine disjoint_left.mpr fun w hwU hwV ↦ ?_
    obtain ⟨v, hv, rfl⟩ := hwV
    rcases hwU with h | ⟨u, hu, huw⟩
    · cases b <;> cases h
    · cases huw
      exact disjoint_left.mp hdisj hu hv
  cases x with
  | old x =>
    cases y with
    | old y =>
      have hne : x ≠ y := fun h ↦ hxy (congrArg Space.old h)
      obtain ⟨U, V, hU, hV, hxU, hyV, hd⟩ := t2_separation hne
      refine ⟨Space.old '' U, Space.old '' V,
        isOpenEmbedding_old.isOpenMap _ hU, isOpenEmbedding_old.isOpenMap _ hV,
        ⟨x, hxU, rfl⟩, ⟨y, hyV, rfl⟩,
        disjoint_image_of_injective isOpenEmbedding_old.injective hd⟩
    | posOrigin =>
      obtain ⟨U, V, hU, hV, hposU, hxV, hd⟩ := hsep_origin_old true x
      exact ⟨V, U, hV, hU, hxV, hposU, hd.symm⟩
    | negOrigin =>
      obtain ⟨U, V, hU, hV, hnegU, hxV, hd⟩ := hsep_origin_old false x
      exact ⟨V, U, hV, hU, hxV, hnegU, hd.symm⟩
  | posOrigin =>
    cases y with
    | old y => exact hsep_origin_old true y
    | posOrigin => exact (hxy rfl).elim
    | negOrigin =>
      obtain ⟨V₁, V₂, hV₁, hV₂, hd, hQ₁, hQ₂⟩ := exists_disjoint_open_quadrants
      let U₁ : Set Space := insert Space.posOrigin (Space.old '' (Subtype.val ⁻¹' V₁))
      let U₂ : Set Space := insert Space.negOrigin (Space.old '' (Subtype.val ⁻¹' V₂))
      have hU₁ : IsOpen U₁ := by
        refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
        · have heq : Space.old ⁻¹' U₁ = Subtype.val ⁻¹' V₁ := by ext w; simp only [mem_preimage,
            mem_insert_iff, reduceCtorEq, mem_image, Space.old.injEq, exists_eq_right, false_or, U₁]
          rw [heq]
          exact hV₁.preimage continuous_subtypeVal
        · intro _
          exact ⟨1 / 2, by norm_num, le_rfl, fun w hw ↦ Or.inr ⟨w, hQ₁ hw, rfl⟩⟩
        · intro h
          simp only [mem_insert_iff, reduceCtorEq, mem_image, mem_preimage, and_false,
              exists_false, or_self, U₁] at h
      have hU₂ : IsOpen U₂ := by
        refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
        · have heq : Space.old ⁻¹' U₂ = Subtype.val ⁻¹' V₂ := by ext w; simp only [mem_preimage,
            mem_insert_iff, reduceCtorEq, mem_image, Space.old.injEq, exists_eq_right, false_or, U₂]
          rw [heq]
          exact hV₂.preimage continuous_subtypeVal
        · intro h
          simp only [mem_insert_iff, reduceCtorEq, mem_image, mem_preimage, and_false,
              exists_false, or_self, U₂] at h
        · intro _
          exact ⟨1 / 2, by norm_num, le_rfl, fun w hw ↦ Or.inr ⟨w, hQ₂ hw, rfl⟩⟩
      refine ⟨U₁, U₂, hU₁, hU₂, mem_insert _ _, mem_insert _ _, ?_⟩
      refine disjoint_left.mpr fun w hw₁ hw₂ ↦ ?_
      rcases hw₁ with rfl | ⟨u, hu, rfl⟩
      · rcases hw₂ with h | ⟨v, -, hv⟩
        · cases h
        · cases hv
      · rcases hw₂ with h | ⟨v, hv, huv⟩
        · cases h
        · cases huv
          exact disjoint_left.mp hd hu hv
  | negOrigin =>
    cases y with
    | old y => exact hsep_origin_old false y
    | posOrigin =>
      obtain ⟨V₁, V₂, hV₁, hV₂, hd, hQ₁, hQ₂⟩ := exists_disjoint_open_quadrants
      let U₁ : Set Space := insert Space.posOrigin (Space.old '' (Subtype.val ⁻¹' V₁))
      let U₂ : Set Space := insert Space.negOrigin (Space.old '' (Subtype.val ⁻¹' V₂))
      have hU₁ : IsOpen U₁ := by
        refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
        · have heq : Space.old ⁻¹' U₁ = Subtype.val ⁻¹' V₁ := by ext w; simp only [mem_preimage,
            mem_insert_iff, reduceCtorEq, mem_image, Space.old.injEq, exists_eq_right, false_or, U₁]
          rw [heq]
          exact hV₁.preimage continuous_subtypeVal
        · intro _
          exact ⟨1 / 2, by norm_num, le_rfl, fun w hw ↦ Or.inr ⟨w, hQ₁ hw, rfl⟩⟩
        · intro h
          simp only [mem_insert_iff, reduceCtorEq, mem_image, mem_preimage, and_false,
              exists_false, or_self, U₁] at h
      have hU₂ : IsOpen U₂ := by
        refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
        · have heq : Space.old ⁻¹' U₂ = Subtype.val ⁻¹' V₂ := by ext w; simp only [mem_preimage,
            mem_insert_iff, reduceCtorEq, mem_image, Space.old.injEq, exists_eq_right, false_or, U₂]
          rw [heq]
          exact hV₂.preimage continuous_subtypeVal
        · intro h
          simp only [mem_insert_iff, reduceCtorEq, mem_image, mem_preimage, and_false,
              exists_false, or_self, U₂] at h
        · intro _
          exact ⟨1 / 2, by norm_num, le_rfl, fun w hw ↦ Or.inr ⟨w, hQ₂ hw, rfl⟩⟩
      refine ⟨U₂, U₁, hU₂, hU₁, mem_insert _ _, mem_insert _ _, ?_⟩
      refine disjoint_left.mpr fun w hw₂ hw₁ ↦ ?_
      rcases hw₁ with rfl | ⟨u, hu, rfl⟩
      · rcases hw₂ with h | ⟨v, -, hv⟩
        · cases h
        · cases hv
      · rcases hw₂ with h | ⟨v, hv, huv⟩
        · cases h
        · cases huv
          exact disjoint_left.mp hd hu hv
    | negOrigin => exact (hxy rfl).elim

/-- `Space` is not Urysohn: every pair of open neighbourhoods of `posOrigin` and `negOrigin`
have closures meeting along the horizontal segment `(0, min ε η) × {2}` in level `0` of copy
`0`. -/
theorem not_urysohnSpace : ¬T25Space Space := by
  intro h25
  have hdisj := disjoint_lift'_closure_nhds.mpr (show Space.posOrigin ≠ Space.negOrigin by
    intro h; cases h)
  rw [Filter.disjoint_iff] at hdisj
  obtain ⟨A, hA, B, hB, hAB⟩ := hdisj
  obtain ⟨U, hU, hUcl⟩ := (Filter.mem_lift'_sets (monotone_closure Space)).mp hA
  obtain ⟨V, hV, hVcl⟩ := (Filter.mem_lift'_sets (monotone_closure Space)).mp hB
  obtain ⟨U₀, hU₀U, hU₀o, hposU₀⟩ := mem_nhds_iff.mp hU
  obtain ⟨V₀, hV₀V, hV₀o, hnegV₀⟩ := mem_nhds_iff.mp hV
  obtain ⟨ε, hε, hleε, hQpos⟩ := (isOpen_iff.mp hU₀o).2.1 hposU₀
  obtain ⟨η, hη, -, hQneg⟩ := (isOpen_iff.mp hV₀o).2.2 hnegV₀
  let m : ℝ := min ε η
  have hm : 0 < m := lt_min hε hη
  have hme : m ≤ ε := min_le_left _ _
  have hmn : m ≤ η := min_le_right _ _
  have hm_half : m ≤ 1 / 2 := hme.trans hleε
  let x₀ : ℝ := m / 2
  have hx₀_pos : 0 < x₀ := half_pos hm
  have hx₀_lt_m : x₀ < m := half_lt_self hm
  have hz_ne : chartBase (Niemytzki.ofPlane (x₀, 2)) ≠ ⟨basePt⟩ :=
    chartBase_ne_basePt (by
      rw [Niemytzki.toPlane_ofPlane (q := (x₀, 2)) (by norm_num)]
      exact hx₀_pos.ne')
  let z : Space := Space.old ⟨chartBase (Niemytzki.ofPlane (x₀, 2)), hz_ne⟩
  have hcl_pos : z ∈ closure U₀ := by
    let seq (k : ℕ) : Punctured :=
      ⟨chartBase (Niemytzki.ofPlane (x₀, 2 + m / ((k : ℝ) + 2))),
        chartBase_ne_basePt (by
          rw [Niemytzki.toPlane_ofPlane (q := (x₀, 2 + m / ((k : ℝ) + 2))) (by positivity)]
          exact hx₀_pos.ne')⟩
    have hmem (k : ℕ) : Space.old (seq k) ∈ U₀ := by
      apply hQpos
      refine ⟨Niemytzki.ofPlane (x₀, 2 + m / ((k : ℝ) + 2)), ?_, rfl⟩
      have hpos_y : 0 ≤ 2 + m / ((k : ℝ) + 2) := by positivity
      have hdiv_pos : 0 < m / ((k : ℝ) + 2) := by positivity
      have hdiv_lt : m / ((k : ℝ) + 2) < m := div_lt_self hm (by linarith)
      have htp := Niemytzki.toPlane_ofPlane (q := (x₀, 2 + m / ((k : ℝ) + 2))) hpos_y
      change 0 < (Niemytzki.ofPlane _).toPlane.1 ∧ (Niemytzki.ofPlane _).toPlane.1 < ε ∧
        2 < (Niemytzki.ofPlane _).toPlane.2 ∧ (Niemytzki.ofPlane _).toPlane.2 < 2 + ε
      rw [htp]
      exact ⟨hx₀_pos, hx₀_lt_m.trans_le hme, by linarith, by linarith⟩
    have htend_plane : Tendsto (fun k : ℕ ↦ ((x₀, 2 + m / ((k : ℝ) + 2)) : ℝ × ℝ))
        atTop (𝓝 (x₀, 2)) := by
      refine Tendsto.prodMk_nhds tendsto_const_nhds ?_
      have h1 : Tendsto (fun k : ℕ ↦ (k : ℝ) + 2) atTop atTop :=
        tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
      have h2 : Tendsto (fun k : ℕ ↦ (2 : ℝ) + m / ((k : ℝ) + 2)) atTop (𝓝 (2 + 0)) :=
        tendsto_const_nhds.add (tendsto_const_nhds.div_atTop h1)
      simpa only [add_zero] using h2
    have htend_H : Tendsto (fun k : ℕ ↦ (seq k).val) atTop
        (𝓝 (chartBase (Niemytzki.ofPlane (x₀, 2)))) :=
      (continuous_chartBase.continuousAt.comp
        (Niemytzki.continuousAt_ofPlane (by norm_num))).tendsto.comp htend_plane
    have htend_P : Tendsto seq atTop (𝓝 ⟨chartBase (Niemytzki.ofPlane (x₀, 2)), hz_ne⟩) :=
      tendsto_subtype_rng.mpr htend_H
    have htend_S : Tendsto (fun k ↦ Space.old (seq k)) atTop (𝓝 z) :=
      (isOpenEmbedding_old.continuous.tendsto _).comp htend_P
    exact mem_closure_of_tendsto htend_S (Eventually.of_forall hmem)
  have hcl_neg : z ∈ closure V₀ := by
    let seq (k : ℕ) : Punctured :=
      ⟨chartBase (Niemytzki.ofPlane (x₀, 2 - m / ((k : ℝ) + 2))),
        chartBase_ne_basePt (by
          have hle1 : m / ((k : ℝ) + 2) ≤ 1 := by
            have hk : (1 : ℝ) ≤ (k : ℝ) + 2 := by linarith
            exact (div_le_self hm.le hk).trans (by linarith)
          rw [Niemytzki.toPlane_ofPlane (q := (x₀, 2 - m / ((k : ℝ) + 2))) (by linarith)]
          exact hx₀_pos.ne')⟩
    have hmem (k : ℕ) : Space.old (seq k) ∈ V₀ := by
      apply hQneg
      refine ⟨Niemytzki.ofPlane (x₀, 2 - m / ((k : ℝ) + 2)), ?_, rfl⟩
      have hdiv_pos : 0 < m / ((k : ℝ) + 2) := by positivity
      have hdiv_lt : m / ((k : ℝ) + 2) < m := div_lt_self hm (by linarith)
      have hpos_y : 0 ≤ 2 - m / ((k : ℝ) + 2) := by linarith
      have htp := Niemytzki.toPlane_ofPlane (q := (x₀, 2 - m / ((k : ℝ) + 2))) hpos_y
      change 0 < (Niemytzki.ofPlane _).toPlane.1 ∧ (Niemytzki.ofPlane _).toPlane.1 < η ∧
        2 - η < (Niemytzki.ofPlane _).toPlane.2 ∧ (Niemytzki.ofPlane _).toPlane.2 < 2
      rw [htp]
      exact ⟨hx₀_pos, hx₀_lt_m.trans_le hmn, by linarith, by linarith⟩
    have htend_plane : Tendsto (fun k : ℕ ↦ ((x₀, 2 - m / ((k : ℝ) + 2)) : ℝ × ℝ))
        atTop (𝓝 (x₀, 2)) := by
      refine Tendsto.prodMk_nhds tendsto_const_nhds ?_
      have h1 : Tendsto (fun k : ℕ ↦ (k : ℝ) + 2) atTop atTop :=
        tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
      have h2 : Tendsto (fun k : ℕ ↦ (2 : ℝ) - m / ((k : ℝ) + 2)) atTop (𝓝 (2 - 0)) :=
        tendsto_const_nhds.sub (tendsto_const_nhds.div_atTop h1)
      simpa only [sub_zero] using h2
    have htend_H : Tendsto (fun k : ℕ ↦ (seq k).val) atTop
        (𝓝 (chartBase (Niemytzki.ofPlane (x₀, 2)))) :=
      (continuous_chartBase.continuousAt.comp
        (Niemytzki.continuousAt_ofPlane (by norm_num))).tendsto.comp htend_plane
    have htend_P : Tendsto seq atTop (𝓝 ⟨chartBase (Niemytzki.ofPlane (x₀, 2)), hz_ne⟩) :=
      tendsto_subtype_rng.mpr htend_H
    have htend_S : Tendsto (fun k ↦ Space.old (seq k)) atTop (𝓝 z) :=
      (isOpenEmbedding_old.continuous.tendsto _).comp htend_P
    exact mem_closure_of_tendsto htend_S (Eventually.of_forall hmem)
  have hzA : z ∈ A := hUcl (closure_mono hU₀U hcl_pos)
  have hzB : z ∈ B := hVcl (closure_mono hV₀V hcl_neg)
  exact disjoint_left.mp hAB hzA hzB

/-! ### Strong connectedness, countable metacompactness, and local path connectedness -/

/-- `range Space.old` is dense in `Space`. -/
theorem denseRange_old : DenseRange Space.old := by
  refine dense_iff_inter_open.mpr fun U hU hne ↦ ?_
  obtain ⟨w, hwU⟩ := hne
  cases w with
  | old z => exact ⟨Space.old z, hwU, z, rfl⟩
  | posOrigin =>
    obtain ⟨ε, hε, -, hQ⟩ := (isOpen_iff.mp hU).2.1 hwU
    let p := Niemytzki.ofPlane (ε / 2, 2 + ε / 2)
    have hp_ne : chartBase p ≠ ⟨basePt⟩ := chartBase_ne_basePt (by
      rw [Niemytzki.toPlane_ofPlane (q := (ε / 2, 2 + ε / 2)) (by linarith)]
      exact (half_pos hε).ne')
    let z : Punctured := ⟨chartBase p, hp_ne⟩
    have hzQ : z ∈ quadPos ε := by
      refine ⟨p, ?_, rfl⟩
      have htp := Niemytzki.toPlane_ofPlane (q := (ε / 2, 2 + ε / 2)) (by linarith)
      change 0 < p.toPlane.1 ∧ p.toPlane.1 < ε ∧ 2 < p.toPlane.2 ∧ p.toPlane.2 < 2 + ε
      dsimp only [p]
      rw [htp]
      exact ⟨half_pos hε, half_lt_self hε, by linarith, by linarith⟩
    exact ⟨Space.old z, hQ hzQ, z, rfl⟩
  | negOrigin =>
    obtain ⟨ε, hε, hle, hQ⟩ := (isOpen_iff.mp hU).2.2 hwU
    let p := Niemytzki.ofPlane (ε / 2, 2 - ε / 2)
    have hp_ne : chartBase p ≠ ⟨basePt⟩ := chartBase_ne_basePt (by
      rw [Niemytzki.toPlane_ofPlane (q := (ε / 2, 2 - ε / 2)) (by linarith)]
      exact (half_pos hε).ne')
    let z : Punctured := ⟨chartBase p, hp_ne⟩
    have hzQ : z ∈ quadNeg ε := by
      refine ⟨p, ?_, rfl⟩
      have htp := Niemytzki.toPlane_ofPlane (q := (ε / 2, 2 - ε / 2)) (by linarith)
      change 0 < p.toPlane.1 ∧ p.toPlane.1 < ε ∧ 2 - ε < p.toPlane.2 ∧ p.toPlane.2 < 2
      dsimp only [p]
      rw [htp]
      exact ⟨half_pos hε, half_lt_self hε, by linarith, by linarith⟩
    exact ⟨Space.old z, hQ hzQ, z, rfl⟩

/-- `Space` is strongly connected: `Punctured` is strongly connected and embeds densely via
`Space.old`. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace Space := by
  refine ⟨fun f x y ↦ ?_⟩
  let _ : StronglyConnectedSpace Punctured := stronglyConnectedSpace_compl_basePt
  have hnon : Nonempty Punctured :=
    ⟨⟨⟨⟨1, 0, Niemytzki.axisPt 0⟩⟩, fun h ↦ one_ne_zero (congrArg (fun z ↦ z.toPoint.index) h)⟩⟩
  obtain ⟨z₀⟩ := hnon
  let c : ℝ := f (Space.old z₀)
  have hconst_old : ∀ z : Punctured, f (Space.old z) = c := fun z ↦
    StronglyConnectedSpace.apply_eq_apply
      (f.comp ⟨Space.old, isOpenEmbedding_old.continuous⟩) z z₀
  have hconst_all : f = ContinuousMap.const Space c := by
    ext w
    have hfun : (f : Space → ℝ) = fun _ ↦ c :=
      denseRange_old.equalizer f.continuous continuous_const (funext hconst_old)
    exact congrFun hfun w
  rw [hconst_all]
  rfl

/-- `Space` is countably metacompact: `range Space.old` is an open countably metacompact subspace
whose complement `{posOrigin, negOrigin}` is finite. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  have hO : IsOpen (range Space.old) := isOpenEmbedding_old.isOpen_range
  have hcm : CountablyMetacompactSpace (range Space.old) :=
    (Homeomorph.countablyMetacompactSpace_iff
      isOpenEmbedding_old.isEmbedding.toHomeomorph).mp countablyMetacompactSpace_compl_basePt
  have hcompl : (range Space.old)ᶜ = {Space.posOrigin, Space.negOrigin} := by
    ext w
    cases w <;> simp
  have hK : IsCountablyCompact (range Space.old)ᶜ := by
    rw [hcompl]
    exact (show ({Space.posOrigin, Space.negOrigin} : Set Space).Finite by simp).isCompact
      |>.isCountablyCompact
  exact countablyMetacompactSpace_of_open_of_countablyCompact_compl hO hK

private theorem joinedIn_posOrigin_quadPos {O : Set Space}
    {ε : ℝ} (hQ : quadPos ε ⊆ Space.old ⁻¹' O) (hposO : Space.posOrigin ∈ O)
    {z : Punctured} (hz : z ∈ quadPos ε) : JoinedIn O Space.posOrigin (Space.old z) := by
  obtain ⟨p, ⟨h1, h2, h3, h4⟩, hpw⟩ := hz
  let x : ℝ := p.toPlane.1
  let y : ℝ := p.toPlane.2 - 2
  have hx0 : 0 < x := h1
  have hy0 : 0 < y := by dsimp only [y]; linarith
  have hpt_ne (t : unitInterval) (ht : 0 < (t : ℝ)) :
      chartBase (Niemytzki.ofPlane ((t : ℝ) * x, 2 + (t : ℝ) * y)) ≠ ⟨basePt⟩ :=
    chartBase_ne_basePt (by
      have hy_nonneg : 0 ≤ 2 + (t : ℝ) * y := by positivity
      rw [Niemytzki.toPlane_ofPlane (q := ((t : ℝ) * x, 2 + (t : ℝ) * y)) hy_nonneg]
      exact (mul_pos ht hx0).ne')
  let γfun (t : unitInterval) : Space :=
    if ht : 0 < (t : ℝ) then
      Space.old ⟨chartBase (Niemytzki.ofPlane ((t : ℝ) * x, 2 + (t : ℝ) * y)), hpt_ne t ht⟩
    else Space.posOrigin
  have hγ_cont : Continuous γfun := by
    refine continuous_iff_continuousAt.mpr fun t ↦ ?_
    by_cases ht : 0 < (t : ℝ)
    · have hopen_I : IsOpen ({s : unitInterval | 0 < (s : ℝ)}) :=
        isOpen_lt continuous_const continuous_subtypeVal
      have hcont_on : ContinuousOn γfun {s : unitInterval | 0 < (s : ℝ)} := by
        refine continuousOn_iff_continuous_domRestrict.mpr ?_
        have hplane : Continuous (fun s : {s : unitInterval // 0 < (s : ℝ)} ↦
            (((s.val : ℝ) * x, 2 + (s.val : ℝ) * y) : ℝ × ℝ)) :=
          ((continuous_subtypeVal.comp continuous_subtypeVal).mul continuous_const).prodMk
            (continuous_const.add
              ((continuous_subtypeVal.comp continuous_subtypeVal).mul continuous_const))
        have hniem : Continuous (fun s : {s : unitInterval // 0 < (s : ℝ)} ↦
            Niemytzki.ofPlane ((s.val : ℝ) * x, 2 + (s.val : ℝ) * y)) := by
          refine continuous_iff_continuousAt.mpr fun s ↦ ?_
          have hpos_y : 0 < 2 + (s.val : ℝ) * y := by
            have := s.property
            positivity
          exact (Niemytzki.continuousAt_ofPlane hpos_y).comp hplane.continuousAt
        have hP : Continuous (fun s : {s : unitInterval // 0 < (s : ℝ)} ↦
            (⟨chartBase (Niemytzki.ofPlane ((s.val : ℝ) * x, 2 + (s.val : ℝ) * y)),
              hpt_ne s.val s.property⟩ : Punctured)) :=
          (continuous_chartBase.comp hniem).subtype_mk _
        have heq : Set.domRestrict {s : unitInterval | 0 < (s : ℝ)} γfun =
            fun s ↦ Space.old ⟨chartBase (Niemytzki.ofPlane ((s.val : ℝ) * x, 2 + (s.val : ℝ) * y)),
              hpt_ne s.val s.property⟩ := by
          funext s
          change γfun s.val = _
          dsimp only [γfun]
          split_ifs with h
          · rfl
          · exact (h s.property).elim
        rw [heq]
        exact isOpenEmbedding_old.continuous.comp hP
      exact hcont_on.continuousAt (hopen_I.mem_nhds ht)
    · have ht0 : (t : ℝ) = 0 := le_antisymm (not_lt.mp ht) t.property.1
      have hγt : γfun t = Space.posOrigin := by
        dsimp only [γfun]
        split_ifs
        rfl
      rw [ContinuousAt, hγt, tendsto_nhds]
      intro W hW hposW
      obtain ⟨δ, hδ, -, hQW⟩ := (isOpen_iff.mp hW).2.1 hposW
      let c : ℝ := min (δ / x) (δ / y)
      have hc : 0 < c := lt_min (div_pos hδ hx0) (div_pos hδ hy0)
      have hopen_small : IsOpen ({s : unitInterval | (s : ℝ) < c}) :=
        isOpen_lt continuous_subtypeVal continuous_const
      filter_upwards [hopen_small.mem_nhds (show (t : ℝ) < c by rw [ht0]; exact hc)] with s hs
      change γfun s ∈ W
      dsimp only [γfun]
      split_ifs with hs0
      · apply hQW
        refine ⟨Niemytzki.ofPlane ((s : ℝ) * x, 2 + (s : ℝ) * y), ?_, rfl⟩
        have hy_nonneg : 0 ≤ 2 + (s : ℝ) * y := by positivity
        have htp := Niemytzki.toPlane_ofPlane (q := ((s : ℝ) * x, 2 + (s : ℝ) * y)) hy_nonneg
        change 0 < (Niemytzki.ofPlane _).toPlane.1 ∧ (Niemytzki.ofPlane _).toPlane.1 < δ ∧
          2 < (Niemytzki.ofPlane _).toPlane.2 ∧ (Niemytzki.ofPlane _).toPlane.2 < 2 + δ
        rw [htp]
        have hsx : (s : ℝ) * x < δ := (lt_div_iff₀ hx0).mp (hs.trans_le (min_le_left _ _))
        have hsy : (s : ℝ) * y < δ := (lt_div_iff₀ hy0).mp (hs.trans_le (min_le_right _ _))
        exact ⟨mul_pos hs0 hx0, hsx, by linarith [mul_pos hs0 hy0], by linarith⟩
      · exact hposW
  let γ : Path Space.posOrigin (Space.old z) :=
    { toFun := γfun
      continuous_toFun := hγ_cont
      source' := by
        dsimp only [γfun]
        split_ifs with h
        · simp only [Icc.coe_zero, lt_self_iff_false] at h
        · rfl
      target' := by
        dsimp only [γfun]
        split_ifs with h
        · congr 1
          apply Subtype.ext
          change chartBase (Niemytzki.ofPlane (1 * x, 2 + 1 * y)) = z.val
          rw [one_mul, one_mul]
          have hpeq : Niemytzki.ofPlane (x, 2 + y) = p := by
            have : (x, 2 + y) = p.toPlane := Prod.ext rfl (by dsimp only [y]; ring)
            rw [this, Niemytzki.ofPlane_toPlane]
          rw [hpeq]
          exact hpw
        · simp only [Icc.coe_one, zero_lt_one, not_true_eq_false] at h }
  refine ⟨γ, fun t ↦ ?_⟩
  change γfun t ∈ O
  dsimp only [γfun]
  split_ifs with ht
  · apply hQ
    refine ⟨Niemytzki.ofPlane ((t : ℝ) * x, 2 + (t : ℝ) * y), ?_, rfl⟩
    have hy_nonneg : 0 ≤ 2 + (t : ℝ) * y := by positivity
    have htp := Niemytzki.toPlane_ofPlane (q := ((t : ℝ) * x, 2 + (t : ℝ) * y)) hy_nonneg
    change 0 < (Niemytzki.ofPlane _).toPlane.1 ∧ (Niemytzki.ofPlane _).toPlane.1 < ε ∧
      2 < (Niemytzki.ofPlane _).toPlane.2 ∧ (Niemytzki.ofPlane _).toPlane.2 < 2 + ε
    rw [htp]
    have htx : (t : ℝ) * x < ε := (mul_le_of_le_one_left hx0.le t.property.2).trans_lt h2
    have hty : (t : ℝ) * y < ε := by
      have hy_lt : y < ε := by dsimp only [y]; linarith
      exact (mul_le_of_le_one_left hy0.le t.property.2).trans_lt hy_lt
    exact ⟨mul_pos ht hx0, htx, by linarith [mul_pos ht hy0], by linarith⟩
  · exact hposO

private theorem joinedIn_negOrigin_quadNeg {O : Set Space}
    {ε : ℝ} (hle : ε ≤ 1 / 2) (hQ : quadNeg ε ⊆ Space.old ⁻¹' O)
    (hnegO : Space.negOrigin ∈ O) {z : Punctured} (hz : z ∈ quadNeg ε) :
    JoinedIn O Space.negOrigin (Space.old z) := by
  obtain ⟨p, ⟨h1, h2, h3, h4⟩, hpw⟩ := hz
  let x : ℝ := p.toPlane.1
  let y : ℝ := 2 - p.toPlane.2
  have hx0 : 0 < x := h1
  have hy0 : 0 < y := by dsimp only [y]; linarith
  have hy_lt : y < ε := by dsimp only [y]; linarith
  have hy_nonneg (t : unitInterval) : 0 < 2 - (t : ℝ) * y := by
    have hty : (t : ℝ) * y ≤ y := mul_le_of_le_one_left hy0.le t.property.2
    linarith
  have hpt_ne (t : unitInterval) (ht : 0 < (t : ℝ)) :
      chartBase (Niemytzki.ofPlane ((t : ℝ) * x, 2 - (t : ℝ) * y)) ≠ ⟨basePt⟩ :=
    chartBase_ne_basePt (by
      rw [Niemytzki.toPlane_ofPlane (q := ((t : ℝ) * x, 2 - (t : ℝ) * y)) (hy_nonneg t).le]
      exact (mul_pos ht hx0).ne')
  let γfun (t : unitInterval) : Space :=
    if ht : 0 < (t : ℝ) then
      Space.old ⟨chartBase (Niemytzki.ofPlane ((t : ℝ) * x, 2 - (t : ℝ) * y)), hpt_ne t ht⟩
    else Space.negOrigin
  have hγ_cont : Continuous γfun := by
    refine continuous_iff_continuousAt.mpr fun t ↦ ?_
    by_cases ht : 0 < (t : ℝ)
    · have hopen_I : IsOpen ({s : unitInterval | 0 < (s : ℝ)}) :=
        isOpen_lt continuous_const continuous_subtypeVal
      have hcont_on : ContinuousOn γfun {s : unitInterval | 0 < (s : ℝ)} := by
        refine continuousOn_iff_continuous_domRestrict.mpr ?_
        have hplane : Continuous (fun s : {s : unitInterval // 0 < (s : ℝ)} ↦
            (((s.val : ℝ) * x, 2 - (s.val : ℝ) * y) : ℝ × ℝ)) :=
          ((continuous_subtypeVal.comp continuous_subtypeVal).mul continuous_const).prodMk
            (continuous_const.sub
              ((continuous_subtypeVal.comp continuous_subtypeVal).mul continuous_const))
        have hniem : Continuous (fun s : {s : unitInterval // 0 < (s : ℝ)} ↦
            Niemytzki.ofPlane ((s.val : ℝ) * x, 2 - (s.val : ℝ) * y)) := by
          refine continuous_iff_continuousAt.mpr fun s ↦ ?_
          exact (Niemytzki.continuousAt_ofPlane (hy_nonneg s.val)).comp hplane.continuousAt
        have hP : Continuous (fun s : {s : unitInterval // 0 < (s : ℝ)} ↦
            (⟨chartBase (Niemytzki.ofPlane ((s.val : ℝ) * x, 2 - (s.val : ℝ) * y)),
              hpt_ne s.val s.property⟩ : Punctured)) :=
          (continuous_chartBase.comp hniem).subtype_mk _
        have heq : Set.domRestrict {s : unitInterval | 0 < (s : ℝ)} γfun =
            fun s ↦ Space.old ⟨chartBase (Niemytzki.ofPlane ((s.val : ℝ) * x, 2 - (s.val : ℝ) * y)),
              hpt_ne s.val s.property⟩ := by
          funext s
          change γfun s.val = _
          dsimp only [γfun]
          split_ifs with h
          · rfl
          · exact (h s.property).elim
        rw [heq]
        exact isOpenEmbedding_old.continuous.comp hP
      exact hcont_on.continuousAt (hopen_I.mem_nhds ht)
    · have ht0 : (t : ℝ) = 0 := le_antisymm (not_lt.mp ht) t.property.1
      have hγt : γfun t = Space.negOrigin := by
        dsimp only [γfun]
        split_ifs
        rfl
      rw [ContinuousAt, hγt, tendsto_nhds]
      intro W hW hnegW
      obtain ⟨δ, hδ, -, hQW⟩ := (isOpen_iff.mp hW).2.2 hnegW
      let c : ℝ := min (δ / x) (δ / y)
      have hc : 0 < c := lt_min (div_pos hδ hx0) (div_pos hδ hy0)
      have hopen_small : IsOpen ({s : unitInterval | (s : ℝ) < c}) :=
        isOpen_lt continuous_subtypeVal continuous_const
      filter_upwards [hopen_small.mem_nhds (show (t : ℝ) < c by rw [ht0]; exact hc)] with s hs
      change γfun s ∈ W
      dsimp only [γfun]
      split_ifs with hs0
      · apply hQW
        refine ⟨Niemytzki.ofPlane ((s : ℝ) * x, 2 - (s : ℝ) * y), ?_, rfl⟩
        have htp := Niemytzki.toPlane_ofPlane (q := ((s : ℝ) * x, 2 - (s : ℝ) * y))
          (hy_nonneg s).le
        change 0 < (Niemytzki.ofPlane _).toPlane.1 ∧ (Niemytzki.ofPlane _).toPlane.1 < δ ∧
          2 - δ < (Niemytzki.ofPlane _).toPlane.2 ∧ (Niemytzki.ofPlane _).toPlane.2 < 2
        rw [htp]
        have hsx : (s : ℝ) * x < δ := (lt_div_iff₀ hx0).mp (hs.trans_le (min_le_left _ _))
        have hsy : (s : ℝ) * y < δ := (lt_div_iff₀ hy0).mp (hs.trans_le (min_le_right _ _))
        exact ⟨mul_pos hs0 hx0, hsx, by linarith, by linarith [mul_pos hs0 hy0]⟩
      · exact hnegW
  let γ : Path Space.negOrigin (Space.old z) :=
    { toFun := γfun
      continuous_toFun := hγ_cont
      source' := by
        dsimp only [γfun]
        split_ifs with h
        · simp only [Icc.coe_zero, lt_self_iff_false] at h
        · rfl
      target' := by
        dsimp only [γfun]
        split_ifs with h
        · congr 1
          apply Subtype.ext
          change chartBase (Niemytzki.ofPlane (1 * x, 2 - 1 * y)) = z.val
          rw [one_mul, one_mul]
          have hpeq : Niemytzki.ofPlane (x, 2 - y) = p := by
            have : (x, 2 - y) = p.toPlane := Prod.ext rfl (by dsimp only [y]; ring)
            rw [this, Niemytzki.ofPlane_toPlane]
          rw [hpeq]
          exact hpw
        · simp only [Icc.coe_one, zero_lt_one, not_true_eq_false] at h }
  refine ⟨γ, fun t ↦ ?_⟩
  change γfun t ∈ O
  dsimp only [γfun]
  split_ifs with ht
  · apply hQ
    refine ⟨Niemytzki.ofPlane ((t : ℝ) * x, 2 - (t : ℝ) * y), ?_, rfl⟩
    have htp := Niemytzki.toPlane_ofPlane (q := ((t : ℝ) * x, 2 - (t : ℝ) * y))
      (hy_nonneg t).le
    change 0 < (Niemytzki.ofPlane _).toPlane.1 ∧ (Niemytzki.ofPlane _).toPlane.1 < ε ∧
      2 - ε < (Niemytzki.ofPlane _).toPlane.2 ∧ (Niemytzki.ofPlane _).toPlane.2 < 2
    rw [htp]
    have htx : (t : ℝ) * x < ε := (mul_le_of_le_one_left hx0.le t.property.2).trans_lt h2
    have hty : (t : ℝ) * y < ε := (mul_le_of_le_one_left hy0.le t.property.2).trans_lt hy_lt
    exact ⟨mul_pos ht hx0, htx, by linarith, by linarith [mul_pos ht hy0]⟩
  · exact hnegO

/-- `Space` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace Space := by
  let _ : T2Space Space := t2Space
  let _ : LocallyPathConnectedSpace Punctured :=
    isOpen_compl_singleton.isOpenEmbedding_subtypeVal.locallyPathConnectedSpace
  refine ⟨fun x ↦ hasBasis_self.mpr fun U hU ↦ ?_⟩
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.mp hU
  cases x with
  | old z =>
    have hO' : Space.old ⁻¹' O ∈ 𝓝 z := (hO.preimage isOpenEmbedding_old.continuous).mem_nhds hxO
    obtain ⟨V, ⟨hVnhds, hVpc⟩, hVO⟩ :=
      (LocallyPathConnectedSpace.path_connected_basis z).mem_iff.mp hO'
    refine ⟨Space.old '' V, isOpenEmbedding_old.isOpenMap.image_mem_nhds hVnhds,
      hVpc.image isOpenEmbedding_old.continuous, ?_⟩
    rintro _ ⟨w, hw, rfl⟩
    exact hOU (hVO hw)
  | posOrigin =>
    let O' : Set Space := O \ {Space.negOrigin}
    have hO'o : IsOpen O' := hO.sdiff isClosed_singleton
    have hposO' : Space.posOrigin ∈ O' := ⟨hxO, by intro h; cases h⟩
    obtain ⟨ε, hε, hle, hQ⟩ := (isOpen_iff.mp hO'o).2.1 hposO'
    let C : Set Space := {w | JoinedIn O' Space.posOrigin w}
    have hC_open : IsOpen C := by
      refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
      · apply isOpen_iff_mem_nhds.mpr
        intro z hz
        have hzO' : Space.old z ∈ O' := hz.target_mem
        obtain ⟨V, ⟨hVnhds, hVpc⟩, hVO'⟩ :=
          (LocallyPathConnectedSpace.path_connected_basis z).mem_iff.mp
            ((hO'o.preimage isOpenEmbedding_old.continuous).mem_nhds hzO')
        refine mem_of_superset hVnhds fun w hw ↦ ?_
        have hjoin := hVpc.joinedIn z (mem_of_mem_nhds hVnhds) w hw
        have hmap : JoinedIn O' (Space.old z) (Space.old w) :=
          (hjoin.map isOpenEmbedding_old.continuous.continuousOn).mono (image_subset_iff.mpr hVO')
        exact hz.trans hmap
      · intro _
        exact ⟨ε, hε, hle, fun z hz ↦ joinedIn_posOrigin_quadPos hQ hposO' hz⟩
      · intro hnegC
        exact (hnegC.target_mem.2 rfl).elim
    have hposC : Space.posOrigin ∈ C := JoinedIn.refl hposO'
    have hC_pc : IsPathConnected C := by
      refine ⟨Space.posOrigin, hposC, fun w hw ↦ ?_⟩
      obtain ⟨γ, hγ⟩ := hw
      refine ⟨γ, fun t ↦ ?_⟩
      let δ : Path Space.posOrigin (γ t) :=
        { toFun := fun s ↦ γ ⟨s.val * t.val, mul_nonneg s.property.1 t.property.1,
            (mul_le_of_le_one_left t.property.1 s.property.2).trans t.property.2⟩
          continuous_toFun := γ.continuous.comp
            ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
          source' := by simp only [Icc.coe_zero, zero_mul, Icc.mk_zero, Path.source]
          target' := by simp only [Icc.coe_one, one_mul, Subtype.coe_eta] }
      exact ⟨δ, fun s ↦ hγ _⟩
    exact ⟨C, hC_open.mem_nhds hposC, hC_pc, fun w hw ↦ hOU hw.target_mem.1⟩
  | negOrigin =>
    let O' : Set Space := O \ {Space.posOrigin}
    have hO'o : IsOpen O' := hO.sdiff isClosed_singleton
    have hnegO' : Space.negOrigin ∈ O' := ⟨hxO, by intro h; cases h⟩
    obtain ⟨ε, hε, hle, hQ⟩ := (isOpen_iff.mp hO'o).2.2 hnegO'
    let C : Set Space := {w | JoinedIn O' Space.negOrigin w}
    have hC_open : IsOpen C := by
      refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
      · apply isOpen_iff_mem_nhds.mpr
        intro z hz
        have hzO' : Space.old z ∈ O' := hz.target_mem
        obtain ⟨V, ⟨hVnhds, hVpc⟩, hVO'⟩ :=
          (LocallyPathConnectedSpace.path_connected_basis z).mem_iff.mp
            ((hO'o.preimage isOpenEmbedding_old.continuous).mem_nhds hzO')
        refine mem_of_superset hVnhds fun w hw ↦ ?_
        have hjoin := hVpc.joinedIn z (mem_of_mem_nhds hVnhds) w hw
        have hmap : JoinedIn O' (Space.old z) (Space.old w) :=
          (hjoin.map isOpenEmbedding_old.continuous.continuousOn).mono (image_subset_iff.mpr hVO')
        exact hz.trans hmap
      · intro hposC
        exact (hposC.target_mem.2 rfl).elim
      · intro _
        exact ⟨ε, hε, hle, fun z hz ↦ joinedIn_negOrigin_quadNeg hle hQ hnegO' hz⟩
    have hnegC : Space.negOrigin ∈ C := JoinedIn.refl hnegO'
    have hC_pc : IsPathConnected C := by
      refine ⟨Space.negOrigin, hnegC, fun w hw ↦ ?_⟩
      obtain ⟨γ, hγ⟩ := hw
      refine ⟨γ, fun t ↦ ?_⟩
      let δ : Path Space.negOrigin (γ t) :=
        { toFun := fun s ↦ γ ⟨s.val * t.val, mul_nonneg s.property.1 t.property.1,
            (mul_le_of_le_one_left t.property.1 s.property.2).trans t.property.2⟩
          continuous_toFun := γ.continuous.comp
            ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
          source' := by simp only [Icc.coe_zero, zero_mul, Icc.mk_zero, Path.source]
          target' := by simp only [Icc.coe_one, one_mul, Subtype.coe_eta] }
      exact ⟨δ, fun s ↦ hγ _⟩
    exact ⟨C, hC_open.mem_nhds hnegC, hC_pc, fun w hw ↦ hOU hw.target_mem.1⟩

end TopologyByExample.SplitOriginHewittCorkscrew

end
end _Consolidated_002
