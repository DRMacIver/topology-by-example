/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularDiagonalSections
public import TopologyByExample.Theorems.Disconnectedness
public import Mathlib.Topology.Perfect
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Small feebly compact Urysohn spaces are scattered

Every open set meeting a crowded subset admits a split with disjoint
closures. Reading which side contains a cluster point recovers a binary
sequence from that point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SmallPseudocompact

open Set Topology Filter Cardinal

variable {X : Type*} [TopologicalSpace X] {S : Set X}

/-- Open neighbourhoods meeting the set at which to split. -/
abbrev Region (S : Set X) := {U : Set X // IsOpen U ∧ (U ∩ S).Nonempty}

theorem children [T25Space X] (h : Preperfect S) (U : Region S) :
    ∃ f : Bool → Region S, (∀ i, (f i).val ⊆ U.val) ∧
      Disjoint (closure (f false).val) (closure (f true).val) := by
  obtain ⟨x, hx, hxs⟩ := U.property.2
  obtain ⟨y, ⟨hy, hys⟩, he⟩ := accPt_iff_nhds.mp (h x hxs) _ (U.property.1.mem_nhds hx)
  obtain ⟨A, ha, ho, B, hb, hu, hd⟩ := exists_open_nhds_disjoint_closure he
  let V : Region S := ⟨A ∩ U.val, ho.inter U.property.1, y, ⟨ha, hy⟩, hys⟩
  let W : Region S := ⟨B ∩ U.val, hu.inter U.property.1, x, ⟨hb, hx⟩, hxs⟩
  refine ⟨fun i ↦ if i then W else V, ?_, ?_⟩
  · rintro (_ | _) <;> exact inter_subset_right
  exact hd.mono (closure_mono inter_subset_left) (closure_mono inter_subset_left)

theorem binary_codes [T25Space X] (hf : RegularDiagonals.Feeble X) (hp : Preperfect S)
    (hs : S.Nonempty) : ∃ read : X → ℕ → Bool, Function.Surjective read := by
  classical
  choose f sub hd using children hp
  let root : Region S := ⟨univ, isOpen_univ, by simpa using hs⟩
  let bit (x : X) (U : Region S) := decide (x ∈ closure (f U true).val)
  let next (x : X) (U : Region S) := f U (bit x U)
  let run (x : X) (n : ℕ) := (next x)^[n] root
  refine ⟨fun x n ↦ bit x (run x n), ?_⟩
  intro u
  let V : ℕ → Region S := Nat.rec root (fun n U ↦ f U (u n))
  have hm : Antitone fun n ↦ (V n).val :=
    antitone_nat_of_succ_le fun n ↦ sub (V n) (u n)
  obtain ⟨x, hx⟩ := hf _ (fun n ↦ (V n).property.1) (fun n ↦
    ((V n).property.2).mono inter_subset_left)
  have hc (n : ℕ) : x ∈ closure (V n).val := by
    refine mem_closure_iff.mpr fun A ha hxa ↦ ?_
    obtain ⟨m, h, p, hpa, hp⟩ := frequently_atTop.mp (hx A (ha.mem_nhds hxa)) n
    exact ⟨p, hpa, hm h hp⟩
  have hb (n : ℕ) : bit x (V n) = u n := by
    have h : x ∈ closure (f (V n) (u n)).val := hc (n + 1)
    unfold bit
    cases he : u n <;> rw [he] at h
    · exact decide_eq_false (disjoint_left.mp (hd _) h)
    exact decide_eq_true h
  have hr (n : ℕ) : run x n = V n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [show run x (n + 1) = next x (run x n) from Function.iterate_succ_apply' _ _ _,
        ih]
      exact congrArg (f (V n)) (hb n)
  exact ⟨x, funext fun n ↦ (congrArg (bit x) (hr n)).trans (hb n)⟩

theorem scattered_of_feeble [T25Space X] (hf : RegularDiagonals.Feeble X)
    (h : #X < 𝔠) : ScatteredSpace X := by
  refine ⟨fun S hp ↦ Set.not_nonempty_iff_eq_empty.mp fun hs ↦ ?_⟩
  obtain ⟨f, hf⟩ := binary_codes hf hp hs
  have hi := lift_mk_le_lift_mk_of_surjective hf
  rw [mk_arrow, mk_nat, mk_bool, lift_id, lift_id, lift_uzero, lift_power, lift_ofNat,
    lift_aleph0] at hi
  exact h.not_ge hi

end TopologyByExample.SmallPseudocompact
