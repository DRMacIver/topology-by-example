/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsWindows
public import TopologyByExample.Cardinals.Basic
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# Density and cardinality of initial segments of rows

A dense family of prefixes must be cofinal in length. Truncating all
rows at a cofinal set of stages gives an upper bound, with equality
when there are at most cofinally many rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Cardinal Order

namespace TopologyByExample.InitialRows

open Cardinals

variable {L : Type} [LinearOrder L] {D : Set (L → Bool)}

/-- The length and a full row extending the prefix suffice to encode a point. -/
theorem size_le : #(Point D) ≤ #L * #D := by
  have hs : Surjective (fun t : L × D ↦ truncate t.1 t.2) := by
    intro p
    refine ⟨(p.ht, full p), Point.ext rfl (funext fun i ↦ ?_)⟩
    rcases lt_or_ge i p.ht with hi | hi
    · exact (ite_eq_left hi).trans (full_bit p hi).symm
    exact (ite_eq_right (not_lt.mpr hi)).trans (p.pad i hi).symm
  simpa only [mk_prod, lift_id] using mk_le_of_surjective hs

theorem size_ge (hd : Dense D) : #L ≤ #(Point D) := by
  obtain ⟨y, hy⟩ := hd.nonempty
  exact mk_le_of_injective (f := fun a ↦ truncate a ⟨y, hy⟩)
    fun _ _ he ↦ congrArg Point.ht he

variable [Nonempty L] [NoMaxOrder L]

/-- The lengths of any dense set are cofinal in the index. -/
theorem cofinal (hd : Dense D) {S : Set (Point D)} (hs : Dense S) :
    IsCofinal (Point.ht '' S) := by
  intro i
  obtain ⟨p, hp, hm⟩ := hs.inter_open_nonempty _
    (window_open {i} (fun _ ↦ false)) (window_nonempty hd _ _)
  exact ⟨_, mem_image_of_mem _ hm, (hp i (Finset.mem_singleton_self _)).1.le⟩

theorem density_ge (hd : Dense D) : Order.cof L ≤ density (Point D) := by
  obtain ⟨S, hs, h⟩ := exists_dense_mk_le_density (Point D)
  exact (Order.cof_le (cofinal hd hs)).trans (mk_image_le.trans h)

omit [Nonempty L] [NoMaxOrder L] in
/-- It suffices to use truncations whose lengths form any cofinal set. -/
theorem truncations_dense {T : Set L} (ht : IsCofinal T) :
    DenseRange (fun t : T × D ↦ truncate t.1.val t.2) := by
  intro p
  refine mem_closure_iff.mpr fun U hu hp ↦ ?_
  obtain ⟨F, hF, hf⟩ := window_mem (hu.mem_nhds hp)
  obtain ⟨a, ha, hl⟩ := ht p.ht
  refine ⟨_, hf (truncate_mem (a := a) (y := full p)
    (fun i hi ↦ (hF i hi).trans_le hl) (fun i hi ↦ (full_bit p (hF i hi)).symm)),
    (⟨(⟨a, ha⟩, full p), rfl⟩ : truncate a (full p) ∈ range _)⟩

theorem density_eq (hd : Dense D) (h : #D ≤ Order.cof L) :
    density (Point D) = Order.cof L := by
  obtain ⟨T, ht, hT⟩ := Order.exists_cof_eq L
  refine le_antisymm ((density_le_of_dense (truncations_dense (D := D) ht)).trans
    (max_le Order.aleph0_le_cof (mk_range_le.trans ?_))) (density_ge hd)
  rw [mk_prod, lift_id, lift_id, hT]
  exact (mul_le_mul' le_rfl h).trans_eq (mul_eq_self Order.aleph0_le_cof)

theorem not_small_density (hd : Dense D) (h : 𝔠 < Order.cof L) :
    ¬ density (Point D) ≤ 𝔠 :=
  (h.trans_le (density_ge hd)).not_ge

end TopologyByExample.InitialRows
