/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Compare.Indices

/-!
# The same cells in corresponding extensions

On the common countable ordinals and sets of natural numbers the
relations of the two sides agree. Coherence of ranks transfers with
the corresponding task families, while the set of ordinals restricting
the cells can be arbitrary. Thus it is usable on one side exactly when
it is usable on the other.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells.Align

open FarRelationRows FarRelationRows.Joint TransitiveModel TreePoset PPointLimit
open NoNewReals PointProduct.Single
open PartitionTight hiding reals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
variable {C θ K t t' A R R' k k' I I' y W : ZFSet.{u}}
variable (B : Align P C θ K G H R k I R' k' I')

include B

theorem params : Params (M.extend P B.source).carrier θ (genericSubmodel P K G) R k I := by
  have h0 := B.mem_left (B.nat ZFSet.omega_zero)
  have he : ({∅} : ZFSet.{u}) ∈ genericSubmodel P K G := B.left.finite_mem h0
    ((Set.finite_singleton ∅).subset fun _ h ↦ ZFSet.mem_singleton.mp h)
      fun _ h ↦ ZFSet.mem_singleton.mp h ▸ h0
  exact ⟨⟨B.left, he, B.mem_left B.list, B.mem_left B.seq, B.mem_left B.reals⟩, B.mem_left B.rel⟩

private theorem inside (hy : Link P K G H y y) (hW : Link P K G H W W)
    (hw : W ∈ realsIn (M.extend P B.source).carrier)
    (hi : Inside (M.extend P B.source).carrier R k y W) :
    Inside (M.extend P B.target).carrier R' k' y W := by
  have hn : ∃ x, x ∈ ({∅} : ZFSet.{u}) := ⟨∅, ZFSet.mem_singleton.mpr rfl⟩
  have h : BDef ({∅} : ZFSet.{u}) (fun ρ ↦ InsideB (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) := by
    unfold InsideB
    bdef hn
  exact (Setting.inside_iff ((B.mem_iff hW B.reals).mp hw)).mpr
    ((B.bounded h (.cons B.reals (.cons B.omega (.cons B.rel (.cons B.list
      (.cons hy (.cons hW .nil))))))).mp ((Setting.inside_iff hw).mp hi))

theorem cell (ht : Link P K G H t t')
    (hl : t ∈ labels (M.extend P B.source).carrier (genericSubmodel P K G))
    (hc : Cell (M.extend P B.source).carrier R k I (genericSubmodel P K G) A t y) :
    Cell (M.extend P B.target).carrier R' k' I' (genericSubmodel P K H) A t' y := by
  obtain ⟨hy, e, he, X, hX, r, hr, γ, hγ, α, hα, W, hW, hc, hd, hco, hsr, hse,
    hm, hw, hat, hi, hs⟩ := hc
  obtain ⟨e', he'⟩ := B.image he
  obtain ⟨X', hX'⟩ := B.image hX
  obtain ⟨W', hw'⟩ := B.image hw
  have hW' := (B.mem_iff hw' B.reals).mp hW
  obtain rfl := B.real hw' (sub_omega hW) (sub_omega hW')
  obtain ⟨-, ht₁, ht₂⟩ := B.carry_index ht hl
  obtain ⟨hc', hd'⟩ := B.carry_tasks he' hc hd
  have hfix {ζ} (hζ : ζ ∈ γ) :=
    B.fixed ((isOrdinal_aleph1In.mem B.left.height_mem).isTransitive _ hγ hζ)
  have hy' := B.fixed hy
  refine ⟨B.height ▸ hy, e', B.mem_right he', X', B.mem_right hX', r, hr,
    γ, B.height ▸ hγ, α, hα, W, hW', hc', hd', B.coherent he' hX' hco,
    ht₁ ▸ hsr, (B.transfer (PureDelta0.subset 0 1) (.cons ht₂ (.cons he' .nil))).mp hse,
    (B.mem_iff (B.pair (B.nat hr) (B.fixed hγ)) hX').mp hm, B.mem_right hw',
    fun ζ hζ ↦ (B.mem_iff (B.pair hy' (hfix hζ)) B.seq).mp (hat ζ hζ),
    B.inside hy' hw' hW hi, fun ξ hξ hξa hξW ↦ ?_⟩
  rw [← B.height] at hξ
  exact hs ξ hξ ((B.mem_iff (B.pair (B.fixed hξ) (hfix hα)) B.seq).mpr hξa)
    ((B.mem_iff (B.pair (B.fixed hξ) hw') B.list).mpr hξW)

theorem usable
    (hA : Usable (M.extend P B.source).carrier R k I (genericSubmodel P K G) A) :
    Usable (M.extend P B.target).carrier R' k' I' (genericSubmodel P K H) A := by
  intro t' ht'
  obtain ⟨t, ht⟩ := B.preimage (B.symm.params.mem_model ht')
  have hl := (B.symm.carry_index ht.symm ht').1
  obtain ⟨y, hy, hc⟩ := hA t hl
  exact ⟨y, B.height ▸ hy, B.cell ht hl hc⟩

end TopologyByExample.Forcing.CompactPoints.Cells.Align
