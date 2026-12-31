/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Point

/-!
# Concentrating a vD family at the identity

First restrict the rows to a translate of a closed ranked set capturing
the null sequences. Choose a vD point of least rank and restrict the rows
again to make it the unique vD point. Translating and trimming leaves
the identity as the only possible limit of an injective sequence in the
union.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

open AnalyticGroups

variable {X : Type} [TopologicalSpace X] {x : X} {D : ℕ → Set X}

/-- Restriction to the sets capturing convergent sequences preserves
some vD point, possibly at a different location. -/
theorem VD.localize [Countable X] (h : VD x D) (hd : ∀ i, NoSeq (D i))
    (hr : QagtPartQ3.IsRemotelySequentialSpace X) (A : X → Set X)
    (ha : ∀ (s : ℕ → X) (z : X), Tendsto s atTop (𝓝 z) → ∀ᶠ n in atTop, s n ∈ A z) :
    ∃ z, VD z (fun i ↦ D i ∩ A z) := by
  by_contra hn
  have aux (z : X) : ∃ U ∈ 𝓝 z, ∀ i, (D i ∩ A z ∩ U).Finite := by
    by_contra! h'
    exact hn ⟨z, fun U hu ↦ h' U hu⟩
  choose U hu hf using aux
  obtain ⟨E, he, -, hx, ht⟩ := h.trim hd (fun z ↦ A z ∩ U z) (by
    intro z i
    rw [← inter_assoc]
    exact hf z i)
  have hnc : ¬ IsClosed (⋃ i, E i) := fun hc ↦ hx (hc.closure_eq.subset he.mem_closure)
  obtain ⟨s, z, hi, hs, hl⟩ := hr _ hnc
  obtain ⟨_, h1, h2⟩ := ((ht s z hi hs hl).and
    ((ha s z hl).and (hl.eventually (eventually_mem_set.mpr (hu z))))).exists
  exact h1 h2

/-- The vD points in a closed ranked set have a relatively isolated member. -/
theorem VD.isolate [RegularSpace X] (h : VD x D) {P : Set X} (hc : IsClosed P)
    {r : X → Ordinal.{0}} (hr : Ranked P r) (hs : ∀ i, D i ⊆ P) :
    ∃ p W, W ∈ 𝓝 p ∧ VD p (fun i ↦ D i ∩ W) ∧
      ∀ z, VD z (fun i ↦ D i ∩ W) → z = p := by
  have hmem (z : X) (hz : VD z D) : z ∈ P :=
    closure_minimal (iUnion_subset hs) hc hz.mem_closure
  let S := r '' {z | VD z D}
  have hne : S.Nonempty := ⟨r x, x, h, rfl⟩
  obtain ⟨p, hp, he⟩ := wellFounded_lt.min_mem S hne
  change VD p D at hp
  obtain ⟨W, hw, hwc, hsub⟩ := exists_mem_nhds_isClosed_subset
    (show {y | y ∈ P → y ≠ p → r y < r p} ∈ 𝓝 p from hr p (hmem p hp))
  refine ⟨p, W, hw, hp.restrict hw, fun z hz ↦ ?_⟩
  have hz' := hz.mono (E := D) (fun _ ↦ inter_subset_left)
  have hzw : z ∈ W := closure_minimal (iUnion_subset fun _ ↦ inter_subset_right)
    hwc hz.mem_closure
  by_contra hzp
  have hlt := hsub hzw (hmem z hz') hzp
  rw [he] at hlt
  exact wellFounded_lt.not_lt_min S (mem_image_of_mem r hz') hlt

variable {G : Type} [Group G] [TopologicalSpace G]

/-- A vD family for which the identity is the only possible limit of any
injective convergent sequence in the union. -/
structure Concentrated (D : ℕ → Set G) : Prop where
  vd : VD 1 D
  rows : ∀ i, NoSeq (D i)
  avoids : (1 : G) ∉ ⋃ i, D i
  only : ∀ (s : ℕ → G) (z : G), Injective s → (∀ n, s n ∈ ⋃ i, D i) →
    Tendsto s atTop (𝓝 z) → z = 1

variable [Countable G] [IsTopologicalGroup G] {α : Ordinal.{0}}

/-- Translate a vD family into the capturing set and isolate one of its
vD points, then translate back to the identity. -/
theorem concentrate (P : Trap G α) (hr : QagtPartQ3.IsRemotelySequentialSpace G)
    {D : ℕ → Set G} (h : VD 1 D) (hd : ∀ i, NoSeq (D i)) :
    ∃ E : ℕ → Set G, Concentrated E := by
  let e (z : G) := Homeomorph.mulRight z⁻¹
  have he (z : G) : e z z = 1 := mul_inv_cancel _
  obtain ⟨g, hg⟩ := h.localize hd hr (fun z ↦ e z ⁻¹' P.carrier) (by
    intro s z hs
    have ht := ((e z).continuous.tendsto _).comp hs
    rw [he] at ht
    exact P.catches _ ht)
  let B (i : ℕ) := e g '' (D i ∩ e g ⁻¹' P.carrier)
  have hb : VD (e g g) B := hg.map (e g)
  have hbs (i) : B i ⊆ P.carrier := by
    rintro _ ⟨_, ⟨_, h⟩, rfl⟩
    exact h
  have hbn (i) : NoSeq (B i) := noSeq_image ((hd i).mono inter_subset_left) _
  obtain ⟨p, W, -, hp, hp'⟩ := hb.isolate P.closed P.ranked hbs
  let C (i : ℕ) := e p '' (B i ∩ W)
  have hc : VD 1 C := he p ▸ hp.map (e p)
  have hcn (i) : NoSeq (C i) := noSeq_image ((hbn i).mono inter_subset_left) _
  have hco (z) (hz : VD z C) : z = 1 := by
    have h' : VD ((e p).symm z) (fun i ↦ B i ∩ W) := by
      simpa only [C, ← image_comp, Homeomorph.symm_comp_self, image_id] using hz.map (e p).symm
    exact (e p).apply_symm_apply z |>.symm.trans ((congrArg (e p) (hp' _ h')).trans (he p))
  have aux (z : G) : ∃ U : Set G, (z ≠ 1 → U ∈ 𝓝 z) ∧ ∀ i, (C i ∩ U).Finite := by
    by_cases hz : z = 1
    · exact ⟨∅, fun h ↦ (h hz).elim, by simp⟩
    by_contra! h'
    exact hz (hco z (fun U hu ↦ h' U fun _ ↦ hu))
  choose U hu hf using aux
  obtain ⟨E, hv, hn, hx, ht⟩ := hc.trim hcn U hf
  refine ⟨E, hv, hn, hx, fun s z hi hs hl ↦ ?_⟩
  by_contra hz
  obtain ⟨_, h1, h2⟩ := ((ht s z hi hs hl).and
    (hl.eventually (eventually_mem_set.mpr (hu z hz)))).exists
  exact h1 h2

end TopologyByExample.OpenProblems.Resolved.IdealGroups
