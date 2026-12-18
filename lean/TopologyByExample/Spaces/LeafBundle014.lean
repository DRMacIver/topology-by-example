/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

import all TopologyByExample.Spaces.KannanPropagation
public import TopologyByExample.Spaces.NonseparableRigidCW
public import TopologyByExample.Spaces.ThreeColourGraph
public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.CountableMapsPairs
public import TopologyByExample.Theorems.EmbeddedArcs
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.LeafBundle014`

Sparse DAG bundle of 9 module(s) preserving tree sparsity for parallel builds.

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
  ⟨fun _ _ _ _ ↦ by simp only [sub_self, mul_zero, add_zero], 0, fun _ _ _ ↦ rfl⟩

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
    simpa only [ne_eq, mem_ofPred_eq, sub_eq_add_neg] using (sub_ne_zero.mpr hi)⟩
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
    simp only [send, step, one_mul, add_sub_cancel, scale, sub_self, zero_div, zero_mul, add_zero]
  change send f a b c d b = d
  ext i
  simp only [send, step, one_mul, scale, ne_eq, sub_ne_zero.mpr h₁.symm, not_false_eq_true,
      div_self]
  ring

/-- The first coordinate axis. -/
def line (t : ℝ) : Space := ⟨fun i ↦ if i = 0 then t else 0⟩

/-- An infinite sequence with discrete range. -/
def seq (n : ℕ) : Space :=
  ⟨fun i ↦ if i = n + 1 then 1 else (line n).coord i⟩

instance : Nontrivial Space :=
  ⟨line 0, line 1, fun he ↦ by
    have := congrArg (fun x ↦ x.coord 0) he
    simp only [line, ite_self, ↓reduceIte, zero_ne_one] at this⟩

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
      simpa only [sub_self, mul_zero, add_zero, ne_eq] using ht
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
  rw [hN (seq n) (line n) (fun i hi ↦ by simp only [seq, show i ≠ n + 1 by omega, ↓reduceIte])]
  exact hn

private theorem coord_mem (n m : ℕ) : (seq m).coord (n + 1) ≠ 0 ↔ n = m := by
  simp only [seq, line, Nat.add_right_cancel_iff, Nat.add_eq_zero_iff, one_ne_zero, and_false,
      ↓reduceIte, ne_eq, ite_eq_right_iff, imp_false, Decidable.not_not]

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
    simp only [line, ite_self, ↓reduceIte, zero_ne_one] at this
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
    simp only [pause_zero (t := 0) (by norm_num), Path.source, curve_zero, f]
  have h₁ : f 1 = (y, b) := by
    simp only [pause_one (t := 1) (by norm_num), Path.target, curve_one, f]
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

-- Source: TopologyByExample.Spaces.DivisorMetacompactness
section _Consolidated_003

/-!
# Covering obstruction for the divisor topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.DivisorTopology

/-- The divisor cover has no point-finite open refinement: the members meeting the
multiples of two all contain two, but each refinement member is finite. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace DivisorTopology := by
  intro h
  obtain ⟨V, hVo, hVU, hpf, hVref⟩ := h.pointFinite_refinement (range Iic) (countable_range _)
    (by rintro _ ⟨a, rfl⟩; exact isOpen_Iic a)
    (eq_univ_of_forall fun x ↦ mem_sUnion.2 ⟨Iic x, mem_range_self x, mem_Iic.2 le_rfl⟩)
  have hfin : ∀ v ∈ V, v.Finite := fun v hv ↦ by
    obtain ⟨_, ⟨a, rfl⟩, hva⟩ := hVref v hv
    exact (finite_Iic a).subset hva
  refine infinite_Ici_two (((hpf two).biUnion fun i _ ↦ hfin i i.property).subset
    fun x hx ↦ ?_)
  obtain ⟨v, hvV, hxv⟩ := mem_sUnion.1 (hVU ▸ mem_univ x)
  refine mem_iUnion₂.2 ⟨⟨v, hvV⟩, ?_, hxv⟩
  exact Topology.IsLowerSet.isOpen_iff_isLowerSet.1 (hVo v hvV) hx hxv

end TopologyByExample.DivisorTopology

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.KannanGrid
section _Consolidated_004

/-!
# A Kannan grid with countably many self-maps and a translation of infinite order

Glue copies along three families of parallels in the integer grid. Kannan rigidity and
propagation force a nonconstant self-map to act on the grid preserving each parallelism.
Its action is therefore a common integral dilation (possibly zero) followed by a translation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.KannanGrid

open Kannan.Space

/-- The space used in each copy. -/
abbrev Base := Kannan.Space

/-- The integer grid indexing the copies. -/
abbrev Index := ℤ × ℤ

open scoped Classical in
/-- At two roots per family, retain only the appropriate invariant. -/
def canon (x : Base) (a : Index) : Index :=
  if x = pt 0 [] ∨ x = pt 1 [] then (a.1, 0)
  else if x = pt 2 [] ∨ x = pt 3 [] then (0, a.2)
  else if x = pt 4 [] ∨ x = pt 5 [] then (a.1 + a.2, 0)
  else a

/-- Canonical labels are fixed on a second reduction. -/
theorem idem (x : Base) (a : Index) : canon x (canon x a) = canon x a := by
  unfold canon
  split_ifs <;> simp

private def marks : Set Base := {pt 0 [], pt 1 [], pt 2 [], pt 3 [], pt 4 [], pt 5 []}

private theorem fin : marks.Finite := by simp only [marks, finite_insert, finite_singleton]

private theorem free {x : Base} (h : x ∉ marks) (a : Index) : canon x a = a := by
  simp only [marks, mem_insert_iff, mem_singleton_iff, not_or] at h
  simp only [canon, h, or_self, ↓reduceIte]

/-- A point records its position and the canonical label at that position. -/
@[ext]
structure Space where
  /-- Position in the Kannan space. -/
  base : Base
  /-- Label of the copy, reduced at the six marked positions. -/
  label : Index
  /-- At a marked position, the label has already been reduced. -/
  fixed : canon base label = label

/-- Include one copy of the Kannan space. -/
def chart (a : Index) (x : Base) : Space := ⟨x, canon x a, idem x a⟩

private theorem chart_self (z : Space) : chart z.label z.base = z :=
  Space.ext rfl z.fixed

private theorem chart_eq {a b : Index} {x : Base} :
    chart a x = chart b x ↔ canon x a = canon x b :=
  ⟨fun h ↦ congrArg Space.label h, fun h ↦ Space.ext rfl h⟩

instance : Nontrivial Space :=
  ⟨chart 0 top, chart 0 bot, fun h ↦ by simpa [chart] using congrArg Space.base h⟩

instance : Countable Space :=
  Function.Injective.countable (f := fun z : Space ↦ (z.base, z.label))
    fun _ _ h ↦ Space.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

instance : TopologicalSpace Space where
  IsOpen U := ∀ a, IsOpen (chart a ⁻¹' U)
  isOpen_univ := fun _ ↦ isOpen_univ
  isOpen_inter _ _ hu hv := fun a ↦ (hu a).inter (hv a)
  isOpen_sUnion S hs := by
    intro a
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ hs U hu a

private theorem op {U : Set Space} : IsOpen U ↔ ∀ a, IsOpen (chart a ⁻¹' U) := Iff.rfl

private theorem cont (a : Index) : Continuous (chart a) :=
  continuous_def.mpr fun _ hu ↦ (op.mp hu) a

private theorem along {Y : Type*} [TopologicalSpace Y] {f : Space → Y}
    (h : ∀ a, Continuous (f ∘ chart a)) : Continuous f :=
  continuous_def.mpr fun _ hu ↦ op.mpr fun a ↦ hu.preimage (h a)

private theorem proj : Continuous Space.base :=
  along fun _ ↦ continuous_id

private def window (x : Base) (a : Index) : Set Space :=
  {z | z.base ∈ (marks \ {x})ᶜ ∧ canon x z.label = a}

private theorem window_open (x : Base) (a : Index) : IsOpen (window x a) := by
  refine op.mpr fun b ↦ ?_
  have he : chart b ⁻¹' window x a =
      if canon x b = a then (marks \ {x})ᶜ else ∅ := by
    ext y
    change (y ∈ (marks \ {x})ᶜ ∧ canon x (canon y b) = a) ↔ _
    by_cases hy : y ∈ (marks \ {x})ᶜ
    · have h : canon x (canon y b) = canon x b := by
        by_cases eq : y = x
        · rw [eq, idem]
        rw [free (fun hm ↦ hy ⟨hm, eq⟩)]
      split_ifs <;> simp_all
    split_ifs <;> simp [hy]
  rw [he]
  split_ifs
  · exact (fin.sdiff (t := {x})).isClosed.isOpen_compl
  exact isOpen_empty

private theorem window_mem (z : Space) : z ∈ window z.base z.label :=
  ⟨by simp, z.fixed⟩

instance : T2Space Space := by
  constructor
  intro z w h
  by_cases e : z.base = w.base
  · refine ⟨_, _, window_open _ _, window_open _ _, window_mem z, window_mem w,
      disjoint_left.mpr fun y h1 h2 ↦ h (Space.ext e ?_)⟩
    exact h1.2.symm.trans (e.symm ▸ h2.2)
  obtain ⟨U, V, hu, hv, hz, hw, hd⟩ := t2_separation e
  exact ⟨_, _, hu.preimage proj, hv.preimage proj, hz, hw, hd.preimage _⟩

private theorem free_open (P : Index → Prop) :
    IsOpen {z : Space | z.base ∉ marks ∧ P z.label} := by
  classical
  refine op.mpr fun b ↦ ?_
  have he : chart b ⁻¹' {z : Space | z.base ∉ marks ∧ P z.label} =
      if P b then marksᶜ else ∅ := by
    ext y
    change (y ∉ marks ∧ P (canon y b)) ↔ _
    by_cases hy : y ∈ marks
    · split_ifs <;> simp [hy]
    rw [free hy]
    split_ifs <;> simp_all
  rw [he]
  split_ifs
  · exact fin.isClosed.isOpen_compl
  exact isOpen_empty

private theorem const_of_proj (f : Base → Space) (hf : Continuous f)
    (x : Base) (h : ∀ y, (f y).base = x) : ∃ z, ∀ y, f y = z := by
  have h0 : IsOpen {y | f y = f top} := by
    have he : {y | f y = f top} = f ⁻¹' window (f top).base (f top).label := by
      ext y
      constructor
      · intro hy
        change f y = f top at hy
        rw [mem_preimage, hy]
        exact window_mem _
      intro hy
      have eq := (h y).trans (h top).symm
      have hl : canon (f top).base (f y).label = (f top).label := hy.2
      rw [← eq, (f y).fixed] at hl
      exact Space.ext eq hl
    rw [he]
    exact (window_open _ _).preimage hf
  have hc : IsClopen {y | f y = f top} := ⟨isClosed_eq hf continuous_const, h0⟩
  rcases preconnectedSpace_iff_clopen.mp Kannan.connected _ hc with he | he
  · exact absurd he <| ne_empty_iff_nonempty.mpr ⟨top, rfl⟩
  exact ⟨f top, fun y ↦ show y ∈ {y | f y = f top} by rw [he]; trivial⟩

private theorem dense_free : Dense (marksᶜ) := by
  intro x
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  cases x with
  | top => exact ⟨_, hx, by simp [marks]⟩
  | bot => exact ⟨_, hx, by simp [marks]⟩
  | pt i s =>
    obtain ⟨d, hd⟩ := ((Kannan.open_iff.mp hu).tree i s hx).exists
    exact ⟨_, hd, by simp [marks]⟩

private theorem copy_of_proj (f : Base → Space) (hf : Continuous f)
    (h : ∀ x, (f x).base = x) : ∃ b, ∀ x, f x = chart b x := by
  have ho (P : Index → Prop) : IsOpen {x | x ∉ marks ∧ P (f x).label} := by
    simpa only [preimage_ofPred_eq, h] using (free_open P).preimage hf
  refine ⟨(f top).label, fun x ↦ closure_minimal (s := marksᶜ) ?_
    (isClosed_eq hf (cont (f top).label)) (dense_free x)⟩
  intro x hx
  let a := (f x).label
  let U : Set Base := {y | y ∉ marks ∧ (f y).label = a}
  have hu : IsOpen U := ho (· = a)
  have hcl {z : Base} (hz : z ∉ marks) (hc : z ∈ closure U) : (f z).label = a := by
    by_contra hn
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hc _ (ho (· ≠ a)) ⟨hz, hn⟩
    exact hw.2 hw'.2
  obtain ⟨i, _, hi⟩ := Kannan.odd_meets hu ⟨x, hx, rfl⟩
  have hr : ∀ j, ∃ y, pt j y ∈ U := by
    refine Kannan.all_layers hu hi ?_
    intro k hk hne l hl
    have ht : Kannan.TreeOpen k (pt k ⁻¹' U) :=
      fun _ hm ↦ (Kannan.open_iff.mp hu).tree _ _ hm
    obtain ⟨y, hy, hc⟩ := Kannan.hit_even hk hl ht hne (pt l [])
    have hy' : y ≠ [] := fun e ↦ hy (congrArg (pt l) e)
    have hn : pt l y ∉ marks := by simp only [marks, mem_insert_iff, pt.injEq, hy', and_false,
        mem_singleton_iff, or_self, not_false_eq_true]
    exact ⟨y, hn, hcl hn (closure_mono (image_preimage_subset _ _) hc)⟩
  have he : (f top).label = a := hcl (by simp [marks]) (Kannan.ends hr).1
  exact Space.ext (h x) (by change a = canon x _; rw [free hx, he])

private theorem classify (f : Base → Space) (hf : Continuous f) :
    (∃ b, ∀ x, f x = chart b x) ∨ (∃ z, ∀ x, f x = z) := by
  rcases Kannan.rigid _ (proj.comp hf) with he | ⟨x, hx⟩
  · exact .inl (copy_of_proj f hf fun x ↦ congrFun he x)
  exact .inr (const_of_proj f hf x hx)

private def Adj (a b : Index) : Prop := a.1 = b.1 ∨ a.2 = b.2

private theorem share {a b : Index} (h : Adj a b) :
    ∃ x y, x ≠ y ∧ chart a x = chart b x ∧ chart a y = chart b y := by
  rcases h with h | h
  · exact ⟨pt 0 [], pt 1 [], by simp, by simp [chart_eq, canon, h], by simp [chart_eq, canon, h]⟩
  exact ⟨pt 2 [], pt 3 [], by simp, by simp [chart_eq, canon, h], by simp [chart_eq, canon, h]⟩

private theorem global (f : Space → Space) (hf : Continuous f) :
    (∃ F : Index → Index, ∀ a x, f (chart a x) = chart (F a) x) ∨
    (∃ z, ∀ y, f y = z) := by
  let P (a : Index) := ∃ b, ∀ x, f (chart a x) = chart b x
  have cases' (a) : P a ∨ ∃ z, ∀ x, f (chart a x) = z :=
    classify _ (hf.comp (cont a))
  by_cases h : ∃ a, P a
  · obtain ⟨a, ha⟩ := h
    have step (u v : Index) (hu : P u) (he : Adj u v) : P v := by
      rcases cases' v with hv | ⟨z, hz⟩
      · exact hv
      obtain ⟨b, hb⟩ := hu
      obtain ⟨x, y, hxy, hx, hy⟩ := share he
      have : chart b x = chart b y := by rw [← hb, ← hb, hx, hy, hz, hz]
      exact absurd (congrArg Space.base this) hxy
    have hall (v : Index) : P v :=
      step (a.1, v.2) v (step a _ ha (.inl rfl)) (.inr rfl)
    choose F hF using hall
    exact .inl ⟨F, hF⟩
  push Not at h
  choose Z hZ using fun a ↦ (cases' a).resolve_left (h a)
  have step (a b : Index) (hab : Adj a b) : Z a = Z b := by
    obtain ⟨x, _, _, he, _⟩ := share hab
    rw [← hZ a x, ← hZ b x, he]
  refine .inr ⟨Z 0, fun z ↦ ?_⟩
  calc
    f z = Z z.label := by rw [← hZ z.label z.base, chart_self]
    _ = Z (z.label.1, 0) := step _ _ (.inl rfl)
    _ = Z 0 := step _ _ (.inr rfl)

/-- A common integral scaling followed by a translation. -/
def affine (k : ℤ) (c a : Index) : Index :=
  (a.1 * k + c.1, a.2 * k + c.2)

private theorem arithmetic (F : Index → Index)
    (h₁ : ∀ a b : Index, a.1 = b.1 → (F a).1 = (F b).1)
    (h₂ : ∀ a b : Index, a.2 = b.2 → (F a).2 = (F b).2)
    (h₃ : ∀ a b : Index, a.1 + a.2 = b.1 + b.2 → (F a).1 + (F a).2 = (F b).1 + (F b).2) :
    ∃ k c, F = affine k c := by
  let u (x : ℤ) := (F (x, 0)).1
  let v (y : ℤ) := (F (0, y)).2
  have e (x y : ℤ) : F (x, y) = (u x, v y) :=
    Prod.ext (h₁ _ (x, 0) rfl) (h₂ _ (0, y) rfl)
  have eq (x y : ℤ) : u x + v y = u (x + y) + v 0 := by
    simpa only [e] using h₃ (x, y) (x + y, 0) (by simp only [add_zero])
  have eq' (y : ℤ) : u 0 + v y = u y + v 0 := by simpa only [zero_add] using eq 0 y
  let A : ℤ →+ ℤ :=
    { toFun := fun x ↦ u x - u 0
      map_zero' := sub_self _
      map_add' := fun x y ↦ by linarith [eq x y, eq' y] }
  have ha (x : ℤ) : u x - u 0 = x * A 1 := by
    change A x = _
    simpa only [zsmul_eq_mul, Int.cast_id, mul_one] using A.map_zsmul x (1 : ℤ)
  refine ⟨A 1, (u 0, v 0), ?_⟩
  funext ⟨x, y⟩
  rw [e]
  exact Prod.ext (by simp only [affine]; linarith [ha x])
    (by simp only [affine]; linarith [ha y, eq' y])

/-- Act by the given affine map on the grid of copies. -/
def act (k : ℤ) (c : Index) (z : Space) : Space := chart (affine k c z.label) z.base

/-- The affine maps respect all six identifications. -/
theorem act_chart (k : ℤ) (c a : Index) (x : Base) :
    act k c (chart a x) = chart (affine k c a) x := by
  change chart (affine k c (canon x a)) x = chart (affine k c a) x
  rw [chart_eq]
  unfold canon
  split_ifs <;> simp [affine]
  ring

/-- The maps induced by affine index maps are continuous. -/
theorem act_continuous (k : ℤ) (c : Index) : Continuous (act k c) := by
  refine along fun a ↦ ?_
  have e : act k c ∘ chart a = chart (affine k c a) := funext (act_chart k c a)
  rw [e]
  exact cont _

/-- Every continuous self-map is a constant or is induced by an affine index map. -/
theorem classify_maps (f : Space → Space) (hf : Continuous f) :
    (∃ z, ∀ y, f y = z) ∨ (∃ k c, f = act k c) := by
  rcases global f hf with ⟨F, hF⟩ | h
  · right
    have step (a b : Index) (x : Base) (he : canon x a = canon x b) :
        canon x (F a) = canon x (F b) := by
      rw [← chart_eq, ← hF, ← hF, chart_eq.mpr he]
    have h₁ (a b : Index) (h : a.1 = b.1) : (F a).1 = (F b).1 := by
      simpa [canon] using step a b (pt 0 []) (by simp [canon, h])
    have h₂ (a b : Index) (h : a.2 = b.2) : (F a).2 = (F b).2 := by
      simpa [canon] using step a b (pt 2 []) (by simp [canon, h])
    have h₃ (a b : Index) (h : a.1 + a.2 = b.1 + b.2) :
        (F a).1 + (F a).2 = (F b).1 + (F b).2 := by
      simpa [canon] using step a b (pt 4 []) (by simp [canon, h])
    obtain ⟨k, c, rfl⟩ := arithmetic F h₁ h₂ h₃
    refine ⟨k, c, funext fun z ↦ ?_⟩
    exact (congrArg f (chart_self z)).symm.trans (hF z.label z.base)
  exact .inl h

/-- Characterisation of continuous self-maps of the grid. -/
theorem continuous_iff (f : Space → Space) :
    Continuous f ↔ (∃ z, ∀ y, f y = z) ∨ (∃ k c, f = act k c) := by
  refine ⟨classify_maps f, ?_⟩
  rintro (⟨z, hz⟩ | ⟨k, c, rfl⟩)
  · rw [show f = fun _ ↦ z from funext hz]
    exact continuous_const
  exact act_continuous _ _

/-- The integer parameters together with the constants suffice to enumerate all self-maps. -/
theorem countableMaps : CountableEndomorphisms Space := by
  let decode : Space ⊕ (ℤ × Index) → Space → Space :=
    Sum.elim (fun z _ ↦ z) (fun p ↦ act p.1 p.2)
  have exists_code (f : C(Space, Space)) : ∃ p, (f : Space → Space) = decode p := by
    rcases classify_maps _ f.continuous with ⟨z, hz⟩ | ⟨k, c, h⟩
    · exact ⟨.inl z, funext hz⟩
    exact ⟨.inr (k, c), h⟩
  choose encode h using exists_code
  refine ⟨Function.Injective.countable (f := encode) fun f g he ↦ DFunLike.coe_injective ?_⟩
  rw [h f, h g, he]

/-- Subtracting a translation recovers the original point. -/
theorem shift_cancel (k : ℤ) (z : Space) :
    act 1 (-k, 0) (act 1 (k, 0) z) = z := by
  conv_lhs => rw [← chart_self z, act_chart, act_chart]
  simpa only [affine, mul_one, add_zero, add_neg_cancel_right, Prod.mk.eta] using chart_self z

/-- Unit translation on the first grid coordinate. -/
def shift : Space ≃ₜ Space where
  toFun := act 1 (1, 0)
  invFun := act 1 (-1, 0)
  left_inv := shift_cancel 1
  right_inv := fun z ↦ by simpa only [Int.reduceNeg, neg_neg] using shift_cancel (-1) z
  continuous_toFun := act_continuous _ _
  continuous_invFun := act_continuous _ _

/-- The orbit of a point at the upper end witnesses infinite order. -/
theorem not_torsion : ¬ TorsionHomeomorphismGroup Space := by
  have he (n : ℕ) : (shift : Space → Space)^[n] (chart 0 top) = chart (n, 0) top := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih]
      change act 1 (1, 0) (chart (n, 0) top) = _
      rw [act_chart]
      simp only [affine, mul_one, add_zero, Nat.cast_add, Nat.cast_one]
  intro h
  obtain ⟨n, hn, eq⟩ := h.out shift
  have hh := he n
  rw [eq, id_eq] at hh
  simp only [chart_eq, canon, reduceCtorEq, or_self, ↓reduceIte] at hh
  have hn' : (0 : ℤ) = (n : ℤ) := congrArg Prod.fst hh
  omega

end TopologyByExample.KannanGrid

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.ForwardGrid
section _Consolidated_005

/-!
# A grid with countably many self-maps and discontinuous compact-open inversion

Use the open sets of the Kannan grid stable under all sufficiently late horizontal
translations by factorials as a basis for a coarser topology. Residue classes of
the horizontal coordinate remain visible, so rigidity of the copies persists.
The translations converge to the identity in the compact-open topology, while
their inverses move a fixed point outside a given neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ForwardGrid

open KannanGrid Kannan.Space

/-- Horizontal translation on the original grid. -/
def move (d : ℤ) := act 1 (d, 0)

private theorem motion (d : ℤ) (a : Index) (x : Base) :
    move d (chart a x) = chart (a.1 + d, a.2) x := by
  simp only [move, act_chart, affine, mul_one, add_zero]

private theorem commute (d e : ℤ) (z : Space) : move d (move e z) = move e (move d z) := by
  rw [← chart_self z, motion, motion, motion, motion, add_right_comm]

/-- Distances used to impose forward stability. -/
def step (n : ℕ) : ℤ := n.factorial

/-- A basic set is originally open and eventually stable under the forward shifts. -/
def Basic (V : Set Space) : Prop :=
  IsOpen V ∧ ∀ᶠ n in atTop, MapsTo (move (step n)) V V

/-- The grid with its forward topology. -/
def Forward := Space

/-- Identify the two underlying sets. -/
def point : Space ≃ Forward := Equiv.refl _

instance : Countable Forward := point.symm.injective.countable

instance : Nontrivial Forward := point.injective.nontrivial

instance : TopologicalSpace Forward where
  IsOpen U := ∀ z, point z ∈ U → ∃ V, Basic V ∧ z ∈ V ∧ ∀ w ∈ V, point w ∈ U
  isOpen_univ := fun _ _ ↦
    ⟨univ, ⟨isOpen_univ, Eventually.of_forall fun _ _ _ ↦ trivial⟩, trivial, fun _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv z hz := by
    obtain ⟨A, ⟨ha, ha'⟩, hza, hA⟩ := hu z hz.1
    obtain ⟨B, ⟨hb, hb'⟩, hzb, hB⟩ := hv z hz.2
    refine ⟨A ∩ B, ⟨ha.inter hb, ?_⟩, ⟨hza, hzb⟩, fun w hw ↦ ⟨hA w hw.1, hB w hw.2⟩⟩
    filter_upwards [ha', hb'] with n hna hnb
    exact fun w hw ↦ ⟨hna hw.1, hnb hw.2⟩
  isOpen_sUnion S hs z hz := by
    obtain ⟨U, hu, hz⟩ := hz
    obtain ⟨V, hv, hzv, hV⟩ := hs U hu z hz
    exact ⟨V, hv, hzv, fun w hw ↦ mem_sUnion_of_mem (hV w hw) hu⟩

private theorem basis {U : Set Forward} :
    IsOpen U ↔ ∀ z, point z ∈ U → ∃ V, Basic V ∧ z ∈ V ∧ ∀ w ∈ V, point w ∈ U := Iff.rfl

private theorem basic_open {V : Set Space} (h : Basic V) : IsOpen (point.symm ⁻¹' V) :=
  basis.mpr fun _ hz ↦ ⟨V, h, hz, fun _ h ↦ h⟩

private theorem point_cont : Continuous point := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_
  obtain ⟨V, hv, hzv, hV⟩ := basis.mp hu z hz
  exact ⟨V, fun w hw ↦ hV w hw, hv.1, hzv⟩

private theorem project : Continuous (Space.base ∘ point.symm) :=
  continuous_def.mpr fun _ hu ↦
    basic_open ⟨hu.preimage proj, Eventually.of_forall fun _ _ h ↦ h⟩

private def res (k : ℕ) (a : Index) : Index := (a.1 % (↑(k + 1) : ℤ), a.2)

private theorem distinguish {a b : Index} (h : ∀ k, res k a = res k b) : a = b := by
  have hs := congrArg Prod.snd (h 0)
  refine Prod.ext ?_ hs
  let k := (b.1 - a.1).natAbs
  have e : a.1 ≡ b.1 [ZMOD ↑(k + 1)] := congrArg Prod.fst (h k)
  exact (sub_eq_zero.mp (Int.eq_zero_of_dvd_of_natAbs_lt_natAbs e.dvd (by omega))).symm

private theorem stable (k n : ℕ) (h : k + 1 ≤ n) (t : Base) (a : Index) :
    res k (canon t (a.1 + step n, a.2)) = res k (canon t a) := by
  have hd : (↑(k + 1) : ℤ) ∣ step n := by
    unfold step
    exact_mod_cast Nat.dvd_factorial (by omega) h
  have e (i : ℤ) : (i + step n) % (↑(k + 1) : ℤ) = i % (↑(k + 1) : ℤ) := by
    rw [Int.add_emod, Int.emod_eq_zero_of_dvd hd, add_zero, Int.emod_emod]
  unfold canon
  split_ifs <;> simp only [res, e, add_right_comm a.1 (step n) a.2]

private def test (t : Base) (k : ℕ) (P : Index → Prop) : Set Space :=
  {z | z.base ∉ marks \ {t} ∧ P (res k (canon t z.label))}

private theorem test_open (t : Base) (k : ℕ) (P : Index → Prop) :
    IsOpen (point.symm ⁻¹' test t k P) := by
  apply basic_open
  constructor
  · refine isOpen_iff_forall_mem_open.mpr fun z hz ↦
      ⟨window t (canon t z.label), ?_, window_open _ _, hz.1, rfl⟩
    intro w hw
    exact ⟨hw.1, by rw [hw.2]; exact hz.2⟩
  filter_upwards [eventually_ge_atTop (k + 1)] with n hn
  intro z hz
  refine ⟨hz.1, ?_⟩
  change P (res k (canon t (canon z.base (affine 1 (step n, 0) z.label))))
  have he (a : Index) : canon t (canon z.base a) = canon t a := by
    by_cases h : z.base = t
    · rw [h, idem]
    rw [free (fun hm ↦ hz.1 ⟨hm, h⟩)]
  rw [he]
  simpa only [affine, mul_one, add_zero, stable k n hn] using hz.2

private theorem propagate (M : Set Base) (hM : M ⊆ marks) (c : Base → Index)
    (ho : ∀ P : Index → Prop, IsOpen {x | x ∉ M ∧ P (c x)})
    (x : Base) (hx : x ∉ M) : c x = c top := by
  let U : Set Base := {y | y ∉ M ∧ c y = c x}
  have hu : IsOpen U := ho (· = c x)
  have hcl {z : Base} (hz : z ∉ M) (hc : z ∈ closure U) : c z = c x := by
    by_contra hn
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hc _ (ho (· ≠ c x)) ⟨hz, hn⟩
    exact hw.2 hw'.2
  obtain ⟨i, _, hi⟩ := Kannan.odd_meets hu ⟨x, hx, rfl⟩
  have hr : ∀ j, ∃ y, pt j y ∈ U := by
    refine Kannan.all_layers hu hi ?_
    intro k hk hne l hl
    have ht : Kannan.TreeOpen k (pt k ⁻¹' U) :=
      fun _ hm ↦ (Kannan.open_iff.mp hu).tree _ _ hm
    obtain ⟨y, hy, hc⟩ := Kannan.hit_even hk hl ht hne (pt l [])
    have hy' : y ≠ [] := fun e ↦ hy (congrArg (pt l) e)
    have hn : pt l y ∉ M := fun hm ↦ (show pt l y ∉ marks by simp [marks, hy']) (hM hm)
    exact ⟨y, hn, hcl hn (closure_mono (image_preimage_subset _ _) hc)⟩
  exact (hcl (fun hm ↦ (show top ∉ marks by simp [marks]) (hM hm)) (Kannan.ends hr).1).symm

private theorem lift_continuous (f : Base → Forward) (hf : Continuous f) :
    Continuous (point.symm ∘ f) := by
  let g := point.symm ∘ f
  have ho (t : Base) (k : ℕ) (P : Index → Prop) :
      IsOpen {x | (g x).base ∉ marks \ {t} ∧ P (res k (canon t (g x).label))} :=
    (test_open t k P).preimage hf
  change Continuous g
  rcases Kannan.rigid _ (project.comp hf) with he | ⟨t, ht⟩
  · have h (x) : (g x).base = x := congrFun he x
    have eq : g = chart (g top).label := by
      funext t
      refine Space.ext (h t) (distinguish fun k ↦ ?_)
      have e := propagate (marks \ {t}) sdiff_subset (fun x ↦ res k (canon t (g x).label))
        (fun P ↦ by simpa only [h] using ho t k P) t (by simp)
      have ht := (g t).fixed
      rw [h] at ht
      rw [ht] at e
      exact e
    exact eq.symm ▸ cont _
  have h (x) : (g x).base = t := ht x
  have eq : g = fun _ ↦ g top := by
    funext x
    refine Space.ext ((h x).trans (h top).symm) (distinguish fun k ↦ ?_)
    have hh (y) : canon t (g y).label = (g y).label := by
      have hy := (g y).fixed
      rwa [h] at hy
    exact propagate ∅ (empty_subset _) (fun y ↦ res k (g y).label)
      (fun P ↦ by simpa [h, hh] using ho t k P) x (by simp)
  exact eq.symm ▸ continuous_const

/-- Passing to the coarser topology adds no continuous self-maps. -/
theorem original (f : C(Forward, Forward)) : Continuous (point.symm ∘ f ∘ point) :=
  along fun a ↦ lift_continuous _ (f.continuous.comp (point_cont.comp (cont a)))

/-- The old countable list of continuous self-maps still suffices. -/
theorem countableMaps : CountableEndomorphisms Forward := by
  have := KannanGrid.countableMaps.out
  let liftMap (f : C(Forward, Forward)) : C(Space, Space) := ⟨_, original f⟩
  refine ⟨Function.Injective.countable (f := liftMap) fun f g he ↦ ContinuousMap.ext fun x ↦ ?_⟩
  exact point.symm.injective (DFunLike.congr_fun he (point.symm x))

/-- Translation is continuous for the forward topology. -/
theorem move_cont (d : ℤ) : Continuous (point ∘ move d ∘ point.symm) := by
  refine continuous_def.mpr fun U hu ↦ basis.mpr fun z hz ↦ ?_
  obtain ⟨V, ⟨hv, hv'⟩, hzv, hV⟩ := basis.mp hu (move d z) hz
  refine ⟨move d ⁻¹' V, ⟨hv.preimage (act_continuous _ _), ?_⟩, hzv, fun w hw ↦ hV _ hw⟩
  filter_upwards [hv'] with n hn
  intro w hw
  exact mem_preimage.mpr (by rw [commute]; exact hn hw)

/-- Any horizontal translation is still a homeomorphism. -/
def translate (d : ℤ) : Forward ≃ₜ Forward where
  toFun := point ∘ move d ∘ point.symm
  invFun := point ∘ move (-d) ∘ point.symm
  left_inv := fun z ↦ congrArg point (shift_cancel d (point.symm z))
  right_inv := fun z ↦ by
    have h := shift_cancel (-d) (point.symm z)
    rw [neg_neg] at h
    exact congrArg point h
  continuous_toFun := move_cont _
  continuous_invFun := move_cont _

instance : T2Space Forward := by
  constructor
  intro z w h
  let x := point.symm z
  let y := point.symm w
  by_cases e : x.base = y.base
  · have hn : x.label ≠ y.label := fun he ↦ h (point.symm.injective (Space.ext e he))
    obtain ⟨k, hk⟩ := not_forall.mp (mt distinguish hn)
    let a := res k x.label
    refine ⟨_, _, test_open x.base k (· = a), test_open x.base k (· ≠ a), ?_, ?_,
      disjoint_left.mpr fun _ h1 h2 ↦ h2.2 h1.2⟩
    · change x ∈ test x.base k (· = a)
      simp only [test, Set.mem_sdiff, mem_singleton_iff, not_and, not_not, mem_ofPred_eq,
          implies_true, x.fixed, and_self, a]
    change y ∈ test x.base k (· ≠ a)
    rw [e]
    exact ⟨by simp, by rw [y.fixed]; exact Ne.symm hk⟩
  obtain ⟨U, V, hu, hv, hz, hw, hd⟩ := t2_separation e
  exact ⟨_, _, hu.preimage project, hv.preimage project, hz, hw, hd.preimage _⟩

/-- The factorial translations converge to the identity, uniformly in the sense
of compact-open tests. -/
theorem forward_limit :
    let : TopologicalSpace (Forward ≃ₜ Forward) := compactOpenHomeoTopology Forward
    Tendsto (fun n ↦ translate (step n)) atTop (𝓝 (_root_.Homeomorph.refl Forward)) := by
  rw [nhds_induced, tendsto_comap_iff]
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hu hmap
  choose V hv hz hvu using fun z : K ↦ basis.mp hu (point.symm z.val) (hmap z.property)
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun z ↦ point.symm ⁻¹' V z)
    (fun z ↦ basic_open (hv z)) (fun z h ↦ mem_iUnion.mpr ⟨⟨z, h⟩, hz _⟩)
  have he : ∀ᶠ n in atTop, ∀ z ∈ s, MapsTo (move (step n)) (V z) (V z) :=
    (eventually_all_finite s.finite_toSet).mpr fun z _ ↦ (hv z).2
  filter_upwards [he] with n hn
  intro w hw
  obtain ⟨z, hzs, hwz⟩ := mem_iUnion₂.mp (hs hw)
  exact hvu z _ (hn z hzs hwz)

private def right : Set Space := {z | z.base ∉ marks ∧ 0 ≤ z.label.1}

private theorem right_open : IsOpen (point.symm ⁻¹' right) := by
  refine basic_open ⟨free_open fun a ↦ 0 ≤ a.1, Eventually.of_forall fun n z hz ↦ ?_⟩
  refine ⟨hz.1, ?_⟩
  change 0 ≤ (canon z.base (affine 1 (step n, 0) z.label)).1
  rw [free hz.1]
  simpa [affine] using add_nonneg hz.2 (show 0 ≤ step n by unfold step; positivity)

/-- The inverse translations do not converge even at one fixed point. -/
theorem not_compactOpen : ¬ CompactOpenHomeoGroup Forward := by
  intro h
  let : TopologicalSpace (Forward ≃ₜ Forward) := compactOpenHomeoTopology Forward
  have ht := (h.continuous_symm.tendsto _).comp forward_limit
  rw [nhds_induced, tendsto_comap_iff] at ht
  let z := point (chart 0 top)
  have hz : z ∈ point.symm ⁻¹' right := by
    change chart 0 top ∈ right
    simp only [right, marks, mem_insert_iff, mem_singleton_iff, not_or, chart, canon, reduceCtorEq,
        or_self, ↓reduceIte, mem_ofPred_eq, not_false_eq_true, and_self, Prod.fst_zero, Std.le_refl]
  have he := ContinuousMap.tendsto_nhds_compactOpen.mp ht {z} isCompact_singleton _
    right_open (by rintro _ rfl; exact hz)
  obtain ⟨n, hn⟩ := he.exists
  have hn' : move (-step n) (chart 0 top) ∈ right := hn (mem_singleton z)
  rw [motion] at hn'
  have hp : 0 < step n := by unfold step; exact_mod_cast n.factorial_pos
  simp only [right, marks, mem_insert_iff, mem_singleton_iff, not_or, chart, canon, reduceCtorEq,
      or_self, ↓reduceIte, Prod.fst_zero, zero_add, Prod.snd_zero, mem_ofPred_eq,
      not_false_eq_true, and_self, Int.neg_nonneg, not_le.mpr hp, and_false] at hn'

end TopologyByExample.ForwardGrid

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.PolynomialShears
section _Consolidated_006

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
      exact ⟨_, hf.mul hg, by simp only [he, hg', mul_one]⟩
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
    simp only [hm i (by omega), hn i (by omega), mul_zero, add_zero]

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
    simp only [shift, hn i (by omega), mul_zero, add_zero, h])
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
    simp only [not_lt.mpr hi, and_false, ↓reduceIte]⟩
  let d : Space := ⟨fun i ↦ b.coord i - a.coord i, N, fun i hi ↦ by
    simp only [hs i (by omega), hr i (by omega), sub_self]⟩
  have hi (x t) : f (shift x w t) = f x :=
    hm _ _ fun i hi ↦ by simp only [shift, mul_ite, mul_one, mul_zero, show ¬N ≤ i by omega,
        false_and, ↓reduceIte, add_zero, w]
  have hj (x t) : g (shift x w t) = g x :=
    hn _ _ fun i hi ↦ by simp only [shift, mul_ite, mul_one, mul_zero, show ¬N ≤ i by omega,
        false_and, ↓reduceIte, add_zero, w]
  have hl (x t) : k (shift x d t) = k x :=
    hdep _ _ fun i hi ↦ by simp only [shift, hs i (by omega), hr i (by omega), sub_self, mul_zero,
        add_zero, d]
  let F := shear hf.1 w hi
  let G := shear hg.1 w hj
  let K := shear hk.1 d hl
  have hka : k (F a) = 1 := by
    apply hblock
    intro i hin him
    change (shift a w (1 * f a)).coord i = 1
    simp only [shift, hfa, mul_one, mul_ite, mul_zero, hr i (by omega), hin, him, and_self,
        ↓reduceIte, zero_add, w]
  have he : K (F a) = G b := by
    change shift (F a) d (1 * k (F a)) = shift b w (1 * g b)
    rw [hka, hgb]
    change shift (shift a w (1 * f a)) d (1 * 1) = _
    ext i
    simp only [shift, hfa, mul_one, one_mul, d]
    ring
  refine ⟨(F.trans K).trans G.symm, G.symm_apply_eq.mpr he, ?_⟩
  intro x hx
  have hF : F x = x := by
    change shift x w (1 * f x) = x
    ext i
    simp only [shift, hf.2 x hx, mul_zero, zero_mul, add_zero]
  have hG : G x = x := by
    change shift x w (1 * g x) = x
    ext i
    simp only [shift, hg.2 x hx, mul_zero, zero_mul, add_zero]
  have hK : K x = x := by
    change shift x d (1 * k x) = x
    ext i
    simp only [shift, hk.2 x hx, mul_zero, zero_mul, add_zero]
  exact G.symm_apply_eq.mpr (show K (F x) = G x by rw [hF, hG, hK])

/-- The open sets themselves give the required basis. -/
theorem slh : StronglyLocallyHomogeneousSpace Space :=
  ⟨fun _ U hu hx ↦ ⟨U, hu, hx, Subset.rfl, fun _ ha _ hb ↦ move hu ha hb⟩⟩

/-- The first coordinate axis. -/
def line (t : ℝ) : Space := ⟨fun i ↦ if i = 0 then t else 0, 1,
  fun i hi ↦ by simp only [show i ≠ 0 by omega, ↓reduceIte]⟩

/-- A sequence with a perturbation in each odd coordinate. -/
def seq (n : ℕ) : Space := ⟨fun i ↦ if i = 2 * n + 1 then 1 else (line n).coord i,
  2 * n + 2, fun i hi ↦ by
    simp only [show i ≠ 2 * n + 1 by omega, ↓reduceIte, line, show i ≠ 0 by omega]⟩

private theorem distinct : line 0 ≠ line 1 := by
  intro he
  have := congrArg (fun x ↦ x.coord 0) he
  simp only [line, ite_self, ↓reduceIte, zero_ne_one] at this

instance : Nontrivial Space := ⟨_, _, distinct⟩

private theorem Poly.restrict {f : Space → ℝ} (hf : Poly f) :
    ∃ p : Polynomial ℝ, ∀ t, f (line t) = p.eval t := by
  induction hf with
  | const r => exact ⟨Polynomial.C r, fun _ ↦ by simp only [Polynomial.eval_C]⟩
  | coord i =>
    by_cases h : i = 0
    · exact ⟨Polynomial.X, fun _ ↦ by simp only [line, h, ↓reduceIte, Polynomial.eval_X]⟩
    exact ⟨0, fun _ ↦ by simp only [line, h, ↓reduceIte, Polynomial.eval_zero]⟩
  | add _ _ ih ig =>
    obtain ⟨p, hp⟩ := ih
    obtain ⟨q, hq⟩ := ig
    exact ⟨p + q, fun t ↦ by simp only [hp, hq, Polynomial.eval_add]⟩
  | mul _ _ ih ig =>
    obtain ⟨p, hp⟩ := ih
    obtain ⟨q, hq⟩ := ig
    exact ⟨p * q, fun t ↦ by simp only [hp, hq, Polynomial.eval_mul]⟩

/-- All points of the line are limits of the sequence. -/
theorem tendsto_seq (t : ℝ) : Tendsto seq atTop (𝓝 (line t)) := by
  refine tendsto_def.mpr fun U hu ↦ ?_
  obtain ⟨V, hv, ho, ht⟩ := mem_nhds_iff.mp hu
  obtain ⟨f, hf, he⟩ := ho.1 _ ht
  obtain ⟨p, hp⟩ := hf.1.restrict
  have hn : p ≠ 0 := by
    intro h
    rw [hp t, h] at he
    simp only [Polynomial.eval_zero, zero_ne_one] at he
  obtain ⟨N, hN⟩ := hf.1.bound
  have hs : {n : ℕ | p.IsRoot (n : ℝ)}.Finite :=
    (Polynomial.finite_setOfPred_isRoot hn).preimage Nat.cast_injective.injOn
  obtain ⟨m, hm⟩ := hs.bddAbove
  refine eventually_atTop.mpr ⟨max N (m + 1), fun n hn ↦ hv ?_⟩
  by_contra h
  have he' := hf.2 (seq n) h
  rw [hN (seq n) (line n) (fun i hi ↦ by simp only [seq, show i ≠ 2 * n + 1 by omega, ↓reduceIte]),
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
end _Consolidated_006

-- Source: TopologyByExample.Spaces.ShadowCopy
section _Consolidated_007

/-!
# A shadow copy of a space

Let `R` be a connected Hausdorff space with at least continuum many points. Give every point
`r` a shadow `r'`. A set is open when its trace on `R` is open, its trace on the shadows is
cofinite or empty, and with each shadow `r'` it contains `r`. The copy of `R` is open, the
shadows form a closed set carrying the cofinite topology, which is irreducible without a generic
point, so the space is not sober. The closed points are precisely the shadows, and the shadow of
`r` lies in the closure of `r`, so every self-homeomorphism restricts to a self-homeomorphism of
`R` and then fixes the shadows: rigidity passes from `R`. Any injection of the unit interval into
the shadows is continuous, and a path in `R` ending at `r` may jump to `r'` at its end, so an
open set containing a shadow is arc connected; local arc connectedness passes from `R`.

