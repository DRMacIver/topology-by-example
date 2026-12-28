/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.OpenChoices
public import TopologyByExample.OpenProblems.Resolved.TreeCharts
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import TopologyByExample.OpenProblems.Resolved.FrameCuts
import TopologyByExample.OpenProblems.Resolved.ContinuumSizes
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import TopologyByExample.Theorems.TinyBundle056
import Mathlib.Tactic

/-!
# First points and star neighbourhoods in finite trees

Let `X` be a dendrite with a root. Every subcontinuum has a first point, seen from the root, and
the first point depends continuously on the subcontinuum (`exists_first`). If `X` has only
finitely many end points, then every point has arbitrarily small star neighbourhoods
(`exists_frame`). In the branch which contains the root, the first point of a subcontinuum has the
largest height of all its points; in the other branches it has the least height.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology
open TopologyByExample.DendriteTheory TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.StarFrames

open OpenProblems OpenProblems.Resolved OpenProblems.Resolved.TreeMaps

variable {X : Type} [TopologicalSpace X]

/-- The first point of a subcontinuum of a dendrite, seen from a root, depends continuously on the
subcontinuum. -/
theorem exists_first (hX : DendriteSpace X) (o : X) : ∃ s₀ : SubcontinuumHyperspace X → X,
    Continuous s₀ ∧ (∀ K, s₀ K ∈ K.val.val) ∧ ∀ K, ∀ y ∈ K.val.val, s₀ K ∈ arcHull o y := by
  have := hX.1
  have := hX.2.1
  have := injPath hX
  have := locPath hX
  obtain ⟨μ, hμc, hμ⟩ := exists_measure hX o
  let s₀ (K : SubcontinuumHyperspace X) : X := gateMap K.val.val K.val.property.1 K.val.property.2 o
  have h1 (K : SubcontinuumHyperspace X) : s₀ K ∈ K.val.val :=
    (gateMap_isGate K.val.property.1 K.val.property.2 o).1
  have h2 (K : SubcontinuumHyperspace X) (y : X) (hy : y ∈ K.val.val) : s₀ K ∈ arcHull o y :=
    gateMap_mem_arcHull hX.2.2.2.2 K.val.property.1 K.val.property.2 K.property.isPreconnected o hy
  refine ⟨s₀, continuous_iff_continuousAt.mpr fun K ↦ ?_, h1, h2⟩
  intro W hW
  obtain ⟨U, hUW, hU, hKU⟩ := mem_nhds_iff.mp hW
  obtain ⟨c, hc, hc'⟩ : ∃ c, μ (s₀ K) < c ∧ ∀ y ∈ K.val.val \ U, c < μ y := by
    rcases (K.val.val \ U).eq_empty_or_nonempty with he | hne
    · exact ⟨μ (s₀ K) + 1, by linarith, fun y hy ↦ by rw [he] at hy; exact hy.elim⟩
    · obtain ⟨z, hz, hz'⟩ := (K.val.property.1.isCompact.diff hU).exists_isMinOn hne
        hμc.continuousOn
      have h3 : μ (s₀ K) < μ z := hμ z _ (h2 K z hz.1) fun h ↦ hz.2 (h ▸ hKU)
      obtain ⟨c, hc, hc'⟩ := exists_between h3
      exact ⟨c, hc, fun y hy ↦ hc'.trans_le (hz' hy)⟩
  have h4 : ∀ᶠ L : SubcontinuumHyperspace X in 𝓝 K, L.val.val ⊆ U ∪ {y | c < μ y} := by
    refine ((Hyperspaces.isOpen_subset (hU.union (isOpen_lt continuous_const hμc))).preimage
      continuous_subtypeVal).mem_nhds fun y hy ↦ ?_
    by_cases hyU : y ∈ U
    · exact .inl hyU
    · exact .inr (hc' y ⟨hy, hyU⟩)
  have h5 : ∀ᶠ L : SubcontinuumHyperspace X in 𝓝 K, (L.val.val ∩ {y | μ y < c}).Nonempty :=
    ((Hyperspaces.isOpen_meets (isOpen_lt hμc continuous_const)).preimage
      continuous_subtypeVal).mem_nhds ⟨s₀ K, h1 K, hc⟩
  change ∀ᶠ L in 𝓝 K, s₀ L ∈ W
  filter_upwards [h4, h5] with L h4 h5
  obtain ⟨p, hp, hpc⟩ := h5
  have h6 : μ (s₀ L) ≤ μ p := by
    by_cases h : s₀ L = p
    · rw [h]
    · exact (hμ p _ (h2 L p hp) h).le
  exact hUW ((h4 (h1 L)).resolve_right fun h ↦ absurd (h.trans_le h6) (not_lt.mpr hpc.le))

namespace Frame

variable {L : Type*} (F : Frame L X)

/-- In a branch which does not contain the root, the heights increase along the arcs from the
root. -/
theorem ht_le_of_mem_arcHull (hX : DendriteSpace X) {o p x : X} {j : L} (ho : F.ht j o = 0)
    (hx : x ∈ arcHull o p) : F.ht j x ≤ F.ht j p := by
  have := hX.2.2.1
  by_contra! h
  obtain ⟨s, hs, hs'⟩ := exists_between h
  have h0 : 0 < s := (F.ht_nonneg j p).trans_lt hs
  have h4 : s < 4 := hs'.trans_le (F.ht_le j x)
  have hc : Continuous (F.cap j s) := (F.continuous_cap j (f := fun _ ↦ s) continuous_const
    (fun _ ↦ h0) fun _ ↦ h4).comp (Continuous.prodMk_right (0 : ℝ))
  have h1 (z : X) (hz : F.ht j z ≤ s) : z ∈ range (F.cap j s) :=
    ⟨z, by unfold cap; exact ite_eq_left hz⟩
  obtain ⟨z, rfl⟩ := arcHull_subset (isPreconnected_range hc) (h1 o (ho.trans_le h0.le))
    (h1 p hs.le) hx
  refine absurd hs' (not_lt.mpr ?_)
  unfold cap
  split_ifs with h2
  · exact h2
  · rw [F.ht_leg j s h0.le h4.le]

/-- In the branch of the root, the heights decrease along the arcs from the root. -/
theorem le_ht_of_mem_arcHull (hX : DendriteSpace X) {o p x : X} {r : L} (ho : F.ht r o = 4)
    (hx : x ∈ arcHull o p) : F.ht r p ≤ F.ht r x := by
  have := hX.2.2.1
  by_contra! h
  obtain ⟨s, hs, hs'⟩ := exists_between h
  have h0 : 0 < s := (F.ht_nonneg r x).trans_lt hs
  have h4 : s < 4 := hs'.trans_le (F.ht_le r p)
  have hc : Continuous (F.cut r s) := (F.continuous_cut r (f := fun _ ↦ s) continuous_const
    (fun _ ↦ h0.le) fun _ ↦ h4).comp (Continuous.prodMk_right (0 : ℝ))
  have h1 (z : X) (hz : s ≤ F.ht r z) : z ∈ range (F.cut r s) :=
    ⟨z, by unfold cut; exact (ite_eq_left hz).trans (F.ret_of_pos (h0.trans_le hz))⟩
  obtain ⟨z, rfl⟩ := arcHull_subset (isPreconnected_range hc) (h1 o (h4.le.trans_eq ho.symm))
    (h1 p hs'.le) hx
  refine absurd hs (not_lt.mpr ?_)
  unfold cut
  split_ifs with h2
  · rwa [F.ht_ret]
  · rw [F.ht_leg r s h0.le h4.le]

/-- The first points are the first points in the sense of a frame, if the root is far away from the
ramification point. -/
theorem first (hX : DendriteSpace X) {o : X} {s₀ : SubcontinuumHyperspace X → X}
    (hs : Continuous s₀) (hsm : ∀ K, s₀ K ∈ K.val.val)
    (hsa : ∀ K, ∀ y ∈ K.val.val, s₀ K ∈ arcHull o y) {r : L} (ho : F.ht r o = 4) :
    First F r s₀ where
  continuous := hs
  mem := hsm
  root K p hp := F.le_ht_of_mem_arcHull hX ho (hsa K p hp)
  branch K j hj p hp := F.ht_le_of_mem_arcHull hX
    (F.disj r j o hj.symm (by rw [ho]; norm_num)) (hsa K p hp)

end Frame

section Scaling

variable {q : X} {ℓ : ℝ} {ι : Type}

/-- The frame of a point which is given by its branches. -/
private noncomputable def ofBranches (β : ι → Branch q ℓ)
    (h1 : ∀ w, w ≠ q → ∃ i, 0 < (β i).h w)
    (h2 : ∀ i j w, 0 < (β i).h w → 0 < (β j).h w → i = j) (c : ℝ) (hc : 0 < c) (hcℓ : c * 4 < ℓ) :
    Frame ι X where
  leg i s := (β i).b (c * max 0 s)
  ht i p := min 4 ((β i).h p / c)
  vertex := q
  continuous_leg i := (β i).contb.comp (by fun_prop)
  continuous_ht i := continuous_const.min ((β i).cont.div_const c)
  ht_nonneg i p := le_min (by norm_num) (div_nonneg ((β i).nonneg p) hc.le)
  ht_le i p := min_le_left _ _
  leg_zero i := by rw [max_self, mul_zero, (β i).zero]
  ht_leg i s h0 h4 := by
    rw [max_eq_right h0, (β i).h_b _ (by positivity) (by nlinarith),
      mul_div_cancel_left₀ _ hc.ne', min_eq_right h4]
  leg_ht i p h0 h4 := by
    have h3 : min 4 ((β i).h p / c) = (β i).h p / c :=
      min_eq_right ((min_lt_iff.mp h4).resolve_left (lt_irrefl _)).le
    rw [h3] at h0 h4 ⊢
    have h5 : 0 < (β i).h p := (div_pos_iff_of_pos_right hc).mp h0
    rw [max_eq_right h0.le, mul_div_cancel₀ _ hc.ne']
    refine ((β i).fib _ h5 ?_ p rfl).symm
    rw [div_lt_iff₀ hc] at h4
    linarith
  eq_vertex p h := by
    by_contra hp
    obtain ⟨i, hi⟩ := h1 p hp
    exact absurd (h i) (lt_min (by norm_num) (div_pos hi hc)).ne'
  disj i j p hij h := by
    have h3 : 0 < (β i).h p := (div_pos_iff_of_pos_right hc).mp (lt_min_iff.mp h).2
    have h4 : (β j).h p = 0 := le_antisymm
      (not_lt.mp fun h4 ↦ hij (h2 i j p h3 h4)) ((β j).nonneg p)
    rw [h4, zero_div, min_eq_right (by norm_num)]

end Scaling

/-- Every point of a finite tree has arbitrarily small star neighbourhoods. -/
theorem exists_frame (hX : DendriteSpace X) (hfin : {p : X | IsEndpointInDendroid p}.Finite)
    (o q : X) : ∃ (L : Type) (_ : Finite L), ∀ U ∈ 𝓝 q, ∃ F : Frame L X, F.vertex = q ∧
      F.ball ⊆ U ∧ (o ≠ q → ∃ r, F.ht r o = 4) := by
  have := hX.1
  obtain ⟨ℓ, hℓ, ι, hι, β, h1, h2⟩ := exists_branches hX hfin q
  refine ⟨ι, hι, fun U hU ↦ ?_⟩
  have h3 : ∀ᶠ c : ℝ in 𝓝 0, ∀ p ∈ (interior U)ᶜ, ∃ i, c < (β i).h p := by
    refine isOpen_interior.isClosed_compl.isCompact.eventually_forall_of_forall_eventually
      fun p hp ↦ ?_
    obtain ⟨i, hi⟩ := h1 p fun h ↦ hp (h ▸ mem_interior_iff_mem_nhds.mpr hU)
    have h4 : ∀ᶠ z : ℝ × X in 𝓝 (0, p), z.1 < (β i).h z.2 :=
      (isOpen_lt continuous_fst ((β i).cont.comp continuous_snd)).mem_nhds hi
    exact h4.mono fun z hz ↦ ⟨i, hz⟩
  have h4 : ∀ᶠ c : ℝ in 𝓝 0, c * 4 < ℓ :=
    (isOpen_lt (by fun_prop) continuous_const).mem_nhds (by simpa using hℓ)
  have h5 : ∀ᶠ c : ℝ in 𝓝 0, o ≠ q → ∃ r, c * 4 < (β r).h o := by
    by_cases ho : o = q
    · exact .of_forall fun c h ↦ (h ho).elim
    · obtain ⟨r, hr⟩ := h1 o ho
      have h6 : ∀ᶠ c : ℝ in 𝓝 0, c * 4 < (β r).h o :=
        (isOpen_lt (by fun_prop) continuous_const).mem_nhds (by simpa using hr)
      exact h6.mono fun c hc _ ↦ ⟨r, hc⟩
  obtain ⟨c, ⟨h3, h4, h5⟩, hc⟩ := (((h3.and (h4.and h5)).filter_mono nhdsWithin_le_nhds).and
    (self_mem_nhdsWithin : ∀ᶠ c : ℝ in 𝓝[>] 0, c ∈ Ioi 0)).exists
  have hc : 0 < c := hc
  refine ⟨ofBranches β h1 h2 c hc h4, rfl, fun p hp ↦ ?_, fun ho ↦ ?_⟩
  · by_contra h
    obtain ⟨i, hi⟩ := h3 p fun h' ↦ h (interior_subset h')
    have h6 : min 4 ((β i).h p / c) ≤ 1 := hp i
    rcases min_le_iff.mp h6 with h6 | h6
    · norm_num at h6
    · exact absurd ((div_le_one hc).mp h6) (not_le.mpr hi)
  · obtain ⟨r, hr⟩ := h5 ho
    exact ⟨r, min_eq_left (by rw [le_div_iff₀ hc]; linarith)⟩

end TopologyByExample.StarFrames
