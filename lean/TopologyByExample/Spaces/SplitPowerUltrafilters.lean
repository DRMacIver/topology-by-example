/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerBlocks
public import Mathlib.Topology.Compactification.StoneCech

/-!
# Subsequences whose closures are Stone–Čech compactifications

Any two distinct ultrafilters on the sequence indices disagree
on a subset. A column coding this subset separates their limits.
Consequently the Stone–Čech extension is an embedding.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open Cardinal

variable {X I : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

theorem Blocks.Reads.extends {a b : X} {u : ℕ → I → X} (hu : Blocks.Reads a b u)
    (he : a ≠ b) : IsClosedEmbedding (Ultrafilter.extend u) := by
  classical
  have value (P : Ultrafilter ℕ) (i : I) (x : X) (h : ∀ᶠ n in (P : Filter ℕ), u n i = x) :
      Ultrafilter.extend u P i = x := by
    have ht : Tendsto u (P : Filter ℕ) (𝓝 (Ultrafilter.extend u P)) :=
      ultrafilter_extend_eq_iff.mp rfl
    exact tendsto_nhds_unique_of_eventuallyEq ((continuous_apply i).continuousAt.tendsto.comp ht)
      tendsto_const_nhds h
  have sub (P Q : Ultrafilter ℕ) (h : Ultrafilter.extend u P = Ultrafilter.extend u Q)
      (S : Set ℕ) (hs : S ∈ P) : S ∈ Q := by
    by_contra hn
    obtain ⟨i, hi⟩ := hu S
    have hp : Ultrafilter.extend u P i = a := by
      apply value
      filter_upwards [show S ∈ (P : Filter ℕ) from hs] with n h
      exact (hi n).trans (ite_eq_left h)
    have hq : Ultrafilter.extend u Q i = b := by
      apply value
      filter_upwards [show Sᶜ ∈ (Q : Filter ℕ) from Ultrafilter.compl_mem_iff_notMem.mpr hn]
        with n h
      exact (hi n).trans (ite_eq_right h)
    exact he (hp.symm.trans ((congrFun h i).trans hq))
  exact (continuous_ultrafilter_extend u).isClosedEmbedding fun p q h ↦
    Ultrafilter.ext fun S ↦ ⟨sub p q h S, sub q p h.symm S⟩

theorem dense_beta [Nontrivial X] [SeparableSpace X] (h : #I = 𝔠) :
    ∃ D : Set (I → X), D.Countable ∧ Dense D ∧
      ∀ u : ℕ → I → X, Injective u → (∀ n, u n ∈ D) →
        ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ e : Ultrafilter ℕ → I → X, IsClosedEmbedding e ∧
          e ∘ pure = u ∘ φ ∧ range e = closure (range (u ∘ φ)) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨D, hc, hd, hm⟩ := Blocks.dense_rows a b h
  refine ⟨D, hc, hd, fun u hi hu ↦ ?_⟩
  obtain ⟨φ, hφ, he⟩ := hm u hi hu
  have he' := he.extends hab
  refine ⟨φ, hφ, _, he', ultrafilter_extend_extends _, ?_⟩
  have hv := he'.isClosedMap.closure_image_eq_of_continuous he'.continuous
    (s := range (pure : ℕ → Ultrafilter ℕ))
  rw [denseRange_pure.closure_range, image_univ, ← range_comp,
    ultrafilter_extend_extends] at hv
  exact hv.symm

end TopologyByExample.SplitPower
