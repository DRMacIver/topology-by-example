/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0843.Character
public import Mathlib.Topology.ContinuousMap.Bounded.Basic
public import Mathlib.Topology.Baire.Lemmas

/-!
# Detecting the size of a space by a countable cover of its function space

Pull back the cover to bounded continuous functions with the uniform metric.
One member is dense on a uniform ball. In the ambient product its closure
therefore contains perturbations at each single coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp3534

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0843

noncomputable section

open scoped BoundedContinuousFunction

variable {X ι : Type} [TopologicalSpace X] [T35Space X] [Countable ι]

/-- Approximate a change of a single coordinate on a finite set while preserving
the corresponding uniform bound. -/
theorem bump [DecidableEq X] (a : X →ᵇ ℝ) (x : X) (F : Finset X) {r : ℝ} (hr : 0 < r) :
    ∃ b : X →ᵇ ℝ, dist b a ≤ r ∧ ∀ y ∈ F, b y = update a x (a x + r) y := by
  obtain ⟨v, hv, h0, h1⟩ := CompletelyRegularSpace.completely_regular
    x (↑(F.erase x)) (F.erase x).finite_toSet.isClosed (by simp)
  let f : C(X, ℝ) := ⟨fun y ↦ a y + r * (1 - (v y : ℝ)),
    a.continuous.add (continuous_const.mul
      (continuous_const.sub (continuous_subtypeVal.comp hv)))⟩
  have hf (y : X) : dist (f y) (a y) ≤ r := by
    change dist (a y + r * (1 - (v y : ℝ))) (a y) ≤ r
    rw [Real.dist_eq, add_sub_cancel_left,
      abs_of_nonneg (mul_nonneg hr.le (sub_nonneg.mpr (v y).property.2))]
    exact mul_le_of_le_one_right hr.le (sub_le_self _ (v y).property.1)
  obtain ⟨C, hC⟩ := a.map_bounded'
  let b := BoundedContinuousFunction.mkOfBound f (r + C + r) fun y z ↦
    (dist_triangle4 (f y) (a y) (a z) (f z)).trans
      (add_le_add (add_le_add (hf y) (hC y z)) (by rw [dist_comm]; exact hf z))
  refine ⟨b, (BoundedContinuousFunction.dist_le hr.le).mpr hf, fun y hy ↦ ?_⟩
  change a y + r * (1 - (v y : ℝ)) = _
  by_cases h : y = x
  · subst y
    simp [h0]
  · simp [h, h1 (show y ∈ (↑(F.erase x) : Set X) from Finset.mem_erase.mpr ⟨h, hy⟩)]

