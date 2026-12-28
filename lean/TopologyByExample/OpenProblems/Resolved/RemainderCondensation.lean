/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Theorems.AlmostDisjointnessPrinciples
import TopologyByExample.Theorems.DenseProduct
import TopologyByExample.OpenProblems.Resolved.AlmostExtensions
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.TietzeExtension

/-!
# Condensations of `C_p(ℕ*)` onto `σ`-compact spaces

Let `ℕ*` be the remainder of the Stone–Čech compactification of the natural numbers and assume the
continuum hypothesis. Then there is no continuous bijection of `C_p(ℕ*)` onto a `σ`-compact
Hausdorff space `Y`.

By the Baire category theorem for the sup norm, a compact subset `K` of `Y` contains the image of a
ball, and hence the images `g A` of the functions `h + ε χ_A` for a fixed function `h`, a number
`ε > 0` and all sets `A` of natural numbers, where `χ_A` is the characteristic function of the set
of all free ultrafilters which contain `A`. Consider pairs of a set `W` with infinite complement and
a set `p` contained in it, up to finite sets. The closure of an open set of a dense subspace of a
power of `{0, 1}` depends on countably many coordinates. Therefore each point of `Y` can be
excluded from the closure of the set of all `g A` with `A ∩ W` equal to `p` up to a finite set, by
enlarging a given pair. The space `Y` has the cardinality `ℵ₁` of the continuum, and increasing
sequences of pairs are bounded. So there are `ω₁` pairs which exclude all points of `Y`,
contrary to the compactness of `K`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Function

public section

namespace TopologyByExample.OpenProblems.Resolved.RemainderCondensation

open AlmostExtensions

/-! ### Traces of sets of natural numbers on the remainder -/

open Classical in
/-- The characteristic function of the set of all free ultrafilters which contain `A`. -/
noncomputable def trace (A : Set ℕ) (u : BetaNatRemainder) : Bool := decide (A ∈ u.val)

private theorem trace_eq_iff {A B : Set ℕ} {u : BetaNatRemainder} :
    trace A u = trace B u ↔ (A ∈ u.val ↔ B ∈ u.val) := by simp [trace]

