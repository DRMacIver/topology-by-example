/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3567.Uniform

/-!
# Extending continuous actions to Dieudonné completions

For TBE-OP-3567 and TBE-OP-3568, extend individual orbits. Density then gives the action
law with a right factor from the original group, and joint continuity at the identity.
Locally one may translate into a neighbourhood of the identity by a suitably chosen element
of the original group. This yields continuity everywhere and the full action law.

The group structure on the completion and the embedding homomorphism are given in both
questions. The argument works for any such completion and every complete Hausdorff uniform
space. In particular no extra condition on the target besides Dieudonné completeness
and separation is used.

Antonyan and Sanchis, *Extension of locally pseudocompact group actions* (2002),
Theorem 3 and Question 2 (p. 245 for the question), treat the first-countable case
and ask about Dieudonné complete b_f-spaces, with the space acted on unchanged.
Uniqueness follows from density. For a Moscow group the group structure assumed
on the completion is supplied by Arhangel'skii, *Moscow spaces, Pestov-Tkačenko
Problem, and C-embeddings* (2000), Theorem 1.2. Existence of that structure is
separate from the extension proved here.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3567

open ArhangelskiiTkachenkoGroups2

variable {X G M : Type}

section Action

variable [Group G] [Group M] [TopologicalSpace G] [TopologicalSpace M]
  [IsTopologicalGroup M] {e : G →* M}

