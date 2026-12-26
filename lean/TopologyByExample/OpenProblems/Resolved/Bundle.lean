/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BundleBase
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import Mathlib.Topology.FiberBundle.Basic
import TopologyByExample.OpenProblems.Resolved.Helpers.Dimension
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.OpenProblems.Resolved.Basic
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# A locally trivial bundle which raises the covering dimension

There is a locally trivial bundle `p : Y → X` between Tychonoff spaces, with compact fibre `F`,
for which `dim X = dim F = 0` and `dim Y ≥ 1`. Here `F` is the Cantor set and `X` is the product
of the one-point compactifications of an uncountable discrete space and of the natural numbers,
without its corner. The space `X` is covered by two open sets, the points not at infinity
in the first coordinate and those not at infinity in the second one. Their intersection is
discrete, so the transition homeomorphisms can be prescribed freely at its points.

Let `φ` be a continuous map from the Cantor set onto the unit interval. On the vertical lines we
use all sequences of homeomorphisms `h n` of the Cantor set for which `φ ∘ h n` converges
uniformly to `φ`. Then `φ` induces a continuous function on `Y`. A clopen subset of `Y` which
contains the points of value `1`, but no point of value `0`, would give a clopen subset of the
Cantor set which is a union of fibres of `φ`, and hence a clopen subset of the unit interval.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.Bundle

/-! ### Swaps of the Cantor set -/

/-- The translation of the Cantor group exchanging `x` and `y`. -/
def shiftMap (x y z : ℕ → Bool) : ℕ → Bool := fun i ↦ xor (z i) (xor (x i) (y i))

theorem continuous_shiftMap (x y : ℕ → Bool) : Continuous (shiftMap x y) :=
  continuous_pi fun i ↦ (continuous_of_discreteTopology
    (f := fun b : Bool ↦ xor b (xor (x i) (y i)))).comp (continuous_apply i)

theorem shiftMap_shiftMap (x y z : ℕ → Bool) : shiftMap x y (shiftMap x y z) = z :=
  funext fun i ↦ by simp [shiftMap]

theorem shiftMap_left (x y : ℕ → Bool) : shiftMap x y x = y :=
  funext fun i ↦ by simp only [shiftMap]; cases x i <;> cases y i <;> rfl

/-- Two points of the Cantor set with the same value are exchanged by a homeomorphism which nearly
preserves a given function. -/
theorem exists_swap (φ : (ℕ → Bool) → ℝ) (hφ : Continuous φ) {x y : ℕ → Bool} (hxy : φ x = φ y)
    {ε : ℝ} (hε : 0 < ε) : ∃ h : (ℕ → Bool) ≃ₜ (ℕ → Bool), h x = y ∧ ∀ z, |φ (h z) - φ z| < ε := by
  classical
  let τ := shiftMap x y
  have hτ : Continuous τ := continuous_shiftMap x y
  have hO : IsOpen {z | |φ (τ z) - φ z| < ε} :=
    isOpen_lt (((hφ.comp hτ).sub hφ).abs) continuous_const
  obtain ⟨A, hA, hxA, hAO⟩ := exists_isClopen_mem_of_isOpen hO (x := x) (by
    change |φ (shiftMap x y x) - φ x| < ε
    rw [shiftMap_left, hxy]
    simpa using hε)
  let G := A ∪ τ ⁻¹' A
  have hG : IsClopen G := hA.union (hA.preimage hτ)
  have hGτ : ∀ z, τ z ∈ G ↔ z ∈ G := fun z ↦ by
    change (τ z ∈ A ∨ τ (τ z) ∈ A) ↔ (z ∈ A ∨ τ z ∈ A)
    rw [show τ (τ z) = z from shiftMap_shiftMap x y z, or_comm]
  let s : (ℕ → Bool) → (ℕ → Bool) := fun z ↦ if z ∈ G then τ z else z
  have hs : Continuous s := continuous_if (p := (· ∈ G)) (fun z hz ↦ by
    rw [show {x | x ∈ G} = G from rfl, hG.frontier_eq] at hz
    exact hz.elim) hτ.continuousOn continuousOn_id
  have hss : ∀ z, s (s z) = z := by
    intro z
    by_cases hz : z ∈ G
    · simp only [s, hz, ite_true, (hGτ z).2 hz]
      exact shiftMap_shiftMap x y z
    · simp only [s, hz, ite_false]
  refine ⟨⟨⟨s, s, hss, hss⟩, hs, hs⟩, ?_, fun z ↦ ?_⟩
  · change s x = y
    simp only [s, show x ∈ G from Or.inl hxA, ite_true]
    exact shiftMap_left x y
  · change |φ (s z) - φ z| < ε
    by_cases hz : z ∈ G
    · simp only [s, hz, ite_true]
      rcases hz with hz | hz
      · exact hAO hz
      · have h : |φ (τ (τ z)) - φ (τ z)| < ε := hAO hz
        rw [show τ (τ z) = z from shiftMap_shiftMap x y z] at h
        rwa [abs_sub_comm]
    · simpa only [s, hz, ite_false, sub_self, abs_zero]

