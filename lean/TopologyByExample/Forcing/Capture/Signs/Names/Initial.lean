/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Names.Represent
public import TopologyByExample.Forcing.Cardinals.CountableFunctions
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Countable searches for presentations

The arrays preceding a given entry in the catalogue form a countable
set in the model. This lets us test the existence of earlier presentations
without quantifying over an uncountable sequence of Borel tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Germ

open CaptureVertices Partition

variable {A E P r w c f g h x y z a η : ZFSet.{u}}

variable {R : ZFSet.{u} → ZFSet.{u} → Prop} {T : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Search an initial segment of a numbering for a unary test. -/
theorem initial_unary (hs : Stored V S B) (a : Algebra S B)
    (ha : A ∈ V) (hr : r ∈ V) (hi : IsInjection A (aleph1In V) r)
    (hv : η ∈ V) (he : η ⊆ aleph1In V) (hc : IsCountableIn V η)
    (hd : Definable2 V R) (ht : ∀ g ∈ A, Unary S B (R g)) :
    Unary S B fun x ↦ ∃ g ∈ A, apply r g ∈ η ∧ R g x := by
  let L := ZFSet.sep (fun g ↦ apply r g ∈ η) A
  have hl : L ∈ V := sep_mem_of_definable (by zfdef) ha
  have hli : HasInjectionIn V L η :=
    hasInjectionIn_of_isInjection_restrict hr hi hl ZFSet.sep_subset hv he
      fun g hg ↦ ⟨_, (ZFSet.mem_sep.mp hg).2, pair_apply_mem_of_isFunc hi.1 (ZFSet.mem_sep.mp hg).1⟩
  have ht' := hs.union hl (hasInjectionIn_trans hl hv omega_mem hli hc) hd
    fun g hg ↦ (ht _ (ZFSet.mem_sep.mp hg).1).test
  refine Test.unary (ht'.of_iff ?_) a
  exact fun x _ ↦ ⟨fun ⟨g, hg, h⟩ ↦ ⟨_, (ZFSet.mem_sep.mp hg).1, (ZFSet.mem_sep.mp hg).2, h⟩,
    fun ⟨g, hg, h, h'⟩ ↦ ⟨g, ZFSet.mem_sep.mpr ⟨hg, h⟩, h'⟩⟩

/-- Search the same initial segment for a binary test. -/
theorem initial_binary (hs : Stored V S B) (a : Algebra S B)
    (ha : A ∈ V) (hr : r ∈ V) (hi : IsInjection A (aleph1In V) r)
    (hv : η ∈ V) (he : η ⊆ aleph1In V) (hc : IsCountableIn V η)
    (hd : Definable3 V T) (ht : ∀ g ∈ A, Binary S B (T g)) :
    Binary S B fun x y ↦ ∃ g ∈ A, apply r g ∈ η ∧ T g x y := by
  have hS := hs.domain
  let R (g z) := ∃ x ∈ S, ∃ y ∈ S, z = ZFSet.pair x y ∧ T g x y
  have hR : Definable2 V R := by unfold R; zfdef [hd]
  have hm (g) (hg : g ∈ A) : Unary S B (R g) := by unfold R; trace_def a [ht _ hg]
  have h := initial_unary hs a ha hr hi hv he hc hR hm
  refine Read.of_iff a.toDomain (h.app (.pair (.var 0) (.var 1))) fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨g, hg, h, x, -, y, -, eq, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
    exact ⟨g, hg, h, h'⟩
  · rintro ⟨g, hg, h, h'⟩
    exact ⟨g, hg, h, _, hρ 0, _, hρ 1, rfl, h'⟩

/-- Whether the search for a representative can stop before the indicated stage. -/
theorem Catalogue.earlier (C : Catalogue V S X B A E P r w c)
    (hs : Stored V S B) (a : Algebra S B) (hf : f ∈ A) (hη : η ∈ aleph1In V) :
    Unary S B (Earlier S A E r η f) := by
  have hS := hs.domain
  have he := C.comparisons
  have hfv := trans C.arrays hf
  refine initial_unary (R := fun g x ↦ ∃ y ∈ S, same E f g x y)
    hs a C.arrays C.ranks C.index (trans aleph1In_mem hη) (isOrdinal_aleph1In.isTransitive _ hη)
    (isCountableIn_of_mem_aleph1In hη) ?_ ?_
  · unfold same row
    zfdef
  intro g hg
  trace_def a [C.meas a hf hg]

end Germ

end TopologyByExample.Forcing.CaptureSmall
