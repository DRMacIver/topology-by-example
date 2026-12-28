/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceRead

/-!
# Mismatches and split values

In the iteration following A. Dow's *Compact C-closed spaces need not be sequential*,
every input on a branch of the final model has a set of mismatches in the model.
The value at a split is determined by any deciding list in the generic filter.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote Split

variable (W : Run.{u}) {i j a s t r β : ZFSet.{u}} {b : Bool}

/-- Representation of the input by a row or an exit. -/
def Input (i : ZFSet.{u}) := i ∈ W.O ∨ ∃ k : ℕ, i = ZFSet.pair W.O (zfNat k)

/-- A branch present in the extension. -/
def Branch (r : ZFSet.{u}) := r ∈ W.N.carrier ∧ r ⊆ W.O

/-- The set of levels of disagreement. -/
def miss (r i : ZFSet.{u}) :=
  ZFSet.sep (fun j ↦ ¬Pass W.N.carrier W.O W.D.S.f W.D.L W.D.e W.D.A W.g r i j) W.O

open Classical in
/-- The value obtained from the branch and the disagreement bit. -/
def value (r i j : ZFSet.{u}) : Bool := if j ∈ W.miss r i then !(bit r j) else bit r j

/-- The test predicate at a branch and input. -/
abbrev hit (r i : ZFSet.{u}) := matchesAt W.O i (W.miss r i)

/-- An internal branch exists at every scheduled block. -/
theorem branch (ha : a ∈ aleph2In W.M.carrier) : W.Branch (W.D.S.branch W.B W.G a) := by
  have hs : W.M.carrier ⊆ W.N.carrier := subset_genericExtension _ W.generic.one_mem
  rw [← path_eq W.D W.B.index_top W.generic ha]
  exact ⟨path_mem (hs aleph1In_mem) (hs W.D.S.mem)
    (genericSet_mem_genericExtension _ W.generic.toIsFilter) (hs (trans aleph2In_mem ha)),
    fun _ h ↦ (ZFSet.mem_sep.mp h).1⟩

/-- All inputs already belong to the ground model. -/
theorem input_mem (hi : W.Input i) : i ∈ W.M.carrier := by
  rcases hi with hi | ⟨k, rfl⟩
  · exact trans aleph1In_mem hi
  · exact pair_mem aleph1In_mem (trans omega_mem (zfNat_mem_omega k))

/-- The mismatch set is the internal solution of the recursion. -/
theorem solves (hr : W.Branch r) (hi : W.Input i) :
    W.miss r i ∈ W.N.carrier ∧
      Bits.Solves (step W.D.S.f W.D.L W.D.e W.D.A W.g r i) W.O (W.miss r i) := by
  have hs : W.M.carrier ⊆ W.N.carrier := subset_genericExtension _ W.generic.one_mem
  obtain ⟨Y, hy, hys, hv⟩ := solution isOrdinal_aleph1In (hs aleph1In_mem) (hs W.D.S.mem)
    (hs W.D.layout_mem) (hs W.D.list_mem) (hs W.D.extra_mem)
    (genericSet_mem_genericExtension _ W.generic.toIsFilter) hr.1 (hs (W.input_mem hi))
  have he : W.miss r i = Y := by
    ext j
    rw [miss, ZFSet.mem_sep]
    have h (hj : j ∈ W.O) := pass_iff isOrdinal_aleph1In hj hy hv
    exact ⟨fun ⟨hj, hn⟩ ↦ Classical.byContradiction (mt (h hj).mpr hn),
      fun hj ↦ ⟨hys hj, fun hp ↦ (h (hys hj)).mp hp hj⟩⟩
  rw [he]
  exact ⟨hy, hv⟩

/-- A disagreement is the negation of agreement with the branch bit. -/
theorem mismatch : j ∈ W.miss r i ↔ W.value r i j ≠ bit r j := by
  unfold value
  split <;> simp_all

/-- The exit relation used in the promise orders is agreement with the branch. -/
theorem pass (hi : i ∈ W.O) (hj : j ∈ W.O) :
    ZFSet.pair i j ∈ W.R r ↔ W.value r i j = bit r j := by
  rw [R, relation_iff W.D hi hj, ← not_iff_not]
  refine Iff.trans ?_ (W.mismatch (r := r) (i := i) (j := j))
  rw [miss, ZFSet.mem_sep, and_iff_right hj]

/-- Visible lists are finite sequences in the enumeration. -/
theorem visible (h : Occurs W.D.e β W.G s) : s ∈ ran W.D.e ∧ s ∈ finSeqs ZFSet.omega := by
  obtain ⟨_, -, x, -, hx⟩ := h
  exact ⟨mem_ran.mpr ⟨x, hx⟩, (ZFSet.pair_mem_prod.mp (W.D.split.onto.1.1 hx)).2⟩

/-- At a single coordinate two lists in the generic filter cannot give conflicting answers. -/
theorem unique_read (ha : a ∈ aleph2In W.M.carrier) (hj : j ∈ W.O)
    (hs : Occurs W.D.e (slot W.O a j) W.G s) (ht : Occurs W.D.e (slot W.O a j) W.G t)
    {m : ℕ ⊕ ZFSet.{u} → Prop} {c : Bool}
    (hh : read m (stem W.O W.D.A j s) = some b)
    (hk : read m (stem W.O W.D.A j t) = some c) : b = c := by
  have hlt := slot_mem ha (ZFSet.mem_insert_of_mem _ hj)
  rcases comparable W.D.split W.D.list_mem (W.runs.tree ha hj) W.B.index_top hlt
    W.generic hs ht with h | h
  · obtain ⟨u, hu⟩ := stem_prefix W.O W.D.A j (W.visible hs).2 (W.visible ht).2 h
    rw [← hu, read_append, hh] at hk
    exact Option.some.inj hk
  · obtain ⟨u, hu⟩ := stem_prefix W.O W.D.A j (W.visible ht).2 (W.visible hs).2 h
    rw [← hu, read_append, hk] at hh
    exact (Option.some.inj hh).symm

/-- A finite deciding list computes the value of any active input at its first slot. -/
theorem decides (hr : W.Branch r) (hi : W.Input i) (hj : j ∈ W.O) (hx : Active i j)
    (ha : W.D.S.First W.B W.G r j a) (hs : Occurs W.D.e (slot W.O a j) W.G s)
    (hh : read (W.hit r i) (stem W.O W.D.A j s) = some b) : b = W.value r i j := by
  have hn : i ≠ j := by
    rintro rfl
    exact hx.elim (ZFSet.mem_irrefl _) (fun h ↦ h (isOrdinal_aleph1In.mem hj))
  have hc := (W.solves hr hi).2 j hj
  rw [step_iff W.D W.B.index_top W.generic hj ha, or_iff_right hn, and_iff_right hx] at hc
  have he : j ∈ W.miss r i ↔ b = !(bit r j) := by
    refine hc.trans ⟨?_, ?_⟩
    · rintro ⟨t, -, ht, hv⟩
      exact W.unique_read ha.1 hj hs ht hh
        ((opposite_iff isOrdinal_aleph1In W.decoder hj (W.visible ht).2).mp hv)
    · rintro rfl
      exact ⟨_, (W.visible hs).1, hs,
        (opposite_iff isOrdinal_aleph1In W.decoder hj (W.visible hs).2).mpr hh⟩
  simp only [value, he]
  cases b <;> cases bit r j <;> decide

end TopologyByExample.OpenProblems.Resolved.Dow.Run
