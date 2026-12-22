/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.ReflectEarly
public import TopologyByExample.Forcing.Miller.ReflectClosure

/-!
# Continuity of Laver extensions at ordinals of uncountable cofinality

As in the Miller iteration, bound one condition for each positive bit
of the name, and then discard all pairs beyond the common bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverReflect

open TransitiveModel MillerReflect

variable (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G)
    {Z x σ α β p : ZFSet.{u}}

/-- Each individual condition has bounded support if it occurs
by a stage of uncountable cofinality. -/
theorem bounded_support (hc : CountablyBounded (finalModel M hG).carrier α)
    (hp : p ∈ (laverIterPoset M).P) (hs : dom p ⊆ α) :
    ∃ β ∈ α, dom p ⊆ β := by
  have hh := (mem_csIterP (laverIterSpec M) (ZFSet.mem_insert _ _)).mp hp
  obtain ⟨e, he, hei⟩ := hh.2.2.2.1
  exact hc _ (ground_subset M hG (dom_mem hh.1)) hs ⟨e, ground_subset M hG he, hei⟩

private def BitBy (G : Set ZFSet.{u}) (σ z β : ZFSet.{u}) :=
  ∃ p ∈ G, ZFSet.pair (check (laverIterPoset M).one z) p ∈ σ ∧ dom p ⊆ β

