/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Blocks
public import TopologyByExample.Forcing.MartinAxiom.Approximation

/-!
# Forcing with finite lists of blocks

There are two sorts of promises. A zero tag excludes a single point,
while a positive tag excludes its entire row. The first sort lets us read
the new row by testing membership of fixed conditions in the generic filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel FSFrame

/-- The available promises, tagged by a natural number. -/
def tags (d : ZFSet.{u}) := ZFSet.prod ZFSet.omega d

/-- The points forbidden by a promise. -/
def Forbids (H a t : ZFSet.{u}) : Prop :=
  (pairFst a = ∅ ∧ t = pairSnd a) ∨
    (pairFst a ≠ ∅ ∧ ZFSet.pair (pairSnd a) t ∈ H)

/-- A new block respects an old promise. -/
def Respects (d H b a : ZFSet.{u}) : Prop :=
  ∀ t ∈ d, Inside H b t → ¬ Forbids H a t

/-- The fixed test condition for absence from the union of the selected blocks. -/
def probe (t : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair ∅ {ZFSet.pair ∅ t}

/-- The chosen centres escape every finite union of rows. -/
def Uncovered (d f H D : ZFSet.{u}) : Prop :=
  ∀ F ∈ f, F ⊆ d → ∃ x ∈ D, ¬ Hit H F x

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d H D t : ZFSet.{u}}

theorem tags_mem (hd : d ∈ V) : tags d ∈ V := prod_mem omega_mem hd

/-- Force a union of blocks which eventually avoids each row. -/
def blockOrder (hd : d ∈ V) (hH : H ∈ V) (hD : D ∈ V) : ForcingPoset V :=
  finitePromisePoset (finSubsetsIn_mem (blocks_mem (finSubsetsIn_mem hd) hH hD))
    (empty_mem_finSubsetsIn (blocks_mem (finSubsetsIn_mem hd) hH hD)) (tags_mem hd)
    (E := Respects d H) (by unfold Respects Inside Forbids Hit pairFst pairSnd; zfdef)

variable (hd : d ∈ V) (hH : H ∈ V) (hD : D ∈ V)

theorem block_le {s P r Q : ZFSet.{u}} :
    (blockOrder hd hH hD).Le (ZFSet.pair s P) (ZFSet.pair r Q) ↔
      s ∈ finSubsetsIn V (blocks (finSubsetsIn V d) H D) ∧ P ∈ finSubsetsIn V (tags d) ∧
      r ∈ finSubsetsIn V (blocks (finSubsetsIn V d) H D) ∧ Q ∈ finSubsetsIn V (tags d) ∧
      r ⊆ s ∧ Q ⊆ P ∧ ∀ b ∈ s, b ∉ r → ∀ a ∈ Q, Respects d H b a :=
  finitePromisePoset_le_iff

theorem block_centred (o : ZFSet.IsOrdinal d) (hR : Rows V d H)
    (hs : D ⊆ d) (hc : IsCountableIn V D) :
    IsSigmaCentredIn V (blockOrder hd hH hD) :=
  finitePromisePoset_isSigmaCentred (isCountableIn_finSubsetsIn
    (blocks_mem (finSubsetsIn_mem hd) hH hD) (hR.blocks_countable hd o hH hD hs hc))

theorem probe_mem (ht : t ∈ d) : probe t ∈ (blockOrder hd hH hD).P :=
  ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSubsetsIn (blocks_mem (finSubsetsIn_mem hd) hH hD),
    singleton_mem_finSubsetsIn (tags_mem hd) (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ht⟩)⟩

omit [TransitiveModel V] in
theorem Rows.forbids (hR : Rows V d H) {a : ZFSet.{u}} (ha : a ∈ tags d)
    (h : Forbids H a t) : ZFSet.pair (pairSnd a) t ∈ H := by
  rcases h with ⟨-, rfl⟩ | ⟨-, h⟩
  · obtain ⟨k, -, x, hx, rfl⟩ := ZFSet.mem_prod.mp ha
    rw [pairSnd_pair]
    exact hR.self hx
  exact h

include hd in
theorem exists_block (o : ZFSet.IsOrdinal d) (hR : Rows V d H)
    (hs : D ⊆ d) (hu : Uncovered d (finSubsetsIn V d) H D)
    {P R : ZFSet.{u}} (hP : P ∈ finSubsetsIn V (tags d)) (hR' : R ∈ finSubsetsIn V d) :
    ∃ b ∈ blocks (finSubsetsIn V d) H D,
      (∀ a ∈ P, Respects d H b a) ∧ ∃ x ∈ D, x ∉ R ∧ Inside H b x := by
  let A := pairSnd '' {a | a ∈ P}
  have hf : A.Finite := (finite_of_mem_finSubsetsIn (tags_mem hd) hP).image _
  have hsub : ∀ x ∈ A, x ∈ d := by
    rintro _ ⟨a, ha, rfl⟩
    obtain ⟨k, -, x, hx, rfl⟩ := ZFSet.mem_prod.mp (subset_of_mem_finSubsetsIn (tags_mem hd) hP ha)
    rwa [pairSnd_pair]
  obtain ⟨Q, hQ, he⟩ := exists_mem_finSubsetsIn hd hf hsub
  have hur := union_mem_finSubsetsIn hd hQ hR'
  obtain ⟨x, hx, hm⟩ := hu _ hur (subset_of_mem_finSubsetsIn hd hur)
  obtain ⟨F, hF, ht, hc⟩ := hR.common hd o (hs hx) hf hsub
  refine ⟨_, mem_blocks.mpr ⟨x, hx, F, hF, rfl, ht⟩, ?_, x, hx, ?_, hR.centre o (hs hx) ht⟩
  · intro a ha t htd hin hfor
    have hay : pairSnd a ∈ A := ⟨a, ha, rfl⟩
    obtain ⟨hxt, hn⟩ := inside_pair.mp hin
    exact hm ⟨_, ZFSet.mem_union.mpr (.inl ((he _).mpr hay)),
      (hc _ hay _ htd hxt hn).mp (hR.forbids (subset_of_mem_finSubsetsIn (tags_mem hd) hP ha) hfor)⟩
  exact fun h ↦ hm ⟨x, ZFSet.mem_union.mpr (.inr h), hR.self (hs hx)⟩

end TopologyByExample.Forcing.DowCompacta
