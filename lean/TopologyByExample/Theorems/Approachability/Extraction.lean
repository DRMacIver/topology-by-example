/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.ComputedGraph

/-!
# Extracting small sets of values from bounded graphs

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch Expr CantorColouring Cardinal Order

variable {T L : Type} [LinearOrder T] [LinearOrder L] {R : Ground T}
    {s : Scale T L} {M : Frame T} {D : ℕ → Query} {a : L}
    {p : List T} {r : Reading T L} {e : Sketch}

/-- Decode the values whose graphs meet a prescribed input set. -/
def extract (s : Scale T L) (d : L) (n : ℕ) (V : Set (List T))
    (P : T → List T → Prop) : Set L :=
  {y | ∃ x ∈ s.keys, ∃ v ∈ V, v.length = n ∧ P x v ∧ s.decode d x = y}

variable {c : T} {d : L} {V : Set (List T)}

omit [LinearOrder L] in
theorem extract_subset :
    extract s d e.arity V (encoded M D p r e s d c) ⊆ outputs M D p r e V (Iic c) := by
  rintro _ ⟨x, _, v, hv, _, ⟨w, hw, he, hg⟩, rfl⟩
  exact ⟨_, hv, _, hw, he, hg⟩

theorem subset_extract (hs : SurjOn (s.decode d) s.keys (Iio d)) :
    outputs M D p r e V (Iic c) ∩ Iio d ⊆
      extract s d e.arity V (encoded M D p r e s d c) := by
  rintro y ⟨⟨v, hv, w, hw, he, hg⟩, hy⟩
  obtain ⟨x, hx, rfl⟩ := hs hy
  exact ⟨x, hx, _, hv, he.shape.1, ⟨_, hw, he, hg⟩, rfl⟩

/-- Closure at the target cut for the sets decoded by the earlier hierarchy. -/
structure Ready (R : Ground T) (s : Scale T L) (μ : Cardinal) (F : Set L → L)
    (V : ℕ → Set (List T)) : Prop where
  start : s.start < s.top
  keys : s.keys ⊆ Iic R.bound
  onto : ∀ d, s.start < d → d < s.top → SurjOn (s.decode d) s.keys (Iio d)
  inputs : Exhausts R V
  small : ∀ n, #(V n) < μ
  closed : ∀ d, s.start < d → d < s.top → ∀ n k P, GraphCode R s.keys k P →
    F (extract s d k (V n) P) < s.top

theorem countable_bound (h : ℵ₀ < cof (Iio a)) {b : L} (hb : b < a)
    {W : Set L} (hw : W ⊆ Iio a) (hc : W.Countable) :
    ∃ d, b < d ∧ d < a ∧ W ⊆ Iio d := by
  have hs : insert b W ⊆ Iio a := insert_subset hb hw
  obtain ⟨d, hd⟩ := above ((le_aleph0_iff_set_countable.mpr (hc.insert b)).trans_lt h)
    (fun x : ↥(insert b W : Set L) ↦ (⟨x.val, hs x.property⟩ : Iio a))
  exact ⟨d.val, hd ⟨_, mem_insert _ _⟩, d.property, fun _ ht ↦ hd ⟨_, Or.inr ht⟩⟩

end TopologyByExample.Approachability
