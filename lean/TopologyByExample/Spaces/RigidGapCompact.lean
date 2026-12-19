/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidGapArms

/-!
# A compact bouquet of rigid squares

In the one-point compactification of the repeated sum each punctured arm
accumulates at infinity. Hence the whole space is connected, and infinity
is the unique point lacking a separable neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval OnePoint

namespace TopologyByExample.RepeatedBouquet

open PuncturedRigidSquareSum (puncture Fiber connected_fiber)

variable {n : ℕ}

private theorem uncountableI : Uncountable I := by
  rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_Icc_real zero_lt_one]
  exact Cardinal.aleph0_lt_continuum

private theorem not_separable_arms [NeZero n] : ¬ SeparableSpace (Arms n) := by
  intro h
  let := uncountableI
  let U (t : I) := range (@Sigma.mk (I × Fin n) (fun j ↦ Fiber j.1) (t, 0))
  have hd : Pairwise (Disjoint on U) := by
    intro i j hij
    apply disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨y, he⟩
    exact hij (congrArg (fun a : Arms n ↦ a.1.1) he.symm)
  exact not_countable (α := I) (hd.countable_of_isOpen_disjoint
    (fun _ ↦ isOpen_range_sigmaMk)
    (fun i ↦ ⟨_, (connected_fiber i).toNonempty.some, rfl⟩))

/-- The uncountably many disjoint open arms preclude separability. -/
theorem Chart.not_separable {Y : Type} [TopologicalSpace Y] [NeZero n] (c : Chart n Y) :
    ¬ SeparableSpace Y := fun _ ↦ not_separable_arms c.emb.separableSpace

/-- An infinite family of finite orbits is needed even for two copies of each arm. -/
theorem Chart.not_finitelyManyOrbits {Y : Type} [TopologicalSpace Y] [NeZero n]
    (c : Chart n Y) : ¬ FinitelyManyOrbitsSpace Y := by
  have : Infinite Y := by
    exact ⟨fun _ ↦ c.not_separable inferInstance⟩
  exact c.infinitelyManyOrbits

namespace Compact

/-- The one-point compactification of the repeated sum of punctured rigid squares. -/
abbrev Space (n : ℕ) := OnePoint (Arms n)

/-- Each punctured square is locally compact, so the compactification is Hausdorff. -/
theorem t2 (n : ℕ) : T2Space (Space n) := by
  let := RigidSquare.locallyCompactSpace
  let : ∀ j : I × Fin n, LocallyCompactSpace (Fiber j.1) :=
    fun _ ↦ isOpen_compl_singleton.locallyCompactSpace
  have : WeaklyLocallyCompactSpace (Arms n) := by
    constructor
    rintro ⟨j, x⟩
    obtain ⟨K, hK, hx⟩ := exists_compact_mem_nhds x
    exact ⟨Sigma.mk j '' K, hK.image continuous_sigmaMk, isOpenMap_sigmaMk.image_mem_nhds hx⟩
  infer_instance

private def piece (j : I × Fin n) : Fiber j.1 → Space n :=
  fun x ↦ (⟨j, x⟩ : Arms n)

private theorem piece_continuous (j : I × Fin n) : Continuous (piece j) :=
  continuous_coe.comp (continuous_sigmaMk (i := j) («σ» := fun s : I × Fin n ↦ Fiber s.1))

private theorem piece_open (j : I × Fin n) : IsOpen (range (piece j)) := by
  change IsOpen (range (((↑) : Arms n → Space n) ∘ (Sigma.mk j)))
  rw [range_comp]
  exact isOpenEmbedding_coe.isOpenMap _ isOpen_range_sigmaMk

private theorem reaches (j : I × Fin n) : ∞ ∈ closure (range (piece j)) := by
  rw [mem_closure_iff]
  intro U hu hU
  by_contra h
  let J := @Sigma.mk _ (fun s : I × Fin n ↦ Fiber s.1) j
  have hk : IsCompact (range J) := by
    apply ((isOpen_iff_of_mem hU).mp hu).2.of_isClosed_subset isClosed_range_sigmaMk
    rintro _ ⟨x, rfl⟩ h'
    exact h ⟨piece j x, h', x, rfl⟩
  have hcomp : CompactSpace (Fiber j.1) := by
    rw [← isCompact_univ_iff, (show IsEmbedding J from IsEmbedding.sigmaMk).isCompact_iff,
      image_univ]
    exact hk
  have hclosed : IsClosed ({puncture j.1}ᶜ : Set RigidSquare) :=
    (isCompact_iff_compactSpace.mpr hcomp).isClosed
  exact RigidSquare.not_hasIsolatedPoint ⟨_, isClosed_compl_iff.mp hclosed⟩

/-- Every punctured square is connected and its closure contains infinity. -/
theorem preconnected (n : ℕ) : PreconnectedSpace (Space n) := by
  constructor
  apply isPreconnected_of_forall ∞
  intro y _
  induction y using OnePoint.rec with
  | infty => exact ⟨{∞}, subset_univ _, rfl, rfl, isPreconnected_singleton⟩
  | coe a =>
    obtain ⟨j, x⟩ := a
    let := connected_fiber j.1
    exact ⟨closure (range (piece j)), subset_univ _, reaches j,
      subset_closure ⟨x, rfl⟩, (isPreconnected_range (piece_continuous j)).closure⟩

/-- Infinity is the only point without a separable neighbourhood. -/
theorem fixes [NeZero n] (h : Space n ≃ₜ Space n) : h ∞ = ∞ := by
  let := uncountableI
  let := RigidSquare.secondCountableTopology
  by_contra he
  obtain ⟨⟨j, x⟩, hx⟩ := ne_infty_iff_exists.mp he
  let U (i : I) := (h.symm ∘ piece j) ⁻¹' range (piece (i, (0 : Fin n)))
  have ho (i) : IsOpen (U i) :=
    (piece_open _).preimage (h.symm.continuous.comp (piece_continuous _))
  have hd : Pairwise (Disjoint on U) := by
    intro i k hik
    apply Disjoint.preimage
    apply disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨y, hy⟩
    exact hik (congrArg (fun z : Arms n ↦ z.1.1) (coe_injective hy.symm))
  have hn (i) : (U i).Nonempty := by
    have hm : ∞ ∈ h ⁻¹' range (piece j) := ⟨x, hx⟩
    obtain ⟨_, ⟨z, hz⟩, y, rfl⟩ := mem_closure_iff.mp (reaches (i, (0 : Fin n))) _
      ((piece_open j).preimage h.continuous) hm
    refine ⟨z, y, ?_⟩
    exact (h.symm_apply_eq.mpr hz).symm
  exact not_countable (α := I) (hd.countable_of_isOpen_disjoint ho hn)

/-- The group acts on punctured arms by independent permutations of equal copies. -/
def chart (n : ℕ) [NeZero n] : Chart n (Space n) where
  centre := ∞
  incl := (↑)
  emb := isOpenEmbedding_coe
  cover := by rw [← compl_range_coe, compl_compl]
  fixes := fixes
  extend π := ⟨(permute π).onePointCongr, fun _ ↦ rfl⟩

end Compact

end TopologyByExample.RepeatedBouquet
