/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Bridge

/-!
# Conjugating bundle projectors and stabilizing classes

A continuous equivariant change of basis on the ambient representation
moves an idempotent without changing its image bundle up to isomorphism.
We also record the constant-denominator presentation of a virtual bundle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

namespace Bundle

variable {V W : Rep G}

open ContinuousLinearMap

/-- A zero subbundle in an arbitrary ambient representation. -/
abbrev null (X : Base G) (V : Rep G) : Bundle X :=
  ⟨V, fun _ ↦ 0, continuous_const, fun _ _ ↦ rfl, fun g _ _ ↦ (map_zero (V.act g)).symm⟩

theorem null_zero (X : Base G) (V : Rep G) : k (null X V) = 0 := by
  have h : (null X V).Iso (zero X) := by
    let f : (null X V).Arrow (zero X) :=
      ⟨fun _ ↦ 0, continuous_const, fun _ _ _ ↦ rfl, fun _ _ _ _ ↦ rfl⟩
    let r : (zero X).Arrow (null X V) :=
      ⟨fun _ ↦ 0, continuous_const, fun _ _ _ ↦ rfl, fun g _ _ _ ↦ (map_zero (V.act g)).symm⟩
    exact ⟨f, r, fun _ _ h ↦ h, fun _ _ h ↦ h⟩
  exact h.eq.trans (k_zero _)

/-- The idempotent obtained by a continuous change of basis. -/
abbrev conjugate (E : Bundle X) (b : Bridge (full X E.V) (full X W)) : Bundle X where
  V := W
  p x := (b.f.a x).comp ((E.p x).comp (b.r.a x))
  cont := b.f.cont.clm_comp (E.cont.clm_comp b.r.cont)
  idem x v := by
    simp only [ContinuousLinearMap.comp_apply, b.left _ _ rfl, E.idem]
  equiv g x v := by
    simp only [ContinuousLinearMap.comp_apply]
    rw [b.r.equiv g x v rfl, E.equiv]
    exact b.f.equiv _ _ _ rfl

theorem conjugate_iso (E : Bundle X) (b : Bridge (full X E.V) (full X W)) :
    E.Iso (E.conjugate b) := by
  refine ⟨⟨b.f.a, b.f.cont, ?_, fun g x v _ ↦ b.f.equiv g x v rfl⟩,
    ⟨b.r.a, b.r.cont, ?_, fun g x v _ ↦ b.r.equiv g x v rfl⟩,
    fun x v _ ↦ b.left x v rfl, fun x v _ ↦ b.right x v rfl⟩
  · intro x v h
    change b.f.a x (E.p x (b.r.a x (b.f.a x v))) = _
    rw [b.left _ _ rfl, h]
  · intro x v h
    exact (b.left x _ rfl).symm.trans (congrArg (b.r.a x) h)

end Bundle

/-- Represent a virtual bundle by subtracting a constant representation. -/
theorem represent_full (q : K₀ X) :
    ∃ (E : Bundle X) (W : Rep G), q = k E - k (Bundle.full X W) := by
  obtain ⟨E, F, h⟩ := represent q
  exact ⟨E.add F.compl, F.V, by rw [h, ← F.iso_compl.eq, k_add, k_add]; abel⟩

/-- If the restriction of a class vanishes, its two terms may be chosen
isomorphic after restriction. -/
theorem represent_trivial {q : K₀ X} (i : Base.Map Y X) (h : pull i q = 0) :
    ∃ (E : Bundle X) (W : Rep G), q = k E - k (Bundle.full X W) ∧
      Nonempty (Bridge (E.pull i) (Bundle.full Y W)) := by
  obtain ⟨E, W, e⟩ := represent_full q
  rw [e, map_sub, pull_k, pull_k] at h
  obtain ⟨V, hv⟩ := stable (sub_eq_zero.mp h)
  refine ⟨E.add (.full X V), W.add V, ?_, Bridge.nonempty hv⟩
  have hf : k (Bundle.full X (W.add V)) = k (Bundle.full X W) + k (Bundle.full X V) :=
    k_add (Bundle.full X W) (Bundle.full X V)
  rw [e, k_add, hf]
  abel

end TopologyByExample.MaltsevCompact.K
