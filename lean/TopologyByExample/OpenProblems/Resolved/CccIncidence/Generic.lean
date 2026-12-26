/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Conditions
public import TopologyByExample.Forcing.NoNewReals.Induct
public import TopologyByExample.Forcing.CohenSymmetry.Finite
public import TopologyByExample.Forcing.TreePoset.Nodes

/-!
# Capturing countable sets in the generic union

Total properness gives masters over arbitrary countable lists of
parameters. By the no-new-sequences lemma, countable sets of ground
objects have ground enumerations. Settling a table on such an enumeration
captures countably many entries of the generic union in one condition.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit RowHitting

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {X A f : ZFSet.{u}}

/-- Turn the elementary submodel formulation of total properness into the
master hypothesis for the no-new-sequences theorem. -/
theorem masters (ht : TotallyProper M.carrier P) : NoNewReals.HasMasters P := by
  have := M.model
  intro q hq l hl
  obtain ⟨B, hb, hf, he⟩ := CohenSymmetry.realise_finite (M := M.carrier)
    (s := {x | x ∈ l}) (List.finite_toSet l) hl
  obtain ⟨θ, hθ, hr, h1, hp, K, hk, hpk, hlk, hbk, hqk⟩ := RowHitting.exists_submodel P hb hq
  have H : Model M.carrier θ K := ⟨hθ, hr, h1, hk⟩
  obtain ⟨r, hle, hd⟩ := ht θ hθ hr h1 hp K hk hpk hlk q hq hqk
  refine ⟨θ, K, H, fun x hx ↦ H.countable_subset hbk (isCountableIn_of_isFiniteIn hb hf)
    ((he x).mpr hx), r, hle, fun D hm hs hden ↦ ?_⟩
  obtain ⟨p, hpd, -, h⟩ := hd D hm hs hden
  exact ⟨p, hpd, h⟩

/-- A nonempty countable subset of a ground set has a ground enumeration. -/
theorem ground_enum (ht : TotallyProper M.carrier P) (hg : IsGeneric P G)
    (hx : X ∈ M.carrier) (ha : A ∈ (M.extend _ hg).carrier) (hs : A ⊆ X)
    (hc : IsCountableIn (M.extend _ hg).carrier A) {a : ZFSet.{u}} (h : a ∈ A) :
    ∃ f ∈ M.carrier, ZFSet.IsFunc ZFSet.omega X f ∧ ran f = A := by
  have := (M.extend P hg).model
  obtain ⟨f, hf, hfun, hsur⟩ := hasSurjectionIn_of_hasInjectionIn ha omega_mem h hc
  have hfx : ZFSet.IsFunc ZFSet.omega X f := by
    refine ⟨fun z hz ↦ ?_, hfun.2⟩
    obtain ⟨n, hn, x, hxa, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hs hxa⟩
  refine ⟨f, (masters ht).sequence_mem hg hx hf hfx, hfx, ?_⟩
  ext x
  rw [mem_ran]
  constructor
  · rintro ⟨n, hn⟩
    exact (ZFSet.pair_mem_prod.mp (hfun.1 hn)).2
  intro hx
  obtain ⟨n, -, hn⟩ := hsur x hx
  exact ⟨n, hn⟩

/-- Every countable subset of a ground set already belongs to the ground model. -/
theorem ground_countable (ht : TotallyProper M.carrier P) (hg : IsGeneric P G)
    (hx : X ∈ M.carrier) (ha : A ∈ (M.extend _ hg).carrier) (hs : A ⊆ X)
    (hc : IsCountableIn (M.extend _ hg).carrier A) : A ∈ M.carrier := by
  have := M.model
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, h⟩
  · exact empty_mem _
  obtain ⟨f, hf, -, rfl⟩ := ground_enum ht hg hx ha hs hc h
  exact ran_mem hf

/-- The generic filter contains a condition settling a given ground table. -/
theorem settles (ht : TotallyProper M.carrier P) (hg : IsGeneric P G) {D : ZFSet.{u}}
    (hd : D ∈ M.carrier) : ∃ p ∈ G, RowHitting.Settles P D p := by
  have := M.model
  have hp := P.P_mem
  have hdef : Definable1 M.carrier (RowHitting.Settles P D) := by
    unfold RowHitting.Settles
    zfdef [definable_le P]
  obtain ⟨p, hpg, h, -⟩ := hg.meets_definable_denseBelow hg.one_mem hdef fun q hq _ ↦ by
    obtain ⟨p, hpq, h⟩ := ht.exists_settles hd hq
    exact ⟨p, hpq.mem_left, hpq, h⟩
  exact ⟨p, hpg, h⟩

/-- Countably many entries in the generic union occur together in one condition. -/
theorem capture {S : System M.carrier} (ht : TotallyProper M.carrier S.poset)
    (hg : IsGeneric S.poset G) (ha : A ∈ (M.extend _ hg).carrier)
    (hc : IsCountableIn (M.extend _ hg).carrier A) (hs : ∀ x ∈ A, ∃ p ∈ G, x ∈ p) :
    ∃ p ∈ G, A ⊆ p := by
  have := M.model
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, h⟩
  · exact ⟨_, hg.one_mem, ZFSet.empty_subset _⟩
  have hab : A ⊆ S.base := by
    intro x hx
    obtain ⟨p, hp, hxp⟩ := hs x hx
    exact (S.mem_conds.mp (hg.subset hp)).2.1 hxp
  obtain ⟨f, hf, hfx, hr⟩ := ground_enum ht hg S.mem ha hab hc h
  let D := ZFSet.pairSep (fun p n ↦ ∃ x ∈ S.base, ZFSet.pair n x ∈ f ∧ x ∈ p)
    S.poset.P ZFSet.omega
  have hb := S.mem
  have hd : D ∈ M.carrier := pairSep_mem (by zfdef) S.poset.P_mem omega_mem
  obtain ⟨p, hp, hm⟩ := settles ht hg hd
  refine ⟨p, hp, fun x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_ran.mp (show x ∈ ran f from hr.symm ▸ hx)
  obtain ⟨hn', hxb⟩ := ZFSet.pair_mem_prod.mp (hfx.1 hn)
  obtain ⟨q, -, hpq, hdq⟩ := (hm n hn').resolve_right fun hno ↦ by
    obtain ⟨r, hrg, hxr⟩ := hs x hx
    obtain ⟨s, -, hsp, hsr⟩ := hg.directed hp hrg
    exact hno s hsp.mem_left hsp (TreePoset.pair_mem_sep.mpr
      ⟨hsp.mem_left, hn', x, hxb, hn, (S.le_iff.mp hsr).2.2 hxr⟩)
  obtain ⟨-, -, y, -, hy, hyq⟩ := TreePoset.pair_mem_sep.mp hdq
  obtain rfl := (isFunction_of_isFunc hfx).2 _ _ _ hn hy
  exact (S.le_iff.mp hpq).2.2 hyq

end TopologyByExample.Forcing.ENS
