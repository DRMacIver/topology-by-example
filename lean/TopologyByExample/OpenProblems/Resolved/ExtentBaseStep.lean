/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ExtentFrames
public import TopologyByExample.OpenProblems.Resolved.ClubSequences
import Mathlib.Tactic

/-!
# One more dense set, for sets whose size is the bound on the extent

Let `κ` be a regular uncountable cardinal and `Q` a nonempty set of `κ` points in a regular `T₁`
space, such that every subset with `κ` points has an accumulation point in `Q` and every nonempty
relatively open part of `Q` has `κ` points. If all subsets of `Q` with these properties have
`n + 1` disjoint dense subsets, then some nonempty subset of `Q` has `n + 2` disjoint dense subsets.

## References

* I. Juhász, L. Soukup, Z. Szentmiklóssy, *Regular spaces of small extent are ω-resolvable*,
  Fund. Math. 228 (2015), 27–46, Theorem 3.1, Case 1.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Cardinal Filter Topology Order

namespace TopologyByExample.OpenProblems.Resolved.ExtentResolvability

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

/-- If a dense set is covered by finitely many sets, then one of them is dense in some nonempty
relatively open part. -/
theorem exists_somewhere_dense {m : ℕ} {T D : Set X} (hT : T.Nonempty) (hTD : T ⊆ closure D)
    (P : Fin m → Set X) (hP : D ⊆ ⋃ i, P i) :
    ∃ i, ∃ G, IsOpen G ∧ (G ∩ T).Nonempty ∧ G ∩ T ⊆ closure (D ∩ P i) := by
  classical
  by_contra! h
  have key : ∀ s : Finset (Fin m), ∀ G, IsOpen G → (G ∩ T).Nonempty →
      ¬ G ∩ T ⊆ closure (⋃ i ∈ s, D ∩ P i) := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      rintro G _ ⟨x, hx⟩ hsub
      simpa using hsub hx
    | insert a s _ ih =>
      intro G hG hne hsub
      obtain ⟨x, hx, hxa⟩ := not_subset.mp (h a G hG hne)
      refine ih (G ∩ (closure (D ∩ P a))ᶜ) (hG.inter isClosed_closure.isOpen_compl)
        ⟨x, ⟨hx.1, hxa⟩, hx.2⟩ fun y hy ↦ ?_
      have := hsub ⟨hy.1.1, hy.2⟩
      rw [Finset.set_biUnion_insert, closure_union] at this
      exact this.resolve_left hy.1.2
  refine key Finset.univ univ isOpen_univ (by simpa using hT) fun x hx ↦ ?_
  refine closure_mono (fun y hy ↦ ?_) (hTD hx.2)
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hP hy)
  exact mem_biUnion (Finset.mem_univ i) ⟨hy, hi⟩

/-- A set with `n + 1` disjoint dense subsets is covered by such subsets. -/
theorem Res.exists_cover {n : ℕ} {T : Set X} (h : Res (Fin (n + 1)) T) :
    ∃ P : Fin (n + 1) → Set X, (∀ i j, i ≠ j → Disjoint (P i) (P j)) ∧
      (∀ i, P i ⊆ T ∧ T ⊆ closure (P i)) ∧ T ⊆ ⋃ i, P i := by
  classical
  obtain ⟨D, hD, hDT⟩ := h
  let P : Fin (n + 1) → Set X := fun i ↦ if i = 0 then T \ ⋃ j ∈ {j | j ≠ 0}, D j else D i
  have h0 : P 0 = T \ ⋃ j ∈ {j | j ≠ 0}, D j := ite_eq_left rfl
  have hne : ∀ i, i ≠ 0 → P i = D i := fun i hi ↦ ite_eq_right hi
  have hDP : ∀ i, D i ⊆ P i := by
    intro i
    by_cases hi : i = 0
    · subst hi
      rw [h0]
      refine fun x hx ↦ ⟨(hDT 0).1 hx, fun hx' ↦ ?_⟩
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hx'
      exact disjoint_left.mp (hD 0 j (Ne.symm hj)) hx hxj
    · rw [hne i hi]
  have hd0 : ∀ i, i ≠ 0 → Disjoint (P 0) (P i) := fun i hi ↦ by
    rw [h0, hne i hi]
    exact disjoint_left.mpr fun x hx hx' ↦ hx.2 (mem_biUnion (show i ∈ {j | j ≠ 0} from hi) hx')
  refine ⟨P, fun i j hij ↦ ?_, fun i ↦ ⟨?_, (hDT i).2.trans (closure_mono (hDP i))⟩, fun x hx ↦ ?_⟩
  · by_cases hi : i = 0
    · subst hi
      exact hd0 j hij.symm
    · by_cases hj : j = 0
      · subst hj
        exact (hd0 i hi).symm
      · rw [hne i hi, hne j hj]
        exact hD i j hij
  · by_cases hi : i = 0
    · subst hi
      rw [h0]
      exact sdiff_subset
    · rw [hne i hi]
      exact (hDT i).1
  · by_cases h : x ∈ ⋃ j ∈ {j | j ≠ 0}, D j
    · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
      exact mem_iUnion.mpr ⟨j, hDP j hxj⟩
    · exact mem_iUnion.mpr ⟨0, by rw [h0]; exact ⟨hx, h⟩⟩

variable [T3Space X]

/-- The set of accumulation points of a spread out set is in the class. -/
theorem SpreadOut.large_acc (hκ : κ.IsRegular) {T E : Set X} (hT : ExtentLE κ T)
    (hA : ∀ A ⊆ T, κ ≤ #A → κ ≤ #(acc T A)) (hE : SpreadOut κ T E) : Large κ (acc T E) where
  extent := hT.of_closed (acc_subset T E) fun x hx hxc ↦
    cacc_subset_acc hκ.aleph0_le E ⟨hx, fun U hU hxU ↦ by
      obtain ⟨y, hyU, hy⟩ := mem_closure_iff.mp hxc U hU hxU
      exact hE.le_inter hU hy hyU⟩
  dispersed := by
    rintro U hU ⟨x, hxU, hx⟩
    obtain ⟨V, hV, hxV, hVU⟩ := exists_open_closure_subset hU hxU
    refine (hA (V ∩ E) (inter_subset_right.trans hE.subset) (hE.le_inter hV hx hxV)).trans
      (mk_le_mk_of_subset fun y hy ↦ ⟨hVU ?_, acc_mono T inter_subset_right hy⟩)
    exact closure_mono inter_subset_left (acc_subset_closure T _ hy)

/-- If no small set is dense in a relatively open part and the set has no nonempty subset with two
disjoint dense subsets, then it contains spread out sets. -/
theorem exists_spreadOut (hκ : κ.IsRegular) (hκ₀ : ℵ₀ < κ) {c : Cardinal.{0}} (hc : c.ord.cof = κ)
    {ρ : X → c.ord.cof.ord.ToType} {T D S : Set X} (hDT : D ⊆ T) (hT : ExtentLE κ T)
    (ha : ∀ i, #{x ∈ T | ρ x ≤ i} < κ)
    (hb : ∀ x ∈ T, ∀ E ⊆ T, #E < κ → (∀ y ∈ E, ρ x < ρ y) → x ∉ closure E)
    (hl : ∀ x ∈ T, x ∉ closure {z ∈ D | ρ z < ρ x}) (hSD : S ⊆ D) (hS : κ ≤ #S)
    (hres : ∀ B ⊆ S, B.Nonempty → ¬ Res (Fin 2) B) : ∃ E ⊆ S, SpreadOut κ T E := by
  classical
  have hreg : c.ord.cof.IsRegular := hc ▸ hκ
  let I := c.ord.cof.ord.ToType
  have := isRegularCardinalOrder hreg
  have hcof : cof I = κ := (cof_toType hreg).trans hc
  obtain ⟨x₀, _⟩ := mk_ne_zero_iff.mp (hκ.pos.trans_le hS).ne'
  have : Nonempty X := ⟨x₀⟩
  obtain ⟨e, he⟩ := exists_recursion (ι := I) (β := X)
    (fun a G p ↦ p ∈ S ∧ ∀ b < a, ρ (G b) < ρ p)
    (fun a G G' h p hp ↦ ⟨hp.1, fun b hb ↦ by rw [← h b hb]; exact hp.2 b hb⟩)
    (fun a G _ ↦ by
      obtain ⟨b, hb⟩ := exists_strict_bound hreg (ι := Iio a) (mk_Iio_toType a) fun j ↦ ρ (G j.val)
      obtain ⟨p, hp, hpb⟩ : ∃ p ∈ S, b < ρ p := by
        by_contra! h
        have hsub : S ⊆ {x ∈ T | ρ x ≤ b} := fun p hp ↦ ⟨hDT (hSD hp), h p hp⟩
        exact hS.not_gt ((mk_le_mk_of_subset hsub).trans_lt (ha b))
      exact ⟨p, hp, fun j hj ↦ (hb ⟨j, hj⟩).trans hpb⟩)
  have hmono : StrictMono (ρ ∘ e) := fun a b hab ↦ (he b).2 a hab
  have heT : ∀ a, e a ∈ T := fun a ↦ hDT (hSD (he a).1)
  have hleft : ∀ a, e a ∉ closure (e '' Iio a) := fun a h ↦ by
    refine hl (e a) (heT a) (closure_mono ?_ h)
    rintro _ ⟨b, hb, rfl⟩
    exact ⟨hSD (he b).1, hmono hb⟩
  rcases exists_discrete_or_res (by rw [hcof]; exact hκ₀) hleft with ⟨P, hP, hd⟩ | ⟨B, hB, hne, h⟩
  · have hPS : e '' P ⊆ S := by
      rintro _ ⟨a, _, rfl⟩
      exact (he a).1
    have hi : InjOn ρ (e '' P) := by
      rintro _ ⟨a, _, rfl⟩ _ ⟨b, _, rfl⟩ h
      rw [hmono.injective h]
    refine ⟨e '' P, hPS, hPS.trans (hSD.trans hDT), ?_, ?_, fun E hE hEκ ↦ ?_, fun E hE hEκ ↦ ?_⟩
    · rw [mk_image_eq (hmono.injective.of_comp), ← hcof]
      exact cof_le hP
    · rw [disjoint_left]
      rintro _ ⟨a, haP, rfl⟩ h
      refine hd a haP (closure_mono ?_ (mem_closure_iff_clusterPt.mpr
        (accPt_principal_iff_clusterPt.mp h.2)))
      rintro _ ⟨⟨b, hb, rfl⟩, hne⟩
      exact ⟨b, ⟨hb, fun h ↦ hne (congrArg e h)⟩, rfl⟩
    · exact acc_eq_empty_of_injOn hDT hb hl (hE.trans (hPS.trans hSD)) (hi.mono hE) hEκ
    · exact hT E (hE.trans (hPS.trans (hSD.trans hDT))) hEκ
  · exact absurd h (hres B (hB.trans (range_subset_iff.mpr fun a ↦ (he a).1)) hne)

/-- One more dense set, when the set has as many points as the bound on the extent. -/
theorem exists_res_succ_of_eq (hκ : κ.IsRegular) (hκ₀ : ℵ₀ < κ) {Q₀ : Set X} (hQ₀ : #Q₀ ≤ κ)
    (hne₀ : Q₀.Nonempty) (hL₀ : Large κ Q₀) (n : ℕ)
    (hn : ∀ A ⊆ Q₀, Large κ A → Res (Fin (n + 1)) A) :
    ∃ B ⊆ Q₀, B.Nonempty ∧ Res (Fin (n + 2)) B := by
  classical
  by_contra! hno₀
  -- large sets have many accumulation points
  obtain ⟨U₀, hU₀, hUQ₀, hUA⟩ : ∃ U, IsOpen U ∧ (U ∩ Q₀).Nonempty ∧
      ∀ A ⊆ U ∩ Q₀, κ ≤ #A → κ ≤ #(acc Q₀ A) := by
    by_contra! h
    exact hno₀ Q₀ subset_rfl hne₀ ((res_nat_of_small_acc hκ hκ₀ hQ₀ hL₀.extent h).fin_of_nat _)
  obtain ⟨x₁, hx₁U, hx₁Q⟩ := hUQ₀
  obtain ⟨V₁, hV₁, hxV₁, hVU₁⟩ := exists_open_closure_subset hU₀ hx₁U
  let Q := closure (V₁ ∩ Q₀) ∩ Q₀
  have hQQ₀ : Q ⊆ Q₀ := inter_subset_right
  have hQU : Q ⊆ U₀ ∩ Q₀ := fun x hx ↦ ⟨hVU₁ (closure_mono inter_subset_left hx.1), hx.2⟩
  have hQc : ∀ x ∈ Q₀, x ∈ closure Q → x ∈ Q := fun x hx hxc ↦
    ⟨closure_minimal inter_subset_left isClosed_closure hxc, hx⟩
  have hno : ∀ B ⊆ Q, B.Nonempty → ¬ Res (Fin (n + 2)) B := fun B hB ↦ hno₀ B (hB.trans hQQ₀)
  have hQL : Large κ Q := hL₀.closure_inter hV₁
  have hQκ : #Q ≤ κ := (mk_le_mk_of_subset hQQ₀).trans hQ₀
  have hQne : Q.Nonempty := ⟨x₁, subset_closure ⟨hxV₁, hx₁Q⟩, hx₁Q⟩
  have hQA : ∀ A ⊆ Q, κ ≤ #A → κ ≤ #(acc Q A) := fun A hA hAκ ↦
    (hUA A (hA.trans hQU) hAκ).trans (mk_le_mk_of_subset fun x hx ↦
      ⟨hQc x hx.1 (closure_mono hA (acc_subset_closure Q₀ A hx)), hx.2⟩)
  -- small sets are nowhere dense
  have hnd : ∀ Y ⊆ Q, #Y < κ → ∀ G, IsOpen G → (G ∩ Q).Nonempty → ¬ G ∩ Q ⊆ closure Y := by
    rintro Y hYQ hYκ G hG ⟨x, hxG, hxQ⟩ hGY
    obtain ⟨G₀, hG₀, hxG₀, hGG₀⟩ := exists_open_closure_subset hG hxG
    let B := closure (G₀ ∩ Q) ∩ Q
    have hBL : Large κ B := hQL.closure_inter hG₀
    have hbig : ∀ U, IsOpen U → (U ∩ B).Nonempty → κ ≤ #(U ∩ (B \ Y) : Set X) := by
      intro U hU hUB
      have h := le_mk_diff (N := Y) hκ.aleph0_le (hBL.dispersed U hU hUB)
        ((mk_le_mk_of_subset inter_subset_right).trans_lt hYκ)
      exact h.trans (mk_le_mk_of_subset fun y hy ↦ ⟨hy.1.1, hy.1.2, hy.2⟩)
    have hBY : Large κ (B \ Y) := by
      refine ⟨fun A hA hAκ ↦ ?_, fun U hU ⟨y, hyU, hy⟩ ↦ hbig U hU ⟨y, hyU, hy.1⟩⟩
      have hAB : A ⊆ B := hA.trans sdiff_subset
      obtain ⟨y, hy, hyY⟩ : ∃ y ∈ acc Q A, y ∉ Y := by
        by_contra! h
        exact ((hQA A (hAB.trans inter_subset_right) hAκ).trans (mk_le_mk_of_subset h)).not_gt hYκ
      exact ⟨y, ⟨⟨closure_minimal (hAB.trans inter_subset_left) isClosed_closure
        (acc_subset_closure Q A hy), hy.1⟩, hyY⟩, hy.2⟩
    refine hno B inter_subset_right ⟨x, subset_closure ⟨hxG₀, hxQ⟩, hxQ⟩
      ((hn _ (sdiff_subset.trans (inter_subset_right.trans hQQ₀)) hBY).succ (B := B ∩ Y)
        (disjoint_left.mpr fun y hy hy' ↦ hy.2 hy'.2) sdiff_subset inter_subset_left ?_ ?_)
    · intro y hy
      rw [mem_closure_iff]
      intro U hU hyU
      obtain ⟨z, hz⟩ := mk_ne_zero_iff.mp (hκ.pos.trans_le (hbig U hU ⟨y, hyU, hy⟩)).ne'
      exact ⟨z, hz⟩
    · refine inter_subset_left.trans (closure_minimal ?_ isClosed_closure)
      intro y hy
      have h : y ∈ closure (G₀ ∩ Y) :=
        hG₀.inter_closure ⟨hy.1, hGY ⟨hGG₀ (subset_closure hy.1), hy.2⟩⟩
      have hsub : G₀ ∩ Y ⊆ B ∩ Y := fun z hz ↦
        ⟨⟨subset_closure ⟨hz.1, hYQ hz.2⟩, hYQ hz.2⟩, hz.2⟩
      exact closure_mono hsub h
  -- the frame
  obtain ⟨V, T, D, ρ, hV, hVQ, hVT, hTV, hTQ, hTc, hDT, hTD, ha', hb, hl⟩ :=
    exists_frame hκ le_rfl hQκ hQne fun B hB hB' h ↦ hno B hB hB' (h.fin_of_nat _)
  have ha : ∀ i, #{x ∈ T | ρ x ≤ i} < κ := fun i ↦ by
    refine (mk_le_mk_of_subset ?_).trans_lt (ha' i)
    exact fun x hx ↦ ⟨hTQ hx.1, hx.2⟩
  have hTL : ExtentLE κ T := hQL.extent.of_closed hTQ hTc
  have hTLarge : Large κ T := ⟨hTL, hQL.dispersed.of_regular hV hVT hTV⟩
  have hTne : T.Nonempty := hVQ.mono hVT
  have hTA : ∀ A ⊆ T, κ ≤ #A → κ ≤ #(acc T A) := fun A hA hAκ ↦
    (hQA A (hA.trans hTQ) hAκ).trans (mk_le_mk_of_subset fun x hx ↦
      ⟨hTc x hx.1 (closure_mono hA (acc_subset_closure Q A hx)), hx.2⟩)
  obtain ⟨P, hPd, hP, hPT⟩ := (hn T (hTQ.trans hQQ₀) hTLarge).exists_cover
  obtain ⟨i₀, G, hG, hGT, hGS⟩ := exists_somewhere_dense hTne hTD P (hDT.trans hPT)
  let S := D ∩ P i₀
  have hSD : S ⊆ D := inter_subset_left
  have hST : S ⊆ T := hSD.trans hDT
  -- no part of `S` has two disjoint dense subsets
  have hS2 : ∀ G' ⊆ G, IsOpen G' → (G' ∩ T).Nonempty → ¬ Res (Fin 2) (G' ∩ S) := by
    intro G' hG'G hG' hne h
    have hrest : Res (Fin n) (⋃ i : Fin n, G' ∩ P (i₀.succAbove i)) := by
      refine ⟨fun i ↦ G' ∩ P (i₀.succAbove i), fun i j hij ↦
        (hPd _ _ (Fin.succAbove_right_injective.ne hij)).mono inter_subset_right inter_subset_right,
        fun i ↦ ⟨subset_iUnion (fun i ↦ G' ∩ P (i₀.succAbove i)) i, iUnion_subset fun j ↦ ?_⟩⟩
      exact (inter_subset_inter_right _ (hP _).1).trans (inter_subset_closure_inter hG' (hP _).2)
    obtain ⟨E, hE, hET⟩ := h
    obtain ⟨R, hR, hRT⟩ := hrest
    have hdis : ∀ i j, Disjoint (R i) (E j) := fun i j ↦ by
      rw [disjoint_left]
      intro x hx hx'
      obtain ⟨k, _, hk⟩ := mem_iUnion.mp ((hRT i).1 hx)
      exact disjoint_left.mp (hPd _ _ (Fin.succAbove_ne i₀ k)) hk ((hET j).1 hx').2.2
    have hd1 : G' ∩ T ⊆ closure (G' ∩ S) := fun x hx ↦
      hG'.inter_closure ⟨hx.1, hGS ⟨hG'G hx.1, hx.2⟩⟩
    have hsum : Res (Fin n ⊕ Fin 2) (G' ∩ T) := by
      refine ⟨Sum.elim R E, ?_, ?_⟩
      · rintro (i | i) (j | j) hij
        · exact hR i j fun h ↦ hij (by rw [h])
        · exact hdis i j
        · exact (hdis j i).symm
        · exact hE i j fun h ↦ hij (by rw [h])
      · rintro (i | i)
        · refine ⟨(hRT i).1.trans (iUnion_subset fun j ↦ inter_subset_inter_right _ (hP _).1), ?_⟩
          refine Subset.trans ?_ (closure_minimal (hRT i).2 isClosed_closure)
          exact (inter_subset_closure_inter hG' (hP (i₀.succAbove i)).2).trans
            (closure_mono (subset_iUnion (fun i ↦ G' ∩ P (i₀.succAbove i)) i))
        · exact ⟨(hET i).1.trans (inter_subset_inter_right _ hST),
            hd1.trans (closure_minimal (hET i).2 isClosed_closure)⟩
    exact hno (G' ∩ T) (inter_subset_right.trans hTQ) hne
      (hsum.comp finSumFinEquiv.symm finSumFinEquiv.symm.injective)
  obtain ⟨G₁', hG₁', hG₁S', hG₁2'⟩ := exists_open_of_not_res (hS2 G subset_rfl hG hGT)
  let G₁ := G₁' ∩ G
  have hG₁ : IsOpen G₁ := hG₁'.inter hG
  have hG₁2 : ∀ B ⊆ G₁ ∩ S, B.Nonempty → ¬ Res (Fin 2) B := fun B hB ↦
    hG₁2' B (hB.trans fun x hx ↦ ⟨hx.1.1, hx.1.2, hx.2⟩)
  have hG₁S : (G₁ ∩ S).Nonempty := by
    obtain ⟨x, hx, hxG, hxS⟩ := hG₁S'
    exact ⟨x, ⟨hx, hxG⟩, hxS⟩
  have hG₁dense : ∀ G' ⊆ G₁, IsOpen G' → G' ∩ T ⊆ closure (G' ∩ S) := fun G' hG'G hG' x hx ↦
    hG'.inter_closure ⟨hx.1, hGS ⟨(hG'G hx.1).2, hx.2⟩⟩
  -- spread out sets exist everywhere
  have hsp : ∀ G' ⊆ G₁, IsOpen G' → (G' ∩ T).Nonempty → ∃ E ⊆ G' ∩ S, SpreadOut κ T E := by
    rintro G' hG'G hG' ⟨x, hxG', hxT⟩
    refine exists_spreadOut hκ hκ₀ hκ.cof_ord hDT hTL ha hb hl (inter_subset_right.trans hSD) ?_
      fun B hB ↦ hG₁2 B (hB.trans (inter_subset_inter_left _ hG'G))
    by_contra! hlt
    obtain ⟨y, hyG', hyV, hyQ⟩ := mem_closure_iff.mp (hTV hxT) G' hG' hxG'
    refine hnd (G' ∩ S) (inter_subset_right.trans (hST.trans hTQ)) hlt (G' ∩ V) (hG'.inter hV)
      ⟨y, ⟨hyG', hyV⟩, hyQ⟩ fun z hz ↦ ?_
    exact hG₁dense G' hG'G hG' ⟨hz.1.1, hVT ⟨hz.1.2, hz.2⟩⟩
  by_cases hcase : ∀ G' ⊆ G₁, IsOpen G' → (G' ∩ T).Nonempty →
      ∃ E ⊆ G' ∩ S, SpreadOut κ T E ∧ acc T E ∩ S = ∅
  · -- the complement of `S` has `n + 1` disjoint dense subsets
    have hloc : ∀ U, IsOpen U → (U ∩ (G₁ ∩ T)).Nonempty →
        ∃ C ⊆ U ∩ ((G₁ ∩ T) \ S), C.Nonempty ∧ Res (Fin (n + 1)) C := by
      rintro U hU ⟨x, hxU, hxG, hxT⟩
      obtain ⟨W, hW, hxW, hWU⟩ := exists_open_closure_subset (hU.inter hG₁) ⟨hxU, hxG⟩
      obtain ⟨E, hE, hEs, hES⟩ := hcase W (subset_closure.trans (hWU.trans inter_subset_right)) hW
        ⟨x, hxW, hxT⟩
      refine ⟨acc T E, fun y hy ↦ ?_, hEs.large E subset_rfl hEs.le,
        hn _ ((acc_subset T E).trans (hTQ.trans hQQ₀)) (hEs.large_acc hκ hTL hTA)⟩
      have := hWU (closure_mono (hE.trans inter_subset_left) (acc_subset_closure T E hy))
      refine ⟨this.1, ⟨this.2, hy.1⟩, fun hyS ↦ ?_⟩
      have h : y ∈ acc T E ∩ S := ⟨hy, hyS⟩
      rw [hES] at h
      exact h
    refine hno (G₁ ∩ T) (inter_subset_right.trans hTQ) (hG₁S.mono (inter_subset_inter_right _ hST))
      ((Res.of_local (A := (G₁ ∩ T) \ S) fun U hU ⟨x, hxU, hx⟩ ↦ hloc U hU ⟨x, hxU, hx.1⟩).succ
        (B := G₁ ∩ S) (disjoint_left.mpr fun x hx hx' ↦ hx.2 hx'.2) sdiff_subset
        (inter_subset_inter_right _ hST) (fun x hx ↦ ?_) (hG₁dense G₁ subset_rfl hG₁))
    rw [mem_closure_iff]
    intro U hU hxU
    obtain ⟨C, hC, ⟨y, hy⟩, _⟩ := hloc U hU ⟨x, hxU, hx⟩
    exact ⟨y, hC hy⟩
  · push Not at hcase
    obtain ⟨G₂, hG₂G, hG₂, hG₂T, hG₂E⟩ := hcase
    have hG₂S : (G₂ ∩ S).Nonempty := by
      obtain ⟨x, hx⟩ := hG₂T
      exact closure_nonempty_iff.mp ⟨x, hG₁dense G₂ hG₂G hG₂ hx⟩
    refine hG₁2 (G₂ ∩ S) (inter_subset_inter_left _ hG₂G) hG₂S (res_two_of_spreadOut hκ
      ((mk_le_mk_of_subset (inter_subset_right.trans (hST.trans hTQ))).trans hQκ) ?_)
    rintro U hU ⟨x, hxU, hxG, hxS⟩
    obtain ⟨W, hW, hxW, hWU⟩ := exists_open_closure_subset (hU.inter hG₂) ⟨hxU, hxG⟩
    have hWG : W ⊆ G₂ := subset_closure.trans (hWU.trans inter_subset_right)
    obtain ⟨E, hE, hEs⟩ := hsp W (hWG.trans hG₂G) hW ⟨x, hxW, hST hxS⟩
    have hEG : E ⊆ G₂ ∩ S := hE.trans (inter_subset_inter_left _ hWG)
    have hlarge : ∀ E' ⊆ E, κ ≤ #E' → (U ∩ acc (G₂ ∩ S) E').Nonempty := by
      intro E' hE' hE'κ
      obtain ⟨y, hy, hyS⟩ := hG₂E E' (hE'.trans hEG) (hEs.mono hE' hE'κ)
      have := hWU (closure_mono (hE'.trans (hE.trans inter_subset_left))
        (acc_subset_closure T E' hy))
      exact ⟨y, this.1, ⟨this.2, hyS⟩, hy.2⟩
    have hsub : ∀ E', acc (G₂ ∩ S) E' ⊆ acc T E' := fun E' y hy ↦ ⟨hST hy.1.2, hy.2⟩
    exact ⟨E, ⟨hEG, hEs.le, hEs.disjoint.mono_right (hsub E),
      fun E' hE' hlt ↦ subset_empty_iff.mp ((hsub E').trans (hEs.small E' hE' hlt).le),
      fun E' hE' hle ↦ (hlarge E' hE' hle).mono inter_subset_right⟩, hlarge E subset_rfl hEs.le⟩

end TopologyByExample.OpenProblems.Resolved.ExtentResolvability