private theorem continuous_trace (A : Set ℕ) : Continuous (trace A) := by
  classical
  refine (IsLocallyConstant.iff_exists_open _).mpr (fun u ↦ ?_) |>.continuous
  by_cases h : A ∈ u.val
  · refine ⟨{v | A ∈ v.val}, (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal, h, ?_⟩
    exact fun v hv ↦ decide_eq_decide.mpr (iff_of_true hv h)
  · refine ⟨{v | Aᶜ ∈ v.val}, (ultrafilter_isOpen_basic Aᶜ).preimage continuous_subtypeVal,
      Ultrafilter.compl_mem_iff_notMem.mpr h, ?_⟩
    exact fun v hv ↦ decide_eq_decide.mpr
      (iff_of_false (Ultrafilter.compl_mem_iff_notMem.mp hv) h)

private theorem finite_notMem {u : BetaNatRemainder} {A : Set ℕ} (hA : A.Finite) : A ∉ u.val :=
  Ultrafilter.compl_mem_iff_notMem.mp (u.property (by simpa using hA))

private theorem exists_mem_of_infinite {A : Set ℕ} (hA : A.Infinite) :
    ∃ u : BetaNatRemainder, A ∈ u.val := by
  have hne : (cofinite ⊓ 𝓟 A).NeBot := by
    refine inf_principal_neBot_iff.mpr fun S hS ↦ ?_
    obtain ⟨x, hxA, hxS⟩ := (hA.sdiff hS).nonempty
    exact ⟨x, not_not.mp hxS, hxA⟩
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le (cofinite ⊓ 𝓟 A)
  exact ⟨⟨u, hu.trans inf_le_left⟩, le_principal_iff.mp (hu.trans inf_le_right)⟩

/-- The traces are dense in the power of `{0, 1}`. -/
private theorem denseRange_trace : DenseRange trace := by
  classical
  have hsep (u v : BetaNatRemainder) (h : u ≠ v) : ∃ A, A ∈ u.val ∧ A ∉ v.val := by
    by_contra! hcon
    have hle : (v.val : Filter ℕ) ≤ u.val := hcon
    exact h (Subtype.ext (Ultrafilter.coe_le_coe.mp hle).symm)
  choose! A hAu hAv using hsep
  refine dense_iff_inter_open.mpr fun O hO ⟨a, ha⟩ ↦ ?_
  obtain ⟨I, U, hU, hIU⟩ := isOpen_pi_iff.mp hO a ha
  let B (u : BetaNatRemainder) : Set ℕ := ⋂ v ∈ I.erase u, A u v
  have hBu (u : BetaNatRemainder) : B u ∈ u.val :=
    (biInter_finset_mem _).mpr fun v hv ↦ hAu u v (Finset.ne_of_mem_erase hv).symm
  have hBv {u v : BetaNatRemainder} (hv : v ∈ I) (h : u ≠ v) : B u ∉ v.val := fun h' ↦
    hAv u v h (mem_of_superset h' (biInter_subset_of_mem (Finset.mem_erase.mpr ⟨h.symm, hv⟩)))
  let C : Set ℕ := ⋃ u ∈ I.filter fun u ↦ a u = true, B u
  have hC (u : BetaNatRemainder) (hu : u ∈ I) : trace C u = a u := by
    cases hau : a u with
    | true =>
      exact decide_eq_true (mem_of_superset (hBu u)
        (subset_biUnion_of_mem (u := B) (Finset.mem_filter.mpr ⟨hu, hau⟩)))
    | false =>
      refine decide_eq_false fun h ↦ ?_
      obtain ⟨v, hv, h⟩ := (Ultrafilter.finite_biUnion_mem_iff (Finset.finite_toSet _)).mp h
      obtain ⟨-, hav⟩ := Finset.mem_filter.mp hv
      refine hBv hu ?_ h
      rintro rfl
      exact Bool.false_ne_true (hau.symm.trans hav)
  exact ⟨_, hIU fun u hu ↦ hC u hu ▸ (hU u hu).2, mem_range_self C⟩

/-- Almost equal sets on a set in the ultrafilter have the same trace. -/
private theorem trace_eq {q : Partial} {A : Set ℕ} (hA : q.Extends A) {u : BetaNatRemainder}
    (hu : q.dom ∈ u.val) : trace A u = trace q.val u := by
  have h1 : {n | n ∈ q.dom ∧ (n ∈ A ↔ n ∈ q.val)} ∈ u.val := by
    filter_upwards [hu, Ultrafilter.compl_mem_iff_notMem.mpr (finite_notMem (u := u) hA)]
      with n hn hn'
    exact ⟨hn, by_contra fun h ↦ hn' ⟨hn, h⟩⟩
  refine trace_eq_iff.mpr ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · filter_upwards [h1, h] with n hn hn' using hn.2.mp hn'
  · filter_upwards [h1, h] with n hn hn' using hn.2.mpr hn'

/-- An infinite set has an infinite subset which belongs to none of countably many given free
ultrafilters. -/
private theorem exists_avoiding {Z : Set ℕ} (hZ : Z.Infinite) {J : Set BetaNatRemainder}
    (hJ : J.Countable) : ∃ X ⊆ Z, X.Infinite ∧ ∀ u ∈ J, X ∉ u.val := by
  let e : List Bool → ℕ := fun l ↦ hZ.natEmbedding Z (Encodable.encode l)
  have he : Function.Injective e := Subtype.val_injective.comp
    ((hZ.natEmbedding Z).injective.comp Encodable.encode_injective)
  let X (x : ℕ → Bool) : Set ℕ := e '' AlmostDisjointnessPrinciples.branchSet x
  have hsub (u : BetaNatRemainder) : {x | X x ∈ u.val}.Subsingleton := by
    intro x hx y hy
    by_contra hxy
    refine finite_notMem (u := u) ?_ (inter_mem hx hy)
    rw [← image_inter he]
    exact (AlmostDisjointnessPrinciples.branchSet_almostDisjoint hxy).image e
  have hunc : Uncountable (ℕ → Bool) := Cardinal.aleph0_lt_mk_iff.mp (by
    rw [← Cardinal.power_def, Cardinal.mk_bool, Cardinal.mk_nat]
    exact Cardinal.cantor _)
  obtain ⟨x, hx⟩ : ∃ x, x ∉ ⋃ u ∈ J, {x | X x ∈ u.val} := by
    by_contra! h
    exact not_countable_univ
      ((hJ.biUnion fun u _ ↦ (hsub u).countable).mono fun x _ ↦ h x)
  refine ⟨X x, ?_, (AlmostDisjointnessPrinciples.branchSet_infinite x).image he.injOn,
    fun u hu h ↦ hx (mem_biUnion hu h)⟩
  rintro _ ⟨l, -, rfl⟩
  exact (hZ.natEmbedding Z _).property

/-- A map which is continuous for the topology of traces sends sets with the same traces at
countably many points into the closure of an open set. -/
private theorem exists_control {Y : Type*} [TopologicalSpace Y] {g : Set ℕ → Y}
    (hg : @Continuous _ _ (.induced trace inferInstance) _ g) {O : Set Y} (hO : IsOpen O) :
    ∃ J : Set BetaNatRemainder, J.Countable ∧
      ∀ A B, (∀ u ∈ J, trace B u = trace A u) → g A ∈ O → g B ∈ closure O := by
  let _ : TopologicalSpace (Set ℕ) := .induced trace inferInstance
  have hF : IsInducing trace := ⟨rfl⟩
  obtain ⟨W, hW, hWO⟩ := hF.isOpen_iff.mp (hO.preimage hg)
  obtain ⟨J, hJ, h⟩ := DenseProduct.exists_countable_control hW
  refine ⟨J, hJ, fun A B hAB hA ↦ ?_⟩
  have hA' : A ∈ trace ⁻¹' W := hWO.symm ▸ hA
  have hB : B ∈ trace ⁻¹' closure W := h _ _ (fun u hu ↦ (hAB u hu).symm) (subset_closure hA')
  rw [← DenseProduct.closure_preimage hF denseRange_trace hW, hWO] at hB
  exact closure_mono (image_preimage_subset g O)
    (image_closure_subset_closure_image hg ⟨B, hB, rfl⟩)

/-- Every point can be excluded from the closure of the image of all extensions, by enlarging a
partial set. -/
private theorem exists_excluding {Y : Type*} [TopologicalSpace Y] [T3Space Y] {g : Set ℕ → Y}
    (hg : @Continuous _ _ (.induced trace inferInstance) _ g)
    (hinj : ∀ A B, g A = g B → trace A = trace B) (k : Y) (p : Partial) :
    ∃ q, k ∉ closure (g '' {A | q.Extends A}) ∧ p ≤ q := by
  let A₀ : Set ℕ := p.val ∩ p.dom
  let A₁ : Set ℕ := A₀ ∪ p.domᶜ
  obtain ⟨u, hu⟩ := exists_mem_of_infinite p.infinite_compl
  have hne : g A₀ ≠ g A₁ := fun h ↦ by
    have h1 : A₀ ∈ u.val := (trace_eq_iff.mp (congrFun (hinj _ _ h) u)).mpr
      (mem_of_superset hu subset_union_right)
    exact Ultrafilter.compl_mem_iff_notMem.mp hu (mem_of_superset h1 inter_subset_right)
  obtain ⟨O₀, h0, hO₀, O₁, h1, hO₁, hdisj⟩ := exists_open_nhds_disjoint_closure hne
  obtain ⟨A, O, hA, hAO, hO, hk⟩ : ∃ A O, (∀ n ∈ p.dom, n ∈ A ↔ n ∈ p.val) ∧ g A ∈ O ∧
      IsOpen O ∧ k ∉ closure O := by
    by_cases hk : k ∈ closure O₀
    · refine ⟨A₁, O₁, fun n hn ↦ ?_, h1, hO₁, disjoint_left.mp hdisj hk⟩
      simp [A₁, A₀, hn]
    · refine ⟨A₀, O₀, fun n hn ↦ ?_, h0, hO₀, hk⟩
      simp [A₀, hn]
  obtain ⟨J, hJ, h⟩ := exists_control hg hO
  obtain ⟨X, hX, hXinf, hXJ⟩ := exists_avoiding p.infinite_compl hJ
  let q : Partial := ⟨Xᶜ, A, by rwa [compl_compl]⟩
  refine ⟨q, fun hk' ↦ hk (closure_minimal ?_ isClosed_closure hk'), ?_, ?_⟩
  · rintro _ ⟨B, hB, rfl⟩
    exact h A B (fun u hu ↦ trace_eq (q := q) hB
      (Ultrafilter.compl_mem_iff_notMem.mpr (hXJ u hu))) hAO
  · convert finite_empty (α := ℕ)
    exact sdiff_eq_empty.mpr fun n hn hnX ↦ hX hnX hn
  · refine (finite_empty (α := ℕ)).subset ?_
    rintro n ⟨hn, hne⟩
    exact hne (hA n hn)

