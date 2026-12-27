/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Resolved.GenericBranches
import TopologyByExample.Theorems.CompleteProperties

/-!
# The `Gδ`-points of a Gul'ko compact space

Tkachuk asks whether the set of all `Gδ`-points of a Gul'ko compact space `K` contains a dense
Čech-complete subspace. We give an elementary proof that `K` has a dense `Gδ`-set consisting of
`Gδ`-points.

Let `C_p(K)` be the image under `f` of a closed subset `F` of `C × M`, where `C` is compact and `M`
is separable and metrizable. For open `U ⊆ M` let `E U` be the set of all `f (c, z)`, `z ∈ U`. We
construct nonempty open sets `V 0 ⊇ V 1 ⊇ …` and points `a n ∈ V (n + 1)`. At step `n` a basic open
set `U`, a number `ε > 0` and a rational polynomial `p` are given. If each function in `E U` varies
by at most `ε` on `V n`, nothing is done. Otherwise some `g ∈ E U` varies by more than `ε`, and we
can choose `V (n + 1)` in such a way that `g` differs on `V (n + 1)` by at least `ε / 2` from the
value of `p` at the numbers `g (a i)`, `i < n`.

Then the intersection of the sets `V n` is a point. If not, some `g = f (c, z)` varies by more than
`ε` on it. Let `y` be a cluster point of the sequence `(a n)`. For every `p` and every `U` that
contains `z` there is `g' ∈ E U` that differs at `y` by at least `ε / 2` from the value of `p`. As
`C` is compact, there is such a function `g'` in the compact set of all `f (c, z)`. This contradicts
the theorem of Stone and Weierstrass. Finally a dense `Gδ`-set of points is obtained from the
construction by means of maximal disjoint families.

That a Gul'ko compact space has a dense metrizable `Gδ`-subspace is a known theorem (G. Gruenhage,
*A note on Gul'ko compact spaces*, Proc. Amer. Math. Soc. 100 (1987)).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.GulkoPoints

open GenericBranches

private theorem continuous_eval {K : Type} [TopologicalSpace K] (x : K) :
    Continuous fun g : CpSpace K ↦ g.val x :=
  (continuous_apply x).comp continuous_subtypeVal

private theorem aeval_congr {p : MvPolynomial ℕ ℚ} {q r : ℕ → ℝ} (h : ∀ i ∈ p.vars, q i = r i) :
    MvPolynomial.aeval q p = MvPolynomial.aeval r p :=
  MvPolynomial.eval₂Hom_congr' rfl (fun i hi _ ↦ h i hi) rfl

variable {K : Type} [TopologicalSpace K]

