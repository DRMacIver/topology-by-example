/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilatovaRecursion
public import Mathlib.SetTheory.Cardinal.Cofinality.Club
import Mathlib.Tactic

/-!
# Large sets with few accumulation points

Let `κ` be a regular uncountable cardinal and let `B` be a set of at most `κ` points of a regular
space, in which every subset with `κ` points has an accumulation point. If every nonempty
relatively open part of `B` contains a set with `κ` points that has fewer than `κ` accumulation
points in `B`, then `B` has infinitely many pairwise disjoint dense subsets.

A set `H` is *approachable* if it is the set of complete accumulation points of each member of a
sequence of pairwise disjoint sets with `κ` points. A large set with few accumulation points is cut
into `κ` large pieces; the sets of complete accumulation points of intervals of pieces stabilize,
which gives an approachable set. A maximal disjoint family of approachable sets has dense union, and
the sets that witness approachability can be made disjoint.

## References

* I. Juhász, L. Soukup, Z. Szentmiklóssy, *Regular spaces of small extent are ω-resolvable*,
  Fund. Math. 228 (2015), 27–46, Lemma 2.6, Theorem 2.7 and Corollary 2.8.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Cardinal Filter Topology Order

namespace TopologyByExample.OpenProblems.Resolved.ExtentResolvability

variable {κ : Cardinal.{0}}

/-- The initial ordinal of a regular cardinal is a regular well-order. -/
theorem isRegularCardinalOrder (hκ : κ.IsRegular) : IsRegularCardinalOrder κ.ord.ToType where
  type_lt_le_ord_cof := by
    have h : cof κ.ord.ToType = κ := by
      rw [← Ordinal.cof_type, Ordinal.type_toType, hκ.cof_ord]
    rw [h, Ordinal.type_toType]

theorem cof_toType (hκ : κ.IsRegular) : cof κ.ord.ToType = κ := by
  rw [← Ordinal.cof_type, Ordinal.type_toType, hκ.cof_ord]

