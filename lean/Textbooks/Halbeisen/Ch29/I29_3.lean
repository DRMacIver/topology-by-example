/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.3: K-Lusin sets and concentrated sets of size continuum

The statement says that a K-Lusin set of cardinality `𝔠` exists exactly when a concentrated set of
cardinality `𝔠` exists. Both notions are glossary definitions for subsets of the Baire space `ℕ → ℕ`:
`IsKLusinSet` (uncountable, with countable intersection with every compact set) and `IsConcentrated`
(concentrated on some countable dense set). The cardinality is `Cardinal.mk` of the set, compared with
`Cardinal.continuum`.

The book passes through a homeomorphism between the Baire space minus a countable dense set and the
Baire space, and leaves its construction to the reader. The proof here uses two explicit injections
instead, neither of which needs to be a homeomorphism.

* From a set `X` concentrated on `Q` to a K-Lusin set: enumerate a countable superset of `Q` as
  `q 0, q 1, …`, and send each `x` outside it to the function whose `n`-th value codes the pair
  `x n` and the first place where `x` differs from `q n`. A compact set is bounded pointwise by some
  `b`, so the points sent into it avoid the open set of all functions agreeing with some `q n` below
  `b n + 1`; that open set contains `Q`, hence only countably many points of `X` are involved.
* From a K-Lusin set `Y` to a concentrated set: send `f` to the `0`–`1` sequence whose ones sit at
  the positions `f 0 + ⋯ + f n + n`. These sequences have infinitely many ones, so they avoid the
  countable dense set `Q` of eventually zero functions. If `U` is open and contains `Q`, the `0`–`1`
  sequences outside `U` form a compact set whose members all have infinitely many ones; compactness
  bounds the position of the `n`-th one uniformly, so the `f` whose codes lie outside `U` form a
  pointwise bounded, hence compact, set, which meets `Y` countably.

The second construction also avoids a gap in the book's second direction: a homeomorphism from the
Baire space minus `Q` onto the Baire space need not send closed sets disjoint from `Q` to σ-compact
sets, so the preimage of a K-Lusin set under such a homeomorphism need not be concentrated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- A compact subset of the Baire space is bounded pointwise. -/
private theorem exists_bound_of_isCompact {K : Set (ℕ → ℕ)} (hK : IsCompact K) :
    ∃ b : ℕ → ℕ, ∀ f ∈ K, ∀ n, f n ≤ b n := by
  have h : ∀ n, ∃ M, ∀ f ∈ K, f n ≤ M := fun n => by
    obtain ⟨M, hM⟩ := ((hK.image (continuous_apply n)).finite_of_discrete).bddAbove
    exact ⟨M, fun f hf => hM ⟨f, hf, rfl⟩⟩
  choose b hb using h
  exact ⟨b, fun f hf n => hb n f hf⟩

/-- A pointwise bounded box in the Baire space is compact. -/
private theorem isCompact_box (b : ℕ → ℕ) : IsCompact (Set.pi univ fun n => Iic (b n)) :=
  isCompact_univ_pi fun n => (Set.finite_Iic (b n)).isCompact

/-- A set of size `𝔠` is uncountable. -/
private theorem not_countable_of_mk_eq_continuum {α : Type} {X : Set α}
    (hX : Cardinal.mk ↥X = Cardinal.continuum) : ¬ X.Countable := by
  rw [← Cardinal.le_aleph0_iff_set_countable, hX]
  exact not_le.mpr Cardinal.aleph0_lt_continuum

/-! ### From a concentrated set to a K-Lusin set -/

/-- The first place where `x` differs from `q` (zero if they are equal). -/
private noncomputable def firstDiff (x q : ℕ → ℕ) : ℕ := sInf {i | x i ≠ q i}

/-- The coding map: the `n`-th value pairs `x n` with the first difference of `x` from `q n`. -/
private noncomputable def pairCode (q : ℕ → ℕ → ℕ) (x : ℕ → ℕ) : ℕ → ℕ :=
  fun n => Nat.pair (x n) (firstDiff x (q n))

