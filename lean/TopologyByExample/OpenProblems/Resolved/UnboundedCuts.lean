/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# The weight of an indiscrete cellular locally finite coarse structure

Cut the natural numbers into finite intervals. A centered family of sets of cuts whose
next-cut functions have no common eventual bound gives an indiscrete coarse structure.
Starting from an unbounded family, either its finite maxima dominate, in which case a free
ultrafilter selects alternating intervals, or one can take the sets where a given function
exceeds those maxima. Both constructions yield the required family of cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UnboundedCuts

open QagtPartQ3

private theorem steps (f : ℕ → ℕ) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ ∀ i, f (a i) < a (i + 1) := by
  let a : ℕ → ℕ := Nat.rec 0 fun _ n ↦ max n (f n) + 1
  exact ⟨a, strictMono_nat_of_lt_succ fun i ↦ Nat.lt_succ_of_le (le_max_left _ _),
    fun i ↦ Nat.lt_succ_of_le (le_max_right _ _)⟩

/-- A free ultrafilter can choose either parity of intervals. Both have long gaps. -/
private theorem alternate (p : Ultrafilter ℕ) (f : ℕ → ℕ) :
    ∃ A ∈ p, ∀ k : ℕ, ∃ n ≥ k, ∀ m ∈ A, n ≤ m → f n < m := by
  obtain ⟨a, ha, hstep⟩ := steps f
  let B := {n | ∃ i, a (2 * i) ≤ n ∧ n < a (2 * i + 1)}
  rcases p.mem_or_compl_mem B with h | h
  · refine ⟨B, h, fun k ↦ ⟨a (2 * k + 1), le_trans (by dsimp; omega) (ha.id_le _), ?_⟩⟩
    rintro m ⟨i, hi, hi'⟩ hm
    have : 2 * k + 1 < 2 * i + 1 := ha.lt_iff_lt.mp (hm.trans_lt hi')
    exact (hstep _).trans_le ((ha.monotone (by omega : 2 * k + 1 + 1 ≤ 2 * i)).trans hi)
  · refine ⟨Bᶜ, h, fun k ↦ ⟨a (2 * k), le_trans (by dsimp; omega) (ha.id_le _), ?_⟩⟩
    intro m hm hle
    exact lt_of_not_ge fun he ↦ hm ⟨k, hle, he.trans_lt (hstep _)⟩

private def Gaps {I : Type} (A : I → Set ℕ) : Prop :=
  ∀ g : ℕ → ℕ, ∃ i, ∀ k : ℕ, ∃ n ≥ k, ∀ m ∈ A i, n ≤ m → g n < m

private def Centered {I : Type} (A : I → Set ℕ) : Prop :=
  ∀ s : Finset I, ∀ k : ℕ, ∃ m ≥ k, ∀ i ∈ s, m ∈ A i

/-- Obtain a centered family with unbounded gaps, using only finite subsets as indices. -/
private theorem cuts (F : Set (ℕ → ℕ))
    (hF : ∀ g : ℕ → ℕ, ∃ f ∈ F, ¬ EventuallyLeNat f g) :
    ∃ A : Finset F → Set ℕ, Centered A ∧ Gaps A := by
  classical
  let u (s : Finset F) (n : ℕ) := s.sup fun f ↦ (Finset.range (n + 1)).sup f.val
  by_cases h : ∀ g : ℕ → ℕ, ∃ s, EventuallyLeNat g (u s)
  · let p := Ultrafilter.of (atTop : Filter ℕ)
    choose A hA hg using fun s ↦ alternate p (u s)
    refine ⟨A, ?_, ?_⟩
    · intro s k
      have hk : ∀ᶠ n in (p : Filter ℕ), k ≤ n :=
        (eventually_ge_atTop k).filter_mono (Ultrafilter.of_le _)
      exact (hk.and ((eventually_all_finset s).mpr fun i _ ↦ hA i)).exists
    · intro g
      obtain ⟨s, N, hN⟩ := h g
      refine ⟨s, fun k ↦ ?_⟩
      obtain ⟨n, hn, hgap⟩ := hg s (max N k)
      exact ⟨n, (le_max_right _ _).trans hn, fun m hm hnm ↦
        (hN n ((le_max_left _ _).trans hn)).trans_lt (hgap m hm hnm)⟩
  · obtain ⟨g, hg⟩ := not_forall.mp h
    let A (s : Finset F) := {n | u s n < g n}
    refine ⟨A, ?_, ?_⟩
    · intro s k
      by_contra! hn
      apply hg
      refine ⟨s.biUnion id, k, fun n hkn ↦ ?_⟩
      obtain ⟨t, ht, hnt⟩ := hn n hkn
      exact (le_of_not_gt hnt).trans (Finset.sup_mono (show t ⊆ s.biUnion id from
        fun a ha ↦ Finset.mem_biUnion.mpr ⟨t, ht, ha⟩))
    · intro b
      obtain ⟨f, hf, hfb⟩ := hF (fun n ↦ (Finset.range (b n + 1)).sup g)
      let i : F := ⟨f, hf⟩
      refine ⟨{i}, fun k ↦ ?_⟩
      have : ∃ n ≥ k, (Finset.range (b n + 1)).sup g < f n := by
        by_contra! hb
        exact hfb ⟨k, hb⟩
      obtain ⟨n, hn, hlt⟩ := this
      refine ⟨n, hn, fun m hm hnm ↦ lt_of_not_ge fun hmb ↦ ?_⟩
      have hle : f n ≤ u {i} m :=
        (Finset.le_sup (f := f) (Finset.mem_range.mpr (Nat.lt_succ_of_le hnm))).trans
          (Finset.le_sup (f := fun a : F ↦ (Finset.range (m + 1)).sup a.val)
            (Finset.mem_singleton_self i))
      exact ((hle.trans_lt hm).trans_le
        (Finset.le_sup (f := g) (Finset.mem_range.mpr (Nat.lt_succ_of_le hmb)))).not_ge hlt.le

variable {I : Type} (A : I → Set ℕ)

private abbrev RelN := Set (ℕ × ℕ)

/-- Cut at the common members of a finite subfamily, ignoring an initial segment. -/
private def block (t : Finset I × ℕ) : RelN :=
  {p | ∀ c, t.2 ≤ c → (∀ i ∈ t.1, c ∈ A i) → (p.1 < c ↔ p.2 < c)}

private theorem cellular (t : Finset I × ℕ) : IsCellularEntourage (block A t) :=
  ⟨fun _ _ _ _ ↦ Iff.rfl, fun _ _ h c hc h' ↦ (h c hc h').symm,
    fun _ _ _ h k c hc h' ↦ (h c hc h').trans (k c hc h')⟩

private theorem local_fin (ha : Centered A) (t : Finset I × ℕ) :
    IsLocallyFiniteEntourage (block A t) := by
  intro x
  obtain ⟨c, hc, hc'⟩ := ha t.1 (max t.2 (x + 1))
  obtain ⟨ht, hx⟩ := max_le_iff.mp hc
  exact ⟨(finite_Iio c).subset fun _ h ↦ (h c ht hc').mp hx,
    (finite_Iio c).subset fun _ h ↦ (h c ht hc').mpr hx⟩

private def coarse : Set RelN := {E | ∃ t, E ⊆ block A t}

private theorem directed_block : Directed (· ⊆ ·) (block A) := by
  classical
  intro s t
  refine ⟨(s.1 ∪ t.1, max s.2 t.2), ?_, ?_⟩
  · intro p hp c hc h
    exact hp c ((le_max_left _ _).trans hc) fun i hi ↦ h i (Finset.mem_union_left _ hi)
  · intro p hp c hc h
    exact hp c ((le_max_right _ _).trans hc) fun i hi ↦ h i (Finset.mem_union_right _ hi)

private theorem structure_on : IsCoarseStructureOn ℕ (coarse A) := by
  refine ⟨⟨(∅, 0), ?_⟩, ?_, ?_, ?_, ?_, ?_⟩
  · rintro ⟨x, y⟩ (h : x = y)
    exact h ▸ (cellular A _).1 x
  · rintro _ ⟨t, ht⟩ _ h
    exact ⟨t, h.trans ht⟩
  · rintro _ ⟨s, hs⟩ _ ⟨t, ht⟩
    obtain ⟨u, hu, hu'⟩ := directed_block A s t
    exact ⟨u, union_subset (hs.trans hu) (ht.trans hu')⟩
  · rintro _ ⟨s, hs⟩
    exact ⟨s, fun p h ↦ (cellular A _).2.1 _ _ (hs h)⟩
  · rintro _ ⟨s, hs⟩ _ ⟨t, ht⟩
    obtain ⟨u, hu, hu'⟩ := directed_block A s t
    refine ⟨u, ?_⟩
    rintro ⟨x, y⟩ ⟨z, hx, hy⟩
    exact (cellular A u).2.2 x z y (hu (hs hx)) (hu' (ht hy))
  · intro x y
    refine ⟨(∅, max x y + 1), singleton_subset_iff.mpr ?_⟩
    intro c hc _
    exact iff_of_true ((le_max_left x y).trans_lt hc) ((le_max_right x y).trans_lt hc)

private theorem indiscrete (ha : Gaps A) : IsIndiscreteCoarseNat (coarse A) := by
  intro X hX
  choose x hx hnx using hX.exists_gt
  obtain ⟨i, hi⟩ := ha (fun n ↦ x (x n))
  let t : Finset I × ℕ := ({i}, 0)
  refine ⟨block A t, ⟨t, Subset.rfl⟩, fun h ↦ ?_⟩
  obtain ⟨k, hk⟩ := h.bddAbove
  obtain ⟨n, hn, hn'⟩ := hi k
  have hpair : (x n, x (x n)) ∈ block A t := by
    intro c _ hc
    by_cases he : n ≤ c
    · have he' := hn' c (hc i (Finset.mem_singleton_self _)) he
      exact iff_of_true ((hnx _).trans he') he'
    · have hle := (lt_of_not_ge he).trans (hnx n)
      exact iff_of_false hle.le.not_gt (hle.trans (hnx _)).le.not_gt
  exact (hn.trans_lt (hnx n)).not_ge (hk ⟨hx n, x (x n), hx _, (hnx _).ne', hpair⟩)

/-- The finite subfamilies and tail restrictions already give a base. -/
private theorem weight [Infinite I] : coarseWeightNat (coarse A) ≤ #I := by
  have hw : coarseWeightNat (coarse A) ≤ #(range (block A)) := by
    refine csInf_le' ⟨range (block A), ?_, rfl, ?_⟩
    · rintro _ ⟨t, rfl⟩
      exact ⟨t, Subset.rfl⟩
    · rintro E ⟨t, ht⟩
      exact ⟨_, mem_range_self t, ht⟩
  refine hw.trans (mk_range_le.trans ?_)
  rw [mk_prod, lift_id, lift_id, mk_nat, mk_mul_aleph0_eq, mk_finset_of_infinite]

/-- The row bounds of a smaller base have a common eventual bound. Jumping above that
function produces an infinite discrete subset. -/
private theorem lower {ℰ : Set RelN} (hl : ∀ E ∈ ℰ, IsLocallyFiniteEntourage E)
    (hi : IsIndiscreteCoarseNat ℰ) : boundingNumber ≤ coarseWeightNat ℰ := by
  refine le_csInf ⟨#ℰ, ℰ, Subset.rfl, rfl, fun E h ↦ ⟨E, h, Subset.rfl⟩⟩ ?_
  rintro _ ⟨B, hB, rfl, hb⟩
  have hrow (E : B) (n : ℕ) :
      BddAbove ({m | (n, m) ∈ E.val} ∪ {m | (m, n) ∈ E.val}) := by
    obtain ⟨h, h'⟩ := hl E.val (hB E.property) n
    exact (h.union h').bddAbove
  choose f hf using hrow
  have hu : boundingNumber ≤ #(range f) := by
    refine csInf_le' ⟨range f, rfl, fun g ↦ ?_⟩
    obtain ⟨a, ha, hstep⟩ := steps g
    obtain ⟨E, he, h⟩ := hi _ (infinite_range_of_injective ha.injective)
    obtain ⟨D, hd, hsub⟩ := hb E he
    let d : B := ⟨D, hd⟩
    refine ⟨f d, mem_range_self _, ?_⟩
    rintro ⟨k, hk⟩
    have hs (i j : ℕ) (hij : i < j) (hki : k ≤ i) :
        f d (a i) < a j :=
      ((hk _ (hki.trans (ha.id_le i))).trans_lt (hstep i)).trans_le (ha.monotone hij)
    let m := (Finset.range k).sup (fun i ↦ f d (a i))
    have hsmall (i j : ℕ) (hij : i < j) (he' : a j ≤ f d (a i)) : a j ≤ m := by
      have hi' : i < k := lt_of_not_ge fun hki ↦ (hs i j hij hki).not_ge he'
      exact he'.trans (Finset.le_sup (f := fun i ↦ f d (a i)) (Finset.mem_range.mpr hi'))
    apply h
    apply (finite_Iic m).subset
    rintro _ ⟨⟨i, rfl⟩, _, ⟨j, rfl⟩, hne, hmem⟩
    rcases lt_or_gt_of_ne (show i ≠ j from fun e ↦ hne (congrArg a e.symm)) with hlt | hgt
    · exact (ha hlt).le.trans (hsmall i j hlt (hf d (a i) (Or.inl (hsub hmem))))
    · exact hsmall j i hgt (hf d (a j) (Or.inr (hsub hmem)))
  exact hu.trans mk_range_le

/-- **TBE-OP-3401.** The least weight of an indiscrete cellular locally finite coarse
structure on the natural numbers equals the bounding number in ZFC. -/
public theorem proved : BanakhProtasovIndiscreteCellularLocFinWeightEqB := by
  classical
  have hne : {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ), #F = κ ∧
      ∀ g : ℕ → ℕ, ∃ f ∈ F, ¬ EventuallyLeNat f g}.Nonempty := by
    refine ⟨_, univ, rfl, fun g ↦ ⟨fun n ↦ g n + 1, mem_univ _, ?_⟩⟩
    rintro ⟨k, hk⟩
    exact (Nat.lt_succ_self _).not_ge (hk k le_rfl)
  obtain ⟨F, hcard, hF⟩ := csInf_mem hne
  have hInf : F.Infinite := by
    intro h
    obtain ⟨f, hf, hn⟩ := hF (fun n ↦ h.toFinset.sup fun f ↦ f n)
    exact hn ⟨0, fun n _ ↦ Finset.le_sup (f := fun f ↦ f n) (h.mem_toFinset.mpr hf)⟩
  have : Infinite F := hInf.to_subtype
  obtain ⟨A, ha, hg⟩ := cuts F hF
  have hl : ∀ E ∈ coarse A, IsLocallyFiniteEntourage E := by
    rintro E ⟨t, ht⟩ x
    obtain ⟨h, h'⟩ := local_fin A ha t x
    exact ⟨h.subset fun _ hy ↦ ht hy, h'.subset fun _ hy ↦ ht hy⟩
  have hc : IsCellularCoarseNat (coarse A) := by
    rintro _ ⟨t, ht⟩
    exact ⟨block A t, ⟨t, Subset.rfl⟩, ht, cellular A t⟩
  have hi := indiscrete A hg
  have hu := weight A
  rw [mk_finset_of_infinite, hcard] at hu
  unfold BanakhProtasovIndiscreteCellularLocFinWeightEqB
  refine le_antisymm ?_ (le_csInf ⟨_, coarse A, structure_on A, hl, hc, hi, rfl⟩ ?_)
  · exact le_trans (csInf_le' ⟨coarse A, structure_on A, hl, hc, hi, rfl⟩) hu
  · rintro _ ⟨_, _, hl', _, hi', rfl⟩
    exact lower hl' hi'

end TopologyByExample.OpenProblems.Resolved.UnboundedCuts
