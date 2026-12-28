/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Sets.Closeds
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Order.Fin.Tuple
import Mathlib.Data.Fin.Tuple.Sort

/-!
# An entangled set of reals under the continuum hypothesis

Under the continuum hypothesis there is a sequence `e` of `ω₁` distinct reals in the unit interval
with the following property. Given `ω₁` many injective tuples of indices of the same finite shape
and a choice of a direction for every place, there are `α < β` such that the `β`-th tuple of reals
is, at every place, on the prescribed side of the `α`-th tuple or equal to it.

The reals are chosen one after the other, each outside countably many nowhere dense sets: the
sections, at tuples of earlier reals, of the closed sets listed so far. Then every closed set with
empty interior in a finite power of the line contains only tuples having some index below a fixed
countable bound.

Sets with this property are called entangled; they were introduced by U. Abraham, M. Rubin and
S. Shelah, and S. Todorcevic, and the proof is the usual one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.EntangledSet

/-! ### Closed sets with empty interior in finite powers -/

/-- The tuples whose extensions by any point of `V` lie in `A`. -/
def slab {n : ℕ} (A : Set (Fin (n + 1) → ℝ)) (V : Set ℝ) : Set (Fin n → ℝ) :=
  {u | ∀ v ∈ V, (Fin.cons v u : Fin (n + 1) → ℝ) ∈ A}

/-- The section of a set at a tuple. -/
def slice {n : ℕ} (A : Set (Fin (n + 1) → ℝ)) (u : Fin n → ℝ) : Set ℝ :=
  {v | (Fin.cons v u : Fin (n + 1) → ℝ) ∈ A}

theorem isClosed_slab {n : ℕ} {A : Set (Fin (n + 1) → ℝ)} (hA : IsClosed A) (V : Set ℝ) :
    IsClosed (slab A V) := by
  have h : slab A V = ⋂ v ∈ V, (fun u : Fin n → ℝ ↦ (Fin.cons v u : Fin (n + 1) → ℝ)) ⁻¹' A := by
    ext u
    simp [slab]
  rw [h]
  exact isClosed_biInter fun v _ ↦
    hA.preimage (Continuous.finCons (A := fun _ ↦ ℝ) continuous_const continuous_id)

theorem isClosed_slice {n : ℕ} {A : Set (Fin (n + 1) → ℝ)} (hA : IsClosed A) (u : Fin n → ℝ) :
    IsClosed (slice A u) :=
  hA.preimage (Continuous.finCons (A := fun _ ↦ ℝ) continuous_id continuous_const)

theorem interior_slab {n : ℕ} {A : Set (Fin (n + 1) → ℝ)} (hA : interior A = ∅) {V : Set ℝ}
    (hV : IsOpen V) (hne : V.Nonempty) : interior (slab A V) = ∅ := by
  by_contra h
  obtain ⟨u, hu⟩ := ne_empty_iff_nonempty.1 h
  obtain ⟨v, hv⟩ := hne
  have hO : IsOpen {w : Fin (n + 1) → ℝ | w 0 ∈ V ∧ Fin.tail w ∈ interior (slab A V)} := by
    refine (hV.preimage (continuous_apply 0)).inter (isOpen_interior.preimage ?_)
    exact continuous_pi fun i ↦ continuous_apply (Fin.succ i)
  have hsub : {w : Fin (n + 1) → ℝ | w 0 ∈ V ∧ Fin.tail w ∈ interior (slab A V)} ⊆ A := by
    rintro w ⟨h₀, h₁⟩
    have := interior_subset h₁ (w 0) h₀
    rwa [Fin.cons_self_tail] at this
  have hmem : (Fin.cons v u : Fin (n + 1) → ℝ) ∈ interior A :=
    interior_maximal hsub hO ⟨by simpa using hv, by simpa using hu⟩
  simp [hA] at hmem

theorem exists_slab_of_interior_slice {n : ℕ} {A : Set (Fin (n + 1) → ℝ)} {u : Fin n → ℝ}
    (h : (interior (slice A u)).Nonempty) : ∃ V ∈ countableBasis ℝ, u ∈ slab A V := by
  obtain ⟨v, hv⟩ := h
  obtain ⟨V, hV, _, hsub⟩ :=
    (isBasis_countableBasis ℝ).exists_subset_of_mem_open hv isOpen_interior
  exact ⟨V, hV, fun w hw ↦ interior_subset (s := slice A u) (hsub hw)⟩

