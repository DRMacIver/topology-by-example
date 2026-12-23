/-
Copyright (c) 2026 Yoshito Ishiki. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Yoshito Ishiki
-/
module

public import Mathlib.Tactic.Choose
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity
public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.ContinuousMap.Bounded.Basic
public import Mathlib.Topology.MetricSpace.Cauchy
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Order.MonotoneConvergence
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions.Networks
public import TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions.Parameters

/-!
# Obstructions to embeddings in countable products of layered spaces

An inducing map into a product of spaces covered by countably many closed metrizable
layers forces the tests to cover the domain. Compact tests and finite tests give
different obstructions.

This file was written by Codex (OpenAI’s GPT-6) working under the direction of Yoshito Ishiki.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions

namespace M1M3.MetricGuardFusion

open Set Filter Topology Metric

variable {X : Type*} [MetricSpace X]

/-- A decreasing sequence of preorders with closed upper sections. -/
structure Guards (X : Type*) [TopologicalSpace X] where
  /-- The preorder at a given stage. -/
  rel : ℕ → X → X → Prop
  refl : ∀ n x, rel n x x
  trans : ∀ n {x y z}, rel n x y → rel n y z → rel n x z
  shrink : ∀ {i j}, i ≤ j → ∀ {x y}, rel j x y → rel i x y
  closed : ∀ n x, IsClosed {y | rel n x y}

theorem open_radius {U : Set X} (op : IsOpen U) :
    ∃ a : X → ℝ, Continuous a ∧ (∀ x ∈ U, 0 < a x) ∧
      ∀ x ∈ U, ∀ y, dist x y < a x → y ∈ U := by
  by_cases ne : Uᶜ.Nonempty
  · refine ⟨fun x => infDist x Uᶜ, continuous_infDist_pt _, ?_, ?_⟩
    · intro x hx
      exact (op.isClosed_compl.notMem_iff_infDist_pos ne).mp (by simpa using hx)
    · intro x _ y h
      by_contra bad
      exact (not_lt_of_ge (infDist_le_dist_of_mem (show y ∈ Uᶜ from bad))) h
  · have all : U = univ := by simpa using Set.not_nonempty_iff_eq_empty.mp ne
    subst U
    exact ⟨fun _ => 1, continuous_const, fun _ _ => zero_lt_one, fun _ _ _ _ => trivial⟩

theorem growth_limit [CompleteSpace X] (x : ℕ → X) (v : X → ℝ)
    (upper : ∀ n, v (x n) ≤ 1)
    (step : ∀ n, dist (x n) (x (n + 1)) ≤ v (x (n + 1)) - v (x n)) :
    ∃ p, Tendsto x atTop (𝓝 p) := by
  have mono : Monotone (fun n => v (x n)) := monotone_nat_of_le_succ fun n => by
    linarith [step n, show 0 ≤ dist (x n) (x (n + 1)) from dist_nonneg]
  have bound : BddAbove (range (fun n => v (x n))) := ⟨1, by simpa [upperBounds] using upper⟩
  have realC := (tendsto_atTop_ciSup mono bound).cauchySeq
  have long (n m : ℕ) (hn : n ≤ m) : dist (x n) (x m) ≤ v (x m) - v (x n) := by
    induction m, hn using Nat.le_induction with
    | base => simp
    | succ k _ ih => linarith [dist_triangle (x n) (x k) (x (k+1)), step k]
  apply cauchySeq_tendsto_of_complete
  rw [Metric.cauchySeq_iff'] at realC ⊢
  intro ε he
  obtain ⟨N, hN⟩ := realC ε he
  refine ⟨N, fun n hn => ?_⟩
  have h := hN n hn
  rw [Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr (mono hn))] at h
  rw [dist_comm]
  exact lt_of_le_of_lt (long N n hn) h

