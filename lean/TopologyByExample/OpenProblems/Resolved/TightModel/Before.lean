/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.CommonCut

/-!
# Reading a lifted test below a cut

A witness on a shorter source for a lifted test translates to
a witness strictly below the cut for the original test.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight

namespace Filters

variable {D : Chart V} (S : D.Filters) {γ c : ZFSet.{u}}

/-- An earlier success on the translated path. -/
def Before (δ α w F x : ZFSet.{u}) :=
  ∃ d ∈ D.T, dom d ∈ δ ∧ apply S.c α ⊆ d ∧ d ⊆ replacePrefix (apply S.c α) w ∧
    ZFSet.pair d x ∈ F

/-- Membership at the full height follows by persistence. -/
theorem before_up (hm : Merging D.T) (ha : α ∈ δ) (hw : w ∈ level D.T δ)
    (hf : F ∈ apply S.f α) (hx : x ∈ D.rows α) (he : S.Before δ α w F x) :
    ZFSet.pair (replacePrefix (apply S.c α) w) x ∈ F := by
  have ho := isOrdinal_aleph1In.mem (D.ht_level hw)
  have hα := isOrdinal_aleph1In.isTransitive _ (D.ht_level hw) ha
  have hu := D.change_level hm (S.node hα) hw (ho.isTransitive _ ha)
  obtain ⟨d, hd, -, hb, hs, hp⟩ := he
  exact (ZFSet.mem_sep.mp ((S.full hα).sub hf)).2.1 d hd hb _ (ZFSet.mem_sep.mp hu).1
    hs x hx hp

/-- Undo the change of source in an earlier witness. -/
theorem before_of_pull (hm : Merging D.T) (ha : α ∈ β) (hb : β ∈ δ)
    (ht : t ∈ level D.T δ) (hv : v ∈ level D.T β)
    (hd : d ∈ D.T) (hbd : apply S.c β ⊆ d)
    (hdt : d ⊆ replacePrefix (apply S.c β) t) (he : dom d ∈ δ)
    (hy : y ∈ D.rows β) (hp : ZFSet.pair d y ∈ D.pull α β (apply S.c α) v F) :
    S.Before δ α (replacePrefix v t) F (D.view (level D.T α) v y) := by
  have hβ := D.ht_level hv
  have hα := isOrdinal_aleph1In.isTransitive _ hβ ha
  have hle := (isOrdinal_aleph1In.mem hβ).isTransitive _ ha
  have hbt := (isOrdinal_aleph1In.mem (D.ht_level ht)).isTransitive _ hb
  have hc := S.node hα
  have hw := S.node hβ
  have hlen : β ⊆ dom d := by rw [← (ZFSet.mem_sep.mp hw).2]; exact dom_sub hbd
  have hh := D.source_node hm hle hc hv hd hlen
  obtain ⟨hu, heu⟩ := ZFSet.mem_sep.mp (D.change_level hm hc hv hle)
  have hdu : dom (replacePrefix (apply S.c α) v) ⊆ dom d := by rw [heu]; exact hlen
  refine ⟨_, hh.1, ?_, hh.2, ?_, (D.mem_pull hd hy).mp hp⟩
  · rwa [source, (D.bare hm).shift_dom hu hd hdu]
  have hs := D.change_level hm hw ht hbt
  have hh' := (D.bare hm).shift_mono hd (ZFSet.mem_sep.mp hs).1 hdt hu hdu
  rw [D.overwrite hm hu (ZFSet.mem_sep.mp hw).1 (ZFSet.mem_sep.mp ht).1
    (by rw [(ZFSet.mem_sep.mp hw).2, heu])
    (by rw [heu, (ZFSet.mem_sep.mp ht).2]; exact hbt)] at hh'
  rw [D.nested hm (ZFSet.mem_sep.mp hc).1 (ZFSet.mem_sep.mp hv).1
    (by rw [(ZFSet.mem_sep.mp hc).2, (ZFSet.mem_sep.mp hv).2]; exact hle)]
  exact hh'

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
