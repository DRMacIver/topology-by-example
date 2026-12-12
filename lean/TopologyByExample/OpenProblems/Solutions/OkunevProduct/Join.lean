/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OkunevProduct.Witness

/-!
# Two countably tight group topologies whose join is not countably tight

On the group `E × H` of `Witness` (additively `Ea × Ha`), each factor carries a coarser
metrizable group topology: on `E` the one induced by the second coordinate `E → K_d^ℕ`, and on
the countable group `H` the one induced by evaluation at countably many points of `B` that
separate its elements. Let `t₁` be the product of the original topology of `E` with the coarser
topology of `H`, and `t₂` the product of the coarser topology of `E` with the original topology
of `H`. Both are Hausdorff group topologies of countable tightness (a countably tight space
times a first-countable space is countably tight), and their join is the original product
topology, which is not countably tight.

This construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.OkunevProduct

instance : Nonempty Bw :=
  (show Bw.Infinite from fun h ↦ not_countable_Bw h.countable).nonempty.to_subtype

open Classical in
/-- A point of `B` separating two elements of `H`, when they differ. -/
def sep (p : Ha × Ha) : Bw :=
  if h : ∃ b, (p.1 : Bw → ZMod 2) b ≠ (p.2 : Bw → ZMod 2) b then h.choose
  else Classical.arbitrary Bw

/-- Evaluation of `H` at the countably many separating points. -/
def evalSep : Ha →+ (Ha × Ha → ZMod 2) where
  toFun h p := (h : Bw → ZMod 2) (sep p)
  map_zero' := rfl
  map_add' _ _ := rfl

theorem injective_evalSep : Injective evalSep := by
  intro h h' he
  by_contra hne
  have hex : ∃ b, (h : Bw → ZMod 2) b ≠ (h' : Bw → ZMod 2) b := by
    by_contra hn
    push Not at hn
    exact hne (Subtype.ext (funext hn))
  have hs : sep (h, h') = hex.choose := by simp only [sep, hex, ↓reduceDIte]
  exact hex.choose_spec (by simpa [evalSep, hs] using congr_fun he (h, h'))

/-- The second coordinate of `E`, as a homomorphism. -/
def sndE : Ea →+ (ℕ → Disc (Kgrp Bw)) :=
  (AddMonoidHom.snd _ _).comp (Egrp (Kgrp Bw)).subtype

/-- `H` with the coarser metrizable topology. -/
def Hd : Type := Ha

instance : AddCommGroup Hd := inferInstanceAs (AddCommGroup Ha)

instance : TopologicalSpace Hd := induced evalSep inferInstance

instance : IsTopologicalAddGroup Hd := isTopologicalAddGroup_induced evalSep

instance : FirstCountableTopology Hd := firstCountableTopology_induced _ _ evalSep

instance : T2Space Hd := T2Space.of_injective_continuous (f := (evalSep : Ha → _))
  injective_evalSep continuous_induced_dom

/-- `E` with the coarser metrizable topology. -/
def Em : Type := Ea

instance : AddCommGroup Em := inferInstanceAs (AddCommGroup Ea)

instance : TopologicalSpace Em := induced sndE inferInstance

instance : IsTopologicalAddGroup Em := isTopologicalAddGroup_induced sndE

instance : FirstCountableTopology Em := firstCountableTopology_induced _ _ sndE

instance : T2Space Em := T2Space.of_injective_continuous (f := (sndE : Ea → _))
  injective_snd continuous_induced_dom

theorem le_induced_evalSep :
    (inferInstance : TopologicalSpace Ha) ≤ induced evalSep inferInstance :=
  continuous_iff_le_induced.mp (continuous_pi fun p ↦ (continuous_apply (sep p)).comp
    continuous_subtypeVal)

theorem le_induced_sndE : (inferInstance : TopologicalSpace Ea) ≤ induced sndE inferInstance :=
  continuous_iff_le_induced.mp (continuous_snd.comp continuous_subtypeVal)

instance : CountablyTightSpace (Ea × Hd) := countablyTightSpace_prod_of_firstCountable

instance : CountablyTightSpace (Em × Ha) := by
  have : CountablyTightSpace (Ha × Em) := countablyTightSpace_prod_of_firstCountable
  exact CountablyTightSpace.of_isOpenMap continuous_swap
    (Homeomorph.prodComm Ha Em).isOpenMap Prod.swap_surjective

/-- The first group topology on `E × H`. -/
abbrev tOne : TopologicalSpace (Ea × Ha) := (inferInstance : TopologicalSpace (Ea × Hd))

/-- The second group topology on `E × H`. -/
abbrev tTwo : TopologicalSpace (Ea × Ha) := (inferInstance : TopologicalSpace (Em × Ha))

/-- The infimum (join) of the two topologies is the product topology. -/
theorem tOne_inf_tTwo : tOne ⊓ tTwo = (inferInstance : TopologicalSpace (Ea × Ha)) := by
  refine le_antisymm (le_inf (inf_le_left.trans inf_le_left)
    (inf_le_right.trans inf_le_right)) (le_inf (le_inf inf_le_left ?_) (le_inf ?_ inf_le_right))
  · exact inf_le_right.trans (induced_mono le_induced_evalSep)
  · exact inf_le_left.trans (induced_mono le_induced_sndE)

end TopologyByExample.OpenProblems.Solutions.OkunevProduct
