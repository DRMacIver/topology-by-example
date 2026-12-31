/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Theorems.Banach.Universal.UniversalGroup
import TopologyByExample.Cardinals.ProductWeight
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.SparseTwin049
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A universal ℝ-factorizable group of weight ℵ₁

Take the ℵ₁ power of the compact-open homeomorphism group of the
Hilbert cube. The product is separable. A continuous real function
depends on countably many coordinates by considering continuity at
a countable dense set. For universality use Uspenskij's theorem on
the second countable factors that detect neighbourhoods of the identity.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.UniversalFactor

open ArhangelskiiTkachenkoGroups2 Solutions.CompactAbelian

open TopologicalSpace
open Cardinal hiding univ

variable {I A : Type} [TopologicalSpace A]

private theorem supports {f : (I → A) → ℝ} (hf : Continuous f) (x : I → A) :
    ∃ S : Set I, S.Countable ∧ ∀ y, (∀ i ∈ S, y i = x i) → f y = f x := by
  have step (n : ℕ) : ∃ S : Set I, S.Finite ∧ ∀ y, (∀ i ∈ S, y i = x i) →
      dist (f y) (f x) < 1 / ((n : ℝ) + 1) := by
    have hk : f ⁻¹' Metric.ball (f x) (1 / (n + 1 : ℝ)) ∈ 𝓝 x :=
      hf.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by positivity))
    rw [nhds_pi] at hk
    obtain ⟨S, hc, U, hu, hs⟩ := Filter.mem_pi.mp hk
    exact ⟨S, hc, fun y h ↦ hs fun i hi ↦ by
      rw [h i hi]
      exact mem_of_mem_nhds (hu i)⟩
  choose S hs hd using step
  refine ⟨⋃ n, S n, countable_iUnion fun i ↦ (hs i).countable, fun y h ↦ ?_⟩
  apply dist_eq_zero.mp
  apply le_antisymm _ dist_nonneg
  exact ge_of_tendsto' (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)) fun n ↦
    (hd n y fun i hi ↦ h i (mem_iUnion.mpr ⟨n, hi⟩)).le

variable [Group A] [IsTopologicalGroup A] [T2Space A] [SecondCountableTopology A]