/-- A member of a countable cover has all single-coordinate perturbations
of a fixed size at one of its points in its product closure. -/
theorem spikes [DecidableEq X] (S : ι → Set (CpSpace X)) (cover : ∀ f, ∃ i, f ∈ S i) :
    ∃ i, ∃ a ∈ S i, ∃ r : ℝ, 0 < r ∧
      ∀ x, update a.val x (a.val x + r) ∈ closure (Subtype.val '' S i) := by
  let view (b : X →ᵇ ℝ) : CpSpace X := ⟨b, b.continuous⟩
  have : Nonempty (X →ᵇ ℝ) := ⟨BoundedContinuousFunction.const X 0⟩
  obtain ⟨i, c, hc⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun i ↦ closure (view ⁻¹' S i)) (fun _ ↦ isClosed_closure) (by
      refine eq_univ_of_forall fun f ↦ ?_
      obtain ⟨i, hi⟩ := cover (view f)
      exact mem_iUnion.mpr ⟨i, subset_closure hi⟩)
  obtain ⟨a, ha, hai⟩ := mem_closure_iff.mp (interior_subset hc) _ isOpen_interior hc
  obtain ⟨ε, hε, he⟩ := Metric.isOpen_iff.mp isOpen_interior a ha
  refine ⟨i, view a, hai, ε / 2, half_pos hε, fun x ↦ mem_closure_iff.mpr ?_⟩
  intro O ho hx
  obtain ⟨F, u, hu, hF⟩ := isOpen_pi_iff.mp ho _ hx
  obtain ⟨b, hb, hb'⟩ := bump a x F (half_pos hε)
  have hbc : b ∈ closure (view ⁻¹' S i) :=
    interior_subset (he (Metric.mem_ball.mpr (hb.trans_lt (half_lt_self hε))))
  have hi : (⇑b) ∈ closure (Subtype.val '' S i) := by
    apply closure_mono _ (image_closure_subset_closure_image
      BoundedContinuousFunction.continuous_coe ⟨b, hbc, rfl⟩)
    rintro _ ⟨d, hd, rfl⟩
    exact ⟨view d, hd, rfl⟩
  exact mem_closure_iff.mp hi O ho (hF (fun y hy ↦ (hb' y hy).symm ▸ (hu y hy).2))

/-- A bound on character on the members of a countable cover bounds the
number of coordinates. -/
theorem mk_le_of_cover {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ)
    (S : ι → Set (CpSpace X)) (h : ∀ i, CharacterBound (S i) κ)
    (cover : ∀ f, ∃ i, f ∈ S i) : #X ≤ κ := by
  classical
  obtain ⟨i, a, ha, r, hr, hsp⟩ := spikes S cover
  obtain ⟨I, hI, V, hV, hbase⟩ := h i a ha
  choose W hW he using fun j ↦ isOpen_induced_iff.mp (hV j).1
  choose F u hu hF using fun j ↦ isOpen_pi_iff.mp (hW j) a.val
    ((he j).symm.subset (hV j).2)
  have hsub : (univ : Set X) ⊆ ⋃ j, (↑(F j) : Set X) := by
    intro x _
    obtain ⟨j, hj⟩ := hbase {f | f.val x < a.val x + r / 2}
      (isOpen_lt (continuous_eval x) continuous_const) (by simp [hr])
    refine mem_iUnion.mpr ⟨j, ?_⟩
    by_contra hx
    have hw : update a.val x (a.val x + r) ∈ W j := by
      apply hF j
      intro y hy
      rw [update_of_ne (show y ≠ x from fun e ↦ hx (e ▸ hy))]
      exact (hu j y hy).2
    obtain ⟨_, ⟨hw', hgt⟩, b, hb, rfl⟩ := mem_closure_iff.mp (hsp x)
      (W j ∩ {f | a.val x + r / 2 < f x})
      ((hW j).inter (isOpen_lt continuous_const (_root_.continuous_apply x)))
      ⟨hw, by simpa using half_lt_self hr⟩
    have hlt : b.val x < a.val x + r / 2 := hj ⟨(he j).subset hw', hb⟩
    exact not_lt_of_ge hlt.le hgt
  have := mk_le_mk_of_subset hsub
  rw [mk_univ] at this
  exact this.trans ((mk_iUnion_le _).trans (mul_le_of_le hk hI
    (ciSup_le' fun j ↦ mk_le_aleph0.trans hk)))

/-- If the function space is σ-compact, closedness of the compact sets in the
ambient product makes the single-coordinate perturbations continuous. The space
is then discrete and a diagonal argument proves finiteness. -/
theorem finite_of_sigma [SigmaCompactSpace (CpSpace X)] : Finite X := by
  classical
  obtain ⟨i, a, -, r, hr, hsp⟩ :=
    spikes (compactCovering (CpSpace X)) exists_mem_compactCovering
  have hc := ((isCompact_compactCovering (CpSpace X) i).image continuous_subtypeVal).isClosed
  have : DiscreteTopology X := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    have hx := hc.closure_eq.subset (hsp x)
    obtain ⟨b, -, hb⟩ := hx
    have he : {x} = {y | a.val y + r / 2 < b.val y} := by
      ext y
      by_cases hy : y = x
      · subst y
        simpa [hb] using half_lt_self hr
      · simp [hb, hy, (half_pos hr).le]
    rw [he]
    exact isOpen_lt (a.property.add continuous_const) b.property
  by_contra hn
  have := not_finite_iff_infinite.mp hn
  let e := Infinite.natEmbedding X
  choose B hB using fun n ↦ ((isCompact_compactCovering (CpSpace X) n).image
    (continuous_eval (e n))).bddAbove
  let f : CpSpace X := ⟨extend e (fun n ↦ B n + 1) (fun _ ↦ 0), continuous_of_discreteTopology⟩
  obtain ⟨n, hn⟩ := exists_mem_compactCovering f
  have ht : f.val (e n) ≤ B n := hB n ⟨f, hn, rfl⟩
  exact one_pos.not_ge (show (1 : ℝ) ≤ 0 by simpa [f, e.injective.extend_apply] using ht)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0843
