/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SmallDerivedSets
import Mathlib.Tactic

/-!
# Filtrations of sets that are not resolvable

Let `Q` be a set with at most `λ` points in a regular space, where `λ` is an infinite cardinal, and
suppose that `Q` does not have infinitely many pairwise disjoint dense subsets.

* `exists_filtration`: for every regular `θ ≤ λ`, a nonempty relatively open part of `Q` has a rank
  function into the cofinality of `λ` such that fewer than `λ` points have rank at most `i`, and no
  point is in the closure of a set of fewer than `θ` points of larger rank.
* `exists_left_separated`: for every rank function, a nonempty relatively open part of `Q` has a
  dense subset `Z` such that no point `x` of this part is in the closure of the points of `Z` whose
  rank is smaller than that of `x`.

## References

* I. Juhász, L. Soukup, Z. Szentmiklóssy, *Regular spaces of small extent are ω-resolvable*,
  Fund. Math. 228 (2015), 27–46, Lemmas 2.12 and 2.13.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Cardinal Filter Topology Order

namespace TopologyByExample.OpenProblems.Resolved.ExtentResolvability

variable {X : Type} [TopologicalSpace X]

/-- For every rank function, a set that is not resolvable into infinitely many dense sets has a
nonempty relatively open part with a dense subset `Z` such that no point of this part is in the
closure of the points of `Z` of smaller rank. -/
theorem exists_left_separated {ι : Type} [LinearOrder ι] [WellFoundedLT ι] (ρ : X → ι) {Y : Set X}
    (hY : ¬ Res ℕ Y) : ∃ U, IsOpen U ∧ (U ∩ Y).Nonempty ∧ ∃ Z ⊆ U ∩ Y, U ∩ Y ⊆ closure Z ∧
      ∀ x ∈ U ∩ Y, x ∉ closure {z ∈ Z | ρ z < ρ x} := by
  let star : Set X → Set X := fun A ↦ {x ∈ A | x ∉ closure {z ∈ A | ρ z < ρ x}}
  have hstar : ∀ A, A ⊆ closure (star A) := by
    intro A x hx
    rw [mem_closure_iff]
    intro U hU hxU
    obtain ⟨y, ⟨hyU, hyA⟩, hmin⟩ := WellFounded.has_min (InvImage.wf ρ (wellFounded_lt (α := ι)))
      (U ∩ A) ⟨x, hxU, hx⟩
    refine ⟨y, hyU, hyA, fun hc ↦ ?_⟩
    obtain ⟨z, hzU, hzA, hz⟩ := mem_closure_iff.mp hc U hU hyU
    exact hmin z ⟨hzU, hzA⟩ hz
  let R : ℕ → Set X := fun n ↦ (fun A ↦ A \ star A)^[n] Y
  have hR : ∀ n, R (n + 1) = R n \ star (R n) := fun n ↦ iterate_succ_apply' _ n _
  have hanti : Antitone R := antitone_nat_of_succ_le fun n ↦ by
    rw [hR]
    exact sdiff_subset
  have hsR : ∀ n, star (R n) ⊆ R n := fun n x hx ↦ hx.1
  have hdis : ∀ i j, i < j → Disjoint (star (R i)) (star (R j)) := fun i j hij ↦
    disjoint_left.mpr fun x hx hx' ↦ by
      have : x ∈ R (i + 1) := hanti hij (hsR j hx')
      rw [hR] at this
      exact this.2 hx
  have hex : ∃ n, ¬ Y ⊆ closure (star (R n)) := by
    by_contra! h
    refine hY ⟨fun n ↦ star (R n), fun i j hij ↦ ?_, fun n ↦
      ⟨(hsR n).trans (hanti (Nat.zero_le n)), h n⟩⟩
    rcases hij.lt_or_gt with h | h
    exacts [hdis i j h, (hdis j i h).symm]
  classical
  obtain ⟨m, hm⟩ : ∃ m, Nat.find hex = m + 1 := Nat.exists_eq_succ_of_ne_zero fun h ↦
    (h ▸ Nat.find_spec hex) (hstar Y)
  have hbad : ¬ Y ⊆ closure (star (R (m + 1))) := hm ▸ Nat.find_spec hex
  have hgood : Y ⊆ closure (star (R m)) := by
    by_contra h
    exact Nat.find_min hex (m := m) (by omega) h
  obtain ⟨x, hxY, hx⟩ := not_subset.mp hbad
  have hcov : ∀ n, ∀ y ∈ Y, y ∉ R n → ∃ i < n, y ∈ star (R i) := by
    intro n y hy hyn
    induction n with
    | zero => exact absurd hy hyn
    | succ n ih =>
      by_cases h : y ∈ R n
      · rw [hR] at hyn
        exact ⟨n, n.lt_succ_self, by
          by_contra h'
          exact hyn ⟨h, h'⟩⟩
      · obtain ⟨i, hi, hyi⟩ := ih h
        exact ⟨i, hi.trans n.lt_succ_self, hyi⟩
  refine ⟨(closure (star (R (m + 1))))ᶜ, isClosed_closure.isOpen_compl, ⟨x, hx, hxY⟩,
    (closure (star (R (m + 1))))ᶜ ∩ star (R m), inter_subset_inter_right _
      ((hsR m).trans (hanti (Nat.zero_le m))),
    inter_subset_closure_inter isClosed_closure.isOpen_compl hgood, fun y hy hc ↦ ?_⟩
  obtain ⟨i, hi, hyi⟩ := hcov (m + 1) y hy.2 fun h ↦ hy.1 (hstar _ h)
  refine hyi.2 (closure_mono ?_ hc)
  rintro z ⟨⟨_, hz⟩, hz'⟩
  exact ⟨hanti (Nat.lt_succ_iff.mp hi) (hsR m hz), hz'⟩

omit [TopologicalSpace X] in
/-- A union of fewer than `λ` sets with fewer than `θ` points has fewer than `λ` points, when
`θ ≤ λ` is regular. -/
theorem mk_biUnion_lt {θ l : Cardinal.{0}} (hθ : θ.IsRegular) (hθl : θ ≤ l) {S : Set X}
    (hS : #S < l) {A : X → Set X} (hA : ∀ x, #(A x) < θ) : #(⋃ x ∈ S, A x : Set X) < l := by
  rcases hθl.eq_or_lt with rfl | hlt
  · exact (card_biUnion_lt_iff_forall_of_isRegular hθ hS).mpr fun x _ ↦ hA x
  · rw [biUnion_eq_iUnion]
    refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt (hθ.aleph0_le.trans hθl) hS ?_)
    exact (ciSup_le' fun x : S ↦ (hA x.val).le).trans_lt hlt

omit [TopologicalSpace X] in
/-- A union of fewer than `cf λ` sets with fewer than `λ` points has fewer than `λ` points. -/
theorem mk_iUnion_lt_of_lt_cof {l : Cardinal.{0}} (hl : ℵ₀ ≤ l) {ι : Type} (hι : #ι < l.ord.cof)
    {A : ι → Set X} (hA : ∀ i, #(A i) < l) : #(⋃ i, A i) < l :=
  (mk_iUnion_le _).trans_lt (mul_lt_of_lt hl (hι.trans_le (Ordinal.cof_ord_le l))
    (iSup_lt_of_lt_cof_ord hι hA))

theorem mk_Iio_toType {c : Cardinal.{0}} (a : c.ord.ToType) : #(Iio a) < c :=
  (mk_Iio_lt a (by simp)).trans_eq (mk_ord_toType c)

omit [TopologicalSpace X] in
/-- A set of size `λ` is the union of `cf λ` sets of size less than `λ`. -/
theorem exists_cover {l : Cardinal.{0}} (hl : ℵ₀ ≤ l) {Q : Set X} (hQ : #Q ≤ l) :
    ∃ Z : l.ord.cof.ord.ToType → Set X, (∀ i, Z i ⊆ Q ∧ #(Z i) < l) ∧ ∀ x ∈ Q, ∃ i, x ∈ Z i := by
  obtain ⟨g⟩ : #Q ≤ #l.ord.ToType := by
    rw [mk_ord_toType]
    exact hQ
  obtain ⟨s, hs, hsc⟩ := exists_cof_eq (α := l.ord.ToType)
  have hc : #l.ord.cof.ord.ToType = #s := by
    rw [mk_ord_toType, hsc, ← Ordinal.cof_type, Ordinal.type_toType]
  obtain ⟨e⟩ := Cardinal.eq.mp hc
  refine ⟨fun i ↦ {x | ∃ h : x ∈ Q, g ⟨x, h⟩ ≤ (e i).val}, fun i ↦ ⟨fun x ⟨h, _⟩ ↦ h, ?_⟩,
    fun x hx ↦ ?_⟩
  · refine lt_of_le_of_lt (b := #(Iic (e i).val)) ?_ ?_
    · exact mk_le_of_injective (f := fun x : {x | ∃ h : x ∈ Q, g ⟨x, h⟩ ≤ (e i).val} ↦
        (⟨g ⟨x.val, x.property.1⟩, x.property.2⟩ : Iic (e i).val)) fun x y h ↦
          Subtype.ext (Subtype.mk.inj (g.injective (congrArg Subtype.val h)))
    · rw [← insert_Iio]
      exact mk_insert_le.trans_lt
        (add_lt_of_lt hl (mk_Iio_toType _) (one_lt_aleph0.trans_le hl))
  · obtain ⟨c, hc, hle⟩ := hs (g ⟨x, hx⟩)
    exact ⟨e.symm ⟨c, hc⟩, hx, by rw [e.apply_symm_apply]; exact hle⟩

/-- A regular well-order can be partitioned into infinitely many cofinal sets. -/
theorem exists_cofinal_partition {c : Cardinal.{0}} (hc : c.IsRegular) :
    ∃ n : c.ord.ToType → ℕ, ∀ k, ∀ a, ∃ b, a ≤ b ∧ n b = k := by
  have h : #c.ord.ToType = #(c.ord.ToType × ℕ) := by
    rw [mk_prod, lift_id, lift_id, mk_nat, mk_ord_toType, mul_aleph0_eq hc.aleph0_le]
  obtain ⟨e⟩ := Cardinal.eq.mp h
  refine ⟨fun a ↦ (e a).2, fun k a ↦ ?_⟩
  by_contra! hlt
  have h1 : #(range fun b ↦ e.symm (b, k)) = c := by
    rw [mk_range_eq _ (fun b b' h ↦ congrArg Prod.fst (e.symm.injective h)), mk_ord_toType]
  have h2 : range (fun b ↦ e.symm (b, k)) ⊆ Iio a := by
    rintro _ ⟨b, rfl⟩
    exact not_le.mp fun h ↦ hlt _ h (by simp)
  have h3 := (mk_le_mk_of_subset h2).trans_lt (mk_Iio_toType a)
  rw [h1] at h3
  exact h3.false

/-- Every set with at most `λ` points that is not resolvable into infinitely many dense sets has a
nonempty relatively open part, together with its closure, that has a rank function into the
cofinality of `λ` such that fewer than `λ` points have rank at most `i`, and no point is in the
closure of a set of fewer than `θ` points of larger rank. -/
theorem exists_filtration [RegularSpace X] {θ l : Cardinal.{0}} (hθ : θ.IsRegular) (hθl : θ ≤ l)
    {Q : Set X} (hQ : #Q ≤ l) (hres : ¬ Res ℕ Q) :
    ∃ U, IsOpen U ∧ (U ∩ Q).Nonempty ∧ ∃ ρ : X → l.ord.cof.ord.ToType,
      (∀ i, #{x ∈ Q | ρ x ≤ i} < l) ∧ ∀ x ∈ closure U ∩ Q, ∀ E ⊆ closure U ∩ Q, #E < θ →
        (∀ y ∈ E, ρ x < ρ y) → x ∉ closure E := by
  classical
  have hl : ℵ₀ ≤ l := hθ.aleph0_le.trans hθl
  have hreg : l.ord.cof.IsRegular := isRegular_cof (isSuccLimit_ord hl)
  let I := l.ord.cof.ord.ToType
  obtain ⟨Z, hZ, hZQ⟩ := exists_cover hl hQ
  have hA : ∀ (S : Set X) (x : X), ∃ A ⊆ Q \ S, #A < θ ∧
      ((∃ E ⊆ Q \ S, #E < θ ∧ x ∈ closure E) → x ∈ closure A) := by
    intro S x
    by_cases h : ∃ E ⊆ Q \ S, #E < θ ∧ x ∈ closure E
    · obtain ⟨E, hE, hEθ, hx⟩ := h
      exact ⟨E, hE, hEθ, fun _ ↦ hx⟩
    · exact ⟨∅, empty_subset _, by simpa using hθ.pos, fun h' ↦ absurd h' h⟩
  choose A hAQ hAθ hA using hA
  let Φ : I → Set X → Set X := fun i S ↦ S ∪ Z i ∪ ⋃ x ∈ S, A S x
  obtain ⟨F, hF⟩ := exists_recursion (ι := I) (β := Set X)
    (fun i G S ↦ S = ⋃ j : Iio i, Φ j.val (G j.val))
    (fun i G G' h S hS ↦ hS.trans (iUnion_congr fun j ↦ by rw [h j.val j.property]))
    (fun i G _ ↦ ⟨_, rfl⟩)
  have hsub : ∀ i j, i < j → Φ i (F i) ⊆ F j := fun i j hij ↦ by
    rw [hF j]
    exact subset_iUnion (fun k : Iio j ↦ Φ k.val (F k.val)) ⟨i, hij⟩
  have hFsub : ∀ i, F i ⊆ Q := by
    intro i
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      rw [hF i]
      exact iUnion_subset fun j ↦ union_subset (union_subset (ih j.val j.property) (hZ j.val).1)
        (iUnion₂_subset fun x _ ↦ (hAQ _ x).trans sdiff_subset)
  have hFl : ∀ i, #(F i) < l := by
    intro i
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      rw [hF i]
      refine mk_iUnion_lt_of_lt_cof hl (mk_Iio_toType i) fun j ↦ ?_
      refine (mk_union_le _ _).trans_lt (add_lt_of_lt hl ((mk_union_le _ _).trans_lt
        (add_lt_of_lt hl (ih j.val j.property) (hZ j.val).2)) ?_)
      exact mk_biUnion_lt hθ hθl (ih j.val j.property) (hAθ _)
  have hmono : ∀ i j, i ≤ j → F i ⊆ F j := fun i j hij ↦ by
    rcases hij.eq_or_lt with rfl | hij
    exacts [subset_rfl, (subset_union_left.trans subset_union_left).trans (hsub i j hij)]
  have := isRegularCardinalOrder hreg
  have hcofI : ℵ₀ ≤ cof I := by
    rw [cof_toType hreg]
    exact hreg.aleph0_le
  have : Nonempty I := mk_ne_zero_iff.mp (by rw [mk_ord_toType]; exact hreg.pos.ne')
  have : NoMaxOrder I := (noTopOrder_iff_noMaxOrder I).1 <|
    one_lt_cof_iff.1 (one_lt_aleph0.trans_le hcofI)
  have hsucc : ∀ i : I, ∃ j, i < j ∧ ∀ k, i < k → j ≤ k := fun i ↦ by
    obtain ⟨j, hj, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := I)) (Ioi i) (exists_gt i)
    exact ⟨j, hj, fun k hk ↦ not_lt.mp (hmin k hk)⟩
  choose s hs hsle using hsucc
  obtain ⟨n, hn⟩ := exists_cofinal_partition hreg
  let R : ℕ → Set X := fun k ↦ ⋃ i ∈ {i | n i = k}, F (s i) \ F i
  have hRQ : ∀ k, R k ⊆ Q := fun k ↦ iUnion₂_subset fun i _ ↦ sdiff_subset.trans (hFsub _)
  have hRd : ∀ k k', k ≠ k' → Disjoint (R k) (R k') := by
    intro k k' hk
    rw [disjoint_left]
    intro x hx hx'
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hx'
    rcases lt_trichotomy i j with h | h | h
    · exact hxj.2 (hmono _ _ (hsle i j h) hxi.1)
    · exact hk (hi.symm.trans ((congrArg n h).trans hj))
    · exact hxi.2 (hmono _ _ (hsle j i h) hxj.1)
  obtain ⟨k, hk⟩ : ∃ k, ¬ Q ⊆ closure (R k) := by
    by_contra! h
    exact hres ⟨R, hRd, fun k ↦ ⟨hRQ k, h k⟩⟩
  obtain ⟨x₀, hx₀Q, hx₀⟩ := not_subset.mp hk
  obtain ⟨U, hU, hxU, hUR⟩ := exists_open_disjoint_closure hx₀
  have hr : ∀ x ∈ Q, ∃ i, n i = k ∧ x ∈ F i := by
    intro x hx
    obtain ⟨i, hi⟩ := hZQ x hx
    obtain ⟨j, hij, hj⟩ := hn k (s i)
    exact ⟨j, hj, hmono _ _ hij (hsub i _ (hs i) (Or.inl (Or.inr hi)))⟩
  have hr' : ∀ x, ∃ i, x ∈ Q → (n i = k ∧ x ∈ F i) ∧ ∀ j, n j = k → x ∈ F j → i ≤ j := by
    intro x
    by_cases hx : x ∈ Q
    · obtain ⟨i, hi, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := I))
        {i | n i = k ∧ x ∈ F i} (hr x hx)
      exact ⟨i, fun _ ↦ ⟨hi, fun j hj hxj ↦ not_lt.mp (hmin j ⟨hj, hxj⟩)⟩⟩
    · exact ⟨Classical.arbitrary I, fun h ↦ absurd h hx⟩
  choose ρ hρ using hr'
  refine ⟨U, hU, ⟨x₀, hxU, hx₀Q⟩, ρ, fun i ↦ ?_, fun x hx E hE hEθ hlt hxE ↦ ?_⟩
  · refine (mk_le_mk_of_subset fun x hx ↦ ?_).trans_lt (hFl i)
    exact hmono _ _ hx.2 (hρ x hx.1).1.2
  · obtain ⟨⟨hnx, hxF⟩, -⟩ := hρ x hx.2
    have hEF : E ⊆ Q \ F (ρ x) := fun y hy ↦ ⟨(hE hy).2, fun hyF ↦
      (hlt y hy).not_ge ((hρ y (hE hy).2).2 _ hnx hyF)⟩
    have hxA := hA (F (ρ x)) x ⟨E, hEF, hEθ, hxE⟩
    have hAR : A (F (ρ x)) x ⊆ R k := fun y hy ↦ mem_biUnion (show ρ x ∈ {i | n i = k} from hnx)
      ⟨hsub _ _ (hs (ρ x)) (Or.inr (mem_biUnion hxF hy)), (hAQ _ x hy).2⟩
    exact disjoint_left.mp hUR hx.1 (closure_mono hAR hxA)

end TopologyByExample.OpenProblems.Resolved.ExtentResolvability
