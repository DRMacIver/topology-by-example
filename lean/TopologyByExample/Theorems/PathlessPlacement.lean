/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import TopologyByExample.Theorems.PathlessNetwork

/-!
# Placing compacta near line segments

A continuous height function from a compact metric space to the interval gives the
parameter on the line segment. Perturb the slope of the first coordinate to keep
exceptional levels disjoint, and the remaining coordinates by a small multiple of
the distance embedding to ensure injectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.LocalPathless

/-- A compactum comes with a height from zero to one. Only countably many levels
can be uncountable, and zero is an ordinary level. -/
structure Height (K : Type*) [TopologicalSpace K] where
  /-- Projection coordinate. -/
  h : C(K, ℝ)
  /-- Range constraint. -/
  bounds : ∀ z, h z ∈ Icc (0 : ℝ) 1
  /-- Initial point. -/
  start : K
  /-- End point. -/
  finish : K
  /-- Initial value. -/
  zero : h start = 0
  /-- Final value. -/
  one : h finish = 1
  /-- Exceptional levels. -/
  exceptional : Set ℝ
  /-- Only countably many levels need special treatment. -/
  countable : exceptional.Countable
  /-- Zero is ordinary. -/
  regular : 0 ∉ exceptional
  /-- Ordinary fibres are countable. -/
  fibres : ∀ t, t ∉ exceptional → {z | h z = t}.Countable

/-- Ambient metric vector space for placing the copies. -/
abbrev Ambient (K : Type*) [TopologicalSpace K] := ℝ × C(K, ℝ)

/-- Outside countably many exceptional first coordinates each copy has countable fibres.
No coordinate is exceptional for more than one copy. -/
def Family.SeparateLevels {K : Type*} [TopologicalSpace K] [CompactSpace K]
    (F : Family K (Ambient K)) : Prop :=
  ∃ E : ℕ → Set ℝ, (∀ n, (E n).Countable) ∧ (∀ i j, i ≠ j → Disjoint (E i) (E j)) ∧
    ∀ n t, t ∉ E n → {z | (F.f n z).1 = t}.Countable

/-- The union of a family with separate exceptional levels has a countable dispersion
set even after adding countably many points on each level. -/
theorem Family.SeparateLevels.dispersion {K : Type*} [TopologicalSpace K] [CompactSpace K]
    {F : Family K (Ambient K)} (hF : F.SeparateLevels)
    (hK : HasCountableDispersionSet K) (S : Set (Ambient K)) (hs : F.carrier ⊆ S)
    (hS : ∀ t, {y | y ∈ S ∧ y ∉ F.carrier ∧ y.1 = t}.Countable) :
    HasCountableDispersionSet S := by
  obtain ⟨E, hc, hd, ho⟩ := hF
  refine dispersion_of_levels hK (F.lift hs) (F.lift_embedding hs)
    (fun z ↦ z.val.1) (continuous_fst.comp continuous_subtypeVal) ?_ E hc hd ho
  intro t
  apply ((hS t).preimage_of_injOn (f := Subtype.val (p := (· ∈ S)))
    Subtype.val_injective.injOn).mono
  rintro y ⟨hy, hn⟩
  exact ⟨y.property, mt (F.lift_cover hs y).mp hn, hy⟩

namespace Height

variable {K : Type*} [MetricSpace K] [CompactSpace K]

