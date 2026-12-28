/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.TargetFamilies
public import TopologyByExample.Theorems.CompactBounded
import Mathlib.Tactic.TypeStar

/-!
# Subsequences in Rothberger spaces

At each state, present the open sets omitted infinitely often by the
current subsequence. A successful adaptive play supplies a diagonal
subsequence without any cluster point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CoverGames

universe u

variable {X : Type u} [TopologicalSpace X]

/-- In a Rothberger space a sequence all of whose subsequences cluster
has a convergent subsequence. -/
theorem rothberger_subsequence (hr : Wins .point .one .sequence X) {u : ℕ → X}
    (hc : ∀ φ : ℕ → ℕ, StrictMono φ → ∃ x, MapClusterPt x atTop (u ∘ φ)) :
    ∃ x, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x) := by
  classical
  by_contra hn
  let S := ULift.{u} {φ : ℕ → ℕ // StrictMono φ}
  let f (s : S) := s.down.val
  let U (s : S) := {V : Set X | IsOpen V ∧ ∃ᶠ n in atTop, u (f s n) ∉ V}
  have cover (s : S) (x : X) : ∃ V ∈ U s, x ∈ V := by
    have hh : ¬ Tendsto (u ∘ f s) atTop (𝓝 x) :=
      fun h ↦ hn ⟨x, _, s.down.property, h⟩
    obtain ⟨V, hv, hm⟩ := not_tendsto_iff_exists_frequently_notMem.mp hh
    obtain ⟨W, hs, ho, hx⟩ := mem_nhds_iff.mp hv
    exact ⟨W, ⟨ho, hm.mono fun _ h ↦ fun he ↦ h (hs he)⟩, hx⟩
  let T := {K : Set X | Kind.point.target K}
  have legal (s : S) : Selection.Move (Targets.allowed X (Kind.point ≠ .point))
      (Selection.CoversBy (Targets.box T)) (U s) := by
    obtain ⟨V, hv, -⟩ := cover s (u 0)
    refine ⟨⟨V, hv⟩, fun W hw ↦ ⟨hw.1, fun h ↦ (h rfl).elim⟩, ?_⟩
    rintro ⟨K, x, rfl⟩
    obtain ⟨W, hw, hx⟩ := cover s x
    exact ⟨W, hw, singleton_subset_iff.mpr hx⟩
  choose g hg hm using fun (s : S) (V : U s) ↦ extraction_of_frequently_atTop V.property.2
  let next (s : S) (V : U s) : S := ⟨⟨f s ∘ g s V, s.down.property.comp (hg s V)⟩⟩
  obtain ⟨s, a, -, ht, hcov⟩ := Targets.escapes (Targets.kind_iff.mpr hr) U legal
    ⟨⟨id, strictMono_id⟩⟩ next
  have hf (n : ℕ) : f (s (n + 1)) = f (s n) ∘ g (s n) (a n) :=
    congrArg f (ht n)
  have hd : Antitone (fun n ↦ range (f (s n))) := by
    refine antitone_nat_of_succ_le fun n ↦ ?_
    rw [hf]
    rintro _ ⟨k, rfl⟩
    exact mem_range_self _
  let φ (n : ℕ) := f (s n) n
  have hφ : StrictMono φ := by
    refine strictMono_nat_of_lt_succ fun n ↦ ?_
    unfold φ
    rw [hf]
    exact (s n).down.property
      ((Nat.lt_succ_self n).trans_le ((hg (s n) (a n)).id_le (n + 1)))
  obtain ⟨x, hx⟩ := hc φ hφ
  obtain ⟨V, ⟨n, rfl⟩, hV⟩ := hcov ⟨{x}, x, rfl⟩
  have hxV : x ∈ (a n).val := hV (show x ∈ ({x} : Set X) from rfl)
  obtain ⟨m, hmn, hv⟩ := frequently_atTop.mp
    (mapClusterPt_iff_frequently.mp hx _ ((a n).property.1.mem_nhds hxV)) (n + 1)
  obtain ⟨k, hk⟩ := hd hmn (mem_range_self m)
  rw [hf] at hk
  exact hm (s n) (a n) k (show u (f (s n) (g (s n) (a n) k)) ∈ (a n).val from
    congrArg u hk ▸ hv)

/-- Countably compact Rothberger spaces are sequentially compact. -/
theorem rothberger_seqCompact (hr : Wins .point .one .sequence X)
    [CountablyCompactSpace X] : SeqCompactSpace X := by
  constructor
  intro u _
  have hh := isCountablyCompact_univ_iff.mpr (inferInstance : CountablyCompactSpace X)
  have hc (φ : ℕ → ℕ) (_ : StrictMono φ) : ∃ x, MapClusterPt x atTop (u ∘ φ) := by
    obtain ⟨x, -, hx⟩ := hh.seq_clusterPt (u ∘ φ) (Eventually.of_forall fun _ ↦ mem_univ _)
    exact ⟨x, hx⟩
  obtain ⟨x, hm⟩ := rothberger_subsequence hr hc
  exact ⟨x, mem_univ _, hm⟩

/-- Countably pracompact Rothberger spaces are selectively sequentially
pseudocompact. -/
theorem rothberger_pracompact (hr : Wins .point .one .sequence X)
    (h : CountablyPracompactSpace X) : SelectivelySequentiallyPseudocompactSpace X := by
  intro U ho hn
  obtain ⟨D, hd, hc⟩ := h
  choose u hu hf using fun n ↦ hd.inter_open_nonempty _ (ho n) (hn n)
  exact ⟨u, hu, rothberger_subsequence hr fun φ _ ↦ hc (u ∘ φ) fun n ↦ hf (φ n)⟩

/-- Weakly compact-bounded Rothberger spaces are selectively sequentially
pseudocompact. -/
theorem rothberger_weaklyCompactBounded (hr : Wins .point .one .sequence X)
    (h : WeaklyCompactBoundedSpace X) : SelectivelySequentiallyPseudocompactSpace X := by
  intro U ho hn
  obtain ⟨K, hk, hm⟩ := h U ho hn
  obtain ⟨φ, hφ, hφ'⟩ := extraction_of_frequently_atTop hm
  choose v hv hvk using hφ'
  obtain ⟨u, hu, he⟩ := SelectivelySequentiallyPseudocompactSpace.extend_choice hn hφ hv
  have hc (ψ : ℕ → ℕ) (_ : StrictMono ψ) : ∃ x, MapClusterPt x atTop (v ∘ ψ) := by
    obtain ⟨x, -, hx⟩ := hk.exists_mapClusterPt_of_frequently (l := atTop) (f := v ∘ ψ)
      (Eventually.of_forall fun n ↦ hvk (ψ n)).frequently
    exact ⟨x, hx⟩
  obtain ⟨x, ψ, hψ, ht⟩ := rothberger_subsequence hr hc
  refine ⟨u, hu, x, φ ∘ ψ, hφ.comp hψ, ?_⟩
  rwa [← Function.comp_assoc, he]

end TopologyByExample.CoverGames
