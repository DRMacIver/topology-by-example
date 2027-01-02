/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaArity.Interpolation
public import TopologyByExample.Theorems.AlphaArity.UniformPatterns

/-!
# Independent product patterns on as many as 2^𝔠 families

A single answer gives one local answer for each family. Choose the
interpolation maps so that the local answers of fewer than continuum
many families can be prescribed simultaneously. Thus any admissible
patterns on the individual families can be realised together, with no
extra obstruction on combining products below the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal

namespace TopologyByExample.Alpha.Arity

open CardinalCharacteristics

variable {U V J : Type} {Q : U → ∀ J : Type, (J → V) → Prop}

/-- The list of factors belonging to family u, with their original positions. -/
def sublist (f : J → U × V) (u : U) : {j // (f j).1 = u} → V :=
  fun i ↦ (f i.val).2

namespace Uniform

variable {d : Branch → U → Branch}

private def combined (d : Branch → U → Branch) (R : U → V → Rule) (p : U × V) : Rule :=
  fun b t ↦ R p.1 p.2 b (d t p.1)

private theorem total_combined (hd : Interpolates d) {R : U → V → Rule}
    (hR : ∀ u v, Total (R u v)) (p : U × V) : Total (combined d R p) := by
  intro b
  obtain ⟨y, hy⟩ := hR p.1 p.2 b
  obtain ⟨t, ht⟩ := hd {p.1} (mk_le_aleph0.trans_lt aleph0_lt_continuum) fun _ ↦ y
  refine ⟨t, ?_⟩
  unfold combined
  rw [ht p.1 rfl]
  exact hy

private theorem compatible_combined (hd : Interpolates d) (R : U → V → Rule)
    (f : J → U × V) (hj : #J < 𝔠) :
    Compatible (combined d R ∘ f) ↔ ∀ u, Compatible (R u ∘ sublist f u) := by
  classical
  constructor
  · intro h u b
    let c (j : J) := if e : (f j).1 = u then b ⟨j, e⟩ else ∅
    obtain ⟨t, ht⟩ := h c
    refine ⟨d t u, fun i ↦ ?_⟩
    simpa only [comp_apply, combined, c, dite_eq_left i.property, i.property, sublist]
      using ht i.val
  intro h b
  choose w hw using fun u ↦ h u (fun i ↦ b i.val)
  let g : J → U := Prod.fst ∘ f
  obtain ⟨t, ht⟩ := hd (range g) (mk_range_le.trans_lt hj) w
  refine ⟨t, fun j ↦ ?_⟩
  change R (f j).1 (f j).2 (b j) (d t (g j))
  rw [ht (g j) (mem_range_self j)]
  exact hw (g j) ⟨j, rfl⟩

/-- Combine any representable criteria on up to 2^𝔠 families. The
individual families need not have a size bound. -/
theorem independent (h : pseudoIntersectionNumber = 𝔠) (hu : #U ≤ 2 ^ 𝔠)
    (hq : ∀ u, Representable (Q u)) :
    ∃ (X : U × V → Type) (_ : ∀ p, TopologicalSpace (X p)), (∀ p, Witness (X p)) ∧
      ∀ (J : Type) (f : J → U × V),
        Outcome J (∀ j, X (f j)) (#J < 𝔠 ∧ ∀ u, Q u _ (sublist f u)) := by
  choose R hR hp using hq
  obtain ⟨d, hd⟩ := interpolation h hu
  obtain ⟨X, t, hw, ho⟩ := realize_rules h
  refine ⟨X ∘ combined d R, fun _ ↦ t _, fun p ↦ hw _ (total_combined hd hR p), fun J f ↦ ?_⟩
  refine (ho J (combined d R ∘ f)).congr (and_congr_right fun hj ↦ ?_)
  rw [compatible_combined hd R f hj]
  refine forall_congr' fun u ↦ ?_
  rw [hp]
  exact (and_iff_right ((mk_subtype_le _).trans_lt hj)).symm

end Uniform

end TopologyByExample.Alpha.Arity
