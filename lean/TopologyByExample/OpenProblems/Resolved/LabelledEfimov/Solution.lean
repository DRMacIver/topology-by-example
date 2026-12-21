/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.Resolved.LabelledEfimov.Normal
public import TopologyByExample.Axioms.Independence.Constructibility
import TopologyByExample.Axioms.Independence.Diamond
import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
import TopologyByExample.Theorems.DenseInjectiveSequence

/-!
# A completely normal compactum of uncountable tightness without convergent sequences

Under constructibility, resolve the countable ordinals by the connected Fedorchuk space,
with the labelled interval partitions obtained from diamond-star. This proves the
existence direction of TBE-OP-4815.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LabelledEfimov

open EfimovResolution Forcing

/-- In a crowded space all tails of a dense sequence are dense. -/
public theorem denseTails_of_denseRange {X : Type} [TopologicalSpace X] [T1Space X]
    (hx : ∀ x : X, ¬ IsOpen ({x} : Set X)) {f : ℕ ↪ X} (hf : DenseRange f) :
    DenseTails f := by
  rintro V ho ⟨x, hxv⟩ k
  let S := f '' Iio k
  have hs : S.Finite := (finite_Iio _).image _
  have hne : (V \ S).Nonempty := by
    by_contra h
    have hsub : V ⊆ S := fun y hy ↦ by_contra fun h' ↦ h ⟨y, hy, h'⟩
    have he : V \ (S \ {x}) = {x} := by
      ext y
      constructor
      · exact fun hy ↦ by_contra fun h' ↦ hy.2 ⟨hsub hy.1, h'⟩
      rintro rfl
      exact ⟨hxv, fun h' ↦ h'.2 rfl⟩
    exact hx x (he ▸ ho.sdiff (hs.sdiff (t := {x})).isClosed)
  obtain ⟨n, hn, hn'⟩ := hf.exists_mem_open (ho.sdiff hs.isClosed) hne
  exact ⟨n, le_of_not_gt fun h ↦ hn' ⟨n, h, rfl⟩, hn⟩

/-- TBE-OP-4815 holds in the constructible universe. -/
public theorem op4815 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    FrontierMined.ChFrontier26NotCountTightAndNotConvSeqAndT5 := by
  obtain ⟨G⟩ := scheme_of_axL hL
  let d := diamond_of_satisfies_axL_univ hL
  have := ConnectedFedorchuk.separableSpace (h := d)
  obtain ⟨g, hg, hd⟩ := exists_injective_denseRange (ConnectedFedorchuk.Space d)
  let f : ℕ ↪ ConnectedFedorchuk.Space d := ⟨g, hg⟩
  exact ⟨Space G f, inferInstance, inferInstance, inferInstance, not_countablyTight G f,
    no_seq G f ConnectedFedorchuk.not_hasNontrivialConvergentSequence,
    completelyNormal G f (denseTails_of_denseRange not_isOpen_singleton_of_preconnected hd)⟩

end TopologyByExample.OpenProblems.Resolved.LabelledEfimov