private theorem small_perturbation (x : K) (ε : ℝ) (he : 0 < ε) :
    ∃ g : K → C(K, ℝ), Continuous g ∧ Function.Injective g ∧ g x = 0 ∧
      ∀ z, ‖g z‖ < ε := by
  let f (z : K) : C(K, ℝ) := ⟨fun v ↦ dist z v, continuous_const.dist continuous_id⟩
  have hf : Continuous f := by
    apply ContinuousMap.continuous_of_continuous_uncurry
    exact continuous_fst.dist continuous_snd
  have hi : Function.Injective f := by
    intro z w h
    have heq : dist z w = dist w w := congrArg (fun g : C(K, ℝ) ↦ g w) h
    exact dist_eq_zero.mp (heq.trans (dist_self _))
  obtain ⟨v, _, hv⟩ := isCompact_univ.exists_isMaxOn ⟨x, mem_univ x⟩
    ((hf.sub (continuous_const (y := f x))).norm.continuousOn)
  let c := ε / (‖f v - f x‖ + 1)
  have hpos : 0 < c := by unfold c; positivity
  refine ⟨fun z ↦ c • (f z - f x), by fun_prop,
    fun z w h ↦ hi (sub_left_inj.mp (smul_right_injective _ hpos.ne' h)), by simp, ?_⟩
  intro z
  rw [norm_smul, Real.norm_of_nonneg hpos.le]
  have hlt : ‖f z - f x‖ < ‖f v - f x‖ + 1 :=
    lt_of_le_of_lt (hv (mem_univ z)) (lt_add_one _)
  exact (mul_lt_mul_of_pos_left hlt hpos).trans_eq (div_mul_cancel₀ ε (by positivity))

omit [CompactSpace K] in
private theorem slope (H : Height K) (a b ε : ℝ) (he : 0 < ε) (B : Set ℝ) (hb : B.Countable) :
    ∃ r : ℝ, r ≠ 0 ∧ dist (b - a) r < ε ∧
      Disjoint ((fun t ↦ a + t * r) '' H.exceptional) B := by
  let bad := insert 0 ((fun p : ℝ × ℝ ↦ (p.2 - a) / p.1) '' (H.exceptional ×ˢ B))
  have hbad : bad.Countable := ((H.countable.prod hb).image _).insert _
  obtain ⟨r, hdist, hr⟩ := Metric.dense_iff.mp (hbad.dense_compl ℝ) (b - a) ε he
  rw [mem_ball, dist_comm] at hdist
  refine ⟨r, fun h ↦ hr (Or.inl h), hdist, disjoint_left.mpr ?_⟩
  rintro _ ⟨t, ht, rfl⟩ h
  have ht' : t ≠ 0 := fun e ↦ H.regular (e ▸ ht)
  exact hr (Or.inr ⟨(t, a + t * r), ⟨ht, h⟩, by simp [ht']⟩)

private theorem move_bound {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (a w u : V) {t ε : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (hu : ‖u‖ < ε) :
    dist (a + t • w + u) a < ‖w‖ + ε := by
  rw [dist_eq_norm, add_assoc, add_sub_cancel_left]
  refine (norm_add_le _ _).trans_lt (add_lt_add_of_le_of_lt ?_ hu)
  rw [norm_smul, Real.norm_of_nonneg ht.1]
  exact mul_le_of_le_one_left (norm_nonneg _) ht.2

/-- An embedding through the centre, close to the target and within a controlled radius,
with all exceptional heights outside any prescribed countable set. -/
theorem place (H : Height K) (a b : Ambient K) (ε : ℝ) (he : 0 < ε) (B : Set ℝ) (hb : B.Countable) :
    ∃ (f : K → Ambient K) (E : Set ℝ), IsEmbedding f ∧ a ∈ range f ∧
      (∃ x, dist b (f x) < ε) ∧ (∀ x, dist (f x) a < dist b a + ε) ∧
      E.Countable ∧ Disjoint E B ∧ ∀ t, t ∉ E → {z | (f z).1 = t}.Countable := by
  obtain ⟨r, hr, hb', hd⟩ := H.slope a.1 b.1 ε he B hb
  obtain ⟨g, hg, hi, hzero, hsmall⟩ := small_perturbation H.start ε he
  let f (z : K) : Ambient K := (a.1 + H.h z * r, a.2 + H.h z • (b.2 - a.2) + g z)
  refine ⟨f, _, ?_, ⟨H.start, by simp [f, H.zero, hzero]⟩,
    ⟨H.finish, ?_⟩, ?_, H.countable.image _, hd, ?_⟩
  · have hc : Continuous f := by unfold f; fun_prop
    apply (hc.isClosedEmbedding ?_).isEmbedding
    intro x y h
    have h1 : H.h x = H.h y :=
      mul_right_cancel₀ hr (add_left_cancel (congrArg Prod.fst h))
    have h2 := congrArg Prod.snd h
    simp only [f, h1, add_right_inj] at h2
    exact hi h2
  · rw [Prod.dist_eq, max_lt_iff]
    simp only [f, H.one, one_mul, one_smul, add_sub_cancel]
    constructor
    · rw [dist_eq_norm] at hb' ⊢
      rwa [← sub_sub]
    · simpa [dist_eq_norm, norm_neg] using hsmall H.finish
  · intro z
    rw [Prod.dist_eq, max_lt_iff, Prod.dist_eq]
    constructor
    · change dist (a.1 + H.h z * r) a.1 < _
      rw [dist_eq_norm, add_sub_cancel_left, norm_mul, Real.norm_of_nonneg (H.bounds z).1]
      refine (mul_le_of_le_one_left (norm_nonneg _) (H.bounds z).2).trans_lt ?_
      have h := norm_sub_norm_le r (b.1 - a.1)
      rw [dist_comm, dist_eq_norm] at hb'
      have := le_max_left (dist b.1 a.1) (dist b.2 a.2)
      rw [dist_eq_norm] at this ⊢
      linarith
    · apply (move_bound a.2 (b.2 - a.2) (g z) (H.bounds z) (hsmall z)).trans_le
      rw [← dist_eq_norm]
      exact add_le_add_left (le_max_right _ _) _
  · intro t ht
    refine (H.fibres ((t - a.1) / r) ?_).mono ?_
    · intro h
      exact ht ⟨_, h, by simp [hr]⟩
    · intro z hz
      change a.1 + H.h z * r = t at hz
      rw [mem_ofPred_eq, ← hz]
      simp [hr]

/-- A countable family with prescribed ball approximations and separate exceptional
levels, obtained by avoiding earlier exceptional levels at each step. -/
theorem exists_family (H : Height K) :
    ∃ F : Family K (Ambient K), F.SeparateLevels := by
  let d := denseSeq (Ambient K)
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × ℕ × ℕ)
  let ε (n : ℕ) := 1 / (((e n).2.2 : ℝ) + 1)
  have heps (n : ℕ) : 0 < ε n := by unfold ε; positivity
  let C := {S : Set ℝ // S.Countable}
  choose f E hs using fun n (B : C) ↦
    H.place (d (e n).1) (d (e n).2.1) (ε n) (heps n) B.val B.property
  have hc (n) (B : C) : (E n B).Countable := (hs n B).2.2.2.2.1
  let past : ℕ → C :=
    Nat.rec ⟨∅, countable_empty⟩ fun n S ↦ ⟨S.val ∪ E n S, S.property.union (hc n S)⟩
  let F : Family K (Ambient K) :=
    { f := fun n ↦ f n (past n)
      hf := fun n ↦ (hs n (past n)).1
      d := d
      dense := denseRange_denseSeq _
      approx := by
        intro i j δ hδ
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt hδ
        obtain ⟨n, hn⟩ := he (i, j, k)
        have hε : ε n < δ := by unfold ε; rw [hn]; exact hk
        obtain ⟨_, ha, ⟨x, hx⟩, hb, _⟩ := hs n (past n)
        rw [hn] at ha hx hb
        exact ⟨n, ha, ⟨x, hx.trans hε⟩, fun z ↦ (hb z).trans (add_lt_add_right hε _)⟩ }
  have hmon : Monotone (fun n ↦ (past n).val) :=
    monotone_nat_of_le_succ (fun _ ↦ subset_union_left)
  have hd (i j : ℕ) (h : i < j) : Disjoint (E i (past i)) (E j (past j)) := by
    have hh : E i (past i) ⊆ (past (i + 1)).val := subset_union_right
    exact ((hs j (past j)).2.2.2.2.2.1.mono_right (hh.trans (hmon h))).symm
  refine ⟨F, (fun n ↦ E n (past n)), (fun n ↦ hc n _), ?_,
    fun n ↦ (hs n (past n)).2.2.2.2.2.2⟩
  intro i j hij
  rcases lt_or_gt_of_ne hij with h | h
  · exact hd _ _ h
  · exact (hd _ _ h).symm

end Height
end TopologyByExample.LocalPathless
