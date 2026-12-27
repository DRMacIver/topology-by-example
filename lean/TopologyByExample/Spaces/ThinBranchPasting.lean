/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchConflict

/-!
# Pasting compatible tests and bounding cellularity

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP Cardinals
open scoped symmDiff

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)} {κ : Cardinal.{0}}

theorem paste {x y : Space B} {S T : Set I} (h : Agree x.val y.val (over (S ∩ T))) :
    (box x (over S) ∩ box y (over T)).Nonempty := by
  let z : Space B := ⟨x.val ∆ ((x.val ∩ over T) ∆ (y.val ∩ over T)), span_difference _ x.mem _
    (span_difference _ ((lower_over T).clip x) _ ((lower_over T).clip y))⟩
  have hz (t : Node I) (ht : t ∈ over T) : t ∈ z.val ↔ t ∈ y.val := by
    simp only [z, mem_symmDiff, mem_inter_iff, ht]
    tauto
  refine ⟨z, fun t ht ↦ ?_, hz⟩
  by_cases ht' : t ∈ over T
  · exact (hz t ht').trans (h t (fun i ↦ ⟨ht i, ht' i⟩)).symm
  simp [z, mem_symmDiff, ht']

theorem Bound.cellular (h : Bound B κ) (hk : ℵ₁ ≤ κ) : cellularity (Space B) ≤ κ := by
  have hi := aleph0_lt_aleph_one.le.trans hk
  apply (cellularity_le_iff hi).mpr
  intro U ho hd
  choose x hx using fun u : U ↦ (ho u.val u.property).2
  choose L hc hs using fun u : U ↦ alphabet_nhds ((ho _ u.property).1.mem_nhds (hx u))
  choose w hw using fun u : U ↦ (x u).mem
  let D (n : ℕ) := {u : U | (w u).length ≤ n}
  have hn (n : ℕ) : #(D n) ≤ κ := by
    refine h.conflict hk n (fun u : D n ↦ w u.val) (fun u ↦ u.property) (fun u ↦ L u.val)
      (fun u ↦ hc _) ?_
    intro u v hag
    apply Subtype.ext
    apply Subtype.ext
    by_contra he
    simp only [Function.comp_apply, hw] at hag
    obtain ⟨z, hz, hz'⟩ := paste hag
    exact Set.disjoint_left.mp (hd u.val.property v.val.property he) (hs _ hz) (hs _ hz')
  have he : (⋃ n, D n) = Set.univ := eq_univ_of_forall fun u ↦
    mem_iUnion.mpr ⟨(w u).length, Nat.le_refl _⟩
  have hu := (mk_iUnion_le D).trans (mul_le_of_le hi (mk_nat.le.trans hi) (ciSup_le' hn))
  rwa [he, mk_univ] at hu

end TopologyByExample.ThinBranch
