/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeHomology
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Spaces.CWDihedralRational
public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.Algebra.ConstMulAction

/-!
# Quotients of the cubical space of a graph by sign changes

A group of sign changes acts on the cubical space of a finite graph. If no element other than
the identity is supported on a clique, the action is free, and the projection to the quotient
is a finite covering. The space is path connected. Rational homology splits according to the
characters of the group of all sign changes. A character which is nontrivial on the given
group contributes nothing to the quotient. Hence the quotient is rationally acyclic when each
remaining isotypic part of the homology vanishes.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory

namespace TopologyByExample.OpenProblems.Resolved.CubeManifold

variable {V : Type} (adj : V → V → Prop)

/-- The cubical space with all coordinates allowed. -/
abbrev Full : Type := Cubes adj (univ : Set V)

variable {adj}

theorem unit_abs (e : ℤˣ) : |((e : ℤ) : ℝ)| = 1 := by
  rcases Int.units_eq_one_or e with rfl | rfl <;> simp

/-- Sign changes act coordinatewise. -/
instance : MulAction (V → ℤˣ) (Full adj) where
  smul g x := ⟨fun v ↦ ((g v : ℤ) : ℝ) * x.val v, by
    have h (v : V) : |((g v : ℤ) : ℝ) * x.val v| = |x.val v| := by
      rw [abs_mul, unit_abs, one_mul]
    refine ⟨fun v ↦ (h v).le.trans (x.property.1 v), fun v hv ↦ absurd (mem_univ v) hv,
      fun u v huv hu hv ↦ x.property.2.2 u v huv (h u ▸ hu) (h v ▸ hv)⟩⟩
  one_smul x := Subtype.ext (funext fun v ↦ by
    change (((1 : ℤˣ) : ℤ) : ℝ) * x.val v = x.val v
    simp)
  mul_smul g h x := Subtype.ext (funext fun v ↦ by
    change (((g v * h v : ℤˣ) : ℤ) : ℝ) * x.val v = ((g v : ℤ) : ℝ) * (((h v : ℤ) : ℝ) * x.val v)
    push_cast
    ring)

theorem smul_val (g : V → ℤˣ) (x : Full adj) (v : V) :
    (g • x).val v = ((g v : ℤ) : ℝ) * x.val v := rfl

instance : ContinuousConstSMul (V → ℤˣ) (Full adj) where
  continuous_const_smul g := by
    refine Continuous.subtype_mk (f := fun x : Full adj ↦ fun v ↦ ((g v : ℤ) : ℝ) * x.val v)
      (continuous_pi fun v ↦ ?_) _
    exact continuous_const.mul ((continuous_apply v).comp continuous_subtypeVal)

/-- Only the identity is supported on a clique. -/
def Free (adj : V → V → Prop) (G : Subgroup (V → ℤˣ)) : Prop :=
  ∀ g ∈ G, (∀ u v, u ≠ v → g u ≠ 1 → g v ≠ 1 → adj u v) → g = 1

variable (adj) in
/-- The quotient by a group of sign changes. -/
abbrev Base (G : Subgroup (V → ℤˣ)) : Type := Quotient (MulAction.orbitRel G (Full adj))

/-- The projection to the quotient. -/
def proj (G : Subgroup (V → ℤˣ)) : Full adj → Base adj G := Quotient.mk _

section Covering

variable [Finite V] {G : Subgroup (V → ℤˣ)}

omit [Finite V] in
instance : ContinuousConstSMul G (Full adj) := ⟨fun g ↦ continuous_const_smul g.val⟩

instance : ProperlyDiscontinuousSMul G (Full adj) := ⟨fun _ _ ↦ Set.toFinite _⟩

instance : T2Space (Base adj G) := inferInstance

instance : CompactSpace (Base adj G) := Quotient.compactSpace

/-- The projection is a covering when the action is free. -/
theorem covering (h : Free adj G) : IsQuotientCoveringMap (proj (adj := adj) G) G := by
  have : IsCancelSMul G (Full adj) := by
    refine ⟨fun a b x hab ↦ ?_⟩
    have he : (b⁻¹ * a) • x = x := by rw [mul_smul, hab, inv_smul_smul]
    have key (u : V) (hc : |x.val u| = 1) : (b⁻¹ * a).val u = 1 := by
      have hk := congrFun (congrArg Subtype.val he) u
      change (((b⁻¹ * a).val u : ℤ) : ℝ) * x.val u = x.val u at hk
      have h0 : x.val u ≠ 0 := fun e ↦ by rw [e, abs_zero] at hc; exact zero_ne_one hc
      have := mul_right_cancel₀ h0 (hk.trans (one_mul _).symm)
      exact Units.ext (Int.cast_injective (α := ℝ) (this.trans (by simp)))
    have hx : (b⁻¹ * a).val = 1 := h _ (b⁻¹ * a).property fun u v huv hu hv ↦
      x.property.2.2 u v huv (fun hc ↦ hu (key u hc)) fun hc ↦ hv (key v hc)
    exact (inv_mul_eq_one.mp (Subtype.ext hx)).symm
  exact isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul

end Covering

section Connected

variable {S : Set V}

theorem joined_of_clique {x y : Cubes adj S} (F : Set V)
    (hF : ∀ u ∈ F, ∀ v ∈ F, u ≠ v → adj u v)
    (h : ∀ v, v ∉ F → x.val v = y.val v ∧ |x.val v| = 1) : Joined x y := by
  obtain ⟨H⟩ := homotopic_of_clique (X := Unit) (ContinuousMap.const _ x)
    (ContinuousMap.const _ y) fun _ ↦ ⟨F, hF, h⟩
  exact ⟨⟨⟨fun t ↦ H (t, ()), by fun_prop⟩, by simp, by simp⟩⟩

private theorem joined_sign (s : Finset V) : ∀ x : Cubes adj S, (∀ v, |x.val v| = 1) →
    (∀ v ∉ s, x.val v = 1) → Joined x ⟨1, one_mem⟩ := by
  classical
  induction s using Finset.induction with
  | empty =>
    intro x _ h
    rw [show x = ⟨1, one_mem⟩ from Subtype.ext (funext fun v ↦ h v (by simp))]
  | insert v s _ ih =>
    intro x h1 h2
    have ha (u : V) : |Function.update x.val v 1 u| = 1 := by
      by_cases e : u = v
      · subst e; simp
      · simpa [e] using h1 u
    let y : Cubes adj S := ⟨Function.update x.val v 1, by
      refine ⟨fun u ↦ (ha u).le, fun u hu ↦ ?_, fun u _ _ hu ↦ absurd (ha u) hu⟩
      by_cases e : u = v
      · subst e; simp
      · simpa [e] using x.property.2.1 u hu⟩
    refine Joined.trans (y := y) (joined_of_clique {v} ?_ ?_) (ih y ha fun u hu ↦ ?_)
    · rintro u rfl w rfl h
      exact absurd rfl h
    · intro u hu
      exact ⟨by simp [y, show u ≠ v from hu], h1 u⟩
    · by_cases e : u = v
      · subst e; simp [y]
      · simpa [y, e] using h2 u (by simp [e, hu])

