/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ColorArcs
import all TopologyByExample.OpenProblems.Resolved.ColorArcs
import all TopologyByExample.OpenProblems.Resolved.Colors
import all TopologyByExample.OpenProblems.Resolved.Separation
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import all TopologyByExample.OpenProblems.Resolved.TripleCells
import all TopologyByExample.OpenProblems.Resolved.ExplicitCells
import all TopologyByExample.OpenProblems.Resolved.FanProducts
import all TopologyByExample.OpenProblems.Resolved.Transfer
import all TopologyByExample.OpenProblems.Resolved.PairBound
import all TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import Mathlib.Tactic

/-!
# The image of a vertex is not a pair of vertices

Let `Φ` be a homeomorphism of `F_n(X)` onto `F_n(Y)` as in the previous files, where `n` is `2` or
`3`, and let `r` be a vertex of a simple triod in `X`. Then the image of `{r}` does not contain two
different vertices `a` and `b` (`IsGood.not_vertex_corner`). Otherwise two directions at `b`
correspond to two directions at `r`. The small sets with one point in each of the two directions
at `r` form a connected family, and their images avoid `b`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval Metric
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {n d : ℕ}

/-- A set with at most two elements and the element `r` is a pair. -/
theorem exists_pair [T1Space X] {A : SymmetricProductSpace X (n + 2)} (hA : (pts A).ncard ≤ 2)
    {r : X} (hr : r ∈ pts A) : ∃ x, A = pair n r x := by
  by_cases h : ∃ x ∈ pts A, x ≠ r
  · obtain ⟨x, hx, hxr⟩ := h
    exact ⟨x, by rw [pair_eq_duo, eq_duo hA hxr.symm hr hx]⟩
  · push Not at h
    refine ⟨r, pts_injective ?_⟩
    rw [pts_pair, pair_eq_singleton]
    exact Subset.antisymm h (singleton_subset_iff.2 hr)