/-- A state: an open set and the points chosen so far. -/
private abbrev State (K : Type) [TopologicalSpace K] : Type := {V : Set K // IsOpen V} × (ℕ → K)

/-- The step for the set `E` of functions, the number `ε` and the polynomial `p`. -/
private def Step (E : Set (CpSpace K)) (ε : ℝ) (p : MvPolynomial ℕ ℚ) (n : ℕ)
    (s t : State K) : Prop :=
  closure t.1.val ⊆ s.1.val ∧ (∃ v ∈ t.1.val, t.2 = Function.update s.2 n v) ∧
    ((∀ g ∈ E, ∀ x ∈ t.1.val, ∀ y ∈ t.1.val, |g.val x - g.val y| ≤ ε) ∨
      ∃ g ∈ E, ∀ x ∈ t.1.val, ε / 2 ≤ |g.val x - MvPolynomial.aeval (fun i ↦ g.val (s.2 i)) p|)

private theorem exists_step [RegularSpace K] (E : Set (CpSpace K)) (ε : ℝ)
    (p : MvPolynomial ℕ ℚ) (n : ℕ) (s : State K) {W : Set K} (hWs : W ⊆ s.1.val) (hW : IsOpen W)
    (hne : W.Nonempty) : ∃ t, Step E ε p n s t ∧ t.1.val ⊆ W ∧ t.1.val.Nonempty := by
  have key : ∃ V ⊆ W, IsOpen V ∧ V.Nonempty ∧
      ((∀ g ∈ E, ∀ x ∈ V, ∀ y ∈ V, |g.val x - g.val y| ≤ ε) ∨
        ∃ g ∈ E, ∀ x ∈ V,
          ε / 2 ≤ |g.val x - MvPolynomial.aeval (fun i ↦ g.val (s.2 i)) p|) := by
    by_cases h : ∀ g ∈ E, ∀ x ∈ W, ∀ y ∈ W, |g.val x - g.val y| ≤ ε
    · exact ⟨W, Subset.rfl, hW, hne, Or.inl h⟩
    push Not at h
    obtain ⟨g, hg, x, hx, y, hy, hxy⟩ := h
    let c : ℝ := MvPolynomial.aeval (fun i ↦ g.val (s.2 i)) p
    have h1 : ∃ w ∈ W, ε / 2 < |g.val w - c| := by
      by_contra! h2
      have h3 := h2 x hx
      have h4 := h2 y hy
      rw [abs_sub_comm] at h4
      have h5 := abs_sub_le (g.val x) c (g.val y)
      linarith
    obtain ⟨w, hw, hwc⟩ := h1
    refine ⟨W ∩ {v | ε / 2 < |g.val v - c|}, inter_subset_left, hW.inter ?_, ⟨w, hw, hwc⟩,
      Or.inr ⟨g, hg, fun v hv ↦ hv.2.le⟩⟩
    exact isOpen_lt continuous_const (g.property.sub continuous_const).abs
  obtain ⟨V, hVW, hV, ⟨v, hv⟩, hor⟩ := key
  obtain ⟨V', hvV', hV', hsub⟩ : ∃ V', v ∈ V' ∧ IsOpen V' ∧ closure V' ⊆ V := by
    obtain ⟨N, ⟨hN, hNc⟩, hNV⟩ := (closed_nhds_basis v).mem_iff.1 (hV.mem_nhds hv)
    exact ⟨interior N, mem_interior_iff_mem_nhds.2 hN, isOpen_interior,
      (closure_minimal interior_subset hNc).trans hNV⟩
  have hsub' : V' ⊆ V := subset_closure.trans hsub
  refine ⟨(⟨V', hV'⟩, Function.update s.2 n v), ⟨(hsub.trans hVW).trans hWs, ⟨v, hvV', rfl⟩, ?_⟩,
    hsub'.trans hVW, v, hvV'⟩
  rcases hor with h | ⟨g, hg, h⟩
  · exact Or.inl fun g hg x hx y hy ↦ h g hg x (hsub' hx) y (hsub' hy)
  · exact Or.inr ⟨g, hg, fun x hx ↦ h x (hsub' hx)⟩

/-- The functions `f (c, z)` with `z ∈ U`. -/
private def part {C M : Type} {F : Set (C × M)} (f : F → CpSpace K) (U : Set M) :
    Set (CpSpace K) := f '' {q | q.val.2 ∈ U}

/-- If a closed condition holds for functions `f (c, z')` with `z'` arbitrarily near to `z`, it
holds for some `f (c, z)`. -/
private theorem exists_limit {C M : Type} [TopologicalSpace C] [TopologicalSpace M]
    [CompactSpace C] {F : Set (C × M)} (hF : IsClosed F) {f : F → CpSpace K} (hf : Continuous f)
    {P : Set (CpSpace K)} (hP : IsClosed P) {z : M}
    (h : ∀ N ∈ 𝓝 z, ∃ g ∈ part f N, g ∈ P) : ∃ g ∈ part f {z}, g ∈ P := by
  have h1 : IsClosed (Prod.snd '' (Subtype.val '' (f ⁻¹' P)) : Set M) :=
    isClosedMap_snd_of_compactSpace _ (hF.isClosedMap_subtypeVal _ (hP.preimage hf))
  have h2 : z ∈ closure (Prod.snd '' (Subtype.val '' (f ⁻¹' P)) : Set M) := by
    rw [mem_closure_iff_nhds]
    intro N hN
    obtain ⟨_, ⟨q, hq, rfl⟩, hg⟩ := h N hN
    exact ⟨q.val.2, hq, q.val, ⟨q, hg, rfl⟩, rfl⟩
  rw [h1.closure_eq] at h2
  obtain ⟨_, ⟨q, hq, rfl⟩, h3⟩ := h2
  exact ⟨f q, ⟨q, h3, rfl⟩, hq⟩

private theorem isCompact_part {C M : Type} [TopologicalSpace C] [TopologicalSpace M]
    [CompactSpace C] {F : Set (C × M)} (hF : IsClosed F) {f : F → CpSpace K}
    (hf : Continuous f) (z : M) : IsCompact (part f {z}) := by
  refine IsCompact.image ?_ hf
  have h : IsCompact ((univ : Set C) ×ˢ ({z} : Set M)) := isCompact_univ.prod isCompact_singleton
  have h1 := hF.isClosedEmbedding_subtypeVal.isCompact_preimage h
  convert h1 using 1
  ext q
  simp

/-- The points of an infinite run are `Gδ`-points. -/
private theorem isGδ_singleton [CompactSpace K] [T2Space K] {C M : Type} [TopologicalSpace C]
    [TopologicalSpace M] [CompactSpace C] [SecondCountableTopology M]
    {F : Set (C × M)} (hF : IsClosed F) {f : F → CpSpace K} (hf : Continuous f)
    (hsurj : Function.Surjective f)
    {e : ℕ → countableBasis M × ℕ × MvPolynomial ℕ ℚ} (he : ∀ t N, ∃ n ≥ N, e n = t)
    {s : ℕ → State K}
    (hs : ∀ n, Step (part f (e n).1.val) (1 / ((e n).2.1 + 1)) (e n).2.2 n (s n) (s (n + 1)))
    {x : K} (hx : ∀ n, x ∈ (s n).1.val) : IsGδ {x} := by
  have hanti : Antitone fun n ↦ (s n).1.val :=
    antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hs n).1
  suffices h : {x} = ⋂ n, (s n).1.val by
    rw [h]
    exact IsGδ.iInter_of_isOpen fun n ↦ (s n).1.property
  refine Subset.antisymm (singleton_subset_iff.2 (mem_iInter.2 hx)) fun x' hx' ↦ ?_
  rw [mem_iInter] at hx'
  by_contra hne
  rw [mem_singleton_iff] at hne
  obtain ⟨g, hg0, hg1, -⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := x)) (isClosed_singleton (x := x'))
    (disjoint_singleton.2 fun h ↦ hne h.symm)
  have hg : |g x - g x'| = 1 := by
    rw [hg0 (mem_singleton x), hg1 (mem_singleton x')]
    simp
  obtain ⟨q, hq⟩ := hsurj ⟨g, g.continuous⟩
  -- the sequence of the chosen points and a limit of it
  let a (i : ℕ) : K := (s (i + 1)).2 i
  have ha (i n : ℕ) (hin : i < n) : (s n).2 i = a i := by
    induction n, hin using Nat.le_induction with
    | base => rfl
    | succ n hn ih =>
      obtain ⟨v, -, hv⟩ := (hs n).2.1
      rw [hv, Function.update_of_ne (Nat.ne_of_lt hn), ih]
  have haV (n : ℕ) : a n ∈ (s (n + 1)).1.val := by
    obtain ⟨v, hv, h⟩ := (hs n).2.1
    change (s (n + 1)).2 n ∈ _
    rw [h, Function.update_self]
    exact hv
  obtain ⟨y, -, hy⟩ := isCompact_univ.ultrafilter_le_nhds' ((hyperfilter ℕ).map a) univ_mem
  have hy' : Tendsto a (hyperfilter ℕ) (𝓝 y) := hy
  have hyV (n : ℕ) : y ∈ (s n).1.val := by
    refine (hs n).1 (mem_closure_of_tendsto hy' ?_)
    refine Nat.hyperfilter_le_atTop ?_
    filter_upwards [eventually_ge_atTop n] with k hk
    exact hanti (Nat.succ_le_succ hk) (haV k)
  have hycl : y ∈ closure (range a) :=
    mem_closure_of_tendsto hy' (Eventually.of_forall fun n ↦ mem_range_self n)
  have hδ : (0 : ℝ) < 1 / ((1 : ℕ) + 1) / 2 := by positivity
  obtain ⟨p, hp⟩ := exists_polynomial (isCompact_part hF hf q.val.2) a hycl hδ
  let P : Set (CpSpace K) := {g | (1 : ℝ) / ((1 : ℕ) + 1) / 2 ≤
    |g.val y - MvPolynomial.aeval (fun i ↦ g.val (a i)) p|}
  have hP : IsClosed P := by
    refine isClosed_le continuous_const ((continuous_eval y).sub ?_).abs
    exact (continuous_aeval p).comp (continuous_pi fun i ↦ continuous_eval (a i))
  obtain ⟨g', hg', h1⟩ := exists_limit hF hf hP (z := q.val.2) (by
    intro N hN
    obtain ⟨U, hU, hzU, hUN⟩ := (isBasis_countableBasis M).mem_nhds_iff.1 hN
    obtain ⟨n, hn, hen⟩ := he (⟨U, hU⟩, 1, p) (p.vars.sup id + 1)
    have h1 := (hs n).2.2
    rw [hen] at h1
    rcases h1 with h1 | ⟨g', hg', h1⟩
    · have h2 := h1 (f q) ⟨q, hzU, rfl⟩ x (hx _) x' (hx' _)
      rw [hq] at h2
      change |g x - g x'| ≤ _ at h2
      rw [hg] at h2
      norm_num at h2
    · refine ⟨g', image_mono (f := f) (fun r hr ↦ hUN hr) hg', ?_⟩
      have h2 := h1 y (hyV _)
      have h3 : MvPolynomial.aeval (fun i ↦ g'.val ((s n).2 i)) p =
          MvPolynomial.aeval (fun i ↦ g'.val (a i)) p := aeval_congr fun i hi ↦ by
        rw [ha i n (lt_of_lt_of_le (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)) hn)]
      rw [h3] at h2
      exact h2)
  exact (hp g' hg').not_ge h1

/-- A Gul'ko compact space has a dense `Gδ`-set consisting of `Gδ`-points. -/
private theorem exists_dense (hK : IsGulkoCompact K) :
    ∃ D : Set K, Dense D ∧ IsGδ D ∧ ∀ x ∈ D, IsGδ ({x} : Set K) := by
  obtain ⟨_, _, -, C, M, _, _, F, f, _, _, _, _, hF, hf, hsurj⟩ := hK
  rcases isEmpty_or_nonempty K with hem | ⟨⟨x₀⟩⟩
  · exact ⟨univ, dense_univ, IsGδ.univ, fun x ↦ (hem.false x).elim⟩
  let := metrizableSpaceMetric M
  have : SecondCountableTopology M := UniformSpace.secondCountable_of_separable M
  have := countable_mvPolynomial
  have : Countable (countableBasis M) := (countable_countableBasis M).to_subtype
  have hne : Nonempty (countableBasis M) := by
    obtain ⟨q, -⟩ := hsurj ⟨fun _ ↦ 0, continuous_const⟩
    obtain ⟨U, hU, -⟩ := (isBasis_countableBasis M).exists_subset_of_mem_open (mem_univ q.val.2)
      isOpen_univ
    exact ⟨⟨U, hU⟩⟩
  obtain ⟨e', he'⟩ :=
    exists_surjective_nat ((countableBasis M × ℕ × MvPolynomial ℕ ℚ) × ℕ)
  have he (t N) : ∃ n ≥ N, (e' n).1 = t := by
    choose u hu using fun k ↦ he' (t, k)
    have hinj : Function.Injective u := fun k l h ↦ by
      have := (hu k).symm.trans ((congrArg e' h).trans (hu l))
      exact congrArg Prod.snd this
    obtain ⟨_, ⟨k, rfl⟩, hk⟩ := (infinite_range_of_injective hinj).exists_gt N
    exact ⟨u k, hk.le, by rw [hu]⟩
  obtain ⟨D, hD, hD', h⟩ := exists_generic (X := K) (S := State K) (fun s ↦ s.1.val)
    (fun n ↦ Step (part f (e' n).1.1.val) (1 / ((e' n).1.2.1 + 1)) (e' n).1.2.2 n)
    (fun s ↦ s.1.property) (⟨univ, isOpen_univ⟩, fun _ ↦ x₀) rfl
    (fun n s W hW hW' hne ↦ exists_step _ _ _ n s hW hW' hne)
    fun n s t hst ↦ subset_closure.trans hst.1
  refine ⟨D, hD, hD', fun x hx ↦ ?_⟩
  obtain ⟨s, hs⟩ := h x hx
  exact isGδ_singleton hF hf hsurj he (fun n ↦ (hs n).2) fun n ↦ (hs n).1

/-- The set of all `Gδ`-points of a Gul'ko compact space contains a dense Čech-complete subspace.
The question of V. V. Tkachuk has a positive answer. -/
public theorem op2201 : QagtPartQ2.TkachukGulkoCompactFcDenseCechComplete := by
  intro K _ hK
  obtain ⟨D, hD, hD', h⟩ := exists_dense hK
  obtain ⟨_, _, -⟩ := hK
  let D' : Set (QagtPartQ2.gDeltaPoints K) := Subtype.val ⁻¹' D
  have himg : (Subtype.val '' D' : Set K) = D := by
    rw [Subtype.image_preimage_coe]
    exact inter_eq_right.2 fun x hx ↦ h x hx
  refine ⟨D', ?_, ?_⟩
  · rw [Subtype.dense_iff]
    intro x _
    rw [himg]
    exact hD x
  · have he : IsEmbedding fun x : D' ↦ x.val.val := IsEmbedding.subtypeVal.comp .subtypeVal
    have hr : range (fun x : D' ↦ x.val.val) = D := by
      rw [← himg]
      ext y
      simp
    have hc : CechCompleteSpace D' := CechCompleteSpace.of_isGδ_range he (hr ▸ hD')
    have := hc.t35
    exact ⟨inferInstance, CechCompleteSpace.isGδ_range isDenseEmbedding_stoneCechUnit⟩

end TopologyByExample.OpenProblems.Resolved.GulkoPoints
