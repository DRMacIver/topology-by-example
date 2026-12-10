/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2446.Norm
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas

/-!
# The characterized subgroup as a complete normed group

For `u : ℕ → ℤ` let `H = {x | u n • x → 0}` in `UnitAddCircle`. Put `c 0 = 1` and
`c (n + 1) = u n`. The map `x ↦ (c k • x)_k` identifies `H` with the subgroup `S` of the
bounded sequences `ℕ →ᵇ UnitAddCircle` consisting of the sequences `f` with `f k = c k • f 0`
for all `k` and `f k → 0`; on `S` the sup norm is `N(x) = max(‖x‖, sup_n ‖u n • x‖)`. The
subgroup `S` is closed, hence complete, hence a Baire space. We prove:

* if `S` is uncountable then it has nonzero elements of arbitrarily small norm (the sets of
  elements whose coordinates are below `ρ / 3` from the index `m` on are countable, since
  their first `m` coordinates are separated in a compact space);
* if `H` is a countable union of closed subsets `F m` of the circle, then for some `m`, some
  `p ∈ S` and some `r > 0`, every `g ∈ S` with `‖g‖ < r` has `p 0 + g 0 ∈ F m` (Baire).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology BoundedContinuousFunction

namespace TopologyByExample.CharacterizedFSigma

/-- If `‖f‖` exceeds `c ≥ 0` for a bounded continuous function `f`, then some value of `f` has
norm above `c`. -/
theorem exists_lt_norm_apply {α β : Type*} [TopologicalSpace α] [SeminormedAddCommGroup β]
    {f : α →ᵇ β} {c : ℝ} (hc : 0 ≤ c) (h : c < ‖f‖) : ∃ a, c < ‖f a‖ := by
  by_contra! h'
  exact lt_irrefl _ (h.trans_le ((norm_le hc).2 h'))

/-- The coefficients `1, u 0, u 1, …`. -/
def coef (u : ℕ → ℤ) : ℕ → ℤ
  | 0 => 1
  | n + 1 => u n

/-- The characterized subgroup `{x | u n • x → 0}` of the additive unit circle, as a set. -/
def charSet (u : ℕ → ℤ) : Set UnitAddCircle :=
  {x | Tendsto (fun n => u n • x) atTop (𝓝 0)}

/-- The bounded sequences in the circle tending to `0` form a closed set. -/
theorem isClosed_setOf_tendsto_zero :
    IsClosed {f : ℕ →ᵇ UnitAddCircle | Tendsto (⇑f) atTop (𝓝 0)} := by
  refine isClosed_of_closure_subset fun f hf => ?_
  refine Metric.tendsto_atTop.2 fun ε hε => ?_
  obtain ⟨g, hg, hfg⟩ := Metric.mem_closure_iff.1 hf (ε / 2) (half_pos hε)
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 (show Tendsto (⇑g) atTop (𝓝 0) from hg) (ε / 2)
    (half_pos hε)
  refine ⟨N, fun n hn => ?_⟩
  calc dist (f n) 0 ≤ dist (f n) (g n) + dist (g n) 0 := dist_triangle _ _ _
    _ < ε / 2 + ε / 2 := add_lt_add_of_le_of_lt ((dist_coe_le_dist n).trans hfg.le) (hN n hn)
    _ = ε := add_halves ε

/-- The subgroup `S` of bounded sequences `f` with `f k = coef u k • f 0` and `f k → 0`. -/
def seqSubgroup (u : ℕ → ℤ) : AddSubgroup (ℕ →ᵇ UnitAddCircle) where
  carrier := {f | (∀ k, f k = coef u k • f 0) ∧ Tendsto (⇑f) atTop (𝓝 0)}
  zero_mem' := ⟨fun k => by simp, tendsto_const_nhds⟩
  add_mem' := fun {f g} hf hg => by
    refine ⟨fun k => ?_, ?_⟩
    · rw [FunLike.coe_add, Pi.add_apply, Pi.add_apply, hf.1 k, hg.1 k, smul_add]
    · change Tendsto (fun n => (f + g) n) atTop (𝓝 0)
      simpa using hf.2.add hg.2
  neg_mem' := fun {f} hf => by
    refine ⟨fun k => ?_, ?_⟩
    · rw [FunLike.coe_neg, Pi.neg_apply, Pi.neg_apply, hf.1 k, smul_neg]
    · change Tendsto (fun n => (-f) n) atTop (𝓝 0)
      simpa using hf.2.neg

/-- Membership in `S`. -/
theorem mem_seqSubgroup {u : ℕ → ℤ} {f : ℕ →ᵇ UnitAddCircle} :
    f ∈ seqSubgroup u ↔ (∀ k, f k = coef u k • f 0) ∧ Tendsto (⇑f) atTop (𝓝 0) :=
  Iff.rfl

/-- The subgroup `S` is closed. -/
theorem isClosed_seqSubgroup (u : ℕ → ℤ) :
    IsClosed (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)) := by
  have h : (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)) =
      (⋂ k, {f : ℕ →ᵇ UnitAddCircle | f k = coef u k • f 0}) ∩ {f | Tendsto (⇑f) atTop (𝓝 0)} := by
    ext f; simp [mem_seqSubgroup]
  rw [h]
  exact (isClosed_iInter fun k => isClosed_eq (continuous_eval_const k)
    ((continuous_zsmul (coef u k)).comp (continuous_eval_const 0))).inter
    isClosed_setOf_tendsto_zero

