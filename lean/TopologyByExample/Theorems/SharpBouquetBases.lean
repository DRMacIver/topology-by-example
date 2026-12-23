/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SharpBouquet
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.TinyBundle003

/-!
# Sigma-locally finite bases of product-collar bouquets

A product-collar bouquet of copies of a metrizable model, attached along a set of ports all of
whose subsets are closed, has a σ-locally finite base exactly when its base space has one. The
base of the bouquet consists of collars over the members of a base of the base space, of tubes
around the shared ports, and of copies of small open sets of the model away from the ports.

## Main results

* `TopologyByExample.SharpBouquet.sigmaLocallyFiniteBase_iff`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace SharpBouquet

open PortBouquet (Other)

private theorem locallyFinite_sets {X : Type*} [TopologicalSpace X] {𝒮 : Set (Set X)} :
    LocallyFinite (fun s : 𝒮 ↦ (s : Set X)) ↔
      ∀ x, ∃ N ∈ 𝓝 x, {s ∈ 𝒮 | (s ∩ N).Nonempty}.Finite := by
  refine forall_congr' fun x ↦ exists_congr fun N ↦ and_congr_right fun _ ↦ ?_
  have : Subtype.val '' {s : 𝒮 | ((s : Set X) ∩ N).Nonempty} =
      {s ∈ 𝒮 | (s ∩ N).Nonempty} := by
    ext s
    simp [and_comm]
  rw [← this, finite_image_iff Subtype.val_injective.injOn]

private theorem of_countable {X ι : Type*} [TopologicalSpace X] [Countable ι] [Nonempty ι]
    (𝓕 : ι → Set (Set X)) (hb : IsTopologicalBasis (⋃ i, 𝓕 i))
    (hf : ∀ i x, ∃ N ∈ 𝓝 x, {s ∈ 𝓕 i | (s ∩ N).Nonempty}.Finite) :
    SigmaLocallyFiniteBase X := by
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  exact ⟨⟨fun n ↦ 𝓕 (e n), by rwa [he.iUnion_comp 𝓕], fun n ↦ locallyFinite_sets.mpr (hf (e n))⟩⟩

variable {Y : Type} {P : Set Y} (B : Type*) (p₀ : P) (p₁ : Other p₀)
variable [TopologicalSpace Y] [TopologicalSpace B]