Applied to the component of a vertex of the rigid CW-complex, this gives a locally arc connected
rigid space that is not sober.

The declarations are in the namespace `TopologyByExample.ShadowCopy`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.ShadowCopy

/-- The space `R` together with a shadow of each of its points. -/
inductive Space (R : Type) : Type
  | base (r : R) : Space R
  | shadow (r : R) : Space R

open Space

variable {R : Type}

/-- The copy of `R` is embedded injectively. -/
theorem base_injective : Function.Injective (base : R → Space R) := fun _ _ h ↦ Space.base.inj h

/-- The shadows are pairwise distinct. -/
theorem shadow_injective : Function.Injective (shadow : R → Space R) :=
  fun _ _ h ↦ Space.shadow.inj h

variable [TopologicalSpace R]

/-- The conditions for a set to be open. -/
structure OpenCond (U : Set (Space R)) : Prop where
  /-- The trace on `R` is open. -/
  baseOpen : IsOpen (base ⁻¹' U)
  /-- The trace on the shadows is cofinite if nonempty. -/
  cofinite : (shadow ⁻¹' U).Nonempty → (shadow ⁻¹' U)ᶜ.Finite
  /-- With each shadow the set contains the point. -/
  sub : shadow ⁻¹' U ⊆ base ⁻¹' U

/-- The topology of the shadow space. -/
instance instTopologicalSpace : TopologicalSpace (Space R) where
  IsOpen U := OpenCond U
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp, subset_univ _⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.baseOpen.inter hV.baseOpen, fun ⟨r, hrU, hrV⟩ ↦ ?_,
      inter_subset_inter hU.sub hV.sub⟩
    rw [preimage_inter, compl_inter]
    exact (hU.cofinite ⟨r, hrU⟩).union (hV.cofinite ⟨r, hrV⟩)
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨r, hr⟩ ↦ ?_, fun r hr ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).baseOpen
    · obtain ⟨U, hU, hrU⟩ := mem_sUnion.mp hr
      exact ((hS U hU).cofinite ⟨r, hrU⟩).subset
        (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hU)))
    · obtain ⟨U, hU, hrU⟩ := mem_sUnion.mp hr
      exact ⟨U, hU, (hS U hU).sub hrU⟩

/-- Openness in the shadow space, unfolded. -/
theorem isOpen_iff {U : Set (Space R)} : IsOpen U ↔ OpenCond U := Iff.rfl

/-- The inclusion of `R` is continuous. -/
theorem continuous_base : Continuous (base : R → Space R) :=
  continuous_def.mpr fun _ hU ↦ (isOpen_iff.mp hU).baseOpen

/-- The inclusion of `R` is an open map. -/
theorem isOpenMap_base : IsOpenMap (base : R → Space R) := by
  intro V hV
  have hs : shadow ⁻¹' (base '' V : Set (Space R)) = ∅ := by
    ext r
    simp only [mem_preimage, mem_image, reduceCtorEq, and_false, exists_false, mem_empty_iff_false]
  refine isOpen_iff.mpr ⟨by rwa [preimage_image_eq _ base_injective], fun h ↦ ?_, ?_⟩
  · rw [hs] at h
    exact (not_nonempty_empty h).elim
  · rw [hs]
    exact empty_subset _

/-- The inclusion of `R` is an open embedding. -/
theorem isOpenEmbedding_base : IsOpenEmbedding (base : R → Space R) :=
  .of_continuous_injective_isOpenMap continuous_base base_injective isOpenMap_base

/-- The shadow of a point lies in the closure of the point. -/
theorem mem_closure_base (r : R) : shadow r ∈ closure {(base r : Space R)} := by
  rw [_root_.mem_closure_iff]
  intro U hU hr
  exact ⟨base r, (isOpen_iff.mp hU).sub hr, rfl⟩

