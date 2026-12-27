/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.Resolved.JoinCoord
import TopologyByExample.OpenProblems.Resolved.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.ClassIndex
import TopologyByExample.OpenProblems.Resolved.JoinSpace
import TopologyByExample.OpenProblems.Resolved.TrLDim
import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic

/-!
# Weak infinite dimension modulo a suspension

A normal space `X` is weakly infinite-dimensional modulo `L` if every sequence of maps from closed
subsets of `X` to `L` has a finite inessential subsequence. We show that such a space is weakly
infinite-dimensional modulo the suspension of `L`. A map to the suspension is given by a height and,
away from the poles, by a map to `L`. We extend the maps to `L` from the closed sets of points of
small height, and use a pole where the height is large. As every weakly infinite-dimensional space
is weakly infinite-dimensional modulo each compact polyhedron, a compact polyhedron is ordinary if
its suspension is ordinary.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Function

namespace TopologyByExample.OpenProblems.Resolved.OrdinaryPolyhedra

open QagtPartQ1 JoinCoord

variable {L X : Type} [TopologicalSpace L] [TopologicalSpace X]

/-! ### Maps defined on the whole space -/

/-- A finite subsequence of a sequence of partial maps is inessential. -/
def FinIness (F : ℕ → Set X) (f : ℕ → X → L) : Prop :=
  ∃ (k : ℕ) (idx : Fin k → ℕ), Injective idx ∧ ∃ (U : Fin k → Set X) (g : Fin k → X → L),
    (∀ j, IsOpen (U j) ∧ F (idx j) ⊆ U j ∧ ContinuousOn (g j) (U j) ∧
      EqOn (g j) (f (idx j)) (F (idx j))) ∧ ⋃ j, U j = univ

theorem isLWid_iff [Nonempty L] : IsLWid L X ↔ NormalSpace X ∧ T1Space X ∧
    ∀ (F : ℕ → Set X) (f : ℕ → X → L), (∀ n, IsClosed (F n) ∧ ContinuousOn (f n) (F n)) →
      FinIness F f := by
  classical
  have l₀ : L := Classical.arbitrary L
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨fun h F f hf ↦ ?_, fun h F f hf ↦ ?_⟩
  · obtain ⟨k, idx, hi, U, hU, hUc, hg⟩ := h F (fun n ↦ (F n).domRestrict (f n))
      fun n ↦ ⟨(hf n).1, (hf n).2.domRestrict⟩
    choose g hg hgf using hg
    refine ⟨k, idx, hi, U, fun j x ↦ if hx : x ∈ U j then g j ⟨x, hx⟩ else l₀, fun j ↦
      ⟨(hU j).1, (hU j).2, ?_, fun x hx ↦ ?_⟩, hUc⟩
    · rw [continuousOn_iff_continuous_domRestrict]
      refine (hg j).congr fun x ↦ ?_
      simp only [domRestrict_apply, Subtype.coe_prop, dite_true]
    · exact (dite_eq_left ((hU j).2 hx)).trans (hgf j x hx _)
  · obtain ⟨k, idx, hi, U, g, hU, hUc⟩ := h F
      (fun n x ↦ if hx : x ∈ F n then f n ⟨x, hx⟩ else l₀) fun n ↦ ⟨(hf n).1, by
        rw [continuousOn_iff_continuous_domRestrict]
        refine (hf n).2.congr fun x ↦ ?_
        simp only [domRestrict_apply, Subtype.coe_prop, dite_true]⟩
    exact ⟨k, idx, hi, U, fun j ↦ ⟨(hU j).1, (hU j).2.1⟩, hUc, fun j ↦ ⟨fun x ↦ g j x,
      (hU j).2.2.1.domRestrict, fun x hx _ ↦ ((hU j).2.2.2 hx).trans (dite_eq_left hx)⟩⟩

