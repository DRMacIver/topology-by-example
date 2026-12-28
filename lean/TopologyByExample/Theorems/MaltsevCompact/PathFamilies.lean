/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.HomotopyExtension
public import Mathlib.Topology.Connected.PathConnected

/-!
# Moving endpoints of continuous families of paths

A prescribed family of paths into a neighbourhood extensor can be deformed
as one endpoint moves, even if the resulting deformation is prescribed on
a closed part of the parameter space. The proof is relative homotopy
extension on the cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

open scoped unitInterval

variable {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]

/-- End faces of a cylinder, together with the cylinder over a prescribed subset. -/
def faces (A B : Set Z) : Set (I × Z) :=
  (univ ×ˢ A) ∪ ({0} ×ˢ B) ∪ ({1} ×ˢ B)

variable {A B : Set Z}

/-- The prescribed faces are closed when the two parameter sets are closed. -/
theorem isClosed_faces (ha : IsClosed A) (hb : IsClosed B) : IsClosed (faces A B) :=
  ((isClosed_univ.prod ha).union (isClosed_singleton.prod hb)).union
    (isClosed_singleton.prod hb)

/-- Prescribe a homotopy on both ends and all the paths of a closed subfamily. -/
theorem prescribe_faces (ha : IsClosed A) (hb : IsClosed B)
    {m : I × Z → X} {z : Z → X} {S : I × I × Z → X}
    (hm : ContinuousOn m (univ ×ˢ B)) (hz : ContinuousOn z B)
    (hs : ContinuousOn S (univ ×ˢ univ ×ˢ A))
    (hs₀ : ∀ u : I, ∀ b ∈ A, S (u, 0, b) = m (u, b))
    (hs₁ : ∀ u : I, ∀ b ∈ A, S (u, 1, b) = z b) :
    ∃ F : I × I × Z → X, ContinuousOn F (univ ×ˢ faces A B) ∧
      (∀ u t : I, ∀ b ∈ A, F (u, t, b) = S (u, t, b)) ∧
      (∀ u : I, ∀ b ∈ B, F (u, 0, b) = m (u, b)) ∧
      (∀ u : I, ∀ b ∈ B, F (u, 1, b) = z b) := by
  have hc : IsClosed ((univ : Set I) ×ˢ (univ : Set I) ×ˢ A) :=
    isClosed_univ.prod (isClosed_univ.prod ha)
  have h0 : IsClosed ((univ : Set I) ×ˢ ({0} : Set I) ×ˢ B) :=
    isClosed_univ.prod (isClosed_singleton.prod hb)
  have h1 : IsClosed ((univ : Set I) ×ˢ ({1} : Set I) ×ˢ B) :=
    isClosed_univ.prod (isClosed_singleton.prod hb)
  obtain ⟨k, hk, hks, hkm⟩ := paste hc h0 hs
    (hm.comp (continuous_fst.prodMk continuous_snd.snd).continuousOn
      (fun _ h ↦ ⟨mem_univ _, h.2.2⟩)) (by
        rintro ⟨u, t, b⟩ h ⟨-, ht, -⟩
        obtain rfl : t = 0 := ht
        exact hs₀ u b h.2.2)
  obtain ⟨F, hF, hk', hFz⟩ := paste (hc.union h0) h1 hk
    (hz.comp continuous_snd.snd.continuousOn (fun _ h ↦ h.2.2)) (by
      rintro ⟨u, t, b⟩ h ⟨-, ht, -⟩
      obtain rfl : t = 1 := ht
      rcases h with h | h
      · exact (hks h).trans (hs₁ u b h.2.2)
      · exact (one_ne_zero (show (1 : I) = 0 from h.2.1)).elim)
  refine ⟨F, by simpa only [faces, prod_union] using hF, fun u t b h ↦ ?_,
    fun u b h ↦ ?_, fun u b h ↦ hFz ⟨mem_univ _, rfl, h⟩⟩
  · have hh : (u, t, b) ∈ (univ : Set I) ×ˢ (univ : Set I) ×ˢ A :=
      ⟨mem_univ _, mem_univ _, h⟩
    exact (hk' (.inl hh)).trans (hks hh)
  · have hh : (u, 0, b) ∈ (univ : Set I) ×ˢ ({0} : Set I) ×ˢ B :=
      ⟨mem_univ _, rfl, h⟩
    exact (hk' (.inr hh)).trans (hkm hh)

variable [CompactSpace Z] [T2Space Z]

/-- Change the initial endpoint, with a prescribed deformation over a closed part. -/
theorem CompactANE.move_start (hX : CompactANE X) (ha : IsClosed A) (hb : IsClosed B)
    {m : I × Z → X} {z : Z → X} {k : I × Z → X} {S : I × I × Z → X}
    (hm : ContinuousOn m (univ ×ˢ B)) (hz : ContinuousOn z B)
    (hk : ContinuousOn k (univ ×ˢ B)) (hk₀ : ∀ b ∈ B, k (0, b) = m (0, b))
    (hk₁ : ∀ b ∈ B, k (1, b) = z b)
    (hs : ContinuousOn S (univ ×ˢ univ ×ˢ A))
    (hs₀ : ∀ u : I, ∀ b ∈ A, S (u, 0, b) = m (u, b))
    (hs₁ : ∀ u : I, ∀ b ∈ A, S (u, 1, b) = z b)
    (hs₂ : ∀ t : I, ∀ b ∈ A, S (0, t, b) = k (t, b)) :
    ∃ L : I × I × Z → X, ContinuousOn L (univ ×ˢ univ ×ˢ B) ∧
      (∀ t : I, ∀ b ∈ B, L (0, t, b) = k (t, b)) ∧
      (∀ u : I, ∀ b ∈ B, L (u, 0, b) = m (u, b)) ∧
      (∀ u : I, ∀ b ∈ B, L (u, 1, b) = z b) ∧
      ∀ u t : I, ∀ b ∈ A, L (u, t, b) = S (u, t, b) := by
  obtain ⟨F, hF, hS, hm', hz'⟩ := prescribe_faces ha hb hm hz hs hs₀ hs₁
  have hh : ∀ q ∈ faces A B, F (0, q) = k q := by
    rintro ⟨t, b⟩ ((h | h) | h)
    · exact (hS 0 t b h.2).trans (hs₂ _ _ h.2)
    · obtain rfl : t = 0 := h.1
      exact (hm' 0 b h.2).trans (hk₀ _ h.2).symm
    · obtain rfl : t = 1 := h.1
      exact (hz' 0 b h.2).trans (hk₁ _ h.2).symm
  obtain ⟨L, hL, h0, h⟩ := hX.deform (isClosed_faces ha hb)
    (isClosed_univ.prod hb) hk hF hh
  exact ⟨L, hL, fun _ _ hb ↦ h0 _ ⟨mem_univ _, hb⟩,
    fun u b hb ↦ (h u (0, b) (.inl (.inr ⟨rfl, hb⟩))).trans (hm' u b hb),
    fun u b hb ↦ (h u (1, b) (.inr ⟨rfl, hb⟩)).trans (hz' u b hb),
    fun u t b ha ↦ (h u (t, b) (.inl (.inl ⟨mem_univ _, ha⟩))).trans (hS u t b ha)⟩

/-- For maps into a path connected neighbourhood extensor one can choose
paths from a fixed point continuously on closed neighbourhoods. -/
theorem CompactANE.local_paths [PathConnectedSpace X] (hX : CompactANE X)
    {f : Z → X} (hf : Continuous f) (e : X) (z : Z) :
    ∃ B : Set Z, IsClosed B ∧ z ∈ interior B ∧
      ∃ p : I × Z → X, ContinuousOn p (univ ×ˢ B) ∧
        (∀ b ∈ B, p (0, b) = e) ∧ ∀ b ∈ B, p (1, b) = f b := by
  obtain ⟨γ⟩ := PathConnectedSpace.joined e (f z)
  obtain ⟨F, hF, -, h0, h1⟩ := prescribe_faces (isClosed_singleton (x := z))
    isClosed_univ (m := fun _ ↦ e) continuousOn_const hf.continuousOn
    (S := fun q ↦ γ q.2.1) (γ.continuous.comp continuous_snd.fst).continuousOn
    (fun _ _ _ ↦ γ.source) (by rintro _ _ rfl; exact γ.target)
  let k : I × Z → X := fun q ↦ F (0, q)
  have hk : ContinuousOn k (faces {z} univ) := hF.comp
    (continuous_const.prodMk continuous_id).continuousOn fun _ h ↦ ⟨mem_univ _, h⟩
  obtain ⟨V, p, hv, hV, hp, he⟩ := hX.extend
    (isClosed_faces isClosed_singleton isClosed_univ) hk
  have hsub : (univ : Set I) ×ˢ {z} ⊆ V := fun _ h ↦ hV (.inl (.inl h))
  obtain ⟨_, U, -, hu, hi, hz, hU⟩ :=
    generalized_tube_lemma isCompact_univ isCompact_singleton hv hsub
  obtain ⟨B, hc, hb, hB⟩ := exists_compact_subset hu (singleton_subset_iff.mp hz)
  exact ⟨B, hc.isClosed, hb, p, hp.mono ((prod_mono hi hB).trans hU),
    fun b _ ↦ (he (x := (0, b)) (.inl (.inr ⟨rfl, mem_univ b⟩))).trans (h0 0 b (mem_univ _)),
    fun b _ ↦ (he (x := (1, b)) (.inr ⟨rfl, mem_univ b⟩)).trans (h1 0 b (mem_univ _))⟩

end TopologyByExample.MaltsevCompact
