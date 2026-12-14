/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Theorems.BooleanIncidenceFactor
import TopologyByExample.Theorems.OmegaIncidenceFactor
import TopologyByExample.Theorems.FanLabels
import TopologyByExample.Theorems.SiblingCompact
import TopologyByExample.Theorems.SiblingComposition
import TopologyByExample.Theorems.TreeTranslations
import TopologyByExample.Theorems.SharpTranslationGroups
import TopologyByExample.Theorems.SplitHomeomorphisms
import TopologyByExample.Theorems.CdhOrbits
import all TopologyByExample.OpenProblems.Solutions.IncidenceSquares

/-!
# Compact uniquely homogeneous spaces with discontinuous composition

Take finitely supported tuples on a binary tree. Each coordinate has its
own incidence labels, so every homeomorphism acts by translation. A proper
closed set is closed in the ambient product and supported on finitely many
paths. This ensures compactness and makes translations along any path
converge to the identity in the compact-open topology.

Choose a nonidentity translation at each node. The inverse products on pairs
of siblings form a compact set K missing the identity element. Every pair of
neighbourhoods of the identity homeomorphism contains a pair of sibling
translations. Their composition sends a point of K to the identity element.
This contradicts continuity of composition, even on taking a product with
a second space.

The uncountable versions use the same Boolean factors as UncountableIncidence.
For a nonseparable factor there is no countable dense set and countable
dense homogeneity holds vacuously.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TreeProfiles

open HomeoGroups Spaces.Incidence Axes BoundedAxes HomeomorphismProfiles

private abbrev F (M : Model) := GroupOf (FanLabels.models M)

private theorem obstruction (M : ℕ → Model) :
    ¬ CompactOpenHomeoGroup (GroupOf M) ∧
    ∀ (Y : Type) [TopologicalSpace Y] [T1Space Y] [Nonempty Y],
      ¬ CompactOpenHomeoGroup (Y × GroupOf M) := by
  choose a ha using fun i ↦ exists_ne (1 : (M i).G)
  let f := fun i ↦ translate M (put i (a i))
  have hb (i j : ℕ) (h : (i, j) ∈ Spaces.Incidence.Tree.Bad) :
      ((f i).trans (f j)).symm 1 ∈ bad M a := by
    refine ⟨(i, j), h, ?_⟩
    change _ = (put (M := M) i (a i))⁻¹ * ((put j (a j))⁻¹ * 1)
    rw [mul_one]
  have hk := bad_compact M a ha
  have hn := one_not_bad M a ha
  exact ⟨notCog_of_siblings 1 _ hk hn f (path_continuous M a) hb,
    fun Y _ _ _ ↦ notCog_of_siblings_prod 1 _ hk hn f (path_continuous M a) hb Y⟩

private theorem all_shifts (M : Model) (f : F M ≃ₜ F M) :
    ∃ g, ∀ x, f x = g * x :=
  shift _ (FanLabels.distinct M) f

private instance sharp (M : Model) : UniquelyHomogeneousSpace (F M) :=
  sharp_of_translations (translate _) (fun _ _ ↦ rfl) (all_shifts M)

private def Realizes (M : Model) (small cdh : Prop) : Prop :=
  ∃ (Z : Type) (_ : TopologicalSpace Z), UniquelyHomogeneousSpace Z ∧
    CompactSpace Z ∧ ¬ T2Space Z ∧ T1Space Z ∧
    (CountableHomeomorphismGroup Z ↔ small) ∧
    (AbelianHomeomorphismGroup Z ↔ AbelianHomeomorphismGroup (F M)) ∧
    (TorsionHomeomorphismGroup Z ↔ TorsionHomeomorphismGroup (F M)) ∧
    (BihomogeneousSpace Z ↔ BihomogeneousSpace (F M)) ∧
    ¬ CompactOpenHomeoGroup Z ∧ (CountableDenseHomogeneousSpace Z ↔ cdh)

private theorem smallCase (M : Model) : Realizes M True False := by
  have ht := notT2 (FanLabels.models M)
  refine ⟨F M, inferInstance, sharp M, inferInstance, ht, inferInstance,
    iff_true_intro (countable_of_translations (all_shifts M)), Iff.rfl, Iff.rfl, Iff.rfl,
    (obstruction _).1, iff_false_intro ?_⟩
  intro h
  have : DiscreteTopology (F M) := separable_cdh_uniquelyHomogeneous_discrete
  exact ht inferInstance

