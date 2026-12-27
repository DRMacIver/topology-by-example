/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.ProperSpace.Real
import TopologyByExample.OpenProblems.Resolved.Invariance
import all TopologyByExample.OpenProblems.Resolved.Invariance
import TopologyByExample.OpenProblems.Resolved.SymmetricCharts
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic

/-!
# Spaces without large cells

If a space is a countable union of closed sets each of which has a continuous injection into
`m`-dimensional space, then there is no continuous injection of a Euclidean space of higher
dimension into it. This follows from Baire's theorem and the invariance of domain.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SineLoop

variable {Z E : Type*} [TopologicalSpace Z] [TopologicalSpace E] {m n : ℕ}

/-- A closed set with a continuous injection into `m`-dimensional space. -/
@[expose] public def Charted (m : ℕ) (A : Set Z) : Prop :=
  IsClosed A ∧ ∃ g : Z → (Fin m → ℝ), ContinuousOn g A ∧ InjOn g A

public theorem charted_image [T2Space Z] {P : Set E} (hP : IsCompact P) {f : E → Z}
    (hf : ContinuousOn f P) (hi : InjOn f P) {e : E → (Fin m → ℝ)} (he : Continuous e)
    (hei : Function.Injective e) : Charted m (f '' P) := by
  refine ⟨(hP.image_of_continuousOn hf).isClosed, ?_⟩
  rcases P.eq_empty_or_nonempty with rfl | hne
  · rw [image_empty]
    exact ⟨fun _ ↦ 0, continuousOn_empty _, injOn_empty _⟩
  have : Nonempty E := hne.to_type
  have hinv : LeftInvOn (Function.invFunOn f P) f P := hi.leftInvOn_invFunOn
  refine ⟨fun z ↦ e (Function.invFunOn f P z), ?_, ?_⟩
  · refine continuousOn_iff_isClosed.2 fun C hC ↦ ⟨f '' (P ∩ e ⁻¹' C),
      ((hP.inter_right (hC.preimage he)).image_of_continuousOn
      (hf.mono inter_subset_left)).isClosed, ?_⟩
    ext z
    constructor
    · rintro ⟨h, p, hp, rfl⟩
      simp only [mem_preimage, hinv hp] at h
      exact ⟨⟨p, ⟨hp, h⟩, rfl⟩, p, hp, rfl⟩
    · rintro ⟨⟨p, ⟨hp, h⟩, rfl⟩, h'⟩
      refine ⟨?_, h'⟩
      simp only [mem_preimage, hinv hp]
      exact h
  · rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ h
    have h1 := hei h
    rw [hinv hp, hinv hq] at h1
    rw [h1]

theorem not_injective_of_lt (hmn : m < n) {f : (Fin n → ℝ) → (Fin m → ℝ)} (hf : Continuous f) :
    ¬ Function.Injective f := by
  intro hi
  let k : (Fin n → ℝ) → (Fin n → ℝ) := fun x i ↦ if h : i.val < m then f x ⟨i.val, h⟩ else 0
  have hk : Continuous k := by
    refine continuous_pi fun i ↦ ?_
    by_cases h : i.val < m
    · simp only [k, h, dite_true]
      fun_prop
    · simp only [k, h, dite_false]
      exact continuous_const
  have hki : Function.Injective k := by
    refine fun x y h ↦ hi (funext fun i ↦ ?_)
    have h1 := congrFun h ⟨i.val, i.isLt.trans hmn⟩
    simpa only [k, i.isLt, dite_true] using h1
  have h1 : IsOpen (range k) := (Invariance.isOpenMap_of_injective hk hki).isOpen_range
  have h2 : Continuous fun t : ℝ ↦ Function.update (k 0) ⟨m, hmn⟩ t :=
    continuous_const.update _ continuous_id
  have h3 : k 0 ⟨m, hmn⟩ = 0 := by simp only [k, lt_irrefl, dite_false]
  have h4 : (fun t : ℝ ↦ Function.update (k 0) ⟨m, hmn⟩ t) ⁻¹' range k ∈ 𝓝 0 := by
    refine (h1.preimage h2).mem_nhds ⟨0, ?_⟩
    dsimp only
    rw [← h3, Function.update_eq_self]
  obtain ⟨ε, hε, h5⟩ := Metric.mem_nhds_iff.1 h4
  obtain ⟨x, hx⟩ := h5 (show ε / 2 ∈ Metric.ball (0 : ℝ) ε by
    rw [mem_ball_zero_iff, Real.norm_of_nonneg (by positivity)]
    linarith)
  have h6 := congrFun hx ⟨m, hmn⟩
  dsimp only at h6
  rw [Function.update_self] at h6
  have h7 : k x ⟨m, hmn⟩ = 0 := by simp only [k, lt_irrefl, dite_false]
  linarith

/-- There is no continuous injection of `ℝⁿ` into a countable union of closed sets with charts of
smaller dimension. -/
public theorem not_injective_of_charted (hmn : m < n) {ι : Type*} [Countable ι] {A : ι → Set Z}
    (hA : ∀ i, Charted m (A i)) {f : (Fin n → ℝ) → Z} (hf : Continuous f)
    (hcov : ∀ x, ∃ i, f x ∈ A i) : ¬ Function.Injective f := by
  intro hi
  obtain ⟨i, x, hx⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun i ↦ f ⁻¹' A i) (fun i ↦ (hA i).1.preimage hf)
    (eq_univ_of_forall fun x ↦ mem_iUnion.2 (hcov x))
  obtain ⟨g, hg, hgi, -, h1⟩ := SymmetricProducts.exists_shrink (g := fun v : Fin n → ℝ ↦ v)
    continuous_id Function.injective_id x (isOpen_interior.mem_nhds hx)
  have h2 : ∀ v, f (g v) ∈ A i := fun v ↦
    interior_subset (s := f ⁻¹' A i) (h1 (mem_range_self v)).2
  obtain ⟨-, φ, hφ, hφi⟩ := hA i
  exact not_injective_of_lt hmn (hφ.comp_continuous (hf.comp hg) h2)
    fun v w h ↦ hgi (hi (hφi (h2 v) (h2 w) h))

/-- Coordinates in the plane. -/
@[expose] public def plane (x : Fin 2 → ℝ) : ℝ × ℝ := (x 0, x 1)

/-- Coordinates in space. -/
@[expose] public def space (x : Fin 3 → ℝ) : ℝ × ℝ × ℝ := (x 0, x 1, x 2)

/-- Coordinates in the plane. -/
@[expose] public def plane' (p : ℝ × ℝ) : Fin 2 → ℝ := ![p.1, p.2]

/-- Coordinates in space. -/
@[expose] public def space' (p : ℝ × ℝ × ℝ) : Fin 3 → ℝ := ![p.1, p.2.1, p.2.2]

public theorem continuous_plane : Continuous plane := by unfold plane; fun_prop

public theorem continuous_space : Continuous space := by unfold space; fun_prop

public theorem continuous_plane' : Continuous plane' := by
  refine continuous_pi fun i ↦ ?_
  fin_cases i
  · exact continuous_fst
  · exact continuous_snd

public theorem continuous_space' : Continuous space' := by
  refine continuous_pi fun i ↦ ?_
  fin_cases i
  · exact continuous_fst
  · exact continuous_fst.comp continuous_snd
  · exact continuous_snd.comp continuous_snd

public theorem plane_plane' (p : ℝ × ℝ) : plane (plane' p) = p := rfl

public theorem space_space' (p : ℝ × ℝ × ℝ) : space (space' p) = p := rfl

