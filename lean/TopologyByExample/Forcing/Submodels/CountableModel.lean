/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Submodels.Elementary
import TopologyByExample.Forcing.Submodels.BoundedSeparation

/-!
# Countable elementary submodels of `H(θ)`

The structure `PPointLimit.Model V θ N` states that `N` is a countable elementary submodel of `H(θ)`
in the transitive model `V`, for a regular cardinal `θ > ℵ₁`. Such a submodel is closed under
pairs, unions, products and finite subsets, it contains its countable elements as subsets, and it
satisfies separation for bounded formulas with parameters.

## Main results

* `PPointLimit.exists_model`: a countable set of parameters is contained in a countable elementary
  submodel.
* `PPointLimit.Model.sep`, `PPointLimit.Model.witness`: bounded separation, and witnesses for
  bounded existential statements.
* `PPointLimit.Model.of_unique`: a set which is determined by a bounded property belongs to the
  submodel.
* `PPointLimit.Model.eq_of_forall_mem_iff`: elements of the submodel with the same members in the
  submodel are equal.
* `PPointLimit.exists_parameter`: one parameter codes finitely many.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N x T A : ZFSet.{u}}

/-- A countable elementary submodel of a sufficiently large H(θ). -/
structure Model (V : Set ZFSet.{u}) [TransitiveModel V] (θ N : ZFSet.{u}) : Prop where
  mem : θ ∈ V
  regular : IsRegularCardinalIn V θ
  large : aleph1In V ∈ θ
  elem : IsCountableElemSubmodel V N (heredCardLtIn V θ)

theorem Model.trans (h : Model V θ N) (hx : x ∈ N) : x ∈ V :=
  ((mem_heredCardLtIn h.mem h.regular.1).mp (h.elem.2.2.1 hx)).1

theorem Model.omega (h : Model V θ N) : ZFSet.omega.{u} ∈ θ :=
  h.regular.1.1.isTransitive.mem_trans omega_mem_aleph1In h.large

theorem Model.pick (h : Model V θ N) (ha : A ∈ N) (hn : ∃ x, x ∈ A) :
    ∃ x ∈ N, x ∈ A := by
  obtain ⟨x, hx⟩ := hn
  have hh := heredCardLtIn_isTransitive h.mem h.regular.1
  exact elemSubmodel_witness h.elem.2.2 (φ := .mem 0 1) (ρ := fun _ ↦ A)
    (fun _ ↦ ha) ⟨x, hh _ (h.elem.2.2.1 ha) hx, hx⟩

theorem Model.section_mem (h : Model V θ N) (ha : A ∈ N) (ht : T ∈ N) (hx : x ∈ N) :
    ZFSet.sep (fun y ↦ ZFSet.pair x y ∈ T) A ∈ N := by
  have hh := heredCardLtIn_isTransitive h.mem h.regular.1
  have hd : Definable1 V (fun y ↦ ZFSet.pair x y ∈ T) :=
    ((Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty
      (h.trans ht) 0 1).spec (h.trans hx)).toDefinable
  have hm := TransitiveModel.sep_mem_of_definable hd (h.trans ha)
  have hs := subset_mem_heredCardLtIn_of_mem h.mem h.regular.1 hm
    (h.elem.2.2.1 ha) ZFSet.sep_subset
  obtain ⟨φ, _, hφ⟩ := PureDelta0.pair_mem.{u} 1 0 2
  let ρ := fun (i : ℕ) ↦ if i = 0 then x else T
  have hρ (i) : ρ i ∈ N := by unfold ρ; split <;> assumption
  refine elemSubmodel_sep_mem h.elem.2.2 hh (φ := φ) hρ ha hs ZFSet.sep_subset
    fun y hy ↦ ?_
  rw [hφ {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ hh _ hu hv) _ (fun i ↦ by
    cases i with
    | zero => exact hh _ (h.elem.2.2.1 ha) hy
    | succ i => exact h.elem.2.2.1 (hρ i))]
  exact ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hy, h⟩⟩

namespace Model

open TransitiveModel

variable {K B y : ZFSet.{u}}

/-- Elements of the submodel are in `H(θ)`. -/
theorem hered (h : Model V θ K) (hx : x ∈ K) : x ∈ heredCardLtIn V θ := h.elem.2.2.1 hx

/-- Bounded separation in the submodel. -/
theorem sep (h : Model V θ K) (hA : A ∈ K) {P : ZFSet.{u} → Prop} {R : (ℕ → ZFSet.{u}) → Prop}
    (hR : PureDelta0 R) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ K)
    (he : ∀ x ∈ A, R (envCons x (envOfList l)) ↔ P x) : ZFSet.sep P A ∈ K :=
  elemSubmodel_sep_mem_of_pureDelta0 h.mem h.regular h.omega h.elem hA hR l hl he

/-- Bounded existential statements have witnesses in the submodel. -/
theorem witness (h : Model V θ K) (hA : A ∈ K) {P : ZFSet.{u} → Prop}
    {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ K)
    (he : ∀ x ∈ A, R (envCons x (envOfList l)) ↔ P x) (hx : ∃ x ∈ A, P x) :
    ∃ x ∈ K, x ∈ A ∧ P x := by
  obtain ⟨x, hx, hp⟩ := hx
  obtain ⟨y, hy, hyA⟩ := h.pick (h.sep hA hR l hl he) ⟨x, ZFSet.mem_sep.mpr ⟨hx, hp⟩⟩
  exact ⟨y, hy, ZFSet.mem_sep.mp hyA⟩

/-- The submodel is closed under pairs. -/
theorem pair (h : Model V θ K) (hx : x ∈ K) (hy : y ∈ K) : ZFSet.pair x y ∈ K :=
  elemSubmodel_pair_mem h.mem h.regular h.omega h.elem.2.2 hx hy

/-- The submodel contains the components of its pairs. -/
theorem unpair (h : Model V θ K) (hx : ZFSet.pair x y ∈ K) : x ∈ K ∧ y ∈ K :=
  elemSubmodel_pair_proj_mem h.mem h.regular h.elem.2.2 hx

/-- A nonempty submodel contains `ω₁`. -/
theorem aleph1 (h : Model V θ K) (hx : x ∈ K) : aleph1In V ∈ K :=
  elemSubmodel_aleph1In_mem h.mem h.regular h.large h.elem.2.2 ⟨x, hx⟩

/-- A nonempty submodel contains `ω`. -/
theorem omega_mem (h : Model V θ K) (hx : x ∈ K) : ZFSet.omega.{u} ∈ K :=
  elemSubmodel_omega_mem h.mem h.regular h.omega h.elem.2.2 ⟨x, hx⟩

/-- Countable elements of the submodel are subsets of it. -/
theorem countable_subset (h : Model V θ K) (hx : x ∈ K) (hc : IsCountableIn V x) : x ⊆ K :=
  elemSubmodel_countable_subset h.mem h.regular h.omega h.elem.2.2 hx hc

/-- A finite subset of the submodel belongs to the submodel. -/
theorem finite_mem (h : Model V θ K) (hy : y ∈ K) (hf : Set.Finite {z | z ∈ x})
    (hs : ∀ z ∈ x, z ∈ K) : x ∈ K := by
  have key {s : Set ZFSet.{u}} (hf : s.Finite) (hs : ∀ z ∈ s, z ∈ K) :
      ∃ w ∈ K, ∀ z, z ∈ w ↔ z ∈ s := by
    induction s, hf using Set.Finite.induction_on with
    | empty => exact ⟨∅, elemSubmodel_empty_mem h.mem h.regular h.omega h.elem.2.2 ⟨y, hy⟩,
        fun z ↦ by simp⟩
    | @insert a s _ _ ih =>
      obtain ⟨w, hw, he⟩ := ih fun z hz ↦ hs z (Set.mem_insert_of_mem _ hz)
      exact ⟨insert a w, elemSubmodel_insert_mem h.mem h.regular h.omega h.elem.2.2
        (hs a (Set.mem_insert _ _)) hw, fun z ↦ by simp [ZFSet.mem_insert_iff, he]⟩
  obtain ⟨w, hw, he⟩ := key hf hs
  exact (show w = x from ZFSet.ext he) ▸ hw

/-- The countable ordinal cut out by the submodel. -/
abbrev height (V : Set ZFSet.{u}) [TransitiveModel V] (K : ZFSet.{u}) : ZFSet.{u} :=
  K ∩ aleph1In V

/-- The height of the submodel is a countable ordinal of the model. -/
theorem height_mem (h : Model V θ K) : height V K ∈ aleph1In V :=
  (elemSubmodel_inter_aleph1In_isOrdinal h.mem h.regular h.large h.elem).2

/-- Every countable set of parameters is contained in a countable elementary submodel. -/
theorem _root_.TopologyByExample.Forcing.PPointLimit.exists_model {S : ZFSet.{u}} (hS : S ∈ V)
    (hc : IsCountableIn V S) : ∃ θ K, Model V θ K ∧ S ⊆ K := by
  obtain ⟨θ, hθ, hr, h1, hH⟩ := exists_regular_uncountable_cardinal_with hS
  have ht := heredCardLtIn_isTransitive hθ hr.1
  obtain ⟨K, -, hSK, hK⟩ := exists_countable_elemSubmodel (heredCardLtIn_mem hθ) hS (ht _ hH) hc
  exact ⟨θ, K, ⟨hθ, hr, h1, hK⟩, hSK⟩

/-- The values of the assignment given by a list of elements of the submodel. -/
theorem envOfList_mem (h : Model V θ K) {l : List ZFSet.{u}} (hl : ∀ x ∈ l, x ∈ K)
    (hK : ∃ x, x ∈ K) (i : ℕ) : envOfList l i ∈ K := by
  unfold envOfList
  by_cases hj : i < l.length
  · simp only [List.getD, hj, getElem?_pos, Option.getD_some, hl _ (List.getElem_mem hj)]
  simpa only [List.getD, List.getElem?_eq_none (Nat.le_of_not_gt hj), Option.getD_none]
    using elemSubmodel_empty_mem h.mem h.regular h.omega h.elem.2.2 hK

