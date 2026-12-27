/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Translate
public import TopologyByExample.Spaces.BooleanLipham.Piece

/-!
# Moving a section crossing off a wall

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

open BiconnectedGroups

variable [AddCommGroup X] [IsTopologicalAddGroup X] {f : X → ℝ}
variable {L R : Set (X × Y)} {U : Set X} {V : Set Y} {x : X} {y : Y}

/-- A translated wall meets one of the open sides inside every rectangle touching it. -/
def meets (g : X → ℝ) (L R : Set (X × Y)) :=
  ∀ (U : Set X) (V : Set Y), IsOpen U → IsOpen V → (∃ x ∈ U, g x = 0) →
    V.Nonempty → ∃ p ∈ L ∪ R, p ∈ U ×ˢ V ∧ g p.1 = 0

private theorem witness (w : Wall f) (h : X) (hl : IsOpen L) (hu : IsOpen U)
    (hx : x ∈ U) (hc : x ∈ closure (fibre L y)) :
    ∃ b : Bool, ∃ a ∈ U, (a, y) ∈ L ∧ Sign b (f (a + h)) := by
  obtain ⟨b, a, ⟨ha, hal⟩, hb⟩ := w.off_shift h (hu.inter (open_fibre hl y))
    (mem_closure_iff.mp hc U hu hx)
  exact ⟨b, a, ha, hal, hb⟩

private theorem matching (w : Wall f) (h : X) (hl : IsOpen L) (hu : IsOpen U)
    (hx : x ∈ U) (hc : (x, y) ∈ L) (hz : f (x + h) = 0) (b : Bool) :
    ∃ a ∈ U, (a, y) ∈ L ∧ Sign b (f (a + h)) := by
  obtain ⟨a, ⟨ha, hal⟩, hb⟩ := w.signs_shift h hz
    (hu.inter (open_fibre hl y)) ⟨hx, hc⟩ b
  exact ⟨a, ha, hal, hb⟩

private theorem together (w : Wall f) (h : X) (hl : IsOpen L) (hr : IsOpen R)
    (hu : IsOpen U) (hv : IsOpen V) (hx : x ∈ U) (hy : y ∈ V) (hs : (x, y) ∈ seam L R)
    (hz : f (x + h) = 0) (hm : meets (fun x ↦ f (x + h)) L R) :
    ∃ (A : Set X) (z : Y), z ∈ V ∧ IsPreconnected A ∧ A ⊆ U ∧
      (A ∩ fibre L z).Nonempty ∧ (A ∩ fibre R z).Nonempty ∧ ∀ a ∈ A, f (a + h) ≠ 0 := by
  obtain ⟨D, hd, hdx, _, hj⟩ := w.joins_shift h hz hu hx
  obtain ⟨p, a, had, hal, hap⟩ := witness w h hl hd hdx hs.2.1
  obtain ⟨q, b, hbd, hbr, hbq⟩ := witness w h hr hd hdx hs.2.2
  let W := V ∩ ({t | (a, t) ∈ L} ∩ {t | (b, t) ∈ R})
  have hW : IsOpen W := hv.inter ((open_parameter hl a).inter (open_parameter hr b))
  obtain ⟨⟨c, z⟩, hmem, ⟨hcd, hzv, haz, hbz⟩, hcz⟩ :=
    hm D W hd hW ⟨_, hdx, hz⟩ ⟨y, hy, hal, hbr⟩
  have he : ∃ r : Bool, ∃ u ∈ D, ∃ v ∈ D, (u, z) ∈ L ∧ (v, z) ∈ R ∧
      Sign r (f (u + h)) ∧ Sign r (f (v + h)) := by
    rcases hmem with hcl | hcr
    · obtain ⟨u, hu, hul, huq⟩ := matching w h hl hd hcd hcl hcz q
      exact ⟨q, u, hu, b, hbd, hul, hbz, huq, hbq⟩
    · obtain ⟨v, hv, hvr, hvp⟩ := matching w h hr hd hcd hcr hcz p
      exact ⟨p, a, had, v, hv, haz, hvr, hap, hvp⟩
  obtain ⟨r, u, hud, v, hvd, hul, hvr, hur, hvr'⟩ := he
  obtain ⟨A, ha, hau, hav, hs, ht⟩ := hj u hud v hvd r hur hvr'
  refine ⟨A, z, hzv, ha, hs, ⟨u, hau, hul⟩, ⟨v, hav, hvr⟩, ?_⟩
  intro t hA
  cases r
  · exact (show f (t + h) < 0 from ht t hA).ne
  · exact (show 0 < f (t + h) from ht t hA).ne'

/-- A translated wall which is met densely by the two sides cannot contain
an open piece of the boundary of the good sections. -/
theorem first_off (w : Wall f) (h : X) (hl : IsOpen L) (hr : IsOpen R)
    (hg : Dense (good L R)) (hm : meets (fun x ↦ f (x + h)) L R)
    {W : Set ↥(closure (seam L R))} (ho : IsOpen W) (hn : W.Nonempty) :
    ∃ p ∈ W, f (p.val.1 + h) ≠ 0 := by
  obtain ⟨x, y, U, V, hu, hv, hx, hy, hs, hw⟩ := rectangle ho hn
  by_cases hz : f (x + h) = 0
  · obtain ⟨A, z, hzv, ha, hsu, ⟨a, haa, hal⟩, ⟨b, hab, hbr⟩, ht⟩ :=
      together w h hl hr hu hv hx hy hs hz hm
    obtain ⟨t, ht', htv, hat, hbt⟩ := hg.exists_mem_open
      (hv.inter ((open_parameter hl a).inter (open_parameter hr b))) ⟨z, hzv, hal, hbr⟩
    obtain ⟨c, hc, hc'⟩ := between ht' ha
      ⟨a, haa, subset_closure hat⟩ ⟨b, hab, subset_closure hbt⟩
    exact ⟨⟨(c, t), subset_closure hc'⟩, hw _ ⟨hsu hc, htv⟩, ht c hc⟩
  · exact ⟨⟨(x, y), subset_closure hs⟩, hw _ ⟨hx, hy⟩, hz⟩

end TopologyByExample.BooleanLipham
