/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.EndReplacement
import TopologyByExample.OpenProblems.Resolved.RayCompactifications
import all TopologyByExample.OpenProblems.Resolved.Stars
import TopologyByExample.Spaces.PseudoArc
import TopologyByExample.Theorems.SparseTwin017
import TopologyByExample.Theorems.TinyBundle043
import Mathlib.Tactic

/-!
# The hyperspaces of subcontinua through a point do not determine the simple triod

For a continuum `X` and a point `p` let `C(p, X)` be the space of subcontinua of `X` containing
`p`. Replace one leg of the simple triod `T` by a ray and its end point by the pseudo-arc, so that
the ray approaches the whole pseudo-arc. The space `X` obtained in this way is a continuum which is
not locally connected, but the spaces `C(p, X)` are the same as the spaces `C(q, T)`: the
subcontinua of the pseudo-arc through a point form an arc.

Only the homeomorphism types of the spaces `C(p, X)` are compared, not the number of points for
which a type occurs.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TriodRay

open Opit2Ch18To37 EndReplacement

/-- The leg of the triod. -/
private def leg (t : I) : SimpleModSpace 3 := ⟨![t, 0, 0], by
  intro i j hi hj
  fin_cases i <;> fin_cases j <;> simp_all⟩

private theorem continuous_leg : Continuous leg := by
  refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
  fin_cases i
  · exact continuous_id
  · exact continuous_const
  · exact continuous_const

