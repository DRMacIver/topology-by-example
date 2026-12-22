/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Vendor.TallIdealPart01
import Mathlib.Data.List.Induction

/-!
# A tree dichotomy for countable cofinality

At each split, retain parameters whose outputs contain the chosen index
and fix one more coordinate of the parameter. Continuity realises the branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TallIdeal

namespace TopologyByExample.CoverGames.Ideals

/-- Cofinality by inclusion, with the bounds required to belong to the given family. -/
@[expose] def CountablyGenerated (I : Set (Set ℕ)) : Prop :=
  ∃ A : ℕ → Set ℕ, (∀ n, A n ∈ I) ∧ ∀ s ∈ I, ∃ n, s ⊆ A n

variable {I : Set (Set ℕ)} (p : Param I)

private def BoundedOutputs (S : Set (ℕ → ℕ)) : Prop :=
  ∃ A : ℕ → Set ℕ, (∀ n, A n ∈ I) ∧ ∀ z ∈ S, ∃ n, decode (p.f z) ⊆ A n

private theorem bounded_of_cover {S : Set (ℕ → ℕ)} (T : ℕ → Set (ℕ → ℕ))
    (h : ∀ i, BoundedOutputs p (T i)) (hc : ∀ z ∈ S, ∃ i, z ∈ T i) :
    BoundedOutputs p S := by
  choose A ha hb using h
  refine ⟨fun n ↦ A n.unpair.1 n.unpair.2, fun _ ↦ ha _ _, fun z hz ↦ ?_⟩
  obtain ⟨i, hi⟩ := hc z hz
  obtain ⟨n, hn⟩ := hb i z hi
  exact ⟨Nat.pair i n, by simpa only [Nat.unpair_pair] using hn⟩

private theorem positive_splits {S : Set (ℕ → ℕ)} (hs : ¬ BoundedOutputs p S) :
    {i | ¬ BoundedOutputs p {z ∈ S | i ∈ decode (p.f z)}} ∉ I := by
  classical
  let T (i : ℕ) := {z ∈ S | i ∈ decode (p.f z)}
  let R := {i | ¬ BoundedOutputs p (T i)}
  intro hr
  have bound (i : ℕ) : BoundedOutputs p {z ∈ S | i ∉ R ∧ i ∈ decode (p.f z)} := by
    by_cases hi : i ∈ R
    · exact ⟨fun _ ↦ R, fun _ ↦ hr, fun _ h ↦ (h.2.1 hi).elim⟩
    obtain ⟨A, ha, hb⟩ := not_not.mp (show ¬ ¬ BoundedOutputs p (T i) from hi)
    exact ⟨A, ha, fun z hz ↦ hb z ⟨hz.1, hz.2.2⟩⟩
  have h := bounded_of_cover p (S := {z ∈ S | ¬ decode (p.f z) ⊆ R}) _ bound (by
    intro z hz
    obtain ⟨i, hi, hn⟩ := not_subset.mp hz.2
    exact ⟨i, hz.1, hn, hi⟩)
  obtain ⟨A, ha, hb⟩ := h
  apply hs
  refine ⟨fun n ↦ Nat.casesOn n R A, ?_, ?_⟩
  · rintro (_ | n)
    · exact hr
    exact ha n
  intro z hz
  by_cases hi : decode (p.f z) ⊆ R
  · exact ⟨0, hi⟩
  obtain ⟨n, hn⟩ := hb z ⟨hz, hi⟩
  exact ⟨n + 1, hn⟩

private theorem fix_digit {S : Set (ℕ → ℕ)} (hs : ¬ BoundedOutputs p S) (k : ℕ) :
    ∃ j, ¬ BoundedOutputs p {z ∈ S | z k = j} := by
  by_contra! h
  exact hs (bounded_of_cover p _ h fun z hz ↦ ⟨z k, hz, rfl⟩)

private theorem branch_limit (S : ℕ → Set (ℕ → ℕ)) (a b : ℕ → ℕ)
    (hne : ∀ n, (S n).Nonempty)
    (hstep : ∀ n, ∀ z ∈ S (n + 1), z ∈ S n ∧ a n ∈ decode (p.f z) ∧ z n = b n) :
    ∃ s ∈ I, ∀ n, a n ∈ s := by
  choose z hz using hne
  have hm : Antitone S := antitone_nat_of_succ_le fun n _ h ↦ (hstep n _ h).1
  have ht : Tendsto z atTop (𝓝 b) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_atTop_of_eventually_const (i₀ := i + 1) ?_
    exact fun n hn ↦ (hstep i _ (hm hn (hz n))).2.2
  refine ⟨_, p.small b, fun i ↦ ?_⟩
  exact tendsto_nhds_unique (tendsto_pi_nhds.mp ((p.cont.tendsto b).comp ht) (a i))
    (tendsto_atTop_of_eventually_const (i₀ := i + 1)
      fun n hn ↦ (hstep i _ (hm hn (hz n))).2.1)

include p in
/-- If every positive set supplies a sequence satisfying a predicate, and the
parametrised family has no countable cofinal subfamily, such sequences label
a tree all of whose branches lie in members of the family. -/
theorem exists_bounded_tree (h : ¬ CountablyGenerated I)
    (P : (ℕ → ℕ) → Prop)
    (hp : ∀ s ∉ I, ∃ a : ℕ → ℕ, (∀ i, a i ∈ s) ∧ P a) :
    ∃ a : List ℕ → ℕ → ℕ, (∀ l, P (a l)) ∧
      ∀ q : ℕ → ℕ, ∃ s ∈ I, ∀ n, a ((List.range n).map q) (q n) ∈ s := by
  classical
  let Node := {S : Set (ℕ → ℕ) // ¬ BoundedOutputs p S}
  have hu : ¬ BoundedOutputs p univ := by
    rintro ⟨A, ha, hb⟩
    apply h
    refine ⟨A, ha, fun s hs ↦ ?_⟩
    obtain ⟨z, rfl⟩ := p.onto s hs
    exact hb z trivial
  choose a ha hP using fun S : Node ↦ hp _ (positive_splits p S.property)
  choose b hb using fun (S : Node) i k ↦ fix_digit p (ha S i) k
  let next (l : List ℕ) (i : ℕ) (S : Node) : Node :=
    ⟨_, hb S i l.length⟩
  let nodes : List ℕ → Node :=
    List.reverseRec (motive := fun _ ↦ Node) ⟨_, hu⟩ next
  refine ⟨fun l ↦ a (nodes l), fun _ ↦ hP _, fun q ↦ ?_⟩
  let L (n : ℕ) := (List.range n).map q
  refine branch_limit p (fun n ↦ (nodes (L n)).val) _
    (fun n ↦ b (nodes (L n)) (q n) n) ?_ ?_
  · intro n
    by_contra hn
    exact (nodes (L n)).property
      ⟨fun _ ↦ _, fun _ ↦ p.small q, fun z hz ↦ (hn ⟨z, hz⟩).elim⟩
  intro n z hz
  have he : L (n + 1) = L n ++ [q n] := by
    simp only [L, List.range_succ, List.map_append, List.map_singleton]
  rw [he, show nodes (L n ++ [q n]) = next (L n) (q n) (nodes (L n)) from
    List.reverseRec_concat ..] at hz
  have hl : (L n).length = n := by simp only [L, List.length_map, List.length_range]
  exact ⟨hz.1.1, hz.1.2, by simpa only [hl] using hz.2⟩

end TopologyByExample.CoverGames.Ideals
