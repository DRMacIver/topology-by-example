/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.FarRelationRows.Setting
public import TopologyByExample.Forcing.IndependentSplitting.Covering
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.TreePoset.Nodes

/-!
# The join of two relations of being far

Let `R` and `R'` be relations of being far. Two sets `A` and `C` are far in the join if the natural
numbers are covered by finitely many sets such that the traces on `A` and `C` of any two of them
are far in `R` or in `R'`. The join is a relation of being far which contains `R` and `R'`.

* `joinRel`: the join.
* `join_induct`: a property of pairs of sets which is symmetric and passes to subsets and unions
  holds for the pairs in the join if it holds for the pairs in `R` and in `R'`.
* `FarRel.join`: the join is a relation of being far.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel IndependentSplitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A A' C D P R R' : ZFSet.{u}}

/-- Two sets are far in the join if finitely many sets cover the natural numbers and their traces on
the two sets are pairwise far in one of the relations. -/
noncomputable def joinRel (V : Set ZFSet.{u}) [TransitiveModel V] (R R' : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.pairSep (fun A C ↦ ∃ P ∈ finSubsetsIn V (realsIn V),
    (∀ n ∈ ZFSet.omega, ∃ p ∈ P, n ∈ p) ∧
      ∀ p ∈ P, ∀ q ∈ P, Far R (p ∩ A) (q ∩ C) ∨ Far R' (p ∩ A) (q ∩ C)) (realsIn V) (realsIn V)

theorem joinRel_mem (hR : R ∈ V) (hR' : R' ∈ V) : joinRel V R R' ∈ V := by
  have h1 := realsIn_mem (V := V)
  have h2 := finSubsetsIn_mem h1
  refine pairSep_mem ?_ h1 h1
  unfold Far
  zfdef [definable_inter] <;> exact fun _ h _ h' ↦ inter_mem h h'

theorem far_join : Far (joinRel V R R') A C ↔ A ∈ realsIn V ∧ C ∈ realsIn V ∧
    ∃ P ∈ finSubsetsIn V (realsIn V), (∀ n ∈ ZFSet.omega, ∃ p ∈ P, n ∈ p) ∧
      ∀ p ∈ P, ∀ q ∈ P, Far R (p ∩ A) (q ∩ C) ∨ Far R' (p ∩ A) (q ∩ C) := by
  unfold Far joinRel
  exact pair_mem_pairSep

private theorem inter_mono (h : A ⊆ A') : C ∩ A ⊆ C ∩ A' := fun _ hn ↦
  let ⟨h1, h2⟩ := ZFSet.mem_inter.mp hn
  ZFSet.mem_inter.mpr ⟨h1, h h2⟩

/-- A property which passes to subsets and unions holds for a set if it holds for its traces on the
members of a finite cover. -/
private theorem cover_induct {Q : ZFSet.{u} → Prop}
    (hm : ∀ A ∈ realsIn V, ∀ C ∈ realsIn V, A ⊆ C → Q C → Q A)
    (hu : ∀ A ∈ realsIn V, ∀ C ∈ realsIn V, Q A → Q C → Q (A ∪ C))
    {L : Set ZFSet.{u}} (hL : L.Finite) (hne : L.Nonempty) (hLr : ∀ p ∈ L, p ∈ realsIn V) :
    ∀ A ∈ realsIn V, (∀ n ∈ A, ∃ p ∈ L, n ∈ p) → (∀ p ∈ L, Q (p ∩ A)) → Q A := by
  induction L, hL using Set.Finite.induction_on with
  | empty => exact (Set.not_nonempty_empty hne).elim
  | @insert a s _ _ ih =>
    intro A hA hc hQ
    have ha := hLr a (.inl rfl)
    have h1 := hQ a (.inl rfl)
    rcases s.eq_empty_or_nonempty with rfl | hs
    · refine hm A hA _ (inter_reals ha hA) (fun n hn ↦ ?_) h1
      obtain ⟨p, rfl | h, hnp⟩ := hc n hn
      exacts [ZFSet.mem_inter.mpr ⟨hnp, hn⟩, h.elim]
    have hA' := inter_reals (co_mem ha) hA
    have h2 := ih hs (fun p hp ↦ hLr p (.inr hp)) _ hA' (fun n hn ↦ by
      obtain ⟨hna, hn⟩ := ZFSet.mem_inter.mp hn
      obtain ⟨p, rfl | h, hnp⟩ := hc n hn
      exacts [((mem_co.mp hna).2 hnp).elim, ⟨p, h, hnp⟩]) fun p hp ↦
        hm _ (inter_reals (hLr p (.inr hp)) hA') _ (inter_reals (hLr p (.inr hp)) hA)
          (inter_mono fun _ h ↦ (ZFSet.mem_inter.mp h).2) (hQ p (.inr hp))
    convert hu _ (inter_reals ha hA) _ hA' h1 h2
    ext n
    rw [ZFSet.mem_union, ZFSet.mem_inter, ZFSet.mem_inter, mem_co]
    have := @sub_omega V _ _ hA n
    tauto

/-- **Induction for the join.** -/
theorem join_induct {Q : ZFSet.{u} → ZFSet.{u} → Prop}
    (hs : ∀ A ∈ realsIn V, ∀ C ∈ realsIn V, Q A C → Q C A)
    (hm : ∀ A ∈ realsIn V, ∀ A' ∈ realsIn V, ∀ C ∈ realsIn V, A ⊆ A' → Q A' C → Q A C)
    (hu : ∀ A ∈ realsIn V, ∀ A' ∈ realsIn V, ∀ C ∈ realsIn V, Q A C → Q A' C → Q (A ∪ A') C)
    (hR : ∀ A ∈ realsIn V, ∀ C ∈ realsIn V, Far R A C ∨ Far R' A C → Q A C)
    (h : Far (joinRel V R R') A C) : Q A C := by
  obtain ⟨hA, hC, P, hP, hc, h⟩ := far_join.mp h
  have hr := realsIn_mem (V := V)
  have hPf := finite_of_mem_finSubsetsIn hr hP
  have hPr {p} (hp : p ∈ P) : p ∈ realsIn V := ((mem_finSubsetsIn hr).mp hP).2.1 hp
  have hne : Set.Nonempty {p | p ∈ P} := let ⟨p, hp, _⟩ := hc ∅ ZFSet.omega_zero; ⟨p, hp⟩
  refine cover_induct (Q := (Q · C)) (fun A hA A' hA' ↦ hm A hA A' hA' C hC)
    (fun A hA A' hA' ↦ hu A hA A' hA' C hC) hPf hne (fun p hp ↦ hPr hp) A hA
    (fun n hn ↦ hc n (sub_omega hA hn)) fun p hp ↦ ?_
  have hpA := inter_reals (hPr hp) hA
  refine cover_induct (Q := (Q (p ∩ A) ·)) (fun D hD D' hD' hs' h' ↦ ?_)
    (fun D hD D' hD' h1 h2 ↦ ?_) hPf hne (fun p hp ↦ hPr hp) C hC
    (fun n hn ↦ hc n (sub_omega hC hn)) fun q hq ↦
      hR _ hpA _ (inter_reals (hPr hq) hC) (h p hp q hq)
  · exact hs _ hD _ hpA (hm _ hD _ hD' _ hpA hs' (hs _ hpA _ hD' h'))
  · exact hs _ (union_reals hD hD') _ hpA
      (hu _ hD _ hD' _ hpA (hs _ hpA _ hD h1) (hs _ hpA _ hD' h2))

/-- Two sets are far in the join if they are far in one of the relations. -/
theorem far_join_of (hA : A ∈ realsIn V) (hC : C ∈ realsIn V) (h : Far R A C ∨ Far R' A C) :
    Far (joinRel V R R') A C := by
  have hr := realsIn_mem (V := V)
  refine far_join.mpr ⟨hA, hC, {ZFSet.omega}, mem_finSubsetsIn_of_finite hr ?_ fun x hx ↦ ?_,
    fun n hn ↦ ⟨_, ZFSet.mem_singleton.mpr rfl, hn⟩, fun p hp q hq ↦ ?_⟩
  · simp
  · exact ZFSet.mem_singleton.mp hx ▸ omega_reals
  · obtain rfl := ZFSet.mem_singleton.mp hp
    obtain rfl := ZFSet.mem_singleton.mp hq
    have hi {A : ZFSet.{u}} (hA : A ∈ realsIn V) : ZFSet.omega ∩ A = A := by
      ext n
      rw [ZFSet.mem_inter]
      exact ⟨fun h ↦ h.2, fun h ↦ ⟨sub_omega hA h, h⟩⟩
    rwa [hi hA, hi hC]

variable (S : FarRel V R) (S' : FarRel V R')

include S S'

private theorem join_symm (h : Far (joinRel V R R') A C) : Far (joinRel V R R') C A := by
  obtain ⟨hA, hC, P, hP, hc, h⟩ := far_join.mp h
  have hPr {p} (hp : p ∈ P) : p ∈ realsIn V := ((mem_finSubsetsIn realsIn_mem).mp hP).2.1 hp
  exact far_join.mpr ⟨hC, hA, P, hP, hc, fun p hp q hq ↦ (h q hq p hp).imp
    (S.symm (inter_reals (hPr hq) hA) (inter_reals (hPr hp) hC))
    (S'.symm (inter_reals (hPr hq) hA) (inter_reals (hPr hp) hC))⟩

private theorem far_sub {F F' : ZFSet.{u}} (hA : A ∈ realsIn V) (hA' : A' ∈ realsIn V)
    (hF : F ∈ realsIn V) (hF' : F' ∈ realsIn V) (hs : A ⊆ A') (hs' : F ⊆ F')
    (h : Far R A' F' ∨ Far R' A' F') : Far R A F ∨ Far R' A F :=
  h.imp (fun h ↦ S.mono hA hA' hF hs (S.mono_right hA' hF hF' hs' h))
    fun h ↦ S'.mono hA hA' hF hs (S'.mono_right hA' hF hF' hs' h)

private theorem join_mono (hA : A ∈ realsIn V) (hs : A ⊆ A') (h : Far (joinRel V R R') A' C) :
    Far (joinRel V R R') A C := by
  obtain ⟨hA', hC, P, hP, hc, h⟩ := far_join.mp h
  have hPr {p} (hp : p ∈ P) : p ∈ realsIn V := ((mem_finSubsetsIn realsIn_mem).mp hP).2.1 hp
  exact far_join.mpr ⟨hA, hC, P, hP, hc, fun p hp q hq ↦
    have hq' := inter_reals (hPr hq) hC
    far_sub S S' (inter_reals (hPr hp) hA) (inter_reals (hPr hp) hA') hq' hq'
      (inter_mono hs) (fun _ h ↦ h) (h p hp q hq)⟩

private theorem join_union (h : Far (joinRel V R R') A C) (h' : Far (joinRel V R R') A' C) :
    Far (joinRel V R R') (A ∪ A') C := by
  obtain ⟨hA, hC, P, hP, hc, h⟩ := far_join.mp h
  obtain ⟨hA', -, P', hP', hc', h'⟩ := far_join.mp h'
  have hr := realsIn_mem (V := V)
  have hPr {p} (hp : p ∈ P) : p ∈ realsIn V := ((mem_finSubsetsIn hr).mp hP).2.1 hp
  have hPr' {p} (hp : p ∈ P') : p ∈ realsIn V := ((mem_finSubsetsIn hr).mp hP').2.1 hp
  have hu := union_reals hA hA'
  have hE {e} (he : e ∈ ({A, co A} : Set ZFSet.{u})) : e ∈ realsIn V := by
    rcases he with rfl | rfl
    exacts [hA, co_mem hA]
  obtain ⟨T, hT, hTm⟩ :=
    exists_mem_finSubsetsIn hr (S := (fun x : (ZFSet.{u} × ZFSet.{u}) × ZFSet.{u} ↦
      x.1.1 ∩ x.1.2 ∩ x.2) '' (({p | p ∈ P} ×ˢ {p | p ∈ P'}) ×ˢ {A, co A}))
    ((((finite_of_mem_finSubsetsIn hr hP).prod
      (finite_of_mem_finSubsetsIn hr hP')).prod (by simp)).image _) (by
        rintro _ ⟨⟨⟨p, p'⟩, e⟩, ⟨⟨hp, hp'⟩, he⟩, rfl⟩
        exact inter_reals (inter_reals (hPr hp) (hPr' hp')) (hE he))
  have hTm' {t} (ht : t ∈ T) : ∃ p ∈ P, ∃ p' ∈ P', ∃ e ∈ ({A, co A} : Set ZFSet.{u}),
      t = p ∩ p' ∩ e := by
    obtain ⟨⟨⟨p, p'⟩, e⟩, ⟨⟨hp, hp'⟩, he⟩, rfl⟩ := (hTm t).mp ht
    exact ⟨p, hp, p', hp', e, he, rfl⟩
  refine far_join.mpr ⟨hu, hC, T, hT, fun n hn ↦ ?_, fun t ht s hs ↦ ?_⟩
  · obtain ⟨p, hp, hnp⟩ := hc n hn
    obtain ⟨p', hp', hnp'⟩ := hc' n hn
    have h3 (e) (he : e ∈ ({A, co A} : Set ZFSet.{u})) (hne : n ∈ e) : ∃ t ∈ T, n ∈ t :=
      ⟨p ∩ p' ∩ e, (hTm _).mpr ⟨((p, p'), e), ⟨⟨hp, hp'⟩, he⟩, rfl⟩,
        ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨hnp, hnp'⟩, hne⟩⟩
    by_cases hnA : n ∈ A
    · exact h3 A (.inl rfl) hnA
    · exact h3 _ (.inr rfl) (mem_co.mpr ⟨hn, hnA⟩)
  · obtain ⟨p, hp, p', hp', e, he, rfl⟩ := hTm' ht
    obtain ⟨q, hq, q', hq', d, hd, rfl⟩ := hTm' hs
    have h1 := inter_reals (inter_reals (inter_reals (hPr hp) (hPr' hp')) (hE he)) hu
    have h2 := inter_reals (inter_reals (inter_reals (hPr hq) (hPr' hq')) (hE hd)) hC
    rcases he with rfl | rfl
    · refine far_sub S S' h1 (inter_reals (hPr hp) hA) h2 (inter_reals (hPr hq) hC)
        (fun n hn ↦ ?_) (fun n hn ↦ ?_) (h p hp q hq) <;>
      · simp only [ZFSet.mem_inter] at hn ⊢
        tauto
    · refine far_sub S S' h1 (inter_reals (hPr' hp') hA') h2 (inter_reals (hPr' hq') hC)
        (fun n hn ↦ ?_) (fun n hn ↦ ?_) (h' p' hp' q' hq') <;>
      · simp only [ZFSet.mem_inter, ZFSet.mem_union, mem_co] at hn ⊢
        tauto

/-- **The join is a relation of being far.** -/
theorem _root_.TopologyByExample.Forcing.FarRelationRows.FarRel.join :
    FarRel V (joinRel V R R') := by
  refine ⟨joinRel_mem S.rel_mem S'.rel_mem, fun A _ C _ h ↦ join_symm S S' h,
    fun A hA C hC h n hn hn' ↦ ?_, fun A hA A' _ C _ hs h ↦ join_mono S S' hA hs h,
    fun A _ A' _ C _ D _ hD h h' ↦ hD ▸ join_union S S' h h', fun A hA C hC h ↦ ?_⟩
  · obtain ⟨-, -, P, hP, hc, h⟩ := far_join.mp h
    have hPr {p} (hp : p ∈ P) : p ∈ realsIn V := ((mem_finSubsetsIn realsIn_mem).mp hP).2.1 hp
    obtain ⟨p, hp, hnp⟩ := hc n (sub_omega hA hn)
    have h1 := ZFSet.mem_inter.mpr ⟨hnp, hn⟩
    have h2 := ZFSet.mem_inter.mpr ⟨hnp, hn'⟩
    have h3 := inter_reals (hPr hp) hA
    have h4 := inter_reals (hPr hp) hC
    exact (h p hp p hp).elim (fun h ↦ S.far.2.1 _ h3 _ h4 h n h1 h2)
      fun h ↦ S'.far.2.1 _ h3 _ h4 h n h1 h2
  obtain ⟨D, hD, h1, h2⟩ : ∃ D ∈ realsIn V, Far (joinRel V R R') A D ∧
      Far (joinRel V R R') (co D) C := by
    refine join_induct (Q := fun A C ↦ ∃ D ∈ realsIn V, Far (joinRel V R R') A D ∧
      Far (joinRel V R R') (co D) C) (fun A hA C hC ⟨D, hD, h1, h2⟩ ↦ ?_)
      (fun A hA A' _ C _ hs ⟨D, hD, h1, h2⟩ ↦ ⟨D, hD, join_mono S S' hA hs h1, h2⟩)
      (fun A _ A' _ C _ ⟨D, hD, h1, h2⟩ ⟨D', hD', h1', h2'⟩ ↦ ?_) (fun A hA C hC h ↦ ?_) h
    · exact ⟨co D, co_mem hD, join_symm S S' h2, (co_co (sub_omega hD)).symm ▸ join_symm S S' h1⟩
    · have hi := inter_reals hD hD'
      have hr {F F' A} (hF : F ∈ realsIn V) (hs : F ⊆ F') (h : Far (joinRel V R R') A F') :
          Far (joinRel V R R') A F := join_symm S S' (join_mono S S' hF hs (join_symm S S' h))
      exact ⟨_, hi, join_union S S' (hr hi (fun _ h ↦ (ZFSet.mem_inter.mp h).1) h1)
        (hr hi (fun _ h ↦ (ZFSet.mem_inter.mp h).2) h1'),
        join_mono S S' (co_mem hi) co_inter_subset (join_union S S' h2 h2')⟩
    · rcases h with h | h
      · obtain ⟨D, hD, h1, h2⟩ := S.between hA hC h
        exact ⟨D, hD, far_join_of hA hD (.inl h1), far_join_of (co_mem hD) hC (.inl h2)⟩
      · obtain ⟨D, hD, h1, h2⟩ := S'.between hA hC h
        exact ⟨D, hD, far_join_of hA hD (.inr h1), far_join_of (co_mem hD) hC (.inr h2)⟩
  exact ⟨D, hD, h1, co D, co_mem hD, fun n hn ↦ mem_co.trans (and_iff_right hn), h2⟩

omit S S' in
/-- The join contains the two relations. -/
theorem subset_join (h : D ⊆ ZFSet.prod (realsIn V) (realsIn V)) (hD : D ⊆ R ∨ D ⊆ R') :
    D ⊆ joinRel V R R' := fun x hx ↦ by
  obtain ⟨A, hA, C, hC, rfl⟩ := ZFSet.mem_prod.mp (h hx)
  exact far_join_of hA hC (hD.imp (fun h ↦ h hx) fun h ↦ h hx)

end TopologyByExample.Forcing.FarRelationRows.Joint
