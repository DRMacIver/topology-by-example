/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09
import Halbeisen.Ch09.I9_17
import Halbeisen.Ch09.I9_18
import Halbeisen.Ch09.S_ten_cardinals_uncountable_le_c

/-!
# Halbeisen 9.S.base_matrix_lemma: the Base Matrix Lemma

The item asserts that there is a shattering family `ℋ = {𝒞_ξ : ξ ∈ 𝔥}` of subsets of `[ω]^ω`, indexed by the
shattering number `𝔥`, with the following property: every infinite `X ⊆ ω` contains some member `A` of some
`𝒞_ξ` with `ξ ∈ 𝔥`. In Lean the index set `𝔥` is the set of ordinals below `shatteringNumber.ord`, and the
family is a function `C : Ordinal.{0} → Set (Set ℕ)` whose values on that index set form a shattering family
in the glossary sense, `IsShatteringFamily (C '' Set.Iio shatteringNumber.ord)`. That predicate already
requires each `C ξ` to be a mad family of cardinality `𝔠`, so `C ξ ⊆ [ω]^ω` is also stated explicitly, as the
item writes it. The covering property is stated with `infSubsets (Set.univ : Set ℕ)` for `X ∈ [ω]^ω`.

The statement is existential because the item asserts only that such a family exists; no specific object is
exhibited. Nothing is deferred and no hypothesis is added. The book's proof passes through a refining
shattering family of size `𝔥` and a claim about cardinalities of subfamilies; those belong to the proof
stage and are not part of the statement. The related result that the book cites for this lemma (Related
Result 62) is a separate item and is not used here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-! ### Auxiliary facts about almost inclusion and mad families -/

private theorem bm_almostSubset_trans {x y z : Set ℕ} (hxy : AlmostSubset x y) (hyz : AlmostSubset y z) :
    AlmostSubset x z := by
  unfold AlmostSubset at *
  refine (hxy.union hyz).subset ?_
  intro n hn
  by_cases hy : n ∈ y
  · exact Or.inr ⟨hy, hn.2⟩
  · exact Or.inl ⟨hn.1, hy⟩

private theorem bm_almostSubset_refl (x : Set ℕ) : AlmostSubset x x := by
  unfold AlmostSubset
  simp

/-- An infinite set meets some member of a mad family in an infinite set. -/
private theorem bm_exists_mem_inter_infinite {A : Set (Set ℕ)} (hA : IsMADFamily A) {y : Set ℕ}
    (hy : y.Infinite) : ∃ a ∈ A, (y ∩ a).Infinite := by
  by_contra h
  have hfin : ∀ a ∈ A, (y ∩ a).Finite := fun a ha => Set.not_infinite.1 fun hi => h ⟨a, ha, hi⟩
  have hAD : IsAlmostDisjointFamily (insert y A) := by
    refine ⟨Set.insert_subset ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hy⟩) hA.2.1.1, ?_⟩
    intro x hx z hz hxz
    rcases Set.mem_insert_iff.1 hx with hxy | hx
    · rcases Set.mem_insert_iff.1 hz with hzy | hz
      · exact absurd (hxy.trans hzy.symm) hxz
      · rw [hxy]
        exact hfin z hz
    · rcases Set.mem_insert_iff.1 hz with hzy | hz
      · unfold AlmostDisjoint
        rw [Set.inter_comm, hzy]
        exact hfin x hx
      · exact hA.2.1.2 x hx z hz hxz
  have hyA : y ∈ A := by
    rw [← hA.2.2 _ hAD (Set.subset_insert _ _)]
    exact Set.mem_insert _ _
  exact hy (by simpa using hfin y hyA)

