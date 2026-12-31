/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreRelations
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Homotopies and fibres that paths can visit only countably often

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FibreHomotopy

noncomputable section

open scoped unitInterval

variable {X Y : Type*} [TopologicalSpace X] [MetricSpace Y]

/-- A compact connected set which is countable near one of its points
consists of that point alone. -/
private theorem constant_near {T : Type*} [TopologicalSpace T] [CompactSpace T]
    [PreconnectedSpace T] {g : T → Y} (hg : Continuous g) {B : Set T} (hb : IsClosed B)
    (hc : (g '' Bᶜ).Countable) {a : Y} {p : T} (hp : g p = a) (h : a ∉ g '' B)
    (q : T) : g q = a := by
  by_contra hn
  let d (t : T) := dist (g t) a
  have hd : Continuous d := hg.dist continuous_const
  have hs : (d '' Bᶜ).Countable := by
    simpa only [image_image, d] using hc.image (fun z ↦ dist z a)
  have h0 : (0 : ℝ) ∉ d '' B := by
    rintro ⟨t, ht, he⟩
    exact h ⟨t, ht, dist_eq_zero.mp he⟩
  obtain ⟨ε, he, hε⟩ := Metric.mem_nhds_iff.mp
    (hb.isCompact.image hd |>.isClosed.isOpen_compl.mem_nhds h0)
  have hl : 0 < min ε (d q) := lt_min he (dist_pos.mpr hn)
  have sub : Ioo 0 (min ε (d q)) ⊆ d '' Bᶜ := by
    intro r hr
    obtain ⟨t, ht⟩ := intermediate_value_univ p q hd
      (show r ∈ Icc (d p) (d q) from ⟨by simpa [d, hp] using hr.1.le,
        hr.2.le.trans (min_le_right _ _)⟩)
    refine ⟨t, fun htb ↦ hε ?_ ⟨t, htb, ht⟩, ht⟩
    simpa [Metric.mem_ball, Real.dist_eq, abs_of_pos hr.1] using
      hr.2.trans_le (min_le_left _ _)
  have := Cardinal.le_aleph0_iff_set_countable.mpr (hs.mono sub)
  rw [Cardinal.mk_Ioo_real hl] at this
  exact Cardinal.aleph0_lt_continuum.not_ge this

/-- Every path meets at most countably many nonsingleton fibres. -/
def Thin (r : X → Y) : Prop :=
  ∀ γ : C(I, X), ∃ D : Set Y, D.Countable ∧ ∀ t z, r z = r (γ t) → z ≠ γ t → r (γ t) ∈ D

/-- A moving fibre can leave its initial value only after it has been
collapsed to one of its own points. At that time exactly one point of
the fibre is fixed, contradicting the simultaneous fixed-point test. -/
theorem preserve [T2Space X] {r : X → Y} (hr : Continuous r) (ht : Thin r)
    (a : Y) (hs : (r ⁻¹' {a}).Nontrivial)
    (H : C(I × X, X)) (h0 : ∀ x, H (0, x) = x)
    (he : ∀ t, ∀ x ∈ r ⁻¹' {a}, ∀ y ∈ r ⁻¹' {a}, r (H (t, x)) = r (H (t, y)))
    (hf : ∀ t, ∀ x ∈ r ⁻¹' {a}, ∀ y ∈ r ⁻¹' {a}, H (t, x) = x → H (t, y) = y)
    (t : I) (p : X) (hp : r p = a) : r (H (t, p)) = a := by
  let g (x : X) : C(I, X) :=
    ⟨fun u ↦ H (u, x), H.continuous.comp (continuous_id.prodMk continuous_const)⟩
  let B := ⋂ x ∈ r ⁻¹' {a}, {u | g x u = g p u}
  have hb : IsClosed B := isClosed_biInter fun x _ ↦
    isClosed_eq (g x).continuous (g p).continuous
  refine constant_near (hr.comp (g p).continuous) hb ?_ (p := 0)
    (show r (H (0, p)) = a by rw [h0, hp]) ?_ t
  · obtain ⟨D, hd, hh⟩ := ht (g p)
    refine hd.mono ?_
    rintro _ ⟨u, hu, rfl⟩
    have hn : ¬ ∀ x ∈ r ⁻¹' {a}, g x u = g p u := fun h ↦ hu (mem_iInter₂.mpr h)
    push Not at hn
    obtain ⟨x, hx, hne⟩ := hn
    exact hh u (g x u) (he u x hx p hp) hne
  · rintro ⟨u, hu, h⟩
    have heq : ∀ x ∈ r ⁻¹' {a}, g x u = g p u := mem_iInter₂.mp hu
    obtain ⟨x, hx, y, hy, hne⟩ := hs
    have hfixed (z : X) (hz : z ∈ r ⁻¹' {a}) : g z u = z :=
      hf u (g p u) h z hz (heq (g p u) h)
    exact hne (((hfixed x hx).symm.trans (heq x hx)).trans
      ((heq y hy).symm.trans (hfixed y hy)))

end

end TopologyByExample.FibreHomotopy