/-- The case of the second symmetric product. -/
theorem eventually_notMem_two [T2Space X] [T2Space Y] (hX : DendriteSpace X)
    (hY : DendriteSpace Y)
    {Φ : SymmetricProductSpace X (0 + 2) ≃ₜ SymmetricProductSpace Y (0 + 2)} (hΦ : IsGood Φ)
    {r : X} {a b : Y} (hb : IsVertex b) (hab : a ≠ b)
    (hq : Φ (pair 0 r r) = pair 0 a b) {ℓ : Fin d → ℝ → X} (h : IsFan ℓ r) (i j : Fin d) :
    ∀ᶠ z in 𝓝 (0 : ℝ × ℝ), 0 < z.1 → 0 < z.2 → b ∉ pts (Φ (duo 0 (ℓ i z.1) (ℓ j z.2))) := by
  have hG : Continuous fun z : ℝ × ℝ ↦ Φ (duo 0 (ℓ i z.1) (ℓ j z.2)) :=
    Φ.continuous.comp (continuous_duo ((h.continuous i).comp continuous_fst)
      ((h.continuous j).comp continuous_snd))
  have hq' : Φ.symm (pair 0 a b) = pair 0 r r := by rw [← hq, Φ.symm_apply_apply]
  have h1 : (pts (Φ (duo 0 (ℓ i (0 : ℝ × ℝ).1) (ℓ j (0 : ℝ × ℝ).2))) ∩
      {z | b ∉ arcHull a z}).Nonempty := by
    refine ⟨a, ?_, ?_⟩
    · change a ∈ pts (Φ (duo 0 (ℓ i 0) (ℓ j 0)))
      rw [h.zero, h.zero, ← pair_eq_duo, hq]
      exact Or.inl rfl
    · change b ∉ arcHull a a
      rw [arcHull_self]
      exact fun h2 ↦ hab h2.symm
  filter_upwards [((isOpen_meets (n := 0 + 2) (isOpen_side hY b a)).preimage hG).mem_nhds h1]
    with z ⟨c, hc, hbc⟩ hz1 hz2 hbz
  have hbc' : b ≠ c := fun h2 ↦ hbc (h2 ▸ right_mem_arcHull a b)
  have h2 : Φ (duo 0 (ℓ i z.1) (ℓ j z.2)) = pair 0 b c := by
    rw [pair_eq_duo, eq_duo (pts_ncard _) hbc' hbz hc]
  have h3 : r ∈ pts (Φ.symm (pair 0 b c)) := by
    have hba : Φ.symm (pair 0 b a) = pair 0 r r := by
      rw [← hq']
      congr 1
      exact pts_injective ((pts_pair b a).trans ((pair_comm b a).trans (pts_pair a b).symm))
    by_cases hac : a = c
    · rw [← hac, hba]
      exact Or.inl rfl
    · obtain ⟨v, -, hv⟩ := hΦ.symm.exists_color hY hX hb hac hbc
      have h4 := hv a (left_mem_arcHull _ _)
      rw [hba, pts_pair, pair_eq_singleton] at h4
      exact (mem_singleton_iff.1 h4) ▸ hv c (right_mem_arcHull _ _)
  rw [← h2, Φ.symm_apply_apply, pts_duo] at h3
  have hne : ∀ i t, 0 < t → r ≠ ℓ i t := fun i t ht h4 ↦
    ht.ne' (h.inj i i t 0 ht.le le_rfl (h4.symm.trans (h.zero i).symm)).1
  rcases h3 with h3 | h3
  · exact hne _ _ hz1 h3
  · exact hne _ _ hz2 h3

/-- The case of the third symmetric product. -/
theorem eventually_notMem_three [T2Space X] [T2Space Y] (hX : DendriteSpace X)
    (hY : DendriteSpace Y)
    {Φ : SymmetricProductSpace X (1 + 2) ≃ₜ SymmetricProductSpace Y (1 + 2)} (hΦ : IsGood Φ)
    {r : X} {a b : Y} (hb : IsVertex b) (hab : a ≠ b)
    (hq : Φ (pair 1 r r) = pair 1 a b) {ℓ : Fin d → ℝ → X} (h : IsFan ℓ r) {i j : Fin d}
    (hij : i ≠ j) :
    ∀ᶠ z in 𝓝 (0 : ℝ × ℝ), 0 < z.1 → 0 < z.2 → b ∉ pts (Φ (duo 1 (ℓ i z.1) (ℓ j z.2))) := by
  have hq' : Φ.symm (pair 1 a b) = pair 1 r r := by rw [← hq, Φ.symm_apply_apply]
  let J : Fin 1 → ℝ → X := fun _ ↦ fanArc ℓ i j
  have hJ : IsArcSystem J fun _ ↦ r := ⟨fun _ ↦ h.isArcAt hij, fun _ ↦ univ, fun _ ↦ isOpen_univ,
    fun _ _ ↦ mem_univ _, fun i j hij ↦ (hij (Subsingleton.elim i j)).elim⟩
  have hf : IsCell (triCell J 0) (pair 1 r r) := isCell_triCell hJ 0 (by
    rw [pts_pair, pair_eq_singleton, range_const])
  have hB : pts (pair 1 a b) = range ![a, b] := (pts_pair a b).trans (range_pair a b).symm
  obtain ⟨k', ℓ', h', hT⟩ := exists_fanSystem hY (S := Unit) (fun _ ↦ hf.map Φ)
    (injective_pair hab) (by rw [hq, hB])
  have hq0 : Φ (triCell J 0 0) = pair 1 a b := by rw [hf.zero, hq]
  have hfc : Tendsto (fun z ↦ Φ (triCell J 0 z)) (𝓝 0) (𝓝 (pair 1 a b)) := by
    have h1 := (Φ.continuous.comp hf.continuous).tendsto 0
    change Tendsto _ _ (𝓝 (Φ (triCell J 0 0))) at h1
    rwa [hq0] at h1
  have hev := (hT ()).and (hfc.eventually (eventually_vertex hΦ.line hX Φ.symm h' hB hΦ.large))
  let g : ℝ × ℝ → Fin 3 → ℝ := fun z ↦ ![z.1 + z.2, 0, -z.2]
  have hg : Continuous g := by
    refine continuous_pi fun l ↦ ?_
    fin_cases l
    · exact continuous_fst.add continuous_snd
    · exact continuous_const
    · exact continuous_snd.neg
  have hg0 : g 0 = 0 := by
    funext l
    fin_cases l <;> simp [g]
  have hgt : Tendsto g (𝓝 0) (𝓝 0) := by
    have h1 := hg.tendsto 0
    rwa [hg0] at h1
  filter_upwards [hgt.eventually hev] with z ⟨hz1, hz2⟩ hs ht hbz
  have h1 : triCell J 0 (g z) = duo 1 (ℓ i z.1) (ℓ j z.2) := by
    have h2 : |z.1 + z.2| + |(0 : ℝ)| = z.1 + z.2 := by
      rw [abs_zero, add_zero, abs_of_pos (add_pos hs ht)]
    have h3 : mid (z.1 + z.2) 0 = 0 := by
      rw [mid, ite_eq_left le_rfl, h2, sub_self, zero_div]
    have h4 : (fun l : Fin 1 ↦ J l (g z l.succ.succ)) = fun _ ↦ fanArc ℓ i j (-z.2) :=
      funext fun l ↦ by
        fin_cases l
        rfl
    refine pts_injective ?_
    change pts (tuple (Fin.cons (fanArc ℓ i j (-z.2 + (|z.1 + z.2| + |(0 : ℝ)|)))
      (Fin.cons (fanArc ℓ i j (-z.2 + mid (z.1 + z.2) 0)) fun l : Fin 1 ↦
        J l (g z l.succ.succ)))) = _
    rw [h4, h2, h3, pts_tuple, Fin.range_cons, Fin.range_cons, range_const, pts_duo, add_zero,
      h.fanArc_neg ht.le, insert_eq_of_mem (mem_singleton _),
      show -z.2 + (z.1 + z.2) = z.1 by ring, fanArc_of_nonneg hs.le]
  change pts (Φ (triCell J 0 (g z))) ⊆ _ at hz1
  rw [h1] at hz1 hz2
  obtain ⟨v, hv, -, hvC⟩ := hz2 hz1 1 hb hbz
  rw [hq', pts_pair, pair_eq_singleton] at hv
  rw [Φ.symm_apply_apply, pts_duo, mem_singleton_iff.1 hv] at hvC
  have hne : ∀ i t, 0 < t → r ≠ ℓ i t := fun i t ht h4 ↦
    ht.ne' (h.inj i i t 0 ht.le le_rfl (h4.symm.trans (h.zero i).symm)).1
  rcases hvC with h3 | h3
  · exact hne _ _ hs h3
  · exact hne _ _ ht h3

/-- A direction at `b` which does not contain `a` corresponds to an arc with the endpoint `r`. -/
theorem IsGood.exists_ray [T2Space X] [T2Space Y] (hX : DendriteSpace X) (hY : DendriteSpace Y)
    {Φ : SymmetricProductSpace X (n + 2) ≃ₜ SymmetricProductSpace Y (n + 2)} (hΦ : IsGood Φ)
    {r : X} (hr : IsVertex r) {a b m : Y} (ha : IsVertex a) (hab : a ≠ b)
    (hq : Φ (pair n r r) = pair n a b) (hm : b ≠ m) (hbm : b ∈ arcHull a m) :
    ∃ y, r ≠ y ∧ Φ (pair n r y) = pair n a m ∧ ∀ z ∈ arcHull r y, a ∈ pts (Φ (pair n r z)) := by
  have hq' : Φ.symm (pair n a b) = pair n r r := by rw [← hq, Φ.symm_apply_apply]
  have h1 : a ∉ arcHull b m := fun h2 ↦ hab (TreeMaps.arcHull_antisymm hY (u := m)
    (by rwa [arcHull_comm]) (by rwa [arcHull_comm]))
  obtain ⟨v, -, hv⟩ := hΦ.symm.exists_color hY hX ha hm h1
  have h2 := hv b (left_mem_arcHull _ _)
  rw [hq', pts_pair, pair_eq_singleton] at h2
  have h3 := hv m (right_mem_arcHull _ _)
  rw [mem_singleton_iff.1 h2] at h3
  obtain ⟨y, hy⟩ := exists_pair (hΦ.bound' a ha m) h3
  have hy' : Φ (pair n r y) = pair n a m := by rw [← hy, Φ.apply_symm_apply]
  have hry : r ≠ y := by
    rintro rfl
    exact hm (pair_injective (n := n) a (hq.symm.trans hy'))
  obtain ⟨c, -, hc⟩ := hΦ.exists_ray_color hX hY hr hry
  have h4 := hc r (left_mem_arcHull _ _)
  have h5 := hc y (right_mem_arcHull _ _)
  rw [hq, pts_pair] at h4
  rw [hy', pts_pair] at h5
  have h6 : c = a := by
    rcases h4 with h4 | h4
    · exact h4
    · rcases h5 with h5 | h5
      · exact h5
      · exact (hm ((mem_singleton_iff.1 h4).symm.trans (mem_singleton_iff.1 h5))).elim
  subst h6
  exact ⟨y, hry, hy', hc⟩

/-- The image of `{r}` is not a pair of vertices. -/
public theorem IsGood.not_vertex_corner [T2Space X] [T2Space Y] (hn : n ≤ 1)
    (hX : DendriteSpace X) (hY : DendriteSpace Y)
    {Φ : SymmetricProductSpace X (n + 2) ≃ₜ SymmetricProductSpace Y (n + 2)} (hΦ : IsGood Φ)
    {r : X} (hr : IsVertex r) {a b : Y} (ha : IsVertex a) (hb : IsVertex b) (hab : a ≠ b) :
    Φ (pair n r r) ≠ pair n a b := by
  intro hq
  -- two directions at `b` which do not contain `a`
  obtain ⟨k', ℓ', h', -⟩ := exists_fanSystem_arcs (c := 1) hY (x := fun _ ↦ b)
    (fun i j _ ↦ Subsingleton.elim i j) (fun _ ↦ hb.isMiddle) (E := ∅) finite_empty
  have hk := h'.three 0 hb
  let p : Fin 3 → Y := fun i ↦ ℓ' 0 (Fin.castLE hk i) 1
  have hpb : ∀ i, b ≠ p i := fun i hi ↦ one_ne_zero ((h'.fan 0).inj _ _ 1 0 zero_le_one le_rfl
    (hi.symm.trans ((h'.fan 0).zero (Fin.castLE hk i)).symm)).1
  have hpp : ∀ i j, i ≠ j → b ∈ arcHull (p i) (p j) := fun i j hij ↦
    (h'.fan 0).mem_arcHull hY (fun h ↦ hij (Fin.castLE_injective hk h)) zero_le_one zero_le_one
  have hpa : ∀ i j, i ≠ j → b ∈ arcHull a (p i) ∨ b ∈ arcHull a (p j) := fun i j hij ↦ by
    by_contra hcon
    rw [not_or] at hcon
    exact not_mem_arcHull_trans hY (by rw [arcHull_comm]; exact hcon.1) hcon.2 (hpp i j hij)
  obtain ⟨m₁, m₂, hm₁, hm₂, hm, ha₁, ha₂⟩ : ∃ m₁ m₂, b ≠ m₁ ∧ b ≠ m₂ ∧ b ∈ arcHull m₁ m₂ ∧
      b ∈ arcHull a m₁ ∧ b ∈ arcHull a m₂ := by
    by_cases h0 : b ∈ arcHull a (p 0)
    · rcases hpa 1 2 (by decide) with h1 | h1
      · exact ⟨_, _, hpb 0, hpb 1, hpp 0 1 (by decide), h0, h1⟩
      · exact ⟨_, _, hpb 0, hpb 2, hpp 0 2 (by decide), h0, h1⟩
    · exact ⟨_, _, hpb 1, hpb 2, hpp 1 2 (by decide),
        (hpa 0 1 (by decide)).resolve_left h0, (hpa 0 2 (by decide)).resolve_left h0⟩
  have hm₁₂ : m₁ ≠ m₂ := by
    rintro rfl
    rw [arcHull_self] at hm
    exact hm₁ hm
  obtain ⟨y₁, hy₁, hΦ₁, hc₁⟩ := hΦ.exists_ray hX hY hr ha hab hq hm₁ ha₁
  obtain ⟨y₂, hy₂, hΦ₂, hc₂⟩ := hΦ.exists_ray hX hY hr ha hab hq hm₂ ha₂
  -- the images of connected families of sets which avoid `b` represent the same side of `b`
  have hside : ∀ {T : Set X}, IsPreconnected T → r ∉ T →
      (∀ z ∈ T, a ∈ pts (Φ (pair n r z))) → ∀ z₁ ∈ T, ∀ z₂ ∈ T, ∀ w ∈ pts (Φ (pair n r z₁)),
        ∃ w' ∈ pts (Φ (pair n r z₂)), b ∉ arcHull w w' := by
    intro T hT hrT haT z₁ hz₁ z₂ hz₂ w hw
    have hbT : ∀ z ∈ T, b ∉ pts (Φ (pair n r z)) := fun z hz hbz ↦
      hrT (hΦ.eq_of_mem hr hab (haT z hz) hbz (z' := r) (hq ▸ Or.inl rfl)
        (hq ▸ Or.inr rfl) ▸ hz)
    obtain ⟨w', hw', -, -, h1⟩ := exists_sameSide hY (b := b)
      (hT.image _ (Φ.continuous.comp (continuous_pair (n := n) r)).continuousOn)
      (Or.inl (by
        rintro _ ⟨z, hz, rfl⟩
        exact hbT z hz)) isOpen_univ isOpen_empty (disjoint_empty _)
      (fun _ _ _ _ ↦ Or.inl (mem_univ _)) (B₁ := Φ (pair n r z₁)) (B₂ := Φ (pair n r z₂))
      ⟨z₁, hz₁, rfl⟩ ⟨z₂, hz₂, rfl⟩ hw (mem_univ _) fun h ↦ hbT z₁ hz₁ (h ▸ hw)
    exact ⟨w', hw', h1⟩
  have hfin : ∀ {w w'}, w ∈ pts (Φ (pair n r y₂)) → b ∉ arcHull m₁ w' → b ∉ arcHull w' w →
      False := by
    intro w w' hw h1 h2
    rw [hΦ₂, pts_pair] at hw
    have h3 := not_mem_arcHull_trans hY h1 h2
    rcases hw with rfl | hw
    · exact h3 (by rwa [arcHull_comm])
    · exact h3 ((mem_singleton_iff.1 hw) ▸ hm)
  have hy : r ∈ arcHull y₁ y₂ := by
    by_contra hry
    have hyy : y₁ ≠ y₂ := by
      rintro rfl
      exact hm₁₂ (pair_injective (n := n) a (hΦ₁.symm.trans hΦ₂))
    obtain ⟨v, -, hv⟩ := hΦ.exists_color hX hY hr hyy hry
    have h1 := hv y₁ (left_mem_arcHull _ _)
    have h2 := hv y₂ (right_mem_arcHull _ _)
    rw [hΦ₁, pts_pair] at h1
    rw [hΦ₂, pts_pair] at h2
    have h3 : v = a := by
      rcases h1 with h1 | h1
      · exact h1
      · rcases h2 with h2 | h2
        · exact h2
        · exact (hm₁₂ ((mem_singleton_iff.1 h1).symm.trans (mem_singleton_iff.1 h2))).elim
    subst h3
    have := hX.1
    have := hX.2.1
    have := TreeMaps.injPath hX
    have := TreeMaps.locPath hX
    obtain ⟨w, hw, h4⟩ := hside (isPreconnected_arcHull hX.2.2.2.2 y₁ y₂) hry hv y₁
      (left_mem_arcHull _ _) y₂ (right_mem_arcHull _ _) m₁ (hΦ₁ ▸ Or.inr rfl)
    exact hfin hw (w' := m₁) (by rw [arcHull_self]; exact hm₁) h4
  -- small sets with points in both directions
  obtain ⟨k, ℓ, h, hℓ⟩ := exists_fanSystem_arcs (c := 1) hX (x := fun _ ↦ r)
    (fun i j _ ↦ Subsingleton.elim i j) (fun _ ↦ hr.isMiddle) (E := {y₁, y₂}) (toFinite _)
  have hf := h.fan 0
  have hleg : ∀ y ∈ ({y₁, y₂} : Set X), r ≠ y → ∃ i, ∃ s > 0, ℓ 0 i s ∈ arcHull r y ∧
      r ∉ arcHull (ℓ 0 i s) y := by
    intro y hy hry
    obtain ⟨J, hJ, hJi, hJ0, hJ1, hJr⟩ := exists_parametrization hX hry
    have h1 : ∀ᶠ s in 𝓝[>] (0 : ℝ), J s ∈ arcHull r y → J s ∈ legs (ℓ 0) := by
      have h2 := hJ.tendsto 0
      rw [hJ0] at h2
      filter_upwards [(h2.mono_left nhdsWithin_le_nhds).eventually (hℓ 0)] with s hs
      exact hs y hy hry.symm
    obtain ⟨s, hs, hsI⟩ := (h1.and (Ioo_mem_nhdsGT one_pos)).exists
    have h3 : J s ∈ arcHull r y := hJr ▸ mem_image_of_mem J (Ioo_subset_Icc_self hsI)
    obtain ⟨i, t, ht, hit⟩ := hs h3
    have h4 : ∀ u ∈ Icc s 1, J u ≠ r := fun u hu h5 ↦ by
      have h6 := hJi ⟨hsI.1.le.trans hu.1, hu.2⟩ (left_mem_Icc.2 zero_le_one) (h5.trans hJ0.symm)
      linarith [hu.1, hsI.1]
    refine ⟨i, t, lt_of_le_of_ne ht fun ht0 ↦ ?_, hit ▸ h3, fun h5 ↦ ?_⟩
    · rw [← ht0, hf.zero] at hit
      exact h4 s (left_mem_Icc.2 hsI.2.le) hit.symm
    · rw [hit, ← hJ1] at h5
      obtain ⟨u, hu, h6⟩ := arcHull_subset (isPreconnected_Icc.image _ hJ.continuousOn)
        ⟨s, left_mem_Icc.2 hsI.2.le, rfl⟩ ⟨1, right_mem_Icc.2 hsI.2.le, rfl⟩ h5
      exact h4 u hu h6
  obtain ⟨i, s, hs, hs1, hs2⟩ := hleg y₁ (Or.inl rfl) hy₁
  obtain ⟨j, t, ht, ht1, ht2⟩ := hleg y₂ (Or.inr rfl) hy₂
  have hij : i ≠ j := by
    rintro rfl
    exact not_mem_arcHull_trans hX (not_mem_arcHull_trans hX
      (by rw [arcHull_comm]; exact hs2) (hf.notMem_arcHull hs ht)) ht2 hy
  have hev : ∀ᶠ z in 𝓝 (0 : ℝ × ℝ), 0 < z.1 → 0 < z.2 →
      b ∉ pts (Φ (duo n (ℓ 0 i z.1) (ℓ 0 j z.2))) := by
    interval_cases n
    · exact eventually_notMem_two hX hY hΦ hb hab hq hf i j
    · exact eventually_notMem_three hX hY hΦ hb hab hq hf hij
  obtain ⟨ε, hε, hεG⟩ := Metric.eventually_nhds_iff.1 hev
  let δ : ℝ := min (min s t) (ε / 2)
  have hδ : 0 < δ := lt_min (lt_min hs ht) (half_pos hε)
  have hδs : δ ≤ s := (min_le_left _ _).trans (min_le_left _ _)
  have hδt : δ ≤ t := (min_le_left _ _).trans (min_le_right _ _)
  have hδε : δ < ε := (min_le_right _ _).trans_lt (half_lt_self hε)
  let S : Set (ℝ × ℝ) := insert (δ, 0) (insert (0, δ) (Ioc 0 δ ×ˢ Ioc 0 δ))
  have hS : IsPreconnected S := by
    refine (isPreconnected_Ioc.prod isPreconnected_Ioc).subset_closure
      (fun z hz ↦ Or.inr (Or.inr hz)) ?_
    rw [closure_prod_eq, closure_Ioc hδ.ne]
    exact insert_subset ⟨right_mem_Icc.2 hδ.le, left_mem_Icc.2 hδ.le⟩
      (insert_subset ⟨left_mem_Icc.2 hδ.le, right_mem_Icc.2 hδ.le⟩
        (prod_mono Ioc_subset_Icc_self Ioc_subset_Icc_self))
  let G : ℝ × ℝ → SymmetricProductSpace X (n + 2) := fun z ↦ duo n (ℓ 0 i z.1) (ℓ 0 j z.2)
  have hG : Continuous G := continuous_duo ((hf.continuous i).comp continuous_fst)
    ((hf.continuous j).comp continuous_snd)
  have e1 : G (δ, 0) = pair n r (ℓ 0 i δ) := pts_injective (by
    rw [pts_duo, pts_pair, hf.zero, pair_comm])
  have e2 : G (0, δ) = pair n r (ℓ 0 j δ) := pts_injective (by
    rw [pts_duo, pts_pair, hf.zero])
  have hne : ∀ i, ℓ 0 i δ ≠ r := fun i h4 ↦
    hδ.ne' (hf.inj i i δ 0 hδ.le le_rfl (h4.trans (hf.zero i).symm)).1
  -- the points of the legs near `r` belong to the rays
  have hray : ∀ i s y, δ ≤ s → ℓ 0 i s ∈ arcHull r y → r ∉ arcHull (ℓ 0 i s) y →
      r ∉ arcHull (ℓ 0 i δ) y ∧ arcHull (ℓ 0 i δ) y ⊆ arcHull r y := by
    intro i s y hs h4 h5
    have := hX.1
    have := hX.2.1
    have := TreeMaps.injPath hX
    have := TreeMaps.locPath hX
    have h6 : ℓ 0 i δ ∈ arcHull r (ℓ 0 i s) := by
      have h7 := mem_arcHull_of_injOn hX (J := ℓ 0 i) (s := 0) (t := s)
        (hf.continuous i).continuousOn
        (fun u hu v hv huv ↦ (hf.inj i i u v hu.1 hv.1 huv).1) ⟨hδ.le, hs⟩
      rwa [hf.zero] at h7
    refine ⟨not_mem_arcHull_trans hX (hf.notMem_arcHull hδ (hδ.trans_le hs)) h5, ?_⟩
    exact arcHull_subset_arcHull hX.2.2.2.2 (arcHull_subset_arcHull hX.2.2.2.2
      (left_mem_arcHull _ _) h4 h6) (right_mem_arcHull _ _)
  have := hX.1
  have := hX.2.1
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  obtain ⟨hr₁, hs₁⟩ := hray i s y₁ hδs hs1 hs2
  obtain ⟨hr₂, hs₂⟩ := hray j t y₂ hδt ht1 ht2
  have hb₁ : b ∉ pts (Φ (pair n r (ℓ 0 i δ))) := fun h4 ↦ hne i (hΦ.eq_of_mem hr hab
    (hc₁ _ (hs₁ (left_mem_arcHull _ _))) h4 (z' := r) (hq ▸ Or.inl rfl) (hq ▸ Or.inr rfl))
  have hb₂ : b ∉ pts (Φ (pair n r (ℓ 0 j δ))) := fun h4 ↦ hne j (hΦ.eq_of_mem hr hab
    (hc₂ _ (hs₂ (left_mem_arcHull _ _))) h4 (z' := r) (hq ▸ Or.inl rfl) (hq ▸ Or.inr rfl))
  obtain ⟨w₁, hw₁, g1⟩ := hside (isPreconnected_arcHull hX.2.2.2.2 (ℓ 0 i δ) y₁) hr₁
    (fun z hz ↦ hc₁ z (hs₁ hz)) y₁ (right_mem_arcHull _ _) (ℓ 0 i δ) (left_mem_arcHull _ _) m₁
    (hΦ₁ ▸ Or.inr rfl)
  obtain ⟨w₂, hw₂, -, -, g2⟩ := exists_sameSide hY (b := b)
    (hS.image _ (Φ.continuous.comp hG).continuousOn)
    (Or.inl (by
      rintro _ ⟨z, rfl | rfl | hz, rfl⟩
      · change b ∉ pts (Φ (G (δ, 0)))
        rw [e1]
        exact hb₁
      · change b ∉ pts (Φ (G (0, δ)))
        rw [e2]
        exact hb₂
      · refine hεG (y := z) ?_ hz.1.1 hz.2.1
        rw [dist_zero_right, Prod.norm_def, Real.norm_eq_abs, Real.norm_eq_abs,
          abs_of_pos hz.1.1, abs_of_pos hz.2.1]
        exact max_lt (hz.1.2.trans_lt hδε) (hz.2.2.trans_lt hδε))) isOpen_univ isOpen_empty
    (disjoint_empty _) (fun _ _ _ _ ↦ Or.inl (mem_univ _)) (B₁ := Φ (pair n r (ℓ 0 i δ)))
    (B₂ := Φ (pair n r (ℓ 0 j δ))) ⟨(δ, 0), Or.inl rfl, congrArg Φ e1⟩
    ⟨(0, δ), Or.inr (Or.inl rfl), congrArg Φ e2⟩ hw₁ (mem_univ _) fun h4 ↦ hb₁ (h4 ▸ hw₁)
  obtain ⟨w₃, hw₃, g3⟩ := hside (isPreconnected_arcHull hX.2.2.2.2 (ℓ 0 j δ) y₂) hr₂
    (fun z hz ↦ hc₂ z (hs₂ hz)) (ℓ 0 j δ) (left_mem_arcHull _ _) y₂ (right_mem_arcHull _ _) w₂ hw₂
  exact hfin hw₃ (not_mem_arcHull_trans hY g1 g2) g3

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
