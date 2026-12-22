/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Theorems.Consolidated.TbeOp0201

/-!
# Cohen-indestructibility and the existence of a strongly MAD family

Take a Cohen-indestructible family. If no positive restriction has the strong intersection
property, refine positive labels on the rational line so that every member meets some label
only finitely inside each basic interval. A diagonal selection violates the nowhere dense
preimage criterion. This uses the restriction idea in Hrušák and García Ferreira,
*Ordering MAD families a la Katětov*, Proposition 3.3, with individual members as the targets.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Filter Topology
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Resolved.StrongMad

open BetaNatAndUltrafilters PorterWoodsMonkSetTheory

private abbrev Interval := {p : ℚ × ℚ // p.1 < p.2}
private def box (p : Interval) := Ioo p.val.1 p.val.2

private theorem refine_open {U : Set ℚ} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ p : Interval, box p ⊆ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨a, b, hab, hs⟩ := mem_nhds_iff_exists_Ioo_subset.1 (ho.mem_nhds hx)
  exact ⟨⟨(a, b), hab.1.trans hab.2⟩, hs⟩

private theorem split_open {U : Set ℚ} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ V : ℕ → Set ℚ, (∀ i, IsOpen (V i) ∧ (V i).Nonempty ∧ V i ⊆ U) ∧
      ∀ i j, ∀ q ∈ V i, q ∈ V j → i = j := by
  obtain ⟨⟨⟨a, b⟩, hab⟩, hs⟩ := refine_open ho hne
  change a < b at hab
  have : Nonempty (Ioo a b) := (nonempty_Ioo.2 hab).to_subtype
  obtain ⟨g, hg⟩ := Nat.exists_strictMono (Ioo a b)
  let r := fun n => (g n).val
  have hr : StrictMono r := fun _ _ h => hg h
  refine ⟨fun n => Ioo (r n) (r (n + 1)), fun n =>
    ⟨isOpen_Ioo, nonempty_Ioo.2 (hr (Nat.lt_succ_self n)), ?_⟩, ?_⟩
  · exact fun _ h => hs ⟨(g n).property.1.trans h.1, h.2.trans (g (n + 1)).property.2⟩
  · intro i j q hi hj
    rcases lt_trichotomy i j with h | h | h
    · exact (hi.2.not_ge ((hr.monotone h).trans hj.1.le)).elim
    · exact h
    · exact (hj.2.not_ge ((hr.monotone h).trans hi.1.le)).elim

variable {M : Set (Set ℕ)}

private def Pos (M : Set (Set ℕ)) (S : Set ℕ) : Prop :=
  ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ M → (S \ ⋃ a ∈ F, a).Infinite

private theorem pos_infinite {S : Set ℕ} (h : Pos M S) : S.Infinite :=
  (h ∅ (by simp)).mono sdiff_subset

private theorem pos_univ (h : IsMADFamily M) : Pos M univ := by
  intro F hF
  obtain ⟨A, hA, ha⟩ := h.1.exists_notMem_finset F
  have hf : (⋃ B ∈ F, A ∩ B).Finite :=
    F.finite_toSet.biUnion fun B hb => h.2.1.2 A hA B (hF hb) (by rintro rfl; exact ha hb)
  refine ((h.2.1.1 A hA).sdiff hf).mono fun n hn => ⟨trivial, ?_⟩
  intro hh
  obtain ⟨B, hb, hh⟩ := mem_iUnion₂.1 hh
  exact hn.2 (mem_iUnion₂.2 ⟨B, hb, hn.1, hh⟩)

private def Good (M : Set (Set ℕ)) (S : Set ℕ) : Prop :=
  ∀ f : ℕ → Set ℕ, (∀ n, f n ⊆ S ∧ Pos M (f n)) →
    ∃ A ∈ M, ∀ n, (A ∩ f n).Infinite

private def Label (M : Set (Set ℕ)) :=
  {l : ℚ → Set ℕ // (∀ q, Pos M (l q)) ∧
    ∀ U, IsOpen U → U.Nonempty → ∃ V ⊆ U, IsOpen V ∧ V.Nonempty ∧
      ∃ S, ∀ q ∈ V, l q = S}

private theorem next_label (bad : ∀ S, Pos M S → ¬ Good M S)
    (l : Label M) (p : Interval) :
    ∃ k : Label M, (∀ q, k.val q ⊆ l.val q) ∧
      ∀ A ∈ M, ∃ W ⊆ box p, IsOpen W ∧ W.Nonempty ∧ ∃ S,
        (A ∩ S).Finite ∧ ∀ q ∈ W, k.val q = S := by
  classical
  obtain ⟨V, hv, hvO, hvN, S, hS⟩ :=
    l.property.2 (box p) isOpen_Ioo (nonempty_Ioo.2 p.property)
  have hn := bad S (hS _ hvN.some_mem ▸ l.property.1 hvN.some)
  unfold Good at hn
  push Not at hn
  obtain ⟨g, hg, hg'⟩ := hn
  obtain ⟨W, hw, hd⟩ := split_open hvO hvN
  let k (q : ℚ) := if h : ∃ i, q ∈ W i then g h.choose else l.val q
  have hk (i) (q) (hq : q ∈ W i) : k q = g i := by
    have h : ∃ j, q ∈ W j := ⟨i, hq⟩
    simp only [k, dite_eq_left h, hd _ _ _ h.choose_spec hq]
  have hkp (q) : Pos M (k q) := by
    unfold k
    split
    · exact (hg _).2
    · exact l.property.1 _
  refine ⟨⟨k, hkp, ?_⟩, ?_, ?_⟩
  · intro U ho hU
    by_cases h : ∃ i, (U ∩ W i).Nonempty
    · obtain ⟨i, hi⟩ := h
      exact ⟨_, inter_subset_left, ho.inter (hw i).1, hi, g i, fun q hq => hk i q hq.2⟩
    obtain ⟨T, ht, htO, htN, R, hr⟩ := l.property.2 U ho hU
    refine ⟨T, ht, htO, htN, R, fun q hq => ?_⟩
    have hh : ¬ ∃ i, q ∈ W i := fun ⟨i, hi⟩ => h ⟨i, q, ht hq, hi⟩
    simpa only [k, dite_eq_right hh] using hr q hq
  · intro q
    change k q ⊆ l.val q
    by_cases h : ∃ i, q ∈ W i
    · obtain ⟨i, hi⟩ := h
      rw [hk i q hi, hS q ((hw i).2.2 hi)]
      exact (hg i).1
    · simp only [k, dite_eq_right h, Subset.rfl]
  · intro A ha
    obtain ⟨i, hi⟩ := hg' A ha
    exact ⟨W i, (hw i).2.2.trans hv, (hw i).1, (hw i).2.1, g i, hi, hk i⟩

private theorem finite_nd {S : Set ℚ} (hs : S.Finite) : IsNowhereDense S := by
  classical
  have h : IsNowhereDense (⋃ x ∈ hs.toFinset, ({x} : Set ℚ)) :=
    IsNowhereDense.biUnion fun x _ => by
      rw [IsNowhereDense, isClosed_singleton.closure_eq, interior_singleton]
  exact h.mono fun x hx => mem_iUnion₂.2 ⟨x, hs.mem_toFinset.2 hx, rfl⟩

private theorem good_restriction (hm : IsMADFamily M)
    (hc : ∀ f : ℚ → ℕ, (∀ n, IsNowhereDense (f ⁻¹' {n})) →
      ∃ A ∈ M, ¬ IsNowhereDense (f ⁻¹' A)) : ∃ S, Pos M S ∧ Good M S := by
  classical
  by_contra! bad
  have : Nonempty Interval := ⟨⟨(0, 1), zero_lt_one⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat Interval
  choose step hs hw using next_label bad
  let l₀ : Label M := ⟨fun _ => univ, fun _ => pos_univ hm,
    fun U ho hn => ⟨U, Subset.rfl, ho, hn, univ, fun _ _ => rfl⟩⟩
  let l : ℕ → Label M := Nat.rec l₀ fun n t => step t (e n)
  have hanti (q) : Antitone (fun n => (l n).val q) :=
    antitone_nat_of_succ_le fun n => hs (l n) (e n) q
  obtain ⟨r, hr⟩ := Countable.exists_injective_nat ℚ
  choose f hf hf' using fun q => (pos_infinite ((l (r q)).property.1 q)).exists_gt (r q)
  obtain ⟨A, hA, ha⟩ := hc f fun n => finite_nd
    (((finite_Iio n).preimage hr.injOn).subset fun q hq => (hf' q).trans_eq hq)
  apply ha
  rw [IsNowhereDense]
  by_contra hno
  obtain ⟨p, hp⟩ := refine_open isOpen_interior (ne_empty_iff_nonempty.1 hno)
  obtain ⟨n, rfl⟩ := he p
  obtain ⟨W, hw', hwo, hwn, S, hS, hk⟩ := hw (l n) (e n) A hA
  have hfin : (W ∩ f ⁻¹' A).Finite := by
    obtain ⟨N, hN⟩ := hS.bddAbove
    refine ((finite_Iic (max n N)).preimage hr.injOn).subset fun q hq => ?_
    by_cases h : r q ≤ n
    · exact h.trans (le_max_left _ _)
    have hmem : f q ∈ (l (n + 1)).val q := hanti q (not_le.1 h) (hf q)
    change f q ∈ (step (l n) (e n)).val q at hmem
    rw [hk q hq.1] at hmem
    exact ((hf' q).le.trans (hN ⟨hq.2, hmem⟩)).trans (le_max_right _ _)
  have hsub : W ⊆ closure (W ∩ f ⁻¹' A) :=
    fun q hq => hwo.inter_closure (show q ∈ W ∩ closure (f ⁻¹' A) from
      ⟨hq, interior_subset (hp (hw' hq))⟩)
  have hmt := interior_maximal hsub hwo
  rw [show interior (closure (W ∩ f ⁻¹' A)) = ∅ from finite_nd hfin] at hmt
  exact hwn.ne_empty (subset_empty_iff.1 hmt)

private def traces (M : Set (Set ℕ)) (e : ℕ → ℕ) : Set (Set ℕ) :=
  {B | B.Infinite ∧ ∃ A ∈ M, e ⁻¹' A = B}

private theorem infinite_trace {e : ℕ → ℕ} {A Y : Set ℕ}
    (h : (e '' Y ∩ A).Infinite) : (Y ∩ e ⁻¹' A).Infinite := by
  apply Infinite.of_image e
  rw [image_inter_preimage]
  exact h

private theorem traces_mad (hm : IsMADFamily M) {e : ℕ → ℕ}
    (he : Function.Injective e) (hp : Pos M (range e)) :
    IsMADFamily (traces M e) := by
  classical
  have dis (A B : Set ℕ) (ha : A ∈ M) (hb : B ∈ M) (hne : A ≠ B) :
      ((e ⁻¹' A) ∩ (e ⁻¹' B)).Finite := by
    rw [← preimage_inter]
    exact (hm.2.1.2 A ha B hb hne).preimage he.injOn
  refine ⟨?_, ⟨fun _ h => h.1, ?_⟩, ?_⟩
  · intro hf
    let K := {A ∈ M | (e ⁻¹' A).Infinite}
    have hK : K.Finite := by
      refine Finite.of_finite_image (f := fun A => e ⁻¹' A)
        (hf.subset ?_) ?_
      · rintro _ ⟨A, ha, rfl⟩
        exact ⟨ha.2, A, ha.1, rfl⟩
      · intro A ha B hb h
        by_contra hne
        have hfin := dis A B ha.1 hb.1 hne
        change e ⁻¹' A = e ⁻¹' B at h
        rw [h, inter_self] at hfin
        exact hb.2 hfin
    have hsub : (↑hK.toFinset : Set (Set ℕ)) ⊆ M :=
      fun _ h => (hK.mem_toFinset.1 h).1
    obtain ⟨A, ha, hinf⟩ := Solutions.TbeOp0201.mad_exists_infinite_inter hm (hp _ hsub)
    have hi' : (A ∩ range e).Infinite := by
      apply hinf.mono
      rintro _ ⟨⟨hx, -⟩, hy⟩
      exact ⟨hy, hx⟩
    have hi : (e ⁻¹' A).Infinite := hi'.preimage'
    have hmem : A ∈ hK.toFinset := hK.mem_toFinset.2 ⟨ha, hi⟩
    obtain ⟨_, hy, ha'⟩ := hinf.nonempty
    exact hy.2 (mem_iUnion₂.2 ⟨A, hmem, ha'⟩)
  · rintro _ ⟨-, A, ha, rfl⟩ _ ⟨-, B, hb, rfl⟩ hne
    exact dis A B ha hb (fun h => hne (congrArg _ h))
  · intro D hd hsub
    refine subset_antisymm (fun Y hy => ?_) hsub
    obtain ⟨A, ha, hi⟩ := Solutions.TbeOp0201.mad_exists_infinite_inter hm
      ((hd.1 Y hy).image he.injOn)
    have ht := infinite_trace hi
    have hm' : e ⁻¹' A ∈ traces M e := ⟨ht.mono inter_subset_right, A, ha, rfl⟩
    by_contra hno
    exact ht (hd.2 Y hy _ (hsub hm') (fun h => hno (h.symm ▸ hm')))

private theorem pos_image {e : ℕ → ℕ} (he : Function.Injective e) {Y : Set ℕ}
    (hy : Pos (traces M e) Y) : Pos M (e '' Y) := by
  classical
  intro F hf
  let K := (F.image fun A => e ⁻¹' A).filter Set.Infinite
  have hK : (K : Set (Set ℕ)) ⊆ traces M e := by
    intro B hb
    obtain ⟨hm, hi⟩ := Finset.mem_filter.1 hb
    obtain ⟨A, ha, heq⟩ := Finset.mem_image.1 hm
    exact ⟨hi, A, hf ha, heq⟩
  let G := {A ∈ (F : Set (Set ℕ)) | (e ⁻¹' A).Finite}
  have hG : G.Finite := F.finite_toSet.subset (sep_subset _ _)
  have hfin : (⋃ A ∈ G, e ⁻¹' A).Finite := hG.biUnion fun _ h => h.2
  refine (((hy K hK).sdiff hfin).image he.injOn).mono ?_
  rintro _ ⟨n, hn, rfl⟩
  refine ⟨mem_image_of_mem _ hn.1.1, ?_⟩
  intro h
  obtain ⟨A, ha, hA⟩ := mem_iUnion₂.1 h
  by_cases hi : (e ⁻¹' A).Finite
  · exact hn.2 (mem_iUnion₂.2 ⟨A, ⟨ha, hi⟩, hA⟩)
  · have ht : e ⁻¹' A ∈ K :=
      Finset.mem_filter.2 ⟨Finset.mem_image.2 ⟨A, ha, rfl⟩, hi⟩
    exact hn.1.2 (mem_iUnion₂.2 ⟨_, ht, hA⟩)

private theorem strong_of_cohen (h : ExistsCohenIndestructibleMadFamily) :
    StronglyMADFamilyExistsInZFC := by
  classical
  obtain ⟨M, hm, hc⟩ := h
  obtain ⟨S, hp, hg⟩ := good_restriction hm hc
  have : Infinite S := infinite_coe_iff.2 (pos_infinite hp)
  let := (to_countable S).toEncodable
  let := Denumerable.ofEncodableOfInfinite S
  let e : ℕ → ℕ := fun n => ((Denumerable.eqv S).symm n).val
  have he : Function.Injective e :=
    Subtype.val_injective.comp (Denumerable.eqv S).symm.injective
  have hS : range e = S := by
    ext n
    exact ⟨fun ⟨k, hk⟩ => hk ▸ ((Denumerable.eqv S).symm k).property,
      fun hn => ⟨Denumerable.eqv S ⟨n, hn⟩, by simp [e]⟩⟩
  refine ⟨traces M e, traces_mad hm he (hS.symm ▸ hp), ?_⟩
  intro _ f hf
  obtain ⟨A, ha, hi⟩ := hg (fun n => e '' f n) (fun n =>
    ⟨fun _ hx => hS ▸ image_subset_range _ _ hx, pos_image he (hf n)⟩)
  have ht (n) : (e ⁻¹' A ∩ f n).Infinite := by
    rw [inter_comm]
    exact infinite_trace (by rw [inter_comm]; exact hi n)
  exact ⟨_, ⟨(ht 0).mono inter_subset_left, A, ha, rfl⟩, ht⟩

private theorem cohen_of_strong (h : StronglyMADFamilyExistsInZFC) :
    ExistsCohenIndestructibleMadFamily := by
  classical
  obtain ⟨M, hm, hg⟩ := h
  refine ⟨M, hm, fun f hf => ?_⟩
  by_contra! hno
  have hp (p : Interval) : Pos M (f '' box p) := by
    intro F hF hfin
    let R := f '' box p \ ⋃ A ∈ F, A
    have hR : R.Finite := hfin
    have hu : IsNowhereDense (⋃ n ∈ hR.toFinset, f ⁻¹' {n}) :=
      IsNowhereDense.biUnion fun n _ => hf n
    have hv : IsNowhereDense (⋃ A ∈ F, f ⁻¹' A) :=
      IsNowhereDense.biUnion fun A ha => hno A (hF ha)
    have hd : IsNowhereDense (box p) := by
      apply (hu.union hv).mono
      intro q hq
      by_cases hx : f q ∈ ⋃ A ∈ F, A
      · obtain ⟨A, ha, hx⟩ := mem_iUnion₂.1 hx
        exact Or.inr (mem_iUnion₂.2 ⟨A, ha, hx⟩)
      · have hy : f q ∈ R := ⟨mem_image_of_mem _ hq, hx⟩
        exact Or.inl (mem_iUnion₂.2 ⟨_, hR.mem_toFinset.2 hy, rfl⟩)
    have hs : box p ⊆ interior (closure (box p)) := interior_maximal subset_closure isOpen_Ioo
    rw [show interior (closure (box p)) = ∅ from hd] at hs
    exact (nonempty_Ioo.2 p.property).ne_empty (subset_empty_iff.1 hs)
  have : Nonempty Interval := ⟨⟨(0, 1), zero_lt_one⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat Interval
  obtain ⟨A, ha, hA⟩ := hg (fun i => f '' box (e i)) fun i => hp (e i)
  have hd : Dense (f ⁻¹' A) := by
    refine dense_iff_inter_open.2 fun U ho hn => ?_
    obtain ⟨p, hU⟩ := refine_open ho hn
    obtain ⟨i, rfl⟩ := he p
    obtain ⟨_, hx, q, hq, rfl⟩ := (hA i).nonempty
    exact ⟨q, hU hq, hx⟩
  have ht := hno A ha
  rw [IsNowhereDense, hd.closure_eq, interior_univ] at ht
  exact univ_nonempty.ne_empty ht

/-- TBE-OP-0425 and TBE-OP-0135 ask equivalent existence questions. -/
theorem stronglyMADFamilyExistsInZFC_iff_existsCohenIndestructibleMadFamily :
    StronglyMADFamilyExistsInZFC ↔ ExistsCohenIndestructibleMadFamily :=
  ⟨cohen_of_strong, strong_of_cohen⟩

end TopologyByExample.OpenProblems.Resolved.StrongMad