theorem reach_top [CompleteSpace X] (G : Guards X) (v : X → ℝ) (cv : Continuous v)
    (upper : ∀ x, v x ≤ 1) (U : Set X) (op : IsOpen U) (inh : U.Nonempty)
    (O : ℕ → Set X) (inter : U = ⋂ n, O n)
    (localGuard : ∀ n x, x ∈ U → ∃ j, ∀ y, G.rel j x y → y ∈ O n)
    (raise : ∀ x j h, 0 ≤ h → h ≤ 1 - v x →
      ∃ y, G.rel j x y ∧ dist x y ≤ h ∧ v y = v x + h) :
    ∃ y ∈ U, v y = 1 := by
  classical
  obtain ⟨a, ca, pos, safe⟩ := open_radius op
  let inc (x : X) := min (1-v x) (a x/2)
  have nonneg (x : U) : 0 ≤ inc x := le_min (sub_nonneg.mpr (upper x))
    (by linarith [pos x x.property])
  choose idx hit using fun n (x : U) => localGuard n x x.property
  have next (n : ℕ) (s : U × ℕ) : ∃ y : U, G.rel (max s.2 (idx n s.1)) s.1 y ∧
      dist (s.1 : X) y ≤ inc s.1 ∧ v y = v s.1 + inc s.1 := by
    obtain ⟨y, hy, dy, vy⟩ := raise s.1 (max s.2 (idx n s.1))
      (inc s.1) (nonneg s.1) (min_le_left _ _)
    have small : inc s.1 < a s.1 := lt_of_le_of_lt (min_le_right _ _)
      (by linarith [pos s.1 s.1.property])
    exact ⟨⟨y, safe s.1 s.1.property y (lt_of_le_of_lt dy small)⟩, hy, dy, vy⟩
  choose move hm dm vm using next
  let s : ℕ → U × ℕ := Nat.rec (⟨inh.choose, inh.choose_spec⟩, 0)
    (fun n st => (move n st, max st.2 (idx n st.1)))
  let x (n : ℕ) : X := (s n).1
  let k (n : ℕ) : ℕ := (s n).2
  have km : Monotone k := monotone_nat_of_le_succ fun _ => le_max_left _ _
  have consec (n : ℕ) : G.rel (k (n + 1)) (x n) (x (n + 1)) := hm n (s n)
  have dv (n : ℕ) : v (x (n + 1)) = v (x n) + inc (x n) := vm n (s n)
  have ds (n : ℕ) : dist (x n) (x (n + 1)) ≤ inc (x n) := dm n (s n)
  obtain ⟨p, lim⟩ := growth_limit x v (fun n => upper (x n)) (fun n => by
    rw [dv]; simpa using ds n)
  have holds (n m : ℕ) (hmn : n + 1 ≤ m) : G.rel (k (n + 1)) (x n) (x m) := by
    induction m, hmn using Nat.le_induction with
    | base => exact consec n
    | succ j hj ih => exact G.trans _ ih (G.shrink (km (show n + 1 ≤ j+1 by omega)) (consec j))
  have pu : p ∈ U := by
    rw [inter, mem_iInter]
    intro n
    apply hit n (s n).1 p
    apply G.shrink (le_max_right (k n) (idx n (s n).1))
    exact (G.closed (k (n + 1)) (x n)).mem_of_tendsto lim
      (eventually_atTop.mpr ⟨n + 1, fun m h => holds n m h⟩)
  have ci : Continuous inc := (continuous_const.sub cv).min (ca.div_const 2)
  have lhs := (cv.tendsto p).comp (lim.comp (tendsto_add_atTop_nat 1))
  have rhs := ((cv.tendsto p).comp lim).add ((ci.tendsto p).comp lim)
  have eq : v p = v p + inc p := tendsto_nhds_unique lhs (rhs.congr fun n => (dv n).symm)
  have iz : inc p = 0 := by linarith
  refine ⟨p, pu, le_antisymm (upper p) (le_of_not_gt ?_)⟩
  intro lo
  have hp : 0 < inc p := lt_min (sub_pos.mpr lo) (by linarith [pos p pu])
  linarith

end M1M3.MetricGuardFusion

