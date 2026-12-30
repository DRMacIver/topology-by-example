/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RudinDiagonal.Projective
public import TopologyByExample.Spaces.RudinDiagonal.Original
public import TopologyByExample.Spaces.RudinDiagonal.Profile
public import TopologyByExample.Spaces.RudinDiagonal.Realcompact
import all TopologyByExample.Spaces.RudinDiagonal.Original
import all TopologyByExample.Spaces.RudinDiagonal.Profile
public import TopologyByExample.Spaces.RudinDiagonal.Realcompact
import all TopologyByExample.Spaces.LeafBundle002

/-!
# Both surfaces fail the projective Menger property

Centres at rational abscissae have no lower dependencies. Removing the
lower fibres there leaves a closed Gδ set mapping onto the irrationals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open RudinManifold RudinManifold.Panel RudinManifold.Req

private theorem no_other {C : I → Panel} (hc : Inherited C) {a : I} (ha : ¬ Irrational a.val)
    {d : D} (h : (flat (run (C a) d)).2 = 0) : d.1 = a := by
  have he : d.1 ∈ supp (C a) := by
    apply Bool.eq_true_of_not_eq_false
    exact fun hu ↦ (level_pos hu d.2).ne h.symm
  by_contra hn
  obtain ⟨b, ⟨r, rfl, _⟩, _⟩ := hc a d.1 he hn
  exact ha (fun h ↦ (tag_spec r).2.1 (Or.inl (Or.inr h)))

/-- The translated surface has a separable metrizable non-Menger image. -/
theorem not_projectively_menger : ¬ ProjectivelyMenger Surface := by
  refine irrational_obstruction continuous_projection (fun x ↦ ⟨point true (x, mid), rfl⟩) ?_
  rintro ⟨_ | _, a, b⟩ h ha
  · exact (b.property.1.ne h.symm).elim
  refine ⟨_, (embedding (some a)).isOpen_range, ⟨(a, b), anchor a b⟩, ?_⟩
  rintro _ ⟨d, rfl⟩ hd
  exact no_other inherited (a := a) ha (d := d) hd

/-- Rudin's original surface has a separable metrizable non-Menger image. -/
theorem Original.not_projectively_menger : ¬ ProjectivelyMenger Space := by
  have := RudinManifold.normal_hausdorff.1
  refine irrational_obstruction continuous_flat (fun x ↦ ⟨incl true (x, mid), rfl⟩) ?_
  rintro ⟨_ | _, a, b⟩ h ha
  · exact (b.property.1.ne h.symm).elim
  refine ⟨_, (embedding_run (some a)).isOpen_range, ⟨(a, b), run_anchor a b⟩, ?_⟩
  rintro _ ⟨d, rfl⟩ hd
  exact no_other Original.inherited (a := a) ha (d := d) hd

end TopologyByExample.RudinDiagonal
