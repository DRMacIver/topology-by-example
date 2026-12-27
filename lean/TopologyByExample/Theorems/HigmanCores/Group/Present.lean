/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.Eliminate

/-!
# Closing triangles and evaluation by an arbitrary group

After triangular elimination, four selected triangles give precisely
the four Higman relations. For the converse it suffices to check every
triangle and every prescribed label on its short word numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

namespace Region

variable (r : Region) {G : Type*} [Group G]

/-- The four triangles inducing the cyclic conjugation relations. -/
def closes (i : Fin 4) : Bool :=
  let t := r.closingFaces i
  link r.nodes t.1 t.2.1 && link r.nodes t.2.1 t.2.2 &&
    triple (r.word t.1 t.2.1) (r.word t.2.1 t.2.2) (r.word t.1 t.2.2)
      (i.val + 1) 0 (i.val + 13)

/-- Every label on an edge can be read from four generator images
that necessarily obey the Higman relations. -/
structure Determines : Prop where
  cover : r.covers = true
  eliminate : r.every r.reduction = true
  close : ∀ i, r.closes i = true

/-- The triangle conditions, indexed by their upper edge. -/
def fills (y z : ℕ) : Bool :=
  (r.preds y).all fun x ↦ holds (r.word x y) (r.word y z) (r.word x z)

/-- The required values on the generator edges. -/
def reads (i : Fin 4) : Bool :=
  let e := r.generators i
  link r.nodes e.1 e.2 && Nat.beq (r.word e.1 e.2) (i.val + 1)

/-- The prescribed words give a chart for every solution of the relations. -/
structure Realizes : Prop where
  cover : r.covers = true
  triangles : r.every r.fills = true
  fixed : r.every (fun x y ↦ !r.forced x y || Nat.beq (r.word x y) 0) = true
  gen : ∀ i, r.reads i = true

variable {r} {L : ℕ → ℕ → G}

theorem Chart.eq (h : r.Chart L) (d : r.Determines) {x y : ℕ} (e : link r.nodes x y = true) :
    L x y = evaluate (r.read L) (r.word x y) := h.determined d.cover d.eliminate e

theorem Chart.relations (h : r.Chart L) (d : r.Determines) : Relations (r.read L) := by
  intro i
  have t := d.close i
  simp only [closes, triple, Bool.and_eq_true, Nat.beq_eq] at t
  obtain ⟨⟨hxy, hyz⟩, ⟨e, e'⟩, e''⟩ := t
  have hmul := h.mul hxy hyz
  rw [h.eq d hxy, h.eq d hyz, h.eq d (link_trans hxy hyz), e, e', e''] at hmul
  exact (closing _ _).mp hmul

theorem Chart.eq_of_read (d : r.Determines) {M : ℕ → ℕ → G}
    (h : r.Chart L) (h' : r.Chart M) (he : r.read L = r.read M)
    {x y : ℕ} (e : link r.nodes x y = true) : L x y = M x y := by
  rw [h.eq d e, h'.eq d e, he]

theorem Realizes.chart (d : r.Realizes) {a : Fin 4 → G} (ha : Relations a) :
    r.Chart (fun x y ↦ evaluate a (r.word x y)) where
  mul hxy hyz :=
    holds_sound ha (List.all_eq_true.mp (every_sound d.cover d.triangles hyz) _
      (listed d.cover hxy))
  unit hxy h := by
    have e := every_sound d.cover d.fixed hxy
    rw [h, Bool.not_true, Bool.false_or, Nat.beq_eq] at e
    rw [e, evaluate_one]

theorem Realizes.at_generator (d : r.Realizes) (i : Fin 4) :
    link r.nodes (r.generators i).1 (r.generators i).2 = true ∧
      r.word (r.generators i).1 (r.generators i).2 = i.val + 1 := by
  have h := d.gen i
  simpa only [reads, Bool.and_eq_true, Nat.beq_eq] using h

theorem Realizes.read_evaluation (d : r.Realizes) (a : Fin 4 → G) :
    r.read (fun x y ↦ evaluate a (r.word x y)) = a := by
  funext i
  rw [read, (d.at_generator i).2, evaluate_gen, inv_inv]

end Region

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels
