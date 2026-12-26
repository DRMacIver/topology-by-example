/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeIso

/-!
# Two small cubical spaces

For two vertices which are not adjacent the cubical space is the boundary of a square, hence a
circle. For a cycle of four vertices it is the product of two such circles. We compute the
isotypic parts of the rational homology of these two spaces: only the part on which every sign
change acts by minus one survives, in degree one for the circle; for the torus this part is a
line in degree two and vanishes in all other positive degrees.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CubeManifold

variable {V : Type} {adj : V → V → Prop} {S T T₁ T₂ : Set V}

/-- The homology of homeomorphic spaces is the same. -/
def homologyEquiv {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) (n : ℕ) :
    SingularHomology ℚ X n ≃ₗ[ℚ] SingularHomology ℚ Y n :=
  homotopyEquivSingularHomologyEquiv ℚ e.toHomotopyEquiv n

section Circle

/-- The point of the plane with two given coordinates. -/
def planePoint (x : V → ℝ) (u v : V) : ℂ := ⟨x u, x v⟩

theorem planePoint_ne {u v : V} (huv : u ≠ v) (hn : ¬adj u v) (x : Cubes adj S) :
    planePoint x.val u v ≠ 0 := by
  intro h
  have h1 : x.val u = 0 := congrArg Complex.re h
  have h2 : x.val v = 0 := congrArg Complex.im h
  exact hn (x.property.2.2 u v huv (by simp [h1]) (by simp [h2]))

theorem max_eq_one {u v : V} (huv : u ≠ v) (hn : ¬adj u v) (x : Cubes adj S) :
    max |x.val u| |x.val v| = 1 := by
  refine le_antisymm (max_le (x.property.1 u) (x.property.1 v)) ?_
  by_contra! h
  exact hn (x.property.2.2 u v huv ((le_max_left _ _).trans_lt h).ne
    ((le_max_right _ _).trans_lt h).ne)

/-- The radial projection of the boundary of the square to the circle. -/
def radial {u v : V} (huv : u ≠ v) (hn : ¬adj u v) (x : Cubes adj ({u, v} : Set V)) : Circle :=
  ⟨planePoint x.val u v / (‖planePoint x.val u v‖ : ℂ), by
    have := planePoint_ne huv hn x
    rw [Submonoid.unitSphere, ← SetLike.mem_coe]
    refine mem_sphere_zero_iff_norm.mpr ?_
    rw [norm_div, Complex.norm_real, norm_norm,
      div_self (norm_ne_zero_iff.mpr this)]⟩

theorem radial_continuous {u v : V} (huv : u ≠ v) (hn : ¬adj u v) :
    Continuous (radial (adj := adj) huv hn) := by
  have h (t : V) : Continuous fun x : Cubes adj ({u, v} : Set V) ↦ x.val t :=
    (continuous_apply t).comp continuous_subtypeVal
  have hp : Continuous fun x : Cubes adj ({u, v} : Set V) ↦ planePoint x.val u v :=
    Complex.equivRealProdCLM.symm.continuous.comp ((h u).prodMk (h v))
  refine Continuous.subtype_mk (hp.div (Complex.continuous_ofReal.comp hp.norm) fun x ↦ ?_) _
  exact Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr (planePoint_ne huv hn x))

