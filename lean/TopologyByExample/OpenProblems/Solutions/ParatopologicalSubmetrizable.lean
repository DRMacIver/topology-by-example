/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Theorems.Submetrizable

/-!
# First-countable Hausdorff paratopological groups are submetrizable

Let `G` be a group with a topology in which multiplication `G × G → G` is jointly continuous (a
paratopological group, `IsParatopologicalGroup`). For a set `U` put

`Q U = {(x, y) | a * x = y * b for some a, b ∈ U, and c * y = x * d for some c, d ∈ U}`

(`quasiRoelcke`). When `U` runs over the neighbourhoods of `1`, these relations form a base of a
uniformity on `G` (`uniformSpace`): they contain the diagonal and are symmetric, and if `V * V ⊆ U`
then `Q V ○ Q V ⊆ Q U`. Its topology is coarser than the topology of `G`
(`le_uniformSpace_toTopologicalSpace`), since `Q U [x]` contains the neighbourhood
`{y | y * x⁻¹ ∈ U ∧ x⁻¹ * y ∈ U}` of `x`. If `G` is Hausdorff the uniformity is separated, and if
`G` is first countable it is countably generated, so it is metrizable. Hence every first-countable
Hausdorff paratopological group is submetrizable (`submetrizableSpace`), and in particular
functionally Hausdorff.

The relations `Q U` are the quasi-Roelcke uniformity of T. Banakh and A. Ravsky, *Each regular
paratopological group is completely regular*, Proc. Amer. Math. Soc. 145 (2017), Theorem 4; the
submetrizability statement is their Corollary 8, and also Theorem 6.4 of T. Banakh and
A. Ravsky, *On the submetrizability number and `i`-weight of quasi-uniform spaces and
paratopological groups*, Topology Proc. 47 (2016).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped SetRel

namespace TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable

variable {G : Type*} [Group G]

/-- The quasi-Roelcke relation of a set `U` in a group: `x` and `y` are related when
`U * x` meets `y * U` and `U * y` meets `x * U`. -/
def quasiRoelcke (U : Set G) : SetRel G G :=
  {p | (∃ a ∈ U, ∃ b ∈ U, a * p.1 = p.2 * b) ∧ ∃ c ∈ U, ∃ d ∈ U, c * p.2 = p.1 * d}

/-- `quasiRoelcke` is monotone. -/
theorem quasiRoelcke_mono : Monotone (quasiRoelcke (G := G)) := by
  rintro U V hUV p ⟨⟨a, ha, b, hb, hab⟩, c, hc, d, hd, hcd⟩
  exact ⟨⟨a, hUV ha, b, hUV hb, hab⟩, c, hUV hc, d, hUV hd, hcd⟩

/-- If `1 ∈ U`, then `quasiRoelcke U` contains the diagonal. -/
theorem mk_mem_quasiRoelcke_self {U : Set G} (hU : (1 : G) ∈ U) (x : G) :
    (x, x) ∈ quasiRoelcke U :=
  ⟨⟨1, hU, 1, hU, by simp⟩, 1, hU, 1, hU, by simp⟩

/-- `quasiRoelcke U` is symmetric. -/
theorem swap_mem_quasiRoelcke {U : Set G} {p : G × G} (hp : p ∈ quasiRoelcke U) :
    p.swap ∈ quasiRoelcke U :=
  ⟨hp.2, hp.1⟩

/-- If `V * V ⊆ U`, then `quasiRoelcke V ○ quasiRoelcke V ⊆ quasiRoelcke U`. -/
theorem quasiRoelcke_comp_subset {U V : Set G} (hVU : ∀ a ∈ V, ∀ b ∈ V, a * b ∈ U) :
    quasiRoelcke V ○ quasiRoelcke V ⊆ quasiRoelcke U := by
  rintro ⟨x, z⟩ ⟨y, ⟨⟨a, ha, b, hb, hab⟩, a', ha', b', hb', hab'⟩,
    ⟨c, hc, d, hd, hcd⟩, c', hc', d', hd', hcd'⟩
  dsimp only at hab hab' hcd hcd'
  refine ⟨⟨c * a, hVU c hc a ha, d * b, hVU d hd b hb, ?_⟩,
    a' * c', hVU a' ha' c' hc', b' * d', hVU b' hb' d' hd', ?_⟩
  · rw [mul_assoc, hab, ← mul_assoc, hcd, mul_assoc]
  · rw [mul_assoc, hcd', ← mul_assoc, hab', mul_assoc]

variable [TopologicalSpace G] (hG : IsParatopologicalGroup G)
include hG

/-- Left translations of a paratopological group are continuous. -/
theorem continuous_mul_left' (g : G) : Continuous (g * ·) :=
  hG.comp (continuous_const.prodMk continuous_id)

/-- Right translations of a paratopological group are continuous. -/
theorem continuous_mul_right' (g : G) : Continuous (· * g) :=
  hG.comp (continuous_id.prodMk continuous_const)

/-- Every neighbourhood `U` of `1` contains `V * V` for some neighbourhood `V` of `1`. -/
theorem exists_mul_subset {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ V ∈ 𝓝 (1 : G), ∀ a ∈ V, ∀ b ∈ V, a * b ∈ U := by
  have h : Tendsto (fun p : G × G => p.1 * p.2) (𝓝 1 ×ˢ 𝓝 1) (𝓝 1) := by
    rw [← nhds_prod_eq]
    simpa using hG.tendsto ((1 : G), (1 : G))
  obtain ⟨V, hV, hVU⟩ := mem_prod_self_iff.1 (h hU)
  exact ⟨V, hV, fun a ha b hb => hVU (mk_mem_prod ha hb)⟩

/-- The relations `quasiRoelcke U`, `U ∈ 𝓝 1`, are the base of a uniformity. -/
def uniformCore : UniformSpace.Core G :=
  UniformSpace.Core.mk' ((𝓝 (1 : G)).lift' quasiRoelcke)
    (fun r hr x => by
      obtain ⟨U, hU, hUr⟩ := (mem_lift'_sets quasiRoelcke_mono).1 hr
      exact hUr (mk_mem_quasiRoelcke_self (mem_of_mem_nhds hU) x))
    (fun r hr => by
      obtain ⟨U, hU, hUr⟩ := (mem_lift'_sets quasiRoelcke_mono).1 hr
      exact mem_of_superset (mem_lift' hU) fun p hp => hUr (swap_mem_quasiRoelcke hp))
    (fun r hr => by
      obtain ⟨U, hU, hUr⟩ := (mem_lift'_sets quasiRoelcke_mono).1 hr
      obtain ⟨V, hV, hVU⟩ := exists_mul_subset hG hU
      exact ⟨quasiRoelcke V, mem_lift' hV, (quasiRoelcke_comp_subset hVU).trans hUr⟩)

/-- The quasi-Roelcke uniform structure of a paratopological group. -/
abbrev uniformSpace : UniformSpace G :=
  UniformSpace.ofCore (uniformCore hG)

/-- The quasi-Roelcke uniformity is generated by the `quasiRoelcke U`, `U ∈ 𝓝 1`. -/
theorem uniformity_uniformSpace :
    @uniformity G (uniformSpace hG) = (𝓝 (1 : G)).lift' quasiRoelcke :=
  rfl

/-- For a neighbourhood `U` of `1`, the points related to `x` by `quasiRoelcke U` form a
neighbourhood of `x`. -/
theorem preimage_mk_quasiRoelcke_mem_nhds {U : Set G} (hU : U ∈ 𝓝 (1 : G)) (x : G) :
    Prod.mk x ⁻¹' quasiRoelcke U ∈ 𝓝 x := by
  have h1 : (fun y => y * x⁻¹) ⁻¹' U ∈ 𝓝 x :=
    (continuous_mul_right' hG x⁻¹).continuousAt.preimage_mem_nhds (by simpa using hU)
  have h2 : (fun y => x⁻¹ * y) ⁻¹' U ∈ 𝓝 x :=
    (continuous_mul_left' hG x⁻¹).continuousAt.preimage_mem_nhds (by simpa using hU)
  have h1U : (1 : G) ∈ U := mem_of_mem_nhds hU
  filter_upwards [h1, h2] with y hy1 hy2
  exact ⟨⟨y * x⁻¹, hy1, 1, h1U, by simp⟩, 1, h1U, x⁻¹ * y, hy2, by simp⟩

/-- The quasi-Roelcke topology is coarser than the topology of the group. -/
theorem le_uniformSpace_toTopologicalSpace :
    ‹TopologicalSpace G› ≤ (uniformSpace hG).toTopologicalSpace := by
  rw [le_iff_nhds]
  intro x s hs
  rw [UniformSpace.Core.nhds_toTopologicalSpace] at hs
  obtain ⟨r, hr, hrs⟩ := mem_comap.1 hs
  obtain ⟨U, hU, hUr⟩ := (mem_lift'_sets quasiRoelcke_mono).1 hr
  exact mem_of_superset (preimage_mk_quasiRoelcke_mem_nhds hG hU x)
    ((preimage_mono hUr).trans hrs)

/-- In a Hausdorff paratopological group the quasi-Roelcke uniformity is separated. -/
theorem t0Space_uniformSpace [T2Space G] :
    @T0Space G (uniformSpace hG).toTopologicalSpace := by
  rw [@t0Space_iff_uniformity' G (uniformSpace hG)]
  intro x y hxy
  obtain ⟨A, B, hA, hB, hxA, hyB, hAB⟩ := t2_separation hxy
  have hUx : (fun u => u * x) ⁻¹' A ∈ 𝓝 (1 : G) :=
    (continuous_mul_right' hG x).continuousAt.preimage_mem_nhds
      (by simpa using hA.mem_nhds hxA)
  have hUy : (fun u => y * u) ⁻¹' B ∈ 𝓝 (1 : G) :=
    (continuous_mul_left' hG y).continuousAt.preimage_mem_nhds
      (by simpa using hB.mem_nhds hyB)
  refine ⟨quasiRoelcke ((fun u => u * x) ⁻¹' A ∩ (fun u => y * u) ⁻¹' B),
    mem_lift' (inter_mem hUx hUy), ?_⟩
  rintro ⟨⟨a, ha, b, hb, hab⟩, -⟩
  have haA : a * x ∈ A := ha.1
  have hbB : y * b ∈ B := hb.2
  rw [hab] at haA
  exact hAB.le_bot ⟨haA, hbB⟩

/-- In a first-countable paratopological group the quasi-Roelcke uniformity is countably
generated. -/
theorem isCountablyGenerated_uniformity [FirstCountableTopology G] :
    (@uniformity G (uniformSpace hG)).IsCountablyGenerated := by
  obtain ⟨u, hu⟩ := (𝓝 (1 : G)).exists_antitone_basis
  rw [uniformity_uniformSpace]
  exact (hu.toHasBasis.lift' quasiRoelcke_mono).isCountablyGenerated

/-- In a first-countable Hausdorff paratopological group the quasi-Roelcke topology is
metrizable. -/
theorem metrizableSpace_uniformSpace [T2Space G] [FirstCountableTopology G] :
    @MetrizableSpace G (uniformSpace hG).toTopologicalSpace :=
  @UniformSpace.metrizableSpace G (uniformSpace hG) (isCountablyGenerated_uniformity hG)
    (t0Space_uniformSpace hG)

/-- Every first-countable Hausdorff paratopological group is submetrizable. -/
theorem submetrizableSpace [T2Space G] [FirstCountableTopology G] : SubmetrizableSpace G :=
  ⟨⟨_, le_uniformSpace_toTopologicalSpace hG, metrizableSpace_uniformSpace hG⟩⟩

end TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable
