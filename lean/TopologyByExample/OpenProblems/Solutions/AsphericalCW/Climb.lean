/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.Cyclic
public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.Cochain

/-!
# Equivariant cyclic cochains

Successive splittings and coboundaries turn the constant degree-zero cochain into
a locally vanishing cochain when the marks include a locally constant one around
each point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Filter Set Topology

namespace TopologyByExample.AsphericalCW.Cyclic

variable {E : Type*}

section Coboundary

variable {A : Type*} [AddCommGroup A]

private theorem cob_congr_on (U : Set E) (f g : List E → A)
    (h : ∀ m : List E, (∀ z ∈ m, z ∈ U) → f m = g m)
    (l : List E) (hl : ∀ z ∈ l, z ∈ U) : cob f l = cob g l := by
  induction l generalizing f g with
  | nil => rfl
  | cons x xs ih =>
    have htail : ∀ z ∈ xs, z ∈ U := fun z hz ↦ hl z (List.mem_cons_of_mem x hz)
    rw [cob_cons, cob_cons, h xs htail, ih _ _ ?_ htail]
    intro m hm
    apply h
    intro z hz
    rcases List.mem_cons.mp hz with rfl | hz
    · exact hl _ List.mem_cons_self
    · exact hm z hz

theorem cob_zero_apply (l : List E) : cob (0 : List E → A) l = 0 := by
  induction l with
  | nil => rfl
  | cons x xs ih => exact (show (0 : A) - cob (0 : List E → A) xs = 0 by rw [ih, sub_zero])

end Coboundary

variable {p : ℕ}

/-- Cochains that intertwine the action on entries with rotation of their values. -/
@[expose] def EquivC [AddAction (ZMod p) E] (f : List E → V p) : Prop :=
  ∀ (k : ZMod p) (l : List E), f (l.map (k +ᵥ ·)) = rot k (f l)

/-- The constant cochain of degree zero, represented on lists of length one. -/
@[expose] def start (p : ℕ) (l : List E) : V p :=
  if l.length = 1 then (fun _ ↦ 1) else 0

/-- Apply the marked splitting using the label at the first entry. -/
@[expose] def divide (b : Bool) (c : E → ZMod p) (f : List E → V p) : List E → V p
  | [] => 0
  | x :: xs => split b (c x) (f (x :: xs))

/-- Take one splitting and coboundary for each label, alternating the periodic operators. -/
@[expose] def climb (b : Bool) (f : List E → V p) (cs : List (E → ZMod p)) : List E → V p :=
  match cs with
  | [] => f
  | c :: cs => climb (!b) (cob (divide b c f)) cs

private theorem divide_eq_on (b : Bool) (c : E → ZMod p) (f : List E → V p)
    (hn : f [] = 0) (U : Set E) (k : ZMod p) (hc : ∀ e ∈ U, c e = k)
    (l : List E) (hl : ∀ z ∈ l, z ∈ U) :
    divide b c f l = split b k (f l) := by
  cases l with
  | nil => rw [divide, hn, map_zero]
  | cons x xs => rw [divide, hc x (hl x List.mem_cons_self)]

private theorem climb_zero_on (b : Bool) (f : List E → V p) (cs : List (E → ZMod p))
    (U : Set E) (h : ∀ l : List E, (∀ z ∈ l, z ∈ U) → f l = 0)
    (l : List E) (hl : ∀ z ∈ l, z ∈ U) : climb b f cs l = 0 := by
  induction cs generalizing b f with
  | nil => exact h l hl
  | cons c cs ih =>
    rw [climb]
    apply ih _ _
    intro m hm
    rw [cob_congr_on U (divide b c f) 0 ?_ m hm, cob_zero_apply]
    intro a ha
    cases a with
    | nil => rfl
    | cons x xs => rw [divide, h _ ha, map_zero]; rfl

