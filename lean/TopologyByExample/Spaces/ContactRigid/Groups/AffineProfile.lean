/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Field.Rat
public import Mathlib.Data.Rat.Encodable
import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# An affine action and the compact-open obstruction

The affine permutations of a field act sharply transitively on ordered pairs
of distinct points. In characteristic zero translations give fixed-point-free
homeomorphisms of infinite order.

Suppose the field is countable with a connected Hausdorff topology invariant
under affine permutations, and compact subsets are finite. The translations
depend continuously on their parameter for the compact-open topology. If
composition were continuous, evaluating the composite of two translations at
zero would give continuous addition. The resulting Hausdorff topological group
would be completely regular and hence totally disconnected by countability.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.AffineProfile

variable {K : Type} [Field K]

/-- The affine group acting on the underlying set of a field. -/
def affine (K : Type) [Field K] : Subgroup (Equiv.Perm K) where
  carrier := {g | ∃ a b : K, a ≠ 0 ∧ ∀ x, g x = a * x + b}
  one_mem' := ⟨1, 0, one_ne_zero, fun _ ↦ by simp⟩
  mul_mem' := by
    rintro g h ⟨a, b, ha, hg⟩ ⟨c, d, hc, hh⟩
    refine ⟨a * c, a * d + b, mul_ne_zero ha hc, fun x ↦ ?_⟩
    rw [Equiv.Perm.mul_apply, hg, hh]
    ring
  inv_mem' := by
    rintro g ⟨a, b, ha, hg⟩
    refine ⟨a⁻¹, -(a⁻¹ * b), inv_ne_zero ha, fun x ↦ ?_⟩
    apply g.injective
    rw [show g (g⁻¹ x) = x from g.apply_symm_apply x, hg]
    simp [mul_add, ha]

/-- The affine permutation with given coefficients. -/
def motion (a b : K) (ha : a ≠ 0) : affine K :=
  ⟨{ toFun := fun x ↦ a * x + b
     invFun := fun y ↦ (y - b) / a
     left_inv := fun x ↦ by simp [ha]
     right_inv := fun y ↦ by simp [mul_div_cancel₀ _ ha] }, a, b, ha, fun _ ↦ rfl⟩

private theorem unique {g h : affine K} {x y : K} (hxy : x ≠ y)
    (hx : g • x = h • x) (hy : g • y = h • y) : g = h := by
  obtain ⟨a, b, _, hg⟩ := g.property
  obtain ⟨c, d, _, hh⟩ := h.property
  change g.val x = h.val x at hx
  change g.val y = h.val y at hy
  rw [hg, hh] at hx hy
  have he : a = c := by
    apply mul_right_cancel₀ (sub_ne_zero.mpr hxy)
    calc
      a * (x - y) = (a * x + b) - (a * y + b) := by ring
      _ = c * (x - y) := by rw [hx, hy]; ring
  subst c
  obtain rfl := add_left_cancel hx
  exact Subtype.ext (Equiv.ext fun z ↦ (hg z).trans (hh z).symm)

instance [Countable K] : Countable (affine K) :=
  Function.Injective.countable (f := fun g : affine K ↦ (g • (0 : K), g • (1 : K)))
    (fun _ _ he ↦ unique zero_ne_one (congrArg Prod.fst he) (congrArg Prod.snd he))

/-- Affine interpolation on two points. -/
theorem two (x y u v : K) (hxy : x ≠ y) (huv : u ≠ v) :
    ∃ g : affine K, g • x = u ∧ g • y = v := by
  let a := (v - u) / (y - x)
  have h : a ≠ 0 := div_ne_zero (sub_ne_zero.mpr huv.symm) (sub_ne_zero.mpr hxy.symm)
  refine ⟨motion a (u - a * x) h, ?_, ?_⟩
  · change a * x + (u - a * x) = u
    ring
  · change a * y + (u - a * x) = v
    calc
      _ = a * (y - x) + u := by ring
      _ = v := by rw [show a * (y - x) = v - u from div_mul_cancel₀ _ (sub_ne_zero.mpr hxy.symm),
          sub_add_cancel]