/-- The sequence of multiples `(coef u k • x)_k` as a bounded sequence. -/
noncomputable def emb (u : ℕ → ℤ) (x : UnitAddCircle) : ℕ →ᵇ UnitAddCircle :=
  mkOfDiscrete (fun k => coef u k • x) 1 fun a b => by
    have ha := AddCircle.norm_le_half_period (p := (1 : ℝ)) (x := coef u a • x) one_ne_zero
    have hb := AddCircle.norm_le_half_period (p := (1 : ℝ)) (x := coef u b • x) one_ne_zero
    rw [dist_eq_norm]
    refine (norm_sub_le _ _).trans ?_
    norm_num at ha hb
    linarith

/-- The coordinates of `emb u x`. -/
@[simp]
theorem emb_apply (u : ℕ → ℤ) (x : UnitAddCircle) (k : ℕ) : emb u x k = coef u k • x :=
  rfl

/-- A point of the characterized subgroup gives an element of `S`. -/
theorem emb_mem {u : ℕ → ℤ} {x : UnitAddCircle} (hx : x ∈ charSet u) :
    emb u x ∈ seqSubgroup u :=
  ⟨fun k => by simp [coef], (tendsto_add_atTop_iff_nat 1).1 hx⟩

/-- The base coordinate of an element of `S` lies in the characterized subgroup. -/
theorem apply_zero_mem {u : ℕ → ℤ} {f : ℕ →ᵇ UnitAddCircle} (hf : f ∈ seqSubgroup u) :
    f 0 ∈ charSet u := by
  have h := (tendsto_add_atTop_iff_nat 1).2 hf.2
  refine h.congr fun n => ?_
  exact hf.1 (n + 1)

/-- The characterized subgroup is the image of `S` under the base coordinate. -/
theorem charSet_subset_image (u : ℕ → ℤ) :
    charSet u ⊆ (fun f : ℕ →ᵇ UnitAddCircle => f 0) '' (seqSubgroup u : Set _) :=
  fun x hx => ⟨emb u x, emb_mem hx, by simp [coef]⟩

