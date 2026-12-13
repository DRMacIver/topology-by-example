/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.Solutions.FreeBoolean.Transfer
import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces

/-!
# An open subspace of a cube with a Cantor set as Stone–Čech remainder

Remove the copy of the Cantor set over the origin of the continuum cube. Given a real
continuous function on what remains, changing one suitable coordinate to true everywhere
extends it to the entire product. This yields the counterexamples to 0281 and 2601.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0281

private abbrev K := (ℝ → Bool) × (ℕ → Bool)

private def origin : ℝ → Bool := fun _ ↦ false

private def domain : Set K := {x | x.1 ≠ origin}

private abbrev X := ↥domain

private lemma open_domain : IsOpen domain :=
  isClosed_singleton.isOpen_compl.preimage continuous_fst

private instance : SeparableSpace X := by
  let : SeparableSpace (ℝ → Bool) := CantorCubeContinuum.separableSpace
  exact open_domain.isOpenEmbedding_subtypeVal.separableSpace

private def turn (i : ℝ) (x : K) : X :=
  ⟨(update x.1 i true, x.2), by
    intro h
    have : update x.1 i true i = false := congrFun h i
    simp at this⟩

private lemma continuous_turn (i : ℝ) : Continuous (turn i) := by
  exact (((continuous_update i).comp
    (continuous_fst.prodMk continuous_const)).prodMk continuous_snd).subtype_mk _

private lemma tends_turn (x : K) :
    Tendsto (fun i ↦ (turn i x).val) cofinite (𝓝 x) := by
  refine Tendsto.prodMk_nhds ?_ tendsto_const_nhds
  refine tendsto_pi_nhds.2 fun j ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_cofinite_ne j] with i hi
  exact (update_of_ne hi.symm _ _).symm

private lemma dense_domain : Dense domain :=
  fun x ↦ mem_closure_of_tendsto (tends_turn x) (.of_forall fun i ↦ (turn i x).property)

private lemma noncompact : ¬ CompactSpace X := by
  intro h
  have hclosed : IsClosed domain := (isCompact_iff_compactSpace.mpr h).isClosed
  have hx : (origin, fun _ ↦ false) ∈ domain :=
    hclosed.closure_eq ▸ dense_domain (origin, fun _ ↦ false)
  exact hx rfl

private lemma real_extension (f : X → ℝ) (hf : Continuous f) :
    ∃ g : K → ℝ, Continuous g ∧ g ∘ Subtype.val = f := by
  obtain ⟨D, hD, hd⟩ := exists_countable_dense X
  let bad (x : X) := {i : ℝ | f (turn i x.val) ≠ f x}
  have hc (x : X) : (bad x).Countable := by
    have h : Tendsto (fun i ↦ f (turn i x.val)) cofinite (𝓝 (f x)) :=
      hf.continuousAt.tendsto.comp (tendsto_subtype_rng.2 (tends_turn x.val))
    simpa only [ker_nhds] using! h.countable_compl_preimage_ker
  have hsmall := hD.biUnion (fun x _ ↦ hc x)
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ x ∈ D, bad x := by
    by_contra! hall
    exact not_countable_univ (α := ℝ) (hsmall.mono fun i _ ↦ hall i)
  refine ⟨f ∘ turn i, hf.comp (continuous_turn i), ?_⟩
  apply Continuous.ext_on hd ((hf.comp (continuous_turn i)).comp continuous_subtypeVal) hf
  intro x hx
  exact by_contra fun h ↦ hi (mem_iUnion₂.mpr ⟨x, hx, h⟩)

private def project : StoneCech X → K :=
  stoneCechExtend (continuous_subtypeVal : Continuous (Subtype.val : X → K))

private lemma project_cont : Continuous project :=
  continuous_stoneCechExtend continuous_subtypeVal

private lemma project_unit (x : X) : project (stoneCechUnit x) = x.val :=
  stoneCechExtend_stoneCechUnit continuous_subtypeVal x