theorem radial_injective {u v : V} (huv : u ≠ v) (hn : ¬adj u v) :
    Function.Injective (radial (adj := adj) huv hn) := by
  intro x y h
  have hx := norm_pos_iff.mpr (planePoint_ne huv hn x)
  have hy := norm_pos_iff.mpr (planePoint_ne huv hn y)
  set a := ‖planePoint x.val u v‖
  set b := ‖planePoint y.val u v‖
  have h1 : planePoint x.val u v / (a : ℂ) = planePoint y.val u v / (b : ℂ) :=
    congrArg Subtype.val h
  have h2 := congrArg Complex.re h1
  have h3 := congrArg Complex.im h1
  rw [Complex.div_ofReal_re, Complex.div_ofReal_re] at h2
  rw [Complex.div_ofReal_im, Complex.div_ofReal_im] at h3
  change x.val u / a = y.val u / b at h2
  change x.val v / a = y.val v / b at h3
  have h4 : max (|x.val u| / a) (|x.val v| / a) = max (|y.val u| / b) (|y.val v| / b) := by
    have e (r c : ℝ) (hc : 0 < c) : |r| / c = |r / c| := by rw [abs_div, abs_of_pos hc]
    rw [e _ _ hx, e _ _ hx, e _ _ hy, e _ _ hy, h2, h3]
  rw [max_div_div_right hx.le, max_div_div_right hy.le, max_eq_one huv hn, max_eq_one huv hn]
    at h4
  have h5 : a = b := by
    have := congrArg (·⁻¹) h4
    simpa using this
  rw [h5, div_left_inj₀ hy.ne'] at h2 h3
  refine Subtype.ext (funext fun t ↦ ?_)
  by_cases ht : t ∈ ({u, v} : Set V)
  · rcases ht with rfl | rfl
    · exact h2
    · exact h3
  · rw [x.property.2.1 t ht, y.property.2.1 t ht]

theorem radial_surjective {u v : V} (huv : u ≠ v) (hn : ¬adj u v) (hn' : ¬adj v u) :
    Function.Surjective (radial (adj := adj) huv hn) := by
  classical
  intro z
  let m := max |z.val.re| |z.val.im|
  have hm : 0 < m := by
    by_contra! h
    have h1 := abs_nonpos_iff.mp ((le_max_left _ _).trans h)
    have h2 := abs_nonpos_iff.mp ((le_max_right _ _).trans h)
    have h3 : z.val = 0 := Complex.ext h1 h2
    have h4 := Circle.norm_coe z
    rw [show (z : ℂ) = 0 from h3, norm_zero] at h4
    exact zero_ne_one h4
  let x : V → ℝ := fun t ↦ if t = u then z.val.re / m else if t = v then z.val.im / m else 1
  have xu : x u = z.val.re / m := by simp [x]
  have xv : x v = z.val.im / m := by simp [x, huv.symm]
  have ha (r : ℝ) (h : |r| ≤ m) : |r / m| ≤ 1 := by
    rw [abs_div, abs_of_pos hm]
    exact (div_le_one hm).mpr h
  have hk : |x u| = 1 ∨ |x v| = 1 := by
    rw [xu, xv, abs_div, abs_div, abs_of_pos hm]
    rcases max_choice |z.val.re| |z.val.im| with h | h
    · left; rw [show |z.val.re| = m from h.symm, div_self hm.ne']
    · right; rw [show |z.val.im| = m from h.symm, div_self hm.ne']
  have hx : x ∈ Cubes adj ({u, v} : Set V) := by
    refine ⟨fun t ↦ ?_, fun t ht ↦ ?_, fun s t hst h1 h2 ↦ ?_⟩
    · by_cases a : t = u
      · rw [a, xu]; exact ha _ (le_max_left _ _)
      · by_cases b : t = v
        · rw [b, xv]; exact ha _ (le_max_right _ _)
        · simp [x, a, b]
    · have a : t ≠ u := fun e ↦ ht (Or.inl e)
      have b : t ≠ v := fun e ↦ ht (Or.inr e)
      simp [x, a, b]
    · have key (t : V) (h : |x t| ≠ 1) : t = u ∨ t = v := by
        by_contra! hc
        exact h (by simp [x, hc.1, hc.2])
      rcases key s h1 with rfl | rfl <;> rcases key t h2 with rfl | rfl
      · exact absurd rfl hst
      · exact absurd hk (not_or.mpr ⟨h1, h2⟩)
      · exact absurd hk (not_or.mpr ⟨h2, h1⟩)
      · exact absurd rfl hst
  refine ⟨⟨x, hx⟩, Subtype.ext ?_⟩
  have h1 : planePoint x u v = z.val / (m : ℂ) := by
    apply Complex.ext
    · rw [Complex.div_ofReal_re]; exact xu
    · rw [Complex.div_ofReal_im]; exact xv
  change planePoint x u v / (‖planePoint x u v‖ : ℂ) = z.val
  have h2 : ‖planePoint x u v‖ = m⁻¹ := by
    rw [h1, norm_div, Complex.norm_real, Real.norm_of_nonneg hm.le,
      show ‖z.val‖ = 1 from Circle.norm_coe z, one_div]
  have hm' : (m : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hm.ne'
  rw [h2, h1, Complex.ofReal_inv, div_inv_eq_mul, div_mul_cancel₀ _ hm']

/-- The cubical space of two vertices which are not adjacent is a circle. -/
def circleHomeo {u v : V} (huv : u ≠ v) (hn : ¬adj u v) (hn' : ¬adj v u) :
    Cubes adj ({u, v} : Set V) ≃ₜ Circle :=
  (isHomeomorph_iff_continuous_bijective.mpr ⟨radial_continuous huv hn,
    radial_injective huv hn, radial_surjective huv hn hn'⟩).homeomorph

end Circle

section Product

open Classical in
/-- Forget the coordinates outside a smaller set. -/
def cut (_h : T₁ ⊆ T) : C(Cubes adj T, Cubes adj T₁) where
  toFun x := ⟨fun v ↦ if v ∈ T₁ then x.val v else 1, by
    refine ⟨fun v ↦ ?_, fun v hv ↦ ite_eq_right hv, fun u v huv hu hv ↦ ?_⟩
    · dsimp only
      split_ifs
      · exact x.property.1 v
      · simp
    · have key (t : V) (ht : |if t ∈ T₁ then x.val t else 1| ≠ 1) : |x.val t| ≠ 1 := by
        split_ifs at ht with a
        · exact ht
        · simp at ht
      exact x.property.2.2 u v huv (key u hu) (key v hv)⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun v ↦ ?_) _
    split_ifs
    · exact (continuous_apply v).comp continuous_subtypeVal
    · exact continuous_const

theorem cut_val (h : T₁ ⊆ T) (x : Cubes adj T) {v : V} (hv : v ∈ T₁) :
    (cut h x).val v = x.val v := ite_eq_left hv

/-- The cubical space of a smaller set of vertices is a subspace. -/
def incl (h : T₁ ⊆ T) : C(Cubes adj T₁, Cubes adj T) where
  toFun x := ⟨x.val, x.property.1, fun v hv ↦ x.property.2.1 v fun a ↦ hv (h a),
    x.property.2.2⟩
  continuous_toFun := continuous_subtypeVal.subtype_mk _

theorem cut_incl (h : T₁ ⊆ T) (x : Cubes adj T₁) : cut h (incl h x) = x := by
  refine Subtype.ext (funext fun v ↦ ?_)
  by_cases a : v ∈ T₁
  · exact cut_val h _ a
  · rw [(cut h _).property.2.1 v a, x.property.2.1 v a]

theorem cut_incl_const (h₁ : T₁ ⊆ T) (h₂ : T₂ ⊆ T) (hd : Disjoint T₁ T₂) (x : Cubes adj T₂) :
    cut h₁ (incl h₂ x) = ⟨1, one_mem⟩ := by
  refine Subtype.ext (funext fun v ↦ ?_)
  by_cases a : v ∈ T₁
  · exact (cut_val h₁ _ a).trans (x.property.2.1 v (disjoint_left.mp hd a))
  · exact (cut h₁ _).property.2.1 v a

theorem cut_comp_incl (h : T₁ ⊆ T) :
    (cut (adj := adj) h).comp (incl h) = ContinuousMap.id _ := ContinuousMap.ext (cut_incl h)

theorem cut_comp_incl_const (h₁ : T₁ ⊆ T) (h₂ : T₂ ⊆ T) (hd : Disjoint T₁ T₂) :
    (cut (adj := adj) h₁).comp (incl h₂) = ContinuousMap.const _ ⟨1, one_mem⟩ :=
  ContinuousMap.ext (cut_incl_const h₁ h₂ hd)

/-- The cubical space of a join is a product. -/
def joinHomeo (hd : Disjoint T₁ T₂) (hj : ∀ u ∈ T₁, ∀ v ∈ T₂, adj u v ∧ adj v u) :
    Cubes adj (T₁ ∪ T₂) ≃ₜ Cubes adj T₁ × Cubes adj T₂ where
  toFun x := (cut subset_union_left x, cut subset_union_right x)
  invFun p := ⟨fun v ↦ p.1.val v * p.2.val v, by
    have key (t : V) (ht : |p.1.val t * p.2.val t| ≠ 1) :
        (|p.1.val t| ≠ 1 ∧ t ∈ T₁) ∨ (|p.2.val t| ≠ 1 ∧ t ∈ T₂) := by
      by_cases a : t ∈ T₁
      · rw [p.2.property.2.1 t (disjoint_left.mp hd a), mul_one] at ht
        exact Or.inl ⟨ht, a⟩
      · rw [p.1.property.2.1 t a, one_mul] at ht
        exact Or.inr ⟨ht, by
          by_contra b
          rw [p.2.property.2.1 t b, abs_one] at ht
          exact ht rfl⟩
    refine ⟨fun v ↦ ?_, fun v hv ↦ ?_, fun u v huv hu hv ↦ ?_⟩
    · rw [abs_mul]
      exact (mul_le_mul (p.1.property.1 v) (p.2.property.1 v) (abs_nonneg _)
        zero_le_one).trans_eq (one_mul 1)
    · dsimp only
      rw [p.1.property.2.1 v fun a ↦ hv (Or.inl a), p.2.property.2.1 v fun a ↦ hv (Or.inr a),
        one_mul]
    · rcases key u hu with ⟨a, a'⟩ | ⟨a, a'⟩ <;> rcases key v hv with ⟨b, b'⟩ | ⟨b, b'⟩
      · exact p.1.property.2.2 u v huv a b
      · exact (hj u a' v b').1
      · exact (hj v b' u a').2
      · exact p.2.property.2.2 u v huv a b⟩
  left_inv x := by
    refine Subtype.ext (funext fun v ↦ ?_)
    change (cut subset_union_left x).val v * (cut subset_union_right x).val v = x.val v
    by_cases a : v ∈ T₁
    · rw [cut_val _ _ a, (cut subset_union_right x).property.2.1 v (disjoint_left.mp hd a),
        mul_one]
    · rw [(cut subset_union_left x).property.2.1 v a, one_mul]
      by_cases b : v ∈ T₂
      · exact cut_val _ _ b
      · rw [(cut subset_union_right x).property.2.1 v b,
          x.property.2.1 v (not_or.mpr ⟨a, b⟩)]
  right_inv p := by
    refine Prod.ext (Subtype.ext (funext fun v ↦ ?_)) (Subtype.ext (funext fun v ↦ ?_))
    · by_cases a : v ∈ T₁
      · refine (cut_val _ _ a).trans ?_
        change p.1.val v * p.2.val v = _
        rw [p.2.property.2.1 v (disjoint_left.mp hd a), mul_one]
      · rw [p.1.property.2.1 v a]
        exact (cut subset_union_left _).property.2.1 v a
    · by_cases a : v ∈ T₂
      · refine (cut_val _ _ a).trans ?_
        change p.1.val v * p.2.val v = _
        rw [p.1.property.2.1 v (disjoint_right.mp hd a), one_mul]
      · rw [p.2.property.2.1 v a]
        exact (cut subset_union_right _).property.2.1 v a
  continuous_toFun := (cut _).continuous.prodMk (cut _).continuous
  continuous_invFun := by
    refine Continuous.subtype_mk (continuous_pi fun v ↦ ?_) _
    exact ((continuous_apply v).comp (continuous_subtypeVal.comp continuous_fst)).mul
      ((continuous_apply v).comp (continuous_subtypeVal.comp continuous_snd))

end Product

section Homology

variable {n : ℕ}

/-- A constant map is zero on homology in positive degrees. -/
theorem hm_const {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (y : Y) (hn : 1 ≤ n)
    (z : SingularHomology ℚ X n) : hm (ContinuousMap.const X y) n z = 0 := by
  have h := hm_comp (ContinuousMap.const Unit y) (ContinuousMap.const X ()) n z
  have := contractible_singularHomology_subsingleton (X := Unit) ℚ hn
  rw [Subsingleton.elim (hm (ContinuousMap.const X ()) n z) 0, map_zero] at h
  exact h

theorem circle_one {u v : V} (huv : u ≠ v) (hn : ¬adj u v) (hn' : ¬adj v u) :
    Module.finrank ℚ (SingularHomology ℚ (Cubes adj ({u, v} : Set V)) 1) = 1 := by
  rw [((homologyEquiv (circleHomeo huv hn hn') 1).trans
    (singularHomologyCircleEquiv ℚ).2.1).finrank_eq, Module.finrank_self]

theorem circle_high {u v : V} (huv : u ≠ v) (hn : ¬adj u v) (hn' : ¬adj v u) (h : 2 ≤ n) :
    Subsingleton (SingularHomology ℚ (Cubes adj ({u, v} : Set V)) n) := by
  have := (singularHomologyCircleEquiv ℚ).2.2 n h
  exact (homologyEquiv (circleHomeo huv hn hn') n).toEquiv.subsingleton

/-- Two pairs of opposite vertices in a cycle of length four. -/
structure Square (adj : V → V → Prop) (a b c d : V) : Prop where
  /-- The first pair is not adjacent. -/
  first : a ≠ b ∧ ¬adj a b ∧ ¬adj b a
  /-- The second pair is not adjacent. -/
  second : c ≠ d ∧ ¬adj c d ∧ ¬adj d c
  /-- The two pairs are disjoint. -/
  disjoint : a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d
  /-- Vertices from different pairs are adjacent. -/
  join : ∀ u ∈ ({a, b} : Set V), ∀ v ∈ ({c, d} : Set V), adj u v ∧ adj v u

variable {a b c d : V}

theorem Square.sets_disjoint (h : Square adj a b c d) :
    Disjoint ({a, b} : Set V) ({c, d} : Set V) := by
  obtain ⟨h1, h2, h3, h4⟩ := h.disjoint
  simp [h1.symm, h2.symm, h3.symm, h4.symm]

/-- The cubical space of a cycle of length four is a torus. -/
def Square.torusHomeo (h : Square adj a b c d) :
    Cubes adj (({a, b} : Set V) ∪ {c, d}) ≃ₜ Circle × Circle :=
  (joinHomeo h.sets_disjoint h.join).trans
    ((circleHomeo h.first.1 h.first.2.1 h.first.2.2).prodCongr
      (circleHomeo h.second.1 h.second.2.1 h.second.2.2))

theorem Square.homology_one (h : Square adj a b c d) :
    Module.finrank ℚ (SingularHomology ℚ (Cubes adj (({a, b} : Set V) ∪ {c, d})) 1) = 2 := by
  rw [((homologyEquiv h.torusHomeo 1).trans (singularHomologyTorusEquiv ℚ).2.1).finrank_eq]
  simp

theorem Square.homology_two (h : Square adj a b c d) :
    Module.finrank ℚ (SingularHomology ℚ (Cubes adj (({a, b} : Set V) ∪ {c, d})) 2) = 1 := by
  rw [((homologyEquiv h.torusHomeo 2).trans (singularHomologyTorusEquiv ℚ).2.2.1).finrank_eq,
    Module.finrank_self]

theorem Square.homology_high (h : Square adj a b c d) (hn : 3 ≤ n) :
    Subsingleton (SingularHomology ℚ (Cubes adj (({a, b} : Set V) ∪ {c, d})) n) := by
  have := (singularHomologyTorusEquiv ℚ).2.2.2 n hn
  exact (homologyEquiv h.torusHomeo n).toEquiv.subsingleton

/-- The two projections of the torus detect its first homology. -/
theorem Square.injective (h : Square adj a b c d) : Function.Injective
    ((hm (cut (adj := adj) (subset_union_left (s := ({a, b} : Set V)) (t := {c, d}))) 1).prod
      (hm (cut subset_union_right) 1)) := by
  have f1 := circle_one h.first.1 h.first.2.1 h.first.2.2
  have f2 := circle_one h.second.1 h.second.2.1 h.second.2.2
  have f := h.homology_one
  have := Module.finite_of_finrank_eq_succ f1
  have := Module.finite_of_finrank_eq_succ f2
  have := Module.finite_of_finrank_eq_succ f
  refine (LinearMap.injective_iff_surjective_of_finrank_eq_finrank ?_).mpr ?_
  · rw [f, Module.finrank_prod, f1, f2]
  · rintro ⟨x, y⟩
    refine ⟨hm (incl subset_union_left) 1 x + hm (incl subset_union_right) 1 y, ?_⟩
    have e1 := cut_comp_incl (adj := adj) (subset_union_left (s := ({a, b} : Set V)) (t := {c, d}))
    have e2 := cut_comp_incl (adj := adj) (subset_union_right (s := ({a, b} : Set V)) (t := {c, d}))
    have e3 := cut_comp_incl_const (adj := adj)
      (subset_union_left (s := ({a, b} : Set V)) (t := {c, d})) subset_union_right h.sets_disjoint
    have e4 := cut_comp_incl_const (adj := adj)
      (subset_union_right (s := ({a, b} : Set V)) (t := {c, d})) subset_union_left
        h.sets_disjoint.symm
    refine Prod.ext ?_ ?_
    · change hm (cut subset_union_left) 1 (_ + _) = x
      rw [map_add, ← hm_comp, ← hm_comp, e1, e3, hm_id, hm_const _ le_rfl, add_zero]
    · change hm (cut subset_union_right) 1 (_ + _) = y
      rw [map_add, ← hm_comp, ← hm_comp, e2, e4, hm_id, hm_const _ le_rfl, zero_add]

variable [DecidableEq V]

theorem cut_flip (h : T₁ ⊆ T) {v : V} (hv : v ∈ T) (hv' : v ∉ T₁) :
    (cut (adj := adj) h).comp (flip v hv) = cut h := by
  ext x : 1
  refine Subtype.ext (funext fun u ↦ ?_)
  by_cases a : u ∈ T₁
  · refine (cut_val h _ a).trans ((Function.update_of_ne ?_ _ _).trans (cut_val h x a).symm)
    rintro rfl
    exact hv' a
  · exact ((cut h _).property.2.1 u a).trans ((cut h x).property.2.1 u a).symm

/-- No class of degree one on the torus is reversed by all sign changes. -/
theorem Square.vanish_one (h : Square adj a b c d) :
    Vanish adj (({a, b} : Set V) ∪ {c, d}) (({a, b} : Set V) ∪ {c, d}) 1 := by
  intro z hz _
  have key {T₁ : Set V} (hT : T₁ ⊆ ({a, b} : Set V) ∪ {c, d}) (v : V)
      (hv : v ∈ ({a, b} : Set V) ∪ {c, d}) (hv' : v ∉ T₁) : hm (cut (adj := adj) hT) 1 z = 0 := by
    have e := hm_comp (cut hT) (flip v hv) 1 z
    rw [cut_flip hT hv hv', hz v hv hv, map_neg] at e
    have : (2 : ℚ) • hm (cut hT) 1 z = 0 := by
      rw [two_smul]
      nth_rewrite 1 [e]
      exact neg_add_cancel _
    exact (smul_eq_zero.mp this).resolve_left two_ne_zero
  refine h.injective ((Prod.ext ?_ ?_).trans (map_zero _).symm)
  · exact key _ c (by simp) (disjoint_right.mp h.sets_disjoint (by simp))
  · exact key _ a (by simp) (disjoint_left.mp h.sets_disjoint (by simp))

end Homology

end TopologyByExample.OpenProblems.Resolved.CubeManifold
