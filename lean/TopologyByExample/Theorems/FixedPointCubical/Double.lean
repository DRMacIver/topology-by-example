/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Sheets
public import TopologyByExample.Theorems.FixedPointCubical.Relabel

/-!
# Exchanging the two chart lifts

A nerve cocycle gives two charts over each original chart. Every
overlap in the original nerve lifts using exactly one of the two
choices once the first lift has been made.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

variable {c : ι → ι → Bit} {L : ι × Bit → Set X} {d : A.Cycle c}

theorem Coherent.double (h : Coherent U A) (d : A.Cycle c) :
    Coherent (U ∘ Prod.fst) (Nerve.double d) := by
  refine ⟨fun _ ↦ h.target _, fun a i j k hi hj hk he hf ↦ ?_⟩
  have hg := h.glue hi hj hk he.1 hf.1
  refine ⟨hg, ?_⟩
  rw [← d he.1 hf.1 hg, he.2, hf.2, add_assoc, ← add_assoc j.2, bit_double, zero_add]

/-- The non-identity permutation above one label. -/
def twist (i : ι × Bit) : ι × Bit := (i.1, i.2 + 1)

theorem twist_twice (i : ι × Bit) : twist (twist i) = i := by
  simp [twist, add_assoc]

theorem twist_edge (d : A.Cycle c) (i j : ι × Bit)
    (e : (Nerve.double d).edge i j) : (Nerve.double d).edge (twist i) (twist j) := by
  refine ⟨e.1, e.2.trans ?_⟩
  simp only [twist, add_add_add_comm i.2 1 j.2 1, bit_double, add_zero]

theorem twist_free (d : A.Cycle c) (i : ι × Bit) : ¬(Nerve.double d).edge i (twist i) := by
  intro he
  have ht : c i.1 i.1 = i.2 + (i.2 + 1) := he.2
  rw [d.diag, ← add_assoc, bit_double, zero_add] at ht
  exact zero_ne_one ht

theorem twist_split (d : A.Cycle c) (i j : ι × Bit) (he : A.edge i.1 j.1) :
    (Nerve.double d).edge i j ∨ (Nerve.double d).edge i (twist j) := by
  have aux : ∀ a b : Bit, a = b ∨ a = b + 1 := by decide
  rcases aux (c i.1 j.1) (i.2 + j.2) with h | h
  · exact .inl ⟨he, h⟩
  exact .inr ⟨he, h.trans (add_assoc ..)⟩

theorem Atlas.mirror (h : Atlas π (U ∘ Prod.fst) (Nerve.double d) L) :
    ∃ j, Mirror π j ∧ ∀ i, MapsTo j (L i) (L (twist i)) := by
  obtain ⟨j, hj, he⟩ := h.relabel h (f := twist) (fun _ ↦ subset_rfl) (twist_edge d)
  refine ⟨j, ⟨hj, fun x ↦ ?_, fun x ↦ ?_⟩, he⟩
  · obtain ⟨i, hi⟩ := h.cover x
    have hv := he _ (he _ hi)
    rw [twist_twice] at hv
    exact h.inj i hv hi ((hj.coord _).trans (hj.coord x))
  obtain ⟨i, hi⟩ := h.cover x
  exact fun hx ↦ twist_free d i (h.edge hi (hx ▸ he _ hi))

end TopologyByExample.FixedPointIndex.Cubical
