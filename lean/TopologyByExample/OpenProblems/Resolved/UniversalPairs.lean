/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Factor
public import TopologyByExample.OpenProblems.QagtPartQ1
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Universal pairs for the relative covering dimensions

Let `n` be a natural number and `κ` an infinite cardinal. Among the pairs `(Q, X)` with `X` a
Tychonoff space of weight at most `κ` and `dim (Q, X) ≤ n` there is a universal one, and the same
holds for the dimension `dim*`. We apply a factorization theorem to the disjoint sum of a set of
representatives of all these pairs. This answers two questions of Georgiou and Megaritis.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace unitInterval
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UniversalPairs

open OpenProblems.QagtPartQ1 Factor

/-- A common form of the two dimensions: `M` is the set where the refinement and the order are
considered. -/
def Dim (n : ℕ) {X : Type} [TopologicalSpace X] (Q M : Set X) : Prop :=
  ∀ (k : ℕ) (U : Fin k → Set X), (∀ i, IsOpen (U i)) → (⋃ i, U i = univ) →
    ∃ W : Fin k → Set X, (∀ i, IsOpen (W i) ∧ W i ∩ M ⊆ U i) ∧ (Q ⊆ ⋃ i, W i) ∧
      ∀ x ∈ M, {i | x ∈ W i}.ncard ≤ n + 1

section

