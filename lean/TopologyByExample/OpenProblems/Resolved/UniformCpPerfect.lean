/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.NormalDense
import TopologyByExample.Theorems.CpExtraDensity
import Mathlib.Topology.Separation.GDelta

/-!
# Perfect normality from a uniformly dense subspace of Cₚ(X)

Let Y be uniformly dense and perfectly normal. Given a closed subset A of Cₚ(X),
thicken it by a uniform radius and take the relative closure of its trace on Y.
For each such closure the countable box lemma in NormalDense supplies countably
many coordinates on which membership can be tested.

These tests, collected over a sequence of radii decreasing to zero, detect A
itself. The key is to clamp an approximant to a narrow band around a member of A.
If the tested coordinates were close enough already, clamping leaves them intact.
Uniform density then produces a point of the thickened trace passing those tests.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.UniformCpPerfect

open TkachukCpOpenProblems

variable {X : Type} [TopologicalSpace X] {Y : Set (CpSpace X)}

omit [TopologicalSpace X] in
private theorem radius {f : X → ℝ} {F : Finset X} {u : X → Set ℝ}
    (h : ∀ x ∈ F, IsOpen (u x) ∧ f x ∈ u x) :
    ∃ r : ℝ, 0 < r ∧ ∀ x ∈ F, ∀ z : ℝ, |z - f x| < r → z ∈ u x := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨1, one_pos, by simp⟩
  | @insert x F _ ih =>
    obtain ⟨s, hs, hs'⟩ := ih fun y hy ↦ h y (Finset.mem_insert_of_mem hy)
    obtain ⟨ho, hx⟩ := h x (Finset.mem_insert_self _ _)
    obtain ⟨t, ht, ht'⟩ := Metric.isOpen_iff.mp ho _ hx
    refine ⟨min s t, lt_min hs ht, fun y hy z hz ↦ ?_⟩
    rcases Finset.mem_insert.mp hy with rfl | hy
    · exact ht' (Metric.mem_ball.mpr (by rw [Real.dist_eq]; exact (lt_min_iff.mp hz).2))
    · exact hs' _ hy z (lt_min_iff.mp hz).1

theorem approx (hY : IsUniformlyDenseInCp Y) (f : CpSpace X) {r : ℝ} (hr : 0 < r) :
    ∃ y : Y, ∀ x, |y.val.val x - f.val x| < r := by
  obtain ⟨s, hs, hu⟩ := hY f
  obtain ⟨n, hn⟩ := hu r hr
  exact ⟨⟨s n, hs n⟩, hn n le_rfl⟩

/-- Uniform density in Cₚ implies pointwise density in the full product. -/
theorem dense [T35Space X] (hY : IsUniformlyDenseInCp Y) :
    IsDenseInducing (fun y : Y ↦ y.val.val) := by
  have hi : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
  have hj : IsInducing (fun y : Y ↦ y.val.val) := hi.comp IsInducing.subtypeVal
  refine ⟨hj, fun f ↦ mem_closure_iff.mpr ?_⟩
  intro U hu hf
  obtain ⟨F, u, ho, hs⟩ := isOpen_pi_iff.mp hu f hf
  obtain ⟨r, hr, h⟩ := radius ho
  obtain ⟨g, hg⟩ := PointwiseFunctionSpace.exists_interpolant F.finite_toSet f
  let k : CpSpace X := ⟨g.toFun, g.toContinuousMap.continuous⟩
  obtain ⟨y, hy⟩ := approx hY k hr
  refine ⟨_, hs fun x hx ↦ h x hx (y.val.val x) ?_, mem_range_self y⟩
  rw [← hg x hx]
  exact hy x

/-- Countable coordinate separation for a pair in a normal pointwise dense piece. -/
theorem test_pair_dense [NormalSpace Y] (he : IsDenseInducing (fun y : Y ↦ y.val.val))
    {B : Set Y} (hc : IsClosed B) (A : Set Y) (ha : IsClosed A) (hd : Disjoint A B) :
      ∃ E : Set X, E.Countable ∧ ∀ y ∈ A, ∃ F : Finset X, (F : Set X) ⊆ E ∧
        ∃ r : ℝ, 0 < r ∧ ∀ b ∈ B, ¬∀ x ∈ F, |b.val.val x - y.val.val x| < r := by
    obtain ⟨J, _, F, I, ho, hA, hB⟩ := NormalDense.exists_boxes (L := Y) he ha hc hd
    refine ⟨⋃ j, (F j : Set X), countable_iUnion fun j ↦ (F j).countable_toSet, fun y hy ↦ ?_⟩
    obtain ⟨j, hj⟩ := hA y hy
    obtain ⟨r, hr, h⟩ := radius (F := F j) (u := I j) (f := y.val.val)
      fun x hx ↦ ⟨ho j x, hj x hx⟩
    exact ⟨F j, subset_iUnion (fun j ↦ (F j : Set X)) j, r, hr, fun b hb he ↦
      hB b hb j fun x hx ↦ h x hx _ (he x hx)⟩