private theorem climb_zero_on_mark (b : Bool) (f : List E → V p) (cs : List (E → ZMod p))
    (hn : f [] = 0) (hd : ∀ l : List E, cob f l = 0) (U : Set E)
    (c : E → ZMod p) (hc : c ∈ cs) (k : ZMod p) (hk : ∀ e ∈ U, c e = k)
    (l : List E) (hl : ∀ z ∈ l, z ∈ U) : climb b f cs l = 0 := by
  induction cs generalizing b f with
  | nil => exact (List.not_mem_nil hc).elim
  | cons d ds ih =>
    rw [climb]
    rcases List.mem_cons.mp hc with rfl | hc
    · apply climb_zero_on _ _ _ U ?_ l hl
      intro m hm
      rw [cob_congr_on U _ _ (divide_eq_on b c f hn U k hk) m hm, cob_hom, hd, map_zero]
    · exact ih (!b) _ (cob_nil _) (cob_cob _) hc

private theorem cob_start (l : List E) : cob (start p) l = 0 := by
  cases l with
  | nil => rfl
  | cons x xs =>
    rw [cob_cons]
    cases xs with
    | nil => simp [start]
    | cons y ys =>
      rw [cob_cons]
      have hxy : start p (y :: ys) = start p (x :: ys) := by simp [start]
      have hzero : (fun m : List E ↦ start p (x :: y :: m)) = 0 := by
        funext m
        simp [start]
      rw [hxy, hzero, cob_zero_apply, sub_zero, sub_self]

variable [NeZero p]

/-- The starting cochain is equivariant, vanishes on the empty list, and is a cocycle in
the kernel of the difference operator. -/
theorem valid_start [AddAction (ZMod p) E] :
    EquivC (E := E) (start p) ∧ (start p : List E → V p) [] = 0 ∧
      (∀ l : List E, op p false (start p l) = 0) ∧ (∀ l : List E, cob (start p) l = 0) := by
  refine ⟨?_, rfl, ?_, cob_start⟩
  · intro k l
    simp only [start, List.length_map]
    split <;> rfl
  · intro l
    unfold start
    split
    · exact op_one
    · exact map_zero _

/-- Splitting lifts a valid cochain through the current operator and yields a valid cochain
for the next operator after taking the coboundary. -/
theorem valid_step [AddAction (ZMod p) E] (b : Bool) (f : List E → V p) (c : E → ZMod p)
    (hf : EquivC f) (hn : f [] = 0) (ho : ∀ l, op p (!b) (f l) = 0)
    (hd : ∀ l, cob f l = 0) (hc : ∀ (k : ZMod p) e, c (k +ᵥ e) = k + c e) :
    let g := divide b c f
    EquivC g ∧ (∀ l, op p b (g l) = f l) ∧ EquivC (cob g) ∧ cob g [] = 0 ∧
      (∀ l, op p b (cob g l) = 0) ∧ (∀ l, cob (cob g) l = 0) := by
  dsimp only
  have hg : EquivC (divide b c f) := by
    intro k l
    cases l with
    | nil => exact (map_zero (rot k)).symm
    | cons x xs =>
      change split b (c (k +ᵥ x)) (f ((x :: xs).map (k +ᵥ ·))) =
        rot k (split b (c x) (f (x :: xs)))
      rw [hc, hf, add_comm k (c x), split_rot]
  have hdiv (l : List E) : op p b (divide b c f l) = f l := by
    cases l with
    | nil => rw [divide, map_zero, hn]
    | cons x xs => exact op_split b (c x) (f (x :: xs)) (ho _)
  refine ⟨hg, hdiv, ?_, rfl, ?_, cob_cob _⟩
  · intro k l
    rw [cob_map, funext (hg k), cob_hom]
  · intro l
    rw [← cob_hom, funext hdiv, hd]

omit [NeZero p] in
/-- A locally constant label among the marks around each point makes the final cochain
vanish locally. -/
theorem climb_near [TopologicalSpace E] (cs : List (E → ZMod p))
    (hc : ∀ e : E, ∃ c ∈ cs, ∀ᶠ y in 𝓝 e, c y = c e) :
    Near univ (climb true (start p) cs) := by
  intro e _
  obtain ⟨c, hc, he⟩ := hc e
  refine ⟨{y | c y = c e}, he, fun l hl ↦ ?_⟩
  exact climb_zero_on_mark true (start p) cs rfl cob_start
    _ c hc (c e) (fun _ hy ↦ hy) l hl

end TopologyByExample.AsphericalCW.Cyclic
