/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarNear
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Local changes of binary coordinates

To move one point onto another, flip just the bits where the points
differ. Within a cylinder this can be done without moving any other
cylinder of the same depth.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

variable {p : Ultrafilter ℕ} {J : Type}

/-- Flip the positions on which the first two arguments differ. -/
def flip (a b x : Power p J) : Power p J := fun j ↦
  ⟨fun k ↦ if (a j).val k = (b j).val k then (x j).val k else !(x j).val k, by
    have ha : ones (a j).val ∈ p.toFilter := (a j).property
    have hb : ones (b j).val ∈ p.toFilter := (b j).property
    have hx : ones (x j).val ∈ p.toFilter := (x j).property
    apply mem_of_superset (inter_mem (inter_mem ha hb) hx)
    rintro k ⟨⟨hk, hk'⟩, ht⟩
    have he : (a j).val k = (b j).val k := Eq.trans hk (Eq.symm hk')
    change (if (a j).val k = (b j).val k then (x j).val k else !(x j).val k) = true
    exact (ite_eq_left he).trans ht⟩

theorem flip_self (a b : Power p J) : flip a b a = b := by
  refine funext fun j ↦ Subtype.ext (funext fun k ↦ ?_)
  simp only [flip]
  cases (a j).val k <;> cases (b j).val k <;> rfl

theorem flip_involutive (a b : Power p J) : Involutive (flip a b) := by
  intro x
  refine funext fun j ↦ Subtype.ext (funext fun k ↦ ?_)
  by_cases h : (a j).val k = (b j).val k <;> simp [flip, h]

variable [Countable J]

open Classical in
/-- Perform the flip only on the cylinder of a given depth. -/
noncomputable def localFlip (m : ℕ) (a b x : Power p J) : Power p J :=
  if Near m a x then flip a b x else x

variable {a b x y : Power p J} {m n : ℕ}

theorem localFlip_self (m : ℕ) (a b : Power p J) : localFlip m a b a = b := by
  simp [localFlip, Near.refl, flip_self]

theorem localFlip_fixed (m : ℕ) (j : J) (k : ℕ) (h : (a j).val k = (b j).val k)
    (x : Power p J) : (localFlip m a b x j).val k = (x j).val k := by
  unfold localFlip
  split <;> simp [flip, h]

theorem localFlip_near (h : Near m a b) (x : Power p J) : Near m x (localFlip m a b x) :=
  fun j hj k hk ↦ (localFlip_fixed m j k (h j hj k hk) x).symm

theorem localFlip_involutive (h : Near m a b) : Involutive (localFlip m a b) := by
  intro x
  by_cases hx : Near m a x
  · have he := hx.trans (localFlip_near h x)
    rw [localFlip, ite_eq_left he, localFlip, ite_eq_left hx, flip_involutive]
  · simp [localFlip, hx]

theorem localFlip_respects (h : Near m a b) (hne : Near n x y) :
    Near n (localFlip m a b x) (localFlip m a b y) := by
  rcases le_total n m with hl | hl
  · exact ((localFlip_near h x).lower hl).symm.trans
      (hne.trans ((localFlip_near h y).lower hl))
  have he : Near m a x ↔ Near m a y :=
    ⟨fun hx ↦ hx.trans (hne.lower hl), fun hy ↦ hy.trans (hne.lower hl).symm⟩
  unfold localFlip
  rw [he]
  split
  · intro j hj k hk
    simp [flip, hne j hj k hk]
  · exact hne

end TopologyByExample.Canjar
