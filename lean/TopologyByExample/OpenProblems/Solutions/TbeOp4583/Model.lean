/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4583.PuncturedLoops

/-!
# A model of the Möbius band and its edge

We realise the Möbius band as the image `Mob` of the unit square `I × I` under an explicit
polynomial map `mobiusMap : I × I → ℝ⁵`, whose fibres are exactly the Möbius identifications
`(0, t) ∼ (1, 1 - t)` (`mobiusMap_eq_iff`). The corestriction `mobQ : I × I → Mob` is then a
quotient map (`isQuotientMap_mobQ`), and `Mob` is compact and Hausdorff.

The open part `{(s, t) | 0 < s < 1, t < 1}` of the square embeds openly both in `Mob` and in the
closed half-plane `ℝ × [0, 1)`. Transporting the punctured-loop invariant (`PuncturedLoops`) along
these two open embeddings shows that the points `mobQ (s, 0)`, `0 < s < 1`, of the edge have the
invariant and the points `mobQ (s, t)`, `0 < s, t < 1`, do not. Hence the closure `edgeSet` of the
set of points with the invariant is a closed set, mapped onto itself by every homeomorphism of
`Mob`, containing every point `mobQ (s, 0)` and missing every point `mobQ (s, t)` with
`0 < s, t < 1`; in particular its complement is dense.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4583

/-- The Möbius identification on the unit square, exactly as in the catalogue statement. -/
def MobRel (p r : I × I) : Prop :=
  p = r ∨
    (p.1 = 0 ∧ r.1 = 1 ∧ (p.2 : ℝ) + (r.2 : ℝ) = 1) ∨
    (p.1 = 1 ∧ r.1 = 0 ∧ (p.2 : ℝ) + (r.2 : ℝ) = 1)

/-- A polynomial map `I × I → ℝ⁵` whose fibres are the Möbius identifications. -/
def mobiusMap (p : I × I) : ℝ × ℝ × ℝ × ℝ × ℝ :=
  ((p.1 : ℝ) * (1 - p.1), (2 * (p.1 : ℝ) - 1) * ((p.1 : ℝ) * (1 - p.1)),
    (1 - 2 * (p.1 : ℝ)) * ((p.2 : ℝ) - 1 / 2), ((p.2 : ℝ) - 1 / 2) ^ 2,
    (p.1 : ℝ) * (1 - p.1) * ((p.2 : ℝ) - 1 / 2))

/-- `mobiusMap` is continuous. -/
theorem continuous_mobiusMap : Continuous mobiusMap := by
  unfold mobiusMap
  fun_prop

