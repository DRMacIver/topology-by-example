/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Internal
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax
import all TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import all TopologyByExample.Forcing.IndependentSplitting.Internal
import TopologyByExample.Forcing.Examples.CohenGaps

/-!
# Node systems without convergent sequences in a transitive model

Let `O` be the set of countable ordinals of a transitive model `M`. A sequence of subsets of `O` is
coded by a set `w` of pairs `(j, η)`. The principle for the model says that there are an indexing
and a set of codes of nodes such that, at each branch of the model, every sequence of nonempty
traces in the model has a member of `O` which belongs to infinitely many terms. Being a trace is
absolute, so that no certificates are needed. The principle is expressed by a closed sentence of set
theory.

* `row`: the terms of a coded sequence;
* `NoVanishingTracesIn`: each sequence of nonempty traces has an element in infinitely many terms;
* `SequenceFreeNodesIn`, `SequenceFreeNodesIn.exists_sentence`: the principle.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel
open TopologyByExample.Forcing (rnd_pureDelta0_pairPairMem)

/-- The term with number `j` of the sequence of subsets of `O` coded by `w`. -/
def row (O w : ZFSet.{u}) (j : ℕ) : Set ZFSet.{u} := {x | x ∈ O ∧ ZFSet.pair (zfNat j) x ∈ w}

/-- The set `W` is a trace in `O` for the indexing `e` and the sets of numbers coded by `h`. -/
def IsTraceBy (O e h : ZFSet.{u}) (W : Set ZFSet.{u}) : Prop :=
  IsTrace {x | x ∈ O} (· ∈ ·) (idx e) (fun γ n ↦ ZFSet.pair γ (zfNat n) ∈ h) W

section Principle

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- For each sequence of nonempty traces in the model some countable ordinal of the model belongs to
infinitely many of them. -/
def NoVanishingTracesIn (e h : ZFSet.{u}) : Prop :=
  ∀ w ∈ M, (∀ j, (row (aleph1In M) w j).Nonempty) →
    (∀ j, IsTraceBy (aleph1In M) e h (row (aleph1In M) w j)) →
      ∃ γ ∈ aleph1In M, {j | ZFSet.pair (zfNat j) γ ∈ w}.Infinite

/-- Some node system of the model has no nontrivial convergent sequence at any of its branches. -/
def SequenceFreeNodesIn : Prop :=
  ∃ e ∈ M, IsIndexing (aleph1In M) e ∧ ∃ g ∈ M, ∀ s ∈ M, s ⊆ aleph1In M → ∀ r ∈ M,
    r ⊆ aleph1In M → ∀ h ∈ M, IsBranchSet (aleph1In M) g s r h → NoVanishingTracesIn M e h

end Principle

/-! ### The sentence -/

section Sentence

open PureDelta0 MillerSyntax SparseAgreementIn

private def TraceAt (w O e h W j : ZFSet.{u}) : Prop :=
  ∀ γ ∈ O, ∀ η ∈ γ, ZFSet.pair j η ∈ W → ∀ n ∈ w, ZFSet.pair (ZFSet.pair γ η) n ∈ e →
    ZFSet.pair γ n ∈ h → (∀ ζ ∈ γ, ZFSet.pair j ζ ∈ W → ∀ m ∈ n,
      ¬ZFSet.pair (ZFSet.pair γ ζ) m ∈ e) → ZFSet.pair j γ ∈ W

private theorem traceAt_def (w O e h W j : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    TraceAt (ρ w) (ρ O) (ρ e) (ρ h) (ρ W) (ρ j)) :=
  ball O (ball 0 ((pair_mem (j + 2) 0 (W + 2)).imp (ball (w + 2) ((rnd_pureDelta0_pairPairMem 2 1 0
    (e + 3)).imp
    ((pair_mem 2 0 (h + 3)).imp ((ball 2 ((pair_mem (j + 4) 0 (W + 4)).imp (ball 1
      (rnd_pureDelta0_pairPairMem 4 1 0 (e + 5)).not))).imp (pair_mem (j + 3) 2 (W + 3))))))))

private theorem traceAt_iff {M : Set ZFSet.{u}} [TransitiveModel M] {e h W : ZFSet.{u}}
    (he : IsIndexing (aleph1In M) e) (j : ℕ) :
    TraceAt ZFSet.omega (aleph1In M) e h W (zfNat j) ↔
      IsTraceBy (aleph1In M) e h (row (aleph1In M) W j) := by
  have hO {γ η : ZFSet.{u}} (hγ : γ ∈ aleph1In M) (hη : η ∈ γ) : η ∈ aleph1In M :=
    isOrdinal_aleph1In.isTransitive _ hγ hη
  constructor
  · intro H
    refine ⟨fun x hx ↦ hx.1, fun γ hγ ⟨η, hη, h1, h2, h3⟩ ↦ ⟨hγ, H γ hγ η h1 hη.2 _
      (zfNat_mem_omega _) ((he.pair_mem_iff hγ h1).mpr rfl) h2 fun ζ hζ h4 m hm h5 ↦ ?_⟩⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hm)
    obtain rfl := (he.pair_mem_iff hγ hζ).mp h5
    exact (h3 ζ ⟨hO hγ hζ, h4⟩ hζ).not_gt (zfNat_mem_iff.mp hm)
  · intro H γ hγ η hη h1 n hn h2 h3 h4
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain rfl := (he.pair_mem_iff hγ hη).mp h2
    refine (H.mem_of_hits γ hγ ⟨η, ⟨hO hγ hη, h1⟩, hη, h3, fun ζ hζ hr ↦ ?_⟩).2
    by_contra! hlt
    exact h4 ζ hr hζ.2 _ (zfNat_mem_iff.mpr hlt) ((he.pair_mem_iff hγ hr).mpr rfl)

