/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FrechetGroupProduct
public import TopologyByExample.Theorems.Consolidated.OkunevProduct

/-!
# Joins of Fréchet–Urysohn group topologies from a square of uncountable tightness

We use the group of eventually constant sequences with their limiting
value recorded. A Fréchet–Urysohn group remains Fréchet–Urysohn on
passing to this group, and projection to the sequence coordinate supplies
a coarser first-countable Hausdorff group topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.FrechetJoin

open TopologicalSpace OpenProblems.Solutions.OkunevProduct

variable {G : Type} [AddCommGroup G] [t : TopologicalSpace G] [IsTopologicalAddGroup G]
  [T2Space G] [FrechetUrysohnSpace G]

private def seqHom (G : Type) [AddCommGroup G] : Egrp G →+ (ℕ → Disc G) where
  toFun p := p.val.2
  map_zero' := rfl
  map_add' _ _ := rfl

omit [IsTopologicalAddGroup G] [T2Space G] [FrechetUrysohnSpace G] in
private theorem compress :
    ∃ u : TopologicalSpace (Egrp G), instTopologicalSpaceSubtype ≤ u ∧
      @IsTopologicalAddGroup (Egrp G) u _ ∧ @T2Space (Egrp G) u ∧
      @FirstCountableTopology (Egrp G) u := by
  have hc : Continuous (seqHom G) := continuous_snd.comp continuous_subtypeVal
  let u := induced (seqHom G) (inferInstance : TopologicalSpace (ℕ → Disc G))
  refine ⟨u, hc.le_induced, isTopologicalAddGroup_induced (seqHom G), ?_⟩
  let : TopologicalSpace (Egrp G) := u
  have he : IsEmbedding (seqHom G) := ⟨⟨rfl⟩, injective_snd⟩
  exact ⟨he.t2Space, he.firstCountableTopology⟩

private theorem join_prod {H : Type} {s u : TopologicalSpace H} (h : s ≤ u) :
    @instTopologicalSpaceProd H H s u ⊓ @instTopologicalSpaceProd H H u s =
      @instTopologicalSpaceProd H H s s := by
  delta instTopologicalSpaceProd
  exact le_antisymm
    (le_inf (inf_le_left.trans inf_le_left) (inf_le_right.trans inf_le_right))
    (le_inf (inf_le_inf le_rfl (induced_mono h)) (inf_le_inf (induced_mono h) le_rfl))

private theorem mixed {H K : Type} [AddGroup H] [AddGroup K] [s : TopologicalSpace H]
    [u : TopologicalSpace K] [T2Space H] [T2Space K] [IsTopologicalAddGroup H]
    [IsTopologicalAddGroup K] :
    @IsTopologicalGroup (Multiplicative (H × K)) (@instTopologicalSpaceProd H K s u) _ ∧
      @T2Space (H × K) (@instTopologicalSpaceProd H K s u) :=
  ⟨inferInstance, inferInstance⟩

private theorem swap {H K : Type} [TopologicalSpace H] [TopologicalSpace K]
    [FrechetUrysohnSpace (K × H)] : FrechetUrysohnSpace (H × K) :=
  (Homeomorph.prodComm H K).isInducing.frechetUrysohnSpace

private theorem mixed_frechet {H K : Type} [s : TopologicalSpace H] [AddGroup H]
    [IsTopologicalAddGroup H] [T2Space H] [FrechetUrysohnSpace H]
    [u : TopologicalSpace K] [FirstCountableTopology K] : FrechetUrysohnSpace (H × K) :=
  product_first_countable

/-- From a Hausdorff Fréchet–Urysohn abelian group with a square of
uncountable tightness one obtains two Hausdorff Fréchet–Urysohn group
topologies on the same group whose join has uncountable tightness. -/
theorem exists_join_of_square (h : ¬CountablyTightSpace (G × G)) :
    ∃ (K : Type) (_ : Group K) (u v : TopologicalSpace K),
      @IsTopologicalGroup K u _ ∧ @T2Space K u ∧ @FrechetUrysohnSpace K u ∧
      @IsTopologicalGroup K v _ ∧ @T2Space K v ∧ @FrechetUrysohnSpace K v ∧
      ¬@CountablyTightSpace K (u ⊓ v) := by
  have : FrechetUrysohnSpace (G × (ℕ → Disc G)) := product_first_countable
  have : FrechetUrysohnSpace (Egrp G) := IsInducing.subtypeVal.frechetUrysohnSpace
  obtain ⟨u, hu, gu, tu, cu⟩ := compress (G := G)
  let s : TopologicalSpace (Egrp G) := instTopologicalSpaceSubtype
  have hl := @mixed (Egrp G) (Egrp G) _ _ s u _ tu _ gu
  have hr := @mixed (Egrp G) (Egrp G) _ _ u s tu _ gu _
  have hf := @mixed_frechet (Egrp G) (Egrp G) s _ _ _ _ u cu
  refine ⟨Multiplicative (Egrp G × Egrp G), inferInstance,
    @instTopologicalSpaceProd _ _ s u, @instTopologicalSpaceProd _ _ u s,
    hl.1, hl.2, hf, hr.1, hr.2, @swap _ _ u s hf, ?_⟩
  change ¬@CountablyTightSpace (Egrp G × Egrp G)
    (@instTopologicalSpaceProd _ _ s u ⊓ @instTopologicalSpaceProd _ _ u s)
  rw [join_prod hu]
  intro ht
  apply h
  exact OpenProblems.Solutions.OkunevProduct.CountablyTightSpace.of_isOpenMap
    (continuous_proj.prodMap continuous_proj) (isOpenMap_proj.prodMap isOpenMap_proj)
    (surjective_proj.prodMap surjective_proj)

end TopologyByExample.FrechetJoin
