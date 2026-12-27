/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Codes

/-!
# Boolean operations and parameters for bounded definitions

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

variable {T A : Type} [LinearOrder T] {R : Ground T}
    {v u : List (A → T)} {P Q : A → Prop} {p : List T} {b : T}

theorem Coded.neg (h : Coded R v P) : Coded R v (fun a ↦ ¬ P a) := by
  obtain ⟨d, hd, p, hp, h⟩ := h
  exact ⟨d, hd, p, hp, h.neg⟩

theorem Coded.and (h : Coded R v P) (g : Coded R v Q) :
    Coded R v (fun a ↦ P a ∧ Q a) := by
  obtain ⟨d, hd, h⟩ := h
  obtain ⟨c, hc, he, r, hr, hg⟩ := g.above hd
  obtain ⟨p, hp, hh⟩ := h.raise he
  refine ⟨c, hc, p ++ r, inside_append.mpr ⟨hp, hr⟩, ?_⟩
  rw [constants, List.map_append]
  exact (hh.mono (append_both (List.Subset.refl _) (List.subset_append_left _ _))).and
    (hg.mono (append_both (List.Subset.refl _) (List.subset_append_right _ _)))

theorem Coded.or (h : Coded R v P) (g : Coded R v Q) : Coded R v (fun a ↦ P a ∨ Q a) :=
  (h.neg.and g.neg).neg.congr fun _ ↦ by tauto

theorem Coded.imp (h : Coded R v P) (g : Coded R v Q) : Coded R v (fun a ↦ P a → Q a) :=
  (h.and g.neg).neg.congr fun _ ↦ by tauto

theorem coded_const (p : Prop) : Coded R v (fun _ ↦ p) :=
  ⟨_, R.mem, [], inside_nil _, read_const _⟩

theorem coded_rel (j : ℕ) (h : u ⊆ v) :
    Coded R v (fun i ↦ R.rel j (values u i)) :=
  ⟨_, R.mem, [], inside_nil _, read_rel (M := fun _ ↦ R.cut R.bound) j
    (fun _ hx ↦ List.mem_append_left _ (h hx))⟩

theorem Inside.bounds {s : Set T} (hp : Inside s p) (hb : b ∈ s) :
    ∃ d ∈ s, b ≤ d ∧ Inside (Iic d) p := by
  induction p with
  | nil => exact ⟨_, hb, le_rfl, inside_nil _⟩
  | cons x p ih =>
    obtain ⟨hx, hp⟩ := inside_cons.mp hp
    obtain ⟨d, hd, he, hi⟩ := ih hp
    rcases le_total x d with hl | hl
    · exact ⟨_, hd, he, inside_cons.mpr ⟨hl, hi⟩⟩
    · exact ⟨_, hx, he.trans hl, inside_cons.mpr ⟨le_rfl, hi.mono (Iic_subset_Iic.mpr hl)⟩⟩

theorem Coded.params (hp : Inside R.carrier p) (h : Coded R (v ++ constants A p) P) :
    Coded R v P := by
  obtain ⟨d, hd, h⟩ := h
  obtain ⟨c, hc, he, hi⟩ := hp.bounds hd
  obtain ⟨r, hr, hg⟩ := h.raise he
  exact ⟨_, hc, p ++ r, inside_append.mpr ⟨hi, hr⟩, by
    simpa only [constants, List.map_append, List.append_assoc] using hg⟩

end TopologyByExample.Approachability
