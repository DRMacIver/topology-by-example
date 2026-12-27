/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.CofinalRun

/-!
# Bounded codes for the graph of one reading

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch Expr CantorColouring Cardinal Order

variable {T L : Type} [LinearOrder T] [LinearOrder L] {R : Ground T}
    {s : Scale T L} {M : Frame T} {D : ℕ → Query} {a : L}
    {p : List T} {r : Reading T L} {e : Sketch}

/-- A relation in the key and the base variables has a bounded definition
for every context of the given arity. -/
def GraphCode (R : Ground T) (K : Set T) (n : ℕ) (P : T → List T → Prop) : Prop :=
  ∀ {A : Type} (x : A → T) (v : List (A → T)), (∀ i, x i ∈ K) → v.length = n →
    Ranges (Iic R.bound) v → Coded R (x :: v) (fun i ↦ P (x i) (values v i))

variable {c : T} {d : L}

theorem Recorded.read_code (h : Recorded M s r) (g : System R M)
    (hd : s.start < d) (hl : d < s.top) (hc : c ∈ M.carrier)
    {A : Type} {u w : List (A → T)} {x : A → T}
    (hu : Ranges (Iic c) u) (hx : x ∈ u) (hk : ∀ i, x i ∈ s.keys)
    (hw : w ⊆ u) (hn : w.length = r.arity) :
    Coded R u (fun i ↦ r.graph (values w i) (s.decode d (x i))) := by
  obtain ⟨j, y, z, hy, hz, he⟩ := h.test d hd hl
  let v := u ++ constants A (y ++ z)
  have hv : constants A y ++ x :: w ++ constants A z ⊆ v := by
    have hy' : constants A y ⊆ v := by simp [v, constants]
    have hz' : constants A z ⊆ v := by simp [v, constants]
    exact List.append_subset.mpr ⟨List.append_subset.mpr ⟨hy',
      fun _ hm ↦ List.mem_append_left _ (List.cons_subset.mpr ⟨hx, hw⟩ hm)⟩, hz'⟩
  have ht : Trace R M c (M.rel j) := Local.trace (g.primitive j) g.sub hc
  apply (ht u _ (y ++ z) hu (inside_append.mpr ⟨hy, hz⟩) hv).congr
  intro i
  simp only [values_append, values_constants, values_cons]
  exact he _ (hk i) _ ((List.length_map _).trans hn)
    ((hu.sub hw i).mono fun _ hi ↦ g.lower hi hc)

/-- The graph of the composition restricted to a bounded block of
intermediate computations. -/
def encoded (M : Frame T) (D : ℕ → Query) (p : List T) (r : Reading T L)
    (e : Sketch) (s : Scale T L) (d : L) (c x : T) (v : List T) : Prop :=
  ∃ w, Inside (Iic c) w ∧ e.Run M D (Iic c) p v w ∧ r.graph w (s.decode d x)

end TopologyByExample.Approachability
