/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportPieces
import all TopologyByExample.Spaces.RankedSupports

/-!
# Finite supports and admitted labels

For either rule, finite sets of admitted labels give points. Even
one repeated child can be named in continuum many ways.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.RankedSupports

/-- Admission rules accepting all finite supports with children of lower rank. -/
structure Rich (V : Label → Prop) : Prop extends Rules V where
  /-- Finite sets of children need no further tests. -/
  finite : ∀ ⦃a⦄, (supp a).Finite → (∀ d ∈ supp a, rank d < rank a ∧ V d) → V a

/-- The original test is automatic for finite sets. -/
theorem rich : Rich Valid where
  toRules := rules
  finite _ hf hv := (valid_iff _).mpr
    ⟨hv, fun _ _ _ ↦ ⟨_, hf, fun _ hd _ ↦ hd⟩⟩

namespace Rich

variable {V : Label → Prop}

/-- A function supported on finitely many admitted labels is a point. -/
theorem mem_rows (hv : Rich V) {x : Label → Bool}
    (hf : {d | x d = true}.Finite) (ha : ∀ d, x d = true → V d) : x ∈ rows V := by
  obtain ⟨r, hr⟩ := OmegaOne.bddAbove_of_countable (hf.countable.image rank)
  obtain ⟨t, ht⟩ := exists_gt r
  obtain ⟨a, he, hs⟩ := realize _ hf.countable t
  refine ⟨a, hv.finite (hs.symm ▸ hf) ?_, ?_⟩
  · rw [hs, he]
    exact fun d hd ↦ ⟨(hr (mem_image_of_mem rank hd)).trans_lt ht, ha _ hd⟩
  funext d
  rw [Bool.eq_iff_iff, code_true, hs, mem_ofPred_eq]

/-- The point of empty support. -/
theorem empty_mem (hv : Rich V) : (fun _ ↦ false) ∈ rows V :=
  hv.mem_rows (by simp) (by simp)

/-- Varying the domain of the constant child map gives continuum many labels. -/
theorem many (hv : Rich V) : ∃ f : Set ℕ → {d // V d}, Function.Injective f := by
  obtain ⟨a, ha, -⟩ := hv.empty_mem
  obtain ⟨r, hr⟩ := exists_gt (rank a)
  let b (s : Set ℕ) := Label.node r s fun _ ↦ a
  have hs (s : Set ℕ) : supp (b s) ⊆ {a} := by
    rintro _ ⟨_, rfl⟩
    rfl
  have hb (s) : V (b s) := by
    apply hv.finite ((finite_singleton _).subset (hs s))
    rintro _ ⟨_, rfl⟩
    exact ⟨hr, ha⟩
  refine ⟨fun s ↦ ⟨b s, hb s⟩, ?_⟩
  intro s t h
  exact congrArg (fun z ↦ match z with | Label.node _ I _ => I) (congrArg Subtype.val h)

end Rich

end TopologyByExample.RankedSupports

namespace TopologyByExample.RankedIdeal

open RankedSupports

/-- The ideal rule also accepts every finite support over earlier admitted labels. -/
theorem rich : Rich Valid where
  toRules := rules
  finite _ hf hv := valid_single hv fun _ _ _ ↦ ⟨_, hf, fun _ hd _ ↦ hd⟩

end TopologyByExample.RankedIdeal
