/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Sequences
public import Mathlib.Order.WithBot
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A homogeneous Noetherian space that is not sequential

The points are the finite sets of indices in `ω₁ + 1`, realised as `WithTop OmegaOne`. For a
level `β` and a point `x`, let `C β x` be the set of points that agree with `x` at every index
above `β`. A set `U` is open when every `y ∈ U` lies outside some finite union `F` of sets
`C α x` with `α < ω₁` such that `U` contains the complement of `F`.

* Symmetric difference with a fixed finite set maps each `C α x` onto another such set, so it is a
  homeomorphism; these maps act transitively and the space is homogeneous.
* Every subset of a class `C β x` is compact, by well-founded induction on `β`: in an open cover
  of `t ⊆ C β x`, one member contains the complement of a finite union of classes, none of which
  of level at least `β` meets `t`; the classes of lower level meet `t` in compact sets. Since the
  whole space is `C ⊤ x`, every subset is compact, which says the space is Noetherian.
* The points not containing the top index form a set `A` that is not closed: a finite union of
  classes of levels below some countable `β` contains at most finitely many of the singletons
  `{γ}` with `γ > β`. But `A` is sequentially closed: the points of a sequence in `A` involve
  only countably many indices, all below some countable `β`, so the sequence lies in the closed
  set `C β ∅ ⊆ A`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open scoped symmDiff

namespace TopologyByExample.OmegaOneSuccFinsetCosets

/-- Finite sets of indices in `ω₁ + 1`. -/
def Space : Type := Finset (WithTop OmegaOne)

/-- The finite set of indices of a point. -/
def toFinset : Space → Finset (WithTop OmegaOne) := id

/-- The point with a given finite set of indices. -/
def ofFinset : Finset (WithTop OmegaOne) → Space := id

/-- The indices of the point with given indices. -/
@[simp] theorem toFinset_ofFinset (s : Finset (WithTop OmegaOne)) : toFinset (ofFinset s) = s :=
  rfl

/-- The points agreeing with `x` at every index above `β`. -/
def C (β : WithTop OmegaOne) (x : Space) : Set Space :=
  {y | ∀ i, β < i → (i ∈ toFinset y ↔ i ∈ toFinset x)}

/-- The finite union of the classes indexed by `s`. -/
def F (s : Finset (OmegaOne × Space)) : Set Space := ⋃ p ∈ s, C (p.1 : WithTop OmegaOne) p.2

/-- The union of two finite unions of classes. -/
theorem F_union [DecidableEq (OmegaOne × Space)] (s₁ s₂ : Finset (OmegaOne × Space)) :
    F (s₁ ∪ s₂) = F s₁ ∪ F s₂ :=
  Finset.set_biUnion_union _ _ _

/-- The topology: `U` is open when each of its points has a neighbourhood that is the complement
of a finite union of classes. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ y ∈ U, ∃ s, y ∉ F s ∧ (F s)ᶜ ⊆ U
  isOpen_univ _ _ := ⟨∅, by simp [F], subset_univ _⟩
  isOpen_inter U V hU hV y hy := by
    classical
    obtain ⟨s₁, hy₁, h₁⟩ := hU y hy.1
    obtain ⟨s₂, hy₂, h₂⟩ := hV y hy.2
    refine ⟨s₁ ∪ s₂, by rw [F_union]; exact fun h ↦ h.elim hy₁ hy₂, ?_⟩
    rw [F_union, compl_union]
    exact subset_inter (inter_subset_left.trans h₁) (inter_subset_right.trans h₂)
  isOpen_sUnion S hS := by
    rintro y ⟨U, hUS, hyU⟩
    obtain ⟨s, hys, hs⟩ := hS U hUS y hyU
    exact ⟨s, hys, hs.trans (subset_sUnion_of_mem hUS)⟩

/-- The open sets of `Space`. -/
theorem isOpen_iff {U : Set Space} : IsOpen U ↔ ∀ y ∈ U, ∃ s, y ∉ F s ∧ (F s)ᶜ ⊆ U := by
  rfl

/-- Every class of countable level is closed. -/
theorem isClosed_C (α : OmegaOne) (x : Space) : IsClosed (C (α : WithTop OmegaOne) x) := by
  classical
  refine ⟨isOpen_iff.2 fun y hy ↦ ⟨{(α, x)}, by simpa [F] using hy, ?_⟩⟩
  simp [F]

