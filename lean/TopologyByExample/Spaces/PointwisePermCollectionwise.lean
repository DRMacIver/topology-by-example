/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermWitnesses
public import TopologyByExample.Theorems.CollectionwiseNormal

/-!
# Collectionwise normality of the countably supported group

A branch cannot always meet two members of a discrete family, since
witnesses from distinct members would have a common limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

theorem restricted_collectionwise (hs : d.Supported) (hc : d.ContainsCountable) :
    CollectionwiseNormalSpace d.Space := by
  classical
  constructor
  intro S _ hd
  let Q (C : Set d.Space) :=
    ∀ i j : S, (C ∩ i.val).Nonempty → (C ∩ j.val).Nonempty → i = j
  have hx (C : Set d.Space) : ∃ a b, ¬Q C → a ∈ C ∧ b ∈ C ∧
      ∃ i j : S, a ∈ i.val ∧ b ∈ j.val ∧ i ≠ j := by
    by_cases h : Q C
    · exact ⟨1, 1, fun hn ↦ (hn h).elim⟩
    unfold Q at h
    push Not at h
    obtain ⟨i, j, ⟨a, ha, hi⟩, ⟨b, hb, hj⟩, hij⟩ := h
    exact ⟨a, b, fun _ ↦ ⟨ha, hb, i, j, hi, hj, hij⟩⟩
  choose a b h using hx
  obtain ⟨P, hp⟩ := d.witness_plan hs hc a b
  have hq (g) : ∃ n, Q (d.cell P g n) := by
    by_contra! hn
    have hm (n) := h _ (hn n)
    obtain ⟨f, h₁, h₂⟩ := hp g (fun n ↦ (hm n).1) (fun n ↦ (hm n).2.1)
    obtain ⟨W, ho, hw, he⟩ := hd f
    have hu := ho.eventually_mem hw
    obtain ⟨n, ha, hb⟩ := ((h₁.eventually hu).and (h₂.eventually hu)).exists
    obtain ⟨i, j, hi, hj, hij⟩ := (hm n).2.2
    exact hij (he _ _ ⟨_, ha, hi⟩ ⟨_, hb, hj⟩)
  obtain ⟨V, hv, he⟩ := d.partition P Q hq
  let U := fun i : S ↦ {g | (V g ∩ i.val).Nonempty}
  refine ⟨U, ?_, fun i g hg ↦ ⟨g, (hv g).1, hg⟩, ?_⟩
  · intro i
    refine isOpen_iff_mem_nhds.mpr fun g hg ↦
      mem_of_superset ((hv g).2.1.mem_nhds (hv g).1) fun f hf ↦ ?_
    change (V f ∩ i.val).Nonempty
    rwa [he _ _ hf]
  exact fun i j hij ↦ disjoint_left.mpr fun g hi hj ↦ hij ((hv g).2.2 i j hi hj)

end Data

end TopologyByExample.PointwisePerm
