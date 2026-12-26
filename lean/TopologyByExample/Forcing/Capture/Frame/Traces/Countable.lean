/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Compress
public import TopologyByExample.Forcing.Capture.Frame.Traces.Predense
public import TopologyByExample.Forcing.Capture.Frame.Traces.Eventual
public import TopologyByExample.Forcing.Capture.Frame.Events.Indexed

/-!
# From a positive set of words to all words

Suppose each positive Borel set admits a positive part on which the
word is localized by one ground list. The trace chain condition gives
countably many ground lists covering all tuples, using induction on the
arity to remove exceptions. Ordinary ccc puts them inside a countable
ground family, so one may merge the lists in the ground model itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureEvents PartitionForcing
open CaptureVertices (def_app app_mem Distinct)
open Capture.Trace (Alphabet Budget)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {X m Y H F : ZFSet.{u}} {r c : ℕ → ℕ}

/-- A dense supply of old lists at a smaller budget yields one old list
for all tuples at the given budget. -/
theorem TraceCCC.ground_list (hc : HasCCC M.carrier P) (hg : IsGeneric P G)
    (ht : TraceCCC (M.extend _ hg).carrier X) (hx : X ∈ M.carrier)
    (ha : Alphabet M.carrier Y H) (hr : Budget M.carrier r) (hb : ∀ n, r n ^ 4 ≤ c n)
    (dense : ∀ m ∈ ZFSet.omega.{u}, ∀ F, Words (M.extend _ hg).carrier X m Y H F →
      ∀ B ∈ borel (M.extend _ hg).carrier X m, Positive (M.extend _ hg).carrier X m B →
        ∃ S, Slim M.carrier Y r S ∧ Positive (M.extend _ hg).carrier X m
          (ZFSet.sep (fun t ↦ t ∈ B ∧ EventuallyIn (apply F t) S)
            (tuples (M.extend _ hg).carrier X m)))
    (hm : m ∈ ZFSet.omega) (hf : Words (M.extend _ hg).carrier X m Y H F) :
    ∃ L, Slim M.carrier Y c L ∧ Tracks (tuples (M.extend _ hg).carrier X m) F L := by
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨γ, hγ⟩ := hr.code
  have hs := slaloms_mem ha.values hγ
  have late (m) (hm : m ∈ ZFSet.omega) F (hf : Words (M.extend _ hg).carrier X m Y H F) :
      ∃ L ∈ (M.extend _ hg).carrier, L ⊆ slaloms M.carrier Y r ∧
        IsCountableIn (M.extend _ hg).carrier L ∧
        ∃ D ∈ (M.extend _ hg).carrier, D ⊆ X ∧ IsCountableIn (M.extend _ hg).carrier D ∧
          ∀ t ∈ tuples (M.extend _ hg).carrier X m, Distinct m t → CaptureVertices.Avoids m t D →
            ∃ S ∈ L, EventuallyIn (apply F t) S := by
    have hF := hf.mem
    have hd : Definable2 (M.extend _ hg).carrier fun t S ↦ EventuallyIn (apply F t) S := by
      zfdef [def_app, app_mem, def_eventuallyIn]
    refine ht.countable_cover (hv hx) hm (hv hs) hd
      (fun _ hS ↦ hf.test_eventuallyIn (hv hx) hm hv ha (hv (trans hs hS))) ?_
    intro B hB hpos
    obtain ⟨S, hS, hS'⟩ := dense _ hm _ hf _ hB hpos
    exact ⟨_, (mem_slaloms ha.values).mpr hS, hS'⟩
  obtain ⟨L, hL, hsub, hcnt, h⟩ := cover_of_late (hv hx) (hv ha.values) (hv hs)
    def_eventuallyIn late hm _ hf
  obtain ⟨K, hK, hsub', hcnt', hLK⟩ := cover hc hg hs hL hsub hcnt
  obtain ⟨D, hD, hD'⟩ := merge ha.values hK hcnt' hsub' hγ hr.grows hr.one hb
  refine ⟨_, hD, fun t ht ↦ ?_⟩
  obtain ⟨S, hS, hS'⟩ := h _ ht
  exact ((hD' _ (hLK hS)).and hS').mono fun _ hn ↦ hn.1 hn.2

end TopologyByExample.Forcing.CaptureTraces
