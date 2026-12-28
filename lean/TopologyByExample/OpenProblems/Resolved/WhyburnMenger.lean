/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Theorems.MillerProductPrinciples
import TopologyByExample.OpenProblems.DefinitionBridges
import TopologyByExample.Theorems.MillerConsequences
import TopologyByExample.Theorems.ProjectiveSizes

/-!
# Metrizable spaces with a Whyburn function space

Let `X` be a separable metrizable space such that `C_p(X)` is a Whyburn space. Then `X` has the
Menger property. Given a sequence of open covers without finite subcovers, let `V n i` be the union
of the first `i` members of the `n`-th cover. There are continuous functions which are `1` off
`V n i` and, for fixed `n`, converge pointwise to `0`. After adding the constants `1 / (n + 1)` we
obtain a set of functions which has the zero function in its closure. If a subset of it has only
the zero function as an additional limit, then it contains finitely many functions for each `n`,
and this gives the required finite subfamilies. The result is due to Tkachuk and Yaschenko
(Comment. Math. Univ. Carolin. 42 (2001)) for paracompact spaces.

In the Miller model finite products of metrizable spaces with the Menger property have the Menger
property, by a theorem of Zdomskyy. So there all finite powers of `X` have the Menger property.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.WhyburnMenger

open TkachukCpOpenProblems

section Menger

variable {X : Type} [PseudoMetricSpace X]

/-- A function which is `1` off `V` and small at points far from the complement of `V`. -/
private noncomputable def bump (V : Set X) (i : ℕ) (x : X) : ℝ :=
  max 0 (1 - i * Metric.infDist x Vᶜ)

private theorem continuous_bump (V : Set X) (i : ℕ) : Continuous (bump V i) :=
  continuous_const.max (continuous_const.sub
    (continuous_const.mul (Metric.continuous_infDist_pt _)))

private theorem bump_nonneg (V : Set X) (i : ℕ) (x : X) : 0 ≤ bump V i x := le_max_left _ _

private theorem bump_of_notMem {V : Set X} (i : ℕ) {x : X} (hx : x ∉ V) : bump V i x = 1 := by
  simp [bump, Metric.infDist_zero_of_mem (mem_compl hx)]

