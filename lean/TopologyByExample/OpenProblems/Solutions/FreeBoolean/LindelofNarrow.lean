/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Tactic.Group

/-!
# Countability lemmas for Lindelöf topological groups

This file collects the countability statements about a Lindelöf topological group `G` that feed
into Tkachenko's theorem that such a group is `ℝ`-factorizable.

* A Lindelöf group is `ω`-narrow: for every neighbourhood `U` of the identity, countably many
  translates of `U` cover `G` (`exists_countable_mul_cover`).
* For every neighbourhood `U` of the identity there are countably many open neighbourhoods `W` of
  the identity such that every conjugation `x ↦ g * x * g⁻¹` maps one of them into `U`
  (`exists_countable_conj_family`). Write `g = v * c` with `v` small and `c` in a countable set,
  and handle the conjugation by `c` first.
* A continuous real function on `G` has controlled oscillation on the translates of countably
  many neighbourhoods of the identity (`exists_countable_oscillation`).
* A Lindelöf group whose identity has a countable neighbourhood basis is second countable
  (`secondCountableTopology_of_lindelofSpace`): its right uniformity is countably generated, so it
  is pseudometrizable, and a Lindelöf pseudometrizable space is second countable.

The conjugation lemma is the argument of Guran's Theorem 3 for `ω`-narrow groups.

## References

* I. I. Guran, *On topological groups close to being Lindelöf*, Dokl. Akad. Nauk SSSR 256 (1981),
  1305–1307.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.FreeBoolean

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LindelofSpace G]