/-- A set determined by a bounded property belongs to the submodel. -/
theorem of_unique (h : Model V θ K) {d : ZFSet.{u}} (hd : d ∈ heredCardLtIn V θ)
    {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ K)
    (hK : ∃ x, x ∈ K) (he : ∀ x ∈ heredCardLtIn V θ, R (envCons x (envOfList l)) ↔ x = d) :
    d ∈ K := by
  obtain ⟨φ, -, hφ⟩ := hR
  have hl' := h.envOfList_mem hl hK
  refine elemSubmodel_mem_of_unique_def h.elem.2.2 (φ := φ) hl' hd fun x hx ↦ ?_
  have ht := heredCardLtIn_isTransitive h.mem h.regular.1
  rw [hφ {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ ht _ hu hv) _ fun i ↦ by
    cases i with
    | zero => exact hx
    | succ i => exact h.hered (hl' i)]
  exact he x hx

/-- The submodel is closed under unions. -/
theorem sUnion_mem (h : Model V θ K) (hx : x ∈ K) : ZFSet.sUnion x ∈ K := by
  refine h.of_unique (sUnion_mem_heredCardLtIn h.mem h.regular h.omega (h.hered hx))
    (PureDelta0.isSUnion 1 0) [x] (by simpa using hx) ⟨x, hx⟩ fun _ _ ↦ Iff.rfl

/-- The submodel is closed under products. -/
theorem prod_mem (h : Model V θ K) (hA : A ∈ K) (hB : B ∈ K) : ZFSet.prod A B ∈ K := by
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ z ∈ ρ 0, ∃ x ∈ ρ 1, ∃ y ∈ ρ 2,
      z = ZFSet.pair x y) ∧ ∀ x ∈ ρ 1, ∀ y ∈ ρ 2, ZFSet.pair x y ∈ ρ 0) :=
    (PureDelta0.ball 0 (.bex 2 (.bex 4 (PureDelta0.isPair 1 0 2)))).and
      (.ball 1 (.ball 3 (PureDelta0.pair_mem 1 0 2)))
  refine h.of_unique (prod_mem_heredCardLtIn h.mem h.regular h.omega (h.hered hA) (h.hered hB))
    hR [A, B] (by simp [hA, hB]) ⟨A, hA⟩ fun P _ ↦ ⟨fun ⟨h₁, h₂⟩ ↦ ?_, ?_⟩
  · ext z
    rw [ZFSet.mem_prod]
    exact ⟨h₁ z, fun ⟨x, hx, y, hy, he⟩ ↦ he ▸ h₂ x hx y hy⟩
  · rintro rfl
    exact ⟨fun z hz ↦ ZFSet.mem_prod.mp hz, fun x hx y hy ↦ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩⟩

/-- Elements of the submodel which have the same members in the submodel are equal. -/
theorem eq_of_forall_mem_iff (h : Model V θ K) (hA : A ∈ K) (hB : B ∈ K)
    (hAB : ∀ x ∈ K, x ∈ A ↔ x ∈ B) : A = B := by
  have key {A B : ZFSet.{u}} (hA : A ∈ K) (hB : B ∈ K) (hAB : ∀ x ∈ K, x ∈ A → x ∈ B) :
      A ⊆ B := fun x hx ↦ by
    by_contra hn
    obtain ⟨y, hy, hyA, hyB⟩ := h.witness hA (P := fun x ↦ x ∉ B)
      (PureDelta0.mem 0 1).not [B] (by simpa using hB) (fun _ _ ↦ Iff.rfl) ⟨x, hx, hn⟩
    exact hyB (hAB y hy hyA)
  exact ZFSet.ext fun x ↦ ⟨fun hx ↦ key hA hB (fun y hy ↦ (hAB y hy).mp) hx,
    fun hx ↦ key hB hA (fun y hy ↦ (hAB y hy).mpr) hx⟩

end Model

open TransitiveModel in
/-- One parameter for finitely many: every submodel which contains it contains them. -/
theorem exists_parameter {xs : List ZFSet.{u}} (h : ∀ x ∈ xs, x ∈ V) :
    ∃ z ∈ V, ∀ θ N, Model V θ N → z ∈ N → ∀ x ∈ xs, x ∈ N := by
  induction xs with
  | nil => exact ⟨∅, empty_mem V, fun _ _ _ _ x hx ↦ (List.not_mem_nil hx).elim⟩
  | cons y ys ih =>
    obtain ⟨z, hz, hk⟩ := ih fun x hx ↦ h x (.tail _ hx)
    refine ⟨ZFSet.pair y z, pair_mem (h y (.head _)) hz, fun θ N hm hN x hx ↦ ?_⟩
    obtain ⟨h₁, h₂⟩ := hm.unpair hN
    rcases List.mem_cons.mp hx with rfl | hx
    exacts [h₁, hk θ N hm h₂ x hx]

end TopologyByExample.Forcing.PPointLimit
