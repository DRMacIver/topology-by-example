/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.Obs2
public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.Itinerary

/-!
# Observables on the punctured fibre, part 3: an aperiodic symbolic system

The itinerary space `ItinSpace gE obs` of the observable `obs` along the restricted base map `gE`
is a compact metrizable space, carrying the shift `itinShift gE obs` and the itinerary map
`itinMap` from `E'`, which intertwines `gE` with the shift. The main result is that the shift has
no periodic points on the itinerary space (`itinShift_iterate_ne`).

Proof. Let `κ` be a limit of itineraries of points `y i` and suppose it is `k`-periodic. If, for
every time `m`, the points `gE^[m] (y i)` are eventually in `R⁻`, then the bits of `κ` have the
window sums of a mechanical word of irrational slope `α`, which no periodic word has. Otherwise,
for some time `m`, the points `z i = gE^[m] (y i)` are frequently in `R⁺`, and we restrict to
those indices. If the witness prime takes some value `p` frequently, the E-parts of the shifted
limit form the orbit of a periodic point `η` of the base map, so `η = e`; but the level-`p`
coordinates of the renormalised points `z i` stay at least `2 / N p`, a closed condition that `e`
violates. If every prime is eventually avoided, the slopes of the mechanical bits along the orbits
of the `z i` converge to `α`, and the bits of the shifted limit again have the window sums of
slope `α`.

The construction and the argument are the agents' own and are not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Real Filter Topology TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### Nonemptiness -/

