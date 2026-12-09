/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.Spaces.SorgenfreyPlane

/-!
# The sum map of the Sorgenfrey plane onto the Sorgenfrey line

This file studies the homomorphism `σ : ℝₗ × ℝₗ → ℝₗ`, `σ (x, y) = x + y`, from the Sorgenfrey
plane onto the Sorgenfrey line. It is continuous and open, and every fibre of `σ` is an
antidiagonal, hence closed and discrete. On the other hand:

* `not_isCompact_fibre_closure`: if `U` is an open neighbourhood of `0`, then some fibre of `σ`
  restricted to `closure U` is infinite (it contains a segment of an antidiagonal), so it is not
  compact;
* `not_paracompactSpace_closure`: if `U` is an open neighbourhood of `0`, then `closure U` is not
  paracompact. Indeed `closure U` contains a clopen square `[0, δ) × [0, δ)`, which is separable
  and contains a closed discrete set of cardinality `𝔠`, so by Jones' lemma it is not normal.

These facts are used, after passing to multiplicative notation, as the counterexample to two
problems of Arhangel'skii and Tkachenko (Open Problems 3.2.6 and 3.2.7 of *Topological Groups and
Related Structures*); see `TbeOp3225` and `TbeOp3922`. The choice of witness and the arguments
are the agents' own (the published counterexample, Example 3.3 of P. Y. Li, L. Mou and S. Wang,
*Notes on questions about spaces with algebraic structures*, Topology Appl. 159 (2012),
3619–3623, was not obtained or read).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.SorgenfreySumHom

open TopologyByExample.SorgenfreyLine

/-- The sum map `(x, y) ↦ x + y` of the Sorgenfrey plane onto the Sorgenfrey line is open. -/
theorem isOpenMap_add : IsOpenMap (fun p : ℝₗ × ℝₗ => p.1 + p.2) := by
  intro U hU
  rw [SorgenfreyLine.isOpen_iff]
  rintro _ ⟨⟨x, y⟩, hxy, rfl⟩
  obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := isOpen_prod_iff.1 hU x y hxy
  obtain ⟨w, hxw, hw⟩ := SorgenfreyLine.isOpen_iff.1 hu x hxu
  refine ⟨w + y, by simpa using hxw, fun z hz => ⟨(z - y, y), huv ⟨hw ⟨?_, ?_⟩, hyv⟩, by simp⟩⟩
  · simpa [le_sub_iff_add_le] using hz.1
  · simpa [sub_lt_iff_lt_add] using hz.2

/-- Every subset of an antidiagonal of the Sorgenfrey plane is discrete in the subspace
topology. -/
theorem discreteTopology_of_subset_antidiagonal {s : Set (ℝₗ × ℝₗ)} {c : ℝₗ}
    (hs : ∀ x ∈ s, x.1 + x.2 = c) : DiscreteTopology s := by
  refine discreteTopology_iff_forall_isClosed.2 fun T => ?_
  have hT : IsClosed (((↑) : s → ℝₗ × ℝₗ) '' T) :=
    isClosed_of_subset_antidiagonal fun x ⟨y, _, hy⟩ => hy ▸ hs y y.property
  convert hT.preimage continuous_subtypeVal
  exact (preimage_image_eq _ Subtype.val_injective).symm

/-- A compact subset of an antidiagonal of the Sorgenfrey plane is finite. -/
theorem finite_of_isCompact_of_subset_antidiagonal {s : Set (ℝₗ × ℝₗ)} {c : ℝₗ}
    (hs : ∀ x ∈ s, x.1 + x.2 = c) (hK : IsCompact s) : s.Finite := by
  have := discreteTopology_of_subset_antidiagonal hs
  have hK' : IsCompact (univ : Set s) := by
    rw [Subtype.isCompact_iff, image_univ, Subtype.range_coe]
    exact hK
  have := hK'.finite_of_discrete
  rw [← Subtype.range_coe (s := s), ← image_univ]
  exact this.image _

/-- Every open neighbourhood of `0` in the Sorgenfrey plane contains a square `[0, δ) × [0, δ)`. -/
theorem exists_Ico_prod_subset {U : Set (ℝₗ × ℝₗ)} (hU : IsOpen U) (h0 : (0 : ℝₗ × ℝₗ) ∈ U) :
    ∃ δ : ℝₗ, 0 < δ ∧ Ico 0 δ ×ˢ Ico 0 δ ⊆ U := by
  obtain ⟨u, v, hu, hv, h0u, h0v, huv⟩ := isOpen_prod_iff.1 hU 0 0 h0
  obtain ⟨a, ha, hau⟩ := SorgenfreyLine.isOpen_iff.1 hu 0 h0u
  obtain ⟨b, hb, hbv⟩ := SorgenfreyLine.isOpen_iff.1 hv 0 h0v
  refine ⟨min a b, lt_min ha hb, fun p hp => huv ⟨hau ⟨hp.1.1, ?_⟩, hbv ⟨hp.2.1, ?_⟩⟩⟩
  · exact hp.1.2.trans_le (min_le_left _ _)
  · exact hp.2.2.trans_le (min_le_right _ _)

