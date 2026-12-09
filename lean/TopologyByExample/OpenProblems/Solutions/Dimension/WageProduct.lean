/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Dimension.WageSpace
public import TopologyByExample.OpenProblems.Solutions.Dimension.WageCore
public import TopologyByExample.OpenProblems.Definitions

/-!
# Wage's product of a Lindelöf zero-dimensional space and a separable metrizable one

For data `d : WageData`, the product `Refined d × d.A` of the refined Cantor space and the
subspace `d.A` of the Cantor space carries the continuous function `wageFun`: on the diagonal it
is the supremum function `sup01`, off the diagonal an inf-convolution of `sup01` at the scale of
the distance of the two coordinates. Its level sets at `1/3` and `2/3` cannot be separated by a
clopen set (`not_exists_isClopen_separating`), so the product is not strongly zero-dimensional
(`not_stronglyZeroDimensional_prod`).

The argument: a clopen separator restricted to the diagonal over `A` splits `A` into two parts
whose `rho`-closures meet in a countable set (the convergent sequences attached to points of `A`
realise every splitting of `D` with uncountable common closure, and a clopen set cannot contain a
point and miss infinitely many terms of its sequence). The complement of the closure of the part
containing the level `2/3` is then a `rho`-open set containing points of height `1/3` and none of
height `2/3`, whose frontier lies in that countable set, contradicting
`not_countable_closure_diff`.

