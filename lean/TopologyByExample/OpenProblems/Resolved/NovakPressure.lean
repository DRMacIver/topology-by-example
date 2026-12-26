/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Admissions
import TopologyByExample.OpenProblems.Resolved.NovakCube
import TopologyByExample.OpenProblems.Resolved.NovakRows

/-!
# TBE-OP-11198. Large character in the countable modification of Novák's space

Index the countable rows of the cube construction by the members of a proposed
small neighbourhood base at the zero point. Choose one point in each base
member from its row. The choices accumulate at zero in the modified topology.
But on any countable subcollection we can interpolate all the thresholds by
a single column. The corresponding bit separates that subcollection from zero,
contradicting the definition of the modification.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology Cardinal
open TopologyByExample.NovakAccumulation
open TopologyByExample.Cardinals
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Resolved.NovakRows

/-- Every subspace of βℕ meeting every infinite closed subset has character
strictly above two to the continuum after the countable modification. -/
public theorem high_character {S : Set (Ultrafilter ℕ)}
    (hS : ∀ L : Set (Ultrafilter ℕ), IsClosed L → L.Infinite → ∃ x ∈ S, x ∈ L) :
    2 ^ 𝔠 < character (CountableModification S) := by
  classical
  apply lt_of_not_ge
  intro h
  obtain ⟨p, v, hv, hz, hd⟩ := cube_rows hS
  let e : S ≃ CountableModification S := CountableModification.of
  obtain ⟨B, ho, hb, hB⟩ := (character_le_iff aleph0_lt_kappa.le).mp h (e p)
  obtain ⟨g, hg⟩ := rows B hB
  have choose_one (b : B) : ∃ x : S, e x ∈ b.val ∧
      ∃ n, ∀ i, n ≤ g b i → v x i = true := by
    obtain ⟨D, hc, hp, hD⟩ := hd (g b)
    have hcl : e p ∈ closure (e '' D) :=
      (CountableModification.mem_closure_countable hc).mpr hp
    obtain ⟨u, hu⟩ := ho b.val b.property
    obtain ⟨_, hx, x, hxd, rfl⟩ := mem_closure_iff.mp hcl b.val u hu
    exact ⟨x, hx, hD x hxd⟩
  choose x hx m hm using choose_one
  have hcl : e p ∈ closure (e '' range x) := by
    refine mem_closure_iff.mpr fun W hw hp ↦ ?_
    obtain ⟨b, hb', hsub⟩ := hb W hw hp
    let t : B := ⟨b, hb'⟩
    exact ⟨e (x t), hsub (hx t), mem_image_of_mem e (mem_range_self t)⟩
  obtain ⟨C, hs, hc, hp⟩ := CountableModification.mem_closure_iff.mp hcl
  have pick (c : C) : ∃ b : B, x b = c.val := by
    obtain ⟨_, ⟨b, rfl⟩, he⟩ := hs c.property
    exact ⟨b, e.injective he⟩
  choose j hj using pick
  have : Countable C := hc.to_subtype
  obtain ⟨i, hi⟩ := hg (range j) (countable_range j) m
  have wall : IsClosed {y | v y i = true} :=
    isClosed_eq ((continuous_apply i).comp hv) continuous_const
  have sub : C ⊆ {y | v y i = true} := by
    intro y hy
    let c : C := ⟨y, hy⟩
    change v c.val i = true
    rw [← hj c]
    exact hm (j c) i (hi _ (mem_range_self c)).ge
  have bad : v p i = true := closure_minimal sub wall hp
  rw [hz] at bad
  contradiction

/-- Every admissible selection violates the proposed bound. -/
public theorem selection_character {f : NovakRecursion.Index κ → Ultrafilter ℕ}
    (hf : Standard.NovakSelection f) :
    2 ^ 𝔠 < character (CountableModification ↥(principals ∪ range f)) := by
  apply high_character
  intro L hL hInf
  obtain ⟨D, hsub, hc, hd⟩ := hInf.exists_subset_countable_infinite
  obtain ⟨a, ha⟩ := enumeration.surjective (⟨D, hc, hd⟩ : Family)
  have he := hf.2.1 a
  rw [ha] at he
  exact ⟨f a, Or.inr (mem_range_self a), closure_minimal hsub hL he.1⟩

/-- The proposed bound fails even for the designated selection. -/
public theorem op11198 : ¬ TightNovakCharacterBound := by
  intro h
  exact (selection_character Standard.novakSelection_chosen).not_ge
    (h _ Standard.novakSelection_chosen)

end TopologyByExample.OpenProblems.Resolved.NovakRows
