/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ThinSets.Generic
public import TopologyByExample.Forcing.ThinSets.Joint.Masters

/-!
# An uncountable generic set at each index

At an index where all sets orthogonal to the ideal are countable, the
generic union has an uncountable section. This section meets each old
orthogonal set in only finitely many points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets.IdealFamily

open TransitiveModel
open FarRelationRows (snd snd_pair)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X Y i a b c x : ZFSet.{u}}

local notation "col(" i ", " a ")" => ZFSet.prod {i} a

private theorem mem_col : ZFSet.pair i x ∈ col(i, a) ↔ x ∈ a := by
  rw [ZFSet.pair_mem_prod, ZFSet.mem_singleton, and_iff_right rfl]

private theorem decompose (hx : x ∈ col(i, a)) : ∃ y ∈ a, x = ZFSet.pair i y := by
  obtain ⟨j, hj, y, hy, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain rfl := ZFSet.mem_singleton.mp hj
  exact ⟨y, hy, rfl⟩

private theorem countable_of_fibre (hi : i ∈ V) (hX : X ∈ V) (hb : b ∈ V)
    (hs : b ⊆ col(i, X)) (hc : IsCountableIn V (fibre X i b)) : IsCountableIn V b := by
  have hu := singleton_mem hi
  have hv := fibre_mem hX hi hb
  refine isCountableIn_of_subset hb (TransitiveModel.prod_mem hu hv) ?_
    (isCountableIn_prod hu hv (isCountableIn_singleton hi) hc)
  intro x hx
  obtain ⟨y, hy, rfl⟩ := decompose (hs hx)
  exact mem_col.mpr (mem_fibre.mpr ⟨hy, hx⟩)

private theorem finite_project (hX : X ∈ V) (ha : a ⊆ X)
    (h : {x | x ∈ col(i, a) ∩ b}.Finite) :
    a ∩ fibre X i b ∈ finSubsetsIn V X := by
  refine mem_finSubsetsIn_of_finite hX ((h.image snd).subset ?_)
    (fun _ h ↦ ha (ZFSet.mem_inter.mp h).1)
  intro x hx
  obtain ⟨hx, hy⟩ := ZFSet.mem_inter.mp hx
  exact ⟨_, ZFSet.mem_inter.mpr ⟨mem_col.mpr hx, (mem_fibre.mp hy).2⟩, snd_pair⟩

variable (S : IdealFamily V Y X)

include S

private theorem col_mem (hi : i ∈ Y) (ha : a ∈ S.I i) : col(i, a) ∈ S.sum := by
  have h₁ := trans S.index hi
  have h₂ := trans (S.valid hi).mem ha
  have h := TransitiveModel.prod_mem (singleton_mem h₁) h₂
  refine S.mem_sum.mpr ⟨h, ?_, isCountableIn_prod (singleton_mem h₁) h₂
    (isCountableIn_singleton h₁) ((S.valid hi).countable ha), ?_⟩
  · intro x hx
    obtain ⟨y, hy, rfl⟩ := decompose hx
    exact ZFSet.pair_mem_prod.mpr ⟨hi, (S.valid hi).sub ha hy⟩
  intro j hj
  have hm := fibre_mem S.space (trans S.index hj) h
  by_cases he : j = i
  · subst j
    exact (S.valid hi).mono hm (fun _ hx ↦ mem_col.mp (mem_fibre.mp hx).2) ha
  exact (S.valid hj).mono hm (fun _ hx ↦
    (he (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp (mem_fibre.mp hx).2).1)).elim)
    (S.valid hj).empty

private theorem orthogonal_on (hi : i ∈ Y) (ho : CountableOrthogonal V X (S.I i))
    (hb : b ∈ V) (hs : b ⊆ col(i, X))
    (h : ∀ a ∈ S.sum, a ∩ b ∈ finSubsetsIn V (ZFSet.prod Y X)) : IsCountableIn V b := by
  have hm := trans S.index hi
  refine countable_of_fibre hm S.space hb hs (ho _ (fibre_mem S.space hm hb) ZFSet.sep_subset ?_)
  exact fun _ ha ↦ finite_project S.space ((S.valid hi).sub ha)
    (finite_of_mem_finSubsetsIn S.prod_mem (h _ (S.col_mem hi ha)))

