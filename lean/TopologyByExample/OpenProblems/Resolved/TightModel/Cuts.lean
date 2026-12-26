/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Marks

/-!
# The regular-cardinal argument

A sequence approaching a bad cut witnesses its countable cofinality. Enclose
the countably many pieces used by that sequence in one open σ-compact set.
This adapts TreeIncidence.LargeCuts by Deklan Webster, replacing first countability
by the Fréchet property and allowing varying numbers of pieces.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

/-- A cut approached strictly cofinally by a countable sequence. -/
def CountableLimit {J : Type} [LinearOrder J] (a : J) : Prop :=
  ∃ u : ℕ → Iio a, ∀ b < a, ∃ n, b < (u n).val

variable {X J : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X] [FrechetUrysohnSpace X] [LinearOrder J]
    {Y : Set X} {U : J → Set X} {R : J → Type} {Q : ∀ a, R a → Set X}

private theorem capture (hu : ∀ a, Patch Y (U a))
    (hg : ∀ a, CompactHausdorff.before U a ⊆ U a)
    (hs : ∀ a i, IsSigmaCompact (Q a i)) (hq : ∀ a, ⋃ i, Q a i = U a)
    {a : J} {x : X} (hx : x ∈ U a) (hcl : x ∈ closure (CompactHausdorff.before U a))
    (hn : x ∉ CompactHausdorff.before U a) :
    CountableLimit a ∧ ∃ P : Set X, IsOpen P ∧ IsSigmaCompact P ∧ x ∈ P ∧ P ⊆ U a ∧
      ∀ V : Set X, IsOpen V → x ∈ V →
        ∃ b < a, ∃ i, Q b i ⊆ P ∧ (Q b i ∩ V).Nonempty := by
  obtain ⟨z, hz, hl⟩ := mem_closure_iff_seq_limit.mp hcl
  have hm (n : ℕ) : ∃ b : Iio a, ∃ i, z n ∈ Q b i := by
    obtain ⟨b, hb, hb'⟩ := CompactHausdorff.mem_before.mp (hz n)
    exact ⟨⟨b, hb⟩, mem_iUnion.mp ((hq b).symm ▸ hb')⟩
  choose b i hi using hm
  have hsub n : Q (b n) (i n) ⊆ U (b n) := (hq _).symm ▸ subset_iUnion _ _
  constructor
  · refine ⟨b, fun c hc ↦ ?_⟩
    by_contra! he
    have hz' (n) : z n ∈ U c := by
      have hz'' := hsub n (hi n)
      rcases (he n).eq_or_lt with h | h
      · exact h ▸ hz''
      exact hg c (CompactHausdorff.mem_before.mpr ⟨_, h, hz''⟩)
    exact hn (CompactHausdorff.mem_before.mpr ⟨c, hc, (hu c).closed ⟨(hu a).sub hx,
      mem_closure_iff_seq_limit.mpr ⟨z, hz', hl⟩⟩⟩)
  have he := isSigmaCompact_iUnion _ (fun n ↦ hs (b n) (i n))
  obtain ⟨P, ho, hp, hcov, hpu⟩ := sigma_enlarge (hu a).isOpen
    (isLindelof_singleton.union he.isLindelof)
    (union_subset (singleton_subset_iff.mpr hx) (iUnion_subset fun n ↦
      fun _ h ↦ hg _ (CompactHausdorff.mem_before.mpr ⟨_, (b n).property, hsub n h⟩)))
  refine ⟨P, ho, hp, hcov (.inl rfl), hpu, fun V hv hxv ↦ ?_⟩
  obtain ⟨n, hn⟩ := (hl.eventually (hv.mem_nhds hxv)).exists
  exact ⟨_, (b n).property, i n, fun _ h ↦ hcov (.inr (mem_iUnion.mpr ⟨n, h⟩)),
    z n, hi n, hn⟩

/-- In a regular chain of relatively clopen sets, each a union of fewer
σ-compact sets than the cofinality of the chain, there is a club of relatively
closed cuts under diamond at countable cofinality. -/
theorem wide_good_cuts [WellFoundedLT J] [IsRegularCardinalOrder J]
    (hj : #Idx < cof J) (hd : ∀ S : Set J, IsStationary S →
      (∀ a ∈ S, CountableLimit a) → LabelDiamond S)
    (hu : ∀ a, Patch Y (U a)) (hg : ∀ a, CompactHausdorff.before U a ⊆ U a)
    (hr : ∀ a, #(R a) < cof J)
    (hs : ∀ a i, IsSigmaCompact (Q a i)) (he : ∀ a, ⋃ i, Q a i = U a) :
    ¬ IsStationary (badCuts Y U) := by
  classical
  have hcof := aleph0_lt_aleph_one.trans (card_index.symm.trans_lt hj)
  intro hb
  let B := badCuts Y U
  obtain ⟨y, hy⟩ := mark_cuts (fun a ↦
    (inter_subset_inter_right Y (closure_mono (hg a))).trans (hu a).closed) hb
  have hx (a) (ha : a ∈ B) := capture (Q := Q) hu hg hs he (hy a ha).1 (hy a ha).2.1 (hy a ha).2.2
  choose! P ho hσ hym hpu hmeet using fun a ha ↦ (hx a ha).2
  let T (a : J) := {b | b ∈ B ∧ y b ∈ P a}
  have ht (a) (ha : a ∈ B) : (T a).Countable :=
    sigma_marks_wide hu hg (fun a ha ↦ (hy a ha).1) (fun a ha ↦ (hy a ha).2.2)
      (hσ a ha) ((hpu a ha).trans (hu a).sub)
  obtain ⟨A, hab, hA, hf⟩ := free_earlier hj hb ht
  have hmiss (a) (ha : a ∈ A) (b) (hb : b ∈ A) (hm : y b ∈ P a) : b = a := by
    rcases lt_trichotomy b a with hl | hh | hl
    · exact (hf a ha b hb hl ⟨hab hb, hm⟩).elim
    · exact hh
    exact ((hy b (hab hb)).2.2 (CompactHausdorff.mem_before.mpr ⟨a, hl, hpu a (hab ha) hm⟩)).elim
  have his : IsolatedMarks A y := fun a ha ↦
    ⟨_, ho a (hab ha), hym a (hab ha), hmiss a ha⟩
  obtain ⟨S, hsa, hS, O, hO, hyo, hd⟩ :=
    separate_marks (hcof.le.trans (cof_le_cardinalMk J))
      (hd _ hA (fun a ha ↦ (hx a (hab ha)).1)) hA his
  obtain ⟨V, hv, hyv, hk⟩ := shrink_marks_sigma hO (fun a ha ↦ hyo a ha) hd
  have witness (a : J) (ha : a ∈ S) : ∃ b < a, ∃ i, Q b i ⊆ P a ∧
      (Q b i ∩ V a).Nonempty :=
    hmeet a (hab (hsa ha)) _ (hv a) (hyv a ha)
  choose! f hf hfi using witness
  obtain ⟨b, hb'⟩ := exists_isStationary_preimage_singleton hcof.ne' hS hf
  let E (i : R b) := {a ∈ S | Q b i ⊆ P a ∧ (Q b i ∩ V a).Nonempty}
  have hE : IsStationary (⋃ i, E i) := by
    refine hb'.mono ?_
    rintro a ⟨ha, hfa⟩
    have h' := hfi a ha
    rw [show f a = b from hfa] at h'
    obtain ⟨i, hi⟩ := h'
    exact mem_iUnion.mpr ⟨i, ha, hi⟩
  obtain ⟨j, hj⟩ := (isStationary_iUnion_iff hcof.ne'
    (by simpa only [lift_id] using hr b)).mp hE
  obtain ⟨a, ha, hsub, -⟩ := hj.nonempty
  have hcl : Q b j ∩ closure (y '' S) ⊆ y '' S := by
    refine closure_marks_subset (B := S) (fun x hx ↦
      ⟨P a, ho a (hab (hsa ha)), hsub hx, ?_⟩) (Subset.refl _)
    exact (finite_singleton a).subset fun c hh ↦ hmiss a (hsa ha) c (hsa hh.1) hh.2
  have hcount := hk _ (hs b j) hcl
  have hct : (E j).Countable := by
    apply hcount.mono
    exact fun _ h ↦ ⟨h.1, h.2.2⟩
  exact hcof.not_ge ((cof_le hj.isCofinal).trans (le_aleph0_iff_set_countable.mpr hct))

end TopologyByExample.TightReflection
