/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MoscowObstruction.Levels
public import TopologyByExample.OpenProblems.Resolved.MoscowObstruction.Fibres
public import TopologyByExample.OpenProblems.Resolved.MoscowObstruction.Motion
import Mathlib.Tactic

/-!
# Small changes of variables

All changes in a sufficiently late block act nearly trivially on any given finite
family of functions. Within a single block each of the two families of shifts
also converges to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.MoscowObstruction

/-- Domain of the continuous functions. -/
abbrev Stage := ℕ → Block Base

/-- Act within one block of the product. -/
def single (k : ℕ) (e : Block Base ≃ₜ Block Base) : Stage ≃ₜ Stage :=
  Homeomorph.piCongrRight fun l ↦ if l = k then e else Homeomorph.refl _

theorem same (k : ℕ) (e : Block Base ≃ₜ Block Base) (z : Stage) :
    single k e z k = e (z k) := by simp [single]

theorem other {k l : ℕ} (h : l ≠ k) (e : Block Base ≃ₜ Block Base) (z : Stage) :
    single k e z l = z l := by simp [single, h]

theorem late {V : Set (Motion Stage)} (hv : V ∈ 𝓝 (1 : Motion Stage)) :
    ∀ᶠ k in atTop, ∀ e, pre (single k e) ∈ V := by
  by_contra! hn
  have h (k : ℕ) : ∃ e, (∃ u, pre (single k u) ∉ V) → pre (single k e) ∉ V :=
    by
      by_cases hs : ∃ u, pre (single k u) ∉ V
      · obtain ⟨e, he⟩ := hs
        exact ⟨e, fun _ ↦ he⟩
      · exact ⟨Homeomorph.refl _, fun h ↦ (hs h).elim⟩
  choose e he using h
  have ht : Approaches atTop (fun k ↦ single k (e k)) := by
    intro z
    refine tendsto_pi_nhds.mpr fun l ↦ ?_
    have hs : Tendsto (fun p : ℕ × Stage ↦ p.2 l) (atTop ×ˢ 𝓝 z) (𝓝 (z l)) :=
      ((continuous_apply l).tendsto z).comp tendsto_snd
    apply hs.congr'
    filter_upwards [tendsto_fst.eventually (eventually_gt_atTop l)] with p hp
    exact (other (ne_of_lt hp) _ _).symm
  obtain ⟨k, hk, h'⟩ := (hn.and_eventually (ht.motion.eventually_mem hv)).exists
  exact he k hk h'

variable {I : Type} {l : Filter I}

private theorem turn_tendsto {u : I → Vertex} (hu : ∀ v, ∀ᶠ i in l, ¬Sees v (u i)) :
    Approaches l (fun i ↦ turn (u i)) := by
  intro p
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  rintro ⟨v, w⟩
  have h : Continuous fun p : Panel ↦ p.val (v, w) :=
    (continuous_apply _).comp continuous_subtypeVal
  apply ((h.tendsto p).comp tendsto_snd).congr'
  filter_upwards [tendsto_fst.eventually (hu v)] with q hq
  exact (q.2.property.1 v _ w hq).symm

private theorem Approaches.fst {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    {f : I → A ≃ₜ A} (h : Approaches l f) :
    Approaches l (fun i ↦ (f i).prodCongr (Homeomorph.refl B)) := by
  intro p
  have h₁ := (continuous_fst.tendsto p).comp
    (tendsto_snd (f := l) (g := 𝓝 p))
  exact ((h p.1).comp (tendsto_fst.prodMk h₁)).prodMk_nhds
    ((continuous_snd.tendsto p).comp tendsto_snd)

private theorem Approaches.block {f : I → Block Base ≃ₜ Block Base} (h : Approaches l f)
    (k : ℕ) : Approaches l (fun i ↦ single k (f i)) := by
  intro z
  refine tendsto_pi_nhds.mpr fun m ↦ ?_
  have hs : Tendsto (fun p : I × Stage ↦ p.2 m) (l ×ˢ 𝓝 z) (𝓝 (z m)) :=
    ((continuous_apply m).tendsto z).comp tendsto_snd
  by_cases he : m = k
  · subst m
    simp only [same]
    exact (h (z k)).comp (tendsto_fst.prodMk hs)
  · simpa only [other he] using hs

/-- Flip one input bit in one block. -/
def toggle (k : ℕ) (v : Vertex) : Stage ≃ₜ Stage :=
  single k ((swap v).prodCongr (Homeomorph.refl _))

theorem rows (k : ℕ) :
    Tendsto (fun i : Row ↦ pre (toggle k (.inl i))) atTop (𝓝 1) := by
  have h : ∀ v, ∀ᶠ i : Row in atTop, ¬Sees v (.inl i) := by
    rintro (s | x)
    · obtain ⟨x, hx⟩ := Infinite.exists_notMem_finset s
      filter_upwards [eventually_ge_atTop ({x} : Row)] with i hi
      change s ≠ i
      rintro rfl
      exact hx (hi (Finset.mem_singleton_self _))
    · filter_upwards [eventually_ge_atTop ({x} : Row)] with i hi
      exact not_not.mpr (hi (Finset.mem_singleton_self _))
  exact (((turn_tendsto h).fst.fst).block k).motion

theorem columns (k : ℕ) :
    Tendsto (fun j : ℝ ↦ pre (toggle k (.inr j))) cofinite (𝓝 1) := by
  have h : ∀ v, ∀ᶠ j : ℝ in cofinite, ¬Sees v (.inr j) := by
    rintro (s | x)
    · simp [Sees]
    · exact (eventually_cofinite_ne x).mono fun j hj ↦ Ne.symm hj
  exact (((turn_tendsto h).fst.fst).block k).motion

end TopologyByExample.OpenProblems.Resolved.MoscowObstruction
