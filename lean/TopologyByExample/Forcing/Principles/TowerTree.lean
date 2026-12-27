/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Theorems.UniverseProperties.TowerTree
import TopologyByExample.Forcing.Principles.Coding
import TopologyByExample.Forcing.Principles.Sentences

/-!
# Tower trees in a transitive model

We state for a transitive model of ZFC that there is a tower tree with more than `𝔠` cofinal
branches, we express this by a closed sentence of set theory, and we show that in the universe of
all sets the statement has its usual meaning. The sets at the nodes are given by a set of triples:
the number `n` belongs to the set of the branch `b` at the level `α` if `((b, α), n)` belongs to it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The set `G` of triples describes a tower tree with the set `B` of branches, where the levels are
the members of `o`: the set of `b` at `α` depends only on `b ∩ α` and is infinite, the sets on each
branch are almost decreasing, and the sets at incomparable nodes are almost disjoint. -/
@[expose] def IsTowerTreeOn (o B G : ZFSet.{u}) : Prop :=
  (∀ b ∈ B, ∀ c ∈ B, ∀ α ∈ o, (∀ ξ ∈ α, ξ ∈ b ↔ ξ ∈ c) → ∀ n ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair b α) n ∈ G ↔ ZFSet.pair (ZFSet.pair c α) n ∈ G) ∧
    (∀ b ∈ B, ∀ α ∈ o, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      k ∈ n ∧ ZFSet.pair (ZFSet.pair b α) n ∈ G) ∧
    (∀ b ∈ B, ∀ β ∈ o, ∀ α ∈ β, ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n →
      ZFSet.pair (ZFSet.pair b β) n ∈ G → ZFSet.pair (ZFSet.pair b α) n ∈ G) ∧
    ∀ b ∈ B, ∀ c ∈ B, ∀ ξ ∈ o, ξ ∈ b → ξ ∉ c → ∀ α ∈ o, ∀ β ∈ o, ξ ∈ α → ξ ∈ β →
      ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n →
        ZFSet.pair (ZFSet.pair b α) n ∈ G → ZFSet.pair (ZFSet.pair c β) n ∉ G

/-- In the model `M` there is a tower tree of height `ω₂` with more than `𝔠` cofinal branches. -/
@[expose] def ExistsTowerTreeIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ B ∈ M, (∀ b ∈ B, b ⊆ aleph2In M) ∧ ¬ HasInjectionIn M B (powersetIn M ZFSet.omega) ∧
    ∃ G ∈ M, IsTowerTreeOn (aleph2In M) B G

/-- A closed sentence expressing the existence of a tower tree in every transitive model. -/
theorem ExistsTowerTreeIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ ExistsTowerTreeIn M :=
  HasSentence.of_uniform (by
    unfold ExistsTowerTreeIn IsTowerTreeOn; uform_auto)

section Universe

open Set Cardinal UniverseCode

private noncomputable abbrev W := ord aleph2In_univ

/-- The sets at the nodes which are described by a set of triples. -/
private def sets (G : ZFSet.{0}) (b : Set TowerLevel) (α : TowerLevel) :
    Set ℕ :=
  {n | ZFSet.pair (ZFSet.pair (W.pow.enc b) (W.enc α)) (nat.enc n) ∈ G}