/-- The fibres of `mobiusMap` are the Möbius identifications. -/
theorem mobiusMap_eq_iff (p r : I × I) : mobiusMap p = mobiusMap r ↔ MobRel p r := by
  obtain ⟨⟨s, hs0, hs1⟩, ⟨t, ht0, ht1⟩⟩ := p
  obtain ⟨⟨s', hs0', hs1'⟩, ⟨t', ht0', ht1'⟩⟩ := r
  simp only [mobiusMap, MobRel, Prod.mk.injEq, Subtype.mk.injEq, ← Set.Icc.coe_eq_zero,
    ← Set.Icc.coe_eq_one]
  constructor
  · rintro ⟨hA, hB, hC, hD, hE⟩
    have hA' : (s - s') * (1 - s - s') = 0 := by linear_combination hA
    by_cases hpos : 0 < s * (1 - s)
    · -- interior column: `s' = s` and then `t' = t`
      have hss : s = s' := by
        rw [← hA] at hB
        have := mul_right_cancel₀ hpos.ne' hB
        linarith
      subst hss
      have : t = t' := by
        have := mul_left_cancel₀ hpos.ne' hE
        linarith
      exact Or.inl ⟨rfl, this⟩
    · have h0 : s * (1 - s) = 0 := le_antisymm (not_lt.1 hpos) (by nlinarith)
      have h0' : s' * (1 - s') = 0 := hA ▸ h0
      rcases mul_eq_zero.1 h0 with h | h <;> rcases mul_eq_zero.1 h0' with h' | h'
      · subst h; subst h'
        exact Or.inl ⟨rfl, by linarith⟩
      · subst h
        have : s' = 1 := by linarith
        subst this
        exact Or.inr (Or.inl ⟨rfl, rfl, by linarith⟩)
      · have : s = 1 := by linarith
        subst this; subst h'
        exact Or.inr (Or.inr ⟨rfl, rfl, by linarith⟩)
      · have e1 : s = 1 := by linarith
        have e2 : s' = 1 := by linarith
        subst e1; subst e2
        exact Or.inl ⟨rfl, by linarith⟩
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl, h⟩ | ⟨rfl, rfl, h⟩)
    · exact ⟨rfl, rfl, rfl, rfl, rfl⟩
    · have : t' = 1 - t := by linarith
      subst this
      refine ⟨by ring, by ring, by ring, by ring, by ring⟩
    · have : t' = 1 - t := by linarith
      subst this
      refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- The Möbius band, as the image of `mobiusMap`. -/
abbrev Mob : Type := Set.range mobiusMap

/-- The quotient map from the square onto the Möbius band. -/
def mobQ : I × I → Mob := Set.rangeFactorization mobiusMap

/-- `mobQ` is continuous. -/
theorem continuous_mobQ : Continuous mobQ :=
  continuous_mobiusMap.subtype_mk _

/-- `mobQ` is surjective. -/
theorem surjective_mobQ : Surjective mobQ := Set.rangeFactorization_surjective

/-- The Möbius band is compact. -/
instance : CompactSpace Mob :=
  isCompact_iff_compactSpace.1 (isCompact_range continuous_mobiusMap)

/-- `mobQ` is a quotient map. -/
theorem isQuotientMap_mobQ : IsQuotientMap mobQ :=
  Topology.IsQuotientMap.of_surjective_continuous (X := I × I) (Y := Mob) surjective_mobQ
    continuous_mobQ

/-- The fibres of `mobQ` are the Möbius identifications. -/
theorem mobQ_eq_iff (p r : I × I) : mobQ p = mobQ r ↔ MobRel p r := by
  rw [← mobiusMap_eq_iff]
  exact Subtype.ext_iff

/-- The open part of the square used as a chart: `0 < s < 1` and `t < 1`. -/
def chartSet : Set (I × I) := {p | 0 < (p.1 : ℝ) ∧ (p.1 : ℝ) < 1 ∧ (p.2 : ℝ) < 1}

/-- The chart set is open. -/
theorem isOpen_chartSet : IsOpen chartSet := by
  have h1 : Continuous fun p : I × I ↦ (p.1 : ℝ) := by fun_prop
  have h2 : Continuous fun p : I × I ↦ (p.2 : ℝ) := by fun_prop
  exact (isOpen_lt (continuous_const (y := (0 : ℝ))) h1).inter
    ((isOpen_lt h1 (continuous_const (y := (1 : ℝ)))).inter
      (isOpen_lt h2 (continuous_const (y := (1 : ℝ)))))

/-- The chart domain, as a type. -/
abbrev Chart : Type := chartSet

/-- Points of the chart set are identified only with themselves. -/
theorem mobQ_eq_iff_of_mem_chartSet {p r : I × I} (hp : p ∈ chartSet) :
    mobQ p = mobQ r ↔ p = r := by
  rw [mobQ_eq_iff]
  refine ⟨fun h ↦ ?_, fun h ↦ Or.inl h⟩
  rcases h with h | ⟨h, -⟩ | ⟨h, -⟩
  · exact h
  · exact absurd (congrArg Subtype.val h) (ne_of_gt hp.1)
  · exact absurd (congrArg Subtype.val h) (ne_of_lt hp.2.1)

/-- The chart into the Möbius band. -/
def chartMob (a : Chart) : Mob := mobQ a.val

/-- The chart into the Möbius band is an open embedding. -/
theorem isOpenEmbedding_chartMob : IsOpenEmbedding chartMob := by
  have hinj : Injective chartMob := fun a b h ↦
    Subtype.ext ((mobQ_eq_iff_of_mem_chartSet a.property).1 h)
  refine .of_continuous_injective_isOpenMap (continuous_mobQ.comp continuous_subtypeVal) hinj ?_
  intro V hV
  have hW : IsOpen (Subtype.val '' V : Set (I × I)) :=
    isOpen_chartSet.isOpenEmbedding_subtypeVal.isOpenMap V hV
  have hsat : mobQ ⁻¹' (chartMob '' V) = Subtype.val '' V := by
    ext r
    constructor
    · rintro ⟨a, ha, har⟩
      have := (mobQ_eq_iff_of_mem_chartSet a.property).1 har
      exact ⟨a, ha, this⟩
    · rintro ⟨a, ha, rfl⟩
      exact ⟨a, ha, rfl⟩
  rw [← isQuotientMap_mobQ.isOpen_preimage, hsat]
  exact hW

/-- The chart into the closed half-plane `ℝ × [0, 1)`. -/
def chartHalf (a : Chart) : ℝ × Set.Ico (0 : ℝ) 1 :=
  ((a.val.1 : ℝ), ⟨(a.val.2 : ℝ), a.val.2.property.1, a.property.2.2⟩)

/-- The chart into the closed half-plane is an open embedding. -/
theorem isOpenEmbedding_chartHalf : IsOpenEmbedding chartHalf := by
  let g : ℝ × Set.Ico (0 : ℝ) 1 → ℝ × ℝ := fun z ↦ (z.1, (z.2 : ℝ))
  have hg : IsEmbedding g := IsEmbedding.id.prodMap IsEmbedding.subtypeVal
  let k : I × I → ℝ × ℝ := fun p ↦ ((p.1 : ℝ), (p.2 : ℝ))
  have hk : IsEmbedding k := IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal
  have hcomp : g ∘ chartHalf = k ∘ Subtype.val := rfl
  have hemb : IsEmbedding chartHalf := by
    rw [← hg.of_comp_iff, hcomp]
    exact hk.comp IsEmbedding.subtypeVal
  refine ⟨hemb, ?_⟩
  have hrange : range chartHalf = {z | 0 < z.1 ∧ z.1 < 1} := by
    ext ⟨x, y⟩
    constructor
    · rintro ⟨a, ha⟩
      rw [← ha]
      exact ⟨a.property.1, a.property.2.1⟩
    · rintro ⟨h0, h1⟩
      refine ⟨⟨(⟨x, h0.le, h1.le⟩, ⟨y, y.property.1, y.property.2.le⟩),
        h0, h1, y.property.2⟩, rfl⟩
  rw [hrange]
  exact (isOpen_lt continuous_const continuous_fst).inter
    (isOpen_lt continuous_fst continuous_const)

/-- The point `(s, t)` of the square as a point of the chart. -/
def chartPt (s t : ℝ) (hs : 0 < s ∧ s < 1) (ht : 0 ≤ t ∧ t < 1) : Chart :=
  ⟨(⟨s, hs.1.le, hs.2.le⟩, ⟨t, ht.1, ht.2.le⟩), hs.1, hs.2, ht.2⟩

/-- Points of the edge `t = 0` (with `0 < s < 1`) have the punctured-loop invariant. -/
theorem edge_loops (s : ℝ) (hs : 0 < s ∧ s < 1) :
    HasNullHomotopicPuncturedLoops Mob
      (mobQ (⟨s, hs.1.le, hs.2.le⟩, ⟨0, le_rfl, zero_le_one⟩)) := by
  have h := (hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding isOpenEmbedding_chartHalf
    (chartPt s 0 hs ⟨le_rfl, zero_lt_one⟩)).2 (closedHalfPlane_boundary_loops s)
  exact (hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding isOpenEmbedding_chartMob _).1 h

/-- Points `(s, t)` with `0 < s, t < 1` do not have the punctured-loop invariant. -/
theorem interior_not_loops (a : Chart) (ht : 0 < (a.val.2 : ℝ)) :
    ¬HasNullHomotopicPuncturedLoops Mob (chartMob a) := by
  intro h
  have h' := (hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding isOpenEmbedding_chartMob
    a).2 h
  exact closedHalfPlane_interior_not_loops (a.val.1 : ℝ) (chartHalf a).2 ht
    ((hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding isOpenEmbedding_chartHalf a).1 h')

/-- The (topologically defined) edge of the Möbius band: the closure of the set of points with
the punctured-loop invariant. -/
def edgeSet : Set Mob := closure {x | HasNullHomotopicPuncturedLoops Mob x}

/-- The edge set is closed. -/
theorem isClosed_edgeSet : IsClosed edgeSet := isClosed_closure

/-- Every homeomorphism of the Möbius band maps the edge set into itself. -/
theorem mapsTo_edgeSet (h : Mob ≃ₜ Mob) : MapsTo h edgeSet edgeSet := by
  have hmaps : MapsTo h {x | HasNullHomotopicPuncturedLoops Mob x}
      {x | HasNullHomotopicPuncturedLoops Mob x} :=
    fun x hx ↦ hasNullHomotopicPuncturedLoops_of_homeomorph h hx
  exact hmaps.closure h.continuous

/-- A homeomorphism of the Möbius band maps a point into the edge set iff the point is in it. -/
theorem apply_mem_edgeSet_iff (h : Mob ≃ₜ Mob) (x : Mob) : h x ∈ edgeSet ↔ x ∈ edgeSet :=
  ⟨fun hx ↦ by simpa using mapsTo_edgeSet h.symm hx, fun hx ↦ mapsTo_edgeSet h hx⟩

/-- Pushing a point of `I` towards `1/2`: `(1 - a) s + a / 2`. -/
def pushIn (a : ℝ) (ha : 0 ≤ a ∧ a ≤ 1) (s : I) : I :=
  ⟨(1 - a) * s + a / 2, by nlinarith [s.property.1, s.property.2],
    by nlinarith [s.property.1, s.property.2]⟩

/-- For `0 < a ≤ 1`, `pushIn a s` lies strictly between `0` and `1`. -/
theorem pushIn_mem (a : ℝ) (ha : 0 < a ∧ a ≤ 1) (s : I) :
    0 < ((pushIn a ⟨ha.1.le, ha.2⟩ s : I) : ℝ) ∧ ((pushIn a ⟨ha.1.le, ha.2⟩ s : I) : ℝ) < 1 := by
  simp only [pushIn]
  constructor <;> nlinarith [s.property.1, s.property.2]

/-- The sequence `1 / (n + 2)`. -/
def seqA (n : ℕ) : ℝ := 1 / ((n : ℝ) + 2)

/-- Bounds on `seqA`. -/
theorem seqA_mem (n : ℕ) : 0 < seqA n ∧ seqA n ≤ 1 := by
  unfold seqA
  constructor
  · positivity
  · rw [div_le_one (by positivity)]; linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]