/-- Partial maps to a compact neighbourhood retract extend to neighbourhoods. -/
theorem exists_extension [NormalSpace X] (hL : IsANRCompact L) {F : Set X} (hF : IsClosed F)
    {f : X → L} (hf : ContinuousOn f F) :
    ∃ (N : Set X) (h : X → L), IsOpen N ∧ F ⊆ N ∧ ContinuousOn h N ∧ EqOn h f F := by
  classical
  have := hL.1
  have l₀ : L := Classical.arbitrary L
  obtain ⟨N, hN, hFN, h, hh, hhf⟩ := Solutions.FedorchukDim.exists_nhds_extension hL hF
    (F.domRestrict f) hf.domRestrict
  refine ⟨N, fun x ↦ if hx : x ∈ N then h ⟨x, hx⟩ else l₀, hN, hFN, ?_, fun x hx ↦ ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    refine hh.congr fun x ↦ ?_
    simp only [domRestrict_apply, Subtype.coe_prop, dite_true]
  · exact (dite_eq_left (hFN hx)).trans (hhf x hx _)

/-- A weakly infinite-dimensional space is so modulo each compact neighbourhood retract. -/
theorem isLWid_of_isSmirnovWid (hL : IsANRCompact L) (hX : IsSmirnovWid X) : IsLWid L X := by
  have := hX.1
  refine ⟨hX.1, hX.2.1, fun F f hf ↦ ?_⟩
  exact Solutions.FedorchukDim.isInessentialPCSeq_of_isSmirnovWid hX (fun _ ↦ hL.1) F f
    (fun n ↦ (hf n).1) fun n ↦
      Solutions.FedorchukDim.exists_nhds_extension hL (hf n).1 (f n) (hf n).2

theorem isANRCompact_of_isCompactPolyhedron (hL : IsCompactPolyhedron L) : IsANRCompact L := by
  obtain ⟨m, K, hK, ⟨e⟩⟩ := hL
  obtain ⟨⟨x⟩, _, _, h⟩ := Polyhedron.isANRCompact_geomRealization hK
  refine ⟨⟨e.symm x⟩, e.symm.compactSpace, e.isEmbedding.metrizableSpace,
    fun Z _ hZ A hA f hf ↦ ?_⟩
  obtain ⟨U, hU, hAU, g, hg, hgf⟩ := h Z hZ A hA (e ∘ f) (e.continuous.comp hf)
  exact ⟨U, hU, hAU, e.symm ∘ g, e.symm.continuous.comp hg, fun a ha hu ↦ by simp [hgf a ha hu]⟩

/-! ### The height on the suspension -/

