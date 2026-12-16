/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CoherentTotallyDisconnected

/-!
# A Toronto topology on the countable ordinals

Basic neighbourhoods are initial intervals with finitely many points
deleted. Each infinite ordinal is a limit of the sequence of finite
ordinals, and the finite ordinals are isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ
open Ordinal

namespace TopologyByExample.LowerToronto

/-- The countable ordinals. -/
def Space := (ω₁ : Ordinal.{0}).ToType

instance : LinearOrder Space :=
  inferInstanceAs (LinearOrder (ω₁ : Ordinal.{0}).ToType)

instance : WellFoundedLT Space :=
  inferInstanceAs (WellFoundedLT (ω₁ : Ordinal.{0}).ToType)

instance : Uncountable Space := OmegaOne.instUncountable

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, (Iic x \ U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv x hx := by
    rw [sdiff_inter]
    exact (hu x hx.1).union (hv x hx.2)
  isOpen_sUnion S hs x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    exact (hs U hu x hx).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

instance : T1Space Space := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp fun y _ ↦ (finite_singleton x).subset ?_⟩
  exact fun _ h ↦ not_not.mp h.2

private theorem initial (x : Space) {F : Set Space} (hf : F.Finite) :
    IsOpen (Iic x \ F) := by
  intro y hy
  apply hf.subset
  exact fun z hz ↦ by_contra fun h ↦ hz.2
    ⟨mem_Iic.mpr (le_trans (mem_Iic.mp hz.1) (mem_Iic.mp hy.1)), h⟩

private theorem order_type {Y : Set Space} (e : Space ≃ Y) : Nonempty (Space ≃o Y) := by
  have hle : typeLT Y ≤ typeLT Space := type_set_le _
  have hge : typeLT Space ≤ typeLT Y := by
    have h : typeLT Space = (#Space).ord := by
      rw [show typeLT Space = (ω₁ : Ordinal.{0}) from type_toType _]
      change _ = (#(ω₁ : Ordinal.{0}).ToType).ord
      rw [mk_toType, card_omega, ord_aleph]
    rw [h, mk_congr e]
    exact ord_le_type _
  obtain ⟨f⟩ := type_eq.mp (le_antisymm hge hle)
  exact ⟨⟨f.toEquiv, fun {x y} ↦ by
    rw [← not_lt, ← not_lt]
    exact not_congr (f.map_rel_iff)⟩⟩

/-- Increasing enumeration of any uncountable subset gives a homeomorphism. -/
theorem toronto : TorontoSpace Space := by
  constructor
  rintro Y ⟨b⟩
  obtain ⟨e⟩ := order_type b
  let f : Space → Space := Subtype.val ∘ e
  have hi : Function.Injective f := Subtype.val_injective.comp e.injective
  refine ⟨⟨e.toEquiv, continuous_def.mpr ?_, continuous_def.mpr ?_⟩⟩
  · intro V hv
    obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hv
    intro x hx
    refine ((hu (f x) hx).preimage hi.injOn).subset ?_
    exact fun y hy ↦ ⟨e.monotone hy.1, hy.2⟩
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  intro y hy
  let F := Iic (e.symm y) \ U
  refine ⟨Subtype.val ⁻¹' (Iic y.val \ f '' F), ?_,
    (initial y.val ((hu _ hy).image f)).preimage continuous_subtypeVal, mem_Iic.mpr le_rfl, ?_⟩
  · intro z hz
    by_contra hn
    exact hz.2 ⟨e.symm z, ⟨e.symm.monotone hz.1, hn⟩, by simp [f]⟩
  rintro ⟨x, hx, hx'⟩
  have he : e x = y := Subtype.ext hx'
  exact hx.2 (by simpa [← he] using (show e.symm y ∈ U from hy))

/-- Inclusion of the finite ordinals. -/
def fin (n : ℕ) : Space :=
  OmegaOne.mk ⟨n, (natCast_lt_omega0 n).trans omega0_lt_omega_one⟩

/-- First infinite ordinal. -/
def limit : Space := OmegaOne.mk ⟨omega0, omega0_lt_omega_one⟩

private theorem fin_lt (n : ℕ) : fin n < limit := by
  apply OmegaOne.toOrd_lt_toOrd.mp
  simp [fin, limit, natCast_lt_omega0]

private theorem fin_inj : Function.Injective fin := by
  intro n m h
  simpa [fin] using congrArg OmegaOne.toOrd h

/-- Each finite ordinal is isolated. -/
theorem clopen_fin (n : ℕ) : IsClopen ({fin n} : Set Space) := by
  refine ⟨isClosed_singleton, ?_⟩
  rintro x (rfl : x = fin n)
  refine (((finite_Iic n).image fin).subset ?_).subset sdiff_subset
  intro y hy
  have h : OmegaOne.toOrd y ≤ n := by
    simpa [fin] using OmegaOne.toOrd_le_toOrd.mpr (mem_Iic.mp hy)
  obtain ⟨m, hm⟩ := lt_omega0.mp (h.trans_lt (natCast_lt_omega0 n))
  exact ⟨m, Nat.cast_le.mp (hm ▸ h), OmegaOne.toOrd_injective (by simp [fin, hm])⟩

/-- Every infinite ordinal is a limit of the sequence of finite ordinals. -/
theorem tendsto_fin {x : Space} (h : limit ≤ x) : Tendsto fin atTop (𝓝 x) := by
  refine tendsto_def.mpr fun U hu ↦ ?_
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨N, hN⟩ := ((ho _ hx).preimage fin_inj.injOn).bddAbove
  refine eventually_atTop.mpr ⟨N + 1, fun n hn ↦ hv ?_⟩
  exact by_contra fun he ↦ Nat.not_le_of_lt hn
    (hN (show n ∈ fin ⁻¹' (Iic x \ V) from ⟨(fin_lt _).le.trans h, he⟩))

/-- The minimum of each nonempty subspace is isolated in that subspace. -/
theorem scattered : ScatteredSpace Space :=
  scatteredSpace_of_isOpen_Iic fun x ↦ by simpa using initial x finite_empty

open CoherentTotallyDisconnected in
/-- Two compact saturated sets intersect in the infinite discrete set of finite ordinals. -/
theorem not_coherent : ¬ CoherentSpace Space := by
  intro h
  let : NoMaxOrder Space := OmegaOne.instNoMaxOrder
  obtain ⟨x, hx⟩ := exists_gt limit
  have hc := h.isCompact_inter _ _ (tendsto_fin le_rfl).isCompact_insert_range
    (isSaturated_of_t1 _) (tendsto_fin hx.le).isCompact_insert_range (isSaturated_of_t1 _)
  have he : insert limit (range fin) ∩ insert x (range fin) = range fin := by
    ext y
    constructor
    · rintro ⟨rfl | h, rfl | h'⟩
      · exact (hx.ne rfl).elim
      · exact h'
      · exact h
      · exact h
    exact fun hy ↦ ⟨Or.inr hy, Or.inr hy⟩
  rw [he] at hc
  apply infinite_range_of_injective fin_inj
  apply hc.finite
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  exact ⟨_, (clopen_fin n).2, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self n))⟩

private def parity (i : ℕ) := ⋃₀ range (fun n : ℕ ↦ ({fin (2 * n + i)} : Set Space))

private theorem parity_cozero (i : ℕ) : IsCozero (parity i) :=
  isCozero_sUnion (countable_range _) (forall_mem_range.mpr
    fun _ ↦ clopen_zero (clopen_fin _).compl)

private theorem parity_closure (i : ℕ) : limit ∈ closure (parity i) := by
  have h : Tendsto (fun n : ℕ ↦ 2 * n + i) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ show id n ≤ 2 * n + i by simp; omega) tendsto_id
  exact mem_closure_of_tendsto ((tendsto_fin le_rfl).comp h) (Eventually.of_forall
    fun n ↦ mem_sUnion.mpr ⟨_, mem_range_self n, rfl⟩)

/-- The even and odd finite ordinals give disjoint cozero sets with intersecting closures. -/
theorem not_f_space : ¬ FSpace Space := by
  intro h
  obtain ⟨f, hf⟩ := cozero_repr (parity_cozero 0)
  obtain ⟨g, hg⟩ := cozero_repr (parity_cozero 1)
  have hd : Disjoint (parity 0) (parity 1) := by
    apply disjoint_left.mpr
    intro z h₀ h₁
    obtain ⟨_, ⟨n, rfl⟩, hz⟩ := mem_sUnion.mp h₀
    obtain ⟨_, ⟨m, rfl⟩, hy⟩ := mem_sUnion.mp h₁
    have he := fin_inj ((mem_singleton_iff.mp hz).symm.trans (mem_singleton_iff.mp hy))
    omega
  have hh := h.out f g (by rwa [hf, hg])
  rw [hf, hg] at hh
  exact disjoint_left.mp hh (parity_closure 0) (parity_closure 1)

end TopologyByExample.LowerToronto
