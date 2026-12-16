/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
import Mathlib.Topology.UrysohnsLemma
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Corson embeddings from games with finite histories

Compactness turns control of pairs by finite histories into a system of
continuous retractions. Taking differences of coordinates along a well-ordered
chain of retractions gives countable supports by countable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.CorsonGames

universe u

variable {X : Type u} [TopologicalSpace X]

private structure Scheme (X : Type u) [TopologicalSpace X] where
  R : (n : ℕ) → (Fin n → X) → (Fin n → X) → Set (X × X)
  op : ∀ n a b, IsOpen (R n a b)
  diag : ∀ n a b x, (x, x) ∈ R n a b
  separate : ∀ (A : Set X) (x y : X), x ∈ closure A → y ∈ closure A →
    (∀ n a b, (∀ j, a j ∈ A) → (∀ j, b j ∈ A) → (x,y) ∈ R n a b) → x = y

private def agrees (F : Set C(X, ℝ)) (x y : X) := ∀ f ∈ F, f x = f y

private def separates (F : Set C(X, ℝ)) (A : Set X) :=
  ∀ x ∈ A, ∀ y ∈ A, agrees F x y → x = y

variable [CompactSpace X] [T2Space X]

private theorem finite_coords (R : Set (X × X)) (ho : IsOpen R) (hd : ∀ x, (x, x) ∈ R) :
    ∃ F : Set C(X, ℝ), F.Finite ∧ ∀ x y, agrees F x y → (x,y) ∈ R := by
  let U (f : C(X, ℝ)) := {p : X × X | f p.1 ≠ f p.2}
  have h : Rᶜ ⊆ ⋃ f, U f := by
    rintro ⟨x,y⟩ hx
    have hn : x ≠ y := by rintro rfl; exact hx (hd _)
    obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := x)) (isClosed_singleton (x := y))
      (disjoint_singleton_left.mpr hn)
    exact mem_iUnion.mpr ⟨f, fun he ↦ zero_ne_one
      ((h0 (mem_singleton x)).symm.trans (he.trans (h1 (mem_singleton y))))⟩
  obtain ⟨F, hf⟩ := ho.isClosed_compl.isCompact.elim_finite_subcover U
    (fun f ↦ isOpen_ne_fun (f.continuous.comp continuous_fst)
      (f.continuous.comp continuous_snd)) h
  refine ⟨↑F, F.finite_toSet, fun x y he ↦ ?_⟩
  by_contra hn
  obtain ⟨f, hf, hne⟩ := mem_iUnion₂.mp (hf hn)
  exact hne (he f hf)

private theorem make_coords (s : Scheme X) :
    ∃ F : Set X → Set C(X, ℝ), Monotone F ∧
      (∀ A : Set X, A.Countable → (F A).Countable) ∧
      (∀ A, separates (F A) (closure A)) ∧
      ∀ A f, f ∈ F A → ∃ T : Finset X, ↑T ⊆ A ∧ f ∈ F T := by
  classical
  choose H hh ht using fun n a b ↦ finite_coords _ (s.op n a b) (s.diag n a b)
  let F (A : Set X) := {f | ∃ n a b,
    (∀ j, a j ∈ A) ∧ (∀ j, b j ∈ A) ∧ f ∈ H n a b}
  refine ⟨F, ?_, ?_, ?_, ?_⟩
  · rintro A B h f ⟨n, a, b, ha, hb, hf⟩
    exact ⟨n, a, b, fun j ↦ h (ha j), fun j ↦ h (hb j), hf⟩
  · intro A ha
    have := ha.to_subtype
    have hc : (⋃ n, ⋃ a : Fin n → A, ⋃ b : Fin n → A,
        H n (Subtype.val ∘ a) (Subtype.val ∘ b)).Countable :=
      countable_iUnion fun n ↦ countable_iUnion fun a ↦ countable_iUnion fun b ↦
        (hh _ _ _).countable
    apply hc.mono
    rintro f ⟨n, a, b, ha, hb, hf⟩
    exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨fun j ↦ ⟨a j, ha j⟩,
      mem_iUnion.mpr ⟨fun j ↦ ⟨b j, hb j⟩, hf⟩⟩⟩
  · intro A x hx y hy he
    exact s.separate _ _ _ hx hy fun n a b ha hb ↦ ht _ _ _ _ _ fun f hf ↦
      he f ⟨n, a, b, ha, hb, hf⟩
  rintro A f ⟨n, a, b, ha, hb, hf⟩
  let T := (finite_range a).union (finite_range b)
  refine ⟨T.toFinset, ?_⟩
  rw [T.coe_toFinset]
  exact ⟨union_subset (range_subset_iff.mpr ha) (range_subset_iff.mpr hb), n, a, b,
    fun j ↦ .inl (mem_range_self j), fun j ↦ .inr (mem_range_self j), hf⟩