private theorem productCase (M : Model) {X : Type} [TopologicalSpace X] [Uncountable X]
    [CompactSpace X] [T1Space X] [UniquelyHomogeneousSpace X] [AbelianHomeomorphismGroup X]
    [TorsionHomeomorphismGroup X] [BihomogeneousSpace X] (h : SplitsProduct X (F M)) :
    Realizes M False (¬ SeparableSpace X) := by
  have := h.sharp
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have ht : ¬ T2Space (X × F M) := fun _ ↦
    notT2 (FanLabels.models M) (isEmbedding_prodMkRight x).t2Space
  refine ⟨X × F M, inferInstance, h.sharp, inferInstance, ht, inferInstance,
    iff_false_intro ?_, h.abelian_iff, h.torsion_iff, h.bihomogeneous_iff,
    (obstruction _).2 X, ?_, ?_⟩
  · intro hc
    have := hc.out
    have hs : Function.Surjective (fun f : X × F M ≃ₜ X × F M ↦ (f (x, 1)).1) := by
      intro y
      obtain ⟨f, hf, _⟩ := UniquelyHomogeneousSpace.out (x, (1 : F M)) (y, 1)
      exact ⟨f, congrArg Prod.fst hf⟩
    exact not_countable hs.countable
  · intro hd hs
    have : DiscreteTopology (X × F M) := separable_cdh_uniquelyHomogeneous_discrete
    exact ht inferInstance
  · intro hs
    constructor
    intro D _ hc hd _ _
    have : SeparableSpace (X × F M) := ⟨D, hc, hd⟩
    have hf : Function.Surjective (Prod.fst : X × F M → X) := fun y ↦ ⟨(y, 1), rfl⟩
    exact (hs (hf.denseRange.separableSpace continuous_fst)).elim

private theorem separableCase (M : Model) : Realizes M False False := by
  have he : (¬ SeparableSpace BooleanFactor.X) = False :=
    propext (iff_false_intro (fun h ↦ h inferInstance))
  have h := productCase M (BooleanFactor.split (F M))
  rwa [he] at h

private theorem chainCase (M : Model) : Realizes M False True := by
  have he : (¬ SeparableSpace OmegaFactor.X) = True :=
    propext (iff_true_intro (AxisChain.notSeparable Axes.Omega.chain))
  exact he ▸ productCase M (OmegaFactor.split (F M))

private theorem mixedNoncomm : ¬ AbelianHomeomorphismGroup (F mixed) :=
  noncomm_of_translations (translate (FanLabels.models mixed)) (fun _ _ ↦ rfl)
    (FanLabels.noncomm mixed mixed_noncomm)

private theorem mixedAperiodic : ¬ TorsionHomeomorphismGroup (F mixed) :=
  aperiodic_of_translations (translate (FanLabels.models mixed)) (fun _ _ ↦ rfl)
    (FanLabels.aperiodic mixed mixed_order)

/-- TBE-OP-6246. Countable space with the mixed model in direction zero. -/
theorem op6246 : HomeomorphismProfile00100010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := smallCase mixed
  exact ⟨Z, z, h, hk, nt, t₁, c.mpr trivial, a.not.mpr mixedNoncomm,
    t.not.mpr mixedAperiodic, nc, d.mp⟩

/-- TBE-OP-6170. Uncountable separable space with the mixed model in direction zero. -/
theorem op6170 : HomeomorphismProfile00000010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := separableCase mixed
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.not.mpr mixedNoncomm,
    t.not.mpr mixedAperiodic, nc, d.mp⟩

/-- TBE-OP-6173. Nonseparable space with the mixed model in direction zero. -/
theorem op6173 : HomeomorphismProfile00000010011100101011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := chainCase mixed
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.not.mpr mixedNoncomm,
    t.not.mpr mixedAperiodic, nc, d.mpr trivial⟩

private theorem periodicNoncomm : ¬ AbelianHomeomorphismGroup (F periodic) :=
  noncomm_of_translations (translate (FanLabels.models periodic)) (fun _ _ ↦ rfl)
    (FanLabels.noncomm periodic periodic_noncomm)

private theorem periodicPeriodic : TorsionHomeomorphismGroup (F periodic) :=
  torsion_of_translations (all_shifts periodic)
    (FanLabels.torsion periodic periodic_order)

/-- TBE-OP-6250. Countable space with the periodic model in direction zero. -/
theorem op6250 : HomeomorphismProfile00101010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := smallCase periodic
  exact ⟨Z, z, h, hk, nt, t₁, c.mpr trivial, a.not.mpr periodicNoncomm,
    t.mpr periodicPeriodic, nc, d.mp⟩

/-- TBE-OP-6185. Uncountable separable space with the periodic model in direction zero. -/
theorem op6185 : HomeomorphismProfile00001010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := separableCase periodic
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.not.mpr periodicNoncomm,
    t.mpr periodicPeriodic, nc, d.mp⟩

/-- TBE-OP-6189. Nonseparable space with the periodic model in direction zero. -/
theorem op6189 : HomeomorphismProfile00001010011100101011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := chainCase periodic
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.not.mpr periodicNoncomm,
    t.mpr periodicPeriodic, nc, d.mpr trivial⟩

