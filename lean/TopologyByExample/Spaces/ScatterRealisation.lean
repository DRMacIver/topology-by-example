/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatterPrediction

/-!
# Realising countably many predictions at high ranks

Close the chosen tags under countably many earlier observations. Take the rank
above all the bounds for this closure. The extra commands needed by each positive
observation can be taken on fresh tags, so one code realises them all.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter

namespace TopologyByExample.Scatter

private def rootCmd : Cmd := (false, ContinuousMap.const ℝ 1)

private def Sufficient (t : ℝ) (i : Tag) (T : Set Tag) (a : Rank) (s : Set (Tag × Cmd)) : Prop :=
  ∀ x, r x = a → h x = t → read x i = rootCmd → (∀ z ∈ s, read x z.1 = z.2) →
    Valid i → Agrees (prediction t) i T x → test i x = prediction t i

private theorem depend (t : ℝ) (i : Tag) :
    ∃ T : Set Tag, T.Countable ∧ ∀ᶠ a in atTop, ∀ N : Set Tag, N.Countable →
      ∃ s, Commands s ∧ (∀ z ∈ s, z.1 ∉ N) ∧ Sufficient t i T a s := by
  classical
  have emptyCommands : Commands ∅ := ⟨finite_empty, injOn_empty _⟩
  by_cases hi : Valid i
  · cases hc : i.center with
    | some y =>
      refine ⟨∅, countable_empty, ?_⟩
      filter_upwards [eventually_gt_atTop (r y)] with a ha N _
      refine ⟨∅, emptyCommands, fun _ hz ↦ hz.elim, ?_⟩
      intro x hx _ _ _ _ _
      have hy : r y < r x := ha.trans_eq hx.symm
      have hxy : x ≠ y := fun e ↦ hy.ne (congrArg r e.symm)
      simp only [prediction_eq t i, test, hc, hxy, hy.not_gt, false_and, or_self, and_false,
        reduceCtorEq, ↓reduceIte]
    | none =>
      by_cases hp : Possible t (prediction t) i
      · obtain ⟨T, hT, h⟩ := hp.fresh hi
        refine ⟨T, hT, ?_⟩
        filter_upwards [h] with a ha N hN
        obtain ⟨s, hs, hd, he⟩ := ha N hN
        refine ⟨s, hs, hd, ?_⟩
        intro x hx hz hr hh _ hag
        have hm := he x hx hz hag hh
        rw [prediction_eq t, test, hc]
        simp only [hm, hr, rootCmd, ContinuousMap.const_apply, one_ne_zero, ↓reduceIte,
          hp, and_self]
      · unfold Possible at hp
        push Not at hp
        obtain ⟨T, hT, b, hb⟩ := hp
        have hn : ¬ Possible t (prediction t) i := by
          intro h
          obtain ⟨x, hx, hr, hz, hag⟩ := h T hT b
          exact hb x hx hr hz hag
        refine ⟨T, hT, ?_⟩
        filter_upwards [eventually_gt_atTop b] with a ha N _
        refine ⟨∅, emptyCommands, fun _ hz ↦ hz.elim, ?_⟩
        intro x hx hz _ _ _ hag
        have hm : x ∉ i.input := fun h ↦ hb x h (ha.trans_eq hx.symm) hz hag
        rw [prediction_eq t, test, hc]
        simp only [hm, hn, and_false, ↓reduceIte]
  · exact ⟨∅, countable_empty, Eventually.of_forall fun _ _ _ ↦
      ⟨∅, emptyCommands, fun _ hz ↦ hz.elim, fun _ _ _ _ _ h ↦ (hi h).elim⟩⟩

private theorem closeTags (M : Set Tag) (hm : M.Countable) (T : Tag → Set Tag)
    (hT : ∀ i, (T i).Countable) :
    ∃ R : Set Tag, R.Countable ∧ M ⊆ R ∧ ∀ i ∈ R, T i ⊆ R := by
  let A : ℕ → Set Tag := Nat.rec M fun _ S ↦ ⋃ i ∈ S, T i
  have hc (n : ℕ) : (A n).Countable := by
    induction n with
    | zero => exact hm
    | succ n h => exact h.biUnion fun i _ ↦ hT i
  refine ⟨⋃ n, A n, countable_iUnion hc, subset_iUnion A 0, ?_⟩
  intro i hi j hj
  obtain ⟨n, hn⟩ := mem_iUnion.mp hi
  exact mem_iUnion.mpr ⟨n + 1, mem_biUnion hn hj⟩

