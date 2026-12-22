/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CompactCantorBiconnected

/-!
# A σ-locally compact space with a dispersion point that is not pseudocompact

The witness is the part of positive height of `CompactDispersionCantor`. Removing the apex leaves
a subspace of the totally disconnected complement of the apex. The sets of height at least
`1 / (n + 1)` are closed in the compact space `CompactDispersionCantor`, hence compact, and give
both σ-compactness and compact neighbourhoods. The reciprocal of the height is an unbounded
continuous function. Connectedness follows the proof for `CompactDispersionCantor`, restricted to
the slab of heights in `[h, 1]`: on a fixed vertical slice, the heights of the points on the two
sides of a separation form disjoint compact sets covering `[h, 1]`, so a side containing a point
of height `h` contains the apex.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

open CantorFiberSpace CompactDispersionCantor

/-- If two disjoint open sets of `CantorFiberSpace` cover the points of positive height, the one
containing a point `(x, y)` of positive height also contains `(x, cantorTop)`. -/
theorem cantorFiberTopOfOpenCover {U₁ U₂ : Set CantorFiberSpace} (h₁ : IsOpen U₁)
    (h₂ : IsOpen U₂) (hd : Disjoint U₁ U₂)
    (hcov : ∀ p : CantorFiberSpace, 0 < cantorToUnit p.snd → p ∈ U₁ ∪ U₂)
    {x y : ℕ → Bool} (hy : 0 < cantorToUnit y) (hxy : (⟨x, y⟩ : CantorFiberSpace) ∈ U₁) :
    (⟨x, cantorTop⟩ : CantorFiberSpace) ∈ U₁ := by
  set h := cantorToUnit y with hh
  let ι : (ℕ → Bool) → CantorFiberSpace := fun z ↦ ⟨x, z⟩
  have hι : Continuous ι := continuous_ofProd.comp (continuous_const.prodMk continuous_id)
  set T : Set (ℕ → Bool) := {z | h ≤ cantorToUnit z}
  have hT : IsClosed T := isClosed_le continuous_const continuous_cantorToUnit
  have hTY : ∀ z ∈ T, ι z ∈ U₁ ∪ U₂ := fun z hz ↦ hcov _ (hy.trans_le hz)
  have hS : ∀ {V W : Set CantorFiberSpace}, IsOpen W → Disjoint V W →
      (∀ z ∈ T, ι z ∈ V ∪ W) → IsClosed (T ∩ ι ⁻¹' V) := by
    intro V W hW hVW hTVW
    have heq : T ∩ ι ⁻¹' V = T ∩ (ι ⁻¹' W)ᶜ := by
      ext z
      constructor
      · rintro ⟨hz, h1⟩
        exact ⟨hz, fun h2 ↦ hVW.ne_of_mem h1 h2 rfl⟩
      · rintro ⟨hz, h2⟩
        exact ⟨hz, (hTVW z hz).resolve_right h2⟩
    rw [heq]
    exact hT.inter (hW.preimage hι).isClosed_compl
  have hS₁ : IsClosed (T ∩ ι ⁻¹' U₁) := hS h₂ hd hTY
  have hS₂ : IsClosed (T ∩ ι ⁻¹' U₂) := hS h₁ hd.symm fun z hz ↦ (hTY z hz).symm
  have hK₁ : IsClosed (cantorToUnit '' (T ∩ ι ⁻¹' U₁)) :=
    (hS₁.isCompact.image continuous_cantorToUnit).isClosed
  have hK₂ : IsClosed (cantorToUnit '' (T ∩ ι ⁻¹' U₂)) :=
    (hS₂.isCompact.image continuous_cantorToUnit).isClosed
  have hsep : ∀ y₁ ∈ T ∩ ι ⁻¹' U₁, ∀ y₂ ∈ T ∩ ι ⁻¹' U₂,
      cantorToUnit y₁ ≠ cantorToUnit y₂ := by
    intro y₁ hy₁ y₂ hy₂ heq
    obtain ⟨p, hp1, hp2⟩ := not_disjoint_open_of_height_eq heq h₁ h₂ hy₁.2 hy₂.2
    exact hd.ne_of_mem hp1 hp2 rfl
  have hh1 : h ≤ 1 := cantorToUnit_le_one y
  have hcovI : Icc h 1 ⊆ cantorToUnit '' (T ∩ ι ⁻¹' U₁) ∪ cantorToUnit '' (T ∩ ι ⁻¹' U₂) := by
    intro t ht
    obtain ⟨z, rfl⟩ : t ∈ range cantorToUnit :=
      range_cantorToUnit.symm ▸ ⟨hy.le.trans ht.1, ht.2⟩
    rcases hTY z ht.1 with h1 | h2
    · exact Or.inl ⟨z, ⟨ht.1, h1⟩, rfl⟩
    · exact Or.inr ⟨z, ⟨ht.1, h2⟩, rfl⟩
  have hdisj : Icc h 1 ∩ (cantorToUnit '' (T ∩ ι ⁻¹' U₁) ∩
      cantorToUnit '' (T ∩ ι ⁻¹' U₂)) = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr ?_
    rintro t ⟨_, ⟨y₁, hy₁, rfl⟩, ⟨y₂, hy₂, hyeq⟩⟩
    exact hsep y₁ hy₁ y₂ hy₂ hyeq.symm
  rcases isPreconnected_iff_subset_of_disjoint_closed.mp isPreconnected_Icc _ _ hK₁ hK₂ hcovI
      hdisj with hsub | hsub
  · obtain ⟨z, hz, hzg⟩ := hsub (right_mem_Icc.mpr hh1)
    rw [cantorToUnit_eq_one_iff.mp hzg] at hz
    exact hz.2
  · exfalso
    obtain ⟨y₂, hy₂, hyeq⟩ := hsub (left_mem_Icc.mpr hh1)
    exact hsep y ⟨show y ∈ T from hh.le, hxy⟩ y₂ hy₂ hyeq.symm

/-- The points of positive height of `CompactDispersionCantor`. -/
abbrev PositiveDispersionCantor : Type := {q : CompactDispersionCantor // 0 < height q}

namespace PositiveDispersionCantor

/-- The apex, of height `1`. -/
def top : PositiveDispersionCantor := ⟨apex, by rw [height_apex]; exact one_pos⟩

/-- The height of a point of `CompactDispersionCantor` given by a representative. -/
theorem heightMk (p : CantorFiberSpace) : height (mk p) = cantorToUnit p.snd := rfl

/-- A point of `CantorFiberSpace` at height `1` maps to the apex. -/
theorem mkTop (x : ℕ → Bool) : mk ⟨x, cantorTop⟩ = apex := (mk_eq_apex_iff _).mpr rfl

/-- If a relatively open set and its relative complement are described by open sets `O₁` and
`O₂`, a point of positive height lying in `O₁` has the apex in `O₁`. -/
theorem apexMem {U : Set PositiveDispersionCantor} {O₁ O₂ : Set CompactDispersionCantor}
    (hO₁ : IsOpen O₁) (hO₂ : IsOpen O₂) (hU₁ : Subtype.val ⁻¹' O₁ = U)
    (hU₂ : Subtype.val ⁻¹' O₂ = Uᶜ) {q : PositiveDispersionCantor} (hq : q ∈ U) :
    top ∈ U := by
  let V : Set CompactDispersionCantor → Set CantorFiberSpace :=
    fun O ↦ mk ⁻¹' O ∩ {p | 0 < cantorToUnit p.snd}
  have hV : ∀ {O}, IsOpen O → IsOpen (V O) := fun hO ↦
    (hO.preimage continuous_mk).inter
      (isOpen_lt continuous_const CantorFiberSpace.continuous_height)
  have hmem : ∀ {O} (p : CantorFiberSpace) (hp : 0 < cantorToUnit p.snd),
      p ∈ V O ↔ (⟨mk p, hp⟩ : PositiveDispersionCantor) ∈ Subtype.val ⁻¹' O :=
    fun p hp ↦ ⟨fun h ↦ h.1, fun h ↦ ⟨h, hp⟩⟩
  have hd : Disjoint (V O₁) (V O₂) := by
    rw [Set.disjoint_left]
    rintro p ⟨h1, hp⟩ ⟨h2, -⟩
    have a : (⟨mk p, hp⟩ : PositiveDispersionCantor) ∈ U := hU₁ ▸ h1
    have b : (⟨mk p, hp⟩ : PositiveDispersionCantor) ∈ Uᶜ := hU₂ ▸ h2
    exact b a
  have hcov : ∀ p : CantorFiberSpace, 0 < cantorToUnit p.snd → p ∈ V O₁ ∪ V O₂ := by
    intro p hp
    by_cases h : (⟨mk p, hp⟩ : PositiveDispersionCantor) ∈ U
    · exact Or.inl ((hmem p hp).2 (hU₁ ▸ h))
    · exact Or.inr ((hmem p hp).2 (hU₂ ▸ h))
  obtain ⟨q', hq'⟩ := q
  obtain ⟨p, rfl⟩ := Quotient.exists_rep q'
  rw [← hU₁] at hq
  have hp : 0 < cantorToUnit p.snd := hq'
  have hpV : (⟨p.fst, p.snd⟩ : CantorFiberSpace) ∈ V O₁ := ⟨hq, hp⟩
  have htop := cantorFiberTopOfOpenCover (hV hO₁) (hV hO₂) hd hcov hp hpV
  have : top ∈ Subtype.val ⁻¹' O₁ := by
    change apex ∈ O₁
    rw [← mkTop p.fst]
    exact htop.1
  exact hU₁ ▸ this

/-- The space is connected. -/
theorem preconnectedSpace : PreconnectedSpace PositiveDispersionCantor := by
  refine preconnectedSpace_iff_clopen.mpr fun U hU ↦ ?_
  obtain ⟨O₁, hO₁, hU₁⟩ := isOpen_induced_iff.1 hU.isOpen
  obtain ⟨O₂, hO₂, hU₂⟩ := isOpen_induced_iff.1 hU.isClosed.isOpen_compl
  by_cases ha : top ∈ U
  · right
    refine eq_univ_of_forall fun q ↦ ?_
    by_contra hq
    exact apexMem hO₂ hO₁ hU₂ (by rw [hU₁, compl_compl]) hq ha
  · left
    refine eq_empty_iff_forall_notMem.mpr fun q hq ↦ ?_
    exact ha (apexMem hO₁ hO₂ hU₁ hU₂ hq)

/-- The apex is a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint PositiveDispersionCantor where
  toPreconnectedSpace := preconnectedSpace
  exists_point := ⟨top, fun s hs hsc ↦ by
    have h1 : IsPreconnected (Subtype.val '' s) :=
      hsc.image _ continuous_subtypeVal.continuousOn
    have h2 : Subtype.val '' s ⊆ {apex}ᶜ := by
      rintro _ ⟨x, hx, rfl⟩ h
      exact hs hx (Subtype.ext h)
    have h3 := isTotallyDisconnected_compl_apex _ h2 h1
    intro a ha b hb
    exact Subtype.ext (h3 ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)⟩

/-- The points of height at least `c > 0` form a compact set. -/
theorem isCompactSlab {c : ℝ} (hc : 0 < c) :
    IsCompact {r : PositiveDispersionCantor | c ≤ height r.val} := by
  rw [Subtype.isCompact_iff]
  have heq : Subtype.val '' {r : PositiveDispersionCantor | c ≤ height r.val} =
      {q | c ≤ height q} := by
    ext q
    exact ⟨by rintro ⟨r, hr, rfl⟩; exact hr, fun h ↦ ⟨⟨q, hc.trans_le h⟩, h, rfl⟩⟩
  rw [heq]
  exact (isClosed_le continuous_const CompactDispersionCantor.continuous_height).isCompact

/-- The slabs of height at least `1 / (n + 1)` cover the space. -/
theorem sigmaCompactSpace : SigmaCompactSpace PositiveDispersionCantor := by
  refine ⟨⟨fun n ↦ {r : PositiveDispersionCantor | 1 / ((n : ℝ) + 1) ≤ height r.val},
    fun n ↦ isCompactSlab (by positivity), eq_univ_of_forall fun r ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt r.property
  exact mem_iUnion.2 ⟨n, hn.le⟩

/-- Slabs are compact neighbourhoods. -/
theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace PositiveDispersionCantor := by
  refine ⟨fun q ↦ ⟨_, isCompactSlab (half_pos q.property), Filter.mem_of_superset
    ((isOpen_lt continuous_const
      (CompactDispersionCantor.continuous_height.comp continuous_subtypeVal)).mem_nhds
      (half_lt_self q.property)) fun r hr ↦ le_of_lt hr⟩⟩

/-- Every point has an open neighbourhood whose closure lies in a compact slab, so the space
is locally relatively compact. -/
theorem locallyRelativelyCompactSpace :
    LocallyRelativelyCompactSpace PositiveDispersionCantor := by
  refine ⟨fun q ↦ ⟨{r : PositiveDispersionCantor | height q.val / 2 < height r.val},
    isOpen_lt continuous_const
      (CompactDispersionCantor.continuous_height.comp continuous_subtypeVal),
    half_lt_self q.property,
    (isCompactSlab (half_pos q.property)).of_isClosed_subset isClosed_closure
      (closure_minimal (fun r (hr : height q.val / 2 < height r.val) ↦ le_of_lt hr)
        (isClosed_le continuous_const
          (CompactDispersionCantor.continuous_height.comp continuous_subtypeVal)))⟩⟩

/-- The reciprocal of the height is an unbounded continuous function. -/
theorem notPseudocompactSpace : ¬ PseudocompactSpace PositiveDispersionCantor := by
  rintro ⟨h⟩
  let f : C(PositiveDispersionCantor, ℝ) :=
    ⟨fun q ↦ (height q.val)⁻¹,
      (CompactDispersionCantor.continuous_height.comp continuous_subtypeVal).inv₀
      fun q ↦ q.property.ne'⟩
  obtain ⟨M, hM⟩ := (h f).1
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
  obtain ⟨z, hz⟩ : 1 / ((n : ℝ) + 1) ∈ range cantorToUnit := by
    rw [range_cantorToUnit]
    refine ⟨hpos.le, ?_⟩
    rw [div_le_one (by positivity)]
    linarith [n.cast_nonneg (α := ℝ)]
  have hq : 0 < height (mk ⟨cantorBot, z⟩) := by rw [heightMk, hz]; exact hpos
  have := hM ⟨⟨mk ⟨cantorBot, z⟩, hq⟩, rfl⟩
  change (height (mk ⟨cantorBot, z⟩))⁻¹ ≤ M at this
  rw [heightMk, hz, one_div, inv_inv] at this
  linarith

end PositiveDispersionCantor

end TopologyByExample
