/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import Mathlib.Topology.Algebra.Group.Quotient

/-!
# Extending a nonclosed discrete cyclic subgroup to the Sorgenfrey line

Given a regular Hausdorff abelian paratopological group containing a discrete nonclosed
copy of the integers, glue that copy to the integers in the Sorgenfrey line by quotienting
the product by the diagonal copy. The half-open unit interval gives a fundamental domain
which is open. Its product with the original group is homeomorphic to the quotient, so the
quotient is again regular Hausdorff. For a countable original group it is also Lindelöf,
hence normal.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.SorgenfreySubgroup

open Set Topology Function TopologicalSpace
open scoped TopologyByExample.SorgenfreyLine

variable {H : Type} [AddCommGroup H] [TopologicalSpace H] [ContinuousAdd H]

private def diag (ι : ℤ →+ H) : ℤ →+ H × ℝₗ := ι.prod (Int.castAddHom ℝₗ)
private abbrev Q (ι : ℤ →+ H) := (H × ℝₗ) ⧸ (diag ι).range
private abbrev π (ι : ℤ →+ H) : H × ℝₗ →+ Q ι := QuotientAddGroup.mk' _

omit [TopologicalSpace H] [ContinuousAdd H] in
private theorem same (ι : ℤ →+ H) (x y : H × ℝₗ) :
    π ι x = π ι y ↔ ∃ n : ℤ, ι n = x.1 - y.1 ∧ (n : ℝₗ) = x.2 - y.2 := by
  change (x : Q ι) = (y : Q ι) ↔ _
  rw [QuotientAddGroup.eq_iff_sub_mem]
  simp only [AddMonoidHom.mem_range, Prod.ext_iff]
  rfl

private theorem continuous_plus (ι : ℤ →+ H) : Continuous (fun z : Q ι × Q ι ↦ z.1 + z.2) := by
  rw [← (QuotientAddGroup.isOpenQuotientMap_mk.prodMap
    QuotientAddGroup.isOpenQuotientMap_mk).continuous_comp_iff]
  exact QuotientAddGroup.continuous_mk.comp continuous_add

private abbrev strip : Set (H × ℝₗ) := univ ×ˢ Ico 0 1

private noncomputable def stripEquiv (ι : ℤ →+ H) : (strip (H := H)) ≃ₜ Q ι := by
  let v (x : strip (H := H)) := π ι x.val
  have hc : Continuous v := QuotientAddGroup.continuous_mk.comp continuous_subtypeVal
  have ho : IsOpenMap v := QuotientAddGroup.isOpenMap_coe.comp
    (isOpen_univ.prod (SorgenfreyLine.isOpen_Ico _ _)).isOpenMap_subtypeVal
  refine (Equiv.ofBijective v ⟨?_, ?_⟩).toHomeomorphOfContinuousOpen hc ho
  · intro x y he
    obtain ⟨n,hn,hr⟩ := (same ι _ _).mp he
    obtain ⟨hx₁,hx₂⟩ := x.property.2
    obtain ⟨hy₁,hy₂⟩ := y.property.2
    have hlo : (-1 : ℝₗ) < n := by linarith
    have hhi : (n : ℝₗ) < 1 := by linarith
    have hz : n = 0 := by
      have h₁ : (-1 : ℤ) < n := by exact_mod_cast hlo
      have h₂ : n < (1 : ℤ) := by exact_mod_cast hhi
      omega
    subst n
    simp only [map_zero, Int.cast_zero] at hn hr
    exact Subtype.ext (Prod.ext (sub_eq_zero.mp hn.symm) (sub_eq_zero.mp hr.symm))
  · intro w
    obtain ⟨⟨h,t⟩, rfl⟩ := QuotientAddGroup.mk_surjective w
    let n := ⌊SorgenfreyLine.toReal t⌋
    have hlo : (n : ℝₗ) ≤ t := Int.floor_le (SorgenfreyLine.toReal t)
    have hhi : t < (n : ℝₗ) + 1 := Int.lt_floor_add_one (SorgenfreyLine.toReal t)
    refine ⟨⟨(h - ι n, t - n), ⟨mem_univ _, sub_nonneg.mpr hlo, by linarith⟩⟩, ?_⟩
    apply (same ι _ _).mpr
    exact ⟨-n, by simp, by simp⟩

private def inc (ι : ℤ →+ H) : ℝₗ →+ Q ι := (π ι).comp (AddMonoidHom.inr H ℝₗ)

