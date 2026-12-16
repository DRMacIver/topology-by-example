/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Data.Fintype.EquivFin
public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.Order.T5
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.CountableMetricHedgehog
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.OscillatoryGraph
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RigidCompactCombAttachment
public import TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.Submetrizable

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.General`

Consolidated from 23 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AffineMinimality/Length.lean
section _Consolidated_001

/-!
# Conjugates of a continuous length on a topological group

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Filter Topology
open scoped Pointwise
namespace TopologyByExample.OpenProblems.Solutions.AffineMinimality

variable {G : Type*} [Group G]

private def tube (l : G → ℝ) (F : Finset G) (r : ℝ) : Set G :=
  {g | ∀ x ∈ F, l (x⁻¹ * g * x) < r}

@[instance_reducible] private noncomputable def tubes (l : G → ℝ) (h1 : l 1 = 0)
    (hm : ∀ a b, l (a * b) ≤ l a + l b) (hi : ∀ a, l a⁻¹ = l a) :
    GroupFilterBasis G := by
  classical
  refine { sets := {U | ∃ F r, 0 < r ∧ U = tube l F r}
           nonempty := ⟨tube l ∅ 1, ∅, 1, one_pos, rfl⟩
           inter_sets := ?_, one' := ?_, mul' := ?_, inv' := ?_, conj' := ?_ }
  · rintro _ _ ⟨F,r,hr,rfl⟩ ⟨F',r',hr',rfl⟩
    refine ⟨_, ⟨F ∪ F', min r r', lt_min hr hr', rfl⟩, ?_⟩
    intro g hg
    exact ⟨fun x hx => (hg x (Finset.mem_union_left _ hx)).trans_le (min_le_left ..),
      fun x hx => (hg x (Finset.mem_union_right _ hx)).trans_le (min_le_right ..)⟩
  · rintro _ ⟨F,r,hr,rfl⟩ x hx
    simpa [h1] using hr
  · rintro _ ⟨F,r,hr,rfl⟩
    refine ⟨_, ⟨F, r/2, by positivity, rfl⟩, ?_⟩
    rintro _ ⟨g,hg,h,hh,rfl⟩ x hx
    have e : x⁻¹ * (g*h) * x = (x⁻¹*g*x) * (x⁻¹*h*x) := by group
    rw [e]
    have a := hm (x⁻¹*g*x) (x⁻¹*h*x)
    linarith [hg x hx, hh x hx]
  · rintro _ ⟨F,r,hr,rfl⟩
    refine ⟨_, ⟨F,r,hr,rfl⟩, ?_⟩
    intro g hg x hx
    change l (x⁻¹*g⁻¹*x) < r
    rw [show x⁻¹*g⁻¹*x = (x⁻¹*g*x)⁻¹ by group, hi]
    exact hg x hx
  · rintro y _ ⟨F,r,hr,rfl⟩
    refine ⟨_, ⟨F.image (fun x => y⁻¹*x),r,hr,rfl⟩, ?_⟩
    intro g hg x hx
    convert hg (y⁻¹*x) (Finset.mem_image_of_mem _ hx) using 2; group

/-- A continuous length whose conjugates separate points yields a strictly coarser Hausdorff
group topology if its finitely many conjugate tests can be simultaneously arbitrarily small
outside one fixed identity neighborhood. -/
theorem not_minimal_of_length [t : TopologicalSpace G] [IsTopologicalGroup G]
    (l : G → ℝ) (h1 : l 1 = 0) (hm : ∀ a b, l (a * b) ≤ l a + l b)
    (hi : ∀ a, l a⁻¹ = l a) (hc : Continuous l)
    (hsep : ∀ g ≠ 1, ∃ x, 0 < l (x⁻¹ * g * x))
    (U : Set G) (hU : U ∈ 𝓝 (1 : G))
    (hF : ∀ (F : Finset G) (r : ℝ), 0 < r → ∃ g ∉ U, ∀ x ∈ F, l (x⁻¹ * g * x) < r) :
    ¬ IsMinimalGroup G := by
  classical
  let B := tubes l h1 hm hi
  have hle : t ≤ B.topology := by
    apply le_of_nhds_le_nhds
    intro g
    apply B.nhds_hasBasis g |>.ge_iff.mpr
    rintro _ ⟨F,r,hr,rfl⟩
    have h0 : IsOpen (tube l F r) := by
      have he : tube l F r = ⋂ x ∈ (F : Set G), {g : G | l (x⁻¹*g*x) < r} := by
        ext; simp [tube]
      rw [he]
      exact isOpen_biInter_finset fun x _ => isOpen_lt (hc.comp (by fun_prop)) continuous_const
    exact (isOpenMap_mul_left _ _ h0).mem_nhds ⟨1,B.one ⟨F,r,hr,rfl⟩,mul_one _⟩
  have ht2 : @T2Space G B.topology := by
    apply (@GroupFilterBasis.t2Space_iff_sInter_subset _ _ B.topology B rfl).mpr
    intro g hg
    by_contra hn
    obtain ⟨x,hx⟩ := hsep g hn
    have h := hg _ (show tube l {x} (l (x⁻¹*g*x)) ∈ B.sets from ⟨_,_,hx,rfl⟩)
    exact (lt_irrefl _) (h x (Finset.mem_singleton_self _))
  intro h
  have he := h.2.2 B.topology hle B.isTopologicalGroup ht2
  have hN : U ∈ @nhds G B.topology 1 := he ▸ hU
  obtain ⟨_, ⟨F,r,hr,rfl⟩, hsub⟩ := B.nhds_one_hasBasis.mem_iff.mp hN
  obtain ⟨g, hg, hh⟩ := hF F r hr
  exact hg (hsub hh)

end TopologyByExample.OpenProblems.Solutions.AffineMinimality

end
end _Consolidated_001

-- Source: CpIntervalSquare/PivotalCoordinates.lean
section _Consolidated_002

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
    simp [B]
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
  have hno : x ∈ (A : Set X)ᶜ := by simp [A]
  obtain ⟨φ, hφ, hx₀, hφ₁⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen x _ A.finite_toSet.isClosed.isOpen_compl hno
  let l : CpSpace X := ⟨fun t => w.val t+(1-(φ t).val)*(z.val x-w.val x),
    w.prop.add ((continuous_const.sub (continuous_subtypeVal.comp hφ)).mul continuous_const)⟩
  have lx : l.val x = z.val x := by simp [l, hx₀]
  have la (t) (ht : t ∈ A) : l.val t = w.val t := by
    have hv := hφ₁ (show t ∈ ((A : Set X)ᶜ)ᶜ by simpa using ht)
    simp [l, hv]
  obtain ⟨i, hi, hT'⟩ := approximate l S (T.erase x) z w r d (by
    intro t ht
    by_cases he : t = x
    · subst t; simpa [lx] using hr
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
end _Consolidated_002

-- Source: CpLindelof.lean
section _Consolidated_003

/-!
# A Lindelöf consequence of countable tightness in a pointwise function space

Given an open cover, choose for each point a function vanishing there and equal to one
outside its covering open set. Finite products converge pointwise to zero. A countable
subfamily with zero in its closure determines a countable subcover.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology Filter
open scoped BigOperators

namespace TopologyByExample.OpenProblems.Solutions

/-- Countable tightness of the real pointwise function space of a completely regular space
implies the Lindelöf property of the domain. -/
theorem lindelofSpace_of_countablyTight_cp {X : Type*} [TopologicalSpace X]
    [CompletelyRegularSpace X] (h : CountablyTightSpace (CpSpace X)) : LindelofSpace X := by
  classical
  refine ⟨isLindelof_iff_countable_subcover.mpr ?_⟩
  intro ι U hU hcover
  choose i hi using fun x : X ↦ mem_iUnion.mp (hcover (mem_univ x))
  choose g hg hzero hone using fun x : X ↦
    CompletelyRegularSpace.completely_regular_isOpen x (U (i x)) (hU _) (hi x)
  let F (s : Finset X) : CpSpace X :=
    ⟨fun y ↦ ∏ x ∈ s, (g x y : ℝ), by fun_prop (disch := aesop)⟩
  let z : CpSpace X := ⟨fun _ ↦ 0, continuous_const⟩
  have hz : Tendsto F atTop (𝓝 z) := by
    apply tendsto_subtype_rng.mpr
    refine tendsto_pi_nhds.mpr fun x ↦ ?_
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop ({x} : Finset X)] with s hs
    change (0 : ℝ) = ∏ y ∈ s, (g y x : ℝ)
    exact (Finset.prod_eq_zero (hs (Finset.mem_singleton_self x)) (by simp [hzero x])).symm
  obtain ⟨C, hC, hCc, hzC⟩ := h.out (range F) z
    (mem_closure_of_tendsto hz (Eventually.of_forall mem_range_self))
  choose s hs using fun c : C ↦ hC c.property
  have : Countable C := hCc.to_subtype
  let J : Set ι := ⋃ c : C, i '' (s c : Set X)
  refine ⟨J, countable_iUnion (fun c ↦ (s c).finite_toSet.countable.image _), ?_⟩
  intro y _
  by_contra hn
  have hout (c : C) (x : X) (hx : x ∈ s c) : y ∉ U (i x) := fun hy ↦
    hn (mem_iUnion₂.mpr ⟨i x, mem_iUnion.mpr ⟨c, mem_image_of_mem _ hx⟩, hy⟩)
  have he : Continuous (fun f : CpSpace X ↦ f.val y) :=
    (continuous_apply y).comp continuous_subtypeVal
  have hc : C ⊆ {f : CpSpace X | f.val y = 1} := by
    intro c hmem
    let a : C := ⟨c, hmem⟩
    rw [← show F (s a) = c from hs a]
    change (∏ x ∈ s a, (g x y : ℝ)) = 1
    apply Finset.prod_eq_one
    intro x hx
    exact congrArg Subtype.val (hone x (hout a x hx))
  exact zero_ne_one ((closure_minimal hc (isClosed_eq he continuous_const)) hzC)
end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_003

-- Source: CpReflection.lean
section _Consolidated_004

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
    simpa [p, comp_def] using (hW _ (e.symm i).property).2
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
end _Consolidated_004

-- Source: CriticalPowers/TotalDense.lean
section _Consolidated_005

/-!
# Total density implies total minimality

For a continuous surjection q from a subgroup D of a compact group K, close
the graph of q in the product. Above the identity in the target this closed
graph defines a closed subgroup M of K, intersecting D in the kernel of q.
By total density this kernel is dense in M. Thus if the closure of the graph
restricted to the complement of the saturation of U met a fibre over q(U),
we could translate back into U using a kernel element. Projecting off the
compact factor now shows that q(U) is open.

This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public section
namespace TopologyByExample.OpenProblems.Solutions.CriticalPowers
open Set Function Topology TopologicalSpace

/-- A totally dense subgroup of a compact Hausdorff group is totally minimal. -/
theorem total_of_dense {D K : Type} [CommGroup D] [CommGroup K]
    [TopologicalSpace D] [TopologicalSpace K] [IsTopologicalGroup K]
    [CompactSpace K] [T2Space K] (f : D →* K) (hf : IsEmbedding f)
    (hd : ∀ H : Subgroup K, IsClosed (H : Set K) → ∀ x ∈ H,
      x ∈ closure ((H : Set K) ∩ Set.range f)) : IsTotallyMinimalGroup D := by
  have : IsTopologicalGroup D := hf.toIsInducing.isTopologicalGroup f
  refine ⟨this, hf.t2Space, ?_⟩
  intro H _ _ q hH hT hq hs U hU
  let g := f.prod q
  let M := g.range.topologicalClosure.comap (MonoidHom.inl K H)
  have hMc : IsClosed (M : Set K) :=
    g.range.isClosed_topologicalClosure.preimage
      (show Continuous (MonoidHom.inl K H) from continuous_id.prodMk continuous_const)
  have hker (d : D) (h : f d ∈ M) : q d = 1 := by
    by_contra hne
    obtain ⟨V, W, hv, hw, hvd, hw1, hvw⟩ := t2_separation hne
    obtain ⟨O, ho, he⟩ := hf.toIsInducing.isOpen_iff.mp (hv.preimage hq)
    have hfd : f d ∈ O := show d ∈ f ⁻¹' O by rw [he]; exact hvd
    change (f d, (1 : H)) ∈ closure (Set.range g) at h
    obtain ⟨_, ⟨hx, hy⟩, a, rfl⟩ :=
      mem_closure_iff.mp h (O ×ˢ W) (ho.prod hw) ⟨hfd, hw1⟩
    have ha : a ∈ f ⁻¹' O := hx
    rw [he] at ha
    exact hvw.ne_of_mem ha hy rfl
  let C := closure (g '' (q ⁻¹' (q '' U)ᶜ))
  have he : (q '' U)ᶜ = Prod.snd '' C := by
    ext y
    constructor
    · intro hy
      obtain ⟨d, rfl⟩ := hs y
      exact ⟨g d, subset_closure ⟨d, hy, rfl⟩, rfl⟩
    rintro ⟨⟨k, y⟩, hk, rfl⟩ ⟨d, hdU, rfl⟩
    have hk' : (k, q d) ∈ g.range.topologicalClosure :=
      closure_mono (image_subset_range _ _) hk
    have hm : k⁻¹ * f d ∈ M := by
      have ht := g.range.topologicalClosure.mul_mem
        (g.range.topologicalClosure.inv_mem hk')
        (show (f d, q d) ∈ g.range.topologicalClosure from
          g.range.le_topologicalClosure ⟨d, rfl⟩)
      change (k⁻¹ * f d, (1 : H)) ∈ g.range.topologicalClosure
      change (k⁻¹ * f d, (q d)⁻¹ * q d) ∈ g.range.topologicalClosure at ht
      rwa [inv_mul_cancel] at ht
    obtain ⟨O, ho, hu⟩ := hf.toIsInducing.isOpen_iff.mp hU
    have hfd : f d ∈ O := show d ∈ f ⁻¹' O by rw [hu]; exact hdU
    obtain ⟨_, ha, hm', a, rfl⟩ := mem_closure_iff.mp (hd M hMc _ hm)
      ((k * ·) ⁻¹' O) (ho.preimage (continuous_const.mul continuous_id))
      (show k * (k⁻¹ * f d) ∈ O by simpa)
    obtain ⟨_, hb, b, hbad, rfl⟩ := mem_closure_iff.mp hk
      ((fun z : K × H ↦ z.1 * f a) ⁻¹' O)
      (ho.preimage (continuous_fst.mul continuous_const)) ha
    have hb' : b * a ∈ f ⁻¹' O := by
      rw [mem_preimage, map_mul]
      exact hb
    rw [hu] at hb'
    exact hbad ⟨b * a, hb', by rw [map_mul, hker a hm', mul_one]⟩
  rw [← isClosed_compl_iff, he]
  exact isClosedMap_snd_of_compactSpace C isClosed_closure

end TopologyByExample.OpenProblems.Solutions.CriticalPowers

end
end _Consolidated_005

-- Source: DimensionSum/CountableSum.lean
section _Consolidated_006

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
end _Consolidated_006

-- Source: GenericPoints/Basic.lean
section _Consolidated_007

/-!
# Generic points of images of products

A point `z` is *generic* for a set `S` if `closure S = closure {z}`; equivalently, an open set
contains `z` exactly when it meets `S` (`isGen_iff_closure_eq`). For a class `C` of spaces, a set
`S ⊆ X` has the *`C`-image property* if for every continuous map `f` from `X` into a member of `C`
the image `f '' S` has a generic point. The class has *directed generics* if every nonempty
directed set (in the specialization order) of a member of `C` has a generic point.

## Main results

* `directedGenerics_wellFiltered`: well-filtered spaces have directed generics (no `T₀` needed).
* `directedGenerics_monotoneConvergence`: so do `d`-spaces.
* `hasImageProp_image2_update`: replacing one coordinate of the points of a set with the
  `C`-image property by the points of another such set gives a set with the `C`-image property.
* `hasImageProp_pi`: if `C` has directed generics, a product `Set.pi univ A` of nonempty sets with
  the `C`-image property has the `C`-image property.

These lemmas are used to answer Questions 5.24 and 7.16 of Xu and Zhao, *Some open problems on
well-filtered spaces and sober spaces*, arXiv:2005.00539 (read directly), in
`TopologyByExample.OpenProblems.Solutions.TbeOp3866` and
`TopologyByExample.OpenProblems.Solutions.TbeOp2270`. For finitely many factors, products of
well-filtered determined spaces are well-filtered determined by Xu, Shen, Xi and Zhao,
*On `T₀` spaces determined by well-filtered spaces*, arXiv:1909.09303, Theorem 6.30 (read
directly); the argument here for arbitrary products, through the directed family of generic points
of the finite-coordinate sets `boxSet`, is different. It was proposed by an AI model (OpenAI's
Codex, GPT-6.2 Astra) and checked by the agents and by Lean; no published source for it was read.
Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.GenericPoints

open Set Function Topology TopologyByExample.OpenProblems

section Generic

variable {Y : Type*} [TopologicalSpace Y]

/-- `z` is a *generic point* of `S`: an open set contains `z` exactly when it meets `S`. -/
def IsGen (z : Y) (S : Set Y) : Prop :=
  ∀ V : Set Y, IsOpen V → (z ∈ V ↔ (S ∩ V).Nonempty)

/-- In terms of the specialization order, `x ∈ closure {z}` says that every open set containing
`x` contains `z`. -/
theorem mem_closure_singleton_iff {x z : Y} :
    x ∈ closure ({z} : Set Y) ↔ ∀ V : Set Y, IsOpen V → x ∈ V → z ∈ V := by
  rw [← specializes_iff_mem_closure, specializes_iff_forall_open]

/-- The specialization order is transitive. -/
theorem mem_closure_singleton_trans {x y z : Y} (hxy : x ∈ closure ({y} : Set Y))
    (hyz : y ∈ closure ({z} : Set Y)) : x ∈ closure ({z} : Set Y) := by
  rw [← specializes_iff_mem_closure] at *
  exact hyz.trans hxy

/-- `z` is generic for `S` iff `closure S = closure {z}`. -/
theorem isGen_iff_closure_eq {z : Y} {S : Set Y} : IsGen z S ↔ closure S = closure {z} := by
  constructor
  · intro h
    apply Subset.antisymm
    · refine closure_minimal (fun x hx => mem_closure_singleton_iff.2 fun V hV hxV => ?_)
        isClosed_closure
      exact (h V hV).2 ⟨x, hx, hxV⟩
    · refine closure_minimal (singleton_subset_iff.2 (mem_closure_iff.2 fun V hV hzV => ?_))
        isClosed_closure
      rw [inter_comm]
      exact (h V hV).1 hzV
  · intro h V hV
    constructor
    · intro hzV
      have hz : z ∈ closure S := h ▸ subset_closure rfl
      rw [inter_comm]
      exact mem_closure_iff.1 hz V hV hzV
    · rintro ⟨x, hxS, hxV⟩
      have hx : x ∈ closure ({z} : Set Y) := h ▸ subset_closure hxS
      exact mem_closure_singleton_iff.1 hx V hV hxV

/-- Generic points of nested sets are ordered by specialization. -/
theorem IsGen.mem_closure_of_subset {z z' : Y} {S S' : Set Y} (h : IsGen z S) (h' : IsGen z' S')
    (hSS' : S ⊆ S') : z ∈ closure ({z'} : Set Y) :=
  mem_closure_singleton_iff.2 fun V hV hzV =>
    (h' V hV).2 (((h V hV).1 hzV).mono (inter_subset_inter_left V hSS'))

/-- Two generic points of the same set are inseparable. -/
theorem IsGen.inseparable {z z' : Y} {S : Set Y} (h : IsGen z S) (h' : IsGen z' S) :
    Inseparable z z' :=
  inseparable_iff_forall_isOpen.2 fun V hV => (h V hV).trans (h' V hV).symm

/-- In a `T₀` space a set has at most one generic point. -/
theorem IsGen.eq [T0Space Y] {z z' : Y} {S : Set Y} (h : IsGen z S) (h' : IsGen z' S) :
    z = z' :=
  (h.inseparable h').eq

/-- A point is generic for its singleton. -/
theorem isGen_singleton (z : Y) : IsGen z {z} := fun _ _ =>
  ⟨fun h => ⟨z, rfl, h⟩, fun ⟨_, hx, hV⟩ => hx ▸ hV⟩

end Generic

/-- A set `S ⊆ X` has the *`C`-image property* if for every continuous map `f` from `X` into a
space of the class `C`, the image `f '' S` has a generic point. -/
def HasImageProp (C : ∀ Y : Type, TopologicalSpace Y → Prop) {X : Type} [TopologicalSpace X]
    (S : Set X) : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], C Y ‹_› → ∀ f : X → Y, Continuous f →
    ∃ z : Y, IsGen z (f '' S)

/-- A class `C` of spaces has *directed generics* if in every member of `C` each nonempty set,
directed in the specialization order, has a generic point. -/
def DirectedGenerics (C : ∀ Y : Type, TopologicalSpace Y → Prop) : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], C Y ‹_› → ∀ D : Set Y, D.Nonempty →
    (∀ x ∈ D, ∀ y ∈ D, ∃ z ∈ D, x ∈ closure ({z} : Set Y) ∧ y ∈ closure ({z} : Set Y)) →
    ∃ w : Y, IsGen w D

section Lemma1

variable {Y : Type*} [TopologicalSpace Y]

/-- The upper set `{z | d ≤ z}` of a point in the specialization order. -/
def upSet (d : Y) : Set Y := {z | d ∈ closure ({z} : Set Y)}

/-- A point lies in its own upper set. -/
theorem mem_upSet_self (d : Y) : d ∈ upSet d := subset_closure rfl

/-- An open set containing `d` contains `upSet d`. -/
theorem upSet_subset_of_isOpen {d : Y} {V : Set Y} (hV : IsOpen V) (hd : d ∈ V) :
    upSet d ⊆ V := fun _ hz => mem_closure_singleton_iff.1 hz V hV hd

/-- The upper set of a point is compact. -/
theorem isCompact_upSet (d : Y) : IsCompact (upSet d) := by
  refine isCompact_of_finite_subcover fun U hU hcov => ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_upSet_self d))
  exact ⟨{i}, by simpa using upSet_subset_of_isOpen (hU i) hi⟩

/-- The upper set of a point is saturated. -/
theorem isSaturatedSet_upSet (d : Y) : IsSaturatedSet (upSet d) := by
  refine Subset.antisymm (fun z hz => mem_sInter.2 fun V hV => hV.2 hz) fun z hz => ?_
  refine mem_closure_singleton_iff.2 fun V hV hdV => ?_
  exact mem_sInter.1 hz V ⟨hV, upSet_subset_of_isOpen hV hdV⟩

end Lemma1

/-- **Lemma 1.** Well-filtered spaces have directed generics (without assuming `T₀`). -/
theorem directedGenerics_wellFiltered :
    DirectedGenerics (fun Y t => @IsWellFilteredSpace Y t) := by
  intro Y _ hY D hDne hD
  have key : (⋂₀ (upSet '' D) ∩ closure D).Nonempty := by
    by_contra hcon
    obtain ⟨K, ⟨d, hd, rfl⟩, hK⟩ := hY (upSet '' D) (closure D)ᶜ (hDne.image _)
      isClosed_closure.isOpen_compl
      (by rintro _ ⟨d, -, rfl⟩; exact ⟨isCompact_upSet d, isSaturatedSet_upSet d⟩)
      (by
        rintro _ ⟨d₁, hd₁, rfl⟩ _ ⟨d₂, hd₂, rfl⟩
        obtain ⟨d₃, hd₃, h₁, h₂⟩ := hD d₁ hd₁ d₂ hd₂
        exact ⟨upSet d₃, ⟨d₃, hd₃, rfl⟩, fun z hz =>
          ⟨mem_closure_singleton_trans h₁ hz, mem_closure_singleton_trans h₂ hz⟩⟩)
      (fun x hx hxD => hcon ⟨x, hx, hxD⟩)
    exact hK (mem_upSet_self d) (subset_closure hd)
  obtain ⟨z, hz, hzD⟩ := key
  refine ⟨z, isGen_iff_closure_eq.2 (Subset.antisymm ?_ ?_)⟩
  · exact closure_minimal (fun d hd => mem_sInter.1 hz _ ⟨d, hd, rfl⟩) isClosed_closure
  · exact closure_minimal (singleton_subset_iff.2 hzD) isClosed_closure

/-- `d`-spaces have directed generics: the supremum is generic. -/
theorem directedGenerics_monotoneConvergence :
    DirectedGenerics (fun Y t => @IsMonotoneConvergenceSpace Y t) := by
  intro Y _ hY D hDne hD
  obtain ⟨s, hub, -, hconv⟩ := hY.2 D hDne hD
  refine ⟨s, fun V hV => ⟨fun hs => hconv V hV hs, ?_⟩⟩
  rintro ⟨x, hxD, hxV⟩
  exact mem_closure_singleton_iff.1 (hub x hxD) V hV hxV

section Products

variable {ι : Type} {X : ι → Type}

/-- **Lemma 2.** Updating coordinate `j` of the points of a set with the `C`-image property by
the points of a set with the `C`-image property gives a set with the `C`-image property. -/
theorem hasImageProp_image2_update [∀ i, TopologicalSpace (X i)] [DecidableEq ι]
    {C : ∀ Y : Type, TopologicalSpace Y → Prop}
    {S : Set (∀ i, X i)} (hS : HasImageProp C S) (j : ι) {A : Set (X j)}
    (hA : HasImageProp C A) : HasImageProp C (image2 (fun x t => update x j t) S A) := by
  intro Y _ hY f hf
  have hgen : ∀ x : ∀ i, X i, ∃ z : Y, IsGen z ((fun t => f (update x j t)) '' A) := fun x =>
    hA Y hY _ (hf.comp (continuous_const.update j continuous_id))
  choose g hg using hgen
  have hgV : ∀ V : Set Y, IsOpen V → ∀ x, (g x ∈ V ↔ ∃ t ∈ A, f (update x j t) ∈ V) := by
    intro V hV x
    rw [hg x V hV]
    simp [Set.Nonempty]
  have hgc : Continuous g := by
    refine continuous_def.2 fun V hV => ?_
    have : g ⁻¹' V = ⋃ t ∈ A, (fun x => f (update x j t)) ⁻¹' V := by
      ext x
      simp [hgV V hV x]
    rw [this]
    exact isOpen_biUnion fun t _ =>
      hV.preimage (hf.comp (continuous_id.update j continuous_const))
  obtain ⟨z, hz⟩ := hS Y hY g hgc
  refine ⟨z, fun V hV => ?_⟩
  rw [hz V hV]
  simp only [Set.Nonempty, mem_inter_iff, mem_image, exists_exists_and_eq_and, hgV V hV,
    mem_image2]
  constructor
  · rintro ⟨x, hx, t, ht, hft⟩
    exact ⟨_, ⟨x, hx, t, ht, rfl⟩, hft⟩
  · rintro ⟨_, ⟨x, hx, t, ht, rfl⟩, hft⟩
    exact ⟨x, hx, t, ht, hft⟩

/-- The set of points that lie in `A i` for `i ∈ J` and agree with `a` off `J`. -/
def boxSet (A : ∀ i, Set (X i)) (a : ∀ i, X i) (J : Finset ι) : Set (∀ i, X i) :=
  {x | ∀ i, (i ∈ J → x i ∈ A i) ∧ (i ∉ J → x i = a i)}

/-- With no free coordinates, `boxSet` is the singleton of the base point. -/
theorem boxSet_empty (A : ∀ i, Set (X i)) (a : ∀ i, X i) : boxSet A a ∅ = {a} := by
  ext x
  refine ⟨fun hx => funext fun i => (hx i).2 (Finset.notMem_empty i), ?_⟩
  rintro rfl i
  exact ⟨fun h => absurd h (Finset.notMem_empty i), fun _ => rfl⟩

/-- Freeing one more coordinate is the one-coordinate update of Lemma 2. -/
theorem boxSet_insert [DecidableEq ι] (A : ∀ i, Set (X i)) {a : ∀ i, X i}
    {j : ι} {J : Finset ι} (hj : j ∉ J) :
    boxSet A a (insert j J) = image2 (fun x t => update x j t) (boxSet A a J) (A j) := by
  ext y
  constructor
  · intro hy
    refine ⟨update y j (a j), fun i => ?_, y j, (hy j).1 (Finset.mem_insert_self j J), ?_⟩
    · rcases eq_or_ne i j with rfl | hij
      · simp [hj]
      · simp only [update_of_ne hij]
        exact ⟨fun hi => (hy i).1 (Finset.mem_insert_of_mem hi),
          fun hi => (hy i).2 (by simp [hij, hi])⟩
    · simp
  · rintro ⟨x, hx, t, ht, rfl⟩ i
    rcases eq_or_ne i j with rfl | hij
    · simp [ht]
    · simp only [update_of_ne hij, Finset.mem_insert, hij, false_or]
      exact hx i

/-- `boxSet` is monotone in the set of free coordinates. -/
theorem boxSet_mono (A : ∀ i, Set (X i)) {a : ∀ i, X i} (ha : ∀ i, a i ∈ A i)
    {J K : Finset ι} (hJK : J ⊆ K) : boxSet A a J ⊆ boxSet A a K := by
  intro x hx i
  refine ⟨fun hi => ?_, fun hi => (hx i).2 fun h => hi (hJK h)⟩
  by_cases hiJ : i ∈ J
  · exact (hx i).1 hiJ
  · exact (hx i).2 hiJ ▸ ha i

/-- Every `boxSet` lies in the product `Set.pi univ A`. -/
theorem boxSet_subset_pi (A : ∀ i, Set (X i)) {a : ∀ i, X i} (ha : ∀ i, a i ∈ A i)
    (J : Finset ι) : boxSet A a J ⊆ pi univ A := by
  intro x hx i _
  by_cases hiJ : i ∈ J
  · exact (hx i).1 hiJ
  · exact (hx i).2 hiJ ▸ ha i

/-- **Lemma 3.** If `C` has directed generics, a product of nonempty sets with the `C`-image
property has the `C`-image property. -/
theorem hasImageProp_pi [∀ i, TopologicalSpace (X i)] {C : ∀ Y : Type, TopologicalSpace Y → Prop}
    (hC : DirectedGenerics C)
    {A : ∀ i, Set (X i)} (hne : ∀ i, (A i).Nonempty) (hA : ∀ i, HasImageProp C (A i)) :
    HasImageProp C (pi univ A) := by
  classical
  choose a ha using hne
  have hE : ∀ J : Finset ι, HasImageProp C (boxSet A a J) := by
    intro J
    induction J using Finset.induction_on with
    | empty =>
      rw [boxSet_empty]
      intro Y _ _ f _
      exact ⟨f a, by simpa using isGen_singleton (f a)⟩
    | insert j J hj ih =>
      rw [boxSet_insert A hj]
      exact hasImageProp_image2_update ih j (hA j)
  intro Y _ hY f hf
  choose w hw using fun J => hE J Y hY f hf
  obtain ⟨z, hz⟩ := hC Y hY (range w) (range_nonempty w) (by
    rintro _ ⟨J, rfl⟩ _ ⟨K, rfl⟩
    exact ⟨w (J ∪ K), mem_range_self _,
      (hw J).mem_closure_of_subset (hw (J ∪ K))
        (image_mono (boxSet_mono A ha Finset.subset_union_left)),
      (hw K).mem_closure_of_subset (hw (J ∪ K))
        (image_mono (boxSet_mono A ha Finset.subset_union_right))⟩)
  refine ⟨z, fun V hV => ?_⟩
  rw [hz V hV]
  constructor
  · rintro ⟨_, ⟨J, rfl⟩, hJ⟩
    exact ((hw J V hV).1 hJ).mono
      (inter_subset_inter_left V (image_mono (boxSet_subset_pi A ha J)))
  · rintro ⟨_, ⟨x, hx, rfl⟩, hxV⟩
    obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 (hV.preimage hf) x hxV
    let y : ∀ i, X i := fun i => if i ∈ I then x i else a i
    have hyE : y ∈ boxSet A a I := fun i => by
      by_cases hi : i ∈ I
      · simpa [y, hi] using hx i (mem_univ i)
      · simp [y, hi]
    have hyu : y ∈ (I : Set ι).pi u := fun i hi => by
      simpa [y, Finset.mem_coe.1 hi] using (hu i hi).2
    exact ⟨w I, mem_range_self I, (hw I V hV).2 ⟨f y, mem_image_of_mem f hyE, hIu hyu⟩⟩

end Products

end TopologyByExample.OpenProblems.Solutions.GenericPoints

end
end _Consolidated_007

-- Source: LocallyMinimal/Bounded.lean
section _Consolidated_008

/-!
# Countable groups of prime exponent have no non-discrete locally minimal topology

We prove `discreteTopology_of_isLocallyMinimalGroup`: if `G` is a countable commutative group in
which `g ^ p = 1` for every `g`, with `p` prime, then every locally minimal group topology on `G`
(in the sense of `TopologyByExample.OpenProblems.IsLocallyMinimalGroup`: a Hausdorff group
topology with a neighbourhood `W` of `1` such that no strictly coarser Hausdorff group topology
keeps `W` a neighbourhood of `1`) is discrete.

This is the prime-exponent case of a theorem of D. Peng (*Countably infinite bounded abelian
groups admit no non-discrete locally minimal group topologies*, arXiv:1912.12764, preprint), which
covers every countably infinite abelian group of bounded exponent. Peng's proof passes through a
lemma of Peng, Dikranjan, He, Xiao and Xi (small closed subgroups of a locally minimal group are
minimal), the Prodanov–Stoyanov theorem (minimal abelian groups are precompact), the compactness
of the completion and the essentiality criterion for minimality. The proof formalized here does
not follow that route. It is the agents' own elementary argument, which makes explicit a
construction close to the last step of Peng's proof (the quotient of a completion by the finite
cyclic subgroup generated by a point outside the group), with everything expressed inside `G`:

1. Countability and the Hausdorff property give symmetric neighbourhoods `U k` of `1` with
   `U (k + 1) * U (k + 1) ⊆ U k`, `U 0 ⊆ W` and `⋂ U k = {1}` (`exists_shrinkingSeq`).
2. Non-discreteness gives elements `≠ 1` in every `U k`; using them and an enumeration of `G` we
   build products `s m` of ever smaller factors which are Cauchy for the sequence `U`, converge to
   no point of `G`, and all of whose powers stay in `U 1` (`ShrinkingSeq.exists_seq`).
3. The sets `V k = { g | ∃ j, g * (s m ^ j)⁻¹ ∈ U k for all large m }` (morally: the `U k`
   neighbourhood of the finite subgroup generated by `lim s`) form a group filter basis. Its
   topology is a group topology coarser than the given one; it is Hausdorff because `p` is prime
   (if `s m ^ j` converged to `g` with `p ∤ j`, then `s m` would converge to a power of `g`); `W`
   is a neighbourhood of `1` in it because `V 1 ⊆ U 1 * U 1 ⊆ W`; and it differs from the given
   topology because `s` tends to `1` in it but not in the given topology.

So the given topology is not locally minimal unless it is discrete. Not claimed as new.

Sources: Peng's preprint was read in full; the cited background (the survey of Dikranjan and
Megrelishvili in *Recent Progress in General Topology III*, and the papers of Außenhofer, Chasco,
Dikranjan and Domínguez and of Peng, Dikranjan, He, Xiao and Xi) was not consulted, since the
argument here does not use it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.LocallyMinimal

open Set Filter Topology Pointwise Function TopologyByExample.OpenProblems

/-- A *shrinking sequence* in a commutative group: symmetric sets `U k` containing `1`, with
`U (k + 1) * U (k + 1) ⊆ U k` and `⋂ k, U k = {1}`. -/
structure ShrinkingSeq (G : Type*) [CommGroup G] where
  /-- The sets of the sequence. -/
  U : ℕ → Set G
  one_mem : ∀ k, (1 : G) ∈ U k
  inv_mem : ∀ k {x : G}, x ∈ U k → x⁻¹ ∈ U k
  mul_mem : ∀ k {x y : G}, x ∈ U (k + 1) → y ∈ U (k + 1) → x * y ∈ U k
  eq_one : ∀ {x : G}, (∀ k, x ∈ U k) → x = 1

/-- A rearrangement in a commutative group: `a * b⁻¹ * (x * a⁻¹) = x * b⁻¹`. -/
theorem mul_inv_eq_aux {G : Type*} [CommGroup G] (a b x : G) :
    a * b⁻¹ * (x * a⁻¹) = x * b⁻¹ := by
  rw [← div_eq_mul_inv, ← div_eq_mul_inv, ← div_eq_mul_inv, div_mul_div_comm, mul_comm a x,
    mul_div_mul_right_eq_div]

namespace ShrinkingSeq

variable {G : Type*} [CommGroup G] (S : ShrinkingSeq G)

/-- The sets of a shrinking sequence decrease. -/
theorem succ_subset (k : ℕ) : S.U (k + 1) ⊆ S.U k := fun x hx => by
  simpa using S.mul_mem k hx (S.one_mem (k + 1))

/-- The sets of a shrinking sequence form an antitone sequence. -/
theorem antitone : Antitone S.U := antitone_nat_of_succ_le S.succ_subset

/-- Elements of `U (k + c)` have all their powers up to `2 ^ c` in `U k`. -/
theorem pow_mem : ∀ (c k : ℕ) {x : G}, x ∈ S.U (k + c) → ∀ j ≤ 2 ^ c, x ^ j ∈ S.U k
  | 0, k, x, hx, j, hj => by
    interval_cases j
    · simpa using S.one_mem k
    · simpa using hx
  | c + 1, k, x, hx, j, hj => by
    have hx' : x ∈ S.U (k + 1 + c) := by rwa [show k + 1 + c = k + (c + 1) by omega]
    have h2c : 2 ^ (c + 1) = 2 * 2 ^ c := by rw [pow_succ, mul_comm]
    have h1 := pow_mem c (k + 1) hx' (min j (2 ^ c)) (min_le_right _ _)
    have h2 := pow_mem c (k + 1) hx' (j - min j (2 ^ c)) (by omega)
    have := S.mul_mem k h1 h2
    rwa [← pow_add, Nat.add_sub_cancel' (min_le_left _ _)] at this

/-- Telescoping: if consecutive quotients of `s` lie in `U (b l + 1)` with `b` increasing by at
least one at each step, then `s (n + len) * (s n)⁻¹ ∈ U (b n)`. -/
theorem telescope (s : ℕ → G) (b : ℕ → ℕ) (hb : ∀ l, b l + 1 ≤ b (l + 1))
    (hs : ∀ l, s (l + 1) * (s l)⁻¹ ∈ S.U (b l + 1)) :
    ∀ len n, s (n + len) * (s n)⁻¹ ∈ S.U (b n)
  | 0, n => by simpa using S.one_mem (b n)
  | len + 1, n => by
    have h2 : s (n + 1 + len) * (s (n + 1))⁻¹ ∈ S.U (b n + 1) :=
      S.antitone (hb n) (telescope s b hb hs len (n + 1))
    have := S.mul_mem (b n) (hs n) h2
    rw [show n + 1 + len = n + (len + 1) by omega] at this
    rwa [mul_inv_eq_aux] at this

/-- The construction of the sequence `s`: products of ever smaller factors that avoid, at the
`i`-th step, the `i`-th term of the enumeration `e`. -/
theorem exists_seq (c : ℕ) (hnd : ∀ k, ∃ y ∈ S.U k, y ≠ 1) (e : ℕ → G) :
    ∃ (s : ℕ → G) (b : ℕ → ℕ), s 0 = 1 ∧ 1 ≤ b 0 ∧ (∀ l, b l + 1 ≤ b (l + 1)) ∧
      (∀ l, s (l + 1) * (s l)⁻¹ ∈ S.U (b l + 1 + c)) ∧
      ∀ i, e i * (s (i + 1))⁻¹ ∉ S.U (b (i + 1)) := by
  have step : ∀ (i : ℕ) (st : G × ℕ), ∃ st' : G × ℕ, st.2 + 1 ≤ st'.2 ∧
      st'.1 * st.1⁻¹ ∈ S.U (st.2 + 1 + c) ∧ e i * st'.1⁻¹ ∉ S.U st'.2 := by
    rintro i ⟨x, a⟩
    obtain ⟨y, hy, hy1⟩ := hnd (a + 1 + c)
    obtain ⟨x', hx'U, hx'⟩ : ∃ x', x' * x⁻¹ ∈ S.U (a + 1 + c) ∧ e i * x'⁻¹ ≠ 1 := by
      by_cases h : e i * x⁻¹ = 1
      · rw [mul_inv_eq_one] at h
        subst h
        refine ⟨e i * y, by simpa using hy, ?_⟩
        rw [Ne, mul_inv_eq_one]
        simpa using hy1
      · exact ⟨x, by simpa using S.one_mem _, h⟩
    obtain ⟨k, hk⟩ : ∃ k, e i * x'⁻¹ ∉ S.U k := by
      by_contra! h
      exact hx' (S.eq_one h)
    exact ⟨(x', max (a + 1) k), le_max_left _ _, hx'U,
      fun hm => hk (S.antitone (le_max_right _ _) hm)⟩
  choose f hf using step
  obtain ⟨st, hst0, hst⟩ : ∃ st : ℕ → G × ℕ, st 0 = ((1 : G), 1) ∧
      ∀ i, st (i + 1) = f i (st i) :=
    ⟨fun n => Nat.rec ((1 : G), 1) (fun i q => f i q) n, rfl, fun _ => rfl⟩
  refine ⟨fun n => (st n).1, fun n => (st n).2, by simp [hst0], by simp [hst0], fun l => ?_,
    fun l => ?_, fun i => ?_⟩
  · simp only [hst]
    exact (hf l (st l)).1
  · simp only [hst]
    exact (hf l (st l)).2.1
  · simp only [hst]
    exact (hf i (st i)).2.2

section Seq

variable {s : ℕ → G} {b : ℕ → ℕ} {c : ℕ} {e : ℕ → G}

/-- The sequence `s` converges to no point of `G`, in the sense of the sequence `U`. -/
theorem not_tendsto (he : Surjective e) (hb : ∀ l, b l + 1 ≤ b (l + 1)) (hc : 1 ≤ c)
    (hs : ∀ l, s (l + 1) * (s l)⁻¹ ∈ S.U (b l + 1 + c))
    (hd : ∀ i, e i * (s (i + 1))⁻¹ ∉ S.U (b (i + 1))) (g : G) :
    ¬ ∀ k, ∀ᶠ m in atTop, g * (s m)⁻¹ ∈ S.U k := by
  intro h
  obtain ⟨i, rfl⟩ := he g
  have htel := S.telescope s (fun l => b l + 1) (fun l => by simpa using hb l)
    (fun l => S.antitone (by omega) (hs l))
  obtain ⟨m, hm, hm'⟩ := ((h (b (i + 1) + 1)).and (eventually_ge_atTop (i + 1))).exists
  obtain ⟨len, rfl⟩ := Nat.exists_eq_add_of_le hm'
  have := S.mul_mem _ hm (htel len (i + 1))
  apply hd i
  convert this using 1
  group

/-- `s` is Cauchy for the sequence `U`. -/
theorem cauchy (hb : ∀ l, b l + 1 ≤ b (l + 1))
    (hs : ∀ l, s (l + 1) * (s l)⁻¹ ∈ S.U (b l + 1 + c)) (k : ℕ) :
    ∀ᶠ n in atTop, ∀ᶠ m in atTop, s n * (s m)⁻¹ ∈ S.U k := by
  have hbn : ∀ n, n ≤ b n := by
    intro n
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih => exact (Nat.succ_le_succ ih).trans (hb n)
  have htel := S.telescope s b hb (fun l => S.antitone (by omega) (hs l))
  filter_upwards [eventually_ge_atTop k] with n hn
  filter_upwards [eventually_ge_atTop n] with m hm
  obtain ⟨len, rfl⟩ := Nat.exists_eq_add_of_le hm
  have := S.inv_mem _ (htel len n)
  rw [mul_inv_rev, inv_inv] at this
  exact S.antitone (hn.trans (hbn n)) this

/-- All powers of all terms of `s` lie in `U 1`. -/
theorem pow_mem_one {p : ℕ} (hp : 0 < p) (hexp : ∀ g : G, g ^ p = 1) (hs0 : s 0 = 1)
    (hb0 : 1 ≤ b 0) (hb : ∀ l, b l + 1 ≤ b (l + 1))
    (hs : ∀ l, s (l + 1) * (s l)⁻¹ ∈ S.U (b l + 1 + p)) (j m : ℕ) : s m ^ j ∈ S.U 1 := by
  rw [pow_eq_pow_mod j (hexp (s m))]
  have hj : j % p ≤ 2 ^ p := ((Nat.mod_lt _ hp).trans (Nat.lt_two_pow_self)).le
  have htel := S.telescope (fun l => s l ^ (j % p)) b hb (fun l => by
    have := S.pow_mem p (b l + 1) (hs l) (j % p) hj
    rwa [mul_pow, inv_pow] at this) m 0
  simp only [zero_add, hs0, one_pow, inv_one, mul_one] at htel
  exact S.antitone hb0 htel

/-- The Hausdorff step: if `x` is, for every `k`, `U k`-close to the tail of some power of `s`,
then `x = 1`. Uses that `p` is prime. -/
theorem eq_one_of_forall {p : ℕ} (hp : p.Prime) (hexp : ∀ g : G, g ^ p = 1)
    (hnot : ∀ g : G, ¬ ∀ k, ∀ᶠ m in atTop, g * (s m)⁻¹ ∈ S.U k) (x : G)
    (hx : ∀ k, ∃ j : ℕ, ∀ᶠ m in atTop, x * (s m ^ j)⁻¹ ∈ S.U k) : x = 1 := by
  choose j hj using hx
  obtain ⟨r, hr⟩ := Finite.exists_infinite_fiber
    (fun k => (⟨j k % p, Nat.mod_lt _ hp.pos⟩ : Fin p))
  have hrinf := Set.infinite_coe_iff.mp hr
  have key : ∀ k, ∀ᶠ m in atTop, x * (s m ^ (r : ℕ))⁻¹ ∈ S.U k := by
    intro k
    obtain ⟨k', hk', hkk'⟩ := hrinf.exists_gt k
    have hk'' : j k' % p = r := by
      simp only [mem_preimage, mem_singleton_iff] at hk'
      rw [← hk']
    filter_upwards [hj k'] with m hm
    rw [pow_eq_pow_mod (j k') (hexp (s m)), hk''] at hm
    exact S.antitone hkk'.le hm
  by_cases hr0 : (r : ℕ) = 0
  · apply S.eq_one
    intro k
    obtain ⟨m, hm⟩ := (key k).exists
    simpa [hr0] using hm
  · exfalso
    have hcop : Nat.Coprime r p := by
      rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd hp]
      exact fun hd => hr0 (Nat.eq_zero_of_dvd_of_lt hd r.isLt)
    obtain ⟨r', -, hr'⟩ := Nat.exists_mul_mod_eq_one_of_coprime hcop hp.one_lt
    apply hnot (x ^ r')
    intro k
    filter_upwards [key (k + r')] with m hm
    have := S.pow_mem r' k hm r' Nat.lt_two_pow_self.le
    rwa [mul_pow, inv_pow, ← pow_mul, pow_eq_pow_mod _ (hexp (s m)), hr', pow_one] at this

end Seq

/-- The sets `V k` of the coarser topology. -/
def V (s : ℕ → G) (k : ℕ) : Set G :=
  { g | ∃ j : ℕ, ∀ᶠ m in atTop, g * (s m ^ j)⁻¹ ∈ S.U k }

/-- The sets `V k` form an antitone sequence. -/
theorem V_antitone (s : ℕ → G) : Antitone (S.V s) := fun _ _ hkl _ ⟨j, hj⟩ =>
  ⟨j, hj.mono fun _ hm => S.antitone hkl hm⟩

/-- Each `U k` is contained in `V k` (take `j = 0`). -/
theorem subset_V (s : ℕ → G) (k : ℕ) : S.U k ⊆ S.V s k := fun g hg =>
  ⟨0, Eventually.of_forall fun _ => by simpa using hg⟩

/-- The group filter basis made of the sets `V k`. -/
@[instance_reducible]
def basis (s : ℕ → G) {p : ℕ} (hp : 0 < p) (hexp : ∀ g : G, g ^ p = 1) : GroupFilterBasis G :=
  groupFilterBasisOfComm (range (S.V s)) (range_nonempty _)
    (by
      rintro _ _ ⟨k, rfl⟩ ⟨l, rfl⟩
      exact ⟨S.V s (max k l), mem_range_self _,
        subset_inter (S.V_antitone s (le_max_left _ _)) (S.V_antitone s (le_max_right _ _))⟩)
    (by
      rintro _ ⟨k, rfl⟩
      exact S.subset_V s k (S.one_mem k))
    (by
      rintro _ ⟨k, rfl⟩
      refine ⟨S.V s (k + 1), mem_range_self _, ?_⟩
      rintro _ ⟨a, ⟨j₁, h₁⟩, b, ⟨j₂, h₂⟩, rfl⟩
      refine ⟨j₁ + j₂, ?_⟩
      filter_upwards [h₁, h₂] with m h₁ h₂
      have := S.mul_mem k h₁ h₂
      rwa [pow_add, mul_inv (s m ^ j₁), mul_mul_mul_comm] )
    (by
      rintro _ ⟨k, rfl⟩
      refine ⟨S.V s k, mem_range_self _, ?_⟩
      rintro a ⟨j, hj⟩
      refine ⟨j * (p - 1), ?_⟩
      filter_upwards [hj] with m hm
      have hinv : s m ^ (j * (p - 1)) = (s m ^ j)⁻¹ := by
        refine eq_inv_of_mul_eq_one_right ?_
        rw [← pow_add]
        rw [show j + j * (p - 1) = p * j by
          rw [Nat.mul_sub, mul_one, Nat.add_sub_cancel' (Nat.le_mul_of_pos_right j hp),
            mul_comm], pow_mul, hexp, one_pow]
      have := S.inv_mem k hm
      rw [mul_inv, inv_inv] at this
      rwa [hinv, inv_inv])

section BasisTopology

variable {s : ℕ → G} {p : ℕ} (hp : 0 < p) (hexp : ∀ g : G, g ^ p = 1)
include hp hexp

/-- The topology of `basis` is Hausdorff when `p` is prime and `s` converges to no point. -/
theorem t2Space_basis (hpr : p.Prime)
    (hnot : ∀ g : G, ¬ ∀ k, ∀ᶠ m in atTop, g * (s m)⁻¹ ∈ S.U k) :
    @T2Space G (S.basis s hp hexp).topology := by
  let := (S.basis s hp hexp).topology
  have := (S.basis s hp hexp).isTopologicalGroup
  rw [IsTopologicalGroup.t2Space_iff_one_closed, ← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  have hx' : x⁻¹ ≠ 1 := inv_ne_one.2 hx
  obtain ⟨k, hk⟩ : ∃ k, x⁻¹ ∉ S.V s k := by
    by_contra! h
    exact hx' (S.eq_one_of_forall hpr hexp hnot _ h)
  rw [((S.basis s hp hexp).nhds_hasBasis x).mem_iff]
  refine ⟨S.V s k, mem_range_self k, ?_⟩
  rintro _ ⟨y, hy, rfl⟩ h1
  apply hk
  have : x * y = 1 := by simpa using h1
  rwa [eq_inv_of_mul_eq_one_right this] at hy

/-- The sequence `s` tends to `1` in the topology of `basis`. -/
theorem tendsto_basis {b : ℕ → ℕ} {c : ℕ} (hb : ∀ l, b l + 1 ≤ b (l + 1))
    (hs : ∀ l, s (l + 1) * (s l)⁻¹ ∈ S.U (b l + 1 + c)) :
    Tendsto s atTop (@nhds G (S.basis s hp hexp).topology 1) := by
  rw [(S.basis s hp hexp).nhds_one_hasBasis.tendsto_right_iff]
  rintro _ ⟨k, rfl⟩
  filter_upwards [S.cauchy hb hs k] with n hn
  exact ⟨1, by simpa using hn⟩

end BasisTopology

end ShrinkingSeq

/-- In a countable Hausdorff topological commutative group, every neighbourhood `W` of `1`
contains the first set of a shrinking sequence of neighbourhoods of `1`. -/
theorem exists_shrinkingSeq {G : Type*} [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T1Space G] [Countable G] {W : Set G} (hW : W ∈ 𝓝 (1 : G)) :
    ∃ S : ShrinkingSeq G, S.U 0 ⊆ W ∧ ∀ k, S.U k ∈ 𝓝 (1 : G) := by
  obtain ⟨e, he⟩ := exists_surjective_nat G
  have step : ∀ (A : Set G) (z : G), ∃ B : Set G, (A ∈ 𝓝 (1 : G) → B ∈ 𝓝 (1 : G)) ∧
      (∀ x ∈ B, x⁻¹ ∈ B) ∧ (∀ x ∈ B, ∀ y ∈ B, x * y ∈ A) ∧ (z ≠ 1 → z ∉ B) := by
    intro A z
    by_cases hA : A ∈ 𝓝 (1 : G)
    · obtain ⟨V, hVo, hV1, hVV⟩ := exists_open_nhds_one_mul_subset hA
      have hB0n : V ∩ ({z}ᶜ ∪ {1}) ∈ 𝓝 (1 : G) := by
        refine inter_mem (hVo.mem_nhds hV1) ?_
        by_cases hz : z = 1
        · subst hz
          simp
        · exact mem_of_superset (isOpen_compl_singleton.mem_nhds (Ne.symm hz))
            subset_union_left
      refine ⟨(V ∩ ({z}ᶜ ∪ {1})) ∩ (V ∩ ({z}ᶜ ∪ {1}))⁻¹,
        fun _ => inter_mem hB0n (inv_mem_nhds_one G hB0n), ?_, ?_, ?_⟩
      · rintro x ⟨h1, h2⟩
        exact ⟨h2, by simpa using h1⟩
      · rintro x ⟨⟨hx, -⟩, -⟩ y ⟨⟨hy, -⟩, -⟩
        exact hVV (mul_mem_mul hx hy)
      · rintro hz ⟨⟨-, hz'⟩, -⟩
        simp [hz] at hz'
    · exact ⟨∅, fun h => absurd h hA, by simp, by simp, by simp⟩
  choose f hf1 hf2 hf3 hf4 using step
  obtain ⟨U, hU0, hU⟩ : ∃ U : ℕ → Set G, U 0 = W ∩ W⁻¹ ∧ ∀ k, U (k + 1) = f (U k) (e k) :=
    ⟨fun n => Nat.rec (W ∩ W⁻¹) (fun k A => f A (e k)) n, rfl, fun _ => rfl⟩
  have hUn : ∀ k, U k ∈ 𝓝 (1 : G) := by
    intro k
    induction k with
    | zero =>
      rw [hU0]
      exact inter_mem hW (inv_mem_nhds_one G hW)
    | succ k ih =>
      rw [hU]
      exact hf1 _ _ ih
  refine ⟨⟨U, fun k => mem_of_mem_nhds (hUn k), ?_, ?_, ?_⟩, hU0 ▸ inter_subset_left, hUn⟩
  · intro k x hx
    cases k with
    | zero =>
      rw [hU0] at hx ⊢
      exact ⟨hx.2, by simpa using hx.1⟩
    | succ k =>
      rw [hU] at hx ⊢
      exact hf2 _ _ x hx
  · intro k x y hx hy
    rw [hU] at hx hy
    exact hf3 _ _ x hx y hy
  · intro x hx
    by_contra hx1
    obtain ⟨k, rfl⟩ := he x
    exact hf4 _ _ hx1 (by rw [← hU]; exact hx (k + 1))

/-- **Main theorem.** A countable commutative group of prime exponent `p` carries no
non-discrete locally minimal group topology. -/
theorem discreteTopology_of_isLocallyMinimalGroup {G : Type*} [CommGroup G]
    [t : TopologicalSpace G] [Countable G] {p : ℕ} (hp : p.Prime) (hexp : ∀ g : G, g ^ p = 1)
    (h : IsLocallyMinimalGroup G) : DiscreteTopology G := by
  obtain ⟨hTG, hT2, W, hW, hmin⟩ := h
  by_contra hnd
  have hnd' : ∀ A ∈ 𝓝 (1 : G), ∃ y ∈ A, y ≠ 1 := by
    intro A hA
    by_contra! hA'
    apply hnd
    apply discreteTopology_of_isOpen_singleton_one
    obtain ⟨O, hOA, hO, h1O⟩ := mem_nhds_iff.1 hA
    convert hO
    exact Subset.antisymm (singleton_subset_iff.2 h1O)
      (fun y hy => mem_singleton_iff.2 (hA' y (hOA hy)))
  obtain ⟨S, hS0, hSn⟩ := exists_shrinkingSeq hW
  obtain ⟨e, he⟩ := exists_surjective_nat G
  obtain ⟨s, b, hs0, hb0, hb, hs, hd⟩ := S.exists_seq p (fun k => hnd' _ (hSn k)) e
  have hnot := S.not_tendsto he hb hp.one_lt.le hs hd
  have h1 : @T2Space G (S.basis s hp.pos hexp).topology := S.t2Space_basis hp.pos hexp hp hnot
  have h2 : t ≤ (S.basis s hp.pos hexp).topology := by
    rw [le_iff_nhds]
    intro x
    rw [(S.basis s hp.pos hexp).nhds_eq, ← map_mul_left_nhds_one x]
    refine map_mono ?_
    rw [(S.basis s hp.pos hexp).toFilterBasis.hasBasis.ge_iff]
    rintro _ ⟨k, rfl⟩
    exact mem_of_superset (hSn k) (S.subset_V s k)
  have h3 : W ∈ @nhds G (S.basis s hp.pos hexp).topology 1 := by
    refine mem_of_superset ((S.basis s hp.pos hexp).mem_nhds_one
      (mem_range_self 1 : S.V s 1 ∈ range (S.V s))) ?_
    rintro g ⟨j, hj⟩
    obtain ⟨m, hm⟩ := hj.exists
    have := S.mul_mem 0 hm (S.pow_mem_one hp.pos hexp hs0 hb0 hb hs j m)
    rw [inv_mul_cancel_right] at this
    exact hS0 this
  have heq := hmin _ (S.basis s hp.pos hexp).isTopologicalGroup h1 h2 h3
  have htend := S.tendsto_basis hp.pos hexp hb hs
  apply hnot 1
  intro k
  have hk : S.U k ∈ @nhds G (S.basis s hp.pos hexp).topology 1 := by rw [heq]; exact hSn k
  filter_upwards [htend hk] with m hm
  simpa using S.inv_mem k hm

end TopologyByExample.OpenProblems.Solutions.LocallyMinimal

end
end _Consolidated_008

-- Source: MonotoneNormality/Basic.lean
section _Consolidated_009

/-!
# Monotone normality of ordered spaces and of their closed images

Two classical results of Heath, Lutzer and Zenor (R. W. Heath, D. J. Lutzer, P. L. Zenor,
*Monotonically normal spaces*, Trans. Amer. Math. Soc. 178 (1973), 481–493; cited here for the
statements, the paper itself was not consulted), for the definition
`TopologyByExample.OpenProblems.IsMonotonicallyNormal`:

* `TopologyByExample.OpenProblems.isMonotonicallyNormal_of_orderTopology`: every linearly
  ordered topological space is monotonically normal;
* `TopologyByExample.OpenProblems.IsMonotonicallyNormal.of_isClosedMap`: the image of a
  monotonically normal space under a continuous closed surjection onto a `T₁` space is
  monotonically normal.

We also record `TopologyByExample.OpenProblems.IsMonotonicallyNormal.exists_subset`: the
operator may be taken with `H x U ⊆ U`, so the definition (which omits that clause) agrees with
the usual one.

The proofs are our own. For the first, fix an auxiliary well-order `≺` of the space. Given a point
`x` of an open set `U`, let `C` be the order-convex component of `U` containing `x`, and let `r`
(respectively `l`) be the `≺`-least point of `C` above `x` (respectively below `x`), when there is
one. The operator sends `(x, U)` to the part of `C` strictly between `l` and `r`. If the values at
`(x, U)` and `(y, V)` meet with `x < y`, `x ∉ V` and `y ∉ U`, then `l` (for `(y, V)`) and `r` (for
`(x, U)`) both lie strictly between `x` and `y`, each lies in the other's candidate set, so they
are equal by `≺`-minimality; but the common point lies strictly between them, a contradiction.

For the second, the operator at `(y, V)` is the complement of the image of the complement of the
union of the values of the operator of the domain at the points of the fibre over `y`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.MonotoneNormality

open Set

section Order

variable {X : Type*}

/-- The least element of a nonempty set for the auxiliary well-order `WellOrderingRel`. -/
noncomputable def wellMin (S : Set X) (h : S.Nonempty) : X :=
  (WellOrderingRel.isWellOrder (α := X)).wf.min S h

/-- `wellMin S h` belongs to `S`. -/
lemma wellMin_mem (S : Set X) (h : S.Nonempty) : wellMin S h ∈ S :=
  WellFounded.min_mem _ _ _

/-- No element of `S` is `WellOrderingRel`-below `wellMin S h`. -/
lemma not_wellOrderingRel_wellMin (S : Set X) (h : S.Nonempty) {a : X} (ha : a ∈ S) :
    ¬ WellOrderingRel a (wellMin S h) :=
  WellFounded.not_lt_min _ _ ha

/-- Two elements, each in the set whose `WellOrderingRel`-minimum is the other, coincide. -/
lemma wellMin_eq_wellMin {S T : Set X} (hS : S.Nonempty) (hT : T.Nonempty)
    (h₁ : wellMin S hS ∈ T) (h₂ : wellMin T hT ∈ S) : wellMin S hS = wellMin T hT := by
  rcases trichotomous_of (WellOrderingRel (α := X)) (wellMin S hS) (wellMin T hT) with h | h | h
  · exact absurd h (not_wellOrderingRel_wellMin T hT h₁)
  · exact h
  · exact absurd h (not_wellOrderingRel_wellMin S hS h₂)

variable [LinearOrder X]

/-- The part of the order-convex component `ordConnectedComponent U x` above `x`. -/
def ordRight (x : X) (U : Set X) : Set X := ordConnectedComponent U x ∩ Ioi x

/-- The part of the order-convex component `ordConnectedComponent U x` below `x`. -/
def ordLeft (x : X) (U : Set X) : Set X := ordConnectedComponent U x ∩ Iio x

open Classical in
/-- The monotone normality operator of a linearly ordered space: the points of the order-convex
component of `U` containing `x` that lie strictly between the `WellOrderingRel`-least points of
that component on either side of `x`. -/
noncomputable def lotsMN (x : X) (U : Set X) : Set X :=
  ordConnectedComponent U x ∩
    (if h : (ordRight x U).Nonempty then Iio (wellMin _ h) else univ) ∩
    (if h : (ordLeft x U).Nonempty then Ioi (wellMin _ h) else univ)

/-- Points of `lotsMN x U` lie below the least point on the right, when it exists. -/
lemma lt_of_mem_lotsMN_right {x z : X} {U : Set X} (hz : z ∈ lotsMN x U)
    (h : (ordRight x U).Nonempty) : z < wellMin _ h := by
  have := hz.1.2
  simpa only [h, ↓reduceDIte, mem_Iio, mem_Ioi] using this

/-- Points of `lotsMN x U` lie above the least point on the left, when it exists. -/
lemma lt_of_mem_lotsMN_left {x z : X} {U : Set X} (hz : z ∈ lotsMN x U)
    (h : (ordLeft x U).Nonempty) : wellMin _ h < z := by
  have := hz.2
  simpa only [h, ↓reduceDIte, mem_Iio, mem_Ioi] using this

/-- `x ∈ lotsMN x U` whenever `x ∈ U`. -/
lemma mem_lotsMN_self {x : X} {U : Set X} (hx : x ∈ U) : x ∈ lotsMN x U := by
  refine ⟨⟨self_mem_ordConnectedComponent.2 hx, ?_⟩, ?_⟩
  · split_ifs with h
    · exact (wellMin_mem _ h).2
    · trivial
  · split_ifs with h
    · exact (wellMin_mem _ h).2
    · trivial

variable [TopologicalSpace X] [OrderTopology X]

/-- In an order topology, order-convex components of open sets are open. -/
lemma isOpen_ordConnectedComponent {U : Set X} (hU : IsOpen U) (x : X) :
    IsOpen (ordConnectedComponent U x) := by
  refine isOpen_iff_mem_nhds.2 fun z hz => ?_
  rw [ordConnectedComponent_eq (mem_ordConnectedComponent.1 hz)]
  exact ordConnectedComponent_mem_nhds.2
    (hU.mem_nhds (mem_ordConnectedComponent.1 hz right_mem_uIcc))

/-- `lotsMN x U` is open when `U` is open. -/
lemma isOpen_lotsMN {U : Set X} (hU : IsOpen U) (x : X) : IsOpen (lotsMN x U) := by
  refine ((isOpen_ordConnectedComponent hU x).inter ?_).inter ?_
  · split_ifs
    · exact isOpen_Iio
    · exact isOpen_univ
  · split_ifs
    · exact isOpen_Ioi
    · exact isOpen_univ

omit [TopologicalSpace X] [OrderTopology X] in
/-- The key separation property of `lotsMN`, in the case `x < y`. -/
lemma lotsMN_key {x y z : X} {U V : Set X} (hxy : x < y) (hzU : z ∈ lotsMN x U)
    (hzV : z ∈ lotsMN y V) (hxV : x ∉ V) (hyU : y ∉ U) : False := by
  have hCU : uIcc x z ⊆ U := mem_ordConnectedComponent.1 hzU.1.1
  have hCV : uIcc y z ⊆ V := mem_ordConnectedComponent.1 hzV.1.1
  have hzy : z < y := by
    by_contra h
    exact hyU (hCU (Icc_subset_uIcc ⟨hxy.le, not_lt.1 h⟩))
  have hxz : x < z := by
    by_contra h
    exact hxV (hCV (Icc_subset_uIcc' ⟨not_lt.1 h, hxy.le⟩))
  have hR : (ordRight x U).Nonempty := ⟨z, hzU.1.1, hxz⟩
  have hL : (ordLeft y V).Nonempty := ⟨z, hzV.1.1, hzy⟩
  set r := wellMin _ hR with hr
  set l := wellMin _ hL with hl
  have hzr : z < r := lt_of_mem_lotsMN_right hzU hR
  have hlz : l < z := lt_of_mem_lotsMN_left hzV hL
  have hrR : r ∈ ordRight x U := wellMin_mem _ hR
  have hlL : l ∈ ordLeft y V := wellMin_mem _ hL
  have hrU : uIcc x r ⊆ U := mem_ordConnectedComponent.1 hrR.1
  have hlV : uIcc y l ⊆ V := mem_ordConnectedComponent.1 hlL.1
  have hxl : x < l := by
    by_contra h
    exact hxV (hlV (Icc_subset_uIcc' ⟨not_lt.1 h, hxy.le⟩))
  have hry : r < y := by
    by_contra h
    exact hyU (hrU (Icc_subset_uIcc ⟨hxy.le, not_lt.1 h⟩))
  have hlR : l ∈ ordRight x U := by
    refine ⟨mem_ordConnectedComponent.2 ?_, hxl⟩
    rw [uIcc_of_le hxl.le]
    exact (Icc_subset_Icc_right (hlz.trans hzr).le).trans (by
      rw [← uIcc_of_le (hxz.trans hzr).le]; exact hrU)
  have hrL : r ∈ ordLeft y V := by
    refine ⟨mem_ordConnectedComponent.2 ?_, hry⟩
    rw [uIcc_of_ge hry.le]
    exact (Icc_subset_Icc_left (hlz.trans hzr).le).trans (by
      rw [← uIcc_of_ge (hlz.trans hzy).le]; exact hlV)
  have : r = l := wellMin_eq_wellMin hR hL hrL hlR
  exact lt_irrefl z (hzr.trans_le (this.le.trans hlz.le))

end Order

end TopologyByExample.MonotoneNormality

namespace TopologyByExample.OpenProblems

open Set TopologyByExample.MonotoneNormality

/-- A monotone normality operator can be chosen with `H x U ⊆ U`, so
`TopologyByExample.OpenProblems.IsMonotonicallyNormal` agrees with the usual definition. -/
theorem IsMonotonicallyNormal.exists_subset {X : Type*} [TopologicalSpace X]
    (hX : IsMonotonicallyNormal X) : ∃ H : X → Set X → Set X,
      (∀ x U, IsOpen U → x ∈ U → IsOpen (H x U) ∧ x ∈ H x U ∧ H x U ⊆ U) ∧
      (∀ x y U V, IsOpen U → x ∈ U → IsOpen V → y ∈ V →
        (H x U ∩ H y V).Nonempty → x ∈ V ∨ y ∈ U) := by
  obtain ⟨-, H, hH, hsep⟩ := hX
  refine ⟨fun x U => H x U ∩ U, fun x U hU hx => ⟨(hH x U hU hx).1.inter hU,
    ⟨(hH x U hU hx).2, hx⟩, inter_subset_right⟩, fun x y U V hU hx hV hy ⟨z, hz, hz'⟩ => ?_⟩
  exact hsep x y U V hU hx hV hy ⟨z, hz.1, hz'.1⟩

/-- Every linearly ordered topological space is monotonically normal (Heath–Lutzer–Zenor). -/
theorem isMonotonicallyNormal_of_orderTopology (X : Type*) [TopologicalSpace X] [LinearOrder X]
    [OrderTopology X] : IsMonotonicallyNormal X := by
  refine ⟨inferInstance, lotsMN, fun x U hU hx => ⟨isOpen_lotsMN hU x, mem_lotsMN_self hx⟩, ?_⟩
  rintro x y U V - hx - hy ⟨z, hzU, hzV⟩
  by_contra h
  push Not at h
  rcases lt_trichotomy x y with hxy | rfl | hxy
  · exact lotsMN_key hxy hzU hzV h.1 h.2
  · exact h.2 hx
  · exact lotsMN_key hxy hzV hzU h.2 h.1

/-- The image of a monotonically normal space under a continuous closed surjection onto a `T₁`
space is monotonically normal (Heath–Lutzer–Zenor). -/
theorem IsMonotonicallyNormal.of_isClosedMap {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [T1Space Y] (hX : IsMonotonicallyNormal X) (f : X → Y)
    (hf : Continuous f) (hc : IsClosedMap f) (hs : Function.Surjective f) :
    IsMonotonicallyNormal Y := by
  obtain ⟨-, H, hH, hHsep⟩ := hX
  let W : Y → Set Y → Set X := fun y V => ⋃ x ∈ f ⁻¹' {y}, H x (f ⁻¹' V)
  have hW : ∀ y V, IsOpen V → y ∈ V → IsOpen (W y V) := fun y V hV hy =>
    isOpen_biUnion fun x hx => (hH x _ (hV.preimage hf)
      (show f x ∈ V from (mem_singleton_iff.1 hx) ▸ hy)).1
  have hmemW : ∀ {y V x0}, f x0 ∉ f '' (W y V)ᶜ → ∃ x, f x = y ∧ x0 ∈ H x (f ⁻¹' V) := by
    intro y V x0 h
    have hx0 : x0 ∈ W y V := by
      by_contra h'
      exact h ⟨x0, h', rfl⟩
    obtain ⟨x, hx, hx0⟩ := mem_iUnion₂.1 hx0
    exact ⟨x, hx, hx0⟩
  refine ⟨inferInstance, fun y V => (f '' (W y V)ᶜ)ᶜ, fun y V hV hy => ⟨?_, ?_⟩, ?_⟩
  · exact (hc _ (hW y V hV hy).isClosed_compl).isOpen_compl
  · rintro ⟨x, hx, rfl⟩
    exact hx (mem_iUnion₂.2 ⟨x, rfl, (hH x _ (hV.preimage hf) hy).2⟩)
  · rintro y y' V V' hV hy hV' hy' ⟨z, hz, hz'⟩
    obtain ⟨x0, rfl⟩ := hs z
    obtain ⟨x, rfl, hx⟩ := hmemW hz
    obtain ⟨x', rfl, hx'⟩ := hmemW hz'
    exact hHsep x x' _ _ (hV.preimage hf) hy (hV'.preimage hf) hy' ⟨x0, hx, hx'⟩

end TopologyByExample.OpenProblems

end
end _Consolidated_009

-- Source: Moscow/CompactSubgroup.lean
section _Consolidated_010

/-!
# Compact subgroups of countable character in paratopological groups

This file is a step towards the statement that a Tychonoff paratopological group containing a
nonempty compact set of countable character is a Moscow space (Open Problem 6.4.8 of
Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*). The problem was
recorded as resolved by L.-H. Xie and H.-C. Zhang (Topology Appl. 231 (2017), Corollary 4.9);
that paper was not obtained. The argument below is the agents' own, simplifying an unverified
outline written by OpenAI Codex; the Ellis-type facts about compact subsemigroups are standard.
Nothing here is claimed as new.

## Main results

* `inv_mem_of_isCompact_subsemigroup`: a compact subsemigroup of a Hausdorff paratopological
  group is closed under inverses (an idempotent in the closure of the powers of `x` must be `1`).
* `continuousOn_inv_of_isCompact_subsemigroup`: inversion is continuous on such a set (its graph
  is closed and the set is compact).
* `exists_compact_subgroup_nhds_basis`: in a regular Hausdorff paratopological group, if a
  nonempty compact set `C` has a countable base of open neighbourhoods, then there is a compact
  subgroup `H`, a topological group in the subspace topology, which also has a countable base of
  open neighbourhoods.

## Proof of the last statement

Translate so that `1 ∈ C`. Choose open neighbourhoods `Uₙ` of `1` with `closure U₀ ⊆ O₀`,
`closure Uₙ₊₁ ⊆ Uₙ ∩ Oₙ₊₁` and `Uₙ₊₁ Uₙ₊₁ ⊆ Uₙ`. Then `H = ⋂ Uₙ` is closed, contained in `C`
(since `⋂ Oₙ = C`), contains `1` and is a subsemigroup, hence a compact subgroup. If an open
`W ⊇ H` contained no `Uₙ`, the closed sets `Wᶜ ∩ closure Uₙ ∩ C` would all be nonempty (using
the base `Oₙ` of `C`), and by compactness they would have a common point, which lies in `H`
but not in `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.Moscow

