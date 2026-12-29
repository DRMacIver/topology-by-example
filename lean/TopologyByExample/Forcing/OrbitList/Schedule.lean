/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.ListedBook
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Iteration.Listing

/-!
# Scheduling pairs of nice names

A stage has one of four tags. For the last tag a single name for the relation does
not supply all the required information locally. Schedule two names together so that
the second can record which finite sets have a common strict upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitList

open TransitiveModel

/-- Ground data for the scheduled names and the coding of finite sets. -/
structure Lists (M : CTM.{u}) (F U k c : ZFSet.{u}) : Prop where
  /-- The first list belongs to the ground model. -/
  mem : F ∈ M.carrier
  /-- The second list belongs to the ground model. -/
  upper_mem : U ∈ M.carrier
  /-- The list of tags belongs to the ground model. -/
  tag_mem : k ∈ M.carrier
  /-- The numbering of finite sets belongs to the ground model. -/
  code_mem : c ∈ M.carrier
  /-- The first name at each stage. -/
  func : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) F
  /-- The second name at each stage. -/
  upper : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) U
  /-- Tags zero through three request products. Tag four is available for other stages. -/
  tag : ZFSet.IsFunc (aleph2In M.carrier) (zfNat 5) k
  /-- Distinct finite sets have distinct codes. -/
  code : IsInjection (finSubsetsIn M.carrier (aleph1In M.carrier)) (aleph1In M.carrier) c
  /-- Every pair occurs cofinally often for each product tag. -/
  late : ∀ f ∈ fsNicePreorders M.carrier, ∀ u ∈ fsNicePreorders M.carrier, ∀ j ∈ zfNat 4,
    ∀ γ ∈ aleph2In M.carrier, ∃ α ∈ aleph2In M.carrier,
      γ ∈ α ∧ apply F α = f ∧ apply U α = u ∧ apply k α = j

variable {M : CTM.{u}} {F U k c f γ : ZFSet.{u}}

local notation "κ" => aleph2In M.carrier
local notation "N" => fsNicePreorders M.carrier

/-- List the pairs with their tags, then project to the two names. -/
theorem exists_four (hg : GCHIn M.carrier) :
    ∃ F U k c, Lists M F U k c ∧ ZFSet.IsFunc κ (zfNat 4) k := by
  have hw := aleph1In_mem (M := M.carrier)
  have hκ := aleph2In_mem (M := M.carrier)
  have hn := fsNicePreorders_mem (M := M.carrier)
  have hi := hasInjectionIn_fsNicePreorders_aleph2_of_gch hg
  have h4 := trans (omega_mem (M := M.carrier)) (zfNat_mem_omega 4)
  have h4κ : zfNat 4 ⊆ κ := fun _ h ↦ (omega_subset_alephNatIn 2)
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 4) h)
  have hnn := hasInjectionIn_prod_of_bounds hκ isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
    hn hn hi hi
  obtain ⟨D, hd, k, hk, hdf, hkf, hl⟩ := exists_tagged_listing (prod_mem hn hn)
    (ZFSet.pair_mem_prod.mpr ⟨FSBook.empty_nice, FSBook.empty_nice⟩) hnn h4
    (zfNat_mem_iff.mpr (by decide : 0 < 4)) (hasInjectionIn_of_subset h4 h4κ)
  have hex {α} (hα : α ∈ κ) : ∃ f ∈ N, ∃ u ∈ N, apply D α = ZFSet.pair f u :=
    ZFSet.mem_prod.mp (apply_mem_codomain hdf hα)
  obtain ⟨F, hf, hff, hh⟩ := exists_selector_of_definable hκ hn
    (P := fun α f ↦ ∃ u ∈ N, apply D α = ZFSet.pair f u) (by zfdef) fun _ h ↦ hex h
  obtain ⟨U, hu, huf, hh'⟩ := exists_selector_of_definable hκ hn
    (P := fun α u ↦ ∃ f ∈ N, apply D α = ZFSet.pair f u) (by zfdef) fun _ h ↦ by
      obtain ⟨f, hf, u, hu, h⟩ := hex h
      exact ⟨u, hu, f, hf, h⟩
  obtain ⟨c, hc, hc'⟩ := hasInjectionIn_finSubsetsIn hw hw isCardinalIn_aleph1In
    omega_subset_aleph1In (hasInjectionIn_refl hw)
  have h5 : zfNat 4 ⊆ zfNat 5 := subset_insert_self _
  refine ⟨F, U, k, c, ⟨hf, hu, hk, hc, hff, huf, isFunc_mono hkf h5, hc',
    fun f hf u hu j hj γ hγ ↦ ?_⟩, hkf⟩
  obtain ⟨α, hα, hγα, ha, htag⟩ := hl _ (ZFSet.pair_mem_prod.mpr ⟨hf, hu⟩) j hj γ hγ
  obtain ⟨_, -, h₁⟩ := hh α hα
  obtain ⟨_, -, h₂⟩ := hh' α hα
  exact ⟨α, hα, hγα, (ZFSet.pair_inj.mp (h₁.symm.trans ha)).1,
    (ZFSet.pair_inj.mp (h₂.symm.trans ha)).2, htag⟩

theorem exists_lists (hg : GCHIn M.carrier) : ∃ F U k c, Lists M F U k c := by
  obtain ⟨F, U, k, c, h, -⟩ := exists_four hg
  exact ⟨F, U, k, c, h⟩

namespace Lists

variable (h : Lists M F U k c)
include h

private theorem tag_late {n : ℕ} (hn : n < 4) (hγ : γ ∈ κ) :
    ∃ α ∈ κ, γ ∈ α ∧ apply k α = zfNat n := by
  obtain ⟨α, hα, hγα, -, -, h⟩ :=
    h.late _ FSBook.empty_nice _ FSBook.empty_nice _ (zfNat_mem_iff.mpr hn) γ hγ
  exact ⟨α, hα, hγα, h⟩

theorem hechler (hγ : γ ∈ κ) : ∃ α ∈ κ, γ ∈ α ∧ apply k α = zfNat 0 :=
  h.tag_late (by decide) hγ

theorem prikry (hγ : γ ∈ κ) : ∃ α ∈ κ, γ ∈ α ∧ apply k α = zfNat 1 :=
  h.tag_late (by decide) hγ

theorem separate (hf : f ∈ N) (hγ : γ ∈ κ) :
    ∃ α ∈ κ, γ ∈ α ∧ apply F α = f ∧ apply k α = zfNat 2 := by
  obtain ⟨α, hα, hγα, h₁, -, h₂⟩ :=
    h.late _ hf _ FSBook.empty_nice _ (zfNat_mem_iff.mpr (by decide : 2 < 4)) γ hγ
  exact ⟨α, hα, hγα, h₁, h₂⟩

end Lists

end TopologyByExample.Forcing.OrbitList
