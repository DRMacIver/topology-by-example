/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.Closeds
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.OpenProblems.Definitions

/-!
# `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CpIntervalSquare/PivotalCoordinates.lean
section _Consolidated_001

/-!
# Coordinates of minimal neighborhoods for a pointwise function space

A finite collection of input constraints controls one output reading near a given center.
Removing a necessary constraint produces a violating input. Interpolating that input and
the center on finitely many points gives two test functions. A countable dense collection
of functions suffices for all these tests, since the constraints are strict.

Two tests and rational margins determine a closed relation between output points and
input points. Each output point has at most one corresponding input point in a fixed
relation. Every coordinate of a minimum control set occurs in one of the relations.

This file was written by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function TopologyByExample.OpenProblems
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.CpIntervalSquare
noncomputable section
variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem continuous_eval (x : X) : Continuous (fun f : CpSpace X => f.val x) :=
  (continuous_apply x).comp continuous_subtypeVal

variable [SeparableSpace C(X, ℝ)]
/-- Two indices in a dense sequence and two rational thresholds for their readings. -/
abbrev Code := ℕ × ℕ × ℚ × ℚ
/-- A countable set of continuous input functions dense for finite tests. -/
def testFunction (i : ℕ) : CpSpace X :=
  ⟨denseSeq C(X, ℝ) i, (denseSeq C(X, ℝ) i).continuous⟩

/-- Interpolate the two input functions using a continuous parameter at each point. -/
def mix (u v : CpSpace X) (s : C(X, I)) : CpSpace X :=
  ⟨fun x => (1-(s x).val)*u.val x+(s x).val*v.val x,
    ((continuous_const.sub (continuous_subtypeVal.comp s.continuous)).mul u.prop).add
      ((continuous_subtypeVal.comp s.continuous).mul v.prop)⟩

/-- Every continuous interpolation near the first endpoint at the named input gives a
small output reading, and one near the second gives a large output reading. -/
def pivot (H : CpSpace X → CpSpace Y) (c : Code) (z : Y × X) : Prop :=
  let u := testFunction (X := X) c.1
  let v := testFunction (X := X) c.2.1
  let δ : ℝ := c.2.2.1
  let b : ℝ := c.2.2.2
  0 < δ ∧ 1 < b ∧ ∀ s : C(X, I),
    (dist ((mix u v s).val z.2) (u.val z.2) < δ → |(H (mix u v s)).val z.1| ≤ 1) ∧
    (dist ((mix u v s).val z.2) (v.val z.2) < δ → b ≤ |(H (mix u v s)).val z.1|)

/-- A failure has a single fixed interpolating function and persists nearby. -/
theorem closed_pivot (H : CpSpace X → CpSpace Y) (c : Code) : IsClosed {p | pivot H c p} := by
  let u := testFunction (X := X) c.1
  let v := testFunction (X := X) c.2.1
  let δ : ℝ := c.2.2.1
  let b : ℝ := c.2.2.2
  have e : {p | pivot H c p} = {p : Y × X | 0 < δ ∧ 1 < b} ∩
      ⋂ s : C(X, I), ({z : Y × X | δ ≤ dist ((mix u v s).val z.2) (u.val z.2)} ∪
        {z | |(H (mix u v s)).val z.1| ≤ 1}) ∩
      ({z : Y × X | δ ≤ dist ((mix u v s).val z.2) (v.val z.2)} ∪
        {z | b ≤ |(H (mix u v s)).val z.1|}) := by
    ext p
    simp only [pivot, mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_union, ← not_lt,
      or_iff_not_imp_left, not_not, u, v, δ, b]
    tauto
  rw [e]
  refine isClosed_const.inter (isClosed_iInter fun s => ?_)
  exact ((isClosed_le continuous_const
    (((mix u v s).prop.comp continuous_snd).dist (u.prop.comp continuous_snd))).union
    (isClosed_le ((H (mix u v s)).prop.comp continuous_fst).abs continuous_const)).inter
    ((isClosed_le continuous_const
      (((mix u v s).prop.comp continuous_snd).dist (v.prop.comp continuous_snd))).union
      (isClosed_le continuous_const ((H (mix u v s)).prop.comp continuous_fst).abs))