/-- `seqA` tends to `0`. -/
theorem tendsto_seqA : Tendsto seqA atTop (𝓝 0) := by
  exact tendsto_const_nhds.div_atTop
    (tendsto_atTop_add_const_right _ 2 tendsto_natCast_atTop_atTop)

/-- `pushIn (seqA n) s` tends to `s`. -/
theorem tendsto_pushIn (s : I) :
    Tendsto (fun n ↦ pushIn (seqA n) ⟨(seqA_mem n).1.le, (seqA_mem n).2⟩ s) atTop (𝓝 s) := by
  rw [tendsto_subtype_rng]
  simp only [pushIn]
  have : Tendsto (fun n ↦ (1 - seqA n) * (s : ℝ) + seqA n / 2) atTop
      (𝓝 ((1 - 0) * (s : ℝ) + 0 / 2)) :=
    ((tendsto_const_nhds.sub tendsto_seqA).mul tendsto_const_nhds).add
      (tendsto_seqA.div_const 2)
  simpa using this

/-- Every point `mobQ (s, 0)` of the bottom edge lies in the edge set. -/
theorem mobQ_bottom_mem_edgeSet (s : I) : mobQ (s, 0) ∈ edgeSet := by
  have hlim : Tendsto (fun n ↦ mobQ (pushIn (seqA n) ⟨(seqA_mem n).1.le, (seqA_mem n).2⟩ s, 0))
      atTop (𝓝 (mobQ (s, 0))) :=
    (continuous_mobQ.tendsto _).comp ((tendsto_pushIn s).prodMk_nhds tendsto_const_nhds)
  refine isClosed_edgeSet.mem_of_tendsto hlim (Eventually.of_forall fun n ↦ subset_closure ?_)
  have hm := pushIn_mem (seqA n) (seqA_mem n) s
  have := edge_loops _ hm
  exact this

