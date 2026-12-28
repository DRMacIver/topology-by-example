/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Data.Fintype.Sigma
public import Mathlib.Data.List.FinRange
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Logic.Equiv.Fin.Rotate
public import TopologyByExample.Theorems.PresentationIdentities.Accounts
public import TopologyByExample.Theorems.PresentationIdentities.Pairing

/-!
# Oriented faces of a relation identity

We keep the original positions of the letters in either orientation.
The pairing of sides must respect group labels. A condition on binary
edge labels encodes the feature of a sphere used in the Euler argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationHomology.Identities

/-! ## Cyclic words, walks and partial products

Orient a finite cycle in either direction, retaining the index of each
original letter. Negative traversal reverses both order and edge
direction. The two incidences of every corner agree when the product
around the cycle is the identity.
-/

section

open Function

variable {I X V G : Type} [Group G] {n : ℕ}

/-- Evaluate one signed generator. -/
def image (a : I → G) (x : I × Bool) : G := cond x.2 (a x.1) (a x.1)⁻¹

theorem image_flip (a : I → G) (x : I × Bool) : image a (flip x) = (image a x)⁻¹ := by
  rcases x with ⟨i, _ | _⟩ <;> simp [image, flip]

theorem product_image (a : I → G) (w : List (I × Bool)) :
    (List.ofFn fun k ↦ image a (w.get k)).prod = FreeGroup.lift a (FreeGroup.mk w) := by
  rw [← Function.comp_def, ← List.map_ofFn, List.ofFn_get, FreeGroup.lift_mk]
  rfl

/-- Traverse a letter with the given orientation. -/
def orient (b : Bool) (x : I × Bool) : I × Bool := cond b x (flip x)

theorem orient_flip (b : Bool) (x : I × Bool) : orient (!b) x = flip (orient b x) := by
  cases b <;> simp [orient, flip_twice _]

/-- Reverse the value of a letter for negative traversal. -/
def direct (b : Bool) (x : G) : G := cond b x x⁻¹

theorem image_orient (a : I → G) (b : Bool) (x : I × Bool) :
    image a (orient b x) = direct b (image a x) := by
  cases b <;> simp [orient, direct, image_flip]

/-- List the indices in the required order. -/
def route (b : Bool) (f : Fin n → X) : List X :=
  cond b (List.ofFn f) (List.ofFn f).reverse

theorem mem_route {b : Bool} {f : Fin n → X} {x : X} :
    x ∈ route b f ↔ ∃ k, f k = x := by
  cases b <;> simp [route, List.mem_ofFn]

theorem nodup_route {b : Bool} {f : Fin n → X} (h : Injective f) : (route b f).Nodup := by
  cases b <;> simpa only [route, Bool.cond_true, Bool.cond_false, List.nodup_reverse] using
    List.nodup_ofFn_ofInjective h

theorem map_route {Y : Type} (g : X → Y) (b : Bool) (f : Fin n → X) :
    (route b f).map g = route b (g ∘ f) := by
  cases b <;> simp [route, List.map_ofFn]

theorem mk_route (w : List (I × Bool)) (b : Bool) :
    FreeGroup.mk (route b (orient b ∘ w.get)) =
      cond b (FreeGroup.mk w) (FreeGroup.mk w)⁻¹ := by
  cases b
  · rw [route, Bool.cond_false, ← List.map_ofFn, List.ofFn_get]
    rfl
  · rw [route, Bool.cond_true, ← List.map_ofFn, List.ofFn_get]
    rw [show orient (I := I) true = id from rfl, List.map_id]
    rfl

/-- Cyclic successor for positive traversal, predecessor for negative. -/
def turn (b : Bool) : Equiv.Perm (Fin n) := cond b (finRotate n) (finRotate n).symm

theorem turn_back (b : Bool) : turn (n := n) (!b) = (turn b).symm := by cases b <;> rfl

/-- The endpoint at which the letter begins, counted in positive order. -/
def beginAt (b : Bool) (k : Fin n) : ℕ := cond b k.val (k.val + 1)

/-- Product of the first i factors, retaining any initial point. -/
def mark (g : G) (f : Fin n → G) (i : ℕ) : G := g * ((List.ofFn f).take i).prod

