/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferLayers

/-!
# The order of a layered iteration

Rules for the conditions and the order of the stages of a layered iteration of Hechler forcing:
the stages are increasing and end-extend each other, a condition with a last stage is stronger than
its earlier part, and every condition has a reduction to each earlier stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Q : ForcingPoset M} {δ : ZFSet.{u}}
  {L : ZFSet.{u} → ForcingPoset M} {i j c c' d q s s' τ τ' x y : ZFSet.{u}}

/-- No new values impose no requirement. -/
theorem followsOn_refl {A R : ZFSet.{u}} : FollowsOn A R c s s τ := by
  refine ⟨fun _ h ↦ h, fun v _ k _ h1 h2 ↦ ?_⟩
  have : ZFSet.pair (dom v) k ∈ v := h1 (h2 (mem_snoc.mpr (.inl rfl)))
  exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨k, this⟩)).elim

theorem Refines.refl (P : ForcingPoset M) : Refines P τ τ :=
  fun _ _ m hm t ht h ↦ ⟨m, hm, fun _ h ↦ h, t, ht, P.le_refl t ht, h⟩

/-- Elements of a stage are stages. -/
theorem stage_mem (ho : ZFSet.IsOrdinal δ) (hi : i ∈ insert δ δ) (hj : j ∈ i) :
    j ∈ insert δ δ :=
  (ZFSet.isOrdinal_succ ho).isTransitive _ hi hj

/-- The next stage after an element of the length is a stage. -/
theorem succ_stage_mem (ho : ZFSet.IsOrdinal δ) (hj : j ∈ δ) : insert j j ∈ insert δ δ := by
  rcases (ZFSet.isOrdinal_succ (ho.mem hj)).mem_trichotomous ho with h | h | h
  · exact ZFSet.mem_insert_of_mem _ h
  · exact h ▸ ZFSet.mem_insert _ _
  rcases ZFSet.mem_insert_iff.mp h with h | h
  · exact (ZFSet.mem_irrefl j (h ▸ hj)).elim
  exact (ZFSet.mem_asymm h hj).elim

namespace Layers

variable (h : Layers Q δ L) (ho : ZFSet.IsOrdinal δ)
include h

theorem base_mem (hi : i ∈ insert δ δ) (hq : q ∈ Q.P) : base q ∈ (L i).P :=
  (h.mem_iff i hi _).mpr (.inl ⟨q, hq, rfl⟩)

theorem of_base_mem (hi : i ∈ insert δ δ) (hq : base q ∈ (L i).P) : q ∈ Q.P := by
  rcases (h.mem_iff i hi _).mp hq with ⟨q', hq', he⟩ | ⟨_, _, _, _, _, _, _, _, _, he⟩
  · exact base_inj he ▸ hq'
  exact (base_ne_top he).elim

theorem top_mem (hi : i ∈ insert δ δ) (hj : j ∈ i) (hc : c ∈ (L j).P) (hs : s ∈ natSeqs)
    (hτ : τ ∈ M) (hn : TotalName (L j) τ) : top c j s τ ∈ (L i).P :=
  (h.mem_iff i hi _).mpr (.inr ⟨j, hj, c, hc, s, hs, τ, hτ, hn, rfl⟩)

theorem of_top_mem (hi : i ∈ insert δ δ) (hm : top c j s τ ∈ (L i).P) :
    j ∈ i ∧ c ∈ (L j).P ∧ s ∈ natSeqs ∧ τ ∈ M ∧ TotalName (L j) τ := by
  rcases (h.mem_iff i hi _).mp hm with ⟨_, _, he⟩ | ⟨j', hj, c', hc, s', hs, τ', hτ, hn, he⟩
  · exact (base_ne_top he.symm).elim
  obtain ⟨rfl, rfl, rfl, rfl⟩ := top_inj he
  exact ⟨hj, hc, hs, hτ, hn⟩

