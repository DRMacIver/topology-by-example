/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Common
public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Search
public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Visible
public import TopologyByExample.Forcing.SplittingLimit.Limit.Setup

/-!
# Keeping the trace when choosing common names

A good trace lifts to the submodel in the first extension. In this extension,
visibility supplies the requisite common descent while keeping the trace good.
At a trivial stage we can just use the given name for the unique condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel TreePoset PPointLimit NoNewReals PointProduct PointProduct.Single

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {H J I D K : ZFSet.{u}}

/-- The induction hypotheses used in the successor step. -/
structure AtSuccessor (P : ForcingPoset M.carrier) (H J I D K : ZFSet.{u}) : Prop where
  system : System M.carrier H J
  table : I ∈ M.carrier
  instructions : Instructions M.carrier I H J
  domain : D ∈ M.carrier
  sub : P.P ⊆ D
  data : Equipped M.carrier H J D K
  many : Many P H J
  one : ∀ G (hG : IsGeneric P G), aleph1In (M.extend P hG).carrier = aleph1In M.carrier

namespace AtSuccessor

variable (s : AtSuccessor P H J I D K)
  {Q : ∀ G (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier}

theorem empty_common_keeping {T : ZFSet.{u}} {Y : ∀ G, IsGeneric P G → ZFSet.{u} → Prop}
    (h1 : ∀ G (hG : IsGeneric P G), aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (hq : ∀ G (hG : IsGeneric P G), ∀ p ∈ (Q G hG).P, p = ∅)
    (hskip : ∀ {C θ N g G p}, g ∈ T → NoNew P → Base P C θ K → MeetsDense P K g →
      ∀ h : Suits P K N g G, p ∈ names P K → val G p ∈ (Q G h.generic).P → Y G h.generic {p}) :
    CommonNamesKeeping P Q Eq K T Y := by
  refine common_of_cases_keeping (R := Eq) (K := K) (T := T) (Y := Y)
    (fun _ _ ↦ False) h1 (fun G hG ↦ .inr (hq G hG))
    (fun t n k m h _ p q ↦ hskip t n k m h p q) ?_
  intro C θ β N L g G p ht hn hK hN hL hKN hKL hNL hm h hU hP ho hf
  exact hf.elim

theorem empty_common
    (h1 : ∀ G (hG : IsGeneric P G), aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (hq : ∀ G (hG : IsGeneric P G), ∀ p ∈ (Q G hG).P, p = ∅) :
    CommonNamesWith P Q Eq := by
  exact common_of_every_trace fun K T ↦ empty_common_keeping (K := K) (T := T)
    (Y := fun _ _ _ ↦ True) h1 hq (by intros; trivial)

include s

theorem initial {C θ N g G} (ht : g ∈ goodTraces M.carrier H J K) (hn : NoNew P)
    (hK : Base P C θ K) (hm : MeetsDense P K g) (h : Suits P K N g G) :
    Good (M.extend P h.generic).carrier H J (genericSubmodel P K G) {∅} := by
  obtain ⟨hg, he⟩ := (mem_goodTraces hK.model.elem.1).mp ht
  exact he.extend h.generic hK h.first ⟨subset_genericExtension _ h.generic.one_mem,
    s.one _ h.generic, hn _ h.generic⟩ s.domain s.sub s.data.names s.system.reg hg.1 h.sub hm

theorem skip {C θ N g G p} (ht : g ∈ goodTraces M.carrier H J K) (hn : NoNew P)
    (hK : Base P C θ K) (hm : MeetsDense P K g) (h : Suits P K N g G)
    (htriv : ∀ q ∈ (Q G h.generic).P, q = ∅)
    (_ : p ∈ names P K) (hpQ : val G p ∈ (Q G h.generic).P) :
    SplittingLimit.Keeps H J K h.generic (Q G h.generic) {p} := by
  have he : generatedTrace (Q G h.generic) (genericSubmodel P K G) G {p} = {∅} := by
    ext q
    rw [generatedTrace, ZFSet.mem_sep, ZFSet.mem_singleton]
    constructor
    · rintro ⟨-, x, -, hl⟩
      exact htriv q hl.mem_right
    rintro rfl
    refine ⟨hK.sub h.generic (ZFSet.mem_inter.mp
      (subset_height hK.model hK.P_mem ZFSet.omega_zero)).1,
      p, ZFSet.mem_singleton.mpr rfl, ?_⟩
    exact (htriv _ hpQ) ▸ (show (Q G h.generic).Le (val G p) (val G p) from .refl hpQ)
  unfold SplittingLimit.Keeps
  rw [he]
  exact s.initial ht hn hK hm h

theorem trivial (hq : ∀ G (hG : IsGeneric P G), ∀ p ∈ (Q G hG).P, p = ∅) :
    CommonNamesKeeping P Q Eq K (goodTraces M.carrier H J K)
      (fun G hG ↦ SplittingLimit.Keeps H J K hG (Q G hG)) := by
  exact empty_common_keeping (K := K) (T := goodTraces M.carrier H J K)
    (Y := fun G hG ↦ SplittingLimit.Keeps H J K hG (Q G hG)) s.one hq
    (fun t n k m h p q ↦ s.skip (Q := Q) t n k m h (hq _ h.generic) p q)

theorem common (hq : ∀ G (hG : IsGeneric P G), Eligible (M.extend P hG) (Q G hG)) :
    CommonNamesKeeping P Q (· ∈ ·) K (goodTraces M.carrier H J K)
      (fun G hG ↦ SplittingLimit.Keeps H J K hG (Q G hG)) := by
  refine common_keeping (K := K) (T := goodTraces M.carrier H J K)
    (Y := fun G hG ↦ SplittingLimit.Keeps H J K hG (Q G hG)) s.one hq
    (fun t n k m h e p q ↦ s.skip (Q := Q) t n k m h e p q) ?_
  intro C θ N g G p E σ b L ht hn hK hm h V U R A hM hP ho hE he hN hn' ha hs hi hL hl hc hp hpQ
  have e : Extension M.carrier V :=
    ⟨subset_genericExtension _ h.generic.one_mem, s.one _ h.generic, hn _ h.generic⟩
  have hd := s.data.toHasData.extend s.system e (N := U) (fun _ hx ↦ hK.sub h.generic hx)
  have hcount : IsCountableIn V (names P K) := isCountableIn_of_subset hE.names
    (e.sub hK.model.elem.1) (fun _ hx ↦ (mem_names.mp hx).1) (e.countable hK.model.elem.2.1)
  have step : AtPoint A H J θ U N L σ b (names P K) E :=
    ⟨e.system s.system, hd, hM, hP, ho, hE, hcount, hN, hn', hs, hi, hL, hl, hc⟩
  have hiV := e.instructions s.table s.system.reg s.instructions
  have hrV := s.many.rich h.generic e s.system.mem s.system.reg
  exact step.run ha he (s.initial ht hn hK hm h)
    (fun R hR _ hq hqK ↦ AtPoint.visible A (step.frame R hR) hrV hiV hq hqK) hiV hp hpQ

end AtSuccessor

end TopologyByExample.Forcing.SplittingLimit
