/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.SeparatedRealSubsets
public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Spaces.CofiniteReal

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
theorem cofinite_local_plane :
    LocallyArcConnectedSpace (_root_.CofiniteTopology ℝ × ℝ × ℝ) := by
  have := CofiniteReal.locallyPathConnectedSpace
  exact local_plane

end TopologyByExample.EmbeddedArcs
