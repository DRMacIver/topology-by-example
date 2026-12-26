/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import Mathlib.Topology.UnitInterval
import TopologyByExample.OpenProblems.Resolved.SetFamilies
import TopologyByExample.Theorems.PathToArc
import Mathlib.Analysis.SpecialFunctions.Sigmoid
import Mathlib.Tactic

/-!
# Four-cells in hyperspaces of subcontinua

Let `V` be an open set with small path-connected open sets in a continuum. Either a nonempty open
subset of `V` is contained in an arc, or there is an arc with two disjoint legs attached at two
different inner points. In the second case the subcontinua of this figure contain a four-cell.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SineLoop

variable {Y : Type} [TopologicalSpace Y] [T2Space Y]

omit [T2Space Y] in
theorem fam_range [CompactSpace Y] {P T : Type*} [TopologicalSpace P] [TopologicalSpace T]
    [CompactSpace T] [T2Space Y] {G : P × T → Y} (hG : Continuous G) :
    Fam univ fun u ↦ range fun t ↦ G (u, t) := by
  refine fam_of_graph ?_ ?_
  · have h1 : IsClosed {q : T × P × Y | q.2.2 = G (q.2.1, q.1)} :=
      isClosed_eq (by fun_prop) (by fun_prop)
    convert! isClosedMap_snd_of_compactSpace _ h1 using 1
    ext p
    exact ⟨fun ⟨t, h⟩ ↦ ⟨(t, p), h.symm, rfl⟩, fun ⟨⟨t, q⟩, h, h'⟩ ↦ ⟨t, h' ▸ h.symm⟩⟩
  · rintro u - O - ⟨_, ⟨t, rfl⟩, hO⟩
    exact ⟨fun v ↦ G (v, t), (by fun_prop : Continuous _).continuousWithinAt, hO,
      Eventually.of_forall fun v ↦ mem_range_self t⟩

/-- An injective path between two points of a path-connected set. -/
theorem exists_arc {W : Set Y} (hW : IsPathConnected W) {x y : Y} (hx : x ∈ W) (hy : y ∈ W)
    (hxy : x ≠ y) : ∃ γ : I → Y, Continuous γ ∧ Function.Injective γ ∧ γ 0 = x ∧ γ 1 = y ∧
      ∀ t, γ t ∈ W := by
  have : PathConnectedSpace W := isPathConnected_iff_pathConnectedSpace.1 hW
  have h1 : InjectivelyPathConnectedSpace W := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  obtain ⟨p, hp⟩ := h1.exists_injective_path ⟨x, hx⟩ ⟨y, hy⟩ fun h ↦ hxy (congrArg Subtype.val h)
  exact ⟨fun t ↦ (p t).val, continuous_subtypeVal.comp p.continuous,
    fun s t h ↦ hp (Subtype.ext h), congrArg Subtype.val p.source,
    congrArg Subtype.val p.target, fun t ↦ (p t).property⟩

