/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Fin
public import TopologyByExample.Theorems.PresentationWeights.Euler
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Corner weights for group presentations

A reduced diagram has a closed walk at each vertex in the directed link.
Lower bounds on circuit weights and upper bounds on face weights imply
independence of the lifted relators. We also give two sufficient criteria
via distance labels and two-colourings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationHomology.Identities

/-! ## The corner weight test for presentations

The directed link states are corners read in either orientation. To pass
to the next corner around a vertex one crosses the preceding side, using
a different occurrence with the opposite letter. A lower bound on the
weights of these circuits and the face upper bounds preclude a reduced
spherical diagram.
-/

section

open Function

variable {I J G S : Type} {W : J → List (I × Bool)}

/-- An oriented occurrence. This also specifies the corner at its source. -/
abbrev Flag (W : J → List (I × Bool)) := Location W × Bool

namespace Flag

/-- The starting side of a cyclic reading of the relator. -/
def symbol (x : Flag W) : I × Bool := orient x.2 (Location.symbol x.1)

/-- Next side in this cyclic reading. -/
def next (x : Flag W) : Flag W := (⟨x.1.1, turn x.2 x.1.2⟩, x.2)

/-- Previous side in this cyclic reading. -/
def prev (x : Flag W) : Flag W := (⟨x.1.1, (turn x.2).symm x.1.2⟩, x.2)

/-- The opposite reading starting at the same original side. -/
def reverse (x : Flag W) : Flag W := (x.1, !x.2)

@[simp]
theorem next_prev (x : Flag W) : next (prev x) = x :=
  congrArg (fun k ↦ (⟨x.1.1, k⟩, x.2) : Fin (W x.1.1).length → Flag W)
    ((turn x.2).apply_symm_apply x.1.2)

@[simp]
theorem prev_next (x : Flag W) : prev (next x) = x :=
  congrArg (fun k ↦ (⟨x.1.1, k⟩, x.2) : Fin (W x.1.1).length → Flag W)
    ((turn x.2).symm_apply_apply x.1.2)

@[simp]
theorem reverse_reverse (x : Flag W) : reverse (reverse x) = x := by simp [reverse]

theorem symbol_reverse (x : Flag W) : symbol (reverse x) = flip (symbol x) :=
  orient_flip _ _

theorem next_reverse (x : Flag W) : next (reverse x) = reverse (prev x) := by
  simp only [next, reverse, prev, turn_back]
  rfl

theorem prev_reverse (x : Flag W) : prev (reverse x) = reverse (next x) := by
  simp only [next, reverse, prev, turn_back, Equiv.symm_symm]
  rfl

/-- Transition around a vertex in a reduced diagram. -/
def Hop (x y : Flag W) : Prop :=
  symbol y = flip (symbol (prev x)) ∧ y.1 ≠ (prev x).1

instance [DecidableEq I] [DecidableEq J] (x y : Flag W) : Decidable (Hop x y) := by
  unfold Hop
  infer_instance

/-- Closed walk of directed link states. -/
def Circuit {n : ℕ} (p : Fin n → Flag W) : Prop := ∀ i, Hop (p i) (p (finRotate _ i))

end Flag

/-- Read off the oriented occurrence at a diagram corner. -/
def Faces.flag (F : Faces W G S) (d : F.Dart) : Flag W := (F.location d, F.pos d.1)

theorem Faces.flag_next (F : Faces W G S) (d : F.Dart) :
    F.flag (F.next d) = Flag.next (F.flag d) := rfl

theorem Faces.flag_prev (F : Faces W G S) (d : F.Dart) :
    F.flag (F.prev d) = Flag.prev (F.flag d) := rfl

theorem Faces.symbol_flag (F : Faces W G S) (d : F.Dart) :
    Flag.symbol (F.flag d) = F.letter d := rfl

section

variable [Group G] {a : I → G} {F : Faces W G S} {E : F.Dart → F.Dart}

