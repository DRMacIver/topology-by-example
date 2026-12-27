/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Assignments

/-!
# Adding variables and removing redundant parameters

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

namespace Expr

variable {A B T : Type} {v : List (A → T)}

theorem Extends.trans {C : Type} {f : B → A} {g : C → B}
    {u : List (B → T)} {w : List (C → T)}
    (e : Extends v f u) (h : Extends u g w) : Extends v (f ∘ g) w := by
  rintro _ hx
  obtain ⟨x, hm, rfl⟩ := List.mem_map.mp hx
  exact h.mem (e.mem hm)

theorem Extends.id : Extends v id v := by simp [Extends]

variable [LinearOrder T] {M : A → Frame T}

/-- Existential quantification with the original variables available by
weakening in any context with a fresh variable. -/
theorem read_exists {R : A → T → Prop}
    (h : ∀ {B : Type} (f : B → A) (u : List (B → T)) (x : B → T),
      Extends v f u → x ∈ u → (∀ b, x b ∈ (M (f b)).carrier) →
        Reads (M ∘ f) u (fun b ↦ R (f b) (x b))) :
    Reads M v (fun a ↦ ∃ x ∈ (M a).carrier, R a x) := by
  have e : Extends v Sigma.fst (push M v) := by simp [Extends, push]
  have hh := h Sigma.fst (push M v) (fun p ↦ p.2.val) e List.mem_cons_self (fun p ↦ p.2.property)
  exact (read_ex (M := M) (v := v) (R := fun a x ↦ R a x.val) hh).congr
    (fun _ ↦ ⟨fun ⟨x, hx⟩ ↦ ⟨x, x.property, hx⟩, fun ⟨x, hx, hr⟩ ↦ ⟨⟨x, hx⟩, hr⟩⟩)

theorem read_forall {R : A → T → Prop}
    (h : ∀ {B : Type} (f : B → A) (u : List (B → T)) (x : B → T),
      Extends v f u → x ∈ u → (∀ b, x b ∈ (M (f b)).carrier) →
        Reads (M ∘ f) u (fun b ↦ R (f b) (x b))) :
    Reads M v (fun a ↦ ∀ x ∈ (M a).carrier, R a x) := by
  have he := read_exists (M := M) (v := v) (R := fun a x ↦ ¬ R a x)
    (fun f u x e hx h' ↦ (h f u x e hx h').neg)
  exact he.neg.congr fun _ ↦ by simp

theorem Reads.guard {P Q : A → Prop} (hp : Reads M v P)
    (hq : Reads (M ∘ (Subtype.val : Subtype P → A))
      (v.map (· ∘ Subtype.val)) (Q ∘ Subtype.val)) :
    Reads M v (fun a ↦ P a ∧ Q a) := by
  obtain ⟨q, hq⟩ := hq
  apply (hp.and (read_query (M := M) q (List.Subset.refl v))).congr
  intro a
  exact and_congr_right fun ha ↦ by
    simpa only [Function.comp_apply, values_map] using hq ⟨a, ha⟩

theorem Reads.remove {x : A → T} {P : A → Prop} (h : Reads M (x :: v) P)
    (hx : ∀ a, x a ∈ (M a).carrier)
    (he : ∀ {B : Type} (f : B → A) (u : List (B → T)) (y : B → T),
      Extends v f u → y ∈ u → (∀ b, y b ∈ (M (f b)).carrier) →
        Reads (M ∘ f) u (fun b ↦ y b = x (f b))) : Reads M v P := by
  obtain ⟨q, hq⟩ := h
  have hs : Reads M v (fun a ↦ ∃ y ∈ (M a).carrier, y = x a ∧
      q.eval (M a) (y :: values v a)) := by
    apply read_exists
    intro B f u y e hy hh
    have hl : y :: v.map (· ∘ f) ⊆ u := List.cons_subset.mpr ⟨hy, e⟩
    exact (he f u y e hy hh).and ((read_query q hl).congr fun _ ↦ by
      rw [values_cons, values_map]; rfl)
  apply hs.congr
  intro a
  simp [hx, ← hq a]

theorem Reads.remove_name {P : A → Prop} (c : Label)
    (hm : ∀ a, (M a).label c ∈ (M a).carrier)
    (h : Reads M ((fun a ↦ (M a).label c) :: v) P) : Reads M v P :=
  h.remove hm fun _ _ _ _ hy _ ↦ read_name hy c

theorem read_word_eq {w z : List (A → T)} (hw : w ⊆ v) (hz : z ⊆ v) :
    Reads M v (fun a ↦ values w a = values z a) := by
  induction w generalizing z with
  | nil =>
    cases z with
    | nil => simpa using read_const (M := M) (v := v) True
    | cons => simpa using read_const (M := M) (v := v) False
  | cons x w ih =>
    cases z with
    | nil => simpa using read_const (M := M) (v := v) False
    | cons y z =>
      obtain ⟨hx, hw⟩ := List.cons_subset.mp hw
      obtain ⟨hy, hz⟩ := List.cons_subset.mp hz
      exact ((read_eq hx hy).and (ih hw hz)).congr fun _ ↦ by simp

end Expr

end TopologyByExample.Approachability
