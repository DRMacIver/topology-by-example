/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Theorems.BooleanIncidenceFactor
import TopologyByExample.Theorems.OmegaIncidenceFactor
import TopologyByExample.Theorems.SplitCompactOpen
import TopologyByExample.Theorems.SplitHomeomorphisms
import TopologyByExample.Theorems.UltrafilterIncidenceActions
import TopologyByExample.Theorems.UltrafilterIncidenceConvergence
import TopologyByExample.Theorems.IncidenceNeighbours
import TopologyByExample.Theorems.CdhOrbits
import all TopologyByExample.OpenProblems.Solutions.IncidenceSquares
import all TopologyByExample.Spaces.IncidenceTopology

/-!
# Uncountable uniquely homogeneous incidence spaces

Take the product of a compact uncountable Boolean incidence space X with
a countable hyperconnected incidence space. Every proper closed subset of
X is countable. The horizontal fibres are therefore intrinsically defined
and every homeomorphism splits. Varying the second factor then controls
the group and the behaviour of its compact-open topology.

The separable choice of X gives a separable nondiscrete space. Sharp
transitivity rules out countable dense homogeneity in that case. With
the chain topology on X there is no countable dense subset, so countable
dense homogeneity holds vacuously, as intended in these profiles.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.UncountableIncidence

open Set TopologicalSpace HomeoGroups Spaces.Incidence HomeomorphismProfiles

variable {Y : Type} [TopologicalSpace Y] [Nonempty Y]

variable {X : Type} [TopologicalSpace X] [Uncountable X]

omit [Uncountable X] in
private theorem notT2 (hn : ¬ T2Space X) : ¬ T2Space (X × Y) := by
  intro h
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact hn (isEmbedding_prodMkLeft y).t2Space

private theorem notSmall [UniquelyHomogeneousSpace (X × Y)] :
    ¬ CountableHomeomorphismGroup (X × Y) := by
  intro hc
  have := hc.out
  obtain ⟨p⟩ := (inferInstance : Nonempty (X × Y))
  have hs : Function.Surjective (fun f : X × Y ≃ₜ X × Y ↦ (f p).1) := by
    intro x
    obtain ⟨f, hf, _⟩ := UniquelyHomogeneousSpace.out p (x, p.2)
    exact ⟨f, congrArg Prod.fst hf⟩
  exact not_countable hs.countable

omit [Nonempty Y] in
private theorem notCompact (hn : ¬ CompactSpace Y) : ¬ CompactSpace (X × Y) := by
  intro hc
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have he : Prod.snd '' (univ : Set (X × Y)) = univ :=
    eq_univ_of_forall fun y ↦ ⟨(x, y), trivial, rfl⟩
  exact hn ⟨he ▸ isCompact_univ.image continuous_snd⟩

private instance hyperY (M : Model) : PreirreducibleSpace M.Y := by
  constructor
  rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
  have hi : U.Infinite := by
    obtain ⟨d, hd⟩ := M.labels.infinite.nonempty
    let i := (M.old x).val * d⁻¹
    have hb : x ∈ M.B i := by
      change ((M.old x).val * d⁻¹)⁻¹ * (M.old x).val ∈ M.S
      simpa [mul_assoc] using hd
    intro hf
    exact (block_inf M.labels i) (((hu i x hx hb).union hf).subset fun a ha ↦
      (em (a ∈ U)).elim Or.inr fun hn ↦ Or.inl ⟨ha, hn⟩)
  obtain ⟨z, hz, hn⟩ := (hi.sdiff (M.neighboursY y)).nonempty
  obtain ⟨B, _, hr, _, _, hyB, hzB⟩ := not_not.mp hn
  obtain ⟨p, _, hp⟩ := hr U V hu hv ⟨z, hzB, hz⟩ ⟨y, hyB, hy⟩
  exact ⟨p, trivial, hp⟩


