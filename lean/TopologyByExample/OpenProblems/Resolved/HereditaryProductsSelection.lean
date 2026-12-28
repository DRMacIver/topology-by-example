/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.HereditaryProductsGrid
import TopologyByExample.Theorems.CoveringDimCountableSum
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Tactic

/-!
# Two selections in a closed family of cubes

We use three grids with pairwise disjoint sets of levels to implement the
selection in van Mill and Pol, *An example concerning the Menger-Urysohn formula*.
The first set is weakly one-dimensional and the second splits into countably
many closed subspaces with the same upper bound.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.UnionProduct

variable {D E F : Set ℝ}

private theorem three {i j k : Fin 3} (h : i ≠ j) (h' : i ≠ k) (h'' : j ≠ k) (n : Fin 3) :
    n = i ∨ n = j ∨ n = k := by omega

private theorem coords {p : Point} (hd : p ∈ grid D) (he : p ∈ grid E) (hf : p ∈ grid F)
    (hde : Disjoint D E) (hdf : Disjoint D F) (hef : Disjoint E F) (n : Fin 3) :
    (p.2 n : ℝ) ∈ D ∪ E ∪ F := by
  obtain ⟨i, hi⟩ := hd
  obtain ⟨j, hj⟩ := he
  obtain ⟨k, hk⟩ := hf
  rcases three (i := i) (j := j) (k := k) (fun h ↦ disjoint_left.1 hde (h ▸ hi) hj)
    (fun h ↦ disjoint_left.1 hdf (h ▸ hi) hk)
    (fun h ↦ disjoint_left.1 hef (h ▸ hj) hk) n with rfl | rfl | rfl
  · exact Or.inl (Or.inl hi)
  · exact Or.inl (Or.inr hj)
  · exact Or.inr hk

/-- A single plane in the second grid. -/
def plane (p : Fin 3 × E) : Set Point := {z | (z.2 p.1 : ℝ) = p.2.val}

private theorem closed_plane (p : Fin 3 × E) : IsClosed (plane p) :=
  isClosed_eq (continuous_subtypeVal.comp ((continuous_apply p.1).comp continuous_snd))
    continuous_const

private theorem plane_grid {z : Point} {p : Fin 3 × E} (hp : z ∈ plane p) : z ∈ grid E := by
  refine ⟨p.1, ?_⟩
  rw [show (z.2 p.1 : ℝ) = p.2.val from hp]
  exact p.2.property

private theorem unique_plane {z : Point} {p q : Fin 3 × E} (hp : z ∈ plane p) (hq : z ∈ plane q)
    (hd : z ∈ grid D) (hf : z ∈ grid F)
    (hde : Disjoint D E) (hdf : Disjoint D F) (hef : Disjoint E F) : p = q := by
  obtain ⟨i, hi⟩ := hd
  obtain ⟨j, hj⟩ := hf
  have he (a : Fin 3 × E) (ha : z ∈ plane a) : (z.2 a.1 : ℝ) ∈ E := by
    rw [show (z.2 a.1 : ℝ) = a.2.val from ha]
    exact a.2.property
  have hij : i ≠ j := fun h ↦ disjoint_left.1 hdf (h ▸ hi) hj
  have h1 : p.1 = q.1 := by
    rcases three hij (k := q.1) (fun h ↦ disjoint_left.1 hde (h ▸ hi) (he q hq))
      (fun h ↦ disjoint_left.1 hef (he q hq) (h ▸ hj)) p.1 with h | h | h
    · exact (disjoint_left.1 hde hi (h ▸ he p hp)).elim
    · exact (disjoint_left.1 hef (h ▸ he p hp) hj).elim
    · exact h
  refine Prod.ext h1 (Subtype.ext ?_)
  rw [← show (z.2 p.1 : ℝ) = p.2.val from hp, h1]
  exact hq

variable {S : Set Point}

/-- First part of the selection. -/
def leftPart (S : Set Point) (D : Set ℝ) : Set Point :=
  {z ∈ S | z ∉ grid D ∨ nice S z}

/-- Second part of the selection. -/
def rightPart (S : Set Point) (D E F : Set ℝ) : Set Point :=
  {z ∈ S | z ∈ grid D ∧ ∃ p : Fin 3 × E, z ∈ plane p ∧
    (z ∉ grid F ∨ nice (S ∩ plane p) z)}

/-- Each nonempty fibre has a point in at least one of the two selections. -/
theorem hits (hs : IsClosed S) (hd : D.Countable) (he : E.Countable) (hf : F.Countable)
    (he' : Dense E) (hde : Disjoint D E) (hdf : Disjoint D F) (hef : Disjoint E F)
    {z : Point} (hz : z ∈ S) :
    ∃ w ∈ leftPart S D ∪ rightPart S D E F, w.1 = z.1 := by
  by_contra! hn
  have hd' (w : Point) (hw : w ∈ S) (hwz : w.1 = z.1) : w ∈ grid D := by
    by_contra h
    exact hn w (Or.inl ⟨hw, Or.inl h⟩) hwz
  obtain ⟨w, hw, hwz, i, hi⟩ : ∃ w ∈ S, w.1 = z.1 ∧ w ∈ grid E := by
    by_contra! h
    exact hn z (Or.inl ⟨hz, Or.inr (nice_of_missing hs he' h)⟩) rfl
  let p : Fin 3 × E := (i, ⟨_, hi⟩)
  have hwp : w ∈ plane p := rfl
  have hc := ((hd.union he).union hf).dense_compl ℝ
  refine hn w (Or.inr ⟨hw, hd' w hw hwz, p, hwp, Or.inr
    (nice_of_missing (hs.inter (closed_plane p)) hc ?_)⟩) hwz
  rintro a ⟨ha, hap⟩ haw ⟨j, hj⟩
  have haz := haw.trans hwz
  have haf : a ∈ grid F := by
    by_contra h
    exact hn a (Or.inr ⟨ha, hd' a ha haz, p, hap, Or.inl h⟩) haz
  exact hj (coords (hd' a ha haz) (plane_grid hap) haf hde hdf hef j)

/-- The dimension bound for the product holds on any subspaces of the two selections. -/
theorem selection_product (hd : Dense D) (he : E.Countable) (he' : Dense E) (hf : Dense F)
    (hde : Disjoint D E) (hdf : Disjoint D F) (hef : Disjoint E F)
    {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [MetrizableSpace X]
    [MetrizableSpace Y] [SecondCountableTopology X] [SecondCountableTopology Y]
    {f : X → Point} {g : Y → Point} (hx : IsInducing f) (hy : IsInducing g)
    (hl : ∀ x, f x ∈ leftPart S D) (hr : ∀ y, g y ∈ rightPart S D E F) :
    TopologyByExample.CoveringDimLe (X × Y) 1 := by
  have wx := weak_of_grid hd hx (fun x ↦ (hl x).1) fun x h ↦ (hl x).2.resolve_left (not_not.2 h)
  have : Countable E := he.to_subtype
  have : Nonempty E := he'.nonempty.to_subtype
  obtain ⟨p, hp⟩ := exists_surjective_nat (Fin 3 × E)
  let T (n : ℕ) := g ⁻¹' plane (p n)
  refine PolishSpaces.coveringDimLe_of_iUnion_isClosed (fun n ↦ univ ×ˢ T n)
    (fun n ↦ isClosed_univ.prod ((closed_plane _).preimage hy.continuous))
    (eq_univ_of_forall fun z ↦ ?_) (fun n ↦ ?_)
  · obtain ⟨q, hq, -⟩ := (hr z.2).2.2
    obtain ⟨i, hi⟩ := hp q
    exact mem_iUnion.2 ⟨i, trivial, by change g z.2 ∈ plane (p i); rwa [hi]⟩
  · have wy : Weak (T n) := by
      refine weak_of_grid (K := S ∩ plane (p n)) hf (hy.comp IsInducing.subtypeVal)
        (fun y ↦ ⟨(hr y.val).1, y.property⟩) (fun y h ↦ ?_)
      obtain ⟨q, hq, hq'⟩ := (hr y.val).2.2
      have heq : q = p n :=
        unique_plane hq y.property (hr y.val).2.1 h hde hdf hef
      rw [heq] at hq'
      exact hq'.resolve_left (not_not.2 h)
    let e := (Homeomorph.Set.prod (univ : Set X) (T n)).trans
      ((Homeomorph.Set.univ X).prodCongr (Homeomorph.refl _))
    exact Homeomorph.coveringDimLe_of_homeomorph e.symm (weak_product wx wy)

end TopologyByExample.OpenProblems.Resolved.UnionProduct
