/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelTowerGamma
public import TopologyByExample.Theorems.PuncturedCopies
public import TopologyByExample.Spaces.MichaelDiscrete
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# A γ-space without Lindelöf countable power under CH

Delete one finite support in each copy of a Michael modification.
The diagonal with prescribed labels then sees just the isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.MichaelTower

open GammaPair MichaelModification SelectionPrinciples SparseTower

/-- The set is the binary encoding of a sparse tower of length ω₁. -/
def IsFamily (L : Set Bits) : Prop :=
  ∃ (ι : Type) (_ : LinearOrder ι) (_ : WellFoundedLT ι) (x : ι → Set ℕ),
    IsOmegaOneLike ι ∧ #ι = ℵ₁ ∧ IsSparseTower x ∧ L = range (bits ∘ x)

/-- The uncountable part of the chosen tower consists of isolated points. -/
theorem exists_family (hCH : continuum.{0} = aleph 1) :
    ∃ L : Set Bits, OmegaGamma (Space core L) ∧ ¬(isolated core L).Countable ∧ IsFamily L := by
  obtain ⟨ι, lo, wf, hι, he⟩ := exists_omegaOneLike
  obtain ⟨x, hx⟩ := exists_isSparseTower hι (hCH.trans he.symm).le
  refine ⟨range (bits ∘ x), gamma hι hx, fun h ↦ ?_, ⟨ι, lo, wf, x, hι, he, hx, rfl⟩⟩
  have hc := h.image out
  rw [image_isolated] at hc
  have hsub : range (bits ∘ x) ⊆ range (bits ∘ x) \ core := by
    rintro _ ⟨i, rfl⟩
    exact ⟨mem_range_self _, bits_not_mem (hx.infinite i)⟩
  have hle := (hc.mono hsub).le_aleph0
  rw [mk_range_eq _ (bits_injective.comp hx.injective), he] at hle
  exact aleph0_lt_aleph_one.not_ge hle

/-- Binary sequences chosen by the tower theorem. -/
def family (hCH : continuum.{0} = aleph 1) := (exists_family hCH).choose

theorem enumeration : ∃ d : ℕ → core, Surjective d := by
  have : Countable core := (variants_countable (fun _ ↦ false)).to_subtype
  have : Nonempty core := ⟨⟨fun _ ↦ false, Filter.Eventually.of_forall fun _ ↦ rfl⟩⟩
  exact exists_surjective_nat _

variable (hCH : continuum.{0} = aleph 1)

/-- A sequence listing the points with finite supports. -/
def deleted (n : ℕ) : Space core (family hCH) := keep _ (enumeration.choose n)

/-- The disjoint sum after puncturing the copies. -/
abbrev Example := PuncturedCopies.Space (deleted hCH)

theorem remainder : (range (deleted hCH))ᶜ = isolated core (family hCH) := by
  ext p
  change p ∉ range (deleted hCH) ↔ out p ∉ core
  apply not_congr
  constructor
  · rintro ⟨n, rfl⟩
    exact (enumeration.choose n).property
  intro hp
  obtain ⟨n, hn⟩ := enumeration.choose_spec ⟨out p, hp⟩
  exact ⟨n, injective_out (congrArg (fun y : core ↦ y.val) hn)⟩

/-- The γ-property passes to the punctured sum. -/
theorem example_gamma : OmegaGamma (Example hCH) :=
  PuncturedCopies.gamma _ (exists_family hCH).choose_spec.1 metric_diagonal

/-- The deleted points leave an uncountable discrete subspace. -/
theorem example_not_powerfully : ¬PowerfullyLindelof (Example hCH) := by
  intro h
  have : T2Space (Space core (family hCH)) := hausdorff
  have hc := PuncturedCopies.complement _ h
  rw [remainder] at hc
  exact (exists_family hCH).choose_spec.2.1 (hc.countable_of_isDiscrete
    (discrete_of_subset Subset.rfl))

/-- The natural injection into a countable sum of Cantor spaces is continuous. -/
theorem example_submetrizable : SubmetrizableSpace (Example hCH) := by
  let f (p : Example hCH) : ℕ × Bits := (p.val.1, out p.val.2)
  have hf : Continuous f := continuous_subtypeVal.fst.prodMk
    (continuous_out.comp continuous_subtypeVal.snd)
  have hi : Injective f := by
    intro p q he
    have h₁ := congrArg Prod.fst he
    have h₂ := congrArg Prod.snd he
    exact Subtype.ext (Prod.ext h₁ (injective_out h₂))
  exact RealExtension.submetrizableSpace_of_continuous_injective hf hi

/-- Each copy has a local countable base at every point. -/
theorem example_first : FirstCountableTopology (Example hCH) := by
  have : FirstCountableTopology (Space core (family hCH)) := first_countable
  infer_instance
/-- The fibres over the isolated points are disjoint nonempty open sets. -/
theorem example_not_ccc :
    ¬∀ S : Set (Set (Example hCH)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro hc
  let V (p : Space core (family hCH)) := {q : Example hCH | q.val.2 = p}
  have hn (p) (hp : p ∈ isolated core (family hCH)) : (V p).Nonempty := by
    rw [← remainder] at hp
    exact ⟨⟨(0, p), fun h ↦ hp ⟨0, h.symm⟩⟩, rfl⟩
  have hU := hc (V '' isolated core (family hCH))
  refine (exists_family hCH).choose_spec.2.1 (Set.MapsTo.countable_of_injOn
    (mapsTo_image V _) ?_ (hU ?_ ?_))
  · intro p hp q _ he
    obtain ⟨z, hz⟩ := hn p hp
    have hz' : z ∈ V q := he ▸ hz
    exact (show z.val.2 = p from hz).symm.trans hz'
  · rintro _ ⟨p, hp, rfl⟩
    exact ⟨(open_singleton hp).preimage continuous_subtypeVal.snd, hn p hp⟩
  · rintro _ ⟨p, _, rfl⟩ _ ⟨q, _, rfl⟩ hne
    exact disjoint_left.mpr fun z hz hz' ↦ hne (congrArg V
      ((show z.val.2 = p from hz).symm.trans hz'))

/-- In particular the sum is uncountable. -/
theorem example_uncountable : Uncountable (Example hCH) := by
  refine ⟨fun hc ↦ ?_⟩
  exact example_not_ccc hCH countableChainCondition_of_separableSpace

/-- Clopen cylinders and isolated points give zero-dimensionality. -/
theorem example_zero : ZeroDimensionalSpace (Example hCH) := by
  have : ZeroDimensionalSpace (Space core (family hCH)) := zero_dimensional
  exact zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

end TopologyByExample.MichaelTower
