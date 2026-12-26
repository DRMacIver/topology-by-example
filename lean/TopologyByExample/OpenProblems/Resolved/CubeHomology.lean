/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeSpace
public import TopologyByExample.OpenProblems.Resolved.HomologySwap

/-!
# Isotypic rational homology of the cubical space of a graph

Sign changes act on the rational homology of a cubical space. Given a set `S` of coordinates,
consider the classes which change sign under the reflections in `S` and are fixed by the
others. We show that a coordinate outside `S` can be removed without creating such classes,
and that the same holds for a coordinate of `S` which is dominated by another coordinate of
`S`, that is, whose neighbours are all neighbours of the other one. In both cases the class is
compared with its images under maps which act by different signs on the two halves of the
space, by exchanging the halves in homology.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory

namespace TopologyByExample.OpenProblems.Resolved.CubeManifold

section Maps

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- The linear map induced on rational homology. -/
def hm (f : C(X, Y)) (n : ℕ) : SingularHomology ℚ X n →ₗ[ℚ] SingularHomology ℚ Y n :=
  (singularHomologyMap ℚ f n).hom

theorem hm_comp (g : C(Y, Z)) (f : C(X, Y)) (n : ℕ) (z : SingularHomology ℚ X n) :
    hm (g.comp f) n z = hm g n (hm f n z) := by
  rw [hm, singularHomologyMap_comp]
  rfl

theorem hm_homotopic {f g : C(X, Y)} (h : f.Homotopic g) (n : ℕ) : hm f n = hm g n := by
  rw [hm, singularHomologyMap_congr_homotopic ℚ h, hm]

theorem hm_id (n : ℕ) (z : SingularHomology ℚ X n) : hm (ContinuousMap.id X) n z = z := by
  rw [hm, singularHomologyMap_id]
  rfl

theorem hm_swap {U V : Set X} (ho : IsOpen U) (ho' : IsOpen V) (hc : U ∪ V = univ)
    {f₁ f₂ g₁ g₂ : C(X, Y)}
    (hU : ∀ x ∈ U, f₁ x = g₁ x ∧ f₂ x = g₂ x) (hV : ∀ x ∈ V, f₁ x = g₂ x ∧ f₂ x = g₁ x)
    (n : ℕ) (z : SingularHomology ℚ X n) :
    hm f₁ n z + hm f₂ n z = hm g₁ n z + hm g₂ n z := by
  have h := congrArg ModuleCat.Hom.hom (homology_swap ho ho' hc hU hV ℚ n)
  exact LinearMap.congr_fun h z

end Maps

/-- The negative part of the flattened coordinate. -/
def lo (t : ℝ) : ℝ := min (2 * t + 1) 0

/-- The positive part of the flattened coordinate. -/
def hi (t : ℝ) : ℝ := max (2 * t - 1) 0

theorem continuous_lo : Continuous lo := by unfold lo; fun_prop

theorem continuous_hi : Continuous hi := by unfold hi; fun_prop

theorem lo_hi {t : ℝ} (h : |t| ≤ 1) :
    (-1 ≤ lo t ∧ lo t ≤ 0 ∧ hi t = 0) ∨ (lo t = 0 ∧ 0 ≤ hi t ∧ hi t ≤ 1) := by
  obtain ⟨a, b⟩ := abs_le.mp h
  unfold lo hi
  rcases le_total t 0 with h0 | h0
  · refine Or.inl ⟨le_min (by linarith) (by norm_num), min_le_right _ _, ?_⟩
    exact max_eq_right (by linarith)
  · refine Or.inr ⟨min_eq_right (by linarith), le_max_right _ _, ?_⟩
    exact max_le (by linarith) (by norm_num)

theorem lo_hi_ends {t : ℝ} (h : |t| = 1) :
    (lo t = -1 ∧ hi t = 0 ∧ t = -1) ∨ (lo t = 0 ∧ hi t = 1 ∧ t = 1) := by
  rcases (abs_eq zero_le_one).mp h with rfl | rfl
  · right; norm_num [lo, hi]
  · left; norm_num [lo, hi]

theorem lo_zero {t : ℝ} (h : -(1 / 2) < t) : lo t = 0 := min_eq_right (by linarith)

theorem hi_zero {t : ℝ} (h : t < 1 / 2) : hi t = 0 := max_eq_right (by linarith)

/-- The sign attached to a Boolean value. -/
def sg (b : Bool) : ℝ := if b then -1 else 1

@[simp] theorem abs_sg (b : Bool) : |sg b| = 1 := by cases b <;> simp [sg]

theorem sg_cases (b : Bool) : sg b = 1 ∨ sg b = -1 := by cases b <;> simp [sg]

variable {V : Type} {adj : V → V → Prop} {S T : Set V} [DecidableEq V]

/-- The coordinate `w` dominates `v`: whatever is equal or adjacent to `v` is adjacent to `w`,
unless it is `w` itself. The coordinate `w` may be missing. -/
def Dominated (adj : V → V → Prop) (T : Set V) (v : V) (w : Option V) : Prop :=
  ∀ w', w = some w' → w' ∈ T ∧ ∀ u ∈ T, u ≠ w' → (u = v ∨ adj v u) → adj u w' ∧ adj w' u

/-- The coordinates of a map which flattens the coordinate `v`, applies signs to it and to `w`
on either half, and shrinks `w` to zero in the middle. -/
def turnFun (v : V) (w : Option V) (a b c d : Bool) (x : V → ℝ) (u : V) : ℝ :=
  if u = v then sg a * lo (x v) + sg c * hi (x v)
  else if w = some u then (sg d * hi (x v) - sg b * lo (x v)) * x u else x u

theorem turn_abs {t : ℝ} (h : |t| ≤ 1) (a c : Bool) : |sg a * lo t + sg c * hi t| ≤ 1 ∧
    |sg c * hi t - sg a * lo t| ≤ 1 := by
  rcases lo_hi h with ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ <;> rcases sg_cases a with e | e <;>
    rcases sg_cases c with e' | e' <;> simp only [e, e', h1, h3, abs_le] <;>
    constructor <;> constructor <;> linarith

theorem turn_ends {t : ℝ} (h : |t| = 1) (a c : Bool) : |sg a * lo t + sg c * hi t| = 1 ∧
    |sg c * hi t - sg a * lo t| = 1 := by
  rcases lo_hi_ends h with ⟨h1, h2, _⟩ | ⟨h1, h2, _⟩ <;> simp [h1, h2]

theorem turn_mem {v : V} {w : Option V} (hv : v ∈ T) (hd : Dominated adj T v w)
    (a b c d : Bool) {x : V → ℝ} (hx : x ∈ Cubes adj T) :
    turnFun v w a b c d x ∈ Cubes adj T := by
  have hT (u : V) (hu : |x u| ≠ 1) : u ∈ T := by
    by_contra hc
    exact hu (by rw [hx.2.1 u hc, abs_one])
  have hf (u : V) (hu : |turnFun v w a b c d x u| ≠ 1) :
      |x u| ≠ 1 ∨ (w = some u ∧ u ≠ v ∧ |x v| ≠ 1) := by
    by_contra! hc
    obtain ⟨h1, h2⟩ := hc
    apply hu
    unfold turnFun
    split_ifs with e e'
    · subst e; exact (turn_ends h1 a c).1
    · rw [abs_mul, h1, (turn_ends (h2 e' e) b d).2, mul_one]
    · exact h1
  refine ⟨fun u ↦ ?_, fun u hu ↦ ?_, fun u u' huu hu hu' ↦ ?_⟩
  · unfold turnFun
    split_ifs with e e'
    · exact (turn_abs (hx.1 v) a c).1
    · rw [abs_mul]
      exact (mul_le_mul (turn_abs (hx.1 v) b d).2 (hx.1 u) (abs_nonneg _)
        zero_le_one).trans_eq (one_mul 1)
    · exact hx.1 u
  · have h1 : u ≠ v := fun e ↦ hu (e ▸ hv)
    have h2 : w ≠ some u := fun e ↦ hu (hd u e).1
    simp only [turnFun, h1, h2, ite_false]
    exact hx.2.1 u hu
  · rcases hf u hu with h | ⟨h, h1, h2⟩ <;> rcases hf u' hu' with h' | ⟨h', h1', h2'⟩
    · exact hx.2.2 u u' huu h h'
    · refine ((hd u' h').2 u (hT u h) huu ?_).1
      by_cases e : u = v
      · exact Or.inl e
      · exact Or.inr (hx.2.2 v u (Ne.symm e) h2' h)
    · refine ((hd u h).2 u' (hT u' h') huu.symm ?_).2
      by_cases e : u' = v
      · exact Or.inl e
      · exact Or.inr (hx.2.2 v u' (Ne.symm e) h2 h')
    · exact absurd (Option.some_injective _ (h.symm.trans h')) huu

/-- The map of the cubical space given by `turnFun`. -/
def turn {v : V} {w : Option V} (hv : v ∈ T) (hd : Dominated adj T v w) (a b c d : Bool) :
    C(Cubes adj T, Cubes adj T) where
  toFun x := ⟨turnFun v w a b c d x.val, turn_mem hv hd a b c d x.property⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun u ↦ ?_) _
    have hc (u : V) : Continuous fun x : Cubes adj T ↦ x.val u :=
      (continuous_apply u).comp continuous_subtypeVal
    have h1 := continuous_lo.comp (hc v)
    have h2 := continuous_hi.comp (hc v)
    unfold turnFun
    split_ifs
    · exact (continuous_const.mul h1).add (continuous_const.mul h2)
    · exact ((continuous_const.mul h2).sub (continuous_const.mul h1)).mul (hc u)
    · exact hc u

section Homology

variable {v : V} {w : Option V} (hv : v ∈ T) (hd : Dominated adj T v w)

/-- Without signs the map is homotopic to the identity. -/
theorem turn_id : (turn hv hd false false false false).Homotopic (ContinuousMap.id _) := by
  refine homotopic_of_clique _ _ fun x ↦
    ⟨{u | |x.val u| ≠ 1 ∨ (w = some u ∧ u ≠ v ∧ |x.val v| ≠ 1)}, ?_, fun u hu ↦ ?_⟩
  · have hT (u : V) (hu : |x.val u| ≠ 1) : u ∈ T := by
      by_contra hc
      exact hu (by rw [x.property.2.1 u hc, abs_one])
    rintro u (h | ⟨h, h1, h2⟩) u' (h' | ⟨h', h1', h2'⟩) huu
    · exact x.property.2.2 u u' huu h h'
    · refine ((hd u' h').2 u (hT u h) huu ?_).1
      by_cases e : u = v
      · exact Or.inl e
      · exact Or.inr (x.property.2.2 v u (Ne.symm e) h2' h)
    · refine ((hd u h).2 u' (hT u' h') huu.symm ?_).2
      by_cases e : u' = v
      · exact Or.inl e
      · exact Or.inr (x.property.2.2 v u' (Ne.symm e) h2 h')
    · exact absurd (Option.some_injective _ (h.symm.trans h')) huu
  · change ¬(_ ∨ _) at hu
    push Not at hu
    obtain ⟨h1, h2⟩ := hu
    have he : turnFun v w false false false false x.val u = x.val u := by
      unfold turnFun
      split_ifs with e e'
      · subst e
        rcases lo_hi_ends h1 with ⟨a, b, c⟩ | ⟨a, b, c⟩ <;> rw [a, b, c] <;> norm_num [sg]
      · rcases lo_hi_ends (h2 e' e) with ⟨a, b, _⟩ | ⟨a, b, _⟩ <;> simp [a, b, sg]
      · rfl
    exact ⟨he, (congrArg abs he).trans h1⟩

/-- Exchanging the halves on which different signs are applied. -/
theorem turn_swap (a b c d a' b' c' d' : Bool) (n : ℕ)
    (z : SingularHomology ℚ (Cubes adj T) n) :
    hm (turn hv hd a b c d) n z + hm (turn hv hd a' b' c' d') n z =
      hm (turn hv hd a b c' d') n z + hm (turn hv hd a' b' c d) n z := by
  have hc : Continuous fun x : Cubes adj T ↦ x.val v :=
    (continuous_apply v).comp continuous_subtypeVal
  refine hm_swap (U := {x : Cubes adj T | x.val v < 1 / 2})
    (V := {x : Cubes adj T | -(1 / 2) < x.val v})
    (isOpen_lt hc continuous_const) (isOpen_lt continuous_const hc) ?_ ?_ ?_ n z
  · refine eq_univ_of_forall fun x ↦ ?_
    rcases lt_or_ge (x.val v) (1 / 2) with h | h
    · exact Or.inl h
    · exact Or.inr (show -(1 / 2) < x.val v by linarith)
  · intro x hx
    have h0 := hi_zero hx
    constructor <;> refine Subtype.ext (funext fun u ↦ ?_) <;>
      simp only [turn, ContinuousMap.coe_mk, turnFun, h0, mul_zero]
  · intro x hx
    have h0 := lo_zero hx
    constructor <;> refine Subtype.ext (funext fun u ↦ ?_) <;>
      simp only [turn, ContinuousMap.coe_mk, turnFun, h0, mul_zero]

/-- The classes with signs prescribed by `S` vanish. -/
def Vanish (adj : V → V → Prop) (T S : Set V) (n : ℕ) : Prop :=
  ∀ z : SingularHomology ℚ (Cubes adj T) n,
    (∀ v (hv : v ∈ T), v ∈ S → hm (flip v hv) n z = -z) →
    (∀ v (hv : v ∈ T), v ∉ S → hm (flip v hv) n z = z) → z = 0

include hv in
/-- Maps into one half commuting with the remaining signs kill isotypic classes, once the
smaller space has no such classes. -/
theorem collapse_zero {n : ℕ} (H : Vanish adj (T \ {v}) S n)
    (f : C(Cubes adj T, Cubes adj T)) (e : ℝ) (he : |e| = 1)
    (h1 : ∀ x, |(f x).val v| = 1 → (f x).val v = e)
    (h2 : ∀ u (hu : u ∈ T), u ≠ v → ∀ x, f (flip u hu x) = flip u hu (f x))
    (z : SingularHomology ℚ (Cubes adj T) n)
    (hS : ∀ v (hv : v ∈ T), v ∈ S → hm (flip v hv) n z = -z)
    (hS' : ∀ v (hv : v ∈ T), v ∉ S → hm (flip v hv) n z = z) : hm f n z = 0 := by
  rw [hm_homotopic (homotopic_push f v hv e he h1), hm_comp]
  suffices hm ((drop v).comp f) n z = 0 by rw [this, map_zero]
  have hc (u : V) (hu : u ∈ T \ {v}) :
      hm (flip u hu) n (hm ((drop v).comp f) n z) =
        hm ((drop v).comp f) n (hm (flip u hu.1) n z) := by
    rw [← hm_comp, ← hm_comp]
    congr 2
    ext x : 1
    have hne : u ≠ v := hu.2
    apply Subtype.ext
    funext t
    have := congrArg Subtype.val (h2 u hu.1 hne x)
    change Function.update (Function.update (f x).val v 1) u
        (-(Function.update (f x).val v 1) u) t =
      Function.update (f (flip u hu.1 x)).val v 1 t
    rw [this, flip_val]
    by_cases a : t = v
    · subst a; simp [hne.symm]
    · by_cases b : t = u
      · subst b; simp [hne]
      · simp [a, b]
  refine H _ (fun u hu hu' ↦ ?_) fun u hu hu' ↦ ?_
  · rw [hc, hS u hu.1 hu', map_neg]
  · rw [hc, hS' u hu.1 hu']

theorem turn_flip (a b c d : Bool) (u : V) (hu : u ∈ T) (hne : u ≠ v) (x : Cubes adj T) :
    turn hv hd a b c d (flip u hu x) = flip u hu (turn hv hd a b c d x) := by
  apply Subtype.ext
  funext t
  change turnFun v w a b c d (Function.update x.val u (-x.val u)) t =
    Function.update (turnFun v w a b c d x.val) u (-turnFun v w a b c d x.val u) t
  have hv' : Function.update x.val u (-x.val u) v = x.val v := by simp [hne.symm]
  by_cases h : t = u
  · subst h
    simp only [turnFun, hv', hne, ite_false, Function.update_self]
    split_ifs <;> ring
  · rw [Function.update_of_ne h]
    simp only [turnFun, hv', Function.update_of_ne h]

/-- On the half where the coordinate is not negative. -/
theorem turn_pos (b d : Bool) (x : Cubes adj T)
    (h : |(turn hv hd true b false d x).val v| = 1) :
    (turn hv hd true b false d x).val v = 1 := by
  have he : (turn hv hd true b false d x).val v = hi (x.val v) - lo (x.val v) := by
    simp only [turn, ContinuousMap.coe_mk, turnFun, ite_true, sg]
    norm_num
    ring
  rw [he] at h ⊢
  rcases lo_hi (x.property.1 v) with ⟨_, h2, h3⟩ | ⟨h2, h3, _⟩ <;>
    rwa [abs_of_nonneg (by linarith)] at h

/-- On the half where the coordinate is not positive. -/
theorem turn_neg (b d : Bool) (x : Cubes adj T)
    (h : |(turn hv hd false b true d x).val v| = 1) :
    (turn hv hd false b true d x).val v = -1 := by
  have he : (turn hv hd false b true d x).val v = -(hi (x.val v) - lo (x.val v)) := by
    simp only [turn, ContinuousMap.coe_mk, turnFun, ite_true, sg]
    norm_num
    ring
  rw [he] at h ⊢
  rw [abs_neg] at h
  rcases lo_hi (x.property.1 v) with ⟨_, h2, h3⟩ | ⟨h2, h3, _⟩ <;>
    rw [abs_of_nonneg (by linarith)] at h <;> rw [h]

/-- A coordinate outside `S` may be removed. -/
theorem vanish_of_notMem {n : ℕ} (hv : v ∈ T) (hS : v ∉ S) (H : Vanish adj (T \ {v}) S n) :
    Vanish adj T S n := by
  intro z h h'
  have hd : Dominated adj T v none := fun _ e ↦ by simp at e
  have h1 := turn_swap hv hd false false false false true false true false n z
  rw [hm_homotopic (turn_id hv hd), hm_id,
    collapse_zero hv H _ (-1) (by simp) (turn_neg hv hd _ _) (turn_flip hv hd _ _ _ _) z h h',
    collapse_zero hv H _ 1 (by simp) (turn_pos hv hd _ _) (turn_flip hv hd _ _ _ _) z h h'] at h1
  have h2 : turn hv hd true false true false =
      (flip v hv).comp (turn hv hd false false false false) := by
    ext x : 1
    apply Subtype.ext
    funext t
    change turnFun v none true false true false x.val t = Function.update
      (turnFun v none false false false false x.val) v
      (-turnFun v none false false false false x.val v) t
    by_cases e : t = v
    · subst e
      simp only [turnFun, ite_true, Function.update_self, sg]
      norm_num
      ring
    · simp [turnFun, e]
  rw [h2, hm_comp, hm_homotopic (turn_id hv hd), hm_id, h' v hv hS, add_zero, ← two_smul ℚ] at h1
  exact (smul_eq_zero.mp h1).resolve_left two_ne_zero

/-- A coordinate of `S` dominated by another one may be removed. -/
theorem vanish_of_dominated {n : ℕ} {w : V} (hv : v ∈ T) (hw : w ∈ S) (hvw : w ≠ v)
    (hd : Dominated adj T v (some w)) (H : Vanish adj (T \ {v}) S n) : Vanish adj T S n := by
  intro z h h'
  have hwT : w ∈ T := (hd w rfl).1
  have hp (b d : Bool) : hm (turn hv hd true b false d) n z = 0 :=
    collapse_zero hv H _ 1 (by simp) (turn_pos hv hd _ _) (turn_flip hv hd _ _ _ _) z h h'
  have hn (b d : Bool) : hm (turn hv hd false b true d) n z = 0 :=
    collapse_zero hv H _ (-1) (by simp) (turn_neg hv hd _ _) (turn_flip hv hd _ _ _ _) z h h'
  have h1 := turn_swap hv hd false false false false true false false true n z
  have h2 := turn_swap hv hd false false false true false true true true n z
  rw [hm_homotopic (turn_id hv hd), hm_id, hp, hp, add_zero, add_zero] at h1
  have h3 : turn hv hd false true false true =
      (flip w hwT).comp (turn hv hd false false false false) := by
    ext x : 1
    apply Subtype.ext
    funext t
    change turnFun v (some w) false true false true x.val t = Function.update
      (turnFun v (some w) false false false false x.val) w
      (-turnFun v (some w) false false false false x.val w) t
    by_cases e : t = w
    · subst e
      simp only [turnFun, hvw, ite_false, ite_true, Function.update_self, sg]
      norm_num
      ring
    · have e' : some w ≠ some t := fun a ↦ e (Option.some_injective _ a).symm
      simp [turnFun, e, e']
  rw [hn, hn, h3, hm_comp, hm_homotopic (turn_id hv hd), hm_id, h w hwT hw, ← h1, add_zero,
    zero_add, eq_neg_iff_add_eq_zero, ← two_smul ℚ] at h2
  exact (smul_eq_zero.mp h2).resolve_left two_ne_zero

end Homology

/-- With at most one coordinate the space is contractible. -/
theorem vanish_of_subsingleton (hT : T.Subsingleton) {n : ℕ} (hn : 1 ≤ n) :
    Vanish adj T S n := by
  intro z _ _
  have hc : ContractibleSpace (Cubes adj T) := by
    rw [contractible_iff_id_nullhomotopic]
    refine ⟨⟨1, one_mem⟩, homotopic_of_clique _ _ fun x ↦
      ⟨T, fun u hu v hv huv ↦ absurd (hT hu hv) huv, fun v hv ↦ ?_⟩⟩
    have := x.property.2.1 v hv
    exact ⟨this, by rw [ContinuousMap.id_apply, this, abs_one]⟩
  have := contractible_singularHomology_subsingleton (X := Cubes adj T) ℚ hn
  exact Subsingleton.elim _ _

end TopologyByExample.OpenProblems.Resolved.CubeManifold
