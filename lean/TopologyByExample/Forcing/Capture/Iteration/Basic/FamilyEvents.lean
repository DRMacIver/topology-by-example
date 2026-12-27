/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Code
public import TopologyByExample.Forcing.Capture.Frame.Traces.Basic
public import TopologyByExample.Forcing.Capture.Iteration.Basic.ForcingFamily
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Terms

/-!
# Reading tests over a definable family of forcing orders

Two arrays of open codes provide parameters in the extensions.
Testing them by a fixed formula with two further ground parameters
gives an internal family of events. The forcing orders, and therefore
also the two names, can vary with the index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingFamily

open TransitiveModel ForcingPoset CaptureEvents CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {D S A B x y i p : ZFSet.{u}} {α : Requirement.{u}}

/-- Two internal arrays and two ground parameters. -/
structure Parameters (V : Set ZFSet.{u}) (S A B x y : ZFSet.{u}) : Prop where
  domain : S ∈ V
  left : A ∈ V
  right : B ∈ V
  first : x ∈ V
  second : y ∈ V

/-- An unbundled forcing assertion at one index. -/
def Says (Q : ForcingFamily V D) (α : Requirement.{u}) (S A B x y i p : ZFSet.{u}) :=
  ∃ U ∈ V, ∃ l ∈ V, (∃ hi : i ∈ D, U = (Q.poset i hi).P ∧ l = (Q.poset i hi).le) ∧
    p ∈ U ∧ ∃ a ∈ V, RelationGraph V Q.one S U (apply A i) a ∧
      ∃ b ∈ V, RelationGraph V Q.one S U (apply B i) b ∧
        α.Forced V U l p a b (check Q.one x) (check Q.one y)

theorem says_def (Q : ForcingFamily V D) (α : Requirement.{u})
    (h : Parameters V S A B x y) : Definable2 V (Q.Says α S A B x y) := by
  have ha := h.left
  have hb := h.right
  unfold Says
  zfdef [Q.graph, relationGraph_def Q.one_mem h.domain, apply_def (V := V),
    apply_internal (V := V)]
  exact α.forced_term (.var 3) (.var 2) (.var 5) (.var 1) (.var 0)
    (.const (check_mem Q.one_mem h.first)) (.const (check_mem Q.one_mem h.second))

/-- The open event supplied by the test, as a function of the index. -/
def event (Q : ForcingFamily V D) (α : Requirement.{u}) (S A B x y i : ZFSet.{u}) :=
  ZFSet.pairSep (fun p _ ↦ Q.Says α S A B x y i p) Q.bound {∅}

theorem event_mem (Q : ForcingFamily V D) (α : Requirement.{u})
    (h : Parameters V S A B x y) : ∀ i ∈ V, Q.event α S A B x y i ∈ V :=
  fun _ _ ↦ pairSep_mem (by zfdef [Q.says_def α h]) Q.bound_mem (singleton_mem (empty_mem _))

theorem event_def (Q : ForcingFamily V D) (α : Requirement.{u})
    (h : Parameters V S A B x y) :
    Definable2 V fun F i ↦ F = Q.event α S A B x y i := by
  have hb := Q.bound_mem
  have hu := singleton_mem (empty_mem V)
  refine CaptureTraces.definable_op₁ _ (Q.event_mem α h) ?_
  have hd : Definable2 V fun z i ↦ ∃ p ∈ Q.bound, ∃ t ∈ ({∅} : ZFSet.{u}),
      z = ZFSet.pair p t ∧ Q.Says α S A B x y i p := by zfdef [Q.says_def α h]
  exact hd.of_iff fun _ _ ↦ ZFSet.mem_pairSep.symm

section Semantics

variable (Q : ForcingFamily M.carrier D) (h : Parameters M.carrier S A B x y) (hi : i ∈ D)

private theorem relation (P : ForcingPoset M.carrier) (hs : S ∈ M.carrier)
    {R : ZFSet.{u}} (hr : R ∈ M.carrier) : CaptureIteration.Name P (P.relationName S R) :=
  ⟨P.relationName_mem hs hr, P.isName_relationName S R⟩

private theorem constant (P : ForcingPoset M.carrier) {z : ZFSet.{u}} (hz : z ∈ M.carrier) :
    CaptureIteration.Name P (check P.one z) :=
  ⟨check_mem P.one_mem hz, isName_check P.one_mem_P z⟩

private theorem interpret {P : ForcingPoset M.carrier} {G} (hg : IsGeneric P G) (R : ZFSet.{u}) :
    val G (P.relationName S R) = eval S R G := by
  refine (val_relationName hg _ _).trans (ZFSet.ext fun _ ↦ ?_)
  rw [mem_readRelation hg.subset, eval, ZFSet.mem_sep]
  rfl

