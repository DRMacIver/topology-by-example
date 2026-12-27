/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Resolved.Core
import TopologyByExample.Spaces.SparseTwin017
import Mathlib.NumberTheory.Padics.ProperSpace

/-!
# TBE-OP-3977: the closure of a feebly compact subgroup

Let `K` be the power of the compact group of `2`-adic integers indexed by
the real numbers. Let `N` be its Σ-product, a dense countably compact subgroup, and let `z` be the
constant point one, no nonzero multiple of which lies in `N`. On `N × ℤ` take as basic
neighbourhoods of zero the sets of all `(n, -k)` with `k` a natural number and `n - k z` in a given
neighbourhood of zero in `K`. This is a Hausdorff paratopological group in which `N × {0}` is
countably compact, and its closure is the set of all `(n, k)` with `k ≥ 0`, which is not a subgroup.

The question is the Hausdorff case of Problem 5.2 in M. G. Tkachenko's chapter of *Recent Progress
in General Topology III* (2014).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Resolved.SigmaClosure

private instance : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩

private abbrev M : Type := Multiplicative ℤ_[2]

/-- The compact group. -/
private abbrev K : Type := ℝ → M

/-- The Σ-product. -/
private noncomputable abbrev N : Subgroup K := sigmaProduct ℝ M

/-- The point with all coordinates one. -/
private noncomputable def z : K := fun _ ↦ Multiplicative.ofAdd 1

private theorem z_zpow_apply (j : ℤ) (r : ℝ) : (z ^ j) r = Multiplicative.ofAdd (j : ℤ_[2]) := by
  rw [Pi.pow_apply, z, ← ofAdd_zsmul, zsmul_one]

private theorem eq_zero_of_mem {j : ℤ} (h : z ^ j ∈ N) : j = 0 := by
  by_contra hj
  have h1 : (mulSupport (z ^ j)).Countable := h
  have h2 : mulSupport (z ^ j) = univ := eq_univ_of_forall fun r h ↦ hj (by
    rw [z_zpow_apply] at h
    have h3 : (j : ℤ_[2]) = 0 := Multiplicative.ofAdd.injective h
    exact_mod_cast h3)
  rw [h2] at h1
  exact not_countable_univ h1

