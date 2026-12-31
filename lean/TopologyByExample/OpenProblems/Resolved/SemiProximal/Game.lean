/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic

/-!
# Selection of sequences in semi-proximal spaces

Playing a fixed point on every even turn forces a convergent play
to converge to that point. On each remaining turn player B can
choose from a prescribed set meeting every neighbourhood of the
point. The absence of a winning strategy yields a convergent
selection from a sequence of such sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Function Filter
open scoped Uniformity

namespace TopologyByExample.OpenProblems.Resolved.SemiProximal

open QagtPartQ2

/-- One point from each set can be selected so as to approach any point in
the intersection of their closures. -/
@[expose] public def Selects (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (p : X) (A : ℕ → Set X), (∀ i, p ∈ closure (A i)) →
    ∃ a : ℕ → X, (∀ i, a i ∈ A i) ∧ Tendsto a atTop (𝓝 p)

private theorem selects_uniform {X : Type} [UniformSpace X] [T2Space X]
    (h : ¬ ProximalPlayerBWins X) : Selects X := by
  classical
  intro p A ha
  have pick (i : ℕ) (U V : Set (X × X)) :
      ∃ a, U ∈ 𝓤 X → V ∈ 𝓤 X → a ∈ A i ∧ (p, a) ∈ U ∧ (a, p) ∈ V := by
    by_cases hu : U ∈ 𝓤 X
    · by_cases hv : V ∈ 𝓤 X
      · have hn : {x | (p, x) ∈ U} ∩ {x | (x, p) ∈ V} ∈ 𝓝 p :=
          inter_mem (mem_nhds_uniformity_iff_right.mpr (mem_of_superset hu
            fun q hq h ↦ show (p, q.2) ∈ U from h ▸ hq))
            (mem_nhds_uniformity_iff_left.mpr (mem_of_superset hv
              fun q hq h ↦ show (q.1, p) ∈ V from h ▸ hq))
        obtain ⟨a, hm, hi⟩ := mem_closure_iff_nhds.mp (ha i) _ hn
        exact ⟨a, fun _ _ ↦ ⟨hi, hm⟩⟩
      exact ⟨p, fun _ h' ↦ (hv h').elim⟩
    exact ⟨p, fun h' ↦ (hu h').elim⟩
  choose a hp using pick
  let τ (n : ℕ) (D : Fin (n + 1) → Set (X × X)) :=
    if n % 2 = 0 then p else a (n / 2) (D ⟨n - 1, by omega⟩) (D ⟨n, by omega⟩)
  by_contra hn
  refine h ⟨τ, fun D hd ↦ ?_⟩
  let x : ℕ → X := fun n ↦ τ n (fun i ↦ D i.val)
  let b (i : ℕ) := a i (D (2 * i)) (D (2 * i + 1))
  have he (i : ℕ) : x (2 * i) = p := by simp [x, τ]
  have ho (i : ℕ) : x (2 * i + 1) = b i := by
    simp only [x, τ, b, show (2 * i + 1) % 2 ≠ 0 by omega, ite_false,
      show (2 * i + 1) / 2 = i by omega, Nat.add_sub_cancel]
  have hb (i) : b i ∈ A i ∧ (p, b i) ∈ D (2 * i) ∧ (b i, p) ∈ D (2 * i + 1) :=
    hp i _ _ (hd _) (hd _)
  have hstep (n : ℕ) : (x n, x (n + 1)) ∈ D n ∧ (x n, p) ∈ D n := by
    rcases Nat.even_or_odd n with ⟨i, hi⟩ | ⟨i, hi⟩
    · rw [hi, ← two_mul, he, ho]
      exact ⟨(hb i).2.1, refl_mem_uniformity (hd _)⟩
    · rw [hi, ho, show 2 * i + 1 + 1 = 2 * (i + 1) by omega, he]
      exact ⟨(hb i).2.2, (hb i).2.2⟩
  refine ⟨fun n ↦ (hstep n).1, ⟨p, mem_iInter.mpr fun n ↦ (hstep n).2⟩, fun y hy ↦ ?_⟩
  change Tendsto x atTop (𝓝 y) at hy
  have he' : StrictMono (fun i : ℕ ↦ 2 * i) := fun i j hij ↦ by dsimp; omega
  have ho' : StrictMono (fun i : ℕ ↦ 2 * i + 1) := fun i j hij ↦ by dsimp; omega
  have hy' : Tendsto (fun _ : ℕ ↦ p) atTop (𝓝 y) :=
    (hy.comp he'.tendsto_atTop).congr fun i ↦ he i
  obtain rfl := tendsto_nhds_unique hy' tendsto_const_nhds
  exact hn ⟨b, fun i ↦ (hb i).1, (hy.comp ho'.tendsto_atTop).congr ho⟩

/-- Semi-proximality gives convergent selections. -/
public theorem selects {X : Type} [t : TopologicalSpace X] (h : IsSemiProximalSpace X) :
    Selects X := by
  obtain ⟨u, rfl, hT, h⟩ := h
  exact selects_uniform h

/-- Convergent selection implies the Fréchet property. -/
public theorem Selects.frechet {X : Type} [TopologicalSpace X] (h : Selects X) :
    FrechetUrysohnSpace X :=
  ⟨fun A x hx ↦ h x (fun _ ↦ A) fun _ ↦ hx⟩

/-- Convergent selection is preserved by homeomorphisms. -/
public theorem Selects.homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : Selects X) (e : X ≃ₜ Y) : Selects Y := by
  intro p A ha
  obtain ⟨a, hm, ht⟩ := h (e.symm p) (fun i ↦ e ⁻¹' A i) (fun i ↦ by
    rw [← e.preimage_closure]
    exact show e (e.symm p) ∈ closure (A i) from by simpa using ha i)
  exact ⟨e ∘ a, hm, by simpa using (e.continuous.tendsto _).comp ht⟩

end TopologyByExample.OpenProblems.Resolved.SemiProximal
