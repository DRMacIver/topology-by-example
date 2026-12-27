/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchRequests

/-!
# Clopen annuli approaching a request target

Successive prefix lengths separate one selected input in every
row. The resulting disjoint blocks accumulate at the target code.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Function Set Filter PiNat Topology

theorem select_row {r : Request} {a : Code} (ha : a ∈ r.target)
    (hn : ∀ n i, (r n i).1.1 ≠ a) (n m : ℕ) :
    ∃ i l, m < l ∧ (r n i).1.1 ∈ cylinder a m \ cylinder a l := by
  obtain ⟨_, hy, i, rfl⟩ := mem_closure_iff_nhds.mp (mem_iInter.mp ha n)
    (cylinder a m) ((cyl_clopen a m).2.mem_nhds (self_mem_cylinder a m))
  have hm : a ∈ ({(r n i).1.1} : Set Code)ᶜ := (hn n i).symm
  obtain ⟨k, hk⟩ := cyl_mem (isClosed_singleton.isOpen_compl.mem_nhds hm)
  refine ⟨i, max k (m + 1), (Nat.lt_succ_self m).trans_le (le_max_right _ _), hy, fun h ↦ ?_⟩
  exact hk (cylinder_anti a (le_max_left k (m + 1)) h) rfl

/-- Disjoint clopen neighbourhoods of selected inputs in all rows. -/
theorem annuli {r : Request} {a : Code} (ha : a ∈ r.target)
    (hn : ∀ n i, (r n i).1.1 ≠ a) :
    ∃ (j : ℕ → ℕ) (V : ℕ → Set Code),
      (∀ n, (r n (j n)).1.1 ∈ V n) ∧ (∀ n, IsClopen (V n)) ∧
      (∀ n, a ∉ V n) ∧ Pairwise (Disjoint on V) ∧
      ∀ U ∈ 𝓝 a, ∀ᶠ n in atTop, V n ⊆ U := by
  choose i l hl hi using select_row ha hn
  let m (n : ℕ) := Nat.rec (motive := fun _ ↦ ℕ) 0 (fun k s ↦ l k s) n
  have hs : StrictMono m := strictMono_nat_of_lt_succ fun n ↦ hl n (m n)
  let V := fun n ↦ cylinder a (m n) \ cylinder a (m (n + 1))
  have hd {u v : ℕ} (hu : u < v) : Disjoint (V u) (V v) :=
    disjoint_left.mpr fun _ h h' ↦ h.2 (cylinder_anti a (hs.monotone (Nat.succ_le_of_lt hu)) h'.1)
  refine ⟨fun n ↦ i n (m n), V, fun n ↦ hi n (m n),
    fun n ↦ (cyl_clopen a _).diff (cyl_clopen _ _),
    fun n h ↦ h.2 (self_mem_cylinder _ _), ?_, ?_⟩
  · intro u v h
    exact (lt_or_gt_of_ne h).elim hd (fun h' ↦ (hd h').symm)
  intro U hU
  obtain ⟨k, hk⟩ := cyl_mem hU
  exact (eventually_ge_atTop k).mono fun n h _ hx ↦
    hk (cylinder_anti a (h.trans (hs.id_le n)) hx.1)

end TopologyByExample.TwinPatches