/-- The Σ-product is dense. -/
private theorem exists_mem {V : Set K} (hV : IsOpen V) (hne : V.Nonempty) : ∃ n : N, n.val ∈ V := by
  classical
  obtain ⟨x, hx⟩ := hne
  obtain ⟨F, u, hu, huV⟩ := isOpen_pi_iff.1 hV x hx
  refine ⟨⟨fun r ↦ if r ∈ F then x r else 1, ?_⟩, huV fun r hr ↦ ?_⟩
  · refine F.countable_toSet.mono fun r hr ↦ ?_
    by_contra h
    exact hr (ite_eq_right h)
  · change (if r ∈ F then x r else 1) ∈ u r
    have hr' : r ∈ F := hr
    simp only [hr', ite_true]
    exact (hu r hr).2

private abbrev A : Type := Additive N × ℤ

/-- The value of an element in the compact group. -/
private noncomputable def val (p : A) : K := (p.1.toMul : N).val * z ^ p.2

private theorem val_add (p q : A) : val (p + q) = val p * val q := by
  change (p.1.toMul * q.1.toMul : N).val * z ^ (p.2 + q.2) = _
  rw [zpow_add, Subgroup.coe_mul, val, val]
  exact mul_mul_mul_comm _ _ _ _

private theorem val_injective {p : A} (h : val p = 1) : p = 0 := by
  have h1 : z ^ p.2 = ((p.1.toMul : N)⁻¹).val := by
    rw [Subgroup.coe_inv]
    exact eq_inv_of_mul_eq_one_right h
  have h2 : p.2 = 0 := eq_zero_of_mem (h1 ▸ ((p.1.toMul : N)⁻¹).property)
  have h3 : (p.1.toMul : N).val = 1 := by
    have := h
    rwa [val, h2, zpow_zero, mul_one] at this
  exact Prod.ext (Subtype.ext h3) h2

/-- The open neighbourhoods of the identity in the compact group. -/
private abbrev Nb : Type := {V : Set K // IsOpen V ∧ 1 ∈ V}

/-- The basic neighbourhoods. -/
private noncomputable def S : ZeroNhds.System A Nb where
  U V := {p | p.2 ≤ 0 ∧ val p ∈ V.val}
  ne := ⟨univ, isOpen_univ, mem_univ _⟩
  zero_mem V := ⟨le_rfl, by
    have : val 0 = 1 := by
      change (1 : N).val * z ^ (0 : ℤ) = 1
      rw [zpow_zero, mul_one, Subgroup.coe_one]
    rw [this]
    exact V.property.2⟩
  dir V W := ⟨⟨V.val ∩ W.val, V.property.1.inter W.property.1, V.property.2, W.property.2⟩,
    fun _ hp ↦ ⟨⟨hp.1, hp.2.1⟩, hp.1, hp.2.2⟩⟩
  opn V p hp := ⟨⟨{w | val p * w ∈ V.val},
    V.property.1.preimage (continuous_const.mul continuous_id), by
      change val p * 1 ∈ V.val; rw [mul_one]; exact hp.2⟩, fun u hu ↦
    ⟨add_nonpos hp.1 hu.1, by rw [val_add]; exact hu.2⟩⟩

private theorem mem_U {V : Nb} {p : A} : p ∈ S.U V ↔ p.2 ≤ 0 ∧ val p ∈ V.val := Iff.rfl

private noncomputable instance : TopologicalSpace A := S.top

private theorem para : IsParatopologicalGroup (Multiplicative A) :=
  S.isParatopologicalGroup fun V ↦ by
    obtain ⟨W, hW, h1, hWV⟩ := exists_open_nhds_one_mul_subset (V.property.1.mem_nhds V.property.2)
    exact ⟨⟨W, hW, h1⟩, fun u hu v hv ↦ ⟨add_nonpos hu.1 hv.1, by
      rw [val_add]
      exact hWV (mul_mem_mul hu.2 hv.2)⟩⟩

private theorem t2 : T2Space A := S.t2 fun g hg ↦ by
  have h1 : val g ≠ 1 := fun h ↦ hg (val_injective h)
  obtain ⟨O₁, O₂, h1, h2, h3, h4, h5⟩ := t2_separation h1
  refine ⟨⟨O₂ ∩ {w | val g * w ∈ O₁}, h2.inter (h1.preimage (continuous_const.mul continuous_id)),
    h4, by change val g * 1 ∈ O₁; rwa [mul_one]⟩, fun u hu v hv h ↦ ?_⟩
  have h6 : val g * val u ∈ O₁ := hu.2.2
  rw [← val_add, h] at h6
  exact disjoint_left.1 h5 h6 hv.2.1

/-- The copy of the Σ-product. -/
private noncomputable def φ : N →* Multiplicative A where
  toFun n := Multiplicative.ofAdd (Additive.ofMul n, 0)
  map_one' := rfl
  map_mul' _ _ := rfl

private theorem val_φ (n : N) : val (φ n).toAdd = n.val := by
  change n.val * z ^ (0 : ℤ) = _
  rw [zpow_zero, mul_one]

private theorem continuous_φ : Continuous φ := by
  refine continuous_iff_continuousAt.2 fun n ↦ S.tendsto_iff.2 fun V ↦ ?_
  have h1 : Continuous fun m : N ↦ m.val * (n⁻¹ : N).val :=
    continuous_subtypeVal.mul continuous_const
  have h2 := h1.continuousAt.preimage_mem_nhds (x := n) (t := V.val) (V.property.1.mem_nhds (by
    rw [← Subgroup.coe_mul, mul_inv_cancel]
    exact V.property.2))
  filter_upwards [h2] with m hm
  refine ⟨le_rfl, ?_⟩
  have h3 : ((φ m).toAdd - (φ n).toAdd : A) = (φ (m * n⁻¹)).toAdd := by
    rw [map_mul, map_inv]
    exact sub_eq_add_neg _ _
  change val ((φ m).toAdd - (φ n).toAdd) ∈ V.val
  rw [h3, val_φ]
  exact hm

/-- In a countably compact space, a locally finite family of nonempty sets is finite. -/
private theorem feeblyCompact {Y : Type} [TopologicalSpace Y] [CountablyCompactSpace Y] :
    IsFeeblyCompact Y := by
  intro ι f _ hf
  by_contra hinf
  have hinf' : {i : ι | (univ ∩ f i).Nonempty}.Infinite := hinf
  let e : ℕ ↪ {i : ι | (univ ∩ f i).Nonempty} := hinf'.natEmbedding
  choose x hx using fun n ↦ (e n).property
  obtain ⟨y, _, hy⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt x
    (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨U, hU, hfin⟩ := hf y
  have hfreq := hy.frequently hU
  rw [Nat.frequently_atTop_iff_infinite] at hfreq
  exact hfreq ((hfin.preimage (Subtype.val_injective.comp e.injective).injOn).subset
    fun n hn ↦ ⟨x n, (hx n).2, hn⟩)

private theorem mem_closure {n : N} {k : ℤ} (hk : 0 ≤ k) :
    Multiplicative.ofAdd ((Additive.ofMul n, k) : A) ∈
      closure (φ.range : Set (Multiplicative A)) := by
  refine S.mem_closure_iff.2 fun V ↦ ?_
  obtain ⟨m, hm⟩ := exists_mem (V := {w | w * z ^ (-k) ∈ V.val})
    (V.property.1.preimage (continuous_id.mul continuous_const)) ⟨z ^ k, by
      change z ^ k * z ^ (-k) ∈ V.val
      rw [← zpow_add, add_neg_cancel, zpow_zero]
      exact V.property.2⟩
  refine ⟨(Additive.ofMul m, -k), ⟨neg_nonpos.2 hk, hm⟩, n * m, ?_⟩
  exact Prod.ext rfl (add_neg_cancel k).symm

private theorem notMem_closure {n : N} {k : ℤ} (hk : k < 0) :
    Multiplicative.ofAdd ((Additive.ofMul n, k) : A) ∉
      closure (φ.range : Set (Multiplicative A)) := by
  intro h
  obtain ⟨u, hu, m, hm⟩ := S.mem_closure_iff.1 h ⟨univ, isOpen_univ, mem_univ _⟩
  have h1 : (0 : ℤ) = k + u.2 := congrArg (fun p : Multiplicative A ↦ p.toAdd.2) hm
  have := hu.1
  omega

/-- **TBE-OP-3977** is refuted: in a Hausdorff paratopological group the closure of a feebly compact
subgroup need not be a subgroup. -/
public theorem op3977 : ¬ TkachenkoClosureFeeblyCompactSubgroupHausdorffParatopIsSubgroup := by
  intro h
  have : CountablyCompactSpace N := inferInstance
  have hc : CountablyCompactSpace (φ.range : Set (Multiplicative A)) :=
    isCountablyCompact_iff_countablyCompactSpace.1 (by
      rw [MonoidHom.coe_range, ← image_univ]
      exact CountablyCompactSpace.isCountablyCompact_univ.image continuous_φ)
  have h1 := (h (Multiplicative A) φ.range para t2 feeblyCompact _
    (mem_closure (n := 1) (k := 1) zero_le_one) _ (mem_closure (n := 1) (k := 1) zero_le_one)).2
  exact notMem_closure (n := 1) (k := -1) (by norm_num) h1

end TopologyByExample.OpenProblems.Resolved.SigmaClosure