private theorem emb_inc (ι : ℤ →+ H) (hi : IsEmbedding ι) : IsEmbedding (inc ι) := by
  have hc : Continuous (inc ι) := QuotientAddGroup.continuous_mk.comp
    (continuous_const.prodMk continuous_id)
  obtain ⟨V,hV,he⟩ := hi.isInducing.isOpen_iff.mp (isOpen_discrete ({0} : Set ℤ))
  have h0 : (0 : H) ∈ V := by
    have hm : (0 : ℤ) ∈ ι ⁻¹' V := he.symm ▸ mem_singleton 0
    simpa using hm
  constructor
  · constructor
    apply le_antisymm hc.le_induced
    intro U hU
    apply isOpen_induced_iff.mpr
    refine ⟨π ι '' (V ×ˢ U), QuotientAddGroup.isOpenMap_coe _ (hV.prod hU), ?_⟩
    ext t
    constructor
    · rintro ⟨⟨h,s⟩,⟨hh,hs⟩,e⟩
      obtain ⟨n, hn, hr⟩ := (same ι (h,s) (0,t)).mp e
      simp only [sub_zero] at hn
      have hm : n ∈ ι ⁻¹' V := by change ι n ∈ V; rwa [hn]
      rw [he] at hm
      obtain rfl : n = 0 := hm
      simp only [Int.cast_zero] at hr
      rwa [← sub_eq_zero.mp hr.symm]
    · intro ht
      exact ⟨(0,t), ⟨h0,ht⟩, rfl⟩
  · intro s t e
    obtain ⟨n,hn,hr⟩ := (same ι (0,s) (0,t)).mp e
    have hz : n = 0 := hi.injective (by simpa using hn)
    subst n
    exact sub_eq_zero.mp (by simpa using hr.symm)

omit [TopologicalSpace H] [ContinuousAdd H] in
private theorem preimage_inc (ι : ℤ →+ H) :
    (fun h : H ↦ π ι (h,0)) ⁻¹' range (inc ι) = range ι := by
  ext h
  constructor
  · rintro ⟨t, ht⟩
    obtain ⟨n,hn,-⟩ := (same ι (h,0) (0,t)).mp ht.symm
    exact ⟨n, by simpa using hn⟩
  · rintro ⟨n,rfl⟩
    refine ⟨-(n : ℝₗ), Eq.symm ((same ι _ _).mpr ⟨n, ?_, ?_⟩)⟩ <;> simp

/-- A countable Tychonoff abelian paratopological group with a discrete nonclosed copy of
the integers yields a normal Hausdorff abelian paratopological group containing a nonclosed
copy of the Sorgenfrey line. -/
theorem of_cyclic [T35Space H] [Countable H] (ι : ℤ →+ H) (hi : IsEmbedding ι)
    (hn : ¬ IsClosed (range ι)) :
    ∃ (G : Type) (_ : AddCommGroup G) (_ : TopologicalSpace G) (_ : ContinuousAdd G)
      (_ : T4Space G) (e : ℝₗ →+ G), IsEmbedding e ∧ ¬ IsClosed (range e) := by
  let e := stripEquiv ι
  have : CompletelyRegularSpace (Q ι) := e.symm.isEmbedding.isInducing.completelyRegularSpace
  have : T1Space (Q ι) := e.t1Space
  let : LindelofSpace (H × ℝₗ) := by
    apply isLindelof_univ_iff.mp
    have he : (⋃ h : H, range (fun s : ℝₗ ↦ (h,s))) = univ :=
      eq_univ_of_forall fun p ↦ mem_iUnion.mpr ⟨p.1,p.2,rfl⟩
    rw [← he]
    exact isLindelof_iUnion fun h ↦ isLindelof_range (continuous_const.prodMk continuous_id)
  have : LindelofSpace (Q ι) := LindelofSpace.of_continuous_surjective
    QuotientAddGroup.continuous_mk QuotientAddGroup.mk_surjective
  have : T4Space (Q ι) := ⟨⟩
  refine ⟨Q ι, inferInstance, inferInstance, ⟨continuous_plus ι⟩, inferInstance,
    inc ι, emb_inc ι hi, fun hh ↦ hn ?_⟩
  rw [← preimage_inc ι]
  exact hh.preimage (QuotientAddGroup.continuous_mk.comp (continuous_id.prodMk continuous_const))

end TopologyByExample.OpenProblems.Solutions.SorgenfreySubgroup
