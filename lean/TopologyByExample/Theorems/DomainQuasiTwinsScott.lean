/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainQuasiTwinsCompact
import Mathlib.Tactic.Linarith

/-!
# Scott openness for tagged products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.QuasiTwins

variable {A : Set Label}

private theorem growth {b c : ℝ} (hb : 0 ≤ b) (h : b < c) :
    ∃ m : ℕ, ∀ i ≥ m, (i + 2) * cap i b ≤ cap i c := by
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.mpr h)
  refine ⟨m, fun i hi ↦ ?_⟩
  have hh : 1 < (c - b) * (i + 1 : ℝ) :=
    ((div_lt_iff₀ (by positivity)).mp hm).trans_le
      (mul_le_mul_of_nonneg_left (add_le_add_left (by exact_mod_cast hi) _) (sub_nonneg.mpr h.le))
  have hn : ⌊(i + 1 : ℝ) * b⌋₊ + 1 ≤ ⌊(i + 1 : ℝ) * c⌋₊ := by
    apply Nat.le_floor
    rw [Nat.cast_succ]
    linarith [Nat.floor_le (mul_nonneg (show 0 ≤ (i + 1 : ℝ) by positivity) hb)]
  unfold cap
  rw [mul_comm, ← pow_succ]
  exact Nat.pow_le_pow_right (by omega) hn

private theorem sparse {x : Space A} {r : ℕ → ℝ} (hr : ∀ n, x.t < r n)
    (v : ℕ → Space A) (hv : Tendsto v atTop (𝓝 x)) (m : ℕ → ℕ) :
    ∃ (u : ℕ → Space A) (c : Bool), Tendsto u atTop (𝓝 x) ∧
      (∀ j, u j ∈ range v) ∧ (∀ j, ∀ p ∈ (u j).R, p.2 = c) ∧
      (∀ j, (u j).t < r (j + 1)) ∧
      ∀ j i, (i < j ∨ ∃ n ≤ j, i < m n) → (u j).T i ⊆ x.T i := by
  choose col hc using fun j ↦ (v j).mono
  obtain ⟨c, hinf⟩ := Finite.exists_infinite_fiber col
  have hfreq : ∀ n : ℕ, ∃ k ≥ n, col k = c := by
    intro n
    by_contra! h
    exact (Set.infinite_coe_iff.mp hinf) ((finite_Iio n).subset fun k hk ↦
      lt_of_not_ge fun hkn ↦ h k hkn hk)
  have step (j : ℕ) : ∃ k ≥ j, col k = c ∧ (v k).t < r (j + 1) ∧
      ∀ i, (i < j ∨ ∃ n ≤ j, i < m n) → (v k).T i ⊆ x.T i := by
    let b := max j ((Finset.range (j + 1)).sup m)
    have hh : x ∈ N x (r (j + 1)) b ∅ := ⟨hr _, fun _ _ ↦ Finset.Subset.refl _, by simp⟩
    obtain ⟨a, ha⟩ := eventually_atTop.mp (hv.eventually ((isOpen_N _ _ _ _).mem_nhds hh))
    obtain ⟨k, hk, he⟩ := hfreq (max a j)
    have h := ha k ((le_max_left _ _).trans hk)
    refine ⟨k, (le_max_right _ _).trans hk, he, h.1, fun i hi ↦ h.2.1 i ?_⟩
    rcases hi with hi | ⟨n, hn, hi⟩
    · exact hi.trans_le (le_max_left _ _)
    · exact hi.trans_le ((Finset.le_sup (f := m)
        (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))).trans (le_max_right _ _))
  choose f hf he ht hT using step
  have hf' : Tendsto f atTop atTop :=
    tendsto_atTop_mono hf tendsto_id
  exact ⟨v ∘ f, c, hv.comp hf', fun _ ↦ mem_range_self _, fun j p hp ↦
    (hc _ p hp).trans (he j), ht, hT⟩

private def tail (x : Space A) (u : ℕ → Space A) (n i : ℕ) : Finset (Alphabet i) :=
  x.T i ∪ (Finset.Icc n i).biUnion fun j ↦ (u j).T i

private theorem mem_tail {x : Space A} {u : ℕ → Space A} {n j i : ℕ}
    (h : ∀ j i, i < j → (u j).T i ⊆ x.T i) (hj : n ≤ j) :
    (u j).T i ⊆ tail x u n i := by
  intro a ha
  rcases lt_or_ge i j with hi | hi
  · exact Finset.mem_union_left _ (h _ _ hi ha)
  · exact Finset.mem_union_right _
      (Finset.mem_biUnion.mpr ⟨j, Finset.mem_Icc.mpr ⟨hj, hi⟩, ha⟩)

private theorem tail_bound {x : Space A} {r : ℕ → ℝ} {u : ℕ → Space A} {m : ℕ → ℕ}
    (hr : ∀ n, x.t < r n) (ha : StrictAnti r)
    (hm : ∀ n i, m n ≤ i → (i + 2) * cap i (r (n + 1)) ≤ cap i (r n))
    (ht : ∀ j, (u j).t < r (j + 1))
    (hT : ∀ j i, (i < j ∨ ∃ n ≤ j, i < m n) → (u j).T i ⊆ x.T i)
    (n i : ℕ) : (tail x u n i).card ≤ cap i (r n) := by
  by_cases hi : i < m n
  · have hs : tail x u n i ⊆ x.T i := Finset.union_subset (Finset.Subset.refl _)
      (Finset.biUnion_subset.mpr fun j hj ↦ hT j i (.inr ⟨n, (Finset.mem_Icc.mp hj).1, hi⟩))
    exact (Finset.card_le_card hs).trans ((x.bound i).trans (cap_mono i (hr n).le))
  let b := cap i (r (n + 1))
  have hb : (x.T i).card ≤ b := (x.bound i).trans (cap_mono i (hr _).le)
  let S := Finset.Icc n i
  have hs (j) (hj : j ∈ S) : ((u j).T i).card ≤ b :=
    ((u j).bound i).trans (cap_mono i ((ht j).le.trans
      (ha.antitone (Nat.succ_le_succ (Finset.mem_Icc.mp hj).1))))
  have hc : S.card ≤ i + 1 := by simp [S, Nat.card_Icc]
  calc
    _ ≤ (x.T i).card + (S.biUnion fun j ↦ (u j).T i).card := Finset.card_union_le _ _
    _ ≤ b + S.card * b := Nat.add_le_add hb (Finset.card_biUnion_le.trans
      (Finset.sum_le_card_nsmul S (fun j ↦ ((u j).T i).card) b hs))
    _ ≤ b + (i + 1) * b := Nat.add_le_add_left (Nat.mul_le_mul_right b hc) _
    _ = (i + 2) * b := by rw [Nat.succ_mul (i + 1), add_comm]
    _ ≤ _ := hm n i (le_of_not_gt hi)

