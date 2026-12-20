/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedCoarseningCircles
public import TopologyByExample.Theorems.MarkedCoarseningReparametrize

/-!
# Classification of finite families of finitely marked circles

The counts of marks on the circles, up to permutation, completely determine
the homeomorphism type. This permits arbitrary placement of marks in both
fixed point criteria.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.MarkedCoarsening

variable {ι : Type*} [Finite ι] {A B : ι → Set Circle}

/-- Finiteness of the full set of marks on finitely many circles. -/
theorem finite_marks_of_finite (ha : ∀ i, (A i).Finite) : (marks A).Finite :=
  (finite_iUnion fun i ↦ (ha i).image (Prod.mk i)).subset
    fun p hp ↦ mem_iUnion.mpr ⟨p.1, p.2, hp, rfl⟩

variable [TopologicalSpace ι] [DiscreteTopology ι] [Nonempty ι]

omit [Finite ι] [Nonempty ι] in
private theorem matching_counts (f : ι × Circle ≃ₜ ι × Circle)
    (hf : ∀ x, f x ∈ marks B ↔ x ∈ marks A) :
    ∃ σ : Equiv.Perm ι, (∀ x, (f x).1 = σ x.1) ∧ ∀ i, (A i).ncard = (B (σ i)).ncard := by
  let σ : Equiv.Perm ι :=
    { toFun i := (f (i, 1)).1
      invFun j := (f.symm (j, 1)).1
      left_inv i := (component f.symm.continuous (f (i, 1)).1 1 (f (i, 1)).2).trans
        (congrArg Prod.fst (f.symm_apply_apply _))
      right_inv i := (component f.continuous (f.symm (i, 1)).1 1 (f.symm (i, 1)).2).trans
        (congrArg Prod.fst (f.apply_symm_apply _)) }
  refine ⟨σ, fun p ↦ component f.continuous p.1 p.2 1, fun i ↦ ?_⟩
  have he (z) : (f (i, z)).1 = σ i := component f.continuous i z 1
  apply BijOn.ncard_eq (f := fun z ↦ (f (i, z)).2)
  refine ⟨fun z hz ↦ ?_, fun z _ w _ h ↦ ?_, fun w hw ↦ ?_⟩
  · rw [← he z]
    exact (hf _).mpr hz
  · exact congrArg Prod.snd (f.injective (Prod.ext ((he z).trans (he w).symm) h))
  let p := f.symm (σ i, w)
  have hp : p.1 = i := (component f.symm.continuous (σ i) w 1).trans (σ.symm_apply_apply i)
  have heq : f (i, p.2) = (σ i, w) :=
    (congrArg f (show (i, p.2) = p from Prod.ext hp.symm rfl)).trans
      (f.apply_symm_apply _)
  exact ⟨p.2, (hf _).mp (heq.symm ▸ show (σ i, w) ∈ marks B from hw), congrArg Prod.snd heq⟩

omit [Nonempty ι] in
private theorem of_matching (ha : ∀ i, (A i).Finite) (hb : ∀ i, (B i).Finite)
    (σ : Equiv.Perm ι) (e : ι → Circle ≃ₜ Circle) (he : ∀ i, e i '' A i = B (σ i)) :
    ∃ g : MarkedCoarsening (marks A) ≃ₜ MarkedCoarsening (marks B),
      ∀ p, g (mk p) = mk (σ p.1, e p.1 p.2) := by
  let f : ι × Circle ≃ₜ ι × Circle :=
    { toFun p := (σ p.1, e p.1 p.2)
      invFun p := (σ.symm p.1, (e (σ.symm p.1)).symm p.2)
      left_inv := by rintro ⟨i, z⟩; simp
      right_inv := by rintro ⟨i, z⟩; simp
      continuous_toFun := continuous_prod_of_discrete_left.mpr fun i ↦
        (continuous_const (y := σ i)).prodMk (e i).continuous
      continuous_invFun := continuous_prod_of_discrete_left.mpr fun j ↦
        (continuous_const (y := σ.symm j)).prodMk (e (σ.symm j)).symm.continuous }
  refine ⟨coarsen f (fun p ↦ ?_), fun _ ↦ rfl⟩
  rw [(finite_marks_of_finite ha).isClosed.closure_eq,
    (finite_marks_of_finite hb).isClosed.closure_eq]
  change e p.1 p.2 ∈ B (σ p.1) ↔ p.2 ∈ A p.1
  rw [← he p.1, (e p.1).injective.mem_set_image]

