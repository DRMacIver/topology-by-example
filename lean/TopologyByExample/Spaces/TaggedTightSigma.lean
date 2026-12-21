/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TightSigma.Baire
public import TopologyByExample.Spaces.TightSigma.Dimension
public import TopologyByExample.Spaces.TightSigma.Local
public import TopologyByExample.Spaces.TightSigma.Pi
public import TopologyByExample.Spaces.TightSigma.Sequences
public import TopologyByExample.Spaces.TightSigma.TagsGeometry
public import TopologyByExample.Spaces.TightSigma.TagsRigid
public import TopologyByExample.Spaces.TightSigma.TagsSequence
public import TopologyByExample.Spaces.TightSigma.TagsStrata
import Mathlib.Analysis.Real.Cardinality

/-!
# A rigid Baire space of countable tightness without countable π-character

Add comparison points to a subspace of the sigma product of real lines.
The original points form a dense open subspace and retain their large
local π-character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- A point is determined by listing its nonzero coordinates and their values. -/
theorem TightSigma.size : #TightSigma.Space ≤ continuum := by
  choose e he using fun x : TightSigma.Space ↦
    (x.property.1.insert 0).exists_eq_range (insert_nonempty _ _)
  let f (x : TightSigma.Space) (n : ℕ) := (e x n, x.val (e x n))
  have hin : Function.Injective f := by
    intro x y h
    have eq (n : ℕ) : e x n = e y n := congrArg Prod.fst (congrFun h n)
    apply Subtype.ext
    funext i
    by_cases hi : i ∈ range (e x)
    · obtain ⟨n, rfl⟩ := hi
      exact (congrArg Prod.snd (congrFun h n)).trans (congrArg y.val (eq n).symm)
    have hx : x.val i = 0 := not_ne_iff.mp fun hne ↦ hi ((he x) ▸ Or.inr hne)
    rw [show e x = e y from funext eq] at hi
    have hy : y.val i = 0 := not_ne_iff.mp fun hne ↦ hi ((he y) ▸ Or.inr hne)
    exact hx.trans hy.symm
  refine (mk_le_of_injective hin).trans_eq ?_
  simp only [mk_arrow, mk_prod, lift_id, mk_real, mk_nat, continuum_mul_self,
    continuum_power_aleph0]

namespace TaggedTightSigma

/-- The well-order recovered from the tags. -/
abbrev order : LinearOrder TightSigma.Space := (exists_ord_eq_type_lt TightSigma.Space).choose

attribute [local instance] order

/-- The sigma subspace with two tags per point and one per strict comparison. -/
abbrev Space := TightTags.Point TightSigma.Space order

instance : Nonempty Space :=
  TightSigma.inhabited.map TightTags.Point.old

/-- Specialization has four distinct levels. -/
theorem t0 : T0Space Space := TightTags.t0

/-- The comparison points encode a well-order of all original points. -/
theorem rigid : RigidSpace Space :=
  @TightTags.rigid TightSigma.Space order _ _
    (exists_ord_eq_type_lt TightSigma.Space).choose_spec.choose

/-- Countable support bounds the number of original points. -/
theorem size : #Space ≤ continuum := TightTags.size TightSigma.size

/-- The original Hausdorff subspace is quasi-sober and the new strata are discrete. -/
theorem quasiSober : QuasiSober Space := TightTags.quasiSober

/-- Compact saturated intersections are compact. -/
theorem coherent : CoherentSpace Space := TightTags.coherent

/-- The dense original space is Baire. -/
theorem baire : BaireSpace Space := by
  have := TightSigma.baire
  exact TightTags.baire

/-- Components of open sets are open. -/
theorem locallyConnected : LocallyConnectedSpace Space := by
  have := TightSigma.locallyConnected
  exact TightTags.localConnected

/-- Add three discrete pieces to the two zero-dimensional pieces. -/
theorem dimension : CountableDimensionalSpace Space := by
  have := TightSigma.countableDimensional
  exact TightTags.countableDimensional

/-- The new specializations preserve the Fréchet–Urysohn property. -/
theorem frechet : FrechetUrysohnSpace Space := by
  have := TightSigma.frechet
  exact TightTags.frechet

/-- The relative filters on countable sets are countably generated at every point. -/
theorem alpha : Alpha.Space .one Space :=
  TightTags.alpha (TightSigma.countablyGenerated_of_support (fun _ h ↦ h.1))

/-- A free coordinate obstructs any countable local π-base at zero. -/
theorem noPi : ¬ CountablePiCharacter Space :=
  TightSigma.noPi TightTags.oldEmbedding

/-- An isolated point would be isolated in the dense original subspace. -/
theorem noIsolated : ¬ HasIsolatedPoint Space := by
  rintro ⟨p, hp⟩
  obtain ⟨x, hx⟩ := TightTags.dense.exists_mem_open hp (singleton_nonempty p)
  obtain rfl : TightTags.Point.old x = p := hx
  have he := hp.preimage TightTags.oldEmbedding.continuous
  have eq : TightTags.Point.old (o := order) ⁻¹' {TightTags.Point.old x} = {x} := by
    ext
    simp
  exact TightSigma.noIsolated ⟨x, eq ▸ he⟩

end TaggedTightSigma

end TopologyByExample
