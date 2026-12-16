/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Analysis.Convex.Combination
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Fin.Basic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Order.Bounds.OrderIso
public import Mathlib.Order.CompleteBooleanAlgebra
public import Mathlib.Order.CompleteLatticeIntervals
public import Mathlib.Order.Directed
public import Mathlib.Order.Hom.Set
public import Mathlib.Order.Interval.Set.OrderIso
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Algebra.OpenSubgroup
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.MetricSpace.Completion
public import Mathlib.Topology.MetricSpace.Isometry
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.MetricSpace.Sequences
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UniformSpace.Completion

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer032`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Projective/Open.lean
section _Consolidated_001

/-!
# An open mapping argument

We consider continuous homomorphisms whose identity-neighbourhood images
are dense in neighbourhoods of the identity. The proof uses the following
observation. Whenever two such continuous maps on a complete metric space
have open sets with overlapping interiors of the closures of their images,
both open sets can be shrunk to arbitrarily small diameter while preserving
this overlap. Nesting and completeness then give two points with identical
images. Apply this to a homomorphism and one of its translates.

This is part of the proof of Ding's theorem (TBE-OP-0117), following
the countable-group approach in Pestov and Uspenskij, *Projectively
universal countable metrizable groups*, arXiv:1409.4108v2, §§2–3,
with a direct proof of the completion and open mapping steps.

The proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Filter Set Topology Function Metric TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.Projective
noncomputable section

variable {X Y : Type} [MetricSpace X] [TopologicalSpace Y]

private def touches (f : X → Y) (s t : Set X) (g : X → Y) :=
  (interior (closure (f '' s)) ∩ interior (closure (g '' t))).Nonempty

private def shrinks (s t : Set X) (r : ℝ) :=
  IsOpen t ∧ closure t ⊆ s ∧ ∀ x ∈ t, ∀ y ∈ t, dist x y ≤ r

private theorem shrink_one {f g : X → Y} {s t : Set X} (h : touches f s t g)
    (hs : IsOpen s) (hf : ∀ V, IsOpen V → f '' V ⊆ interior (closure (f '' V)))
    {r : ℝ} (hr : 0 < r) :
    ∃ s', shrinks s s' r ∧ touches f s' t g := by
  obtain ⟨z, hz₁, hz₂⟩ := h
  obtain ⟨_, hz, x, hx, rfl⟩ := mem_closure_iff.mp (interior_subset hz₁) _
    isOpen_interior hz₂
  obtain ⟨ε, hε, he⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (hs.mem_nhds hx)
  let d := min ε (r/2)
  have hd : 0 < d := lt_min hε (half_pos hr)
  refine ⟨Metric.ball x d, ⟨isOpen_ball, ?_, ?_⟩, ?_⟩
  · exact closure_ball_subset_closedBall.trans
      ((closedBall_subset_closedBall (min_le_left _ _)).trans he)
  · intro a ha b hb
    have h₁ := (mem_ball.mp ha).trans_le (min_le_right _ _)
    have h₂ := (mem_ball.mp hb).trans_le (min_le_right _ _)
    exact (dist_triangle_right a b x).trans ((add_le_add h₁.le h₂.le).trans_eq (add_halves r))
  exact ⟨f x, hf _ isOpen_ball ⟨x, mem_ball_self hd, rfl⟩, hz⟩

private theorem converge [CompleteSpace X] (s : ℕ → Set X)
    (hs : ∀ n, (s n).Nonempty)
    (hstep : ∀ n, shrinks (s n) (s (n + 1)) (1 / ((n : ℝ) + 1))) :
    ∃ x ∈ s 0, ∀ V ∈ 𝓝 x, ∀ᶠ n in atTop, s n ⊆ V := by
  have hm : Antitone s :=
    antitone_nat_of_succ_le (fun n => subset_closure.trans (hstep n).2.1)
  choose x hx using hs
  have hc : CauchySeq x := by
    apply Metric.cauchySeq_iff.mpr
    intro ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    exact ⟨n+1, fun i hi j hj => lt_of_le_of_lt
      ((hstep n).2.2 _ (hm hi (hx i)) _ (hm hj (hx j))) hn⟩
  obtain ⟨y, hy⟩ := cauchySeq_tendsto_of_complete hc
  have hcl (n : ℕ) : y ∈ closure (s n) :=
    isClosed_closure.mem_of_tendsto hy ((eventually_ge_atTop n).mono
      fun i hi => subset_closure (hm hi (hx i)))
  refine ⟨y, (hstep 0).2.1 (hcl 1), ?_⟩
  intro V hV
  obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp hV
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  filter_upwards [eventually_ge_atTop (n+1), hy (ball_mem_nhds _ (half_pos hε))] with i hi hi'
  intro z hz
  have hle := ((hstep n).2.2 _ (hm hi hz) _ (hm hi (hx i))).trans_lt hn
  exact he (mem_ball.mpr ((dist_triangle _ (x i) _).trans_lt
    ((add_lt_add hle (mem_ball.mp hi')).trans_eq (add_halves ε))))

omit [MetricSpace X] in
private theorem touches.symm {f g : X → Y} {s t : Set X} (h : touches f s t g) :
    touches g t s f := by
  rwa [touches, inter_comm]

omit [MetricSpace X] in
private theorem touches.ne {f g : X → Y} {s t : Set X} (h : touches f s t g) :
    s.Nonempty := by
  by_contra! he
  simp [touches, he] at h

private theorem meet [CompleteSpace X] [T2Space Y] {f g : X → Y}
    (hf : Continuous f) (hg : Continuous g)
    (hf' : ∀ V, IsOpen V → f '' V ⊆ interior (closure (f '' V)))
    (hg' : ∀ V, IsOpen V → g '' V ⊆ interior (closure (g '' V)))
    {s t : Set X} (hs : IsOpen s) (ht : IsOpen t) (h : touches f s t g) :
    ∃ x ∈ s, ∃ y ∈ t, f x = g y := by
  let D := {p : Set X × Set X // IsOpen p.1 ∧ IsOpen p.2 ∧ touches f p.1 p.2 g}
  have hex (n : ℕ) (p : D) : ∃ q : D,
      shrinks p.val.1 q.val.1 (1 / ((n : ℝ)+1)) ∧ shrinks p.val.2 q.val.2 (1 / ((n : ℝ)+1)) := by
    have hn : 0 < 1 / ((n : ℝ)+1) := by positivity
    obtain ⟨u, hu, hu'⟩ := shrink_one p.property.2.2 p.property.1 hf' hn
    obtain ⟨v, hv, hv'⟩ := shrink_one hu'.symm p.property.2.1 hg' hn
    exact ⟨⟨(u, v), hu.1, hv.1, hv'.symm⟩, hu, hv⟩
  choose step hstep using hex
  let d : ℕ → D := Nat.rec ⟨(s, t), hs, ht, h⟩ step
  obtain ⟨x, hx, hx'⟩ := converge (fun n => (d n).val.1) (fun n => (d n).property.2.2.ne)
    (fun n => (hstep n (d n)).1)
  obtain ⟨y, hy, hy'⟩ := converge (fun n => (d n).val.2) (fun n => (d n).property.2.2.symm.ne)
    (fun n => (hstep n (d n)).2)
  refine ⟨x, hx, y, hy, ?_⟩
  by_contra hne
  obtain ⟨U, V, hU, hV, hfx, hgy, hdis⟩ := t2_separation hne
  obtain ⟨n, hn, hn'⟩ := ((hx' (f ⁻¹' U) (hf.continuousAt.preimage_mem_nhds
    (hU.mem_nhds hfx))).and (hy' (g ⁻¹' V) (hg.continuousAt.preimage_mem_nhds
      (hV.mem_nhds hgy)))).exists
  obtain ⟨z, hz, hz'⟩ := (d n).property.2.2
  obtain ⟨_, hw, a, ha, rfl⟩ := mem_closure_iff.mp (interior_subset hz) _ isOpen_interior hz'
  obtain ⟨_, hu, b, hb, rfl⟩ := mem_closure_iff.mp (interior_subset hw) U hU (hn ha)
  exact Set.disjoint_left.mp hdis hu (hn' hb)

section Maps

variable {G H : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PolishSpace G]
  [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H] (φ : G →* H)

omit [PolishSpace G] [T2Space H] in
private theorem open_closure (h : ∀ U ∈ 𝓝 (1 : G), closure (φ '' U) ∈ 𝓝 (1 : H))
    (V : Set G) (hV : IsOpen V) : φ '' V ⊆ interior (closure (φ '' V)) := by
  rintro _ ⟨x, hx, rfl⟩
  have hu : (fun y => y * x) ⁻¹' V ∈ 𝓝 (1 : G) :=
    (continuous_id.mul continuous_const).continuousAt.preimage_mem_nhds (by
      simpa using hV.mem_nhds hx)
  have hf : Tendsto (fun y => y * (φ x)⁻¹) (𝓝 (φ x)) (𝓝 (1 : H)) := by
    have hg : Continuous (fun y => y * (φ x)⁻¹) := continuous_id.mul continuous_const
    simpa using hg.tendsto (φ x)
  apply mem_interior_iff_mem_nhds.mpr
  refine Filter.mem_of_superset (hf (h _ hu)) ?_
  intro y hy
  have hg : Continuous (fun w => w * φ x) := continuous_id.mul continuous_const
  have hsub : MapsTo (fun w => w * φ x) (φ '' ((fun y => y * x) ⁻¹' V)) (φ '' V) := by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨_, hz, map_mul φ z x⟩
  simpa using hsub.closure hg (show y * (φ x)⁻¹ ∈ _ from hy)

/-- A continuous homomorphism from a Polish group with dense image and with
neighbourhoods contained in the closures of identity-neighbourhood images
is an open surjection. -/
public theorem quotient (hc : Continuous φ) (hd : DenseRange φ)
    (h : ∀ U ∈ 𝓝 (1 : G), closure (φ '' U) ∈ 𝓝 (1 : H)) : IsOpenMap φ ∧ Surjective φ := by
  let := upgradeIsCompletelyMetrizable G
  have h₁ (U : Set G) (hU : U ∈ 𝓝 (1 : G)) : φ '' U ∈ 𝓝 (1 : H) := by
    obtain ⟨V, hV, hVU⟩ := exists_nhds_one_split hU
    let W := interior (V ∩ (fun x => x⁻¹) ⁻¹' V)
    have hw : (1 : G) ∈ W := mem_interior_iff_mem_nhds.mpr
      (inter_mem hV (continuous_inv.continuousAt.preimage_mem_nhds (by simpa)))
    have hop : IsOpen W := isOpen_interior
    have hf := open_closure φ h
    have ha : (1 : H) ∈ interior (closure (φ '' W)) := hf _ hop ⟨1, hw, map_one _⟩
    apply Filter.mem_of_superset (isOpen_interior.mem_nhds ha)
    intro y hy
    let g (z : G) := y * φ z
    have hg : Continuous g := continuous_const.mul hc
    have hg' (A : Set G) (ho : IsOpen A) : g '' A ⊆ interior (closure (g '' A)) := by
      rintro _ ⟨z, hz, rfl⟩
      have hit := mem_interior_iff_mem_nhds.mp (hf _ ho ⟨z, hz, rfl⟩)
      have hf' : Continuous (fun w => y⁻¹ * w) := continuous_const.mul continuous_id
      apply mem_interior_iff_mem_nhds.mpr
      have hpre : (fun w => y⁻¹*w) ⁻¹' closure (φ '' A) ∈ 𝓝 (g z) :=
        hf'.continuousAt.preimage_mem_nhds (by simpa [g])
      refine Filter.mem_of_superset hpre ?_
      intro w hw'
      have hsub : MapsTo (fun v => y*v) (φ '' A) (g '' A) := by
        rintro _ ⟨u, hu, rfl⟩
        exact ⟨u, hu, rfl⟩
      simpa using hsub.closure (continuous_const.mul continuous_id) (show y⁻¹*w ∈ _ from hw')
    have ht : touches φ W W g := ⟨y, hy, hg' _ hop ⟨1, hw, by simp [g]⟩⟩
    obtain ⟨a, ha', b, hb, e⟩ := meet hc hg hf hg' hop hop ht
    exact ⟨_, hVU _ (interior_subset ha').1 _ (interior_subset hb).2, by
      rw [map_mul, map_inv, e]; simp [g]⟩
  have hopen : IsOpenMap φ := by
    rw [isOpenMap_iff_nhds_le]
    intro x
    rw [Filter.le_map_iff]
    intro U hU
    have hu : (fun y => y * x) ⁻¹' U ∈ 𝓝 (1 : G) :=
      (continuous_id.mul continuous_const).continuousAt.preimage_mem_nhds (by simpa)
    have hf : Tendsto (fun y => y * (φ x)⁻¹) (𝓝 (φ x)) (𝓝 (1 : H)) := by
      have hg : Continuous (fun y => y * (φ x)⁻¹) := continuous_id.mul continuous_const
      simpa using hg.tendsto (φ x)
    refine Filter.mem_of_superset (hf (h₁ _ hu)) ?_
    rintro y ⟨z, hz, he⟩
    exact ⟨_, hz, by rw [map_mul, he, inv_mul_cancel_right]⟩
  refine ⟨hopen, ?_⟩
  intro y
  have hsub : (φ.range : Set H) = range φ := rfl
  have ho : IsOpen (φ.range : Set H) := by rw [hsub, ← image_univ]; exact hopen _ isOpen_univ
  have hh := φ.range.isClosed_of_isOpen ho
  exact (hh.closure_eq ▸ (show y ∈ closure (φ.range : Set H) from hd y) : y ∈ (φ.range : Set H))

end Maps
end
end TopologyByExample.OpenProblems.Solutions.Projective

end _Consolidated_001

-- Source: Projective/Raikov.lean
section _Consolidated_002

/-!
# Two-sided group completion

The two-sided uniformity makes the upper completion into a topological
group. For the required universal property we include a proof that a
two-sided Cauchy filter on a Polish group converges. In a compatible
complete metric, Baire's theorem supplies a right translate of the
filter that is Cauchy for this metric. To see density, use the left
Cauchy condition to put a common point into all left translates of an
open set by a filter member, then use the right Cauchy condition to
confine the translates of a smaller open set to an arbitrarily small
metric ball.

This is part of the proof of Ding's theorem (TBE-OP-0117), following
the countable-group approach in Pestov and Uspenskij, *Projectively
universal countable metrizable groups*, arXiv:1409.4108v2, §§2–3,
with a direct proof of the completion and open mapping steps.

The proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Filter Set Topology Function TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.Projective
noncomputable section

variable {G H I : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The Raikov uniformity on a topological group. -/
public abbrev both (G : Type) [Group G] [t : TopologicalSpace G] [IsTopologicalGroup G] :
    UniformSpace G :=
  (IsTopologicalGroup.rightUniformSpace G ⊓ IsTopologicalGroup.leftUniformSpace G).replaceTopology
    (by rw [UniformSpace.toTopologicalSpace_inf]; exact (inf_idem t).symm)

/-- The right-hand half of the Cauchy condition. -/
@[expose] public def RightC (f : I → G) (l : Filter I) :=
  ∀ U ∈ 𝓝 (1 : G), ∃ s ∈ l, ∀ x ∈ s, ∀ y ∈ s, f x * (f y)⁻¹ ∈ U

omit [IsTopologicalGroup G] in
private theorem square_iff {f : I → G} {l : Filter I} :
    RightC f l ↔ Tendsto (fun p : I × I => f p.2 * (f p.1)⁻¹) (l ×ˢ l) (𝓝 1) := by
  rw [tendsto_def]
  constructor
  · intro h U hu
    obtain ⟨s, hs, hsub⟩ := h U hu
    exact mem_prod_iff.mpr ⟨s, hs, s, hs, fun p hp => hsub _ hp.2 _ hp.1⟩
  intro h U hu
  obtain ⟨a, ha, b, hb, hsub⟩ := mem_prod_iff.mp (h U hu)
  exact ⟨a ∩ b, inter_mem ha hb, fun x hx y hy => hsub (a := (y, x)) ⟨hy.1, hx.2⟩⟩

/-- The two-sided Cauchy condition for the image of a proper filter. -/
public theorem both_iff {f : I → G} {l : Filter I} [l.NeBot] :
    Cauchy (uniformSpace := both G) (map f l) ↔ RightC f l ∧ RightC (fun i => (f i)⁻¹) l := by
  let := both G
  rw [cauchy_map_iff']
  change map _ _ ≤ (comap (fun p : G × G => p.2 * p.1⁻¹) (𝓝 (1 : G))) ⊓
    (comap (fun p : G × G => p.1⁻¹ * p.2) (𝓝 (1 : G))) ↔ _
  simp only [le_inf_iff, ← map_le_iff_le_comap, map_map, Function.comp_def]
  rw [square_iff, square_iff]
  simp only [inv_inv]
  refine and_congr Iff.rfl ?_
  constructor <;> intro h <;> exact Tendsto.comp h tendsto_prod_swap

private theorem RightC.mul {f g : I → G} {l : Filter I} [l.NeBot]
    (hf : RightC f l) (hg : RightC g l) : RightC (fun i => f i * g i) l := by
  intro U hu
  obtain ⟨V, hv, hvU⟩ := exists_nhds_one_split hu
  obtain ⟨W, hw, hwV⟩ := exists_nhds_one_split hv
  obtain ⟨s, hs, hf'⟩ := hf W hw
  obtain ⟨i, hi⟩ := Filter.nonempty_of_mem hs
  have hconj : Tendsto (fun z => f i * z * (f i)⁻¹) (𝓝 (1 : G)) (𝓝 1) := by
    have ht : Continuous (fun z : G => f i * z * (f i)⁻¹) := by fun_prop
    simpa using (ht.tendsto (1 : G))
  obtain ⟨t, ht, hg'⟩ := hg _ (hconj hw)
  refine ⟨s ∩ t, inter_mem hs ht, ?_⟩
  intro x hx y hy
  have h := hvU _ (hwV _ (hf' _ hx.1 _ hi) _ (show f i * (g x * (g y)⁻¹) * (f i)⁻¹ ∈ W from
    hg' _ hx.2 _ hy.2)) _ (hwV _ (hf' _ hi _ hy.1) _ (mem_of_mem_nhds hw))
  convert h using 1
  group

private theorem both_mul {f g : I → G} {l : Filter I} [l.NeBot]
    (hf : Cauchy (uniformSpace := both G) (map f l))
    (hg : Cauchy (uniformSpace := both G) (map g l)) :
    Cauchy (uniformSpace := both G) (map (fun i => f i * g i) l) := by
  rw [both_iff] at hf hg ⊢
  exact ⟨hf.1.mul hg.1, by simpa only [mul_inv_rev] using hg.2.mul hf.2⟩

private theorem both_inv {f : I → G} {l : Filter I} [l.NeBot]
    (hf : Cauchy (uniformSpace := both G) (map f l)) :
    Cauchy (uniformSpace := both G) (map (fun i => (f i)⁻¹) l) := by
  rw [both_iff] at hf ⊢
  exact ⟨hf.2, by simpa using hf.1⟩

open UniformSpace (Completion)
section Completeness

private theorem raikov_polish [PolishSpace G] {f : I → G} {l : Filter I} [l.NeBot]
    (hr : RightC f l) (hl : RightC (fun i => (f i)⁻¹) l) :
    ∃ x : G, Tendsto f l (𝓝 x) := by
  let := upgradeIsCompletelyMetrizable G
  let A (ε : ℝ) := {x : G | ∃ s ∈ l, ∃ y : G, ∀ i ∈ s, dist (f i * x) y < ε}
  have hd (ε : ℝ) (hε : 0 < ε) : Dense (interior (A ε)) := by
    rw [dense_iff_inter_open]
    intro V hv hne
    obtain ⟨v, hv'⟩ := hne
    have hv₁ : {z : G | z * v ∈ V} ∈ 𝓝 (1 : G) :=
      (continuous_id.mul continuous_const).continuousAt.preimage_mem_nhds
        (hv.mem_nhds (by simpa))
    obtain ⟨s, hs, hs'⟩ := hl _ hv₁
    obtain ⟨j, hj⟩ := Filter.nonempty_of_mem hs
    let y := f j * v
    have h₀ : (fun p : G × G => p.1 * p.2) ⁻¹' Metric.ball y ε ∈ 𝓝 ((1 : G), y) :=
      continuous_mul.continuousAt.preimage_mem_nhds (by simpa using Metric.ball_mem_nhds y hε)
    rw [nhds_prod_eq] at h₀
    obtain ⟨U, hU, W, hW, hsw⟩ := mem_prod_iff.mp h₀
    obtain ⟨t, ht, ht'⟩ := hr _ hU
    obtain ⟨k, hk, hk'⟩ := Filter.nonempty_of_mem (inter_mem hs ht)
    refine ⟨(f k)⁻¹ * y, ?_, mem_interior_iff_mem_nhds.mpr ?_⟩
    · have hx := hs' k hk j hj
      simpa only [mem_ofPred_eq, inv_inv, mul_assoc, y] using hx
    have hw : (fun z => f k * z) ⁻¹' W ∈ 𝓝 ((f k)⁻¹ * y) :=
      (continuous_const.mul continuous_id).continuousAt.preimage_mem_nhds (by simpa)
    apply Filter.mem_of_superset hw
    intro z hz
    refine ⟨t, ht, y, ?_⟩
    intro i hi
    have hmem : (f i * (f k)⁻¹) * (f k * z) ∈ Metric.ball y ε :=
      hsw (a := (f i * (f k)⁻¹, f k*z)) ⟨ht' _ hi _ hk', hz⟩
    simpa [mul_assoc] using hmem
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen_nat (fun n =>
    isOpen_interior (s := A (1 / ((n : ℝ)+1)))) (fun n => hd _ (by positivity))).nonempty
  have hc : Cauchy (l.map fun i => f i * x) := by
    rw [Metric.cauchy_iff]
    refine ⟨inferInstance, ?_⟩
    intro ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
    obtain ⟨s, hs, y, hy⟩ := interior_subset (mem_iInter.mp hx n)
    refine ⟨Metric.ball y (ε/2), mem_map.mpr (Filter.mem_of_superset hs
      fun i hi => Metric.mem_ball.mpr ((hy i hi).trans hn)), ?_⟩
    intro u hu v hv
    exact (dist_triangle_right _ _ y).trans_lt ((add_lt_add hu hv).trans_eq (add_halves _))
  obtain ⟨z, hz⟩ := CompleteSpace.complete hc
  have hlim : Tendsto (fun i => f i*x) l (𝓝 z) := hz
  exact ⟨z*x⁻¹, by simpa using hlim.mul_const x⁻¹⟩

end Completeness

attribute [local instance] both

private theorem contMul :
    ∃ m : Completion G × Completion G → Completion G, Continuous m ∧
      ∀ x y : G, m (x, y) = ↑(x*y) := by
  let e : G → Completion G := (↑)
  have hd := (Completion.isDenseInducing_coe (α := G)).prodMap
    (Completion.isDenseInducing_coe (α := G))
  let f (p : G × G) := e (p.1 * p.2)
  refine ⟨hd.extend f, ?_, fun x y => hd.extend_eq ?_ (x, y)⟩
  · apply hd.continuous_extend_of_cauchy
    intro p
    let l := comap (Prod.map e e) (𝓝 p)
    have : l.NeBot := hd.comap_nhds_neBot p
    have ht : Tendsto (Prod.map e e) l (𝓝 p) := tendsto_comap
    have h := Completion.isUniformInducing_coe G
    rw [show f = e ∘ fun p : G × G => p.1 * p.2 from rfl,
      ← map_map, show e = _ from rfl, h.cauchy_map_iff]
    apply both_mul
    · rw [← h.cauchy_map_iff, map_map]
      exact (continuous_fst.continuousAt.tendsto.comp ht).cauchy_map
    rw [← h.cauchy_map_iff, map_map]
    exact (continuous_snd.continuousAt.tendsto.comp ht).cauchy_map
  exact (Completion.continuous_coe G).comp continuous_mul

private theorem contInv :
    ∃ inv : Completion G → Completion G, Continuous inv ∧
      ∀ x : G, inv x = ↑(x⁻¹) := by
  let e : G → Completion G := (↑)
  have hd := Completion.isDenseInducing_coe (α := G)
  let f (x : G) := e x⁻¹
  refine ⟨hd.extend f, ?_, fun x => hd.extend_eq ?_ x⟩
  · apply hd.continuous_extend_of_cauchy
    intro p
    let l := comap e (𝓝 p)
    have : l.NeBot := hd.comap_nhds_neBot p
    have ht : Tendsto e l (𝓝 p) := tendsto_comap
    have h := Completion.isUniformInducing_coe G
    have hc : Cauchy (l.map (id : G → G)) := by
      rw [map_id, ← h.cauchy_map_iff]
      exact ht.cauchy_map
    have hx := h.cauchy_map_iff.mpr (both_inv hc)
    rw [map_map] at hx
    exact hx
  exact (Completion.continuous_coe G).comp continuous_inv

private theorem group_structure :
    ∃ (_ : Group (Completion G)), IsTopologicalGroup (Completion G) ∧
      ∀ x y : G, (↑(x*y) : Completion G) = ↑x * ↑y := by
  obtain ⟨m, hm, h₁⟩ := contMul (G := G)
  obtain ⟨i, hi, h₂⟩ := contInv (G := G)
  let : Mul (Completion G) := ⟨fun x y => m (x, y)⟩
  let : Inv (Completion G) := ⟨i⟩
  let : One (Completion G) := ⟨↑(1 : G)⟩
  have hmul : ContinuousMul (Completion G) := ⟨hm⟩
  have hinv : ContinuousInv (Completion G) := ⟨hi⟩
  have h₃ (x y z : Completion G) : x*y*z = x*(y*z) := by
    refine Completion.induction_on₃ x y z (isClosed_eq (by fun_prop) (by fun_prop)) ?_
    intro a b c
    change m (m (a, b), c) = m (a, m (b, c))
    rw [h₁, h₁, h₁, h₁, mul_assoc]
  have h₄ (x : Completion G) : 1*x = x := by
    refine Completion.induction_on x (isClosed_eq (by fun_prop) continuous_id) ?_
    intro a
    change m (↑(1 : G), a) = ↑a
    rw [h₁, one_mul]
  have h₅ (x : Completion G) : x⁻¹*x = 1 := by
    refine Completion.induction_on x (isClosed_eq (by fun_prop) continuous_const) ?_
    intro a
    change m (i a, a) = ↑(1 : G)
    rw [h₂, h₁, inv_mul_cancel]
  let : Group (Completion G) := Group.ofLeftAxioms h₃ h₄ h₅
  exact ⟨inferInstance, ⟨⟩, fun x y => (h₁ x y).symm⟩

/-- Every countable group with a countable identity basis has a Polish group
completion in which homomorphisms into Polish groups extend continuously. -/
public theorem completion (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [Countable G] [(𝓝 (1 : G)).IsCountablyGenerated] :
    ∃ (K : Type) (_ : Group K) (_ : TopologicalSpace K) (j : G →* K),
      IsTopologicalGroup K ∧ T2Space K ∧ PolishSpace K ∧ IsDenseInducing j ∧
      ∀ (H : Type) [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
        [T2Space H] [PolishSpace H] (φ : G →* H), Continuous φ →
        ∃ ψ : K →* H, Continuous ψ ∧ ∀ g, ψ (j g) = φ g := by
  classical
  have hu : (uniformity G).IsCountablyGenerated := by
    change ((comap (fun p : G × G => p.2 * p.1⁻¹) (𝓝 (1 : G))) ⊓
      (comap (fun p : G × G => p.1⁻¹ * p.2) (𝓝 (1 : G)))).IsCountablyGenerated
    infer_instance
  let := UniformSpace.pseudoMetricSpace G
  obtain ⟨grp, top, hg⟩ := group_structure (G := G)
  let j : G →* Completion G := MonoidHom.mk' (fun g => ↑g) hg
  have hd : IsDenseInducing j := Completion.isDenseInducing_coe
  refine ⟨Completion G, grp, inferInstance, j, top, inferInstance, inferInstance, hd, ?_⟩
  intro H _ _ _ _ _ φ hφ
  have hc : Continuous (hd.extend φ) := by
    apply hd.continuous_extend
    intro x
    let l := comap j (𝓝 x)
    have : l.NeBot := hd.comap_nhds_neBot x
    have hj : Tendsto j l (𝓝 x) := tendsto_comap
    have hh : Cauchy (l.map (id : G → G)) := by
      rw [map_id]
      exact (Completion.isUniformInducing_coe G).cauchy_map_iff.mp hj.cauchy_map
    obtain ⟨hr, hl⟩ := both_iff.mp hh
    apply raikov_polish
    · intro U hU
      obtain ⟨s, hs, h⟩ := hr (φ ⁻¹' U) (hφ.continuousAt.preimage_mem_nhds (by simpa))
      refine ⟨s, hs, fun a ha b hb => ?_⟩
      simpa using h a ha b hb
    intro U hU
    obtain ⟨s, hs, h⟩ := hl (φ ⁻¹' U) (hφ.continuousAt.preimage_mem_nhds (by simpa))
    refine ⟨s, hs, fun a ha b hb => ?_⟩
    simpa using h a ha b hb
  have hψ (x y : Completion G) : hd.extend φ (x*y) = hd.extend φ x * hd.extend φ y := by
    refine Completion.induction_on₂ x y (isClosed_eq (by fun_prop) (by fun_prop)) ?_
    intro a b
    change hd.extend φ (j a * j b) = hd.extend φ (j a) * hd.extend φ (j b)
    rw [← map_mul, hd.extend_eq hφ, hd.extend_eq hφ, hd.extend_eq hφ, map_mul]
  exact ⟨MonoidHom.mk' _ hψ, hc, hd.extend_eq hφ⟩

end
end TopologyByExample.OpenProblems.Solutions.Projective

end _Consolidated_002

-- Source: ProperFsigma/Kernel.lean
section _Consolidated_003

/-!
# A countable certificate for a proper Fσ set

In a Polish space, delete every open set on which a given set is Gδ. On the closed
remainder the set and its complement are both dense. Countable sequences with that
common closure certify that a given Fσ set cannot also be Gδ, by the Baire theorem.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace Filter Topology
namespace TopologyByExample.OpenProblems.Solutions.ProperFsigma

variable {X : Type} [TopologicalSpace X] [PolishSpace X]

/-- A set that fails to be Gδ has a nonempty closed subspace on which both sides are dense. -/
theorem kernel {A : Set X} (hbad : ¬ IsGδ A) :
    ∃ P : Set X, P.Nonempty ∧ IsClosed P ∧ P ⊆ closure (P ∩ A) ∧ P ⊆ closure (P ∩ Aᶜ) := by
  classical
  let S := {V : Set X | IsOpen V ∧ IsGδ (A ∪ Vᶜ)}
  let U := ⋃₀ S
  let P := Uᶜ
  have hU : IsOpen U := isOpen_sUnion fun V hV ↦ hV.1
  have hG : IsGδ (A ∪ P) := by
    obtain ⟨T,hTc,hTS,hTU⟩ := isOpen_sUnion_countable S fun V hV ↦ hV.1
    have hEq : A ∪ P = ⋂ V ∈ T, (A ∪ Vᶜ) := by
      simp only [P,U,← hTU]
      ext x
      simp only [mem_union, mem_compl_iff, mem_sUnion, mem_iInter]
      grind
    exact hEq ▸ IsGδ.biInter hTc fun V hV ↦ (hTS hV).2
  have hn : P.Nonempty := by
    by_contra! he
    exact hbad (by simpa [he] using hG)
  refine ⟨P,hn,hU.isClosed_compl,?_,?_⟩
  · intro x hx
    apply mem_closure_iff.mpr
    intro V hV hxV
    by_contra! h
    have he : A ∪ Vᶜ = ((A ∪ P) ∩ U) ∪ Vᶜ := by
      ext z
      change (z ∈ A ∨ z ∉ V) ↔ ((z ∈ A ∨ z ∉ U) ∧ z ∈ U) ∨ z ∉ V
      have hh : ¬ (z ∈ V ∧ z ∈ P ∧ z ∈ A) := fun hz ↦ not_nonempty_iff_eq_empty.mpr h ⟨z,hz⟩
      dsimp only [P, mem_compl_iff] at hh
      grind
    exact hx (mem_sUnion.mpr ⟨V, ⟨hV, he ▸ (hG.inter hU.isGδ).union hV.isClosed_compl.isGδ⟩, hxV⟩)
  · intro x hx
    apply mem_closure_iff.mpr
    intro V hV hxV
    by_contra! h
    have he : A ∪ Vᶜ = (A ∪ P) ∪ Vᶜ := by
      ext z
      change (z ∈ A ∨ z ∉ V) ↔ (z ∈ A ∨ z ∈ P) ∨ z ∉ V
      have hh : ¬ (z ∈ V ∧ z ∈ P ∧ z ∉ A) := fun hz ↦ not_nonempty_iff_eq_empty.mpr h ⟨z,hz⟩
      grind
    exact hx (mem_sUnion.mpr ⟨V, ⟨hV, he ▸ hG.union hV.isClosed_compl.isGδ⟩, hxV⟩)

private theorem sequence_for {P Z : Set X} (hn : P.Nonempty) (hc : IsClosed P)
    (hd : P ⊆ closure (P ∩ Z)) : ∃ s : ℕ → X, range s ⊆ Z ∧ closure (range s) = P := by
  obtain ⟨T,hTc,hT,hC⟩ := exists_countable_dense_subset (P ∩ Z)
  have eqn : closure T = P := subset_antisymm
    (hc.closure_subset_iff.mpr (hT.trans inter_subset_left))
    (hd.trans (by simpa using closure_mono hC))
  have hne : T.Nonempty := by
    by_contra! h
    exact hn.ne_empty (by simpa [h] using eqn.symm)
  obtain ⟨s,hs⟩ := hTc.exists_eq_range hne
  exact ⟨s, hs ▸ hT.trans inter_subset_right, hs ▸ eqn⟩

/-- Two sequences on opposite sides of A with the same closed support. -/
def Cert (A : Set X) (p q : ℕ → X) : Prop :=
  range p ⊆ A ∧ range q ⊆ Aᶜ ∧ closure (range p) = closure (range q)

/-- Every non-Gδ set admits a pair of certifying sequences. -/
theorem exists_cert {A : Set X} (h : ¬ IsGδ A) : ∃ p q, Cert A p q := by
  obtain ⟨P, hn, hc, h1, h2⟩ := kernel h
  obtain ⟨p, hp, ep⟩ := sequence_for hn hc h1
  obtain ⟨q, hq, eq⟩ := sequence_for hn hc h2
  exact ⟨p, q, hp, hq, ep.trans eq.symm⟩

/-- A pair of certifying sequences prevents an Fσ set from being Gδ. -/
theorem Cert.not_gdelta {A : Set X} {p q : ℕ → X} (h : Cert A p q) (hF : IsGδ Aᶜ) :
    ¬ IsGδ A := by
  intro hG
  let P := closure (range p)
  have : PolishSpace P := isClosed_closure.polishSpace
  have : Nonempty P := ⟨p 0, subset_closure (mem_range_self _)⟩
  have dense_side (Z : Set X) (r : ℕ → X) (hs : range r ⊆ Z) (he : closure (range r) = P) :
      Dense (Subtype.val ⁻¹' Z : Set P) := by
    intro x
    apply closure_subtype.mpr
    refine closure_mono ?_ (he.symm ▸ x.property : x.val ∈ closure (range r))
    rintro z hz
    exact ⟨⟨z, he ▸ subset_closure hz⟩, hs hz, rfl⟩
  have r1 : (Subtype.val ⁻¹' A : Set P) ∈ residual P := mem_residual.mpr
    ⟨_, Subset.rfl, hG.preimage continuous_subtypeVal,
    dense_side A p h.1 rfl⟩
  have r2 : (Subtype.val ⁻¹' Aᶜ : Set P) ∈ residual P := mem_residual.mpr
    ⟨_, Subset.rfl, hF.preimage continuous_subtypeVal,
    dense_side Aᶜ q h.2.1 h.2.2.symm⟩
  obtain ⟨x,hx,hxc⟩ := (dense_of_mem_residual (inter_mem r1 r2)).nonempty
  exact hxc hx

end TopologyByExample.OpenProblems.Solutions.ProperFsigma

end

end _Consolidated_003

-- Source: ScottBool/Interval.lean
section _Consolidated_004

/-!
# Relative algebras of a complete Boolean algebra

For an element `a` of a complete Boolean algebra `α`, the interval `Set.Iic a` is again a
complete Boolean algebra, with top `a` and relative complement `x ↦ a ⊓ xᶜ`
(`instCompleteBooleanAlgebraIic`). The map `x ↦ (x ⊓ a, x ⊓ aᶜ)` is an order isomorphism of `α`
onto `Set.Iic a × Set.Iic aᶜ` (`iicProdIicCompl`). Both facts are standard.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.ScottBool

variable {α : Type*} [CompleteBooleanAlgebra α]

/-- The interval below an element of a complete Boolean algebra is a complete Boolean algebra. -/
instance instCompleteBooleanAlgebraIic (a : α) : CompleteBooleanAlgebra (Iic a) where
  __ := (inferInstance : CompleteLattice (Iic a))
  __ := (inferInstance : DistribLattice (Iic a))
  compl x := ⟨a ⊓ (x : α)ᶜ, inf_le_left⟩
  inf_compl_le_bot x := by
    change (x : α) ⊓ (a ⊓ (x : α)ᶜ) ≤ ⊥
    rw [inf_left_comm, inf_compl_self, inf_bot_eq]
  top_le_sup_compl x := by
    change a ≤ (x : α) ⊔ a ⊓ (x : α)ᶜ
    rw [sup_inf_left, sup_compl_eq_top, inf_top_eq]
    exact le_sup_right

@[simp] theorem Iic.coe_compl {a : α} (x : Iic a) : ((xᶜ : Iic a) : α) = a ⊓ (x : α)ᶜ := rfl

/-- The Boolean decomposition `x ↦ (x ⊓ a, x ⊓ aᶜ)` of `α` along an element `a`. -/
def iicProdIicCompl (a : α) : α ≃o Iic a × Iic aᶜ where
  toFun x := (⟨x ⊓ a, inf_le_right⟩, ⟨x ⊓ aᶜ, inf_le_right⟩)
  invFun p := (p.1 : α) ⊔ (p.2 : α)
  left_inv x := by
    change x ⊓ a ⊔ x ⊓ aᶜ = x
    rw [← inf_sup_left, sup_compl_eq_top, inf_top_eq]
  right_inv p := by
    obtain ⟨⟨u, hu⟩, ⟨v, hv⟩⟩ := p
    have hu' : u ⊓ aᶜ = ⊥ := le_bot_iff.1 ((inf_le_inf_right aᶜ hu).trans (inf_compl_self a).le)
    have hv' : v ⊓ a = ⊥ := le_bot_iff.1 ((inf_le_inf_right a hv).trans (compl_inf_self a).le)
    ext
    · change (u ⊔ v) ⊓ a = u
      rw [inf_sup_right, inf_eq_left.2 hu, hv', sup_bot_eq]
    · change (u ⊔ v) ⊓ aᶜ = v
      rw [inf_sup_right, inf_eq_left.2 hv, hu', bot_sup_eq]
  map_rel_iff' {x y} := by
    constructor
    · rintro ⟨h1, h2⟩
      have h1' : x ⊓ a ≤ y ⊓ a := h1
      have h2' : x ⊓ aᶜ ≤ y ⊓ aᶜ := h2
      calc x = x ⊓ a ⊔ x ⊓ aᶜ := by rw [← inf_sup_left, sup_compl_eq_top, inf_top_eq]
        _ ≤ y ⊓ a ⊔ y ⊓ aᶜ := sup_le_sup h1' h2'
        _ = y := by rw [← inf_sup_left, sup_compl_eq_top, inf_top_eq]
    · intro h
      exact ⟨inf_le_inf_right a h, inf_le_inf_right aᶜ h⟩

end TopologyByExample.OpenProblems.Solutions.ScottBool

end

end _Consolidated_004

-- Source: TbeOp0801/Half.lean
section _Consolidated_005

/-!
# The complete metrizable vector space of half-summable real sequences

Use bounded partial sums to match the formulation of the absolute selector questions.
The compatible metric is the supremum of the partial sums for the difference.
No local convexity or normed space structure is used.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
noncomputable section
namespace TopologyByExample.OpenProblems.Solutions.SelectionObstruction.Half

/-- Partial sums of the square roots of the absolute coordinates. -/
def mass (x : ℕ → ℝ) (m : ℕ) := ∑ i ∈ Finset.range m, Real.sqrt |x i|

theorem mass_add (x y : ℕ → ℝ) (m : ℕ) : mass (x + y) m ≤ mass x m + mass y m := by
  unfold mass
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i _
  rw [Pi.add_apply, Real.sqrt_le_left (by positivity)]
  have h := abs_add_le (x i) (y i)
  nlinarith [Real.sq_sqrt (abs_nonneg (x i)), Real.sq_sqrt (abs_nonneg (y i)),
    mul_nonneg (Real.sqrt_nonneg |x i|) (Real.sqrt_nonneg |y i|)]

theorem mass_smul (r : ℝ) (x : ℕ → ℝ) (m : ℕ) :
    mass (r • x) m = Real.sqrt |r| * mass x m := by
  simp only [mass, Pi.smul_apply, smul_eq_mul, abs_mul, Real.sqrt_mul (abs_nonneg r),
    Finset.mul_sum]

theorem mass_neg (x : ℕ → ℝ) (m : ℕ) : mass (-x) m = mass x m := by
  simp [mass]

/-- The underlying algebraic submodule of real sequences. -/
def sequences : Submodule ℝ (ℕ → ℝ) where
  carrier := {x | ∃ M, ∀ m, mass x m ≤ M}
  zero_mem' := ⟨0, by simp [mass]⟩
  add_mem' := by
    rintro x y ⟨M, hx⟩ ⟨N, hy⟩
    exact ⟨M + N, fun m => (mass_add x y m).trans (add_le_add (hx m) (hy m))⟩
  smul_mem' := by
    rintro r x ⟨M, hx⟩
    exact ⟨Real.sqrt |r| * M, fun m => by
      rw [mass_smul]
      exact mul_le_mul_of_nonneg_left (hx m) (Real.sqrt_nonneg _)⟩

/-- Half-summable sequences with their own metric topology. -/
def Space := ↥sequences

instance : AddCommGroup Space := inferInstanceAs (AddCommGroup ↥sequences)
instance : Module ℝ Space := inferInstanceAs (Module ℝ ↥sequences)

/-- The sequence underlying a vector. -/
def coord (x : Space) : ℕ → ℝ := (x : ↥sequences).val

theorem coord_sub (x y : Space) : coord (x - y) = coord x - coord y := rfl

theorem coord_smul (r : ℝ) (x : Space) : coord (r • x) = r • coord x := rfl

/-- Supremum of the increasing partial sums. -/
def size (x : Space) := ⨆ m, mass (coord x) m

theorem mass_le_size (x : Space) (m : ℕ) : mass (coord x) m ≤ size x := by
  obtain ⟨M, hM⟩ := (x : ↥sequences).property
  apply le_ciSup _ m
  exact ⟨M, by rintro _ ⟨k, rfl⟩; exact hM k⟩

theorem sqrt_le_size (x : Space) (i : ℕ) : Real.sqrt |coord x i| ≤ size x :=
  (Finset.single_le_sum (f := fun j => Real.sqrt |coord x j|) (fun _ _ => Real.sqrt_nonneg _)
    (Finset.mem_range.mpr (Nat.lt_succ_self i))).trans (mass_le_size x (i + 1))

theorem size_add (x y : Space) : size (x + y) ≤ size x + size y :=
  ciSup_le fun m => (mass_add (coord x) (coord y) m).trans
    (add_le_add (mass_le_size x m) (mass_le_size y m))

theorem size_neg (x : Space) : size (-x) = size x := by
  exact congrArg iSup (funext (mass_neg (coord x)))

theorem size_smul (r : ℝ) (x : Space) : size (r • x) ≤ Real.sqrt |r| * size x := by
  apply ciSup_le
  intro m
  rw [coord_smul, mass_smul]
  exact mul_le_mul_of_nonneg_left (mass_le_size _ _) (Real.sqrt_nonneg _)

theorem size_zero : size 0 = 0 := by
  have hc : coord 0 = 0 := rfl
  simp [size, hc, mass]

instance : MetricSpace Space where
  dist x y := size (x - y)
  dist_self x := by rw [sub_self, size_zero]
  dist_comm x y := by rw [← size_neg, neg_sub]
  dist_triangle x y z := by
    simpa only [sub_add_sub_cancel] using size_add (x - y) (y - z)
  eq_of_dist_eq_zero := by
    intro x y h
    apply sub_eq_zero.mp
    apply Subtype.ext
    funext i
    have h' := sqrt_le_size (x - y) i
    rw [h, Real.sqrt_le_left le_rfl, zero_pow (by decide : 2 ≠ 0)] at h'
    exact abs_nonpos_iff.mp h'

theorem dist_def (x y : Space) : dist x y = size (x - y) := rfl

private theorem plus_bound (p q : Space × Space) :
    dist (p.1 + p.2) (q.1 + q.2) ≤ dist p.1 q.1 + dist p.2 q.2 := by
  rw [dist_def, add_sub_add_comm]
  exact size_add _ _

instance : IsTopologicalAddGroup Space where
  continuous_add := by
    apply continuous_iff_continuousAt.mpr
    intro p
    apply tendsto_iff_dist_tendsto_zero.mpr
    apply squeeze_zero (fun _ => dist_nonneg) (fun q => plus_bound q p)
    have hfst := tendsto_iff_dist_tendsto_zero.mp (continuous_fst.tendsto p)
    have hsnd := tendsto_iff_dist_tendsto_zero.mp (continuous_snd.tendsto p)
    simpa only [add_zero] using hfst.add hsnd
  continuous_neg := by
    apply continuous_iff_continuousAt.mpr
    intro x
    apply tendsto_iff_dist_tendsto_zero.mpr
    simpa only [id_eq, dist_def, neg_sub_neg, ← neg_sub _ x, size_neg] using
      (tendsto_iff_dist_tendsto_zero.mp (continuous_id.tendsto x))

private theorem scale_bound (p q : ℝ × Space) :
    dist (p.1 • p.2) (q.1 • q.2) ≤
      Real.sqrt |p.1| * dist p.2 q.2 + Real.sqrt |p.1 - q.1| * size q.2 := by
  apply (dist_triangle _ (p.1 • q.2) _).trans
  rw [dist_def, ← smul_sub, dist_def (p.1 • q.2), ← sub_smul]
  exact add_le_add (size_smul _ _) (size_smul _ _)

instance : ContinuousSMul ℝ Space where
  continuous_smul := by
    apply continuous_iff_continuousAt.mpr
    intro p
    apply tendsto_iff_dist_tendsto_zero.mpr
    apply squeeze_zero (fun _ => dist_nonneg) (fun q => scale_bound q p)
    have hfst := continuous_fst.tendsto p
    have hsnd := tendsto_iff_dist_tendsto_zero.mp (continuous_snd.tendsto p)
    simpa only [sub_self, abs_zero, Real.sqrt_zero, zero_mul, mul_zero, add_zero] using
      (hfst.abs.sqrt.mul hsnd).add
        ((hfst.sub (tendsto_const_nhds (x := p.1))).abs.sqrt.mul
          (tendsto_const_nhds (x := size p.2)))

private theorem coord_cauchy {u : ℕ → Space} (hu : CauchySeq u) (i : ℕ) :
    CauchySeq fun n => coord (u n) i := by
  apply Metric.cauchySeq_iff.mpr
  intro ε hε
  obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hu (Real.sqrt ε) (Real.sqrt_pos.2 hε)
  refine ⟨N, fun j hj k hk => ?_⟩
  rw [Real.dist_eq, ← Real.sqrt_lt_sqrt_iff (abs_nonneg _)]
  exact (sqrt_le_size (u j - u k) i).trans_lt (hN j hj k hk)

instance : CompleteSpace Space := by
  apply Metric.complete_of_cauchySeq_tendsto
  intro u hu
  choose v hv using fun i => cauchySeq_tendsto_of_complete (coord_cauchy hu i)
  have h (ε : ℝ) (hε : 0 < ε) :
      ∃ N, ∀ j ≥ N, ∀ m, mass (coord (u j) - v) m ≤ ε := by
    obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hu ε hε
    refine ⟨N, fun j hj m => ?_⟩
    have ht : Tendsto (fun k => mass (coord (u j) - coord (u k)) m)
        atTop (𝓝 (mass (coord (u j) - v) m)) := by
      unfold mass
      exact tendsto_finsetSum _ fun i _ =>
        ((tendsto_const_nhds (x := coord (u j) i)).sub (hv i)).abs.sqrt
    apply le_of_tendsto ht
    filter_upwards [eventually_ge_atTop N] with k hk
    exact (mass_le_size (u j - u k) m).trans (hN j hj k hk).le
  obtain ⟨N, hN⟩ := h 1 one_pos
  have hdiff : coord (u N) - v ∈ sequences := ⟨1, hN N le_rfl⟩
  have huN : coord (u N) ∈ sequences := (u N : ↥sequences).property
  have hv' : v ∈ sequences := by
    simpa only [sub_sub_cancel] using sequences.sub_mem huN hdiff
  let x : Space := (⟨v, hv'⟩ : ↥sequences)
  refine ⟨x, Metric.tendsto_nhds.mpr fun ε hε => ?_⟩
  obtain ⟨K, hK⟩ := h (ε / 2) (half_pos hε)
  filter_upwards [eventually_ge_atTop K] with j hj
  exact lt_of_le_of_lt (ciSup_le (hK j hj)) (half_lt_self hε)

/-- The topology used in the two questions about this sequence space. -/
abbrev statedTopology : TopologicalSpace Space := generateFrom
  {U : Set Space | ∃ x : Space, ∃ ε : ℝ, 0 < ε ∧
    U = {y : Space | ∃ r < ε, ∀ m, mass (coord x - coord y) m ≤ r}}

private theorem ball_eq (x : Space) (ε : ℝ) : Metric.ball x ε =
    {y : Space | ∃ r < ε, ∀ m, mass (coord x - coord y) m ≤ r} := by
  ext y
  rw [Metric.mem_ball, dist_comm]
  exact ⟨fun h => ⟨_, h, mass_le_size (x - y)⟩, fun ⟨_, hr, hm⟩ => (ciSup_le hm).trans_lt hr⟩

theorem statedTopology_eq : statedTopology = (inferInstance : TopologicalSpace Space) := by
  apply le_antisymm
  · intro V hV
    apply (@isOpen_iff_forall_mem_open Space statedTopology V).mpr
    intro x hx
    obtain ⟨ε, hε, h⟩ := Metric.isOpen_iff.mp hV x hx
    exact ⟨_, h, isOpen_generateFrom_of_mem ⟨x, ε, hε, ball_eq x ε⟩, Metric.mem_ball_self hε⟩
  · apply le_generateFrom
    rintro _ ⟨x, ε, _, rfl⟩
    rw [← ball_eq]
    exact Metric.isOpen_ball

theorem mass_atom (t : ℝ) (i m : ℕ) :
    mass (Pi.single i t) m ≤ Real.sqrt |t| := by
  simp only [mass, Pi.single_apply, apply_ite abs, abs_zero, apply_ite Real.sqrt, Real.sqrt_zero,
    Finset.sum_ite_eq', Finset.mem_range]
  split_ifs <;> first | exact le_rfl | exact Real.sqrt_nonneg _

/-- The sequence supported at one index. -/
def atom (t : ℝ) (i : ℕ) : Space :=
  (⟨Pi.single i t, Real.sqrt |t|, mass_atom t i⟩ : ↥sequences)

theorem atom_le (t : ℝ) (i : ℕ) : dist (atom t i) 0 ≤ Real.sqrt |t| := by
  rw [dist_def, sub_zero]
  exact ciSup_le (mass_atom t i)

private theorem coord_sum (f : ℕ → Space) (n : ℕ) :
    coord (∑ i ∈ Finset.range n, f i) = ∑ i ∈ Finset.range n, coord (f i) := by
  let h : Space →+ (ℕ → ℝ) := {
    toFun := coord
    map_zero' := rfl
    map_add' := fun _ _ => rfl }
  exact map_sum h f _

private theorem avg_far {n : ℕ} {c : ℝ} (hc : 0 ≤ c) (hs : (n : ℝ) * c = 1) :
    1 ≤ dist (∑ i ∈ Finset.range n, c • atom c i) 0 := by
  rw [dist_def, sub_zero]
  apply le_trans _ (mass_le_size _ n)
  rw [coord_sum]
  have h (j : ℕ) (hj : j ∈ Finset.range n) :
      Real.sqrt |(∑ i ∈ Finset.range n, coord (c • atom c i)) j| = c := by
    have hval : (∑ i ∈ Finset.range n, coord (c • atom c i)) j = c * c := by
      rw [Finset.sum_apply, Finset.sum_eq_single_of_mem j hj]
      · change c * (Pi.single j c : ℕ → ℝ) j = c * c
        rw [Pi.single_eq_same]
      · intro i _ hij
        change c * (Pi.single i c : ℕ → ℝ) j = 0
        rw [Pi.single_eq_of_ne hij.symm, mul_zero]
    rw [hval, abs_of_nonneg (mul_nonneg hc hc), Real.sqrt_mul_self hc]
  rw [mass, Finset.sum_congr rfl h, Finset.sum_const, Finset.card_range, nsmul_eq_mul, hs]

/-- No open convex zero neighborhood fits in the open unit ball. -/
theorem no_convex_nhds (V : Set Space) (hV : IsOpen V) (h0 : 0 ∈ V) (hc : Convex ℝ V) :
    ¬ V ⊆ Metric.ball 0 1 := by
  obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hV _ h0
  obtain ⟨n, hn⟩ := (tendsto_one_div_add_atTop_nhds_zero_nat.eventually
    (gt_mem_nhds (show 0 < ε ^ 2 by positivity))).exists
  let c := 1 / ((n : ℝ) + 1)
  have hp : 0 ≤ c := by unfold c; positivity
  have hs : ((n + 1 : ℕ) : ℝ) * c = 1 := by
    unfold c
    rw [Nat.cast_add, Nat.cast_one, mul_one_div_cancel (by positivity)]
  have ha (i : ℕ) : atom c i ∈ V := by
    apply hsub
    apply (atom_le c i).trans_lt
    rw [abs_of_nonneg hp, Real.sqrt_lt' hε]
    exact hn
  have hsum : ∑ _ ∈ Finset.range (n + 1), c = 1 := by
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, hs]
  intro hv
  have h := hv (hc.sum_mem (fun _ _ => hp) hsum (fun i _ => ha i))
  exact (avg_far hp hs).not_gt (Metric.mem_ball.mp h)

end TopologyByExample.OpenProblems.Solutions.SelectionObstruction.Half

end
end

end _Consolidated_005

-- Source: TbeOp1142/Isometries.lean
section _Consolidated_006

/-!
# Pointwise convergence of surjective isometries

On a separable metric space, testing at a countable dense set gives a second-countable
Hausdorff group topology on the full isometry group.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1142

/-- The isometries of a nonempty separable metric space admit a second-countable Hausdorff
group topology. -/
theorem exists_isometry_group_topology (E : Type*) [MetricSpace E] [SecondCountableTopology E]
    [Nonempty E] : ∃ t : TopologicalSpace (E ≃ᵢ E),
      @IsTopologicalGroup _ t _ ∧ @T2Space _ t ∧ @SecondCountableTopology _ t := by
  let F (g : E ≃ᵢ E) (n : ℕ) := g (denseSeq E n)
  let t : TopologicalSpace (E ≃ᵢ E) := .induced F inferInstance
  have he : IsEmbedding F := by
    refine ⟨⟨rfl⟩, fun g h heq ↦ ?_⟩
    apply IsometryEquiv.ext
    exact congrFun ((denseRange_denseSeq E).equalizer g.continuous h.continuous heq)
  have ev (x : E) : Continuous fun g : E ≃ᵢ E ↦ g x := by
    rw [continuous_iff_continuousAt]
    intro g
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    obtain ⟨n, hn⟩ := (denseRange_denseSeq E).exists_dist_lt x (show 0 < ε / 3 by positivity)
    let z := denseSeq E n
    have hc := (continuous_apply n).comp he.continuous
    filter_upwards [Metric.tendsto_nhds.mp (hc.continuousAt (x := g)) (ε / 3)
      (by positivity)] with h hh
    change dist (h z) (g z) < ε / 3 at hh
    have h1 := dist_triangle (h x) (h z) (g x)
    have h2 := dist_triangle (h z) (g z) (g x)
    rw [h.dist_eq] at h1
    rw [g.dist_eq, dist_comm z x] at h2
    change dist x z < ε / 3 at hn
    linarith
  have : ContinuousMul (E ≃ᵢ E) := ⟨by
    apply he.continuous_iff.mpr
    apply continuous_pi
    intro n
    rw [continuous_iff_continuousAt]
    intro p
    let x := denseSeq E n
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    have h1 := ((ev (p.2 x)).comp continuous_fst).continuousAt (x := p)
    have h2 := ((ev x).comp continuous_snd).continuousAt (x := p)
    filter_upwards [Metric.tendsto_nhds.mp h1 (ε / 2) (by positivity),
      Metric.tendsto_nhds.mp h2 (ε / 2) (by positivity)] with q hq hr
    change dist (q.1 (q.2 x)) (p.1 (p.2 x)) < ε
    change dist (q.1 (p.2 x)) (p.1 (p.2 x)) < ε / 2 at hq
    change dist (q.2 x) (p.2 x) < ε / 2 at hr
    have ht := dist_triangle (q.1 (q.2 x)) (q.1 (p.2 x)) (p.1 (p.2 x))
    rw [q.1.dist_eq] at ht
    linarith
    ⟩
  have : ContinuousInv (E ≃ᵢ E) := ⟨by
    apply he.continuous_iff.mpr
    apply continuous_pi
    intro n
    rw [continuous_iff_continuousAt]
    intro g
    let x := denseSeq E n
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    filter_upwards [Metric.tendsto_nhds.mp ((ev (g.symm x)).continuousAt (x := g)) ε hε]
      with h hh
    change dist (h.symm x) (g.symm x) < ε
    rw [← h.dist_eq, h.apply_symm_apply, dist_comm]
    simpa only [g.apply_symm_apply] using hh⟩
  exact ⟨t, {}, he.t2Space, he.toIsInducing.secondCountableTopology⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1142

end

end _Consolidated_006

-- Source: TbeOp2253/Lattice.lean
section _Consolidated_007

/-!
# Join-prime and compact elements of a partial order

These order-theoretic notions are used to transport information through an order isomorphism of
lattices of Scott-closed sets. In a partial order `L`:

* `IsJP a`: `a` is not a least element and lies below one of `b`, `c` whenever it lies below a
  least upper bound of `b` and `c` (for Scott-closed sets: nonempty irreducible sets);
* `IsSClosedFam 𝓕`: `𝓕` consists of join-prime elements, is downward closed among join-prime
  elements and contains every least upper bound of a nonempty directed subfamily (for
  Scott-closed sets: a Scott-closed set of the order sobrification);
* `IsCompactEl t`: `t` belongs to every such family whose least upper bound lies above `t`.

All three notions, and finiteness of principal lower sets, are invariant under order isomorphisms.
The notion of compactness is a variant, without the irreducibility of the family, of the
relation `≺` of Ho, Goubault-Larrecq, Jung and Xi, as quoted by Chen and He (*Cσ-unique dcpos:
intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint, Section 4.1).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2253

variable {L M : Type*} [PartialOrder L] [PartialOrder M]

/-- A join-prime element: not least, and below `b` or `c` whenever below a least upper bound
of `b` and `c`. -/
def IsJP (a : L) : Prop :=
  (∃ b, ¬ a ≤ b) ∧ ∀ b c s, IsLUB ({b, c} : Set L) s → a ≤ s → a ≤ b ∨ a ≤ c

/-- A family of join-prime elements, downward closed among join-prime elements and closed under
least upper bounds of nonempty directed subfamilies. -/
structure IsSClosedFam (𝓕 : Set L) : Prop where
  jp : ∀ a ∈ 𝓕, IsJP a
  lower : ∀ a ∈ 𝓕, ∀ b, IsJP b → b ≤ a → b ∈ 𝓕
  dir : ∀ 𝒟 ⊆ 𝓕, 𝒟.Nonempty → DirectedOn (· ≤ ·) 𝒟 → ∀ s, IsLUB 𝒟 s → s ∈ 𝓕

/-- A compact element: it belongs to every `IsSClosedFam` family whose least upper bound lies
above it. -/
def IsCompactEl (t : L) : Prop :=
  ∀ 𝓕 : Set L, IsSClosedFam 𝓕 → ∀ s, IsLUB 𝓕 s → t ≤ s → t ∈ 𝓕

/-- Join-primeness is preserved by order isomorphisms. -/
theorem IsJP.map (f : L ≃o M) {a : L} (h : IsJP a) : IsJP (f a) := by
  obtain ⟨⟨b, hb⟩, h2⟩ := h
  refine ⟨⟨f b, fun hle ↦ hb (f.le_iff_le.1 hle)⟩, fun b' c' s' hs hle ↦ ?_⟩
  have hs' : IsLUB ({f.symm b', f.symm c'} : Set L) (f.symm s') := by
    rw [← image_pair, f.symm.isLUB_image, OrderIso.symm_symm, f.apply_symm_apply]; exact hs
  have hle' : a ≤ f.symm s' := by rw [← f.le_iff_le, f.apply_symm_apply]; exact hle
  rcases h2 _ _ _ hs' hle' with h | h
  · left; rw [← f.apply_symm_apply b']; exact f.le_iff_le.2 h
  · right; rw [← f.apply_symm_apply c']; exact f.le_iff_le.2 h

/-- Join-primeness is reflected by order isomorphisms. -/
theorem isJP_map_iff (f : L ≃o M) {a : L} : IsJP (f a) ↔ IsJP a :=
  ⟨fun h ↦ by simpa using h.map f.symm, fun h ↦ h.map f⟩

/-- The preimage of an `IsSClosedFam` family under an order isomorphism is one. -/
theorem IsSClosedFam.comap (f : L ≃o M) {𝓕 : Set M} (h : IsSClosedFam 𝓕) :
    IsSClosedFam (f ⁻¹' 𝓕) where
  jp a ha := (isJP_map_iff f).1 (h.jp _ ha)
  lower a ha b hb hba := h.lower _ ha _ (hb.map f) (f.le_iff_le.2 hba)
  dir 𝒟 h𝒟 hne hdir s hs := by
    refine h.dir (f '' 𝒟) (image_subset_iff.2 h𝒟) (hne.image f) ?_ (f s)
      ((f.isLUB_image').2 hs)
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, hxz, hyz⟩ := hdir x hx y hy
    exact ⟨f z, mem_image_of_mem f hz, f.le_iff_le.2 hxz, f.le_iff_le.2 hyz⟩

/-- Compactness is preserved by order isomorphisms. -/
theorem IsCompactEl.map (f : L ≃o M) {t : L} (h : IsCompactEl t) : IsCompactEl (f t) := by
  intro 𝓕 h𝓕 s hs hts
  have hs' : IsLUB (f ⁻¹' 𝓕) (f.symm s) := by
    rw [f.isLUB_preimage, f.apply_symm_apply]; exact hs
  have hle : t ≤ f.symm s := by rw [← f.le_iff_le, f.apply_symm_apply]; exact hts
  exact h _ (h𝓕.comap f) _ hs' hle

/-- Finiteness of the principal lower set is preserved by order isomorphisms. -/
theorem finite_Iic_map (f : L ≃o M) {a : L} (h : (Iic a).Finite) : (Iic (f a)).Finite := by
  rw [← f.image_Iic]; exact h.image f

/-- A least upper bound of a nonempty directed family of join-prime elements is join-prime. -/
theorem isJP_of_directed {𝒟 : Set L} (hne : 𝒟.Nonempty) (hdir : DirectedOn (· ≤ ·) 𝒟)
    (hjp : ∀ d ∈ 𝒟, IsJP d) {s : L} (hs : IsLUB 𝒟 s) : IsJP s := by
  obtain ⟨d₀, hd₀⟩ := hne
  refine ⟨?_, fun b c t hbc hst ↦ ?_⟩
  · obtain ⟨b, hb⟩ := (hjp d₀ hd₀).1
    exact ⟨b, fun h ↦ hb ((hs.1 hd₀).trans h)⟩
  have hd : ∀ d ∈ 𝒟, d ≤ b ∨ d ≤ c := fun d hd ↦
    (hjp d hd).2 b c t hbc ((hs.1 hd).trans hst)
  by_cases hb : ∀ d ∈ 𝒟, d ≤ b
  · exact Or.inl (hs.2 hb)
  · right
    refine hs.2 fun d hd' ↦ ?_
    push Not at hb
    obtain ⟨d₁, hd₁, hd₁b⟩ := hb
    obtain ⟨d₂, hd₂, h₁, h₂⟩ := hdir d₁ hd₁ d hd'
    rcases hd d₂ hd₂ with h | h
    · exact absurd (h₁.trans h) hd₁b
    · exact h₂.trans h

end TopologyByExample.OpenProblems.Solutions.TbeOp2253

end

end _Consolidated_007

-- Source: TbeOp3680/Winding.lean
section _Consolidated_008

/-!
# Winding numbers for three colors on neighboring graph layers

Two-step walks in the triangle have signed increment determined by their endpoints.
On an odd walk whose endpoint colors agree, the signed increment is nonzero.
Summing the two-step identity across successive layers contradicts contraction to an apex.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3680

private def step (a b : Fin 3) : ℤ :=
  if a = b then 0 else if b = a + 1 then 1 else -1

private theorem step_antisymm : ∀ a b : Fin 3, step b a = -step a b := by decide

private theorem step_odd : ∀ a b : Fin 3, a ≠ b → step a b % 2 = 1 := by decide

private theorem two_steps : ∀ a b c : Fin 3, a ≠ b → b ≠ c →
    step a b + step b c = -2 * step a c := by decide

variable {A : Type} (u v : ℕ → A)

private def walk (w : A → A → ℤ) : ℕ → ℤ
  | 0 => w (u 0) (v 0)
  | n + 1 => w (u (n + 1)) (u n) + walk w n + w (v n) (v (n + 1))

private def edge (p q : A → Fin 3) (a b : A) : ℤ :=
  step (p a) (q b) + step (q a) (p b)

private def crossProper (R : A → A → Prop) (p q : A → Fin 3) :=
  ∀ a b, R a b → p a ≠ q b ∧ p b ≠ q a

private theorem cross_symm {R : A → A → Prop} {p q : A → Fin 3} (h : crossProper R p q) :
    crossProper R q p := fun a b hab ↦ ⟨(h a b hab).2.symm, (h a b hab).1.symm⟩

private theorem edge_diff (p q r : A → Fin 3) (a b : A)
    (hab : p a ≠ q b ∧ p b ≠ q a) (hbc : q a ≠ r b ∧ q b ≠ r a) :
    edge p q a b - edge q r a b = -2 * step (p a) (r a) - -2 * step (p b) (r b) := by
  dsimp [edge]
  linarith [two_steps _ _ _ hab.1 hbc.2, two_steps _ _ _ hab.2 hbc.1,
    step_antisymm (p b) (q a), step_antisymm (q b) (r a)]

private theorem walk_diff (R : A → A → Prop)
    (hu : ∀ n, R (u n) (u (n + 1))) (hv : ∀ n, R (v n) (v (n + 1)))
    (huv : R (u 0) (v 0)) (p q r : A → Fin 3) (hp : crossProper R p q)
    (hq : crossProper R q r) (n : ℕ) :
    walk u v (edge p q) n - walk u v (edge q r) n =
      -2 * step (p (u n)) (r (u n)) - -2 * step (p (v n)) (r (v n)) := by
  induction n with
  | zero => exact edge_diff p q r _ _ (hp _ _ huv) (hq _ _ huv)
  | succ n ih =>
    simp only [walk]
    have left := edge_diff p q r _ _ (And.comm.mp (hp _ _ (hu n))) (And.comm.mp (hq _ _ (hu n)))
    have right := edge_diff p q r _ _ (hp _ _ (hv n)) (hq _ _ (hv n))
    linarith

private theorem signed_odd {R : A → A → Prop} (hu : ∀ n, R (u n) (u (n + 1)))
    (hv : ∀ n, R (v n) (v (n + 1))) (huv : R (u 0) (v 0)) (p : A → Fin 3)
    (h : ∀ a b, R a b → p a ≠ p b) (n : ℕ) :
    walk u v (fun a b ↦ step (p a) (p b)) n % 2 = 1 := by
  induction n with
  | zero => exact step_odd _ _ (h _ _ huv)
  | succ n ih =>
    simp only [walk]
    have := step_odd _ _ (h _ _ (hu n)).symm
    have := step_odd _ _ (h _ _ (hv n))
    omega

private theorem doubled (p : A → Fin 3) (n : ℕ) :
    walk u v (edge p p) n = 2 * walk u v (fun a b ↦ step (p a) (p b)) n := by
  induction n with
  | zero => simp only [walk, edge]; ring
  | succ n ih => simp only [walk, ih, edge]; ring

private theorem apex_sum (p : A → Fin 3) (ap : Fin 3) (n : ℕ) :
    walk u v (edge p (fun _ ↦ ap)) n = step (p (u n)) ap - step (p (v n)) ap := by
  induction n with
  | zero => simp only [walk, edge]; linarith [step_antisymm (p (v 0)) ap]
  | succ n ih =>
    simp only [walk, ih, edge]
    linarith [step_antisymm (p (u n)) ap, step_antisymm (p (v (n + 1))) ap]

/-- Two stacks joined at a common level cannot extend a proper three-coloring of the base
to neighbors of a single apex when each layer identifies the ends of the same odd walk. -/
theorem no_winding_coloring {A : Type} (R : A → A → Prop) (u v : ℕ → A)
    (hu : ∀ n, R (u n) (u (n + 1))) (hv : ∀ n, R (v n) (v (n + 1))) (huv : R (u 0) (v 0))
    (L T : ℕ → A → Fin 3) (ap : Fin 3) (base : ∀ a b, R a b → L 0 a ≠ L 0 b)
    (left : ∀ n a b, R a b → L n a ≠ L (n + 1) b ∧ L n b ≠ L (n + 1) a)
    (right : ∀ n a b, R a b → T n a ≠ T (n + 1) b ∧ T n b ≠ T (n + 1) a)
    (top : ∀ a, T 0 a ≠ ap) (K N : ℕ) (join : L K = T K)
    (endL : ∀ k, L k (u N) = L k (v N)) (endT : ∀ k, T k (u N) = T k (v N)) : False := by
  let W (p q : A → Fin 3) := walk u v (edge p q) N
  have comm (p q : A → Fin 3) : W p q = W q p := by
    have h : edge p q = edge q p := funext fun a ↦ funext fun b ↦ add_comm _ _
    exact congrArg (fun e ↦ walk u v e N) h
  have same {p q r : A → Fin 3} (hp : crossProper R p q) (hq : crossProper R q r)
      (h₁ : p (u N) = p (v N)) (h₂ : r (u N) = r (v N)) : W p q = W q r := by
    have h := walk_diff u v R hu hv huv p q r hp hq N
    rw [h₁, h₂, sub_self] at h
    exact sub_eq_zero.mp h
  have propagate (S : ℕ → A → Fin 3) (hS : ∀ n, crossProper R (S n) (S (n + 1)))
      (eS : ∀ i, S i (u N) = S i (v N)) (n : ℕ) : W (S 0) (S 1) = W (S n) (S (n + 1)) := by
    induction n with
    | zero => rfl
    | succ n ih => exact ih.trans (same (hS n) (hS (n + 1)) (eS n) (eS (n + 2)))
  have hbase : crossProper R (L 0) (L 0) := fun a b h ↦ ⟨base a b h, (base a b h).symm⟩
  let A' : A → Fin 3 := fun _ ↦ ap
  have htop : crossProper R A' (T 0) := fun a b _ ↦ ⟨(top b).symm, (top a).symm⟩
  have hj : crossProper R (L K) (T (K + 1)) := join ▸ right K
  have eq : W (L 0) (L 0) = W (T 0) A' := calc
    _ = W (L 0) (L 1) := same hbase (left 0) (endL 0) (endL 1)
    _ = W (L K) (L (K + 1)) := propagate L left endL K
    _ = W (L (K + 1)) (L K) := comm _ _
    _ = W (L K) (T (K + 1)) := same (cross_symm (left K)) hj (endL _) (endT _)
    _ = W (T K) (T (K + 1)) := by rw [join]
    _ = W (T 0) (T 1) := (propagate T right endT K).symm
    _ = W A' (T 0) := (same htop (right 0) rfl (endT 1)).symm
    _ = W (T 0) A' := comm _ _
  dsimp only [W, A'] at eq
  rw [doubled, apex_sum, endT 0, sub_self] at eq
  have hodd := signed_odd u v hu hv huv (L 0) base N
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp3680

end

end _Consolidated_008

-- Source: TbeOp4715/Compression.lean
section _Consolidated_009

/-!
# The compression lemma of Juhász and Shelah

This file proves the combinatorial core of Juhász and Shelah's theorem that every compact
Hausdorff space has a dense subspace whose density equals its `π`-weight.

For a regular cardinal `κ` and a `κ`-sequence `p` of open sets, and an open set `b`, the
*generator* `genSet p b` is the set of indices `α` such that some finite set `F` of earlier
indices makes `b \ closure (⋃ ξ ∈ F, p ξ)` nonempty and contained in `closure (p α)`. A set of
indices is *small* (`IsSmall κ p`) if it is covered by fewer than `κ` generators. The
*compression lemma* (`exists_weakRefines_of_compressionHyp`) says: if `ℵ₀ ≤ ν` and, for every
regular `κ` with `ν < κ ≤ μ`, the whole index set of every `κ`-sequence of nonempty open sets is
small, then every family of at most `μ` nonempty open sets is weakly refined (each member's
closure contains a member of the refiner) by a family of at most `ν` nonempty open sets. The
proof is by induction on the size of the family; the regular step builds continuous chains of
families and iterates a refinement step `ω` times.

As a consequence (`exists_not_isSmall_of_lt`), in a regular space whose `π`-bases all have more
than `ν` members, some regular `κ > ν` bounded by the size of a `π`-base carries a sequence of
nonempty open sets whose index set is not small.

The argument follows the proof of the lemma in Juhász–Shelah, *`π(X) = δ(X)` for compact `X`*,
Topology Appl. 32 (1989), with nonempty open sets and weak refinement in place of the algebra of
regular open sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4715

open Set Cardinal Order

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- The nonempty open subsets of `X`. -/
def openNonempty (X : Type u) [TopologicalSpace X] : Set (Set X) :=
  {U | IsOpen U ∧ U.Nonempty}

/-- `C` weakly refines `B`: the closure of every member of `B` contains a member of `C`. -/
def WeakRefines (C B : Set (Set X)) : Prop :=
  ∀ b ∈ B, ∃ c ∈ C, c ⊆ closure b

/-- A `π`-base: a family of nonempty open sets such that every nonempty open set contains one. -/
def IsPiBase (P : Set (Set X)) : Prop :=
  (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧ ∀ V, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V

/-- The generator of `b` for the sequence `p`: indices `α` for which a finite set `F` of earlier
indices makes `b \ closure (⋃ ξ ∈ F, p ξ)` nonempty and contained in `closure (p α)`. -/
def genSet {W : Type v} [LinearOrder W] (p : W → Set X) (b : Set X) : Set W :=
  {α | ∃ F : Finset W, (∀ ξ ∈ F, ξ < α) ∧ (b \ closure (⋃ ξ ∈ F, p ξ)).Nonempty ∧
    b \ closure (⋃ ξ ∈ F, p ξ) ⊆ closure (p α)}

/-- A set of indices is `κ`-small for `p` if fewer than `κ` generators of open sets cover it. -/
def IsSmall {W : Type v} [LinearOrder W] (κ : Cardinal.{u}) (p : W → Set X) (T : Set W) :
    Prop :=
  ∃ S : Set (Set X), (∀ s ∈ S, IsOpen s) ∧ #S < κ ∧ T ⊆ ⋃ s ∈ S, genSet p s

/-- The hypothesis of the compression lemma: for every regular `κ` with `ν < κ ≤ μ`, the index
set of every `κ`-sequence of nonempty open sets is small. -/
def CompressionHyp (X : Type u) [TopologicalSpace X] (ν μ : Cardinal.{u}) : Prop :=
  ∀ κ : Cardinal.{u}, κ.IsRegular → ν < κ → κ ≤ μ → ∀ p : κ.ord.ToType → Set X,
    (∀ α, p α ∈ openNonempty X) → IsSmall κ p univ

theorem WeakRefines.trans {A B C : Set (Set X)} (hAB : WeakRefines A B)
    (hBC : WeakRefines B C) : WeakRefines A C := by
  intro c hc
  obtain ⟨b, hb, hbc⟩ := hBC c hc
  obtain ⟨a, ha, hab⟩ := hAB b hb
  exact ⟨a, ha, hab.trans (by simpa using closure_mono hbc)⟩

theorem WeakRefines.refl (B : Set (Set X)) : WeakRefines B B :=
  fun b hb ↦ ⟨b, hb, subset_closure⟩

/-- A family of finite subsets of a small type is small. -/
theorem mk_finset_lt {α : Type v} {κ : Cardinal.{v}} (hκ : ℵ₀ < κ) (h : #α < κ) :
    #(Finset α) < κ := by
  rcases finite_or_infinite α with hα | hα
  · have := Fintype.ofFinite α
    exact (lt_aleph0_of_finite _).trans hκ
  · rwa [mk_finset_of_infinite]

theorem mk_Iic_lt {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (w : κ.ord.ToType) : #(Iic w) < κ := by
  have h : #(Iio w) < κ := by
    simpa using mk_Iio_lt w (by simp)
  rw [← insert_Iio]
  exact mk_insert_le.trans_lt (add_lt_of_lt hκ h (one_lt_aleph0.trans_le hκ))

/-! ### The singular step -/

theorem singular_step {ν κ : Cardinal.{u}} (hν : ℵ₀ ≤ ν) (hνκ : ν < κ) (hsing : ¬ κ.IsRegular)
    (IH : ∀ B ⊆ openNonempty X, #B < κ →
      ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B)
    (B : Set (Set X)) (hB : B ⊆ openNonempty X) (hBκ : #B = κ) :
    ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B := by
  have hκ : ℵ₀ ≤ κ := hν.trans hνκ.le
  have hcof : κ.ord.cof < κ :=
    (Ordinal.cof_ord_le κ).lt_of_ne fun h ↦ hsing ⟨hκ, h.ge⟩
  obtain ⟨e⟩ : Nonempty (κ.ord.ToType ≃ B) := Cardinal.eq.1 (by simp [hBκ])
  obtain ⟨s, hs, hscard⟩ := Order.exists_cof_eq κ.ord.ToType
  rw [Ordinal.cof_toType] at hscard
  let Bw : s → Set (Set X) := fun w ↦ (fun x ↦ (e x : Set X)) '' Iic (w : κ.ord.ToType)
  have hBw : ∀ w, Bw w ⊆ openNonempty X := by
    rintro w _ ⟨x, -, rfl⟩
    exact hB (e x).property
  have hBwκ : ∀ w, #(Bw w) < κ := fun w ↦ mk_image_le.trans_lt (mk_Iic_lt hκ w)
  choose Cw hCwR hCwν hCwB using fun w ↦ IH (Bw w) (hBw w) (hBwκ w)
  let D : Set (Set X) := ⋃ w, Cw w
  have hDR : D ⊆ openNonempty X := iUnion_subset hCwR
  have hDκ : #D < κ := by
    refine (mk_iUnion_le _).trans_lt ?_
    refine (mul_le_mul_right (ciSup_le' hCwν) _).trans_lt ?_
    exact mul_lt_of_lt hκ (hscard ▸ hcof) hνκ
  obtain ⟨C, hCR, hCν, hCD⟩ := IH D hDR hDκ
  refine ⟨C, hCR, hCν, hCD.trans ?_⟩
  intro b hb
  obtain ⟨x, hx⟩ := e.surjective ⟨b, hb⟩
  obtain ⟨w, hw, hxw⟩ := hs x
  obtain ⟨c, hc, hcb⟩ := hCwB ⟨w, hw⟩ b ⟨x, hxw, by simp [hx]⟩
  exact ⟨c, mem_iUnion.2 ⟨_, hc⟩, hcb⟩

/-! ### The regular step -/

/-- A *nice* chain of families of nonempty open sets, indexed by a well-order: increasing,
continuous at limits, and with the `α`-th family of size at most `ν + #(Iio α)`. -/
structure IsNice {W : Type u} [LinearOrder W] (ν : Cardinal.{u}) (F : W → Set (Set X)) :
    Prop where
  subset : ∀ α, F α ⊆ openNonempty X
  mono : Monotone F
  cont : ∀ α, IsSuccLimit α → F α ⊆ ⋃ β ∈ Iio α, F β
  card : ∀ α, #(F α) ≤ ν + #(Iio α)

