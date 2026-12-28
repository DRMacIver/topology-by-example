/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelBases
public import TopologyByExample.Theorems.GammaPairTower
public import TopologyByExample.Theorems.Consolidated.GammaSets

/-!
# Michael modifications of sparse towers

The interval argument of Orenshtein and Tsaban only needs ordinary open sets
near the finite supports. An open ω-cover of the modification itself can be
used throughout, even when the cover is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology Cardinal

namespace TopologyByExample.MichaelTower

open GammaPair MichaelModification SelectionPrinciples SparseTower

/-- The eventually zero sequences. -/
def core : Set Bits := variants (fun _ ↦ false)

open Classical in
/-- A subset of the natural numbers as a binary sequence. -/
def bits (s : Set ℕ) : Bits := fun i ↦ decide (i ∈ s)

open Classical in
theorem bits_apply (s : Set ℕ) (i : ℕ) : bits s i = true ↔ i ∈ s := by
  simp [bits]

theorem bits_injective : Injective bits := by
  intro s t h
  ext i
  rw [← bits_apply, ← bits_apply, h]

theorem bits_not_mem {s : Set ℕ} (h : s.Infinite) : bits s ∉ core := by
  intro hm
  obtain ⟨m, hm⟩ := eventually_atTop.mp hm
  obtain ⟨i, hi, hmi⟩ := h.exists_gt m
  exact Bool.false_ne_true ((hm i hmi.le).symm.trans ((bits_apply s i).mpr hi))

variable {ι : Type} (x : ι → Set ℕ)

/-- Retain the ordinary neighbourhoods just at the finite supports. -/
abbrev Tower := Space core (range (bits ∘ x))

/-- A finite support in the tower space. -/
def retained (p : core) : Tower x := keep _ p

/-- A point from the tower. -/
def spike (i : ι) : Tower x := point (bits (x i)) (.inr (mem_range_self i))

theorem out_spike (i : ι) : out (spike x i) = bits (x i) := rfl

/-- An initial segment of the space including the finite supports. -/
def segment [LinearOrder ι] (a : ι) : Set (Tower x) :=
  range (retained x) ∪ spike x '' Iio a

variable [LinearOrder ι] {x}

theorem segment_countable (hι : IsOmegaOneLike ι) (a : ι) : (segment x a).Countable := by
  have : Countable core := (variants_countable (fun _ ↦ false)).to_subtype
  exact (countable_range _).union ((hι.countable_Iio a).image _)

omit [LinearOrder ι] in
private theorem interval {𝒰 : Set (Set (Tower x))} (hu : 𝒰 ∈ omegaCovers (Tower x))
    {F : Set (Tower x)} (hf : F.Finite) (m : ℕ) :
    ∃ U ∈ 𝒰, F ⊆ U ∧ ∃ b > m, ∀ i, MissesInterval (x i) m b → spike x i ∈ U := by
  classical
  let A := prefixVariants (fun _ ↦ false) (m + 1)
  have hA : A.Finite := prefixVariants_finite _ _
  have hd : A ⊆ core := fun _ hy ↦ eventually_atTop.mpr ⟨m + 1, hy⟩
  have ht := hf.union (hA.preimage (injective_out (D := core) (L := range (bits ∘ x))).injOn)
  obtain ⟨U, hU, hs⟩ := hu.2.finite_subset ht.toFinset
  rw [ht.coe_toFinset] at hs
  have hsub : A ⊆ ordinary U := by
    intro y hy
    let p : Tower x := point y (Or.inl (hd hy))
    exact ordinary_mem (hu.1.isOpen U hU) (p := p) (hs (.inr hy)) (hd hy)
  obtain ⟨b, hb⟩ := controls_interval isOpen_interior hsub
  refine ⟨U, hU, subset_union_left.trans hs, max (m + 1) b, ?_, fun i hi ↦ ?_⟩
  · exact lt_of_lt_of_le (Nat.lt_succ_self m) (le_max_left _ _)
  apply mem_of_ordinary
  apply hb
  intro j hj hjb
  rw [out_spike]
  apply Bool.eq_false_iff.mpr
  exact fun h ↦ hi j ((bits_apply _ _).mp h) ⟨hj, hjb.trans_le (le_max_right _ _)⟩

