/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCantorHomeomorphState

/-!
# Countable relative back-and-forth for Cantor spaces

Every stage includes a source clopen, a target clopen, a source dense-set point,
and a target dense-set point. The directed union yields an exhaustive clopen
correspondence and hence a homeomorphism extending the compact partial matching.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.ClopenPatterns

namespace TopologyByExample.Conj5CantorHomeomorph

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
  [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [PerfectSpace X] [PerfectSpace Y]

namespace MatchingState

/-- One stage satisfies one clopen and one dense-set-point requirement on each side. -/
theorem exists_extend {D : Set X} {E : Set Y} (hD : Dense D) (hE : Dense E)
    (s : MatchingState D E) (U : Clopens X) (V : Clopens Y)
    {x : X} (hx : x ∈ D) {y : Y} (hy : y ∈ E) :
    ∃ t : MatchingState D E, s.pairs ⊆ t.pairs ∧ s.graph ⊆ t.graph ∧
      (∃ W, (U, W) ∈ t.pairs) ∧ (∃ W, (W, V) ∈ t.pairs) ∧
      x ∈ Prod.fst '' t.graph ∧ y ∈ Prod.snd '' t.graph := by
  obtain ⟨a, hsa, hag, Wa, hWa⟩ := s.extend_left_clopen U
  obtain ⟨b, hab, hbg, Wb, hWb⟩ := a.extend_right_clopen V
  obtain ⟨c, hcp, hbc, hxc⟩ := b.extend_left_point hE hx
  obtain ⟨d, hdp, hcd, hyd⟩ := c.extend_right_point hD hy
  refine ⟨d, ?_, ?_, ?_, ?_, image_mono hcd hxc, hyd⟩
  · rw [hdp, hcp]
    exact hsa.trans hab
  · rw [← hag, ← hbg]
    exact hbc.trans hcd
  · refine ⟨Wa, ?_⟩
    rw [hdp, hcp]
    exact hab hWa
  · exact ⟨Wb, by simpa [hdp, hcp] using hWb⟩

end MatchingState

/-- Extend a compact partial matching to a homeomorphism matching the countable dense sets. -/
theorem exists_homeomorph_of_matchingState [Nonempty X] [Nonempty Y]
    [SecondCountableTopology X] [SecondCountableTopology Y]
    {D : Set X} {E : Set Y} (hD : Dense D) (hDc : D.Countable)
    (hE : Dense E) (hEc : E.Countable) (initial : MatchingState D E) :
    ∃ e : X ≃ₜ Y, (∀ p ∈ initial.graph, e p.1 = p.2) ∧ e '' D = E := by
  classical
  let : Countable (Clopens X) := Clopens.countable_iff_secondCountable.mpr inferInstance
  let : Countable (Clopens Y) := Clopens.countable_iff_secondCountable.mpr inferInstance
  let : Countable D := hDc.to_subtype
  let : Countable E := hEc.to_subtype
  let : Nonempty D := hD.nonempty.to_subtype
  let : Nonempty E := hE.nonempty.to_subtype
  obtain ⟨U, hU⟩ := exists_surjective_nat (Clopens X)
  obtain ⟨V, hV⟩ := exists_surjective_nat (Clopens Y)
  obtain ⟨d, hd⟩ := exists_surjective_nat D
  obtain ⟨e, he⟩ := exists_surjective_nat E
  have hex (n : ℕ) (s : MatchingState D E) :=
    s.exists_extend hD hE (U n) (V n) (d n).property (e n).property
  let next (n : ℕ) (s : MatchingState D E) := (hex n s).choose
  let s : ℕ → MatchingState D E := Nat.rec initial next
  have hs (n : ℕ) := (hex n (s n)).choose_spec
  have hpmono : Monotone (fun n ↦ (s n).pairs) :=
    monotone_nat_of_le_succ fun n ↦ (hs n).1
  have hgmono : Monotone (fun n ↦ (s n).graph) :=
    monotone_nat_of_le_succ fun n ↦ (hs n).2.1
  let R : Set (Clopens X × Clopens Y) := ⋃ n, (s n).pairs
  have hR : Corresponds R := Corresponds.iUnion (fun n ↦ (s n).corresponds) hpmono.directed_le
  let A (i : R) := i.val.1
  let B (i : R) := i.val.2
  have hA : Function.Surjective A := by
    intro C
    obtain ⟨n, rfl⟩ := hU C
    obtain ⟨W, hW⟩ := (hs n).2.2.1
    exact ⟨⟨(U n, W), mem_iUnion.mpr ⟨n + 1, hW⟩⟩, rfl⟩
  have hB : Function.Surjective B := by
    intro C
    obtain ⟨n, rfl⟩ := hV C
    obtain ⟨W, hW⟩ := (hs n).2.2.2.1
    exact ⟨⟨(W, V n), mem_iUnion.mpr ⟨n + 1, hW⟩⟩, rfl⟩
  obtain ⟨f, hf⟩ := hR.samePatterns.exists_homeomorph_signature hA hB
  have hpins (n : ℕ) (p : X × Y) (hp : p ∈ (s n).graph) : f p.1 = p.2 := by
    apply signature_injective hB
    rw [hf]
    funext i
    obtain ⟨m, hm⟩ := mem_iUnion.mp i.property
    exact decide_eq_decide.mpr ((s (max n m)).respects i.val
      (hpmono (le_max_right n m) hm) p (hgmono (le_max_left n m) hp))
  refine ⟨f, hpins 0, ?_⟩
  apply Subset.antisymm
  · rintro z ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := hd ⟨x, hx⟩
    have hxn := (hs n).2.2.2.2.1
    obtain ⟨p, hp, hpx⟩ := hxn
    have hpx' : p.1 = x := hpx.trans (congrArg Subtype.val hn)
    have hpy : p.2 ∈ E := ((s (n + 1)).dense_agree p hp).mp (hpx' ▸ hx)
    simpa [← hpx', hpins (n + 1) p hp] using hpy
  · intro y hy
    obtain ⟨n, hn⟩ := he ⟨y, hy⟩
    obtain ⟨p, hp, hpy⟩ := (hs n).2.2.2.2.2
    have hpy' : p.2 = y := hpy.trans (congrArg Subtype.val hn)
    have hpx : p.1 ∈ D := ((s (n + 1)).dense_agree p hp).mpr (hpy' ▸ hy)
    exact ⟨p.1, hpx, (hpins (n + 1) p hp).trans hpy'⟩

end TopologyByExample.Conj5CantorHomeomorph
