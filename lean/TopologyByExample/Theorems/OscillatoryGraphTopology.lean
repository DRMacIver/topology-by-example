/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.GDelta.MetrizableSpace
public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedCrossing

/-!
# Connected graphs with countably many discontinuities

A function on the real line that is continuous outside a countable set has a
Gδ graph. If every graph point is approached by graph points from both
horizontal directions, its graph over every open interval is connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OscillatoryGraph

/-- A function continuous off an enumerated countable set has a Gδ graph. -/
theorem isGδ_graph_of_countable_discontinuities (f : ℝ → ℝ) (q : ℕ → ℝ)
    (hf : ∀ x, (∀ n, x ≠ q n) → ContinuousAt f x) : IsGδ (univ.graphOn f) := by
  let G := univ.graphOn f
  have he : G = closure G ∩ ⋂ n, ({p : ℝ × ℝ | p.1 ≠ q n} ∪
      {p : ℝ × ℝ | p.2 = f (q n)}) := by
    ext p
    constructor
    · intro hp
      refine ⟨subset_closure hp, mem_iInter.mpr fun n ↦ ?_⟩
      by_cases hn : p.1 = q n
      · exact Or.inr (by simpa [hn] using (mem_graphOn.mp hp).2.symm)
      · exact Or.inl hn
    · rintro ⟨hp, hq⟩
      have hval : f p.1 = p.2 := by
        by_cases hx : ∃ n, p.1 = q n
        · obtain ⟨n, hn⟩ := hx
          rcases mem_iInter.mp hq n with hne | heq
          · exact (hne hn).elim
          · simpa [hn] using heq.symm
        · have hc : ContinuousAt (fun z : ℝ × ℝ ↦ f z.1 - z.2) p :=
            ((hf p.1 (not_exists.mp hx)).comp continuous_fst.continuousAt).sub
              continuous_snd.continuousAt
          apply sub_eq_zero.mp
          exact hc.continuousWithinAt.eq_const_of_mem_closure hp (fun z hz ↦ by
            have hz' : f z.1 = z.2 := (mem_graphOn.mp hz).2
            exact sub_eq_zero.mpr hz')
      exact mem_graphOn.mpr ⟨mem_univ _, hval⟩
  change IsGδ G
  rw [he]
  refine isClosed_closure.isGδ.inter (IsGδ.iInter fun n ↦ ?_)
  have ho : IsOpen {p : ℝ × ℝ | p.1 ≠ q n} :=
    (isClosed_eq continuous_fst continuous_const).isOpen_compl
  exact ho.isGδ.union (isClosed_eq continuous_snd continuous_const).isGδ

private theorem not_isolated_mixed_point {f : ℝ → ℝ} {s : Set ℝ}
    {A B : Set (ℝ × ℝ)} (hB : IsClosed B)
    (hcover : s.graphOn f ⊆ A ∪ B)
    {t : ℝ} (htB : (t, f t) ∉ B)
    (htQ : t ∈ closure {x : ℝ | x ∈ s ∧ (x, f x) ∈ B})
    (hl : ∃ u : ℕ → ℝ, (∀ n, u n < t) ∧ Tendsto u atTop (𝓝 t) ∧
      Tendsto (fun n ↦ f (u n)) atTop (𝓝 (f t)))
    (hr : ∃ u : ℕ → ℝ, (∀ n, t < u n) ∧ Tendsto u atTop (𝓝 t) ∧
      Tendsto (fun n ↦ f (u n)) atTop (𝓝 (f t)))
    {O : Set ℝ} (hO : IsOpen O) (htO : t ∈ O) (hOs : O ⊆ s)
    (hinterface : ∀ x ∈ O,
      x ∈ closure {y : ℝ | y ∈ s ∧ (y, f y) ∈ A} ∩
        closure {y : ℝ | y ∈ s ∧ (y, f y) ∈ B} → x = t) : False := by
  let P := {x : ℝ | x ∈ s ∧ (x, f x) ∈ A}
  let Q := {x : ℝ | x ∈ s ∧ (x, f x) ∈ B}
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp (hO.mem_nhds htO)
  obtain ⟨u, huLt, hu, hfu⟩ := hl
  obtain ⟨v, hvGt, hv, hfv⟩ := hr
  have hleft : ∀ᶠ n in atTop, u n ∈ Metric.ball t ε ∧ (u n, f (u n)) ∉ B :=
    (hu.eventually (Metric.ball_mem_nhds _ hε)).and
      ((hu.prodMk_nhds hfu).eventually (hB.isOpen_compl.mem_nhds htB))
  have hright : ∀ᶠ n in atTop, v n ∈ Metric.ball t ε ∧ (v n, f (v n)) ∉ B :=
    (hv.eventually (Metric.ball_mem_nhds _ hε)).and
      ((hv.prodMk_nhds hfv).eventually (hB.isOpen_compl.mem_nhds htB))
  obtain ⟨i, hiBall, hiB⟩ := hleft.exists
  obtain ⟨j, hjBall, hjB⟩ := hright.exists
  have hiP : u i ∈ P := ⟨hOs (hball hiBall),
    (hcover (mem_graphOn.mpr ⟨hOs (hball hiBall), rfl⟩)).resolve_right hiB⟩
  have hjP : v j ∈ P := ⟨hOs (hball hjBall),
    (hcover (mem_graphOn.mpr ⟨hOs (hball hjBall), rfl⟩)).resolve_right hjB⟩
  have hIo : Icc (u i) (v j) ⊆ O := by
    intro x hx
    apply hball
    rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hiBall hjBall ⊢
    constructor <;> linarith [hx.1, hx.2]
  have hcov : Icc (u i) (v j) ⊆ closure P ∪ closure Q := by
    intro x hx
    have hxs := hOs (hIo hx)
    rcases hcover ⟨x, hxs, rfl⟩ with hxA | hxB
    · exact Or.inl (subset_closure ⟨hxs, hxA⟩)
    · exact Or.inr (subset_closure ⟨hxs, hxB⟩)
  have hfill : Icc (u i) (v j) ⊆ closure P :=
    Conj5ThinSeed.interval_subset_of_closed_cover isClosed_closure isClosed_closure
      (huLt i) (hvGt j) hcov (fun x hx ↦ hinterface x (hIo hx))
      (subset_closure hiP) (subset_closure hjP)
  obtain ⟨x, hxI, hxQ⟩ := mem_closure_iff.mp htQ (Ioo (u i) (v j))
    isOpen_Ioo ⟨huLt i, hvGt j⟩
  have hxt : x = t := hinterface x (hIo ⟨hxI.1.le, hxI.2.le⟩)
    ⟨hfill ⟨hxI.1.le, hxI.2.le⟩, subset_closure hxQ⟩
  exact htB (hxt ▸ hxQ.2)

/-- Bilateral graph approach and countably many discontinuities imply connectedness
of the graph over every open connected part of the real line. -/
theorem isPreconnected_graphOn_of_countable_discontinuities
    (f : ℝ → ℝ) (q : ℕ → ℝ)
    (hf : ∀ x, (∀ n, x ≠ q n) → ContinuousAt f x)
    (hl : ∀ x, ∃ u : ℕ → ℝ, (∀ n, u n < x) ∧ Tendsto u atTop (𝓝 x) ∧
      Tendsto (fun n ↦ f (u n)) atTop (𝓝 (f x)))
    (hr : ∀ x, ∃ u : ℕ → ℝ, (∀ n, x < u n) ∧ Tendsto u atTop (𝓝 x) ∧
      Tendsto (fun n ↦ f (u n)) atTop (𝓝 (f x)))
    {s : Set ℝ} (hso : IsOpen s) (hsc : IsPreconnected s) : IsPreconnected (s.graphOn f) := by
  apply isPreconnected_iff_subset_of_disjoint_closed.mpr
  intro A B hA hB hcover hdisj
  let P := {x : ℝ | x ∈ s ∧ (x, f x) ∈ A}
  let Q := {x : ℝ | x ∈ s ∧ (x, f x) ∈ B}
  let M := s ∩ (closure P ∩ closure Q)
  have hcov : s ⊆ closure P ∪ closure Q := by
    intro x hx
    rcases hcover ⟨x, hx, rfl⟩ with h | h
    · exact Or.inl (subset_closure ⟨hx, h⟩)
    · exact Or.inr (subset_closure ⟨hx, h⟩)
  have hMcount : M ⊆ range q := by
    intro x hx
    by_contra hn
    have hfc := hf x (fun n he ↦ hn ⟨n, he.symm⟩)
    have hc : ContinuousAt (fun y ↦ (y, f y)) x := continuousAt_id.prodMk hfc
    have hxA : (x, f x) ∈ A := by
      exact hA.closure_subset (hc.continuousWithinAt.mem_closure hx.2.1
        (fun y hy ↦ hy.2))
    have hxB : (x, f x) ∈ B := by
      exact hB.closure_subset (hc.continuousWithinAt.mem_closure hx.2.2
        (fun y hy ↦ hy.2))
    have : (x, f x) ∈ s.graphOn f ∩ (A ∩ B) :=
      ⟨mem_graphOn.mpr ⟨hx.1, rfl⟩, hxA, hxB⟩
    simp only [hdisj, mem_empty_iff_false] at this
  have hMempty : M = ∅ := by
    by_contra hne
    have hMg : IsGδ M := hso.isGδ.inter
      (show IsClosed (closure P ∩ closure Q) from isClosed_closure.inter isClosed_closure).isGδ
    let : PolishSpace M := hMg.polishSpace
    obtain ⟨n, O, hO, ⟨t, htM, htO⟩, hlocal⟩ :=
      Conj5ThinSeed.exists_open_localization (ne_empty_iff_nonempty.mp hne)
        (fun n ↦ {q n}) (fun _ ↦ isClosed_singleton) (by simpa using hMcount)
    have htn : t = q n := hlocal ⟨htM, htO⟩
    have hint : ∀ x ∈ O ∩ s, x ∈ closure P ∩ closure Q → x = t := by
      intro x hx hxM
      exact (hlocal ⟨⟨hx.2, hxM⟩, hx.1⟩).trans htn.symm
    have hnt : ¬((t, f t) ∈ A ∧ (t, f t) ∈ B) := by
      intro h
      have : (t, f t) ∈ s.graphOn f ∩ (A ∩ B) :=
        ⟨mem_graphOn.mpr ⟨htM.1, rfl⟩, h⟩
      simp only [hdisj, mem_empty_iff_false] at this
    rcases hcover ⟨t, htM.1, rfl⟩ with htA | htB
    · exact not_isolated_mixed_point hB hcover (fun h ↦ hnt ⟨htA, h⟩)
        htM.2.2 (hl t) (hr t) (hO.inter hso) ⟨htO, htM.1⟩ inter_subset_right hint
    · apply not_isolated_mixed_point hA (A := B) (B := A)
        (fun p hp ↦ (hcover hp).symm) (fun h ↦ hnt ⟨h, htB⟩)
        htM.2.1 (hl t) (hr t) (hO.inter hso) ⟨htO, htM.1⟩ inter_subset_right
        (fun x hx h ↦ hint x hx ⟨h.2, h.1⟩)
  rcases (isPreconnected_iff_subset_of_disjoint_closed.mp hsc) (closure P) (closure Q)
    isClosed_closure isClosed_closure hcov hMempty with hsP | hsQ
  · left
    rintro p ⟨x, hx, rfl⟩
    rcases hcover ⟨x, hx, rfl⟩ with hpA | hpB
    · exact hpA
    · exfalso
      have : x ∈ M := ⟨hx, hsP hx, subset_closure ⟨hx, hpB⟩⟩
      simp only [hMempty, mem_empty_iff_false] at this
  · right
    rintro p ⟨x, hx, rfl⟩
    rcases hcover ⟨x, hx, rfl⟩ with hpA | hpB
    · exfalso
      have : x ∈ M := ⟨hx, subset_closure ⟨hx, hpA⟩, hsQ hx⟩
      simp only [hMempty, mem_empty_iff_false] at this
    · exact hpB

/-- A real function is continuous on the horizontal projection of every compact
subset of its graph. -/
theorem continuousOn_projection_of_isCompact_graph {f : ℝ → ℝ} {K : Set (ℝ × ℝ)}
    (hK : IsCompact K) (hKG : K ⊆ univ.graphOn f) : ContinuousOn f (Prod.fst '' K) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let g : K → Prod.fst '' K := fun x ↦ ⟨x.val.1, ⟨x.val, x.property, rfl⟩⟩
  have hgc : Continuous g := (continuous_fst.comp continuous_subtypeVal).subtype_mk _
  have hgs : Function.Surjective g := by
    rintro ⟨y, x, hx, rfl⟩
    exact ⟨⟨x, hx⟩, rfl⟩
  have hgq := IsQuotientMap.of_surjective_continuous hgs hgc
  rw [continuousOn_iff_continuous_domRestrict]
  apply hgq.continuous_iff.mpr
  change Continuous (fun z : K ↦ f z.val.1)
  convert continuous_snd.comp (continuous_subtypeVal (p := fun x ↦ x ∈ K)) using 1
  funext z
  exact (mem_graphOn.mp (hKG z.property)).2

end TopologyByExample.OscillatoryGraph
