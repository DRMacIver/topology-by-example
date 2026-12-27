/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.ShownQuantifier

/-!
# Interpreting all queries in the smaller domain

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch Expr

variable {T A B : Type} [LinearOrder T] {M : Frame T} {D : ℕ → Query}
    {p : List T} {b : T} {u v w : List (A → T)} {x : A → T}

theorem Shows.mono (h : Shows M D p u w) (hs : u ⊆ v) : Shows M D p v w := by
  intro y hy
  obtain ⟨a, z, hz, he⟩ := h _ hy
  exact ⟨a, z, fun _ hx ↦ hs (hz hx), he⟩

theorem Shows.name (h : Shows M D p u w) (c : Label) (hl : M.label c < b) :
    Reads (fun _ ↦ chart M D p b) u (fun i ↦ (Query.name c).eval M (values w i)) := by
  rcases w with _ | ⟨y, _ | ⟨z, w⟩⟩
  · exact (read_const False).congr fun _ ↦ by simp [Query.eval]
  · apply Reads.remove_name c (fun _ ↦ hl)
    let x : A → T := fun _ ↦ M.label c
    have ht : Shows M D p (x :: u) [y, x] := by
      apply Shows.append (w := [y]) (r := [x]) (h.mono (List.subset_cons_of_subset _ (by simp)))
      intro z hz
      obtain rfl := List.mem_singleton.mp hz
      exact Shown.direct List.mem_cons_self
    apply (ht.check b .equal).congr
    intro i
    change Query.equal.eval M [y i, x i] ↔ _
    simp [Query.eval, x, eq_comm]
  · exact (read_const False).congr fun _ ↦ by simp [Query.eval]

theorem Shows.query (hc : Covers M D p b) (hl : ∀ c, M.label c < b)
    (q : Query) (h : Shows M D p u w) :
    Reads (fun _ ↦ chart M D p b) u (fun i ↦ q.eval M (values w i)) := by
  induction q generalizing A with
  | relation j => exact h.check b (.rel j)
  | less => exact h.check b .less
  | equal => exact h.check b .equal
  | name c => exact h.name c (hl c)
  | subst l q ih =>
    exact (ih (w := select l w) (fun _ hx ↦ h _ (select_sub l (List.Subset.refl _) hx))).congr
      fun _ ↦ by rw [Query.eval, values, values, select_map]
  | neg q ih => exact (ih h).neg
  | conj q r ih jh => exact (ih h).and (jh h)
  | any q ih => exact read_some fun i ↦ ih i h
  | ex q ih =>
    have he : ShownEach M D p b u (fun i x ↦ q.eval M (x :: values w i)) := by
      intro B f z y e hy
      have hh : Shows M D p z (y :: w.map (· ∘ f)) := by
        intro a ha
        rcases List.mem_cons.mp ha with rfl | ha
        · exact hy
        · exact h.lift e _ ha
      exact (ih hh).congr fun _ ↦ by rw [values_cons, values_map]
    exact he.exists hc

end TopologyByExample.Approachability
