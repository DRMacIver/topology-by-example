/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.BellamyPower.Secants
public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Maps.Proper.Basic

/-!
# An embedding criterion using countably many separating functions

Work in the closure of a class of maps that can be perturbed in
each coordinate direction. The secant estimate makes separation in
one coordinate dense. Compactness gives openness when we restrict
to pairs whose coordinate values differ by a fixed positive amount.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

variable {X E ι : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Add a fixed vector times a scalar coordinate. -/
def perturb (p : C(X, ℝ)) (F : C(X, E)) (v : E) : C(X, E) :=
  ⟨fun x ↦ F x + p x • v, F.continuous.add (p.continuous.smul continuous_const)⟩

theorem perturb_zero (p : C(X, ℝ)) (F : C(X, E)) : perturb p F 0 = F := by
  ext x
  exact (congrArg (F x + ·) (smul_zero (p x))).trans (add_zero _)

theorem continuous_perturb (p : C(X, ℝ)) (F : C(X, E)) : Continuous (perturb p F) :=
  ContinuousMap.continuous_of_continuous_uncurry _ <|
    (F.continuous.comp continuous_snd).add ((p.continuous.comp continuous_snd).smul continuous_fst)

variable [CompactSpace X]

/-- Separate all pairs whose values under `p` differ by at least `ε`. -/
def separate (p : C(X, ℝ)) (ε : ℝ) : Set C(X, E) :=
  {F | ∀ x y, ε ≤ |p x - p y| → F x ≠ F y}

omit [NormedSpace ℝ E] in
theorem open_separate (p : C(X, ℝ)) (ε : ℝ) : IsOpen (separate (E := E) p ε) := by
  let B := {u : C(X, E) × X × X | ε ≤ |p u.2.1 - p u.2.2| ∧ u.1 u.2.1 = u.1 u.2.2}
  have he : (separate (E := E) p ε)ᶜ = Prod.fst '' B := by
    ext F
    constructor
    · intro h
      change ¬∀ x y, ε ≤ |p x - p y| → F x ≠ F y at h
      push Not at h
      obtain ⟨x, y, hu, hv⟩ := h
      exact ⟨(F, x, y), ⟨hu, hv⟩, rfl⟩
    · rintro ⟨⟨F, x, y⟩, ⟨hu, hv⟩, rfl⟩ h
      exact h x y hu hv
  rw [← isClosed_compl_iff, he]
  apply isClosedMap_fst_of_compactSpace
  exact (isClosed_le continuous_const ((p.continuous.comp continuous_snd.fst).sub
    (p.continuous.comp continuous_snd.snd)).abs).inter
    (isClosed_eq (continuous_fst.eval continuous_snd.fst) (continuous_fst.eval continuous_snd.snd))

omit [CompactSpace X] in
theorem dense_separate (p : C(X, ℝ)) {S : Set C(X, E)}
    (hS : ∀ F ∈ S, CurveCover p F) (hP : ∀ F ∈ S, ∀ v, perturb p F v ∈ S)
    (hd : 2 < Module.finrank ℝ E) {ε : ℝ} (hε : 0 < ε) :
    Dense ((Subtype.val : ↥(closure S) → _) ⁻¹' separate p ε) := by
  intro F
  refine closure_subtype.mpr (closure_minimal ?_ isClosed_closure F.property)
  intro f hf
  rw [← perturb_zero p f]
  apply map_mem_closure (continuous_perturb p f) ((hS f hf).dense_separating hd 0)
  intro v hv
  refine ⟨⟨_, subset_closure (hP f hf v)⟩, ?_, rfl⟩
  intro x y h
  exact hv x y (sub_ne_zero.mp (abs_pos.mp (hε.trans_le h)))

/-- A countable separating family that admits enough differentiable
perturbations yields an injection into the target normed space. -/
theorem exists_injection [Countable ι] [CompleteSpace E] {p : ι → C(X, ℝ)}
    (hp : ∀ x y, (∀ i, p i x = p i y) → x = y) {S : Set C(X, E)}
    (hne : S.Nonempty) (hS : ∀ i F, F ∈ S → CurveCover (p i) F)
    (hP : ∀ i F, F ∈ S → ∀ v, perturb (p i) F v ∈ S)
    (hd : 2 < Module.finrank ℝ E) : ∃ f : C(X, E), Injective f := by
  let A := ↥(closure S)
  have : Nonempty A := hne.closure.to_subtype
  have : CompleteSpace A := isClosed_closure.completeSpace_coe
  let U (i : ι × ℕ) := (Subtype.val : A → _) ⁻¹' separate (p i.1) (1 / ((i.2 : ℝ) + 1))
  have ho (i : ι × ℕ) : IsOpen (U i) := (open_separate _ _).preimage continuous_subtypeVal
  have hD (i : ι × ℕ) : Dense (U i) :=
    dense_separate _ (hS i.1) (hP i.1) hd (by positivity)
  obtain ⟨F, hF⟩ := (dense_iInter_of_isOpen ho hD).nonempty
  refine ⟨F.val, fun x y he ↦ hp x y fun i ↦ ?_⟩
  by_contra hn
  obtain ⟨n, hn'⟩ := exists_nat_one_div_lt (abs_pos.mpr (sub_ne_zero.mpr hn))
  exact mem_iInter.mp hF (i, n) x y hn'.le he

end TopologyByExample.BellamyPower
