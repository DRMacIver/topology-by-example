/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# Adjoining a dense set of isolated points without adding convergent sequences

For a subspace S of a separable space Z, place a copy of S at the base point
of the Arens–Fort space. Place one point above each of its remaining points,
using a dense sequence in Z to label the columns, with infinite repetition.
Every compact set meets only finitely many fibres of the projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.ArensFort (basePoint)

namespace TopologyByExample.ArensFortExtension

variable {Z : Type*} [TopologicalSpace Z]

/-- One term of the sequence for each column, repeated on infinitely many columns. -/
def label (d : ℕ → Z) (t : ArensFort) : Z :=
  d (Nat.unpair (ArensFort.equivProd t).1).1

/-- The union of the old space in the base fibre with a graph on the isolated points. -/
abbrev Space (S : Set Z) (d : ℕ → Z) :=
  {x : Z × ArensFort // (x.2 = basePoint → x.1 ∈ S) ∧ (x.2 ≠ basePoint → x.1 = label d x.2)}

variable {S : Set Z} {d : ℕ → Z}

/-- Projection onto the Arens–Fort coordinate. -/
@[expose] def proj (x : Space S d) := x.val.2

theorem continuous_proj : Continuous (proj (S := S) (d := d)) :=
  continuous_snd.comp continuous_subtypeVal

/-- The copy of the original subspace. -/
@[expose] def includeBase (d : ℕ → Z) (y : S) : Space S d :=
  ⟨(y.val, basePoint), fun _ ↦ y.property, fun h ↦ (h rfl).elim⟩

theorem continuous_includeBase : Continuous (includeBase (S := S) d) :=
  (continuous_subtypeVal.prodMk continuous_const).subtype_mk _

omit [TopologicalSpace Z] in
theorem mem_base_iff {x : Space S d} : x ∈ range (includeBase d) ↔ proj x = basePoint := by
  constructor
  · rintro ⟨y, rfl⟩
    rfl
  · intro h
    exact ⟨⟨_, x.property.1 h⟩, Subtype.ext (Prod.ext rfl h.symm)⟩

/-- Projection onto Z recovers the original topology on the closed fibre. -/
theorem closedEmbedding : IsClosedEmbedding (includeBase (S := S) d) := by
  refine ⟨IsEmbedding.of_comp continuous_includeBase
    (show Continuous (fun x : Space S d ↦ x.val.1) from continuous_fst.comp continuous_subtypeVal)
    IsEmbedding.subtypeVal, ?_⟩
  have he : range (includeBase (S := S) d) = proj ⁻¹' {basePoint} :=
    Set.ext fun _ ↦ mem_base_iff
  rw [he]
  exact isClosed_singleton.preimage continuous_proj

/-- The points away from the base fibre. -/
def dots (S : Set Z) (d : ℕ → Z) := {x : Space S d | proj x ≠ basePoint}

omit [TopologicalSpace Z] in
theorem mem_dots {x : Space S d} : x ∈ dots S d ↔ proj x ≠ basePoint := Iff.rfl

omit [TopologicalSpace Z] in
theorem proj_inj {x y : Space S d} (hx : x ∈ dots S d) (h : proj x = proj y) : x = y := by
  have hy : proj y ≠ basePoint := fun k ↦ hx (h.trans k)
  exact Subtype.ext (Prod.ext ((x.property.2 hx).trans
    ((congrArg (label d) h).trans (y.property.2 hy).symm)) h)

omit [TopologicalSpace Z] in
theorem countable_dots : (dots S d).Countable :=
  countable_of_injective_of_countable_image (fun _ hx _ _ h ↦ proj_inj hx h)
    (to_countable (proj '' dots S d))

theorem isolated {x : Space S d} (hx : x ∈ dots S d) : IsOpen {x} := by
  have he : {x} = proj ⁻¹' {proj x} := by
    ext y
    exact ⟨fun h ↦ congrArg proj (show y = x from h), fun h ↦
      (proj_inj hx (show proj y = proj x from h).symm).symm⟩
  rw [he]
  exact (ArensFort.isOpen_singleton_of_ne hx).preimage continuous_proj

theorem discrete_compl : IsDiscrete (range (includeBase (S := S) d))ᶜ := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro x hx
  exact ⟨{x}, isolated (fun h ↦ hx (mem_base_iff.mpr h)),
    inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩

/-- The column indices bearing a fixed label escape every finite exceptional set. -/
private theorem exists_dot {V : Set Z} {A : Set ArensFort} (hd : DenseRange d)
    (hv : IsOpen V) (hne : V.Nonempty) (ha : IsOpen A) (hb : basePoint ∈ A)
    (j : ℕ) (hj : j < 2) :
    ∃ t ∈ A, t ≠ basePoint ∧ label d t ∈ V ∧ (ArensFort.equivProd t).2 % 2 = j := by
  obtain ⟨k, hv'⟩ := hd.exists_mem_open hv hne
  have hpair : Function.Injective (Nat.pair k) := fun i j e ↦ by
    have he := congrArg Nat.unpair e
    rw [Nat.unpair_pair, Nat.unpair_pair] at he
    exact congrArg (fun p : ℕ × ℕ ↦ p.2) he
  have hA := ArensFort.isOpen_iff.mp ha hb
  obtain ⟨m, hm, hm'⟩ := (hpair.tendsto_cofinite.eventually
    (hA.and (eventually_cofinite_ne 0))).exists
  have hinj : Function.Injective (fun n : ℕ ↦ 2 * n + j) := by
    intro a b he
    dsimp only at he
    omega
  obtain ⟨n, hn⟩ := (hinj.tendsto_cofinite.eventually hm).exists
  let t := ArensFort.equivProd.symm (Nat.pair k m, 2 * n + j)
  have ht : t ≠ basePoint := fun he ↦ hm' (congrArg Prod.fst
    (ArensFort.equivProd.symm.injective he))
  refine ⟨t, hn, ht, ?_, ?_⟩
  · simpa only [label, t, Equiv.apply_symm_apply, Nat.unpair_pair] using hv'
  simp only [t, Equiv.apply_symm_apply]
  omega

