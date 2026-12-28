/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.Topology.Algebra.Group.Defs
public import Mathlib.Topology.UnitInterval
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Tactic.Linarith
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblems
import TopologyByExample.Theorems.FixedMore

/-!
# Topological groups miss small faces of a Tychonoff cube

A face of the cube `I^τ` is the set of all points whose coordinates in a set `A` are prescribed.

Let `Y` be a subset of `I^τ` that meets every face given by countably many coordinates. The closure
of an open set in the cube depends on countably many coordinates. So a continuous function on `Y`
depends on countably many coordinates, and it follows that it has a continuous extension over the
cube. If `F` is a continuous map of `Y` to itself and `Ψ` is a continuous function on `Y × Y`
which is equal to `c₀` on the diagonal and to `c₁` at all points `(F y, y)`, then `c₀ = c₁`,
since the extension of `F` has a fixed point.

Let `X` be a subspace of `I^τ` that is a topological group, and let `A₀` be a set of fewer than
`|τ|` coordinates. Then every face given by `A₀` contains a face that is disjoint from `X` and is
given by at most `|A₀| + ℵ₀` coordinates. Otherwise, by the continuity of the group operations, some
face meets `X` in a coset of a subgroup and all faces of this face that are given by countably many
further coordinates meet `X`. A translation by a member of the subgroup and the function
`(y, z) ↦ x z⁻¹ y` contradict the first part.

This is a theorem of A. V. Arhangel'skii and J. van Mill, *Covering Tychonoff cubes by topological
groups*, Topology and its Applications 281 (2020).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Resolved.CubeFaces

section Extension

variable {J : Type} {Y : Set (J → I)}

/-- Every point can be changed outside a given countable set of coordinates to a point of `Y`. -/
def Full (Y : Set (J → I)) : Prop :=
  ∀ B : Set J, B.Countable → ∀ p : J → I, ∃ y ∈ Y, EqOn y p B

theorem Full.dense (hY : Full Y) : Dense Y := by
  refine dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ ?_
  obtain ⟨F, u, hu, hF⟩ := isOpen_pi_iff.1 hU x hx
  obtain ⟨y, hy, h⟩ := hY F F.countable_toSet x
  exact ⟨y, hF fun j hj ↦ h hj ▸ (hu j hj).2, hy⟩

