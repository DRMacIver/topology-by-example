/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Poset
public import TopologyByExample.Forcing.HereditaryRows.BoundedAntichains
import all TopologyByExample.Forcing.CoherentTree.Poset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Martin's axiom for a Souslin tree and colourings with free colours

* `exists_colouring`: let `S` be a Souslin tree for which Martin's axiom at `ℵ₁` holds for the
  posets whose product with `S` has no uncountable antichain. Let `D` be an irreflexive relation on
  a set `X` of size at most `ℵ₁`, such that after forcing with `S` the predecessors of each element
  form a countable set and all bounded sets are countable. Then `X` can be coloured with countably
  many colours so that `D` holds for no two elements of one colour.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

/-- **Colourings.** Martin's axiom for `S` colours a relation with countably many colours, each of
them free, if the relation has countable sets of predecessors and countable bounded sets after
forcing with `S`. -/
theorem exists_colouring (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S)
    (hMA : MartinAxiomFor N.carrier (b3SouslinTreePoset S hS hT)) {X D : ZFSet.{u}}
    (hX : X ∈ N.carrier) (hD : D ∈ N.carrier)
    (hXi : HasInjectionIn N.carrier X (aleph1In N.carrier)) (hirr : ∀ x, ZFSet.pair x x ∉ D)
    (hthin : ∀ b : Set ZFSet.{u}, ∀ hb : IsGeneric (b3SouslinTreePoset S hS hT) b,
      BoundedThin (N.extend _ hb).carrier X D) :
    ∃ c ∈ N.carrier, (∀ x ∈ X, ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ c) ∧
      ∀ x ∈ X, ∀ y ∈ X, ∀ n ∈ ZFSet.omega, ZFSet.pair x n ∈ c → ZFSet.pair y n ∈ c →
        ZFSet.pair x y ∉ D := by
  have h1 := aleph1In_mem (M := N.carrier)
  let Q := colourPoset N.carrier X D hX hD
  have hprod : HasCCC N.carrier (b3ProdPoset Q (b3SouslinTreePoset S hS hT)) :=
    prod_hasCCC_of_thinIn (b3SouslinTreePoset_hasCCC S hS hT) fun H hH ↦
      (hthin H hH).thinIn (subset_genericExtension _ hH.one_mem)
  -- the dense sets of conditions which colour a given element
  let F := ZFSet.sep (fun A ↦ ∃ x ∈ X, (∀ p ∈ A, p ∈ Q.P ∧ ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ p) ∧
    ∀ p ∈ Q.P, (∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ p) → p ∈ A) (powersetIn N.carrier Q.P)
  have hin (x p : ℕ) : DefinablePred N.carrier (fun ρ ↦ ∃ n ∈ ZFSet.omega,
      ZFSet.pair (ρ x) n ∈ ρ p) := (Delta0Pred.bex_const trans omega_mem
    (Delta0Pred.pair_mem trans nonempty (x + 1) 0 (p + 1))).toDefinable
  have hF : F ∈ N.carrier := sep_mem_of_definable ((DefinablePred.bex_const trans hX
    ((DefinablePred.ball trans 1 ((DefinablePred.mem_const Q.P_mem 0).and (hin 1 0))).and
      (DefinablePred.ball_const trans Q.P_mem ((hin 1 0).imp
        (DefinablePred.mem nonempty 0 2))))).of_iff fun _ _ ↦ Iff.rfl) (powersetIn_mem Q.P_mem)
  have hFm {A} (h : A ∈ F) : ∃ x ∈ X, A = coloured N.carrier X D x := by
    obtain ⟨-, x, hx, h₁, h₂⟩ := ZFSet.mem_sep.mp h
    exact ⟨x, hx, ZFSet.ext fun p ↦ ⟨fun hp ↦ ZFSet.mem_sep.mpr (h₁ p hp), fun hp ↦
      h₂ p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩⟩
  have hFx {x} (hx : x ∈ X) : coloured N.carrier X D x ∈ F :=
    ZFSet.mem_sep.mpr ⟨(mem_powersetIn Q.P_mem).mpr ⟨coloured_mem hX hD (trans hX hx),
      ZFSet.sep_subset⟩, x, hx, fun p hp ↦ ZFSet.mem_sep.mp hp, fun p hp h ↦
        ZFSet.mem_sep.mpr ⟨hp, h⟩⟩
  have hFi : HasInjectionIn N.carrier F (aleph1In N.carrier) := by
    refine hasInjectionIn_trans hF hX h1 (hasInjectionIn_of_hasSurjectionIn hF hX ?_) hXi
    let R (x A : ZFSet.{u}) := (∀ p ∈ A, p ∈ Q.P ∧ ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ p) ∧
      ∀ p ∈ Q.P, (∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ p) → p ∈ A
    have hR : Definable2 N.carrier R :=
      ((DefinablePred.ball trans 1 ((DefinablePred.mem_const Q.P_mem 0).and (hin 1 0))).and
        (DefinablePred.ball_const trans Q.P_mem ((hin 1 0).imp
          (DefinablePred.mem nonempty 0 2)))).of_iff fun _ _ ↦ Iff.rfl
    have he {x A} (h : R x A) : A = coloured N.carrier X D x :=
      ZFSet.ext fun p ↦ ⟨fun hp ↦ ZFSet.mem_sep.mpr (h.1 p hp), fun hp ↦
        h.2 p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩
    obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel hX hF hR fun x hx ↦
      ⟨_, hFx hx, fun p hp ↦ ZFSet.mem_sep.mp hp, fun p hp h ↦ ZFSet.mem_sep.mpr ⟨hp, h⟩⟩
    refine ⟨g, hg, hgf, fun A hA ↦ ?_⟩
    obtain ⟨x, hx, rfl⟩ := hFm hA
    obtain ⟨A, hA, -⟩ := hgf.2 x hx
    exact ⟨x, hx, he (hgs x A hA) ▸ hA⟩
  obtain ⟨H, hH, hHP, -, -, hdir, hmeet⟩ := hMA Q hprod (hasInjectionIn_colourPoset hXi) F hF hFi
    fun A hA ↦ by
      obtain ⟨x, hx, rfl⟩ := hFm hA
      exact coloured_dense hx (hirr x)
  refine ⟨_, sUnion_mem hH, fun x hx ↦ ?_, fun x hx y hy n hn hxc hyc hxy ↦ ?_⟩
  · obtain ⟨p, hp, h⟩ := hmeet _ (hFx hx)
    obtain ⟨-, n, hn, h⟩ := ZFSet.mem_sep.mp h
    exact ⟨n, hn, ZFSet.mem_sUnion.mpr ⟨p, hp, h⟩⟩
  obtain ⟨p, hp, hxp⟩ := ZFSet.mem_sUnion.mp hxc
  obtain ⟨q, hq, hyq⟩ := ZFSet.mem_sUnion.mp hyc
  obtain ⟨r, hr, hrp, hrq⟩ := hdir p hp q hq
  exact ((mem_colourConditions hX).mp (hHP hr)).2.2.2 _ ((colourPoset_le_iff.mp hrp).2.2 hxp) _
    ((colourPoset_le_iff.mp hrq).2.2 hyq) (mem_colourOrder.mpr ⟨x, hx, y, hy, n, hn, rfl, rfl, hxy⟩)

end TopologyByExample.Forcing.CoherentTree