/-- Under the continuum hypothesis, no compact set contains the injective image of all traces. -/
private theorem not_subset_isCompact {Y : Type*} [TopologicalSpace Y] [T3Space Y] {g : Set ℕ → Y}
    (hg : @Continuous _ _ (.induced trace inferInstance) _ g)
    (hinj : ∀ A B, g A = g B → trace A = trace B) {e : OmegaOne → Y} (he : Surjective e)
    {K : Set Y} (hK : IsCompact K) : ¬∀ A, g A ∈ K := by
  intro hgK
  obtain ⟨s, hs, hsD⟩ := exists_monotone
    (fun f hf ↦ Partial.exists_bound f hf)
    (fun ξ : OmegaOne ↦ {q : Partial | e ξ ∉ closure (g '' {A | q.Extends A})})
    fun ξ q ↦ exists_excluding hg hinj (e ξ) q
  let C (ξ : OmegaOne) : Set Y := closure (g '' {A | (s ξ).Extends A})
  have hCK (ξ : OmegaOne) : C ξ ⊆ K :=
    closure_minimal (by rintro _ ⟨A, -, rfl⟩; exact hgK A) hK.isClosed
  have hanti : Antitone C := fun ξ η h ↦
    closure_mono (image_mono fun A hA ↦ Partial.Extends.of_le (hs h) hA)
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed C
    (hanti.directed_ge)
    (fun ξ ↦ ⟨g (s ξ).val, subset_closure ⟨_, by simp [Partial.Extends], rfl⟩⟩)
    (fun ξ ↦ hK.of_isClosed_subset isClosed_closure (hCK ξ)) fun ξ ↦ isClosed_closure
  obtain ⟨ξ, rfl⟩ := he y
  exact hsD ξ (mem_iInter.mp hy ξ)

