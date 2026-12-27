/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsRelative
import Mathlib.Tactic

/-!
# Square lifting for flat graph coverings

A covering is flat when triangles lift to triangles. Transport a single
vertex along the linear contraction of the square in uniformly small steps.
Flatness keeps nearby labels adjacent during this transport.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.SquareTower


open Solutions.TbeOp0172

variable {A : Graph}

/-- Flatness of a graph covering. -/
def Flat (C : Cover A) : Prop :=
  ∀ x y z, C.E.adj x y → C.E.adj y z → A.adj (C x) (C z) → C.E.adj x z

/-- The underlying epimorphism of a connected graph covering. -/
def proj (C : Cover A) : GraphEpi C.E A :=
  ⟨C.f, C.onto, C.hom, fun _ _ ↦ C.edge⟩

private theorem contraction {g : Q → A.V} (hg : Fine A g) :
    ∃ (r : ℝ) (N : ℕ) (l : ℕ → Q → A.V), 0 < r ∧ (∀ p, l 0 p = g 0) ∧
      (∀ p, l N p = g p) ∧ ∀ i, i < N → ∀ p q, dist p q < r →
        A.adj (l i p) (l (i+1) q) ∧ A.adj (l (i+1) p) (l (i+1) q) := by
  let F (x : unitInterval × Q) : Q := fun i ↦ x.1 * x.2 i
  have hc : Continuous F := by unfold F; fun_prop
  obtain ⟨δ, hδ, h⟩ := hg
  obtain ⟨r, hr, hu⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hc) δ hδ
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
  let t (i : ℕ) : unitInterval :=
    ⟨(min i (n + 1) : ℕ) / ((n : ℝ) + 1), by
      refine ⟨by positivity, (div_le_one (by positivity)).mpr ?_⟩
      exact_mod_cast min_le_right i (n + 1)⟩
  have ht (i : ℕ) (hi : i < n + 1) : dist (t i) (t (i+1)) < r := by
    rw [Subtype.dist_eq, Real.dist_eq]
    simp only [t, min_eq_left hi.le, min_eq_left (Nat.succ_le_of_lt hi),
      Nat.cast_succ]
    rw [← sub_div, show (i : ℝ) - (↑i + 1) = -1 by ring, neg_div, abs_neg,
      abs_of_pos (by positivity)]
    exact hn
  refine ⟨r, n + 1, fun i p ↦ g (F (t i, p)), hr, ?_, ?_, ?_⟩
  · intro p
    have h0 : t 0 = 0 := Subtype.ext (by simp [t])
    simp [F, h0, Pi.zero_def]
  · intro p
    have h1 : t (n+1) = 1 := Subtype.ext (by
      simp [t, div_self (show (n : ℝ) + 1 ≠ 0 by positivity)])
    simp [F, h1]
  · intro i hi p q hp
    exact ⟨h _ _ (hu (show dist (t i, p) (t (i+1), q) < r from
      max_lt (ht i hi) hp)), h _ _ (hu (show dist (t (i+1), p) (t (i+1), q) < r from
      max_lt (by simpa using hr) hp))⟩

/-- Every flat covering lifts fine square labelings. -/
theorem Flat.lifts {C : Cover A} (hf : Flat C) : Lifts (proj C) := by
  intro g hg
  obtain ⟨r, N, l, hr, h0, he, hs⟩ := contraction hg
  have step (i : ℕ) (hi : i ≤ N) :
      ∃ v : Q → C.E.V, (∀ p, C (v p) = l i p) ∧
        ∀ p q, dist p q < r → C.E.adj (v p) (v q) := by
    induction i with
    | zero =>
      obtain ⟨x, hx⟩ := C.onto (g 0)
      exact ⟨fun _ ↦ x, fun p ↦ hx.trans (h0 p).symm, fun _ _ _ ↦ C.E.refl _⟩
    | succ i ih =>
      obtain ⟨v, hv, hv'⟩ := ih (Nat.le_of_succ_le hi)
      have near := hs i hi
      choose w hw using fun p ↦ (C.lift (v p) (l (i+1) p) (by
        rw [hv]; exact (near p p (by simpa using hr)).1)).exists
      refine ⟨w, fun p ↦ (hw p).2, fun p q h ↦ ?_⟩
      have cross := hf _ _ _ (hv' p q h) (hw q).1 (by
        rw [hv, (hw q).2]; exact (near p q h).1)
      exact hf _ _ _ (C.E.symm (hw p).1) cross (by
        rw [(hw p).2, (hw q).2]; exact (near p q h).2)
  obtain ⟨v, hv, hv'⟩ := step N le_rfl
  exact ⟨v, ⟨r, hr, hv'⟩, fun p ↦ (hv p).trans (he p)⟩

/-- The two generators of the class of maps and their ordered composites. -/
inductive Shape
  | connected
  | covering
  | comp (outer inner : Shape)

/-- A factorization by relative connected epimorphisms and flat coverings. -/
inductive Has : {X Y : Graph} → GraphEpi X Y → Shape → Prop
  | con {X Y : Graph} (f : CEpi X Y) (h : Relative f) : Has f.toGraphEpi .connected
  | cov {Y : Graph} (C : Cover Y) (h : Flat C) : Has (proj C) .covering
  | comp {X Y Z : Graph} {f : GraphEpi Y Z} {g : GraphEpi X Y} {i j : Shape}
    (hf : Has f i) (hg : Has g j) : Has (f.comp g) (.comp i j)

/-- A map in the generated class. -/
def Good {X Y : Graph} (f : GraphEpi X Y) := ∃ i, Has f i

variable {X Y Z : Graph} {f : GraphEpi Y Z} {g : GraphEpi X Y}

/-- Closure under composition. -/
theorem Good.comp (hf : Good f) (hg : Good g) : Good (f.comp g) :=
  ⟨_, Has.comp hf.choose_spec hg.choose_spec⟩

/-- Connected generators are admissible. -/
theorem Relative.good {p : CEpi X Y} (hp : Relative p) : Good p.toGraphEpi :=
  ⟨_, Has.con p hp⟩

/-- The identity is admissible. -/
theorem good_id (A : Graph) : Good (GraphEpi.id A) := by
  have h : Core (CEpi.id A) := core_section id (fun _ ↦ rfl) (fun _ _ e ↦ e)
  exact h.relative.good

/-- Square lifting is preserved along the entire factorization. -/
theorem Good.lifts (hf : Good f) : Lifts f := by
  obtain ⟨_, h⟩ := hf
  induction h with
  | con _ hp => exact hp.lifts
  | cov _ hp => exact hp.lifts
  | comp _ _ ih ik => exact ih.comp ik

end TopologyByExample.OpenProblems.Resolved.SquareTower
