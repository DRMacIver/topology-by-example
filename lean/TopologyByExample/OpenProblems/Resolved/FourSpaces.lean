/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import Mathlib.Order.WellQuasiOrder
import Mathlib.Topology.Order.UpperLowerSetTopology

/-!
# Four spaces suffice for the countable embeddability problem

One countable topology is universal for all topologies on ℕ with only
countably many open sets. Its points are finite tables of membership
decisions. When the original space has uncountably many opens, the
specialization preorder cannot be a well-quasi-order. An infinite bad
sequence then yields a copy of the discrete space, the cofinite space,
or the space of initial segments of ℕ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.FourSpaces

section Codes

variable (A : ℕ → Set ℕ)

private def agree (i j k : ℕ) : Prop :=
  ∀ l < i, l ∈ A j ↔ l ∈ A k

private def changeAt (i j k : ℕ) : Prop :=
  agree A i j k ∧ ¬ (i ∈ A j ↔ i ∈ A k)

open scoped Classical in
private def advance (i j : ℕ) : ℕ :=
  if h : ∃ k, changeAt A i j k then Nat.find h else j

/-- At a marked position switch to the first possible open set changing the
current membership and preserving all earlier ones, if there is one. -/
private def state (F : Finset ℕ) : ℕ → ℕ
  | 0 => 0
  | i + 1 => if i ∈ F then advance A i (state F i) else state F i

private lemma state_respects (F : Finset ℕ) {i j : ℕ} (h : i ≤ j) :
    agree A i (state A F i) (state A F j) := by
  classical
  intro l hl
  induction j, h using Nat.le_induction with
  | base => rfl
  | succ j hj ih =>
    refine ih.trans ?_
    rw [state]
    split
    · unfold advance
      split
      · rename_i hh
        exact (Nat.find_spec hh).1 l (hl.trans_le hj)
      · exact Iff.rfl
    · exact Iff.rfl

private lemma state_prefix (F G : Finset ℕ) (i : ℕ) (h : ∀ j < i, j ∈ F ↔ j ∈ G) :
    state A F i = state A G i := by
  induction i with
  | zero => rfl
  | succ i ih =>
    simp only [state, ih (fun j hj ↦ h j (Nat.lt_succ_of_lt hj)), h i (Nat.lt_succ_self i)]

private lemma eventually_fixed (F : Finset ℕ) :
    ∃ k, ∀ i, i ∈ A (state A F (i + 1)) ↔ i ∈ A k := by
  obtain ⟨N, hN⟩ := F.finite_toSet.bddAbove
  have hs {j : ℕ} (hj : N < j) : state A F j = state A F (N + 1) := by
    induction j, hj using Nat.le_induction with
    | base => rfl
    | succ j hj ih =>
      have h : j ∉ F := fun h ↦ not_le_of_gt hj (hN h)
      rw [state, ite_eq_right h, ih]
  refine ⟨state A F (N + 1), fun i ↦ ?_⟩
  rcases le_total i N with h | h
  · exact state_respects A F (Nat.succ_le_succ h) i (Nat.lt_succ_self i)
  · rw [hs (Nat.lt_succ_of_le h)]

private lemma exists_match (k i : ℕ) : ∃ j, agree A i j k := ⟨k, fun _ _ ↦ Iff.rfl⟩

open scoped Classical in
private def best (k i : ℕ) := Nat.find (exists_match A k i)

private lemma best_spec (k i : ℕ) : agree A i (best A k i) k := by
  classical
  exact Nat.find_spec (exists_match A k i)

private lemma best_le {k i j : ℕ} (h : agree A i j k) : best A k i ≤ j := by
  classical
  exact Nat.find_min' (exists_match A k i) h

private lemma best_mono (k : ℕ) : Monotone (best A k) :=
  fun _ j h ↦ best_le A fun l hl ↦ best_spec A k j l (hl.trans_le h)