/-! ### The bundle -/

variable {D : Type} [TopologicalSpace D] [DiscreteTopology D] {F : Type} [TopologicalSpace F]

/-- The transition homeomorphism at a point. -/
def trans (c : D → ℕ → F ≃ₜ F) (x : Punctured D) : F ≃ₜ F :=
  x.val.1.elim (Homeomorph.refl F) fun d ↦ x.val.2.elim (Homeomorph.refl F) fun n ↦ c d n

/-- The two charts: `false` for the vertical lines, and `true` for the horizontal lines. -/
def chart (D : Type) : Bool → Set (Punctured D)
  | false => {x | x.val.1 ≠ OnePoint.infty}
  | true => {x | x.val.2 ≠ OnePoint.infty}

omit [DiscreteTopology D] in
theorem isOpen_chart (i : Bool) : IsOpen (chart D i) := by
  cases i
  · exact OnePoint.isClosed_infty.isOpen_compl.preimage (continuous_fst.comp continuous_subtypeVal)
  · exact OnePoint.isClosed_infty.isOpen_compl.preimage (continuous_snd.comp continuous_subtypeVal)

/-- The coordinate changes. -/
def change (c : D → ℕ → F ≃ₜ F) : Bool → Bool → Punctured D → F → F
  | true, false, x => trans c x
  | false, true, x => (trans c x).symm
  | true, true, _ => id
  | false, false, _ => id

open Classical in
/-- The preferred chart at a point: the horizontal one, if possible. -/
noncomputable def chartAt (x : Punctured D) : Bool := decide (x.val.2 ≠ OnePoint.infty)

omit [TopologicalSpace D] [DiscreteTopology D] in
theorem mem_chart_chartAt (x : Punctured D) : x ∈ chart D (chartAt x) := by
  by_cases h : x.val.2 = OnePoint.infty
  · have : chartAt x = false := by simp [chartAt, h]
    rw [this]
    exact fun h' ↦ x.property ⟨h', h⟩
  · have : chartAt x = true := by simp [chartAt, h]
    rw [this]
    exact h

