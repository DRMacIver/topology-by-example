/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Shown

/-!
# Translating quantification by a disjunction over computations

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch Expr

variable {T A B : Type} [LinearOrder T] {M : Frame T} {D : ℕ → Query}
    {p : List T} {b : T} {u v w : List (A → T)} {x : A → T}

/-- The translation hypothesis for one extra variable. -/
def ShownEach (M : Frame T) (D : ℕ → Query) (p : List T) (b : T)
    (u : List (A → T)) (P : A → T → Prop) : Prop :=
  ∀ {B : Type} (f : B → A) z (y : B → T), Extends u f z → Shown M D p z y →
    Reads (fun _ ↦ chart M D p b) z (fun i ↦ P (f i) (y i))

variable {P : A → T → Prop}

theorem ShownEach.one (h : ShownEach M D p b u P) (s : Sketch) (hv : v ⊆ u) :
    Reads (fun _ ↦ chart M D p b) u
      (fun i ↦ ∃ y, s.Computes M D p (values v i) [y] ∧ P i y) := by
  let E i := ∃ y, s.Computes M D p (values v i) [y]
  have he : Reads (fun _ ↦ chart M D p b) u E := by
    apply ((read_const (s.width = 1)).and (read_pullback b s .valid hv)).congr
    intro i
    constructor
    · rintro ⟨hw, w, hh, _⟩
      obtain ⟨x, rfl⟩ := List.length_eq_one_iff.mp (hh.shape.2.trans hw)
      exact ⟨x, hh⟩
    · rintro ⟨y, hy⟩
      exact ⟨hy.shape.2.symm, _, hy, trivial⟩
  let f : Subtype E → A := Subtype.val
  have hh (i : Subtype E) : ∃ y, s.Computes M D p (values v (f i)) [y] := i.property
  choose y hy using hh
  have e : Extends u f (u.map (· ∘ f)) := List.Subset.refl _
  have hs : Shown M D p (u.map (· ∘ f)) y :=
    ⟨s, _, e.sub hv, fun i ↦ by rw [values_map]; exact hy i⟩
  let Q i := ∃ x, s.Computes M D p (values v i) [x] ∧ P i x
  have hr : Reads (fun _ ↦ chart M D p b) (u.map (· ∘ f)) (Q ∘ f) := by
    apply (h f _ y e hs).congr
    intro i
    constructor
    · exact fun ht ↦ ⟨_, hy i, ht⟩
    · rintro ⟨x, hx, ht⟩
      exact (List.cons.inj (hx.unique (hy i))).1 ▸ ht
  exact (he.guard (Q := Q) hr).congr fun _ ↦ and_iff_right_of_imp fun ⟨x, hx, _⟩ ↦ ⟨_, hx⟩

theorem ShownEach.exists (h : ShownEach M D p b u P) (hc : Covers M D p b) :
    Reads (fun _ ↦ chart M D p b) u (fun i ↦ ∃ x ∈ M.carrier, P i x) := by
  let Q (s : Sketch) i v := ∃ x, s.Computes M D p v [x] ∧ P i x
  have hh (s : Sketch) : Reads (fun _ ↦ chart M D p b) u
      (fun i ↦ ∃ v, v.length = s.arity ∧ Inside (Iio b) v ∧ Q s i v) := by
    apply read_exs (R := Q s)
    intro B f z r e hr _ _
    have h' : ShownEach M D p b z (fun i ↦ P (f i)) :=
      fun g _ _ e' ↦ h (f ∘ g) _ _ (e.trans e')
    exact h'.one s hr
  apply (read_some hh).congr
  intro i
  constructor
  · rintro ⟨s, v, _, hv, x, hx, hp⟩
    exact ⟨x, (inside_cons.mp (hx.inside hc.params (hv.mono hc.sub))).1, hp⟩
  · rintro ⟨x, hx, hp⟩
    obtain ⟨s, v, hv, hs⟩ := hc.word (show Inside M.carrier [x] by simp [hx])
    exact ⟨s, v, hs.shape.1, hv, x, hs, hp⟩

end TopologyByExample.Approachability
