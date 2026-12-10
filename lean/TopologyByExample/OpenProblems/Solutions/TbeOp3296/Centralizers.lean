/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Algebra.Group.Pointwise

/-!
# A group topology defined by finite centralizers

Thicken the identity neighborhoods of a group by elements of a uniformly equicontinuous
subgroup commuting with prescribed finite sets. For a centerless group this coarsening is
Hausdorff.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3296

variable {G : Type*} [Group G]

private def part (K : Subgroup G) (F : Finset G) := K ⊓ Subgroup.centralizer (F : Set G)

private lemma part_anti (K : Subgroup G) {F H : Finset G} (h : F ⊆ H) :
    part K H ≤ part K F := inf_le_inf_left K (Subgroup.centralizer_le h)

variable [t : TopologicalSpace G] [IsTopologicalGroup G]

private abbrev EquicontinuousConjugates (K : Subgroup G) :=
  ∀ U ∈ 𝓝 (1 : G), ∃ V ∈ 𝓝 (1 : G), ∀ k ∈ K, ∀ v ∈ V, k * v * k⁻¹ ∈ U

@[instance_reducible] private def centralBasis (K : Subgroup G) (hK : EquicontinuousConjugates K) :
    GroupFilterBasis G := by
  classical
  let B (U : Set G) (F : Finset G) := U * (part K F : Set G)
  exact {
    sets := {W | ∃ U ∈ 𝓝 (1 : G), ∃ F, W = B U F}
    nonempty := ⟨B univ ∅, univ, univ_mem, ∅, rfl⟩
    inter_sets := by
      rintro _ _ ⟨U, hU, F, rfl⟩ ⟨V, hV, H, rfl⟩
      refine ⟨B (U ∩ V) (F ∪ H), ⟨_, inter_mem hU hV, _, rfl⟩, ?_⟩
      rintro _ ⟨v, hv, k, hk, rfl⟩
      exact ⟨mul_mem_mul hv.1 (part_anti K Finset.subset_union_left hk),
        mul_mem_mul hv.2 (part_anti K Finset.subset_union_right hk)⟩
    one' := by
      rintro _ ⟨U, hU, F, rfl⟩
      simpa using mul_mem_mul (mem_of_mem_nhds hU) (part K F).one_mem
    mul' := by
      rintro _ ⟨U, hU, F, rfl⟩
      obtain ⟨V, hV, hmul⟩ := exists_nhds_one_split hU
      obtain ⟨D, hD, hd⟩ := hK V hV
      refine ⟨B (V ∩ D) F, ⟨_, inter_mem hV hD, _, rfl⟩, ?_⟩
      rintro _ ⟨_, ⟨v, hv, k, hk, rfl⟩, _, ⟨w, hw, l, hl, rfl⟩, rfl⟩
      refine ⟨_, hmul v hv.1 _ (hd k hk.1 w hw.2), k * l, (part K F).mul_mem hk hl, ?_⟩
      group
    inv' := by
      rintro _ ⟨U, hU, F, rfl⟩
      obtain ⟨V, hV, hd⟩ := hK U hU
      have hinv : (fun x : G => x⁻¹) ⁻¹' V ∈ 𝓝 1 :=
        continuous_inv.continuousAt (by simpa using hV)
      refine ⟨B _ F, ⟨_, hinv, _, rfl⟩, ?_⟩
      rintro _ ⟨v, hv, k, hk, rfl⟩
      refine ⟨_, hd k⁻¹ (K.inv_mem hk.1) v⁻¹ hv, k⁻¹, (part K F).inv_mem hk, ?_⟩
      group
    conj' := by
      rintro g _ ⟨U, hU, F, rfl⟩
      have hc : (fun x : G => g * x * g⁻¹) ⁻¹' U ∈ 𝓝 1 :=
        ((continuous_const.mul continuous_id).mul continuous_const).continuousAt (by simpa using hU)
      refine ⟨B _ (insert g F), ⟨_, hc, _, rfl⟩, ?_⟩
      rintro _ ⟨v, hv, k, hk, rfl⟩
      have hcomm := Subgroup.mem_centralizer_iff.mp hk.2 g (Finset.mem_insert_self ..)
      refine ⟨_, hv, k, part_anti K (Finset.subset_insert ..) hk, ?_⟩
      change g * v * g⁻¹ * k = g * (v * k) * g⁻¹
      have hgi : g⁻¹ * k = k * g⁻¹ := (show Commute g k from hcomm).inv_left.eq
      simp only [mul_assoc, hgi] }

