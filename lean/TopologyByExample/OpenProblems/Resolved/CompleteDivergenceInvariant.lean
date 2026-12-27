/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceValues

/-!
# Dependence on the prefix of a branch

For the list construction following A. Dow's *Compact C-closed spaces need not be
sequential*, each active input has a finite deciding list. The value depends only
on the strict prefix of the branch, even though the mismatch also uses its next bit.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote Split MeasuredQSet

variable (W : Run.{u}) {i j a r t : ZFSet.{u}}

/-- A request for any branch in the extension appears in the schedule. -/
theorem scheduled (hr : W.Branch r) :
    ∃ b ∈ aleph2In W.M.carrier, W.D.S.branch W.B W.G b = r := by
  obtain ⟨b, hb, -, he, -⟩ := W.D.S.branch_often W.B W.generic hr.1 hr.2
    (omega_subset_aleph1In ZFSet.omega_zero) hr.1 hr.2 (omega_subset_alephNatIn 2 ZFSet.omega_zero)
  exact ⟨b, hb, he⟩

/-- The index of the first block with the required prefix. -/
def block (r j : ZFSet.{u}) := Classical.epsilon (W.D.S.First W.B W.G r j)

/-- The slot representing a split on the branch. -/
def label (r j : ZFSet.{u}) := slot W.O (W.block r j) j

/-- The first block is well defined for each branch in the model. -/
theorem first (hr : W.Branch r) (j : ZFSet.{u}) :
    W.D.S.First W.B W.G r j (W.block r j) := by
  obtain ⟨b, hb, he⟩ := W.scheduled hr
  obtain ⟨a, ha, -⟩ := W.D.S.first_of_match W.B (r := r) (G := W.G) (i := j) hb
    (fun _ _ ↦ by rw [he])
  exact Classical.epsilon_spec ⟨a, ha⟩

/-- Equal strict prefixes lead to the same split. -/
theorem label_eq (hr : W.Branch r) (ht : W.Branch t) (he : ∀ x ∈ j, x ∈ r ↔ x ∈ t) :
    W.label r j = W.label t j := by
  unfold label
  rw [W.D.S.first_eq W.B (W.first hr j) (W.first ht j) he]

/-- Every split label is below the iteration length. -/
theorem label_mem (hr : W.Branch r) (hj : j ∈ W.O) :
    W.label r j ∈ aleph2In W.M.carrier :=
  slot_mem (W.first hr j).1 (ZFSet.mem_insert_of_mem _ hj)

/-- The labels increase strictly on a branch. -/
theorem label_lt (hr : W.Branch r) (hj : j ∈ W.O) (hi : i ∈ j) :
    W.label r i ∈ W.label r j :=
  W.D.S.earlier_label W.B (W.first hr i) (W.first hr j) (ZFSet.mem_insert_of_mem _ hj) hi

/-- Each legal test occurs at some condition of the generic filter. -/
theorem has_test (hr : W.Branch r) (hj : j ∈ W.O) {x : Symbol.{u}} (hx : Legal j x.1) :
    ∃ s, Occurs W.D.e (W.label r j) W.G s ∧ x ∈ stem W.O W.D.A j s := by
  obtain ⟨n, rfl⟩ := symbol_onto isOrdinal_aleph1In W.decoder hj hx
  obtain ⟨s, hs, hv, hn⟩ := occurs W.D.split W.D.list_mem (W.runs.tree (W.first hr j).1 hj)
    W.B.index_top (W.label_mem hr hj) W.generic (zfNat_mem_omega n)
  obtain ⟨k, hk⟩ := mem_ran.mp hn
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega hs)
    (mem_dom.mpr ⟨_, hk⟩))
  refine ⟨s, hv, List.mem_map.mpr ⟨n, ?_, rfl⟩⟩
  rw [← node_raw hs] at hk
  exact List.mem_of_getElem? (pair_mem_node.mp hk)

private theorem read_some {w : Stem ZFSet.{u}} {m : ℕ ⊕ ZFSet.{u} → Prop}
    {x : Symbol.{u}} (hx : x ∈ w) (hm : m x.1) :
    ∃ b, read m w = some b := by
  classical
  induction w with
  | nil => simp at hx
  | cons a w ih =>
    obtain ⟨a, b⟩ := a
    rw [Split.read]
    split
    · exact ⟨b, rfl⟩
    · apply ih
      rcases List.mem_cons.mp hx with rfl | h
      · contradiction
      · exact h

/-- Every active input has a deciding prefix in the generic filter. -/
theorem deciding (hr : W.Branch r) (hi : W.Input i) (hj : j ∈ W.O) (hx : Active i j) :
    ∃ s, Occurs W.D.e (W.label r j) W.G s ∧
      read (W.hit r i) (stem W.O W.D.A j s) = some (W.value r i j) := by
  have hu : ∃ x : Symbol.{u}, Legal j x.1 ∧ W.hit r i x.1 := by
    rcases hi with hi | ⟨k, rfl⟩
    · exact ⟨(.inr i, false), hx.resolve_right (not_not.mpr (isOrdinal_aleph1In.mem hi)),
        Or.inl rfl⟩
    · exact ⟨(.inl k, false), trivial, rfl⟩
  obtain ⟨x, h1, h2⟩ := hu
  obtain ⟨s, hs, hm⟩ := W.has_test hr hj h1
  obtain ⟨b, hb⟩ := read_some hm h2
  exact ⟨s, hs, hb.trans (congrArg some (W.decides hr hi hj hx (W.first hr j) hs hb))⟩

/-- On a list of legal tests only the earlier active mismatches matter. -/
theorem read_eq {s : ZFSet.{u}} (hj : j ∈ W.O)
    (h : ∀ l ∈ j, Active i l → (l ∈ W.miss r i ↔ l ∈ W.miss t i)) :
    read (W.hit r i) (stem W.O W.D.A j s) = read (W.hit t i) (stem W.O W.D.A j s) := by
  apply read_congr
  rintro ⟨k | l, b⟩ hm
  · exact Iff.rfl
  · exact or_congr Iff.rfl (and_congr_right fun ha ↦ h l (legal W.decoder hj hm) ha)

/-- At each active level, the value only depends on the strict prefix of the branch. -/
theorem invariant (hr : W.Branch r) (ht : W.Branch t) (hi : W.Input i)
    (hj : j ∈ W.O) (hx : Active i j) (he : ∀ l ∈ j, l ∈ r ↔ l ∈ t) :
    W.value r i j = W.value t i j := by
  induction j using ZFSet.inductionOn with
  | h j ih =>
    obtain ⟨s, hs, hb⟩ := W.deciding hr hi hj hx
    rw [W.label_eq hr ht he] at hs
    apply W.decides ht hi hj hx (W.first ht j) hs
    rw [← hb]
    symm
    apply W.read_eq hj
    intro l hl ha
    have hbit : bit r l = bit t l := Bool.eq_iff_iff.mpr (bit_true.trans ((he l hl).trans
      bit_true.symm))
    rw [W.mismatch, W.mismatch, hbit, ih l hl (isOrdinal_aleph1In.isTransitive _ hj hl) ha
      (fun x hx ↦ he x ((isOrdinal_aleph1In.mem hj).isTransitive _ hl hx))]

end TopologyByExample.OpenProblems.Resolved.Dow.Run
