/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctions
import TopologyByExample.Theorems.BinaryCylinderControl
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# Deformations move at most countably many evaluations

At a boundary time of the set of times fixing an evaluation, watch
its singleton coordinate. Countably many input coordinates detect the
resulting separation tests, since on an open set of nearby times the
output is in the uniformly topologised part.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

variable {A B : Type*}

open BinaryCylinder

private def label (a : A) : Set (Set A) := {s | a ∈ s}

private theorem binary_in {a : A} {U : Set (Space A)} (hu : U ∈ 𝓝 (point a)) :
    ∃ F, ∀ z ∈ cell (F, label a), binary z ∈ U := by
  classical
  obtain ⟨F, e, he, hs⟩ := exists_tube hu
  refine ⟨F, fun z hz ↦ hs fun s h ↦ ?_⟩
  have hi : s ∈ z ↔ a ∈ s := hz s h
  simpa [hi] using he

private theorem test (f : C(Space A, Space B)) :
    ∃ C : Set (Set A), C.Countable ∧ ∀ (a b : A) (F : Finset (Set A)),
      (∀ s ∈ F, s ∈ C → (b ∈ s ↔ a ∈ s)) → f (point b) ∉ range point →
      ∃ y ∈ cell (F, label a), dist (f (binary y)).val (f (point b)).val ≤ 3 * (1 / 16) := by
  obtain ⟨C, hc, h⟩ := control (fun z ↦ (f (binary z)).val) (1 / 16)
  refine ⟨C, hc, fun a b F hab hb ↦ ?_⟩
  have hm := (continuousAt_val hb).comp f.continuous.continuousAt
  obtain ⟨G, hg⟩ := binary_in (a := b) (hm.preimage_mem_nhds
    (Metric.ball_mem_nhds _ (show (0 : ℝ) < 1 / 16 by positivity)))
  exact h (label b) G (F, label a) (fun z hz ↦ (Metric.mem_ball.mp (hg z hz)).le) hab

variable {P : Type*} [TopologicalSpace P] [PreconnectedSpace P]