omit [T2Space X] in
private theorem witnesses (F : Set C(X, ℝ)) (hc : F.Countable) :
    ∃ W : Set X, W.Countable ∧ ∀ x, ∃ y ∈ closure W, agrees F x y := by
  have := hc.to_subtype
  let e : X → F → ℝ := fun x f ↦ f.val x
  obtain ⟨T, ht, hs, hd⟩ := exists_countable_dense_subset (range e)
  choose g hg using fun t : T ↦ hs t.property
  have := ht.to_subtype
  refine ⟨range g, countable_range _, fun x ↦ ?_⟩
  have he : Continuous e := continuous_pi fun f ↦ f.val.continuous
  have hcl : e x ∈ e '' closure (range g) := by
    apply closure_minimal _ (isClosed_closure.isCompact.image he).isClosed (hd (mem_range_self x))
    exact fun y hy ↦ ⟨g ⟨y, hy⟩, subset_closure (mem_range_self _), hg _⟩
  obtain ⟨y, hy, he'⟩ := hcl
  exact ⟨y, hy, fun f hf ↦ congrFun he'.symm ⟨f, hf⟩⟩

private def Good (W : Finset X → Set X) (A : Set X) :=
  ∀ T : Finset X, ↑T ⊆ A → W T ⊆ A

private structure Ret (F : Set X → Set C(X, ℝ)) (A : Set X) where
  r : X → X
  cont : Continuous r
  mem : ∀ x, r x ∈ closure A
  eq : ∀ x, agrees (F A) x (r x)

