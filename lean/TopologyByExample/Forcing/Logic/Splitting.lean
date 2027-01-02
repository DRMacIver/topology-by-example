/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CubeConvergence

/-!
# Splitting families with an explicit indexing map

A family on ω indexed by I is a function from I to P(ω). Its range
need not inject into I in the absence of Choice. Transposing the
incidence relation in either direction requires no such injection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})


/-- Both colours occur cofinally often on A. -/
def Splits (w A S : M.Domain) : Prop :=
  (∀ k ∈ w, ∃ n ∈ A, k ∈ n ∧ n ∈ S) ∧ ∀ k ∈ w, ∃ n ∈ A, k ∈ n ∧ n ∉ S

derive_membership Splits

/-- An I-indexed family of subsets of ω splitting every infinite subset of ω. -/
def IndexedSplitting (w I g : M.Domain) : Prop :=
  Subsets M I w g ∧ ∀ A, A ⊆ w → Cofinal M w A →
    ∃ i ∈ I, ∃ S, M.Edge g i S ∧ Splits M w A S

derive_membership IndexedSplitting

/-- There is an I-indexed splitting family. -/
def HasSplitting (w I : M.Domain) : Prop := ∃ g, IndexedSplitting M w I g

derive_membership HasSplitting

variable {M} {w A S X Y f g I : M.Domain}

theorem not_cofinally_iff {P : M.Domain → Prop} :
    (¬ ∀ k ∈ w, ∃ n ∈ A, k ∈ n ∧ P n) ↔ OnTail M w A (fun n => ¬ P n) := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro e
    refine h fun k hk => Classical.byContradiction ?_
    exact fun t => e ⟨k, hk, fun n hn hkn hp => t ⟨n, hn, hkn, hp⟩⟩
  · rintro ⟨k, hk, h⟩ t
    obtain ⟨n, hn, hkn, hp⟩ := t k hk
    exact h n hn hkn hp

theorem not_splits_iff : ¬ Splits M w A S ↔
    (OnTail M w A fun n => n ∈ S) ∨ OnTail M w A (fun n => n ∉ S) := by
  unfold Splits
  rw [Classical.not_and_iff_not_or_not, not_cofinally_iff, not_cofinally_iff, or_comm]
  simp only [Classical.not_not]

namespace Cube

/-- Incidence of the transposed matrix. -/
def Transposes (M : MembershipModel.{u}) (X Y f g : M.Domain) : Prop :=
  ∀ x ∈ X, ∀ y ∈ Y, Bit M f x y ↔ Bit M g y x

derive_membership Transposes

theorem Transposes.symm (h : Transposes M X Y f g) : Transposes M Y X g f :=
  fun y hy x hx => (h x hx y hy).symm

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem transpose (X Y f : M.Domain) :
    ∃ g, M.Maps Y (M.power X) g ∧ Transposes M X Y f g := by
  have hd : M.RelDef fun y s => ∀ x, x ∈ s ↔ x ∈ X ∧ Bit M f x y := by set_definable
  have ht (y) (_ : y ∈ Y) :
      ∃ s ∈ M.power X, ∀ x, x ∈ s ↔ x ∈ X ∧ Bit M f x y :=
    ⟨M.cut X (fun x => Bit M f x y), mem_power.mpr (cut_subset _ _), fun _ => mem_cut⟩
  obtain ⟨g, hg, e⟩ := hd.maps Y (M.power X) ht fun _ _ _ _ _ _ hs ht =>
    ext fun x => (hs x).trans (ht x).symm
  refine ⟨g, hg, fun x hx y hy => ?_⟩
  obtain ⟨s, _, he⟩ := hg.total hy
  rw [bit_iff hg he, ((e y s).mp he).2.2 x]
  exact ⟨fun h => ⟨hx, h⟩, And.right⟩

omit [M.Has .separation] [M.Has .union] in
theorem Transposes.stable_iff (h : Transposes M w I f g) (hg : M.Maps I (M.power w) g)
    (ha : A ⊆ w) :
    Stable M w I f A ↔ ∀ i ∈ I, ∀ S, M.Edge g i S → ¬ Splits M w A S := by
  have eq (i) (hi : i ∈ I) (s) (he : M.Edge g i s) (n) (hn : n ∈ A) :
      Bit M f n i ↔ n ∈ s := (h n (ha _ hn) i hi).trans (bit_iff hg he)
  constructor
  · intro hs i hi s he
    apply not_splits_iff.mpr
    exact (hs i hi).imp (fun p => p.weaken fun n hn => (eq _ hi _ he n hn).mp)
      (fun p => p.weaken fun n hn nt t => nt ((eq _ hi _ he n hn).mpr t))
  · intro hs i hi
    obtain ⟨s, _, he⟩ := hg.total hi
    exact (not_splits_iff.mp (hs i hi s he)).imp
      (fun p => p.weaken fun n hn => (eq _ hi _ he n hn).mpr)
      (fun p => p.weaken fun n hn nt t => nt ((eq _ hi _ he n hn).mp t))

/-- Sequential compactness of the binary cube on I, with the same internal
indices, sequences and subsets of ω on both sides. -/
theorem seqCompact_iff (hw : M.Naturals w) (I : M.Domain) :
    SeqCompact M w (M.power I) (opens w I) ↔ ¬ HasSplitting M w I := by
  rw [seqCompact_iff_stable hw]
  constructor
  · rintro h ⟨g, ⟨B, hB, hg⟩, hs⟩
    obtain rfl := hB.eq_power
    obtain ⟨f, hf, ht⟩ := transpose I w g
    obtain ⟨A, ha, hc, hp⟩ := h f hf
    obtain ⟨i, hi, S, he, hsplit⟩ := hs A ha hc
    exact (ht.symm.stable_iff hg ha).mp hp i hi S he hsplit
  · intro h f _
    obtain ⟨g, hg, ht⟩ := transpose w I f
    apply Classical.byContradiction
    intro he
    refine h ⟨g, ⟨_, power_spec _, hg⟩, fun A ha hc => ?_⟩
    apply Classical.byContradiction
    intro hn
    refine he ⟨A, ha, hc, (ht.stable_iff hg ha).mpr ?_⟩
    exact fun i hi S e hs => hn ⟨i, hi, S, e, hs⟩

end Cube

end TopologyByExample.Forcing.MembershipModel.Topology
