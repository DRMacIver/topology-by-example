/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.AtTopBotIxx
public import TopologyByExample.Spaces.CWManifoldLandmarks
import all TopologyByExample.Spaces.CWManifoldBase
import all TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.SparseTwin033
public import TopologyByExample.Spaces.StationaryGraphQuotients
import all TopologyByExample.Spaces.StationaryGraphQuotients
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.TinyBundle046
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.StationaryOrdinal

/-!
# `TopologyByExample.Theorems.LeafBundle013`

Sparse DAG bundle of 12 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BoxCozero
section _Consolidated_001

/-!
# Cozero complementation and the real box product

A closed continuous map into a P-space detects an obstruction to cozero
complementation. We apply this to the nabla quotient, using a one-sided
variant of the box in Christopher Sorg's answer to MathOverflow 510295.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample

/-- A closed continuous map into a P-space sends exteriors of cozero sets
to closed sets when the domain is cozero complemented. -/
theorem CozeroComplementedSpace.closed_exterior {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [h : CozeroComplementedSpace X] [PSpace Y]
    {q : X → Y} (hq : Continuous q) (hc : IsClosedMap q) {U : Set X} (hu : IsCozero U) :
    IsClosed (q '' (closure U)ᶜ) := by
  obtain ⟨V, hv, hd, hden⟩ := h.out U hu
  have hs : V ⊆ (closure U)ᶜ := by
    intro x hx h
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp h V hv.isOpen hx
    exact disjoint_left.mp hd hz' hz
  have ht : (closure U)ᶜ ⊆ closure V := by
    intro x hx
    have := hden x
    rw [closure_union] at this
    exact this.resolve_left hx
  have hg : IsGδ Vᶜ := by
    obtain ⟨f, hf, he⟩ := hv
    rw [← he]
    exact isClosed_singleton.isGδ.preimage hf
  have hcl : IsClosed (q '' V) := by
    obtain ⟨W, ho, he⟩ := hg.eq_iInter_nat
    have he' : V = ⋃ i, (W i)ᶜ := by rw [← compl_iInter, ← he, compl_compl]
    rw [he', image_iUnion, ← isOpen_compl_iff, compl_iUnion]
    exact PSpace.isOpen_iInter _ fun i ↦ (hc _ (ho i).isClosed_compl).isOpen_compl
  have hsame : q '' V = q '' (closure U)ᶜ := by
    refine subset_antisymm (image_mono hs) ?_
    exact (image_mono ht).trans ((image_closure_subset_closure_image hq).trans
      hcl.closure_subset)
  exact hsame ▸ hcl

namespace BoxRealPower

/-- The box-open positive orthant has the zero sequence in its closure. -/
private theorem zero_closure : (⟨fun _ ↦ 0⟩ : Space) ∈ closure positiveSequences := by
  refine mem_closure_iff.mpr fun W hw hx ↦ ?_
  obtain ⟨_, ⟨U, ho, rfl⟩, hu, hs⟩ := basis.exists_subset_of_mem_open hx hw
  have h (i : ℕ) : ∃ t ∈ U i, 0 < t := by
    have hc : (0 : ℝ) ∈ closure (Ioi 0) := by rw [closure_Ioi]; exact le_rfl
    exact mem_closure_iff.mp hc (U i) (ho i) (hu i)
  choose x hx hx' using h
  exact ⟨⟨x⟩, hs hx, hx'⟩

/-- The countable real box product is not cozero complemented. -/
theorem not_cozero : ¬CozeroComplementedSpace Space := by
  intro h
  let U : Set Space := {x | ∀ i, 0 ≤ x.coord i}ᶜ
  have hu : IsCozero U := by
    have hc : IsClosed {x : ℕ → ℝ | ∀ i, 0 ≤ x i} :=
      by
        rw [ofPred_forall]
        exact isClosed_iInter fun i ↦ isClosed_le continuous_const (continuous_apply i)
    unfold IsCozero U
    rw [compl_compl]
    exact (isZeroSet_of_closed_perfectlyNormal hc).preimage continuous_toProduct
  have hs : positiveSequences ⊆ (closure U)ᶜ := by
    intro x hx hc
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hc _ isOpen_positiveSequences hx
    exact hy' (fun i ↦ (hy i).le)
  have : PSpace Nabla := by
    constructor
    intro s h
    obtain ⟨V, ho, rfl⟩ := h.eq_iInter_nat
    exact nabla_isOpen_iInter V ho
  have hc := CozeroComplementedSpace.closed_exterior isQuotientMap_toNabla.continuous
    isClosedMap_toNabla hu
  let z : Space := ⟨fun _ ↦ 0⟩
  have hz : z ∈ toNabla ⁻¹' (toNabla '' (closure U)ᶜ) :=
    (hc.preimage isQuotientMap_toNabla.continuous).closure_subset_iff.mpr
      (hs.trans (subset_preimage_image toNabla _)) zero_closure
  obtain ⟨x, hx, he⟩ := hz
  obtain ⟨n, hn⟩ : EventuallyEqual x z := Quotient.exact he
  have he' : x.coord n = 0 := hn n le_rfl
  apply hx
  refine mem_closure_iff.mpr fun W hw hxW ↦ ?_
  obtain ⟨_, ⟨V, ho, rfl⟩, hv, hs⟩ := basis.exists_subset_of_mem_open hxW hw
  have hc : (0 : ℝ) ∈ closure (Iio 0) := by rw [closure_Iio]; exact le_rfl
  obtain ⟨t, ht, hlt⟩ := mem_closure_iff.mp hc _ (ho n) (he' ▸ hv n)
  refine ⟨coordinateLine x n t, hs ?_, fun hy ↦ ?_⟩
  · intro i
    by_cases hi : i = n
    · simpa only [hi, coordinateLine, Function.update_self] using ht
    · simpa only [coordinateLine, ne_eq, hi, not_false_eq_true, Function.update_of_ne] using hv i
  · exact (not_lt.mpr (show 0 ≤ t by simpa [coordinateLine] using hy n)) hlt

end BoxRealPower

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CSpaceContraction
section _Consolidated_002

/-!
# Open contractible neighbourhoods in C-spaces

A descending sequence of approximations gives a contraction of the union of the
interiors of their principal upper sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.LocalHomotopy

/-- In a C-space every neighbourhood contains an open contractible neighbourhood. -/
theorem local_of_cSpace {X : Type*} [TopologicalSpace X] [h : CSpace X] :
    LocalContractible X := by
  classical
  intro x S hs
  obtain ⟨U, hus, hu, hx⟩ := mem_nhds_iff.mp hs
  have hstep (z : U) : ∃ w : U, z.val ∈ interior (saturation ({w.val} : Set X)) := by
    obtain ⟨w, hw, h⟩ := h.exists_mem_interior_saturation U hu z z.property
    exact ⟨⟨w, hw⟩, h⟩
  choose g hg using hstep
  let y (n : ℕ) : U := g^[n] ⟨x, hx⟩
  let A (n : ℕ) := interior (saturation ({(y n).val} : Set X))
  have hy (n : ℕ) : (y n).val ∈ A (n + 1) := by
    simp only [A, y, Function.iterate_succ_apply']
    exact hg _
  have ha (n : ℕ) {z : X} (hz : z ∈ A n) : SpecLE (y n).val z := by
    simpa only [saturation_singleton_eq, mem_ofPred_eq] using interior_subset hz
  have antitone {m n : ℕ} (h : m ≤ n) : SpecLE (y n).val (y m).val := by
    induction h with
    | refl => exact specLE_refl _
    | @step k _ ih => exact (ha _ (hy k)).trans ih
  let V := ⋃ n, A n
  have hv : IsOpen V := isOpen_iUnion fun _ ↦ isOpen_interior
  have hyV (n : ℕ) : (y n).val ∈ V := mem_iUnion.mpr ⟨_, hy n⟩
  refine ⟨V, hv.mem_nhds (hyV 0), hv, ?_, ?_⟩
  · intro z hz
    obtain ⟨n, hn⟩ := mem_iUnion.mp hz
    exact hus (specLE_iff_forall_isOpen.mp (ha n hn) U hu (y n).property)
  have hex (z : V) : ∃ n, z.val ∈ A n := mem_iUnion.mp z.property
  let k (z : V) := Nat.find (hex z)
  let F (z : V) : X := y (k z)
  have hc : Continuous F := by
    apply continuous_def.mpr
    intro T ht
    apply isOpen_iff_mem_nhds.mpr
    intro z hz
    have ho : IsOpen (A (k z)) := isOpen_interior
    have hn : (Subtype.val : V → X) ⁻¹' A (k z) ∈ 𝓝 z :=
      (ho.preimage continuous_subtypeVal).mem_nhds (Nat.find_spec (hex z))
    exact Filter.mem_of_superset hn fun w hw ↦
      specLE_iff_forall_isOpen.mp (antitone (Nat.find_min' (hex w) hw)) T ht hz
  let f : C(V, V) := ⟨fun z ↦ ⟨F z, hyV (k z)⟩, hc.subtype_mk _⟩
  let a : V := ⟨(y 0).val, hyV 0⟩
  have h₁ : (ContinuousMap.id V).Homotopic f :=
    SpecializationContractions.homotopic_of_specializes fun z ↦
      (subtype_specializes_iff _ _).mpr (specLE_iff_specializes.mp (ha _ (Nat.find_spec (hex z))))
  have h₂ : (ContinuousMap.const V a).Homotopic f :=
    SpecializationContractions.homotopic_of_specializes fun z ↦
      (subtype_specializes_iff _ _).mpr (specLE_iff_specializes.mp (antitone (Nat.zero_le (k z))))
  exact (contractible_iff_id_nullhomotopic V).mpr ⟨a, h₁.trans h₂.symm⟩

end TopologyByExample.LocalHomotopy

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.EndomorphismMore
section _Consolidated_003

/-!
# Many self-maps from lifts and pointwise choices

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MoreEndomorphisms

open HomeoGroups

private theorem lift {X : Type} [TopologicalSpace X]
    (h : CountableEndomorphisms (OnePoint X)) : CountableHomeomorphismGroup X := by
  have := (countableHomeos_of_countableEndomorphisms (X := OnePoint X)).out
  refine ⟨Function.Injective.countable (f := onePointHomeoLift (X := X)) ?_⟩
  intro f g he
  ext x
  exact Option.some.inj (DFunLike.congr_fun he (OnePoint.some x))

theorem rationals : ¬CountableEndomorphisms (OnePoint ℚ) :=
  fun h ↦ rat_not_countableHomeo (lift h)

theorem square : ¬CountableEndomorphisms (OnePoint ℚ × OnePoint ℚ) := by
  intro h
  have := h.out
  let g : C(OnePoint ℚ, OnePoint ℚ) → C(OnePoint ℚ × OnePoint ℚ, OnePoint ℚ × OnePoint ℚ) :=
    fun f ↦ ⟨fun p ↦ (f p.1, p.2), (f.continuous.comp continuous_fst).prodMk continuous_snd⟩
  apply rationals
  refine ⟨Function.Injective.countable (f := g) ?_⟩
  intro f f' he
  exact ContinuousMap.ext fun x ↦ congrArg Prod.fst (DFunLike.congr_fun he (x, x))

private theorem choices {X : Type} [TopologicalSpace X] (p : X) (A : Set X)
    (ha : A.Infinite) (hc : ∀ f : X → X, (∀ x, f x = x ∨ f x = p) →
      (∀ x ∉ A, f x = x) → Continuous f) : ¬CountableEndomorphisms X := by
  classical
  intro h
  have := h.out
  have := binary_uncountable
  let e := (ha.sdiff (finite_singleton p)).natEmbedding
  let g (b : ℕ → Bool) (x : X) := if ∃ n, e n = x ∧ b n then p else x
  let G (b : ℕ → Bool) : C(X, X) := ⟨g b, hc _ (fun x ↦ by unfold g; split <;> simp)
    (fun x hx ↦ ite_eq_right (by rintro ⟨n, rfl, _⟩; exact hx (e n).property.1))⟩
  apply not_injective_uncountable_countable G
  intro b c he
  funext n
  have hne : (e n : X) ≠ p := (e n).property.2
  have ht : g b (e n) = g c (e n) := DFunLike.congr_fun he _
  have inj (i : ℕ) : (e i : X) = e n ↔ i = n :=
    Subtype.val_injective.eq_iff.trans e.injective.eq_iff
  simp only [g, inj, exists_eq_left] at ht
  cases hb : b n <;> cases hc : c n <;> simp_all

theorem spectrum : ¬CountableEndomorphisms (PrimeSpectrum ℤ) := by
  rw [Homeomorph.countableEndomorphisms_iff
    DomainTheorySeedValues.primeSpectrumIntHomeomorphSpecInt]
  have := not_finite_iff_infinite.mp SpecIntSpace.not_finite
  apply choices (⟨none⟩ : SpecIntSpace) univ infinite_univ
  intro f hf _
  apply continuous_def.mpr
  intro U hU
  rcases SpecIntSpace.isOpen_iff.mp hU with rfl | ⟨hg, hfin⟩
  · simp only [preimage_empty, isOpen_empty]
  refine SpecIntSpace.isOpen_iff.mpr (.inr ⟨?_, hfin.subset ?_⟩)
  · rw [mem_preimage, (hf ⟨none⟩).elim id id]
    exact hg
  intro x hx hu
  exact hx (by rw [mem_preimage]; rcases hf x with h | h <;> rw [h] <;> assumption)

open UltrafilterTopology in
theorem ultrafilter (F : Ultrafilter ℕ) : ¬CountableEndomorphisms (UltrafilterTopology F) := by
  let e := (equivNat F).symm
  let A := range (fun n : ℕ ↦ e (2*n))
  have ha : A.Infinite := infinite_range_of_injective (fun i j h ↦ by
    have := e.injective h; omega)
  have hb : Aᶜ.Infinite := by
    refine (infinite_range_of_injective (f := fun n : ℕ ↦ e (2*n+1))
      (fun i j h ↦ by have := e.injective h; omega)).mono ?_
    rintro _ ⟨n, rfl⟩ ⟨m, h⟩
    have := e.injective h
    omega
  obtain ⟨S, hs, hm⟩ : ∃ S : Set (UltrafilterTopology F), S.Infinite ∧ Sᶜ ∈ filter F := by
    by_cases h : A ∈ filter F
    · exact ⟨Aᶜ, hb, by simpa⟩
    exact ⟨A, ha, Ultrafilter.compl_mem_iff_notMem.mpr h⟩
  apply choices (e 0) S hs
  intro f _ hf
  apply continuous_def.mpr
  intro U hU
  rcases UltrafilterTopology.isOpen_iff.mp hU with h | rfl
  · apply UltrafilterTopology.isOpen_iff.mpr
    exact .inl (mem_of_superset (inter_mem h hm) fun x hx ↦ by
      rw [mem_preimage, hf x hx.2]; exact hx.1)
  simp only [preimage_empty, isOpen_empty]



open ArensFort in
theorem arens : ¬CountableEndomorphisms (OnePoint ArensFort) := by
  let e (n : ℕ) : OnePoint ArensFort := OnePoint.some (equivProd.symm (1, n))
  have inj : Function.Injective e := fun _ _ h ↦
    (Prod.mk.inj (equivProd.symm.injective (Option.some.inj h))).2
  apply choices OnePoint.infty (range e) (infinite_range_of_injective inj)
  intro f hf he
  apply continuous_def.mpr
  intro U hU
  have hfi : f OnePoint.infty = OnePoint.infty := (hf _).elim id id
  by_cases hi : OnePoint.infty ∈ U
  · have hi' : OnePoint.infty ∈ f ⁻¹' U := by rwa [mem_preimage, hfi]
    apply (OnePoint.isOpen_iff_of_mem hi').mpr
    have hfin := finite_of_isCompact ((OnePoint.isOpen_iff_of_mem hi).mp hU).2
    have h : (OnePoint.some ⁻¹' (f ⁻¹' U))ᶜ.Finite := by
      refine hfin.subset ?_
      intro x hx hu
      apply hx
      rw [mem_preimage, mem_preimage]
      rcases hf (OnePoint.some x) with h | h <;> rw [h] <;> assumption
    exact ⟨h.isClosed, h.isCompact⟩
  have hi' : OnePoint.infty ∉ f ⁻¹' U := by rwa [mem_preimage, hfi]
  apply (OnePoint.isOpen_iff_of_notMem hi').mpr
  apply ArensFort.isOpen_iff.mpr
  intro hb
  have h : basePoint ∈ OnePoint.some ⁻¹' U := by
    rcases hf (OnePoint.some basePoint) with h | h
    · change OnePoint.some basePoint ∈ U
      exact h ▸ (show f (OnePoint.some basePoint) ∈ U from hb)
    exact (hi (h ▸ (show f (OnePoint.some basePoint) ∈ U from hb))).elim
  have hu := ArensFort.isOpen_iff.mp ((OnePoint.isOpen_iff_of_notMem hi).mp hU) h
  filter_upwards [hu, eventually_cofinite_ne 1] with m hm hne
  filter_upwards [hm] with n hn
  rw [mem_preimage, mem_preimage, he]
  · exact hn
  rintro ⟨k, hk⟩
  exact hne (Prod.mk.inj (equivProd.symm.injective (Option.some.inj hk))).1.symm

end TopologyByExample.MoreEndomorphisms

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.FiniteRankCover
section _Consolidated_004

/-!
# Countable paracompactness at finite Cantor–Bendixson rank

Given a decreasing sequence of closed sets with empty intersection,
choose open expansions whose closures have no common point on the last
derivative. Work backwards through the derivatives, removing the remaining
common points one discrete layer at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem limit_mem_derived {s t : Set X} (hs : IsClosed s) (ht : t ⊆ s)
    {x : X} (hx : x ∈ closure t) (h : x ∉ t) : x ∈ cbDerivedSet s :=
  ⟨closure_minimal ht hs hx, closure_mono (show t ⊆ s \ {x} from
    fun _ hy ↦ ⟨ht hy, fun he ↦ h (mem_singleton_iff.mp he ▸ hy)⟩) hx⟩

private theorem closed_level (n : ℕ) : IsClosed (cbDerivedSetIter n (univ : Set X)) := by
  induction n with
  | zero => exact isClosed_univ
  | succ n ih =>
    apply isClosed_of_closure_subset
    intro x hx
    by_contra h
    exact h (limit_mem_derived (t := cbDerivedSetIter (n+1) (univ : Set X))
      ih (fun _ hy ↦ hy.1) hx h)

private theorem avoid_level [NormalSpace X] (F : ℕ → Set X) (hc : ∀ n, IsClosed (F n))
    (he : ⋂ n, F n = ∅) (k : ℕ)
    (G : ℕ → Set X) (ho : ∀ n, IsOpen (G n)) (hs : ∀ n, F n ⊆ G n)
    (hg : Disjoint (cbDerivedSetIter k (univ : Set X)) (⋂ n, closure (G n))) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ (∀ n, F n ⊆ U n) ∧ ⋂ n, closure (U n) = ∅ := by
  induction k generalizing G with
  | zero =>
    have he' : ⋂ n, closure (G n) = ∅ :=
      eq_empty_iff_forall_notMem.mpr fun x hx ↦ disjoint_left.mp hg (mem_univ x) hx
    exact ⟨G, ho, hs, he'⟩
  | succ k ih =>
    let S := cbDerivedSetIter k (univ : Set X)
    let B := S ∩ ⋂ n, closure (G n)
    have hb : IsClosed B := (closed_level k).inter (isClosed_iInter fun _ ↦ isClosed_closure)
    have hd (n) : IsClosed (B \ F n) := by
      apply isClosed_of_closure_subset
      intro x hx
      by_contra h
      exact disjoint_left.mp hg
        (limit_mem_derived (t := B \ F n) (closed_level k)
          (fun _ hy ↦ hy.1.1) hx h)
        (closure_minimal sdiff_subset hb hx).2
    choose W hw hfw hsub using fun n ↦ normal_exists_closure_subset (hc n)
      (hd n).isOpen_compl (fun x hx h ↦ h.2 hx)
    refine ih (fun n ↦ G n ∩ W n) (fun n ↦ (ho n).inter (hw n))
      (fun n x hx ↦ ⟨hs n hx, hfw n hx⟩) ?_
    apply disjoint_left.mpr
    intro x hx hx'
    have hxb : x ∈ B := ⟨hx, mem_iInter.mpr fun n ↦ closure_mono inter_subset_left
      (mem_iInter.mp hx' n)⟩
    have hxf : x ∈ ⋂ n, F n := mem_iInter.mpr fun n ↦ by
      by_contra h
      exact hsub n (closure_mono inter_subset_right (mem_iInter.mp hx' n)) ⟨hxb, h⟩
    exact (he ▸ hxf : x ∈ (∅ : Set X))

/-- Every normal space of finite Cantor–Bendixson rank is countably paracompact. -/
theorem countablyParacompact_of_normal_finiteRank [NormalSpace X]
    [FiniteCantorBendixsonRankSpace X] : CountablyParacompactSpace X := by
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hc _ he
  exact avoid_level F hc he n (fun _ ↦ univ) (fun _ ↦ isOpen_univ)
    (fun _ ↦ subset_univ _) (by rw [hn]; simp)

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.MiscMoreRadial
section _Consolidated_005

/-!
# A one-dimensional CW structure on the radial interval

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace RadialInterval
open CWManifolds Metric

private def branch (d : Slope) (t : ℝ) : Wedge := Collapse.mk zeroSet (t, d)

private theorem continuous_branch (d : Slope) : Continuous (branch d) :=
  Collapse.continuous_mk.comp (continuous_id.prodMk continuous_const)

private def time : Wedge → ℝ :=
  Quotient.lift Prod.fst (by
    intro x y h
    rcases (show x = y ∨ x ∈ zeroSet ∧ y ∈ zeroSet from h) with rfl | h
    · rfl
    · exact (mem_zeroSet.mp h.1).trans (mem_zeroSet.mp h.2).symm)

private theorem continuous_time : Continuous time :=
  Collapse.isQuotientMap_mk.continuous_iff.mpr continuous_fst

private def edge (d : Slope) (k : ℤ) : PartialEquiv (Fin 1 → ℝ) Wedge where
  toFun v := branch d (realCell1Map k v)
  invFun x := (realCell1Map k).symm (time x)
  source := ball 0 1
  target := branch d '' (realCell1Map k).target
  map_source' v hv := mem_image_of_mem _ ((realCell1Map k).map_source hv)
  map_target' := by
    rintro _ ⟨t, ht, rfl⟩
    exact (realCell1Map k).map_target ht
  left_inv' v hv := (realCell1Map k).left_inv hv
  right_inv' := by
    rintro _ ⟨t, ht, rfl⟩
    exact congrArg (branch d) ((realCell1Map k).right_inv ht)

private theorem closed_edge (d : Slope) (k : ℤ) :
    edge d k '' closedBall 0 1 = branch d '' Icc (k : ℝ) (k + 1) := by
  rw [← realCell1Map_image_closedBall, image_image]
  rfl

private abbrev Vertices := {x : Wedge // ∃ k : ℤ, time x = k}

private def vertex (d : Slope) (k : ℤ) : Vertices := ⟨branch d k, k, rfl⟩

private def node (x : Vertices) : PartialEquiv (Fin 0 → ℝ) Wedge where
  toFun _ := x.val
  invFun _ := Fin.elim0
  source := ball 0 1
  target := {x.val}
  map_source' _ _ := rfl
  map_target' _ _ := by
    rw [mem_ball_zero_iff]
    simp only [Pi.norm_def, Finset.univ_eq_empty, Finset.sup_eq_bot_of_isEmpty, bot_eq_zero',
        NNReal.coe_zero, zero_lt_one]
  left_inv' v _ := by ext i; exact i.elim0
  right_inv' _ hx := hx.symm

private theorem nonintegral {k j : ℤ} {v : Fin 1 → ℝ} (hv : v ∈ ball 0 1) :
    realCell1Map k v ≠ (j : ℝ) := by
  have h := (realCell1Map k).map_source hv
  change (k : ℝ) < realCell1Map k v ∧ realCell1Map k v < k + 1 at h
  intro eq
  rw [eq] at h
  have h₁ : k < j := by exact_mod_cast h.1
  have h₂ : j < k + 1 := by exact_mod_cast h.2
  omega

private theorem closed_by_edges (A : Set Wedge) (h : ∀ d k,
    IsClosed (A ∩ edge d k '' closedBall 0 1)) : IsClosed A := by
  have htop : Tendsto ((↑) : ℤ → ℝ) atTop atTop := by
    refine tendsto_atTop.mpr fun x ↦ ?_
    obtain ⟨n, hn⟩ := exists_int_gt x
    exact (eventually_ge_atTop n).mono fun _ hk ↦ hn.le.trans (by exact_mod_cast hk)
  have hbot : Tendsto ((↑) : ℤ → ℝ) atBot atBot := by
    refine tendsto_atBot.mpr fun x ↦ ?_
    obtain ⟨n, hn⟩ := exists_int_lt x
    exact (eventually_le_atBot n).mono fun _ hk ↦ le_trans (by exact_mod_cast hk) hn.le
  have hp (d : Slope) : IsClosed (branch d ⁻¹' A) := by
    have hlf := locallyFinite_Icc_of_tendsto htop (tendsto_atBot_add_const_right _ 1 hbot)
    let B := branch d ⁻¹' A
    have he : B = ⋃ k : ℤ, B ∩ Icc (k : ℝ) (k + 1) := by
      exact Subset.antisymm (fun x hx ↦ mem_iUnion.mpr
        ⟨⌊x⌋, hx, Int.floor_le _, (Int.lt_floor_add_one _).le⟩)
        (iUnion_subset fun _ ↦ inter_subset_left)
    change IsClosed B
    rw [he]
    apply (hlf.subset fun _ ↦ inter_subset_right).isClosed_iUnion
    intro k
    have hinj : Function.Injective (branch d) := Function.LeftInverse.injective
      (g := time) (fun _ ↦ rfl)
    have hh := (h d k).preimage (continuous_branch d)
    rw [closed_edge, preimage_inter, preimage_image_eq _ hinj] at hh
    exact hh
  rw [← Collapse.isQuotientMap_mk.isClosed_preimage, ← isOpen_compl_iff, isOpen_prod_iff]
  intro t d htd
  refine ⟨(branch d ⁻¹' A)ᶜ, {d}, (hp _).isOpen_compl, isOpen_discrete _, htd, rfl, ?_⟩
  rintro ⟨s, d'⟩ ⟨hs, hd⟩
  obtain rfl : d' = d := hd
  exact hs

private theorem node_ne_edge (x : Vertices) (d : Slope) (k : ℤ) {v : Fin 1 → ℝ}
    (hv : v ∈ ball 0 1) : edge d k v ≠ x.val := by
  obtain ⟨j, hj⟩ := x.property
  exact fun h ↦ nonintegral hv ((congrArg time h).trans hj)

private theorem edge_eq {d e : Slope} {j k : ℤ} {v w : Fin 1 → ℝ}
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1) (h : edge d j v = edge e k w) :
    (d, j) = (e, k) := by
  have eq : (realCell1Map j v, d) = (realCell1Map k w, e) :=
    Collapse.eq_of_mk_eq_mk_of_notMem h (fun hz ↦ nonintegral (k := j) (j := 0) hv
      ((mem_zeroSet.mp hz).trans Int.cast_zero.symm))
  have ha : realCell1Map j v ∈ Ioo (j : ℝ) (j + 1) := (realCell1Map j).map_source hv
  have hb : realCell1Map k w ∈ Ioo (k : ℝ) (k + 1) := (realCell1Map k).map_source hw
  rw [(Prod.mk.inj eq).1] at ha
  have h₁ : j < k + 1 := by exact_mod_cast ha.1.trans hb.2
  have h₂ : k < j + 1 := by exact_mod_cast hb.1.trans ha.2
  exact Prod.ext (Prod.mk.inj eq).2 (show j = k by omega)

/-- Give each line the integer subdivision and identify all zero vertices. -/
theorem cwComplex : CWComplexSpace RadialInterval := by
  classical
  apply (Homeomorph.cwComplexSpace_iff homeomorphWedge).mpr
  refine ⟨(Homeomorph.t2Space_iff homeomorphWedge).mp inferInstance, ⟨CWComplex.mk
    (cell := fun n ↦ match n with | 0 => Vertices | 1 => Slope × ℤ | _ + 2 => Empty)
    (map := fun n ↦ match n with
      | 0 => node
      | 1 => fun i ↦ edge i.1 i.2
      | _ + 2 => Empty.elim)
    (source_eq := fun n i ↦ match n, i with | 0, _ => rfl | 1, _ => rfl)
    (continuousOn := fun n i ↦ match n, i with
      | 0, _ => continuousOn_const
      | 1, ⟨d, k⟩ => ((continuous_branch d).comp (continuous_const.add
          (((continuous_apply 0).add continuous_const).div_const 2))).continuousOn)
    (continuousOn_symm := fun n i ↦ match n, i with
      | 0, _ => continuousOn_const
      | 1, ⟨d, k⟩ => (continuous_pi fun _ ↦
          (continuous_const.mul (continuous_time.sub continuous_const)).sub
            continuous_const).continuousOn)
    (pairwiseDisjoint' := by
      rintro ⟨n, i⟩ _ ⟨m, j⟩ _ hne
      dsimp only [Function.onFun]
      rw [Set.disjoint_left]
      match n, i, m, j with
      | 0, x, 0, y =>
        rintro _ ⟨_, _, rfl⟩ ⟨_, _, he⟩
        have : y = x := Subtype.ext he
        exact hne (by subst y; rfl)
      | 0, x, 1, ⟨d, k⟩ =>
        rintro _ ⟨_, _, rfl⟩ ⟨v, hv, he⟩
        exact node_ne_edge x d k hv he
      | 1, ⟨d, k⟩, 0, x =>
        rintro _ ⟨v, hv, rfl⟩ ⟨_, _, he⟩
        exact node_ne_edge x d k hv he.symm
      | 1, ⟨d, k⟩, 1, ⟨e, j⟩ =>
        rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
        have eq := edge_eq (d := e) (j := j) (e := d) (k := k) hw hv he
        exact hne (by obtain ⟨rfl, rfl⟩ := Prod.mk.inj eq; rfl))
    (mapsTo' := fun n i ↦ match n, i with
      | 0, _ => ⟨fun _ ↦ ∅, fun v hv ↦ by
          rw [mem_sphere_zero_iff_norm] at hv
          simp [Pi.norm_def] at hv⟩
      | 1, ⟨d, k⟩ =>
        ⟨fun m ↦ match m with | 0 => {vertex d k, vertex d (k + 1)} | _ + 1 => ∅,
          fun v hv ↦ by
          have hv1 := mem_sphere_zero_iff_norm.mp hv
          have h1 : |v 0| = 1 := le_antisymm
            (by simpa [Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_eq hv1)
            (by
              rw [← hv1]
              exact (pi_norm_le_iff_of_nonneg (abs_nonneg _)).mpr fun i ↦ by
                fin_cases i; simp [Real.norm_eq_abs])
          refine mem_iUnion₂.mpr ⟨0, Nat.zero_lt_one, ?_⟩
          rcases (abs_eq zero_le_one).mp h1 with hpos | hneg
          · refine mem_iUnion₂.mpr ⟨vertex d (k + 1), by simp,
              ⟨0, mem_closedBall_self zero_le_one, ?_⟩⟩
            exact congrArg (branch d) (show ((k + 1 : ℤ) : ℝ) = realCell1Map k v by
              dsimp [realCell1Map]; push_cast; linarith)
          · refine mem_iUnion₂.mpr ⟨vertex d k, by simp,
              ⟨0, mem_closedBall_self zero_le_one, ?_⟩⟩
            exact congrArg (branch d) (show (k : ℝ) = realCell1Map k v by
              dsimp [realCell1Map]; linarith)⟩)
    (closed' := fun A _ hA ↦ closed_by_edges A fun d k ↦ hA 1 (d, k))
    (union' := by
      ext x
      obtain ⟨⟨t, d⟩, rfl⟩ := Collapse.surjective_mk x
      simp only [mem_iUnion, mem_univ, iff_true]
      refine ⟨1, (d, ⌊t⌋), ?_⟩
      change branch d t ∈ edge d ⌊t⌋ '' closedBall 0 1
      rw [closed_edge]
      exact mem_image_of_mem _ ⟨Int.floor_le _, (Int.lt_floor_add_one _).le⟩)⟩⟩

end RadialInterval

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.NyikosPower
section _Consolidated_006

/-!
# Countable powers of examples for Nyikos's problem

Nyikos's Problem 1 asks for a separable, first countable, countably compact Hausdorff space that is
not compact, in ZFC. We show that the countable power of such a space is again such a space, and is
moreover not weakly locally compact. So an example of either kind gives one that is not weakly
locally compact.

## Main statements

* `TopologyByExample.nyikos_pi_nat`: if `Y` is first countable, separable, Hausdorff, countably
  compact and not compact, then so is `ℕ → Y`, which is moreover not weakly locally compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.

## Tags

Nyikos problem, countable power, countably compact
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample

/-- The countable power of a first countable, separable, countably compact Hausdorff space that is
not compact is again first countable, separable, Hausdorff, countably compact and not compact, and
it is not weakly locally compact. -/
theorem nyikos_pi_nat {Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y]
    [SeparableSpace Y] [T2Space Y] [CountablyCompactSpace Y] (h : ¬CompactSpace Y) :
    FirstCountableTopology (ℕ → Y) ∧ SeparableSpace (ℕ → Y) ∧ T2Space (ℕ → Y) ∧
      CountablyCompactSpace (ℕ → Y) ∧ ¬CompactSpace (ℕ → Y) ∧
      ¬WeaklyLocallyCompactSpace (ℕ → Y) :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance,
    compactSpace_pi_nat_iff.not.2 h, weaklyLocallyCompactSpace_pi_nat_iff.not.2 h⟩

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.PartitionTopology
section _Consolidated_007

/-!
# Arbitrary partition topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.PartitionTopology
variable {X I : Type*}

/-- The partition topology whose blocks are the fibres of a map. -/
@[instance_reducible]
def topology (f : X → I) : TopologicalSpace X := .induced f ⊥

/-- Open sets are exactly unions of whole fibres. -/
theorem isOpen_iff (f : X → I) (s : Set X) :
    IsOpen[topology f] s ↔ ∀ x y, f x = f y → x ∈ s → y ∈ s := by
  constructor
  · rintro ⟨t, _, rfl⟩ x y h hx
    simpa only [mem_preimage, ← h] using hx
  · intro h
    refine ⟨f '' s, trivial, ?_⟩
    ext x
    exact ⟨fun ⟨y, hy, he⟩ ↦ h y x he hy, fun hx ↦ ⟨x, hx, rfl⟩⟩

/-- Every open set in a partition topology is closed. -/
theorem isClosed_of_isOpen (f : X → I) {s : Set X} (hs : IsOpen[topology f] s) :
    IsClosed[topology f] s := by
  let : TopologicalSpace X := topology f
  apply isOpen_compl_iff.mp
  apply (isOpen_iff f _).mpr
  intro x y h hx hy
  exact hx ((isOpen_iff f s).mp hs y x h.symm hy)

/-- A block, equipped with the indiscrete topology. -/
abbrev Block (f : X → I) (i : I) := WithTopology {x // f x = i} ⊤

/-- The set-theoretic identification with the disjoint union of the fibres. -/
def blockEquiv (f : X → I) : (Σ i, Block f i) ≃ WithTopology X (topology f) :=
  ((Equiv.sigmaCongrRight fun i ↦ WithTopology.equiv {x // f x = i} ⊤).trans
    (Equiv.sigmaFiberEquiv f)).trans (WithTopology.equiv X (topology f)).symm

private theorem indiscrete_open_iff {A : Type*} (s : Set (WithTopology A ⊤)) :
    IsOpen s ↔ ∀ x y, x ∈ s → y ∈ s := by
  rw [WithTopology.isOpen_iff, TopologicalSpace.isOpen_top_iff]
  constructor
  · rintro (h | h) x y hx
    · have : WithTopology.ofTopology x ∈ (WithTopology.toTopology ⊤ ⁻¹' s) := hx
      rw [h] at this
      exact this.elim
    · have : WithTopology.ofTopology y ∈ (WithTopology.toTopology ⊤ ⁻¹' s) := by
        rw [h]; trivial
      exact this
  · intro h
    by_cases hn : s.Nonempty
    · right
      obtain ⟨x, hx⟩ := hn
      ext y
      exact iff_true_intro (h x (WithTopology.toTopology ⊤ y) hx)
    · left
      simp only [not_nonempty_iff_eq_empty] at hn
      simp only [hn, preimage_empty]

/-- A partition space is the topological sum of its indiscrete blocks. -/
def blockHomeomorph (f : X → I) : (Σ i, Block f i) ≃ₜ WithTopology X (topology f) :=
  (blockEquiv f).toHomeomorph (by
    intro s
    rw [isOpen_sigma_iff, WithTopology.isOpen_iff, isOpen_iff]
    constructor
    · intro h x y hxy hx
      have hi := (indiscrete_open_iff _).mp (h (f x))
      exact hi (WithTopology.toTopology ⊤ ⟨x, rfl⟩)
        (WithTopology.toTopology ⊤ ⟨y, hxy.symm⟩) hx
    · intro h i
      apply (indiscrete_open_iff _).mpr
      intro x y hx
      exact h (WithTopology.ofTopology x).val (WithTopology.ofTopology y).val
        ((WithTopology.ofTopology x).property.trans (WithTopology.ofTopology y).property.symm) hx)

/-- Equality classes give the discrete topology. -/
theorem topology_id : topology (id : X → X) = ⊥ := by
  exact @induced_id X ⊥

/-- A single block gives the indiscrete topology. -/
theorem topology_const (i : I) : topology (fun _ : X ↦ i) = ⊤ := by
  ext s
  rw [isOpen_iff, TopologicalSpace.isOpen_top_iff]
  constructor
  · intro h
    by_cases hs : s.Nonempty
    · right
      obtain ⟨x, hx⟩ := hs
      exact eq_univ_of_forall (fun y ↦ h x y rfl hx)
    · exact Or.inl (not_nonempty_iff_eq_empty.mp hs)
  · rintro (rfl | rfl) <;> simp

/-- The canonical odd–even topology is this fibre construction. -/
theorem oddEven_eq : topology (fun n : ℕ ↦ n / 2) = oddEvenTopology := rfl

/-- The deleted-integer topology is the partition into equal integer parts. -/
theorem deletedInteger_eq :
    topology (fun x : DeletedInteger.Carrier ↦ ⌊(x : ℝ)⌋) = deletedIntegerTopology := rfl

/-- Any equivalence relation gives the partition topology of its equivalence classes. -/
theorem isOpen_quotient_iff (r : Setoid X) (s : Set X) :
    IsOpen[topology (Quotient.mk r)] s ↔ ∀ x y, r x y → x ∈ s → y ∈ s := by
  simp only [isOpen_iff, Quotient.eq]

end TopologyByExample.PartitionTopology

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.PointTests
section _Consolidated_008

/-!
# Generic points, focal points and testing by compact spaces

A closed embedding pulls the tests for compact coherence back to closed
subspaces of the test domains. For compact generation we can also work
with open subspaces of the test domains, which are locally compact Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u
variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every nonempty open subspace still has a generic point, so is contractible. -/
theorem HasGenericPoint.localContractible [h : HasGenericPoint X] :
    LocalHomotopy.LocalContractible X := by
  obtain ⟨p, hp⟩ := h.out
  intro x U hu
  obtain ⟨V, hsub, ho, hx⟩ := mem_nhds_iff.mp hu
  have hv := (hp x).mem_open ho hx
  have : HasGenericPoint V :=
    ⟨⟨p, hv⟩, fun z ↦ IsInducing.subtypeVal.specializes_iff.mp (hp z.val)⟩
  exact ⟨V, ho.mem_nhds hx, ho, hsub, HasGenericPoint.contractible⟩

/-- A generic point gives a homotopy unit for the constant multiplication. -/
theorem HasGenericPoint.hSpace [h : HasGenericPoint X] : AdmitsHSpaceStructure X :=
  admitsHSpace_of_generic_point h.out.choose h.out.choose_spec

/-- A focal point gives a homotopy unit for the constant multiplication. -/
theorem HasFocalPoint.hSpace [h : HasFocalPoint X] : AdmitsHSpaceStructure X :=
  admitsHSpace_of_specializes h.out.choose h.out.choose_spec

/-- No family of proper open sets covers a focal point. -/
theorem HasFocalPoint.omegaRothberger [h : HasFocalPoint X] :
    CoverGames.Wins .omega .one .sequence X := by
  obtain ⟨p, hp⟩ := iff_unique_nhds.mp h
  refine ⟨fun _ _ ↦ ∅, fun _ _ _ _ ↦ rfl, fun U hu ↦ False.elim ?_⟩
  obtain ⟨V, hv, hsub⟩ := (hu 0).2.2.2 _ (finite_singleton p)
  exact (hu 0).2.2.1 (by intro h; cases h) ((hp V (((hu 0).2.1 _ hv).mem_nhds
    (hsub (mem_singleton _)))) ▸ hv)

namespace CompactTests

/-- Compact coherence passes to closed subspaces. -/
theorem coherent_closed {i : X → Y} (hi : IsClosedEmbedding i)
    [CompactlyCoherentSpace Y] : CompactlyCoherentSpace X := by
  apply CompactlyCoherentSpace.of_isClosed
  intro A ha
  rw [← hi.injective.preimage_image A]
  apply IsClosed.preimage hi.continuous
  apply (CompactlyCoherentSpace.isClosed_iff _).mpr
  intro K hk
  have hc := hi.isClosed_range.preimage (continuous_subtypeVal (p := (· ∈ K)))
  let S := (Subtype.val : K → Y) ⁻¹' range i
  let g : S → i ⁻¹' K := fun z ↦ ⟨(hi.isEmbedding.toHomeomorph).symm
      ⟨z.val.val, z.property⟩, by
    change i (hi.isEmbedding.toHomeomorph.symm ⟨z.val.val, z.property⟩) ∈ K
    convert z.val.property using 1
    exact congrArg Subtype.val (hi.isEmbedding.toHomeomorph.apply_symm_apply _)⟩
  have he (z : S) : i (g z).val = z.val.val :=
    congrArg Subtype.val (hi.isEmbedding.toHomeomorph.apply_symm_apply _)
  have hg : Continuous g := IsInducing.subtypeVal.continuous_iff.mpr
    (hi.isEmbedding.isInducing.continuous_iff.mpr (by
      change Continuous fun z : S ↦ i (g z).val
      simp_rw [he]
      exact continuous_subtypeVal.comp continuous_subtypeVal))
  have hclosed := (ha _ (hi.isCompact_preimage hk)).preimage hg
  convert hc.isClosedEmbedding_subtypeVal.isClosedMap _ hclosed using 1
  ext z
  constructor
  · rintro ⟨x, hx, hz⟩
    let w : S := ⟨z, x, hz⟩
    exact ⟨w, show (g w).val ∈ A by
      rw [hi.injective ((he w).trans hz.symm)]
      exact hx, rfl⟩
  rintro ⟨w, hw, rfl⟩
  exact ⟨_, hw, he w⟩

/-- An open subspace of a compactly generated space is compactly generated. -/
theorem generated_open {i : X → Y} (hi : IsOpenEmbedding i)
    [CompactlyGeneratedSpace Y] : CompactlyGeneratedSpace X := by
  apply compactlyGeneratedSpace_of_isOpen
  intro A ha
  rw [← hi.injective.preimage_image A]
  apply IsOpen.preimage hi.continuous
  apply CompactlyGeneratedSpace.isOpen'
  intro K _ _ _ f hf
  let S := f ⁻¹' range i
  have ho : IsOpen S := hi.isOpen_range.preimage hf
  let g : S → X := fun z ↦ hi.isEmbedding.toHomeomorph.symm ⟨f z.val, z.property⟩
  have he (z : S) : i (g z) = f z.val :=
    congrArg Subtype.val (hi.isEmbedding.toHomeomorph.apply_symm_apply _)
  have hg : Continuous g := hi.isEmbedding.isInducing.continuous_iff.mpr (by
    change Continuous fun z : S ↦ i (g z)
    simp_rw [he]
    exact hf.comp continuous_subtypeVal)
  have : LocallyCompactSpace S := ho.locallyCompactSpace
  have hop : IsOpen (g ⁻¹' A) := CompactlyGeneratedSpace.isOpen' fun L _ _ _ j hj ↦
    ha L (g ∘ j) (hg.comp hj)
  convert ho.isOpenEmbedding_subtypeVal.isOpenMap _ hop using 1
  ext z
  constructor
  · rintro ⟨x, hx, hz⟩
    let w : S := ⟨z, x, hz⟩
    exact ⟨w, show g w ∈ A by
      rw [hi.injective ((he w).trans hz.symm)]
      exact hx, rfl⟩
  rintro ⟨w, hw, rfl⟩
  exact ⟨_, hw, he w⟩

/-- Retracts inherit compact coherence. -/
theorem coherent_retract {i : X → Y} {r : Y → X} (hi : Continuous i)
    (hr : Continuous r) (he : Function.LeftInverse r i)
    [CompactlyCoherentSpace Y] : CompactlyCoherentSpace X := by
  apply CompactlyCoherentSpace.of_isOpen_forall_compactSpace
  intro A ha
  have hop : IsOpen (r ⁻¹' A) := (CompactlyCoherentSpace.isOpen_iff_forall_compactSpace _).mpr
    fun K _ _ f hf ↦ ha K (r ∘ f) (hr.comp hf)
  have hl : (r ∘ i) ⁻¹' A = A := congrArg (fun f : X → X ↦ f ⁻¹' A) he.id
  rw [← hl, preimage_comp]
  exact hop.preimage hi

/-- Both factors of a nonempty product inherit compact coherence. -/
theorem coherent_factors [Nonempty X] [Nonempty Y] (h : CompactlyCoherentSpace (X × Y)) :
    CompactlyCoherentSpace X ∧ CompactlyCoherentSpace Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact ⟨coherent_retract (continuous_id.prodMk (continuous_const (y := y))) continuous_fst
      (fun _ ↦ rfl),
    coherent_retract ((continuous_const (y := x)).prodMk continuous_id) continuous_snd
      (fun _ ↦ rfl)⟩

end CompactTests

/-- The original space is closed in its closed extension. -/
theorem ClosedExtension.coherentBase [CompactlyCoherentSpace (ClosedExtension X)] :
    CompactlyCoherentSpace X :=
  CompactTests.coherent_closed isClosedEmbedding_some

/-- The original space is open in its open extension. -/
theorem OpenExtension.generatedBase [CompactlyGeneratedSpace (OpenExtension X)] :
    CompactlyGeneratedSpace X :=
  CompactTests.generated_open isOpenEmbedding_some

/-- Finite covering dimension passes to the closed copy of the original space. -/
theorem ClosedExtension.finiteDimensionalBase [FiniteDimensionalSpace (ClosedExtension X)] :
    FiniteDimensionalSpace X :=
  PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding isClosedEmbedding_some

end TopologyByExample

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.SineResolutionCovers
section _Consolidated_009

/-!
# Countable linear covers survive sine insertion

The inserted interval is one new cover member. All other members are lifted
pieces of the old cover a positive distance from the exceptional point.
Their real coordinates remain injective because projection is one-to-one
away from the inserted fibre. Pairing natural indices gives an actual
countable cover of the new space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample

namespace SineInsertion

variable {X : Type*} [MetricSpace X] (D : CountableLinearCover X) (p : X)

/-- An old cover member lifted a fixed positive distance from the inserted fibre. -/
def awayPiece (n k : ℕ) : Set (Resolution p) :=
  {z | projection p z ∈ D.piece n ∧ 1 / ((k : ℝ) + 1) ≤ dist (projection p z) p}

/-- Every point in an away piece projects away from the exceptional point. -/
theorem awayPiece_ne {n k : ℕ} {z : Resolution p} (hz : z ∈ awayPiece D p n k) :
    projection p z ≠ p := by
  intro he
  have hpos : 0 < 1 / ((k : ℝ) + 1) := by positivity
  have h := hz.2
  rw [he, dist_self] at h
  exact not_le_of_gt hpos h

/-- Every away piece is closed. -/
theorem isClosed_awayPiece (n k : ℕ) : IsClosed (awayPiece D p n k) :=
  ((D.compact n).isClosed.preimage (projection p).continuous).inter
    (isClosed_le continuous_const ((projection p).continuous.dist continuous_const))

/-- The old real coordinate lifts continuously to an away piece. -/
def awayCoordinate (n k : ℕ) : C(awayPiece D p n k, ℝ) :=
  (D.coordinate n).comp
    ⟨fun z ↦ ⟨projection p z.val, z.property.1⟩,
      ((projection p).continuous.comp continuous_subtypeVal).subtype_mk _⟩

/-- The lifted real coordinate is injective because its points avoid the exceptional fibre. -/
theorem injective_awayCoordinate (n k : ℕ) : Function.Injective (awayCoordinate D p n k) := by
  intro a b hab
  have he : projection p a.val = projection p b.val :=
    congrArg Subtype.val (D.injective n hab)
  apply Subtype.ext
  apply Subtype.ext
  apply Prod.ext he
  have ha := a.val.property.2.resolve_left (awayPiece_ne D p a.property)
  have hb := b.val.property.2.resolve_left (awayPiece_ne D p b.property)
  change a.val.val.2 = b.val.val.2
  rw [ha, hb]
  exact congrArg (fun x ↦ Real.sin (dist x p)⁻¹) he

/-- A radial sine point resolution has an explicit countable compact linear cover. -/
def resolutionLinearCover [CompactSpace X] : CountableLinearCover (Resolution p) where
  piece
    | 0 => projection p ⁻¹' {p}
    | m + 1 => awayPiece D p (Nat.unpair m).1 (Nat.unpair m).2
  compact
    | 0 => (isClosed_singleton.preimage (projection p).continuous).isCompact
    | m + 1 => (isClosed_awayPiece D p _ _).isCompact
  covers z := by
    by_cases hz : projection p z = p
    · exact ⟨0, hz⟩
    · obtain ⟨n, hn⟩ := D.covers (projection p z)
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt (dist_pos.mpr hz)
      refine ⟨Nat.pair n k + 1, ?_⟩
      simpa only [Nat.unpair_pair] using (show z ∈ awayPiece D p n k from ⟨hn, hk.le⟩)
  coordinate
    | 0 => ⟨fun z ↦ z.val.val.2,
        continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)⟩
    | m + 1 => awayCoordinate D p _ _
  injective
    | 0 => by
      intro a b hab
      exact Subtype.ext (Subtype.ext (Prod.ext (a.property.trans b.property.symm) hab))
    | m + 1 => injective_awayCoordinate D p _ _

end SineInsertion
end TopologyByExample

end
end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.StationaryGraphTightness
section _Consolidated_010

/-!
# Obstructions in an uncollapsed stationary fibre

Pressing down gives a point approached by earlier points of the same fibre.
Its uncountable cofinality rules out countable tightness and a countable
intersection of open sets isolating it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.StationaryGraph

open Conj3ScatteredNormalZD StationaryOrdinal

private theorem approach (t : unitInterval) :
    ∃ x : Base, height frame x = t ∧ ∀ a < idx frame x,
      ∃ y : Base, height frame y = t ∧ a < idx frame y ∧ idx frame y < idx frame x := by
  classical
  by_contra hn
  have step (p : frame.levels) : ∃ a < p.val, frame.color p = t →
      ∀ y : Base, height frame y = t → a < idx frame y → ¬idx frame y < p.val := by
    by_cases ht : frame.color p = t
    · have h := not_forall.mp (fun h ↦ hn ⟨⟨p⟩,ht,h⟩)
      obtain ⟨a,ha⟩ := h
      simp only [not_forall, not_exists, not_and] at ha
      exact ⟨a,ha.choose,fun _ ↦ ha.choose_spec⟩
    obtain ⟨a,ha⟩ := frame.below p
    exact ⟨a,ha,fun h ↦ (ht h).elim⟩
  choose cut hcut hs using step
  obtain ⟨b,_,hb⟩ := frame.press t cut (fun _ ↦ 0) (fun x _ ↦ hcut x)
  obtain ⟨u,hu,ht,_,_⟩ := hb b
  obtain ⟨v,hv,ht',he,_⟩ := hb u.val
  exact hs v ht' ⟨u⟩ ht (he.symm ▸ hu) hv

private theorem cut_bound {ι : Type} [Countable ι] (x : Base) (l : ι → Index)
    (hl : ∀ n, l n < idx frame x) :
    ∃ a < idx frame x, ∀ n, l n ≤ a := by
  let f (n : ι) : Iio (idx frame x) := ⟨_,hl n⟩
  have hn : ¬IsCofinal (range f) := by
    intro h
    have hc := Order.cof_le h
    have hw : Order.cof (Iio (idx frame x)) = width := x.level.property
    rw [hw] at hc
    exact (aleph0_le_continuum.trans_lt (Order.lt_succ continuum)).not_ge
      (hc.trans (countable_range f).le_aleph0)
  unfold IsCofinal at hn
  push Not at hn
  obtain ⟨a,hh⟩ := hn
  exact ⟨a.val,a.property,fun n ↦ (hh _ (mem_range_self n)).le⟩

private theorem obstruction {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    (q : Base → Y) (hq : Continuous q) (t : unitInterval)
    (hinj : ∀ x : Base, height frame x = t → ∀ y, q y = q x → y = x)
    (hop : ∀ U : Set Base, IsOpen U → ∃ V : Set Y, IsOpen V ∧
      ∀ z : Base, height frame z = t → (q z ∈ V ↔ z ∈ U)) :
    ¬PerfectlyNormalSpace Y ∧ ¬CountablyTightSpace Y := by
  obtain ⟨x,ht,hx⟩ := approach t
  constructor
  · intro h
    obtain ⟨U,ho,he⟩ := (isClosed_singleton (x := q x)).isGδ.eq_iInter_nat
    have hm (n : ℕ) : q x ∈ U n := mem_iInter.mp (he ▸ mem_singleton _) n
    choose l hl V _ hv hs using fun n ↦ (ho n).preimage hq x (hm n)
    obtain ⟨a,ha,hal⟩ := cut_bound x l hl
    obtain ⟨y,hyt,hay,hyx⟩ := hx a ha
    have hy : q y ∈ ({q x} : Set Y) := by
      rw [he]
      exact mem_iInter.mpr fun n ↦
        hs n ⟨(hal n).trans_lt hay,hyx.le,(hyt.trans ht.symm).symm ▸ hv n⟩
    exact hyx.ne (congrArg (idx frame) (hinj x ht y hy))
  intro h
  let S := {y : Base | height frame y = t ∧ idx frame y < idx frame x}
  have hm : q x ∈ closure (q '' S) := by
    refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
    obtain ⟨a,ha,V,_,hv,hs⟩ := hu.preimage hq x hxu
    obtain ⟨y,hyt,hay,hyx⟩ := hx a ha
    exact ⟨q y,hs ⟨hay,hyx.le,(hyt.trans ht.symm).symm ▸ hv⟩,y,⟨hyt,hyx⟩,rfl⟩
  obtain ⟨C,hc,hcount,hcl⟩ := CountablyTightSpace.out _ _ hm
  have hin : InjOn q S := fun y _ z hz ↦ hinj z hz.1 y
  let A := S ∩ q ⁻¹' C
  have hc' : A.Countable := MapsTo.countable_of_injOn (f := q) (fun _ hm ↦ hm.2)
    (hin.mono inter_subset_left) hcount
  have := hc'.to_subtype
  obtain ⟨a,ha,hbound⟩ := cut_bound x (fun y : A ↦ idx frame y.val) (fun y ↦ y.property.1.2)
  obtain ⟨V,hv,hh⟩ := hop (box frame a (idx frame x) univ) (isOpen_box _ _ isOpen_univ)
  obtain ⟨w,hw,hwc⟩ := mem_closure_iff.mp hcl V hv ((hh x ht).mpr ⟨ha,le_rfl,trivial⟩)
  obtain ⟨y,hy,rfl⟩ := hc hwc
  exact (hbound ⟨y,hy,hwc⟩).not_gt ((hh y hy.1).mp hw).1

private theorem single_obstruction :
    ¬PerfectlyNormalSpace SpaceTS ∧ ¬CountablyTightSpace SpaceTS := by
  apply obstruction _ (continuous_collapseOneMap (fibre 0)) 1
  · intro x hx y hy
    have he : collapseOneMap (fibre 0) x = .of ⟨x,disjoint_right.mp disj hx⟩ :=
      collapseOneMap_eq_of_iff.mpr rfl
    exact collapseOneMap_eq_of_iff.mp (hy.trans he)
  intro U hu
  refine ⟨_,isOpen_image_collapseOneMap_of_disjoint (hu.sdiff (closed_fibre 0))
    disjoint_sdiff_left,?_⟩
  intro z hz
  have he : collapseOneMap (fibre 0) z = .of ⟨z,disjoint_right.mp disj hz⟩ :=
    collapseOneMap_eq_of_iff.mpr rfl
  constructor
  · rintro ⟨w,hw,hwe⟩
    exact (show w = z from collapseOneMap_eq_of_iff.mp (hwe.trans he)) ▸ hw.1
  exact fun h ↦ ⟨z,⟨h,disjoint_right.mp disj hz⟩,rfl⟩

private theorem double_obstruction :
    ¬PerfectlyNormalSpace SpaceNotTS ∧ ¬CountablyTightSpace SpaceNotTS := by
  let t : unitInterval := ⟨1/2,by norm_num,by norm_num⟩
  have h0 : t ≠ 0 := fun h ↦ (by norm_num : (1:ℝ)/2 ≠ 0) (congrArg Subtype.val h)
  have h1 : t ≠ 1 := fun h ↦ (by norm_num : (1:ℝ)/2 ≠ 1) (congrArg Subtype.val h)
  have he (x : Base) (hx : height frame x = t) :
      collapseTwoMap (fibre 0) (fibre 1) x =
        .of ⟨x,fun h ↦ h0 (hx.symm.trans h),fun h ↦ h1 (hx.symm.trans h)⟩ :=
    collapseTwoMap_eq_of_iff.mpr rfl
  apply obstruction _ (continuous_collapseTwoMap (fibre 0) (fibre 1)) t
  · exact fun x hx _ hy ↦ collapseTwoMap_eq_of_iff.mp (hy.trans (he x hx))
  intro U hu
  refine ⟨_,isOpen_image_collapseTwoMap_of_saturated disj
    (hu.sdiff ((closed_fibre 0).union (closed_fibre 1)))
    (.inr (disjoint_sdiff_left.mono_right subset_union_left))
    (.inr (disjoint_sdiff_left.mono_right subset_union_right)),?_⟩
  intro z hz
  constructor
  · rintro ⟨w,hw,hwe⟩
    exact (show w = z from collapseTwoMap_eq_of_iff.mp (hwe.trans (he z hz))) ▸ hw.1
  exact fun h ↦ ⟨z,⟨h,fun e ↦ e.elim (fun h ↦ h0 (hz.symm.trans h))
    (fun h ↦ h1 (hz.symm.trans h))⟩,rfl⟩

/-- The single-fibre quotient is not perfectly normal. -/
theorem SpaceTS.not_perfectlyNormalSpace : ¬PerfectlyNormalSpace SpaceTS := single_obstruction.1

/-- The single-fibre quotient is not countably tight. -/
theorem SpaceTS.not_countablyTightSpace : ¬CountablyTightSpace SpaceTS := single_obstruction.2

/-- The double-fibre quotient is not perfectly normal. -/
theorem SpaceNotTS.not_perfectlyNormalSpace : ¬PerfectlyNormalSpace SpaceNotTS :=
  double_obstruction.1

/-- The double-fibre quotient is not countably tight. -/
theorem SpaceNotTS.not_countablyTightSpace : ¬CountablyTightSpace SpaceNotTS :=
  double_obstruction.2

end TopologyByExample.StationaryGraph

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.TightMore
section _Consolidated_011

/-!
# Radiality and sequential properties of quotients and cocountable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open Cardinal Ordinal
universe u

private theorem omegaEmbedding {Y : Type u} [Uncountable Y] : Nonempty (OmegaOne ↪ Y) := by
  have h : #(ULift.{u} OmegaOne) ≤ #Y := by
    have ho : #OmegaOne = ℵ₁ := by
      change #(ω₁ : Ordinal.{0}).ToType = _
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rw [mk_uLift, ho, lift_aleph, Ordinal.lift_one]
    exact aleph_one_le_iff.mpr (aleph0_lt_mk_iff.mpr inferInstance)
  obtain ⟨f⟩ := (Cardinal.le_def _ _).mp h
  exact ⟨(Equiv.ulift.symm.toEmbedding).trans f⟩

private theorem cocountable_radial {Y : Type u} [TopologicalSpace Y]
    (h : ∀ (A : Set Y) (x : Y), x ∈ closure A → x ∉ A →
      ¬A.Countable ∧ ∀ U, IsOpen U → x ∈ U → Uᶜ.Countable) :
    RadialSpace Y := by
  apply RadialSpace.of_net
  intro A x hx
  by_cases ha : x ∈ A
  · exact ⟨ℕ, inferInstance, inferInstance, inferInstance, fun _ ↦ x, fun _ ↦ ha,
      tendsto_const_nhds⟩
  obtain ⟨hn, hu⟩ := h A x hx ha
  have : Uncountable A := ⟨fun hA ↦ hn (Set.countable_coe_iff.mp hA)⟩
  obtain ⟨e⟩ := omegaEmbedding (Y := A)
  let f : OmegaOne → Y := fun i ↦ e i
  refine ⟨OmegaOne, inferInstance, inferInstance, inferInstance, f, fun i ↦ (e i).property,
    tendsto_nhds.mpr ?_⟩
  intro U ho hm
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  obtain ⟨i, hi⟩ := OmegaOne.bddAbove_of_countable ((hu U ho hm).preimage hf)
  filter_upwards [eventually_gt_atTop i] with j hj
  by_contra hn
  exact hj.not_ge (hi (show j ∈ f ⁻¹' Uᶜ from hn))

/-- A cocountable space is radial, with an injective ω₁-sequence for each new limit. -/
theorem CocountableTopology.radial {Y : Type u} : RadialSpace (CocountableTopology Y) := by
  apply cocountable_radial
  intro A x hx hn
  exact ⟨fun hc ↦ hn (hc.isClosed_cocountableTopology.closure_subset hx),
    fun U ho hm ↦ isOpen_iff.mp ho ⟨x, hm⟩⟩

/-- A fortissimo space is radial at its exceptional point as well as the isolated points. -/
theorem Fortissimo.radial {Y : Type u} : RadialSpace (Fortissimo Y) := by
  apply cocountable_radial
  intro A x hx hn
  have hp : x = point := by
    by_contra he
    obtain ⟨y, heq, hy⟩ := mem_closure_iff.mp hx {x}
      (isOpen_of_point_notMem (Ne.symm he)) rfl
    exact hn ((show y = x from heq) ▸ hy)
  subst x
  refine ⟨fun hc ↦ hn ((isClosed_of_countable (hc.preimage some_injective)).closure_subset hx),
    fun U ho hm ↦ ?_⟩
  refine ((isOpen_iff.mp ho hm).image some).mono ?_
  intro z hz
  cases z with
  | point => exact (hz hm).elim
  | coe y => exact ⟨y, hz, rfl⟩

/-- Collapsing the integers is a closed quotient of the real line. -/
theorem CountableBouquet.frechet : FrechetUrysohnSpace CountableBouquet :=
  CompactHausdorff.frechetUrysohn_of_isClosedMap_surjective Collapse.continuous_mk
    (Collapse.isClosedMap_mk isClosed_integerPoints) Collapse.surjective_mk

/-- The wedge of radial lines is a closed quotient of a metrizable space. -/
theorem RadialInterval.frechet : FrechetUrysohnSpace RadialInterval := by
  obtain ⟨e⟩ := nonempty_homeomorph_wedge
  exact (Homeomorph.frechetUrysohnSpace_iff e).mpr
    (CompactHausdorff.frechetUrysohn_of_isClosedMap_surjective Collapse.continuous_mk
      (Collapse.isClosedMap_mk isClosed_zeroSet) Collapse.surjective_mk)

/-- In the radial plane, sequential closedness can be tested line by line. -/
theorem RadialPlane.sequential : SequentialSpace RadialPlane :=
  ⟨fun {_} hs ↦ isClosed_iff.mpr fun p v ↦ isSeqClosed_iff_isClosed.mp
    (hs.preimage (continuous_line p v).seqContinuous)⟩

/-- The two-point indiscrete factor poses no constraint on convergence. -/
theorem CocountableReal.double_radial :
    RadialSpace (CocountableTopology ℝ × WithTopology Bool ⊤) := by
  apply RadialSpace.of_net
  intro A x hx
  obtain ⟨S, hn, hl, hw, hs, ht⟩ := (CocountableTopology.radial (Y := ℝ)).out
    (Prod.fst '' A) x.1 (image_closure_subset_closure_image continuous_fst ⟨x, hx, rfl⟩)
  choose f hf he using fun i : S ↦ hs i.property
  refine ⟨S, hn, hl, hw, f, hf, ?_⟩
  let L := @atTop S hl.toPreorder
  have h₂ : Tendsto (fun i ↦ (f i).2) L (𝓝 x.2) := by
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    rcases (IndiscreteTopology.isOpen_iff _).mp ho with h | h
    · simp_all only [nonempty_subtype, Subtype.forall, isOpen_empty, mem_empty_iff_false]
    · simp_all only [nonempty_subtype, Subtype.forall, isOpen_univ, mem_univ, preimage_univ,
        univ_mem]
  have h₁ : Tendsto (fun i ↦ (f i).1) L (𝓝 x.1) := by
    rw [show (fun i ↦ (f i).1) = Subtype.val from funext he]
    exact ht
  exact h₁.prodMk_nhds h₂

/-- The two-point fibres over a compact projection have finite union. -/
theorem CocountableReal.double_anticompact :
    AnticompactSpace (CocountableTopology ℝ × WithTopology Bool ⊤) := by
  constructor
  intro K hK
  have h := AnticompactSpace.finite_of_isCompact _ (hK.image continuous_fst)
  have : Finite (WithTopology Bool ⊤) := by infer_instance
  exact (h.prod (finite_univ (α := WithTopology Bool ⊤))).subset
    (fun p hp ↦ ⟨mem_image_of_mem _ hp, trivial⟩)

namespace ConvergingSequenceNonHausdorff

open _root_.OnePoint

/-- Compactness can be checked on the clopen copies, with a compactness
condition at infinity when the compact set misses that point. -/
theorem kc : KCSpace (OnePoint (OnePoint SequentialFan × ℕ)) := by
  constructor
  intro K hK
  have hc : IsClosed (OnePoint.some ⁻¹' K) := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    rintro ⟨z,n⟩ hz
    have he : IsOpenEmbedding (incl n) :=
      IsOpenEmbedding.of_continuous_injective_isOpenMap (continuous_incl n) (incl_injective n)
        (isOpenMap_incl n)
    have hk : IsCompact (incl n ⁻¹' K) := by
      rw [he.isEmbedding.isCompact_iff, image_preimage_eq_inter_range]
      exact hK.inter_right (isClosed_range_incl n)
    have h := DomainTheorySeedValues.opcSequentialFan_kcSpace.isClosed_of_isCompact _ hk
    exact mem_of_superset
      ((((isOpenMap_incl n) _ h.isOpen_compl).preimage continuous_coe).mem_nhds
        (show (z,n) ∈ OnePoint.some ⁻¹' _ from ⟨z,hz,rfl⟩))
      (by rintro x ⟨y,hy,heq⟩; exact fun hx ↦ hy (show incl n y ∈ K by rw [heq]; exact hx))
  by_cases h : ∞ ∈ K
  · exact (isClosed_iff_of_mem h).mpr hc
  refine (isClosed_iff_of_notMem h).mpr ⟨hc, ?_⟩
  rw [isOpenEmbedding_coe.isEmbedding.isCompact_iff, image_preimage_eq_inter_range,
    inter_eq_self_of_subset_left]
  · exact hK
  · rw [← compl_infty]
    exact fun p hp he ↦ h ((show p = ∞ from he) ▸ hp)

end ConvergingSequenceNonHausdorff

namespace OpcRationals

open _root_.OnePoint

/-- In a metric space a set with noncompact closure admits a sequence escaping
every compact subset. -/
private theorem escape {Y : Type*} [MetricSpace Y] {S : Set Y}
    (hn : ¬IsCompact (closure S)) :
    ∃ u : ℕ → Y, (∀ n, u n ∈ S) ∧ ∀ K : Set Y, IsCompact K → ∀ᶠ n in atTop, u n ∉ K := by
  rw [isCompact_iff_isSeqCompact, IsSeqCompact] at hn
  push Not at hn
  obtain ⟨v, hv, he⟩ := hn
  choose u hu hd using fun n ↦ Metric.mem_closure_iff.mp (hv n) (1 / (n + 1 : ℝ))
    (by positivity)
  refine ⟨u, hu, fun K hk ↦ ?_⟩
  by_contra h
  have hfreq : ∃ᶠ n in atTop, u n ∈ K := h
  obtain ⟨a, -, φ, hm, ht⟩ := hk.isSeqCompact.subseq_of_frequently_in hfreq
  have ha : a ∈ closure S :=
    isClosed_closure.mem_of_tendsto ht (Eventually.of_forall fun n ↦ subset_closure (hu (φ n)))
  apply he a ha φ hm
  have h₁ : Tendsto (fun n ↦ 1 / ((φ n : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat.comp hm.tendsto_atTop
  have h₂ := h₁.add (tendsto_iff_dist_tendsto_zero.mp ht)
  rw [zero_add] at h₂
  rw [tendsto_iff_dist_tendsto_zero]
  exact squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦
    (dist_triangle _ (u (φ n)) _).trans (add_le_add_left (hd (φ n)).le _)) h₂

/-- At infinity use a sequence with no convergent subsequence in the rationals. -/
theorem frechet : FrechetUrysohnSpace (OnePoint ℚ) := by
  constructor
  intro A x hx
  cases x with
  | coe q =>
    have hq : q ∈ closure (OnePoint.some ⁻¹' A) :=
      isOpenEmbedding_coe.isOpenMap.preimage_closure_subset_closure_preimage hx
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hq
    exact ⟨fun n ↦ ↑(u n), hu, (continuous_coe.tendsto _).comp ht⟩
  | infty =>
    by_cases h : ∞ ∈ A
    · exact ⟨fun _ ↦ ∞, fun _ ↦ h, tendsto_const_nhds⟩
    let S := (OnePoint.some ⁻¹' A : Set ℚ)
    have hn : ¬IsCompact (closure S) := by
      intro hk
      have hs : A ⊆ OnePoint.some '' closure S := by
        intro p hp
        obtain ⟨q, rfl⟩ := ne_infty_iff_exists.mp (show p ≠ ∞ from fun he ↦ h (he ▸ hp))
        exact ⟨q, subset_closure hp, rfl⟩
      exact infty_notMem_image_coe
        (closure_minimal hs (isClosed_image_coe.mpr ⟨isClosed_closure, hk⟩) hx)
    obtain ⟨u, hu, he⟩ := escape hn
    refine ⟨fun n ↦ ↑(u n), hu, tendsto_nhds.mpr fun U ho hm ↦ ?_⟩
    filter_upwards [he _ ((isOpen_iff_of_mem hm).mp ho).2] with n hn
    exact not_not.mp hn

end OpcRationals

end TopologyByExample

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.YokoyamaDeGrootDual
section _Consolidated_012

/-!
# Yokoyama (2026): a counterexample to Kovár's problem on de Groot dual iterations

This file formalizes Tomoo Yokoyama, *A counterexample to a problem on de Groot dual iterations*
(arXiv:2612.08431, December 2026), resolving Problem 1.8 of M. M. Kovár (*Topology Appl.* 146–147,
2005, 83–89):

For any topology `τ` on `X`, let `τ^d` denote its de Groot dual (cocompact) topology, whose closed
sets are generated by the compact saturated subsets `Φ_τ` of `(X, τ)`, and let `τ ∧ τ'` denote the
coarser intersection topology (`τ ⊔ τ'` in Mathlib's `TopologicalSpace` lattice).

* `isOpen_deGrootDual_cube_imp`: for every topology `τ`, every `τ^{ddd}`-open set is
  `(τ ∧ τ^{dd})^d`-open (Lemma 3 of Yokoyama).
* `yokoyama_counterexample`: on `X = {z} ⊔ ℕ ⊔ (ℕ* × ℕ)` with Yokoyama's topology `τ`,
  `τ^{ddd} ≠ (τ ∧ τ^{dd})^d`; specifically, `{z} ∪ ℕ` is closed in `(τ ∧ τ^{dd})^d` but not in
  `τ^{ddd}` (Theorem 1 of Yokoyama).

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.YokoyamaDeGrootDual

/-! ### General definitions for the de Groot dual -/

/-- The family `Φ_t` of compact saturated subsets of `(X, t)`. -/
def compactSaturated {X : Type*} (t : TopologicalSpace X) : Set (Set X) :=
  {K : Set X | @IsCompact X t K ∧ @IsSaturated X t K}

/-- The de Groot dual (cocompact) topology `t^d`, generated by the complements of compact
saturated sets of `t`. -/
@[instance_reducible]
def deGrootDual {X : Type*} (t : TopologicalSpace X) : TopologicalSpace X :=
  TopologicalSpace.generateFrom {U : Set X | Uᶜ ∈ compactSaturated t}

/-- The intersection topology `t₁ ∧ t₂` (whose open sets are those open in both `t₁` and `t₂`). -/
@[instance_reducible]
def meetTop {X : Type*} (t₁ t₂ : TopologicalSpace X) : TopologicalSpace X :=
  t₁ ⊔ t₂

theorem isOpen_meetTop_iff {X : Type*} (t₁ t₂ : TopologicalSpace X) (U : Set X) :
    @IsOpen X (meetTop t₁ t₂) U ↔ @IsOpen X t₁ U ∧ @IsOpen X t₂ U :=
  Iff.rfl

theorem isClosed_meetTop_iff {X : Type*} (t₁ t₂ : TopologicalSpace X) (F : Set X) :
    @IsClosed X (meetTop t₁ t₂) F ↔ @IsClosed X t₁ F ∧ @IsClosed X t₂ F := by
  simp only [← isOpen_compl_iff, isOpen_meetTop_iff]

/-- Every compact saturated set of `t` is closed in `t^d`. -/
theorem isClosed_deGrootDual_of_mem {X : Type*} (t : TopologicalSpace X) {K : Set X}
    (hK : K ∈ compactSaturated t) : @IsClosed X (deGrootDual t) K := by
  let : TopologicalSpace X := deGrootDual t
  rw [← isOpen_compl_iff]
  exact TopologicalSpace.isOpen_generateFrom_of_mem (by simpa using hK)

/-- The complements of `Φ_t` form a basis for `t^d` (since `Φ_t` is closed under finite unions
and contains `∅`). -/
theorem isOpen_deGrootDual_iff {X : Type*} (t : TopologicalSpace X) (U : Set X) :
    @IsOpen X (deGrootDual t) U ↔
      ∃ ℱ : Set (Set X), (∀ K ∈ ℱ, K ∈ compactSaturated t) ∧ U = ⋃ K ∈ ℱ, Kᶜ := by
  constructor
  · intro hU
    induction hU with
    | basic V hV =>
      exact ⟨{Vᶜ}, by simpa using hV, by simp⟩
    | univ =>
      refine ⟨{∅}, ?_, by simp⟩
      rintro _ rfl
      exact ⟨isCompact_empty, by
        rw [@isSaturated_iff_forall_specLE X t]
        intro _ h; exact False.elim h⟩
    | inter V₁ V₂ _ _ ih₁ ih₂ =>
      obtain ⟨ℱ₁, hℱ₁, rfl⟩ := ih₁
      obtain ⟨ℱ₂, hℱ₂, rfl⟩ := ih₂
      refine ⟨{K | ∃ K₁ ∈ ℱ₁, ∃ K₂ ∈ ℱ₂, K = K₁ ∪ K₂}, ?_, ?_⟩
      · rintro _ ⟨K₁, h₁, K₂, h₂, rfl⟩
        exact ⟨(hℱ₁ K₁ h₁).1.union (hℱ₂ K₂ h₂).1,
          @IsSaturated.union X t _ _ (hℱ₁ K₁ h₁).2 (hℱ₂ K₂ h₂).2⟩
      · ext x
        simp only [mem_inter_iff, mem_iUnion, mem_compl_iff, mem_ofPred_eq]
        constructor
        · rintro ⟨⟨K₁, h₁, hx₁⟩, ⟨K₂, h₂, hx₂⟩⟩
          exact ⟨K₁ ∪ K₂, ⟨K₁, h₁, K₂, h₂, rfl⟩, fun h ↦ h.elim hx₁ hx₂⟩
        · rintro ⟨_, ⟨K₁, h₁, K₂, h₂, rfl⟩, hx⟩
          exact ⟨⟨K₁, h₁, fun h ↦ hx (Or.inl h)⟩, ⟨K₂, h₂, fun h ↦ hx (Or.inr h)⟩⟩
    | sUnion 𝒮 _ ih =>
      choose ℱ hℱ hEq using ih
      refine ⟨⋃ V : 𝒮, ℱ V.val V.property, ?_, ?_⟩
      · intro K hK
        obtain ⟨V, hKV⟩ := mem_iUnion.mp hK
        exact hℱ V.val V.property K hKV
      · ext x
        simp only [mem_sUnion, mem_iUnion, mem_compl_iff]
        constructor
        · rintro ⟨V, hV, hxV⟩
          rw [hEq V hV] at hxV
          obtain ⟨K, hKV, hxK⟩ := mem_iUnion₂.mp hxV
          exact ⟨K, ⟨⟨V, hV⟩, hKV⟩, hxK⟩
        · rintro ⟨K, ⟨⟨V, hV⟩, hKV⟩, hxK⟩
          refine ⟨V, hV, ?_⟩
          rw [hEq V hV]
          exact mem_biUnion hKV hxK
  · rintro ⟨ℱ, hℱ, rfl⟩
    exact @isOpen_biUnion _ _ (deGrootDual t) _ _ fun K hK ↦
      TopologicalSpace.isOpen_generateFrom_of_mem (by simpa using hℱ K hK)

/-- A set `F` is closed in `t^d` iff `F = ⋂ K ∈ ℱ, K` for some family `ℱ ⊆ Φ_t`. -/
theorem isClosed_deGrootDual_iff {X : Type*} (t : TopologicalSpace X) (F : Set X) :
    @IsClosed X (deGrootDual t) F ↔
      ∃ ℱ : Set (Set X), (∀ K ∈ ℱ, K ∈ compactSaturated t) ∧ F = ⋂ K ∈ ℱ, K := by
  let : TopologicalSpace X := deGrootDual t
  rw [← isOpen_compl_iff, isOpen_deGrootDual_iff]
  constructor
  · rintro ⟨ℱ, hℱ, hEq⟩
    refine ⟨ℱ, hℱ, ?_⟩
    rw [← compl_compl F, hEq, compl_iUnion₂]
    simp only [compl_compl]
  · rintro ⟨ℱ, hℱ, rfl⟩
    exact ⟨ℱ, hℱ, by simp⟩

/-- Specialization in `t^d` is the reverse of specialization in `t` (Lemma 2 of Yokoyama). -/
theorem specLE_deGrootDual_iff {X : Type*} (t : TopologicalSpace X) (x y : X) :
    @SpecLE X (deGrootDual t) x y ↔ @SpecLE X t y x := by
  let : TopologicalSpace X := t
  rw [@specLE_iff_forall_isOpen X (deGrootDual t)]
  constructor
  · intro h
    rw [specLE_iff_forall_isOpen]
    intro U hUo hyU
    let K : Set X := {w : X | SpecLE y w}
    have hsat : IsSaturated K := by
      rw [isSaturated_iff_forall_specLE]
      intro a ha b hab
      exact specLE_iff_forall_isOpen.mpr fun V hVo hyV ↦
        specLE_iff_forall_isOpen.mp hab V hVo (specLE_iff_forall_isOpen.mp ha V hVo hyV)
    have hcomp : IsCompact K := by
      rw [isCompact_iff_finite_subcover]
      intro ι V hVo hcov
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (specLE_refl y))
      refine ⟨{i₀}, fun w hw ↦ ?_⟩
      exact mem_biUnion (Finset.mem_singleton_self i₀)
        (specLE_iff_forall_isOpen.mp hw (V i₀) (hVo i₀) hi₀)
    have hmem : K ∈ compactSaturated t := ⟨hcomp, hsat⟩
    have hopen : @IsOpen X (deGrootDual t) Kᶜ :=
      TopologicalSpace.isOpen_generateFrom_of_mem (by simpa using hmem)
    have hxK : x ∈ K := by
      by_contra hxnot
      exact (h Kᶜ hopen hxnot) (specLE_refl y)
    exact specLE_iff_forall_isOpen.mp hxK U hUo hyU
  · intro hyx U hUo hxU
    rw [isOpen_deGrootDual_iff] at hUo
    obtain ⟨ℱ, hℱ, rfl⟩ := hUo
    obtain ⟨K, hKℱ, hxK⟩ := mem_iUnion₂.mp hxU
    refine mem_biUnion hKℱ ?_
    intro hyK
    exact hxK (isSaturated_iff_forall_specLE.mp (hℱ K hKℱ).2 y hyK x hyx)

/-- Lemma 3 of Yokoyama: `t^{ddd} ⊆ (t ∧ t^{dd})^d` as families of open sets. -/
theorem isOpen_deGrootDual_cube_imp {X : Type*} (t : TopologicalSpace X) {U : Set X}
    (hU : @IsOpen X (deGrootDual (deGrootDual (deGrootDual t))) U) :
    @IsOpen X (deGrootDual (meetTop t (deGrootDual (deGrootDual t)))) U := by
  set ρ := deGrootDual (deGrootDual t)
  set σ := meetTop t ρ
  have hspec_ρ : ∀ x y : X, @SpecLE X ρ x y ↔ @SpecLE X t x y := fun x y ↦ by
    rw [specLE_deGrootDual_iff, specLE_deGrootDual_iff]
  have hspec_σ : ∀ x y : X, @SpecLE X σ x y ↔ @SpecLE X ρ x y := by
    intro x y
    rw [@specLE_iff_forall_isOpen X σ, @specLE_iff_forall_isOpen X ρ]
    constructor
    · intro h V hVo hxV
      -- `closure_t {y} = closure_ρ {y}` is closed in both `t` and `ρ`, hence in `σ`.
      by_contra hyV
      have hcl : {z : X | @SpecLE X t z y} = {z : X | @SpecLE X ρ z y} := by
        ext z; exact (hspec_ρ z y).symm
      have hcl_t : @IsClosed X t {z : X | @SpecLE X t z y} := @isClosed_closure X t {y}
      have hcl_ρ : @IsClosed X ρ {z : X | @SpecLE X ρ z y} := @isClosed_closure X ρ {y}
      have hcl_σ : @IsClosed X σ {z : X | @SpecLE X ρ z y} :=
        (isClosed_meetTop_iff t ρ _).mpr ⟨hcl ▸ hcl_t, hcl_ρ⟩
      have hx_not : x ∉ {z : X | @SpecLE X ρ z y} := fun hxy ↦
        hyV ((@specLE_iff_forall_isOpen X ρ x y).mp hxy V hVo hxV)
      have hopen_σ : @IsOpen X σ {z : X | @SpecLE X ρ z y}ᶜ := by
        let : TopologicalSpace X := σ
        exact isOpen_compl_iff.mpr hcl_σ
      have hy_not : y ∉ {z : X | @SpecLE X ρ z y} := h _ hopen_σ hx_not
      exact hy_not (@specLE_refl X ρ y)
    · intro h V hVo hxV
      exact h V hVo.2 hxV
  have hPhi : compactSaturated ρ ⊆ compactSaturated σ := by
    intro K ⟨hKcomp, hKsat⟩
    refine ⟨?_, ?_⟩
    · -- `σ` is coarser than `ρ`, so every `ρ`-compact set is `σ`-compact.
      rw [@isCompact_iff_finite_subcover X σ]
      intro ι V hVo hcov
      exact (@isCompact_iff_finite_subcover X ρ K).mp hKcomp V (fun i ↦ (hVo i).2) hcov
    · rw [@isSaturated_iff_forall_specLE X σ]
      intro x hx y hxy
      exact (@isSaturated_iff_forall_specLE X ρ K).mp hKsat x hx y ((hspec_σ x y).mp hxy)
  rw [isOpen_deGrootDual_iff] at hU ⊢
  obtain ⟨ℱ, hℱ, rfl⟩ := hU
  exact ⟨ℱ, fun K hK ↦ hPhi (hℱ K hK), rfl⟩

/-! ### Yokoyama's counterexample space -/

/-- Free ultrafilters on `ℕ` (those containing the cofinite filter). -/
abbrev FreeUltra := {𝒰 : Ultrafilter ℕ // (𝒰 : Filter ℕ) ≤ cofinite}

theorem freeUltra_nonempty : Nonempty FreeUltra := by
  have hne : (cofinite : Filter ℕ).NeBot := cofinite_neBot
  exact ⟨⟨Ultrafilter.of cofinite, Ultrafilter.of_le cofinite⟩⟩

theorem mem_freeUltra_of_cofinite (𝒰 : FreeUltra) {A : Set ℕ} (hA : Aᶜ.Finite) : A ∈ 𝒰.val :=
  𝒰.property hA

theorem exists_freeUltra_mem_of_infinite {A : Set ℕ} (hA : A.Infinite) :
    ∃ 𝒰 : FreeUltra, A ∈ 𝒰.val := by
  have hne : (cofinite ⊓ 𝓟 A).NeBot := by
    rw [Filter.inf_principal_neBot_iff]
    intro S hS
    obtain ⟨x, hxA, hxS⟩ := (hA.sdiff hS).nonempty
    exact ⟨x, not_not.mp hxS, hxA⟩
  refine ⟨⟨Ultrafilter.of (cofinite ⊓ 𝓟 A),
    (Ultrafilter.of_le (cofinite ⊓ 𝓟 A)).trans inf_le_left⟩, ?_⟩
  exact ((Ultrafilter.of_le (cofinite ⊓ 𝓟 A)).trans inf_le_right) (mem_principal_self A)

/-- The underlying set `X = {z} ⊔ ℕ ⊔ (ℕ* × ℕ)` of Yokoyama's space. -/
inductive YSpace : Type
  | z : YSpace
  | nat (n : ℕ) : YSpace
  | grp (𝒰 : FreeUltra) (n : ℕ) : YSpace

namespace YSpace

/-- Open sets of Yokoyama's topology `τ`: `∅` or `{z} ⊔ D ⊔ ⋃_{𝒰 ∈ S} ({𝒰} × C_𝒰)` where each
`C_𝒰` is cofinite in `ℕ` and `D ∈ ⋂_{𝒰 ∈ S} 𝒰`. -/
def IsTauOpen (U : Set YSpace) : Prop :=
  U = ∅ ∨
    (z ∈ U ∧
     ∀ 𝒰 : FreeUltra, (∃ n : ℕ, grp 𝒰 n ∈ U) →
       {n : ℕ | grp 𝒰 n ∉ U}.Finite ∧ {n : ℕ | nat n ∈ U} ∈ 𝒰.val)

/-- Yokoyama's topology `τ` on `YSpace`. -/
@[instance_reducible]
def tau : TopologicalSpace YSpace where
  IsOpen := IsTauOpen
  isOpen_univ := Or.inr ⟨mem_univ _, fun 𝒰 _ ↦ ⟨by simp, Filter.univ_mem⟩⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨hzU, hU⟩
    · left; simp only [empty_subset, inf_of_le_left]
    rcases hV with rfl | ⟨hzV, hV⟩
    · left; simp only [empty_subset, inf_of_le_right]
    right
    refine ⟨⟨hzU, hzV⟩, fun 𝒰 ⟨n, hnU, hnV⟩ ↦ ?_⟩
    obtain ⟨hfinU, hDU⟩ := hU 𝒰 ⟨n, hnU⟩
    obtain ⟨hfinV, hDV⟩ := hV 𝒰 ⟨n, hnV⟩
    refine ⟨(hfinU.union hfinV).subset fun m hm ↦ ?_, Filter.inter_mem hDU hDV⟩
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
    exact hm ⟨h.1, h.2⟩
  isOpen_sUnion 𝒮 h𝒮 := by
    by_cases hne : ∃ U ∈ 𝒮, U ≠ ∅
    · right
      obtain ⟨U₀, hU₀, hU₀ne⟩ := hne
      have hz₀ : z ∈ U₀ := (h𝒮 U₀ hU₀).resolve_left hU₀ne |>.1
      refine ⟨mem_sUnion_of_mem hz₀ hU₀, fun 𝒰 ⟨n, U, hU𝒮, hnU⟩ ↦ ?_⟩
      have hUne : U ≠ ∅ := ne_empty_iff_nonempty.mpr ⟨grp 𝒰 n, hnU⟩
      obtain ⟨hfin, hD⟩ := (h𝒮 U hU𝒮).resolve_left hUne |>.2 𝒰 ⟨n, hnU⟩
      refine ⟨hfin.subset fun m hm hmem ↦ hm (mem_sUnion_of_mem hmem hU𝒮), ?_⟩
      exact Filter.mem_of_superset hD fun m hm ↦ mem_sUnion_of_mem hm hU𝒮
    · left
      push Not at hne
      rw [sUnion_eq_empty]
      exact hne

theorem isOpen_singleton_z : @IsOpen YSpace tau {z} :=
  Or.inr ⟨mem_singleton z, fun _ ⟨_, hn⟩ ↦ by cases hn⟩

theorem isOpen_pair_z_nat (p : ℕ) : @IsOpen YSpace tau {z, nat p} :=
  Or.inr ⟨Or.inl rfl, fun _ ⟨_, hn⟩ ↦ by rcases hn with h | h <;> cases h⟩

theorem isOpen_grp_nbhd (𝒰 : FreeUltra) {D : Set ℕ} (hD : D ∈ 𝒰.val) :
    @IsOpen YSpace tau ({z} ∪ nat '' D ∪ range (grp 𝒰)) := by
  refine Or.inr ⟨Or.inl (Or.inl rfl), fun 𝒱 ⟨n, hn⟩ ↦ ?_⟩
  have hEq : 𝒱 = 𝒰 := by
    rcases hn with (h | ⟨_, -, h⟩) | ⟨_, h⟩
    · cases h
    · cases h
    · exact (grp.inj h).1.symm
  subst hEq
  refine ⟨by simp, Filter.mem_of_superset hD fun m hm ↦ Or.inl (Or.inr ⟨m, hm, rfl⟩)⟩

theorem isOpen_compl_singleton {q : YSpace} (hq : q ≠ z) : @IsOpen YSpace tau ({q}ᶜ) := by
  refine Or.inr ⟨hq.symm, fun 𝒰 _ ↦ ⟨?_, ?_⟩⟩
  · cases q with
    | z => exact absurd rfl hq
    | nat m => simp only [mem_compl_iff, mem_singleton_iff, reduceCtorEq, not_false_eq_true,
        not_true_eq_false, ofPred_false, finite_empty]
    | grp 𝒱 m =>
      refine (finite_singleton m).subset fun k hk ↦ ?_
      simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not] at hk
      exact (grp.inj hk).2
  · cases q with
    | z => exact absurd rfl hq
    | nat m =>
      exact mem_freeUltra_of_cofinite 𝒰 (by
        have : ({n : ℕ | nat n ∉ ({nat m} : Set YSpace)})ᶜ = {m} := by
          ext k; simp only [mem_singleton_iff, nat.injEq, compl_ne_eq_singleton]
        simp [mem_compl_iff])
    | grp 𝒱 m =>
      have : {n : ℕ | nat n ∈ ({grp 𝒱 m}ᶜ : Set YSpace)} = univ := by
        ext k; simp only [mem_compl_iff, mem_singleton_iff, reduceCtorEq, not_false_eq_true,
            ofPred_true, mem_univ]
      rw [this]
      exact Filter.univ_mem

/-- Lemma 5 of Yokoyama: `p ≤_τ q ↔ p = q ∨ q = z`. -/
theorem specLE_tau_iff (p q : YSpace) : @SpecLE YSpace tau p q ↔ p = q ∨ q = z := by
  rw [@specLE_iff_forall_isOpen YSpace tau]
  constructor
  · intro h
    by_cases hqz : q = z
    · exact Or.inr hqz
    · left
      by_contra hpq
      exact (h ({q}ᶜ) (isOpen_compl_singleton hqz) hpq) rfl
  · rintro (rfl | rfl) U hUo hpU
    · exact hpU
    · exact (hUo.resolve_left (ne_empty_iff_nonempty.mpr ⟨p, hpU⟩)).1

/-- Every subset containing `z` is `τ`-saturated. -/
theorem isSaturated_tau_of_mem_z {K : Set YSpace} (hz : z ∈ K) : @IsSaturated YSpace tau K := by
  rw [@isSaturated_iff_forall_specLE YSpace tau]
  intro x hx y hxy
  rcases (specLE_tau_iff x y).mp hxy with rfl | rfl
  · exact hx
  · exact hz

/-- Lemma 6 of Yokoyama: characterization of `Φ_τ`. -/
theorem mem_compactSaturated_tau_iff (K : Set YSpace) :
    K ∈ compactSaturated tau ↔
      K = ∅ ∨
        (z ∈ K ∧ {n : ℕ | nat n ∈ K}.Finite ∧
         {𝒰 : FreeUltra | ∃ n : ℕ, grp 𝒰 n ∈ K}.Finite) := by
  let : TopologicalSpace YSpace := tau
  constructor
  · intro ⟨hKcomp, hKsat⟩
    by_cases hKe : K = ∅
    · exact Or.inl hKe
    right
    obtain ⟨x, hxK⟩ := ne_empty_iff_nonempty.mp hKe
    have hzK : z ∈ K := (@isSaturated_iff_forall_specLE YSpace tau K).mp hKsat x hxK z
      ((specLE_tau_iff x z).mpr (Or.inr rfl))
    -- 1. `K` meets only finitely many groups.
    have hgrp_fin : {𝒰 : FreeUltra | ∃ n : ℕ, grp 𝒰 n ∈ K}.Finite := by
      let U : FreeUltra → Set YSpace := fun 𝒰 ↦ {z} ∪ nat '' univ ∪ range (grp 𝒰)
      have hUo : ∀ 𝒰, @IsOpen YSpace tau (U 𝒰) := fun 𝒰 ↦ isOpen_grp_nbhd 𝒰 Filter.univ_mem
      have hcov : K ⊆ ⋃ 𝒰 : FreeUltra, U 𝒰 := by
        intro y _
        cases y with
        | z =>
          obtain ⟨𝒰₀⟩ := freeUltra_nonempty
          exact mem_iUnion.mpr ⟨𝒰₀, Or.inl (Or.inl rfl)⟩
        | nat n =>
          obtain ⟨𝒰₀⟩ := freeUltra_nonempty
          exact mem_iUnion.mpr ⟨𝒰₀, Or.inl (Or.inr ⟨n, trivial, rfl⟩)⟩
        | grp 𝒰 n =>
          exact mem_iUnion.mpr ⟨𝒰, Or.inr ⟨n, rfl⟩⟩
      obtain ⟨t, ht⟩ := hKcomp.elim_finite_subcover U hUo hcov
      refine t.finite_toSet.subset fun 𝒰 ⟨n, hnK⟩ ↦ ?_
      obtain ⟨𝒱, h𝒱t, hmem⟩ := mem_iUnion₂.mp (ht hnK)
      rcases hmem with (h | ⟨_, -, h⟩) | ⟨_, h⟩
      · cases h
      · cases h
      · exact (grp.inj h).1 ▸ h𝒱t
    -- 2. `K ∩ ℕ` is finite.
    have hnat_fin : {n : ℕ | nat n ∈ K}.Finite := by
      by_contra hinf
      have hinf' : {n : ℕ | nat n ∈ K}.Infinite := hinf
      -- Partition `K ∩ ℕ` into `Sfin.card + 1` pairwise disjoint infinite sets.
      let Sfin : Finset FreeUltra := hgrp_fin.toFinset
      let k := Sfin.card + 1
      have hk : 0 < k := Nat.succ_pos _
      -- Enumerate `{n | nat n ∈ K}` injectively by `ℕ`.
      let e : ℕ → ℕ := fun r ↦ (Set.Infinite.natEmbedding {n : ℕ | nat n ∈ K} hinf' r).val
      have he_inj : Function.Injective e := fun r₁ r₂ h ↦
        (Set.Infinite.natEmbedding {n : ℕ | nat n ∈ K} hinf').injective (Subtype.ext h)
      have he_mem : ∀ r : ℕ, nat (e r) ∈ K := fun r ↦
        (Set.Infinite.natEmbedding {n : ℕ | nat n ∈ K} hinf' r).property
      let A : Fin k → Set ℕ := fun j ↦ {e (k * r + j.val) | r : ℕ}
      have hA_disj : Pairwise fun j₁ j₂ : Fin k ↦ Disjoint (A j₁) (A j₂) := by
        intro j₁ j₂ hne
        rw [disjoint_left]
        rintro _ ⟨r₁, rfl⟩ ⟨r₂, hEq⟩
        have h1 := he_inj hEq
        have hmod := congrArg (· % k) h1
        simp only [Nat.mul_add_mod, Nat.mod_eq_of_lt j₁.isLt, Nat.mod_eq_of_lt j₂.isLt] at hmod
        exact hne (Fin.ext hmod.symm)
      have hA_inf : ∀ j : Fin k, (A j).Infinite := fun j ↦
        infinite_of_injective_forall_mem
          (f := fun r ↦ e (k * r + j.val))
          (fun r₁ r₂ h ↦ by
            have h1 := he_inj h
            have h2 : k * r₁ = k * r₂ := Nat.add_right_cancel h1
            exact Nat.eq_of_mul_eq_mul_left hk h2)
          fun r ↦ ⟨r, rfl⟩
      -- Each `𝒰 ∈ Sfin` contains at most one `A j`; by pigeonhole some `j₀` is in none.
      have hex_j : ∃ j : Fin k, ∀ 𝒰 ∈ Sfin, A j ∉ 𝒰.val := by
        by_contra! hall
        choose u huS huMem using hall
        have hu_inj : Function.Injective u := by
          intro j₁ j₂ hEq
          by_contra hne
          have hEmpty : (A j₁ ∩ A j₂) ∈ (u j₁).val :=
            Filter.inter_mem (huMem j₁) (hEq ▸ huMem j₂)
          rw [(hA_disj hne).inter_eq] at hEmpty
          exact (u j₁).val.empty_notMem hEmpty
        have hcard : k ≤ Sfin.card := by
          have : Fintype.card (Fin k) ≤ Fintype.card Sfin :=
            Fintype.card_le_of_injective (fun j ↦ ⟨u j, huS j⟩)
              (fun j₁ j₂ h ↦ hu_inj (congrArg Subtype.val h))
          simpa only [ge_iff_le, Fintype.card_fin, Fintype.card_coe] using this
        omega
      obtain ⟨j₀, hj₀⟩ := hex_j
      have hcompl_mem : ∀ 𝒰 ∈ Sfin, (A j₀)ᶜ ∈ 𝒰.val := fun 𝒰 h𝒰 ↦
        Ultrafilter.compl_mem_iff_notMem.mpr (hj₀ 𝒰 h𝒰)
      -- Open cover of `K` where each `nat p` (`p ∈ A j₀`) is only in `{z, nat p}`.
      let Cov : Set (Set YSpace) :=
        {({z} : Set YSpace)} ∪ (fun p : ℕ ↦ {z, nat p}) '' univ ∪
          (fun 𝒰 : FreeUltra ↦ {z} ∪ nat '' (A j₀)ᶜ ∪ range (grp 𝒰)) '' (Sfin : Set FreeUltra)
      have hCov_open : ∀ V ∈ Cov, @IsOpen YSpace tau V := by
        rintro V ((rfl | ⟨p, -, rfl⟩) | ⟨𝒰, h𝒰, rfl⟩)
        · exact isOpen_singleton_z
        · exact isOpen_pair_z_nat p
        · exact isOpen_grp_nbhd 𝒰 (hcompl_mem 𝒰 h𝒰)
      have hCov_sub : K ⊆ ⋃₀ Cov := by
        intro y hyK
        cases y with
        | z => exact mem_sUnion_of_mem rfl (Or.inl (Or.inl rfl))
        | nat p => exact mem_sUnion_of_mem (Or.inr rfl) (Or.inl (Or.inr ⟨p, trivial, rfl⟩))
        | grp 𝒰 n =>
          have h𝒰 : 𝒰 ∈ Sfin := hgrp_fin.mem_toFinset.mpr ⟨n, hyK⟩
          exact mem_sUnion_of_mem (Or.inr ⟨n, rfl⟩) (Or.inr ⟨𝒰, h𝒰, rfl⟩)
      obtain ⟨ℱ, hℱsub, hℱfin, hℱcov⟩ := hKcomp.elim_finite_subcover_image hCov_open (by
        simpa [sUnion_eq_biUnion] using hCov_sub)
      -- Each `p ∈ A j₀` must have `{z, nat p} ∈ ℱ`, contradicting `hℱfin`.
      have hA_sub : A j₀ ⊆ {p : ℕ | {z, nat p} ∈ ℱ} := by
        intro p hpA
        have hpK : nat p ∈ K := by
          obtain ⟨r, rfl⟩ := hpA
          exact he_mem (k * r + j₀.val)
        obtain ⟨V, hVℱ, hpV⟩ := mem_iUnion₂.mp (hℱcov hpK)
        rcases hℱsub hVℱ with (rfl | ⟨q, -, rfl⟩) | ⟨𝒰, -, rfl⟩
        · cases hpV
        · rcases hpV with h | h
          · cases h
          · cases nat.inj h; exact hVℱ
        · rcases hpV with (h | ⟨q, hq, h⟩) | ⟨_, h⟩
          · cases h
          · cases nat.inj h; exact absurd hpA hq
          · cases h
      have hfin_set : {p : ℕ | {z, nat p} ∈ ℱ}.Finite := by
        refine (hℱfin.preimage ?_).subset subset_rfl
        intro p₁ _ p₂ _ hEq
        dsimp only at hEq
        have hmem : nat p₁ ∈ ({z, nat p₂} : Set YSpace) := hEq ▸ Or.inr rfl
        rcases hmem with h | h
        · cases h
        · exact nat.inj h
      exact hA_inf j₀ (hfin_set.subset hA_sub)
    exact ⟨hzK, hnat_fin, hgrp_fin⟩
  · rintro (rfl | ⟨hzK, hnat_fin, hgrp_fin⟩)
    · exact ⟨isCompact_empty, by
        rw [isSaturated_iff_forall_specLE]
        intro _ h; exact False.elim h⟩
    refine ⟨?_, isSaturated_tau_of_mem_z hzK⟩
    -- Decompose `K` into `{z} ∪ (nat '' (K ∩ ℕ))` (finite) and finitely many `{z} ∪ (K ∩ grp 𝒰)`.
    have hK_eq : K = ({z} ∪ nat '' {n : ℕ | nat n ∈ K}) ∪
        ⋃ 𝒰 ∈ {𝒰 : FreeUltra | ∃ n : ℕ, grp 𝒰 n ∈ K},
          ({z} ∪ {y ∈ K | ∃ n : ℕ, y = grp 𝒰 n}) := by
      ext y
      constructor
      · intro hyK
        cases y with
        | z => exact Or.inl (Or.inl rfl)
        | nat n => exact Or.inl (Or.inr ⟨n, hyK, rfl⟩)
        | grp 𝒰 n => exact Or.inr (mem_biUnion ⟨n, hyK⟩ (Or.inr ⟨hyK, n, rfl⟩))
      · rintro ((rfl | ⟨n, hnK, rfl⟩) | hy)
        · exact hzK
        · exact hnK
        · obtain ⟨𝒰, -, rfl | ⟨hyK, -⟩⟩ := mem_iUnion₂.mp hy
          · exact hzK
          · exact hyK
    rw [hK_eq]
    refine @IsCompact.union _ tau _ _ ?_ ?_
    · exact ((hnat_fin.image nat).insert z).isCompact
    · refine @Set.Finite.isCompact_biUnion _ _ tau _ _ hgrp_fin fun 𝒰 _ ↦ ?_
      rw [@isCompact_iff_finite_subcover YSpace tau]
      intro ι V hVo hcov
      by_cases hhit : ∃ n : ℕ, grp 𝒰 n ∈ K
      · obtain ⟨n₀, hn₀⟩ := hhit
        obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (Or.inr ⟨hn₀, n₀, rfl⟩))
        have hVne : V i₀ ≠ ∅ := ne_empty_iff_nonempty.mpr ⟨grp 𝒰 n₀, hi₀⟩
        obtain ⟨hzV, hVgrp⟩ := (hVo i₀).resolve_left hVne
        have hmiss_fin : {n : ℕ | grp 𝒰 n ∉ V i₀}.Finite := (hVgrp 𝒰 ⟨n₀, hi₀⟩).1
        have hrem_fin : ({y ∈ K | ∃ n : ℕ, y = grp 𝒰 n} \ V i₀).Finite := by
          refine (hmiss_fin.image (grp 𝒰)).subset ?_
          rintro _ ⟨⟨-, n, rfl⟩, hnot⟩
          exact ⟨n, hnot, rfl⟩
        have hrem_comp : @IsCompact YSpace tau ({y ∈ K | ∃ n : ℕ, y = grp 𝒰 n} \ V i₀) :=
          hrem_fin.isCompact
        obtain ⟨t, ht⟩ := hrem_comp.elim_finite_subcover V hVo fun y hy ↦ hcov (Or.inr hy.1)
        classical
        refine ⟨insert i₀ t, fun y hy ↦ ?_⟩
        rcases hy with rfl | hyG
        · exact mem_biUnion (Finset.mem_insert_self i₀ t) hzV
        · by_cases hyV : y ∈ V i₀
          · exact mem_biUnion (Finset.mem_insert_self i₀ t) hyV
          · obtain ⟨j, hjt, hyj⟩ := mem_iUnion₂.mp (ht ⟨hyG, hyV⟩)
            exact mem_biUnion (Finset.mem_insert_of_mem hjt) hyj
      · obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (Or.inl rfl))
        refine ⟨{i₀}, fun y hy ↦ ?_⟩
        rcases hy with rfl | ⟨hyK, n, rfl⟩
        · simpa only [Finset.mem_singleton, iUnion_iUnion_eq_left] using hi₀
        · exact absurd ⟨n, hyK⟩ hhit

/-- Lemma 7 of Yokoyama: `τ^d`-open sets. -/
theorem isOpen_tau_dual_iff (U : Set YSpace) :
    @IsOpen YSpace (deGrootDual tau) U ↔
      U = ∅ ∨ U = univ ∨
        (z ∉ U ∧ {n : ℕ | nat n ∉ U}.Finite ∧
         {𝒰 : FreeUltra | ∃ n : ℕ, grp 𝒰 n ∉ U}.Finite) := by
  let : TopologicalSpace YSpace := deGrootDual tau
  rw [← isClosed_compl_iff, isClosed_deGrootDual_iff]
  constructor
  · rintro ⟨ℱ, hℱ, hEq⟩
    by_cases hFe : ℱ = ∅
    · left
      rw [hFe] at hEq
      have : Uᶜ = univ := by simpa only [compl_univ_iff, mem_empty_iff_false, iInter_of_empty,
          iInter_univ] using hEq
      simpa only [compl_compl, compl_univ] using congrArg compl this
    obtain ⟨K₀, hK₀⟩ := ne_empty_iff_nonempty.mp hFe
    by_cases hK₀e : ∃ K ∈ ℱ, K = ∅
    · right; left
      obtain ⟨K, hK, rfl⟩ := hK₀e
      have : Uᶜ = ∅ := eq_empty_of_subset_empty (hEq ▸ biInter_subset_of_mem hK)
      simpa only [compl_compl, compl_empty] using congrArg compl this
    right; right
    push Not at hK₀e
    have hK₀prop := (mem_compactSaturated_tau_iff K₀).mp (hℱ K₀ hK₀) |>.resolve_left
      (hK₀e K₀ hK₀).ne_empty
    have hz_in : z ∈ Uᶜ := by
      rw [hEq]
      exact mem_iInter₂.mpr fun K hK ↦
        ((mem_compactSaturated_tau_iff K).mp (hℱ K hK)).resolve_left (hK₀e K hK).ne_empty |>.1
    have hsub : Uᶜ ⊆ K₀ := hEq ▸ biInter_subset_of_mem hK₀
    exact ⟨hz_in, hK₀prop.2.1.subset fun n hn ↦ hsub hn,
      hK₀prop.2.2.subset fun 𝒰 ⟨n, hn⟩ ↦ ⟨n, hsub hn⟩⟩
  · rintro (rfl | rfl | ⟨hz, hnat, hgrp⟩)
    · exact ⟨∅, by simp, by simp⟩
    · exact ⟨{∅}, by simp [mem_compactSaturated_tau_iff], by simp⟩
    · refine ⟨{Uᶜ}, ?_, by simp⟩
      rintro _ rfl
      exact (mem_compactSaturated_tau_iff Uᶜ).mpr (Or.inr ⟨hz, hnat, hgrp⟩)

/-- Lemma 8 of Yokoyama: `ρ = τ^{dd}`-open sets. -/
theorem isOpen_rho_iff (U : Set YSpace) :
    @IsOpen YSpace (deGrootDual (deGrootDual tau)) U ↔
      U = ∅ ∨ (z ∈ U ∧ ∀ 𝒰 : FreeUltra, {n : ℕ | grp 𝒰 n ∉ U}.Finite) := by
  -- First characterize `Φ_{τ^d}`.
  have hPhi : ∀ K : Set YSpace, K ∈ compactSaturated (deGrootDual tau) ↔
      K = univ ∨ (z ∉ K ∧ ∀ 𝒰 : FreeUltra, {n : ℕ | grp 𝒰 n ∈ K}.Finite) := by
    let : TopologicalSpace YSpace := deGrootDual tau
    intro K
    constructor
    · intro ⟨hKcomp, hKsat⟩
      by_cases hzK : z ∈ K
      · left
        ext y
        simp only [mem_univ, iff_true]
        exact (isSaturated_iff_forall_specLE.mp hKsat) z hzK y
          ((specLE_deGrootDual_iff tau z y).mpr ((specLE_tau_iff y z).mpr (Or.inr rfl)))
      · right
        refine ⟨hzK, fun 𝒰 ↦ ?_⟩
        by_contra hinf
        let V : ℕ → Set YSpace := fun n ↦ ({z} ∪ {y | ∃ m ≠ n, y = grp 𝒰 m})ᶜ
        have hVo : ∀ n, IsOpen (V n) := fun n ↦ by
          rw [isOpen_tau_dual_iff]
          right; right
          refine ⟨fun h ↦ h (Or.inl rfl), by simp [V], (finite_singleton 𝒰).subset ?_⟩
          rintro 𝒱 ⟨m, hm⟩
          simp only [V, mem_compl_iff, not_not] at hm
          rcases hm with h | ⟨_, -, h⟩
          · cases h
          · exact (grp.inj h).1
        have hcov : K ⊆ ⋃ n : ℕ, V n := by
          intro y hyK
          cases y with
          | z => exact absurd hyK hzK
          | nat m =>
            refine mem_iUnion.mpr ⟨0, fun h ↦ ?_⟩
            rcases h with h | ⟨_, -, h⟩ <;> cases h
          | grp 𝒱 m =>
            refine mem_iUnion.mpr ⟨m, fun h ↦ ?_⟩
            rcases h with h | ⟨k, hk, h⟩
            · cases h
            · exact hk (grp.inj h).2.symm
        obtain ⟨t, ht⟩ := hKcomp.elim_finite_subcover V hVo hcov
        have hsub : {n : ℕ | grp 𝒰 n ∈ K} ⊆ (t : Set ℕ) := by
          intro n hnK
          obtain ⟨m, hmt, hnm⟩ := mem_iUnion₂.mp (ht hnK)
          by_contra hnt
          have hne : n ≠ m := fun h ↦ hnt (h ▸ hmt)
          exact hnm (Or.inr ⟨n, hne, rfl⟩)
        exact hinf (t.finite_toSet.subset hsub)
    · rintro (rfl | ⟨hzK, hfin⟩)
      · refine ⟨?_, by rw [isSaturated_iff_forall_specLE]; intro _ _ _ _; trivial⟩
        rw [isCompact_iff_finite_subcover]
        intro ι V hVo hcov
        obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_univ z))
        have hVeq : V i₀ = univ := by
          rcases (isOpen_tau_dual_iff (V i₀)).mp (hVo i₀) with h | h | ⟨hz, -⟩
          · exact absurd (h ▸ hi₀) (notMem_empty z)
          · exact h
          · exact absurd hi₀ hz
        exact ⟨{i₀}, by simp [hVeq]⟩
      · refine ⟨?_, ?_⟩
        · rw [isCompact_iff_finite_subcover]
          intro ι V hVo hcov
          by_cases hKe : K = ∅
          · exact ⟨∅, by simp [hKe]⟩
          obtain ⟨x₀, hx₀⟩ := ne_empty_iff_nonempty.mp hKe
          obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov hx₀)
          rcases (isOpen_tau_dual_iff (V i₀)).mp (hVo i₀) with h | h | ⟨-, hnat, hgrp⟩
          · exact absurd (h ▸ hi₀) (notMem_empty x₀)
          · exact ⟨{i₀}, by simp [h]⟩
          · have hrem_fin : (K \ V i₀).Finite := by
              have hsub : K \ V i₀ ⊆ nat '' {n : ℕ | nat n ∉ V i₀} ∪
                  ⋃ 𝒰 ∈ {𝒰 : FreeUltra | ∃ n : ℕ, grp 𝒰 n ∉ V i₀},
                    grp 𝒰 '' {n : ℕ | grp 𝒰 n ∈ K} := by
                intro y ⟨hyK, hyV⟩
                cases y with
                | z => exact absurd hyK hzK
                | nat n => exact Or.inl ⟨n, hyV, rfl⟩
                | grp 𝒰 n => exact Or.inr (mem_biUnion ⟨n, hyV⟩ ⟨n, hyK, rfl⟩)
              exact ((hnat.image nat).union
                (hgrp.biUnion fun 𝒰 _ ↦ (hfin 𝒰).image (grp 𝒰))).subset hsub
            obtain ⟨t, ht⟩ := hrem_fin.isCompact.elim_finite_subcover V hVo fun y hy ↦ hcov hy.1
            classical
            refine ⟨insert i₀ t, fun y hyK ↦ ?_⟩
            by_cases hyV : y ∈ V i₀
            · exact mem_biUnion (Finset.mem_insert_self i₀ t) hyV
            · obtain ⟨j, hjt, hyj⟩ := mem_iUnion₂.mp (ht ⟨hyK, hyV⟩)
              exact mem_biUnion (Finset.mem_insert_of_mem hjt) hyj
        · rw [isSaturated_iff_forall_specLE]
          intro x hxK y hxy
          rw [specLE_deGrootDual_iff, specLE_tau_iff] at hxy
          rcases hxy with rfl | rfl
          · exact hxK
          · exact absurd hxK hzK
  let : TopologicalSpace YSpace := deGrootDual (deGrootDual tau)
  rw [← isClosed_compl_iff, isClosed_deGrootDual_iff]
  constructor
  · rintro ⟨ℱ, hℱ, hEq⟩
    by_cases hAll : ∀ K ∈ ℱ, K = univ
    · left
      have : Uᶜ = univ := by
        rw [hEq]
        ext y
        simp only [mem_iInter, mem_univ, iff_true]
        intro K hK
        rw [hAll K hK]
        trivial
      simpa only [compl_compl, compl_univ] using congrArg compl this
    push Not at hAll
    obtain ⟨K₀, hK₀, hK₀ne⟩ := hAll
    have hK₀prop := (hPhi K₀).mp (hℱ K₀ hK₀) |>.resolve_left hK₀ne
    have hsub : Uᶜ ⊆ K₀ := hEq ▸ biInter_subset_of_mem hK₀
    right
    exact ⟨by_contra fun hz ↦ hK₀prop.1 (hsub hz),
      fun 𝒰 ↦ (hK₀prop.2 𝒰).subset fun n hn ↦ hsub hn⟩
  · rintro (rfl | ⟨hzU, hfin⟩)
    · exact ⟨∅, by simp, by simp⟩
    · refine ⟨{Uᶜ}, ?_, by simp⟩
      rintro _ rfl
      exact (hPhi Uᶜ).mpr (Or.inr ⟨by simpa using hzU, hfin⟩)

/-- Lemma 9 of Yokoyama: `M = τ ∧ τ^{dd}`-open sets. -/
theorem isOpen_M_iff (U : Set YSpace) :
    @IsOpen YSpace (meetTop tau (deGrootDual (deGrootDual tau))) U ↔
      U = ∅ ∨ (z ∈ U ∧ {n : ℕ | nat n ∉ U}.Finite ∧
        ∀ 𝒰 : FreeUltra, {n : ℕ | grp 𝒰 n ∉ U}.Finite) := by
  rw [isOpen_meetTop_iff, isOpen_rho_iff]
  constructor
  · rintro ⟨hUtau, rfl | ⟨hzU, hgrp⟩⟩
    · exact Or.inl rfl
    right
    refine ⟨hzU, ?_, hgrp⟩
    have htau' := hUtau.resolve_left (ne_empty_iff_nonempty.mpr ⟨z, hzU⟩)
    by_contra hinf
    obtain ⟨𝒰, h𝒰⟩ := exists_freeUltra_mem_of_infinite hinf
    -- `U` meets the group of `𝒰` since `{n | grp 𝒰 n ∉ U}` is finite!
    obtain ⟨n, hn⟩ := (infinite_univ.sdiff (hgrp 𝒰)).nonempty
    have hD : {n : ℕ | nat n ∈ U} ∈ 𝒰.val := (htau'.2 𝒰 ⟨n, not_not.mp hn.2⟩).2
    have hEmpty : ({n : ℕ | nat n ∉ U} ∩ {n : ℕ | nat n ∈ U}) ∈ 𝒰.val := Filter.inter_mem h𝒰 hD
    have : ({n : ℕ | nat n ∉ U} ∩ {n : ℕ | nat n ∈ U}) = ∅ := by ext m; simp only [mem_inter_iff,
        mem_ofPred_eq, not_and_self, mem_empty_iff_false]
    rw [this] at hEmpty
    exact 𝒰.val.empty_notMem hEmpty
  · rintro (rfl | ⟨hzU, hnat, hgrp⟩)
    · exact ⟨Or.inl rfl, Or.inl rfl⟩
    · refine ⟨Or.inr ⟨hzU, fun 𝒰 _ ↦ ⟨hgrp 𝒰, mem_freeUltra_of_cofinite 𝒰 (by
        rwa [compl_ofPred])⟩⟩, Or.inr ⟨hzU, hgrp⟩⟩

/-- The distinguishing subset `{z} ∪ ℕ` of `YSpace`. -/
def ZUnionNat : Set YSpace := {z} ∪ range nat

/-- Lemma 10 of Yokoyama: `{z} ∪ ℕ` is compact and saturated in `M = τ ∧ τ^{dd}`, hence closed
in `M^d`. -/
theorem isClosed_ZUnionNat_in_M_dual :
    @IsClosed YSpace (deGrootDual (meetTop tau (deGrootDual (deGrootDual tau)))) ZUnionNat := by
  apply isClosed_deGrootDual_of_mem
  let : TopologicalSpace YSpace := meetTop tau (deGrootDual (deGrootDual tau))
  refine ⟨?_, ?_⟩
  · rw [isCompact_iff_finite_subcover]
    intro ι V hVo hcov
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (Or.inl rfl))
    have hVne : V i₀ ≠ ∅ := ne_empty_iff_nonempty.mpr ⟨z, hi₀⟩
    obtain ⟨hzV, hnat, -⟩ := (isOpen_M_iff (V i₀)).mp (hVo i₀) |>.resolve_left hVne
    have hrem_fin : (ZUnionNat \ V i₀).Finite := by
      refine (hnat.image nat).subset ?_
      rintro y ⟨rfl | ⟨n, rfl⟩, hyV⟩
      · exact absurd hzV hyV
      · exact ⟨n, hyV, rfl⟩
    obtain ⟨t, ht⟩ := hrem_fin.isCompact.elim_finite_subcover V hVo fun y hy ↦ hcov hy.1
    classical
    refine ⟨insert i₀ t, fun y hy ↦ ?_⟩
    by_cases hyV : y ∈ V i₀
    · exact mem_biUnion (Finset.mem_insert_self i₀ t) hyV
    · obtain ⟨j, hjt, hyj⟩ := mem_iUnion₂.mp (ht ⟨hy, hyV⟩)
      exact mem_biUnion (Finset.mem_insert_of_mem hjt) hyj
  · rw [isSaturated_iff_forall_specLE]
    intro x hx y hxy
    have hspec : @SpecLE YSpace tau x y := by
      rw [specLE_iff_forall_isOpen] at hxy
      by_contra hnot
      rcases (specLE_tau_iff x y).not.mp hnot |> not_or.mp with ⟨hxy_ne, hyz⟩
      have hopen : IsOpen ({y}ᶜ) := by
        rw [isOpen_M_iff]
        right
        refine ⟨Ne.symm hyz, ?_, fun 𝒰 ↦ ?_⟩
        · cases y with
          | z => exact absurd rfl hyz
          | nat m => simp only [mem_compl_iff, mem_singleton_iff, nat.injEq, Decidable.not_not,
              ofPred_eq_eq_singleton, finite_singleton]
          | grp _ _ => simp only [mem_compl_iff, mem_singleton_iff, reduceCtorEq,
              not_false_eq_true, not_true_eq_false, ofPred_false, finite_empty]
        · cases y with
          | z => exact absurd rfl hyz
          | nat _ => simp only [mem_compl_iff, mem_singleton_iff, reduceCtorEq, not_false_eq_true,
              not_true_eq_false, ofPred_false, finite_empty]
          | grp 𝒱 m =>
            refine (finite_singleton m).subset fun k hk ↦ ?_
            simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not] at hk
            exact (grp.inj hk).2
      exact hxy ({y}ᶜ) hopen hxy_ne rfl
    rcases (specLE_tau_iff x y).mp hspec with rfl | rfl
    · exact hx
    · exact Or.inl rfl

/-- Lemma 11 & Proposition 12 of Yokoyama: `{z} ∪ ℕ` is NOT closed in `τ^{ddd}`. -/
theorem not_isClosed_ZUnionNat_in_tau_ddd :
    ¬ @IsClosed YSpace (deGrootDual (deGrootDual (deGrootDual tau))) ZUnionNat := by
  rw [isClosed_deGrootDual_iff]
  rintro ⟨ℱ, hℱ, hEq⟩
  -- Every `K ∈ Φ_ρ` has `K ∩ ℕ` finite, so no `K ∈ Φ_ρ` contains `ZUnionNat`.
  have hno : ∀ K ∈ compactSaturated (deGrootDual (deGrootDual tau)), ¬ ZUnionNat ⊆ K := by
    let : TopologicalSpace YSpace := deGrootDual (deGrootDual tau)
    rintro K ⟨hKcomp, -⟩ hsub
    let V : ℕ → Set YSpace := fun p ↦ (nat '' ({p}ᶜ : Set ℕ))ᶜ
    have hVo : ∀ p, @IsOpen YSpace (deGrootDual (deGrootDual tau)) (V p) := fun p ↦ by
      rw [isOpen_rho_iff]
      right
      refine ⟨fun ⟨_, _, h⟩ ↦ (by cases h), fun 𝒰 ↦ ?_⟩
      simp only [mem_compl_iff, mem_image, mem_singleton_iff, reduceCtorEq, and_false,
          exists_const, not_false_eq_true, not_true_eq_false, ofPred_false, finite_empty, V]
    have hcov : K ⊆ ⋃ p : ℕ, V p := by
      intro y _
      cases y with
      | z => exact mem_iUnion.mpr ⟨0, fun ⟨_, _, h⟩ ↦ (by cases h)⟩
      | nat p =>
        refine mem_iUnion.mpr ⟨p, fun ⟨q, hq, hEq⟩ ↦ hq (nat.inj hEq)⟩
      | grp _ _ => exact mem_iUnion.mpr ⟨0, fun ⟨_, _, h⟩ ↦ (by cases h)⟩
    obtain ⟨t, ht⟩ := hKcomp.elim_finite_subcover V hVo hcov
    obtain ⟨p, hp⟩ := (infinite_univ.sdiff t.finite_toSet).nonempty
    obtain ⟨q, hqt, hpq⟩ := mem_iUnion₂.mp (ht (hsub (Or.inr ⟨p, rfl⟩)))
    exact hpq ⟨p, fun hEq ↦ hp.2 (hEq ▸ hqt), rfl⟩
  by_cases hFe : ℱ = ∅
  · rw [hFe] at hEq
    have hUniv : ZUnionNat = univ := by simpa only [mem_empty_iff_false, iInter_of_empty,
        iInter_univ] using hEq
    obtain ⟨𝒰₀⟩ := freeUltra_nonempty
    have hmem : grp 𝒰₀ 0 ∈ ZUnionNat := hUniv ▸ mem_univ _
    rcases hmem with h | ⟨_, h⟩ <;> cases h
  · obtain ⟨K₀, hK₀⟩ := ne_empty_iff_nonempty.mp hFe
    exact hno K₀ (hℱ K₀ hK₀) (hEq ▸ biInter_subset_of_mem hK₀)

/-- **Theorem 1 of Yokoyama (arXiv:2612.08431)**: `τ^{ddd} ≠ (τ ∧ τ^{dd})^d`, answering Kovár's
Problem 1.8 in the negative. -/
theorem yokoyama_counterexample :
    deGrootDual (deGrootDual (deGrootDual tau)) ≠
      deGrootDual (meetTop tau (deGrootDual (deGrootDual tau))) := by
  intro hEq
  exact not_isClosed_ZUnionNat_in_tau_ddd (hEq ▸ isClosed_ZUnionNat_in_M_dual)

end YSpace

end TopologyByExample.YokoyamaDeGrootDual

end
end _Consolidated_012