/-- Every nonidentity affine permutation fixes at most one point. -/
theorem finite_fixed (g : affine K) (hg : g ≠ 1) : {x : K | g • x = x}.Finite := by
  apply Set.Subsingleton.finite
  intro x hx y hy
  by_contra hne
  exact hg (unique hne (hx.trans (one_smul _ _).symm) (hy.trans (one_smul _ _).symm))

section
variable [TopologicalSpace K]
variable (hc : ∀ g : affine K, Continuous (fun x : K ↦ g • x))

private def shift (t : K) : K ≃ₜ K where
  toFun x := x + t
  invFun x := x + -t
  left_inv := fun x ↦ by simp
  right_inv := fun x ↦ by simp
  continuous_toFun := by
    have h : Continuous (fun x : K ↦ 1 * x + t) := hc (motion 1 t one_ne_zero)
    simpa using h
  continuous_invFun := by
    have h : Continuous (fun x : K ↦ 1 * x + -t) := hc (motion 1 (-t) one_ne_zero)
    simpa using h

include hc in
/-- If compact sets are finite then continuity of composition is impossible. -/
theorem not_continuous_comp [Countable K] [T2Space K] [PreconnectedSpace K]
    (hfin : ∀ S : Set K, IsCompact S → S.Finite) :
    ¬ (let : TopologicalSpace (K ≃ₜ K) := compactOpenHomeoTopology (K)
      Continuous (fun p : (K ≃ₜ K) × (K ≃ₜ K) ↦ p.1.trans p.2)) := by
  intro h
  let : TopologicalSpace (K ≃ₜ K) := compactOpenHomeoTopology K
  have hs : Continuous (shift hc) := by
    refine continuous_induced_rng.mpr (ContinuousMap.continuous_compactOpen.mpr ?_)
    intro S hS U hU
    have he : {t | MapsTo ((shift hc t).toContinuousMap) S U} =
        ⋂ x ∈ S, {t | x + t ∈ U} := by
      ext t
      exact ⟨fun ht ↦ mem_iInter₂.mpr fun _ hx ↦ ht hx,
        fun ht _ hx ↦ mem_iInter₂.mp ht _ hx⟩
    change IsOpen {t | MapsTo ((shift hc t).toContinuousMap) S U}
    rw [he]
    refine (hfin S hS).isOpen_biInter fun x _ ↦ ?_
    have h' : Continuous (fun t : K ↦ 1 * t + x) := hc (motion 1 x one_ne_zero)
    have h'' : Continuous (fun t : K ↦ x + t) := by simpa [add_comm] using h'
    exact hU.preimage h''
  have eval : Continuous (fun f : C(K, K) ↦ f 0) := continuous_eval_const _
  have ev : Continuous (fun f : K ≃ₜ K ↦ f 0) :=
    eval.comp
      (show Continuous (fun f : K ≃ₜ K ↦ f.toContinuousMap) from continuous_induced_dom)
  have comp := ev.comp (h.comp
    ((hs.comp continuous_fst).prodMk (hs.comp continuous_snd)))
  have add : Continuous (fun p : K × K ↦ p.1 + p.2) := by
    change Continuous (fun p : K × K ↦ 0 + p.1 + p.2) at comp
    simpa only [zero_add] using comp
  have neg : Continuous (fun x : K ↦ -x) := by
    have h' : Continuous (fun x : K ↦ (-1) * x + 0) := hc (motion _ _ (neg_ne_zero.mpr one_ne_zero))
    simpa using h'
  have : ContinuousAdd K := ⟨add⟩
  have : ContinuousNeg K := ⟨neg⟩
  have : IsTopologicalAddGroup K := ⟨⟩
  let : UniformSpace K := IsTopologicalAddGroup.rightUniformSpace K
  have hn : (Set.univ : Set K).Subsingleton :=
    countable_univ.isTotallyDisconnected _ Subset.rfl isPreconnected_univ
  exact zero_ne_one (hn (mem_univ 0) (mem_univ 1))

include hc in
/-- If compact sets are finite then the homeomorphisms do not form a topological group. -/
theorem negative [Countable K] [T2Space K] [PreconnectedSpace K]
    (hfin : ∀ S : Set K, IsCompact S → S.Finite) : ¬ CompactOpenHomeoGroup K :=
  fun h ↦ not_continuous_comp hc hfin h.continuous_comp

end
end TopologyByExample.AffineProfile
