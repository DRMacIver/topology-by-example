/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CountableSupport.FiniteDiscrete
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# The Σ-product of a finite discrete group: extent, normality, `ℝ`-factorizability

Let `M` be a finite discrete group, `I` a type, and `sigmaProduct I M` the topological group of
countably supported elements of `I → M`. We show:

* its extent is countable: it is countably compact (`CountableSupport.Basic`), so every closed
  discrete subset is finite;
* it is not Lindelöf when `I` is uncountable and `M` is nontrivial: otherwise it would be compact,
  hence closed in `I → M`, but it is dense there and misses the constant functions `≠ 1`;
* it is normal: disjoint closed sets have disjoint closures in the compact group `I → M`;
* it is `ℝ`-factorizable: a continuous real function depends only on countably many coordinates,
  so it factors through the restriction to them, a homomorphism onto a second-countable group.

Countable compactness, normality and `ℝ`-factorizability of such Σ-products are known; the
arguments written out here were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by the agents and by Lean. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CountableSupport

variable {I M : Type} [Group M] [TopologicalSpace M] [DiscreteTopology M] [Finite M]

/-- `sigmaProduct I M` is countably compact. -/
theorem countablyCompactSpace_of_finite : CountablyCompactSpace (sigmaProduct I M) :=
  inferInstance

/-- The extent of `sigmaProduct I M` is countable: in a countably compact space every closed
discrete subset is finite. -/
theorem topExtent_le : topExtent (sigmaProduct I M) ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro κ ⟨D, hDc, hDd, rfl⟩
  by_contra h
  have hinf : D.Infinite := fun hf => h hf.countable.le_aleph0
  obtain ⟨a, -, ha⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ D) hinf
  have haD : a ∈ D := hDc.closure_eq ▸ mem_closure_iff_clusterPt.2 ha.clusterPt
  have hbot := discreteTopology_subtype_iff.1 (isDiscrete_iff_discreteTopology.1 hDd) a haD
  exact ha.ne hbot

/-- `sigmaProduct I M` is not Lindelöf when `I` is uncountable and `M` nontrivial. -/
theorem not_lindelofSpace [Nontrivial M] (hI : ¬ Countable I) :
    ¬ LindelofSpace (sigmaProduct I M) := by
  intro hL
  have : CompactSpace (sigmaProduct I M) := LindelofSpace.compactSpace
  obtain ⟨m, hm⟩ := exists_ne (1 : M)
  have hcl : IsClosed (range (Subtype.val : sigmaProduct I M → I → M)) :=
    (isCompact_range continuous_subtypeVal).isClosed
  have hmem : (fun _ : I => m) ∈ closure (range (Subtype.val : sigmaProduct I M → I → M)) := by
    classical
    rw [mem_closure_iff_cylinder]
    intro F
    have hsupp : {i | (if i ∈ F then m else 1) ≠ 1}.Countable := by
      refine F.countable_toSet.mono fun i hi => ?_
      by_contra h
      exact hi (ite_eq_right_iff.2 fun hc => absurd hc h)
    exact ⟨_, ⟨⟨_, hsupp⟩, rfl⟩, fun i hi => ite_eq_left_iff.2 fun hc => absurd hi hc⟩
  rw [hcl.closure_eq] at hmem
  obtain ⟨x, hx⟩ := hmem
  have huniv : {i | x.val i ≠ 1} = univ := by
    ext i
    simp [hx, hm]
  exact hI (countable_univ_iff.1 (huniv ▸ x.property))

/-- `sigmaProduct I M` is normal. -/
instance normalSpace : NormalSpace (sigmaProduct I M) := by
  refine ⟨fun A B hA hB hAB => ?_⟩
  have hsep := normal_separation isClosed_closure isClosed_closure
    (disjoint_closure_of_isClosed hA hB hAB)
  exact (hsep.preimage continuous_subtypeVal).mono
    (fun x hx => subset_closure (mem_image_of_mem _ hx))
    (fun x hx => subset_closure (mem_image_of_mem _ hx))

