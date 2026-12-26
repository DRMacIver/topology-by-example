/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.CountableTightness4.Extension
public import TopologyByExample.Wip.CountableTightness4.Maximal
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.Proper.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Left-separated sequences given by a generic filter

Let `Y` be a safe family of spaces with closed sequences, and let `G` be generic for the poset of
the family. The filter `G` gives a set of points in each space.

* The points given by countably many finite sets are contained in a single condition of `G`.
* Each space of the family has a left-separated sequence in the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset RowHitting
open FarRelationRows (sup ht pro)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X Y U A : ZFSet.{u}}
variable {a c e f i p q s t v w x y z β γ : ZFSet.{u}}

/-- The pair `e` belongs to the first component of some condition in the filter. -/
def Given (G : Set ZFSet.{u}) (e : ZFSet.{u}) : Prop := ∃ p ∈ G, e ∈ sup p

namespace Spaces

/-- A condition stays a condition if finitely many numbers of closed sets are added. -/
theorem exists_height (S : Spaces V Y U A) (hp : p ∈ conds V Y U A)
    (hv : v ∈ b3FinSubsetsIn V Y) (hz : z ∈ aleph1In V) :
    ∃ q ∈ conds V Y U A, CondLe V Y U A q p ∧ ∀ j ∈ v, ZFSet.pair j z ∈ ht q := by
  have hC := cells_mem (V := V) S.index_mem
  have hzV := trans (aleph1In_mem (M := V)) hz
  have hvV := trans (b3FinSubsetsIn_mem S.index_mem) hv
  obtain ⟨hvY, hvf⟩ := (mem_finSubsetsIn_iff S.index_mem).mp hv
  obtain ⟨h1, h2, h3, h4⟩ := mem_conds hp
  obtain ⟨h5, h6, h7⟩ := (mem_ctbl hC).mp h2
  have hsV := singleton_mem hzV
  have hs : ZFSet.prod v {z} ∈ V := prod_mem hvV hsV
  refine ⟨cond Y U A (sup p) (ht p ∪ ZFSet.prod v {z}) (pro p), mk_mem.mpr ⟨h1, (mem_ctbl hC).mpr
    ⟨union_mem h5 hs, fun e he ↦ ?_, isCountableIn_union h5 hs h7 (isCountableIn_prod hvV hsV
      (CccPrecaliber.isCountableIn_of_finite hvV hvf) (CccPrecaliber.isCountableIn_of_finite hsV
        ((Set.finite_singleton z).subset fun x hx ↦ ZFSet.mem_singleton.mp hx)))⟩, h3, h4⟩,
      ⟨?_, ?_, ?_, ?_⟩, fun j hj ↦ ?_⟩
  · rcases ZFSet.mem_union.mp he with he | he
    · exact h6 he
    · obtain ⟨j, hj, x, hx, rfl⟩ := ZFSet.mem_prod.mp he
      exact ZFSet.pair_mem_prod.mpr ⟨hvY hj, ZFSet.mem_singleton.mp hx ▸ hz⟩
  · rw [sup_mk]
  · rw [ht_mk]
    exact fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  · rw [sup_mk]
    exact Within.of_eq (V := V)
  · intro f hf
    rwa [sup_mk, restr_self, pro_mk]
  · rw [ht_mk]
    exact ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨hj, ZFSet.mem_singleton.mpr rfl⟩))

