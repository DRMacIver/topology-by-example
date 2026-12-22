/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinalFibres
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.SparseTwin008

/-!
# Cardinal bounds for ordinals with indiscrete fibres

Each basis contains every principal segment. Their cardinalities measure
local finiteness and local countability, while their number measures weight.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ
open Ordinal hiding univ

namespace TopologyByExample.OrdinalFibres

universe u

variable {a : Ordinal.{u}} {F : LowerOrdinal a → Type u}

@[simp] theorem mem_segment {i : LowerOrdinal a} {x : OrdinalFibres F} :
    x ∈ segment F i ↔ index x ≤ i := Iff.rfl

/-- A segment is the union of all levels through its last index. -/
theorem segment_eq_iUnion (i : LowerOrdinal a) :
    segment F i = ⋃ j ∈ Iic i, range (point (F := F) j) := by
  ext x
  simp only [range_point, mem_iUnion, mem_ofPred_eq, exists_prop, mem_segment, mem_Iic]
  exact ⟨fun h ↦ ⟨index x, h, rfl⟩, fun ⟨_, h, e⟩ ↦ e.symm ▸ h⟩

/-- The principal segments are a topological basis. -/
theorem segment_basis (F : LowerOrdinal a → Type u) :
    IsTopologicalBasis (range (segment F)) := by
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨i, rfl⟩
    exact isOpen_segment i
  intro x U hx ho
  exact ⟨_, mem_range_self (index x), mem_segment.mpr le_rfl,
    mem_nhds_iff.mp (ho.mem_nhds hx)⟩

variable [∀ i, Nonempty (F i)]

/-- Distinct levels give distinct principal segments. -/
theorem segment_injective : Function.Injective (segment F) := by
  intro i j he
  have h (i : LowerOrdinal a) : index '' segment F i = Iic i :=
    image_preimage_eq _ surjective
  exact Iic_injective ((h i).symm.trans ((congrArg (image index) he).trans (h j)))

/-- Every basis contains the principal segments. -/
theorem segment_mem_basis {B : Set (Set (OrdinalFibres F))} (hb : IsTopologicalBasis B)
    (i : LowerOrdinal a) : segment F i ∈ B := by
  obtain ⟨V, hv, hx, hs⟩ := hb.exists_subset_of_mem_open
    (show representative F i ∈ segment F i from mem_segment.mpr le_rfl) (isOpen_segment i)
  have he : V = segment F i := hs.antisymm (mem_nhds_iff.mp ((hb.isOpen hv).mem_nhds hx))
  exact he ▸ hv

/-- The least cardinality of a basis is the number of levels. -/
theorem basis_bound {B : Set (Set (OrdinalFibres F))} (hb : IsTopologicalBasis B) :
    a.card ≤ #B := by
  rw [← LowerOrdinal.cardinality]
  exact mk_le_of_injective (f := fun i ↦ (⟨segment F i, segment_mem_basis hb i⟩ : B))
    fun _ _ he ↦ segment_injective (congrArg Subtype.val he)

/-- The number of levels determines whether the weight is at most continuum. -/
theorem weight_iff : WeightAtMostContinuum (OrdinalFibres F) ↔ a.card ≤ 𝔠 := by
  constructor
  · rintro ⟨B, hb, hs⟩
    exact (basis_bound hb).trans hs
  intro h
  exact ⟨_, segment_basis F, mk_range_le.trans ((LowerOrdinal.cardinality a).trans_le h)⟩

/-- Second countability is equivalent to countably many levels. -/
theorem secondCountable_iff : SecondCountableTopology (OrdinalFibres F) ↔ a.card ≤ ℵ₀ := by
  constructor
  · intro h
    obtain ⟨B, hc, -, hb⟩ := exists_countable_basis (OrdinalFibres F)
    exact (basis_bound hb).trans (mk_le_aleph0_iff.mpr hc.to_subtype)
  intro h
  have : Countable (LowerOrdinal a) := mk_le_aleph0_iff.mp ((LowerOrdinal.cardinality a).trans_le h)
  exact (segment_basis F).secondCountableTopology (countable_range _)

