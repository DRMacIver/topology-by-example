/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.CaptureWords.Scan

/-!
# A common bound for all successive readings

Use exact localization at each earlier cut. Once the lists have
been merged and the finite exceptions corrected, one condition
for a given tuple enforces all the successive comparisons.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureStart
open CaptureLists (Names)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph countable_range)
open PartitionForcing

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {N : Set ZFSet.{u}} [TransitiveModel N] {c h : ℕ → ℕ}

/-- Exact bounds on segments with a given upper endpoint. -/
def Segments (J : C.Iter f j) (X : ZFSet.{u}) :=
  ∀ i, ∀ I : C.Iter f i, i ⊆ j → Strong I J X

/-- Localize all the changes between consecutive projected words
with just one ground list. -/
theorem Scan.bound (B : C.Built R Z d f j) (I : C.Iter f i)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) (h : Cuts M.carrier i j x)
    (hn : FixedCounts M.carrier N) (hs : s ∈ N) (hp : C.Pattern i s)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (ha : Alphabet M.carrier Y H)
    (he : Names B.iter.poset X m H E) (hw : Scan B.iter h s X m H E W)
    (ih : ∀ k, ∀ hk : k ∈ j, Segments (B.iter.stage _ hk) X) (hb : Budget M.carrier c) :
    ∃ L, Slim M.carrier Y c L ∧ ∀ n, ∀ hₙ : n ∈ ZFSet.omega,
      Along B.iter h s (tuples M.carrier X m) H W L n hₙ := by
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  have hpat : ∀ n ∈ ZFSet.omega, C.Pattern (apply x n) s :=
    fun _ hn' ↦ hp.tail I.mem (trans B.iter.mem (h.inside _ hn')) (h.lower hn')
  have hproj := fun n hₙ ↦ between B (B.iter.stage _ (h.inside n hₙ))
    (B.iter.stage _ (h.inside _ (next_nat hₙ))) (h.step _ hₙ)
    (B.iter.ord.isTransitive _ (h.inside _ (next_nat hₙ))) hc (hpat _ hₙ)
    hx hm he (hw.reads _ hₙ) (hw.reads _ (next_nat hₙ))
  obtain ⟨L, hl, he'⟩ := along_merge B.iter h hn hs hT hw.mem ha hb fun b hb' n hₙ ↦
    ih _ (h.inside _ (next_nat hₙ)) _ (B.iter.stage _ (h.inside _ hₙ)) (h.step _ hₙ)
      N hn s hs (hpat _ hₙ) m hm b hb' Y H ha _ (hw.reads _ (next_nat hₙ)).names _ (hproj n hₙ)
  refine ⟨L, hl, fun n hₙ ↦ ?_⟩
  obtain ⟨D, hd, hex⟩ := he' _ hₙ
  exact Exact.correct (B.stage _ (h.inside _ (next_nat hₙ))) (B.iter.stage _ (h.inside _ hₙ))
    (h.step _ hₙ) hc (hpat _ hₙ) hx hm ha.mem (hw.reads _ (next_nat hₙ)).names
    (hproj _ hₙ) hl.mem hd hex

/-- Select the witnessing conditions on every segment and combine
them, for a fixed tuple. -/
theorem combine (J : C.Iter f j) (h : Cuts M.carrier i j x)
    (hn : FixedCounts M.carrier N) (hs : s ∈ N) (hp : C.Pattern i s)
    (ht : T ∈ M.carrier) (hw : W ∈ M.carrier) (hh : H ∈ M.carrier)
    (hl : L ∈ M.carrier) (ht' : t ∈ T)
    (ha : ∀ n, ∀ hₙ : n ∈ ZFSet.omega, Along J h s T H W L n hₙ) :
    ∃ p ∈ J.poset.P, restrict p i = ∅ ∧ Matches i j s p ∧
      ∀ n, ∀ hₙ : n ∈ ZFSet.omega, ∃ q ∈ C.pool (apply x (insert n n)), J.poset.Le p q ∧
        Safe (J.stage _ (h.inside _ hₙ)) (J.stage _ (h.inside _ (next_nat hₙ))) H
          (apply W (insert n n)) (apply W n) L t q := by
  have hL := hn.sub hl
  have hT := hn.sub (trans ht ht')
  have hd : Definable2 N fun n p ↦ Accepts C f T H x W {L} s n L t p := by
    bookdef [def_accepts C J.book ht hh h.mem hw (singleton_mem hl) hn.sub hs]
  have hl' : L ∈ ({L} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  obtain ⟨U, hu, hf, hv⟩ := old_selector hn omega_mem isCountableIn_omega C.reservoir_mem hd
    fun n hₙ ↦ (along_iff J h hₙ hl').mp (ha _ hₙ) _ ht'
  have hc := fun n hₙ ↦ (accepts_iff (J.stage _ (h.inside _ hₙ))
    (J.stage _ (h.inside _ (next_nat hₙ))) hₙ hl' ht').mp (hv n hₙ)
  obtain ⟨p, hp', he, hm, hpq⟩ := unite J h hp hu hf fun n hₙ ↦
    ⟨mem_pool.mp (hc n hₙ).1, (hc n hₙ).2.1, (hc n hₙ).2.2.1⟩
  exact ⟨_, hp', he, hm, fun n hₙ ↦ ⟨_, (hc n hₙ).1, hpq _ hₙ, (hc n hₙ).2.2.2⟩⟩

end TopologyByExample.Forcing.CaptureWords
