/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Auxiliary

/-!
# A ground parameter for the iteration

The same parameters can be used at every stage. The tests of the
parameter are absolute between extensions having the same countable
subsets of the old sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Rule

open Germ Program TreePoset Levels CaptureFormula

variable {Ω π A r s q w E Q c k Z Y δ J D : ZFSet.{u}}

variable {N : Device.{u}} {U b T R : ZFSet.{u}}

open CaptureTraces

variable {H j C F W t η a : ZFSet.{u}}

open CreatureQSet CaptureGuides CaptureStart CaptureFrame

variable {M O : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel O]

/-- Ground data for signs as well as prediction and column coding. -/
structure Spec (M : Set ZFSet.{u}) [TransitiveModel M] (S X A : ZFSet.{u}) where
  /-- The ordinary prediction parameters. -/
  base : CaptureFormula.Data M S X A
  /-- The generating algebra is computed from this basis. -/
  seed : CaptureEvents.Basis M S A
  /-- The column family. -/
  params : Params M
  /-- A numbering of letters. -/
  L : ZFSet.{u}
  /-- The numbering satisfies the required laws. -/
  letters : Letters M L
  /-- The four fixed numerical predicates. -/
  device : Device.{u}
  /-- The token used by the predicates. -/
  q : ZFSet.{u}
  /-- The token belongs to the ground model. -/
  num : q ∈ M
  /-- The predicates compute the intended values. -/
  accurate : device.Correct q
  /-- Index vertices. -/
  w : ZFSet.{u}
  /-- The vertices are numbered in the ground model. -/
  vertices : w ∈ M
  /-- Different indices mean different vertices. -/
  distinct : IsInjection (aleph1In M) X w
  /-- The prescribed tags, pools and signs. -/
  H : ZFSet.{u}
  /-- All the assignments are fixed before the iteration. -/
  rows : H ∈ M

namespace Spec

variable (s : Spec M S X A)

/-- All the data for simultaneous prediction and sign requests. -/
def key :=
  parameters S A s.w s.q s.H flat
    (CaptureFormula.pack s.base.J (finSeqs ZFSet.omega) s.base.e (ran s.base.R))
    (token M s.L s.params.x) (aleph1In M) {∅}

theorem key_mem : s.key ∈ M :=
  parameters_mem s.base.domain s.base.generators s.vertices s.num s.rows levels_flat.mem
    (CaptureFormula.pack_mem s.base.mem (finSeqs_mem_of_mem omega_mem)
      s.base.num s.base.recode.candidate.mem)
    (token_mem s.letters s.params.family.mem) aleph1In_mem (singleton_mem (empty_mem M))

theorem fan_read (hmv : M ⊆ V) (h₁ : aleph1In V = aleph1In M)
    (he : B = generated V S A) (hj : j ∈ V) (ht : t ∈ V) :
    fanAux s.device V R s.key j W t ↔
      Signed s.device S B (aleph1In V) {∅} flat s.w s.q (apply s.H (ZFSet.pair j t)) R ∧
        (ZFSet.IsFunc ZFSet.omega ZFSet.omega W → Predicting (apply R ∅) s.base.e W
          (ran s.base.R)) ∧
        (¬ ZFSet.IsFunc ZFSet.omega ZFSet.omega W →
          CaptureSmall.Codes V s.L s.params.x W (apply R ∅)) := by
  rw [he, h₁, key, fan_unpack (hmv s.base.domain) (hmv s.base.generators) (hmv s.vertices)
    (hmv s.num) (hmv s.rows) levels_flat.mem
    (CaptureFormula.pack_mem (hmv s.base.mem) (finSeqs_mem_of_mem omega_mem)
      (hmv s.base.num) (hmv s.base.recode.candidate.mem))
    (hmv (token_mem s.letters s.params.family.mem)) (hmv aleph1In_mem)
    (singleton_mem (empty_mem V)) hj ht, speed_iff (hmv s.base.mem) s.base.pair
      (hmv s.base.num) (hmv s.base.recode.candidate.mem),
    extra_iff hmv h₁ s.letters s.params.family.mem]

theorem tree_read (hmv : M ⊆ V) (h₁ : aleph1In V = aleph1In M)
    (he : B = generated V S A) (hj : j ∈ V) (hη : η ∈ V) :
    treeAux s.device V R s.key j π η ↔
      Signed s.device S B (aleph1In V) (aleph1In V) π s.w s.q
        (apply s.H (ZFSet.pair j (apply s.w η))) R := by
  rw [he, h₁]
  exact tree_unpack (hmv s.base.domain) (hmv s.base.generators) (hmv s.vertices)
    (hmv s.num) (hmv s.rows) levels_flat.mem
    (CaptureFormula.pack_mem (hmv s.base.mem) (finSeqs_mem_of_mem omega_mem)
      (hmv s.base.num) (hmv s.base.recode.candidate.mem))
    (hmv (token_mem s.letters s.params.family.mem)) (hmv aleph1In_mem)
    (singleton_mem (empty_mem V)) hj hη

theorem fan_absolute (hmv : M ⊆ V) (h₁ : aleph1In V = aleph1In M)
    (h : FixedCounts V O) (hj : j ∈ V) (ht : t ∈ V) :
    fanAux s.device O R s.key j W t ↔ fanAux s.device V R s.key j W t := by
  rw [s.fan_read hmv h₁ rfl hj ht, s.fan_read (hmv.trans h.sub) (h.aleph1.trans h₁)
    (h.generated_eq (s.seed.mono hmv)).symm (h.sub hj) (h.sub ht), h.aleph1]
  have he : CaptureSmall.Codes O s.L s.params.x W (apply R ∅) ↔
      CaptureSmall.Codes V s.L s.params.x W (apply R ∅) := by
    constructor
    · intro hh
      exact ⟨hh.high, h.aleph1 ▸ hh.right⟩
    intro hh
    exact ⟨hh.high, h.aleph1.symm ▸ hh.right⟩
  rw [he]

theorem tree_absolute (hmv : M ⊆ V) (h₁ : aleph1In V = aleph1In M)
    (h : FixedCounts V O) (hj : j ∈ V) (hη : η ∈ V) :
    treeAux s.device O R s.key j π η ↔ treeAux s.device V R s.key j π η := by
  rw [s.tree_read hmv h₁ rfl hj hη, s.tree_read (hmv.trans h.sub) (h.aleph1.trans h₁)
    (h.generated_eq (s.seed.mono hmv)).symm (h.sub hj) (h.sub hη), h.aleph1]

end Spec

end Rule

end TopologyByExample.Forcing.CaptureSmall