private theorem orthogonal_col (hi : i ∈ Y)
    (ho : ∀ c ∈ S.I i, c ∩ a ∈ finSubsetsIn V X) (hb : b ∈ S.sum) :
    b ∩ col(i, a) ∈ finSubsetsIn V (ZFSet.prod Y X) := by
  have h := finite_of_mem_finSubsetsIn S.space (ho _ (S.project hb hi))
  refine mem_finSubsetsIn_of_finite S.prod_mem ((h.image (ZFSet.pair i)).subset ?_)
    (fun _ h ↦ S.sub hb (ZFSet.mem_inter.mp h).1)
  intro x hx
  obtain ⟨hx, ha⟩ := ZFSet.mem_inter.mp hx
  obtain ⟨y, hy, rfl⟩ := decompose ha
  exact ⟨y, ZFSet.mem_inter.mpr ⟨mem_fibre.mpr
    ⟨(ZFSet.pair_mem_prod.mp (S.sub hb hx)).2, hx⟩, hy⟩, rfl⟩

omit S in
/-- The section of the generic union at a suitable index. -/
theorem exists_fibre {N : CTM.{u}} (T : IdealFamily N.carrier Y X)
    (hp : IsProperIn N.carrier T.isPIdeal.poset)
    (hi : i ∈ Y) (hu : ¬ IsCountableIn N.carrier X)
    (ho : CountableOrthogonal N.carrier X (T.I i))
    {G : Set ZFSet.{u}} (hG : IsGeneric T.isPIdeal.poset G) :
    ∃ b ∈ (N.extend _ hG).carrier, b ⊆ X ∧ ¬ IsCountableIn (N.extend _ hG).carrier b ∧
      ∀ A ∈ N.carrier, A ⊆ X → (∀ a ∈ T.I i, a ∩ A ∈ finSubsetsIn N.carrier X) →
        A ∩ b ∈ finSubsetsIn N.carrier X := by
  have hiV := trans T.index hi
  have hm := TransitiveModel.prod_mem (singleton_mem hiV) T.space
  have hs : col(i, X) ⊆ ZFSet.prod Y X := by
    intro z hz
    obtain ⟨x, hx, rfl⟩ := decompose hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩
  have huc : ¬ IsCountableIn N.carrier (col(i, X)) := fun hc ↦
    hu (SouslinPair.countable_of_relation T.space hm hc
      (R := fun x p ↦ p = ZFSet.pair i x) (by zfdef)
      (fun x hx ↦ ⟨_, mem_col.mpr hx, rfl⟩) fun _ _ _ _ _ _ h h' ↦
        (ZFSet.pair_inj.mp (h.symm.trans h')).2)
  obtain ⟨b, hb, hbs, hc, h⟩ := T.isPIdeal.exists_uncountable_on hp hm hs huc
    (fun _ ↦ T.orthogonal_on hi ho) hG
  have hNW : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  refine ⟨_, fibre_mem (hNW T.space) (hNW hiV) hb, ZFSet.sep_subset,
    fun h ↦ hc (countable_of_fibre (hNW hiV) (hNW T.space) hb hbs h), fun A hA hs h' ↦ ?_⟩
  have hf := finite_of_mem_finSubsetsIn T.prod_mem
    (h _ (TransitiveModel.prod_mem (singleton_mem hiV) hA) (fun _ ↦ T.orthogonal_col hi h'))
  exact finite_project T.space hs (hf.subset fun _ h ↦
    ZFSet.mem_inter.mpr (ZFSet.mem_inter.mp h).symm)

end TopologyByExample.Forcing.ThinSets.IdealFamily
