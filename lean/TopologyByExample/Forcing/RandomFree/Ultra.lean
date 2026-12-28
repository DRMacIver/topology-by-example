/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Unbounded
public import TopologyByExample.Forcing.Combinatorics.FiniteCover
import Mathlib.Data.Set.Finite.Range
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Uniform ultrafilters containing prescribed families

Choose a maximal family with no finite cover of the first uncountable
ordinal. Begin with all sets that are bounded or almost disjoint from
one of the prescribed sets. Take complements to obtain a uniform
ultrafilter inside the transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

/-- Every finite family of countable ordinals has a strict countable upper bound. -/
theorem finite_bound {ι : Type*} [Finite ι] (f : ι → ZFSet.{u}) (hf : ∀ i, f i ∈ W) :
    ∃ γ ∈ W, ∀ i, f i ∈ γ := by
  have hw := aleph1In_mem (M := V)
  obtain ⟨F, hF, hm⟩ := exists_mem_finSubsetsIn hw (Set.finite_range f)
    (fun _ ⟨i, he⟩ ↦ he ▸ hf i)
  have h := mem_of_mem_finSubsetsIn hw hF
  obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 h
    (subset_of_mem_finSubsetsIn hw hF)
    (isCountableIn_of_finite h (finite_of_mem_finSubsetsIn hw hF))
  exact ⟨γ, hγ, fun i ↦ hb _ ((hm _).mpr ⟨i, rfl⟩)⟩

private theorem covered {E J X F : ZFSet.{u}} (he : E ∈ V) (hj : FiniteCover.Maximal V W E J)
    (hx : X ∈ E) (hf : F ∈ finSubsetsIn V E) (hs : F ⊆ J)
    (hc : ∀ x ∈ X, ∃ Y ∈ F, x ∈ Y) : X ∈ J := by
  by_contra hno
  obtain ⟨G, hg, hgJ, hgx⟩ := hj.covers X hx hno
  obtain ⟨x, hx, hh⟩ := hj.avoids _ (union_mem_finSubsetsIn he hf hg)
    fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hs h) (fun h ↦ hgJ h)
  by_cases h : x ∈ X
  · obtain ⟨Y, hy, hyx⟩ := hc x h
    exact hh Y (ZFSet.mem_union.mpr (.inl hy)) hyx
  obtain ⟨Y, hy, hyx⟩ := hgx x hx h
  exact hh Y (ZFSet.mem_union.mpr (.inr hy)) hyx

