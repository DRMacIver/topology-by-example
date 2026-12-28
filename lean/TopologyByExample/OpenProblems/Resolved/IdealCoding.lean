/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.Opit2Ch01To17

/-!
# A coding strategy for weakly monotone ideal games under GCH

Fix an upper cone in the ideal of least size κ. Under GCH a subset of a bounded
initial segment of its enumeration in type κ takes only κ possible values as the
segment varies. These codes suffice to record the opponent's moves in pieces.
Store all codes seen so far in each reply, and cover progressively more of the
countable decomposition attached to each code.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.IdealCoding

open Opit2Ch01To17 Set
open Cardinal hiding univ
open scoped Ordinal

variable {S : Type} {I : Set (Set S)}

private theorem small_union (h : IsFreeIdeal I) {α : Type} {t : Set α} (ht : t.Finite)
    {f : α → Set S} (hf : ∀ i ∈ t, f i ∈ I) : (⋃ i ∈ t, f i) ∈ I := by
  induction t, ht using Set.Finite.induction_on with
  | empty => simpa using h.1
  | @insert a t _ _ ih =>
    rw [biUnion_insert]
    exact h.2.2.2.1 _ (hf a (mem_insert _ _)) _
      (ih fun i hi ↦ hf i (mem_insert_of_mem _ hi))

private def cone (I : Set (Set S)) (B : Set S) := {D ∈ I | B ⊆ D}

private theorem cone_infinite (h : IsFreeIdeal I) {B : Set S} (hb : B ∈ I) :
    ℵ₀ ≤ #(cone I B) := by
  by_contra! hf
  have he : (⋃ D ∈ cone I B, D) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion₂.mpr ⟨B ∪ {x}, ?_, Or.inr rfl⟩
    exact ⟨h.2.2.2.1 _ hb _ (h.2.2.2.2 x), subset_union_left⟩
  apply h.2.1
  rw [← he]
  exact small_union h (lt_aleph0_iff_set_finite.mp hf) fun _ hD ↦ hD.1

variable {W : Type} [LinearOrder W]

private abbrev Code (W : Type) [LinearOrder W] := Σ w : W, Set (Iic w)