/-- The bouquet has a σ-locally finite base if its base space has one. -/
theorem sigmaLocallyFiniteBase [MetrizableSpace Y] [SigmaLocallyFiniteBase B]
    (hP : ∀ s ⊆ P, IsClosed s) : SigmaLocallyFiniteBase (Space B p₀ p₁ false) := by
  let := metrizableSpaceMetric Y
  obtain ⟨E, hEo, hpE, hEP, hEd⟩ := shrink_port_expansion (P := P) hP
  have hEP' (p : P) : E p ∩ P ⊆ {p.val} :=
    (inter_subset_inter_left _ subset_closure).trans (hEP p)
  obtain ⟨𝓑, h𝓑, h𝓑f⟩ := SigmaLocallyFiniteBase.exists_basis (X := B)
  have : SigmaLocallyFiniteBase Y := sigmaLocallyFiniteBase_of_metrizableSpace
  obtain ⟨𝓖, h𝓖, h𝓖f⟩ := SigmaLocallyFiniteBase.exists_basis (X := Y)
  let R (n : ℕ) (p : P) : Set Y := E p ∩ Metric.ball p.val (1 / ((n : ℝ) + 1))
  have hRo (n p) : IsOpen (R n p) := (hEo p).inter Metric.isOpen_ball
  have hpR (n : ℕ) (p : P) : p.val ∈ R n p := ⟨hpE p, Metric.mem_ball_self (by positivity)⟩
  have hRP (n p) : R n p ∩ P ⊆ {p.val} :=
    (inter_subset_inter_left _ inter_subset_left).trans (hEP' p)
  have hR (p : P) (U : Set Y) (hU : IsOpen U) (hp : p.val ∈ U) : ∃ n, R n p ⊆ U := by
    obtain ⟨r, hr, hrU⟩ := Metric.isOpen_iff.mp hU _ hp
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    exact ⟨n, inter_subset_right.trans ((Metric.ball_subset_ball hn.le).trans hrU)⟩
  have hPne : P.Nonempty := ⟨_, p₀.property⟩
  have hPc : IsClosed P := hP P Subset.rfl
  let K (k : ℕ) : Set Y := {y | 1 / ((k : ℝ) + 1) < Metric.infDist y P}
  have hKo (k) : IsOpen (K k) := isOpen_lt continuous_const (Metric.continuous_infDist_pt P)
  have hKP (k y) (hy : y ∈ K k) : y ∉ P := fun h ↦ by
    have h₁ : 1 / ((k : ℝ) + 1) < Metric.infDist y P := hy
    rw [Metric.infDist_zero_of_mem h] at h₁
    exact h₁.not_ge (by positivity)
  let 𝓕 : ℕ × ℕ ⊕ ℕ ⊕ ℕ × ℕ → Set (Set (Space B p₀ p₁ false))
    | .inl (n, m) => (fun V ↦ collar B p₀ p₁ false (R n p₀) V) '' 𝓑 m
    | .inr (.inl n) => range fun q : Other p₀ ↦ tube B p₀ p₁ false q (R n q.point)
    | .inr (.inr (k, m)) =>
      {s | ∃ b, ∃ G ∈ 𝓖 m, G ⊆ K k ∧ s = copy B p₀ p₁ false b '' G}
  refine of_countable 𝓕 (isTopologicalBasis_of_isOpen_of_nhds ?_ ?_) ?_
  · intro s hs
    obtain ⟨(⟨n, m⟩ | n | ⟨k, m⟩), hs⟩ := mem_iUnion.mp hs
    · obtain ⟨V, hV, rfl⟩ := hs
      exact isOpen_collar B p₀ p₁ false (hRo n p₀) (h𝓑.isOpen (mem_iUnion.mpr ⟨m, hV⟩))
        (hRP n p₀)
    · obtain ⟨q, rfl⟩ := hs
      exact isOpen_tube B p₀ p₁ false q (hRo n _) (hpR n _) (hRP n _)
    · obtain ⟨b, G, hG, hGK, rfl⟩ := hs
      exact open_copy B p₀ p₁ false b (h𝓖.isOpen (mem_iUnion.mpr ⟨m, hG⟩))
        fun y hy ↦ hKP k y (hGK hy)
  · intro x W hx hW
    rcases cases_point B p₀ p₁ false x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
    · obtain ⟨U₀, V₀, hU₀, hV₀, hp, hb, hsub⟩ := hW.2.1 b hx
      obtain ⟨n, hn⟩ := hR p₀ U₀ hU₀ hp
      obtain ⟨V, hV, hbV, hVV⟩ := h𝓑.exists_subset_of_mem_open hb hV₀
      obtain ⟨m, hm⟩ := mem_iUnion.mp hV
      refine ⟨_, mem_iUnion.mpr ⟨.inl (n, m), V, hm, rfl⟩,
        ⟨b, hbV, p₀.val, hpR n p₀, (copy_base B p₀ p₁ false b).symm⟩, ?_⟩
      rintro _ ⟨d, hd, y, hy, rfl⟩
      exact hsub d (hVV hd) y (hn hy)
    · rcases hW.2.2 q hx with ⟨h, -⟩ | ⟨U₀, hU₀, hq, hsub⟩
      · exact absurd h Bool.false_ne_true
      obtain ⟨n, hn⟩ := hR q.point U₀ hU₀ hq
      refine ⟨_, mem_iUnion.mpr ⟨.inr (.inl n), q, rfl⟩, mem_insert _ _, ?_⟩
      rintro _ (rfl | ⟨d, y, hy, rfl⟩)
      · exact hx
      · exact hsub d y (hn hy)
    · obtain ⟨k, hk⟩ := exists_nat_one_div_lt ((hPc.notMem_iff_infDist_pos hPne).mp hyP)
      obtain ⟨G, hG, hyG, hGW⟩ := h𝓖.exists_subset_of_mem_open
        (show y ∈ copy B p₀ p₁ false b ⁻¹' W ∩ K k from ⟨hx, hk⟩)
        ((hW.preimage (continuous_copy B p₀ p₁ false b)).inter (hKo k))
      obtain ⟨m, hm⟩ := mem_iUnion.mp hG
      exact ⟨_, mem_iUnion.mpr ⟨.inr (.inr (k, m)), b, G, hm,
        hGW.trans inter_subset_right, rfl⟩, ⟨y, hyG, rfl⟩,
        image_subset_iff.mpr (hGW.trans inter_subset_left)⟩
  rintro (⟨n, m⟩ | n | ⟨k, m⟩) x
  · rcases cases_point B p₀ p₁ false x with ⟨d, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
    · obtain ⟨N, hN, hNf⟩ := locallyFinite_sets.mp (h𝓑f m) d
      refine ⟨collar B p₀ p₁ false (E p₀) (interior N),
        (isOpen_collar B p₀ p₁ false (hEo p₀) isOpen_interior (hEP' p₀)).mem_nhds
          ⟨d, mem_interior_iff_mem_nhds.mpr hN, p₀.val, hpE p₀,
            (copy_base B p₀ p₁ false d).symm⟩,
        (hNf.image fun V ↦ collar B p₀ p₁ false (R n p₀) V).subset ?_⟩
      rintro _ ⟨⟨V, hV, rfl⟩, _, ⟨e, he, y, hy, rfl⟩, hz⟩
      exact ⟨V, ⟨hV, e, he, interior_subset
        ((mem_collar_iff B p₀ p₁ false (hEP' p₀)).mp hz).1⟩, rfl⟩
    · refine ⟨tube B p₀ p₁ false q (E q.point),
        (isOpen_tube B p₀ p₁ false q (hEo _) (hpE _) (hEP' _)).mem_nhds (mem_insert _ _),
        finite_empty.subset ?_⟩
      rintro _ ⟨⟨V, hV, rfl⟩, _, ⟨e, he, y, hy, rfl⟩, hz⟩
      have hyq := tube_subset_preimage_project B p₀ p₁ false q (hpE _) hz
      rw [mem_preimage, project_copy] at hyq
      exact (disjoint_left.mp (hEd.pairwiseDisjoint q.ne) (subset_closure hyq)
        (subset_closure hy.1)).elim
    · obtain ⟨N, hN, hNf⟩ := locallyFinite_sets.mp (h𝓑f m) b
      refine ⟨copy B p₀ p₁ false b '' Pᶜ, (open_copy B p₀ p₁ false b hPc.isOpen_compl
        fun _ h ↦ h).mem_nhds ⟨y, hyP, rfl⟩,
        (hNf.image fun V ↦ collar B p₀ p₁ false (R n p₀) V).subset ?_⟩
      rintro _ ⟨⟨V, hV, rfl⟩, _, ⟨e, he, w, hw, rfl⟩, u, hu, hz⟩
      obtain ⟨rfl, -⟩ := sameCopy B p₀ p₁ false hz hu
      exact ⟨V, ⟨hV, _, he, mem_of_mem_nhds hN⟩, rfl⟩
  · obtain ⟨U, hU, hxU, hUd⟩ := hEd (project B p₀ p₁ false x)
    refine ⟨project B p₀ p₁ false ⁻¹' U,
      (hU.preimage (continuous_project B p₀ p₁ false)).mem_nhds hxU, Subsingleton.finite ?_⟩
    have key (q : Other p₀) {z} (hz : z ∈ tube B p₀ p₁ false q (R n q.point))
        (hzU : z ∈ project B p₀ p₁ false ⁻¹' U) :
        (U ∩ closure (E q.point)).Nonempty :=
      ⟨_, hzU, subset_closure (tube_subset_preimage_project B p₀ p₁ false q (hpR n _) hz).1⟩
    rintro _ ⟨⟨q, rfl⟩, z, hz, hzU⟩ _ ⟨⟨r, rfl⟩, w, hw, hwU⟩
    have hqr : q.point = r.point := hUd _ _ (key q hz hzU) (key r hw hwU)
    obtain ⟨q, _⟩ := q
    obtain ⟨r, _⟩ := r
    obtain rfl : q = r := hqr
    rfl
  · by_cases hxP : project B p₀ p₁ false x ∈ P
    · refine ⟨project B p₀ p₁ false ⁻¹' {y | Metric.infDist y P < 1 / ((k : ℝ) + 1)},
        ((isOpen_lt (Metric.continuous_infDist_pt P) continuous_const).preimage
          (continuous_project B p₀ p₁ false)).mem_nhds ?_, finite_empty.subset ?_⟩
      · change Metric.infDist _ P < _
        rw [Metric.infDist_zero_of_mem hxP]
        positivity
      · rintro _ ⟨⟨b, G, hG, hGK, rfl⟩, _, ⟨y, hy, rfl⟩, hz⟩
        rw [mem_preimage, project_copy] at hz
        exact (lt_asymm (show _ < Metric.infDist y P from hGK hy) hz).elim
    · rcases cases_point B p₀ p₁ false x with ⟨d, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
      · exact (hxP (by rw [project_base]; exact p₀.property)).elim
      · exact (hxP (by rw [project_shared]; exact q.point.property)).elim
      obtain ⟨N, hN, hNf⟩ := locallyFinite_sets.mp (h𝓖f m) y
      refine ⟨copy B p₀ p₁ false b '' (interior N ∩ Pᶜ),
        (open_copy B p₀ p₁ false b (isOpen_interior.inter hPc.isOpen_compl)
          fun _ h ↦ h.2).mem_nhds ⟨y, ⟨mem_interior_iff_mem_nhds.mpr hN, hyP⟩, rfl⟩,
        (hNf.image fun G ↦ copy B p₀ p₁ false b '' G).subset ?_⟩
      rintro _ ⟨⟨e, G, hG, hGK, rfl⟩, _, ⟨w, hw, rfl⟩, u, hu, hz⟩
      obtain ⟨rfl, rfl⟩ := sameCopy B p₀ p₁ false hz hu.2
      exact ⟨G, ⟨hG, _, hw, interior_subset hu.1⟩, rfl⟩

/-- The bouquet has a σ-locally finite base exactly when its base space has one. -/
theorem sigmaLocallyFiniteBase_iff [MetrizableSpace Y] (hP : ∀ s ⊆ P, IsClosed s) :
    SigmaLocallyFiniteBase (Space B p₀ p₁ false) ↔ SigmaLocallyFiniteBase B :=
  ⟨fun _ ↦ sigmaLocallyFiniteBase_of_isInducing
    (isClosedEmbedding_base B p₀ p₁ false hP).isInducing, fun _ ↦
    sigmaLocallyFiniteBase B p₀ p₁ hP⟩

end SharpBouquet

end TopologyByExample
