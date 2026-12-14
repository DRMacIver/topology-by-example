/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Spaces.SigmaProduct.Basic
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Order.Basic

/-!
# The Σ-product of a finite discrete group

Let `M` be a discrete group, `I` a type, and `sigmaProduct I M` the topological group of
countably supported elements of `I → M` (compact when `M` is finite). We show:

* `mem_closure_iff_cylinder`: closure in `I → M` is described by finite sets of coordinates;
* `dense_sigmaProduct`: the Σ-product is dense in `I → M`;
* `disjoint_closure_of_isClosed`: two disjoint closed subsets of `sigmaProduct I M` have disjoint
  closures in `I → M`, when `M` is finite;
* `normalSpace`: hence the Σ-product of a finite discrete group is normal;
* `exists_countable_factorization`: a continuous real function on it depends only on countably
  many coordinates, so it factors through the restriction `restrictHom J` to a countable set `J`
  of coordinates, a continuous homomorphism onto the second-countable group `J → M`;
* `not_lindelofSpace`: it is not Lindelöf when `I` is uncountable and `M` is nontrivial;
  more generally (`not_lindelofSpace_of_le`), no subgroup of `I → M` containing the Σ-product
  and missing some point of `I → M` is Lindelöf.

Countable compactness, normality and the factorization of continuous real functions for such
Σ-products are known; the arguments written out here were proposed by an AI model (OpenAI's
Codex, GPT-6.2 Astra) and checked by the agents and by Lean. Not checked by a human.

Except for `dense_sigmaProduct` and `not_lindelofSpace_of_le`, this file was written by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman). Those two results
were written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.SigmaProduct

variable {I M : Type*} [Group M] [TopologicalSpace M]

section Discrete

variable [DiscreteTopology M]

omit [Group M] in
/-- In a power of a discrete space, a point lies in the closure of `T` iff for every finite set
of coordinates some point of `T` agrees with it there. -/
theorem mem_closure_iff_cylinder {T : Set (I → M)} {p : I → M} :
    p ∈ closure T ↔ ∀ F : Finset I, ∃ t ∈ T, ∀ i ∈ F, t i = p i := by
  constructor
  · intro hp F
    have ho : IsOpen {t : I → M | ∀ i ∈ F, t i = p i} := by
      have e : {t : I → M | ∀ i ∈ F, t i = p i} = ⋂ i ∈ F, (fun t : I → M => t i) ⁻¹' {p i} := by
        ext; simp
      rw [e]
      exact isOpen_biInter_finset fun i _ => (isOpen_discrete _).preimage (continuous_apply i)
    obtain ⟨t, ht, htT⟩ := mem_closure_iff.1 hp _ ho fun _ _ => rfl
    exact ⟨t, htT, ht⟩
  · intro h
    rw [mem_closure_iff]
    intro U hU hpU
    obtain ⟨F, u, hu, hFU⟩ := isOpen_pi_iff.1 hU p hpU
    obtain ⟨t, htT, ht⟩ := h F
    exact ⟨t, hFU fun i hi => (ht i hi) ▸ (hu i hi).2, htT⟩

/-- The Σ-product of a discrete group is dense in the full power. -/
theorem dense_sigmaProduct : Dense (sigmaProduct I M : Set (I → M)) := by
  intro x
  apply mem_closure_iff_cylinder.mpr
  intro F
  let p := pad (F : Set I) F.countable_toSet fun i => x i
  exact ⟨p.val, p.property, fun i hi => padFun_of_mem (fun j : (F : Set I) => x j) hi⟩

/-- If `C` is closed in `sigmaProduct I M`, `J` is countable, and for every finite `F` some point of
`C`, supported in `J` whenever `F ⊆ J`, agrees with `p` on `F`, then `p` truncated to `J` lies
in `C`. -/
private theorem pad_mem_of_closed {C : Set (sigmaProduct I M)} (hC : IsClosed C) {J : Set I}
    (hJ : J.Countable) (p : I → M) (c : Finset I → sigmaProduct I M) (hcC : ∀ F, c F ∈ C)
    (hcp : ∀ F, ∀ i ∈ F, (c F).val i = p i)
    (hcJ : ∀ F : Finset I, (F : Set I) ⊆ J → {i | (c F).val i ≠ 1} ⊆ J) :
    pad J hJ (fun i : J => p i) ∈ C := by
  classical
  rw [← hC.closure_eq, closure_subtype, mem_closure_iff_cylinder]
  intro E
  refine ⟨(c (E.filter (· ∈ J))).val, mem_image_of_mem _ (hcC _), fun i hi => ?_⟩
  rw [pad_val]
  by_cases hiJ : i ∈ J
  · rw [padFun_of_mem _ hiJ]
    exact hcp _ i (Finset.mem_filter.2 ⟨hi, hiJ⟩)
  · rw [padFun_of_notMem _ hiJ]
    by_contra h
    exact hiJ (hcJ _ (fun j hj => (Finset.mem_filter.1 hj).2) h)

