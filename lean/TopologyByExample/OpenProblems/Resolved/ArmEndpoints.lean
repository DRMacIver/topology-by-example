/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Resolved.ArmDendroid
import TopologyByExample.Theorems.UniversalCoanalytic.Seed
import TopologyByExample.OpenProblems.Resolved.ArmDistance
import Mathlib.Topology.Category.LightProfinite.Sequence
import Mathlib.Tactic

/-!
# A dendroid whose set of end points is not a Borel set

In a space of legs and arms, the end of a leg is an end point of the dendroid exactly when no arm
of the leg reaches it. An analytic subset `A` of the Cantor set is the projection of a `G_δ`-set in
a product of two zero-dimensional compact spaces. Taking an arm for each point of the product,
which reaches the end of its leg exactly when the point is in the `G_δ`-set, we get a dendroid in
which the end of the leg of `z` is an end point exactly when `z ∉ A`. If `A` is not a Borel set, the
set of end points is not a Borel set, so it is not a `G_{δσδ}`-set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter MeasureTheory unitInterval
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.LegArms.Arms

variable {C W : Type} [MetricSpace C] [CompactSpace C] [MetricSpace W] [CompactSpace W]
  {𝒜 : Arms C W}

/-- The end of a leg. -/
noncomputable def tip (𝒜 : Arms C W) (w : W) : 𝒜.carrier :=
  ⟨𝒜.Φ (w, 1, 0), _, mem_P_zero ⟨zero_le_one, le_rfl⟩, rfl⟩

/-- The end of a leg is not an end point if an arm reaches it. -/
theorem not_isEndpoint {w : W} (hw : ∀ h < 1, 0 < 𝒜.o w h) :
    ¬ IsEndpointInDendroid (tip 𝒜 w) := by
  intro hend
  have hmem (s : I) : (w, min (2 * s.val) (2 - 2 * s.val), 𝒜.o w (min 1 (2 - 2 * s.val))) ∈
      𝒜.P := by
    have h₀ := s.property.1
    have h₁ := s.property.2
    refine ⟨⟨le_min (by linarith) (by linarith), ?_⟩, ?_⟩
    · rcases le_total s.val (1 / 2) with h | h
      · exact (min_le_left _ _).trans (by linarith)
      · exact (min_le_right _ _).trans (by linarith)
    · rcases le_total s.val (1 / 2) with h | h
      · exact Or.inl (by simp only [min_eq_left (show 1 ≤ 2 - 2 * s.val by linarith), 𝒜.one])
      · refine Or.inr ?_
        simp only [min_eq_right (show 2 - 2 * s.val ≤ 1 by linarith),
          min_eq_right (show 2 - 2 * s.val ≤ 2 * s.val by linarith)]
  let e (s : I) : 𝒜.carrier := ⟨_, _, hmem s, rfl⟩
  have hec : Continuous e := by
    refine Continuous.subtype_mk (𝒜.continuous_Φ.comp ?_) _
    refine continuous_const.prodMk (Continuous.prodMk (by fun_prop) ?_)
    exact 𝒜.continuous_o.comp (continuous_const.prodMk (by fun_prop))
  have hlt {s t : I} (hst : s < t) (h : e s = e t) : False := by
    obtain ⟨h₁, h₂, -, -⟩ := 𝒜.Φ_eq_iff.mp (congrArg Subtype.val h)
    have hst' : s.val < t.val := hst
    have h₁' : min (2 * s.val) (2 - 2 * s.val) = min (2 * t.val) (2 - 2 * t.val) := h₁
    have h₂' : 𝒜.o w (min 1 (2 - 2 * s.val)) = 𝒜.o w (min 1 (2 - 2 * t.val)) := h₂
    have hs : s.val < 1 / 2 := by
      by_contra hs
      rw [min_eq_right (by linarith), min_eq_right (by linarith)] at h₁'
      linarith
    have ht : 1 / 2 < t.val := by
      by_contra ht
      rw [min_eq_left (by linarith), min_eq_left (by linarith)] at h₁'
      linarith
    rw [min_eq_left (by linarith), 𝒜.one, min_eq_right (by linarith)] at h₂'
    exact (hw _ (by linarith)).ne h₂'
  have hinj : Function.Injective e := fun s t h ↦ by
    rcases lt_trichotomy s t with hst | hst | hst
    · exact (hlt hst h).elim
    · exact hst
    · exact (hlt hst h.symm).elim
  let m : I := ⟨1 / 2, by norm_num, by norm_num⟩
  have hem : e m = tip 𝒜 w := by
    refine Subtype.ext (𝒜.Φ_eq_iff.mpr ⟨?_, ?_, Or.inr rfl, Or.inr rfl⟩)
    · change min (2 * (1 / 2 : ℝ)) (2 - 2 * (1 / 2)) = 1
      norm_num
    · change 𝒜.o w (min 1 (2 - 2 * (1 / 2))) = 0
      rw [show min (1 : ℝ) (2 - 2 * (1 / 2)) = 1 by norm_num, 𝒜.one]
  rcases hend e (hec.isClosedEmbedding hinj).isEmbedding m hem with h | h
  · have := congrArg Subtype.val h
    norm_num [m] at this
  · have := congrArg Subtype.val h
    norm_num [m] at this

