/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsUniversal
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.Universal
public import TopologyByExample.Forcing.Principles.Coding

/-!
# The meaning of the universal Baireness sentence in the universe

For each discrete alphabet, a coding of the alphabet induces codings of
branches, open sets and continuous tests. We transfer the Baire property
along these codings and then quantify over alphabets of arbitrary size.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel

open UniverseCode Set PiNat Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.CondensedTopology

/-- The full set-theoretic universe used to interpret the model predicates. -/
abbrev ambient := (Set.univ : Set ZFSet.{0})

/-- The universe code of Baire space, given by all functions from ω to ω. -/
abbrev reals := nat.maps nat

variable {ι : Type} {I : ZFSet.{0}} (e : UniverseCode ι I)

private theorem eval {α β : Type} {X Y : ZFSet.{0}} (c : UniverseCode α X)
    (d : UniverseCode β Y) (f : α → β) (x : α) :
    apply ((c.maps d).enc f) (c.enc x) = d.enc (f x) :=
  c.apply_graph d f x

private theorem same_iff {n : ℕ} {x y : ℕ → ι} :
    Same (nat.enc n) ((nat.maps e).enc x) ((nat.maps e).enc y) ↔ y ∈ cylinder x n := by
  unfold Same
  rw [all_mem_nat, mem_cylinder_iff]
  exact forall₂_congr fun i _ ↦ by rw [eval, eval, e.inj.eq_iff, eq_comm]

variable [TopologicalSpace ι] [DiscreteTopology ι]

private theorem cylinder_basis {S : Set (ℕ → ι)} {x : ℕ → ι} (hs : IsOpen S) (hx : x ∈ S) :
    ∃ n, cylinder x n ⊆ S := by
  obtain ⟨_, ⟨_, n, rfl⟩, h, hv⟩ :=
    (isTopologicalBasis_cylinders fun _ ↦ ι).exists_subset_of_mem_open hx hs
  exact ⟨n, by rwa [mem_cylinder_iff_eq.mp h]⟩

private theorem open_iff {S : Set (ℕ → ι)} :
    BranchOpen (funsIn ambient ZFSet.omega I) ((nat.maps e).pow.enc S) ↔ IsOpen S := by
  unfold BranchOpen
  simp only [(nat.maps e).all_iff, nat.ex_iff, same_iff]
  change (∀ x, (nat.maps e).enc x ∈ (nat.maps e).subsetCode S →
    ∃ n, ∀ y ∈ cylinder x n, (nat.maps e).enc y ∈ (nat.maps e).subsetCode S) ↔ _
  simp only [enc_mem]
  constructor
  · intro h
    refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    obtain ⟨n, hn⟩ := h x hx
    exact ⟨_, fun y hy ↦ hn y hy, isOpen_cylinder _ x n, self_mem_cylinder x n⟩
  intro h x hx
  obtain ⟨n, hn⟩ := cylinder_basis h hx
  exact ⟨n, fun _ hy ↦ hn hy⟩

private theorem dense_iff {S : Set (ℕ → ι)} :
    BranchDense (funsIn ambient ZFSet.omega I) ((nat.maps e).pow.enc S) ↔ Dense S := by
  unfold BranchDense
  simp only [(nat.maps e).all_iff, nat.all_iff, (nat.maps e).ex_iff, same_iff]
  change (∀ x n, ∃ y ∈ cylinder x n, (nat.maps e).enc y ∈ (nat.maps e).subsetCode S) ↔ _
  simp only [enc_mem]
  constructor
  · intro h
    apply dense_iff_inter_open.mpr
    rintro V hv ⟨x, hx⟩
    obtain ⟨n, hn⟩ := cylinder_basis hv hx
    obtain ⟨y, hy, hys⟩ := h x n
    exact ⟨y, hn hy, hys⟩
  exact fun h x n ↦ h.inter_open_nonempty _ (isOpen_cylinder _ x n)
    ⟨x, self_mem_cylinder _ _⟩

private theorem continuous_iff {f : (ℕ → ι) → ℕ → ℕ} :
    BranchContinuous (funsIn ambient ZFSet.omega I)
      (((nat.maps e).maps reals).enc f) ↔ Continuous f := by
  unfold BranchContinuous reals
  simp only [(nat.maps e).all_iff, nat.all_iff, nat.ex_iff, same_iff, eval, nat.inj.eq_iff]
  constructor
  · intro h
    apply continuous_pi
    intro i
    apply continuous_def.mpr
    intro S _
    refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    obtain ⟨n, hn⟩ := h x i
    exact ⟨cylinder x n, fun y hy ↦ show f y i ∈ S from (hn y hy) ▸
      (show f x i ∈ S from hx), isOpen_cylinder _ x n, self_mem_cylinder _ _⟩
  intro h x i
  have ho : IsOpen {y | f y i = f x i} :=
    (isOpen_discrete {f x i}).preimage ((continuous_apply i).comp h)
  obtain ⟨n, hn⟩ := cylinder_basis ho (show x ∈ _ from rfl)
  exact ⟨n, fun y hy ↦ (show f y i = f x i from hn hy).symm⟩

variable {A : Set (ℕ → ℕ)}

private theorem mem_pow {α : Type} {X : ZFSet.{0}} {c : UniverseCode α X} {S : Set α} {x : α} :
    c.enc x ∈ c.pow.enc S ↔ x ∈ S := c.enc_mem

