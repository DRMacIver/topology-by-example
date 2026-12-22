/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Separation
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.SparseTwin012

/-!
# The finite trees in the Gruenhage–Koszmider construction

Each tree of height `n + 1` is a compactification of the topological sum of its branches.
The clopen cones of descendants separate points and each point is in only finitely many
of them. See Gruenhage and Koszmider, Fund. Math. 149 (1996), 143–166, Proposition 1.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology OnePoint

namespace TopologyByExample.GruenhageKoszmider

/-- A compact level with clopen cones indexed by words. -/
structure Level (A : Type) (n : ℕ) where
  /-- The points in the tree. -/
  Pt : Type
  /-- The tree topology. -/
  [top : TopologicalSpace Pt]
  /-- Compactness of the tree. -/
  [compact : CompactSpace Pt]
  /-- The tree is Hausdorff. -/
  [haus : T2Space Pt]
  /-- Each subspace of the tree is normal. -/
  [normal : CompletelyNormalSpace Pt]
  /-- All extensions of a word in the tree. -/
  cone : List A → Set Pt
  /-- Cones are clopen. -/
  clopen : ∀ w, IsClopen (cone w)
  /-- The empty word is a prefix of every node. -/
  root : cone [] = univ
  /-- Short words have extensions. -/
  inhabited : ∀ w, w.length ≤ n → (cone w).Nonempty
  /-- Extending a word shrinks its cone. -/
  nested : ∀ w t, cone (w ++ t) ⊆ cone w
  /-- The cones separate points. -/
  separates : ∀ x y, (∀ w, x ∈ cone w ↔ y ∈ cone w) → x = y
  /-- Each point has finitely many prefixes. -/
  finite : ∀ x, {w | x ∈ cone w}.Finite

attribute [instance] Level.top Level.compact Level.haus Level.normal

namespace Level

variable {A : Type} {n : ℕ} (L : Level A n)

/-- The inclusion of a branch. -/
def branch (a : A) (x : L.Pt) : OnePoint (Σ _ : A, L.Pt) :=
  ↑(⟨a, x⟩ : Σ _ : A, L.Pt)

theorem branch_open (a : A) : IsOpenEmbedding (L.branch a) :=
  isOpenEmbedding_coe.comp .sigmaMk

/-- A cone in the tree obtained by adjoining a root. -/
def nextCone : List A → Set (OnePoint (Σ _ : A, L.Pt))
  | [] => univ
  | a :: w => L.branch a '' L.cone w

@[simp]
theorem branch_mem (a : A) (x : L.Pt) (w : List A) :
    L.branch a x ∈ L.nextCone (a :: w) ↔ x ∈ L.cone w :=
  (L.branch_open a).injective.mem_set_image

theorem branch_eq {a b : A} {x : L.Pt} {w : List A}
    (h : L.branch a x ∈ L.nextCone (b :: w)) : a = b := by
  obtain ⟨y, -, hy⟩ := h
  exact congrArg Sigma.fst (OnePoint.coe_injective hy.symm)

theorem infty_notMem (a : A) (w : List A) :
    ∞ ∉ L.nextCone (a :: w) := by
  rintro ⟨x, -, hx⟩
  exact OnePoint.coe_ne_infty _ hx

theorem branch_root (a : A) (x : L.Pt) : L.branch a x ∈ L.nextCone [a] :=
  (L.branch_mem a x []).2 (L.root.symm ▸ mem_univ x)

local instance {B : Type} [TopologicalSpace B] [CompactSpace B] :
    WeaklyLocallyCompactSpace (Σ _ : A, B) where
  exists_compact_mem_nhds
    | ⟨a, x⟩ =>
      ⟨range (Sigma.mk (β := fun _ : A ↦ B) a), isCompact_range continuous_sigmaMk,
        IsOpenEmbedding.sigmaMk.isOpen_range.mem_nhds (mem_range_self x)⟩

/-- Adjoin a root below `A` copies of the old tree. -/
noncomputable def succ : Level A (n + 1) where
  Pt := OnePoint (Σ _ : A, L.Pt)
  normal := completelyNormalSpace_onePoint
  cone := L.nextCone
  clopen
    | [] => isClopen_univ
    | a :: w =>
      ⟨((L.clopen w).isClosed.isCompact.image (L.branch_open a).continuous).isClosed,
        (L.branch_open a).isOpenMap _ (L.clopen w).isOpen⟩
  root := rfl
  inhabited
    | [], _ => ⟨∞, mem_univ _⟩
    | a :: w, h => (L.inhabited w (Nat.le_of_succ_le_succ h)).image (L.branch a)
  nested
    | [], _ => subset_univ _
    | a :: w, t => image_mono (L.nested w t)
  separates := by
    intro x y h
    induction x using OnePoint.rec with
    | infty =>
      induction y using OnePoint.rec with
      | infty => rfl
      | coe p =>
        obtain ⟨a, y⟩ := p
        exact (L.infty_notMem a [] ((h [a]).2 (L.branch_root a y))).elim
    | coe p =>
      obtain ⟨a, x⟩ := p
      induction y using OnePoint.rec with
      | infty => exact (L.infty_notMem a [] ((h [a]).1 (L.branch_root a x))).elim
      | coe q =>
        obtain ⟨b, y⟩ := q
        have he := L.branch_eq (a := b) (x := y) ((h [a]).1 (L.branch_root a x))
        subst b
        exact congrArg (L.branch a) (L.separates x y fun w ↦
          (L.branch_mem a x w).symm.trans ((h (a :: w)).trans (L.branch_mem a y w)))
  finite := by
    intro x
    induction x using OnePoint.rec with
    | infty =>
      refine (finite_singleton ([] : List A)).subset ?_
      rintro (_ | ⟨a, w⟩) h
      · rfl
      · exact (L.infty_notMem a w h).elim
    | coe p =>
      obtain ⟨a, x⟩ := p
      refine (((L.finite x).image (List.cons a)).insert []).subset ?_
      rintro (_ | ⟨b, w⟩) h
      · exact mem_insert _ _
      · have he : a = b := L.branch_eq (x := x) (w := w) h
        subst b
        exact Or.inr ⟨w, (L.branch_mem a x w).1 h, rfl⟩

/-- The one-node tree. -/
noncomputable def zero (A : Type) : Level A 0 where
  Pt := Unit
  cone w := { _x : Unit | w = [] }
  clopen _ := ⟨isClosed_discrete _, isOpen_discrete _⟩
  root := by ext; simp
  inhabited w h := ⟨(), by change w = []; simpa using h⟩
  nested w t _ h := (List.append_eq_nil_iff.mp h).1
  separates _ _ _ := Subsingleton.elim _ _
  finite _ := finite_singleton []

end Level

/-- A finite-height compact tree with the specified alphabet. -/
noncomputable def level (A : Type) : ∀ n, Level A n
  | 0 => Level.zero A
  | n + 1 => (level A n).succ

/-- The compact level with cones indexed by words. -/
noncomputable def treeLayer (A : Type) (n : ℕ) : Layer (List A) where
  Pt := (level A n).Pt
  cone := (level A n).cone
  clopen := (level A n).clopen
  base := []
  root := (level A n).root
  separates := (level A n).separates

end TopologyByExample.GruenhageKoszmider
