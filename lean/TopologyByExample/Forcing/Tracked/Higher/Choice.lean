/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Higher.Request
public import TopologyByExample.Forcing.CompactPoints.TwoStages
import TopologyByExample.Forcing.ProperTreeAxiom.Kept

/-!
# Choice of good orders preserving adherence to closed sets

Every selected order forces the condition on the ground clopen algebra.
If none is selected, the one-element order preserves the condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel ProperIteration NamedOrder RowHitting StageReflect MillerReflect
open FarRelationRows CompactPoints

variable {N M : CTM.{u}} {A : Boundary.{u}}

theorem holds_of_trivial {Q : ForcingPoset N.carrier} (hq : ∀ q ∈ Q.P, q = ∅)
    (h : A.Holds N.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric Q G) :
    A.Holds (N.extend Q hG).carrier := by
  have he : Q.P = {∅} := by
    ext q
    rw [ZFSet.mem_singleton]
    exact ⟨hq q, fun h ↦ ((hq Q.one Q.one_mem_P).trans h.symm) ▸ Q.one_mem_P⟩
  have key {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] (e : V = W)
      (h : A.Holds V) : A.Holds W := e ▸ h
  exact key (extend_eq_of_trivial N Q he hG).symm h

namespace Request

variable (R : Request.{u}) (B : FarRelationRows.Book M) (hA : A.Ready M.carrier)
  {s : ZFSet.{u} → ZFSet.{u}} (hs : ∀ β ∈ M.carrier, s β ∈ M.carrier)
  (hsd : DefinablePred M.carrier fun ρ ↦ ρ 0 = s (ρ 1))

/-- Choose an order for the requested assertion with the ground key. -/
def choice : Choice M (Pairs M) :=
  choiceWith R.pure_form B hs hsd (pair_mem aleph1In_mem hA.key_mem)

theorem good : Supplies (R.choice B hA hs hsd).orders.spec fun N Q ↦
    IsPicIn N.carrier Q ∧ TotallyProper N.carrier Q :=
  supplies_choiceWith R.pure_form B hs hsd (pair_mem aleph1In_mem hA.key_mem)

theorem step : Supplies (R.choice B hA hs hsd).orders.spec A.Step := by
  refine supplies_of_form _ fun β hβ P ho G hG r hX hr hor h _ hA' H hH ↦ ?_
  rcases h with h | h
  swap
  · exact holds_of_trivial (eq_empty_of_trivial h) hA' hH
  let E := R.choice B hA hs hsd
  let N := M.extend P hG
  have hn : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have hm := sUnion_mem (hs β (trans aleph2In_mem hβ))
  have hY : val G (guessName B (ZFSet.sUnion (s β)) P.P) ∈ N.carrier :=
    ⟨_, guessName_mem B hm P.P_mem,
      MillerReflect.code_name P triples_mem (guessName_mem_codes B P ho hm), rfl⟩
  have hv : val G (E.aux β P.P P.le) = ZFSet.pair (ZFSet.sUnion (s β))
      (val G (guessName B (ZFSet.sUnion (s β)) P.P)) := val_stageName B (ho ▸ hG.one_mem)
  rw [hv] at h
  have hg := (guessForm_iff_of_mem R.pure_form N (par := E.par) rfl (hn (E.par_mem 1))
    hX hr hor (hn hm) hY).mp h
  have hl : N.carrier ⊆ (N.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
  exact ((R.form_iff (hl (hn aleph1In_mem)) (hl (hn hA.key_mem))
    (hl (powersetIn_mem omega_mem)) (hl (decodeRel_mem (hn hm) hY))).mp (hg.2 H hH)).1

variable {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}} {β C : ZFSet.{u}}

/-- At a stage where a suitable order exists the choice fulfils the request. -/
theorem makes (hG : IsGeneric (full S) G) (hAll : CHStages S) (hg : GCHIn M.carrier)
    (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier)
    (hE : ChosenAt S β (R.choice B hA hs hsd)) (hβ : β ∈ aleph2In M.carrier)
    (hβs : insert β β ∈ aleph2In M.carrier) (hc : C ∈ (stage hG hβ).carrier)
    (he : C = decodeRel (stage hG hβ).carrier (ZFSet.sUnion (s β))
      (val (upTo (S := S) β G) (guessName B (ZFSet.sUnion (s β)) (poset (S := S) hβ).P)))
    (hQ : ∃ Q, GoodPoset (stage hG hβ) Q ∧ ∀ H (hH : IsGeneric Q H),
      A.Holds ((stage hG hβ).extend Q hH).carrier ∧
        R.test ((stage hG hβ).extend Q hH).carrier (aleph1In (stage hG hβ).carrier)
          A.key (realsIn (stage hG hβ).carrier) C) :
    R.test (stage hG hβs).carrier (aleph1In (stage hG hβ).carrier)
      A.key (realsIn (stage hG hβ).carrier) C := by
  have hmn := ground_stage hG hβ
  have hsub := stage_mono hG hβ hβs (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
  have ho := aleph1In_mem (M := (stage hG hβ).carrier)
  have hp := realsIn_mem (V := (stage hG hβ).carrier)
  suffices hh : R.form (stage hG hβs).carrier
      (input (aleph1In (stage hG hβ).carrier) A.key (realsIn (stage hG hβ).carrier) C) from
    ((R.form_iff (hsub ho) (hsub (hmn hA.key_mem)) (hsub hp) (hsub hc)).mp hh).2
  refine stage_makes_with hG hAll hg hSm R.pure_form hs hsd
    (pair_mem aleph1In_mem hA.key_mem) hE hβ hβs ?_ ?_
  · obtain ⟨-, -, -, -, h1, -⟩ := stage_facts_of_chStages hAll hg hSm hβ (generic_upTo hG hβ)
    rw [h1, ← he]
    rfl
  · obtain ⟨Q, hQ, hw⟩ := hQ
    refine ⟨Q, hQ, fun H hH ↦ ?_⟩
    have hs : (stage hG hβ).carrier ⊆ ((stage hG hβ).extend Q hH).carrier :=
      subset_genericExtension Q hH.one_mem
    exact (R.form_iff (hs ho) (hs (hmn hA.key_mem)) (hs hp) (hs hc)).mpr (hw H hH)

end Request

end TopologyByExample.Forcing.Tracked.Boundary
