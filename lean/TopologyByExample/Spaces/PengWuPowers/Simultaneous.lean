/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Selection
public import TopologyByExample.Spaces.PengWuPowers.Realisation

/-!
# Hitting vector targets on a cofinal family of rows

Thin to constant oscillation differences, choose prototype parameters with cofinal
neighbourhoods, then hit all the torus targets with a single oscillation chain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

open PengWu (count weight_coherent traceBelowAxioms)

variable {n k l : ℕ}

/-- The targets need only meet the span of the coefficient vectors at each row. -/
theorem simultaneous {A : Set (Fin k → Ω)} {B : Set (Fin (l + 1) → Ω)}
    (ha : CofinalTuples A) (hb : CofinalTuples B)
    (hma : ∀ a ∈ A, StrictMono a) (hmb : ∀ b ∈ B, StrictMono b)
    (v : Fin (l + 1) → Fin n → coeff) (U : Fin k → Set (Fin n → ℝ))
    (ho : ∀ i, IsOpen (U i))
    (hu : ∀ a ∈ A, ∀ i,
      (U i ∩ ↑(Submodule.span ℝ (range fun j ↦ sample (v j) (a i)))).Nonempty) :
    ∃ a ∈ A, ∃ b ∈ B, (∀ i, a i < b 0) ∧
      ∀ i, (∑ j, column n (b j) (a i) • sample (v j) (a i)) ∈ U i := by
  have hd : PengWu.OffsetHypothesis count := PengWu.offsets weight_coherent traceBelowAxioms
  obtain ⟨A', hA, B', hB, ha', hb', d, he⟩ := hd k l A B ha hb hma hmb
  obtain ⟨σ, hσ, hnearA⟩ := condensation ha' (fun a ↦ dataRow v ∘ a)
  obtain ⟨η, hη, hnearB⟩ := condensation hb' (dataBatch n)
  choose O hO hn V hv W hw hhit using fun i ↦ phase_neighbourhood (d i)
    (dataRow v (σ i)) (dataBatch n η) (offsets_data v (σ i) (hmb _ (hB hη)) _)
    (ho i) (hu σ (hA hσ) i)
  let A₀ := {a ∈ A' | ∀ i, dataRow v (a i) ∈ V i}
  let B₀ := {b ∈ B' | ∀ i, dataBatch n b ∈ W i}
  have ha₀ : CofinalTuples A₀ := by
    intro γ
    have hev : ∀ᶠ x in 𝓝 (dataRow v ∘ σ), ∀ i, x i ∈ V i :=
      eventually_all.mpr fun i ↦ (continuous_apply i).continuousAt (hv i)
    obtain ⟨a, h, hh, h'⟩ := hnearA _ hev γ
    exact ⟨a, ⟨h, hh⟩, h'⟩
  have hb₀ : CofinalTuples B₀ := by
    intro γ
    have hev : ∀ᶠ x in 𝓝 (dataBatch n η), ∀ i, x ∈ W i := eventually_all.mpr hw
    obtain ⟨b, h, hh, h'⟩ := hnearB _ hev γ
    exact ⟨b, ⟨h, hh⟩, h'⟩
  obtain ⟨a, ha₁, b, hb₁, hab, hphase⟩ := select ha₀ hb₀
    (fun a h ↦ hma a (hA h.1)) O hO hn
  refine ⟨a, hA ha₁.1, b, hB hb₁.1, hab, fun i ↦ ?_⟩
  rw [apply_counts v (a i) (hmb _ (hB hb₁.1)) (hab i) (d i) (he a ha₁.1 b hb₁.1 hab i)]
  exact hhit i _ (hphase i) _ (ha₁.2 i) _ (hb₁.2 i)

end TopologyByExample.PengWuPowers
