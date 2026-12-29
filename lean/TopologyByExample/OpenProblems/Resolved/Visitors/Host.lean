/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Visitors.Bilateral
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A complete group containing a given Hausdorff group

Use the completion for the two-sided uniformity. Continuity extends
multiplication and inversion since both preserve Cauchy filters. The group
laws then follow by density.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Visitors


@[expose] public noncomputable section



open UniformSpace

/-- A topological group embedding in a group carrying a compatible
complete uniformity. -/
def HasHost (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∃ (Z : Type) (_ : Group Z) (_ : UniformSpace Z) (i : G →* Z),
    IsTopologicalGroup Z ∧ CompleteSpace Z ∧ T2Space Z ∧ IsEmbedding i

variable {G : Type} [Group G] [UniformSpace G] [IsTopologicalGroup G] [T2Space G]

private theorem make_host (h : TwoSided G) : HasHost G := by
  let E := Completion G
  let i : G → E := Completion.coe'
  have hi : IsDenseInducing i := Completion.isDenseInducing_coe
  have hi' : IsUniformInducing i := Completion.isUniformInducing_coe G
  let mul : E × E → E := (hi.prodMap hi).extend (fun p ↦ i (p.1 * p.2))
  let rev : E → E := hi.extend (fun x ↦ i x⁻¹)
  have hm : Continuous mul := by
    apply (hi.prodMap hi).continuous_extend_of_cauchy
    intro p
    let F := Filter.comap (Prod.map i i) (𝓝 p)
    have : NeBot F := (hi.prodMap hi).comap_nhds_neBot p
    have hp : Tendsto (Prod.map i i) F (𝓝 p) := tendsto_comap
    have ha : Cauchy (map Prod.fst F) := hi'.cauchy_map_iff.mp (by
      rw [Filter.map_map]; exact hp.fst_nhds.cauchy_map)
    have hb : Cauchy (map Prod.snd F) := hi'.cauchy_map_iff.mp (by
      rw [Filter.map_map]; exact hp.snd_nhds.cauchy_map)
    simpa only [Filter.map_map, comp_def] using hi'.cauchy_map_iff.mpr (cauchy_mul h ha hb)
  have hr : Continuous rev := by
    apply hi.continuous_extend_of_cauchy
    intro p
    let F := Filter.comap i (𝓝 p)
    have : NeBot F := hi.comap_nhds_neBot p
    have hp : Tendsto i F (𝓝 p) := tendsto_comap
    have ha : Cauchy (map id F) := by
      rw [Filter.map_id]
      exact hi'.cauchy_map_iff.mp hp.cauchy_map
    simpa only [Filter.map_map, comp_def, id_eq] using hi'.cauchy_map_iff.mpr (cauchy_inv h ha)
  have hm' (x y : G) : mul (i x, i y) = i (x * y) :=
    (hi.prodMap hi).extend_eq (hi.continuous.comp continuous_mul) (x, y)
  have hr' (x : G) : rev (i x) = i x⁻¹ := hi.extend_eq (hi.continuous.comp continuous_inv) x
  have hd := hi.dense
  have assoc : ∀ x y z, mul (mul (x, y), z) = mul (x, mul (y, z)) := by
    intro x y z
    refine hd.induction_on₃ (p := fun a b c ↦
      mul (mul (a, b), c) = mul (a, mul (b, c))) ?_ ?_ x y z
    · exact isClosed_eq (hm.comp₂ (hm.comp₂ continuous_fst continuous_snd.fst)
        continuous_snd.snd) (hm.comp₂ continuous_fst
          (hm.comp₂ continuous_snd.fst continuous_snd.snd))
    intro a b c
    simp only [hm', mul_assoc]
  have ml (x : E) : mul (i 1, x) = x := hd.induction_on x
    (isClosed_eq (hm.comp₂ continuous_const continuous_id) continuous_id) fun a ↦ by
      simp only [hm', one_mul]
  have mr (x : E) : mul (x, i 1) = x := hd.induction_on x
    (isClosed_eq (hm.comp₂ continuous_id continuous_const) continuous_id) fun a ↦ by
      simp only [hm', mul_one]
  have mi (x : E) : mul (rev x, x) = i 1 := hd.induction_on x
    (isClosed_eq (hm.comp₂ hr continuous_id) continuous_const) fun a ↦ by
      simp only [hr', hm', inv_mul_cancel]
  let : Group E := {
    one := i 1, mul := fun x y ↦ mul (x, y), inv := rev, mul_assoc := assoc,
    one_mul := ml, mul_one := mr, inv_mul_cancel := mi }
  let j : G →* E := ⟨⟨i, rfl⟩, fun x y ↦ (hm' x y).symm⟩
  have : ContinuousMul E := ⟨hm⟩
  have : ContinuousInv E := ⟨hr⟩
  exact ⟨E, inferInstance, inferInstance, j, ⟨⟩, inferInstance, inferInstance,
    Completion.isDenseEmbedding_coe.isEmbedding⟩

/-- Embed a Hausdorff topological group into a group with a compatible
complete uniformity, using its Raĭkov completion. -/
theorem has_host (H : Type) [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H] :
    HasHost H := by
  let u := IsTopologicalGroup.rightUniformSpace H ⊓ IsTopologicalGroup.leftUniformSpace H
  let : UniformSpace H := u.replaceTopology (by
    exact (@inf_idem (TopologicalSpace H) _ ‹TopologicalSpace H›).symm)
  exact make_host (G := H) rfl

assert_standard_axioms has_host


end

end TopologyByExample.OpenProblems.Resolved.Visitors
