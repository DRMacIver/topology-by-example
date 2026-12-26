/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Squeeze
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import all TopologyByExample.Theorems.DendriteContraction
import all TopologyByExample.Theorems.TinyBundle053
import Mathlib.Tactic

/-!
# Finite fans in dendrites

A fan at a point `a` consists of finitely many legs, which are embedded half lines with end point
`a` and have no other common points (`IsFan`). In a dendrite the union of finitely many arcs which
start at `a` coincides near `a` with a fan, and the number of the legs is at least the number of
pairwise different directions of the arcs (`exists_fan`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X : Type} [TopologicalSpace X] {k : ℕ}

/-- The maps `ℓ i`, restricted to the half line, are the legs of a fan with centre `a`. -/
public structure IsFan (ℓ : Fin k → ℝ → X) (a : X) : Prop where
  /-- The legs are continuous. -/
  continuous : ∀ i, Continuous (ℓ i)
  /-- The legs start at the centre. -/
  zero : ∀ i, ℓ i 0 = a
  /-- The legs are embedded and have only the centre in common. -/
  inj : ∀ i j s t, 0 ≤ s → 0 ≤ t → ℓ i s = ℓ j t → s = t ∧ (i = j ∨ s = 0)
  /-- Points near the centre have small parameters. -/
  near : ∀ ε > 0, ∀ᶠ x in 𝓝 a, ∀ i t, 0 ≤ t → ℓ i t = x → t < ε

/-- The union of the legs of a fan. -/
@[expose] public def legs (ℓ : Fin k → ℝ → X) : Set X := {x | ∃ i t, 0 ≤ t ∧ ℓ i t = x}

/-- The set of the end points of the arcs with pairwise different directions at `a`. -/
@[expose] public def Spread (a : X) (R : Set X) : Prop :=
  ∀ x ∈ R, ∀ y ∈ R, x ≠ y → arcHull a x ∩ arcHull a y = {a}

/-- Near `a`, two arcs which start at `a` in the same direction coincide. -/
public theorem eventually_mem_arcHull (hX : DendriteSpace X) {a c e : X} (hc : c ∈ arcHull a e)
    (hca : c ≠ a) : ∀ᶠ x in 𝓝 a, x ∈ arcHull a e → x ∈ arcHull a c := by
  have := hX.1
  have := hX.2.1
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  have hn := hX.2.2.2.2
  let := metrizableSpaceMetric X
  by_cases hea : a = e
  · subst hea
    rw [arcHull_self] at hc
    exact absurd hc hca
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path a e hea
  have h1 := range_eq_arcHull hn p hp
  rw [← h1] at hc
  obtain ⟨t, rfl⟩ := hc
  have h2 : IsClosed (p '' Icc t 1) := (isCompact_Icc.image p.continuous).isClosed
  have h3 : a ∉ p '' Icc t 1 := by
    rintro ⟨s, hs, hsa⟩
    have h4 : s = 0 := hp (hsa.trans p.source.symm)
    have h5 : t = 0 := le_antisymm (h4 ▸ hs.1) bot_le
    exact hca (by rw [h5, p.source])
  filter_upwards [h2.isOpen_compl.mem_nhds h3] with x hx hxe
  rw [← h1] at hxe
  obtain ⟨s, rfl⟩ := hxe
  rw [arcHull_prefix_of_injective_path hn p hp t]
  exact ⟨s, ⟨bot_le, (lt_of_not_ge fun h ↦ hx ⟨s, ⟨h, le_top⟩, rfl⟩).le⟩, rfl⟩

/-- The parameter of a leg. -/
noncomputable def param (c t : ℝ) : ℝ := c * (max t 0 / (1 + max t 0))

theorem continuous_param (c : ℝ) : Continuous (param c) := by
  have h1 : Continuous fun t : ℝ ↦ max t 0 := by fun_prop
  exact continuous_const.mul (h1.div (continuous_const.add h1) fun t ↦ by positivity)

theorem param_nonneg {c : ℝ} (hc : 0 < c) (t : ℝ) : 0 ≤ param c t := by
  unfold param
  positivity

theorem param_lt {c : ℝ} (hc : 0 < c) (t : ℝ) : param c t < c := by
  have h1 : max t 0 / (1 + max t 0) < 1 := (div_lt_one (by positivity)).2 (by linarith)
  unfold param
  nlinarith

theorem param_zero (c : ℝ) : param c 0 = 0 := by simp [param]

theorem param_lt_param {c : ℝ} (hc : 0 < c) {s t : ℝ} (hs : 0 ≤ s) (h : s < t) :
    param c s < param c t := by
  unfold param
  rw [max_eq_left hs, max_eq_left (hs.trans h.le)]
  refine mul_lt_mul_of_pos_left ?_ hc
  rw [div_lt_div_iff₀ (by linarith) (by linarith)]
  linarith

theorem exists_param {c s : ℝ} (hs : 0 ≤ s) (h : s < c) : ∃ t, 0 ≤ t ∧ param c t = s := by
  have h1 : 0 < c - s := sub_pos.2 h
  refine ⟨s / (c - s), div_nonneg hs h1.le, ?_⟩
  have hc : c ≠ 0 := by linarith
  unfold param
  rw [max_eq_left (div_nonneg hs h1.le)]
  field_simp
  ring

