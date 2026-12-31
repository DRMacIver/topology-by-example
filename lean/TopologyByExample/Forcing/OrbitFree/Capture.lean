/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitFree.Edges
import TopologyByExample.Forcing.LabelCovers.Definable
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Capturing a bounded set on a single branch

Two vertices with a common upper bound have compatible prefixes. Take
the union of their changes over the whole bounded set. For uncountably
many vertices the levels are unbounded, so this union has finite trace
on every countable ordinal. The union itself belongs to the model and
therefore must be finite.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitFree.Data

open TransitiveModel Orbit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A C j S X g k α β x y : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

private theorem common (hm : X ∈ V) (hb : BoundedSetIn V W (amalgam V A C j S) X)
    (hx : x ∈ X) (hy : y ∈ X) :
    ∃ z, ZFSet.pair x z ∈ amalgam V A C j S ∧ ZFSet.pair y z ∈ amalgam V A C j S := by
  have hf := insert_mem_finSubsetsIn hm hx (singleton_mem_finSubsetsIn hm hy)
  have ht := mem_of_mem_finSubsetsIn hm hf
  obtain ⟨z, -, hz⟩ := hb _ ht ((finitePartIn_iff ht).mpr ((mem_finSubsetsIn_iff hm).mp hf))
  exact ⟨z, (hz _ (ZFSet.mem_insert _ _)).2,
    (hz _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))).2⟩

