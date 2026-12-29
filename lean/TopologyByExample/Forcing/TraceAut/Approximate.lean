/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.PrefixRead
import TopologyByExample.Forcing.Extension.Decisions

/-!
# Lower approximations from initial segments

Associate to a new real `x` a single table of positive decisions. Each
initial reading is contained in `x`. If an earlier real is almost in
`x`, one condition suffices to certify this inclusion. All initial
segments supporting that condition and including the earlier stage
already read a set almost containing that real.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {α γ x : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The same table gives a cofinal family of lower approximations at any cofinal set
of stages containing the supports of all conditions in the generic filter. -/
theorem exists_approximations (hα : B.Index α) (hγ : B.Index γ) (hs : γ ⊆ α)
    (hG : IsGeneric (B.poset hα) G) (hK : IsGeneric (B.poset hγ) (B.res G γ))
    (hx : x ∈ subsets (M.extend _ hG).carrier) :
    ∃ D ∈ M.carrier,
      (∀ β, ∀ hβ : B.Index β, β ⊆ α →
        Diagonal.read (genericSet (B.poset hβ) (B.res G β)) D ⊆ x) ∧
      ∀ a ∈ subsets (M.extend _ hK).carrier, AlmostSubset a x → ∃ u ∈ G,
        ∀ β, ∀ hβ : B.Index β, γ ⊆ β → β ⊆ α → u ∈ (B.poset hβ).P →
          AlmostSubset a (Diagonal.read (genericSet (B.poset hβ) (B.res G β)) D) := by
  let P := B.poset hα
  have hP := P.P_mem
  have hl := P.le_mem
  obtain ⟨Y, hY, hdown, hread⟩ := exists_decisions M P hG
    (mem_subsets.mp (compl_mem hx)).1 omega_mem
  let D := ZFSet.pairSep (fun n p ↦ ∀ q ∈ P.P, ZFSet.pair q p ∈ P.le →
    ZFSet.pair q n ∉ Y) ZFSet.omega P.P
  have hD : D ∈ M.carrier := pairSep_mem (by zfdef) omega_mem hP
  refine ⟨D, hD, fun β hβ hb n hn ↦ ?_, fun a ha hax ↦ ?_⟩
  · have hβG := Book.res_generic hα hβ hb hG
    have hnω := ZFSet.sep_subset hn
    obtain ⟨p, hp, hpn⟩ := (Diagonal.mem_read hβG hnω).mp hn
    by_contra hno
    obtain ⟨q, hq, hqn⟩ := (hread n hnω).mp (ZFSet.mem_sdiff.mpr ⟨hnω, hno⟩)
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp.1 hq
    exact (pair_mem_pairSep.mp hpn).2.2 r (hG.subset hr) hrp (hdown _ _ _ hrq hqn)
  obtain ⟨haM, haω⟩ := mem_subsets.mp ha
  obtain ⟨A, hA, he⟩ := Diagonal.exists_table hK haM haω
  have ham := (Diagonal.mem_tables.mp hA).1
  obtain ⟨m, hm, hh⟩ := hax
  have hem (n) (hn : n ∈ ZFSet.omega) :
      n ∈ a ↔ ∃ q ∈ B.res G γ, ZFSet.pair n q ∈ A := by
    rw [← he, Diagonal.mem_read hK hn]
  let Bad (p : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, m ∈ n ∧ ZFSet.pair p n ∈ Y ∧
    ∃ q ∈ (B.poset hγ).P, ZFSet.pair p q ∈ P.le ∧ ZFSet.pair n q ∈ A
  have hb : Definable1 M.carrier Bad := by
    have := trans (omega_mem (M := M.carrier)) hm
    have := (B.poset hγ).P_mem
    unfold Bad
    zfdef
  obtain ⟨u, hu, -, hdec⟩ := hG.exists_decides hG.one_mem hb
  have hno := hdec.resolve_left fun ⟨n, hn, hmn, hyn, q, hq, huq, haq⟩ ↦
    (ZFSet.mem_sdiff.mp ((hread n hn).mpr ⟨u, hu, hyn⟩)).2
      (hh n ((hem n hn).mpr ⟨q, ⟨hG.upward hu (Book.domain_mono hα hγ hs hq) huq, hq⟩,
        haq⟩) hmn)
  refine ⟨u, hu, fun β hβ hγβ hβα hub ↦ ⟨m, hm, fun n hn hmn ↦ ?_⟩⟩
  have hβG := Book.res_generic hα hβ hβα hG
  obtain ⟨q, hq, hnq⟩ := (hem n (haω hn)).mp hn
  have hqβ : q ∈ B.res G β := ⟨hq.1, Book.domain_mono hβ hγ hγβ hq.2⟩
  obtain ⟨r, hr, hru, hrq⟩ := hβG.directed ⟨hu, hub⟩ hqβ
  have hru' : P.Le r u := (fsIter_le_iff_of_mem hα hβ hβα hr.2 hub).mpr hru
  have hrq' : P.Le r q := (fsIter_le_iff_of_mem hα hβ hβα hr.2 hqβ.2).mpr hrq
  refine (Diagonal.mem_read hβG (haω hn)).mpr ⟨r, hr, pair_mem_pairSep.mpr
    ⟨haω hn, hG.subset hr.1, fun p hp hpr hpn ↦ ?_⟩⟩
  have hp' : P.Le p r := hpr
  exact hno p hp (hp'.trans hru') ⟨n, haω hn, hmn, hpn, q, hq.2, hp'.trans hrq', hnq⟩

end TopologyByExample.Forcing.TraceAut
