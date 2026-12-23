/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.SouslinPreserve
public import TopologyByExample.Forcing.TreeIteration.SouslinStep

/-!
# Meeting countably many requirements at one node of a Souslin tree

A Souslin tree is ω-distributive: countably many upward closed dense properties hold at
a common node above any given one. So a node can be chosen which settles whether each of
countably many upward closed properties holds above it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S I x₀ : ZFSet.{u}}

/-- Countably many countable ordinals with definable properties can be chosen below one
countable ordinal. -/
theorem exists_countable_bound (hI : I ∈ N) (hc : IsCountableIn N I)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (h : ∀ i ∈ I, ∃ γ ∈ aleph1In N, R i γ) :
    ∃ α ∈ aleph1In N, ∀ i ∈ I, ∃ γ ∈ α, R i γ := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨f, hf, hfun, hfs⟩ := Singular.select_rel hI aleph1In_mem hR h
  have hi := isFunction_of_isFunc hfun
  have hs : ran f ⊆ aleph1In N := fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hfun.1 hx)).2
  obtain ⟨α, hα, hb⟩ := exists_bound_lt_of_regular aleph1In_mem
    (isRegularCardinalIn_cardSuccIn hw (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)).1
    omega_mem_aleph1In (ran_mem hf) hs ⟨_, omega_mem_aleph1In,
      countable_ran_of_isFunction hf hi ((dom_eq_of_isFunc hfun).symm ▸ hc)⟩
  refine ⟨α, hα, fun i hiI ↦ ?_⟩
  have hp := pair_apply_mem hi ((dom_eq_of_isFunc hfun).symm ▸ hiI)
  exact ⟨_, hb _ (mem_ran.mpr ⟨_, hp⟩), hfs _ _ hp⟩

theorem IsBinarySouslinTreeIn.isOrdinal_dom (hT : IsBinarySouslinTreeIn N S) {x : ZFSet.{u}}
    (hx : x ∈ S) : dom x ∈ aleph1In N := by
  obtain ⟨α, hα, hf⟩ := hT.1 x hx
  exact (dom_eq_of_isFunc hf).symm ▸ hα

/-- A dense upward closed set of nodes of a Souslin tree contains all nodes above some
countable level. -/
theorem IsBinarySouslinTreeIn.exists_level (hS : S ∈ N) (hT : IsBinarySouslinTreeIn N S)
    {P : ZFSet.{u} → Prop} (hP : Definable1 N P)
    (hm : ∀ y ∈ S, ∀ z ∈ S, y ⊆ z → P y → P z) (hd : ∀ x ∈ S, ∃ y ∈ S, x ⊆ y ∧ P y) :
    ∃ γ ∈ aleph1In N, ∀ x ∈ S, γ ⊆ dom x → P x := by
  have hW := sep_mem_of_definable hP hS
  obtain ⟨A, hA, hAW, hanti, hmax⟩ := exists_maxAntichain_in_dense hS hT hW ZFSet.sep_subset
    fun x hx ↦ let ⟨y, hy, hxy, h⟩ := hd x hx
      ⟨y, ZFSet.mem_sep.mpr ⟨hy, h⟩, hxy⟩
  have hAS : A ⊆ S := fun a h ↦ ZFSet.sep_subset (hAW h)
  obtain ⟨γ, hγ, hb⟩ := exists_countable_bound hA (hT.2.2.2.2.2 A hA hAS hanti)
    (R := fun a α ↦ dom a = α)
    ((pureDelta0_dom_eq 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    fun a ha ↦ ⟨_, hT.isOrdinal_dom (hAS ha), rfl⟩
  refine ⟨γ, hγ, fun x hx hγx ↦ ?_⟩
  obtain ⟨a, ha, h⟩ := hmax x hx
  obtain ⟨-, hPa⟩ := ZFSet.mem_sep.mp (hAW ha)
  rcases h with h | h
  · exact hm a (hAS ha) x hx h hPa
  obtain ⟨_, hd, rfl⟩ := hb a ha
  obtain ⟨b, hb⟩ := mem_dom.mp (hγx hd)
  exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨b, h hb⟩)).elim

