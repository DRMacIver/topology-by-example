/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Order.CompletePartialOrder
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer003`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp5064/Limit.lean
section _Consolidated_001

/-!
# Stabilization of successive supported homeomorphisms

A sequence of successive modifications on shrinking source and target neighborhoods has a
homeomorphic limit if the modifications agree outside those neighborhoods. Away from the
two distinguished points the limit is locally one of the finite-stage homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5064

variable {X : Type*} [TopologicalSpace X]

private structure MotionSequence (a b : X) where
  e : ℕ → X ≃ₜ X
  source : ℕ → Set X
  target : ℕ → Set X
  source_open : ∀ n, IsOpen (source n)
  target_open : ∀ n, IsOpen (target n)
  source_mem : ∀ n, a ∈ source n
  target_mem : ∀ n, b ∈ target n
  source_anti : Antitone source
  target_anti : Antitone target
  source_small : ∀ V ∈ 𝓝 a, ∃ n, source n ⊆ V
  target_small : ∀ V ∈ 𝓝 b, ∃ n, target n ⊆ V
  image_source : ∀ n, e n '' source n = target n
  image_source_next : ∀ n, e (n + 1) '' source n = target n
  eqOn_source_compl : ∀ n, EqOn (e (n + 1)) (e n) (source n)ᶜ

private theorem MotionSequence.notMem_source [T1Space X] {a b : X} (s : MotionSequence a b)
    {z : X} (hza : z ≠ a) : ∃ n, z ∉ s.source n := by
  obtain ⟨n, h⟩ := s.source_small ({z}ᶜ) (isClosed_singleton.isOpen_compl.mem_nhds
    (by simpa using hza.symm))
  exact ⟨n, fun hz ↦ h hz rfl⟩

private theorem MotionSequence.stage_eq {a b : X} (s : MotionSequence a b)
    {n m : ℕ} (hnm : n ≤ m) {z : X} (hz : z ∉ s.source n) : s.e m z = s.e n z := by
  induction m, hnm using Nat.le_induction with
  | base => rfl
  | succ k hnk ih =>
    exact (s.eqOn_source_compl k (fun h ↦ hz (s.source_anti hnk h))).trans ih

private theorem MotionSequence.stage_mapsTo {a b : X} (s : MotionSequence a b)
    {n m : ℕ} (hnm : n ≤ m) : MapsTo (s.e m) (s.source n) (s.target n) := by
  induction m, hnm using Nat.le_induction with
  | base => exact fun z hz ↦ s.image_source n ▸ mem_image_of_mem (s.e n) hz
  | succ k hnk ih =>
    intro z hz
    by_cases hzk : z ∈ s.source k
    · exact s.target_anti hnk (s.image_source_next k ▸ mem_image_of_mem (s.e (k + 1)) hzk)
    · rw [s.eqOn_source_compl k (show z ∈ (s.source k)ᶜ from hzk)]
      exact ih hz

private noncomputable def MotionSequence.limit [T1Space X] {a b : X}
    (s : MotionSequence a b) (z : X) : X := by
  classical
  exact if h : z = a then b else s.e ((s.notMem_source h).choose) z

private theorem MotionSequence.limit_at_source [T1Space X] {a b : X} (s : MotionSequence a b) :
    s.limit a = b := by
  classical
  simp [MotionSequence.limit]

private theorem MotionSequence.limit_eq_stage [T1Space X] {a b : X} (s : MotionSequence a b)
    {n : ℕ} {z : X} (hz : z ∉ s.source n) : s.limit z = s.e n z := by
  classical
  have hza : z ≠ a := fun he ↦ hz (he ▸ s.source_mem n)
  rw [MotionSequence.limit, dite_eq_right hza]
  let k := (s.notMem_source hza).choose
  have hzk : z ∉ s.source k := (s.notMem_source hza).choose_spec
  exact (s.stage_eq (le_max_right n k) hzk).symm.trans (s.stage_eq (le_max_left n k) hz)

private theorem MotionSequence.limit_mapsTo [T1Space X] {a b : X} (s : MotionSequence a b)
    (n : ℕ) : MapsTo s.limit (s.source n) (s.target n) := by
  intro z hz
  by_cases hza : z = a
  · rw [hza, s.limit_at_source]
    exact s.target_mem n
  · obtain ⟨m, hm⟩ := s.notMem_source hza
    have hm' : z ∉ s.source (max n m) := fun h ↦ hm (s.source_anti (le_max_right n m) h)
    rw [s.limit_eq_stage hm']
    exact s.stage_mapsTo (le_max_left n m) hz

private theorem MotionSequence.continuous_limit [T1Space X] [RegularSpace X] {a b : X}
    (s : MotionSequence a b) : Continuous s.limit := by
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  by_cases hza : z = a
  · subst z
    change Tendsto s.limit (𝓝 a) (𝓝 (s.limit a))
    rw [s.limit_at_source]
    intro V hV
    obtain ⟨n, hn⟩ := s.target_small V hV
    change s.limit ⁻¹' V ∈ 𝓝 a
    exact mem_of_superset ((s.source_open n).mem_nhds (s.source_mem n))
      ((s.limit_mapsTo n).mono_right hn)
  · obtain ⟨U, ⟨haU, hU⟩, hcU⟩ :=
      (hasBasis_opens_closure a).mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds
        (show a ∈ ({z} : Set X)ᶜ by simpa using fun he : a = z ↦ hza he.symm))
    obtain ⟨n, hn⟩ := s.source_small U (hU.mem_nhds haU)
    have hz : z ∈ (closure U)ᶜ := fun h ↦ hcU h rfl
    apply (s.e n).continuous.continuousAt.congr
    filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hz] with w hw
    exact (s.limit_eq_stage (fun h ↦ hw (subset_closure (hn h)))).symm

private def MotionSequence.symm {a b : X} (s : MotionSequence a b) : MotionSequence b a where
  e n := (s.e n).symm
  source := s.target
  target := s.source
  source_open := s.target_open
  target_open := s.source_open
  source_mem := s.target_mem
  target_mem := s.source_mem
  source_anti := s.target_anti
  target_anti := s.source_anti
  source_small := s.target_small
  target_small := s.source_small
  image_source n := by
    rw [← s.image_source n, image_image]
    simp
  image_source_next n := by
    rw [← s.image_source_next n, image_image]
    simp
  eqOn_source_compl n z hz := by
    have hpre : (s.e n).symm z ∉ s.source n := fun h ↦
      hz (s.image_source n ▸ ⟨_, h, (s.e n).apply_symm_apply z⟩)
    apply (s.e (n + 1)).injective
    rw [(s.e (n + 1)).apply_symm_apply,
      s.eqOn_source_compl n (show (s.e n).symm z ∈ (s.source n)ᶜ from hpre),
      (s.e n).apply_symm_apply]

private theorem MotionSequence.limit_left_inv [T1Space X] {a b : X} (s : MotionSequence a b) :
    Function.LeftInverse s.symm.limit s.limit := by
  intro z
  by_cases hza : z = a
  · rw [hza, s.limit_at_source, s.symm.limit_at_source]
  · obtain ⟨n, hn⟩ := s.notMem_source hza
    have hne : s.e n z ∉ s.symm.source n := by
      change s.e n z ∉ s.target n
      rw [← s.image_source n]
      rintro ⟨w, hw, he⟩
      exact hn ((s.e n).injective he ▸ hw)
    rw [s.limit_eq_stage hn, s.symm.limit_eq_stage hne]
    exact (s.e n).symm_apply_apply z

private noncomputable def MotionSequence.limitHomeomorph [T1Space X] [RegularSpace X]
    {a b : X} (s : MotionSequence a b) : X ≃ₜ X where
  toFun := s.limit
  invFun := s.symm.limit
  left_inv := s.limit_left_inv
  right_inv := s.symm.limit_left_inv
  continuous_toFun := s.continuous_limit
  continuous_invFun := s.symm.continuous_limit


private structure MotionStage (B : Set (Set X)) (P : Set X) (a b : X) where
  e : X ≃ₜ X
  V : Set X
  V_mem : V ∈ B
  a_mem : e a ∈ V
  b_mem : b ∈ V
  invariant : ∀ x, x ∈ P ↔ e x ∈ P

private theorem image_eq_of_supported (e : X ≃ₜ X) {V : Set X}
    (h : ∀ z ∉ V, e z = z) : e '' V = V := by
  ext z
  constructor
  · rintro ⟨x, hx, rfl⟩
    by_contra hn
    exact hn (e.injective (h _ hn).symm ▸ hx)
  · intro hz
    refine ⟨e.symm z, ?_, e.apply_symm_apply _⟩
    by_contra hn
    exact hn ((h _ hn).symm ▸ (e.apply_symm_apply z).symm ▸ hz)

private theorem exists_motion_step {B : Set (Set X)} {S : Set (X ≃ₜ X)} {P : Set X}
    (hB : IsTopologicalBasis B)
    (hS : ∀ U ∈ B, ∀ L ∈ B, ∀ M ∈ B, L ⊆ U → M ⊆ U →
      ∀ a ∈ L, ∀ b ∈ M, ∃ f ∈ S, ∃ V ∈ B, f a ∈ V ∧ b ∈ V ∧
        V ⊆ M ∧ f ⁻¹' V ⊆ L ∧ ∀ z ∉ U, f z = z)
    (hinv : ∀ f ∈ S, ∀ z, z ∈ P ↔ f z ∈ P)
    {a b : X} (d : MotionStage B P a b) {A T : Set X}
    (hA : IsOpen A) (hT : IsOpen T) (ha : a ∈ A) (hb : b ∈ T) :
    ∃ d' : MotionStage B P a b, d'.V ⊆ d.V ∧ d'.e ⁻¹' d'.V ⊆ d.e ⁻¹' d.V ∧
      d'.e ⁻¹' d'.V ⊆ A ∧ d'.V ⊆ T ∧
      d'.e '' (d.e ⁻¹' d.V) = d.V ∧ EqOn d'.e d.e (d.e ⁻¹' d.V)ᶜ := by
  have hV := hB.isOpen d.V_mem
  obtain ⟨L, hLB, haL, hL⟩ := hB.exists_subset_of_mem_open
    (show d.e a ∈ d.V ∩ d.e '' A from ⟨d.a_mem, mem_image_of_mem _ ha⟩)
    (hV.inter (d.e.isOpenMap _ hA))
  obtain ⟨M, hMB, hbM, hM⟩ := hB.exists_subset_of_mem_open
    (show b ∈ d.V ∩ T from ⟨d.b_mem, hb⟩) (hV.inter hT)
  obtain ⟨f, hf, V, hVB, haV, hbV, hVM, hfL, hfix⟩ :=
    hS d.V d.V_mem L hLB M hMB (fun _ hx ↦ (hL hx).1) (fun _ hx ↦ (hM hx).1)
      (d.e a) haL b hbM
  let d' : MotionStage B P a b :=
    ⟨d.e.trans f, V, hVB, haV, hbV, fun z ↦ (d.invariant z).trans (hinv f hf (d.e z))⟩
  refine ⟨d', fun _ hz ↦ (hM (hVM hz)).1, fun _ hz ↦ (hL (hfL hz)).1, ?_,
    fun _ hz ↦ (hM (hVM hz)).2, ?_, fun z hz ↦ hfix (d.e z) hz⟩
  · intro z hz
    obtain ⟨w, hw, he⟩ := (hL (hfL hz)).2
    exact d.e.injective he ▸ hw
  · change (f ∘ d.e) '' (d.e ⁻¹' d.V) = _
    rw [Set.image_comp, d.e.image_preimage]
    exact image_eq_of_supported f hfix

/-- A subspace invariant under the countable supported motions is strongly locally homogeneous.
Successive motions stabilize at all points except the designated source and target. -/
theorem stronglyLocallyHomogeneousSpace_of_invariant_motions {Y : Type*} [MetricSpace Y]
    {B : Set (Set Y)} {S : Set (Y ≃ₜ Y)} {P : Set Y} (hB : IsTopologicalBasis B)
    (hS : ∀ U ∈ B, ∀ L ∈ B, ∀ M ∈ B, L ⊆ U → M ⊆ U →
      ∀ a ∈ L, ∀ b ∈ M, ∃ f ∈ S, ∃ V ∈ B, f a ∈ V ∧ b ∈ V ∧
        V ⊆ M ∧ f ⁻¹' V ⊆ L ∧ ∀ z ∉ U, f z = z)
    (hinv : ∀ f ∈ S, ∀ z, z ∈ P ↔ f z ∈ P) : StronglyLocallyHomogeneousSpace P := by
  classical
  refine ⟨fun x W hW hx ↦ ?_⟩
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hW
  obtain ⟨U, hUB, hxU, hUO⟩ := hB.exists_subset_of_mem_open hx hO
  refine ⟨Subtype.val ⁻¹' U, (hB.isOpen hUB).preimage continuous_subtypeVal, hxU,
    preimage_mono hUO, fun a ha b hb ↦ ?_⟩
  let d₀ : MotionStage B P a.val b.val := ⟨Homeomorph.refl Y, U, hUB, ha, hb, fun _ ↦ Iff.rfl⟩
  let r (n : ℕ) : ℝ := 1 / (↑n + 1)
  have hr (n : ℕ) : 0 < r n := by positivity
  have hstep (n : ℕ) (d : MotionStage B P a.val b.val) :=
    exists_motion_step hB hS hinv d
      (A := Metric.ball a.val (r n)) (T := Metric.ball b.val (r n))
      Metric.isOpen_ball Metric.isOpen_ball (Metric.mem_ball_self (hr n))
      (Metric.mem_ball_self (hr n))
  let d : ℕ → MotionStage B P a.val b.val :=
    Nat.rec d₀ (fun n dn ↦ (hstep n dn).choose)
  have hsucc (n : ℕ) := (hstep n (d n)).choose_spec
  let s : MotionSequence a.val b.val :=
    { e := fun n ↦ (d n).e
      source := fun n ↦ (d n).e ⁻¹' (d n).V
      target := fun n ↦ (d n).V
      source_open := fun n ↦ (hB.isOpen (d n).V_mem).preimage (d n).e.continuous
      target_open := fun n ↦ hB.isOpen (d n).V_mem
      source_mem := fun n ↦ (d n).a_mem
      target_mem := fun n ↦ (d n).b_mem
      source_anti := antitone_nat_of_succ_le fun n ↦ (hsucc n).2.1
      target_anti := antitone_nat_of_succ_le fun n ↦ (hsucc n).1
      source_small := fun V hV ↦ by
        obtain ⟨n, _, hn⟩ := Metric.nhds_basis_ball_inv_nat_succ.mem_iff.mp hV
        exact ⟨n + 1, (hsucc n).2.2.1.trans hn⟩
      target_small := fun V hV ↦ by
        obtain ⟨n, _, hn⟩ := Metric.nhds_basis_ball_inv_nat_succ.mem_iff.mp hV
        exact ⟨n + 1, (hsucc n).2.2.2.1.trans hn⟩
      image_source := fun n ↦ (d n).e.image_preimage _
      image_source_next := fun n ↦ (hsucc n).2.2.2.2.1
      eqOn_source_compl := fun n ↦ (hsucc n).2.2.2.2.2 }
  have hpres : ∀ z, z ∈ P ↔ s.limitHomeomorph z ∈ P := by
    intro z
    by_cases hz : z = a.val
    · subst z
      change a.val ∈ P ↔ s.limit a.val ∈ P
      rw [s.limit_at_source]
      exact iff_of_true a.property b.property
    · obtain ⟨n, hn⟩ := s.notMem_source hz
      change z ∈ P ↔ s.limit z ∈ P
      rw [s.limit_eq_stage hn]
      exact (d n).invariant z
  refine ⟨s.limitHomeomorph.subtype hpres, ?_, fun z hz ↦ ?_⟩
  · apply Subtype.ext
    exact s.limit_at_source
  · apply Subtype.ext
    exact s.limit_eq_stage (n := 0) hz

end TopologyByExample.OpenProblems.Solutions.TbeOp5064

end

end _Consolidated_001
