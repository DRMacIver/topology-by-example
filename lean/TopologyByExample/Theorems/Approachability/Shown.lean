/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Charts

/-!
# Expressing variables by their smaller coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch Expr

variable {T A B : Type} [LinearOrder T] {M : Frame T} {D : ℕ → Query}
    {p : List T} {b : T} {u v w : List (A → T)} {x : A → T}

/-- A single variable is produced by a fixed computation on a tuple of
coordinates in the given context. -/
def Shown (M : Frame T) (D : ℕ → Query) (p : List T) (u : List (A → T)) (x : A → T) : Prop :=
  ∃ (a : Sketch) (v : List (A → T)), v ⊆ u ∧
    ∀ i, a.Computes M D p (values v i) [x i]

/-- All entries are individually produced by such computations. -/
def Shows (M : Frame T) (D : ℕ → Query) (p : List T)
    (u w : List (A → T)) : Prop := ∀ x ∈ w, Shown M D p u x

theorem Shown.direct (hx : x ∈ u) : Shown M D p u x :=
  ⟨input, [x], by simp [hx], fun _ ↦ ⟨rfl, rfl⟩⟩

theorem Shown.lift (h : Shown M D p u x) {f : B → A} {z} (he : Extends u f z) :
    Shown M D p z (x ∘ f) := by
  obtain ⟨a, v, hv, hh⟩ := h
  exact ⟨a, _, he.sub hv, fun i ↦ by rw [values_map]; exact hh (f i)⟩

theorem Shows.lift (h : Shows M D p u w) {f : B → A} {z} (he : Extends u f z) :
    Shows M D p z (w.map (· ∘ f)) := by
  intro y hy
  obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
  exact (h _ hx).lift he

theorem Shows.append {r} (h : Shows M D p u w) (g : Shows M D p u r) :
    Shows M D p u (w ++ r) := fun x hx ↦ (List.mem_append.mp hx).elim (h x) (g x)

theorem Shows.joint (h : Shows M D p u w) :
    ∃ (a : Sketch) (v : List (A → T)), v ⊆ u ∧
      ∀ i, a.Computes M D p (values v i) (values w i) := by
  induction w with
  | nil => exact ⟨nil, [], by simp, fun _ ↦ ⟨rfl, rfl⟩⟩
  | cons x w ih =>
    obtain ⟨a, v, hv, he⟩ := h _ List.mem_cons_self
    obtain ⟨c, r, hr, hg⟩ := ih fun y hy ↦ h _ (List.mem_cons_of_mem _ hy)
    exact ⟨a.join c, v ++ r, List.append_subset.mpr ⟨hv, hr⟩, fun i ↦ by
      rw [values_append]; exact (he i).join (hg i)⟩

theorem read_pullback (b : T) (a : Sketch) (c : Check) (hv : v ⊆ u) :
    Reads (fun _ ↦ chart M D p b) u (fun i ↦ c.pull M D p a (values v i)) := by
  obtain ⟨j, hj⟩ := chart_test M D p b a c
  rw [← hj]
  exact read_rel j hv

theorem Shows.check (h : Shows M D p u w) (b : T) (c : Check) :
    Reads (fun _ ↦ chart M D p b) u (fun i ↦ c.holds M (values w i)) := by
  obtain ⟨a, v, hv, he⟩ := h.joint
  exact (read_pullback b a c hv).congr fun i ↦ c.computed (he i)

end TopologyByExample.Approachability
