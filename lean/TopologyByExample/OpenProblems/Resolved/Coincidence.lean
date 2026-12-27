/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.DendroidArcs
import Mathlib.Tactic

/-!
# Weakly arc-preserving maps onto dendroids are universal

Let `f` be a map of an arcwise connected space onto a dendroid `Y` which maps arcs to arcs or
points, and let `g` be a map to `Y`. We show that `f x = g x` for some `x`. For the identity map
`f` this is Borsuk's theorem that dendroids have the fixed point property, and as in the usual
proof of that theorem the point `f x` moves along an arc in the direction of `g x`.

Suppose that there is no coincidence. We consider arcs which start at a point over an end point `p`
of `Y` and end over an end point `e`. If on such an arc `g d` lies in the direction of `e` from
`f d`, then this remains true up to a first point `u`. From there `g u` lies in another direction,
and one can pass to an arc over an end point in that direction, which branches off at a point over
`f u`. The branch points obtained in this way have a property that does not depend on the arcs, so
they form chains with upper bounds, and a maximal one gives a contradiction.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.Coincidences

open _root_.TopologyByExample.OpenProblems.Resolved.Dendroids

/-! ### Two paths without coincidences -/

section Paths

variable {Y : Type} [TopologicalSpace Y] (hY : IsDendroid Y)

include hY

/-- The hull of two values of a path is contained in the values between them. -/
private theorem exists_value {G : I → Y} (hG : Continuous G) {u v : I} (huv : u ≤ v) {y : Y}
    (hy : y ∈ hull (G u) (G v)) : ∃ w, u ≤ w ∧ w ≤ v ∧ G w = y := by
  have : T2Space Y := hY.1.1.2.2.2
  obtain ⟨w, hw, h⟩ := hull_subset (isClosed_Icc.isCompact.image hG).isClosed
    ((isPreconnected_Icc (a := u) (b := v)).image G hG.continuousOn)
    ⟨u, ⟨le_rfl, huv⟩, rfl⟩ ⟨v, ⟨huv, le_rfl⟩, rfl⟩ hy
  exact ⟨w, hw.1, hw.2, h⟩