private def Realizes (Y : Type) [TopologicalSpace Y] (p : Prop) : Prop :=
  ∃ (Z : Type) (_ : TopologicalSpace Z), UniquelyHomogeneousSpace Z ∧
    (CompactSpace Z ↔ CompactSpace Y) ∧ ¬ T2Space Z ∧ T1Space Z ∧
    ¬ CountableHomeomorphismGroup Z ∧
    (AbelianHomeomorphismGroup Z ↔ AbelianHomeomorphismGroup Y) ∧
    (TorsionHomeomorphismGroup Z ↔ TorsionHomeomorphismGroup Y) ∧
    (BihomogeneousSpace Z ↔ BihomogeneousSpace Y) ∧
    (@DiscreteTopology (Y ≃ₜ Y) (compactOpenHomeoTopology Y) → CompactOpenHomeoGroup Z) ∧
    ((∀ K : Set Y, IsCompact K → K.Finite) → ¬ CompactOpenHomeoGroup Y →
      ¬ CompactOpenHomeoGroup Z) ∧
    (CountableDenseHomogeneousSpace Z ↔ p)

private theorem product [T1Space Y] [Countable Y] [UniquelyHomogeneousSpace Y]
    [NoetherianSpace X] [T1Space X] [UniquelyHomogeneousSpace X]
    [BihomogeneousSpace X] [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X]
    (h : SplitsProduct X Y) (hn : ¬ T2Space X) : Realizes Y (¬ SeparableSpace X) := by
  have := h.sharp
  have ht := notT2 (Y := Y) hn
  refine ⟨X × Y, inferInstance, h.sharp, ⟨fun hc ↦ ?_, fun _ ↦ inferInstance⟩,
    ht, inferInstance, notSmall, h.abelian_iff, h.torsion_iff, h.bihomogeneous_iff,
    h.discrete discrete_of_noetherian_uniquelyHomogeneous,
    fun hk hn ↦ notCog_prod_of_finite_compacts hk hn,
    ?_, ?_⟩
  · by_contra hy
    exact notCompact (X := X) hy hc
  · intro hd hs
    have : DiscreteTopology (X × Y) := separable_cdh_uniquelyHomogeneous_discrete
    exact ht inferInstance
  · intro hs
    constructor
    intro D _ hc hd _ _
    have : SeparableSpace (X × Y) := ⟨D, hc, hd⟩
    obtain ⟨y⟩ := ‹Nonempty Y›
    have hf : Function.Surjective (Prod.fst : X × Y → X) := fun x ↦ ⟨(x, y), rfl⟩
    exact (hs (hf.denseRange.separableSpace continuous_fst)).elim

attribute [local instance] IncidenceSquares.infiniteY IncidenceSquares.countableW

private theorem realize (Y : Type) [TopologicalSpace Y] [Nonempty Y] [T1Space Y]
    [Countable Y] [PreirreducibleSpace Y] [UniquelyHomogeneousSpace Y] (p : Prop) :
    Realizes Y p := by
  by_cases hp : p
  · have he : p = (¬ SeparableSpace OmegaFactor.X) :=
      propext (iff_of_true hp (AxisChain.notSeparable Axes.Omega.chain))
    rw [he]
    exact product (OmegaFactor.split Y) (AxisChain.notT2Y Axes.Omega.chain)
  have he : p = (¬ SeparableSpace BooleanFactor.X) :=
    propext (iff_of_false hp (fun h ↦ h inferInstance))
  rw [he]
  exact product (BooleanFactor.split Y) (AxisCompact.notT2Y Axes.data)

private theorem compactCase (M : Model) (p : Prop) : Realizes M.X p := by
  have := hyperconnected M.labels M.fc
  have := unique M.sharp
  exact realize M.X p

private theorem cofiniteCase (M : Model) (p : Prop) : Realizes M.Y p := by
  have := M.sharpY
  exact realize M.Y p

private theorem filterCase (M : Model) (p : Prop) : Realizes (M.W (Fin 0)) p := by
  have := M.hyperconnectedW (Fin 0)
  have := (M.actionW (Fin 0)).sharp
  exact realize (M.W (Fin 0)) p

private theorem compactX (M : Model) : CompactSpace M.X := by
  have : NoetherianSpace M.X := noetherian
  infer_instance

private theorem discreteX (M : Model) :
    @DiscreteTopology (M.X ≃ₜ M.X) (compactOpenHomeoTopology M.X) := by
  have : NoetherianSpace M.X := noetherian
  have := unique M.sharp
  exact discrete_of_noetherian_uniquelyHomogeneous