/-- The interior points `mobQ (s, t)`, `0 < s, t < 1`, form an open set. -/
theorem isOpen_interiorImage :
    IsOpen (chartMob '' {a : Chart | 0 < (a.val.2 : ℝ)}) :=
  isOpenEmbedding_chartMob.isOpenMap _ (isOpen_lt continuous_const (by fun_prop))

/-- No interior point `mobQ (s, t)`, `0 < s, t < 1`, lies in the edge set. -/
theorem interiorImage_disjoint_edgeSet :
    Disjoint (chartMob '' {a : Chart | 0 < (a.val.2 : ℝ)}) edgeSet := by
  refine Disjoint.closure_right ?_ isOpen_interiorImage
  rw [Set.disjoint_left]
  rintro _ ⟨a, ha, rfl⟩ hloops
  exact interior_not_loops a ha hloops

/-- The complement of the edge set is dense. -/
theorem dense_compl_edgeSet : Dense edgeSetᶜ := by
  refine Dense.mono (fun x hx ↦ (interiorImage_disjoint_edgeSet).subset_compl_right hx) ?_
  intro x
  obtain ⟨⟨s, t⟩, rfl⟩ := surjective_mobQ x
  let u : ℕ → I × I := fun n ↦ (pushIn (seqA n) ⟨(seqA_mem n).1.le, (seqA_mem n).2⟩ s,
    pushIn (seqA n) ⟨(seqA_mem n).1.le, (seqA_mem n).2⟩ t)
  have hlim : Tendsto (fun n ↦ mobQ (u n)) atTop (𝓝 (mobQ (s, t))) :=
    (continuous_mobQ.tendsto _).comp ((tendsto_pushIn s).prodMk_nhds (tendsto_pushIn t))
  refine mem_closure_of_tendsto hlim (Eventually.of_forall fun n ↦ ?_)
  have hs := pushIn_mem (seqA n) (seqA_mem n) s
  have ht := pushIn_mem (seqA n) (seqA_mem n) t
  exact ⟨⟨u n, hs.1, hs.2, ht.2⟩, ht.1, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4583