/-- A leg at a point of an arc. -/
theorem exists_leg {γ : I → Y} (hγ : Continuous γ) {W : Set Y} (hW : IsPathConnected W) {t : I}
    (ht : γ t ∈ W) (hn : ¬ W ⊆ range γ) : ∃ ℓ : I → Y, Continuous ℓ ∧ Function.Injective ℓ ∧
      (∃ s, ℓ 0 = γ s) ∧ (∀ u, ℓ u ∈ W) ∧ ∀ u, 0 < u → ℓ u ∉ range γ := by
  obtain ⟨z, hz, hzγ⟩ := not_subset.1 hn
  obtain ⟨p, hp, hpi, hp0, hp1, hpW⟩ := exists_arc hW hz ht fun h ↦ hzγ ⟨t, h.symm⟩
  have hc : IsClosed (p ⁻¹' range γ) := (isCompact_range hγ).isClosed.preimage hp
  obtain ⟨τ, hτ, hmin⟩ := hc.isCompact.exists_isLeast ⟨1, t, hp1.symm⟩
  have hτ0 : 0 < τ := unitInterval.pos_iff_ne_zero.2 fun h ↦ hzγ (hp0 ▸ h ▸ hτ)
  have h1 : ∀ u : I, 0 < u → τ * σ u < τ := by
    intro u hu
    refine Subtype.coe_lt_coe.1 ?_
    have h2 : (0 : ℝ) < τ := hτ0
    have h3 : (0 : ℝ) < u := hu
    simp only [Set.Icc.coe_mul, unitInterval.coe_symm_eq]
    nlinarith
  refine ⟨fun u ↦ p (τ * σ u), by fun_prop, fun u v h ↦ ?_, ?_, fun u ↦ hpW _, fun u hu h ↦ ?_⟩
  · have h2 := congrArg Subtype.val (hpi h)
    simp only [Set.Icc.coe_mul, unitInterval.coe_symm_eq] at h2
    have h3 : (0 : ℝ) < τ := hτ0
    have h4 := mul_left_cancel₀ h3.ne' h2
    exact Subtype.ext (by linarith)
  · obtain ⟨s, hs⟩ := hτ
    exact ⟨s, by simp only [unitInterval.symm_zero, mul_one, hs]⟩
  · exact absurd (hmin h) (h1 u hu).not_ge

/-- A real number as a number of the open unit interval. -/
noncomputable def sq (x : ℝ) : ℝ := Real.sigmoid x

/-- The subsets of an arc with two legs. -/
noncomputable def figure (γ ℓ ℓ' : I → Y) (x : Fin 4 → ℝ) : Set Y :=
  (range fun t : I ↦ γ (projIcc 0 1 zero_le_one
    (sq (x 0) / 4 + t * (1 - sq (x 1) / 4 - sq (x 0) / 4)))) ∪
  ((range fun t : I ↦ ℓ (projIcc 0 1 zero_le_one (t * sq (x 2)))) ∪
  range fun t : I ↦ ℓ' (projIcc 0 1 zero_le_one (t * sq (x 3))))

theorem sq_mem (x : ℝ) : sq x ∈ Ioo (0 : ℝ) 1 := ⟨Real.sigmoid_pos x, Real.sigmoid_lt_one x⟩

theorem continuous_sq : Continuous sq := by unfold sq; fun_prop

theorem sq_injective : Function.Injective sq := Real.sigmoid_strictMono.injective

omit [TopologicalSpace Y] [T2Space Y] in
theorem mem_leg {ℓ : I → Y} (hi : Function.Injective ℓ) {r : ℝ} (hr : r ∈ Ioo (0 : ℝ) 1) (s : I) :
    (ℓ s ∈ range fun t : I ↦ ℓ (projIcc 0 1 zero_le_one (t * r))) ↔ (s : ℝ) ≤ r := by
  constructor
  · rintro ⟨t, h⟩
    have h1 := congrArg Subtype.val (hi h)
    have h2 : (t : ℝ) * r ∈ Icc (0 : ℝ) 1 :=
      ⟨mul_nonneg t.property.1 hr.1.le, (mul_le_of_le_one_left hr.1.le t.property.2).trans hr.2.le⟩
    rw [projIcc_of_mem _ h2] at h1
    rw [← h1]
    exact mul_le_of_le_one_left hr.1.le t.property.2
  · intro h
    refine ⟨⟨s / r, div_nonneg s.property.1 hr.1.le, (div_le_one hr.1).2 h⟩, ?_⟩
    simp only [div_mul_cancel₀ _ hr.1.ne', projIcc_val]

omit [TopologicalSpace Y] [T2Space Y] in
theorem mem_part {γ : I → Y} (hi : Function.Injective γ) {a b : ℝ} (ha : 0 ≤ a) (hab : a < b)
    (hb : b ≤ 1) (s : I) :
    (γ s ∈ range fun t : I ↦ γ (projIcc 0 1 zero_le_one (a + t * (b - a)))) ↔
      (s : ℝ) ∈ Icc a b := by
  have h0 : 0 < b - a := sub_pos.2 hab
  constructor
  · rintro ⟨t, h⟩
    have h1 := congrArg Subtype.val (hi h)
    have h2 := t.property.1
    have h3 := t.property.2
    have h4 : a + (t : ℝ) * (b - a) ∈ Icc a b := ⟨by nlinarith, by nlinarith⟩
    rw [projIcc_of_mem _ ⟨ha.trans h4.1, h4.2.trans hb⟩] at h1
    exact h1 ▸ h4
  · intro h
    refine ⟨⟨(s - a) / (b - a), div_nonneg (by linarith [h.1]) h0.le,
      (div_le_one h0).2 (by linarith [h.2])⟩, ?_⟩
    simp only [div_mul_cancel₀ _ h0.ne', add_sub_cancel, projIcc_val]

theorem exists_four [CompactSpace Y] {γ ℓ ℓ' : I → Y} (hγ : Continuous γ) (hℓ : Continuous ℓ)
    (hℓ' : Continuous ℓ') (hγi : Function.Injective γ) (hℓi : Function.Injective ℓ)
    (hℓi' : Function.Injective ℓ') {s s' : I} (h0 : ℓ 0 = γ s) (h0' : ℓ' 0 = γ s')
    (hs : (s : ℝ) ∈ Icc (1 / 4 : ℝ) (3 / 4)) (hs' : (s' : ℝ) ∈ Icc (1 / 4 : ℝ) (3 / 4))
    (hd : ∀ u, 0 < u → ℓ u ∉ range γ) (hd' : ∀ u, 0 < u → ℓ' u ∉ range γ)
    (hdd : ∀ u v, ℓ u ≠ ℓ' v) :
    ∃ f : (Fin 4 → ℝ) → SubcontinuumHyperspace Y, Continuous f ∧ Function.Injective f := by
  have : Nonempty Y := ⟨γ 0⟩
  have hsq := continuous_sq
  have hr : ∀ {δ : I → Y}, Continuous δ → ∀ g : I → ℝ, Continuous g →
      IsClosed (range fun t : I ↦ δ (projIcc 0 1 zero_le_one (g t))) ∧
      IsConnected (range fun t : I ↦ δ (projIcc 0 1 zero_le_one (g t))) := by
    intro δ hδ g hg
    have h1 : Continuous fun t : I ↦ δ (projIcc 0 1 zero_le_one (g t)) :=
      hδ.comp (continuous_projIcc.comp hg)
    exact ⟨(isCompact_range h1).isClosed, isConnected_range h1⟩
  have hbd : ∀ x : Fin 4 → ℝ, 0 ≤ sq (x 0) / 4 ∧ sq (x 0) / 4 < 1 / 4 ∧
      3 / 4 < 1 - sq (x 1) / 4 ∧ 1 - sq (x 1) / 4 ≤ 1 := by
    intro x
    have h1 := sq_mem (x 0)
    have h2 := sq_mem (x 1)
    exact ⟨by linarith [h1.1], by linarith [h1.2], by linarith [h2.2], by linarith [h2.1]⟩
  have hγm : ∀ (x : Fin 4 → ℝ) (u : I), γ u ∈ figure γ ℓ ℓ' x ↔
      (u : ℝ) ∈ Icc (sq (x 0) / 4) (1 - sq (x 1) / 4) := by
    intro x u
    obtain ⟨h1, h2, h3, h4⟩ := hbd x
    have h5 := mem_part hγi h1 (by linarith : sq (x 0) / 4 < 1 - sq (x 1) / 4) h4 u
    refine ⟨?_, fun h ↦ Or.inl (h5.2 h)⟩
    rintro (h | ⟨t, h⟩ | ⟨t, h⟩)
    · exact h5.1 h
    · dsimp only at h
      rcases (unitInterval.nonneg' (t := projIcc 0 1 zero_le_one ((t : ℝ) * sq (x 2)))).eq_or_lt
        with h6 | h6
      · rw [← h6, h0] at h
        rw [← hγi h]
        exact ⟨h2.le.trans hs.1, hs.2.trans h3.le⟩
      · exact absurd ⟨u, h.symm⟩ (hd _ h6)
    · dsimp only at h
      rcases (unitInterval.nonneg' (t := projIcc 0 1 zero_le_one ((t : ℝ) * sq (x 3)))).eq_or_lt
        with h6 | h6
      · rw [← h6, h0'] at h
        rw [← hγi h]
        exact ⟨h2.le.trans hs'.1, hs'.2.trans h3.le⟩
      · exact absurd ⟨u, h.symm⟩ (hd' _ h6)
  have hℓm : ∀ (x : Fin 4 → ℝ) (u : I), 0 < u → (ℓ u ∈ figure γ ℓ ℓ' x ↔ (u : ℝ) ≤ sq (x 2)) := by
    intro x u hu
    refine ⟨?_, fun h ↦ Or.inr (Or.inl ((mem_leg hℓi (sq_mem _) u).2 h))⟩
    rintro (⟨t, h⟩ | h | ⟨t, h⟩)
    · exact absurd ⟨_, h⟩ (hd u hu)
    · exact (mem_leg hℓi (sq_mem _) u).1 h
    · exact absurd h.symm (hdd u _)
  have hℓm' : ∀ (x : Fin 4 → ℝ) (u : I), 0 < u →
      (ℓ' u ∈ figure γ ℓ ℓ' x ↔ (u : ℝ) ≤ sq (x 3)) := by
    intro x u hu
    refine ⟨?_, fun h ↦ Or.inr (Or.inr ((mem_leg hℓi' (sq_mem _) u).2 h))⟩
    rintro (⟨t, h⟩ | ⟨t, h⟩ | h)
    · exact absurd ⟨_, h⟩ (hd' u hu)
    · exact absurd h (hdd _ u)
    · exact (mem_leg hℓi' (sq_mem _) u).1 h
  have hok : ∀ x ∈ (univ : Set (Fin 4 → ℝ)), IsClosed (figure γ ℓ ℓ' x) ∧
      IsConnected (figure γ ℓ ℓ' x) := by
    intro x _
    obtain ⟨h1, h2, h3, h4⟩ := hbd x
    have k1 := hr hγ (fun t ↦ sq (x 0) / 4 + t * (1 - sq (x 1) / 4 - sq (x 0) / 4)) (by fun_prop)
    have k2 := hr hℓ (fun t ↦ t * sq (x 2)) (by fun_prop)
    have k3 := hr hℓ' (fun t ↦ t * sq (x 3)) (by fun_prop)
    refine ⟨k1.1.union (k2.1.union k3.1), ?_⟩
    have p1 := mem_part hγi h1 (by linarith : sq (x 0) / 4 < 1 - sq (x 1) / 4) h4
    have m2 := (mem_leg hℓi (sq_mem (x 2)) 0).2 (sq_mem (x 2)).1.le
    have m3 := (mem_leg hℓi' (sq_mem (x 3)) 0).2 (sq_mem (x 3)).1.le
    have c1 := IsConnected.union ⟨γ s, (p1 s).2 ⟨h2.le.trans hs.1, hs.2.trans h3.le⟩, h0 ▸ m2⟩
      k1.2 k2.2
    have c2 := IsConnected.union ⟨γ s', Or.inl ((p1 s').2 ⟨h2.le.trans hs'.1,
      hs'.2.trans h3.le⟩), h0' ▸ m3⟩ c1 k3.2
    rwa [union_assoc] at c2
  have hfam : Fam univ (figure γ ℓ ℓ') := by
    refine Fam.union (fam_range (G := fun p : (Fin 4 → ℝ) × I ↦ γ (projIcc 0 1 zero_le_one
      (sq (p.1 0) / 4 + p.2 * (1 - sq (p.1 1) / 4 - sq (p.1 0) / 4)))) ?_) (Fam.union
      (fam_range (G := fun p : (Fin 4 → ℝ) × I ↦ ℓ (projIcc 0 1 zero_le_one (p.2 * sq (p.1 2)))) ?_)
      (fam_range (G := fun p : (Fin 4 → ℝ) × I ↦ ℓ' (projIcc 0 1 zero_le_one (p.2 * sq (p.1 3))))
      ?_))
    · exact hγ.comp (continuous_projIcc.comp (by fun_prop))
    · exact hℓ.comp (continuous_projIcc.comp (by fun_prop))
    · exact hℓ'.comp (continuous_projIcc.comp (by fun_prop))
  refine ⟨fun x ↦ mkC (figure γ ℓ ℓ' x), continuousOn_univ.1 (hfam.continuousOn_mkC hok), ?_⟩
  intro x y h
  have h1 : figure γ ℓ ℓ' x = figure γ ℓ ℓ' y := by
    have h2 := congrArg (fun K : SubcontinuumHyperspace Y ↦ K.val.val) h
    simp only [mkC_val (hok x trivial).1 (hok x trivial).2,
      mkC_val (hok y trivial).1 (hok y trivial).2] at h2
    exact h2
  have hle : ∀ x y : Fin 4 → ℝ, figure γ ℓ ℓ' x = figure γ ℓ ℓ' y →
      sq (y 0) ≤ sq (x 0) ∧ sq (y 1) ≤ sq (x 1) ∧ sq (x 2) ≤ sq (y 2) ∧ sq (x 3) ≤ sq (y 3) := by
    intro x y h1
    obtain ⟨b1, b2, b3, b4⟩ := hbd x
    have g0 : sq (x 0) / 4 ∈ Icc (0 : ℝ) 1 := ⟨b1, by linarith⟩
    have g1 : 1 - sq (x 1) / 4 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, b4⟩
    have k0 := (hγm y ⟨_, g0⟩).1 (h1 ▸ (hγm x ⟨_, g0⟩).2 ⟨le_rfl, by dsimp only; linarith⟩)
    have k1 := (hγm y ⟨_, g1⟩).1 (h1 ▸ (hγm x ⟨_, g1⟩).2 ⟨by dsimp only; linarith, le_rfl⟩)
    have q2 := sq_mem (x 2)
    have q3 := sq_mem (x 3)
    have k2 := (hℓm y ⟨_, q2.1.le, q2.2.le⟩ q2.1).1 (h1 ▸ (hℓm x ⟨_, q2.1.le, q2.2.le⟩ q2.1).2
      le_rfl)
    have k3 := (hℓm' y ⟨_, q3.1.le, q3.2.le⟩ q3.1).1 (h1 ▸ (hℓm' x ⟨_, q3.1.le, q3.2.le⟩ q3.1).2
      le_rfl)
    have k0' := k0.1
    have k1' := k1.2
    dsimp only at k0' k1'
    exact ⟨by linarith, by linarith, k2, k3⟩
  obtain ⟨a0, a1, a2, a3⟩ := hle x y h1
  obtain ⟨b0, b1, b2, b3⟩ := hle y x h1.symm
  funext i
  fin_cases i
  · exact sq_injective (le_antisymm b0 a0)
  · exact sq_injective (le_antisymm b1 a1)
  · exact sq_injective (le_antisymm a2 b2)
  · exact sq_injective (le_antisymm a3 b3)

/-- Either an open part of `V` is contained in an arc, or there is a four-cell in the hyperspace of
subcontinua. -/
public theorem arc_or_four [CompactSpace Y] {V : Set Y} (hne : V.Nonempty)
    (hiso : ∀ y : Y, ¬ IsOpen {y})
    (h : ∀ y ∈ V, ∀ N ∈ 𝓝 y, ∃ W ⊆ N, W ⊆ V ∧ IsOpen W ∧ y ∈ W ∧ IsPathConnected W) :
    (∃ γ : I → Y, Continuous γ ∧ Function.Injective γ ∧
      ∃ O ⊆ V, IsOpen O ∧ O.Nonempty ∧ O ⊆ range γ) ∨
    ∃ f : (Fin 4 → ℝ) → SubcontinuumHyperspace Y, Continuous f ∧ Function.Injective f := by
  obtain ⟨y, hy⟩ := hne
  obtain ⟨W, -, hWV, hW, hyW, hWc⟩ := h y hy univ univ_mem
  obtain ⟨z, hz, hzy⟩ : ∃ z ∈ W, z ≠ y := by
    by_contra! hn
    exact hiso y ((subset_antisymm hn (singleton_subset_iff.2 hyW) : W = {y}) ▸ hW)
  obtain ⟨γ, hγ, hγi, -, -, hγW⟩ := exists_arc hWc hyW hz hzy.symm
  by_cases hO : ∃ O ⊆ V, IsOpen O ∧ O.Nonempty ∧ O ⊆ range γ
  · exact Or.inl ⟨γ, hγ, hγi, hO⟩
  refine Or.inr ?_
  push Not at hO
  let a : I := ⟨3 / 8, by norm_num, by norm_num⟩
  let b : I := ⟨5 / 8, by norm_num, by norm_num⟩
  have hab : γ a ≠ γ b := fun h ↦ by
    have := congrArg Subtype.val (hγi h)
    norm_num [a, b] at this
  obtain ⟨A, B, hA, hB, haA, hbB, hAB⟩ := t2_separation hab
  let E : Set I := {t | (t : ℝ) ≤ 1 / 4} ∪ {t | 3 / 4 ≤ (t : ℝ)}
  have hE : IsClosed (γ '' E) := by
    refine (IsCompact.image (IsClosed.isCompact ?_) hγ).isClosed
    exact (isClosed_le continuous_subtypeVal continuous_const).union
      (isClosed_le continuous_const continuous_subtypeVal)
  have key : ∀ c : I, (c : ℝ) ∈ Ioo (1 / 4 : ℝ) (3 / 4) → ∀ N, IsOpen N → γ c ∈ N →
      ∃ ℓ : I → Y, Continuous ℓ ∧ Function.Injective ℓ ∧ (∃ s : I, ℓ 0 = γ s ∧
        (s : ℝ) ∈ Icc (1 / 4 : ℝ) (3 / 4)) ∧ (∀ u, ℓ u ∈ N) ∧ ∀ u, 0 < u → ℓ u ∉ range γ := by
    intro c hc N hN hcN
    have h1 : γ c ∉ γ '' E := by
      rintro ⟨t, ht, h2⟩
      rw [hγi h2] at ht
      rcases ht with ht | ht
      · exact absurd ht hc.1.not_ge
      · exact absurd ht hc.2.not_ge
    obtain ⟨W', hW'N, hW'V, hW', hcW', hW'c⟩ := h (γ c) (hWV (hγW c)) (N ∩ (γ '' E)ᶜ)
      ((hN.inter hE.isOpen_compl).mem_nhds ⟨hcN, h1⟩)
    obtain ⟨ℓ, h2, h3, ⟨s, hs⟩, h4, h5⟩ := exists_leg hγ hW'c hcW' (hO W' hW'V hW' ⟨_, hcW'⟩)
    refine ⟨ℓ, h2, h3, ⟨s, hs, ?_⟩, fun u ↦ (hW'N (h4 u)).1, h5⟩
    have h6 : γ s ∉ γ '' E := hs ▸ (hW'N (h4 0)).2
    constructor
    · by_contra! h7
      exact h6 ⟨s, Or.inl h7.le, rfl⟩
    · by_contra! h7
      exact h6 ⟨s, Or.inr h7.le, rfl⟩
  obtain ⟨ℓ, h1, h2, ⟨s, h3, h4⟩, h5, h6⟩ := key a (by norm_num [a]) A hA haA
  obtain ⟨ℓ', h1', h2', ⟨s', h3', h4'⟩, h5', h6'⟩ := key b (by norm_num [b]) B hB hbB
  exact exists_four hγ h1 h1' hγi h2 h2' h3 h3' h4 h4' h6 h6' fun u v h ↦
    disjoint_left.1 hAB (h5 u) (h ▸ h5' v)

end TopologyByExample.OpenProblems.Resolved.SineLoop
