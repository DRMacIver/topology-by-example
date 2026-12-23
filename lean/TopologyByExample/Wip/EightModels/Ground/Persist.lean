/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CountablyClosedForcing
public import TopologyByExample.Wip.EightModels.Ground.LocalizeGround
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Persistence under countably closed forcing

Let `N` be a transitive model which contains the model `V` and has no new sequences of length `ω` of
elements of members of `V`. Then `N` and `V` have the same reals, and `N` has no new Borel tests on
a set of reals of `V`. So the section property and localization for a set of points pass from `V`
to `N`. This applies to generic extensions by countably closed posets.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel PartitionForcing PartitionTight RandomGuess IndependentSplitting

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N] {Y P : ZFSet.{u}} {S : Set ℕ}

/-- The model `N` contains `V` and has no new sequences of length `ω` of elements of members of
`V`. -/
structure NoNewSeqs (V N : Set ZFSet.{u}) : Prop where
  sub : V ⊆ N
  mem : ∀ a ∈ V, ∀ f ∈ N, ZFSet.IsFunc ZFSet.omega a f → f ∈ V

/-- A countably closed poset adds no new sequences. -/
theorem noNewSeqs_extend (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hc : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    NoNewSeqs M.carrier (M.extend poset hG).carrier := by
  have hsub : M.carrier ⊆ (M.extend poset hG).carrier :=
    fun _ h ↦ subset_genericExtension poset hG.one_mem h
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  exact ⟨hsub, fun a ha f hf hff ↦ countablyClosed_no_new_funs_omega M poset hc hG ha f
    ((mem_funsIn omega_mem (hsub ha)).mpr ⟨hf, hff⟩)⟩

namespace NoNewSeqs

variable (h : NoNewSeqs V N)

include h

/-- There are no new reals. -/
theorem reals_eq : reals N = reals V := by
  refine Set.Subset.antisymm (fun S (hS : natSet S ∈ N) ↦ ?_) fun S hS ↦ h.sub hS
  have hω := omega_mem (M := N)
  -- the characteristic function
  let R (n b : ZFSet.{u}) : Prop := (n ∈ natSet S ∧ b = zfNat 1) ∨ (n ∉ natSet S ∧ b = zfNat 0)
  have h0 : zfNat.{u} 0 ∈ N := trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ N := trans omega_mem (zfNat_mem_omega 1)
  have hf := pairSep_mem (P := R) (by zfdef) hω hω
  have hfV := h.mem _ omega_mem _ hf ⟨fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, fun n hn ↦ by
    classical
    refine ⟨if n ∈ natSet S then zfNat 1 else zfNat 0,
      ZFSet.mem_pairSep.mpr ⟨n, hn, _, ?_, rfl, ?_⟩, fun b hb ↦ ?_⟩
    · split_ifs <;> exact zfNat_mem_omega _
    · by_cases hS : n ∈ natSet S <;> simp [R, hS]
    · obtain ⟨a, -, b', -, he, hR⟩ := ZFSet.mem_pairSep.mp hb
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rcases hR with ⟨hS, rfl⟩ | ⟨hS, rfl⟩ <;> simp [hS]⟩
  have h1' : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hs := sep_mem_of_definable (M := V)
    (P := fun n ↦ ZFSet.pair n (zfNat 1) ∈ ZFSet.pairSep R ZFSet.omega ZFSet.omega) (by zfdef)
    omega_mem
  change natSet S ∈ V
  convert hs using 1
  ext n
  constructor
  · intro hn
    have hω := natSet_subset S hn
    exact ZFSet.mem_sep.mpr ⟨hω, ZFSet.mem_pairSep.mpr
      ⟨n, hω, _, zfNat_mem_omega 1, rfl, .inl ⟨hn, rfl⟩⟩⟩
  · intro hn
    obtain ⟨a, -, b, -, he, hR⟩ := ZFSet.mem_pairSep.mp (ZFSet.mem_sep.mp hn).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rcases hR with ⟨hn, -⟩ | ⟨-, h⟩
    · exact hn
    · exact absurd (zfNat_injective h) one_ne_zero

theorem isSpace (hP : IsSpace V P) : IsSpace N P :=
  ⟨h.sub hP.mem, fun _ hx ↦
    let ⟨h₁, h₂⟩ := (mem_powersetIn omega_mem).mp (hP.sub hx)
    (mem_powersetIn omega_mem).mpr ⟨h.sub h₁, h₂⟩⟩

/-- There are no new Borel sets. -/
theorem borelIn_subset (hY : Y ∈ V) : borelIn N Y ⊆ borelIn V Y := by
  intro A hA
  have hb := borelIn_mem hY
  refine (ZFSet.mem_sep.mp hA).2 _ (h.sub hb) (fun B hB ↦ ?_) ⟨fun k hk ↦ ?_, fun B hB ↦ ?_,
    fun f hf hff ↦ ?_⟩
  · have := mem_of_mem_borelIn hY hB
    exact (mem_powersetIn (h.sub hY)).mpr ⟨h.sub this.1, this.2⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨_, basic_mem_borelIn hY k, fun z hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)⟩
  · exact ⟨_, compl_mem_borelIn hY hB, fun z hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)⟩
  · exact ⟨_, union_mem_borelIn hY (h.mem _ hb f hf hff) hff,
      fun z hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)⟩

/-- There are no new tests. -/
theorem tests_subset (hP : IsSpace V P) : Tests N P ⊆ Tests V P :=
  fun _ ⟨B, hB, hR⟩ ↦ ⟨B, h.borelIn_subset hP.tspace.mem hB, hR⟩

/-- **The section property persists.** -/
theorem sectionProperty (hP : IsSpace V P) (hs : SectionProperty V P) : SectionProperty N P :=
  fun R hR ↦
    let ⟨d, ⟨D, hD, hd⟩, h'⟩ := hs R (h.tests_subset hP hR)
    ⟨d, ⟨D, h.sub hD, hd⟩, h'⟩

/-- **Localization persists.** -/
theorem localizes (hP : IsSpace V P) {b : ℕ → ℕ → ℕ} {c : ℕ → ℕ} (hl : Localizes V V P b c) :
    Localizes V N P b c :=
  fun R hR ↦ hl R (h.tests_subset hP hR)

end NoNewSeqs

namespace IsSystem

variable {ι r : ZFSet.{u}} {G U : ZFSet.{u} → Set ℕ} (H : IsSystem V ι r G U)

include H

/-- The Borel tests of a model without new sequences form a class of tests. -/
theorem testClass_of_noNewSeqs (h : NoNewSeqs V N) :
    TopologyByExample.EightModels.Trees.TestClass (Tests N (points V U)) (Seqs N (points V U)) :=
  EightModels.testClass (h.isSpace H.isSpace_points)
    (h.sectionProperty H.isSpace_points H.sectionProperty)

/-- Localization for the Borel tests of a model without new sequences. -/
theorem localizes_of_noNewSeqs (h : NoNewSeqs V N) {b : ℕ → ℕ → ℕ} {c : ℕ → ℕ}
    {γ : ZFSet.{u}} (hc : Width V c γ) (hg : Grows c) : Localizes V N (points V U) b c :=
  h.localizes H.isSpace_points (H.localizes hc hg)

end IsSystem

end TopologyByExample.Forcing.EightModels
