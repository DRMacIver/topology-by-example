/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Refinement
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Following a branch in the tree of decreasing subsequences

Use the pair selected for the previous history and take the successor corresponding
to the current bit. The rule for choosing the pair is fixed across all branches.
If two branches have a common cluster point their successive choices must agree, so
they are the same branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {X τ f κ α r s e b c x A B : ZFSet.{u}}

/-- A step from the history `r`, taking the successor indicated by bit `α` of `b`. -/
def Step (M : Set ZFSet.{u}) [TransitiveModel M] (X τ f e b α r Y : ZFSet.{u}) : Prop :=
  ∃ A ∈ powersetIn M ZFSet.omega, ∃ B ∈ powersetIn M ZFSet.omega,
    apply e r = ZFSet.pair A B ∧ Siblings X τ f r A B ∧
      ((α ∈ b ∧ Y = A) ∨ (α ∉ b ∧ Y = B))

/-- The steps of a branch up to any given ordinal. -/
def Runs (M : Set ZFSet.{u}) [TransitiveModel M] (X τ f e b κ r : ZFSet.{u}) : Prop :=
  ∀ α ∈ κ, Step M X τ f e b α (restrict r α) (apply r α)

theorem Step.refines (h : Step M X τ f e b α r A) : Refines r A := by
  obtain ⟨A, -, B, -, -, hs, ⟨-, rfl⟩ | ⟨-, rfl⟩⟩ := h
  · exact hs.1
  · exact hs.2.1

/-- The choices made so far form a strictly decreasing history modulo finite sets. -/
theorem Runs.decreasing (h : Runs M X τ f e b κ r) (hk : κ.IsOrdinal)
    (hr : ZFSet.IsFunc κ (powersetIn M ZFSet.omega) r) : Decreasing κ r := by
  refine ⟨fun β hβ ↦ (h β hβ).refines.1, fun β hβ γ hγ hβγ ↦ ?_⟩
  have hβ' : β ∈ dom r := (dom_eq_of_isFunc hr).symm ▸ hβ
  have hm : β ∈ dom (restrict r γ) := by
    rw [dom_eq_of_isFunc (isFunc_restrict_of_subset hr (hk.isTransitive _ hγ))]
    exact hβγ
  have hs := (h γ hγ).refines.2 β hm
  rwa [apply_restrict (isFunction_of_isFunc hr) hβ' hβγ] at hs

/-- Ordinal recursion in the model follows each internal branch. -/
theorem Rule.exists_run (h : Rule M X τ f κ e) (hκ : κ ∈ M) (hk : κ.IsOrdinal)
    (hX : X ∈ M) (hτ : τ ∈ M) (hf : f ∈ M) (he : e ∈ M) (hb : b ∈ M) :
    ∃ r ∈ funsIn M κ (powersetIn M ZFSet.omega), Runs M X τ f e b κ r := by
  have hR := powersetIn_mem (M := M) omega_mem
  have hω : ZFSet.omega ∈ powersetIn M ZFSet.omega :=
    (mem_powersetIn omega_mem).mpr ⟨omega_mem, fun _ h ↦ h⟩
  refine exists_ord_seq_of_step hκ hk hR hω (Step := Step M X τ f e b) ?_ ?_
  · unfold Step Siblings Refines IsInfiniteSubOmega AlmostSubset ClusterAlong
    zfdef
  · intro α hα r hr hrf hprev
    have hruns : Runs M X τ f e b α r := hprev
    obtain ⟨A, hA, B, hB, heq, hs⟩ := h α hα r hr hrf (hruns.decreasing (hk.mem hα) hrf)
    by_cases hi : α ∈ b
    · exact ⟨A, hA, A, hA, B, hB, heq, hs, .inl ⟨hi, rfl⟩⟩
    · exact ⟨B, hB, A, hA, B, hB, heq, hs, .inr ⟨hi, rfl⟩⟩

/-- A cluster point distinguishes the two possible successors of a fixed history. -/
theorem Step.agree (h : Step M X τ f e b α r A) (h' : Step M X τ f e c α r B)
    (hx : x ∈ X) (ha : ClusterAlong τ f A x) (hb : ClusterAlong τ f B x) :
    (α ∈ b ↔ α ∈ c) ∧ A = B := by
  obtain ⟨U, -, V, -, he, hs, hu⟩ := h
  obtain ⟨U', -, V', -, he', -, hv⟩ := h'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans he')
  rcases hu with ⟨hi, rfl⟩ | ⟨hi, rfl⟩ <;> rcases hv with ⟨hj, rfl⟩ | ⟨hj, rfl⟩
  · exact ⟨iff_of_true hi hj, rfl⟩
  · exact (hs.2.2 x hx ha hb).elim
  · exact (hs.2.2 x hx hb ha).elim
  · exact ⟨iff_of_false hi hj, rfl⟩

/-- A common cluster point at every stage determines the whole branch. -/
theorem Runs.unique (h : Runs M X τ f e b κ r) (h' : Runs M X τ f e c κ s)
    (hk : κ.IsOrdinal) (hb : b ⊆ κ) (hc : c ⊆ κ)
    (hr : ZFSet.IsFunc κ (powersetIn M ZFSet.omega) r)
    (hs : ZFSet.IsFunc κ (powersetIn M ZFSet.omega) s) (hx : x ∈ X)
    (ha : ∀ α ∈ κ, ClusterAlong τ f (apply r α) x)
    (hb' : ∀ α ∈ κ, ClusterAlong τ f (apply s α) x) : b = c := by
  have he : ∀ α ∈ κ, (α ∈ b ↔ α ∈ c) ∧ apply r α = apply s α := by
    intro α hα
    induction α using ZFSet.inductionOn with
    | _ α ih =>
      have hr' := isFunc_restrict_of_subset hr (hk.isTransitive _ hα)
      have hs' := isFunc_restrict_of_subset hs (hk.isTransitive _ hα)
      have eq : restrict r α = restrict s α := by
        apply isFunc_ext hr' hs'
        intro β hβ
        have hβκ := hk.mem_trans hβ hα
        rw [apply_restrict (isFunction_of_isFunc hr) ((dom_eq_of_isFunc hr).symm ▸ hβκ) hβ,
          apply_restrict (isFunction_of_isFunc hs) ((dom_eq_of_isFunc hs).symm ▸ hβκ) hβ]
        exact (ih β hβ hβκ).2
      exact (h α hα).agree (eq.symm ▸ h' α hα) hx (ha α hα) (hb' α hα)
  exact ZFSet.ext fun α ↦
    ⟨fun h ↦ (he α (hb h)).1.mp h, fun h ↦ (he α (hc h)).1.mpr h⟩

end TopologyByExample.Forcing.InternalCube
