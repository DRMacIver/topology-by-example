/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinRepresentatives
public import TopologyByExample.Cardinals.Basic

/-!
# Counting disjoint families by shared columns

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open RankedP Cardinals

variable {I J : Type}

/-- Use the second array on the given columns, and the first one
everywhere else. -/
def paste (M : Set I) (x y : Power I J) : Power I J :=
  fun j ↦ ⟨((x j).val \ M) ∪ ((y j).val ∩ M),
    (finite (x j)).sdiff.union ((finite (y j)).inter_of_left _)⟩

theorem paste_agree {M : Set I} {x y : Power I J} {R : Finset J} {A : Set I}
    (h : y ∈ window x R (A ∩ M)) : paste M x y ∈ window x R A := by
  intro j hj i hi
  change (i ∈ (x j).val ∧ i ∉ M ∨ i ∈ (y j).val ∧ i ∈ M) ↔ i ∈ (x j).val
  by_cases hm : i ∈ M
  · simp [hm, h j hj i ⟨hi, hm⟩]
  simp [hm]

theorem paste_window {M : Set I} {x y : Power I J} {R : Finset J} {A : Set I}
    (h : A ⊆ M) : paste M x y ∈ window y R A := by
  intro j _ i hi
  change (i ∈ (x j).val ∧ i ∉ M ∨ i ∈ (y j).val ∧ i ∈ M) ↔ i ∈ (y j).val
  simp [h hi]

/-- Every window in the family is compatible with one of at most
ℵ₁ retained windows. Disjointness then identifies the two. -/
theorem cellularity_upper [Countable J] : cellularity (Power I J) ≤ ℵ₁ := by
  apply (cellularity_le_iff aleph0_lt_aleph_one.le).mpr
  intro D ho hd
  choose x hx using fun d : D ↦ (ho d.val d.property).2
  choose R L hc hs using
    fun d : D ↦ small ((ho d.val d.property).1.mem_nhds (hx d))
  obtain ⟨M, E, he, hl, hr⟩ := representatives x L hc
  have hE (d : D) : d ∈ E := by
    obtain ⟨e, he', hp⟩ := hr (L d ∩ M) inter_subset_right ((hc d).mono inter_subset_left)
      d (R d)
    have eq : d = e := by
      apply Subtype.ext
      by_contra hn
      exact Set.disjoint_left.mp (hd d.property e.property hn) (hs d (paste_agree hp))
        (hs e (paste_window (hl _ he')))
    exact eq.symm ▸ he'
  rwa [eq_univ_of_forall hE, mk_univ] at he

end TopologyByExample.Leptin
