/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.TinyBundle003
public import Mathlib.SetTheory.Cardinal.SchroederBernstein

/-!
# The range of a selection in Novák's construction

Let `P` be a set of nonprincipal ultrafilters on `ℕ` which is disjoint from its image under the
involution of Novák's construction. If distinct points of `P` can be assigned to the countably
infinite sets of the enumeration, each eligible for its set, then `P` is the range of a selection.
Conversely each point `z` of `P` is eligible for the set consisting of the principal ultrafilters
and the image of `z`, and the relational form of the Schröder–Bernstein theorem applies.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. The matching lemma was extracted by Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

public section

open Set
open TopologyByExample.NovakAccumulation TopologyByExample.NovakInvolution

namespace TopologyByExample.NovakPartition

/-- The stages of the recursion. -/
abbrev Stage : Type := NovakRecursion.Index κ

/-- The image of a nonprincipal ultrafilter under the involution is nonprincipal. -/
theorem extension_notMem_principals {u : Ultrafilter ℕ} (h : u ∉ principals) :
    extension u ∉ principals := by
  rintro ⟨n, hn⟩
  exact h ⟨swap n, by rw [← extension_pure, hn, extension_involutive]⟩

/-- A set of nonprincipal ultrafilters disjoint from its image is the range of a selection when
distinct eligible points can be chosen in it. -/
theorem exists_selection {P : Set (Ultrafilter ℕ)} (hP : ∀ p ∈ P, p ∉ principals)
    (hd : ∀ p ∈ P, ∀ q ∈ P, p ≠ extension q) {f : Stage → Ultrafilter ℕ}
    (hf : Function.Injective f) (hfP : ∀ a, f a ∈ P) (he : ∀ a, f a ∈ eligible (enumeration a)) :
    ∃ g, Cardinals.Standard.NovakSelection g ∧ range g = P := by
  let e : P → Stage := fun p ↦ enumeration.symm
    (adjoin ⟨extension p.val, extension_notMem_principals (hP _ p.property)⟩)
  have hinj : Function.Injective e := by
    intro p q h
    have h1 := congrArg Subtype.val (adjoin_injective (enumeration.symm.injective h))
    exact Subtype.ext (extension_involutive.injective h1)
  have hmem (p : P) : p.val ∈ eligible (enumeration (e p)) := by
    have h1 : (enumeration (e p)).val = insert (extension p.val) principals := by
      simp only [e, Equiv.apply_symm_apply]
      rfl
    refine ⟨?_, ?_⟩
    · rw [h1]
      exact closure_mono (subset_insert _ _) (denseRange_pure p.val)
    · rw [h1]
      rintro ((h | h) | h)
      · exact extension_ne _ h.symm
      · exact hP _ p.property h
      · exact hP _ p.property h
  obtain ⟨g, hg, hge⟩ := Function.Embedding.schroeder_bernstein_of_rel
    (f := fun a ↦ (⟨f a, hfP a⟩ : P)) (fun a b h ↦ hf (congrArg Subtype.val h)) hinj
    (fun a p ↦ p.val ∈ eligible (enumeration a)) he hmem
  refine ⟨fun a ↦ (g a).val, ⟨Subtype.val_injective.comp hg.1, hge, ?_⟩, ?_⟩
  · refine disjoint_left.mpr ?_
    rintro _ ⟨a, rfl⟩ ⟨_, ⟨b, rfl⟩, h⟩
    exact hd _ (g a).property _ (g b).property h.symm
  · ext p
    constructor
    · rintro ⟨a, rfl⟩
      exact (g a).property
    · intro hp
      obtain ⟨a, ha⟩ := hg.2 ⟨p, hp⟩
      exact ⟨a, congrArg Subtype.val ha⟩

end TopologyByExample.NovakPartition
