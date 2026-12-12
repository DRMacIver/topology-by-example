/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.Instances.Real.Lemmas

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
    ext f; simp [cbox]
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