theorem mul_le_add_aux {ν : Cardinal.{u}} (hν : ℵ₀ ≤ ν) (a : Cardinal.{u}) :
    (a + 1) * ν ≤ ν + a := by
  calc (a + 1) * ν ≤ max (a + 1) ν := mul_le_max_of_aleph0_le_right hν
    _ ≤ ν + (a + 1) := max_le le_add_self le_self_add
    _ = ν + a := by rw [← add_assoc, add_one_of_aleph0_le (hν.trans le_self_add)]

theorem mk_Iic_le_succ {W : Type u} [LinearOrder W] (α : W) : #(Iic α) ≤ #(Iio α) + 1 := by
  rw [← insert_Iio]
  exact mk_insert_le

theorem mk_Iio_succ_le {W : Type u} [LinearOrder W] [SuccOrder W] (α : W) :
    #(Iio (succ α)) ≤ #(Iio α) + 1 :=
  (mk_le_mk_of_subset fun _ h ↦ le_of_lt_succ h).trans (mk_Iic_le_succ α)

/-- The refinement step of the regular case: every nice chain `F` has a nice chain `F'` with
`F' α` weakly refining `F (succ α)` for every `α`. -/
theorem exists_nice_refine {W : Type u} [LinearOrder W] [SuccOrder W] [NoMaxOrder W]
    {ν κ : Cardinal.{u}} (hν : ℵ₀ ≤ ν) (hνκ : ν < κ) (hreg : κ.IsRegular)
    (hW : ∀ α : W, #(Iio α) < κ) [Nonempty X]
    (Himp : ∀ p : W → Set X, (∀ α, p α ∈ openNonempty X) → IsSmall κ p univ)
    (IH : ∀ B ⊆ openNonempty X, #B < κ →
      ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B)
    {F : W → Set (Set X)} (hF : IsNice ν F) :
    ∃ F' : W → Set (Set X), IsNice ν F' ∧ ∀ α, WeakRefines (F' α) (F (succ α)) := by
  classical
  have hκ : ℵ₀ < κ := hν.trans_lt hνκ
  -- columns: `ν.ord.ToType ⊕ W`; at stage `α` the active ones come from `ν.ord.ToType ⊕ Iio α`
  let A : W → Type u := fun α ↦ ν.ord.ToType ⊕ Iio α
  let emb : ∀ α, A α → ν.ord.ToType ⊕ W := fun _ ↦ Sum.map id Subtype.val
  have emb_inj : ∀ α, Function.Injective (emb α) :=
    fun _ ↦ Sum.map_injective.2 ⟨Function.injective_id, Subtype.val_injective⟩
  have hAcard : ∀ α, #(A α) = ν + #(Iio α) := by
    intro α
    simp [A, mk_sum]
  have hA : ∀ α, #(F (succ α)) ≤ #(A α) := by
    intro α
    rw [hAcard]
    refine (hF.card _).trans ?_
    calc ν + #(Iio (succ α)) ≤ ν + (#(Iio α) + 1) := add_le_add le_rfl (mk_Iio_succ_le α)
      _ = ν + #(Iio α) := by
        rw [← add_assoc, add_one_of_aleph0_le (hν.trans le_self_add)]
  let ι : ∀ α, F (succ α) ↪ A α := fun α ↦ Classical.choice ((le_def _ _).1 (hA α))
  let ι' : ∀ α, F (succ α) → ν.ord.ToType ⊕ W := fun α ↦ emb α ∘ ι α
  have ι'_inj : ∀ α, Function.Injective (ι' α) := fun α ↦ (emb_inj α).comp (ι α).injective
  let q : ν.ord.ToType ⊕ W → W → Set X := fun j α ↦
    if h : ∃ d, ι' α d = j then (h.choose : Set X) else univ
  have hq : ∀ j α, q j α ∈ openNonempty X := by
    intro j α
    simp only [q]
    split_ifs with h
    · exact hF.subset _ h.choose.property
    · exact ⟨isOpen_univ, univ_nonempty⟩
  have hq_hit : ∀ α, ∀ d ∈ F (succ α), ∃ a : A α, q (emb α a) α = d := by
    intro α d hd
    refine ⟨ι α ⟨d, hd⟩, ?_⟩
    have h : ∃ d', ι' α d' = emb α (ι α ⟨d, hd⟩) := ⟨⟨d, hd⟩, rfl⟩
    simp only [q, dite_eq_left h]
    rw [ι'_inj α h.choose_spec]
  choose S hSopen hScard hScover using fun j ↦ Himp (q j) (hq j)
  let act : ν.ord.ToType ⊕ W → W → Prop := fun j α ↦ ∃ a : A α, emb α a = j
  let E : W → Set (Set X) := fun α ↦ {c | c.Nonempty ∧ ∃ j, act j α ∧ ∃ s ∈ S j,
    ∃ G : Finset W, (∀ ξ ∈ G, ξ < α) ∧ c = s \ closure (⋃ ξ ∈ G, q j ξ)}
  have hER : ∀ α, E α ⊆ openNonempty X := by
    rintro α c ⟨hc, j, -, s, hs, G, -, rfl⟩
    exact ⟨(hSopen j s hs).sdiff isClosed_closure, hc⟩
  have hErefine : ∀ α, WeakRefines (E α) (F (succ α)) := by
    intro α d hd
    obtain ⟨a, rfl⟩ := hq_hit α d hd
    obtain ⟨s, hs, hαs⟩ := mem_iUnion₂.1 (hScover (emb α a) (mem_univ α))
    obtain ⟨G, hG, hne, hsub⟩ := hαs
    exact ⟨_, ⟨hne, emb α a, ⟨a, rfl⟩, s, hs, G, hG, rfl⟩, hsub⟩
  have hEcont : ∀ α, IsSuccLimit α → ∀ c ∈ E α, ∃ β < α, c ∈ E β := by
    rintro α hα c ⟨hc, j, ⟨a, rfl⟩, s, hs, G, hG, rfl⟩
    -- a stage below `α` where the column is active
    obtain ⟨β₁, hβ₁, a', ha'⟩ : ∃ β₁ < α, ∃ a' : A β₁, emb β₁ a' = emb α a := by
      rcases a with n | ⟨β, hβ⟩
      · obtain ⟨β₁, hβ₁⟩ := not_isMin_iff.1 hα.not_isMin
        exact ⟨β₁, hβ₁, Sum.inl n, rfl⟩
      · exact ⟨succ β, hα.succ_lt hβ, Sum.inr ⟨β, lt_succ_of_not_isMax (hβ.trans_le
          le_rfl).not_isMax⟩, rfl⟩
    -- a stage below `α` above every member of `G`
    obtain ⟨β₂, hβ₂, hGβ₂⟩ : ∃ β₂ < α, ∀ ξ ∈ G, ξ < β₂ := by
      rcases G.eq_empty_or_nonempty with rfl | hGne
      · obtain ⟨β₂, hβ₂⟩ := not_isMin_iff.1 hα.not_isMin
        exact ⟨β₂, hβ₂, by simp⟩
      · refine ⟨succ (G.max' hGne), hα.succ_lt (hG _ (G.max'_mem hGne)), fun ξ hξ ↦ ?_⟩
        exact (G.le_max' ξ hξ).trans_lt
          (lt_succ_of_not_isMax (hG _ (G.max'_mem hGne)).not_isMax)
    refine ⟨max β₁ β₂, max_lt hβ₁ hβ₂, hc, emb α a, ?_, s, hs, G,
      fun ξ hξ ↦ (hGβ₂ ξ hξ).trans_le (le_max_right _ _), rfl⟩
    rcases a' with n | ⟨β, hβ⟩
    · exact ⟨Sum.inl n, ha'⟩
    · exact ⟨Sum.inr ⟨β, hβ.trans_le (le_max_left _ _)⟩, ha'⟩
  have hEcard : ∀ α, #(E α) < κ := by
    intro α
    let f : (Σ a : A α, S (emb α a) × Finset (Iio α)) → Set X := fun x ↦
      (x.2.1 : Set X) \ closure (⋃ ξ ∈ x.2.2, q (emb α x.1) (ξ : W))
    have hsub : E α ⊆ range f := by
      rintro c ⟨-, j, ⟨a, rfl⟩, s, hs, G, hG, rfl⟩
      refine ⟨⟨a, ⟨s, hs⟩, G.subtype (· < α)⟩, ?_⟩
      simp only [f]
      congr 2
      ext x
      simp only [mem_iUnion, Finset.mem_subtype, exists_prop]
      constructor
      · rintro ⟨ξ, hξ, hx⟩
        exact ⟨ξ, hξ, hx⟩
      · rintro ⟨ξ, hξ, hx⟩
        exact ⟨⟨ξ, hG ξ hξ⟩, hξ, hx⟩
    refine (mk_le_mk_of_subset hsub).trans_lt (mk_range_le.trans_lt ?_)
    rw [mk_sigma]
    refine sum_lt_of_isRegular hreg ?_ fun a ↦ ?_
    · rw [hAcard]
      exact add_lt_of_lt hreg.aleph0_le hνκ (hW α)
    · rw [mk_prod, lift_id, lift_id]
      exact mul_lt_of_lt hreg.aleph0_le (hScard _) (mk_finset_lt hκ (hW α))
  choose C hCR hCν hCE using fun α ↦ IH (E α) (hER α) (hEcard α)
  let F' : W → Set (Set X) := fun α ↦
    if IsSuccLimit α then ⋃ β ∈ Iio α, C β else ⋃ β ∈ Iic α, C β
  have hF'le : ∀ α, F' α ⊆ ⋃ β ∈ Iic α, C β := by
    intro α
    simp only [F']
    split_ifs
    · exact biUnion_subset_biUnion_left Iio_subset_Iic_self
    · exact le_rfl
  have hCF' : ∀ α, C α ⊆ F' (succ α) := by
    intro α
    simp only [F', ite_eq_right (not_isSuccLimit_succ α)]
    exact subset_biUnion_of_mem (u := C) (show α ∈ Iic (succ α) from le_succ α)
  have hF'ge : ∀ α β, α < β → ⋃ γ ∈ Iic α, C γ ⊆ F' β := by
    intro α β hαβ
    simp only [F']
    split_ifs
    · exact biUnion_subset_biUnion_left fun γ hγ ↦ lt_of_le_of_lt hγ hαβ
    · exact biUnion_subset_biUnion_left fun γ hγ ↦ le_trans hγ hαβ.le
  refine ⟨F', ⟨fun α ↦ ?_, fun α β hαβ ↦ ?_, fun α hα ↦ ?_, fun α ↦ ?_⟩, fun α ↦ ?_⟩
  · exact (hF'le α).trans (iUnion₂_subset fun β _ ↦ hCR β)
  · rcases hαβ.eq_or_lt with rfl | hlt
    · exact le_rfl
    · exact (hF'le α).trans (hF'ge α β hlt)
  · simp only [F', ite_eq_left hα]
    refine iUnion₂_subset fun β hβ ↦ (hCF' β).trans ?_
    exact subset_biUnion_of_mem (u := F') (hα.succ_lt hβ)
  · have hC : ∀ s : Set W, #(⋃ β ∈ s, C β) ≤ #s * ν := fun s ↦
      (mk_biUnion_le _ _).trans (mul_le_mul' le_rfl (ciSup_le' fun β ↦ hCν β))
    simp only [F']
    split_ifs
    · exact (hC _).trans ((mul_le_mul' le_self_add le_rfl).trans (mul_le_add_aux hν _))
    · exact (hC _).trans ((mul_le_mul' (mk_Iic_le_succ α) le_rfl).trans (mul_le_add_aux hν _))
  · by_cases hα : IsSuccLimit α
    · intro d hd
      obtain ⟨c, hc, hcd⟩ := hErefine α d hd
      obtain ⟨β, hβ, hcβ⟩ := hEcont α hα c hc
      obtain ⟨c', hc', hc'c⟩ := hCE β c hcβ
      refine ⟨c', ?_, hc'c.trans (by simpa using closure_mono hcd)⟩
      simp only [F', ite_eq_left hα]
      exact mem_biUnion hβ hc'
    · refine WeakRefines.trans (fun e he ↦ ?_) (hErefine α)
      obtain ⟨c, hc, hce⟩ := hCE α e he
      refine ⟨c, ?_, hce⟩
      simp only [F', ite_eq_right hα]
      exact mem_biUnion le_rfl hc

/-- The regular step of the compression lemma: a family of `κ` nonempty open sets, `κ` regular,
is weakly refined by `ν` of them, given the hypothesis at `κ` and the result below `κ`. -/
theorem regular_step {ν κ : Cardinal.{u}} (hν : ℵ₀ ≤ ν) (hνκ : ν < κ) (hreg : κ.IsRegular)
    (Himp : ∀ p : κ.ord.ToType → Set X, (∀ α, p α ∈ openNonempty X) → IsSmall κ p univ)
    (IH : ∀ B ⊆ openNonempty X, #B < κ →
      ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B)
    (B : Set (Set X)) (hB : B ⊆ openNonempty X) (hBκ : #B = κ) :
    ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B := by
  classical
  have hκ0 : ℵ₀ ≤ κ := hreg.aleph0_le
  have : NoMaxOrder κ.ord.ToType := noMaxOrder hκ0
  obtain ⟨e⟩ : Nonempty (κ.ord.ToType ≃ B) := Cardinal.eq.1 (by simp [hBκ])
  have : Nonempty κ.ord.ToType := nonempty_ord_toType hreg.pos.ne'
  have : Nonempty X := ⟨(hB (e (Classical.arbitrary _)).property).2.some⟩
  have hW : ∀ α : κ.ord.ToType, #(Iio α) < κ := fun α ↦ by simpa using mk_Iio_lt α (by simp)
  let F0 : κ.ord.ToType → Set (Set X) := fun α ↦ (fun β ↦ (e β : Set X)) '' Iio α
  have hF0 : IsNice ν F0 := by
    refine ⟨?_, fun α α' h ↦ image_mono (Iio_subset_Iio h), ?_, fun α ↦ ?_⟩
    · rintro α _ ⟨β, -, rfl⟩
      exact hB (e β).property
    · rintro α hα _ ⟨β, hβ, rfl⟩
      exact mem_iUnion₂.2 ⟨succ β, hα.succ_lt hβ, ⟨β, lt_succ β, rfl⟩⟩
    · exact mk_image_le.trans le_add_self
  have step : ∀ F : {F : κ.ord.ToType → Set (Set X) // IsNice ν F},
      ∃ F' : {F : κ.ord.ToType → Set (Set X) // IsNice ν F},
        ∀ α, WeakRefines (F'.val α) (F.val (succ α)) := fun F ↦
    let ⟨F', h1, h2⟩ := exists_nice_refine hν hνκ hreg hW Himp IH F.property
    ⟨⟨F', h1⟩, h2⟩
  choose next hnext using step
  let seq : ℕ → {F : κ.ord.ToType → Set (Set X) // IsNice ν F} := fun n ↦ next^[n] ⟨F0, hF0⟩
  have hseq : ∀ n, next (seq n) = seq (n + 1) := fun n ↦
    (Function.iterate_succ_apply' next n _).symm
  let C : Set (Set X) := ⋃ n, ⋃ α ∈ {α : κ.ord.ToType | IsMin α}, (seq n).val α
  have key : ∀ α n, ∀ b ∈ (seq n).val α, ∃ c ∈ C, c ⊆ closure b := by
    intro α
    induction α using WellFoundedLT.induction with
    | _ α IHα =>
      intro n b hb
      by_cases hmin : IsMin α
      · exact ⟨b, mem_iUnion.2 ⟨n, mem_biUnion hmin hb⟩, subset_closure⟩
      by_cases hlim : IsSuccLimit α
      · obtain ⟨β, hβ, hbβ⟩ := mem_iUnion₂.1 ((seq n).property.cont α hlim hb)
        exact IHα β hβ n b hbβ
      · obtain ⟨β, hβα⟩ :=
          not_isSuccPrelimit_iff.1 ((not_isSuccLimit_iff.1 hlim).resolve_left hmin)
        obtain ⟨b', hb', hb'b⟩ := hnext (seq n) β b (hβα.succ_eq ▸ hb)
        obtain ⟨c, hc, hcb'⟩ := IHα β hβα.lt (n + 1) b' (hseq n ▸ hb')
        exact ⟨c, hc, hcb'.trans (by simpa using closure_mono hb'b)⟩
  refine ⟨C, ?_, ?_, ?_⟩
  · exact iUnion_subset fun n ↦ iUnion₂_subset fun α _ ↦ (seq n).property.subset α
  · have hn : ∀ n, #(⋃ α ∈ {α : κ.ord.ToType | IsMin α}, (seq n).val α) ≤ ν := by
      intro n
      refine (mk_biUnion_le _ _).trans ?_
      have h1 : #{α : κ.ord.ToType | IsMin α} ≤ 1 :=
        mk_le_one_iff_set_subsingleton.2 fun a ha b hb ↦
          (le_total a b).elim (fun h ↦ le_antisymm h (hb h)) fun h ↦ le_antisymm (ha h) h
      have h2 : (⨆ α : {α : κ.ord.ToType | IsMin α}, #((seq n).val α.val)) ≤ ν := by
        refine ciSup_le' fun α ↦ ((seq n).property.card α).trans ?_
        simp [α.property.Iio_eq]
      calc _ ≤ 1 * ν := mul_le_mul' h1 h2
        _ = ν := one_mul ν
    have := mk_iUnion_le_lift (fun n : ℕ ↦ ⋃ α ∈ {α : κ.ord.ToType | IsMin α}, (seq n).val α)
    simp only [lift_uzero, mk_nat, lift_aleph0] at this
    exact this.trans ((mul_le_mul' le_rfl (ciSup_le' hn)).trans
      (mul_le_max_of_aleph0_le_right hν |>.trans (max_le hν le_rfl)))
  · intro b hb
    obtain ⟨β, hβ⟩ := e.surjective ⟨b, hb⟩
    exact key (succ β) 0 b ⟨β, lt_succ β, by simp [hβ]⟩

/-! ### The compression lemma -/

/-- **Compression lemma** (Juhász–Shelah). If `ℵ₀ ≤ ν` and, for every regular `κ` with
`ν < κ ≤ μ`, the index set of every `κ`-sequence of nonempty open sets is small, then every
family of at most `μ` nonempty open sets is weakly refined by at most `ν` nonempty open sets. -/
theorem exists_weakRefines_of_compressionHyp {ν μ : Cardinal.{u}} (hν : ℵ₀ ≤ ν)
    (H : CompressionHyp X ν μ) (B : Set (Set X)) (hB : B ⊆ openNonempty X) (hBμ : #B ≤ μ) :
    ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B := by
  suffices h : ∀ κ : Cardinal.{u}, κ ≤ μ → ∀ B ⊆ openNonempty X, #B = κ →
      ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B from h _ hBμ B hB rfl
  intro κ
  induction κ using WellFoundedLT.induction with
  | _ κ IHκ =>
    intro hκμ B hB hBκ
    have IH : ∀ B ⊆ openNonempty X, #B < κ →
        ∃ C ⊆ openNonempty X, #C ≤ ν ∧ WeakRefines C B := fun B' hB' hB'κ ↦
      IHκ _ hB'κ (hB'κ.le.trans hκμ) B' hB' rfl
    rcases le_or_gt κ ν with hκν | hνκ
    · exact ⟨B, hB, hBκ ▸ hκν, WeakRefines.refl B⟩
    by_cases hreg : κ.IsRegular
    · exact regular_step hν hνκ hreg (H κ hreg hνκ hκμ) IH B hB hBκ
    · exact singular_step hν hνκ hreg IH B hB hBκ

/-- In a regular space, a weak refiner of a `π`-base by nonempty open sets is a `π`-base. -/
theorem IsPiBase.of_weakRefines [RegularSpace X] {P C : Set (Set X)} (hP : IsPiBase P)
    (hC : C ⊆ openNonempty X) (hCP : WeakRefines C P) : IsPiBase C := by
  refine ⟨hC, fun V hV ⟨x, hx⟩ ↦ ?_⟩
  obtain ⟨t, ht, htc, htV⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hx)
  obtain ⟨U, hU, hUt⟩ := hP.2 (interior t) isOpen_interior ⟨x, mem_interior_iff_mem_nhds.2 ht⟩
  obtain ⟨c, hc, hcU⟩ := hCP U hU
  refine ⟨c, hc, hcU.trans ((closure_mono hUt).trans ?_)⟩
  exact (closure_minimal interior_subset htc).trans htV

/-- In a regular space all of whose `π`-bases have more than `ν ≥ ℵ₀` members, some regular
`κ > ν`, at most the size of a given `π`-base `P`, carries a sequence of nonempty open sets whose
index set is not small. -/
theorem exists_not_isSmall_of_lt [RegularSpace X] {ν : Cardinal.{u}} (hν : ℵ₀ ≤ ν)
    {P : Set (Set X)} (hP : IsPiBase P) (hmin : ∀ Q : Set (Set X), IsPiBase Q → ν < #Q) :
    ∃ κ : Cardinal.{u}, κ.IsRegular ∧ ν < κ ∧ κ ≤ #P ∧ ∃ p : κ.ord.ToType → Set X,
      (∀ α, p α ∈ openNonempty X) ∧ ¬ IsSmall κ p univ := by
  by_contra h
  push Not at h
  have H : CompressionHyp X ν #P := fun κ hκ hνκ hκP p hp ↦ h κ hκ hνκ hκP p hp
  obtain ⟨C, hCR, hCν, hCP⟩ := exists_weakRefines_of_compressionHyp hν H P hP.1 le_rfl
  exact (hmin C (hP.of_weakRefines hCR hCP)).not_ge hCν

end TopologyByExample.OpenProblems.Solutions.TbeOp4715

end

end _Consolidated_009