private theorem pairCode_injective (q : ℕ → ℕ → ℕ) : Function.Injective (pairCode q) := by
  intro x y h
  funext n
  have := congrFun h n
  simp only [pairCode, Nat.pair_eq_pair] at this
  exact this.1

private theorem kLusin_of_concentrated {X : Set (ℕ → ℕ)} (hX : IsConcentrated X)
    (hc : Cardinal.mk ↥X = Cardinal.continuum) :
    ∃ Y : Set (ℕ → ℕ), IsKLusinSet Y ∧ Cardinal.mk ↥Y = Cardinal.continuum := by
  obtain ⟨Q, hQc, -, hQ⟩ := hX
  obtain ⟨q, hq⟩ := Set.countable_iff_exists_subset_range.mp hQc
  have hXinf : X.Infinite := fun hfin => not_countable_of_mk_eq_continuum hc hfin.countable
  have hX'c : Cardinal.mk ↥(X \ range q) = Cardinal.continuum := by
    rw [Cardinal.mk_sdiff_eq_left hXinf, hc]
    rw [hc]
    exact (Cardinal.le_aleph0_iff_set_countable.mpr (Set.countable_range q)).trans_lt
      Cardinal.aleph0_lt_continuum
  have hYc : Cardinal.mk ↥(pairCode q '' (X \ range q)) = Cardinal.continuum := by
    rw [Cardinal.mk_image_eq (pairCode_injective q), hX'c]
  refine ⟨pairCode q '' (X \ range q), ⟨not_countable_of_mk_eq_continuum hYc, ?_⟩, hYc⟩
  intro K hK
  rw [isBaireCompact_iff_isCompact] at hK
  obtain ⟨b, hb⟩ := exists_bound_of_isCompact hK
  set U := ⋃ n, PiNat.cylinder (q n) (b n + 1) with hU
  have hUo : IsOpen U := isOpen_iUnion fun n => PiNat.isOpen_cylinder (fun _ : ℕ => ℕ) _ _
  have hQU : Q ⊆ U := by
    intro x hx
    obtain ⟨n, rfl⟩ := hq hx
    exact mem_iUnion.mpr ⟨n, PiNat.self_mem_cylinder _ _⟩
  refine ((hQ U hUo hQU).image (pairCode q)).mono ?_
  rintro y ⟨⟨x, ⟨hxX, hxq⟩, rfl⟩, hyK⟩
  refine ⟨x, ⟨hxX, fun hxU => ?_⟩, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hxU
  have hne : {i | x i ≠ q n i}.Nonempty := by
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty, Set.eq_empty_iff_forall_notMem] at h
    exact hxq ⟨n, funext fun i => by
      have := h i
      simp only [mem_ofPred_eq, not_not] at this
      exact this.symm⟩
  have hmem : x (firstDiff x (q n)) ≠ q n (firstDiff x (q n)) := Nat.sInf_mem hne
  have hle : firstDiff x (q n) ≤ b n :=
    (Nat.right_le_pair _ _).trans (hb _ hyK n)
  exact hmem (hn _ (by omega))

/-! ### From a K-Lusin set to a concentrated set -/

/-- The positions of the ones in the code of `f`: `f 0 + ⋯ + f n + n`. -/
private def onePos (f : ℕ → ℕ) (n : ℕ) : ℕ := (∑ i ∈ Finset.range (n + 1), f i) + n

private theorem onePos_succ (f : ℕ → ℕ) (n : ℕ) : onePos f (n + 1) = onePos f n + f (n + 1) + 1 := by
  simp only [onePos, Finset.sum_range_succ (n := n + 1)]
  omega

private theorem onePos_strictMono (f : ℕ → ℕ) : StrictMono (onePos f) :=
  strictMono_nat_of_lt_succ fun n => by rw [onePos_succ]; omega

private theorem le_onePos (f : ℕ → ℕ) (n : ℕ) : f n ≤ onePos f n := by
  cases n with
  | zero => simp [onePos]
  | succ n => rw [onePos_succ]; omega

/-- The `0`–`1` code of `f`: the indicator of the positions `onePos f n`. -/
private noncomputable def oneCode (f : ℕ → ℕ) : ℕ → ℕ :=
  fun i => by classical exact if i ∈ range (onePos f) then 1 else 0

private theorem oneCode_eq_one_iff (f : ℕ → ℕ) (i : ℕ) : oneCode f i = 1 ↔ i ∈ range (onePos f) := by
  unfold oneCode
  split_ifs with h <;> simp [h]

private theorem oneCode_le_one (f : ℕ → ℕ) (i : ℕ) : oneCode f i ≤ 1 := by
  unfold oneCode
  split_ifs <;> simp

private theorem oneCode_injective : Function.Injective oneCode := by
  intro f g h
  have hr : range (onePos f) = range (onePos g) := by
    ext i
    rw [← oneCode_eq_one_iff, ← oneCode_eq_one_iff, h]
  have hs := (StrictMono.range_inj_of_wellFoundedLT (onePos_strictMono f)
    (onePos_strictMono g)).mp hr
  funext n
  cases n with
  | zero =>
    have := congrFun hs 0
    simpa [onePos] using this
  | succ n =>
    have h1 := congrFun hs (n + 1)
    have h2 := congrFun hs n
    rw [onePos_succ, onePos_succ] at h1
    omega

/-- The eventually zero functions. -/
private def evZero : Set (ℕ → ℕ) := {q | ∃ N, ∀ i ≥ N, q i = 0}

private theorem evZero_subset_range :
    evZero ⊆ range (fun l : List ℕ => fun i => l.getD i 0) := by
  rintro q ⟨N, hN⟩
  refine ⟨List.ofFn fun j : Fin N => q j, funext fun i => ?_⟩
  simp only [List.getD_eq_getElem?_getD, List.getElem?_ofFn]
  by_cases hi : i < N
  · simp [hi]
  · simp [hi, hN i (by omega)]

private theorem evZero_countable : evZero.Countable :=
  (Set.countable_range _).mono evZero_subset_range

private theorem evZero_dense : Dense evZero := by
  rw [(PiNat.isTopologicalBasis_cylinders (fun _ : ℕ => ℕ)).dense_iff]
  rintro o ⟨x, n, rfl⟩ -
  refine ⟨fun i => if i < n then x i else 0, ?_, n, fun i hi => ?_⟩
  · intro i hi
    simp [hi]
  · simp [show ¬ i < n by omega]

/-- The number of ones among the first `m` values of `z`. -/
private def countOnes (m : ℕ) (z : ℕ → ℕ) : ℕ :=
  ((Finset.range m).filter fun i => z i = 1).card

private theorem continuous_countOnes (m : ℕ) : Continuous (countOnes m) := by
  have : countOnes m = fun z => ∑ i ∈ Finset.range m, (fun k : ℕ => if k = 1 then 1 else 0) (z i) := by
    funext z
    rw [countOnes, Finset.card_filter]
  rw [this]
  exact continuous_finsetSum _ fun i _ =>
    (continuous_of_discreteTopology (f := fun k : ℕ => if k = 1 then 1 else 0)).comp
      (continuous_apply i)

private theorem countOnes_mono (z : ℕ → ℕ) : Monotone fun m => countOnes m z := by
  intro m m' h
  exact Finset.card_le_card (Finset.filter_subset_filter _ (Finset.range_subset_range.mpr h))

/-- If the code of `f` has more than `n` ones below `m`, then `onePos f n < m`. -/
private theorem onePos_lt_of_countOnes (f : ℕ → ℕ) {n m : ℕ} (h : n < countOnes m (oneCode f)) :
    onePos f n < m := by
  by_contra hm
  push Not at hm
  have hsub : ((Finset.range m).filter fun i => oneCode f i = 1) ⊆
      (Finset.range n).image (onePos f) := by
    intro i hi
    simp only [Finset.mem_filter, Finset.mem_range] at hi
    obtain ⟨him, hi1⟩ := hi
    obtain ⟨k, rfl⟩ := (oneCode_eq_one_iff f i).mp hi1
    refine Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr ?_, rfl⟩
    by_contra hk
    push Not at hk
    have := (onePos_strictMono f).monotone hk
    omega
  have := (Finset.card_le_card hsub).trans Finset.card_image_le
  simp only [Finset.card_range] at this
  exact absurd h (by unfold countOnes; omega)

private theorem concentrated_of_kLusin {Y : Set (ℕ → ℕ)} (hY : IsKLusinSet Y)
    (hc : Cardinal.mk ↥Y = Cardinal.continuum) :
    ∃ X : Set (ℕ → ℕ), IsConcentrated X ∧ Cardinal.mk ↥X = Cardinal.continuum := by
  refine ⟨oneCode '' Y, ⟨evZero, evZero_countable, evZero_dense, ?_⟩, ?_⟩
  · intro U hUo hQU
    set C := (Set.pi univ fun _ : ℕ => Iic (1 : ℕ)) ∩ Uᶜ with hC
    have hCc : IsCompact C := (isCompact_box fun _ => 1).inter_right hUo.isClosed_compl
    have hbound : ∀ n, ∃ m, C ⊆ {z | n < countOnes m z} := by
      intro n
      refine hCc.elim_directed_cover (fun m => {z | n < countOnes m z})
        (fun m => (continuous_countOnes m).isOpen_preimage {k | n < k} (isOpen_discrete _)) ?_
        (Monotone.directed_le fun m m' h z hz => lt_of_lt_of_le hz (countOnes_mono z h))
      intro z ⟨hz1, hzU⟩
      have hinf : {i | z i = 1}.Infinite := by
        intro hfin
        obtain ⟨N, hN⟩ := hfin.bddAbove
        refine hzU (hQU ⟨N + 1, fun i hi => ?_⟩)
        have h1 : z i ≤ 1 := hz1 i (mem_univ i)
        have h2 : z i ≠ 1 := fun h => by have := hN h; omega
        omega
      obtain ⟨t, hts, htc⟩ := hinf.exists_subset_card_eq (n + 1)
      obtain ⟨m, hm⟩ := Finset.exists_nat_subset_range t
      refine mem_iUnion.mpr ⟨m, ?_⟩
      show n < countOnes m z
      have : t ⊆ (Finset.range m).filter fun i => z i = 1 := fun i hi =>
        Finset.mem_filter.mpr ⟨hm hi, hts hi⟩
      have := Finset.card_le_card this
      unfold countOnes
      omega
    choose b hb using hbound
    refine ((hY.2 _ ((isBaireCompact_iff_isCompact _).mpr (isCompact_box b))).image
      oneCode).mono ?_
    rintro x ⟨⟨f, hfY, rfl⟩, hxU⟩
    refine ⟨f, ⟨hfY, ?_⟩, rfl⟩
    intro n _
    have hC' : oneCode f ∈ C := ⟨fun i _ => oneCode_le_one f i, hxU⟩
    exact (le_onePos f n).trans (onePos_lt_of_countOnes f (hb n hC')).le
  · rw [Cardinal.mk_image_eq oneCode_injective, hc]

/-- Halbeisen 29.3. Existence of a K-Lusin subset of the Baire space of size `𝔠` is equivalent to
existence of a concentrated subset of size `𝔠`: one witness type yields the other. -/
theorem exists_kLusinSet_card_continuum_iff_exists_concentrated_card_continuum :
    (∃ X : Set (ℕ → ℕ), IsKLusinSet X ∧ Cardinal.mk ↥X = Cardinal.continuum) ↔
      ∃ X : Set (ℕ → ℕ), IsConcentrated X ∧ Cardinal.mk ↥X = Cardinal.continuum := by
  constructor
  · rintro ⟨Y, hY, hc⟩
    exact concentrated_of_kLusin hY hc
  · rintro ⟨X, hX, hc⟩
    exact kLusin_of_concentrated hX hc

end Halbeisen
