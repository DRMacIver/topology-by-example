/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Presentation.Cone

/-!
# Acyclic mapping cones

Deleting the cone point leaves a space homotopy equivalent to the target. Deleting
the target gives a contractible cap. Their overlap retracts to the source, and the
inclusion of this overlap into the lower part realizes the attaching map. Thus a
homology equivalence gives an acyclic mapping cone by Mayer–Vietoris.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Topology Filter Function CategoryTheory
open scoped unitInterval

namespace TopologyByExample.Presentation.MapCone

variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, B))

private theorem mul_ne_one (t u : I) (h : u ≠ 1) : t * u ≠ 1 :=
  ne_of_lt (lt_of_le_of_lt unitInterval.mul_le_right (lt_of_le_of_ne le_top h))

private theorem rise_ne_zero (t u : I) (h : u ≠ 0) : σ (t * σ u) ≠ 0 := by
  intro e
  have hw := congrArg unitInterval.symm e
  rw [unitInterval.symm_symm, unitInterval.symm_zero] at hw
  apply mul_ne_one t (σ u) _ hw
  intro he
  apply h
  simpa using congrArg unitInterval.symm he

private theorem lift_continuous {U : Set (MapCone f)} (ho : IsOpen U)
    (H : I × U → U) (g : I × B → MapCone f) (k : I × (A × I) → MapCone f)
    (hg : Continuous g) (hk : Continuous k)
    (hi : ∀ t b (h : incl f b ∈ U), (H (t, ⟨incl f b, h⟩)).val = g (t, b))
    (hc : ∀ t x (h : cyl f x ∈ U), (H (t, ⟨cyl f x, h⟩)).val = k (t, x)) :
    Continuous H := by
  apply ((quotient_mk f).restrictPreimage_isOpen ho).continuous_lift_prod_right
  apply Continuous.subtype_mk
  let E : I × (B ⊕ (A × I)) ≃ₜ (I × B) ⊕ (I × (A × I)) := Homeomorph.prodSumDistrib
  have h := ((hg.sumElim hk).comp E.continuous).comp
    (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd) :
      Continuous (fun z : I × (mk f ⁻¹' U) ↦ (z.1, z.2.val)))
  apply h.congr
  rintro ⟨t, ⟨b | x, hx⟩⟩
  · exact (hi t b hx).symm
  · exact (hc t x hx).symm

variable [Nonempty A]

/-- The complement of the target contracts to the apex. -/
theorem contractible_upper : ContractibleSpace (upper f) := by
  let H : I × upper f → upper f := fun p ↦
    ⟨cyl f (base f p.2.val, σ (p.1 * σ (height f p.2.val))),
      rise_ne_zero p.1 _ p.2.property⟩
  have hc : Continuous H := by
    apply lift_continuous f (isOpen_upper f) H (fun p ↦ incl f p.2)
      (fun p ↦ cyl f (p.2.1, σ (p.1 * σ p.2.2))) (by fun_prop) (by fun_prop)
    · exact fun _ _ h ↦ (h rfl).elim
    · intro t x h
      change cyl f (base f (cyl f x), σ (t * σ x.2)) = _
      by_cases he : x.2 = 1
      · simp [he]
      rw [base_cyl f x h he]
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨⟨apex f, one_ne_zero⟩, ⟨ContinuousMap.Homotopy.symm
    ⟨⟨H, hc⟩, fun z ↦ ?_, fun z ↦ ?_⟩⟩⟩
  · apply Subtype.ext
    change cyl f (_, σ ((0 : I) * _)) = apex f
    simp
  · apply Subtype.ext
    change cyl f (_, σ ((1 : I) * _)) = z.val
    simp only [one_mul, unitInterval.symm_symm, cyl_base_height f z.property]

private def shrink (t : I) (z : lower f) : MapCone f :=
  if height f z.val = 0 then incl f (proj f z.val)
  else cyl f (base f z.val, t * height f z.val)

private theorem shrink_mem (t : I) (z : lower f) : shrink f t z ∈ lower f := by
  unfold shrink
  split
  · exact zero_ne_one
  · exact mul_ne_one t _ z.property

private theorem shrink_cyl (t : I) (x : A × I) (h : cyl f x ∈ lower f) :
    shrink f t ⟨cyl f x, h⟩ = cyl f (x.1, t * x.2) := by
  unfold shrink
  split
  · rename_i e
    change x.2 = 0 at e
    rw [proj_cyl f x h, e, mul_zero, cyl_zero]
  · rename_i e
    rw [base_cyl f x e h, height_cyl]

/-- The punctured cone deformation retracts onto the target. -/
def lowerEquiv : ContinuousMap.HomotopyEquiv (lower f) B where
  toFun := ⟨fun z ↦ proj f z.val, (continuousOn_proj f).comp_continuous continuous_subtypeVal
    fun z ↦ z.property⟩
  invFun := ⟨fun b ↦ ⟨incl f b, zero_ne_one⟩, by fun_prop⟩
  left_inv := by
    let H : I × lower f → lower f := fun z ↦ ⟨shrink f z.1 z.2, shrink_mem f z.1 z.2⟩
    have hc : Continuous H := by
      apply lift_continuous f (isOpen_lower f) H (fun p ↦ incl f p.2)
        (fun p ↦ cyl f (p.2.1, p.1 * p.2.2)) (by fun_prop) (by fun_prop)
      · intro t b h
        change shrink f t ⟨incl f b, h⟩ = incl f b
        simp [shrink]
      exact shrink_cyl f
    refine ⟨⟨⟨H, hc⟩, fun z ↦ ?_, fun z ↦ ?_⟩⟩
    · apply Subtype.ext
      change shrink f 0 z = incl f (proj f z.val)
      unfold shrink
      split
      · rfl
      · rename_i h
        have e := congrArg (proj f) (cyl_base_height f h)
        rw [proj_cyl f (base f z.val, height f z.val) z.property] at e
        rw [zero_mul, cyl_zero]
        exact congrArg (incl f) e
    · apply Subtype.ext
      change shrink f 1 z = z.val
      unfold shrink
      split
      · rename_i h
        exact (eq_incl_of_height_zero f h).symm
      · rename_i h
        rw [one_mul, cyl_base_height f h]
  right_inv := by
    convert ContinuousMap.Homotopic.refl (ContinuousMap.id B) using 1
    ext b
    exact proj_incl f b

private def mid : I := ⟨1 / 2, by norm_num, by norm_num⟩

private theorem mid_ne_zero : mid ≠ 0 :=
  unitInterval.coe_ne_zero.mp (by norm_num [mid])

private theorem mid_ne_one : mid ≠ 1 :=
  unitInterval.coe_ne_one.mp (by norm_num [mid])

private theorem blend_mem {s : I} (h1 : s ≠ 1) (h0 : s ≠ 0) (t : I) :
    Icc.convexComb mid s t ≠ 1 ∧ Icc.convexComb mid s t ≠ 0 := by
  have hs : s ∈ Ioo (0 : I) 1 :=
    ⟨lt_of_le_of_ne bot_le (Ne.symm h0), lt_of_le_of_ne le_top h1⟩
  have hm : mid ∈ Ioo (0 : I) 1 :=
    ⟨lt_of_le_of_ne bot_le (Ne.symm mid_ne_zero), lt_of_le_of_ne le_top mid_ne_one⟩
  have hi : Icc.convexComb mid s t ∈ Ioo (0 : I) 1 := by
    rcases le_total mid s with h | h
    · exact ⟨hm.1.trans_le (Icc.le_convexComb h t), (Icc.convexComb_le h t).trans_lt hs.2⟩
    rw [← Icc.convexComb_symm]
    exact ⟨hs.1.trans_le (Icc.le_convexComb h _), (Icc.convexComb_le h _).trans_lt hm.2⟩
  exact ⟨hi.2.ne, hi.1.ne'⟩

/-- The open cylinder is homotopy equivalent to its middle slice. -/
def interEquiv : ContinuousMap.HomotopyEquiv (lower f ∩ upper f : Set _) A where
  toFun := ⟨fun z ↦ base f z.val, (continuousOn_base f).comp_continuous continuous_subtypeVal
    fun z ↦ ⟨z.property.2, z.property.1⟩⟩
  invFun := ⟨fun a ↦ ⟨cyl f (a, mid), mid_ne_one, mid_ne_zero⟩, by fun_prop⟩
  left_inv := by
    let H : I × (lower f ∩ upper f : Set _) → (lower f ∩ upper f : Set _) := fun z ↦
      ⟨cyl f (base f z.2.val, Icc.convexComb mid (height f z.2.val) z.1),
        blend_mem z.2.property.1 z.2.property.2 z.1⟩
    have hc : Continuous H := by
      apply Continuous.subtype_mk
      apply (continuous_cyl f).comp
      apply Continuous.prodMk
      · exact (continuousOn_base f).comp_continuous (by fun_prop)
          fun z ↦ ⟨z.2.property.2, z.2.property.1⟩
      · exact Icc.continuous_convexComb_prod.comp
          (continuous_const.prodMk
            (((continuous_height f).comp (continuous_subtypeVal.comp continuous_snd)).prodMk
              continuous_fst))
    refine ⟨⟨⟨H, hc⟩, fun z ↦ ?_, fun z ↦ ?_⟩⟩
    · apply Subtype.ext
      change cyl f (_, Icc.convexComb mid _ 0) = cyl f (base f z.val, mid)
      rw [Icc.convexComb_zero]
    · apply Subtype.ext
      change cyl f (_, Icc.convexComb mid _ 1) = z.val
      rw [Icc.convexComb_one, cyl_base_height f z.property.2]
  right_inv := by
    convert ContinuousMap.Homotopic.refl (ContinuousMap.id A) using 1
    ext a
    exact base_cyl f (a, mid) mid_ne_zero mid_ne_one

instance [PathConnectedSpace B] : PathConnectedSpace (MapCone f) := by
  have := contractible_upper f
  have := pathConnectedSpace_of_homotopyEquiv (lowerEquiv f)
  have hu : IsPathConnected (lower f) := isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  have hv : IsPathConnected (upper f) := isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  exact pathConnectedSpace_iff_univ.mpr ((cover f) ▸ hu.union hv
    ⟨cyl f (Classical.arbitrary A, mid), mid_ne_one, mid_ne_zero⟩)

private theorem triangle : (lowerEquiv f).toFun.comp (mvInclUVToU (lower f) (upper f)) =
    f.comp (interEquiv f).toFun := by
  ext z
  change proj f z.val = f (base f z.val)
  have h := proj_cyl f (base f z.val, height f z.val) z.property.1
  rw [cyl_base_height f z.property.2] at h
  exact h

private theorem incl_bijective (n : ℕ) (h : Bijective (singularHomologyMap ℤ f n)) :
    Bijective (singularHomologyMap ℤ (mvInclUVToU (lower f) (upper f)) n) := by
  let i := singularHomologyMap ℤ (mvInclUVToU (lower f) (upper f)) n
  let p := homotopyEquivSingularHomologyEquiv ℤ (lowerEquiv f) n
  let q := homotopyEquivSingularHomologyEquiv ℤ (interEquiv f) n
  have he : (⇑p) ∘ i = (singularHomologyMap ℤ f n) ∘ q := by
    have hcomp := congrArg (fun g ↦ singularHomologyMap ℤ g n) (triangle f)
    rw [singularHomologyMap_comp, singularHomologyMap_comp] at hcomp
    exact funext fun x ↦ congrArg (fun k ↦ k x) hcomp
  have hb : Bijective ((⇑p) ∘ i) := he.symm ▸ h.comp q.bijective
  refine ⟨fun a b hab ↦ hb.1 (congrArg p hab), fun b ↦ ?_⟩
  obtain ⟨a, ha⟩ := hb.2 (p b)
  exact ⟨a, p.injective ha⟩

omit [Nonempty A] in
private theorem subsingleton_of_cover {X : Type} [TopologicalSpace X] {U V : Set X}
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [ContractibleSpace V] [PathConnectedSpace (U ∩ V : Set X)]
    (h : ∀ m, 1 ≤ m → Bijective (singularHomologyMap ℤ (mvInclUVToU U V) m)) (n : ℕ) :
    Subsingleton (SingularHomology ℤ X (n + 1)) := by
  have hinj : Injective (singularHomologyMap ℤ (mvInclUVToU U V) n) := by
    cases n with
    | zero =>
      intro a b hab
      have he := congrArg (singularHomologyZeroAug ℤ U) hab
      rw [singularHomologyZeroAug_naturality, singularHomologyZeroAug_naturality] at he
      exact (pathConnectedSingularHomologyZeroEquiv ℤ).injective he
    | succ m => exact (h _ (by omega)).1
  have hz (x : SingularHomology ℤ X (n + 1)) : x = 0 := by
    have hh := (mayerVietoris_exact_left ℤ hU hV hUV n _).mpr ⟨x, rfl⟩
    have hδ : mayerVietorisBoundary ℤ hU hV hUV n x = 0 := by
      apply hinj
      exact (congrArg Prod.fst hh).trans
        ((singularHomologyMap ℤ (mvInclUVToU U V) n).hom.map_zero.symm)
    obtain ⟨p, hp⟩ := (mayerVietoris_exact_right ℤ hU hV hUV n x).mp hδ
    obtain ⟨y, hy⟩ := (h (n + 1) (by omega)).2 p.1
    have : Subsingleton (SingularHomology ℤ V (n + 1)) :=
      contractible_singularHomology_subsingleton ℤ (by omega)
    rw [← hp]
    exact (mayerVietoris_exact_mid ℤ hU hV hUV _ p).mpr
      ⟨y, Prod.ext hy (Subsingleton.elim _ _)⟩
  exact ⟨fun a b ↦ (hz a).trans (hz b).symm⟩

omit [Nonempty A] in
/-- The mapping cone of a map between path-connected spaces inducing isomorphisms
on integral homology in every positive degree is acyclic. -/
theorem acyclic [PathConnectedSpace A] [PathConnectedSpace B]
    (h : ∀ n : ℕ, 1 ≤ n → Bijective (singularHomologyMap ℤ f n)) :
    AcyclicSpace (MapCone f) := by
  have := contractible_upper f
  have := pathConnectedSpace_of_homotopyEquiv (interEquiv f)
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  cases n with
  | zero => omega
  | succ n =>
    exact subsingleton_of_cover (isOpen_lower f) (isOpen_upper f) (cover f)
      (fun m hm ↦ incl_bijective f m (h m hm)) n

end TopologyByExample.Presentation.MapCone
