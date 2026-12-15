/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CpOmegaOnePlusOne.SigmaMetacompact
public import TopologyByExample.Theorems.Metacompactness

/-!
# `C_p([0, ω₁])` is metacompact

Let `K` be a complete linear order with a successor function and the order topology (for
instance `[0, ω₁]`), and let `X` be homeomorphic to `K`. We show that if `C_p(X)` is
`σ`-metacompact then it is metacompact (`TopologyByExample.CpOrdinal.metacompact_of_sigma`), and
so `C_p([0, ω₁])` is metacompact (`TopologyByExample.CpOrdinal.metacompact_cp`).

* *Finite cut tests.* For `g ∈ C_p(X)` and `ε > 0` there is an open neighbourhood `V` of `g`
  such that every `f ∈ V` controls the oscillation of `g`: for all `s, t` there are `u, v` in the
  interval between `s` and `t` with `|g s - g t| ≤ |f u - f v| + 4ε`. It tests `f` at the bottom
  point and at both sides of finitely many cuts.
* *Limits.* Functions whose tests contain a fixed point lie in a common bounded product. When the
  errors tend to zero, the interval estimate makes every pointwise limit continuous.
* *Refinement.* Shrink an increasing sequence of open sets using the least layer containing each
  centre. A point meeting unboundedly many shrunk layers would force the centres to have a
  continuous limit, contradicting the open cover.

As before, `C_p(X)` is presented as the subtype `{f : X → ℝ // Continuous f}` of `X → ℝ`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.CpOrdinal

section Cuts

variable {K X : Type} [CompleteLinearOrder K] [SuccOrder K]
  [TopologicalSpace K] [OrderTopology K] [TopologicalSpace X]

/-- An estimate on the oscillation over the entire interval between two arguments. -/
def Controlled (f g : K → ℝ) (ε : ℝ) : Prop :=
  ∀ s t, ∃ u ∈ uIcc s t, ∃ v ∈ uIcc s t,
    |g s - g t| ≤ |f u - f v| + 4 * ε

