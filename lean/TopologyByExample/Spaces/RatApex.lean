/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Instances.EReal.Lemmas
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A countable sequentially discrete space with a dispersion point

The space `TopologyByExample.RatApex`.

Call a set `F` of rationals small if its closure in `ℝ` is countable. Refine the topology of `ℚ`
so that a neighbourhood of `q` contains all rationals near `q` outside a small set not containing
`q`, and adjoin an apex whose neighbourhoods contain all rationals outside a small set. A small
set has dense complement in `ℝ`, so every neighbourhood of the apex meets every nonempty open set
and the space is connected; cutting at irrationals shows that removing the apex leaves a totally
disconnected space. Every sequence of rationals has a subsequence converging in the extended
reals, and the range of such a subsequence is small, so it can be deleted from a neighbourhood
of any point outside it: no sequence converges nontrivially. The space is countable and the
apex is not isolated, so the whole space and the set of rationals are countable dense sets that
no homeomorphism carries onto each other.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

namespace RatApex

/-- A set of rationals is small if its closure in `ℝ` is countable. -/
def IsSmallRat (F : Set ℚ) : Prop := (closure (((↑) : ℚ → ℝ) '' F)).Countable

theorem isSmallRat_empty : IsSmallRat ∅ := by simp [IsSmallRat]

theorem IsSmallRat.union {F G : Set ℚ} (hF : IsSmallRat F) (hG : IsSmallRat G) :
    IsSmallRat (F ∪ G) := by
  unfold IsSmallRat at *
  rw [image_union, closure_union]
  exact hF.union hG

/-- Near any rational there are rationals outside a given small set. -/
theorem IsSmallRat.exists_near_notMem {F : Set ℚ} (hF : IsSmallRat F) (q : ℚ) {ε : ℝ}
    (hε : 0 < ε) : ∃ r : ℚ, |(r : ℝ) - q| < ε ∧ r ∉ F := by
  have hd : Dense (closure (((↑) : ℚ → ℝ) '' F))ᶜ := hF.dense_compl ℝ
  obtain ⟨y, hyB, hyC⟩ := hd.inter_open_nonempty (Metric.ball (q : ℝ) ε) Metric.isOpen_ball
    ⟨q, Metric.mem_ball_self hε⟩
  obtain ⟨r, hr⟩ := Rat.denseRange_cast.exists_mem_open
    (isClosed_closure.isOpen_compl.inter Metric.isOpen_ball) ⟨y, hyC, hyB⟩
  refine ⟨r, ?_, fun hrF ↦ hr.1 (subset_closure (mem_image_of_mem _ hrF))⟩
  simpa [Real.dist_eq] using hr.2

/-- Every sequence of rationals has a subsequence with small range. -/
theorem exists_strictMono_isSmallRat (w : ℕ → ℚ) :
    ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ IsSmallRat (range (w ∘ ψ)) := by
  let t : ℕ → EReal := fun n ↦ ((w n : ℝ) : EReal)
  obtain ⟨L, -, ψ, hψ, hL⟩ := isCompact_univ.tendsto_subseq (x := t) fun _ ↦ mem_univ _
  refine ⟨ψ, hψ, ?_⟩
  have hK : IsClosed (((↑) : ℝ → EReal) ⁻¹' insert L (range (t ∘ ψ))) :=
    hL.isCompact_insert_range.isClosed.preimage continuous_coe_real_ereal
  have hsub : ((↑) : ℚ → ℝ) '' range (w ∘ ψ) ⊆
      ((↑) : ℝ → EReal) ⁻¹' insert L (range (t ∘ ψ)) := by
    rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
    exact Or.inr ⟨n, rfl⟩
  refine Countable.mono ((closure_minimal hsub hK).trans ?_)
    (((subsingleton_singleton (a := L)).preimage EReal.coe_injective).countable.union
      (countable_range fun n ↦ (w (ψ n) : ℝ)))
  rintro r (hr | ⟨n, hn⟩)
  · exact Or.inl hr
  · exact Or.inr ⟨n, EReal.coe_injective hn⟩

end RatApex

/-- The rationals with the small-deletion topology and an apex. -/
def RatApex : Type := Option ℚ

namespace RatApex

/-- The rational points. -/
def e : ℚ → RatApex := Option.some

/-- The apex. -/
def p : RatApex := Option.none

theorem e_injective : Function.Injective e := Option.some_injective _

theorem e_ne_p (q : ℚ) : e q ≠ p := Option.some_ne_none q

theorem eq_p_or_exists (w : RatApex) : w = p ∨ ∃ q, w = e q := by
  cases w with
  | none => exact .inl rfl
  | some q => exact .inr ⟨q, rfl⟩

instance : TopologicalSpace RatApex where
  IsOpen O := (∀ q, e q ∈ O → ∃ ε > (0 : ℝ), ∃ F, IsSmallRat F ∧ q ∉ F ∧
      ∀ r : ℚ, |(r : ℝ) - q| < ε → r ∉ F → e r ∈ O) ∧
    (p ∈ O → ∃ F, IsSmallRat F ∧ ∀ r ∉ F, e r ∈ O)
  isOpen_univ := ⟨fun _ _ ↦ ⟨1, one_pos, ∅, isSmallRat_empty, notMem_empty _,
    fun _ _ _ ↦ mem_univ _⟩, fun _ ↦ ⟨∅, isSmallRat_empty, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter O W hO hW := by
    refine ⟨fun q hq ↦ ?_, fun hp ↦ ?_⟩
    · obtain ⟨ε, hε, F, hF, hqF, hO'⟩ := hO.1 q hq.1
      obtain ⟨δ, hδ, G, hG, hqG, hW'⟩ := hW.1 q hq.2
      refine ⟨min ε δ, lt_min hε hδ, F ∪ G, hF.union hG, fun h ↦ h.elim hqF hqG,
        fun r hr hrFG ↦ ⟨hO' r (hr.trans_le (min_le_left _ _)) fun h ↦ hrFG (.inl h),
          hW' r (hr.trans_le (min_le_right _ _)) fun h ↦ hrFG (.inr h)⟩⟩
    · obtain ⟨F, hF, hO'⟩ := hO.2 hp.1
      obtain ⟨G, hG, hW'⟩ := hW.2 hp.2
      exact ⟨F ∪ G, hF.union hG, fun r hr ↦ ⟨hO' r fun h ↦ hr (.inl h),
        hW' r fun h ↦ hr (.inr h)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun q ⟨O, hO, hq⟩ ↦ ?_, fun ⟨O, hO, hp⟩ ↦ ?_⟩
    · obtain ⟨ε, hε, F, hF, hqF, hO'⟩ := (hS O hO).1 q hq
      exact ⟨ε, hε, F, hF, hqF, fun r hr hrF ↦ ⟨O, hO, hO' r hr hrF⟩⟩
    · obtain ⟨F, hF, hO'⟩ := (hS O hO).2 hp
      exact ⟨F, hF, fun r hr ↦ ⟨O, hO, hO' r hr⟩⟩

/-- Deleting a small set of rationals leaves a neighbourhood of the apex. -/
theorem isOpen_insert_p_image {F : Set ℚ} (hF : IsSmallRat F) :
    IsOpen (insert p (e '' Fᶜ)) := by
  refine ⟨fun q hq ↦ ?_, fun _ ↦ ⟨F, hF, fun r hr ↦ .inr ⟨r, hr, rfl⟩⟩⟩
  have hqF : q ∉ F := by
    rcases hq with h | ⟨r, hr, h⟩
    · exact (e_ne_p q h).elim
    · rwa [← e_injective h]
  exact ⟨1, one_pos, F, hF, hqF, fun r _ hr ↦ .inr ⟨r, hr, rfl⟩⟩

/-- The rationals below a real number. -/
def below (c : ℝ) : Set RatApex := {w | ∃ r : ℚ, w = e r ∧ (r : ℝ) < c}

/-- The rationals above a real number. -/
def above (c : ℝ) : Set RatApex := {w | ∃ r : ℚ, w = e r ∧ c < r}

theorem isOpen_below (c : ℝ) : IsOpen (below c) := by
  refine ⟨fun q ⟨q', h, hq⟩ ↦ ?_, fun ⟨_, h, _⟩ ↦ (e_ne_p _ h.symm).elim⟩
  rw [e_injective h] at *
  refine ⟨c - q', by linarith, ∅, isSmallRat_empty, notMem_empty _, fun r hr _ ↦
    ⟨r, rfl, ?_⟩⟩
  linarith [le_abs_self ((r : ℝ) - q')]

theorem isOpen_above (c : ℝ) : IsOpen (above c) := by
  refine ⟨fun q ⟨q', h, hq⟩ ↦ ?_, fun ⟨_, h, _⟩ ↦ (e_ne_p _ h.symm).elim⟩
  rw [e_injective h] at *
  refine ⟨q' - c, by linarith, ∅, isSmallRat_empty, notMem_empty _, fun r hr _ ↦
    ⟨r, rfl, ?_⟩⟩
  linarith [neg_abs_le ((r : ℝ) - q')]

theorem preconnectedSpace : PreconnectedSpace RatApex := by
  have key : ∀ C : Set RatApex, IsClopen C → p ∈ C → C = univ := by
    intro C hC hpC
    obtain ⟨F, hF, hFC⟩ := hC.isOpen.2 hpC
    rw [eq_univ_iff_forall]
    intro w
    rcases eq_p_or_exists w with rfl | ⟨q, rfl⟩
    · exact hpC
    · by_contra hw
      obtain ⟨ε, hε, G, hG, -, hGC⟩ := hC.compl.isOpen.1 q hw
      obtain ⟨r, hr, hrFG⟩ := (hF.union hG).exists_near_notMem q hε
      exact hGC r hr (fun h ↦ hrFG (.inr h)) (hFC r fun h ↦ hrFG (.inl h))
  rw [preconnectedSpace_iff_clopen]
  intro C hC
  by_cases hpC : p ∈ C
  · exact Or.inr (key C hC hpC)
  · left
    simpa using key Cᶜ hC.compl hpC

theorem isTotallyDisconnected_compl_p : IsTotallyDisconnected ({p}ᶜ : Set RatApex) := by
  intro t ht htc a ha b hb
  by_contra hab
  obtain ⟨x, rfl⟩ := (eq_p_or_exists a).resolve_left (ht ha)
  obtain ⟨y, rfl⟩ := (eq_p_or_exists b).resolve_left (ht hb)
  have hxy : (x : ℝ) ≠ y := fun h ↦ hab (by rw [Rat.cast_injective h])
  have main : ∀ u v : ℚ, e u ∈ t → e v ∈ t → (u : ℝ) < v → False := by
    intro u v hu hv huv
    obtain ⟨c, hc, huc, hcv⟩ := exists_irrational_btwn huv
    have hcover : t ⊆ below c ∪ above c := by
      intro w hw
      obtain ⟨r, rfl⟩ := (eq_p_or_exists w).resolve_left (ht hw)
      rcases lt_or_gt_of_ne (hc.ne_rat r).symm with h | h
      · exact .inl ⟨r, rfl, h⟩
      · exact .inr ⟨r, rfl, h⟩
    obtain ⟨w, -, ⟨r, rfl, hr⟩, ⟨r', hr', hr'c⟩⟩ := htc (below c) (above c) (isOpen_below c)
      (isOpen_above c) hcover ⟨e u, hu, u, rfl, huc⟩ ⟨e v, hv, v, rfl, hcv⟩
    rw [e_injective hr'] at hr
    linarith
  rcases lt_or_gt_of_ne hxy with h | h
  · exact main x y ha hb h
  · exact main y x hb ha h

instance : HasDispersionPoint RatApex :=
  { toPreconnectedSpace := preconnectedSpace
    exists_point := ⟨p, isTotallyDisconnected_compl_p⟩ }

theorem not_tendsto {v : ℕ → RatApex} {x : RatApex} (hv : Tendsto v atTop (𝓝 x))
    (he : ∀ n, ∃ r, v n = e r) (hne : ∀ n, v n ≠ x) : False := by
  choose w hw using he
  obtain ⟨ψ, hψ, hF⟩ := exists_strictMono_isSmallRat w
  have hxW : x ∈ insert p (e '' (range (w ∘ ψ))ᶜ) := by
    rcases eq_p_or_exists x with rfl | ⟨q, rfl⟩
    · exact .inl rfl
    · refine .inr ⟨q, ?_, rfl⟩
      rintro ⟨n, hn⟩
      exact hne (ψ n) (by rw [hw, ← hn]; rfl)
  obtain ⟨n, hn⟩ := ((hv.comp hψ.tendsto_atTop).eventually
    ((isOpen_insert_p_image hF).mem_nhds hxW)).exists
  simp only [Function.comp_apply, hw] at hn
  rcases hn with h | ⟨r, hr, h⟩
  · exact e_ne_p _ h
  · exact hr ⟨n, (e_injective h).symm⟩

instance : SequentiallyDiscreteSpace RatApex where
  eventually_eq_of_tendsto u x hu := by
    by_contra h
    rw [not_eventually] at h
    obtain ⟨φ, hφ, hne⟩ := extraction_of_frequently_atTop h
    have hv := hu.comp hφ.tendsto_atTop
    have hev : ∀ᶠ n in atTop, ∃ r, (u ∘ φ) n = e r := by
      rcases eq_p_or_exists x with rfl | ⟨q, rfl⟩
      · exact Eventually.of_forall fun n ↦ (eq_p_or_exists _).resolve_left (hne n)
      · have hO : IsOpen (range e) := by
          refine ⟨fun q _ ↦ ⟨1, one_pos, ∅, isSmallRat_empty, notMem_empty _,
            fun r _ _ ↦ ⟨r, rfl⟩⟩, fun ⟨r, hr⟩ ↦ (e_ne_p r hr).elim⟩
        filter_upwards [hv.eventually (hO.mem_nhds ⟨q, rfl⟩)] with n ⟨r, hr⟩
        exact ⟨r, hr.symm⟩
    obtain ⟨N, hN⟩ := eventually_atTop.1 hev
    exact not_tendsto ((tendsto_add_atTop_iff_nat N).2 hv) (fun n ↦ hN _ (by omega))
      fun n ↦ hne _

theorem dense_range_e : Dense (range e) := by
  intro w
  rcases eq_p_or_exists w with rfl | ⟨q, rfl⟩
  · rw [mem_closure_iff]
    intro O hO hpO
    obtain ⟨F, hF, hFO⟩ := hO.2 hpO
    obtain ⟨r, -, hr⟩ := hF.exists_near_notMem 0 one_pos
    exact ⟨e r, hFO r hr, r, rfl⟩
  · exact subset_closure ⟨q, rfl⟩

theorem not_countableDenseHomogeneousSpace : ¬ CountableDenseHomogeneousSpace RatApex := by
  intro h
  have : Countable RatApex := inferInstanceAs (Countable (Option ℚ))
  obtain ⟨φ, hφ⟩ := h.out univ (range e) countable_univ dense_univ (countable_range e)
    dense_range_e
  rw [image_univ, φ.surjective.range_eq] at hφ
  obtain ⟨r, hr⟩ : p ∈ range e := hφ ▸ mem_univ p
  exact e_ne_p r hr

end RatApex

end TopologyByExample