/-- **Coordinate lemma.** Disjoint closed subsets of `sigmaProduct I M` have disjoint closures in
the full power `I → M`. -/
theorem disjoint_closure_of_isClosed {A B : Set (sigmaProduct I M)} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) :
    Disjoint (closure (Subtype.val '' A)) (closure (Subtype.val '' B)) := by
  rw [Set.disjoint_left]
  intro p hpA hpB
  have key : ∀ {C : Set (sigmaProduct I M)}, p ∈ closure (Subtype.val '' C) →
      ∀ F : Finset I, ∃ x ∈ C, ∀ i ∈ F, x.val i = p i := by
    intro C hC F
    obtain ⟨_, ⟨x, hx, rfl⟩, h⟩ := mem_closure_iff_cylinder.1 hC F
    exact ⟨x, hx, h⟩
  choose a haA hap using key hpA
  choose b hbB hbp using key hpB
  obtain ⟨J, hJ, hJF⟩ := exists_countable_closed_off
    (fun F => {i | (a F).val i ≠ 1} ∪ {i | (b F).val i ≠ 1})
    (fun F => (countable_support (a F)).union (countable_support (b F)))
  exact disjoint_left.1 hAB
    (pad_mem_of_closed hA hJ p a haA hap fun F hF => subset_union_left.trans (hJF F hF))
    (pad_mem_of_closed hB hJ p b hbB hbp fun F hF => subset_union_right.trans (hJF F hF))

/-- No subgroup of `I → M` containing the Σ-product and missing a point `p` of `I → M` is
Lindelöf. -/
theorem not_lindelofSpace_of_le {G : Subgroup (I → M)} (h : sigmaProduct I M ≤ G)
    {p : I → M} (hp : p ∉ G) : ¬ LindelofSpace G := by
  intro _
  let U (i : I) := {x : G | x.val i ≠ p i}
  have hU (i : I) : IsOpen (U i) :=
    isOpen_ne_fun ((continuous_apply i).comp continuous_subtypeVal) continuous_const
  have cover : (univ : Set G) ⊆ ⋃ i, U i := by
    intro x _
    obtain ⟨i, hi⟩ := Function.ne_iff.mp (show x.val ≠ p from fun e => hp (e ▸ x.property))
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨J, hJ, hcov⟩ := isLindelof_univ.elim_countable_subcover U hU cover
  let x := pad J hJ (fun j => p j)
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ (⟨x.val, h x.property⟩ : G)))
  obtain ⟨hiJ, hx⟩ := mem_iUnion.mp hi
  exact hx (padFun_of_mem (fun j : J => p j) hiJ)

end Discrete

variable [DiscreteTopology M] [Finite M]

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

/-- Restriction of `sigmaProduct I M` to a set `J` of coordinates, a homomorphism. -/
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

/-- Every continuous real function on `sigmaProduct I M` depends on countably many coordinates:
it factors through the restriction to a countable set `J` of coordinates, followed by extension
by `1`. -/
theorem exists_countable_factorization {f : sigmaProduct I M → ℝ} (hf : Continuous f) :
    ∃ (J : Set I) (hJ : J.Countable), ∀ x, f (pad J hJ (restrictHom J x)) = f x := by
  choose F hF using exists_finset_separating hf
  let J : Set I := ⋃ qq : ℚ × ℚ, (F qq.1 qq.2 : Set I)
  have hJ : J.Countable := countable_iUnion fun qq => (F _ _).countable_toSet
  have key (x y : sigmaProduct I M) (hxy : restrictHom J x = restrictHom J y) : ¬ f x < f y := by
    intro hlt
    obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hlt
    obtain ⟨q', hqq', hq'y⟩ := exists_rat_btwn hqy
    obtain ⟨i, hiF, hi⟩ := hF q q' x y hxq.le hq'y.le (by exact_mod_cast hqq')
    exact hi (congrFun hxy ⟨i, mem_iUnion.2 ⟨(q, q'), hiF⟩⟩)
  refine ⟨J, hJ, fun x => ?_⟩
  have h := (restrictHom_pad hJ (restrictHom J x)).symm
  exact le_antisymm (not_lt.1 (key _ _ h)) (not_lt.1 (key _ _ h.symm))

end TopologyByExample.SigmaProduct