/-! ### The space of continuous functions -/

private theorem isClosed_free : IsClosed {u : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter u} := by
  have : {u : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter u} =
      ⋂ A ∈ (cofinite : Filter ℕ), {u | A ∈ u} := by
    ext u
    simp only [mem_iInter]
    exact Iff.rfl
  rw [this]
  exact isClosed_biInter fun A _ ↦ ultrafilter_isClosed_basic A

private theorem compactSpace_remainder : CompactSpace BetaNatRemainder :=
  isCompact_iff_compactSpace.mp isClosed_free.isCompact

open Cardinal in
/-- There are at most continuum many continuous functions on the remainder. -/
private theorem mk_cpSpace_le : #(CpSpace BetaNatRemainder) ≤ 𝔠 := by
  have hext (f : CpSpace BetaNatRemainder) :
      ∃ F : C(Ultrafilter ℕ, ℝ), ∀ u : BetaNatRemainder, F u.val = f.val u := by
    obtain ⟨F, hF⟩ := ContinuousMap.exists_restrict_eq isClosed_free
      (⟨f.val, f.property⟩ : C(BetaNatRemainder, ℝ))
    exact ⟨F, fun u ↦ DFunLike.congr_fun hF u⟩
  choose F hF using hext
  have hinj : Function.Injective fun f (n : ℕ) ↦ F f (pure n) := by
    intro f₁ f₂ h
    have h1 : ⇑(F f₁) = F f₂ :=
      denseRange_pure.equalizer (F f₁).continuous (F f₂).continuous h
    exact Subtype.ext (funext fun u ↦ by rw [← hF, ← hF, h1])
  refine (mk_le_of_injective hinj).trans ?_
  rw [← power_def, mk_real, mk_nat, continuum_power_aleph0]