/-- Countably many dense upward closed requirements hold at a common node. -/
theorem IsBinarySouslinTreeIn.exists_common (hS : S ∈ N) (hT : IsBinarySouslinTreeIn N S)
    (hI : I ∈ N) (hc : IsCountableIn N I) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hP : Definable2 N P) (hm : ∀ i ∈ I, ∀ y ∈ S, ∀ z ∈ S, y ⊆ z → P i y → P i z)
    (hd : ∀ i ∈ I, ∀ x ∈ S, ∃ y ∈ S, x ⊆ y ∧ P i y) (hx : x₀ ∈ S) :
    ∃ x ∈ S, x₀ ⊆ x ∧ ∀ i ∈ I, P i x := by
  have hR : Definable2 N (fun i γ ↦ ∀ x ∈ S, γ ⊆ dom x → P i x) :=
    (DefinablePred.ball_const trans hS
      ((PureDelta0.ball 2 (PureDelta0.mem_dom 0 1)).toDefinablePred.imp
        (hP.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨α, hα, hb⟩ := exists_countable_bound hI hc hR fun i hi ↦
    hT.exists_level hS ((hP.spec (trans hI hi)).of_iff fun _ _ ↦ Iff.rfl)
      (hm i hi) (hd i hi)
  have hd₀ := hT.isOrdinal_dom hx
  have ho := isOrdinal_aleph1In (M := N)
  obtain ⟨x, hxS, hdx, h0⟩ := hT.2.2.2.2.1 x₀ hx (α ∪ dom x₀)
    (union_mem_of_isOrdinal ho hα hd₀) (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
  refine ⟨x, hxS, h0, fun i hi ↦ ?_⟩
  obtain ⟨γ, hγ, h⟩ := hb i hi
  exact h x hxS fun η hη ↦ hdx.symm ▸ ZFSet.mem_union.mpr
    (.inl ((ho.mem hα).isTransitive _ hγ hη))

/-- Above any node there is one which settles, for each of countably many upward closed
properties, whether the property holds anywhere above it. -/
theorem IsBinarySouslinTreeIn.exists_settling (hS : S ∈ N) (hT : IsBinarySouslinTreeIn N S)
    (hI : I ∈ N) (hc : IsCountableIn N I) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hP : Definable2 N P) (hm : ∀ i ∈ I, ∀ y ∈ S, ∀ z ∈ S, y ⊆ z → P i y → P i z)
    (hx : x₀ ∈ S) :
    ∃ x ∈ S, x₀ ⊆ x ∧ ∀ i ∈ I, P i x ∨ ∀ y ∈ S, x ⊆ y → ¬ P i y := by
  refine hT.exists_common hS hI hc (P := fun i x ↦ P i x ∨ ∀ y ∈ S, x ⊆ y → ¬ P i y) ?_ ?_ ?_ hx
  · exact (hP.or (DefinablePred.ball_const trans hS
      ((PureDelta0.subset 2 0).toDefinablePred.imp
        (hP.reindex (fun | 0 => 1 | _ => 0)).not))).of_iff fun _ _ ↦ Iff.rfl
  · rintro i hi y hy z hz hyz (h | h)
    · exact .inl (hm i hi y hy z hz hyz h)
    · exact .inr fun w hw hzw ↦ h w hw fun _ hx ↦ hzw (hyz hx)
  · intro i _ x hx
    by_cases h : ∃ y ∈ S, x ⊆ y ∧ P i y
    · obtain ⟨y, hy, hxy, h⟩ := h
      exact ⟨y, hy, hxy, .inl h⟩
    push Not at h
    exact ⟨x, hx, fun _ h ↦ h, .inr h⟩

/-- To decide dense sets of pairs it suffices to find a predense row. The fusion order then
narrows a maximal antichain in the row to a countable one. -/
theorem TreeIteration.SouslinDecides.of_predense [TreeIteration.{u}]
    (htr : ∀ {N : Set ZFSet.{u}} [TransitiveModel N] {n : ℕ} {R S T : ZFSet.{u}},
      TreeIteration.leAt N (zfNat n) R S → TreeIteration.leAt N (zfNat n) S T →
        TreeIteration.leAt N (zfNat n) R T)
    (h : ∀ {N : Set ZFSet.{u}} [TransitiveModel N] {S p D x₀ : ZFSet.{u}} (n : ℕ),
      S ∈ N → IsBinarySouslinTreeIn N S → p ∈ (TreeIteration.poset N).P → D ∈ N →
      (∀ r, (TreeIteration.poset N).Le r p → ∀ x ∈ S,
        ∃ r' y, (TreeIteration.poset N).Le r' r ∧ y ∈ S ∧ x ⊆ y ∧ ZFSet.pair r' y ∈ D) →
      (∀ r y z, ZFSet.pair r y ∈ D → y ⊆ z → z ∈ S → ZFSet.pair r z ∈ D) → x₀ ∈ S →
      ∃ x ∈ S, x₀ ⊆ x ∧ ∃ q, TreeIteration.leAt N (zfNat n) q p ∧
        IsPredenseBelow (TreeIteration.poset N)
          (TreeIterLocal.row (TreeIteration.poset N).P D x) q) :
    TreeIteration.SouslinDecides.{u} where
  decide {N} _ {S p D x₀} n hS hT hp hD hd hm hx := by
    obtain ⟨x, hx, hx0, q, hq, hpr⟩ := h n hS hT hp hD hd hm hx
    let P := TreeIteration.poset N
    let B := TreeIterLocal.row P.P D x
    have hB : B ∈ N := TreeIterLocal.row_mem P.P_mem hD (trans hS hx)
    let L := ZFSet.sep (fun c ↦ ∃ b ∈ B, P.Le c b) P.P
    have hL : L ∈ N := sep_mem_of_definable
      ((Delta0Pred.bex_const trans hB (P.delta0_le 1 0)).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
      P.P_mem
    obtain ⟨A, hA, hAL, hmax⟩ := exists_max_antichain_in_subset P hL ZFSet.sep_subset
    obtain ⟨hAN, ha⟩ := (mem_antichainsIn P).mp hA
    have hprA : IsPredenseBelow P A q := fun r hr ↦ by
      obtain ⟨b, hb, w, hw, hwr, hwb⟩ := hpr r hr
      obtain ⟨a, ha, v, hv, hvw, hva⟩ := hmax w (ZFSet.mem_sep.mpr ⟨hw, b, hb, hwb⟩)
      exact ⟨a, ha, v, hv, hvw.trans hwr, hva⟩
    obtain ⟨q', hq', C, hC, hc, f, hf⟩ := TreeIteration.narrow (TreeIteration.le hq).mem_left n
      hAN ha hprA (fun _ : Unit ↦ A) (fun _ ↦ hAN) (fun _ _ h ↦ h) (fun _ h ↦ ⟨(), h⟩)
    have hCA := inter_mem hC hAN
    obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel hCA hB (P.delta0_le 0 1).toDefinable
      fun c h ↦ (ZFSet.mem_sep.mp (hAL (ZFSet.mem_inter.mp h).2)).2
    refine ⟨x, hx, hx0, q', htr hq' hq, ran g, ran_mem hg,
      countable_ran_of_isFunction hg (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸
        isCountableIn_of_subset hCA hC (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hc),
      fun c h ↦ ?_, fun r hr ↦ ?_⟩
    · obtain ⟨a, h⟩ := mem_ran.mp h
      exact (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hgf.1 h)).2).2
    obtain ⟨a, haA, w, hw, hwr, hwa⟩ := hprA r (hr.trans (TreeIteration.le hq'))
    have haC := ZFSet.mem_inter.mpr ⟨(hf a haA ⟨w, hw, hwr.trans hr, hwa⟩).1, haA⟩
    have hga := pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ haC)
    exact ⟨_, mem_ran.mpr ⟨a, hga⟩, w, hw, hwr, hwa.trans (hgs a _ hga)⟩

end TopologyByExample.Forcing
