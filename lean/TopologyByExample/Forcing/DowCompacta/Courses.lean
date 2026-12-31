/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Closure
public import TopologyByExample.Forcing.DowCompacta.ExtendSpecial

/-!
# Coherent systems along an iteration

A course records the intermediate models, the successive squares of
the relation and the one-step construction. At a limit, finite subsets
can be read early, and the part read before any earlier limit belongs
to that intermediate model. This is the only naming property used in
the induction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

/-- The invariants needed to make the next choice of forcing. -/
structure Sound (V : Set ZFSet.{u}) (d H : ZFSet.{u}) : Prop where
  rows : Rows V d H
  tight : Tight V d H
  special : ¬ IsLimitOrdinal d → ∃ c ∈ V, Special d H c

/-- Extending the relation by one point. -/
structure Advance (V N : Set ZFSet.{u}) (d H J : ZFSet.{u}) : Prop where
  rows : Rows N (insert d d) J
  special : ∃ c ∈ N, Special (insert d d) J c
  keep : ∀ A ∈ V, Petals d A → Escapes d H A → Escapes (insert d d) J A

/-- Members of a family of petals appear at earlier stages, with intermediate approximations. -/
def Traces (N : ZFSet.{u} → CTM.{u}) (d : ZFSet.{u}) : Prop :=
  ∀ A ∈ (N d).carrier, Petals d A →
    ∃ R : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 (N d).carrier R ∧
      (∀ a ∈ A, ∃ x ∈ d, R a x) ∧
      ∀ b ∈ d, IsLimitOrdinal b → ∃ C ∈ (N b).carrier, Petals b C ∧ C ⊆ A ∧
        ∀ a ∈ A, ∀ x ∈ b, R a x → a ∈ C

/-- Coherence of a system on the stages up to and including `d`. -/
structure Course (N : ZFSet.{u} → CTM.{u}) (H : ZFSet.{u} → ZFSet.{u}) (d : ZFSet.{u}) :
    Prop where
  ord : ZFSet.IsOrdinal d
  stage : ∀ b ∈ insert d d, b ∈ (N b).carrier
  mem : ∀ b ∈ insert d d, H b ∈ (N b).carrier
  low : ∀ b ∈ insert d d, Lower b (H b)
  mono : ∀ b ∈ insert d d, ∀ a ∈ b, (N a).carrier ⊆ (N b).carrier
  same : ∀ b ∈ insert d d, ∀ a ∈ b, Same a (H a) (H b)
  step : ∀ a ∈ d, Sound (N a).carrier a (H a) →
    Advance (N a).carrier (N (insert a a)).carrier a (H a) (H (insert a a))
  traces : ∀ b ∈ insert d d, IsLimitOrdinal b → Traces N b

/-- In addition to soundness, every earlier escaping family still escapes. -/
structure Holds (N : ZFSet.{u} → CTM.{u}) (H : ZFSet.{u} → ZFSet.{u}) (d : ZFSet.{u}) :
    Prop extends Sound (N d).carrier d (H d) where
  keep : ∀ b ∈ d, ∀ A ∈ (N b).carrier, Petals b A → Escapes b (H b) A → Escapes d (H d) A

variable {N : ZFSet.{u} → CTM.{u}} {H : ZFSet.{u} → ZFSet.{u}} {d b a : ZFSet.{u}}

theorem Course.before (h : Course N H d) (hb : b ∈ insert d d) (ha : a ∈ b) : a ∈ d := by
  rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
  · exact ha
  exact h.ord.isTransitive _ hb ha

theorem Course.ordinal (h : Course N H d) (hb : b ∈ insert d d) : b.IsOrdinal :=
  (ZFSet.isOrdinal_succ h.ord).mem hb

theorem Petals.mono {A : ZFSet.{u}} (ha : Petals a A) (hs : a ⊆ b) : Petals b A :=
  fun _ h ↦ ⟨(ha _ h).1.trans hs, (ha _ h).2⟩

theorem Same.escapes {A I J : ZFSet.{u}} (hs : Same a I J) (ha : Petals a A)
    (he : Escapes a I A) : Escapes a J A := by
  intro F hf hfin
  obtain ⟨p, hp, h⟩ := he F hf hfin
  exact ⟨p, hp, fun x hx ↦ mt (hs.hit hf ((ha _ hp).1 hx)).mpr (h _ hx)⟩

theorem Holds.zero (N : ZFSet.{u} → CTM.{u}) (H : ZFSet.{u} → ZFSet.{u}) :
    Holds N H ∅ := by
  have hc : Special ∅ (H ∅) ∅ :=
    ⟨fun x hx ↦ (ZFSet.notMem_empty x hx).elim, fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩
  exact ⟨⟨fun x hx ↦ (ZFSet.notMem_empty x hx).elim,
    hc.tight (empty_mem _) (empty_mem _) ZFSet.isOrdinal_empty (fun x hx ↦
      (ZFSet.notMem_empty x hx).elim), fun _ ↦ ⟨∅, empty_mem _, hc⟩⟩,
      fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩

theorem Course.successor (h : Course N H d) (hb : insert b b ∈ insert d d)
    (hp : Holds N H b) : Holds N H (insert b b) := by
  have hm := ZFSet.mem_insert b b
  have ha := h.step b (h.before hb hm) hp.toSound
  obtain ⟨c, hc, hcc⟩ := ha.special
  refine ⟨⟨ha.rows, hcc.tight (h.stage _ hb) hc (h.ordinal hb) ha.rows.base,
    fun _ ↦ ha.special⟩, ?_⟩
  intro x hx A hA hpet he
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
  · exact ha.keep A hA hpet he
  have hbx := ZFSet.mem_insert_of_mem d (h.before hb hm)
  exact ha.keep A (h.mono _ hbx _ hx hA) (hpet.mono ((h.ordinal hbx).isTransitive _ hx))
    (hp.keep x hx A hA hpet he)

end TopologyByExample.Forcing.DowCompacta
