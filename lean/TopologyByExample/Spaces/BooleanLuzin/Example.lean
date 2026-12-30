/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanLuzin.Sides
public import TopologyByExample.Theorems.BooleanLuzin.Powers
public import TopologyByExample.Theorems.BooleanLuzin.Dense
public import TopologyByExample.Theorems.LuzinHurewicz
public import TopologyByExample.Theorems.ProductivelyLindelof
public import TopologyByExample.Spaces.MichaelEnlargement
public import TopologyByExample.Spaces.RealExtensions

/-!
# An extremally disconnected space with hereditarily Rothberger powers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BooleanLuzin

open BooleanTrace MichaelModification CoverGames

/-- CH gives a generic subset of the real line containing the rationals. -/
theorem exists_base (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ S : Set ℝ, Generic S ∧ range (fun q : ℚ ↦ (q : ℝ)) ⊆ S ∧
      ∀ U, IsOpen U → (U : Set ℝ).Nonempty → ¬ (S ∩ U).Countable := by
  obtain ⟨x, hx, ht⟩ := exists_dense_generic ℝ hCH
  have hg : Generic (range x) := ⟨x, hx, rfl⟩
  refine ⟨_, hg.union_countable (countable_range _), subset_union_right, fun U ho hn hc ↦ ?_⟩
  obtain ⟨a, ha⟩ := eventually_avoids hx (LuzinCH.isMeagre_of_countable hc)
  obtain ⟨b, hb, hm⟩ := ht U ho hn a
  exact ha b hb ⟨.inl (mem_range_self b), hm⟩

variable (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)

/-- A fixed choice used for both directions. -/
def base : Set ℝ := (exists_base hCH).choose

/-- The chosen set satisfies all the finite-power residual requirements. -/
theorem generic : Generic (base hCH) := (exists_base hCH).choose_spec.1

/-- The underlying set is Luzin in the ordinary real line. -/
theorem isLuzin : IsLuzinSet (base hCH) := (generic hCH).isLuzin

/-- Its rational subset witnesses density. -/
theorem dense : Dense (base hCH) :=
  Dense.mono (exists_base hCH).choose_spec.2.1 Rat.denseRange_cast

/-- Every nonempty open set meets the chosen set uncountably. -/
theorem uncountable_inter (U : Set ℝ) (ho : IsOpen U) (hn : U.Nonempty) :
    ¬ (base hCH ∩ U).Countable := (exists_base hCH).choose_spec.2.2 U ho hn

/-- The example uses the ultrafilters converging from the right. -/
abbrev Example := Space right (base hCH)

/-- The underlying set is unchanged. -/
def equiv : Example hCH ≃ base hCH :=
  ⟨fun x ↦ x.val, fun x ↦ ⟨x⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩

/-- The example has size continuum. -/
theorem cardinality : CardinalityContinuum (Example hCH) := by
  change Cardinal.mk _ = _
  rw [Cardinal.mk_congr (equiv hCH)]
  exact (isLuzin hCH).cardinalityContinuum_of_ch hCH

/-- The example has at least two points. -/
theorem nontrivial : Nontrivial (Example hCH) := by
  have : Uncountable (base hCH) := ⟨(isLuzin hCH).not_countable_type⟩
  exact (equiv hCH).symm.injective.nontrivial

/-- In particular the example is nonempty. -/
theorem nonempty : Nonempty (Example hCH) := @Nontrivial.to_nonempty _ (nontrivial hCH)

/-- There is a continuous injection into the ordinary line. -/
theorem submetrizable : SubmetrizableSpace (Example hCH) :=
  RealExtension.submetrizableSpace_of_continuous_injective continuous_project project_injective

/-- The rationals still witness separability. -/
theorem example_separable : SeparableSpace (Example hCH) :=
  separable right (countable_range _) Rat.denseRange_cast (exists_base hCH).choose_spec.2.1

/-- Extremal disconnectedness follows from density of the underlying set. -/
theorem example_extremallyDisconnected : ExtremallyDisconnected (Example hCH) :=
  extremallyDisconnected right (dense hCH)

/-- The example is hereditarily Lindelöf. -/
theorem example_hereditarilyLindelof : HereditarilyLindelofSpace (Example hCH) :=
  hereditarilyLindelof right (generic hCH)

/-- The countable power is hereditarily Lindelöf. -/
theorem example_countablePower : HereditarilyLindelofSpace (ℕ → Example hCH) :=
  countablePower right (generic hCH)

/-- Every subspace of each finite power is Rothberger. -/
theorem example_subspace (n : ℕ) (T : Set (Fin n → Example hCH)) :
    Wins .point .one .sequence T :=
  rothberger_subspace right (generic hCH) n T

/-- The example is ω-Rothberger. -/
theorem example_omegaRothberger : Wins .omega .one .sequence (Example hCH) :=
  omegaRothberger right (generic hCH)

/-- Its projection onto the ordinary Luzin set obstructs projective Hurewicz selection. -/
theorem not_projectivelyHurewicz : ¬ ProjectivelyHurewicz (Example hCH) :=
  (isLuzin hCH).not_projectivelyHurewicz (projection right _).1 (projection right _).2

/-- The left-hand choice gives another hereditarily Lindelöf space
whose product with this example is not Lindelöf. -/
theorem not_productivelyLindelof : ¬ ProductivelyLindelof (Example hCH) := by
  have := hereditarilyLindelof left (generic hCH)
  exact fun h ↦ product_not_lindelof _ (isLuzin hCH).not_countable
    (h (Space left (base hCH)) inferInstance)

end TopologyByExample.BooleanLuzin