theorem nhds_of_mem {x : Punctured D} (h : x ∈ chart D false) (h' : x ∈ chart D true) :
    𝓝 x = pure x := by
  rcases punctured_cases x with ⟨n, rfl⟩ | ⟨d, rfl⟩ | ⟨d, n, rfl⟩
  · exact (h rfl).elim
  · exact (h' rfl).elim
  · exact nhds_vert d n

/-- The bundle with given transition homeomorphisms. -/
noncomputable def core (c : D → ℕ → F ≃ₜ F) : FiberBundleCore Bool (Punctured D) F where
  baseSet := chart D
  isOpen_baseSet := isOpen_chart
  indexAt := chartAt
  mem_baseSet_at := mem_chart_chartAt
  coordChange := change c
  coordChange_self i x _ v := by cases i <;> rfl
  continuousOn_coordChange i j := by
    have key : ∀ i j, i ≠ j → ContinuousOn (fun p : Punctured D × F ↦ change c i j p.1 p.2)
        ((chart D i ∩ chart D j) ×ˢ univ) := by
      rintro i j hij ⟨x, v⟩ ⟨⟨hi, hj⟩, -⟩
      have hx : 𝓝 x = pure x := by
        cases i <;> cases j
        exacts [(hij rfl).elim, nhds_of_mem hi hj, nhds_of_mem hj hi, (hij rfl).elim]
      have hc : Continuous (change c i j x) := by
        cases i <;> cases j
        exacts [continuous_id, (trans c x).symm.continuous, (trans c x).continuous, continuous_id]
      refine ContinuousAt.continuousWithinAt ?_
      rw [ContinuousAt, nhds_prod_eq, hx, pure_prod]
      exact tendsto_map'_iff.2 (hc.tendsto v)
    by_cases hij : i = j
    · subst hij
      cases i <;> exact continuousOn_snd
    · exact key i j hij
  coordChange_comp i j k x _ v := by
    cases i <;> cases j <;> cases k <;> simp [change]

variable (c : D → ℕ → F ≃ₜ F)

/-- The total space. -/
abbrev Total : Type := (core c).TotalSpace

theorem t2Space_total [T2Space F] : T2Space (Total c) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases h : (core c).proj x = (core c).proj y
  · let e := (core c).localTrivAt ((core c).proj x)
    have hx : x ∈ e.source := (core c).mem_localTrivAt_baseSet _
    have hy : y ∈ e.source := by
      change (core c).proj y ∈ (core c).baseSet _
      rw [← h]
      exact (core c).mem_localTrivAt_baseSet _
    obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation (e.injOn.ne hx hy hxy)
    refine ⟨e.source ∩ e ⁻¹' U, e.source ∩ e ⁻¹' V, e.isOpen_inter_preimage hU,
      e.isOpen_inter_preimage hV, ⟨hx, hxU⟩, ⟨hy, hyV⟩, ?_⟩
    exact (hUV.preimage e).mono inter_subset_right inter_subset_right
  · obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation h
    exact ⟨_, _, hU.preimage (core c).continuous_proj, hV.preimage (core c).continuous_proj, hxU,
      hyV, hUV.preimage _⟩

theorem locallyCompactSpace_total [T2Space F] [CompactSpace F] : LocallyCompactSpace (Total c) := by
  have : LocallyCompactSpace (Punctured D) := by
    have h : IsOpen {x : OnePoint D × OnePoint ℕ |
        ¬ (x.1 = OnePoint.infty ∧ x.2 = OnePoint.infty)} := by
      convert (isClosed_singleton (x := ((OnePoint.infty, OnePoint.infty) :
        OnePoint D × OnePoint ℕ))).isOpen_compl using 1
      ext
      simp [Prod.ext_iff]
    exact h.locallyCompactSpace
  refine ⟨fun x n hn ↦ ?_⟩
  let e := ((core c).localTrivAt ((core c).proj x)).toOpenPartialHomeomorph
  have hx : x ∈ e.source := (core c).mem_localTrivAt_baseSet _
  obtain ⟨K, hK, hKs, hKc⟩ := local_compact_nhds (x := e x)
    (inter_mem (e.open_target.mem_nhds (e.map_source hx)) (e.symm.continuousAt (e.map_source hx)
      (by rwa [e.left_inv hx])))
  refine ⟨e.symm '' K, ?_, ?_, hKc.image_of_continuousOn
    (e.symm.continuousOn.mono fun y hy ↦ (hKs hy).1)⟩
  · have := e.symm.image_mem_nhds (e.map_source hx) hK
    rwa [e.left_inv hx] at this
  · rintro _ ⟨y, hy, rfl⟩
    exact (hKs hy).2

theorem t35Space_total [T2Space F] [CompactSpace F] : T35Space (Total c) := by
  have := t2Space_total c
  have := locallyCompactSpace_total c
  exact OnePoint.isOpenEmbedding_coe.isEmbedding.t35Space

/-! ### Clopen subsets of the total space -/

omit [TopologicalSpace D] [DiscreteTopology D] in
theorem chartAt_infty (d : D) : chartAt (vert d OnePoint.infty) = false := by
  simp [chartAt, vert]

omit [TopologicalSpace D] [DiscreteTopology D] in
theorem chartAt_horiz (n : ℕ) (k : OnePoint D) : chartAt (horiz n k) = true := by
  simp [chartAt, horiz]

/-- The point of the total space with the given coordinate in the preferred chart. -/
def point (x : Punctured D) (v : F) : Total c := ⟨x, v⟩

theorem symm_infty (d : D) (z : F) : ((core c).localTriv false).toOpenPartialHomeomorph.symm
    (vert d OnePoint.infty, z) = point c (vert d OnePoint.infty) z := by
  rw [FiberBundleCore.localTriv_symm_apply]
  change point c _ (change c false (chartAt _) _ z) = _
  rw [chartAt_infty]
  rfl

theorem symm_vert (d : D) (n : ℕ) (z : F) :
    ((core c).localTriv false).toOpenPartialHomeomorph.symm (vert d (n : OnePoint ℕ), z) =
      point c (vert d (n : OnePoint ℕ)) ((c d n).symm z) := by
  rw [FiberBundleCore.localTriv_symm_apply]
  change point c _ (change c false (chartAt _) _ z) = _
  rw [← horiz_coe, chartAt_horiz]
  rfl

theorem symm_horiz (n : ℕ) (k : OnePoint D) (z : F) :
    ((core c).localTriv true).toOpenPartialHomeomorph.symm (horiz n k, z) =
      point c (horiz n k) z := by
  rw [FiberBundleCore.localTriv_symm_apply]
  change point c _ (change c true (chartAt _) _ z) = _
  rw [chartAt_horiz]
  rfl

theorem continuous_vert_symm (d : D) : Continuous fun p : OnePoint ℕ × F ↦
    ((core c).localTriv false).toOpenPartialHomeomorph.symm (vert d p.1, p.2) := by
  refine ((core c).localTriv false).toOpenPartialHomeomorph.symm.continuousOn.comp_continuous
    (((isOpenEmbedding_vert d).continuous.comp continuous_fst).prodMk continuous_snd) fun p ↦ ?_
  exact ((core c).mem_localTriv_target false _).2 (OnePoint.coe_ne_infty d)

theorem continuous_horiz_symm (n : ℕ) : Continuous fun p : OnePoint D × F ↦
    ((core c).localTriv true).toOpenPartialHomeomorph.symm (horiz n p.1, p.2) := by
  refine ((core c).localTriv true).toOpenPartialHomeomorph.symm.continuousOn.comp_continuous
    (((isOpenEmbedding_horiz n).continuous.comp continuous_fst).prodMk continuous_snd) fun p ↦ ?_
  exact ((core c).mem_localTriv_target true _).2 (OnePoint.coe_ne_infty n)

variable {c}

theorem eventually_vert [CompactSpace F] {H : Set (Total c)} (hH : IsClopen H) (d : D) :
    ∀ᶠ n : ℕ in atTop, ∀ z, point c (vert d (n : OnePoint ℕ)) ((c d n).symm z) ∈ H ↔
      point c (vert d OnePoint.infty) z ∈ H := by
  have h := (eventually_infty.1 (eventually_section (hH.preimage (continuous_vert_symm c d))
    OnePoint.infty)).2
  rw [Nat.cofinite_eq_atTop] at h
  filter_upwards [h] with n hn z
  have h := hn z
  simp only [mem_preimage, symm_vert, symm_infty] at h
  exact h

theorem eventually_horiz [CompactSpace F] {H : Set (Total c)} (hH : IsClopen H) (n : ℕ) :
    ∀ᶠ d : D in cofinite, ∀ z, point c (vert d (n : OnePoint ℕ)) z ∈ H ↔
      point c (horiz n OnePoint.infty) z ∈ H := by
  have h := (eventually_infty.1 (eventually_section (hH.preimage (continuous_horiz_symm c n))
    OnePoint.infty)).2
  filter_upwards [h] with d hd z
  have h := hd z
  simp only [mem_preimage, symm_horiz] at h
  exact h

theorem isClopen_infty {H : Set (Total c)} (hH : IsClopen H) (d : D) :
    IsClopen {z | point c (vert d OnePoint.infty) z ∈ H} := by
  convert hH.preimage ((continuous_vert_symm c d).comp
    (Continuous.prodMk_right (Y := F) OnePoint.infty)) using 1
  ext z
  simp only [mem_preimage, Function.comp_apply, symm_infty]
  rfl

variable (c)

/-- A function on the fibre which is nearly preserved by the transition homeomorphisms induces a
continuous function on the total space. -/
theorem continuous_snd_total (φ : F → ℝ) (hφ : Continuous φ)
    (hc : ∀ d, ∀ ε > 0, ∀ᶠ n in atTop, ∀ z, |φ (c d n z) - φ z| < ε) :
    Continuous fun y : Total c ↦ φ y.snd := by
  refine continuous_iff_continuousAt.2 fun y ↦ ?_
  let e := (core c).localTrivAt ((core c).proj y)
  have hy : y ∈ e.source := (core c).mem_localTrivAt_baseSet _
  have he : ContinuousAt (fun w ↦ φ (e w).2) y :=
    hφ.continuousAt.comp (continuousAt_snd.comp (e.continuousAt hy))
  have hey : (e y).2 = y.snd := by
    change ((core c).localTrivAt y.proj y).2 = _
    rw [(core c).localTrivAt_apply]
  have hsnd : ∀ w : Total c, (e w).2 = change c (chartAt w.proj) (chartAt y.proj) w.proj w.snd :=
    fun w ↦ rfl
  have hd : ∀ ε > 0, ∀ᶠ w in 𝓝 y, |φ (e w).2 - φ w.snd| < ε := by
    intro ε hε
    have hp : Tendsto (core c).proj (𝓝 y) (𝓝 y.proj) := (core c).continuous_proj.continuousAt
    suffices h : ∀ᶠ x in 𝓝 y.proj, ∀ v, |φ (change c (chartAt x) (chartAt y.proj) x v) - φ v| < ε
      by filter_upwards [hp.eventually h] with w hw using hw w.snd
    rcases punctured_cases y.proj with ⟨n, hn⟩ | ⟨d, hd⟩ | ⟨d, n, hn⟩
    · rw [hn, eventually_horiz_infty]
      refine ⟨fun v ↦ ?_, Eventually.of_forall fun d v ↦ ?_⟩
      · simpa only [chartAt_horiz, change, id, sub_self, abs_zero]
      · simpa only [← horiz_coe, chartAt_horiz, change, id, sub_self, abs_zero]
    · rw [hd, eventually_vert_infty]
      refine ⟨fun v ↦ ?_, ?_⟩
      · simpa only [chartAt_infty, change, id, sub_self, abs_zero]
      · filter_upwards [hc d ε hε] with n hn v
        rw [← horiz_coe, chartAt_horiz, chartAt_infty]
        exact hn v
    · rw [hn, nhds_vert]
      intro v
      simpa only [← horiz_coe, chartAt_horiz, change, id, sub_self, abs_zero]
  refine Metric.tendsto_nhds.2 fun ε hε ↦ ?_
  filter_upwards [hd (ε / 2) (half_pos hε), Metric.tendsto_nhds.1 he (ε / 2) (half_pos hε)]
    with w h1 h2
  rw [Real.dist_eq, hey] at h2
  rw [Real.dist_eq]
  calc |φ w.snd - φ y.snd| ≤ |φ w.snd - φ (e w).2| + |φ (e w).2 - φ y.snd| := abs_sub_le _ _ _
    _ < ε / 2 + ε / 2 := add_lt_add (by rwa [abs_sub_comm]) h2
    _ = ε := add_halves ε

/-! ### The example -/

/-- The sequences of homeomorphisms along which `φ` converges uniformly to itself. -/
abbrev Nearly (φ : (ℕ → Bool) → ℝ) : Type :=
  {h : ℕ → (ℕ → Bool) ≃ₜ (ℕ → Bool) // ∀ ε > 0, ∀ᶠ n in atTop, ∀ z, |φ (h n z) - φ z| < ε}

/-- The index set, as a discrete space. -/
structure Index (φ : (ℕ → Bool) → ℝ) : Type where
  /-- The sequence of transition homeomorphisms. -/
  seq : Nearly φ
  /-- The number of the copy. -/
  copy : ℝ

instance (φ : (ℕ → Bool) → ℝ) : TopologicalSpace (Index φ) := ⊥

instance (φ : (ℕ → Bool) → ℝ) : DiscreteTopology (Index φ) := ⟨rfl⟩

/-- The transition homeomorphisms of the example. -/
def transition (φ : (ℕ → Bool) → ℝ) (d : Index φ) (n : ℕ) : (ℕ → Bool) ≃ₜ (ℕ → Bool) :=
  d.seq.val n

/-- The identity as a sequence of homeomorphisms. -/
def idNearly (φ : (ℕ → Bool) → ℝ) : Nearly φ :=
  ⟨fun _ ↦ Homeomorph.refl _, fun ε hε ↦ Eventually.of_forall fun n z ↦ by simpa using hε⟩

theorem uncountable_index (φ : (ℕ → Bool) → ℝ) : Uncountable (Index φ) :=
  (show Function.Injective fun r : ℝ ↦ (⟨idNearly φ, r⟩ : Index φ) from
    fun _ _ h ↦ congrArg Index.copy h).uncountable

theorem not_stronglyZeroDimensional (φ : (ℕ → Bool) → I) (hφ : Continuous φ)
    (hs : Function.Surjective φ) :
    ¬ StronglyZeroDimensional (Total (transition fun z ↦ (φ z : ℝ))) := by
  intro hY
  let ψ : (ℕ → Bool) → ℝ := fun z ↦ (φ z : ℝ)
  have hψ : Continuous ψ := continuous_subtypeVal.comp hφ
  let c := transition ψ
  have hf := continuous_snd_total c ψ hψ fun d ↦ d.seq.property
  obtain ⟨m, V, hV, hVU⟩ := hY 2 ![⟨_, hf⟩,
      ⟨_, hf.sub (continuous_const : Continuous fun _ ↦ (1 : ℝ))⟩] (by
    refine eq_univ_of_forall fun y ↦ mem_iUnion.2 ?_
    by_cases h : ψ y.snd = 0
    · exact ⟨1, by simp [h]⟩
    · exact ⟨0, h⟩)
  obtain ⟨H, hH, h0, h1⟩ : ∃ H : Set (Total c), IsClopen H ∧ (∀ y ∈ H, ψ y.snd ≠ 0) ∧
      ∀ y ∉ H, ψ y.snd ≠ 1 := by
    classical
    refine ⟨⋃ j ∈ {j | V j ⊆ {y | ψ y.snd ≠ 0}}, V j,
      (toFinite _).isClopen_biUnion fun j _ ↦ (hV j).1, fun y hy ↦ ?_, fun y hy ↦ ?_⟩
    · obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 hy
      exact hj hyj
    · obtain ⟨j, hj⟩ := mem_iUnion.1 (hVU ▸ mem_univ y)
      obtain ⟨i, hi⟩ := (hV j).2
      fin_cases i
      · exact (hy (mem_biUnion (show j ∈ {j | V j ⊆ {y | ψ y.snd ≠ 0}} from hi) hj)).elim
      · intro h
        exact hi hj (by simp [h])
  let S : ℕ → Set (ℕ → Bool) := fun n ↦ {z | point c (horiz n OnePoint.infty) z ∈ H}
  have hC : (⋃ n : ℕ, {d : Index ψ | ¬ ∀ z, point c (vert d (n : OnePoint ℕ)) z ∈ H ↔
      point c (horiz n OnePoint.infty) z ∈ H}).Countable :=
    countable_iUnion fun n ↦ Finite.countable (eventually_horiz hH n)
  have key : ∀ γ : Nearly ψ, ∃ E : Set (ℕ → Bool), IsClopen E ∧ (∀ z ∈ E, ψ z ≠ 0) ∧
      (∀ z ∉ E, ψ z ≠ 1) ∧ ∀ᶠ n in atTop, ∀ z, z ∈ S n ↔ γ.val n z ∈ E := by
    intro γ
    obtain ⟨r, hr⟩ := (ne_univ_iff_exists_notMem _).1 fun h ↦ not_countable_univ (α := ℝ)
      (h ▸ hC.preimage (f := fun r : ℝ ↦ (⟨γ, r⟩ : Index ψ)) fun _ _ h ↦ congrArg Index.copy h)
    let d : Index ψ := ⟨γ, r⟩
    refine ⟨_, isClopen_infty hH d, fun z hz ↦ h0 _ hz, fun z hz ↦ h1 _ hz, ?_⟩
    filter_upwards [eventually_vert hH d] with n hn z
    have h2 : ∀ z, point c (vert d (n : OnePoint ℕ)) z ∈ H ↔ z ∈ S n := by
      by_contra h
      exact hr (mem_iUnion.2 ⟨n, h⟩)
    have h3 := hn (γ.val n z)
    rw [show (c d n).symm (γ.val n z) = z from (γ.val n).symm_apply_apply z] at h3
    exact (h2 z).symm.trans h3
  obtain ⟨E, hE, hE0, hE1, hES⟩ := key (idNearly ψ)
  have hfib : ∀ x ∈ E, ∀ y ∉ E, φ x ≠ φ y := by
    intro x hx y hy hxy
    choose s hsxy hsε using fun n : ℕ ↦ exists_swap ψ hψ (congrArg Subtype.val hxy)
      (Nat.one_div_pos_of_nat (α := ℝ) (n := n))
    obtain ⟨E', -, -, -, hE'⟩ := key ⟨fun n ↦ if Even n then s n else Homeomorph.refl _, by
      intro ε hε
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      filter_upwards [eventually_ge_atTop N] with n hn z
      split_ifs
      · exact (hsε n z).trans_le ((Nat.one_div_le_one_div hn).trans hN.le)
      · simpa using hε⟩
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hES.and hE')
    have h1 := hN (2 * N) (by omega)
    have h2 := hN (2 * N + 1) (by omega)
    have h3 : y ∈ E' := by
      have : (if Even (2 * N) then s (2 * N) else Homeomorph.refl _) x ∈ E' :=
        (h1.2 x).1 ((h1.1 x).2 hx)
      rwa [ite_eq_left (even_two_mul N), hsxy] at this
    have h4 := (h2.2 y).2 (show
      (if Even (2 * N + 1) then s (2 * N + 1) else Homeomorph.refl _) y ∈ E' by
      rwa [ite_eq_right (by simp)])
    exact hy ((h2.1 y).1 h4)
  have hD : IsClosed (φ '' E) := (hE.1.isCompact.image hφ).isClosed
  have hD' : IsClosed (φ '' Eᶜ) := (hE.compl.1.isCompact.image hφ).isClosed
  obtain ⟨x₁, hx₁⟩ := hs 1
  obtain ⟨x₀, hx₀⟩ := hs 0
  have hx₁E : x₁ ∈ E := by
    by_contra h
    exact hE1 _ h (by simp [ψ, hx₁])
  have hx₀E : x₀ ∉ E := fun h ↦ hE0 _ h (by simp [ψ, hx₀])
  obtain ⟨t, -, ⟨x, hx, rfl⟩, ⟨y, hy, hxy⟩⟩ := isPreconnected_closed_iff.1
    (isPreconnected_univ (α := I)) _ _ hD hD' (fun t _ ↦ by
      obtain ⟨x, rfl⟩ := hs t
      exact (em (x ∈ E)).imp (mem_image_of_mem _) (mem_image_of_mem _))
    ⟨1, trivial, x₁, hx₁E, hx₁⟩ ⟨0, trivial, x₀, hx₀E, hx₀⟩
  exact hfib x hx y hy hxy.symm

/-- The dimension of a locally trivial bundle with compact fibre can exceed the sum of the
dimensions of the base and of the fibre. -/
theorem op2506 : ¬ Opit2Ch57To70.MoscowLocallyTrivialBundleCompactFiberDimSubadditive := by
  intro h
  obtain ⟨φ, hφ, hs⟩ := exists_nat_bool_continuous_surjective_of_compact I
  let c := transition fun z ↦ (φ z : ℝ)
  refine not_stronglyZeroDimensional φ hφ hs (Dimension.cozeroCoveringDimLe_zero_iff.1
    (h (Punctured (Index fun z ↦ (φ z : ℝ))) (Total c) (ℕ → Bool) 0 0 inferInstance
      (t35Space_total c) inferInstance inferInstance
      (Dimension.cozeroCoveringDimLe_zero_iff.2 (stronglyZeroDimensional (uncountable_index _)))
      (DimBasic.coveringDimLe_iff.2 PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero)
      (core c).proj (core c).continuous_proj fun x ↦ ?_))
  let e := (core c).localTriv (chartAt x)
  exact ⟨e.baseSet, e.open_baseSet, mem_chart_chartAt x, e.preimageHomeomorph Subset.rfl,
    fun y ↦ congrArg (fun p : e.baseSet × (ℕ → Bool) ↦ p.1.val)
      (e.preimageHomeomorph_apply Subset.rfl y)⟩

end TopologyByExample.OpenProblems.Resolved.Bundle