private theorem cyclicComm : AbelianHomeomorphismGroup (F cyclic) :=
  comm_of_translations (all_shifts cyclic)
    (FanLabels.comm cyclic cyclic_comm)

private theorem cyclicAperiodic : ¬ TorsionHomeomorphismGroup (F cyclic) :=
  aperiodic_of_translations (translate (FanLabels.models cyclic)) (fun _ _ ↦ rfl)
    (FanLabels.aperiodic cyclic cyclic_order)

/-- TBE-OP-6254. Countable space with the cyclic model in direction zero. -/
theorem op6254 : HomeomorphismProfile00110010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := smallCase cyclic
  exact ⟨Z, z, h, hk, nt, t₁, c.mpr trivial, a.mpr cyclicComm,
    t.not.mpr cyclicAperiodic, nc, d.mp⟩

/-- TBE-OP-6202. Uncountable separable space with the cyclic model in direction zero. -/
theorem op6202 : HomeomorphismProfile00010010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := separableCase cyclic
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr cyclicComm,
    t.not.mpr cyclicAperiodic, nc, d.mp⟩

/-- TBE-OP-6204. Nonseparable space with the cyclic model in direction zero. -/
theorem op6204 : HomeomorphismProfile00010010011100101011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, _, nc, d⟩ := chainCase cyclic
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr cyclicComm,
    t.not.mpr cyclicAperiodic, nc, d.mpr trivial⟩

private theorem ternaryComm : AbelianHomeomorphismGroup (F ternary) :=
  comm_of_translations (all_shifts ternary)
    (FanLabels.comm ternary ternary_comm)

private theorem ternaryPeriodic : TorsionHomeomorphismGroup (F ternary) :=
  torsion_of_translations (all_shifts ternary)
    (FanLabels.torsion ternary ternary_torsion)

private theorem notBi : ¬ BihomogeneousSpace (F ternary) :=
  nonbool_of_translations (all_shifts ternary) (FanLabels.nonbool ternary ternary_nonbool)

/-- TBE-OP-6258. Countable space with the ternary model in direction zero. -/
theorem op6258 : HomeomorphismProfile00111010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := smallCase ternary
  exact ⟨Z, z, h, hk, nt, t₁, c.mpr trivial, a.mpr ternaryComm,
    t.mpr ternaryPeriodic, b.not.mpr notBi, nc, d.mp⟩

/-- TBE-OP-6214. Uncountable separable space with the ternary model in direction zero. -/
theorem op6214 : HomeomorphismProfile00011010011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := separableCase ternary
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr ternaryComm,
    t.mpr ternaryPeriodic, b.not.mpr notBi, nc, d.mp⟩

/-- TBE-OP-6218. Nonseparable space with the ternary model in direction zero. -/
theorem op6218 : HomeomorphismProfile00011010011100101011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := chainCase ternary
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr ternaryComm,
    t.mpr ternaryPeriodic, b.not.mpr notBi, nc, d.mpr trivial⟩

private theorem booleanComm : AbelianHomeomorphismGroup (F boolean) :=
  comm_of_translations (all_shifts boolean)
    (FanLabels.comm boolean (mul_comm (G := V 2)))

private theorem booleanPeriodic : TorsionHomeomorphismGroup (F boolean) :=
  torsion_of_translations (all_shifts boolean)
    (FanLabels.torsion boolean IncidenceSquares.two)

private theorem bi : BihomogeneousSpace (F boolean) :=
  bi_of_translations (translate (FanLabels.models boolean)) (fun _ _ ↦ rfl)
    (FanLabels.boolean boolean boolean_inv)

/-- TBE-OP-6261. Countable space with the boolean model in direction zero. -/
theorem op6261 : HomeomorphismProfile00111011011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := smallCase boolean
  exact ⟨Z, z, h, hk, nt, t₁, c.mpr trivial, a.mpr booleanComm,
    t.mpr booleanPeriodic, b.mpr bi, nc, d.mp⟩

/-- TBE-OP-6222. Uncountable separable space with the boolean model in direction zero. -/
theorem op6222 : HomeomorphismProfile00011011011100001011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := separableCase boolean
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr booleanComm,
    t.mpr booleanPeriodic, b.mpr bi, nc, d.mp⟩

/-- TBE-OP-6225. Nonseparable space with the boolean model in direction zero. -/
theorem op6225 : HomeomorphismProfile00011011011100101011000 := by
  obtain ⟨Z, z, h, hk, nt, t₁, c, a, t, b, nc, d⟩ := chainCase boolean
  exact ⟨Z, z, h, hk, nt, t₁, c.mp, a.mpr booleanComm,
    t.mpr booleanPeriodic, b.mpr bi, nc, d.mpr trivial⟩

end TopologyByExample.OpenProblems.Solutions.TreeProfiles