omit [Nonempty ι] in
private theorem of_matching_counts (ha : ∀ i, (A i).Finite) (hb : ∀ i, (B i).Finite)
    (σ : Equiv.Perm ι) (h : ∀ i, (A i).ncard = (B (σ i)).ncard) :
    Nonempty (MarkedCoarsening (marks A) ≃ₜ MarkedCoarsening (marks B)) := by
  choose e he using fun i ↦ homeomorph_finite (ha i) (hb (σ i)) (h i)
  obtain ⟨g, _⟩ := of_matching ha hb σ e he
  exact ⟨g⟩

/-- Two finite markings on the same disjoint union of circles give homeomorphic
coarsenings exactly when a permutation matches the lists of mark counts. -/
theorem circles_homeomorphic_iff (ha : ∀ i, (A i).Finite) (hb : ∀ i, (B i).Finite) :
    Nonempty (MarkedCoarsening (marks A) ≃ₜ MarkedCoarsening (marks B)) ↔
      ∃ σ : Equiv.Perm ι, ∀ i, (A i).ncard = (B (σ i)).ncard := by
  have := not_countable_univ_iff.mp
    (large_circles (ι := ι) univ isOpen_univ univ_nonempty)
  have := kcSpace_of_t2Space (X := ι × Circle)
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := ι × Circle)
  have hg : ∀ p : ι × Circle, IsGδ ({p} : Set (ι × Circle)) := fun _ ↦ isClosed_singleton.isGδ
  refine ⟨fun h ↦ ?_, fun ⟨σ, hs⟩ ↦ of_matching_counts ha hb σ hs⟩
  obtain ⟨f, hf⟩ := (homeomorphic_iff hg hg).mp h
  rw [(finite_marks_of_finite ha).isClosed.closure_eq,
    (finite_marks_of_finite hb).isClosed.closure_eq] at hf
  obtain ⟨σ, _, hs⟩ := matching_counts f hf
  exact ⟨σ, hs⟩

/-- Fixed point criteria for arbitrary finite markings on disjoint circles. -/
theorem circles_fixed_iff (ha : ∀ i, (A i).Finite) :
    (FixedPointProperty (MarkedCoarsening (marks A)) ↔
      ∃ i, (A i).ncard = 1 ∧ ∀ j ≠ i, A j = ∅) ∧
    (HomeomorphismFixedPointProperty (MarkedCoarsening (marks A)) ↔
      ∃! i, (A i).ncard = 1) := by
  choose e he using fun i ↦ normalise (ha i)
  let B (i) := e i '' A i
  have hb (i) : (B i).Finite := (he i).finite
  have hc (i) : (A i).ncard = (B i).ncard :=
    (ncard_image_of_injective _ (e i).injective).symm
  obtain ⟨f⟩ := of_matching_counts ha hb (Equiv.refl _) hc
  have hs (i) : B i = {1} ↔ (A i).ncard = 1 := by
    rw [hc]
    refine ⟨fun h ↦ h ▸ ncard_singleton _, fun h ↦ ?_⟩
    obtain ⟨z, hz⟩ := ncard_eq_one.mp h
    have hm : (1 : Circle) ∈ B i :=
      (he i).one_mem (show (B i).Nonempty by rw [hz]; exact singleton_nonempty _)
    rw [hz] at hm
    exact hz.trans (congrArg singleton (Eq.symm hm))
  have h0 (i) : B i = ∅ ↔ A i = ∅ := by
    rw [← ncard_eq_zero (hb i), ← ncard_eq_zero (ha i), hc]
  rw [Homeomorph.fixedPointProperty_iff f, Homeomorph.homeomorphismFixedPointProperty_iff f,
    fixedPointProperty_iff (A := B) he, homeomorphismFixedPointProperty_iff (A := B) he]
  simp only [hs, h0, ExistsUnique, iff_self, and_self]

