/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Spaces.Pseudocircle
public import Mathlib.Topology.Connected.TotallyDisconnected
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.FiniteCovers
import Mathlib.Topology.Piecewise

/-!
# Two isolated points above a space

Adjoin two isolated points, requiring every neighbourhood of every original
point to contain both. The resulting space has a dense pair and is a P-space
exactly when the original space is.

This generalizes Deklan Webster's construction for TBE-OP-11370. If the original
space is totally separated, each neighbourhood of a nonisolated original point
contains a pseudocircle which is a retract of the entire extension. Thus even the
inclusion of the neighbourhood into the extension cannot be nullhomotopic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Function Set Topology TopologicalSpace

namespace TopologyByExample

/-- The original points together with an isolated pair above every original point. -/
inductive TwoOpenPoints (X : Type*)
  /-- An original point. -/
  | old (x : X)
  /-- One of the two new isolated points. -/
  | tip (b : Bool)

namespace TwoOpenPoints

variable {X : Type*}

instance : Nontrivial (TwoOpenPoints X) :=
  ⟨tip false, tip true, fun h ↦ Bool.false_ne_true (tip.inj h)⟩

variable [TopologicalSpace X]

instance : TopologicalSpace (TwoOpenPoints X) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ ∀ x, old x ∈ U → ∀ b, tip b ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv :=
    ⟨hu.1.inter hv.1, fun x hx b ↦ ⟨hu.2 x hx.1 b, hv.2 x hx.2 b⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, fun x hx b ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    obtain ⟨U, hu, hxU⟩ := hx
    exact ⟨U, hu, (hs U hu).2 x hxU b⟩

/-- The original topology is recovered on the closed set of old points. -/
theorem isClosedEmbedding_old : IsClosedEmbedding (@old X) := by
  have hi : Injective (@old X) := fun _ _ h ↦ old.inj h
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr fun _ h ↦ h.1) hi ?_
  intro S hs
  apply isOpen_compl_iff.mp
  refine ⟨?_, ?_⟩
  · rw [preimage_compl, preimage_image_eq S hi]
    exact hs.isOpen_compl
  rintro _ _ _ ⟨_, _, h⟩
  cases h

/-- Both new points are isolated. -/
theorem isOpen_tip (b : Bool) : IsOpen ({tip b} : Set (TwoOpenPoints X)) := by
  have he : old ⁻¹' ({tip b} : Set (TwoOpenPoints X)) = ∅ := by
    ext x
    simp only [mem_preimage, mem_singleton_iff, reduceCtorEq, notMem_empty]
  exact ⟨he.symm ▸ isOpen_empty, fun _ h ↦ nomatch (show old _ = tip b from h)⟩

/-- The two new points form a dense set. -/
theorem dense_tips : DenseRange (@tip X) := by
  apply dense_iff_inter_open.mpr
  rintro U hu ⟨x, hx⟩
  cases x with
  | old y => exact ⟨tip false, hu.2 y hx false, mem_range_self false⟩
  | tip b => exact ⟨tip b, hx, mem_range_self b⟩

/-- The extension is separable regardless of the cardinality of the original space. -/
theorem separableSpace : SeparableSpace (TwoOpenPoints X) :=
  SeparableSpace.of_denseRange tip dense_tips

/-- The extension preserves the P-space property. -/
theorem pSpace [PSpace X] : PSpace (TwoOpenPoints X) := by
  refine ⟨fun S hs ↦ ?_⟩
  obtain ⟨U, hu, rfl⟩ := hs.eq_iInter_nat
  refine ⟨?_, fun x hx b ↦ mem_iInter.mpr fun n ↦ (hu n).2 x (mem_iInter.mp hx n) b⟩
  rw [preimage_iInter]
  exact PSpace.isOpen_iInter _ fun n ↦ (hu n).1

/-- The P-space property is equivalent on the original space and the extension. -/
theorem pSpace_iff : PSpace (TwoOpenPoints X) ↔ PSpace X :=
  ⟨fun _ ↦ PSpace.of_isInducing isClosedEmbedding_old.isInducing, fun _ ↦ pSpace⟩

open Pseudocircle

/-- The four-point diagram with lower vertices at two specified old points. -/
def corners (x y : X) : C(Pseudocircle, TwoOpenPoints X) where
  toFun
    | a₀ => old x
    | a₁ => old y
    | b₀ => tip false
    | b₁ => tip true
  continuous_toFun := by
    refine continuous_def.mpr fun U hu ↦ Pseudocircle.isOpen_iff.mpr ?_
    intro i j hij hi
    rcases Pseudocircle.le_def.mp hij with rfl | ⟨hl, hh⟩
    · exact hi
    have ht : ∀ b, tip b ∈ U := by
      cases i with
      | a₀ => exact hu.2 x hi
      | a₁ => exact hu.2 y hi
      | b₀ | b₁ => exact False.elim hl
    cases j with
    | a₀ | a₁ => exact (hh trivial).elim
    | b₀ => exact ht false
    | b₁ => exact ht true

open Classical in
private noncomputable def collapse (A : Set X) : TwoOpenPoints X → Pseudocircle
  | old x => if x ∈ A then a₀ else a₁
  | tip false => b₀
  | tip true => b₁