namespace M1M3.OmittedFunctionValue

open Set Topology BoundedContinuousFunction M1M3.MetricGuardFusion
open scoped unitInterval

variable {Y : Type*} [TopologicalSpace Y]

/-- Bounded continuous maps into the unit interval, with the uniform metric. -/
abbrev Maps (Y : Type*) [TopologicalSpace Y] := Y →ᵇ I

/-- Agreement on progressively larger test sets. -/
def guards (K : ℕ → Set Y) (mono : Monotone K) : Guards (Maps Y) where
  rel j f g := EqOn f g (K j)
  refl _ _ := fun _ _ => rfl
  trans := by intro n x y z h h'; exact h.trans h'
  shrink := by intro i j hij x y h; exact h.mono (mono hij)
  closed n f := by
    have eq : {g : Maps Y | EqOn f g (K n)} =
        ⋂ y : K n, {g : Maps Y | f y = g y} := by ext g; simp [EqOn]
    rw [eq]
    exact isClosed_iInter fun y => isClosed_eq continuous_const (continuous_eval_const y.val)

theorem raise_at [CompletelyRegularSpace Y] (p : Y) {K : Set Y}
    (hk : IsClosed K) (away : p ∉ K) (f : Maps Y) (h : ℝ) (lo : 0 ≤ h)
    (hi : h ≤ 1 - (f p : ℝ)) :
    ∃ g : Maps Y, EqOn f g K ∧ dist f g ≤ h ∧ (g p : ℝ) = (f p : ℝ) + h := by
  obtain ⟨b, cb, bp, bk⟩ := CompletelyRegularSpace.completely_regular p K hk away
  let w (y : Y) : ℝ := min 1 ((f y : ℝ) + h*(1-(b y : ℝ)))
  have lower (y : Y) : (f y : ℝ) ≤ w y := le_min (f y).property.2
    (le_add_of_nonneg_right (mul_nonneg lo (sub_nonneg.mpr (b y).property.2)))
  have cw : Continuous w := continuous_const.min ((continuous_subtypeVal.comp f.continuous).add
    (continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp cb))))
  let g₀ : C(Y, I) := ⟨fun y => ⟨w y, ((f y).property.1.trans (lower y)), min_le_left _ _⟩,
    cw.subtype_mk _⟩
  have wz (y : Y) : 0 ≤ w y := (f y).property.1.trans (lower y)
  have wo (y : Y) : w y ≤ 1 := min_le_left _ _
  let g : Maps Y := mkOfBound g₀ 1 (fun x y => by
    change |w x - w y| ≤ 1
    exact abs_le.mpr ⟨by linarith [wz x, wo y], by linarith [wz y, wo x]⟩)
  refine ⟨g, ?_, (BoundedContinuousFunction.dist_le lo).mpr (fun y => ?_), ?_⟩
  · intro y hy
    apply Subtype.ext
    change (f y : ℝ) = min 1 ((f y : ℝ) + h*(1-(b y : ℝ)))
    have by1 : b y = 1 := bk hy
    simp [by1, min_eq_right (f y).property.2]
  · change |(f y : ℝ) - w y| ≤ h
    rw [abs_of_nonpos (sub_nonpos.mpr (lower y))]
    have upper : w y ≤ (f y : ℝ) + h * (1 - (b y : ℝ)) := min_le_right _ _
    nlinarith [mul_nonneg lo (b y).property.1]
  · change min 1 ((f p : ℝ) + h*(1-(b p : ℝ))) = (f p : ℝ) + h
    simp [bp, min_eq_right (show (f p : ℝ)+h ≤ 1 by linarith)]

theorem reach_one [CompletelyRegularSpace Y] (p : Y) (K : ℕ → Set Y)
    (mono : Monotone K) (closed : ∀ j, IsClosed (K j)) (miss : ∀ j, p ∉ K j)
    (U : Set (Maps Y)) (op : IsOpen U) (inh : U.Nonempty) (O : ℕ → Set (Maps Y))
    (inter : U = ⋂ n, O n)
    (controls : ∀ n f, f ∈ U → ∃ j, ∀ g : Maps Y, EqOn f g (K j) → g ∈ O n) :
    ∃ g ∈ U, (g p : ℝ) = 1 :=
  reach_top (guards K mono) (fun f : Maps Y => (f p : ℝ))
    (continuous_subtypeVal.comp (continuous_eval_const p)) (fun f => (f p).property.2)
    U op inh O inter controls (fun x j h lo hi => raise_at p (closed j) (miss j) x h lo hi)

end M1M3.OmittedFunctionValue

namespace M1M3.LayeredCoordinateBases

open Set Topology TopologicalSpace
open M1M3.CountableTopologyNetworks

variable {X : Type*} [TopologicalSpace X]

theorem countable_layer_base (N : Network X) (Z : ℕ → Type*) [∀ i, TopologicalSpace (Z i)]
    (q : X → ∀ i, Z i) (ind : IsInducing q) (M : (i : ℕ) → ℕ → Set (Z i))
    (closed : ∀ i j, IsClosed (M i j)) (metric : ∀ i j, MetrizableSpace (M i j))
    (cover : ∀ i z, ∃ j, z ∈ M i j) :
    ∃ D : Set (Set X), D.Countable ∧ (∀ W ∈ D, IsOpen W) ∧
      ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
        ∃ O : ℕ → Set X, V = ⋂ j, O j ∧
          ∀ j y, y ∈ V → ∃ W ∈ D, y ∈ W ∧ W ⊆ O j := by
  classical
  let h (i : ℕ) (x : X) := q x i
  have ch (i : ℕ) : Continuous (h i) := (continuous_apply i).comp ind.continuous
  let F (i j : ℕ) := h i ⁻¹' M i j
  have tests (i j : ℕ) := @layer_tests _ _ _ _ N (h i) (ch i) (M i j) (metric i j)
  choose B countB openB useB using tests
  let D : Set (Set X) := insert univ ((⋃ i, ⋃ j, B i j) ∪ (⋃ i, range (fun j => (F i j)ᶜ)))
  have addB {i j : ℕ} {W : Set X} (hw : W ∈ B i j) : W ∈ D :=
    Or.inr (Or.inl (mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨j, hw⟩⟩))
  have addF (i j : ℕ) : (F i j)ᶜ ∈ D :=
    Or.inr (Or.inr (mem_iUnion.mpr ⟨i, mem_range_self j⟩))
  refine ⟨D, ((countable_iUnion fun i => countable_iUnion (countB i)).union
    (countable_iUnion fun _ => countable_range _)).insert _, ?_, ?_⟩
  · intro W hw
    rcases mem_insert_iff.mp hw with rfl | hw
    · exact isOpen_univ
    rcases hw with hw | hw
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hw
      obtain ⟨j, hj⟩ := mem_iUnion.mp hi
      exact openB i j _ hj
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hw
      obtain ⟨j, rfl⟩ := hi
      exact ((closed i j).preimage (ch i)).isOpen_compl
  · intro U ou x hx
    obtain ⟨W, ow, rfl⟩ := ind.isOpen_iff.mp ou
    obtain ⟨t, v, hv, sub⟩ := isOpen_pi_iff.mp ow (q x) hx
    let V := q ⁻¹' (t : Set ℕ).pi v
    have oV : IsOpen V :=
      (isOpen_set_pi t.finite_toSet (fun i hi => (hv i hi).1)).preimage ind.continuous
    have inV : x ∈ V := fun i hi => (hv i hi).2
    let P (i j : ℕ) : Set X := if i ∈ t then (F i j)ᶜ ∪ h i ⁻¹' v i else univ
    let O (n : ℕ) := P n.unpair.1 n.unpair.2
    refine ⟨V, oV, inV, preimage_mono sub, O, ?_, ?_⟩
    · ext y
      rw [mem_iInter]
      constructor
      · intro hy n
        change y ∈ P n.unpair.1 n.unpair.2
        by_cases hi : n.unpair.1 ∈ t
        · simp only [P, ite_eq_left hi]
          exact Or.inr (hy _ hi)
        · simp [P, hi]
      · intro hy i hi
        obtain ⟨j, yj⟩ := cover i (h i y)
        have eq : O (Nat.pair i j) = (F i j)ᶜ ∪ h i ⁻¹' v i := by
          change P (Nat.unpair (Nat.pair i j)).1 (Nat.unpair (Nat.pair i j)).2 = _
          rw [Nat.unpair_pair]
          exact ite_eq_left (show i ∈ t from hi)
        have g : y ∈ (F i j)ᶜ ∪ h i ⁻¹' v i := eq ▸ hy (Nat.pair i j)
        exact g.resolve_left (fun hn => hn yj)
    · intro n y hy
      let i := n.unpair.1
      let j := n.unpair.2
      change ∃ A ∈ D, y ∈ A ∧ A ⊆ P i j
      by_cases hi : i ∈ t
      · simp only [P, ite_eq_left hi]
        by_cases ym : h i y ∈ M i j
        · obtain ⟨A, ab, ya, inside⟩ := useB i j (v i) (hv i hi).1 y ym (hy i hi)
          refine ⟨A, addB ab, ya, fun z za => ?_⟩
          by_cases zm : h i z ∈ M i j
          · exact Or.inr (inside z za zm)
          · exact Or.inl zm
        · exact ⟨_, addF i j, ym, subset_union_left⟩
      · exact ⟨univ, mem_insert _ _, trivial, by simp [P, hi]⟩

end M1M3.LayeredCoordinateBases

namespace M1M3.NagamiCompactTestObstruction

open Set Filter Topology TopologicalSpace BoundedContinuousFunction
open scoped unitInterval
open M1M3.CountableTopologyNetworks M1M3.CompactTestNetworks
open M1M3.OmittedFunctionValue M1M3.LayeredCoordinateBases

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

theorem necessary_coverage [CompletelyRegularSpace Y] (N : Network X) (read : X → Y → ℝ)
    (ev : ∀ p, Continuous fun x => read x p) (lift : Maps Y → X) (clift : Continuous lift)
    (back : ∀ f y, read (lift f) y = (f y : ℝ)) (B : Set (Set Y))
    (empty : ∅ ∈ B) (join : ∀ K ∈ B, ∀ L ∈ B, K ∪ L ∈ B)
    (closedB : ∀ K ∈ B, IsClosed K) (base : HasTestBasis read B)
    (Z : ℕ → Type*) [∀ i, TopologicalSpace (Z i)] (q : X → ∀ i, Z i) (ind : IsInducing q)
    (M : (i : ℕ) → ℕ → Set (Z i)) (closed : ∀ i j, IsClosed (M i j))
    (metric : ∀ i j, MetrizableSpace (M i j)) (cover : ∀ i z, ∃ j, z ∈ M i j) :
    ∃ K : ℕ → Set Y, (∀ n, K n ∈ B) ∧ ∀ p, ∃ n, p ∈ K n := by
  classical
  obtain ⟨D, cd, od, localBase⟩ := countable_layer_base N Z q ind M closed metric cover
  obtain ⟨K, mono, inB, test⟩ := countable_support N read B empty join base D cd od
  refine ⟨K, inB, fun p => ?_⟩
  by_contra! miss
  let A := {x : X | read x p < (1/2 : ℝ)}
  have oa : IsOpen A := isOpen_lt (ev p) continuous_const
  let z : Maps Y := BoundedContinuousFunction.const Y (0 : I)
  have za : lift z ∈ A := by change read (lift z) p < 1/2; rw [back]; norm_num [z]
  obtain ⟨V, ov, zv, va, O, inter, guard⟩ := localBase A oa (lift z) za
  have pull : lift ⁻¹' V = ⋂ n, lift ⁻¹' O n := by rw [inter, preimage_iInter]
  obtain ⟨f, fv, one⟩ := reach_one p K mono (fun n => closedB _ (inB n)) miss
    (lift ⁻¹' V) (ov.preimage clift) ⟨z, zv⟩ (fun n => lift ⁻¹' O n) pull (by
      intro n f vf
      obtain ⟨W, wd, fw, wo⟩ := guard n (lift f) vf
      obtain ⟨j, good⟩ := test W wd (lift f) fw
      refine ⟨j, fun g eq => wo (good (lift g) ?_)⟩
      intro y hy
      rw [back, back, show f y = g y from eq hy])
  have lt : read (lift f) p < 1/2 := va fv
  rw [back, one] at lt
  norm_num at lt

