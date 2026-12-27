/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Relative
public import Mathlib.AlgebraicTopology.SimplicialSet.Skeleton

/-!
# The filtration over base skeleta

The p-th filtration consists of the cochains vanishing over every
simplex built from one of dimension less than p. It is a decreasing,
degreewise finite filtration by subcomplexes of cochains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B X Y : SSet.{0}} {p q n m : ℕ} {f : X ⟶ B} {a b : Co X}

theorem skeleton_iff (x : B _⦋n⦌) :
    x ∈ (B.skeleton p).obj _ ↔
      ∃ (m : ℕ) (_ : m < p) (g : ⦋n⦌ ⟶ ⦋m⦌) (y : B _⦋m⦌), x = B.map g.op y := by
  constructor
  · intro h
    change x ∈ (⨆ (i : Fin p) (z : B.nonDegenerate i), SSet.Subcomplex.ofSimplex z.val).obj _ at h
    simp only [Subfunctor.iSup_obj,
      Set.iUnion_coe_set, Set.mem_iUnion, exists_prop] at h
    obtain ⟨⟨k, hk⟩, y, _, ⟨g⟩, rfl⟩ := h
    exact ⟨k, hk, g, y, rfl⟩
  · rintro ⟨k, hk, g, y, rfl⟩
    exact (B.skeleton p).map _ (B.mem_skeleton y hk)

theorem skeletal_degenerate (x : B _⦋n⦌) :
    x ∈ (B.skeleton n).obj _ ↔ x ∈ B.degenerate n := by
  rw [skeleton_iff]
  constructor
  · rintro ⟨m, hm, f, y, e⟩
    exact ⟨m, hm, f, y, e.symm⟩
  · rintro ⟨m, hm, f, y, e⟩
    exact ⟨m, hm, f, y, e.symm⟩

/-- Vanishing over the base skeleta in dimensions less than p. -/
def W (f : X ⟶ B) (p : ℕ) (a : Co X) : Prop :=
  Rel ((B.skeleton p).preimage f) a

namespace W

theorem of_rel (h : Rel ((B.skeleton p).preimage f) a) : W f p a := h

theorem rel (h : W f p a) : Rel ((B.skeleton p).preimage f) a := h

theorem mk (h : ∀ ⦃n⦄ (x : X _⦋n⦌), f.app _ x ∈ (B.skeleton p).obj _ →
    a (.mk x) = 0) : W f p a :=
  rel_iff.mpr fun x ↦ h x.simplex

theorem eval (h : W f p a) (x : X _⦋n⦌) (hx : f.app _ x ∈ (B.skeleton p).obj _) :
    a (.mk x) = 0 := h.rel.eval x hx

theorem factor (h : W f p a) (x : X _⦋n⦌) (hm : m < p) (g : ⦋n⦌ ⟶ ⦋m⦌) (y : B _⦋m⦌)
    (hy : f.app _ x = B.map g.op y) : a (.mk x) = 0 :=
  h.eval x ((skeleton_iff _).mpr ⟨m, hm, g, y, hy⟩)

theorem base (f : X ⟶ B) (a : Co X) : W f 0 a := by
  apply mk
  intro n x hx
  rw [SSet.skeleton_zero] at hx
  exact False.elim hx

theorem zero (f : X ⟶ B) (p : ℕ) : W f p 0 := Rel.zero _

theorem mono (h : W f p a) (hqp : q ≤ p) : W f q a :=
  h.rel.mono (SSet.Subcomplex.preimage_monotone f (B.skeleton.monotone hqp))

theorem add (h : W f p a) (h' : W f p b) : W f p (a + b) := h.rel.add h'.rel

theorem smul (h : W f p a) (r : F) : W f p (r • a) := h.rel.smul r

theorem on_d (h : W f p a) : W f p (d a) := h.rel.on_d

theorem on_part (h : W f p a) (n : ℕ) : W f p (part n a) := h.rel.on_part n

theorem on_normCo (h : W f p a) : W f p (normCo a) := h.rel.on_normCo

theorem on_pull (h : W f p a) (g : Y ⟶ X) : W (g ≫ f) p (pull g a) := h.rel.on_pull g

theorem high_zero (h : W f p a) (ha : Pure n a) (hn : n < p) : a = 0 := by
  funext t
  by_cases ht : t.dim = n
  · exact h.eval t.simplex (B.mem_skeleton _ (by omega))
  · exact ha _ ht

theorem normal (h : W f p a) (ha : Pure p a) : Nrm a := by
  intro x hx
  by_cases he : x.dim = p
  · subst p
    exact h.eval x.simplex ((skeletal_degenerate _).mpr (SSet.degenerate_app_apply hx f))
  · exact ha x he

theorem sum {ι : Type*} {s : Finset ι} {t : ι → Co X}
    (h : ∀ i ∈ s, W f p (t i)) : W f p (∑ i ∈ s, t i) := by
  unfold W Rel
  rw [map_sum]
  exact Finset.sum_eq_zero fun i hi ↦ (h i hi).rel.restrict

end W

theorem weight_id (ha : Pure p a) (hn : Nrm a) : W (𝟙 X) p a := by
  apply W.mk
  intro n x hx
  by_cases he : n = p
  · subst p
    exact hn _ ((skeletal_degenerate _).mp hx)
  · exact ha _ he

theorem weight_pull {c : Co B} (f : X ⟶ B) (hc : Pure p c) (hn : Nrm c) :
    W f p (pull f c) := (weight_id hc hn).on_pull f

end TopologyByExample.CellLike