/-- A continuous function on `Y` depends on countably many coordinates. -/
theorem Full.exists_support (hY : Full Y) {f : Y → I} (hf : Continuous f) :
    ∃ B : Set J, B.Countable ∧ ∀ y z : Y, EqOn y.val z.val B → f y = f z := by
  have h1 (r : ℚ) : IsOpen {y : Y | (f y : ℝ) < r} :=
    isOpen_lt (continuous_subtypeVal.comp hf) continuous_const
  choose W hW hWf using fun r ↦ isOpen_induced_iff.1 (h1 r)
  choose D hD hDW using fun r ↦ Solutions.TbeOp0838.support_open (hW r)
  have h2 (y z : Y) (h : EqOn y.val z.val (⋃ r, D r)) : (f z : ℝ) ≤ f y := by
    by_contra! hlt
    obtain ⟨r, hr, hr'⟩ := exists_rat_btwn hlt
    have hy : y.val ∈ W r := (hWf r ▸ hr : y ∈ Subtype.val ⁻¹' W r)
    have hz : z.val ∈ closure (W r) :=
      hDW r _ hy _ fun j hj ↦ (h (mem_iUnion.2 ⟨r, hj⟩)).symm
    have hz' : z ∈ closure {y : Y | (f y : ℝ) < r} := by
      rw [closure_subtype, ← hWf r, Subtype.image_preimage_coe, inter_comm]
      exact closure_minimal (hY.dense.open_subset_closure_inter (hW r)) isClosed_closure hz
    have h3 : IsClosed {y : Y | (f y : ℝ) ≤ r} :=
      isClosed_le (continuous_subtypeVal.comp hf) continuous_const
    have h4 : {y : Y | (f y : ℝ) < r} ⊆ {y | (f y : ℝ) ≤ r} := by
      intro y (hy : (f y : ℝ) < r)
      exact le_of_lt hy
    exact absurd (closure_minimal h4 h3 hz') (not_le.2 hr')
  exact ⟨⋃ r, D r, countable_iUnion hD, fun y z h ↦
    Subtype.ext (le_antisymm (h2 z y h.symm) (h2 y z h))⟩

/-- A continuous function on `Y` has a continuous extension over the cube. -/
theorem Full.exists_extension (hY : Full Y) {f : Y → I} (hf : Continuous f) :
    ∃ g : (J → I) → I, Continuous g ∧ ∀ y : Y, g y = f y := by
  classical
  obtain ⟨B, hB, hBf⟩ := hY.exists_support hf
  choose s hs hsB using hY B hB
  let g (x : J → I) : I := f ⟨s x, hs x⟩
  have hg {x : J → I} (y : Y) (h : EqOn y.val x B) : g x = f y :=
    hBf _ _ ((hsB x).trans h.symm)
  refine ⟨g, continuous_iff_continuousAt.2 fun x ↦ ?_, fun y ↦ hg y fun _ _ ↦ rfl⟩
  intro W hW
  have h1 : f ⁻¹' W ∈ 𝓝 (⟨s x, hs x⟩ : Y) := hf.continuousAt hW
  obtain ⟨V, hV, hVW⟩ := (mem_nhds_subtype _ _ _).1 h1
  obtain ⟨V', hV', hVo, hxV⟩ := mem_nhds_iff.1 hV
  obtain ⟨F, u, hu, hF⟩ := isOpen_pi_iff.1 hVo _ hxV
  have h2 : ∀ᶠ x' in 𝓝 x, ∀ j ∈ F, j ∈ B → x' j ∈ u j := by
    refine (Finset.eventually_all F).2 fun j hj ↦ ?_
    by_cases hjB : j ∈ B
    · have h3 : x j ∈ u j := hsB x hjB ▸ (hu j hj).2
      filter_upwards [((hu j hj).1.preimage (continuous_apply j)).mem_nhds h3] with x' hx' _
      exact hx'
    · exact .of_forall fun x' h ↦ absurd h hjB
  refine mem_map.2 (mem_of_superset h2 fun x' hx' ↦ ?_)
  obtain ⟨z, hz, hzB⟩ := hY (B ∪ F) (hB.union F.countable_toSet) (B.piecewise x' (s x))
  have h3 : g x' = f ⟨z, hz⟩ := hg ⟨z, hz⟩ fun j hj ↦
    (hzB (.inl hj)).trans (piecewise_eq_of_mem _ _ _ hj)
  rw [mem_preimage, h3]
  refine hVW (hV' (hF fun j hj ↦ ?_) : z ∈ V)
  rw [hzB (.inr hj)]
  by_cases hjB : j ∈ B
  · rw [piecewise_eq_of_mem _ _ _ hjB]
    exact hx' j hj hjB
  · rw [piecewise_eq_of_notMem _ _ _ hjB]
    exact (hu j hj).2

/-- A continuous function cannot separate the graph of a continuous self-map of `Y` from the
diagonal by constant values. -/
theorem Full.const_eq (hY : Full Y) {F : Y → Y} (hF : Continuous F) {Ψ : Y → Y → I}
    (hΨ : Continuous fun p : Y × Y ↦ Ψ p.1 p.2) {c₀ c₁ : I} (h0 : ∀ y, Ψ y y = c₀)
    (h1 : ∀ y, Ψ (F y) y = c₁) : c₀ = c₁ := by
  choose g hg hgF using fun j ↦ hY.exists_extension
    ((continuous_apply j).comp (continuous_subtypeVal.comp hF))
  let G (x : J → I) (j : J) : I := g j x
  have hG : Continuous G := continuous_pi hg
  have hGF (y : Y) : G y = F y := funext fun j ↦ hgF j y
  let Z : Set (J ⊕ J → I) := {w | w ∘ .inl ∈ Y ∧ w ∘ .inr ∈ Y}
  have hZ : Full Z := by
    intro B hB p
    obtain ⟨y, hy, hyB⟩ := hY _ (hB.preimage Sum.inl_injective) (p ∘ .inl)
    obtain ⟨z, hz, hzB⟩ := hY _ (hB.preimage Sum.inr_injective) (p ∘ .inr)
    refine ⟨Sum.elim y z, ⟨by rwa [Sum.elim_comp_inl], by rwa [Sum.elim_comp_inr]⟩, ?_⟩
    rintro (j | j) hj
    · exact hyB hj
    · exact hzB hj
  let f (w : Z) : I := Ψ ⟨_, w.property.1⟩ ⟨_, w.property.2⟩
  have hf : Continuous f := by
    refine hΨ.comp (.prodMk (.subtype_mk ?_ _) (.subtype_mk ?_ _))
    · exact continuous_pi fun j ↦ (continuous_apply _).comp continuous_subtypeVal
    · exact continuous_pi fun j ↦ (continuous_apply _).comp continuous_subtypeVal
  obtain ⟨H, hH, hHf⟩ := hZ.exists_extension hf
  have hHΨ (y z : Y) : H (Sum.elim y z) = Ψ y z :=
    hHf ⟨Sum.elim y z, y.property, z.property⟩
  have hs {u v : (J → I) → J → I} (hu : Continuous u) (hv : Continuous v) :
      Continuous fun x ↦ H (Sum.elim (u x) (v x)) := by
    refine hH.comp (continuous_pi ?_)
    rintro (j | j)
    · exact (continuous_apply j).comp hu
    · exact (continuous_apply j).comp hv
  have h2 (x : J → I) : H (Sum.elim x x) = c₀ := by
    refine congrFun ((hs continuous_id continuous_id).ext_on hY.dense continuous_const ?_) x
    intro y hy
    exact (hHΨ ⟨y, hy⟩ ⟨y, hy⟩).trans (h0 _)
  have h3 (x : J → I) : H (Sum.elim (G x) x) = c₁ := by
    refine congrFun ((hs hG continuous_id).ext_on hY.dense continuous_const ?_) x
    intro y hy
    refine Eq.trans ?_ (h1 ⟨y, hy⟩)
    rw [← hHΨ, ← hGF]
    rfl
  obtain ⟨x, hx⟩ := (fixedPoint_cube J).out G hG
  rw [← h2 x, ← h3 x, hx]

end Extension

section Group

variable {τ : Type} {X : Set (τ → I)}

/-- The value of a continuous function of two variables at a point of the diagonal is determined
by countably many coordinates. -/
theorem exists_countable {T : Type*} [MetricSpace T] {f : X × X → T} (hf : Continuous f) (x : X) :
    ∃ E : Set τ, E.Countable ∧
      ∀ y z : X, EqOn y.val x E → EqOn z.val x E → f (y, z) = f (x, x) := by
  have h (n : ℕ) : ∃ E : Finset τ, ∀ y z : X, EqOn y.val x E → EqOn z.val x E →
      dist (f (y, z)) (f (x, x)) < 1 / (n + 1) := by
    have h1 := hf.continuousAt (Metric.ball_mem_nhds (f (x, x)) (Nat.one_div_pos_of_nat (n := n)))
    obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.1 (mem_map.1 h1)
    have h2 {U : Set X} (hU : U ∈ 𝓝 x) : ∃ E : Finset τ, ∀ y : X, EqOn y.val x E → y ∈ U := by
      obtain ⟨V, hV, hVU⟩ := (mem_nhds_subtype _ _ _).1 hU
      obtain ⟨V', hV', hVo, hxV⟩ := mem_nhds_iff.1 hV
      obtain ⟨F, u, hu, hF⟩ := isOpen_pi_iff.1 hVo _ hxV
      exact ⟨F, fun y hy ↦ hVU (hV' (hF fun j hj ↦ hy hj ▸ (hu j hj).2))⟩
    classical
    obtain ⟨E, hE⟩ := h2 hU
    obtain ⟨E', hE'⟩ := h2 hV
    refine ⟨E ∪ E', fun y z hy hz ↦ ?_⟩
    rw [Finset.coe_union] at hy hz
    exact hUV ⟨hE y (hy.mono subset_union_left), hE' z (hz.mono subset_union_right)⟩
  choose E hE using h
  refine ⟨⋃ n, E n, countable_iUnion fun n ↦ (E n).countable_toSet, fun y z hy hz ↦ ?_⟩
  refine dist_le_zero.1 (le_of_forall_pos_lt_add fun ε hε ↦ ?_)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  rw [zero_add]
  exact (hE n y z (hy.mono (subset_iUnion_of_subset n subset_rfl))
    (hz.mono (subset_iUnion_of_subset n subset_rfl))).trans hn

/-- A set of coordinates can be closed under a function whose values are countable sets without
an increase of the cardinality. -/
theorem exists_closed (E : τ → Set τ) (hE : ∀ a, (E a).Countable) (A₀ : Set τ) :
    ∃ A, A₀ ⊆ A ∧ #A ≤ max #A₀ ℵ₀ ∧ ∀ a ∈ A, E a ⊆ A := by
  let A (n : ℕ) : Set τ := n.rec A₀ fun _ A ↦ A ∪ ⋃ a ∈ A, E a
  have hs (n : ℕ) : A (n + 1) = A n ∪ ⋃ a ∈ A n, E a := rfl
  have hA (n : ℕ) : #↥(A n) ≤ max #A₀ ℵ₀ := by
    induction n with
    | zero => exact le_max_left _ _
    | succ n ih =>
      have h1 : #(⋃ a ∈ A n, E a) ≤ max #A₀ ℵ₀ := by
        refine (mk_biUnion_le E (A n)).trans ((mul_le_mul' ih ?_).trans
          (mul_eq_self (le_max_right _ _)).le)
        exact ciSup_le' fun a ↦ (hE a.val).le_aleph0.trans (le_max_right _ _)
      rw [hs]
      exact (mk_union_le _ _).trans ((add_le_add ih h1).trans (add_eq_self (le_max_right _ _)).le)
  refine ⟨⋃ n, A n, subset_iUnion A 0, ?_, fun a ha ↦ ?_⟩
  · refine (mk_iUnion_le A).trans ((mul_le_mul' ?_ (ciSup_le' hA)).trans
      (mul_eq_self (le_max_right _ _)).le)
    rw [mk_nat]
    exact le_max_right _ _
  · obtain ⟨n, hn⟩ := mem_iUnion.1 ha
    refine subset_iUnion_of_subset (n + 1) ?_
    exact subset_union_of_subset_right (subset_biUnion_of_mem hn) _

variable [Group X] [IsTopologicalGroup X]

/-- Every face given by few coordinates contains a face that is disjoint from a given topological
group and is given by few coordinates. -/
public theorem exists_face (hτ : ℵ₀ < #τ) {A₀ : Set τ} (hA₀ : #A₀ < #τ) (p₀ : τ → I) :
    ∃ A, A₀ ⊆ A ∧ #A ≤ max #A₀ ℵ₀ ∧ ∃ p, EqOn p p₀ A₀ ∧ ∀ x ∈ X, ¬EqOn x p A := by
  classical
  by_contra! hne
  obtain ⟨x, hx, hxp⟩ := hne A₀ subset_rfl (le_max_left _ _) p₀ fun _ _ ↦ rfl
  let e : X := ⟨x, hx⟩
  let m (y z : X) : X := y * e⁻¹ * z
  have hm : Continuous fun p : X × X ↦ m p.1 p.2 :=
    (continuous_fst.mul continuous_const).mul continuous_snd
  have hme : m e e = e := by simp [m]
  choose E hE hEm using fun a ↦ exists_countable
    ((continuous_apply a).comp (continuous_subtypeVal.comp hm)) e
  obtain ⟨A, hA₀A, hA, hAE⟩ := exists_closed E hE A₀
  have hmA {y z : X} (hy : EqOn y.val x A) (hz : EqOn z.val x A) : EqOn (m y z).val x A := by
    intro a ha
    refine (hEm a y z (hy.mono (hAE a ha)) (hz.mono (hAE a ha))).trans ?_
    exact congrArg (fun y : X ↦ y.val a) hme
  let r (w : τ → I) : τ → I := A.piecewise x w
  have hrA (w : τ → I) : EqOn (r w) x A := fun a ha ↦ piecewise_eq_of_mem _ _ _ ha
  have hr : Continuous r := by
    refine continuous_pi fun a ↦ ?_
    by_cases ha : a ∈ A
    · simp only [r, piecewise_eq_of_mem _ _ _ ha]
      exact continuous_const
    · simp only [r, piecewise_eq_of_notMem _ _ _ ha]
      exact continuous_apply a
  have hrr {w : τ → I} (hw : EqOn w x A) : r w = w := by
    funext a
    by_cases ha : a ∈ A
    · rw [hrA w ha, hw ha]
    · exact piecewise_eq_of_notMem _ _ _ ha
  -- every point that agrees with `x` on `A` agrees with a member of `X` on more coordinates
  have hmeet (B : Set τ) (hB : B.Countable) (p : τ → I) : ∃ y ∈ X, EqOn y (r p) (A ∪ B) := by
    refine hne (A ∪ B) (hA₀A.trans subset_union_left) ?_ _ fun a ha ↦ ?_
    · exact (mk_union_le _ _).trans ((add_le_add hA (hB.le_aleph0.trans (le_max_right _ _))).trans
        (add_eq_self (le_max_right _ _)).le)
    · exact (hrA p (hA₀A ha)).trans (hxp ha)
  let Y : Set (τ → I) := {w | r w ∈ X}
  have hY : Full Y := by
    intro B hB p
    obtain ⟨y, hy, hyB⟩ := hmeet B hB p
    have hyA : EqOn y x A := (hyB.mono subset_union_left).trans (hrA p)
    refine ⟨A.piecewise p y, ?_, fun a ha ↦ ?_⟩
    · have : r (A.piecewise p y) = y := by
        funext a
        by_cases ha : a ∈ A
        · rw [hrA _ ha, hyA ha]
        · exact (piecewise_eq_of_notMem _ _ _ ha).trans (piecewise_eq_of_notMem _ _ _ ha)
      change r _ ∈ X
      rwa [this]
    · by_cases haA : a ∈ A
      · exact piecewise_eq_of_mem _ _ _ haA
      · rw [piecewise_eq_of_notMem _ _ _ haA, hyB (.inr ha)]
        exact piecewise_eq_of_notMem _ _ _ haA
  obtain ⟨j, hj⟩ : ∃ j, j ∉ A := by
    by_contra! h
    refine (hA.trans_lt (max_lt hA₀ hτ)).ne ?_
    rw [eq_univ_of_forall h, mk_univ]
  obtain ⟨c, hc⟩ := exists_ne (x j)
  obtain ⟨z, hz, hzj⟩ := hmeet {j} (countable_singleton j) (Function.update x j c)
  have hzA : EqOn z x A := (hzj.mono subset_union_left).trans (hrA _)
  have hzc : z j = c := by
    rw [hzj (.inr rfl)]
    exact (piecewise_eq_of_notMem _ _ _ hj).trans (Function.update_self _ _ _)
  let ρ (w : Y) : X := ⟨r w, w.property⟩
  have hρ : Continuous ρ := (hr.comp continuous_subtypeVal).subtype_mk _
  let F (w : Y) : Y := ⟨m (ρ w) ⟨z, hz⟩, by
    change r _ ∈ X
    rw [hrr (hmA (hrA w) hzA)]
    exact (m _ _).property⟩
  have hρF (w : Y) : ρ (F w) = m (ρ w) ⟨z, hz⟩ := Subtype.ext (hrr (hmA (hrA w) hzA))
  have hF : Continuous F :=
    (continuous_subtypeVal.comp (hm.comp (hρ.prodMk continuous_const))).subtype_mk _
  refine hc (hzc.symm.trans (hY.const_eq (F := F)
    (Ψ := fun v w ↦ (e * (ρ w)⁻¹ * ρ v).val j) hF ?_ (c₀ := x j) (c₁ := z j) ?_ ?_).symm)
  · exact (continuous_apply j).comp (continuous_subtypeVal.comp
      ((continuous_const.mul (hρ.comp continuous_snd).inv).mul (hρ.comp continuous_fst)))
  · intro w
    simp [e]
  · intro w
    simp [hρF, m, mul_assoc]

end Group

end TopologyByExample.OpenProblems.Resolved.CubeFaces
