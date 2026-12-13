/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0464.Move

/-!
# A continuous element of the Chu quasi-dual

On any three representations we can use a single modification of the identity. This gives all
the coherence identities. For continuity in a fixed dimension, use a finite family of disjoint
balls. The representations on which a given ball works form a closed set if we require
commutation on a fixed larger open neighborhood. On that set our function is an evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0464

open Set Metric Opit2Ch38To55

variable {m n k : ℕ}

private theorem small_ball (u : ThreeSphere) {U : Set ThreeSphere} (hu : u ∈ U) (ho : IsOpen U) :
    ∃ r : ℝ, 0 < r ∧ r < 1 ∧ closedBall u r ⊆ U := by
  obtain ⟨r, hr, hU⟩ := nhds_basis_closedBall.mem_iff.mp (ho.mem_nhds hu)
  exact ⟨min r (1 / 2), lt_min hr (by norm_num),
    lt_of_le_of_lt (min_le_right _ _) (by norm_num),
    (closedBall_subset_closedBall (min_le_left _ _)).trans hU⟩

/-- Three representations admit a common ball. -/
theorem common_ball (π : FinUnitaryRep G m) (ρ : FinUnitaryRep G n)
    (σ : FinUnitaryRep G k) :
    ∃ u r, Admissible π u r ∧ Admissible ρ u r ∧ Admissible σ u r := by
  have : Infinite ThreeSphere := sphere_infinite
  obtain ⟨u, hu⟩ :=
    ((finite_exceptional π).union ((finite_exceptional ρ).union (finite_exceptional σ)))
      |>.exists_notMem
  simp only [mem_union, exceptional, mem_ofPred, not_or, not_not] at hu
  obtain ⟨⟨U, ho, hu, hg⟩, ⟨V, hp, hv, hi⟩, ⟨W, hq, hw, hj⟩⟩ := hu
  obtain ⟨r, hr, hr', h⟩ := small_ball u
    (U := U ∩ (V ∩ W)) ⟨hu, hv, hw⟩ (ho.inter (hp.inter hq))
  exact ⟨u, r, ⟨hr, hr', U, ho, fun _ hx ↦ (h hx).1, hg⟩,
    ⟨hr, hr', V, hp, fun _ hx ↦ (h hx).2.1, hi⟩, hr, hr', W, hq, fun _ hx ↦ (h hx).2.2, hj⟩

private theorem continuous_at_element (g : G) :
    Continuous fun π : FinUnitaryRep G n ↦ π.val g :=
  (continuous_eval_const g).comp continuous_subtypeVal

private theorem closed_good (U : Set ThreeSphere) :
    IsClosed {π : FinUnitaryRep G n | Good π U} := by
  simp only [Good, ofPred_forall]
  exact isClosed_iInter fun a ↦ isClosed_iInter fun b ↦ isClosed_iInter fun _ ↦
    isClosed_iInter fun _ ↦ isClosed_eq (continuous_at_element (a * b))
      (continuous_at_element (b * a))


/-- Evaluate using any sufficiently small ball at a nonexceptional point. -/
def selected (π : FinUnitaryRep G n) : UnitaryMatrix n :=
  let u := (common_ball π π π).choose
  let r := (common_ball π π π).choose_spec.choose
  have h : Admissible π u r := (common_ball π π π).choose_spec.choose_spec.1
  π.val (bump u r h.1 h.2.1)

private theorem selected_eq (π : FinUnitaryRep G n) {u : ThreeSphere} {r : ℝ}
    (h : Admissible π u r) :
    selected π = π.val (bump u r h.1 h.2.1) :=
  move π (common_ball π π π).choose_spec.choose_spec.1 h