private theorem tendsto_bump {V : ℕ → Set X} (hV : ∀ i, IsOpen (V i)) (hm : Monotone V)
    (hne : ∀ i, V i ≠ univ) {x : X} (hx : ∃ i, x ∈ V i) :
    Tendsto (fun i ↦ bump (V i) i x) atTop (𝓝 0) := by
  obtain ⟨k, hk⟩ := hx
  have hpos : 0 < Metric.infDist x (V k)ᶜ :=
    ((hV k).isClosed_compl.notMem_iff_infDist_pos (nonempty_compl.mpr (hne k))).mp
      (not_not.mpr hk)
  obtain ⟨m, hmk⟩ := exists_nat_gt (Metric.infDist x (V k)ᶜ)⁻¹
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop (max m k)] with i hi
  have h1 : Metric.infDist x (V k)ᶜ ≤ Metric.infDist x (V i)ᶜ :=
    Metric.infDist_le_infDist_of_subset (compl_subset_compl.mpr (hm (le_of_max_le_right hi)))
      (nonempty_compl.mpr (hne i))
  have h2 : (m : ℝ) ≤ i := by exact_mod_cast le_of_max_le_left hi
  have h3 : 1 ≤ (i : ℝ) * Metric.infDist x (V i)ᶜ := by
    calc 1 = (Metric.infDist x (V k)ᶜ)⁻¹ * Metric.infDist x (V k)ᶜ :=
          (inv_mul_cancel₀ hpos.ne').symm
      _ ≤ i * Metric.infDist x (V i)ᶜ :=
          mul_le_mul (hmk.le.trans h2) h1 hpos.le (Nat.cast_nonneg i)
  rw [bump, max_eq_left (by linarith)]

end Menger

/-- A sequence of increasing open covers without finite subcovers of a space with a Whyburn
function space can be diagonalized. -/
private theorem exists_bound {X : Type} [PseudoMetricSpace X] (hW : IsWhyburnSpace (CpSpace X))
    (V : ℕ → ℕ → Set X) (hV : ∀ n i, IsOpen (V n i)) (hm : ∀ n, Monotone (V n))
    (hne : ∀ n i, V n i ≠ univ) (hc : ∀ n x, ∃ i, x ∈ V n i) :
    ∃ f : ℕ → ℕ, ∀ x, ∃ n, x ∈ V n (f n) := by
  let c (n : ℕ) : CpSpace X := ⟨fun _ ↦ 1 / ((n : ℝ) + 1), continuous_const⟩
  let φ (n i : ℕ) : CpSpace X :=
    ⟨fun x ↦ 1 / ((n : ℝ) + 1) + bump (V n i) i x, continuous_const.add (continuous_bump _ _)⟩
  let z : CpSpace X := ⟨fun _ ↦ 0, continuous_const⟩
  have hcpos (n : ℕ) : 0 < 1 / ((n : ℝ) + 1) := Nat.one_div_pos_of_nat
  have hlim (n : ℕ) : Tendsto (φ n) atTop (𝓝 (c n)) := by
    refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)
    have h := (tendsto_bump (hV n) (hm n) (hne n) (hc n x)).const_add (1 / ((n : ℝ) + 1))
    rwa [add_zero] at h
  have hclim : Tendsto c atTop (𝓝 z) :=
    tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun _ ↦ tendsto_one_div_add_atTop_nhds_zero_nat)
  obtain ⟨x₀⟩ : Nonempty X := by
    by_contra h
    have := not_nonempty_iff.mp h
    exact hne 0 0 (Subsingleton.elim _ _)
  let A : Set (CpSpace X) := {g | ∃ n i, g = φ n i}
  have hzA : z ∈ closure A \ A := by
    constructor
    · refine isClosed_closure.mem_of_tendsto hclim (.of_forall fun n ↦ ?_)
      exact mem_closure_of_tendsto (hlim n) (.of_forall fun i ↦ ⟨n, i, rfl⟩)
    · rintro ⟨n, i, h⟩
      have h1 : (0 : ℝ) = 1 / ((n : ℝ) + 1) + bump (V n i) i x₀ :=
        congrFun (congrArg Subtype.val h) x₀
      linarith [hcpos n, bump_nonneg (V n i) i x₀]
  obtain ⟨B, hBA, hB⟩ := hW A z hzA
  have hfin (n : ℕ) : {i | φ n i ∈ B}.Finite := by
    by_contra hinf
    have hfr : ∃ᶠ i in atTop, φ n i ∈ B := Nat.frequently_atTop_iff_infinite.mpr hinf
    have h1 : c n ∈ closure B := mem_closure_of_frequently_of_tendsto hfr (hlim n)
    by_cases h2 : c n ∈ B
    · obtain ⟨m, i, h⟩ := hBA h2
      obtain ⟨x, hx⟩ := nonempty_compl.mpr (hne m i)
      have h3 : 1 / ((n : ℝ) + 1) = 1 / ((m : ℝ) + 1) + bump (V m i) i x :=
        congrFun (congrArg Subtype.val h) x
      rw [bump_of_notMem i hx] at h3
      have h4 : 1 / ((n : ℝ) + 1) ≤ 1 := by
        rw [div_le_one (by positivity)]
        linarith [Nat.cast_nonneg (α := ℝ) n]
      linarith [hcpos m]
    · have h3 : c n ∈ closure B \ B := ⟨h1, h2⟩
      rw [hB] at h3
      have h4 : 1 / ((n : ℝ) + 1) = 0 := congrFun (congrArg Subtype.val h3) x₀
      exact (hcpos n).ne' h4
  choose f hf using fun n ↦ (hfin n).bddAbove
  refine ⟨f, fun x ↦ ?_⟩
  have hzB : z ∈ closure B := by
    have : z ∈ closure B \ B := hB ▸ mem_singleton z
    exact this.1
  have hev : Continuous fun g : CpSpace X ↦ g.val x :=
    (continuous_apply x).comp continuous_subtypeVal
  obtain ⟨g, hg, hgB⟩ := mem_closure_iff.mp hzB _ (isOpen_Iio.preimage hev)
    (show (0 : ℝ) < 1 from one_pos)
  obtain ⟨n, i, rfl⟩ := hBA hgB
  refine ⟨n, hm n (hf n hgB) ?_⟩
  by_contra hx
  have h1 : 1 / ((n : ℝ) + 1) + bump (V n i) i x < 1 := hg
  rw [bump_of_notMem i hx] at h1
  linarith [hcpos n]

/-- A separable metrizable space with a Whyburn function space has the Menger property. -/
public theorem isMengerSpace {X : Type} [TopologicalSpace X] [T35Space X]
    [SecondCountableTopology X] (hW : IsWhyburnSpace (CpSpace X)) : IsMengerSpace X := by
  let _ := metrizableSpaceMetric X
  intro 𝒰 h𝒰
  by_cases hsub : ∃ n, ∃ F ⊆ 𝒰 n, F.Finite ∧ ⋃₀ F = univ
  · obtain ⟨n, F, hF, hfin, hcov⟩ := hsub
    obtain ⟨V, hV⟩ := (h𝒰 n).nonempty
    refine ⟨fun m ↦ {U | m = n ∧ U ∈ insert V F}, fun m ↦ ⟨?_, ?_⟩, ⟨⟨?_, fun x ↦ ?_, ?_⟩, ?_⟩⟩
    · exact (hfin.insert V).subset fun U hU ↦ hU.2
    · rintro U ⟨rfl, hU⟩
      exact insert_subset hV hF hU
    · exact ⟨V, mem_iUnion.mpr ⟨n, rfl, mem_insert _ _⟩⟩
    · obtain ⟨U, hU, hx⟩ := mem_sUnion.mp (hcov.symm.subset (mem_univ x))
      exact ⟨U, mem_iUnion.mpr ⟨n, rfl, mem_insert_of_mem _ hU⟩, hx⟩
    · rintro h
      obtain ⟨m, -, hU⟩ := mem_iUnion.mp h
      exact (h𝒰 n).not_univ (insert_subset hV hF hU)
    · intro U h
      obtain ⟨m, -, hU⟩ := mem_iUnion.mp h
      exact (h𝒰 n).isOpen U (insert_subset hV hF hU)
  push Not at hsub
  have hT (n : ℕ) : ∃ U : ℕ → Set X, (∀ i, U i ∈ 𝒰 n) ∧ ⋃ i, U i = univ := by
    have hcov : ⋃₀ 𝒰 n = univ := eq_univ_of_forall fun x ↦ (h𝒰 n).covers x
    obtain ⟨T, hT, hTU, hTc⟩ := isOpen_sUnion_countable (𝒰 n) (h𝒰 n).isOpen
    rw [hcov] at hTc
    obtain rfl | hne := T.eq_empty_or_nonempty
    · exact (hsub n ∅ (empty_subset _) finite_empty hTc).elim
    obtain ⟨U, rfl⟩ := hT.exists_eq_range hne
    exact ⟨U, fun i ↦ hTU (mem_range_self i), by rwa [sUnion_range] at hTc⟩
  choose U hU hUc using hT
  obtain ⟨f, hf⟩ := exists_bound hW (fun n i ↦ ⋃ j ∈ Iic i, U n j)
    (fun n i ↦ isOpen_biUnion fun j _ ↦ (h𝒰 n).isOpen _ (hU n j))
    (fun n i k hik ↦ biUnion_subset_biUnion_left (Iic_subset_Iic.mpr hik))
    (fun n i h ↦ hsub n (U n '' Iic i) (image_subset_iff.mpr fun j _ ↦ hU n j)
      ((finite_Iic i).image _) (by rwa [sUnion_image]))
    fun n x ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp ((hUc n).symm.subset (mem_univ x))
      exact ⟨i, mem_biUnion (mem_Iic.mpr le_rfl) hi⟩
  refine ⟨fun n ↦ U n '' Iic (f n), fun n ↦ ⟨(finite_Iic _).image _,
    image_subset_iff.mpr fun j _ ↦ hU n j⟩, ⟨⟨?_, fun x ↦ ?_, ?_⟩, ?_⟩⟩
  · exact ⟨U 0 0, mem_iUnion.mpr ⟨0, 0, mem_Iic.mpr (Nat.zero_le _), rfl⟩⟩
  · obtain ⟨n, hn⟩ := hf x
    obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp hn
    exact ⟨U n j, mem_iUnion.mpr ⟨n, j, hj, rfl⟩, hx⟩
  · intro h
    obtain ⟨n, j, -, h⟩ := mem_iUnion.mp h
    exact (h𝒰 n).not_univ (h ▸ hU n j)
  · intro V hV
    obtain ⟨n, j, -, rfl⟩ := mem_iUnion.mp hV
    exact (h𝒰 n).isOpen _ (hU n j)

/-- TBE-OP-1107 holds under the combinatorial principles of the Miller model: all finite powers of
a second countable space with a Whyburn function space have the Menger property. -/
public theorem op1107 (h : SelectionPrinciples.MillerPrinciples) :
    SecondCountableCpWhyburnImpliesFinitePowersHurewicz := by
  intro X _ _ _ hW n
  let _ := metrizableSpaceMetric X
  rw [isMengerSpace_iff_menger, ← CoverGames.menger_iff_selection]
  refine (SelectionPrinciples.mengerProductive_of_miller h).powers ?_ n
  rw [CoverGames.menger_iff_selection, ← isMengerSpace_iff_menger]
  exact isMengerSpace hW

end TopologyByExample.OpenProblems.Resolved.WhyburnMenger