private theorem bitBy_def (hs : σ ∈ M.carrier) :
    Definable2 (finalModel M hG).carrier (BitBy M G σ) := by
  have hK : genericSet (laverIterPoset M) G ∈ (finalModel M hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have ho := ground_subset M hG (laverIterPoset M).one_mem
  have hd := definable2_check ho
  have hmem := (Delta0Pred.pair_mem_const trans nonempty (ground_subset M hG hs) 1 0).toDefinable
  refine (DefinablePred.ex ((hd.reindex (fun | 0 => 1 | _ => 0)).and
    (DefinablePred.bex_const trans hK (hmem.and
      (PureDelta0.ball_dom 0 (PureDelta0.mem 0 4)).toDefinablePred)))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨t, _, rfl, p, hp, he, hi⟩
    exact ⟨p, (mem_genericSet hG.subset).mp hp, he, fun _ h ↦ hi _ h⟩
  · rintro ⟨p, hp, he, hi⟩
    exact ⟨_, check_mem ho (hρ 0), rfl, p, (mem_genericSet hG.subset).mpr hp, he, fun _ h ↦ hi h⟩

include hG in
private theorem cut_down (hβ : β ∈ aleph2In M.carrier) (hz : Z ∈ M.carrier)
    (hs : σ ∈ codes (laverIterPoset M) Z)
    (hh : ∀ z ∈ val G σ, BitBy M G σ z β) : Appears M G Z (val G σ) β := by
  let T := dom (check (laverIterPoset M).one Z)
  let τ := ZFSet.pairSep (fun t p ↦ ZFSet.pair t p ∈ σ) T (poset M hβ).P
  have ht : τ ∈ codes (poset M hβ) Z := by
    have hd : Definable2 M.carrier (fun t p ↦ ZFSet.pair t p ∈ σ) :=
      (Delta0Pred.pair_mem_const trans nonempty
      (trans (codes_mem _ hz) hs) 0 1).toDefinable
    refine (mem_codes _ hz).mpr ⟨pairSep_mem hd
      (dom_mem (check_mem (laverIterPoset M).one_mem hz))
      (poset M hβ).P_mem, fun y hy ↦ ?_⟩
    obtain ⟨t, ht, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨ht, hp⟩
  obtain ⟨ht', he⟩ := (code_iff M hβ hz).mp ht
  refine ⟨τ, ht', ZFSet.ext fun z ↦ ?_, he⟩
  rw [bit _ hG.one_mem hz ht']
  constructor
  · rintro ⟨p, hp, hm⟩
    obtain ⟨t, -, q, -, hq, hy⟩ := ZFSet.mem_pairSep.mp hm
    exact (bit _ hG.one_mem hz hs).mpr ⟨p, hp, hq.symm ▸ hy⟩
  · intro h
    obtain ⟨p, hp, hy, hdom⟩ := hh z h
    have ht := (ZFSet.pair_mem_prod.mp (((mem_codes _ hz).mp hs).2 hy)).1
    exact ⟨p, hp, ZFSet.mem_pairSep.mpr ⟨_, ht, _,
      (poset_iff M hβ).mpr ⟨hG.subset hp, hdom⟩, rfl, hy⟩⟩

/-- At a stage of uncountable cofinality all subsets of a countable
ground set have already appeared strictly earlier. -/
theorem earlier (ha : α ⊆ aleph2In M.carrier) (ho : α.IsOrdinal)
    (hm : α ∈ M.carrier) (hc : CountablyBounded (finalModel M hG).carrier α)
    (hz : Z ∈ M.carrier) (hzc : IsCountableIn M.carrier Z)
    (hx : x ∈ (finalModel M hG).carrier) (hsub : x ⊆ Z) (he : Appears M G Z x α) :
    ∃ β ∈ α, Appears M G Z x β := by
  obtain ⟨σ, hs, rfl, hn⟩ := he
  have hh (z) (hy : z ∈ val G σ) : ∃ β ∈ α, BitBy M G σ z β := by
    obtain ⟨p, hp, hj⟩ := (bit _ hG.one_mem hz hs).mp hy
    have ht := (ZFSet.pair_mem_prod.mp (((mem_codes _ hz).mp hs).2 hj)).1
    have hdom : dom p ⊆ α := fun _ hi ↦ hn _ ht p (hG.subset hp) hj _ hi
    obtain ⟨β, hb, hi⟩ := bounded_support M hG hc (hG.subset hp) hdom
    exact ⟨β, hb, p, hp, hj, hi⟩
  obtain ⟨e, hem, hei⟩ := hzc
  have hx' := isCountableIn_of_subset hx (ground_subset M hG hz) hsub
    ⟨e, ground_subset M hG hem, hei⟩
  obtain ⟨β, hb, hh'⟩ := hc.bound (ground_subset M hG hm) hx hx'
    (bitBy_def M hG (trans (codes_mem _ hz) hs)) hh
  refine ⟨β, hb, cut_down M hG (ha hb) hz hs fun z hy ↦ ?_⟩
  obtain ⟨γ, hg, p, hp, hj, hd⟩ := hh' z hy
  exact ⟨p, hp, hj, fun _ hi ↦ (ho.mem hb).isTransitive _ hg (hd hi)⟩

/-- The length of the iteration is regular in the full extension. -/
theorem regular (hCH : CHIn M.carrier) :
    IsRegularCardinalIn (finalModel M hG).carrier (aleph2In M.carrier) := by
  rw [← length_eq M hG hCH]
  exact (isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In
    (omega_subset_alephNatIn 1)).1

/-- The first uncountable cardinal of the full extension is below the length. -/
theorem first_lt (hCH : CHIn M.carrier) :
    aleph1In (finalModel M hG).carrier ∈ aleph2In M.carrier := by
  rw [← length_eq M hG hCH]
  exact aleph1In_mem_aleph2In

/-- Every subset of a countable ground set appears in some proper initial extension. -/
theorem appears (hCH : CHIn M.carrier) (hz : Z ∈ M.carrier) (hzc : IsCountableIn M.carrier Z)
    (hx : x ∈ (finalModel M hG).carrier) (hsub : x ⊆ Z) :
    ∃ β ∈ aleph2In M.carrier, Appears M G Z x β := by
  obtain ⟨σ, hs, he⟩ := exists_code _ hG hz hx hsub
  have hc := countablyBounded_of_regular (ground_subset M hG aleph2In_mem) (regular M hG hCH)
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In)
  refine earlier M hG (fun _ h ↦ h) isOrdinal_aleph2In aleph2In_mem hc hz hzc hx hsub
    ⟨σ, hs, he, fun _ _ p hp _ _ hi ↦ ?_⟩
  exact ((mem_csIterP (laverIterSpec M) (ZFSet.mem_insert _ _)).mp hp).2.2.1 hi

end TopologyByExample.Forcing.LaverReflect
