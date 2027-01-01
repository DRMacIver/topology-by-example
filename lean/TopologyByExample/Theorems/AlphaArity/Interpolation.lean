/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaArity.UniformTasks
import TopologyByExample.Axioms.Bell

/-!
# Interpolation by a family of continuum many functions

On a set of size at most 2^𝔠 one can prescribe arbitrary values in a set
of size 𝔠 at fewer than 𝔠 positions. Under 𝔭 = 𝔠, one fixed family of 𝔠
functions suffices for all these prescriptions. Distinguish the indicated
positions by a small set of bits and remember the answers for the resulting
patterns of bits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal

namespace TopologyByExample.Alpha.Arity.Uniform

open CardinalCharacteristics

variable {U : Type}

/-- Prescribe the values of a function on any set of fewer than continuum
many positions by choosing a single code. -/
def Interpolates (d : Branch → U → Branch) : Prop :=
  ∀ A : Set U, #A < 𝔠 → ∀ f : U → Branch, ∃ t, ∀ u ∈ A, d t u = f u

private theorem separating (e : U ↪ Set Branch) {A : Set U} (ha : #A < 𝔠) :
    ∃ E : Set Branch, #E < 𝔠 ∧
      ∀ u ∈ A, ∀ v ∈ A, E ∩ e u = E ∩ e v → u = v := by
  have diff (p : A × A) :
      ∃ i : Branch, (i ∈ e p.1 ↔ i ∈ e p.2) → p.1.val = p.2.val := by
    by_cases h : p.1.val = p.2.val
    · exact ⟨∅, fun _ ↦ h⟩
    exact not_forall.mp (fun hall ↦ h (e.injective (Set.ext hall))) |>.imp
      fun _ hn hm ↦ (hn hm).elim
  choose w hw using diff
  refine ⟨range w, mk_range_le.trans_lt ?_, fun u hu v hv he ↦ ?_⟩
  · rw [mk_prod, lift_id]
    exact mul_lt_of_lt aleph0_le_continuum ha ha
  let p : A × A := (⟨u, hu⟩, ⟨v, hv⟩)
  apply hw p
  have h : w p ∈ range w := mem_range_self p
  exact (and_iff_right h).symm.trans
    ((show w p ∈ range w ∩ e u ↔ w p ∈ range w ∩ e v by rw [he]).trans (and_iff_right h))

private abbrev Small (X : Type) := {A : Set X // #A < 𝔠}

private abbrev Table := Small Branch × Small (Small Branch × Branch)

private def trace (E : Small Branch) (S : Set Branch) : Small Branch :=
  ⟨E.val ∩ S, (mk_le_mk_of_subset inter_subset_left).trans_lt E.property⟩

private noncomputable def value (e : U ↪ Set Branch) (P : Table) (u : U) : Branch :=
  Classical.epsilon fun b ↦ (trace P.1 (e u), b) ∈ P.2.val

private theorem tables (h : pseudoIntersectionNumber = 𝔠) : #Table ≤ 𝔠 := by
  have hm := SetTheory.martinsAxiomSigmaCentred_of_p_eq_c h
  have hb : #Branch ≤ 𝔠 := mk_set_nat.le
  have hs : #(Small Branch) ≤ 𝔠 := small_sets hm hb
  have hp : #(Small Branch × Branch) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hs hb).trans_eq continuum_mul_self
  rw [Table, mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hs (small_sets hm hp)).trans_eq continuum_mul_self

/-- One family of continuum many maps separates all prescriptions on
sets smaller than the continuum, on a domain of size at most 2^𝔠. -/
theorem interpolation (h : pseudoIntersectionNumber = 𝔠) (hu : #U ≤ 2 ^ 𝔠) :
    ∃ d : Branch → U → Branch, Interpolates d := by
  have he : #U ≤ #(Set Branch) := by rwa [mk_set, Branch, mk_set_nat]
  obtain ⟨e⟩ := he
  have empty (X : Type) : Nonempty (Small X) := ⟨∅, mk_le_aleph0.trans_lt aleph0_lt_continuum⟩
  have : Nonempty Table := ⟨(Classical.arbitrary _, Classical.arbitrary _)⟩
  obtain ⟨g, hg⟩ := codes (tables h)
  refine ⟨fun t ↦ value e (g t), fun A ha f ↦ ?_⟩
  obtain ⟨E, he, hi⟩ := separating e ha
  let F : Small Branch := ⟨E, he⟩
  let p (u : A) := (trace F (e u), f u)
  let P : Table := (F, ⟨range p, mk_range_le.trans_lt ha⟩)
  obtain ⟨t, ht⟩ := hg P
  refine ⟨t, fun u hu ↦ ?_⟩
  change value e (g t) u = f u
  rw [ht]
  have hm : (trace F (e u), value e P u) ∈ range p :=
    Classical.epsilon_spec (p := fun b ↦ (trace F (e u), b) ∈ range p)
      ⟨f u, ⟨u, hu⟩, rfl⟩
  obtain ⟨v, hv⟩ := hm
  have hvu := hi v.val v.property u hu (congrArg (fun z ↦ z.1.val) hv)
  exact (congrArg Prod.snd hv).symm.trans (congrArg f hvu)

end TopologyByExample.Alpha.Arity.Uniform