/-- Joint continuity follows from continuous orbits, a continuous action on the dense
subgroup, and the action law for right factors in that subgroup. -/
theorem continuous_of_continuous_orbits [TopologicalSpace X] [RegularSpace X] (he : IsEmbedding e)
    (hd : Dense (range e)) {A : M → X → X}
    (h₁ : ∀ x, A 1 x = x) (hm : ∀ n g x, A (n * e g) x = A n (A (e g) x))
    (horb : ∀ x, Continuous (fun m => A m x))
    (hc : Continuous (fun p : G × X => A (e p.1) p.2)) :
    Continuous (fun p : M × X => A p.1 p.2) := by
  have atOne (x : X) : Tendsto (fun p : M × X => A p.1 p.2) (𝓝 (1, x)) (𝓝 x) := by
    intro O hO
    obtain ⟨F, hf, hf', hfo⟩ := exists_mem_nhds_isClosed_subset hO
    have hf₁ : F ∈ 𝓝 (A (e 1) x) := by rwa [map_one, h₁]
    have hh := mem_map.mp ((hc.tendsto (1, x)) hf₁)
    rw [nhds_prod_eq] at hh
    obtain ⟨B, hb, U, hu, hb'⟩ := mem_prod_iff.mp hh
    rw [he.isInducing.nhds_eq_comap, map_one] at hb
    obtain ⟨W, hw, hw'⟩ := mem_comap.mp hb
    obtain ⟨V, hv, hv', h₁v⟩ := mem_nhds_iff.mp hw
    rw [mem_map, nhds_prod_eq]
    refine mem_of_superset (prod_mem_prod (hv'.mem_nhds h₁v) hu) ?_
    rintro ⟨m, y⟩ ⟨hmV, hy⟩
    apply hfo
    have hsub : V ∩ range e ⊆ (fun t => A t y) ⁻¹' F := by
      rintro _ ⟨h, g, rfl⟩
      exact hb' (show (g, y) ∈ B ×ˢ U from ⟨hw' (hv h), hy⟩)
    exact closure_minimal hsub (hf'.preimage (horb y)) (hd.open_subset_closure_inter hv' hmV)
  rw [continuous_iff_continuousAt]
  rintro ⟨m, x⟩
  intro O hO
  have hh := mem_map.mp (atOne (A m x) hO)
  rw [nhds_prod_eq] at hh
  obtain ⟨W, hw, U, hu, hsub⟩ := mem_prod_iff.mp hh
  obtain ⟨V, hv, hvo, h₁v⟩ := mem_nhds_iff.mp hw
  obtain ⟨B, hb, hbo, hxb⟩ := mem_nhds_iff.mp hu
  have hg : Continuous (fun n : M => m * n⁻¹) := continuous_const.mul continuous_inv
  have h₁m : m * m⁻¹ ∈ V := by rwa [mul_inv_cancel]
  obtain ⟨_, ⟨hv', hb'⟩, g, rfl⟩ := mem_closure_iff.mp (hd m) _
    ((hvo.preimage hg).inter (hbo.preimage (horb x))) ⟨h₁m, hxb⟩
  have hA : Continuous (fun y => A (e g) y) :=
    hc.comp (continuous_const.prodMk continuous_id)
  rw [mem_map, nhds_prod_eq]
  filter_upwards [prod_mem_prod
    ((continuous_id.mul (continuous_const (y := (e g)⁻¹))).tendsto m (hvo.mem_nhds hv'))
    ((hA.tendsto x) (hbo.mem_nhds hb'))] with p hp
  have hp' : A (p.1 * (e g)⁻¹) (A (e g) p.2) ∈ O :=
    hsub (show (p.1 * (e g)⁻¹, A (e g) p.2) ∈ W ×ˢ U from ⟨hv hp.1, hb hp.2⟩)
  rw [← hm, inv_mul_cancel_right] at hp'
  exact hp'

/-- Extend a continuous action to a group carrying the Dieudonné completion. -/
theorem extend_action [UniformSpace X] [CompleteSpace X] [T2Space X]
    {a : G → X → X} (ha : IsGAction a) (he : IsDieudonneCompletion G M e) :
    ∃ A : M → X → X, IsGAction A ∧ ∀ g x, A (e g) x = a g x := by
  obtain ⟨hac, ha₁, ham⟩ := ha
  have hf (x : X) : Continuous fun g => a g x :=
    hac.comp (continuous_id.prodMk continuous_const)
  choose F hF hF' using fun x => extend_complete he (hf x)
  let A (m : M) (x : X) := F x m
  have hAe (g : G) (x : X) : A (e g) x = a g x := hF' x g
  have hd : DenseRange e := he.2.2.2.1
  have h₁ (x : X) : A 1 x = x := by rw [← map_one e, hAe, ha₁]
  have hright (m : M) (g : G) (x : X) : A (m * e g) x = A m (A (e g) x) := by
    refine congrFun (hd.equalizer ((hF x).comp (continuous_id.mul (continuous_const (y := e g))))
      (hF (A (e g) x)) ?_) m
    funext h
    change A (e h * e g) x = A (e h) (A (e g) x)
    rw [← map_mul, hAe, hAe, hAe, ham]
  have hc : Continuous (fun p : G × X => A (e p.1) p.2) := by simpa only [hAe] using hac
  have hj := continuous_of_continuous_orbits he.2.2.1 hd h₁ hright hF hc
  have hA (m : M) : Continuous (A m) := hj.comp (continuous_const.prodMk continuous_id)
  have hm (m n : M) (x : X) : A (m * n) x = A m (A n x) := by
    exact congrFun (hd.equalizer
      ((hF x).comp ((continuous_const (y := m)).mul continuous_id)) ((hA m).comp (hF x))
      (funext fun g => hright m g x)) n
  exact ⟨A, ⟨hj, h₁, hm⟩, hAe⟩

end Action

/-- TBE-OP-3567, for a Dieudonné complete k_R-space. -/
theorem action_kr : MoscowGroupActionDieudonneKRSpaceExtendsToDieudonne := by
  rintro G X _ _ _ a _ _ _ ⟨u, rfl, hu⟩ hX ha M _ _ e ht _ he
  have : T35Space X := hX.1
  exact extend_action ha he

/-- TBE-OP-3568, for a locally pseudocompact Dieudonné complete space. -/
theorem action_locally_pseudocompact :
    MoscowGroupActionDieudonneLocallyPseudocompactExtendsToDieudonne := by
  rintro G X _ _ _ a _ _ _ ⟨u, rfl, hu⟩ hX _ ha M _ _ e ht _ he
  exact extend_action ha he

end TopologyByExample.OpenProblems.Solutions.TbeOp3567
