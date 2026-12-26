/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import Mathlib.Tactic
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.UniformSpace.CompactConvergence
import TopologyByExample.OpenProblems.Resolved.BoundedCover
import TopologyByExample.OpenProblems.Resolved.CubePair
import TopologyByExample.OpenProblems.Resolved.PointFilterSpace

/-!
# Spaces which are `at`-equivalent but not `u`-equivalent

Let `X` be the disjoint sum of the metric fan and a countable discrete space, and let `Y` be the
disjoint sum of a convergent sequence and a countable discrete space. There is a homeomorphism of
the product of lines indexed by `X` onto the one indexed by `Y` which maps the set of continuous
functions on `X` onto the set of continuous functions on `Y`. It is obtained from a homeomorphism
of the Hilbert cube. But the function spaces with the topology of pointwise convergence are not
uniformly homeomorphic: otherwise there would be a countable family of subsets of `X` on which all
continuous functions are bounded and which are cofinal for the compact subsets of `X`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.CoordinateHomeo

open CubeMatch CubeUnknot PointFilterSpace

/-- The filter which is defined by a function on the coordinates in `J`. -/
private abbrev fil (J : Set ℕ) (p : ℕ → ℕ) : Filter ℕ := comap p atTop ⊓ 𝓟 J

private theorem mem_fil {J : Set ℕ} {p : ℕ → ℕ} {U : Set ℕ} :
    U ∈ fil J p ↔ ∃ n, ∀ j ∈ J, n ≤ p j → j ∈ U := by
  rw [mem_inf_principal, mem_comap]
  constructor
  · rintro ⟨t, ht, htU⟩
    obtain ⟨n, hn⟩ := mem_atTop_sets.1 ht
    exact ⟨n, fun j hj hnj ↦ htU (hn _ hnj) hj⟩
  · rintro ⟨n, hn⟩
    exact ⟨Ici n, Ici_mem_atTop n, fun j hj hjJ ↦ hn j hjJ hj⟩

private theorem fil_le (J : Set ℕ) (p : ℕ → ℕ) : fil J p ≤ cofinite := by
  refine le_cofinite_iff_compl_singleton_mem.2 fun j ↦ mem_fil.2 ⟨p j + 1, fun i _ hi h ↦ ?_⟩
  have h : i = j := h
  subst h
  omega

private theorem mem_null_iff {J : Set ℕ} {p : ℕ → ℕ} {x : Cube} :
    x ∈ Null J p ↔ x ∈ Core ∧ Tendsto x (fil J p) (𝓝 mid) := by
  refine and_congr_right fun _ ↦ ?_
  rw [Metric.tendsto_nhds]
  have h (j : ℕ) : dist (x j) mid = |(x j : ℝ)| := by
    rw [Subtype.dist_eq, Real.dist_eq]
    simp [mid]
  simp only [h, Filter.Eventually, mem_fil, mem_ofPred_eq]
  constructor
  · intro h ε hε
    obtain ⟨n, hn⟩ := h (ε / 2) (half_pos hε)
    exact ⟨n, fun j hj hnj ↦ (hn j hj hnj).trans_lt (half_lt_self hε)⟩
  · intro h ε hε
    obtain ⟨n, hn⟩ := h ε hε
    exact ⟨n, fun j hj hnj ↦ (hn j hj hnj).le⟩

private theorem continuous_shift : Continuous fun t : ℝ ↦ add t mid :=
  continuous_add.comp (f := fun t : ℝ ↦ (t, mid)) (continuous_id.prodMk continuous_const)