variable {n : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {Q M : Set X}

omit [TopologicalSpace X] in
/-- The members of a refinement can be grouped. -/
theorem ncard_group {m k : ℕ} (V : Fin m → Set X) (a : Fin m → Fin k) (x : X)
    (h : {j | x ∈ V j}.ncard ≤ n + 1) : {i | ∃ j, a j = i ∧ x ∈ V j}.ncard ≤ n + 1 := by
  refine le_trans ?_ h
  have : {i | ∃ j, a j = i ∧ x ∈ V j} = a '' {j | x ∈ V j} := by
    ext i
    exact ⟨fun ⟨j, h1, h2⟩ ↦ ⟨j, h2, h1⟩, fun ⟨j, h2, h1⟩ ↦ ⟨j, h1, h2⟩⟩
  rw [this]
  exact ncard_image_le (toFinite _)

theorem dim_of_star (h : RelDimStarLe n Q) : Dim n Q univ := by
  intro k U hU hc
  obtain ⟨m, V, h1, h2, h3⟩ := h k U hU hc
  choose h1 a ha using h1
  refine ⟨fun i ↦ {x | ∃ j, a j = i ∧ x ∈ V j}, fun i ↦ ⟨?_, ?_⟩, fun x hx ↦ ?_,
    fun x _ ↦ ncard_group V a x (h3 x)⟩
  · simp only [ofPred_exists, ofPred_and]
    exact isOpen_iUnion fun j ↦ isOpen_const.inter (h1 j)
  · rintro x ⟨⟨j, rfl, hx⟩, -⟩
    exact ha j hx
  · obtain ⟨j, hj⟩ := mem_iUnion.1 (h2 hx)
    exact mem_iUnion.2 ⟨a j, j, rfl, hj⟩

theorem dim_of_rel (h : RelDimLe n Q) : Dim n Q Q := by
  intro k U hU hc
  obtain ⟨m, V, h1, h2, h3⟩ := h k U hU hc
  choose h1 a ha using h1
  choose V' hV' hV using fun j ↦ isOpen_induced_iff.1 (h1 j)
  have hmem : ∀ (x : X) (hx : x ∈ Q) (j : Fin m), x ∈ V' j ↔ (⟨x, hx⟩ : Q) ∈ V j := fun x hx j ↦ by
    rw [← hV j]
    exact Iff.rfl
  refine ⟨fun i ↦ {x | ∃ j, a j = i ∧ x ∈ V' j}, fun i ↦ ⟨?_, ?_⟩, fun x hx ↦ ?_,
    fun x hx ↦ ncard_group V' a x ?_⟩
  · simp only [ofPred_exists, ofPred_and]
    exact isOpen_iUnion fun j ↦ isOpen_const.inter (hV' j)
  · rintro x ⟨⟨j, rfl, hx⟩, hxQ⟩
    exact ha j ((hmem x hxQ j).1 hx)
  · obtain ⟨j, hj⟩ := mem_iUnion.1 (h2 ▸ mem_univ (⟨x, hx⟩ : Q) : (⟨x, hx⟩ : Q) ∈ ⋃ j, V j)
    exact mem_iUnion.2 ⟨a j, j, rfl, (hmem x hx j).2 hj⟩
  · simp only [hmem x hx]
    exact h3 _

theorem Dim.homeomorph (h : Dim n Q M) (e : X ≃ₜ Y) :
    Dim n (e.symm ⁻¹' Q) (e.symm ⁻¹' M) := by
  intro k U hU hc
  obtain ⟨W, h1, h2, h3⟩ := h k (fun i ↦ e ⁻¹' U i) (fun i ↦ (hU i).preimage e.continuous)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨fun i ↦ e.symm ⁻¹' W i, fun i ↦ ⟨(h1 i).1.preimage e.symm.continuous, fun y hy ↦ ?_⟩,
    fun y hy ↦ ?_, fun y hy ↦ h3 _ hy⟩
  · simpa using (h1 i).2 hy
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (h2 hy)
    exact mem_iUnion.2 ⟨i, hi⟩

/-- In a completely regular space of weight at most `κ` the open sets are unions of `κ` cozero
sets. -/
theorem exists_cozero [CompletelyRegularSpace X] {κ : Cardinal.{0}} {J : Type} (hκ : ℵ₀ ≤ κ)
    (hJ : κ ≤ #J) (hX : topWeight X ≤ κ) {W : Set X} (hW : IsOpen W) :
    ∃ g : J → C(X, I), ∀ x, x ∈ W ↔ ∃ γ, 0 < g γ x := by
  classical
  obtain ⟨B, hB, hb⟩ := UniversalT0.exists_base hκ hJ hX
  have key : ∀ γ, ∃ g : C(X, I), {x | 0 < g x} ⊆ W ∧
      ((∃ f : C(X, I), {x | 0 < f x} ⊆ W ∧ B γ ⊆ {x | 0 < f x}) → B γ ⊆ {x | 0 < g x}) := by
    intro γ
    by_cases h : ∃ f : C(X, I), {x | 0 < f x} ⊆ W ∧ B γ ⊆ {x | 0 < f x}
    · obtain ⟨f, h1, h2⟩ := h
      exact ⟨f, h1, fun _ ↦ h2⟩
    · exact ⟨ContinuousMap.const X 0, fun x hx ↦ (lt_irrefl (0 : I) hx).elim, fun h' ↦ (h h').elim⟩
  choose g h1 h2 using key
  refine ⟨g, fun x ↦ ⟨fun hx ↦ ?_, fun ⟨γ, hγ⟩ ↦ h1 γ hγ⟩⟩
  obtain ⟨f, hf, hfx, hfW⟩ := CompletelyRegularSpace.completely_regular x Wᶜ hW.isClosed_compl
    (not_not.2 hx)
  let f' : C(X, I) := ⟨fun y ↦ σ (f y), by fun_prop⟩
  have hf1 : {y | 0 < f' y} ⊆ W := fun y hy ↦ by
    by_contra hyW
    have : f y = 1 := hfW hyW
    have h0 : (0 : I) < σ (f y) := hy
    rw [this, unitInterval.symm_one] at h0
    exact lt_irrefl _ h0
  have hf2 : 0 < f' x := by
    change (0 : I) < σ (f x)
    rw [hfx, unitInterval.symm_zero]
    exact zero_lt_one
  obtain ⟨γ, hγ, hγ'⟩ := hb x _ (isOpen_lt continuous_const f'.continuous) hf2
  exact ⟨γ, h2 γ ⟨f', hf1, hγ'⟩ hγ⟩

/-- A Tychonoff space of weight at most `κ` embeds into a cube of weight `κ`. -/
theorem exists_isEmbedding_cube [T35Space X] {κ : Cardinal.{0}} {J : Type} (hκ : ℵ₀ ≤ κ)
    (hJ : κ = #J) (hX : topWeight X ≤ κ) : ∃ e : X → J → I, IsEmbedding e := by
  obtain ⟨B, hB, hb⟩ := UniversalT0.exists_base hκ hJ.le hX
  choose g hg using fun i ↦ exists_cozero hκ hJ.le hX (hB i)
  have : #(J × J) = #J := by
    rw [Cardinal.mk_prod]
    simp only [Cardinal.lift_id]
    exact Cardinal.mul_eq_self (hJ ▸ hκ)
  obtain ⟨ψ⟩ := Cardinal.eq.1 this.symm
  let e : X → J → I := fun x j ↦ g (ψ j).1 (ψ j).2 x
  have hc : Continuous e := continuous_pi fun j ↦ (g _ _).continuous
  have hi : IsInducing e := by
    refine isInducing_iff_nhds.2 fun x ↦ le_antisymm hc.continuousAt.le_comap fun U hU ↦ ?_
    obtain ⟨V, hVU, hV, hx⟩ := mem_nhds_iff.1 hU
    obtain ⟨i, h1, h2⟩ := hb x V hV hx
    obtain ⟨γ, hγ⟩ := (hg i x).1 h1
    refine Filter.mem_comap.2 ⟨{p | 0 < p (ψ.symm (i, γ))},
      (isOpen_lt continuous_const (continuous_apply _)).mem_nhds ?_, fun y hy ↦ hVU (h2 ?_)⟩
    · change 0 < g (ψ (ψ.symm (i, γ))).1 (ψ (ψ.symm (i, γ))).2 x
      rwa [Equiv.apply_symm_apply]
    · have : 0 < g (ψ (ψ.symm (i, γ))).1 (ψ (ψ.symm (i, γ))).2 y := hy
      rw [Equiv.apply_symm_apply] at this
      exact (hg i y).2 ⟨γ, this⟩
  exact ⟨e, hi, hi.injective⟩

end

/-- The common construction for sets of subspaces of a cube. -/
theorem exists_pair {Λ J : Type} {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hJ : #J = κ) (n : ℕ)
    (Z : Λ → Set (J → I)) (Q M : ∀ l, Set (Z l)) (hZ : ∀ l, topWeight (Z l) ≤ κ)
    (hD : ∀ l, Dim n (Q l) (M l)) :
    ∃ (T : Type) (_ : TopologicalSpace T) (e : ∀ l, Z l → T), T35Space T ∧ topWeight T ≤ κ ∧
      (∀ l, IsEmbedding (e l)) ∧ Dense {t | ∃ l x, e l x = t} ∧
      ∀ (k : ℕ) (O : Fin k → Set T), (∀ i, IsOpen (O i)) → ⋃ i, O i = univ →
        ∃ (m : ℕ) (W : Fin m → Set T), (∀ j, IsOpen (W j) ∧ ∃ i, ∃ U : Set T, closure U ⊆ O i ∧
          ∀ l, ∀ x ∈ M l, e l x ∈ W j → e l x ∈ U) ∧ (∀ l, ∀ x ∈ Q l, ∃ j, e l x ∈ W j) ∧
          ∀ l, ∀ x ∈ M l, {j | e l x ∈ W j}.ncard ≤ n + 1 := by
  let S := Σ l, Z l
  let A₀ : Set C(S, I) := range fun (j : J) ↦ ⟨fun s : S ↦ s.2.val j,
    continuous_sigma fun _ ↦ (continuous_apply j).comp continuous_subtypeVal⟩
  have H : ∀ L : List C(S, I), (∀ x, ∃ f ∈ L, 0 < f x) →
      ∃ (m : ℕ) (g : Fin m → J → C(S, I)),
      (∀ j, ∃ f ∈ L, ∀ x ∈ {s : S | s.2 ∈ M s.1}, ∀ γ, 0 < g j γ x → 0 < f x) ∧
      (∀ x ∈ {s : S | s.2 ∈ Q s.1}, ∃ j γ, 0 < g j γ x) ∧
      ∀ x ∈ {s : S | s.2 ∈ M s.1}, {j | ∃ γ, 0 < g j γ x}.ncard ≤ n + 1 := by
    intro L hL
    have h1 : ∀ l, ∃ W : Fin L.length → Set (Z l), (∀ i, IsOpen (W i) ∧
        W i ∩ M l ⊆ {x | 0 < L.get i ⟨l, x⟩}) ∧ (Q l ⊆ ⋃ i, W i) ∧
        ∀ x ∈ M l, {i | x ∈ W i}.ncard ≤ n + 1 := fun l ↦ by
      refine hD l L.length (fun i ↦ {x | 0 < L.get i ⟨l, x⟩}) (fun i ↦ isOpen_lt continuous_const
        ((L.get i).continuous.comp continuous_sigmaMk)) (eq_univ_of_forall fun x ↦ ?_)
      obtain ⟨f, hf, hx⟩ := hL ⟨l, x⟩
      obtain ⟨i, rfl⟩ := List.get_of_mem hf
      exact mem_iUnion.2 ⟨i, hx⟩
    choose W h1 h2 h3 using h1
    choose g hg using fun l i ↦ exists_cozero hκ hJ.ge (hZ l) (h1 l i).1
    refine ⟨L.length, fun i γ ↦ ⟨fun s ↦ g s.1 i γ s.2,
      continuous_sigma fun l ↦ (g l i γ).continuous⟩, fun i ↦ ⟨L.get i, L.get_mem i, ?_⟩, ?_, ?_⟩
    · rintro ⟨l, x⟩ hx γ hγ
      exact (h1 l i).2 ⟨(hg l i x).2 ⟨γ, hγ⟩, hx⟩
    · rintro ⟨l, x⟩ hx
      obtain ⟨i, hi⟩ := mem_iUnion.1 (h2 l hx)
      exact ⟨i, (hg l i x).1 hi⟩
    · rintro ⟨l, x⟩ hx
      exact (congrArg Set.ncard (Set.ext fun i ↦ (hg l i x).symm)).trans_le (h3 l x hx)
  obtain ⟨T, _, q, _, _, hw, hq, hqd, hA, hT⟩ := exists_factor hκ hJ.le A₀
    (Cardinal.mk_range_le.trans hJ.le) n _ _ H
  refine ⟨T, inferInstance, fun l x ↦ q ⟨l, x⟩, inferInstance, hw, fun l ↦ ?_, ?_,
    fun k O hO hc ↦ ?_⟩
  · choose p hp hpq using fun j ↦ hA _ (mem_range_self j)
    refine .of_comp (g := fun t j ↦ p j t) (hq.comp continuous_sigmaMk) (continuous_pi hp) ?_
    convert (IsEmbedding.subtypeVal : IsEmbedding (Subtype.val : Z l → J → I)) using 1
    ext1 x
    funext j
    exact hpq j ⟨l, x⟩
  · refine hqd.mono ?_
    rintro _ ⟨⟨l, x⟩, rfl⟩
    exact ⟨l, x, rfl⟩
  · obtain ⟨m, W, h1, h2, h3⟩ := hT k O hO hc
    refine ⟨m, W, fun j ↦ ?_, fun l x hx ↦ h2 ⟨l, x⟩ hx, fun l x hx ↦ h3 ⟨l, x⟩ hx⟩
    obtain ⟨h, i, U, hU, h'⟩ := h1 j
    exact ⟨h, i, U, hU, fun l x hx ↦ h' ⟨l, x⟩ hx⟩

/-- TBE-OP-4613: there is a universal pair for the pairs `(Q, X)` with `dim (Q, X) ≤ n` and `X`
Tychonoff of weight at most `κ`. -/
theorem op4613 : GeorgiouMegaritisUniversalPairForRelDim := by
  intro n κ hκ
  let Λ := {p : Σ Z : Set (κ.out → I), Set Z // topWeight p.1 ≤ κ ∧ Dim n p.2 p.2}
  obtain ⟨T, _, e, h0, hw, he, -, hT⟩ := exists_pair hκ (Cardinal.mk_out κ) n
    (fun l : Λ ↦ l.val.1) (fun l ↦ l.val.2) (fun l ↦ l.val.2) (fun l ↦ l.property.1)
    fun l ↦ l.property.2
  refine ⟨T, inferInstance, {t | ∃ l, ∃ x ∈ l.val.2, e l x = t}, h0, hw, ?_, ?_⟩
  · intro k O hO hc
    obtain ⟨m, W, h1, h2, h3⟩ := hT k O hO hc
    refine ⟨m, fun j ↦ Subtype.val ⁻¹' W j, fun j ↦ ⟨(h1 j).1.preimage continuous_subtypeVal, ?_⟩,
      eq_univ_of_forall ?_, ?_⟩
    · obtain ⟨-, i, U, hU, h⟩ := h1 j
      refine ⟨i, ?_⟩
      rintro ⟨_, l, x, hx, rfl⟩ hxW
      exact hU (subset_closure (h l x hx hxW))
    · rintro ⟨_, l, x, hx, rfl⟩
      exact mem_iUnion.2 (h2 l x hx)
    · rintro ⟨_, l, x, hx, rfl⟩
      exact h3 l x hx
  · intro X _ Q hX hXw hQ
    obtain ⟨f, hf⟩ := exists_isEmbedding_cube hκ (Cardinal.mk_out κ).symm hXw
    let l : Λ := ⟨⟨range f, hf.toHomeomorph.symm ⁻¹' Q⟩,
      UniversalT0.topWeight_le_of_homeomorph hκ hXw hf.toHomeomorph,
      (dim_of_rel hQ).homeomorph hf.toHomeomorph⟩
    refine ⟨_, (he l).comp hf.toHomeomorph.isEmbedding, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨l, _, (by simpa using hx : hf.toHomeomorph.symm (hf.toHomeomorph x) ∈ Q), rfl⟩

/-- TBE-OP-4614: there is a universal pair for the pairs `(Q, X)` with `dim* (Q, X) ≤ n` and `X`
Tychonoff of weight at most `κ`. -/
theorem op4614 : GeorgiouMegaritisUniversalPairForRelDimStar := by
  intro n κ hκ
  let Λ := {p : Σ Z : Set (κ.out → I), Set Z // topWeight p.1 ≤ κ ∧ Dim n p.2 univ}
  obtain ⟨T, _, e, h0, hw, he, hd, hT⟩ := exists_pair hκ (Cardinal.mk_out κ) n
    (fun l : Λ ↦ l.val.1) (fun l ↦ l.val.2) (fun _ ↦ univ) (fun l ↦ l.property.1)
    fun l ↦ l.property.2
  refine ⟨T, inferInstance, {t | ∃ l, ∃ x ∈ l.val.2, e l x = t}, h0, hw, ?_, ?_⟩
  · intro k O hO hc
    obtain ⟨m, W, h1, h2, h3⟩ := hT k O hO hc
    refine ⟨m, W, fun j ↦ ⟨(h1 j).1, ?_⟩, ?_, fun t ↦ ?_⟩
    · obtain ⟨hW, i, U, hU, h⟩ := h1 j
      refine ⟨i, (hd.open_subset_closure_inter hW).trans ((closure_mono ?_).trans hU)⟩
      rintro _ ⟨hxW, l, x, rfl⟩
      exact h l x (mem_univ x) hxW
    · rintro _ ⟨l, x, hx, rfl⟩
      exact mem_iUnion.2 (h2 l x hx)
    · have ho : IsOpen (⋂ j ∈ {j | t ∈ W j}, W j) :=
        (toFinite _).isOpen_biInter fun j _ ↦ (h1 j).1
      obtain ⟨_, hx, l, x, rfl⟩ := hd.inter_open_nonempty _ ho ⟨t, mem_iInter₂.2 fun j hj ↦ hj⟩
      exact (ncard_le_ncard (fun j hj ↦ mem_iInter₂.1 hx j hj) (toFinite _)).trans
        (h3 l x (mem_univ x))
  · intro X _ Q hX hXw hQ
    obtain ⟨f, hf⟩ := exists_isEmbedding_cube hκ (Cardinal.mk_out κ).symm hXw
    let l : Λ := ⟨⟨range f, hf.toHomeomorph.symm ⁻¹' Q⟩,
      UniversalT0.topWeight_le_of_homeomorph hκ hXw hf.toHomeomorph,
      (dim_of_star hQ).homeomorph hf.toHomeomorph⟩
    refine ⟨_, (he l).comp hf.toHomeomorph.isEmbedding, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨l, _, (by simpa using hx : hf.toHomeomorph.symm (hf.toHomeomorph x) ∈ Q), rfl⟩

end TopologyByExample.OpenProblems.Resolved.UniversalPairs
