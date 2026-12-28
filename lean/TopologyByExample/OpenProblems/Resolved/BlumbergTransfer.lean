/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.NhdsWithin
public import Mathlib.Topology.Constructions
import Mathlib.Tactic.Choose

/-!
# Transferring Blumberg's property along dense embeddings and sections

Given an arbitrary real function on Y, pull it back to X along a map s.
Two conditions suffice to push a set of continuity back to Y. The image
of a dense set must stay dense, and continuity after composing with s
must imply continuity before composing. The map s itself need not be
continuous.

A section of a continuous surjection with the open-set condition below
works, even after taking an arbitrary power. The lift of a basic open set
asks for only finitely many nonempty open sets in the base.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Blumberg

/-- Every real function is continuous on a dense subspace. -/
public abbrev Property (X : Type) [TopologicalSpace X] : Prop :=
  ∀ f : X → ℝ, ∃ D : Set X, Dense D ∧ Continuous (fun x : D ↦ f x.val)

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem via (s : X → Y) (hd : ∀ D : Set X, Dense D → Dense (s '' D))
    (hc : ∀ (Z : Type) [TopologicalSpace Z] (g : Z → X), Continuous (s ∘ g) → Continuous g)
    (hx : Property X) : Property Y := by
  intro f
  obtain ⟨D, hD, h⟩ := hx (f ∘ s)
  have pull (y : s '' D) : ∃ x : D, s x.val = y.val := by
    obtain ⟨x, hx', he⟩ := y.property
    exact ⟨⟨x, hx'⟩, he⟩
  choose g hg using pull
  have hg' : Continuous g := by
    apply IsEmbedding.subtypeVal.continuous_iff.mpr
    apply hc
    have he : s ∘ (Subtype.val ∘ g) = Subtype.val := funext hg
    rw [he]
    exact continuous_subtypeVal
  refine ⟨s '' D, hd D hD, ?_⟩
  exact (h.comp hg').congr fun y ↦ congrArg f (hg y)

/-- A dense embedding carries the property from the domain to the codomain. -/
public theorem embed {s : X → Y} (he : IsEmbedding s) (hr : DenseRange s) :
    Property X → Property Y :=
  via s (fun _ ↦ hr.dense_image he.continuous) (fun _ _ _ ↦ he.continuous_iff.mpr)

/-- The property passes along a homeomorphism. -/
public theorem along (e : X ≃ₜ Y) : Property X → Property Y :=
  embed e.isEmbedding e.surjective.denseRange

/-- Every nonempty open set in the domain contains the full inverse image
of a nonempty open set. -/
public abbrev Covers (p : Y → X) : Prop :=
  ∀ U : Set Y, IsOpen U → U.Nonempty →
    ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧ p ⁻¹' W ⊆ U

/-- Take a section of a continuous surjection, with no continuity assumption
on the section. -/
public theorem section_power (ι : Type) {p : Y → X} (hp : Continuous p)
    (hs : Function.Surjective p) (h : Covers p) :
    Property (ι → X) → Property (ι → Y) := by
  classical
  choose s hps using hs
  let S (x : ι → X) (i : ι) := s (x i)
  refine via S ?_ ?_
  · intro D hD
    rw [dense_iff_inter_open]
    rintro U hu ⟨y, hy⟩
    obtain ⟨I, u, ho, sub⟩ := isOpen_pi_iff.mp hu y hy
    have localBox (i : ι) : ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧
        (i ∈ I → p ⁻¹' W ⊆ u i) := by
      by_cases hi : i ∈ I
      · obtain ⟨W, hw, hn, hd⟩ := h _ (ho i hi).1 ⟨_, (ho i hi).2⟩
        exact ⟨W, hw, hn, fun _ ↦ hd⟩
      exact ⟨univ, isOpen_univ, ⟨p (y i), mem_univ _⟩, fun h' ↦ (hi h').elim⟩
    choose W hw hn hd using localBox
    choose z hz using hn
    obtain ⟨x, hx, hD'⟩ := dense_iff_inter_open.mp hD ((I : Set ι).pi W)
      (isOpen_set_pi I.finite_toSet fun i _ ↦ hw i) ⟨z, fun i _ ↦ hz i⟩
    refine ⟨S x, sub ?_, x, hD', rfl⟩
    intro i hi
    apply hd i hi
    change p (s (x i)) ∈ W i
    rw [hps]
    exact hx i hi
  · intro Z _ g hg
    refine continuous_pi fun i ↦ ?_
    have hh := hp.comp ((continuous_apply i).comp hg)
    exact hh.congr fun z ↦ hps (g z i)

end TopologyByExample.OpenProblems.Resolved.Blumberg