private theorem code_bound [WellFoundedLT W] (g : Cardinals.GCH.{0})
    (hw : (#W).ord = typeLT W) (hk : ℵ₀ ≤ #W) : #(List (Code W)) ≤ #W := by
  refine (mk_list_le_max _).trans (max_le hk ?_)
  rw [Code, mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans (Cardinal.mul_le_of_le hk le_rfl (ciSup_le' ?_))
  intro i
  have hl := mk_Iic_lt i hw hk
  rcases lt_or_ge #(Iic i) ℵ₀ with h | h
  · have := lt_aleph0_iff_finite.mp h
    exact (lt_aleph0_iff_finite.mpr (inferInstanceAs (Finite (Set (Iic i))))).le.trans hk
  rw [mk_set, g _ h]
  exact Order.succ_le_of_lt hl

private theorem choose_distinct [WellFoundedLT W] {X : Type} (hw : (#W).ord = typeLT W)
    (F : W → Set X) (hf : ∀ i, #W ≤ #(F i)) :
    ∃ f : W → X, Function.Injective f ∧ ∀ i, f i ∈ F i := by
  have H (i : W) (p : ∀ j : W, j < i → X) :
      ∃ x ∈ F i, ∀ j (h : j < i), p j h ≠ x := by
    by_contra! h
    have hs : F i ⊆ range (fun j : Iio i ↦ p j j.property) := by
      intro x hx
      obtain ⟨j, hj, he⟩ := h x hx
      exact ⟨⟨j, hj⟩, he⟩
    exact ((hf i).trans ((mk_le_mk_of_subset hs).trans mk_range_le)).not_gt (mk_Iio_lt i hw)
  choose u hu hne using H
  let f := wellFounded_lt.fix (C := fun _ : W ↦ X) u
  have he (i : W) : f i = u i (fun j _ ↦ f j) := WellFounded.fix_eq _ _ _
  have hn {j i : W} (h : j < i) : f j ≠ f i := by
    rw [he i]
    exact hne i (fun j _ ↦ f j) j h
  refine ⟨f, fun i j hij ↦ ?_, fun i ↦ (he i).symm ▸ hu i _⟩
  exact le_antisymm (le_of_not_gt fun h ↦ hn h hij.symm) (le_of_not_gt fun h ↦ hn h hij)

private theorem store [WellFoundedLT W] (hw : (#W).ord = typeLT W)
    (hm : ∀ A ∈ I, #W ≤ #(cone I A)) {C : Type} (hc : #(List C) ≤ #W)
    (A : List C → Set S) (ha : ∀ l, A l ∈ I) :
    ∃ f : List C → Set S, Function.Injective f ∧ ∀ l, f l ∈ I ∧ A l ⊆ f l := by
  obtain ⟨e⟩ := hc
  obtain ⟨f, hi, hf⟩ := choose_distinct hw
    (fun w ↦ cone I (A (Function.invFun e w))) (fun _ ↦ hm _ (ha _))
  refine ⟨f ∘ e, hi.comp e.injective, fun l ↦ ?_⟩
  have ht := hf (e l)
  rw [Function.leftInverse_invFun e.injective l] at ht
  exact ht

variable {B : Set S} (e : W ≃ cone I B)

private def readCode (e : W ≃ cone I B) (c : Code W) :=
  {x : S | ∃ i ∈ c.2, x ∈ (e i.val).val}

private def encode (e : W ≃ cone I B) (w : W) (O : Set S) : Code W :=
  ⟨w, {i | (e i.val).val ⊆ O ∪ B}⟩

private theorem readable (h : IsFreeIdeal I) (hb : B ∈ I) (w : W)
    {O : Set S} (ho : O ∈ sigmaCompletion I) :
    readCode e (encode e w O) ∈ sigmaCompletion I := by
  obtain ⟨f, hf, rfl⟩ := ho
  let D := readCode e (encode e w (⋃ n, f n))
  refine ⟨fun n ↦ D ∩ (f n ∪ B), fun n ↦
    h.2.2.1 _ (h.2.2.2.1 _ (hf n) _ hb) _ inter_subset_right, ?_⟩
  refine le_antisymm (fun x hx ↦ ?_) (iUnion_subset fun _ ↦ inter_subset_left)
  obtain ⟨i, hi, hi'⟩ := id hx
  have hu : x ∈ (⋃ n, f n) ∪ B := hi hi'
  rcases hu with hu | hu
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact mem_iUnion.mpr ⟨n, hx, Or.inl hn⟩
  exact mem_iUnion.mpr ⟨0, hx, Or.inr hu⟩

private theorem record_mem {O A : Set S} (ha : A ∈ I) (ha' : A ⊆ O)
    {x : S} (hx : x ∈ A) (h : IsFreeIdeal I) (hb : B ∈ I) {w : W}
    (hw : e.symm ⟨A ∪ B, h.2.2.2.1 _ ha _ hb, subset_union_right⟩ ≤ w) :
    x ∈ readCode e (encode e w O) := by
  let d : cone I B := ⟨A ∪ B, h.2.2.2.1 _ ha _ hb, subset_union_right⟩
  refine ⟨⟨e.symm d, hw⟩, ?_, ?_⟩
  · change (e (e.symm d)).val ⊆ O ∪ B
    rw [e.apply_symm_apply]
    exact union_subset_union_left _ ha'
  change x ∈ (e (e.symm d)).val
  rw [e.apply_symm_apply]
  exact Or.inl hx

private theorem records [Nonempty W] (h : IsFreeIdeal I) (hb : B ∈ I) :
    ∃ b : ℕ → Set S → W, ∀ O : ℕ → Set S, (∀ n, O n ∈ sigmaCompletion I) →
      (∀ n, O n ⊆ O (n + 1)) →
      (⋃ n, O n) ⊆ ⋃ n, readCode e (encode e (b n (O n)) (O n)) := by
  by_cases hz : ∃ z : ℕ → W, ∀ i n, ∃ m ≥ n, i ≤ z m
  · obtain ⟨z, hz⟩ := hz
    refine ⟨fun n _ ↦ z n, fun O _ hO x hx ↦ ?_⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    have hs := h.2.2.2.2 x
    let d : cone I B := ⟨{x} ∪ B, h.2.2.2.1 _ hs _ hb, subset_union_right⟩
    obtain ⟨m, hm, hi⟩ := hz (e.symm d) n
    have ht : Monotone O := monotone_nat_of_le_succ hO
    exact mem_iUnion.mpr ⟨m, record_mem e hs (singleton_subset_iff.mpr (ht hm hn)) rfl h hb hi⟩
  have H (O : Set S) : ∃ w, O ∈ sigmaCompletion I → O ⊆ readCode e (encode e w O) := by
    by_cases ho : O ∈ sigmaCompletion I
    · obtain ⟨f, hf, rfl⟩ := ho
      let z (n : ℕ) := e.symm ⟨f n ∪ B, h.2.2.2.1 _ (hf n) _ hb, subset_union_right⟩
      push Not at hz
      obtain ⟨i, n, hi⟩ := hz z
      obtain ⟨w, hw⟩ := ((finite_lt_nat n).image z).bddAbove
      refine ⟨max i w, fun _ x hx ↦ ?_⟩
      obtain ⟨m, hm⟩ := mem_iUnion.mp hx
      apply record_mem e (hf m) (subset_iUnion f m) hm h hb
      rcases le_or_gt n m with hmn | hmn
      · exact (hi m hmn).le.trans (le_max_left _ _)
      exact (hw (mem_image_of_mem z (show m ∈ Iio n from hmn))).trans (le_max_right _ _)
    exact ⟨Classical.arbitrary W, fun ho' ↦ (ho ho').elim⟩
  choose b hb using H
  exact ⟨fun _ ↦ b, fun O hO _ ↦ iUnion_mono fun n ↦ hb _ (hO n)⟩

private theorem winning [WellFoundedLT W] [Nonempty W] (g : Cardinals.GCH.{0})
    (hw : (#W).ord = typeLT W) (hk : ℵ₀ ≤ #W)
    (hm : ∀ A ∈ I, #W ≤ #(cone I A)) (h : IsFreeIdeal I) (hb : B ∈ I)
    (e : W ≃ cone I B) : TwoWinsWMGCoding I := by
  classical
  obtain ⟨b, hcover⟩ := records e h hb
  have H (c : Code W) : ∃ p : ℕ → Set S, (∀ j, p j ∈ I) ∧
      (readCode e c ∈ sigmaCompletion I → readCode e c = ⋃ j, p j) := by
    by_cases hc : readCode e c ∈ sigmaCompletion I
    · obtain ⟨p, hp, he⟩ := hc
      exact ⟨p, hp, fun _ ↦ he⟩
    exact ⟨fun _ ↦ ∅, fun _ ↦ h.1, fun hc' ↦ (hc hc').elim⟩
  choose p hp he using H
  let A (l : List (Code W)) : Set S :=
    ⋃ c ∈ {c | c ∈ l}, ⋃ j ∈ Iic l.length, p c j
  have ha (l : List (Code W)) : A l ∈ I :=
    small_union h l.finite_toSet fun c _ ↦
      small_union h (finite_Iic _) fun j _ ↦ hp c j
  obtain ⟨f, hi, hf⟩ := store hw hm (code_bound g hw hk) A ha
  let prev (t : Option (Set S)) := t.elim [] (Function.invFun f)
  let u (n : ℕ) (O : Set S) := encode e (b n O) O
  let τ (O : Set S) (t : Option (Set S)) := f (u (prev t).length O :: prev t)
  refine ⟨τ, fun _ _ ↦ (hf _).1, fun O hO hmono ↦ ?_⟩
  let L : ℕ → List (Code W) := Nat.rec [] (fun n l ↦ u n (O n) :: l)
  have hl (n : ℕ) : (L n).length = n := by
    induction n with
    | zero => rfl
    | succ n ih => exact congrArg Nat.succ ih
  refine ⟨fun n ↦ f (L (n + 1)), rfl, fun n ↦ ?_, fun x hx ↦ ?_⟩
  · have ht : prev (some (f (L (n + 1)))) = L (n + 1) :=
      Function.leftInverse_invFun hi _
    dsimp only [τ]
    rw [ht, hl (n + 1)]
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hcover O hO hmono hx)
  rw [he _ (readable e h hb _ (hO k))] at hk
  obtain ⟨j, hj⟩ := mem_iUnion.mp hk
  have hmem (m : ℕ) (hm : k ≤ m) : u k (O k) ∈ L (m + 1) := by
    induction m, hm using Nat.le_induction with
    | base => exact List.mem_cons_self
    | succ m _ ih => exact List.mem_cons_of_mem _ ih
  let m := max k j
  refine mem_iUnion.mpr ⟨m, (hf _).2 ?_⟩
  refine mem_iUnion₂.mpr ⟨_, hmem m (le_max_left _ _), mem_iUnion₂.mpr ⟨j, ?_, hj⟩⟩
  rw [mem_Iic, hl (m + 1)]
  exact (le_max_right k j).trans (Nat.le_succ m)

/-- The positive consistency direction of TBE-OP-0992. -/
public theorem coding (g : Cardinals.GCH.{0}) :
    ScheepersWeaklyMonotonicIdealGameCodingStrategy := by
  intro S I _ h
  obtain ⟨_, ⟨B, hb, rfl⟩, hmin⟩ := wellFounded_lt.has_min
    {κ : Cardinal | ∃ B ∈ I, κ = #(cone I B)} ⟨_, ∅, h.1, rfl⟩
  let W := (#(cone I B)).ord.ToType
  have hw : #W = #(cone I B) := mk_ord_toType _
  have hk : ℵ₀ ≤ #W := (cone_infinite h hb).trans_eq hw.symm
  obtain ⟨e⟩ := Cardinal.eq.mp hw
  have : Nonempty W := ⟨e.symm ⟨B, hb, Subset.rfl⟩⟩
  refine winning g ?_ hk ?_ h hb e
  · rw [hw]
    exact (Ordinal.type_toType _).symm
  exact fun A ha ↦ hw.le.trans (le_of_not_gt (hmin _ ⟨A, ha, rfl⟩))

end TopologyByExample.OpenProblems.Resolved.IdealCoding
