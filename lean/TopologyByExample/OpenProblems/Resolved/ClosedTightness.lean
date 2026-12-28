/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.Theorems.SparseTwin005
import Mathlib.Topology.Compactification.StoneCech

/-!
# Closed tightness can be smaller than tightness in a compact Hausdorff space

Let `D` be a discrete set of size `ℵ_ω`. The ultrafilters on `D` having a member of size less than
`ℵ_ω` form an open subspace of the Stone–Čech compactification of `D`; let `∞` be the point added in
its one-point compactification. The point `∞` is in the closure of `D`, but not in the closure of a
smaller subset of `D`. On the other hand, if `F` is a closed set and `∞` is in the closure of
`F \ {∞}`, then `F` contains for each `n` an ultrafilter without members of size at most `ℵ_n`, and
such a sequence of ultrafilters accumulates at `∞`. So the tightness of the space at `∞` is not
determined by closed sets.

The question is A21 in the list of contributed problems in *Problems from Topology Proceedings*,
where it is attributed to B. Shapirovskii.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal Topology Filter Order

namespace TopologyByExample.OpenProblems.Resolved.ClosedTightness

open CardinalFunctions.SuccessorStages

section Reflection

variable {D : Type}

/-- The ultrafilters containing `C`. -/
def star (C : Set D) : Set (Ultrafilter D) := {q | C ∈ q}

theorem isOpen_star (C : Set D) : IsOpen (star C) := ultrafilter_isOpen_basic C

theorem isClosed_star (C : Set D) : IsClosed (star C) := ultrafilter_isClosed_basic C