/-- A nondegenerate closed preconnected set that contains the end of a leg contains another point
of the leg if no arm reaches the end. -/
theorem exists_leg_mem [TotallyDisconnectedSpace C] [TotallyDisconnectedSpace W] {w : W}
    (hw : ∀ w', 𝒜.π w' = 𝒜.π w → ∃ η < 1, 𝒜.o w' η = 0) {K : Set (ℝ × ℝ × Linf × Linf)}
    (hKc : IsClosed K) (hK : IsPreconnected K) (hKX : K ⊆ 𝒜.carrier) (hwK : 𝒜.Φ (w, 1, 0) ∈ K)
    {a : ℝ × ℝ × Linf × Linf} (haK : a ∈ K) (ha : a ≠ 𝒜.Φ (w, 1, 0)) :
    ∃ s ∈ Ico (0 : ℝ) 1, 𝒜.Φ (w, s, 0) ∈ K := by
  obtain ⟨q, hq, rfl⟩ := hKX haK
  have h1 : (w, (1 : ℝ), (0 : ℝ)) ∈ 𝒜.P := mem_P_zero ⟨zero_le_one, le_rfl⟩
  by_cases hπ : 𝒜.π q.1 = 𝒜.π w
  · obtain ⟨s, hs, hor, S, -, -, hsS, hSK⟩ := exists_foot hq
    have hsK := hSK K hKc hK hKX haK ⟨_, h1, hwK, Or.inr rfl⟩ hsS
    rw [Φ_zero_eq hπ] at hsK
    refine ⟨s, ⟨hs.1, hs.2.lt_of_ne fun hs1 ↦ ?_⟩, hsK⟩
    rcases hor with ⟨hr, rfl⟩ | ⟨-, hη⟩
    · exact ha (𝒜.Φ_eq_iff.mpr ⟨hs1, hr, Or.inr hπ, Or.inl hr⟩)
    · obtain ⟨η, hη1, hη0⟩ := hw _ hπ
      exact ((hη η hη0).trans_lt hη1).ne hs1
  · exact ⟨0, ⟨le_rfl, zero_lt_one⟩, vertex_mem hK hKX hq h1 haK hwK hπ w⟩

/-- The end of a leg is an end point if no arm reaches it. -/
theorem isEndpoint [TotallyDisconnectedSpace C] [TotallyDisconnectedSpace W] {w : W}
    (hw : ∀ w', 𝒜.π w' = 𝒜.π w → ∃ η < 1, 𝒜.o w' η = 0) : IsEndpointInDendroid (tip 𝒜 w) := by
  intro e he t ht
  by_contra! hne
  have hsub (J : Set I) : Subtype.val '' (e '' J) ⊆ 𝒜.carrier := Subtype.coe_image_subset _ _
  have key {a b : I} (hab : a ≤ b) (htab : t ∈ Icc a b) {x : I} (hx : x ∈ Icc a b) (hxt : x ≠ t) :
      ∃ s ∈ Ico (0 : ℝ) 1, 𝒜.Φ (w, s, 0) ∈ Subtype.val '' (e '' Icc a b) := by
    refine exists_leg_mem hw ((isCompact_Icc.image he.continuous).image
      continuous_subtypeVal).isClosed ((isPreconnected_Icc.image _ he.continuous.continuousOn).image
      _ continuous_subtypeVal.continuousOn) (hsub _) ⟨_, ⟨t, htab, rfl⟩, congrArg _ ht⟩
      ⟨_, ⟨x, hx, rfl⟩, rfl⟩ fun h ↦ hxt (he.injective ?_)
    exact Subtype.ext (h.trans (congrArg Subtype.val ht).symm)
  have ht0 : (0 : I) ≤ t := t.property.1
  have ht1 : t ≤ (1 : I) := t.property.2
  obtain ⟨s₁, hs₁, h₁⟩ := key ht0 ⟨ht0, le_rfl⟩ ⟨le_rfl, ht0⟩ hne.1.symm
  obtain ⟨s₂, hs₂, h₂⟩ := key ht1 ⟨le_rfl, ht1⟩ ⟨ht1, le_rfl⟩ hne.2.symm
  have hmem {a b : I} (htab : t ∈ Icc a b) {s} (hs : s ∈ Ico (0 : ℝ) 1)
      (h : 𝒜.Φ (w, s, 0) ∈ Subtype.val '' (e '' Icc a b)) {g : ℝ} (hsg : s ≤ g) (hg : g ≤ 1) :
      𝒜.Φ (w, g, 0) ∈ Subtype.val '' (e '' Icc a b) := by
    refine leg_subset ((isCompact_Icc.image he.continuous).image continuous_subtypeVal).isClosed
      ((isPreconnected_Icc.image _ he.continuous.continuousOn).image
      _ continuous_subtypeVal.continuousOn) (hsub _) ⟨hs.1, hs.2.le⟩ ⟨zero_le_one, le_rfl⟩ h
      ⟨_, ⟨t, htab, rfl⟩, congrArg _ ht⟩ ⟨g, ?_, rfl⟩
    rw [uIcc_of_le hs.2.le]
    exact ⟨hsg, hg⟩
  have hg1 : max s₁ s₂ < 1 := max_lt hs₁.2 hs₂.2
  obtain ⟨_, ⟨a, ha, rfl⟩, ha'⟩ := hmem ⟨ht0, le_rfl⟩ hs₁ h₁ (le_max_left s₁ s₂) hg1.le
  obtain ⟨_, ⟨b, hb, rfl⟩, hb'⟩ := hmem ⟨le_rfl, ht1⟩ hs₂ h₂ (le_max_right s₁ s₂) hg1.le
  have hab : a = b := he.injective (Subtype.ext (ha'.trans hb'.symm))
  have hat : a = t := le_antisymm ha.2 (hab ▸ hb.1)
  rw [hat, ht] at ha'
  exact hg1.ne (𝒜.Φ_eq_iff.mp ha').1.symm

end TopologyByExample.LegArms.Arms

namespace TopologyByExample.OpenProblems.Resolved.EndpointSets

open TopologyByExample.LegArms

/-- An analytic subset of the Cantor set is the projection of a `G_δ`-set in the product of the
Cantor set with a zero-dimensional compact space. -/
theorem exists_isGδ_proj {A : Set (ℕ → Bool)} (hA : AnalyticSet A) (hne : A.Nonempty) :
    ∃ G : Set ((ℕ → Bool) × (ℕ → OnePoint ℕ)), IsGδ G ∧ ∀ z, z ∈ A ↔ ∃ d, (z, d) ∈ G := by
  obtain ⟨β, _, _, f₀, hf₀, rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp hA
  have : Nonempty β := (range_nonempty_iff_nonempty.mp hne)
  obtain ⟨φ, hφ, hφs⟩ := PolishSpace.exists_nat_nat_continuous_surjective β
  rw [← hφs.range_comp]
  have hf : Continuous (f₀ ∘ φ) := hf₀.comp hφ
  generalize f₀ ∘ φ = f at hf
  let j : (ℕ → Bool) × (ℕ → ℕ) → (ℕ → Bool) × (ℕ → OnePoint ℕ) :=
    Prod.map id (Pi.map fun _ n ↦ (n : OnePoint ℕ))
  have hj : IsEmbedding j := IsEmbedding.id.prodMap
    (IsEmbedding.piMap fun _ ↦ OnePoint.isOpenEmbedding_coe.isEmbedding)
  let S : Set ((ℕ → Bool) × (ℕ → ℕ)) := {p | p.1 = f p.2}
  have hS : IsClosed S := isClosed_eq continuous_fst (hf.comp continuous_snd)
  refine ⟨closure (j '' S) ∩ ⋂ n, {w | w.2 n ≠ OnePoint.infty}, ?_, fun z ↦ ⟨?_, ?_⟩⟩
  · refine isClosed_closure.isGδ.inter (IsGδ.iInter_of_isOpen fun n ↦ ?_)
    exact isOpen_compl_singleton.preimage ((continuous_apply n).comp continuous_snd)
  · rintro ⟨y, rfl⟩
    exact ⟨_, subset_closure ⟨(f y, y), rfl, rfl⟩, mem_iInter.mpr fun n ↦ OnePoint.coe_ne_infty _⟩
  · rintro ⟨d, hd, hn⟩
    choose y hy using fun n ↦ OnePoint.ne_infty_iff_exists.mp (mem_iInter.mp hn n)
    have hdy : j (z, y) = (z, d) := Prod.ext rfl (funext hy)
    have : (z, y) ∈ closure S := by
      rw [hj.isInducing.closure_eq_preimage_closure_image]
      change j (z, y) ∈ closure (j '' S)
      rwa [hdy]
    rw [hS.closure_eq] at this
    exact ⟨y, (show z = f y from this).symm⟩

/-- TBE-OP-2493: there is a dendroid whose set of end points is not a `G_{δσδ}`-set. -/
theorem op2493 : Opit2Ch18To37.LelekDendroidEndpointsNotGDeltaSigmaDelta := by
  obtain ⟨B, hB, hBm⟩ := UniversalCoanalytic.exists_proper_coanalytic
  have hne : Bᶜ.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    exact fun h ↦ hBm (by rw [compl_empty_iff.mp h]; exact MeasurableSet.univ)
  obtain ⟨G, hG, hGB⟩ := exists_isGδ_proj hB hne
  let : MetricSpace (ℕ → Bool) := TopologicalSpace.metrizableSpaceMetric _
  let : MetricSpace (ℕ → OnePoint ℕ) := TopologicalSpace.metrizableSpaceMetric _
  have : TotallyDisconnectedSpace (OnePoint ℕ) :=
    ⟨(to_countable (univ : Set (OnePoint ℕ))).isTotallyDisconnected⟩
  obtain ⟨o, hoc, hanti, hone, hnn, hpos, hzero⟩ := exists_distance hG
  let 𝒜 : Arms (ℕ → Bool) ((ℕ → Bool) × (ℕ → OnePoint ℕ)) :=
    ⟨Prod.fst, continuous_fst, o, hoc, hanti, hone, hnn⟩
  refine ⟨𝒜.carrier, inferInstance, Arms.isDendroid, ?_⟩
  rintro ⟨U, hU, he⟩
  let d₀ : ℕ → OnePoint ℕ := fun _ ↦ OnePoint.infty
  have hend (z : ℕ → Bool) : IsEndpointInDendroid (Arms.tip 𝒜 (z, d₀)) ↔ z ∈ B := by
    constructor
    · intro h
      by_contra hz
      obtain ⟨d, hd⟩ := (hGB z).mp hz
      refine Arms.not_isEndpoint (𝒜 := 𝒜) (w := (z, d)) (hpos _ hd) ?_
      rwa [show Arms.tip 𝒜 (z, d) = Arms.tip 𝒜 (z, d₀) from Subtype.ext
        (Arms.Φ_zero_eq (𝒜 := 𝒜) (w := (z, d)) (w' := (z, d₀)) rfl 1)]
    · rintro hz
      refine Arms.isEndpoint fun w' hw' ↦ hzero w' fun hw ↦ ?_
      exact (hGB z).mpr ⟨w'.2, by rwa [← show w'.1 = z from hw']⟩ hz
  have hc : Continuous fun z : ℕ → Bool ↦ Arms.tip 𝒜 (z, d₀) :=
    (𝒜.continuous_Φ.comp (by fun_prop)).subtype_mk _
  borelize ↥𝒜.carrier
  have hmeas : MeasurableSet {p : 𝒜.carrier | IsEndpointInDendroid p} := by
    rw [he]
    exact MeasurableSet.iInter fun i ↦ MeasurableSet.iUnion fun j ↦ MeasurableSet.iInter fun k ↦
      (hU i j k).measurableSet
  refine hBm ?_
  have := hc.measurable hmeas
  convert this using 1
  ext z
  exact (hend z).symm

end TopologyByExample.OpenProblems.Resolved.EndpointSets
