/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Search

/-!
# Formulas for the graph of least-witness search

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

variable {T A : Type} {v w u : List (A → T)} {k : ℕ}

theorem splice_sub (hv : v ⊆ u) (hw : w ⊆ u) : splice k v w ⊆ u :=
  List.append_subset.mpr ⟨List.append_subset.mpr ⟨fun _ hx ↦ hv (List.mem_of_mem_take hx), hw⟩,
    fun _ hx ↦ hv (List.mem_of_mem_drop hx)⟩

@[simp] theorem values_splice (i : A) :
    values (splice k v w) i = splice k (values v i) (values w i) := by
  simp [values, splice]

variable [LinearOrder T] {M : A → Frame T} {R : Ground T} {N : Frame T} {b : T}

theorem read_first (q : Query) (k : ℕ) (hv : v ⊆ u) (hw : w ⊆ u)
    (hi : ∀ i, Inside (M i).carrier (values w i)) :
    Reads M u (fun i ↦ First (M i) q k (values v i) (values w i)) := by
  let Q i z := priority z < priority (values w i) ∧ q.eval (M i) (splice k (values v i) z)
  have hr : Reads M u (fun i ↦ ∃ z, z.length = w.length ∧ Inside (M i).carrier z ∧ Q i z) := by
    apply read_exs (R := Q)
    intro B f r z e hz _ _
    apply ((read_priority (M := M ∘ f) hz (e.sub hw)).and
      (read_query q (splice_sub (k := k) (e.sub hv) hz))).congr
    intro i
    rw [values_splice, values_map, values_map]
    rfl
  apply ((read_query q (splice_sub (k := k) hv hw)).and hr.neg).congr
  intro i
  have hl : w.length = (values w i).length := (List.length_map _).symm
  rw [values_splice, hl]
  exact ⟨fun h ↦ ⟨hi i, h.1, h.2⟩, fun h ↦ ⟨h.holds, h.least⟩⟩

theorem coded_first {q : Query} (h : Local R N (q.eval N))
    (hs : IsLowerSet N.carrier) (hb : b ∈ N.carrier) (hr : b ∈ R.carrier)
    (k : ℕ) (hu : Ranges (Iic b) u) (hv : v ⊆ u) (hw : w ⊆ u) :
    Coded R u (fun i ↦ First N q k (values v i) (values w i)) := by
  let Q i z := priority z < priority (values w i) ∧ q.eval N (splice k (values v i) z)
  have hc : Coded R u (fun i ↦ ∃ z, z.length = w.length ∧ Inside (Iic b) z ∧ Q i z) := by
    apply coded_exs hr (P := Q)
    intro B f z _ hi
    let r := z ++ u.map (· ∘ f)
    have hz : z ⊆ r := List.subset_append_left _ _
    have e : Extends u f r := List.subset_append_right _ _
    have hu' : Ranges (Iic b) r := Ranges.append hi (hu.comp f)
    have hl : Coded R r (fun i ↦ priority (values z i) < priority (values w (f i))) := by
      refine ⟨_, hr, [], inside_nil _, ?_⟩
      rw [show constants B ([] : List T) = [] from rfl, List.append_nil]
      exact (read_priority hz (e.sub hw)).congr fun _ ↦ by rw [values_map]
    exact hl.and ((h.on hb hu' (splice_sub (k := k) (e.sub hv) hz)).congr fun _ ↦ by
      rw [values_splice, values_map])
  apply ((h.on hb hu (splice_sub (k := k) hv hw)).and hc.neg).congr
  intro i
  have hi := hu.sub hw i
  have hm : Iic b ⊆ N.carrier := fun _ ht ↦ hs ht hb
  rw [values_splice, show w.length = (values w i).length from (List.length_map _).symm]
  exact ⟨fun hh ↦ ⟨hi.mono hm, hh.1, fun ⟨z, hz, _, hl, hp⟩ ↦
    hh.2 ⟨z, hz, priority_bounded hl hi, hl, hp⟩⟩,
    fun hh ↦ ⟨hh.holds, fun ⟨z, hz, he, hp⟩ ↦ hh.least ⟨z, hz, he.mono hm, hp⟩⟩⟩

end TopologyByExample.Approachability
