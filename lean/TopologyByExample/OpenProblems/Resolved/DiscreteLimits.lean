/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.Resolved.RemainderStars
import Mathlib.Tactic

/-!
# Avoiding limits of countable discrete sets in closed subspaces of ℕ*

Under CH, enumerate the sequences of clopens that can isolate a countable discrete
set. Maintain finite lists of clopens witnessing the compatibility of all choices of
boundedly many demands from finitely many earlier stages. A splitting argument gives
a new list avoiding any bounded number of sets isolated by the current sequence.
Separation of disjoint countable unions of clopens then keeps the eventual point
out of their closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology
open Cardinal hiding univ
open TopologyByExample.OpenProblems.Resolved.RemainderStars

namespace TopologyByExample.OpenProblems.Resolved.DiscreteLimits

private abbrev Y := BetaNatRemainder
private abbrev Mode := Set Y → Set Y
private abbrev Rule := Mode × Set Y

private def Piece (K B a : Set Y) : Prop :=
  IsClopen a ∧ (a ∩ K).Nonempty ∧ a ⊆ B

private def Good (K B : Set Y) (F : Finset Mode) (m : ℕ) : Prop :=
  ∃ A : Finset (Set Y), (∀ a ∈ A, Piece K B a) ∧
    ∀ T : Finset Rule, T.card ≤ m → (∀ t ∈ T, t.1 ∈ F) →
      ∃ a ∈ A, ∀ t ∈ T, a ⊆ t.1 t.2

private def Ready (K : Set Y) (R : Set Mode) (B : Set Y) : Prop :=
  ∀ F : Finset Mode, ↑F ⊆ R → ∀ m, Good K B F m

variable {K B U : Set Y} {R : Set Mode}

private theorem Ready.remove (hr : Ready K R B) (hu : IsClopen U) (hf : ¬Ready K R U) :
    Ready K R (B \ U) := by
  classical
  unfold Ready at hf
  push Not at hf
  obtain ⟨G, hg, n, hfail⟩ := hf
  intro F hF m
  obtain ⟨A, ha, hw⟩ := hr (F ∪ G) (by simpa using union_subset hF hg) (m + n)
  let L := A.filter (fun a ↦ ((a \ U) ∩ K).Nonempty)
  refine ⟨L.image (· \ U), ?_, ?_⟩
  · intro b hb
    obtain ⟨a, h, rfl⟩ := Finset.mem_image.mp hb
    obtain ⟨ha', hne⟩ := Finset.mem_filter.mp h
    exact ⟨(ha a ha').1.diff hu, hne, sdiff_subset_sdiff_left (ha a ha').2.2⟩
  intro T ht hT
  by_contra hn
  let C := A.filter (fun a ↦ ∀ t ∈ T, a ⊆ t.1 t.2)
  refine hfail ⟨C.image (· ∩ U), ?_, ?_⟩
  · intro c hc
    obtain ⟨a, h, rfl⟩ := Finset.mem_image.mp hc
    obtain ⟨ha', hs⟩ := Finset.mem_filter.mp h
    obtain ⟨ho, ⟨x, hx, hxK⟩, -⟩ := ha a ha'
    refine ⟨ho.inter hu, ⟨x, ⟨hx, ?_⟩, hxK⟩, inter_subset_right⟩
    by_contra hxu
    exact hn ⟨a \ U, Finset.mem_image_of_mem _ (Finset.mem_filter.mpr
      ⟨ha', x, ⟨hx, hxu⟩, hxK⟩), fun t h ↦ sdiff_subset.trans (hs _ h)⟩
  intro S hs hS
  have hcard := (Finset.card_union_le T S).trans (Nat.add_le_add ht hs)
  obtain ⟨a, ha', h⟩ := hw (T ∪ S) hcard (fun t h ↦ Finset.mem_union.mpr
    ((Finset.mem_union.mp h).imp (hT t) (hS t)))
  have hc : a ∈ C := Finset.mem_filter.mpr ⟨ha', fun t ht' ↦ h t (Finset.mem_union_left _ ht')⟩
  exact ⟨_, Finset.mem_image_of_mem _ hc,
    fun t ht' ↦ inter_subset_left.trans (h t (Finset.mem_union_right _ ht'))⟩