/-! ### Choosing the reals -/

/-- The closed subsets of the positive finite powers of the line. -/
abbrev ClosedSets : Type := Σ n : ℕ, Closeds (Fin (n + 1) → ℝ)

theorem mk_closeds_le (X : Type) [TopologicalSpace X] [SecondCountableTopology X] :
    #(Closeds X) ≤ 𝔠 := by
  let f : Closeds X → Set (countableBasis X) := fun F ↦ {V | (V : Set X) ⊆ (F : Set X)ᶜ}
  have hf : Function.Injective f := by
    intro F G h
    apply SetLike.coe_injective
    apply compl_injective
    have hF := (isBasis_countableBasis X).open_eq_sUnion' F.isClosed.isOpen_compl
    have hG := (isBasis_countableBasis X).open_eq_sUnion' G.isClosed.isOpen_compl
    rw [hF, hG]
    congr 1
    ext V
    constructor
    · rintro ⟨hV, hs⟩
      exact ⟨hV, (Set.ext_iff.1 h ⟨V, hV⟩).1 hs⟩
    · rintro ⟨hV, hs⟩
      exact ⟨hV, (Set.ext_iff.1 h ⟨V, hV⟩).2 hs⟩
  refine (mk_le_of_injective hf).trans ?_
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.2 (countable_countableBasis X))

theorem mk_closedSets_le : #ClosedSets ≤ 𝔠 := by
  rw [mk_sigma]
  refine (sum_le_sum _ (fun _ ↦ 𝔠) fun n ↦ mk_closeds_le _).trans ?_
  rw [sum_const, lift_id, lift_id, mk_nat]
  exact (aleph0_mul_continuum).le

theorem exists_real (ξ : OmegaOne) (𝒜 : OmegaOne → ClosedSets) (g : OmegaOne → ℝ) :
    ∃ x ∈ Ioo (0 : ℝ) 1, (∀ η < ξ, x ≠ g η) ∧
      ∀ η < ξ, ∀ s : Fin (𝒜 η).1 → OmegaOne, (∀ i, s i < ξ) →
        interior (slice ((𝒜 η).2 : Set (Fin ((𝒜 η).1 + 1) → ℝ)) (g ∘ s)) = ∅ →
          x ∉ slice ((𝒜 η).2 : Set (Fin ((𝒜 η).1 + 1) → ℝ)) (g ∘ s) := by
  have hc : Countable (Iio ξ) := (OmegaOne.countable_Iio ξ).to_subtype
  let I := (Iio ξ) ⊕ {p : Σ η : Iio ξ, (Fin (𝒜 η).1 → Iio ξ) //
    interior (slice ((𝒜 p.1).2 : Set (Fin ((𝒜 p.1).1 + 1) → ℝ))
      (g ∘ fun i ↦ (p.2 i : OmegaOne))) = ∅}
  let F : I → Set ℝ := Sum.elim (fun η ↦ {g η})
    (fun p ↦ slice ((𝒜 p.val.1).2 : Set (Fin ((𝒜 p.val.1).1 + 1) → ℝ))
      (g ∘ fun i ↦ (p.val.2 i : OmegaOne)))
  have hF : Dense (⋂ i, (F i)ᶜ) := by
    refine dense_iInter_of_isOpen (fun i ↦ ?_) fun i ↦ ?_
    · rcases i with η | p
      · exact isClosed_singleton.isOpen_compl
      · exact (isClosed_slice (𝒜 p.val.1).2.isClosed _).isOpen_compl
    · rcases i with η | p
      · exact interior_eq_empty_iff_dense_compl.1 (interior_singleton _)
      · exact interior_eq_empty_iff_dense_compl.1 p.property
  obtain ⟨x, hx, hxF⟩ := hF.inter_open_nonempty (Ioo 0 1) isOpen_Ioo
    ⟨1 / 2, by norm_num, by norm_num⟩
  rw [mem_iInter] at hxF
  refine ⟨x, hx, fun η hη ↦ hxF (Sum.inl ⟨η, hη⟩), fun η hη s hs hi ↦ ?_⟩
  exact hxF (Sum.inr ⟨⟨⟨η, hη⟩, fun i ↦ ⟨s i, hs i⟩⟩, hi⟩)

