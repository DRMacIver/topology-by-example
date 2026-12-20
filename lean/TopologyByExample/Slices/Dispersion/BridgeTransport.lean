/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Slices.FiniteT0.BundlePart05
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
public import Mathlib.Topology.Subpath
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps

/-!
# Extending group-valued path labels by subdivision

Labels multiplicative within each member of an open cover extend to transport
on the fundamental groupoid. Subdivide a path into short pieces. The labels
of those pieces multiply in composition order. For a homotopy, use the same
subdivision at nearby times and compare by the four edges of each rectangle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.PilotBridge

variable {X G : Type} [TopologicalSpace X] [Group G] {U : Bool → Set X}

/-- A homotopy-invariant label, multiplicative for paths in any one chart. -/
structure PathLabel (U : Bool → Set X) (G : Type) [Group G] where
  chart : ∀ i, IsOpen (U i)
  cover : (⋃ i, U i) = univ
  /-- The group element assigned to a path. -/
  val : ∀ {x y : X}, Path x y → G
  unit : ∀ x : X, val (Path.refl x) = 1
  hom : ∀ {x y : X} {p q : Path x y}, p.Homotopic q → val p = val q
  mul : ∀ {x y z : X} {p : Path x y} {q : Path y z} (i : Bool),
    range p ⊆ U i → range q ⊆ U i → val (p.trans q) = val q * val p

namespace PathLabel

variable (D : PathLabel U G) {x y z : X}

/-- Changing the endpoint witnesses leaves the label unchanged. -/
private theorem congr {a b : X} {p : Path x y} {q : Path a b} (he : ∀ t, p t = q t) :
    D.val p = D.val q := by
  obtain rfl : x = a := p.source.symm.trans ((he 0).trans q.source)
  obtain rfl : y = b := p.target.symm.trans ((he 1).trans q.target)
  exact congrArg D.val (Path.ext (funext he))

include D in
/-- Induction along a path by segments contained in charts. -/
private theorem reach (p : Path x y) (P : I → Prop) (h₀ : P 0)
    (hs : ∀ s t, s ≤ t → ∀ i, range (p.subpath s t) ⊆ U i → P s → P t) : P 1 := by
  obtain ⟨n, u, hm, hu, hv, hsub⟩ :=
    FinitePoset.exists_subdivision_subordinate p U D.chart D.cover
  have h (k : Fin (n + 1)) : P (u k) := by
    induction k using Fin.induction with
    | zero => rwa [hu]
    | succ k ih =>
      obtain ⟨i, hi⟩ := hsub k
      exact hs _ _ (hm (Fin.castSucc_le_succ k)) i hi ih
  exact hv ▸ h (Fin.last n)

/-- Splitting a subordinate segment leaves both halves in its chart. -/
private theorem split {p : Path x y} {s t r : I} (hs : s ≤ r) (ht : r ≤ t)
    {i : Bool} (hi : range (p.subpath s t) ⊆ U i) :
    range (p.subpath s r) ⊆ U i ∧ range (p.subpath r t) ⊆ U i := by
  rw [Path.range_subpath_of_le _ _ _ (hs.trans ht)] at hi
  rw [Path.range_subpath_of_le _ _ _ hs, Path.range_subpath_of_le _ _ _ ht]
  exact ⟨(image_mono (Icc_subset_Icc_right ht)).trans hi,
    (image_mono (Icc_subset_Icc_left hs)).trans hi⟩

/-- Inserting a division point does not change the product within a chart. -/
private theorem step {p : Path x y} {s t r : I} {i : Bool}
    (hs : range (p.subpath s r) ⊆ U i) (ht : range (p.subpath r t) ⊆ U i) :
    D.val (p.subpath s t) = D.val (p.subpath r t) * D.val (p.subpath s r) :=
  (D.hom (Path.Homotopic.subpath_trans_subpath p s r t)).symm.trans (D.mul _ hs ht)

/-- A choice of accumulated labels up to a specified time. -/
def Along (p : Path x y) (r : I) (F : I → G) : Prop :=
  ∀ s t, s ≤ t → t ≤ r → ∀ i, range (p.subpath s t) ⊆ U i →
    F t = D.val (p.subpath s t) * F s