private lemma project_bijective : Bijective project := by
  constructor
  · intro x y he
    by_contra hn
    obtain ⟨f, hx, hy, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
      isClosed_singleton (disjoint_singleton.mpr hn)
    obtain ⟨g, hg, hgf⟩ := real_extension (f ∘ stoneCechUnit)
      (f.continuous.comp continuous_stoneCechUnit)
    have eq : g ∘ project = f := by
      apply stoneCech_hom_ext (hg.comp project_cont) f.continuous
      funext a
      simp only [comp_apply, project_unit]
      exact congrFun hgf a
    have hxy : f x = f y := by rw [← eq]; exact congrArg g he
    have h0 : f x = 0 := hx rfl
    have h1 : f y = 1 := hy rfl
    exact zero_ne_one (h0.symm.trans (hxy.trans h1))
  · intro y
    have hclosed : IsClosed (range project) := (isCompact_range project_cont).isClosed
    change y ∈ range project
    rw [← hclosed.closure_eq]
    have hsub : domain ⊆ range project := fun a ha ↦
      ⟨stoneCechUnit (⟨a, ha⟩ : X), project_unit _⟩
    exact closure_mono hsub (dense_domain y)

private def ontoCube : StoneCech X ≃ₜ K :=
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective project project_bijective)
    project_cont

private abbrev R := {q : StoneCech X // q ∉ range (stoneCechUnit : X → StoneCech X)}

private lemma no_weak (p : R) : ¬ IsWeakPPoint p := by
  let x := ontoCube p.val
  have hmiss : x ∉ domain := by
    intro hx
    exact p.property ⟨⟨x, hx⟩, project_bijective.1 (project_unit _)⟩
  let altered (n : ℕ) : K := (x.1, update x.2 n (!x.2 n))
  have havoid (n : ℕ) : ontoCube.symm (altered n) ∉ range (stoneCechUnit : X → _) := by
    rintro ⟨z, hz⟩
    have he : z.val = altered n := by
      calc z.val = ontoCube (stoneCechUnit z) := (project_unit z).symm
           _ = altered n := by rw [hz, ontoCube.apply_symm_apply]
    exact hmiss (show altered n ∈ domain from he ▸ z.property)
  let seq (n : ℕ) : R := ⟨_, havoid n⟩
  have hlim : Tendsto altered cofinite (𝓝 x) := by
    refine Tendsto.prodMk_nhds tendsto_const_nhds ?_
    refine tendsto_pi_nhds.2 fun j ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_cofinite_ne j] with n hn
    exact (update_of_ne hn.symm _ _).symm
  have hseq : Tendsto seq cofinite (𝓝 p) := by
    apply tendsto_subtype_rng.2
    have he : ontoCube.symm x = p.val := ontoCube.symm_apply_apply _
    rw [← he]
    exact (ontoCube.symm.continuous.tendsto x).comp hlim
  intro hp
  refine hp (range seq) (countable_range seq) ?_
    (mem_closure_of_tendsto hseq (.of_forall fun n ↦ mem_range_self n))
  rintro ⟨n, hn⟩
  have he : altered n = x :=
    (ontoCube.apply_symm_apply _).symm.trans (congrArg (ontoCube ∘ Subtype.val) hn)
  have hbit : (!x.2 n) = x.2 n := by simpa [altered] using congrFun (congrArg Prod.snd he) n
  cases h : x.2 n <;> simp [h] at hbit

/-- Countable cellularity still allows a remainder with no weak P-point. -/
theorem ccc_disproved : ¬ CccLocallyCompactNonCompactRemainderHasWeakPPoint := by
  intro h
  obtain ⟨p, hp⟩ := h X inferInstance open_domain.locallyCompactSpace
    (topCellularity_le_aleph0_of_separableSpace X) noncompact
  exact no_weak p hp

/-- Local compactness and noncompactness alone do not guarantee a weak P-point. -/
theorem disproved : ¬ LocallyCompactNonCompactRemainderHasWeakPPoint := by
  intro h
  exact ccc_disproved fun Y _ hY hL _ hN ↦ h Y hY hL hN

end TopologyByExample.OpenProblems.Solutions.TbeOp0281