/-- Complete orbit criterion. The mark count on a point's circle and the
marked status of the point are the only invariants. -/
theorem orbit_iff (ha : ∀ i, (A i).Finite) (p q : ι × Circle) :
    (∃ e : MarkedCoarsening (marks A) ≃ₜ MarkedCoarsening (marks A), e (mk p) = mk q) ↔
      (A p.1).ncard = (A q.1).ncard ∧ (p ∈ marks A ↔ q ∈ marks A) := by
  classical
  constructor
  · rintro ⟨e, he⟩
    have := not_countable_univ_iff.mp
      (large_circles (ι := ι) univ isOpen_univ univ_nonempty)
    have := kcSpace_of_t2Space (X := ι × Circle)
    have := uniqueSequentialLimitsSpace_of_kcSpace (X := ι × Circle)
    have hg : ∀ x : ι × Circle, IsGδ ({x} : Set (ι × Circle)) :=
      fun _ ↦ isClosed_singleton.isGδ
    have hm := restore_closure hg hg e
    rw [(finite_marks_of_finite ha).isClosed.closure_eq] at hm
    obtain ⟨σ, hf, hc⟩ := matching_counts _ hm
    have hp : restore e p = q := congrArg val he
    rw [← hp, hf]
    exact ⟨hc _, (hm _).symm⟩
  rintro ⟨hc, hm⟩
  let σ : Equiv.Perm ι := Equiv.swap p.1 q.1
  have hσ : σ p.1 = q.1 := Equiv.swap_apply_left _ _
  have he (i) : ∃ e : Circle ≃ₜ Circle, e '' A i = A (σ i) ∧ (i = p.1 → e p.2 = q.2) := by
    by_cases hi : i = p.1
    · subst i
      rw [hσ]
      obtain ⟨e, h, h'⟩ := match_point (ha p.1) (ha q.1) hc
        (show p.2 ∈ A p.1 ↔ q.2 ∈ A q.1 from hm)
      exact ⟨e, h, fun _ ↦ h'⟩
    have h : (A i).ncard = (A (σ i)).ncard := by
      by_cases hq : i = q.1
      · subst i
        rw [show σ q.1 = p.1 from Equiv.swap_apply_right _ _]
        exact hc.symm
      rw [show σ i = i from Equiv.swap_apply_of_ne_of_ne hi hq]
    obtain ⟨e, he⟩ := homeomorph_finite (ha i) (ha _) h
    exact ⟨e, he, fun h ↦ (hi h).elim⟩
  choose e hf hp using he
  obtain ⟨g, hg⟩ := of_matching ha ha σ e hf
  exact ⟨g, (hg p).trans (congrArg mk (Prod.ext hσ (hp _ rfl)))⟩

/-- A finite marking on finitely many circles gives finitely many orbits. -/
theorem finitelyManyOrbits (ha : ∀ i, (A i).Finite) :
    FinitelyManyOrbitsSpace (MarkedCoarsening (marks A)) := by
  classical
  let Q := Quotient (homeoOrbitSetoid (MarkedCoarsening (marks A)))
  let f (x : Q) : ι × Bool := (x.out.val.1, decide (x.out.val ∈ marks A))
  refine ⟨Finite.of_injective f (fun x y h ↦ ?_)⟩
  have hi : x.out.val.1 = y.out.val.1 := congrArg (Prod.fst : ι × Bool → ι) h
  have hm : decide (x.out.val ∈ marks A) = decide (y.out.val ∈ marks A) := congrArg Prod.snd h
  have he := (orbit_iff ha x.out.val y.out.val).mpr ⟨by rw [hi], by simpa using hm⟩
  exact (Quotient.out_eq x).symm.trans ((Quotient.sound he).trans (Quotient.out_eq y))

/-- A nonempty finite marking of finitely many circles gives a nonopen orbit. -/
theorem not_openOrbits (ha : ∀ i, (A i).Finite) (hn : (marks A).Nonempty) :
    ¬ OpenOrbitsSpace (MarkedCoarsening (marks A)) := by
  intro ho
  obtain ⟨p, hp⟩ := hn
  apply large_circles _ (ho.out (mk p)).1 ⟨p, Homeomorph.refl _, rfl⟩
  exact (finite_marks_of_finite ha).countable.mono fun q h ↦ ((orbit_iff ha p q).mp h).2.mp hp

end TopologyByExample.MarkedCoarsening
