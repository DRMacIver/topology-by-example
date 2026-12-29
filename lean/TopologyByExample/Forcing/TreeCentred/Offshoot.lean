/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeCentred.Split
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Choosing an antichain from pairs of offshoots

In a tree order consider pairs `(xᵢ,yᵢ)` of incomparable nodes above a common
predecessor greater than `i`. Even if uncountable chains have appeared in the tree,
one of the two families has an uncountable antichain in an extension admitting
thinning. If uncountably many `xᵢ` form a chain, the corresponding offshoots `yᵢ`
already give an antichain after passing to a sparse set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel

/-- Nodes are distinct and neither is a predecessor of the other. -/
@[expose] def Apart (R x y : ZFSet.{u}) : Prop :=
  x ≠ y ∧ ZFSet.pair x y ∉ R ∧ ZFSet.pair y x ∉ R

theorem Apart.symm {R x y : ZFSet.{u}} (h : Apart R x y) : Apart R y x :=
  ⟨h.1.symm, h.2.2, h.2.1⟩

theorem Apart.above {V : Set ZFSet.{u}} [TransitiveModel V] {R u v x y : ZFSet.{u}}
    (h : Apart R u v) (ht : IsTreeOrder V R) (hx : ZFSet.pair u x ∈ R)
    (hy : ZFSet.pair v y ∈ R) : Apart R x y := by
  have hu := isOrdinal_aleph1In.isTransitive.mem_trans (ht.lt _ _ hx).1 (ht.lt _ _ hx).2
  have hv := isOrdinal_aleph1In.isTransitive.mem_trans (ht.lt _ _ hy).1 (ht.lt _ _ hy).2
  have hn {z} (hu' : ZFSet.pair u z ∈ R) (hv' : ZFSet.pair v z ∈ R) : False := by
    rcases (isOrdinal_aleph1In.mem hu).mem_trichotomous (isOrdinal_aleph1In.mem hv) with e | e | e
    exacts [h.2.1 (ht.pred _ _ _ hu' hv' e), h.1 e, h.2.2 (ht.pred _ _ _ hv' hu' e)]
  exact ⟨fun he ↦ hn (he ▸ hx) hy, fun h ↦ hn (ht.trans _ _ _ hx h) hy,
    fun h ↦ hn hx (ht.trans _ _ _ hy h)⟩

variable {M N : CTM.{u}} {Nice : CTM.{u} → Prop} {R I x y : ZFSet.{u}}

