/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionBasic
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# A countable family of time slices

Only separate continuity is used. Off the path of the base point, a path
from the original point to the common endpoint moves within any prescribed
open neighbourhood at some member of a fixed dense sequence of times.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X Y I : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace I] [T2Space X] [ConnectedSpace I] [SeparableSpace I]

/-- A nonconstant path moves from its starting value within the given open set
at one of the times of a dense sequence. -/
theorem moves_near {γ : I → X} (hc : Continuous γ) {a b : I}
    (hne : γ a ≠ γ b) {W : Set X} (ho : IsOpen W) (ha : γ a ∈ W) :
    ∃ n, γ (denseSeq I n) ∈ W ∧ γ (denseSeq I n) ≠ γ a := by
  have h : (γ ⁻¹' (W \ {γ a})).Nonempty := by
    by_contra hempty
    have heq : γ ⁻¹' {γ a} = γ ⁻¹' W := by
      refine Subset.antisymm (preimage_mono (singleton_subset_iff.mpr ha)) ?_
      exact fun t ht ↦ by_contra fun h ↦ hempty ⟨t, ht, h⟩
    have hcl : IsClopen (γ ⁻¹' {γ a}) :=
      ⟨isClosed_singleton.preimage hc, heq.symm ▸ ho.preimage hc⟩
    have hn : (γ ⁻¹' {γ a}).Nonempty := ⟨a, rfl⟩
    have hu := (isClopen_iff.mp hcl).resolve_left hn.ne_empty
    exact hne.symm (show b ∈ γ ⁻¹' {γ a} from hu.symm ▸ mem_univ b)
  exact (denseRange_denseSeq I).exists_mem_open ((ho.sdiff isClosed_singleton).preimage hc) h

/-- A separately continuous contraction, parametrised by a compact
connected separable perfectly normal space, yields countably many moves. -/
theorem motion_of_paths [RegularSpace X] [CompactSpace I] [PerfectlyNormalSpace I]
    (m : Operator X) {e : Y → X} (he : Continuous e) (hi : Function.Injective e)
    (H : I → Y → X) (hc : ∀ t, Continuous (H t)) (hd : ∀ x, Continuous fun t ↦ H t x)
    {a b : I} (h₀ : ∀ x, H a x = e x) (h₁ : ∀ x y, H b x = H b y)
    (p : Y) : Nonempty (Motion m e p) := by
  let γ (t) := H t p
  have hg : Continuous γ := hd p
  obtain ⟨V, hv, heq⟩ := (isClosed_singleton.preimage hg
    (t := {e p})).isGδ.eq_iInter_nat
  let E (n) := e ⁻¹' (γ '' (V n)ᶜ)
  have hn (n) : p ∉ E n := by
    rintro ⟨t, ht, hte⟩
    exact ht (mem_iInter.mp (heq ▸ (show t ∈ γ ⁻¹' {e p} from hte)) n)
  refine ⟨⟨fun n ↦ H (denseSeq I n), fun _ ↦ hc _, E, fun n ↦
    (((hv n).isClosed_compl.isCompact.image hg).isClosed.preimage he), hn, ?_⟩⟩
  intro x hx
  by_cases h : e x ∈ range γ
  · left
    obtain ⟨t, ht⟩ := h
    by_contra! hno
    have htm : t ∈ γ ⁻¹' {e p} := by
      rw [heq]
      exact mem_iInter.mpr fun n ↦ by_contra fun h ↦ hno n ⟨t, h, ht⟩
    exact hx (hi (ht.symm.trans htm))
  right
  have ho := (isCompact_range hg).isClosed.isOpen_compl
  obtain ⟨K, hk, hkc, hs⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds h)
  let U := interior K
  have hu : e x ∈ U := mem_interior_iff_mem_nhds.mpr hk
  have havoid (t) : H t p ∉ closure U := fun h' ↦
    hs (closure_minimal interior_subset hkc h') (mem_range_self t)
  have hneq : H a x ≠ H b x := fun h' ↦
    h ⟨b, (h₁ p x).trans (h'.symm.trans (h₀ x))⟩
  obtain ⟨hm, hxm⟩ := m.tend _ _ isOpen_interior hu
  obtain ⟨n, ⟨hnu, hnm⟩, hne⟩ :=
    moves_near (hd x) hneq (isOpen_interior.inter hm) (by rw [h₀]; exact ⟨hu, hxm⟩)
  exact ⟨n, (h₀ x) ▸ hne, U, isOpen_interior, hu, hnu, hnm, (h₀ p) ▸ havoid a, havoid _⟩

/-- In particular a nullhomotopic continuous injection gives a motion. -/
theorem motion_of_nullhomotopic [RegularSpace X] (m : Operator X) {e : C(Y, X)}
    (hi : Function.Injective e) (hh : e.Nullhomotopic) (p : Y) :
    Nonempty (Motion m e p) := by
  obtain ⟨q, ⟨H⟩⟩ := hh
  exact motion_of_paths m e.continuous hi (fun t x ↦ H (t, x))
    (fun _ ↦ H.continuous.comp (continuous_const.prodMk continuous_id))
    (fun _ ↦ H.continuous.comp (continuous_id.prodMk continuous_const))
    H.map_zero_left (fun x y ↦ (H.map_one_left x).trans (H.map_one_left y).symm) p

end TopologyByExample.MonotoneContraction