/-- TBE-OP-6176. The separable factor with the compact mixed model. -/
theorem op6176 : HomeomorphismProfile00000110011100001011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := compactCase mixed False
  exact ⟨Z, z, h, c.mpr (compactX mixed), nt, t₁, u,
    a.not.mpr (mixed.noncomm mixed_noncomm),
    t.not.mpr (mixed.aperiodic mixed_order),
    k (discreteX mixed), d.mp⟩

/-- TBE-OP-6180. The nonseparable factor with the compact mixed model. -/
theorem op6180 : HomeomorphismProfile00000110011100101011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := compactCase mixed True
  exact ⟨Z, z, h, c.mpr (compactX mixed), nt, t₁, u,
    a.not.mpr (mixed.noncomm mixed_noncomm),
    t.not.mpr (mixed.aperiodic mixed_order),
    k (discreteX mixed), d.mpr trivial⟩

/-- TBE-OP-6193. The separable factor with the compact periodic model. -/
theorem op6193 : HomeomorphismProfile00001110011100001011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := compactCase periodic False
  exact ⟨Z, z, h, c.mpr (compactX periodic), nt, t₁, u,
    a.not.mpr (periodic.noncomm periodic_noncomm),
    t.mpr (torsion periodic.sharp periodic_order),
    k (discreteX periodic), d.mp⟩

/-- TBE-OP-6198. The nonseparable factor with the compact periodic model. -/
theorem op6198 : HomeomorphismProfile00001110011100101011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := compactCase periodic True
  exact ⟨Z, z, h, c.mpr (compactX periodic), nt, t₁, u,
    a.not.mpr (periodic.noncomm periodic_noncomm),
    t.mpr (torsion periodic.sharp periodic_order),
    k (discreteX periodic), d.mpr trivial⟩

/-- TBE-OP-6207. The separable factor with the compact cyclic model. -/
theorem op6207 : HomeomorphismProfile00010110011100001011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := compactCase cyclic False
  exact ⟨Z, z, h, c.mpr (compactX cyclic), nt, t₁, u,
    a.mpr (cyclic.comm cyclic_comm),
    t.not.mpr (cyclic.aperiodic cyclic_order),
    k (discreteX cyclic), d.mp⟩

/-- TBE-OP-6210. The nonseparable factor with the compact cyclic model. -/
theorem op6210 : HomeomorphismProfile00010110011100101011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := compactCase cyclic True
  exact ⟨Z, z, h, c.mpr (compactX cyclic), nt, t₁, u,
    a.mpr (cyclic.comm cyclic_comm),
    t.not.mpr (cyclic.aperiodic cyclic_order),
    k (discreteX cyclic), d.mpr trivial⟩

/-- TBE-OP-6229. The separable factor with the compact ternary model. -/
theorem op6229 : HomeomorphismProfile00011110011100001011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := compactCase ternary False
  exact ⟨Z, z, h, c.mpr (compactX ternary), nt, t₁, u,
    a.mpr (ternary.comm ternary_comm),
    t.mpr (torsion ternary.sharp ternary_torsion),
    b.not.mpr (ternary.nonbool ternary_nonbool),
    k (discreteX ternary), d.mp⟩

/-- TBE-OP-6233. The nonseparable factor with the compact ternary model. -/
theorem op6233 : HomeomorphismProfile00011110011100101011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := compactCase ternary True
  exact ⟨Z, z, h, c.mpr (compactX ternary), nt, t₁, u,
    a.mpr (ternary.comm ternary_comm),
    t.mpr (torsion ternary.sharp ternary_torsion),
    b.not.mpr (ternary.nonbool ternary_nonbool),
    k (discreteX ternary), d.mpr trivial⟩

/-- TBE-OP-6237. The separable factor with the compact boolean model. -/
theorem op6237 : HomeomorphismProfile00011111011100001011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := compactCase boolean False
  exact ⟨Z, z, h, c.mpr (compactX boolean), nt, t₁, u,
    a.mpr (boolean.comm (mul_comm (G := V 2))),
    t.mpr (torsion boolean.sharp IncidenceSquares.two),
    b.mpr (bihomogeneous boolean_inv),
    k (discreteX boolean), d.mp⟩

