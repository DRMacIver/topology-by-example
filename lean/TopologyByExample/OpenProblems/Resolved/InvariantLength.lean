/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Algebra.Group.Pointwise
import Mathlib.Topology.Metrizable.Uniformity

/-!
# Length functions on topological groups

A length function on a topological group is a continuous function `ν` with values in `[0, 1]` such
that `ν 1 = 0`, `ν g⁻¹ = ν g` and `ν (g * h) ≤ ν g + ν h`. It corresponds to the left invariant
pseudometric `ν (g⁻¹ * h)`. We show that for every countable family of neighbourhoods of the
identity there is a length function whose balls are small with respect to every member of the
family. This is the theorem of Birkhoff and Kakutani. The proof uses the metrization theorem for
uniform spaces with a countable base.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.InvariantLength

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- A continuous length function with values in `[0, 1]`. -/
structure IsLength (ν : G → ℝ) : Prop where
  /-- A length function is continuous. -/
  continuous : Continuous ν
  /-- The length of the identity is zero. -/
  one : ν 1 = 0
  /-- The length is invariant under inversion. -/
  inv (g : G) : ν g⁻¹ = ν g
  /-- The length is subadditive. -/
  mul_le (g h : G) : ν (g * h) ≤ ν g + ν h
  /-- The length is at most one. -/
  le_one (g : G) : ν g ≤ 1

namespace IsLength

variable {ν : G → ℝ} (hν : IsLength ν)
include hν

theorem nonneg (g : G) : 0 ≤ ν g := by
  have h := hν.mul_le g g⁻¹
  rw [mul_inv_cancel, hν.one, hν.inv] at h
  linarith

theorem comm (g h : G) : ν (g⁻¹ * h) = ν (h⁻¹ * g) := by
  rw [← hν.inv, mul_inv_rev, inv_inv]

theorem triangle (g h k : G) : ν (g⁻¹ * k) ≤ ν (g⁻¹ * h) + ν (h⁻¹ * k) := by
  have h1 := hν.mul_le (g⁻¹ * h) (h⁻¹ * k)
  rwa [mul_assoc, mul_inv_cancel_left] at h1

theorem abs_sub_le (g h : G) : |ν g - ν h| ≤ ν (g⁻¹ * h) := by
  have h1 := hν.mul_le g (g⁻¹ * h)
  have h2 := hν.mul_le h (h⁻¹ * g)
  rw [mul_inv_cancel_left] at h1 h2
  rw [← hν.comm] at h2
  exact abs_sub_le_iff.2 ⟨by linarith, by linarith⟩

/-- The elements of length zero form a subgroup. -/
def ker : Subgroup G where
  carrier := {g | ν g = 0}
  one_mem' := hν.one
  mul_mem' {g h} hg hh := le_antisymm ((hν.mul_le g h).trans_eq (by
    rw [show ν g = 0 from hg, show ν h = 0 from hh, add_zero])) (hν.nonneg _)
  inv_mem' {g} hg := (hν.inv g).trans hg

theorem mem_ker {g : G} : g ∈ hν.ker ↔ ν g = 0 := Iff.rfl

theorem isClosed_ker : IsClosed (hν.ker : Set G) :=
  isClosed_eq hν.continuous continuous_const

theorem ball_mem_nhds {δ : ℝ} (hδ : 0 < δ) : {g | ν g < δ} ∈ 𝓝 (1 : G) :=
  (isOpen_lt hν.continuous continuous_const).mem_nhds (by rwa [mem_ofPred_eq, hν.one])

end IsLength

variable [IsTopologicalGroup G]

