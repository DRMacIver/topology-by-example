/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Antichain
public import TopologyByExample.Forcing.HechlerSouslin.Colour
public import TopologyByExample.Forcing.MartinAxiom.Statement
import TopologyByExample.Forcing.Combinatorics.UncountableFamilies
import TopologyByExample.Forcing.SouslinExtension.Cardinals

/-!
# Martin's axiom for posets with countable traces, and Souslin trees

Let `S` be a coherent Souslin tree. Suppose Martin's axiom at `ℵ₁` holds for the posets with
countable traces whose product with `S` is ccc. A Souslin tree in the extension by `S` gives a
specialising poset of this kind. A generic colouring divides an uncountable set into countably many
sets of incomparable elements, and one of them is uncountable, which is impossible. So there is no
Souslin tree in the extension by `S`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.HechlerSouslin

open TransitiveModel CoherentTree

/-- Martin's axiom at `ℵ₁` for the posets of size at most `ℵ₁` with countable traces whose product
with `T` is ccc. -/
@[expose] def MartinAxiomTraces (N : Set ZFSet.{u}) [TransitiveModel N] (T : ForcingPoset N) :
    Prop :=
  ∀ Q : ForcingPoset N, HasCCC N (prodPoset Q T) → HasCountableTraces N Q →
    HasInjectionIn N Q.P (aleph1In N) → ∀ 𝒟 ∈ N, HasInjectionIn N 𝒟 (aleph1In N) →
      (∀ D ∈ 𝒟, Q.IsDense D) → ∃ H ∈ N, H ⊆ Q.P ∧ Q.one ∈ H ∧
        (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
        ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D

/-- The family of the sets of conditions which colour a given element. -/
theorem exists_family {N : Set ZFSet.{u}} [TransitiveModel N] {X D : ZFSet.{u}}
    (hX : X ∈ N) (hD : D ∈ N) (hXi : HasInjectionIn N X (aleph1In N)) :
    ∃ F ∈ N, HasInjectionIn N F (aleph1In N) ∧ (∀ x ∈ X, coloured N X D x ∈ F) ∧
      ∀ A ∈ F, ∃ x ∈ X, A = coloured N X D x := by
  let Q := colourPoset N X D hX hD
  let R (x A : ZFSet.{u}) := (∀ p ∈ A, p ∈ Q.P ∧ ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ p) ∧
    ∀ p ∈ Q.P, (∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ p) → p ∈ A
  have hin (x p : ℕ) : DefinablePred N (fun ρ ↦ ∃ n ∈ ZFSet.omega,
      ZFSet.pair (ρ x) n ∈ ρ p) := (Delta0Pred.bex_const trans omega_mem
    (Delta0Pred.pair_mem trans nonempty (x + 1) 0 (p + 1))).toDefinable
  have hR : Definable2 N R :=
    ((DefinablePred.ball trans 1 ((DefinablePred.mem_const Q.P_mem 0).and (hin 1 0))).and
      (DefinablePred.ball_const trans Q.P_mem ((hin 1 0).imp
        (DefinablePred.mem nonempty 0 2)))).of_iff fun _ _ ↦ Iff.rfl
  have he {x A} (h : R x A) : A = coloured N X D x :=
    ZFSet.ext fun p ↦ ⟨fun hp ↦ ZFSet.mem_sep.mpr (h.1 p hp), fun hp ↦
      h.2 p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩
  have hRx (x) : R x (coloured N X D x) :=
    ⟨fun p hp ↦ ZFSet.mem_sep.mp hp, fun p hp h ↦ ZFSet.mem_sep.mpr ⟨hp, h⟩⟩
  obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel hX (powersetIn_mem Q.P_mem) hR fun x hx ↦
    ⟨_, (mem_powersetIn Q.P_mem).mpr ⟨coloured_mem hX hD (trans hX hx), ZFSet.sep_subset⟩, hRx x⟩
  refine ⟨ran g, ran_mem hg, hasInjectionIn_trans (ran_mem hg) hX aleph1In_mem
    (hasInjectionIn_ran_of_func hX hg hgf) hXi, fun x hx ↦ ?_, fun A hA ↦ ?_⟩
  · obtain ⟨A, hA, -⟩ := hgf.2 x hx
    exact he (hgs x A hA) ▸ mem_ran.mpr ⟨x, hA⟩
  · obtain ⟨x, hx⟩ := mem_ran.mp hA
    exact ⟨x, (ZFSet.pair_mem_prod.mp (hgf.1 hx)).1, he (hgs x A hx)⟩

/-- To rule out Souslin trees in the extension, it suffices to find filters for
the colourings of thin orders whose colour posets have ccc product with `S`. -/
theorem noTree_of_colour (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) (hc : Coherent S)
    (hMA : ∀ X D, ∀ hX : X ∈ N.carrier, ∀ hD : D ∈ N.carrier,
      ThinOrder N.carrier X D → HasInjectionIn N.carrier X (aleph1In N.carrier) →
      let Q := colourPoset N.carrier X D hX hD
      HasCCC N.carrier (prodPoset Q (souslinTreePoset S hS hT)) →
      HasCountableTraces N.carrier Q → HasFiltersFor N.carrier Q (aleph1In N.carrier))
    {b : Set ZFSet.{u}}
    (hb : IsGeneric (souslinTreePoset S hS hT) b) :
    ¬ ExistsBinarySouslinTreeIn (N.extend _ hb).carrier := by
  intro hsou
  obtain ⟨X, hX, D, hD, hXi, hXu, hthin, hanti⟩ := exists_thinOrder_antichain hc hb hsou
  let Q := colourPoset N.carrier X D hX hD
  have hO := hthin b hb
  have hprod : HasCCC N.carrier (prodPoset Q (souslinTreePoset S hS hT)) :=
    prod_hasCCC_of_thinIn (souslinTreePoset_hasCCC S hS hT) fun H hH ↦
      (hthin H hH).thinIn (subset_genericExtension _ hH.one_mem)
  have hpred (y) (hy : y ∈ X) :
      IsCountableIn N.carrier (ZFSet.sep (fun x ↦ ZFSet.pair x y ∈ D) X) :=
    (souslinTree_hasInjectionIn_iff N hS hT hb (sep_mem_of_definable
      (((PureDelta0.pair_mem 0 1 2).toDefinable1 (M := N.carrier) [y, D]
        (by simp [trans hX hy, hD])).of_iff fun _ _ ↦ Iff.rfl) hX) omega_mem).mp (hO.preds y hy)
  have ht : ThinOrder N.carrier X D :=
    ⟨hO.irrefl, hO.trans, hO.tree, hpred, fun C hC hs h ↦
      (souslinTree_hasInjectionIn_iff N hS hT hb hC omega_mem).mp
        (hO.chain C (subset_genericExtension _ hb.one_mem hC) hs h)⟩
  obtain ⟨F, hF, hFi, hFx, hFm⟩ := exists_family hX hD hXi
  obtain ⟨H, hH, hHP, -, -, hdir, hmeet⟩ := hMA X D hX hD ht hXi hprod
    (hasCountableTraces_colourPoset hXi hO.irrefl hO.trans hO.tree hpred hanti) F hF hFi
      fun A hA ↦ by
        obtain ⟨x, hx, rfl⟩ := hFm A hA
        exact coloured_dense hx (hO.irrefl x)
  have hU := sUnion_mem hH
  obtain ⟨n, hn, hnu⟩ := exists_uncountable_class hX omega_mem isCountableIn_omega hXu
    (R := fun x n ↦ ZFSet.pair x n ∈ ZFSet.sUnion H)
    ((Delta0Pred.pair_mem_const trans nonempty hU 0 1).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
      fun x hx ↦ by
        obtain ⟨p, hp, h⟩ := hmeet _ (hFx x hx)
        obtain ⟨-, n, hn, h⟩ := ZFSet.mem_sep.mp h
        exact ⟨n, hn, ZFSet.mem_sUnion.mpr ⟨p, hp, h⟩⟩
  refine hnu (hanti _ (sep_mem_of_definable (((PureDelta0.pair_mem 0 1 2).toDefinable1
    (M := N.carrier) [n, ZFSet.sUnion H] (by simp [trans omega_mem hn, hU])).of_iff
      fun _ _ ↦ Iff.rfl) hX) ZFSet.sep_subset fun x hx y hy hxy ↦ ?_)
  obtain ⟨hx, hxn⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨hy, hyn⟩ := ZFSet.mem_sep.mp hy
  obtain ⟨p, hp, hxp⟩ := ZFSet.mem_sUnion.mp hxn
  obtain ⟨q, hq, hyq⟩ := ZFSet.mem_sUnion.mp hyn
  obtain ⟨r, hr, hrp, hrq⟩ := hdir p hp q hq
  exact ((mem_colourConditions hX).mp (hHP hr)).2.2.2 _ ((colourPoset_le_iff.mp hrp).2.2 hxp) _
    ((colourPoset_le_iff.mp hrq).2.2 hyq) (mem_colourOrder.mpr ⟨x, hx, y, hy, n, hn, rfl, rfl, hxy⟩)

/-- **No Souslin tree after forcing with `S`.** If `S` is a coherent Souslin tree and Martin's axiom
at `ℵ₁` holds for the posets with countable traces and a ccc product with `S`, then there is no
Souslin tree in the extension by `S`. -/
theorem not_existsBinarySouslinTreeIn (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) (hc : Coherent S)
    (hMA : MartinAxiomTraces N.carrier (souslinTreePoset S hS hT)) {b : Set ZFSet.{u}}
    (hb : IsGeneric (souslinTreePoset S hS hT) b) :
    ¬ ExistsBinarySouslinTreeIn (N.extend _ hb).carrier :=
  noTree_of_colour N hS hT hc
    (fun _ _ _ _ _ hi hp ht ↦ hMA _ hp ht (hasInjectionIn_colourPoset hi)) hb

end TopologyByExample.Forcing.HechlerSouslin
