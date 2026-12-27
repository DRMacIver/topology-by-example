/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.OpenCrossings
import Mathlib.Tactic.TypeStar

/-!
# A local cut in every nontrivial connected subspace

If no connected open set can be disconnected by a point, construct
two disjoint crossings and iterate inside the one containing a fixed
point x. The discarded crossings accumulate at x but meet a fixed
connected open set whose closure misses x. This violates hereditary
local connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

open Metric

variable {X : Type*} [MetricSpace X]

variable [LocallyConnectedSpace X] {x : X} {B : Set X}

private theorem discard (h : Hereditary X) (hn : NoLocalCuts X)
    (hb : IsOpen B) (hx : x ∉ closure B)
    {W U : Set X} (hw : IsOpen W) (hxw : x ∈ W)
    (hu : IsOpen U) (hc : IsConnected U) (hxu : x ∈ U) (hub : (U ∩ B).Nonempty) :
    ∃ R V, (IsOpen R ∧ IsConnected R ∧ x ∈ R ∧ (R ∩ B).Nonempty) ∧ R ⊆ U ∧
      V ⊆ U ∧ IsOpen V ∧ IsConnected V ∧ (V ∩ B).Nonempty ∧ (V ∩ W).Nonempty ∧
      Disjoint R V := by
  let d : Domain X := {
    area := U
    start := U ∩ W ∩ (closure B)ᶜ
    goal := U ∩ B
    area_open := hu
    connected := hc
    start_open := (hu.inter hw).inter isClosed_closure.isOpen_compl
    goal_open := hu.inter hb
    start_nonempty := ⟨x, ⟨hxu, hxw⟩, hx⟩
    goal_nonempty := hub
    start_sub := inter_subset_left.trans inter_subset_left
    goal_sub := inter_subset_left
    disjoint := disjoint_left.mpr fun _ he he' ↦ he.2 (subset_closure he'.2) }
  obtain ⟨R, V, hr, hv, hd, hxr⟩ := Domain.open_crossings (d := d) h hn hxu
  obtain ⟨r, hrs, -, hrb⟩ := hr.goal
  obtain ⟨v, hvs, -, hvb⟩ := hv.goal
  obtain ⟨p, hpv, ⟨-, hpw⟩, -⟩ := hv.start
  exact ⟨R, V, ⟨hr.isOpen, hr.connected, hxr, r, hrs, hrb⟩,
    hr.sub, hv.sub, hv.isOpen, hv.connected, ⟨v, hvs, hvb⟩, ⟨p, hpv, hpw⟩, hd⟩

variable [ConnectedSpace X]

private theorem impossible (h : Hereditary X) (hn : NoLocalCuts X)
    (hb : IsOpen B) (hc : IsConnected B) (hx : x ∉ closure B) : False := by
  obtain ⟨W, hw, -⟩ := (𝓝 x).exists_antitone_basis
  let S := {U : Set X // IsOpen U ∧ IsConnected U ∧ x ∈ U ∧ (U ∩ B).Nonempty}
  have step (n : ℕ) (s : S) :
      ∃ (r : S) (V : Set X), r.val ⊆ s.val ∧ V ⊆ s.val ∧ IsOpen V ∧ IsConnected V ∧
        (V ∩ B).Nonempty ∧ (V ∩ interior (W n)).Nonempty ∧ Disjoint r.val V := by
    obtain ⟨R, V, hr, hd⟩ := discard h hn hb hx isOpen_interior
      (mem_interior_iff_mem_nhds.mpr (hw.mem_of_mem (i := n) trivial))
      s.property.1 s.property.2.1 s.property.2.2.1 s.property.2.2.2
    exact ⟨⟨R, hr⟩, V, hd⟩
  choose f g he using step
  let U₀ : S := ⟨univ, isOpen_univ, isConnected_univ, trivial, by simpa using hc.1⟩
  let U (n : ℕ) : S := Nat.rec U₀ f n
  let V (n : ℕ) := g n (U n)
  have hs (n : ℕ) : (U (n + 1)).val ⊆ (U n).val ∧ V n ⊆ (U n).val ∧ IsOpen (V n) ∧
      IsConnected (V n) ∧ (V n ∩ B).Nonempty ∧ (V n ∩ interior (W n)).Nonempty ∧
      Disjoint (U (n + 1)).val (V n) := he n (U n)
  have hm : Antitone fun n ↦ (U n).val := antitone_nat_of_succ_le (fun n ↦ (hs n).1)
  have hd (n : ℕ) : Disjoint (U (n + 1)).val (V n) := (hs n).2.2.2.2.2.2
  have hpair {i j : ℕ} (hij : i < j) : Disjoint (V j) (V i) :=
    (hd i).mono_left ((hs j).2.1.trans (hm hij))
  have hp : Pairwise fun i j ↦ Disjoint (V i) (V j) :=
    fun _ _ hij ↦ (lt_or_gt_of_ne hij).elim (fun e ↦ (hpair e).symm) hpair
  refine h.no_limit_iUnion hc (fun i ↦ (hs i).2.2.1)
    (fun i ↦ (hs i).2.2.2.1) (fun i ↦ (hs i).2.2.2.2.1) hp hx ?_ ?_
  · intro i hi
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hi _ (U (i + 1)).property.1
      (U (i + 1)).property.2.2.1
    exact disjoint_left.mp (hd i) hy hy'
  · refine mem_closure_iff.mpr fun O ho hxo ↦ ?_
    obtain ⟨i, _, hi⟩ := hw.mem_iff.mp (ho.mem_nhds hxo)
    obtain ⟨z, hz, hz'⟩ := (hs i).2.2.2.2.2.1
    exact ⟨z, hi (interior_subset hz'), mem_iUnion.mpr ⟨i, hz⟩⟩

omit [LocallyConnectedSpace X] in
/-- Every nontrivial connected hereditarily locally connected metric
space has a local cut point. -/
theorem Hereditary.local_cut (h : Hereditary X) [Nontrivial X] : ¬NoLocalCuts X := by
  have := h.locallyConnected
  intro hn
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨B, hb, hc, -, hs⟩ :=
    shrink_point isClosed_singleton.isOpen_compl (show x ∈ ({y} : Set X)ᶜ from hxy)
  exact impossible h hn hb hc (x := y) (fun he ↦ hs he rfl)

end TopologyByExample.HlcDimension