/-- Every subset of a class is compact. -/
theorem isCompact_of_subset_C (β : WithTop OmegaOne) :
    ∀ (x : Space) (t : Set Space), t ⊆ C β x → IsCompact t := by
  induction β using WellFoundedLT.induction with
  | _ β IH =>
  intro x t ht
  refine isCompact_of_finite_subcover fun U hU hcov ↦ ?_
  rcases t.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
  · exact ⟨∅, empty_subset _⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov hy)
  obtain ⟨s, hys, hsU⟩ := isOpen_iff.1 (hU i₀) y hi₀
  have hK : IsCompact (⋃ p ∈ s, t ∩ C (p.1 : WithTop OmegaOne) p.2) := by
    refine s.isCompact_biUnion fun p hp ↦ ?_
    by_cases hlt : (p.1 : WithTop OmegaOne) < β
    · exact IH _ hlt p.2 _ inter_subset_right
    · have hempty : t ∩ C (p.1 : WithTop OmegaOne) p.2 = ∅ := by
        refine eq_empty_of_forall_notMem fun w ⟨hwt, hwC⟩ ↦ hys ?_
        refine mem_biUnion hp fun i hi ↦ ?_
        have hβi : β < i := lt_of_le_of_lt (not_lt.1 hlt) hi
        rw [ht hy i hβi, ← ht hwt i hβi]
        exact hwC i hi
      rw [hempty]
      exact isCompact_empty
  obtain ⟨r, hr⟩ := hK.elim_finite_subcover U hU fun z hz ↦ by
    obtain ⟨p, -, hzp⟩ := mem_iUnion₂.1 hz
    exact hcov hzp.1
  classical
  refine ⟨insert i₀ r, fun z hz ↦ ?_⟩
  by_cases hzU : z ∈ U i₀
  · exact mem_biUnion (Finset.mem_insert_self _ _) hzU
  · have hzF : z ∈ F s := not_not.1 fun h ↦ hzU (hsU h)
    obtain ⟨p, hp, hzp⟩ := mem_iUnion₂.1 hzF
    obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.1 (hr (mem_biUnion hp ⟨hz, hzp⟩))
    exact mem_biUnion (Finset.mem_insert_of_mem hi) hzi

/-- The space is Noetherian. -/
instance : TopologicalSpace.NoetherianSpace Space :=
  TopologicalSpace.noetherianSpace_iff_isCompact.2 fun t ↦
    isCompact_of_subset_C ⊤ (ofFinset ∅) t fun _ _ _ hi ↦ absurd hi not_top_lt

section Translation

variable [DecidableEq (WithTop OmegaOne)]

/-- Symmetric difference with a fixed point. -/
def translateFun (h x : Space) : Space := ofFinset (toFinset x ∆ toFinset h)

/-- Membership in a translate. -/
theorem mem_translateFun (h x : Space) (i : WithTop OmegaOne) :
    i ∈ toFinset (translateFun h x) ↔ ¬ (i ∈ toFinset x ↔ i ∈ toFinset h) := by
  change i ∈ toFinset x ∆ toFinset h ↔ _
  rw [Finset.mem_symmDiff]
  tauto

/-- Translation preserves the classes. -/
theorem translateFun_mem_C_iff (h : Space) {β : WithTop OmegaOne} {x y : Space} :
    translateFun h y ∈ C β (translateFun h x) ↔ y ∈ C β x := by
  refine forall_congr' fun i ↦ imp_congr_right fun _ ↦ ?_
  rw [mem_translateFun, mem_translateFun]
  tauto

/-- Translation by a fixed point is an involution. -/
theorem translateFun_involutive (h : Space) : Function.Involutive (translateFun h) := fun x ↦
  symmDiff_symmDiff_cancel_right (toFinset h) (toFinset x)

/-- Translation by a fixed point is continuous. -/
theorem continuous_translateFun (h : Space) : Continuous (translateFun h) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff.2 fun z hz ↦ ?_
  classical
  obtain ⟨s, hzs, hsU⟩ := isOpen_iff.1 hU _ hz
  have key : ∀ w, w ∈ F (s.image fun p ↦ (p.1, translateFun h p.2)) ↔
      translateFun h w ∈ F s := by
    intro w
    constructor
    · intro hw
      obtain ⟨q, hq, hwq⟩ := mem_iUnion₂.1 hw
      obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hq
      refine mem_iUnion₂.2 ⟨p, hp, ?_⟩
      have := (translateFun_mem_C_iff h).2 hwq
      rwa [translateFun_involutive h] at this
    · intro hw
      obtain ⟨p, hp, hwp⟩ := mem_iUnion₂.1 hw
      refine mem_iUnion₂.2 ⟨(p.1, translateFun h p.2), Finset.mem_image_of_mem _ hp, ?_⟩
      exact (translateFun_mem_C_iff h).1 (by rw [translateFun_involutive h]; exact hwp)
  exact ⟨_, fun hz' ↦ hzs ((key z).1 hz'), fun w hw ↦ hsU fun hw' ↦ hw ((key w).2 hw')⟩