/-- Countable coordinate separation for a pair in a normal uniformly dense piece. -/
theorem test_pair [T35Space X] [NormalSpace Y] (hY : IsUniformlyDenseInCp Y)
    {B : Set Y} (hc : IsClosed B) (A : Set Y) (ha : IsClosed A) (hd : Disjoint A B) :
      ∃ E : Set X, E.Countable ∧ ∀ y ∈ A, ∃ F : Finset X, (F : Set X) ⊆ E ∧
        ∃ r : ℝ, 0 < r ∧ ∀ b ∈ B, ¬∀ x ∈ F, |b.val.val x - y.val.val x| < r := by
    exact test_pair_dense (dense hY) hc A ha hd

/-- Countably many coordinates suffice to test a closed set in Y. -/
private theorem tests [T35Space X] [PerfectlyNormalSpace Y] (hY : IsUniformlyDenseInCp Y)
    {B : Set Y} (hc : IsClosed B) :
    ∃ E : Set X, E.Countable ∧ ∀ y ∉ B, ∃ F : Finset X, (F : Set X) ⊆ E ∧
      ∃ r : ℝ, 0 < r ∧ ∀ b ∈ B, ¬∀ x ∈ F, |b.val.val x - y.val.val x| < r := by
  obtain ⟨U, ho, hu⟩ := hc.isGδ.eq_iInter_nat
  choose E he ht using fun n ↦ test_pair hY hc _ (ho n).isClosed_compl
    (disjoint_left.mpr fun _ h h' ↦ h (iInter_subset U n (hu ▸ h')))
  refine ⟨⋃ n, E n, countable_iUnion he, fun y hy ↦ ?_⟩
  rw [hu, mem_iInter, not_forall] at hy
  obtain ⟨n, hn⟩ := hy
  obtain ⟨F, hF, h⟩ := ht n y hn
  exact ⟨F, hF.trans (subset_iUnion _ n), h⟩

/-- Closure in Y of the trace of a uniform thickening of A by radius 4r. -/
@[expose] def thick (Y : Set (CpSpace X)) (A : Set (CpSpace X)) (r : ℝ) : Set Y :=
  closure {y : Y | ∃ a ∈ A, ∀ x, |y.val.val x - a.val x| < 4 * r}

private def proj (E : Set X) (f : CpSpace X) (x : E) : ℝ := f.val x.val

private theorem continuous_proj (E : Set X) : Continuous (proj E) :=
  continuous_pi fun x ↦ (continuous_apply x.val).comp
    (continuous_subtypeVal : Continuous (Subtype.val : CpSpace X → X → ℝ))

/-- Near a point off the closed set, approximants avoid small thickenings. -/
theorem avoid {A : Set (CpSpace X)} (ha : IsClosed A)
    {f : CpSpace X} (hf : f ∉ A) :
    ∃ n : ℕ, ∀ (Y : Set (CpSpace X)) (y : Y),
      (∀ x, |y.val.val x - f.val x| < 1 / (n + 1 : ℝ)) → y ∉ thick Y A (1 / (n + 1 : ℝ)) := by
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp ha.isOpen_compl
  have hfu : f.val ∈ U := (Set.ext_iff.mp he f).mpr hf
  obtain ⟨F, w, ho, hs⟩ := isOpen_pi_iff.mp hu f.val hfu
  obtain ⟨s, hs', h⟩ := radius ho
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show 0 < s / 6 by positivity)
  let r := 1 / (n + 1 : ℝ)
  have hr : 0 < r := Nat.one_div_pos_of_nat
  have hsr : 6 * r < s := by dsimp only [r]; linarith
  refine ⟨n, fun Y y hy hm ↦ ?_⟩
  have hc : Continuous (fun z : Y ↦ z.val.val) :=
    (continuous_subtypeVal : Continuous (Subtype.val : CpSpace X → X → ℝ)).comp
      continuous_subtypeVal
  let W := ⋂ x ∈ (F : Set X), {z : Y | |z.val.val x - y.val.val x| < r}
  have hw : IsOpen W := F.finite_toSet.isOpen_biInter fun x _ ↦
    isOpen_lt ((((continuous_apply x).comp hc).sub continuous_const).abs) continuous_const
  have hyw : y ∈ W := mem_iInter₂.mpr fun _ _ ↦ by simp [hr]
  obtain ⟨z, hz, a, hA, haz⟩ := mem_closure_iff.mp hm W hw hyw
  refine (show a ∈ Aᶜ from (Set.ext_iff.mp he a).mp (hs fun x hx ↦ h x hx (a.val x) ?_)) hA
  have h₁ : |z.val.val x - y.val.val x| < r := mem_iInter₂.mp hz x hx
  have h₂ : |z.val.val x - a.val x| < 4 * r := haz x
  rw [abs_lt] at h₁ h₂ ⊢
  obtain ⟨h₃, h₄⟩ := abs_lt.mp (hy x)
  constructor <;> linarith