/-- A continuous real function on `sigmaProduct I M` separates two levels `q < q'` by finitely many
coordinates. -/
private theorem exists_finset_separating {f : sigmaProduct I M → ℝ} (hf : Continuous f) (q q' : ℚ) :
    ∃ F : Finset I, ∀ x y : sigmaProduct I M, f x ≤ q → (q' : ℝ) ≤ f y → q < q' →
      ∃ i ∈ F, x.val i ≠ y.val i := by
  by_cases hqq : q < q'
  · let A := f ⁻¹' Iic (q : ℝ)
    let B := f ⁻¹' Ici (q' : ℝ)
    have hAB : Disjoint A B := by
      rw [Set.disjoint_left]
      intro x hxA hxB
      have h1 : f x ≤ q := hxA
      have h2 : (q' : ℝ) ≤ f x := hxB
      have h3 : (q : ℝ) < q' := by exact_mod_cast hqq
      linarith
    have hd := disjoint_closure_of_isClosed (isClosed_Iic.preimage hf)
      (isClosed_Ici.preimage hf) hAB
    have hK : IsCompact (closure (Subtype.val '' A) ×ˢ closure (Subtype.val '' B)) :=
      isClosed_closure.isCompact.prod isClosed_closure.isCompact
    obtain ⟨F, hF⟩ := hK.elim_finite_subcover
      (fun i : I => {pq : (I → M) × (I → M) | pq.1 i ≠ pq.2 i})
      (fun i => isOpen_ne_fun ((continuous_apply i).comp continuous_fst)
        ((continuous_apply i).comp continuous_snd))
      (by
        rintro ⟨p, p'⟩ ⟨hp, hp'⟩
        have hne : p ≠ p' := fun h => disjoint_left.1 hd hp (h ▸ hp')
        obtain ⟨i, hi⟩ := Function.ne_iff.1 hne
        exact mem_iUnion.2 ⟨i, hi⟩)
    refine ⟨F, fun x y hx hy _ => ?_⟩
    have := hF (mk_mem_prod (subset_closure (mem_image_of_mem Subtype.val (show x ∈ A from hx)))
      (subset_closure (mem_image_of_mem Subtype.val (show y ∈ B from hy))))
    simpa only [mem_iUnion, mem_ofPred_eq, exists_prop] using this
  · exact ⟨∅, fun _ _ _ _ h => absurd h hqq⟩

/-- Restriction of `sigmaProduct I M` to a set `J` of coordinates, a continuous homomorphism. -/
def restrictHom (J : Set I) : sigmaProduct I M →* (J → M) :=
  MonoidHom.mk' (fun x i => x.val i) fun _ _ => rfl

omit [DiscreteTopology M] [Finite M] in
/-- Restriction is continuous. -/
theorem continuous_restrictHom (J : Set I) : Continuous (restrictHom (M := M) J) :=
  continuous_pi fun i => (continuous_apply i.val).comp continuous_subtypeVal

omit [TopologicalSpace M] [DiscreteTopology M] [Finite M] in
/-- Restriction undoes `pad`. -/
theorem restrictHom_pad {J : Set I} (hJ : J.Countable) (y : J → M) :
    restrictHom J (pad J hJ y) = y :=
  restrict_padFun J y

/-- `sigmaProduct I M` is `ℝ`-factorizable: every continuous real function factors through the
restriction to a countable set of coordinates. -/
theorem isRFactorizableGroup [IsTopologicalGroup M] :
    IsRFactorizableGroup (sigmaProduct I M) := by
  intro f hf
  choose F hF using exists_finset_separating hf
  let J : Set I := ⋃ qq : ℚ × ℚ, (F qq.1 qq.2 : Set I)
  have hJ : J.Countable := countable_iUnion fun qq => (F _ _).countable_toSet
  have : Countable J := hJ.to_subtype
  have key (x y : sigmaProduct I M) (hxy : restrictHom J x = restrictHom J y) : ¬ f x < f y := by
    intro hlt
    obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hlt
    obtain ⟨q', hqq', hq'y⟩ := exists_rat_btwn hqy
    obtain ⟨i, hiF, hi⟩ := hF q q' x y hxq.le hq'y.le (by exact_mod_cast hqq')
    exact hi (congrFun hxy ⟨i, mem_iUnion.2 ⟨(q, q'), hiF⟩⟩)
  refine ⟨J → M, inferInstance, inferInstance, restrictHom J, f ∘ pad J hJ, inferInstance,
    inferInstance, inferInstance, continuous_restrictHom J,
    fun y => ⟨pad J hJ y, restrictHom_pad hJ y⟩, hf.comp (continuous_pad J hJ), fun x => ?_⟩
  have h := (restrictHom_pad hJ (restrictHom J x)).symm
  exact le_antisymm (not_lt.1 (key _ _ h.symm)) (not_lt.1 (key _ _ h))

end TopologyByExample.OpenProblems.Solutions.CountableSupport
