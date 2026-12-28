/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapCochain
import Mathlib.Tactic

/-!
# A primitive from disjoint refinements of the two ternary covers

Shrink the row region inside its open union. Near each point there is a
single row index for all points using that region and a single column
index for all other points. The four edge formulas give a primitive,
including across the two regions.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Set Filter Topology

/-- The row cover. -/
def rows (i : Fin 3) : Set Z := {x | 0 < row x i}

/-- The column cover. -/
def cols (i : Fin 3) : Set Z := {x | 0 < col x i}

/-- The row sets are open. -/
theorem open_rows (i : Fin 3) : IsOpen (rows i) :=
  isOpen_lt continuous_const ((continuous_apply i).comp continuous_row)

/-- The column sets are open. -/
theorem open_cols (i : Fin 3) : IsOpen (cols i) :=
  isOpen_lt continuous_const ((continuous_apply i).comp continuous_col)

/-- A positive row exists at every point. -/
theorem cover_rows (x : Z) : ∃ i, x ∈ rows i := ⟨_, (label_spec x).1.1⟩

/-- A positive column exists at every point. -/
theorem cover_cols (x : Z) : ∃ i, x ∈ cols i := ⟨_, (label_spec x).2.1⟩

private def edge (s : Fin 6) (x y : Vertex) (b c : Bool) (i j : Fin 3) : Bit :=
  match b, c with
  | true, true => box s x.1 i x.2 y.2
  | false, false => box s x.1 y.1 i y.2
  | false, true => box s x.1 j i y.2
  | true, false => box s y.1 i j x.2 + box s x.1 y.1 x.2 y.2

private theorem edge_diff (s : Fin 6) (x y z : Vertex) (b c d : Bool) (i j : Fin 3) :
    edge s y z c d (if c then i else j) (if d then i else j) +
    edge s x z b d (if b then i else j) (if d then i else j) +
    edge s x y b c (if b then i else j) (if c then i else j) = value s x y z := by
  cases b <;> cases c <;> cases d <;> simp only [edge, value, box, Bool.false_eq_true,
    ite_true, ite_false] <;> grind only

private theorem edge_same {x y p : Z} (hx : Fits p x) (hy : Fits p y) {i j : Fin 3}
    (hi : p ∈ rows i) (hj : p ∈ cols j) (b c : Bool) :
    edge (chart x).1 (label x) (label y) b c (if b then i else j) (if c then i else j) =
    edge (chart p).1 (label x) (label y) b c (if b then i else j) (if c then i else j) := by
  have E := @box_eq p (chart x) (chart p) (hx.2 _ (mem_chart x)) (mem_chart p)
  cases b <;> cases c
  · exact E hx.1.1 hy.1.1 hj hy.1.2
  · exact E hx.1.1 hi hj hy.1.2
  · exact congrArg₂ (· + ·) (E hy.1.1 hi hj hx.1.2) (E hx.1.1 hy.1.1 hx.1.2 hy.1.2)
  · exact E hx.1.1 hi hx.1.2 hy.1.2

variable {X : Type} [TopologicalSpace X]

/-- An open disjoint refinement indexed by the original labels, with no
requirement to cover the whole space. -/
def Region (f : X → Z) (u : Fin 3 → Set Z) (O : Set X) : Prop :=
  IsOpen O ∧ ∃ r : X → Fin 3, ∀ p ∈ O, f p ∈ u (r p) ∧ ∀ᶠ x in 𝓝 p, r x = r p