private theorem agree (d : Data V A C j S) (hm : X ∈ V)
    (hb : BoundedSetIn V W (amalgam V A C j S) X)
    (hg : g ∈ Γ) (ha : α ∈ W) (hx : vertex A j g α ∈ X)
    (hk : k ∈ Γ) (hβ : β ∈ W) (hy : vertex A j k β ∈ X)
    (h : x ∈ insert α α) (h' : x ∈ insert β β) : x ∈ g ↔ x ∈ k := by
  obtain ⟨z, h₁, h₂⟩ := common hm hb hx hy
  obtain ⟨-, -, i, hi, hic, a, hₐ, b, hᵦ, he, rfl, -⟩ := pair_mem_pairSep.mp h₁
  obtain ⟨c, hc, he', -⟩ := d.pull hi hic hᵦ h₂
  obtain rfl := d.level hg hi ha hₐ he
  obtain rfl := d.level hk hi hβ (isOrdinal_aleph1In.isTransitive _ hᵦ hc) he'
  exact (d.flips hg hi ha he h).trans (d.flips hk hi hβ he' h').symm

/-- All changes observed at or below at least one of the levels in use. -/
private def changes (V : Set ZFSet.{u}) [TransitiveModel V] (A C j X : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∃ g ∈ finSubsetsIn V (aleph1In V), g ⊆ C ∧
    ∃ α ∈ aleph1In V, vertex A j g α ∈ X ∧ x ∈ insert α α ∧ x ∈ g) (aleph1In V)

private theorem changes_mem (d : Data V A C j S) (hm : X ∈ V) : changes V A C j X ∈ V := by
  have hw := aleph1In_mem (M := V)
  have hf := finSubsetsIn_mem hw
  have ha := d.branch
  have hc := d.club
  have hj := d.code
  refine sep_mem_of_definable ?_ hw
  unfold vertex add
  zfdef [LabelCovers.def_sdiff (V := V)] <;> exact LabelCovers.closed_sdiff

private theorem read (d : Data V A C j S) (hm : X ∈ V)
    (hb : BoundedSetIn V W (amalgam V A C j S) X) (hx : x ∈ X) :
    ∃ α ∈ W, x = vertex A j (changes V A C j X) α ∧
      {z | z ∈ changes V A C j X ∧ z ∈ insert α α}.Finite := by
  obtain ⟨z, h₁, -⟩ := common hm hb hx hx
  obtain ⟨-, -, i, hi, hic, a, ha, b, _, rfl, -⟩ := pair_mem_pairSep.mp h₁
  have he (u) (hu : u ∈ insert a a) : u ∈ changes V A C j X ↔ u ∈ i := by
    refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_sep.mpr ⟨subset_of_mem_finSubsetsIn aleph1In_mem hi h,
      i, hi, hic, a, ha, hx, hu, h⟩⟩
    obtain ⟨-, k, hk, -, c, hc, hy, hu', huk⟩ := ZFSet.mem_sep.mp h
    exact (d.agree hm hb hk hc hy hi ha hx hu' hu).mp huk
  refine ⟨a, ha, ?_, (finite_of_mem_finSubsetsIn aleph1In_mem hi).subset fun u hu ↦
    (he _ hu.2).mp hu.1⟩
  suffices add A (changes V A C j X) ∩ insert a a = add A i ∩ insert a a by
    rw [vertex, vertex, this]
  apply ZFSet.ext
  intro u
  by_cases hu : u ∈ insert a a
  · simp only [ZFSet.mem_inter, mem_add, he u hu]
  simp [hu]

/-- All members of an uncountable bounded set occur on one of the permitted branches. -/
theorem capture (d : Data V A C j S) (hm : X ∈ V)
    (hb : BoundedSetIn V W (amalgam V A C j S) X) (hu : ¬ IsCountableIn V X) :
    ∃ g ∈ Γ, g ⊆ C ∧ ∀ x ∈ X, ∃ α ∈ W, x = vertex A j g α := by
  let f := changes V A C j X
  have hf : f ∈ V := d.changes_mem hm
  have hw : f ⊆ W := ZFSet.sep_subset
  refine ⟨f, mem_finSubsetsIn_of_finite aleph1In_mem ?_ hw, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · by_contra hinf
    obtain ⟨t, ht, htf, htc, hti⟩ : ∃ t ∈ V, t ⊆ f ∧ IsCountableIn V t ∧ {x | x ∈ t}.Infinite := by
      by_cases h : IsCountableIn V f
      · exact ⟨f, hf, fun _ h ↦ h, h, hinf⟩
      exact CccPrecaliber.exists_countable_infinite hf h
    obtain ⟨γ, hγ, h⟩ := exists_bound_of_isCountableIn_aleph1 ht (htf.trans hw) htc
    have he := embedding_mem d.branch d.code hf
    refine hu (SouslinPair.countable_of_relation hm (trans aleph1In_mem hγ)
      (isCountableIn_of_mem_aleph1In hγ) (R := fun x a ↦ ZFSet.pair a x ∈ embedding V A j f)
      (by zfdef) (fun x hx ↦ ?_) (fun _ _ _ _ _ _ h₁ h₂ ↦
        (pair_mem_pairSep.mp h₁).2.2.trans (pair_mem_pairSep.mp h₂).2.2.symm))
    obtain ⟨α, ha, e, hfin⟩ := d.read hm hb hx
    have hxw : x ∈ W := by
      obtain ⟨_, h, -⟩ := common hm hb hx hx
      exact (pair_mem_pairSep.mp h).1
    refine ⟨α, ?_, pair_mem_pairSep.mpr ⟨ha, hxw, e⟩⟩
    rcases (isOrdinal_aleph1In.mem ha).mem_trichotomous (isOrdinal_aleph1In.mem hγ) with
      hlt | rfl | hgt
    · exact hlt
    · exact (hti (hfin.subset fun u hu ↦ ⟨htf hu, ZFSet.mem_insert_of_mem _ (h _ hu)⟩)).elim
    exact (hti (hfin.subset fun u hu ↦ ⟨htf hu, ZFSet.mem_insert_of_mem _
      ((isOrdinal_aleph1In.mem ha).isTransitive _ hgt (h _ hu))⟩)).elim
  · obtain ⟨-, _, -, hc, _, -, -, -, hx⟩ := ZFSet.mem_sep.mp hx
    exact hc hx
  obtain ⟨α, ha, he, -⟩ := d.read hm hb hx
  exact ⟨α, ha, he⟩

end TopologyByExample.Forcing.OrbitFree.Data
