/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.OpenProblems.RecentProgress2
public import Mathlib.RingTheory.AlgebraicIndependent.RankAndCardinality
public import Mathlib.RingTheory.Localization.FractionRing
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Algebra.MvPolynomial.Variables
import Mathlib.RingTheory.Algebraic.Cardinality
import Mathlib.Algebra.MonoidAlgebra.Cardinal

/-!
# TBE-OP-1570: a topological field of countable cellularity need not be separable

We disprove `RecentProgress2.ShakhmatovCccTopologicalFieldSeparable` (Problem 10.15 of
Arhangel'skii's chapter of *Recent Progress in General Topology II*, after D. B. Shakhmatov): there
is a Hausdorff topological field of countable cellularity that is not separable. Shakhmatov asked
more generally, in 1987, whether `c(F) = d(F)` for every topological field `F`; the example below
has `c(F) = ℵ₀` and `d(F) = ℵ₁`.

The field is `F = ℚ(t_j : j < ω₁)`. Fix reals `r (inl j)`, `r (inr j)` (`j < ω₁`), algebraically
independent over `ℚ`. There is one field embedding `emb none : F → ℝ`, sending `t_j` to
`r (inl j)`, and for each `γ < ω₁` one embedding `emb (some γ)`, sending `t_j` to `r (inl j)` when
`j < γ` and to `r (inr j)` when `j ≥ γ`. Topologize `F` by all these embeddings, that is, as a
subspace of `ℝ ^ Option ω₁`.

* `F` is a Hausdorff topological field: the operations are continuous coordinatewise, and the
  embeddings never vanish off `0`.
* `F` is dense in `ℝ ^ Option ω₁` (`exists_approx`): a target on finitely many coordinates is
  reached by induction, adding the smallest new coordinate `β` with a rational polynomial in `t_β`,
  which is small at `r (inl β)` and prescribed at `r (inr β)`. Since `ℝ ^ Option ω₁` is separable
  (an explicit Hewitt–Marczewski–Pondiczery argument with rational polynomials), its dense
  subspace `F` has countable cellularity.
* `F` is not separable: a countable subset lies in some `ℚ(t_j : j < γ)`, on which `emb none` and
  `emb (some γ)` agree; the closed set where they agree misses `t_γ`.

