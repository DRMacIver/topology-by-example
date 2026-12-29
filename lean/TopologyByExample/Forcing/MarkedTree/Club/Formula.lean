/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Club.Tables
public import TopologyByExample.Forcing.Iteration.Iterand.Described
import TopologyByExample.Forcing.Definability.PurePairs

/-!
# Bounded tests for the finite club step

The ground parameters give the limits, the proper ancestors and all marks.
The only part that can depend on the stage filter is the set of heights
specified by a bookkeeping table.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree.Club

open TransitiveModel

/-- The set of heights read from a table by the stage filter. -/
def read (κ c g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ ∃ p ∈ g, ZFSet.pair p i ∈ c) κ

/-- The ground table of all marked positions and values. -/
def marks (κ T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ e ∈ κ, ∃ i ∈ e, ∃ n ∈ ZFSet.omega,
    z = ZFSet.pair e (ZFSet.pair i n) ∧ Mark T e i n)
    (ZFSet.prod κ (ZFSet.prod κ ZFSet.omega))

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ T c g e i n : ZFSet.{u}}

theorem read_mem (hκ : κ ∈ V) (hc : c ∈ V) (hg : g ∈ V) : read κ c g ∈ V :=
  sep_mem_of_definable (by zfdef) hκ

theorem marks_mem (hκ : κ ∈ V) (hT : T ∈ V) : marks κ T ∈ V := by
  unfold marks Mark
  exact sep_mem_of_definable (by zfdef) (prod_mem hκ (prod_mem hκ omega_mem))

