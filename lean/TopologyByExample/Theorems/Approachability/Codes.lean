/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Relative

/-!
# Definability over a bounded part of a fixed structure

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

/-- The ambient hierarchy and the last element of the base interval. -/
structure Ground (T : Type) [LinearOrder T] extends Frame T where
  /-- Upper endpoint of the fixed base. -/
  bound : T
  mem : bound ∈ carrier
  lower : IsLowerSet carrier

variable {T A B : Type} [LinearOrder T] {R : Ground T}
    {v u : List (A → T)} {P Q : A → Prop} {b d : T}

/-- Cut off the ambient structure at d. -/
def Ground.cut (R : Ground T) (d : T) : Frame T := R.on (Iic d)

/-- Definability over one particular cut using finitely many parameters there. -/
def AtCut (R : Ground T) (d : T) (v : List (A → T)) (P : A → Prop) : Prop :=
  ∃ p, Inside (Iic d) p ∧ Reads (fun _ ↦ R.cut d) (v ++ constants A p) P

/-- Definability over some bounded part of the ambient order. -/
def Coded (R : Ground T) (v : List (A → T)) (P : A → Prop) : Prop :=
  ∃ d ∈ R.carrier, AtCut R d v P

theorem AtCut.raise (h : AtCut R b v P) (hl : b ≤ d) : AtCut R d v P := by
  obtain ⟨p, hp, q, hq⟩ := h
  have hr := relative_Iic (M := R.cut d) (Iic_subset_Iic.mpr hl)
  have hh : Inside (Iic d) (b :: p) := inside_cons.mpr ⟨hl, hp.mono (Iic_subset_Iic.mpr hl)⟩
  refine ⟨b :: p, hh, ?_⟩
  let w := v ++ constants A (b :: p)
  have hb : constants A [b] ⊆ w := by simp [w, constants]
  have hv : v ++ constants A p ⊆ w := by simp [w, constants]
  exact (hr.eval q hb hv (fun _ _ _ ↦ trivial)).congr hq

theorem Coded.above (h : Coded R v P) (hb : b ∈ R.carrier) :
    ∃ d ∈ R.carrier, b ≤ d ∧ AtCut R d v P := by
  obtain ⟨c, hc, h'⟩ := h
  rcases le_total b c with hl | hl
  · exact ⟨_, hc, hl, h'⟩
  · exact ⟨_, hb, le_rfl, h'.raise hl⟩

theorem Coded.congr (h : Coded R v P) (e : ∀ a, P a ↔ Q a) : Coded R v Q :=
  (funext fun a ↦ propext (e a)) ▸ h

theorem append_both {X : Type} {a b c d : List X} (h : a ⊆ b) (g : c ⊆ d) :
    a ++ c ⊆ b ++ d := by
  intro x hx
  exact List.mem_append.mpr ((List.mem_append.mp hx).imp (@h x) (@g x))

theorem Coded.mono (h : Coded R u P) (hs : u ⊆ v) : Coded R v P := by
  obtain ⟨d, hd, p, hp, h⟩ := h
  exact ⟨d, hd, p, hp, h.mono (append_both hs (List.Subset.refl _))⟩

theorem Coded.lift {f : B → A} {w} (h : Coded R v P) (e : Extends v f w) :
    Coded R w (P ∘ f) := by
  obtain ⟨d, hd, p, hp, h⟩ := h
  refine ⟨d, hd, p, hp, (h.comp f).mono ?_⟩
  rw [List.map_append]
  exact append_both e (by simp [constants, Function.comp_def])

end TopologyByExample.Approachability
