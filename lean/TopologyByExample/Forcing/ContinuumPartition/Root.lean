/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Rows

/-!
# The common part of the rows

Intersecting the rows gives a condition whose domain contains precisely the
coordinates shared by any two distinct rows. If every matrix entry extends
an initial condition then so does the intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ U e f E A r p : ZFSet.{u}} {hk : κ ∈ M}
  {i j x : ZFSet.{u}}

/-- A choice of the common root of the row intersections. -/
structure Root (hk : κ ∈ M) (U e f E A r : ZFSet.{u}) extends Rows hk U e f E A where
  root_cond : r ∈ (poset hk).P
  root_sub : ∀ ⦃i⦄, i ∈ U → r ⊆ apply A i
  root_dom : ∀ ⦃x⦄, (∀ i ∈ U, x ∈ dom (apply A i)) → x ∈ dom r

theorem Rows.exists_root (h : Rows hk U e f E A) : ∃ r, Root hk U e f E A r := by
  obtain ⟨i, hi⟩ := h.inhabited
  have hu := h.indices
  have ha := h.mem
  have hp := h.row_cond hi
  let r := ZFSet.sep (fun z ↦ ∀ j ∈ U, z ∈ apply A j) (apply A i)
  have hr : r ∈ M := sep_mem_of_definable (by zfdef) (cond_mem hp)
  refine ⟨r, h, cond_of_subset hp hr sep_subset, fun j hj _ hz ↦ (mem_sep.mp hz).2 j hj,
    fun x hx ↦ ?_⟩
  refine mem_dom.mpr ⟨_, mem_sep.mpr ⟨pair_apply_mem (CohenPseudoProduct.func hp) (hx i hi),
    fun j hj ↦ ?_⟩⟩
  rw [h.agree hi hj x (hx i hi) (hx j hj)]
  exact pair_apply_mem (CohenPseudoProduct.func (h.row_cond hj)) (hx j hj)

namespace Root

theorem common_dom (h : Root hk U e f E A r) (hi : i ∈ U) (hj : j ∈ U) (hne : i ≠ j)
    (hx : x ∈ dom (apply A i)) (hy : x ∈ dom (apply A j)) : x ∈ dom r := by
  refine h.root_dom fun l hl ↦ ?_
  rcases h.trichotomy hi hj with hij | he | hji
  · exact h.common ⟨hi, hj, hij⟩ hl hx hy
  · exact (hne he).elim
  exact h.common ⟨hj, hi, hji⟩ hl hy hx

theorem le (h : Root hk U e f E A r)
    (he : ∀ i ∈ U, ∀ j ∈ U, i ∈ j → (poset hk).Le (entry f i j) p) :
    (poset hk).Le r p := by
  have hd : dom p ⊆ dom r := by
    refine fun x hx ↦ h.root_dom fun i hi ↦ ?_
    obtain ⟨j, g⟩ := h.later hi
    obtain ⟨k, t⟩ := h.triple g
    exact h.dom_of_two t (((le_poset hk).mp (he i hi j g.second g.lt)).2.2.1 hx)
      (((le_poset hk).mp (he i hi k t.third (h.outer t).lt)).2.2.1 hx)
  obtain ⟨i, hi⟩ := h.inhabited
  obtain ⟨j, g⟩ := h.later hi
  obtain ⟨hq, hp, -, hx, B, hb, hB⟩ := (le_poset hk).mp (he i hi j g.second g.lt)
  have hs : r ⊆ entry f i j := fun _ hz ↦ h.sub g (h.root_sub hi hz)
  have heq {x} (hm : x ∈ dom p) : apply (entry f i j) x = apply r x :=
    value_eq hq hs (CohenPseudoProduct.func h.root_cond) (hd hm)
  exact (le_poset hk).mpr ⟨h.root_cond, hp, hd, fun x hm ↦ (heq hm) ▸ hx x hm, B, hb,
    fun x hm hn ↦ (heq hm).symm.trans (hB x hm hn)⟩

end Root

end TopologyByExample.Forcing.CohenPseudoProduct
