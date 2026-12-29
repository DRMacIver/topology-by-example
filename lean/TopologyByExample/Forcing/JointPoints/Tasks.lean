/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Control

/-!
# Tasks on one side

A coordinate task bounds the future range at the coordinate. A promise
task specifies an old condition and one of its promises. Keeping the
original pair as the task allows the residual to change before the task
is visited.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight ProperIteration FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J K L h θ t b w p : ZFSet.{u}}

/-- The requirements on the next control at task `w`. -/
def Secured (V : Set ZFSet.{u}) [TransitiveModel V] (I J K h w p t : ZFSet.{u}) :=
  (w ∈ I → ∃ U ∈ basis V I, SmallAt V w U ∧ Inside V I J K h t U) ∧
    (residual p (fst w) (snd w) ∈ keep p → ∃ B ∈ promises V I J,
      B ⊆ residual p (fst w) (snd w) ∧ ∀ U ∈ B, Inside V I J K h t U)

theorem Secured.mono (hs : Secured V I J K h w p t) (hb : Refines V I J b t) :
    Secured V I J K h w p b := by
  constructor
  · intro hw
    obtain ⟨U, hu, he, hi⟩ := hs.1 hw
    exact ⟨U, hu, he, hi.mono hb⟩
  intro hp
  obtain ⟨B, hB, he, hi⟩ := hs.2 hp
  exact ⟨B, hB, he, fun _ h ↦ (hi _ h).mono hb⟩

namespace Side

variable (S : Side V I J θ K L h)
include S

theorem def_secured : Definable3 V (Secured V I J K h) := by
  have hI := S.source.trans S.source.indices
  have hj := S.source.trans S.source.ideal
  have hd := S.def_inside
  have hr (w p : ℕ) :
      DefTerm V fun ρ ↦ residual (ρ p) (fst (ρ w)) (snd (ρ w)) :=
    .sep (P := fun U ρ ↦ Hits (ρ p) (fst (ρ w)) U) (defTerm_snd (.var w))
      (def_hits.app (.var (p + 1)) (defTerm_fst (.var (w + 1))) (.var 0))
  exact .and (.imp (.mem' (.var 0) (.const hI)) (.bex' (.const (basis_mem hI)) (.and
    (definable_smallAt.app (.var 1) (.var 0)) (hd.app (.var 3) (.var 0)))))
    (.imp (.mem' (hr 0 1) (.app1 def_keep (fun _ ↦ keep_mem) (.var 1)))
      (.bex' (.const (promises_mem hI hj)) (.and (.subset' (.var 0) (hr 1 2))
        (.ball' (.var 0) (hd.app (.var 4) (.var 0))))))

theorem prepare (H : Ideal V I J) (hw : w ∈ L) (hp : Cond V I J p) (hk : p ∈ L)
    (ht : t ∈ controls V I J K) :
    ∃ b ∈ controls V I J K, Refines V I J b t ∧ Secured V I J K h w p b := by
  obtain ⟨c, hc, hr, hs⟩ : ∃ c ∈ controls V I J K, Refines V I J c t ∧
      (w ∈ I → ∃ U ∈ basis V I, SmallAt V w U ∧ Inside V I J K h c U) := by
    by_cases hi : w ∈ I
    · obtain ⟨c, hc, hr, hs⟩ := S.control_point H ht hi hw
      exact ⟨c, hc, hr, fun _ ↦ hs⟩
    exact ⟨t, ht, .refl, fun h ↦ (hi h).elim⟩
  by_cases h : residual p (fst w) (snd w) ∈ keep p
  · obtain ⟨b, hb, hb', hb''⟩ := S.control_promise H hc (hp.promise H h) (S.target.promise hp hk h)
    refine ⟨b, hb, hb'.trans hr, fun hi ↦ ?_, fun _ ↦ hb''⟩
    obtain ⟨U, hu, he, hi⟩ := hs hi
    exact ⟨U, hu, he, hi.mono hb'⟩
  exact ⟨c, hc, hr, hs, fun h' ↦ (h h').elim⟩

end Side

end TopologyByExample.Forcing.CompactPoints.Joint
