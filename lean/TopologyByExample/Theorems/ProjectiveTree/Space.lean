/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.Bits
public import TopologyByExample.Theorems.ProjectiveTree.Presentation
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# The graph on nodes with marker tails

Give the nodes the topology of their binary codes together with
their colours. Given a basic neighbourhood, force its finite bit
requirements above a higher node and keep the colour neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

namespace Data

variable {Y : Type} (D : Data Y)

/-- The nodes with the topology of their codes and colours. -/
def Space := D.tree.Node

instance : Nontrivial D.Space := inferInstanceAs (Nontrivial D.tree.Node)

/-- The horizontal coordinate, consisting of letters followed by markers. -/
def code (x : D.Space) := D.bit x

/-- The vertical coordinate, given by the colour of the level. -/
def colour (x : D.Space) := D.paint (D.tree.height x)

/-- Joint coordinate map realizing the space as a graph. -/
def coordinates (x : D.Space) := (D.code x,D.colour x)

variable [TopologicalSpace Y]

instance : TopologicalSpace D.Space := TopologicalSpace.induced D.coordinates inferInstance

/-- The coordinates induce the topology. -/
theorem inducing : IsInducing D.coordinates := ⟨rfl⟩

/-- The binary code is continuous. -/
theorem continuous_code : Continuous D.code := D.inducing.continuous.fst

/-- The colour is continuous. -/
theorem continuous_colour : Continuous D.colour := D.inducing.continuous.snd

omit [TopologicalSpace Y] in
/-- The marker tails separate nodes of arbitrary heights. -/
theorem code_injective : Injective D.code := by
  intro x y he
  obtain ⟨a,ha,hm⟩ := D.fresh x (max (D.tree.height x) (D.tree.height y))
  have hx := (le_max_left _ _).trans ha
  have hy := (le_max_right _ _).trans ha
  have h := congrFun he a
  simp [code,bit,hx.not_gt,hy.not_gt,hm] at h
  exact h.mp rfl

/-- The space embeds into the product of the binary cube and the colour space. -/
theorem embedding : IsEmbedding D.coordinates :=
  ⟨D.inducing,fun _ _ he ↦ D.code_injective (congrArg Prod.fst he)⟩

instance : T2Space D.Space :=
  T2Space.of_injective_continuous D.code_injective D.continuous_code

instance [CompletelyRegularSpace Y] : CompletelyRegularSpace D.Space :=
  D.inducing.completelyRegularSpace

/-- A neighbourhood is ensured by finitely many bits and an open colour
condition. -/
theorem rectangle {U : Set D.Space} (ho : IsOpen U) {x : D.Space} (hx : x ∈ U) :
    ∃ (F : Finset OmegaOne) (V : Set Y), IsOpen V ∧ D.colour x ∈ V ∧
      ∀ y, (∀ a ∈ F, D.code y a = D.code x a) → D.colour y ∈ V → y ∈ U := by
  obtain ⟨W,hw,rfl⟩ := D.inducing.isOpen_iff.mp ho
  obtain ⟨H,V,hh,hv,hx',hm,hs⟩ := isOpen_prod_iff.mp hw (D.code x) (D.colour x) hx
  obtain ⟨F,J,hj,hJ⟩ := isOpen_pi_iff.mp hh _ hx'
  refine ⟨F,V,hv,hm,fun y hy hv' ↦ hs
    (show (D.code y,D.colour y) ∈ H ×ˢ V from ⟨hJ ?_,hv'⟩)⟩
  exact fun p hp ↦ show D.code y p ∈ J p from (hy p hp).symm ▸ (hj p hp).2

/-- The prefix order on the tree has the two colour and neighbourhood
properties used in the general results. -/
def presentation : Presentation D.Space Y where
  tree := SouslinDowker.ofBinary D.tree
  point := fun x ↦ x
  onto x := ⟨x,rfl⟩
  colour := D.colour
  continuous := D.continuous_colour
  full s y := by
    obtain ⟨b,hb,he⟩ := D.colours y (D.tree.height s)
    obtain ⟨x,hx,hs⟩ := D.tree.normal s b hb
    exact ⟨x,hs,(congrArg D.paint hx).trans he⟩
  refine_open U ho x hx := by
    obtain ⟨F,V,hv,hm,hs⟩ := D.rectangle ho hx
    obtain ⟨s,hx',hh⟩ := D.force_bits F (D.code x) x (fun _ _ _ ↦ rfl)
    exact ⟨s,V,hx',hv,hm,fun z hz ↦ hs z (hh z hz)⟩

end Data

end TopologyByExample.ProjectiveTree