/-- Clamping keeps specified values while moving uniformly close to a. -/
theorem clamp (hY : IsUniformlyDenseInCp Y) {r : ℝ} (hr : 0 < r)
    {A : Set (CpSpace X)} {a : CpSpace X} (ha : a ∈ A) (y : CpSpace X) {F : Finset X}
    (hf : ∀ x ∈ F, |y.val x - a.val x| < 2 * r) {s : ℝ} (hs : 0 < s) :
    ∃ b ∈ thick Y A r, ∀ x ∈ F, |b.val.val x - y.val x| < s := by
  let g : CpSpace X := ⟨fun x ↦ max (a.val x - 2 * r) (min (y.val x) (a.val x + 2 * r)),
    (a.property.sub continuous_const).max
      (y.property.min (a.property.add continuous_const))⟩
  obtain ⟨b, hb⟩ := approx hY g (lt_min hr hs)
  refine ⟨b, subset_closure ⟨a, ha, fun x ↦ ?_⟩, fun x hx ↦ ?_⟩
  · have h₁ : a.val x - 2 * r ≤ g.val x := le_max_left _ _
    have h₂ : g.val x ≤ a.val x + 2 * r :=
      max_le (by linarith) (min_le_right _ _)
    obtain ⟨h₃, h₄⟩ := abs_lt.mp (lt_min_iff.mp (hb x)).1
    rw [abs_lt]
    constructor <;> linarith
  · obtain ⟨h₁, h₂⟩ := abs_lt.mp (hf x hx)
    have he : g.val x = y.val x := by
      dsimp only [g]
      rw [min_eq_left (by linarith), max_eq_right (by linarith)]
    rw [← he]
    exact (lt_min_iff.mp (hb x)).2

/-- At each radius one can use a countable pool of coordinates. For every point
far from the closed set some uniformly dense subspace supplies an approximant that
can be separated from the thickened trace using this pool. -/
@[expose] def HasTests (X : Type) [TopologicalSpace X] : Prop :=
  ∀ A : Set (CpSpace X), IsClosed A → ∀ r : ℝ, 0 < r →
    ∃ D : Set X, D.Countable ∧ ∀ f : CpSpace X,
      (∀ (Y : Set (CpSpace X)) (y : Y), (∀ x, |y.val.val x - f.val x| < r) → y ∉ thick Y A r) →
      ∃ (Y : Set (CpSpace X)) (_ : IsUniformlyDenseInCp Y) (y : Y),
        (∀ x, |y.val.val x - f.val x| < r) ∧ ∃ F : Finset X, (F : Set X) ⊆ D ∧
          ∃ s : ℝ, 0 < s ∧ ∀ b ∈ thick Y A r, ¬∀ x ∈ F, |b.val.val x - y.val.val x| < s