theorem exists_sequence (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ (e : OmegaOne → ℝ) (𝒜 : OmegaOne → ClosedSets), Function.Surjective 𝒜 ∧
      Function.Injective e ∧ (∀ ξ, e ξ ∈ Ioo (0 : ℝ) 1) ∧
      ∀ ξ, ∀ η < ξ, ∀ s : Fin (𝒜 η).1 → OmegaOne, (∀ i, s i < ξ) →
        interior (slice ((𝒜 η).2 : Set (Fin ((𝒜 η).1 + 1) → ℝ)) (e ∘ s)) = ∅ →
          e ξ ∉ slice ((𝒜 η).2 : Set (Fin ((𝒜 η).1 + 1) → ℝ)) (e ∘ s) := by
  classical
  have hO : #OmegaOne = ℵ₁ := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have hne : Nonempty ClosedSets := ⟨⟨0, ⊥⟩⟩
  obtain ⟨𝒜, h𝒜⟩ : ∃ 𝒜 : OmegaOne → ClosedSets, Function.Surjective 𝒜 := by
    have hle : #ClosedSets ≤ #OmegaOne := by rw [hO, ← hCH]; exact mk_closedSets_le
    obtain ⟨f⟩ := hle
    exact ⟨Function.invFun f, Function.invFun_surjective f.injective⟩
  let ext (ξ : OmegaOne) (g : ∀ η, η < ξ → ℝ) : OmegaOne → ℝ :=
    fun η ↦ if h : η < ξ then g η h else 0
  let e : OmegaOne → ℝ := WellFoundedLT.fix fun ξ g ↦ (exists_real ξ 𝒜 (ext ξ g)).choose
  have he (ξ : OmegaOne) : e ξ = (exists_real ξ 𝒜 (ext ξ fun η _ ↦ e η)).choose :=
    WellFoundedLT.fix_eq _ ξ
  have hs (ξ : OmegaOne) := (exists_real ξ 𝒜 (ext ξ fun η _ ↦ e η)).choose_spec
  simp only [← he] at hs
  have hext {ξ η : OmegaOne} (h : η < ξ) : ext ξ (fun η _ ↦ e η) η = e η := by simp [ext, h]
  have hlt {ξ η : OmegaOne} (h : η < ξ) : e ξ ≠ e η := by
    have := (hs ξ).2.1 η h
    rwa [hext h] at this
  refine ⟨e, 𝒜, h𝒜, fun ξ η h ↦ ?_, fun ξ ↦ (hs ξ).1, fun ξ η hη s hsξ hi ↦ ?_⟩
  · by_contra hne'
    rcases lt_or_gt_of_ne hne' with hl | hl
    · exact hlt hl h.symm
    · exact hlt hl h
  · have hc : (ext ξ fun η _ ↦ e η) ∘ s = e ∘ s := funext fun i ↦ hext (hsξ i)
    have := (hs ξ).2.2 η hη s hsξ
    rw [hc] at this
    exact this hi

/-! ### Tuples of large index avoid closed sets with empty interior -/

section

variable {e : OmegaOne → ℝ} {𝒜 : OmegaOne → ClosedSets} (h𝒜 : Function.Surjective 𝒜)
  (he : ∀ ξ, ∀ η < ξ, ∀ s : Fin (𝒜 η).1 → OmegaOne, (∀ i, s i < ξ) →
    interior (slice ((𝒜 η).2 : Set (Fin ((𝒜 η).1 + 1) → ℝ)) (e ∘ s)) = ∅ →
      e ξ ∉ slice ((𝒜 η).2 : Set (Fin ((𝒜 η).1 + 1) → ℝ)) (e ∘ s))
include h𝒜 he

theorem exists_bound_fin (n : ℕ) : ∀ A : Set (Fin n → ℝ), IsClosed A → interior A = ∅ →
    ∃ ξ : OmegaOne, ∀ s : Fin n → OmegaOne, StrictAnti s → (∀ i, ξ ≤ s i) → e ∘ s ∉ A := by
  induction n with
  | zero =>
    intro A _ hi
    refine ⟨⊥, fun s _ _ hs ↦ ?_⟩
    have hA : A = Set.univ := eq_univ_of_forall fun x ↦ Subsingleton.elim (e ∘ s) x ▸ hs
    rw [hA, interior_univ] at hi
    exact (hi ▸ Set.mem_univ (e ∘ s) : e ∘ s ∈ (∅ : Set (Fin 0 → ℝ)))
  | succ n ih =>
    intro A hA hi
    have hV (V : countableBasis ℝ) : ∃ ξ : OmegaOne, ∀ s : Fin n → OmegaOne, StrictAnti s →
        (∀ i, ξ ≤ s i) → e ∘ s ∉ slab A V :=
      ih _ (isClosed_slab hA V) (interior_slab hi (isOpen_of_mem_countableBasis V.property)
        (nonempty_of_mem_countableBasis V.property))
    choose ξ hξ using hV
    obtain ⟨η, hη⟩ := h𝒜 ⟨n, ⟨A, hA⟩⟩
    have : Countable (countableBasis ℝ) := (countable_countableBasis ℝ).to_subtype
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range ξ)
    obtain ⟨c, hc⟩ := exists_gt (max b η)
    refine ⟨c, fun s hs hsc hmem ↦ ?_⟩
    let r : Fin n → OmegaOne := fun i ↦ s i.succ
    have hsr : e ∘ s = (Fin.cons (e (s 0)) (e ∘ r) : Fin (n + 1) → ℝ) := by
      funext i
      refine Fin.cases rfl (fun j ↦ rfl) i
    have hsec : interior (slice A (e ∘ r)) = ∅ := by
      by_contra hne
      obtain ⟨V, hVB, hVA⟩ := exists_slab_of_interior_slice (ne_empty_iff_nonempty.1 hne)
      refine hξ ⟨V, hVB⟩ r (fun i j hij ↦ hs (Fin.succ_lt_succ_iff.2 hij)) (fun i ↦ ?_) hVA
      exact ((hb (mem_range_self _)).trans (le_max_left b η)).trans (hc.le.trans (hsc _))
    have hη' : η < s 0 := lt_of_le_of_lt (le_max_right b η) (hc.trans_le (hsc 0))
    have key := he (s 0) η hη'
    rw [hη] at key
    exact key r (fun i ↦ hs (Fin.succ_pos i)) hsec (by rw [hsr] at hmem; exact hmem)

