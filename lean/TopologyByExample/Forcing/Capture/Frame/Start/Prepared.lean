/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Start.Setup
public import TopologyByExample.Forcing.Capture.Frame.Patterns.NoNew
public import TopologyByExample.Forcing.CoherentTree.Iteration

/-!
# Preservation by the coherent preparation and its patterns

The preparation preserves countable subsets of old sets. Its pattern
orders share this property and remain ccc in product with each original
ccc order. This is enough to keep all of the initial trace properties
after either one or both forcings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStart

open TransitiveModel CaptureVertices CaptureTraces
open PartitionForcing
open Capture.Trace (Budget Alphabet)

open CapturePatterns

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {M : CTM.{u}} {X D E : ZFSet.{u}} {G H : Set ZFSet.{u}}

/-- A ccc product has ccc right factor. -/
theorem right_ccc {P Q : ForcingPoset V} (h : HasCCC V (prodPoset P Q)) :
    HasCCC V Q := by
  intro A ha hh
  have hb := prod_mem (singleton_mem P.one_mem) ha
  have hc : IsCountableIn V (ZFSet.prod {P.one} A) := by
    refine h _ hb ⟨?_, ?_⟩
    · intro y hy
      obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain rfl := ZFSet.mem_singleton.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hh.1 hq⟩
    intro y hy z hz hn he
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hy
    obtain ⟨p', hp', q', hq', rfl⟩ := ZFSet.mem_prod.mp hz
    obtain rfl := ZFSet.mem_singleton.mp hp
    obtain rfl := ZFSet.mem_singleton.mp hp'
    obtain ⟨r, hr, h₁, h₂⟩ := he
    obtain ⟨u, -, v, hv, rfl⟩ := ZFSet.mem_prod.mp hr
    exact hh.2 _ hq _ hq' (fun he ↦ hn (he ▸ rfl))
      ⟨_, hv, (prodPoset_le_iff.mp h₁).2, (prodPoset_le_iff.mp h₂).2⟩
  exact isCountableIn_of_subset ha (ran_mem hb)
    (fun _ h ↦ mem_ran.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, h⟩⟩)
    (isCountableIn_ran_of_isCountableIn hb hc)

/-- Convert the forcing property to a comparison of the two models. -/
theorem fixed_of_noNew {P : ForcingPoset M.carrier} (hn : NoNewReals.NoNew P)
    (hG : IsGeneric P G) : FixedCounts M.carrier (M.extend _ hG).carrier :=
  ⟨subset_genericExtension _ hG.one_mem, hn _ hG⟩

variable {hD : D ∈ M.carrier} (hG : IsGeneric (prep hD) G)

/-- The preparation does not add countable subsets of ground sets. -/
theorem prep_fixed : FixedCounts M.carrier (M.extend _ hG).carrier :=
  fixed_of_noNew (CapturePatterns.noNew hD) hG

/-- The preparation preserves all ccc orders. -/
theorem prep_thin (P : ForcingPoset M.carrier) (hp : HasCCC M.carrier P) :
    ThinIn (M.extend _ hG).carrier P :=
  fun _ ha hs h ↦ right_ccc (poset_prod_ccc hG (empty_mem _) hp) _ ha ⟨hs, h⟩

/-- All initial trace properties hold in the prepared model. -/
theorem Setup.prepared (s : Setup M.carrier X) : Setup (M.extend _ hG).carrier X :=
  s.lift (prep_fixed hG) (prep_thin hG)

variable {hE : E ∈ (M.extend _ hG).carrier} (hH : IsGeneric ((generic_system hG).poset hE) H)

/-- The two forcings together preserve countable subsets of old sets. -/
theorem patterns_fixed :
    FixedCounts M.carrier ((M.extend _ hG).extend _ hH).carrier :=
  (prep_fixed hG).transitive (fixed_of_noNew (poset_noNew hG hE) hH)

/-- The two forcings together preserve the ccc of every ground ccc order. -/
theorem patterns_thin (P : ForcingPoset M.carrier) (hp : HasCCC M.carrier P) :
    ThinIn ((M.extend _ hG).extend _ hH).carrier P :=
  thinIn_of_prod_hasCCC (poset_ccc hG hE)
    (CoherentTree.prod_hasCCC_comm (poset_prod_ccc hG hE hp)) hH

/-- All initial trace properties hold after adding the generic patterns. -/
theorem Setup.patterns (s : Setup M.carrier X) :
    Setup ((M.extend _ hG).extend _ hH).carrier X :=
  s.lift (patterns_fixed hG hH) (patterns_thin hG hH)

/-- The alphabet bounds may also be taken in the prepared model. -/
theorem Setup.patterns_localizes (s : Setup M.carrier X) :
    Localizes (M.extend _ hG).carrier ((M.extend _ hG).extend _ hH).carrier X :=
  (fixed_of_noNew (poset_noNew hG hE) hH).localizes (s.prepared hG).mem
    (s.prepared hG).localizes

end TopologyByExample.Forcing.CaptureStart
