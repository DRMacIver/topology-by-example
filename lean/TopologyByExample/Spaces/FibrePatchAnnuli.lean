/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchJob

/-!
# A simultaneous choice of annuli

Both coordinates use the same column at each stage and the same
prefix lengths to define clopen annuli.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Filter Topology PiNat TopologicalSpace Function
open TwinPatches (cyl_mem cyl_clopen)

variable {Y : Type} {r : Table Y} {a : Pair}

theorem select_row (ha : Target r a) (hn : ∀ n i b, (r n i b).1 ≠ a b) (n m : ℕ) :
    ∃ i l, m < l ∧ ∀ b, (r n i b).1 ∈ cylinder (a b) m \ cylinder (a b) l := by
  obtain ⟨i, hi⟩ := ha n m
  have he (b : Bool) : ∃ k, (r n i b).1 ∉ cylinder (a b) k := by
    have hm : a b ∈ ({(r n i b).1} : Set Code)ᶜ := (hn n i b).symm
    obtain ⟨k, hk⟩ := cyl_mem (isClosed_singleton.isOpen_compl.mem_nhds hm)
    exact ⟨k, fun h ↦ hk h rfl⟩
  choose k hk using he
  let l := max (max (k false) (k true)) (m + 1)
  have hl (b : Bool) : k b ≤ l := by
    refine le_trans ?_ (le_max_left _ _)
    cases b
    · exact le_max_left _ _
    · exact le_max_right _ _
  refine ⟨i, l, (Nat.lt_succ_self m).trans_le (le_max_right _ _), fun b ↦ ⟨hi b, ?_⟩⟩
  exact fun h ↦ hk b (cylinder_anti _ (hl b) h)

variable [TopologicalSpace Y] [FirstCountableTopology Y]

theorem branches {y : Bool → Y}
    (hy : ∀ n i b, (r n i b).2 ∈ base (y b) n)
    (ha : Target r a) (hn : ∀ n i b, (r n i b).1 ≠ a b) :
    ∃ (i : ℕ → ℕ) (q : Bool → Branch Y),
      ∀ b, (q b).At (a b, y b) ∧ ∀ n, (q b).child n = r n (i n) b := by
  choose i l hl hi using select_row ha hn
  let m (n : ℕ) := Nat.rec (motive := fun _ ↦ ℕ) 0 (fun k s ↦ l k s) n
  have hs : StrictMono m := strictMono_nat_of_lt_succ fun n ↦ hl n (m n)
  let V := fun b n ↦ cylinder (a b) (m n) \ cylinder (a b) (m (n + 1))
  have hd (b : Bool) {u v : ℕ} (hu : u < v) : Disjoint (V b u) (V b v) :=
    disjoint_left.mpr fun _ h h' ↦ h.2 (cylinder_anti _ (hs.monotone (Nat.succ_le_of_lt hu)) h'.1)
  let q (b : Bool) : Branch Y :=
    { child := fun n ↦ r n (i n (m n)) b
      zone := V b
      inside := fun n ↦ hi n (m n) b
      clopen := fun n ↦ (cyl_clopen (a b) _).diff (cyl_clopen _ _)
      disjoint := fun _ _ h ↦ (lt_or_gt_of_ne h).elim (hd b) (fun h' ↦ (hd b h').symm) }
  refine ⟨fun n ↦ i n (m n), q, fun b ↦
    ⟨⟨fun n h ↦ h.2 (self_mem_cylinder _ _), ?_, fun n ↦ hy n _ b⟩, fun n ↦ rfl⟩⟩
  intro U hU
  obtain ⟨k, hk⟩ := cyl_mem hU
  exact (eventually_ge_atTop k).mono fun n h _ hx ↦
    hk (cylinder_anti _ (h.trans (hs.id_le n)) hx.1)

theorem auxiliary {u : Code} (hu : u ∉ range dense) (y : Y) :
    ∃ q : Branch Y, q.At (u, y) ∧ ∀ n, ∃ i, q.child n = (dense i, y) := by
  let r : Table Y := fun _ i _ ↦ (dense i, y)
  have hh : Target r (fun _ ↦ u) := by
    intro n m
    obtain ⟨i, hi⟩ := dense_approx u m
    exact ⟨i, fun _ ↦ hi⟩
  obtain ⟨i, q, hq⟩ := branches (y := fun _ ↦ y) (fun n _ _ ↦ base_mem y n)
    hh (fun _ i _ he ↦ hu ⟨i, he⟩)
  exact ⟨q false, (hq false).1, fun n ↦ ⟨i n, (hq false).2 n⟩⟩

end TopologyByExample.FibrePatches