private theorem eq_leg {y : SimpleModSpace 3} (h : 0 < y.val 0) : leg (y.val 0) = y := by
  have h1 : y.val 1 = 0 := by_contra fun h1 ↦ absurd (y.property 0 1 h.ne' h1) (by decide)
  have h2 : y.val 2 = 0 := by_contra fun h2 ↦ absurd (y.property 0 2 h.ne' h2) (by decide)
  refine Subtype.ext (funext fun i ↦ ?_)
  fin_cases i
  · rfl
  · exact h1.symm
  · exact h2.symm

private theorem continuous_first : Continuous fun y : SimpleModSpace 3 ↦ y.val 0 :=
  (continuous_apply 0).comp continuous_subtypeVal

private theorem exists_value {L : Set (SimpleModSpace 3)} (hL : IsPreconnected L)
    (he : leg 1 ∈ L) {y : SimpleModSpace 3} (hy : y ∈ L) {t : I} (h : y.val 0 ≤ t) (h0 : 0 < t) :
    leg t ∈ L := by
  obtain ⟨w, hw, rfl⟩ := hL.intermediate_value hy he continuous_first.continuousOn
    ⟨h, t.property.2⟩
  rwa [eq_leg h0]

private theorem legs_subset {L : Set (SimpleModSpace 3)} (hLc : IsClosed L) (hL : IsPreconnected L)
    (he : leg 1 ∈ L) {y : SimpleModSpace 3} (hy : y ∈ L) : leg '' Ici (y.val 0) ⊆ L := by
  rintro _ ⟨t, ht, rfl⟩
  rcases eq_or_lt_of_le t.property.1 with h0 | h0
  · have h1 : Ioi (0 : I) ⊆ leg ⁻¹' L := fun s hs ↦ exists_value hL he hy
      ((show y.val 0 ≤ t from ht).trans (h0.symm.trans_le s.property.1)) hs
    have h2 := (hLc.preimage continuous_leg).closure_subset_iff.2 h1
    refine h2 ?_
    rw [show t = 0 from Subtype.ext h0.symm]
    have : (𝓝[>] (0 : I)).NeBot := nhdsGT_neBot_of_exists_gt ⟨1, zero_lt_one⟩
    exact mem_closure_iff_nhdsWithin_neBot.2 this
  · exact exists_value hL he hy ht h0

private theorem locallyConnectedSpace_triod : LocallyConnectedSpace (SimpleModSpace 3) := by
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let g (q : Fin 3 × I) : SimpleModSpace 3 := ⟨fun i ↦ if i = q.1 then q.2 else 0, by
    intro i j hi hj
    have h1 : i = q.1 := by_contra fun h ↦ hi (ite_eq_right h)
    have h2 : j = q.1 := by_contra fun h ↦ hj (ite_eq_right h)
    rw [h1, h2]⟩
  have hg : Continuous g := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    refine continuous_prod_of_discrete_left.2 fun j ↦ ?_
    by_cases h : i = j
    · simp only [h, ite_true]; exact continuous_id
    · simp only [h, ite_false]; exact continuous_const
  refine locallyConnectedSpace_of_compact_surjective hg fun y ↦ ?_
  by_cases h : ∃ i, y.val i ≠ 0
  · obtain ⟨i, hi⟩ := h
    refine ⟨(i, y.val i), Subtype.ext (funext fun j ↦ ?_)⟩
    by_cases hj : j = i
    · simp [g, hj]
    · simp only [g, hj, ite_false]
      exact (by_contra fun h ↦ hj (y.property j i h hi)).symm
  · push Not at h
    exact ⟨(0, 0), Subtype.ext (funext fun j ↦ by simp [g, h j])⟩

private theorem isConnected_triod : IsConnected (univ : Set (SimpleModSpace 3)) := by
  refine ⟨⟨leg 0, mem_univ _⟩, isPreconnected_of_forall (leg 0) fun y _ ↦ ?_⟩
  let g (s : I) : SimpleModSpace 3 := ⟨fun i ↦ s * y.val i, fun i j hi hj ↦
    y.property i j (right_ne_zero_of_mul hi) (right_ne_zero_of_mul hj)⟩
  have hg : Continuous g := Continuous.subtype_mk (by fun_prop) _
  refine ⟨range g, subset_univ _, ⟨0, Subtype.ext (funext fun i ↦ ?_)⟩,
    ⟨1, Subtype.ext (funext fun i ↦ one_mul _)⟩, isPreconnected_range hg⟩
  change 0 * y.val i = _
  rw [zero_mul]
  fin_cases i <;> rfl

/-! ### A continuum over the interval instead of a leg -/

section Space

variable {Z : Type} {q : Z → I} {z₀ : Z}

/-- Two arcs are attached to `Z` at `z₀`. -/
private abbrev Wedge (z₀ : Z) : Type :=
  {x : Z × I × I // (x.1 = z₀ ∨ x.2.1 = 0 ∧ x.2.2 = 0) ∧ (x.2.1 = 0 ∨ x.2.2 = 0)}

/-- The copy of `Z`. -/
private def base (z₀ z : Z) : Wedge z₀ := ⟨(z, 0, 0), Or.inr ⟨rfl, rfl⟩, Or.inl rfl⟩

private theorem base_injective : Function.Injective (base z₀) := fun _ _ h ↦
  congrArg (fun x : Wedge z₀ ↦ x.val.1) h

/-- The map onto the triod. -/
private def toTriod (hq : q z₀ = 0) (x : Wedge z₀) : SimpleModSpace 3 :=
  ⟨![q x.val.1, x.val.2.1, x.val.2.2], by
    obtain ⟨⟨z, s, t⟩, h1, h2⟩ := x
    have h3 : q z = 0 ∨ s = 0 ∧ t = 0 := h1.imp (fun h : z = z₀ ↦ h ▸ hq) id
    have h4 : s = 0 ∨ t = 0 := h2
    intro i j hi hj
    rcases h4 with h4 | h4 <;> fin_cases i <;> fin_cases j <;> simp_all⟩

variable (hq : q z₀ = 0)

private theorem toTriod_base (z : Z) : toTriod hq (base z₀ z) = leg (q z) := rfl

private theorem eq_base {x : Wedge z₀} (h : toTriod hq x = leg 1) :
    q x.val.1 = 1 ∧ x = base z₀ x.val.1 := by
  have h1 : q x.val.1 = 1 := congrArg (fun y : SimpleModSpace 3 ↦ y.val 0) h
  have h2 : x.val.2.1 = 0 := congrArg (fun y : SimpleModSpace 3 ↦ y.val 1) h
  have h3 : x.val.2.2 = 0 := congrArg (fun y : SimpleModSpace 3 ↦ y.val 2) h
  exact ⟨h1, Subtype.ext (Prod.ext rfl (Prod.ext h2 h3))⟩

private theorem toTriod_injective (hqi : ∀ z w, q z = q w → q z ≠ 1 → z = w) (x y : Wedge z₀)
    (h : toTriod hq x = toTriod hq y) (hx : toTriod hq x ≠ leg 1) : x = y := by
  have h1 : q x.val.1 = q y.val.1 := congrArg (fun y : SimpleModSpace 3 ↦ y.val 0) h
  have h2 : x.val.2.1 = y.val.2.1 := congrArg (fun y : SimpleModSpace 3 ↦ y.val 1) h
  have h3 : x.val.2.2 = y.val.2.2 := congrArg (fun y : SimpleModSpace 3 ↦ y.val 2) h
  refine Subtype.ext (Prod.ext (hqi _ _ h1 fun h4 ↦ hx ?_) (Prod.ext h2 h3))
  have h5 := eq_leg (y := toTriod hq x) (by
    change 0 < q x.val.1
    rw [h4]; exact zero_lt_one)
  rw [← h5]
  exact congrArg leg h4

private theorem toTriod_surjective (hqs : Function.Surjective q) :
    Function.Surjective (toTriod hq) := by
  intro y
  by_cases h : y.val 0 = 0
  · refine ⟨⟨(z₀, y.val 1, y.val 2), Or.inl rfl, ?_⟩, Subtype.ext (funext fun i ↦ ?_)⟩
    · by_contra! h1
      exact absurd (y.property 1 2 h1.1 h1.2) (by decide)
    · fin_cases i
      · exact hq.trans h.symm
      · rfl
      · rfl
  · obtain ⟨z, hz⟩ := hqs (y.val 0)
    refine ⟨base z₀ z, ?_⟩
    rw [toTriod_base, hz]
    exact eq_leg (lt_of_le_of_ne (y.val 0).property.1 fun h1 ↦ h h1.symm)

private theorem preimage_leg_one : toTriod hq ⁻¹' {leg 1} = base z₀ '' (q ⁻¹' {1}) := by
  ext x
  constructor
  · intro h
    obtain ⟨h1, h2⟩ := eq_base hq h
    exact ⟨x.val.1, h1, h2.symm⟩
  · rintro ⟨z, hz, rfl⟩
    change toTriod hq (base z₀ z) = _
    rw [toTriod_base, show q z = 1 from hz]

variable [MetricSpace Z]

private theorem continuous_base : Continuous (base z₀) :=
  Continuous.subtype_mk (by fun_prop) _

private theorem continuous_toTriod (hqc : Continuous q) : Continuous (toTriod hq) := by
  refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
  fin_cases i
  · change Continuous fun x : Wedge z₀ ↦ q x.val.1
    fun_prop
  · change Continuous fun x : Wedge z₀ ↦ x.val.2.1
    fun_prop
  · change Continuous fun x : Wedge z₀ ↦ x.val.2.2
    fun_prop

/-- A subcontinuum which meets the large fibre and its complement contains the large fibre. -/
private theorem preimage_image_subset (hqc : Continuous q)
    (hqi : ∀ z w, q z = q w → q z ≠ 1 → z = w)
    (hlim : ∀ z, q z = 1 → ∀ m : I, m < 1 → z ∈ closure {w | m < q w ∧ q w < 1})
    (K : Set (Wedge z₀)) (hK : IsClosed K) (hKc : IsPreconnected K)
    (h1 : ∃ x ∈ K, toTriod hq x = leg 1) (h2 : ∃ x ∈ K, toTriod hq x ≠ leg 1) :
    toTriod hq ⁻¹' (toTriod hq '' K) ⊆ K := by
  obtain ⟨x, hx, hx1⟩ := h1
  obtain ⟨y, hy, hy1⟩ := h2
  rintro w ⟨k, hk, hkw⟩
  by_cases h : toTriod hq k = leg 1
  · rw [hkw] at h
    obtain ⟨hw1, hw⟩ := eq_base hq h
    rw [hw]
    have h3 : (toTriod hq y).val 0 < 1 := by
      refine lt_of_le_of_ne ((toTriod hq y).val 0).property.2 fun h4 ↦ hy1 ?_
      rw [← eq_leg (y := toTriod hq y) (by rw [h4]; exact zero_lt_one), h4]
    refine (hK.preimage continuous_base).closure_subset_iff.2 (fun v hv ↦ ?_) (hlim _ hw1 _ h3)
    have h5 : leg (q v) ∈ toTriod hq '' K := exists_value
      (hKc.image _ (continuous_toTriod hq hqc).continuousOn) ⟨x, hx, hx1⟩ (mem_image_of_mem _ hy)
      hv.1.le (((toTriod hq y).val 0).property.1.trans_lt hv.1)
    obtain ⟨u, hu, huv⟩ := h5
    have h6 := toTriod_injective hq hqi u (base z₀ v) huv fun h7 ↦ hv.2.ne (by
      rw [huv] at h7
      exact congrArg (fun y : SimpleModSpace 3 ↦ y.val 0) h7)
    rw [mem_preimage, ← h6]
    exact hu
  · rwa [← toTriod_injective hq hqi k w hkw h]

include hq in
private theorem not_locallyConnectedSpace (hqc : Continuous q)
    (hqi : ∀ z w, q z = q w → q z ≠ 1 → z = w)
    (hlim : ∀ z, q z = 1 → ∀ m : I, m < 1 → z ∈ closure {w | m < q w ∧ q w < 1})
    (hPn : (q ⁻¹' {1}).Nontrivial) : ¬ LocallyConnectedSpace (Wedge z₀) := by
  intro _
  obtain ⟨a, ha, b, hb, hab⟩ := hPn
  have h1 : ({base z₀ b}ᶜ : Set (Wedge z₀)) ∈ 𝓝 (base z₀ a) :=
    isOpen_compl_singleton.mem_nhds fun h ↦ hab (base_injective h)
  obtain ⟨V, ⟨hV, hVc⟩, hVb⟩ := (closed_nhds_basis (base z₀ a)).mem_iff.1 h1
  obtain ⟨C, hCV, hCo, haC, hC⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
    inferInstance (base z₀ a) V hV
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.1 (hlim a ha 0 zero_lt_one) _
    (hCo.preimage continuous_base) haC
  have h2 := preimage_image_subset hq hqc hqi hlim (closure C) isClosed_closure
    hC.isPreconnected.closure ⟨base z₀ a, subset_closure haC, congrArg leg ha⟩
    ⟨base z₀ w, subset_closure hw, fun h ↦ hw'.2.ne
      (congrArg (fun y : SimpleModSpace 3 ↦ y.val 0) h)⟩
  have h3 : base z₀ b ∈ closure C := h2 ⟨base z₀ a, subset_closure haC,
    (congrArg leg ha).trans (congrArg leg hb).symm⟩
  exact hVb (closure_minimal hCV hVc h3) rfl

variable [CompactSpace Z]

private theorem compactSpace_wedge (z₀ : Z) : CompactSpace (Wedge z₀) := by
  have h1 : IsClosed {x : Z × I × I | x.1 = z₀} := isClosed_eq (by fun_prop) (by fun_prop)
  have h2 : IsClosed {x : Z × I × I | x.2.1 = 0} := isClosed_eq (by fun_prop) (by fun_prop)
  have h3 : IsClosed {x : Z × I × I | x.2.2 = 0} := isClosed_eq (by fun_prop) (by fun_prop)
  exact isCompact_iff_compactSpace.1 ((h1.union (h2.inter h3)).inter (h2.union h3)).isCompact

private theorem isConnected_preimage (hqc : Continuous q)
    (hqi : ∀ z w, q z = q w → q z ≠ 1 → z = w) (hqs : Function.Surjective q)
    (hP : IsConnected (q ⁻¹' {1})) (L : Set (SimpleModSpace 3)) (hL : IsConnected L) :
    IsConnected (toTriod hq ⁻¹' L) := by
  have := compactSpace_wedge z₀
  have hs := toTriod_surjective hq hqs
  refine ⟨hL.nonempty.preimage hs, isPreconnected_preimage_of_connectedFibers
    (continuous_toTriod hq hqc).isClosedMap (fun y ↦ ?_) hL.isPreconnected
    fun y _ ↦ hs y⟩
  by_cases hy : y = leg 1
  · rw [hy, preimage_leg_one]
    exact hP.isPreconnected.image _ continuous_base.continuousOn
  · refine Set.Subsingleton.isPreconnected fun x hx x' hx' ↦ ?_
    exact toTriod_injective hq hqi x x' (Eq.trans hx (Eq.symm hx')) fun h ↦
      hy (Eq.trans (Eq.symm hx) h)

end Space

/-! ### The coordinate of a compactified ray -/

private theorem exists_coordinate {Z : Type} [MetricSpace Z]
    {r : ↥(Ici (0 : ℝ)) → Z} (hr : IsEmbedding r) (hd : Dense (range r)) (ho : IsOpen (range r))
    (hne : ∃ z, z ∉ range r) : ∃ q : Z → I, Continuous q ∧ (∀ z, q z = 1 ↔ z ∉ range r) ∧
      (∀ z w, q z = q w → q z ≠ 1 → z = w) ∧ Function.Surjective q ∧ (∃ z, q z = 0) ∧
      ∀ z, q z = 1 → ∀ m : I, m < 1 → z ∈ closure {w | m < q w ∧ q w < 1} := by
  classical
  let κ (t : ↥(Ici (0 : ℝ))) : I := ⟨t / (1 + t), div_nonneg t.property
    (add_nonneg zero_le_one t.property), (div_le_one (add_pos_of_pos_of_nonneg one_pos
      t.property)).2 (by linarith)⟩
  have hpos (t : ↥(Ici (0 : ℝ))) : (0 : ℝ) < 1 + t := add_pos_of_pos_of_nonneg one_pos t.property
  have hκ1 (t) : κ t < 1 := show (t : ℝ) / (1 + t) < 1 from (div_lt_one (hpos t)).2 (by linarith)
  have hκc : Continuous κ :=
    Continuous.subtype_mk (Continuous.div (by fun_prop) (by fun_prop) fun t ↦ (hpos t).ne') _
  have hκm {s t : ↥(Ici (0 : ℝ))} : κ s < κ t ↔ s < t := by
    change (s : ℝ) / (1 + s) < t / (1 + t) ↔ (s : ℝ) < t
    rw [div_lt_div_iff₀ (hpos s) (hpos t)]
    constructor <;> intro h <;> linarith
  have hκm' : StrictMono κ := fun s t h ↦ hκm.2 h
  have hκs (v : I) (hv : v < 1) : ∃ t, κ t = v := by
    have hv' : (v : ℝ) < 1 := hv
    refine ⟨⟨v / (1 - v), div_nonneg v.property.1 (by linarith)⟩, Subtype.ext ?_⟩
    change (v : ℝ) / (1 - v) / (1 + v / (1 - v)) = v
    have : (1 : ℝ) - v ≠ 0 := by linarith
    field_simp
    ring
  let q (z : Z) : I := if h : z ∈ range r then κ h.choose else 1
  have hqr (t) : q (r t) = κ t := by
    have h : r t ∈ range r := ⟨t, rfl⟩
    change (if h : r t ∈ range r then κ h.choose else 1) = _
    rw [dite_eq_left h, hr.injective h.choose_spec]
  have hq1 (z) (h : z ∉ range r) : q z = 1 := dite_eq_right h
  have hq1' (z) : q z = 1 ↔ z ∉ range r := by
    refine ⟨?_, hq1 z⟩
    rintro h ⟨t, rfl⟩
    exact (hκ1 t).ne ((hqr t).symm.trans h)
  have hopen (N : ↥(Ici (0 : ℝ))) : IsOpen (r '' Iic N)ᶜ := by
    have : IsCompact (Iic N) := by
      have h1 : Iic N = Subtype.val ⁻¹' Icc (0 : ℝ) N := by
        ext t; exact ⟨fun h ↦ ⟨t.property, h⟩, fun h ↦ h.2⟩
      rw [h1]
      exact (isClosed_Ici.isClosedEmbedding_subtypeVal).isCompact_preimage isCompact_Icc
    exact (this.image hr.continuous).isClosed.isOpen_compl
  have hfar (N : ↥(Ici (0 : ℝ))) (z : Z) (hz : z ∈ (r '' Iic N)ᶜ) : κ N < q z := by
    by_cases h : z ∈ range r
    · obtain ⟨t, rfl⟩ := h
      rw [hqr, hκm]
      exact not_le.1 fun h ↦ hz ⟨t, h, rfl⟩
    · rw [hq1 z h]; exact hκ1 N
  refine ⟨q, continuous_iff_continuousAt.2 fun z ↦ ?_, hq1', fun z w h h1 ↦ ?_, fun v ↦ ?_,
    ⟨r ⟨0, le_rfl⟩, ?_⟩, fun z hz m hm ↦ ?_⟩
  · by_cases h : z ∈ range r
    · obtain ⟨t, rfl⟩ := h
      refine (IsOpenEmbedding.continuousAt_iff ⟨hr, ho⟩).1 ?_
      have : q ∘ r = κ := funext hqr
      rw [this]
      exact hκc.continuousAt
    · rw [ContinuousAt, hq1 z h]
      refine tendsto_order.2 ⟨fun v hv ↦ ?_, fun v hv ↦ absurd hv (not_lt.2 v.property.2)⟩
      obtain ⟨N, rfl⟩ := hκs v hv
      filter_upwards [(hopen N).mem_nhds fun ⟨t, _, ht⟩ ↦ h ⟨t, ht⟩] with w hw using hfar N w hw
  · have h2 : z ∈ range r := by_contra fun h3 ↦ h1 (hq1 z h3)
    have h3 : w ∈ range r := by_contra fun h3 ↦ h1 (h.trans (hq1 w h3))
    obtain ⟨s, rfl⟩ := h2
    obtain ⟨t, rfl⟩ := h3
    rw [hqr, hqr] at h
    rw [hκm'.injective h]
  · rcases eq_or_lt_of_le (show v ≤ 1 from v.property.2) with rfl | hv
    · obtain ⟨z, hz⟩ := hne
      exact ⟨z, hq1 z hz⟩
    · obtain ⟨t, rfl⟩ := hκs v hv
      exact ⟨r t, hqr t⟩
  · rw [hqr]
    exact Subtype.ext (zero_div _)
  · obtain ⟨N, rfl⟩ := hκs m hm
    refine mem_closure_iff.2 fun U hU hzU ↦ ?_
    obtain ⟨_, ⟨hw, hw'⟩, t, rfl⟩ := hd.inter_open_nonempty (U ∩ (r '' Iic N)ᶜ)
      (hU.inter (hopen N)) ⟨z, hzU, fun ⟨t, _, ht⟩ ↦ (hq1' z).1 hz ⟨t, ht⟩⟩
    exact ⟨r t, hw, hfar N _ hw', by rw [hqr]; exact hκ1 t⟩

/-! ### The example -/

/-- The subcontinua of the pseudo-arc through a point form a chain. -/
private theorem nested {Y : Type} [TopologicalSpace Y] [T2Space Y]
    {δ : PseudoArcConstruction.Space → Y} (hδ : Continuous δ) (hδi : Function.Injective δ)
    (A B : Set Y) (hA : IsClosed A) (hB : IsClosed B) (hAc : IsPreconnected A)
    (hBc : IsPreconnected B) (hAr : A ⊆ range δ) (hBr : B ⊆ range δ) {p : Y} (hpA : p ∈ A)
    (hpB : p ∈ B) : A ⊆ B ∨ B ⊆ A := by
  have key {C : Set Y} (hC : IsClosed C) (hCc : IsPreconnected C) (hCr : C ⊆ range δ) :
      IsCompact (Subtype.val '' (δ ⁻¹' C)) ∧ IsPreconnected (Subtype.val '' (δ ⁻¹' C)) :=
    ⟨(hC.preimage hδ).isCompact.image continuous_subtypeVal,
      (hCc.preimage_of_isClosedMap hδi hδ.isClosedMap hCr).image _ 
        continuous_subtypeVal.continuousOn⟩
  obtain ⟨s, rfl⟩ := hAr hpA
  have hback {C D : Set Y} (hDr : D ⊆ range δ) (h : Subtype.val '' (δ ⁻¹' C) ∪
      Subtype.val '' (δ ⁻¹' D) = Subtype.val '' (δ ⁻¹' C)) : D ⊆ C := by
    intro x hx
    obtain ⟨t, rfl⟩ := hDr hx
    obtain ⟨t', ht', h1⟩ := h.subset (Or.inr ⟨t, hx, rfl⟩)
    rwa [← Subtype.ext h1]
  rcases PseudoArcConstruction.hereditarily_indecomposable
    (IsPreconnected.union s.val (mem_image_of_mem _ hpA) (mem_image_of_mem _ hpB)
      (key hA hAc hAr).2 (key hB hBc hBr).2)
    (union_subset (by rintro _ ⟨t, -, rfl⟩; exact t.property)
      (by rintro _ ⟨t, -, rfl⟩; exact t.property))
    (key hA hAc hAr).1 (key hA hAc hAr).2 (key hB hBc hBr).1 (key hB hBc hBr).2 rfl with h | h
  · exact Or.inr (hback hBr h)
  · exact Or.inl (hback hAr (by rwa [union_comm] at h))

/-- There is a metric continuum which is not a simple triod and has the same spaces of subcontinua
through a point, up to homeomorphism. -/
public theorem op4592 : PellicerCovarrubiasSimpleTriodUniqueKSpace := by
  obtain ⟨ι, Y, _, hι, hY, -⟩ := RayCompactifications.op1210 PseudoArcConstruction.Space
    ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩
  have : Nonempty ι := by
    by_contra h
    have := not_nonempty_iff.1 h
    exact hι inferInstance
  obtain ⟨⟨⟨-, hYc, -, -⟩, hYm⟩, r, hr, hd, ho, ⟨g⟩⟩ := hY (Classical.arbitrary ι)
  let _ : MetricSpace (Y (Classical.arbitrary ι)) := TopologicalSpace.metrizableSpaceMetric _
  obtain ⟨q, hqc, hq1, hqi, hqs, ⟨z₀, hq⟩, hlim⟩ := exists_coordinate hr hd ho
    ⟨_, (g.symm (Classical.arbitrary _)).property⟩
  have hPeq : q ⁻¹' {1} = (range r)ᶜ := by ext z; exact hq1 z
  let δ (s : PseudoArcConstruction.Space) : Wedge z₀ := base z₀ (g.symm s).val
  have hδ : Continuous δ := continuous_base.comp (by fun_prop)
  have hδi : Function.Injective δ := fun s t h ↦
    g.symm.injective (Subtype.ext (base_injective h))
  have hδr : toTriod hq ⁻¹' {leg 1} = range δ := by
    rw [preimage_leg_one, hPeq]
    ext x
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact ⟨g ⟨z, hz⟩, by simp only [δ, g.symm_apply_apply]⟩
    · rintro ⟨s, rfl⟩
      exact ⟨_, (g.symm s).property, rfl⟩
  have hPc : IsConnected (q ⁻¹' {1}) := by
    rw [hPeq, isConnected_iff_connectedSpace]
    exact g.symm.surjective.connectedSpace g.symm.continuous
  have hPn : (q ⁻¹' {1}).Nontrivial := by
    obtain ⟨a, b, hab⟩ := exists_pair_ne PseudoArcConstruction.Space
    rw [hPeq]
    exact ⟨_, (g.symm a).property, _, (g.symm b).property, fun h ↦
      hab (g.symm.injective (Subtype.ext h))⟩
  have := compactSpace_wedge z₀
  have hf := continuous_toTriod hq hqc
  have hs := toTriod_surjective hq hqs
  have hconn := isConnected_preimage hq hqc hqi hqs hPc
  have hfull := preimage_image_subset hq hqc hqi hlim
  have : CompactSpace (SimpleModSpace 3) := SymmetricProducts.compactSpace_simpleMod 3
  have hT : IsConnected (univ : Set (SimpleModSpace 3)) := isConnected_triod
  have hpt (p : Wedge z₀) : Nonempty (Through p ≃ₜ Through (toTriod hq p)) := by
    by_cases hp : toTriod hq p = leg 1
    · rw [hp]
      refine nonempty_homeomorph_on hf hs (fun L _ hL ↦ hconn L hL) hfull ?_ hp ?_ continuous_leg
        continuous_first (fun t ↦ rfl) rfl (fun y hy ↦ eq_leg hy)
        fun L hL hLc he y hy ↦ legs_subset hL hLc he hy
      · rw [preimage_leg_one]
        exact hPn.image base_injective
      · intro A B hA hB hAc hBc hAP hBP hpA hpB
        rw [hδr] at hAP hBP
        exact nested hδ hδi A B hA hB hAc hBc hAP hBP hpA hpB
    · exact nonempty_homeomorph_off hf hs (fun L _ hL ↦ hconn L hL) hfull
        (toTriod_injective hq hqi) hp
  refine ⟨Wedge z₀, inferInstance, ⟨⟨?_, inferInstance, ?_, inferInstance⟩, inferInstance⟩, ?_,
    fun p ↦ ⟨toTriod hq p, hpt p⟩, fun y ↦ ?_⟩
  · obtain ⟨a, b, hab⟩ := exists_pair_ne PseudoArcConstruction.Space
    exact ⟨δ a, δ b, hδi.ne hab⟩
  · exact connectedSpace_iff_univ.2 (by simpa using hconn univ hT)
  · rintro ⟨h⟩
    have := locallyConnectedSpace_triod
    exact not_locallyConnectedSpace hq hqc hqi hlim hPn h.locallyConnectedSpace
  · obtain ⟨p, rfl⟩ := hs y
    exact ⟨p, hpt p⟩

end TopologyByExample.OpenProblems.Resolved.TriodRay