private lemma advance_best (k i : ℕ) (h : best A k i ≠ best A k (i + 1)) :
    advance A i (best A k i) = best A k (i + 1) := by
  classical
  have hdiff : ¬ (i ∈ A (best A k i) ↔ i ∈ A k) := by
    intro he
    refine h (le_antisymm (best_mono A k (Nat.le_succ i)) (best_le A ?_))
    intro l hl
    rcases (Nat.le_of_lt_succ hl).eq_or_lt with rfl | hl
    · exact he
    · exact best_spec A k i l hl
  have hc : changeAt A i (best A k i) (best A k (i + 1)) :=
    ⟨fun l hl ↦ (best_spec A k i l hl).trans
      (best_spec A k (i + 1) l (Nat.lt_succ_of_lt hl)).symm,
      fun h' ↦ hdiff (h'.trans (best_spec A k (i + 1) i (Nat.lt_succ_self _)))⟩
  have he : ∃ j, changeAt A i (best A k i) j := ⟨_, hc⟩
  rw [advance, dite_eq_left he]
  refine le_antisymm (Nat.find_min' he hc) (best_le A ?_)
  intro l hl
  have h' := Nat.find_spec he
  rcases (Nat.le_of_lt_succ hl).eq_or_lt with rfl | hl
  · have hne := h'.2
    tauto
  · exact (h'.1 l hl).symm.trans (best_spec A k i l hl)

private lemma realizes (k : ℕ) :
    ∃ F : Finset ℕ, ∀ i, i ∈ A (state A F (i + 1)) ↔ i ∈ A k := by
  classical
  have hb : BddAbove (range (best A k)) := by
    refine ⟨k, ?_⟩
    rintro _ ⟨i, rfl⟩
    exact best_le A (fun _ _ ↦ Iff.rfl)
  obtain ⟨N, hN⟩ := Nat.sSup_mem (range_nonempty _) hb
  let F := (Finset.range N).filter fun i ↦ best A k i ≠ best A k (i + 1)
  have hs (i : ℕ) : state A F i = best A k i := by
    induction i with
    | zero => exact (Nat.eq_zero_of_le_zero
        (best_le A (i := 0) (j := 0) (k := k) (by intro l hl; omega))).symm
    | succ i ih =>
      rw [state, ih]
      split
      · rename_i hf
        exact advance_best A k i (Finset.mem_filter.mp hf).2
      · by_cases hi : i < N
        · by_contra h
          exact (by assumption : i ∉ F) (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hi, h⟩)
        · exact le_antisymm (best_mono A k (Nat.le_succ i))
            ((le_csSup hb (mem_range_self _)).trans (hN ▸ best_mono A k (not_lt.mp hi)))
  exact ⟨F, fun i ↦ by rw [hs]; exact best_spec A k (i + 1) i (Nat.lt_succ_self _)⟩

private abbrev Row := ℕ × Finset (Finset ℕ)

private def code : Row → ℕ := (Countable.exists_injective_nat Row).choose

private lemma code_inj : Injective code := (Countable.exists_injective_nat Row).choose_spec

private def column (F : Finset ℕ) : Set ℕ :=
  code '' {r | F ∩ Finset.range (r.1 + 1) ∈ r.2}

@[instance_reducible] private def host : TopologicalSpace ℕ :=
  generateFrom (range column)

open scoped Classical in
private def row (i : ℕ) : Row :=
  (i, (Finset.range (i + 1)).powerset.filter fun F ↦ i ∈ A (state A F (i + 1)))

private lemma column_preimage (F : Finset ℕ) :
    (code ∘ row A) ⁻¹' column F = {i | i ∈ A (state A F (i + 1))} := by
  ext i
  have hi : state A (F ∩ Finset.range (i + 1)) (i + 1) = state A F (i + 1) :=
    state_prefix A _ _ _ fun j hj ↦ by simp only [Finset.mem_inter, Finset.mem_range, hj, and_true]
  simp only [column, mem_preimage, comp_apply, code_inj.mem_set_image, mem_ofPred_eq, row,
    Finset.mem_filter, Finset.mem_powerset, Finset.inter_subset_right, true_and, hi]

end Codes

private lemma embeds_host (t : TopologicalSpace ℕ) (hc : {U : Set ℕ | @IsOpen ℕ t U}.Countable) :
    ∃ e : ℕ → ℕ, @IsEmbedding ℕ ℕ t host e := by
  let : TopologicalSpace ℕ := t
  let S := {U : Set ℕ | IsOpen U}
  have : Countable S := hc.to_subtype
  have : Nonempty S := ⟨univ, isOpen_univ⟩
  obtain ⟨B, hb⟩ := exists_surjective_nat S
  let A : ℕ → Set ℕ := fun i ↦ (B i).val
  let f := code ∘ row A
  have he : preimage f '' range column = S := by
    ext U
    constructor
    · rintro ⟨_, ⟨F, rfl⟩, rfl⟩
      obtain ⟨k, hk⟩ := eventually_fixed A F
      have h : f ⁻¹' column F = A k := (column_preimage A F).trans (Set.ext hk)
      rw [h]
      exact (B k).property
    · intro hU
      obtain ⟨k, hk⟩ := hb ⟨U, hU⟩
      obtain ⟨F, hF⟩ := realizes A k
      exact ⟨_, mem_range_self F,
        (column_preimage A F).trans ((Set.ext hF).trans (congrArg Subtype.val hk))⟩
  refine ⟨f, @IsEmbedding.mk ℕ ℕ t host f (@IsInducing.mk ℕ ℕ t host f ?_)
    (fun _ _ h ↦ congrArg Prod.fst (code_inj h))⟩
  rw [host, induced_generateFrom_eq, he]
  exact (generateFrom_setOfPred_isOpen t).symm

section Canonical

variable {X : Type} [t : TopologicalSpace X]

private lemma chain (f : ℕ → X) (h : ∀ i j, i < j → ¬ f j ⤳ f i)
    (hr : ∀ i j, i < j → f i ⤳ f j) : induced f t = Topology.lowerSet ℕ := by
  refine TopologicalSpace.ext_iff.mpr fun U ↦ ⟨?_, ?_⟩
  · rintro ⟨V, hv, rfl⟩ i j hji hfi
    rcases hji.eq_or_lt with rfl | hji
    · exact hfi
    · exact (hr j i hji).mem_open hv hfi
  · intro hu
    let : TopologicalSpace ℕ := induced f t
    refine isOpen_iff_forall_mem_open.mpr fun i hi ↦ ?_
    have hn := h i (i + 1) (Nat.lt_succ_self _)
    rw [specializes_iff_forall_open] at hn
    push Not at hn
    obtain ⟨V, hv, hfi, hf⟩ := hn
    refine ⟨f ⁻¹' V, fun j hj ↦ ?_, isOpen_induced hv, hfi⟩
    by_cases hji : j ≤ i
    · exact hu hji hi
    rcases (Nat.succ_le_of_lt (not_le.mp hji)).eq_or_lt with rfl | hij
    · exact (hf hj).elim
    exact (hf ((hr _ _ hij).mem_open hv hj)).elim

private lemma cofinite_copy [T1Space X] {D : Set X} (hD : D.Infinite)
    (hs : ∀ U : Set X, IsOpen U → (D ∩ U).Nonempty → (D \ U).Finite) :
    ∃ f : ℕ → X, Injective f ∧ induced f t = .cofinite := by
  let f : ℕ → X := fun i ↦ (hD.natEmbedding _ i).val
  have hi : Injective f := Subtype.val_injective.comp (hD.natEmbedding _).injective
  refine ⟨f, hi, TopologicalSpace.ext_iff.mpr fun U ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨V, hv, rfl⟩ ⟨i, hiV⟩
    have hfin := hs V hv ⟨f i, (hD.natEmbedding _ i).property, hiV⟩
    exact (hfin.preimage hi.injOn).subset fun n hn ↦ ⟨(hD.natEmbedding _ n).property, hn⟩
  · intro hU
    rcases U.eq_empty_or_nonempty with rfl | hu
    · exact @isOpen_empty ℕ (induced f t)
    · have hfin : Uᶜ.Finite := hU hu
      exact ⟨_, (hfin.image f).isClosed.isOpen_compl, by
        rw [preimage_compl, preimage_image_eq _ hi, compl_compl]⟩

private lemma discrete_copy [Infinite X] [T1Space X]
    (hs : ∀ D : Set X, D.Infinite → ∃ U : Set X,
      IsOpen U ∧ (D ∩ U).Nonempty ∧ (D \ U).Infinite) :
    ∃ f : ℕ → X, Injective f ∧ induced f t = ⊥ := by
  let S := {D : Set X // D.Infinite}
  have hex (s : S) : ∃ (U : Set X) (x : X),
      IsOpen U ∧ x ∈ s.val ∩ U ∧ (s.val \ U).Infinite := by
    obtain ⟨U, hu, ⟨x, hx⟩, hi⟩ := hs s.val s.property
    exact ⟨U, x, hu, hx, hi⟩
  choose V p hv hp hrem using hex
  let next : S → S := fun s ↦ ⟨s.val \ V s, hrem s⟩
  let seq : ℕ → S := fun n ↦ next^[n] ⟨univ, infinite_univ⟩
  have hseq (i : ℕ) : (seq (i + 1)).val = (seq i).val \ V (seq i) := by
    rw [show seq (i + 1) = next (seq i) from Function.iterate_succ_apply' _ _ _]
  have ha : Antitone fun i ↦ (seq i).val :=
    antitone_nat_of_succ_le fun i ↦ by rw [hseq]; exact sdiff_subset
  let f i := p (seq i)
  have hf (i j : ℕ) (h : i < j) : f j ∉ V (seq i) := by
    have h' : f j ∈ (seq (i + 1)).val := ha h (hp (seq j)).1
    rw [hseq] at h'
    exact h'.2
  have hi : Injective f := by
    intro i j he
    rcases lt_trichotomy i j with h | h | h
    · exact (hf i j h (he ▸ (show f i ∈ V (seq i) from (hp _).2))).elim
    · exact h
    · exact (hf j i h (he.symm ▸ (show f j ∈ V (seq j) from (hp _).2))).elim
  refine ⟨f, hi, (@discreteTopology_iff_isOpen_singleton ℕ (induced f t) |>.mpr ?_).eq_bot⟩
  intro i
  let F := f '' Set.Iio i
  have hF : F.Finite := (finite_Iio _).image f
  refine ⟨V (seq i) \ F, (hv _).sdiff hF.isClosed, ?_⟩
  ext j
  constructor
  · intro hj
    rcases lt_trichotomy j i with h | h | h
    · exact (hj.2 ⟨j, h, rfl⟩).elim
    · exact h
    · exact (hf _ _ h hj.1).elim
  · rintro (h : j = i)
    subst j
    refine ⟨(hp _).2, ?_⟩
    rintro ⟨j, hj, he⟩
    exact (show j < i from hj).ne (hi he)

end Canonical

private lemma of_T1 {X : Type} [s : TopologicalSpace X] [Infinite X] [T1Space X] :
    ∃ f : ℕ → X, Injective f ∧ (induced f s = ⊥ ∨ induced f s = .cofinite) := by
  by_cases h : ∃ D : Set X, D.Infinite ∧
      ∀ U : Set X, IsOpen U → (D ∩ U).Nonempty → (D \ U).Finite
  · obtain ⟨_, hd, hs⟩ := h
    obtain ⟨f, hi, hf⟩ := cofinite_copy hd hs
    exact ⟨f, hi, Or.inr hf⟩
  · push Not at h
    obtain ⟨f, hi, hf⟩ := discrete_copy h
    exact ⟨f, hi, Or.inl hf⟩

private lemma bad {X : Type} [Countable X] [TopologicalSpace X]
    (hc : ¬ {U : Set X | IsOpen U}.Countable) :
    ∃ f : ℕ → X, ∀ i j, i < j → ¬ f j ⤳ f i := by
  let up (F : Finset X) : Set X := {x | ∃ y ∈ F, x ⤳ y}
  have h : ¬ {U : Set X | IsOpen U} ⊆ range up :=
    fun h ↦ hc ((countable_range _).mono h)
  obtain ⟨U, hu, hm⟩ := not_subset.mp h
  have hex (F : Finset X) (hF : ∀ x ∈ F, x ∈ U) :
      ∃ y ∈ U, ∀ x ∈ F, ¬ y ⤳ x := by
    by_contra! h
    refine hm ⟨F, Subset.antisymm ?_ ?_⟩
    · rintro y ⟨x, hx, hxy⟩
      exact hxy.mem_open hu (hF x hx)
    · exact fun x hx ↦ h x hx
  obtain ⟨f, -, hf⟩ := exists_seq_of_forall_finset_exists (· ∈ U) (fun x y ↦ ¬ y ⤳ x) hex
  exact ⟨f, hf⟩

private lemma canonical {X : Type} [Countable X] [s : TopologicalSpace X]
    (hc : ¬ {U : Set X | IsOpen U}.Countable) :
    ∃ f : ℕ → X, Injective f ∧
      (induced f s = Topology.lowerSet ℕ ∨ induced f s = ⊥ ∨ induced f s = .cofinite) := by
  obtain ⟨p, hp⟩ := bad hc
  have hf : Injective p := by
    intro i j h
    rcases lt_trichotomy i j with h' | h' | h'
    · exact (hp i j h' (by rw [h])).elim
    · exact h'
    · exact (hp j i h' (by rw [h])).elim
  have : IsTrans X Specializes := ⟨fun _ _ _ h k ↦ le_trans h k⟩
  obtain ⟨g, hg⟩ := exists_increasing_or_nonincreasing_subseq Specializes p
  let f := p ∘ g
  have hi : Injective f := hf.comp g.injective
  have hnot (i j : ℕ) (h : i < j) : ¬ f j ⤳ f i := hp _ _ (g.strictMono h)
  rcases hg with hg | hg
  · exact ⟨f, hi, Or.inl (chain f hnot hg)⟩
  have ht : T1Space (range f) := by
    refine t1Space_iff_specializes_imp_eq.mpr fun x y h ↦ Subtype.ext ?_
    have h' : x.val ⤳ y.val := h.map continuous_subtypeVal
    obtain ⟨u, ⟨i, rfl⟩⟩ := x
    obtain ⟨v, ⟨j, rfl⟩⟩ := y
    rcases lt_trichotomy i j with hij | rfl | hij
    · exact (hg i j hij h').elim
    · rfl
    · exact (hnot j i hij h').elim
  have : Infinite (range f) := (infinite_range_of_injective hi).to_subtype
  obtain ⟨u, hu, he⟩ := of_T1 (X := range f)
  refine ⟨Subtype.val ∘ u, Subtype.val_injective.comp hu, Or.inr ?_⟩
  rw [← induced_compose]
  exact he

private lemma embeds {s t : TopologicalSpace ℕ} {f : ℕ → ℕ}
    (hi : Injective f) (he : induced f s = t) : ∃ e, @IsEmbedding ℕ ℕ t s e :=
  ⟨f, @IsEmbedding.mk ℕ ℕ t s f (@IsInducing.mk ℕ ℕ t s f he.symm) hi⟩

/-- Four countably infinite spaces suffice for the embeddability bottleneck
problem, TBE-OP-2686. -/
public theorem op2686 : Opit2Ch57To70.GalwayFourSpaceBottleneckCountable := by
  refine ⟨![host, Topology.lowerSet ℕ, ⊥, TopologicalSpace.cofinite], fun s ↦ ?_⟩
  let : TopologicalSpace ℕ := s
  by_cases hc : {U : Set ℕ | IsOpen U}.Countable
  · exact ⟨0, Or.inl (embeds_host s hc)⟩
  obtain ⟨f, hi, h | h | h⟩ := canonical hc
  · exact ⟨1, Or.inr (embeds hi h)⟩
  · exact ⟨2, Or.inr (embeds hi h)⟩
  · exact ⟨3, Or.inr (embeds hi h)⟩

end TopologyByExample.OpenProblems.Resolved.FourSpaces

end