/-- The height of a point of the suspension. The poles have height `1` and `-1`. -/
def height : TopJoin Bool L → ℝ := Quot.lift
  (fun p ↦ (if p.1 then 1 else -1) * (1 - (p.2.2 : ℝ))) (by
    rintro ⟨k, l, t⟩ ⟨k', l', t'⟩ (⟨h, h', h''⟩ | ⟨h, h', -⟩)
    · simp only at h h' h''
      simp [h, h', h'']
    · simp only at h h'
      simp [h, h'])

omit [TopologicalSpace L] in
theorem height_mk (k : Bool) (l : L) (t : unitInterval) :
    height (mk k l t) = (if k then 1 else -1) * (1 - (t : ℝ)) := rfl

theorem continuous_height : Continuous (height : TopJoin Bool L → ℝ) := by
  refine isQuotientMap_mk.continuous_iff.2 ?_
  have h1 : Continuous fun k : Bool ↦ (if k then 1 else -1 : ℝ) := continuous_of_discreteTopology
  exact (h1.comp continuous_fst).mul
    (continuous_const.sub (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd)))

omit [TopologicalSpace L] in
theorem abs_height (z : TopJoin Bool L) : |height z| = 1 - (par z : ℝ) := by
  obtain ⟨k, l, t, rfl⟩ := exists_mk z
  have ht : 0 ≤ 1 - (t : ℝ) := sub_nonneg.2 t.property.2
  rw [height_mk, par_mk, abs_mul, abs_of_nonneg ht]
  cases k <;> simp

omit [TopologicalSpace L] in
theorem left_eq_height (z : TopJoin Bool L) (hz : par z ≠ 1) :
    left true z = decide (0 < height z) := by
  obtain ⟨k, l, t, rfl⟩ := exists_mk z
  rw [par_mk] at hz
  have ht : 0 < 1 - (t : ℝ) := sub_pos.2 (lt_of_le_of_ne t.property.2 fun h ↦ hz (Subtype.ext h))
  rw [left_mk _ _ _ hz, height_mk]
  cases k
  · exact (decide_eq_false (by simp only [Bool.false_eq_true, ite_false]; linarith)).symm
  · exact (decide_eq_true (by simp only [ite_true]; linarith)).symm

/-- A homotopy of the unit interval, from a map which vanishes on the lower half to the identity. -/
noncomputable def slide (v t : unitInterval) : unitInterval :=
  projIcc 0 1 zero_le_one ((t : ℝ) - (1 - v) * (1 - t))

theorem continuous_slide {Y : Type*} [TopologicalSpace Y] {v t : Y → unitInterval} {S : Set Y}
    (hv : ContinuousOn v S) (ht : ContinuousOn t S) :
    ContinuousOn (fun x ↦ slide (v x) (t x)) S := by
  have hv' := continuous_subtypeVal.comp_continuousOn hv
  have ht' := continuous_subtypeVal.comp_continuousOn ht
  exact continuous_projIcc.comp_continuousOn
    (ht'.sub ((continuousOn_const.sub hv').mul (continuousOn_const.sub ht')))

theorem slide_one_right (v : unitInterval) : slide v 1 = 1 := by
  simp [slide]

theorem slide_zero_right (v : unitInterval) : slide v 0 = 0 := by
  have : ((0 : unitInterval) : ℝ) - (1 - v) * (1 - (0 : unitInterval)) ≤ 0 := by
    have := v.property.2
    simp only [Icc.coe_zero]
    linarith
  exact projIcc_of_le_left _ this

theorem slide_one_left (t : unitInterval) : slide 1 t = t := by
  simp [slide]

theorem slide_zero_left_eq_zero {t : unitInterval} (ht : (t : ℝ) ≤ 1 / 2) : slide 0 t = 0 := by
  refine projIcc_of_le_left _ ?_
  simp only [Icc.coe_zero]
  linarith

/-! ### Suspensions -/

/-- A space which is weakly infinite-dimensional modulo `L` is so modulo the suspension of `L`. -/
theorem isLWid_join_bool [CompactSpace L] [Nonempty L] (hS : IsANRCompact (TopJoin Bool L))
    (hX : IsLWid L X) : IsLWid (TopJoin Bool L) X := by
  classical
  have := hS.1
  obtain ⟨hN, hT, hX⟩ := isLWid_iff.1 hX
  refine isLWid_iff.2 ⟨hN, hT, fun F f hf ↦ ?_⟩
  have l₀ : L := Classical.arbitrary L
  choose N h hNo hFN hh hhf using fun n ↦ exists_extension hS (hf n).1 (hf n).2
  choose M hMo hFM hMN using fun n ↦ normal_exists_closure_subset (hf n).1 (hNo n) (hFN n)
  choose P hPo hFP hPM using fun n ↦ normal_exists_closure_subset (hf n).1 (hMo n) (hFM n)
  -- the height on the whole space
  have hα : ∀ n, ∃ α : C(X, ℝ), ∀ x ∈ closure (M n), α x = height (h n x) := fun n ↦ by
    obtain ⟨α, hα⟩ := ContinuousMap.exists_restrict_eq (isClosed_closure (s := M n))
      ⟨(closure (M n)).domRestrict (height ∘ h n),
        (continuous_height.comp_continuousOn ((hh n).mono (hMN n))).domRestrict⟩
    exact ⟨α, fun x hx ↦ DFunLike.congr_fun hα ⟨x, hx⟩⟩
  choose α hα using hα
  have hpar : ∀ n, ∀ x ∈ closure (M n), |α n x| = 1 - (par (h n x) : ℝ) := fun n x hx ↦ by
    rw [hα n x hx, abs_height]
  -- the closed sets of points of small height
  let E (n : ℕ) : Set X := closure (M n) ∩ {x | |α n x| ≤ 1 / 2}
  obtain ⟨k, idx, hi, U, g, hU, hUc⟩ := hX E (fun n x ↦ right l₀ (h n x)) fun n ↦
    ⟨isClosed_closure.inter (isClosed_le (α n).continuous.abs continuous_const), by
      refine (continuousOn_right l₀).comp ((hh n).mono (inter_subset_left.trans (hMN n))) ?_
      rintro x ⟨hx, hx'⟩ h0
      have h1 := hpar n x hx
      rw [h0] at h1
      have h2 : |α n x| ≤ 1 / 2 := hx'
      rw [h1] at h2
      norm_num at h2⟩
  have hv : ∀ n, ∃ v : C(X, unitInterval), (∀ x ∈ F n, v x = 1) ∧ ∀ x ∉ P n, v x = 0 := fun n ↦ by
    obtain ⟨v, h0, h1, hv⟩ := exists_continuous_zero_one_of_isClosed (hPo n).isClosed_compl
      (hf n).1 (Set.disjoint_left.2 fun x hx hx' ↦ hx (hFP n hx'))
    exact ⟨⟨fun x ↦ ⟨v x, hv x⟩, v.continuous.subtype_mk _⟩, fun x hx ↦ Subtype.ext (h1 hx),
      fun x hx ↦ Subtype.ext (h0 hx)⟩
  choose v hv1 hv0 using hv
  let τ (n : ℕ) (x : X) : unitInterval := projIcc 0 1 zero_le_one (1 - |α n x|)
  have hτ : ∀ n, Continuous (τ n) := fun n ↦
    continuous_projIcc.comp (continuous_const.sub (α n).continuous.abs)
  have hτM : ∀ n, ∀ x ∈ closure (M n), τ n x = par (h n x) := fun n x hx ↦ by
    simp only [τ, hpar n x hx, sub_sub_cancel, projIcc_val]
  have hτ' : ∀ n x, 1 / 2 ≤ |α n x| → slide 0 (τ n x) = 0 := fun n x hx ↦ by
    refine slide_zero_left_eq_zero ?_
    rw [coe_projIcc]
    exact max_le (by norm_num) ((min_le_right _ _).trans (by linarith))
  let G₁ (n : ℕ) (x : X) : TopJoin Bool L :=
    mk (left true (h n x)) (right l₀ (h n x)) (slide (v n x) (par (h n x)))
  let G₂ (j : Fin k) (x : X) : TopJoin Bool L :=
    mk (decide (0 < α (idx j) x)) (g j x) (slide 0 (τ (idx j) x))
  have hG₁ : ∀ n, ContinuousOn (G₁ n) (M n) := fun n ↦ by
    have hhM := (hh n).mono (subset_closure.trans (hMN n))
    refine continuousOn_mk (continuous_slide (v n).continuous.continuousOn
      (continuous_par.comp_continuousOn hhM)) (fun x hx hx1 ↦ ?_) fun x hx hx0 ↦ ?_
    · have : par (h n x) ≠ 1 := fun h ↦ hx1 (by rw [h, slide_one_right])
      exact ((continuousOn_left true).continuousAt
        ((isOpen_ne.preimage continuous_par).mem_nhds this)).comp_continuousWithinAt (hhM x hx)
    · have : par (h n x) ≠ 0 := fun h ↦ hx0 (by rw [h, slide_zero_right])
      exact ((continuousOn_right l₀).continuousAt
        ((isOpen_ne.preimage continuous_par).mem_nhds this)).comp_continuousWithinAt (hhM x hx)
  have hG₂ : ∀ j, ContinuousOn (G₂ j) (U j ∪ {x | 1 / 2 < |α (idx j) x|}) := fun j ↦ by
    refine continuousOn_mk (continuous_slide continuousOn_const (hτ _).continuousOn)
      (fun x hx hx1 ↦ ?_) fun x hx hx0 ↦ ?_
    · have h0 : α (idx j) x ≠ 0 := fun h ↦ hx1 (by simp [τ, h, slide_one_right])
      refine ContinuousAt.continuousWithinAt ?_
      rcases lt_or_gt_of_ne h0 with h0 | h0
      · refine (continuousAt_const (y := false)).congr ?_
        filter_upwards [(isOpen_lt (α (idx j)).continuous continuous_const).mem_nhds h0] with y hy
        exact (decide_eq_false (not_lt.2 (le_of_lt hy))).symm
      · refine (continuousAt_const (y := true)).congr ?_
        filter_upwards [(isOpen_lt continuous_const (α (idx j)).continuous).mem_nhds h0] with y hy
        exact (decide_eq_true hy).symm
    · have hxU : x ∈ U j := hx.resolve_right fun h ↦ hx0 (hτ' _ x (le_of_lt h))
      exact ((hU j).2.2.1.continuousAt ((hU j).1.mem_nhds hxU)).continuousWithinAt
  -- the two maps agree on the overlap
  have hG : ∀ j, ∀ x ∈ M (idx j), x ∉ P (idx j) → G₁ (idx j) x = G₂ j x := fun j x hx hxP ↦ by
    have hxM := subset_closure hx
    simp only [G₁, G₂, hv0 _ x hxP, hτM _ x hxM]
    rcases le_total (1 / 2) |α (idx j) x| with hlt | hle
    · rw [← hτM _ x hxM, hτ' _ x hlt, hα _ x hxM, ← left_eq_height, mk_zero]
      intro h1
      rw [hpar _ x hxM, h1] at hlt
      norm_num at hlt
    · rw [(hU j).2.2.2 ⟨hxM, hle⟩]
      by_cases h1 : par (h (idx j) x) = 1
      · rw [h1, slide_one_right]
        exact mk_one _ _ _
      · rw [left_eq_height _ h1, hα _ x hxM]
  refine ⟨k, idx, hi, fun j ↦ M (idx j) ∪ ((closure (P (idx j)))ᶜ ∩ U j),
    fun j x ↦ if x ∈ M (idx j) then G₁ (idx j) x else G₂ j x, fun j ↦
      ⟨(hMo _).union (isClosed_closure.isOpen_compl.inter (hU j).1), (hFM _).trans
        subset_union_left, fun x hx ↦ ContinuousAt.continuousWithinAt ?_, fun x hx ↦ ?_⟩, ?_⟩
  · by_cases hxM : x ∈ M (idx j)
    · refine ((hG₁ _).continuousAt ((hMo _).mem_nhds hxM)).congr ?_
      filter_upwards [(hMo _).mem_nhds hxM] with y hy
      exact (ite_eq_left hy).symm
    · obtain ⟨hxP, hxU⟩ := hx.resolve_left hxM
      refine ((hG₂ j).continuousAt (Filter.mem_of_superset ((hU j).1.mem_nhds hxU)
        subset_union_left)).congr ?_
      filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hxP] with y hy
      by_cases hyM : y ∈ M (idx j)
      · rw [ite_eq_left hyM]
        exact (hG j y hyM fun h ↦ hy (subset_closure h)).symm
      · rw [ite_eq_right hyM]
  · change (if x ∈ M (idx j) then G₁ (idx j) x else G₂ j x) = _
    rw [ite_eq_left (hFM _ hx), ← hhf _ hx]
    simp only [G₁, hv1 _ x hx, slide_one_left]
    exact mk_left_right _ _ _
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hUc ▸ mem_univ x)
    refine mem_iUnion.2 ⟨j, ?_⟩
    by_cases hxM : x ∈ M (idx j)
    · exact Or.inl hxM
    · exact Or.inr ⟨fun h ↦ hxM (hPM _ h), hj⟩

theorem isCompactPolyhedron_join {L' : Type} [TopologicalSpace L'] (hL : IsCompactPolyhedron L)
    (hL' : IsCompactPolyhedron L') : IsCompactPolyhedron (TopJoin L L') := by
  have := (isANRCompact_of_isCompactPolyhedron hL).2.1
  have := (isANRCompact_of_isCompactPolyhedron hL').2.1
  obtain ⟨m, K, hK, ⟨e⟩⟩ := hL
  obtain ⟨m', K', hK', ⟨e'⟩⟩ := hL'
  obtain ⟨e''⟩ := JoinDim.nonempty_homeomorph_join hK hK' e e'
  exact ⟨_, _, JoinDim.isSimplicialComplex_joinC hK hK', ⟨e''⟩⟩

/-- TBE-OP-4608: a compact polyhedron is ordinary if its suspension is ordinary. -/
theorem op4608 : FedorchukOrdinarySuspensionImpliesOrdinary := by
  intro L _ hL hS X _
  have hA := isANRCompact_of_isCompactPolyhedron hL
  have := hA.1
  have := hA.2.1
  refine ⟨fun hX ↦ (hS X).1 (isLWid_join_bool ?_ hX), isLWid_of_isSmirnovWid hA⟩
  exact isANRCompact_of_isCompactPolyhedron
    (isCompactPolyhedron_join CircleExtensor.isCompactPolyhedron_bool hL)

end TopologyByExample.OpenProblems.Resolved.OrdinaryPolyhedra