/-- The cubical space is path connected. -/
theorem pathConnected [Finite V] : PathConnectedSpace (Cubes adj S) := by
  have hj (x : Cubes adj S) : Joined x ⟨1, one_mem⟩ := by
    have := Fintype.ofFinite V
    classical
    have ha (u : V) : |(if |x.val u| = 1 then x.val u else 1)| = 1 := by
      split_ifs with h
      · exact h
      · simp
    let y : Cubes adj S := ⟨fun u ↦ if |x.val u| = 1 then x.val u else 1, by
      refine ⟨fun u ↦ (ha u).le, fun u hu ↦ ?_, fun u _ _ hu ↦ absurd (ha u) hu⟩
      simp [x.property.2.1 u hu]⟩
    refine Joined.trans (y := y) (joined_of_clique {u | |x.val u| ≠ 1}
      (fun u hu v hv huv ↦ x.property.2.2 u v huv hu hv) fun u hu ↦ ?_)
      (joined_sign Finset.univ y ha fun u hu ↦ absurd (Finset.mem_univ u) hu)
    have hu' : |x.val u| = 1 := not_not.mp hu
    exact ⟨by simp [y, hu'], hu'⟩
  exact ⟨⟨⟨1, one_mem⟩⟩, fun x y ↦ (hj x).trans (hj y).symm⟩

end Connected

section Homology

variable [DecidableEq V] {G : Subgroup (V → ℤˣ)} {n : ℕ}

/-- The map given by a sign change. -/
def act (g : V → ℤˣ) : C(Full adj, Full adj) := ⟨fun x ↦ g • x, continuous_const_smul g⟩

private theorem act_step (g : V → ℤˣ) (v : V) (h : g v = -1) :
    act (adj := adj) g = (flip v (mem_univ v)).comp (act (Function.update g v 1)) := by
  ext x : 1
  apply Subtype.ext
  funext u
  change ((g u : ℤ) : ℝ) * x.val u = Function.update (act (Function.update g v 1) x).val v
    (-(act (Function.update g v 1) x).val v) u
  have hk (u : V) : (act (Function.update g v 1) x).val u =
    ((Function.update g v 1 u : ℤ) : ℝ) * x.val u := rfl
  by_cases e : u = v
  · subst e
    simp [hk, h]
  · simp [hk, e]

private theorem act_isotypic (S : Set V) [DecidablePred (· ∈ S)]
    (z : SingularHomology ℚ (Full adj) n)
    (h : ∀ v ∈ S, hm (flip v (mem_univ v)) n z = -z)
    (h' : ∀ v ∉ S, hm (flip v (mem_univ v)) n z = z) (s : Finset V) :
    ∀ g : V → ℤˣ, (∀ v ∉ s, g v = 1) →
      hm (act g) n z = (((∏ v ∈ s, if v ∈ S then g v else 1 : ℤˣ) : ℤ) : ℚ) • z := by
  induction s using Finset.induction with
  | empty =>
    intro g hg
    have : act (adj := adj) g = ContinuousMap.id _ := by
      ext x : 1
      apply Subtype.ext
      funext u
      change ((g u : ℤ) : ℝ) * x.val u = x.val u
      simp [hg u (by simp)]
    rw [this, hm_id]
    simp
  | insert v s hv ih =>
    intro g hg
    rw [Finset.prod_insert hv]
    rcases Int.units_eq_one_or (g v) with e | e
    · rw [ih g fun u hu ↦ ?_]
      · simp [e]
      · by_cases a : u = v
        · rw [a, e]
        · exact hg u (by simp [a, hu])
    · rw [act_step g v e, hm_comp, ih _ fun u hu ↦ ?_, map_smul]
      · have hp : (∏ u ∈ s, if u ∈ S then Function.update g v 1 u else 1) =
            ∏ u ∈ s, if u ∈ S then g u else 1 := by
          refine Finset.prod_congr rfl fun u hu ↦ ?_
          rw [Function.update_of_ne (by rintro rfl; exact hv hu)]
        rw [hp]
        by_cases a : v ∈ S
        · rw [h v a, ite_eq_left a, e]
          push_cast
          simp
        · rw [h' v a, ite_eq_right a, one_mul]
      · by_cases a : u = v
        · simp [a]
        · simpa [a] using hg u (by simp [a, hu])

private theorem flip_comm (u v : V) (z : SingularHomology ℚ (Full adj) n) :
    hm (flip u (mem_univ u)) n (hm (flip v (mem_univ v)) n z) =
      hm (flip v (mem_univ v)) n (hm (flip u (mem_univ u)) n z) := by
  rw [← hm_comp, ← hm_comp]
  congr 2
  ext x : 1
  apply Subtype.ext
  funext t
  simp only [ContinuousMap.comp_apply, flip_val]
  by_cases a : t = u <;> by_cases b : t = v
  · subst a; subst b; rfl
  · subst a; simp [b]
  · subst b; simp [a]
  · simp [a, b]

private theorem flip_flip (v : V) (z : SingularHomology ℚ (Full adj) n) :
    hm (flip v (mem_univ v)) n (hm (flip v (mem_univ v)) n z) = z := by
  rw [← hm_comp]
  convert hm_id n z
  ext x : 1
  apply Subtype.ext
  funext t
  simp only [ContinuousMap.comp_apply, flip_val]
  by_cases a : t = v
  · subst a; simp
  · simp [a]

/-- The projection as a continuous map. -/
def projMap (G : Subgroup (V → ℤˣ)) : C(Full adj, Base adj G) := ⟨proj G, continuous_quot_mk⟩

/-- The projection vanishes in rational homology if every isotypic part either vanishes or
has a nontrivial character on the group. -/
theorem projMap_zero [Finite V]
    (H : ∀ S : Set V, (∃ g ∈ G, ∃ s : Finset V, (∀ v, v ∈ s ↔ v ∈ S) ∧ ∏ v ∈ s, g v = -1) ∨
      Vanish adj univ S n) (s : Finset V) :
    ∀ z : SingularHomology ℚ (Full adj) n,
      (∀ v ∉ s, hm (flip v (mem_univ v)) n z = z ∨ hm (flip v (mem_univ v)) n z = -z) →
      hm (projMap G) n z = 0 := by
  induction s using Finset.induction with
  | empty =>
    intro z hz
    let S : Set V := {v | hm (flip v (mem_univ v)) n z = -z}
    have h1 : ∀ v ∈ S, hm (flip v (mem_univ v)) n z = -z := fun v hv ↦ hv
    have h2 : ∀ v ∉ S, hm (flip v (mem_univ v)) n z = z := fun v hv ↦
      (hz v (by simp)).resolve_right hv
    rcases H S with ⟨g, hg, s, hs, hp⟩ | hS
    · classical
      have := Fintype.ofFinite V
      have ha := act_isotypic S z h1 h2 Finset.univ g fun v hv ↦ absurd (Finset.mem_univ v) hv
      have hb : (∏ v, if v ∈ S then g v else 1) = -1 := by
        rw [← hp, ← Finset.prod_filter]
        congr 1
        ext v
        simp [hs]
      rw [hb] at ha
      have hq : (projMap (adj := adj) G).comp (act g) = projMap G := by
        ext x : 1
        exact Quotient.sound ⟨⟨g, hg⟩, rfl⟩
      have hc := hm_comp (projMap G) (act g) n z
      rw [hq, ha, map_smul] at hc
      have hd : (2 : ℚ) • hm (projMap G) n z = 0 := by
        have : hm (projMap G) n z = -hm (projMap G) n z := by simpa using hc
        rw [two_smul]
        nth_rewrite 1 [this]
        exact neg_add_cancel _
      exact (smul_eq_zero.mp hd).resolve_left two_ne_zero
    · rw [hS z (fun v _ hv ↦ h1 v hv) fun v _ hv ↦ h2 v hv, map_zero]
  | insert v s _ ih =>
    intro z hz
    let t := hm (flip v (mem_univ v)) n z
    have hu (u : V) (hu : u ∉ insert v s) (e : ℚ) (he : e = 1 ∨ e = -1) :
        hm (flip u (mem_univ u)) n (z + e • t) = z + e • t ∨
          hm (flip u (mem_univ u)) n (z + e • t) = -(z + e • t) := by
      rw [map_add, map_smul, flip_comm]
      rcases hz u hu with h | h
      · left; rw [h]
      · right; rw [h, map_neg, smul_neg, neg_add]
    have h1 := ih (z + (1 : ℚ) • t) fun u hs ↦ ?_
    · have h2 := ih (z + (-1 : ℚ) • t) fun u hs ↦ ?_
      · have hd : (2 : ℚ) • hm (projMap G) n z = 0 := by
          rw [← map_smul, show (2 : ℚ) • z = (z + (1 : ℚ) • t) + (z + (-1 : ℚ) • t) by
            rw [two_smul, one_smul, neg_one_smul]; abel, map_add, h1, h2, add_zero]
        exact (smul_eq_zero.mp hd).resolve_left two_ne_zero
      · by_cases a : u = v
        · subst a
          right
          rw [map_add, map_smul, flip_flip, neg_one_smul, neg_one_smul, neg_add, neg_neg,
            add_comm]
        · exact hu u (by simp [a, hs]) _ (Or.inr rfl)
    · by_cases a : u = v
      · subst a
        left
        rw [map_add, map_smul, flip_flip, one_smul, one_smul, add_comm]
      · exact hu u (by simp [a, hs]) _ (Or.inl rfl)

/-- The quotient is rationally acyclic under the same hypothesis in all positive degrees. -/
theorem rationallyAcyclic [Finite V] (hf : Free adj G)
    (H : ∀ S : Set V, (∃ g ∈ G, ∃ s : Finset V, (∀ v, v ∈ s ↔ v ∈ S) ∧ ∏ v ∈ s, g v = -1) ∨
      ∀ n, 1 ≤ n → Vanish adj univ S n) : RationallyAcyclicSpace (Base adj G) where
  pathConnected := by
    have := pathConnected (adj := adj) (S := univ)
    exact (Quotient.mk_surjective (s := MulAction.orbitRel G (Full adj))).pathConnectedSpace
      continuous_quot_mk
  vanish n hn := by
    have := Fintype.ofFinite V
    refine CWComplexes.CoverTransfer.subsingleton_of_zero (covering hf) n ?_
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    exact projMap_zero (fun S ↦ (H S).imp_right fun h ↦ h n hn) Finset.univ z
      fun v hv ↦ absurd (Finset.mem_univ v) hv

end Homology

end TopologyByExample.OpenProblems.Resolved.CubeManifold