theorem mark_zero (g : G) (f : Fin n → G) : mark g f 0 = g := by simp [mark]

theorem mark_end (g : G) (f : Fin n → G) : mark g f n = g * (List.ofFn f).prod := by
  have h : (List.ofFn f).take n = List.ofFn f :=
    List.take_of_length_le (by simp)
  rw [mark, h]

theorem mark_succ (g : G) (f : Fin n → G) (k : Fin n) :
    mark g f (k.val + 1) = mark g f k * f k := by
  have h : k.val < (List.ofFn f).length := by simp
  unfold mark
  rw [List.take_succ_eq_append_getElem h, List.prod_append, List.prod_singleton, mul_assoc,
    List.getElem_ofFn]

theorem mark_next (g : G) (f : Fin n → G) (hf : (List.ofFn f).prod = 1) (k : Fin n) :
    mark g f (finRotate _ k).val = mark g f (k.val + 1) := by
  cases n with
  | zero => exact k.elim0
  | succ n =>
    rcases k with ⟨k, hk⟩
    change mark g f _ = mark g f (k + 1)
    rcases lt_or_eq_of_le (Nat.le_of_lt_succ hk) with he | rfl
    · rw [finRotate_of_lt he]
    rw [finRotate_last', mark_zero, mark_end, hf, mul_one]

theorem mark_turn (g : G) (f : Fin n → G) (hf : (List.ofFn f).prod = 1)
    (b : Bool) (k : Fin n) :
    mark g f (beginAt b (turn b k)) = mark g f (beginAt (!b) k) := by
  cases b
  · have h := mark_next g f hf ((finRotate _).symm k)
    rw [Equiv.apply_symm_apply] at h
    exact h.symm
  · exact mark_next g f hf k

theorem mark_direct (g : G) (f : Fin n → G) (b : Bool) (k : Fin n) :
    mark g f (beginAt b k) * direct b (f k) = mark g f (beginAt (!b) k) := by
  cases b
  · change mark g f (k.val + 1) * (f k)⁻¹ = mark g f k
    rw [mark_succ, mul_inv_cancel_right]
  · exact (mark_succ g f k).symm

theorem walk_list (s t : X → V) (v : ℕ → V) (p : Fin n → X)
    (hs : ∀ k, s (p k) = v k) (ht : ∀ k, t (p k) = v (k.val + 1)) :
    Walk s t (v 0) (List.ofFn p) (v n) := by
  induction n generalizing v with
  | zero => rw [List.ofFn_zero]; rfl
  | succ n ih =>
    rw [List.ofFn_succ]
    refine ⟨hs _, ?_⟩
    rw [ht]
    exact ih (fun i ↦ v (i + 1)) (fun k ↦ p k.succ) (fun k ↦ hs k.succ) (fun k ↦ ht k.succ)

theorem walk_route (s t : X → V) (v : ℕ → V) (b : Bool) (p : Fin n → X)
    (hs : ∀ k, s (p k) = v (beginAt b k)) (ht : ∀ k, t (p k) = v (beginAt (!b) k)) :
    Walk s t (cond b (v 0) (v n)) (route b p) (cond b (v n) (v 0)) := by
  cases b
  · exact (walk_list t s v p ht hs).reverse
  · exact walk_list s t v p hs ht

end

/-! ## Oriented faces and the sphere condition

Each oriented copy of a relator has a base point in the group. The
corners are indexed by the original positions, in either orientation.
Paired darts must have opposite letters and agree at corresponding
endpoints. We impose the cochain condition that every closed binary edge
label is the gradient of a vertex potential.
-/

section

open Function MonoidAlgebra

variable {I J G S : Type} [Group G] {W : J → List (I × Bool)}

/-- The labelled relators evaluate to the identity in G. -/
def Kills (a : I → G) (W : J → List (I × Bool)) : Prop :=
  ∀ j, FreeGroup.lift a (FreeGroup.mk (W j)) = 1

theorem kills_of_presents {a : I → G} {r : J → FreeGroup I} (p : Presents a r)
    (h : ∀ j, r j = FreeGroup.mk (W j)) : Kills a W := by
  intro j
  rw [← h]
  exact p.rel j

/-- A collection of oriented copies of relators. -/
structure Faces (W : J → List (I × Bool)) (G S : Type) where
  /-- Relator used on each face. -/
  index : S → J
  /-- Sign of traversal on the face. -/
  pos : S → Bool
  /-- Element of the group at the chosen initial point of the relator. -/
  base : S → G

/-- Unoriented occurrences in the family of relators. -/
abbrev Location (W : J → List (I × Bool)) := Σ j, Fin (W j).length

namespace Faces

variable (F : Faces W G S)

/-- The side indices of a given face. -/
abbrev Pos (s : S) := Fin (W (F.index s)).length

/-- Directed sides of all faces. -/
abbrev Dart := Σ s, F.Pos s

/-- The original relator and position underlying a dart. -/
def location (d : F.Dart) : Location W := ⟨F.index d.1, d.2⟩

/-- The signed letter at a dart. -/
def letter (d : F.Dart) : I × Bool :=
  orient (F.pos d.1) ((W (F.index d.1)).get d.2)

/-- Successor around the oriented face. -/
def next (d : F.Dart) : F.Dart := ⟨d.1, turn (F.pos d.1) d.2⟩

/-- Predecessor around the oriented face. -/
def prev (d : F.Dart) : F.Dart := ⟨d.1, (turn (F.pos d.1)).symm d.2⟩

omit [Group G] in
@[simp]
theorem next_prev (d : F.Dart) : F.next (F.prev d) = d := by
  exact congrArg (Sigma.mk d.1) ((turn (F.pos d.1)).apply_symm_apply d.2)

omit [Group G] in
@[simp]
theorem prev_next (d : F.Dart) : F.prev (F.next d) = d := by
  exact congrArg (Sigma.mk d.1) ((turn (F.pos d.1)).symm_apply_apply d.2)

/-- Prefix product giving the group coordinate of a dart's source. -/
def node (a : I → G) (d : F.Dart) : G :=
  mark (F.base d.1) (fun k ↦ image a ((W (F.index d.1)).get k)) (beginAt (F.pos d.1) d.2)

theorem node_next {a : I → G} (h : Kills a W) (d : F.Dart) :
    F.node a (F.next d) = F.node a d * image a (F.letter d) := by
  have he := (product_image a (W (F.index d.1))).trans (h _)
  rw [node, next, node, letter, image_orient, mark_direct, mark_turn _ _ he]

/-- Signed count of the relator copies by their group coordinates. -/
def total [Fintype S] : J →₀ ℤ[G] :=
  ∑ s, charge (F.index s) (F.base s) (F.pos s)

/-- A binary edge labeling with zero boundary sum on a face. -/
def SumZero (m : F.Dart → ZMod 2) (s : S) : Prop :=
  (∑ k : F.Pos s, m ⟨s, k⟩) = 0

/-- The condition on the pairing used in the Euler argument. -/
def Sphere (E : F.Dart → F.Dart) : Prop :=
  ∀ m : F.Dart → ZMod 2, (∀ d, m (E d) = m d) → (∀ s, F.SumZero m s) →
    ∃ v : F.Dart → ZMod 2, (∀ d, v (F.next d) = v d + m d) ∧ ∀ d, v (E d) = v (F.next d)

/-- There is no immediate cancellation between two copies of a relator. -/
def Reduced (E : F.Dart → F.Dart) : Prop := ∀ d, F.location (E d) ≠ F.location d

end Faces

/-- A spherical pairing, expressed in terms of the cochain condition. -/
structure ClosedDiagram (a : I → G) (F : Faces W G S) (E : F.Dart → F.Dart) : Prop where
  twice : Involutive E
  opposite : ∀ d, F.letter (E d) = flip (F.letter d)
  reverse : ∀ d, F.node a (E d) = F.node a (F.next d)
  sphere : F.Sphere E

namespace ClosedDiagram

variable {a : I → G} {F : Faces W G S} {E : F.Dart → F.Dart} (D : ClosedDiagram a F E)

include D

theorem ne (d : F.Dart) : E d ≠ d := by
  intro h
  exact flip_ne _ ((D.opposite d).symm.trans (congrArg F.letter h))

theorem reverse_next (d : F.Dart) : F.node a (F.next (E d)) = F.node a d := by
  rw [← D.reverse, D.twice _]

end ClosedDiagram

end

end TopologyByExample.PresentationHomology.Identities