private theorem combine (R : Set Tag) (hc : R.Countable)
    (G : R → Set (Tag × Cmd) → Prop)
    (he : ∀ i, ∀ N : Set Tag, N.Countable →
      ∃ s, Commands s ∧ (∀ z ∈ s, z.1 ∉ N) ∧ G i s) :
    ∃ w : ℝ, (∀ i ∈ R, decode w i = rootCmd) ∧
      ∀ i, ∃ s, G i s ∧ ∀ z ∈ s, decode w z.1 = z.2 := by
  classical
  have : Countable R := hc.to_subtype
  obtain ⟨n, hn⟩ := exists_injective_nat R
  let W := fun i : R ↦ {s // Commands s ∧ G i s}
  let avoid (i : R) (F : ∀ j : R, n j < n i → W j) :=
    R ∪ ⋃ j : {j // n j < n i}, Prod.fst '' (F j.val j.property).val
  have step (i : R) (F : ∀ j : R, n j < n i → W j) :
      ∃ s : W i, ∀ z ∈ s.val, z.1 ∉ avoid i F := by
    have h : (avoid i F).Countable := hc.union (countable_iUnion fun j ↦
      ((F j.val j.property).property.1.1.image _).countable)
    obtain ⟨s, hs, hd, hg⟩ := he i _ h
    exact ⟨⟨s, hs, hg⟩, hd⟩
  let F : ∀ i, W i := (measure n).wf.fix (C := W) fun i f ↦ (step i f).choose
  have hf (i : R) : ∀ z ∈ (F i).val, z.1 ∉ avoid i (fun j _ ↦ F j) := by
    have eq : F i = (step i fun j _ ↦ F j).choose :=
      WellFounded.fix_eq (C := W) (measure n).wf (fun i f ↦ (step i f).choose) i
    rw [eq]
    exact (step i fun j _ ↦ F j).choose_spec
  let D := ⋃ i, (F i).val
  have hd : D.Countable := countable_iUnion fun i ↦ (F i).property.1.1.countable
  have hmiss : ∀ z ∈ D, z.1 ∉ R := by
    intro z hz h
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    exact hf i z hi (.inl h)
  have hinj : D.InjOn Prod.fst := by
    intro z hz y hy heq
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    rcases lt_trichotomy (n i) (n j) with h | h | h
    · exact (hf j y hj (.inr (mem_iUnion.mpr ⟨⟨i, h⟩, z, hi, heq⟩))).elim
    · obtain rfl := hn h
      exact (F i).property.1.2 hi hj heq
    · exact (hf i z hi (.inr (mem_iUnion.mpr ⟨⟨j, h⟩, y, hj, heq.symm⟩))).elim
  let S := (fun i ↦ (i, rootCmd)) '' R
  have hu (i : Tag) (a b : Cmd) (ha : (i, a) ∈ D ∪ S) (hb : (i, b) ∈ D ∪ S) :
      a = b := by
    rcases ha with ha | ⟨j, hj, heq⟩ <;> rcases hb with hb | ⟨k, hk, heq'⟩
    · exact congrArg Prod.snd (hinj ha hb rfl)
    · cases heq'
      exact (hmiss _ ha hk).elim
    · cases heq
      exact (hmiss _ hb hj).elim
    · cases heq
      cases heq'
      rfl
  obtain ⟨w, hw⟩ := decode_exists (D ∪ S) (hd.union (hc.image _)) hu
  exact ⟨w, fun i hi ↦ hw i _ (.inr (mem_image_of_mem _ hi)), fun i ↦
    ⟨(F i).val, (F i).property.2, fun z hz ↦ hw _ _ (.inl (mem_iUnion.mpr ⟨i, hz⟩))⟩⟩

/-- Simultaneously realise the predicted values on any countable set of valid tags,
at any label and arbitrarily high rank. -/
public theorem realise_predictions (t : ℝ) (M : Set Tag) (hm : M.Countable) (b : Rank) :
    ∃ x : X, b < r x ∧ h x = t ∧ ∀ i ∈ M, Valid i → test i x = prediction t i := by
  classical
  choose T hc ht using depend t
  obtain ⟨R, hR, hsub, hcl⟩ := closeTags M hm T hc
  have : Countable R := hR.to_subtype
  obtain ⟨a, hba, ha⟩ := ((eventually_gt_atTop b).and
    (eventually_countable_forall.mpr fun i : R ↦ ht i.val)).exists
  obtain ⟨w, hr, hs⟩ := combine R hR (fun i ↦ Sufficient t i.val (T i.val) a) ha
  let x : X := (a, t, w)
  have eq (i : Tag) : i ∈ R → Valid i → test i x = prediction t i := by
    induction i using (InvImage.wf Tag.stage wellFounded_lt).induction with
    | h i ih =>
      intro hi hv
      obtain ⟨s, he, hd⟩ := hs ⟨i, hi⟩
      exact he x rfl rfl (hr i hi) hd hv fun j hj hji ↦ ih j hji (hcl i hi hj)
  exact ⟨x, hba, rfl, fun i hi ↦ eq i (hsub hi)⟩

end TopologyByExample.Scatter