/-- Fewer than `κ` elements of the initial ordinal of `κ` have a strict upper bound. -/
theorem exists_strict_bound (hκ : κ.IsRegular) {ι : Type} (hι : #ι < κ) (f : ι → κ.ord.ToType) :
    ∃ b, ∀ i, f i < b := by
  by_contra! h
  have hc : IsCofinal (range f) := fun b ↦ by
    obtain ⟨i, hi⟩ := h b
    exact ⟨f i, ⟨i, rfl⟩, hi⟩
  have := cof_le hc
  rw [cof_toType hκ] at this
  exact (this.trans mk_range_le).not_gt hι

theorem exists_strict_bound_on (hκ : κ.IsRegular) {X : Type} {C : Set X} (hC : #C < κ)
    (f : X → κ.ord.ToType) : ∃ b, ∀ x ∈ C, f x < b := by
  obtain ⟨b, hb⟩ := exists_strict_bound hκ hC fun x ↦ f x.val
  exact ⟨b, fun x hx ↦ hb ⟨x, hx⟩⟩

variable {X : Type} [TopologicalSpace X] {B : Set X}

/-- Every subset of `B` with at least `κ` points has an accumulation point in `B`. -/
def ExtentLE (κ : Cardinal.{0}) (B : Set X) : Prop := ∀ D ⊆ B, κ ≤ #D → (acc B D).Nonempty

/-- The complete accumulation points of `D` in `B`, at the cardinal `κ`. -/
def cacc (κ : Cardinal.{0}) (B D : Set X) : Set X :=
  {x ∈ B | ∀ U, IsOpen U → x ∈ U → κ ≤ #(U ∩ D : Set X)}

theorem cacc_mono {D E : Set X} (h : D ⊆ E) : cacc κ B D ⊆ cacc κ B E := fun _ hx ↦
  ⟨hx.1, fun U hU hxU ↦ (hx.2 U hU hxU).trans (mk_le_mk_of_subset (inter_subset_inter_right _ h))⟩

theorem cacc_subset_acc (hκ : ℵ₀ ≤ κ) (D : Set X) : cacc κ B D ⊆ acc B D := by
  refine fun x hx ↦ ⟨hx.1, accPt_iff_nhds.mpr fun V hV ↦ ?_⟩
  obtain ⟨U, hUV, hU, hxU⟩ := mem_nhds_iff.mp hV
  by_contra! h
  have hs : (U ∩ D).Subsingleton := fun y hy z hz ↦
    (h y ⟨hUV hy.1, hy.2⟩).trans (h z ⟨hUV hz.1, hz.2⟩).symm
  exact ((hκ.trans (hx.2 U hU hxU)).trans (mk_le_one_iff_set_subsingleton.mpr hs)).not_gt
    one_lt_aleph0

omit [TopologicalSpace X] in
/-- Removing a small part of a large set leaves a large set. -/
theorem le_mk_diff (hκ : ℵ₀ ≤ κ) {D N : Set X} (hD : κ ≤ #D) (hN : #(D ∩ N : Set X) < κ) :
    κ ≤ #(D \ N : Set X) := by
  by_contra! hlt
  have := mk_union_le (D ∩ N) (D \ N)
  rw [inter_union_sdiff] at this
  exact (hD.trans this).not_gt (add_lt_of_lt hκ hN hlt)

/-- Large subsets of a set with few accumulation points have complete accumulation points. -/
theorem cacc_nonempty (hκ : κ.IsRegular) (hB : ExtentLE κ B) {A E : Set X} (hAB : A ⊆ B)
    (hA : #(acc B A) < κ) (hEA : E ⊆ A) (hE : κ ≤ #E) : (cacc κ B E).Nonempty := by
  by_contra hne
  have h : ∀ x : X, ∃ U, IsOpen U ∧ (x ∈ B → x ∈ U ∧ #(U ∩ E : Set X) < κ) := by
    intro x
    by_cases hx : x ∈ B
    · by_contra! h
      exact hne ⟨x, hx, fun U hU hxU ↦ (h U hU).2 hxU⟩
    · exact ⟨∅, isOpen_empty, fun h ↦ absurd h hx⟩
  choose U hU hUx using h
  have hW : #(E ∩ ⋃ x ∈ acc B A, U x : Set X) < κ := by
    rw [inter_iUnion₂]
    refine (card_biUnion_lt_iff_forall_of_isRegular hκ hA).mpr fun x hx ↦ ?_
    rw [inter_comm]
    exact (hUx x hx.1).2
  obtain ⟨z, hz⟩ := hB _ (sdiff_subset.trans (hEA.trans hAB)) (le_mk_diff hκ.aleph0_le hE hW)
  have hzA : z ∈ acc B A := acc_mono B (sdiff_subset.trans hEA) hz
  have := acc_inter_open (hU z) hz (hUx z hz.1).1
  have hem : U z ∩ (E \ ⋃ x ∈ acc B A, U x) = ∅ := by
    rw [eq_empty_iff_forall_notMem]
    rintro y ⟨hy, _, hy'⟩
    exact hy' (mem_biUnion hzA hy)
  rw [hem, acc_empty] at this
  exact this

/-- The set `H` is the set of complete accumulation points in `B` of each member of a sequence of
pairwise disjoint large sets, whose large subsets have complete accumulation points. -/
def Approachable (κ : Cardinal.{0}) (B H : Set X) : Prop :=
  ∃ A : ℕ → Set X, (∀ i j, i ≠ j → Disjoint (A i) (A j)) ∧ ∀ j, A j ⊆ B ∧ κ ≤ #(A j) ∧
    cacc κ B (A j) = H ∧ ∀ E ⊆ A j, κ ≤ #E → (cacc κ B E).Nonempty

/-- A large set with few accumulation points has an approachable set of accumulation points. -/
theorem exists_approachable (hκ : κ.IsRegular) (hB : ExtentLE κ B) {A : Set X} (hAB : A ⊆ B)
    (hA : #(acc B A) < κ) (hAκ : κ ≤ #A) :
    ∃ H ⊆ cacc κ B A, H.Nonempty ∧ Approachable κ B H := by
  classical
  obtain ⟨g⟩ : #(κ.ord.ToType × κ.ord.ToType) ≤ #A := by
    rw [mk_prod, lift_id, mk_ord_toType, mul_eq_self hκ.aleph0_le]
    exact hAκ
  let P : κ.ord.ToType → Set X := fun ν ↦ range fun t ↦ (g (ν, t)).val
  have hPA : ∀ ν, P ν ⊆ A := fun ν ↦ range_subset_iff.mpr fun t ↦ (g (ν, t)).property
  have hPd : ∀ ν ν', ∀ x ∈ P ν, x ∈ P ν' → ν = ν' := by
    rintro ν ν' _ ⟨t, rfl⟩ ⟨t', h⟩
    exact (congrArg Prod.fst (g.injective (Subtype.ext h))).symm
  have hPκ : ∀ ν, κ ≤ #(P ν) := fun ν ↦ by
    rw [mk_range_eq _ (fun t t' h ↦ congrArg Prod.snd (g.injective (Subtype.ext h))),
      mk_ord_toType]
  let Q : κ.ord.ToType → κ.ord.ToType → Set X := fun a b ↦ ⋃ ν ∈ Ico a b, P ν
  have hQA : ∀ a b, Q a b ⊆ A := fun a b ↦ iUnion₂_subset fun ν _ ↦ hPA ν
  have hQm : ∀ a a' b b', a' ≤ a → b ≤ b' → Q a b ⊆ Q a' b' := fun a a' b b' ha hb ↦
    biUnion_mono (Ico_subset_Ico ha hb) fun _ _ ↦ subset_rfl
  have hC : #(cacc κ B A) < κ := (mk_le_mk_of_subset (cacc_subset_acc hκ.aleph0_le A)).trans_lt hA
  let H : Set X := {x ∈ B | ∀ a, ∃ b, x ∈ cacc κ B (Q a b)}
  have hs : ∀ x, ∃ a, x ∈ B → x ∉ H → ∀ b, x ∉ cacc κ B (Q a b) := by
    intro x
    by_cases hx : x ∈ B ∧ x ∉ H
    · by_contra! h
      exact hx.2 ⟨hx.1, fun a ↦ (h a).2.2⟩
    · obtain ⟨x₀, _⟩ := mk_ne_zero_iff.mp (hκ.pos.trans_le hAκ).ne'
      have : Nonempty κ.ord.ToType := mk_ne_zero_iff.mp (by rw [mk_ord_toType]; exact hκ.pos.ne')
      exact ⟨Classical.arbitrary _, fun h h' ↦ absurd ⟨h, h'⟩ hx⟩
  choose s hs using hs
  have hb : ∀ a x, ∃ b, x ∈ H → x ∈ cacc κ B (Q a b) := by
    intro a x
    by_cases hx : x ∈ H
    · obtain ⟨b, hb⟩ := hx.2 a
      exact ⟨b, fun _ ↦ hb⟩
    · exact ⟨a, fun h ↦ absurd h hx⟩
  choose b hb using hb
  obtain ⟨a₀, ha₀⟩ := exists_strict_bound_on hκ hC s
  have hF : ∀ a, ∃ c, a < c ∧ ∀ x ∈ cacc κ B A, b a x < c := by
    intro a
    obtain ⟨c, hc⟩ := exists_strict_bound_on hκ hC (b a)
    obtain ⟨c', hc'⟩ := exists_strict_bound hκ (ι := Bool)
      ((mk_lt_aleph0 (α := Bool)).trans_le hκ.aleph0_le) fun i ↦ if i then a else c
    exact ⟨c', by simpa using hc' true, fun x hx ↦ (hc x hx).trans (by simpa using hc' false)⟩
  choose F hF hFb using hF
  let e : ℕ → κ.ord.ToType := fun n ↦ F^[n] a₀
  have he : ∀ n, e (n + 1) = F (e n) := fun n ↦ iterate_succ_apply' F n _
  have hmono : StrictMono e := strictMono_nat_of_lt_succ fun n ↦ by
    rw [he]
    exact hF _
  have hHC : ∀ a b, cacc κ B (Q a b) ⊆ cacc κ B A := fun a b ↦ cacc_mono (hQA a b)
  have heq : ∀ j, cacc κ B (Q (e j) (e (j + 1))) = H := by
    intro j
    apply Subset.antisymm
    · intro x hx
      by_contra hxH
      refine hs x hx.1 hxH (e (j + 1)) (cacc_mono (hQm _ _ _ _ ?_ le_rfl) hx)
      exact (ha₀ x (hHC _ _ hx)).le.trans (hmono.monotone (Nat.zero_le j))
    · intro x hx
      refine cacc_mono (hQm _ _ _ _ le_rfl ?_) (hb (e j) x hx)
      rw [he]
      exact (hFb (e j) x (hHC _ _ (hb (e j) x hx))).le
  have hκQ : ∀ j, κ ≤ #(Q (e j) (e (j + 1))) := fun j ↦ (hPκ (e j)).trans
    (mk_le_mk_of_subset (subset_biUnion_of_mem (u := P)
      (show e j ∈ Ico (e j) (e (j + 1)) from ⟨le_rfl, hmono j.lt_succ_self⟩)))
  refine ⟨H, ?_, ?_, fun j ↦ Q (e j) (e (j + 1)), ?_, fun j ↦ ⟨(hQA _ _).trans hAB, hκQ j, heq j,
    fun E hE ↦ cacc_nonempty hκ hB hAB hA (hE.trans (hQA _ _))⟩⟩
  · rw [← heq 0]
    exact hHC _ _
  · rw [← heq 0]
    exact cacc_nonempty hκ hB hAB hA (hQA _ _) (hκQ 0)
  · have hlt : ∀ i j, i < j → Disjoint (Q (e i) (e (i + 1))) (Q (e j) (e (j + 1))) := by
      intro i j hij
      rw [disjoint_left]
      intro x hx hx'
      obtain ⟨ν, hν, hxν⟩ := mem_iUnion₂.mp hx
      obtain ⟨ν', hν', hxν'⟩ := mem_iUnion₂.mp hx'
      obtain rfl := hPd _ _ x hxν hxν'
      exact (hν.2.trans_le ((hmono.monotone hij).trans hν'.1)).false
    intro i j hij
    rcases hij.lt_or_gt with h | h
    exacts [hlt i j h, (hlt j i h).symm]

/-- If every nonempty relatively open part of `B` contains a large set with few accumulation points,
then `B` has infinitely many pairwise disjoint dense subsets. -/
theorem res_nat_of_small_acc [RegularSpace X] (hκ : κ.IsRegular) (hκ₀ : ℵ₀ < κ) (hBκ : #B ≤ κ)
    (hB : ExtentLE κ B)
    (h : ∀ U, IsOpen U → (U ∩ B).Nonempty → ∃ A ⊆ U ∩ B, κ ≤ #A ∧ #(acc B A) < κ) : Res ℕ B := by
  classical
  obtain ⟨S, hS, hd, hm⟩ := exists_maximal_family fun H : Set X ↦
    H.Nonempty ∧ Approachable κ B H
  have hS' : ∀ H : S, Approachable κ B H.val := fun H ↦ (hS H.val H.property).2
  choose A hAd hA using hS'
  have hSB : ∀ H : S, H.val ⊆ B := fun H ↦ by
    rw [← (hA H 0).2.2.1]
    exact fun x hx ↦ hx.1
  have hpt : ∀ H : S, H.val.Nonempty := fun H ↦ (hS H.val H.property).1
  choose p hp using hpt
  have hpi : Injective fun H : S ↦ (⟨p H, hSB H (hp H)⟩ : B) := fun H G hHG ↦ Subtype.ext
    (hd _ H.property _ G.property ⟨p H, hp H, by
      rw [show p H = p G from congrArg Subtype.val hHG]
      exact hp G⟩)
  obtain ⟨r⟩ : #S ≤ #κ.ord.ToType := by
    rw [mk_ord_toType]
    exact (mk_le_of_injective hpi).trans hBκ
  let C : S → ℕ → Set X := fun H j ↦ A H j \ ⋃ q : {G : S // r G < r H} × ℕ, A q.1.val q.2
  have hsm : ∀ H j, #(A H j ∩ ⋃ q : {G : S // r G < r H} × ℕ, A q.1.val q.2 : Set X) < κ := by
    intro H j
    rw [inter_iUnion]
    refine (card_iUnion_lt_iff_forall_of_isRegular hκ ?_).mpr fun q ↦ ?_
    · have h1 : #{G : S // r G < r H} < κ := by
        refine lt_of_le_of_lt (b := #(Iio (r H))) ?_ (by simpa using mk_Iio_lt (r H) (by simp))
        exact mk_le_of_injective (f := fun G ↦ (⟨r G.val, G.property⟩ : Iio (r H)))
          fun G G' h ↦ Subtype.ext (r.injective (congrArg Subtype.val h))
      rw [mk_prod, lift_id, lift_id, mk_nat]
      exact mul_lt_of_lt hκ.aleph0_le h1 hκ₀
    · by_contra! hle
      obtain ⟨x, hx⟩ := (hA H j).2.2.2 _ inter_subset_left hle
      have h1 : x ∈ H.val := by
        rw [← (hA H j).2.2.1]
        exact cacc_mono inter_subset_left hx
      have h2 : x ∈ q.1.val.val := by
        rw [← (hA q.1.val q.2).2.2.1]
        exact cacc_mono inter_subset_right hx
      have h3 : H = q.1.val := Subtype.ext (hd _ H.property _ q.1.val.property ⟨x, h1, h2⟩)
      have h4 := q.1.property
      rw [← h3] at h4
      exact h4.false
  refine ⟨fun j ↦ ⋃ H, C H j, fun i j hij ↦ ?_, fun j ↦ ⟨iUnion_subset fun H ↦
    sdiff_subset.trans (hA H j).1, fun x hx ↦ mem_closure_iff.mpr fun U hU hxU ↦ ?_⟩⟩
  · rw [disjoint_left]
    intro x hx hx'
    obtain ⟨H, hxH⟩ := mem_iUnion.mp hx
    obtain ⟨G, hxG⟩ := mem_iUnion.mp hx'
    rcases lt_trichotomy (r H) (r G) with h | h | h
    · exact hxG.2 (mem_iUnion.mpr ⟨(⟨H, h⟩, i), hxH.1⟩)
    · obtain rfl := r.injective h
      exact disjoint_left.mp (hAd H i j hij) hxH.1 hxG.1
    · exact hxH.2 (mem_iUnion.mpr ⟨(⟨G, h⟩, j), hxG.1⟩)
  · obtain ⟨t, ht, htc, htU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hxU)
    obtain ⟨E, hE, hEκ, hEa⟩ := h (interior t) isOpen_interior
      ⟨x, mem_interior_iff_mem_nhds.mpr ht, hx⟩
    obtain ⟨H, hHE, hH, hHa⟩ := exists_approachable hκ hB (hE.trans inter_subset_right) hEa hEκ
    obtain ⟨G, hG, y, hyH, hyG⟩ := hm H ⟨hH, hHa⟩ hH
    have hyU : y ∈ U := htU (closure_minimal (hE.trans (inter_subset_left.trans interior_subset))
      htc (acc_subset_closure B E (cacc_subset_acc hκ.aleph0_le E (hHE hyH))))
    have hyA : y ∈ cacc κ B (A ⟨G, hG⟩ j) := by
      rw [(hA ⟨G, hG⟩ j).2.2.1]
      exact hyG
    have hk := le_mk_diff hκ.aleph0_le (hyA.2 U hU hyU)
      (N := ⋃ q : {G' : S // r G' < r ⟨G, hG⟩} × ℕ, A q.1.val q.2)
      ((mk_le_mk_of_subset (inter_subset_inter_left _ inter_subset_right)).trans_lt
        (hsm ⟨G, hG⟩ j))
    obtain ⟨z, hz⟩ := mk_ne_zero_iff.mp (hκ.pos.trans_le hk).ne'
    exact ⟨z, hz.1.1, mem_iUnion.mpr ⟨⟨G, hG⟩, hz.1.2, hz.2⟩⟩

end TopologyByExample.OpenProblems.Resolved.ExtentResolvability
