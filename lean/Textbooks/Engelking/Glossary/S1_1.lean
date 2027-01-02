module

-- The glossary and chapters share these imports. Specialized results stay with their chapters.
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Data.Nat.Nth
public import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
public import Mathlib.MeasureTheory.MeasurableSpace.Card
public import Mathlib.Order.DirectedInverseSystem
public import Mathlib.SetTheory.Ordinal.Topology
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.ContinuousMap.StoneWeierstrass
public import Mathlib.Topology.DerivedSet
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Homotopy.Basic
public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.Topology.Instances.Irrational
public import Mathlib.Topology.Instances.Shrink
public import Mathlib.Topology.IsLocalHomeomorph
public import Mathlib.Topology.Maps.Proper.UniversallyClosed
public import Mathlib.Topology.MetricSpace.Contracting
public import Mathlib.Topology.MetricSpace.Ultra.Basic
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.PartitionOfUnity
public import Mathlib.Topology.TietzeExtension
public import Mathlib.Topology.UniformSpace.Ascoli
public import Mathlib.Topology.UniformSpace.Uniformizable

@[expose] public section

/-!
# Glossary for Engelking, Section 1.1 (Topological spaces. Closed sets. Closure. Interior)

Conventions: a topological space is a type `X` with `[TopologicalSpace X]`; subsets are `Set X`;
unindexed families of subsets are `Set (Set X)`.  Item ids refer to `items/1.1.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

section Nbhd

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.D.neighbourhood: `U` is a *neighbourhood* of `x` iff `U` is open and `x ∈ U`.
(Engelking's neighbourhoods are open; Mathlib's `𝓝 x` consists of sets merely containing an
open set around `x`.) -/
def IsNbhd (x : X) (U : Set X) : Prop := IsOpen U ∧ x ∈ U

/-- Engelking 1.1.D.neighbourhood (bridge): a set belongs to Mathlib's `𝓝 x` iff it contains an
Engelking neighbourhood of `x`. -/
theorem mem_nhds_iff_exists_isNbhd {x : X} {S : Set X} :
    S ∈ 𝓝 x ↔ ∃ U, IsNbhd x U ∧ U ⊆ S := by
  rw [mem_nhds_iff]
  exact ⟨fun ⟨t, h1, h2, h3⟩ => ⟨t, ⟨h2, h3⟩, h1⟩, fun ⟨t, ⟨h2, h3⟩, h1⟩ => ⟨t, h1, h2, h3⟩⟩

/-- Engelking 1.1.D.neighbourhood (bridge): an Engelking neighbourhood of `x` lies in `𝓝 x`. -/
theorem IsNbhd.mem_nhds {x : X} {U : Set X} (h : IsNbhd x U) : U ∈ 𝓝 x :=
  h.1.mem_nhds h.2

/-- Engelking 1.1.D.open-iff-neighbourhoods: `V` is open iff every point of `V` has a
neighbourhood contained in `V`. -/
theorem isOpen_iff_forall_exists_isNbhd_subset {V : Set X} :
    IsOpen V ↔ ∀ x ∈ V, ∃ U, IsNbhd x U ∧ U ⊆ V := by
  rw [isOpen_iff_mem_nhds]
  refine forall₂_congr fun x _ => ?_
  exact mem_nhds_iff_exists_isNbhd

end Nbhd

section Base

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.D.base: `B` is a *base* for the topology: `B` consists of open sets and every
non-empty open set is a union of a subfamily of `B`. -/
def IsBase (B : Set (Set X)) : Prop :=
  (∀ U ∈ B, IsOpen U) ∧ ∀ V : Set X, IsOpen V → V.Nonempty → ∃ A ⊆ B, V = ⋃₀ A

/-- Engelking 1.1.D.base (bridge): Engelking's base is exactly Mathlib's `IsTopologicalBasis`. -/
theorem isBase_iff_isTopologicalBasis {B : Set (Set X)} :
    IsBase B ↔ IsTopologicalBasis B := by
  constructor
  · rintro ⟨hopen, h⟩
    refine isTopologicalBasis_of_isOpen_of_nhds hopen ?_
    intro a u ha hu
    obtain ⟨A, hAB, rfl⟩ := h u hu ⟨a, ha⟩
    obtain ⟨v, hvA, hav⟩ := ha
    exact ⟨v, hAB hvA, hav, subset_sUnion_of_mem hvA⟩
  · intro hB
    exact ⟨fun U hU => hB.isOpen hU, fun V hV _ => hB.open_eq_sUnion hV⟩

/-- Engelking 1.1.D.base-characterization: `B` is a base iff it consists of open sets and every
neighbourhood `V` of every point `x` contains some `U ∈ B` with `x ∈ U`. -/
theorem isBase_iff_forall_isNbhd {B : Set (Set X)} :
    IsBase B ↔ (∀ U ∈ B, IsOpen U) ∧ ∀ x V, IsNbhd x V → ∃ U ∈ B, x ∈ U ∧ U ⊆ V := by
  rw [isBase_iff_isTopologicalBasis]
  constructor
  · intro hB
    exact ⟨fun U hU => hB.isOpen hU, fun x V hV => hB.exists_subset_of_mem_open hV.2 hV.1⟩
  · rintro ⟨h1, h2⟩
    exact isTopologicalBasis_of_isOpen_of_nhds h1 fun a u ha hu => h2 a u ⟨hu, ha⟩

/-- Engelking 1.1.D.B1-B2 (B1): every base satisfies (B1). -/
theorem IsBase.B1 {B : Set (Set X)} (hB : IsBase B) {U₁ U₂ : Set X} (h₁ : U₁ ∈ B) (h₂ : U₂ ∈ B)
    {x : X} (hx : x ∈ U₁ ∩ U₂) : ∃ U ∈ B, x ∈ U ∧ U ⊆ U₁ ∩ U₂ :=
  (isBase_iff_isTopologicalBasis.1 hB).exists_subset_inter U₁ h₁ U₂ h₂ x hx

/-- Engelking 1.1.D.B1-B2 (B2): every base covers the space. -/
theorem IsBase.B2 {B : Set (Set X)} (hB : IsBase B) (x : X) : ∃ U ∈ B, x ∈ U := by
  have := (isBase_iff_isTopologicalBasis.1 hB).sUnion_eq
  have hx : x ∈ ⋃₀ B := this ▸ mem_univ x
  simpa using hx

/-- Engelking 1.1.D.weight: the *weight* `w(X)`, the least cardinality of a base. -/
noncomputable def weight (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ | ∃ B : Set (Set X), IsBase B ∧ κ = Cardinal.mk B}

/-- The family of all open sets is a base (so the set defining the weight is non-empty). -/
theorem isBase_isOpen : IsBase {U : Set X | IsOpen U} :=
  isBase_iff_isTopologicalBasis.2 isTopologicalBasis_opens

/-- Engelking 1.1.D.weight: the weight is attained by some base. -/
theorem exists_isBase_mk_eq_weight : ∃ B : Set (Set X), IsBase B ∧ Cardinal.mk B = weight X := by
  have h : weight X ∈ {κ | ∃ B : Set (Set X), IsBase B ∧ κ = Cardinal.mk B} :=
    csInf_mem ⟨_, _, isBase_isOpen, rfl⟩
  obtain ⟨B, hB, e⟩ := h
  exact ⟨B, hB, e.symm⟩

/-- Engelking 1.1.D.weight: `w(X) ≤ |B|` for every base `B`. -/
theorem weight_le_mk {B : Set (Set X)} (hB : IsBase B) : weight X ≤ Cardinal.mk B :=
  csInf_le' ⟨B, hB, rfl⟩

/-- Engelking 1.1.D.weight, used in 1.1.14/1.1.15: `w(X) ≤ m` iff some base has cardinality
at most `m`. -/
theorem weight_le_iff {m : Cardinal.{u}} :
    weight X ≤ m ↔ ∃ B : Set (Set X), IsBase B ∧ Cardinal.mk B ≤ m := by
  constructor
  · intro h
    obtain ⟨B, hB, e⟩ := exists_isBase_mk_eq_weight (X := X)
    exact ⟨B, hB, e ▸ h⟩
  · rintro ⟨B, hB, h⟩
    exact (weight_le_mk hB).trans h

/-- Engelking 1.1.D.second-countable: `X` satisfies the second axiom of countability
iff `w(X) ≤ ℵ₀`. -/
def SecondCountable (X : Type u) [TopologicalSpace X] : Prop := weight X ≤ Cardinal.aleph0

/-- Engelking 1.1.D.second-countable (bridge): Engelking's second-countability is Mathlib's
`SecondCountableTopology`. -/
theorem secondCountable_iff : SecondCountable X ↔ SecondCountableTopology X := by
  unfold SecondCountable
  rw [weight_le_iff]
  constructor
  · rintro ⟨B, hB, h⟩
    exact (isBase_iff_isTopologicalBasis.1 hB).secondCountableTopology
      (Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 h))
  · intro h
    obtain ⟨b, hb, -, hbb⟩ := exists_countable_basis X
    exact ⟨b, isBase_iff_isTopologicalBasis.2 hbb, Cardinal.mk_le_aleph0_iff.2 hb.to_subtype⟩

/-- Engelking 1.1.D.subbase (auxiliary): the family of all *non-empty* finite intersections
`U₁ ∩ … ∩ U_k` (`k ≥ 1`) of members of `P`. -/
def finiteIntersections (P : Set (Set X)) : Set (Set X) :=
  {V | ∃ F : Finset (Set X), F.Nonempty ∧ (↑F : Set (Set X)) ⊆ P ∧ V = ⋂₀ (↑F : Set (Set X))}

/-- Engelking 1.1.D.subbase: `P` is a *subbase* if its members are open and the family of all
finite intersections `U₁ ∩ … ∩ U_k` (`k ≥ 1`) of members of `P` is a base. -/
def IsSubbase (P : Set (Set X)) : Prop :=
  (∀ U ∈ P, IsOpen U) ∧ IsBase (finiteIntersections P)

/-- Engelking 1.1.D.subbase (bridge): `P` is a subbase iff it consists of open sets, generates the
topology (`TopologicalSpace.generateFrom`), and covers `X`.  The covering clause is needed because
Engelking only allows intersections with `k ≥ 1` factors (the empty intersection is not `X` here);
a generating family that does not cover `X` is a Mathlib sub-basis but not an Engelking subbase. -/
theorem isSubbase_iff {P : Set (Set X)} :
    IsSubbase P ↔ (∀ U ∈ P, IsOpen U) ∧ (inferInstance : TopologicalSpace X) = generateFrom P
      ∧ ⋃₀ P = univ := by
  constructor
  · rintro ⟨hP, hB⟩
    have hB' := isBase_iff_isTopologicalBasis.1 hB
    refine ⟨hP, le_antisymm (le_generateFrom hP) ?_, ?_⟩
    · have h2 : generateFrom P ≤ generateFrom (finiteIntersections P) := by
        refine le_generateFrom fun V hV => ?_
        obtain ⟨F, -, hFP, rfl⟩ : ∃ F : Finset (Set X), F.Nonempty ∧ (↑F : Set (Set X)) ⊆ P ∧
            V = ⋂₀ (↑F : Set (Set X)) := hV
        exact @Set.Finite.isOpen_sInter _ (generateFrom P) _ F.finite_toSet
          fun s hs => GenerateOpen.basic _ (hFP hs)
      exact hB'.eq_generateFrom ▸ h2
    · refine eq_univ_of_forall fun x => ?_
      have hx : x ∈ ⋃₀ finiteIntersections P := hB'.sUnion_eq ▸ mem_univ x
      obtain ⟨V, ⟨F, hFne, hFP, rfl⟩, hxV⟩ := hx
      obtain ⟨p, hp⟩ := hFne
      exact ⟨p, hFP hp, hxV p hp⟩
  · rintro ⟨hP, hgen, hcov⟩
    refine ⟨hP, isBase_iff_isTopologicalBasis.2 ?_⟩
    have hbas := isTopologicalBasis_of_subbasis hgen
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨F, -, hFP, rfl⟩
      exact (F.finite_toSet.isOpen_sInter) fun s hs => hP s (hFP hs)
    · intro a u ha hu
      obtain ⟨v, ⟨f, ⟨hf, hfP⟩, rfl⟩, hav, hvu⟩ := hbas.exists_subset_of_mem_open ha hu
      by_cases hfe : f.Nonempty
      · refine ⟨⋂₀ f, ⟨hf.toFinset, by simpa using hfe, by simpa using hfP, by simp⟩, hav, hvu⟩
      · rw [not_nonempty_iff_eq_empty] at hfe
        subst hfe
        obtain ⟨p, hpP, hap⟩ : a ∈ ⋃₀ P := hcov ▸ mem_univ a
        refine ⟨p, ⟨{p}, by simp, by simpa using hpP, by simp⟩, hap, ?_⟩
        intro y _
        exact hvu (by simp)

/-- Engelking 1.1.D.base-at-point: `B` is a *base at `x`* if it is a family of neighbourhoods
of `x` such that every neighbourhood `V` of `x` contains some `U ∈ B` (with `x ∈ U`). -/
def IsBaseAt (x : X) (B : Set (Set X)) : Prop :=
  (∀ U ∈ B, IsNbhd x U) ∧ ∀ V, IsNbhd x V → ∃ U ∈ B, x ∈ U ∧ U ⊆ V

/-- Engelking 1.1.D.base-at-point (bridge): `B` is a base at `x` iff its members are open sets
containing `x` and it is a filter basis of Mathlib's `𝓝 x`. -/
theorem isBaseAt_iff {x : X} {B : Set (Set X)} :
    IsBaseAt x B ↔ (∀ U ∈ B, IsNbhd x U) ∧ (𝓝 x).HasBasis (fun U => U ∈ B) id := by
  refine and_congr_right fun hB => ?_
  rw [hasBasis_iff]
  constructor
  · intro h S
    rw [mem_nhds_iff_exists_isNbhd]
    constructor
    · rintro ⟨V, hV, hVS⟩
      obtain ⟨U, hU, -, hUV⟩ := h V hV
      exact ⟨U, hU, hUV.trans hVS⟩
    · rintro ⟨U, hU, hUS⟩
      exact ⟨U, hB U hU, hUS⟩
  · intro h V hV
    obtain ⟨U, hU, hUV⟩ := (h V).1 hV.mem_nhds
    exact ⟨U, hU, (hB U hU).2, hUV⟩

/-- Engelking 1.1.D.base-at-point-facts: for a base `B`, the members of `B` containing `x`
form a base at `x`. -/
theorem IsBase.isBaseAt {B : Set (Set X)} (hB : IsBase B) (x : X) :
    IsBaseAt x {U | U ∈ B ∧ x ∈ U} := by
  rw [isBase_iff_forall_isNbhd] at hB
  refine ⟨fun U hU => ⟨hB.1 U hU.1, hU.2⟩, fun V hV => ?_⟩
  obtain ⟨U, hU, hxU, hUV⟩ := hB.2 x V hV
  exact ⟨U, ⟨hU, hxU⟩, hxU, hUV⟩

/-- Engelking 1.1.D.base-at-point-facts: a union of bases at the points is a base. -/
theorem isBase_iUnion_of_isBaseAt {B : X → Set (Set X)} (h : ∀ x, IsBaseAt x (B x)) :
    IsBase (⋃ x, B x) := by
  rw [isBase_iff_forall_isNbhd]
  refine ⟨fun U hU => ?_, fun x V hV => ?_⟩
  · obtain ⟨y, hy⟩ := mem_iUnion.1 hU
    exact ((h y).1 U hy).1
  · obtain ⟨U, hU, hxU, hUV⟩ := (h x).2 V hV
    exact ⟨U, mem_iUnion.2 ⟨x, hU⟩, hxU, hUV⟩

/-- Engelking 1.1.D.character-point: the *character* `χ(x, X)` of a point, the least cardinality
of a base at `x`. -/
noncomputable def charAt (x : X) : Cardinal.{u} :=
  sInf {κ | ∃ B : Set (Set X), IsBaseAt x B ∧ κ = Cardinal.mk B}

/-- The family of all neighbourhoods of `x` is a base at `x`. -/
theorem isBaseAt_isNbhd (x : X) : IsBaseAt x {U | IsNbhd x U} :=
  ⟨fun _ h => h, fun V hV => ⟨V, hV, hV.2, subset_rfl⟩⟩

/-- Engelking 1.1.D.character-point: the character is attained by some base at `x`. -/
theorem exists_isBaseAt_mk_eq_charAt (x : X) :
    ∃ B : Set (Set X), IsBaseAt x B ∧ Cardinal.mk B = charAt x := by
  have h : charAt x ∈ {κ | ∃ B : Set (Set X), IsBaseAt x B ∧ κ = Cardinal.mk B} :=
    csInf_mem ⟨_, _, isBaseAt_isNbhd x, rfl⟩
  obtain ⟨B, hB, e⟩ := h
  exact ⟨B, hB, e.symm⟩

/-- Engelking 1.1.D.character-point: `χ(x,X) ≤ |B|` for every base `B` at `x`. -/
theorem charAt_le_mk {x : X} {B : Set (Set X)} (hB : IsBaseAt x B) : charAt x ≤ Cardinal.mk B :=
  csInf_le' ⟨B, hB, rfl⟩

/-- Engelking 1.1.D.character-point: `χ(x,X) ≤ m` iff some base at `x` has cardinality `≤ m`. -/
theorem charAt_le_iff {x : X} {m : Cardinal.{u}} :
    charAt x ≤ m ↔ ∃ B : Set (Set X), IsBaseAt x B ∧ Cardinal.mk B ≤ m := by
  constructor
  · intro h
    obtain ⟨B, hB, e⟩ := exists_isBaseAt_mk_eq_charAt x
    exact ⟨B, hB, e ▸ h⟩
  · rintro ⟨B, hB, h⟩
    exact (charAt_le_mk hB).trans h

/-- Engelking 1.1.D.character-space: the *character* `χ(X)` of the space, the supremum of the
characters of its points. -/
noncomputable def character (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  ⨆ x : X, charAt x

/-- Engelking 1.1.D.character-space: `χ(x,X) ≤ χ(X)`. -/
theorem charAt_le_character (x : X) : charAt x ≤ character X :=
  le_ciSup Cardinal.bddAbove_of_small x

/-- Engelking 1.1.D.character-space: `χ(X) ≤ m` iff `χ(x,X) ≤ m` for all points `x`. -/
theorem character_le_iff {m : Cardinal.{u}} : character X ≤ m ↔ ∀ x : X, charAt x ≤ m := by
  constructor
  · exact fun h x => (charAt_le_character x).trans h
  · intro h
    exact ciSup_le' h

/-- Engelking 1.1.D.first-countable: the space satisfies the first axiom of countability
iff `χ(X) ≤ ℵ₀`. -/
def FirstCountable (X : Type u) [TopologicalSpace X] : Prop := character X ≤ Cardinal.aleph0

/-- Engelking 1.1.D.first-countable (bridge): Engelking's first-countability is Mathlib's
`FirstCountableTopology`. -/
theorem firstCountable_iff : FirstCountable X ↔ FirstCountableTopology X := by
  unfold FirstCountable
  rw [character_le_iff]
  constructor
  · intro h
    refine ⟨fun x => ?_⟩
    obtain ⟨B, hB, hc⟩ := charAt_le_iff.1 (h x)
    have hBc : B.Countable := Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hc)
    exact HasCountableBasis.isCountablyGenerated ⟨(isBaseAt_iff.1 hB).2, hBc⟩
  · intro h x
    obtain ⟨u, hu⟩ := (𝓝 x).exists_antitone_basis
    refine charAt_le_iff.2 ⟨range fun n => interior (u n), ⟨?_, ?_⟩, ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 (hu.mem n)⟩
    · intro V hV
      obtain ⟨n, -, hn⟩ := hu.toHasBasis.mem_iff.1 (hV.mem_nhds)
      exact ⟨interior (u n), ⟨n, rfl⟩, mem_interior_iff_mem_nhds.2 (hu.mem n),
        interior_subset.trans hn⟩
    · exact Cardinal.mk_le_aleph0_iff.2 (Set.countable_range _).to_subtype

/-- Engelking 1.1.D.neighbourhood-system: a *neighbourhood system* assigns to every point `x` a
base `B x` at `x`. -/
def IsNbhdSystem (B : X → Set (Set X)) : Prop := ∀ x, IsBaseAt x (B x)

/-- Engelking 1.1.D.BP1-BP3 (BP1). -/
theorem IsNbhdSystem.BP1 {B : X → Set (Set X)} (h : IsNbhdSystem B) (x : X) :
    (B x).Nonempty ∧ ∀ U ∈ B x, x ∈ U := by
  refine ⟨?_, fun U hU => ((h x).1 U hU).2⟩
  obtain ⟨U, hU, -⟩ := (h x).2 univ ⟨isOpen_univ, mem_univ x⟩
  exact ⟨U, hU⟩

/-- Engelking 1.1.D.BP1-BP3 (BP2). -/
theorem IsNbhdSystem.BP2 {B : X → Set (Set X)} (h : IsNbhdSystem B) {x y : X} {U : Set X}
    (hx : x ∈ U) (hU : U ∈ B y) : ∃ V ∈ B x, V ⊆ U := by
  obtain ⟨V, hV, -, hVU⟩ := (h x).2 U ⟨((h y).1 U hU).1, hx⟩
  exact ⟨V, hV, hVU⟩

/-- Engelking 1.1.D.BP1-BP3 (BP3). -/
theorem IsNbhdSystem.BP3 {B : X → Set (Set X)} (h : IsNbhdSystem B) {x : X} {U₁ U₂ : Set X}
    (h₁ : U₁ ∈ B x) (h₂ : U₂ ∈ B x) : ∃ U ∈ B x, U ⊆ U₁ ∩ U₂ := by
  have a := (h x).1 U₁ h₁
  have b := (h x).1 U₂ h₂
  obtain ⟨U, hU, -, hUV⟩ := (h x).2 (U₁ ∩ U₂) ⟨a.1.inter b.1, a.2, b.2⟩
  exact ⟨U, hU, hUV⟩

end Base

section Closure

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.D.closure: Mathlib's `closure A` is literally the intersection of all closed
sets containing `A`. -/
theorem closure_eq_sInter_closed (A : Set X) :
    closure A = ⋂₀ {F | IsClosed F ∧ A ⊆ F} := rfl

/-- Engelking 1.1.D.interior: Mathlib's `interior A` is literally the union of all open sets
contained in `A`. -/
theorem interior_eq_sUnion_open (A : Set X) :
    interior A = ⋃₀ {U | IsOpen U ∧ U ⊆ A} := rfl

/-- Engelking 1.1.1 (i)⇔(ii), in Engelking's neighbourhood language: `x ∈ closure A` iff every
neighbourhood of `x` meets `A`. -/
theorem mem_closure_iff_forall_isNbhd {x : X} {A : Set X} :
    x ∈ closure A ↔ ∀ U, IsNbhd x U → (U ∩ A).Nonempty :=
  ⟨fun h U hU => mem_closure_iff.1 h U hU.1 hU.2, fun h => mem_closure_iff.2 fun o ho hx => h o ⟨ho, hx⟩⟩

/-- Engelking 1.1.4, in neighbourhood language: `x ∈ interior A` iff some neighbourhood of `x`
is contained in `A`. -/
theorem mem_interior_iff_exists_isNbhd {x : X} {A : Set X} :
    x ∈ interior A ↔ ∃ U, IsNbhd x U ∧ U ⊆ A := by
  rw [mem_interior]
  exact ⟨fun ⟨t, h1, h2, h3⟩ => ⟨t, ⟨h2, h3⟩, h1⟩, fun ⟨t, ⟨h2, h3⟩, h1⟩ => ⟨t, h1, h2, h3⟩⟩

/-- Engelking 1.1.D.open-domain: `U` is an *open domain* if `U = Int (cl U)`. -/
def IsOpenDomain (U : Set X) : Prop := U = interior (closure U)

/-- Engelking 1.1.D.closed-domain: `A` is a *closed domain* if `A = cl (Int A)`. -/
def IsClosedDomain (A : Set X) : Prop := A = closure (interior A)

/-- Engelking 1.1.Ex.C-e: a set is a closed domain iff its complement is an open domain. -/
theorem isClosedDomain_iff_isOpenDomain_compl {A : Set X} :
    IsClosedDomain A ↔ IsOpenDomain Aᶜ := by
  unfold IsClosedDomain IsOpenDomain
  rw [closure_compl, interior_compl]
  constructor
  · intro h; exact congrArg compl h
  · intro h; simpa using congrArg compl h

end Closure

section Families

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.D.locally-finite: an indexed family `{A_s}_{s ∈ S}` is *locally finite* if every
point has a neighbourhood meeting `A_s` for only finitely many indices `s`. -/
def LocallyFiniteFamily {S : Type*} (A : S → Set X) : Prop :=
  ∀ x : X, ∃ U, IsNbhd x U ∧ {s | (U ∩ A s).Nonempty}.Finite

/-- Engelking 1.1.D.locally-finite (bridge): same as Mathlib's `LocallyFinite`. -/
theorem locallyFiniteFamily_iff {S : Type*} {A : S → Set X} :
    LocallyFiniteFamily A ↔ LocallyFinite A := by
  constructor
  · intro h x
    obtain ⟨U, hU, hfin⟩ := h x
    exact ⟨U, hU.mem_nhds, by simpa [inter_comm] using hfin⟩
  · intro h x
    obtain ⟨t, ht, hfin⟩ := h x
    refine ⟨interior t, ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 ht⟩, ?_⟩
    refine hfin.subset fun s ⟨y, hy1, hy2⟩ => ⟨y, hy2, interior_subset hy1⟩

/-- Engelking 1.1.D.discrete-family: an indexed family `{A_s}_{s ∈ S}` is *discrete* if every point
has a neighbourhood meeting `A_s` for at most one index `s`.  (Counting is by index, not by set:
a family listing the same non-empty set twice is not discrete.) -/
def DiscreteFamily {S : Type*} (A : S → Set X) : Prop :=
  ∀ x : X, ∃ U, IsNbhd x U ∧ {s | (U ∩ A s).Nonempty}.Subsingleton

/-- Engelking 1.1.D.discrete-finite-locally-finite: discrete families are locally finite. -/
theorem DiscreteFamily.locallyFinite {S : Type*} {A : S → Set X} (h : DiscreteFamily A) :
    LocallyFiniteFamily A := fun x => by
  obtain ⟨U, hU, hs⟩ := h x
  exact ⟨U, hU, hs.finite⟩

/-- Engelking 1.1.D.locally-finite, for an unindexed family `𝓕 : Set (Set X)` (indexed by itself). -/
def LocallyFiniteSet (𝓕 : Set (Set X)) : Prop := LocallyFiniteFamily (fun A : 𝓕 => (A : Set X))

/-- Engelking 1.1.D.discrete-family, for an unindexed family `𝓕 : Set (Set X)`. -/
def DiscreteSet (𝓕 : Set (Set X)) : Prop := DiscreteFamily (fun A : 𝓕 => (A : Set X))

/-- Engelking 1.1.D.discrete-finite-locally-finite: any finite family (indexed by a finite type)
is locally finite. -/
theorem locallyFiniteFamily_of_finite {S : Type*} [Finite S] (A : S → Set X) :
    LocallyFiniteFamily A := fun x =>
  ⟨univ, ⟨isOpen_univ, mem_univ x⟩, Set.toFinite _⟩

end Families

section Topologies

variable {X : Type u}

/-- Engelking 1.1.D.finer-coarser: `O₁` is *finer* than `O₂` if every `O₂`-open set is `O₁`-open. -/
def Finer (O₁ O₂ : TopologicalSpace X) : Prop := ∀ U : Set X, IsOpen[O₂] U → IsOpen[O₁] U

/-- Engelking 1.1.D.finer-coarser (bridge): `O₁` is finer than `O₂` iff `O₁ ≤ O₂` in Mathlib's
order on topologies (Mathlib's order has finer = smaller). -/
theorem finer_iff_le {O₁ O₂ : TopologicalSpace X} : Finer O₁ O₂ ↔ O₁ ≤ O₂ :=
  TopologicalSpace.le_def.symm

/-- Engelking 1.1.D.incomparable-topologies: neither topology is finer than the other. -/
def Incomparable (O₁ O₂ : TopologicalSpace X) : Prop := ¬ Finer O₁ O₂ ∧ ¬ Finer O₂ O₁

/-- Engelking 1.1.D.incomparable-topologies (bridge). -/
theorem incomparable_iff {O₁ O₂ : TopologicalSpace X} :
    Incomparable O₁ O₂ ↔ ¬ O₁ ≤ O₂ ∧ ¬ O₂ ≤ O₁ := by
  unfold Incomparable
  rw [finer_iff_le, finer_iff_le]

/-- Engelking 1.1.D.discrete-space / 1.1.7: every set is open in Mathlib's `⊥` topology. -/
theorem isOpen_bot (U : Set X) : IsOpen[(⊥ : TopologicalSpace X)] U := trivial

/-- Engelking 1.1.D.discrete-finest: the discrete topology is `⊥`, the finest one. -/
theorem finer_bot (O : TopologicalSpace X) : Finer ⊥ O := finer_iff_le.2 bot_le

/-- Engelking 1.1.D.anti-discrete: open sets of the anti-discrete topology `⊤` are `∅` and `X`. -/
theorem isOpen_top_iff (U : Set X) : IsOpen[(⊤ : TopologicalSpace X)] U ↔ U = ∅ ∨ U = univ :=
  TopologicalSpace.isOpen_top_iff U

/-- Engelking 1.1.D.anti-discrete: the anti-discrete topology `⊤` is the coarsest one. -/
theorem finer_top (O : TopologicalSpace X) : Finer O ⊤ := finer_iff_le.2 le_top

/-- Engelking 1.1.8: for a point `x₀`, the topology whose open sets are the sets not containing
`x₀` together with the sets of finite complement. -/
@[instance_reducible]
def cofiniteAtPoint (x₀ : X) : TopologicalSpace X where
  IsOpen U := x₀ ∉ U ∨ Uᶜ.Finite
  isOpen_univ := Or.inr (by simp)
  isOpen_inter U V hU hV := by
    rcases hU with hU | hU
    · exact Or.inl fun h => hU h.1
    · rcases hV with hV | hV
      · exact Or.inl fun h => hV h.2
      · exact Or.inr (by rw [compl_inter]; exact hU.union hV)
  isOpen_sUnion 𝒜 h := by
    by_cases hall : ∀ U ∈ 𝒜, x₀ ∉ U
    · exact Or.inl fun ⟨U, hU, hx⟩ => hall U hU hx
    · push Not at hall
      obtain ⟨U, hU, hx⟩ := hall
      rcases h U hU with h' | h'
      · exact absurd hx h'
      · exact Or.inr (h'.subset (compl_subset_compl.2 (subset_sUnion_of_mem hU)))

/-- Engelking 1.1.8: characterisation of the open sets of `cofiniteAtPoint x₀`. -/
theorem isOpen_cofiniteAtPoint_iff (x₀ : X) (U : Set X) :
    IsOpen[cofiniteAtPoint x₀] U ↔ x₀ ∉ U ∨ Uᶜ.Finite := Iff.rfl

end Topologies

section Real

/-- Engelking 1.1.9 / 1.1.D.natural-topology-R (bridge): the natural topology on `ℝ` is Mathlib's
standard topology; its open sets are those `U` with an `ε`-interval around each of their points. -/
theorem isOpen_real_iff (U : Set ℝ) :
    IsOpen U ↔ ∀ x ∈ U, ∃ ε > 0, Ioo (x - ε) (x + ε) ⊆ U := by
  rw [Metric.isOpen_iff]
  refine forall₂_congr fun x _ => ?_
  simp only [Real.ball_eq_Ioo]

/-- Engelking 1.1.10 / 1.1.D.natural-topology-I (bridge): the natural topology on `I = [0,1]` is
Mathlib's topology on `unitInterval`; its open sets are the traces `I ∩ U` of open `U ⊆ ℝ`. -/
theorem isOpen_unitInterval_iff (W : Set unitInterval) :
    IsOpen W ↔ ∃ U : Set ℝ, IsOpen U ∧ Subtype.val ⁻¹' U = W :=
  isOpen_induced_iff

end Real

end Engelking

end
