/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.BorelVariables
public import TopologyByExample.Forcing.Capture.Frame.Events.ReadGraph

/-!
# Families of variables from open predicates

A formula on parameters, conditions and candidate values determines
an internal family of element names if its columns are open and it
gives exactly one answer at every generic point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents.VariableFamily

open TransitiveModel ForcingPoset CaptureVertices

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {S T : ZFSet.{u}}

/-- Turn the pointwise representatives supplied by the predicate into an
internal family. The initial name only supplies values outside the domain. -/
theorem of_pred {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    {w : ZFSet.{u} → P.Generics → ZFSet.{u}} (a : P.ElementName T)
    (hs : S ∈ M.carrier) (ht : T ∈ M.carrier) (hr : Definable3 M.carrier R)
    (ho : ∀ t ∈ S, ∀ p ∈ P.P, ∀ q ∈ P.P, P.Le q p → ∀ z ∈ T, R t p z → R t q z)
    (hw : ∀ t ∈ S, ∀ x, w t x ∈ T)
    (he : ∀ t ∈ S, ∀ x : P.Generics, ∀ z ∈ T, (∃ p ∈ x.val, R t p z) ↔ w t x = z) :
    ∃ v : ZFSet.{u} → P.ElementName T, VariableFamily S v ∧
      ∀ t ∈ S, ∀ x, (v t).eval x = w t x := by
  have hp := P.P_mem
  have hd : Definable2 M.carrier fun t u ↦ ∃ p ∈ P.P, ∃ z ∈ T,
      u = ZFSet.pair p z ∧ R t p z := by zfdef [hr]
  obtain ⟨A, ha, -, hA⟩ := collect_sets hs (prod_mem hp ht) hd
  have eq (t) (hu : t ∈ S) : apply A t = ZFSet.pairSep (R t) P.P T :=
    ZFSet.ext fun u ↦ (hA t hu u).trans ((and_iff_right_of_imp fun ⟨_, h, _, hz, e, _⟩ ↦
      ZFSet.mem_prod.mpr ⟨_, h, _, hz, e⟩).trans ZFSet.mem_pairSep.symm)
  have hc (t) (hu : t ∈ S) : Code P T (apply A t) := by
    have hv := trans hs hu
    rw [eq _ hu]
    exact .of_pred ht (by zfdef [hr]) (ho t hu)
  have hh (t) (hu : t ∈ S) (x : P.Generics) (z) :
      Happens (apply A t) x.val z ↔ w t x = z := by
    by_cases hz : z ∈ T
    · rw [eq t hu, ← he t hu x z hz]
      exact exists_congr fun p ↦ and_congr_right fun h ↦ Filling.pair_mem_pairSep.trans
        ((and_iff_right (x.property.subset h)).trans (and_iff_right hz))
    exact iff_of_false (fun ⟨_, _, h⟩ ↦ hz ((hc t hu).parts h).2)
      (fun e ↦ hz (e ▸ hw t hu x))
  have exists_name (t) : ∃ b : P.ElementName T, t ∈ S → b.Realizes (apply A t) := by
    by_cases hu : t ∈ S
    · obtain ⟨b, hb⟩ := ElementName.of_unique ht (hc t hu) fun x ↦
        ⟨_, (hh t hu x _).mpr rfl, fun z h ↦ ((hh t hu x z).mp h).symm⟩
      exact ⟨b, fun _ ↦ hb⟩
    exact ⟨a, fun h ↦ (hu h).elim⟩
  choose v hv using exists_name
  exact ⟨v, ⟨_, ha, hv⟩, fun t hu x ↦ ((hv t hu).iff x _).mp ((hh t hu x _).mpr rfl)⟩

end TopologyByExample.Forcing.CaptureEvents.VariableFamily