theorem ClosedDiagram.hop (D : ClosedDiagram a F E) (h : F.Reduced E) (d : F.Dart) :
    Flag.Hop (F.flag d) (F.flag (F.swivel E d)) :=
  ⟨D.opposite (F.prev d), h _⟩

end

/-- A collection of corner weights satisfying the two curvature bounds.
Weights may depend on the orientation, and no positivity is required. -/
structure Valid (W : J → List (I × Bool)) (w : Flag W → ℚ) : Prop where
  face : ∀ j b, (∑ k : Fin (W j).length, w (⟨j, k⟩, b)) ≤ ((W j).length : ℚ) - 2
  link : ∀ (n : ℕ), 0 < n → ∀ p : Fin n → Flag W, Flag.Circuit p → 2 ≤ ∑ i, w (p i)

namespace Valid

variable {w : Flag W → ℚ} (h : Valid W w)

include h

theorem nonempty_faces (j : J) : 0 < (W j).length := by
  by_contra! hn
  have hz := Nat.eq_zero_of_le_zero hn
  have he := h.face j true
  have : IsEmpty (Fin (W j).length) := by rw [hz]; infer_instance
  rw [Finset.sum_of_isEmpty, hz] at he
  norm_num at he

variable [Group G] {a : I → G} {F : Faces W G S} {E : F.Dart → F.Dart}

theorem excludes [Finite S] [Nonempty S] (D : ClosedDiagram a F E) (hr : F.Reduced E) :
    False := by
  obtain ⟨s⟩ := ‹Nonempty S›
  have : Nonempty F.Dart := ⟨⟨s, ⟨0, h.nonempty_faces _⟩⟩⟩
  refine D.impossible (fun d ↦ w (F.flag d)) ?_ (fun t ↦ h.face (F.index t) (F.pos t))
  intro n hn l _ hl
  refine h.link n hn (F.flag ∘ l) ?_
  intro i
  rw [comp_apply, comp_apply, hl]
  exact D.hop hr _

/-- The weight test implies independence of the lifted relators. -/
theorem injective {r : J → FreeGroup I} (p : Presents a r)
    (hw : ∀ j, r j = FreeGroup.mk (W j)) : Injective (boundary ℤ a r) :=
  injective_of_reduced p hw fun _ _ D hr ↦ h.excludes D hr

end Valid

/-- A system of potentials bounding all reduced circuit weights. Along
a transition into the distinguished corner, charge an extra two. -/
def Potential [DecidableEq J] (w : Flag W → ℚ) (d : Flag W → Flag W → ℚ) : Prop :=
  ∀ o x y, Flag.Hop x y → d o y + (if y = o then 2 else 0) ≤ d o x + w x

theorem Potential.valid [DecidableEq J] {w : Flag W → ℚ} {d : Flag W → Flag W → ℚ}
    (h : Potential w d)
    (hf : ∀ j b, (∑ k : Fin (W j).length, w (⟨j, k⟩, b)) ≤ ((W j).length : ℚ) - 2) :
    Valid W w := by
  refine ⟨hf, fun n hn p hp ↦ ?_⟩
  let k : Fin n := ⟨0, hn⟩
  let o := p (finRotate _ k)
  have he := Finset.sum_le_sum (s := Finset.univ) fun i _ ↦ h o _ _ (hp i)
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib,
    Equiv.sum_comp (finRotate n) (fun j ↦ d o (p j))] at he
  have hlo : 2 ≤ ∑ i : Fin n, if p (finRotate _ i) = o then (2 : ℚ) else 0 :=
    le_trans (by rw [ite_eq_left (show p (finRotate _ k) = o from rfl)])
      (Finset.single_le_sum (f := fun i ↦ if p (finRotate _ i) = o then (2 : ℚ) else 0)
        (fun _ _ ↦ by split <;> norm_num) (Finset.mem_univ k))
  exact hlo.trans (le_of_add_le_add_left he)

end

/-! ## A two-colour weight criterion