No published source recording this answer was found. A topology on `ℚ(t_j : j < ω₁)` given by
field embeddings was proposed for this question by an AI model (OpenAI's Codex, GPT-6.2 Astra);
the construction and proof here were worked out by Claude and checked by Lean.

## References

* D. B. Shakhmatov, *The structure of topological fields, and cardinal invariants* (Russian), Trudy
  Moskov. Mat. Obshch. 50 (1987), 249–259, §3, Question 9.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Function Cardinal Topology TopologicalSpace Polynomial
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1570

/-! ### Approximation by polynomials with rational coefficients -/

/-- At finitely many points, a real polynomial is uniformly approximated by a polynomial with
rational coefficients. -/
theorem exists_rat_approx (Q : ℝ[X]) (S : Finset ℝ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ q : ℚ[X], ∀ x ∈ S, |aeval x q - Q.eval x| < δ := by
  induction Q using Polynomial.induction_on' generalizing δ with
  | add p q hp hq =>
    obtain ⟨a, ha⟩ := hp (half_pos hδ)
    obtain ⟨b, hb⟩ := hq (half_pos hδ)
    refine ⟨a + b, fun x hx => ?_⟩
    rw [map_add, eval_add, show aeval x a + aeval x b - (p.eval x + q.eval x) =
      (aeval x a - p.eval x) + (aeval x b - q.eval x) by ring]
    calc _ ≤ |aeval x a - p.eval x| + |aeval x b - q.eval x| := abs_add_le _ _
      _ < δ / 2 + δ / 2 := add_lt_add (ha x hx) (hb x hx)
      _ = δ := add_halves δ
  | monomial n c =>
    set M : ℝ := ∑ x ∈ S, |x| ^ n + 1
    have hM : 0 < M := by positivity
    have hδM : 0 < δ / M := div_pos hδ hM
    obtain ⟨c', hc'1, hc'2⟩ := exists_rat_btwn (show c - δ / M < c + δ / M by linarith)
    refine ⟨monomial n c', fun x hx => ?_⟩
    have hxM : |x| ^ n ≤ M := by
      have := Finset.single_le_sum (f := fun y => |y| ^ n) (fun y _ => by positivity) hx
      linarith
    rw [aeval_monomial, eval_monomial, eq_ratCast, ← sub_mul, abs_mul, abs_pow]
    calc |(c' : ℝ) - c| * |x| ^ n ≤ |(c' : ℝ) - c| * M :=
          mul_le_mul_of_nonneg_left hxM (abs_nonneg _)
      _ < δ / M * M := mul_lt_mul_of_pos_right (abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩) hM
      _ = δ := div_mul_cancel₀ _ hM.ne'

/-- Given finitely many reals `S`, a point `a ∉ S`, a target `d` and `δ > 0`, some polynomial with
rational coefficients is `δ`-close to `0` on `S` and `δ`-close to `d` at `a`. -/
theorem exists_rat_bump (S : Finset ℝ) {a : ℝ} (ha : a ∉ S) (d : ℝ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ q : ℚ[X], (∀ x ∈ S, |aeval x q| < δ) ∧ |aeval a q - d| < δ := by
  set P : ℝ[X] := ∏ s ∈ S, (X - C s)
  have hPa : P.eval a ≠ 0 := by
    rw [eval_prod]
    refine Finset.prod_ne_zero_iff.2 fun s hs => ?_
    simp only [eval_sub, eval_X, eval_C]
    exact sub_ne_zero.2 fun h => ha (h ▸ hs)
  obtain ⟨q, hq⟩ := exists_rat_approx (C (d / P.eval a) * P) (insert a S) hδ
  refine ⟨q, fun x hx => ?_, ?_⟩
  · have h := hq x (Finset.mem_insert_of_mem hx)
    have hPx : P.eval x = 0 := by
      rw [eval_prod]
      exact Finset.prod_eq_zero hx (by simp)
    have h0 : (C (d / P.eval a) * P).eval x = 0 := by
      rw [eval_mul, hPx, mul_zero]
    rwa [h0, sub_zero] at h
  · have h := hq a (Finset.mem_insert_self a S)
    rwa [eval_mul, eval_C, div_mul_cancel₀ _ hPa] at h

/-! ### Density and cellularity in powers of the real line -/

/-- A set of real-valued functions that approximates every function uniformly on every finite set
of coordinates is dense in the product topology. -/
theorem dense_of_approx {ι : Type*} {D : Set (ι → ℝ)}
    (h : ∀ (I : Finset ι) (c : ι → ℝ) (ε : ℝ), 0 < ε → ∃ x ∈ D, ∀ i ∈ I, |x i - c i| < ε) :
    Dense D := by
  classical
  refine dense_iff_inter_open.2 fun U hU ⟨c, hc⟩ => ?_
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU c hc
  have hball : ∀ i ∈ I, ∃ ε > 0, Metric.ball (c i) ε ⊆ u i := fun i hi =>
    Metric.isOpen_iff.1 (hu i hi).1 _ (hu i hi).2
  choose! ε hε hεu using hball
  have key : ∀ J : Finset ι, J ⊆ I → ∃ δ > 0, ∀ i ∈ J, δ ≤ ε i := by
    intro J
    induction J using Finset.induction_on with
    | empty => exact fun _ => ⟨1, one_pos, by simp⟩
    | insert j J _ ih =>
      intro hJ
      obtain ⟨δ, hδ, hδJ⟩ := ih ((Finset.subset_insert _ _).trans hJ)
      refine ⟨min δ (ε j), lt_min hδ (hε j (hJ (Finset.mem_insert_self _ _))), fun i hi => ?_⟩
      rcases Finset.mem_insert.1 hi with rfl | hi
      · exact min_le_right _ _
      · exact (min_le_left _ _).trans (hδJ i hi)
  obtain ⟨δ, hδ, hδI⟩ := key I subset_rfl
  obtain ⟨x, hxD, hx⟩ := h I c δ hδ
  refine ⟨x, hsub fun i hi => hεu i hi ?_, hxD⟩
  rw [Metric.mem_ball, Real.dist_eq]
  exact (hx i (Finset.mem_coe.1 hi)).trans_le (hδI i hi)

/-- Hewitt–Marczewski–Pondiczery for powers of `ℝ` indexed by a set of size at most `𝔠`, in an
explicit form: if `e : ι → ℝ` is injective, the functions `i ↦ q (e i)`, `q` a polynomial with
rational coefficients, are dense in `ι → ℝ`. -/
theorem separableSpace_pi_real {ι : Type*} {e : ι → ℝ} (he : Injective e) :
    SeparableSpace (ι → ℝ) := by
  classical
  refine ⟨⟨range fun q : ℚ[X] => fun i => aeval (e i) q, countable_range _, ?_⟩⟩
  refine dense_of_approx fun I c ε hε => ?_
  suffices ∀ I : Finset ι, ∀ ε > 0, ∃ q : ℚ[X], ∀ i ∈ I, |aeval (e i) q - c i| < ε by
    obtain ⟨q, hq⟩ := this I ε hε
    exact ⟨_, mem_range_self q, hq⟩
  intro I
  induction I using Finset.induction_on with
  | empty => exact fun _ _ => ⟨0, by simp⟩
  | insert a I haI ih =>
    intro ε hε
    obtain ⟨q₀, hq₀⟩ := ih (ε / 2) (half_pos hε)
    have hea : e a ∉ I.image e := fun h => by
      obtain ⟨b, hb, hba⟩ := Finset.mem_image.1 h
      exact haI (he hba ▸ hb)
    obtain ⟨q, hq0, hqa⟩ := exists_rat_bump (I.image e) hea (c a - aeval (e a) q₀) (half_pos hε)
    refine ⟨q₀ + q, fun i hi => ?_⟩
    rw [map_add]
    rcases Finset.mem_insert.1 hi with rfl | hi
    · rw [show aeval (e i) q₀ + aeval (e i) q - c i = aeval (e i) q - (c i - aeval (e i) q₀) by
        ring]
      linarith
    · have h1 := hq₀ i hi
      have h2 := hq0 (e i) (Finset.mem_image_of_mem e hi)
      calc |aeval (e i) q₀ + aeval (e i) q - c i|
          = |(aeval (e i) q₀ - c i) + aeval (e i) q| := by ring_nf
        _ ≤ |aeval (e i) q₀ - c i| + |aeval (e i) q| := abs_add_le _ _
        _ < ε / 2 + ε / 2 := add_lt_add h1 h2
        _ = ε := add_halves ε

/-- A space admitting an inducing map with dense range into a separable space has countable
cellularity. -/
theorem topCellularity_le_aleph0_of_denseRange {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] [SeparableSpace Y] {f : X → Y} (hf : IsInducing f) (hd : DenseRange f) :
    topCellularity X ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro κ ⟨𝒰, hopen, hdisj, rfl⟩
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense Y
  have hpick : ∀ U : 𝒰, ∃ d ∈ D, ∃ V : Set Y, IsOpen V ∧ f ⁻¹' V = U ∧ d ∈ V := by
    intro U
    obtain ⟨V, hV, hVU⟩ := hf.isOpen_iff.1 (hopen U U.property).1
    obtain ⟨x, hx⟩ := (hopen U U.property).2
    have hVne : V.Nonempty := ⟨f x, by rw [← mem_preimage, hVU]; exact hx⟩
    obtain ⟨d, hdV, hdD⟩ := hDd.inter_open_nonempty V hV hVne
    exact ⟨d, hdD, V, hV, hVU, hdV⟩
  choose g hgD V hV hVU hgV using hpick
  have hinj : Injective fun U : 𝒰 => (⟨g U, hgD U⟩ : D) := by
    intro U W h
    simp only [Subtype.mk.injEq] at h
    by_contra hne
    have hne' : (U : Set X) ≠ W := fun h' => hne (Subtype.ext h')
    obtain ⟨x, hx⟩ := hd.exists_mem_open ((hV U).inter (hV W)) ⟨g U, hgV U, h ▸ hgV W⟩
    have hxU : x ∈ (U : Set X) := by rw [← hVU U]; exact hx.1
    have hxW : x ∈ (W : Set X) := by rw [← hVU W]; exact hx.2
    exact Set.disjoint_left.1 (hdisj U.property W.property hne') hxU hxW
  calc #𝒰 ≤ #D := mk_le_of_injective hinj
    _ ≤ ℵ₀ := mk_le_aleph0_iff.2 hDc.to_subtype

/-! ### An algebraically independent family of reals indexed by `ω₁ ⊕ ω₁` -/

/-- The type `ω₁` has cardinality `ℵ₁`. -/
theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [mk_toType, Ordinal.card_omega]

/-- The reals are transcendental over `ℚ`: they are uncountable. -/
theorem not_isAlgebraic_rat_real : ¬ Algebra.IsAlgebraic ℚ ℝ := by
  intro h
  have := Algebra.IsAlgebraic.cardinalMk_le_max ℚ ℝ
  rw [Cardinal.mk_real, Cardinal.mkRat, max_self] at this
  exact (Cardinal.aleph0_lt_continuum.trans_le this).false

/-- There is an algebraically independent family of reals indexed by `ω₁ ⊕ ω₁`. -/
theorem exists_family : ∃ r : OmegaOne ⊕ OmegaOne → ℝ, AlgebraicIndependent ℚ r := by
  obtain ⟨ι, x, hx⟩ := exists_isTranscendenceBasis' ℚ ℝ
  have hne : Nonempty ι := hx.nonempty_iff_transcendental.2
    (Algebra.transcendental_iff_not_isAlgebraic.2 not_isAlgebraic_rat_real)
  have hcard := hx.lift_cardinalMk_eq_max_lift
  simp only [lift_id, Cardinal.mk_real, Cardinal.mkRat] at hcard
  have hι : 𝔠 ≤ #ι := by
    by_contra hlt
    rw [not_le] at hlt
    have : ℵ₀ ⊔ #ι ⊔ ℵ₀ < 𝔠 :=
      max_lt (max_lt aleph0_lt_continuum hlt) aleph0_lt_continuum
    exact this.ne hcard.symm
  have hle : #(OmegaOne ⊕ OmegaOne) ≤ #ι := by
    rw [mk_sum, lift_id, mk_omegaOne, add_eq_self (aleph0_le_aleph 1)]
    exact aleph_one_le_continuum.trans hι
  obtain ⟨f⟩ := hle
  exact ⟨x ∘ f, hx.1.comp f f.injective⟩

/-- A fixed algebraically independent family of reals indexed by `ω₁ ⊕ ω₁`. -/
def r : OmegaOne ⊕ OmegaOne → ℝ := Classical.choose exists_family

/-- The family `r` is algebraically independent over `ℚ`. -/
theorem r_algebraicIndependent : AlgebraicIndependent ℚ r := Classical.choose_spec exists_family

/-- The family `r` is injective. -/
theorem r_injective : Injective r := r_algebraicIndependent.injective

/-! ### The field and its embeddings -/

/-- For `o = none`, the variable `t_j` is sent to `r (inl j)`; for `o = some γ`, it is sent to
`r (inl j)` when `j < γ` and to `r (inr j)` otherwise. -/
def idx : Option OmegaOne → OmegaOne → OmegaOne ⊕ OmegaOne
  | none, j => Sum.inl j
  | some γ, j => if j < γ then Sum.inl j else Sum.inr j

/-- Each `idx o` is injective. -/
theorem idx_injective (o : Option OmegaOne) : Injective (idx o) := by
  intro j k h
  cases o with
  | none => exact Sum.inl_injective h
  | some γ =>
    simp only [idx] at h
    split_ifs at h <;> simp_all

/-- The polynomial ring `ℚ[t_j : j < ω₁]`. -/
abbrev P : Type := MvPolynomial OmegaOne ℚ

/-- The evaluation of `ℚ[t_j : j < ω₁]` at the family `r ∘ idx o`. -/
def ev (o : Option OmegaOne) : P →ₐ[ℚ] ℝ := MvPolynomial.aeval (r ∘ idx o)

/-- Each evaluation `ev o` is injective. -/
theorem ev_injective (o : Option OmegaOne) : Injective (ev o : P →+* ℝ) :=
  r_algebraicIndependent.comp _ (idx_injective o)

/-- The rational function field `ℚ(t_j : j < ω₁)`. -/
def Witness : Type := FractionRing P

instance : Field Witness := inferInstanceAs (Field (FractionRing P))

instance : Algebra P Witness := inferInstanceAs (Algebra P (FractionRing P))

instance : IsFractionRing P Witness := inferInstanceAs (IsFractionRing P (FractionRing P))

/-- The field embeddings `ℚ(t_j : j < ω₁) → ℝ` extending `ev o`. -/
def emb (o : Option OmegaOne) : Witness →+* ℝ := IsFractionRing.lift (ev_injective o)

/-- `emb o` extends `ev o`. -/
theorem emb_algebraMap (o : Option OmegaOne) (p : P) :
    emb o (algebraMap P Witness p) = ev o p :=
  IsFractionRing.lift_algebraMap _ _

/-- All the embeddings at once. -/
def Φ (x : Witness) : Option OmegaOne → ℝ := fun o => emb o x

/-- The topology induced by the embeddings `emb o`. -/
instance : TopologicalSpace Witness := .induced Φ inferInstance

/-- The topology of `Witness` is induced by `Φ`. -/
theorem isInducing_Φ : IsInducing Φ := ⟨rfl⟩

/-- Each embedding is continuous. -/
theorem continuous_emb (o : Option OmegaOne) : Continuous (emb o) :=
  (continuous_apply o).comp isInducing_Φ.continuous

/-- `Φ` is a topological embedding. -/
theorem isEmbedding_Φ : IsEmbedding Φ :=
  ⟨isInducing_Φ, fun _ _ h => (emb none).injective (congrFun h none)⟩

/-! ### Topological field -/

/-- `Witness` is a Hausdorff topological field. -/
theorem isTopologicalField : IsTopologicalField Witness := by
  refine ⟨isEmbedding_Φ.t2Space, ?_, ?_, ?_, ?_⟩
  · refine isInducing_Φ.continuous_iff.2 (continuous_pi fun o => ?_)
    simp only [comp_def, Φ, map_add]
    exact ((continuous_emb o).comp continuous_fst).add ((continuous_emb o).comp continuous_snd)
  · refine isInducing_Φ.continuous_iff.2 (continuous_pi fun o => ?_)
    simp only [comp_def, Φ, map_neg]
    exact (continuous_emb o).neg
  · refine isInducing_Φ.continuous_iff.2 (continuous_pi fun o => ?_)
    simp only [comp_def, Φ, map_mul]
    exact ((continuous_emb o).comp continuous_fst).mul ((continuous_emb o).comp continuous_snd)
  · refine isInducing_Φ.continuousOn_iff.2 (continuousOn_pi.2 fun o => ?_)
    simp only [comp_def, Φ, map_inv₀]
    exact (continuous_emb o).continuousOn.inv₀ fun x hx => (_root_.map_ne_zero _).2 hx

/-! ### Countable cellularity -/

/-- Evaluation of `emb o` at the image of a one-variable polynomial in `t_β`. -/
theorem emb_poly (o : Option OmegaOne) (β : OmegaOne) (q : ℚ[X]) :
    emb o (algebraMap P Witness (aeval (MvPolynomial.X β) q)) = aeval (r (idx o β)) q := by
  rw [emb_algebraMap, ev, ← Polynomial.aeval_algHom_apply, MvPolynomial.aeval_X, comp_apply]

/-- The embeddings jointly approximate any targets on finitely many coordinates. -/
theorem exists_approx (S : Finset OmegaOne) (c : Option OmegaOne → ℝ) :
    ∀ ε > 0, ∃ x : Witness, |emb none x - c none| < ε ∧
      ∀ s ∈ S, |emb (some s) x - c (some s)| < ε := by
  classical
  induction S using Finset.induction_on_min with
  | empty =>
    intro ε hε
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show c none - ε < c none + ε by linarith)
    refine ⟨(q : Witness), ?_, by simp⟩
    rw [map_ratCast]
    exact abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩
  | insert β S hβ ih =>
    intro ε hε
    obtain ⟨x, hx0, hxS⟩ := ih (ε / 2) (half_pos hε)
    have hne : r (Sum.inr β) ∉ ({r (Sum.inl β)} : Finset ℝ) := by
      simp only [Finset.mem_singleton]
      exact fun h => Sum.inr_ne_inl (r_injective h)
    obtain ⟨q, hq0, hqa⟩ := exists_rat_bump {r (Sum.inl β)} hne
      (c (some β) - emb (some β) x) (half_pos hε)
    have hq0' := hq0 _ (Finset.mem_singleton_self _)
    set y : Witness := algebraMap P Witness (aeval (MvPolynomial.X β) q)
    have small : ∀ o, idx o β = Sum.inl β → ∀ t, |emb o x - t| < ε / 2 →
        |emb o (x + y) - t| < ε := by
      intro o ho t ht
      rw [map_add, emb_poly, ho]
      calc |emb o x + aeval (r (Sum.inl β)) q - t|
          = |(emb o x - t) + aeval (r (Sum.inl β)) q| := by ring_nf
        _ ≤ |emb o x - t| + |aeval (r (Sum.inl β)) q| := abs_add_le _ _
        _ < ε / 2 + ε / 2 := add_lt_add ht hq0'
        _ = ε := add_halves ε
    refine ⟨x + y, small none rfl _ hx0, fun s hs => ?_⟩
    rcases Finset.mem_insert.1 hs with rfl | hs
    · rw [map_add, emb_poly, show idx (some s) s = Sum.inr s by simp [idx],
        show emb (some s) x + aeval (r (Sum.inr s)) q - c (some s) =
          aeval (r (Sum.inr s)) q - (c (some s) - emb (some s) x) by ring]
      linarith
    · exact small (some s) (by simp [idx, hβ s hs]) _ (hxS s hs)

/-- `Witness` is dense in `ℝ ^ Option ω₁`. -/
theorem denseRange_Φ : DenseRange Φ := by
  classical
  refine dense_of_approx fun I c ε hε => ?_
  obtain ⟨x, hx0, hxS⟩ := exists_approx (I.preimage some (Option.some_injective _).injOn) c ε hε
  refine ⟨Φ x, mem_range_self x, fun o _ => ?_⟩
  cases o with
  | none => exact hx0
  | some s => exact hxS s (Finset.mem_preimage.2 ‹_›)

/-- `Option ω₁` injects into `ℝ`. -/
theorem exists_injective_option_real : ∃ e : Option OmegaOne → ℝ, Injective e := by
  have : #(Option OmegaOne) ≤ #ℝ := by
    rw [mk_option, mk_omegaOne, Cardinal.mk_real]
    rw [add_one_eq (aleph0_le_aleph 1)]
    exact aleph_one_le_continuum
  obtain ⟨f⟩ := this
  exact ⟨f, f.injective⟩

/-- `Witness` has countable cellularity. -/
theorem topCellularity_le : topCellularity Witness ≤ ℵ₀ := by
  obtain ⟨e, he⟩ := exists_injective_option_real
  have := separableSpace_pi_real he
  exact topCellularity_le_aleph0_of_denseRange isInducing_Φ denseRange_Φ

/-! ### Non-separability -/

/-- `Witness` is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace Witness := by
  intro hs
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense Witness
  have hfr : ∀ z : Witness, ∃ a b : P, algebraMap P Witness a / algebraMap P Witness b = z :=
    fun z => let ⟨a, b, _, h⟩ := IsFractionRing.div_surjective P z; ⟨a, b, h⟩
  choose A B hAB using hfr
  set V : Set OmegaOne := ⋃ z ∈ D, (((A z).vars ∪ (B z).vars : Finset OmegaOne) : Set OmegaOne)
  have hV : V.Countable := hDc.biUnion fun z _ => Finset.countable_toSet _
  obtain ⟨u, hu⟩ := OmegaOne.bddAbove_of_countable hV
  obtain ⟨γ, hγ⟩ := exists_gt u
  have hagree : ∀ p : P, (∀ j ∈ p.vars, j < γ) → ev none p = ev (some γ) p := by
    intro p hp
    refine MvPolynomial.hom_congr_vars (f₁ := (ev none : P →+* ℝ))
      (f₂ := (ev (some γ) : P →+* ℝ)) ?_ (fun i hi _ => ?_) rfl
    · ext a
      simp [ev]
    · simp [ev, idx, hp i hi]
  have hvA : ∀ z ∈ D, ∀ j ∈ (A z).vars, j < γ := fun z hz j hj =>
    (hu (mem_biUnion hz (by simp [hj]))).trans_lt hγ
  have hvB : ∀ z ∈ D, ∀ j ∈ (B z).vars, j < γ := fun z hz j hj =>
    (hu (mem_biUnion hz (by simp [hj]))).trans_lt hγ
  have hE : IsClosed {z : Witness | emb none z = emb (some γ) z} :=
    isClosed_eq (continuous_emb _) (continuous_emb _)
  have hsub : D ⊆ {z : Witness | emb none z = emb (some γ) z} := by
    intro z hz
    simp only [mem_ofPred_eq]
    rw [← hAB z, map_div₀, map_div₀, emb_algebraMap, emb_algebraMap, emb_algebraMap,
      emb_algebraMap, hagree _ (hvA z hz), hagree _ (hvB z hz)]
  have hcl := hE.closure_subset_iff.2 hsub
  rw [hDd.closure_eq] at hcl
  have ht := hcl (mem_univ (algebraMap P Witness (MvPolynomial.X γ)))
  simp only [mem_ofPred_eq, emb_algebraMap, ev, MvPolynomial.aeval_X, comp_apply, idx,
    lt_irrefl, ite_false] at ht
  exact Sum.inl_ne_inr (r_injective ht)

/-- Shakhmatov's question (Problem 10.15 of Arhangel'skii's chapter) has a negative answer: the
field `ℚ(t_j : j < ω₁)`, topologized by `ω₁` many embeddings into `ℝ`, is a Hausdorff topological
field of countable cellularity that is not separable. -/
theorem disproved : ¬ ShakhmatovCccTopologicalFieldSeparable := fun h =>
  not_separableSpace (h Witness isTopologicalField topCellularity_le)

end TopologyByExample.OpenProblems.Solutions.TbeOp1570