open TopologyByExample.OpenProblems

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- A compact subsemigroup of a Hausdorff paratopological group is closed under inverses. -/
theorem inv_mem_of_isCompact_subsemigroup [T2Space G] (hG : IsParatopologicalGroup G)
    {K : Set G} (hK : IsCompact K) (hmul : ∀ x ∈ K, ∀ y ∈ K, x * y ∈ K) {x : G} (hx : x ∈ K) :
    x⁻¹ ∈ K := by
  have : ContinuousMul G := ⟨hG⟩
  have hpow : ∀ n : ℕ, x ^ (n + 1) ∈ K := by
    intro n
    induction n with
    | zero => simpa using hx
    | succ n ih => rw [pow_succ]; exact hmul _ ih _ hx
  set S : Set G := range (fun n : ℕ => x ^ (n + 2)) with hS
  have hSK : closure S ⊆ K := by
    refine closure_minimal ?_ hK.isClosed
    rintro _ ⟨n, rfl⟩
    exact hpow (n + 1)
  have hsemi : ∀ a ∈ closure S, ∀ b ∈ closure S, a * b ∈ closure S := by
    intro a ha b hb
    refine map_mem_closure₂ (f := fun a b : G => a * b) continuous_mul ha hb ?_
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨m + n + 2, by rw [← pow_add]; ring_nf⟩
  obtain ⟨m, hm, hmm⟩ := exists_idempotent_in_compact_subsemigroup
    (fun r => continuous_mul_const r) (closure S)
    ⟨x ^ 2, subset_closure ⟨0, rfl⟩⟩ (hK.of_isClosed_subset isClosed_closure hSK) hsemi
  have hm1 : m = 1 := mul_left_cancel (hmm.trans (mul_one m).symm)
  subst hm1
  have : x⁻¹ * 1 ∈ closure K :=
    map_mem_closure (continuous_const.mul continuous_id) hm (by
      rintro _ ⟨n, rfl⟩
      have : x⁻¹ * x ^ (n + 2) = x ^ (n + 1) := by
        rw [pow_succ' x (n + 1), inv_mul_cancel_left]
      simpa [this] using hpow n)
  simpa [hK.isClosed.closure_eq] using this

/-- A nonempty compact subsemigroup of a Hausdorff paratopological group contains `1`. -/
theorem one_mem_of_isCompact_subsemigroup [T2Space G] (hG : IsParatopologicalGroup G)
    {K : Set G} (hK : IsCompact K) (hmul : ∀ x ∈ K, ∀ y ∈ K, x * y ∈ K) (hne : K.Nonempty) :
    (1 : G) ∈ K := by
  obtain ⟨x, hx⟩ := hne
  simpa using hmul x hx _ (inv_mem_of_isCompact_subsemigroup hG hK hmul hx)

/-- Inversion is continuous on a compact subsemigroup of a Hausdorff paratopological group. -/
theorem continuousOn_inv_of_isCompact_subsemigroup [T2Space G] (hG : IsParatopologicalGroup G)
    {K : Set G} (hK : IsCompact K) (hmul : ∀ x ∈ K, ∀ y ∈ K, x * y ∈ K) :
    ContinuousOn (fun x : G => x⁻¹) K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let g : K → K := fun x => ⟨(x : G)⁻¹, inv_mem_of_isCompact_subsemigroup hG hK hmul x.property⟩
  have hgraph : g.graph = {p : K × K | (p.2 : G) * p.1 = 1} := by
    ext p
    simp only [Function.graph, Set.mem_ofPred_eq, g]
    rw [← eq_inv_iff_mul_eq_one, Subtype.ext_iff, eq_comm]
  have hg : Continuous g := by
    apply continuous_of_isClosed_graph
    rw [hgraph]
    exact isClosed_eq (hG.comp ((continuous_subtypeVal.comp continuous_snd).prodMk
      (continuous_subtypeVal.comp continuous_fst))) continuous_const
  exact continuousOn_iff_continuous_domRestrict.2 (continuous_subtypeVal.comp hg)

/-- In a regular paratopological group, every neighbourhood `V` of `1` contains the closure of
an open neighbourhood `U` of `1` with `U U ⊆ V`. -/
theorem exists_open_one_closure_mul_subset [RegularSpace G] (hG : IsParatopologicalGroup G)
    {V : Set G} (hV : V ∈ 𝓝 (1 : G)) :
    ∃ U : Set G, IsOpen U ∧ (1 : G) ∈ U ∧ closure U ⊆ V ∧ ∀ a ∈ U, ∀ b ∈ U, a * b ∈ V := by
  have hc : Tendsto (fun p : G × G => p.1 * p.2) (𝓝 ((1 : G), (1 : G))) (𝓝 1) := by
    simpa using hG.tendsto ((1 : G), (1 : G))
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 (hc hV)
  obtain ⟨t, ht, htc, htsub⟩ := exists_mem_nhds_isClosed_subset (inter_mem hu (inter_mem hv hV))
  refine ⟨interior t, isOpen_interior, mem_interior_iff_mem_nhds.2 ht, ?_, ?_⟩
  · exact (closure_minimal interior_subset htc).trans (fun y hy => (htsub hy).2.2)
  · intro a ha b hb
    exact huv (mk_mem_prod (htsub (interior_subset ha)).1 (htsub (interior_subset hb)).2.1)

/-- The recursive choice of neighbourhoods of `1` used in `exists_compact_subgroup_nhds_basis`. -/
theorem exists_nhds_one_seq [RegularSpace G] (hG : IsParatopologicalGroup G)
    {O : ℕ → Set G} (hO : ∀ n, O n ∈ 𝓝 (1 : G)) :
    ∃ U : ℕ → Set G, (∀ n, IsOpen (U n) ∧ (1 : G) ∈ U n) ∧ closure (U 0) ⊆ O 0 ∧
      ∀ n, closure (U (n + 1)) ⊆ U n ∩ O (n + 1) ∧
        ∀ a ∈ U (n + 1), ∀ b ∈ U (n + 1), a * b ∈ U n := by
  choose! f hf using fun V : Set G => fun hV : V ∈ 𝓝 (1 : G) =>
    exists_open_one_closure_mul_subset hG hV
  let U : ℕ → Set G := fun n => Nat.rec (f (O 0)) (fun n V => f (V ∩ O (n + 1))) n
  have hU0 : U 0 = f (O 0) := rfl
  have hUs : ∀ n, U (n + 1) = f (U n ∩ O (n + 1)) := fun _ => rfl
  have hopen : ∀ n, IsOpen (U n) ∧ (1 : G) ∈ U n := by
    intro n
    induction n with
    | zero => exact ⟨(hf _ (hO 0)).1, (hf _ (hO 0)).2.1⟩
    | succ n ih =>
      have h := hf _ (inter_mem (ih.1.mem_nhds ih.2) (hO (n + 1)))
      rw [hUs]
      exact ⟨h.1, h.2.1⟩
  refine ⟨U, hopen, hU0 ▸ (hf _ (hO 0)).2.2.1, fun n => ?_⟩
  have h := hf _ (inter_mem ((hopen n).1.mem_nhds (hopen n).2) (hO (n + 1)))
  rw [hUs]
  exact ⟨h.2.2.1, fun a ha b hb => (h.2.2.2 a ha b hb).1⟩

/-- `exists_compact_subgroup_nhds_basis` in the case `1 ∈ C`. -/
theorem exists_compact_subgroup_nhds_basis_of_one_mem [T3Space G]
    (hG : IsParatopologicalGroup G) {C : Set G} {O : ℕ → Set G} (hC : IsCompact C)
    (h1 : (1 : G) ∈ C) (hO : ∀ n, IsOpen (O n) ∧ C ⊆ O n)
    (hbase : ∀ W, IsOpen W → C ⊆ W → ∃ n, O n ⊆ W) :
    ∃ (H : Subgroup G) (B : ℕ → Set G), IsCompact (H : Set G) ∧ IsTopologicalGroup H ∧
      (∀ n, IsOpen (B n) ∧ (H : Set G) ⊆ B n) ∧
      ∀ W, IsOpen W → (H : Set G) ⊆ W → ∃ n, B n ⊆ W := by
  obtain ⟨U, hU, hU0, hUs⟩ :=
    exists_nhds_one_seq hG (fun n => (hO n).1.mem_nhds ((hO n).2 h1))
  have hUO : ∀ n, U n ⊆ O n := by
    intro n
    cases n with
    | zero => exact subset_closure.trans hU0
    | succ n => exact subset_closure.trans ((hUs n).1.trans inter_subset_right)
  have hsucc : ∀ n, U (n + 1) ⊆ U n :=
    fun n => subset_closure.trans ((hUs n).1.trans inter_subset_left)
  have hanti : Antitone U := antitone_nat_of_succ_le hsucc
  set K : Set G := ⋂ n, U n with hKdef
  have hKcl : IsClosed K := by
    refine isClosed_of_closure_subset fun y hy => mem_iInter.2 fun n => ?_
    exact (hUs n).1 (closure_mono (iInter_subset U (n + 1)) hy) |>.1
  have hKC : K ⊆ C := by
    intro y hy
    by_contra hyC
    obtain ⟨n, hn⟩ := hbase {y}ᶜ isOpen_compl_singleton
      (fun z hz hzy => hyC (hzy ▸ hz))
    exact hn (hUO n (mem_iInter.1 hy n)) rfl
  have hKc : IsCompact K := hC.of_isClosed_subset hKcl hKC
  have hK1 : (1 : G) ∈ K := mem_iInter.2 fun n => (hU n).2
  have hKmul : ∀ x ∈ K, ∀ y ∈ K, x * y ∈ K := fun x hx y hy =>
    mem_iInter.2 fun n => (hUs n).2 x (mem_iInter.1 hx _) y (mem_iInter.1 hy _)
  let H : Subgroup G :=
    { carrier := K
      mul_mem' := fun hx hy => hKmul _ hx _ hy
      one_mem' := hK1
      inv_mem' := fun hx => inv_mem_of_isCompact_subsemigroup hG hKc hKmul hx }
  have hinv := continuousOn_inv_of_isCompact_subsemigroup hG hKc hKmul
  refine ⟨H, U, hKc, ?_, fun n => ⟨(hU n).1, iInter_subset U n⟩, ?_⟩
  · exact
      { continuous_mul := (hG.comp (continuous_subtypeVal.prodMap
          continuous_subtypeVal)).subtype_mk _
        continuous_inv := (hinv.comp_continuous continuous_subtypeVal
          (fun x => x.property)).subtype_mk _ }
  · intro W hW hKW
    by_contra hno
    push Not at hno
    let D : ℕ → Set G := fun n => Wᶜ ∩ closure (U n) ∩ C
    have hDcl : ∀ n, IsClosed (D n) :=
      fun n => (hW.isClosed_compl.inter isClosed_closure).inter hC.isClosed
    have hDne : ∀ n, (D n).Nonempty := by
      intro n
      by_contra hDn
      rw [not_nonempty_iff_eq_empty] at hDn
      have hCsub : C ⊆ (Wᶜ ∩ closure (U n))ᶜ := fun z hz hz' =>
        (eq_empty_iff_forall_notMem.1 hDn) z ⟨hz', hz⟩
      obtain ⟨m, hm⟩ := hbase _
        (hW.isClosed_compl.inter isClosed_closure).isOpen_compl hCsub
      obtain ⟨x, hxU, hxW⟩ := not_subset.1 (hno (max m n))
      exact hm (hUO m (hanti (le_max_left m n) hxU))
        ⟨hxW, subset_closure (hanti (le_max_right m n) hxU)⟩
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed D
      (fun n => inter_subset_inter_left _ (inter_subset_inter_right _
        (closure_mono (hsucc n))))
      hDne (hC.of_isClosed_subset (hDcl 0) inter_subset_right) hDcl
    · have hxK : x ∈ K := mem_iInter.2 fun n =>
        ((hUs n).1 (mem_iInter.1 hx (n + 1)).1.2).1
      exact (mem_iInter.1 hx 0).1.1 (hKW hxK)

/-- In a regular Hausdorff paratopological group, a nonempty compact set with a countable base
of open neighbourhoods yields a compact subgroup, which is a topological group in the subspace
topology and has a countable base of open neighbourhoods. -/
theorem exists_compact_subgroup_nhds_basis [T3Space G] (hG : IsParatopologicalGroup G)
    {C : Set G} {O : ℕ → Set G} (hC : IsCompact C) (hne : C.Nonempty)
    (hO : ∀ n, IsOpen (O n) ∧ C ⊆ O n) (hbase : ∀ W, IsOpen W → C ⊆ W → ∃ n, O n ⊆ W) :
    ∃ (H : Subgroup G) (B : ℕ → Set G), IsCompact (H : Set G) ∧ IsTopologicalGroup H ∧
      (∀ n, IsOpen (B n) ∧ (H : Set G) ⊆ B n) ∧
      ∀ W, IsOpen W → (H : Set G) ⊆ W → ∃ n, B n ⊆ W := by
  have : ContinuousMul G := ⟨hG⟩
  obtain ⟨c, hc⟩ := hne
  let e : G ≃ₜ G := Homeomorph.mulLeft c
  refine exists_compact_subgroup_nhds_basis_of_one_mem hG (C := e ⁻¹' C)
    (O := fun n => e ⁻¹' O n) (e.isCompact_preimage.2 hC) (by simpa [e] using hc)
    (fun n => ⟨(hO n).1.preimage e.continuous, preimage_mono (hO n).2⟩) ?_
  intro W hW hCW
  obtain ⟨n, hn⟩ := hbase (e '' W) (e.isOpenMap W hW) (fun y hy =>
    ⟨e.symm y, hCW (by simpa using hy), e.apply_symm_apply y⟩)
  exact ⟨n, (preimage_mono hn).trans (preimage_image_eq W e.injective).subset⟩

end TopologyByExample.OpenProblems.Solutions.Moscow

end
end _Consolidated_010

-- Source: Moscow/Otightness.lean
section _Consolidated_011

/-!
# Moscow property from a compact subgroup of countable character

This file contains the last step of a proof that a Tychonoff paratopological group with a
nonempty compact subset of countable character is a Moscow space (Arhangel'skii and Tkachenko,
*Topological Groups and Related Structures*, 6.4.8, second part; the paratopological case is
recorded as resolved by L.-H. Xie and H.-C. Zhang, 2017, Corollary 4.9, which was not obtained).

We assume a subgroup `H` of a regular paratopological group `G` which has a countable base
`(Bₙ)` of open neighbourhoods (of the set `H`), together with a *selection property* for `H`,
taken as the hypothesis `hsel`: for every family of subsets of `H`, each invariant under right
multiplication by the points of some `G_δ` set containing `1`, countably many members of the
family have a union whose closure contains the union of the whole family. (This is proved
separately for compact topological groups; compactness of `H`, and the continuity of inversion
on it, are used only there.)

## Proof

* `exists_open_mul_gdelta_subset`: every point `a` of an open set `U` has an open neighbourhood
  `B ⊆ U` with a `G_δ` set `L ∋ 1` such that `B L ⊆ B`. Take an open `T ∋ 1` with
  `a T T ⊆ U`, a chain `T = V₀ ⊇ V₁ ⊇ ⋯` of open neighbourhoods of `1` with `Vₙ₊₁ Vₙ₊₁ ⊆ Vₙ`,
  `L = ⋂ₙ Vₙ` (so `L L ⊆ L`) and `B = a T L`.
* `one_mem_closure_biUnion_countable`: if `1 ∈ closure (⋃ᵢ Oᵢ)` and each `Oᵢ` is invariant
  under right multiplication by a `G_δ` set `Lᵢ ∋ 1`, then `1` already lies in the closure of
  the union of countably many `Oᵢ`. For countable `D` the trace on `H` of
  `closure (⋃_{i ∈ D} Oᵢ)` is invariant under the `G_δ` set `⋂_{i ∈ D} Lᵢ`; the selection
  property gives countably many `D` whose union `D*` works for all `D` at once. Every closed
  neighbourhood `C` of `1` meets the trace for some countable `D`: picking `iₙ` with
  `O_{iₙ} ∩ C ∩ Bₙ ≠ ∅`, the closure of `E = (⋃ₙ O_{iₙ}) ∩ C` must meet `H`, for otherwise its
  complement is an open set containing `H`, hence some `Bₙ`.
* `isMoscowSpace_of_compactSubgroup`: after a left translation, `1 ∈ closure U`. Apply the
  previous step to the neighbourhoods of the first step, indexed by the points of `U`, and take
  `P = ⋂_{a ∈ J} Lₐ`: then `S P ⊆ S` for `S = ⋃_{a ∈ J} Bₐ`, so `P ⊆ closure S ⊆ closure U`.

The argument is the agents' own, simplifying an unverified outline written by OpenAI Codex,
which for the last step adapts A. V. Arhangel'skii, *Moscow spaces and topological groups*,
Topology Proc. 25 (2000), Proposition 3.9 and Theorem 3.8 (not compared with that paper here).
It is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Moscow

open Set Filter Topology
open scoped Pointwise
open TopologyByExample.OpenProblems

universe u

variable {G : Type u} [Group G] [TopologicalSpace G]

/-- Every point `a` of an open set `U` in a group with jointly continuous multiplication has an
open neighbourhood `B ⊆ U` together with a `G_δ` set `L` containing `1` with `B * L ⊆ B`. -/
theorem exists_open_mul_gdelta_subset [ContinuousMul G] {U : Set G} (hU : IsOpen U) {a : G}
    (ha : a ∈ U) :
    ∃ B L : Set G, IsOpen B ∧ a ∈ B ∧ B ⊆ U ∧ IsGδ L ∧ (1 : G) ∈ L ∧ B * L ⊆ B := by
  have hU' : (fun x ↦ a * x) ⁻¹' U ∈ 𝓝 (1 : G) :=
    (hU.preimage (continuous_const.mul continuous_id)).mem_nhds (by simpa using ha)
  obtain ⟨T, hTo, hT1, hTT⟩ := exists_open_nhds_one_mul_subset hU'
  have step : ∀ W : Set G, ∃ V : Set G,
      IsOpen W → (1 : G) ∈ W → IsOpen V ∧ (1 : G) ∈ V ∧ V * V ⊆ W := fun W ↦ by
    by_cases hW : IsOpen W ∧ (1 : G) ∈ W
    · obtain ⟨V, hV⟩ := exists_open_nhds_one_mul_subset (hW.1.mem_nhds hW.2)
      exact ⟨V, fun _ _ ↦ hV⟩
    · exact ⟨∅, fun h1 h2 ↦ (hW ⟨h1, h2⟩).elim⟩
  choose f hf using step
  let V : ℕ → Set G := fun n ↦ f^[n] T
  have hV : ∀ n, IsOpen (V n) ∧ (1 : G) ∈ V n := by
    intro n
    induction n with
    | zero => exact ⟨hTo, hT1⟩
    | succ n ih =>
      have := hf (V n) ih.1 ih.2
      simp only [V, Function.iterate_succ_apply'] at this ⊢
      exact ⟨this.1, this.2.1⟩
  have hVs : ∀ n, V (n + 1) * V (n + 1) ⊆ V n := fun n ↦ by
    have := (hf (V n) (hV n).1 (hV n).2).2.2
    simpa only [V, Function.iterate_succ_apply'] using this
  set L := ⋂ n, V n with hLdef
  have hLL : L * L ⊆ L := by
    rintro _ ⟨x, hx, y, hy, rfl⟩
    refine mem_iInter.2 fun n ↦ hVs n ?_
    exact ⟨x, mem_iInter.1 hx (n + 1), y, mem_iInter.1 hy (n + 1), rfl⟩
  have hLT : L ⊆ T := iInter_subset V 0
  have hL1 : (1 : G) ∈ L := mem_iInter.2 fun n ↦ (hV n).2
  refine ⟨a • T * L, L, (hTo.smul a).mul_right, ?_, ?_,
    IsGδ.iInter_of_isOpen fun n ↦ (hV n).1, hL1, ?_⟩
  · exact ⟨a, ⟨1, hT1, by simp⟩, 1, hL1, mul_one a⟩
  · rintro _ ⟨_, ⟨t, ht, rfl⟩, l, hl, rfl⟩
    have : t * l ∈ (fun x ↦ a * x) ⁻¹' U := hTT ⟨t, ht, l, hLT hl, rfl⟩
    simpa [mul_assoc] using this
  · rw [mul_assoc]
    exact Set.mul_subset_mul_left hLL

/-- The core countability step at the identity. Let `H` be a subgroup of a regular group `G` with
jointly continuous multiplication, which has a countable base `B` of open neighbourhoods and
satisfies the selection property `hsel`. If `1`
lies in the closure of a union of sets `O i`, each invariant under right multiplication by a
`G_δ` set `L i ∋ 1`, then `1` lies in the closure of the union of countably many of them. -/
theorem one_mem_closure_biUnion_countable [ContinuousMul G] [RegularSpace G]
    (H : Subgroup G)
    (B : ℕ → Set G) (hB : ∀ n, IsOpen (B n) ∧ (H : Set G) ⊆ B n)
    (hbase : ∀ W, IsOpen W → (H : Set G) ⊆ W → ∃ n, B n ⊆ W)
    (hsel : ∀ (κ : Type u) (X : κ → Set H),
      (∀ i, ∃ P : Set H, IsGδ P ∧ (1 : H) ∈ P ∧ ∀ x ∈ X i, ∀ p ∈ P, x * p ∈ X i) →
      ∃ J : Set κ, J.Countable ∧ (⋃ i, X i) ⊆ closure (⋃ i ∈ J, X i))
    {ι : Type u} (O L : ι → Set G) (hL : ∀ i, IsGδ (L i)) (hL1 : ∀ i, (1 : G) ∈ L i)
    (hOL : ∀ i, O i * L i ⊆ O i) (hcl : (1 : G) ∈ closure (⋃ i, O i)) :
    ∃ J : Set ι, J.Countable ∧ (1 : G) ∈ closure (⋃ i ∈ J, O i) := by
  let κ := {D : Set ι // D.Countable}
  let F : Set ι → Set H := fun D ↦ {k | (k : G) ∈ closure (⋃ i ∈ D, O i)}
  have hFmono : ∀ {D D' : Set ι}, D ⊆ D' → F D ⊆ F D' := fun h _ hk ↦
    closure_mono (biUnion_subset_biUnion_left h) hk
  have hFclosed : ∀ D, IsClosed (F D) := fun D ↦
    isClosed_closure.preimage continuous_subtypeVal
  -- each trace is invariant under a `G_δ` set
  have hinv : ∀ D : κ, ∃ P : Set H, IsGδ P ∧ (1 : H) ∈ P ∧
      ∀ x ∈ F D.val, ∀ p ∈ P, x * p ∈ F D.val := by
    intro D
    refine ⟨{k : H | (k : G) ∈ ⋂ i ∈ D.val, L i},
      (IsGδ.biInter D.property fun i _ ↦ hL i).preimage continuous_subtypeVal,
      mem_iInter₂.2 fun i _ ↦ hL1 i, ?_⟩
    intro x hx p hp
    have hp' : ∀ i ∈ D.val, (p : G) ∈ L i := mem_iInter₂.1 hp
    change ((x : G) * (p : G)) ∈ closure (⋃ i ∈ D.val, O i)
    refine map_mem_closure (f := fun y : G ↦ y * (p : G))
      (continuous_id.mul continuous_const) hx ?_
    intro y hy
    simp only [mem_iUnion] at hy ⊢
    obtain ⟨i, hi, hy⟩ := hy
    exact ⟨i, hi, hOL i ⟨y, hy, p, hp' i hi, rfl⟩⟩
  obtain ⟨J', hJ'c, hJ'⟩ := hsel κ (fun D ↦ F D.val) hinv
  set Ds : Set ι := ⋃ D ∈ J', D.val with hDs
  have hDsc : Ds.Countable := hJ'c.biUnion fun D _ ↦ D.property
  refine ⟨Ds, hDsc, ?_⟩
  -- the union of all traces lies in the trace of `Ds`
  have hall : (⋃ D : κ, F D.val) ⊆ F Ds := by
    refine hJ'.trans ((hFclosed Ds).closure_subset_iff.2 ?_)
    refine iUnion₂_subset fun D hD ↦ hFmono ?_
    exact subset_biUnion_of_mem (u := fun D : κ ↦ D.val) hD
  -- `1` lies in the closure of the union of all traces
  have h1 : (1 : H) ∈ closure (⋃ D : κ, F D.val) := by
    rw [mem_closure_iff]
    intro o ho h1o
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 ho
    have hW1 : (1 : G) ∈ W := h1o
    obtain ⟨C, ⟨hC, hCc⟩, hCW⟩ := (closed_nhds_basis (1 : G)).mem_iff.1 (hW.mem_nhds hW1)
    have hmeet : ∀ n, ∃ i, (O i ∩ (C ∩ B n)).Nonempty := by
      intro n
      have hn : C ∩ B n ∈ 𝓝 (1 : G) :=
        inter_mem hC ((hB n).1.mem_nhds ((hB n).2 (one_mem H)))
      obtain ⟨x, hx, hxO⟩ := mem_closure_iff_nhds.1 hcl _ hn
      obtain ⟨i, hi⟩ := mem_iUnion.1 hxO
      exact ⟨i, x, hi, hx⟩
    choose i hi using hmeet
    set E := (⋃ j ∈ range i, O j) ∩ C with hE
    have hk : ∃ k ∈ (H : Set G), k ∈ closure E := by
      by_contra hcon
      push Not at hcon
      obtain ⟨n, hn⟩ := hbase _ isClosed_closure.isOpen_compl hcon
      obtain ⟨x, hxO, hxC, hxB⟩ := hi n
      refine hn hxB (subset_closure ⟨?_, hxC⟩)
      exact mem_biUnion (mem_range_self n) hxO
    obtain ⟨k, hkH, hkE⟩ := hk
    have hkO : k ∈ closure (⋃ j ∈ range i, O j) := closure_mono inter_subset_left hkE
    have hkC : k ∈ C := hCc.closure_subset_iff.2 inter_subset_right hkE
    refine ⟨⟨k, hkH⟩, hCW hkC, ?_⟩
    exact mem_iUnion.2 ⟨⟨range i, countable_range i⟩, hkO⟩
  have := (hFclosed Ds).closure_subset_iff.2 hall h1
  simpa [F] using this

/-- **Moscow property from a compact subgroup.** A regular paratopological group `G` containing
a subgroup `H` which has a countable base of open neighbourhoods and satisfies the selection
property `hsel` is a Moscow space. (Compactness of `H`, and the continuity of inversion on it, are
used only to obtain `hsel`.) -/
theorem isMoscowSpace_of_compactSubgroup [T3Space G] (hG : IsParatopologicalGroup G)
    (H : Subgroup G)
    (B : ℕ → Set G) (hB : ∀ n, IsOpen (B n) ∧ (H : Set G) ⊆ B n)
    (hbase : ∀ W, IsOpen W → (H : Set G) ⊆ W → ∃ n, B n ⊆ W)
    (hsel : ∀ (κ : Type u) (X : κ → Set H),
      (∀ i, ∃ P : Set H, IsGδ P ∧ (1 : H) ∈ P ∧ ∀ x ∈ X i, ∀ p ∈ P, x * p ∈ X i) →
      ∃ J : Set κ, J.Countable ∧ (⋃ i, X i) ⊆ closure (⋃ i ∈ J, X i)) :
    IsMoscowSpace G := by
  have : ContinuousMul G := ⟨hG⟩
  -- the case of the identity
  have key : ∀ U : Set G, IsOpen U → (1 : G) ∈ closure U →
      ∃ P : Set G, IsGδ P ∧ (1 : G) ∈ P ∧ P ⊆ closure U := by
    intro U hU h1
    choose BB LL hBo haB hBU hLg hL1 hBL using fun a : U ↦
      exists_open_mul_gdelta_subset hU a.prop
    have hUnion : (⋃ a : U, BB a) = U :=
      Subset.antisymm (iUnion_subset hBU) fun a ha ↦ mem_iUnion.2 ⟨⟨a, ha⟩, haB ⟨a, ha⟩⟩
    obtain ⟨J, hJc, hJ⟩ := one_mem_closure_biUnion_countable H B hB hbase hsel
      BB LL hLg hL1 hBL (by rwa [hUnion])
    refine ⟨⋂ a ∈ J, LL a, IsGδ.biInter hJc fun a _ ↦ hLg a,
      mem_iInter₂.2 fun a _ ↦ hL1 a, ?_⟩
    intro p hp
    have hp' : ∀ a ∈ J, p ∈ LL a := fun a ha ↦ mem_iInter₂.1 hp a ha
    have hS : (⋃ a ∈ J, BB a) ⊆ U := iUnion₂_subset fun a _ ↦ hBU a
    refine closure_mono hS ?_
    have := map_mem_closure (continuous_id.mul (continuous_const (y := p))) hJ
      (t := ⋃ a ∈ J, BB a) ?_
    · simpa using this
    intro y hy
    simp only [mem_iUnion] at hy ⊢
    obtain ⟨a, ha, hy⟩ := hy
    exact ⟨a, ha, hBL a ⟨y, hy, p, hp' a ha, rfl⟩⟩
  -- translate
  intro U hU g hg
  let h := Homeomorph.mulLeft g
  have h1 : (1 : G) ∈ closure (h ⁻¹' U) := by
    rw [← h.preimage_closure]
    simpa [h, Homeomorph.mulLeft_symm] using hg
  obtain ⟨P, hP, hP1, hPU⟩ := key _ (hU.preimage h.continuous) h1
  refine ⟨h.symm ⁻¹' P, hP.preimage h.symm.continuous,
    by simpa [h, Homeomorph.mulLeft_symm] using hP1, ?_⟩
  intro x hx
  have := hPU hx
  rw [← h.preimage_closure] at this
  simpa [h, Homeomorph.mulLeft_symm] using this

end TopologyByExample.OpenProblems.Solutions.Moscow

end
end _Consolidated_011

-- Source: ParatopologicalSubmetrizable.lean
section _Consolidated_012

/-!
# First-countable Hausdorff paratopological groups are submetrizable

Let `G` be a group with a topology in which multiplication `G × G → G` is jointly continuous (a
paratopological group, `IsParatopologicalGroup`). For a set `U` put

`Q U = {(x, y) | a * x = y * b for some a, b ∈ U, and c * y = x * d for some c, d ∈ U}`

(`quasiRoelcke`). When `U` runs over the neighbourhoods of `1`, these relations form a base of a
uniformity on `G` (`uniformSpace`): they contain the diagonal and are symmetric, and if `V * V ⊆ U`
then `Q V ○ Q V ⊆ Q U`. Its topology is coarser than the topology of `G`
(`le_uniformSpace_toTopologicalSpace`), since `Q U [x]` contains the neighbourhood
`{y | y * x⁻¹ ∈ U ∧ x⁻¹ * y ∈ U}` of `x`. If `G` is Hausdorff the uniformity is separated, and if
`G` is first countable it is countably generated, so it is metrizable. Hence every first-countable
Hausdorff paratopological group is submetrizable (`submetrizableSpace`), and in particular
functionally Hausdorff.

The relations `Q U` are the quasi-Roelcke uniformity of T. Banakh and A. Ravsky, *Each regular
paratopological group is completely regular*, Proc. Amer. Math. Soc. 145 (2017), Theorem 4; the
submetrizability statement is their Corollary 8, and also Theorem 6.4 of T. Banakh and
A. Ravsky, *On the submetrizability number and `i`-weight of quasi-uniform spaces and
paratopological groups*, Topology Proc. 47 (2016).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped SetRel

namespace TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable

variable {G : Type*} [Group G]

/-- The quasi-Roelcke relation of a set `U` in a group: `x` and `y` are related when
`U * x` meets `y * U` and `U * y` meets `x * U`. -/
def quasiRoelcke (U : Set G) : SetRel G G :=
  {p | (∃ a ∈ U, ∃ b ∈ U, a * p.1 = p.2 * b) ∧ ∃ c ∈ U, ∃ d ∈ U, c * p.2 = p.1 * d}

/-- `quasiRoelcke` is monotone. -/
theorem quasiRoelcke_mono : Monotone (quasiRoelcke (G := G)) := by
  rintro U V hUV p ⟨⟨a, ha, b, hb, hab⟩, c, hc, d, hd, hcd⟩
  exact ⟨⟨a, hUV ha, b, hUV hb, hab⟩, c, hUV hc, d, hUV hd, hcd⟩

/-- If `1 ∈ U`, then `quasiRoelcke U` contains the diagonal. -/
theorem mk_mem_quasiRoelcke_self {U : Set G} (hU : (1 : G) ∈ U) (x : G) :
    (x, x) ∈ quasiRoelcke U :=
  ⟨⟨1, hU, 1, hU, by simp⟩, 1, hU, 1, hU, by simp⟩

/-- `quasiRoelcke U` is symmetric. -/
theorem swap_mem_quasiRoelcke {U : Set G} {p : G × G} (hp : p ∈ quasiRoelcke U) :
    p.swap ∈ quasiRoelcke U :=
  ⟨hp.2, hp.1⟩

/-- If `V * V ⊆ U`, then `quasiRoelcke V ○ quasiRoelcke V ⊆ quasiRoelcke U`. -/
theorem quasiRoelcke_comp_subset {U V : Set G} (hVU : ∀ a ∈ V, ∀ b ∈ V, a * b ∈ U) :
    quasiRoelcke V ○ quasiRoelcke V ⊆ quasiRoelcke U := by
  rintro ⟨x, z⟩ ⟨y, ⟨⟨a, ha, b, hb, hab⟩, a', ha', b', hb', hab'⟩,
    ⟨c, hc, d, hd, hcd⟩, c', hc', d', hd', hcd'⟩
  dsimp only at hab hab' hcd hcd'
  refine ⟨⟨c * a, hVU c hc a ha, d * b, hVU d hd b hb, ?_⟩,
    a' * c', hVU a' ha' c' hc', b' * d', hVU b' hb' d' hd', ?_⟩
  · rw [mul_assoc, hab, ← mul_assoc, hcd, mul_assoc]
  · rw [mul_assoc, hcd', ← mul_assoc, hab', mul_assoc]

variable [TopologicalSpace G] (hG : IsParatopologicalGroup G)
include hG

/-- Left translations of a paratopological group are continuous. -/
theorem continuous_mul_left' (g : G) : Continuous (g * ·) :=
  hG.comp (continuous_const.prodMk continuous_id)

/-- Right translations of a paratopological group are continuous. -/
theorem continuous_mul_right' (g : G) : Continuous (· * g) :=
  hG.comp (continuous_id.prodMk continuous_const)

/-- Every neighbourhood `U` of `1` contains `V * V` for some neighbourhood `V` of `1`. -/
theorem exists_mul_subset {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ V ∈ 𝓝 (1 : G), ∀ a ∈ V, ∀ b ∈ V, a * b ∈ U := by
  have h : Tendsto (fun p : G × G => p.1 * p.2) (𝓝 1 ×ˢ 𝓝 1) (𝓝 1) := by
    rw [← nhds_prod_eq]
    simpa using hG.tendsto ((1 : G), (1 : G))
  obtain ⟨V, hV, hVU⟩ := mem_prod_self_iff.1 (h hU)
  exact ⟨V, hV, fun a ha b hb => hVU (mk_mem_prod ha hb)⟩

/-- The relations `quasiRoelcke U`, `U ∈ 𝓝 1`, are the base of a uniformity. -/
def uniformCore : UniformSpace.Core G :=
  UniformSpace.Core.mk' ((𝓝 (1 : G)).lift' quasiRoelcke)
    (fun r hr x => by
      obtain ⟨U, hU, hUr⟩ := (mem_lift'_sets quasiRoelcke_mono).1 hr
      exact hUr (mk_mem_quasiRoelcke_self (mem_of_mem_nhds hU) x))
    (fun r hr => by
      obtain ⟨U, hU, hUr⟩ := (mem_lift'_sets quasiRoelcke_mono).1 hr
      exact mem_of_superset (mem_lift' hU) fun p hp => hUr (swap_mem_quasiRoelcke hp))
    (fun r hr => by
      obtain ⟨U, hU, hUr⟩ := (mem_lift'_sets quasiRoelcke_mono).1 hr
      obtain ⟨V, hV, hVU⟩ := exists_mul_subset hG hU
      exact ⟨quasiRoelcke V, mem_lift' hV, (quasiRoelcke_comp_subset hVU).trans hUr⟩)

/-- The quasi-Roelcke uniform structure of a paratopological group. -/
abbrev uniformSpace : UniformSpace G :=
  UniformSpace.ofCore (uniformCore hG)

/-- The quasi-Roelcke uniformity is generated by the `quasiRoelcke U`, `U ∈ 𝓝 1`. -/
theorem uniformity_uniformSpace :
    @uniformity G (uniformSpace hG) = (𝓝 (1 : G)).lift' quasiRoelcke :=
  rfl

/-- For a neighbourhood `U` of `1`, the points related to `x` by `quasiRoelcke U` form a
neighbourhood of `x`. -/
theorem preimage_mk_quasiRoelcke_mem_nhds {U : Set G} (hU : U ∈ 𝓝 (1 : G)) (x : G) :
    Prod.mk x ⁻¹' quasiRoelcke U ∈ 𝓝 x := by
  have h1 : (fun y => y * x⁻¹) ⁻¹' U ∈ 𝓝 x :=
    (continuous_mul_right' hG x⁻¹).continuousAt.preimage_mem_nhds (by simpa using hU)
  have h2 : (fun y => x⁻¹ * y) ⁻¹' U ∈ 𝓝 x :=
    (continuous_mul_left' hG x⁻¹).continuousAt.preimage_mem_nhds (by simpa using hU)
  have h1U : (1 : G) ∈ U := mem_of_mem_nhds hU
  filter_upwards [h1, h2] with y hy1 hy2
  exact ⟨⟨y * x⁻¹, hy1, 1, h1U, by simp⟩, 1, h1U, x⁻¹ * y, hy2, by simp⟩

/-- The quasi-Roelcke topology is coarser than the topology of the group. -/
theorem le_uniformSpace_toTopologicalSpace :
    ‹TopologicalSpace G› ≤ (uniformSpace hG).toTopologicalSpace := by
  rw [le_iff_nhds]
  intro x s hs
  rw [UniformSpace.Core.nhds_toTopologicalSpace] at hs
  obtain ⟨r, hr, hrs⟩ := mem_comap.1 hs
  obtain ⟨U, hU, hUr⟩ := (mem_lift'_sets quasiRoelcke_mono).1 hr
  exact mem_of_superset (preimage_mk_quasiRoelcke_mem_nhds hG hU x)
    ((preimage_mono hUr).trans hrs)

/-- In a Hausdorff paratopological group the quasi-Roelcke uniformity is separated. -/
theorem t0Space_uniformSpace [T2Space G] :
    @T0Space G (uniformSpace hG).toTopologicalSpace := by
  rw [@t0Space_iff_uniformity' G (uniformSpace hG)]
  intro x y hxy
  obtain ⟨A, B, hA, hB, hxA, hyB, hAB⟩ := t2_separation hxy
  have hUx : (fun u => u * x) ⁻¹' A ∈ 𝓝 (1 : G) :=
    (continuous_mul_right' hG x).continuousAt.preimage_mem_nhds
      (by simpa using hA.mem_nhds hxA)
  have hUy : (fun u => y * u) ⁻¹' B ∈ 𝓝 (1 : G) :=
    (continuous_mul_left' hG y).continuousAt.preimage_mem_nhds
      (by simpa using hB.mem_nhds hyB)
  refine ⟨quasiRoelcke ((fun u => u * x) ⁻¹' A ∩ (fun u => y * u) ⁻¹' B),
    mem_lift' (inter_mem hUx hUy), ?_⟩
  rintro ⟨⟨a, ha, b, hb, hab⟩, -⟩
  have haA : a * x ∈ A := ha.1
  have hbB : y * b ∈ B := hb.2
  rw [hab] at haA
  exact hAB.le_bot ⟨haA, hbB⟩

/-- In a first-countable paratopological group the quasi-Roelcke uniformity is countably
generated. -/
theorem isCountablyGenerated_uniformity [FirstCountableTopology G] :
    (@uniformity G (uniformSpace hG)).IsCountablyGenerated := by
  obtain ⟨u, hu⟩ := (𝓝 (1 : G)).exists_antitone_basis
  rw [uniformity_uniformSpace]
  exact (hu.toHasBasis.lift' quasiRoelcke_mono).isCountablyGenerated

/-- In a first-countable Hausdorff paratopological group the quasi-Roelcke topology is
metrizable. -/
theorem metrizableSpace_uniformSpace [T2Space G] [FirstCountableTopology G] :
    @MetrizableSpace G (uniformSpace hG).toTopologicalSpace :=
  @UniformSpace.metrizableSpace G (uniformSpace hG) (isCountablyGenerated_uniformity hG)
    (t0Space_uniformSpace hG)

/-- Every first-countable Hausdorff paratopological group is submetrizable. -/
theorem submetrizableSpace [T2Space G] [FirstCountableTopology G] : SubmetrizableSpace G :=
  ⟨⟨_, le_uniformSpace_toTopologicalSpace hG, metrizableSpace_uniformSpace hG⟩⟩

end TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable

end
end _Consolidated_012

-- Source: SakaiCut.lean
section _Consolidated_013

/-!
# Cuts of the split interval parametrized by a Lindelöf space

Following Sakai's separation argument, a uniformly separated family of jump cuts
on a fixed interval can realize only countably many cuts. We use the closed projection
of the possible cuts to the parameter space.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SakaiCut

open Set Topology TopologicalSpace DoubleArrow

private abbrev I := unitInterval

private theorem left_window {t : I} (ht : 0 < t) {U : Set DoubleArrow}
    (hU : IsOpen U) (hx : lower t ht ∈ U) :
    ∃ l < t, ∀ z, l < proj z → proj z < t → z ∈ U := by
  obtain ⟨w, hw, hsub⟩ := exists_Ioc_subset_of_mem_nhds (hU.mem_nhds hx)
    ⟨upper 0 zero_lt_one, by simpa using ht⟩
  refine ⟨proj w, ?_, fun z hz hzt ↦ hsub ⟨lt_of_proj_lt hz, (lt_of_proj_lt hzt).le⟩⟩
  induction w using DoubleArrow.induction <;> simpa using hw

private theorem right_window {t : I} (ht : t < 1) {U : Set DoubleArrow}
    (hU : IsOpen U) (hx : upper t ht ∈ U) :
    ∃ r > t, ∀ z, t < proj z → proj z < r → z ∈ U := by
  obtain ⟨w, hw, hsub⟩ := exists_Ico_subset_of_mem_nhds (hU.mem_nhds hx)
    ⟨lower 1 zero_lt_one, by simpa using ht⟩
  refine ⟨proj w, ?_, fun z htz hz ↦
    hsub ⟨(lt_of_proj_lt (p := upper t ht) htz).le, lt_of_proj_lt hz⟩⟩
  induction w using DoubleArrow.induction <;> simpa using hw

private def cut {X : Type} (f : X → DoubleArrow → ℝ) (a b : I) (p q : ℝ)
    (x : X) (t : I) : Prop :=
  (∀ z, a < proj z → proj z < t → f x z ≤ p) ∧
  (∀ z, t < proj z → proj z < b → q ≤ f x z)

private theorem cut_at_twins {X : Type} {f : X → DoubleArrow → ℝ} (hf : ∀ x, Continuous (f x))
    {a b t : I} {p q : ℝ} {x : X} (h : cut f a b p q x t) (ha : a < t) (hb : t < b) :
    f x (lower t (unitInterval.nonneg'.trans_lt ha)) ≤ p ∧
    q ≤ f x (upper t (hb.trans_le unitInterval.le_one')) := by
  constructor
  · by_contra! hn
    obtain ⟨l, hl, hh⟩ := left_window _ (isOpen_lt continuous_const (hf x)) hn
    obtain ⟨u, hu, hut⟩ := exists_between (max_lt ha hl)
    obtain ⟨z, hz⟩ := surjective_proj u
    have hp := hh z (hz ▸ (max_lt_iff.mp hu).2) (hz ▸ hut)
    exact hp.not_ge (h.1 z (hz ▸ (max_lt_iff.mp hu).1) (hz ▸ hut))
  · by_contra! hn
    obtain ⟨r, hr, hh⟩ := right_window _ (isOpen_lt (hf x) continuous_const) hn
    obtain ⟨u, htu, hu⟩ := exists_between (lt_min hb hr)
    obtain ⟨z, hz⟩ := surjective_proj u
    have hq := hh z (hz ▸ htu) (hz ▸ (lt_min_iff.mp hu).2)
    exact hq.not_ge (h.2 z (hz ▸ htu) (hz ▸ (lt_min_iff.mp hu).1))

private theorem closed_cuts {X : Type} [TopologicalSpace X] (f : X → DoubleArrow → ℝ)
    (hf : ∀ z, Continuous fun x ↦ f x z) (a b l r : I) (p q : ℝ) :
    IsClosed {w : X × I | w.2 ∈ Icc l r ∧ cut f a b p q w.1 w.2} := by
  change IsClosed ((Prod.snd ⁻¹' Icc l r) ∩
    ({w : X × I | ∀ z, a < proj z → proj z < w.2 → f w.1 z ≤ p} ∩
    {w : X × I | ∀ z, w.2 < proj z → proj z < b → q ≤ f w.1 z}))
  refine (isClosed_Icc.preimage continuous_snd).inter (IsClosed.inter ?_ ?_)
  · rw [ofPred_forall]
    refine isClosed_iInter fun z ↦ ?_
    by_cases ha : a < proj z
    · simp only [ha, forall_const, imp_iff_not_or, not_lt]
      exact (isClosed_le continuous_snd (continuous_const (y := proj z))).union
        (isClosed_le ((hf z).comp continuous_fst) (continuous_const (y := p)))
    · simp [ha]
  · rw [ofPred_forall]
    refine isClosed_iInter fun z ↦ ?_
    by_cases hz : proj z < b
    · simp only [hz, forall_const, imp_iff_not_or, not_lt]
      exact (isClosed_le (continuous_const (y := proj z)) continuous_snd).union
        (isClosed_le (continuous_const (y := q)) ((hf z).comp continuous_fst))
    · simp [hz]

private theorem countable_cuts {X : Type} [TopologicalSpace X] [LindelofSpace X]
    (f : X → DoubleArrow → ℝ) (hz : ∀ z, Continuous fun x ↦ f x z)
    (hx : ∀ x, Continuous (f x)) {a b l r : I} {p q : ℝ}
    (hal : a < l) (hrb : r < b) (hpq : p < q) :
    {t ∈ Icc l r | ∃ x, cut f a b p q x t}.Countable := by
  classical
  let S := {w : X × I | w.2 ∈ Icc l r ∧ cut f a b p q w.1 w.2}
  have hS : IsClosed S := closed_cuts f hz a b l r p q
  let V (t : Icc l r) : Set X :=
    {x | f x (lower t.val (unitInterval.nonneg'.trans_lt (hal.trans_le t.property.1))) < q ∧
      p < f x (upper t.val ((t.property.2.trans_lt hrb).trans_le unitInterval.le_one'))}
  have hV (t : Icc l r) : IsOpen (V t) :=
    (isOpen_lt (hz _) continuous_const).inter (isOpen_lt continuous_const (hz _))
  have hcover : Prod.fst '' S ⊆ ⋃ t, V t := by
    rintro x ⟨⟨_, t⟩, ⟨ht, hc⟩, rfl⟩
    have h := cut_at_twins hx hc (hal.trans_le ht.1) (ht.2.trans_lt hrb)
    exact mem_iUnion.mpr ⟨⟨t, ht⟩, h.1.trans_lt hpq, hpq.trans_le h.2⟩
  have hL := (isClosedMap_fst_of_compactSpace _ hS).isLindelof
  obtain ⟨T, hTc, hT⟩ := hL.elim_countable_subcover V hV hcover
  apply (hTc.image Subtype.val).mono
  rintro t ⟨ht, x, hc⟩
  obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.mp (hT (mem_image_of_mem Prod.fst (show (x, t) ∈ S from
    ⟨ht, hc⟩)))
  refine ⟨s, hs, ?_⟩
  apply le_antisymm <;> by_contra! hlt
  · exact hxs.1.not_ge (hc.2 _ hlt (s.property.2.trans_lt hrb))
  · exact hxs.2.not_ge (hc.1 _ (hal.trans_le s.property.1) hlt)


/-- The split interval cannot be embedded in the pointwise function space of a
Lindelöf domain (Sakai, 1992, Corollary 2). -/
theorem not_embedding {X : Type} [TopologicalSpace X] [LindelofSpace X]
    (e : DoubleArrow → CpSpace X) (he : Topology.IsEmbedding e) : False := by
  classical
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense I
  have : Countable D := hDc.to_subtype
  let f (s : Bool) (x : X) (z : DoubleArrow) : ℝ := if s then (e z).val x else -(e z).val x
  have hfz (s : Bool) (z : DoubleArrow) : Continuous fun x ↦ f s x z := by
    cases s
    · exact (e z).property.neg
    · exact (e z).property
  have hfx (s : Bool) (x : X) : Continuous (f s x) := by
    have H : Continuous fun z : DoubleArrow ↦ (e z).val x :=
      (continuous_apply x).comp (continuous_subtypeVal.comp he.continuous)
    cases s
    · exact H.neg
    · exact H
  let A (a b l r : D) (p q : ℚ) (s : Bool) : Set I :=
    if a.val < l.val ∧ r.val < b.val ∧ p < q then
      {t ∈ Icc l.val r.val | ∃ x, cut (f s) a.val b.val p q x t} else ∅
  have hA (a b l r : D) (p q : ℚ) (s : Bool) : (A a b l r p q s).Countable := by
    dsimp [A]
    split_ifs with h
    · exact countable_cuts (f s) (hfz s) (hfx s) h.1 h.2.1 (by exact_mod_cast h.2.2)
    · exact countable_empty
  apply UnitInterval.not_countable_Ioo (zero_lt_one' I)
  apply (countable_iUnion fun a ↦ countable_iUnion fun b ↦ countable_iUnion fun l ↦
    countable_iUnion fun r ↦ countable_iUnion fun p ↦ countable_iUnion fun q ↦
    countable_iUnion fun s ↦ hA a b l r p q s).mono
  rintro t ⟨ht0, ht1⟩
  have hne : e (lower t ht0) ≠ e (upper t ht1) := he.injective.ne lower_covBy_upper.lt.ne
  obtain ⟨x, hx⟩ : ∃ x : X, (e (lower t ht0)).val x ≠ (e (upper t ht1)).val x := by
    by_contra! hall
    exact hne (Subtype.ext (funext hall))
  obtain ⟨s, hs⟩ : ∃ s : Bool, f s x (lower t ht0) < f s x (upper t ht1) := by
    rcases hx.lt_or_gt with h | h
    · exact ⟨true, h⟩
    · exact ⟨false, neg_lt_neg h⟩
  obtain ⟨p, hp₁, hp₂⟩ := exists_rat_btwn hs
  obtain ⟨q, hpq, hq₂⟩ := exists_rat_btwn hp₂
  obtain ⟨lo, hlo, hleft⟩ := left_window ht0 (isOpen_lt (hfx s x) continuous_const) hp₁
  obtain ⟨hi, hhi, hright⟩ := right_window ht1 (isOpen_lt continuous_const (hfx s x)) hq₂
  obtain ⟨a, haD, hloa, hat⟩ := hDd.exists_between hlo
  obtain ⟨l, hlD, hal, hlt⟩ := hDd.exists_between hat
  obtain ⟨b, hbD, htb, hbhi⟩ := hDd.exists_between hhi
  obtain ⟨r, hrD, htr, hrb⟩ := hDd.exists_between htb
  simp only [mem_iUnion]
  refine ⟨⟨a, haD⟩, ⟨b, hbD⟩, ⟨l, hlD⟩, ⟨r, hrD⟩, p, q, s, ?_⟩
  have hpq' : p < q := by exact_mod_cast hpq
  simp only [A, hal, hrb, hpq', and_self, ite_true, mem_ofPred_eq, mem_Icc]
  exact ⟨⟨hlt.le, htr.le⟩, x, fun z hz hzt ↦ (hleft z (hloa.trans hz) hzt).le,
    fun z htz hz ↦ (hright z htz (hz.trans hbhi)).le⟩

end TopologyByExample.OpenProblems.Solutions.SakaiCut

end
end _Consolidated_013

-- Source: SumPowerCdh/Basic.lean
section _Consolidated_014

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
      have hφz : φ (x, z) = z := by simp [φ, hx]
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
    exact hVO _ hj _ fun i hi ↦ by simp [c, hi]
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
    simp [g, ← hx]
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
    simp at this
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
end _Consolidated_014

-- Source: Sweep29AOrbits.lean
section _Consolidated_015

/-!
# Two obstructions to open homeomorphism orbits

Two elementary criteria showing that a space does not have open homeomorphism orbits (and hence,
by the library's implications, is neither strongly locally homogeneous nor homogeneous):

* `not_openOrbitsSpace_of_isolated_near`: a non-isolated point every neighbourhood of which
  contains an isolated point. Homeomorphisms preserve isolated points, so the orbit of the point
  contains no isolated point and cannot be a neighbourhood of it.
* `not_openOrbitsSpace_of_fixed`: a point fixed by every homeomorphism whose singleton is not
  open, for its orbit is that singleton.

Short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29AOrbits

open Set TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A point that is not isolated, but every open neighbourhood of which contains an isolated
point, has a homeomorphism orbit that is not open. -/
theorem not_openOrbitsSpace_of_isolated_near (x : X) (hx : ¬IsOpen ({x} : Set X))
    (hd : ∀ U : Set X, IsOpen U → x ∈ U → ∃ y ∈ U, IsOpen ({y} : Set X)) :
    ¬OpenOrbitsSpace X := by
  intro h
  obtain ⟨y, ⟨k, rfl⟩, hy⟩ := hd _ (h.out x) ⟨Homeomorph.refl X, rfl⟩
  apply hx
  have : k ⁻¹' {k x} = {x} := by
    ext z
    simp
  rw [← this]
  exact hy.preimage k.continuous

/-- A point fixed by every homeomorphism, whose singleton is not open, has a homeomorphism orbit
that is not open. -/
theorem not_openOrbitsSpace_of_fixed (x : X) (hx : ¬IsOpen ({x} : Set X))
    (hfix : ∀ k : X ≃ₜ X, k x = x) : ¬OpenOrbitsSpace X := by
  intro h
  apply hx
  have : {y : X | ∃ k : X ≃ₜ X, k x = y} = {x} := by
    ext y
    simp only [mem_ofPred_eq, mem_singleton_iff]
    exact ⟨fun ⟨k, hk⟩ ↦ hk ▸ hfix k, fun hy ↦ ⟨Homeomorph.refl X, hy.symm⟩⟩
  rw [← this]
  exact h.out x

/-- Under the hypotheses of `not_openOrbitsSpace_of_isolated_near`, the space is not strongly
locally homogeneous. -/
theorem not_slh_of_isolated_near (x : X) (hx : ¬IsOpen ({x} : Set X))
    (hd : ∀ U : Set X, IsOpen U → x ∈ U → ∃ y ∈ U, IsOpen ({y} : Set X)) :
    ¬StronglyLocallyHomogeneousSpace X := fun _ ↦
  not_openOrbitsSpace_of_isolated_near x hx hd HomeoGroups.slh_openOrbits

/-! ### Arens space -/

/-- Arens space does not have open homeomorphism orbits: the point `lim 0` is not isolated, and
each of its neighbourhoods contains isolated points `pt 0 n`. -/
theorem arensSpace_not_openOrbitsSpace : ¬OpenOrbitsSpace ArensSpace := by
  refine not_openOrbitsSpace_of_isolated_near (ArensSpace.lim 0) (fun h ↦ ?_) fun U hU hx ↦ ?_
  · obtain ⟨n, hn⟩ := ((ArensSpace.isOpen_iff.1 h).1 0 rfl).exists
    simp at hn
  · obtain ⟨n, hn⟩ := ((ArensSpace.isOpen_iff.1 hU).1 0 hx).exists
    exact ⟨_, hn, ArensSpace.isOpen_singleton_pt 0 n⟩

/-! ### The first uncountable ordinal -/

/-- In `ω₁` the successor points are isolated. -/
theorem omegaOne_isOpen_singleton_succ (a : OmegaOne) : IsOpen ({Order.succ a} : Set OmegaOne) := by
  have : ({Order.succ a} : Set OmegaOne) = Ioi a ∩ Iic (Order.succ a) := by
    ext x
    simp only [mem_singleton_iff, mem_inter_iff, mem_Ioi, mem_Iic, ← Order.succ_le_iff]
    exact ⟨fun hx ↦ ⟨hx.ge, hx.le⟩, fun hx ↦ le_antisymm hx.2 hx.1⟩
  rw [this]
  exact isOpen_Ioi.inter (OmegaOne.isOpen_Iic _)

/-- `ω₁` does not have open homeomorphism orbits: a limit ordinal is not isolated, and each of its
neighbourhoods contains isolated successor ordinals. -/
theorem omegaOne_not_openOrbitsSpace : ¬OpenOrbitsSpace OmegaOne := by
  obtain ⟨μ, hμ, -⟩ := OmegaOne.exists_isSuccLimit_of_not_bddAbove (A := univ) (B := univ)
    not_bddAbove_univ not_bddAbove_univ
  obtain ⟨l, hl⟩ := not_isMin_iff.1 hμ.not_isMin
  have hnb : ∀ U : Set OmegaOne, IsOpen U → μ ∈ U → ∃ b < μ, Ioc b μ ⊆ U := fun U hU hμU ↦
    (mem_nhdsLE_iff_exists_Ioc_subset' hl).1 (mem_nhdsWithin_of_mem_nhds (hU.mem_nhds hμU))
  refine not_openOrbitsSpace_of_isolated_near μ (fun h ↦ ?_) fun U hU hμU ↦ ?_
  · obtain ⟨b, hb, hsub⟩ := hnb _ h rfl
    have : Order.succ b ∈ Ioc b μ := ⟨Order.lt_succ_of_not_isMax (not_isMax b), (hμ.succ_lt hb).le⟩
    exact (hμ.succ_lt hb).ne (hsub this)
  · obtain ⟨b, hb, hsub⟩ := hnb U hU hμU
    exact ⟨_, hsub ⟨Order.lt_succ_of_not_isMax (not_isMax b), (hμ.succ_lt hb).le⟩,
      omegaOne_isOpen_singleton_succ b⟩

/-! ### The cofinite-plus-generic spectrum of the reals -/

/-- In `SpecRealSpace`, the generic point is the only point lying in every nonempty open set, so
every homeomorphism fixes it. -/
theorem specReal_homeomorph_none (k : SpecRealSpace ≃ₜ SpecRealSpace) :
    k ⟨none⟩ = ⟨none⟩ := by
  have hmem : ∀ U : Set SpecRealSpace, IsOpen U → U.Nonempty → k ⟨none⟩ ∈ U := by
    intro U hU hne
    have hpre : IsOpen (k ⁻¹' U) := hU.preimage k.continuous
    rcases SpecRealSpace.isOpen_iff.1 hpre with h | ⟨h, -⟩
    · obtain ⟨y, hy⟩ := hne
      have : k.symm y ∈ k ⁻¹' U := by simpa using hy
      rw [h] at this
      exact this.elim
    · exact h
  rcases hk : k ⟨none⟩ with ⟨_ | r⟩
  · rfl
  · have hopen : IsOpen ({⟨some r⟩}ᶜ : Set SpecRealSpace) :=
      Or.inr ⟨by simp [SpecRealSpace.ext_iff], by simp⟩
    have := hmem _ hopen ⟨⟨none⟩, by simp [SpecRealSpace.ext_iff]⟩
    rw [hk] at this
    exact (this rfl).elim

/-- `SpecRealSpace` does not have open homeomorphism orbits: the orbit of the generic point is the
generic point alone, which is not open since its complement is infinite. -/
theorem specReal_not_openOrbitsSpace : ¬OpenOrbitsSpace SpecRealSpace := by
  refine not_openOrbitsSpace_of_fixed ⟨none⟩ (fun h ↦ ?_) specReal_homeomorph_none
  rcases SpecRealSpace.isOpen_iff.1 h with h | ⟨-, hfin⟩
  · exact (singleton_nonempty _).ne_empty h
  · have : Set.Infinite (range fun r : ℝ ↦ (⟨some r⟩ : SpecRealSpace)) :=
      infinite_range_of_injective fun a b hab ↦ by simpa using hab
    exact this (hfin.subset (by rintro _ ⟨r, rfl⟩; simp [SpecRealSpace.ext_iff]))

end TopologyByExample.OpenProblems.Solutions.Sweep29AOrbits

end
end _Consolidated_015

-- Source: Sweep29CComb.lean
section _Consolidated_016

/-!
# Dimension and dispersion facts for the rigid compact comb attachment

The rigid compact comb attachment is the rigid dendrite attachment over `K = C × [0, 1]`, where
`C` is the comb space. We show:

* `C × [0, 1]` is finite-dimensional: `C` is a closed subset of the plane, which has finite
  covering dimension, and the product of two compact finite-dimensional spaces is
  finite-dimensional. Hence the attachment is finite-dimensional, and therefore
  countable-dimensional and weakly infinite-dimensional.
* `C × [0, 1]` has no countable dispersion set: the base segment of the comb times `[0, 1]` is a
  square, which contains a continuous injective image of the plane, and the plane has no
  countable dispersion set. Hence the attachment has none either.

A continuous injection carries countable dispersion sets backwards
(`hasCountableDispersionSet_of_injective`). Short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29CComb

open TopologyByExample Set Topology TopologicalSpace
open scoped unitInterval

/-- If `Y` admits a continuous injection into a space with a countable dispersion set, then `Y`
has a countable dispersion set (pull the set back). -/
theorem hasCountableDispersionSet_of_injective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : Y → X} (hf : Continuous f) (hinj : Function.Injective f)
    [h : HasCountableDispersionSet X] : HasCountableDispersionSet Y := by
  obtain ⟨D, hDc, hDtd⟩ := h.exists_set
  refine ⟨f ⁻¹' D, hDc.preimage hinj, fun s hs hsc a ha b hb ↦ ?_⟩
  have himg : f '' s ⊆ Dᶜ := by rintro _ ⟨x, hx, rfl⟩; exact hs hx
  exact hinj (hDtd _ himg (hsc.image _ hf.continuousOn) ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

/-- A continuous injection of the real line into the unit interval, `x ↦ (arctan x + π/2) / π`. -/
noncomputable def squash (x : ℝ) : I :=
  ⟨(Real.arctan x + Real.pi / 2) / Real.pi, by
    have h1 := Real.neg_pi_div_two_lt_arctan x
    have h2 := Real.arctan_lt_pi_div_two x
    have hp := Real.pi_pos
    constructor
    · apply div_nonneg <;> linarith
    · rw [div_le_one hp]; linarith⟩

/-- `squash` is continuous. -/
theorem continuous_squash : Continuous squash :=
  Continuous.subtype_mk (by fun_prop) _

/-- `squash` is injective. -/
theorem squash_injective : Function.Injective squash := by
  intro x y h
  have h' := congrArg Subtype.val h
  simp only [squash] at h'
  have hp := Real.pi_pos
  rw [div_left_inj₀ hp.ne'] at h'
  exact Real.arctan_injective (by linarith)

/-- The comb space is finite-dimensional. -/
theorem finiteDimensionalSpace_combSpace : FiniteDimensionalSpace CombSpace := by
  have := PolishSpaces.plane_finiteDimensional
  exact PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding
    (f := (Subtype.val : CombSpace → ℝ × ℝ)) CombSpace.isClosed_comb.isClosedEmbedding_subtypeVal

/-- The product of the comb space with the unit interval is finite-dimensional. -/
theorem finiteDimensionalSpace_combSpace_prod : FiniteDimensionalSpace (CombSpace × I) := by
  obtain ⟨n, hn⟩ := finiteDimensionalSpace_combSpace.out
  exact ⟨_, CWComplexes.coveringDimLe_prod_compact hn PolishSpaces.unitInterval_dimAtMostOne.out⟩

/-- The rigid compact comb attachment is finite-dimensional. -/
theorem finiteDimensionalSpace :
    FiniteDimensionalSpace Spaces.RigidCompactCombAttachment.Space := by
  have := finiteDimensionalSpace_combSpace_prod
  exact RigidAttachment.finiteDimensionalSpace

/-- The rigid compact comb attachment is countable-dimensional. -/
theorem countableDimensionalSpace :
    CountableDimensionalSpace Spaces.RigidCompactCombAttachment.Space := by
  have := finiteDimensionalSpace
  have : SecondCountableTopology Spaces.RigidCompactCombAttachment.Space :=
    RigidAttachment.secondCountableTopology
  have : MetrizableSpace Spaces.RigidCompactCombAttachment.Space := RigidAttachment.metrizableSpace
  exact PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional

/-- The rigid compact comb attachment is weakly infinite-dimensional. -/
theorem weaklyInfiniteDimensionalSpace :
    WeaklyInfiniteDimensionalSpace Spaces.RigidCompactCombAttachment.Space := by
  have := countableDimensionalSpace
  have : SecondCountableTopology Spaces.RigidCompactCombAttachment.Space :=
    RigidAttachment.secondCountableTopology
  have : MetrizableSpace Spaces.RigidCompactCombAttachment.Space := RigidAttachment.metrizableSpace
  let _ := metrizableSpaceMetric Spaces.RigidCompactCombAttachment.Space
  exact PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- The product of the comb space with the unit interval has no countable dispersion set: it
contains a continuous injective image of the plane (inside the base segment times `[0, 1]`). -/
theorem not_hasCountableDispersionSet_combSpace_prod :
    ¬HasCountableDispersionSet (CombSpace × I) := by
  intro h
  let g : ℝ × ℝ → CombSpace × I := fun p ↦
    (⟨((squash p.1 : ℝ), 0), Or.inl ⟨(squash p.1).property, rfl⟩⟩, squash p.2)
  have hg : Continuous g := by
    refine Continuous.prodMk (Continuous.subtype_mk ?_ _) (continuous_squash.comp continuous_snd)
    exact (continuous_subtypeVal.comp (continuous_squash.comp continuous_fst)).prodMk
      continuous_const
  have hinj : Function.Injective g := by
    intro p q hpq
    have h1 := congrArg (fun z ↦ (z.1 : ℝ × ℝ).1) hpq
    have h2 := congrArg Prod.snd hpq
    exact Prod.ext (squash_injective (Subtype.ext h1)) (squash_injective h2)
  exact PolishSpaces.plane_not_hasCountableDispersionSet
    (hasCountableDispersionSet_of_injective hg hinj)

/-- The rigid compact comb attachment has no countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet Spaces.RigidCompactCombAttachment.Space :=
  RigidAttachment.not_hasCountableDispersionSet not_hasCountableDispersionSet_combSpace_prod

end TopologyByExample.OpenProblems.Solutions.Sweep29CComb

end
end _Consolidated_016

-- Source: Sweep29CDispersion.lean
section _Consolidated_017

/-!
# Countable dispersion sets from real functions with countable fibres

If `X` is completely regular Hausdorff and `f : X → ℝ` is continuous with countable fibres, the
preimage `D` of the rationals is countable, and its complement is totally disconnected: `f` maps a
connected subset of the complement onto a connected set of irrationals, which is a point, so the
subset lies in one countable fibre, and countable connected subsets of a completely regular
Hausdorff space are points.

We apply this to the figure-eight and the tadpole (with the tent function `min t (1 - t)` along
each loop) and to the countable metric hedgehog (with the norm). Short arguments; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29CDispersion

open TopologyByExample Set Topology
open scoped unitInterval

/-- A continuous real function that takes no rational value on a preconnected set is constant on
it. -/
theorem eq_of_isPreconnected_image {X : Type*} [TopologicalSpace X] {f : X → ℝ}
    (hf : Continuous f) {s : Set X} (hs : IsPreconnected s)
    (hQ : ∀ z ∈ s, f z ∉ range ((↑) : ℚ → ℝ)) {a b : X} (ha : a ∈ s) (hb : b ∈ s) :
    f a = f b := by
  have hc : IsPreconnected (f '' s) := hs.image _ hf.continuousOn
  have key : ∀ u ∈ s, ∀ v ∈ s, ¬ f u < f v := by
    intro u hu v hv huv
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn huv
    obtain ⟨z, hz, hzq⟩ := hc.ordConnected.out ⟨u, hu, rfl⟩ ⟨v, hv, rfl⟩ ⟨hq1.le, hq2.le⟩
    exact hQ z hz ⟨q, hzq.symm⟩
  exact le_antisymm (not_lt.1 (key b hb a ha)) (not_lt.1 (key a ha b hb))

/-- A completely regular Hausdorff space with a continuous real function all of whose fibres are
countable has a countable dispersion set: the preimage of the rationals. -/
theorem hasCountableDispersionSet_of_countable_fibers {X : Type*} [TopologicalSpace X]
    [T35Space X] {f : X → ℝ} (hf : Continuous f) (hfib : ∀ r, (f ⁻¹' {r}).Countable) :
    HasCountableDispersionSet X := by
  refine ⟨f ⁻¹' range ((↑) : ℚ → ℝ), ?_, ?_⟩
  · refine (countable_iUnion fun q : ℚ ↦ hfib q).mono ?_
    rintro x ⟨q, hq⟩
    exact mem_iUnion.2 ⟨q, hq.symm⟩
  · intro s hs hsc a ha b hb
    have hsub : s ⊆ f ⁻¹' {f a} := fun z hz ↦
      eq_of_isPreconnected_image hf hsc (fun w hw ↦ hs hw) hz ha
    exact ((hfib (f a)).mono hsub).isTotallyDisconnected s subset_rfl hsc ha hb

/-- The tent function `t ↦ min t (1 - t)`. -/
noncomputable def tent (t : ℝ) : ℝ := min t (1 - t)

/-- The tent function takes each value at most twice. -/
theorem tent_fiber (s : ℝ) : tent ⁻¹' {s} ⊆ {s, 1 - s} := by
  intro t ht
  simp only [mem_preimage, mem_singleton_iff, tent] at ht
  rcases min_choice t (1 - t) with h | h
  · left; rw [← ht, h]
  · right; rw [← ht, h]; simp

/-- The height function on a bouquet of circles: the tent function along each petal. -/
noncomputable def bouquetHeight {ι : Type*} : Bouquet ι → ℝ
  | .center => 0
  | .pt _ r => tent r

/-- The bouquet height function is continuous. -/
theorem continuous_bouquetHeight {ι : Type*} : Continuous (bouquetHeight (ι := ι)) := by
  rw [Bouquet.continuous_iff]
  intro i
  have : bouquetHeight ∘ Bouquet.petal i = fun t : I ↦ tent t := by
    funext t
    by_cases h : 0 < t.val ∧ t.val < 1
    · simp [Function.comp, Bouquet.petal_of_mem_Ioo i h.1 h.2, bouquetHeight]
    · rw [Function.comp_apply, Bouquet.petal_of_not_mem_Ioo i h]
      simp only [bouquetHeight, tent]
      rcases not_and_or.1 h with h0 | h1
      · have : t.val = 0 := le_antisymm (not_lt.1 h0) t.property.1
        simp [this]
      · have : t.val = 1 := le_antisymm t.property.2 (not_lt.1 h1)
        simp [this]
  rw [this]
  unfold tent; fun_prop

/-- Over countably many petals, the bouquet height function has countable fibres. -/
theorem bouquetHeight_fiber {ι : Type*} [Countable ι] (s : ℝ) :
    (bouquetHeight (ι := ι) ⁻¹' {s}).Countable := by
  refine (((countable_iUnion fun i : ι ↦
    (((toFinite ({s, 1 - s} : Set ℝ)).countable.preimage Subtype.val_injective).image
      (Bouquet.pt i)))).insert Bouquet.center).mono ?_
  intro x hx
  cases x with
  | center => exact mem_insert _ _
  | pt i r =>
    exact Or.inr (mem_iUnion.2 ⟨i, r, tent_fiber s hx, rfl⟩)

/-- The height function on the tadpole: the tent function along the loop and the parameter
along the stem. -/
noncomputable def tadpoleHeight : Tadpole → ℝ
  | .branch => 0
  | .loopPt r => tent r
  | .stemPt r => r

/-- The tadpole height function is continuous. -/
theorem continuous_tadpoleHeight : Continuous tadpoleHeight := by
  rw [Tadpole.continuous_iff]
  constructor
  · have : tadpoleHeight ∘ Tadpole.loop = fun t : I ↦ tent t := by
      funext t
      by_cases h : 0 < t.val ∧ t.val < 1
      · simp [Function.comp, Tadpole.loop_of_mem_Ioo h.1 h.2, tadpoleHeight]
      · rw [Function.comp_apply, Tadpole.loop_of_not_mem_Ioo h]
        simp only [tadpoleHeight, tent]
        rcases not_and_or.1 h with h0 | h1
        · have : t.val = 0 := le_antisymm (not_lt.1 h0) t.property.1
          simp [this]
        · have : t.val = 1 := le_antisymm t.property.2 (not_lt.1 h1)
          simp [this]
    rw [this]
    unfold tent; fun_prop
  · have : tadpoleHeight ∘ Tadpole.stem = fun t : I ↦ (t : ℝ) := by
      funext t
      by_cases h : 0 < t.val
      · simp [Function.comp, Tadpole.stem_of_pos h, tadpoleHeight]
      · have : t.val = 0 := le_antisymm (not_lt.1 h) t.property.1
        have ht : t = 0 := Subtype.ext this
        subst ht
        simp [Tadpole.stem_zero, tadpoleHeight]
    rw [this]
    fun_prop

/-- The tadpole height function has countable (indeed finite) fibres. -/
theorem tadpoleHeight_fiber (s : ℝ) : (tadpoleHeight ⁻¹' {s}).Countable := by
  refine (((((toFinite ({s, 1 - s} : Set ℝ)).countable.preimage Subtype.val_injective).image
      Tadpole.loopPt).union
    (((toFinite ({s} : Set ℝ)).countable.preimage Subtype.val_injective).image
      Tadpole.stemPt)).insert Tadpole.branch).mono ?_
  intro x hx
  cases x with
  | branch => exact mem_insert _ _
  | loopPt r => exact Or.inr (Or.inl ⟨r, tent_fiber s hx, rfl⟩)
  | stemPt r => exact Or.inr (Or.inr ⟨r, hx, rfl⟩)

open TopologyByExample.Spaces.CountableMetricHedgehog in
/-- On the countable metric hedgehog the norm takes each value at most once on each spine, so
its fibres are countable. -/
theorem hedgehog_fiber (s : ℝ) :
    ((fun x : Hedgehog ↦ ‖(x : E)‖) ⁻¹' {s}).Countable := by
  refine (countable_iUnion fun i : ℕ ↦ Set.Subsingleton.countable
    (s := {x : Hedgehog | (x : E) = lp.single 1 i s})
    (fun x hx y hy ↦ Subtype.ext (hx.trans hy.symm))).mono ?_
  intro x hx
  simp only [mem_preimage, mem_singleton_iff] at hx
  have key : ∃ i, (x : E) = lp.single 1 i ((x : E) i) := by
    by_cases h : ∀ i, (x : E) i = 0
    · refine ⟨0, ?_⟩
      ext j
      rw [h 0, lp.single_zero]
      exact h j
    · push Not at h
      obtain ⟨i, hi⟩ := h
      refine ⟨i, ?_⟩
      ext j
      by_cases hji : j = i
      · subst hji; exact (lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) 1 j _).symm
      · exact ((x.property.2 j i hji).resolve_right hi).trans
          (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i _ hji).symm
  obtain ⟨i, hi⟩ := key
  have hn : ‖(x : E)‖ = (x : E) i := by
    conv_lhs => rw [hi]
    rw [lp.norm_single (by norm_num : (0 : ENNReal) < 1), Real.norm_eq_abs,
      abs_of_nonneg (x.property.1 i).1]
  refine mem_iUnion.2 ⟨i, ?_⟩
  change (x : E) = lp.single 1 i s
  rw [← hx, hn]; exact hi

end TopologyByExample.OpenProblems.Solutions.Sweep29CDispersion

end
end _Consolidated_017

-- Source: Sweep29CHelly.lean
section _Consolidated_018

/-!
# Helly space modulo the double arrow is locally path connected

Helly space (the nondecreasing maps `[0, 1] → [0, 1]` with the pointwise topology) is locally arc
connected, since it is a convex subset of a locally convex space. The quotient collapsing the
embedded double arrow to a point is a quotient map, and quotients of locally path connected spaces
are locally path connected. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29CHelly

open TopologyByExample TopologyByExample.CompactHausdorff

/-- Helly space modulo the double arrow is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace HellyModDoubleArrow.Space := by
  have : LocallyInjectivelyPathConnectedSpace Helly.Space
      := Helly.locallyInjectivelyPathConnectedSpace
  have hq : Topology.IsQuotientMap
      (ClosedQuotient.quot (F := HellyModDoubleArrow.doubleArrow)) :=
    ⟨⟨rfl⟩, ClosedQuotient.quot_surjective HellyModDoubleArrow.nonempty_doubleArrow⟩
  exact hq.locallyPathConnectedSpace

end TopologyByExample.OpenProblems.Solutions.Sweep29CHelly

end
end _Consolidated_018

-- Source: Sweep29CRigidPolish.lean
section _Consolidated_019

/-!
# Connectedness of the rigid nowhere locally compact Polish space

The space is the product of Baire space `ℕ → ℕ` with the rigid dendrite, with one point deleted
above each member of a countable set of base points. Since Baire space is uncountable (indeed
every neighbourhood in it is), some base point `b` carries no deleted point, and the whole fibre
`{b} × D` lies in the space; it is a connected set with more than one point, so the space is not
totally disconnected. If the space were locally connected, the component of a point of a full
fibre would be open; but the first-coordinate projection maps it to a connected subset of the
totally disconnected Baire space, so it lies in one fibre, while every neighbourhood of the point
meets another full fibre. Short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29CRigidPolish

open TopologyByExample Set Topology Filter
open TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish

/-- Baire space `ℕ → ℕ` is uncountable (diagonal argument). -/
theorem not_countable_nat_fun : ¬ Countable (ℕ → ℕ) := by
  intro h
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ → ℕ)
  obtain ⟨m, hm⟩ := he fun n ↦ e n n + 1
  have := congrFun hm m
  omega

/-- Every neighbourhood in Baire space contains a point outside a given countable set. -/
theorem exists_mem_notMem {S : Set (ℕ → ℕ)} (hS : S.Countable) {b : ℕ → ℕ} {W : Set (ℕ → ℕ)}
    (hW : W ∈ 𝓝 b) : ∃ c ∈ W, c ∉ S := by
  rw [nhds_pi, Filter.mem_pi] at hW
  obtain ⟨I, hI, t, ht, hsub⟩ := hW
  obtain ⟨N, hN⟩ := hI.bddAbove
  let g : (ℕ → ℕ) → (ℕ → ℕ) := fun f n ↦ if n ≤ N then b n else f (n - (N + 1))
  have hg : Function.Injective g := by
    intro f f' h
    funext m
    have := congrFun h (m + (N + 1))
    simpa [g, show ¬ m + (N + 1) ≤ N by omega] using this
  have hgW : ∀ f, g f ∈ W := fun f ↦ hsub fun i hi ↦ by
    have : i ≤ N := hN hi
    simp only [g, this, ite_true]
    exact mem_of_mem_nhds (ht i)
  by_contra hcon
  push Not at hcon
  have hrange : (range g).Countable := hS.mono (by rintro _ ⟨f, rfl⟩; exact hcon _ (hgW f))
  have : Countable (ℕ → ℕ) := by
    have := hrange.to_subtype
    exact Function.Injective.countable (f := Set.rangeFactorization g)
      (Set.rangeFactorization_injective.mpr hg)
  exact not_countable_nat_fun this


/-- The full fibre over a base point outside the deleted base points. -/
noncomputable def fiberIncl (b : B) (hb : b ∉ range baseSeq) (d : RigidDendrite) : Space :=
  ⟨(b, d), by rintro ⟨n, hn⟩; exact hb ⟨n, congrArg Prod.fst hn⟩⟩

/-- The inclusion of a full fibre is continuous. -/
theorem continuous_fiberIncl (b : B) (hb : b ∉ range baseSeq) : Continuous (fiberIncl b hb) :=
  Continuous.subtype_mk (continuous_const.prodMk continuous_id) _

/-- Some base point carries no deleted point. -/
theorem exists_notMem_range : ∃ b : B, b ∉ range baseSeq := by
  obtain ⟨c, -, hc⟩ := exists_mem_notMem (countable_range baseSeq) (b := 0) univ_mem
  exact ⟨c, hc⟩

/-- The space is not totally disconnected: it contains a full fibre, a copy of the rigid
dendrite. -/
theorem not_totallyDisconnectedSpace : ¬ TotallyDisconnectedSpace Space := by
  intro h
  obtain ⟨b, hb⟩ := exists_notMem_range
  have := RigidDendrite.connectedSpace
  obtain ⟨d, d', hdd'⟩ := RigidDendrite.nontrivial.exists_pair_ne
  have hpc : IsPreconnected (range (fiberIncl b hb)) :=
    isPreconnected_range (continuous_fiberIncl b hb)
  have := h.isTotallyDisconnected_univ _ (subset_univ _) hpc ⟨d, rfl⟩ ⟨d', rfl⟩
  exact hdd' (congrArg (fun z : Space ↦ z.val.2) this)

/-- The space is not locally connected: components lie in single fibres (Baire space is totally
disconnected), and no fibre contains a nonempty open set. -/
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace Space := by
  intro h
  obtain ⟨b, hb⟩ := exists_notMem_range
  obtain ⟨d⟩ := RigidDendrite.nontrivial.to_nonempty
  set x := fiberIncl b hb d
  have hC : connectedComponent x ∈ 𝓝 x :=
    isOpen_connectedComponent.mem_nhds mem_connectedComponent
  obtain ⟨u, hu, hsub⟩ := (mem_nhds_subtype _ _ _).1 hC
  have hu' : (fun c : B ↦ (c, d)) ⁻¹' u ∈ 𝓝 b :=
    (continuous_id.prodMk continuous_const).continuousAt.preimage_mem_nhds hu
  obtain ⟨c, hcu, hc⟩ := exists_mem_notMem ((countable_range baseSeq).insert b) hu'
  have hcb : c ≠ b := fun h ↦ hc (Or.inl h)
  have hcr : c ∉ range baseSeq := fun h ↦ hc (Or.inr h)
  have hy : fiberIncl c hcr d ∈ connectedComponent x := hsub hcu
  have hpc : IsPreconnected ((fun z : Space ↦ z.val.1) '' connectedComponent x) :=
    isPreconnected_connectedComponent.image _ (by fun_prop)
  exact hcb (isTotallyDisconnected_of_totallyDisconnectedSpace _ _ (subset_univ _) hpc
    ⟨_, hy, rfl⟩ ⟨x, mem_connectedComponent, rfl⟩)

end TopologyByExample.OpenProblems.Solutions.Sweep29CRigidPolish

end
end _Consolidated_019

-- Source: Sweep29CZeroDim.lean
section _Consolidated_020

/-!
# Covering dimension at most one by splitting into two zero-dimensional pieces

A separable metric space that is the union of two zero-dimensional subspaces has covering
dimension at most `1` (the library's `PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional`). We
give a slab criterion for zero-dimensionality of a subspace and apply it to:

* the oscillatory graph, split into the countable set of points over the rationals and the points
  over the irrationals, at which the oscillating function is continuous;
* the countable metric hedgehog, split into the countable set of points with rational coordinates
  and the points with an irrational coordinate.

Short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29CZeroDim

open TopologyByExample Set Topology TopologicalSpace Metric

/-- A subspace `S` is zero-dimensional if every neighbourhood of each of its points contains a
slab `{z ∈ S | p ≤ g z ≤ q}` of a continuous real function `g` with `p < g x < q`, where `g`
takes neither value `p` nor `q` on `S` (so the slab is clopen in `S`). -/
theorem zeroDimensionalSpace_of_separating {X : Type*} [TopologicalSpace X] {S : Set X}
    (h : ∀ x ∈ S, ∀ U ∈ 𝓝 x, ∃ g : X → ℝ, Continuous g ∧ ∃ p q : ℝ, p < g x ∧ g x < q ∧
      (∀ z ∈ S, g z ≠ p ∧ g z ≠ q) ∧ ∀ z ∈ S, p ≤ g z → g z ≤ q → z ∈ U) :
    ZeroDimensionalSpace S := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) fun x V hxV hV ↦ ?_
  obtain ⟨U, hU, hUV⟩ := isOpen_induced_iff.1 hV
  have hxU : (x : X) ∈ U := by rw [← hUV] at hxV; exact hxV
  obtain ⟨g, hg, p, q, hp, hq, hne, hsub⟩ := h x x.property U (hU.mem_nhds hxU)
  have hgc : Continuous fun z : S ↦ g z := hg.comp continuous_subtypeVal
  refine ⟨{z : S | g z ∈ Ioo p q}, ⟨?_, isOpen_Ioo.preimage hgc⟩, ⟨hp, hq⟩, ?_⟩
  · have : {z : S | g z ∈ Ioo p q} = {z : S | g z ∈ Icc p q} := by
      ext z
      have := hne z z.property
      simp only [mem_ofPred_eq, mem_Ioo, mem_Icc]
      constructor
      · rintro ⟨h1, h2⟩; exact ⟨h1.le, h2.le⟩
      · rintro ⟨h1, h2⟩; exact ⟨lt_of_le_of_ne h1 (Ne.symm this.1), lt_of_le_of_ne h2 this.2⟩
    rw [this]
    exact isClosed_Icc.preimage hgc
  · rintro z ⟨h1, h2⟩
    rw [← hUV]
    exact hsub z z.property h1.le h2.le

/-- A countable subspace of a completely regular space is zero-dimensional. -/
theorem zeroDimensionalSpace_of_countable {X : Type*} [TopologicalSpace X]
    [CompletelyRegularSpace X] {S : Set X} (hS : S.Countable) : ZeroDimensionalSpace S := by
  have := hS.to_subtype
  refine CompletelyRegularSpace.zeroDimensionalSpace_of_cardinalMk_lt_continuum ?_
  exact (Cardinal.mk_le_aleph0).trans_lt Cardinal.aleph0_lt_continuum

open OscillatoryGraph in
/-- The oscillatory graph has covering dimension at most `1`: it is the union of the countable
set of points over the rationals and the points over the irrationals, where the oscillating
function is continuous, so that the latter set is zero-dimensional. -/
theorem oscillatoryGraph_dimAtMostOne : DimAtMostOneSpace OscillatoryGraph.Space := by
  let T : Set ℝ := range rational ∪ range ((↑) : ℚ → ℝ)
  have hT : T.Countable := (countable_range _).union (countable_range _)
  let S₁ : Set Space := projection ⁻¹' T
  have hS₁ : S₁.Countable := hT.preimage projection_injective
  have : ZeroDimensionalSpace S₁ := zeroDimensionalSpace_of_countable hS₁
  have : ZeroDimensionalSpace (S₁ᶜ : Set Space) := by
    refine zeroDimensionalSpace_of_separating fun x hx U hU ↦ ?_
    have hxT : projection x ∉ T := hx
    have hxr : ∀ n, projection x ≠ rational n := fun n h ↦ hxT (Or.inl ⟨n, h.symm⟩)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hU
    obtain ⟨δ, hδ, hδε⟩ := Metric.continuousAt_iff.1 (continuousAt_oscillation hxr) ε hε
    set η := min δ ε
    have hη : 0 < η := lt_min hδ hε
    obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (show projection x - η / 2 < projection x by linarith)
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show projection x < projection x + η / 2 by linarith)
    refine ⟨projection, continuous_projection, p, q, hp2, hq1, fun z hz ↦ ?_, fun z hz h1 h2 ↦ ?_⟩
    · have hzT : projection z ∉ T := hz
      exact ⟨fun h ↦ hzT (Or.inr ⟨p, h.symm⟩), fun h ↦ hzT (Or.inr ⟨q, h.symm⟩)⟩
    · apply hball
      have hd : |projection z - projection x| < η := by
        rw [abs_lt]; constructor <;> linarith
      have hzx : (z : ℝ × ℝ) = (projection z, oscillation (projection z)) :=
        congrArg Subtype.val (point_projection z).symm
      have hxx : (x : ℝ × ℝ) = (projection x, oscillation (projection x)) :=
        congrArg Subtype.val (point_projection x).symm
      rw [mem_ball, Subtype.dist_eq, hzx, hxx, Prod.dist_eq, max_lt_iff, Real.dist_eq,
        Real.dist_eq]
      refine ⟨hd.trans_le (min_le_right _ _), ?_⟩
      have := hδε (show dist (projection z) (projection x) < δ by
        rw [Real.dist_eq]; exact hd.trans_le (min_le_left _ _))
      rwa [Real.dist_eq] at this
  exact PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional S₁ S₁ᶜ (union_compl_self _)

open TopologyByExample.Spaces.CountableMetricHedgehog in
/-- Every point of the hedgehog is a multiple of a single basis vector. -/
theorem hedgehog_eq_single (x : Hedgehog) : ∃ i, (x : E) = lp.single 1 i ((x : E) i) := by
  by_cases h : ∀ i, (x : E) i = 0
  · refine ⟨0, ?_⟩
    ext j
    rw [h 0, lp.single_zero]
    exact h j
  · push Not at h
    obtain ⟨i, hi⟩ := h
    refine ⟨i, ?_⟩
    ext j
    by_cases hji : j = i
    · subst hji; exact (lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) 1 j _).symm
    · exact ((x.property.2 j i hji).resolve_right hi).trans
        (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i _ hji).symm

open TopologyByExample.Spaces.CountableMetricHedgehog in
/-- A point of the hedgehog with nonzero `i`-th coordinate lies on the `i`-th spine. -/
theorem hedgehog_eq_single_of_ne {x : Hedgehog} {i : ℕ} (hi : (x : E) i ≠ 0) :
    (x : E) = lp.single 1 i ((x : E) i) := by
  ext j
  by_cases hji : j = i
  · subst hji; exact (lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) 1 j _).symm
  · exact ((x.property.2 j i hji).resolve_right hi).trans
      (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i _ hji).symm

open TopologyByExample.Spaces.CountableMetricHedgehog in
/-- The countable metric hedgehog has covering dimension at most `1`: it is the union of the
countable set of points with rational coordinates and the set of points with an irrational
coordinate, which is zero-dimensional (slabs of the nonzero coordinate with rational ends are
clopen in it). -/
theorem hedgehog_dimAtMostOne : DimAtMostOneSpace Hedgehog := by
  have : SecondCountableTopology Hedgehog := by
    have := separable; exact UniformSpace.secondCountable_of_separable Hedgehog
  let Q : Set ℝ := range ((↑) : ℚ → ℝ)
  let S₁ : Set Hedgehog := {x | ∀ i, (x : E) i ∈ Q}
  have hS₁ : S₁.Countable := by
    refine ((countable_range fun p : ℕ × ℚ ↦ (lp.single 1 p.1 (p.2 : ℝ) : E)).preimage
      Subtype.val_injective).mono ?_
    intro x hx
    obtain ⟨i, hi⟩ := hedgehog_eq_single x
    obtain ⟨q, hq⟩ := hx i
    exact ⟨(i, q), by rw [hi, ← hq]⟩
  have : ZeroDimensionalSpace S₁ := zeroDimensionalSpace_of_countable hS₁
  have : ZeroDimensionalSpace (S₁ᶜ : Set Hedgehog) := by
    refine zeroDimensionalSpace_of_separating fun x hx U hU ↦ ?_
    simp only [S₁, mem_compl_iff, mem_ofPred_eq, not_forall] at hx
    obtain ⟨i, hi⟩ := hx
    have hxi0 : (x : E) i ≠ 0 := fun h ↦ hi ⟨0, by simp [h]⟩
    have hxpos : 0 < (x : E) i := lt_of_le_of_ne (x.property.1 i).1 (Ne.symm hxi0)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hU
    set η := min ε ((x : E) i)
    have hη : 0 < η := lt_min hε hxpos
    obtain ⟨p, hp1, hp2⟩ :=
      exists_rat_btwn (show (x : E) i - η / 2 < (x : E) i by linarith)
    obtain ⟨q, hq1, hq2⟩ :=
      exists_rat_btwn (show (x : E) i < (x : E) i + η / 2 by linarith)
    have hp0 : (0 : ℝ) < p := by
      have : η ≤ (x : E) i := min_le_right _ _
      linarith
    have hgc : Continuous fun z : Hedgehog ↦ (z : E) i :=
      (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 1 i).continuous.comp continuous_subtypeVal
    refine ⟨fun z ↦ (z : E) i, hgc, p, q, hp2, hq1, fun z hz ↦ ?_, fun z hz h1 h2 ↦ ?_⟩
    · simp only [S₁, mem_compl_iff, mem_ofPred_eq, not_forall] at hz
      obtain ⟨j, hj⟩ := hz
      by_cases hji : j = i
      · subst hji
        exact ⟨fun h ↦ hj ⟨p, h.symm⟩, fun h ↦ hj ⟨q, h.symm⟩⟩
      · have hzj : (z : E) j ≠ 0 := fun h ↦ hj ⟨0, by simp [h]⟩
        have hzi : (z : E) i = 0 := (z.property.2 i j (Ne.symm hji)).resolve_right hzj
        refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
        · have : (z : E) i = p := h
          linarith
        · have : (z : E) i = q := h
          linarith
    · apply hball
      have h1' : (p : ℝ) ≤ (z : E) i := h1
      have h2' : (z : E) i ≤ q := h2
      have hzi : (z : E) i ≠ 0 := by intro h; linarith
      rw [mem_ball, Subtype.dist_eq, dist_eq_norm, hedgehog_eq_single_of_ne hzi,
        hedgehog_eq_single_of_ne hxi0, ← lp.single_sub,
        lp.norm_single (by norm_num : (0 : ENNReal) < 1), Real.norm_eq_abs, abs_lt]
      have : η ≤ ε := min_le_left _ _
      constructor <;> linarith
  exact PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional S₁ S₁ᶜ (union_compl_self _)

end TopologyByExample.OpenProblems.Solutions.Sweep29CZeroDim

end
end _Consolidated_020

-- Source: Sweep29GFigureEightRP3.lean
section _Consolidated_021

/-!
# The product of the figure eight and real projective three-space

The product `FigureEight × RealProjectiveThreeSpace` is a compact connected CW-complex. Its
fundamental group is the product of a free group of rank two with a group of order two, so it is
neither abelian, finite nor torsion-free; it has a nontrivial third homotopy group, so it is not
aspherical; it has dimension three; a fixed-point-free homeomorphism of the second factor gives
one of the product; and since the figure eight is not an H-space, neither is the product, so the
product admits no topological group structure. Every fact is assembled from the library's
product lemmas.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

open TopologyByExample TopologyByExample.CWManifolds

/-- The witness space `FigureEight × RealProjectiveThreeSpace`. -/
abbrev W : Type := FigureEight × RealProjectiveThreeSpace

private instance : Nonempty RealProjectiveThreeSpace :=
  realProjectiveThreeSpace_nontrivial.to_nonempty

/-- The product is compact. -/
theorem compactSpace : CompactSpace W := by
  have := FigureEight.compactSpace
  infer_instance

/-- The product is connected. -/
theorem preconnectedSpace : PreconnectedSpace W := by
  have := realProjectiveThreeSpace_preconnectedSpace
  infer_instance

/-- The product is a CW-complex. -/
theorem cwComplexSpace : CWComplexSpace W := by
  have := FigureEight.cwComplexSpace
  have := realProjectiveThreeSpace_cwComplexSpace
  have := FigureEight.locallyCompactSpace
  exact CWComplexes.prod_cwComplex_of_locallyCompact_left

/-- The product does not have dimension at most one. -/
theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace W :=
  PolishSpaces.prod_not_dimAtMostOne_of_right realProjectiveThreeSpace_not_dimAtMostOne

/-- The product does not admit an H-space structure. -/
theorem not_admitsHSpaceStructure : ¬AdmitsHSpaceStructure W := fun h ↦
  FigureEight.not_admitsHSpaceStructure (CWComplexes.prod_admitsHSpaceStructure_iff.1 h).1

/-- The product does not admit a topological group structure. -/
theorem not_admitsTopologicalGroupStructure : ¬AdmitsTopologicalGroupStructure W := fun _ ↦
  not_admitsHSpaceStructure (CWComplexes.admitsTopologicalGroupStructure_admitsHSpaceStructure)

/-- The product does not have abelian fundamental group. -/
theorem not_abelianFundamentalGroupSpace : ¬AbelianFundamentalGroupSpace W := fun h ↦
  FigureEight.not_abelianFundamentalGroupSpace (CWComplexes.prod_abelianFundamentalGroup_iff.1 h).1

/-- The product does not have finite fundamental group. -/
theorem not_finiteFundamentalGroupSpace : ¬FiniteFundamentalGroupSpace W := fun h ↦
  FigureEight.not_finiteFundamentalGroupSpace (CWComplexes.prod_finiteFundamentalGroup_iff.1 h).1

/-- The product does not have torsion-free fundamental group. -/
theorem not_torsionFreeFundamentalGroupSpace : ¬TorsionFreeFundamentalGroupSpace W := fun h ↦
  realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
    (CWComplexes.prod_torsionFreeFundamentalGroup_iff.1 h).2

/-- The product is not aspherical. -/
theorem not_asphericalSpace : ¬AsphericalSpace W := fun h ↦
  realProjectiveThreeSpace_not_aspherical (CWComplexes.prod_aspherical_iff.1 h).2

/-- The product does not have the homeomorphism fixed-point property. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty W := fun _ ↦
  realProjectiveThreeSpace_not_homeomorphismFixedPointProperty
    (HomeoGroups.prod_hfpp_reflects (X := FigureEight) (Y := RealProjectiveThreeSpace)).2

end TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

end
end _Consolidated_021

-- Source: Sweep29GNonHausdorff.lean
section _Consolidated_022

/-!
# Small non-Hausdorff $T_1$ witnesses

This file builds four small $T_1$ spaces used to answer frontier rows of the non-Hausdorff
topology and domain theory study.

* `DenseIsolatedCofinite`: two copies of `ℕ`, where a set is open when it lies in the first copy
  or is cofinite. The first copy is a dense set of isolated points, so the space is Baire; it is
  countable and second countable; the second copy is a closed set carrying the cofinite topology,
  and its tails form a filtered family of compact sets with empty intersection, so the space is
  not well-filtered.
* `UltraDenseIsolated`: two copies of `ℕ`, where a nonempty set meeting the second copy is open
  when its traces on both copies belong to a fixed free ultrafilter. It is countable and Baire,
  its compact sets are finite (so it is a KC-space), and the second copy is an irreducible closed
  set with no generic point, so it is not sober.
* `RatCofinitePoint`: the rationals with one extra point whose neighbourhoods are the cofinite
  sets containing it. It is compact and second countable but not core-compact, since its open
  subspace `ℚ` is not locally compact.
* `RealCocountableCofinitePoint`: the reals with the co-countable topology and one extra point
  whose neighbourhoods are the cofinite sets containing it. It is compact and well-filtered but
  not sober: the whole space is irreducible without a generic point.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

open TopologyByExample

/-! ### General lemmas -/

/-- In a $T_1$ space every set is saturated. -/
theorem isSaturated_of_t1Space {X : Type*} [TopologicalSpace X] [T1Space X] (S : Set X) :
    IsSaturated S :=
  isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ by
    have hEq : a = b := by simpa [SpecLE] using hab
    exact hEq ▸ ha

/-- A set containing a point all of whose open neighbourhoods are cofinite is compact. -/
theorem isCompact_of_mem_of_cofinite {X : Type*} [TopologicalSpace X] {p : X} {s : Set X}
    (hp : p ∈ s) (h : ∀ U : Set X, IsOpen U → p ∈ U → Uᶜ.Finite) : IsCompact s := by
  rw [isCompact_iff_finite_subcover]
  intro ι U hU hs
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hs hp)
  have hF : ((U i₀)ᶜ ∩ s).Finite := (h _ (hU i₀) hi₀).inter_of_left s
  have : Nonempty ι := ⟨i₀⟩
  choose! j hj using fun y (hy : y ∈ s) ↦ mem_iUnion.1 (hs hy)
  classical
  refine ⟨insert i₀ (hF.toFinset.image j), fun y hy ↦ ?_⟩
  by_cases hyU : y ∈ U i₀
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hyU⟩
  · refine mem_iUnion₂.2 ⟨j y, Finset.mem_insert_of_mem (Finset.mem_image_of_mem j ?_), hj y hy⟩
    simp [hyU, hy]

/-! ### `DenseIsolatedCofinite` -/

/-- Two copies of `ℕ`: a set is open when it lies in the first copy or is cofinite. -/
def DenseIsolatedCofinite : Type := ℕ ⊕ ℕ

namespace DenseIsolatedCofinite

/-- The isolated points (first copy). -/
def a (n : ℕ) : DenseIsolatedCofinite := Sum.inl n

/-- The points of the second copy. -/
def b (n : ℕ) : DenseIsolatedCofinite := Sum.inr n

theorem a_injective : Function.Injective a := Sum.inl_injective

theorem b_injective : Function.Injective b := Sum.inr_injective

theorem b_notMem_range_a (n : ℕ) : b n ∉ range a := by
  rintro ⟨m, h⟩
  exact Sum.inl_ne_inr h

instance : Countable DenseIsolatedCofinite := inferInstanceAs (Countable (ℕ ⊕ ℕ))

instance : TopologicalSpace DenseIsolatedCofinite where
  IsOpen U := U ⊆ range a ∨ Uᶜ.Finite
  isOpen_univ := Or.inr (by simp)
  isOpen_inter U V hU hV := by
    rcases hU with hU | hU
    · exact Or.inl (inter_subset_left.trans hU)
    rcases hV with hV | hV
    · exact Or.inl (inter_subset_right.trans hV)
    · exact Or.inr (by rw [compl_inter]; exact hU.union hV)
  isOpen_sUnion S hS := by
    by_cases h : ∃ U ∈ S, Uᶜ.Finite
    · obtain ⟨U, hUS, hU⟩ := h
      exact Or.inr (hU.subset (compl_subset_compl.2 (subset_sUnion_of_mem hUS)))
    · push Not at h
      exact Or.inl (sUnion_subset fun U hU ↦ (hS U hU).resolve_right (h U hU))

theorem isOpen_iff {U : Set DenseIsolatedCofinite} : IsOpen U ↔ U ⊆ range a ∨ Uᶜ.Finite :=
  Iff.rfl

theorem isOpen_singleton_a (n : ℕ) : IsOpen ({a n} : Set DenseIsolatedCofinite) :=
  Or.inl (singleton_subset_iff.2 ⟨n, rfl⟩)

theorem compl_finite_of_b_mem {U : Set DenseIsolatedCofinite} (hU : IsOpen U) {n : ℕ}
    (hn : b n ∈ U) : Uᶜ.Finite :=
  hU.resolve_left fun hs ↦ b_notMem_range_a n (hs hn)

instance : T1Space DenseIsolatedCofinite :=
  ⟨fun x ↦ ⟨Or.inr (by rw [compl_compl]; exact finite_singleton x)⟩⟩

instance : SecondCountableTopology DenseIsolatedCofinite := by
  let B : Set (Set DenseIsolatedCofinite) := range (fun n ↦ {a n}) ∪ {U | Uᶜ.Finite}
  have hB : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro U (⟨n, rfl⟩ | hU)
      · exact isOpen_singleton_a n
      · exact Or.inr hU
    · intro x U hx hU
      rcases hU with hU | hU
      · obtain ⟨n, rfl⟩ := hU hx
        exact ⟨{a n}, Or.inl ⟨n, rfl⟩, rfl, singleton_subset_iff.2 hx⟩
      · exact ⟨U, Or.inr hU, hx, subset_rfl⟩
  refine hB.secondCountableTopology ((countable_range _).union ?_)
  refine ((countable_ofPred_finite_subset countable_univ).image compl).mono ?_
  intro U hU
  exact ⟨Uᶜ, ⟨hU, subset_univ _⟩, compl_compl U⟩

theorem dense_range_a : Dense (range a) := by
  refine dense_iff_inter_open.2 fun U hU hne ↦ ?_
  rcases hU with hU | hU
  · obtain ⟨x, hx⟩ := hne
    exact ⟨x, hx, hU hx⟩
  · obtain ⟨x, hxa, hxU⟩ := ((infinite_range_of_injective a_injective).sdiff hU).nonempty
    exact ⟨x, not_not.1 hxU, hxa⟩

instance : BaireSpace DenseIsolatedCofinite := by
  refine ⟨fun f hfo hfd ↦ dense_range_a.mono ?_⟩
  rintro _ ⟨k, rfl⟩
  refine mem_iInter.2 fun n ↦ ?_
  obtain ⟨y, hy, hyf⟩ := (hfd n).inter_open_nonempty {a k} (isOpen_singleton_a k)
    (singleton_nonempty _)
  rw [mem_singleton_iff] at hy
  exact hy ▸ hyf

/-- `DenseIsolatedCofinite` is not well-filtered: the tails of the second copy are compact,
filtered, and have empty intersection. -/
theorem not_wellFilteredSpace : ¬WellFilteredSpace DenseIsolatedCofinite := by
  intro hwf
  let L : ℕ → Set DenseIsolatedCofinite := fun N ↦ b '' Ici N
  have hLc : ∀ N, IsCompact (L N) := fun N ↦
    isCompact_of_mem_of_cofinite ⟨N, mem_Ici.2 le_rfl, rfl⟩ fun _ hU hb ↦
      compl_finite_of_b_mem hU hb
  have hdir : DirectedOn (· ⊇ ·) (range L) := by
    rintro _ ⟨M, rfl⟩ _ ⟨N, rfl⟩
    exact ⟨L (max M N), ⟨_, rfl⟩, image_mono (Ici_subset_Ici.2 (le_max_left M N)),
      image_mono (Ici_subset_Ici.2 (le_max_right M N))⟩
  have hinter : ⋂₀ range L ⊆ ∅ := by
    intro y hy
    simp only [mem_sInter, mem_range, forall_exists_index, forall_apply_eq_imp_iff] at hy
    obtain ⟨k, -, rfl⟩ := hy 0
    obtain ⟨m, hm, hmk⟩ := hy (k + 1)
    have := b_injective hmk
    rw [mem_Ici] at hm
    omega
  obtain ⟨K, ⟨N, rfl⟩, hK⟩ := hwf.exists_subset_of_sInter_subset (range L) (range_nonempty L)
    hdir (by rintro _ ⟨N, rfl⟩; exact ⟨hLc N, isSaturated_of_t1Space _⟩) ∅ isOpen_empty hinter
  exact hK ⟨N, mem_Ici.2 le_rfl, rfl⟩

/-- `DenseIsolatedCofinite` is not sober. -/
theorem not_soberSpace : ¬SoberSpace DenseIsolatedCofinite := fun _ ↦
  not_wellFilteredSpace wellFilteredSpace_of_soberSpace

end DenseIsolatedCofinite

/-! ### `UltraDenseIsolated` -/

/-- The fixed free ultrafilter on `ℕ`. -/
noncomputable abbrev 𝓤 : Filter ℕ := ↑(hyperfilter ℕ)

/-- Two copies of `ℕ`: a set is open when it misses the second copy, or when its traces on both
copies belong to the free ultrafilter `𝓤`. -/
def UltraDenseIsolated : Type := ℕ ⊕ ℕ

namespace UltraDenseIsolated

/-- The isolated points (first copy). -/
def a (n : ℕ) : UltraDenseIsolated := Sum.inl n

/-- The points of the second copy. -/
def b (n : ℕ) : UltraDenseIsolated := Sum.inr n

theorem a_injective : Function.Injective a := Sum.inl_injective

theorem b_injective : Function.Injective b := Sum.inr_injective

theorem a_ne_b (m n : ℕ) : a m ≠ b n := Sum.inl_ne_inr

theorem a_or_b (x : UltraDenseIsolated) : (∃ k, x = a k) ∨ ∃ m, x = b m := by
  change ℕ ⊕ ℕ at x
  rcases x with k | m
  exacts [Or.inl ⟨k, rfl⟩, Or.inr ⟨m, rfl⟩]

instance : Countable UltraDenseIsolated := inferInstanceAs (Countable (ℕ ⊕ ℕ))

instance : TopologicalSpace UltraDenseIsolated where
  IsOpen U := b ⁻¹' U = ∅ ∨ (b ⁻¹' U ∈ 𝓤 ∧ a ⁻¹' U ∈ 𝓤)
  isOpen_univ := Or.inr ⟨univ_mem, univ_mem⟩
  isOpen_inter U V hU hV := by
    rcases hU with hU | hU
    · exact Or.inl (by rw [preimage_inter, hU, empty_inter])
    rcases hV with hV | hV
    · exact Or.inl (by rw [preimage_inter, hV, inter_empty])
    · exact Or.inr ⟨inter_mem hU.1 hV.1, inter_mem hU.2 hV.2⟩
  isOpen_sUnion S hS := by
    by_cases h : ∃ U ∈ S, b ⁻¹' U ≠ ∅
    · obtain ⟨U, hUS, hU⟩ := h
      have hU' := (hS U hUS).resolve_left hU
      exact Or.inr ⟨mem_of_superset hU'.1 (preimage_mono (subset_sUnion_of_mem hUS)),
        mem_of_superset hU'.2 (preimage_mono (subset_sUnion_of_mem hUS))⟩
    · push Not at h
      refine Or.inl (eq_empty_iff_forall_notMem.2 fun n hn ↦ ?_)
      obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 hn
      exact (eq_empty_iff_forall_notMem.1 (h U hUS) n) hU

theorem isOpen_iff {U : Set UltraDenseIsolated} :
    IsOpen U ↔ b ⁻¹' U = ∅ ∨ (b ⁻¹' U ∈ 𝓤 ∧ a ⁻¹' U ∈ 𝓤) :=
  Iff.rfl

theorem preimage_b_singleton_a (k : ℕ) : b ⁻¹' ({a k} : Set UltraDenseIsolated) = ∅ :=
  eq_empty_iff_forall_notMem.2 fun n hn ↦ a_ne_b k n (mem_singleton_iff.1 hn).symm

theorem isOpen_singleton_a (k : ℕ) : IsOpen ({a k} : Set UltraDenseIsolated) :=
  Or.inl (preimage_b_singleton_a k)

instance : T1Space UltraDenseIsolated := by
  refine ⟨fun x ↦ ⟨Or.inr ⟨?_, ?_⟩⟩⟩
  · rw [preimage_compl]
    exact compl_mem_hyperfilter_of_finite ((finite_singleton x).preimage b_injective.injOn)
  · rw [preimage_compl]
    exact compl_mem_hyperfilter_of_finite ((finite_singleton x).preimage a_injective.injOn)

theorem dense_range_a : Dense (range a) := by
  refine dense_iff_inter_open.2 fun U hU hne ↦ ?_
  rcases hU with hU | hU
  · obtain ⟨x, hx⟩ := hne
    rcases a_or_b x with ⟨k, rfl⟩ | ⟨m, rfl⟩
    · exact ⟨a k, hx, k, rfl⟩
    · exact absurd (show m ∈ b ⁻¹' U from hx) (by rw [hU]; exact notMem_empty m)
  · obtain ⟨k, hk⟩ := Filter.nonempty_of_mem hU.2
    exact ⟨a k, hk, k, rfl⟩

instance : BaireSpace UltraDenseIsolated := by
  refine ⟨fun f hfo hfd ↦ dense_range_a.mono ?_⟩
  rintro _ ⟨k, rfl⟩
  refine mem_iInter.2 fun n ↦ ?_
  obtain ⟨y, hy, hyf⟩ := (hfd n).inter_open_nonempty {a k} (isOpen_singleton_a k)
    (singleton_nonempty _)
  rw [mem_singleton_iff] at hy
  exact hy ▸ hyf

/-- An infinite set of naturals contains an infinite subset outside the free ultrafilter. -/
theorem exists_infinite_subset_notMem {S : Set ℕ} (hS : S.Infinite) :
    ∃ T ⊆ S, T.Infinite ∧ T ∉ 𝓤 := by
  let e := hS.natEmbedding
  let E : Set ℕ := (fun n ↦ (e (2 * n) : ℕ)) '' univ
  let O : Set ℕ := (fun n ↦ (e (2 * n + 1) : ℕ)) '' univ
  have hEinj : Function.Injective fun n ↦ (e (2 * n) : ℕ) := fun m n h ↦ by
    have := e.injective (Subtype.ext h)
    omega
  have hOinj : Function.Injective fun n ↦ (e (2 * n + 1) : ℕ) := fun m n h ↦ by
    have := e.injective (Subtype.ext h)
    omega
  have hEsub : E ⊆ S := by rintro _ ⟨n, -, rfl⟩; exact (e _).property
  have hOsub : O ⊆ S := by rintro _ ⟨n, -, rfl⟩; exact (e _).property
  have hdisj : E ∩ O = ∅ := by
    refine eq_empty_iff_forall_notMem.2 ?_
    rintro _ ⟨⟨m, -, rfl⟩, ⟨n, -, h⟩⟩
    have := e.injective (Subtype.ext h)
    omega
  by_cases hE : E ∈ 𝓤
  · refine ⟨O, hOsub, infinite_univ.image hOinj.injOn, fun hO ↦ ?_⟩
    have := inter_mem hE hO
    rw [hdisj] at this
    exact Filter.empty_mem_iff_bot.1 this |> (NeBot.ne inferInstance)
  · exact ⟨E, hEsub, infinite_univ.image hEinj.injOn, hE⟩

/-- If an injective `f` sends the complement of each ultrafilter set to a closed set, a set
whose `f`-trace is infinite is not compact. -/
theorem not_isCompact_aux (f : ℕ → UltraDenseIsolated) (hf : Function.Injective f)
    (hopen : ∀ S ∈ 𝓤, IsOpen (f '' Sᶜ)ᶜ) {K : Set UltraDenseIsolated} (hK : IsCompact K)
    (hinf : (f ⁻¹' K).Infinite) : False := by
  obtain ⟨T, hTK, hTinf, hTU⟩ := exists_infinite_subset_notMem hinf
  let U : T → Set UltraDenseIsolated := fun k ↦ (f '' (T \ {(k : ℕ)}))ᶜ
  have hUo : ∀ k, IsOpen (U k) := fun k ↦ by
    have := hopen (T \ {(k : ℕ)})ᶜ (mem_of_superset (Ultrafilter.compl_mem_iff_notMem.2 hTU)
      (compl_subset_compl.2 sdiff_subset))
    rwa [compl_compl] at this
  have hT0 : T.Nonempty := hTinf.nonempty
  have hcov : K ⊆ ⋃ k, U k := by
    intro y hy
    by_cases hyT : ∃ k ∈ T, f k = y
    · obtain ⟨k, hk, rfl⟩ := hyT
      refine mem_iUnion.2 ⟨⟨k, hk⟩, ?_⟩
      rintro ⟨n, ⟨-, hn⟩, hnk⟩
      exact hn (hf hnk)
    · obtain ⟨k₀, hk₀⟩ := hT0
      refine mem_iUnion.2 ⟨⟨k₀, hk₀⟩, ?_⟩
      rintro ⟨n, ⟨hn, -⟩, rfl⟩
      exact hyT ⟨n, hn, rfl⟩
  obtain ⟨t, ht⟩ := isCompact_iff_finite_subcover.1 hK U hUo hcov
  obtain ⟨k, hkT, hkt⟩ := (hTinf.sdiff (t.finite_toSet.image Subtype.val)).nonempty
  obtain ⟨j, hj, hkj⟩ := mem_iUnion₂.1 (ht (hTK hkT))
  refine hkj ⟨k, ⟨hkT, fun hk ↦ hkt ⟨j, hj, ?_⟩⟩, rfl⟩
  exact (mem_singleton_iff.1 hk).symm

/-- Compact subsets of `UltraDenseIsolated` are finite. -/
theorem finite_of_isCompact {K : Set UltraDenseIsolated} (hK : IsCompact K) : K.Finite := by
  have ha : (a ⁻¹' K).Finite := by
    by_contra h
    refine not_isCompact_aux a a_injective (fun S hS ↦ Or.inr ⟨?_, ?_⟩) hK h
    · rw [preimage_compl]
      refine mem_of_superset univ_mem fun n _ ⟨m, _, hm⟩ ↦ a_ne_b m n hm
    · rw [preimage_compl, preimage_image_eq _ a_injective, compl_compl]
      exact hS
  have hb : (b ⁻¹' K).Finite := by
    by_contra h
    refine not_isCompact_aux b b_injective (fun S hS ↦ Or.inr ⟨?_, ?_⟩) hK h
    · rw [preimage_compl, preimage_image_eq _ b_injective, compl_compl]
      exact hS
    · rw [preimage_compl]
      refine mem_of_superset univ_mem fun n _ ⟨m, _, hm⟩ ↦ a_ne_b n m hm.symm
  refine ((ha.image a).union (hb.image b)).subset fun x hx ↦ ?_
  rcases a_or_b x with ⟨k, rfl⟩ | ⟨m, rfl⟩
  · exact Or.inl ⟨k, hx, rfl⟩
  · exact Or.inr ⟨m, hx, rfl⟩

instance : KCSpace UltraDenseIsolated :=
  ⟨fun _ hK ↦ (finite_of_isCompact hK).isClosed⟩

/-- `UltraDenseIsolated` is not sober: the second copy is an irreducible closed set with no
generic point. -/
theorem not_soberSpace : ¬SoberSpace UltraDenseIsolated := by
  intro hs
  have hcl : IsClosed (range b) := by
    refine ⟨Or.inl (eq_empty_iff_forall_notMem.2 fun n hn ↦ hn ⟨n, rfl⟩)⟩
  have hirr : IsIrreducible (range b) := by
    refine ⟨range_nonempty b, fun U V hU hV ⟨_, ⟨m, rfl⟩, hmU⟩ ⟨_, ⟨n, rfl⟩, hnV⟩ ↦ ?_⟩
    have hU' := hU.resolve_left (Set.ne_empty_iff_nonempty.2 ⟨m, hmU⟩)
    have hV' := hV.resolve_left (Set.ne_empty_iff_nonempty.2 ⟨n, hnV⟩)
    obtain ⟨k, hkU, hkV⟩ := Filter.nonempty_of_mem (inter_mem hU'.1 hV'.1)
    exact ⟨b k, ⟨k, rfl⟩, hkU, hkV⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr hcl
  have h1 : range b = {x} := by rw [← hx.def, closure_singleton]
  have h0 : b 0 = b 1 := by
    have e0 : b 0 ∈ ({x} : Set UltraDenseIsolated) := h1 ▸ ⟨0, rfl⟩
    have e1 : b 1 ∈ ({x} : Set UltraDenseIsolated) := h1 ▸ ⟨1, rfl⟩
    rw [mem_singleton_iff] at e0 e1
    rw [e0, e1]
  exact absurd (b_injective h0) (by norm_num)

end UltraDenseIsolated

/-! ### `RatCofinitePoint` -/

/-- The rationals with one extra point whose open neighbourhoods are the cofinite sets containing
it; the rationals form an open subspace. -/
def RatCofinitePoint : Type := Option ℚ

namespace RatCofinitePoint

/-- The embedding of the rationals. -/
def q (t : ℚ) : RatCofinitePoint := some t

/-- The extra point. -/
def pt : RatCofinitePoint := none

instance : Countable RatCofinitePoint := inferInstanceAs (Countable (Option ℚ))

theorem q_injective : Function.Injective q := Option.some_injective ℚ

theorem q_ne_pt (t : ℚ) : q t ≠ pt := Option.some_ne_none t

theorem q_or_pt (x : RatCofinitePoint) : (∃ t, x = q t) ∨ x = pt := by
  change Option ℚ at x
  rcases x with _ | t
  exacts [Or.inr rfl, Or.inl ⟨t, rfl⟩]

instance : TopologicalSpace RatCofinitePoint where
  IsOpen U := IsOpen (q ⁻¹' U) ∧ (pt ∈ U → Uᶜ.Finite)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp⟩
  isOpen_inter U V hU hV :=
    ⟨hU.1.inter hV.1, fun h ↦ by rw [compl_inter]; exact (hU.2 h.1).union (hV.2 h.2)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun h ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
      exact ((hS U hUS).2 hU).subset (compl_subset_compl.2 (subset_sUnion_of_mem hUS))

theorem isOpen_iff {U : Set RatCofinitePoint} :
    IsOpen U ↔ IsOpen (q ⁻¹' U) ∧ (pt ∈ U → Uᶜ.Finite) :=
  Iff.rfl

instance : T1Space RatCofinitePoint := by
  refine ⟨fun x ↦ ⟨⟨?_, fun _ ↦ by rw [compl_compl]; exact finite_singleton x⟩⟩⟩
  rw [preimage_compl]
  exact ((finite_singleton x).preimage q_injective.injOn).isClosed.isOpen_compl

instance : CompactSpace RatCofinitePoint :=
  ⟨isCompact_of_mem_of_cofinite (mem_univ pt) fun _ hU h ↦ hU.2 h⟩

theorem isOpen_image_q {V : Set ℚ} (hV : IsOpen V) : IsOpen (q '' V) := by
  refine ⟨by rwa [preimage_image_eq _ q_injective], ?_⟩
  rintro ⟨t, -, ht⟩
  exact absurd ht (q_ne_pt t)

instance : SecondCountableTopology RatCofinitePoint := by
  obtain ⟨B, hBc, -, hB⟩ := exists_countable_basis ℚ
  let C : Set (Set RatCofinitePoint) := image q '' B ∪ {U | pt ∈ U ∧ Uᶜ.Finite}
  have hC : IsTopologicalBasis C := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro U (⟨V, hV, rfl⟩ | ⟨-, hfin⟩)
      · exact isOpen_image_q (hB.isOpen hV)
      · refine ⟨?_, fun _ ↦ hfin⟩
        rw [← compl_compl U, preimage_compl]
        exact (hfin.preimage q_injective.injOn).isClosed.isOpen_compl
    · intro x U hx hU
      rcases q_or_pt x with ⟨t, rfl⟩ | rfl
      · obtain ⟨V, hV, htV, hVU⟩ :=
          hB.exists_subset_of_mem_open (show t ∈ q ⁻¹' U from hx) hU.1
        exact ⟨q '' V, Or.inl ⟨V, hV, rfl⟩, ⟨t, htV, rfl⟩, image_subset_iff.2 hVU⟩
      · exact ⟨U, Or.inr ⟨hx, hU.2 hx⟩, hx, subset_rfl⟩
  refine hC.secondCountableTopology ((hBc.image _).union ?_)
  refine ((countable_ofPred_finite_subset countable_univ).image compl).mono ?_
  rintro U ⟨-, hU⟩
  exact ⟨Uᶜ, ⟨hU, subset_univ _⟩, compl_compl U⟩

/-- `RatCofinitePoint` is not core-compact: core-compactness would pass to the open subspace `ℚ`,
which is Hausdorff and hence would be locally compact. -/
theorem not_coreCompactSpace : ¬CoreCompactSpace RatCofinitePoint := by
  intro hcc
  have hccQ : CoreCompactSpace ℚ := by
    refine ⟨fun U hU t ht ↦ ?_⟩
    obtain ⟨V, hVo, htV, hVU, hway⟩ :=
      hcc.exists_wayBelowOpen (q '' U) (isOpen_image_q hU) (q t) ⟨t, ht, rfl⟩
    refine ⟨q ⁻¹' V, hVo.1, htV, fun v hv ↦ ?_, fun 𝒰 h𝒰 hU𝒰 ↦ ?_⟩
    · obtain ⟨w, hw, hwv⟩ := hVU hv
      exact q_injective hwv ▸ hw
    · obtain ⟨ℱ, hℱ𝒰, hℱfin, hVℱ⟩ := hway (image q '' 𝒰)
        (by rintro _ ⟨W, hW, rfl⟩; exact isOpen_image_q (h𝒰 W hW)) (by
          rintro _ ⟨u, hu, rfl⟩
          obtain ⟨W, hW, huW⟩ := mem_sUnion.1 (hU𝒰 hu)
          exact mem_sUnion.2 ⟨q '' W, ⟨W, hW, rfl⟩, u, huW, rfl⟩)
      refine ⟨𝒰 ∩ image q ⁻¹' ℱ, inter_subset_left,
        (hℱfin.preimage (image_injective.2 q_injective).injOn).inter_of_right 𝒰,
        fun v hv ↦ ?_⟩
      obtain ⟨W', hW'ℱ, hvW'⟩ := mem_sUnion.1 (hVℱ hv)
      obtain ⟨W, hW, rfl⟩ := hℱ𝒰 hW'ℱ
      obtain ⟨w, hw, hwv⟩ := hvW'
      exact mem_sUnion.2 ⟨W, ⟨hW, hW'ℱ⟩, q_injective hwv ▸ hw⟩
  have : SoberSpace ℚ := soberSpace_of_t2Space
  have : LocallyCompactSpace ℚ := locallyCompactSpace_of_sober_of_coreCompact
  exact Rationals.not_weaklyLocallyCompactSpace inferInstance

/-- `RatCofinitePoint` is not locally compact. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace RatCofinitePoint := fun _ ↦
  not_coreCompactSpace coreCompactSpace_of_locallyCompactSpace

end RatCofinitePoint

/-! ### `RealCocountableCofinitePoint` -/

/-- The reals with the co-countable topology and one extra point whose open neighbourhoods are
the cofinite sets containing it. -/
def RealCocountableCofinitePoint : Type := Option ℝ

namespace RealCocountableCofinitePoint

/-- The embedding of the reals. -/
def r (t : ℝ) : RealCocountableCofinitePoint := some t

/-- The extra point. -/
def pt : RealCocountableCofinitePoint := none

instance : Nonempty RealCocountableCofinitePoint := ⟨pt⟩

theorem r_injective : Function.Injective r := Option.some_injective ℝ

theorem r_ne_pt (t : ℝ) : r t ≠ pt := Option.some_ne_none t

theorem r_or_pt (x : RealCocountableCofinitePoint) : (∃ t, x = r t) ∨ x = pt := by
  change Option ℝ at x
  rcases x with _ | t
  exacts [Or.inr rfl, Or.inl ⟨t, rfl⟩]

instance : TopologicalSpace RealCocountableCofinitePoint where
  IsOpen U := (r ⁻¹' U = ∅ ∨ (r ⁻¹' U)ᶜ.Countable) ∧ (pt ∈ U → Uᶜ.Finite)
  isOpen_univ := ⟨Or.inr (by simp), fun _ ↦ by simp⟩
  isOpen_inter U V hU hV := by
    refine ⟨?_, fun h ↦ by rw [compl_inter]; exact (hU.2 h.1).union (hV.2 h.2)⟩
    rcases hU.1 with h | h
    · exact Or.inl (by rw [preimage_inter, h, empty_inter])
    rcases hV.1 with h' | h'
    · exact Or.inl (by rw [preimage_inter, h', inter_empty])
    · exact Or.inr (by rw [preimage_inter, compl_inter]; exact h.union h')
  isOpen_sUnion S hS := by
    refine ⟨?_, fun h ↦ ?_⟩
    · by_cases h : ∃ U ∈ S, r ⁻¹' U ≠ ∅
      · obtain ⟨U, hUS, hU⟩ := h
        exact Or.inr (((hS U hUS).1.resolve_left hU).mono
          (compl_subset_compl.2 (preimage_mono (subset_sUnion_of_mem hUS))))
      · push Not at h
        refine Or.inl (eq_empty_iff_forall_notMem.2 fun n hn ↦ ?_)
        obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 hn
        exact (eq_empty_iff_forall_notMem.1 (h U hUS) n) hU
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
      exact ((hS U hUS).2 hU).subset (compl_subset_compl.2 (subset_sUnion_of_mem hUS))

theorem isOpen_iff {U : Set RealCocountableCofinitePoint} :
    IsOpen U ↔ (r ⁻¹' U = ∅ ∨ (r ⁻¹' U)ᶜ.Countable) ∧ (pt ∈ U → Uᶜ.Finite) :=
  Iff.rfl

instance : T1Space RealCocountableCofinitePoint := by
  refine ⟨fun x ↦ ⟨⟨Or.inr ?_, fun _ ↦ by rw [compl_compl]; exact finite_singleton x⟩⟩⟩
  rw [preimage_compl, compl_compl]
  exact ((finite_singleton x).preimage r_injective.injOn).countable

instance : CompactSpace RealCocountableCofinitePoint :=
  ⟨isCompact_of_mem_of_cofinite (mem_univ pt) fun _ hU h ↦ hU.2 h⟩

/-- A compact set missing the extra point is finite. -/
theorem finite_of_isCompact {K : Set RealCocountableCofinitePoint} (hK : IsCompact K)
    (hinf : pt ∉ K) : K.Finite := by
  have hKr : K = r '' (r ⁻¹' K) := by
    refine (image_preimage_subset r K).antisymm' fun x hx ↦ ?_
    rcases r_or_pt x with ⟨t, rfl⟩ | rfl
    · exact ⟨t, hx, rfl⟩
    · exact absurd hx hinf
  rw [hKr]
  refine Finite.image r (not_not.1 fun hS ↦ ?_)
  let e := Set.Infinite.natEmbedding _ hS
  let T : Set ℝ := range fun n ↦ (e n : ℝ)
  have hTinf : T.Infinite :=
    infinite_range_of_injective fun m n h ↦ e.injective (Subtype.ext h)
  have hTK : T ⊆ r ⁻¹' K := by rintro _ ⟨n, rfl⟩; exact (e n).property
  let U : T → Set RealCocountableCofinitePoint := fun k ↦ r '' (T \ {(k : ℝ)})ᶜ
  have hUo : ∀ k, IsOpen (U k) := fun k ↦ by
    refine ⟨Or.inr ?_, fun ⟨t, _, ht⟩ ↦ absurd ht (r_ne_pt t)⟩
    rw [preimage_image_eq _ r_injective, compl_compl]
    exact (countable_range _).mono sdiff_subset
  have hcov : K ⊆ ⋃ k, U k := by
    intro y hy
    rcases r_or_pt y with ⟨t, rfl⟩ | rfl
    · by_cases htT : t ∈ T
      · exact mem_iUnion.2 ⟨⟨t, htT⟩, t, (fun h ↦ h.2 rfl), rfl⟩
      · obtain ⟨k₀, hk₀⟩ := hTinf.nonempty
        exact mem_iUnion.2 ⟨⟨k₀, hk₀⟩, t, (fun h ↦ htT h.1), rfl⟩
    · exact absurd hy hinf
  obtain ⟨t, ht⟩ := isCompact_iff_finite_subcover.1 hK U hUo hcov
  obtain ⟨k, hkT, hkt⟩ := (hTinf.sdiff (t.finite_toSet.image Subtype.val)).nonempty
  obtain ⟨j, hj, hkj⟩ := mem_iUnion₂.1 (ht (hTK hkT))
  obtain ⟨k', hk', hk'k⟩ := hkj
  have hkk' := r_injective hk'k
  subst hkk'
  refine hk' ⟨hkT, fun hk ↦ hkt ⟨j, hj, ?_⟩⟩
  exact (mem_singleton_iff.1 hk).symm

instance : WellFilteredSpace RealCocountableCofinitePoint := by
  refine ⟨fun 𝒦 hne hdir h𝒦 U hU hsub ↦ ?_⟩
  have key : ∃ K₀ ∈ 𝒦, (K₀ \ U).Finite := by
    by_cases h : ∃ K₀ ∈ 𝒦, pt ∉ K₀
    · obtain ⟨K₀, hK₀, hinf⟩ := h
      exact ⟨K₀, hK₀, (finite_of_isCompact (h𝒦 K₀ hK₀).1 hinf).subset sdiff_subset⟩
    · push Not at h
      obtain ⟨K₀, hK₀⟩ := hne
      have hinfU : pt ∈ U := hsub (mem_sInter.2 h)
      exact ⟨K₀, hK₀, (hU.2 hinfU).subset fun y hy ↦ hy.2⟩
  obtain ⟨K₀, hK₀, hfin⟩ := key
  suffices H : ∀ F : Set RealCocountableCofinitePoint, F.Finite →
      ∀ K ∈ 𝒦, K \ U ⊆ F → ∃ K' ∈ 𝒦, K' ⊆ U from H _ hfin K₀ hK₀ subset_rfl
  intro F hF
  induction F, hF using Set.Finite.induction_on with
  | empty =>
    intro K hK hKU
    exact ⟨K, hK, fun y hy ↦ by_contra fun h ↦ hKU ⟨hy, h⟩⟩
  | @insert y F hyF hF ih =>
    intro K hK hKU
    by_cases hyU : y ∈ U
    · exact ih K hK fun z hz ↦ (hKU hz).resolve_left fun h ↦ hz.2 (h ▸ hyU)
    · have hy : y ∉ ⋂₀ 𝒦 := fun h ↦ hyU (hsub h)
      obtain ⟨Ky, hKy, hyKy⟩ : ∃ Ky ∈ 𝒦, y ∉ Ky := by simpa [mem_sInter] using hy
      obtain ⟨K', hK', hKK', hKyK'⟩ := hdir K hK Ky hKy
      refine ih K' hK' fun z hz ↦ (hKU ⟨hKK' hz.1, hz.2⟩).resolve_left ?_
      rintro rfl
      exact hyKy (hKyK' hz.1)

/-- `RealCocountableCofinitePoint` is not sober: it is irreducible, but by $T_1$ the closure of
a point is that point. -/
theorem not_soberSpace : ¬SoberSpace RealCocountableCofinitePoint := by
  intro hs
  have hcount : ∀ U : Set RealCocountableCofinitePoint, IsOpen U → U.Nonempty →
      (r ⁻¹' U)ᶜ.Countable := by
    intro U hU ⟨x, hx⟩
    refine hU.1.resolve_left fun h ↦ ?_
    have hxinf : x = pt := by
      rcases r_or_pt x with ⟨t, rfl⟩ | rfl
      · exact absurd (show t ∈ r ⁻¹' U from hx) (by rw [h]; exact notMem_empty t)
      · rfl
    subst hxinf
    refine infinite_range_of_injective r_injective ((hU.2 hx).subset ?_)
    rintro _ ⟨t, rfl⟩ ht
    exact (show t ∉ r ⁻¹' U by rw [h]; exact notMem_empty t) ht
  have hirr : IsIrreducible (univ : Set RealCocountableCofinitePoint) := by
    refine ⟨univ_nonempty, fun U V hU hV ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ ?_⟩
    have hc := (hcount U hU ⟨x, hx⟩).union (hcount V hV ⟨y, hy⟩)
    rw [← compl_inter, ← preimage_inter] at hc
    obtain ⟨t, ht⟩ : (r ⁻¹' (U ∩ V)).Nonempty := by
      by_contra hA
      rw [not_nonempty_iff_eq_empty] at hA
      rw [hA, compl_empty] at hc
      exact Cardinal.not_countable_real hc
    exact ⟨r t, mem_univ _, ht⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr isClosed_univ
  have h1 : (univ : Set RealCocountableCofinitePoint) = {x} := by
    rw [← hx.def, closure_singleton]
  have e0 : r 0 ∈ ({x} : Set RealCocountableCofinitePoint) := h1 ▸ mem_univ _
  have e1 : pt ∈ ({x} : Set RealCocountableCofinitePoint) := h1 ▸ mem_univ _
  rw [mem_singleton_iff] at e0 e1
  exact r_ne_pt 0 (e0.trans e1.symm)

end RealCocountableCofinitePoint

end TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

end
end _Consolidated_022

-- Source: TbeOp0263/Core.lean
section _Consolidated_023

/-!
# Stratification and separation for the closed image problem

An increasing stratification supplies an expansion of a subset of an open set whose
closure can overshoot that open set only on the closure of the given subset. We use
this both to separate sets and to expand discrete families.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Op0263

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- It suffices to check the difficult inclusion in the definition of closure preservation. -/
theorem cp_of_subset {B : ι → Set X}
    (h : ∀ J : Set ι, closure (⋃ i ∈ J, B i) ⊆ ⋃ i ∈ J, closure (B i)) :
    IsClosurePreserving B := by
  intro J
  exact Subset.antisymm (h J) (iUnion₂_subset
     fun i hi => closure_mono (fun _ hx => mem_iUnion₂.mpr ⟨i, hi, hx⟩))

/-- The closures in a closure-preserving family have closed subunions. -/
theorem closed_subunion {B : ι → Set X} (h : IsClosurePreserving B) (J : Set ι) :
    IsClosed (⋃ i ∈ J, closure (B i)) := by
  rw [← h J]
  exact isClosed_closure

/-- In a regular space a basic neighborhood can be chosen with closure in the given set. -/
theorem exists_basic [RegularSpace X] {I : ℕ → Type*} {B : ∀ n, I n → Set X}
    (hb : IsTopologicalBasis (⋃ n, range (B n))) {W : Set X} (hW : IsOpen W)
    {x : X} (hx : x ∈ W) : ∃ n i, x ∈ B n i ∧ closure (B n i) ⊆ W := by
  obtain ⟨F, hF, hcF, hFW⟩ := exists_mem_nhds_isClosed_subset (hW.mem_nhds hx)
  obtain ⟨U, hU, hxU, hUF⟩ := hb.mem_nhds_iff.mp hF
  obtain ⟨n, i, rfl⟩ := mem_iUnion.mp hU
  exact ⟨n, i, hxU, (closure_minimal hUF hcF).trans hFW⟩

/-- A stratification, increasing in the natural number as well as in the open set. -/
structure Stratification (X : Type*) [TopologicalSpace X] where
  /-- The open approximants. -/
  s : ℕ → Set X → Set X
  /-- Each approximant is open. -/
  isOpen : ∀ n U, IsOpen (s n U)
  /-- Even its closure lies in the given set. -/
  small : ∀ n U, closure (s n U) ⊆ U
  /-- Open sets are exhausted by their approximants. -/
  cover : ∀ {U}, IsOpen U → ∀ ⦃x⦄, x ∈ U → ∃ n, x ∈ s n U
  /-- Monotonicity in both variables. -/
  mono : ∀ {m n U V}, m ≤ n → U ⊆ V → s m U ⊆ s n V

/-- The finite initial levels of a closure-preserving base give a stratification. -/
theorem stratification_of_m1 (h : IsM1Space X) : Nonempty (Stratification X) := by
  obtain ⟨hreg, _, I, B, hcp, hb⟩ := h
  let L (n : ℕ) (U : Set X) := ⋃ i ∈ {i | closure (B n i) ⊆ U}, B n i
  let s (n : ℕ) (U : Set X) := ⋃ m ∈ Iic n, L m U
  refine ⟨⟨s, ?_, ?_, ?_, ?_⟩⟩
  · intro n U
    exact isOpen_biUnion fun m _ => isOpen_biUnion fun i _ =>
      hb.isOpen (mem_iUnion.mpr ⟨m, i, rfl⟩)
  · intro n U
    have hL : ∀ m, closure (L m U) ⊆ U := by
      intro m
      unfold L
      rw [hcp m]
      exact iUnion₂_subset fun _ hi => hi
    refine (closure_minimal (t := ⋃ m ∈ Iic n, closure (L m U)) ?_ ?_).trans
      (iUnion₂_subset fun m _ => hL m)
    · exact iUnion₂_mono fun _ _ => subset_closure
    · exact (finite_Iic n).isClosed_biUnion fun _ _ => isClosed_closure
  · intro U hU x hx
    obtain ⟨n, i, hxi, hiU⟩ := exists_basic hb hU hx
    exact ⟨n, mem_iUnion₂.mpr ⟨n, mem_Iic.mpr le_rfl, mem_iUnion₂.mpr ⟨i, hiU, hxi⟩⟩⟩
  · intro m n U V hmn hUV
    exact iUnion₂_mono' fun k hk =>
      ⟨k, le_trans hk hmn, iUnion₂_mono' fun i hi => ⟨i, Subset.trans hi hUV, Subset.rfl⟩⟩

/-- An open set disjoint from a set also misses its closure. -/
theorem avoids_closure {U V : Set X} (hu : IsOpen U) (h : U ⊆ Vᶜ) : U ⊆ (closure V)ᶜ :=
  subset_compl_comm.mpr (closure_minimal (subset_compl_comm.mp h) hu.isClosed_compl)

namespace Stratification

variable (S : Stratification X)

/-- The stratification separates a set from the complement of an open superset. -/
def expand (A W : Set X) : Set X :=
  ⋃ n, S.s n W \ closure (S.s n (closure A)ᶜ)

/-- Expansion is open. -/
theorem isOpen_expand (A W : Set X) : IsOpen (S.expand A W) :=
  isOpen_iUnion fun n => (S.isOpen n W).sdiff isClosed_closure

/-- The expansion contains the given set. -/
theorem subset_expand {A W : Set X} (hw : IsOpen W) (h : A ⊆ W) : A ⊆ S.expand A W := by
  intro x hx
  obtain ⟨n, hn⟩ := S.cover hw (h hx)
  exact mem_iUnion.mpr ⟨n, hn, fun ht => S.small n _ ht (subset_closure hx)⟩

/-- The expansion stays in the open set. -/
theorem expand_subset (A W : Set X) : S.expand A W ⊆ W :=
  iUnion_subset fun n => fun _ hx => S.small n W (subset_closure hx.1)

/-- The only possible points of the closure outside the open set are limit points of
the original set. -/
theorem closure_expand_subset (A W : Set X) : closure (S.expand A W) ⊆ W ∪ closure A := by
  intro x hx
  by_contra h
  obtain ⟨n, hn⟩ := S.cover isClosed_closure.isOpen_compl
    (show x ∈ (closure A)ᶜ from fun ha => h (.inr ha))
  obtain ⟨y, ⟨hy, hy'⟩, hyU⟩ := mem_closure_iff.mp hx _
    ((S.isOpen n (closure A)ᶜ).sdiff (isClosed_closure (s := S.s n W)))
    ⟨hn, fun hxw => h (.inl (S.small n W hxw))⟩
  obtain ⟨m, hym, hym'⟩ := mem_iUnion.mp hyU
  rcases le_total m n with hmn | hnm
  · exact hy' (subset_closure (S.mono hmn Subset.rfl hym))
  · exact hym' (subset_closure (S.mono hnm Subset.rfl hy))

/-- Expansions of two closed sets are disjoint if each of the given open sets misses
the opposite closed set. -/
theorem disjoint_expand {A B U V : Set X} (ha : IsClosed A) (hb : IsClosed B)
    (hu : U ⊆ Bᶜ) (hv : V ⊆ Aᶜ) : Disjoint (S.expand A U) (S.expand B V) := by
  unfold expand
  rw [ha.closure_eq, hb.closure_eq]
  refine disjoint_left.mpr ?_
  intro x hx hy
  obtain ⟨m, hm, hm'⟩ := mem_iUnion.mp hx
  obtain ⟨n, hn, hn'⟩ := mem_iUnion.mp hy
  rcases le_total m n with h | h
  · exact hn' (subset_closure (S.mono h hu hm))
  · exact hm' (subset_closure (S.mono h hv hn))

end Stratification

end TopologyByExample.OpenProblems.Op0263

end
end _Consolidated_023