private theorem towerTree_iff {B : Set (Set TowerLevel)} {G : ZFSet.{0}} :
    IsTowerTreeOn (aleph2In (univ : Set ZFSet.{0})) (W.pow.subsetCode B) G ↔
      IsTowerTree B (sets G) := by
  have ha {b c : Set TowerLevel} {α β : TowerLevel} :
      (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n →
        ZFSet.pair (ZFSet.pair (W.pow.enc b) (W.enc β)) n ∈ G →
          ZFSet.pair (ZFSet.pair (W.pow.enc c) (W.enc α)) n ∈ G) ↔
        (sets G b β \ sets G c α).Finite := by
    refine nat.ex_iff.trans (Iff.trans ?_
      (exists_forall_lt_iff (P := fun n ↦ n ∈ sets G b β ∧ n ∉ sets G c α)))
    refine exists_congr fun k ↦ nat.all_iff.trans (forall_congr' fun n ↦
      imp_congr nat_mem_nat ?_)
    rw [not_and_not_right]
    rfl
  have hd {b c : Set TowerLevel} {α β : TowerLevel} :
      (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n →
        ZFSet.pair (ZFSet.pair (W.pow.enc b) (W.enc α)) n ∈ G →
          ZFSet.pair (ZFSet.pair (W.pow.enc c) (W.enc β)) n ∉ G) ↔
        (sets G b α ∩ sets G c β).Finite := by
    refine nat.ex_iff.trans (Iff.trans ?_
      (exists_forall_lt_iff (P := fun n ↦ n ∈ sets G b α ∧ n ∈ sets G c β)))
    refine exists_congr fun k ↦ nat.all_iff.trans (forall_congr' fun n ↦
      imp_congr nat_mem_nat ?_)
    rw [not_and]
    rfl
  refine and_congr ?_ (and_congr ?_ (and_congr ?_ ?_))
  · refine W.pow.all_subset_iff.trans (forall₂_congr fun b _ ↦ W.pow.all_subset_iff.trans
      (forall₂_congr fun c _ ↦ W.all_iff.trans (forall_congr' fun α ↦ imp_congr
        (all_mem_ord.trans (forall₂_congr fun ξ _ ↦ iff_congr W.enc_mem W.enc_mem)) ?_)))
    exact nat.all_iff.trans (Set.ext_iff (a := sets G b α) (b := sets G c α)).symm
  · refine W.pow.all_subset_iff.trans (forall₂_congr fun b _ ↦ W.all_iff.trans
      (forall_congr' fun α ↦ nat.all_iff.trans ?_))
    exact Iff.trans (forall_congr' fun k ↦ nat.ex_iff.trans (exists_congr fun n ↦
      and_congr_left' nat_mem_nat)) forall_exists_lt_iff
  · exact W.pow.all_subset_iff.trans (forall₂_congr fun b _ ↦ W.all_iff.trans
      (forall_congr' fun β ↦ all_mem_ord.trans (forall₂_congr fun α _ ↦ ha)))
  · exact W.pow.all_subset_iff.trans (forall₂_congr fun b _ ↦ W.pow.all_subset_iff.trans
      (forall₂_congr fun c _ ↦ W.all_iff.trans (forall_congr' fun ξ ↦ imp_congr W.enc_mem
        (imp_congr (not_congr W.enc_mem) (W.all_iff.trans (forall_congr' fun α ↦ W.all_iff.trans
          (forall_congr' fun β ↦ imp_congr ord_mem_ord (imp_congr ord_mem_ord hd))))))))

/-- In the universe of all sets the internal statement says that there is a tower tree with more
than `𝔠` cofinal branches. -/
theorem existsTowerTreeIn_univ_iff :
    ExistsTowerTreeIn (Set.univ : Set ZFSet.{0}) ↔ ExistsTowerTree := by
  constructor
  · rintro ⟨B, -, hB, hc, G, -, hG⟩
    obtain ⟨B, rfl⟩ := (W.pow.pow.mem_iff B).mp (mem_powersetIn_univ.mpr fun b hb ↦
      mem_powersetIn_univ.mpr (hB b hb))
    exact ⟨B, sets G, not_le.mp fun h ↦ hc (W.pow.le_continuum_iff.mpr h), towerTree_iff.mp hG⟩
  · rintro ⟨B, A, hc, hA⟩
    let C := (W.pow.pairs W).pairs nat
    let G := C.subsetCode {p | p.2 ∈ A p.1.1 p.1.2}
    have hG : sets G = A := by
      funext b α
      ext n
      exact C.enc_mem (a := ((b, α), n))
    exact ⟨W.pow.subsetCode B, mem_univ _, W.pow.all_subset_iff.mpr fun b _ ↦ W.subsetCode_subset b,
      fun h ↦ hc.not_ge (W.pow.le_continuum_iff.mp h), G, mem_univ _,
      towerTree_iff.mpr (hG.symm ▸ hA)⟩

end Universe

end TopologyByExample.Forcing