/-- The points of the copy of `R` are not closed. -/
theorem not_isClosed_base (r : R) : ¬ IsClosed {(base r : Space R)} := by
  intro h
  have := mem_closure_base r
  rw [h.closure_eq] at this
  simp only [mem_singleton_iff, reduceCtorEq] at this

/-- Shadows are closed points. -/
theorem isClosed_shadow (r : R) : IsClosed {(shadow r : Space R)} := by
  rw [← isOpen_compl_iff]
  refine isOpen_iff.mpr ⟨?_, fun _ ↦ ?_, ?_⟩
  · have : base ⁻¹' ({shadow r}ᶜ : Set (Space R)) = Set.univ := by
      ext x
      simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, reduceCtorEq,
          not_false_eq_true, mem_univ]
    rw [this]
    exact isOpen_univ
  · have : (shadow ⁻¹' ({shadow r}ᶜ : Set (Space R)))ᶜ = {r} := by
      ext x
      simp only [preimage_compl, compl_compl, mem_preimage, mem_singleton_iff, shadow.injEq]
    rw [this]
    exact finite_singleton r
  · intro x _
    simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, reduceCtorEq,
        not_false_eq_true]

/-- The set of shadows is closed. -/
theorem isClosed_range_shadow : IsClosed (range (shadow : R → Space R)) := by
  have : (range (shadow : R → Space R))ᶜ = base '' Set.univ := by
    ext z
    cases z <;> simp
  rw [← isOpen_compl_iff, this]
  exact isOpenMap_base _ isOpen_univ