/-- A family of definable sets with unbounded finite intersections is included
in a uniform ultrafilter of the model. -/
theorem exists_uniform {I : ZFSet.{u}} (hI : I ∈ V) (hi : ∃ i, i ∈ I)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hp : Definable2 V P)
    (h : ∀ F ∈ finSubsetsIn V I, ∀ γ ∈ W, ∃ ξ ∈ W, γ ∈ ξ ∧ ∀ i ∈ F, P i ξ) :
    ∃ U, IsUniformUltrafilterIn V U ∧ ∀ i ∈ I, ZFSet.sep (P i) W ∈ U := by
  classical
  have hw := aleph1In_mem (M := V)
  have he := powersetIn_mem hw
  let E := powersetIn V W
  let A := ZFSet.sep (fun X ↦ ∃ i ∈ I, ∃ γ ∈ W, ∀ ξ ∈ X, γ ∈ ξ → ¬ P i ξ) E
  have ha : A ∈ V := sep_mem_of_definable (by zfdef [hp]) he
  have hn (F) (hf : F ∈ finSubsetsIn V E) (hs : F ⊆ A) : ∃ x ∈ W, ∀ X ∈ F, x ∉ X := by
    have : Finite {X // X ∈ F} := finite_of_mem_finSubsetsIn he hf
    have hex (X : {X // X ∈ F}) : ∃ i ∈ I, ∃ γ ∈ W, ∀ ξ ∈ X.val, γ ∈ ξ → ¬ P i ξ :=
      (ZFSet.mem_sep.mp (hs X.property)).2
    choose i hi b hb hb' using hex
    obtain ⟨γ, hγ, hbγ⟩ := finite_bound b hb
    obtain ⟨G, hg, he⟩ := exists_mem_finSubsetsIn hI (Set.finite_range i)
      (fun _ ⟨j, h⟩ ↦ h ▸ hi j)
    obtain ⟨ξ, hξ, hγξ, hh⟩ := h G hg γ hγ
    exact ⟨ξ, hξ, fun X hX hx ↦ hb' ⟨X, hX⟩ ξ hx
      (mem_aleph1In_trans hξ (hbγ _) hγξ) (hh _ ((he _).mpr ⟨⟨X, hX⟩, rfl⟩))⟩
  obtain ⟨J, hj, hAJ⟩ := FiniteCover.exists_maximal hw he ha ZFSet.sep_subset hn
  let U := ZFSet.sep (fun X ↦ W \ X ∈ J) E
  have hdiff : Definable2 V fun Y X ↦ Y = W \ X := by
    have hd : Definable2 V fun Y X ↦
        (∀ x ∈ Y, x ∈ W ∧ x ∉ X) ∧ ∀ x ∈ W, x ∉ X → x ∈ Y := by zfdef
    refine hd.of_iff fun _ _ ↦ ⟨fun ⟨h₁, h₂⟩ ↦ ZFSet.ext fun x ↦ ?_, fun h ↦ ?_⟩
    · rw [ZFSet.mem_sdiff]
      exact ⟨h₁ x, fun h ↦ h₂ x h.1 h.2⟩
    · exact ⟨fun x hx ↦ ZFSet.mem_sdiff.mp (h ▸ hx),
        fun x hx hn ↦ h ▸ ZFSet.mem_sdiff.mpr ⟨hx, hn⟩⟩
  have hu : U ∈ V := sep_mem_of_definable (P := fun X ↦ W \ X ∈ J)
    (DefinablePred.mem' (.app1 hdiff (fun _ h ↦ sdiff_mem hw h) (.var 0)) (.const hj.mem)) he
  have sub (X) (hx : X ∈ U) : X ∈ V ∧ X ⊆ W :=
    (mem_powersetIn hw).mp (ZFSet.mem_sep.mp hx).1
  have cp {X} (hx : X ∈ V) : W \ X ∈ E :=
    (mem_powersetIn hw).mpr ⟨sdiff_mem hw hx, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩
  have two {X Y} (hx : X ∈ J) (hy : Y ∈ J) : insert X ({Y} : ZFSet.{u}) ⊆ J := by
    intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | h
    · exact hx
    rwa [ZFSet.mem_singleton.mp h]
  have hn {X} (hx : X ∈ U) (h : X ∈ J) : False := by
    have hy := (ZFSet.mem_sep.mp hx).2
    obtain ⟨x, hx, hh⟩ := hj.avoids _ (insert_mem_finSubsetsIn he (hj.sub h)
      (singleton_mem_finSubsetsIn he (hj.sub hy))) (two h hy)
    exact hh _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      (ZFSet.mem_sdiff.mpr ⟨hx, hh _ (ZFSet.mem_insert _ _)⟩)
  refine ⟨U, ⟨hu, ?_, ?_, ?_, fun X hx ↦ (sub X hx).2, ?_⟩, ?_⟩
  · intro X hx Y hy
    have hm := inter_mem (sub X hx).1 (sub Y hy).1
    have hX := (ZFSet.mem_sep.mp hx).2
    have hY := (ZFSet.mem_sep.mp hy).2
    refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hw).mpr
      ⟨hm, fun _ h ↦ (sub X hx).2 (ZFSet.mem_inter.mp h).1⟩, covered he hj (cp hm)
        (insert_mem_finSubsetsIn he (hj.sub hX) (singleton_mem_finSubsetsIn he (hj.sub hY)))
        (two hX hY) ?_⟩
    intro x hx
    obtain ⟨hx, hn⟩ := ZFSet.mem_sdiff.mp hx
    by_cases h : x ∈ X
    · exact ⟨_, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
        ZFSet.mem_sdiff.mpr ⟨hx, fun hy ↦ hn (ZFSet.mem_inter.mpr ⟨h, hy⟩)⟩⟩
    exact ⟨_, ZFSet.mem_insert _ _, ZFSet.mem_sdiff.mpr ⟨hx, h⟩⟩
  · intro X hx Y hy hs hxy
    have hX := (ZFSet.mem_sep.mp hx).2
    refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hw).mpr ⟨hy, hs⟩,
      covered he hj (cp hy) (singleton_mem_finSubsetsIn he (hj.sub hX)) ?_ ?_⟩
    · intro Z hZ
      rwa [ZFSet.mem_singleton.mp hZ]
    exact fun x hx ↦ ⟨_, ZFSet.mem_singleton.mpr rfl, ZFSet.mem_sdiff.mpr
      ⟨(ZFSet.mem_sdiff.mp hx).1, fun h ↦ (ZFSet.mem_sdiff.mp hx).2 (hxy h)⟩⟩
  · intro X hx hs
    have hX := (mem_powersetIn hw).mpr ⟨hx, hs⟩
    by_cases h : X ∈ J
    · refine .inr (ZFSet.mem_sep.mpr ⟨cp hx, covered he hj (cp (sdiff_mem hw hx))
        (singleton_mem_finSubsetsIn he hX) ?_ ?_⟩)
      · intro Z hZ
        rwa [ZFSet.mem_singleton.mp hZ]
      rintro x hx
      obtain ⟨hx, hn⟩ := ZFSet.mem_sdiff.mp hx
      exact ⟨X, ZFSet.mem_singleton.mpr rfl,
        Classical.byContradiction fun h ↦ hn (ZFSet.mem_sdiff.mpr ⟨hx, h⟩)⟩
    obtain ⟨F, hf, hs, hc⟩ := hj.covers X hX h
    exact .inl (ZFSet.mem_sep.mpr ⟨hX, covered he hj (cp hx) hf hs fun _ h ↦
      hc _ (ZFSet.mem_sdiff.mp h).1 (ZFSet.mem_sdiff.mp h).2⟩)
  · intro X hx γ hγ
    obtain ⟨i, hi⟩ := hi
    by_contra h
    exact hn hx (hAJ (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hx).1, i, hi,
      γ, hγ, fun x hx hγx ↦ (h ⟨x, hx, hγx⟩).elim⟩))
  · intro i hi
    have hm : ZFSet.sep (P i) W ∈ V := sep_mem_of_definable
      (hp.app (.const (trans hI hi)) (.var 0)) hw
    refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hw).mpr ⟨hm, ZFSet.sep_subset⟩,
      hAJ (ZFSet.mem_sep.mpr ⟨cp hm, i, hi, _, omega_mem_aleph1In, ?_⟩)⟩
    exact fun x hx _ hp ↦ (ZFSet.mem_sdiff.mp hx).2 (ZFSet.mem_sep.mpr
      ⟨(ZFSet.mem_sdiff.mp hx).1, hp⟩)

end TopologyByExample.Forcing.RandomFree
