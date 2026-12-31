/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Masks.Strategies
import Mathlib.Topology.Ultrafilter

/-!
# Detecting an infinite set of coordinate vectors

A set outside the chosen ideal can be detected infinitely often by one
character respecting all the previously selected null sequences. Each
partial sum gains a nonzero value beyond the rows already used.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.Masks

open RowForms

private theorem bound (f : K →+ F) (hf : Continuous f) :
    ∃ b : ℕ, ∀ i : I, b ≤ i.1 → f (unit i.1 i.2) = 0 := by
  have hu : IsOpen {x | f x = 0} := (isOpen_discrete ({0} : Set F)).preimage hf
  obtain ⟨s, V, hv, hs⟩ := isOpen_pi_iff.mp hu 0 (map_zero _)
  obtain ⟨n, hn⟩ := (s.finite_toSet.image Prod.fst).bddAbove
  refine ⟨n + 1, fun i hi ↦ hs fun j hj ↦ ?_⟩
  have hne : j ≠ i := fun h ↦ hi.not_gt (Nat.lt_succ_of_le
    (hn ⟨j, hj, congrArg Prod.fst h⟩))
  rw [unit, Pi.single_eq_of_ne hne]
  exact (hv _ hj).2

theorem unit_null (r : ℕ) : Tendsto (unit r) atTop (𝓝 0) := by
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop i.2] with k hk
  change (0 : F) = unit r k i
  rw [unit, Pi.single_eq_of_ne (show i ≠ (r, k) from fun h ↦ hk.ne (congrArg Prod.snd h))]

private theorem detect_aux {J : Rule} {A : Set (ℕ → K)} {S : Set I} (ha : Suitable J A)
    (hc : A.Countable) (hs : ¬J.small S) :
    ∃ (f : ℕ → K →+ F) (i : ℕ → I), Function.Injective i ∧ (∀ n, i n ∈ S) ∧
      (∀ n, Continuous (f n)) ∧
      (∀ z ∈ A, ∀ᶠ n in atTop, ∀ k, f n (z k) = 0) ∧
      (∀ r, ∀ᶠ n in atTop, ∀ k, f n (unit r k) = 0) ∧
      (∀ n, f n (unit (i n).1 (i n).2) ≠ 0) ∧
      ∀ n m, n ≠ m → f n (unit (i m).1 (i m).2) = 0 := by
  classical
  obtain ⟨j, hj⟩ := hc.exists_injective_nat
  let B (n : ℕ) := Subtype.val '' (j ⁻¹' Iic n)
  have hb (n : ℕ) : (B n).Finite := ((finite_Iic n).preimage hj.injOn).image _
  let R (n : ℕ) (s : Iio n → (K →+ F) × I) (p : (K →+ F) × I) :=
    p.1 ∈ allowed (B n) n ∧ p.2 ∈ S ∧ p.1 (unit p.2.1 p.2.2) ≠ 0 ∧
    ∀ m, p.1 (unit (s m).2.1 (s m).2.2) = 0 ∧
      (Continuous (s m).1 → (s m).1 (unit p.2.1 p.2.2) = 0)
  have step (n) (s : Iio n → (K →+ F) × I) : ∃ p, R n s p := by
    have aux (m : Iio n) : ∃ b : ℕ, (s m).2.1 < b ∧
        (Continuous (s m).1 → ∀ i : I, b ≤ i.1 → (s m).1 (unit i.1 i.2) = 0) := by
      by_cases h : Continuous (s m).1
      · obtain ⟨b, hb⟩ := bound (s m).1 h
        exact ⟨max ((s m).2.1 + 1) b, Nat.lt_succ_self _ |>.trans_le (le_max_left _ _),
          fun _ i hi ↦ hb i ((le_max_right _ _).trans hi)⟩
      exact ⟨_, Nat.lt_succ_self _, fun h' ↦ (h h').elim⟩
    choose b hlt he using aux
    obtain ⟨p, hp⟩ := ((finite_range b).insert n).bddAbove
    have hn : n ≤ p := hp (mem_insert _ _)
    have hbp (m) : b m ≤ p := hp (mem_insert_of_mem _ (mem_range_self m))
    have hv := ha _ (image_subset_iff.mpr fun x _ ↦ x.property) (hb n) p 1
    obtain ⟨i, hi, h⟩ := not_subset.mp
      (show ¬S ⊆ bad (allowed (B n) p) 1 ∪ {i : I | i.1 < p} from
        fun h ↦ hs (J.mono (J.union hv (J.rows p)) h))
    have hpi : p ≤ i.1 := le_of_not_gt fun h' ↦ h (Or.inr h')
    have hu : Light 1 (unit i.1 i.2) := ⟨{i}, by simp,
      fun k hk ↦ Pi.single_eq_of_ne
        (show k ≠ i from fun e ↦ hk (e ▸ Finset.mem_singleton_self i)) _⟩
    have hx : ¬ Silent (allowed (B n) p) (unit i.1 i.2) :=
      fun hv ↦ h (Or.inl ⟨_, hu, hv,
        by simpa [unit] using (show (1 : F) ≠ 0 by decide)⟩)
    unfold Silent at hx
    push Not at hx
    obtain ⟨f, hf, hf'⟩ := hx
    exact ⟨(f, i), ⟨hf.1, fun k hk ↦ hf.2.1 k (hk.trans_le hn), hf.2.2⟩, hi, hf',
      fun m ↦ ⟨hf.2.1 _ ((hlt m).trans_le (hbp m)), fun h ↦ he m h i ((hbp m).trans hpi)⟩⟩
  obtain ⟨p, hp⟩ := select R step
  have hd (n m : ℕ) (h : n ≠ m) : (p n).1 (unit (p m).2.1 (p m).2.2) = 0 := by
    rcases lt_or_gt_of_ne h with h | h
    · exact ((hp m).2.2.2 ⟨n, h⟩).2 (hp n).1.1
    exact ((hp n).2.2.2 ⟨m, h⟩).1
  refine ⟨fun n ↦ (p n).1, fun n ↦ (p n).2, ?_, fun n ↦ (hp n).2.1,
    fun n ↦ (hp n).1.1, fun z hz ↦ ?_, fun r ↦ ?_, fun n ↦ (hp n).2.2.1, hd⟩
  · intro n m h
    change (p n).2 = (p m).2 at h
    exact by_contra fun hn ↦ (hp n).2.2.1 (by rw [h]; exact hd _ _ hn)
  · exact (eventually_ge_atTop (j ⟨z, hz⟩)).mono fun n hn ↦ (hp n).1.2.2 z ⟨⟨z, hz⟩, hn, rfl⟩
  exact (eventually_gt_atTop r).mono fun n hn k ↦ (hp n).1.2.1 (r, k) hn

/-- A character preserving the prescribed limits and detecting infinitely many
members of any given set of positions outside the ideal. -/
theorem detect {J : Rule} {A : Set (ℕ → K)} (ha : Suitable J A) (hc : A.Countable)
    (hz : ∀ z ∈ A, Tendsto z atTop (𝓝 0)) (S : Set I) :
    ∃ χ : K →+ F, (∀ z ∈ A, ∀ᶠ k in atTop, χ (z k) = 0) ∧
      (∀ r, ∀ᶠ k in atTop, χ (unit r k) = 0) ∧
      ({i ∈ S | χ (unit i.1 i.2) ≠ 0}.Finite → J.small S) := by
  classical
  by_cases hs : J.small S
  · exact ⟨0, fun _ _ ↦ Eventually.of_forall fun _ ↦ rfl,
      fun _ ↦ Eventually.of_forall fun _ ↦ rfl, fun _ ↦ hs⟩
  obtain ⟨f, i, hi, his, hf, hA, hr, hne, hd⟩ := detect_aux ha hc hs
  let p (n : ℕ) : K →+ F :=
    ⟨⟨fun x ↦ ∑ m ∈ Finset.range n, f m x, by simp⟩,
      fun x y ↦ by simp [Finset.sum_add_distrib]⟩
  have hp (n : ℕ) (x : K) : p n x = ∑ m ∈ Finset.range n, f m x := rfl
  obtain ⟨g, _, h⟩ := isCompact_univ.isCountablyCompact.seq_clusterPt
    (fun n : ℕ ↦ ⇑(p n)) (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨l, hl, hg⟩ := mapClusterPt_iff_ultrafilter.mp h
  have ht (x : K) : Tendsto (fun n ↦ p n x) l (𝓝 (g x)) := tendsto_pi_nhds.mp hg x
  have eq (x : K) (v : F) (h : ∀ᶠ n in atTop, p n x = v) : g x = v :=
    tendsto_nhds_unique (ht x)
      (tendsto_const_nhds.congr' ((h.filter_mono hl).mono fun _ he ↦ he.symm))
  let χ : K →+ F := ⟨⟨g, eq 0 0 (Eventually.of_forall fun n ↦ map_zero (p n))⟩,
    fun x y ↦ tendsto_nhds_unique (ht _) (((ht x).add (ht y)).congr'
      (Eventually.of_forall fun n ↦ (map_add (p n) x y).symm))⟩
  have vanish (z : ℕ → K) (ht : Tendsto z atTop (𝓝 0))
      (hv : ∀ᶠ n in atTop, ∀ k, f n (z k) = 0) : ∀ᶠ k in atTop, χ (z k) = 0 := by
    obtain ⟨n, hn⟩ := eventually_atTop.mp hv
    have h0 (m : ℕ) : ∀ᶠ k in atTop, f m (z k) = 0 := by
      have h := ((hf m).tendsto _).comp ht
      rw [map_zero] at h
      exact h.eventually ((isOpen_discrete ({0} : Set F)).mem_nhds rfl)
    filter_upwards [(eventually_all_finite (finite_Iio n)).mpr fun m _ ↦ h0 m] with k hk
    refine eq _ _ (Eventually.of_forall fun j ↦ ?_)
    rw [hp]
    exact Finset.sum_eq_zero fun m _ ↦ (lt_or_ge m n).elim (hk m) fun h ↦ hn m h k
  refine ⟨χ, fun z h ↦ vanish z (hz z h) (hA z h), fun r ↦ vanish _ (unit_null r) (hr r),
    fun h ↦ ?_⟩
  apply False.elim
  apply infinite_range_of_injective hi
  refine h.subset ?_
  rintro _ ⟨n, rfl⟩
  refine ⟨his n, fun h ↦ hne n ((eq _ _ ?_).symm.trans h)⟩
  filter_upwards [eventually_gt_atTop n] with m hm
  rw [hp, Finset.sum_eq_single_of_mem n (Finset.mem_range.mpr hm) (fun k _ hk ↦ hd k n hk)]

end TopologyByExample.OpenProblems.Resolved.Masks