/-- A closed set in the full function space is the inverse image of a closed
set under restriction to countably many coordinates. -/
theorem detects (h : HasTests X) {A : Set (CpSpace X)} (ha : IsClosed A) :
    ∃ D : Set X, D.Countable ∧ ∀ E : Set X, D ⊆ E →
      ∃ C : Set (E → ℝ), IsClosed C ∧ A = (fun f : CpSpace X ↦ fun x : E ↦ f.val x.val) ⁻¹' C := by
  choose S hs ht using fun n : ℕ ↦ h A ha (1 / (n + 1 : ℝ)) Nat.one_div_pos_of_nat
  refine ⟨⋃ n, S n, countable_iUnion hs, fun E hE ↦
    ⟨closure (proj E '' A), isClosed_closure, Subset.antisymm
      (fun _ h ↦ subset_closure (mem_image_of_mem _ h)) ?_⟩⟩
  intro f hcl
  change proj E f ∈ closure (proj E '' A) at hcl
  by_contra hf
  obtain ⟨n, hn⟩ := avoid ha hf
  obtain ⟨Y, hY, y, hfy, F, hF, s, hs', hsep⟩ := ht n f hn
  let r := 1 / (n + 1 : ℝ)
  have hr : 0 < r := Nat.one_div_pos_of_nat
  let T := (Subtype.val : E → X) ⁻¹' (F : Set X)
  let W := ⋂ x ∈ T, {z : E → ℝ | |z x - f.val x.val| < r}
  have hT : T.Finite := F.finite_toSet.preimage Subtype.val_injective.injOn
  have hw : IsOpen W := hT.isOpen_biInter fun x _ ↦
    isOpen_lt (((continuous_apply x).sub continuous_const).abs) continuous_const
  have hfw : proj E f ∈ W := mem_iInter₂.mpr fun _ _ ↦ by simp [proj, hr]
  obtain ⟨_, hw', a, ha', rfl⟩ := mem_closure_iff.mp hcl W hw hfw
  have hclose : ∀ x ∈ F, |y.val.val x - a.val x| < 2 * r := by
    intro x hx
    let t : E := ⟨x, hE (mem_iUnion.mpr ⟨n, hF hx⟩)⟩
    have h₁ : |a.val x - f.val x| < r := mem_iInter₂.mp hw' t hx
    have h₂ : |y.val.val x - f.val x| < r := hfy x
    rw [abs_lt] at h₁ h₂ ⊢
    constructor <;> linarith
  obtain ⟨b, hb, he⟩ := clamp hY hr ha' y.val hclose hs'
  exact hsep b hb he

/-- Countable coordinate detection gives normality and the Gδ property. -/
theorem criterion (h : HasTests X) : PerfectlyNormalSpace (CpSpace X) := by
  have hn : NormalSpace (CpSpace X) := by
    refine ⟨fun A B ha hb hd ↦ ?_⟩
    obtain ⟨D, hD, hA⟩ := detects h ha
    obtain ⟨F, hF, hB⟩ := detects h hb
    let E := D ∪ F
    have : Countable E := (hD.union hF).to_subtype
    obtain ⟨C, hc, he⟩ := hA E subset_union_left
    obtain ⟨K, hk, he'⟩ := hB E subset_union_right
    let p := rangeFactorization (proj E)
    let i := (Subtype.val : range (proj E) → E → ℝ)
    have hdis : Disjoint (i ⁻¹' C) (i ⁻¹' K) := by
      rw [he, he'] at hd
      refine disjoint_left.mpr fun y hy hz ↦ ?_
      obtain ⟨f, rfl⟩ := (show Function.Surjective p from rangeFactorization_surjective) y
      exact hd.ne_of_mem (a := f) hy hz rfl
    have hi : Continuous i := continuous_subtypeVal
    have hs := normal_separation (hc.preimage hi) (hk.preimage hi) hdis
    rw [he, he']
    exact hs.preimage (continuous_proj E).rangeFactorization
  refine ⟨fun A ha ↦ ?_⟩
  obtain ⟨D, hD, hA⟩ := detects h ha
  have : Countable D := hD.to_subtype
  obtain ⟨C, hc, he⟩ := hA D Subset.rfl
  rw [he]
  exact hc.isGδ.preimage (continuous_proj D)

/-- TBE-OP-2763, Tkachuk's Open Problem 4.3.3. -/
theorem perfect : CpUniformlyDensePerfectlyNormalImpliesPerfectlyNormal := by
  intro Z _ Y _ hY _
  apply criterion
  intro A _ r hr
  obtain ⟨D, hD, ht⟩ := tests hY (show IsClosed (thick Y A r) from isClosed_closure)
  refine ⟨D, hD, fun f hf ↦ ?_⟩
  obtain ⟨y, hy⟩ := approx hY f hr
  exact ⟨Y, hY, y, hy, ht y (hf Y y hy)⟩

end TopologyByExample.OpenProblems.Resolved.UniformCpPerfect
