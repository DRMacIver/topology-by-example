/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsImages
public import TopologyByExample.Spaces.DiamondRowsCompression

/-!
# Compact and separable subspaces of finite powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DiamondRows

open Tsaban

namespace Construction

variable (C : Construction) {J : Type}

/-- In a countable power, restricting the columns induces an embedding
on every countably compact subspace. In particular it has a countable base. -/
theorem compact_second [Countable J] {A : Set (J → C.Space)} (ha : IsCountablyCompact A) :
    SecondCountableTopology A := by
  have := C.power J
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha.isCompact
  obtain ⟨D, hd, hi⟩ := Matching.separates C.matched.hasMatching
  have := hd.to_subtype
  let f : A → J → D → Bool := fun x j i ↦ (x.val j).val i
  have hc : Continuous f := continuous_pi fun j ↦ continuous_pi fun i ↦
    (continuous_apply i.val).comp (continuous_subtypeVal.comp
      ((continuous_apply j).comp continuous_subtypeVal))
  have he : Function.Injective f :=
    fun _ _ h ↦ Subtype.ext (funext fun j ↦ hi (congrFun h j))
  exact (hc.isClosedEmbedding he).isEmbedding.secondCountableTopology

/-- The separable subspaces of finite powers are precisely the countable ones. -/
theorem finite_separable [Finite J] (A : Set (J → C.Space)) :
    SeparableSpace A ↔ A.Countable := by
  constructor
  · intro _
    obtain ⟨D, hd, -, hh⟩ := exists_countable_dense_subset A
    exact (C.finite_closure hd).mono hh
  · intro h
    have := h.to_subtype
    infer_instance

/-- A countably compact subspace of a finite power is countable. -/
theorem compact_countable [Finite J] {A : Set (J → C.Space)} (ha : IsCountablyCompact A) :
    A.Countable := by
  have := C.compact_second ha
  exact (C.finite_separable A).mp inferInstance

end Construction

end TopologyByExample.DiamondRows