omit [TopologicalSpace K] [OrderTopology K] in
private theorem cut_estimate {g f : K → ℝ} {ε : ℝ} (F : Finset K)
    (hF : ∀ a b, a ≤ b → |g a - g b| ≥ ε → ∃ i ∈ F, a ≤ i ∧ i < b)
    (h : ∀ i ∈ F, |f i - g i| < ε ∧ |f (Order.succ i) - g (Order.succ i)| < ε)
    (hε : 0 < ε) (s t : K) (hst : s ≤ t) :
    ∃ u ∈ Icc s t, ∃ v ∈ Icc s t, |g s - g t| ≤ |f u - f v| + 4 * ε := by
  let A := F.filter fun i => s ≤ i ∧ i < t
  by_cases hA : A.Nonempty
  · let i := A.min' hA
    let j := A.max' hA
    have hi : i ∈ A := A.min'_mem hA
    have hj : j ∈ A := A.max'_mem hA
    obtain ⟨hiF, hsi, hit⟩ := Finset.mem_filter.mp hi
    obtain ⟨hjF, hsj, hjt⟩ := Finset.mem_filter.mp hj
    have hit' : Order.succ j ≤ t := Order.succ_le_of_lt hjt
    have hgi : |g s - g i| < ε := by
      by_contra! hn
      obtain ⟨k, hk, hsk, hki⟩ := hF s i hsi hn
      exact hki.not_ge (A.min'_le _ (Finset.mem_filter.mpr ⟨hk, hsk, hki.trans hit⟩))
    have hgj : |g (Order.succ j) - g t| < ε := by
      by_contra! hn
      obtain ⟨k, hk, hjk, hkt⟩ := hF _ t hit' hn
      have hlt := Order.lt_succ_of_not_isMax (not_isMax_of_lt hjt)
      exact (hlt.trans_le hjk).not_ge
        (A.le_max' _ (Finset.mem_filter.mpr ⟨hk, hsj.trans (Order.le_succ j) |>.trans hjk, hkt⟩))
    refine ⟨i, ⟨hsi, hit.le⟩, Order.succ j, ⟨hsj.trans (Order.le_succ _), hit'⟩, ?_⟩
    have h₁ := abs_lt.mp hgi
    have h₂ := abs_lt.mp hgj
    have h₃ := abs_lt.mp (h i hiF).1
    have h₄ := abs_lt.mp (h j hjF).2
    have h₅ := abs_le.mp (le_refl |f i - f (Order.succ j)|)
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  · have hst' : |g s - g t| < ε := by
      by_contra! hn
      obtain ⟨i, hi, hs, ht⟩ := hF s t hst hn
      exact hA ⟨i, Finset.mem_filter.mpr ⟨hi, hs, ht⟩⟩
    exact ⟨s, left_mem_Icc.mpr hst, s, left_mem_Icc.mpr hst,
      by rw [sub_self, abs_zero]; linarith⟩

/-- Choose a pointwise open test at `g` with precision `ε`. -/
theorem exists_test (e : K ≃ₜ X) (g : {f : X → ℝ // Continuous f}) {ε : ℝ} (hε : 0 < ε) :
    ∃ V : Set {f : X → ℝ // Continuous f}, IsOpen V ∧ g ∈ V ∧
      ∀ f ∈ V, |f.val (e ⊥) - g.val (e ⊥)| < ε ∧
        Controlled (f.val ∘ e) (g.val ∘ e) ε := by
  classical
  let G := g.val ∘ e
  obtain ⟨F, _, hF⟩ := exists_finite_sep G (g.property.comp e.continuous) ε univ
    (fun s t h => by
      rcases lt_trichotomy s t with hst | hst | hst
      · exact ⟨s, mem_univ _, by simp [hst.not_ge]⟩
      · subst t; simp [hε.not_ge] at h
      · exact ⟨t, mem_univ _, by simp [hst.not_ge]⟩)
  have hsep (a b : K) (hab : a ≤ b) (h : |G a - G b| ≥ ε) :
      ∃ i ∈ F, a ≤ i ∧ i < b := by
    obtain ⟨i, hi, hne⟩ := hF a b h
    by_cases hai : a ≤ i
    · exact ⟨i, hi, hai, lt_of_not_ge fun hbi => hne (propext ⟨fun _ => hbi, fun _ => hai⟩)⟩
    · exact (hne (propext ⟨fun h => (hai h).elim, fun h => hab.trans h⟩)).elim
  let B (i : K) := {f : {f : X → ℝ // Continuous f} | |f.val (e i) - G i| < ε}
  have ho (i : K) : IsOpen (B i) := by
    have he : Continuous (fun f : {f : X → ℝ // Continuous f} => f.val (e i)) :=
      (continuous_apply (e i)).comp continuous_subtypeVal
    exact isOpen_lt (he.sub (continuous_const (y := G i))).abs continuous_const
  have hg (i : K) : g ∈ B i := by simpa [B, G] using hε
  refine ⟨B ⊥ ∩ ⋂ i ∈ F, B i ∩ B (Order.succ i), (ho _).inter
    (isOpen_biInter_finset fun i _ => (ho i).inter (ho _)),
    ⟨hg _, mem_iInter₂.mpr fun i _ => ⟨hg i, hg _⟩⟩, ?_⟩
  intro f hf
  have ht := cut_estimate (f := f.val ∘ e) F hsep (fun i hi => mem_iInter₂.mp hf.2 i hi) hε
  refine ⟨hf.1, fun s t => ?_⟩
  rcases le_total s t with h | h
  · rw [uIcc_of_le h]
    exact ht s t h
  · rw [uIcc_comm, uIcc_of_le h, abs_sub_comm (g.val ∘ e <| s)]
    exact ht t s h

end Cuts

section Limit

variable {K X : Type} [CompleteLinearOrder K] [TopologicalSpace K] [OrderTopology K]
  [TopologicalSpace X]

private theorem continuous_limit {l : Filter ℕ} [l.NeBot] {f h : K → ℝ}
    (hf : Continuous f) (g : ℕ → K → ℝ) (ε : ℕ → ℝ) (hε : Tendsto ε l (𝓝 0))
    (hc : ∀ n, Controlled f (g n) (ε n)) (ht : Tendsto g l (𝓝 h)) : Continuous h := by
  rw [continuous_iff_continuousAt]
  intro x
  apply Metric.tendsto_nhds.mpr
  intro δ hδ
  let U := {u | |f u - f x| < δ / 4}
  have hu : U ∈ 𝓝 x := by
    have hm := (hf.tendsto x).eventually (Metric.ball_mem_nhds _ (show 0 < δ / 4 by positivity))
    simpa only [U, Metric.mem_ball, Real.dist_eq, eventually_iff] using hm
  filter_upwards [ordConnectedComponent_mem_nhds.mpr hu] with y hy
  have hw : Tendsto (fun n => |g n x - g n y|) l (𝓝 |h x - h y|) :=
    ((tendsto_pi_nhds.mp ht x).sub (tendsto_pi_nhds.mp ht y)).abs
  have hb : |h x - h y| ≤ δ / 2 + 4 * 0 := by
    apply le_of_tendsto_of_tendsto hw
      (tendsto_const_nhds.add (tendsto_const_nhds.mul hε))
    refine Eventually.of_forall fun n => ?_
    obtain ⟨u, hu', v, hv', h⟩ := hc n x y
    have h₁ := abs_lt.mp (show |f u - f x| < δ / 4 from mem_ordConnectedComponent.mp hy hu')
    have h₂ := abs_lt.mp (show |f v - f x| < δ / 4 from mem_ordConnectedComponent.mp hy hv')
    have h₃ : |f u - f v| ≤ δ / 2 := abs_le.mpr ⟨by linarith, by linarith⟩
    exact h.trans (add_le_add_left h₃ _)
  rw [Real.dist_eq, abs_sub_comm]
  linarith

private theorem uniform_bound {f : K → ℝ} (hf : Continuous f) :
    ∃ M : ℝ, ∀ (g : K → ℝ) (ε : ℝ), ε ≤ 1 → |f ⊥ - g ⊥| < ε →
      Controlled f g ε → ∀ x, g x ∈ Icc (-M) M := by
  obtain ⟨M, hM⟩ := isCompact_univ.bddAbove_image hf.abs.continuousOn
  have hb (x : K) : -M ≤ f x ∧ f x ≤ M := abs_le.mp (hM (mem_image_of_mem _ (mem_univ x)))
  refine ⟨3 * M + 5, fun g ε hε h₀ hc x => ?_⟩
  obtain ⟨u, _, v, _, h⟩ := hc ⊥ x
  have hl : |f u - f v| ≤ 2 * M :=
    abs_le.mpr ⟨by linarith [hb u, hb v], by linarith [hb u, hb v]⟩
  have ht := abs_le.mp (h.trans (add_le_add_left hl _))
  exact ⟨by linarith [hb ⊥, abs_lt.mp h₀], by linarith [hb ⊥, abs_lt.mp h₀]⟩

/-- Every sequence of centers whose tests contain `f`, at vanishing precisions bounded
by one, has a pointwise ultrafilter limit in the continuous function space. -/
theorem centers_limit (e : K ≃ₜ X) (f : {f : X → ℝ // Continuous f})
    (g : ℕ → {f : X → ℝ // Continuous f}) (ε : ℕ → ℝ)
    (he : Tendsto ε atTop (𝓝 0)) (he' : ∀ n, ε n ≤ 1)
    (hc : ∀ n, |f.val (e ⊥) - (g n).val (e ⊥)| < ε n ∧
      Controlled (f.val ∘ e) ((g n).val ∘ e) (ε n)) :
    ∃ h : {f : X → ℝ // Continuous f},
      Tendsto g ((Ultrafilter.of (atTop : Filter ℕ)) : Filter ℕ) (𝓝 h) := by
  let l : Ultrafilter ℕ := Ultrafilter.of atTop
  let G : ℕ → K → ℝ := fun n => (g n).val ∘ e
  have hf := f.property.comp e.continuous
  obtain ⟨M, hM⟩ := uniform_bound hf
  have hcomp : IsCompact {h : K → ℝ | ∀ x, h x ∈ Icc (-M) M} :=
    isCompact_pi_infinite fun _ => isCompact_Icc
  obtain ⟨h, _, hh⟩ := hcomp.ultrafilter_le_nhds (l.map G) (le_principal_iff.mpr
    (show ∀ᶠ n in (l : Filter ℕ), ∀ x, G n x ∈ Icc (-M) M from
      Eventually.of_forall fun n => hM _ _ (he' n) (hc n).1 (hc n).2))
  have ht : Tendsto G (l : Filter ℕ) (𝓝 h) := hh
  have hcont := continuous_limit hf G ε (he.mono_left (Ultrafilter.of_le _))
    (fun n => (hc n).2) ht
  refine ⟨⟨h ∘ e.symm, hcont.comp e.symm.continuous⟩, ?_⟩
  apply tendsto_subtype_rng.mpr
  apply tendsto_pi_nhds.mpr
  intro x
  simpa only [G, comp_apply, e.apply_symm_apply] using tendsto_pi_nhds.mp ht (e.symm x)

end Limit

section Refinement

variable {K X : Type} [CompleteLinearOrder K] [SuccOrder K]
  [TopologicalSpace K] [OrderTopology K] [TopologicalSpace X]

private theorem shrink (e : K ≃ₜ X) (U : ℕ → Set {f : X → ℝ // Continuous f})
    (ho : ∀ n, IsOpen (U n))
    (hc : ∀ f, ∃ n, f ∈ U n) :
    ∃ W : ℕ → Set {f : X → ℝ // Continuous f}, (∀ n, IsOpen (W n)) ∧ (∀ n, W n ⊆ U n) ∧
      (∀ f, ∃ n, f ∈ W n) ∧ ∀ f, {n | f ∈ W n}.Finite := by
  classical
  let r (g : {f : X → ℝ // Continuous f}) := Nat.find (hc g)
  let ε (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  choose V hv hmem ht using fun g : {f : X → ℝ // Continuous f} =>
    exists_test e g (show 0 < ε (r g) by unfold ε; positivity)
  let W (n : ℕ) := U n ∩ ⋃ g : {g | r g = n}, V g.val
  refine ⟨W, fun n => (ho n).inter (isOpen_iUnion fun g => hv g.val),
    fun _ => inter_subset_left, fun g => ⟨r g, Nat.find_spec (hc g),
      mem_iUnion.mpr ⟨⟨g, rfl⟩, hmem g⟩⟩, fun f => ?_⟩
  by_contra hi
  have hbad (k : ℕ) : ∃ g, k < r g ∧ f ∈ V g := by
    obtain ⟨n, hn, hk⟩ := Set.Infinite.exists_gt hi k
    obtain ⟨g, hg⟩ := mem_iUnion.mp hn.2
    exact ⟨g.val, by rw [g.property]; exact hk, hg⟩
  choose g hg hw using hbad
  have hr : Tendsto (fun k => r (g k)) atTop atTop :=
    tendsto_atTop_mono (fun k => (hg k).le) tendsto_id
  have he : Tendsto (fun k => ε (r (g k))) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat.comp hr
  have he' (k : ℕ) : ε (r (g k)) ≤ 1 := by
    unfold ε
    exact div_le_one_of_le₀ (by simp) (by positivity)
  obtain ⟨h, hh⟩ := centers_limit e f g _ he he' (fun n => ht (g n) f (hw n))
  obtain ⟨n, hn⟩ := hc h
  have h1 := hh.eventually ((ho n).mem_nhds hn)
  have h2 := (eventually_ge_atTop n).filter_mono (Ultrafilter.of_le _)
  obtain ⟨k, hk, hnk⟩ := (h1.and h2).exists
  exact (hg k).not_ge ((Nat.find_min' (hc (g k)) hk).trans hnk)

/-- If the domain is homeomorphic to a complete linear order with a successor operation
and the order topology, σ-point-finite open refinements of covers of the pointwise
function space imply metacompactness of that space. -/
theorem metacompact_of_sigma (e : K ≃ₜ X) (hs : SigmaMetacompact {f : X → ℝ // Continuous f}) :
    MetacompactSpace {f : X → ℝ // Continuous f} := by
  classical
  constructor
  intro A ho hcov
  obtain ⟨V, hv, hV⟩ := hs A ho hcov
  let U (n : ℕ) := ⋃ j ≤ n, ⋃₀ V j
  have hu (n : ℕ) : IsOpen (U n) :=
    isOpen_iUnion fun j => isOpen_iUnion fun _ =>
      isOpen_sUnion fun v h => ((hv j).1 v h).1
  have hc (x : {f : X → ℝ // Continuous f}) : ∃ n, x ∈ U n := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (eq_univ_iff_forall.mp hV x)
    exact ⟨n, mem_iUnion₂.mpr ⟨n, le_rfl, hn⟩⟩
  obtain ⟨W, hw, hsub, hW, hfin⟩ := shrink e U hu hc
  let R := {v : Set {f : X → ℝ // Continuous f} | ∃ n j, j ≤ n ∧ ∃ w ∈ V j, v = W n ∩ w}
  refine ⟨R, ?_, eq_univ_iff_forall.mpr ?_, ?_, ?_⟩
  · rintro _ ⟨n, j, _, w, h, rfl⟩
    exact (hw n).inter ((hv j).1 w h).1
  · intro x
    obtain ⟨n, hn⟩ := hW x
    obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp (hsub n hn)
    obtain ⟨w, hw, hx⟩ := mem_sUnion.mp hx
    exact mem_sUnion.mpr ⟨W n ∩ w, ⟨n, j, hj, w, hw, rfl⟩, hn, hx⟩
  · intro x
    have hf : {v ∈ R | x ∈ v}.Finite := by
      refine ((hfin x).biUnion fun n _ => (finite_Iic n).biUnion fun j _ =>
        ((hv j).2 x).image (fun w => W n ∩ w)).subset ?_
      rintro v ⟨⟨n, j, hj, w, h, rfl⟩, hx, hw⟩
      exact mem_iUnion₂.mpr ⟨n, hx, mem_iUnion₂.mpr ⟨j, hj, w, ⟨h, hw⟩, rfl⟩⟩
    exact (hf.preimage (f := (Subtype.val : R → _)) Subtype.val_injective.injOn).subset
      fun v h => ⟨v.property, h⟩
  · rintro _ ⟨n, j, _, w, h, rfl⟩
    obtain ⟨u, hu, hsub⟩ := ((hv j).1 w h).2
    exact ⟨u, hu, inter_subset_right.trans hsub⟩

/-- The pointwise space of real-valued continuous functions on the first uncountable
ordinal with its endpoint is metacompact. -/
theorem metacompact_cp : MetacompactSpace {f : OnePoint OmegaOne → ℝ // Continuous f} :=
  metacompact_of_sigma OmegaOnePlusOne.homeomorphWithTop.symm isSigmaMetacompact_cpSpace

end Refinement

/-- `C_p([0, ω₁])`, as the library's pointwise function space, is metacompact. -/
theorem metacompactSpace_pointwiseFunctionSpace :
    MetacompactSpace (PointwiseFunctionSpace (OnePoint OmegaOne) ℝ) :=
  (Homeomorph.metacompactSpace_iff PointwiseFunctionSpace.homeomorphSubtype).2 metacompact_cp

end TopologyByExample.CpOrdinal