private def stripe (S : Set Z) (d : ℕ → Z) (j : ℕ) : Set (Space S d) :=
  {x | x ∈ dots S d ∧ (ArensFort.equivProd (proj x)).2 % 2 = j}

private theorem stripe_closure (hd : DenseRange d) (y : S) (j : ℕ) (hj : j < 2) :
    includeBase d y ∈ closure (stripe S d j) := by
  rw [mem_closure_iff]
  intro U hu hx
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨V, A, hv, ha, hy, hb, hs⟩ := isOpen_prod_iff.mp hw y.val basePoint hx
  obtain ⟨t, ht, ht', hv', he⟩ := exists_dot hd hv ⟨_, hy⟩ ha hb j hj
  exact ⟨⟨(label d t, t), fun h ↦ (ht' h).elim, fun _ ↦ rfl⟩, hs ⟨hv', ht⟩, ht', he⟩

theorem dense_dots (hd : DenseRange d) : Dense (dots S d) := by
  intro x
  by_cases ht : proj x = basePoint
  · obtain ⟨y, rfl⟩ := mem_base_iff.mpr ht
    exact closure_mono (show stripe S d 0 ⊆ dots S d from fun _ h ↦ h.1)
      (stripe_closure hd y 0 (by decide))
  exact subset_closure ht

/-- Both the even and the odd positions accumulate at every old point. -/
theorem not_extremallyDisconnected (hd : DenseRange d) (h : Nonempty S) :
    ¬ ExtremallyDisconnected (Space S d) := by
  intro he
  have ho (j : ℕ) : IsOpen (stripe S d j) :=
    isOpen_iff_forall_mem_open.mpr fun x hx ↦
      ⟨{x}, singleton_subset_iff.mpr hx, isolated hx.1, rfl⟩
  have hd' : Disjoint (stripe S d 0) (stripe S d 1) :=
    disjoint_left.mpr fun _ ha hb ↦ Nat.zero_ne_one (ha.2.symm.trans hb.2)
  exact disjoint_left.mp (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd'
    (ho 0) (ho 1)) (stripe_closure hd h.some 0 (by decide)) (stripe_closure hd h.some 1 (by decide))

theorem countablePiWeight (hd : DenseRange d) : CountablePiWeight (Space S d) :=
  .of_isolated countable_dots (fun U hu hn ↦ by
    obtain ⟨x, hx, hm⟩ := (dense_dots hd).inter_open_nonempty U hu hn
    exact ⟨x, hm, hx, isolated hm⟩)

theorem not_countableDenseHomogeneous (hd : DenseRange d) (h : Nonempty S) :
    ¬ CountableDenseHomogeneousSpace (Space S d) := by
  intro he
  let x := includeBase d h.some
  have hD := dense_dots (S := S) hd
  obtain ⟨e, he'⟩ := he.out _ _ countable_dots hD (countable_dots.insert x)
    (hD.mono (subset_insert x _))
  have hx : x ∈ e '' dots S d := he'.symm ▸ mem_insert x _
  obtain ⟨y, hy, hyx⟩ := hx
  have hx' : IsOpen {x} := by
    simpa only [image_singleton, hyx] using e.isOpenMap _ (isolated hy)
  obtain ⟨_, rfl, hd'⟩ := hD.inter_open_nonempty _ hx' (singleton_nonempty x)
  exact hd' rfl

omit [TopologicalSpace Z] in
/-- The original subspace and the countably many new points together exhaust the extension. -/
theorem decompose (U : Set (Space S d)) :
    U = (U ∩ dots S d) ∪ includeBase d '' (includeBase d ⁻¹' U) := by
  ext x
  refine ⟨fun hx ↦ ?_, fun h ↦ h.elim (fun h ↦ h.1) (fun h ↦ image_preimage_subset _ _ h)⟩
  by_cases h : proj x = basePoint
  · obtain ⟨y, rfl⟩ := mem_base_iff.mpr h
    exact Or.inr (mem_image_of_mem _ hx)
  · exact Or.inl ⟨hx, h⟩

theorem hereditarilyLindelof [HereditarilyLindelofSpace S] :
    HereditarilyLindelofSpace (Space S d) := by
  refine HereditarilyLindelofSpace.of_forall_isOpen fun U _ ↦ ?_
  rw [decompose U]
  exact (countable_dots.mono inter_subset_right).isLindelof.union
    ((HereditarilyLindelofSpace.isLindelof _).image continuous_includeBase)

theorem anticompact [AnticompactSpace S] : AnticompactSpace (Space S d) := by
  constructor
  intro K hk
  have hp := ArensFort.finite_of_isCompact (hk.image continuous_proj)
  have hf : (K ∩ dots S d).Finite := Set.Finite.of_finite_image
    ((hp.subset (image_mono inter_subset_left))) fun _ hx _ _ h ↦ proj_inj hx.2 h
  have hb := AnticompactSpace.finite_of_isCompact _
    (closedEmbedding.isCompact_preimage hk)
  rw [decompose K]
  exact hf.union (hb.image _)

end TopologyByExample.ArensFortExtension