/-- The condition that a point does not lie between another one and a fixed point is open. -/
private theorem isOpen_notMem {F G : I → Y} (hF : Continuous F) (hG : Continuous G) (c : Y) :
    IsOpen {u | F u ∉ hull (G u) c} := by
  obtain ⟨⟨⟨-, _, -, _⟩, _⟩, -, -⟩ := id hY
  refine isOpen_iff_mem_nhds.2 fun u hu ↦ ?_
  obtain ⟨O, O', hO, hO', hOF, hOG, hd⟩ := SeparatedNhds.of_isCompact_isCompact
    (isCompact_singleton (x := F u)) (isClosed_hull (G u) c).isCompact
    (disjoint_singleton_left.2 hu)
  obtain ⟨a, b, hab, hN, hsub⟩ := exists_Icc_mem_subset_of_mem_nhds
    (Filter.inter_mem ((hO.preimage hF).mem_nhds (hOF rfl))
      ((hO'.preimage hG).mem_nhds (hOG (left_mem _ _))))
  filter_upwards [hN] with v hv hmem
  refine hd.le_bot ⟨(hsub hv).1, ?_⟩
  rcases triangle hY (b := G u) hmem with h | h
  · rcases le_total u v with huv | huv
    · obtain ⟨w, h1, h2, h3⟩ := exists_value hY hG huv (hull_comm (G v) (G u) ▸ h)
      exact h3 ▸ (hsub ⟨hab.1.trans h1, h2.trans hv.2⟩).2
    · obtain ⟨w, h1, h2, h3⟩ := exists_value hY hG huv h
      exact h3 ▸ (hsub ⟨hv.1.trans h1, h2.trans hab.2⟩).2
  · exact hOG h

/-- The first point at which the condition fails. -/
private theorem exists_first {F G : I → Y} (hF : Continuous F) (hG : Continuous G) {c : Y} {u w : I}
    (huw : u ≤ w) (hu : F u ∉ hull (G u) c) (hw : F w ∈ hull (G w) c) :
    ∃ v, u < v ∧ v ≤ w ∧ F v ∈ hull (G v) c ∧ ∀ x, u ≤ x → x < v → F x ∉ hull (G x) c := by
  have h1 : IsClosed (Icc u w ∩ {u | F u ∉ hull (G u) c}ᶜ) :=
    isClosed_Icc.inter (isOpen_notMem hY hF hG c).isClosed_compl
  obtain ⟨v, ⟨⟨h2, h3⟩, h4⟩, h5⟩ := h1.isCompact.exists_isLeast ⟨w, ⟨huw, le_rfl⟩, fun h ↦ h hw⟩
  have h4 : F v ∈ hull (G v) c := by_contra h4
  refine ⟨v, lt_of_le_of_ne h2 fun h ↦ hu (h ▸ h4), h3, h4, fun x hx hxv hmem ↦ ?_⟩
  exact hxv.not_ge (h5 ⟨⟨hx, hxv.le.trans h3⟩, fun h ↦ h hmem⟩)

/-- Along an arc to `e`, before the first failure the other point lies above, and this remains true
in the limit. -/
private theorem le_first {F G : I → Y} (hF : Continuous F) (hG : Continuous G) {p e : Y} {u v : I}
    (huv : u < v) (hFe : ∀ x, F x ∈ hull p e)
    (h : ∀ x, u ≤ x → x < v → F x ∉ hull (G x) e) : F v ∈ hull p (G v) := by
  by_contra hv
  rw [hull_comm] at hv
  obtain ⟨w, hw, h1⟩ := (mem_nhdsLT_iff_exists_Ioo_subset' huv).1
    (mem_nhdsWithin_of_mem_nhds ((isOpen_notMem hY hF hG p).mem_nhds hv))
  obtain ⟨x, hx1, hx2⟩ := exists_between (max_lt huv hw)
  have h2 := h x ((le_max_left _ _).trans hx1.le) hx2
  rcases triangle hY (b := G x) (hFe x) with h3 | h3
  · exact h1 ⟨(le_max_right _ _).trans_lt hx1, hx2⟩ (hull_comm p _ ▸ h3)
  · exact h2 h3

end Paths

/-! ### Branch states -/

variable {Z Y : Type} [TopologicalSpace Z] [T2Space Z] [TopologicalSpace Y] {f g : Z → Y}

/-- On some arc to `e`, the image of `f` stays above `y = f d` from the point `d` on, and `g d`
lies in the direction of `e` from `y`. -/
private def Tail (f g : Z → Y) (a₀ : Z) (p y e : Y) : Prop :=
  ∃ (γ : I → Z) (d : I), IsEnd e ∧ p ≠ e ∧ IsArcTo f a₀ e γ ∧ f (γ d) = y ∧
    (∀ u, d ≤ u → y ∈ hull p (f (γ u))) ∧ y ∉ hull (g (γ d)) e

/-- The point `y` is a branch point of `[p, e]` and `[p, c]`, the image of an arc to `c` passes
through `y` exactly once from below, and `g d` lies in the direction of `e` for some `d` over `y` on
this arc. -/
private def Branch (f g : Z → Y) (a₀ : Z) (p y e : Y) : Prop :=
  ∃ (c : Y) (γ : I → Z) (d : I), IsEnd e ∧ p ≠ e ∧ IsEnd c ∧ p ≠ c ∧ IsArcTo f a₀ c γ ∧
    f (γ d) = y ∧ (∀ u ≤ d, f (γ u) ∈ hull p y) ∧ (∀ u, d ≤ u → y ∈ hull p (f (γ u))) ∧
    y ∈ hull p e ∧ y ∈ hull p c ∧ y ∈ hull c e ∧ y ∉ hull (g (γ d)) e

variable (hY : IsDendroid Y) (hf : PreservesArcs f) (hfc : Continuous f) (hgc : Continuous g)
  (hne : ∀ x, f x ≠ g x) {a₀ : Z} {p : Y} (h₀ : f a₀ = p) (hp : IsEnd p)
  (hex : ∀ e, IsEnd e → p ≠ e → ∃ γ, IsArcTo f a₀ e γ)

include hY hf hfc hgc hne h₀ hp hex

omit hfc hgc in
/-- If `g` leaves the arc to `e`, one can pass to an arc in the new direction. -/
private theorem exists_turning {e : Y} (he : IsEnd e) (hep : p ≠ e) {γ : I → Z}
    (hγ : IsArcTo f a₀ e γ) {v : I} (hv : f (γ v) ∈ hull (g (γ v)) e)
    (h1 : f (γ v) ∈ hull p (g (γ v))) : ∃ (c : Y) (t : I) (ε : I → Z), IsEnd c ∧ p ≠ c ∧
      g (γ v) ∈ hull p c ∧ f (γ v) ∈ hull e c ∧ f (γ t) = f (γ v) ∧
      (∀ x ≤ t, f (γ x) ∈ hull p (f (γ v))) ∧ (∀ x, t ≤ x → f (γ v) ∈ hull p (f (γ x))) ∧
      IsArcTo f a₀ c ε ∧ (∀ x ≤ t, ε x = γ x) ∧ ∀ x, t ≤ x → f (γ v) ∈ hull p (f (ε x)) := by
  have : T2Space Y := hY.1.1.2.2.2
  have hm := hγ.mem_hull hY hf h₀ hp he hep
  obtain ⟨c, hc, h2⟩ := exists_isEnd hY p (g (γ v))
  have h3 : f (γ v) ∈ hull p c := trans hY h1 h2
  have h4 : f (γ v) ∈ hull e c := by
    rcases triangle hY (b := c) hv with h | h
    · exact (notMem_of_lt hY h1 (hne _) h2 h).elim
    · rwa [hull_comm]
  have hpc : p ≠ c := by
    rintro rfl
    rw [hull_self] at h2 h3
    exact hne _ (Eq.trans h3 (Eq.symm h2))
  have hec : e ≠ c := by
    rintro rfl
    rw [hull_self] at h4
    have h5 : f (γ v) = e := h4
    rw [← h5] at h2
    exact hne _ (antisymm hY h1 h2)
  obtain ⟨δ, hδ⟩ := hex c hc hpc
  obtain ⟨t, -, -, k1, k2, k3, -, ε, k4, k5, k6⟩ :=
    exists_centre hY hf h₀ hp he hc hep hpc hec hγ hδ (hm v) h3 h4
  exact ⟨c, t, ε, hc, hpc, h2, h4, k1, k2, k3, k4, k5, k6⟩

/-- At the first failure one can pass to an arc in the new direction. -/
private theorem exists_branch {e : Y} (he : IsEnd e) (hep : p ≠ e) {γ : I → Z}
    (hγ : IsArcTo f a₀ e γ) {u v : I} (huv : u < v) (hv : f (γ v) ∈ hull (g (γ v)) e)
    (huv' : ∀ x, u ≤ x → x < v → f (γ x) ∉ hull (g (γ x)) e) :
    f (γ v) ∈ hull p (g (γ v)) ∧ ∃ (c : Y) (t : I) (ε : I → Z), IsEnd c ∧ p ≠ c ∧
      f (γ v) ∈ hull p c ∧ f (γ v) ∈ hull e c ∧ v ≤ t ∧ f (γ t) = f (γ v) ∧
      (∀ x ≤ t, f (γ x) ∈ hull p (f (γ v))) ∧ (∀ x, t ≤ x → f (γ v) ∈ hull p (f (γ x))) ∧
      IsArcTo f a₀ c ε ∧ (∀ x ≤ t, ε x = γ x) ∧ ∀ x, t ≤ x → f (γ v) ∈ hull p (f (ε x)) := by
  have hF : Continuous fun x ↦ f (γ x) := hfc.comp hγ.1
  have hG : Continuous fun x ↦ g (γ x) := hgc.comp hγ.1
  have hm := hγ.mem_hull hY hf h₀ hp he hep
  have h1 : f (γ v) ∈ hull p (g (γ v)) := le_first hY hF hG huv hm huv'
  obtain ⟨c, t, ε, hc, hpc, h2, h4, k1, k2, k3, k4, k5, k6⟩ :=
    exists_turning hY hf hne h₀ hp hex he hep hγ hv h1
  refine ⟨h1, c, t, ε, hc, hpc, trans hY h1 h2, h4, ?_, k1, k2, k3, k4, k5, k6⟩
  by_contra! htv
  have hmv : max u t < v := max_lt huv htv
  have key (x : I) (hx : max u t ≤ x) (hxv : x < v) : f (γ v) ∉ hull (g (γ x)) e := fun h ↦
    huv' x ((le_max_left _ _).trans hx) hxv (hull_sub hY h (right_mem _ _)
      (mem_of_le hY (k3 x ((le_max_right _ _).trans hx)) (hm x)))
  have h5 : f (γ v) ∈ hull (g (γ (max u t))) (g (γ v)) := by
    rcases triangle hY (b := g (γ (max u t))) hv with h | h
    · rwa [hull_comm]
    · exact (key _ le_rfl hmv h).elim
  obtain ⟨w, h6, h7, h8⟩ := exists_value hY hG hmv.le h5
  have h9 : w < v := lt_of_le_of_ne h7 fun h ↦ hne (γ v) (by rw [← h8, h])
  exact key w h6 h9 (h8 ▸ left_mem _ _)

/-- There is a branch state above every tail state. -/
private theorem Tail.step {y e : Y} (h : Tail f g a₀ p y e) :
    ∃ y₁ e₁, Branch f g a₀ p y₁ e₁ ∧ y ∈ hull p y₁ ∧ y ≠ y₁ ∧ y ∉ hull y₁ e := by
  obtain ⟨γ, d, he, hep, hγ, hd, htail, hdir⟩ := h
  have hF : Continuous fun x ↦ f (γ x) := hfc.comp hγ.1
  have hG : Continuous fun x ↦ g (γ x) := hgc.comp hγ.1
  have hm := hγ.mem_hull hY hf h₀ hp he hep
  obtain ⟨v, hdv, -, hv, hbefore⟩ := exists_first hY hF hG (c := e) d.property.2
    (show f (γ d) ∉ _ by rwa [hd]) (show f (γ 1) ∈ _ by rw [hγ.2.2.2]; exact right_mem _ _)
  obtain ⟨hvg, c, t, ε, hc, hpc, hvc, hvec, hvt, k1, k2, k3, k4, k5, k6⟩ :=
    exists_branch hY hf hfc hgc hne h₀ hp hex he hep hγ hdv hv hbefore
  have hyv := htail v hdv.le
  have hyne : y ≠ f (γ v) := by
    intro h
    have h1 : y ∈ hull (g (γ d)) (g (γ v)) := by
      rw [← h] at hv
      rcases triangle hY (b := g (γ d)) hv with h2 | h2
      · rwa [hull_comm]
      · exact (hdir h2).elim
    obtain ⟨w, h2, h3, h4⟩ := exists_value hY hG hdv.le h1
    have h5 : w < v := lt_of_le_of_ne h3 fun h6 ↦ hne (γ v) (by rw [← h, ← h4, h6])
    exact hbefore w h2 h5 (h4 ▸ mem_of_le hY (htail w h2) (hm w))
  have hye : y ∉ hull (f (γ v)) e := notMem_of_lt hY hyv hyne (hm v)
  have hgt : f (γ v) ≠ g (γ t) := k1 ▸ hne _
  by_cases hB : f (γ v) ∈ hull (g (γ t)) e
  · by_cases hC : f (γ v) ∈ hull p (g (γ t))
    · -- a new direction
      obtain ⟨e₁, he₁, h1⟩ := exists_isEnd hY p (g (γ t))
      have h2 : f (γ v) ∉ hull (g (γ t)) e₁ := notMem_of_lt hY hC hgt h1
      have hpe₁ : p ≠ e₁ := by
        rintro rfl
        have : T2Space Y := hY.1.1.2.2.2
        have h3 := trans hY hC h1
        rw [hull_self] at h1 h3
        exact hgt (Eq.trans h3 (Eq.symm h1))
      refine ⟨f (γ v), e₁, ⟨e, γ, t, he₁, hpe₁, he, hep, hγ, k1, k2, k3, trans hY hC h1, hm v, ?_,
        h2⟩, hyv, hyne, hye⟩
      rcases triangle hY (b := e₁) hB with h | h
      · exact (h2 h).elim
      · rwa [hull_comm]
    · -- the direction of `p` is impossible
      exfalso
      have h1 : f (γ v) ∈ hull (g (γ v)) (g (γ t)) := by
        rcases triangle hY (b := g (γ t)) hvg with h | h
        · exact (hC h).elim
        · rwa [hull_comm]
      have hcl : IsClosed (Icc v t ∩ {x | g (γ x) = f (γ v)}) :=
        have : T2Space Y := hY.1.1.2.2.2
        isClosed_Icc.inter (isClosed_eq hG continuous_const)
      obtain ⟨w, h2, h3, h4⟩ := exists_value hY hG hvt h1
      obtain ⟨t₀, ⟨⟨h5, h6⟩, h7⟩, h8⟩ := hcl.isCompact.exists_isGreatest ⟨w, ⟨h2, h3⟩, h4⟩
      have h7 : g (γ t₀) = f (γ v) := h7
      have h9 (x : I) (hx : t₀ < x) (hxt : x ≤ t) : f (γ v) ∉ hull p (g (γ x)) := by
        intro h
        rcases triangle hY (b := g (γ t)) h with h10 | h10
        · exact hC h10
        · rw [hull_comm] at h10
          obtain ⟨z, h11, h12, h13⟩ := exists_value hY hG hxt h10
          exact (hx.trans_le h11).not_ge (h8 ⟨⟨h5.trans (hx.le.trans h11), h12⟩, h13⟩)
      have h10 : f (γ t₀) ∉ hull (g (γ t₀)) e := by
        rw [h7]
        exact notMem_of_lt hY (k2 t₀ h6) (h7 ▸ hne _) (hm v)
      obtain ⟨z, h11, h12, h13, h14⟩ := exists_first hY hF hG h6 h10
        (show f (γ t) ∈ _ by rwa [k1])
      obtain ⟨h15, -, t', -, -, -, -, -, h16, -, h17, -⟩ :=
        exists_branch hY hf hfc hgc hne h₀ hp hex he hep hγ h11 h13 h14
      exact h9 z h11 h12 (trans hY (h17 v (h5.trans (h11.le.trans h16))) h15)
  · -- the old direction
    refine ⟨f (γ v), e, ⟨c, ε, t, he, hep, hc, hpc, k4, by rw [k5 t le_rfl, k1], fun u hu ↦ ?_, k6,
      hm v, hvc, hull_comm e c ▸ hvec, by rwa [k5 t le_rfl]⟩, hyv, hyne, hye⟩
    rw [k5 u hu]
    exact k2 u hu

omit hfc hex in
/-- A branch state gives a tail point on every arc in its direction. -/
private theorem Branch.exists_tail {y e : Y} (h : Branch f g a₀ p y e) {e' : Y} (he' : IsEnd e')
    (hpe' : p ≠ e') (hye' : y ∉ hull e e') {δ : I → Z} (hδ : IsArcTo f a₀ e' δ) :
    ∃ s, f (δ s) = y ∧ (∀ u, s ≤ u → y ∈ hull p (f (δ u))) ∧ y ∉ hull (g (δ s)) e' := by
  obtain ⟨c, γ, d, he, hpe, hc, hpc, hγ, hd, h1, h2, h3, h4, h5, h6⟩ := h
  have hG : Continuous fun x ↦ g (γ x) := hgc.comp hγ.1
  have h7 : y ∈ hull p e' := (triangle hY (b := e') h3).resolve_right fun h ↦
    hye' (hull_comm e e' ▸ h)
  have h8 : y ∈ hull c e' := (triangle hY (b := e') h5).resolve_right fun h ↦
    hye' (hull_comm e e' ▸ h)
  have hce' : c ≠ e' := by
    rintro rfl
    exact hye' (hull_comm c e ▸ h5)
  obtain ⟨t, s, k1, k2, k3, k4, k5, -⟩ :=
    exists_centre hY hf h₀ hp hc he' hpc hpe' hce' hγ hδ h4 h7 h8
  refine ⟨s, by rw [← k1, k2], k5, fun h ↦ ?_⟩
  rw [← k1] at h
  have h9 : y ∈ hull (g (γ t)) (g (γ d)) := by
    rcases triangle hY (b := g (γ d)) h with h | h
    · exact h
    · rcases triangle hY (b := e) h with h | h
      · exact (h6 h).elim
      · exact (hye' h).elim
  rcases le_total t d with htd | htd
  · obtain ⟨w, h10, h11, h12⟩ := exists_value hY hG htd h9
    exact hne (γ w) ((antisymm hY (h1 w h11) (k4 w h10)).trans h12.symm)
  · rw [hull_comm] at h9
    obtain ⟨w, h10, h11, h12⟩ := exists_value hY hG htd h9
    exact hne (γ w) ((antisymm hY (k3 w h11) (h2 w h10)).trans h12.symm)

omit hfc in
private theorem Branch.tail {y e : Y} (h : Branch f g a₀ p y e) : Tail f g a₀ p y e := by
  have : T2Space Y := hY.1.1.2.2.2
  obtain ⟨-, γ, d, he, hpe, -, -, -, hd, -, -, -, -, -, h6⟩ := id h
  obtain ⟨δ, hδ⟩ := hex e he hpe
  have h7 : y ∉ hull e e := fun h ↦ h6 (by
    rw [hull_self] at h
    rw [show y = e from h]
    exact right_mem _ _)
  obtain ⟨s, h1, h2, h3⟩ := h.exists_tail hY hf hgc hne h₀ hp he hpe h7 hδ
  exact ⟨δ, s, he, hpe, hδ, h1, h2, h3⟩

/-! ### Limits of branch states -/

/-- The second state lies above the first one, in its direction. -/
private def Above (p : Y) (q q' : Y × Y) : Prop :=
  q.1 ∈ hull p q'.1 ∧ q.1 ≠ q'.1 ∧ q.1 ∉ hull q'.1 q.2

omit hf hfc hgc hne h₀ hp hex in
private theorem Above.trans {q q' q'' : Y × Y} (h : Above p q q') (h' : Above p q' q'') :
    Above p q q'' := by
  refine ⟨Dendroids.trans hY h.1 h'.1, fun h1 ↦ h.2.1 (antisymm hY h.1 (h1 ▸ h'.1)), fun h1 ↦ ?_⟩
  rcases triangle hY (b := q'.1) h1 with h2 | h2
  · exact notMem_of_lt hY h.1 h.2.1 h'.1 (hull_comm q''.1 q'.1 ▸ h2)
  · exact h.2.2 h2