/-- Regard an interval-valued map as a continuous real-valued function. -/
def forget (f : Maps Y) : C(Y, ℝ) :=
  ⟨fun y => (f y : ℝ), continuous_subtypeVal.comp f.continuous⟩

theorem continuous_forget : Continuous (forget : Maps Y → C(Y, ℝ)) :=
  ContinuousMap.continuous_of_continuous_uncurry _ (continuous_subtypeVal.comp continuous_eval)

theorem compact_open_domain [T2Space Y] [CompletelyRegularSpace Y] [SecondCountableTopology Y]
    (Z : ℕ → Type*) [∀ i, TopologicalSpace (Z i)] (q : C(Y, ℝ) → ∀ i, Z i) (ind : IsInducing q)
    (M : (i : ℕ) → ℕ → Set (Z i)) (closed : ∀ i j, IsClosed (M i j))
    (metric : ∀ i j, MetrizableSpace (M i j)) (cover : ∀ i z, ∃ j, z ∈ M i j) :
    SigmaCompactSpace Y := by
  obtain ⟨N⟩ := compact_open_network (Y := Y) (E := ℝ)
  obtain ⟨K, hk, all⟩ := necessary_coverage N (fun f : C(Y, ℝ) => (f : Y → ℝ))
    (fun p => continuous_eval_const p) forget continuous_forget (fun _ _ => rfl)
    {K | IsCompact K} isCompact_empty (fun _ ha _ hb => ha.union hb)
    (fun _ hc => hc.isClosed) actual_compact_tests Z q ind M closed metric cover
  exact ⟨K, hk, iUnion_eq_univ_iff.mpr all⟩

theorem baire_not_sigma_compact : ¬SigmaCompactSpace (ℕ → ℕ) := by
  intro sc
  obtain ⟨K, hk, uk⟩ := sc.isSigmaCompact_univ
  choose b hb using fun n => M1M3.OpenParameterTrace.all_compacts_bounded (hk n)
  let g (i : ℕ) := b i i + 1
  obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp uk g
  have no := hb n hn n
  exact Nat.not_succ_le_self _ no

theorem baire_function_not_layered (Z : ℕ → Type*) [∀ i, TopologicalSpace (Z i)]
    (q : C(ℕ → ℕ, ℝ) → ∀ i, Z i) (M : (i : ℕ) → ℕ → Set (Z i))
    (closed : ∀ i j, IsClosed (M i j)) (metric : ∀ i j, MetrizableSpace (M i j))
    (cover : ∀ i z, ∃ j, z ∈ M i j) : ¬IsInducing q :=
  fun ind => baire_not_sigma_compact (compact_open_domain Z q ind M closed metric cover)

end M1M3.NagamiCompactTestObstruction

namespace M1M3.NagamiPointwiseDomain

open Set Topology TopologicalSpace
open scoped unitInterval
open M1M3.CountableTopologyNetworks M1M3.CompactTestNetworks
open M1M3.OmittedFunctionValue M1M3.NagamiCompactTestObstruction

variable {Y : Type*} [TopologicalSpace Y]