omit [T2Space X] in
private theorem retract {F : Set X → Set C(X, ℝ)} (hm : Monotone F)
    (hs : ∀ A, separates (F A) (closure A))
    (hf : ∀ A f, f ∈ F A → ∃ T : Finset X, ↑T ⊆ A ∧ f ∈ F T)
    {W : Finset X → Set X} (hw : ∀ T x, ∃ y ∈ closure (W T), agrees (F T) x y)
    {A : Set X} (ha : Good W A) : Nonempty (Ret F A) := by
  classical
  have hex (x : X) : ∃ y ∈ closure A, agrees (F A) x y := by
    let I := {T : Finset X // ↑T ⊆ A}
    let K (T : I) := closure A ∩ {y | agrees (F T.val) x y}
    let z : I := ⟨∅, by simp⟩
    have : Nonempty I := ⟨z⟩
    have hc (T : I) : IsClosed (K T) := by
      have he : {y | agrees (F T.val) x y} =
          ⋂ f ∈ F T.val, {y | f x = f y} := by ext y; simp [agrees]
      unfold K
      rw [he]
      exact isClosed_closure.inter (isClosed_biInter fun f _ ↦
        isClosed_eq continuous_const f.continuous)
    have hd : Directed (· ⊇ ·) K := by
      intro a b
      let t : I := ⟨a.val ∪ b.val, by
        rw [Finset.coe_union]; exact union_subset a.property b.property⟩
      have he : (↑t.val : Set X) = ↑a.val ∪ ↑b.val := Finset.coe_union _ _
      exact ⟨t, fun y hy ↦ ⟨hy.1, fun f h ↦ hy.2 f (hm (he ▸ subset_union_left) h)⟩,
        fun y hy ↦ ⟨hy.1, fun f h ↦ hy.2 f (hm (he ▸ subset_union_right) h)⟩⟩
    have hne (T : I) : (K T).Nonempty := by
      obtain ⟨y, hy, he⟩ := hw T.val x
      exact ⟨y, closure_mono (ha _ T.property) hy, he⟩
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K hd hne
      (fun T ↦ (hc T).isCompact) hc
    refine ⟨y, (mem_iInter.mp hy z).1, fun f h ↦ ?_⟩
    obtain ⟨T, ht, h'⟩ := hf _ _ h
    exact (mem_iInter.mp hy ⟨T, ht⟩).2 f h'
  choose r hr he using hex
  let e : closure A → F A → ℝ := fun x f ↦ f.val x.val
  have hcont : Continuous e := continuous_pi fun f ↦ f.val.continuous.comp continuous_subtypeVal
  have : CompactSpace (closure A) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have hem := hcont.isClosedEmbedding fun x y h ↦ Subtype.ext
    (hs A x.val x.property y.val y.property fun f hf ↦ congrFun h ⟨f, hf⟩)
  refine ⟨r, ?_, hr, he⟩
  have hc : Continuous (fun x ↦ (⟨r x, hr x⟩ : closure A)) := by
    apply hem.isEmbedding.continuous_iff.mpr
    exact continuous_pi fun f ↦ f.val.continuous.congr (fun x ↦ he x f.val f.property)
  exact continuous_subtypeVal.comp hc

section Hull

variable {Y : Type u}

private theorem hull {W : Finset Y → Set Y} (hw : ∀ T, (W T).Countable) :
    ∃ H : Set Y → Set Y, Monotone H ∧ (∀ A, A ⊆ H A) ∧ (∀ A, Good W (H A)) ∧
      ∀ A, #(H A) ≤ max #A ℵ₀ := by
  classical
  let step (S : Set Y) := S ∪ ⋃ T : Finset Y, ⋃ (_ : ↑T ⊆ S), W T
  have sm : Monotone step := by
    intro S T h
    exact union_subset_union h (iUnion₂_mono' fun s hs ↦ ⟨s, hs.trans h, subset_rfl⟩)
  let A (S : Set Y) (n : ℕ) := step^[n] S
  have am (S) : Monotone (A S) := monotone_nat_of_le_succ fun n ↦ by
    unfold A
    rw [Function.iterate_succ_apply']
    exact subset_union_left
  have sg (S) : step S ⊆ ⋃ t : Finset S, (S ∪ W (t.image Subtype.val)) := by
    rintro y (hy | hy)
    · exact mem_iUnion.mpr ⟨∅, .inl hy⟩
    obtain ⟨T, hT, hy⟩ := mem_iUnion₂.mp hy
    let t := T.subtype (· ∈ S)
    refine mem_iUnion.mpr ⟨t, .inr ?_⟩
    have he : t.image Subtype.val = T := by
      ext x
      simp only [Finset.mem_image, Finset.mem_subtype, Subtype.exists, exists_and_left,
        exists_prop, exists_eq_right_right, and_iff_left_iff_imp, t]
      exact fun hx ↦ hT hx
    rwa [he]
  have bound {S : Set Y} {κ : Cardinal.{u}} (h : #S ≤ κ) (hk : ℵ₀ ≤ κ) : #(step S) ≤ κ := by
    have hf : #(Finset S) ≤ κ := by
      cases finite_or_infinite S with
      | inl _ => exact mk_le_aleph0.trans hk
      | inr _ => rwa [mk_finset_of_infinite]
    refine (mk_le_mk_of_subset (sg S)).trans ((mk_iUnion_le _).trans ?_)
    refine (mul_le_mul' hf (ciSup_le' fun t ↦ ?_)).trans (mul_eq_self hk).le
    exact (mk_union_le _ _).trans ((add_le_add h ((le_aleph0_iff_set_countable.mpr
      (hw _)).trans hk)).trans (add_eq_self hk).le)
  refine ⟨fun S ↦ ⋃ n, A S n, fun S T h ↦ iUnion_mono fun n ↦ sm.iterate n h,
    fun S ↦ subset_iUnion (A S) 0, ?_, ?_⟩
  · intro S T ht
    change ↑T ⊆ ⋃ n, A S n at ht
    rw [← sUnion_range] at ht
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := DirectedOn.exists_mem_subset_of_finite_of_subset_sUnion
      (range_nonempty (A S)) (am S).directed_le.directedOn_range T.finite_toSet ht
    apply Subset.trans _ (subset_iUnion (A S) (n+1))
    unfold A
    rw [Function.iterate_succ_apply']
    exact fun _ hy ↦ .inr (mem_iUnion₂.mpr ⟨T, hs, hy⟩)
  intro S
  have hk : ℵ₀ ≤ max #S ℵ₀ := le_max_right _ _
  have hb (n : ℕ) : #(A S n) ≤ max #S ℵ₀ := by
    induction n with
    | zero => exact le_max_left _ _
    | succ n ih =>
      unfold A
      rw [Function.iterate_succ_apply']
      exact bound ih hk
  have hle := mk_iUnion_le_lift (A S)
  simp only [lift_uzero, mk_nat, lift_aleph0] at hle
  apply hle.trans
  exact (mul_le_mul' hk (ciSup_le' hb)).trans (mul_eq_self hk).le

end Hull

private def Sparse (A : Set X) :=
  ∃ G : Set C(X, ℝ), separates G (closure A) ∧
    ∀ x ∈ closure A, {g ∈ G | g x ≠ 0}.Countable

section Chain

omit [CompactSpace X] [T2Space X]

variable {I : Type u} [LinearOrder I] [WellFoundedLT I] [Nonempty I]
  {F : Set X → Set C(X, ℝ)} {A : I → Set X} {Z : Set X}

private def before (A : I → Set X) (Z : Set X) (i : I) := Z ∪ ⋃ j < i, A j

omit [TopologicalSpace X] [WellFoundedLT I] [Nonempty I] in
private theorem before_finite (ha : Monotone A) (hz : ∀ i, Z ⊆ A i)
    (i : I) {T : Finset X} (ht : ↑T ⊆ before A Z i) :
    ↑T ⊆ Z ∨ ∃ j < i, ↑T ⊆ A j := by
  let D := insert Z (A '' Iio i)
  have hd : DirectedOn (· ⊆ ·) D := by
    rintro S (rfl | ⟨j, hj, rfl⟩) U hu
    · refine ⟨U, hu, ?_, subset_rfl⟩
      rcases hu with rfl | ⟨k, -, rfl⟩
      · exact subset_rfl
      exact hz _
    rcases hu with rfl | ⟨k, hk, rfl⟩
    · exact ⟨A j, .inr ⟨j, hj, rfl⟩, subset_rfl, hz _⟩
    exact ⟨A (max j k), .inr ⟨_, max_lt hj hk, rfl⟩, ha (le_max_left _ _), ha (le_max_right _ _)⟩
  have he : ⋃₀ D = before A Z i := by simp [D, before]
  obtain ⟨_, (rfl | ⟨j, hj, rfl⟩), h⟩ :=
    DirectedOn.exists_mem_subset_of_finite_of_subset_sUnion (insert_nonempty _ _) hd
      T.finite_toSet (he.symm ▸ ht)
  · exact .inl h
  exact .inr ⟨j, hj, h⟩

omit [Nonempty I] in
private theorem count_changes [FrechetUrysohnSpace X] (hm : Monotone F)
    (hs : ∀ S, separates (F S) (closure S)) (ha : Monotone A) (hz : ∀ i, Z ⊆ A i)
    (r : ∀ i, Ret F (A i)) (q : ∀ i, Ret F (before A Z i))
    (x : X) (hx : x ∈ closure (⋃ i, A i)) :
    {i | (r i).r x ≠ (q i).r x}.Countable := by
  let B := {i | (r i).r x ≠ (q i).r x}
  have step (S : Set I) (y : X) (hy : y ∈ closure (Z ∪ ⋃ j ∈ S, A j))
      (he : ∀ j ∈ S, agrees (F (A j)) x y)
      (ih : ∀ j ∈ S, (B ∩ Iio j).Countable) : (B ∩ S).Countable := by
    obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp hy
    have hD (n : ℕ) : ∃ D : Set I, D.Countable ∧ ∀ i ∈ B ∩ S, i ∉ D → v n ∈ before A Z i := by
      rcases hv n with h | h
      · exact ⟨∅, countable_empty, fun i _ _ ↦ .inl h⟩
      obtain ⟨j, hj, hvj⟩ := mem_iUnion₂.mp h
      refine ⟨insert j (B ∩ Iio j), (ih j hj).insert _, fun i hi hn ↦ .inr ?_⟩
      refine mem_iUnion₂.mpr ⟨j, ?_, hvj⟩
      exact lt_of_not_ge fun h ↦ hn (h.eq_or_lt.elim (.inl ·) (fun h ↦ .inr ⟨hi.1, h⟩))
    choose D hd hvd using hD
    apply (countable_iUnion hd).mono
    intro i hi
    by_contra hn
    have hy' : y ∈ closure (before A Z i) :=
      mem_closure_of_tendsto ht (.of_forall fun n ↦ hvd n i hi (fun h ↦ hn (mem_iUnion.mpr ⟨n,h⟩)))
    have hb : before A Z i ⊆ A i :=
      union_subset (hz i) (iUnion₂_subset fun j hj ↦ ha hj.le)
    apply hi.1
    have e₁ : (r i).r x = y := hs _ _ ((r i).mem x) _ (closure_mono hb hy') fun f hf ↦
      ((r i).eq x f hf).symm.trans (he i hi.2 f hf)
    have e₂ : (q i).r x = y := hs _ _ ((q i).mem x) _ hy' fun f hf ↦
      ((q i).eq x f hf).symm.trans (he i hi.2 f (hm hb hf))
    exact e₁.trans e₂.symm
  have hi (i : I) : (B ∩ Iio i).Countable := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      exact step _ _ ((q i).mem x) (fun j hj f hf ↦ (q i).eq x f (hm
        (show A j ⊆ before A Z i from fun _ h ↦ .inr (mem_iUnion₂.mpr ⟨j,hj,h⟩)) hf)) ih
  have hu : (⋃ i, A i) ⊆ Z ∪ ⋃ j ∈ (univ : Set I), A j := by simp
  simpa [B] using step univ x (closure_mono hu hx) (fun _ _ _ _ ↦ rfl) (fun i _ ↦ hi i)

private theorem sparse_union [FrechetUrysohnSpace X] (hm : Monotone F)
    (hs : ∀ S, separates (F S) (closure S))
    (hf : ∀ S f, f ∈ F S → ∃ T : Finset X, ↑T ⊆ S ∧ f ∈ F T)
    (ha : Monotone A) (hz : ∀ i, Z ⊆ A i) (hc : (F Z).Countable)
    (r : ∀ i, Ret F (A i)) (q : ∀ i, Ret F (before A Z i))
    (ih : ∀ i, Sparse (A i)) : Sparse (⋃ i, A i) := by
  choose G hg ht using ih
  let d (i : I) (g : C(X, ℝ)) : C(X, ℝ) := ⟨fun x ↦ g ((r i).r x) - g ((q i).r x),
    (g.continuous.comp (r i).cont).sub (g.continuous.comp (q i).cont)⟩
  refine ⟨F Z ∪ ⋃ i, d i '' G i, ?_, ?_⟩
  · intro x hx y hy he
    have h (i : I) : agrees (F (A i)) x y := by
      induction i using WellFoundedLT.induction with
      | ind i ind =>
        have hq : (q i).r x = (q i).r y := by
          apply hs _ _ ((q i).mem x) _ ((q i).mem y)
          intro f h
          refine ((q i).eq x f h).symm.trans (Eq.trans ?_ ((q i).eq y f h))
          obtain ⟨T, hT, h'⟩ := hf _ _ h
          rcases before_finite ha hz _ hT with h | ⟨j, hj, h⟩
          · exact he _ (.inl (hm h h'))
          exact ind j hj f (hm h h')
        have hr : (r i).r x = (r i).r y := by
          apply hg i _ ((r i).mem x) _ ((r i).mem y)
          intro g h
          have hd := he (d i g) (.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ h⟩))
          change g ((r i).r x) - g ((q i).r x) = g ((r i).r y) - g ((q i).r y) at hd
          rw [hq] at hd
          exact sub_left_injective hd
        intro f h
        exact ((r i).eq x f h).trans ((congrArg f hr).trans ((r i).eq y f h).symm)
    apply hs _ _ hx _ hy
    intro f h'
    obtain ⟨T, hT, hf'⟩ := hf _ _ h'
    rw [← sUnion_range] at hT
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := DirectedOn.exists_mem_subset_of_finite_of_subset_sUnion
      (range_nonempty A) ha.directed_le.directedOn_range T.finite_toSet hT
    exact h i f (hm hi hf')
  intro x hx
  have h := count_changes hm hs ha hz r q x hx
  let U (i : I) := {g ∈ G i | g ((r i).r x) ≠ 0} ∪ {g ∈ G i | g ((q i).r x) ≠ 0}
  have hu (i) : (d i '' U i).Countable := by
    have hb : before A Z i ⊆ A i :=
      union_subset (hz i) (iUnion₂_subset fun j hj ↦ ha hj.le)
    exact ((ht i _ ((r i).mem x)).union
      (ht i _ (closure_mono hb ((q i).mem x)))).image _
  apply (hc.union (h.biUnion fun i _ ↦ hu i)).mono
  rintro f ⟨hf', hn⟩
  rcases hf' with h | h
  · exact .inl h
  obtain ⟨i, g, hg', rfl⟩ := mem_iUnion.mp h
  change g ((r i).r x) - g ((q i).r x) ≠ 0 at hn
  refine .inr (mem_iUnion₂.mpr ⟨i, fun he ↦ hn (by rw [he, sub_self]), g, ?_, rfl⟩)
  by_cases hz : g ((r i).r x) = 0
  · exact .inr ⟨hg', fun h ↦ hn (by rw [hz, h, sub_self])⟩
  exact .inl ⟨hg', hz⟩

end Chain

private theorem corson [FrechetUrysohnSpace X] (s : Scheme X) : CorsonCompactSpace X := by
  classical
  obtain ⟨F, hm, hc, hs, hf⟩ := make_coords s
  choose W hw hd using fun T : Finset X ↦ witnesses _ (hc T T.countable_toSet)
  obtain ⟨H, hmH, hH, hg, hb⟩ := hull hw
  have main (κ : Cardinal.{u}) (S : Set X) (hk : #S = κ) : Sparse S := by
    induction κ using WellFoundedLT.induction generalizing S with
    | ind κ ih =>
      by_cases h : κ ≤ ℵ₀
      · have ht := hc _ (le_aleph0_iff_set_countable.mp (hk.trans_le h))
        exact ⟨F S, hs S, fun _ _ ↦ ht.mono fun _ h ↦ h.1⟩
      have hlt := lt_of_not_ge h
      let I := κ.ord.ToType
      let e : I ≃ S := Classical.choice (Cardinal.eq.mp ((mk_ord_toType κ).trans hk.symm))
      have : Nonempty I := by
        by_contra! hn
        exact h (by rw [← mk_ord_toType κ]; exact mk_le_aleph0)
      let f (i : I) := (e i).val
      let A (i : I) := H (f '' Iic i)
      let Z := H ∅
      have ha : Monotone A := fun _ _ h ↦ hmH (image_mono (Iic_subset_Iic.mpr h))
      have hz (i) : Z ⊆ A i := hmH (empty_subset _)
      have hi (i) : #(A i) < κ := by
        have h₁ : #(Iio i) < κ := (mk_Iio_lt i (by
          rw [mk_ord_toType, Ordinal.type_toType])).trans_eq (mk_ord_toType κ)
        have h₂ : #(Iic i) < κ := by
          rw [← insert_Iio]
          apply mk_insert_le.trans_lt
          have h₃ : ℵ₀ ≤ max #(Iio i) ℵ₀ := le_max_right _ _
          exact (add_le_add_left (le_max_left _ ℵ₀) 1).trans_lt
            ((add_one_eq h₃).trans_lt (max_lt h₁ hlt))
        exact (hb _).trans_lt (max_lt (mk_image_le.trans_lt h₂) hlt)
      have hz' : (F Z).Countable := hc _ (le_aleph0_iff_set_countable.mp
        ((hb ∅).trans (by simp)))
      have hg' (i) : Good W (before A Z i) := by
        intro T ht
        rcases before_finite ha hz i ht with h | ⟨j, hj, h⟩
        · exact (hg ∅ T h).trans subset_union_left
        exact (hg _ T h).trans (fun _ hy ↦ .inr (mem_iUnion₂.mpr ⟨j,hj,hy⟩))
      have hsub : S ⊆ ⋃ i, A i := by
        intro x hx
        obtain ⟨i, hi⟩ := e.surjective ⟨x,hx⟩
        exact mem_iUnion.mpr ⟨i, hH _ ⟨i, self_mem_Iic, congrArg Subtype.val hi⟩⟩
      let r (i) : Ret F (A i) := Classical.choice (retract hm hs hf hd (hg _))
      let q (i) : Ret F (before A Z i) := Classical.choice (retract hm hs hf hd (hg' i))
      obtain ⟨G, hG, hsp⟩ := sparse_union hm hs hf ha hz hz' r q
        (fun i ↦ ih _ (hi i) (A i) rfl)
      exact ⟨G, fun x hx y hy ↦ hG x (closure_mono hsub hx) y (closure_mono hsub hy),
        fun x hx ↦ hsp x (closure_mono hsub hx)⟩
  obtain ⟨G, hG, ht⟩ := main _ univ rfl
  rw [closure_univ] at hG ht
  let e (x : X) (g : G) := g.val x
  have he : Continuous e := continuous_pi fun g ↦ g.val.continuous
  refine ⟨inferInstance, inferInstance, G, e, (he.isClosedEmbedding ?_).isEmbedding, ?_⟩
  · exact fun x y h ↦ hG x trivial y trivial fun f hf ↦ congrFun h ⟨f,hf⟩
  intro x
  apply ((ht x trivial).preimage (Subtype.val_injective (p := (· ∈ G)))).mono
  exact fun g h ↦ ⟨g.property, h⟩


/-- A compact Hausdorff subspace of a W-group is Corson compact. -/
theorem group [h : EmbedsInWGroup X] : CorsonCompactSpace X := by
  have := EmbedsInWGroup.wSpace (X := X)
  have := WSpace.frechet (X := X)
  obtain ⟨G, t, hg, hw, e, he⟩ := h.out
  obtain ⟨g, htg⟩ := hg.out
  let : Group G := g
  have : IsTopologicalGroup G := htg
  obtain ⟨D, hd, hwin⟩ := hw.out 1
  let d (a b : X) := (e a)⁻¹ * e b
  let δ (p : X × X) := d p.1 p.2
  have hc : Continuous δ :=
    (he.continuous.comp continuous_fst).inv.mul (he.continuous.comp continuous_snd)
  let R (n : ℕ) (a b : Fin n → X) := δ ⁻¹' interior (D n (fun i ↦ d (a i) (b i)))
  refine corson ⟨R, fun _ _ _ ↦ isOpen_interior.preimage hc, ?_, ?_⟩
  · intro n a b x
    rw [show R n a b = _ from rfl, mem_preimage, mem_interior_iff_mem_nhds]
    simp only [δ, d, inv_mul_cancel]
    exact hd _ _
  intro A x y hx hy hxy
  by_contra hn
  obtain ⟨U, hu, heq⟩ := he.isInducing.isOpen_iff.mp
    (isClosed_singleton (x := y)).isOpen_compl
  have hx' : e x ∈ U := show x ∈ e ⁻¹' U from heq.symm ▸ hn
  have hy' : e y ∉ U := fun h ↦ (show y ∈ ({y}ᶜ : Set X) from heq ▸ h) rfl
  let L (w : G) := e x * w
  have hL : L ⁻¹' U ∈ 𝓝 (1 : G) :=
    (hu.preimage (continuous_const.mul continuous_id)).mem_nhds (by simpa [L])
  obtain ⟨K, hk, hcl, hku⟩ := exists_mem_nhds_isClosed_subset hL
  have hnot : δ (x,y) ∉ K := fun h ↦ hy' (by simpa [L, δ, d] using hku h)
  have hm : (x,y) ∈ closure (A ×ˢ A) := by rw [closure_prod_eq]; exact ⟨hx, hy⟩
  let V (n : ℕ) (a : Fin n → ↥(A ×ˢ A)) :=
    {z : ↥(A ×ˢ A) | δ z.val ∈ D n (fun i ↦ δ (a i).val) ∧ δ z.val ∉ K}
  have hv (n a) : (V n a).Nonempty := by
    let l := fun i : Fin n ↦ (a i).val.1
    let r := fun i : Fin n ↦ (a i).val.2
    have hh := hxy n l r (fun i ↦ (a i).property.1) (fun i ↦ (a i).property.2)
    obtain ⟨p, ⟨hp, hp'⟩, hpa⟩ := mem_closure_iff.mp hm _
      ((isOpen_interior.preimage hc).inter (hcl.preimage hc).isOpen_compl) ⟨hh, hnot⟩
    exact ⟨⟨p, hpa⟩, interior_subset hp, hp'⟩
  obtain ⟨s, hs⟩ := WSpace.play V hv
  have ht := hwin (fun n ↦ δ (s n).val) fun n ↦ (hs n).1
  obtain ⟨n, hn⟩ := (ht.eventually hk).exists
  exact (hs n).2 hn

/-- A compact Hausdorff proximal space is Corson compact. -/
theorem proximal [h : ProximalSpace X] : CorsonCompactSpace X := by
  have := ProximalSpace.wSpace (X := X)
  have := WSpace.frechet (X := X)
  obtain ⟨u, he, D, hd, hwin⟩ := h.out
  subst_vars
  choose E hm ho hs ht using fun n a ↦ comp_open_symm_mem_uniformity_sets (hd n a)
  refine corson ⟨fun n a _ ↦ E n a, fun n a _ ↦ ho n a,
    fun n a _ _ ↦ refl_mem_uniformity (hm n a), ?_⟩
  intro A x y hx hy hxy
  by_contra hn
  obtain ⟨U, V, hu, hv, hx', hy', huv⟩ := t2_separation hn
  obtain ⟨K, hk, hkc, hku⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx')
  obtain ⟨L, hl, hlc, hlv⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds hy')
  let B (n : ℕ) (a : Fin n → A) := {z | (x,z) ∈ E n (Subtype.val ∘ a)}
  have hB (n a) : B n a ∈ 𝓝 x ∧ B n a ∈ 𝓝 y := by
    have hb : IsOpen (B n a) := (ho n _).preimage (continuous_const.prodMk continuous_id)
    exact ⟨hb.mem_nhds (refl_mem_uniformity (hm _ _)),
      hb.mem_nhds (hxy n _ _ (fun i ↦ (a i).property) (fun i ↦ (a i).property))⟩
  let P (n : ℕ) (a : Fin n → A) :=
    match n with
    | 0 => B 0 Fin.elim0
    | n + 1 => B n (a ∘ Fin.castSucc)
  have hP (n a) : P n a ∈ 𝓝 x ∧ P n a ∈ 𝓝 y := by cases n <;> exact hB _ _
  let W (n : ℕ) := if n % 2 = 0 then K else L
  let R (n : ℕ) (a : Fin n → A) := {z : A | z.val ∈ B n a ∩ P n a ∩ W n}
  have hr (n a) : (R n a).Nonempty := by
    have hex : ((B n a ∩ P n a ∩ W n) ∩ A).Nonempty := by
      unfold W
      split
      · exact mem_closure_iff_nhds.mp hx _ (inter_mem (inter_mem (hB _ _).1 (hP _ _).1) hk)
      exact mem_closure_iff_nhds.mp hy _ (inter_mem (inter_mem (hB _ _).2 (hP _ _).2) hl)
    obtain ⟨z, hz, ha⟩ := hex
    exact ⟨⟨z, ha⟩, hz⟩
  obtain ⟨s, hσ⟩ := WSpace.play R hr
  let z := Subtype.val ∘ s
  have hz (n) : (z n, x) ∈ E n (past z n) :=
    have := hs n (past z n)
    SetRel.symm _ (hσ n).1.1
  obtain ⟨w, hw⟩ := hwin z (fun n ↦ ht n _ ⟨x, hz n, (hσ (n+1)).1.2⟩) x
    (fun n ↦ ht n _ ⟨x, hz n, refl_mem_uniformity (hm n _)⟩)
  have even : StrictMono (fun n : ℕ ↦ 2*n) := fun _ _ h ↦ by dsimp; omega
  have odd : StrictMono (fun n : ℕ ↦ 2*n+1) := fun _ _ h ↦ by dsimp; omega
  have hwK := hkc.mem_of_tendsto (hw.comp even.tendsto_atTop) (Eventually.of_forall fun n ↦
    show z (2*n) ∈ K by simpa [z, W] using (hσ (2*n)).2)
  have hwL := hlc.mem_of_tendsto (hw.comp odd.tendsto_atTop) (Eventually.of_forall fun n ↦
    show z (2*n+1) ∈ L by simpa [z, W, Nat.add_mod] using (hσ (2*n+1)).2)
  exact disjoint_left.mp huv (hku hwK) (hlv hwL)

end TopologyByExample.CorsonGames