/-- The countable-coordinate projection can be taken as the factoring homomorphism. -/
public theorem power (hI : #I ≤ 𝔠) : RFactorizableGroup (I → A) := by
  classical
  have hJ : #I ≤ #(ℕ → Bool) := by simpa [mk_arrow] using hI
  obtain ⟨e⟩ := (le_def _ _).mp hJ
  have := separableSpace_pi_of_injective (H := A) e e.injective
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (I → A)
  have := hc.to_subtype
  intro f hf
  choose S hs he using fun d : D ↦ supports hf d.val
  let T := ⋃ d, S d
  have : Countable T := (countable_iUnion hs).to_subtype
  let p : (I → A) →* (T → A) :=
    { toFun := fun x i ↦ x i.val
      map_one' := rfl
      map_mul' := fun _ _ ↦ rfl }
  let u (z : T → A) (i : I) := if h : i ∈ T then z ⟨i, h⟩ else 1
  have hp : Continuous p := continuous_pi fun i ↦ continuous_apply i.val
  have hu : Continuous u := by
    refine continuous_pi fun i ↦ ?_
    by_cases hi : i ∈ T
    · simp only [u, dite_eq_left hi]
      exact continuous_apply _
    simpa only [u, dite_eq_right hi] using
      (continuous_const : Continuous (fun _ : T → A ↦ (1 : A)))
  refine ⟨T → A, inferInstance, inferInstance, p, f ∘ u, inferInstance, inferInstance,
    inferInstance, hp, ?_, hf.comp hu, fun x ↦ ?_⟩
  · exact fun z ↦ ⟨u z, funext fun i ↦ by simp [p, u, i.property]⟩
  apply show x ∈ {y | f y = (f ∘ u ∘ p) y} from
    closure_minimal _ (isClosed_eq hf (hf.comp (hu.comp hp))) (hd x)
  intro y hy
  apply Eq.symm
  apply he ⟨y, hy⟩
  intro i hi
  have h : i ∈ T := mem_iUnion.mpr ⟨⟨y, hy⟩, hi⟩
  simp [p, u, h]

private def Universal (A : Type) [Group A] [TopologicalSpace A] : Prop :=
  ∀ (H : Type) [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    [T2Space H] [SecondCountableTopology H], ∃ e : H →* A, IsEmbedding e

variable {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H]

omit [T2Space A] [SecondCountableTopology A] [IsTopologicalGroup A] [T2Space H] in
private theorem factor (ha : Universal A) (hh : RFactorizableGroup H)
    (V : Set H) (ho : IsOpen V) : ∃ p : H →* A, Continuous p ∧
      ((1 : H) ∈ V → ∃ W ∈ 𝓝 (1 : A), p ⁻¹' W ⊆ V) := by
  have : CompletelyRegularSpace H :=
    CompletelyRegularSpace.of_exists_uniformSpace ⟨IsTopologicalGroup.rightUniformSpace H, rfl⟩
  by_cases h : (1 : H) ∈ V
  · obtain ⟨f, hf, hz, hone⟩ := CompletelyRegularSpace.completely_regular_isOpen 1 V ho h
    obtain ⟨K, _, _, q, g, _, _, _, hq, -, hg, heg⟩ := hh
      (fun x ↦ (f x).val) hf.subtypeVal
    obtain ⟨e, he⟩ := ha K
    have ho' : g ⁻¹' ({1}ᶜ : Set ℝ) ∈ 𝓝 (1 : K) := by
      refine (isClosed_singleton.isOpen_compl.preimage hg).mem_nhds ?_
      have he' : g 1 = 0 := by simpa [hz] using (heg 1).symm
      simp [he']
    rw [he.isInducing.nhds_eq_comap, map_one] at ho'
    obtain ⟨W, hw, hs⟩ := mem_comap.mp ho'
    refine ⟨e.comp q, he.continuous.comp hq, fun _ ↦ ⟨W, hw, ?_⟩⟩
    intro x hx
    by_contra hn
    have h1 : f x = 1 := hone hn
    exact (hs (show q x ∈ e ⁻¹' W from hx)) (by rw [← heg, h1]; rfl)
  exact ⟨1, continuous_const, fun h' ↦ (h h').elim⟩

omit [T2Space A] [SecondCountableTopology A] in
private theorem embedding (ha : Universal A) (hh : RFactorizableGroup H)
    (hw : topWeight H = #I) : ∃ p : H →* (I → A), IsEmbedding p := by
  have hn : {κ : Cardinal.{0} | ∃ B : Set (Set H), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
    ⟨_, _, isTopologicalBasis_opens, rfl⟩
  obtain ⟨B, hb, hcard⟩ := csInf_mem hn
  obtain ⟨e⟩ := Cardinal.eq.mp (hcard.trans hw)
  choose p hp hs using fun i : I ↦ factor ha hh (e.symm i).val (hb.isOpen (e.symm i).property)
  let q : H →* (I → A) := MonoidHom.pi p
  have hq : Continuous q := continuous_pi hp
  refine ⟨q, IsInducing.isEmbedding (IsTopologicalGroup.isInducing_iff_nhds_one.mpr
    (le_antisymm (map_le_iff_le_comap.mp ?_) ?_))⟩
  · simpa [Tendsto] using hq.tendsto (1 : H)
  intro U hu
  obtain ⟨V, hv, ho, hs'⟩ := hb.mem_nhds_iff.mp hu
  obtain ⟨W, hw, h⟩ := hs (e ⟨V, hv⟩) (by simpa using ho)
  rw [Equiv.symm_apply_apply] at h
  exact mem_comap.mpr ⟨(fun z : I → A ↦ z (e ⟨V, hv⟩)) ⁻¹' W,
    (continuous_apply _).continuousAt.preimage_mem_nhds hw, h.trans hs'⟩

open TopologyByExample.Banach

attribute [local instance] homeomorphTopology isTopologicalGroup_homeomorph

private abbrev U := ((ℕ → unitInterval) ≃ₜ (ℕ → unitInterval))

/-- The ℵ₁ power of the universal second countable group works. -/
public theorem op2386 : UniversalRFactorizableGroupWeightAlephOne := by
  let J := (ℵ₁ : Cardinal.{0}).out
  have hj : #J = ℵ₁ := mk_out _
  have : Nonempty J := mk_ne_zero_iff.mp (hj.trans_ne (lt_trans aleph0_pos aleph0_lt_aleph_one).ne')
  have : PolishSpace U := polishSpace_homeomorph_hilbertCube
  have hu : Universal U := fun G _ _ _ _ _ ↦ exists_isEmbedding_homeomorph_hilbertCube G
  obtain ⟨e, he⟩ := hu (Multiplicative ℤ)
  have : Nontrivial U := he.injective.nontrivial
  refine ⟨J → U, inferInstance, inferInstance, inferInstance, inferInstance,
    power (hj.trans_le aleph_one_le_continuum), ?_, ?_⟩
  · have h₁ := Cardinals.weight_power J U
    have h₂ : topWeight U ≤ ℵ₀ :=
      lt_aleph_one_iff.mp (topWeight_lt_aleph_one_iff.mpr inferInstance)
    change max ℵ₀ (topWeight (J → U)) =
      max (lift (max ℵ₀ #J)) (lift (max ℵ₀ (topWeight U))) at h₁
    rw [lift_id, lift_id, hj, max_eq_right aleph0_lt_aleph_one.le,
      max_eq_left h₂, max_eq_left aleph0_lt_aleph_one.le] at h₁
    exact (max_eq_right (le_of_not_gt fun h ↦ aleph0_lt_aleph_one.ne
      ((max_eq_left h.le).symm.trans h₁))).symm.trans h₁
  intro G _ _ _ _ hg hw
  exact embedding hu hg (hw.trans hj.symm)

assert_standard_axioms op2386

end TopologyByExample.OpenProblems.Resolved.UniversalFactor