/-- In a `T₁` base, a shadow lies only in the closure of its own point. -/
theorem eq_of_mem_closure_base [T1Space R] {r t : R}
    (h : shadow t ∈ closure {(base r : Space R)}) : t = r := by
  by_contra htr
  let N : Set (Space R) := {base r, shadow r}ᶜ
  have hN : IsOpen N := by
    refine isOpen_iff.mpr ⟨?_, fun _ ↦ ?_, ?_⟩
    · have : base ⁻¹' N = {r}ᶜ := by
        ext x
        simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_insert_iff, base.injEq,
            mem_singleton_iff, reduceCtorEq, or_false, N]
      rw [this]
      exact isOpen_compl_singleton
    · have : (shadow ⁻¹' N)ᶜ = {r} := by
        ext x
        simp [N]
      rw [this]
      exact finite_singleton r
    · intro x hx
      simpa [N] using hx
  obtain ⟨z, hzN, hz⟩ := _root_.mem_closure_iff.mp h N hN (by simp [N, htr])
  rw [mem_singleton_iff] at hz
  subst hz
  exact hzN (Or.inl rfl)

/-- An infinite base gives a shadow space that is not quasi-sober. -/
theorem not_quasiSober [Infinite R] : ¬ QuasiSober (Space R) := by
  intro h
  have hirr : IsIrreducible (range (shadow : R → Space R)) := by
    refine ⟨range_nonempty _, fun u v hu hv ⟨_, ⟨a, rfl⟩, ha⟩ ⟨_, ⟨b, rfl⟩, hb⟩ ↦ ?_⟩
    have hfu := (isOpen_iff.mp hu).cofinite ⟨a, ha⟩
    have hfv := (isOpen_iff.mp hv).cofinite ⟨b, hb⟩
    obtain ⟨c, hc⟩ := (hfu.union hfv).infinite_compl.nonempty
    simp only [compl_union, compl_compl, mem_inter_iff, mem_preimage] at hc
    exact ⟨shadow c, ⟨c, rfl⟩, hc⟩
  obtain ⟨x, hx⟩ := h.sober hirr isClosed_range_shadow
  have hxS : x ∈ range (shadow : R → Space R) := hx.def ▸ subset_closure rfl
  obtain ⟨r, rfl⟩ := hxS
  have h1 := hx.def
  rw [(isClosed_shadow r).closure_eq] at h1
  obtain ⟨t, ht⟩ := exists_ne r
  have : shadow t ∈ ({shadow r} : Set (Space R)) := h1 ▸ mem_range_self t
  exact ht (shadow_injective this)

/-- Rigidity passes from a `T₁` base to its shadow space. -/
theorem rigidSpace [T1Space R] [RigidSpace R] : RigidSpace (Space R) := by
  have hclosed : ∀ (h : Space R ≃ₜ Space R) z, IsClosed {h z} ↔ IsClosed {z} := by
    intro h z
    rw [← image_singleton, h.isClosed_image]
  have hbase : ∀ (h : Space R ≃ₜ Space R) r, ∃ t, h (base r) = base t := by
    intro h r
    cases hh : h (base r) with
    | base t => exact ⟨t, rfl⟩
    | shadow t =>
      have := (hclosed h (base r)).mp (hh ▸ isClosed_shadow t)
      exact (not_isClosed_base r this).elim
  refine ⟨fun h ↦ ?_⟩
  choose g hg using hbase h
  choose g' hg' using hbase h.symm
  have hgc : Continuous g := by
    rw [isOpenEmbedding_base.isInducing.continuous_iff]
    have : (base ∘ g) = h ∘ base := funext fun r ↦ (hg r).symm
    rw [this]
    exact h.continuous.comp continuous_base
  have hgc' : Continuous g' := by
    rw [isOpenEmbedding_base.isInducing.continuous_iff]
    have : (base ∘ g') = h.symm ∘ base := funext fun r ↦ (hg' r).symm
    rw [this]
    exact h.symm.continuous.comp continuous_base
  let e : R ≃ₜ R :=
    { toFun := g
      invFun := g'
      left_inv := fun r ↦ base_injective (by rw [← hg', ← hg, h.symm_apply_apply])
      right_inv := fun r ↦ base_injective (by rw [← hg, ← hg', h.apply_symm_apply])
      continuous_toFun := hgc
      continuous_invFun := hgc' }
  have he : e = Homeomorph.refl R := RigidSpace.out e
  have hb : ∀ r, h (base r) = base r := fun r ↦ by
    rw [hg r]
    exact congrArg base (congrArg (fun f : R ≃ₜ R ↦ f r) he)
  ext z
  cases z with
  | base r => exact hb r
  | shadow r =>
    obtain ⟨t, ht⟩ : ∃ t, h (shadow r) = shadow t := by
      cases hh : h (shadow r) with
      | shadow t => exact ⟨t, rfl⟩
      | base t =>
        have := (hclosed h (shadow r)).mpr (isClosed_shadow r)
        rw [hh] at this
        exact (not_isClosed_base t this).elim
    have hmem : h (shadow r) ∈ closure {(base r : Space R)} := by
      have := mem_image_of_mem h (mem_closure_base r)
      rw [h.image_closure, image_singleton, hb r] at this
      exact this
    rw [ht] at hmem ⊢
    rw [eq_of_mem_closure_base hmem]
    rfl

/-! ### Paths -/

/-- An injective map of the unit interval into `R`, composed with the shadow map, is
continuous. -/
theorem continuous_shadow_comp {φ : unitInterval → R} (hφ : Function.Injective φ) :
    Continuous fun t ↦ (shadow (φ t) : Space R) := by
  rw [continuous_def]
  intro N hN
  by_cases hne : (shadow ⁻¹' N).Nonempty
  · have hfin := (isOpen_iff.mp hN).cofinite hne
    rw [← isClosed_compl_iff]
    exact (hfin.preimage hφ.injOn).isClosed
  · rw [not_nonempty_iff_eq_empty] at hne
    have : (fun t ↦ (shadow (φ t) : Space R)) ⁻¹' N = φ ⁻¹' (shadow ⁻¹' N) := rfl
    rw [this, hne, preimage_empty]
    exact isOpen_empty

/-- The path along shadows given by an injective map with prescribed endpoints. -/
def shadowPath {s t : R} (φ : unitInterval → R) (hφ : Function.Injective φ) (h0 : φ 0 = s)
    (h1 : φ 1 = t) : Path (shadow s : Space R) (shadow t) where
  toFun u := shadow (φ u)
  continuous_toFun := continuous_shadow_comp hφ
  source' := by simp only [h0]
  target' := by simp only [h1]

/-- The endpoints of the unit interval are distinct. -/
theorem zero_ne_one' : (0 : unitInterval) ≠ 1 := fun h ↦ by
  simpa only [Icc.coe_zero, Icc.coe_one, zero_ne_one] using congrArg Subtype.val h

open scoped Classical in
/-- A path in `R` which jumps at its end to the shadow of its endpoint. -/
noncomputable def jump {r s : R} (α : Path r s) : Path (base r : Space R) (shadow s) where
  toFun u := if u = 1 then shadow s else base (α u)
  continuous_toFun := by
    refine continuous_iff_continuousAt.mpr fun u ↦ ?_
    by_cases hu : u = 1
    · subst hu
      rw [ContinuousAt, tendsto_nhds]
      intro N hN hsN
      simp only [↓reduceIte] at hsN
      have hb : base ⁻¹' N ∈ 𝓝 s :=
        (isOpen_iff.mp hN).baseOpen.mem_nhds ((isOpen_iff.mp hN).sub hsN)
      have := α.continuous.continuousAt (x := 1) |>.preimage_mem_nhds (by rwa [α.target])
      filter_upwards [this] with v hv
      by_cases hv1 : v = 1
      · simp only [mem_preimage, hv1, ↓reduceIte]
        exact hsN
      · simp only [mem_preimage, hv1, ↓reduceIte]
        exact hv
    · have hev : (fun v : unitInterval ↦ (base (α v) : Space R)) =ᶠ[𝓝 u]
          fun v ↦ if v = 1 then shadow s else base (α v) := by
        filter_upwards [isOpen_compl_singleton.mem_nhds hu] with v hv
        have hv' : v ≠ 1 := hv
        simp only [hv', ↓reduceIte]
      exact (continuous_base.comp α.continuous).continuousAt.congr hev
  source' := by simp only [zero_ne_one', ↓reduceIte, α.source]
  target' := by simp only [↓reduceIte]

/-- Before its end, the jump path follows the original path. -/
theorem jump_apply_of_ne {r s : R} (α : Path r s) {u : unitInterval} (hu : u ≠ 1) :
    jump α u = base (α u) := by
  classical
  change (if u = 1 then shadow s else base (α u)) = _
  simp only [hu, ↓reduceIte]

/-- Each value of the jump path is the final shadow or a point of the original path. -/
theorem jump_eq {r s : R} (α : Path r s) (u : unitInterval) :
    jump α u = shadow s ∨ (u ≠ 1 ∧ jump α u = base (α u)) := by
  by_cases hu : u = 1
  · left
    rw [hu]
    exact (jump α).target
  · exact Or.inr ⟨hu, jump_apply_of_ne α hu⟩

/-- The jump path of an injective path is injective. -/
theorem jump_injective {r s : R} {α : Path r s} (hα : Function.Injective α) :
    Function.Injective (jump α) := by
  intro u v huv
  rcases jump_eq α u with hu | ⟨hu1, hu⟩ <;> rcases jump_eq α v with hv | ⟨hv1, hv⟩
  · by_contra hne
    rcases jump_eq α u with h | ⟨hu1, _⟩
    · rcases jump_eq α v with h' | ⟨hv1, h'⟩
      · by_cases hu1 : u = 1
        · by_cases hv1 : v = 1
          · exact hne (hu1.trans hv1.symm)
          · rw [jump_apply_of_ne α hv1] at hv
            exact nomatch hv
        · rw [jump_apply_of_ne α hu1] at hu
          exact nomatch hu
      · rw [h'] at hv
        exact nomatch hv
    · rw [jump_apply_of_ne α hu1] at hu
      exact nomatch hu
  · rw [hu, hv] at huv
    exact nomatch huv
  · rw [hu, hv] at huv
    exact nomatch huv
  · rw [hu, hv] at huv
    exact hα (base_injective huv)

/-- Concatenating injective paths whose ranges meet only at the junction. -/
theorem injective_trans' {X : Type*} [TopologicalSpace X] {x y z : X} (γ : Path x y)
    (δ : Path y z) (hγ : Function.Injective γ) (hδ : Function.Injective δ)
    (h : ∀ s t, γ s = δ t → γ s = y) : Function.Injective (γ.trans δ) := by
  refine InjectivePathConcat.injective_trans γ δ hγ hδ fun s t hst ↦ ⟨?_, ?_⟩
  · exact hγ ((h s t hst).trans γ.target.symm)
  · exact hδ ((hst.symm.trans (h s t hst)).trans δ.source.symm)

omit [TopologicalSpace R] in
/-- Distinct points of a cofinite set of shadows are joined by an injective map of the unit
interval into that set. -/
theorem exists_injective_map [Infinite R] (hR : 𝔠 ≤ #R) {T : Set R} (hT : Tᶜ.Finite) {s t : R}
    (hs : s ∈ T) (ht : t ∈ T) (hst : s ≠ t) :
    ∃ φ : unitInterval → R, Function.Injective φ ∧ φ 0 = s ∧ φ 1 = t ∧ ∀ u, φ u ∈ T := by
  classical
  let T₀ : Set R := T \ {s, t}
  have hT₀ : #T₀ = #R := by
    have hfin : (T₀ᶜ).Finite := by
      have : T₀ᶜ = Tᶜ ∪ {s, t} := by
        ext x
        simp only [T₀, mem_compl_iff, Set.mem_sdiff, mem_insert_iff, mem_singleton_iff, mem_union]
        tauto
      rw [this]
      exact hT.union (toFinite _)
    rw [← compl_compl T₀]
    exact mk_compl_of_infinite _ (hfin.lt_aleph0.trans_le (aleph0_le_mk R))
  have hI : #unitInterval = 𝔠 := mk_Icc_real zero_lt_one
  obtain ⟨e⟩ : Nonempty (unitInterval ↪ T₀) := by
    rw [← Cardinal.le_def, hI, hT₀]
    exact hR
  refine ⟨fun u ↦ if u = 0 then s else if u = 1 then t else (e u : R), ?_, by simp, ?_, ?_⟩
  · intro u v huv
    have he : ∀ w : unitInterval, (e w : R) ≠ s ∧ (e w : R) ≠ t := fun w ↦ by
      have := (e w).property
      simp only [T₀, Set.mem_sdiff, mem_insert_iff, mem_singleton_iff, not_or] at this
      exact this.right
    simp only at huv
    split_ifs at huv
    all_goals first
      | (subst_vars; rfl)
      | exact (hst huv).elim
      | exact (hst huv.symm).elim
      | exact ((he _).left huv.symm).elim
      | exact ((he _).left huv).elim
      | exact ((he _).right huv.symm).elim
      | exact ((he _).right huv).elim
      | exact e.injective (Subtype.ext huv)
  · simp only [zero_ne_one'.symm, ↓reduceIte]
  · intro u
    dsimp only
    split_ifs
    · exact hs
    · exact ht
    · exact (e u).property.left

/-- In a connected `T₁` space with two points, nonempty open sets are infinite. -/
theorem infinite_of_isOpen [T1Space R] [PreconnectedSpace R] [Nontrivial R] {C : Set R}
    (hC : IsOpen C) (hne : C.Nonempty) : C.Infinite := by
  intro hfin
  obtain ⟨x, hx⟩ := hne
  have hxo : IsOpen ({x} : Set R) := by
    have : ({x} : Set R) = C \ (C \ {x}) := by
      ext y
      simp only [mem_singleton_iff, Set.mem_sdiff, not_and, not_not]
      constructor
      · rintro rfl
        exact ⟨hx, fun _ ↦ rfl⟩
      · rintro ⟨hy, h⟩
        exact h hy
    rw [this]
    exact hC.sdiff (hfin.subset sdiff_subset).isClosed
  rcases isClopen_iff.mp ⟨isClosed_singleton, hxo⟩ with h | h
  · exact (singleton_nonempty x).ne_empty h
  · obtain ⟨y, hy⟩ := exists_ne x
    have : y ∈ ({x} : Set R) := h ▸ mem_univ y
    exact hy this

/-- Distinct points of a path-connected set in a Hausdorff space are joined by an injective path
inside it. -/
theorem exists_arc [T2Space R] {C : Set R} (hC : IsPathConnected C) {r s : R} (hr : r ∈ C)
    (hs : s ∈ C) (hrs : r ≠ s) : ∃ α : Path r s, Function.Injective α ∧ ∀ u, α u ∈ C := by
  have : PathConnectedSpace C := isPathConnected_iff_pathConnectedSpace.mp hC
  have : InjectivelyPathConnectedSpace C := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path (⟨r, hr⟩ : C) ⟨s, hs⟩
    fun h ↦ hrs (congrArg Subtype.val h)
  exact ⟨p.map continuous_subtypeVal, Subtype.val_injective.comp hp, fun u ↦ (p u).property⟩

section Arcs

variable [T2Space R] [LocallyArcConnectedSpace R] [PreconnectedSpace R] [Nontrivial R]
  [Infinite R] (hR : 𝔠 ≤ #R) {U : Set (Space R)} (hU : IsOpen U)
include hR hU

omit [Infinite R] hR in
/-- From a point of the copy of `R` in an open set containing shadows, an injective path inside
the set reaches a shadow avoiding a given point, through the path component of the point. -/
theorem exists_jump (hne : (shadow ⁻¹' U).Nonempty) {r : R} (hr : base r ∈ U) (b : R) :
    ∃ s, s ∈ shadow ⁻¹' U ∧ s ≠ b ∧ ∃ γ : Path (base r : Space R) (shadow s),
      Function.Injective γ ∧ ∀ u, (γ u ∈ U ∧
        (γ u = shadow s ∨ ∃ x ∈ pathComponentIn (base ⁻¹' U) r, γ u = base x)) := by
  have hO := (isOpen_iff.mp hU).baseOpen
  have hT := (isOpen_iff.mp hU).cofinite hne
  let C := pathComponentIn (base ⁻¹' U) r
  have hCo : IsOpen C := hO.pathComponentIn r
  have hrC : r ∈ C := mem_pathComponentIn_self hr
  have hCinf : C.Infinite := infinite_of_isOpen hCo ⟨r, hrC⟩
  obtain ⟨s, hs⟩ := (hCinf.sdiff (hT.union (toFinite {r, b}))).nonempty
  simp only [Set.mem_sdiff, mem_union, mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or,
    not_not] at hs
  obtain ⟨hsC, hsT, hsr, hsb⟩ := hs
  obtain ⟨α, hα, hαC⟩ :=
    exists_arc (isPathConnected_pathComponentIn (show r ∈ base ⁻¹' U from hr)) hrC hsC
      fun h ↦ hsr h.symm
  refine ⟨s, hsT, hsb, jump α, jump_injective hα, fun u ↦ ?_⟩
  rcases jump_eq α u with h | ⟨_, h⟩
  · rw [h]
    exact ⟨hsT, Or.inl rfl⟩
  · rw [h]
    exact ⟨mem_preimage.mp (pathComponentIn_subset (hαC u)), Or.inr ⟨α u, hαC u, rfl⟩⟩

/-- An open set containing a shadow is injectively path connected. -/
theorem injectivelyPathConnectedSpace_of_open (hne : (shadow ⁻¹' U).Nonempty) :
    InjectivelyPathConnectedSpace U := by
  have hT := (isOpen_iff.mp hU).cofinite hne
  refine ⟨fun x y hxy ↦ ?_⟩
  suffices h : ∃ γ : Path (x : Space R) y, Function.Injective γ ∧ ∀ u, γ u ∈ U by
    obtain ⟨γ, hγ, hγU⟩ := h
    exact ⟨InjectivePathConcat.toSub γ hγU, InjectivePathConcat.toSub_injective hγU hγ⟩
  have hxy' : (x : Space R) ≠ y := fun h ↦ hxy (Subtype.ext h)
  obtain ⟨x, hx⟩ := x
  obtain ⟨y, hy⟩ := y
  simp only at hxy' ⊢
  -- shadows to shadows
  have hsh : ∀ a b, a ∈ shadow ⁻¹' U → b ∈ shadow ⁻¹' U → a ≠ b →
      ∃ γ : Path (shadow a : Space R) (shadow b), Function.Injective γ ∧
        ∀ u, γ u ∈ U ∧ ∃ c, γ u = shadow c := by
    intro a b ha hb hab
    obtain ⟨φ, hφ, h0, h1, hφT⟩ := exists_injective_map hR hT ha hb hab
    exact ⟨shadowPath φ hφ h0 h1, fun u v h ↦ hφ (shadow_injective h),
      fun u ↦ ⟨hφT u, φ u, rfl⟩⟩
  -- a base point to a shadow
  have hbs : ∀ r b, base r ∈ U → b ∈ shadow ⁻¹' U →
      ∃ γ : Path (base r : Space R) (shadow b), Function.Injective γ ∧ ∀ u, γ u ∈ U ∧
        (∀ c, γ u = shadow c → c ∈ shadow ⁻¹' U) ∧
        (∀ c, γ u = base c → c ∈ pathComponentIn (base ⁻¹' U) r) := by
    intro r b hr hb
    obtain ⟨s, hsT, hsb, γ, hγ, hγU⟩ := exists_jump hU hne hr b
    obtain ⟨δ, hδ, hδU⟩ := hsh s b hsT hb hsb
    refine ⟨γ.trans δ, injective_trans' γ δ hγ hδ fun u v h ↦ ?_, fun u ↦ ?_⟩
    · rcases (hγU u).right with h' | ⟨z, _, h'⟩
      · exact h'
      · obtain ⟨c, hc⟩ := (hδU v).right
        rw [h', hc] at h
        exact nomatch h
    · rw [Path.trans_apply]
      split_ifs
      · refine ⟨(hγU _).left, fun c hc ↦ ?_, fun c hc ↦ ?_⟩
        · rcases (hγU _).right with h' | ⟨z, _, h'⟩
          · rw [h'] at hc
            rw [← shadow_injective hc]
            exact hsT
          · rw [h'] at hc
            exact nomatch hc
        · rcases (hγU _).right with h' | ⟨z, hz, h'⟩
          · rw [h'] at hc
            exact nomatch hc
          · rw [h'] at hc
            rw [← base_injective hc]
            exact hz
      · refine ⟨(hδU _).left, fun c hc ↦ ?_, fun c hc ↦ ?_⟩
        · change shadow c ∈ U
          rw [← hc]
          exact (hδU _).left
        · obtain ⟨c', hc'⟩ := (hδU _).right
          rw [hc'] at hc
          exact nomatch hc
  cases x with
  | shadow a =>
    cases y with
    | shadow b =>
      obtain ⟨γ, hγ, hγU⟩ := hsh a b hx hy fun h ↦ hxy' (h ▸ rfl)
      exact ⟨γ, hγ, fun u ↦ (hγU u).left⟩
    | base r =>
      obtain ⟨γ, hγ, hγU⟩ := hbs r a hy hx
      refine ⟨γ.symm, hγ.comp unitInterval.symm_bijective.injective, fun u ↦ (hγU _).left⟩
  | base r =>
    cases y with
    | shadow b =>
      obtain ⟨γ, hγ, hγU⟩ := hbs r b hx hy
      exact ⟨γ, hγ, fun u ↦ (hγU u).left⟩
    | base t =>
      have hrt : r ≠ t := fun h ↦ hxy' (h ▸ rfl)
      by_cases hC : t ∈ pathComponentIn (base ⁻¹' U) r
      · obtain ⟨α, hα, hαC⟩ := exists_arc
          (isPathConnected_pathComponentIn (show r ∈ base ⁻¹' U from hx))
          (mem_pathComponentIn_self (show r ∈ base ⁻¹' U from hx)) hC hrt
        exact ⟨α.map continuous_base, base_injective.comp hα,
          fun u ↦ mem_preimage.mp (pathComponentIn_subset (F := base ⁻¹' U) (hαC u))⟩
      · obtain ⟨s₁, hs₁T, -, γ₁, hγ₁, hγ₁U⟩ := exists_jump hU hne hx r
        obtain ⟨s₂, hs₂T, hs₂, γ₂, hγ₂, hγ₂U⟩ := exists_jump hU hne hy s₁
        obtain ⟨δ, hδ, hδU⟩ := hsh s₁ s₂ hs₁T hs₂T (Ne.symm hs₂)
        have hγ₂s : ∀ v c, γ₂ v = shadow c → c = s₂ := by
          intro v c h
          rcases (hγ₂U v).right with h' | ⟨z, _, h'⟩
          · rw [h'] at h
            exact (shadow_injective h).symm
          · rw [h'] at h
            exact nomatch h
        let ρ := δ.trans γ₂.symm
        have hρ : Function.Injective ρ := by
          refine injective_trans' δ γ₂.symm hδ (hγ₂.comp unitInterval.symm_bijective.injective)
            fun u v h ↦ ?_
          obtain ⟨c, hc⟩ := (hδU u).right
          rw [hc] at h ⊢
          rw [hγ₂s _ c h.symm]
        have hρv : ∀ u, ρ u ∈ U ∧ ((∃ c, ρ u = shadow c) ∨
            ∃ c ∈ pathComponentIn (base ⁻¹' U) t, ρ u = base c) := by
          intro u
          simp only [ρ, Path.trans_apply]
          split_ifs
          · exact ⟨(hδU _).left, Or.inl (hδU _).right⟩
          · refine ⟨(hγ₂U _).left, ?_⟩
            rcases (hγ₂U _).right with h' | ⟨z, hz, h'⟩
            · exact Or.inl ⟨s₂, h'⟩
            · exact Or.inr ⟨z, hz, h'⟩
        refine ⟨γ₁.trans ρ, injective_trans' γ₁ ρ hγ₁ hρ fun u v h ↦ ?_, fun u ↦ ?_⟩
        · rcases (hγ₁U u).right with h' | ⟨c, hc₁, h'⟩
          · exact h'
          · exfalso
            rw [h'] at h
            rcases (hρv v).right with ⟨c', hc'⟩ | ⟨c', hc₂, hc'⟩
            · rw [hc'] at h
              exact nomatch h
            · rw [hc'] at h
              obtain rfl := base_injective h
              apply hC
              rw [← pathComponentIn_congr hc₁, pathComponentIn_congr hc₂]
              exact mem_pathComponentIn_self hy
        · rw [Path.trans_apply]
          split_ifs
          · exact (hγ₁U _).left
          · exact (hρv _).left

end Arcs

/-- The shadow space of a connected, locally injectively path connected Hausdorff space with at
least continuum many points is locally injectively path connected. -/
theorem locallyArcConnectedSpace [T2Space R] [LocallyArcConnectedSpace R] [PreconnectedSpace R]
    [Nontrivial R] [Infinite R] (hR : 𝔠 ≤ #R) : LocallyInjectivelyPathConnectedSpace (Space R) := by
  refine ⟨fun z U hU hz ↦ ?_⟩
  cases z with
  | base r =>
    exact LocallyInjectivelyPathConnectedSpace.exists_open_image isOpenEmbedding_base r hU hz
  | shadow s => exact ⟨U, hU, hz, subset_rfl, injectivelyPathConnectedSpace_of_open hR hU ⟨s, hz⟩⟩

end TopologyByExample.ShadowCopy

end
end _Consolidated_007

-- Source: TopologyByExample.Spaces.SymmetricRows
section _Consolidated_008

/-!
# Symmetric rows without point-finite refinements

The symmetric relations have two kinds of off-diagonal links. Openness
at the start of a row forces propagation along both kinds, and a single
choice of function realizes this propagation simultaneously in every row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.SymmetricRows

/-- Row origins, intermediate points and choices across all rows. -/
inductive Space
  | origin (i : ℕ)
  | node (i k : ℕ)
  | choice (f : ℕ → ℕ × ℕ)

open Space

instance : Nontrivial Space := ⟨origin 0, origin 1, by simp⟩

/-- The off-diagonal links remaining at a given level. -/
def linked (n : ℕ) : Space → Space → Prop
  | origin i, node j k | node j k, origin i => i = j ∧ n ≤ k
  | node i k, choice f | choice f, node i k => (f i).1 = k ∧ n ≤ (f i).2
  | _, _ => False

/-- Each point together with all its neighbours. -/
def ball (n : ℕ) (x : Space) := {y | x = y ∨ linked n x y}

private theorem symm (n x y) (h : y ∈ ball n x) : x ∈ ball n y := by
  rcases h with rfl | h
  · exact Or.inl rfl
  right
  cases x <;> cases y <;> exact h

private theorem mono (x) : Antitone fun n ↦ ball n x := by
  intro n m h y hy
  exact hy.imp_right fun h' ↦ by
    cases x <;> cases y <;> simp only [linked] at h' ⊢ <;> exact ⟨h'.1, h.trans h'.2⟩

private theorem sep (x y) (h : ∀ n, y ∈ ball n x) : x = y := by
  by_contra he
  have hh (n) := (h n).resolve_left he
  cases x <;> cases y <;> simp only [linked] at hh <;> first
    | exact hh 0
    | exact (Nat.not_succ_le_self _ (hh _).2).elim

instance : TopologicalSpace Space where
  IsOpen S := ∀ x ∈ S, ∃ n, ball n x ⊆ S
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U V hu hv := by
    intro x hx
    obtain ⟨n, hn⟩ := hu x hx.1
    obtain ⟨m, hm⟩ := hv x hx.2
    exact ⟨max n m, subset_inter ((mono x (le_max_left n m)).trans hn)
      ((mono x (le_max_right n m)).trans hm)⟩
  isOpen_sUnion S hs := by
    intro x hx
    obtain ⟨V, hv, hx⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := hs V hv x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hv)⟩

instance : Develop.Symmetrizable Space :=
  ⟨ball, fun _ _ ↦ Or.inl rfl, symm, mono, sep, fun _ ↦ Iff.rfl⟩

/-- The set omitting every origin except that of row i. -/
def patch (i : ℕ) : Set Space := {x | ∀ j, x = origin j → j = i}

private theorem op (i) : IsOpen (patch i) := by
  rintro (j | ⟨j, k⟩ | f) h
  · refine ⟨0, ?_⟩
    rintro _ hv m rfl
    exact h m (hv.resolve_right (by simp only [linked, not_false_eq_true]))
  · refine ⟨k+1, ?_⟩
    rintro _ hv m rfl
    simp only [ball, linked, Order.add_one_le_iff, mem_ofPred_eq, reduceCtorEq, lt_self_iff_false,
        and_false, or_self] at hv
  refine ⟨0, ?_⟩
  rintro _ hv m rfl
  simp only [ball, linked, zero_le, and_true, mem_ofPred_eq, reduceCtorEq, or_self] at hv

private theorem cover : ⋃₀ range patch = univ := by
  apply eq_univ_of_forall
  rintro (i | _ | _)
  · exact mem_sUnion.mpr ⟨_, mem_range_self i, by simp [patch]⟩
  · exact mem_sUnion.mpr ⟨_, mem_range_self 0, by simp [patch]⟩
  exact mem_sUnion.mpr ⟨_, mem_range_self 0, by simp [patch]⟩

/-- Open sets containing the respective origins have a common choice point. -/
theorem common (V : ℕ → Set Space) (ho : ∀ i, IsOpen (V i)) (hv : ∀ i, origin i ∈ V i) :
    ∃ f, ∀ i, choice f ∈ V i := by
  choose k hk using fun i ↦ ho i _ (hv i)
  have hn (i) : node i (k i) ∈ V i := hk i (Or.inr ⟨rfl, le_rfl⟩)
  choose l hl using fun i ↦ ho i _ (hn i)
  exact ⟨fun i ↦ (k i, l i), fun i ↦ hl i (Or.inr ⟨rfl, le_rfl⟩)⟩

/-- The countable patch cover has no point-finite open refinement. -/
theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace Space := by
  intro h
  obtain ⟨V, hv, hc, hp, hr⟩ := h.pointFinite_refinement _ (countable_range patch)
    (forall_mem_range.mpr op) cover
  choose W hw hx using fun i ↦ mem_sUnion.mp
    (hc.symm ▸ mem_univ (origin i) : origin i ∈ ⋃₀ V)
  obtain ⟨f, hf⟩ := common W (fun i ↦ hv _ (hw i)) hx
  let g (i) : V := ⟨W i, hw i⟩
  have hi : Function.Injective g := by
    intro i j h
    have e : W i = W j := congrArg Subtype.val h
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := hr _ (hw j)
    exact (hs (e ▸ hx i : origin i ∈ W j) i rfl).trans (hs (hx j) j rfl).symm
  exact infinite_range_of_injective hi
    ((hp (choice f)).subset (range_subset_iff.mpr hf))

end TopologyByExample.SymmetricRows

end
end _Consolidated_008

-- Source: TopologyByExample.Spaces.ThreeColourMaps
section _Consolidated_009

/-!
# Continuous self-maps of the three-colour graph

Cofinite convergence gives an eventual output type on each residue class.
The short and long edges force these types to be different, all vertices,
and in the original cyclic order. The index distances then force a shift.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ThreeColourGraph

open Space

private def ht : Space → ℕ
  | vertex k | edge k _ => k
  | limit => 0

private def lab : Space → ℕ
  | vertex k => k % 3
  | edge _ _ => 3
  | limit => 4

private def linked (x y : Space) := ∃ z, x ∈ down z ∧ y ∈ down z

private theorem limits {x : Space} (h : linked limit x) : x = limit := by
  obtain ⟨z, hz, hx⟩ := h
  cases z <;> simp_all [down]

private theorem bounds {x y : Space} (h : x ∈ down y) :
    ht y ≤ ht x ∧ ht x ≤ ht y + 4 := by
  cases y with
  | vertex k => simp [down] at h; simp [h]
  | limit => simp [down] at h; simp [h]
  | edge k b =>
    simp only [down, mem_insert_iff, mem_singleton_iff] at h
    rcases h with rfl|rfl|rfl <;> cases b <;> simp [ht, target]; omega

private theorem same_label {x y : Space} (h : linked x y) (e : lab x = lab y) : x = y := by
  obtain ⟨z, hx, hy⟩ := h
  cases z with
  | vertex k => simp_all only [down, mem_singleton_iff]
  | limit => simp_all only [down, mem_singleton_iff]
  | edge k b =>
    simp only [down, mem_insert_iff, mem_singleton_iff] at hx hy
    rcases hx with rfl|rfl|rfl <;> rcases hy with rfl|rfl|rfl <;>
      first | rfl | (cases b <;> simp [lab, target] at e <;> omega)

private theorem below_edge {x : Space} {k : ℕ} {b : Bool} (h : edge k b ∈ down x) :
    x = edge k b := by
  cases x <;> simp_all [down, eq_comm, and_comm]

private theorem edge_of_vertices {x : Space} {m n : ℕ} (hm : vertex m ∈ down x)
    (hn : vertex n ∈ down x) (he : m < n) : ∃ b, x = edge m b ∧ target m b = n := by
  cases x with
  | vertex k => simp only [down, mem_singleton_iff, vertex.injEq] at hm hn; omega
  | limit => simp only [down, mem_singleton_iff, reduceCtorEq] at hm
  | edge k b =>
    simp only [down, mem_insert_iff, mem_singleton_iff, vertex.injEq, false_or,
      reduceCtorEq] at hm hn
    exact ⟨b, by simp only [edge.injEq, and_true]; unfold target at *; omega⟩

private theorem unique_edge {x y : Space} {a b : ℕ} (h : a ≠ b)
    (hxa : vertex a ∈ down x) (hxb : vertex b ∈ down x)
    (hya : vertex a ∈ down y) (hyb : vertex b ∈ down y) : x = y := by
  have aux {m n : ℕ} (h : m < n) {x y : Space}
      (hx : vertex m ∈ down x) (hx' : vertex n ∈ down x)
      (hy : vertex m ∈ down y) (hy' : vertex n ∈ down y) : x = y := by
    obtain ⟨u, rfl, hu⟩ := edge_of_vertices hx hx' h
    obtain ⟨v, rfl, hv⟩ := edge_of_vertices hy hy' h
    cases u <;> cases v <;> simp_all [target]
  rcases lt_or_gt_of_ne h with h|h
  · exact aux h hxa hxb hya hyb
  exact aux h hxb hxa hyb hya

variable (f : C(Space, Space))

private theorem incident (k : ℕ) (b : Bool) :
    f (vertex k) ∈ down (f (edge k b)) ∧
      f (vertex (target k b)) ∈ down (f (edge k b)) :=
  ⟨monotone f.continuous (by simp [down]), monotone f.continuous (by simp [down])⟩

private theorem short (k : ℕ) : linked (f (vertex k)) (f (vertex (k + 1))) := by
  exact ⟨_, incident f k false⟩

private theorem long (k : ℕ) : linked (f (vertex k)) (f (vertex (k + 4))) := by
  exact ⟨_, incident f k true⟩

private theorem bounded (M : ℕ) (h : ∀ k, ht (f (vertex k)) ≤ M) : (range f).Finite := by
  let T := Iic M
  let B := (vertex '' T) ∪ (fun p : ℕ × Bool ↦ edge p.1 p.2) '' (T ×ˢ univ)
  have hb : B.Finite := ((finite_Iic _).image _).union
    (((finite_Iic _).prod (finite_univ (α := Bool))).image _)
  have aux (x : Space) (hx : ht x ≤ M) : x ∈ insert limit B := by
    cases x with
    | vertex k => exact Or.inr (Or.inl (mem_image_of_mem _ hx))
    | edge k b => exact Or.inr (Or.inr ⟨(k, b), ⟨hx, trivial⟩, rfl⟩)
    | limit => exact Or.inl rfl
  apply ((hb.insert limit).insert (f limit)).subset
  apply range_subset_iff.mpr
  rintro (k|⟨k, b⟩|_)
  · exact Or.inr (aux _ (h k))
  · exact Or.inr (aux _ ((bounds (incident f k b).1).1.trans (h k)))
  exact Or.inl rfl

private theorem no_constant (hf : (range f).Infinite) (a : ℕ)
    (hc : ∀ k, a ≤ k → k % 3 = a % 3 → f (vertex k) = f (vertex (k + 3))) : False := by
  obtain ⟨M, hM⟩ := ((finite_Iic (a + 2)).image fun k ↦ ht (f (vertex k))).bddAbove
  apply hf
  apply bounded f (M + 8)
  have he (n : ℕ) : f (vertex (a + 3 * n)) = f (vertex a) := by
    induction n with
    | zero => simp only [mul_zero, add_zero]
    | succ n ih =>
      rw [show a + 3 * (n + 1) = a + 3 * n + 3 by omega, ← hc (a + 3 * n) (by omega) (by omega), ih]
  have next (k : ℕ) : ht (f (vertex (k + 1))) ≤ ht (f (vertex k)) + 4 := by
    obtain ⟨z, hz, hz'⟩ := short f k
    have := bounds hz
    have := bounds hz'
    omega
  intro k
  by_cases hak : k < a
  · exact (hM (mem_image_of_mem _ (show k ∈ Iic (a + 2) by simp; omega))).trans (by omega)
  let m := a + 3 * ((k - a) / 3)
  have hm : ht (f (vertex m)) ≤ M := by
    rw [show f (vertex m) = f (vertex a) from he _]
    exact hM (mem_image_of_mem _ (by simp only [mem_Iic, le_add_iff_nonneg_right, zero_le]))
  have e : k = m ∨ k = m + 1 ∨ k = m + 1+1 := by unfold m; omega
  have := next m
  have := next (m + 1)
  rcases e with e|e|e <;> rw [e] <;> omega

private theorem not_limit (hf : (range f).Infinite) (a : ℕ) : f (vertex a) ≠ limit := by
  intro h
  have aux (k : ℕ) (hk : a ≤ k) : f (vertex k) = limit := by
    induction k, hk using Nat.le_induction with
    | base => exact h
    | succ k _ ih => exact limits (ih ▸ short f k)
  exact no_constant f hf a fun k h _ ↦ (aux k h).trans (aux (k + 3) (by omega)).symm

private theorem eventual_colour :
    ∃ N, ∀ k ≥ N, ∀ i : Fin 3, f (vertex k) ∈ colour i →
      f limit ∈ colour i ∧ ∀ m, m % 3 = k % 3 → f (vertex m) ∈ colour i := by
  classical
  have aux (i : Fin 3) : ∀ᶠ k : ℕ in atTop, f (vertex k) ∈ colour i →
      f limit ∈ colour i ∧ ∀ m, m % 3 = k % 3 → f (vertex m) ∈ colour i := by
    by_cases h : f ⁻¹' colour i = univ
    · have H (x : Space) : f x ∈ colour i := by rw [← mem_preimage, h]; trivial
      exact Eventually.of_forall fun _ _ ↦ ⟨H _, fun _ _ ↦ H _⟩
    obtain ⟨I, S, he⟩ := closed_form ((closed_colour i).preimage f.continuous) h
    filter_upwards [eventually_gt_atTop (S.sup ht)] with k hk hki
    have hm : vertex k ∈ f ⁻¹' colour i := hki
    rw [he] at hm
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hm.resolve_left fun h ↦
      hk.not_ge (Finset.le_sup (f := ht) h))
    refine ⟨?_, fun m hmk ↦ ?_⟩
    · change limit ∈ f ⁻¹' colour i
      rw [he]
      exact Or.inr (mem_iUnion.mpr ⟨j, Or.inl rfl⟩)
    change vertex m ∈ f ⁻¹' colour i
    rw [he]
    exact Or.inr (mem_iUnion.mpr ⟨j, vertex_mem_colour.mpr
      (hmk.trans (vertex_mem_colour.mp hj))⟩)
  exact eventually_atTop.mp (eventually_all.mpr aux)

private theorem transfer {p q : Space} (hp : p ≠ limit) (hq : q ≠ limit)
    (h : ∀ i, p ∈ colour i ↔ q ∈ colour i) : lab p = lab q := by
  have eq (x : Space) (hx : x ≠ limit) (i : Fin 3) : x ∈ colour i ↔ lab x = i.val := by
    cases x with
    | vertex k => exact vertex_mem_colour
    | edge k b => simp [colour, lab]; omega
    | limit => contradiction
  have lo (x : Space) (hx : x ≠ limit) : lab x ≤ 3 := by
    cases x <;> simp_all [lab]; omega
  have h₁ := (eq p hp 0).symm.trans ((h 0).trans (eq q hq 0))
  have h₂ := (eq p hp 1).symm.trans ((h 1).trans (eq q hq 1))
  have h₃ := (eq p hp 2).symm.trans ((h 2).trans (eq q hq 2))
  simp only [Fin.val_zero, Fin.val_one] at h₁ h₂ h₃
  have := lo p hp
  have := lo q hq
  omega

private theorem inside {a b : Space} (h : linked a b) (he : lab a = 3) : b ∈ down a := by
  obtain ⟨z, ha, hb⟩ := h
  cases a with
  | vertex k => simp only [lab] at he; omega
  | limit => contradiction
  | edge k c => exact below_edge ha ▸ hb

private theorem is_vertex {x : Space} (hx : x ≠ limit) (he : lab x ≠ 3) :
    ∃ k, x = vertex k := by
  cases x with
  | vertex k => exact ⟨k, rfl⟩
  | edge k b => contradiction
  | limit => contradiction

private theorem permutation (hf : (range f).Infinite) :
    (∀ k, f (vertex k) = vertex (ht (f (vertex k)))) ∧
    (∀ k m, lab (f (vertex k)) = lab (f (vertex m)) ↔ k % 3 = m % 3) ∧ f limit = limit := by
  obtain ⟨N, hN⟩ := eventual_colour f
  let a (k) := f (vertex k)
  let l (k) := lab (a k)
  have per (k m) (hk : N ≤ k) (hm : N ≤ m) (he : k % 3 = m % 3) : l k = l m :=
    transfer (not_limit f hf k) (not_limit f hf m) fun i ↦
      ⟨fun h ↦ (hN k hk i h).2 m he.symm, fun h ↦ (hN m hm i h).2 k he⟩
  have adj (k) (hk : N ≤ k) : l k ≠ l (k + 1) := by
    intro e
    apply no_constant f hf k
    intro j hj hjk
    exact (same_label (long f j) ((per j k (by omega) hk hjk).trans
      (e.trans (per (k + 1) (j + 4) (by omega) (by omega) (by omega))))).trans
      (same_label (short f (j + 3)) ((per (j + 3) k (by omega) hk (by omega)).trans
        (e.trans (per (k + 1) (j + 4) (by omega) (by omega) (by omega))))).symm
  have inj (k m) (hk : N ≤ k) (hm : N ≤ m) (he : l k = l m) : k % 3 = m % 3 := by
    by_contra hn
    have e : (k + 1) % 3 = m % 3 ∨ (m + 1) % 3 = k % 3 := by omega
    rcases e with e | e
    · exact adj k hk (he.trans (per m (k + 1) hm (by omega) e.symm))
    exact adj m hm (he.symm.trans (per k (m + 1) hk (by omega) e.symm))
  have vert (k) (hk : N < k) : ∃ t, a k = vertex t := by
    apply is_vertex (not_limit f hf k)
    intro e
    apply no_constant f hf k
    intro j hj hjk
    have h₁ : l j = 3 := (per j k (by omega) hk.le hjk).trans e
    have h₂ : l (j + 3) = 3 := (per (j + 3) k (by omega) hk.le (by omega)).trans e
    obtain ⟨p, hp⟩ := is_vertex (not_limit f hf (j - 1))
      (fun h ↦ adj (j - 1) (by omega) (h.trans (by rw [Nat.sub_add_cancel (by omega), h₁])))
    obtain ⟨q, hq⟩ := is_vertex (not_limit f hf (j + 4))
      (fun h ↦ adj (j + 3) (by omega) (h₂.trans h.symm))
    have hpq : p ≠ q := by
      rintro rfl
      have hh := inj (j - 1) (j + 4) (by omega) (by omega) (by unfold l a; rw [hp, hq])
      omega
    apply unique_edge hpq
    · rw [← hp]
      obtain ⟨z, hz, hz'⟩ := short f (j - 1)
      rw [Nat.sub_add_cancel (by omega)] at hz'
      exact inside ⟨z, hz', hz⟩ h₁
    · rw [← hq]
      exact inside (long f j) h₁
    · rw [← hp]
      obtain ⟨z, hz, hz'⟩ := long f (j - 1)
      rw [show j - 1+4 = j + 3 by omega] at hz'
      exact inside ⟨z, hz', hz⟩ h₂
    · rw [← hq]
      exact inside (short f (j + 3)) h₂
  let r (k : ℕ) := k + 3 * (N+1)
  have large (k) : N < r k := by unfold r; omega
  have congr (k) : k % 3 = r k % 3 := by unfold r; omega
  have same (k) : l (r k) = l k ∧ l k < 3 ∧ f limit ∈ colour ⟨l k % 3, by omega⟩ := by
    obtain ⟨p, hp⟩ := vert (r k) (large k)
    have hl : l (r k) = p % 3 := by unfold l; rw [hp]; rfl
    let i : Fin 3 := ⟨p % 3, by omega⟩
    have hh : a (r k) ∈ colour i := by rw [hp]; exact vertex_mem_colour.mpr rfl
    obtain ⟨h₁, h₂⟩ := hN _ (large k).le _ hh
    have hx : l k = p % 3 := by
      have h := h₂ k (congr k)
      have hn := not_limit f hf k
      unfold l a
      cases e : f (vertex k) with
      | limit => contradiction
      | vertex m => rw [e] at h; exact vertex_mem_colour.mp h
      | edge m b => simp only [colour, e, mem_insert_iff, reduceCtorEq, mem_range, exists_const,
          or_self] at h
    refine ⟨hl.trans hx.symm, by omega, ?_⟩
    have hei : (⟨l k % 3, by omega⟩ : Fin 3) = i := Fin.ext (by simp [i, hx])
    rwa [hei]
  have lab_inj (k m) : l k = l m ↔ k % 3 = m % 3 := by
    rw [← (same k).1, ← (same m).1]
    exact ⟨fun h ↦ (congr k).trans ((inj _ _ (large k).le (large m).le h).trans (congr m).symm),
      fun h ↦ per _ _ (large k).le (large m).le ((congr k).symm.trans (h.trans (congr m)))⟩
  refine ⟨fun k ↦ ?_, lab_inj, ?_⟩
  · obtain ⟨p, hp⟩ := is_vertex (not_limit f hf k) (same k).2.1.ne
    rw [hp]
    rfl
  have hx := (same 0).2.2
  have hy := (same 1).2.2
  cases e : f limit with
  | limit => rfl
  | edge m b => simp only [colour, e, mem_insert_iff, reduceCtorEq, mem_range, exists_const,
      or_self] at hx
  | vertex m =>
    rw [e, vertex_mem_colour] at hx hy
    have h : l 0 ≠ l 1 := mt (lab_inj _ _).mp (by decide)
    have := (same 0).2.1
    have := (same 1).2.1
    dsimp only at hx hy
    omega

private theorem step_size {m n : ℕ} (h : linked (vertex m) (vertex n)) (hne : m ≠ n) :
    m + 1 = n ∨ m + 4 = n ∨ n + 1 = m ∨ n + 4 = m := by
  obtain ⟨x, hx, hy⟩ := h
  rcases lt_or_gt_of_ne hne with h|h
  · obtain ⟨b, _, hb⟩ := edge_of_vertices hx hy h
    cases b <;> simp [target] at hb <;> omega
  obtain ⟨b, _, hb⟩ := edge_of_vertices hy hx h
  cases b <;> simp [target] at hb <;> omega

private theorem index_shift (g : ℕ → ℕ)
    (h₁ : ∀ k, g k + 1 = g (k + 1) ∨ g k + 4 = g (k + 1) ∨
      g (k + 1) + 1 = g k ∨ g (k + 1) + 4 = g k)
    (h₂ : ∀ k, g k % 3 ≠ g (k + 2) % 3) (h₄ : ∀ k, g (k + 4) ≤ g k + 4) :
    ∀ k, g k = g 0 + k := by
  have inc (k : ℕ) : g k < g (k + 1) := by
    by_contra! hn
    have dec (j : ℕ) (hj : k ≤ j) : g (j + 1) < g j := by
      induction j, hj using Nat.le_induction with
      | base => have := h₁ k; omega
      | succ j _ ih =>
        have := h₁ j
        have := h₁ (j + 1)
        have : g j % 3 ≠ g (j + 1+1) % 3 := h₂ j
        omega
    have bound (j : ℕ) (hj : k ≤ j) : g j + j ≤ g k + k := by
      induction j, hj using Nat.le_induction with
      | base => exact le_rfl
      | succ j hj ih => have := dec j hj; omega
    have := bound (g k + k + 1) (by omega)
    omega
  intro k
  induction k with
  | zero => simp only [add_zero]
  | succ k ih =>
    have := inc k
    have : g (k + 1) < g (k + 2) := inc (k + 1)
    have : g (k + 2) < g (k + 3) := inc (k + 2)
    have : g (k + 3) < g (k + 4) := inc (k + 3)
    have := h₄ k
    omega

/-- An infinite-image self-map shifts the graph by a fixed nonnegative
integer and fixes the additional point. -/
theorem infinite_image (hf : (range f).Infinite) :
    ∃ d : ℕ, (∀ k, f (vertex k) = vertex (d + k)) ∧
      (∀ k b, f (edge k b) = edge (d + k) b) ∧ f limit = limit := by
  obtain ⟨hv, hl, hw⟩ := permutation f hf
  let g (k) := ht (f (vertex k))
  have he (k) : f (vertex k) = vertex (g k) := hv k
  have diff (k m) (h : k % 3 ≠ m % 3) : g k % 3 ≠ g m % 3 := by
    have hh := mt (hl k m).mp h
    rw [he k, he m] at hh
    exact hh
  have shift := index_shift g (fun k ↦ by
    have h := short f k
    rw [he k, he (k + 1)] at h
    exact step_size h (fun e ↦ diff k (k + 1) (by omega) (by rw [e])))
    (fun k ↦ diff k (k + 2) (by omega)) (fun k ↦ by
      obtain ⟨z, hz, hz'⟩ := long f k
      exact (bounds hz').2.trans (Nat.add_le_add_right (bounds hz).1 _))
  have v (k) : f (vertex k) = vertex (g 0 + k) := by rw [he k, shift k]
  refine ⟨g 0, v, fun k b ↦ ?_, hw⟩
  obtain ⟨ha, hb⟩ := incident f k b
  rw [v] at ha hb
  refine unique_edge (by unfold target; omega) ha hb (by simp [down]) ?_
  have e : g 0 + target k b = target (g 0 + k) b := by unfold target; omega
  rw [e]
  simp only [down, mem_insert_iff, reduceCtorEq, vertex.injEq, mem_singleton_iff, or_true]

private abbrev Code := ℕ ⊕ (Σ S : Finset Space, S → Opens Space)

private def Fits : Code → Prop
  | .inl d => (∀ k, f (vertex k) = vertex (d + k)) ∧
      (∀ k b, f (edge k b) = edge (d + k) b) ∧ f limit = limit
  | .inr ⟨S, U⟩ => (∀ x, f x ∈ S) ∧
      ∀ s : S, (U s).carrier = (f ⁻¹' down s.val)ᶜ

private theorem code : ∃ c, Fits f c := by
  classical
  by_cases h : (range f).Finite
  · let U (s : h.toFinset) : Opens Space :=
      ⟨_, ((closed s.val).preimage f.continuous).isOpen_compl⟩
    exact ⟨.inr ⟨h.toFinset, U⟩, fun x ↦ h.mem_toFinset.mpr (mem_range_self _), fun _ ↦ rfl⟩
  obtain ⟨d, hd⟩ := infinite_image f h
  exact ⟨.inl d, hd⟩

private theorem unique (g : C(Space, Space)) (c : Code) (hf : Fits f c)
    (hg : Fits g c) : f = g := by
  ext x
  rcases c with d|⟨S, U⟩
  · cases x with
    | vertex k => exact (hf.1 k).trans (hg.1 k).symm
    | edge k b => exact (hf.2.1 k b).trans (hg.2.1 k b).symm
    | limit => exact hf.2.2.trans hg.2.2.symm
  have h (s : S) : f x ∈ down s.val ↔ g x ∈ down s.val :=
    Set.ext_iff.mp (compl_injective ((hf.2 s).symm.trans (hg.2 s))) x
  have ha : g x ∈ down (f x) := (h ⟨f x, hf.1 x⟩).mp (spec.mp (specializes_refl _))
  have hb : f x ∈ down (g x) := (h ⟨g x, hg.1 x⟩).mpr (spec.mp (specializes_refl _))
  cases e : f x <;> cases e' : g x <;> simp_all [down]

/-- The graph has only countably many continuous self-maps. -/
theorem countableMaps : CountableEndomorphisms Space := by
  choose c hc using code
  refine ⟨Function.Injective.countable (f := c) fun f g he ↦ unique f g (c f) (hc f) ?_⟩
  rw [he]
  exact hc g

end TopologyByExample.ThreeColourGraph

end
end _Consolidated_009
