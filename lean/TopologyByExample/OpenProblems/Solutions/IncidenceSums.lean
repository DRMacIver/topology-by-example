/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Theorems.CompactComponentSumRealisation
import TopologyByExample.Theorems.UncountableIncidenceRealisation

/-!
# Separating the open orbits of incidence spaces

Take the noncompact uncountable uniquely homogeneous incidence products as first
summands and add one or two isolated points, or countably many compact incidence
spaces, to separate the open orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.IncidenceSums

open HomeoGroups HomeomorphismProfiles Spaces.Incidence

private theorem baseW (M : Model) (cdh : Prop) {ab : Prop}
    (ha : AbelianHomeomorphismGroup (M.W (Fin 0)) ↔ ab)
    (ht : TorsionHomeomorphismGroup (M.W (Fin 0))) :
    NoncompactUniquelyHomogeneousProfile ab False cdh := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, _, r, d⟩ := M.uncountableProductProfile_W cdh
  exact ⟨Z, z, h, c.not.mpr (M.noncompactW (Fin 0)), nt, t₁, u, a.trans ha, t.mpr ht,
    iff_false_intro (r (fun _ hk ↦ M.compactW (Fin 0) hk) (M.notCogW (Fin 0))), d⟩

private theorem baseY (M : Model) (cdh : Prop) {ab : Prop}
    (ha : AbelianHomeomorphismGroup M.Y ↔ ab) (ht : TorsionHomeomorphismGroup M.Y) :
    NoncompactUniquelyHomogeneousProfile ab True cdh := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := M.uncountableProductProfile_Y cdh
  exact ⟨Z, z, h, c.not.mpr M.noncompactY, nt, t₁, u, a.trans ha, t.mpr ht,
    iff_true_intro (k M.discreteY), d⟩

private theorem base6184 : NoncompactUniquelyHomogeneousProfile False False False :=
  baseW periodic False (iff_false_intro ((periodic.actionW (Fin 0)).noncomm periodic_noncomm))
    ((periodic.actionW (Fin 0)).periodic periodic_order)

/-- TBE-OP-6579. Add two isolated points to the witness for 6184. -/
theorem op6579 : HomeomorphismProfile00001000001100001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_bool base6184
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mp, nh,
    f.mpr trivial, o', h.mp, s, d.mp⟩

/-- TBE-OP-6587. Add one isolated point to the witness for 6184. -/
theorem op6587 : HomeomorphismProfile00001000001110001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_unit base6184
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mp, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mp⟩

private theorem base6188 : NoncompactUniquelyHomogeneousProfile False False True :=
  baseW periodic True (iff_false_intro ((periodic.actionW (Fin 0)).noncomm periodic_noncomm))
    ((periodic.actionW (Fin 0)).periodic periodic_order)

/-- TBE-OP-6581. Add two isolated points to the witness for 6188. -/
theorem op6581 : HomeomorphismProfile00001000001100101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_bool base6188
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mp, nh,
    f.mpr trivial, o', h.mp, s, d.mpr trivial⟩

/-- TBE-OP-6589. Add one isolated point to the witness for 6188. -/
theorem op6589 : HomeomorphismProfile00001000001110101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_unit base6188
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mp, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mpr trivial⟩

private theorem base6192 : NoncompactUniquelyHomogeneousProfile False True False :=
  baseY periodic False (iff_false_intro ((Model.coreAction periodic).noncomm periodic_noncomm))
    ((Model.coreAction periodic).periodic periodic_order)

/-- TBE-OP-6607. Add two isolated points to the witness for 6192. -/
theorem op6607 : HomeomorphismProfile00001100001100001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_bool base6192
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mp, s, d.mp⟩

/-- TBE-OP-6615. Add one isolated point to the witness for 6192. -/
theorem op6615 : HomeomorphismProfile00001100001110001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_unit base6192
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mp⟩

private theorem base6197 : NoncompactUniquelyHomogeneousProfile False True True :=
  baseY periodic True (iff_false_intro ((Model.coreAction periodic).noncomm periodic_noncomm))
    ((Model.coreAction periodic).periodic periodic_order)

/-- TBE-OP-6609. Add two isolated points to the witness for 6197. -/
theorem op6609 : HomeomorphismProfile00001100001100101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_bool base6197
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mp, s, d.mpr trivial⟩

