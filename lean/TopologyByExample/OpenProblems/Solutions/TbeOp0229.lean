/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpLindelofDegree.Witness
public import TopologyByExample.OpenProblems.Solutions.CpLindelof.ReverseHit
public import TopologyByExample.OpenProblems.Solutions.TbeOp3216.Weight
public import TopologyByExample.OpenProblems.TkachukCpVol4

/-!
# The Lindelöf degree is invariant under t-equivalence

This proves Tkachuk, A Cₚ-Theory Problem Book, Vol. 4, Problem 4.2.6. For each compact
part of the output remainder, reverse labels yield a separating set of coordinates of
cardinality at most the input Lindelöf degree, floored at ℵ₀. In the corresponding cube,
basic opens with closures missing the remainder provide compact sets on which finitely
many members of the original open cover suffice. Applying the result in both directions
gives equality.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.BoundedCoord0015
open scoped Cardinal unitInterval
namespace TopologyByExample.OpenProblems.Solutions.CpLindelofDegree

private noncomputable def bounded (r : ℝ) : I :=
  ⟨(compress r + 1)/2, by
    have h := (orderIsoIooNegOneOne ℝ r).property
    change -1 < compress r ∧ compress r < 1 at h
    constructor <;> linarith [h.1, h.2]⟩

private theorem bounded_inj : Injective bounded := by
  intro x y h
  have e := congrArg Subtype.val h
  change (compress x + 1)/2 = (compress y+1)/2 at e
  exact strictMono_compress.injective (by linarith)

private theorem bounded_cont : Continuous bounded :=
  ((continuous_compress.add continuous_const).div_const 2).subtype_mk _

/-- Coordinate families separating all compact remainder sets give a bound on the Lindelöf
degree. -/
theorem degree_of_separated_models {Y : Type} [TopologicalSpace Y] [T35Space Y] (κ : Bound)
    (sep : ∀ P : Set (StoneCech Y), IsClosed P → (∀ y, stoneCechUnit y ∉ P) →
      ∃ D : Set (CpSpace (StoneCech Y)), Small κ D ∧
        ∀ y p, p ∈ P → project D (stoneCechUnit y) ≠ project D p) :
    topLindelofDegree Y ≤ κ.val := by
  classical
  apply csInf_le'
  intro U ho cover
  let V (j : U) := (isInducing_stoneCechUnit.isOpen_iff.mp (ho j.val j.property)).choose
  have vop (j : U) : IsOpen (V j) :=
    (isInducing_stoneCechUnit.isOpen_iff.mp (ho j.val j.property)).choose_spec.1
  have pre (j : U) : stoneCechUnit ⁻¹' V j = j.val :=
    (isInducing_stoneCechUnit.isOpen_iff.mp (ho j.val j.property)).choose_spec.2
  let P := (⋃ j, V j)ᶜ
  have pc : IsClosed P := (isOpen_iUnion vop).isClosed_compl
  have rem (y : Y) : stoneCechUnit y ∉ P := by
    obtain ⟨v, hv, hy⟩ : y ∈ ⋃₀ U := cover ▸ trivial
    have hmem : y ∈ stoneCechUnit ⁻¹' V ⟨v, hv⟩ := (pre ⟨v, hv⟩).symm ▸ hy
    exact fun hn => hn (mem_iUnion.mpr ⟨⟨v, hv⟩, hmem⟩)
  obtain ⟨D, hD, apart⟩ := sep P pc rem
  let q (p : StoneCech Y) (d : D) := bounded (d.val.val p)
  have cq : Continuous q := continuous_pi fun d => bounded_cont.comp d.val.property
  let W := (q '' P)ᶜ
  have wo : IsOpen W := (pc.isCompact.image cq).isClosed.isOpen_compl
  obtain ⟨B, hB, hsize⟩ := Solutions.TbeOp3216.exists_isTopologicalBasis_mk_eq_topWeight (D → I)
  have sb : Small κ B := hsize.le.trans (Solutions.TbeOp3216.topWeight_pi_unitInterval_le κ.prop hD)
  have hw (y : Y) : q (stoneCechUnit y) ∈ W := by
    rintro ⟨p, hp, he⟩
    apply apart y p hp
    apply Subtype.ext
    funext d
    exact bounded_inj ((congrFun he d).symm)
  let good := {b ∈ B | closure b ⊆ W}
  have sg : Small κ good :=
    (Cardinal.mk_le_mk_of_subset (show good ⊆ B from fun _ h => h.1)).trans sb
  have fin (b : good) : ∃ S : Finset U, q ⁻¹' closure b.val ⊆ ⋃ j ∈ S, V j := by
    apply ((isClosed_closure.preimage cq).isCompact).elim_finite_subcover V vop
    intro p hp
    by_contra hn
    exact b.property.2 hp ⟨p, hn, rfl⟩
  choose S hS using fin
  let J := ⋃ b : good, (S b : Set U)
  have hsJ : Small κ J :=
    Small.iUnion κ _ sg fun b => Small.of_countable κ (S b).finite_toSet.countable
  refine ⟨Subtype.val '' J, (by rintro _ ⟨j, -, rfl⟩; exact j.property),
    Small.image κ hsJ Subtype.val, ?_⟩
  apply eq_univ_of_forall
  intro y
  obtain ⟨b, hb, hy, hsub⟩ := hB.exists_closure_subset (wo.mem_nhds (hw y))
  let b' : good := ⟨b, hb, hsub⟩
  obtain ⟨j, hj, hjy⟩ := mem_iUnion₂.mp
    (hS b' (show stoneCechUnit y ∈ q ⁻¹' closure b'.val from subset_closure hy))
  exact ⟨j.val, mem_image_of_mem _ (mem_iUnion.mpr ⟨b', hj⟩),
    (pre j ▸ (show y ∈ stoneCechUnit ⁻¹' V j from hjy))⟩

/-- Each infinite bound on open subcovers transfers across t-equivalence. -/
theorem transfer {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T35Space Y]
    (e : CpSpace X ≃ₜ CpSpace Y) (κ : Bound) (hd : topLindelofDegree X ≤ κ.val) :
    topLindelofDegree Y ≤ κ.val := by
  apply degree_of_separated_models κ
  intro P hc disj
  obtain ⟨A, B, C, D, cd, ac, bd, he, st⟩ := witness_families κ hd e P hc disj
  exact ⟨D, cd, separates_of_reverse_hit B D st
    (Solutions.LindelofLabels0077.reverse_hit A B C D ac bd e he)⟩

end TopologyByExample.OpenProblems.Solutions.CpLindelofDegree

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0229
open CpLindelofDegree

/-- T-equivalent Tychonoff spaces have equal Lindelöf degree, floored at ℵ₀. -/
theorem proved : TkachukCpVol4.TEquivPreservesLindelofDegree := by
  rintro X Y _ _ _ _ ⟨e⟩
  exact le_antisymm (max_le (le_max_left _ _)
    (transfer e.symm ⟨_, le_max_left _ _⟩ (le_max_right _ _)))
    (max_le (le_max_left _ _) (transfer e ⟨_, le_max_left _ _⟩ (le_max_right _ _)))

end TopologyByExample.OpenProblems.Solutions.TbeOp0229