private theorem Ready.adjoin {M : Mode}
    (h : ∀ F : Finset Mode, ↑F ⊆ R → ∀ m : ℕ, ∃ A : Finset (Set Y),
      (∀ a ∈ A, Piece K univ a) ∧
      ∀ T : Finset Rule, T.card ≤ m → (∀ t ∈ T, t.1 ∈ F) →
      ∀ D : Finset (Set Y), D.card ≤ m → ∃ a ∈ A,
        (∀ t ∈ T, a ⊆ t.1 t.2) ∧ ∀ d ∈ D, a ⊆ M d) :
    Ready K (insert M R) univ := by
  classical
  intro F hF m
  have hs : ↑(F.erase M) ⊆ R := by
    intro N hN
    obtain ⟨hne, hn⟩ := Finset.mem_erase.mp hN
    exact (hF hn).resolve_left hne
  obtain ⟨A, ha, hw⟩ := h _ hs m
  refine ⟨A, ha, fun T ht hT ↦ ?_⟩
  let S := T.filter (fun t ↦ t.1 ≠ M)
  have hS (t) (h : t ∈ S) : t.1 ∈ F.erase M := by
    obtain ⟨h₁, h₂⟩ := Finset.mem_filter.mp h
    exact Finset.mem_erase.mpr ⟨h₂, hT _ h₁⟩
  obtain ⟨a, ha', h₁, h₂⟩ := hw S ((Finset.card_filter_le _ _).trans ht) hS
    (T.image Prod.snd) (Finset.card_image_le.trans ht)
  refine ⟨a, ha', fun t ht' ↦ ?_⟩
  by_cases he : t.1 = M
  · rw [he]
    exact h₂ _ (Finset.mem_image_of_mem _ ht')
  exact h₁ t (Finset.mem_filter.mpr ⟨ht', he⟩)

private def Crowded (K : Set Y) : Prop :=
  ∀ a : Set Y, IsClopen a → (a ∩ K).Nonempty → ¬ (a ∩ K).Subsingleton

private theorem split (hc : Crowded K) {a : Set Y} (ha : IsClopen a) (hne : (a ∩ K).Nonempty)
    (m : ℕ) : ∃ L : Finset (Set Y), (∀ b ∈ L, Piece K a b) ∧
      ∀ D : Finset (Set Y), D.card ≤ m → ∃ b ∈ L, ∀ d ∈ D,
        (a ∩ d).Subsingleton → Disjoint b d := by
  classical
  induction m generalizing a with
  | zero =>
    exact ⟨{a}, by simpa [Piece] using And.intro ha hne,
      fun D hd ↦ ⟨a, Finset.mem_singleton_self _,
        by simp [Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hd)]⟩⟩
  | succ m ih =>
    obtain ⟨x, ⟨hx, hx'⟩, y, ⟨hy, hy'⟩, hne'⟩ := not_subsingleton_iff.mp (hc a ha hne)
    obtain ⟨V, hv, hxv, hsub⟩ := exists_isClopen_subset
      (ha.isOpen.sdiff (isClosed_singleton (X := Y) (x := y))) (show x ∈ a \ {y} from ⟨hx, hne'⟩)
    have hV : V ⊆ a := hsub.trans sdiff_subset
    have hyv : y ∈ a \ V := ⟨hy, fun h ↦ (hsub h).2 rfl⟩
    obtain ⟨L, hl, hl'⟩ := ih hv ⟨x, hxv, hx'⟩
    obtain ⟨R, hr, hr'⟩ := ih (ha.diff hv) ⟨y, hyv, hy'⟩
    refine ⟨L ∪ R, ?_, fun D hd ↦ ?_⟩
    · intro b hb
      rcases Finset.mem_union.mp hb with h | h
      · obtain ⟨ho, hn, hs⟩ := hl _ h
        exact ⟨ho, hn, hs.trans hV⟩
      obtain ⟨ho, hn, hs⟩ := hr _ h
      exact ⟨ho, hn, hs.trans sdiff_subset⟩
    rcases D.eq_empty_or_nonempty with rfl | ⟨d, hd'⟩
    · obtain ⟨b, hb, h⟩ := hl' ∅ (by simp)
      exact ⟨b, Finset.mem_union_left _ hb, by simp⟩
    have hcard : (D.erase d).card ≤ m := by
      rw [Finset.card_erase_of_mem hd']
      omega
    by_cases h : (a ∩ d).Subsingleton → Disjoint V d
    · obtain ⟨b, hb, hb'⟩ := hl' _ hcard
      refine ⟨b, Finset.mem_union_left _ hb, fun e he he' ↦ ?_⟩
      by_cases heq : e = d
      · subst e
        exact (h he').mono_left (hl _ hb).2.2
      exact hb' e (Finset.mem_erase.mpr ⟨heq, he⟩) (he'.anti (inter_subset_inter_left _ hV))
    push Not at h
    obtain ⟨z, hz, hzd⟩ := not_disjoint_iff_nonempty_inter.mp h.2
    obtain ⟨b, hb, hb'⟩ := hr' _ hcard
    refine ⟨b, Finset.mem_union_right _ hb, fun e he he' ↦ ?_⟩
    by_cases heq : e = d
    · subst e
      refine disjoint_left.mpr fun w hw hwd ↦ ?_
      have hw' := (hr _ hb).2.2 hw
      exact hw'.2 ((h.1 ⟨hV hz, hzd⟩ ⟨hw'.1, hwd⟩) ▸ hz)
    exact hb' e (Finset.mem_erase.mpr ⟨heq, he⟩)
      (he'.anti (inter_subset_inter_left _ sdiff_subset))

private def IsolatedBy (K : Set Y) (V : ℕ → Set Y) (D : Set Y) : Prop :=
  D ⊆ K ∧ D ⊆ ⋃ n, V n ∧ ∀ n, (V n ∩ D).Subsingleton

private def Protects (K : Set Y) (V : ℕ → Set Y) (M : Mode) : Prop :=
  ∀ D : Set Y, IsolatedBy K V D → ∀ p ∈ closure (M D), p ∉ closure D \ D

variable {V : ℕ → Set Y}

private theorem thin (hc : Crowded K) (hv : ∀ n, IsClopen (V n)) {a : Set Y}
    (ha : Piece K B a) (m : ℕ) :
    ∃ L : Finset (Set Y), (∀ b ∈ L, Piece K a b) ∧
      ∀ D : Finset (Set Y), D.card ≤ m → ∃ b ∈ L, ∀ d ∈ D,
        IsolatedBy K V d → Disjoint b d := by
  have aux : ∃ c, Piece K a c ∧ ∀ d, IsolatedBy K V d → (c ∩ d).Subsingleton := by
    by_cases h : ∃ n, ((a ∩ V n) ∩ K).Nonempty
    · obtain ⟨n, hn⟩ := h
      exact ⟨a ∩ V n, ⟨ha.1.inter (hv n), hn, inter_subset_left⟩, fun d hd ↦
        (hd.2.2 n).anti (inter_subset_inter_left _ inter_subset_right)⟩
    refine ⟨a, ⟨ha.1, ha.2.1, Subset.rfl⟩, fun d hd x hx ↦ ?_⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hd.2.1 hx.2)
    exact (h ⟨n, x, ⟨hx.1, hn⟩, hd.1 hx.2⟩).elim
  obtain ⟨c, ⟨ho, hn, hs⟩, h⟩ := aux
  obtain ⟨L, hl, hl'⟩ := split hc ho hn m
  refine ⟨L, ?_, fun D hd ↦ ?_⟩
  · intro b hb
    obtain ⟨ho', hn', hs'⟩ := hl _ hb
    exact ⟨ho', hn', hs'.trans hs⟩
  obtain ⟨b, hb, hb'⟩ := hl' D hd
  exact ⟨b, hb, fun d hd' hh ↦ hb' d hd' (h d hh)⟩

private theorem refine_list (hc : Crowded K) (hv : ∀ n, IsClopen (V n))
    {F : Finset Mode} {m : ℕ} (h : Good K B F m) :
    ∃ L : Finset (Set Y), (∀ b ∈ L, Piece K B b) ∧
      ∀ T : Finset Rule, T.card ≤ m → (∀ t ∈ T, t.1 ∈ F) →
      ∀ D : Finset (Set Y), D.card ≤ m → ∃ b ∈ L, (∀ t ∈ T, b ⊆ t.1 t.2) ∧
        ∀ d ∈ D, IsolatedBy K V d → Disjoint b d := by
  classical
  obtain ⟨A, ha, ht⟩ := h
  choose L hl hl' using fun a : A ↦ thin hc hv (ha a.val a.property) m
  refine ⟨A.attach.biUnion L, ?_, fun T ht' hT D hd ↦ ?_⟩
  · intro b hb
    obtain ⟨a, -, hab⟩ := Finset.mem_biUnion.mp hb
    obtain ⟨ho, hn, hs⟩ := hl a _ hab
    exact ⟨ho, hn, hs.trans (ha _ a.property).2.2⟩
  obtain ⟨a, ha', hsat⟩ := ht _ ht' hT
  obtain ⟨b, hb, hdis⟩ := hl' ⟨a, ha'⟩ D hd
  exact ⟨b, Finset.mem_biUnion.mpr ⟨_, Finset.mem_attach _ _, hb⟩,
    fun t h ↦ (hl _ _ hb).2.2.trans (hsat _ h), hdis⟩

private theorem trap (n : ℕ) (hv : IsClopen (V n)) (hr : Ready K R (V n)) :
    ∃ M, Ready K (insert M R) univ ∧ Protects K V M := by
  refine ⟨fun _ ↦ V n, Ready.adjoin ?_, ?_⟩
  · intro F hF m
    obtain ⟨A, ha, hw⟩ := hr _ hF m
    refine ⟨A, fun a h ↦ ⟨(ha _ h).1, (ha _ h).2.1, subset_univ _⟩, fun T ht hT D hd ↦ ?_⟩
    obtain ⟨a, h, hs⟩ := hw _ ht hT
    exact ⟨a, h, hs, fun _ _ ↦ (ha _ h).2.2⟩
  intro D hd p hp h
  have hpv := hv.isClosed.closure_subset hp
  have hc : p ∈ closure (V n ∩ D) := by
    refine mem_closure_iff.mpr fun W hw hpw ↦ ?_
    obtain ⟨x, ⟨hx, hxv⟩, hxd⟩ := mem_closure_iff.mp h.1 _ (hw.inter hv.isOpen) ⟨hpw, hpv⟩
    exact ⟨x, hx, hxv, hxd⟩
  exact h.2 (((hd.2.2 n).finite.isClosed.closure_subset hc).2)

private theorem step (hc : Crowded K) (hv : ∀ n, IsClopen (V n)) (hr : Ready K R univ)
    (hcount : R.Countable) : ∃ M, Ready K (insert M R) univ ∧ Protects K V M := by
  classical
  by_cases h : ∃ n, Ready K R (V n)
  · obtain ⟨n, hn⟩ := h
    exact trap n (hv n) hn
  let B (k : ℕ) := (⋃ n ∈ Finset.range k, V n)ᶜ
  have hB (k : ℕ) : Ready K R (B k) := by
    induction k with
    | zero => simpa [B] using hr
    | succ k ih =>
      have he : B (k + 1) = B k \ V k := by
        unfold B
        rw [Finset.range_add_one, Finset.set_biUnion_insert]
        ext
        simp [and_comm]
      rw [he]
      exact ih.remove (hv k) (fun hh ↦ h ⟨k, hh⟩)
  have := hcount.to_subtype
  obtain ⟨f, hf⟩ := exists_surjective_nat (Finset R × ℕ)
  let F (k) := (f k).1.image (@Subtype.val _ (· ∈ R))
  have hF (k) : ↑(F k) ⊆ R := by
    intro i hi
    obtain ⟨a, -, rfl⟩ := Finset.mem_image.mp hi
    exact a.property
  choose L hl hs using fun k ↦ refine_list hc hv (hB k _ (hF k) (f k).2)
  let A (D : Set Y) (k : ℕ) :=
    ⋃ b ∈ (L k).filter (fun b ↦ IsolatedBy K V D → Disjoint b D), b
  refine ⟨fun D ↦ ⋃ k, A D k, Ready.adjoin ?_, ?_⟩
  · intro G hG m
    let E := G.attach.image (fun i ↦ (⟨i.val, hG i.property⟩ : R))
    obtain ⟨k, hk⟩ := hf (E, m)
    refine ⟨L k, fun b hb ↦ ⟨(hl k _ hb).1, (hl k _ hb).2.1, subset_univ _⟩,
      fun T ht hT D hd ↦ ?_⟩
    have he : G ⊆ F k := by
      intro i hi
      unfold F
      rw [hk]
      exact Finset.mem_image.mpr ⟨⟨i, hG hi⟩, Finset.mem_image.mpr
        ⟨⟨i, hi⟩, Finset.mem_attach _ _, rfl⟩, rfl⟩
    have hm : (f k).2 = m := by rw [hk]
    obtain ⟨b, hb, ht', hd'⟩ := hs k T (hm ▸ ht) (fun t h ↦ he (hT t h)) D (hm ▸ hd)
    exact ⟨b, hb, ht', fun d h ↦ (subset_iUnion₂_of_subset b (Finset.mem_filter.mpr
      ⟨hb, hd' d h⟩) Subset.rfl).trans (subset_iUnion (A d) k)⟩
  intro D hd p hp hp'
  have ha (k) : IsClopen (A D k) :=
    isClopen_biUnion_finset fun b hb ↦ (hl k _ (Finset.mem_filter.mp hb).1).1
  let W (n : ℕ) := V n \ ⋃ k ∈ Finset.range (n + 1), A D k
  have hw (n) : IsClopen (W n) := (hv n).diff (isClopen_biUnion_finset fun k _ ↦ ha k)
  have hsub : D ⊆ ⋃ n, W n := by
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hd.2.1 hx)
    refine mem_iUnion.mpr ⟨n, hn, fun h ↦ ?_⟩
    obtain ⟨k, -, hk⟩ := mem_iUnion₂.mp h
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp hk
    exact disjoint_left.mp ((Finset.mem_filter.mp hb).2 hd) hxb hx
  refine disjoint_left.mp (disjoint_closure ha hw ?_) hp (closure_mono hsub hp'.1)
  intro k n
  refine disjoint_left.mpr fun x hx hx' ↦ ?_
  by_cases hnk : n < k
  · obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp hx
    exact (hl k _ (Finset.mem_filter.mp hb).1).2.2 hxb
      (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr hnk, hx'.1⟩)
  exact hx'.2 (mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr (by omega), hx⟩)

private theorem limit {I : Type} [LinearOrder I] (hk : K.Nonempty) (M : I → Mode)
    (s : Set I) (h : ∀ i ∈ s, Ready K (insert (M i) (M '' Iio i)) univ) :
    Ready K (M '' s) univ := by
  classical
  intro F hF m
  rcases F.eq_empty_or_nonempty with rfl | hf
  · refine ⟨{univ}, ?_, fun T _ hT ↦ ⟨univ, Finset.mem_singleton_self _,
      fun t ht ↦ (Finset.notMem_empty _ (hT t ht)).elim⟩⟩
    simpa [Piece] using And.intro (isClopen_univ (X := Y)) hk
  choose j hj he using fun i : F ↦ hF i.property
  let t := F.attach.image j
  have ht : t.Nonempty := hf.attach.image j
  have hi : t.max' ht ∈ s := by
    obtain ⟨i, -, h⟩ := Finset.mem_image.mp (t.max'_mem ht)
    exact h ▸ hj i
  apply h _ hi F _ m
  intro N hn
  let i : F := ⟨N, hn⟩
  have hle := Finset.le_max' t _ (Finset.mem_image_of_mem j (Finset.mem_attach F i))
  rcases hle.eq_or_lt with e | e
  · exact Or.inl ((he i).symm.trans (congrArg M e))
  exact Or.inr ⟨j i, e, he i⟩

private def Code := ℕ → Set ℕ

private theorem prepare (hch : (𝔠 : Cardinal.{0}) = ℵ₁) (hc : Crowded K) (hk : K.Nonempty) :
    ∃ M : Code → Mode, Ready K (range M) univ ∧
      ∀ i, Protects K (fun n ↦ star (i n)) (M i) := by
  classical
  obtain ⟨lo, wf, hord⟩ := exists_ord_eq_type_lt Code
  have hsize : #Code = ℵ₁ := by
    simp only [Code, mk_arrow, mk_set, mk_nat, lift_id, two_power_aleph0,
      continuum_power_aleph0, ← hch]
  have cnt (i : Code) : Countable (Iio i) :=
    mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp ((mk_Iio_lt i hord).trans_eq hsize))
  let earlier (i : Code) (p : ∀ j, j < i → Mode) := range fun j : Iio i ↦ p j.val j.property
  have aux (i : Code) (p : ∀ j, j < i → Mode) :
      ∃ M, Ready K (earlier i p) univ →
        Ready K (insert M (earlier i p)) univ ∧ Protects K (fun n ↦ star (i n)) M := by
    by_cases h : Ready K (earlier i p) univ
    · have := cnt i
      obtain ⟨m, hm⟩ := step hc (fun n ↦ isClopen_star (i n)) h (countable_range _)
      exact ⟨m, fun _ ↦ hm⟩
    exact ⟨id, fun e ↦ (h e).elim⟩
  choose f hf using aux
  let M : Code → Mode := WellFoundedLT.fix f
  have done' (i) : Ready K (insert (M i) (M '' Iio i)) univ ∧
      Protects K (fun n ↦ star (i n)) (M i) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      have h := hf i (fun j _ ↦ M j)
      have he : earlier i (fun j _ ↦ M j) = M '' Iio i := by
        ext
        simp [earlier]
      rw [he] at h
      have hM : M i = f i (fun j _ ↦ M j) := by
        conv_lhs => unfold M; rw [WellFoundedLT.fix_eq]
      rw [hM]
      exact h (limit hk M (Iio i) fun j hj ↦ (ih j hj).1)
  exact ⟨M, by simpa using limit hk M univ fun i _ ↦ (done' i).1, fun i ↦ (done' i).2⟩

private theorem realise (hK : IsCompact K) {M : Code → Mode} (hr : Ready K (range M) univ) :
    ∃ p ∈ K, ∀ i D, p ∈ closure (M i D) := by
  classical
  let U (t : Code × Set Y) := closure (M t.1 t.2)
  have aux (S : Finset (Code × Set Y)) : (K ∩ ⋂ s ∈ S, U s).Nonempty := by
    let f (s : Code × Set Y) : Rule := (M s.1, s.2)
    let F := S.image fun s ↦ M s.1
    have hs : ↑F ⊆ range M := by
      intro N hN
      obtain ⟨s, -, rfl⟩ := Finset.mem_image.mp hN
      exact mem_range_self _
    obtain ⟨A, ha, hw⟩ := hr _ hs S.card
    have hF : ∀ t ∈ S.image f, t.1 ∈ F := by
      intro t ht
      obtain ⟨s, h, rfl⟩ := Finset.mem_image.mp ht
      exact Finset.mem_image_of_mem _ h
    obtain ⟨a, h, hs⟩ := hw _ Finset.card_image_le hF
    obtain ⟨x, hx, hxK⟩ := (ha a h).2.1
    exact ⟨x, hxK, mem_iInter₂.mpr fun s h ↦ subset_closure
      (hs _ (Finset.mem_image_of_mem f h) hx)⟩
  obtain ⟨p, hp, hp'⟩ := hK.inter_iInter_nonempty U (fun _ ↦ isClosed_closure) aux
  exact ⟨p, hp, fun i D ↦ mem_iInter.mp hp' (i, D)⟩

/-- Under CH every nonempty compact subspace of ℕ* has a point that is not an
accumulation point of any countable discrete subset of the subspace. -/
public theorem compact (hch : (𝔠 : Cardinal.{0}) = ℵ₁) {K : Set BetaNatRemainder}
    (hK : IsCompact K) (hk : K.Nonempty) :
    ∃ p ∈ K, ∀ D ⊆ K, D.Countable → IsDiscrete D → p ∉ closure D \ D := by
  classical
  by_cases hc : Crowded K
  swap
  · unfold Crowded at hc
    push Not at hc
    obtain ⟨a, ha, ⟨p, hp, hpk⟩, hs⟩ := hc
    refine ⟨p, hpk, fun D hD _ _ h ↦ ?_⟩
    obtain ⟨x, hx, hxd⟩ := mem_closure_iff.mp h.1 _ ha.isOpen hp
    exact h.2 ((hs ⟨hx, hD hxd⟩ ⟨hp, hpk⟩) ▸ hxd)
  obtain ⟨M, hr, hm⟩ := prepare hch hc hk
  obtain ⟨p, hp, hp'⟩ := realise hK hr
  refine ⟨p, hp, fun D hD hd hdis h ↦ ?_⟩
  rcases D.eq_empty_or_nonempty with rfl | hn
  · simpa using h.1
  obtain ⟨d, he⟩ := hd.exists_eq_range hn
  have aux (n : ℕ) : ∃ A, d n ∈ star A ∧ (star A ∩ D).Subsingleton := by
    have hd' : d n ∈ D := he.symm ▸ mem_range_self n
    obtain ⟨U, hu, hU⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hdis _ hd'
    obtain ⟨A, ha, hs⟩ := exists_star_subset hu (hU.ge rfl).1
    refine ⟨A, ha, ?_⟩
    exact (subsingleton_singleton (a := d n)).anti ((inter_subset_inter_left _ hs).trans hU.le)
  choose i hi hi' using aux
  refine hm i D ⟨hD, ?_, hi'⟩ p (hp' i D) h
  rw [he]
  rintro _ ⟨n, rfl⟩
  exact mem_iUnion.mpr ⟨n, hi n⟩

/-- A decreasing chain of copies of βℕ in ℕ* has the requested point under CH. -/
public theorem op3425 (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SpmAndArxivSurveys.HartVanMillDecreasingChainBetaNatPointOutsideCountableDiscrete := by
  intro κ K _ hcof hK hdec
  have hc (i) : IsCompact (K i) := isCompact_iff_compactSpace.mpr
    (hK i).some.symm.compactSpace
  have hn (i) : (K i).Nonempty := ⟨_, ((hK i).some.symm (stoneCechUnit 0)).property⟩
  have hd : Directed (· ⊇ ·) K := by
    have hm : Antitone K := antitone_iff_forall_lt.mpr fun i j h ↦ (hdec i j h).1
    exact fun i j ↦ ⟨max i j, hm (le_max_left _ _), hm (le_max_right _ _)⟩
  have : Nonempty κ.ToType := by
    by_contra! h
    have hc' : κ.card = 0 := (mk_toType _).symm.trans (by simp)
    have := (Ordinal.cof_le_card κ).trans_eq hc'
    exact (not_lt_of_ge (bot_le : (0 : Cardinal.{0}) ≤ ℵ₀)) (hcof.trans_le this)
  exact compact hch (isClosed_iInter fun i ↦ (hc i).isClosed).isCompact
    (IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K hd hn hc
      (fun i ↦ (hc i).isClosed))

end TopologyByExample.OpenProblems.Resolved.DiscreteLimits