/-- Interpolation with opposite endpoints at two distinct inputs excludes a second input. -/
theorem unique [T35Space X] (H : CpSpace X → CpSpace Y) (c : Code) {y : Y} {x x' : X}
    (hx : pivot H c (y, x)) (hx' : pivot H c (y, x')) : x = x' := by
  by_contra hn
  obtain ⟨t, ht, t0, t1⟩ := CompletelyRegularSpace.completely_regular_isOpen x ({x'} : Set X)ᶜ
    isClosed_singleton.isOpen_compl (by simpa using hn)
  let s : C(X, I) := ⟨t, ht⟩
  have ht₁ : t x' = 1 := t1 (by simp)
  have l := (hx.2.2 s).1 (by simpa [mix, s, t0] using hx.1)
  have r := (hx'.2.2 s).2 (by simpa [mix, s, ht₁] using hx'.1)
  exact (not_le_of_gt hx.2.1) (r.trans l)

omit [SeparableSpace C(X, ℝ)] in
/-- A pointwise neighborhood contains a finite product of open real intervals. -/
private theorem tube {f : CpSpace X} {U : Set (CpSpace X)} (hu : U ∈ 𝓝 f) :
    ∃ A : Finset X, ∃ d : ℝ, 0 < d ∧ ∀ g : CpSpace X,
      (∀ x ∈ A, dist (g.val x) (f.val x) < d) → g ∈ U := by
  have nh : 𝓝 f = Filter.comap (fun g : CpSpace X => g.val) (𝓝 f.val) :=
    nhds_subtype {g : X → ℝ | Continuous g} f
  rw [nh] at hu
  obtain ⟨V, hV, hVU⟩ := Filter.mem_comap.mp hu
  rw [nhds_pi, Filter.mem_pi'] at hV
  obtain ⟨A, t, ht, htV⟩ := hV
  classical
  choose r hr hr' using fun x => Metric.mem_nhds_iff.mp (ht x)
  let D := insert (1:ℝ) (A.image r)
  have ne : D.Nonempty := Finset.insert_nonempty ..
  let d := D.min' ne
  have pos : 0 < d := by
    rcases Finset.mem_insert.mp (D.min'_mem ne) with h|h
    · change 0 < D.min' ne; rw [h]; norm_num
    · obtain ⟨x, _, he⟩ := Finset.mem_image.mp h; change 0 < D.min' ne; rw [← he]; exact hr x
  refine ⟨A, d, pos, fun g hg => hVU (htV (fun x hx => ?_))⟩
  apply hr' x
  exact (hg x hx).trans_le (D.min'_le _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hx)))

/-- A finite open cylinder sends the selected output reading to the closed unit interval. -/
def controls (H : CpSpace X → CpSpace Y) (z : CpSpace X) (y : Y) (r : ℝ) (S : Finset X) : Prop :=
  ∀ f : CpSpace X, (∀ x ∈ S, dist (f.val x) (z.val x) < r) → |(H f).val y| ≤ 1

omit [SeparableSpace C(X, ℝ)] in
private theorem ball_mix {u v : CpSpace X} (s : C(X, I)) (x : X) {c d : ℝ}
    (hu : dist (u.val x) c < d) (hv : dist (v.val x) c < d) :
    dist ((mix u v s).val x) c < d :=
  convex_ball c d hu hv (sub_nonneg.mpr (s x).prop.2) (s x).prop.1 (sub_add_cancel 1 _)

private theorem approximate (f : CpSpace X) (S T : Finset X) (z w : CpSpace X) (r d : ℝ)
    (hs : ∀ t ∈ S, dist (f.val t) (z.val t) < r) (ht : ∀ t ∈ T, dist (f.val t) (w.val t) < d) :
    ∃ n, (∀ t ∈ S, dist ((testFunction n).val t) (z.val t) < r) ∧
      (∀ t ∈ T, dist ((testFunction n).val t) (w.val t) < d) := by
  let B (S : Finset X) (z : CpSpace X) (r : ℝ) : Set C(X, ℝ) :=
    ⋂ t : S, {g | dist (g t.val) (z.val t.val) < r}
  have hb (S z r) : IsOpen (B S z r) := isOpen_iInter_of_finite fun t =>
    isOpen_lt ((continuous_eval_const t.val).dist continuous_const) continuous_const
  have he (S z r g) : g ∈ B S z r ↔ ∀ t ∈ S, dist (g t) (z.val t) < r := by
    simp only [mem_iInter, mem_ofPred_eq, Subtype.forall, B]
  let g : C(X, ℝ) := ⟨f.val, f.prop⟩
  obtain ⟨i, hi⟩ := (denseRange_denseSeq C(X, ℝ)).exists_mem_open ((hb S z r).inter (hb T w d))
    ⟨g, (he ..).mpr hs, (he ..).mpr ht⟩
  exact ⟨i, (he ..).mp hi.1, (he ..).mp hi.2⟩

/-- If removing one input constraint admits a violation, that input can be labelled. -/
private theorem label [DecidableEq X] [T35Space X] (H : CpSpace X → CpSpace Y) (hH : Continuous H)
    (z : CpSpace X) (y : Y) (r : ℝ)
    (hr : 0 < r) (S : Finset X) (good : controls H z y r S) (x : X) (hx : x ∈ S)
    (bad : ¬controls H z y r (S.erase x)) : ∃ c, pivot H c (y, x) := by
  classical
  unfold controls at bad
  push Not at bad
  obtain ⟨w, hw, hval⟩ := bad
  obtain ⟨b, hb, hb'⟩ := exists_rat_btwn hval
  have hc : Continuous (fun f : CpSpace X => |(H f).val y|) := ((continuous_eval y).comp hH).abs
  obtain ⟨T, d, hd, hT⟩ := tube (f := w)
    ((isOpen_lt (continuous_const (y := (b:ℝ))) hc).mem_nhds hb')
  let A := (S ∪ T).erase x
  have hno : x ∈ (A : Set X)ᶜ := by simp only [Finset.coe_erase, Finset.coe_union, mem_compl_iff,
      Set.mem_sdiff, mem_union, SetLike.mem_coe, mem_singleton_iff, not_true_eq_false, and_false,
      not_false_eq_true, A]
  obtain ⟨φ, hφ, hx₀, hφ₁⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen x _ A.finite_toSet.isClosed.isOpen_compl hno
  let l : CpSpace X := ⟨fun t => w.val t+(1-(φ t).val)*(z.val x-w.val x),
    w.prop.add ((continuous_const.sub (continuous_subtypeVal.comp hφ)).mul continuous_const)⟩
  have lx : l.val x = z.val x := by simp only [hx₀, Icc.coe_zero, sub_zero, one_mul,
      add_sub_cancel, l]
  have la (t) (ht : t ∈ A) : l.val t = w.val t := by
    have hv := hφ₁ (show t ∈ ((A : Set X)ᶜ)ᶜ by simpa using ht)
    simp only [hv, Pi.one_apply, Icc.coe_one, sub_self, zero_mul, add_zero, l]
  obtain ⟨i, hi, hT'⟩ := approximate l S (T.erase x) z w r d (by
    intro t ht
    by_cases he : t = x
    · subst t; simpa only [lx, dist_self] using hr
    · rw [la t (Finset.mem_erase.mpr ⟨he, Finset.mem_union_left T ht⟩)]
      exact hw t (Finset.mem_erase.mpr ⟨he, ht⟩)) (by
    intro t ht
    rw [la t (Finset.mem_erase.mpr ⟨(Finset.mem_erase.mp ht).1,
      Finset.mem_union_right S (Finset.mem_erase.mp ht).2⟩)]
    simpa using hd)
  obtain ⟨j, hj, hTw⟩ := approximate w (S.erase x) (insert x T) z w r d hw (by
    simpa using fun t (_ : t ∈ insert x T) => hd)
  have hu := hi x hx
  have hv := hTw x (Finset.mem_insert_self ..)
  obtain ⟨δ, hδ, hδ'⟩ := exists_rat_btwn (lt_min (sub_pos.mpr hu) (sub_pos.mpr hv))
  refine ⟨(i, j, δ, b), hδ, hb, fun s => ⟨?_, ?_⟩⟩
  · intro hm; apply good; intro t ht
    by_cases he : t = x
    · subst t
      exact (dist_triangle _ ((testFunction i).val x) _).trans_lt
        (by linarith [(lt_min_iff.mp hδ').1])
    · exact ball_mix s t (hi t ht) (hj t (Finset.mem_erase.mpr ⟨he, ht⟩))
  · intro hm
    apply le_of_lt
    apply hT
    intro t ht
    by_cases he : t = x
    · subst t
      exact (dist_triangle _ ((testFunction j).val x) _).trans_lt
        (by linarith [(lt_min_iff.mp hδ').2])
    · exact ball_mix s t (hT' t (Finset.mem_erase.mpr ⟨he, ht⟩))
        (hTw t (Finset.mem_insert_of_mem ht))

/-- Each coordinate of a minimum finite control set has a label drawn from a fixed
countable family of closed single-valued relations. -/
theorem forward [T35Space X] (H : CpSpace X → CpSpace Y) (hH : Continuous H) (z : CpSpace X)
    (hz : ∀ y, (H z).val y = 0) (y : Y) :
    ∃ k : ℕ, ∃ S : Finset X, controls H z y (1/((k:ℝ)+1)) S ∧ ∀ x ∈ S, ∃ c, pivot H c (y, x) := by
  classical
  have hc : Continuous (fun f : CpSpace X => |(H f).val y|) := ((continuous_eval y).comp hH).abs
  obtain ⟨T, d, hd, hT⟩ := tube (f := z) ((isOpen_lt hc (continuous_const (y := (1:ℝ)))).mem_nhds
    (show |(H z).val y| < 1 by simp [hz]))
  obtain ⟨k, hk⟩ := exists_nat_gt (1/d)
  let r := 1/((k:ℝ)+1)
  have hr : 0 < r := by dsimp [r]; positivity
  have hrd : r < d := by
    apply (div_lt_iff₀ (by positivity)).mpr
    nlinarith [(div_lt_iff₀ hd).mp hk]
  have ex : ∃ n, ∃ S : Finset X, S.card = n ∧ controls H z y r S :=
    ⟨T.card, T, rfl, fun f h => (hT f fun t ht => (h t ht).trans hrd).le⟩
  obtain ⟨S, hSc, good⟩ := Nat.find_spec ex
  refine ⟨k, S, good, fun x hx => label H hH z y r hr S good x hx ?_⟩
  intro hbad
  apply Nat.find_min ex (show (S.erase x).card < Nat.find ex from
    hSc ▸ Finset.card_erase_lt_of_mem hx)
  exact ⟨S.erase x, rfl, hbad⟩

end
end TopologyByExample.OpenProblems.Solutions.CpIntervalSquare

end

end _Consolidated_001

-- Source: CpReflection.lean
section _Consolidated_002

/-!
# Lindelöf function spaces from countable approximations of finite tuples

Refine an open cover of the function space to cylinders defined by finitely many
point evaluations. For each arity use a countable basis of the corresponding real
power to organize the cylinders. A common continuous self-map approximating the
defining tuples by countable subfamilies then gives a countable subcover.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Function Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.CpReflection

private abbrev R (n : ℕ) := Fin (n + 1) → ℝ

private theorem exists_basis (n : ℕ) :
    ∃ B : ℕ → Set (R n), (∀ j, IsOpen (B j)) ∧ IsTopologicalBasis (range B) := by
  have h := isBasis_countableBasis (R n)
  obtain ⟨U, hU, -, -⟩ := h.exists_subset_of_mem_open (mem_univ (0 : R n)) isOpen_univ
  obtain ⟨B, he⟩ := (countable_countableBasis (R n)).exists_eq_range ⟨U, hU⟩
  exact ⟨B, fun j => h.isOpen (he ▸ mem_range_self j), he ▸ h⟩

private theorem cp_cylinder {X : Type*} [TopologicalSpace X] [Nonempty X]
    (B : (n j : ℕ) → Set (R n)) (hb : ∀ n, IsTopologicalBasis (range (B n)))
    {U : Set (CpSpace X)} (hU : IsOpen U) {f : CpSpace X} (hf : f ∈ U) :
    ∃ (n j : ℕ) (p : Fin (n + 1) → X), f.val ∘ p ∈ B n j ∧
      ∀ g : CpSpace X, g.val ∘ p ∈ B n j → g ∈ U := by
  classical
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨s, W, hW, hs⟩ := isOpen_pi_iff.mp hV f.val hf
  let n := Fintype.card s
  let e := Fintype.equivFin s
  let p : Fin (n + 1) → X := Fin.cons (Classical.arbitrary X) (fun i => (e.symm i).val)
  let O : Set (R n) := ⋂ i : Fin n, (fun z : R n => z i.succ) ⁻¹' W (e.symm i).val
  have hO : IsOpen O := isOpen_iInter_of_finite fun i => ((hW _ (e.symm i).property).1).preimage
    (continuous_apply i.succ)
  have hp : f.val ∘ p ∈ O := mem_iInter.mpr fun i => by
    simpa only [comp_def, mem_preimage, Fin.cons_succ, p] using (hW _ (e.symm i).property).2
  obtain ⟨b, ⟨j, rfl⟩, hj, hbo⟩ := (hb n).exists_subset_of_mem_open hp hO
  refine ⟨n, j, p, hj, fun g hg => hs ?_⟩
  intro x hx
  have h := mem_iInter.mp (hbo hg) (e ⟨x, hx⟩)
  simpa [p, comp_def] using h

/-- If a continuous map can send each member of countably many families of finite tuples
into the closure of a countable subfamily, then the pointwise function space is Lindelöf. -/
theorem lindelof {X : Type*} [TopologicalSpace X] [Nonempty X]
    (H : ∀ F : (n j : ℕ) → Set (Fin (n + 1) → X),
      ∃ r : X → X, Continuous r ∧
        ∃ E : (n j : ℕ) → Set (Fin (n + 1) → X), ∀ n j,
          (E n j).Countable ∧ E n j ⊆ F n j ∧ ∀ p ∈ F n j, r ∘ p ∈ closure (E n j)) :
    LindelofSpace (CpSpace X) := by
  classical
  choose B hBo hB using exists_basis
  refine ⟨isLindelof_iff_countable_subcover.mpr ?_⟩
  intro ι U hU hcov
  let F (n j : ℕ) : Set (Fin (n + 1) → X) :=
    {p | ∃ i, ∀ f : CpSpace X, f.val ∘ p ∈ B n j → f ∈ U i}
  obtain ⟨r, hr, E, hE⟩ := H F
  choose i hi using fun n j (p : E n j) => (hE n j).2.1 p.property
  let A : Set ι := ⋃ n, ⋃ j, range (i n j)
  have hA : A.Countable := by
    apply countable_iUnion
    intro n
    apply countable_iUnion
    intro j
    have : Countable (E n j) := (hE n j).1.to_subtype
    exact countable_range _
  refine ⟨A, hA, ?_⟩
  intro f _
  let g : CpSpace X := ⟨f.val ∘ r, f.property.comp hr⟩
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hcov (mem_univ g))
  obtain ⟨n, j, p, hp, hpc⟩ := cp_cylinder B hB (hU a) ha
  have hpr := (hE n j).2.2 p ⟨a, hpc⟩
  let W := (fun q : Fin (n + 1) → X => f.val ∘ q) ⁻¹' B n j
  have hWo : IsOpen W := (hBo n j).preimage (continuous_pi fun k =>
    f.property.comp (continuous_apply k))
  obtain ⟨q, hq, hqE⟩ := mem_closure_iff.mp hpr W hWo hp
  let z : E n j := ⟨q, hqE⟩
  exact mem_iUnion₂.mpr ⟨i n j z, mem_iUnion.mpr ⟨n, mem_iUnion.mpr
    ⟨j, mem_range_self z⟩⟩, hi n j z f hq⟩

end TopologyByExample.OpenProblems.Solutions.CpReflection

end

end _Consolidated_002

-- Source: DimensionSum/CountableSum.lean
section _Consolidated_003

/-!
# The countable closed sum theorem for covering dimension

Given a finite open cover, successively shrink it while bounding its multiplicity on each
closed member of the countable cover. Intersect the nested closures at each index. This gives
a closed cover of the desired multiplicity, which normality expands to an open refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.OpenProblems.Solutions.DimensionSum

variable {X : Type} [TopologicalSpace X] [NormalSpace X]

private theorem shrinkAlong {k n : ℕ} (U : Fin k → Set X)
    (uo : ∀ i, IsOpen (U i)) (uc : ⋃ i, U i = univ)
    (K : Set X) (hK : IsClosed K) (dim : CoveringDimLe n K) :
    ∃ V : Fin k → Set X, (∀ i, IsOpen (V i)) ∧ (⋃ i, V i = univ) ∧
      (∀ i, closure (V i) ⊆ U i) ∧
      ∀ x ∈ K, {i | x ∈ closure (V i)}.ncard ≤ n + 1 := by
  classical
  obtain ⟨m, P, hp, pc, po⟩ := dim k (fun i ↦ Subtype.val ⁻¹' U i)
    (fun i ↦ (uo i).preimage continuous_subtypeVal)
    (by rw [← preimage_iUnion, uc, preimage_univ])
  choose a ha using fun j ↦ (hp j).2
  choose W wo hw using fun j ↦ isOpen_induced_iff.mp (hp j).1
  let B (i : Fin k) := U i ∩ (Kᶜ ∪ ⋃ (j : Fin m) (_ : a j = i), W j)
  have bo (i : Fin k) : IsOpen (B i) :=
    (uo i).inter (hK.isOpen_compl.union (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ wo j))
  have bc : ⋃ i, B i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ K
    · obtain ⟨j, hj⟩ := mem_iUnion.mp (pc ▸ mem_univ (⟨x, hx⟩ : K))
      refine mem_iUnion.mpr ⟨a j, ha j hj, Or.inr (mem_iUnion₂.mpr ⟨j, rfl, ?_⟩)⟩
      exact (hw j ▸ hj : (⟨x, hx⟩ : K) ∈ Subtype.val ⁻¹' W j)
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (uc ▸ mem_univ x)
      exact mem_iUnion.mpr ⟨i, hi, Or.inl hx⟩
  obtain ⟨V, vc, vo, hV⟩ := exists_iUnion_eq_closure_subset bo (fun _ ↦ toFinite _) bc
  refine ⟨V, vo, vc, fun i ↦ (hV i).trans inter_subset_left, fun x hx ↦ ?_⟩
  refine (ncard_le_ncard (t := a '' {j | (⟨x, hx⟩ : K) ∈ P j}) ?_).trans
    ((ncard_image_le (f := a) (s := {j | (⟨x, hx⟩ : K) ∈ P j}) (toFinite _)).trans (po _))
  intro i hi
  obtain ho | h := (hV i hi).2
  · exact (ho hx).elim
  obtain ⟨j, hji, hj⟩ := mem_iUnion₂.mp h
  refine ⟨j, ?_, hji⟩
  change (⟨x, hx⟩ : K) ∈ P j
  rw [← hw j]
  exact hj

private theorem expand {k n : ℕ} (C U : Fin k → Set X)
    (cl : ∀ i, IsClosed (C i)) (sub : ∀ i, C i ⊆ U i) (uo : ∀ i, IsOpen (U i))
    (bound : ∀ x : X, {i | x ∈ C i}.ncard ≤ n + 1) :
    ∃ V : Fin k → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, C i ⊆ V i) ∧
      (∀ i, V i ⊆ U i) ∧ ∀ x : X, {i | x ∈ V i}.ncard ≤ n + 1 := by
  classical
  let Bad := {s : Finset (Fin k) // n + 1 < s.card}
  have covers (s : Bad) : ⋃ (i : s.val), (C i.val)ᶜ = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_contra hx
    have incl : (s.val : Set (Fin k)) ⊆ {i | x ∈ C i} := by
      intro i hi
      by_contra hn
      exact hx (mem_iUnion.mpr ⟨⟨i, hi⟩, hn⟩)
    have := (ncard_le_ncard incl).trans (bound x)
    exact s.prop.not_ge (by simpa using this)
  choose W wc wo ws using fun s : Bad ↦ exists_iUnion_eq_closure_subset
    (fun i : s.val ↦ (cl i.val).isOpen_compl) (fun _ ↦ toFinite _) (covers s)
  let V (i : Fin k) := U i ∩ ⋂ (s : Bad) (h : i ∈ s.val), (closure (W s ⟨i, h⟩))ᶜ
  refine ⟨V, fun i ↦ (uo i).inter (isOpen_iInter_of_finite fun s ↦
    isOpen_iInter_of_finite fun _ ↦ isClosed_closure.isOpen_compl), ?_,
    fun _ ↦ inter_subset_left, ?_⟩
  · exact fun i x hx ↦ ⟨sub i hx, mem_iInter₂.mpr fun s h hw ↦ ws s ⟨i, h⟩ hw hx⟩
  intro x
  by_contra! h
  let F : Set (Fin k) := {i | x ∈ V i}
  let s : Bad := ⟨F.toFinset, by simpa only [← ncard_eq_toFinset_card'] using h⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (wc s ▸ mem_univ x)
  have hF : x ∈ V i.val := F.mem_toFinset.mp i.prop
  exact mem_iInter₂.mp hF.2 s i.prop (subset_closure hi)

/-- A normal space covered by countably many closed sets of covering dimension at most
`n` has covering dimension at most `n`. -/
theorem coveringDimLe_of_closed_cover {n : ℕ} (K : ℕ → Set X)
    (closedK : ∀ i, IsClosed (K i)) (allK : ⋃ i, K i = univ)
    (dimK : ∀ i, CoveringDimLe n (K i)) : CoveringDimLe n X := by
  classical
  intro k U uo uc
  let Cover := {V : Fin k → Set X // (∀ i, IsOpen (V i)) ∧ ⋃ i, V i = univ}
  have step (j : ℕ) (V : Cover) : ∃ W : Cover, (∀ i, closure (W.val i) ⊆ V.val i) ∧
      ∀ x ∈ K j, {i | x ∈ closure (W.val i)}.ncard ≤ n + 1 := by
    obtain ⟨W, wo, wc, inc, ord⟩ := shrinkAlong V.val V.prop.1 V.prop.2 (K j) (closedK j) (dimK j)
    exact ⟨⟨W, wo, wc⟩, inc, ord⟩
  let seq : ℕ → Cover := Nat.rec ⟨U, uo, uc⟩ (fun j V ↦ (step j V).choose)
  have decr (j i) : closure ((seq (j + 1)).val i) ⊆ (seq j).val i :=
    (step j (seq j)).choose_spec.1 i
  have ord (j x) (hx : x ∈ K j) : {i | x ∈ closure ((seq (j + 1)).val i)}.ncard ≤ n + 1 :=
    (step j (seq j)).choose_spec.2 x hx
  let C (i : Fin k) := ⋂ j : ℕ, closure ((seq (j + 1)).val i)
  have incl (i) : C i ⊆ U i := (iInter_subset _ 0).trans (decr 0 i)
  have cc : ⋃ i, C i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_contra miss
    have fail (i : Fin k) : ∃ j : ℕ, x ∉ closure ((seq (j + 1)).val i) := by
      by_contra! h
      exact miss (mem_iUnion.mpr ⟨i, mem_iInter.mpr h⟩)
    choose j hj using fail
    let N := Finset.univ.sup j
    obtain ⟨i, hi⟩ := mem_iUnion.mp ((seq (N + 1)).prop.2 ▸ mem_univ x)
    have mono : Antitone (fun l ↦ (seq l).val i) :=
      antitone_nat_of_succ_le fun l ↦ subset_closure.trans (decr l i)
    exact hj i (subset_closure (mono (Nat.succ_le_succ (Finset.le_sup (Finset.mem_univ i))) hi))
  have bound (x : X) : {i | x ∈ C i}.ncard ≤ n + 1 := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (allK ▸ mem_univ x)
    exact (ncard_le_ncard (s := {i | x ∈ C i})
      (t := {i | x ∈ closure ((seq (j + 1)).val i)})
      (fun i hi ↦ mem_iInter.mp hi j)).trans (ord j x hj)
  obtain ⟨V, vo, cv, vu, vb⟩ := expand C U (fun _ ↦ isClosed_iInter fun _ ↦ isClosed_closure)
    incl uo bound
  exact ⟨k, V, fun i ↦ ⟨vo i, i, vu i⟩, eq_univ_of_univ_subset (cc ▸ iUnion_mono cv), vb⟩

end TopologyByExample.OpenProblems.Solutions.DimensionSum

end

end _Consolidated_003

-- Source: SumPowerCdh/Basic.lean
section _Consolidated_004

/-!
# Countable powers of a sum that are not countably dense homogeneous

Let `L` and `M` be spaces and `P = (L ⊕ M)^ℕ`. Suppose that `L` is a nonempty `T₁` space with a
countable family of infinite sets such that every nonempty open set of `L` contains one of them,
that `P` is separable, and that every continuous map from the Cantor space `ℕ → Bool` to `L` has
countable range. Then `P` is not countably dense homogeneous
(`TopologyByExample.SumPowerCdh.not_isCountablyDenseHomogeneous`).

The proof builds two countable dense sets. The first, `E`, is a union of countably many images of
a countable dense subset of the Cantor space under continuous injections `c`, each of which fixes
an initial segment of coordinates and codes a Cantor point in the remaining coordinates; every
nonempty open set of `P` contains the whole range of one of these injections. The second, `D`,
meets the clopen set `W` of points whose first coordinate lies in `L` in a set on which the first
coordinate is injective. A homeomorphism `h` with `h '' E = D` pulls `W` back to a nonempty open
set, which contains the range of some `c`; the first coordinate of `h ∘ c` is then a continuous
map from the Cantor space to `L` with countable range, so by the Baire category theorem one of its
fibres has nonempty interior, and two distinct points of that interior from the dense subset are
sent to two distinct points of `D ∩ W` with the same first coordinate.

V. A. Chatyrko and A. Karassev, *Countable dense homogeneity and Hattori spaces*, Questions and
Answers in General Topology 39 (2021), 73–87, ask in Questions 4.17 and 4.22 (read) whether
`(S ⊕ ℙ)^τ` and `(A ⊕ C)^τ` are countably dense homogeneous for `ℵ₀ ≤ τ < 𝔠`; this lemma answers
both negatively at `τ = ℵ₀`, and says nothing about uncountable `τ`. No published source
recording this answer was found. The argument was proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and was checked by AI agents and by Lean; it has
not been checked by a human. It is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.SumPowerCdh

open Set Function Topology TopologicalSpace
open TopologyByExample.OpenProblems

/-- An open set of `ℕ → X` containing `z` contains, for some open `V ∋ z` and some bound `n`,
every point that agrees below `n` with a point of `V`. -/
theorem exists_cylinder {X : Type*} [TopologicalSpace X] {O : Set (ℕ → X)} (hO : IsOpen O)
    {z : ℕ → X} (hz : z ∈ O) :
    ∃ (n : ℕ) (V : Set (ℕ → X)), IsOpen V ∧ z ∈ V ∧
      ∀ w ∈ V, ∀ w' : ℕ → X, (∀ i < n, w' i = w i) → w' ∈ O := by
  obtain ⟨I, u, hu, hIO⟩ := isOpen_pi_iff.1 hO z hz
  refine ⟨I.sup id + 1, (I : Set ℕ).pi u, isOpen_set_pi I.finite_toSet fun i hi ↦ (hu i hi).1,
    fun i hi ↦ (hu i hi).2, fun w hw w' hw' ↦ hIO fun i hi ↦ ?_⟩
  rw [hw' i (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi))]
  exact hw i hi

/-- A sequence of infinite sets admits an injective choice of one point from each. -/
theorem exists_injective_mem {L : Type*} {B : ℕ → Set L} (hB : ∀ k, (B k).Infinite) :
    ∃ a : ℕ → L, Injective a ∧ ∀ k, a k ∈ B k := by
  classical
  choose pick hpick hnot using fun k (s : Finset L) ↦ (hB k).exists_notMem_finset s
  let F : ℕ → Finset L := fun m ↦ Nat.rec ∅ (fun k s ↦ insert (pick k s) s) m
  have key : ∀ i j, i < j → pick i (F i) ∈ F j := by
    intro i j hij
    induction j with
    | zero => omega
    | succ j ih =>
      change pick i (F i) ∈ insert (pick j (F j)) (F j)
      rcases Nat.lt_succ_iff_lt_or_eq.1 hij with h | rfl
      · exact Finset.mem_insert_of_mem (ih h)
      · exact Finset.mem_insert_self _ _
  refine ⟨fun k ↦ pick k (F k), fun i j hij ↦ ?_, fun k ↦ hpick _ _⟩
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · have := key i j h
    rw [show pick i (F i) = pick j (F j) from hij] at this
    exact hnot j (F j) this
  · have := key j i h
    rw [show pick j (F j) = pick i (F i) from hij.symm] at this
    exact hnot i (F i) this

/-- **The power `(L ⊕ M)^ℕ` is not countably dense homogeneous** when `L` is a nonempty `T₁`
space with a countable family of infinite sets of which every nonempty open set contains one,
the power is separable, and every continuous map from the Cantor space to `L` has countable
range. -/
theorem not_isCountablyDenseHomogeneous {L M : Type*} [TopologicalSpace L] [TopologicalSpace M]
    [T1Space L] [Nonempty L] [SeparableSpace (ℕ → L ⊕ M)]
    {κ : Type*} [Countable κ] (B : κ → Set L) (hBi : ∀ k, (B k).Infinite)
    (hB : ∀ U : Set L, IsOpen U → U.Nonempty → ∃ k, B k ⊆ U)
    (hcount : ∀ g : (ℕ → Bool) → L, Continuous g → (range g).Countable) :
    ¬ IsCountablyDenseHomogeneous (ℕ → L ⊕ M) := by
  classical
  rintro ⟨-, hcdh⟩
  obtain ⟨k₀, -⟩ := hB univ isOpen_univ univ_nonempty
  have : Nonempty κ := ⟨k₀⟩
  obtain ⟨e, he⟩ := exists_surjective_nat κ
  obtain ⟨u₀, -, v₀, -, huv⟩ := (hBi k₀).nontrivial
  obtain ⟨t, ht⟩ := exists_dense_seq (ℕ → L ⊕ M)
  obtain ⟨a, ha_inj, ha⟩ :=
    exists_injective_mem (B := fun m ↦ B (e (Nat.unpair m).1)) fun m ↦ hBi _
  -- The set `D`.
  let d : ℕ → ℕ → L ⊕ M := fun m ↦ update (t (Nat.unpair m).2) 0 (Sum.inl (a m))
  let W : Set (ℕ → L ⊕ M) := (fun z ↦ z 0) ⁻¹' range Sum.inl
  have hWc : IsClopen W := isClopen_range_inl.preimage (continuous_apply 0)
  have hd0 : ∀ m, d m 0 = Sum.inl (a m) := fun m ↦ update_self ..
  let D := range d ∪ (range t \ W)
  have hDW : ∀ p ∈ D, p ∈ W → ∀ q ∈ D, q ∈ W → p 0 = q 0 → p = q := by
    rintro p (⟨m, rfl⟩ | ⟨-, hpW⟩) hp q (⟨m', rfl⟩ | ⟨-, hqW⟩) hq hpq
    · rw [hd0, hd0, Sum.inl.injEq] at hpq
      rw [ha_inj hpq]
    · exact absurd hq hqW
    · exact absurd hp hpW
    · exact absurd hp hpW
  have hDc : D.Countable := (countable_range d).union ((countable_range t).mono sdiff_subset)
  have hDd : Dense D := by
    refine dense_iff_inter_open.2 fun U hU ⟨z, hzU⟩ ↦ ?_
    by_cases hzW : z ∈ W
    · obtain ⟨x, hx⟩ := hzW
      let φ : L × (ℕ → L ⊕ M) → ℕ → L ⊕ M := fun q ↦ update q.2 0 (Sum.inl q.1)
      have hφ : Continuous φ := continuous_snd.update 0 (continuous_inl.comp continuous_fst)
      have hφz : φ (x, z) = z := by simp only [hx, update_eq_self, φ]
      obtain ⟨U₁, U₂, hU₁, hU₂, hxU₁, hzU₂, hsub⟩ :=
        isOpen_prod_iff.1 (hU.preimage hφ) x z (by rw [mem_preimage, hφz]; exact hzU)
      obtain ⟨k, hk⟩ := hB U₁ hU₁ ⟨x, hxU₁⟩
      obtain ⟨j, hj⟩ := ht.exists_mem_open hU₂ ⟨z, hzU₂⟩
      obtain ⟨i, rfl⟩ := he k
      have hm := ha (Nat.pair i j)
      simp only [Nat.unpair_pair] at hm
      refine ⟨d (Nat.pair i j), ?_, Or.inl (mem_range_self _)⟩
      have := hsub (mk_mem_prod (hk hm) hj)
      simpa [φ, d, Nat.unpair_pair] using this
    · obtain ⟨j, hj⟩ := ht.exists_mem_open (hU.inter hWc.isClosed.isOpen_compl) ⟨z, hzU, hzW⟩
      exact ⟨t j, hj.1, Or.inr ⟨mem_range_self _, hj.2⟩⟩
  -- The set `E`.
  let c : ℕ × ℕ → (ℕ → Bool) → ℕ → L ⊕ M := fun p b k ↦
    if k < p.2 then t p.1 k else if b (k - p.2) then Sum.inl v₀ else Sum.inl u₀
  have hc : ∀ p, Continuous (c p) := fun p ↦ continuous_pi fun k ↦ by
    by_cases hk : k < p.2
    · simp only [c, hk, ↓reduceIte]
      exact continuous_const
    · simp only [c, hk, ↓reduceIte]
      exact (continuous_of_discreteTopology
        (f := fun β : Bool ↦ if β then (Sum.inl v₀ : L ⊕ M) else Sum.inl u₀)).comp
        (continuous_apply (k - p.2))
  have hc_inj : ∀ p, Injective (c p) := fun p b b' hbb' ↦ funext fun i ↦ by
    have := congrFun hbb' (i + p.2)
    simp only [c, show ¬ i + p.2 < p.2 by omega, ↓reduceIte, Nat.add_sub_cancel] at this
    cases hb : b i <;> cases hb' : b' i <;> simp only [hb, hb', Bool.false_eq_true,
      ↓reduceIte, Sum.inl.injEq] at this ⊢
    · exact (huv this).elim
    · exact (huv this.symm).elim
  have hstar : ∀ O : Set (ℕ → L ⊕ M), IsOpen O → O.Nonempty → ∃ p, range (c p) ⊆ O := by
    rintro O hO ⟨z, hz⟩
    obtain ⟨n, V, hV, hzV, hVO⟩ := exists_cylinder hO hz
    obtain ⟨j, hj⟩ := ht.exists_mem_open hV ⟨z, hzV⟩
    refine ⟨(j, n), ?_⟩
    rintro _ ⟨b, rfl⟩
    exact hVO _ hj _ fun i hi ↦ by simp only [hi, ↓reduceIte, c]
  obtain ⟨S, hSc, hSd⟩ := exists_countable_dense (ℕ → Bool)
  let E := ⋃ p, c p '' S
  have hEc : E.Countable := countable_iUnion fun p ↦ hSc.image _
  have hEd : Dense E := by
    refine dense_iff_inter_open.2 fun U hU hUne ↦ ?_
    obtain ⟨p, hp⟩ := hstar U hU hUne
    obtain ⟨s, hs⟩ := hSd.nonempty
    exact ⟨c p s, hp (mem_range_self _), mem_iUnion.2 ⟨p, mem_image_of_mem _ hs⟩⟩
  -- No homeomorphism carries `E` onto `D`.
  obtain ⟨h, hh⟩ := hcdh E D hEc hEd hDc hDd
  obtain ⟨p, hp⟩ := hstar (h ⁻¹' W) (hWc.isOpen.preimage h.continuous)
    ⟨h.symm (d 0), by simpa [W] using ⟨a 0, (hd0 0).symm⟩⟩
  let g : (ℕ → Bool) → L := fun b ↦ Sum.elim id (fun _ ↦ u₀) (h (c p b) 0)
  have hg : Continuous g :=
    (continuous_id.sumElim continuous_const).comp
      ((continuous_apply 0).comp (h.continuous.comp (hc p)))
  have hgW : ∀ b, h (c p b) 0 = Sum.inl (g b) := fun b ↦ by
    obtain ⟨x, hx⟩ := hp (mem_range_self b)
    simp only [← hx, Sum.elim_inl, id_eq, g]
  have := (hcount g hg).to_subtype
  obtain ⟨⟨a₀, ha₀⟩, hG⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun q : range g ↦ g ⁻¹' {q.val}) (fun q ↦ isClosed_singleton.preimage hg)
    (eq_univ_of_forall fun b ↦ mem_iUnion.2 ⟨⟨g b, mem_range_self b⟩, rfl⟩)
  set G := interior (g ⁻¹' {a₀})
  obtain ⟨x, hxG, hxS⟩ := hSd.inter_open_nonempty G isOpen_interior hG
  have hGx : (G \ {x}).Nonempty := by
    obtain ⟨n, V, -, hxV, hVG⟩ := exists_cylinder isOpen_interior hxG
    refine ⟨update x n (!x n), hVG x hxV _ fun i hi ↦ update_of_ne hi.ne _ _, fun hx ↦ ?_⟩
    have := congrFun (mem_singleton_iff.1 hx) n
    simp only [update_self, Bool.not_eq_eq_eq_not, Bool.eq_not_self] at this
  obtain ⟨y, ⟨hyG, hyx⟩, hyS⟩ :=
    hSd.inter_open_nonempty _ (isOpen_interior.sdiff isClosed_singleton) hGx
  have hgx : g x = a₀ := interior_subset hxG
  have hgy : g y = a₀ := interior_subset hyG
  have hmem : ∀ b ∈ S, h (c p b) ∈ D := fun b hb ↦
    hh ▸ mem_image_of_mem _ (mem_iUnion.2 ⟨p, mem_image_of_mem _ hb⟩)
  have := hDW _ (hmem x hxS) (hp (mem_range_self x)) _ (hmem y hyS) (hp (mem_range_self y))
    (by rw [hgW, hgW, hgx, hgy])
  exact hyx (hc_inj p (h.injective this)).symm

end TopologyByExample.SumPowerCdh

end

end _Consolidated_004

-- Source: TbeOp0434/Tightness.lean
section _Consolidated_005

/-!
# Tightness via `κ`-closed sets

For an infinite cardinal `κ`, a set `A` in a topological space is `κ`-closed if it contains the
closure of each of its subsets of cardinality at most `κ`. The tightness of a space is at most
`κ` exactly when every `κ`-closed set is closed. We prove this characterization and two
permanence results: tightness does not increase under closed continuous maps whose fibres
behave well (in particular from a compact space onto its image with finite fibres), and finite
powers of a compact space have the same tightness bound.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0434

universe u v

variable {Z : Type u} [TopologicalSpace Z] {W : Type v} [TopologicalSpace W]

/-- A set is `κ`-closed if it contains the closure of each of its subsets of cardinality at
most `κ`. -/
def IsKClosed (κ : Cardinal.{u}) (A : Set Z) : Prop :=
  ∀ B ⊆ A, #B ≤ κ → closure B ⊆ A

/-- Every `κ`-closed subset of `Z` is closed. -/
def KClosedClosed (κ : Cardinal.{u}) (Z : Type u) [TopologicalSpace Z] : Prop :=
  ∀ A : Set Z, IsKClosed κ A → IsClosed A

/-- `topTightness Z ≤ κ` unfolds to the defining closure property at `κ`. -/
theorem topTightness_le_iff {κ : Cardinal.{u}} :
    topTightness Z ≤ κ ↔ ∀ (A : Set Z) (x : Z), x ∈ closure A →
      ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B := by
  set S := {κ : Cardinal.{u} | ∀ (A : Set Z) (x : Z), x ∈ closure A →
    ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B}
  have hS : S.Nonempty := ⟨#Z, fun A x hx => ⟨A, subset_rfl, mk_set_le A, hx⟩⟩
  constructor
  · intro hle A x hx
    obtain ⟨B, hBA, hB, hxB⟩ := csInf_mem hS A x hx
    exact ⟨B, hBA, hB.trans hle, hxB⟩
  · intro h
    exact csInf_le' h

/-- If the tightness is at most `κ`, then every `κ`-closed set is closed. -/
theorem kClosedClosed_of_topTightness_le {κ : Cardinal.{u}} (h : topTightness Z ≤ κ) :
    KClosedClosed κ Z := by
  intro A hA
  refine closure_subset_iff_isClosed.1 fun x hx => ?_
  obtain ⟨B, hBA, hB, hxB⟩ := topTightness_le_iff.1 h A x hx
  exact hA B hBA hB hxB

/-- For infinite `κ`, if every `κ`-closed set is closed then the tightness is at most `κ`. -/
theorem topTightness_le_of_kClosedClosed {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ)
    (h : KClosedClosed κ Z) : topTightness Z ≤ κ := by
  refine topTightness_le_iff.2 fun A x hx => ?_
  -- the union of the closures of the small subsets of `A`
  set A' : Set Z := ⋃ B ∈ {B : Set Z | B ⊆ A ∧ #B ≤ κ}, closure B with hA'
  have hAA' : A ⊆ A' := fun a ha =>
    mem_biUnion (x := {a}) ⟨singleton_subset_iff.2 ha, by simpa using one_le_aleph0.trans hκ⟩
      (subset_closure rfl)
  have hK : IsKClosed κ A' := by
    intro C hCA' hC
    have hc : ∀ c : C, ∃ B : Set Z, (B ⊆ A ∧ #B ≤ κ) ∧ (c : Z) ∈ closure B := fun c => by
      simpa only [hA', mem_ofPred_eq, mem_iUnion, exists_prop] using hCA' c.property
    choose B hB hcB using hc
    have hU : #(⋃ c, B c) ≤ κ := by
      refine (mk_iUnion_le B).trans ?_
      calc #C * ⨆ c, #(B c) ≤ κ * κ := by
            gcongr
            exact ciSup_le' fun c => (hB c).2
        _ = κ := mul_eq_self hκ
    have hCU : C ⊆ closure (⋃ c, B c) := fun c hc =>
      closure_mono (subset_iUnion B ⟨c, hc⟩) (hcB ⟨c, hc⟩)
    have hUA : (⋃ c, B c) ⊆ A := iUnion_subset fun c => (hB c).1
    intro z hz
    have hz' : z ∈ closure (⋃ c, B c) := by
      simpa only [iUnion_coe_set, isClosed_closure, IsClosed.closure_eq] using closure_mono hCU hz
    exact mem_biUnion (x := ⋃ c, B c) ⟨hUA, hU⟩ hz'
  have hx' : x ∈ A' := (h A' hK).closure_subset (closure_mono hAA' hx)
  obtain ⟨B, ⟨hBA, hB⟩, hxB⟩ := by simpa only [hA', mem_ofPred_eq, mem_iUnion,
      exists_prop] using hx'
  exact ⟨B, hBA, hB, hxB⟩

/-- `κ`-closedness is preserved by preimages under continuous maps. -/
theorem IsKClosed.preimage {κ : Cardinal.{u}} {Z' : Type u} [TopologicalSpace Z'] {f : Z' → Z}
    (hf : Continuous f) {A : Set Z} (hA : IsKClosed κ A) : IsKClosed κ (f ⁻¹' A) := by
  intro B hB hBκ
  refine (closure_subset_preimage_closure_image hf).trans (preimage_mono ?_)
  exact hA _ (image_subset_iff.2 hB) (mk_image_le.trans hBκ)

/-- The intersection of a `κ`-closed set with a closed set is `κ`-closed. -/
theorem IsKClosed.inter_isClosed {κ : Cardinal.{u}} {A D : Set Z} (hA : IsKClosed κ A)
    (hD : IsClosed D) : IsKClosed κ (A ∩ D) := fun B hB hBκ =>
  subset_inter (hA B (hB.trans inter_subset_left) hBκ)
    (closure_minimal (hB.trans inter_subset_right) hD)

/-- **Closed maps do not raise tightness**, in the form needed here: if `p : Z → W` is a
continuous closed map from a regular space, every `κ`-closed subset of `W` is closed, and every
`κ`-closed subset of `Z` meets each fibre of `p` in a closed set, then every `κ`-closed subset of
`Z` is closed. -/
theorem kClosedClosed_of_isClosedMap {κ : Cardinal.{u}} {W : Type u} [TopologicalSpace W]
    [RegularSpace Z] {p : Z → W} (hp : Continuous p) (hpc : IsClosedMap p)
    (hW : KClosedClosed κ W) (hfib : ∀ A : Set Z, IsKClosed κ A → ∀ w, IsClosed (A ∩ p ⁻¹' {w})) :
    KClosedClosed κ Z := by
  intro A hA
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun z hz => ?_)
  have hFz : (A ∩ p ⁻¹' {p z})ᶜ ∈ 𝓝 z :=
    (hfib A hA (p z)).isOpen_compl.mem_nhds fun h => hz h.1
  obtain ⟨D, hDz, hDc, hDsub⟩ := exists_mem_nhds_isClosed_subset hFz
  have hE : IsClosed (p '' (A ∩ D)) := by
    refine hW _ fun B hB hBκ => ?_
    have hlift : ∀ b : B, ∃ a ∈ A ∩ D, p a = b := fun b => hB b.property
    choose a ha hpa using hlift
    have hrange : #(range a) ≤ κ := mk_range_le.trans (by simpa using hBκ)
    have hcl : closure (range a) ⊆ A ∩ D :=
      (hA.inter_isClosed hDc) _ (range_subset_iff.2 ha) hrange
    have hBsub : B ⊆ p '' closure (range a) := fun b hb =>
      ⟨a ⟨b, hb⟩, subset_closure (mem_range_self _), hpa ⟨b, hb⟩⟩
    exact (closure_minimal hBsub (hpc _ isClosed_closure)).trans (image_mono hcl)
  have hpz : p z ∉ p '' (A ∩ D) := by
    rintro ⟨a, ⟨haA, haD⟩, hpa⟩
    exact hDsub haD ⟨haA, hpa⟩
  have hnhds : D ∩ p ⁻¹' (p '' (A ∩ D))ᶜ ∈ 𝓝 z :=
    inter_mem hDz (hp.continuousAt.preimage_mem_nhds (hE.isOpen_compl.mem_nhds hpz))
  refine mem_of_superset hnhds fun a ha haA => ha.2 ⟨a, ⟨haA, ha.1⟩, rfl⟩

/-- The image of a compact space under a continuous map into a Hausdorff space meets each
`κ`-closed set in a closed set, provided the compact space has the `κ`-closed property. -/
theorem isClosed_image_preimage_of_kClosedClosed {κ : Cardinal.{u}} {X : Type u}
    [TopologicalSpace X] [CompactSpace X] [T2Space Z] {ι : X → Z} (hι : Continuous ι)
    (hX : KClosedClosed κ X) {A : Set Z} (hA : IsKClosed κ A) : IsClosed (ι '' (ι ⁻¹' A)) :=
  ((hX _ (hA.preimage hι)).isCompact.image hι).isClosed

/-- Finite powers of a compact Hausdorff space with the `κ`-closed property have it too. -/
theorem kClosedClosed_pi_fin {κ : Cardinal.{u}} {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hX : KClosedClosed κ X) :
    ∀ n : ℕ, KClosedClosed κ (Fin n → X)
  | 0 => fun A _ => (Set.subsingleton_of_subsingleton).isClosed
  | n + 1 => by
    refine kClosedClosed_of_isClosedMap (p := Fin.tail) (continuous_pi fun i => continuous_apply _)
      ((continuous_pi fun i => continuous_apply _).isClosedMap) (kClosedClosed_pi_fin hX n)
      fun A hA w => ?_
    have hc : Continuous fun x : X => (Fin.cons x w : Fin (n + 1) → X) :=
      continuous_pi fun i => by
        refine Fin.cases ?_ (fun j => ?_) i
        · simp only [Fin.cons_zero]
          exact continuous_id
        · simpa only [Fin.cons_succ] using continuous_const
    convert isClosed_image_preimage_of_kClosedClosed hc hX hA using 1
    ext v
    constructor
    · rintro ⟨hvA, hvw⟩
      refine ⟨v 0, ?_, ?_⟩
      · simp only [mem_preimage]
        convert hvA
        rw [← hvw]
        exact Fin.cons_self_tail v
      · rw [← show Fin.tail v = w from hvw]
        exact Fin.cons_self_tail v
    · rintro ⟨x, hx, rfl⟩
      exact ⟨hx, by simp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0434

end

end _Consolidated_005

-- Source: TbeOp0508/Vietoris.lean
section _Consolidated_006

/-!
# Vietoris hyperspaces of compact Hausdorff spaces

Identifying closed and compact subsets identifies the catalogue's hyperspace with
the space of nonempty compact sets, carrying the Hausdorff metric in the metric case.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0508

/-- The Vietoris hyperspace of a compact Hausdorff space as nonempty compact sets. -/
noncomputable def vietoris (X : Type) [TopologicalSpace X] [T2Space X] [CompactSpace X] :
    VietorisHyperspace X ≃ₜ NonemptyCompacts X where
  toFun A := ⟨⟨A.val, A.property.1.isCompact⟩, A.property.2⟩
  invFun A := ⟨A, A.isCompact.isClosed, A.nonempty⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by
    apply continuous_induced_rng.mpr
    apply continuous_generateFrom_iff.mpr
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact GenerateOpen.basic _ (.inl ⟨U, hU, rfl⟩)
    · exact GenerateOpen.basic _ (.inr ⟨U, hU, rfl⟩)
  continuous_invFun := by
    apply continuous_generateFrom_iff.mpr
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact NonemptyCompacts.isOpen_subsets_of_isOpen hU
    · exact NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hU

/-- Transfer the fixed-point property back along a homeomorphism. -/
theorem fixedPoint_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (h : HasFixedPointProperty Y) : HasFixedPointProperty X := by
  intro f hf
  obtain ⟨y, hy⟩ := h (e ∘ f ∘ e.symm) (e.continuous.comp (hf.comp e.symm.continuous))
  exact ⟨e.symm y, e.injective (hy.trans (e.apply_symm_apply y).symm)⟩

/-- Approximate fixed points suffice on a compact metric space. -/
theorem fixedPoint_of_approx {X : Type} [MetricSpace X] [CompactSpace X]
    {f : X → X} (hf : Continuous f) (h : ∀ ε : ℝ, 0 < ε → ∃ x, dist x (f x) ≤ ε) :
    ∃ x, f x = x := by
  obtain ⟨x, _⟩ := h 1 one_pos
  obtain ⟨y, _, hm⟩ := isCompact_univ.exists_isMinOn ⟨x, mem_univ _⟩
    (continuous_id.dist hf).continuousOn
  refine ⟨y, (dist_eq_zero.mp ?_).symm⟩
  by_contra hne
  have hp := lt_of_le_of_ne dist_nonneg (Ne.symm hne)
  obtain ⟨z, hz⟩ := h _ (half_pos hp)
  exact (not_le.mpr (half_lt_self hp)) ((hm (mem_univ z)).trans hz)

end TopologyByExample.OpenProblems.Solutions.TbeOp0508

end

end _Consolidated_006

-- Source: TbeOp3190/Network.lean
section _Consolidated_007

/-!
# Rational boxes and a countable network in `C_p(X)`, `X ⊆ ℝ`

For `X ⊆ ℝ`, a *rational box* of `C_p(X)` is the set of functions satisfying finitely many
constraints `p < f x < q` with `x ∈ X` and `p, q` rational; these form a base of `C_p(X)`
(`exists_cbox`). The sets `net s`, given by finitely many constraints `c < f y < e` for all `y`
in rational intervals `(a, b)`, form a countable network: every point of a rational box lies in
some `net s` contained in the box (`exists_net`). Consequently every open subset of `C_p(X)` is
a countable union of rational boxes (`exists_countable_cbox_cover`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3190

variable {X : Set ℝ}

/-- The rational box of `C_p(X)` cut out by finitely many constraints `p < f x < q`. -/
def cbox (b : Finset (X × ℚ × ℚ)) : Set (CpSpace X) :=
  {f | ∀ t ∈ b, ((t.2.1 : ℚ) : ℝ) < f.val t.1 ∧ f.val t.1 < ((t.2.2 : ℚ) : ℝ)}

/-- The network element given by finitely many constraints `c < f y < e` for `a < y < b`. -/
def net (X : Set ℝ) (s : Finset (ℚ × ℚ × ℚ × ℚ)) : Set (CpSpace X) :=
  {f | ∀ r ∈ s, ∀ y : X, ((r.1 : ℚ) : ℝ) < y ∧ (y : ℝ) < ((r.2.1 : ℚ) : ℝ) →
    ((r.2.2.1 : ℚ) : ℝ) < f.val y ∧ f.val y < ((r.2.2.2 : ℚ) : ℝ)}

/-- Evaluation at a point is continuous on `C_p(X)`. -/
theorem continuous_eval (x : X) : Continuous fun f : CpSpace X ↦ f.val x :=
  (continuous_apply x).comp continuous_subtypeVal

/-- Rational boxes are open. -/
theorem isOpen_cbox (b : Finset (X × ℚ × ℚ)) : IsOpen (cbox b) := by
  have : cbox b = ⋂ t ∈ b, (fun f : CpSpace X ↦ f.val t.1) ⁻¹'
      Ioo ((t.2.1 : ℚ) : ℝ) ((t.2.2 : ℚ) : ℝ) := by
    ext f; simp only [cbox, Prod.forall, Subtype.forall, mem_ofPred_eq, mem_iInter, mem_preimage,
        mem_Ioo]
  rw [this]
  exact isOpen_biInter_finset fun t _ ↦ isOpen_Ioo.preimage (continuous_eval t.1)

/-- Rational boxes form a base of `C_p(X)`. -/
theorem exists_cbox {U : Set (CpSpace X)} (hU : IsOpen U) {f : CpSpace X} (hf : f ∈ U) :
    ∃ b, f ∈ cbox b ∧ cbox b ⊆ U := by
  classical
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨I, u, hu, hIV⟩ := isOpen_pi_iff.mp hV f.val hf
  have key : ∀ a : X, ∃ pq : ℚ × ℚ, a ∈ I →
      ((pq.1 : ℝ) < f.val a ∧ f.val a < pq.2) ∧ Ioo (pq.1 : ℝ) pq.2 ⊆ u a := by
    intro a
    by_cases ha : a ∈ I
    · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hu a ha).1 _ (hu a ha).2
      obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (sub_lt_self (f.val a) hε)
      obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (lt_add_of_pos_right (f.val a) hε)
      refine ⟨(p, q), fun _ ↦ ⟨⟨hp2, hq1⟩, fun y hy ↦ hball ?_⟩⟩
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith [hy.1, hy.2]
    · exact ⟨(0, 0), fun h ↦ (ha h).elim⟩
  choose pq hpq using key
  refine ⟨I.image fun a ↦ (a, pq a), ?_, ?_⟩
  · intro t ht
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp ht
    exact (hpq a ha).1
  · intro g hg
    refine hIV fun a ha ↦ (hpq a ha).2 ?_
    exact hg (a, pq a) (Finset.mem_image.mpr ⟨a, ha, rfl⟩)

/-- The network elements refine the rational boxes. -/
theorem exists_net {b : Finset (X × ℚ × ℚ)} {f : CpSpace X} (hf : f ∈ cbox b) :
    ∃ s, f ∈ net X s ∧ net X s ⊆ cbox b := by
  classical
  have key : ∀ t : X × ℚ × ℚ, ∃ r : ℚ × ℚ × ℚ × ℚ, t ∈ b →
      ((r.1 : ℝ) < t.1 ∧ (t.1 : ℝ) < r.2.1) ∧ r.2.2 = t.2 ∧
      ∀ y : X, (r.1 : ℝ) < y ∧ (y : ℝ) < r.2.1 →
        ((t.2.1 : ℚ) : ℝ) < f.val y ∧ f.val y < ((t.2.2 : ℚ) : ℝ) := by
    intro t
    by_cases ht : t ∈ b
    · have hc : ∀ᶠ y in 𝓝 t.1, f.val y ∈ Ioo ((t.2.1 : ℚ) : ℝ) ((t.2.2 : ℚ) : ℝ) :=
        f.property.continuousAt.eventually (isOpen_Ioo.mem_nhds (hf t ht))
      obtain ⟨δ, hδ, H⟩ := Metric.eventually_nhds_iff.mp hc
      obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (sub_lt_self (t.1 : ℝ) hδ)
      obtain ⟨e, he1, he2⟩ := exists_rat_btwn (lt_add_of_pos_right (t.1 : ℝ) hδ)
      refine ⟨(a, e, t.2), fun _ ↦ ⟨⟨ha2, he1⟩, rfl, fun y hy ↦ H ?_⟩⟩
      rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
      constructor <;> linarith [hy.1, hy.2]
    · exact ⟨(0, 0, t.2), fun h ↦ (ht h).elim⟩
  choose r hr using key
  refine ⟨b.image r, ?_, ?_⟩
  · intro r' hr' y hy
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hr'
    rw [(hr t ht).2.1]
    exact (hr t ht).2.2 y hy
  · intro g hg t ht
    have h := hg (r t) (Finset.mem_image.mpr ⟨t, ht, rfl⟩) t.1 (hr t ht).1
    rwa [(hr t ht).2.1] at h

/-- Every open subset of `C_p(X)` is a countable union of rational boxes. -/
theorem exists_countable_cbox_cover {U : Set (CpSpace X)} (hU : IsOpen U) :
    ∃ F : Set (Finset (X × ℚ × ℚ)), F.Countable ∧ U = ⋃ b ∈ F, cbox b := by
  let P : Finset (ℚ × ℚ × ℚ × ℚ) → Prop := fun s ↦ ∃ b, net X s ⊆ cbox b ∧ cbox b ⊆ U
  let g : {s // P s} → Finset (X × ℚ × ℚ) := fun s ↦ s.property.choose
  refine ⟨range g, countable_range g, subset_antisymm ?_ ?_⟩
  · intro f hf
    obtain ⟨b, hfb, hbU⟩ := exists_cbox hU hf
    obtain ⟨s, hfs, hsb⟩ := exists_net hfb
    let s' : {s // P s} := ⟨s, b, hsb, hbU⟩
    exact mem_biUnion (x := g s') ⟨s', rfl⟩ (s'.property.choose_spec.1 hfs)
  · simp only [iUnion_subset_iff, mem_range]
    rintro _ ⟨s, rfl⟩
    exact s.property.choose_spec.2

/-- The images of the network elements under a continuous surjection form a network. -/
theorem exists_net_image {Y : Type*} [TopologicalSpace Y] {f : CpSpace X → Y}
    (hf : Continuous f) (hs : Function.Surjective f) {V : Set Y} (hV : IsOpen V) {y : Y}
    (hy : y ∈ V) : ∃ s, y ∈ f '' net X s ∧ f '' net X s ⊆ V := by
  obtain ⟨h, rfl⟩ := hs y
  obtain ⟨b, hhb, hbV⟩ := exists_cbox (hV.preimage hf) hy
  obtain ⟨s, hhs, hsb⟩ := exists_net hhb
  exact ⟨s, mem_image_of_mem f hhs, image_subset_iff.mpr (hsb.trans hbV)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3190

end

end _Consolidated_007

-- Source: TbeOp4200/ListSpace.lean
section _Consolidated_008

/-!
# A Moore space of finite lists

Given a type `P` with neighbourhood data (`NbhdData`: a system `B n s` of basic
neighbourhoods of the points of `P`, and two sequences `Up n`, `Um n` of punctured
neighbourhoods of two missing ends), we put a topology on `List P`. The basic neighbourhoods of
a list `s :: w` are the lists `β ++ v :: w` with `v ∈ B n s` and all entries of `β` in `Up n`;
those of the empty list are the lists `β`, and the lists `β ++ t :: x` with `t ∈ Um n`, where
again all entries of `β` lie in `Up n`.

For each list `w`, the map sending the lower end to `[]`, a point `s` to `s :: w` and the upper
end to `w` is continuous (the facts `tendsto_nil`, `tendsto_cons`, `tendsto_self` below). So
`List P` joins every list to the empty list by a copy of the space `P` with its two ends. The
main result is that `List P` is a Moore space (`isMooreSpace`).

This construction replaces the iteration `M_{k+1} = S(M_k)` of §3 of H. Brandenburg and A. Mysior,
*For every Hausdorff space Y there exists a non-trivial Moore space on which all continuous
functions into Y are constant*, Pacific J. Math. 111 (1984) 1–8; it is the agents' own and is not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.BrandenburgMysior

/-- Neighbourhood data on a type `P`: basic neighbourhoods `B n s` of the points, and sets `Up n`,
`Um n` playing the role of punctured neighbourhoods of two added end points. -/
structure NbhdData (P : Type) where
  /-- The basic neighbourhoods of the points. -/
  B : ℕ → P → Set P
  /-- Punctured neighbourhoods of the upper end. -/
  Up : ℕ → Set P
  /-- Punctured neighbourhoods of the lower end. -/
  Um : ℕ → Set P
  /-- Each point lies in its basic neighbourhoods. -/
  mem_B : ∀ n s, s ∈ B n s
  /-- Basic neighbourhoods decrease. -/
  B_anti : ∀ s, Antitone fun n => B n s
  /-- Basic neighbourhoods are open. -/
  B_open : ∀ n s t, t ∈ B n s → ∃ m, B m t ⊆ B n s
  /-- Regularity. -/
  B_reg : ∀ s n, ∃ m, ∀ t, t ∉ B n s → ∃ k, Disjoint (B k t) (B m s)
  /-- `T₁` separation. -/
  B_t1 : ∀ s t, t ≠ s → ∃ n, t ∉ B n s
  /-- Heath's development condition. -/
  B_dev : ∀ s n, ∃ m, ∀ t, s ∈ B m t → B m t ⊆ B n s
  /-- `Up` decreases. -/
  Up_anti : Antitone Up
  /-- `Um` decreases. -/
  Um_anti : Antitone Um
  /-- Each `Up n` is open. -/
  Up_open : ∀ n t, t ∈ Up n → ∃ m, B m t ⊆ Up n
  /-- Each `Um n` is open. -/
  Um_open : ∀ n t, t ∈ Um n → ∃ m, B m t ⊆ Um n
  /-- The two ends have disjoint punctured neighbourhoods. -/
  disj : ∀ n, Disjoint (Up n) (Um n)
  /-- Points outside `Up n` are away from `Up (n + 1)`. -/
  Up_sep : ∀ n t, t ∉ Up n → ∃ k, Disjoint (B k t) (Up (n + 1))
  /-- Points outside `Um n` are away from `Um (n + 1)`. -/
  Um_sep : ∀ n t, t ∉ Um n → ∃ k, Disjoint (B k t) (Um (n + 1))
  /-- Every point is eventually away from both ends. -/
  eventually : ∀ s, ∃ n, s ∉ Up n ∧ s ∉ Um n

/-- The lists `β ++ c` with `c ∈ A` and every entry of `β` in `U`. -/
def Tl {P : Type} (U : Set P) (A : Set (List P)) : Set (List P) :=
  {L | ∃ β c, (∀ u ∈ β, u ∈ U) ∧ c ∈ A ∧ L = β ++ c}

section Tl

variable {P : Type} {U U' : Set P} {A A' : Set (List P)}

/-- `A` lies in its tail closure. -/
theorem subset_Tl : A ⊆ Tl U A := fun L h => ⟨[], L, by simp, h, rfl⟩

/-- The tail closure is monotone. -/
theorem Tl_mono (hU : U ⊆ U') (hA : A ⊆ A') : Tl U A ⊆ Tl U' A' := by
  rintro L ⟨β, c, hβ, hc, rfl⟩
  exact ⟨β, c, fun u hu => hU (hβ u hu), hA hc, rfl⟩

/-- The tail closure is idempotent. -/
theorem Tl_Tl : Tl U (Tl U A) ⊆ Tl U A := by
  rintro L ⟨β, c, hβ, ⟨β', c', hβ', hc', rfl⟩, rfl⟩
  refine ⟨β ++ β', c', fun u hu => ?_, hc', by simp⟩
  rcases List.mem_append.1 hu with h | h
  exacts [hβ u h, hβ' u h]

/-- Prepending an entry of `U` stays in the tail closure. -/
theorem cons_mem_Tl {u : P} {L : List P} (hu : u ∈ U) (hL : L ∈ Tl U A) : u :: L ∈ Tl U A := by
  obtain ⟨β, c, hβ, hc, rfl⟩ := hL
  refine ⟨u :: β, c, fun x hx => ?_, hc, rfl⟩
  rcases List.mem_cons.1 hx with rfl | h
  exacts [hu, hβ x h]

/-- A member of `Tl U A` whose head is outside `U` belongs to `A`. -/
theorem mem_of_cons_mem_Tl {u : P} {L : List P} (hu : u ∉ U) (h : u :: L ∈ Tl U A) :
    u :: L ∈ A := by
  obtain ⟨β, c, hβ, hc, he⟩ := h
  cases β with
  | nil => simpa only using he ▸ hc
  | cons b β =>
    simp only [List.cons_append, List.cons.injEq] at he
    exact absurd (he.1 ▸ hβ b (by simp)) hu

/-- A list is in `Tl U A` if it is not of the special shape. -/
theorem not_mem_Tl_nil {L γ ρ : List P} {e : P} {k : Set P} (hL : L = γ ++ e :: ρ)
    (hγ : ∀ u ∈ γ, u ∉ k) (he : e ∉ U) (he' : e ∉ k) :
    L ∉ Tl U ({L | L = []} ∪ {L | ∃ t x, t ∈ k ∧ L = t :: x}) := by
  rintro ⟨β, c, hβ, hc, he2⟩
  rcases hc with rfl | ⟨t, x, ht, rfl⟩
  · simp only [List.append_nil] at he2
    exact he (hβ e (by rw [← he2, hL]; simp))
  · rw [hL] at he2
    rcases List.append_eq_append_iff.1 he2 with ⟨as, h1, h2⟩ | ⟨bs, h1, h2⟩
    · cases as with
      | nil =>
        simp only [List.nil_append, List.cons.injEq] at h2
        exact he' (by rw [h2.1]; exact ht)
      | cons a as =>
        simp only [List.cons_append, List.cons.injEq] at h2
        exact he (hβ e (by rw [h1, h2.1]; simp))
    · cases bs with
      | nil =>
        simp only [List.nil_append, List.cons.injEq] at h2
        exact he' (by rw [← h2.1]; exact ht)
      | cons b bs =>
        simp only [List.cons_append, List.cons.injEq] at h2
        exact hγ b (by rw [h1]; simp) (by rw [← h2.1]; exact ht)

end Tl

/-- If some entry of `L` lies outside `U`, then `L` splits at the first such entry. -/
theorem exists_first {P : Type} (U : Set P) :
    ∀ L : List P, (∃ u ∈ L, u ∉ U) →
      ∃ α e ρ, L = α ++ e :: ρ ∧ (∀ u ∈ α, u ∈ U) ∧ e ∉ U
  | [], ⟨_, h, _⟩ => absurd h (by simp)
  | a :: L, h => by
    by_cases ha : a ∈ U
    · obtain ⟨α, e, ρ, rfl, hα, he⟩ := exists_first U L (by
        obtain ⟨u, hu, hu'⟩ := h
        rcases List.mem_cons.1 hu with rfl | h
        exacts [absurd ha hu', ⟨u, h, hu'⟩])
      refine ⟨a :: α, e, ρ, rfl, fun u hu => ?_, he⟩
      rcases List.mem_cons.1 hu with rfl | h
      exacts [ha, hα u h]
    · exact ⟨[], a, L, rfl, by simp, ha⟩

/-- Choosing an index only when a hypothesis holds. -/
theorem exists_imp_of_imp {p : Prop} {q : ℕ → Prop} (h : p → ∃ k, q k) : ∃ k, p → q k := by
  by_cases hp : p
  · obtain ⟨k, hk⟩ := h hp
    exact ⟨k, fun _ => hk⟩
  · exact ⟨0, fun h' => absurd h' hp⟩

namespace NbhdData

variable {P : Type} (D : NbhdData P)

/-- The core of the `n`-th basic neighbourhood of a list. -/
def core (n : ℕ) : List P → Set (List P)
  | [] => {L | L = []} ∪ {L | ∃ t x, t ∈ D.Um n ∧ L = t :: x}
  | s :: w => {L | ∃ v ∈ D.B n s, L = v :: w}

/-- The `n`-th basic neighbourhood of a list. -/
def N (n : ℕ) (ℓ : List P) : Set (List P) := Tl (D.Up n) (D.core n ℓ)

variable {D}

/-- Basic neighbourhoods decrease. -/
theorem B_le {m n : ℕ} (h : n ≤ m) (s : P) : D.B m s ⊆ D.B n s := D.B_anti s h

/-- The sets `Up n` decrease. -/
theorem Up_le {m n : ℕ} (h : n ≤ m) : D.Up m ⊆ D.Up n := D.Up_anti h

/-- The sets `Um n` decrease. -/
theorem Um_le {m n : ℕ} (h : n ≤ m) : D.Um m ⊆ D.Um n := D.Um_anti h

/-- A list lies in each of its cores. -/
theorem mem_core_self (n : ℕ) : ∀ ℓ : List P, ℓ ∈ D.core n ℓ
  | [] => Or.inl rfl
  | s :: _ => ⟨s, D.mem_B n s, rfl⟩

/-- A list lies in each of its basic neighbourhoods. -/
theorem mem_N_self (n : ℕ) (ℓ : List P) : ℓ ∈ D.N n ℓ := subset_Tl (mem_core_self n ℓ)

/-- The cores decrease with `n`. -/
theorem core_anti {m n : ℕ} (h : n ≤ m) : ∀ ℓ : List P, D.core m ℓ ⊆ D.core n ℓ
  | [] => by
    rintro L (hL | ⟨t, x, ht, rfl⟩)
    exacts [Or.inl hL, Or.inr ⟨t, x, Um_le h ht, rfl⟩]
  | s :: _ => by
    rintro L ⟨v, hv, rfl⟩
    exact ⟨v, B_le h s hv, rfl⟩

/-- The basic neighbourhoods decrease with `n`. -/
theorem N_anti {m n : ℕ} (h : n ≤ m) (ℓ : List P) : D.N m ℓ ⊆ D.N n ℓ :=
  Tl_mono (Up_le h) (core_anti h ℓ)

/-- Changing the head within `B n s` stays in the basic neighbourhood. -/
theorem cons_mem_N {s : P} {w : List P} {n : ℕ} {v : P} (hv : v ∈ D.B n s) :
    v :: w ∈ D.N n (s :: w) := subset_Tl ⟨v, hv, rfl⟩

/-- The neighbourhood `N m (t :: x)` lies in `Tl (Up n) {v :: x | v ∈ C}` once `B m t ⊆ C`. -/
theorem N_cons_subset {t : P} {x : List P} {m n : ℕ} {C : Set P} (hmn : n ≤ m)
    (hC : D.B m t ⊆ C) : D.N m (t :: x) ⊆ Tl (D.Up n) {L | ∃ v ∈ C, L = v :: x} := by
  refine Tl_mono (Up_le hmn) ?_
  rintro L ⟨v, hv, rfl⟩
  exact ⟨v, hC hv, rfl⟩

/-- Every point of a basic neighbourhood has a basic neighbourhood inside it. -/
theorem N_open_step {n : ℕ} {ℓ L : List P} (hL : L ∈ D.N n ℓ) : ∃ m, D.N m L ⊆ D.N n ℓ := by
  obtain ⟨β, c, hβ, hc, rfl⟩ := hL
  cases β with
  | cons u β =>
    have hu : u ∈ D.Up n := hβ u (by simp)
    obtain ⟨m0, hm0⟩ := D.Up_open n u hu
    refine ⟨max m0 n, ?_⟩
    have hrest : β ++ c ∈ D.N n ℓ := ⟨β, c, fun x hx => hβ x (by simp [hx]), hc, rfl⟩
    refine (N_cons_subset (le_max_right _ _) ((B_le (le_max_left _ _) u).trans hm0)).trans ?_
    refine (Tl_mono subset_rfl ?_).trans Tl_Tl
    rintro L ⟨v, hv, rfl⟩
    exact cons_mem_Tl hv hrest
  | nil =>
    simp only [List.nil_append]
    cases ℓ with
    | nil =>
      rcases hc with rfl | ⟨t, x, ht, rfl⟩
      · exact ⟨n, subset_rfl⟩
      · obtain ⟨m0, hm0⟩ := D.Um_open n t ht
        refine ⟨max m0 n, (N_cons_subset (le_max_right _ _)
          ((B_le (le_max_left _ _) t).trans hm0)).trans (Tl_mono subset_rfl ?_)⟩
        rintro L ⟨v, hv, rfl⟩
        exact Or.inr ⟨v, x, hv, rfl⟩
    | cons s w =>
      obtain ⟨v, hv, rfl⟩ := hc
      obtain ⟨m0, hm0⟩ := D.B_open n s v hv
      exact ⟨max m0 n, N_cons_subset (le_max_right _ _) ((B_le (le_max_left _ _) v).trans hm0)⟩

/-- `List P` with the topology given by `D`. -/
@[nolint unusedArguments]
def Sp (_ : NbhdData P) : Type := List P

/-- The topology on `List P`: a set is open when it contains a basic neighbourhood of each of its
points. -/
instance : TopologicalSpace D.Sp where
  IsOpen O := ∀ ℓ ∈ O, ∃ n, D.N n ℓ ⊆ O
  isOpen_univ := fun _ _ => ⟨0, subset_univ _⟩
  isOpen_inter := fun O O' hO hO' ℓ hℓ => by
    obtain ⟨n, hn⟩ := hO ℓ hℓ.1
    obtain ⟨n', hn'⟩ := hO' ℓ hℓ.2
    exact ⟨max n n', subset_inter ((N_anti (le_max_left _ _) ℓ).trans hn)
      ((N_anti (le_max_right _ _) ℓ).trans hn')⟩
  isOpen_sUnion := fun 𝒪 h ℓ hℓ => by
    obtain ⟨O, hO, hℓO⟩ := hℓ
    obtain ⟨n, hn⟩ := h O hO ℓ hℓO
    exact ⟨n, hn.trans (subset_sUnion_of_mem hO)⟩

/-- Basic neighbourhoods are open. -/
theorem isOpen_N (n : ℕ) (ℓ : List P) : IsOpen (X := D.Sp) (D.N n ℓ) :=
  fun _ hL => N_open_step hL

/-- The basic neighbourhoods form a neighbourhood basis. -/
theorem hasBasis_nhds (ℓ : D.Sp) : (𝓝 ℓ).HasBasis (fun _ : ℕ => True) (D.N · ℓ) := by
  refine ⟨fun O => ⟨fun h => ?_, fun ⟨n, _, hn⟩ => mem_of_superset
    ((isOpen_N n ℓ).mem_nhds (mem_N_self n ℓ)) hn⟩⟩
  obtain ⟨t, htO, ht, hℓ⟩ := mem_nhds_iff.1 h
  obtain ⟨n, hn⟩ := ht ℓ hℓ
  exact ⟨n, trivial, hn.trans htO⟩

/-- Every neighbourhood contains a basic neighbourhood. -/
theorem exists_N_subset {ℓ : D.Sp} {O : Set D.Sp} (h : O ∈ 𝓝 ℓ) : ∃ n, D.N n ℓ ⊆ O := by
  obtain ⟨n, -, hn⟩ := (hasBasis_nhds ℓ).mem_iff.1 h
  exact ⟨n, hn⟩

/-! ### `T₁` -/

/-- Distinct lists are separated by basic neighbourhoods. -/
theorem exists_not_mem_N {ℓ ℓ' : List P} (h : ℓ ≠ ℓ') : ∃ n, ℓ' ∉ D.N n ℓ := by
  cases ℓ' with
  | nil =>
    cases ℓ with
    | nil => exact absurd rfl h
    | cons s w =>
      refine ⟨0, ?_⟩
      rintro ⟨β, c, -, ⟨v, -, rfl⟩, he⟩
      simp only [List.nil_eq, List.append_eq_nil_iff, reduceCtorEq, and_false] at he
  | cons s' w' =>
    obtain ⟨n1, hn1, hn1'⟩ := D.eventually s'
    cases ℓ with
    | nil =>
      refine ⟨n1, fun hm => ?_⟩
      rcases mem_of_cons_mem_Tl hn1 hm with he | ⟨t, x, ht, he⟩
      · simp only [ofPred_eq_eq_singleton, mem_singleton_iff, reduceCtorEq] at he
      · simp only [List.cons.injEq] at he
        exact hn1' (he.1 ▸ ht)
    | cons s w =>
      obtain ⟨n2, hn2⟩ := exists_imp_of_imp (D.B_t1 s s')
      refine ⟨max n1 n2, fun hm => ?_⟩
      obtain ⟨v, hv, he⟩ := mem_of_cons_mem_Tl
        (fun h' => hn1 (Up_le (le_max_left _ _) h')) hm
      simp only [List.cons.injEq] at he
      have hv' : s' ∈ D.B (max n1 n2) s := he.1 ▸ hv
      by_cases hs : s' = s
      · exact h (by rw [hs, he.2])
      · exact hn2 hs (B_le (le_max_right _ _) s hv')

/-- The list space is `T₁`. -/
instance : T1Space D.Sp := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  obtain ⟨n, hn⟩ := exists_not_mem_N (D := D) hxy
  exact ⟨D.N n x, isOpen_N n x, mem_N_self n x, hn⟩

/-! ### Regularity -/

/-- The basic neighbourhoods of the empty list. -/
theorem N_nil_eq (n : ℕ) :
    D.N n [] = Tl (D.Up n) ({L | L = []} ∪ {L | ∃ t x, t ∈ D.Um n ∧ L = t :: x}) := rfl

/-- No point lies in both `Up n` and `Um m` for `n ≤ m`. -/
theorem not_Up_Um {n m : ℕ} (h : n ≤ m) {u : P} (hu : u ∈ D.Up n) : u ∉ D.Um m :=
  fun h' => disjoint_left.1 (D.disj n) hu (Um_le h h')

/-- Regularity at the empty list. -/
theorem reg_nil (n : ℕ) (L : List P) (hL : L ∉ D.N n []) :
    ∃ k, Disjoint (D.N k L) (D.N (n + 1) []) := by
  cases L with
  | nil => exact absurd (mem_N_self n []) hL
  | cons s r =>
    have hex : ∃ u ∈ s :: r, u ∉ D.Up n := by
      by_contra hc
      push Not at hc
      exact hL ⟨s :: r, [], hc, Or.inl rfl, by simp⟩
    obtain ⟨α, e, ρ, hsplit, hα, he⟩ := exists_first (D.Up n) (s :: r) hex
    have he' : e ∉ D.Um n := fun h' => hL ⟨α, e :: ρ, hα, Or.inr ⟨e, ρ, h', rfl⟩, hsplit⟩
    cases α with
    | nil =>
      simp only [List.nil_append, List.cons.injEq] at hsplit
      obtain ⟨rfl, rfl⟩ := hsplit
      obtain ⟨a, ha⟩ := D.Up_sep n s he
      obtain ⟨b, hb⟩ := D.Um_sep n s he'
      refine ⟨max (max a b) n, disjoint_left.2 fun L' h1 h2 => ?_⟩
      obtain ⟨β, c, hβ, ⟨v, hv, rfl⟩, rfl⟩ := h1
      have hva : v ∈ D.B a s := B_le (by omega) s hv
      have hvb : v ∈ D.B b s := B_le (by omega) s hv
      exact not_mem_Tl_nil rfl (fun u hu => not_Up_Um (by omega)
        (Up_le (by omega : n ≤ max (max a b) n) (hβ u hu)))
        (disjoint_left.1 ha hva) (disjoint_left.1 hb hvb) h2
    | cons a α =>
      simp only [List.cons_append, List.cons.injEq] at hsplit
      obtain ⟨rfl, rfl⟩ := hsplit
      have hs : s ∈ D.Up n := hα s (by simp)
      obtain ⟨k0, hk0⟩ := D.Up_open n s hs
      refine ⟨max k0 n, disjoint_left.2 fun L' h1 h2 => ?_⟩
      obtain ⟨β, c, hβ, ⟨v, hv, rfl⟩, rfl⟩ := h1
      have hvU : v ∈ D.Up n := hk0 (B_le (le_max_left _ _) s hv)
      refine not_mem_Tl_nil (γ := β ++ v :: α) (e := e) (ρ := ρ) (by simp)
        (fun u hu => ?_) (fun h' => he (Up_le (by omega) h'))
        (fun h' => he' (Um_le (by omega) h')) h2
      refine not_Up_Um (by omega) (n := n) ?_
      rcases List.mem_append.1 hu with h | h
      · exact Up_le (le_max_right _ _) (hβ u h)
      · rcases List.mem_cons.1 h with rfl | h
        exacts [hvU, hα u (by simp [h])]

/-- Regularity at a nonempty list. -/
theorem reg_cons (s : P) (w : List P) (n : ℕ) :
    ∃ m, ∀ L, L ∉ D.N n (s :: w) → ∃ k, Disjoint (D.N k L) (D.N m (s :: w)) := by
  obtain ⟨k0, hk0, hk0'⟩ := D.eventually s
  obtain ⟨a, ha⟩ := D.Up_sep k0 s hk0
  obtain ⟨b, hb⟩ := D.Um_sep k0 s hk0'
  obtain ⟨m1, hm1⟩ := D.B_reg s n
  refine ⟨max (max (n + 1) m1) (max a b), fun L hL => ?_⟩
  set m := max (max (n + 1) m1) (max a b)
  have hBa : ∀ v ∈ D.B m s, v ∉ D.Up (k0 + 1) := fun v hv =>
    disjoint_left.1 ha (B_le (by omega) s hv)
  have hBb : ∀ v ∈ D.B m s, v ∉ D.Um (k0 + 1) := fun v hv =>
    disjoint_left.1 hb (B_le (by omega) s hv)
  cases L with
  | nil =>
    refine ⟨max m (k0 + 1), disjoint_left.2 fun L' h1 h2 => ?_⟩
    obtain ⟨γ, c, hγ, ⟨v, hv, rfl⟩, rfl⟩ := h2
    exact not_mem_Tl_nil rfl (fun u hu => not_Up_Um (le_max_left _ _) (hγ u hu))
      (fun h' => hBa v hv (Up_le (le_max_right _ _) h'))
      (fun h' => hBb v hv (Um_le (le_max_right _ _) h')) h1
  | cons s'' w'' =>
    obtain ⟨k1, hk1⟩ := exists_imp_of_imp (hm1 s'')
    obtain ⟨k2, hk2⟩ := exists_imp_of_imp (D.Up_sep n s'')
    refine ⟨max (max k1 k2) (k0 + 1), disjoint_left.2 fun L' h1 h2 => ?_⟩
    set k := max (max k1 k2) (k0 + 1)
    obtain ⟨β, c, hβ, ⟨v'', hv'', rfl⟩, he⟩ := h1
    obtain ⟨γ, c', hγ, ⟨v, hv, rfl⟩, he'⟩ := h2
    rw [he'] at he
    -- the case where both decompositions match
    have hsame : v = v'' → w'' = w → False := by
      rintro rfl rfl
      have hs'' : s'' ∉ D.B n s := fun h' => hL (cons_mem_N h')
      exact disjoint_left.1 (hk1 hs'') (B_le (by omega) s'' hv'') (B_le (by omega) s hv)
    rcases List.append_eq_append_iff.1 he with ⟨as, h3, h4⟩ | ⟨bs, h3, h4⟩
    · cases as with
      | nil =>
        simp only [List.nil_append, List.cons.injEq] at h4
        exact hsame h4.1 h4.2.symm
      | cons a' as =>
        simp only [List.cons_append, List.cons.injEq] at h4
        exact hBa v hv (Up_le (by omega) (hβ v (by rw [h3, ← h4.1]; simp)))
    · cases bs with
      | nil =>
        simp only [List.nil_append, List.cons.injEq] at h4
        exact hsame h4.1.symm h4.2
      | cons b' bs =>
        simp only [List.cons_append, List.cons.injEq] at h4
        have hbsU : ∀ u ∈ b' :: bs, u ∈ D.Up m := fun u hu => hγ u (by rw [h3]; simp [hu])
        have hs'' : s'' ∉ D.Up n := by
          intro h'
          refine hL ⟨s'' :: bs, v :: w, fun u hu => ?_, ⟨v, B_le (by omega) s hv, rfl⟩,
            by rw [h4.2]; simp⟩
          rcases List.mem_cons.1 hu with rfl | h
          exacts [h', Up_le (by omega) (hbsU u (by simp [h]))]
        exact disjoint_left.1 (hk2 hs'') (B_le (by omega) s'' hv'')
          (Up_le (by omega) (hbsU v'' (by rw [h4.1]; simp)))

/-- Regularity at every list. -/
theorem reg (ℓ : List P) (n : ℕ) :
    ∃ m, ∀ L, L ∉ D.N n ℓ → ∃ k, Disjoint (D.N k L) (D.N m ℓ) := by
  cases ℓ with
  | nil => exact ⟨n + 1, reg_nil n⟩
  | cons s w => exact reg_cons s w n

/-- The closure of a smaller basic neighbourhood lies in a given one. -/
theorem closure_N_subset (ℓ : D.Sp) (n : ℕ) : ∃ m, closure (X := D.Sp) (D.N m ℓ) ⊆ D.N n ℓ := by
  obtain ⟨m, hm⟩ := reg ℓ n
  refine ⟨m, fun L hL => ?_⟩
  by_contra hn
  obtain ⟨k, hk⟩ := hm L hn
  obtain ⟨x, hx1, hx2⟩ := (mem_closure_iff_nhds_basis (hasBasis_nhds (D := D) L)).1 hL k trivial
  exact disjoint_left.1 hk hx2 hx1

/-- The list space is regular. -/
instance : RegularSpace D.Sp := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun ℓ O hO => ?_
  obtain ⟨n, hn⟩ := exists_N_subset hO
  obtain ⟨m, hm⟩ := closure_N_subset ℓ n
  have h1 : D.N m ℓ ∈ nhds (X := D.Sp) ℓ := (isOpen_N m ℓ).mem_nhds (mem_N_self m ℓ)
  exact ⟨closure (X := D.Sp) (D.N m ℓ), mem_of_superset h1 (subset_closure (X := D.Sp)),
    isClosed_closure (X := D.Sp), hm.trans hn⟩

/-! ### Development -/

/-- The basic neighbourhoods give a development (Heath's criterion). -/
theorem dev (ℓ : List P) (n : ℕ) : ∃ m, ∀ ℓ', ℓ ∈ D.N m ℓ' → D.N m ℓ' ⊆ D.N n ℓ := by
  cases ℓ with
  | nil =>
    refine ⟨n, fun ℓ' h => ?_⟩
    obtain ⟨β, c, -, hc, he⟩ := h
    obtain ⟨rfl, rfl⟩ := List.append_eq_nil_iff.1 he.symm
    cases ℓ' with
    | nil => exact subset_rfl
    | cons s w =>
      obtain ⟨v, -, he⟩ := hc
      simp only [List.nil_eq, reduceCtorEq] at he
  | cons s w =>
    obtain ⟨k0, hk0, hk0'⟩ := D.eventually s
    obtain ⟨md, hmd⟩ := D.B_dev s n
    refine ⟨max (max k0 md) n, fun ℓ' h => ?_⟩
    have h' := mem_of_cons_mem_Tl (fun h' => hk0 (Up_le (by omega) h')) h
    cases ℓ' with
    | nil =>
      rcases h' with he | ⟨t, x, ht, he⟩
      · simp only [ofPred_eq_eq_singleton, mem_singleton_iff, reduceCtorEq] at he
      · simp only [List.cons.injEq] at he
        exact absurd (Um_le (by omega) (he.1 ▸ ht)) hk0'
    | cons s' w' =>
      obtain ⟨v, hv, he⟩ := h'
      simp only [List.cons.injEq] at he
      obtain ⟨rfl, rfl⟩ := he
      have hsub := hmd s' (B_le (by omega) s' hv)
      refine N_cons_subset (le_max_right _ _) ?_
      exact (B_le (by omega) s').trans hsub

/-- The list space is a Moore space. -/
theorem isMooreSpace : IsMooreSpace D.Sp := by
  refine ⟨inferInstance, inferInstance, fun m => range (D.N m), fun m => ⟨?_, ?_⟩, ?_⟩
  · rintro U ⟨ℓ, rfl⟩
    exact isOpen_N m ℓ
  · exact eq_univ_of_forall fun ℓ => ⟨D.N m ℓ, ⟨ℓ, rfl⟩, mem_N_self m ℓ⟩
  · intro x U hU hx
    obtain ⟨n, hn⟩ := exists_N_subset (hU.mem_nhds hx)
    obtain ⟨m, hm⟩ := dev x n
    refine ⟨m, ?_⟩
    rintro y ⟨S, ⟨⟨ℓ', rfl⟩, hxS⟩, hyS⟩
    exact hn (hm ℓ' hxS hyS)

/-- The list space has two distinct points. -/
theorem nontrivial [Nonempty P] : Nontrivial D.Sp :=
  ⟨⟨([] : List P), [Classical.arbitrary P], (List.cons_ne_nil _ _).symm⟩⟩

/-! ### The copies of `P` -/

variable {Y : Type} [TopologicalSpace Y] {F : D.Sp → Y}

/-- Near the empty list (the lower end of every copy). -/
theorem tendsto_nil (hF : Continuous F) (w : List P) {V : Set Y} (hV : V ∈ 𝓝 (F [])) :
    ∃ n, ∀ s ∈ D.Um n, F (s :: w) ∈ V := by
  obtain ⟨n, hn⟩ := exists_N_subset (hF.continuousAt.preimage_mem_nhds hV)
  exact ⟨n, fun s hs => hn (subset_Tl (Or.inr ⟨s, w, hs, rfl⟩))⟩

/-- Near a point `s :: w` of the copy attached at `w`. -/
theorem tendsto_cons (hF : Continuous F) (s : P) (w : List P) {V : Set Y}
    (hV : V ∈ 𝓝 (F (s :: w))) : ∃ n, ∀ t ∈ D.B n s, F (t :: w) ∈ V := by
  obtain ⟨n, hn⟩ := exists_N_subset (hF.continuousAt.preimage_mem_nhds hV)
  exact ⟨n, fun t ht => hn (cons_mem_N ht)⟩

/-- Near `w` itself (the upper end of the copy attached at `w`). -/
theorem tendsto_self (hF : Continuous F) (w : List P) {V : Set Y} (hV : V ∈ 𝓝 (F w)) :
    ∃ n, ∀ s ∈ D.Up n, F (s :: w) ∈ V := by
  obtain ⟨n, hn⟩ := exists_N_subset (hF.continuousAt.preimage_mem_nhds hV)
  exact ⟨n, fun s hs => hn (cons_mem_Tl hs (mem_N_self n w))⟩

end NbhdData

end TopologyByExample.BrandenburgMysior

end

end _Consolidated_008

-- Source: WeakSelections/Basic.lean
section _Consolidated_009

/-!
# Tournaments from continuous weak selections

A weak selection `f` on `X` decides every pair of points: `f (x, y) = x` says that `x` is chosen
from `{x, y}`. We work with the relation `R x y :↔ f (x, y) = x` abstractly. It is a
*tournament* (`IsTourn`): total and antisymmetric, but in general not transitive. When `f` is
continuous on `X × X` and `X` is Hausdorff, it has the *separation property* `Sep`: if `R s t`
and `s ≠ t`, then `s` and `t` have neighbourhoods `G` and `H` with `R g h` and `g ≠ h` for all
`g ∈ G` and `h ∈ H`. Everything later is proved for an abstract tournament with the separation
property, so that the order-reversed relation `flip R` can be used for the dual statements.

Consequences recorded here: the graph of `R` is closed; the closed rays `{y | R y x}` and
`{y | R x y}` are closed; the open rays are open (this is Gutev and Nogura's observation that the
selection topology is coarser than the topology of `X`, *Selections and order-like relations*,
Appl. Gen. Topol. 2 (2001), Thm 3.5, as quoted by Motooka, *Weak selections and countable
compactness*, Topology Proc. 53 (2019), Thm 2.2; Gutev and Nogura's paper was not consulted);
and, for `R c a` with `c ≠ a`, the point `a` has a neighbourhood whose closure lies in the open
ray above `c`. The proofs are short and were written directly for this file.

The separation property is the condition under which `TbeOp0906/Selection.lean`
(`hasWeakSelection_of_tournament`) builds a continuous weak selection from a relation on pairs;
`sep_of_selection` below is the converse direction on Hausdorff spaces. The two files use
opposite conventions for which point a relation marks as chosen.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WeakSelections

open TopologyByExample.OpenProblems

variable {X : Type*} [TopologicalSpace X]

/-- A *tournament* on `X`: a total antisymmetric relation (`R x y` reads "`x` is chosen from
`{x, y}`"). -/
structure IsTourn (R : X → X → Prop) : Prop where
  /-- Any two points are comparable. -/
  total : ∀ x y, R x y ∨ R y x
  /-- Antisymmetry. -/
  antisymm : ∀ x y, R x y → R y x → x = y

/-- The *separation property* of a relation: whenever `R s t` with `s ≠ t`, there are
neighbourhoods `G` of `s` and `H` of `t` with `R g h` and `g ≠ h` for all `g ∈ G`, `h ∈ H`. -/
def Sep (R : X → X → Prop) : Prop :=
  ∀ s t, R s t → s ≠ t → ∃ G ∈ 𝓝 s, ∃ H ∈ 𝓝 t, ∀ g ∈ G, ∀ h ∈ H, R g h ∧ g ≠ h

omit [TopologicalSpace X] in
/-- The reversed relation of a tournament is a tournament. -/
theorem IsTourn.flip {R : X → X → Prop} (hR : IsTourn R) : IsTourn (flip R) :=
  ⟨fun x y => hR.total y x, fun x y h1 h2 => hR.antisymm x y h2 h1⟩

omit [TopologicalSpace X] in
/-- In a tournament, `R x y` fails exactly when `y` is strictly below `x`. -/
theorem IsTourn.not_iff {R : X → X → Prop} (hR : IsTourn R) {x y : X} :
    ¬ R x y ↔ R y x ∧ y ≠ x := by
  constructor
  · intro h
    refine ⟨(hR.total x y).resolve_left h, ?_⟩
    rintro rfl
    rcases hR.total y y with h' | h' <;> exact h h'
  · rintro ⟨h1, h2⟩ h3
    exact h2 (hR.antisymm _ _ h1 h3)

omit [TopologicalSpace X] in
/-- In a tournament, every point is related to itself. -/
theorem IsTourn.refl {R : X → X → Prop} (hR : IsTourn R) (x : X) : R x x :=
  (hR.total x x).elim id id

/-- The separation property passes to the reversed relation. -/
theorem Sep.flip {R : X → X → Prop} (hS : Sep R) : Sep (flip R) := by
  intro s t hst hne
  obtain ⟨G, hG, H, hH, h⟩ := hS t s hst (Ne.symm hne)
  exact ⟨H, hH, G, hG, fun g hg k hk => ⟨(h k hk g hg).1, (h k hk g hg).2.symm⟩⟩

/-- The graph of a tournament with the separation property is closed. -/
theorem Sep.isClosed_graph {R : X → X → Prop} (hR : IsTourn R) (hS : Sep R) :
    IsClosed {q : X × X | R q.1 q.2} := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  rintro ⟨s, t⟩ hq
  obtain ⟨h1, h2⟩ := hR.not_iff.1 hq
  obtain ⟨H, hH, G, hG, h⟩ := hS t s h1 h2
  filter_upwards [prod_mem_nhds hG hH] with q hq hR'
  exact (h q.2 hq.2 q.1 hq.1).2 (hR.antisymm _ _ (h q.2 hq.2 q.1 hq.1).1 hR')

/-- The closed lower ray `{y | R y x}` is closed. -/
theorem Sep.isClosed_le {R : X → X → Prop} (hR : IsTourn R) (hS : Sep R) (x : X) :
    IsClosed {y | R y x} :=
  (hS.isClosed_graph hR).preimage (continuous_id.prodMk continuous_const)

/-- The closed upper ray `{y | R x y}` is closed. -/
theorem Sep.isClosed_ge {R : X → X → Prop} (hR : IsTourn R) (hS : Sep R) (x : X) :
    IsClosed {y | R x y} :=
  (hS.isClosed_graph hR).preimage (continuous_const.prodMk continuous_id)

/-- The open lower ray below `p` is a neighbourhood of each of its points. -/
theorem Sep.lt_mem_nhds {R : X → X → Prop} (hS : Sep R) {a p : X} (h : R a p) (hne : a ≠ p) :
    {w | R w p ∧ w ≠ p} ∈ 𝓝 a := by
  obtain ⟨G, hG, H, hH, hGH⟩ := hS a p h hne
  exact mem_of_superset hG fun g hg => hGH g hg p (mem_of_mem_nhds hH)

/-- If `R c a` and `c ≠ a`, then `a` has a neighbourhood whose closure lies in the open upper
ray above `c`. -/
theorem Sep.exists_nhds_closure {R : X → X → Prop} (hR : IsTourn R) (hS : Sep R) {c a : X}
    (h : R c a) (hne : c ≠ a) : ∃ Q ∈ 𝓝 a, ∀ v ∈ closure Q, R c v ∧ c ≠ v := by
  obtain ⟨G, hG, H, hH, hGH⟩ := hS c a h hne
  refine ⟨H, hH, fun v hv => ⟨?_, ?_⟩⟩
  · exact closure_minimal (fun k hk => (hGH c (mem_of_mem_nhds hG) k hk).1)
      (hS.isClosed_ge hR c) hv
  · rintro rfl
    obtain ⟨k, hkG, hkH⟩ := mem_closure_iff_nhds.1 hv G hG
    exact (hGH k hkG k hkH).2 rfl

omit [TopologicalSpace X] in
/-- The tournament of a weak selection. -/
theorem isTourn_of_selection {f : X × X → X} (hsym : ∀ x y, f (x, y) = f (y, x))
    (hsel : ∀ x y, f (x, y) = x ∨ f (x, y) = y) : IsTourn fun x y => f (x, y) = x := by
  refine ⟨fun x y => ?_, fun x y h1 h2 => ?_⟩
  · rcases hsel x y with h | h
    · exact Or.inl h
    · exact Or.inr (by rw [hsym]; exact h)
  · rw [← h1, hsym, h2]

/-- The tournament of a continuous weak selection on a Hausdorff space has the separation
property. -/
theorem sep_of_selection [T2Space X] {f : X × X → X} (hf : Continuous f)
    (hsel : ∀ x y, f (x, y) = x ∨ f (x, y) = y) : Sep fun x y => f (x, y) = x := by
  intro s t hst hne
  obtain ⟨P, W, hP, hW, hsP, htW, hPW⟩ := t2_separation hne
  have hfs : f (s, t) ∈ P := by rw [hst]; exact hsP
  have hpre : f ⁻¹' P ∈ 𝓝 (s, t) := hf.continuousAt.preimage_mem_nhds (hP.mem_nhds hfs)
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 hpre
  refine ⟨u ∩ P, inter_mem hu (hP.mem_nhds hsP), v ∩ W, inter_mem hv (hW.mem_nhds htW),
    fun g hg k hk => ⟨?_, ?_⟩⟩
  · have hfP : f (g, k) ∈ P := huv ⟨hg.1, hk.1⟩
    rcases hsel g k with h | h
    · exact h
    · rw [h] at hfP
      exact absurd hk.2 (Set.disjoint_left.1 hPW hfP)
  · rintro rfl
    exact Set.disjoint_left.1 hPW hg.2 hk.2

/-- A Hausdorff space with a continuous weak selection carries a tournament with the separation
property. -/
theorem exists_tourn_sep [T2Space X] (h : HasWeakSelection X) :
    ∃ R : X → X → Prop, IsTourn R ∧ Sep R := by
  obtain ⟨f, hf, hsym, hsel⟩ := h
  exact ⟨_, isTourn_of_selection hsym hsel, sep_of_selection hf hsel⟩

end TopologyByExample.OpenProblems.Solutions.WeakSelections

end

end _Consolidated_009