private theorem tendsto_shift_iff {l : Filter ℕ} {x : ℕ → Seg} (hx : ∀ j, Inner (x j)) :
    Tendsto (fun j ↦ val (x j)) l (𝓝 0) ↔ Tendsto x l (𝓝 mid) := by
  constructor
  · intro h
    have h1 := (continuous_shift.tendsto 0).comp h
    rw [CubeMatch.add_zero] at h1
    exact h1.congr fun j ↦ add_val (hx j)
  · intro h
    have h1 : Continuous fun y : {y : Seg // Inner y} ↦ val y :=
      continuous_val continuous_subtypeVal fun y ↦ y.property
    have h2 : Tendsto (fun j ↦ (⟨x j, hx j⟩ : {y : Seg // Inner y})) l (𝓝 ⟨mid, inner_mid⟩) :=
      tendsto_subtype_rng.2 h
    have h3 : val mid = 0 := by
      have := val_add 0
      rwa [CubeMatch.add_zero] at this
    exact h3 ▸ (h1.tendsto ⟨mid, inner_mid⟩).comp h2

/-- The product of lines as a product of the real line and the core of the Hilbert cube. -/
private noncomputable def chart (l : Filter ℕ) : (Pt l → ℝ) ≃ₜ ℝ × Core where
  toFun f := (f infty, ⟨fun j ↦ add (f (pt j) - f infty) mid, fun _ ↦ inner_add inner_mid⟩)
  invFun q := fun x : Option ℕ ↦ x.elim q.1 fun j ↦ val (q.2.val j) + q.1
  left_inv f := funext fun x : Pt l ↦ by
    rcases PointFilterSpace.cases x with rfl | ⟨j, rfl⟩
    · rfl
    · change val (add (f (pt j) - f infty) mid) + f infty = f (pt j)
      rw [val_add, sub_add_cancel]
  right_inv q := by
    refine Prod.ext rfl (Subtype.ext (funext fun j ↦ ?_))
    change add (val (q.2.val j) + q.1 - q.1) mid = q.2.val j
    rw [add_sub_cancel_right, add_val (q.2.property j)]
  continuous_toFun := (continuous_apply _).prodMk (Continuous.subtype_mk (continuous_pi fun j ↦
    continuous_shift.comp ((continuous_apply (pt j)).sub (continuous_apply infty))) _)
  continuous_invFun := by
    refine continuous_pi fun x : Option ℕ ↦ ?_
    rcases x with _ | j
    · exact continuous_fst
    · exact (continuous_val ((continuous_apply j).comp (continuous_subtypeVal.comp
        continuous_snd)) fun q ↦ q.2.property j).add continuous_fst

private theorem continuous_iff_chart {J : Set ℕ} {p : ℕ → ℕ} {f : Pt (fil J p) → ℝ} :
    Continuous f ↔ (chart _ f).2.val ∈ Null J p := by
  rw [mem_null_iff, and_iff_right (chart _ f).2.property, continuous_iff,
    ← tendsto_shift_iff (chart _ f).2.property, ← tendsto_sub_nhds_zero_iff]
  have h (j : ℕ) : val ((chart _ f).2.val j) = f (pt j) - f infty := val_add _
  simp only [h]

private theorem at_equivalent {J : Set ℕ} {p p' : ℕ → ℕ} (hJ : Jᶜ.Infinite) (hp : Spread J p)
    (hp' : Spread J p') : TkachukCpVol4.AreATEquivalent (Pt (fil J p)) (Pt (fil J p')) := by
  obtain ⟨H, hH, hH'⟩ := exists_pair hJ hp hp'
  have hG : Core = H ⁻¹' Core := ext hH
  let e : Core ≃ₜ Core := H.sets hG
  let φ := (chart (fil J p)).trans
    (((Homeomorph.refl ℝ).prodCongr e).trans (chart (fil J p')).symm)
  have h1 (f : Pt (fil J p) → ℝ) : (chart _ (φ f)).2.val = H (chart _ f).2.val :=
    congrArg (fun q : ℝ × Core ↦ q.2.val) ((chart (fil J p')).apply_symm_apply _)
  have h2 (f : Pt (fil J p) → ℝ) : Continuous f ↔ Continuous (φ f) := by
    rw [continuous_iff_chart, continuous_iff_chart, h1]
    exact hH' _
  refine ⟨φ, Subset.antisymm ?_ fun g hg ↦ ⟨φ.symm g, (h2 _).2 ?_, φ.apply_symm_apply g⟩⟩
  · rintro _ ⟨f, hf, rfl⟩
    exact (h2 f).1 hf
  · rw [φ.apply_symm_apply]
    exact hg

private def evens : Set ℕ := {j | j % 2 = 0}

/-- The number of the leg of the fan. -/
private def leg (j : ℕ) : ℕ := (j / 2).unpair.1

private theorem leg_pair (a b : ℕ) : leg (2 * Nat.pair a b) = a := by
  rw [leg, Nat.mul_div_cancel_left _ two_pos, Nat.unpair_pair]

private theorem even_mem (k : ℕ) : 2 * k ∈ evens := Nat.mul_mod_right 2 k

private theorem infinite_odds : evensᶜ.Infinite :=
  (infinite_range_of_injective (f := fun k ↦ 2 * k + 1) fun a b h ↦ by
    have h : 2 * a + 1 = 2 * b + 1 := h
    omega).mono (by
      rintro _ ⟨k, rfl⟩ (h : (2 * k + 1) % 2 = 0)
      omega)

private theorem spread_leg : Spread evens leg := by
  refine ⟨range fun a ↦ 2 * Nat.pair a 0, ?_, infinite_range_of_injective fun a b h ↦ ?_,
    fun n ↦ ((finite_le_nat n).image fun a ↦ 2 * Nat.pair a 0).subset ?_⟩
  · rintro _ ⟨a, rfl⟩
    exact even_mem _
  · exact (Nat.pair_eq_pair.1 (Nat.eq_of_mul_eq_mul_left two_pos h)).1
  · rintro _ ⟨⟨a, rfl⟩, h⟩
    rw [leg_pair] at h
    exact ⟨a, h, rfl⟩

private theorem spread_id : Spread evens id :=
  ⟨evens, subset_rfl, (infinite_range_of_injective (f := fun k ↦ 2 * k) fun a b h ↦
    Nat.eq_of_mul_eq_mul_left two_pos h).mono (by
      rintro _ ⟨k, rfl⟩
      exact even_mem k), fun n ↦ (finite_le_nat n).subset fun _ h ↦ h.2⟩

private theorem tendsto_pt {J : Set ℕ} {p u : ℕ → ℕ} (hu : Tendsto (p ∘ u) atTop atTop)
    (huJ : ∀ n, u n ∈ J) : Tendsto (fun n ↦ (pt (u n) : Pt (fil J p))) atTop (𝓝 infty) :=
  tendsto_nhds.2 fun _ hU hx ↦ (tendsto_inf.2 ⟨tendsto_comap_iff.2 hu,
    tendsto_principal.2 (.of_forall huJ)⟩) (isOpen_iff.1 hU hx)

/-! ### The convergent sequence with a discrete summand -/

private theorem isOpen_pt {l : Filter ℕ} (j : ℕ) : IsOpen {(pt j : Pt l)} :=
  isOpen_of_notMem fun h ↦ pt_ne_infty j (mem_singleton_iff.1 h).symm

private theorem nhds_infty {l : Filter ℕ} : 𝓝 (infty : Pt l) = pure infty ⊔ map pt l := by
  ext U
  rw [mem_sup, mem_pure, mem_map, mem_nhds_iff]
  constructor
  · rintro ⟨V, hVU, hV, hx⟩
    exact ⟨hVU hx, mem_of_superset (isOpen_iff.1 hV hx) (preimage_mono hVU)⟩
  · exact fun h ↦ ⟨U, subset_rfl, isOpen_iff.2 fun _ ↦ h.2, h.1⟩

private instance (J : Set ℕ) (p : ℕ → ℕ) : FirstCountableTopology (Pt (fil J p)) := ⟨fun x ↦ by
  rcases PointFilterSpace.cases x with rfl | ⟨j, rfl⟩
  · rw [nhds_infty]
    infer_instance
  · rw [(isOpen_singleton_iff_nhds_eq_pure _).1 (isOpen_pt j)]
    infer_instance⟩

private instance (l : Filter ℕ) : Countable (Pt l) := inferInstanceAs (Countable (Option ℕ))

private instance : WeaklyLocallyCompactSpace (Pt (fil evens id)) := ⟨fun x ↦ by
  rcases PointFilterSpace.cases x with rfl | ⟨j, rfl⟩
  · have h1 := (tendsto_pt (J := evens) (p := id) (u := fun k ↦ 2 * k)
      (tendsto_atTop_mono (fun k ↦ (by omega : k ≤ 2 * k)) tendsto_id) even_mem)
    refine ⟨_, h1.isCompact_insert_range, (isOpen_iff.2 fun _ ↦ ?_).mem_nhds (mem_insert _ _)⟩
    refine mem_fil.2 ⟨0, fun j (hj : j % 2 = 0) _ ↦ .inr ⟨j / 2, ?_⟩⟩
    exact congrArg pt (by omega : 2 * (j / 2) = j)
  · exact ⟨_, isCompact_singleton, (isOpen_pt j).mem_nhds rfl⟩⟩

private theorem not_u_equivalent :
    ¬ TkachukCpVol4.AreUEquivalent (Pt (fil evens leg)) (Pt (fil evens id)) := by
  rintro ⟨e, -, he⟩
  have := t35Space (fil_le evens id)
  have : T2Space (Pt (fil evens id)) := inferInstance
  have : LocallyCompactSpace (Pt (fil evens id)) := inferInstance
  have : SecondCountableTopology (Pt (fil evens id)) := inferInstance
  have : SigmaCompactSpace (Pt (fil evens id)) := inferInstance
  let S (u : C(Pt (fil evens id), ℝ)) : C(Pt (fil evens leg), ℝ) :=
    ⟨(e.symm ⟨u, u.continuous⟩).val, (e.symm ⟨u, u.continuous⟩).property⟩
  obtain ⟨M, B, hM, hK, hB⟩ := BoundedCover.exists_cover (S := S) (fun x ε hε ↦ by
    obtain ⟨K, δ, hδ, h⟩ := he {x} ε hε
    exact ⟨K, δ, hδ, fun u v huv ↦ h ⟨u, u.continuous⟩ ⟨v, v.continuous⟩ huv x
      (Finset.mem_singleton_self x)⟩) fun f ↦ ⟨⟨(e ⟨f, f.continuous⟩).val,
        (e ⟨f, f.continuous⟩).property⟩, ContinuousMap.ext fun x ↦
          congrFun (congrArg Subtype.val (e.symm_apply_apply ⟨f, f.continuous⟩)) x⟩
  -- each set of the cover contains finitely many points of a leg
  have h1 (n : ℕ) : ∃ b, (pt (2 * Nat.pair n b) : Pt (fil evens leg)) ∉ B n := by
    classical
    by_contra! h
    let f : Pt (fil evens leg) → ℝ := fun x : Option ℕ ↦
      x.elim 0 fun j ↦ if j % 2 = 0 ∧ leg j = n then j * M (pt j) else 0
    have hf (j : ℕ) : f (pt j) = if j % 2 = 0 ∧ leg j = n then j * M (pt j) else 0 := rfl
    have hfc : Continuous f := by
      refine continuous_iff.2 (tendsto_const_nhds.congr' (mem_fil.2 ⟨n + 1, fun j _ hj ↦ ?_⟩))
      change (0 : ℝ) = f (pt j)
      rw [hf, ite_eq_right]
      rintro ⟨-, h⟩
      omega
    obtain ⟨c, hc⟩ := hB n ⟨f, hfc⟩
    have h2 := hc _ (h (c + 1))
    have h3 : f (pt (2 * Nat.pair n (c + 1))) =
        (2 * Nat.pair n (c + 1) : ℕ) * M (pt (2 * Nat.pair n (c + 1))) := by
      rw [hf, ite_eq_left ⟨even_mem _, leg_pair _ _⟩]
    have h4 := hM (pt (2 * Nat.pair n (c + 1)))
    have h5 : c + 1 ≤ 2 * Nat.pair n (c + 1) := by
      have := Nat.right_le_pair n (c + 1)
      omega
    have h5 : (c : ℝ) + 1 ≤ (2 * Nat.pair n (c + 1) : ℕ) := by exact_mod_cast h5
    change |f (pt (2 * Nat.pair n (c + 1)))| ≤ _ at h2
    rw [h3] at h2
    have h6 := (le_abs_self _).trans h2
    have h7 := le_of_mul_le_mul_right h6 (zero_lt_one.trans_le h4)
    linarith
  choose b hb using h1
  have h2 := (tendsto_pt (J := evens) (p := leg) (u := fun n ↦ 2 * Nat.pair n (b n))
    (tendsto_id.congr fun n ↦ (leg_pair n (b n)).symm) fun n ↦ even_mem _).isCompact_insert_range
  obtain ⟨n, hn⟩ := hK _ h2
  exact hb n (hn (.inr ⟨n, rfl⟩))

/-- **TBE-OP-2322**, negative answer. -/
theorem op2322 : ¬ TkachukCpVol4.ATEquivImpliesUEquiv := fun h ↦
  not_u_equivalent (h _ _ (t35Space (fil_le evens leg)) (t35Space (fil_le evens id))
    (at_equivalent infinite_odds spread_leg spread_id))

end TopologyByExample.OpenProblems.Resolved.CoordinateHomeo
