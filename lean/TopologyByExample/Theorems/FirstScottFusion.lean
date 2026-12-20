/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottRanks
public import TopologyByExample.Theorems.LeafBundle008

/-!
# Choosing finite chains with directed sets of limits

Starting with the countable ranks of He and Zhang (arXiv:2610.17759, Theorem 4.13),
choose one finite chain per stage. For each of its terms, arrange that the rest
of its column stays above the term or outside a neighbourhood of it. The choices
can be made while retaining arbitrarily high countable ranks. This replaces the
use of a countable basis for the whole space by one at each chosen term.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FirstScott

open SecondScott

variable {X : Type*} [TopologicalSpace X]

private theorem cofinal_colour {C : Type} [Countable C] (f : OmegaOne → C) :
    ∃ c, ∀ a, ∃ b ≥ a, f b = c := by
  by_contra! h
  choose b hb using h
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  exact hb (f a) a (ha (mem_range_self _)) rfl

private theorem tests [FirstCountableTopology X] (x : X) :
    ∃ B : ℕ → Set X, (∀ y, ∃ i, y ∈ B i) ∧
      ∀ i, (∀ y ∈ B i, SpecLE x y) ∨ (B i)ᶜ ∈ 𝓝 x := by
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  let B : ℕ → Set X
    | 0 => {y | SpecLE x y}
    | n + 1 => (U n)ᶜ
  refine ⟨B, fun y ↦ ?_, ?_⟩
  · by_cases h : SpecLE x y
    · exact ⟨0, h⟩
    rw [specLE_iff_forall_isOpen] at h
    push Not at h
    obtain ⟨V, hv, hx, hy⟩ := h
    obtain ⟨n, -, hn⟩ := hu.toHasBasis.mem_iff.mp (hv.mem_nhds hx)
    exact ⟨n + 1, fun h ↦ hy (hn h)⟩
  · rintro (_ | n)
    · exact Or.inl fun _ h ↦ h
    · exact Or.inr (by simpa [B] using hu.mem n)

variable (M : ℕ → Set X)

/-- At stage n keep admissible values for all future rows and finite chains
of length n+1 ending at a point of each prescribed rank. -/
private structure Stage (n : ℕ) where
  allowed : ℕ → Set X
  free : ∀ i > n, allowed i = univ
  row : OmegaOne → ℕ → X
  mem : ∀ a i, row a i ∈ allowed i
  layer : ∀ a i, i ≤ n → row a i ∈ M i
  step : ∀ a i, i < n → SpecLE (row a i) (row a (i + 1))
  rank : ∀ a, row a n ∈ survivors M a

private theorem next_stage [FirstCountableTopology X] (hm : Antitone M)
    (n : ℕ) (s : Stage M n) :
    ∃ t : Stage M (n + 1), (∀ i, t.allowed i ⊆ s.allowed i) ∧
      ∀ i ≤ n, (∀ y ∈ t.allowed i, SpecLE (s.row ⊥ i) y) ∨ (t.allowed i)ᶜ ∈ 𝓝 (s.row ⊥ i) := by
  classical
  choose B hB htest using fun i ↦ tests (s.row ⊥ i)
  choose colour hcol using fun (a : OmegaOne) (i : Fin (n + 1)) ↦ hB i (s.row a i)
  obtain ⟨c, hc⟩ := cofinal_colour colour
  have ext (a : OmegaOne) : ∃ b > a, colour b = c := by
    obtain ⟨d, hd⟩ := exists_gt a
    obtain ⟨b, hb, h⟩ := hc d
    exact ⟨b, hd.trans_le hb, h⟩
  choose b hb he using ext
  have grow (a : OmegaOne) : ∃ y ∈ M (n + 1) ∩ survivors M a, SpecLE (s.row (b a) n) y := by
    obtain ⟨j, hj, y, ⟨hy, hr⟩, h⟩ := extend M (s.rank (b a)) a (hb a) (n + 1)
    exact ⟨y, ⟨hm hj hy, hr⟩, h⟩
  choose y hy hd using grow
  let R (i : ℕ) := if h : i ≤ n then B i (c ⟨i, Nat.lt_succ_of_le h⟩) else univ
  let f (a : OmegaOne) (i : ℕ) := if i ≤ n then s.row (b a) i else y a
  have hmem (a : OmegaOne) (i : ℕ) (hi : i ≤ n) : f a i ∈ R i := by
    have hit := hcol (b a) ⟨i, Nat.lt_succ_of_le hi⟩
    rw [he a] at hit
    simpa [f, R, hi] using hit
  refine ⟨⟨fun i ↦ s.allowed i ∩ R i, ?_, f, ?_, ?_, ?_, ?_⟩,
    fun _ ↦ inter_subset_left, ?_⟩
  · intro i hi
    have hi' : n < i := Nat.lt_of_succ_lt hi
    simp [s.free i hi', R, hi'.not_ge]
  · intro a i
    by_cases hi : i ≤ n
    · exact ⟨by simpa [f, hi] using s.mem (b a) i, hmem a i hi⟩
    · simp [s.free i (lt_of_not_ge hi), R, hi]
  · intro a i hi
    rcases (Nat.le_succ_iff.mp hi) with hi | rfl
    · simpa [f, hi] using s.layer (b a) i hi
    · simpa [f] using (hy a).1
  · intro a i hi
    rcases (Nat.lt_succ_iff.mp hi).eq_or_lt with rfl | h
    · simpa [f] using hd a
    · simpa [f, h.le, Nat.succ_le_of_lt h] using s.step (b a) i h
  · intro a
    simpa [f] using (hy a).2
  · intro i hi
    have sub : s.allowed i ∩ R i ⊆ B i (c ⟨i, Nat.lt_succ_of_le hi⟩) := by
      simp [R, hi]
    rcases htest i (c ⟨i, Nat.lt_succ_of_le hi⟩) with h | h
    · exact Or.inl fun _ hy ↦ h _ (sub hy)
    · exact Or.inr (mem_of_superset h (compl_subset_compl.mpr sub))

/-- Rows of longer and longer increasing chains. If a term of a column
clusters along a free ultrafilter, the rest of that column lies above it. -/
theorem rows [FirstCountableTopology X] (hm : Antitone M)
    (h0 : ∀ a, (M 0 ∩ survivors M a).Nonempty) :
    ∃ f : ℕ → ℕ → X, (∀ n i, i ≤ n → f n i ∈ M i) ∧
      (∀ n i, i < n → SpecLE (f n i) (f n (i + 1))) ∧
      ∀ n i, i ≤ n → (∀ m > n, SpecLE (f n i) (f m i)) ∨
        ∃ U ∈ 𝓝 (f n i), ∀ m > n, f m i ∉ U := by
  classical
  choose x hx using h0
  let start : Stage M 0 :=
    ⟨fun _ ↦ univ, fun _ _ ↦ rfl, fun a _ ↦ x a, fun _ _ ↦ mem_univ _,
      fun a i hi ↦ by simpa [Nat.eq_zero_of_le_zero hi] using (hx a).1,
      fun _ _ hi ↦ (Nat.not_lt_zero _ hi).elim, fun a ↦ (hx a).2⟩
  choose nextStep hs ht using next_stage M hm
  let s : ∀ n, Stage M n := Nat.rec start nextStep
  have anti (i : ℕ) : Antitone (fun n ↦ (s n).allowed i) :=
    antitone_nat_of_succ_le fun n ↦ hs n (s n) i
  have sub (i n m : ℕ) (h : n < m) : (s m).row ⊥ i ∈ (nextStep n (s n)).allowed i :=
    anti i (show n + 1 ≤ m from h) ((s m).mem ⊥ i)
  refine ⟨fun n ↦ (s n).row ⊥, fun n ↦ (s n).layer ⊥, fun n ↦ (s n).step ⊥, ?_⟩
  intro n i hi
  rcases ht n (s n) i hi with h | h
  · exact Or.inl fun m hmn ↦ h _ (sub i n m hmn)
  · exact Or.inr ⟨_, h, fun m hmn hm ↦ hm (sub i n m hmn)⟩

private theorem greatest [FirstCountableTopology X] [CoherentSpace X] [DSpace X]
    (u : ℕ → X) (p : Ultrafilter ℕ) (hp : p.toFilter ≤ atTop)
    (h : ∀ᶠ n in atTop, (∀ m > n, SpecLE (u n) (u m)) ∨
      ∃ U ∈ 𝓝 (u n), ∀ m > n, u m ∉ U)
    (he : ∃ x, (p.map u).toFilter ≤ 𝓝 x) :
    ∃ z, (p.map u).toFilter ≤ 𝓝 z ∧ ∀ x, (p.map u).toFilter ≤ 𝓝 x → SpecLE x z := by
  let q := p.map u
  let D := {x | ClusterPt x q.toFilter}
  have hc : IsClosed D := isClosed_setOfPred_clusterPt
  by_cases hd : D ∈ q
  · let T := {x ∈ D | ∀ᶠ y in q.toFilter, SpecLE x y}
    have ht : T ∈ q.toFilter := by
      change D ∩ {x | ∀ᶠ y in q.toFilter, SpecLE x y} ∈ q.toFilter
      refine inter_mem hd ?_
      apply Ultrafilter.mem_map.mpr
      filter_upwards [Ultrafilter.mem_map.mp hd, hp h] with n hn hn'
      rcases hn' with hn' | ⟨U, hu, hU⟩
      · exact Ultrafilter.mem_map.mpr (hp ((eventually_gt_atTop n).mono hn'))
      obtain ⟨m, hm, hmn⟩ := ((show ∀ᶠ m in p.toFilter, u m ∈ U from
        Ultrafilter.mem_map.mp (Ultrafilter.clusterPt_iff.mp hn hu)).and
          (hp (eventually_gt_atTop n))).exists
      exact (hU m hmn hm).elim
    have dt : DirectedOn SpecLE T :=
      fun _ ha _ hb ↦ nonempty_of_mem (inter_mem ht (inter_mem ha.2 hb.2))
    obtain ⟨z, hz, hzc⟩ := DSpace.exists_lub_and_mem_closure T (nonempty_of_mem ht) dt
    have hzd : z ∈ D := closure_minimal (show T ⊆ D from fun _ hy ↦ hy.1) hc hzc
    refine ⟨z, Ultrafilter.clusterPt_iff.mp hzd, fun x hx ↦ ?_⟩
    exact isClosed_iff_ultrafilter.mp isClosed_closure x q hx
      (mem_of_superset ht fun y hy ↦ hz.1 y hy)
  obtain ⟨x, hx⟩ := he
  obtain ⟨z, hz, hzc⟩ := DSpace.exists_lub_and_mem_closure D
    ⟨x, Ultrafilter.clusterPt_iff.mpr hx⟩ (CoherentFirstLocal.directed_limits q hd)
  exact ⟨z, Ultrafilter.clusterPt_iff.mp (hc.closure_subset hzc),
    fun y hy ↦ hz.1 y (Ultrafilter.clusterPt_iff.mpr hy)⟩

/-- A decreasing sequence of nonempty compact layers carrying all countable
ranks admits an increasing sequence in their saturations. -/
theorem increasing [FirstCountableTopology X] [CoherentSpace X] [DSpace X]
    (hm : Antitone M) (hk : ∀ i, IsCompact (M i))
    (h0 : ∀ a, (M 0 ∩ survivors M a).Nonempty) :
    ∃ z : ℕ → X, (∀ i, z i ∈ saturation (M i) ∩ closure (M i)) ∧
      ∀ i, SpecLE (z i) (z (i + 1)) := by
  obtain ⟨f, hf, hs, hd⟩ := rows M hm h0
  let p : Ultrafilter ℕ := Ultrafilter.of atTop
  have hp : p.toFilter ≤ atTop := Ultrafilter.of_le _
  let q (i : ℕ) := p.map fun n ↦ f n i
  have hq (i : ℕ) : M i ∈ q i :=
    Ultrafilter.mem_map.mpr (hp ((eventually_ge_atTop i).mono fun n h ↦ hf n i h))
  choose x hx hl using fun i ↦ (hk i).ultrafilter_le_nhds' (q i) (hq i)
  choose z hz hmax using fun i ↦ greatest (fun n ↦ f n i) p hp
    ((eventually_ge_atTop i).mono fun n h ↦ hd n i h) ⟨x i, hl i⟩
  refine ⟨z, fun i ↦ ⟨mem_saturation_iff.mpr ⟨x i, hx i, hmax i _ (hl i)⟩,
    ClusterPt.mem_closure_of_mem (Ultrafilter.clusterPt_iff.mpr (hz i)) _ (hq i)⟩, ?_⟩
  intro i
  apply hmax (i + 1)
  intro U hu
  obtain ⟨V, hv, ho, h⟩ := mem_nhds_iff.mp hu
  apply Ultrafilter.mem_map.mpr
  filter_upwards [Ultrafilter.mem_map.mp (hz i (ho.mem_nhds h)),
    hp (eventually_gt_atTop i)] with n hn hi
  exact hv (specLE_iff_forall_isOpen.mp (hs n i hi) V ho hn)

end TopologyByExample.FirstScott