/-- The segment `{(t, c - t) : 0 ≤ t ≤ c}` lies in the square `[0, δ) × [0, δ)` when
`c < δ`. -/
theorem mem_Ico_prod_of_mem_Icc {c δ t : ℝₗ} (hcδ : c < δ) (ht : t ∈ Icc 0 c) :
    (t, c - t) ∈ Ico 0 δ ×ˢ Ico 0 δ :=
  ⟨⟨ht.1, ht.2.trans_lt hcδ⟩, ⟨sub_nonneg.2 ht.2, (sub_le_self _ ht.1).trans_lt hcδ⟩⟩

/-- If `U` is an open neighbourhood of `0` in the Sorgenfrey plane, then some fibre of the sum
map restricted to `closure U` is not compact: for small `c > 0` it contains the infinite segment
`{(t, c - t) : 0 ≤ t ≤ c}` of a closed discrete antidiagonal. -/
theorem not_isCompact_fibre_closure {U : Set (ℝₗ × ℝₗ)} (hU : IsOpen U)
    (h0 : (0 : ℝₗ × ℝₗ) ∈ U) :
    ∃ c : ℝₗ, (c, 0) ∈ U ∧ ¬IsCompact {p ∈ closure U | p.1 + p.2 = c} := by
  obtain ⟨δ, hδ, hsub⟩ := exists_Ico_prod_subset hU h0
  have hc : 0 < δ / 2 := half_pos hδ
  have hcδ : δ / 2 < δ := half_lt_self hδ
  refine ⟨δ / 2, hsub ⟨⟨hc.le, hcδ⟩, ⟨le_rfl, hδ⟩⟩, fun hK => ?_⟩
  have hfin := finite_of_isCompact_of_subset_antidiagonal
    (fun x (hx : x ∈ {p ∈ closure U | p.1 + p.2 = δ / 2}) => hx.2) hK
  have hinj : InjOn (fun t : ℝₗ => (t, δ / 2 - t)) (Icc 0 (δ / 2)) :=
    fun a _ b _ h => (Prod.ext_iff.1 h).1
  have hmaps : MapsTo (fun t : ℝₗ => (t, δ / 2 - t)) (Icc 0 (δ / 2))
      {p ∈ closure U | p.1 + p.2 = δ / 2} := fun t ht =>
    ⟨subset_closure (hsub (mem_Ico_prod_of_mem_Icc hcδ ht)), by simp⟩
  exact (Icc_infinite hc) (Finite.of_finite_image (hfin.subset (hmaps.image_subset)) hinj)

