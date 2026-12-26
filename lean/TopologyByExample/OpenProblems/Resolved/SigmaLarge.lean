/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.SigmaTrap
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# The larger binary cube

The inclusion of the square in the larger group is a topological group
embedding. Its image meets every nonempty countable intersection of open
sets, since these impose conditions at countably many bit positions.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.Amplifier

/-- Keep the first coordinates and include each binary subgroup in the full cube. -/
def incl (G I : Type) [Group G] :
    (G × S I) × (G × S I) →* (G × (I → Bit)) × (G × (I → Bit)) where
  toFun x := ((x.1.1, x.1.2.val), (x.2.1, x.2.2.val))
  map_one' := rfl
  map_mul' _ _ := rfl

variable {G I : Type} [Group G] [TopologicalSpace G]

theorem incl_emb : IsEmbedding (incl G I) := by
  have h : IsEmbedding (fun x : G × S I ↦ (x.1, x.2.val)) :=
    IsEmbedding.id.prodMap IsEmbedding.subtypeVal
  exact h.prodMap h

omit [Group G] in
private theorem realize (g : G) (x : I → Bit) (U : ℕ → Set (G × (I → Bit)))
    (hu : ∀ n, U n ∈ 𝓝 (g, x)) : ∃ y : S I, ∀ n, (g, y.val) ∈ U n := by
  have h (n : ℕ) : ∃ F : Finset I, ∀ y : I → Bit, (∀ i ∈ F, y i = x i) → (g, y) ∈ U n := by
    obtain ⟨V, hv, W, hw, hs⟩ := mem_nhds_prod_iff.mp (hu n)
    obtain ⟨F, hf⟩ := full_test hw
    exact ⟨F, fun y hy ↦ hs ⟨mem_of_mem_nhds hv, hf y hy⟩⟩
  choose F hf using h
  let D := ⋃ n, (F n : Set I)
  have hc : D.Countable := countable_iUnion fun n ↦ (F n).countable_toSet
  refine ⟨SigmaProduct.pad D hc (fun i ↦ x i), fun n ↦ hf n _ ?_⟩
  intro i hi
  exact SigmaProduct.padFun_of_mem (fun j : D ↦ x j) (mem_iUnion.mpr ⟨n, hi⟩)

/-- The smaller group meets every nonempty Gδ of the larger one. -/
theorem incl_dense : IsGDeltaDense (Set.range (incl G I)) := by
  rintro D hd ⟨⟨⟨g, x⟩, ⟨h, y⟩⟩, hp⟩
  obtain ⟨W, hw, rfl⟩ := hd.eq_iInter_nat
  choose U hu V hv hs using fun n ↦
    mem_nhds_prod_iff.mp ((hw n).mem_nhds (mem_iInter.mp hp n))
  obtain ⟨a, ha⟩ := realize g x U hu
  obtain ⟨b, hb⟩ := realize h y V hv
  exact ⟨incl G I ((g, a), (h, b)), mem_iInter.mpr fun n ↦ hs n ⟨ha n, hb n⟩,
    mem_range_self _⟩

end TopologyByExample.OpenProblems.Resolved.Amplifier