/-- TBE-OP-6241. The nonseparable factor with the compact boolean model. -/
theorem op6241 : HomeomorphismProfile00011111011100101011000 := by
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := compactCase boolean True
  exact ⟨Z, z, h, c.mpr (compactX boolean), nt, t₁, u,
    a.mpr (boolean.comm (mul_comm (G := V 2))),
    t.mpr (torsion boolean.sharp IncidenceSquares.two),
    b.mpr (bihomogeneous boolean_inv),
    k (discreteX boolean), d.mpr trivial⟩

/-- TBE-OP-6184. The separable factor with the ultrafilter periodic model. -/
theorem op6184 : HomeomorphismProfile00001010011100001001000 := by
  let A := periodic.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, _, r, d⟩ := filterCase periodic False
  exact ⟨Z, z, h, c.not.mpr (periodic.noncompactW (Fin 0)), nt, t₁, u,
    a.not.mpr (A.noncomm periodic_noncomm),
    t.mpr (A.periodic periodic_order),
    r (fun _ hk ↦ periodic.compactW (Fin 0) hk) (periodic.notCogW (Fin 0)), d.mp⟩

/-- TBE-OP-6188. The nonseparable factor with the ultrafilter periodic model. -/
theorem op6188 : HomeomorphismProfile00001010011100101001000 := by
  let A := periodic.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, _, r, d⟩ := filterCase periodic True
  exact ⟨Z, z, h, c.not.mpr (periodic.noncompactW (Fin 0)), nt, t₁, u,
    a.not.mpr (A.noncomm periodic_noncomm),
    t.mpr (A.periodic periodic_order),
    r (fun _ hk ↦ periodic.compactW (Fin 0) hk) (periodic.notCogW (Fin 0)), d.mpr trivial⟩

/-- TBE-OP-6213. The separable factor with the ultrafilter ternary model. -/
theorem op6213 : HomeomorphismProfile00011010011100001001000 := by
  let A := ternary.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, _, r, d⟩ := filterCase ternary False
  exact ⟨Z, z, h, c.not.mpr (ternary.noncompactW (Fin 0)), nt, t₁, u,
    a.mpr (A.comm01 ternary_comm),
    t.mpr (A.periodic ternary_torsion),
    b.not.mpr (A.nonbool ternary_nonbool),
    r (fun _ hk ↦ ternary.compactW (Fin 0) hk) (ternary.notCogW (Fin 0)), d.mp⟩

/-- TBE-OP-6217. The nonseparable factor with the ultrafilter ternary model. -/
theorem op6217 : HomeomorphismProfile00011010011100101001000 := by
  let A := ternary.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, _, r, d⟩ := filterCase ternary True
  exact ⟨Z, z, h, c.not.mpr (ternary.noncompactW (Fin 0)), nt, t₁, u,
    a.mpr (A.comm01 ternary_comm),
    t.mpr (A.periodic ternary_torsion),
    b.not.mpr (A.nonbool ternary_nonbool),
    r (fun _ hk ↦ ternary.compactW (Fin 0) hk) (ternary.notCogW (Fin 0)), d.mpr trivial⟩

/-- TBE-OP-6221. The separable factor with the ultrafilter boolean model. -/
theorem op6221 : HomeomorphismProfile00011011011100001001000 := by
  let A := boolean.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, _, r, d⟩ := filterCase boolean False
  exact ⟨Z, z, h, c.not.mpr (boolean.noncompactW (Fin 0)), nt, t₁, u,
    a.mpr (A.comm01 (mul_comm (G := V 2))),
    t.mpr (A.periodic IncidenceSquares.two),
    b.mpr (A.bihomogeneous boolean_inv),
    r (fun _ hk ↦ boolean.compactW (Fin 0) hk) (boolean.notCogW (Fin 0)), d.mp⟩