/-- Translation by a fixed point, as a homeomorphism. -/
def translate (h : Space) : Space ≃ₜ Space where
  toFun := translateFun h
  invFun := translateFun h
  left_inv := translateFun_involutive h
  right_inv := translateFun_involutive h
  continuous_toFun := continuous_translateFun h
  continuous_invFun := continuous_translateFun h

end Translation

/-- The space is homogeneous. -/
instance : TopologyByExample.HomogeneousSpace Space := by
  classical
  refine ⟨fun x y ↦ ⟨translate (translateFun x y), ?_⟩⟩
  change toFinset x ∆ (toFinset y ∆ toFinset x) = toFinset y
  rw [symmDiff_comm (toFinset y), symmDiff_symmDiff_cancel_left]

/-- The points not containing the top index. -/
def A : Set Space := {y | (⊤ : WithTop OmegaOne) ∉ toFinset y}

/-- The set `A` is not closed. -/
theorem not_isClosed_A : ¬ IsClosed A := by
  intro hA
  have hp : ofFinset {⊤} ∈ Aᶜ := by simp [A]
  obtain ⟨s, -, hs⟩ := isOpen_iff.1 hA.isOpen_compl _ hp
  have hAF : A ⊆ F s := fun y hy ↦ not_not.1 fun h ↦ hs h hy
  obtain ⟨γ, hγ⟩ := (s.image Prod.fst).bddAbove
  let T : Finset (WithTop OmegaOne) := s.biUnion fun q ↦ toFinset q.2
  have hsub : Ioi γ ⊆ (fun δ : OmegaOne ↦ (δ : WithTop OmegaOne)) ⁻¹' (T : Set _) := by
    intro δ hδ
    have hmem : ofFinset {(δ : WithTop OmegaOne)} ∈ A := by simp [A]
    obtain ⟨q, hq, hδq⟩ := mem_iUnion₂.1 (hAF hmem)
    have hlt : (q.1 : WithTop OmegaOne) < δ :=
      WithTop.coe_lt_coe.2 (lt_of_le_of_lt (hγ (Finset.mem_image_of_mem _ hq)) hδ)
    have := (hδq _ hlt).1 (by simp)
    exact Finset.mem_biUnion.2 ⟨q, hq, this⟩
  exact (Set.Ioi_infinite γ) ((T.finite_toSet.preimage WithTop.coe_injective.injOn).subset hsub)

/-- The set `A` is sequentially closed. -/
theorem isSeqClosed_A : IsSeqClosed A := by
  intro u p hu hlim
  let S : Set OmegaOne :=
    ⋃ n, (fun δ : OmegaOne ↦ (δ : WithTop OmegaOne)) ⁻¹' (toFinset (u n) : Set _)
  have hS : S.Countable := countable_iUnion fun n ↦
    ((toFinset (u n)).finite_toSet.preimage WithTop.coe_injective.injOn).countable
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hS
  have hC : ∀ n, u n ∈ C (β : WithTop OmegaOne) (ofFinset ∅) := by
    intro n i hi
    rw [toFinset_ofFinset, iff_false_intro (Finset.notMem_empty i), iff_false]
    intro hin
    induction i with
    | top => exact hu n hin
    | coe δ =>
      exact absurd (hβ (mem_iUnion.2 ⟨n, hin⟩)) (not_le.2 (WithTop.coe_lt_coe.1 hi))
  have hp := (isClosed_C β (ofFinset ∅)).mem_of_tendsto hlim (Eventually.of_forall hC)
  intro hpA
  exact (by simp : (⊤ : WithTop OmegaOne) ∉ toFinset (ofFinset ∅))
    ((hp ⊤ (WithTop.coe_lt_top β)).1 hpA)

/-- The space is not sequential. -/
theorem not_sequentialSpace : ¬ SequentialSpace Space := fun _ ↦
  not_isClosed_A isSeqClosed_A.isClosed

end TopologyByExample.OmegaOneSuccFinsetCosets
