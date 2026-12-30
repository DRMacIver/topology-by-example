/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftOrbit.Selection
public import TopologyByExample.Theorems.ShiftOrbit.Images

/-!
# Mutually separated topological types on the same group

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

open RigidTraces (Free)
open Cardinal hiding univ

namespace Action

variable {G : Type} [Group G] (a : Action G)

/-- Each new filter avoids every restricted neighbourhood filter
image from every finite product of strictly earlier orbits. -/
def Separated (f : Stage → Free) : Prop :=
  ∀ (j : Stage) (n : ℕ) (s : Fin n → Stage), (∀ k, s k < j) →
    f j ∉ images ((k : Fin n) → a.Lift (f (s k)))

/-- Construct the sequence, allowing fewer than two to the continuum
many extra exclusions common to all stages. -/
theorem sequence [Countable G] {D : Set Free} (hd : #D < 2 ^ 𝔠) :
    ∃ f : Stage → Free, (∀ i, f i ∉ D) ∧ a.Separated f := by
  let E (j : Stage) (g : ∀ i, i < j → Free) (w : Σ n : ℕ, Fin n → Iio j) :=
    images ((k : Fin w.1) → a.Lift (g (w.2 k) (w.2 k).property))
  have h (j : Stage) (g : ∀ i, i < j → Free) : #(⋃ w, E j g w) < 2 ^ 𝔠 :=
    mk_small_union (mk_words j) _ fun _ ↦ mk_images _
  obtain ⟨f, hf, he⟩ := select hd _ h
  refine ⟨f, hf, fun j n s hs hx ↦ he j (mem_iUnion.mpr ?_)⟩
  exact ⟨⟨n, fun k ↦ ⟨s k, hs k⟩⟩, hx⟩

variable {a} {f : Stage → Free} {i j : Stage} {Z : Type*} [TopologicalSpace Z]

theorem Separated.single (h : a.Separated f) (hij : i < j) :
    f j ∉ images (a.Lift (f i)) := by
  let e : a.Lift (f i) → (Fin 1 → a.Lift (f i)) := fun x _ ↦ x
  have he : IsEmbedding e :=
    IsEmbedding.of_leftInverse (fun _ ↦ rfl) (continuous_apply 0)
      (continuous_pi fun _ ↦ continuous_id)
  exact fun hx ↦ h j 1 (fun _ ↦ i) (fun _ ↦ hij) (images_mono he hx)

/-- All continuous maps from subspaces of earlier finite products
into a later orbit are locally constant. -/
theorem Separated.locally_constant (h : a.Separated f) {n : ℕ} {s : Fin n → Stage}
    (hs : ∀ k, s k < j) {e : Z → ((k : Fin n) → a.Lift (f (s k)))}
    (he : IsEmbedding e) {u : Z → a.Lift (f j)} (hu : Continuous u) : IsLocallyConstant u :=
  a.locally_constant (fun hx ↦ h j n s hs (images_mono he hx)) hu

/-- No two orbits in the sequence share even a nondiscrete subspace. -/
theorem Separated.common (h : a.Separated f) (hne : i ≠ j)
    {e : Z → a.Lift (f i)} {g : Z → a.Lift (f j)}
    (he : IsEmbedding e) (hg : IsEmbedding g) : DiscreteTopology Z := by
  rcases lt_or_gt_of_ne hne with hl | hl
  · exact a.discrete_common (h.single hl) he hg
  exact a.discrete_common (h.single hl) hg he

/-- All continuous maps between finite powers of distinct orbits,
from earlier to later, are locally constant even on arbitrary subspaces. -/
theorem Separated.powers (h : a.Separated f) (hij : i < j) {m n : ℕ}
    {e : Z → (Fin m → a.Lift (f i))} (he : IsEmbedding e)
    {u : Z → (Fin n → a.Lift (f j))} (hu : Continuous u) : IsLocallyConstant u := by
  have hl (k : Fin n) : IsLocallyConstant (fun z ↦ u z k) :=
    h.locally_constant (s := fun _ ↦ i) (fun _ ↦ hij) he ((continuous_apply k).comp hu)
  refine (IsLocallyConstant.iff_eventually_eq _).mpr fun z ↦ ?_
  exact (eventually_all.mpr fun k ↦ (hl k).eventually_eq z).mono fun _ hx ↦ funext hx

/-- A separated sequence avoiding a small set of ultrafilters. Continuous maps into a member from
subspaces of finite products of earlier members are locally constant. -/
theorem ordered_family [Countable G] (a : Action G) {D : Set Free} (hd : #D < 2 ^ 𝔠) :
    ∃ f : Stage → Free, (∀ i, f i ∉ D) ∧ a.Separated f ∧
      ∀ (j : Stage) (n : ℕ) (s : Fin n → Stage), (∀ k, s k < j) →
        ∀ (Z : Set ((k : Fin n) → a.Lift (f (s k)))) (u : Z → a.Lift (f j)),
          Continuous u → IsLocallyConstant u := by
  obtain ⟨f, hf, h⟩ := a.sequence hd
  exact ⟨f, hf, h, fun _ _ _ hs _ _ hu ↦ h.locally_constant hs IsEmbedding.subtypeVal hu⟩

end Action

end TopologyByExample.ShiftOrbit
