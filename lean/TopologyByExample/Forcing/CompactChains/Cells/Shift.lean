/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Cells.Basic

/-!
# Restricting a cell by a neighbourhood

A point of a cell inside an open set furnishes a point of the
restricted cell. The open set need not belong to the countable
model. We find a smaller one in the model using the countable
family of good subsets at the given point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open FarRelationRows FarRelationRows.Joint TransitiveModel TreePoset PPointLimit
open PartitionTight hiding reals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I θ K A t y : ZFSet.{u}}
variable {γ α W G : ZFSet.{u}}

private theorem exists_shift (S : PointSetting V R k I) (hF : NoFree V R)
    (h : Params V θ K R k I) (hγ : γ ∈ Model.height V K) (hα : α ∈ γ)
    (hy : y ∈ Model.height V K) (hyI : ∀ ζ ∈ γ, At I y ζ)
    (hW : W ∈ realsIn V) (hWK : W ∈ K) (hyW : Inside V R k y W)
    (hG : G ∈ realsIn V) (hyG : Inside V R k y G) :
    ∃ y' ∈ Model.height V K, ∃ α' ∈ γ, ∃ O ∈ realsIn V, O ∈ K ∧ O ⊆ W ∧ α ⊆ α' ∧
      (∀ ζ ∈ γ, At I y' ζ) ∧ Inside V R k y' O ∧ Below V k I O α' G := by
  obtain ⟨hγK, hγ⟩ := ZFSet.mem_inter.mp hγ
  obtain ⟨hyK, hy⟩ := ZFSet.mem_inter.mp hy
  have h0 : ∅ ∈ γ := zero_mem_of_mem hγ hα
  have h1 := h.aleph1 h.rel
  have hω := h.omega_mem h.rel
  have hP := h.real
  have hR := h.rel
  have hk := h.list
  have hI := h.seq
  have hn : ∃ x, x ∈ K := ⟨y, hyK⟩
  let Has (O y' : ZFSet.{u}) := InsideB (realsIn V) ZFSet.omega R k y' O ∧
    ∀ ζ ∈ γ, At I y' ζ
  let Works (j : ZFSet.{u}) :=
    (∀ O ∈ realsIn V, ∀ O' ∈ realsIn V, ∀ n ∈ ZFSet.omega.{u},
      ZFSet.pair O n ∈ j → ZFSet.pair O' n ∈ j → O = O') ∧
    (∀ O ∈ realsIn V, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair O n ∈ j →
      (∀ m ∈ O, m ∈ W) ∧ ∃ y' ∈ aleph1In V, Has O y') ∧
    ∀ X ∈ realsIn V, InsideB (realsIn V) ZFSet.omega R k y X →
      ∃ O ∈ realsIn V, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair O n ∈ j ∧
        ∃ β ∈ γ, Below V k I O β X
  obtain ⟨C, -, hCs, ⟨j, hj, hjf, hji⟩, hg, hcov⟩ :=
    S.exists_family hF hγ h0 hy hyI hW hyW
  have hjC {O n} (hm : ZFSet.pair O n ∈ j) := (ZFSet.pair_mem_prod.mp (hjf.1 hm)).1
  have hs : j ⊆ ZFSet.prod (realsIn V) ZFSet.omega := by
    intro z hz
    obtain ⟨O, hO, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hjf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hCs hO, hn⟩
  obtain ⟨g, hgK, hgu, hgood, hcov⟩ := exists_mem_model h.toModel
    (Model.prod_mem h.toModel hP hω) (R := Works)
    (by unfold Works Has Below InsideB In At; bdef hn) hj hs
    ⟨fun O _ O' _ n hn h h' ↦ hji O (hjC h) O' (hjC h') n hn h h',
      fun O hO _ _ h ↦ by
        obtain ⟨hg, hs⟩ := hg O (hjC h)
        obtain ⟨y', hy', hi, hat⟩ := S.exists_point hγ h0 hO hg
        exact ⟨fun _ h ↦ hs h, y', hy', (Setting.inside_iff hO).mp hi, hat⟩,
      fun X hX h ↦ by
        obtain ⟨O, hO, hb⟩ := hcov X hX ((Setting.inside_iff hX).mpr h)
        obtain ⟨n, hn, -⟩ := hjf.2 O hO
        exact ⟨O, hCs hO, n, (ZFSet.pair_mem_prod.mp (hjf.1 hn)).2, hn, hb⟩⟩
  obtain ⟨O, hO, n, hw, hg, β, hβ, hb⟩ := hcov G hG ((Setting.inside_iff hG).mp hyG)
  have hnK := h.countable_subset hω isCountableIn_omega hw
  obtain ⟨O', hOK, ho⟩ := h.pick (sep_mem_model h.toModel hP
    (R := fun O ↦ ZFSet.pair O n ∈ g) (by bdef hn)) ⟨O, ZFSet.mem_sep.mpr ⟨hO, hg⟩⟩
  obtain ⟨hO', hg'⟩ := ZFSet.mem_sep.mp ho
  obtain rfl := hgu O hO O' hO' n hw hg hg'
  obtain ⟨hs, y', hy', hgood⟩ := hgood O hO n hw hg
  obtain ⟨z, hzK, hz⟩ := h.pick (sep_mem_model h.toModel h1 (R := Has O)
    (by unfold Has InsideB At; bdef hn)) ⟨y', ZFSet.mem_sep.mpr ⟨hy', hgood⟩⟩
  obtain ⟨hz, hi, hat⟩ := ZFSet.mem_sep.mp hz
  have hu := union_mem_of_isOrdinal (isOrdinal_aleph1In.mem hγ) hα hβ
  refine ⟨z, ZFSet.mem_inter.mpr ⟨hzK, hz⟩, _, hu, O, hO, hOK, fun _ h ↦ hs _ h,
    fun _ h ↦ ZFSet.mem_union.mpr (.inl h), hat, (Setting.inside_iff hO).mpr hi,
    fun ξ hξ hξu ↦ hb ξ hξ (S.at_le (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
      (isOrdinal_aleph1In.isTransitive _ hγ hβ) hξu)⟩

/-- Restrict an ordinal set to the points containing a given set. -/
def restrict (k A G : ZFSet.{u}) := ZFSet.sep (fun ξ ↦ In k ξ G) A

theorem restrict_mem (hk : k ∈ V) (hA : A ∈ V) (hG : G ∈ realsIn V) :
    restrict k A G ∈ V := by
  have := trans realsIn_mem hG
  exact sep_mem_of_definable (by unfold In; zfdef) hA

theorem Cell.exists_restrict (S : PointSetting V R k I) (hF : NoFree V R)
    (h : Params V θ K R k I) (hc : Cell V R k I K A t y)
    (hG : G ∈ realsIn V) (hyG : Inside V R k y G) :
    ∃ z ∈ Model.height V K, Cell V R k I K (restrict k A G) t z := by
  obtain ⟨hy, e, he, X, hX, r, hr, γ, hγ, α, hα, W, hW,
    h₁, h₂, h₃, h₄, h₅, h₆, hWK, hat, hi, hsub⟩ := hc
  obtain ⟨z, hz, β, hβ, O, hO, ho, hs, hab, hat', hi', hb⟩ :=
    exists_shift S hF h hγ hα hy hat hW hWK hi hG hyG
  refine ⟨z, hz, hz, e, he, X, hX, r, hr, γ, hγ, β, hβ, O, hO,
    h₁, h₂, h₃, h₄, h₅, h₆, ho, hat', hi', fun ξ hξ ha hin ↦ ZFSet.mem_sep.mpr
      ⟨hsub ξ hξ (S.at_le hab ?_ ha) (S.up hin hW hs),
        hb ξ (ZFSet.mem_inter.mp hξ).2 ha hin⟩⟩
  exact isOrdinal_aleph1In.isTransitive _ (ZFSet.mem_inter.mp hγ).2 hα

end TopologyByExample.Forcing.CompactPoints.Cells