/-- A countable sequence of sets, each infinite and almost contained in the previous one, has an infinite
pseudo-intersection. -/
private theorem bm_exists_pseudoIntersection (D : ℕ → Set ℕ) (hinf : ∀ n, (D n).Infinite)
    (hdec : ∀ n, AlmostSubset (D (n + 1)) (D n)) :
    ∃ Y : Set ℕ, Y.Infinite ∧ ∀ n, AlmostSubset Y (D n) := by
  have hle : ∀ m n, m ≤ n → AlmostSubset (D n) (D m) := by
    intro m n hmn
    induction n, hmn using Nat.le_induction with
    | base => exact bm_almostSubset_refl _
    | succ k _ ih => exact bm_almostSubset_trans (hdec k) ih
  have hE : ∀ n, {x | ∀ m ≤ n, x ∈ D m}.Infinite := by
    intro n hfin
    have hdiff : (D n \ {x | ∀ m ≤ n, x ∈ D m}).Finite := by
      refine ((Set.finite_Iic n).biUnion fun m hm => hle m n hm).subset ?_
      intro x hx
      simp only [Set.mem_sdiff, Set.mem_ofPred_eq, not_forall] at hx
      obtain ⟨hxn, m, hm, hxm⟩ := hx
      exact Set.mem_biUnion hm ⟨hxn, hxm⟩
    exact hinf n ((hfin.union hdiff).subset fun x hx => by
      by_cases h : x ∈ {x | ∀ m ≤ n, x ∈ D m}
      · exact Or.inl h
      · exact Or.inr ⟨hx, h⟩)
  choose a ha hlt using fun n => (hE n).exists_gt n
  refine ⟨Set.range a, ?_, ?_⟩
  · intro hfin
    obtain ⟨B, hB⟩ := hfin.bddAbove
    exact absurd (hB (Set.mem_range_self B)) (not_le.2 (hlt B))
  · intro m
    unfold AlmostSubset
    refine ((Set.finite_Iio m).image a).subset ?_
    rintro x ⟨⟨n, rfl⟩, hx⟩
    refine ⟨n, ?_, rfl⟩
    by_contra hn
    exact hx (ha n m (not_lt.1 hn))

/-- Every infinite set has an infinite subset with infinite complement inside it, chosen uniformly. -/
private theorem bm_exists_half : ∃ half : Set ℕ → Set ℕ, ∀ y : Set ℕ, y.Infinite →
    half y ⊆ y ∧ (half y).Infinite ∧ (y \ half y).Infinite := by
  have h : ∀ y : Set ℕ, ∃ x : Set ℕ, y.Infinite → x ⊆ y ∧ x.Infinite ∧ (y \ x).Infinite := by
    intro y
    by_cases hy : y.Infinite
    · obtain ⟨x, hxy, hs⟩ := exists_subset_splits_of_infinite hy
      exact ⟨x, fun _ => ⟨hxy, hs.1.mono Set.inter_subset_right, hs.2⟩⟩
    · exact ⟨∅, fun h => absurd h hy⟩
  choose half hhalf using h
  exact ⟨half, hhalf⟩