/-- The segment of an antidiagonal used in `not_paracompactSpace_closure` has cardinality `𝔠`. -/
theorem continuum_le_mk_segment {c : ℝₗ} (hc : 0 < c) (C : Set (ℝₗ × ℝₗ))
    (hC : ∀ t ∈ Icc 0 c, (t, c - t) ∈ C) :
    𝔠 ≤ #{x : C | x.val.1 + x.val.2 = c} := by
  have hc' : (0 : ℝ) < toReal c := by rw [← map_zero toReal]; exact toReal_lt_toReal.2 hc
  rw [← Cardinal.mk_Icc_real hc']
  refine Cardinal.mk_le_of_injective (f := fun t : Icc (0 : ℝ) (toReal c) =>
    ⟨⟨(toReal.symm t.val, c - toReal.symm t.val), hC _ ⟨?_, ?_⟩⟩, by simp⟩) ?_
  · rw [← toReal_le_toReal, map_zero, RingEquiv.apply_symm_apply]; exact t.property.1
  · rw [← toReal_le_toReal, RingEquiv.apply_symm_apply]; exact t.property.2
  · intro a b h
    simp only [Subtype.mk.injEq, Prod.mk.injEq] at h
    exact Subtype.ext (toReal.symm.injective h.1)

/-- If `U` is an open neighbourhood of `0` in the Sorgenfrey plane, then `closure U` is not
paracompact. -/
theorem not_paracompactSpace_closure {U : Set (ℝₗ × ℝₗ)} (hU : IsOpen U)
    (h0 : (0 : ℝₗ × ℝₗ) ∈ U) : ¬ParacompactSpace (closure U) := by
  intro hpara
  obtain ⟨δ, hδ, hsub⟩ := exists_Ico_prod_subset hU h0
  set C : Set (ℝₗ × ℝₗ) := Ico 0 δ ×ˢ Ico 0 δ with hCdef
  have hCcl : IsClopen C := (isClopen_Ico _ _).prod (isClopen_Ico _ _)
  have hCU : C ⊆ closure U := hsub.trans subset_closure
  have hemb : IsClosedEmbedding (inclusion hCU) :=
    .of_continuous_injective_isClosedMap (continuous_inclusion hCU) (inclusion_injective hCU)
      (hCcl.1.isClosedMap_inclusion hCU)
  have : ParacompactSpace C := hemb.paracompactSpace
  have : NormalSpace C := inferInstance
  have : TopologicalSpace.SeparableSpace C := hCcl.2.isOpenEmbedding_subtypeVal.separableSpace
  have hc : 0 < δ / 2 := half_pos hδ
  have hcδ : δ / 2 < δ := half_lt_self hδ
  set s : Set C := {x : C | x.val.1 + x.val.2 = δ / 2}
  have hs : IsClosed s :=
    (isClosed_antidiagonal (δ / 2)).preimage continuous_subtypeVal
  have : DiscreteTopology s := by
    refine discreteTopology_iff_forall_isClosed.2 fun T => ?_
    have hT : IsClosed ((fun x : s => x.val.val) '' T) :=
      isClosed_of_subset_antidiagonal fun x ⟨y, _, hy⟩ => by rw [← hy]; exact y.property
    convert hT.preimage (continuous_subtypeVal.comp continuous_subtypeVal)
    ext x
    constructor
    · intro hx
      exact ⟨x, hx, rfl⟩
    · rintro ⟨y, hy, hyx⟩
      have : y = x := Subtype.ext (Subtype.ext hyx)
      exact this ▸ hy
  exact hs.not_normal_of_continuum_le_mk
    (continuum_le_mk_segment hc C fun t ht => mem_Ico_prod_of_mem_Icc hcδ ht) inferInstance

/-! ### Multiplicative notation -/

/-- The Sorgenfrey plane, written multiplicatively. -/
abbrev Plane : Type := Multiplicative (ℝₗ × ℝₗ)

/-- The Sorgenfrey line, written multiplicatively. -/
abbrev Line : Type := Multiplicative ℝₗ

/-- The sum map of the Sorgenfrey plane onto the Sorgenfrey line, as a homomorphism of
multiplicative groups. -/
def sum : Plane →* Line :=
  AddMonoidHom.toMultiplicative (AddMonoidHom.fst ℝₗ ℝₗ + AddMonoidHom.snd ℝₗ ℝₗ)

/-- `sum` adds the two coordinates. -/
theorem sum_apply (p : Plane) :
    sum p = Multiplicative.ofAdd ((Multiplicative.toAdd p).1 + (Multiplicative.toAdd p).2) :=
  rfl

/-- The Sorgenfrey plane is a paratopological group. -/
theorem isParatopologicalGroup_plane : IsParatopologicalGroup Plane := continuous_mul

/-- The Sorgenfrey line is a paratopological group. -/
theorem isParatopologicalGroup_line : IsParatopologicalGroup Line := continuous_mul

instance : T2Space Plane := inferInstanceAs (T2Space (ℝₗ × ℝₗ))

instance : T2Space Line := inferInstanceAs (T2Space ℝₗ)

/-- `sum` is continuous. -/
theorem continuous_sum : Continuous (sum : Plane → Line) :=
  continuous_add (M := ℝₗ)

/-- `sum` is an open map. -/
theorem isOpenMap_sum : IsOpenMap (sum : Plane → Line) :=
  isOpenMap_add

/-- `sum` is surjective. -/
theorem surjective_sum : Function.Surjective (sum : Plane → Line) := fun y =>
  ⟨Multiplicative.ofAdd (Multiplicative.toAdd y, 0), by simp [sum_apply]⟩

/-- Every fibre of `sum` is discrete. -/
theorem discreteTopology_fibre (y : Line) :
    DiscreteTopology ((sum : Plane → Line) ⁻¹' {y}) :=
  discreteTopology_of_subset_antidiagonal (c := Multiplicative.toAdd y) fun _ hx =>
    congrArg Multiplicative.toAdd hx

/-- Every fibre of `sum` is locally compact. -/
theorem locallyCompactSpace_fibre (y : Line) :
    LocallyCompactSpace ((sum : Plane → Line) ⁻¹' {y}) := by
  have := discreteTopology_fibre y
  infer_instance

end TopologyByExample.OpenProblems.Solutions.SorgenfreySumHom