theorem mem_marks (ho : ZFSet.IsOrdinal κ) (he : e ∈ κ) (hi : i ∈ e) (hn : n ∈ ZFSet.omega) :
    ZFSet.pair e (ZFSet.pair i n) ∈ marks κ T ↔ Mark T e i n := by
  rw [marks, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, _, -, _, -, _, -, h, hm⟩
    obtain ⟨rfl, h'⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact hm
  · exact fun hm ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨he, ZFSet.pair_mem_prod.mpr
      ⟨ho.isTransitive _ he hi, hn⟩⟩, e, he, i, hi, n, hn, rfl, hm⟩

namespace Formula

/-- Membership in the set of limit heights being covered. -/
def In (L c g x : ZFSet.{u}) : Prop :=
  x ∈ L ∧ ∃ p ∈ g, ZFSet.pair p x ∈ c

/-- Readiness from the table of proper ancestors `B`. -/
def Active (L c g B e : ZFSet.{u}) : Prop :=
  In L c g e ∧ ∀ i ∈ e, ∃ a ∈ e, In L c g a ∧ i ∈ a ∧ ZFSet.pair a e ∈ B

/-- The condition test, using the table of marks `M`. -/
def Test (κ ω L c g B M p : ZFSet.{u}) : Prop :=
  ∀ x ∈ κ, ∀ y ∈ κ, ZFSet.pair x y ∈ p →
    ((x = y → In L c g x → Active L c g B x) ∧ (y ∈ x → y ∈ ω ∧ Active L c g B x)) ∧
    ∀ d ∈ κ, ZFSet.pair d d ∈ p → (x ∈ y → x ∈ d → y ∈ d) ∧
      (y ∈ x → ∀ i ∈ x, ∀ n ∈ ω, n ∉ y → ZFSet.pair x (ZFSet.pair i n) ∈ M →
        i ∈ d → ∃ a ∈ x, In L c g a ∧ i ∈ a ∧ ZFSet.pair a x ∈ B ∧ a ∈ d)

theorem in_iff : In (ProperIteration.limits κ) c g e ↔ e ∈ target κ (read κ c g) := by
  simp only [In, ProperIteration.limits, ZFSet.mem_sep, mem_target, read]
  exact ⟨fun h ↦ ⟨h.1, h.1.1, h.2⟩, fun h ↦ ⟨h.1, h.2.2⟩⟩

theorem active_iff (ho : ZFSet.IsOrdinal κ) (he : e ∈ κ) :
    Active (ProperIteration.limits κ) c g (tree κ T) e ↔ Ready T (target κ (read κ c g)) e := by
  simp only [Active, in_iff, mem_tree ho he, Below, Ready]
  refine and_congr_right fun _ ↦ forall_congr' fun i ↦ forall_congr' fun _ ↦
    exists_congr fun a ↦ and_congr_right fun ha ↦ ?_
  rw [and_iff_right ha]

theorem test_iff (ho : ZFSet.IsOrdinal κ) (p : ZFSet.{u}) :
    Test κ ZFSet.omega (ProperIteration.limits κ) c g (tree κ T) (marks κ T) p ↔
      Valid κ T (target κ (read κ c g)) p := by
  unfold Test Valid Admits Permits
  refine forall_congr' fun x ↦ forall_congr' fun hx ↦ ?_
  simp only [active_iff ho hx, in_iff, mem_tree ho hx, Below]
  refine forall_congr' fun y ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦
    and_congr_right fun _ ↦ forall_congr' fun d ↦ forall_congr' fun _ ↦
      forall_congr' fun _ ↦ and_congr_right fun _ ↦ forall_congr' fun _ ↦
        forall_congr' fun i ↦ forall_congr' fun hi ↦ forall_congr' fun n ↦
          forall_congr' fun hn ↦ ?_
  rw [mem_marks ho hx hi hn]
  refine forall_congr' fun _ ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦
    exists_congr fun a ↦ and_congr_right fun ha ↦ ?_
  rw [and_iff_right ha]

/-- Slots for the two conditions, the ground parameters and the task. -/
def condition (j : ℕ) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ρ j ∈ ρ 4 ∧ Test (ρ 2) (ρ 3) (ρ 5) (ρ 9) (ρ 10) (ρ 6) (ρ 7) (ρ j)

/-- The stronger condition includes every pair of the weaker one. -/
def form (ρ : ℕ → ZFSet.{u}) : Prop :=
  condition 0 ρ ∧ condition 1 ρ ∧ ρ 1 ⊆ ρ 0

theorem pure_in (l c g x : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ In (ρ l) (ρ c) (ρ g) (ρ x)) :=
  .and (.mem x l) (.bex g (.pair_mem 0 (x + 1) (c + 1)))

theorem pure_active (l c g b x : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Active (ρ l) (ρ c) (ρ g) (ρ b) (ρ x)) :=
  .and (pure_in l c g x) (.ball x (.bex (x + 1)
    (.and (pure_in (l + 2) (c + 2) (g + 2) 0)
      (.and (.mem 1 0) (.pair_mem 0 (x + 2) (b + 2))))))

theorem pure_condition (j : ℕ) : PureDelta0 (condition.{u} j) := by
  open PureDelta0 in
    exact .and (.mem j 4) (.ball 2 (.ball 3 (.imp (.pair_mem 1 0 (j + 2))
      (.and (.and (.imp (.eq 1 0) (.imp (pure_in 7 11 12 1) (pure_active 7 11 12 8 1)))
          (.imp (.mem 0 1) (.and (.mem 0 5) (pure_active 7 11 12 8 1))))
        (.ball 4 (.imp (.pair_mem 0 0 (j + 3))
          (.and (.imp (.mem 2 1) (.imp (.mem 2 0) (.mem 1 0)))
            (.imp (.mem 1 2) (.ball 2 (.ball 7 (.imp (.not (.mem 0 3))
              (.imp (pair_pair_mem 4 1 0 12) (.imp (.mem 1 2) (.bex 4
                (.and (pure_in 11 15 16 0) (.and (.mem 2 0) (.and (.pair_mem 0 5 12)
                  (.mem 0 3))))))))))))))))))

theorem pure_form : PureDelta0 form.{u} :=
  .and (pure_condition 0) (.and (pure_condition 1) (.subset 1 0))

end Formula

end TopologyByExample.Forcing.MarkedTree.Club
