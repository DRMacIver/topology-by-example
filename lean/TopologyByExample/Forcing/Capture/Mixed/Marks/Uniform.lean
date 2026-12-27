/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Bound
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Interpret
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Order
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Spread
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Uniform bounds for making a new mark

A failure on level `β` has a witness consisting of a finite
set and a pattern condition. The pattern forcing has the countable
chain condition, hence a uniform bound on these possible failures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A E F Z : ZFSet.{u}}
  {a c h p q r s t u α β γ δ η ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- A downward closed obstruction eventually absent in every generic
has a uniform countable bound. -/
theorem eventual_absence {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hc : HasCCC M.carrier P)
    (hd : Definable2 M.carrier Q)
    (hm : ∀ p q, P.Le q p → ∀ β ∈ aleph1In M.carrier, Q p β → Q q β)
    (h : ∀ G, IsGeneric P G → ∃ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, α ⊆ β →
      ∀ p ∈ G, ¬ Q p β) :
    ∃ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, α ⊆ β → ∀ p ∈ P.P, ¬ Q p β := by
  have he := Code.of_pred (P := P) aleph1In_mem hd (fun p _ q _ hpq ↦ hm _ _ hpq)
  obtain ⟨α, hα, ha⟩ := bounded hc he fun G hg ↦ by
    obtain ⟨α, hα, ha⟩ := h _ hg
    refine ⟨_, hα, fun β hβ hle hh ↦ ?_⟩
    obtain ⟨p, hp, h⟩ := hh
    exact ha _ hβ hle _ hp (pair_mem_pairSep.mp h).2.2
  exact ⟨_, hα, fun β hβ hle p hp h ↦ ha β hβ hle p hp (pair_mem_pairSep.mpr ⟨hp, hβ, h⟩)⟩

/-- One conditional promise with room gives the stronger finite
avoidance property at every sufficiently large level. -/
theorem Room.loose (h : Room P Z a α) (hs : Sound P A) (hz : Promise P A Z)
    (ha : a ∈ M.carrier) (hα : α ∈ aleph1In M.carrier) (hb : Bound a α) :
    ∃ γ ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, γ ⊆ β → Loose P Z a β := by
  let Q p β := ∃ E ∈ fins M.carrier, ∀ q ∈ P.P, P.Le q p → ¬ ∃ t ∈ fins M.carrier,
    Gives Z q β t ∧ Free t a ∧ ∀ c ∈ t, c ∉ E
  have hv := P.P_mem
  have hf := fins_mem (V := M.carrier)
  have hd : Definable2 M.carrier Q := by
    unfold Q
    zfdef [definable_le P, def_gives hz.mem, def_free]
  have hm (p q) (hqp : P.Le q p) : ∀ β ∈ aleph1In M.carrier, Q p β → Q q β :=
    fun _ _ ⟨E, he, h⟩ ↦ ⟨E, he, fun r hr hrq ↦ h r hr (hrq.trans hqp)⟩
  obtain ⟨γ, hγ, hγ'⟩ := eventual_absence hs.ccc hd hm fun G hg ↦ by
    have hsub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
    have hw := ccc_aleph1In_eq _ _ hs.ccc hg
    obtain ⟨s, -, hs', hsa⟩ := h.read hz ha hα hg
    obtain ⟨γ, hγ, hr⟩ := spread_of_free (hz.read hs hg) (hsub ha) (hw.symm ▸ hα) hb hs' hsa
    refine ⟨γ, hw ▸ hγ, fun β hβ hle p hp ho ↦ ?_⟩
    obtain ⟨E, he, hE⟩ := ho
    obtain ⟨t, -, ht', hta, hte⟩ := hr _ (hw.symm ▸ hβ) hle E (mem_fins.mp he).2
    obtain ⟨q, hq, hqp, hq'⟩ := hz.meet hg.toIsFilter hp (hz.toCode.eval_iff.mp ht')
    exact hE _ (hg.subset hq) hqp ⟨_, (hz.parts hq').2.2, hq', hta, hte⟩
  refine ⟨_, hγ, fun β hβ hle E he p hp ↦ ?_⟩
  by_contra hn
  exact hγ' _ hβ hle _ hp ⟨_, he, fun q hq hqp hh ↦ hn ⟨_, hq, hqp, hh⟩⟩

/-- One level suffices for all the promises in a condition. -/
theorem Condition.loose (h : Condition P A a F) (hs : Sound P A)
    (hβ : β ∈ aleph1In M.carrier) :
    ∃ α ∈ aleph1In M.carrier, β ⊆ α ∧ Bound a α ∧ ∀ Z ∈ F, Loose P Z a α := by
  obtain ⟨δ, hδ, hb, hh⟩ := h.room
  have ha := h.marks
  have hw := aleph1In_mem (M := M.carrier)
  have hd : Definable2 M.carrier fun Z γ ↦
      ∀ α ∈ aleph1In M.carrier, γ ⊆ α → Loose P Z a α := by
    zfdef [def_loose P]
  obtain ⟨γ, hγ, hr⟩ := CaptureVertices.bound_requests h.family h.countable hd fun _ hz ↦
    (hh _ hz).loose hs (h.promise hz) ha hδ hb
  obtain ⟨η, hη, hγη, hδη⟩ := exists_aleph1In_upper hγ hδ
  obtain ⟨α, hα, hηα, hβα⟩ := exists_aleph1In_upper hη hβ
  refine ⟨_, hα, hβα, hb.raise (fun _ h ↦ hηα (hδη h)), fun Z hz ↦ ?_⟩
  obtain ⟨ξ, hξ, h⟩ := hr _ hz
  exact h _ hα (fun _ h ↦ hηα (hγη ((isOrdinal_aleph1In.mem hγ).isTransitive _ hξ h)))

end TopologyByExample.Forcing.CaptureMarks