/-- Finite closed pasting of the evaluations. -/
theorem selected_continuous (n : ℕ) :
    Continuous (selected (n := n)) := by
  have : Infinite ThreeSphere := sphere_infinite
  obtain ⟨s, _, hs⟩ := (Set.infinite_univ (α := ThreeSphere)).exists_subset_card_eq
    (Module.finrank ℂ (Matrix (Fin n) (Fin n) ℂ) + 1)
  obtain ⟨U, ho, hd⟩ := s.finite_toSet.t2_separation
  refine continuous_iff_isClosed.mpr fun t ht ↦ ?_
  have e : selected ⁻¹' t = ⋃ x ∈ (s : Set ThreeSphere),
      {π | Good π (U x)} ∩ (selected ⁻¹' t) := by
    ext π
    simp only [mem_iUnion, mem_inter_iff, mem_ofPred, Finset.mem_coe]
    exact ⟨fun h ↦ by
      obtain ⟨x, hx, hg⟩ := exists_good π s U hd (by rw [hs]; exact Nat.lt_succ_self _)
      exact ⟨x, hx, hg, h⟩, by rintro ⟨_, _, _, h⟩; exact h⟩
  rw [e]
  apply s.finite_toSet.isClosed_biUnion
  intro x _
  obtain ⟨r, hr, hr', hx⟩ := small_ball x (ho x).1 (ho x).2
  have he : {π | Good π (U x)} ∩ (selected ⁻¹' t) =
      {π | Good π (U x)} ∩ ((fun π : FinUnitaryRep G n ↦ π.val (bump x r hr hr')) ⁻¹' t) := by
    ext π
    simp only [mem_inter_iff, mem_ofPred, mem_preimage]
    exact and_congr_right fun h ↦ by
      rw [selected_eq π (show Admissible π x r from ⟨hr, hr', U x, (ho x).2, hx, h⟩)]
  rw [he]
  exact (closed_good _).inter (ht.preimage (continuous_at_element _))

/-- Simultaneous agreement on three representations. -/
theorem simultaneous (π : FinUnitaryRep G m) (ρ : FinUnitaryRep G n)
    (σ : FinUnitaryRep G k) :
    ∃ g : G, selected π = π.val g ∧ selected ρ = ρ.val g ∧ selected σ = σ.val g := by
  obtain ⟨u, r, hπ, hρ, hσ⟩ := common_ball π ρ σ
  exact ⟨bump u r hπ.1 hπ.2.1, selected_eq π hπ, selected_eq ρ hρ,
    selected_eq σ hσ⟩

/-- The value of a modification supported over any admissible ball. -/
def patch : ChuQuasiDual G := by
  refine ⟨fun n ↦ ⟨selected, selected_continuous n⟩, ?_, ?_, ?_⟩
  · intro n U π ρ h
    obtain ⟨g, hπ, hρ, _⟩ := simultaneous π ρ ρ
    simp only [ContinuousMap.coe_mk, hπ, hρ]
    exact h g
  · intro m n e π ρ σ h
    obtain ⟨g, hπ, hρ, hσ⟩ := simultaneous π ρ σ
    simp only [ContinuousMap.coe_mk, hπ, hρ, hσ]
    exact h g
  · intro m n e π ρ σ h
    obtain ⟨g, hπ, hρ, hσ⟩ := simultaneous π ρ σ
    simp only [ContinuousMap.coe_mk, hπ, hρ, hσ]
    exact h g

/-- At a point evaluation the modification can be made away from that point. -/
theorem patch_eval (π : FinUnitaryRep G n) (x : ThreeSphere) (f : ThreeSphere → UnitaryMatrix n)
    (h : ∀ g : G, π.val g = f (g.toMap x)) : patch.val n π = f x := by
  have : Infinite ThreeSphere := sphere_infinite
  obtain ⟨u, hu⟩ := (Set.finite_singleton x).exists_notMem
  obtain ⟨r, hr, hr', hb⟩ := small_ball u (U := {x}ᶜ) hu isClosed_singleton.isOpen_compl
  have hg : Good π {x}ᶜ := by
    intro a b ha _
    rw [h, h]
    simp [ha x (by simp)]
  have ha : Admissible π u r := ⟨hr, hr', _, isClosed_singleton.isOpen_compl, hb, hg⟩
  change selected π = f x
  rw [selected_eq π ha, h, bump_eq u r hr hr' x (fun hx ↦ hb hx rfl)]

end TopologyByExample.OpenProblems.Solutions.TbeOp0464