/-- TBE-OP-6617. Add one isolated point to the witness for 6197. -/
theorem op6617 : HomeomorphismProfile00001100001110101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_unit base6197
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mp, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mpr trivial⟩

private theorem base6221 : NoncompactUniquelyHomogeneousProfile True False False :=
  baseW boolean False (iff_true_intro ((boolean.actionW (Fin 0)).comm01 (mul_comm (G := V 2))))
    ((boolean.actionW (Fin 0)).periodic boolean_torsion)

/-- TBE-OP-6631. Add two isolated points to the witness for 6221. -/
theorem op6631 : HomeomorphismProfile00011000001100001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_bool base6221
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mpr trivial, o', h.mp, s, d.mp⟩

/-- TBE-OP-6635. Add one isolated point to the witness for 6221. -/
theorem op6635 : HomeomorphismProfile00011000001110001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_unit base6221
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mp⟩

/-- TBE-OP-6623. Add countably many compact components to the witness for 6221. -/
theorem op6623 : HomeomorphismProfile00011000000100001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    (compactComponentSumProfile_spectrum base6221).1
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mp, o', h.mp, s, d.mp⟩

/-- TBE-OP-6627. Add compact components and a fixed point to the witness for 6221. -/
theorem op6627 : HomeomorphismProfile00011000000110001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    (compactComponentSumProfile_spectrum base6221).2
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mp, o', h.mpr trivial, s, d.mp⟩

private theorem base6224 : NoncompactUniquelyHomogeneousProfile True False True :=
  baseW boolean True (iff_true_intro ((boolean.actionW (Fin 0)).comm01 (mul_comm (G := V 2))))
    ((boolean.actionW (Fin 0)).periodic boolean_torsion)

/-- TBE-OP-6633. Add two isolated points to the witness for 6224. -/
theorem op6633 : HomeomorphismProfile00011000001100101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_bool base6224
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mpr trivial, o', h.mp, s, d.mpr trivial⟩

/-- TBE-OP-6637. Add one isolated point to the witness for 6224. -/
theorem op6637 : HomeomorphismProfile00011000001110101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_unit base6224
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mpr trivial⟩

/-- TBE-OP-6625. Add countably many compact components to the witness for 6224. -/
theorem op6625 : HomeomorphismProfile00011000000100101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    (compactComponentSumProfile_spectrum base6224).1
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mp, o', h.mp, s, d.mpr trivial⟩

/-- TBE-OP-6629. Add compact components and a fixed point to the witness for 6224. -/
theorem op6629 : HomeomorphismProfile00011000000110101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    (compactComponentSumProfile_spectrum base6224).2
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mp, nh,
    f.mp, o', h.mpr trivial, s, d.mpr trivial⟩

private theorem base6236 : NoncompactUniquelyHomogeneousProfile True True False :=
  baseY boolean False (iff_true_intro ((Model.coreAction boolean).comm01 (mul_comm (G := V 2))))
    ((Model.coreAction boolean).periodic boolean_torsion)

/-- TBE-OP-6643. Add two isolated points to the witness for 6236. -/
theorem op6643 : HomeomorphismProfile00011100001100001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_bool base6236
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mp, s, d.mp⟩

/-- TBE-OP-6647. Add one isolated point to the witness for 6236. -/
theorem op6647 : HomeomorphismProfile00011100001110001000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_unit base6236
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mp⟩

private theorem base6240 : NoncompactUniquelyHomogeneousProfile True True True :=
  baseY boolean True (iff_true_intro ((Model.coreAction boolean).comm01 (mul_comm (G := V 2))))
    ((Model.coreAction boolean).periodic boolean_torsion)

/-- TBE-OP-6645. Add two isolated points to the witness for 6240. -/
theorem op6645 : HomeomorphismProfile00011100001100101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_bool base6240
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mp, s, d.mpr trivial⟩

/-- TBE-OP-6649. Add one isolated point to the witness for 6240. -/
theorem op6649 : HomeomorphismProfile00011100001110101000000 := by
  obtain ⟨X, tx, t₁, nt, nc, nm, u, a, t, c, nh, f, o', h, s, d⟩ :=
    compactComponentSumProfile_unit base6240
  exact ⟨X, tx, t₁, nt, nc, nm, u, a.mpr trivial, t, c.mpr trivial, nh,
    f.mpr trivial, o', h.mpr trivial, s, d.mpr trivial⟩

end TopologyByExample.OpenProblems.Solutions.IncidenceSums
