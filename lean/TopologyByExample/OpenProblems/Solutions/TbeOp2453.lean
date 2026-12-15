/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg.Minimal

/-!
# A minimal Hausdorff group with a transversal Hausdorff group topology

For Question 57(i) of Dikranjan and Shakhmatov, take the Heisenberg group built from the
evaluation of characters on the product of countably many two-element groups. Making the
character coordinate discrete gives a minimal group topology. Instead making the product
coordinate discrete and giving the characters their pointwise topology yields a transversal
group topology. Neither is discrete.

Boolean Heisenberg groups with a discrete character factor and a compact dual factor are
standard. Compare Megrelishvili and Shlossberg, *Notes on non-archimedean topological groups*
(2012), Theorem 4.1, for their minimality. We prove the minimality needed here directly; the
second topology uses pointwise convergence on characters.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Filter TopologicalSpace Topology Function
namespace TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg

lemma first_nondiscrete : ¬ @DiscreteTopology H first := by
  intro h
  have : DiscreteTopology E := @DiscreteTopology.of_continuous_injective _ _ _ first h _
    axis_cont (fun _ _ he => congrArg H.e he)
  have hfin : Finite E := finite_of_compact_of_discrete
  exact not_finite_iff_infinite.mpr inferInstance hfin

/-- No finite family of evaluations can separate all characters in a neighborhood of zero. -/
lemma weak_nondiscrete : ¬ @DiscreteTopology D weak := by
  intro hd
  let : TopologicalSpace D := weak
  classical
  have hn : ({0} : Set D) ∈ 𝓝 0 := (isOpen_discrete _).mem_nhds rfl
  obtain ⟨V,hV,hsub⟩ := (mem_nhds_induced _ _ _).mp hn
  rw [nhds_pi] at hV
  obtain ⟨F,S,hS,hs⟩ := Filter.mem_pi'.mp hV
  let signature (i : ℕ) (e : F) := χ i e
  obtain ⟨i,j,hne,hij⟩ := Finite.exists_ne_map_eq_of_infinite signature
  have hz : χ i - χ j ∈ ({0} : Set D) := hsub (hs (by
    intro e he
    have eqv : χ i e = χ j e := congrFun hij ⟨e,he⟩
    change χ i e - χ j e ∈ S e
    rw [eqv,sub_self]
    exact mem_of_mem_nhds (hS e)))
  exact hne (chi_injective (sub_eq_zero.mp hz))

lemma second_nondiscrete : ¬ @DiscreteTopology H second := by
  intro h
  let : TopologicalSpace D := weak
  let : TopologicalSpace E := ⊥
  let : TopologicalSpace H := second
  let f := fun d : D => H.mk d 0 0
  have hf : Continuous f := coord_emb.continuous_iff.mpr
    (continuous_id.prodMk (continuous_const.prodMk continuous_const))
  exact weak_nondiscrete (.of_continuous_injective hf (fun _ _ he => congrArg H.d he))

theorem transversal : first ⊓ second = ⊥ := by
  have hd : @Continuous H D first ⊥ H.d := @cont_d ⊥ inferInstance
  have he : @Continuous H E second ⊥ H.e := @cont_e weak ⊥
  have hz : @Continuous H B first _ H.z := @cont_z ⊥ inferInstance
  let : TopologicalSpace D := ⊥
  let : TopologicalSpace E := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  have : DiscreteTopology E := ⟨rfl⟩
  let : TopologicalSpace H := first ⊓ second
  have h₁ := @Continuous.comp H H D _ first ⊥ id H.d hd (continuous_id_of_le inf_le_left)
  have h₂ := @Continuous.comp H H E _ second ⊥ id H.e he (continuous_id_of_le inf_le_right)
  have h₃ := @Continuous.comp H H B _ first _ id H.z hz (continuous_id_of_le inf_le_left)
  have h : Continuous coord := h₁.prodMk (h₂.prodMk h₃)
  have : DiscreteTopology H := .of_continuous_injective h coord.injective
  exact DiscreteTopology.eq_bot

/-- The existential catalogue assertion holds, giving a counterexample to the universal
nonexistence question in the printed source. -/
theorem proved : TopologicalGroups.DikranjanShakhmatovMinimalGroupAdmitsTransversalTopology := by
  refine ⟨H, inferInstance, first, ?_, first_nondiscrete, first_minimal, second,
    second_group, second_t2, second_nondiscrete, transversal⟩
  exact ⟨⟨1, H.mk 0 0 1, fun h => zero_ne_one (congrArg H.z h)⟩⟩

end TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg
