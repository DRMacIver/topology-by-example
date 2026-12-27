/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenApproximation.Scheme

/-!
# The limiting inverse relation

The inverse-image estimates give nested compact tubes. Every approximate witness at any
stage can be tracked into their intersection within the remaining radius.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenApproximation

namespace Scheme

variable {X Y Z : Type} [MetricSpace X] [MetricSpace Y] [MetricSpace Z] (D : Scheme X Y Z)

/-- A closed tube around an approximate inverse relation. -/
def tube (n : ℕ) : Set (Y × X) :=
  {p | p.1 ∈ D.B n ∧ p.2 ∈ D.A n ∧ ∃ z ∈ (D.R n).value p.1, dist p.2 z ≤ radius n}

/-- The limiting inverse relation. -/
def limit : Set (Y × X) := ⋂ n, D.tube n

/-- An actual pair at a level belongs to the corresponding tube. -/
theorem mem_tube {n : ℕ} {y : Y} {x : X} (hy : y ∈ D.B n) (hx : x ∈ (D.R n).value y) :
    (y, x) ∈ D.tube n :=
  ⟨hy, (D.R n).subset y hy hx, x, hx, by simpa using (radius_pos n).le⟩

/-- The tube at each level is compact. -/
theorem compact_tube (n : ℕ) : IsCompact (D.tube n) := by
  let E := {p : (Y × X) × X | p.1.1 ∈ D.B n ∧ p.2 ∈ (D.R n).value p.1.1}
  have he : IsClosed E :=
    (D.R n).closed.preimage ((continuous_fst.fst).prodMk continuous_snd)
  let F := {p : (Y × X) × X | dist p.1.2 p.2 ≤ radius n}
  have hf : IsClosed F := isClosed_le (continuous_fst.snd.dist continuous_snd) continuous_const
  let R := (D.B n ×ˢ D.A n) ×ˢ D.A n
  have hr : IsCompact R := ((D.compact_B n).prod (D.compact_A n)).prod (D.compact_A n)
  have ht : D.tube n = Prod.fst '' (R ∩ (E ∩ F)) := by
    ext ⟨y, x⟩
    constructor
    · rintro ⟨hy, hx, z, hz, hd⟩
      exact ⟨((y, x), z), ⟨⟨⟨hy, hx⟩, (D.R n).subset y hy hz⟩, ⟨hy, hz⟩, hd⟩, rfl⟩
    · rintro ⟨⟨p, z⟩, ⟨⟨⟨hy, hx⟩, _⟩, ⟨_, hz⟩, hd⟩, h⟩
      change p = _ at h
      subst p
      exact ⟨hy, hx, z, hz, hd⟩
  rw [ht]
  exact (hr.inter_right (he.inter hf)).image continuous_fst

/-- The tube estimates are nested. -/
theorem anti_tube : Antitone D.tube := by
  apply antitone_nat_of_succ_le
  rintro n ⟨y, x⟩ ⟨hy, hx, z, hz, hd⟩
  obtain ⟨w, hw, hdw⟩ := D.back n _ hy z hz
  refine ⟨D.anti_B n.le_succ hy, D.anti_A n.le_succ hx, w, hw, ?_⟩
  exact (dist_triangle _ z _).trans ((add_le_add hd hdw).trans_eq
    ((add_comm _ _).trans (radius_step n)))

/-- The inverse relation is compact. -/
theorem compact_limit : IsCompact D.limit :=
  (D.compact_tube 0).of_isClosed_subset
    (isClosed_iInter fun n ↦ (D.compact_tube n).isClosed) (iInter_subset _ 0)

/-- Every limiting pair belongs to all tubes. -/
theorem at_level (n : ℕ) : D.limit ⊆ D.tube n := iInter_subset _ n

/-- Limiting pairs belong to the limiting domains. -/
theorem domains {y : Y} {x : X} (h : (y, x) ∈ D.limit) :
    y ∈ D.parameters ∧ x ∈ D.source :=
  ⟨mem_iInter.mpr fun n ↦ (D.at_level n h).1,
    mem_iInter.mpr fun n ↦ (D.at_level n h).2.1⟩

/-- The limiting relation is total on the spatial side. -/
theorem total_limit {x : X} (hx : x ∈ D.source) : ∃ y, (y, x) ∈ D.limit := by
  let S n := {y | (y, x) ∈ D.tube n}
  have hs (n) : IsClosed (S n) :=
    (D.compact_tube n).isClosed.preimage (continuous_id.prodMk continuous_const)
  have hne (n) : (S n).Nonempty := by
    obtain ⟨y, hy, h⟩ := D.total n x (D.source_subset _ hx)
    exact ⟨y, D.mem_tube hy h⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed S
    (fun n _ h ↦ D.anti_tube n.le_succ h) hne
    ((D.compact_B 0).of_isClosed_subset (hs _) fun _ h ↦ h.1) hs
  have h := mem_iInter.mp hy
  exact ⟨y, mem_iInter.mpr h⟩

private theorem track {y : Y} (hy : y ∈ D.parameters) {n : ℕ} {z : X}
    (hz : z ∈ (D.R n).value y) (m : ℕ) (hm : n ≤ m) :
    ∃ x ∈ (D.R m).value y, dist z x ≤ radius n - radius m := by
  induction m, hm using Nat.le_induction with
  | base => exact ⟨z, hz, by simp⟩
  | succ m _ ih =>
    obtain ⟨x, hx, hx'⟩ := ih
    obtain ⟨w, hw, hw'⟩ := D.forth m y (D.parameters_subset _ hy) x hx
    refine ⟨w, hw, (dist_triangle _ x _).trans ?_⟩
    rw [budget] at hw'
    linarith

/-- Each witness in an approximate inverse image lies close to some exact witness at
the same parameter. -/
theorem extend {y : Y} (hy : y ∈ D.parameters) {n : ℕ} {z : X}
    (hz : z ∈ (D.R n).value y) : ∃ x, (y, x) ∈ D.limit ∧ dist z x ≤ radius n := by
  let S m := {x | (y, x) ∈ D.tube m ∧ dist z x ≤ radius n}
  have hs (m) : IsClosed (S m) :=
    ((D.compact_tube m).isClosed.preimage (continuous_const.prodMk continuous_id)).inter
      (isClosed_le (continuous_const.dist continuous_id) continuous_const)
  have hne (m) : (S m).Nonempty := by
    obtain ⟨x, hx, hd⟩ := D.track hy hz (max n m) (le_max_left _ _)
    exact ⟨x, D.anti_tube (le_max_right _ m) (D.mem_tube (D.parameters_subset _ hy) hx),
      hd.trans (sub_le_self _ (radius_pos _).le)⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed S
    (fun m _ h ↦ ⟨D.anti_tube m.le_succ h.1, h.2⟩) hne
    ((D.compact_A 0).of_isClosed_subset (hs _) fun _ h ↦ h.1.2.1) hs
  have h := mem_iInter.mp hx
  exact ⟨x, mem_iInter.mpr fun m ↦ (h m).1, (h 0).2⟩

/-- Every parameter has an inverse image in the limiting source. -/
theorem nonempty_limit {y : Y} (hy : y ∈ D.parameters) : ∃ x, (y, x) ∈ D.limit := by
  obtain ⟨z, hz⟩ := (D.R 0).nonempty _ (D.parameters_subset _ hy)
  obtain ⟨x, hx, _⟩ := D.extend hy hz
  exact ⟨x, hx⟩

end Scheme

end TopologyByExample.OpenApproximation
