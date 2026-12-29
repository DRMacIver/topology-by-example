/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Limits
public import TopologyByExample.Forcing.SplittingLimit.Definable

/-!
# The full inverse limit of the closed levels

All branches through the levels form a closed subset of the cube on the first uncountable
ordinal. Every point of a level has a branch through it, and every basic neighbourhood of a
branch meets its fibre in another point, even after prescribing a countable initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows

/-- Branches through the entire inverse system in the current model. -/
def branches (V : Set ZFSet.{u}) [TransitiveModel V] (H : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∀ a ∈ aleph1In V, x ∩ a ∈ apply H a) (powersetIn V (aleph1In V))

/-- The fibre of a point at level `a`. -/
def fibre (V : Set ZFSet.{u}) [TransitiveModel V] (H a t : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ x ∩ a = t) (branches V H)

/-- Projection of a set of branches. -/
def project (V : Set ZFSet.{u}) [TransitiveModel V] (a D : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∃ y ∈ D, y ∩ a = x) (powersetIn V a)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H J D U a b x y t : ZFSet.{u}}

theorem branches_mem (hH : H ∈ V) : branches V H ∈ V :=
  sep_mem_of_definable (by zfdef) (powersetIn_mem aleph1In_mem)

theorem fibre_mem (hH : H ∈ V) (ha : a ∈ V) (ht : t ∈ V) : fibre V H a t ∈ V :=
  sep_mem_of_definable (by zfdef) (branches_mem hH)

theorem project_mem (ha : a ∈ V) (hd : D ∈ V) : project V a D ∈ V :=
  sep_mem_of_definable (by zfdef) (powersetIn_mem ha)

theorem mem_branches : x ∈ branches V H ↔
    x ∈ powersetIn V (aleph1In V) ∧ ∀ a ∈ aleph1In V, x ∩ a ∈ apply H a :=
  ZFSet.mem_sep

theorem mem_fibre : x ∈ fibre V H a t ↔ x ∈ branches V H ∧ x ∩ a = t := ZFSet.mem_sep

theorem mem_project (ha : a ∈ V) (hd : D ∈ V) : t ∈ project V a D ↔ ∃ x ∈ D, x ∩ a = t := by
  refine ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)
  rintro ⟨x, hx, rfl⟩
  exact (mem_powersetIn ha).mpr ⟨inter_mem (trans hd hx) ha, zfInter_subset_right⟩

theorem branch_sub (hx : x ∈ branches V H) : x ⊆ aleph1In V :=
  ((mem_powersetIn aleph1In_mem).mp (mem_branches.mp hx).1).2

theorem branch_at (hx : x ∈ branches V H) (ha : a ∈ aleph1In V) : x ∩ a ∈ apply H a :=
  (mem_branches.mp hx).2 a ha

theorem closed_project (h : Closed V b D) (hd : D ∈ V) (hb : b ∈ V) (ha : a ∈ V) (hab : a ⊆ b) :
    Closed V a (project V a D) := by
  refine ⟨ZFSet.sep_subset, ?_⟩
  intro x hx hh
  have hxV := trans (powersetIn_mem ha) hx
  have hxa := ((mem_powersetIn ha).mp hx).2
  let R (i y : ZFSet.{u}) := i ∈ y ↔ i ∈ x
  have hr : Definable2 V R := by unfold R; zfdef
  obtain ⟨y, hy, he⟩ := h.clusterFor hb hd ha hr fun S hS hs ↦ by
    obtain ⟨d, hd', hds⟩ := exists_mem_finSubsetsIn ha hS hs
    obtain ⟨z, hz, hz'⟩ := hh _ (hood_mem ha hd') hits_self
    obtain ⟨y, hy, rfl⟩ := (mem_project ha hd).mp hz
    exact ⟨y, hy, fun i hi ↦ hits_hood.mp
      ((inter_hits (basic_support ha (hood_mem ha hd'))).mp hz') i ((hds i).mpr hi)⟩
  refine (mem_project ha hd).mpr ⟨y, hy, ?_⟩
  ext i
  by_cases hi : i ∈ a
  · obtain ⟨z, _, hz, he⟩ := he _ (hood_mem hb (singleton_mem_finSubsetsIn hb (hab hi)))
      hits_self i hi
    exact ZFSet.mem_inter.trans ((and_iff_left hi).trans
      ((hits_hood.mp hz i (ZFSet.mem_singleton.mpr rfl)).symm.trans he))
  exact iff_of_false (fun h ↦ hi (ZFSet.mem_inter.mp h).2) (fun h ↦ hi (hxa h))

theorem exists_basic_level (h : U ∈ basic V (aleph1In V)) (ha : a ∈ aleph1In V) :
    ∃ b ∈ aleph1In V, a ⊆ b ∧ U ∈ basic V b := by
  have hv := aleph1In_mem (M := V)
  have hf := (finite_of_mem_finSubsetsIn hv (mem_basic h).2.1).insert a
  obtain ⟨b, hb, he⟩ := exists_aleph1In_above_finite (M := V) hf fun i hi ↦
    hi.elim (· ▸ ha) (fun h' ↦ basic_support hv h h')
  have hbV := trans hv hb
  have hf' := mem_finSubsetsIn_of_finite hbV (finite_of_mem_finSubsetsIn hv (mem_basic h).2.1)
    fun i hi ↦ he i (.inr hi)
  obtain ⟨he', -, hs⟩ := mem_basic h
  refine ⟨b, hb, (isOrdinal_aleph1In.mem hb).isTransitive _ (he a (.inl rfl)), ?_⟩
  exact he'.symm ▸ pair_mem_basic.mpr ⟨hf', mem_finSubsetsIn_of_subset hbV hf' hs, hs⟩

theorem basic_of_level (ha : a ∈ aleph1In V) (hu : U ∈ basic V a) :
    U ∈ basic V (aleph1In V) :=
  basic_mono (trans aleph1In_mem ha) aleph1In_mem (isOrdinal_aleph1In.isTransitive _ ha) hu

namespace System

variable (h : System V H J)
include h

theorem branch (ha : a ∈ aleph1In V) (ht : t ∈ apply H a) : ∃ x, x ∈ fibre V H a t := by
  obtain ⟨x, hx, he, hh⟩ := branchExists aleph1In_mem isOrdinal_aleph1In h.mem
    h.closed h.down h.onto ha ht
  exact ⟨x, mem_fibre.mpr ⟨mem_branches.mpr ⟨hx, hh⟩, he⟩⟩

theorem nonempty : ∃ x, x ∈ branches V H := by
  obtain ⟨x, hx⟩ := h.branch (omega_subset_aleph1In ZFSet.omega_zero) h.zero
  exact ⟨x, (mem_fibre.mp hx).1⟩

theorem closed_branches : Closed V (aleph1In V) (branches V H) := by
  refine ⟨ZFSet.sep_subset, fun x hx hh ↦ mem_branches.mpr ⟨hx, ?_⟩⟩
  intro a ha
  refine (h.closed a ha).of_projected (trans aleph1In_mem ha) aleph1In_mem
    (isOrdinal_aleph1In.isTransitive a ha) (trans (powersetIn_mem aleph1In_mem) hx) ?_
  intro U hU hu
  obtain ⟨y, hy, hy'⟩ := hh U hU hu
  exact ⟨y, hy', branch_at hy ha⟩

theorem split_branch (hx : x ∈ branches V H) (ha : a ∈ aleph1In V) :
    ∃ y ∈ branches V H, y ∩ a = x ∩ a ∧ y ≠ x := by
  obtain ⟨b, hb, hab, y, hy, z, hz, he, he', hn⟩ := h.split a ha _ (branch_at hx ha)
  obtain ⟨u, hu⟩ := h.branch hb hy
  obtain ⟨v, hv⟩ := h.branch hb hz
  obtain ⟨hu, hux⟩ := mem_fibre.mp hu
  obtain ⟨hv, hvx⟩ := mem_fibre.mp hv
  by_cases hux' : u = x
  · refine ⟨v, hv, (cut_eq hvx hab).trans he', ?_⟩
    rintro rfl
    exact hn (hux.symm.trans (hux' ▸ hvx))
  exact ⟨u, hu, (cut_eq hux hab).trans he, hux'⟩

theorem perfect_fibre (ha : a ∈ aleph1In V) (ht : t ∈ apply H a) :
    Perfect V (aleph1In V) (fibre V H a t) := by
  refine ⟨⟨fun _ hx ↦ (mem_branches.mp (mem_fibre.mp hx).1).1, ?_⟩, h.branch ha ht, ?_⟩
  · intro x hx hh
    have hxb := h.closed_branches.2 _ hx fun U hU hu ↦ by
      obtain ⟨y, hy, hy'⟩ := hh U hU hu
      exact ⟨y, (mem_fibre.mp hy).1, hy'⟩
    refine mem_fibre.mpr ⟨hxb, ?_⟩
    ext i
    by_cases hi : i ∈ a
    · have hio := isOrdinal_aleph1In.isTransitive a ha hi
      obtain ⟨y, hy, hy'⟩ := hh _ (hood_mem aleph1In_mem
        (singleton_mem_finSubsetsIn aleph1In_mem hio)) hits_self
      rw [← (mem_fibre.mp hy).2, ZFSet.mem_inter, ZFSet.mem_inter]
      exact and_congr (hits_hood.mp hy' i (ZFSet.mem_singleton.mpr rfl)).symm Iff.rfl
    exact iff_of_false (fun h ↦ hi (ZFSet.mem_inter.mp h).2) (fun h' ↦ hi (h.subset _ ha _ ht h'))
  intro x hx U hU hu
  obtain ⟨hx, he⟩ := mem_fibre.mp hx
  obtain ⟨b, hb, hab, hu'⟩ := exists_basic_level hU ha
  obtain ⟨y, hy, he', hn⟩ := h.split_branch hx hb
  refine ⟨y, mem_fibre.mpr ⟨hy, (cut_eq he' hab).trans ((cut_cut hab).trans he)⟩, hn, ?_⟩
  have hsb := basic_support (trans aleph1In_mem hb) hu'
  exact (inter_hits hsb).mp (he'.symm ▸ (inter_hits hsb).mpr hu)

end System

end TopologyByExample.Forcing.SplittingLimit
