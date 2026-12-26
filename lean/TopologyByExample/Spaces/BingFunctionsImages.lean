/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctionsCylinders
import Mathlib.Tactic.TypeStar
import Mathlib.Tactic.Linarith

/-!
# Self-maps on the principal evaluations

The nonprincipal images of the evaluations admit countable nets in the
uniform metric. Along a continuously parametrised family of self-maps,
this bounds the set of evaluations that can move.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

variable {A : Type*}

/-- A family of evaluations with uniformly separated, nonprincipal images is countable. -/
private theorem countable_separated (f : C(Space A, Space A)) (S : Set A)
    (hs : ∀ a ∈ S, f (point a) ∉ range point)
    {e : ℝ} (he : 0 < e)
    (hp : S.Pairwise fun a b ↦ e ≤ dist (f (point a)).val (f (point b)).val) :
    S.Countable := by
  let B (a : S) := (fun x ↦ (f x).val) ⁻¹' Metric.ball (f (point a.val)).val (e/2)
  have ha (a : S) : point a.val ∈ interior (B a) :=
    mem_interior_iff_mem_nhds.mpr
      (((continuousAt_val (hs a a.property)).comp f.continuous.continuousAt).preimage_mem_nhds
        (Metric.ball_mem_nhds _ (half_pos he)))
  apply countable_coe_iff.mp
  apply countable_meeting Subtype.val (fun a ↦ interior (B a)) (fun _ ↦ isOpen_interior) ha
  intro a b h
  apply disjoint_left.mpr
  intro x hxa hxb
  have hi : dist (f x).val (f (point a.val)).val < e / 2 := interior_subset hxa
  have hj : dist (f x).val (f (point b.val)).val < e / 2 := interior_subset hxb
  have hk := hp a.property b.property (mt Subtype.ext h)
  linarith [dist_triangle_left (f (point a.val)).val (f (point b.val)).val (f x).val]

private theorem net (f : C(Space A, Space A)) {e : ℝ} (he : 0 < e) :
    ∃ T : Set (Space A), T.Countable ∧
      ∀ a, f (point a) ∉ range point → ∃ y ∈ T, dist y.val (f (point a)).val < e := by
  let P (S : Set A) := (∀ a ∈ S, f (point a) ∉ range point) ∧
    S.Pairwise fun a b ↦ e ≤ dist (f (point a)).val (f (point b)).val
  obtain ⟨S, hS⟩ := zorn_subset {S | P S} fun C hC hch ↦
    ⟨⋃₀ C, ⟨fun a ⟨T, hT, ha⟩ ↦ (hC hT).1 a ha,
      (pairwise_sUnion hch.directedOn).mpr fun T hT ↦ (hC hT).2⟩,
      fun T hT ↦ subset_sUnion_of_mem hT⟩
  refine ⟨(f ∘ point) '' S, (countable_separated f S hS.prop.1 he hS.prop.2).image _,
    fun a ha ↦ ?_⟩
  by_contra! hn
  have hdist (b : A) (hb : b ∈ S) : e ≤ dist (f (point b)).val (f (point a)).val :=
    hn _ (mem_image_of_mem _ hb)
  have hm : a ∈ S := by
    apply hS.le_of_ge (y := insert a S) _ (subset_insert a S) (mem_insert a S)
    constructor
    · rintro b (rfl | h)
      exacts [ha, hS.prop.1 _ h]
    · exact hS.prop.2.insert fun b hb _ ↦
        ⟨(hdist b hb).trans_eq (dist_comm _ _), hdist b hb⟩
  exact he.not_ge ((hdist a hm).trans_eq (dist_self _))

/-- Nonprincipal images of the evaluations lie in the closure of a countable set. -/
theorem countable_images (f : C(Space A, Space A)) :
    ∃ T : Set (Space A), T.Countable ∧
      ∀ a, f (point a) ∉ range point → f (point a) ∈ closure T := by
  have hp (n : ℕ) : (0 : ℝ) < 1 / (n + 1 : ℝ) := by positivity
  choose T ht hm using fun n ↦ net f (hp n)
  refine ⟨⋃ n, T n, countable_iUnion ht, fun a ha ↦ ?_⟩
  apply mem_closure_iff_nhds.mpr
  intro U hu
  obtain ⟨e, he, h⟩ := uniform_ball hu
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
  obtain ⟨y, hy, hd⟩ := hm n a ha
  exact ⟨y, h y (hd.trans hn), mem_iUnion.mpr ⟨n, hy⟩⟩

variable {P : Type*} [TopologicalSpace P] [PreconnectedSpace P]

/-- Any motion from an isolated point of a closed discrete subset must
pass outside the subset arbitrarily close to that point. -/
private theorem leaves {g : P → Space A} (hg : Continuous g) {a : A}
    {p q : P} (hp : g p = point a) (hq : g q ≠ point a)
    {U : Set (Space A)} (ho : IsOpen U) (ha : point a ∈ U) :
    (g ⁻¹' (U \ range point)).Nonempty := by
  classical
  by_contra he
  let V := tube (point a) {{a}} 1
  have heq : g ⁻¹' {point a} = g ⁻¹' (U ∩ V) := by
    ext t
    constructor
    · intro ht
      change g t = point a at ht
      exact show g t ∈ U ∩ V from ht.symm ▸ ⟨ha, mem_tube _ _ one_pos⟩
    intro ht
    obtain ⟨b, hb⟩ : g t ∈ range point := by_contra fun hn ↦ he ⟨t, ht.1, hn⟩
    have hv : point b ∈ V := hb.symm ▸ ht.2
    exact hb.symm.trans (congrArg point (unique_point le_rfl (hv _ (Finset.mem_singleton_self _))))
  have hc : IsClopen (g ⁻¹' {point a}) :=
    ⟨isClosed_singleton.preimage hg,
      by rw [heq]; exact (ho.inter (isOpen_tube ..)).preimage hg⟩
  exact hq (show q ∈ g ⁻¹' {point a} by rw [hc.eq_univ ⟨p, hp⟩]; trivial)


/-- In a separable connected family of self-maps starting at the identity,
all evaluations moved at any time lie together in the closure of a countable set. -/
theorem countable_carrier [SeparableSpace P] (H : C(P × Space A, Space A)) (p : P)
    (hp : ∀ x, H (p, x) = x) :
    ∃ T : Set (Space A), T.Countable ∧
      ∀ a, (∃ q, H (q, point a) ≠ point a) → point a ∈ closure T := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense P
  let f (t : P) : C(Space A, Space A) :=
    ⟨fun x ↦ H (t, x), H.continuous.comp (continuous_const.prodMk continuous_id)⟩
  choose S hs he using fun t ↦ countable_images (f t)
  refine ⟨⋃ t ∈ D, S t, hc.biUnion fun t _ ↦ hs t, fun a ha ↦ ?_⟩
  obtain ⟨q, hq⟩ := ha
  let g (t : P) := H (t, point a)
  have hg : Continuous g := H.continuous.comp (continuous_id.prodMk continuous_const)
  rw [mem_closure_iff]
  intro U ho hu
  obtain ⟨t, ht, htD⟩ := hd.inter_open_nonempty _
    ((ho.sdiff isClosed_points).preimage hg) (leaves hg (hp _) hq ho hu)
  have hm : g t ∈ closure (S t) := he t a ht.2
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hm U ho ht.1
  exact ⟨y, hy, mem_iUnion₂.mpr ⟨t, htD, hy'⟩⟩

end TopologyByExample.BingFunctions
