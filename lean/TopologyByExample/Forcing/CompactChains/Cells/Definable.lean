/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Cells.Basic

/-!
# Definability of the cells

These predicates allow internal choice of one point from each cell.
A constant task also shows that a sufficiently late cell lies in
any prescribed level of the countable model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open FarRelationRows FarRelationRows.Joint TransitiveModel TreePoset PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I θ K A β : ZFSet.{u}}

theorem definable_cell (S : PointSetting V R k I) (hK : K ∈ V) :
    Definable3 V (Cell V R k I K) := by
  have h1 := aleph1In_mem (M := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hδ := inter_mem hK h1
  have hsub {a b : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ha : DefTerm V a) (hb : DefTerm V b) :
      DefinablePred V fun ρ ↦ a ρ ⊆ b ρ := by
    have h : Definable2 V fun a b : ZFSet.{u} ↦ ∀ x ∈ a, x ∈ b := by zfdef
    exact (h.app ha hb).of_iff fun _ _ ↦ Iff.rfl
  have hcoh : Definable3 V (Coherent V) := by unfold Coherent; zfdef
  unfold Cell At In
  refine .and (.mem' (.var 2) (.const hδ)) (.bex' (.const hK) (.bex' (.const hK)
    (.bex' (.const hω) (.bex' (.const hδ) (.bex' (.var 0) (.bex' (.const realsIn_mem)
      (.and ?_ (.and ?_ (.and ?_ (.and ?_ (.and ?_ (.and ?_ (.and ?_ (.and ?_ (.and ?_
        ?_)))))))))))))))
  · exact definable1_isCountableIn.app (.var 5)
  · exact .ball' (.var 5) ((definable_isTask (singleton_mem (empty_mem _))).app (.var 0))
  · exact hcoh.app (.var 5) (.const (empty_mem _)) (.var 4)
  · exact hsub (defTerm_fst (.var 7)) (.var 3)
  · exact hsub (defTerm_fst (defTerm_snd (.var 7))) (.var 5)
  · exact .mem' (.pair (.var 3) (.var 2)) (.var 4)
  · exact .mem' (.var 0) (.const hK)
  · exact .ball' (.var 2) (.mem' (.pair (.var 9) (.var 0)) (.const S.seq_mem))
  · exact S.definable_inside.app (.var 8) (.var 0)
  · exact .ball' (.const hδ) (.imp (.mem' (.pair (.var 0) (.var 2)) (.const S.seq_mem))
      (.imp (.mem' (.pair (.var 0) (.var 1)) (.const S.filt_mem)) (.mem' (.var 0) (.var 7))))

theorem definable_usable (S : PointSetting V R k I) (hK : K ∈ V) :
    Definable1 V (Usable V R k I K) :=
  .ball' (.const (labels_mem hK)) (.bex' (.const (inter_mem hK aleph1In_mem))
    ((definable_cell S hK).app (.var 2) (.var 1) (.var 0)))

theorem Params.exists_label (h : Params V θ K R k I) (hβ : β ∈ Model.height V K) :
    ∃ t ∈ labels V K, ∀ A y, Cell V R k I K A t y → At I y β := by
  obtain ⟨hβK, hβ1⟩ := ZFSet.mem_inter.mp hβ
  let d := ZFSet.prod {∅} (ZFSet.prod (aleph1In V) {β})
  have hdK : d ∈ K :=
    Model.prod_mem h.toModel h.rels (Model.prod_mem h.toModel (h.aleph1 h.rel) (h.singleton hβK))
  have hd : IsTask V {∅} d := fun a ha γ hγ ↦ ⟨β, hβ1, ZFSet.pair_mem_prod.mpr ⟨ha,
    ZFSet.pair_mem_prod.mpr ⟨hγ, ZFSet.mem_singleton.mpr rfl⟩⟩⟩
  refine ⟨ZFSet.pair (insert ∅ ∅) (ZFSet.pair {d} ∅), mem_indices.mpr
    ⟨isLimitOrdinal_omega.2.2 _ ZFSet.omega_zero, h.singleton hdK, h.zero,
      isCountableIn_singleton (h.trans hdK), fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hd,
      ZFSet.mem_singleton.mpr rfl⟩, fun A y hy ↦ ?_⟩
  obtain ⟨-, e, -, X, -, r, hr, γ, hγ, α, hα, W, -, -, -, hc, h2, h3, h4, -, hat, -⟩ := hy
  simp only [fst_pair, snd_pair] at h2 h3
  obtain ⟨γ', -, -, -, h5⟩ := hc r hr γ (ZFSet.mem_inter.mp hγ).2 h4 ∅
    (h2 (ZFSet.mem_insert _ _)) α hα
  obtain ⟨β', hβ', h6⟩ := h5 d (h3 (ZFSet.mem_singleton.mpr rfl))
  obtain rfl := ZFSet.mem_singleton.mp
    (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp h6).2).2
  exact hat _ hβ'

end TopologyByExample.Forcing.CompactPoints.Cells