/-- If `S` is uncountable, it has nonzero elements of arbitrarily small norm. -/
theorem exists_small_ne_zero {u : ℕ → ℤ}
    (hS : ¬ (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)).Countable) {ρ : ℝ} (hρ : 0 < ρ) :
    ∃ z ∈ seqSubgroup u, z ≠ 0 ∧ ‖z‖ < ρ := by
  by_contra! h
  apply hS
  have hcov : (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)) ⊆
      ⋃ m : ℕ, {f | f ∈ seqSubgroup u ∧ ∀ k, m ≤ k → ‖f k‖ < ρ / 3} := by
    intro f hf
    obtain ⟨m, hm⟩ := Metric.tendsto_atTop.1 (mem_seqSubgroup.1 hf).2 (ρ / 3) (by positivity)
    exact mem_iUnion.2 ⟨m, hf, fun k hk => by simpa using hm k hk⟩
  refine (countable_iUnion fun m => ?_).mono hcov
  let φ : (ℕ →ᵇ UnitAddCircle) → (Fin m → UnitAddCircle) := fun f i => f i
  refine Set.PairwiseDisjoint.countable_of_isOpen (s := fun f => Metric.ball (φ f) (ρ / 3)) ?_
    (fun _ _ => Metric.isOpen_ball) (fun f _ => ⟨φ f, Metric.mem_ball_self (by positivity)⟩)
  intro f hf g hg hfg
  apply Metric.ball_disjoint_ball
  have hρfg := h (f - g) (sub_mem hf.1 hg.1) (sub_ne_zero.2 hfg)
  obtain ⟨k, hk⟩ := exists_lt_norm_apply (f := f - g) (c := 2 * ρ / 3) (by positivity)
    (by linarith)
  rw [FunLike.coe_sub, Pi.sub_apply] at hk
  have hkm : k < m := by
    by_contra! hkm
    have := norm_sub_le (f k) (g k)
    have := hf.2 k hkm
    have := hg.2 k hkm
    linarith
  calc ρ / 3 + ρ / 3 ≤ ‖f k - g k‖ := by linarith
    _ = dist (φ f ⟨k, hkm⟩) (φ g ⟨k, hkm⟩) := by simp [φ, dist_eq_norm]
    _ ≤ dist (φ f) (φ g) := dist_le_pi_dist _ _ _

/-- Baire step: if the characterized subgroup is a countable union of closed sets `F m`, then
for some `m`, `p ∈ S` and `r > 0`, every `g ∈ S` of norm `< r` has `p 0 + g 0 ∈ F m`. -/
theorem exists_ball_subset {u : ℕ → ℤ} {F : ℕ → Set UnitAddCircle} (hF : ∀ m, IsClosed (F m))
    (hH : charSet u = ⋃ m, F m) :
    ∃ m, ∃ p ∈ seqSubgroup u, ∃ r > 0, ∀ g ∈ seqSubgroup u, ‖g‖ < r → p 0 + g 0 ∈ F m := by
  have : CompleteSpace (seqSubgroup u) := (isClosed_seqSubgroup u).completeSpace_coe
  let G : ℕ → Set (seqSubgroup u) := fun m => {f | (f : ℕ →ᵇ UnitAddCircle) 0 ∈ F m}
  have hG : ∀ m, IsClosed (G m) := fun m =>
    (hF m).preimage ((continuous_eval_const 0).comp continuous_subtypeVal)
  have hU : ⋃ m, G m = univ := by
    refine eq_univ_of_forall fun f => ?_
    have : (f : ℕ →ᵇ UnitAddCircle) 0 ∈ ⋃ m, F m := hH ▸ apply_zero_mem f.property
    simpa [G] using this
  obtain ⟨m, p, hp⟩ := nonempty_interior_of_iUnion_of_closed hG hU
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 isOpen_interior p hp
  refine ⟨m, p, p.property, r, hr, fun g hg hgr => ?_⟩
  have hmem : (⟨p + g, add_mem p.property hg⟩ : seqSubgroup u) ∈ G m := by
    refine interior_subset (hball ?_)
    rw [Metric.mem_ball, Subtype.dist_eq]
    simpa [dist_eq_norm] using hgr
  simpa [G] using hmem

end TopologyByExample.CharacterizedFSigma