/-- There are finitely many open sets exactly when there are finitely many levels. -/
theorem finiteOpens_iff : Finite (Opens (OrdinalFibres F)) ↔ a.card < ℵ₀ := by
  rw [← LowerOrdinal.cardinality, mk_lt_aleph0_iff]
  constructor
  · intro h
    exact Finite.of_injective (fun i ↦
      (⟨segment F i, isOpen_segment i⟩ : Opens (OrdinalFibres F))) fun _ _ he ↦
        segment_injective (congrArg (fun U : Opens (OrdinalFibres F) ↦ U.carrier) he)
  intro h
  apply Finite.of_injective (fun U : Opens (OrdinalFibres F) ↦ representative F ⁻¹' (U : Set _))
  intro U V he
  apply SetLike.ext
  intro x
  have hi : Inseparable x (representative F (index x)) := inseparable_iff.mpr rfl
  exact (hi.mem_open_iff U.isOpen).trans
    ((Set.ext_iff.mp he (index x)).trans (hi.mem_open_iff V.isOpen).symm)

/-- The whole space is finite precisely when there are finitely many
levels, each of them finite. -/
theorem finite_iff :
    Finite (OrdinalFibres F) ↔ a.card < ℵ₀ ∧ ∀ i, Finite (F i) := by
  rw [← LowerOrdinal.cardinality, mk_lt_aleph0_iff]
  constructor
  · intro h
    exact ⟨Finite.of_surjective _ (surjective (F := F)),
      fun i ↦ Finite.of_injective _ (point_injective i)⟩
  rintro ⟨h, hf⟩
  exact inferInstanceAs (Finite (Σ i, F i))

/-- An infinite cardinal bounds the whole space exactly when it bounds the
index ordinal and every single fibre. -/
theorem cardinality_le_iff {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) :
    #(OrdinalFibres F) ≤ κ ↔ a.card ≤ κ ∧ ∀ i, #(F i) ≤ κ := by
  rw [← LowerOrdinal.cardinality]
  constructor
  · intro h
    exact ⟨(mk_le_of_surjective surjective).trans h,
      fun i ↦ (mk_le_of_injective (point_injective i)).trans h⟩
  rintro ⟨ha, hf⟩
  rw [cardinality]
  exact (sum_le_mk_mul_iSup _).trans
    ((mul_le_mul' ha (ciSup_le' hf)).trans_eq (Cardinal.mul_eq_self hκ))

/-- A neighbourhood at a level projects onto a neighbourhood of that level. -/
private theorem image_mem_nhds {i : LowerOrdinal a} {U : Set (OrdinalFibres F)}
    (hu : U ∈ 𝓝 (representative F i)) : index '' U ∈ 𝓝 i := by
  rw [Topology.IsLowerSet.nhds_eq_principal_Iic, Filter.mem_principal]
  exact fun j hj ↦ ⟨representative F j, mem_nhds_iff.mp hu hj, rfl⟩

/-- Local finiteness requires finitely many predecessors at each index
and finite fibres. -/
theorem locallyFinite_iff :
    LocallyFiniteSpace (OrdinalFibres F) ↔ a ≤ ω ∧ ∀ i, Finite (F i) := by
  rw [← LowerOrdinal.locallyFinite_iff]
  constructor
  · intro h
    constructor
    · refine ⟨fun i ↦ ?_⟩
      obtain ⟨U, hu, hf⟩ := h.out (representative F i)
      exact ⟨_, image_mem_nhds hu, hf.image _⟩
    intro i
    obtain ⟨U, hu, hf⟩ := h.out (representative F i)
    exact (finite_range_iff (point_injective i)).mp (hf.subset
      (range_subset_iff.mpr fun _ ↦ mem_nhds_iff.mp hu (mem_segment.mpr le_rfl)))
  rintro ⟨h, hf⟩
  refine ⟨fun x ↦ ⟨segment F (index x), mem_nhds_iff.mpr subset_rfl, ?_⟩⟩
  obtain ⟨U, hu, hU⟩ := h.out (index x)
  rw [Topology.IsLowerSet.nhds_eq_principal_Iic, Filter.mem_principal] at hu
  rw [segment_eq_iUnion]
  exact (hU.subset hu).biUnion fun _ _ ↦ finite_range _