private theorem continuous_collapse {A : Set X} (hA : IsClopen A) : Continuous (collapse A) := by
  classical
  have hc : Continuous (collapse A ∘ old) := by
    change Continuous (fun x ↦ if x ∈ A then a₀ else a₁)
    refine Continuous.if (fun x hx ↦ ?_) continuous_const continuous_const
    exact (notMem_empty x (hA.frontier_eq ▸ hx)).elim
  have hle (x : X) (b : Bool) : collapse A (old x) ≤ collapse A (tip b) := by
    cases b <;> simp only [collapse] <;> split <;> decide
  exact continuous_def.mpr fun U hu ↦ ⟨hu.preimage hc,
    fun x hx b ↦ Pseudocircle.isOpen_iff.mp hu (hle x b) hx⟩

/-- A clopen separation gives a retraction onto the corresponding four-point circle. -/
theorem retract_of_isClopen {A : Set X} (hA : IsClopen A) {x y : X} (hx : x ∈ A) (hy : y ∉ A) :
    ∃ r : C(TwoOpenPoints X, Pseudocircle), LeftInverse r (corners x y) := by
  refine ⟨⟨_, continuous_collapse hA⟩, ?_⟩
  intro z
  cases z with
  | a₀ => exact ite_eq_left hx
  | a₁ => exact ite_eq_right hy
  | b₀ | b₁ => rfl

variable [TotallySeparatedSpace X]

/-- At a nonisolated original point, the identity of the pseudocircle factors through
the inclusion of any neighbourhood into the whole extension. -/
theorem pseudocircle_retract {x : X} (hx : ¬ IsOpen ({x} : Set X))
    {U : Set (TwoOpenPoints X)} (hu : U ∈ 𝓝 (old x)) :
    ∃ (i : C(Pseudocircle, U)) (r : C(TwoOpenPoints X, Pseudocircle)),
      (r.comp ⟨Subtype.val, continuous_subtypeVal⟩).comp i = ContinuousMap.id Pseudocircle := by
  obtain ⟨V, hsub, ho, hxV⟩ := mem_nhds_iff.mp hu
  have hn : ¬ old ⁻¹' V ⊆ {x} := by
    intro h
    have he := h.antisymm (singleton_subset_iff.mpr hxV)
    exact hx (he ▸ ho.1)
  obtain ⟨y, hy, hyx⟩ := not_subset.mp hn
  obtain ⟨A, ha, hax, hay⟩ := exists_isClopen_of_totally_separated (Ne.symm hyx)
  obtain ⟨r, hr⟩ := retract_of_isClopen ha hax hay
  have hi (z : Pseudocircle) : corners x y z ∈ U := by
    apply hsub
    cases z with
    | a₀ => exact hxV
    | a₁ => exact hy
    | b₀ => exact ho.2 x hxV false
    | b₁ => exact ho.2 x hxV true
  exact ⟨⟨_, (corners x y).continuous.subtype_mk hi⟩, r, ContinuousMap.ext hr⟩

/-- At such a point no neighbourhood inclusion is nullhomotopic. -/
theorem not_nullhomotopic_inclusion {x : X} (hx : ¬ IsOpen ({x} : Set X))
    {U : Set (TwoOpenPoints X)} (hu : U ∈ 𝓝 (old x)) :
    ¬ (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, TwoOpenPoints X)).Nullhomotopic := by
  intro h
  obtain ⟨i, r, he⟩ := pseudocircle_retract hx hu
  have hn := (h.comp_right r).comp_left i
  rw [he] at hn
  have : ContractibleSpace Pseudocircle := (contractible_iff_id_nullhomotopic _).mpr hn
  exact Pseudocircle.not_finite ⟨fun _ ↦ inferInstance⟩

/-- Even when openness is dropped, a neighbourhood of the given point cannot contract. -/
theorem not_contractible_nhds {x : X} (hx : ¬ IsOpen ({x} : Set X))
    {U : Set (TwoOpenPoints X)} (hu : U ∈ 𝓝 (old x)) : ¬ ContractibleSpace U :=
  fun _ ↦ not_nullhomotopic_inclusion hx hu
    ((id_nullhomotopic U).comp_right ⟨Subtype.val, continuous_subtypeVal⟩)

/-- A nondiscrete totally separated input obstructs even semilocal contractibility. -/
theorem not_semiContractible (h : ¬ DiscreteTopology X) :
    ¬ LocalHomotopy.SemiContractible (TwoOpenPoints X) := by
  intro hs
  obtain ⟨x, hx⟩ := not_forall.mp (mt discreteTopology_iff_isOpen_singleton.mpr h)
  obtain ⟨U, hu, hc⟩ := hs (old x)
  exact not_nullhomotopic_inclusion hx hu hc

/-- At least one point lacks a contractible neighbourhood. -/
theorem not_weakLocalContractible (h : ¬ DiscreteTopology X) :
    ¬ LocalHomotopy.WeakLocalContractible (TwoOpenPoints X) :=
  fun hw ↦ not_semiContractible h (LocalHomotopy.semi_of_weak hw)

/-- In particular, there is no basis of open contractible sets. -/
theorem not_localContractible (h : ¬ DiscreteTopology X) :
    ¬ LocalHomotopy.LocalContractible (TwoOpenPoints X) :=
  fun hl ↦ not_weakLocalContractible h (LocalHomotopy.weak_of_local hl)

end TwoOpenPoints

end TopologyByExample
