/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Passage
public import TopologyByExample.Theorems.FixedPointCubical.Limit

/-!
# Keeping the active signs during a motion

When the field is locally constant along each active coordinate,
the transported wall has exactly the old local figure. Projection
injectivity on a compact part also persists for small motions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {w : X → Pt} {k : ℝ} {K : Set X}

theorem SmallMove.passage (h : SmallMove π w K t) (hs : S ⊆ interior K) :
    Passage (move π w t) S :=
  ⟨h.inj.mono (hs.trans interior_subset), fun _ hx ↦ h.nhds (interior_subset (hs hx)),
    fun _ hx ↦ ⟨_, mem_interior_iff_mem_nhds.mp (hs hx), h.inj⟩⟩

theorem SmallMove.model (h : SmallMove π w K t) (hs : S ⊆ interior K)
    (hc : IsCompact S) (hx : x ∈ S) {u : Dir → Prop} (hm : Model π S x u)
    (he : ∀ i, Active u i → ∀ᶠ y in 𝓝 x, w y i = w x i) :
    Model π (move π w t '' S) (move π w t x) u := by
  apply (h.passage hs).model hc hx hm
  apply eventually_all.mpr
  intro i
  by_cases hi : Active u i
  · filter_upwards [he i hi, mem_interior_iff_mem_nhds.mp (hs hx)] with y hy h' _
    simp only [dir, h.coord h', h.coord (interior_subset (hs hx)), Pi.add_apply,
      Pi.smul_apply, hy, side, add_lt_add_iff_right]
  exact Eventually.of_forall fun _ h' ↦ (hi h').elim

theorem VectorField.coordinate (hw : VectorField w) (hp : Sheet π) {ι : Type*} {l : Filter ι}
    {t : ι → ℝ} {y : ι → X} (ht : Tendsto t l fine) (hy : Tendsto y l (𝓝 x)) :
    ∀ᶠ i in l, π (move π w (t i) (y i)) = π (y i) + t i • w (y i) := by
  obtain ⟨r, hr⟩ := hp x
  have hd := half_pos hr.pos
  filter_upwards [ht.eventually (eventually_small hd), hy.eventually (ball_mem_nhds x hd)]
    with i hi he
  exact (hw.at_chart (hr.within hd (show dist (y i) x + r / 2 ≤ r by linarith))
    hi.2.1 hi.2.2).1

theorem VectorField.injective (hw : VectorField w) (hp : Sheet π) (hs : IsCompact S)
    (hi : InjOn π S) : ∀ᶠ t in fine, InjOn π (move π w t '' S) := by
  suffices ∀ᶠ t in fine, ∀ x ∈ S, ∀ y ∈ S,
      π (move π w t x) = π (move π w t y) → move π w t x = move π w t y by
    filter_upwards [this] with t ht
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ he
    exact ht x hx y hy he
  refine eventually_pair hs hs _ fun x hx y hy ↦ ?_
  let l := fine ×ˢ 𝓝[S ×ˢ S] (x, y)
  have ha : Tendsto (fun p : ℝ × X × X ↦ move π w p.1 p.2.1) l (𝓝 x) :=
    hw.limit hp tendsto_fst (nearby (x := (x, y))).fst_nhds
  have hb : Tendsto (fun p : ℝ × X × X ↦ move π w p.1 p.2.2) l (𝓝 y) :=
    hw.limit hp tendsto_fst (nearby (x := (x, y))).snd_nhds
  by_cases he : π x = π y
  · have hxy := hi hx hy he
    subst y
    obtain ⟨r, hr⟩ := hp x
    filter_upwards [ha.eventually (ball_mem_nhds x hr.pos), hb.eventually (ball_mem_nhds x hr.pos)]
      with p h₁ h₂ h₃
    exact hr.inj h₁ h₂ h₃
  have h₁ := hp.continuous.continuousAt.tendsto.comp ha
  have h₂ := hp.continuous.continuousAt.tendsto.comp hb
  have h₃ := (h₁.prodMk_nhds h₂).eventually (isClosed_diagonal.isOpen_compl.mem_nhds he)
  filter_upwards [h₃] with p h₄ h₅
  exact (h₄ h₅).elim

end TopologyByExample.FixedPointIndex.Cubical