/-- The folds of positive degree are surjective. -/
theorem gfold_surjective {n : ℕ} (hn : 0 < n) : Function.Surjective (gfold n) := by
  intro s
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  refine ⟨⟨(s : ℝ) / n, div_nonneg s.property.1 hn'.le, ?_⟩, ?_⟩
  · rw [div_le_one hn']
    exact s.property.2.trans (by exact_mod_cast hn)
  · apply Subtype.ext
    rw [coe_gfold]
    change fold ((n : ℝ) * ((s : ℝ) / n)) = s
    rw [mul_div_cancel₀ _ hn'.ne']
    exact fold_of_mem s.property

/-- The punctured fibre is nonempty. -/
instance : Nonempty E' := by
  obtain ⟨x, hx⟩ := surjective_projection (X := fun _ : ℕ ↦ unitInterval) (f := bond)
    (fun n ↦ (gfold_surjective (deg_pos n) : Function.Surjective (bond n))) 1 1
  have hx1 : x.val 1 = 1 := hx
  refine ⟨⟨x, ?_, ?_⟩⟩
  · have h := congrArg Subtype.val (x.property 0)
    simp only [bond, coe_gfold, hx1] at h
    change (x.val 0 : ℝ) = 0
    rw [← h]
    simpa using fold_natCast_mul_intCast_of_even (even_deg 0) 1
  · intro h
    have := congrArg (fun y : Base ↦ (y.val 1 : ℝ)) h
    simp only [hx1] at this
    change (1 : ℝ) = 0 at this
    norm_num at this

/-! ### The itinerary space -/

/-- The itinerary space of the observable is nonempty. -/
instance : Nonempty (ItinSpace gE obs) :=
  ⟨itinMap gE.continuous continuous_obs (Classical.arbitrary E')⟩

/-- The itinerary space of the observable is compact. -/
instance compactSpace_itinSpace : CompactSpace (ItinSpace gE obs) := inferInstance

/-- The itinerary space of the observable is Hausdorff. -/
instance t2Space_itinSpace : T2Space (ItinSpace gE obs) := inferInstance

/-- The itinerary space of the observable is metrizable. -/
instance metrizableSpace_itinSpace : TopologicalSpace.MetrizableSpace (ItinSpace gE obs) :=
  inferInstance

/-- The E-parts of the points of the itinerary space lie in `E`. -/
theorem fst_mem_E (κ : ItinSpace gE obs) (t : ℕ) : (κ.val t).fst ∈ E := by
  have hS : IsClosed {κ : ℕ → Base × Bool | ∀ t, (κ t).fst ∈ E} := by
    simp only [Set.ofPred_forall]
    exact isClosed_iInter fun t ↦
      isClosed_E.preimage (continuous_fst.comp (continuous_apply t))
  have hsub : ItinSpace gE obs ⊆ {κ : ℕ → Base × Bool | ∀ t, (κ t).fst ∈ E} := by
    refine closure_minimal ?_ hS
    rintro _ ⟨y, rfl⟩ t
    exact obsE_mem_E _
  exact hsub κ.property t

/-- The iterates of the shift on the itinerary space. -/
theorem iterate_itinShift_val (k : ℕ) (κ : ItinSpace gE obs) (t : ℕ) :
    ((itinShift gE obs)^[k] κ).val t = κ.val (t + k) := by
  induction k generalizing κ with
  | zero => rfl
  | succ k ih =>
    rw [Function.iterate_succ_apply, ih, itinShift_val, shiftMap_apply, add_assoc]

/-! ### Aperiodicity -/

/-- **Aperiodicity.** The shift has no periodic points on the itinerary space of the
observable. -/
theorem itinShift_iterate_ne {k : ℕ} (hk : 0 < k) (κ : ItinSpace gE obs) :
    (itinShift gE obs)^[k] κ ≠ κ := by
  intro hper
  have hper' : ∀ t, κ.val (t + k) = κ.val t := fun t ↦ by
    rw [← iterate_itinShift_val, hper]
  obtain ⟨y, hy⟩ := mem_ItinSpace_iff_seq.mp κ.property
  have hcoord : ∀ t, Tendsto (fun i ↦ obs (gE^[t] (y i))) atTop (𝓝 (κ.val t)) :=
    tendsto_seq_iff.mp hy
  by_cases hA : ∀ m, ∀ᶠ i in atTop, IsRm (gE^[m] (y i)).val
  · -- case (a): exit times from `R⁻` tend to infinity
    refine not_periodic_of_windowSum irrational_alpha (fun t ↦ (κ.val t).snd) ?_ k hk
      fun t ↦ by rw [hper' t]
    intro L
    have hev : ∀ᶠ i in atTop, (∀ s ∈ Finset.range L, IsRm (gE^[s] (y i)).val) ∧
        ∀ t ∈ Finset.range L, (obs (gE^[t] (y i))).snd = (κ.val t).snd :=
      ((Finset.eventually_all _).mpr fun s _ ↦ hA s).and
        ((Finset.eventually_all _).mpr fun t _ ↦ eventually_snd_eq_of_tendsto hy t)
    obtain ⟨i, hi1, hi2⟩ := hev.exists
    have : windowSum (fun t ↦ (κ.val t).snd) 0 L =
        windowSum (fun t ↦ (obs (gE^[t] (y i))).snd) 0 L :=
      windowSum_congr fun t ht ↦ (hi2 _ (Finset.mem_range.mpr (by omega))).symm
    rw [this, windowSum_of_isRm (y i) fun s hs ↦ hi1 s (Finset.mem_range.mpr hs)]
    exact windowSum_mech_mem alpha_pos.le alpha_lt_one.le _ _
  · -- case (b): a time `m` with frequently `gE^[m] (y i) ∈ R⁺`
    push Not at hA
    obtain ⟨m, hm⟩ := hA
    set z : ℕ → E' := fun i ↦ gE^[m] (y i)
    set l := atTop ⊓ 𝓟 {i | ¬ IsRm (z i).val}
    have hl : l.NeBot := frequently_iff_neBot.mp hm
    have hz : ∀ᶠ i in l, ¬ IsRm (z i).val := mem_inf_of_right (mem_principal_self _)
    set κ' : ℕ → Base × Bool := fun t ↦ κ.val (t + m)
    have hκ' : ∀ t, κ' (t + k) = κ' t := fun t ↦ by
      simp only [κ']
      rw [show t + k + m = t + m + k by ring, hper']
    have hconv : ∀ t, Tendsto (fun i ↦ obs (gE^[t] (z i))) l (𝓝 (κ' t)) := fun t ↦ by
      have := (hcoord (t + m)).mono_left (inf_le_left : l ≤ atTop)
      simpa only [z, κ', Function.iterate_add_apply] using this
    set P : ℕ → ℕ := fun i ↦ wit (deg (depth (z i).val) / 2) (jIdx (z i).val)
    by_cases hB : ∃ p, ∃ᶠ i in l, P i = p
    · -- (b1): the witness prime is frequently constant
      obtain ⟨p, hp⟩ := hB
      set l' := l ⊓ 𝓟 {i | P i = p}
      have hl' : l'.NeBot := frequently_iff_neBot.mp hp
      have hP : ∀ᶠ i in l', P i = p := mem_inf_of_right (mem_principal_self _)
      have hz' : ∀ᶠ i in l', ¬ IsRm (z i).val := hz.filter_mono inf_le_left
      have hconv' : ∀ t, Tendsto (fun i ↦ obs (gE^[t] (z i))) l' (𝓝 (κ' t)) :=
        fun t ↦ (hconv t).mono_left inf_le_left
      set θ : ℕ → Base := fun i ↦ theta (depth (z i).val) (z i).val
      have hE : ∀ t, ∀ᶠ i in l', (obs (gE^[t] (z i))).fst = gmap^[t] (θ i) := fun t ↦ by
        filter_upwards [hz'] with i hi
        rw [obs_iterate_of_not_isRm (z i) hi t]
      set η := (κ' 0).fst
      have hθ : Tendsto θ l' (𝓝 η) := by
        have := (continuous_fst.tendsto _).comp (hconv' 0)
        refine this.congr' ?_
        filter_upwards [hE 0] with i hi
        simpa using hi
      have hη : ∀ t, (κ' t).fst = gmap^[t] η := fun t ↦ by
        have h1 := (continuous_fst.tendsto _).comp (hconv' t)
        have h2 := ((gmap.continuous.iterate t).tendsto η).comp hθ
        refine tendsto_nhds_unique h1 (h2.congr' ?_)
        filter_upwards [hE t] with i hi
        simp [hi]
      have hηe : η = e := by
        refine eq_e_of_iterate_gmap_eq hk ?_
        rw [← hη k]
        simp only [η, κ']
        rw [show k + m = 0 + m + k by ring, hper']
      have hge : ∀ᶠ i in l', 2 / (N p : ℝ) ≤ (θ i).val p := by
        filter_upwards [hP, hz'] with i hi1 hi2
        have := coord_theta_wit_ge (z i).property.1 (z i).property.2 hi2
        simp only [P] at hi1
        rwa [hi1] at this
      have hlim := ge_of_tendsto (((continuous_coord p).tendsto η).comp hθ) hge
      rw [hηe] at hlim
      change 2 / (N p : ℝ) ≤ 0 at hlim
      have : (0 : ℝ) < 2 / N p := by have := N_pos p; positivity
      linarith
    · -- (b2): every prime is eventually avoided, so the slopes converge to `α`
      push Not at hB
      have hc : Tendsto (fun i ↦ cOrd (P i)) l atTop := by
        refine tendsto_atTop.mpr fun C ↦ ?_
        have hav : ∀ᶠ i in l, ∀ p ∈ Finset.range (2 ^ C + 2), P i ≠ p :=
          (Finset.eventually_all _).mpr fun p _ ↦ by
            simpa [Filter.not_frequently] using hB p
        filter_upwards [hav, hz] with i hi1 hi2
        obtain ⟨hp, hpq, -⟩ := wit_spec_of_not_isRm (z i).property.1 (z i).property.2 hi2
        have hle : P i ≤ 2 ^ cOrd (P i) + 1 :=
          le_two_pow_cOrd_add_one hp (ne_two_of_dvd_deg_div_two hpq)
        by_contra hlt
        push Not at hlt
        have : 2 ^ cOrd (P i) ≤ 2 ^ C := Nat.pow_le_pow_right (by norm_num) hlt.le
        exact hi1 (P i) (Finset.mem_range.mpr (by omega)) rfl
      have hsl : Tendsto (fun i ↦ slope (cOrd (P i))) l (𝓝 alpha) := tendsto_slope.comp hc
      let bs : ℕ → ℕ → Bool := fun i ↦ if jIdx (z i).val = deg (depth (z i).val) / 2 then
        mech 0 (slope (cOrd (P i))) else (fun t ↦ (obs (gE^[t] (z i))).snd)
      have hbs : ∀ i L, (windowSum (bs i) 0 L : ℤ) = ⌊(L : ℝ) * slope (cOrd (P i))⌋ ∨
          (windowSum (bs i) 0 L : ℤ) = ⌊(L : ℝ) * slope (cOrd (P i))⌋ + 1 := by
        intro i L
        by_cases hi : jIdx (z i).val = deg (depth (z i).val) / 2
        · simp only [bs, hi, ↓reduceIte]
          exact windowSum_mech_mem (slope_nonneg _) (slope_le_one _) 0 L
        · simp only [bs, hi, ↓reduceIte]
          exact windowSum_of_not_isRm (z i) hi L
      have hbconv : ∀ t, ∀ᶠ i in l, bs i t = (κ' t).snd := fun t ↦ by
        filter_upwards [hz, eventually_snd_eq_of_tendsto (tendsto_seq_iff.mpr hconv) t]
          with i hi1 hi2
        have hi1' : ¬ jIdx (z i).val = deg (depth (z i).val) / 2 := hi1
        simp only [bs, hi1', ↓reduceIte]
        exact hi2
      refine not_periodic_of_windowSum irrational_alpha (fun t ↦ (κ' t).snd)
        (windowSum_limit irrational_alpha hsl hbconv hbs) k hk fun t ↦ by rw [hκ' t]

end TopologyByExample.TreeLike.PeriodicPointFree