/-- A Lindelöf topological group is `ω`-narrow: for every neighbourhood `U` of the identity there
is a countable set `C` with `G = U * C`. -/
theorem exists_countable_mul_cover {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ C : Set G, C.Countable ∧ ∀ g : G, ∃ c ∈ C, g * c⁻¹ ∈ U := by
  obtain ⟨t, ht, hcov⟩ := LindelofSpace.elim_nhds_subcover
    (fun c : G => (fun x => x * c⁻¹) ⁻¹' U) fun c => by
      have h := (show Continuous fun x : G => x * c⁻¹ by fun_prop).tendsto c
      rw [mul_inv_cancel] at h
      exact h hU
  rw [Set.eq_univ_iff_forall] at hcov
  refine ⟨t, ht, fun g => ?_⟩
  obtain ⟨c, hc, h⟩ := mem_iUnion₂.1 (hcov g)
  exact ⟨c, hc, h⟩

/-- In a Lindelöf topological group, for every neighbourhood `U` of the identity there is a
countable family of open neighbourhoods of the identity such that each conjugation maps some
member of the family into `U`. -/
theorem exists_countable_conj_family {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ 𝒲 : Set (Set G), 𝒲.Countable ∧ (∀ W ∈ 𝒲, IsOpen W ∧ (1 : G) ∈ W) ∧
      ∀ g : G, ∃ W ∈ 𝒲, ∀ x ∈ W, g * x * g⁻¹ ∈ U := by
  obtain ⟨V₁, hV₁, hV₁U⟩ := exists_nhds_one_split hU
  obtain ⟨V₂, hV₂, hV₂V₁⟩ := exists_nhds_one_split hV₁
  have h1 : (1 : G) ∈ V₂ := mem_of_mem_nhds hV₂
  -- `V` is small enough that `a * b * c⁻¹ ∈ U` for all `a b c ∈ V`.
  set V : Set G := V₂ ∩ V₂⁻¹ with hVdef
  have hV : V ∈ 𝓝 (1 : G) := inter_mem hV₂ (inv_mem_nhds_one G hV₂)
  have hVU : ∀ a ∈ V, ∀ b ∈ V, ∀ c ∈ V, a * b * c⁻¹ ∈ U := by
    intro a ha b hb c hc
    refine hV₁U _ (hV₂V₁ a ha.1 b hb.1) _ ?_
    simpa using hV₂V₁ 1 h1 c⁻¹ (Set.mem_inv.1 hc.2)
  obtain ⟨C, hC, hCcov⟩ := exists_countable_mul_cover hV
  let W : G → Set G := fun c => (fun x => c * x * c⁻¹) ⁻¹' interior V
  refine ⟨W '' C, hC.image W, ?_, fun g => ?_⟩
  · rintro _ ⟨c, -, rfl⟩
    refine ⟨isOpen_interior.preimage (by fun_prop), ?_⟩
    simpa [W] using mem_interior_iff_mem_nhds.2 hV
  · obtain ⟨c, hc, hgc⟩ := hCcov g
    refine ⟨W c, mem_image_of_mem W hc, fun x hx => ?_⟩
    have hx' : c * x * c⁻¹ ∈ V := interior_subset hx
    have := hVU _ hgc _ hx' _ hgc
    have e : g * c⁻¹ * (c * x * c⁻¹) * (g * c⁻¹)⁻¹ = g * x * g⁻¹ := by group
    rwa [e] at this

/-- A continuous real function on a Lindelöf topological group has oscillation less than `ε` on
suitable translates of countably many open neighbourhoods of the identity: there is a countable
family `𝒱` of open neighbourhoods of the identity such that every `x` has some `V ∈ 𝒱` with
`|f (x * u) - f x| < ε` for all `u ∈ V`. -/
theorem exists_countable_oscillation {f : G → ℝ} (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    ∃ 𝒱 : Set (Set G), 𝒱.Countable ∧ (∀ V ∈ 𝒱, IsOpen V ∧ (1 : G) ∈ V) ∧
      ∀ x : G, ∃ V ∈ 𝒱, ∀ u ∈ V, dist (f (x * u)) (f x) < ε := by
  have hW : ∀ y : G, ∃ V : Set G, IsOpen V ∧ (1 : G) ∈ V ∧
      ∀ v ∈ V, ∀ w ∈ V, dist (f (y * (v * w))) (f y) < ε / 2 := by
    intro y
    have h1 : (fun w => f (y * w)) ⁻¹' Metric.ball (f y) (ε / 2) ∈ 𝓝 (1 : G) := by
      have h := (hf.comp (show Continuous fun w : G => y * w by fun_prop)).tendsto 1
      simp only [Function.comp_def, mul_one] at h
      exact h (Metric.ball_mem_nhds _ (half_pos hε))
    obtain ⟨V, hVo, hV1, hVV⟩ := exists_open_nhds_one_mul_subset h1
    exact ⟨V, hVo, hV1, fun v hv w hw => hVV (mul_mem_mul hv hw)⟩
  choose V hVo hV1 hV using hW
  obtain ⟨t, htc, hcov⟩ := LindelofSpace.elim_nhds_subcover
    (fun y : G => (fun x => y⁻¹ * x) ⁻¹' V y) fun y =>
      ((hVo y).preimage (by fun_prop)).mem_nhds (by simpa using hV1 y)
  rw [Set.eq_univ_iff_forall] at hcov
  refine ⟨V '' t, htc.image V, ?_, fun x => ?_⟩
  · rintro _ ⟨y, -, rfl⟩
    exact ⟨hVo y, hV1 y⟩
  · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (hcov x)
    refine ⟨V y, mem_image_of_mem V hy, fun u hu => ?_⟩
    have e1 := hV y _ hxy u hu
    have e2 := hV y _ hxy 1 (hV1 y)
    have h1 : y * (y⁻¹ * x * u) = x * u := by group
    have h2 : y * (y⁻¹ * x * 1) = x := by group
    rw [h1] at e1
    rw [h2] at e2
    calc dist (f (x * u)) (f x) ≤ dist (f (x * u)) (f y) + dist (f y) (f x) := dist_triangle _ _ _
      _ = dist (f (x * u)) (f y) + dist (f x) (f y) := by rw [dist_comm (f y)]
      _ < ε / 2 + ε / 2 := add_lt_add e1 e2
      _ = ε := add_halves ε

omit [LindelofSpace G] in
/-- A topological group whose identity has a countable neighbourhood basis is pseudometrizable
(its right uniformity is countably generated). -/
theorem pseudoMetrizableSpace_of_isCountablyGenerated [(𝓝 (1 : G)).IsCountablyGenerated] :
    PseudoMetrizableSpace G := by
  let := IsTopologicalGroup.rightUniformSpace G
  have : (uniformity G).IsCountablyGenerated := by
    rw [uniformity_eq_comap_nhds_one']
    infer_instance
  exact ⟨⟨_, rfl, this⟩⟩

/-- A Lindelöf topological group whose identity has a countable neighbourhood basis is second
countable. -/
theorem secondCountableTopology_of_lindelofSpace [(𝓝 (1 : G)).IsCountablyGenerated] :
    SecondCountableTopology G := by
  have := pseudoMetrizableSpace_of_isCountablyGenerated (G := G)
  infer_instance

end TopologyByExample.FreeBoolean