/-- Choose one side of a sequence of pairs, indexed by an unbounded set, on which
the thinning assumption gives an unbounded antichain. -/
theorem IsThinning.offshoots (h : IsThinning M Nice) (hn : Nice N) (hR : R ∈ N.carrier)
    (ht : IsTreeOrder N.carrier R) (hI : I ∈ N.carrier) (hio : I ⊆ aleph1In N.carrier)
    (hu : IsCofinalAleph1In N.carrier I) (hx : x ∈ N.carrier) (hy : y ∈ N.carrier)
    (hxf : ZFSet.IsFunc (aleph1In N.carrier) (aleph1In N.carrier) x)
    (hp : ∀ i ∈ I, apply x i ∈ apply y i ∧ ZFSet.pair (apply x i) (apply y i) ∉ R ∧
      ∃ w, i ∈ w ∧ ZFSet.pair w (apply x i) ∈ R ∧ ZFSet.pair w (apply y i) ∈ R) :
    ∃ N', Nice N' ∧ N.carrier ⊆ N'.carrier ∧ ∃ J ∈ N'.carrier, J ⊆ I ∧
      IsCofinalAleph1In N'.carrier J ∧ ∃ z, (z = x ∨ z = y) ∧
        ∀ i ∈ J, ∀ j ∈ J, i ≠ j → Apart R (apply z i) (apply z j) := by
  have ho := isOrdinal_aleph1In (M := N.carrier)
  have hlim := (isLimitOrdinal_aleph1In (M := N.carrier)).2.2
  obtain ⟨L, hL, hli, hlu, hl⟩ := exists_sparse hI hio hu
    (Bad := fun i j ↦ apply y i ∉ j) (by zfdef) fun i hi ↦ by
      obtain ⟨_, _, _, _, _, hw⟩ := hp _ hi
      have hyv := (ht.lt _ _ hw).2
      refine ⟨_, hlim _ hyv, fun j hj h ↦ ?_⟩
      rcases (ho.mem (hio hj)).mem_trichotomous (ho.mem hyv) with h | e | h'
      exacts [ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert_iff.mpr (.inl e), (h h').elim]
  have hlo := hli.trans hio
  have hyx {i j} (hi : i ∈ L) (hj : j ∈ L) (hij : i ∈ j) : apply y i ∈ apply x j := by
    obtain ⟨-, -, w, hjw, hw, -⟩ := hp j (hli hj)
    have htr := (ho.mem (apply_mem_codomain hxf (hlo hj))).isTransitive
    exact htr.mem_trans (not_not.mp (hl i hi j hj hij)) (htr.mem_trans hjw (ht.lt _ _ hw).1)
  have hxlt {i j} (hi : i ∈ L) (hj : j ∈ L) (hij : i ∈ j) : apply x i ∈ apply x j :=
    (ho.mem (apply_mem_codomain hxf (hlo hj))).isTransitive.mem_trans
      (hp _ (hli hi)).1 (hyx hi hj hij)
  have ne {a b : ZFSet.{u}} (hab : a ∈ b) : a ≠ b := fun e ↦ ZFSet.mem_irrefl b (e ▸ hab)
  have hne {i j} (hi : i ∈ L) (hj : j ∈ L) (hne : i ≠ j) : apply x i ≠ apply x j := by
    rcases (ho.mem (hlo hi)).mem_trichotomous (ho.mem (hlo hj)) with e | e | e
    exacts [ne (hxlt hi hj e), (hne e).elim, (ne (hxlt hj hi e)).symm]
  by_cases hc : ∃ C ∈ N.carrier, C ⊆ aleph1In N.carrier ∧
      (∀ a ∈ C, ∃ i ∈ L, ZFSet.pair i a ∈ x) ∧
      (∀ a ∈ C, ∀ b ∈ C, a ∈ b → ZFSet.pair a b ∈ R) ∧ IsCofinalAleph1In N.carrier C
  · obtain ⟨C, hc, -, he, hch, hcu⟩ := hc
    let J := ZFSet.sep (fun i ↦ apply x i ∈ C) L
    have hJ : J ∈ N.carrier := sep_mem_of_definable (by zfdef) hL
    have hjl : J ⊆ L := ZFSet.sep_subset
    have hpair {i j} (hi : i ∈ J) (hj : j ∈ J) (hij : i ∈ j) :
        Apart R (apply y i) (apply y j) := by
      obtain ⟨hxy, ha, -⟩ := hp i (hli (hjl hi))
      obtain ⟨-, -, w, hjw, h1, h2⟩ := hp j (hli (hjl hj))
      have htr := (ho.mem (ht.lt _ _ h2).2).isTransitive
      have hw := ((ho.mem (ht.lt _ _ h2).2).mem (ht.lt _ _ h2).1).isTransitive.mem_trans
        (not_not.mp (hl i (hjl hi) j (hjl hj) hij)) hjw
      have hlt := htr.mem_trans hw (ht.lt _ _ h2).1
      refine ⟨ne hlt, fun h ↦ ?_, fun h ↦ ZFSet.mem_asymm hlt (ht.lt _ _ h).1⟩
      have hxx := hch _ (ZFSet.mem_sep.mp hi).2 _ (ZFSet.mem_sep.mp hj).2
        (hxlt (hjl hi) (hjl hj) hij)
      exact ha (ht.pred _ _ _ hxx (ht.trans _ _ _ (ht.pred _ _ _ h h2 hw) h1) hxy)
    refine ⟨N, hn, fun _ h ↦ h, _, hJ, hjl.trans hli, fun β hb ↦ ?_, y, .inr rfl,
      fun i hi j hj hne ↦ ?_⟩
    · obtain ⟨k, hk, hβk⟩ := hlu β hb
      obtain ⟨a, ha, hka⟩ := hcu _ (apply_mem_codomain hxf (hlo hk))
      obtain ⟨i, hi, he⟩ := he a ha
      obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hxf) he
      refine ⟨_, ZFSet.mem_sep.mpr ⟨hi, ha⟩, ?_⟩
      rcases (ho.mem (hlo hi)).mem_trichotomous (ho.mem (hlo hk)) with e | rfl | e
      exacts [(ZFSet.mem_asymm hka (hxlt hi hk e)).elim, (ZFSet.mem_irrefl _ hka).elim,
        (ho.mem (hlo hi)).isTransitive.mem_trans hβk e]
    · rcases (ho.mem (hlo (hjl hi))).mem_trichotomous (ho.mem (hlo (hjl hj))) with e | e | e
      exacts [hpair hi hj e, (hne e).elim, (hpair hj hi e).symm]
  · have hxi := isFunction_of_isFunc hxf
    have hxp {i} (hi : i ∈ L) := pair_apply_mem hxi ((dom_eq_of_isFunc hxf).symm ▸ hlo hi)
    obtain ⟨N', hn', hnn', J, hJ, hjl, hju, ha⟩ := h.thin N hn R hR ht x hx hxf.1 L hL hlo hlu
      (fun i _ ↦ (Set.finite_singleton (apply x i)).subset fun _ ha ↦
        (apply_eq_of_mem hxi ha).symm) fun C hm hs hr hch hu ↦ hc ⟨C, hm, hs, hr, hch, hu⟩
    have hxy {i j} (hi : i ∈ J) (hj : j ∈ J) (hne' : i ≠ j) :
        ZFSet.pair i (apply x j) ∉ x :=
      fun e ↦ hne (hjl hi) (hjl hj) hne' (apply_eq_of_mem hxi e)
    have hno {i j} (hi : i ∈ J) (hj : j ∈ J) (h : i ≠ j) :=
      ha _ hi _ hj _ _ (hxp (hjl hi)) (hxp (hjl hj)) (hxy hj hi h.symm) (hxy hi hj h)
    exact ⟨N', hn', hnn', _, hJ, hjl.trans hli, hju, x, .inl rfl, fun i hi j hj he ↦
      ⟨hne (hjl hi) (hjl hj) he, hno hi hj he, hno hj hi he.symm⟩⟩

assert_standard_axioms IsThinning.offshoots

end TopologyByExample.Forcing.PnRows
