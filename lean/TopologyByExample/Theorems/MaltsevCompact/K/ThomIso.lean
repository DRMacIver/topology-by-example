/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Thom

/-!
# The equivariant Thom isomorphism in scalar directions

For a finite group the correspondence identifies equivariant K classes
of a compact base with the classes on the compactified scalar directions
that vanish at infinity. For an arbitrary discrete group we prove only
uniqueness on both sides and that every class vanishing at infinity is
attained. The correspondence is natural with respect to the base and group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

/-- The relation between a class and its chosen Thom class. -/
def Thom (χ : G →* Circle) (a : K₀ X) (n : ℕ) (b : K₀ (susp X χ n)) : Prop :=
  (scalarData n).rel χ a b

namespace Thom

variable {χ : G →* Circle} {n : ℕ} {a a' : K₀ X} {b b' : K₀ (susp X χ n)}

theorem of_zero (χ : G →* Circle) (n : ℕ) : Thom χ (0 : K₀ X) n 0 :=
  (scalarData n).zero X χ

theorem sub (h : Thom χ a n b) (h' : Thom χ a' n b') : Thom χ (a - a') n (b - b') :=
  (scalarData n).sub h h'

theorem unique (h : Thom χ a n b) (h' : Thom χ a n b') : b = b' :=
  (scalarData n).unique h h'

theorem injective (h : Thom χ a n b) (h' : Thom χ a' n b) : a = a' :=
  (scalarData n).injective h h'

theorem at_infinity (h : Thom χ a n b) : pull (infinity X χ (Vec n)) b = 0 :=
  (scalarData n).at_infinity h

theorem at_origin (h : Thom χ a n b) :
    pull (origin X χ (Vec n)) b = ((1 - twistEnd χ X) ^ n) a :=
  (scalarData n).at_origin h

theorem exists_class [Finite G] (χ : G →* Circle) (a : K₀ X) (n : ℕ) :
    ∃ b, Thom χ a n b := (scalarData n).exists_class χ a

theorem range (hb : pull (infinity X χ (Vec n)) b = 0) : ∃ a, Thom χ a n b :=
  (scalarData n).range hb

theorem pull_base (h : Thom χ a n b) (f : Base.Map Y X) :
    Thom χ (pull f a) n (pull (f.across (cap χ (Vec n))) b) :=
  (scalarData n).pull_base h f

theorem change_group {D : Type} [Group D] (h : Thom χ a n b) (s : D →* G) :
    Thom (χ.comp s) (change s a) n (change s b) :=
  (scalarData n).change_group h s

end Thom

end TopologyByExample.MaltsevCompact.K
