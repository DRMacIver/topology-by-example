/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Vertex
public import TopologyByExample.Forcing.Definability.Operations

/-!
# Collecting the earlier stages

We code a stage by three entries, its forest, its family of seals and its vertex.
At any ordinal take the union of each of the first two components, and the range
of the third component. The resulting operations are internal and preserve
countability at countable stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {α β κ B A r t : ZFSet.{u}} {n : ℕ}

/-- The values of one component of a history. -/
def gather (n : ℕ) (α r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun ξ : α ↦ apply (apply r ξ.val) (zfNat n)

/-- Membership in a collection of earlier values. -/
theorem mem_gather : t ∈ gather n α r ↔ ∃ ξ ∈ α, apply (apply r ξ) (zfNat n) = t := by
  rw [gather, ZFSet.mem_range]
  exact ⟨fun ⟨ξ, h⟩ ↦ ⟨_, ξ.property, h⟩, fun ⟨ξ, hξ, h⟩ ↦ ⟨⟨_, hξ⟩, h⟩⟩

/-- Collecting the earlier values is internal. -/
theorem gather_mem (n : ℕ) : ∀ α ∈ V, ∀ r ∈ V, gather n α r ∈ V := by
  intro α hα r hr
  have hn := trans (omega_mem (M := V)) (zfNat_mem_omega n)
  have hd : Definable2 V fun ξ t ↦ apply (apply r ξ) (zfNat n) = t := by
    zfdef
  have hv (ξ) (hξ : ξ ∈ α) := apply_mem (apply_mem hr (trans hα hξ)) hn
  obtain ⟨Y, hy, he⟩ := replacement_of_definable hd hα
    fun _ hξ ↦ ⟨_, ⟨hv _ hξ, rfl⟩, fun _ h ↦ h.2.symm⟩
  have hY : Y = gather n α r := by
    ext t
    rw [he, mem_gather]
    exact ⟨And.right, fun ⟨ξ, hξ, e⟩ ↦ ⟨e ▸ hv _ hξ, _, hξ, e⟩⟩
  exact hY ▸ hy

/-- The operation collecting a fixed component is definable. -/
theorem def_gather (n : ℕ) : Definable3 V fun Y α r ↦ Y = gather n α r := by
  refine definable3_operation (gather n) (gather_mem n) ?_
  have hn := trans (omega_mem (M := V)) (zfNat_mem_omega n)
  have h : Definable3 V fun t α r ↦ ∃ ξ ∈ α, apply (apply r ξ) (zfNat n) = t := by
    zfdef
  exact h.of_iff fun _ _ ↦ mem_gather.symm

/-- At a countable stage the set of earlier values is countable. -/
theorem gather_countable (n : ℕ) (hα : α ∈ V) (hc : IsCountableIn V α) (hr : r ∈ V) :
    IsCountableIn V (gather n α r) := by
  have hn := trans (omega_mem (M := V)) (zfNat_mem_omega n)
  have hd : Definable2 V fun ξ t ↦ apply (apply r ξ) (zfNat n) = t := by
    zfdef
  have hy := gather_mem n _ hα _ hr
  obtain ⟨C, hv, hC, -, h⟩ := countable_select hα hc hy hd fun _ hξ ↦
    ⟨_, mem_gather.mpr ⟨_, hξ, rfl⟩, rfl⟩
  refine isCountableIn_of_subset hy hv ?_ hC
  intro t ht
  obtain ⟨ξ, hξ, rfl⟩ := mem_gather.mp ht
  obtain ⟨_, h', rfl⟩ := h _ hξ
  exact h'

/-- Restricting the history to its earlier part does not change the collected values. -/
theorem gather_restrict (n : ℕ) (hf : ZFSet.IsFunc κ A r) (hα : α ⊆ κ) :
    gather n α (restrict r α) = gather n α r := by
  have h (ξ) (hξ : ξ ∈ α) : apply (restrict r α) ξ = apply r ξ :=
    apply_restrict (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hα hξ) hξ
  ext t
  rw [mem_gather, mem_gather]
  exact ⟨fun ⟨ξ, hξ, e⟩ ↦ ⟨_, hξ, by rw [← h ξ hξ, e]⟩,
    fun ⟨ξ, hξ, e⟩ ↦ ⟨_, hξ, by rw [h ξ hξ, e]⟩⟩

/-- The union with a fixed initial set. -/
def history (B : ZFSet.{u}) (n : ℕ) (α r : ZFSet.{u}) : ZFSet.{u} :=
  B ∪ ZFSet.sUnion (gather n α r)

/-- Membership in the union up to a given stage. -/
theorem mem_history : t ∈ history B n α r ↔ t ∈ B ∨ ∃ ξ ∈ α, t ∈ apply (apply r ξ) (zfNat n) := by
  rw [history, ZFSet.mem_union, ZFSet.mem_sUnion]
  refine or_congr_right ⟨fun ⟨Y, hy, h⟩ ↦ ?_, fun ⟨ξ, hξ, h⟩ ↦
    ⟨_, mem_gather.mpr ⟨_, hξ, rfl⟩, h⟩⟩
  obtain ⟨ξ, hξ, rfl⟩ := mem_gather.mp hy
  exact ⟨_, hξ, h⟩

/-- History unions are internal operations. -/
theorem history_mem (n : ℕ) (hb : B ∈ V) : ∀ α ∈ V, ∀ r ∈ V, history B n α r ∈ V :=
  fun _ hα _ hr ↦ union_mem hb (sUnion_mem (gather_mem n _ hα _ hr))

/-- Taking a history union is definable. -/
theorem def_history (n : ℕ) (hb : B ∈ V) :
    Definable3 V fun Y α r ↦ Y = history B n α r := by
  refine definable3_operation (history B n) (history_mem n hb) ?_
  have hn := trans (omega_mem (M := V)) (zfNat_mem_omega n)
  have h : Definable3 V fun t α r ↦ t ∈ B ∨ ∃ ξ ∈ α, t ∈ apply (apply r ξ) (zfNat n) := by
    zfdef
  exact h.of_iff fun _ _ ↦ mem_history.symm

/-- At a countable stage the union of countable sets is countable. -/
theorem history_countable (hb : B ∈ V) (hbc : IsCountableIn V B)
    (hα : α ∈ V) (hc : IsCountableIn V α) (hr : r ∈ V)
    (h : ∀ ξ ∈ α, IsCountableIn V (apply (apply r ξ) (zfNat n))) :
    IsCountableIn V (history B n α r) := by
  have hv := gather_mem n _ hα _ hr
  refine isCountableIn_union hb (sUnion_mem hv) hbc
    (isCountableIn_sUnion_of_isCountableIn hv (gather_countable n hα hc hr) ?_)
  intro t ht
  obtain ⟨ξ, hξ, rfl⟩ := mem_gather.mp ht
  exact h _ hξ

/-- History unions are increasing in the stage. -/
theorem history_mono (h : α ⊆ β) : history B n α r ⊆ history B n β r := by
  intro t ht
  rcases mem_history.mp ht with ht | ⟨ξ, hξ, ht⟩
  · exact mem_history.mpr (.inl ht)
  exact mem_history.mpr (.inr ⟨_, h hξ, ht⟩)

end TopologyByExample.Forcing.CaptureVertices
