/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Steep
public import TopologyByExample.Theorems.ChartDiagonal.Bundle
public import TopologyByExample.Theorems.ChartDiagonal.Radius
public import TopologyByExample.Theorems.NormalSurface.Collapse
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Tactic.Linarith

/-!
# A diagonal test for the translation bundle

First test equality of the collapsed coordinates. For two points over
the same collapsed value, in order of increasing ray parameter, test
the difference of their labels plus a growing multiple of the increase
in the ray parameter. The translation estimate gives a neighbourhood
of the diagonal where the test passes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface

/-- A one-sided test on pairs with identical collapsed coordinates. -/
def passes (n : ℕ) (p q : Total Point) : Prop :=
  collapse p.base = collapse q.base → p.base.y ≤ q.base.y →
    q.label - p.label + (n + 1 : ℝ) * (q.base.y - p.base.y) < radius n

private theorem order_of_passes {p q : Total Point} (hc : collapse p.base = collapse q.base)
    (h : ∀ n, passes n p q) : q.base.y ≤ p.base.y := by
  by_contra! hn
  have hp := sub_pos.mpr hn
  obtain ⟨n, hN⟩ := exists_nat_gt ((1 - (q.label - p.label)) / (q.base.y - p.base.y))
  have hh := (div_lt_iff₀ hp).mp hN
  have hr : radius n ≤ 1 := (radius_anti (Nat.zero_le n)).trans_eq (by simp [radius])
  linarith [h n hc hn.le]

private theorem label_of_passes {p q : Total Point} (hc : collapse p.base = collapse q.base)
    (h : ∀ n, passes n p q) (he : p.base.y = q.base.y) : q.label ≤ p.label := by
  by_contra! hn
  obtain ⟨n, hr⟩ := (radius_zero.eventually (gt_mem_nhds (sub_pos.mpr hn))).exists
  have hs := h n hc he.le
  rw [he, sub_self, mul_zero, add_zero] at hs
  exact hs.not_ge hr.le

private theorem equal_of_passes {p q : Total Point} (hc : collapse p.base = collapse q.base)
    (h : ∀ n, passes n p q) (h' : ∀ n, passes n q p) : p = q := by
  have he := (order_of_passes hc.symm h').antisymm (order_of_passes hc h)
  have hl := (label_of_passes hc.symm h' he.symm).antisymm (label_of_passes hc h he)
  have hx : p.base.x = q.base.x := congrArg Prod.fst hc
  obtain ⟨⟨x, y⟩, t⟩ := p
  obtain ⟨⟨x', y'⟩, t'⟩ := q
  exact congrArg₂ Total.mk (congrArg₂ Point.mk hx he) hl

-- Both topologies depend on the choice of the plan.
set_option linter.concreteInstances false
variable {ι : Type*} [TopologicalSpace Point] (b : Bundle Point ι)
  [t : TopologicalSpace (Total Point)] (ht : t = b.space)
  (hs : ∀ i, ∀ p ∈ b.U i, SteepAt (b.shift i) p)

omit [TopologicalSpace Point] t in
private theorem bound {g : Point → ℝ} {V : Set Point} {n : ℕ}
    (h : Estimate g V (n + 1) (radius n / 2)) {p q : Point} (hp : p ∈ V) (hq : q ∈ V)
    (hc : collapse p = collapse q) (hy : p.y ≤ q.y) :
    (n + 1 : ℝ) * (q.y - p.y) - radius n / 2 ≤ g q - g p := by
  obtain ⟨x, u⟩ := p
  obtain ⟨x', v⟩ := q
  have hx : x = x' := congrArg Prod.fst hc
  subst x'
  rcases lt_or_ge u 0 with hu | hu
  · have he : u = v := base.unique (congrArg Prod.snd hc) (base_mem.mpr hu)
    subst v
    simpa only [sub_self, mul_zero, zero_sub, neg_nonpos] using (half_pos (radius_pos n)).le
  exact h x u v hu hy hp hq

include ht hs

private theorem near (p : Total Point) (n : ℕ) :
    ∃ V ∈ 𝓝 p, ∀ q ∈ V, ∀ r ∈ V, passes n q r := by
  obtain ⟨i, hi⟩ := b.cover p.base
  have hr := radius_pos n
  obtain ⟨W, hw, he⟩ := hs i p.base hi (n + 1) _ (by positivity) (half_pos hr)
  have hc : ContinuousAt (b.coord i) p :=
    (b.continuous_coord ht i).continuousAt ((b.open_over ht i).mem_nhds hi)
  have h₁ : {q | b.coord i q < b.coord i p + radius n / 4} ∈ 𝓝 p :=
    hc.preimage_mem_nhds (gt_mem_nhds (by linarith))
  have h₂ : {q | b.coord i p - radius n / 4 < b.coord i q} ∈ 𝓝 p :=
    hc.preimage_mem_nhds (lt_mem_nhds (by linarith))
  refine ⟨_, inter_mem ((b.continuous_base ht).continuousAt.preimage_mem_nhds hw)
    (inter_mem h₁ h₂), fun q hq r hr' hx hy ↦ ?_⟩
  have hq' : b.coord i p - radius n / 4 < q.label + b.shift i q.base := hq.2.2
  have hr'' : r.label + b.shift i r.base < b.coord i p + radius n / 4 := hr'.2.1
  linarith [bound he hq.1 hr'.1 hx hy]

/-- A translation bundle on the ray surface has a Gδ diagonal if the
translations satisfy the local estimates. -/
theorem diagonal (hc : Continuous collapse) : IsGδ (Set.diagonal (Total Point)) := by
  let c := collapse ∘ (Total.base : Total Point → Point)
  let V (n : ℕ) := {z : Total Point × Total Point | passes n z.1 z.2 ∧ passes n z.2 z.1}
  have he : Set.diagonal (Total Point) =
      (Prod.map c c ⁻¹' Set.diagonal (ℝ × ℝ)) ∩ ⋂ n, interior (V n) := by
    ext ⟨p, q⟩
    change p = q ↔ _
    constructor
    · rintro rfl
      refine ⟨rfl, mem_iInter.mpr fun n ↦ ?_⟩
      obtain ⟨W, hw, hW⟩ := near b ht hs p n
      exact mem_interior_iff_mem_nhds.mpr (mem_of_superset (prod_mem_nhds hw hw)
        fun ⟨_, _⟩ h ↦ ⟨hW _ h.1 _ h.2, hW _ h.2 _ h.1⟩)
    rintro ⟨h, hh⟩
    have hv (n) : (p, q) ∈ V n := interior_subset (mem_iInter.mp hh n)
    exact equal_of_passes h (fun n ↦ (hv n).1) (fun n ↦ (hv n).2)
  rw [he]
  have h : Continuous c := hc.comp (b.continuous_base ht)
  exact (isClosed_diagonal.isGδ.preimage (h.prodMap h)).inter (IsGδ.iInter_of_isOpen
    fun _ ↦ isOpen_interior)

end TopologyByExample.ChartDiagonal