The spaces are those of M. Wage's Example 1 (Proc. Natl. Acad. Sci. USA 75 (1978)). Wage does
not give the proof of this lower bound; the function `wageFun` and the argument above follow a
reconstruction produced by an OpenAI Codex literature run, checked by hand and formalized here,
not a published proof (see `WageExample`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Dimension.Wage

variable (d : WageData)

/-- **Wage's function** on the product of the refined space and the metrizable factor. -/
def wageFun (p : Refined d × d.A) : ℝ := hfun ((toRefined d).symm p.1) p.2.val

theorem continuous_pair : Continuous fun p : Refined d × d.A =>
    ((toRefined d).symm p.1, p.2.val) :=
  ((continuous_toRefined_symm d).comp continuous_fst).prodMk
    (continuous_subtypeVal.comp continuous_snd)

theorem tendsto_sup01_refined {x : ℕ → Bool} (hx : x ∈ d.A) :
    Tendsto (fun y : Refined d => sup01 ((toRefined d).symm y)) (𝓝 (toRefined d x))
      (𝓝 (sup01 x)) := by
  rw [nhds_toRefined_of_mem hx, tendsto_map'_iff]
  refine tendsto_sup.mpr ⟨?_, ?_⟩
  · simp only [Function.comp_def, Equiv.symm_apply_apply, tendsto_pure_left]
    exact fun _ h => mem_of_mem_nhds h
  · rw [tendsto_map'_iff]
    simp only [Function.comp_def, Equiv.symm_apply_apply]
    exact ((@Continuous.tendsto _ _ rho _ _ continuous_sup01_rho x).comp
      (d.seq_tendsto x hx))

theorem continuous_wageFun : Continuous (wageFun d) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨y', x'⟩
  set y := (toRefined d).symm y' with hy
  set x := x'.val with hx
  have hpair : Tendsto (fun p : Refined d × d.A => ((toRefined d).symm p.1, p.2.val))
      (𝓝 (y', x')) (𝓝 (y, x)) := (continuous_pair d).tendsto _
  have hfst : Tendsto (fun p : Refined d × d.A => (toRefined d).symm p.1) (𝓝 (y', x')) (𝓝 y) :=
    (continuous_fst.tendsto _).comp hpair
  have hsnd : Tendsto (fun p : Refined d × d.A => p.2.val) (𝓝 (y', x')) (𝓝 x) :=
    (continuous_snd.tendsto _).comp hpair
  by_cases hxy : x = y
  · -- the diagonal
    have hxA : x ∈ d.A := x'.property
    have hy'eq : y' = toRefined d x := by rw [hxy, hy, Equiv.apply_symm_apply]
    have hval : wageFun d (y', x') = sup01 x := by
      simp only [wageFun, ← hy, ← hx, hxy, hfun_self]
    rw [ContinuousAt, hval, Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨δ, hδ, hlow⟩ := exists_lt_convS x hε
    have hs : ∀ᶠ p : Refined d × d.A in 𝓝 (y', x'),
        |sup01 ((toRefined d).symm p.1) - sup01 x| < ε := by
      have hft : Tendsto (fun p : Refined d × d.A => p.1) (𝓝 (y', x')) (𝓝 (toRefined d x)) := by
        rw [← hy'eq]; exact continuous_fst.tendsto _
      have := ((tendsto_sup01_refined d hxA).comp hft).eventually
        (Metric.ball_mem_nhds _ hε)
      filter_upwards [this] with p hp
      rwa [Function.comp_apply, Real.dist_eq] at hp
    have hd1 : ∀ᶠ p : Refined d × d.A in 𝓝 (y', x'),
        cdist ((toRefined d).symm p.1) x < δ / 2 := by
      have h := hfst.eventually (eventually_cdist_lt y (half_pos hδ))
      simpa [← hxy] using h
    have hd2 : ∀ᶠ p : Refined d × d.A in 𝓝 (y', x'), cdist p.2.val x < δ / 2 :=
      hsnd.eventually (eventually_cdist_lt x (half_pos hδ))
    filter_upwards [hs, hd1, hd2] with p hps hp1 hp2
    rw [Real.dist_eq, abs_lt]
    have hup := hfun_le ((toRefined d).symm p.1) p.2.val
    rw [abs_lt] at hps
    refine ⟨?_, by simp only [wageFun]; linarith⟩
    simp only [wageFun, hfun]
    split_ifs with he
    · rw [he]; linarith
    · have ht := cdist_pos he
      have htri := cdist_triangle p.2.val x ((toRefined d).symm p.1)
      rw [cdist_comm x] at htri
      have := hlow ((toRefined d).symm p.1) _ (by linarith) ht (by linarith)
      linarith
  · -- off the diagonal
    have hev : ∀ᶠ p : Refined d × d.A in 𝓝 (y', x'),
        wageFun d p = convS (cdist p.2.val ((toRefined d).symm p.1)) ((toRefined d).symm p.1) := by
      have hne : ∀ᶠ p : Refined d × d.A in 𝓝 (y', x'), p.2.val ≠ (toRefined d).symm p.1 :=
        hpair.eventually (isOpen_ne_fun continuous_snd continuous_fst |>.mem_nhds
          (show (y, x).2 ≠ (y, x).1 from hxy))
      filter_upwards [hne] with p hp
      simp only [wageFun, hfun, hp, ↓reduceIte]
    have hval : wageFun d (y', x') = convS (cdist x y) y := by
      simp only [wageFun, ← hy, ← hx, hfun, hxy, ↓reduceIte]
    rw [ContinuousAt, hval]
    refine Tendsto.congr' (EventuallyEq.symm hev) ?_
    refine tendsto_convS (cdist_pos hxy) ?_ hfst
    exact (continuous_cdist.tendsto (x, y)).comp (hsnd.prodMk_nhds hfst)

/-! ### No clopen separation -/

theorem tendsto_diag_seq {x : ℕ → Bool} (hx : x ∈ d.A) :
    Tendsto (fun m => (toRefined d (d.seq x m),
      (⟨d.seq x m, d.D_subset (d.seq_mem x hx m)⟩ : d.A))) atTop
      (𝓝 (toRefined d x, (⟨x, hx⟩ : d.A))) := by
  refine (tendsto_toRefined_seq hx).prodMk_nhds ?_
  rw [tendsto_subtype_rng]
  exact (@Continuous.tendsto _ _ rho _ id continuous_id_rho x).comp (d.seq_tendsto x hx)

/-- **Wage's theorem.** The level sets of `wageFun` at `1/3` and `2/3` cannot be separated by a
clopen subset of `Refined d × d.A`. -/
theorem not_exists_isClopen_separating :
    ¬ ∃ V : Set (Refined d × d.A), IsClopen V ∧ wageFun d ⁻¹' {1 / 3} ⊆ V ∧
      Disjoint V (wageFun d ⁻¹' {2 / 3}) := by
  rintro ⟨V, hV, h13, h23⟩
  classical
  let diag : ∀ x, x ∈ d.A → Refined d × d.A := fun x hx => (toRefined d x, ⟨x, hx⟩)
  have hdiag : ∀ x (hx : x ∈ d.A), wageFun d (diag x hx) = sup01 x := by
    intro x hx; simp [diag, wageFun, hfun_self]
  set U := {x | ∃ hx : x ∈ d.A, diag x hx ∈ V} with hUdef
  set U' := {x | ∃ hx : x ∈ d.A, diag x hx ∉ V} with hU'def
  have hev : ∀ x (hx : x ∈ d.A) (O : Set (Refined d × d.A)), IsOpen O → diag x hx ∈ O →
      ∀ᶠ m in atTop, diag (d.seq x m) (d.D_subset (d.seq_mem x hx m)) ∈ O :=
    fun x hx O hO hxO => (tendsto_diag_seq d hx).eventually (hO.mem_nhds hxO)
  have hcl : ∀ x (hx : x ∈ d.A) (S : Set (ℕ → Bool)),
      (∀ᶠ m in atTop, d.seq x m ∈ S) → x ∈ closure[rho] S := fun x hx S hS =>
    @mem_closure_of_tendsto _ rho _ _ _ _ _ _ (d.seq_tendsto x hx) hS
  have hU : U ⊆ closure[rho] (U ∩ d.D) := by
    rintro x ⟨hx, hxV⟩
    refine hcl x hx _ ?_
    filter_upwards [hev x hx V hV.isOpen hxV] with m hm
    exact ⟨⟨_, hm⟩, d.seq_mem x hx m⟩
  have hU' : U' ⊆ closure[rho] (U' ∩ d.D) := by
    rintro x ⟨hx, hxV⟩
    refine hcl x hx _ ?_
    filter_upwards [hev x hx Vᶜ hV.isClosed.isOpen_compl hxV] with m hm
    exact ⟨⟨_, hm⟩, d.seq_mem x hx m⟩
  have hcover : d.A ⊆ U ∪ U' := fun x hx => by
    by_cases h : diag x hx ∈ V
    · exact Or.inl ⟨hx, h⟩
    · exact Or.inr ⟨hx, h⟩
  have hdisj : Disjoint U U' := by
    rw [Set.disjoint_left]
    rintro x ⟨hx, h⟩ ⟨hx', h'⟩
    exact h' h
  have h13' : ∀ x ∈ d.A, sup01 x = 1 / 3 → x ∈ U := fun x hx h =>
    ⟨hx, h13 (by rw [mem_preimage, hdiag, h]; rfl)⟩
  have h23' : ∀ x ∈ d.A, sup01 x = 2 / 3 → x ∈ U' := fun x hx h =>
    ⟨hx, fun hV' => Set.disjoint_left.mp h23 hV' (by rw [mem_preimage, hdiag, h]; rfl)⟩
  apply core d hcover hU hU' h13' h23'
  -- countability of the common closure, through the splittings realised by sequences
  by_contra hunc
  have hsplit : d.D \ (U ∩ d.D) = U' ∩ d.D := by
    ext y
    constructor
    · rintro ⟨hyD, hyU⟩
      rcases hcover (d.D_subset hyD) with h | h
      · exact absurd ⟨h, hyD⟩ hyU
      · exact ⟨h, hyD⟩
    · rintro ⟨hyU', hyD⟩
      exact ⟨hyD, fun h => Set.disjoint_left.mp hdisj h.1 hyU'⟩
  obtain ⟨x, ⟨hxA, -⟩, hfreq⟩ := d.split (U ∩ d.D) inter_subset_right (by rwa [hsplit])
  by_cases hxV : diag x hxA ∈ V
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (hev x hxA V hV.isOpen hxV)
    obtain ⟨m, hm, hmU⟩ := (hfreq N).2
    exact hmU ⟨⟨_, hN m hm⟩, d.seq_mem x hxA m⟩
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (hev x hxA Vᶜ hV.isClosed.isOpen_compl hxV)
    obtain ⟨m, hm, ⟨⟨_, hmV⟩, -⟩⟩ := (hfreq N).1
    exact hN m hm hmV

/-- **The product `Refined d × d.A` is not strongly zero-dimensional.** -/
theorem not_stronglyZeroDimensional_prod :
    ¬ TopologyByExample.OpenProblems.StronglyZeroDimensional (Refined d × d.A) := by
  intro hSZD
  let f : Fin 2 → C(Refined d × d.A, ℝ) := ![⟨fun p => wageFun d p - 1 / 3,
    (continuous_wageFun d).sub continuous_const⟩, ⟨fun p => wageFun d p - 2 / 3,
    (continuous_wageFun d).sub continuous_const⟩]
  have hcov : (⋃ i, {p | f i p ≠ 0}) = univ := by
    refine eq_univ_of_forall fun p => ?_
    simp only [mem_iUnion, mem_ofPred_eq]
    by_cases h : wageFun d p = 1 / 3
    · exact ⟨1, by simp [f, h]; norm_num⟩
    · exact ⟨0, by simpa [f, sub_eq_zero] using h⟩
  obtain ⟨m, W, hW, hWcov⟩ := hSZD 2 f hcov
  classical
  let V := ⋃ j ∈ {j : Fin m | W j ⊆ {p | f 1 p ≠ 0}}, W j
  apply not_exists_isClopen_separating d
  refine ⟨V, ?_, ?_, ?_⟩
  · have := isClopen_biUnion_finset (s := Finset.univ.filter fun j => W j ⊆ {p | f 1 p ≠ 0})
      (fun j _ => (hW j).1)
    simpa [V] using this
  · intro p hp
    rw [mem_preimage, mem_singleton_iff] at hp
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hWcov ▸ mem_univ p)
    refine mem_biUnion (x := j) ?_ hj
    obtain ⟨i, hi⟩ := (hW j).2
    fin_cases i
    · exact absurd (hi hj) (by simp [f, hp])
    · exact hi
  · rw [Set.disjoint_left]
    intro p hp hp'
    rw [mem_preimage, mem_singleton_iff] at hp'
    obtain ⟨j, hj, hpj⟩ := mem_iUnion₂.mp hp
    exact absurd (hj hpj) (by simp [f, hp'])

end TopologyByExample.Dimension.Wage
