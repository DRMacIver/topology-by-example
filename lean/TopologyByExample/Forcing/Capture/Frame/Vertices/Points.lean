/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Meeting
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# The vertex set and its enumeration

The chosen points form an internal set of reals, indexed injectively by
the first uncountable ordinal. Its countable subsets are exactly those
internal subsets bounded in the enumeration. Each tree contains points
arbitrarily far out in this enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A T x α β ξ : ZFSet.{u}}

/-- Every Cantor real is a function from the natural numbers to themselves. -/
theorem cantor_sub_omega : cantorRealsIn V ⊆ omegaFunsIn V := by
  intro x hx
  obtain ⟨hx, hf⟩ := mem_cantorRealsIn.mp hx
  exact mem_omegaFunsIn.mpr ⟨hx, isFunc_mono_right hf fun _ h ↦
    isOrdinal_omega.isTransitive.mem_trans h (zfNat_mem_omega 2)⟩

namespace Construction

variable (c : Construction V)

/-- The vertices are reals in the Baire space coding. -/
theorem reals : c.X ⊆ omegaFunsIn V := fun _ h ↦ cantor_sub_omega (c.points h)

/-- The enumeration of the vertices belongs to the model. -/
theorem indexed : ∃ u ∈ V, IsInjection (aleph1In V) (omegaFunsIn V) u ∧ ran u = c.X ∧
    ∀ ξ ∈ aleph1In V, apply u ξ = point c.sequence ξ := by
  have hr := c.all.mem
  have h₂ := trans (omega_mem (M := V)) (zfNat_mem_omega 2)
  have hd : Definable2 V fun ξ x ↦ x = point c.sequence ξ := by
    unfold point
    zfdef
  obtain ⟨u, hu, huf, he⟩ := exists_selector_of_definable aleph1In_mem omegaFunsIn_mem hd
    fun _ hξ ↦ ⟨_, c.reals (c.point_mem hξ), rfl⟩
  refine ⟨_, hu, isInjection_of_apply_inj huf ?_, ?_, he⟩
  · intro ξ hξ η hη heq
    rw [he ξ hξ, he η hη] at heq
    exact c.point_inj hξ hη heq
  ext x
  rw [CohenSymmetry.range_iff huf, c.mem_X_iff]
  exact ⟨fun ⟨ξ, hξ, e⟩ ↦ ⟨_, hξ, (he ξ hξ).symm.trans e⟩,
    fun ⟨ξ, hξ, e⟩ ↦ ⟨_, hξ, (he ξ hξ).trans e⟩⟩

/-- The set of earlier vertices is a subset of the final set. -/
theorem old_sub (hα : α ∈ aleph1In V) : c.old α ⊆ c.X := by
  intro x hx
  obtain ⟨ξ, hξ, rfl⟩ := mem_gather.mp hx
  exact c.point_mem (smaller hα hξ)

/-- Earlier vertices form an increasing family. -/
theorem old_mono (h : α ⊆ β) : c.old α ⊆ c.old β := by
  intro x hx
  obtain ⟨ξ, hξ, rfl⟩ := mem_gather.mp hx
  exact mem_gather.mpr ⟨_, h hξ, rfl⟩

/-- Every countable subset of vertices is contained in an initial segment. -/
theorem bound (ha : A ∈ V) (hc : IsCountableIn V A) (hs : A ⊆ c.X) :
    ∃ β ∈ aleph1In V, A ⊆ c.old β := by
  have hr := c.all.mem
  have h₂ := trans (omega_mem (M := V)) (zfNat_mem_omega 2)
  have hd : Definable2 V fun x ξ ↦ point c.sequence ξ = x := by
    unfold point
    zfdef
  obtain ⟨β, hβ, h⟩ := exists_countable_bound ha hc hd fun _ hx ↦ c.mem_X_iff.mp (hs hx)
  exact ⟨_, hβ, fun _ hx ↦ mem_gather.mpr (h _ hx)⟩

/-- No vertex chosen later lies in the earlier segment. -/
theorem point_late (hξ : ξ ∈ aleph1In V) (hα : α ∈ ξ) : point c.sequence ξ ∉ c.old α :=
  fun hx ↦ (c.all.step _ hξ).fresh (c.old_mono (sub_stage hξ hα) hx)

/-- Every tree contains vertices at arbitrarily late stages. -/
theorem unbounded (ht : T ∈ c.J) (hα : α ∈ aleph1In V) :
    ∃ ξ ∈ aleph1In V, α ∈ ξ ∧ InTreeBody (point c.sequence ξ) T := by
  obtain ⟨η, hη, ht'⟩ := c.all.occurs hα ht
  obtain ⟨β, hβ, hαβ, hηβ⟩ := exists_mem_aleph1In_above hα hη
  obtain ⟨ξ, hξ, hβξ, h⟩ := c.plan.target.late sacksP_mem (c.forest.sub ht) hβ
  exact ⟨_, hξ, sub_stage hξ hβξ hαβ,
    (c.all.step _ hξ).hit _ (trees_prior (sub_stage hξ hβξ hηβ) ht') h⟩

/-- One can omit any prescribed countable set of vertices. -/
theorem fresh (ht : T ∈ c.J) (ha : A ∈ V) (hc : IsCountableIn V A) (hs : A ⊆ c.X) :
    ∃ x ∈ c.X, x ∉ A ∧ InTreeBody x T := by
  obtain ⟨α, hα, h⟩ := c.bound ha hc hs
  obtain ⟨ξ, hξ, hαξ, hb⟩ := c.unbounded ht hα
  exact ⟨_, c.point_mem hξ, fun he ↦ c.point_late hξ hαξ (h he), hb⟩

/-- No vertex chosen after stage `α` lies in the intersection of two incompatible
trees from `c.before α`. -/
theorem disjoint_late {S : ZFSet.{u}} (hξ : ξ ∈ aleph1In V)
    (hαξ : α ∈ ξ) (hS : S ∈ c.before α) (hT : T ∈ c.before α) (hnc : ¬ Common c.J S T) :
    ¬ (InTreeBody (point c.sequence ξ) S ∧ InTreeBody (point c.sequence ξ) T) :=
  (c.all.step _ hξ).disjoint S (history_mono (sub_stage hξ hαξ) hS)
    T (history_mono (sub_stage hξ hαξ) hT) fun h ↦ hnc (h.mono (c.sub hξ))

/-- The final vertex set is uncountable. -/
theorem uncountable : ¬ IsCountableIn V c.X := by
  intro hc
  obtain ⟨x, hx, h, -⟩ := c.fresh c.forest.full c.mem_X hc fun _ h ↦ h
  exact h hx

end Construction

end TopologyByExample.Forcing.CaptureVertices