Give half weight to a corner whose two letters have different colours
and full weight otherwise. Every face needs at least four colour
changes. The only link cycles requiring checks are loops and digons:
a triangle cannot consist of three colour changes.
-/

section

open Function

variable {I J G : Type} {W : J → List (I × Bool)}

/-- Integral units of half a turn at a corner. -/
def units (x y : Bool) : ℕ := if x = y then 2 else 1

/-- The colour of the generator used by the current side. -/
def color (f : I → Bool) (x : Flag W) := f (Flag.symbol x).1

/-- Half-turn units of corner weight for a two-colouring. -/
def angle (f : I → Bool) (x : Flag W) : ℕ := units (color f x) (color f (Flag.prev x))

/-- The face tests, absence of loops, and absence of two-cycles
crossing the cut. -/
def Coloring (W : J → List (I × Bool)) (f : I → Bool) : Prop :=
  (∀ j b, (∑ k : Fin (W j).length, angle f (⟨j, k⟩, b)) + 4 ≤ 2 * (W j).length) ∧
  (∀ x : Flag W, ¬ Flag.Hop x x) ∧
  (∀ x y : Flag W, Flag.Hop x y → Flag.Hop y x → angle f x = 2)

namespace Coloring

variable {f : I → Bool}

theorem step {x y : Flag W} (h : Flag.Hop x y) :
    angle f x = units (color f x) (color f y) := by
  have e : color f (Flag.prev x) = color f y := by
    rw [color, color, h.1]
    rfl
  rw [angle, e]

private theorem triangle (x y z : Bool) : 4 ≤ units x y + units y z + units z x := by
  cases x <;> cases y <;> cases z <;> decide

variable (h : Coloring W f)

include h

theorem circuit {n : ℕ} (hn : 0 < n) (p : Fin n → Flag W) (hp : Flag.Circuit p) :
    4 ≤ ∑ i, angle f (p i) := by
  match n with
  | 0 => omega
  | 1 => exact (h.2.1 (p 0) (hp 0)).elim
  | 2 =>
    have h0 : Flag.Hop (p 0) (p 1) := hp 0
    have h1 : Flag.Hop (p 1) (p 0) := hp 1
    rw [Fin.sum_univ_two, h.2.2 _ _ h0 h1, h.2.2 _ _ h1 h0]
  | 3 =>
    have h0 : Flag.Hop (p 0) (p 1) := hp 0
    have h1 : Flag.Hop (p 1) (p 2) := hp 1
    have h2 : Flag.Hop (p 2) (p 0) := hp 2
    rw [Fin.sum_univ_three, step h0, step h1, step h2]
    exact triangle _ _ _
  | m + 4 =>
    have he (i : Fin (m + 4)) : 1 ≤ angle f (p i) := by
      unfold angle units
      split <;> decide
    have hs := Finset.sum_le_sum (s := Finset.univ) fun i _ ↦ he i
    exact le_trans (Nat.le_add_left _ _) (by simpa using hs)

theorem valid : Valid W (fun x ↦ (angle f x : ℚ) / 2) := by
  constructor
  · intro j b
    have he := h.1 j b
    have ha : (∑ k : Fin (W j).length, (angle f (⟨j, k⟩, b) : ℚ)) + 4 ≤
        2 * ((W j).length : ℚ) := by exact_mod_cast he
    simp only [div_eq_mul_inv, ← Finset.sum_mul]
    rw [← div_eq_mul_inv]
    linarith
  intro n hn p hp
  have he : (4 : ℚ) ≤ ∑ i, (angle f (p i) : ℚ) := by exact_mod_cast h.circuit hn p hp
  simp only [div_eq_mul_inv, ← Finset.sum_mul]
  rw [← div_eq_mul_inv]
  linarith

theorem injective [Group G] {a : I → G} {r : J → FreeGroup I} (p : Presents a r)
    (hw : ∀ j, r j = FreeGroup.mk (W j)) : Injective (boundary ℤ a r) :=
  h.valid.injective p hw

end Coloring

end

end TopologyByExample.PresentationHomology.Identities
