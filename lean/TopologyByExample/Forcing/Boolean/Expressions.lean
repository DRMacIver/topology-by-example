/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.Forcing

/-!
# Set operations on names

Membership and inclusion are Boolean values. The power set is a name for the
power set computed in the extension. Its elements can include new subsets
even when the argument is a ground set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset.Name

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

@[simp, forcing_simps]
theorem env_zero (σ : P.Name) (l : List P.Name) : env (σ :: l) 0 = σ := rfl

@[simp, forcing_simps]
theorem env_succ (σ : P.Name) (l : List P.Name) (i : ℕ) :
    env (σ :: l) (i + 1) = env l i := rfl

/-- The power set computed in the extension. -/
def powerset (σ : P.Name) : P.Name :=
  name% P [x := σ] in V => powersetIn V x

@[simp, forcing_simps]
theorem eval_powerset (σ : P.Name) (hg : IsGeneric P G) :
    σ.powerset.eval hg = powersetIn (M.extend P hg).carrier (σ.eval hg) := by
  simp only [powerset, forcing_simps]

/-- The truth value of equality in the extension. -/
def equal (σ τ : P.Name) : P.completion :=
  forcing% P [x := σ, y := τ] in _V => x = y

@[forcing_simps]
theorem point_equal (σ τ : P.Name) (hg : IsGeneric P G) :
    hg.point (σ.equal τ) ↔ σ.eval hg = τ.eval hg := by
  simp only [equal, forcing_simps]

/-- The truth value of membership. -/
def belongs (σ τ : P.Name) : P.completion :=
  forcing% P [x := σ, y := τ] in _V => x ∈ y

@[forcing_simps]
theorem point_belongs (σ τ : P.Name) (hg : IsGeneric P G) :
    hg.point (σ.belongs τ) ↔ σ.eval hg ∈ τ.eval hg := by
  simp only [belongs, forcing_simps]

/-- The truth value of inclusion. -/
def subset (σ τ : P.Name) : P.completion :=
  forcing% P [x := σ, y := τ] in _V => x ⊆ y

@[forcing_simps]
theorem point_subset (σ τ : P.Name) (hg : IsGeneric P G) :
    hg.point (σ.subset τ) ↔ σ.eval hg ⊆ τ.eval hg := by
  simp only [subset, forcing_simps]

theorem belongs_powerset (σ τ : P.Name) : σ.belongs τ.powerset = σ.subset τ := by
  forcing_ext G hg
  rw [mem_powersetIn (τ.mem_extend hg), and_iff_right (σ.mem_extend hg)]

theorem map_equal {Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q) (σ τ : P.Name) :
    (σ.map i).equal (τ.map i) = i.internalHom (σ.equal τ) := by
  forcing_ext G hg

theorem map_belongs {Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q) (σ τ : P.Name) :
    (σ.map i).belongs (τ.map i) = i.internalHom (σ.belongs τ) := by
  forcing_ext G hg

theorem map_subset {Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q) (σ τ : P.Name) :
    (σ.map i).subset (τ.map i) = i.internalHom (σ.subset τ) := by
  forcing_ext G hg

/-- Equality in one extension holds throughout a cone around its generic. -/
theorem eq_on_cone {σ τ : P.Name} (hg : IsGeneric P G) (he : σ.eval hg = τ.eval hg) :
    ∃ p ∈ G, ∀ H (hh : IsGeneric P H), p ∈ H → σ.eval hh = τ.eval hh := by
  obtain ⟨p, hp, h⟩ := (hg.point_apply _).mp ((point_equal _ _ hg).mpr he)
  exact ⟨p, hp, fun _ hh hm ↦ (point_equal _ _ hh).mp ⟨p, hm, h⟩⟩

/-- Membership in one extension holds throughout a cone around its generic. -/
theorem mem_on_cone {σ τ : P.Name} (hg : IsGeneric P G) (he : σ.eval hg ∈ τ.eval hg) :
    ∃ p ∈ G, ∀ H (hh : IsGeneric P H), p ∈ H → σ.eval hh ∈ τ.eval hh := by
  obtain ⟨p, hp, h⟩ := (hg.point_apply _).mp ((point_belongs _ _ hg).mpr he)
  exact ⟨p, hp, fun _ hh hm ↦ (point_belongs _ _ hh).mp ⟨p, hm, h⟩⟩

end TopologyByExample.Forcing.ForcingPoset.Name
