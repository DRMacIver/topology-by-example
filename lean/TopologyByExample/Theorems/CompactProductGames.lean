/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RetractGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Compact cover games on products with a compact factor

If `X` is compact, each open `k`-cover of `X × Y` gives an open `k`-cover of `Y`, whose members
are the sets of points `y` with `X × {y}` in a given member. So the compact cover games on `X × Y`
can be played on `Y`. Conversely, factors of a strongly Choquet product are retracts of it, and so
they are strongly Choquet.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CompactProduct

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {r : Size} {m : Memory}

private theorem sim [CompactSpace X] (U : Set (Set (X × Y))) (hU : Legal .compact U) :
    ∃ V : Set (Set Y), Legal .compact V ∧ ∃ ρ : Set Y → Set (X × Y), MapsTo ρ V U ∧
      ∀ s, Kind.compact.target s → ∀ v ∈ V, Prod.snd '' s ⊆ v → s ⊆ ρ v := by
  let t (u : Set (X × Y)) : Set Y := {y | ∀ x, (x, y) ∈ u}
  have ht {u : Set (X × Y)} (hu : IsOpen u) : IsOpen (t u) := by
    have h := isClosedMap_snd_of_compactSpace (X := X) (Y := Y) _ hu.isClosed_compl
    convert h.isOpen_compl using 1
    ext y
    simp [t]
  have key (v : Set Y) (hv : v ∈ t '' U) : ∃ u ∈ U, t u = v := hv
  choose! ρ hρ hρt using key
  refine ⟨t '' U, ⟨hU.1.image _, ?_, fun hk ⟨u, hu, he⟩ ↦ hU.2.2.1 hk ?_, fun K hK ↦ ?_⟩, ρ, hρ,
    fun s _ v hv hs p hp ↦ ?_⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact ht (hU.2.1 u hu)
  · have : u = univ := eq_univ_of_forall fun p ↦ (he ▸ mem_univ p.2 : p.2 ∈ t u) p.1
    exact this ▸ hu
  · obtain ⟨u, hu, hs⟩ := hU.2.2.2 (univ ×ˢ K) (isCompact_univ.prod hK)
    exact ⟨_, mem_image_of_mem _ hu, fun y hy x ↦ hs ⟨trivial, hy⟩⟩
  · have h : p.2 ∈ t (ρ v) := (hρt v hv).symm ▸ hs (mem_image_of_mem _ hp)
    exact h p.1

/-- Winning strategies for compact covers pass to products with a compact factor. -/
theorem wins_right [CompactSpace X] (h : Wins .compact r m Y) : Wins .compact r m (X × Y) :=
  h.simulate (image Prod.snd) (fun _ ↦ Kind.target_image continuous_snd) sim

/-- Countable subcovers of compact covers pass to products with a compact factor. -/
theorem countable_right [CompactSpace X] (h : CountableSubcover .compact Y) :
    CountableSubcover .compact (X × Y) :=
  h.simulate (image Prod.snd) (fun _ ↦ Kind.target_image continuous_snd) sim

/-- The same with the compact factor on the right. -/
theorem wins_left [CompactSpace Y] (h : Wins .compact r m X) : Wins .compact r m (X × Y) :=
  (wins_iff (Homeomorph.prodComm Y X)).mp (wins_right h)

/-- The same with the compact factor on the right. -/
theorem countable_left [CompactSpace Y] (h : CountableSubcover .compact X) :
    CountableSubcover .compact (X × Y) :=
  (countableSubcover_iff (Homeomorph.prodComm Y X)).mp (countable_right h)

/-- Factors of a strongly Choquet product of nonempty spaces are strongly Choquet. -/
theorem stronglyChoquet_factors [Nonempty X] [Nonempty Y] (h : StronglyChoquetSpace (X × Y)) :
    StronglyChoquetSpace X ∧ StronglyChoquetSpace Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact ⟨.of_retract (i := fun a ↦ (a, y)) (p := Prod.fst) (by fun_prop) continuous_fst fun _ ↦ rfl,
    .of_retract (i := fun b ↦ (x, b)) (p := Prod.snd) (by fun_prop) continuous_snd fun _ ↦ rfl⟩

end TopologyByExample.CompactProduct
