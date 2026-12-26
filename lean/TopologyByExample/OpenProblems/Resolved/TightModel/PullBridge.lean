/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.GroupRows

/-!
# Passing finite requirements through an intermediate level

The level families are indexed by f and the reference nodes by c.
A requirement from a strictly lower level can be factored through
the highest level in a finite list.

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

variable {γ c : ZFSet.{u}}

/-- The reference nodes and families below γ satisfy the lifting requirement. -/
structure Earlier (γ c f : ZFSet.{u}) : Prop where
  /-- A reference prefix at each earlier height. -/
  node : ∀ α ∈ γ, apply c α ∈ level D.T α
  /-- A maximal family on each earlier cone. -/
  full : ∀ α ∈ γ, D.Full (level D.T α) (apply c α) (apply f α)
  /-- All changes of prefix are allowed. -/
  pull : ∀ β ∈ γ, ∀ α ∈ β, ∀ w ∈ level D.T β, ∀ F ∈ apply f α,
    D.pull α β (apply c α) w F ∈ apply f β

/-- All requirements at γ coming from earlier families. -/
def Inherited (γ c f X : ZFSet.{u}) :=
  ∃ α ∈ γ, ∃ w ∈ level D.T γ, ∃ F ∈ apply f α, X = D.pull α γ (apply c α) w F

/-- Every inherited requirement is admissible. -/
theorem inherited_test (hm : Merging D.T) (he : D.Earlier γ c f)
    (ha : a ∈ level D.T γ) (hx : D.Inherited γ c f X) :
    X ∈ D.tests (level D.T γ) a := by
  obtain ⟨α, hα, w, hw, F, hf, rfl⟩ := hx
  exact D.pull_test hm ((isOrdinal_aleph1In.mem (D.ht_level ha)).isTransitive _ hα)
    (he.node _ hα) hw ha ((he.full _ hα).sub hf)

/-- Factor a requirement through level β. -/
theorem bridge (hm : Merging D.T) (he : D.Earlier γ c f)
    (hb : β ∈ γ) (hab : α ∈ β ∨ α = β) (hw : w ∈ level D.T γ)
    (hf : F ∈ apply f α) :
    ∃ J ∈ apply f β, ∀ t ∈ D.T, γ ⊆ dom t → ∀ z ∈ D.rows γ,
      ZFSet.pair (source (apply c β) w t) (D.view (level D.T β) w z) ∈ J →
      ZFSet.pair t z ∈ D.pull α γ (apply c α) w F := by
  rcases hab with hab | rfl
  · have hg := isOrdinal_aleph1In.mem (D.ht_level hw)
    have hle := hg.isTransitive _ hb
    have ha := hle hab
    obtain ⟨ht, hd⟩ := ZFSet.mem_sep.mp hw
    obtain ⟨v, hv, hv', hvw⟩ := TreePoset.exists_restrict D.souslin ht
      (D.ht_level (he.node _ hb)) (hd.symm ▸ hle)
    have hl : v ∈ level D.T β := ZFSet.mem_sep.mpr ⟨hv, hv'⟩
    refine ⟨_, he.pull _ hb _ hab _ hl _ hf, fun t ht' hγ z hz h ↦ ?_⟩
    have hh := (D.pull_pull (F := F) hm ((hg.mem hb).isTransitive _ hab) hle
      (he.node _ ha) (he.node _ hb) hl hw ht' hz hγ).mp ((D.mem_pull ht' hz).mpr h)
    rwa [D.change_self hm hv ht hvw] at hh
  exact ⟨F, hf, fun _ ht _ _ hz h ↦ (D.mem_pull ht hz).mpr h⟩

/-- Finite lists of pulled requirements from one level admit a common answer. -/
theorem many_groups {ι : Type (u + 1)} [Finite ι] (hm : Merging D.T)
    (hab : α ⊆ β) (ha : a ∈ level D.T β) (hb : b ∈ level D.T α)
    (hh : D.Full (level D.T α) b H) (hy : y ∈ D.Y) (ht : t ∈ D.T) (hat : a ⊆ t)
    {g r : ι → ZFSet.{u}} (hg : ∀ i, g i ∈ H) (hr : ∀ i, r i ∈ level D.T β) :
    ∃ d ∈ D.T, t ⊆ d ∧ ∃ z ∈ D.rows β, ∀ i,
      ZFSet.pair (source b (r i) d) (D.view (level D.T α) (r i) z) ∈ g i := by
  have hj : ZFSet.range g ∈ b3FinSubsetsIn V H := by
    refine (mem_finSubsetsIn_iff hh.mem).mpr ⟨?_, (Set.finite_univ.image g).subset ?_⟩
    · intro x hx
      obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hx
      exact hg i
    intro x hx
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hx
    exact ⟨i, Set.mem_univ _, rfl⟩
  have hp := Set.finite_univ.image fun i ↦ replacePrefix b (r i)
  obtain ⟨d, hd, htd, z, hz, he⟩ := D.groups hm hab ha hb hh hj hy ht hat hp (by
    rintro _ ⟨i, -, rfl⟩
    exact ⟨D.change_level hm hb (hr i) hab, prefix_sub _ _⟩)
  exact ⟨d, hd, htd, z, hz, fun i ↦ he _ (hr i) ⟨i, Set.mem_univ _, rfl⟩ _
    (ZFSet.mem_range.mpr ⟨i, rfl⟩)⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