/-- Local countability requires countably many predecessors at each index
and countable fibres. -/
theorem locallyCountable_iff :
    LocallyCountableSpace (OrdinalFibres F) ↔ a ≤ ω₁ ∧ ∀ i, Countable (F i) := by
  rw [← LowerOrdinal.locallyCountable_iff]
  constructor
  · intro h
    constructor
    · refine ⟨fun i ↦ ?_⟩
      obtain ⟨U, hu, hc⟩ := h.out (representative F i)
      exact ⟨_, image_mem_nhds hu, hc.image _⟩
    intro i
    obtain ⟨U, hu, hc⟩ := h.out (representative F i)
    exact countable_univ_iff.mp ((hc.preimage (point_injective i)).mono
      fun v _ ↦ mem_nhds_iff.mp hu ((mem_segment (x := point i v)).mpr le_rfl))
  rintro ⟨h, hc⟩
  refine ⟨fun x ↦ ⟨segment F (index x), mem_nhds_iff.mpr subset_rfl, ?_⟩⟩
  obtain ⟨U, hu, hU⟩ := h.out (index x)
  rw [Topology.IsLowerSet.nhds_eq_principal_Iic, Filter.mem_principal] at hu
  rw [segment_eq_iUnion]
  exact (hU.mono hu).biUnion fun _ _ ↦ countable_range _

/-- The topology, its Kolmogorov quotient and the two covering conditions. -/
theorem topology :
    ArtinianSpace (OrdinalFibres F) ∧ HereditarilyConnectedSpace (OrdinalFibres F) ∧
      Nonempty (SeparationQuotient (OrdinalFibres F) ≃ₜ LowerOrdinal a) ∧
      (T0Space (OrdinalFibres F) ↔ ∀ i, Subsingleton (F i)) ∧
      (CompactSpace (OrdinalFibres F) ↔ a.cof < ℵ₀) ∧
      (LindelofSpace (OrdinalFibres F) ↔ a.cof ≤ ℵ₀) :=
  ⟨inferInstance, inferInstance, ⟨quotientHomeomorph⟩, t0_iff, compact_iff, lindelof_iff⟩

/-- Cardinality and local size bounds in terms of the ordinal and the fibre sizes. -/
theorem sizes :
    #(OrdinalFibres F) = (Cardinal.sum fun i ↦ #(F i)) ∧
      (∀ κ : Cardinal.{u}, ℵ₀ ≤ κ →
        (#(OrdinalFibres F) ≤ κ ↔ a.card ≤ κ ∧ ∀ i, #(F i) ≤ κ)) ∧
      (Finite (OrdinalFibres F) ↔ a.card < ℵ₀ ∧ ∀ i, Finite (F i)) ∧
      (LocallyFiniteSpace (OrdinalFibres F) ↔ a ≤ ω ∧ ∀ i, Finite (F i)) ∧
      (LocallyCountableSpace (OrdinalFibres F) ↔ a ≤ ω₁ ∧ ∀ i, Countable (F i)) :=
  ⟨cardinality F, fun _ ↦ cardinality_le_iff, finite_iff, locallyFinite_iff, locallyCountable_iff⟩

/-- The number of levels controls the size of a basis and finiteness of the topology. -/
theorem bases :
    (Finite (Opens (OrdinalFibres F)) ↔ a.card < ℵ₀) ∧
      (SecondCountableTopology (OrdinalFibres F) ↔ a.card ≤ ℵ₀) ∧
      (WeightAtMostContinuum (OrdinalFibres F) ↔ a.card ≤ 𝔠) :=
  ⟨finiteOpens_iff, secondCountable_iff, weight_iff⟩

end TopologyByExample.OrdinalFibres
