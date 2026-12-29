/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Widths.Limit
public import TopologyByExample.OpenProblems.TopologicalGroups

/-!
# Retopologising pseudocompact abelian torsion groups

Under GCH every pseudocompact Hausdorff abelian torsion group admits
a Hausdorff group topology compact along a fixed selective ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Widths

open WideGroups PowerSpectrum TopologicalGroups

variable {G : Type} [AddCommGroup G]

theorem along [TopologicalSpace G] [IsTopologicalAddGroup G] [T2Space G] [PseudocompactSpace G]
    (h : Cardinals.GCH.{0}) (P : Labels Unit) (hf : ∀ g : G, ∃ n : ℕ, 0 < n ∧ n • g = 0) :
    ∃ t : TopologicalSpace G, @IsTopologicalAddGroup G t _ ∧ @T2Space G t ∧
      ∀ x : ℕ → G, ∃ y, Tendsto x (P.p ()) (𝓝 y) := by
  obtain ⟨N, hn, hb⟩ := bounded hf
  have hQ (x : Reduced (P.p ()) G) : N • x = 0 := by
    obtain ⟨s, hs, -⟩ := representative x
    rw [← hs, ← map_nsmul, show N • s = 0 from funext fun n ↦ hb (s n), map_zero]
  obtain ⟨U, hD, hspan⟩ := cyclic_of_bounded hn hQ
  exact single P hD hspan (supply h hn hb hD)

omit [AddCommGroup G] in
theorem compact_along [TopologicalSpace G] (Q : Labels Unit)
    (hc : ∀ x : ℕ → G, ∃ y, Tendsto x (Q.p ()) (𝓝 y)) : CountablyCompactSpace G := by
  refine isCountablyCompact_univ_iff.mp
    (isCountablyCompact_iff_seq_clusterPt.mpr fun x _ ↦ ?_)
  obtain ⟨y, hy⟩ := hc x
  exact ⟨y, mem_univ _, mapClusterPt_iff_ultrafilter.mpr ⟨_, Q.tails (), hy⟩⟩

/-- TBE-OP-2014. Under GCH a torsion abelian group with a pseudocompact
Hausdorff group topology admits a countably compact Hausdorff group topology. -/
theorem op2014_of_gch (h : Cardinals.GCH.{0}) :
    ¬ DikranjanShakhmatovTorsionAbelianPseudocompactNotCC := by
  rintro ⟨G, _, hf, ⟨t, hg, ht, hp⟩, hn⟩
  apply hn
  have : T2Space (Additive G) := ht
  have : PseudocompactSpace (Additive G) := hp
  have htor (x : Additive G) : ∃ n : ℕ, 0 < n ∧ n • x = 0 := by
    obtain ⟨n, hn, he⟩ := hf x.toMul
    exact ⟨n, hn, Additive.toMul.injective he⟩
  obtain ⟨P, -⟩ := labels (Cardinals.ch_of_gch h)
  let i : Label := (0, Embedding.refl _)
  let Q : Labels Unit := {
    p := fun _ ↦ P.p i
    free := fun _ ↦ P.free i
    sel := fun _ ↦ P.sel i
    apart := fun {_ _} _ ↦ Subsingleton.elim _ _ }
  obtain ⟨u, hu, h₂, hc⟩ := along h Q htor
  have htop : @IsTopologicalGroup (Multiplicative (Additive G)) u _ := inferInstance
  exact ⟨u, htop, h₂, @compact_along (Additive G) u Q hc⟩

end TopologyByExample.OpenProblems.Resolved.Widths