private def VanishingFreeAt (T : Set ZFSet.{u}) (w O e h : ZFSet.{u}) : Prop :=
  ∀ W ∈ T, (∀ j ∈ w, ∃ x ∈ O, ZFSet.pair j x ∈ W) → (∀ j ∈ w, TraceAt w O e h W j) →
    ∃ γ ∈ O, ∀ m ∈ w, ∃ j ∈ w, m ∈ j ∧ ZFSet.pair j γ ∈ W

private theorem vanishingFreeAt_def (w O e h : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    VanishingFreeAt T (ρ w) (ρ O) (ρ e) (ρ h)) :=
  .all (((ball (w + 1) (bex (O + 2) (pair_mem 1 0 2))).imp
    ((ball (w + 1) (traceAt_def (w + 2) (O + 2) (e + 2) (h + 2) 1 0)).imp
      (bex (O + 1) (ball (w + 2) (bex (w + 3) ((mem 1 0).and (pair_mem 0 2 3))))))).toPureFormula)

private theorem vanishingFreeAt_iff {M : Set ZFSet.{u}} [TransitiveModel M] {e h : ZFSet.{u}}
    (he : IsIndexing (aleph1In M) e) :
    VanishingFreeAt M ZFSet.omega (aleph1In M) e h ↔ NoVanishingTracesIn M e h := by
  have hω {P : ZFSet.{u} → Prop} : (∀ j ∈ ZFSet.omega.{u}, P j) ↔ ∀ j : ℕ, P (zfNat j) :=
    ⟨fun H j ↦ H _ (zfNat_mem_omega j), fun H j hj ↦ by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact H j⟩
  refine forall₂_congr fun W _ ↦ imp_congr hω (imp_congr (hω.trans (forall_congr' fun j ↦
    traceAt_iff he j)) (exists_congr fun γ ↦ and_congr_right fun _ ↦ hω.trans ?_))
  rw [Set.infinite_iff_exists_gt]
  refine forall_congr' fun m ↦ ⟨?_, ?_⟩
  · rintro ⟨j, hj, h1, h2⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact ⟨j, h2, zfNat_mem_iff.mp h1⟩
  · rintro ⟨j, h2, h1⟩
    exact ⟨_, zfNat_mem_omega j, zfNat_mem_iff.mpr h1, h2⟩

private def SequenceStatement : Body.{0} := fun T w o _ _ _ _ ↦
  ∃ e ∈ T, IndexAt w o e ∧ ∃ g ∈ T, ∀ s ∈ T, s ⊆ o → ∀ r ∈ T, r ⊆ o → ∀ h ∈ T,
    BranchAt T w o g s r h → VanishingFreeAt T w o e h

private theorem sequenceStatement_def : Expressible SequenceStatement :=
  .ex ((indexAt_def 6 5 0).toPureFormula.and (.ex (.all ((subset 0 7).toPureFormula.imp
    (.all ((subset 0 8).toPureFormula.imp (.all ((branchAt_def 10 9 3 2 1 0).imp
      (vanishingFreeAt_def 10 9 4 0)))))))))

private theorem sequenceStatement_iff (M : Set ZFSet.{0}) [TransitiveModel M] :
    Interpreted SequenceStatement M ↔ SequenceFreeNodesIn M := by
  refine exists_congr fun e ↦ and_congr_right fun _ ↦ ?_
  have h1 : IndexAt ZFSet.omega (aleph1In M) e ↔ IsIndexing (aleph1In M) e :=
    ⟨fun h ↦ ⟨h.1, h.2⟩, fun h ↦ ⟨h.exists_unique, h.injective⟩⟩
  refine (and_congr_left' h1).trans (and_congr_right fun he ↦ exists_congr fun g ↦
    and_congr_right fun _ ↦ forall₂_congr fun s hs ↦ imp_congr_right fun _ ↦
      forall₂_congr fun r hr ↦ imp_congr_right fun _ ↦ forall₂_congr fun h _ ↦
        imp_congr ?_ (vanishingFreeAt_iff he))
  refine forall₂_congr fun γ hγ ↦ ?_
  have hγM := trans aleph1In_mem hγ
  have ha := inter_mem hs hγM
  have hb := inter_mem hr hγM
  constructor
  · exact fun h ↦ h _ ha (isMeet_iff.mpr rfl) _ hb (isMeet_iff.mpr rfl) _ (pair_mem ha hb) rfl
  · rintro h a - ha b - hb c - rfl
    rw [isMeet_iff.mp ha, isMeet_iff.mp hb]
    exact h

/-- A closed sentence for the principle. -/
theorem SequenceFreeNodesIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ SequenceFreeNodesIn M) :=
  MillerSyntax.closed sequenceStatement_def SequenceFreeNodesIn sequenceStatement_iff

end Sentence

end TopologyByExample.IndependentSplitting
