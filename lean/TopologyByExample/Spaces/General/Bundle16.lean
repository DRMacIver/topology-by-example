/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Basic
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle05
import all TopologyByExample.Spaces.CofiniteAndFilter.Bundle05
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Spaces.CompactT1HomogeneousInt.Bundle01
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle02
import all TopologyByExample.Spaces.RealAndMetric.Bundle02
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorff.Bundle02
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle11
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle05
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Spaces.General.Bundle16`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.AffineHyperplanes
section _Consolidated_001

/-!
# The topology of complements of finite-coordinate affine hyperplanes

Affine maps taking prescribed ordered pairs to one another give
two-transitivity. Perturbing a sequence on a line in successively
higher coordinates gives it discrete range without disturbing its
convergence to every point of the line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.AffineHyperplanes

/-- Real sequences. -/
@[ext] structure Space where
  /-- The sequence of coordinates. -/
  coord : ℕ → ℝ

/-- A displacement by a multiple of the vector from z to y. -/
def step (x y z : Space) (t : ℝ) : Space :=
  ⟨fun i ↦ x.coord i + t * (y.coord i - z.coord i)⟩

/-- An affine function depending on finitely many coordinates. -/
structure Test (f : Space → ℝ) : Prop where
  /-- The affine identity. -/
  affine : ∀ x y z t, f (step x y z t) = f x + t * (f y - f z)
  /-- The finite dependence condition. -/
  bounded : ∃ N : ℕ, ∀ x y, (∀ i < N, x.coord i = y.coord i) → f x = f y

instance : TopologicalSpace Space :=
  generateFrom {U | ∃ f, Test f ∧ U = {x | f x ≠ 0}}

private theorem op {f : Space → ℝ} (h : Test f) : IsOpen {x | f x ≠ 0} :=
  isOpen_generateFrom_of_mem ⟨f, h, rfl⟩

private theorem coord (i : ℕ) : Test (fun x ↦ x.coord i) :=
  ⟨fun _ _ _ _ ↦ rfl, i + 1, fun _ _ h ↦ h _ (Nat.lt_succ_self i)⟩

private theorem const (r : ℝ) : Test (fun _ ↦ r) :=
  ⟨fun _ _ _ _ ↦ by simp, 0, fun _ _ _ ↦ rfl⟩

private theorem Test.add {f g : Space → ℝ} (hf : Test f) (hg : Test g) :
    Test (fun x ↦ f x + g x) := by
  obtain ⟨m, hm⟩ := hf.bounded
  obtain ⟨n, hn⟩ := hg.bounded
  refine ⟨fun x y z t ↦ ?_, max m n, fun x y h ↦ ?_⟩
  · rw [hf.affine, hg.affine]
    ring
  rw [hm x y (fun i hi ↦ h i (by omega)), hn x y (fun i hi ↦ h i (by omega))]

instance : T1Space Space := by
  refine ⟨fun a ↦ isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr ?_)⟩
  intro x hx
  obtain ⟨i, hi⟩ := Function.ne_iff.mp (show x.coord ≠ a.coord from fun h ↦ hx (Space.ext h))
  refine ⟨_, ?_, op ((coord i).add (const (-a.coord i))), by
    simpa [sub_eq_add_neg] using (sub_ne_zero.mpr hi)⟩
  intro y hy he
  have h : y = a := he
  subst y
  exact hy (add_neg_cancel _)

private theorem sep {a b c d : Space} (h₁ : a ≠ b) (h₂ : c ≠ d) :
    ∃ f, Test f ∧ f a ≠ f b ∧ f c ≠ f d := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp (show a.coord ≠ b.coord from fun h ↦ h₁ (Space.ext h))
  obtain ⟨j, hj⟩ := Function.ne_iff.mp (show c.coord ≠ d.coord from fun h ↦ h₂ (Space.ext h))
  by_cases h : c.coord i = d.coord i
  · by_cases h' : a.coord j = b.coord j
    · exact ⟨_, (coord i).add (coord j), by simpa [h'], by simpa [h]⟩
    exact ⟨_, coord j, h', hj⟩
  exact ⟨_, coord i, hi, h⟩

private def scale (f : Space → ℝ) (a b x : Space) : ℝ := (f x - f a) / (f b - f a)

private def send (f : Space → ℝ) (a b c d x : Space) : Space :=
  step (step (step x c a 1) d c (scale f a b x)) a b (scale f a b x)

private theorem cancel {f : Space → ℝ} (hf : Test f) (a b c d : Space)
    (h₁ : f a ≠ f b) (h₂ : f c ≠ f d) :
    Function.LeftInverse (send f c d a b) (send f a b c d) := by
  intro x
  have hs : scale f c d (send f a b c d x) = scale f a b x := by
    simp only [scale, send, hf.affine]
    field_simp [sub_ne_zero.mpr h₁.symm, sub_ne_zero.mpr h₂.symm]
    ring
  unfold send at hs ⊢
  rw [hs]
  ext i
  simp only [step]
  ring

private theorem continuous_send {f : Space → ℝ} (hf : Test f) (a b c d : Space) :
    Continuous (send f a b c d) := by
  apply continuous_generateFrom_iff.mpr
  rintro _ ⟨g, hg, rfl⟩
  apply op (f := g ∘ send f a b c d)
  obtain ⟨m, hm⟩ := hf.bounded
  obtain ⟨n, hn⟩ := hg.bounded
  refine ⟨fun x y z t ↦ ?_, max m n, fun x y h ↦ ?_⟩
  · simp only [Function.comp_apply, send, hg.affine, scale, hf.affine]
    ring
  apply hn
  intro i hi
  simp only [send, step, scale, hm x y (fun i hi ↦ h i (by omega)), h i (by omega)]

/-- Affine homeomorphisms act transitively on ordered pairs of distinct sequences. -/
theorem two : StronglyTwoHomogeneousSpace Space := by
  constructor
  intro a b c d hab hcd
  obtain ⟨f, hf, h₁, h₂⟩ := sep hab hcd
  refine ⟨⟨⟨_, _, cancel hf a b c d h₁ h₂, cancel hf c d a b h₂ h₁⟩,
    continuous_send hf a b c d, continuous_send hf c d a b⟩, ?_, ?_⟩
  · change send f a b c d a = c
    ext i
    simp [send, step, scale]
  change send f a b c d b = d
  ext i
  simp [send, step, scale, sub_ne_zero.mpr h₁.symm]
  ring

/-- The first coordinate axis. -/
def line (t : ℝ) : Space := ⟨fun i ↦ if i = 0 then t else 0⟩

/-- An infinite sequence with discrete range. -/
def seq (n : ℕ) : Space :=
  ⟨fun i ↦ if i = n + 1 then 1 else (line n).coord i⟩

instance : Nontrivial Space :=
  ⟨line 0, line 1, fun he ↦ by
    have := congrArg (fun x ↦ x.coord 0) he
    simp [line] at this⟩

private theorem on_line {f : Space → ℝ} (hf : Test f) (t : ℝ) :
    f (line t) = f (line 0) + t * (f (line 1) - f (line 0)) := by
  rw [← hf.affine]
  congr 1
  ext i
  by_cases h : i = 0 <;> simp [step, line, h]

/-- Every point of the axis is a limit of the same sequence. -/
theorem tendsto_seq (t : ℝ) : Tendsto seq atTop (𝓝 (line t)) := by
  apply tendsto_nhds_generateFrom_iff.mpr
  rintro _ ⟨f, hf, rfl⟩ (ht : f (line t) ≠ 0)
  have he : ∀ᶠ n : ℕ in atTop, f (line n) ≠ 0 := by
    by_cases hz : f (line 1) = f (line 0)
    · refine Eventually.of_forall fun n ↦ ?_
      rw [on_line hf t, hz] at ht
      rw [on_line hf, hz]
      simpa using ht
    by_cases h : ∃ k : ℕ, f (line k) = 0
    · obtain ⟨k, hk⟩ := h
      refine eventually_atTop.mpr ⟨k + 1, fun n hn he ↦ ?_⟩
      rw [on_line hf] at hk he
      have hnk : (n : ℝ) = k :=
        mul_right_cancel₀ (sub_ne_zero.mpr hz) (add_left_cancel (he.trans hk.symm))
      exact Nat.ne_of_gt hn (Nat.cast_injective hnk)
    exact Eventually.of_forall fun n hn ↦ h ⟨n, hn⟩
  obtain ⟨N, hN⟩ := hf.bounded
  filter_upwards [he, eventually_ge_atTop N] with n hn hn'
  change f (seq n) ≠ 0
  rw [hN (seq n) (line n) (fun i hi ↦ by simp [seq, show i ≠ n + 1 by omega])]
  exact hn

private theorem coord_mem (n m : ℕ) : (seq m).coord (n + 1) ≠ 0 ↔ n = m := by
  simp [seq, line]

private theorem seq_inj : Function.Injective seq := by
  intro n m h
  apply (coord_mem n m).mp
  rw [← h]
  exact (coord_mem n n).mpr rfl

/-- The range of the sequence is discrete despite having many limits. -/
theorem discrete : IsDiscrete (range seq) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  refine ⟨_, op (coord (n + 1)), ?_⟩
  ext x
  constructor
  · rintro ⟨h, ⟨m, rfl⟩⟩
    exact congrArg seq ((coord_mem n m).mp h).symm
  rintro (rfl : x = seq n)
  exact ⟨(coord_mem n n).mpr rfl, mem_range_self n⟩

open CoherentTotallyDisconnected in
/-- Adding either of two limits to the sequence gives compact saturated sets with
noncompact intersection. -/
theorem not_coherent : ¬ CoherentSpace Space := by
  intro h
  have hc := h.isCompact_inter _ _ (tendsto_seq 0).isCompact_insert_range
    (isSaturated_of_t1 _) (tendsto_seq 1).isCompact_insert_range (isSaturated_of_t1 _)
  have hn : line 0 ≠ line 1 := by
    intro he
    have := congrArg (fun x ↦ x.coord 0) he
    simp [line] at this
  have he : insert (line 0) (range seq) ∩ insert (line 1) (range seq) = range seq := by
    ext y
    constructor
    · rintro ⟨rfl | h, hy | h'⟩
      · exact (hn hy).elim
      · exact h'
      · exact h
      · exact h
    exact fun hy ↦ ⟨Or.inr hy, Or.inr hy⟩
  rw [he] at hc
  exact infinite_range_of_injective seq_inj (hc.finite discrete)

end TopologyByExample.AffineHyperplanes

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.ArcProducts
section _Consolidated_002

/-!
# Embedded arcs in products with the plane

The plane separates the interior points of a path. For paths joining
two points over one point of the plane, holding the other coordinate
still at the ends separates the endpoints in the image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.EmbeddedArcs

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem embedded {f : unitInterval → X} (hc : Continuous f)
    (h : ∀ s t, s ≠ t → ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ f s ∈ U ∧ f t ∈ V ∧
      ∀ r, f r ∈ U → f r ∉ V) : IsEmbedding f := by
  have hi : Function.Injective f := by
    intro s t he
    by_contra hn
    obtain ⟨U, V, _, _, hs, ht, hd⟩ := h s t hn
    exact hd s hs (he ▸ ht)
  have : T2Space (range f) := by
    constructor
    rintro ⟨_, ⟨s, rfl⟩⟩ ⟨_, ⟨t, rfl⟩⟩ hn
    obtain ⟨U, V, hu, hv, hs, ht, hd⟩ := h s t (fun h ↦ hn (Subtype.ext (congrArg f h)))
    refine ⟨_, _, hu.preimage continuous_subtypeVal, hv.preimage continuous_subtypeVal,
      hs, ht, disjoint_left.mpr ?_⟩
    rintro ⟨_, ⟨r, rfl⟩⟩
    exact hd r
  exact IsEmbedding.subtypeVal.comp
    (hc.rangeFactorization.isClosedEmbedding
      (fun _ _ he ↦ hi (congrArg Subtype.val he))).isEmbedding

private def pause (t : unitInterval) : unitInterval :=
  ⟨max 0 (min 1 (3 * t.val - 1)), le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

private theorem pause_cont : Continuous pause := by
  unfold pause
  fun_prop

private theorem pause_zero {t : unitInterval} (h : t.val ≤ 1 / 3) : pause t = 0 := by
  apply Subtype.ext
  exact max_eq_left (le_trans (min_le_right _ _) (by linarith))

private theorem pause_one {t : unitInterval} (h : 2 / 3 ≤ t.val) : pause t = 1 := by
  apply Subtype.ext
  change max 0 (min 1 (3 * t.val - 1)) = 1
  rw [min_eq_left (by linarith), max_eq_right zero_le_one]

private def square (t : unitInterval) : ℝ := t.val * (1 - t.val)

private def curve (a b : ℝ × ℝ) (t : unitInterval) : ℝ × ℝ :=
  if a = b then (a.1 + square t, a.2 + t.val * square t)
  else (a.1 + t.val * (b.1 - a.1), a.2 + t.val * (b.2 - a.2))

private theorem curve_cont (a b : ℝ × ℝ) : Continuous (curve a b) := by
  unfold curve square
  by_cases h : a = b <;> simp only [h, ite_true, ite_false] <;> fun_prop

private theorem curve_eq {a b : ℝ × ℝ} {s t : unitInterval} (hs : s ≠ t)
    (he : curve a b s = curve a b t) :
    a = b ∧ ((s = 0 ∧ t = 1) ∨ (s = 1 ∧ t = 0)) := by
  have hn : s.val ≠ t.val := fun h ↦ hs (Subtype.ext h)
  by_cases h : a = b
  · simp only [curve, h, ite_true, Prod.mk.injEq, add_right_inj] at he
    have hh : square t = 0 := by
      apply (mul_eq_zero.mp (show (s.val - t.val) * square t = 0 by
        rw [sub_mul, ← he.2, he.1, sub_self])).resolve_left
      exact sub_ne_zero.mpr hn
    have ends (x : unitInterval) (h : square x = 0) : x = 0 ∨ x = 1 :=
      (mul_eq_zero.mp h).imp (fun h ↦ Subtype.ext h)
        (fun h ↦ Subtype.ext (sub_eq_zero.mp h).symm)
    exact ⟨h, by rcases ends s (he.1.trans hh) with h | h <;>
      rcases ends t hh with h' | h' <;> grind⟩
  simp only [curve, h, ite_false, Prod.mk.injEq, add_right_inj] at he
  have aux (x : ℝ) (hh : s.val * x = t.val * x) : x = 0 :=
    (mul_eq_zero.mp (show (s.val - t.val) * x = 0 by rw [sub_mul, hh, sub_self])).resolve_left
      (sub_ne_zero.mpr hn)
  exact (h (Prod.ext (sub_eq_zero.mp (aux _ he.1)).symm
    (sub_eq_zero.mp (aux _ he.2)).symm)).elim

private theorem curve_zero (a b : ℝ × ℝ) : curve a b 0 = a := by
  unfold curve
  split <;> simp [square]

private theorem curve_one (a b : ℝ × ℝ) : curve a b 1 = b := by
  unfold curve
  split <;> simp_all [square]

private theorem ends {x y : X} [T1Space X] (p : Path x y) (hn : x ≠ y) (a : ℝ × ℝ) :
    ∃ U V : Set (X × ℝ × ℝ), IsOpen U ∧ IsOpen V ∧ (x, a) ∈ U ∧ (y, a) ∈ V ∧
      ∀ t, (p (pause t), curve a a t) ∈ U → (p (pause t), curve a a t) ∉ V := by
  let W := Iio (a.1 + 2 / 9) ×ˢ (univ : Set ℝ)
  have ho : IsOpen W := isOpen_Iio.prod isOpen_univ
  have ha : a ∈ W := ⟨show a.1 < a.1 + 2 / 9 by linarith, mem_univ _⟩
  refine ⟨{y}ᶜ ×ˢ W, {x}ᶜ ×ˢ W, isClosed_singleton.isOpen_compl.prod ho,
    isClosed_singleton.isOpen_compl.prod ho, ⟨hn, ha⟩, ⟨hn.symm, ha⟩, ?_⟩
  intro t hu hv
  have hs : (curve a a t).1 < a.1 + 2 / 9 := hu.2.1
  simp only [curve, ite_true, square] at hs
  by_cases he : t.val ≤ 1 / 3
  · exact hv.1 (show p (pause t) = x from by rw [pause_zero he, p.source])
  have he' : 2 / 3 ≤ t.val := by
    by_contra! h
    nlinarith
  exact hu.1 (show p (pause t) = y from by rw [pause_one he', p.target])

/-- A plane coordinate suffices to turn paths in a T₁ space into embedded arcs
joining arbitrary distinct points of the product. -/
theorem plane [T1Space X] [PathConnectedSpace X] : ArcConnectedSpace (X × ℝ × ℝ) := by
  constructor
  rintro ⟨x, a⟩ ⟨y, b⟩ hn
  obtain ⟨p⟩ := (pathConnectedSpace_iff X).mp inferInstance |>.2 x y
  let f : unitInterval → X × ℝ × ℝ := fun t ↦ (p (pause t), curve a b t)
  have hc : Continuous f := (p.continuous.comp pause_cont).prodMk (curve_cont a b)
  have h₀ : f 0 = (x, a) := by
    simp [f, curve_zero, pause_zero (t := 0) (by norm_num)]
  have h₁ : f 1 = (y, b) := by
    simp [f, curve_one, pause_one (t := 1) (by norm_num)]
  refine ⟨⟨⟨f, hc⟩, h₀, h₁⟩, embedded (f := f) hc ?_⟩
  intro s t hs
  by_cases he : curve a b s = curve a b t
  · obtain ⟨rfl, ht⟩ := curve_eq hs he
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := ends p (fun h ↦ hn (by rw [h])) a
    rcases ht with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact ⟨U, V, hu, hv, by rwa [h₀], by rwa [h₁], hd⟩
    exact ⟨V, U, hv, hu, by rwa [h₁], by rwa [h₀], fun t h h' ↦ hd t h' h⟩
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation he
  exact ⟨_, _, hu.preimage continuous_snd, hv.preimage continuous_snd, hx, hy,
    fun _ h h' ↦ disjoint_left.mp hd h h'⟩

/-- The local version uses a product of a path-connected open set and an open rectangle. -/
theorem local_plane [T1Space X] [LocallyPathConnectedSpace X] :
    LocallyArcConnectedSpace (X × ℝ × ℝ) := by
  constructor
  rintro ⟨x, a, b⟩ U hu hx
  obtain ⟨V, W, hv, hw, hxv, hab, hsub⟩ := isOpen_prod_iff.mp hu x (a, b) hx
  obtain ⟨S, ⟨hs, hxs, hp⟩, hsv⟩ :=
    (isOpen_isPathConnected_basis x).mem_iff.mp (hv.mem_nhds hxv)
  obtain ⟨A, B, hA, hB, ha, hb, hAB⟩ := isOpen_prod_iff.mp hw a b hab
  obtain ⟨l, u, ha', hlo⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hA.mem_nhds ha)
  obtain ⟨m, v, hb', hmo⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hB.mem_nhds hb)
  refine ⟨S ×ˢ (Ioo l u ×ˢ Ioo m v), hs.prod (isOpen_Ioo.prod isOpen_Ioo),
    ⟨hxs, ha', hb'⟩, ?_, ?_⟩
  · exact fun _ h ↦ hsub ⟨hsv h.1, hAB ⟨hlo h.2.1, hmo h.2.2⟩⟩
  let e := (Homeomorph.Set.prod (Ioo l u) (Ioo m v)).trans
    ((SeparatedRealSubsets.intervalReal l u (ha'.1.trans ha'.2)).prodCongr
      (SeparatedRealSubsets.intervalReal m v (hb'.1.trans hb'.2)))
  have : PathConnectedSpace S := isPathConnected_iff_pathConnectedSpace.mp hp
  exact (connected_iff ((Homeomorph.Set.prod S _).trans
    ((Homeomorph.refl S).prodCongr e))).mpr plane

open CoherentTotallyDisconnected in
/-- Coherence in the presence of a nontrivial Hausdorff sequence in the second factor
forces uniqueness of sequential limits in the first T₁ factor. -/
theorem coherent_us [T1Space X] [T2Space Y] [h : HasNontrivialConvergentSequence Y]
    [hc : CoherentSpace (X × Y)] : UniqueSequentialLimitsSpace X := by
  constructor
  intro u a b ha hb
  by_contra hn
  obtain ⟨f, z, hi, ht⟩ := h.out
  obtain ⟨g, hg, hmiss⟩ : ∃ g : ℕ → Y, Tendsto g atTop (𝓝 z) ∧ ∀ n, g n ≠ z := by
    by_cases he : z ∈ range f
    · obtain ⟨k, rfl⟩ := he
      exact ⟨_, ht.comp (tendsto_add_atTop_nat (k + 1)), fun n ↦
        hi.ne (show n + (k + 1) ≠ k by omega)⟩
    exact ⟨f, ht, fun n heq ↦ he ⟨n, heq⟩⟩
  let S := range (fun n ↦ (u n, g n))
  have hK := hc.isCompact_inter _ _ (ha.prodMk_nhds hg).isCompact_insert_range
    (isSaturated_of_t1 _) (hb.prodMk_nhds hg).isCompact_insert_range (isSaturated_of_t1 _)
  have he : insert (a, z) S ∩ insert (b, z) S = S := by
    ext y
    constructor
    · rintro ⟨rfl | h, hy | h'⟩
      · exact (hn (congrArg Prod.fst hy)).elim
      · exact h'
      · exact h
      · exact h
    exact fun hy ↦ ⟨Or.inr hy, Or.inr hy⟩
  rw [he] at hK
  have hz : z ∈ Prod.snd '' S :=
    (hK.image continuous_snd).isClosed.mem_of_tendsto hg
      (Eventually.of_forall fun n ↦ ⟨_, mem_range_self n, rfl⟩)
  obtain ⟨_, ⟨n, rfl⟩, he⟩ := hz
  exact hmiss n he

/-- The same product criterion with the factors interchanged. -/
theorem coherent_us_right [T2Space X] [HasNontrivialConvergentSequence X] [T1Space Y]
    [hc : CoherentSpace (X × Y)] : UniqueSequentialLimitsSpace Y := by
  have : CoherentSpace (Y × X) := (Homeomorph.coherentSpace_iff
    (_root_.Homeomorph.prodComm X Y)).mp hc
  exact coherent_us (Y := X)

/-- The plane over the cofinite reals is connected by embedded arcs. -/
theorem cofinite_plane : ArcConnectedSpace (_root_.CofiniteTopology ℝ × ℝ × ℝ) := by
  have : PathConnectedSpace (_root_.CofiniteTopology ℝ) :=
    (pathConnectedSpace_iff _).mpr ⟨inferInstance, CofiniteReal.joined⟩
  exact plane

/-- The plane over the cofinite reals is locally connected by embedded arcs. -/
theorem cofinite_local_plane : LocallyArcConnectedSpace (_root_.CofiniteTopology ℝ × ℝ × ℝ) := by
  have := CofiniteReal.locallyPathConnectedSpace
  exact local_plane

end TopologyByExample.EmbeddedArcs

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CoarseSeparation
section _Consolidated_003

/-!
# Hyperconnectedness and compactness for three coarse topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces

namespace RationalAffinePlaneCoLineSpace

attribute [local instance] planeTopology

private theorem infinite_line {x y : Plane} (h : x ≠ y) : (spanLine x y).Infinite := by
  apply (Set.infinite_range_of_injective (AffineMap.lineMap_injective ℚ h)).mono
  rintro _ ⟨t, rfl⟩
  exact AffineMap.lineMap_mem_affineSpan_pair t x y

private theorem plane_preirreducible : PreirreducibleSpace Plane := by
  refine (preirreducibleSpace_iff_open_dense _).2 fun U hU ⟨x, hx⟩ ↦
    dense_iff_inter_open.2 fun V hV ⟨y, hy⟩ ↦ ?_
  by_cases h : x = y
  · exact ⟨y, hy, h ▸ hx⟩
  have hl : IsLine (spanLine x y) := ⟨x, y, rfl⟩
  have h₁ := finite_line_sdiff hl hU (left_mem_affineSpan_pair ℚ x y) hx
  have h₂ := finite_line_sdiff hl hV (right_mem_affineSpan_pair ℚ x y) hy
  by_contra hn
  apply infinite_line h
  exact (h₁.union h₂).subset fun z hz ↦ by
    by_cases hu : z ∈ U
    · exact Or.inr ⟨hz, fun hv ↦ hn ⟨z, hv, hu⟩⟩
    · exact Or.inl ⟨hz, hu⟩

theorem preirreducibleSpace : PreirreducibleSpace Space := by
  let := plane_preirreducible
  exact equivPlane.symm.surjective.preirreducibleSpace equivPlane.symm.continuous

private theorem compact_of_compact_remainder {K : Set Plane}
    (h : ∀ x ∈ K, ∀ U : Set Plane, IsOpen U → x ∈ U → IsCompact (K \ U)) : IsCompact K := by
  classical
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_iff_finite_subcover.2 fun U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hx)
  obtain ⟨t, ht⟩ := (h x hx _ (hU i) hi).elim_finite_subcover U hU (sdiff_subset.trans hcov)
  refine ⟨insert i t, fun z hz ↦ ?_⟩
  by_cases hu : z ∈ U i
  · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self _ _, hu⟩
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.1 (ht ⟨hz, hu⟩)
  exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hj'⟩

private theorem compact_subset (K : Set Plane) : IsCompact K := by
  refine compact_of_compact_remainder fun x _ U hU hx ↦ ?_
  obtain ⟨F, hF, hl, hc⟩ := finite_lines_at hU hx
  have he : K \ U = ⋃ L ∈ F, (K \ U) ∩ L := by
    refine Subset.antisymm (fun z hz ↦ ?_) (iUnion₂_subset fun _ _ ↦ inter_subset_left)
    obtain ⟨L, hL, hzL⟩ := mem_sUnion.1 (hc hz.2)
    exact mem_iUnion₂.2 ⟨L, hL, hz, hzL⟩
  rw [he]
  refine hF.isCompact_biUnion fun L hL ↦ compact_of_compact_remainder fun p hp V hV hpV ↦ ?_
  apply Set.Finite.isCompact
  exact (finite_line_sdiff (hl L hL).1 hV hp.2 hpV).subset fun _ hz ↦ ⟨hz.1.2, hz.2⟩

theorem noetherianSpace : NoetherianSpace Space := by
  refine noetherianSpace_iff_isCompact.2 fun K ↦ ?_
  simpa using (compact_subset (equivPlane '' K)).image equivPlane.symm.continuous

theorem countable : Countable Space := equivPlane.injective.countable

theorem not_finite : ¬ Finite Space :=
  (Infinite.of_injective _ equivPlane.symm.injective).not_finite

theorem secondCountableTopology : SecondCountableTopology Space := by
  have h : subbasis.Countable := by
    apply (Set.countable_range fun p : Plane × Plane ↦ (spanLine p.1 p.2)ᶜ).mono
    intro U hU
    obtain ⟨a, b, h⟩ := hU
    exact ⟨(a, b), by simpa using congrArg compl h.symm⟩
  have : SecondCountableTopology Plane := ⟨subbasis, h, rfl⟩
  exact equivPlane.isEmbedding.secondCountableTopology

end RationalAffinePlaneCoLineSpace

namespace NovakCofiniteExtension

theorem not_compactSpace : ¬ CompactSpace Space :=
  fun _ ↦ not_countablyMetacompactSpace_square inferInstance

private theorem uncountableA : Uncountable A := _root_.CofiniteTopology.of.injective.uncountable

theorem not_countable : ¬ Countable Space := by
  have := uncountableA
  exact (Sum.inr_injective (α := NovakSpace.Carrier) (β := A)).uncountable.not_countable

theorem preirreducibleSpace : PreirreducibleSpace Space := by
  have := uncountableA
  refine (preirreducibleSpace_iff_open_dense _).2 fun U hU hu ↦
    dense_iff_inter_open.2 fun V hV hv ↦ ?_
  obtain ⟨a, ha⟩ := ((hU.2 hu).union (hV.2 hv)).exists_notMem
  exact ⟨extra a, by_contra fun h ↦ ha (.inr h), by_contra fun h ↦ ha (.inl h)⟩

theorem baireSpace_square : BaireSpace (Space × Space) := by
  have := uncountableA
  let d : A → Space × Space := fun a ↦ (extra a, extra a)
  refine ⟨fun U hU hd ↦ dense_iff_inter_open.2 fun V hV hv ↦ ?_⟩
  have : Nonempty (Space × Space) := hv.to_subtype.map Subtype.val
  have hc : (⋃ n, (d ⁻¹' U n)ᶜ).Countable :=
    countable_iUnion fun n ↦ (finite_compl_diagonal (hU n) (hd n).nonempty).countable
  by_contra hn
  apply not_countable_univ (α := A)
  apply ((finite_compl_diagonal hV hv).countable.union hc).mono
  intro a _
  by_cases h : d a ∈ V
  · right
    by_contra h'
    exact hn ⟨d a, h, mem_iInter.2 fun n ↦ by_contra fun he ↦ h' (mem_iUnion.2 ⟨n, he⟩)⟩
  · exact Or.inl h

end NovakCofiniteExtension
end TopologyByExample.Spaces

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4927

private theorem bddBelow_compl {U : Set Space} (h : IsOpen U) (hu : U.Nonempty) :
    BddBelow (Uᶜ : Set ℤ) := by
  rcases isClosed_iff.1 h.isClosed_compl with he | ⟨⟨F, A, B, hs⟩, _⟩
  · obtain ⟨x, hx⟩ := hu
    exact False.elim ((show x ∈ Uᶜ from he.symm ▸ mem_univ x) hx)
  change (Uᶜ : Set ℤ) ⊆ cover F A B at hs
  apply BddBelow.mono hs
  exact (F.finite_toSet.bddBelow.union ((A.finite_toSet.bddBelow_biUnion (S := a)).2 fun k _ ↦
    ⟨k, fun _ hx ↦ sub_nonneg.1 (pos_of_mem_D (P_subset_D (mem_a.1 hx))).le⟩)).union
      ((B.finite_toSet.bddBelow_biUnion (S := g)).2 fun k _ ↦
        ⟨k, fun _ hx ↦ sub_nonneg.1 (pos_of_mem_D (Q_subset_D (mem_g.1 hx))).le⟩)

theorem preirreducibleSpace : PreirreducibleSpace Space := by
  refine (preirreducibleSpace_iff_open_dense _).2 fun U hU hu ↦
    dense_iff_inter_open.2 fun V hV hv ↦ ?_
  obtain ⟨k, hk⟩ := (bddBelow_compl hU hu).union (bddBelow_compl hV hv)
  obtain ⟨n, hn⟩ := exists_lt k
  exact ⟨pt n, by_contra fun h ↦ hn.not_ge (hk (.inr h)), by_contra fun h ↦ hn.not_ge (hk (.inl h))⟩

theorem countable : Countable Space := inferInstanceAs (Countable ℤ)

theorem not_finite : ¬ Finite Space := (inferInstance : Infinite ℤ).not_finite

end TopologyByExample.OpenProblems.Solutions.TbeOp4927

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.CountableDeletion
section _Consolidated_004

/-!
# The countable-deletion refinement of a topology

Refine a topology by allowing the deletion of countable sets from open sets: the open sets of the
refinement are the sets that contain, around each of their points, an open set minus a countable
set. Countable sets become closed, so in the refinement every compact set is finite. If every
nonempty open set of the original space is uncountable, the refinement of a connected space is
connected: a clopen partition of the refinement spreads to two disjoint open sets of the original
space covering it. Being finer, the refinement keeps total disconnectedness of subspaces and
continuous real functions.

The declarations are in the namespace `TopologyByExample.CountableDeletion`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- A type synonym carrying the countable-deletion refinement of the topology of `X`. -/
def CountableDeletion (X : Type) : Type := X

namespace CountableDeletion

variable {X : Type} [TopologicalSpace X]

/-- The identity map from the original space. -/
def mk (x : X) : CountableDeletion X := x

/-- The identity map to the original space. -/
def out (y : CountableDeletion X) : X := y

/-- Open sets of the refinement: around each point, an open set minus a countable set. -/
def IsOpenSet (U : Set (CountableDeletion X)) : Prop :=
  ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ out x ∈ V ∧ ∃ C : Set X, C.Countable ∧ ∀ y, out y ∈ V →
    out y ∉ C → y ∈ U

/-- The countable-deletion refinement. -/
instance : TopologicalSpace (CountableDeletion X) where
  IsOpen := IsOpenSet
  isOpen_univ := fun x _ ↦ ⟨univ, isOpen_univ, mem_univ _, ∅, countable_empty,
    fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter s t hs ht := by
    rintro x ⟨hxs, hxt⟩
    obtain ⟨V, hV, hxV, C, hC, hVs⟩ := hs x hxs
    obtain ⟨W, hW, hxW, D, hD, hWt⟩ := ht x hxt
    exact ⟨V ∩ W, hV.inter hW, ⟨hxV, hxW⟩, C ∪ D, hC.union hD, fun y hy hyC ↦
      ⟨hVs y hy.1 fun h ↦ hyC (Or.inl h), hWt y hy.2 fun h ↦ hyC (Or.inr h)⟩⟩
  isOpen_sUnion S hS := by
    rintro x ⟨s, hsS, hxs⟩
    obtain ⟨V, hV, hxV, C, hC, hVs⟩ := hS s hsS x hxs
    exact ⟨V, hV, hxV, C, hC, fun y hy hyC ↦ ⟨s, hsS, hVs y hy hyC⟩⟩

/-- The refinement is finer than the original topology. -/
theorem continuousOut : Continuous (out : CountableDeletion X → X) :=
  continuous_def.2 fun U hU _ hx ↦ ⟨U, hU, hx, ∅, countable_empty, fun _ hy _ ↦ hy⟩

/-- Countable sets are closed in the refinement. -/
theorem isClosedOfCountable {C : Set (CountableDeletion X)} (hC : C.Countable) : IsClosed C := by
  refine ⟨fun _ hx ↦ ⟨univ, isOpen_univ, mem_univ _, out '' C, hC.image _, fun y _ hy ↦ ?_⟩⟩
  exact fun hyC ↦ hy ⟨y, hyC, rfl⟩

/-- The refinement is `T₁`. -/
instance : T1Space (CountableDeletion X) :=
  ⟨fun _ ↦ isClosedOfCountable (countable_singleton _)⟩

/-- Openness in the refinement. -/
theorem isOpenIff {U : Set (CountableDeletion X)} : IsOpen U ↔ IsOpenSet U := Iff.rfl

/-- Every compact set of the refinement is finite. -/
theorem anticompactSpace : AnticompactSpace (CountableDeletion X) := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  set S : Set (CountableDeletion X) :=
    range fun n : ℕ ↦ (Set.Infinite.natEmbedding K hinf n : CountableDeletion X)
  have hSK : S ⊆ K := by rintro _ ⟨n, rfl⟩; exact Subtype.prop _
  have hSc : S.Countable := countable_range _
  have hSinf : S.Infinite := infinite_range_of_injective
    (Subtype.val_injective.comp (Set.Infinite.natEmbedding K hinf).injective)
  have hScpt : IsCompact S := hK.of_isClosed_subset (isClosedOfCountable hSc) hSK
  obtain ⟨t, ht⟩ := hScpt.elim_finite_subcover (fun s : S ↦ (S \ {(s : CountableDeletion X)})ᶜ)
    (fun s ↦ (isClosedOfCountable (hSc.mono sdiff_subset)).isOpen_compl)
    (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, fun h ↦ h.2 rfl⟩)
  refine hSinf ((t.finite_toSet.image Subtype.val).subset fun x hx ↦ ?_)
  obtain ⟨s, hst, hxs⟩ := mem_iUnion₂.1 (ht hx)
  have : x = s := by
    by_contra hne
    exact hxs ⟨hx, hne⟩
  exact ⟨s, hst, this.symm⟩

/-- If every nonempty open set of a connected space is uncountable, its countable-deletion
refinement is connected. -/
theorem preconnectedSpace [PreconnectedSpace X]
    (hunc : ∀ U : Set X, IsOpen U → U.Nonempty → ¬ U.Countable) :
    PreconnectedSpace (CountableDeletion X) := by
  refine preconnectedSpace_iff_clopen.2 fun A hA ↦ ?_
  let spread (B : Set (CountableDeletion X)) : Set X :=
    ⋃₀ {V | IsOpen V ∧ ∃ C : Set X, C.Countable ∧ ∀ y, out y ∈ V → out y ∉ C → y ∈ B}
  have hspOpen : ∀ B, IsOpen (spread B) := fun B ↦ isOpen_sUnion fun V hV ↦ hV.1
  have hspSub : ∀ B : Set (CountableDeletion X), IsOpen B → ∀ x ∈ B, out x ∈ spread B := by
    intro B hB x hx
    obtain ⟨V, hV, hxV, C, hC, hVB⟩ := isOpenIff.1 hB x hx
    exact ⟨V, ⟨hV, C, hC, hVB⟩, hxV⟩
  have hdisj : Disjoint (spread A) (spread Aᶜ) := by
    rw [Set.disjoint_left]
    rintro z ⟨V, ⟨hV, C, hC, hVA⟩, hzV⟩ ⟨W, ⟨hW, D, hD, hWB⟩, hzW⟩
    have hnc := hunc (V ∩ W) (hV.inter hW) ⟨z, hzV, hzW⟩
    obtain ⟨y, hyVW, hyCD⟩ : ∃ y ∈ V ∩ W, y ∉ C ∪ D := by
      by_contra h
      push Not at h
      exact hnc ((hC.union hD).mono h)
    exact hWB (mk y) hyVW.2 (fun h ↦ hyCD (Or.inr h))
      (hVA (mk y) hyVW.1 fun h ↦ hyCD (Or.inl h))
  have hcompl : (spread A)ᶜ = spread Aᶜ := by
    ext z
    refine ⟨fun hz ↦ ?_, fun hz hzA ↦ Set.disjoint_left.1 hdisj hzA hz⟩
    by_cases hzA : mk z ∈ A
    · exact absurd (hspSub A hA.isOpen _ hzA) hz
    · exact hspSub Aᶜ hA.compl.isOpen _ hzA
  have hclopen : IsClopen (spread A) :=
    ⟨by rw [← isOpen_compl_iff, hcompl]; exact hspOpen _, hspOpen A⟩
  rcases isClopen_iff.1 hclopen with h | h
  · refine Or.inl (eq_empty_of_forall_notMem fun x hx ↦ ?_)
    have := hspSub A hA.isOpen x hx
    rw [h] at this
    exact this
  · refine Or.inr (eq_univ_of_forall fun x ↦ ?_)
    by_contra hx
    have := hspSub Aᶜ hA.compl.isOpen x hx
    rw [← hcompl, h] at this
    exact this (mem_univ _)

/-- Totally disconnected subsets of the original space stay totally disconnected. -/
theorem isTotallyDisconnectedOfOut {S : Set (CountableDeletion X)}
    (h : IsTotallyDisconnected (out '' S)) : IsTotallyDisconnected S := by
  intro t hts htc a ha b hb
  exact h (out '' t) (image_mono hts) (htc.image _ continuousOut.continuousOn)
    ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩

end CountableDeletion

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.HartModifiedProperties
section _Consolidated_005

/-!
# Properties of Hart's modified cocountable topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HartModifiedCocountable

/-- Compact subsets are countable. -/
theorem countable_of_isCompact {s : Set HartModifiedCocountable} (hs : IsCompact s) :
    s.Countable := by
  have hc := AnticompactSpace.finite_of_isCompact _ (hs.image continuous_collapse)
  exact (countable_preimage_collapse hc.countable).mono (subset_preimage_image _ _)

/-- Every path is constant. -/
instance : TotallyPathDisconnectedSpace HartModifiedCocountable := by
  refine ⟨fun x y h ↦ ?_⟩
  obtain ⟨γ⟩ := h
  have hc := countable_of_isCompact (isCompact_range γ.continuous)
  let : Countable (range γ) := hc.to_subtype
  let f : unitInterval → range γ := fun t ↦ ⟨γ t, mem_range_self t⟩
  have hf : Continuous f := γ.continuous.subtype_mk _
  have he : f 0 = f 1 := PreconnectedSpace.constant_of_countable inferInstance hf
  simpa [f] using congrArg Subtype.val he

/-- Countable complements give a partition into two nontrivial connected sets. -/
theorem not_biconnectedSpace : ¬ BiconnectedSpace HartModifiedCocountable :=
  not_biconnected_of_countable_complements fun _ hs hne ↦ (hs hne).1

/-- Hart's space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace HartModifiedCocountable := by
  intro h
  have := countablyCompactSpace_of_countablyMetacompact_of_nonmeagre not_isMeagre_univ
  have : CompactSpace HartModifiedCocountable := LindelofSpace.compactSpace
  exact not_sigmaCompactSpace inferInstance

/-- No point has a compact neighbourhood. -/
theorem not_mem_nhds_of_isCompact {s : Set HartModifiedCocountable} (hs : IsCompact s)
    (x : HartModifiedCocountable) : s ∉ 𝓝 x := by
  intro h
  obtain ⟨u, hus, huo, hxu⟩ := mem_nhds_iff.mp h
  have hc := (countable_of_isCompact hs).union ((huo ⟨x, hxu⟩).1)
  apply not_countable_univ (α := HartModifiedCocountable)
  apply hc.mono
  intro y _
  by_cases hy : y ∈ u
  · exact Or.inl (hus hy)
  · exact Or.inr hy

/-- Hart's space is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace HartModifiedCocountable := by
  intro h
  obtain ⟨s, hs, hx⟩ := exists_compact_mem_nhds (left 0)
  exact not_mem_nhds_of_isCompact hs (left 0) hx

/-- The open cocountable real subspace prevents first countability. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology HartModifiedCocountable := by
  intro h
  have : FirstCountableTopology (CocountableTopology ℝ) :=
    isOpenEmbedding_cocountableInclusion.isEmbedding.firstCountableTopology
  have : SequentiallyDiscreteSpace (CocountableTopology ℝ) :=
    AnticompactSpace.sequentiallyDiscreteSpace
  have hc := SequentiallyDiscreteSpace.isLocallyConstant
    (continuous_id : Continuous (id : CocountableTopology ℝ → CocountableTopology ℝ))
  have he := hc.apply_eq_of_preconnectedSpace (CocountableTopology.of 0) (CocountableTopology.of 1)
  exact zero_ne_one (CocountableTopology.of.injective he)

/-- Hart's space has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum HartModifiedCocountable := by
  change Cardinal.mk (ℝ ⊕ Option ℕ) = Cardinal.continuum
  rw [Cardinal.mk_sum, Cardinal.mk_real, Cardinal.mk_option, Cardinal.mk_nat,
    Cardinal.add_one_eq le_rfl]
  simp only [Cardinal.lift_id]
  rw [Cardinal.add_eq_left Cardinal.aleph0_le_continuum
      Cardinal.aleph0_le_continuum]

end TopologyByExample.HartModifiedCocountable

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.LambdaPaths
section _Consolidated_006

/-!
# Paths cannot leave the real subspace of Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- The real subspace of Λ is sequentially closed. -/
theorem isSeqClosed_range_real : IsSeqClosed (range real) := by
  rw [← preimage_range_real_unit]
  exact isSeqClosed_real_stoneCech.preimage isEmbedding_inclusion.continuous.seqContinuous

/-- A map from a connected sequential space that meets the real subspace stays in it. -/
theorem map_mem_real_of_connected_sequential {X : Type*} [TopologicalSpace X]
    [PreconnectedSpace X] [SequentialSpace X] {f : X → GillmanJerisonLambda}
    (hf : Continuous f) {x : X} (hx : f x ∈ range real) (y : X) : f y ∈ range real := by
  have hc : IsClopen (f ⁻¹' range real) :=
    ⟨(isSeqClosed_range_real.preimage hf.seqContinuous).isClosed,
      isOpen_range_real.preimage hf⟩
  have he := hc.eq_univ ⟨x, hx⟩
  change y ∈ f ⁻¹' range real
  rw [he]
  trivial

/-- Any point joined by a path to a real point is itself real. -/
theorem joined_real_mem {x : ℝ} {p : GillmanJerisonLambda} (h : Joined (real x) p) :
    p ∈ range real := by
  obtain ⟨γ⟩ := h
  have hzero : γ 0 ∈ range real := by simp
  have hone := map_mem_real_of_connected_sequential γ.continuous hzero 1
  simpa using hone

/-- The retained nonreal points prevent path connectedness of Λ. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace GillmanJerisonLambda := by
  intro h
  have hs : Function.Surjective real := fun p ↦
    joined_real_mem (h.joined (real 0) p)
  apply not_cardinalityContinuum
  exact (Cardinal.mk_congr (Equiv.ofBijective real ⟨isEmbedding_real.injective, hs⟩)).symm.trans
    Cardinal.mk_real

/-- Λ is not arc connected. -/
theorem not_injectivelyPathConnectedSpace : ¬InjectivelyPathConnectedSpace GillmanJerisonLambda
    := by
  intro h
  let := h
  exact not_pathPreconnectedSpace inferInstance

/-- Λ is not locally path connected. -/
theorem not_locallyPathConnectedSpace : ¬LocallyPathConnectedSpace GillmanJerisonLambda := by
  intro h
  let := h
  exact not_pathPreconnectedSpace pathPreconnectedSpace_of_locallyPathConnectedSpace

/-- Λ is not locally arc connected. -/
theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace
    GillmanJerisonLambda := by
  intro h
  let := h
  exact not_locallyPathConnectedSpace inferInstance

end TopologyByExample.GillmanJerisonLambda

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.PolynomialShears
section _Consolidated_007

/-!
# Local homogeneity by polynomial shears

On eventually zero sequences, take polynomially open sets admitting
polynomial witnesses in arbitrarily high coordinates. Those coordinates
allow a homeomorphism to move one point of the open set to another
while fixing the complement pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.PolynomialShears

/-- Eventually zero real sequences. -/
@[ext] structure Space where
  /-- Coordinate values. -/
  coord : ℕ → ℝ
  /-- Finite support. -/
  bound : ∃ N : ℕ, ∀ i ≥ N, coord i = 0

/-- Polynomial functions in finitely many coordinates. -/
inductive Poly : (Space → ℝ) → Prop
  /-- Real constant. -/
  | const (r : ℝ) : Poly (fun _ ↦ r)
  /-- Coordinate projection. -/
  | coord (i : ℕ) : Poly (fun x ↦ x.coord i)
  /-- Sum. -/
  | add {f g} : Poly f → Poly g → Poly (fun x ↦ f x + g x)
  /-- Product. -/
  | mul {f g} : Poly f → Poly g → Poly (fun x ↦ f x * g x)

private theorem Poly.bound {f : Space → ℝ} (hf : Poly f) :
    ∃ N : ℕ, ∀ x y, (∀ i < N, x.coord i = y.coord i) → f x = f y := by
  induction hf with
  | const _ => exact ⟨0, fun _ _ _ ↦ rfl⟩
  | coord i => exact ⟨i + 1, fun _ _ h ↦ h i (by omega)⟩
  | add _ _ ih ig | mul _ _ ih ig =>
    obtain ⟨m, hm⟩ := ih
    obtain ⟨n, hn⟩ := ig
    refine ⟨max m n, fun x y h ↦ ?_⟩
    dsimp only
    rw [hm x y (fun i hi ↦ h i (by omega)), hn x y (fun i hi ↦ h i (by omega))]

private theorem Poly.comp {f : Space → ℝ} (hf : Poly f) {h : Space → Space}
    (hc : ∀ i, Poly fun x ↦ (h x).coord i) : Poly (fun x ↦ f (h x)) := by
  induction hf with
  | const r => exact .const r
  | coord i => exact hc i
  | add _ _ a b => exact a.add b
  | mul _ _ a b => exact a.mul b

/-- A polynomial supported in the given set. -/
def Supported (U : Set Space) (f : Space → ℝ) :=
  Poly f ∧ ∀ x, x ∉ U → f x = 0

/-- A high-coordinate polynomial supported in U and taking value one on a
finite block of ones. -/
def High (U : Set Space) (N : ℕ) : Prop :=
  ∃ f : Space → ℝ, Supported U f ∧
    (∀ x y, (∀ i ≥ N, x.coord i = y.coord i) → f x = f y) ∧
    ∃ M : ℕ, ∀ x, (∀ i ≥ N, i < M → x.coord i = 1) → f x = 1

private theorem Supported.mul {U V : Set Space} {f g : Space → ℝ}
    (hf : Supported U f) (hg : Supported V g) : Supported (U ∩ V) (fun x ↦ f x * g x) := by
  refine ⟨hf.1.mul hg.1, fun x hx ↦ ?_⟩
  dsimp only
  by_cases hu : x ∈ U
  · rw [hg.2 x (fun hv ↦ hx ⟨hu, hv⟩), mul_zero]
  rw [hf.2 _ hu, zero_mul]

private theorem Supported.mono {U V : Set Space} {f : Space → ℝ}
    (hf : Supported U f) (h : U ⊆ V) : Supported V f :=
  ⟨hf.1, fun x hx ↦ hf.2 x (fun hh ↦ hx (h hh))⟩

instance : TopologicalSpace Space where
  IsOpen U := (∀ x ∈ U, ∃ f, Supported U f ∧ f x = 1) ∧ (U.Nonempty → ∀ N, High U N)
  isOpen_univ := by
    have h : Supported univ (fun _ ↦ 1) := ⟨.const 1, fun _ hx ↦ (hx trivial).elim⟩
    exact ⟨fun _ _ ↦ ⟨_, h, rfl⟩, fun _ _ ↦ ⟨_, h, fun _ _ _ ↦ rfl, 0, fun _ _ ↦ rfl⟩⟩
  isOpen_inter U V hu hv := by
    constructor
    · intro x hx
      obtain ⟨f, hf, he⟩ := hu.1 x hx.1
      obtain ⟨g, hg, hg'⟩ := hv.1 x hx.2
      exact ⟨_, hf.mul hg, by simp [he, hg']⟩
    intro h N
    obtain ⟨f, hf, he, m, hm⟩ := hu.2 (h.mono inter_subset_left) N
    obtain ⟨g, hg, hg', n, hn⟩ := hv.2 (h.mono inter_subset_right) N
    refine ⟨_, hf.mul hg, fun x y h ↦ by rw [he x y h, hg' x y h], max m n, fun x h ↦ ?_⟩
    rw [hm x (fun i hi hi' ↦ h i hi (by omega)), hn x (fun i hi hi' ↦ h i hi (by omega)),
      one_mul]
  isOpen_sUnion S hs := by
    constructor
    · rintro x ⟨U, hu, hx⟩
      obtain ⟨f, hf, he⟩ := (hs U hu).1 x hx
      exact ⟨f, hf.mono (subset_sUnion_of_mem hu), he⟩
    rintro ⟨x, U, hu, hx⟩ N
    obtain ⟨f, hf, he⟩ := (hs U hu).2 ⟨x, hx⟩ N
    exact ⟨f, hf.mono (subset_sUnion_of_mem hu), he⟩

instance : T1Space Space := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ⟨fun y hy ↦ ?_, fun _ N ↦ ?_⟩⟩
  · obtain ⟨i, hi⟩ := Function.ne_iff.mp (show y.coord ≠ x.coord from fun h ↦ hy (Space.ext h))
    let f (z : Space) := (z.coord i + -x.coord i) * (y.coord i - x.coord i)⁻¹
    have hf : Poly f := ((Poly.coord i).add (.const _)).mul (.const _)
    refine ⟨f, ⟨hf, fun z hz ↦ ?_⟩, ?_⟩
    · have he : z = x := not_not.mp hz
      simp [f, he]
    simpa [f, sub_eq_add_neg] using mul_inv_cancel₀ (sub_ne_zero.mpr hi)
  obtain ⟨n, hn⟩ := x.bound
  let i := max n N
  refine ⟨_, ⟨Poly.coord i, fun z hz ↦ ?_⟩, fun _ _ h ↦ h i (le_max_right _ _),
    i + 1, fun _ h ↦ h i (le_max_right _ _) (Nat.lt_succ_self _)⟩
  have he : z = x := not_not.mp hz
  exact he.symm ▸ hn i (le_max_left _ _)

private def shift (x v : Space) (t : ℝ) : Space where
  coord i := x.coord i + t * v.coord i
  bound := by
    obtain ⟨m, hm⟩ := x.bound
    obtain ⟨n, hn⟩ := v.bound
    refine ⟨max m n, fun i hi ↦ ?_⟩
    simp [hm i (by omega), hn i (by omega)]

private theorem continuous_shift {f : Space → ℝ} (hf : Poly f) (v : Space) (t : ℝ) :
    Continuous (fun x ↦ shift x v (t * f x)) := by
  let h := fun x ↦ shift x v (t * f x)
  have hp (i : ℕ) : Poly fun x ↦ (h x).coord i :=
    (Poly.coord i).add (((Poly.const t).mul hf).mul (.const _))
  apply continuous_def.mpr
  intro U hu
  constructor
  · intro x hx
    obtain ⟨g, hg, he⟩ := hu.1 (h x) hx
    exact ⟨_, ⟨hg.1.comp hp, fun y hy ↦ hg.2 (h y) hy⟩, he⟩
  rintro ⟨x, hx⟩ N
  obtain ⟨n, hn⟩ := v.bound
  obtain ⟨g, hg, he, M, hM⟩ := hu.2 ⟨h x, hx⟩ (max n N)
  have he' (y : Space) : g y = g (h y) := he y (h y) (fun i hi ↦ by
    simp [h, shift, hn i (by omega)])
  refine ⟨g, ⟨hg.1, fun y hy ↦ (he' y).trans (hg.2 (h y) hy)⟩,
    fun y z heq ↦ he y z (fun i hi ↦ heq i (by omega)), M, fun y hy ↦ ?_⟩
  exact hM y (fun i hi ↦ hy i (by omega))

private def shear {f : Space → ℝ} (hf : Poly f) (v : Space)
    (hinv : ∀ x t, f (shift x v t) = f x) : Space ≃ₜ Space where
  toFun x := shift x v (1 * f x)
  invFun x := shift x v (-1 * f x)
  left_inv x := by
    dsimp only
    rw [hinv]
    ext i
    simp only [shift]
    ring
  right_inv x := by
    dsimp only
    rw [hinv]
    ext i
    simp only [shift]
    ring
  continuous_toFun := continuous_shift hf v 1
  continuous_invFun := continuous_shift hf v (-1)


/-- The subgroup supported in any nonempty open set is transitive there. -/
theorem move {U : Set Space} (hu : IsOpen U) {a b : Space} (ha : a ∈ U) (hb : b ∈ U) :
    ∃ h : Space ≃ₜ Space, h a = b ∧ ∀ x, x ∉ U → h x = x := by
  obtain ⟨f, hf, hfa⟩ := hu.1 a ha
  obtain ⟨g, hg, hgb⟩ := hu.1 b hb
  obtain ⟨m, hm⟩ := hf.1.bound
  obtain ⟨n, hn⟩ := hg.1.bound
  obtain ⟨r, hr⟩ := a.bound
  obtain ⟨s, hs⟩ := b.bound
  let N := max (max m n) (max r s)
  obtain ⟨k, hk, hdep, M, hblock⟩ := hu.2 ⟨a, ha⟩ N
  let w : Space := ⟨fun i ↦ if N ≤ i ∧ i < M then 1 else 0, M, fun i hi ↦ by
    simp [not_lt.mpr hi]⟩
  let d : Space := ⟨fun i ↦ b.coord i - a.coord i, N, fun i hi ↦ by
    simp [hr i (by omega), hs i (by omega)]⟩
  have hi (x t) : f (shift x w t) = f x :=
    hm _ _ fun i hi ↦ by simp [shift, w, show ¬ N ≤ i by omega]
  have hj (x t) : g (shift x w t) = g x :=
    hn _ _ fun i hi ↦ by simp [shift, w, show ¬ N ≤ i by omega]
  have hl (x t) : k (shift x d t) = k x :=
    hdep _ _ fun i hi ↦ by simp [shift, d, hr i (by omega), hs i (by omega)]
  let F := shear hf.1 w hi
  let G := shear hg.1 w hj
  let K := shear hk.1 d hl
  have hka : k (F a) = 1 := by
    apply hblock
    intro i hin him
    change (shift a w (1 * f a)).coord i = 1
    simp [shift, w, hr i (by omega), hfa, hin, him]
  have he : K (F a) = G b := by
    change shift (F a) d (1 * k (F a)) = shift b w (1 * g b)
    rw [hka, hgb]
    change shift (shift a w (1 * f a)) d (1 * 1) = _
    ext i
    simp [shift, d, hfa]
    ring
  refine ⟨(F.trans K).trans G.symm, G.symm_apply_eq.mpr he, ?_⟩
  intro x hx
  have hF : F x = x := by
    change shift x w (1 * f x) = x
    ext i
    simp [shift, hf.2 x hx]
  have hG : G x = x := by
    change shift x w (1 * g x) = x
    ext i
    simp [shift, hg.2 x hx]
  have hK : K x = x := by
    change shift x d (1 * k x) = x
    ext i
    simp [shift, hk.2 x hx]
  exact G.symm_apply_eq.mpr (show K (F x) = G x by rw [hF, hG, hK])

/-- The open sets themselves give the required basis. -/
theorem slh : StronglyLocallyHomogeneousSpace Space :=
  ⟨fun _ U hu hx ↦ ⟨U, hu, hx, Subset.rfl, fun _ ha _ hb ↦ move hu ha hb⟩⟩

/-- The first coordinate axis. -/
def line (t : ℝ) : Space := ⟨fun i ↦ if i = 0 then t else 0, 1,
  fun i hi ↦ by simp [show i ≠ 0 by omega]⟩

/-- A sequence with a perturbation in each odd coordinate. -/
def seq (n : ℕ) : Space := ⟨fun i ↦ if i = 2 * n + 1 then 1 else (line n).coord i,
  2 * n + 2, fun i hi ↦ by
    simp [line, show i ≠ 2 * n + 1 by omega, show i ≠ 0 by omega]⟩

private theorem distinct : line 0 ≠ line 1 := by
  intro he
  have := congrArg (fun x ↦ x.coord 0) he
  simp [line] at this

instance : Nontrivial Space := ⟨_, _, distinct⟩

private theorem Poly.restrict {f : Space → ℝ} (hf : Poly f) :
    ∃ p : Polynomial ℝ, ∀ t, f (line t) = p.eval t := by
  induction hf with
  | const r => exact ⟨Polynomial.C r, fun _ ↦ by simp⟩
  | coord i =>
    by_cases h : i = 0
    · exact ⟨Polynomial.X, fun _ ↦ by simp [line, h]⟩
    exact ⟨0, fun _ ↦ by simp [line, h]⟩
  | add _ _ ih ig =>
    obtain ⟨p, hp⟩ := ih
    obtain ⟨q, hq⟩ := ig
    exact ⟨p + q, fun t ↦ by simp [hp, hq]⟩
  | mul _ _ ih ig =>
    obtain ⟨p, hp⟩ := ih
    obtain ⟨q, hq⟩ := ig
    exact ⟨p * q, fun t ↦ by simp [hp, hq]⟩

/-- All points of the line are limits of the sequence. -/
theorem tendsto_seq (t : ℝ) : Tendsto seq atTop (𝓝 (line t)) := by
  refine tendsto_def.mpr fun U hu ↦ ?_
  obtain ⟨V, hv, ho, ht⟩ := mem_nhds_iff.mp hu
  obtain ⟨f, hf, he⟩ := ho.1 _ ht
  obtain ⟨p, hp⟩ := hf.1.restrict
  have hn : p ≠ 0 := by
    intro h
    rw [hp t, h] at he
    simp at he
  obtain ⟨N, hN⟩ := hf.1.bound
  have hs : {n : ℕ | p.IsRoot (n : ℝ)}.Finite :=
    (Polynomial.finite_setOfPred_isRoot hn).preimage Nat.cast_injective.injOn
  obtain ⟨m, hm⟩ := hs.bddAbove
  refine eventually_atTop.mpr ⟨max N (m + 1), fun n hn ↦ hv ?_⟩
  by_contra h
  have he' := hf.2 (seq n) h
  rw [hN (seq n) (line n) (fun i hi ↦ by simp [seq, show i ≠ 2 * n + 1 by omega]),
    hp] at he'
  exact (show m < n by omega).not_ge (hm (show n ∈ {n : ℕ | p.IsRoot (n : ℝ)} from he'))

private def indices (n : ℕ) := insert (2 * n + 1) (range fun k : ℕ ↦ 2 * k + 2)

private def patch (n : ℕ) := {x : Space | ∃ i ∈ indices n, x.coord i ≠ 0}

private theorem patch_open (n : ℕ) : IsOpen (patch n) := by
  have aux (i : ℕ) (hi : i ∈ indices n) : Supported (patch n) fun x ↦ x.coord i :=
    ⟨Poly.coord i, fun x hx ↦ by_contra fun h ↦ hx ⟨i, hi, h⟩⟩
  constructor
  · rintro x ⟨i, hi, hh⟩
    refine ⟨fun y ↦ y.coord i * (x.coord i)⁻¹,
      ⟨(Poly.coord i).mul (.const _), fun y hy ↦ ?_⟩, mul_inv_cancel₀ hh⟩
    exact mul_eq_zero_of_left ((aux i hi).2 _ hy) _
  intro _ N
  refine ⟨_, aux (2 * N + 2) (Or.inr (mem_range_self N)), fun _ _ h ↦ h _ (by omega),
    2 * N + 3, fun _ h ↦ h _ (by omega) (by omega)⟩

private theorem patch_iff (n m : ℕ) : seq m ∈ patch n ↔ n = m := by
  constructor
  · rintro ⟨i, hi, hh⟩
    rcases hi with rfl | ⟨k, rfl⟩
    · by_contra h
      exact hh (by simp [seq, line, h])
    exact (hh (by simp [seq, line, show 2 * k + 2 ≠ 2 * m + 1 by omega])).elim
  rintro rfl
  exact ⟨_, mem_insert _ _, by simp [seq]⟩

/-- The unused positive even coordinates permit isolation of each term in the range. -/
theorem discrete : IsDiscrete (range seq) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  refine ⟨_, patch_open n, ?_⟩
  ext x
  constructor
  · rintro ⟨h, ⟨m, rfl⟩⟩
    exact congrArg seq ((patch_iff n m).mp h).symm
  rintro (rfl : x = seq n)
  exact ⟨(patch_iff n n).mpr rfl, mem_range_self n⟩

open CoherentTotallyDisconnected in
/-- Two compact saturated sets with noncompact intersection. -/
theorem not_coherent : ¬ CoherentSpace Space := by
  intro h
  have hc := h.isCompact_inter _ _ (tendsto_seq 0).isCompact_insert_range
    (isSaturated_of_t1 _) (tendsto_seq 1).isCompact_insert_range (isSaturated_of_t1 _)
  have he : insert (line 0) (range seq) ∩ insert (line 1) (range seq) = range seq := by
    ext y
    constructor
    · rintro ⟨rfl | h, hy | h'⟩
      · exact (distinct hy).elim
      · exact h'
      · exact h
      · exact h
    exact fun hy ↦ ⟨Or.inr hy, Or.inr hy⟩
  rw [he] at hc
  have hi : Function.Injective seq := fun n m he ↦ (patch_iff n m).mp
    (he ▸ (patch_iff n n).mpr rfl)
  exact infinite_range_of_injective hi (hc.finite discrete)

end TopologyByExample.PolynomialShears

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.PowerCardinalities
section _Consolidated_008

/-!
# Continuum cardinalities of powers and the double arrow

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal
namespace TopologyByExample.PowerCardinalities

/-- A countable power of an infinite set of size at most continuum has size continuum. -/
theorem power_of_infinite {X : Type*} [Infinite X] (h : #X ≤ 𝔠) :
    CardinalityContinuum (ℕ → X) := by
  unfold CardinalityContinuum
  rw [mk_arrow, mk_nat, lift_aleph0, lift_uzero]
  apply le_antisymm
  · exact (power_le_power_right h).trans_eq continuum_power_aleph0
  · exact aleph0_power_aleph0 ▸ power_le_power_right (aleph0_le_mk X)

/-- Countable powers preserve continuum cardinality. -/
theorem power {X : Type*} (h : CardinalityContinuum X) : CardinalityContinuum (ℕ → X) := by
  unfold CardinalityContinuum at *
  rw [mk_arrow, mk_nat, lift_aleph0, lift_uzero, h, continuum_power_aleph0]

/-- The Cantor space has cardinality continuum. -/
theorem cantor : CardinalityContinuum (ℕ → Bool) := by
  unfold CardinalityContinuum
  rw [← power_def, mk_bool, mk_nat, two_power_aleph0]

/-- Baire space has cardinality continuum. -/
theorem baire : CardinalityContinuum (ℕ → ℕ) := by
  apply power_of_infinite
  rw [mk_nat]
  exact aleph0_le_continuum

/-- The countable power of the rationals has cardinality continuum. -/
theorem rationals : CardinalityContinuum (ℕ → ℚ) :=
  power_of_infinite ((mk_le_aleph0).trans aleph0_le_continuum)

/-- The countable power of the reals has cardinality continuum. -/
theorem reals : CardinalityContinuum (ℕ → ℝ) := power mk_real

/-- The Hilbert cube has cardinality continuum. -/
theorem hilbertCube : CardinalityContinuum (ℕ → unitInterval) := power mk_unitInterval

/-- The countable power of the discrete reals has cardinality continuum. -/
theorem baireMetric : CardinalityContinuum (ℕ → WithDiscreteTopology ℝ) :=
  power discreteReals_cardinalityContinuum

/-- The countable power of the first uncountable ordinal has cardinality continuum. -/
theorem omegaOne : CardinalityContinuum (ℕ → OmegaOne) :=
  power_of_infinite omegaOne_cardinal_le_continuum

/-- The double-arrow space has cardinality continuum. -/
theorem doubleArrow : CardinalityContinuum DoubleArrow := by
  unfold CardinalityContinuum
  apply le_antisymm
  · have h := mk_set_le (Set.Icc DoubleArrow.leftEnd DoubleArrow.rightEnd)
    have he : #(unitInterval ×ₗ Bool) ≤ 𝔠 := by
      change #(unitInterval × Bool) ≤ 𝔠
      rw [mk_prod, lift_uzero, lift_uzero, mk_unitInterval, mk_bool]
      exact (mul_le_mul' le_rfl ((natCast_le_aleph0 (n := 2)).trans aleph0_le_continuum)).trans_eq
        continuum_mul_self
    exact h.trans he
  · simpa only [mk_unitInterval] using mk_le_of_surjective DoubleArrow.surjective_proj

end TopologyByExample.PowerCardinalities

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.SolomonVariant
section _Consolidated_009

/-!
# A countably metacompact variant of Solomon's space

Replace every isolated point of Solomon's space by countably many isolated copies.
The limit stratum has just one nonisolated point. Countable metacompactness
follows from the closed levels, and an ultrafilter trace retains the obstruction
to a clopen base at the apex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint
open TopologyByExample.SolomonSystem.Space
namespace TopologyByExample.SolomonVariant

/-- The ordinary interval of isolated points in Solomon's space. -/
def reservoir : Set SolomonScattered := range isolated

/-- The space with the isolated interval repeated at each finite level. -/
abbrev Space := IsolatedLevels.Space reservoir

/-- The old apex is in the residual stratum. -/
theorem apex_notMem_reservoir : (apex : SolomonScattered) ∉ reservoir := by simp [reservoir]

/-- The point at which the clopen-base obstruction survives. -/
noncomputable def tip : Space := IsolatedLevels.sample reservoir apex 0

instance : Nonempty Space := ⟨tip⟩

/-- The height of the underlying Solomon point. -/
noncomputable def coord (z : Space) : ℝ := height (IsolatedLevels.proj reservoir z)

theorem continuous_coord : Continuous coord :=
  continuous_height.comp (IsolatedLevels.continuous_proj reservoir)

@[simp] theorem coord_tip : coord tip = 1 := by simp [coord, tip, height]

theorem isOpen_singleton_of_mem {x : SolomonScattered} (hx : x ∈ reservoir) :
    IsOpen ({x} : Set SolomonScattered) := by
  obtain ⟨y, rfl⟩ := hx
  exact isOpen_singleton_isolated _

/-- The regularity and separation properties follow from those of the product. -/
theorem completelyRegularSpace : CompletelyRegularSpace Space := inferInstance

theorem t2Space : T2Space Space := inferInstance

theorem scatteredSpace : ScatteredSpace Space :=
  ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal

theorem totallySeparatedSpace : TotallySeparatedSpace Space := by
  refine totallySeparatedSpace_iff_exists_isClopen.mpr fun x y hxy ↦ ?_
  obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated
    (show x.val ≠ y.val from fun e ↦ hxy (Subtype.ext e))
  exact ⟨Subtype.val ⁻¹' U, hU.preimage continuous_subtypeVal, hx, hy⟩

/-- The old obstruction excludes every clopen neighbourhood near the new apex. -/
theorem not_clopen_tip_upper_half {C : Set Space} (hC : IsClopen C) (ht : tip ∈ C)
    (hsub : C ⊆ coord ⁻¹' Ioi (1 / 2 : ℝ)) : False := by
  apply Solomon.not_clopen_apex_upper_half
    (IsolatedLevels.isClopen_trace reservoir (fun _ ↦ isOpen_singleton_of_mem) hC)
    ((IsolatedLevels.mem_trace_of_notMem reservoir apex_notMem_reservoir C).mpr ht)
  have h := IsolatedLevels.trace_mono reservoir hsub
  change IsolatedLevels.trace reservoir C ⊆
    IsolatedLevels.trace reservoir (IsolatedLevels.proj reservoir ⁻¹'
      (height ⁻¹' Ioi (1 / 2 : ℝ))) at h
  rwa [IsolatedLevels.trace_preimage] at h

theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace Space := by
  intro h
  have ht : tip ∈ coord ⁻¹' Ioi (1 / 2 : ℝ) := by
    change 1 / 2 < coord tip
    rw [coord_tip]
    norm_num
  obtain ⟨C, hC, htip, hsub⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_Ioi.preimage continuous_coord) ht
  exact not_clopen_tip_upper_half hC htip hsub

/-- A space in which every point away from one given point is isolated is countably metacompact. -/
theorem countablyMetacompact_of_singleton_exception {Y : Type*} [TopologicalSpace Y]
    (p : Y) (h : ∀ x ≠ p, IsOpen ({x} : Set Y)) : CountablyMetacompactSpace Y := by
  classical
  apply countablyMetacompactSpace_of_open_envelopes
  intro F _ _ hF
  let G := fun n ↦ if p ∈ F n then univ else F n
  refine ⟨G, fun n ↦ ?_, fun n ↦ ?_, ?_⟩
  · by_cases hp : p ∈ F n
    · simp [G, hp]
    · rw [show G n = F n by simp [G, hp], isOpen_iff_forall_mem_open]
      exact fun x hx ↦ ⟨{x}, singleton_subset_iff.mpr hx, h x (fun e ↦ hp (e ▸ hx)), rfl⟩
  · by_cases hp : p ∈ F n <;> simp [G, hp]
  · apply eq_empty_of_forall_notMem
    intro x hx
    have hex (y : Y) : ∃ n, y ∉ F n := by
      by_contra! hall
      exact (eq_empty_iff_forall_notMem.mp hF y) (mem_iInter.mpr hall)
    obtain ⟨a, ha⟩ := hex p
    obtain ⟨b, hb⟩ := hex x
    rename_i hm
    have hp : p ∉ F (max a b) := fun h ↦ ha (hm (le_max_left _ _) h)
    have hz := mem_iInter.mp hx (max a b)
    exact hb (hm (le_max_right _ _) (by simpa [G, hp] using hz))

/-- The two kinds of horizontal levels are countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  let : DiscreteTopology reservoir := discreteTopology_iff_isOpen_singleton.mpr fun x ↦ by
    have h := (isOpen_singleton_of_mem x.property).preimage
      (continuous_subtypeVal : Continuous (Subtype.val : reservoir → SolomonScattered))
    convert h using 1
    ext y
    exact Subtype.ext_iff
  let : CountablyMetacompactSpace ↥(reservoirᶜ) := by
    apply countablyMetacompact_of_singleton_exception ⟨apex, apex_notMem_reservoir⟩
    rintro ⟨x,hx⟩ hne
    cases x with
    | isolated i => exact (hx ⟨i,rfl⟩).elim
    | apex => exact (hne rfl).elim
    | middle m =>
      have h := (isOpen_basic m ∅).preimage
        (continuous_subtypeVal : Continuous (Subtype.val : ↥(reservoirᶜ) → SolomonScattered))
      convert h using 1
      ext ⟨y, hy⟩
      cases y with
      | isolated i => exact (hy ⟨i, rfl⟩).elim
      | apex => simp
      | middle a => simp
  let : CountablyMetacompactSpace reservoir := by
    apply countablyMetacompact_of_singleton_exception ⟨isolated ⟨1 / 2, by norm_num⟩,
      ⟨_, rfl⟩⟩
    exact fun _ _ ↦ isOpen_discrete _
  exact IsolatedLevels.countablyMetacompactSpace reservoir

end TopologyByExample.SolomonVariant

end

end _Consolidated_009
