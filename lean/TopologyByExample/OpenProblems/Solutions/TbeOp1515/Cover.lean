/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp1515.Tree

/-!
# A two-sheeted space with a prescribed gluing over each branch

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1515

open Set Filter Topology TopologicalSpace Function

noncomputable section

/-- The two-element permutation group, acting on the sheets by left multiplication. -/
abbrev Sheet := Equiv.Perm Bool

/-- A local sheet label, with an extra isolated value outside the corresponding neighborhood. -/
inductive Label
  /-- The point lies outside the neighborhood. -/
  | off
  /-- The point lies on the indicated sheet. -/
  | on (s : Sheet)

instance : TopologicalSpace Label := ⊥
instance : DiscreteTopology Label := discreteTopology_bot _

/-- Points above the two copies of the tree and above their common branches. -/
@[ext] structure Total (tw : Branch → Sheet) where
  /-- The orbit of the point. -/
  place : Place
  /-- The label in the fiber. -/
  sheet : Sheet

/-- The sheet label visible from a given base point. -/
@[expose] def label {tw : Branch → Sheet} (c : Place) (z : Total tw) : Label := by
  classical
  exact match c, z.place with
    | .node s u, .node t v => if s = t ∧ u = v then .on z.sheet else .off
    | .node _ _, .endPt _ => .off
    | .endPt r, .endPt v => if r = v then .on z.sheet else .off
    | .endPt r, .node side v =>
      if v = initialSegment r v.length then .on (z.sheet * (if side then tw r else 1))
      else .off

private theorem label_self {tw : Branch → Sheet} (z : Total tw) :
    label z.place z = .on z.sheet := by
  cases z with | mk x g => cases x <;> simp [label]

/-- The base code and local labels together define the topology of the covering space. -/
@[expose] def model {tw : Branch → Sheet} (z : Total tw) : (Branch × Branch) × (Place → Label) :=
  (baseCode z.place, fun c ↦ label c z)

instance {tw : Branch → Sheet} : TopologicalSpace (Total tw) := induced model inferInstance

private theorem model_embedding (tw : Branch → Sheet) : IsEmbedding (model (tw := tw)) := by
  refine ⟨⟨rfl⟩, fun x y h ↦ ?_⟩
  have hp := baseCode_injective (congrArg Prod.fst h)
  apply Total.ext hp
  have hh := congrFun (congrArg Prod.snd h) x.place
  change label x.place x = label x.place y at hh
  rw [label_self, hp, label_self] at hh
  exact Label.on.inj hh

instance (tw : Branch → Sheet) : T35Space (Total tw) := (model_embedding tw).t35Space

/-- The base code, which separates different orbits, is continuous on the total space. -/
theorem continuous_baseCode (tw : Branch → Sheet) :
    Continuous (fun z : Total tw ↦ baseCode z.place) :=
  continuous_fst.comp (model_embedding tw).continuous

/-- The group permutes all the sheets by left multiplication. -/
@[expose] def translate {tw : Branch → Sheet} (g : Sheet) (z : Total tw) : Total tw :=
  ⟨z.place, g * z.sheet⟩

private def actLabel (g : Sheet) : Label → Label
  | .off => .off
  | .on s => .on (g * s)

private theorem label_translate {tw : Branch → Sheet} (c : Place) (g : Sheet) (z : Total tw) :
    label c (translate g z) = actLabel g (label c z) := by
  classical
  cases z with | mk x s =>
    cases c <;> cases x <;> dsimp [label, translate] <;>
      (try split_ifs) <;> simp [actLabel, mul_assoc]

/-- Every permutation of the two sheets acts continuously. -/
theorem continuous_translate {tw : Branch → Sheet} (g : Sheet) :
    Continuous (translate (tw := tw) g) := by
  apply (model_embedding tw).continuous_iff.mpr
  apply Continuous.prodMk (continuous_baseCode tw)
  apply continuous_pi
  intro c
  change Continuous (fun z ↦ label c (translate g z))
  simp_rw [label_translate]
  exact (continuous_of_discreteTopology (f := actLabel g)).comp
    ((continuous_apply c).comp (continuous_snd.comp (model_embedding tw).continuous))

/-- Along the true side one sees the prescribed permutation at the end of the branch. The
false side converges to the point having its original sheet label. -/
theorem node_tendsto (tw : Branch → Sheet) (r : Branch) (side : Bool) (g : Sheet) :
    Tendsto (fun n ↦ (⟨.node side (initialSegment r n), g⟩ : Total tw)) atTop
      (𝓝 ⟨.endPt r, g * (if side then tw r else 1)⟩) := by
  classical
  apply (model_embedding tw).tendsto_nhds_iff.mpr
  apply (baseCode_converges r side).prodMk_nhds
  apply tendsto_pi_nhds.mpr
  intro c
  apply tendsto_const_nhds.congr'
  cases c with
  | node s u =>
    filter_upwards [eventually_gt_atTop u.length] with n hn
    have hne : u ≠ initialSegment r n := by
      intro he
      have hl := congrArg List.length he
      simp [initialSegment] at hl
      omega
    simp [label, hne]
  | endPt v =>
    by_cases h : r = v
    · subst v
      exact Eventually.of_forall fun n ↦ by simp [label, initialSegment]
    · filter_upwards [eventually_initialSegment_ne h] with n hn
      have hl : (initialSegment r n).length = n := by simp [initialSegment]
      simp [label, Ne.symm h, hl, hn]

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1515