theorem base_le_iff (hi : i ∈ insert δ δ) :
    (L i).Le (base q) y ↔ ∃ q' ∈ Q.P, y = base q' ∧ Q.Le q q' := by
  rw [h.le_iff i hi]
  constructor
  · rintro (⟨p, hp, q', hq', he, rfl, hl⟩ | ⟨_, _, _, _, _, _, _, _, _, he, _⟩)
    · exact ⟨q', hq', rfl, base_inj he ▸ hl⟩
    exact (base_ne_top he).elim
  · rintro ⟨q', hq', rfl, hl⟩
    exact .inl ⟨q, hl.mem_left, q', hq', rfl, rfl, hl⟩

/-- The conditions below a given condition with a last stage. -/
theorem top_le_iff (hi : i ∈ insert δ δ) : (L i).Le (top c j s τ) y ↔
    j ∈ i ∧ c ∈ (L j).P ∧ s ∈ natSeqs ∧ τ ∈ M ∧ TotalName (L j) τ ∧
      ((L j).Le c y ∨ ∃ c' ∈ (L j).P, ∃ s' ∈ natSeqs.{u}, ∃ τ' ∈ M, TotalName (L j) τ' ∧
        y = top c' j s' τ' ∧ (L j).Le c c' ∧ Follows (L j) c s s' τ' ∧ Refines (L j) τ τ') := by
  rw [h.le_iff i hi]
  constructor
  · rintro (⟨_, _, _, _, he, _⟩ | ⟨j', hj, c', hc, s', hs, τ', hτ, hn, he, hh⟩)
    · exact (base_ne_top he.symm).elim
    obtain ⟨rfl, rfl, rfl, rfl⟩ := top_inj he
    exact ⟨hj, hc, hs, hτ, hn, hh⟩
  · rintro ⟨hj, hc, hs, hτ, hn, hh⟩
    exact .inr ⟨j, hj, c, hc, s, hs, τ, hτ, hn, rfl, hh⟩

include ho

/-- The conditions of the stages increase. -/
theorem mono (hi : i ∈ insert δ δ) (hj : j ∈ i) : (L j).P ⊆ (L i).P := fun x hx ↦ by
  rcases (h.mem_iff j (stage_mem ho hi hj) x).mp hx with h' | ⟨k, hk, h'⟩
  · exact (h.mem_iff i hi x).mpr (.inl h')
  exact (h.mem_iff i hi x).mpr (.inr ⟨k, ((ZFSet.isOrdinal_succ ho).mem hi).isTransitive _ hj hk,
    h'⟩)

/-- Weaker conditions belong to the same stage, and the orders of the stages agree. -/
theorem le_coherent (hi : i ∈ insert δ δ) (hj : j ∈ i) (hx : x ∈ (L j).P) :
    (L i).Le x y ↔ (L j).Le x y := by
  have hj' := stage_mem ho hi hj
  rcases (h.mem_iff j hj' x).mp hx with ⟨q, hq, rfl⟩ | ⟨k, hk, c, hc, s, hs, τ, hτ, hn, rfl⟩
  · rw [h.base_le_iff hi, h.base_le_iff hj']
  rw [h.top_le_iff hi, h.top_le_iff hj']
  exact and_congr_left fun _ ↦ iff_of_true
    (((ZFSet.isOrdinal_succ ho).mem hi).isTransitive _ hj hk) hk

omit ho in
/-- A condition with a last stage is stronger than its earlier part. -/
theorem top_le (hi : i ∈ insert δ δ) (hm : top c j s τ ∈ (L i).P) :
    (L i).Le (top c j s τ) c := by
  obtain ⟨hj, hc, hs, hτ, hn⟩ := h.of_top_mem hi hm
  exact (h.top_le_iff hi).mpr ⟨hj, hc, hs, hτ, hn, .inl ((L j).le_refl c hc)⟩

omit ho in
/-- Strengthening the earlier part. -/
theorem top_le_top (hi : i ∈ insert δ δ) (hm : top c j s τ ∈ (L i).P) (hle : (L j).Le c' c) :
    (L i).Le (top c' j s τ) (top c j s τ) := by
  obtain ⟨hj, hc, hs, hτ, hn⟩ := h.of_top_mem hi hm
  exact (h.top_le_iff hi).mpr ⟨hj, hle.mem_left, hs, hτ, hn, .inr ⟨c, hc, s, hs, τ, hτ, hn, rfl,
    hle, followsOn_refl, .refl _⟩⟩

/-- An earlier condition is weaker than a condition with a last stage exactly when it is weaker
than the earlier part. -/
theorem top_le_earlier (hi : i ∈ insert δ δ) (hy : y ∈ (L j).P)
    (hle : (L i).Le (top c j s τ) y) : (L j).Le c y := by
  obtain ⟨hj, -, -, -, -, h' | ⟨c', -, s', -, τ', -, -, rfl, -⟩⟩ := (h.top_le_iff hi).mp hle
  · exact h'
  exact (ZFSet.mem_irrefl _ (h.of_top_mem (stage_mem ho hi hj) hy).1).elim

/-- Comparison of two conditions with the same last stage. -/
theorem of_top_le_top (hi : i ∈ insert δ δ) (hle : (L i).Le (top c j s τ) (top c' j s' τ')) :
    (L j).Le c c' ∧ Follows (L j) c s s' τ' ∧ Refines (L j) τ τ' := by
  obtain ⟨hj, -, -, -, -, h' | ⟨c₁, -, s₁, -, τ₁, -, -, he, h'⟩⟩ := (h.top_le_iff hi).mp hle
  · exact (ZFSet.mem_irrefl _ (h.of_top_mem (stage_mem ho hi hj) h'.mem_right).1).elim
  obtain ⟨rfl, -, rfl, rfl⟩ := top_inj he
  exact h'

/-- A condition below one with the last stage `j` in the next stage also has the last stage
`j`. -/
theorem of_le_top (hi : insert j j ∈ insert δ δ) (hle : (L (insert j j)).Le x (top c j s τ)) :
    ∃ c' s' τ', x = top c' j s' τ' := by
  have hx := hle.mem_left
  have hj := stage_mem ho hi (ZFSet.mem_insert _ _)
  have hirr {y} (hle : (L j).Le y (top c j s τ)) : False :=
    ZFSet.mem_irrefl _ (h.of_top_mem hj hle.mem_right).1
  rcases (h.mem_iff _ hi x).mp hx with ⟨q, hq, rfl⟩ | ⟨k, hk, c', hc, s', hs, τ', hτ, hn, rfl⟩
  · obtain ⟨q', -, he, -⟩ := (h.base_le_iff hi).mp hle
    exact (base_ne_top he.symm).elim
  rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
  · exact ⟨c', s', τ', rfl⟩
  exact (hirr ((h.le_coherent ho hi (ZFSet.mem_insert _ _) (h.top_mem hj hk hc hs hτ hn)).mp
    hle)).elim

/-- The conditions of a successor stage. -/
theorem mem_succ_iff (hi : insert j j ∈ insert δ δ) : x ∈ (L (insert j j)).P ↔
    x ∈ (L j).P ∨ ∃ c ∈ (L j).P, ∃ s ∈ natSeqs.{u}, ∃ τ ∈ M, TotalName (L j) τ ∧
      x = top c j s τ := by
  constructor
  · intro hx
    rcases (h.mem_iff _ hi x).mp hx with ⟨q, hq, rfl⟩ | ⟨k, hk, c', hc, s', hs, τ', hτ, hn, rfl⟩
    · exact .inl (h.base_mem (stage_mem ho hi (ZFSet.mem_insert _ _)) hq)
    rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
    · exact .inr ⟨c', hc, s', hs, τ', hτ, hn, rfl⟩
    exact .inl (h.top_mem (stage_mem ho hi (ZFSet.mem_insert _ _)) hk hc hs hτ hn)
  · rintro (hx | ⟨c, hc, s, hs, τ, hτ, hn, rfl⟩)
    · exact h.mono ho hi (ZFSet.mem_insert _ _) hx
    exact h.top_mem hi (ZFSet.mem_insert _ _) hc hs hτ hn

end Layers

/-- The condition `c` of the stage `j` reduces the condition `d` of the stage `i`. -/
@[expose] def Reduces (L : ZFSet.{u} → ForcingPoset M) (j i c d : ZFSet.{u}) : Prop :=
  ∀ c' ∈ (L j).P, (L j).Le c' c → ∃ e ∈ (L i).P, (L i).Le e c' ∧ (L i).Le e d

/-- Every condition has a reduction to every earlier stage, and the reduction is stronger than
every weaker condition of the earlier stage. -/
theorem Layers.exists_reduction (h : Layers Q δ L) (ho : ZFSet.IsOrdinal δ)
    (hj : j ∈ insert δ δ) (i : ZFSet.{u}) (hi : i ∈ insert δ δ) (hij : i = j ∨ j ∈ i)
    (d : ZFSet.{u}) (hd : d ∈ (L i).P) : ∃ c ∈ (L j).P, Reduces L j i c d ∧
      ∀ c₀ ∈ (L j).P, (L i).Le d c₀ → (L j).Le c c₀ := by
  have hoD := ZFSet.isOrdinal_succ ho
  induction i using ZFSet.inductionOn generalizing d with
  | h i ih =>
  by_cases hdj : d ∈ (L j).P
  · refine ⟨d, hdj, fun c' hc' hle ↦ ?_, fun c₀ hc₀ hle ↦ ?_⟩ <;> rcases hij with rfl | hij
    · exact ⟨c', hc', (L i).le_refl c' hc', hle⟩
    · have hc := h.mono ho hi hij hc'
      exact ⟨c', hc, (L i).le_refl c' hc, (h.le_coherent ho hi hij hc').mpr hle⟩
    · exact hle
    · exact (h.le_coherent ho hi hij hdj).mp hle
  rcases (h.mem_iff i hi d).mp hd with ⟨q, hq, rfl⟩ | ⟨k, hk, c₁, hc₁, s, hs, τ, hτ, hn, rfl⟩
  · exact (hdj (h.base_mem hj hq)).elim
  have hkD := stage_mem ho hi hk
  have hkj : k = j ∨ j ∈ k := by
    rcases (hoD.mem hj).mem_or_subset (hoD.mem hkD) with h' | h'
    · exact .inr h'
    rcases (hoD.mem hkD).mem_or_subset (hoD.mem hj) with h'' | h''
    · exact (hdj (h.top_mem hj h'' hc₁ hs hτ hn)).elim
    exact .inl (h'.antisymm h'')
  have hji : j ∈ i := by
    rcases hkj with rfl | h'
    · exact hk
    exact (hoD.mem hi).isTransitive _ hk h'
  obtain ⟨c, hc, hr, hw⟩ := ih k hk hkD hkj c₁ hc₁
  have hjk {x} (hx : x ∈ (L j).P) : x ∈ (L k).P := by
    rcases hkj with rfl | h'
    · exact hx
    exact h.mono ho hkD h' hx
  refine ⟨c, hc, fun c' hc' hle ↦ ?_, fun c₀ hc₀ hle ↦ hw c₀ hc₀ ?_⟩
  · obtain ⟨e, he, hec, hed⟩ := hr c' hc' hle
    have hm := h.top_mem hi hk he hs hτ hn
    exact ⟨_, hm, (h.top_le hi hm).trans ((h.le_coherent ho hi hk he).mpr hec),
      h.top_le_top hi hd hed⟩
  exact h.top_le_earlier ho hi (hjk hc₀) hle

end TopologyByExample.Forcing.Hechler
