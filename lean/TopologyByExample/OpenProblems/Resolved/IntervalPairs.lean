/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic

/-!
# The fourth symmetric product of an arc is a product

Let `B` be the space of all sets of at most four points of `[0,1]` which contain `0`. Then the
fourth symmetric product of `[0,1]` is homeomorphic to `[0,1] × B`. The homeomorphism takes a pair
`(t, K)`, where `K` has the greatest element `s`, to the set of all numbers
`t (1 - s/2) + (1 - t/2) k`, `k ∈ K`. It rests on the fact that
`(t, s) ↦ (t (1 - s/2), s (1 - t/2))` is a bijection of the square onto the triangle of all
`(a, w)` with `a, w ≥ 0` and `a + w ≤ 1`.

That the symmetric products of an arc are products is known, by work of R. M. Schori.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.IntervalPairs

open Hyperspaces

/-- The fourth symmetric product of the arc. -/
private abbrev F4 : Type := SymmetricProductSpace I 4

/-- The sets of at most four points that contain zero. -/
private abbrev B : Type := {K : F4 // (0 : I) ∈ K.val.val}

/-- The set of the values of a finite family. -/
private theorem continuous_family {W ι : Type} [TopologicalSpace W] [Finite ι] {g : ι → W → I}
    (hg : ∀ i, Continuous (g i)) {h : W → VietorisHyperspace I}
    (hh : ∀ a, (h a).val = range fun i ↦ g i a) : Continuous h := by
  refine continuous_generateFrom_iff.2 ?_
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · have : h ⁻¹' {F | F.val ⊆ U} = ⋂ i, g i ⁻¹' U := by
      ext a
      change (h a).val ⊆ U ↔ _
      rw [hh, range_subset_iff, mem_iInter]; rfl
    rw [this]
    exact isOpen_iInter_of_finite fun i ↦ hU.preimage (hg i)
  · have : h ⁻¹' {F | (F.val ∩ U).Nonempty} = ⋃ i, g i ⁻¹' U := by
      ext a
      change ((h a).val ∩ U).Nonempty ↔ _
      rw [hh, mem_iUnion]
      constructor
      · rintro ⟨_, ⟨i, rfl⟩, hi⟩; exact ⟨i, hi⟩
      · rintro ⟨i, hi⟩; exact ⟨_, ⟨i, rfl⟩, hi⟩
    rw [this]
    exact isOpen_iUnion fun i ↦ hU.preimage (hg i)

private def fam (x : Fin 3 → I) (i : Fin 4) : I := Fin.cons (α := fun _ ↦ I) 0 x i

/-- The parametrisation of `B`. -/
private def param (x : Fin 3 → I) : B :=
  ⟨⟨⟨range (fam x), (finite_range _).isClosed, range_nonempty _⟩, finite_range _, by
    change (range (fam x)).ncard ≤ 4
    rw [← image_univ]
    refine (ncard_image_le finite_univ).trans ?_
    rw [ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin]⟩, ⟨0, rfl⟩⟩

private theorem continuous_param : Continuous param := by
  refine Continuous.subtype_mk (Continuous.subtype_mk
    (continuous_family (g := fun i x ↦ fam x i) (fun i ↦ ?_) fun _ ↦ rfl) _) _
  refine Fin.cases ?_ (fun j ↦ ?_) i
  · exact continuous_const
  · exact continuous_apply j

private theorem param_surjective : Function.Surjective param := by
  rintro ⟨⟨⟨K, hK, hne⟩, hfin, hcard⟩, h0⟩
  have hfin' : K.Finite := hfin
  have hcard' : K.ncard ≤ 4 := hcard
  have h0' : (0 : I) ∈ K := h0
  -- enumerate the other points
  obtain ⟨x, hx⟩ : ∃ x : Fin 3 → I, range x = K \ {0} ∪ {0} ∨ range x = K \ {0} := by
    have h1 : (K \ {0}).ncard ≤ 3 := by
      rw [ncard_sdiff_singleton_of_mem h0']; omega
    rcases (K \ {0}).eq_empty_or_nonempty with h2 | h2
    · exact ⟨fun _ ↦ 0, Or.inl (by rw [h2, empty_union]; exact range_const)⟩
    · have h3 : (K \ {0}).Finite := hfin'.sdiff
      have : Finite ↥(K \ {0}) := h3
      have : Nonempty ↥(K \ {0}) := h2.to_subtype
      have := Fintype.ofFinite ↥(K \ {0})
      obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le
        (show Fintype.card ↥(K \ {0}) ≤ Fintype.card (Fin 3) by
          rw [← Nat.card_eq_fintype_card, Fintype.card_fin]; exact h1)
      have h5 := Function.invFun_surjective e.injective
      refine ⟨fun i ↦ (Function.invFun e i).val, Or.inr ?_⟩
      ext y
      constructor
      · rintro ⟨i, rfl⟩; exact (Function.invFun e i).property
      · intro hy
        obtain ⟨i, hi⟩ := h5 ⟨y, hy⟩
        exact ⟨i, congrArg Subtype.val hi⟩
  refine ⟨x, Subtype.ext (Subtype.ext (Subtype.ext ?_))⟩
  change range (fam x) = K
  have h1 : range (fam x) = insert 0 (range x) := by
    unfold fam; exact Fin.range_cons _ _
  rw [h1]
  rcases hx with hx | hx <;> rw [hx]
  · rw [union_singleton, insert_idem, insert_sdiff_singleton, insert_eq_of_mem h0']
  · rw [insert_sdiff_singleton, insert_eq_of_mem h0']

private theorem isMetricContinuum_B : IsMetricContinuum B := by
  have h1 : CompactSpace B := param_surjective.compactSpace continuous_param
  have h2 : ConnectedSpace B := param_surjective.connectedSpace continuous_param
  have h3 : T2Space F4 := IsEmbedding.subtypeVal.t2Space
  have h4 : SecondCountableTopology F4 := IsEmbedding.subtypeVal.secondCountableTopology
  have h5 : SecondCountableTopology B := IsEmbedding.subtypeVal.secondCountableTopology
  refine ⟨⟨⟨param fun _ ↦ 0, param fun _ ↦ 1, fun h ↦ ?_⟩, h1, h2, inferInstance⟩,
    TopologicalSpace.metrizableSpace_of_t3_secondCountable _⟩
  have h5 : range (fam fun _ ↦ 0) = range (fam fun _ ↦ 1) :=
    congrArg (fun K : B ↦ K.val.val.val) h
  have h6 : (1 : I) ∈ range (fam fun _ ↦ 0) := h5 ▸ ⟨1, rfl⟩
  obtain ⟨i, hi⟩ := h6
  revert hi
  refine Fin.cases ?_ (fun j ↦ ?_) i
  · exact fun h ↦ zero_ne_one h
  · exact fun h ↦ zero_ne_one h

/-- The greatest element of a closed subset of the arc. -/
private theorem exists_top (K : VietorisHyperspace I) : ∃ s ∈ K.val, ∀ k ∈ K.val, k ≤ s := by
  obtain ⟨s, hs, h⟩ := K.property.1.isCompact.exists_isMaxOn K.property.2 continuousOn_id
  exact ⟨s, hs, fun k hk ↦ h hk⟩

private noncomputable def top (K : VietorisHyperspace I) : I := (exists_top K).choose

private theorem top_mem (K : VietorisHyperspace I) : top K ∈ K.val := (exists_top K).choose_spec.1

private theorem le_top {K : VietorisHyperspace I} {k : I} (h : k ∈ K.val) : k ≤ top K :=
  (exists_top K).choose_spec.2 k h

private theorem continuous_top : Continuous top := by
  refine OrderTopology.continuous_iff.2 fun c ↦ ⟨?_, ?_⟩
  · convert! isOpen_meets (X := I) (isOpen_Ioi (a := c)) using 1
    ext K
    exact ⟨fun h ↦ ⟨_, top_mem K, h⟩, fun ⟨k, hk, h⟩ ↦ lt_of_lt_of_le h (le_top hk)⟩
  · convert! isOpen_subset (X := I) (isOpen_Iio (a := c)) using 1
    ext K
    exact ⟨fun h k hk ↦ lt_of_le_of_lt (le_top hk) h, fun h ↦ h (top_mem K)⟩

/-- The value of the homeomorphism. -/
private noncomputable def val (t s k : ℝ) : ℝ := t * (1 - s / 2) + (1 - t / 2) * k

private theorem val_mem {t s k : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (hs : s ∈ Icc (0 : ℝ) 1)
    (hk : 0 ≤ k) (hks : k ≤ s) : val t s k ∈ Icc (0 : ℝ) 1 := by
  obtain ⟨h1, h2⟩ := ht
  obtain ⟨h3, h4⟩ := hs
  constructor
  · exact add_nonneg (mul_nonneg h1 (by linarith)) (mul_nonneg (by linarith) hk)
  · have h5 : (1 - t / 2) * k ≤ (1 - t / 2) * s := mul_le_mul_of_nonneg_left hks (by linarith)
    have h6 := mul_nonneg (sub_nonneg.2 h2) (sub_nonneg.2 h4)
    unfold val
    nlinarith

private noncomputable def pt (p : (I × B) × I) : I :=
  projIcc 0 1 zero_le_one (val p.1.1 (top p.1.2.val.val) p.2)

private theorem continuous_pt : Continuous pt := by
  have h : Continuous fun p : (I × B) × I ↦ (top p.1.2.val.val : ℝ) :=
    continuous_subtypeVal.comp (continuous_top.comp (by fun_prop))
  refine continuous_projIcc.comp ?_
  unfold val
  fun_prop

private theorem pt_val {p : I × B} {k : I} (hk : k ∈ p.2.val.val.val) :
    (pt (p, k) : ℝ) = val p.1 (top p.2.val.val) k := by
  unfold pt
  rw [projIcc_of_mem zero_le_one (val_mem p.1.property (top _).property k.property.1 (le_top hk))]

private noncomputable def hom (p : I × B) : F4 :=
  ⟨⟨(fun k ↦ pt (p, k)) '' p.2.val.val.val, (p.2.val.property.1.image _).isClosed,
    p.2.val.val.property.2.image _⟩, p.2.val.property.1.image _,
    (ncard_image_le p.2.val.property.1).trans p.2.val.property.2⟩

private theorem continuous_hom : Continuous hom := by
  refine Continuous.subtype_mk ?_ _
  exact continuous_image_param (κ := fun p : I × B ↦ p.2.val.val) (by fun_prop) continuous_pt
    fun _ ↦ rfl

/-- The square is mapped injectively onto the triangle. -/
private theorem square_injective {t s t' s' : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (hs : s ∈ Icc (0 : ℝ) 1)
    (ht' : t' ∈ Icc (0 : ℝ) 1) (hs' : s' ∈ Icc (0 : ℝ) 1)
    (h1 : t * (1 - s / 2) = t' * (1 - s' / 2)) (h2 : (1 - t / 2) * s = (1 - t' / 2) * s') :
    t = t' ∧ s = s' := by
  have h3 : t - s = t' - s' := by linarith
  have h4 : (s - s') * (2 - (t + s')) = 0 := by
    have h5 : t = t' + (s - s') := by linarith
    have h6 : t + s - t * s = t' + s' - t' * s' := by linarith
    rw [h5] at h6 ⊢
    linear_combination h6
  have h5 : s = s' := by
    rcases mul_eq_zero.1 h4 with h | h
    · linarith
    · linarith [ht.2, hs'.2, hs.2, ht'.2]
  exact ⟨by linarith, h5⟩

private theorem square_surjective {a c : ℝ} (ha : 0 ≤ a) (hw : 0 ≤ c) (haw : a + c ≤ 1) :
    ∃ t ∈ Icc (0 : ℝ) 1, ∃ s ∈ Icc (0 : ℝ) 1, t * (1 - s / 2) = a ∧ (1 - t / 2) * s = c := by
  -- `s` runs over the values for which `t = s + (a - c)` lies in the unit interval
  have h1 : max 0 (c - a) ≤ min 1 (1 - (a - c)) := by
    refine max_le (le_min zero_le_one (by linarith)) (le_min (by linarith) (by linarith))
  obtain ⟨s, hs, h2⟩ := intermediate_value_Icc h1
    (f := fun s ↦ (s + (a - c)) + s - (s + (a - c)) * s) (by fun_prop)
    (show a + c ∈ Icc _ _ by
      constructor
      · rcases le_total (c - a) 0 with h | h
        · rw [max_eq_left h]; linarith
        · rw [max_eq_right h]; linarith
      · rcases le_total 1 (1 - (a - c)) with h | h
        · rw [min_eq_left h]; linarith
        · rw [min_eq_right h]; linarith)
  simp only at h2
  have h3 := (le_max_left _ _).trans hs.1
  have h4 := (le_max_right _ _).trans hs.1
  have h5 := hs.2.trans (min_le_left _ _)
  have h6 := hs.2.trans (min_le_right _ _)
  exact ⟨s + (a - c), ⟨by linarith, by linarith⟩, s, ⟨h3, h5⟩, by linarith, by linarith⟩

private theorem hom_injective : Function.Injective hom := by
  intro p q h
  have h1 : (fun k ↦ pt (p, k)) '' p.2.val.val.val = (fun k ↦ pt (q, k)) '' q.2.val.val.val :=
    congrArg (fun K : F4 ↦ K.val.val) h
  have key (p q : I × B)
      (h1 : (fun k ↦ pt (p, k)) '' p.2.val.val.val = (fun k ↦ pt (q, k)) '' q.2.val.val.val) :
      val p.1 (top p.2.val.val) 0 ≤ val q.1 (top q.2.val.val) 0 ∧
      val q.1 (top q.2.val.val) (top q.2.val.val) ≤
        val p.1 (top p.2.val.val) (top p.2.val.val) := by
    have hp : 0 ≤ 1 - (p.1 : ℝ) / 2 := by linarith [p.1.property.2]
    constructor
    · obtain ⟨k, hk, h2⟩ : pt (q, 0) ∈ (fun k ↦ pt (p, k)) '' p.2.val.val.val :=
        h1 ▸ ⟨0, q.2.property, rfl⟩
      have h3 := congrArg Subtype.val h2
      simp only [pt_val hk, pt_val q.2.property] at h3
      rw [show val q.1 (top q.2.val.val) 0 = _ from h3.symm]
      unfold val
      linarith [mul_nonneg hp k.property.1]
    · obtain ⟨k, hk, h2⟩ : pt (q, top q.2.val.val) ∈ (fun k ↦ pt (p, k)) '' p.2.val.val.val :=
        h1 ▸ ⟨_, top_mem _, rfl⟩
      have h3 := congrArg Subtype.val h2
      simp only [pt_val hk, pt_val (top_mem _)] at h3
      rw [← h3]
      unfold val
      linarith [mul_le_mul_of_nonneg_left (show (k : ℝ) ≤ top p.2.val.val from le_top hk) hp]
  have h2 := key p q h1
  have h3 := key q p h1.symm
  have h4 := h2.1.antisymm h3.1
  have h5 := h3.2.antisymm h2.2
  unfold val at h4 h5
  obtain ⟨ht, hs⟩ := square_injective p.1.property (top p.2.val.val).property q.1.property
    (top q.2.val.val).property (by linarith) (by linarith)
  have hp : (1 - (q.1 : ℝ) / 2) ≠ 0 := by linarith [q.1.property.2]
  have hsub (p q : I × B)
      (h1 : (fun k ↦ pt (p, k)) '' p.2.val.val.val = (fun k ↦ pt (q, k)) '' q.2.val.val.val)
      (ht : (p.1 : ℝ) = q.1) (hs : (top p.2.val.val : ℝ) = top q.2.val.val) :
      p.2.val.val.val ⊆ q.2.val.val.val := by
    have hp : (1 - (q.1 : ℝ) / 2) ≠ 0 := by linarith [q.1.property.2]
    intro k hk
    obtain ⟨k', hk', h2⟩ : pt (p, k) ∈ (fun k ↦ pt (q, k)) '' q.2.val.val.val :=
      h1 ▸ ⟨k, hk, rfl⟩
    have h3 := congrArg Subtype.val h2
    simp only [pt_val hk, pt_val hk'] at h3
    rw [ht, hs] at h3
    have h4 : (k' : ℝ) = k := mul_left_cancel₀ hp (by unfold val at h3; linarith)
    exact (Subtype.ext h4 : k' = k) ▸ hk'
  exact Prod.ext (Subtype.ext ht) (Subtype.ext (Subtype.ext (Subtype.ext
    ((hsub p q h1 ht hs).antisymm (hsub q p h1.symm ht.symm hs.symm)))))

private theorem hom_surjective : Function.Surjective hom := by
  intro L
  obtain ⟨m, hm, hmin⟩ := L.val.property.1.isCompact.exists_isMinOn L.val.property.2 continuousOn_id
  have hmin' : ∀ l ∈ L.val.val, (m : ℝ) ≤ l := fun l hl ↦ hmin hl
  have hmax' : ∀ l ∈ L.val.val, (l : ℝ) ≤ top L.val := fun l hl ↦ le_top hl
  obtain ⟨t, ht, s, hs, h1, h2⟩ := square_surjective m.property.1
    (sub_nonneg.2 (hmin' _ (top_mem L.val))) (by linarith [(top L.val).property.2])
  have hc : 0 < 1 - t / 2 := by linarith [ht.2]
  let g (l : I) : I := projIcc 0 1 zero_le_one ((l - m) / (1 - t / 2))
  have hle {l : I} (hl : l ∈ L.val.val) : ((l : ℝ) - m) / (1 - t / 2) ≤ s := by
    rw [div_le_iff₀ hc, mul_comm, h2]; linarith [hmax' l hl]
  have hg {l : I} (hl : l ∈ L.val.val) : (g l : ℝ) = (l - m) / (1 - t / 2) := by
    simp only [g]
    rw [projIcc_of_mem zero_le_one ⟨div_nonneg (by linarith [hmin' l hl]) hc.le,
      (hle hl).trans hs.2⟩]
  let K : B := ⟨⟨⟨g '' L.val.val, (L.property.1.image _).isClosed, L.val.property.2.image _⟩,
    L.property.1.image _, (ncard_image_le L.property.1).trans L.property.2⟩,
    ⟨m, hm, Subtype.ext (by rw [hg hm]; simp)⟩⟩
  have htop : (top K.val.val : ℝ) = s := by
    refine le_antisymm ?_ ?_
    · obtain ⟨l, hl, h3⟩ := top_mem K.val.val
      rw [← h3, hg hl]; exact hle hl
    · have h3 : g (top L.val) ∈ K.val.val.val := ⟨_, top_mem _, rfl⟩
      have h4 : (g (top L.val) : ℝ) ≤ top K.val.val := le_top h3
      rw [hg (top_mem _), ← h2, mul_div_cancel_left₀ _ hc.ne'] at h4
      exact h4
  have hval {l : I} (hl : l ∈ L.val.val) : pt ((⟨t, ht⟩, K), g l) = l := by
    refine Subtype.ext ?_
    rw [pt_val (p := (⟨t, ht⟩, K)) ⟨l, hl, rfl⟩]
    simp only [htop, val, hg hl]
    rw [h1, mul_div_cancel₀ _ hc.ne']; ring
  refine ⟨(⟨t, ht⟩, K), Subtype.ext (Subtype.ext ?_)⟩
  change (fun k ↦ pt ((⟨t, ht⟩, K), k)) '' (g '' L.val.val) = L.val.val
  rw [image_image]
  ext l
  constructor
  · rintro ⟨l', hl', rfl⟩
    simp only [hval hl']; exact hl'
  · intro hl; exact ⟨l, hl, hval hl⟩

private theorem isFiniteGraphSpace_interval : Opit2Ch18To37.IsFiniteGraphSpace I :=
  ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩, 1, fun _ ↦ id,
    fun _ ↦ IsEmbedding.id, by
    simp only [range_id]; exact iUnion_const _, fun i j h ↦ absurd (Subsingleton.elim i j) h⟩

/-- **TBE-OP-4591.** The fourth symmetric product of an arc is homeomorphic to the product of two
nondegenerate metric continua. -/
public theorem op4591 : Opit2Ch18To37.IllanesHigherSymmetricProductGraphIsProduct := by
  have h1 : T2Space F4 := IsEmbedding.subtypeVal.t2Space
  have h2 := isMetricContinuum_B.1.2.1
  exact ⟨I, inferInstance, 4, le_rfl, isFiniteGraphSpace_interval, I, B, inferInstance,
    inferInstance, isFiniteGraphSpace_interval.1, isMetricContinuum_B,
    ⟨(Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective hom
      ⟨hom_injective, hom_surjective⟩) continuous_hom).symm⟩⟩

end TopologyByExample.OpenProblems.Resolved.IntervalPairs
