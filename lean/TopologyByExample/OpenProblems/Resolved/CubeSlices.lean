/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CircleRoots
public import TopologyByExample.OpenProblems.Resolved.ConvexPieces
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.OpenProblems.Resolved.CubeCuts
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.MetricSpace.ProperSpace.Real
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic

/-!
# Sets which cut a subset of the Hilbert cube in one direction

Let `K` be a closed subset of the Hilbert cube which does not depend on the coordinate `n`. We
consider closed subsets `L` of `K` which cut `K` between the two sides in this direction. A map of
`K` to the circle has an `m`-th root if its restriction to `L` has one. If every neighbourhood of
`K` contains an intersection of partitions of the cube in some other directions, then every
neighbourhood of `L` contains an intersection of partitions in these directions and in the
direction `n`. If `K` is a connected finite union of convex sets, then the set where a given
piecewise affine function agrees with a zigzag function of the coordinate `n` contains a connected
set of the same kind which cuts `K`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.ConvexPieces

open CircleRoots PolishSpaces

/-- The side of `K` on which the coordinate `n` is zero. -/
abbrev Side (n : ℕ) (K : Set Q) : Type := {x : Q // x ∈ K ∧ x n = 0}

/-- The point over a point of the side at a given height. -/
def lift (n : ℕ) (K : Set Q) (p : Side n K × unitInterval) : Q := update p.1.val n p.2

theorem continuous_lift (n : ℕ) (K : Set Q) : Continuous (lift n K) :=
  (continuous_subtypeVal.comp continuous_fst).update n continuous_snd

theorem lift_mem {N n : ℕ} (hn : N ≤ n) {K : Set Q} (hK : Free N K)
    (p : Side n K × unitInterval) : lift n K p ∈ K :=
  hK _ p.1.property.1 n hn p.2

theorem lift_self (n : ℕ) (K : Set Q) (p : Side n K × unitInterval) : lift n K p n = p.2 :=
  update_self ..

theorem lift_zero (n : ℕ) (K : Set Q) (y : Side n K) : lift n K (y, 0) = y.val := by
  exact update_eq_self_iff.2 y.property.2.symm

/-- The coordinates of a point of `K`. -/
def split {N n : ℕ} (hn : N ≤ n) {K : Set Q} (hK : Free N K) (x : K) : Side n K × unitInterval :=
  (⟨update x.val n 0, hK _ x.property n hn 0, update_self ..⟩, x.val n)

theorem continuous_split {N n : ℕ} (hn : N ≤ n) {K : Set Q} (hK : Free N K) :
    Continuous (split hn hK) := by
  refine Continuous.prodMk (Continuous.subtype_mk
    (continuous_subtypeVal.update n continuous_const) _) ?_
  exact (continuous_apply n).comp continuous_subtypeVal

theorem lift_split {N n : ℕ} (hn : N ≤ n) {K : Set Q} (hK : Free N K) (x : K) :
    lift n K (split hn hK x) = x.val := by
  simp [lift, split]

/-- The set `L` cuts `K` between the sides in the direction `n`. -/
def CutsIn (n : ℕ) (K L : Set Q) : Prop := Cuts (lift n K ⁻¹' L)

/-- A root on a set which cuts `K` gives a root on `K`. -/
theorem CutsIn.exists_root {N n : ℕ} (hn : N ≤ n) {K L : Set Q} (hK : Free N K)
    (hKc : IsClosed K) (hL : IsClosed L) (h : CutsIn n K L) {g : Q → Circle}
    (hg : ContinuousOn g K) {m : ℕ} (hm : m ≠ 0) {r : Q → Circle} (hr : ContinuousOn r L)
    (hrg : ∀ x ∈ L, r x ^ m = g x) :
    ∃ R : Q → Circle, ContinuousOn R K ∧ ∀ x ∈ K, R x ^ m = g x := by
  classical
  have hm' : (m : ℝ) ≠ 0 := Nat.cast_ne_zero.2 hm
  have hS : IsClosed {x : Q | x ∈ K ∧ x n = 0} :=
    hKc.inter (isClosed_eq (continuous_apply n) continuous_const)
  have : CompactSpace (Side n K) := isCompact_iff_compactSpace.1 hS.isCompact
  have : TopologicalSpace.MetrizableSpace (Side n K) :=
    IsEmbedding.subtypeVal.metrizableSpace
  let _ : MetricSpace (Side n K) := TopologicalSpace.metrizableSpaceMetric _
  have hF : Continuous fun p ↦ g (lift n K p) :=
    hg.comp_continuous (continuous_lift n K) (lift_mem hn hK)
  obtain ⟨G, hG, hG0, hGF⟩ := exists_log_prod hF
  obtain ⟨R, hR, hRg⟩ := CircleRoots.exists_root (hL.preimage (continuous_lift n K)) h
    (g := fun y ↦ g (lift n K (y, 0))) (hF.comp (Continuous.prodMk_left 0)) hm
    (r := fun p ↦ r (lift n K p) * Circle.exp (-(G p / m)))
    ((hr.comp (continuous_lift n K).continuousOn fun p hp ↦ hp).mul
      (Circle.exp.continuous.comp (hG.div_const _).neg).continuousOn) fun p hp ↦ by
        have h1 : (m : ℝ) * -(G p / m) = -G p := by field_simp
        rw [mul_pow, hrg _ hp, ← Circle.exp_nsmul, nsmul_eq_mul, h1, hGF p.1 p.2, mul_assoc,
          ← Circle.exp_add, add_neg_cancel, Circle.exp_zero, mul_one]
  let T : K → Circle := fun x ↦
    R (split hn hK x).1 * Circle.exp (G (split hn hK x) / m)
  have hT : Continuous T := by
    have h1 := continuous_split hn hK
    exact (hR.comp (continuous_fst.comp h1)).mul
      (Circle.exp.continuous.comp ((hG.comp h1).div_const _))
  have hTe : ∀ x : K, (fun x : Q ↦ if hx : x ∈ K then T ⟨x, hx⟩ else 1) x = T x := fun x ↦ by
    simp
  refine ⟨fun x ↦ if hx : x ∈ K then T ⟨x, hx⟩ else 1,
    continuousOn_iff_continuous_domRestrict.2 (hT.congr fun x ↦ (hTe x).symm), fun x hx ↦ ?_⟩
  refine (congrArg (· ^ m) (hTe ⟨x, hx⟩)).trans ?_
  have h1 : (m : ℝ) * (G (split hn hK ⟨x, hx⟩) / m) = G (split hn hK ⟨x, hx⟩) := by field_simp
  change (R _ * _) ^ m = _
  rw [mul_pow, hRg, ← Circle.exp_nsmul, nsmul_eq_mul, h1, ← hGF]
  exact congrArg g (lift_split hn hK ⟨x, hx⟩)

/-- Every neighbourhood of `K` contains an intersection of partitions of the cube in the
directions from `2` up to `N`. -/
def Essential (N : ℕ) (K : Set Q) : Prop :=
  ∀ O : Set Q, IsOpen O → K ⊆ O → ∃ S : ℕ → Set Q,
    (∀ i, IsPartitionBetween (S i) {x | x i = 0} {x | x i = 1}) ∧ (⋂ i ∈ Ico 2 N, S i) ⊆ O

theorem Essential.mono {N M : ℕ} (h : N ≤ M) {K : Set Q} (hK : Essential N K) : Essential M K :=
  fun O hO hKO ↦ by
    obtain ⟨S, hS, hSO⟩ := hK O hO hKO
    exact ⟨S, hS, (biInter_subset_biInter_left (Ico_subset_Ico_right h)).trans hSO⟩

/-- Partitions in the direction `n` are added when one passes to a set which cuts `K`. -/
theorem CutsIn.essential {N n : ℕ} (hn : N ≤ n) (hn2 : 2 ≤ n) {K L : Set Q} (hK : Free N K)
    (hKc : IsClosed K) (h : CutsIn n K L) (hE : Essential N K) : Essential (n + 1) L := by
  classical
  intro O hO hLO
  have hSc : IsClosed {x : Q | x ∈ K ∧ x n = 0} :=
    hKc.inter (isClosed_eq (continuous_apply n) continuous_const)
  have : CompactSpace (Side n K) := isCompact_iff_compactSpace.1 hSc.isCompact
  have hc := continuous_lift n K
  obtain ⟨A, B, hA, hB, hAB, hcov, h0, h1⟩ := h (lift n K ⁻¹' O) (hO.preimage hc)
    (preimage_mono hLO)
  have hO' := hO.preimage hc
  have hface : ∀ c : unitInterval, IsClosed {x : Q | x n = c} := fun c ↦
    isClosed_eq (continuous_apply n) continuous_const
  have hinj : ∀ p q : Side n K × unitInterval, lift n K p = lift n K q → p = q := fun p q hpq ↦ by
    have h2 : p.2 = q.2 := by rw [← lift_self n K p, ← lift_self n K q, hpq]
    refine Prod.ext (Subtype.ext (funext fun i ↦ ?_)) h2
    by_cases hi : i = n
    · rw [hi, p.1.property.2, q.1.property.2]
    · have h3 := congrFun hpq i
      rwa [lift, lift, update_of_ne hi, update_of_ne hi] at h3
  obtain ⟨U, V, hU, hV, hEU, hEV, hUV⟩ := normal_separation
    (s := lift n K '' (B ∪ lift n K ⁻¹' O)ᶜ ∪ {x | x n = 0})
    (t := lift n K '' (A ∪ lift n K ⁻¹' O)ᶜ ∪ {x | x n = 1})
    (((hB.union hO').isClosed_compl.isCompact.image hc).isClosed.union (hface 0))
    (((hA.union hO').isClosed_compl.isCompact.image hc).isClosed.union (hface 1)) (by
      refine disjoint_left.2 ?_
      rintro x (⟨p, hp, rfl⟩ | hx) (⟨q, hq, hqp⟩ | hx')
      · obtain rfl := hinj q p hqp
        rcases hcov.ge (mem_univ q) with (h4 | h4) | h4
        exacts [hq (Or.inl h4), hp (Or.inl h4), hp (Or.inr h4)]
      · have h2 : p.2 = 1 := (lift_self n K p).symm.trans hx'
        exact hp (Or.inl (h2 ▸ h1 p.1 : (p.1, p.2) ∈ B))
      · have h2 : q.2 = 0 := (lift_self n K q).symm.trans ((congrFun hqp n).trans hx)
        exact hq (Or.inl (h2 ▸ h0 q.1 : (q.1, q.2) ∈ A))
      · exact zero_ne_one ((show x n = 0 from hx).symm.trans hx'))
  obtain ⟨S, hS, hSO⟩ := hE (U ∪ V ∪ O) ((hU.union hV).union hO) fun x hx ↦ by
    let p := split hn hK ⟨x, hx⟩
    have hp : lift n K p = x := lift_split hn hK ⟨x, hx⟩
    by_cases hxO : x ∈ O
    · exact Or.inr hxO
    have hpO : p ∉ lift n K ⁻¹' O := fun h ↦ hxO (hp ▸ h)
    left
    by_cases hpA : p ∈ A
    · exact Or.inl (hEU (Or.inl ⟨p, fun h ↦ h.elim (disjoint_left.1 hAB hpA) hpO, hp⟩))
    · exact Or.inr (hEV (Or.inl ⟨p, fun h ↦ h.elim hpA hpO, hp⟩))
  refine ⟨update S n (U ∪ V)ᶜ, fun i ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases hi : i = n
    · subst hi
      rw [update_self]
      exact ⟨(hU.union hV).isClosed_compl, U, V, hU, hV, hUV, subset_union_right.trans hEU,
        subset_union_right.trans hEV, (compl_compl _).symm⟩
    · rw [update_of_ne hi]
      exact hS i
  · have h2 : x ∈ (U ∪ V)ᶜ := by
      have := mem_iInter₂.1 hx n ⟨hn2, Nat.lt_succ_self n⟩
      rwa [update_self] at this
    refine (hSO (mem_iInter₂.2 fun i hi ↦ ?_)).resolve_left h2
    have hin : i < n := hi.2.trans_le hn
    have := mem_iInter₂.1 hx i ⟨hi.1, hin.trans (Nat.lt_succ_self n)⟩
    rwa [update_of_ne hin.ne] at this

theorem essential_univ : Essential 0 univ := fun O _ hO ↦ by
  let c : unitInterval := ⟨1 / 2, by norm_num, by norm_num⟩
  have h0 : (0 : unitInterval) < c := Subtype.mk_lt_mk.2 (by norm_num)
  have h1 : c < (1 : unitInterval) := Subtype.mk_lt_mk.2 (by norm_num)
  refine ⟨fun i ↦ {x | x i = c}, fun i ↦ ⟨isClosed_eq (continuous_apply i) continuous_const,
    {x | x i < c}, {x | c < x i}, isOpen_lt (continuous_apply i) continuous_const,
    isOpen_lt continuous_const (continuous_apply i),
    disjoint_left.2 fun x h1 h2 ↦ lt_asymm (show x i < c from h1) h2, fun x hx ↦ ?_, fun x hx ↦ ?_,
    ?_⟩, (subset_univ _).trans hO⟩
  · change x i < c
    rwa [show x i = 0 from hx]
  · change c < x i
    rwa [show x i = 1 from hx]
  · ext x
    exact lt_or_lt_iff_ne (a := x i) (b := c)

/-- The function which rises from `-1 / 2` to `5 / 6`, falls to `1 / 6` and rises to `3 / 2`. -/
noncomputable def zig (s : ℝ) : ℝ :=
  max (min (-(1 / 2) + 4 * s) (3 / 2 + -2 * s)) (-(5 / 2) + 4 * s)

theorem zig_of_le {s : ℝ} (h : s ≤ 1 / 3) : zig s = -(1 / 2) + 4 * s := by
  rw [zig, min_eq_left (by linarith), max_eq_left (by linarith)]

theorem zig_of_mem {s : ℝ} (h : 1 / 3 ≤ s) (h' : s ≤ 2 / 3) : zig s = 3 / 2 + -2 * s := by
  rw [zig, min_eq_right (by linarith), max_eq_left (by linarith)]

theorem zig_of_ge {s : ℝ} (h : 2 / 3 ≤ s) : zig s = -(5 / 2) + 4 * s := by
  rw [zig, min_eq_right (by linarith), max_eq_right (by linarith)]

/-- The zigzag set contains a connected set which cuts `K`. -/
theorem exists_next {N n : ℕ} (hn : N ≤ n) {K : Set Q} (hK : IsPolyhedral N K)
    (hKc : IsPreconnected K) (hne : K.Nonempty) {v : Q → ℝ} (hv : IsPiecewise N v)
    (hv0 : ∀ x, -(1 / 2) < v x) (hv1 : ∀ x, v x < 3 / 2) :
    ∃ K' ⊆ K, IsPolyhedral (n + 1) K' ∧ IsPreconnected K' ∧ K'.Nonempty ∧ CutsIn n K K' ∧
      ∀ x ∈ K', zig (x n) = v x := by
  have hz : IsPiecewise (n + 1) fun x ↦ zig (x n) :=
    ((isPiecewise_coord (Nat.lt_succ_self n) _ _).min
      (isPiecewise_coord (Nat.lt_succ_self n) _ _)).max
        (isPiecewise_coord (Nat.lt_succ_self n) _ _)
  have hL := (hK.mono (hn.trans (Nat.le_succ n))).eq_set hz (hv.mono (hn.trans (Nat.le_succ n)))
  have hc := continuous_lift n K
  have hSc : IsClosed {x : Q | x ∈ K ∧ x n = 0} :=
    hK.isClosed.inter (isClosed_eq (continuous_apply n) continuous_const)
  have : CompactSpace (Side n K) := isCompact_iff_compactSpace.1 hSc.isCompact
  have : ConnectedSpace (Side n K) := by
    obtain ⟨x, hx⟩ := hne
    have : ConnectedSpace K := isConnected_iff_connectedSpace.1 ⟨⟨x, hx⟩, hKc⟩
    have h1 : Continuous fun x : K ↦ (split hn hK.free x).1 :=
      continuous_fst.comp (continuous_split hn hK.free)
    refine Function.Surjective.connectedSpace (fun y ↦ ⟨⟨y.val, y.property.1⟩, ?_⟩) h1
    refine Subtype.ext ?_
    change update y.val n 0 = y.val
    exact update_eq_self_iff.2 y.property.2.symm
  have hcut : CutsIn n K (K ∩ {x | zig (x n) = v x}) := fun O hO hLO ↦ by
    have h1 : Continuous fun p ↦ zig (lift n K p n) := hz.continuous.comp hc
    have h2 := hv.continuous.comp hc
    refine ⟨{p | zig (lift n K p n) < v (lift n K p)}, {p | v (lift n K p) < zig (lift n K p n)},
      isOpen_lt h1 h2, isOpen_lt h2 h1, disjoint_left.2 fun p h3 h4 ↦
        lt_asymm (show zig (lift n K p n) < v (lift n K p) from h3) h4,
      eq_univ_of_forall fun p ↦ ?_, fun y ↦ ?_, fun y ↦ ?_⟩
    · rcases lt_trichotomy (zig (lift n K p n)) (v (lift n K p)) with h | h | h
      exacts [Or.inl (Or.inl h), Or.inr (hLO ⟨lift_mem hn hK.free p, h⟩), Or.inl (Or.inr h)]
    · change zig (lift n K (y, 0) n) < _
      rw [lift_self]
      refine (le_of_eq ?_).trans_lt (hv0 _)
      norm_num [zig]
    · change _ < zig (lift n K (y, 1) n)
      rw [lift_self]
      refine (hv1 _).trans_le (le_of_eq ?_)
      norm_num [zig]
  obtain ⟨K', hK'L, hK', hcut', hKc'⟩ := hL.exists_preconnected hcut fun A B hA hB hAB _ h ↦
    Cuts.of_union (hA.preimage hc) (hB.preimage hc) (hAB.preimage _) h
  refine ⟨K', hK'L.trans inter_subset_left, hK', hKc', ?_, hcut', fun x hx ↦ (hK'L hx).2⟩
  by_contra hemp
  rw [not_nonempty_iff_eq_empty] at hemp
  subst hemp
  obtain ⟨A, B, hA, hB, hAB, hcov, h0, h1⟩ := hcut' ∅ isOpen_empty (by simp)
  obtain ⟨y⟩ : Nonempty (Side n K) := inferInstance
  obtain ⟨p, -, hp⟩ := (isPreconnected_univ (α := Side n K × unitInterval)) A B hA hB
    (fun p _ ↦ (hcov.ge (mem_univ p)).resolve_right (notMem_empty p)) ⟨(y, 0), mem_univ _, h0 y⟩
    ⟨(y, 1), mem_univ _, h1 y⟩
  exact disjoint_left.1 hAB hp.1 hp.2

end TopologyByExample.OpenProblems.Resolved.ConvexPieces