theorem exists_bound {J : Type} [Finite J] {A : Set (J → ℝ)} (hA : IsClosed A)
    (hi : interior A = ∅) :
    ∃ ξ : OmegaOne, ∀ s : J → OmegaOne, Function.Injective s → (∀ i, ξ ≤ s i) → e ∘ s ∉ A := by
  classical
  have := Fintype.ofFinite J
  let n := Fintype.card J
  have hσ (σ : Fin n ≃ J) : ∃ ξ : OmegaOne, ∀ s : Fin n → OmegaOne, StrictAnti s →
      (∀ i, ξ ≤ s i) → e ∘ s ∉ (fun w : Fin n → ℝ ↦ w ∘ σ.symm) ⁻¹' A := by
    let H : (Fin n → ℝ) ≃ₜ (J → ℝ) := Homeomorph.piCongrLeft (Y := fun _ ↦ ℝ) σ
    have hH : (fun w : Fin n → ℝ ↦ w ∘ σ.symm) = H := by
      funext w j
      obtain ⟨i, rfl⟩ := σ.surjective j
      change w (σ.symm (σ i)) = Equiv.piCongrLeft (fun _ ↦ ℝ) σ w (σ i)
      rw [Equiv.piCongrLeft_apply_apply, σ.symm_apply_apply]
    refine exists_bound_fin h𝒜 he n _ (hA.preimage ?_) ?_
    · exact hH ▸ H.continuous
    · rw [hH, ← H.preimage_interior, hi, preimage_empty]
  choose ξ hξ using hσ
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range ξ)
  refine ⟨b, fun s hs hsb hmem ↦ ?_⟩
  let σ₀ : Fin n ≃ J := (Fintype.equivFin J).symm
  let f : Fin n → OmegaOneᵒᵈ := fun i ↦ OrderDual.toDual (s (σ₀ i))
  let σ : Fin n ≃ J := (Tuple.sort f).trans σ₀
  have hanti : StrictAnti (s ∘ σ) := by
    have hm : Monotone (f ∘ Tuple.sort f) := Tuple.monotone_sort f
    have ha : Antitone (s ∘ σ) := fun i j hij ↦ hm hij
    exact ha.strictAnti_of_injective (hs.comp σ.injective)
  refine hξ σ (s ∘ σ) hanti (fun i ↦ (hb (mem_range_self σ)).trans (hsb _)) ?_
  have : (e ∘ s ∘ σ) ∘ σ.symm = e ∘ s := by
    funext j
    simp
  change (e ∘ s ∘ σ) ∘ σ.symm ∈ A
  rwa [this]

