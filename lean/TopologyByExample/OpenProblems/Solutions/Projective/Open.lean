/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Algebra.Group.Pointwise
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Topology.Algebra.OpenSubgroup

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
  refine ⟨ball x d, ⟨isOpen_ball, ?_, ?_⟩, ?_⟩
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