/-- If every value set `S a` is at least as large as the domain, there is an injective choice function. -/
private theorem bm_exists_injective_mem {α β : Type} (S : α → Set β) (hS : ∀ a, #α ≤ #(S a)) :
    ∃ g : α → β, Function.Injective g ∧ ∀ a, g a ∈ S a := by
  classical
  rcases isEmpty_or_nonempty α with hα | hα
  · exact ⟨fun a => isEmptyElim a, fun a => isEmptyElim a, fun a => isEmptyElim a⟩
  obtain ⟨a₀⟩ := hα
  obtain ⟨lo, wf, hord⟩ := Cardinal.exists_ord_eq_type_lt α
  have key : ∀ (a : α) (t : Set β), #t < #α → ∃ y, y ∈ S a ∧ y ∉ t := by
    intro a t ht
    by_contra h
    push Not at h
    exact absurd ((hS a).trans (Cardinal.mk_le_mk_of_subset h)) (not_le.2 ht)
  have hpos : #(∅ : Set β) < #α := by
    rw [Cardinal.mk_eq_zero]
    exact pos_iff_ne_zero.2 (Cardinal.mk_ne_zero_iff.2 ⟨a₀⟩)
  have : Nonempty β := ⟨(key a₀ ∅ hpos).choose⟩
  let F : ∀ a : α, (∀ b : α, b < a → β) → β := fun a rec =>
    Classical.epsilon fun y => y ∈ S a ∧ y ∉ Set.range (fun b : Set.Iio a => rec b.1 b.2)
  let g : α → β := wellFounded_lt.fix F
  have hspec : ∀ a, g a ∈ S a ∧ g a ∉ Set.range (fun b : Set.Iio a => g b.1) := by
    intro a
    have heq : g a = F a (fun b _ => g b) := wellFounded_lt.fix_eq F a
    rw [heq]
    refine Classical.epsilon_spec (key a _ ?_)
    exact Cardinal.mk_range_le.trans_lt (Cardinal.mk_Iio_lt a hord)
  refine ⟨g, ?_, fun a => (hspec a).1⟩
  intro a b hab
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · exact (hspec b).2 ⟨⟨a, h⟩, hab⟩
  · exact (hspec a).2 ⟨⟨b, h⟩, hab.symm⟩

/-! ### Facts about a refining shattering family of length `𝔥` -/

section Refining

variable {A : Ordinal.{0} → Set (Set ℕ)}

/-- A member of a later family that meets a member `P` of an earlier family in an infinite set is almost
contained in `P`. -/
private theorem bm_almostSubset_of_inter (hA : IsRefiningShatteringFamily shatteringNumber A)
    {ξ ξ' : Ordinal.{0}} (hle : ξ ≤ ξ') (hξ' : ξ' < shatteringNumber.ord) {a P : Set ℕ}
    (ha : a ∈ A ξ') (hP : P ∈ A ξ) (hinf : (a ∩ P).Infinite) : AlmostSubset a P := by
  rcases hle.lt_or_eq with hlt | rfl
  · obtain ⟨b, hb, hab⟩ := hA.2.2 ξ (hlt.trans hξ') ξ' hξ' hlt a ha
    by_cases hbP : b = P
    · exact hbP ▸ hab
    · have hfin : (b ∩ P).Finite := ((hA.1 ξ (hlt.trans hξ')).1.2.1.2 b hb P hP hbP)
      refine absurd ((hab.union hfin).subset ?_) hinf
      intro n hn
      by_cases hnb : n ∈ b
      · exact Or.inr ⟨hnb, hn.2⟩
      · exact Or.inl ⟨hn.1, hnb⟩
  · by_cases haP : a = P
    · exact haP ▸ bm_almostSubset_refl a
    · exact absurd ((hA.1 ξ hξ').1.2.1.2 a ha P hP haP) hinf

/-- Shattering passes to later families. -/
private theorem bm_shatters_mono (hA : IsRefiningShatteringFamily shatteringNumber A)
    {ξ ξ' : Ordinal.{0}} (hle : ξ ≤ ξ') (hξ' : ξ' < shatteringNumber.ord) {X : Set ℕ}
    (hX : Shatters (A ξ) X) : Shatters (A ξ') X := by
  obtain ⟨a, ha, a', ha', hne, hXa, hXa'⟩ := hX
  have hmad := (hA.1 ξ' hξ').1
  obtain ⟨b, hb, hbinf⟩ := bm_exists_mem_inter_infinite hmad hXa
  obtain ⟨b', hb', hbinf'⟩ := bm_exists_mem_inter_infinite hmad hXa'
  have hba : AlmostSubset b a := bm_almostSubset_of_inter hA hle hξ' hb ha
    (hbinf.mono (by intro n hn; exact ⟨hn.2, hn.1.2⟩))
  have hba' : AlmostSubset b' a' := bm_almostSubset_of_inter hA hle hξ' hb' ha'
    (hbinf'.mono (by intro n hn; exact ⟨hn.2, hn.1.2⟩))
  refine ⟨b, hb, b', hb', ?_, hbinf.mono (by intro n hn; exact ⟨hn.1.1, hn.2⟩),
    hbinf'.mono (by intro n hn; exact ⟨hn.1.1, hn.2⟩)⟩
  rintro rfl
  have hfin : (a ∩ a').Finite := (hA.1 ξ (hle.trans_lt hξ')).1.2.1.2 a ha a' ha' hne
  refine hbinf ((hba'.union hfin).subset ?_)
  intro n hn
  by_cases hna' : n ∈ a'
  · exact Or.inr ⟨hn.1.2, hna'⟩
  · exact Or.inl ⟨hn.2, hna'⟩

/-- The supremum of countably many indices below `𝔥` is below `𝔥`: otherwise the countably many
families at those indices would already form a shattering family. -/
private theorem bm_iSup_lt (hA : IsRefiningShatteringFamily shatteringNumber A) {ι : Type}
    [Countable ι] (ζ : ι → Ordinal.{0}) (hζ : ∀ i, ζ i < shatteringNumber.ord) :
    ⨆ i, ζ i < shatteringNumber.ord := by
  by_contra hge
  push Not at hge
  have hshat : IsShatteringFamily (Set.range fun i => A (ζ i)) := by
    refine ⟨?_, fun X hX => ?_⟩
    · rintro B ⟨i, rfl⟩
      exact hA.1 (ζ i) (hζ i)
    · obtain ⟨η, hη, hs⟩ := hA.2.1 X hX
      obtain ⟨i, hi⟩ := Ordinal.lt_iSup_iff.1 (hη.trans_le hge)
      exact ⟨A (ζ i), ⟨i, rfl⟩, bm_shatters_mono hA hi.le (hζ i) hs⟩
  have h1 := shatteringNumber_le_of_witness hshat
  have h2 : #(Set.range fun i => A (ζ i)) ≤ Cardinal.aleph0 :=
    Cardinal.mk_range_le.trans Cardinal.mk_le_aleph0
  have h3 : Cardinal.aleph0 < shatteringNumber :=
    aleph0_lt_and_le_continuum_pseudoIntersectionNumber.1.trans_le
      pseudoIntersectionNumber_le_shatteringNumber
  exact absurd (h1.trans h2) (not_le.2 h3)

end Refining

/-- Paths through the binary tree, most recent choice first: `bmPath f n = [f (n-1), …, f 0]`. -/
private def bmPath (f : ℕ → Bool) : ℕ → List Bool
  | 0 => []
  | n + 1 => f n :: bmPath f n

/-- The children of the nodes `l`: `true :: l` goes to `a l`, `false :: l` to `a' l`. -/
private def bmExtend (a a' : List Bool → Set ℕ) : List Bool → Set ℕ
  | [] => a []
  | true :: l => a l
  | false :: l => a' l

/-- Splitting each member of a mad family of size `𝔠` into two infinite pieces gives a mad family of size
`𝔠` which shatters every set the old family shatters, and whose members lie in `[ω]^ω`. -/
private theorem bm_split_family {B : Set (Set ℕ)} (hB : IsMADFamily B) (hBc : #B = Cardinal.continuum)
    (T : Set ℕ → Set ℕ) (hT : ∀ a ∈ B, T a ⊆ a ∧ (T a).Infinite ∧ (a \ T a).Infinite) :
    IsMADFamily (T '' B ∪ (fun a => a \ T a) '' B) ∧
      #↥(T '' B ∪ (fun a => a \ T a) '' B) = Cardinal.continuum ∧
      ∀ X, Shatters B X → Shatters (T '' B ∪ (fun a => a \ T a) '' B) X := by
  set D := T '' B ∪ (fun a => a \ T a) '' B with hD
  have hBinf : ∀ a ∈ B, a.Infinite := fun a ha => ((mem_infSubsets_nat _ _).1 (hB.2.1.1 ha)).2
  -- every member of `D` is an infinite subset of a member of `B`
  have hmemD : ∀ u ∈ D, ∃ a ∈ B, (u = T a ∨ u = a \ T a) ∧ u ⊆ a ∧ u.Infinite := by
    rintro u (⟨a, ha, rfl⟩ | ⟨a, ha, rfl⟩)
    · exact ⟨a, ha, Or.inl rfl, (hT a ha).1, (hT a ha).2.1⟩
    · exact ⟨a, ha, Or.inr rfl, Set.sdiff_subset, (hT a ha).2.2⟩
  -- an infinite piece of a member of `B` is an infinite piece of a member of `D`
  have hpiece : ∀ X, ∀ a ∈ B, (X ∩ a).Infinite → ∃ u ∈ D, u ⊆ a ∧ (X ∩ u).Infinite := by
    intro X a ha hXa
    have hcov : X ∩ a ⊆ (X ∩ T a) ∪ (X ∩ (a \ T a)) := by
      intro n hn
      by_cases hT' : n ∈ T a
      · exact Or.inl ⟨hn.1, hT'⟩
      · exact Or.inr ⟨hn.1, hn.2, hT'⟩
    rcases Set.infinite_union.1 (hXa.mono hcov) with h | h
    · exact ⟨T a, Or.inl ⟨a, ha, rfl⟩, (hT a ha).1, h⟩
    · exact ⟨a \ T a, Or.inr ⟨a, ha, rfl⟩, Set.sdiff_subset, h⟩
  have hAD : IsAlmostDisjointFamily D := by
    refine ⟨fun u hu => ?_, ?_⟩
    · obtain ⟨a, -, -, -, hu⟩ := hmemD u hu
      exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hu⟩
    · intro u hu v hv huv
      obtain ⟨a, ha, hua, hsu, -⟩ := hmemD u hu
      obtain ⟨b, hb, hvb, hsv, -⟩ := hmemD v hv
      by_cases hab : a = b
      · subst hab
        unfold AlmostDisjoint
        rcases hua with rfl | rfl <;> rcases hvb with rfl | rfl
        · exact absurd rfl huv
        · convert Set.finite_empty
          ext n
          simp
        · convert Set.finite_empty
          ext n
          simp
        · exact absurd rfl huv
      · exact (hB.2.1.2 a ha b hb hab).subset (Set.inter_subset_inter hsu hsv)
  have hinj : Set.InjOn T B := by
    intro a ha b hb hab
    by_contra hne
    refine (hT a ha).2.1 ((hB.2.1.2 a ha b hb hne).subset ?_)
    intro n hn
    exact ⟨(hT a ha).1 hn, (hT b hb).1 (hab ▸ hn)⟩
  have hcard : #D = Cardinal.continuum := by
    refine le_antisymm ?_ ?_
    · calc #D ≤ #(T '' B) + #((fun a => a \ T a) '' B) := Cardinal.mk_union_le _ _
        _ ≤ #B + #B := add_le_add Cardinal.mk_image_le Cardinal.mk_image_le
        _ = Cardinal.continuum := by
          rw [hBc]
          exact Cardinal.add_eq_self Cardinal.aleph0_le_continuum
    · calc Cardinal.continuum = #(T '' B) := by rw [Cardinal.mk_image_eq_of_injOn T B hinj, hBc]
        _ ≤ #D := Cardinal.mk_le_mk_of_subset Set.subset_union_left
  refine ⟨⟨((hB.1.image hinj).mono Set.subset_union_left), hAD, ?_⟩, hcard, ?_⟩
  · intro A' hA' hDA'
    refine (Set.Subset.antisymm ?_ hDA')
    intro y hy
    by_contra hyD
    have hyinf : y.Infinite := ((mem_infSubsets_nat _ _).1 (hA'.1 hy)).2
    obtain ⟨a, ha, hya⟩ := bm_exists_mem_inter_infinite hB hyinf
    obtain ⟨u, hu, -, hyu⟩ := hpiece y a ha hya
    have hne : y ≠ u := fun h => hyD (h ▸ hu)
    exact hyu (hA'.2 y hy u (hDA' hu) hne)
  · rintro X ⟨a, ha, a', ha', hne, hXa, hXa'⟩
    obtain ⟨u, hu, hua, hXu⟩ := hpiece X a ha hXa
    obtain ⟨u', hu', hua', hXu'⟩ := hpiece X a' ha' hXa'
    refine ⟨u, hu, u', hu', ?_, hXu, hXu'⟩
    rintro rfl
    exact hXu ((hB.2.1.2 a ha a' ha' hne).subset fun n hn => ⟨hua hn.2, hua' hn.2⟩)

/-- The claim of the book's proof: every infinite `X` meets `𝔠` members of some family of a refining
shattering family of length `𝔥` in infinite sets. The proof builds a binary tree of members of the families
along an increasing sequence of indices, each node meeting `X` in an infinite set and its two children
distinct, and takes the supremum of the indices. -/
private theorem bm_claim {A : Ordinal.{0} → Set (Set ℕ)}
    (hA : IsRefiningShatteringFamily shatteringNumber A) (X : Set ℕ) (hX : X.Infinite) :
    ∃ ξ < shatteringNumber.ord, Cardinal.continuum ≤ #{C : Set ℕ | C ∈ A ξ ∧ (C ∩ X).Infinite} := by
  classical
  set o := shatteringNumber.ord with ho
  let Good : Ordinal.{0} × (List Bool → Set ℕ) → Prop := fun s =>
    s.1 < o ∧ ∀ l, s.2 l ∈ A s.1 ∧ (s.2 l ∩ X).Infinite
  let R : Ordinal.{0} × (List Bool → Set ℕ) → Ordinal.{0} × (List Bool → Set ℕ) → Prop := fun s s' =>
    s.1 ≤ s'.1 ∧ (∀ b l, AlmostSubset (s'.2 (b :: l)) (s.2 l)) ∧
      ∀ l, s'.2 (true :: l) ≠ s'.2 (false :: l)
  have hstep : ∀ s, ∃ s', Good s → Good s' ∧ R s s' := by
    intro s
    by_cases hs : Good s
    swap
    · exact ⟨s, fun h => absurd h hs⟩
    obtain ⟨hlt, hl⟩ := hs
    have hsh0 : ∀ l : List Bool, ∃ ζ < o, Shatters (A ζ) (s.2 l ∩ X) := fun l =>
      hA.2.1 _ ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, (hl l).2⟩)
    choose ζ hζ hζs using hsh0
    set ξ' := max s.1 (⨆ l, ζ l) with hξ'def
    have hξ' : ξ' < o := max_lt hlt (bm_iSup_lt hA ζ hζ)
    have hsh : ∀ l, Shatters (A ξ') (s.2 l ∩ X) := fun l =>
      bm_shatters_mono hA ((Ordinal.le_iSup ζ l).trans (le_max_right _ _)) hξ' (hζs l)
    choose a ha a' ha' hne hai hai' using hsh
    have hchild : ∀ l, ∀ c ∈ A ξ', ((s.2 l ∩ X) ∩ c).Infinite →
        (c ∩ X).Infinite ∧ AlmostSubset c (s.2 l) := by
      intro l c hc hinf
      refine ⟨hinf.mono (by intro n hn; exact ⟨hn.2, hn.1.2⟩), ?_⟩
      exact bm_almostSubset_of_inter hA (le_max_left _ _) hξ' hc (hl l).1
        (hinf.mono (by intro n hn; exact ⟨hn.2, hn.1.1⟩))
    refine ⟨(ξ', bmExtend a a'), fun _ => ⟨⟨hξ', ?_⟩, le_max_left _ _, ?_, fun l => hne l⟩⟩
    · intro l
      rcases l with _ | ⟨b, l⟩
      · exact ⟨ha [], (hchild [] _ (ha []) (hai [])).1⟩
      · cases b
        · exact ⟨ha' l, (hchild l _ (ha' l) (hai' l)).1⟩
        · exact ⟨ha l, (hchild l _ (ha l) (hai l)).1⟩
    · intro b l
      cases b
      · exact (hchild l _ (ha' l) (hai' l)).2
      · exact (hchild l _ (ha l) (hai l)).2
  choose F hF using hstep
  obtain ⟨η, hη, a₀, ha₀, -, -, -, hXa₀, -⟩ :=
    hA.2.1 X ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hX⟩)
  let s₀ : Ordinal.{0} × (List Bool → Set ℕ) := (η, fun _ => a₀)
  have hs₀ : Good s₀ := ⟨hη, fun _ => ⟨ha₀, by rw [Set.inter_comm]; exact hXa₀⟩⟩
  let sq : ℕ → Ordinal.{0} × (List Bool → Set ℕ) := fun n => F^[n] s₀
  have hsq : ∀ n, sq (n + 1) = F (sq n) := fun n => Function.iterate_succ_apply' F n s₀
  have hgood : ∀ n, Good (sq n) := by
    intro n
    induction n with
    | zero => exact hs₀
    | succ n ih => rw [hsq]; exact (hF _ ih).1
  have hR : ∀ n, R (sq n) (sq (n + 1)) := fun n => by rw [hsq]; exact (hF _ (hgood n)).2
  set ξb := ⨆ n, (sq n).1 with hξbdef
  have hξb : ξb < o := bm_iSup_lt hA _ fun n => (hgood n).1
  have hle : ∀ n, (sq n).1 ≤ ξb := fun n => Ordinal.le_iSup (fun n => (sq n).1) n
  have hmadb : IsMADFamily (A ξb) := (hA.1 ξb hξb).1
  let node : (ℕ → Bool) → ℕ → Set ℕ := fun f n => (sq n).2 (bmPath f n)
  have hnode : ∀ f n, node f n ∈ A (sq n).1 ∧ (node f n ∩ X).Infinite := fun f n => (hgood n).2 _
  have hdec : ∀ f n, AlmostSubset (node f (n + 1)) (node f n) := fun f n => (hR n).2.1 (f n) _
  -- for each branch, a pseudo-intersection of the nodes along it
  have hY : ∀ f : ℕ → Bool, ∃ Y : Set ℕ, Y.Infinite ∧ ∀ n, AlmostSubset Y (node f n ∩ X) := by
    intro f
    refine bm_exists_pseudoIntersection (fun n => node f n ∩ X) (fun n => (hnode f n).2) ?_
    intro n
    refine (hdec f n).subset ?_
    intro k hk
    exact ⟨hk.1.1, fun h => hk.2 ⟨h, hk.1.2⟩⟩
  choose Y hYinf hYsub using hY
  have hC : ∀ f, ∃ C ∈ A ξb, (Y f ∩ C).Infinite := fun f =>
    bm_exists_mem_inter_infinite hmadb (hYinf f)
  choose C hCmem hCinf using hC
  -- the members `C f` lie almost inside the nodes along the branch `f`
  have hinter : ∀ f (Z : Set ℕ), AlmostSubset (Y f) Z → (C f ∩ Z).Infinite := by
    intro f Z hZ hfin
    refine hCinf f ((hfin.union hZ).subset ?_)
    intro k hk
    by_cases hkZ : k ∈ Z
    · exact Or.inl ⟨hk.2, hkZ⟩
    · exact Or.inr ⟨hk.1, hkZ⟩
  have hCnode : ∀ f n, AlmostSubset (C f) (node f n) := by
    intro f n
    refine bm_almostSubset_of_inter hA (hle n) hξb (hCmem f) (hnode f n).1 (hinter f _ ?_)
    exact (hYsub f n).subset fun k hk => ⟨hk.1, fun h => hk.2 h.1⟩
  have hCX : ∀ f, (C f ∩ X).Infinite := fun f =>
    hinter f X ((hYsub f 0).subset fun k hk => ⟨hk.1, fun h => hk.2 h.2⟩)
  -- distinct branches give distinct members
  have hCinj : Function.Injective C := by
    intro f f' hff'
    by_contra hne
    have hex : ∃ k, f k ≠ f' k := Function.ne_iff.1 hne
    set k := Nat.find hex with hk
    have hfk : f k ≠ f' k := Nat.find_spec hex
    have hagree : ∀ i < k, f i = f' i := fun i hi => by
      have := Nat.find_min hex hi
      push Not at this
      exact this
    have hpath : ∀ n ≤ k, bmPath f n = bmPath f' n := by
      intro n hn
      induction n with
      | zero => rfl
      | succ n ih =>
        simp only [bmPath]
        rw [hagree n (Nat.lt_of_succ_le hn), ih (Nat.le_of_succ_le hn)]
    have hnodes : node f (k + 1) ≠ node f' (k + 1) := by
      show (sq (k + 1)).2 (f k :: bmPath f k) ≠ (sq (k + 1)).2 (f' k :: bmPath f' k)
      rw [← hpath k le_rfl]
      have h2 := (hR k).2.2 (bmPath f k)
      cases hf : f k <;> cases hf' : f' k
      · exact absurd (hf.trans hf'.symm) hfk
      · exact h2.symm
      · exact h2
      · exact absurd (hf.trans hf'.symm) hfk
    have hAD := (hgood (k + 1)).2
    have hfin : (node f (k + 1) ∩ node f' (k + 1)).Finite :=
      ((hA.1 _ (hgood (k + 1)).1).1.2.1.2 _ (hAD _).1 _ (hAD _).1 hnodes)
    have h1 := hCnode f (k + 1)
    have h2 := hCnode f' (k + 1)
    rw [← hff'] at h2
    refine (hCX f).mono Set.inter_subset_left ((h1.union (h2.union hfin)).subset ?_)
    intro n hn
    by_cases ha : n ∈ node f (k + 1)
    · by_cases hb : n ∈ node f' (k + 1)
      · exact Or.inr (Or.inr ⟨ha, hb⟩)
      · exact Or.inr (Or.inl ⟨hn, hb⟩)
    · exact Or.inl ⟨hn, ha⟩
  refine ⟨ξb, hξb, ?_⟩
  have hcont : #(ℕ → Bool) = Cardinal.continuum := by
    rw [← Cardinal.power_def]
    simp
  rw [← hcont]
  exact Cardinal.mk_le_of_injective (f := fun f => (⟨C f, hCmem f, hCX f⟩ :
    {C : Set ℕ | C ∈ A ξb ∧ (C ∩ X).Infinite})) fun f f' h => hCinj (congrArg Subtype.val h)

/-- Halbeisen 9.S.base_matrix_lemma. There is a shattering family `{C ξ : ξ < 𝔥}` of subsets of `[ω]^ω`,
indexed by the ordinals below the shattering number `𝔥`, such that every infinite `X ⊆ ω` contains some
member of some `C ξ` with `ξ < 𝔥`. -/
theorem exists_shatteringFamily_base_matrix :
    ∃ C : Ordinal.{0} → Set (Set ℕ),
      IsShatteringFamily (C '' Set.Iio shatteringNumber.ord) ∧
        (∀ ξ < shatteringNumber.ord, C ξ ⊆ infSubsets (Set.univ : Set ℕ)) ∧
        ∀ X ∈ infSubsets (Set.univ : Set ℕ), ∃ ξ < shatteringNumber.ord, ∃ A ∈ C ξ, A ⊆ X := by
  classical
  set o := shatteringNumber.ord with ho
  -- a shattering family of size `𝔥`, indexed by the ordinals below `𝔥`
  have hmem : shatteringNumber ∈
      {κ : Cardinal.{0} | ∃ H : Set (Set (Set ℕ)), IsShatteringFamily H ∧ #H = κ} :=
    csInf_mem ⟨_, exists_shatteringFamily_card_continuum⟩
  obtain ⟨H, hH, hHcard⟩ := hmem
  have hIio : Cardinal.lift.{0} #(Set.Iio o) = Cardinal.lift.{1} #H := by
    rw [Ordinal.cardinalMk_Iio, Cardinal.card_ord, hHcard]
    simp
  obtain ⟨e⟩ := Cardinal.lift_mk_eq'.1 hIio
  let A₀ : Ordinal.{0} → Set (Set ℕ) := fun ξ => if h : ξ < o then (e ⟨ξ, h⟩ : Set (Set ℕ)) else ∅
  have hA₀ : A₀ '' Set.Iio o = H := by
    ext B
    constructor
    · rintro ⟨ξ, hξ, rfl⟩
      simp only [A₀, dite_eq_left (show ξ < o from hξ)]
      exact (e ⟨ξ, hξ⟩).2
    · intro hB
      refine ⟨(e.symm ⟨B, hB⟩).1, (e.symm ⟨B, hB⟩).2, ?_⟩
      simp only [A₀, dite_eq_left (show (e.symm ⟨B, hB⟩).1 < o from (e.symm ⟨B, hB⟩).2)]
      simp
  obtain ⟨A, hA, -⟩ := exists_refining_shattering_family_refining A₀ (hA₀ ▸ hH) (hA₀ ▸ hHcard)
  -- the sets meeting `𝔠` members of `A ξ` in infinite sets, with an injective choice of such a member
  let 𝒳 : Ordinal.{0} → Set (Set ℕ) := fun ξ => {X | X ∈ infSubsets (Set.univ : Set ℕ) ∧
    Cardinal.continuum ≤ #{C : Set ℕ | C ∈ A ξ ∧ (C ∩ X).Infinite}}
  have hinj : ∀ ξ, ∃ g : 𝒳 ξ → Set ℕ, Function.Injective g ∧
      ∀ X : 𝒳 ξ, g X ∈ {C : Set ℕ | C ∈ A ξ ∧ (C ∩ X.1).Infinite} := by
    intro ξ
    refine bm_exists_injective_mem (fun X : 𝒳 ξ => {C : Set ℕ | C ∈ A ξ ∧ (C ∩ X.1).Infinite}) ?_
    intro X
    exact ((Cardinal.mk_le_mk_of_subset (show 𝒳 ξ ⊆ infSubsets (Set.univ : Set ℕ) from
      fun Y hY => hY.1)).trans mk_infSubsets_le_continuum).trans X.2.2
  choose g hginj hgmem using hinj
  obtain ⟨half, hhalf⟩ := bm_exists_half
  -- the piece of each member: inside the chosen set when the member is chosen
  let T : Ordinal.{0} → Set ℕ → Set ℕ := fun ξ a =>
    if h : ∃ X : 𝒳 ξ, g ξ X = a then half (a ∩ h.choose.1) else half a
  let C : Ordinal.{0} → Set (Set ℕ) := fun ξ => T ξ '' A ξ ∪ (fun a => a \ T ξ a) '' A ξ
  have hT : ∀ ξ < o, ∀ a ∈ A ξ, T ξ a ⊆ a ∧ (T ξ a).Infinite ∧ (a \ T ξ a).Infinite := by
    intro ξ hξ a ha
    simp only [T]
    split_ifs with h
    · have hsp := h.choose_spec
      have hm := hgmem ξ h.choose
      rw [hsp] at hm
      obtain ⟨h1, h2, h3⟩ := hhalf _ hm.2
      exact ⟨h1.trans Set.inter_subset_left, h2,
        h3.mono (Set.sdiff_subset_sdiff_left Set.inter_subset_left)⟩
    · exact hhalf a ((mem_infSubsets_nat _ _).1 ((hA.1 ξ hξ).1.2.1.1 ha)).2
  have hTX : ∀ ξ, ∀ X : 𝒳 ξ, T ξ (g ξ X) ⊆ X.1 := by
    intro ξ X
    have h : ∃ Y : 𝒳 ξ, g ξ Y = g ξ X := ⟨X, rfl⟩
    simp only [T, dite_eq_left h]
    have hc : h.choose = X := hginj ξ h.choose_spec
    rw [hc]
    exact ((hhalf _ (hgmem ξ X).2).1).trans Set.inter_subset_right
  have hsplit : ∀ ξ < o, IsMADFamily (C ξ) ∧ #(C ξ) = Cardinal.continuum ∧
      ∀ X, Shatters (A ξ) X → Shatters (C ξ) X := fun ξ hξ =>
    bm_split_family (hA.1 ξ hξ).1 (hA.1 ξ hξ).2 (T ξ) (hT ξ hξ)
  refine ⟨C, ⟨?_, fun X hX => ?_⟩, fun ξ hξ => (hsplit ξ hξ).1.2.1.1, fun X hX => ?_⟩
  · rintro B ⟨ξ, hξ, rfl⟩
    exact ⟨(hsplit ξ hξ).1, (hsplit ξ hξ).2.1⟩
  · obtain ⟨ξ, hξ, hs⟩ := hA.2.1 X hX
    exact ⟨C ξ, ⟨ξ, hξ, rfl⟩, (hsplit ξ hξ).2.2 X hs⟩
  · obtain ⟨ξ, hξ, hc⟩ := bm_claim hA X ((mem_infSubsets_nat _ _).1 hX).2
    let X' : 𝒳 ξ := ⟨X, hX, hc⟩
    exact ⟨ξ, hξ, T ξ (g ξ X'), Or.inl ⟨g ξ X', (hgmem ξ X').1, rfl⟩, hTX ξ X'⟩

end Halbeisen
