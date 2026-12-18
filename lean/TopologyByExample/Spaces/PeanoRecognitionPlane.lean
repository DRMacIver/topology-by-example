/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerRecognitionProperties
import Mathlib.Analysis.Normed.Module.Normalize
import Mathlib.Topology.Homotopy.Lifting

/-!
# Nonplanarity of open subsets of the Menger curve

In a cross two points can exchange places without colliding. For two disjoint planar
copies the direction from a point of the second cross to a point of the first admits
a continuous real argument. During the exchange the argument must agree at some time
with the argument obtained by interchanging the two parameters. As the copies coalesce
the directions become opposite, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology Function NormedSpace unitInterval

namespace TopologyByExample.MengerCurve

private abbrev Cross := {z : ℝ × ℝ // |z.1| ≤ 1 ∧ |z.2| ≤ 1 ∧ (z.1 = 0 ∨ z.2 = 0)}

private def center : Cross := ⟨(0, 0), by norm_num⟩

private def shrink (t : I) (p : Cross) : Cross := by
  have h (x : ℝ) (hx : |x| ≤ 1) : |(t : ℝ) * x| ≤ 1 := by
    rw [abs_mul, abs_of_nonneg t.property.1]
    exact (mul_le_of_le_one_left (abs_nonneg _) t.property.2).trans hx
  refine ⟨(t * p.val.1, t * p.val.2), h _ p.property.1, h _ p.property.2.1, ?_⟩
  rcases p.property.2.2 with ha | ha <;> simp [ha]

private theorem continuous_shrink : Continuous fun p : I × Cross ↦ shrink p.1 p.2 := by
  apply Continuous.subtype_mk
  change Continuous fun p : I × Cross ↦ (p.1.val * p.2.val.1, p.1.val * p.2.val.2)
  fun_prop

private theorem shrink_zero (x : Cross) : shrink 0 x = center := by
  ext <;> simp [shrink, center]

private theorem shrink_one (x : Cross) : shrink 1 x = x := by
  ext <;> simp [shrink]

private def off : Set (Cross × Cross) := {z | z.1 ≠ z.2}

private theorem swap_path :
    ∃ a b : Cross, JoinedIn off (a, b) (b, a) := by
  let a : Cross := ⟨(1, 0), by norm_num⟩
  let b : Cross := ⟨(-1, 0), by norm_num⟩
  let c : Cross := ⟨(0, 1), by norm_num⟩
  have h (x y : Cross) (hne : ∀ t, shrink t x ≠ y) :
      JoinedIn off (center, y) (x, y) ∧ JoinedIn off (y, center) (y, x) := by
    have hc : Continuous fun t ↦ shrink t x :=
      continuous_shrink.comp (continuous_id.prodMk continuous_const)
    exact ⟨⟨⟨⟨_, hc.prodMk continuous_const⟩, Prod.ext (shrink_zero _) rfl,
      Prod.ext (shrink_one _) rfl⟩, hne⟩,
      ⟨⟨⟨_, continuous_const.prodMk hc⟩, Prod.ext rfl (shrink_zero _),
        Prod.ext rfl (shrink_one _)⟩, fun t ↦ (hne t).symm⟩⟩
  have hab := h a b fun t he ↦ by
    have ht : t.val * 1 = -1 := congrArg (fun z : Cross ↦ z.val.1) he
    linarith [t.property.1]
  have hba := h b a fun t he ↦ by
    have ht : t.val * (-1) = 1 := congrArg (fun z : Cross ↦ z.val.1) he
    linarith [t.property.1]
  have hac := h a c fun t he ↦ by
    have ht : t.val * 0 = 1 := congrArg (fun z : Cross ↦ z.val.2) he
    simp at ht
  have hbc := h b c fun t he ↦ by
    have ht : t.val * 0 = 1 := congrArg (fun z : Cross ↦ z.val.2) he
    simp at ht
  have hca := h c a fun t he ↦ by
    have ht : t.val * 0 = 1 := congrArg (fun z : Cross ↦ z.val.1) he
    simp at ht
  have hcb := h c b fun t he ↦ by
    have ht : t.val * 0 = -1 := congrArg (fun z : Cross ↦ z.val.1) he
    simp at ht
  exact ⟨a, b, (hab.1.symm.trans hcb.1).trans
    ((hbc.2.symm.trans hac.2).trans (hca.1.symm.trans hba.1))⟩

private theorem real_argument (f : C(Cross × Cross, Circle)) :
    ∃ g : C(Cross × Cross, ℝ), ∀ p, Circle.exp (g p) = f p := by
  let H : C(I × Cross × Cross, Circle) :=
    ⟨fun z ↦ f (shrink z.1 z.2.1, shrink z.1 z.2.2), f.continuous.comp
      ((continuous_shrink.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).prodMk
        (continuous_shrink.comp (continuous_fst.prodMk (continuous_snd.comp continuous_snd))))⟩
  obtain ⟨t, ht⟩ := Circle.exp_surjective (f (center, center))
  let c := ContinuousMap.const (Cross × Cross) t
  have h₀ (z : Cross × Cross) : H (0, z) = Circle.exp (c z) := by
    change f (shrink 0 z.1, shrink 0 z.2) = Circle.exp t
    rw [shrink_zero, shrink_zero, ht]
  let G := Circle.isCoveringMap_exp.liftHomotopy H c h₀
  refine ⟨⟨fun z ↦ G (1, z), G.continuous.comp (continuous_const.prodMk continuous_id)⟩, ?_⟩
  intro z
  have e := congrFun (Circle.isCoveringMap_exp.liftHomotopy_lifts H c h₀) (1, z)
  change Circle.exp (G (1, z)) = f (shrink 1 z.1, shrink 1 z.2) at e
  rwa [shrink_one, shrink_one] at e

private theorem agree {a b : Cross} (p : Path (a, b) (b, a))
    (f : C(Cross × Cross, Circle)) : ∃ t, f (p t) = f (p t).swap := by
  obtain ⟨g, hg⟩ := real_argument f
  let h : C(I, ℝ) := ⟨fun t ↦ g (p t), g.continuous.comp p.continuous⟩
  let k : C(I, ℝ) := ⟨fun t ↦ g (p t).swap, g.continuous.comp
    (continuous_swap.comp p.continuous)⟩
  have h₀ : h 0 = k 1 := by simp [h, k]
  have h₁ : h 1 = k 0 := by simp [h, k]
  suffices he : ∃ t, h t = k t by
    obtain ⟨t, ht⟩ := he
    exact ⟨t, (hg _).symm.trans ((congrArg Circle.exp ht).trans (hg _))⟩
  rcases le_total (h 0) (h 1) with hle | hle
  · exact intermediate_value_univ₂ h.continuous k.continuous
      (h₁ ▸ hle : h 0 ≤ k 0) (h₀ ▸ hle : k 1 ≤ h 1)
  · exact intermediate_value_univ₂ h.continuous k.continuous
      (h₀ ▸ hle : h 1 ≤ k 1) (h₁ ▸ hle : k 0 ≤ h 0)

private def directions {Y : Type*} [TopologicalSpace Y] (f g : C(Y, ℂ))
    (hne : ∀ y, f y ≠ g y) : C(Y, Circle) where
  toFun y := ⟨NormedSpace.normalize (f y - g y), mem_sphere_zero_iff_norm.mpr
    (norm_normalize (sub_ne_zero.mpr (hne y)))⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact ((f.continuous.sub g.continuous).norm.inv₀
      (fun y ↦ norm_ne_zero_iff.mpr (sub_ne_zero.mpr (hne y)))).smul (f.continuous.sub g.continuous)

private theorem discrete_parameter {K : Type*} [TopologicalSpace K]
    (e : C(K × Cross, ℂ)) (he : Injective e) : DiscreteTopology K := by
  obtain ⟨a, b, p, hp⟩ := swap_path
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  let L : C(K × I, Circle) := directions
    ⟨fun z ↦ e (x, (p z.2).1), by fun_prop⟩
    ⟨fun z ↦ e (z.1, (p z.2).2), by fun_prop⟩
    (fun z h ↦ hp z.2 (congrArg Prod.snd (he h)))
  let R : C(K × I, Circle) := directions
    ⟨fun z ↦ e (x, (p z.2).2), by fun_prop⟩
    ⟨fun z ↦ e (z.1, (p z.2).1), by fun_prop⟩
    (fun z h ↦ hp z.2 (congrArg Prod.snd (he h)).symm)
  have hs : ({x} : Set K)ᶜ = Prod.fst '' {z | L z = R z} := by
    ext y
    constructor
    · intro hy
      let f : C(Cross × Cross, Circle) := directions
        ⟨fun z ↦ e (x, z.1), by fun_prop⟩ ⟨fun z ↦ e (y, z.2), by fun_prop⟩
        (fun _ h ↦ hy (congrArg Prod.fst (he h)).symm)
      obtain ⟨t, ht⟩ := agree p f
      exact ⟨(y, t), ht, rfl⟩
    · rintro ⟨⟨z, t⟩, hz, rfl⟩ (rfl : z = x)
      have hn : R (z, t) = -L (z, t) := by
        apply Subtype.ext
        change NormedSpace.normalize (e (z, (p t).2) - e (z, (p t).1)) =
          -NormedSpace.normalize (e (z, (p t).1) - e (z, (p t).2))
        rw [← NormedSpace.normalize_neg, neg_sub]
      exact Circle.neg_ne_self _ (hn.symm.trans hz.symm)
  rw [← isClosed_compl_iff, hs]
  exact isClosedMap_fst_of_compactSpace _ (isClosed_eq L.continuous R.continuous)

private def locate (u : ℝ) : ℝ := (1 + u) / 4

private def crosses : C(cantorSet × Cross, MengerCurve) where
  toFun p := ⟨![locate p.2.val.1, locate p.2.val.2, p.1.val], by
    have h {u : ℝ} (hu : |u| ≤ 1) : locate u ∈ Icc (0 : ℝ) 1 := by
      unfold locate
      constructor <;> linarith [(abs_le.mp hu).1, (abs_le.mp hu).2]
    rcases p.2.property.2.2 with ha | hb
    · refine line_mem _ 1 (h p.2.property.2.1) ?_
      intro j hj
      fin_cases j
      · change locate p.2.val.1 ∈ cantorSet
        simpa [locate, ha] using quarter_mem_cantorSet
      · exact (hj rfl).elim
      · exact p.1.property
    · refine line_mem _ 0 (h p.2.property.1) ?_
      intro j hj
      fin_cases j
      · exact (hj rfl).elim
      · change locate p.2.val.2 ∈ cantorSet
        simpa [locate, hb] using quarter_mem_cantorSet
      · exact p.1.property⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro i
    fin_cases i
    · change Continuous fun p : cantorSet × Cross ↦ (1 + p.2.val.1) / 4
      fun_prop
    · change Continuous fun p : cantorSet × Cross ↦ (1 + p.2.val.2) / 4
      fun_prop
    · exact continuous_subtypeVal.comp continuous_fst

private theorem crosses_injective : Injective crosses := by
  intro p q he
  refine Prod.ext (Subtype.ext (congrArg (fun x : MengerCurve ↦ x.val 2) he))
    (Subtype.ext (Prod.ext ?_ ?_))
  · have h : locate p.2.val.1 = locate q.2.val.1 := congrArg (fun x : MengerCurve ↦ x.val 0) he
    unfold locate at h
    linarith
  · have h : locate p.2.val.2 = locate q.2.val.2 := congrArg (fun x : MengerCurve ↦ x.val 1) he
    unfold locate at h
    linarith

private theorem small_copy (n : ℕ) (x : MengerCurve) :
    ∃ e : C(MengerCurve, MengerCurve), Injective e ∧ ∀ y, dist (e y) x ≤ (1 / 3 : ℝ) ^ n := by
  induction n generalizing x with
  | zero =>
    exact ⟨ContinuousMap.id _, injective_id, fun y ↦ by
      rw [pow_zero]
      exact dist_cube y.property x.property⟩
  | succ n ih =>
    obtain ⟨x, hx⟩ := x
    rw [self_similar] at hx
    obtain ⟨d, y, hy, rfl⟩ := mem_iUnion.mp hx
    obtain ⟨e, hi, hd⟩ := ih ⟨y, hy⟩
    refine ⟨⟨fun z ↦ ⟨step d (e z).val, step_mem d (e z).property⟩,
      ((continuous_step d).comp (continuous_subtypeVal.comp e.continuous)).subtype_mk _⟩,
      fun a b h ↦ hi (Subtype.ext (step_injective d (congrArg Subtype.val h))),
      fun z ↦ dist_step d (hd z)⟩

/-- No nonempty open subset of the Menger curve admits even a continuous injection
into the plane. -/
theorem nonplanar {U : Set MengerCurve} (ho : IsOpen U) (hu : U.Nonempty)
    (f : U → ℝ × ℝ) (hf : Continuous f) : ¬Injective f := by
  intro hi
  obtain ⟨x, hx⟩ := hu
  obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp (ho.mem_nhds hx)
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (show (1 / 3 : ℝ) < 1 by norm_num)
  obtain ⟨e, h, hd⟩ := small_copy n x
  let i : C(MengerCurve, U) := ⟨_, e.continuous.subtype_mk fun y ↦ he ((hd y).trans_lt hn)⟩
  have hi' : Injective i := fun _ _ hy ↦ h (congrArg Subtype.val hy)
  let E := Complex.equivRealProdCLM.symm
  have := discrete_parameter
    ⟨_, E.continuous.comp (hf.comp (i.continuous.comp crosses.continuous))⟩
    (E.injective.comp (hi.comp (hi'.comp crosses_injective)))
  have : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  have : Finite cantorSet := finite_of_compact_of_discrete
  have : Finite (ℕ → Bool) := Finite.of_surjective _
    cantorSetEquivNatToBool.surjective
  exact not_finite (ℕ → Bool)

end TopologyByExample.MengerCurve