/-- TBE-OP-6224. The nonseparable factor with the ultrafilter boolean model. -/
theorem op6224 : HomeomorphismProfile00011011011100101001000 := by
  let A := boolean.actionW (Fin 0)
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, _, r, d⟩ := filterCase boolean True
  exact ⟨Z, z, h, c.not.mpr (boolean.noncompactW (Fin 0)), nt, t₁, u,
    a.mpr (A.comm01 (mul_comm (G := V 2))),
    t.mpr (A.periodic IncidenceSquares.two),
    b.mpr (A.bihomogeneous boolean_inv),
    r (fun _ hk ↦ boolean.compactW (Fin 0) hk) (boolean.notCogW (Fin 0)), d.mpr trivial⟩

/-- TBE-OP-6192. The separable factor with the cofinite block periodic model. -/
theorem op6192 : HomeomorphismProfile00001110011100001001000 := by
  let A := IncidenceSquares.action periodic
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := cofiniteCase periodic False
  exact ⟨Z, z, h, c.not.mpr periodic.noncompactY, nt, t₁, u,
    a.not.mpr (A.noncomm periodic_noncomm),
    t.mpr (A.periodic periodic_order),
    k periodic.discreteY, d.mp⟩

/-- TBE-OP-6197. The nonseparable factor with the cofinite block periodic model. -/
theorem op6197 : HomeomorphismProfile00001110011100101001000 := by
  let A := IncidenceSquares.action periodic
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, _, k, _, d⟩ := cofiniteCase periodic True
  exact ⟨Z, z, h, c.not.mpr periodic.noncompactY, nt, t₁, u,
    a.not.mpr (A.noncomm periodic_noncomm),
    t.mpr (A.periodic periodic_order),
    k periodic.discreteY, d.mpr trivial⟩

/-- TBE-OP-6228. The separable factor with the cofinite block ternary model. -/
theorem op6228 : HomeomorphismProfile00011110011100001001000 := by
  let A := IncidenceSquares.action ternary
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := cofiniteCase ternary False
  exact ⟨Z, z, h, c.not.mpr ternary.noncompactY, nt, t₁, u,
    a.mpr (A.comm01 ternary_comm),
    t.mpr (A.periodic ternary_torsion),
    b.not.mpr (A.nonbool ternary_nonbool),
    k ternary.discreteY, d.mp⟩

/-- TBE-OP-6232. The nonseparable factor with the cofinite block ternary model. -/
theorem op6232 : HomeomorphismProfile00011110011100101001000 := by
  let A := IncidenceSquares.action ternary
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := cofiniteCase ternary True
  exact ⟨Z, z, h, c.not.mpr ternary.noncompactY, nt, t₁, u,
    a.mpr (A.comm01 ternary_comm),
    t.mpr (A.periodic ternary_torsion),
    b.not.mpr (A.nonbool ternary_nonbool),
    k ternary.discreteY, d.mpr trivial⟩

/-- TBE-OP-6236. The separable factor with the cofinite block boolean model. -/
theorem op6236 : HomeomorphismProfile00011111011100001001000 := by
  let A := IncidenceSquares.action boolean
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := cofiniteCase boolean False
  exact ⟨Z, z, h, c.not.mpr boolean.noncompactY, nt, t₁, u,
    a.mpr (A.comm01 (mul_comm (G := V 2))),
    t.mpr (A.periodic IncidenceSquares.two),
    b.mpr (A.bihomogeneous boolean_inv),
    k boolean.discreteY, d.mp⟩

/-- TBE-OP-6240. The nonseparable factor with the cofinite block boolean model. -/
theorem op6240 : HomeomorphismProfile00011111011100101001000 := by
  let A := IncidenceSquares.action boolean
  obtain ⟨Z, z, h, c, nt, t₁, u, a, t, b, k, _, d⟩ := cofiniteCase boolean True
  exact ⟨Z, z, h, c.not.mpr boolean.noncompactY, nt, t₁, u,
    a.mpr (A.comm01 (mul_comm (G := V 2))),
    t.mpr (A.periodic IncidenceSquares.two),
    b.mpr (A.bihomogeneous boolean_inv),
    k boolean.discreteY, d.mpr trivial⟩

end TopologyByExample.OpenProblems.Solutions.UncountableIncidence