private theorem exists_chain (U : ℕ → Set G) (hU : ∀ i, U i ∈ 𝓝 (1 : G)) :
    ∃ V : ℕ → Set G, (∀ n, V n ∈ 𝓝 (1 : G)) ∧ (∀ n, V n ⊆ U n) ∧ Antitone V ∧
      (∀ n, ∀ g ∈ V n, g⁻¹ ∈ V n) ∧ ∀ n, ∀ g ∈ V (n + 1), ∀ h ∈ V (n + 1), g * h ∈ V n := by
  have hstep (W : {W : Set G // W ∈ 𝓝 (1 : G)}) (n : ℕ) : ∃ W' : {W : Set G // W ∈ 𝓝 (1 : G)},
      W'.val ⊆ U n ∧ W'.val ⊆ W.val ∧ (∀ g ∈ W'.val, g⁻¹ ∈ W'.val) ∧
        ∀ g ∈ W'.val, ∀ h ∈ W'.val, g * h ∈ W.val := by
    obtain ⟨V, hV, -, hVi, hVm⟩ :=
      exists_closed_nhds_one_inv_eq_mul_subset (inter_mem W.property (hU n))
    have h1 : V ⊆ W.val ∩ U n := fun g hg ↦
      hVm (mem_mul.2 ⟨g, hg, 1, mem_of_mem_nhds hV, mul_one g⟩)
    exact ⟨⟨V, hV⟩, fun g hg ↦ (h1 hg).2, fun g hg ↦ (h1 hg).1,
      fun g hg ↦ by rwa [← Set.mem_inv, hVi], fun g hg h hh ↦ (hVm (mul_mem_mul hg hh)).1⟩
  choose next h1 h2 h3 h4 using hstep
  let V : ℕ → {W : Set G // W ∈ 𝓝 (1 : G)} :=
    fun n ↦ n.rec (next ⟨univ, univ_mem⟩ 0) fun n W ↦ next W (n + 1)
  refine ⟨fun n ↦ (V n).val, fun n ↦ (V n).property, fun n ↦ ?_,
    antitone_nat_of_succ_le fun n ↦ h2 (V n) (n + 1), fun n ↦ ?_, fun n ↦ h4 (V n) (n + 1)⟩
  · cases n with
    | zero => exact h1 _ _
    | succ n => exact h1 _ _
  · cases n with
    | zero => exact h3 _ _
    | succ n => exact h3 _ _

private theorem exists_isLength_nat (U : ℕ → Set G) (hU : ∀ i, U i ∈ 𝓝 (1 : G)) :
    ∃ ν : G → ℝ, IsLength ν ∧ ∀ i, ∃ δ > 0, ∀ g, ν g < δ → g ∈ U i := by
  obtain ⟨V, hV, hVU, hanti, hinv, hmul⟩ := exists_chain U hU
  let E (n : ℕ) : Set (G × G) := {p | p.1⁻¹ * p.2 ∈ V n}
  have hE : Antitone E := fun m n h p hp ↦ hanti h hp
  have hbasis : (⨅ n, 𝓟 (E n)).HasBasis (fun _ ↦ True) E :=
    hasBasis_iInf_principal (directed_of_isDirected_le hE)
  let c : UniformSpace.Core G :=
    { uniformity := ⨅ n, 𝓟 (E n)
      refl := le_iInf fun n ↦ principal_mono.2 fun p (hp : p.1 = p.2) ↦ by
        change p.1⁻¹ * p.2 ∈ V n
        rw [hp, inv_mul_cancel]
        exact mem_of_mem_nhds (hV n)
      symm := (hbasis.tendsto_iff hbasis).2 fun n _ ↦ ⟨n, trivial, fun p hp ↦ by
        change p.2⁻¹ * p.1 ∈ V n
        have h := hinv n _ hp
        rwa [mul_inv_rev, inv_inv] at h⟩
      comp := hbasis.ge_iff.2 fun n _ ↦ by
        refine mem_of_superset (mem_lift' (hbasis.mem_of_mem (i := n + 1) trivial)) ?_
        rintro ⟨x, z⟩ ⟨y, hxy, hyz⟩
        have h := hmul n _ hxy _ hyz
        change x⁻¹ * z ∈ V n
        rwa [mul_assoc, mul_inv_cancel_left] at h }
  let u : UniformSpace G := .ofCore c
  have hu : (uniformity G).HasBasis (fun _ ↦ True) E := hbasis
  have : (uniformity G).IsCountablyGenerated := hu.isCountablyGenerated
  let d : PseudoMetricSpace G := UniformSpace.pseudoMetricSpace G
  let ν (g : G) : ℝ := ⨆ x : G, min 1 (dist x (x * g))
  have hbdd (g : G) : BddAbove (range fun x : G ↦ min 1 (dist x (x * g))) :=
    ⟨1, forall_mem_range.2 fun x ↦ min_le_left _ _⟩
  have hle (g x : G) : min 1 (dist x (x * g)) ≤ ν g := le_ciSup (hbdd g) x
  have hnonneg (g : G) : 0 ≤ ν g := (le_min zero_le_one dist_nonneg).trans (hle g 1)
  have hsmall {ε : ℝ} (hε : 0 < ε) : ∃ n, ∀ g ∈ V n, ν g ≤ ε := by
    obtain ⟨n, -, hn⟩ := hu.mem_iff.1 (Metric.dist_mem_uniformity hε)
    refine ⟨n, fun g hg ↦ ciSup_le fun x ↦ (min_le_right _ _).trans (le_of_lt ?_)⟩
    refine @hn (x, x * g) ?_
    change x⁻¹ * (x * g) ∈ V n
    rwa [inv_mul_cancel_left]
  have hmul' (g h : G) : ν (g * h) ≤ ν g + ν h := ciSup_le fun x ↦ by
    have h1 := hle g x
    have h2 := hle h (x * g)
    have h3 := dist_triangle x (x * g) (x * g * h)
    rw [← mul_assoc]
    rcases min_choice 1 (dist x (x * g)) with h4 | h4 <;>
      rcases min_choice 1 (dist (x * g) (x * g * h)) with h5 | h5 <;> rw [h4] at h1 <;>
      rw [h5] at h2
    · exact (min_le_left _ _).trans (by linarith)
    · exact (min_le_left _ _).trans (by linarith [hnonneg h])
    · exact (min_le_left _ _).trans (by linarith [hnonneg g])
    · exact (min_le_right _ _).trans (by linarith)
  have hinv' (g : G) : ν g⁻¹ ≤ ν g := ciSup_le fun x ↦ by
    have h1 := hle g (x * g⁻¹)
    rwa [inv_mul_cancel_right, dist_comm] at h1
  have hinv'' (g : G) : ν g⁻¹ = ν g := (hinv' g).antisymm (by simpa using hinv' g⁻¹)
  have hone : ν 1 = 0 := by simp [ν]
  refine ⟨ν, ⟨?_, hone, hinv'', hmul', fun g ↦ ciSup_le fun x ↦ min_le_left _ _⟩, fun i ↦ ?_⟩
  · refine continuous_iff_continuousAt.2 fun g ↦ Metric.tendsto_nhds.2 fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := hsmall (half_pos hε)
    have h1 : ∀ᶠ h in 𝓝 g, g⁻¹ * h ∈ V n := by
      have h2 : Tendsto (fun h ↦ g⁻¹ * h) (𝓝 g) (𝓝 1) := by
        simpa using (continuous_const_mul g⁻¹).tendsto g
      exact h2 (hV n)
    filter_upwards [h1] with h hh
    have h3 := hn _ hh
    have h4 := hmul' g (g⁻¹ * h)
    have h5 := hmul' h (g⁻¹ * h)⁻¹
    rw [mul_inv_cancel_left] at h4
    rw [hinv'', mul_inv_rev, inv_inv, mul_inv_cancel_left] at h5
    rw [Real.dist_eq]
    exact abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩
  · obtain ⟨δ, hδ, h1⟩ := Metric.mem_uniformity_dist.1 (hu.mem_of_mem (i := i) trivial)
    refine ⟨min δ 1, lt_min hδ one_pos, fun g hg ↦ hVU i ?_⟩
    have h2 := (hle g 1).trans_lt hg
    rw [one_mul] at h2
    have h3 : dist 1 g < δ := by
      rcases min_lt_iff.1 (h2.trans_le (min_le_right _ _)) with h | h
      · exact (lt_irrefl _ h).elim
      · rcases min_choice 1 (dist 1 g) with h4 | h4
        · rw [min_eq_right h.le] at h4
          exact (h.ne h4).elim
        · rw [h4] at h2
          exact h2.trans_le (min_le_left _ _)
    have h4 : (1 : G)⁻¹ * g ∈ V i := h1 h3
    rwa [inv_one, one_mul] at h4

/-- For every countable family of neighbourhoods of the identity there is a length function with
small balls. -/
theorem exists_isLength {ι : Type*} [Countable ι] (U : ι → Set G) (hU : ∀ i, U i ∈ 𝓝 (1 : G)) :
    ∃ ν : G → ℝ, IsLength ν ∧ ∀ i, ∃ δ > 0, ∀ g, ν g < δ → g ∈ U i := by
  obtain ⟨f, hf⟩ := exists_injective_nat ι
  obtain ⟨ν, hν, h⟩ := exists_isLength_nat (fun n ↦ ⋂ i, ⋂ _ : f i = n, U i) fun n ↦ by
    by_cases hn : ∃ i, f i = n
    · obtain ⟨i, rfl⟩ := hn
      refine mem_of_superset (hU i) (subset_iInter₂ fun j hj ↦ ?_)
      rw [hf hj]
    · refine univ_mem' fun g ↦ mem_iInter₂.2 fun i hi ↦ (hn ⟨i, hi⟩).elim
  refine ⟨ν, hν, fun i ↦ ?_⟩
  obtain ⟨δ, hδ, h1⟩ := h (f i)
  exact ⟨δ, hδ, fun g hg ↦ mem_iInter₂.1 (h1 g hg) i rfl⟩

/-- Countably many length functions are dominated by one length function. -/
theorem exists_dominating {ι : Type*} [Countable ι] (ν : ι → G → ℝ) (hν : ∀ i, IsLength (ν i)) :
    ∃ μ : G → ℝ, IsLength μ ∧ ∀ i, ∀ ε > 0, ∃ δ > 0, ∀ g, μ g < δ → ν i g < ε := by
  obtain ⟨μ, hμ, h⟩ := exists_isLength (fun p : ι × ℕ ↦ {g | ν p.1 g < 1 / ((p.2 : ℝ) + 1)})
    fun p ↦ (hν p.1).ball_mem_nhds (by positivity)
  refine ⟨μ, hμ, fun i ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨δ, hδ, h1⟩ := h (i, n)
  exact ⟨δ, hδ, fun g hg ↦ (h1 g hg).trans hn⟩

end TopologyByExample.OpenProblems.Resolved.InvariantLength
