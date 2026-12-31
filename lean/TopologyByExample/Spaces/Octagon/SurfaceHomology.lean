/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.CuffHomology

/-!
# Cycles on the doubled pair of pants

The degree-two generator has boundary the sum of the three oriented
cuffs. In degree one two graph circuits and two paths crossing the
annuli and returning along the third annulus generate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Bridge

theorem Bridge.delta_injective {X Y A : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace A] (f : C(A, X)) (g : C(A, Y)) (n : ℕ)
    [Subsingleton (H X (n + 1))] [Subsingleton (H Y (n + 1))] :
    Injective (delta f g n) := by
  rw [injective_iff_map_eq_zero]
  intro z hz
  obtain ⟨x, y, rfl⟩ := (exact_middle _ _ _ z).mp hz
  rw [Subsingleton.elim x 0, Subsingleton.elim y 0, map_zero, map_zero, add_zero]

namespace Surface

open Parallel Cuffs

attribute [local instance] circle_path

theorem vanish (n : ℕ) : Subsingleton (H Surface (n + 3)) := by
  have := Parallel.vanish (Fin 3) (n + 1)
  have := Cuffs.vanish n
  exact (delta_injective attach attach (n + 2)).subsingleton

theorem exists_orientation :
    ∃ z, delta attach attach 1 z = triple epsilon 1 1 1 := by
  rw [exact_source, attach_triple_one, alpha_relation]
  exact ⟨⟨rfl, rfl⟩, rfl, rfl⟩

/-- The orientation determined by the three oriented cuffs. -/
def orientation : H Surface 2 := Classical.choose exists_orientation

theorem delta_orientation : delta attach attach 1 orientation = triple epsilon 1 1 1 :=
  Classical.choose_spec exists_orientation

theorem delta_multiple (m : ℤ) :
    delta attach attach 1 (m • orientation) = triple epsilon m m m := by
  rw [map_zsmul, delta_orientation]
  simp only [triple, zsmul_add, one_zsmul]

theorem orientation_generator : Generator orientation := by
  have := Parallel.vanish (Fin 3) 0
  constructor
  · intro m n h
    have he := congrArg (delta attach attach 1) h
    rw [delta_multiple, delta_multiple, triple_eq, triple_eq] at he
    exact epsilon_generator.1 (congrArg Prod.fst ((threeH (fun _ ↦ Turn) 1).injective he))
  intro z
  obtain ⟨a, b, c, he⟩ := triple_span epsilon_generator (delta attach attach 1 z)
  have hz := (delta_zero attach attach 1 z).1
  rw [← he, attach_triple_one, alpha_relation] at hz
  obtain ⟨hab, hbc⟩ := hz
  subst c b
  exact ⟨a, delta_injective _ _ _ ((delta_multiple a).trans he)⟩

/-- Cross annulus i on the seam between the two graph vertices labelled zero. -/
def crossPath (i : Fin 3) : Path (left (left ()) : Surface) (right (left ())) where
  toFun t := line attach attach t ⟨i, 0⟩
  continuous_toFun := (tube _ _).continuous.comp (continuous_id.prodMk continuous_const)
  source' := by rw [line_zero]; exact congrArg left (gamma_zero i)
  target' := by rw [line_one]; exact congrArg right (gamma_zero i)

/-- A cycle in the first graph. -/
def belt (i : Fin 3) : H Surface 1 := hmap (first attach attach) 1 (alpha i)

/-- Cross one annulus and return along the last. -/
def beta (i : Fin 3) : H Surface 1 := difference (crossPath i) (crossPath 2)

theorem delta_beta (i : Fin 3) :
    delta attach attach 0 (beta i) =
      onCuff i (pointClass Turn) - onCuff 2 (pointClass Turn) := by
  let k : C(Labels Bool, Cuffs) := collect fun b ↦ .const _ ⟨if b then 2 else i, 0⟩
  let l : C(Unit, Theta) := .const _ (left ())
  have hl (p : Labels Bool) : l (pole Bool p) = attach (k p) := (gamma_zero _).symm
  let m := Bridge.map l l k hl hl
  have he : m = pair (crossPath i) (crossPath 2) := by
    apply pair_eq <;> intro t <;> unfold m <;> rw [edge_apply, map_line] <;> rfl
  have hb (b : Bool) : hmap k 0 (tag b) =
      onCuff (if b then 2 else i) (pointClass Turn) := by
    rw [tag, ← hmap_comp, onCuff,
      ← point_map (ContinuousMap.const Unit (0 : Turn)), ← hmap_comp]
    rfl
  have hd : hmap k 0 (count Bool generator) = delta attach attach 0 (hmap m 1 generator) :=
    delta_map l l k hl hl 0 generator
  rw [he, count_generator, map_sub, hb, hb] at hd
  exact hd.symm

theorem beta_span (z : H Surface 1) :
    ∃ a b : ℤ, delta attach attach 0 (a • beta 0 + b • beta 1) = delta attach attach 0 z := by
  obtain ⟨a, b, c, he⟩ := triple_span (point_generator Turn) (delta attach attach 0 z)
  have hz := (delta_zero attach attach 0 z).1
  rw [← he, attach_triple_zero] at hz
  have hc := (point_generator Theta).cancel hz
  refine ⟨a, b, ?_⟩
  rw [map_add, map_zsmul, map_zsmul, delta_beta, delta_beta, ← he, triple,
    show c = -a - b by omega, sub_zsmul, neg_zsmul, zsmul_sub, zsmul_sub]
  abel

theorem belt_span (z : H Surface 1) (hz : delta attach attach 0 z = 0) :
    ∃ a b : ℤ, a • belt 0 + b • belt 1 = z := by
  obtain ⟨x, y, rfl⟩ := (exact_middle _ _ _ _).mp hz
  obtain ⟨t, rfl⟩ := attach_surjective y
  obtain ⟨a, b, he⟩ := alpha_span (x + hmap attach 1 t)
  refine ⟨a, b, ?_⟩
  rw [← commute, ← map_add, ← he, map_add, map_zsmul, map_zsmul]
  rfl

theorem span (z : H Surface 1) :
    ∃ a b c d : ℤ, (a • belt 0 + b • belt 1) + (c • beta 0 + d • beta 1) = z := by
  obtain ⟨c, d, he⟩ := beta_span z
  obtain ⟨a, b, h⟩ := belt_span (z - (c • beta 0 + d • beta 1)) (by rw [map_sub, he, sub_self])
  exact ⟨a, b, c, d, by rw [h, sub_add_cancel]⟩

end Surface

end TopologyByExample.CWOctagon
