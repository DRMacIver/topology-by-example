/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.ConsolidatedPart02

/-!
# Countably many stationary levels

An Ulam matrix splits any stationary subset of the first uncountable ordinal
into countably many pairwise disjoint stationary subsets. Filling the unused
points into the first piece supplies the finite levels of Good's construction.
This is a theorem of ZFC and uses no guessing hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.OrdinalCombinatorics

/-- An injection of each proper initial segment into the natural numbers. -/
def codeBelow (b : OmegaOne) : Iio b ↪ ℕ := by
  letI := Encodable.ofCountable (Iio b)
  exact ⟨Encodable.encode, Encodable.encode_injective⟩

/-- One entry of the Ulam matrix, restricted to a prescribed stationary set. -/
def ulamCell (S : Set OmegaOne) (a : OmegaOne) (n : ℕ) : Set OmegaOne :=
  {b | b ∈ S ∧ ∃ h : a < b, codeBelow b ⟨a, h⟩ = n}

/-- Along one column, the matrix partitions a tail of the stationary set. -/
theorem iUnion_ulamCell (S : Set OmegaOne) (a : OmegaOne) :
    ⋃ n, ulamCell S a n = S ∩ Ioi a := by
  ext b
  simp only [mem_iUnion, ulamCell, mem_ofPred_eq, mem_inter_iff, mem_Ioi]
  constructor
  · rintro ⟨_, hb, hab, _⟩
    exact ⟨hb, hab⟩
  · rintro ⟨hb, hab⟩
    exact ⟨codeBelow b ⟨a, hab⟩, hb, hab, rfl⟩

/-- A fixed matrix row consists of disjoint cells. -/
theorem ulamCell_disjoint (S : Set OmegaOne) (n : ℕ) {a b : OmegaOne} (hab : a ≠ b) :
    Disjoint (ulamCell S a n) (ulamCell S b n) := by
  apply disjoint_left.2
  rintro c ⟨_, ha, hca⟩ ⟨_, hb, hcb⟩
  exact hab (congrArg Subtype.val ((codeBelow c).injective (hca.trans hcb.symm)))

/-- Any stationary set contains countably many disjoint stationary subsets. -/
theorem exists_stationary_sequence {S : Set OmegaOne} (hS : IsStationary S) :
    ∃ T : ℕ → Set OmegaOne, (∀ n, IsStationary (T n) ∧ T n ⊆ S) ∧
      Pairwise (fun i j ↦ Disjoint (T i) (T j)) := by
  classical
  have hex (a : OmegaOne) : ∃ n, IsStationary (ulamCell S a n) := by
    apply (isStationary_iUnion_iff_of_countable omegaOne_cof_ne_aleph0).1
    rw [iUnion_ulamCell]
    exact isStationary_inter_club hS (isClub_Ioi a)
  choose row hrow using hex
  have hun : ∃ n, ¬({a : OmegaOne | row a = n}).Countable := by
    by_contra! hc
    have hh : (univ : Set OmegaOne).Countable := by
      convert countable_iUnion hc using 1
      ext a
      simp
    exact uncountable_of_isStationary IsStationary.univ hh
  obtain ⟨n, hn⟩ := hun
  let A := {a : OmegaOne | row a = n}
  have hAi : A.Infinite := fun h ↦ hn h.countable
  let : Infinite A := hAi.to_subtype
  let e : ℕ ↪ A := Infinite.natEmbedding A
  refine ⟨fun i ↦ ulamCell S (e i).val n, ?_, ?_⟩
  · intro i
    refine ⟨?_, fun _ h ↦ h.1⟩
    have he : row (e i).val = n := (e i).property
    simpa only [he] using hrow (e i).val
  · intro i j hij
    apply ulamCell_disjoint
    intro h
    exact hij (e.injective (Subtype.ext h))

/-- A level assignment all of whose fibres are stationary. -/
structure StationaryLevels where
  /-- The finite level assigned to an ordinal. -/
  level : OmegaOne → ℕ
  /-- Each level is stationary. -/
  stationary : ∀ n, IsStationary {a | level a = n}

/-- The first uncountable ordinal admits a partition into stationary finite levels. -/
theorem nonempty_stationaryLevels : Nonempty StationaryLevels := by
  classical
  obtain ⟨T, hT, hdis⟩ := exists_stationary_sequence (S := univ) IsStationary.univ
  let lev (a : OmegaOne) : ℕ := if h : ∃ n, a ∈ T n then h.choose else 0
  have hlev {a : OmegaOne} {n : ℕ} (ha : a ∈ T n) : lev a = n := by
    dsimp [lev]
    split_ifs with h
    · by_contra hn
      exact disjoint_left.1 (hdis hn) h.choose_spec ha
    · exact (h ⟨n, ha⟩).elim
  exact ⟨⟨lev, fun n ↦ (hT n).1.mono fun _ ha ↦ hlev ha⟩⟩

/-- A fixed stationary partition, chosen from the proved existence theorem. -/
def stationaryLevels : StationaryLevels := Classical.choice nonempty_stationaryLevels

end TopologyByExample.OrdinalCombinatorics