end

/-! ### The entangledness property -/

/-- Uncountably many finite tuples can be thinned out to uncountably many that agree on a set of
places and take every value only countably often at every other place. -/
theorem exists_thin {ι J Ω : Type} [Finite J] {A : Set ι} (hA : ¬A.Countable) (g : ι → J → Ω) :
    ∃ (R : Set J) (B : Set ι), B ⊆ A ∧ ¬B.Countable ∧ (∀ α ∈ B, ∀ β ∈ B, ∀ i ∈ R, g α i = g β i) ∧
      ∀ i ∉ R, ∀ x, {α ∈ B | g α i = x}.Countable := by
  let P : Set (Set J) := {R | ∃ B ⊆ A, ¬B.Countable ∧ ∀ α ∈ B, ∀ β ∈ B, ∀ i ∈ R, g α i = g β i}
  have hP : P.Nonempty := ⟨∅, A, Subset.rfl, hA, fun _ _ _ _ _ h ↦ h.elim⟩
  obtain ⟨R, hR⟩ := (toFinite P).exists_maximal hP
  obtain ⟨B, hBA, hB, hBR⟩ := hR.prop
  refine ⟨R, B, hBA, hB, hBR, fun i hi x ↦ ?_⟩
  by_contra hc
  have hmem : insert i R ∈ P := by
    refine ⟨{α ∈ B | g α i = x}, fun α hα ↦ hBA hα.1, hc, fun α hα β hβ j hj ↦ ?_⟩
    rcases mem_insert_iff.1 hj with rfl | hj
    · exact hα.2.trans hβ.2.symm
    · exact hBR α hα.1 β hβ.1 j hj
  exact hi (hR.le_of_ge hmem (subset_insert i R) (mem_insert i R))

