/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Ch12.CarlsonAux

/-!
# Halbeisen 12.3: the partition form of Ramsey's theorem

The item states that for a Ramsey partition-family `C` and a colouring of the finite partitions with `n` blocks
by `r` colours (both `n` and `r` positive), some member `X` of `C` has a monochromatic star-neighbourhood
`(X)^(n)*`. The Lean statement uses the glossary notions `IsRamseyPartitionFamily`, `omegaFiniteNBlocks` and
`xNStar`, and takes the colouring as a total function on `Set (Set ℕ)` whose values matter only on `(ω)^(n)`.

The book's standing assumption `X ∈ (ω)^ω` for the star-neighbourhood is restored explicitly, as the dropped
condition of `xNStar` requires, by putting `X ∈ omegaInfPartitions` into the conclusion. It already follows from
`IsRamseyPartitionFamily C`, since a complete family lies in `(ω)^ω`, so this adds no content.

The proof follows the book: induction on `n`, where each step plays the game of `C` with a Maiden strategy built
from Carlson's Lemma (Lemma 12.4) and then applies the induction hypothesis to the colouring that the play induces
on the `(n-1)`-block partitions. Since Lemma 12.4 comes later in the book, it is derived here again, as a private
lemma, from the auxiliary results that the file of Lemma 12.4 also uses (`Halbeisen.CarlsonAux`: partitions handled
through their equivalence relations, refinements and meets of partitions, the passage from a Maiden strategy to a
common refinement in `C` of the moves of one run, and Claims 1 to 4 of that proof). Two points differ from the
book's text. The induction is carried out below a given member of `C` (the conclusion gives `X ⊑ Z₀`), because the
induction step applies the hypothesis inside the limit partition `Z` of the play; and the induction starts at
`n = 0`, where the only partition without blocks is the empty one, so that the step for `n = 1` is the same
argument as for larger `n`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

open CarlsonAux

/-! ### Carlson's Lemma

The lemma is used in the form of a dual Ellentuck neighbourhood `(S₀, X₀)^ω` with `|S₀| = n` and `X₀ ∈ C`: some
`X̄` of `(S₀, X₀)^ω ∩ C` makes the colouring constant on `(S₀, X̄)^(n)*`. -/

private lemma carlson {C : Set (Set (Set ℕ))} (hC : IsRamseyPartitionFamily C)
    {r n : ℕ} (hn : 0 < n) (colour : Set (Set ℕ) → Fin r)
    {S₀ X₀ : Set (Set ℕ)} (hS₀ : IsDualEllentuckPair S₀ X₀) (hcard : S₀.encard = (n : ℕ∞))
    (hX₀ : X₀ ∈ C) :
    ∃ Xbar ∈ dualEllentuckNbhd S₀ X₀ ∩ C, ∃ c : Fin r,
      ∀ U ∈ dualEllentuckStarNbhd S₀ Xbar n, colour U = c := by
  obtain ⟨c, X', ⟨⟨hX'i, hSX', hX'X⟩, hX'C⟩, hd⟩ :=
    colour_dense_aux hC r n colour S₀ X₀ hS₀ hcard hX₀
  have hpos : 0 < fd S₀ := pos_fd hS₀.1 (Set.encard_pos.mp (by rw [hcard]; exact_mod_cast hn))
  obtain ⟨Xb, ⟨⟨hXbi, hSXb, hXbX'⟩, hXbC⟩, hall⟩ := core hC hS₀.1 hpos hcard hX'C
    (coarser_of_prec hS₀.1.1 (inf_part hX'i) hSX') _ hd
  exact ⟨Xb, ⟨nbhd_sub ⟨hXbi, hSXb, hXbX'⟩ hX'i (inf_part hS₀.2.1) hX'X, hXbC⟩, c,
    fun U hU => (hall U hU).2⟩

/-! ### One round of the Maiden's strategy

In a position whose finite part has star `A`, the Maiden handles the finitely many `n`-block partitions `T` with
`Dom(T^*) = Dom(A)` and `T^* ⊑ A` one after the other. For each, Carlson's Lemma for `(T^*, Z)^ω` gives a partition
on whose `(T^*, ·)^(n+1)*` the colouring is constant; that partition only extends `T^*`, so it is refined back along
`A` (`refineP`), which keeps it in `C` and keeps the colouring constant. -/

private lemma one_step {C : Set (Set (Set ℕ))} (hC : IsRamseyPartitionFamily C) {r n : ℕ}
    (π : Set (Set ℕ) → Fin r) {A Z T : Set (Set ℕ)} (hA : A ∈ omegaFinPartitions) (hZ : Z ∈ C)
    (hAZ : PrecEqPartition A Z) (hT : T ∈ omegaFinPartitions) (hTA : fd T + 1 = fd A)
    (hTc : T.encard = n) (hTs : IsCoarserThan (partitionStar T) A) :
    ∃ W ∈ dualEllentuckNbhd A Z ∩ C, ∃ c : Fin r,
      ∀ U ∈ dualEllentuckStarNbhd (partitionStar T) W (n + 1), π U = c := by
  have hZi := memC_inf hC hZ
  obtain ⟨hTs', hTsd⟩ := star_fin hT
  have hTsc : (partitionStar T).encard = ((n + 1 : ℕ) : ℕ∞) := by
    rw [encard_partitionStar hT, hTc]
    push_cast
    rfl
  have hAZ' := (prec_fin_inf hA hZi).mp hAZ
  have hTsA := (coarser_fin hTs' (fin_part hA)).mp hTs
  have hTZ : IsCoarserThan (partitionStar T) Z := by
    rw [coarser_fin hTs' (inf_part hZi)]
    intro x y hx hy h
    exact hTsA x y hx hy ((hAZ' x y (by omega) (by omega)).mpr h)
  obtain ⟨Xb, ⟨⟨hXbi, hTXb, hXbZ⟩, hXbC⟩, c, hc⟩ :=
    carlson hC (Nat.succ_pos n) π ⟨hTs', hZi, hTZ⟩ hTsc hZ
  have hZX : ∀ x y, PR Z x y → PR Xb x y := (coarser_inf hXbi (inf_part hZi)).mp hXbZ
  have hTXb' := (prec_fin_inf hTs' hXbi).mp hTXb
  have hSZ : ∀ x y, x < fd A → y < fd A → PR A x y → PR Xb x y := fun x y hx hy h =>
    (hTXb' x y (by omega) (by omega)).mp (hTsA x y (by omega) (by omega) h)
  have hRi : refineP A Z Xb ∈ omegaInfPartitions := refine_inf hA hZi hXbi hZX
  have hRC : refineP A Z Xb ∈ C := hC.1.2.1.2 Xb hXbC _ hRi (refine_finer hA hZi hXbi hZX)
  refine ⟨refineP A Z Xb, ⟨⟨hRi, refine_prec hA hZi hXbi hZX hAZ' hSZ,
    refine_coarser hA hZi hXbi hZX⟩, hRC⟩, c, ?_⟩
  rintro U ⟨hUn, hTU, hUR⟩
  have hTU' := (prec_fin_fin hTs' hUn.1).mp hTU
  have hfit := refine_fit hA hZi hXbi hZX hUn.1 (by omega) (fun x y hx hy h =>
    (hTU'.2 x y (by omega) (by omega)).mp ((hTXb' x y (by omega) (by omega)).mpr h)) hUR
  exact hc U ⟨hUn, hTU, hfit⟩

private lemma many_step {C : Set (Set (Set ℕ))} (hC : IsRamseyPartitionFamily C) {r n : ℕ}
    (π : Set (Set ℕ) → Fin r) {A : Set (Set ℕ)} (hA : A ∈ omegaFinPartitions)
    (F : Finset (Set (Set ℕ)))
    (hF : ∀ T ∈ F, T ∈ omegaFinPartitions ∧ fd T + 1 = fd A ∧ T.encard = n ∧
      IsCoarserThan (partitionStar T) A) :
    ∀ Z ∈ C, PrecEqPartition A Z → ∃ W ∈ dualEllentuckNbhd A Z ∩ C, ∀ T ∈ F, ∃ c : Fin r,
      ∀ U ∈ dualEllentuckStarNbhd (partitionStar T) W (n + 1), π U = c := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    intro Z hZ hAZ
    exact ⟨Z, ⟨⟨memC_inf hC hZ, hAZ, coarser_refl (inf_part (memC_inf hC hZ))⟩, hZ⟩,
      fun T hT => absurd hT (by simp)⟩
  | insert T F hTF ih =>
    intro Z hZ hAZ
    obtain ⟨W₁, ⟨⟨hW₁i, hAW₁, hW₁Z⟩, hW₁C⟩, h₁⟩ :=
      ih (fun T' hT' => hF T' (Finset.mem_insert_of_mem hT')) Z hZ hAZ
    obtain ⟨hT, hTA, hTc, hTs⟩ := hF T (Finset.mem_insert_self T F)
    obtain ⟨W₂, ⟨hW₂, hW₂C⟩, c, hc⟩ := one_step hC π hA hW₁C hAW₁ hT hTA hTc hTs
    refine ⟨W₂, ⟨nbhd_sub hW₂ hW₁i (inf_part (memC_inf hC hZ)) hW₁Z, hW₂C⟩, ?_⟩
    intro T' hT'
    rcases Finset.mem_insert.mp hT' with rfl | hT'
    · exact ⟨c, hc⟩
    · obtain ⟨c', hc'⟩ := h₁ T' hT'
      exact ⟨c', fun U hU => hc' U (star_sub hU hW₂.1 (inf_part hW₁i) hW₂.2.2)⟩

/-! ### Splitting off the last block -/

/-- A finite partition `S` with `n + 1` blocks is an extension, without new blocks, of `T^*` for an `n`-block `T`:
`Dom(T)` is the least number of the last block of `S` to begin. -/
private lemma split_last {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) {n : ℕ}
    (hSc : S.encard = ((n + 1 : ℕ) : ℕ∞)) :
    ∃ T, T ∈ omegaFinPartitions ∧ T.encard = n ∧ PrecEqPartition (partitionStar T) S := by
  have hpos : 0 < fd S :=
    pos_fd hS (Set.encard_pos.mp (by rw [hSc]; exact_mod_cast Nat.succ_pos n))
  set B : Set ℕ := {x | x < fd S ∧ ∀ y < x, ¬ PR S y x} with hB
  have hBne : B.Nonempty := ⟨0, hpos, fun y hy => absurd hy (Nat.not_lt_zero _)⟩
  have hBbdd : BddAbove B := ⟨fd S, fun x hx => le_of_lt hx.1⟩
  have heB : sSup B ∈ B := Nat.sSup_mem hBne hBbdd
  have hsub : Iio (sSup B) ⊆ partitionDom S := fun x hx =>
    (mem_dom_fin hS).mpr (lt_trans hx heB.1)
  obtain ⟨hT, hTd⟩ := restr_fin (fin_part hS) hsub
  have hTs : PrecEqPartition (partitionStar (restr S (sSup B))) S := by
    rw [prec_star hT (fin_part hS), hTd]
    refine ⟨fun x hx => (mem_dom_fin hS).mpr (lt_of_le_of_lt (Nat.lt_succ_iff.mp hx) heB.1),
      fun x y hx hy => ?_, fun y hy => heB.2 y hy⟩
    rw [restr_PR (fin_part hS) hsub]
    exact ⟨fun h => h.2.2, fun h => ⟨hx, hy, h⟩⟩
  refine ⟨restr S (sSup B), hT, ?_, hTs⟩
  have hm : AllMeet S (partitionDom (partitionStar (restr S (sSup B)))) := by
    rw [star_dom hT, hTd]
    intro x hx
    have hb : bmin S x ∈ B := by
      refine ⟨(mem_dom_fin hS).mp (bmin_PR hx).right, fun y hy h => ?_⟩
      have := bmin_le_of ((bmin_PR hx).trans (fin_part hS) h.symm)
      omega
    have := le_csSup hBbdd hb
    exact ⟨bmin S x, Nat.lt_succ_iff.mpr this, bmin_PR hx⟩
  have h1 := card_of_allMeet (star_isPartition hT) (fin_part hS) hTs hm
  rw [encard_partitionStar hT, hSc] at h1
  obtain ⟨k, hk⟩ := encard_coe_of_fin hT
  rw [hk] at h1 ⊢
  norm_cast at h1
  exact_mod_cast (by omega : k = n)

/-! ### The induction on the number of blocks

The theorem is proved in a relative form, below a given member `Z₀` of `C`, by induction on `n`. For `n = 0` the
only partition with no blocks is the empty one. In the step the Maiden plays the game of `C` from the empty finite
partition, making the colouring constant on `(T^*, ·)^(n+1)*` for every `n`-block `T` that the current stage
allows (`many_step`); since `C` is Ramsey, some run is defeated by a partition `Z ∈ C`. This colours the `n`-block
partitions `T` by the constant value on `(T^*, Z)^(n+1)*`, the induction hypothesis gives `X ⊑ Z` in `C` on which
that colouring is constant, and every `(n+1)`-block `S` with `S^* ⊑ X` lies in `(T^*, Z)^(n+1)*` for the `T` cut
off by `split_last`. -/

private lemma ramsey_aux {C : Set (Set (Set ℕ))} (hC : IsRamseyPartitionFamily C) {r : ℕ} (hr : 0 < r) :
    ∀ n (π : Set (Set ℕ) → Fin r), ∀ Z₀ ∈ C, ∃ X ∈ C, IsCoarserThan X Z₀ ∧
      ∃ j : Fin r, ∀ S ∈ xNStar X n, π S = j := by
  intro n
  induction n with
  | zero =>
    intro π Z₀ hZ₀
    refine ⟨Z₀, hZ₀, coarser_refl (inf_part (memC_inf hC hZ₀)), π ∅, fun S hS => ?_⟩
    have : S = ∅ := Set.encard_eq_zero.mp (by rw [hS.1.2]; rfl)
    rw [this]
  | succ n ih =>
    intro π Z₀ hZ₀
    classical
    have hZ₀i := memC_inf hC hZ₀
    let Rel : Set (Set ℕ) → Set (Set ℕ) → Set (Set ℕ) → Set (Set ℕ) → Prop := fun S _ _ X' =>
      ∀ T, T ∈ omegaFinPartitions → fd T = fd S → T.encard = n →
        IsCoarserThan (partitionStar T) (partitionStar S) →
        ∃ c : Fin r, ∀ U ∈ dualEllentuckStarNbhd (partitionStar T) X' (n + 1), π U = c
    have hE : (∅ : Set (Set ℕ)) ∈ omegaFinPartitions :=
      ⟨⟨by simp, by simp⟩, 0, by simp [partitionDom]⟩
    have hfd0 : fd (∅ : Set (Set ℕ)) = 0 := by simp [fd, partitionDom]
    have h0 : (∅ : Set (Set ℕ)) ∈ omegaFinPartitions ∧ Z₀ ∈ C ∧
        IsDualEllentuckPair (partitionStar ∅) Z₀ :=
      ⟨hE, hZ₀, (star_fin hE).1, hZ₀i, (coarser_star hE (inf_part hZ₀i)).mpr
        ⟨fun x _ hx => by omega, fun y hy => by omega⟩⟩
    have step : ∀ S X Y, S ∈ omegaFinPartitions →
        Y ∈ dualEllentuckNbhd (partitionStar S) X ∩ C →
        ∃ S' X', LegalNext C S Y S' X' ∧ S' ∈ omegaFinPartitions ∧ Rel S X S' X' := by
      rintro S X Y hS ⟨⟨hYi, hSY, hYX⟩, hYC⟩
      obtain ⟨hA, hAd⟩ := star_fin hS
      have hfin : {T : Set (Set ℕ) | T ∈ omegaFinPartitions ∧ fd T + 1 = fd (partitionStar S) ∧
          T.encard = n ∧ IsCoarserThan (partitionStar T) (partitionStar S)}.Finite := by
        apply ((Set.finite_Iio (fd S)).finite_subsets.finite_subsets).subset
        rintro T ⟨hT, hTd, -⟩ b hb
        have : b ⊆ partitionDom T := Set.subset_sUnion_of_mem hb
        rw [dom_fin hT, show fd T = fd S by omega] at this
        exact this
      obtain ⟨W, ⟨⟨hWi, hAW, hWY⟩, hWC⟩, hW⟩ := many_step hC π hA hfin.toFinset
        (fun T hT => (Set.Finite.mem_toFinset hfin).mp hT) Y hYC hSY
      obtain ⟨S', hS', -, hAS', hS'W, hS'c, -⟩ := ext_exists hWi hA hAW
      refine ⟨S', W, ⟨hS', hAS', ?_, fit_sub hS' hWi (inf_part hYi)
        (coarser_of_prec (star_isPartition hS') (inf_part hWi) hS'W) hWY, ⟨hWi, hS'W, hWY⟩, hWC⟩,
        hS', ?_⟩
      · rw [hS'c, encard_partitionStar hS]
      · intro T hT hTd hTc hTs
        exact hW T ((Set.Finite.mem_toFinset hfin).mpr ⟨hT, by rw [hAd, hTd], hTc, hTs⟩)
    obtain ⟨M, Xs, Z, hM0, hX0, hInv, hleg, hRel, hZC, hZn⟩ :=
      game_lemma hC (fun S _ => S ∈ omegaFinPartitions) Rel h0 hE step
    have hZi := memC_inf hC hZC
    have hstep : ∀ i, PrecEqPartition (partitionStar (M i)) (M (i + 1)) ∧
        (M (i + 1)).encard = (M i).encard + 1 := by
      intro i
      obtain ⟨Y, -, hl⟩ := hleg i
      exact ⟨hl.2.1, hl.2.2.1⟩
    let τ : Set (Set ℕ) → Fin r := fun T =>
      if h : ∃ c : Fin r, ∀ U ∈ dualEllentuckStarNbhd (partitionStar T) Z (n + 1), π U = c then
        h.choose
      else ⟨0, hr⟩
    obtain ⟨X, hXC, hXZ, j, hj⟩ := ih τ Z hZC
    have hXi := memC_inf hC hXC
    have hXZ' := (coarser_inf hXi (inf_part hZi)).mp hXZ
    refine ⟨X, hXC, ?_, j, ?_⟩
    · have h := (hZn 0).2.2
      rw [hX0] at h
      exact coarser_trans (inf_part hXi) (inf_part hZi) (inf_part hZ₀i)
        (by rw [inf_dom hXi, inf_dom hZi]) hXZ h
    · rintro S ⟨⟨hS, hSc⟩, hSX⟩
      obtain ⟨T, hT, hTc, hTS⟩ := split_last hS hSc
      obtain ⟨hTSd, hTSr, hTSb⟩ := (prec_star hT (fin_part hS)).mp hTS
      have hTlt : fd T < fd S := (mem_dom_fin hS).mp (hTSd (show fd T ∈ Iio (fd T + 1) by simp))
      obtain ⟨hSXr, -⟩ := (coarser_star hS (inf_part hXi)).mp hSX
      have hTX : IsCoarserThan (partitionStar T) X :=
        (coarser_star hT (inf_part hXi)).mpr
          ⟨fun x y hx hy h => (hTSr x y hx hy).mpr (hSXr x y (by omega) (by omega) h),
            fun y hy h => hTSb y hy (hSXr y (fd T) (by omega) (by omega) h)⟩
      have hbm : IsBM Z (fd T) := fun y hy h =>
        hTSb y hy (hSXr y (fd T) (by omega) (by omega) (hXZ' _ _ h))
      obtain ⟨i, hi⟩ := stage_lemma hInv hstep (fun i => (hZn i).2.1) hZi
        (by rw [hM0, hfd0]; exact Nat.zero_le _) hbm
      have hMs := star_fin (hInv i)
      have hMsd := hMs.2
      have hMsZ : PrecEqPartition (partitionStar (M i)) Z :=
        prec_trans (star_isPartition (hInv i)) (fin_part (hInv (i + 1))) (inf_part hZi)
          (hstep i).1 (hZn (i + 1)).2.1
      have hMsZ' := (prec_fin_inf hMs.1 hZi).mp hMsZ
      have hTX' := (coarser_fin (star_fin hT).1 (inf_part hXi)).mp hTX
      have hTd := (star_fin hT).2
      have hTM : IsCoarserThan (partitionStar T) (partitionStar (M i)) := by
        rw [coarser_fin (star_fin hT).1 (star_isPartition (hInv i))]
        intro x y hx hy h
        exact hTX' x y hx hy (hXZ' _ _ ((hMsZ' x y (by omega) (by omega)).mp h))
      obtain ⟨c, hc⟩ := hRel i T hT hi.symm hTc hTM
      obtain ⟨Y, -, hl⟩ := hleg i
      have hXs := memC_inf hC hl.2.2.2.2.2
      have hex : ∃ c : Fin r, ∀ U ∈ dualEllentuckStarNbhd (partitionStar T) Z (n + 1), π U = c :=
        ⟨c, fun U hU => hc U (star_sub hU hZi (inf_part hXs) (hZn (i + 1)).2.2)⟩
      have hτ : τ T = hex.choose := by simp only [τ, hex, ↓reduceDIte]
      rw [← hj T ⟨⟨hT, hTc⟩, hTX⟩, hτ]
      exact hex.choose_spec S ⟨⟨hS, hSc⟩, hTS, fit_sub hS hXi (inf_part hZi) hSX hXZ⟩

/-- Halbeisen 12.3. For a Ramsey partition-family `C` and positive `n` and `r`, every colouring of the finite
partitions with `n` blocks by `r` colours is constant on the star-neighbourhood `(X)^(n)*` of some member
`X ∈ C`. -/
theorem partition_ramsey_theorem {C : Set (Set (Set ℕ))} (hC : IsRamseyPartitionFamily C)
    {n r : ℕ} (hn : 0 < n) (hr : 0 < r) (col : Set (Set ℕ) → Fin r) :
    ∃ X ∈ C, X ∈ omegaInfPartitions ∧ ∃ j : Fin r, ∀ S ∈ xNStar X n, col S = j := by
  have _ := hn
  obtain ⟨Z₀, hZ₀⟩ := hC.1.1.1
  obtain ⟨X, hXC, -, j, hj⟩ := ramsey_aux hC hr n col Z₀ hZ₀
  exact ⟨X, hXC, memC_inf hC hXC, j, hj⟩

end Halbeisen