/-- Finitely many points are outside a common member of the closed sequences. -/
theorem exists_outside (S : Spaces V X U A) (hv : v ⊆ X) (ht : {e | e ∈ t}.Finite) :
    ∃ z ∈ aleph1In V, ∀ j ∈ v, ∀ x ∈ aleph1In V, ZFSet.pair j x ∈ t → ¬ At A j z x := by
  suffices h : ∃ z ∈ aleph1In V, ∀ e ∈ {e | e ∈ t}, ∀ j ∈ v, ∀ x ∈ aleph1In V,
      e = ZFSet.pair j x → ¬ At A j z x from
    let ⟨z, hz, h⟩ := h
    ⟨z, hz, fun j hj x hx he ↦ h _ he j hj x hx rfl⟩
  refine ht.induction_on_subset _
    ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun _ h ↦ h.elim⟩ ?_
  rintro e K - - - ⟨z, hz, h⟩
  by_cases he : ∃ j ∈ v, ∃ x ∈ aleph1In V, e = ZFSet.pair j x
  · obtain ⟨j, hj, x, hx, rfl⟩ := he
    obtain ⟨y, hy, hxy⟩ := S.avoid j (hv hj) x hx
    obtain ⟨m, hm, hzm, hym⟩ := exists_max hz hy
    refine ⟨m, hm, fun e' he' j' hj' x' hx' he hA ↦ ?_⟩
    rcases Set.mem_insert_iff.mp he' with h' | he'
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h'.symm.trans he)
      exact hxy (S.closed_le (hv hj) hm hym hy hx hA)
    · exact h e' he' j' hj' x' hx' he (S.closed_le (hv hj') hm hzm hz hx' hA)
  · refine ⟨z, hz, fun e' he' j hj x hx h' ↦ ?_⟩
    rcases Set.mem_insert_iff.mp he' with h2 | he'
    · exact (he ⟨j, hj, x, hx, h2.symm.trans h'⟩).elim
    · exact h e' he' j hj x hx h'

section Generic

variable {N : CTM.{u}} (S : Spaces N.carrier Y U A) {G : Set ZFSet.{u}}
  (hG : IsGeneric S.poset G)

include hG

/-- The set of all points given by the filter is definable in the extension. -/
theorem definable_given : Definable1 (N.extend _ hG).carrier (Given G) := by
  have hg : genericSet S.poset G ∈ (N.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have h : Definable1 (N.extend _ hG).carrier fun e ↦ ∃ p ∈ genericSet S.poset G, e ∈ sup p := by
    zfdef [FarRelationRows.definable_sup]
    exact fun _ ↦ FarRelationRows.sup_mem
  refine h.of_iff fun ρ _ ↦ ?_
  simp only [Given, mem_genericSet hG.subset]

/-- **Countably many finite sets in one condition.** If countably many finite sets consist of points
given by the filter, at the indices in a finite set `v`, then all these points belong to one
condition in the filter. -/
theorem exists_common_below (hω : aleph1In (N.extend _ hG).carrier = aleph1In N.carrier)
    (hv : v ∈ b3FinSubsetsIn N.carrier Y) (hp : p ∈ G) (hc : c ∈ (N.extend _ hG).carrier)
    (hcc : IsCountableIn (N.extend _ hG).carrier c) (hcf : ∀ t ∈ c, {e | e ∈ t}.Finite)
    (h : ∀ t ∈ c, ∀ j ∈ v, ∀ x ∈ aleph1In N.carrier, ZFSet.pair j x ∈ t →
      Given G (ZFSet.pair j x)) :
    ∃ q ∈ G, S.poset.Le q p ∧ ∀ t ∈ c, ∀ j ∈ v, ∀ x ∈ aleph1In N.carrier,
      ZFSet.pair j x ∈ t → ZFSet.pair j x ∈ sup q := by
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := aleph1In_mem (M := N.carrier)
  have h1' := hsub h1
  have hvN := trans (b3FinSubsetsIn_mem S.index_mem) hv
  have hvN' := hsub hvN
  have hA := hsub S.closed_mem
  have hvY := ((mem_finSubsetsIn_iff S.index_mem).mp hv).1
  obtain ⟨α, hα, hαb⟩ := exists_countable_bound hc hcc (R := fun t z ↦ ∀ j ∈ v,
    ∀ x ∈ aleph1In N.carrier, ZFSet.pair j x ∈ t → ¬ At A j z x) (by unfold At; zfdef)
      fun t ht ↦ by
        rw [hω]
        exact S.exists_outside hvY (hcf t ht)
  rw [hω] at hα
  have hαN := trans h1 hα
  obtain ⟨q, hq, hqv, hqp⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∀ j ∈ v, ZFSet.pair j α ∈ ht q) (by
      zfdef [FarRelationRows.definable_ht]
      exact fun _ ↦ FarRelationRows.ht_mem) fun r hr _ ↦ by
        obtain ⟨q, hq, hqr, hqv⟩ := S.exists_height hr hv hα
        exact ⟨q, hq, S.le_iff.mpr ⟨hq, hr, hqr⟩, hqv⟩
  refine ⟨q, hq, hqp, fun t ht j hj x hx hjx ↦ by_contra fun hn ↦ ?_⟩
  obtain ⟨p', hp', hxp⟩ := h t ht j hj x hx hjx
  obtain ⟨r, -, hrq, hrp⟩ := hG.directed hq hp'
  have h2 := (S.le_iff.mp hrq).2.2.2.2.1 j (hvY hj) x hx ((S.le_iff.mp hrp).2.2.1 hxp) hn α hα
    (hqv j hj)
  obtain ⟨z, hz, hzt⟩ := hαb t ht
  exact hzt j hj x hx hjx (S.anti j (hvY hj) α hα z hz x hx h2)

/-- **The spaces of the safe family.** They have left-separated sequences in the extension. -/
theorem separatedAt_of_mem (hS : Safe N.carrier Y U A)
    (hω : aleph1In (N.extend _ hG).carrier = aleph1In N.carrier) (hi : i ∈ Y) :
    SeparatedAt (N.extend _ hG).carrier U i := by
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hY := S.index_mem
  have hB := boxes_mem (V := N.carrier) hY
  have h1 := aleph1In_mem (M := N.carrier)
  have hA := S.closed_mem
  have hiN := trans hY hi
  have hv : {i} ∈ b3FinSubsetsIn N.carrier Y := (mem_finSubsetsIn_iff hY).mpr
    ⟨fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hi,
      (Set.finite_singleton i).subset fun x hx ↦ ZFSet.mem_singleton.mp hx⟩
  have hd := S.definable_given hG
  have hs {x} (hx : x ∈ aleph1In N.carrier) : {ZFSet.pair i x} ∈ boxes N.carrier Y :=
    (mem_boxes hY).mpr ⟨fun _ h ↦ ZFSet.mem_singleton.mp h ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩,
      (Set.finite_singleton _).subset fun x hx ↦ ZFSet.mem_singleton.mp hx⟩
  have hE : ZFSet.sep (fun t ↦ ∀ e ∈ t, Given G e) (boxes N.carrier Y) ∈
      (N.extend _ hG).carrier := sep_mem_of_definable (by zfdef [hd]) (hsub hB)
  refine separatedAt_of_labels (A := A) (hsub S.open_mem) (hsub hiN) hE (fun a ha ↦ ?_)
    fun c hc hcE hcc ↦ ?_
  · rw [hω] at ha ⊢
    obtain ⟨q, hq, ⟨x, hx, hxq, hxa⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
      (Q := fun q ↦ ∃ x ∈ aleph1In N.carrier, ZFSet.pair i x ∈ sup q ∧ At A i a x) (by
        have := trans h1 ha
        unfold At
        zfdef [FarRelationRows.definable_sup]
        exact fun _ ↦ FarRelationRows.sup_mem) fun p hp _ ↦ by
      obtain ⟨a', ha', h⟩ := S.exists_add hS hp hv
      obtain ⟨m, hm, ham, ham'⟩ := exists_max ha ha'
      obtain ⟨x, hx, hxm⟩ := S.nonempty i hi m hm
      have hx' {b} (hb : b ∈ aleph1In N.carrier) (hbm : b ⊆ m) : At A i b x :=
        S.closed_le hi hm hbm hb hx hxm
      obtain ⟨-, q, hq, hqp, hqs⟩ := h {ZFSet.pair i x} (hs hx) ⟨⟨fun e he ↦ by
          rw [ZFSet.mem_singleton.mp he]
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hx⟩, fun j hj ↦ by
          rw [ZFSet.mem_singleton.mp hj]
          exact ⟨x, ZFSet.mem_singleton.mpr rfl, fun y hy ↦
            (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩⟩, fun j _ y _ hjy ↦ by
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hjy)
          exact hx' ha' ham'⟩
      refine ⟨q, hq, S.le_iff.mpr ⟨hq, hp, hqp⟩, x, hx, ?_, hx' ha ham⟩
      rw [hqs]
      exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))
    refine ⟨{ZFSet.pair i x}, ZFSet.mem_sep.mpr ⟨hs hx, fun e he ↦ ?_⟩, x, hx,
      ZFSet.mem_singleton.mpr rfl, hxa⟩
    exact ZFSet.mem_singleton.mp he ▸ ⟨q, hq, hxq⟩
  · obtain ⟨q, hq, -, h⟩ := S.exists_common_below hG hω hv hG.one_mem hc hcc
      (fun t ht ↦ ((mem_boxes hY).mp (ZFSet.mem_sep.mp (hcE ht)).1).2)
      fun t ht j _ x _ hjx ↦ (ZFSet.mem_sep.mp (hcE ht)).2 _ hjx
    obtain ⟨z, hz, h2⟩ := (mem_conds (hG.subset hq)).2.2.2 i hi
    rw [hω]
    refine ⟨z, hz, fun x hx hxz ↦ ?_⟩
    obtain ⟨γ, hγ, h3, h4⟩ := h2 x hx hxz
    exact ⟨γ, hγ, h3, fun t ht y hy hiy ↦ h4 y hy (h t ht i (ZFSet.mem_singleton.mpr rfl) y hy hiy)⟩

end Generic

end Spaces

end TopologyByExample.Forcing.SpacePromise