/-- The union of finitely many arcs with the end point `a` coincides near `a` with a fan. -/
public theorem exists_fan (hX : DendriteSpace X) {a : X} {E : Set X} (hE : E.Finite)
    {U : Set X} (hU : U ∈ 𝓝 a) : ∃ (k : ℕ) (ℓ : Fin k → ℝ → X), IsFan ℓ a ∧
      (∀ i t, ℓ i t ∈ U) ∧ (∀ᶠ x in 𝓝 a, ∀ e ∈ E, e ≠ a → x ∈ arcHull a e → x ∈ legs ℓ) ∧
      ∀ R ⊆ E, a ∉ R → Spread a R → R.ncard ≤ k := by
  classical
  have := hX.1
  have := hX.2.1
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  have hn := hX.2.2.2.2
  -- a largest set of directions
  let S : Set (Set X) := {R | R ⊆ E ∧ a ∉ R ∧ Spread a R}
  have hS : S.Finite := hE.finite_subsets.subset fun R hR ↦ hR.1
  obtain ⟨R, ⟨hRE, hRa, hRs⟩, hmax⟩ := hS.exists_maximalFor (f := Set.ncard) S
    ⟨∅, empty_subset _, notMem_empty _, fun x hx ↦ absurd hx (notMem_empty _)⟩
  have hRf := hE.subset hRE
  have hle : ∀ R' ∈ S, R'.ncard ≤ R.ncard := fun R' hR' ↦
    (le_total R'.ncard R.ncard).elim id fun h ↦ hmax hR' h
  have := hRf.to_subtype
  obtain ⟨e⟩ : Nonempty (Fin R.ncard ≃ R) :=
    ⟨(Finite.equivFinOfCardEq (Nat.card_coe_set_eq R)).symm⟩
  have hea : ∀ i, a ≠ e i := fun i h ↦ hRa (h ▸ (e i).property)
  choose p hp using fun i ↦
    InjectivelyPathConnectedSpace.exists_injective_path a (e i : X) (hea i)
  have hrange := fun i ↦ range_eq_arcHull hn (p i) (hp i)
  have hpU : ∀ᶠ t in 𝓝 (0 : ℝ), ∀ i, (p i).extend t ∈ U := eventually_all.2 fun i ↦
    (p i).continuous_extend.continuousAt.preimage_mem_nhds (by rwa [(p i).extend_zero])
  obtain ⟨δ, hδ, hδU⟩ := Metric.eventually_nhds_iff.1 hpU
  let c := min δ 1
  have hc : 0 < c := lt_min hδ one_pos
  have hmem : ∀ t, param c t ∈ Icc (0 : ℝ) 1 := fun t ↦
    ⟨param_nonneg hc t, (param_lt hc t).le.trans (min_le_right _ _)⟩
  let ℓ : Fin R.ncard → ℝ → X := fun i t ↦ (p i).extend (param c t)
  have hℓ : ∀ i t, ℓ i t = p i ⟨param c t, hmem t⟩ := fun i t ↦ (p i).extend_apply (hmem t)
  have hparam : ∀ s t, 0 ≤ s → 0 ≤ t → param c s = param c t → s = t := fun s t hs ht h ↦ by
    rcases lt_trichotomy s t with h1 | h1 | h1
    · exact absurd h (param_lt_param hc hs h1).ne
    · exact h1
    · exact absurd h (param_lt_param hc ht h1).ne'
  -- points near `a` have small parameters
  have hfar : ∀ r > 0, ∀ᶠ x in 𝓝 a, ∀ i (s : I), p i s = x → (s : ℝ) < r := fun r hr ↦ by
    refine eventually_all.2 fun i ↦ ?_
    have h2 : IsClosed (p i '' {s : I | r ≤ s}) :=
      ((isClosed_le continuous_const continuous_subtypeVal).isCompact.image
        (p i).continuous).isClosed
    have h3 : a ∉ p i '' {s : I | r ≤ s} := by
      rintro ⟨s, hs, hsa⟩
      have h4 : s = 0 := hp i (hsa.trans (p i).source.symm)
      rw [h4] at hs
      exact absurd hs (not_le.2 hr)
    filter_upwards [h2.isOpen_compl.mem_nhds h3] with x hx s hs
    exact lt_of_not_ge fun h ↦ hx ⟨s, h, hs⟩
  refine ⟨R.ncard, ℓ, ⟨fun i ↦ (p i).continuous_extend.comp (continuous_param c), fun i ↦ ?_,
    fun i j s t hs ht h ↦ ?_, fun ε hε ↦ ?_⟩, fun i t ↦ ?_, ?_, fun R' h1 h2 h3 ↦
      hle R' ⟨h1, h2, h3⟩⟩
  · change (p i).extend (param c 0) = a
    rw [param_zero, (p i).extend_zero]
  · by_cases hij : i = j
    · subst hij
      rw [hℓ, hℓ] at h
      exact ⟨hparam s t hs ht (congrArg Subtype.val (hp i h)), Or.inl rfl⟩
    · have h1 : ℓ i s ∈ arcHull a (e i) ∩ arcHull a (e j) := by
        rw [← hrange, ← hrange]
        exact ⟨hℓ i s ▸ mem_range_self _, h ▸ hℓ j t ▸ mem_range_self _⟩
      rw [hRs _ (e i).property _ (e j).property
        fun h ↦ hij (e.injective (Subtype.ext h))] at h1
      have h4 : ∀ i t, 0 ≤ t → ℓ i t = a → t = 0 := fun i t ht h ↦ by
        rw [hℓ] at h
        have h5 := congrArg Subtype.val (hp i (h.trans (p i).source.symm))
        exact hparam t 0 ht le_rfl (h5.trans (param_zero c).symm)
      have h5 := h4 i s hs h1
      have h6 := h4 j t ht (h.symm.trans h1)
      exact ⟨h5.trans h6.symm, Or.inr h5⟩
  · filter_upwards [hfar (param c ε) (by
      rw [← param_zero c]; exact param_lt_param hc le_rfl hε)] with x hx i t ht hxt
    rw [hℓ] at hxt
    have h1 := hx i _ hxt
    by_contra h2
    rcases (not_lt.1 h2).eq_or_lt with h3 | h3
    · subst h3
      exact lt_irrefl _ h1
    · exact lt_asymm h1 (param_lt_param hc hε.le h3)
  · refine hδU ?_ i
    rw [dist_zero_right, Real.norm_of_nonneg (param_nonneg hc t)]
    exact (param_lt hc t).trans_le (min_le_left _ _)
  · -- the arcs which do not belong to `R`
    have h1 : ∀ e' ∈ E, e' ≠ a → ∃ r ∈ R, ∃ c' ∈ arcHull a e' ∩ arcHull a r, c' ≠ a := by
      intro e' he' hea'
      by_cases hR : e' ∈ R
      · exact ⟨e', hR, e', ⟨right_mem_arcHull _ _, right_mem_arcHull _ _⟩, hea'⟩
      by_contra hcon
      push Not at hcon
      have h2 : ∀ r ∈ R, arcHull a e' ∩ arcHull a r = {a} := fun r hr ↦
        Subset.antisymm (fun x hx ↦ hcon r hr x hx)
          (singleton_subset_iff.2 ⟨left_mem_arcHull _ _, left_mem_arcHull _ _⟩)
      have h3 := hle (insert e' R) ⟨insert_subset he' hRE, fun h ↦
        (mem_insert_iff.1 h).elim (fun h ↦ hea' h.symm) hRa, by
          rintro x (rfl | hx) y (rfl | hy) hxy
          · exact absurd rfl hxy
          · exact h2 y hy
          · rw [inter_comm]
            exact h2 x hx
          · exact hRs x hx y hy hxy⟩
      rw [ncard_insert_of_notMem hR hRf] at h3
      omega
    have h2 : ∀ᶠ x in 𝓝 a, ∀ e' ∈ E, e' ≠ a → x ∈ arcHull a e' → ∃ r ∈ R, x ∈ arcHull a r := by
      refine (eventually_all_finite hE).2 fun e' he' ↦ ?_
      by_cases hea' : e' = a
      · exact Eventually.of_forall fun x h ↦ absurd hea' h
      · obtain ⟨r, hr, c', hc', hca⟩ := h1 e' he' hea'
        filter_upwards [eventually_mem_arcHull hX hc'.1 hca] with x hx _ hxe
        exact ⟨r, hr, arcHull_subset_arcHull hn (left_mem_arcHull _ _) hc'.2 (hx hxe)⟩
    filter_upwards [h2, hfar c hc] with x hx hxc e' he' hea' hxe
    obtain ⟨r, hr, hxr⟩ := hx e' he' hea' hxe
    obtain ⟨i, hi⟩ := e.surjective ⟨r, hr⟩
    have h3 : (e i : X) = r := congrArg Subtype.val hi
    rw [← h3, ← hrange i] at hxr
    obtain ⟨s, hs⟩ := hxr
    obtain ⟨t, ht, hts⟩ := exists_param (c := c) s.property.1 (hxc i s hs)
    refine ⟨i, t, ht, ?_⟩
    rw [hℓ, ← hs]
    exact congrArg (p i) (Subtype.ext hts)

/-- A fan with three legs is a simple triod. -/
public theorem IsFan.isVertex {ℓ : Fin k → ℝ → X} {a : X} (h : IsFan ℓ a) (hk : 3 ≤ k) :
    IsVertex a :=
  ⟨fun i s ↦ ℓ (Fin.castLE hk i) s, fun _ ↦ (h.continuous _).comp continuous_subtypeVal,
    fun _ s t hst ↦ Subtype.ext (h.inj _ _ _ _ s.property.1 t.property.1 hst).1,
    fun _ ↦ h.zero _, fun _ _ s t hst ↦
      ((h.inj _ _ _ _ s.property.1 t.property.1 hst).2).imp (fun h1 ↦ Fin.castLE_injective hk h1)
        fun h1 ↦ Subtype.ext h1⟩

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