public theorem plane'_plane (x : Fin 2 → ℝ) : plane' (plane x) = x := by
  funext i
  fin_cases i <;> rfl

public theorem space'_space (x : Fin 3 → ℝ) : space' (space x) = x := by
  funext i
  fin_cases i <;> rfl

public theorem plane'_injective : Function.Injective plane' :=
  Function.LeftInverse.injective plane_plane'

public theorem space'_injective : Function.Injective space' :=
  Function.LeftInverse.injective space_space'

/-- A chart on an open set of the plane gives a two-cell with a given centre. -/
public theorem exists_cell_two {O : Set (ℝ × ℝ)} (hO : IsOpen O) {p : ℝ × ℝ} (hp : p ∈ O)
    {F : ℝ × ℝ → Z} (hF : ContinuousOn F O) (hi : InjOn F O) :
    ∃ f : (Fin 2 → ℝ) → Z, Continuous f ∧ Function.Injective f ∧ f 0 = F p := by
  obtain ⟨g, hg, hgi, h0, h1⟩ := SymmetricProducts.exists_shrink (g := fun v : Fin 2 → ℝ ↦ v)
    continuous_id Function.injective_id (plane' p)
    ((hO.preimage continuous_plane).mem_nhds (by rwa [mem_preimage, plane_plane']))
  have h2 : ∀ v, plane (g v) ∈ O := fun v ↦ (h1 (mem_range_self v)).2
  refine ⟨fun v ↦ F (plane (g v)), hF.comp_continuous (continuous_plane.comp hg) h2,
    fun v w h ↦ hgi (Function.LeftInverse.injective plane'_plane (hi (h2 v) (h2 w) h)), ?_⟩
  dsimp only
  rw [h0, plane_plane']

/-- A chart on a nonempty open set of space gives a three-cell with values there. -/
public theorem exists_cell_three {O : Set (ℝ × ℝ × ℝ)} (hO : IsOpen O) (hne : O.Nonempty)
    {F : ℝ × ℝ × ℝ → Z} (hF : ContinuousOn F O) (hi : InjOn F O) :
    ∃ f : (Fin 3 → ℝ) → Z, Continuous f ∧ Function.Injective f ∧ ∀ x, f x ∈ F '' O := by
  obtain ⟨p, hp⟩ := hne
  obtain ⟨g, hg, hgi, h0, h1⟩ := SymmetricProducts.exists_shrink (g := fun v : Fin 3 → ℝ ↦ v)
    continuous_id Function.injective_id (space' p)
    ((hO.preimage continuous_space).mem_nhds (by rwa [mem_preimage, space_space']))
  have h2 : ∀ v, space (g v) ∈ O := fun v ↦ (h1 (mem_range_self v)).2
  exact ⟨fun v ↦ F (space (g v)), hF.comp_continuous (continuous_space.comp hg) h2,
    fun v w h ↦ hgi (Function.LeftInverse.injective space'_space (hi (h2 v) (h2 w) h)),
    fun v ↦ ⟨_, h2 v, rfl⟩⟩

end TopologyByExample.OpenProblems.Resolved.SineLoop