private theorem departure {a : A} (g : C(P, Space A)) {p : P} (hp : g p = point a)
    (hm : ∃ q, g q ≠ point a) :
    ∃ t, g t = point a ∧ t ∈ closure (g ⁻¹' (range point)ᶜ) := by
  classical
  by_contra! h
  have hc : IsClopen (g ⁻¹' {point a}) := by
    refine ⟨isClosed_singleton.preimage g.continuous, isOpen_iff_mem_nhds.mpr ?_⟩
    intro t ht
    have hv := isClosed_closure.isOpen_compl.mem_nhds (h t ht)
    have hw := (isOpen_tube (point a) {{a}} 1).preimage g.continuous
    have ht' : g t ∈ tube (point a) {{a}} 1 := by
      rw [show g t = point a from ht]
      exact mem_tube _ _ one_pos
    refine mem_of_superset (inter_mem hv (hw.mem_nhds ht')) fun u hu ↦ ?_
    obtain ⟨b, hb⟩ : g u ∈ range point :=
      by_contra fun hn ↦ hu.1 (subset_closure hn)
    have h₁ : point b ∈ tube (point a) {{a}} 1 := hb.symm ▸ hu.2
    exact hb.symm.trans (congrArg point (unique_point le_rfl (h₁ _ (Finset.mem_singleton_self _))))
  obtain ⟨q, hq⟩ := hm
  exact hq (show q ∈ g ⁻¹' {point a} by rw [hc.eq_univ ⟨p, hp⟩]; trivial)

omit [PreconnectedSpace P] in
private theorem near_coord (H : C(P × Space A, Space B)) {a : A} {j : B} {t : P}
    (ht : H (t, point a) = point j) :
    ∃ V : Set P, IsOpen V ∧ t ∈ V ∧ ∃ F, ∀ s ∈ V,
      ∀ z ∈ cell (F, label a), 3/4 < coord (H (s, binary z)) {j} := by
  classical
  have hn : {x | 3/4 < coord (H x) {j}} ∈ 𝓝 (t, point a) := by
    apply (isOpen_lt continuous_const ((continuous_coord {j}).comp H.continuous)).mem_nhds
    change (3/4 : ℝ) < coord (H _) _
    rw [ht]
    simpa using (show (3/4 : ℝ) < 1 by linarith)
  obtain ⟨U, V, ho, hu, hv, ha, hs⟩ := mem_nhds_prod_iff'.mp hn
  obtain ⟨F, hF⟩ := binary_in (hv.mem_nhds ha)
  exact ⟨U, ho, hu, F, fun s hs' z hz ↦ hs ⟨hs', hF z hz⟩⟩

omit [PreconnectedSpace P] in
private theorem countable_tests [SecondCountableTopology P] (H : C(P × Space A, Space B)) :
    ∃ C : Set (Set A), C.Countable ∧ ∀ (a b : A) (j k : B), j ≠ k →
      ∀ (V : Set P), IsOpen V →
      ∀ (F : Finset (Set A)), (∀ s ∈ V, ∀ z ∈ cell (F, label a),
        3/4 < coord (H (s, binary z)) {j}) →
      ∀ t ∈ V, H (t, point b) = point k →
        t ∈ closure {s | H (s, point b) ∉ range point} →
        (∀ i ∈ F, i ∈ C → (b ∈ i ↔ a ∈ i)) → False := by
  classical
  obtain ⟨D, hd, hD⟩ := exists_countable_dense P
  let f (s : P) : C(Space A, Space B) :=
    ⟨fun x ↦ H (s, x), H.continuous.comp (continuous_const.prodMk continuous_id)⟩
  choose T ht htest using fun s ↦ test (f s)
  refine ⟨⋃ s ∈ D, T s, hd.biUnion fun s _ ↦ ht s,
    fun a b j k hab V ho F hsep t htV he hc hag ↦ ?_⟩
  let g (s : P) := H (s, point b)
  have hg : Continuous g := H.continuous.comp (continuous_id.prodMk continuous_const)
  let U := V ∩ {s | coord (g s) {j} < 1/4}
  have hu : IsOpen U :=
    ho.inter (isOpen_lt ((continuous_coord _).comp hg) continuous_const)
  have htu : t ∈ U := by
    refine ⟨htV, ?_⟩
    change coord (H (t, point b)) {j} < 1/4
    rw [he]
    simp [Ne.symm hab]
  obtain ⟨u, hu', hu''⟩ := mem_closure_iff.mp hc U hu htu
  obtain ⟨s, ⟨⟨hsv, hs⟩, hn⟩, hsD⟩ := hD.inter_open_nonempty _
    (hu.inter (isClosed_points.isOpen_compl.preimage hg)) ⟨u, hu', hu''⟩
  obtain ⟨y, hy, hry⟩ := htest s a b F
    (fun i hi hic ↦ hag i hi (mem_iUnion₂.mpr ⟨s, hsD, hic⟩)) hn
  have hdist : dist (coord (H (s, binary y)) {j}) (coord (g s) {j}) ≤ 3 * (1 / 16) :=
    le_trans (BoundedContinuousFunction.dist_coe_le_dist
      (f := (H (s, binary y)).val) (g := (g s).val) ⟨{j}⟩) hry
  rw [Real.dist_eq] at hdist
  change coord (g s) {j} < 1/4 at hs
  linarith [hsep s hsv y hy, (le_abs_self _).trans hdist]

/-- In a second countable connected family, consider the values on
principal inputs. Of the distinct principal values ever attained, only
countably many can change at the same input. -/
theorem countable_departures [SecondCountableTopology P] (H : C(P × Space A, Space B)) :
    {b : B | ∃ a : A, (∃ p, H (p, point a) = point b) ∧
      ∃ q, H (q, point a) ≠ point b}.Countable := by
  classical
  let M := {b : B | ∃ a : A, (∃ p, H (p, point a) = point b) ∧ ∃ q, H (q, point a) ≠ point b}
  choose x h₀ h₁ using fun b : M ↦ b.property
  choose p hp using h₀
  let g (a : M) : C(P, Space B) :=
    ⟨fun t ↦ H (t, point (x a)), H.continuous.comp (continuous_id.prodMk continuous_const)⟩
  choose d hd hcl using fun a : M ↦ departure (g a) (p := p a) (a := a.val) (hp a) (h₁ a)
  choose V ho hm F hF using fun a : M ↦ near_coord H (a := x a) (j := a.val) (t := d a) (hd a)
  obtain ⟨ℬ, hc, -, hb⟩ := exists_countable_basis P
  choose W hw hwd hsub using fun a : M ↦ hb.exists_subset_of_mem_open (hm a) (ho a)
  obtain ⟨C, hC, htest⟩ := countable_tests H
  let J (a : M) : Finset C := (F a).subtype (· ∈ C)
  let code (a : M) : ℬ × Finset C × Finset C :=
    (⟨W a, hw a⟩, J a, (J a).filter fun i ↦ x a ∈ i.val)
  have := hc.to_subtype
  have := hC.to_subtype
  apply countable_coe_iff.mp
  apply Function.Injective.countable (f := code)
  intro a b he
  by_contra hn
  have hew : W a = W b := congrArg (fun v ↦ v.1.val) he
  have hej : J a = J b := congrArg (fun v ↦ v.2.1) he
  have hek : (J a).filter (fun i ↦ x a ∈ i.val) =
      (J b).filter (fun i ↦ x b ∈ i.val) := congrArg (fun v ↦ v.2.2) he
  refine htest (x a) (x b) a.val b.val (fun h ↦ hn (Subtype.ext h)) (V a) (ho a) (F a) (hF a)
    (d b) (hsub a (hew.symm ▸ hwd b)) (hd b) (hcl b) ?_
  intro i hi hic
  let k : C := ⟨i, hic⟩
  have hka : k ∈ J a := Finset.mem_subtype.mpr hi
  have hkb : k ∈ J b := hej ▸ hka
  have he' := (congrArg (fun t ↦ k ∈ t) hek).symm
  simpa [hka, hkb, k] using Iff.of_eq he'

/-- A deformation of the identity indexed by a connected second countable
space moves at most countably many evaluations over its whole duration. -/
theorem countable_moved [SecondCountableTopology P] (H : C(P × Space A, Space A)) (p : P)
    (hp : ∀ x, H (p, x) = x) :
    {a : A | ∃ q, H (q, point a) ≠ point a}.Countable := by
  apply (countable_departures H).mono
  exact fun a ha ↦ ⟨a, ⟨p, hp _⟩, ha⟩

end TopologyByExample.BingFunctions
