/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoTorusGroup
public import TopologyByExample.Theorems.PolishSpacesExamples
public import Mathlib.Topology.Instances.ZMod

/-!
# Connected pseudocompact groups with the Ramsey property

Pair any infinite Ramsey subgroup of the torus with the matrix
of generators. The construction preserves the original selection
properties. The groups of binary functions supply concrete inputs
via the two-element subgroup of the circle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Cardinal

namespace TopologyByExample.Alpha.Torus

/-- Data for the cardinal estimates. Translating the input into a set
containing zero makes the original rows available as witnesses. -/
structure Input where
  /-- The matrix determining all translates. -/
  a : Matrix
  /-- The set copied at each translate. -/
  S : Set K
  /-- The set contains zero, so the rows belong to the extension. -/
  zero : 0 ∈ S

/-- The union of the translated copies of the specified subset. -/
abbrev Input.Carrier (d : Input) := ↥(d.a.extension d.S)

/-- Parameters for the family of connected examples. -/
structure Base where
  /-- The matrix determining all translates. -/
  a : Matrix
  /-- The initial subgroup in the first component. -/
  group : AddSubgroup K
  /-- The initial subgroup is infinite. -/
  infinite : Infinite group
  /-- The initial subgroup has the Ramsey property. -/
  ramsey : Ramsey group

namespace Base

variable (b : Base)

/-- Forget the subgroup structure for the cardinal estimates. -/
abbrev input : Input := ⟨b.a, b.group, b.group.zero_mem⟩

/-- The subgroup formed from the translated copies. -/
abbrev Carrier := ↥(b.a.group b.group)

/-- The lower gap in the base. -/
def Three := ¬Space .two b.group

/-- The upper gap in the base. -/
def Two := Space .two b.group ∧ ¬Space .half b.group

/-- The original copy lies over zero. -/
theorem embedding : IsClosedEmbedding (b.a.copy b.group 0) := b.a.closed_copy _ _

/-- The extension contains the infinite input group. -/
instance : Infinite b.Carrier := by
  have := b.infinite
  exact Infinite.of_injective _ b.embedding.injective

/-- The rows are dense and connected in the extension. -/
instance : ConnectedSpace b.Carrier := b.a.connected_extension _ ⟨0, b.group.zero_mem⟩

/-- The extension is a full subset of the product. -/
instance : PseudocompactSpace b.Carrier :=
  (b.a.full_extension _ ⟨0, b.group.zero_mem⟩).pseudocompact

theorem admits : AdmitsTopologicalGroupStructure b.Carrier :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

theorem copies : SequentialCopies b.Carrier b.group := b.a.copies _

/-- Iterated limits in the extension admit a Ramsey triangle. -/
theorem selection : Ramsey b.Carrier := b.copies.ramsey b.ramsey

theorem alpha_three : Space .three b.Carrier := b.selection.three

theorem alpha_two (h : b.Two) : Space .two b.Carrier := b.copies.space h.1

theorem not_two (h : b.Three) : ¬Space .two b.Carrier :=
  fun hy ↦ h (b.copies.space_iff.mp hy)

theorem not_half (h : b.Two) : ¬Space .half b.Carrier :=
  fun hy ↦ h.2 (b.copies.space_iff.mp hy)

end Base

/-- Binary functions on at most continuum many coordinates can be used as inputs. -/
theorem binary {X J : Type} [AddCommGroup X] [TopologicalSpace X] [Infinite X]
    (hj : #J ≤ 𝔠) {f : X →+ (J → ZMod 2)} (hf : IsEmbedding f) (hr : Ramsey X) :
    ∃ b : Base, Nonempty (X ≃ₜ b.group) := by
  let u : ZMod 2 →+ T := ZMod.toAddCircle
  have hu : IsEmbedding u := ((continuous_of_discreteTopology :
    Continuous u).isClosedEmbedding (ZMod.toAddCircle_injective 2)).isEmbedding
  let g : X →+ (J → T) := AddMonoidHom.pi fun j ↦ u.comp ((Pi.evalAddMonoidHom _ j).comp f)
  have hg : IsEmbedding g := (IsEmbedding.piMap fun _ : J ↦ hu).comp hf
  obtain ⟨p, hp⟩ := pad hj
  let v := p.comp g
  have hv : IsEmbedding v := hp.comp hg
  let e : X ≃ₜ v.range := hv.toHomeomorph
  obtain ⟨a⟩ := matrix
  exact ⟨⟨a, v.range, Infinite.of_injective _ e.injective, hr.inducing e.symm.isInducing⟩, ⟨e⟩⟩

end TopologyByExample.Alpha.Torus
