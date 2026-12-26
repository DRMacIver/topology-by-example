/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.MatchingCone
public import TopologyByExample.Forcing.Capture.Iteration.Basic.SeedOrder
public import TopologyByExample.Forcing.Boolean.Lottery.Selector

/-!
# A discrete coordinate

The values assigned to guide letters may be arbitrary minimal
conditions of a ground forcing. This includes the forcing selecting
one of a prescribed set of letters. After a guide has been fixed,
one can restore the letter after every further strengthening.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.Seed

open TransitiveModel CapturePatterns

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool}
  {P : ForcingPoset V} {X : ZFSet.{u}}

/-- All represented conditions are minimal up to equivalence. -/
def Discrete (S : Seed P wide) : Prop :=
  ∀ n ∈ letters V wide, ∀ q ∈ P.P, P.Le q (apply S.index n) → P.Le (apply S.index n) q

/-- A set of choices indexed by guide letters admits a discrete row. -/
theorem selector (hx : X ∈ V) (h : HasSurjectionIn V (letters V wide) X) :
    ∃ S : Seed (Lottery.selector hx) wide, S.Discrete ∧ S.Covers X := by
  obtain ⟨a, ha, hf, ho⟩ := h
  have hfn : ZFSet.IsFunc (letters V wide) (insert X X) a := by
    refine ⟨fun z hz ↦ ?_, hf.2⟩
    obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_insert_iff.mpr (.inr hx)⟩
  have covers : ∀ x ∈ X, ∃ n ∈ letters V wide, apply a n = x := by
    intro x hx
    obtain ⟨n, hn, he⟩ := ho _ hx
    exact ⟨n, hn, apply_eq_of_mem (isFunction_of_isFunc hf) he⟩
  have hd : ∀ p ∈ (Lottery.selector hx).P, ∃ n ∈ letters V wide,
      (Lottery.selector hx).Le (apply a n) p := by
    intro p hp
    rcases ZFSet.mem_insert_iff.mp hp with rfl | hp'
    · have hn : (∅ : ZFSet.{u}) ∈ letters V wide := by
        cases wide
        · exact ZFSet.omega_zero
        exact omega_subset_aleph1In ZFSet.omega_zero
      exact ⟨_, hn, (Lottery.selector hx).le_one _ (apply_mem_codomain hfn hn)⟩
    obtain ⟨n, hn, he⟩ := covers _ hp'
    exact ⟨n, hn, by rw [he]; exact .refl hp⟩
  refine ⟨⟨a, ha, hfn, hd⟩, ?_, covers⟩
  intro n hn q hq hl
  have he : q = apply a n := (Lottery.mem_order.mp hl).2.2.resolve_right fun he ↦
    ZFSet.mem_irrefl _ (he ▸ apply_mem_codomain hf hn)
  subst q
  exact .refl hq

/-- A nonempty countable set of choices suffices at both widths. A
singleton gives a redundant row with all guide indices available. -/
theorem selector_of_countable (hx : X ∈ V) {x : ZFSet.{u}} (hx' : x ∈ X)
    (hc : IsCountableIn V X) :
    ∃ S : Seed (Lottery.selector hx) wide, S.Discrete ∧ S.Covers X := by
  apply selector hx
  apply hasSurjectionIn_of_hasInjectionIn hx letters_mem hx'
  cases wide
  · exact hc
  exact hasInjectionIn_trans hx omega_mem aleph1In_mem hc
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

variable {M : CTM.{u}} {C : Plan M.carrier wide} {P : ForcingPoset M.carrier}
  {j f : ZFSet.{u}} {J : C.Iter f (insert j j)} {S : Seed P wide}

/-- Restore the chosen letter without changing the prefix. -/
theorem Discrete.atomic (h : S.Discrete) (hf : apply f j = S.row C j) :
    AtomicGuides J.prev J := by
  intro s hs
  obtain ⟨n, hn, hsn⟩ := hs.value J.last_mem (ZFSet.mem_irrefl _)
  have hξ := omega_subset_aleph1In (M := M.carrier) ZFSet.omega_zero
  let e := ZFSet.pair n ∅
  have he : e ∈ entries M.carrier wide := mem_entries.mpr ⟨hn, hξ⟩
  have h₀ := J.prev.mem_iff.mp J.prev.poset.one_mem_P
  have hv := h₀.push J.last_mem he
  refine ⟨_, J.mem_iff.mpr hv, push_cut h₀, push_matches h₀ J.last_mem hn hξ hsn, ?_⟩
  intro q hq
  have hu := (J.mem_iff.mp hq.mem_left).cut J.prev.mem
  have hr := hu.push J.last_mem he
  refine ⟨_, (S.last_iff J hf (J.mem_iff.mpr hr) hq.mem_left).mpr ?_, push_cut hu,
    push_matches hu J.last_mem hn hξ hsn⟩
  have hl := ((S.last_iff J hf hq.mem_left hq.mem_right).mp hq).2.2
  rw [S.read_of_mem hv (push_guide hn)] at hl
  rw [push_cut hu, S.read_of_mem hr (push_guide hn)]
  exact ⟨.refl (J.prev.mem_iff.mpr hu), fun _ ↦ push_dom,
    h _ hn _ (S.read_mem (J.mem_iff.mp hq.mem_left)) hl⟩

end TopologyByExample.Forcing.CaptureIteration.Plan.Seed
