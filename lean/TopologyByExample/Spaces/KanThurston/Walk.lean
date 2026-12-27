/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Holonomy

/-!
# Walking along comparable pairs

Every transport in the fundamental groupoid of an ordered set can be
read on a finite zigzag. A path in a principal open set needs only
two steps via its least element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston.Flat

open FinitePoset CategoryTheory Set Topology

variable {X G : Type} [PartialOrder X] [Group G] (L : Flat X G)

/-- Walk from a given vertex by comparable steps or their inverses,
recording the cumulative label. -/
inductive Walk (x : X) : X → G → Prop where
  | refl : Walk x x 1
  | up {y z : X} {g : G} (p : Walk x y g) (h : y ≤ z) : Walk x z (L.step h * g)
  | down {y z : X} {g : G} (p : Walk x y g) (h : z ≤ y) : Walk x z ((L.step h)⁻¹ * g)

variable {L}

/-- Follow one walk by another. -/
theorem Walk.trans {x y z : X} {a b : G} (p : L.Walk x y a) (q : L.Walk y z b) :
    L.Walk x z (b * a) := by
  induction q with
  | refl => rwa [one_mul]
  | up _ h ih => rw [mul_assoc]; exact ih.up h
  | down _ h ih => rw [mul_assoc]; exact ih.down h

variable [TopologicalSpace X] [Topology.IsUpperSet X]

/-- Transport on every path is given by a walk. -/
theorem walk_hol (L : Flat X G) {x y : FundamentalGroupoid X} (p : x ⟶ y) :
    L.Walk x.as y.as (L.hol.map p) := by
  let P {a b : FundamentalGroupoid X} (e : a ⟶ b) := L.Walk a.as b.as (L.hol.map e)
  refine fundamentalGroupoid_openCover_induction (fun i : X ↦ Ici i) EdgePath.isOpen_Ici'
    EdgePath.iUnion_Ici (@P) ?_ ?_ ?_ p
  · intro a
    unfold P
    rw [L.hol.map_id]
    exact .refl
  · intro a b c f g hf hg
    unfold P
    rw [L.hol.map_comp, SingleObj.comp_as_mul]
    exact Walk.trans hf hg
  · intro i a b γ hγ
    have ha : i ≤ a := hγ γ.source_mem_range
    have hb : i ≤ b := hγ γ.target_mem_range
    unfold P
    rw [L.hol_path γ hγ ha hb]
    have hd : L.Walk a i ((L.step ha)⁻¹) := by
      simpa using (Walk.refl (L := L) (x := a)).down ha
    exact hd.up hb

end TopologyByExample.KanThurston.Flat