private lemma mem_centralBasis {K : Subgroup G} {hK : EquicontinuousConjugates K} {W : Set G} :
    W ∈ centralBasis K hK ↔ ∃ U ∈ 𝓝 (1 : G), ∃ F : Finset G,
      W = U * (part K F : Set G) := Iff.rfl

/-- If the uniformly equicontinuous conjugations by a subgroup of a centerless Hausdorff group
contain elements outside one identity neighborhood centralizing every prescribed finite family,
the group admits a strictly coarser Hausdorff group topology. -/
theorem not_minimal_of_large_centralizers [T2Space G] (K : Subgroup G)
    (hequi : ∀ U ∈ 𝓝 (1 : G), ∃ V ∈ 𝓝 (1 : G), ∀ k ∈ K, ∀ v ∈ V, k * v * k⁻¹ ∈ U)
    (hcenter : ∀ x : G, (∀ g : G, g * x = x * g) → x = 1)
    (hlarge : ∃ W ∈ 𝓝 (1 : G), ∀ F : Finset G, ∃ k ∈ K,
      (∀ g ∈ F, g * k = k * g) ∧ k ∉ W) : ¬ IsMinimalGroup G := by
  classical
  let B := centralBasis K hequi
  have hle : 𝓝 (1 : G) ≤ @nhds G B.topology 1 := by
    apply B.nhds_one_hasBasis.ge_iff.mpr
    rintro _ ⟨U, hU, F, rfl⟩
    exact mem_of_superset hU fun u hu => by
      simpa using mul_mem_mul hu (part K F).one_mem
  have htop : t ≤ B.topology := by
    apply (le_iff_nhds _ _).mpr
    intro x
    rw [← @nhds_translation_mul_inv G t _ _ x,
      ← @nhds_translation_mul_inv G B.topology _ B.isTopologicalGroup x]
    exact comap_mono hle
  have hsep : @T2Space G B.topology := by
    apply (@GroupFilterBasis.t2Space_iff_sInter_subset G _ B.topology B rfl).mpr
    intro x hx
    apply hcenter
    intro g
    have hcl : x ∈ closure (part K {g} : Set G) := by
      rw [← (𝓝 (1 : G)).basis_sets.iInter_mul_left_eq_closure]
      exact mem_iInter₂.mpr fun U hU => hx _ ⟨U, hU, {g}, rfl⟩
    have hsub : (part K {g} : Set G) ⊆ Set.centralizer ({g} : Set G) :=
      fun _ hk h hh => by
        exact Subgroup.mem_centralizer_iff.mp hk.2 h (by simpa only [Finset.coe_singleton] using hh)
    exact (closure_minimal hsub (Set.isClosed_centralizer _) hcl) g (by simp)
  intro hm
  obtain ⟨W, hW, hlargeW⟩ := hlarge
  have heq := hm.2.2 B.topology htop B.isTopologicalGroup hsep
  obtain ⟨V, hV, hVW⟩ := B.nhds_one_hasBasis.mem_iff.mp (heq.symm ▸ hW)
  obtain ⟨U, hU, F, rfl⟩ := mem_centralBasis.mp hV
  obtain ⟨k, hk, hcomm, hn⟩ := hlargeW F
  apply hn
  apply hVW
  simpa using mul_mem_mul (mem_of_mem_nhds hU)
    (show k ∈ (part K F : Set G) from ⟨hk, Subgroup.mem_centralizer_iff.mpr hcomm⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp3296