/-- An increasing sequence of admissible tail unions has every upper
bound above the given limit. It stays below terms of the original sequence. -/
private theorem chain {x : Space A} (v : ℕ → Space A) (hv : Tendsto v atTop (𝓝 x)) :
    ∃ w : ℕ → Space A, (∀ n j, n ≤ j → SpecLE (w n) (w j)) ∧
      (∀ z, (∀ n, SpecLE (w n) z) → SpecLE x z) ∧ ∀ n, ∃ j, SpecLE (w n) (v j) := by
  obtain ⟨r, ha, hr, hc⟩ := exists_seq_strictAnti_tendsto' x.high
  choose m hm using fun n ↦ growth (x.low.trans (hr (n + 1)).1.le) (ha (Nat.lt_succ_self n))
  obtain ⟨u, c, hu, hvu, hmono, ht, hT⟩ := sparse (fun n ↦ (hr n).1) v hv m
  let R (n : ℕ) : Set (A × Bool) := {p | ∃ j ≥ n, p ∈ (u j).R}
  have htail (n j i) (hj : n ≤ j) : (u j).T i ⊆ tail x u n i :=
    mem_tail (fun j i h ↦ hT j i (.inl h)) hj
  let w (n : ℕ) : Space A := {
    t := r n
    T := tail x u n
    R := R n
    low := x.low.trans (hr n).1.le
    high := (hr n).2
    nonempty := fun i ↦ ((u n).nonempty i).mono (htail n n i le_rfl)
    bound := tail_bound (fun n ↦ (hr n).1) ha hm ht hT n
    fits := by
      rintro p ⟨j, hj, hp⟩ i
      exact htail _ _ i hj ((u j).fits p hp i)
    mono := ⟨c, by
      rintro p ⟨j, _, hp⟩
      exact hmono j p hp⟩
  }
  refine ⟨w, fun n j h ↦ spec.mpr ⟨ha.antitone h, fun i a hx ↦ ?_, ?_⟩,
    fun z hz ↦ spec.mpr ⟨?_, fun i ↦ ?_, fun p hp ↦ ?_⟩, fun n ↦ ?_⟩
  · rcases Finset.mem_union.mp hx with h' | h'
    · exact Finset.mem_union_left _ h'
    obtain ⟨k, hk, hm'⟩ := Finset.mem_biUnion.mp h'
    exact htail _ _ i (h.trans (Finset.mem_Icc.mp hk).1) hm'
  · rintro _ ⟨k, hk, h'⟩
    exact ⟨k, h.trans hk, h'⟩
  · exact le_of_tendsto_of_tendsto tendsto_const_nhds hc
      (Eventually.of_forall fun n ↦ (spec.mp (hz n)).1)
  · intro a h
    have hh : a ∈ tail x u (i + 1) i := (spec.mp (hz (i + 1))).2.1 i h
    simpa [tail] using hh
  · by_contra h
    have hnot : ∀ᶠ j in atTop, p ∉ (u j).R :=
      hu.eventually ((isOpen_omit p).mem_nhds h)
    obtain ⟨n, hn⟩ := eventually_atTop.mp hnot
    obtain ⟨j, hj, he⟩ := (spec.mp (hz n)).2.2 hp
    exact hn j hj he
  · obtain ⟨j, hj⟩ := hvu n
    refine ⟨j, ?_⟩
    rw [hj]
    exact spec.mpr ⟨((ht n).trans (ha (Nat.lt_succ_self n))).le,
      fun i ↦ htail n n i le_rfl, fun p hp ↦ ⟨n, le_rfl, hp⟩⟩

/-- The topology is the Scott topology. A failure of openness would
give a convergent sequence of counterexamples, then a directed family
of counterexamples with its supremum in the Scott-open set. -/
theorem scott (h : Thin A) : ScottTopologySpace (Space A) where
  isOpen_iff_isScottOpenSpec U := by
    have := firstCountable h
    have := t0Space (A := A)
    constructor
    · intro ho
      refine ⟨IsOpen.isSaturated ho, fun D hn hd z hz hm ↦ ?_⟩
      obtain ⟨y, hy, hc⟩ := dSpace.exists_lub_and_mem_closure D hn hd
      obtain rfl := hz.eq hy
      obtain ⟨d, hu, hd'⟩ := mem_closure_iff.mp hc U ho hm
      exact ⟨d, hd', hu⟩
    · rintro ⟨hs, hd⟩
      refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
      by_contra hn
      have hc : x ∈ closure Uᶜ := by
        rwa [closure_compl, mem_compl_iff, mem_interior_iff_mem_nhds]
      obtain ⟨v, hv, hv'⟩ := mem_closure_iff_seq_limit.mp hc
      obtain ⟨w, hw, hu, hs'⟩ := chain v hv'
      have hdir : DirectedOn SpecLE (range w) := directedOn_range.mpr fun i j ↦
        ⟨max i j, hw _ _ (le_max_left _ _), hw _ _ (le_max_right _ _)⟩
      obtain ⟨z, hz, _⟩ := dSpace.exists_lub_and_mem_closure _ (range_nonempty w) hdir
      have hzy := hu z (fun n ↦ hz.1 _ (mem_range_self n))
      obtain ⟨_, ⟨i, rfl⟩, hm⟩ := hd _ (range_nonempty w) hdir z hz
        (isSaturated_iff_forall_specLE.mp hs _ hx _ hzy)
      obtain ⟨j, hj⟩ := hs' i
      exact hv j (isSaturated_iff_forall_specLE.mp hs _ hm _ hj)

end TopologyByExample.QuasiTwins
