/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelPowers.Blocks
import TopologyByExample.Theorems.TinyBundle006

/-!
# Tail intersections and finite unions of Borel sets

Finite choices from the tail intersections of a γ-cover can be replaced
by one original member. In the opposite direction, single choices among
finite initial unions give finite selections from ordinary countable covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Filter
open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Resolved.BorelPowers

open SpmAndArxivSurveys

variable {X : Type} [TopologicalSpace X]

private theorem row_gamma {U : ℕ → Set X} (hb : ∀ m, IsBorelSet (U m))
    (hp : ∀ m, U m ≠ univ) (ht : ∀ x, ∀ᶠ m in atTop, x ∈ U m) :
    range U ∈ borelGammaCovers X := by
  refine ⟨isGammaCover_range_of_eventually U hp ht, countable_range _, ?_⟩
  rintro _ ⟨m, rfl⟩
  exact hb m

private def tail (U : ℕ → Set X) (m : ℕ) := ⋂ j ≥ m, U j

private theorem tails {A : Set (Set X)} (ha : A ∈ borelGammaCovers X) :
    ∃ U : ℕ → Set X, (∀ m, U m ∈ A) ∧ range (tail U) ∈ borelOmegaCovers X := by
  let e := ha.1.infinite.natEmbedding _
  let U (m : ℕ) := (e m).val
  have hu (m) : U m ∈ A := (e m).property
  have ht (x : X) : ∀ᶠ m in atTop, x ∈ tail U m := by
    have he : Function.Injective U := Subtype.val_injective.comp e.injective
    have hf := (ha.1.finite_missing x).preimage he.injOn
    obtain ⟨N, hN⟩ := hf.bddAbove
    filter_upwards [eventually_gt_atTop N] with m hm
    refine mem_iInter₂.mpr fun j hj ↦ ?_
    exact by_contra fun hx ↦ (hm.trans_le hj).not_ge
      (hN (show j ∈ U ⁻¹' {V ∈ A | x ∉ V} from ⟨hu j, hx⟩))
  have hp (m) : tail U m ≠ univ := by
    intro h
    have hs : tail U m ⊆ U m := iInter₂_subset m le_rfl
    exact ha.1.not_univ (eq_univ_of_univ_subset (h ▸ hs) ▸ hu m)
  have hb (m) : IsBorelSet (tail U m) := by
    let := borel X
    exact borel_iff.mpr (MeasurableSet.iInter fun j ↦
      MeasurableSet.iInter fun _ ↦ borel_iff.mp (ha.2.2 _ (hu j)))
  obtain ⟨hg, hc, hB⟩ := row_gamma hb hp ht
  exact ⟨U, hu, hg.isOmegaCover, hc, hB⟩

omit [TopologicalSpace X] in
private theorem dominate_tails {U : ℕ → Set X} {F : Set (Set X)} (hf : F.Finite)
    (hs : F ⊆ range (tail U)) : ∃ m, ∀ W ∈ F, W ⊆ U m := by
  choose i hi using fun W : F ↦ hs W.property
  have : Finite F := hf
  obtain ⟨m, hm⟩ := (finite_range i).bddAbove
  refine ⟨m, fun W hw ↦ ?_⟩
  have he : tail U (i ⟨W, hw⟩) = W := hi ⟨W, hw⟩
  rw [← he]
  exact iInter₂_subset m (hm (mem_range_self _))

/-- Finite ω-selections give one choice from each countable Borel γ-cover. -/
public theorem gamma_of_finite_omega
    (h : SelectionSfin (borelOmegaCovers X) (borelOmegaCovers X)) :
    SelectionS1 (borelGammaCovers X) (borelCovers X) := by
  intro A ha
  choose U hu ht using fun n ↦ tails (ha n)
  obtain ⟨F, hf, hc⟩ := h _ ht
  choose k hk using fun n ↦ dominate_tails (hf n).1 (hf n).2
  let V (n : ℕ) := U n (k n)
  refine ⟨V, fun n ↦ hu n _, ⟨range_nonempty _, fun x ↦ ?_, ?_⟩, countable_range _, ?_⟩
  · obtain ⟨W, hw, hx⟩ := hc.1.covers x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hw
    exact ⟨V n, mem_range_self _, hk n W hn hx⟩
  · rintro ⟨n, hn⟩
    exact (ha n).1.not_univ (hn ▸ show V n ∈ A n from hu n _)
  rintro _ ⟨n, rfl⟩
  exact (ha n).2.2 _ (hu n _)

/-- Under single selection for γ-covers, finitely many initial members from each
enumerated Borel cover suffice to cover the space. -/
public theorem choose_initial (h : SelectionS1 (borelGammaCovers X) (borelCovers X))
    (U : ℕ → ℕ → Set X) (ha : ∀ n, range (U n) ∈ borelCovers X) :
    ∃ k : ℕ → ℕ, ∀ x, ∃ n m, m ≤ k n ∧ x ∈ U n m := by
  let V (n j : ℕ) := ⋃ m ≤ j, U n m
  by_cases hh : ∃ n j, V n j = univ
  · obtain ⟨n, j, hj⟩ := hh
    refine ⟨fun _ ↦ j, fun x ↦ ⟨n, ?_⟩⟩
    obtain ⟨m, hm, hx⟩ := mem_iUnion₂.mp (show x ∈ V n j from hj.symm ▸ mem_univ _)
    exact ⟨m, hm, hx⟩
  have hb (n j) : IsBorelSet (V n j) := by
    let := borel X
    exact borel_iff.mpr (MeasurableSet.iUnion fun m ↦ MeasurableSet.iUnion fun _ ↦
      borel_iff.mp ((ha n).2.2 _ (mem_range_self m)))
  have ht (n) (x : X) : ∀ᶠ j in atTop, x ∈ V n j := by
    obtain ⟨_, ⟨m, rfl⟩, hx⟩ := (ha n).1.covers x
    exact (eventually_ge_atTop m).mono fun _ hm ↦ mem_iUnion₂.mpr ⟨m, hm, hx⟩
  obtain ⟨W, hw, hc⟩ := h (fun n ↦ range (V n))
    (fun n ↦ row_gamma (hb n) (fun j he ↦ hh ⟨n, j, he⟩) (ht n))
  choose k hk using hw
  refine ⟨k, fun x ↦ ?_⟩
  obtain ⟨_, ⟨n, rfl⟩, hx⟩ := hc.1.covers x
  rw [← hk n] at hx
  obtain ⟨m, hm, hx⟩ := mem_iUnion₂.mp hx
  exact ⟨n, m, hm, hx⟩

end TopologyByExample.OpenProblems.Resolved.BorelPowers