private theorem approximates_iff {f : (ℕ → ι) → ℕ → ℕ}
    {O : Set (ℕ → ι)} {D : ℕ → Set (ℕ → ι)} :
    Approximates (funsIn ambient ZFSet.omega I) (((nat.maps e).maps reals).enc f)
      (reals.pow.enc A) ((nat.maps e).pow.enc O) ((nat.maps (nat.maps e).pow).enc D) ↔
    IsOpen O ∧ (∀ i, IsOpen (D i) ∧ Dense (D i)) ∧
      ∀ x, (∀ i, x ∈ D i) → (f x ∈ A ↔ x ∈ O) := by
  unfold Approximates
  simp only [open_iff, nat.all_iff, (nat.maps e).all_iff, eval, dense_iff, mem_pow]

private theorem baire_iff {f : (ℕ → ι) → ℕ → ℕ} :
    BaireIn ambient (funsIn ambient ZFSet.omega I)
      (((nat.maps e).maps reals).enc f) (reals.pow.enc A) ↔ BaireMeasurableSet (f ⁻¹' A) := by
  unfold BaireIn
  simp only [(nat.maps e).pow.ex_iff, (nat.maps (nat.maps e).pow).ex_iff, approximates_iff]
  constructor
  · rintro ⟨O, D, ho, hd, he⟩
    refine BaireMeasurableSet.iff_residualEq_isOpen.mpr ⟨O, ho, eventuallyEqSet_iff.mpr ?_⟩
    exact (eventually_countable_forall.mpr fun i ↦
      residual_of_dense_open (hd i).1 (hd i).2).mono he
  intro h
  obtain ⟨O, ho, he⟩ := h.residualEq_isOpen
  obtain ⟨D, hop, hd, hsub⟩ := DiscreteTests.residual_sequence (eventuallyEqSet_iff.mp he)
  exact ⟨O, D, ho, fun i ↦ ⟨hop i, hd i⟩, fun _ hx ↦ hsub (mem_iInter.mpr hx)⟩

include e in
/-- Transfer the tests for one alphabet along a coding of that alphabet. -/
theorem testsIn_iff :
    TestsIn ambient I (reals.pow.enc A) ↔ BairePreimagesFrom (ℕ → ι) A := by
  unfold TestsIn BairePreimagesFrom
  refine ((nat.maps e).maps reals).all_iff.trans (forall_congr' fun f ↦ ?_)
  exact imp_congr (continuous_iff e) (baire_iff e)

/-- The internal statement in the universe is exactly universal Baireness. -/
theorem universalIn_iff :
    UniversalIn ambient (reals.pow.enc A) ↔ IsTopologicallyUniversallyBaire A := by
  rw [topologicallyUniversallyBaire_iff_discrete]
  constructor
  · intro h ι _ _
    obtain ⟨I, ⟨e⟩⟩ := exists_code ι
    exact (testsIn_iff e).mp (h I (mem_univ _))
  intro h I _
  obtain ⟨ι, ⟨e⟩⟩ := exists_type I
  let : TopologicalSpace ι := ⊥
  have : DiscreteTopology ι := ⟨rfl⟩
  exact (testsIn_iff e).mpr (h ι)

theorem eventuallyLe_iff {x b : ℕ → ℕ} :
    EventuallyLe (reals.enc x) (reals.enc b) ↔ x ≤ᶠ[atTop] b := by
  unfold EventuallyLe reals
  simp only [nat.ex_iff, nat.all_iff, eval]
  exact (exists_congr fun n ↦ forall_congr' fun i ↦
    imp_congr zfNat_subset_iff zfNat_subset_iff).trans eventually_atTop.symm

theorem cut_code (A : Set (ℕ → ℕ)) (b : ℕ → ℕ) :
    cut (reals.pow.enc A) (reals.enc b) = reals.pow.enc (A ∩ {x | x ≤ᶠ[atTop] b}) := by
  ext z
  rw [cut, ZFSet.mem_sep]
  constructor
  · rintro ⟨hz, hle⟩
    obtain ⟨x, hx, rfl⟩ := reals.mem_subsetCode.mp hz
    exact mem_pow.mpr ⟨hx, eventuallyLe_iff.mp hle⟩
  intro hz
  obtain ⟨x, ⟨hx, hle⟩, rfl⟩ := reals.mem_subsetCode.mp hz
  exact ⟨mem_pow.mpr hx, eventuallyLe_iff.mpr hle⟩

/-- The internal local tests in the universe are exactly the compact Hausdorff tests. -/
theorem localIn_iff :
    LocalIn ambient (reals.pow.enc A) ↔ IsCompactHausdorffUniversallyBaire A := by
  rw [compactHausdorffUniversallyBaire_iff_eventuallyLE]
  exact reals.all_iff.trans (forall_congr' fun b ↦ by rw [cut_code, universalIn_iff])

/-- Globalization in the universe expresses the negative side of TBE-OP-11790. -/
theorem globalizationIn_iff :
    GlobalizationIn ambient ↔ ¬ CompactHausdorffBaireNotTopologicalBaire := by
  rw [compactHausdorffBaireNotTopologicalBaire_iff_nat]
  simp only [not_exists, not_and, not_not]
  constructor
  · intro h A ha
    exact universalIn_iff.mp (h _ (mem_univ _) (reals.subsetCode_subset A)
      (localIn_iff.mpr ha))
  intro h A _ hs ha
  obtain ⟨B, rfl⟩ := (reals.pow.mem_iff A).mp (mem_powersetIn_univ.mpr hs)
  exact universalIn_iff.mpr (h B (localIn_iff.mp ha))

end TopologyByExample.Forcing.UniversalBaire
