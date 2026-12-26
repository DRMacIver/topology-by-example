/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SouslinDowker.Topology
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Theorems.Disconnectedness

/-!
# Cardinality and scatteredness

There are countably many points through each level. Every subset has an isolated
point at the least available stage of the construction. Successor levels supply
uncountably many isolated points of the space itself.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.SouslinDowker

open Cardinal TopologicalSpace

namespace Point

variable {T : Tree}

/-- The stack of copies of a splitting Souslin tree has cardinality `ℵ₁`. -/
theorem cardinality (T : Tree) : #(Point T) = ℵ₁ := by
  have hcard : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  have hsurj : Function.Surjective (@ht T) := by
    intro a
    obtain ⟨x, hx⟩ := T.onto a
    exact ⟨⟨x, 0⟩, hx⟩
  refine le_antisymm ?_ (hcard.ge.trans (mk_le_of_surjective hsurj))
  let L (a : OmegaOne) := {p : Point T | p.ht ≤ a}
  have he : ⋃ a, L a = Set.univ := eq_univ_of_forall fun p ↦
    mem_iUnion.mpr ⟨p.ht, show p.ht ≤ p.ht from le_rfl⟩
  have hb : (⨆ a, #(L a)) ≤ ℵ₀ :=
    ciSup_le fun a ↦ mk_le_aleph0_iff.mpr (countable_initial a)
  have hu := mk_iUnion_le L
  rw [he, mk_univ, hcard] at hu
  exact hu.trans ((mul_le_mul' le_rfl hb).trans_eq (mul_aleph0_eq aleph0_lt_aleph_one.le))

instance : ScatteredSpace (Point T) := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs ↦ ?_
  obtain ⟨p, hp, hm⟩ := before_wf.has_min s hs
  refine ⟨p, hp, _, basic_mem p 0, fun q hq ↦ ?_⟩
  exact ((valid p).bounds hq.1).1.resolve_right (hm q hq.2)

/-- Every successor level consists of isolated points. -/
theorem isolated_successor {p : Point T} {a : OmegaOne} (he : p.ht = succ a) :
    IsOpen ({p} : Set (Point T)) := by
  have hn : ¬IsSuccLimit p.ht := he.symm ▸ not_isSuccLimit_succ a
  exact (valid p).isolated hn ▸ (clopen_basic p 0).isOpen

/-- The countable chain condition fails even for families of isolated points. -/
theorem not_countableChainCondition (T : Tree) :
    ¬∀ S : Set (Set (Point T)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  choose x hx using fun a ↦ T.onto (succ a)
  let p := fun a ↦ (⟨x a, 0⟩ : Point T)
  have hi : Function.Injective p := fun a b he ↦ succ_injective
    ((hx a).symm.trans ((congrArg ht he).trans (hx b)))
  have hs : Function.Injective (fun a ↦ ({p a} : Set (Point T))) :=
    fun _ _ e ↦ hi (singleton_injective e)
  apply not_countable_univ (α := OmegaOne)
  apply countable_of_injective_of_countable_image hs.injOn
  rw [image_univ]
  refine h _ ?_ ?_
  · rintro _ ⟨a, rfl⟩
    exact ⟨isolated_successor (hx a), singleton_nonempty _⟩
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
    exact disjoint_singleton.mpr (fun e ↦ hab (congrArg (fun p ↦ ({p} : Set (Point T))) e))

end Point

end TopologyByExample.SouslinDowker