/-- Under the continuum hypothesis there is no continuous bijection of `C_p(ℕ*)` onto a
`σ`-compact Tychonoff space. -/
theorem op1452 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ TkachukCpOpenProblems.CpBetaNatRemainderCondensesOntoSigmaCompact := by
  classical
  rintro ⟨Y, _, _, _, f, hf, hfb⟩
  have := compactSpace_remainder
  -- A surjection of `ω₁` onto the space.
  obtain ⟨e, he⟩ : ∃ e : OmegaOne → Y, Surjective e := by
    have hmk : Cardinal.mk OmegaOne = Cardinal.aleph 1 :=
      (Cardinal.mk_toType _).trans (Ordinal.card_omega 1)
    have hle : Cardinal.mk Y ≤ Cardinal.mk OmegaOne := by
      rw [hmk, ← hCH, ← Cardinal.mk_congr (Equiv.ofBijective f hfb)]
      exact mk_cpSpace_le
    obtain ⟨i⟩ := hle
    have : Nonempty Y := ⟨f ⟨fun _ ↦ 0, continuous_const⟩⟩
    exact ⟨Function.invFun i, Function.invFun_surjective i.injective⟩
  -- A ball which is mapped into a compact set.
  let Φ (φ : C(BetaNatRemainder, ℝ)) : Y := f ⟨φ, φ.continuous⟩
  have hΦ : Continuous Φ := hf.comp
    (Continuous.subtype_mk (continuous_pi fun u ↦ continuous_eval_const u) _)
  obtain ⟨n, h, hh⟩ := nonempty_interior_of_iUnion_of_closed
    (fun n ↦ (isCompact_compactCovering Y n).isClosed.preimage hΦ) (by
      rw [← preimage_iUnion, iUnion_compactCovering, preimage_univ])
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hh)
  -- The translates of the characteristic functions.
  let b (c : Bool) : ℝ := if c then δ / 2 else 0
  have hb : Function.Injective b := by
    have : δ / 2 ≠ 0 := by positivity
    intro c d
    cases c <;> cases d <;> simp [b, this, this.symm]
  have hbc : Continuous b := continuous_of_discreteTopology
  let φ (A : Set ℕ) : C(BetaNatRemainder, ℝ) :=
    ⟨fun u ↦ h u + b (trace A u), h.continuous.add (hbc.comp (continuous_trace A))⟩
  refine not_subset_isCompact (g := fun A ↦ Φ (φ A)) ?_ ?_ he
    (isCompact_compactCovering Y n) fun A ↦ ?_
  · let _ : TopologicalSpace (Set ℕ) := .induced trace inferInstance
    have hF : Continuous trace := continuous_induced_dom
    refine hf.comp (Continuous.subtype_mk (continuous_pi fun u ↦ ?_) _)
    exact continuous_const.add (hbc.comp ((continuous_apply u).comp hF))
  · intro A B hAB
    funext u
    have h1 := congrFun (Subtype.ext_iff.mp (hfb.injective hAB)) u
    exact hb (add_left_cancel h1)
  · refine hball (mem_ball_iff_norm.mpr (lt_of_le_of_lt ?_ (half_lt_self hδ)))
    refine (ContinuousMap.norm_le _ (by positivity)).mpr fun u ↦ ?_
    have h1 : (φ A - h) u = b (trace A u) := by simp [φ]
    rw [h1]
    have h2 : 0 ≤ δ / 2 := by positivity
    cases trace A u <;> simp [b, abs_of_pos, hδ, h2]

end TopologyByExample.OpenProblems.Resolved.RemainderCondensation
