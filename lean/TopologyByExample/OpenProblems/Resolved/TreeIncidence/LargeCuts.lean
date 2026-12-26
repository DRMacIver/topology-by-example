/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.LargeSeparation

/-!
# Clopen cuts of an ω₂-chain of partitioned patches

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.CompactHausdorff

open Set Topology Order Cardinal

local notation "I" => OrdinalCombinatorics.OmegaOne
local notation "J" => RudinDowker.Index 1

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X] [FirstCountableTopology X]
    {Y : Set X} {U : J → Set X} {Q : J → I → Set X}

private theorem capture (hu : ∀ a, Patch Y (U a))
    (hg : ∀ a, before U a ⊆ U a)
    (hs : ∀ a i, IsSigmaCompact (Q a i)) (hq : ∀ a, ⋃ i, Q a i = U a)
    {a : J} {x : X} (hx : x ∈ U a) (hcl : x ∈ closure (before U a))
    (hn : x ∉ before U a) :
    CountableCut a ∧ ∃ P : Set X, IsOpen P ∧ IsSigmaCompact P ∧ x ∈ P ∧ P ⊆ U a ∧
      ∀ V : Set X, IsOpen V → x ∈ V →
        ∃ b < a, ∃ i, Q b i ⊆ P ∧ (Q b i ∩ V).Nonempty := by
  obtain ⟨z, hz, hl⟩ := mem_closure_iff_seq_limit.mp hcl
  have hm (n : ℕ) : ∃ b : Iio a, ∃ i, z n ∈ Q b i := by
    obtain ⟨b, hb, hb'⟩ := mem_before.mp (hz n)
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
      exact hg c (mem_before.mpr ⟨_, h, hz''⟩)
    exact hn (mem_before.mpr ⟨c, hc, (hu c).closed ⟨(hu a).sub hx,
      mem_closure_iff_seq_limit.mpr ⟨z, hz', hl⟩⟩⟩)
  have he := isSigmaCompact_iUnion _ (fun n ↦ hs (b n) (i n))
  obtain ⟨P, ho, hp, hcov, hpu⟩ := sigma_enlarge (hu a).isOpen
    (isLindelof_singleton.union he.isLindelof)
    (union_subset (singleton_subset_iff.mpr hx) (iUnion_subset fun n ↦
      fun _ h ↦ hg _ (mem_before.mpr ⟨_, (b n).property, hsub n h⟩)))
  refine ⟨P, ho, hp, hcov (.inl rfl), hpu, fun V hv hxv ↦ ?_⟩
  obtain ⟨n, hn⟩ := (hl.eventually (hv.mem_nhds hxv)).exists
  exact ⟨_, (b n).property, i n, fun _ h ↦ hcov (.inr (mem_iUnion.mpr ⟨n, h⟩)),
    z n, hi n, hn⟩

/-- In the presence of diamond at cofinality ω, a chain of ℵ₁-piece
patches has a club of relatively closed cuts. -/
theorem large_good_cuts (h : (2 : Cardinal.{0}) ^ ℵ₁ = ℵ_ 2)
    (hp : ∀ a, Partitioned Y (U a)) (hg : ∀ a, before U a ⊆ U a) :
    ¬ IsStationary (badCuts Y U) := by
  classical
  intro hb
  let B := badCuts Y U
  have hu a := (hp a).1
  choose Q hq hs _ he using fun a ↦ (hp a).2
  obtain ⟨y, hy⟩ := mark_cuts (fun a ↦
    (inter_subset_inter_right Y (closure_mono (hg a))).trans (hu a).closed) hb
  have hx (a) (ha : a ∈ B) := capture hu hg hs he (hy a ha).1 (hy a ha).2.1 (hy a ha).2.2
  choose! P ho hσ hym hpu hmeet using fun a ha ↦ (hx a ha).2
  let T (a : J) := {b | b ∈ B ∧ y b ∈ P a}
  have ht (a) (ha : a ∈ B) : (T a).Countable :=
    sigma_marks hu hg (fun a ha ↦ (hy a ha).1) (fun a ha ↦ (hy a ha).2.2)
      (hσ a ha) ((hpu a ha).trans (hu a).sub)
  obtain ⟨A, hab, hA, hf⟩ := stationary_free hb ht
  have hmiss (a) (ha : a ∈ A) (b) (hb : b ∈ A) (hm : y b ∈ P a) : b = a := by
    rcases lt_trichotomy b a with hl | hh | hl
    · exact (hf a ha b hb hl ⟨hab hb, hm⟩).elim
    · exact hh
    exact ((hy b (hab hb)).2.2 (mem_before.mpr ⟨a, hl, hpu a (hab ha) hm⟩)).elim
  have his : IsolatedMarks A y := fun a ha ↦
    ⟨_, ho a (hab ha), hym a (hab ha), hmiss a ha⟩
  obtain ⟨S, hsa, hS, O, hO, hyo, hd⟩ :=
    large_separation h hA (fun a ha ↦ (hx a (hab ha)).1) his
  obtain ⟨V, hv, hyv, hk⟩ := shrink_marks_sigma hO (fun a _ ↦ hyo a) hd
  choose! f hf i hi hi' using fun a ha ↦
    hmeet a (hab (hsa ha)) _ (hv a) (hyv a ha)
  obtain ⟨b, hb'⟩ := exists_isStationary_preimage_singleton large_cof_ne hS hf
  obtain ⟨j, hj⟩ := stationary_fibre hb' i
  obtain ⟨a, ⟨ha, hfa⟩, hia⟩ := hj.nonempty
  have hsub : Q b j ⊆ P a := by
    rw [← show f a = b from hfa, ← hia]
    exact hi a ha
  have hcl : Q b j ∩ closure (y '' S) ⊆ y '' S := by
    refine closure_marks_subset (B := S) (fun x hx ↦
      ⟨P a, ho a (hab (hsa ha)), hsub hx, ?_⟩) (Subset.refl _)
    exact (finite_singleton a).subset fun c hh ↦ hmiss a (hsa ha) c (hsa hh.1) hh.2
  have hcount := hk _ (hs b j) hcl
  have hsize := (cof_le hj.isCofinal).trans (le_aleph0_iff_set_countable.mpr
    (hcount.mono (by
      rintro c ⟨⟨hc, hfc⟩, hic⟩
      rw [← show f c = b from hfc, ← hic]
      exact ⟨hc, hi' c hc⟩)))
  exact (not_lt_of_ge hsize) (lt_trans (by rw [RudinDowker.cardinal_index 0]; simp) large_cof)

end TopologyByExample.CompactHausdorff
