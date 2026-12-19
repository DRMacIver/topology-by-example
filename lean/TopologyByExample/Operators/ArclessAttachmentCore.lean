/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ArclessAttachmentBase
import Mathlib.Topology.Separation.Connected

/-!
# Recognising the core of a space with infinitely many copies at each attachment

Every punctured copy is open, with only its root in its boundary. A point of
attachment repeated infinitely often cannot move into the interior of a copy.
Otherwise infinitely many disjoint punctured copies would separate infinitely
many components of the punctured target copy. By density, the core is invariant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.ArclessAttachment

variable {X T : Type*} {d : ℕ → X} {r : ℕ → T}

/-- A copy with its root omitted. -/
def active (d : ℕ → X) (r : ℕ → T) (n : ℕ) : Set (Space d r) :=
  {z | z.val.2 n ≠ r n}

theorem active_unique {z : Space d r} {m n : ℕ}
    (hm : z ∈ active d r m) (hn : z ∈ active d r n) : m = n := by
  by_contra h
  exact hm ((z.property n hn).2 m h)

theorem active_leaf {t : T} {n : ℕ} (ht : t ≠ r n) :
    leaf d r n t ∈ active d r n := by
  change (leaf d r n t).val.2 n ≠ r n
  rwa [leaf_self]

theorem not_core_of_active {n : ℕ} {z : Space d r} (h : z ∈ active d r n) :
    z ∉ range (core d r) := by
  rintro ⟨x, rfl⟩
  exact h rfl

theorem exists_active_of_not_core {z : Space d r} (h : z ∉ range (core d r)) :
    ∃ n, z ∈ active d r n := by
  by_contra! hn
  exact h ⟨z.val.1, (eq_core fun n ↦ not_ne_iff.mp (hn n)).symm⟩

variable [TopologicalSpace X] [TopologicalSpace T] [T1Space X] [T1Space T]

omit [T1Space X] in
theorem isOpen_active (d : ℕ → X) (r : ℕ → T) (n : ℕ) : IsOpen (active d r n) :=
  isClosed_singleton.isOpen_compl.preimage
    ((continuous_apply n).comp continuous_subtypeVal.snd)

/-- On avoiding the root, membership in a copy is clopen. -/
theorem clopen_active {Y : Type*} [TopologicalSpace Y] {f : Y → Space d r}
    (hf : Continuous f) {n : ℕ} (ha : ∀ y, f y ≠ core d r (d n)) :
    IsClopen (f ⁻¹' active d r n) := by
  refine ⟨?_, (isOpen_active d r n).preimage hf⟩
  have he : f ⁻¹' active d r n = f ⁻¹' range (leaf d r n) := by
    ext y
    change f y ∈ active d r n ↔ f y ∈ range (leaf d r n)
    refine ⟨fun h ↦ ⟨_, (eq_leaf h).symm⟩, ?_⟩
    rintro ⟨t, ht⟩
    rw [← ht]
    exact active_leaf fun h ↦ ha y (ht.symm.trans (h ▸ leaf_root d r n))
  rw [he]
  exact (isClosedEmbedding_leaf d r n).isClosed_range.preimage hf

variable [ConnectedSpace T] [Nontrivial T]

omit [T1Space X] in
/-- Every neighbourhood of a root meets the corresponding punctured copy. -/
theorem near_root {n : ℕ} {U : Set (Space d r)} (ho : IsOpen U)
    (hu : core d r (d n) ∈ U) : ∃ z ∈ U, z ∈ active d r n := by
  have h : r n ∈ leaf d r n ⁻¹' U := by simpa only [mem_preimage, leaf_root]
  obtain ⟨t, ht, hn⟩ := mem_closure_iff.mp (dense_compl_singleton (r n) (r n))
    _ (ho.preimage (continuous_leaf d r n)) h
  exact ⟨_, ht, active_leaf hn⟩

private theorem junction_mem_core
    (hfin : ∀ t : T, Finite (ConnectedComponents ({t}ᶜ : Set T)))
    (e : Space d r ≃ₜ Space d r) (n : ℕ) {j : ℕ → ℕ} (hj : Injective j)
    (hd : ∀ k, d (j k) = d n) : e (core d r (d n)) ∈ range (core d r) := by
  by_contra hn
  obtain ⟨m, hm⟩ := exists_active_of_not_core hn
  let t := (e (core d r (d n))).val.2 m
  have ht : e (core d r (d n)) = leaf d r m t := eq_leaf hm
  let f : ({t}ᶜ : Set T) → Space d r := fun y ↦ e.symm (leaf d r m y.val)
  have hcl (k : ℕ) : IsClopen (f ⁻¹' active d r (j k)) := by
    apply clopen_active (e.symm.continuous.comp
      ((continuous_leaf d r m).comp continuous_subtypeVal))
    intro y hy
    rw [comp_apply, comp_apply, hd, e.symm_apply_eq, ht] at hy
    exact y.property ((isClosedEmbedding_leaf d r m).injective hy)
  have hex (k : ℕ) : ∃ y, f y ∈ active d r (j k) := by
    obtain ⟨z, hz, hk⟩ := near_root (n := j k)
      ((isOpen_active d r m).preimage e.continuous) (by rw [hd]; exact hm)
    have he : e z = leaf d r m ((e z).val.2 m) := eq_leaf hz
    have hne : (e z).val.2 m ≠ t := by
      intro h
      rw [h, ← ht] at he
      exact not_core_of_active hk ⟨_, (e.injective he).symm⟩
    refine ⟨⟨_, hne⟩, ?_⟩
    simpa only [f, ← he, Homeomorph.symm_apply_apply] using hk
  choose y hy using hex
  let g : ℕ → ConnectedComponents ({t}ᶜ : Set T) := fun k ↦ ConnectedComponents.mk (y k)
  have hg : Injective g := by
    intro i k hik
    have h : y i ∈ connectedComponent (y k) := ConnectedComponents.coe_eq_coe'.mp hik
    exact hj (active_unique (hy i) ((hcl k).connectedComponent_subset (hy k) h))
  let := hfin t
  exact not_finite_iff_infinite.2 (inferInstance : Infinite ℕ) (Finite.of_injective g hg)

/-- Every self-homeomorphism maps the core into itself. -/
theorem maps_core (hfin : ∀ t : T, Finite (ConnectedComponents ({t}ᶜ : Set T)))
    (hd : DenseRange d)
    (hj : ∀ n, ∃ j : ℕ → ℕ, Injective j ∧ ∀ k, d (j k) = d n)
    (e : Space d r ≃ₜ Space d r) : MapsTo e (range (core d r)) (range (core d r)) := by
  rintro _ ⟨x, rfl⟩
  have h : range d ⊆ (e ∘ core d r) ⁻¹' range (core d r) := by
    rintro _ ⟨n, rfl⟩
    obtain ⟨j, hi, he⟩ := hj n
    exact junction_mem_core hfin e n hi he
  exact closure_minimal h ((isClosedEmbedding_core d r).isClosed_range.preimage
    (e.continuous.comp (continuous_core d r))) (hd x)

end TopologyByExample.ArclessAttachment
