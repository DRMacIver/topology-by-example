/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Promise
public import TopologyByExample.Forcing.Poset.Automorphism
public import TopologyByExample.Forcing.Forces.Truth
public import TopologyByExample.Forcing.Principles.CantorTrees
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Quiet sequences from symmetries of a forcing poset

Suppose that each condition has an extension below all sufficiently
late translates. In a generic filter, every true formula about names
is eventually true on their translates. Applying this to avoidance
of a coded open set gives the quiet flip witnesses for the lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel

open Forcing Forcing.TransitiveModel Filter

/-- A sequence of poset automorphisms coded in the ground model, with a
common extension below a tail of translates of each condition. -/
structure Symmetries {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V) where
  /-- Individual automorphisms. -/
  move : ℕ → PosetAutomorphism P
  /-- A ground code for the sequence. -/
  code : ZFSet.{u}
  /-- The code is in the ground model. -/
  mem : code ∈ V
  /-- The graph records the individual automorphisms. -/
  at_nat : ∀ n, apply code (zfNat n) = (move n).fn
  /-- The pointwise strengthening property. -/
  lower : ∀ p ∈ P.P, ∃ q, P.Le q p ∧ ∀ᶠ n in atTop, P.Le q (apply (move n).fn p)

namespace Symmetries

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  (S : Symmetries P) {G : Set ZFSet.{u}}

/-- Every condition in the generic filter has all its late translates
in that same filter. -/
theorem eventually_mem (hG : IsGeneric P G) {p : ZFSet.{u}} (hp : p ∈ G) :
    ∀ᶠ n in atTop, apply (S.move n).fn p ∈ G := by
  let D (q : ZFSet.{u}) := ∃ m ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, m ∈ j →
    ZFSet.pair q (apply (apply S.code j) p) ∈ P.le
  have hpV := trans P.P_mem (hG.subset hp)
  have hS := S.mem
  have hω : ZFSet.omega ∈ V := omega_mem
  have hle := P.le_mem
  have hD : Definable1 V D := by unfold D; zfdef
  obtain ⟨q, hq, ⟨m, hm, hd⟩, _⟩ := hG.meets_definable_denseBelow hp hD (by
    intro r hr hrp
    obtain ⟨s, hs, he⟩ := S.lower r hr
    obtain ⟨k, hk⟩ := eventually_atTop.1 he
    refine ⟨s, hs.mem_left, hs, zfNat k, zfNat_mem_omega _, fun j hj hkj ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.1 hj
    rw [S.at_nat]
    exact (hk n (zfNat_mem_iff.1 hkj).le).trans
      (((S.move n).le_iff _ hr _ (hG.subset hp)).1 hrp))
  obtain ⟨k, rfl⟩ := mem_omega_iff.1 hm
  filter_upwards [eventually_gt_atTop k] with n hn
  have h := hd _ (zfNat_mem_omega n) (zfNat_mem_iff.2 hn)
  rw [S.at_nat] at h
  exact hG.upward hq ((S.move n).apply_mem_P (hG.subset hp)) h

/-- The truth lemma and the symmetry lemma give eventual truth along
the orbit of any tuple of names. -/
theorem eventual_truth (hG : IsGeneric P G) (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}}
    (hm : ∀ i, ρ i ∈ V) (hn : ∀ i, IsName P.P (ρ i))
    (h : Realize (genericExtension V P.P G) φ (val G ∘ ρ)) :
    ∀ᶠ n in atTop, Realize (genericExtension V P.P G) φ
      (val G ∘ ((S.move n).autName ∘ ρ)) := by
  obtain ⟨p, hp, hf⟩ := (truth_lemma hG φ hm hn).1 h
  filter_upwards [S.eventually_mem hG hp] with n he
  exact (truth_lemma hG φ (ρ := (S.move n).autName ∘ ρ)
    (fun i ↦ (S.move n).autName_mem (hm i))
    (fun i ↦ (S.move n).isName_autName (hn i))).2
    ⟨_, he, ((S.move n).forces_autName_iff φ (hG.subset hp) hm hn).1 hf⟩

private def avoidsFormula : ZFFormula :=
  .ball 1 (.not (.subset 0 1))

private theorem avoids_iff {W : Set ZFSet.{u}} (hW : IsTransitiveClass W)
    {ρ : ℕ → ZFSet.{u}} (hρ : ρ 1 ∈ W) :
    Realize W avoidsFormula ρ ↔ ∀ s ∈ ρ 1, ¬ s ⊆ ρ 0 := by
  rw [avoidsFormula, realize_ball_of_transitive hW hρ]
  refine forall_congr' fun s ↦ forall_congr' fun hs ↦ ?_
  rw [realize_not, ZFFormula.realize_subset hW (by simpa using hW hρ hs)]
  rfl

/-- Avoidance of every basic open in the given code persists under all
sufficiently late changes of the point, with a fixed name for the code. -/
theorem eventual_avoidance (hG : IsGeneric P G) {x K : ZFSet.{u}}
    (hxm : x ∈ V) (hxn : IsName P.P x) (hKm : K ∈ V) (hKn : IsName P.P K)
    (hfixed : ∀ n, val G ((S.move n).autName K) = val G K)
    (h : ∀ s ∈ val G K, ¬ s ⊆ val G x) :
    ∀ᶠ n in atTop, ∀ s ∈ val G K, ¬ s ⊆ val G ((S.move n).autName x) := by
  let ρ := envCons x (fun _ ↦ K)
  have hm : ∀ i, ρ i ∈ V := fun | 0 => hxm | _ + 1 => hKm
  have hn : ∀ i, IsName P.P (ρ i) := fun | 0 => hxn | _ + 1 => hKn
  have hW := isTransitiveClass_genericExtension (M := V) trans P.P G
  have hK : val G K ∈ genericExtension V P.P G := ⟨K, hKm, hKn, rfl⟩
  have ht := (avoids_iff hW (ρ := val G ∘ ρ) hK).2 h
  filter_upwards [S.eventual_truth hG avoidsFormula hm hn ht] with n he
  have hm' : val G ((S.move n).autName K) ∈ genericExtension V P.P G := by
    rwa [hfixed]
  have h' := (avoids_iff hW (ρ := val G ∘ ((S.move n).autName ∘ ρ)) hm').1 he
  change ∀ s ∈ val G ((S.move n).autName K), ¬ s ⊆ val G ((S.move n).autName x) at h'
  rwa [hfixed] at h'

end Symmetries

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel
