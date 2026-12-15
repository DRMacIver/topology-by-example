/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg.Group

/-!
# Two topologies on the Boolean Heisenberg group

Either the character coordinate or its compact partner may be made discrete. On the other
coordinate we keep exactly the continuity needed for evaluation.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Filter TopologicalSpace Topology Function
namespace TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg

/-- A product topology given by topologies on the two noncentral coordinates. -/
@[instance_reducible] def top (tD : TopologicalSpace D) (tE : TopologicalSpace E)
    : TopologicalSpace H :=
  .induced coord inferInstance

section
-- Both coordinates will carry two different topologies.
set_option linter.concreteInstances false
variable [tD : TopologicalSpace D] [tE : TopologicalSpace E]
/-- The group topology in this section uses the two specified factor topologies. -/
local instance : TopologicalSpace H := top tD tE

lemma coord_emb : IsEmbedding coord := ⟨⟨rfl⟩, coord.injective⟩

lemma cont_d : Continuous H.d := continuous_fst.comp coord_emb.continuous
lemma cont_e : Continuous H.e := continuous_fst.comp (continuous_snd.comp coord_emb.continuous)
lemma cont_z : Continuous H.z := continuous_snd.comp (continuous_snd.comp coord_emb.continuous)

theorem top_t2 [T2Space D] [T2Space E] : T2Space H := coord_emb.t2Space

theorem top_group [IsTopologicalAddGroup D] [IsTopologicalAddGroup E]
    (hev : Continuous fun p : D × E => p.1 p.2) : IsTopologicalGroup H where
  continuous_mul := by
    apply coord_emb.continuous_iff.mpr
    exact ((cont_d.comp continuous_fst).add (cont_d.comp continuous_snd)).prodMk
      (((cont_e.comp continuous_fst).add (cont_e.comp continuous_snd)).prodMk
        (((cont_z.comp continuous_fst).add (cont_z.comp continuous_snd)).add
          (hev.comp ((cont_d.comp continuous_fst).prodMk (cont_e.comp continuous_snd)))))
  continuous_inv := by
    apply coord_emb.continuous_iff.mpr
    exact cont_d.neg.prodMk (cont_e.neg.prodMk (cont_z.neg.add (hev.comp (cont_d.prodMk cont_e))))

end

/-- The first topology makes characters discrete and the product coordinate compact. -/
@[instance_reducible] def first : TopologicalSpace H := @top ⊥ inferInstance

theorem first_group : @IsTopologicalGroup H first _ := by
  let : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  exact top_group (continuous_prod_of_discrete_left.mpr fun d : D => d.continuous)

theorem first_t2 : @T2Space H first := by
  let : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  exact top_t2

/-- Pointwise convergence of all characters on the product. -/
@[instance_reducible] def weak : TopologicalSpace D :=
  .induced (fun d : D => (d : E → B)) inferInstance

section
/-- The character topology in this section is pointwise convergence. -/
local instance : TopologicalSpace D := weak
lemma weak_emb : IsEmbedding (fun d : D => (d : E → B)) := ⟨⟨rfl⟩, DFunLike.coe_injective⟩
theorem weak_t2 : T2Space D := weak_emb.t2Space
theorem weak_group : IsTopologicalAddGroup D where
  continuous_add := by
    apply weak_emb.continuous_iff.mpr
    exact (weak_emb.continuous.comp continuous_fst).add (weak_emb.continuous.comp continuous_snd)
  continuous_neg := by
    apply weak_emb.continuous_iff.mpr
    exact weak_emb.continuous.neg
theorem weak_eval (e : E) : Continuous fun d : D => d e :=
  (continuous_apply e).comp weak_emb.continuous
end

/-- The second topology makes the product coordinate discrete and the characters pointwise. -/
@[instance_reducible] def second : TopologicalSpace H := @top weak ⊥

theorem second_group : @IsTopologicalGroup H second _ := by
  let : TopologicalSpace D := weak
  have : IsTopologicalAddGroup D := weak_group
  let : TopologicalSpace E := ⊥
  have : DiscreteTopology E := ⟨rfl⟩
  exact top_group (continuous_prod_of_discrete_right.mpr weak_eval)

theorem second_t2 : @T2Space H second := by
  let : TopologicalSpace D := weak
  have : T2Space D := weak_t2
  let : TopologicalSpace E := ⊥
  have : DiscreteTopology E := ⟨rfl⟩
  exact top_t2

end TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg
