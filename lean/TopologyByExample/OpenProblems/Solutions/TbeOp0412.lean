/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# TBE-OP-0412: The Sorgenfrey square is not countably dense homogeneous

We disprove `QagtPartQ3.ChatyrkoKarassevSorgenfreyPowersBelowContinuumCdh` (Chatyrko and Karassev,
*Questions and Answers in General Topology* 39(2), 2021, Question 4.13, p. 13): already for
`ι = Fin 2`, the Sorgenfrey square `(Fin 2 → ℝₗ) ≃ₜ ℝₗ × ℝₗ` is not countably dense homogeneous.

## Proof overview

1. **Two countable dense subsets of `ℝₗ × ℝₗ`:** Let `D₁ := ℚ × ℚ` and let
   `D₂ := {(a + b√2, a√2 - b) | a, b ∈ ℚ}` (the image of `ℚ × ℚ` under an invertible linear map of
   determinant `-3`). Both are countable and Euclidean-dense in `ℝ × ℝ`, hence dense in `ℝₗ × ℝₗ`.
   By irrationality of `√2`, no two distinct points of `D₂` share either coordinate.
2. **Local coordinatewise monotonicity via Baire category:** For any Sorgenfrey-continuous map
   `F : ℝ × ℝ → ℝ × ℝ` (transported from `ℝₗ × ℝₗ → ℝₗ × ℝₗ`) and any nonempty Euclidean open set
   `W ⊆ ℝ × ℝ`, the sets `E n` of points `p` where `F p ≤ F q` on `[p.1, p.1 + 1/(n+1)) ×
   [p.2, p.2 + 1/(n+1))` cover `ℝ × ℝ`. By Baire category on `ℝ × ℝ`, some `closure (E n)` contains
   a nonempty Euclidean open rectangle `R ⊆ W` of side length `< 1/(n+1)`. Right-continuity of `F`
   then forces `F` to be coordinatewise order-preserving (`p ≤ q → F p ≤ F q`) on all of `R`.
3. **Local order-isomorphism:** Given a homeomorphism `Φ : ℝₗ × ℝₗ ≃ₜ ℝₗ × ℝₗ` sending `D₂` onto
   `D₁`, applying Step 2 first to `F` on `univ` (obtaining `R₁`) and then to `F⁻¹` on a nonempty
   Euclidean open rectangle inside the Sorgenfrey-open set `F '' R₁` (obtaining `R₂ ⊆ F '' R₁`),
   a nonempty Euclidean open rectangle `Q = (α, β) × (γ, δ) ⊆ F⁻¹ '' R₂` satisfies
   `∀ p q ∈ Q, p ≤ q ↔ F p ≤ F q`.
4. **Off-diagonal corner contradiction:** Choosing two horizontally aligned rational points
   `w₀ = (r₁, s₀)` and `w₁ = (r₂, s₀)` (`r₁ < r₂`) in a Euclidean open rectangle inside `F '' Q`,
   their preimages `p₀, p₁ ∈ Q ∩ D₂` satisfy `p₀.1 < p₁.1` and `p₀.2 < p₁.2`. The off-diagonal
   corners `c₁ = (p₁.1, p₀.2)` and `c₂ = (p₀.1, p₁.2)` lie in `Q` with `p₀ ≤ cᵢ ≤ p₁`, forcing
   `(F c₁).2 = s₀ = (F c₂).2`. Thus `F c₁` and `F c₂` are comparable in the product order, hence
   `c₁` and `c₂` are comparable, contradicting `p₀.1 < p₁.1` and `p₀.2 < p₁.2`.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0412

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.SorgenfreyLine
open Cardinal Filter Set Topology
open scoped TopologyByExample.SorgenfreyLine

section SorgenfreySquareNotCDH

/-- Convert a point of the Sorgenfrey square to the Euclidean plane. -/
private def toEuc (p : ℝₗ × ℝₗ) : ℝ × ℝ :=
  (SorgenfreyLine.toReal p.1, SorgenfreyLine.toReal p.2)

/-- Convert a point of the Euclidean plane to the Sorgenfrey square. -/
private def ofEuc (p : ℝ × ℝ) : ℝₗ × ℝₗ :=
  (SorgenfreyLine.toReal.symm p.1, SorgenfreyLine.toReal.symm p.2)

private lemma toEuc_ofEuc (p : ℝ × ℝ) : toEuc (ofEuc p) = p := by
  ext <;> simp [toEuc, ofEuc]

private lemma ofEuc_toEuc (p : ℝₗ × ℝₗ) : ofEuc (toEuc p) = p := by
  ext <;> simp [toEuc, ofEuc]

private lemma toEuc_injective : Function.Injective toEuc :=
  Function.LeftInverse.injective ofEuc_toEuc

private lemma continuous_toEuc : Continuous toEuc :=
  SorgenfreyLine.continuous_toReal.prodMap SorgenfreyLine.continuous_toReal

private lemma toReal_symm_le_iff {a b : ℝ} :
    SorgenfreyLine.toReal.symm a ≤ SorgenfreyLine.toReal.symm b ↔ a ≤ b := by
  rw [← SorgenfreyLine.toReal_le_toReal]
  simp

private lemma dense_image_homeo {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) {s : Set X} (hs : Dense s) : Dense (e '' s) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨y, hyU⟩
  have hpre_open : IsOpen (e ⁻¹' U) := hU.preimage e.continuous
  have hpre_ne : (e ⁻¹' U).Nonempty := ⟨e.symm y, by simpa using hyU⟩
  obtain ⟨x, hxU, hxs⟩ := dense_iff_inter_open.mp hs (e ⁻¹' U) hpre_open hpre_ne
  exact ⟨e x, hxU, ⟨x, hxs, rfl⟩⟩

/-- Every nonempty Sorgenfrey-open subset of `ℝₗ × ℝₗ` contains `ofEuc '' (Ioo a b ×ˢ Ioo c d)`
for some `a < b` and `c < d`. -/
private lemma exists_euc_rect_subset_of_isOpen_sorg {U : Set (ℝₗ × ℝₗ)}
    (hU : IsOpen U) (hUne : U.Nonempty) :
    ∃ a b c d : ℝ, a < b ∧ c < d ∧ Ioo a b ×ˢ Ioo c d ⊆ ofEuc ⁻¹' U := by
  rcases hUne with ⟨u, hu⟩
  have hmem : U ∈ 𝓝 u := hU.mem_nhds hu
  have hbasis := (SorgenfreyLine.nhds_basis_Ico u.1).prod_nhds (SorgenfreyLine.nhds_basis_Ico u.2)
  rw [hbasis.mem_iff] at hmem
  rcases hmem with ⟨⟨b₁, b₂⟩, ⟨hb₁, hb₂⟩, hsub⟩
  refine ⟨SorgenfreyLine.toReal u.1, SorgenfreyLine.toReal b₁,
    SorgenfreyLine.toReal u.2, SorgenfreyLine.toReal b₂,
    SorgenfreyLine.toReal_lt_toReal.mpr hb₁, SorgenfreyLine.toReal_lt_toReal.mpr hb₂, ?_⟩
  rintro ⟨x, y⟩ ⟨⟨hx₁, hx₂⟩, ⟨hy₁, hy₂⟩⟩
  have hx1' : u.1 < SorgenfreyLine.toReal.symm x :=
    SorgenfreyLine.toReal_lt_toReal.mp (by simpa using hx₁)
  have hx2' : SorgenfreyLine.toReal.symm x < b₁ :=
    SorgenfreyLine.toReal_lt_toReal.mp (by simpa using hx₂)
  have hy1' : u.2 < SorgenfreyLine.toReal.symm y :=
    SorgenfreyLine.toReal_lt_toReal.mp (by simpa using hy₁)
  have hy2' : SorgenfreyLine.toReal.symm y < b₂ :=
    SorgenfreyLine.toReal_lt_toReal.mp (by simpa using hy₂)
  exact hsub ⟨⟨le_of_lt hx1', hx2'⟩, ⟨le_of_lt hy1', hy2'⟩⟩

/-- A Euclidean-dense subset of `ℝ × ℝ` pulls back to a Sorgenfrey-dense subset of `ℝₗ × ℝₗ`. -/
private lemma dense_sorg_of_dense_euc {D : Set (ℝ × ℝ)} (hD : Dense D) :
    Dense (toEuc ⁻¹' D) := by
  rw [dense_iff_inter_open]
  intro U hU hUne
  obtain ⟨a, b, c, d, hab, hcd, hsub⟩ := exists_euc_rect_subset_of_isOpen_sorg hU hUne
  have hrect_open : IsOpen (Ioo a b ×ˢ Ioo c d) := isOpen_Ioo.prod isOpen_Ioo
  have hrect_ne : (Ioo a b ×ˢ Ioo c d).Nonempty :=
    ⟨((a + b) / 2, (c + d) / 2), ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  obtain ⟨p, hp_rect, hpD⟩ := dense_iff_inter_open.mp hD _ hrect_open hrect_ne
  refine ⟨ofEuc p, hsub hp_rect, ?_⟩
  simpa [mem_preimage, toEuc_ofEuc] using hpD

/-- The rational grid `ℚ × ℚ` in `ℝ × ℝ`. -/
private def D₁Euc : Set (ℝ × ℝ) :=
  Set.range (fun q : ℚ × ℚ => ((q.1 : ℝ), (q.2 : ℝ)))

/-- The invertible linear homeomorphism `(x, y) ↦ (x + y√2, x√2 - y)` of `ℝ × ℝ`. -/
private def rotHomeo : (ℝ × ℝ) ≃ₜ (ℝ × ℝ) where
  toFun p := (p.1 + p.2 * Real.sqrt 2, p.1 * Real.sqrt 2 - p.2)
  invFun p := ((p.1 + p.2 * Real.sqrt 2) / 3, (p.1 * Real.sqrt 2 - p.2) / 3)
  left_inv p := by
    have hsq : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
    ext
    · dsimp only; linear_combination p.1 / 3 * hsq
    · dsimp only; linear_combination p.2 / 3 * hsq
  right_inv p := by
    have hsq : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
    ext
    · dsimp only; linear_combination p.1 / 3 * hsq
    · dsimp only; linear_combination p.2 / 3 * hsq
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- The rotated rational grid `{(a + b√2, a√2 - b) | a, b ∈ ℚ}` in `ℝ × ℝ`. -/
private def D₂Euc : Set (ℝ × ℝ) :=
  rotHomeo '' D₁Euc

private lemma countable_D₁Euc : D₁Euc.Countable :=
  Set.countable_range _

private lemma dense_D₁Euc : Dense D₁Euc := by
  have h : D₁Euc = Set.range ((↑) : ℚ → ℝ) ×ˢ Set.range ((↑) : ℚ → ℝ) := by
    ext ⟨x, y⟩
    simp only [D₁Euc, mem_range, mem_prod, Prod.exists, Prod.mk.injEq]
    constructor
    · rintro ⟨a, b, rfl, rfl⟩
      exact ⟨⟨a, rfl⟩, ⟨b, rfl⟩⟩
    · rintro ⟨⟨a, rfl⟩, ⟨b, rfl⟩⟩
      exact ⟨a, b, rfl, rfl⟩
  rw [h]
  exact Rat.denseRange_cast.prod Rat.denseRange_cast

private lemma countable_D₂Euc : D₂Euc.Countable :=
  countable_D₁Euc.image rotHomeo

private lemma dense_D₂Euc : Dense D₂Euc :=
  dense_image_homeo rotHomeo dense_D₁Euc

/-- Distinct points of `D₂Euc` share neither their first nor their second coordinate. -/
private lemma D₂Euc_coords_ne {p q : ℝ × ℝ} (hp : p ∈ D₂Euc) (hq : q ∈ D₂Euc) (hne : p ≠ q) :
    p.1 ≠ q.1 ∧ p.2 ≠ q.2 := by
  rcases hp with ⟨_, ⟨⟨a₁, b₁⟩, rfl⟩, rfl⟩
  rcases hq with ⟨_, ⟨⟨a₂, b₂⟩, rfl⟩, rfl⟩
  have hne_ab : a₁ ≠ a₂ ∨ b₁ ≠ b₂ := by
    by_contra h
    push Not at h
    rcases h with ⟨rfl, rfl⟩
    exact hne rfl
  constructor
  · intro h1
    dsimp [rotHomeo] at h1
    by_cases hb : b₁ = b₂
    · subst hb
      have ha : (a₁ : ℝ) = (a₂ : ℝ) := by linarith
      exact hne_ab.elim (fun h => h (Rat.cast_injective ha)) (fun h => h rfl)
    · have hb_real : (b₁ : ℝ) - (b₂ : ℝ) ≠ 0 := sub_ne_zero.mpr (Rat.cast_injective.ne hb)
      have hrat : (((a₂ - a₁) / (b₁ - b₂) : ℚ) : ℝ) = Real.sqrt 2 := by
        push_cast
        rw [div_eq_iff hb_real]
        linarith
      exact irrational_sqrt_two ⟨(a₂ - a₁) / (b₁ - b₂), hrat⟩
  · intro h2
    dsimp [rotHomeo] at h2
    by_cases ha : a₁ = a₂
    · subst ha
      have hb : (b₁ : ℝ) = (b₂ : ℝ) := by linarith
      exact hne_ab.elim (fun h => h rfl) (fun h => h (Rat.cast_injective hb))
    · have ha_real : (a₁ : ℝ) - (a₂ : ℝ) ≠ 0 := sub_ne_zero.mpr (Rat.cast_injective.ne ha)
      have hrat : (((b₁ - b₂) / (a₁ - a₂) : ℚ) : ℝ) = Real.sqrt 2 := by
        push_cast
        rw [div_eq_iff ha_real]
        linarith
      exact irrational_sqrt_two ⟨(b₁ - b₂) / (a₁ - a₂), hrat⟩

/-- Right-continuity of a Sorgenfrey-continuous map `f : ℝₗ × ℝₗ → ℝₗ × ℝₗ` expressed in Euclidean
coordinates: at `p` and for any `ε > 0`, there is `η > 0` such that `F` sends
`[p.1, p.1 + η) × [p.2, p.2 + η)` into `[F p.1, F p.1 + ε) × [F p.2, F p.2 + ε)`. -/
private lemma sorg_right_continuous {f : ℝₗ × ℝₗ → ℝₗ × ℝₗ} (hf : Continuous f)
    (p : ℝ × ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ η : ℝ, 0 < η ∧ ∀ q : ℝ × ℝ,
      p.1 ≤ q.1 → q.1 < p.1 + η → p.2 ≤ q.2 → q.2 < p.2 + η →
      (toEuc (f (ofEuc p))).1 ≤ (toEuc (f (ofEuc q))).1 ∧
      (toEuc (f (ofEuc q))).1 < (toEuc (f (ofEuc p))).1 + ε ∧
      (toEuc (f (ofEuc p))).2 ≤ (toEuc (f (ofEuc q))).2 ∧
      (toEuc (f (ofEuc q))).2 < (toEuc (f (ofEuc p))).2 + ε := by
  set y := f (ofEuc p)
  set V : Set (ℝₗ × ℝₗ) :=
    Ico y.1 (y.1 + SorgenfreyLine.toReal.symm ε) ×ˢ
    Ico y.2 (y.2 + SorgenfreyLine.toReal.symm ε)
  have hV_open : IsOpen V := (SorgenfreyLine.isOpen_Ico _ _).prod (SorgenfreyLine.isOpen_Ico _ _)
  have hyV : y ∈ V := by
    have hε_l : (0 : ℝₗ) < SorgenfreyLine.toReal.symm ε := by
      rw [← SorgenfreyLine.toReal_lt_toReal]
      simpa using hε
    exact ⟨⟨le_rfl, lt_add_of_pos_right _ hε_l⟩, ⟨le_rfl, lt_add_of_pos_right _ hε_l⟩⟩
  have hpre : f ⁻¹' V ∈ 𝓝 (ofEuc p) := (hV_open.preimage hf).mem_nhds hyV
  have hbasis :=
    (SorgenfreyLine.nhds_basis_Ico (ofEuc p).1).prod_nhds
      (SorgenfreyLine.nhds_basis_Ico (ofEuc p).2)
  rw [hbasis.mem_iff] at hpre
  rcases hpre with ⟨⟨b₁, b₂⟩, ⟨hb₁, hb₂⟩, hsub⟩
  have hη₁ : 0 < SorgenfreyLine.toReal b₁ - p.1 := by
    have hb₁' : p.1 < SorgenfreyLine.toReal b₁ := by
      have := SorgenfreyLine.toReal_lt_toReal.mpr hb₁
      simpa [ofEuc] using this
    linarith
  have hη₂ : 0 < SorgenfreyLine.toReal b₂ - p.2 := by
    have hb₂' : p.2 < SorgenfreyLine.toReal b₂ := by
      have := SorgenfreyLine.toReal_lt_toReal.mpr hb₂
      simpa [ofEuc] using this
    linarith
  set η : ℝ := min (SorgenfreyLine.toReal b₁ - p.1) (SorgenfreyLine.toReal b₂ - p.2)
  refine ⟨η, lt_min hη₁ hη₂, ?_⟩
  intro q hq1l hq1u hq2l hq2u
  have hη_le₁ : η ≤ SorgenfreyLine.toReal b₁ - p.1 := min_le_left _ _
  have hη_le₂ : η ≤ SorgenfreyLine.toReal b₂ - p.2 := min_le_right _ _
  have h1u : q.1 < SorgenfreyLine.toReal b₁ := by linarith
  have h2u : q.2 < SorgenfreyLine.toReal b₂ := by linarith
  have hq_mem : ofEuc q ∈ Ico (ofEuc p).1 b₁ ×ˢ Ico (ofEuc p).2 b₂ := by
    refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
    · exact toReal_symm_le_iff.mpr hq1l
    · rw [← SorgenfreyLine.toReal_lt_toReal]; simpa [ofEuc] using h1u
    · exact toReal_symm_le_iff.mpr hq2l
    · rw [← SorgenfreyLine.toReal_lt_toReal]; simpa [ofEuc] using h2u
  have hfq : f (ofEuc q) ∈ V := hsub hq_mem
  rcases hfq with ⟨⟨h1l, h1u'⟩, ⟨h2l, h2u'⟩⟩
  refine ⟨SorgenfreyLine.toReal_le_toReal.mpr h1l, ?_,
    SorgenfreyLine.toReal_le_toReal.mpr h2l, ?_⟩
  · have := SorgenfreyLine.toReal_lt_toReal.mpr h1u'
    simpa [toEuc, y] using this
  · have := SorgenfreyLine.toReal_lt_toReal.mpr h2u'
    simpa [toEuc, y] using this

/-- Baire category local monotonicity: for every Sorgenfrey-continuous map `f : ℝₗ × ℝₗ → ℝₗ × ℝₗ`
and every nonempty Euclidean open set `W ⊆ ℝ × ℝ`, there is a nonempty Euclidean open rectangle
`R = Ioo a b ×ˢ Ioo c d ⊆ W` on which `F = toEuc ∘ f ∘ ofEuc` is coordinatewise order-preserving. -/
private lemma exists_local_monotone_rect {f : ℝₗ × ℝₗ → ℝₗ × ℝₗ} (hf : Continuous f)
    {W : Set (ℝ × ℝ)} (hW_open : IsOpen W) (hW_ne : W.Nonempty) :
    ∃ a b c d : ℝ, a < b ∧ c < d ∧ Ioo a b ×ˢ Ioo c d ⊆ W ∧
      ∀ p ∈ Ioo a b ×ˢ Ioo c d, ∀ q ∈ Ioo a b ×ˢ Ioo c d,
        p ≤ q → toEuc (f (ofEuc p)) ≤ toEuc (f (ofEuc q)) := by
  let F : ℝ × ℝ → ℝ × ℝ := fun p => toEuc (f (ofEuc p))
  let E : ℕ → Set (ℝ × ℝ) := fun n =>
    {p | ∀ q : ℝ × ℝ,
      p.1 ≤ q.1 → q.1 < p.1 + ((n : ℝ) + 1)⁻¹ →
      p.2 ≤ q.2 → q.2 < p.2 + ((n : ℝ) + 1)⁻¹ →
      F p ≤ F q}
  have hE_cover : ∀ p : ℝ × ℝ, ∃ n : ℕ, p ∈ E n := by
    intro p
    obtain ⟨η, hη_pos, hη⟩ := sorg_right_continuous hf p (ε := 1) one_pos
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hη_pos
    refine ⟨n, fun q h1l h1u h2l h2u => ?_⟩
    rw [one_div] at hn
    have hq := hη q h1l (by linarith) h2l (by linarith)
    exact ⟨hq.1, hq.2.2.1⟩
  -- By Baire category on `ℝ × ℝ`, some `interior (closure (E n))` meets `W`.
  have hBaire : ∃ n : ℕ, (interior (closure (E n)) ∩ W).Nonempty := by
    by_contra hnone
    push Not at hnone
    have hopen : ∀ n : ℕ, IsOpen (closure (E n ∩ W))ᶜ := fun _ => isClosed_closure.isOpen_compl
    have hdense : ∀ n : ℕ, Dense (closure (E n ∩ W))ᶜ := by
      intro n
      rw [dense_iff_inter_open]
      intro V hV hVne
      by_cases hVW : (V ∩ W).Nonempty
      · by_contra hdisj
        have hsub_cl : V ∩ W ⊆ closure (E n) := by
          intro x hx
          have hx_cl : x ∈ closure (E n ∩ W) := by
            by_contra hx_not
            exact hdisj ⟨x, hx.1, hx_not⟩
          exact closure_mono inter_subset_left hx_cl
        have hsub_int : V ∩ W ⊆ interior (closure (E n)) :=
          interior_maximal hsub_cl (hV.inter hW_open)
        rcases hVW with ⟨x, hxV, hxW⟩
        have hmem : x ∈ interior (closure (E n)) ∩ W := ⟨hsub_int ⟨hxV, hxW⟩, hxW⟩
        rw [hnone n] at hmem
        exact hmem
      · rcases hVne with ⟨x, hxV⟩
        have hV_disj : Disjoint V (E n ∩ W) := by
          rw [Set.disjoint_left]
          intro y hyV hyEW
          exact hVW ⟨y, hyV, hyEW.2⟩
        have hx_not_cl : x ∉ closure (E n ∩ W) :=
          Set.disjoint_left.mp (hV_disj.closure_right hV) hxV
        exact ⟨x, hxV, hx_not_cl⟩
    have hInter_dense : Dense (⋂ n : ℕ, (closure (E n ∩ W))ᶜ) :=
      dense_iInter_of_isOpen_nat hopen hdense
    obtain ⟨x, hxW, hxInter⟩ := dense_iff_inter_open.mp hInter_dense W hW_open hW_ne
    obtain ⟨n, hxn⟩ := hE_cover x
    have hx_compl : x ∈ (closure (E n ∩ W))ᶜ := mem_iInter.mp hxInter n
    exact hx_compl (subset_closure ⟨hxn, hxW⟩)
  rcases hBaire with ⟨n, x₀, hx₀_int, hx₀_W⟩
  have hU_open : IsOpen (interior (closure (E n)) ∩ W) := isOpen_interior.inter hW_open
  obtain ⟨r, hr_pos, hr_sub⟩ := Metric.isOpen_iff.mp hU_open x₀ ⟨hx₀_int, hx₀_W⟩
  have hinv_pos : (0 : ℝ) < ((n : ℝ) + 1)⁻¹ := inv_pos.mpr (by positivity)
  set δ : ℝ := min r (((n : ℝ) + 1)⁻¹ / 4)
  have hδ_pos : 0 < δ := lt_min hr_pos (by linarith)
  set R : Set (ℝ × ℝ) := Ioo (x₀.1 - δ) (x₀.1 + δ) ×ˢ Ioo (x₀.2 - δ) (x₀.2 + δ)
  have hR_sub_ball : R ⊆ Metric.ball x₀ r := by
    rintro ⟨x, y⟩ ⟨⟨hx₁, hx₂⟩, ⟨hy₁, hy₂⟩⟩
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    have hδr : δ ≤ r := min_le_left _ _
    constructor
    · rw [Real.dist_eq, abs_lt]
      constructor <;> linarith
    · rw [Real.dist_eq, abs_lt]
      constructor <;> linarith
  have hR_sub_cl : R ⊆ closure (E n) :=
    fun p hp => interior_subset (hr_sub (hR_sub_ball hp)).1
  have hR_sub_W : R ⊆ W :=
    fun p hp => (hr_sub (hR_sub_ball hp)).2
  have h2δ_lt : 2 * δ < ((n : ℝ) + 1)⁻¹ := by
    have hδ_le : δ ≤ ((n : ℝ) + 1)⁻¹ / 4 := min_le_right _ _
    linarith
  -- Step A: strict monotonicity on `R`.
  have hstrict : ∀ p ∈ R, ∀ q ∈ R, p.1 < q.1 → p.2 < q.2 → F p ≤ F q := by
    intro p hp q hq h1 h2
    obtain ⟨η, hη_pos, hη⟩ := sorg_right_continuous hf p (ε := 1) one_pos
    set μ : ℝ := min (min η (q.1 - p.1)) (q.2 - p.2)
    have hμ_pos : 0 < μ := lt_min (lt_min hη_pos (sub_pos.mpr h1)) (sub_pos.mpr h2)
    set U : Set (ℝ × ℝ) := Ioo p.1 (p.1 + μ) ×ˢ Ioo p.2 (p.2 + μ)
    have hU_open' : IsOpen U := isOpen_Ioo.prod isOpen_Ioo
    have hμ_eta : μ ≤ η := le_trans (min_le_left _ _) (min_le_left _ _)
    have hμ1 : μ ≤ q.1 - p.1 := le_trans (min_le_left _ _) (min_le_right _ _)
    have hμ2 : μ ≤ q.2 - p.2 := min_le_right _ _
    have hmid_U : (p.1 + μ / 2, p.2 + μ / 2) ∈ U :=
      ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
    have hmid_R : (p.1 + μ / 2, p.2 + μ / 2) ∈ R :=
      ⟨⟨by linarith [hp.1.1], by linarith [hq.1.2]⟩,
       ⟨by linarith [hp.2.1], by linarith [hq.2.2]⟩⟩
    obtain ⟨r₀, hr₀_U, hr₀_E⟩ := mem_closure_iff.mp (hR_sub_cl hmid_R) U hU_open' hmid_U
    have hFpr : F p ≤ F r₀ := by
      have hr_est := hη r₀ (le_of_lt hr₀_U.1.1) (by linarith [hr₀_U.1.2])
        (le_of_lt hr₀_U.2.1) (by linarith [hr₀_U.2.2])
      exact ⟨hr_est.1, hr_est.2.2.1⟩
    have hFrq : F r₀ ≤ F q := by
      refine hr₀_E q (by linarith [hr₀_U.1.2]) ?_ (by linarith [hr₀_U.2.2]) ?_
      · linarith [hp.1.1, hr₀_U.1.1, hq.1.2]
      · linarith [hp.2.1, hr₀_U.2.1, hq.2.2]
    exact le_trans hFpr hFrq
  -- Step B: weak monotonicity on `R` by perturbing `q` slightly up-and-right inside `R`.
  refine ⟨x₀.1 - δ, x₀.1 + δ, x₀.2 - δ, x₀.2 + δ, by linarith, by linarith, hR_sub_W, ?_⟩
  intro p hp q hq hpq
  have hcoord : ∀ ε > 0, (F p).1 < (F q).1 + ε ∧ (F p).2 < (F q).2 + ε := by
    intro ε hε
    obtain ⟨η, hη_pos, hη⟩ := sorg_right_continuous hf q hε
    set μ : ℝ := min (min η ((x₀.1 + δ) - q.1)) ((x₀.2 + δ) - q.2)
    have hμ_pos : 0 < μ :=
      lt_min (lt_min hη_pos (sub_pos.mpr hq.1.2)) (sub_pos.mpr hq.2.2)
    have hμ_eta : μ ≤ η := le_trans (min_le_left _ _) (min_le_left _ _)
    have hμ1 : μ ≤ (x₀.1 + δ) - q.1 := le_trans (min_le_left _ _) (min_le_right _ _)
    have hμ2 : μ ≤ (x₀.2 + δ) - q.2 := min_le_right _ _
    have hq'_R : (q.1 + μ / 2, q.2 + μ / 2) ∈ R :=
      ⟨⟨by linarith [hq.1.1], by linarith⟩, ⟨by linarith [hq.2.1], by linarith⟩⟩
    have hFpq' : F p ≤ F (q.1 + μ / 2, q.2 + μ / 2) :=
      hstrict p hp (q.1 + μ / 2, q.2 + μ / 2) hq'_R
        (by dsimp only; linarith [hpq.1]) (by dsimp only; linarith [hpq.2])
    have hq'_est := hη (q.1 + μ / 2, q.2 + μ / 2)
      (by dsimp only; linarith) (by dsimp only; linarith)
      (by dsimp only; linarith) (by dsimp only; linarith)
    exact ⟨lt_of_le_of_lt hFpq'.1 hq'_est.2.1, lt_of_le_of_lt hFpq'.2 hq'_est.2.2.2⟩
  exact ⟨le_of_forall_pos_lt_add fun ε hε => (hcoord ε hε).1,
         le_of_forall_pos_lt_add fun ε hε => (hcoord ε hε).2⟩

/-- No autohomeomorphism of the Sorgenfrey square maps `toEuc ⁻¹' D₂Euc` onto `toEuc ⁻¹' D₁Euc`. -/
private lemma no_sorg_homeo_D₂_to_D₁ (Φ : (ℝₗ × ℝₗ) ≃ₜ (ℝₗ × ℝₗ))
    (hΦ : Φ '' (toEuc ⁻¹' D₂Euc) = toEuc ⁻¹' D₁Euc) : False := by
  let F : ℝ × ℝ → ℝ × ℝ := fun p => toEuc (Φ (ofEuc p))
  let G : ℝ × ℝ → ℝ × ℝ := fun p => toEuc (Φ.symm (ofEuc p))
  have hGF : ∀ p, G (F p) = p := fun p => by simp [F, G, ofEuc_toEuc, toEuc_ofEuc]
  have hFG : ∀ p, F (G p) = p := fun p => by simp [F, G, ofEuc_toEuc, toEuc_ofEuc]
  have hG_mem_D₂ : ∀ w ∈ D₁Euc, G w ∈ D₂Euc := by
    intro w hw
    have hw_pre : ofEuc w ∈ toEuc ⁻¹' D₁Euc := by
      simpa [mem_preimage, toEuc_ofEuc] using hw
    rw [← hΦ] at hw_pre
    rcases hw_pre with ⟨x, hx, hΦx⟩
    have hx_eq : x = Φ.symm (ofEuc w) := by
      rw [← hΦx, Φ.symm_apply_apply]
    simpa [G, ← hx_eq] using hx
  -- Step 1: get a nonempty Euclidean open rectangle `R₁` where `F` is monotone.
  obtain ⟨a₁, b₁, c₁, d₁, ha₁, hc₁, _, hF_mono⟩ :=
    exists_local_monotone_rect Φ.continuous isOpen_univ ⟨(0, 0), mem_univ _⟩
  set R₁ : Set (ℝ × ℝ) := Ioo a₁ b₁ ×ˢ Ioo c₁ d₁
  have hR₁_open_euc : IsOpen R₁ := isOpen_Ioo.prod isOpen_Ioo
  have hR₁_ne : R₁.Nonempty :=
    ⟨((a₁ + b₁) / 2, (c₁ + d₁) / 2), ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  -- Step 2: `Φ '' (toEuc ⁻¹' R₁)` is nonempty Sorgenfrey-open, so it contains a Euclidean open
  -- rectangle `W₂ ⊆ F '' R₁`.
  have hΦR₁_open : IsOpen (Φ '' (toEuc ⁻¹' R₁)) :=
    Φ.isOpen_image.mpr (hR₁_open_euc.preimage continuous_toEuc)
  have hΦR₁_ne : (Φ '' (toEuc ⁻¹' R₁)).Nonempty := by
    rcases hR₁_ne with ⟨p, hp⟩
    exact ⟨Φ (ofEuc p), ofEuc p, by simpa [mem_preimage, toEuc_ofEuc] using hp, rfl⟩
  obtain ⟨u₁, u₂, v₁, v₂, hu, hv, hW₂_sub⟩ :=
    exists_euc_rect_subset_of_isOpen_sorg hΦR₁_open hΦR₁_ne
  set W₂ : Set (ℝ × ℝ) := Ioo u₁ u₂ ×ˢ Ioo v₁ v₂
  have hW₂_open : IsOpen W₂ := isOpen_Ioo.prod isOpen_Ioo
  have hW₂_ne : W₂.Nonempty :=
    ⟨((u₁ + u₂) / 2, (v₁ + v₂) / 2), ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  -- Step 3: get a nonempty Euclidean open rectangle `R₂ ⊆ W₂` where `G` is monotone.
  obtain ⟨a₂, b₂, c₂, d₂, ha₂, hc₂, hR₂_sub_W₂, hG_mono⟩ :=
    exists_local_monotone_rect Φ.symm.continuous hW₂_open hW₂_ne
  set R₂ : Set (ℝ × ℝ) := Ioo a₂ b₂ ×ˢ Ioo c₂ d₂
  have hR₂_open_euc : IsOpen R₂ := isOpen_Ioo.prod isOpen_Ioo
  have hR₂_ne : R₂.Nonempty :=
    ⟨((a₂ + b₂) / 2, (c₂ + d₂) / 2), ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  -- Step 4: `Φ.symm '' (toEuc ⁻¹' R₂)` is nonempty Sorgenfrey-open, so it contains a Euclidean
  -- open rectangle `Q = Ioo α β ×ˢ Ioo γ δ` with `Q ⊆ R₁` and `F '' Q ⊆ R₂`.
  have hΨR₂_open : IsOpen (Φ.symm '' (toEuc ⁻¹' R₂)) :=
    Φ.symm.isOpen_image.mpr (hR₂_open_euc.preimage continuous_toEuc)
  have hΨR₂_ne : (Φ.symm '' (toEuc ⁻¹' R₂)).Nonempty := by
    rcases hR₂_ne with ⟨p, hp⟩
    exact ⟨Φ.symm (ofEuc p), ofEuc p, by simpa [mem_preimage, toEuc_ofEuc] using hp, rfl⟩
  obtain ⟨α, β, γ, δ, hαβ, hγδ, hQ_sub⟩ :=
    exists_euc_rect_subset_of_isOpen_sorg hΨR₂_open hΨR₂_ne
  set Q : Set (ℝ × ℝ) := Ioo α β ×ˢ Ioo γ δ
  have hQ_open_euc : IsOpen Q := isOpen_Ioo.prod isOpen_Ioo
  have hQ_ne : Q.Nonempty :=
    ⟨((α + β) / 2, (γ + δ) / 2), ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  have hFQ_sub_R₂ : ∀ p ∈ Q, F p ∈ R₂ := by
    intro p hp
    have hp' : ofEuc p ∈ Φ.symm '' (toEuc ⁻¹' R₂) := hQ_sub hp
    rcases hp' with ⟨y, hy, hy_eq⟩
    have : Φ (ofEuc p) = y := by rw [← hy_eq, Φ.apply_symm_apply]
    simpa [F, this] using hy
  have hQ_sub_R₁ : Q ⊆ R₁ := by
    intro p hp
    have hFp_W₂ : F p ∈ W₂ := hR₂_sub_W₂ (hFQ_sub_R₂ p hp)
    have hFp_mem : ofEuc (F p) ∈ Φ '' (toEuc ⁻¹' R₁) := hW₂_sub hFp_W₂
    rcases hFp_mem with ⟨x, hx, hx_eq⟩
    have hx_p : x = ofEuc p := by
      have : Φ x = Φ (ofEuc p) := by simpa [F, ofEuc_toEuc] using hx_eq
      exact Φ.injective this
    simpa [mem_preimage, hx_p, toEuc_ofEuc] using hx
  -- Order-isomorphism on `Q`: `p ≤ q ↔ F p ≤ F q` for `p, q ∈ Q`.
  have hQ_ord : ∀ p ∈ Q, ∀ q ∈ Q, p ≤ q ↔ F p ≤ F q := by
    intro p hp q hq
    constructor
    · exact hF_mono p (hQ_sub_R₁ hp) q (hQ_sub_R₁ hq)
    · intro hle
      have hG_le : G (F p) ≤ G (F q) :=
        hG_mono (F p) (hFQ_sub_R₂ p hp) (F q) (hFQ_sub_R₂ q hq) hle
      rwa [hGF p, hGF q] at hG_le
  -- Step 5: `Φ '' (toEuc ⁻¹' Q)` contains a nonempty Euclidean open rectangle `S`; pick two
  -- horizontally aligned rational points `w₀, w₁ ∈ S ∩ D₁Euc`.
  have hΦQ_open : IsOpen (Φ '' (toEuc ⁻¹' Q)) :=
    Φ.isOpen_image.mpr (hQ_open_euc.preimage continuous_toEuc)
  have hΦQ_ne : (Φ '' (toEuc ⁻¹' Q)).Nonempty := by
    rcases hQ_ne with ⟨p, hp⟩
    exact ⟨Φ (ofEuc p), ofEuc p, by simpa [mem_preimage, toEuc_ofEuc] using hp, rfl⟩
  obtain ⟨x₁, x₂, y₁, y₂, hx₁₂, hy₁₂, hS_sub⟩ :=
    exists_euc_rect_subset_of_isOpen_sorg hΦQ_open hΦQ_ne
  obtain ⟨r₁, hr₁_lo, hr₁_hi⟩ := exists_rat_btwn hx₁₂
  obtain ⟨r₂, hr₂_lo, hr₂_hi⟩ := exists_rat_btwn hr₁_hi
  obtain ⟨s₀, hs₀_lo, hs₀_hi⟩ := exists_rat_btwn hy₁₂
  set w₀ : ℝ × ℝ := ((r₁ : ℝ), (s₀ : ℝ))
  set w₁ : ℝ × ℝ := ((r₂ : ℝ), (s₀ : ℝ))
  have hw₀_S : w₀ ∈ Ioo x₁ x₂ ×ˢ Ioo y₁ y₂ :=
    ⟨⟨hr₁_lo, hr₁_hi⟩, ⟨hs₀_lo, hs₀_hi⟩⟩
  have hw₁_S : w₁ ∈ Ioo x₁ x₂ ×ˢ Ioo y₁ y₂ :=
    ⟨⟨lt_trans hr₁_lo hr₂_lo, hr₂_hi⟩, ⟨hs₀_lo, hs₀_hi⟩⟩
  have hw₀_D₁ : w₀ ∈ D₁Euc := ⟨(r₁, s₀), rfl⟩
  have hw₁_D₁ : w₁ ∈ D₁Euc := ⟨(r₂, s₀), rfl⟩
  have hGS_sub_Q : ∀ w ∈ Ioo x₁ x₂ ×ˢ Ioo y₁ y₂, G w ∈ Q := by
    intro w hw
    have hw' : ofEuc w ∈ Φ '' (toEuc ⁻¹' Q) := hS_sub hw
    rcases hw' with ⟨x, hx, hx_eq⟩
    have : Φ.symm (ofEuc w) = x := by rw [← hx_eq, Φ.symm_apply_apply]
    simpa [G, this] using hx
  set p₀ : ℝ × ℝ := G w₀
  set p₁ : ℝ × ℝ := G w₁
  have hp₀_Q : p₀ ∈ Q := hGS_sub_Q w₀ hw₀_S
  have hp₁_Q : p₁ ∈ Q := hGS_sub_Q w₁ hw₁_S
  have hp₀_D₂ : p₀ ∈ D₂Euc := hG_mem_D₂ w₀ hw₀_D₁
  have hp₁_D₂ : p₁ ∈ D₂Euc := hG_mem_D₂ w₁ hw₁_D₁
  have hp₀_ne_p₁ : p₀ ≠ p₁ := by
    intro heq
    have hw_eq : w₀ = w₁ := by
      calc w₀ = F p₀ := (hFG w₀).symm
        _ = F p₁ := by rw [heq]
        _ = w₁ := hFG w₁
    have : (r₁ : ℝ) = (r₂ : ℝ) := congrArg Prod.fst hw_eq
    linarith
  have hp₀_le_p₁ : p₀ ≤ p₁ :=
    (hQ_ord p₀ hp₀_Q p₁ hp₁_Q).mpr (by simpa [p₀, p₁, hFG] using
      (show w₀ ≤ w₁ from ⟨le_of_lt hr₂_lo, le_rfl⟩))
  have hcoords_ne := D₂Euc_coords_ne hp₀_D₂ hp₁_D₂ hp₀_ne_p₁
  have hp1_lt : p₀.1 < p₁.1 := lt_of_le_of_ne hp₀_le_p₁.1 hcoords_ne.1
  have hp2_lt : p₀.2 < p₁.2 := lt_of_le_of_ne hp₀_le_p₁.2 hcoords_ne.2
  -- Step 6: off-diagonal corners `k₁, k₂ ∈ Q` yield comparability contradiction.
  set k₁ : ℝ × ℝ := (p₁.1, p₀.2)
  set k₂ : ℝ × ℝ := (p₀.1, p₁.2)
  have hk₁_Q : k₁ ∈ Q := ⟨hp₁_Q.1, hp₀_Q.2⟩
  have hk₂_Q : k₂ ∈ Q := ⟨hp₀_Q.1, hp₁_Q.2⟩
  have hFk₁_lo : w₀ ≤ F k₁ := by
    simpa [p₀, hFG] using (hQ_ord p₀ hp₀_Q k₁ hk₁_Q).mp ⟨le_of_lt hp1_lt, le_rfl⟩
  have hFk₁_hi : F k₁ ≤ w₁ := by
    simpa [p₁, hFG] using (hQ_ord k₁ hk₁_Q p₁ hp₁_Q).mp ⟨le_rfl, le_of_lt hp2_lt⟩
  have hFk₂_lo : w₀ ≤ F k₂ := by
    simpa [p₀, hFG] using (hQ_ord p₀ hp₀_Q k₂ hk₂_Q).mp ⟨le_rfl, le_of_lt hp2_lt⟩
  have hFk₂_hi : F k₂ ≤ w₁ := by
    simpa [p₁, hFG] using (hQ_ord k₂ hk₂_Q p₁ hp₁_Q).mp ⟨le_of_lt hp1_lt, le_rfl⟩
  have hFk₁_snd : (F k₁).2 = (s₀ : ℝ) := le_antisymm hFk₁_hi.2 hFk₁_lo.2
  have hFk₂_snd : (F k₂).2 = (s₀ : ℝ) := le_antisymm hFk₂_hi.2 hFk₂_lo.2
  rcases le_total (F k₁).1 (F k₂).1 with h12 | h21
  · have hle : F k₁ ≤ F k₂ := ⟨h12, by rw [hFk₁_snd, hFk₂_snd]⟩
    have hk_le : k₁ ≤ k₂ := (hQ_ord k₁ hk₁_Q k₂ hk₂_Q).mpr hle
    exact not_lt_of_ge hk_le.1 hp1_lt
  · have hle : F k₂ ≤ F k₁ := ⟨h21, by rw [hFk₁_snd, hFk₂_snd]⟩
    have hk_le : k₂ ≤ k₁ := (hQ_ord k₂ hk₂_Q k₁ hk₁_Q).mpr hle
    exact not_lt_of_ge hk_le.2 hp2_lt

/-- Identification `(Fin 2 → ℝₗ) ≃ₜ ℝₗ × ℝₗ`. -/
private def piFinTwoHomeo : (Fin 2 → ℝₗ) ≃ₜ (ℝₗ × ℝₗ) where
  toFun f := (f 0, f 1)
  invFun p i := if i = 0 then p.1 else p.2
  left_inv f := by
    ext i
    fin_cases i <;> rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_apply 0).prodMk (continuous_apply 1)
  continuous_invFun :=
    continuous_pi fun i => by
      fin_cases i
      · exact continuous_fst
      · exact continuous_snd

end SorgenfreySquareNotCDH

/-- **TBE-OP-0412** is false: the Sorgenfrey square `(Fin 2 → ℝₗ)` is not countably dense
homogeneous, refuting Chatyrko–Karassev's question for `2 ≤ #ι < 𝔠`, `#ι ≠ ℵ₀`. -/
theorem disproved :
    ¬ QagtPartQ3.ChatyrkoKarassevSorgenfreyPowersBelowContinuumCdh := by
  intro h
  have h2_le : (2 : Cardinal.{0}) ≤ #(Fin 2) := by simp
  have h2_lt_aleph0 : #(Fin 2) < ℵ₀ := by simp
  have h2_lt_c : #(Fin 2) < Cardinal.continuum.{0} :=
    lt_trans h2_lt_aleph0 Cardinal.aleph0_lt_continuum
  have h2_ne_aleph0 : #(Fin 2) ≠ ℵ₀ := ne_of_lt h2_lt_aleph0
  have hCDH := h (Fin 2) h2_le h2_lt_c h2_ne_aleph0
  set D₁ : Set (ℝₗ × ℝₗ) := toEuc ⁻¹' D₁Euc
  set D₂ : Set (ℝₗ × ℝₗ) := toEuc ⁻¹' D₂Euc
  have hD₁_cnt : D₁.Countable := countable_D₁Euc.preimage toEuc_injective
  have hD₂_cnt : D₂.Countable := countable_D₂Euc.preimage toEuc_injective
  have hD₁_dense : Dense D₁ := dense_sorg_of_dense_euc dense_D₁Euc
  have hD₂_dense : Dense D₂ := dense_sorg_of_dense_euc dense_D₂Euc
  obtain ⟨H, hH⟩ := hCDH.2 (piFinTwoHomeo.symm '' D₂) (piFinTwoHomeo.symm '' D₁)
    (hD₂_cnt.image _) (dense_image_homeo piFinTwoHomeo.symm hD₂_dense)
    (hD₁_cnt.image _) (dense_image_homeo piFinTwoHomeo.symm hD₁_dense)
  let Φ : (ℝₗ × ℝₗ) ≃ₜ (ℝₗ × ℝₗ) := piFinTwoHomeo.symm.trans (H.trans piFinTwoHomeo)
  have hΦ : Φ '' D₂ = D₁ := by
    have hstep : Φ '' D₂ = piFinTwoHomeo '' (H '' (piFinTwoHomeo.symm '' D₂)) := by
      ext y
      simp only [mem_image, Φ, Homeomorph.trans_apply]
      constructor
      · rintro ⟨x, hx, rfl⟩
        exact ⟨H (piFinTwoHomeo.symm x), ⟨piFinTwoHomeo.symm x, ⟨x, hx, rfl⟩, rfl⟩, rfl⟩
      · rintro ⟨_, ⟨_, ⟨x, hx, rfl⟩, rfl⟩, rfl⟩
        exact ⟨x, hx, rfl⟩
    rw [hstep, hH]
    ext ⟨a, b⟩
    simp
  exact no_sorg_homeo_D₂_to_D₁ Φ hΦ

end TopologyByExample.OpenProblems.Solutions.TbeOp0412
