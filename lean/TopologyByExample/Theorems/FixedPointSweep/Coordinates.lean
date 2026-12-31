/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.IncidenceUnique
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Continuous paired coordinates on the cube

Interpolation identifies the incidence relation with the entire
cube. The inverse varies continuously with the interpolation
parameter because the incidence relation is compact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

/-- Interpolation parameters strictly between the endpoints. -/
abbrev Weight := Ioo (0 : ℝ) 1

/-- The complementary weight. -/
def flipWeight (t : Weight) : Weight :=
  ⟨1 - t.val, sub_pos.mpr t.property.2, sub_lt_self _ t.property.1⟩

@[simp] theorem flipWeight_val (t : Weight) : (flipWeight t).val = 1 - t.val := rfl

@[simp] theorem flipWeight_flip (t : Weight) : flipWeight (flipWeight t) = t := by
  ext; simp

/-- The weight at which compression is the identity. -/
def half : Weight := ⟨1 / 2, by norm_num, by norm_num⟩

@[simp] theorem flipWeight_half : flipWeight half = half := by
  ext; norm_num [half]

@[fun_prop] theorem continuous_flipWeight : Continuous flipWeight :=
  (continuous_const.sub continuous_subtypeVal).subtype_mk _

namespace Tiling

variable {m : ℕ} {P : Tiling m} {A B C : Panel m} {x : V m}

/-- Send simultaneous coordinates to their interpolated point. -/
def read (P : Tiling m) (t : Weight) (p : P.incidence) : cube m :=
  ⟨mix t.val p.val.1 p.val.2, mix_in_cube p.property ⟨t.property.1.le, t.property.2.le⟩⟩

@[fun_prop] theorem continuous_read {X : Type*} [TopologicalSpace X] {t : X → Weight}
    {p : X → P.incidence} (ht : Continuous t) (hp : Continuous p) :
    Continuous fun x ↦ P.read (t x) (p x) := by
  unfold read
  fun_prop

theorem bijective_read (P : Tiling m) (t : Weight) : Bijective (P.read t) := by
  constructor
  · intro p q he
    have hx := (P.read t p).property
    obtain ⟨B, hb, hy⟩ := P.cover _ hx
    obtain ⟨e, f⟩ := mix_unique hb t.property p.property q.property hy.1
      (congrArg Subtype.val he)
    exact Subtype.ext (Prod.ext e f)
  · intro y
    obtain ⟨B, hb, hy⟩ := P.cover _ y.property
    obtain ⟨u, v, h, e⟩ := mix_onto hb t.property hy.1
    exact ⟨⟨(u, v), h⟩, Subtype.ext e⟩

/-- The homeomorphism from pairs to points of the cube. -/
def coords (P : Tiling m) (t : Weight) : P.incidence ≃ₜ cube m :=
  haveI := isCompact_iff_compactSpace.mp P.compact_incidence
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective _ (P.bijective_read t))
    (continuous_read continuous_const continuous_id)

@[fun_prop] theorem continuous_coords_symm {X : Type*} [TopologicalSpace X] {t : X → Weight}
    {y : X → cube m} (ht : Continuous t) (hy : Continuous y) :
    Continuous fun x ↦ (P.coords (t x)).symm (y x) := by
  have := isCompact_iff_compactSpace.mp P.compact_incidence
  apply continuous_of_isClosed_graph
  have eq : (fun x ↦ (P.coords (t x)).symm (y x)).graph =
      {p : X × P.incidence | P.read (t p.1) p.2 = y p.1} := by
    ext p
    change (P.coords (t p.1)).symm (y p.1) = p.2 ↔ (P.coords (t p.1)) p.2 = y p.1
    exact (P.coords _).symm_apply_eq.trans eq_comm
  rw [eq]
  exact isClosed_eq (continuous_read (ht.comp continuous_fst) continuous_snd)
    (hy.comp continuous_fst)

end Tiling

end TopologyByExample.FixedPointIndex.Sweep
