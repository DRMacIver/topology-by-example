/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch27
import Halbeisen.Glossary.Ch26
import Halbeisen.Ch11.I11_16

/-!
# Halbeisen 27.6: Mathias forcing for a Ramsey ultrafilter and restricted Laver forcing are equivalent

The item asserts that, for a Ramsey ultrafilter `U`, the Mathias poset `M_U` and the restricted Laver
poset `L_U` are equivalent forcing notions. Equivalence is proved through a dense embedding `h` from
`M_U` to `L_U`, which the book defines by sending a Mathias condition `(s̃, x)` to the Laver condition with
stem the increasing enumeration of `s̃` and with the tree built from `x`. The book leaves that tree
implicit; `laverTreeOf` is the tree whose nodes are fixed by the book's clauses. The formalisation states
the existence of such a map, and that every map with these values is a dense embedding (the two clauses
of Chapter 15's `IsDenseEmbedding`). The claim that `L_U` and `M_U` are equivalent in the sense of
Chapter 15 is not formalized: that notion is defined through generic models and is a deferred meta-level
notion (class `DEFERRED_META`), reached from the dense embedding via the book's Fact 15.3.

Conventions: the Mathias poset is `MathiasPoset` of the family of sets in `U`, the restricted Laver poset
is `LaverRestricted` of `U` viewed as a filter. The hypothesis that `U` is a free filter is the restoration
that Chapter 27 requires for `L_F`; it follows from `IsRamseyUltrafilter U`. The forcing-notion hypotheses
of Chapter 15 are added to the dense-embedding statement, as the book speaks of forcing notions there. The
book's `max(∅)` is not fixed; for the empty stem the tree clause is read as vacuous, as in Chapter 26.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- The family of sets in the ultrafilter `U`, the family `E` over which the Mathias poset `M_U` is built. -/
def ultrafilterFamily (U : Ultrafilter ℕ) : Set (Set ℕ) :=
  {x | x ∈ U}

-- LOCAL DEF
/-- The tree `T(x)` of the book's map for a stem `s` (a strictly increasing list) and a set `x`. Its nodes are
the strictly increasing lists that are initial segments of `s`, together with the lists extending `s` whose
entries after `s` all lie in `x`. For a node `t` extending `s`, the next set is `x` above `max t`, which is the
book's `x \ (max t + 1)`. -/
def laverTreeOf (s : List ℕ) (x : Set ℕ) : Set (List ℕ) :=
  {t | t ∈ seqLT ∧ (InitSeg t s ∨ (InitSeg s t ∧ ∀ n ∈ t.drop s.length, n ∈ x))}

/-! ### Sorted lists -/

private lemma sort_pairwise_lt (s : Finset ℕ) : (s.sort (· ≤ ·)).Pairwise (· < ·) := by
  have h1 : (s.sort (· ≤ ·)).Pairwise (· ≤ ·) := Finset.pairwise_sort s (· ≤ ·)
  have h2 : (s.sort (· ≤ ·)).Pairwise (· ≠ ·) := Finset.sort_nodup s (· ≤ ·)
  exact (h1.and h2).imp fun h => lt_of_le_of_ne h.1 h.2

private lemma sort_insert_max (t : Finset ℕ) (b : ℕ) (hb : ∀ x ∈ t, x < b) :
    (insert b t).sort (· ≤ ·) = t.sort (· ≤ ·) ++ [b] := by
  have hbt : b ∉ t := fun h => lt_irrefl b (hb b h)
  have hnd : (t.sort (· ≤ ·) ++ [b]).Nodup := by
    refine List.nodup_append.2 ⟨Finset.sort_nodup _ _, List.nodup_singleton _, ?_⟩
    intro x hx y hy hxy
    rw [List.mem_singleton] at hy
    subst hy
    subst hxy
    exact hbt ((Finset.mem_sort _).1 hx)
  have hperm : List.Perm ((insert b t).sort (· ≤ ·)) (t.sort (· ≤ ·) ++ [b]) :=
    (List.perm_ext_iff_of_nodup (Finset.sort_nodup _ _) hnd).2 fun x => by
      simp [Finset.mem_sort, or_comm]
  refine List.Perm.eq_of_pairwise' (Finset.pairwise_sort _ _) ?_ hperm
  refine List.pairwise_append.2 ⟨Finset.pairwise_sort _ _, List.pairwise_singleton _ _, ?_⟩
  intro a ha c hc
  rw [List.mem_singleton] at hc
  subst hc
  exact (hb a ((Finset.mem_sort _).1 ha)).le

private lemma sort_initSeg_aux : ∀ t : Finset ℕ, ∀ s : Finset ℕ, s ⊆ t →
    (∀ a ∈ s, ∀ b ∈ t, b ∉ s → a < b) → s.sort (· ≤ ·) <+: t.sort (· ≤ ·) := by
  intro t
  induction t using Finset.induction_on_max with
  | empty =>
    intro s hst _
    have : s = ∅ := Finset.subset_empty.1 hst
    subst this
    simp
  | insert b t hlt ih =>
    intro s hst hcond
    by_cases hb : b ∈ s
    · have hts : t ⊆ s := by
        intro c hc
        by_contra hcs
        exact absurd (hcond b hb c (Finset.mem_insert_of_mem hc) hcs) (not_lt.2 (hlt c hc).le)
      have hseq : s = insert b t := by
        apply Finset.Subset.antisymm hst
        intro c hc
        rcases Finset.mem_insert.1 hc with rfl | hc'
        · exact hb
        · exact hts hc'
      subst hseq
      exact List.prefix_refl _
    · have hsub : s ⊆ t := by
        intro c hc
        rcases Finset.mem_insert.1 (hst hc) with rfl | h
        · exact absurd hc hb
        · exact h
      have hcond' : ∀ a ∈ s, ∀ c ∈ t, c ∉ s → a < c := fun a ha c hc hcs =>
        hcond a ha c (Finset.mem_insert_of_mem hc) hcs
      rw [sort_insert_max t b hlt]
      exact (ih s hsub hcond').trans (List.prefix_append _ _)

private lemma sort_initSeg (s t : Finset ℕ) (hst : s ⊆ t)
    (hcond : ∀ a ∈ s, ∀ b ∈ t, b ∉ s → a < b) :
    InitSeg (s.sort (· ≤ ·)) (t.sort (· ≤ ·)) :=
  (initSeg_iff_isPrefix _ _).2 (sort_initSeg_aux t s hst hcond)

/-! ### Small list and filter facts -/

private lemma not_mem_of_nodup_append {A B : List ℕ} {x : ℕ} (hn : (A ++ B).Nodup) (hx : x ∈ B) :
    x ∉ A := by
  intro hA
  exact (List.nodup_append.1 hn).2.2 x hA x hx rfl

private lemma exists_bound_of_range (A : ℕ → ℕ) (l : List ℕ) (h : ∀ x ∈ l, x ∈ Set.range A) :
    ∃ i, ∀ x ∈ l, ∃ k < i, x = A k := by
  induction l with
  | nil => exact ⟨0, by simp⟩
  | cons y l ih =>
    obtain ⟨i, hi⟩ := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    obtain ⟨k, hk⟩ := h y List.mem_cons_self
    refine ⟨max i (k + 1), ?_⟩
    intro x hx
    rcases List.mem_cons.1 hx with rfl | hx
    · exact ⟨k, by omega, hk.symm⟩
    · obtain ⟨j, hj, hxj⟩ := hi x hx
      exact ⟨j, by omega, hxj⟩

private lemma cofinite_compl_mem {U : Filter ℕ} (hF : IsFreeFilter U) (B : ℕ) :
    (Set.Iic B)ᶜ ∈ U :=
  ((isFreeFilter_iff U).1 hF).2 _ (by rw [compl_compl]; exact Set.finite_Iic B)

/-! ### The trees `T(x)` as Laver trees -/

private lemma laverTreeOf_isIncTree (s : List ℕ) (x : Set ℕ) : IsIncTree (laverTreeOf s x) := by
  refine ⟨fun t ht => ht.1, fun t ht u hu => ?_⟩
  obtain ⟨htSeq, hcase⟩ := ht
  have huSeq : u ∈ seqLT := List.Pairwise.sublist ((initSeg_iff_isPrefix _ _).1 hu).sublist htSeq
  refine ⟨huSeq, ?_⟩
  rcases hcase with hts | ⟨hst, htail⟩
  · exact Or.inl (initSeg_trans hu hts)
  · have hut := (initSeg_iff_isPrefix _ _).1 hu
    obtain ⟨w, hw⟩ := hut
    by_cases hl : u.length ≤ s.length
    · left
      refine (initSeg_iff_isPrefix _ _).2 ?_
      exact List.prefix_of_prefix_length_le ⟨w, hw⟩ ((initSeg_iff_isPrefix _ _).1 hst) hl
    · right
      refine ⟨(initSeg_iff_isPrefix _ _).2 (List.prefix_of_prefix_length_le
        ((initSeg_iff_isPrefix _ _).1 hst) ⟨w, hw⟩ (by omega)), ?_⟩
      intro n hn
      apply htail n
      rw [← hw, List.drop_append_of_le_length (by omega : s.length ≤ u.length)]
      exact List.mem_append_left _ hn

/-- Members of the tree of `S`, extending `S`, have their tail in `x`. -/
private lemma tail_mem_of_tree {S t : List ℕ} {x : Set ℕ} (ht : t ∈ laverTreeOf S x) :
    ∀ n ∈ t.drop S.length, n ∈ x := by
  obtain ⟨_, hcase⟩ := ht
  rcases hcase with h | ⟨_, h⟩
  · intro n hn
    rw [List.drop_eq_nil_of_le h.1] at hn
    simp at hn
  · exact h

private lemma laverTree_next_superset {S : List ℕ} {x : Set ℕ} {t : List ℕ}
    (ht : t ∈ laverTreeOf S x) (hSt : InitSeg S t) {n : ℕ} (hn : n ∈ x)
    (hbound : ∀ y ∈ t, y < n) : n ∈ nextSet (laverTreeOf S x) t := by
  show t ++ [n] ∈ laverTreeOf S x
  have htSeq : t ∈ seqLT := ht.1
  refine ⟨?_, Or.inr ⟨?_, ?_⟩⟩
  · refine List.pairwise_append.2 ⟨htSeq, List.pairwise_singleton _ _, ?_⟩
    intro a ha b hb
    rw [List.mem_singleton] at hb
    subst hb
    exact hbound a ha
  · exact (initSeg_iff_isPrefix _ _).2 (((initSeg_iff_isPrefix _ _).1 hSt).trans (List.prefix_append _ _))
  · have hle : S.length ≤ t.length := hSt.1
    rw [List.drop_append_of_le_length hle]
    intro y hy
    rcases List.mem_append.1 hy with h | h
    · exact tail_mem_of_tree ht y h
    · rw [List.mem_singleton] at h
      subst h
      exact hn

private lemma laverTree_next_mem (U : Filter ℕ) (hF : IsFreeFilter U) (S : List ℕ) (x : Set ℕ)
    (hxU : x ∈ U) (t : List ℕ) (ht : t ∈ laverTreeOf S x) (hSt : InitSeg S t) :
    nextSet (laverTreeOf S x) t ∈ U := by
  refine Filter.mem_of_superset (Filter.inter_mem hxU (cofinite_compl_mem hF t.sum)) ?_
  rintro n ⟨hn, hnB⟩
  refine laverTree_next_superset ht hSt hn (fun y hy => ?_)
  have h1 : y ≤ t.sum := List.le_sum_of_mem hy
  have h2 : t.sum < n := lt_of_not_ge (fun h => hnB (by simpa using h))
  omega

private lemma laverTree_next_infinite (U : Filter ℕ) (hF : IsFreeFilter U) (S : List ℕ) (x : Set ℕ)
    (hxU : x ∈ U) (t : List ℕ) (ht : t ∈ laverTreeOf S x) (hSt : InitSeg S t) :
    (nextSet (laverTreeOf S x) t).Infinite := by
  have hinf : x.Infinite := ((isFreeFilter_iff U).1 hF).1 x hxU
  refine Set.Infinite.mono (s := x \ Set.Iic t.sum) ?_ (hinf.sdiff (Set.finite_Iic t.sum))
  intro n hn
  refine laverTree_next_superset ht hSt hn.1 (fun y hy => ?_)
  have h1 : y ≤ t.sum := List.le_sum_of_mem hy
  have h2 : ¬ n ≤ t.sum := hn.2
  omega

private lemma laverTree_isLaverStem (U : Filter ℕ) (hF : IsFreeFilter U) (S : List ℕ) (x : Set ℕ)
    (hS : S.Pairwise (· < ·)) (hxU : x ∈ U) : IsLaverStem (laverTreeOf S x) S := by
  refine ⟨?_, ?_, ?_⟩
  · refine ⟨hS, Or.inr ⟨initSeg_refl S, ?_⟩⟩
    intro n hn
    simp at hn
  · intro t ht
    rcases ht.2 with h | h
    · exact Or.inl h
    · exact Or.inr h.1
  · intro t ht hSt
    exact laverTree_next_infinite U hF S x hxU t ht hSt

/-! ### The order of Mathias conditions as an order of trees -/

private lemma notMem_drop_of_nodup {S0 S1 : List ℕ} (hpre : S0 <+: S1) (hS1 : S1.Nodup) {n : ℕ}
    (hn : n ∈ S1.drop S0.length) : n ∉ S0 := by
  have htake : S0 = S1.take S0.length := List.prefix_iff_eq_take.1 hpre
  rw [htake]
  have h := hS1
  rw [← List.take_append_drop S0.length S1] at h
  exact not_mem_of_nodup_append h hn

private lemma mathiasLE_iff_laver (U : Ultrafilter ℕ) (p q : Finset ℕ × Set ℕ)
    (hp : MathiasCond (ultrafilterFamily U) p.1 p.2) (hq : MathiasCond (ultrafilterFamily U) q.1 q.2) :
    MathiasLE p q ↔ InitSeg (p.1.sort (· ≤ ·)) (q.1.sort (· ≤ ·)) ∧
      laverTreeOf (q.1.sort (· ≤ ·)) q.2 ⊆ laverTreeOf (p.1.sort (· ≤ ·)) p.2 := by
  constructor
  · rintro ⟨hsub, hx, hres⟩
    have hcond : ∀ a ∈ p.1, ∀ b ∈ q.1, b ∉ p.1 → a < b := by
      intro a ha b hb hbn
      exact hp.2 a ha b (hres (Finset.mem_coe.2 (Finset.mem_sdiff.2 ⟨hb, hbn⟩)))
    have hinit := sort_initSeg p.1 q.1 hsub hcond
    refine ⟨hinit, ?_⟩
    have hpre := (initSeg_iff_isPrefix _ _).1 hinit
    have hmemS : ∀ n ∈ q.1.sort (· ≤ ·), n ∉ p.1.sort (· ≤ ·) → n ∈ p.2 := by
      intro n hn hn'
      rw [Finset.mem_sort] at hn hn'
      exact hres (Finset.mem_coe.2 (Finset.mem_sdiff.2 ⟨hn, hn'⟩))
    have hndS : (q.1.sort (· ≤ ·)).Nodup := Finset.sort_nodup _ _
    rintro t ⟨htSeq, hcase⟩
    refine ⟨htSeq, ?_⟩
    have htnd : t.Nodup := htSeq.imp (fun h => ne_of_lt h)
    rcases hcase with hts | ⟨hst, htail⟩
    · have hts' := (initSeg_iff_isPrefix _ _).1 hts
      by_cases hl : t.length ≤ (p.1.sort (· ≤ ·)).length
      · exact Or.inl ((initSeg_iff_isPrefix _ _).2 (List.prefix_of_prefix_length_le hts' hpre hl))
      · right
        have hS0t : p.1.sort (· ≤ ·) <+: t :=
          List.prefix_of_prefix_length_le hpre hts' (by omega)
        refine ⟨(initSeg_iff_isPrefix _ _).2 hS0t, ?_⟩
        intro n hn
        obtain ⟨v, hv⟩ := hS0t
        rw [← hv, List.drop_left' rfl] at hn
        have hnt : n ∈ t := by rw [← hv]; exact List.mem_append_right _ hn
        have hnS0 : n ∉ p.1.sort (· ≤ ·) := by
          rw [← hv] at htnd
          exact not_mem_of_nodup_append htnd hn
        exact hmemS n (hts'.subset hnt) hnS0
    · have hst' := (initSeg_iff_isPrefix _ _).1 hst
      obtain ⟨v, hv⟩ := hst'
      have hS0t : p.1.sort (· ≤ ·) <+: t := by
        rw [← hv]
        exact hpre.trans (List.prefix_append _ _)
      right
      refine ⟨(initSeg_iff_isPrefix _ _).2 hS0t, ?_⟩
      intro n hn
      rw [← hv, List.drop_append_of_le_length hpre.length_le] at hn
      rcases List.mem_append.1 hn with h1 | h1
      · have hnS0 : n ∉ p.1.sort (· ≤ ·) := notMem_drop_of_nodup hpre hndS h1
        have hnS1 : n ∈ q.1.sort (· ≤ ·) := (List.drop_sublist _ _).subset h1
        exact hmemS n hnS1 hnS0
      · have hv' : n ∈ v := h1
        have := htail n (by rw [← hv, List.drop_left' rfl]; exact hv')
        exact hx this
  · rintro ⟨hinit, hincl⟩
    have hpre := (initSeg_iff_isPrefix _ _).1 hinit
    refine ⟨?_, ?_, ?_⟩
    · intro x hx
      exact (Finset.mem_sort _).1 (hpre.subset ((Finset.mem_sort _).2 hx))
    · intro n hn
      have hpair := sort_pairwise_lt q.1
      have hu : q.1.sort (· ≤ ·) ++ [n] ∈ laverTreeOf (q.1.sort (· ≤ ·)) q.2 := by
        refine ⟨?_, Or.inr ⟨?_, ?_⟩⟩
        · refine List.pairwise_append.2 ⟨hpair, List.pairwise_singleton _ _, ?_⟩
          intro a ha b hb
          rw [List.mem_singleton] at hb
          rw [hb]
          exact hq.2 a ((Finset.mem_sort _).1 ha) n hn
        · exact (initSeg_iff_isPrefix _ _).2 (List.prefix_append _ _)
        · simp [hn]
      have hmem := hincl hu
      rcases hmem.2 with hA | ⟨hB, htail⟩
      · exfalso
        have h1 := (initSeg_iff_isPrefix _ _).1 hA
        have h2 := hpre.length_le
        have h3 := h1.length_le
        simp only [List.length_append, List.length_singleton] at h3
        omega
      · apply htail n
        rw [List.drop_append_of_le_length hpre.length_le]
        exact List.mem_append_right _ (List.mem_singleton_self n)
    · intro m hm
      rw [Finset.mem_coe, Finset.mem_sdiff] at hm
      obtain ⟨hmq, hmp⟩ := hm
      have hmS1 : m ∈ q.1.sort (· ≤ ·) := (Finset.mem_sort _).2 hmq
      have hmS0 : m ∉ p.1.sort (· ≤ ·) := fun h => hmp ((Finset.mem_sort _).1 h)
      obtain ⟨P, Q, hPQ⟩ := List.append_of_mem hmS1
      have hpref : P ++ [m] <+: q.1.sort (· ≤ ·) := ⟨Q, by rw [hPQ]; simp⟩
      have hpair := sort_pairwise_lt q.1
      have hu : P ++ [m] ∈ laverTreeOf (q.1.sort (· ≤ ·)) q.2 :=
        ⟨List.Pairwise.sublist hpref.sublist hpair, Or.inl ((initSeg_iff_isPrefix _ _).2 hpref)⟩
      have hmem := hincl hu
      rcases hmem.2 with hA | ⟨hB, htail⟩
      · exfalso
        have h1 := (initSeg_iff_isPrefix _ _).1 hA
        exact hmS0 (h1.subset (List.mem_append_right _ (List.mem_singleton_self m)))
      · have hB' := (initSeg_iff_isPrefix _ _).1 hB
        have hk : (p.1.sort (· ≤ ·)).length ≤ P.length := by
          by_contra hk
          have hl2 := hB'.length_le
          simp only [List.length_append, List.length_singleton] at hl2
          have heq : p.1.sort (· ≤ ·) = P ++ [m] :=
            hB'.eq_of_length (by simp only [List.length_append, List.length_singleton]; omega)
          exact hmS0 (by rw [heq]; exact List.mem_append_right _ (List.mem_singleton_self m))
        apply htail m
        rw [List.drop_append_of_le_length hk]
        exact List.mem_append_right _ (List.mem_singleton_self m)

/-! ### The existence of the map -/

/-- Halbeisen 27.6. For a Ramsey ultrafilter `U`, there is a map from the Mathias poset `M_U` to the
restricted Laver poset `L_U` sending each Mathias condition `(s̃, x)` to a Laver condition with stem the
increasing enumeration of `s̃` and with tree `T(x)`. -/
theorem exists_mathias_to_laver_map (U : Ultrafilter ℕ) (hU : IsRamseyUltrafilter U)
    (hF : IsFreeFilter (U : Filter ℕ)) :
    ∃ h : MathiasPoset (ultrafilterFamily U) → LaverRestricted (U : Filter ℕ),
      ∀ p : MathiasPoset (ultrafilterFamily U),
        (h p).1.stem = p.1.1.sort (· ≤ ·) ∧ (h p).1.tree = laverTreeOf (p.1.1.sort (· ≤ ·)) p.1.2 := by
  have _hU := hU
  refine ⟨fun p => ⟨⟨p.1.1.sort (· ≤ ·), laverTreeOf (p.1.1.sort (· ≤ ·)) p.1.2,
    laverTreeOf_isIncTree _ _, laverTree_isLaverStem (U : Filter ℕ) hF _ _ (sort_pairwise_lt _) p.2.1⟩,
    fun t ht hst => laverTree_next_mem (U : Filter ℕ) hF _ _ p.2.1 t ht hst⟩, fun p => ⟨rfl, rfl⟩⟩

/-! ### Sorted enumerations of finite sets and the diagonal set of a Laver condition -/

private lemma sort_toFinset_eq (l : List ℕ) (hl : l.Pairwise (· < ·)) :
    l.toFinset.sort (· ≤ ·) = l := by
  have hnd : l.Nodup := hl.imp (fun h => ne_of_lt h)
  refine List.Perm.eq_of_pairwise' (Finset.pairwise_sort _ _) (hl.imp le_of_lt) ?_
  exact (List.perm_ext_iff_of_nodup (Finset.sort_nodup _ _) hnd).2 fun x => by
    simp [Finset.mem_sort]

/-! ### The Maiden's strategy of the book's game -/

open Classical in
/-- The set `next_T(t)` when `t` is a node of `T`, and the whole of `ω` otherwise. -/
private noncomputable def hbNext (T : Set (List ℕ)) (t : List ℕ) : Set ℕ :=
  if t ∈ T then nextSet T t else Set.univ

open Classical in
/-- The Maiden's strategy: she starts with `next(s0) ∩ (B, ∞)`, and after the Death moves `a_0 < … < a_n`
she plays her previous set intersected with `next(s0 ⌢ s ⌢ a_n)` for every finite sub-list `s` of the earlier
moves. -/
private noncomputable def hbStrat (s0 : List ℕ) (T0 : Set (List ℕ)) (B : ℕ) :
    MaidenStrategy (Set ℕ) ℕ := fun h =>
  match h.getLast? with
  | none => hbNext T0 s0 ∩ Set.Ioi B
  | some p => p.1 ∩ ⋂ s ∈ ((h.map Prod.snd).dropLast).sublists, hbNext T0 (s0 ++ s ++ [p.2])

private lemma hbNext_mem {U : Filter ℕ} {s0 : List ℕ} {T0 : Set (List ℕ)}
    (hres : ∀ t ∈ T0, InitSeg s0 t → nextSet T0 t ∈ U) {t : List ℕ} (ht : InitSeg s0 t) :
    hbNext T0 t ∈ U := by
  unfold hbNext
  split_ifs with h
  · exact hres t h ht
  · exact Filter.univ_mem

private lemma hbNext_of_mem {T : Set (List ℕ)} {t : List ℕ} (h : t ∈ T) :
    hbNext T t = nextSet T t := by
  unfold hbNext
  simp [h]

private lemma listInter_mem {U : Filter ℕ} (L : List (List ℕ)) (f : List ℕ → Set ℕ)
    (hf : ∀ s, f s ∈ U) : (⋂ s ∈ L, f s) ∈ U := by
  induction L with
  | nil => simp
  | cons a L ih =>
    simp only [List.mem_cons, Set.iInter_iInter_eq_or_left]
    exact Filter.inter_mem (hf a) ih

private lemma hbStrat_mem {U : Filter ℕ} {s0 : List ℕ} {T0 : Set (List ℕ)} {B : ℕ}
    (hres : ∀ t ∈ T0, InitSeg s0 t → nextSet T0 t ∈ U) (hIoi : Set.Ioi B ∈ U)
    (h : List (Set ℕ × ℕ)) (hh : ∀ p ∈ h, p.1 ∈ U) : hbStrat s0 T0 B h ∈ U := by
  unfold hbStrat
  split
  · exact Filter.inter_mem (hbNext_mem hres (initSeg_refl s0)) hIoi
  · rename_i p hp
    refine Filter.inter_mem (hh p (List.mem_of_getLast? hp)) ?_
    exact listInter_mem _ (fun s => hbNext T0 (s0 ++ s ++ [p.2]))
      (fun s => hbNext_mem hres ((initSeg_iff_isPrefix _ _).2 ⟨s ++ [p.2], by simp⟩))

/-- The diagonal set: for a Laver condition `(s0, T0)` whose next sets are in `U`, and a bound `B` for the
entries of `s0`, there is a set `A` in `U` above `B` such that every increasing finite list with entries in `A`
extends `s0` inside `T0`. The set is the Death set of a run of the book's game in which the Maiden follows
`hbStrat`; Ramseyness of `U` makes the Death set belong to `U`. -/
private lemma exists_diagonal (U : Ultrafilter ℕ) (hU : IsRamseyUltrafilter U)
    (hF : IsFreeFilter (U : Filter ℕ)) (s0 : List ℕ) (T0 : Set (List ℕ)) (hs0 : s0 ∈ T0)
    (hres : ∀ t ∈ T0, InitSeg s0 t → nextSet T0 t ∈ (U : Filter ℕ)) (B : ℕ) :
    ∃ A : Set ℕ, A ∈ (U : Filter ℕ) ∧ (∀ b ∈ A, B < b) ∧
      ∀ l : List ℕ, l.Pairwise (· < ·) → (∀ x ∈ l, x ∈ A) → s0 ++ l ∈ T0 := by
  have hIoi : Set.Ioi B ∈ (U : Filter ℕ) := by
    have := cofinite_compl_mem hF B
    rwa [Set.compl_Iic] at this
  have hRam := (isRamseyUltrafilter_iff_isRamseyFamily_sets U hU.1).1 hU
  have hinto : IsStrategyInto (U : Filter ℕ).sets (hbStrat s0 T0 B) :=
    fun h hh => hbStrat_mem hres hIoi h hh
  have hnot : ¬ IsWinningStrategy maidenDeathLegal (maidenLegal (U : Filter ℕ).sets)
      (maidenDeathWins (U : Filter ℕ).sets) (hbStrat s0 T0 B) :=
    fun hw => hRam.2 ⟨hbStrat s0 T0 B, hinto, hw⟩
  unfold IsWinningStrategy at hnot
  have hex : ∃ r : Run (Set ℕ) ℕ, FollowsStrategy (hbStrat s0 T0 B) r ∧ maidenDeathLegal r ∧
      ¬ (maidenLegal (U : Filter ℕ).sets r ∧ ¬ maidenDeathWins (U : Filter ℕ).sets r) := by
    by_contra hc
    exact hnot (fun r h1 h2 => by_contra fun h3 => hc ⟨r, h1, h2, h3⟩)
  obtain ⟨r, hfol, hdl, hbad0⟩ := hex
  have hbad : maidenLegal (U : Filter ℕ).sets r → maidenDeathWins (U : Filter ℕ).sets r :=
    fun hL => by_contra fun hW => hbad0 ⟨hL, hW⟩
  have hzero : (r 0).1 = hbNext T0 s0 ∩ Set.Ioi B := by
    rw [hfol 0]
    simp [hbStrat, runHistory]
  have hsucc : ∀ n, (r (n + 1)).1 = (r n).1 ∩
      ⋂ s ∈ ((List.range n).map (fun i => (r i).2)).sublists, hbNext T0 (s0 ++ s ++ [(r n).2]) := by
    intro n
    rw [hfol (n + 1)]
    simp [hbStrat, runHistory, List.range_succ]
    rfl
  have hmono : ∀ n, (r (n + 1)).1 ⊆ (r n).1 := fun n => by
    rw [hsucc n]
    exact Set.inter_subset_left
  have hanti : ∀ m n, m ≤ n → (r n).1 ⊆ (r m).1 := fun m n h =>
    antitone_nat_of_succ_le (f := fun k => (r k).1) (fun k => hmono k) h
  have hXmem : ∀ n, (r n).1 ∈ (U : Filter ℕ) := by
    intro n
    induction n with
    | zero =>
      rw [hzero]
      exact Filter.inter_mem (hbNext_mem hres (initSeg_refl s0)) hIoi
    | succ n ih =>
      rw [hsucc n]
      exact Filter.inter_mem ih (listInter_mem _ (fun s => hbNext T0 (s0 ++ s ++ [(r n).2]))
        (fun s => hbNext_mem hres ((initSeg_iff_isPrefix _ _).2 ⟨s ++ [(r n).2], by simp⟩)))
  have hAmem : ∀ n, (r n).2 ∈ (r n).1 := fun n => (hdl n).1
  have hAinc : StrictMono (fun n => (r n).2) :=
    strictMono_nat_of_lt_succ (fun n => (hdl n).2)
  have hlegal : maidenLegal (U : Filter ℕ).sets r := fun i =>
    ⟨hXmem i, (hdl i).1, hmono i, (hdl i).2⟩
  have hwin := hbad hlegal
  have hC : ∀ i : ℕ, ∀ l : List ℕ, l.Pairwise (· < ·) → (∀ x ∈ l, ∃ k < i, x = (r k).2) →
      s0 ++ l ∈ T0 ∧ ∀ m, i ≤ m → (r m).2 ∈ nextSet T0 (s0 ++ l) := by
    intro i
    induction i with
    | zero =>
      intro l hl hmem
      have hnil : l = [] := by
        cases l with
        | nil => rfl
        | cons x l' =>
          obtain ⟨k, hk, _⟩ := hmem x List.mem_cons_self
          omega
      subst hnil
      refine ⟨by simpa using hs0, fun m _ => ?_⟩
      have h0 : (r m).1 ⊆ (r 0).1 := hanti 0 m (Nat.zero_le m)
      rw [hzero] at h0
      have hm := (h0 (hAmem m)).1
      rw [hbNext_of_mem hs0] at hm
      simpa using hm
    | succ i ih =>
      intro l hl hmem
      by_cases hAi : (r i).2 ∈ l
      · obtain ⟨s, t, rfl⟩ := List.append_of_mem hAi
        have hl' := (List.pairwise_append.1 hl)
        obtain ⟨hs, hat, _⟩ := hl'
        have ht : t = [] := by
          cases t with
          | nil => rfl
          | cons y t' =>
            exfalso
            have hy : (r i).2 < y := (List.pairwise_cons.1 hat).1 y List.mem_cons_self
            obtain ⟨k, hk, hyk⟩ := hmem y (by simp)
            have hki : (r k).2 ≤ (r i).2 := hAinc.monotone (by omega : k ≤ i)
            omega
        subst ht
        have hsk : ∀ x ∈ s, ∃ k < i, x = (r k).2 := by
          intro x hx
          obtain ⟨k, hk, hxk⟩ := hmem x (by simp [hx])
          refine ⟨k, ?_, hxk⟩
          by_contra hki
          have hki' : i ≤ k := not_lt.1 hki
          have hxi : x < (r i).2 := (List.pairwise_append.1 hl).2.2 x hx ((r i).2) (by simp)
          have : (r i).2 ≤ (r k).2 := hAinc.monotone hki'
          omega
        obtain ⟨hsI, hnext⟩ := ih s hs hsk
        have hAi_next : (r i).2 ∈ nextSet T0 (s0 ++ s) := hnext i le_rfl
        have hnode : s0 ++ s ++ [(r i).2] ∈ T0 := hAi_next
        refine ⟨?_, fun m hm => ?_⟩
        · rw [← List.append_assoc]
          exact hnode
        · have hsub : (r m).1 ⊆ (r (i + 1)).1 := hanti (i + 1) m hm
          have hmem2 : (r m).2 ∈ (r (i + 1)).1 := hsub (hAmem m)
          rw [hsucc i] at hmem2
          have hsl : s ∈ ((List.range i).map (fun j => (r j).2)).sublists := by
            rw [List.mem_sublists]
            refine List.sublist_of_subperm_of_pairwise ?_ hs ?_
            · refine List.subperm_of_subset (hs.imp (fun h => ne_of_lt h)) ?_
              intro x hx
              obtain ⟨k, hk, hxk⟩ := hsk x hx
              exact List.mem_map.2 ⟨k, List.mem_range.2 hk, hxk.symm⟩
            · have hr : (List.range i).Pairwise (· < ·) := List.pairwise_lt_range
              exact List.Pairwise.map _ (fun a b hab => hAinc hab) hr
          have hm3 := Set.mem_iInter₂.1 hmem2.2 s hsl
          rw [hbNext_of_mem hnode] at hm3
          simpa [List.append_assoc] using hm3
      · have hmem' : ∀ x ∈ l, ∃ k < i, x = (r k).2 := by
          intro x hx
          obtain ⟨k, hk, hxk⟩ := hmem x hx
          rcases Nat.lt_succ_iff_lt_or_eq.1 hk with h | h
          · exact ⟨k, h, hxk⟩
          · subst h
            exact absurd (hxk ▸ hx) hAi
        obtain ⟨h1, h2⟩ := ih l hl hmem'
        exact ⟨h1, fun m hm => h2 m (by omega)⟩
  refine ⟨Set.range (fun i => (r i).2), hwin, ?_, ?_⟩
  · rintro b ⟨m, rfl⟩
    have h0 : (r m).1 ⊆ (r 0).1 := hanti 0 m (Nat.zero_le m)
    rw [hzero] at h0
    exact (h0 (hAmem m)).2
  · intro l hl hmem
    obtain ⟨i, hi⟩ := exists_bound_of_range (fun n => (r n).2) l hmem
    exact (hC i l hl hi).1

/-- Halbeisen 27.6. For a Ramsey ultrafilter `U`, every map from `M_U` to `L_U` with the book's values
(stem the increasing enumeration of `s̃`, tree `T(x)`) is a dense embedding, provided both posets are forcing
notions. -/
theorem laverRestricted_dense_embedding_of_mathias (U : Ultrafilter ℕ) (hU : IsRamseyUltrafilter U)
    (hF : IsFreeFilter (U : Filter ℕ))
    (hP : IsForcingNotion (MathiasPoset (ultrafilterFamily U)))
    (hQ : IsForcingNotion (LaverRestricted (U : Filter ℕ)))
    (h : MathiasPoset (ultrafilterFamily U) → LaverRestricted (U : Filter ℕ))
    (hh : ∀ p : MathiasPoset (ultrafilterFamily U),
      (h p).1.stem = p.1.1.sort (· ≤ ·) ∧ (h p).1.tree = laverTreeOf (p.1.1.sort (· ≤ ·)) p.1.2) :
    IsDenseEmbedding h := by
  have _hP := hP
  have _hQ := hQ
  refine ⟨fun p₀ p₁ => ?_, fun q => ?_⟩
  · have key := mathiasLE_iff_laver U p₀.1 p₁.1 p₀.2 p₁.2
    have e1 : p₀ ≤ p₁ ↔ MathiasLE p₀.1 p₁.1 := Iff.rfl
    have e2 : h p₀ ≤ h p₁ ↔ InitSeg (h p₀).1.stem (h p₁).1.stem ∧
        (h p₁).1.tree ⊆ (h p₀).1.tree := Iff.rfl
    rw [e1, e2, (hh p₀).1, (hh p₁).1, (hh p₀).2, (hh p₁).2]
    exact key
  · obtain ⟨q, hq⟩ := q
    have hs0 : q.stem ∈ q.tree := q.isStem.1
    obtain ⟨A, hA, hAB, hdiag⟩ := exists_diagonal U hU hF q.stem q.tree hs0
      (fun t ht hst => hq t ht hst) q.stem.sum
    have hcond : MathiasCond (ultrafilterFamily U) q.stem.toFinset A :=
      ⟨hA, fun a ha b hb => lt_of_le_of_lt (List.le_sum_of_mem (List.mem_toFinset.1 ha)) (hAB b hb)⟩
    refine ⟨MathiasPoset.mk q.stem.toFinset A hcond, ?_⟩
    show q ≤ (h (MathiasPoset.mk q.stem.toFinset A hcond)).1
    have hsSeq : q.stem.Pairwise (· < ·) := q.isTree.1 hs0
    have hsort : q.stem.toFinset.sort (· ≤ ·) = q.stem := sort_toFinset_eq q.stem hsSeq
    rw [LaverCondition.le_iff, (hh _).1, (hh _).2]
    refine ⟨?_, ?_⟩
    · show InitSeg q.stem (q.stem.toFinset.sort (· ≤ ·))
      rw [hsort]
      exact initSeg_refl _
    · show laverTreeOf (q.stem.toFinset.sort (· ≤ ·)) A ⊆ q.tree
      rw [hsort]
      intro t ht
      obtain ⟨htSeq, hcase⟩ := ht
      rcases hcase with hts | ⟨hst, htail⟩
      · exact q.isTree.2 q.stem hs0 t hts
      · have hte : q.stem ++ t.drop q.stem.length = t := by
          have h' := List.take_append_drop q.stem.length t
          rw [hst.2] at h'
          exact h'
        have hl : (t.drop q.stem.length).Pairwise (· < ·) := by
          rw [← hte] at htSeq
          exact (List.pairwise_append.1 htSeq).2.1
        have hmem := hdiag (t.drop q.stem.length) hl htail
        rw [← hte]
        exact hmem

end Halbeisen