/-- A pair of disjoint refinements covering K forces a primitive near K. -/
theorem exactNear_of_regions [NormalSpace X] {f : X → Z} (hf : Continuous f)
    {K P Q : Set X} (hK : IsClosed K) (hp : Region f rows P) (hq : Region f cols Q)
    (h : K ⊆ P ∪ Q) : ExactNear (pull f obstruction) K := by
  classical
  obtain ⟨hop, r, hr⟩ := hp
  obtain ⟨hoq, c, hc⟩ := hq
  obtain ⟨V, hv, hV, he⟩ := normal_exists_closure_subset (hK.sdiff hoq) hop
    (show K \ Q ⊆ P from fun _ hx ↦ (h hx.1).resolve_right hx.2)
  let b (x : X) : Bool := decide (x ∈ V)
  let k (x : X) := if b x then r x else c x
  refine ⟨fun x y ↦ edge (chart (f x)).1 (label (f x)) (label (f y)) (b x) (b y)
    (k x) (k y), fun p hpk ↦ ?_⟩
  have hrow : ∃ i, f p ∈ rows i ∧ ∀ᶠ x in 𝓝 p, x ∈ V → r x = i := by
    by_cases hm : p ∈ P
    · exact ⟨r p, (hr p hm).1, (hr p hm).2.mono fun _ e _ ↦ e⟩
    obtain ⟨i, hi⟩ := cover_rows (f p)
    have ht := isClosed_closure.isOpen_compl.mem_nhds (show p ∉ closure V from mt (@he p) hm)
    exact ⟨i, hi, Eventually.mono ht fun _ hx hxv ↦ (hx (subset_closure hxv)).elim⟩
  have hcol : ∃ j, f p ∈ cols j ∧ ∀ᶠ x in 𝓝 p, x ∉ V → c x = j := by
    by_cases hm : p ∈ Q
    · exact ⟨c p, (hc p hm).1, (hc p hm).2.mono fun _ e _ ↦ e⟩
    obtain ⟨j, hj⟩ := cover_cols (f p)
    exact ⟨j, hj, Eventually.mono (hv.mem_nhds (hV ⟨hpk, hm⟩)) fun _ hx hn ↦ (hn hx).elim⟩
  obtain ⟨i, hi, hi'⟩ := hrow
  obtain ⟨j, hj, hj'⟩ := hcol
  have hk : ∀ᶠ x in 𝓝 p, k x = if b x then i else j := by
    filter_upwards [hi', hj'] with x hx hy
    by_cases hm : x ∈ V
    · simp [k, b, hm, hx hm]
    · simp [k, b, hm, hy hm]
  have hn := (hf.continuousAt (x := p)).eventually (near_fits (f p))
  filter_upwards [hk.smallSets, hn.smallSets] with U hu hw
  intro x hx y hy z hz
  dsimp only
  rw [hu x hx, hu y hy, hu z hz, edge_same (hw y hy) (hw z hz) hi hj,
    edge_same (hw x hx) (hw z hz) hi hj, edge_same (hw x hx) (hw y hy) hi hj, edge_diff]
  exact (obstruction_eq (hw x hx) (hw y hy) (hw z hz) (mem_chart (f p))).symm

/-- An arbitrary disjoint open refinement defines its labeled region. -/
theorem region_sUnion {u : Fin 3 → Set Z} {f : X → Z} {W : Set (Set X)}
    (hw : ∀ V ∈ W, IsOpen V ∧ ∃ i, V ⊆ f ⁻¹' u i) (hd : W.PairwiseDisjoint id) :
    Region f u (⋃₀ W) := by
  classical
  choose! r hr using fun V h ↦ (hw V h).2
  let g (x : X) := if hx : x ∈ ⋃₀ W then r (mem_sUnion.mp hx).choose else 0
  have he : ∀ V ∈ W, ∀ x ∈ V, g x = r V := by
    intro V hv x hx
    have h : x ∈ ⋃₀ W := mem_sUnion_of_mem hx hv
    unfold g
    rw [dite_eq_left h]
    have hm := (mem_sUnion.mp h).choose_spec
    exact congrArg r (by_contra fun e ↦ disjoint_left.mp (hd hm.1 hv e) hm.2 hx)
  refine ⟨isOpen_sUnion fun V hv ↦ (hw V hv).1, g, ?_⟩
  intro p hp
  obtain ⟨V, hv, hm⟩ := mem_sUnion.mp hp
  rw [he V hv p hm]
  exact ⟨hr V hv hm, Eventually.mono ((hw V hv).1.mem_nhds hm) (he V hv)⟩

end TopologyByExample.OpenProblems.Resolved.Gap
