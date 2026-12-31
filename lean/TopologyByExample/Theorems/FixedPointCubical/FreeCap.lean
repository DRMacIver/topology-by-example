/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Invariant

/-!
# Keeping the shifted cap disjoint from its image

Any contact persisting in the limit lies on an invariant seam.
The forced choice of side then places the shifted cap strictly
outside the side that contains its image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}
  {A B C D E Q V W : Set X} {j : X → X} {σ τ : Signs} {i : Axis}
  {u : Dir → Prop} {w : X → Pt}

theorem Push.preserve (h : Push π S T σ w) (hp : Sheet π)
    (hw : Side π S τ W) (hx : x ∈ S) {ι : Type*} {l : Filter ι}
    {t : ι → ℝ} {y : ι → X} (ht : Tendsto t l fine) (hy : Tendsto y l (𝓝 x)) :
    ∀ᶠ i in l, y i ∈ W ↔ move π w (t i) (y i) ∈ W := by
  obtain ⟨f, -, hs, hu⟩ := hw _ hx
  exact (ht.prodMk hy).eventually (h.invariant hp hu fun _ hi ↦
    hs.locus hp (Mask.active_meets.mp hi))

theorem Mirror.free_cap (h : Mirror π j) (hp : Sheet π)
    (hk : Cut π (j '' S) S C D E) (he : D ∩ S = C)
    (hw : Side π S τ W) (hd : Beside (j '' S) C W D) (hv : Side π (j '' S) σ V)
    (hf : j '' C = C → V = j '' S ∪ (j '' W)ᶜ) (hu : Push π S (j '' S) σ w) :
    ∀ᶠ t in fine, Disjoint (move π w t '' D) (j '' (move π w t '' D)) := by
  suffices ∀ᶠ t in fine, ∀ x ∈ D, ∀ y ∈ D,
      move π w t x ≠ j (move π w t y) by
    filter_upwards [this] with t ht
    rw [disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ ⟨_, ⟨y, hy, rfl⟩, hz⟩
    exact ht x hx y hy hz.symm
  refine eventually_pair hk.split.left hk.split.left _ fun x hx y hy ↦ ?_
  let l := fine ×ˢ 𝓝[D ×ˢ D] (x, y)
  have ht : Tendsto Prod.fst l fine := tendsto_fst
  have hx' : Tendsto (fun p : ℝ × X × X ↦ p.2.1) l (𝓝 x) :=
    (nearby (x := (x, y))).fst_nhds
  have hy' : Tendsto (fun p : ℝ × X × X ↦ p.2.2) l (𝓝 y) :=
    (nearby (x := (x, y))).snd_nhds
  by_cases heq : x = j y
  · have hc := h.invariant hk.crossing.swap.component hk.split.subset he hy (heq ▸ hx)
    have hx₀ := hk.split.subset hx
    have hy₀ : y ∈ S := h.mem_iff.mp (heq ▸ hx₀)
    have hy₁ : y ∈ C := he ▸ ⟨hy, hy₀⟩
    filter_upwards [hu.enters hp hv hx₀ ht hx', hu.preserve hp hw hy₀ ht hy',
      hy'.eventually (hd _ hy₁), stays] with p h₁ h₂ h₃ h₄ h₅
    obtain ⟨h₆, h₇⟩ := h₁ (hv.mem (hk.split.subset h₄.1))
    have hy₂ := h₂.mp (h₃.mp h₄.2).2
    rw [hf hc, mem_union] at h₆
    exact h₆.resolve_left h₇ (h₅.symm ▸ h.mem_iff.mpr hy₂)
  have h₁ := hu.field.limit hp ht hx'
  have h₂ := h.continuous.continuousAt.tendsto.comp (hu.field.limit hp ht hy')
  exact (h₁.prodMk_nhds h₂).eventually (isClosed_diagonal.isOpen_compl.mem_nhds heq)

end TopologyByExample.FixedPointIndex.Cubical
