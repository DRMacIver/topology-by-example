/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sets.VietorisTopology
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.TietzeExtension

/-!
# Neighbourhood extension and compact parameters

For a retract of a compactum we can simultaneously prescribe values on
singletons and on compact sets containing a chosen point. The second
coordinate specifies that point. This makes the extension usable on cosets
of small subgroups without a choice of representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

/-- Absolute neighbourhood extension for closed subsets of compact Hausdorff spaces. -/
def CompactANE (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (Z : Type) [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
    (A : Set Z), IsClosed A → ∀ f : A → X, Continuous f →
      ∃ V : Set Z, IsOpen V ∧ A ⊆ V ∧ ∃ h : V → X, Continuous h ∧
        ∀ (z : Z) (ha : z ∈ A) (hv : z ∈ V), h ⟨z, hv⟩ = f ⟨z, ha⟩

variable {X Y Z K : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z] [TopologicalSpace K]

/-- A neighbourhood retract of a product of real lines has the extension property. -/
theorem compactANE_of_real_retract {ι : Type} {e : X → ι → ℝ} (he : Continuous e)
    {U : Set (ι → ℝ)} (ho : IsOpen U) (hU : ∀ x, e x ∈ U)
    {r : U → X} (hr : Continuous r) (hre : ∀ x, r ⟨e x, hU x⟩ = x) :
    CompactANE X := by
  intro Z _ _ _ A hA f hf
  obtain ⟨F, hF⟩ := ContinuousMap.exists_restrict_eq hA
    (⟨e ∘ f, he.comp hf⟩ : C(A, ι → ℝ))
  have h (a : A) : F a = e (f a) := DFunLike.congr_fun hF a
  refine ⟨F ⁻¹' U, ho.preimage F.continuous, fun z hz ↦ ?_,
    fun z ↦ r ⟨F z, z.property⟩, hr.comp
      ((F.continuous.comp continuous_subtypeVal).subtype_mk _), ?_⟩
  · change F (⟨z, hz⟩ : A) ∈ U
    rw [h]
    apply hU
  · intro z hz hv
    exact (congrArg r (Subtype.ext (h ⟨z, hz⟩))).trans (hre _)

variable [CompactSpace Y] [CompactSpace Z] [T2Space Z]

/-- Prescribe a map on a compact image using values constant on the fibres. -/
theorem CompactANE.extend_range (hX : CompactANE X) {q : Y → Z} (hq : Continuous q)
    {f : Y → X} (hf : Continuous f) (h : ∀ a b, q a = q b → f a = f b) :
    ∃ V : Set Z, IsOpen V ∧ (∀ y, q y ∈ V) ∧ ∃ F : V → X, Continuous F ∧
      ∀ (y : Y) (hy : q y ∈ V), F ⟨q y, hy⟩ = f y := by
  let p : Y → range q := rangeFactorization q
  have hp : IsQuotientMap p := .of_surjective_continuous rangeFactorization_surjective
    hq.rangeFactorization
  choose s hs using hp.surjective
  have eq (y : Y) : f (s (p y)) = f y := h _ _ (congrArg Subtype.val (hs _))
  have hc : Continuous (f ∘ s) := hp.continuous_iff.mpr (hf.congr fun y ↦ (eq y).symm)
  obtain ⟨V, hv, hV, F, hF, he⟩ := hX Z (range q) (isCompact_range hq).isClosed _ hc
  exact ⟨V, hv, fun y ↦ hV (mem_range_self y), F, hF, fun y hy ↦
    (he _ (mem_range_self y) hy).trans (eq y)⟩

variable [CompactSpace X] [T2Space Y] [CompactSpace K] [T2Space K]

/-- Extend a retraction to an open part of the Vietoris space with a compact parameter.
The parameter recovers the exact value whenever the compact set contains the chosen point. -/
theorem CompactANE.extend_incidence (hX : CompactANE X)
    {e : X → Y} {r : Y → X} (he : Continuous e) (hr : Continuous r) (hre : LeftInverse r e)
    {j : X → K} (hj : Continuous j) (hji : Injective j) :
    ∃ V : Set (NonemptyCompacts Y × K), IsOpen V ∧ (∀ y k, ({y}, k) ∈ V) ∧
      ∃ F : V → X, Continuous F ∧
        ∀ (A : NonemptyCompacts Y) (x : X) (_ : e x ∈ A) (h : (A, j x) ∈ V),
          F ⟨(A, j x), h⟩ = x := by
  let D := {p : X × NonemptyCompacts Y | e p.1 ∈ p.2}
  have hc : IsClosed D := NonemptyCompacts.isClosed_setOfPred_mem.preimage
    ((he.comp continuous_fst).prodMk continuous_snd)
  have : CompactSpace D := isCompact_iff_compactSpace.mp hc.isCompact
  let q : (Y × K) ⊕ D → NonemptyCompacts Y × K :=
    Sum.elim (fun p ↦ ({p.1}, p.2)) (fun p ↦ (p.val.2, j p.val.1))
  let f : (Y × K) ⊕ D → X := Sum.elim (fun p ↦ r p.1) (fun p ↦ p.val.1)
  have hq : Continuous q := continuous_sum_dom.mpr
    ⟨(NonemptyCompacts.continuous_singleton.comp continuous_fst).prodMk continuous_snd,
      continuous_subtypeVal.snd.prodMk (hj.comp continuous_subtypeVal.fst)⟩
  have hf : Continuous f := continuous_sum_dom.mpr
    ⟨hr.comp continuous_fst, continuous_subtypeVal.fst⟩
  have aux (a : Y × K) (b : D) (h : q (.inl a) = q (.inr b)) : r a.1 = b.val.1 := by
    have he' : ({a.1} : NonemptyCompacts Y) = b.val.2 := congrArg Prod.fst h
    have H : e b.val.1 ∈ ({a.1} : NonemptyCompacts Y) := he'.symm ▸ b.property
    have hy : e b.val.1 = a.1 := H
    exact (congrArg r hy.symm).trans (hre _)
  have eq (a b) (h : q a = q b) : f a = f b := by
    rcases a with a | a <;> rcases b with b | b
    · exact congrArg r (NonemptyCompacts.isEmbedding_singleton.injective (congrArg Prod.fst h))
    · exact aux a b h
    · exact (aux b a h.symm).symm
    · exact hji (congrArg Prod.snd h)
  obtain ⟨V, hv, hV, F, hF, heq⟩ := hX.extend_range hq hf eq
  exact ⟨V, hv, fun y k ↦ hV (.inl (y, k)), F, hF, fun A x hx ↦ heq (.inr ⟨(x, A), hx⟩)⟩

end TopologyByExample.MaltsevCompact