include h

theorem says_iff (hi' : i ∈ M.carrier) :
    Q.Says α S A B x y i p ↔ p ∈ (Q.poset i hi).P ∧
      α.Forced M.carrier (Q.poset i hi).P (Q.poset i hi).le p
        ((Q.poset i hi).relationName S (apply A i)) ((Q.poset i hi).relationName S (apply B i))
        (check (Q.poset i hi).one x) (check (Q.poset i hi).one y) := by
  let P := Q.poset i hi
  have ha := apply_mem h.left hi'
  have hb := apply_mem h.right hi'
  rw [Says, ← Q.top i hi]
  constructor
  · rintro ⟨_, -, _, -, ⟨_, rfl, rfl⟩, hp, a, ha', ea, b, hb', eb, hv⟩
    refine ⟨hp, ?_⟩
    rwa [(relationGraph_iff (P := P) h.domain ha ha').mp ea,
      (relationGraph_iff (P := P) h.domain hb hb').mp eb] at hv
  rintro ⟨hp, hv⟩
  exact ⟨_, P.P_mem, _, P.le_mem, ⟨hi, rfl, rfl⟩, hp, _, P.relationName_mem h.domain ha,
    (relationGraph_iff (P := P) h.domain ha (P.relationName_mem h.domain ha)).mpr rfl,
    _, P.relationName_mem h.domain hb,
    (relationGraph_iff (P := P) h.domain hb (P.relationName_mem h.domain hb)).mpr rfl, hv⟩

/-- A positive answer asserts the formula in every extension containing the condition. -/
theorem says_semantics (hi' : i ∈ M.carrier) :
    Q.Says α S A B x y i p ↔ p ∈ (Q.poset i hi).P ∧
      ∀ G, ∀ hg : IsGeneric (Q.poset i hi) G, p ∈ G →
        α.test (M.extend _ hg).carrier (eval S (apply A i) G) (eval S (apply B i) G) x y := by
  let P := Q.poset i hi
  rw [Q.says_iff h hi hi']
  refine and_congr_right fun hp ↦ ?_
  rw [α.forced_iff (relation P h.domain (apply_mem h.left hi'))
    (relation P h.domain (apply_mem h.right hi')) (constant P h.first) (constant P h.second) hp]
  refine forall₂_congr fun G hg ↦ ?_
  rw [interpret hg, interpret hg, val_check hg.one_mem, val_check hg.one_mem]

theorem event_code (α : Requirement.{u}) (hi' : i ∈ M.carrier) :
    Code (Q.poset i hi) {∅} (Q.event α S A B x y i) := by
  refine ⟨Q.event_mem α h _ hi', ?_, ?_⟩
  · intro z hz
    obtain ⟨p, -, t, ht, rfl, he⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨((Q.says_iff h hi hi').mp he).1, ht⟩
  intro p q t hqp he
  obtain ⟨-, ht, hh⟩ := pair_mem_pairSep.mp he
  refine pair_mem_pairSep.mpr ⟨Q.sub _ hi hqp.mem_left, ht,
    (Q.says_semantics h hi hi').mpr ⟨hqp.mem_left, fun G hg hq ↦ ?_⟩⟩
  exact ((Q.says_semantics h hi hi').mp hh).2 G hg (hg.upward hq hqp.mem_right hqp)

/-- The event reads exactly the given predicate on the two interpreted arrays. -/
theorem event_iff (hi' : i ∈ M.carrier) {G} (hg : IsGeneric (Q.poset i hi) G) :
    Happens (Q.event α S A B x y i) G ∅ ↔
      α.test (M.extend _ hg).carrier (eval S (apply A i) G) (eval S (apply B i) G) x y := by
  constructor
  · rintro ⟨p, hp, hv⟩
    exact ((Q.says_semantics h hi hi').mp (pair_mem_pairSep.mp hv).2.2).2 _ hg hp
  let P := Q.poset i hi
  have ht := α.truth (relation P h.domain (apply_mem h.left hi'))
    (relation P h.domain (apply_mem h.right hi')) (constant P h.first) (constant P h.second) hg
  rw [interpret hg, interpret hg, val_check hg.one_mem, val_check hg.one_mem] at ht
  intro hv
  obtain ⟨p, hp, hv⟩ := ht.mp hv
  exact ⟨_, hp, pair_mem_pairSep.mpr ⟨Q.sub _ hi (hg.subset hp),
    ZFSet.mem_singleton.mpr rfl, (Q.says_iff h hi hi').mpr ⟨hg.subset hp, hv⟩⟩⟩

end Semantics

end TopologyByExample.Forcing.ForcingFamily