/-- Continuous real functions with the topology inherited from the full product. -/
abbrev Pointwise (Y : Type*) [TopologicalSpace Y] := {f : Y → ℝ // Continuous f}

theorem pointwise_network (N : Network Y) : Nonempty (Network (Pointwise Y)) := by
  classical
  have : Countable N.sets := N.countable.to_subtype
  let J := N.sets × countableBasis ℝ
  let region (a : J) := {g : Pointwise Y | MapsTo g.val a.1.val a.2.val}
  let net (T : Finset J) := ⋂ a ∈ T, region a
  refine ⟨⟨range net, countable_range _, ?_⟩⟩
  intro U ou f fu
  obtain ⟨W, ow, rfl⟩ := isOpen_induced_iff.mp ou
  obtain ⟨t, v, hv, sub⟩ := isOpen_pi_iff.mp ow f.val fu
  have localTest (y : t) : ∃ a : J, y.val ∈ a.1.val ∧ f ∈ region a ∧ a.2.val ⊆ v y.val := by
    obtain ⟨V, vB, fv, small⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
      (hv y y.property).2 (hv y y.property).1
    obtain ⟨A, hA, ya, av⟩ :=
      N.refine ((isOpen_of_mem_countableBasis vB).preimage f.property) y.val fv
    exact ⟨(⟨A, hA⟩, ⟨V, vB⟩), ya, av, small⟩
  choose a ya fa small using localTest
  let T := Finset.univ.image a
  refine ⟨net T, mem_range_self T, mem_iInter₂.mpr (fun b hb => ?_), fun g hg => sub ?_⟩
  · obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hb
    exact fa y
  · intro y hy
    let i : t := ⟨y, hy⟩
    have mem : a i ∈ T := Finset.mem_image_of_mem a (Finset.mem_univ i)
    exact small i (mem_iInter₂.mp hg (a i) mem (ya i))

theorem pointwise_tests : HasTestBasis (fun f : Pointwise Y => f.val) {K | K.Finite} := by
  intro U ou f fu
  obtain ⟨W, ow, rfl⟩ := isOpen_induced_iff.mp ou
  obtain ⟨t, v, hv, sub⟩ := isOpen_pi_iff.mp ow f.val fu
  refine ⟨t, t.finite_toSet, Subtype.val ⁻¹' (t : Set Y).pi v,
    (isOpen_set_pi t.finite_toSet (fun i hi => (hv i hi).1)).preimage continuous_subtypeVal,
    fun i hi => (hv i hi).2, preimage_mono sub, ?_⟩
  intro a ha g eq y hy
  rw [← show a.val y = g.val y from eq hy]
  exact ha y hy

theorem pointwise_domain [T1Space Y] [CompletelyRegularSpace Y] (N : Network Y)
    (Z : ℕ → Type*) [∀ i, TopologicalSpace (Z i)] (q : Pointwise Y → ∀ i, Z i)
    (ind : IsInducing q) (M : (i : ℕ) → ℕ → Set (Z i))
    (closed : ∀ i j, IsClosed (M i j)) (metric : ∀ i j, MetrizableSpace (M i j))
    (cover : ∀ i z, ∃ j, z ∈ M i j) : Countable Y := by
  obtain ⟨net⟩ := pointwise_network N
  let lift (f : Maps Y) : Pointwise Y :=
    ⟨fun y => (f y : ℝ), continuous_subtypeVal.comp f.continuous⟩
  have cl : Continuous lift := (continuous_pi (fun y => continuous_subtypeVal.comp
    (continuous_eval_const y))).subtype_mk _
  obtain ⟨K, fin, all⟩ := necessary_coverage net (fun f : Pointwise Y => f.val)
    (fun p => (continuous_apply p).comp continuous_subtypeVal) lift cl (fun _ _ => rfl)
    {K | K.Finite} finite_empty (fun _ ha _ hb => ha.union hb)
    (fun _ hk => hk.isClosed) pointwise_tests Z q ind M closed metric cover
  have un : (⋃ n, K n) = univ := iUnion_eq_univ_iff.mpr all
  exact countable_univ_iff.mp (un ▸ countable_iUnion (fun n => (fin n).countable))

end M1M3.NagamiPointwiseDomain

end TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions
