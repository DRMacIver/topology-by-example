/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Theorems.UncountableIncidenceRealisation

/-!
# Uncountable uniquely homogeneous incidence spaces

Apply the uncountable product realisation to the compact, cofinite block and
ultrafilter block incidence spaces of the models, choosing the separable or the
nonseparable Boolean factor.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.UncountableIncidence

open Set TopologicalSpace HomeoGroups Spaces.Incidence HomeomorphismProfiles

/-- TBE-OP-6176. The separable factor with the compact mixed model. -/
theorem op6176 : HomeomorphismProfile00000110011100001011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := mixed.uncountableProductProfile_X False
  exact ⟨Z, z, h, c.mpr (mixed.compactSpace_X), nt, t₁, u,
    a.not.mpr (mixed.noncomm mixed_noncomm),
    t.not.mpr (mixed.aperiodic mixed_order),
    k (mixed.discrete_homeomorph_X), d.mp⟩

/-- TBE-OP-6180. The nonseparable factor with the compact mixed model. -/
theorem op6180 : HomeomorphismProfile00000110011100101011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := mixed.uncountableProductProfile_X True
  exact ⟨Z, z, h, c.mpr (mixed.compactSpace_X), nt, t₁, u,
    a.not.mpr (mixed.noncomm mixed_noncomm),
    t.not.mpr (mixed.aperiodic mixed_order),
    k (mixed.discrete_homeomorph_X), d.mpr trivial⟩

/-- TBE-OP-6193. The separable factor with the compact periodic model. -/
theorem op6193 : HomeomorphismProfile00001110011100001011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := periodic.uncountableProductProfile_X False
  exact ⟨Z, z, h, c.mpr (periodic.compactSpace_X), nt, t₁, u,
    a.not.mpr (periodic.noncomm periodic_noncomm),
    t.mpr (torsion periodic.sharp periodic_order),
    k (periodic.discrete_homeomorph_X), d.mp⟩

/-- TBE-OP-6198. The nonseparable factor with the compact periodic model. -/
theorem op6198 : HomeomorphismProfile00001110011100101011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := periodic.uncountableProductProfile_X True
  exact ⟨Z, z, h, c.mpr (periodic.compactSpace_X), nt, t₁, u,
    a.not.mpr (periodic.noncomm periodic_noncomm),
    t.mpr (torsion periodic.sharp periodic_order),
    k (periodic.discrete_homeomorph_X), d.mpr trivial⟩

/-- TBE-OP-6207. The separable factor with the compact cyclic model. -/
theorem op6207 : HomeomorphismProfile00010110011100001011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := cyclic.uncountableProductProfile_X False
  exact ⟨Z, z, h, c.mpr (cyclic.compactSpace_X), nt, t₁, u,
    a.mpr (cyclic.comm cyclic_comm),
    t.not.mpr (cyclic.aperiodic cyclic_order),
    k (cyclic.discrete_homeomorph_X), d.mp⟩

/-- TBE-OP-6210. The nonseparable factor with the compact cyclic model. -/
theorem op6210 : HomeomorphismProfile00010110011100101011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := cyclic.uncountableProductProfile_X True
  exact ⟨Z, z, h, c.mpr (cyclic.compactSpace_X), nt, t₁, u,
    a.mpr (cyclic.comm cyclic_comm),
    t.not.mpr (cyclic.aperiodic cyclic_order),
    k (cyclic.discrete_homeomorph_X), d.mpr trivial⟩

/-- TBE-OP-6229. The separable factor with the compact ternary model. -/
theorem op6229 : HomeomorphismProfile00011110011100001011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := ternary.uncountableProductProfile_X False
  exact ⟨Z, z, h, c.mpr (ternary.compactSpace_X), nt, t₁, u,
    a.mpr (ternary.comm ternary_comm),
    t.mpr (torsion ternary.sharp ternary_torsion),
    b.not.mpr (ternary.nonbool ternary_nonbool),
    k (ternary.discrete_homeomorph_X), d.mp⟩

/-- TBE-OP-6233. The nonseparable factor with the compact ternary model. -/
theorem op6233 : HomeomorphismProfile00011110011100101011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := ternary.uncountableProductProfile_X True
  exact ⟨Z, z, h, c.mpr (ternary.compactSpace_X), nt, t₁, u,
    a.mpr (ternary.comm ternary_comm),
    t.mpr (torsion ternary.sharp ternary_torsion),
    b.not.mpr (ternary.nonbool ternary_nonbool),
    k (ternary.discrete_homeomorph_X), d.mpr trivial⟩

/-- TBE-OP-6237. The separable factor with the compact boolean model. -/
theorem op6237 : HomeomorphismProfile00011111011100001011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := boolean.uncountableProductProfile_X False
  exact ⟨Z, z, h, c.mpr (boolean.compactSpace_X), nt, t₁, u,
    a.mpr (boolean.comm (mul_comm (G := V 2))),
    t.mpr (torsion boolean.sharp boolean_torsion),
    b.mpr (bihomogeneous boolean_inv),
    k (boolean.discrete_homeomorph_X), d.mp⟩

/-- TBE-OP-6241. The nonseparable factor with the compact boolean model. -/
theorem op6241 : HomeomorphismProfile00011111011100101011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := boolean.uncountableProductProfile_X True
  exact ⟨Z, z, h, c.mpr (boolean.compactSpace_X), nt, t₁, u,
    a.mpr (boolean.comm (mul_comm (G := V 2))),
    t.mpr (torsion boolean.sharp boolean_torsion),
    b.mpr (bihomogeneous boolean_inv),
    k (boolean.discrete_homeomorph_X), d.mpr trivial⟩

/-- TBE-OP-6184. The separable factor with the ultrafilter periodic model. -/
theorem op6184 : HomeomorphismProfile00001010011100001001000 := by
  let A := periodic.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, _, r, d⟩ := periodic.uncountableProductProfile_W False
  exact ⟨Z, z, h, c.not.mpr (periodic.noncompactW (Fin 0)), nt, t₁, u,
    a.not.mpr (A.noncomm periodic_noncomm),
    t.mpr (A.periodic periodic_order),
    r (fun _ hk ↦ periodic.compactW (Fin 0) hk) (periodic.notCogW (Fin 0)), d.mp⟩

/-- TBE-OP-6188. The nonseparable factor with the ultrafilter periodic model. -/
theorem op6188 : HomeomorphismProfile00001010011100101001000 := by
  let A := periodic.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, _, r, d⟩ := periodic.uncountableProductProfile_W True
  exact ⟨Z, z, h, c.not.mpr (periodic.noncompactW (Fin 0)), nt, t₁, u,
    a.not.mpr (A.noncomm periodic_noncomm),
    t.mpr (A.periodic periodic_order),
    r (fun _ hk ↦ periodic.compactW (Fin 0) hk) (periodic.notCogW (Fin 0)), d.mpr trivial⟩

/-- TBE-OP-6213. The separable factor with the ultrafilter ternary model. -/
theorem op6213 : HomeomorphismProfile00011010011100001001000 := by
  let A := ternary.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, _, r, d⟩ := ternary.uncountableProductProfile_W False
  exact ⟨Z, z, h, c.not.mpr (ternary.noncompactW (Fin 0)), nt, t₁, u,
    a.mpr (A.comm01 ternary_comm),
    t.mpr (A.periodic ternary_torsion),
    b.not.mpr (A.nonbool ternary_nonbool),
    r (fun _ hk ↦ ternary.compactW (Fin 0) hk) (ternary.notCogW (Fin 0)), d.mp⟩

/-- TBE-OP-6217. The nonseparable factor with the ultrafilter ternary model. -/
theorem op6217 : HomeomorphismProfile00011010011100101001000 := by
  let A := ternary.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, _, r, d⟩ := ternary.uncountableProductProfile_W True
  exact ⟨Z, z, h, c.not.mpr (ternary.noncompactW (Fin 0)), nt, t₁, u,
    a.mpr (A.comm01 ternary_comm),
    t.mpr (A.periodic ternary_torsion),
    b.not.mpr (A.nonbool ternary_nonbool),
    r (fun _ hk ↦ ternary.compactW (Fin 0) hk) (ternary.notCogW (Fin 0)), d.mpr trivial⟩

/-- TBE-OP-6221. The separable factor with the ultrafilter boolean model. -/
theorem op6221 : HomeomorphismProfile00011011011100001001000 := by
  let A := boolean.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, _, r, d⟩ := boolean.uncountableProductProfile_W False
  exact ⟨Z, z, h, c.not.mpr (boolean.noncompactW (Fin 0)), nt, t₁, u,
    a.mpr (A.comm01 (mul_comm (G := V 2))),
    t.mpr (A.periodic boolean_torsion),
    b.mpr (A.bihomogeneous boolean_inv),
    r (fun _ hk ↦ boolean.compactW (Fin 0) hk) (boolean.notCogW (Fin 0)), d.mp⟩

/-- TBE-OP-6224. The nonseparable factor with the ultrafilter boolean model. -/
theorem op6224 : HomeomorphismProfile00011011011100101001000 := by
  let A := boolean.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, _, r, d⟩ := boolean.uncountableProductProfile_W True
  exact ⟨Z, z, h, c.not.mpr (boolean.noncompactW (Fin 0)), nt, t₁, u,
    a.mpr (A.comm01 (mul_comm (G := V 2))),
    t.mpr (A.periodic boolean_torsion),
    b.mpr (A.bihomogeneous boolean_inv),
    r (fun _ hk ↦ boolean.compactW (Fin 0) hk) (boolean.notCogW (Fin 0)), d.mpr trivial⟩

/-- TBE-OP-6192. The separable factor with the cofinite block periodic model. -/
theorem op6192 : HomeomorphismProfile00001110011100001001000 := by
  let A := Model.coreAction periodic
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := periodic.uncountableProductProfile_Y False
  exact ⟨Z, z, h, c.not.mpr periodic.noncompactY, nt, t₁, u,
    a.not.mpr (A.noncomm periodic_noncomm),
    t.mpr (A.periodic periodic_order),
    k periodic.discreteY, d.mp⟩

/-- TBE-OP-6197. The nonseparable factor with the cofinite block periodic model. -/
theorem op6197 : HomeomorphismProfile00001110011100101001000 := by
  let A := Model.coreAction periodic
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := periodic.uncountableProductProfile_Y True
  exact ⟨Z, z, h, c.not.mpr periodic.noncompactY, nt, t₁, u,
    a.not.mpr (A.noncomm periodic_noncomm),
    t.mpr (A.periodic periodic_order),
    k periodic.discreteY, d.mpr trivial⟩

/-- TBE-OP-6228. The separable factor with the cofinite block ternary model. -/
theorem op6228 : HomeomorphismProfile00011110011100001001000 := by
  let A := Model.coreAction ternary
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := ternary.uncountableProductProfile_Y False
  exact ⟨Z, z, h, c.not.mpr ternary.noncompactY, nt, t₁, u,
    a.mpr (A.comm01 ternary_comm),
    t.mpr (A.periodic ternary_torsion),
    b.not.mpr (A.nonbool ternary_nonbool),
    k ternary.discreteY, d.mp⟩

/-- TBE-OP-6232. The nonseparable factor with the cofinite block ternary model. -/
theorem op6232 : HomeomorphismProfile00011110011100101001000 := by
  let A := Model.coreAction ternary
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := ternary.uncountableProductProfile_Y True
  exact ⟨Z, z, h, c.not.mpr ternary.noncompactY, nt, t₁, u,
    a.mpr (A.comm01 ternary_comm),
    t.mpr (A.periodic ternary_torsion),
    b.not.mpr (A.nonbool ternary_nonbool),
    k ternary.discreteY, d.mpr trivial⟩

/-- TBE-OP-6236. The separable factor with the cofinite block boolean model. -/
theorem op6236 : HomeomorphismProfile00011111011100001001000 := by
  let A := Model.coreAction boolean
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := boolean.uncountableProductProfile_Y False
  exact ⟨Z, z, h, c.not.mpr boolean.noncompactY, nt, t₁, u,
    a.mpr (A.comm01 (mul_comm (G := V 2))),
    t.mpr (A.periodic boolean_torsion),
    b.mpr (A.bihomogeneous boolean_inv),
    k boolean.discreteY, d.mp⟩

/-- TBE-OP-6240. The nonseparable factor with the cofinite block boolean model. -/
theorem op6240 : HomeomorphismProfile00011111011100101001000 := by
  let A := Model.coreAction boolean
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := boolean.uncountableProductProfile_Y True
  exact ⟨Z, z, h, c.not.mpr boolean.noncompactY, nt, t₁, u,
    a.mpr (A.comm01 (mul_comm (G := V 2))),
    t.mpr (A.periodic boolean_torsion),
    b.mpr (A.bihomogeneous boolean_inv),
    k boolean.discreteY, d.mpr trivial⟩

end TopologyByExample.OpenProblems.Solutions.UncountableIncidence
