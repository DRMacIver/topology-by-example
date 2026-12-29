/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Ideal

/-!
# Decreasing families of closed sets

Countable compactness turns inclusion of a closed intersection in an open
set into inclusion of a single member of the family. This applies both to
complements of exceptional sets and to closures of sets of possible centres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I v A G H : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A nonempty, countable, downward directed family of closed subsets. -/
structure Decreasing (V : Set ZFSet.{u}) [TransitiveModel V] (I v A : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The index set is in the model. -/
  mem : A ∈ V
  /-- The index set is countable. -/
  countable : IsCountableIn V A
  /-- The family has a member. -/
  nonempty : ∃ a, a ∈ A
  /-- The family is definable. -/
  defn : Definable2 V R
  /-- There is a common refinement for every pair of members. -/
  refine : ∀ a ∈ A, ∀ b ∈ A, ∃ c ∈ A, ∀ x, R c x → R a x ∧ R b x
  /-- Each complement is relatively open. -/
  closed : ∀ a ∈ A, ∀ x ∈ tuples V I, ¬ R a x →
    ∃ U ∈ opens V I v, x ∈ U ∧ ∀ y ∈ U, ¬ R a y

namespace Decreasing

variable (C : Decreasing V I v A R)
include C

theorem inter (S : System V I) (hv : v ∈ finSubsetsIn V I)
    (hn : ∀ a ∈ A, ∃ x ∈ tuples V I, R a x) :
    ∃ x ∈ tuples V I, ∀ a ∈ A, R a x := by
  apply S.compact (ctbl_finite S.mem hv) C.mem C.countable C.defn C.closed
  intro F hF
  have hd : ∃ a ∈ A, ∀ x, R a x → ∀ b ∈ F, R b x := by
    refine fin_induction C.mem hF
      (P := fun F ↦ ∃ a ∈ A, ∀ x, R a x → ∀ b ∈ F, R b x) ?_ ?_
    · obtain ⟨a, ha⟩ := C.nonempty
      exact ⟨a, ha, fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    intro a ha F _ ih
    obtain ⟨b, hb, h⟩ := ih
    obtain ⟨c, hc, hr⟩ := C.refine _ ha _ hb
    refine ⟨c, hc, fun x hx d hd ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hd with rfl | hd
    exacts [(hr _ hx).1, h _ (hr _ hx).2 d hd]
  obtain ⟨a, ha, h⟩ := hd
  obtain ⟨x, hx, hr⟩ := hn _ ha
  exact ⟨x, hx, h _ hr⟩

theorem thin (S : System V I) (hv : v ∈ finSubsetsIn V I) (hg : G ∈ opens V I v)
    (hh : H ∈ opens V I v)
    (hs : ∀ x ∈ closure V I v G, (∀ a ∈ A, R a x) → x ∈ H) :
    ∃ a ∈ A, ∀ x ∈ closure V I v G, R a x → x ∈ H := by
  have hvV := mem_of_mem_finSubsetsIn S.mem hv
  have hgV := ((mem_opens S.mem).mp hg).1
  have hH := ((mem_opens S.mem).mp hh).1
  have hG := closure_mem S.mem hvV hgV
  have hD : Decreasing V I v A (fun a x ↦ x ∈ closure V I v G ∧ R a x ∧ x ∉ H) := by
    have hR := C.defn
    refine ⟨C.mem, C.countable, C.nonempty, by zfdef [hR], ?_, ?_⟩
    · intro a ha b hb
      obtain ⟨c, hc, hr⟩ := C.refine _ ha _ hb
      exact ⟨c, hc, fun x h ↦ ⟨⟨h.1, (hr _ h.2.1).1, h.2.2⟩,
        ⟨h.1, (hr _ h.2.1).2, h.2.2⟩⟩⟩
    intro a ha x hx hn
    by_cases hxg : x ∈ closure V I v G
    · by_cases hxr : R a x
      · have hxh : x ∈ H := Classical.byContradiction fun h ↦ hn ⟨hxg, hxr, h⟩
        exact ⟨H, hh, hxh, fun _ h h' ↦ h'.2.2 h⟩
      obtain ⟨U, hu, hxu, h⟩ := C.closed _ ha _ hx hxr
      exact ⟨U, hu, hxu, fun _ h' h'' ↦ h _ h' h''.2.1⟩
    exact ⟨_, opens_compl_closure S.mem hvV hgV, ZFSet.mem_sdiff.mpr ⟨hx, hxg⟩,
      fun _ h h' ↦ (ZFSet.mem_sdiff.mp h).2 h'.1⟩
  by_contra hn
  push Not at hn
  obtain ⟨x, -, hx⟩ := hD.inter S hv fun a ha ↦ by
    obtain ⟨x, hx, hr, hh⟩ := hn _ ha
    exact ⟨x, (mem_closure.mp hx).1, hx, hr, hh⟩
  obtain ⟨a, ha⟩ := C.nonempty
  exact (hx _ ha).2.2 (hs x (hx _ ha).1 fun b hb ↦ (hx b hb).2.1)

end Decreasing

end TopologyByExample.Forcing.CompactPoints.Joint
