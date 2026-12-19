/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.PuncturedPlane
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.GroupTheory.Perm.ViaEmbedding

/-!
# Homeomorphism-group values of three library spaces

* The cofinite topology on an infinite set: every permutation is a homeomorphism, so the
  homeomorphism group is not torsion. On an uncountable set it is countable dense homogeneous:
  the countable dense sets are the countably infinite sets, and a permutation carries any one of
  them onto any other, their complements having the cardinality of the whole set.
* The ultrafilter topology on `ℕ` (open sets: the members of an ultrafilter, and `∅`): every
  permutation fixing each point of a member of the ultrafilter is a homeomorphism. One of the even
  and the odd numbers is such a member, and the permutations of the other (infinite) half give an
  uncountable, non-torsion homeomorphism group.
* The integer-punctured plane: the translation by `(1, 0)` is a fixed-point-free
  autohomeomorphism, and the space is not compact (it is not closed in the plane).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample

/-- An infinite type has a permutation with no positive iterate equal to the identity. -/
theorem exists_perm_iterate_ne_id (X : Type*) [Infinite X] :
    ∃ σ : Equiv.Perm X, ∀ n, 0 < n → (σ : X → X)^[n] ≠ id := by
  let ι : ℤ ↪ X := Equiv.intEquivNat.toEmbedding.trans (Infinite.natEmbedding X)
  let σ : Equiv.Perm X := (Equiv.addRight (1 : ℤ)).viaEmbedding ι
  have key : ∀ n : ℕ, (σ : X → X)^[n] (ι 0) = ι n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [iterate_succ_apply', ih, Equiv.Perm.viaEmbedding_apply]
      push_cast
      rfl
  refine ⟨σ, fun n hn h ↦ ?_⟩
  have := key n
  rw [h, id] at this
  have := ι.injective this
  omega

namespace CofiniteTopology

variable {X : Type*}

/-- Every permutation of a set is a homeomorphism of its cofinite topology. -/
def homeomorphOfPerm (σ : Equiv.Perm (_root_.CofiniteTopology X)) :
    _root_.CofiniteTopology X ≃ₜ _root_.CofiniteTopology X where
  toEquiv := σ
  continuous_toFun := continuous_of_injective (X := X) σ.injective
  continuous_invFun := continuous_of_injective (X := X) σ.symm.injective

/-- The cofinite topology on an infinite set does not have a torsion homeomorphism group. -/
theorem not_torsionHomeomorphismGroup [Infinite X] :
    ¬TorsionHomeomorphismGroup (_root_.CofiniteTopology X) := fun ⟨h⟩ ↦ by
  have : Infinite (_root_.CofiniteTopology X) :=
    Infinite.of_injective _ (_root_.CofiniteTopology.of (X := X)).injective
  obtain ⟨σ, hσ⟩ := exists_perm_iterate_ne_id (_root_.CofiniteTopology X)
  obtain ⟨n, hn, hid⟩ := h (homeomorphOfPerm σ)
  exact hσ n hn hid

/-- In the cofinite topology on an infinite set, a dense set is infinite. -/
theorem infinite_of_dense [Infinite X] {D : Set (_root_.CofiniteTopology X)} (hD : Dense D) :
    D.Infinite := fun hfin ↦ by
  have hcl : closure D = D := (_root_.CofiniteTopology.isClosed_iff.2 (Or.inr hfin)).closure_eq
  rw [hD.closure_eq] at hcl
  exact infinite_univ (hcl ▸ hfin)

/-- The cofinite topology on an uncountable set is countable dense homogeneous. -/
theorem countableDenseHomogeneousSpace [Uncountable X] :
    CountableDenseHomogeneousSpace (_root_.CofiniteTopology X) := by
  classical
  have : Uncountable (_root_.CofiniteTopology X) :=
    (_root_.CofiniteTopology.of (X := X)).injective.uncountable
  have : Infinite (_root_.CofiniteTopology X) := inferInstance
  refine ⟨fun D₁ D₂ hc₁ hd₁ hc₂ hd₂ ↦ ?_⟩
  have hlt : ∀ D : Set (_root_.CofiniteTopology X), D.Countable →
      #D < #(_root_.CofiniteTopology X) :=
    fun D hD ↦ (mk_le_aleph0_iff.2 hD.to_subtype).trans_lt (aleph0_lt_mk_iff.2 ‹_›)
  have : Infinite D₁ := (infinite_of_dense hd₁).to_subtype
  have : Infinite D₂ := (infinite_of_dense hd₂).to_subtype
  have : Countable D₁ := hc₁.to_subtype
  have : Countable D₂ := hc₂.to_subtype
  obtain ⟨e⟩ : Nonempty (D₁ ≃ D₂) := nonempty_equiv_of_countable
  have hcompl :
      #(D₁ᶜ : Set (_root_.CofiniteTopology X)) = #(D₂ᶜ : Set (_root_.CofiniteTopology X)) :=
    (mk_compl_of_infinite _ (hlt D₁ hc₁)).trans (mk_compl_of_infinite _ (hlt D₂ hc₂)).symm
  obtain ⟨f⟩ := Cardinal.eq.1 hcompl
  let σ : Equiv.Perm (_root_.CofiniteTopology X) :=
    Equiv.subtypeCongr (p := (· ∈ D₁)) (q := (· ∈ D₂)) e f
  have hσ : ∀ (x) (hx : x ∈ D₁), σ x = e ⟨x, hx⟩ := fun x hx ↦ by
    simp [σ, Equiv.subtypeCongr, hx]
  refine ⟨homeomorphOfPerm σ, Subset.antisymm ?_ fun y hy ↦ ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    change σ x ∈ D₂
    rw [hσ x hx]
    exact (e ⟨x, hx⟩).property
  · refine ⟨e.symm ⟨y, hy⟩, (e.symm ⟨y, hy⟩).property, ?_⟩
    change σ _ = y
    rw [hσ _ (e.symm ⟨y, hy⟩).property]
    simp

end CofiniteTopology

/-! ### The ultrafilter topology -/

namespace UltrafilterTopology

variable {F : Ultrafilter ℕ}

/-- A map fixing every point of a member of the ultrafilter is continuous. -/
theorem continuous_of_eqOn {σ : UltrafilterTopology F → UltrafilterTopology F}
    {A : Set (UltrafilterTopology F)} (hA : A ∈ filter F) (hfix : ∀ x ∈ A, σ x = x) :
    Continuous σ := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff.2 ?_
  rcases isOpen_iff.1 hU with hU | rfl
  · refine Or.inl (Filter.mem_of_superset (Filter.inter_mem hU hA) fun x hx ↦ ?_)
    rw [mem_preimage, hfix x hx.2]
    exact hx.1
  · exact Or.inr (preimage_empty)

/-- A permutation fixing every point of a member of the ultrafilter, as a homeomorphism. -/
def homeomorphOfPerm (σ : Equiv.Perm (UltrafilterTopology F)) {A : Set (UltrafilterTopology F)}
    (hA : A ∈ filter F) (hfix : ∀ x ∈ A, σ x = x) :
    UltrafilterTopology F ≃ₜ UltrafilterTopology F where
  toEquiv := σ
  continuous_toFun := continuous_of_eqOn hA hfix
  continuous_invFun := continuous_of_eqOn hA fun x hx ↦ by
    change σ.symm x = x
    rw [Equiv.symm_apply_eq]
    exact (hfix x hx).symm

/-- Some infinite set has its complement in the ultrafilter. -/
theorem exists_infinite_compl_mem :
    ∃ Z : Set (UltrafilterTopology F), Z.Infinite ∧ Zᶜ ∈ filter F := by
  let E : Set (UltrafilterTopology F) := equivNat F ⁻¹' {n | Even n}
  have hE : E.Infinite := infinite_of_injective_forall_mem (f := fun n ↦ (equivNat F).symm (2 * n))
    (fun a b h ↦ by simpa using h) fun n ↦ by simp [E]
  have hO : Eᶜ.Infinite :=
    infinite_of_injective_forall_mem (f := fun n ↦ (equivNat F).symm (2 * n + 1))
      (fun a b h ↦ by simpa using h) fun n ↦ by simp [E]
  rcases Ultrafilter.mem_or_compl_mem (filter F) E with h | h
  · exact ⟨Eᶜ, hO, by rwa [compl_compl]⟩
  · exact ⟨E, hE, h⟩

/-- The ultrafilter topology does not have a torsion homeomorphism group. -/
theorem not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup (UltrafilterTopology F) :=
  fun ⟨h⟩ ↦ by
  classical
  obtain ⟨Z, hZ, hZc⟩ := exists_infinite_compl_mem (F := F)
  have : Infinite Z := hZ.to_subtype
  obtain ⟨σ, hσ⟩ := exists_perm_iterate_ne_id Z
  let τ : Equiv.Perm (UltrafilterTopology F) := Equiv.Perm.ofSubtype σ
  have hfix : ∀ x ∈ Zᶜ, τ x = x := fun x hx ↦ Equiv.Perm.ofSubtype_apply_of_not_mem σ hx
  obtain ⟨n, hn, hid⟩ := h (homeomorphOfPerm τ hZc hfix)
  have key : ∀ (k : ℕ) (z : Z), (τ : _ → _)^[k] z = ((σ : Z → Z)^[k] z : Z) := by
    intro k
    induction k with
    | zero => intro z; rfl
    | succ k ih =>
      intro z
      rw [iterate_succ_apply', ih, iterate_succ_apply']
      exact Equiv.Perm.ofSubtype_apply_coe σ _
  refine hσ n hn (funext fun z ↦ Subtype.ext ?_)
  rw [← key]
  exact congrFun hid z

/-- The ultrafilter topology does not have a countable homeomorphism group. -/
theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup (UltrafilterTopology F) :=
  fun ⟨h⟩ ↦ by
  classical
  obtain ⟨Z, hZ, hZc⟩ := exists_infinite_compl_mem (F := F)
  have : Infinite Z := hZ.to_subtype
  let Φ : Equiv.Perm Z → (UltrafilterTopology F ≃ₜ UltrafilterTopology F) := fun σ ↦
    homeomorphOfPerm (Equiv.Perm.ofSubtype σ) hZc
      fun x hx ↦ Equiv.Perm.ofSubtype_apply_of_not_mem σ hx
  have hΦ : Function.Injective Φ := fun σ τ hστ ↦ Equiv.Perm.ofSubtype_injective
    (Equiv.ext fun x ↦ congrArg (fun g : UltrafilterTopology F ≃ₜ UltrafilterTopology F ↦ g x) hστ)
  have hc : Countable (Equiv.Perm Z) := hΦ.countable
  have hle : #(Equiv.Perm Z) ≤ ℵ₀ := mk_le_aleph0
  rw [mk_perm_eq_two_power, mk_eq_aleph0] at hle
  exact (cantor ℵ₀).not_ge hle

end UltrafilterTopology

/-! ### The integer-punctured plane -/

namespace IntegerPuncturedPlane

theorem add_one_mem {z : ℝ × ℝ} (hz : z ∈ region) : (z.1 + 1, z.2) ∈ region := by
  rcases hz with h | ⟨n, h1, h2⟩
  · exact Or.inl h
  · exact Or.inr ⟨n + 1, by push_cast; linarith, by push_cast; linarith⟩

theorem sub_one_mem {z : ℝ × ℝ} (hz : z ∈ region) : (z.1 - 1, z.2) ∈ region := by
  rcases hz with h | ⟨n, h1, h2⟩
  · exact Or.inl h
  · exact Or.inr ⟨n - 1, by push_cast; linarith, by push_cast; linarith⟩

/-- The translation by `(1, 0)` of the integer-punctured plane. -/
def shift : Space ≃ₜ Space where
  toFun z := ⟨(z.val.1 + 1, z.val.2), add_one_mem z.property⟩
  invFun z := ⟨(z.val.1 - 1, z.val.2), sub_one_mem z.property⟩
  left_inv z := by ext <;> simp
  right_inv z := by ext <;> simp
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- The integer-punctured plane does not have the homeomorphism fixed-point property. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty Space :=
  fun ⟨h⟩ ↦ by
  obtain ⟨z, hz⟩ := h shift
  have := congrArg (fun w : Space ↦ w.val.1) hz
  simp only [shift, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk] at this
  linarith

/-- The origin is not in the integer-punctured plane. -/
theorem zero_notMem_region : ((0 : ℝ), (0 : ℝ)) ∉ region := by
  rintro (h | ⟨n, h1, h2⟩)
  · exact h rfl
  · have h1' : (n : ℝ) < 0 := h1
    have h2' : (0 : ℝ) < n + 1 := h2
    have h3 : n < 0 := by exact_mod_cast h1'
    have h4 : (0 : ℤ) < n + 1 := by exact_mod_cast h2'
    omega

/-- The integer-punctured plane is not compact. -/
theorem not_compactSpace : ¬CompactSpace Space := fun hc ↦ by
  have hcl : IsClosed region := (isCompact_iff_compactSpace.2 hc).isClosed
  refine zero_notMem_region (hcl.mem_of_tendsto (f := fun k : ℕ ↦ ((0 : ℝ), 1 / ((k : ℝ) + 1)))
    (tendsto_const_nhds.prodMk_nhds tendsto_one_div_add_atTop_nhds_zero_nat)
    (Eventually.of_forall fun k ↦ Or.inl ?_))
  positivity

end IntegerPuncturedPlane

end TopologyByExample