private theorem exists_limit {S : Set (Y × Y)} (hS : ∀ q ∈ S, Branch f g a₀ p q.1 q.2)
    (hSn : S.Nonempty) (hchain : ∀ q ∈ S, ∀ q' ∈ S, q.1 ∈ hull p q'.1 ∨ q'.1 ∈ hull p q.1)
    (hmax : ∀ q ∈ S, ∃ q' ∈ S, Above p q q') :
    ∃ y e, Tail f g a₀ p y e ∧ ∀ q ∈ S, q.1 ∈ hull p y ∧ q.1 ≠ y := by
  have : T2Space Y := hY.1.1.2.2.2
  obtain ⟨b, hb⟩ := exists_upper hY (hSn.image Prod.fst) (p := p) (by
    rintro _ ⟨q, hq, rfl⟩ _ ⟨q', hq', rfl⟩
    exact hchain q hq q' hq')
  obtain ⟨e, he, hbe⟩ := exists_isEnd hY p b
  have hSe (q) (hq : q ∈ S) : q.1 ∈ hull p e := trans hY (hb _ ⟨q, hq, rfl⟩) hbe
  have hpe : p ≠ e := by
    rintro rfl
    obtain ⟨q, hq⟩ := hSn
    obtain ⟨q', hq', h⟩ := hmax q hq
    have h1 := hSe q hq
    have h2 := hSe q' hq'
    rw [hull_self] at h1 h2
    exact h.2.1 (Eq.trans h1 (Eq.symm h2))
  obtain ⟨δ, hδ⟩ := hex e he hpe
  have hF : Continuous fun x ↦ f (δ x) := hfc.comp hδ.1
  have hG : Continuous fun x ↦ g (δ x) := hgc.comp hδ.1
  have hm := hδ.mem_hull hY hf h₀ hp he hpe
  let T : Set I := {d | f (δ d) ∈ Prod.fst '' S ∧
    (∀ u, d ≤ u → f (δ d) ∈ hull p (f (δ u))) ∧ f (δ d) ∉ hull (g (δ d)) e}
  have hT (q) (hq : q ∈ S) : ∃ d ∈ T, f (δ d) = q.1 := by
    obtain ⟨q', hq', h1, h2, h3⟩ := hmax q hq
    obtain ⟨d, k1, k2, k3⟩ := (hS q hq).exists_tail hY hf hgc hne h₀ hp he hpe (by
      intro h
      rcases triangle hY (b := q'.1) h with h4 | h4
      · exact h3 (hull_comm q.2 q'.1 ▸ h4)
      · exact notMem_of_lt hY h1 h2 (hSe q' hq') h4) hδ
    exact ⟨d, ⟨⟨q, hq, k1.symm⟩, by rwa [k1], by rwa [k1]⟩, k1⟩
  have hTn : T.Nonempty := by
    obtain ⟨q, hq⟩ := hSn
    obtain ⟨d, hd, -⟩ := hT q hq
    exact ⟨d, hd⟩
  let D := sSup T
  have hD : D ∈ closure T := sSup_mem_closure hTn
  have hle {d : I} (hd : d ∈ T) : d ≤ D := le_sSup hd
  have htail (w : I) (hw : D ≤ w) : f (δ D) ∈ hull p (f (δ w)) :=
    ((isClosed_hull p (f (δ w))).preimage hF).closure_subset_iff.2
      (show T ⊆ _ from fun d hd ↦ hd.2.1 w ((hle hd).trans hw)) hD
  have hg : f (δ D) ∈ hull p (g (δ D)) := by
    have h1 := (isOpen_notMem hY hF hG p).isClosed_compl.closure_subset_iff.2
      (show T ⊆ _ from fun d hd h ↦ h (by
        rw [hull_comm]
        exact (triangle hY (b := g (δ d)) (hm d)).resolve_right hd.2.2)) hD
    rw [hull_comm]
    exact not_not.1 h1
  have hS' (q) (hq : q ∈ S) : q.1 ∈ hull p (f (δ D)) ∧ q.1 ≠ f (δ D) := by
    have h1 (q) (hq : q ∈ S) : q.1 ∈ hull p (f (δ D)) := by
      obtain ⟨d, hd, h2⟩ := hT q hq
      exact h2 ▸ hd.2.1 D (hle hd)
    refine ⟨h1 q hq, fun h ↦ ?_⟩
    obtain ⟨q', hq', h2⟩ := hmax q hq
    exact h2.2.1 (antisymm hY h2.1 (h ▸ h1 q' hq'))
  by_cases hdir : f (δ D) ∈ hull (g (δ D)) e
  · obtain ⟨c, t, ε, hc, hpc, h2, -, k1, k2, k3, k4, k5, k6⟩ :=
      exists_turning hY hf hne h₀ hp hex he hpe hδ hdir hg
    have hDt : D ≤ t := by
      by_contra! h
      obtain ⟨d, hd, htd⟩ := lt_sSup_iff.1 h
      obtain ⟨q, hq, h3⟩ := hd.1
      exact (hS' q hq).2 (antisymm hY (hS' q hq).1 (h3 ▸ k3 d htd.le))
    refine ⟨f (δ D), c, ⟨ε, D, hc, hpc, k4, by rw [k5 D hDt], fun u hu ↦ ?_, ?_⟩, hS'⟩
    · rcases le_total u t with hut | hut
      · rw [k5 u hut]; exact htail u hu
      · exact k6 u hut
    · rw [k5 D hDt]
      exact notMem_of_lt hY hg (hne _) h2
  · exact ⟨f (δ D), e, ⟨δ, D, he, hpe, hδ, rfl, htail, hdir⟩, hS'⟩

private theorem false_of_ne : False := by
  have hstep {y e : Y} (h : Tail f g a₀ p y e) := h.step hY hf hfc hgc hne h₀ hp hex
  have htail {y e : Y} (h : Branch f g a₀ p y e) := h.tail hY hf hgc hne h₀ hp hex
  have hub (c : Set {q : Y × Y // Branch f g a₀ p q.1 q.2})
      (hc : IsChain (fun q q' ↦ Above p q.val q'.val) c) : 
      ∃ ub : {q : Y × Y // Branch f g a₀ p q.1 q.2}, ∀ q ∈ c, Above p q.val ub.val := by
    rcases c.eq_empty_or_nonempty with rfl | hcn
    · -- the initial state
      obtain ⟨e, he, h1⟩ := exists_isEnd hY p (g a₀)
      have hpg : p ≠ g a₀ := h₀ ▸ hne a₀
      have hpe : p ≠ e := by
        rintro rfl
        have : T2Space Y := hY.1.1.2.2.2
        rw [hull_self] at h1
        exact hpg (Eq.symm h1)
      obtain ⟨γ, hγ⟩ := hex e he hpe
      obtain ⟨y, e', h, -⟩ := hstep (y := p) (e := e) ⟨γ, 0, he, hpe, hγ, by rw [hγ.2.2.1, h₀],
        fun u _ ↦ left_mem _ _, by
          rw [hγ.2.2.1]
          exact notMem_of_lt hY (left_mem _ _) hpg h1⟩
      exact ⟨⟨(y, e'), h⟩, fun a ha ↦ (ha : False).elim⟩
    · by_cases hmax : ∀ q ∈ c, ∃ q' ∈ c, Above p q.val q'.val
      · have hmax' : ∀ q ∈ Subtype.val '' c, ∃ q' ∈ Subtype.val '' c, Above p q q' := by
          rintro _ ⟨q, hq, rfl⟩
          obtain ⟨q', hq', h⟩ := hmax q hq
          exact ⟨q', ⟨q', hq', rfl⟩, h⟩
        obtain ⟨y, e, h, h1⟩ := exists_limit hY hf hfc hgc hne h₀ hp hex (S := Subtype.val '' c)
          (by rintro _ ⟨q, -, rfl⟩; exact q.property) (hcn.image _) (by
            rintro _ ⟨q, hq, rfl⟩ _ ⟨q', hq', rfl⟩
            by_cases hqq : q = q'
            · rw [hqq]; exact Or.inl (right_mem _ _)
            · exact (hc hq hq' hqq).imp (fun h ↦ h.1) fun h ↦ h.1) hmax'
        obtain ⟨y', e', h', h2, h3, -⟩ := hstep h
        refine ⟨⟨(y', e'), h'⟩, fun q hq ↦ ?_⟩
        obtain ⟨q', hq', h4⟩ := hmax q hq
        obtain ⟨h5, h6⟩ := h1 q' ⟨q', hq', rfl⟩
        have h7 := trans hY h5 h2
        refine ⟨trans hY h4.1 h7, fun h8 ↦ h4.2.1 (antisymm hY h4.1 (?_)), fun h8 ↦ ?_⟩
        · rw [h8]; exact h7
        · rcases triangle hY (b := q'.val.1) h8 with h9 | h9
          · exact notMem_of_lt hY h4.1 h4.2.1 h7 (hull_comm y' q'.val.1 ▸ h9)
          · exact h4.2.2 h9
      · push Not at hmax
        obtain ⟨m, hmc, hm⟩ := hmax
        obtain ⟨y, e, h, h1⟩ := hstep (htail m.property)
        refine ⟨⟨(y, e), h⟩, fun q hq ↦ ?_⟩
        by_cases hqm : q = m
        · rw [hqm]; exact h1
        · exact ((hc hq hmc hqm).resolve_right (hm q hq)).trans hY h1
  obtain ⟨m, hm⟩ := exists_maximal_of_chains_bounded hub fun h h' ↦ h.trans hY h'
  obtain ⟨y, e, h, h1, h2, h3⟩ := hstep (htail m.property)
  have h4 := hm ⟨(y, e), h⟩ ⟨h1, h2, h3⟩
  exact h2 (antisymm hY h1 h4.1)

omit hY hf hfc hgc hne h₀ hp hex in
/-- Every weakly arc-preserving map of a continuum onto a dendroid is universal. -/
public theorem op4692 : PearlTopologyProceedings1.PearlG36WeaklyArcPreservingOntoDendroidUniv := by
  intro X Y _ _ f hX hY hfc hfs hw
  have : T2Space X := hX.1.2.2.2
  obtain ⟨X', -, hXc, hXa, hXs, hXp⟩ := hw
  refine ⟨hfc, fun g hgc ↦ by_contra fun hno ↦ ?_⟩
  push Not at hno
  let F (x : X') : Y := f x
  have hF : Function.Surjective F := fun y ↦ by
    obtain ⟨x, hx, h⟩ := hXs.symm.subset (mem_univ y)
    exact ⟨⟨x, hx⟩, h⟩
  have hPA : PreservesArcs F := by
    rintro A ⟨h⟩
    have h1 : F '' A = f '' (Subtype.val '' A) := by rw [image_image]
    rw [h1]
    exact hXp _ (by rintro _ ⟨x, -, rfl⟩; exact x.property)
      ⟨(IsEmbedding.subtypeVal.homeomorphImage A).symm.trans h⟩
  obtain ⟨x, hx⟩ := hXc.nonempty
  obtain ⟨p, hp, -⟩ := exists_isEnd hY (f x) (f x)
  obtain ⟨a₀, h₀⟩ := hF p
  refine false_of_ne hY hPA (hfc.comp continuous_subtypeVal) (hgc.comp continuous_subtypeVal)
    (fun x ↦ hno x) h₀ hp fun e _ hpe ↦ ?_
  obtain ⟨a, ha⟩ := hF e
  obtain ⟨γ, hγ⟩ := ArcConnectedSpace.exists_arc a₀ a fun h ↦ hpe (by rw [← h₀, ← ha, h])
  exact ⟨γ, γ.continuous, hγ.injective, γ.source, by rw [γ.target, ha]⟩

end TopologyByExample.OpenProblems.Resolved.Coincidences
