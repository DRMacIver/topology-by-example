/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.CodeLogic

/-!
# Bounded quantification with a fixed upper endpoint

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

variable {T A : Type} [LinearOrder T] {R : Ground T} {v : List (A → T)} {b : T}

theorem read_below {M : A → Frame T} {w : List (A → T)} {x : A → T}
    (hx : x ∈ v) (hw : w ⊆ v) :
    Reads M v (fun a ↦ Inside (Iic (x a)) (values w a)) := by
  induction w with
  | nil => simpa using read_const (M := M) (v := v) True
  | cons y w ih =>
    obtain ⟨hy, hw⟩ := List.cons_subset.mp hw
    exact ((read_lt hx hy).neg.and (ih hw)).congr fun _ ↦ by simp

/-- Quantifying over a bounded tuple introduces only one extra
parameter, the bound. -/
theorem coded_exs (hb : b ∈ R.carrier) (n : ℕ) {P : A → List T → Prop}
    (h : ∀ {B : Type} (f : B → A) (w : List (B → T)), w.length = n →
      (∀ i, Inside (Iic b) (values w i)) →
      Coded R (w ++ v.map (· ∘ f)) (fun i ↦ P (f i) (values w i))) :
    Coded R v (fun a ↦ ∃ u, u.length = n ∧ Inside (Iic b) u ∧ P a u) := by
  let B := A × {u : List T // u.length = n ∧ Inside (Iic b) u}
  let f : B → A := Prod.fst
  obtain ⟨w, hw, he⟩ := coordinates (f := fun i : B ↦ i.2.val) (fun i ↦ i.2.property.1)
  obtain ⟨d, hd, hl, p, hp, q, hq⟩ := (h f w hw (fun i ↦ by
    rw [he]; exact i.2.property.2)).above hb
  let M := R.cut d
  let z := v ++ constants A (b :: p)
  let Q a u := Inside (Iic b) u ∧ q.eval M (u ++ values v a ++ p)
  have hh : Reads (fun _ ↦ M) z (fun a ↦ ∃ u, u.length = n ∧ Inside M.carrier u ∧ Q a u) := by
    apply read_exs (R := Q)
    intro C g r l e h' _ _
    have hc : (fun _ : C ↦ b) ∈ r := e.mem (List.mem_append_right _ List.mem_cons_self)
    have hv : v.map (· ∘ g) ⊆ r := e.sub (List.subset_append_left _ _)
    have ht : constants C p ⊆ r := constants_lift (by simp [z, constants]) e
    have hs := List.append_subset.mpr ⟨List.append_subset.mpr ⟨h', hv⟩, ht⟩
    exact (read_below hc h').and ((read_query q hs).congr fun _ ↦ by
      simp only [values_append, values_map, values_constants]; rfl)
  refine ⟨_, hd, b :: p, inside_cons.mpr ⟨hl, hp⟩, hh.congr fun i ↦ ?_⟩
  have hg (u : List T) (hn : u.length = n) (hu : Inside (Iic b) u) :
      q.eval M (u ++ values v i ++ p) ↔ P i u := by
    simpa only [values_append, values_constants, values_map, he, f] using hq ⟨i, u, hn, hu⟩
  exact ⟨fun ⟨u, hn, _, hu, e⟩ ↦ ⟨u, hn, hu, (hg u hn hu).mp e⟩,
    fun ⟨u, hn, hu, e⟩ ↦ ⟨u, hn, hu.mono (Iic_subset_Iic.mpr hl), hu, (hg u hn hu).mpr e⟩⟩

end TopologyByExample.Approachability
