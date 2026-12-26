/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PairBound
import TopologyByExample.OpenProblems.Resolved.LineProducts
import all TopologyByExample.OpenProblems.Resolved.PairBound
import all TopologyByExample.OpenProblems.Resolved.PairImages
import all TopologyByExample.OpenProblems.Resolved.ThreePoints
import all TopologyByExample.OpenProblems.Resolved.GenericPoints
import all TopologyByExample.OpenProblems.Resolved.Descent
import all TopologyByExample.OpenProblems.Resolved.NoIrreducible
import all TopologyByExample.OpenProblems.Resolved.FanProducts
import all TopologyByExample.OpenProblems.Resolved.ExplicitCells
import all TopologyByExample.OpenProblems.Resolved.FanCover
import all TopologyByExample.OpenProblems.Resolved.Transfer
import all TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import Mathlib.Tactic

/-!
# The images of pairs with a vertex have at most two elements

Let `Φ` be a homeomorphism of `F_3(X)` onto `F_3(Y)` for dendrites `X` and `Y`, and let `r` be a
vertex of a simple triod in `X`. We show that the images of the sets `{r, x}` have at most two
elements (`ncard_image_pair_le`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval Metric
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {m n c d : ℕ}

/-- The generic case. -/
theorem ncard_image_ne_three (hX : DendriteSpace X) (hY : DendriteSpace Y)
    (Φ : SymmetricProductSpace X 3 ≃ₜ SymmetricProductSpace Y 3) {r x₀ : X} (hr : IsVertex r)
    (hx : r ≠ x₀) (hxv : ¬ IsVertex x₀) (hxm : IsMiddle x₀) {A : SymmetricProductSpace X 3}
    (hA : pts A = {r, x₀}) (hq : ∃ w ∈ pts (Φ A), ¬ IsVertex w) : (pts (Φ A)).ncard ≠ 3 := by
  classical
  intro hn
  have := hX.1
  have := hX.2.1
  have := hY.1
  have := hY.2.1
  obtain ⟨y, hyi, hy, hy0, hy1, hy2⟩ := exists_two_vertices hX hY Φ hr hx hxm hA hn hq
  have hA' : pts A = range ![r, x₀] := hA.trans (range_pair r x₀).symm
  have hc : IsLarge 3 3 := Or.inl rfl
  have hc2 : IsLarge 2 3 := Or.inr ⟨rfl, le_rfl⟩
  have hΨA : Φ.symm (Φ A) = A := Φ.symm_apply_apply A
  have hyv : ∀ e : Fin 3, e ≠ 2 → IsVertex (y e) := fun e he ↦ by
    fin_cases e
    · exact hy0
    · exact hy1
    · exact (he rfl).elim
  obtain ⟨k, ℓ, h, -⟩ := exists_fanSystem_arcs hX (injective_pair hx) (fun j ↦ by
    fin_cases j
    · exact hr.isMiddle
    · exact hxm) (E := ∅) finite_empty
  obtain ⟨U, hU, hℓU, hd⟩ := h.sep
  obtain ⟨k', ℓ', h', hT⟩ := exists_image_fans hY Φ h hA' hc2 hyi hy
  have hoo : (⟨0, by have := h'.two 2; omega⟩ : Fin (k' 2)) ≠
      ⟨1, by have := h'.two 2; omega⟩ := fun h1 ↦ zero_ne_one (congrArg Fin.val h1)
  have hAU : pts A ⊆ ⋃ j, U j := by
    rw [hA']
    rintro _ ⟨j, rfl⟩
    exact mem_iUnion.2 ⟨j, (h.fan j).zero ⟨0, by have := h.two j; omega⟩ ▸ hℓU j _ 0⟩
  obtain ⟨ε, hε, hεG⟩ := eventually_triple hX hY Φ hr hx hxv hA h' hyi hy hy0 hy1 hy2
    (isOpen_iUnion hU) hAU hoo
  have hΦ : Tendsto Φ (𝓝 A) (𝓝 (Φ A)) := Φ.continuous.tendsto A
  have hev : ∀ᶠ B in 𝓝 A, _ := hT.and
    ((eventually_vertex (m := 2) lineEmbeds_two hY Φ h hA' hc2).and
    ((hΦ.eventually (eventually_vertex (m := 2) lineEmbeds_two hX Φ.symm h' hy.symm hc)).and
    ((hΦ.eventually (eventually_not_single hY hX Φ.symm h' hy.symm hc)).and
    ((hΦ.eventually (h'.eventually_meets hy.symm)).and
      (hΦ.eventually (h'.eventually_lt hy.symm hε))))))
  let G : Fin (k 0) → Fin (k 0) → ℝ × ℝ → SymmetricProductSpace X 3 := fun i j z ↦
    tuple ![ℓ 0 i z.1, ℓ 0 j z.2, x₀]
  have hG : ∀ i j, Continuous (G i j) := fun i j ↦ by
    refine continuous_tuple.comp (continuous_pi fun l ↦ ?_)
    fin_cases l
    · exact ((h.fan 0).continuous _).comp continuous_fst
    · exact ((h.fan 0).continuous _).comp continuous_snd
    · exact continuous_const
  have hr0 : ∀ i, ℓ 0 i 0 = r := (h.fan 0).zero
  have hpts : ∀ i j z, pts (G i j z) = {ℓ 0 i z.1, ℓ 0 j z.2, x₀} := fun i j z ↦ pts_tuple₃ _ _ _
  have hG0 : ∀ i j, G i j 0 = A := fun i j ↦ pts_injective (by
    rw [hpts, hA]
    change {ℓ 0 i 0, ℓ 0 j 0, x₀} = _
    rw [hr0, hr0, insert_eq_of_mem (mem_insert _ _)])
  have hev' : ∀ᶠ z in 𝓝 (0 : ℝ × ℝ), ∀ i j, _ := eventually_all.2 fun i ↦ eventually_all.2 fun j ↦
    ((hG0 i j ▸ (hG i j).tendsto 0 : Tendsto (G i j) (𝓝 0) (𝓝 A))).eventually hev
  obtain ⟨η, hη, hηG⟩ := Metric.eventually_nhds_iff.1 hev'
  let δ : ℝ := η / 2
  have hδ : 0 < δ := half_pos hη
  have key : ∀ i j s t, 0 ≤ s → s ≤ δ → 0 ≤ t → t ≤ δ → _ := fun i j s t hs hsδ ht htδ ↦
    hηG (y := (s, t)) (by
      rw [dist_zero_right, Prod.norm_def, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg hs,
        abs_of_nonneg ht]
      exact max_lt (hsδ.trans_lt (half_lt_self hη)) (htδ.trans_lt (half_lt_self hη))) i j
  have hGℓ : ∀ i j s t, 0 ≤ s → 0 ≤ t → pts (G i j (s, t)) ⊆ ⋃ j, legs (ℓ j) := by
    intro i j s t hs ht
    rw [hpts]
    exact insert_subset (mem_iUnion.2 ⟨0, i, s, hs, rfl⟩) (insert_subset
      (mem_iUnion.2 ⟨0, j, t, ht, rfl⟩) (singleton_subset_iff.2
        (mem_iUnion.2 ⟨1, ⟨0, by have := h.two 1; omega⟩, 0, le_rfl, (h.fan 1).zero _⟩)))
  have hne0 : ∀ i s, 0 ≤ s → r = ℓ 0 i s → s = 0 := fun i s hs hrs ↦
    ((h.fan 0).inj i i s 0 hs le_rfl (hrs.symm.trans (hr0 i).symm)).1
  have hx1 : x₀ ∈ U 1 := by
    have h8 : ℓ 1 ⟨0, by have := h.two 1; omega⟩ 0 = x₀ := (h.fan 1).zero _
    rw [← h8]
    exact hℓU _ _ _
  -- only one vertex of `X` is available
  have hrA : ∀ w ∈ pts (Φ.symm (Φ A)), IsVertex w → w = r := by
    rw [hΨA, hA]
    rintro w (rfl | hw) hwv
    · rfl
    · exact (hxv ((mem_singleton_iff.1 hw) ▸ hwv)).elim
  -- the colour of a small set `{r, ℓ i δ, x₀}`
  have hcol : ∀ i, ∃ e : Fin 3, e ≠ 2 ∧ y e ∈ pts (Φ (G i i (δ, 0))) ∧
      ∀ e', e ≠ e' → e' ≠ 2 → y e' ∉ pts (Φ (G i i (δ, 0))) := by
    intro i
    obtain ⟨a1, a2, a3, a4, a5, a6⟩ := key i i δ 0 hδ.le le_rfl le_rfl hδ.le
    have a0 := hGℓ i i δ 0 hδ.le le_rfl
    obtain ⟨w, hw, hwv, hwB⟩ := a2 a0 0 hr (by
      rw [hpts]
      exact Or.inr (Or.inl (hr0 i).symm))
    obtain ⟨e, rfl⟩ := hy ▸ hw
    have he : e ≠ 2 := fun h1 ↦ hy2 (h1 ▸ hwv)
    refine ⟨e, he, hwB, fun e' hee he' h1 ↦ ?_⟩
    obtain ⟨o, t, ht, ho⟩ := a5 (a1 a0) 2
    obtain ⟨U', hU', hℓU', hd'⟩ := h'.sep
    have hyU : ∀ j, y j ∈ U' j := fun j ↦
      (h'.fan j).zero ⟨0, by have := h'.two j; omega⟩ ▸ hℓU' j _ 0
    have h2 := eq_tuple₃ (hyi.ne hee)
      (fun h8 ↦ disjoint_left.1 (hd' e 2 he) (hyU e) (by rw [h8]; exact hℓU' _ _ _))
      (fun h8 ↦ disjoint_left.1 (hd' e' 2 he') (hyU e') (by rw [h8]; exact hℓU' _ _ _)) hwB h1 ho
    obtain ⟨w', hw', hwv', -, hwr⟩ := a4 (a1 a0) e e' 2 _ hwv (hyv e' he') he.symm he'.symm
      ⟨o, t, ht, rfl⟩ (by rw [← h2, pts_tuple₃]) (by
        have h3 : Φ.symm (Φ (G i i (δ, 0))) = G i i (δ, 0) := Φ.symm_apply_apply _
        rw [h3, hpts]
        refine ncard_triple (fun h4 ↦ hδ.ne' (hne0 i δ hδ.le ((hr0 i).symm.trans h4.symm)))
          (fun h4 ↦ disjoint_left.1 (hd 0 1 (by decide)) (hℓU 0 i δ) (h4 ▸ hx1))
          fun h4 ↦ hx ((hr0 i).symm.trans h4)) r (by rw [hΨA, hA]; exact Or.inl rfl) hr (by
        have h3 : Φ.symm (Φ (G i i (δ, 0))) = G i i (δ, 0) := Φ.symm_apply_apply _
        rw [h3, hpts]
        exact Or.inr (Or.inl (hr0 i).symm))
    exact hwr (hrA w' hw' hwv')
  choose e he hye hye' using hcol
  -- two directions with the same colour
  have hk := h.three 0 hr
  obtain ⟨i₁, i₂, hi, hee⟩ : ∃ i₁ i₂ : Fin (k 0), i₁ ≠ i₂ ∧ e i₁ = e i₂ := by
    obtain ⟨a, b, hab, h1⟩ := Fintype.exists_ne_map_eq_of_card_lt
      (fun i : Fin 3 ↦ (⟨e (Fin.castLE hk i), he _⟩ : {l : Fin 3 // l ≠ 2})) (by decide)
    exact ⟨_, _, fun h2 ↦ hab (Fin.castLE_injective hk h2), congrArg Subtype.val h1⟩
  obtain ⟨e', he', he2⟩ : ∃ e', e i₁ ≠ e' ∧ e' ≠ 2 := by
    have h1 : ∀ l : Fin 3, l ≠ 2 → ∃ e', l ≠ e' ∧ e' ≠ 2 := by decide
    exact h1 _ (he i₁)
  have hB1 : G i₁ i₂ (δ, 0) = G i₁ i₁ (δ, 0) := pts_injective (by
    rw [hpts, hpts]
    simp only [hr0])
  have hB2 : G i₁ i₂ (0, δ) = G i₂ i₂ (δ, 0) := pts_injective (by
    rw [hpts, hpts]
    simp only [hr0]
    exact insert_comm _ _ _)
  refine not_two_pages hX hY Φ h hU hℓU hd h' hy2 he' (he i₁) he2 hδ hi hoo
    (fun s t hs hsδ ht htδ ↦ ?_) (hεG (e i₁) e' he' (he i₁) he2) ?_ ?_ ?_ ?_
  · obtain ⟨a1, a2, a3, a4, a5, a6⟩ := key i₁ i₂ s t hs hsδ ht htδ
    have a0 := hGℓ i₁ i₂ s t hs ht
    refine ⟨a1 a0, fun h1 ↦ ?_, a5 (a1 a0), a6⟩
    obtain ⟨w, hw, hwv, hwB⟩ := a3 (a1 a0) e' (hyv e' he2) h1
    have h3 : Φ.symm (Φ (G i₁ i₂ (s, t))) = G i₁ i₂ (s, t) := Φ.symm_apply_apply _
    rw [h3, hrA w hw hwv, hpts] at hwB
    rcases hwB with h4 | h4 | h4
    · exact Or.inl (hne0 _ _ hs h4)
    · exact Or.inr (hne0 _ _ ht h4)
    · exact (hx h4).elim
  · change y (e i₁) ∈ pts (Φ (G i₁ i₂ (δ, 0)))
    rw [hB1]
    exact hye i₁
  · change y e' ∉ pts (Φ (G i₁ i₂ (δ, 0)))
    rw [hB1]
    exact hye' i₁ e' he' he2
  · change y (e i₁) ∈ pts (Φ (G i₁ i₂ (0, δ)))
    rw [hB2, hee]
    exact hye i₂
  · change y e' ∉ pts (Φ (G i₁ i₂ (0, δ)))
    rw [hB2]
    exact hye' i₂ e' (hee ▸ he') he2

/-- The images of the pairs with a vertex have at most two elements. -/
public theorem ncard_image_pair_le [T2Space X] (hX : DendriteSpace X) (hY : DendriteSpace Y)
    (Φ : SymmetricProductSpace X 3 ≃ₜ SymmetricProductSpace Y 3) {r : X} (hr : IsVertex r) (x : X) :
    (pts (Φ (pair 1 r x))).ncard ≤ 2 := by
  have := hY.1
  have := hY.2.1
  have : Nontrivial X := by
    obtain ⟨p, -, hp, -⟩ := hr
    exact ⟨p 0 0, p 0 1, (hp 0).ne zero_ne_one⟩
  let := metrizableSpaceMetric Y
  let := metrizableSpaceMetric (SymmetricProductSpace Y 3)
  have h2 : 2 ≤ 3 := by omega
  let T : X → SymmetricProductSpace Y 3 := fun x ↦ Φ (pair 1 r x)
  have hT : Continuous T := Φ.continuous.comp (continuous_pair r)
  have hTi : Function.Injective T := Φ.injective.comp (pair_injective r)
  have hcl : IsClosed (range (incl (X := Y) h2)) :=
    (isCompact_range (isEmbedding_incl h2).continuous).isClosed
  rw [← mem_range_incl h2]
  by_contra hx
  -- the sets with vertices only are countable in number
  let V : Set Y := {v | IsVertex v}
  have hV : V.Countable := countable_isVertex hY
  have hC : {B : SymmetricProductSpace Y 3 | pts B ⊆ V}.Countable := by
    have h3 : (univ.pi fun _ : Fin 3 ↦ V).Countable := countable_univ_pi fun _ ↦ hV
    refine (h3.image tuple).mono fun B hB ↦ ?_
    obtain ⟨u, rfl⟩ := surjective_tuple B
    refine ⟨u, fun i _ ↦ hB ?_, rfl⟩
    rw [pts_tuple]
    exact mem_range_self i
  obtain ⟨x₀, h4, h5, h6, J, hJ⟩ := exists_generic hX (hcl.isOpen_compl.preimage hT) ⟨x, hx⟩
    ((countable_singleton r).union (hC.preimage hTi))
  rw [mem_union, not_or] at h5
  refine h4 ((mem_range_incl h2).2 ?_)
  have h7 := ncard_image_ne_three hX hY Φ hr (fun h ↦ h5.1 h.symm) h6 hJ.isMiddle
    (A := pair 1 r x₀) (pts_pair r x₀) (not_subset.1 h5.2)
  have h8 := pts_ncard (T x₀)
  have h9 : (pts (T x₀)).ncard ≠ 3 := h7
  omega

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
