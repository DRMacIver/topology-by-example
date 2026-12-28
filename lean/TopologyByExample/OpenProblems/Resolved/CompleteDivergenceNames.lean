/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.QSetIteration.Stage
public import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Nice names for relations computed from the earlier generic

For the iteration in A. Dow, *Compact C-closed spaces need not be sequential*, the
promise order reads the previous splitting data. Given a formula for membership in a
relation on the first uncountable ordinal, produce one nice name working in every
generic extension by the same initial segment of the iteration.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Iteration

open TopologyByExample.Forcing TransitiveModel

/-- Ground arguments for interpreting a stage comparison. The first two variables
are a pair of condition codes and the preceding generic filter. -/
def query (z G α c : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  envCons z (envCons G (envOfList [α, c]))

/-- The set of pairs of condition codes. -/
abbrev grid (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.prod (aleph1In V) (aleph1In V)

variable {M : CTM.{u}} {c α : ZFSet.{u}}

/-- Convert a table of forced membership decisions into a name for the set. -/
theorem name_of_table (P : ForcingPoset M.carrier) {E X : ZFSet.{u}}
    (hE : E ∈ M.carrier) (hX : X ∈ M.carrier) :
    ∃ τ ∈ M.carrier, IsName P.P τ ∧ ∀ K, IsGeneric P K → ∀ z ∈ X,
      z ∈ val K τ ↔ ∃ p ∈ K, ZFSet.pair p z ∈ E := by
  let D := dom (check P.one X)
  have hD : D ∈ M.carrier := dom_mem (check_mem P.one_mem hX)
  let R (a p : ZFSet.{u}) := ∃ z ∈ X, a = check P.one z ∧ ZFSet.pair p z ∈ E
  have hR : Definable2 M.carrier R := by
    have hck : Definable2 M.carrier fun a z ↦ a = check P.one z :=
      ((definable2_check P.one_mem).reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    unfold R
    zfdef [hck]
  let τ := ZFSet.pairSep R D P.P
  have decomp {x : ZFSet.{u}} (hx : x ∈ τ) :
      ∃ z ∈ X, ∃ p ∈ P.P, x = ZFSet.pair (check P.one z) p ∧ ZFSet.pair p z ∈ E := by
    obtain ⟨a, -, p, hp, rfl, z, hz, rfl, he⟩ := ZFSet.mem_pairSep.mp hx
    exact ⟨z, hz, p, hp, rfl, he⟩
  refine ⟨τ, pairSep_mem hR hD P.P_mem, isName_iff.mpr ?_, fun K hK z hz ↦ ?_⟩
  · intro x hx
    obtain ⟨y, _, p, hp, rfl, _⟩ := decomp hx
    exact ⟨_, p, rfl, hp, isName_check P.one_mem_P _⟩
  rw [mem_val]
  constructor
  · rintro ⟨a, p, ha, hp, rfl⟩
    obtain ⟨y, _, q, _, he, hq⟩ := decomp ha
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [val_check hK.one_mem]
    exact ⟨p, hp, hq⟩
  · rintro ⟨p, hp, he⟩
    have hd : check P.one z ∈ D := mem_dom.mpr ⟨P.one, mem_check.mpr ⟨z, hz, rfl⟩⟩
    exact ⟨_, p, ZFSet.mem_pairSep.mpr ⟨_, hd, p, hK.subset hp, rfl, z, hz, rfl, he⟩,
      hp, val_check hK.one_mem z⟩

/-- The comparison formula may use the entire earlier generic, the stage ordinal,
and a ground parameter containing the schedule. -/
theorem nice (B : Book M) (hα : α ∈ aleph2In M.carrier) (hc : c ∈ M.carrier)
    {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ) :
    ∃ F ∈ fsNicePreorders M.carrier, ∀ K (hK : IsGeneric (B.poset (B.index_lt hα)) K),
      ∀ z ∈ grid M.carrier, (∃ p ∈ apply F z, p ∈ K) ↔
        Φ (M.extend _ hK).carrier (query z (genericSet (B.poset (B.index_lt hα)) K) α c) := by
  let hi := B.index_lt hα
  let P := B.poset hi
  have hx : grid M.carrier ∈ M.carrier := prod_mem aleph1In_mem aleph1In_mem
  have hc' : ∀ x ∈ [α, c], x ∈ M.carrier := by
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl)
    exacts [B.index_mem hi, hc]
  obtain ⟨E, hE, -, ht⟩ := exists_forcing_relation M P (names := []) hΦ hx
    (fun _ h ↦ (List.not_mem_nil h).elim) hc'
  obtain ⟨τ, hm, hn, hv⟩ := name_of_table P hE hx
  obtain ⟨F, hF, -, hf⟩ := ccc_nice_antichain_map M P hx hm hn
  obtain ⟨hFm, hFf⟩ := (mem_funsIn hx (antichainsIn_mem P)).mp hF
  have hd := fsDomain_mem (M := M.carrier) aleph2In_mem
  refine ⟨F, (mem_funsIn hx (cntSubsetsIn_mem hd)).mpr ⟨hFm, ?_, hFf.2⟩, fun K hK z hz ↦ ?_⟩
  · intro z hz
    obtain ⟨x, hx', A, hA, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
    obtain ⟨ham, ha⟩ := (mem_antichainsIn P).mp hA
    have hd' := Book.domain_mono B.index_top hi (B.index_subset hi)
    exact ZFSet.pair_mem_prod.mpr ⟨hx', (mem_cntSubsetsIn hd).mpr
      ⟨ham, fun _ h ↦ hd' (ha.1 h), fsIter_hasCCC M B.mem B.func _ hi A ham ha⟩⟩
  exact (hf z hz K hK).symm.trans ((hv K hK z hz).trans (ht K hK z hz).symm)

end TopologyByExample.OpenProblems.Resolved.Dow.Iteration
