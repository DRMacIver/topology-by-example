/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPseudocharacterCompact
import Mathlib.Tactic.TypeStar

/-!
# Countable closed pseudocharacter and selection from open sets

A subsequence confined to shrinking neighbourhoods of a point cannot
cluster elsewhere. Use feeble compactness for sequences of open sets
and countable pracompactness for sequences chosen in a dense subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.CountableClosedPseudocharacter

variable {X : Type*} [TopologicalSpace X]

private theorem diagonal {P : ℕ → ℕ → Prop} (h : ∀ n, ∃ᶠ k in atTop, P n k) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ n, P n (φ n) := by
  choose g hgt hg using fun n ↦ frequently_atTop'.mp (h n)
  let φ (n : ℕ) : ℕ := Nat.rec (g 0 0) (fun i k ↦ g (i + 1) k) n
  refine ⟨φ, strictMono_nat_of_lt_succ fun i ↦ hgt (i + 1) (φ i), ?_⟩
  rintro (_ | n)
  · exact hg 0 0
  exact hg _ (φ n)

private theorem cluster_eq {x : X} {B : ℕ → Set X} (hd : Antitone B)
    (he : (⋂ n, closure (B n)) = {x}) {y : X}
    (hy : ∀ V ∈ 𝓝 y, ∃ᶠ n in atTop, (V ∩ B n).Nonempty) : y = x := by
  refine he.subset (mem_iInter.mpr fun n ↦ mem_closure_iff_nhds.mpr fun V hv ↦ ?_)
  obtain ⟨m, hmn, z, hz, hz'⟩ := frequently_atTop.mp (hy V hv) n
  exact ⟨z, hz, hd hmn hz'⟩

private theorem meets {x : X} {B U : ℕ → Set X} (hd : Antitone B)
    (he : (⋂ n, closure (B n)) = {x}) (hf : FeeblyCompactSpace X)
    (ho : ∀ n, IsOpen (U n)) (hn : ∀ n, (U n).Nonempty) (hs : ∀ n, U n ⊆ B n) :
    ∀ V ∈ 𝓝 x, ∀ᶠ n in atTop, (V ∩ U n).Nonempty := by
  intro V hv
  by_contra hp
  obtain ⟨φ, hφ, hm⟩ := extraction_of_frequently_atTop (not_eventually.mp hp)
  obtain ⟨y, hy⟩ := hf (U ∘ φ) (fun _ ↦ ho _) (fun _ ↦ hn _)
  have hxy := cluster_eq hd he (y := y) fun W hw ↦
    (hy W hw).mono fun n hn ↦ hn.mono
      (inter_subset_inter Subset.rfl ((hs _).trans (hd (hφ.id_le n))))
  subst y
  obtain ⟨n, hn⟩ := (hy V hv).exists
  exact hm n hn

/-- In a feebly compact space the open sets have a subsequence converging to a point. -/
theorem sequential (h : CountableClosedPseudocharacter X) (hf : FeeblyCompactSpace X) :
    SequentiallyPseudocompactSpace X := by
  intro U ho hn
  obtain ⟨x, hx⟩ := hf U ho hn
  obtain ⟨B, hd, hb, he⟩ := h.exists_antitone x
  obtain ⟨φ, hφ, hm⟩ := diagonal fun n ↦ hx _ ((hb n).1.mem_nhds (hb n).2)
  have hh := meets hd he hf (fun n ↦ (hb n).1.inter (ho (φ n))) hm
    (fun _ ↦ inter_subset_left)
  exact ⟨x, φ, hφ, fun V hv ↦ (hh V hv).mono fun _ ht ↦
    ht.mono (inter_subset_inter Subset.rfl inter_subset_right)⟩

/-- A sequence in the dense set witnessing countable pracompactness has a convergent
subsequence, by uniqueness of the possible cluster point after thinning. -/
theorem selectivelySequential (h : CountableClosedPseudocharacter X)
    (hp : CountablyPracompactSpace X) : SelectivelySequentiallyPseudocompactSpace X := by
  obtain ⟨D, hdense, hp⟩ := hp
  intro U ho hn
  choose u hu huD using fun n ↦ hdense.inter_open_nonempty _ (ho n) (hn n)
  obtain ⟨x, hx⟩ := hp u huD
  obtain ⟨B, hd, hb, he⟩ := h.exists_antitone x
  obtain ⟨φ, hφ, hm⟩ := diagonal fun n ↦ mapClusterPt_iff_frequently.mp hx _
    ((hb n).1.mem_nhds (hb n).2)
  refine ⟨u, hu, x, φ, hφ, tendsto_def.mpr fun V hv ↦ ?_⟩
  by_contra hf
  obtain ⟨ψ, hψ, hn⟩ := extraction_of_frequently_atTop (not_eventually.mp hf)
  obtain ⟨y, hy⟩ := hp ((u ∘ φ) ∘ ψ) (fun _ ↦ huD _)
  have hy' := mapClusterPt_iff_frequently.mp hy
  have hxy := cluster_eq hd he (y := y) fun W hw ↦
    (hy' W hw).mono fun n hn ↦ ⟨_, hn, hd (hψ.id_le n) (hm _)⟩
  subst y
  obtain ⟨n, hn'⟩ := (hy' V hv).exists
  exact hn n hn'

end TopologyByExample.CountableClosedPseudocharacter