/-- Let `G` be a set of ultrafilters whose intersections with the sets `star E`, for `E` of size at
most `κ⁺`, are closed. If each member of `G` contains a set of size at most `κ`, then there is one
set of size at most `κ` which is in all members of `G`. -/
theorem exists_common_member {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {G : Set (Ultrafilter D)}
    (hG : ∀ E : Set D, #E ≤ succ κ → IsClosed (G ∩ star E))
    (h : ∀ q ∈ G, ∃ C ∈ q, #C ≤ κ) : ∃ E : Set D, #E ≤ κ ∧ ∀ q ∈ G, E ∈ q := by
  classical
  by_contra hne
  push Not at hne
  obtain ⟨q₀, -, -⟩ := hne ∅ (by simp)
  have hstep (E : Set D) : ∃ (q : Ultrafilter D) (C : Set D),
      #E ≤ κ → q ∈ G ∧ E ∉ q ∧ C ∈ q ∧ #C ≤ κ := by
    by_cases hE : #E ≤ κ
    · obtain ⟨q, hq, hEq⟩ := hne E hE
      obtain ⟨C, hC, hCκ⟩ := h q hq
      exact ⟨q, C, fun _ ↦ ⟨hq, hEq, hC, hCκ⟩⟩
    · exact ⟨q₀, ∅, fun h ↦ (hE h).elim⟩
  choose Q K hQK using hstep
  let c : Stage κ → Set D := (wellFounded_lt (α := Stage κ)).fix
    fun ξ ih ↦ K (⋃ η : Iio ξ, ih η.val η.property)
  let E : Stage κ → Set D := fun ξ ↦ ⋃ η : Iio ξ, c η.val
  have hc (ξ : Stage κ) : c ξ = K (E ξ) := WellFounded.fix_eq _ _ ξ
  have hE (ξ : Stage κ) : #(E ξ) ≤ κ := by
    induction ξ using WellFoundedLT.induction with
    | ind ξ ih =>
      refine (mk_iUnion_le _).trans ((mul_le_mul' (cardinal_Iio_le ξ)
        (ciSup_le' fun η ↦ ?_)).trans (mul_eq_self hκ).le)
      rw [hc]
      exact (hQK _ (ih η.val η.property)).2.2.2
  let u : Stage κ → Ultrafilter D := fun ξ ↦ Q (E ξ)
  have hu (ξ : Stage κ) : u ξ ∈ G ∧ E ξ ∉ u ξ ∧ c ξ ∈ u ξ ∧ #(c ξ) ≤ κ := by
    rw [hc]
    exact hQK _ (hE ξ)
  let T : Set D := ⋃ ξ, c ξ
  have hT : #T ≤ succ κ := by
    refine (mk_iUnion_le _).trans ((mul_le_mul' (cardinal_stage κ).le
      (ciSup_le' fun η ↦ (hu η).2.2.2.trans (le_succ κ))).trans ?_)
    exact (mul_eq_self (hκ.trans (le_succ κ))).le
  have : Nonempty (Stage κ) := nonempty_stage hκ
  obtain ⟨r, hr, hcl⟩ := (hG T hT).isCompact.exists_mapClusterPt (f := atTop) (u := u)
    (tendsto_principal.2 (Eventually.of_forall fun ξ ↦
      ⟨(hu ξ).1, mem_of_superset (hu ξ).2.2.1 (subset_iUnion c ξ)⟩))
  obtain ⟨C, hC, hCκ⟩ := h r hr.1
  have hfreq : ∃ᶠ ξ in atTop, C ∈ u ξ := hcl.frequently ((isOpen_star C).mem_nhds hC)
  choose ξ hξ using fun d : ↥(C ∩ T) ↦ mem_iUnion.1 d.property.2
  obtain ⟨ζ, hζ⟩ := exists_strict_upper_bound hκ
    ((mk_le_mk_of_subset inter_subset_left).trans hCκ) ξ
  obtain ⟨η, hCη, hη⟩ := (hfreq.and_eventually (eventually_ge_atTop ζ)).exists
  refine (hu η).2.1 (mem_of_superset (inter_mem hCη (hu η).2.2.1) fun d hd ↦ ?_)
  have hdT : d ∈ C ∩ T := ⟨hd.1, mem_iUnion.2 ⟨η, hd.2⟩⟩
  exact mem_iUnion.2 ⟨⟨ξ ⟨d, hdT⟩, (hζ ⟨d, hdT⟩).trans_le hη⟩, hξ ⟨d, hdT⟩⟩

end Reflection

/-- The discrete set of size `ℵ_ω`. -/
abbrev D : Type := (ℵ_ Ordinal.omega0 : Cardinal.{0}).out

theorem mk_D : #D = ℵ_ Ordinal.omega0 := mk_out _

/-- A subset of `D` is small if its size is less than `ℵ_ω`. -/
def Small (C : Set D) : Prop := #C < ℵ_ Ordinal.omega0

theorem Small.union {A B : Set D} (hA : Small A) (hB : Small B) : Small (A ∪ B) :=
  (mk_union_le A B).trans_lt (add_lt_of_lt (aleph0_le_aleph _) hA hB)

theorem aleph_nat_lt (n : ℕ) : (ℵ_ n : Cardinal.{0}) < ℵ_ Ordinal.omega0 :=
  aleph_lt_aleph.2 (Ordinal.natCast_lt_omega0 n)

theorem small_of_le {C : Set D} {n : ℕ} (h : #C ≤ ℵ_ n) : Small C := h.trans_lt (aleph_nat_lt n)

theorem Small.exists_le {C : Set D} (h : Small C) : ∃ n : ℕ, #C ≤ ℵ_ n := by
  by_contra hne
  push Not at hne
  refine absurd h (not_lt.2 ?_)
  rw [aleph_limit Ordinal.isSuccLimit_omega0]
  refine ciSup_le' fun a ↦ ?_
  obtain ⟨n, hn⟩ := Ordinal.lt_omega0.1 a.property
  rw [hn]
  exact (hne n).le

theorem not_small_univ : ¬ Small univ := by
  rw [Small, mk_univ, mk_D]
  exact lt_irrefl _

/-- The ultrafilters with a small member. -/
def Y : Set (Ultrafilter D) := {q | ∃ C ∈ q, Small C}

theorem isOpen_Y : IsOpen Y := by
  have h : Y = ⋃ C ∈ {C : Set D | Small C}, star C := by
    ext q
    simp [Y, star, and_comm]
  rw [h]
  exact isOpen_biUnion fun C _ ↦ isOpen_star C

instance : LocallyCompactSpace Y := isOpen_Y.locallyCompactSpace

/-- The space: the one-point compactification of the space of ultrafilters with a small member. -/
abbrev X : Type := OnePoint Y

open _root_.OnePoint

theorem isCompact_star {C : Set D} (hC : Small C) : IsCompact {q : Y | C ∈ q.val} := by
  rw [Subtype.isCompact_iff]
  have h : Subtype.val '' {q : Y | C ∈ q.val} = star C := by
    ext q
    exact ⟨fun ⟨q', hq', h⟩ ↦ h ▸ hq', fun hq ↦ ⟨⟨q, C, hq, hC⟩, hq, rfl⟩⟩
  rw [h]
  exact (isClosed_star C).isCompact

/-- The basic neighbourhoods of the point at infinity. -/
theorem isOpen_nbd {C : Set D} (hC : Small C) :
    IsOpen (((↑) '' {q : Y | C ∈ q.val} : Set X)ᶜ) :=
  isOpen_compl_image_coe.2 ⟨(isClosed_star C).preimage continuous_subtypeVal, isCompact_star hC⟩

theorem exists_nbd {U : Set X} (hU : IsOpen U) (h : ∞ ∈ U) :
    ∃ C, Small C ∧ ∀ q : Y, C ∉ q.val → (q : X) ∈ U := by
  have hK := (isOpen_iff_of_mem h).1 hU
  have : Nonempty {C : Set D // Small C} := ⟨⟨∅, by
    rw [Small, mk_eq_zero]
    exact aleph0_pos.trans_le (aleph0_le_aleph _)⟩⟩
  obtain ⟨C, hC⟩ := hK.2.elim_directed_cover
    (fun C : {C : Set D // Small C} ↦ {q : Y | C.val ∈ q.val})
    (fun C ↦ (isOpen_star C.val).preimage continuous_subtypeVal)
    (fun q _ ↦ by
      obtain ⟨C, hC, hs⟩ := q.property
      exact mem_iUnion.2 ⟨⟨C, hs⟩, hC⟩)
    fun A B ↦ ⟨⟨A.val ∪ B.val, A.property.union B.property⟩,
      fun q hq ↦ mem_of_superset hq subset_union_left,
      fun q hq ↦ mem_of_superset hq subset_union_right⟩
  refine ⟨C.val, C.property, fun q hq ↦ ?_⟩
  by_contra hqU
  exact hq (hC hqU)

/-- The isolated points. -/
noncomputable def pt (d : D) : X := ((⟨pure d, {d}, mem_singleton d, by
  rw [Small, mk_singleton]
  exact one_lt_aleph0.trans_le (aleph0_le_aleph _)⟩ : Y) : X)

theorem pt_injective : Function.Injective pt := fun _ _ h ↦
  Ultrafilter.pure_injective (congrArg Subtype.val (_root_.OnePoint.coe_injective h))

theorem mem_closure_range_pt : ∞ ∈ closure (range pt \ {∞}) := by
  refine mem_closure_iff.2 fun U hU h ↦ ?_
  obtain ⟨C, hC, hCU⟩ := exists_nbd hU h
  obtain ⟨d, hd⟩ : ∃ d, d ∉ C := by
    by_contra hall
    push Not at hall
    exact not_small_univ (eq_univ_of_forall hall ▸ hC)
  exact ⟨pt d, hCU _ hd, ⟨d, rfl⟩, _root_.OnePoint.coe_ne_infty _⟩

/-- The point at infinity is not in the closure of a countable set of isolated points. -/
theorem not_countable_of_mem_closure {B : Set X} (hB : B ⊆ range pt)
    (h : ∞ ∈ closure (B \ {∞})) : ℵ₀ < #B := by
  by_contra hc
  have hBc : B.Countable := le_aleph0_iff_set_countable.1 (not_lt.1 hc)
  let C : Set D := pt ⁻¹' B
  have hC : Small C := by
    have h1 : C.Countable := hBc.preimage pt_injective
    refine (le_aleph0_iff_set_countable.2 h1).trans_lt ?_
    exact aleph0_lt_aleph.2 Ordinal.omega0_pos
  obtain ⟨x, hx, hxB, -⟩ := mem_closure_iff.1 h _ (isOpen_nbd hC) infty_notMem_image_coe
  obtain ⟨d, rfl⟩ := hB hxB
  exact hx ⟨_, show C ∈ (pure d : Ultrafilter D) from hxB, rfl⟩

/-- In a closed set accumulating at infinity there is a sequence accumulating at infinity. -/
theorem exists_countable {F : Set X} (hF : IsClosed F) (h : ∞ ∈ closure (F \ {∞})) :
    ∃ B ⊆ F, ∞ ∈ closure (B \ {∞}) ∧ #B ≤ ℵ₀ := by
  let G : Set (Ultrafilter D) := Subtype.val '' ((↑) ⁻¹' F : Set Y)
  have hq (n : ℕ) : ∃ q : Y, (q : X) ∈ F ∧ ∀ C ∈ q.val, ¬ #C ≤ ℵ_ n := by
    by_contra hne
    push Not at hne
    obtain ⟨E, hE, hEG⟩ := exists_common_member (κ := ℵ_ n) (aleph0_le_aleph _) (G := G)
      (fun E hE ↦ by
        have hEs : Small E := small_of_le (n := n + 1) (by
          rwa [succ_aleph, ← Nat.cast_add_one] at hE)
        have h1 : IsCompact ({q : Y | E ∈ q.val} ∩ (↑) ⁻¹' F) :=
          (isCompact_star hEs).inter_right (hF.preimage continuous_coe)
        convert (h1.image continuous_subtypeVal).isClosed using 1
        ext q
        constructor
        · rintro ⟨⟨q', hq', rfl⟩, hE'⟩
          exact ⟨q', ⟨hE', hq'⟩, rfl⟩
        · rintro ⟨q', ⟨hE', hq'⟩, rfl⟩
          exact ⟨⟨q', hq', rfl⟩, hE'⟩)
      (by
        rintro _ ⟨q, hq, rfl⟩
        exact hne q hq)
    obtain ⟨x, hx, hxF, hx'⟩ :=
      mem_closure_iff.1 h _ (isOpen_nbd (small_of_le hE)) infty_notMem_image_coe
    obtain ⟨q, rfl⟩ := _root_.OnePoint.ne_infty_iff_exists.1 hx'
    exact hx ⟨q, hEG _ ⟨q, hxF, rfl⟩, rfl⟩
  choose q hqF hq using hq
  refine ⟨range fun n ↦ (q n : X), range_subset_iff.2 hqF, ?_,
    le_aleph0_iff_set_countable.2 (countable_range _)⟩
  refine mem_closure_iff.2 fun U hU hU' ↦ ?_
  obtain ⟨C, hC, hCU⟩ := exists_nbd hU hU'
  obtain ⟨n, hn⟩ := hC.exists_le
  exact ⟨q n, hCU _ fun h ↦ hq n C h hn, ⟨n, rfl⟩, _root_.OnePoint.coe_ne_infty _⟩

/-- TBE-OP-3785: a compact Hausdorff space with a point at which the closed tightness is less than
the tightness. -/
theorem op3785 : PearlTopologyProceedings1.PearlA21CompactClosedTightnessLtTightness := by
  refine ⟨X, inferInstance, ∞, inferInstance, inferInstance, ?_⟩
  intro acc
  have hacc {A B : Set X} (hB : B ⊆ A) (h : ∞ ∈ closure (B \ {∞})) : acc A ≤ #B :=
    csInf_le' (show #B ∈ {κ : Cardinal.{0} | ∃ B ⊆ A, ∞ ∈ closure (B \ {∞}) ∧ #B = κ} from
      ⟨B, hB, h, rfl⟩)
  have h1 : sSup {κ : Cardinal.{0} | ∃ F : Set X, IsClosed F ∧ ∞ ∈ closure (F \ {∞}) ∧
      acc F = κ} ≤ ℵ₀ := by
    refine csSup_le' ?_
    rintro _ ⟨F, hF, hcl, rfl⟩
    obtain ⟨B, hBF, hB, hBc⟩ := exists_countable hF hcl
    exact (hacc hBF hB).trans hBc
  refine h1.trans_lt ?_
  have h2 : ℵ₀ < acc (range pt) := by
    obtain ⟨B, hB, hcl, hBc⟩ := csInf_mem (s := {κ : Cardinal.{0} | ∃ B ⊆ range pt,
      ∞ ∈ closure (B \ {∞}) ∧ #B = κ}) ⟨_, range pt, Subset.rfl, mem_closure_range_pt, rfl⟩
    change ℵ₀ < sInf _
    rw [← hBc]
    exact not_countable_of_mem_closure hB hcl
  refine h2.trans_le (le_csSup ⟨#X, ?_⟩ ⟨range pt, mem_closure_range_pt, rfl⟩)
  rintro _ ⟨A, hA, rfl⟩
  exact (hacc Subset.rfl hA).trans (mk_set_le A)

end TopologyByExample.OpenProblems.Resolved.ClosedTightness