/-- Labels extend along an entire interval by subdivision. -/
theorem exists_along (p : Path x y) : ∃ F, F 0 = 1 ∧ D.Along p 1 F := by
  refine D.reach p (fun t ↦ ∃ F, F 0 = 1 ∧ D.Along p t F) ⟨fun _ ↦ 1, rfl, ?_⟩ ?_
  · intro s t hst ht i _
    obtain rfl : t = 0 := le_antisymm ht unitInterval.nonneg'
    obtain rfl : s = 0 := le_antisymm hst unitInterval.nonneg'
    rw [Path.subpath_self, D.unit, one_mul]
  rintro r u hru i hi ⟨F, hF, ha⟩
  let K := fun t ↦ if t ≤ r then F t else D.val (p.subpath r t) * F r
  have le (t) (h : t ≤ r) : K t = F t := ite_eq_left h
  have ge (t) (h : r ≤ t) : K t = D.val (p.subpath r t) * F r := by
    rcases h.eq_or_lt with rfl | h
    · rw [le _ le_rfl, Path.subpath_self, D.unit, one_mul]
    exact ite_eq_right h.not_ge
  refine ⟨K, (le 0 unitInterval.nonneg').trans hF, ?_⟩
  intro s t hst htu j hj
  rcases le_total t r with ht | ht
  · rw [le t ht, le s (hst.trans ht), ha s t hst ht j hj]
  rw [ge t ht]
  rcases le_total s r with hs | hs
  · obtain ⟨h₁, h₂⟩ := split hs ht hj
    rw [le s hs, D.step h₁ h₂, ha s r hs le_rfl j h₁, mul_assoc]
  obtain ⟨h₁, h₂⟩ := split hs hst (split ht htu hi).1
  rw [ge s hs, D.step h₁ h₂, mul_assoc]

/-- Accumulated labels along a path, starting with the identity. -/
def accum (p : Path x y) : I → G := (D.exists_along p).choose

/-- The initial accumulated value is the identity. -/
private theorem accum_zero (p : Path x y) : D.accum p 0 = 1 :=
  (D.exists_along p).choose_spec.1

/-- Accumulating over a single chart amounts to one multiplication. -/
private theorem accum_step (p : Path x y) {s t : I} (h : s ≤ t)
    {i : Bool} (hi : range (p.subpath s t) ⊆ U i) :
    D.accum p t = D.val (p.subpath s t) * D.accum p s :=
  (D.exists_along p).choose_spec.2 s t h unitInterval.le_one' i hi

/-- Multiply the labels of a subdivision of a path. -/
def transport (p : Path x y) : G := D.accum p 1

/-- A map agreeing with the original labels locally agrees with their extension. -/
theorem transport_map {M : Type} [Group M] (f : G →* M)
    (L : ∀ {a b : X}, Path a b → M)
    (h₀ : ∀ a : X, L (Path.refl a) = 1)
    (he : ∀ {a b c d : X} {p : Path a b} {q : Path c d}, (∀ t, p t = q t) → L p = L q)
    (hm : ∀ {a b : X} (p : Path a b) (s t : I),
      L (p.subpath 0 t) = L (p.subpath s t) * L (p.subpath 0 s))
    (h : ∀ {a b : X} (p : Path a b) (i : Bool), range p ⊆ U i → f (D.val p) = L p)
    (p : Path x y) : f (D.transport p) = L p := by
  apply Eq.trans (b := L (p.subpath 0 1))
  · refine D.reach p (fun t ↦ f (D.accum p t) = L (p.subpath 0 t)) ?_ ?_
    · rw [D.accum_zero, map_one, Path.subpath_self, h₀]
    intro s t hst i hi ih
    rw [D.accum_step _ hst hi, map_mul, h _ i hi, ih, hm p s t]
  exact he fun t ↦ by rw [Path.subpath_zero_one]; rfl

/-- Reparametrize a subinterval by a nondecreasing affine function. -/
private theorem affine {a b : X} (p : Path x y) (q : Path a b) (u : I → I)
    (hm : Monotone u)
    (ha : ∀ s t v, u (Icc.convexComb s t v) = Icc.convexComb (u s) (u t) v)
    (he : ∀ t, q (u t) = p t) :
    D.accum q (u 1) = D.transport p * D.accum q (u 0) := by
  refine D.reach p (fun t ↦ D.accum q (u t) = D.accum p t * D.accum q (u 0)) ?_ ?_
  · rw [D.accum_zero, one_mul]
  intro s t hst i hi ih
  have eq (v : I) : q.subpath (u s) (u t) v = p.subpath s t v := by
    change q (Icc.convexComb _ _ _) = p (Icc.convexComb _ _ _)
    rw [← ha, he]
  have hk : range (q.subpath (u s) (u t)) ⊆ U i := (congrArg range (funext eq)).subset.trans hi
  rw [D.accum_step _ (hm hst) hk, ih, D.congr eq, D.accum_step _ hst hi, mul_assoc]

/-- Transport along a concatenation is multiplication in composition order. -/
theorem transport_trans (p : Path x y) (q : Path y z) :
    D.transport (p.trans q) = D.transport q * D.transport p := by
  let l : I → I := fun t ↦ ⟨t / 2, by constructor <;> linarith [t.property.1, t.property.2]⟩
  let r : I → I := fun t ↦ ⟨(t + 1) / 2, by constructor <;> linarith [t.property.1, t.property.2]⟩
  have hl : D.accum (p.trans q) (l 1) = D.transport p * D.accum (p.trans q) (l 0) := by
    apply D.affine
    · exact fun s t h ↦ div_le_div_of_nonneg_right (show (s : ℝ) ≤ t from h) (by norm_num)
    · intro s t v
      apply Subtype.ext
      simp only [l, Icc.coe_convexComb]
      ring
    intro t
    rw [← Path.extend_apply (p.trans q) (l t).property, Path.extend_trans_of_le_half _ _
      (show (l t : ℝ) ≤ 1 / 2 from div_le_div_of_nonneg_right t.property.2 (by norm_num))]
    rw [show 2 * (l t : ℝ) = t by dsimp [l]; ring, Path.extend_apply _ t.property]
  have hr : D.accum (p.trans q) (r 1) = D.transport q * D.accum (p.trans q) (r 0) := by
    apply D.affine
    · exact fun s t h ↦ div_le_div_of_nonneg_right
        (add_le_add_left (show (s : ℝ) ≤ t from h) 1) (by norm_num)
    · intro s t v
      apply Subtype.ext
      simp only [r, Icc.coe_convexComb]
      ring
    intro t
    rw [← Path.extend_apply (p.trans q) (r t).property, Path.extend_trans_of_half_le _ _
      (show 1 / 2 ≤ (r t : ℝ) by dsimp [r]; linarith [t.property.1])]
    rw [show 2 * (r t : ℝ) - 1 = t by dsimp [r]; ring, Path.extend_apply _ t.property]
  have l0 : l 0 = 0 := Subtype.ext (by norm_num [l])
  have r1 : r 1 = 1 := Subtype.ext (by norm_num [r])
  have h : r 0 = l 1 := Subtype.ext (by simp [l, r])
  rw [r1, h, hl, l0, D.accum_zero, mul_one] at hr
  exact hr

/-- Restrict the time variable of a path homotopy to a subinterval. -/
private def band {p q : Path x y} (H : p.Homotopy q) (r r' : I) :
    (H.eval r).toContinuousMap.Homotopy (H.eval r').toContinuousMap where
  toFun u := H (Icc.convexComb r r' u.1, u.2)
  continuous_toFun := by fun_prop
  map_zero_left t := by simp
  map_one_left t := by simp

/-- In a single chart the two routes around a rectangle give equal products. -/
private theorem rectangle {p q : Path x y} (H : p.Homotopy q) {r r' s t : I}
    (i : Bool) (hi : ∀ a ∈ uIcc r r', range ((H.eval a).subpath s t) ⊆ U i) :
    D.val ((band H r r').evalAt t) * D.val ((H.eval r).subpath s t) =
      D.val ((H.eval r').subpath s t) * D.val ((band H r r').evalAt s) := by
  have hv (w : I) (hw : w ∈ uIcc s t) : range ((band H r r').evalAt w) ⊆ U i := by
    rintro _ ⟨a, rfl⟩
    have ha : Icc.convexComb r r' a ∈ uIcc r r' := by
      rw [← Path.range_subpathAux]
      exact mem_range_self _
    have h := hi _ ha
    rw [Path.range_subpath] at h
    exact h ⟨w, hw, rfl⟩
  rw [← D.mul i (hi r left_mem_uIcc) (hv t right_mem_uIcc),
    ← D.mul i (hv s left_mem_uIcc) (hi r' right_mem_uIcc)]
  exact D.hom (Path.Homotopic.map_trans_evalAt (band H r r') (Path.id.subpath s t))

/-- Cancelling the vertical labels along the subdivision preserves transport. -/
private theorem band_eq {p q : Path x y} (H : p.Homotopy q) {r r' : I}
    {n : ℕ} (u : Fin (n + 1) → I) (hm : Monotone u) (hu : u 0 = 0) (hv : u (Fin.last n) = 1)
    (i : Fin n → Bool)
    (h : ∀ a ∈ uIcc r r', ∀ k, range ((H.eval a).subpath (u k.castSucc) (u k.succ)) ⊆ U (i k)) :
    D.transport (H.eval r') = D.transport (H.eval r) := by
  have h₀ : D.val ((band H r r').evalAt 0) = 1 := by
    apply Eq.trans _ (D.unit x)
    exact D.congr fun a ↦ H.source _
  have h₁ : D.val ((band H r r').evalAt 1) = 1 := by
    apply Eq.trans _ (D.unit y)
    exact D.congr fun a ↦ H.target _
  have hc (k : Fin (n + 1)) : D.accum (H.eval r') (u k) =
      D.val ((band H r r').evalAt (u k)) * D.accum (H.eval r) (u k) := by
    induction k using Fin.induction with
    | zero => rw [hu, D.accum_zero, h₀, one_mul, D.accum_zero]
    | succ k ih =>
      have hk := hm (Fin.castSucc_le_succ k)
      rw [D.accum_step _ hk (h r' right_mem_uIcc k), ih,
        D.accum_step _ hk (h r left_mem_uIcc k), ← mul_assoc, ← mul_assoc,
        D.rectangle H (i k) (fun a ha ↦ h a ha k)]
  have hlast := hc (Fin.last n)
  rw [hv, h₁, one_mul] at hlast
  exact hlast

/-- The transport of a homotopy relative to endpoints is independent of time. -/
theorem transport_hom {p q : Path x y} (hp : p.Homotopic q) : D.transport p = D.transport q := by
  obtain ⟨H⟩ := hp
  have hc : IsLocallyConstant (fun a ↦ D.transport (H.eval a)) := by
    apply (IsLocallyConstant.iff_eventually_eq _).mpr
    intro r
    obtain ⟨n, u, hm, hu, hv, hsub⟩ :=
      FinitePoset.exists_subdivision_subordinate (H.eval r) U D.chart D.cover
    choose i hi using hsub
    obtain ⟨a, b, hr, hn, hs⟩ := exists_Icc_mem_subset_of_mem_nhds
      (FinitePoset.eventually_subdivision_subordinate_of_homotopy H r U D.chart u hm i hi)
    filter_upwards [hn] with r' hr'
    exact D.band_eq H u hm hu hv i (fun _ hx ↦ hs (ordConnected_Icc.uIcc_subset hr hr' hx))
  simpa only [Path.Homotopy.eval_zero, Path.Homotopy.eval_one] using
    hc.apply_eq_of_preconnectedSpace 0 1

/-- The representation of the fundamental group defined by the labels. -/
def loopHom (x : X) : FundamentalGroup X x →* G :=
  MonoidHom.mk' (fun g ↦ Quotient.lift (fun p ↦ D.transport p)
    (fun _ _ h ↦ D.transport_hom h) g.toPath) (by
      rintro ⟨g⟩ ⟨h⟩
      exact Quotient.inductionOn₂ g h (fun p q ↦ D.transport_trans q p))

/-- The value of the representation on a loop is its transport. -/
theorem loopHom_apply (p : Path x x) :
    D.loopHom x (FundamentalGroup.fromPath ⟦p⟧) = D.transport p := rfl

end PathLabel

end TopologyByExample.PilotBridge