private theorem later (hι : IsOmegaOneLike ι) (hx : IsSparseTower x)
    {𝒰 : Set (Set (Tower x))} (hu : 𝒰 ∈ omegaCovers (Tower x)) (a : ι) :
    ∃ b > a, ∀ k (F : Set (Tower x)), F.Finite → F ⊆ segment x a →
      ∃ U ∈ 𝒰, F ⊆ U ∧ ∀ i, (∀ t ≥ k, t ∈ x i → t ∈ x b) → spike x i ∈ U := by
  obtain ⟨E, hf, -, he⟩ := exhaustion (segment_countable (x := x) hι a)
  choose U hU hs r hr hc using fun m ↦ interval hu (hf m) m
  let m (n : ℕ) := r^[n] 0
  have hsucc (n : ℕ) : m (n + 1) = r (m n) := iterate_succ_apply' _ _ _
  have hm : StrictMono m := strictMono_nat_of_lt_succ fun n ↦ hsucc n ▸ hr _
  obtain ⟨b, hab, hb⟩ := hx.exists_sparse a m hm
  refine ⟨b, hab, fun k F hF hFa ↦ ?_⟩
  have ht : ∀ᶠ n in atTop, k ≤ m n ∧ F ⊆ E (m n) :=
    hm.tendsto_atTop.eventually ((eventually_ge_atTop k).and
      ((eventually_all_finite hF).mpr fun y hy ↦ he _ (hFa hy)))
  obtain ⟨N, hN⟩ := eventually_atTop.mp ht
  obtain ⟨n, hn, hlt⟩ := hb.exists_gt N
  obtain ⟨hmn, hE⟩ := hN n hlt.le
  refine ⟨_, hU (m n), hE.trans (hs _), fun i hi ↦ hc (m n) i ?_⟩
  rw [← hsucc]
  exact fun t hti ht ↦ hn t (hi t (hmn.trans ht.1.le) hti) ht
/-- Michael modification at the infinite members of a sparse tower
preserves the γ-property of the tower with its finite supports. -/
theorem gamma [WellFoundedLT ι] (hι : IsOmegaOneLike ι) (hx : IsSparseTower x) :
    OmegaGamma (Tower x) := by
  classical
  intro 𝒰 hu
  choose f hlt hf using later hι hx hu
  obtain ⟨a, -⟩ := hι.exists_gt ∅ countable_empty
  let u (k : ℕ) := f^[k] a
  have hs (k : ℕ) : u (k + 1) = f (u k) := iterate_succ_apply' _ _ _
  have hm : StrictMono u := strictMono_nat_of_lt_succ fun k ↦ by rw [hs]; exact hlt _
  let B : Set ι := {i | ∀ k, u k ≤ i}
  have hB : B.Nonempty := by
    obtain ⟨b, hb⟩ := hι.exists_gt (range u) (countable_range u)
    exact ⟨b, fun k ↦ (hb _ (mem_range_self _)).le⟩
  let b := wellFounded_lt.min B hB
  have hb : ∀ k, u k ≤ b := wellFounded_lt.min_mem B hB
  have hmin (i : ι) (hi : i ∈ B) : b ≤ i := not_lt.mp fun h ↦
    wellFounded_lt.not_lt_min B hi h
  obtain ⟨E, hE, -, he⟩ := exhaustion (segment_countable (x := x) hι b)
  have hchoose (k : ℕ) : ∃ U ∈ 𝒰, E k ∩ segment x (u k) ⊆ U ∧
      ∀ i, (∀ t ≥ k, t ∈ x i → t ∈ x b) → spike x i ∈ U := by
    obtain ⟨N, hN⟩ := (hx.almostSubset_of_le (hb (k + 1))).bddAbove
    obtain ⟨U, hU, hF, hc⟩ := hf (u k) (max k (N + 1)) _ ((hE k).inter_of_left _)
      inter_subset_right
    refine ⟨U, hU, hF, fun i hi ↦ hc i fun t ht hti ↦ ?_⟩
    rw [← hs]
    obtain ⟨hkt, hNt⟩ := max_le_iff.mp ht
    exact by_contra fun h ↦ (Nat.not_succ_le_self N) (hNt.trans (hN ⟨hi t hkt hti, h⟩))
  choose U hU hsmall hlarge using hchoose
  refine ⟨range U, range_subset_iff.mpr hU, range_mem_gammaCovers_of_eventually U
    (fun k ↦ hu.1.isOpen _ (hU k)) (fun k h ↦ hu.1.not_univ (h ▸ hU k)) fun p ↦ ?_⟩
  rcases mem p with hp | ⟨i, hi⟩
  · have hr : p ∈ range (retained x) := ⟨⟨out p, hp⟩, rfl⟩
    filter_upwards [he p (.inl hr)] with k hk using hsmall k ⟨hk, .inl hr⟩
  have : p = spike x i := injective_out hi.symm
  subst p
  by_cases hiB : i ∈ B
  · obtain ⟨N, hN⟩ := (hx.almostSubset_of_le (hmin i hiB)).bddAbove
    filter_upwards [eventually_gt_atTop N] with k hk
    exact hlarge k i fun t ht hti ↦ by_contra fun h ↦ (hk.trans_le ht).not_ge (hN ⟨hti, h⟩)
  change ¬∀ k, u k ≤ i at hiB
  obtain ⟨j, hj⟩ := not_forall.mp hiB
  have hji := lt_of_not_ge hj
  filter_upwards [he (spike x i) (.inr ⟨i, hji.trans_le (hb j), rfl⟩),
    eventually_ge_atTop j] with k hk hjk
  exact hsmall k ⟨hk, .inr ⟨i, hji.trans_le (hm.monotone hjk), rfl⟩⟩

end TopologyByExample.MichaelTower