/-- Under the continuum hypothesis there is an entangled sequence of reals of length `ω₁`. -/
theorem exists_entangled (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ e : OmegaOne → ℝ, Function.Injective e ∧ (∀ ξ, e ξ ∈ Ioo (0 : ℝ) 1) ∧
      ∀ (J : Type) [Finite J] (t : J → Prop) (A : Set OmegaOne) (g : OmegaOne → J → OmegaOne),
        ¬A.Countable → (∀ α ∈ A, Function.Injective (g α)) →
          ∃ α ∈ A, ∃ β ∈ A, α < β ∧ ∀ i, (t i → e (g β i) ≤ e (g α i)) ∧
            (¬t i → e (g α i) ≤ e (g β i)) := by
  classical
  obtain ⟨e, 𝒜, h𝒜, hinj, hmem, he⟩ := exists_sequence hCH
  refine ⟨e, hinj, hmem, fun J _ t A g hA hg ↦ ?_⟩
  obtain ⟨R, B, hBA, hB, hBR, hthin⟩ := exists_thin hA g
  let h : OmegaOne → (↥Rᶜ → ℝ) := fun α i ↦ e (g α i)
  obtain ⟨D, hDB, hDc, hD⟩ : ∃ D ⊆ B, D.Countable ∧ h '' B ⊆ closure (h '' D) := by
    obtain ⟨S, hSc, hS⟩ := exists_countable_dense ↥(h '' B)
    choose p hpB hp using fun y : ↥(h '' B) ↦ y.property
    refine ⟨p '' S, ?_, hSc.image p, fun y hy ↦ ?_⟩
    · rintro _ ⟨y, _, rfl⟩
      exact hpB y
    · have hy' : (⟨y, hy⟩ : ↥(h '' B)) ∈ closure S := hS _
      rw [closure_subtype] at hy'
      refine closure_mono ?_ hy'
      rintro _ ⟨z, hz, rfl⟩
      exact ⟨p z, mem_image_of_mem p hz, hp z⟩
  obtain ⟨ξ, hξ⟩ := exists_bound h𝒜 he (A := frontier (closure (h '' D))) isClosed_frontier
    (interior_frontier isClosed_closure)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hDc
  have hsmall : (Iic b ∪ ⋃ i : ↥Rᶜ, ⋃ x : Iio ξ, {α ∈ B | g α i = x}).Countable := by
    have : Countable (Iio ξ) := (OmegaOne.countable_Iio ξ).to_subtype
    exact (OmegaOne.countable_Iic b).union
      (countable_iUnion fun i ↦ countable_iUnion fun x ↦ hthin i i.property x)
  obtain ⟨β, hβB, hβ⟩ : ∃ β ∈ B, β ∉ Iic b ∪ ⋃ i : ↥Rᶜ, ⋃ x : Iio ξ, {α ∈ B | g α i = x} := by
    by_contra! hc
    exact hB (hsmall.mono hc)
  rw [mem_union, not_or] at hβ
  have hβξ (i : ↥Rᶜ) : ξ ≤ g β i := by
    by_contra hlt
    exact hβ.2 (mem_iUnion.2 ⟨i, mem_iUnion.2 ⟨⟨g β i, not_le.1 hlt⟩, hβB, rfl⟩⟩)
  have hnot : h β ∉ frontier (closure (h '' D)) :=
    hξ (fun i ↦ g β i) (fun i j hij ↦ Subtype.ext (hg β (hBA hβB) hij)) hβξ
  have hint : h β ∈ interior (closure (h '' D)) := by
    by_contra hn
    exact hnot ⟨subset_closure (hD (mem_image_of_mem h hβB)), hn⟩
  have := Fintype.ofFinite ↥Rᶜ
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 isOpen_interior _ hint
  let O : Set (↥Rᶜ → ℝ) := Metric.ball (h β) r ∩
    {u | ∀ i : ↥Rᶜ, (t i → h β i < u i) ∧ (¬t i → u i < h β i)}
  have hO : IsOpen O := by
    refine Metric.isOpen_ball.inter ?_
    have hset : {u : ↥Rᶜ → ℝ | ∀ i : ↥Rᶜ, (t i → h β i < u i) ∧ (¬t i → u i < h β i)} =
        ⋂ i : ↥Rᶜ, {u | (t i → h β i < u i) ∧ (¬t i → u i < h β i)} := by
      ext u
      simp
    rw [hset]
    refine isOpen_iInter_of_finite fun i ↦ ?_
    by_cases hi : t i
    · simpa [hi] using isOpen_lt continuous_const (continuous_apply i)
    · simpa [hi] using isOpen_lt (continuous_apply i) continuous_const
  let u : ↥Rᶜ → ℝ := fun i ↦ if t i then h β i + r / 2 else h β i - r / 2
  have huO : u ∈ O := by
    refine ⟨?_, fun i ↦ ⟨fun hi ↦ ?_, fun hi ↦ ?_⟩⟩
    · rw [Metric.mem_ball]
      refine lt_of_le_of_lt ((dist_pi_le_iff (half_pos hr).le).2 fun i ↦ ?_) (half_lt_self hr)
      by_cases hi : t i
      · simp [u, hi, Real.dist_eq, abs_of_pos (half_pos hr)]
      · simp [u, hi, Real.dist_eq, abs_of_pos (half_pos hr)]
    · simp only [u, hi, ite_true]
      linarith
    · simp only [u, hi, ite_false]
      linarith
  obtain ⟨_, hzO, α, hαD, rfl⟩ :=
    mem_closure_iff.1 (interior_subset (hball huO.1)) O hO huO
  refine ⟨α, hBA (hDB hαD), β, hBA hβB, lt_of_le_of_lt (hb hαD) (not_le.1 hβ.1), fun i ↦ ?_⟩
  by_cases hi : i ∈ R
  · rw [hBR α (hDB hαD) β hβB i hi]
    exact ⟨fun _ ↦ le_rfl, fun _ ↦ le_rfl⟩
  · exact ⟨fun ht ↦ ((hzO.2 ⟨i, hi⟩).1 ht).le, fun ht ↦ ((hzO.2 ⟨i, hi⟩).2 ht).le⟩

end TopologyByExample.OpenProblems.Resolved.EntangledSet
