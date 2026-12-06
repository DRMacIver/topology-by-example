/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Ch12.CarlsonAux

/-!
# Halbeisen 12.4: Carlson's Lemma

The item asserts that, for a fixed Ramsey partition-family `C`, every colouring of the finite partitions with
`n` blocks by `r` colours is monochromatic on the star-neighbourhood `(S₀, Xbar)^(n)*` of some infinite partition
`Xbar` in `C` lying in a given dual Ellentuck neighbourhood `(S₀, X₀)^ω` with `|S₀| = n`. The statement uses the
glossary notions `IsRamseyPartitionFamily`, `dualEllentuckNbhd`, `dualEllentuckStarNbhd` and `IsCDense`, and the
colouring is a total function on finite partitions whose values on `(ω)^(n)` are the only ones that matter. The
standing pair `(S₀, X₀)` of the notation is an explicit hypothesis, `IsDualEllentuckPair S₀ X₀`.

The item's statement reads "and `X ∈ 𝒞`" after the dual Ellentuck neighbourhood, with `X` appearing nowhere else.
The clause is read as `X₀ ∈ 𝒞`, the membership of the neighbourhood's own partition `X₀` in the family, and is
stated as the hypothesis `hX₀`; the conclusion forces it anyway, since `𝒞` is closed under refinement. Three
claims of the proof are stated as separate theorems, in the setting of the proof: the remark that some colour
class is dense in a neighbourhood, Claim 1, and the extension step left to the reader as Claim 4*. In Claim 4* the
book's density levels are corrected to the levels of the sets they concern (see its docstring).

The proof follows the book's plan: Claim 1 and the Hales–Jewett step of Claim 2 (through Mathlib's
`Combinatorics.Line.exists_mono_in_high_dimension`), then Claims 3 and 4, each Maiden strategy being turned into
a common refinement in `𝒞` of the moves of one run by the Ramsey property (`game_lemma`). Two points of the
book's argument are handled differently. In the game of `𝒞` each new finite partition must extend the star of
the previous one, while the partitions produced by Claim 3 may start their new block anywhere; the Maiden
therefore plays such a partition cut just before its new block, and the density obtained in Claim 3 carries
over to the neighbourhood of that cut (`split_var`, `dense_split`). Claim 4 is proved in the form needed by the
final game, with the stars made explicit (`claim4`). Claim 4* (`exists_extension_step`) is then derived from
the lemma itself, applied to `U^*` once for each `n`-block coarsening of `U^*`; its density hypothesis is not
needed for this.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

open CarlsonAux

/-! ### Lifting an `n`-block partition to an extension of `U^*` (used for Claim 4*) -/

/-- Let `U^* ≼ X̄` and let `V ∈ (S₀, X̄)^(n)*` reach beyond `Dom(U)`, with trace `ρ` on `Dom(U^*)`. Then `V` is the
meet `ρ ⊓ T` of `ρ` with some `T ∈ (U^*, X̄)^(|U^*|)*`. -/
private lemma lift_exists {S₀ U Xb V ρ : Set (Set ℕ)} {n : ℕ} (hS₀ : S₀ ∈ omegaFinPartitions)
    (hS₀n : S₀.encard = n) (hU : U ∈ omegaFinPartitions) (hS₀U : fd S₀ ≤ fd U)
    (hXb : Xb ∈ omegaInfPartitions) (hUX : PrecEqPartition (partitionStar U) Xb)
    (hV : V ∈ dualEllentuckStarNbhd S₀ Xb n) (hdV : fd U < fd V) (hρ : ρ ∈ omegaFinPartitions)
    (hρd : fd ρ = fd U + 1) (hρV : ∀ x y, x < fd U + 1 → y < fd U + 1 → (PR ρ x y ↔ PR V x y)) :
    ∃ T, T ∈ omegaFinPartitions ∧ T.encard = (partitionStar U).encard ∧
      PrecEqPartition (partitionStar U) T ∧ IsCoarserThan (partitionStar T) Xb ∧
      (∀ x y, x < fd ρ → y < fd ρ → PR T x y → PR ρ x y) ∧ meetP ρ T = V := by
  classical
  obtain ⟨⟨hVf, hVc⟩, hS₀V, hVX⟩ := hV
  set d := fd U
  have hXbd : ∀ z, z ∈ partitionDom Xb := fun z => by rw [inf_dom hXb]; trivial
  have hVX' := (coarser_star hVf (inf_part hXb)).mp hVX
  have hVm := allMeet_same hS₀ hVf.1 hS₀V (by rw [hVc, hS₀n])
  have hUs := star_fin hU
  have hUX' := (prec_fin_inf hUs.1 hXb).mp hUX
  rw [hUs.2] at hUX'
  let γ : ℕ → ℕ := fun x => if bmin Xb x ≤ d then bmin Xb x else bmin V x
  have hγ : ∀ x, x < fd V → γ x ≤ d ∧ PR V x (γ x) := by
    intro x hx
    by_cases h : bmin Xb x ≤ d
    · have hγx : γ x = bmin Xb x := by simp only [γ, h, ↓reduceIte]
      rw [hγx]
      refine ⟨h, hVX'.1 x _ hx (lt_of_le_of_lt (bmin_le (hXbd x)) hx) (bmin_PR (hXbd x))⟩
    · have hγx : γ x = bmin V x := by simp only [γ, h, ↓reduceIte]
      rw [hγx]
      obtain ⟨b, hb, hxb⟩ := hVm x ((mem_dom_fin hVf).mpr hx)
      have := bmin_le_of hxb
      exact ⟨by omega, bmin_PR ((mem_dom_fin hVf).mpr hx)⟩
  have hγsmall : ∀ x, x ≤ d → γ x = bmin Xb x ∧ PR (partitionStar U) x (γ x) := by
    intro x hx
    have hle := bmin_le (P := Xb) (hXbd x)
    have : bmin Xb x ≤ d := by omega
    have hγx : γ x = bmin Xb x := by simp only [γ, this, ↓reduceIte]
    rw [hγx]
    exact ⟨rfl, (hUX' x _ (by omega) (by omega)).mpr (bmin_PR (hXbd x))⟩
  let r : ℕ → ℕ → Prop := fun x y => PR V x y ∧ PR (partitionStar U) (γ x) (γ y)
  have hr : EqvOn (Iio (fd V)) r := by
    refine ⟨fun x hx => ⟨PR.refl ((mem_dom_fin hVf).mpr hx), PR.refl ?_⟩,
      fun _ _ _ _ h => ⟨h.1.symm, h.2.symm⟩,
      fun _ _ _ _ _ _ h1 h2 => ⟨h1.1.trans hVf.1 h2.1, h1.2.trans (star_isPartition hU) h2.2⟩⟩
    rw [mem_dom_fin hUs.1, hUs.2]
    have := (hγ x hx).1
    omega
  obtain ⟨hT, hTd⟩ := fin_of (isPartition_ofRel hr) (dom_ofRel hr)
  have hTPR : ∀ x y, PR (ofRel (Iio (fd V)) r) x y ↔ x < fd V ∧ y < fd V ∧ r x y :=
    fun x y => PR_ofRel hr
  have hUT : PrecEqPartition (partitionStar U) (ofRel (Iio (fd V)) r) := by
    rw [prec_fin_fin hUs.1 hT, hUs.2, hTd]
    refine ⟨by omega, fun x y hx hy => ?_⟩
    obtain ⟨-, hxγ⟩ := hγsmall x (by omega)
    obtain ⟨-, hyγ⟩ := hγsmall y (by omega)
    rw [hTPR]
    constructor
    · intro h
      refine ⟨by omega, by omega, hVX'.1 x y (by omega) (by omega) ((hUX' x y hx hy).mp h), ?_⟩
      exact (hxγ.symm.trans (star_isPartition hU) h).trans (star_isPartition hU) hyγ
    · rintro ⟨-, -, -, h⟩
      exact (hxγ.trans (star_isPartition hU) h).trans (star_isPartition hU) hyγ.symm
  have hTm : AllMeet (ofRel (Iio (fd V)) r) (Iio (d + 1)) := by
    intro x hx
    rw [mem_dom_fin hT, hTd] at hx
    obtain ⟨hγd, hxγ⟩ := hγ x hx
    obtain ⟨-, hγγ⟩ := hγsmall (γ x) hγd
    exact ⟨γ x, by simp only [Set.mem_Iio]; omega, (hTPR _ _).mpr ⟨hx, by omega, hxγ, hγγ⟩⟩
  have hFY : ∀ x y, x < fd ρ → y < fd ρ → PR (ofRel (Iio (fd V)) r) x y → PR ρ x y := by
    intro x y hx hy h
    rw [hρd] at hx hy
    exact (hρV x y hx hy).mpr ((hTPR x y).mp h).2.2.1
  refine ⟨_, hT, ?_, hUT, ?_, hFY, ?_⟩
  · apply card_of_allMeet hUs.1.1 hT.1 hUT
    rw [star_dom hU]
    exact hTm
  · rw [coarser_star hT (inf_part hXb), hTd]
    refine ⟨fun x y hx hy h => (hTPR x y).mpr ⟨hx, hy, hVX'.1 x y hx hy h, ?_⟩, hVX'.2⟩
    have hγeq : γ x = γ y := by
      simp only [γ, bmin_congr (inf_part hXb) h, bmin_congr hVf.1 (hVX'.1 x y hx hy h)]
    rw [hγeq]
    exact PR.refl (by rw [mem_dom_fin hUs.1, hUs.2]; have := (hγ y hy).1; omega)
  · have hρp := hρ.1
    apply eq_of_PR (meet_part hρ hT.1 hFY) hVf.1
    intro x y
    rw [meet_PR hρ hT.1 hFY, mem_dom_fin hT, mem_dom_fin hT, hTd]
    constructor
    · rintro ⟨hx, hy, h | ⟨a, ha, b, hb, hax, hby, hab⟩⟩
      · exact ((hTPR x y).mp h).2.2.1
      · rw [hρd] at ha hb
        exact ((((hTPR a x).mp hax).2.2.1.symm.trans hVf.1 ((hρV a b ha hb).mp hab)).trans hVf.1
          ((hTPR b y).mp hby).2.2.1)
    · intro h
      have hx := (mem_dom_fin hVf).mp h.left
      have hy := (mem_dom_fin hVf).mp h.right
      obtain ⟨hγx, hxγ⟩ := hγ x hx
      obtain ⟨hγy, hyγ⟩ := hγ y hy
      obtain ⟨-, hγγx⟩ := hγsmall (γ x) hγx
      obtain ⟨-, hγγy⟩ := hγsmall (γ y) hγy
      refine ⟨hx, hy, Or.inr ⟨γ x, by rw [hρd]; omega, γ y, by rw [hρd]; omega, ?_, ?_, ?_⟩⟩
      · exact ((hTPR _ _).mpr ⟨hx, by omega, hxγ, hγγx⟩).symm
      · exact ((hTPR _ _).mpr ⟨hy, by omega, hyγ, hγγy⟩).symm
      · exact (hρV _ _ (by omega) (by omega)).mpr ((hxγ.symm.trans hVf.1 h).trans hVf.1 hyγ)

/-- A coarsening in `(S₀, T)^n` of a partition `T` fitting `X` lies in `(S₀, X)^(n)*`, with the domain of `T`. -/
private lemma fbs_star {S₀ T V X : Set (Set ℕ)} {n : ℕ} (hT : T ∈ omegaFinPartitions)
    (hX : IsPartition X) (hTX : IsCoarserThan (partitionStar T) X) (hV : V ∈ finiteBlockSet S₀ T n) :
    V ∈ dualEllentuckStarNbhd S₀ X n ∧ fd V = fd T := by
  obtain ⟨hVf, hVd, hS₀V, hVT, hVc⟩ := hV
  have hfd : fd V = fd T := by simp only [fd, hVd]
  exact ⟨⟨⟨hVf, hVc⟩, hS₀V, fit_of_coarser hT hVf hX hfd hVT hTX⟩, hfd⟩
/-- Halbeisen 12.4. Carlson's Lemma: for a Ramsey partition-family `C`, an `r`-colouring of the finite partitions
with `n` blocks, and a dual Ellentuck neighbourhood `(S₀, X₀)^ω` with `|S₀| = n` and `X₀ ∈ 𝒞`, some infinite
partition `Xbar` in `C` and in `(S₀, X₀)^ω` has a monochromatic star-neighbourhood `(S₀, Xbar)^(n)*`. -/
theorem carlson_lemma (C : Set (Set (Set ℕ))) (hC : IsRamseyPartitionFamily C)
    (r n : ℕ) (hr : 0 < r) (hn : 0 < n) (colour : Set (Set ℕ) → Fin r)
    (S₀ X₀ : Set (Set ℕ)) (hS₀ : IsDualEllentuckPair S₀ X₀) (hcard : S₀.encard = (n : ℕ∞)) (hX₀ : X₀ ∈ C) :
    ∃ Xbar ∈ dualEllentuckNbhd S₀ X₀ ∩ C, ∃ c : Fin r, ∀ U ∈ dualEllentuckStarNbhd S₀ Xbar n, colour U = c := by
  have _ := hr
  obtain ⟨c, X', ⟨⟨hX'i, hSX', hX'X⟩, hX'C⟩, hd⟩ :=
    colour_dense_aux hC r n colour S₀ X₀ hS₀ hcard hX₀
  have hpos : 0 < fd S₀ := pos_fd hS₀.1 (Set.encard_pos.mp (by rw [hcard]; exact_mod_cast hn))
  obtain ⟨Xb, ⟨⟨hXbi, hSXb, hXbX'⟩, hXbC⟩, hall⟩ := core hC hS₀.1 hpos hcard hX'C
    (coarser_of_prec hS₀.1.1 (inf_part hX'i) hSX') _ hd
  exact ⟨Xb, ⟨nbhd_sub ⟨hXbi, hSXb, hXbX'⟩ hX'i (inf_part hS₀.2.1) hX'X, hXbC⟩, c,
    fun U hU => (hall U hU).2⟩

/-- Halbeisen 12.4 (within the proof, unnumbered: colour_class_dense). In the setting of the lemma (so with
`X₀ ∈ 𝒞`), for every colouring of the finite partitions with `n` blocks by `r` colours, some colour `c` and some
`X'` in `(S₀, X₀)^ω ∩ 𝒞` make the set of `n`-block partitions of that colour `𝒞`-dense in `(S₀, X')^(n)*`. -/
theorem exists_colour_class_dense (C : Set (Set (Set ℕ))) (hC : IsRamseyPartitionFamily C)
    (r n : ℕ) (hr : 0 < r) (hn : 0 < n) (colour : Set (Set ℕ) → Fin r)
    (S₀ X₀ : Set (Set ℕ)) (hS₀ : IsDualEllentuckPair S₀ X₀) (hcard : S₀.encard = (n : ℕ∞)) (hX₀ : X₀ ∈ C) :
    ∃ c : Fin r, ∃ X' ∈ dualEllentuckNbhd S₀ X₀ ∩ C,
      IsCDense C S₀ X' n {U | U ∈ omegaFiniteNBlocks n ∧ colour U = c} := by
  have _ := hr
  have _ := hn
  exact colour_dense_aux hC r n colour S₀ X₀ hS₀ hcard hX₀

/-- Halbeisen 12.4 (within the proof, Claim 1). In the setting of the proof, where the set `D₀ ⊆ (ω)^(n)` is
`𝒞`-dense in `(S₀, X₀)^(n)*`, there are `Z₀` in `(S₀, X₀)^ω ∩ 𝒞` and `Stilde` in `(S₀, Z₀)^(<ω)*` such that for
every `S` in `(Stilde, Z₀)^(<ω)*` some member of `D₀` lies in `(S₀, S)^n`. -/
theorem exists_coarsening_hitting_D0 (C : Set (Set (Set ℕ))) (hC : IsRamseyPartitionFamily C)
    (n : ℕ) (hn : 0 < n) (S₀ X₀ : Set (Set ℕ)) (hS₀ : IsDualEllentuckPair S₀ X₀)
    (hcard : S₀.encard = (n : ℕ∞)) (hX₀ : X₀ ∈ C)
    (D₀ : Set (Set (Set ℕ))) (hD₀n : D₀ ⊆ omegaFiniteNBlocks n) (hD₀ : IsCDense C S₀ X₀ n D₀) :
    ∃ Z₀ ∈ dualEllentuckNbhd S₀ X₀ ∩ C, ∃ Stilde ∈ dualEllentuckStarNbhdLt S₀ Z₀,
      ∀ S ∈ dualEllentuckStarNbhdLt Stilde Z₀, (finiteBlockSet S₀ S n ∩ D₀).Nonempty := by
  have _ := hD₀n
  have hFY := (coarser_fin hS₀.1 (inf_part hS₀.2.1)).mp hS₀.2.2
  obtain ⟨⟨hWi, hSW, hWX⟩, hWC⟩ := meet_nbhd hC hS₀.1 hX₀ hS₀.2.2
  have hpos : 0 < fd S₀ := pos_fd hS₀.1 (Set.encard_pos.mp (by rw [hcard]; exact_mod_cast hn))
  obtain ⟨Z₀, ⟨hZ₀, hZ₀C⟩, St, hSt, hall⟩ := claim1 hC hS₀.1 hpos hWC hSW n D₀
    (dense_mono hD₀ hWi (inf_part hS₀.2.1) hWX)
  exact ⟨Z₀, ⟨nbhd_sub hZ₀ hWi (inf_part hS₀.2.1) hWX, hZ₀C⟩, St, hSt, hall⟩

/-- Halbeisen 12.4 (within the proof, Claim 4*, left to the reader). In the setting of the proof (`D₀ ⊆ (ω)^(n)`
is `𝒞`-dense in `(S₀, X₀)^(n)*`), let `U` lie in `(S₀, X₀)^(n+i)*` with `(S₀, U)^n ⊆ D₀`, and let `Y` lie in
`(U*, X₀)^ω ∩ 𝒞` be such that the partitions `T` of `(U, Y)^(n+i+1)*` with `(S₀, T)^n ⊆ D₀` are `𝒞`-dense in
`(U, Y)^(n+i+1)*`. Then there are `U'` in `(U*, Y)^(n+i+1)*` and `X` in `(U'*, Y)^ω ∩ 𝒞` such that the analogous set
of `(U', X)^(n+i+2)*` is `𝒞`-dense in `(U', X)^(n+i+2)*` and `(S₀, U')^n ⊆ D₀`. The book's statement takes both
densities at the level `(n+1)*`, which agrees with the levels of the sets only for `i = 0` (Claim 4); each density
is taken here at the level of the set it concerns, as in the proof's sets `E_{i+1}`. -/
theorem exists_extension_step (C : Set (Set (Set ℕ))) (hC : IsRamseyPartitionFamily C)
    (n i : ℕ) (hn : 0 < n) (S₀ X₀ : Set (Set ℕ)) (hS₀ : IsDualEllentuckPair S₀ X₀)
    (hcard : S₀.encard = (n : ℕ∞)) (hX₀ : X₀ ∈ C)
    (D₀ : Set (Set (Set ℕ))) (hD₀n : D₀ ⊆ omegaFiniteNBlocks n) (hD₀ : IsCDense C S₀ X₀ n D₀)
    (U Y : Set (Set ℕ))
    (hU : U ∈ dualEllentuckStarNbhd S₀ X₀ (n + i)) (hUD : ∀ V ∈ finiteBlockSet S₀ U n, V ∈ D₀)
    (hY : Y ∈ dualEllentuckNbhd (partitionStar U) X₀ ∩ C)
    (hdense : IsCDense C U Y (n + i + 1)
      {T | T ∈ dualEllentuckStarNbhd U Y (n + i + 1) ∧ ∀ V ∈ finiteBlockSet S₀ T n, V ∈ D₀}) :
    ∃ U' ∈ dualEllentuckStarNbhd (partitionStar U) Y (n + i + 1),
      ∃ X ∈ dualEllentuckNbhd (partitionStar U') Y ∩ C,
        IsCDense C U' X (n + i + 2)
          {T | T ∈ dualEllentuckStarNbhd U' X (n + i + 2) ∧ ∀ V ∈ finiteBlockSet S₀ T n, V ∈ D₀} ∧
        ∀ V ∈ finiteBlockSet S₀ U' n, V ∈ D₀ := by
  classical
  have _ := hD₀n
  have _ := hdense
  have _ := hUD
  have _ := hn
  have _ := hX₀
  obtain ⟨⟨hUf, hUc⟩, hS₀U, -⟩ := hU
  obtain ⟨⟨hYi, hUY, hYX₀⟩, hYC⟩ := hY
  have hUs := star_fin hUf
  have hUsc : (partitionStar U).encard = ((n + i + 1 : ℕ) : ℕ∞) := by
    rw [encard_partitionStar hUf, hUc]
    push_cast
    rfl
  have hS₀Ud := (prec_fin_fin hS₀.1 hUf).mp hS₀U
  have hX₀i := hS₀.2.1
  -- the `n`-block coarsenings of `U^*` extending `S₀`
  let R : Set (Set (Set ℕ)) := finiteBlockSet S₀ (partitionStar U) n
  have hRfin : R.Finite := by
    apply ((Set.finite_Iio (fd U + 1)).finite_subsets.finite_subsets).subset
    intro ρ hρ b hb
    have : b ⊆ partitionDom ρ := Set.subset_sUnion_of_mem hb
    rw [hρ.2.1, star_dom hUf] at this
    exact this
  let χ : Set (Set ℕ) → Set (Set ℕ) → Fin 2 := fun ρ T => if meetP ρ T ∈ D₀ then 1 else 0
  -- Carlson's Lemma for each pattern in turn
  have hiter : ∀ F : Finset (Set (Set ℕ)), ↑F ⊆ R →
      ∃ Xb ∈ dualEllentuckNbhd (partitionStar U) Y ∩ C, ∀ ρ ∈ F, ∃ c : Fin 2,
        ∀ T ∈ dualEllentuckStarNbhd (partitionStar U) Xb (n + i + 1), χ ρ T = c := by
    intro F
    induction F using Finset.induction_on with
    | empty =>
      intro _
      exact ⟨Y, ⟨⟨hYi, hUY, coarser_refl (inf_part hYi)⟩, hYC⟩, fun ρ hρ => absurd hρ (by simp)⟩
    | insert ρ F hρF ih =>
      intro hsub
      obtain ⟨Xb, ⟨⟨hXbi, hUXb, hXbY⟩, hXbC⟩, hall⟩ := ih (fun x hx => hsub (by simp [hx]))
      obtain ⟨Xb', ⟨⟨hXb'i, hUXb', hXb'Xb⟩, hXb'C⟩, c, hc⟩ := carlson_lemma C hC 2 (n + i + 1)
        (by norm_num) (by omega) (χ ρ) (partitionStar U) Xb
        ⟨hUs.1, hXbi, coarser_of_prec (star_isPartition hUf) (inf_part hXbi) hUXb⟩ hUsc hXbC
      refine ⟨Xb', ⟨⟨hXb'i, hUXb', coarser_trans (inf_part hXb'i) (inf_part hXbi) (inf_part hYi)
        (by rw [inf_dom hXb'i, inf_dom hXbi]) hXb'Xb hXbY⟩, hXb'C⟩, fun ρ' hρ' => ?_⟩
      rcases Finset.mem_insert.mp hρ' with rfl | hρ'
      · exact ⟨c, hc⟩
      · obtain ⟨c', hc'⟩ := hall ρ' hρ'
        exact ⟨c', fun T hT => hc' T (star_sub hT hXb'i (inf_part hXbi) hXb'Xb)⟩
  obtain ⟨Xb, ⟨⟨hXbi, hUXb, hXbY⟩, hXbC⟩, hmono⟩ := hiter hRfin.toFinset (by simp)
  have hXbX₀ : IsCoarserThan Xb X₀ := coarser_trans (inf_part hXbi) (inf_part hYi) (inf_part hX₀i)
    (by rw [inf_dom hXbi, inf_dom hYi]) hXbY hYX₀
  have hS₀Xb : PrecEqPartition S₀ Xb := prec_trans hS₀.1.1 (star_isPartition hUf) (inf_part hXbi)
    (prec_to_star hS₀.1 hUf hS₀U) hUXb
  have hUXb' := (prec_fin_inf hUs.1 hXbi).mp hUXb
  rw [hUs.2] at hUXb'
  -- every member of `(S₀, X̄)^(n)*` beyond `Dom(U)` lies in `D₀`
  have hgood : ∀ V ∈ dualEllentuckStarNbhd S₀ Xb n, fd U < fd V → V ∈ D₀ := by
    intro V hV hdV
    obtain ⟨⟨hVf, hVc⟩, hS₀V, hVXb⟩ := hV
    have hVXb' := (coarser_star hVf (inf_part hXbi)).mp hVXb
    have hVm := allMeet_same hS₀.1 hVf.1 hS₀V (by rw [hVc, hcard])
    have hle : Iio (fd U + 1) ⊆ partitionDom V := by
      intro z hz
      rw [mem_dom_fin hVf]
      simp only [Set.mem_Iio] at hz
      omega
    obtain ⟨hρ, hρd⟩ := restr_fin hVf.1 hle
    have hρPR : ∀ x y, PR (restr V (fd U + 1)) x y ↔ x < fd U + 1 ∧ y < fd U + 1 ∧ PR V x y :=
      fun x y => restr_PR hVf.1 hle
    have hS₀Vd := (prec_fin_fin hS₀.1 hVf).mp hS₀V
    have hS₀ρ : PrecEqPartition S₀ (restr V (fd U + 1)) := by
      rw [prec_fin_fin hS₀.1 hρ, hρd]
      refine ⟨by omega, fun x y hx hy => ?_⟩
      rw [hS₀Vd.2 x y hx hy, hρPR]
      exact ⟨fun h => ⟨by omega, by omega, h⟩, fun h => h.2.2⟩
    have hρm : AllMeet (restr V (fd U + 1)) (Iio (fd S₀)) := by
      intro x hx
      rw [mem_dom_fin hρ, hρd] at hx
      obtain ⟨b, hb, hxb⟩ := hVm x ((mem_dom_fin hVf).mpr (by omega))
      exact ⟨b, hb, (hρPR x b).mpr ⟨hx, by omega, hxb⟩⟩
    have hρR : restr V (fd U + 1) ∈ R := by
      refine ⟨hρ, by rw [dom_fin hρ, star_dom hUf, hρd], hS₀ρ, ?_, ?_⟩
      · rw [coarser_fin hρ (star_isPartition hUf), hρd]
        intro x y hx hy h
        exact (hρPR x y).mpr ⟨hx, hy, hVXb'.1 x y (by omega) (by omega) ((hUXb' x y hx hy).mp h)⟩
      · rw [card_of_allMeet hS₀.1.1 hρ.1 hS₀ρ (by rw [dom_fin hS₀.1]; exact hρm), hcard]
    set ρ := restr V (fd U + 1) with hρ_def
    obtain ⟨c, hc⟩ := hmono ρ (by simpa using hρR)
    -- the colour of the pattern `ρ` is `1`
    have hρXb : IsCoarserThan ρ Xb := by
      rw [coarser_fin hρ (inf_part hXbi), hρd]
      intro x y hx hy h
      exact (hρPR x y).mpr ⟨hx, hy, hVXb'.1 x y (by omega) (by omega) h⟩
    obtain ⟨⟨hY'i, hρY', hY'Xb⟩, hY'C⟩ := meet_nbhd hC hρ hXbC hρXb
    have hY'X₀ : IsCoarserThan (meetP ρ Xb) X₀ := coarser_trans (inf_part hY'i) (inf_part hXbi)
      (inf_part hX₀i) (by rw [inf_dom hY'i, inf_dom hXbi]) hY'Xb hXbX₀
    obtain ⟨V', ⟨⟨hV'f, hV'c⟩, hS₀V', hV'Y'⟩, hV'D⟩ := hD₀ (meetP ρ Xb)
      ⟨⟨hY'i, prec_trans hS₀.1.1 hρ.1 (inf_part hY'i) hS₀ρ hρY', hY'X₀⟩, hY'C⟩
    have hV'Xb : IsCoarserThan (partitionStar V') Xb := fit_sub hV'f hY'i (inf_part hXbi) hV'Y' hY'Xb
    have hdV' : fd U < fd V' := by
      have := stage_ge hρ hY'i hρY' hρm ((prec_fin_fin hS₀.1 hV'f).mp hS₀V').1
        (bm_of_fit hV'f (inf_part hY'i) hV'Y')
      omega
    have hρY'' := (prec_fin_inf hρ hY'i).mp hρY'
    rw [hρd] at hρY''
    have hV'Y'' := (coarser_star hV'f (inf_part hY'i)).mp hV'Y'
    have hS₀V'd := (prec_fin_fin hS₀.1 hV'f).mp hS₀V'
    have hS₀ρd := (prec_fin_fin hS₀.1 hρ).mp hS₀ρ
    have hρV' : ∀ x y, x < fd U + 1 → y < fd U + 1 → (PR ρ x y ↔ PR V' x y) := by
      intro x y hx hy
      constructor
      · intro h
        exact hV'Y''.1 x y (by omega) (by omega) ((hρY'' x y hx hy).mp h)
      · intro h
        obtain ⟨a, ha, hxa⟩ := hρm x ((mem_dom_fin hρ).mpr (by omega))
        obtain ⟨b, hb, hyb⟩ := hρm y ((mem_dom_fin hρ).mpr (by omega))
        simp only [Set.mem_Iio] at ha hb
        have hV'xa := hV'Y''.1 x a (by omega) (by omega) ((hρY'' x a hx (by omega)).mp hxa)
        have hV'yb := hV'Y''.1 y b (by omega) (by omega) ((hρY'' y b hy (by omega)).mp hyb)
        have hab : PR V' a b := (hV'xa.symm.trans hV'f.1 h).trans hV'f.1 hV'yb
        have hab' : PR ρ a b := (hS₀ρd.2 a b ha hb).mp ((hS₀V'd.2 a b ha hb).mpr hab)
        exact (hxa.trans hρ.1 hab').trans hρ.1 hyb.symm
    obtain ⟨T', hT'f, hT'c, hUT', hT'Xb, -, hT'eq⟩ := lift_exists hS₀.1 hcard hUf hS₀Ud.1 hXbi hUXb
      ⟨⟨hV'f, hV'c⟩, hS₀V', hV'Xb⟩ hdV' hρ hρd hρV'
    have hc1 : c = 1 := by
      rw [← hc T' ⟨⟨hT'f, by rw [hT'c, hUsc]⟩, hUT', hT'Xb⟩]
      simp [χ, hT'eq, hV'D]
    -- now `V` itself
    have hρV : ∀ x y, x < fd U + 1 → y < fd U + 1 → (PR ρ x y ↔ PR V x y) := by
      intro x y hx hy
      rw [hρPR]
      exact ⟨fun h => h.2.2, fun h => ⟨hx, hy, h⟩⟩
    obtain ⟨T, hTf, hTc, hUT, hTXb, -, hTeq⟩ := lift_exists hS₀.1 hcard hUf hS₀Ud.1 hXbi hUXb
      ⟨⟨hVf, hVc⟩, hS₀V, hVXb⟩ hdV hρ hρd hρV
    have := hc T ⟨⟨hTf, by rw [hTc, hUsc]⟩, hUT, hTXb⟩
    rw [hc1] at this
    simp only [χ] at this
    split_ifs at this with hmem
    · rw [← hTeq]
      exact hmem
    · exact absurd this (by decide)
  -- the conclusion
  obtain ⟨U', hU'mem, hU'Xb, hUU'd, -⟩ := star_nonempty hUs.1 hXbi hUXb hUsc
  obtain ⟨⟨hU'f, hU'c⟩, hUU', hU'fit⟩ := hU'mem
  rw [hUs.2] at hUU'd
  refine ⟨U', ⟨⟨hU'f, hU'c⟩, hUU', fit_sub hU'f hXbi (inf_part hYi) hU'fit hXbY⟩, Xb,
    ⟨⟨hXbi, hU'Xb, hXbY⟩, hXbC⟩, ?_, ?_⟩
  · rintro Y'' ⟨⟨hY''i, hU'Y'', hY''Xb⟩, hY''C⟩
    obtain ⟨T₁, ⟨⟨hT₁f, hT₁c⟩, hU'T₁, -⟩, hT₁Y'', hU'T₁d, -⟩ :=
      star_nonempty hU'f hY''i hU'Y'' hU'c
    obtain ⟨T₂, hT₂f, hT₁T₂d, hT₁T₂, hT₂Y'', hT₂c, -⟩ := ext_exists hY''i (star_fin hT₁f).1 hT₁Y''
    rw [(star_fin hT₁f).2] at hT₁T₂d
    have hU'T₂ : PrecEqPartition U' T₂ := prec_trans hU'f.1 hT₁f.1 hT₂f.1 hU'T₁
      (prec_trans hT₁f.1 (star_isPartition hT₁f) hT₂f.1 (prec_star_self hT₁f) hT₁T₂)
    have hT₂fit : IsCoarserThan (partitionStar T₂) Y'' :=
      coarser_of_prec (star_isPartition hT₂f) (inf_part hY''i) hT₂Y''
    have hT₂c' : T₂.encard = ((n + i + 2 : ℕ) : ℕ∞) := by
      rw [hT₂c, encard_partitionStar hT₁f, hT₁c]
      push_cast
      ring
    refine ⟨T₂, ⟨⟨hT₂f, hT₂c'⟩, hU'T₂, hT₂fit⟩, ⟨⟨hT₂f, hT₂c'⟩, hU'T₂,
      fit_sub hT₂f hY''i (inf_part hXbi) hT₂fit hY''Xb⟩, fun V hV => ?_⟩
    obtain ⟨hVs, hVd⟩ := fbs_star hT₂f (inf_part hXbi)
      (fit_sub hT₂f hY''i (inf_part hXbi) hT₂fit hY''Xb) hV
    exact hgood V hVs (by omega)
  · intro V hV
    obtain ⟨hVs, hVd⟩ := fbs_star hU'f (inf_part hXbi)
      (coarser_of_prec (star_isPartition hU'f) (inf_part hXbi) hU'Xb) hV
    exact hgood V hVs (by omega)

end Halbeisen
