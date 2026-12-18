/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# Direct limit of finite powers

Given a compact Hausdorff space `X` with a basepoint `x₀ : X`, `ColimitPower.Space X x₀` is the
type of sequences `ℕ → X` eventually equal to `x₀`, equipped with the direct limit (inductive
limit) topology from the finite powers `Fin N → X`.

Every stage `Fin N → X` embeds as a closed compact subspace, so the colimit is σ-compact,
Hausdorff, normal, and preserves separability, connectedness, local connectedness, and sequential
discreteness (since every compact subset lies in a finite stage). When `x₀` is not isolated in `X`,
every stage is nowhere dense, making the colimit meagre and non-compact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace
open scoped TopologyByExample

namespace TopologyByExample.ColimitPower

/-- Sequences `ℕ → X` eventually equal to `x₀`. -/
@[ext]
structure Space (X : Type) (x₀ : X) where
  /-- Underlying sequence. -/
  val : ℕ → X
  /-- Eventually constant at `x₀`. -/
  eventually_eq : ∃ N : ℕ, ∀ n ≥ N, val n = x₀

/-- Embed `Fin N → X` into `Space X x₀` by padding with `x₀` beyond `N`. -/
def embed {X : Type} (x₀ : X) (N : ℕ) (g : Fin N → X) : Space X x₀ :=
  ⟨fun n ↦ if h : n < N then g ⟨n, h⟩ else x₀, ⟨N, fun _ hn ↦ dite_eq_right (not_lt.mpr hn)⟩⟩

/-- Restrict a point of `Space X x₀` to its first `N` coordinates. -/
def restrict {X : Type} {x₀ : X} (N : ℕ) (f : Space X x₀) : Fin N → X :=
  fun i ↦ f.val i.val

/-- The `N`-th stage subspace of `Space X x₀`. -/
def stage {X : Type} (x₀ : X) (N : ℕ) : Set (Space X x₀) :=
  range (embed x₀ N)

/-- The constant basepoint sequence. -/
def basePt {X : Type} (x₀ : X) : Space X x₀ :=
  ⟨fun _ ↦ x₀, ⟨0, fun _ _ ↦ rfl⟩⟩

instance {X : Type} (x₀ : X) : Nonempty (Space X x₀) := ⟨basePt x₀⟩

/-- Direct limit topology on `Space X x₀`: open iff preimage under every `embed x₀ N` is open. -/
instance instTopologicalSpace {X : Type} [TopologicalSpace X] (x₀ : X) :
    TopologicalSpace (Space X x₀) where
  IsOpen U := ∀ N : ℕ, IsOpen (embed x₀ N ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hU hV N := (hU N).inter (hV N)
  isOpen_sUnion S hS N := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hUS ↦ hS U hUS N

theorem isOpen_iff {X : Type} [TopologicalSpace X] {x₀ : X} {U : Set (Space X x₀)} :
    IsOpen U ↔ ∀ N : ℕ, IsOpen (embed x₀ N ⁻¹' U) :=
  Iff.rfl

theorem isClosed_iff {X : Type} [TopologicalSpace X] {x₀ : X} {F : Set (Space X x₀)} :
    IsClosed F ↔ ∀ N : ℕ, IsClosed (embed x₀ N ⁻¹' F) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

theorem continuous_embed {X : Type} [TopologicalSpace X] (x₀ : X) (N : ℕ) :
    Continuous (embed x₀ N) :=
  continuous_def.mpr fun _ hU ↦ isOpen_iff.mp hU N

theorem embed_injective {X : Type} (x₀ : X) (N : ℕ) : Function.Injective (embed x₀ N) := by
  intro g₁ g₂ h
  funext i
  have := congrFun (congrArg Space.val h) i.val
  simpa [embed, i.isLt] using this

theorem mem_stage_iff {X : Type} {x₀ : X} {N : ℕ} {f : Space X x₀} :
    f ∈ stage x₀ N ↔ ∀ n ≥ N, f.val n = x₀ := by
  constructor
  · rintro ⟨g, rfl⟩ n hn
    simp [embed, not_lt.mpr hn]
  · intro h
    refine ⟨restrict N f, Space.ext (funext fun n ↦ ?_)⟩
    by_cases hn : n < N
    · simp [embed, restrict, hn]
    · simp [embed, hn, h n (not_lt.mp hn)]

theorem stage_mono {X : Type} (x₀ : X) {M N : ℕ} (h : M ≤ N) :
    stage x₀ M ⊆ stage x₀ N := fun _ hf ↦
  mem_stage_iff.mpr fun n hn ↦ mem_stage_iff.mp hf n (h.trans hn)

/-- Inclusion of `Fin M → X` into `Fin N → X` (for `M ≤ N`) padding by `x₀`. -/
def pad {X : Type} (x₀ : X) {M N : ℕ} (_h : M ≤ N) (g : Fin M → X) : Fin N → X :=
  fun i ↦ if hi : i.val < M then g ⟨i.val, hi⟩ else x₀

theorem continuous_pad {X : Type} [TopologicalSpace X] (x₀ : X) {M N : ℕ} (h : M ≤ N) :
    Continuous (pad x₀ h) := by
  refine continuous_pi fun i ↦ ?_
  by_cases hi : i.val < M
  · simpa [pad, hi] using continuous_apply (⟨i.val, hi⟩ : Fin M)
  · simpa [pad, hi] using continuous_const

theorem embed_pad {X : Type} (x₀ : X) {M N : ℕ} (h : M ≤ N) (g : Fin M → X) :
    embed x₀ N (pad x₀ h g) = embed x₀ M g := by
  apply Space.ext; funext n
  by_cases hnM : n < M
  · have hnN : n < N := lt_of_lt_of_le hnM h
    simp [embed, pad, hnM, hnN]
  · by_cases hnN : n < N
    · simp [embed, pad, hnM, hnN]
    · simp [embed, hnM, hnN]

theorem isClosedEmbedding_embed {X : Type} [TopologicalSpace X] [T1Space X]
    (x₀ : X) (N : ℕ) : IsClosedEmbedding (embed x₀ N) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_embed x₀ N) (embed_injective x₀ N) fun F hFc ↦ ?_
  rw [isClosed_iff]
  intro M
  by_cases hMN : M ≤ N
  · have heq : embed x₀ M ⁻¹' (embed x₀ N '' F) = pad x₀ hMN ⁻¹' F := by
      ext g
      simp only [mem_preimage, mem_image]
      constructor
      · rintro ⟨h, hhF, heq⟩
        have hEq : h = pad x₀ hMN g := embed_injective x₀ N (heq.trans (embed_pad x₀ hMN g).symm)
        exact hEq ▸ hhF
      · intro hg
        exact ⟨pad x₀ hMN g, hg, embed_pad x₀ hMN g⟩
    rw [heq]
    exact hFc.preimage (continuous_pad x₀ hMN)
  · have hNM : N ≤ M := le_of_not_ge hMN
    let proj : (Fin M → X) → (Fin N → X) := fun g i ↦ g ⟨i.val, lt_of_lt_of_le i.isLt hNM⟩
    have hproj_cont : Continuous proj := continuous_pi fun _ ↦ continuous_apply _
    have heq : embed x₀ M ⁻¹' (embed x₀ N '' F) =
        (proj ⁻¹' F) ∩ ⋂ (j : Fin M) (_ : N ≤ j.val), {g : Fin M → X | g j = x₀} := by
      ext g
      simp only [mem_preimage, mem_image, mem_inter_iff, mem_iInter, mem_ofPred_eq]
      constructor
      · rintro ⟨h, hhF, heq⟩
        have hval := congrArg Space.val heq
        constructor
        · have : proj g = h := funext fun i ↦ by
            have := congrFun hval i.val
            simpa [embed, proj, i.isLt, lt_of_lt_of_le i.isLt hNM] using this.symm
          exact this ▸ hhF
        · intro j hj
          have := congrFun hval j.val
          simpa [embed, j.isLt, not_lt.mpr hj] using this.symm
      · rintro ⟨hF, hzero⟩
        refine ⟨proj g, hF, Space.ext (funext fun n ↦ ?_)⟩
        by_cases hnN : n < N
        · have hnM : n < M := lt_of_lt_of_le hnN hNM
          simp [embed, proj, hnN, hnM]
        · by_cases hnM : n < M
          · simp [embed, hnN, hnM, hzero ⟨n, hnM⟩ (not_lt.mp hnN)]
          · simp [embed, hnN, hnM]
    rw [heq]
    refine (hFc.preimage hproj_cont).inter (isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ ?_)
    exact isClosed_singleton.preimage (continuous_apply j)

theorem isClosed_stage {X : Type} [TopologicalSpace X] [T1Space X] (x₀ : X) (N : ℕ) :
    IsClosed (stage x₀ N) :=
  (isClosedEmbedding_embed x₀ N).isClosed_range

theorem isCompact_stage {X : Type} [TopologicalSpace X] [CompactSpace X] (x₀ : X) (N : ℕ) :
    IsCompact (stage x₀ N) :=
  isCompact_range (continuous_embed x₀ N)

theorem continuous_val {X : Type} [TopologicalSpace X] (x₀ : X) :
    Continuous (Space.val : Space X x₀ → (ℕ → X)) := by
  rw [continuous_def]
  intro U hUo
  rw [isOpen_iff]
  intro N
  have hcomp : Continuous (fun g : Fin N → X ↦ (embed x₀ N g).val) := by
    refine continuous_pi fun n ↦ ?_
    by_cases hn : n < N
    · simpa [embed, hn] using continuous_apply (⟨n, hn⟩ : Fin N)
    · simpa [embed, hn] using continuous_const
  exact hUo.preimage hcomp

theorem continuous_coord {X : Type} [TopologicalSpace X] (x₀ : X) (n : ℕ) :
    Continuous (fun f : Space X x₀ ↦ f.val n) :=
  (continuous_apply n).comp (continuous_val x₀)

instance instT2Space {X : Type} [TopologicalSpace X] [T2Space X] (x₀ : X) :
    T2Space (Space X x₀) :=
  T2Space.of_injective_continuous (fun _ _ h ↦ Space.ext h) (continuous_val x₀)

instance instSigmaCompactSpace {X : Type} [TopologicalSpace X] [CompactSpace X] (x₀ : X) :
    SigmaCompactSpace (Space X x₀) := by
  refine ⟨⟨stage x₀, isCompact_stage x₀, ?_⟩⟩
  ext f
  simp only [mem_iUnion, mem_univ, iff_true]
  obtain ⟨N, hN⟩ := f.eventually_eq
  exact ⟨N, mem_stage_iff.mpr hN⟩

private theorem normal_step {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {x₀ : X} {A B : Set (Space X x₀)} (hAc : IsClosed A) (hBc : IsClosed B) (hAB : Disjoint A B)
    (n : ℕ) (U V : Set (Space X x₀)) (hUs : U ⊆ stage x₀ n) (hVs : V ⊆ stage x₀ n)
    (hUV : Disjoint (closure U) (closure V))
    (hUB : Disjoint (closure U) B) (hVA : Disjoint (closure V) A) :
    ∃ U' V' : Set (Space X x₀),
      U' ⊆ stage x₀ (n + 1) ∧ V' ⊆ stage x₀ (n + 1) ∧
      IsOpen (embed x₀ (n + 1) ⁻¹' U') ∧ IsOpen (embed x₀ (n + 1) ⁻¹' V') ∧
      U ⊆ U' ∧ V ⊆ V' ∧
      A ∩ stage x₀ (n + 1) ⊆ U' ∧ B ∩ stage x₀ (n + 1) ⊆ V' ∧
      Disjoint (closure U') (closure V') ∧
      Disjoint (closure U') B ∧ Disjoint (closure V') A := by
  let E1 : Set (Fin (n + 1) → X) := embed x₀ (n + 1) ⁻¹' ((A ∩ stage x₀ (n + 1)) ∪ closure U)
  let E2 : Set (Fin (n + 1) → X) := embed x₀ (n + 1) ⁻¹' ((B ∩ stage x₀ (n + 1)) ∪ closure V)
  have hE1c : IsClosed E1 :=
    ((hAc.inter (isClosed_stage x₀ (n + 1))).union isClosed_closure).preimage
      (continuous_embed x₀ (n + 1))
  have hE2c : IsClosed E2 :=
    ((hBc.inter (isClosed_stage x₀ (n + 1))).union isClosed_closure).preimage
      (continuous_embed x₀ (n + 1))
  have hE12 : Disjoint E1 E2 := by
    rw [Set.disjoint_left]
    intro g hg1 hg2
    rcases hg1 with ⟨hA, _⟩ | hU <;> rcases hg2 with ⟨hB, _⟩ | hV
    · exact disjoint_left.mp hAB hA hB
    · exact disjoint_left.mp hVA hV hA
    · exact disjoint_left.mp hUB hU hB
    · exact disjoint_left.mp hUV hU hV
  obtain ⟨W1, W2, hW1o, hW2o, hE1W1, hE2W2, hW12⟩ := normal_separation hE1c hE2c hE12
  obtain ⟨O1, hO1o, hE1O1, hclO1⟩ := normal_exists_closure_subset hE1c hW1o hE1W1
  obtain ⟨O2, hO2o, hE2O2, hclO2⟩ := normal_exists_closure_subset hE2c hW2o hE2W2
  let U' : Set (Space X x₀) := embed x₀ (n + 1) '' O1
  let V' : Set (Space X x₀) := embed x₀ (n + 1) '' O2
  have hclU' : closure U' = embed x₀ (n + 1) '' closure O1 :=
    (isClosedEmbedding_embed x₀ (n + 1)).closure_image_eq O1
  have hclV' : closure V' = embed x₀ (n + 1) '' closure O2 :=
    (isClosedEmbedding_embed x₀ (n + 1)).closure_image_eq O2
  have hpreU' : embed x₀ (n + 1) ⁻¹' U' = O1 := preimage_image_eq O1 (embed_injective x₀ (n + 1))
  have hpreV' : embed x₀ (n + 1) ⁻¹' V' = O2 := preimage_image_eq O2 (embed_injective x₀ (n + 1))
  refine ⟨U', V', image_subset_range _ _, image_subset_range _ _,
    hpreU' ▸ hO1o, hpreV' ▸ hO2o, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨g, rfl⟩ := stage_mono x₀ (Nat.le_succ n) (hUs hx)
    exact ⟨g, hE1O1 (Or.inr (subset_closure hx)), rfl⟩
  · intro x hx
    obtain ⟨g, rfl⟩ := stage_mono x₀ (Nat.le_succ n) (hVs hx)
    exact ⟨g, hE2O2 (Or.inr (subset_closure hx)), rfl⟩
  · rintro _ ⟨hxA, ⟨g, rfl⟩⟩
    exact ⟨g, hE1O1 (Or.inl ⟨hxA, mem_range_self g⟩), rfl⟩
  · rintro _ ⟨hxB, ⟨g, rfl⟩⟩
    exact ⟨g, hE2O2 (Or.inl ⟨hxB, mem_range_self g⟩), rfl⟩
  · rw [hclU', hclV', Set.disjoint_left]
    rintro _ ⟨g1, hg1, rfl⟩ ⟨g2, hg2, heq⟩
    have hge : g1 = g2 := embed_injective x₀ (n + 1) heq.symm
    subst hge
    exact disjoint_left.mp hW12 (hclO1 hg1) (hclO2 hg2)
  · rw [hclU', Set.disjoint_left]
    rintro _ ⟨g, hg, rfl⟩ hB
    exact disjoint_left.mp hW12 (hclO1 hg) (hE2W2 (Or.inl ⟨hB, mem_range_self g⟩))
  · rw [hclV', Set.disjoint_left]
    rintro _ ⟨g, hg, rfl⟩ hA
    exact disjoint_left.mp hW12 (hE1W1 (Or.inl ⟨hA, mem_range_self g⟩)) (hclO2 hg)

/-- `Space X x₀` is normal when `X` is compact Hausdorff. -/
theorem normalSpace {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] (x₀ : X) :
    NormalSpace (Space X x₀) := by
  refine ⟨fun A B hAc hBc hAB ↦ ?_⟩
  have hbase : ∃ U₀ V₀ : Set (Space X x₀),
      U₀ ⊆ stage x₀ 0 ∧ V₀ ⊆ stage x₀ 0 ∧
      IsOpen (embed x₀ 0 ⁻¹' U₀) ∧ IsOpen (embed x₀ 0 ⁻¹' V₀) ∧
      A ∩ stage x₀ 0 ⊆ U₀ ∧ B ∩ stage x₀ 0 ⊆ V₀ ∧
      Disjoint (closure U₀) (closure V₀) ∧
      Disjoint (closure U₀) B ∧ Disjoint (closure V₀) A := by
    have h0eq : ∀ g : Fin 0 → X, embed x₀ 0 g = basePt x₀ := fun _ ↦
      Space.ext (funext fun _ ↦ by simp [embed, basePt])
    have hpre0 : embed x₀ 0 ⁻¹' stage x₀ 0 = Set.univ := preimage_range _
    by_cases hA0 : basePt x₀ ∈ A
    · refine ⟨stage x₀ 0, ∅, Subset.rfl, empty_subset _, hpre0 ▸ isOpen_univ, isOpen_empty,
        inter_subset_right, ?_, by simp, ?_, by simp⟩
      · rintro _ ⟨hxB, ⟨g, rfl⟩⟩; exact (disjoint_left.mp hAB hA0 (h0eq g ▸ hxB)).elim
      · rw [(isClosed_stage x₀ 0).closure_eq, Set.disjoint_left]
        rintro _ ⟨g, rfl⟩ hxB; exact disjoint_left.mp hAB hA0 (h0eq g ▸ hxB)
    · by_cases hB0 : basePt x₀ ∈ B
      · refine ⟨∅, stage x₀ 0, empty_subset _, Subset.rfl, isOpen_empty, hpre0 ▸ isOpen_univ,
          ?_, inter_subset_right, by simp, by simp, ?_⟩
        · rintro _ ⟨hxA, ⟨g, rfl⟩⟩; exact (hA0 (h0eq g ▸ hxA)).elim
        · rw [(isClosed_stage x₀ 0).closure_eq, Set.disjoint_left]
          rintro _ ⟨g, rfl⟩ hxA; exact hA0 (h0eq g ▸ hxA)
      · refine ⟨∅, ∅, empty_subset _, empty_subset _, isOpen_empty, isOpen_empty,
          ?_, ?_, by simp, by simp, by simp⟩
        · rintro _ ⟨hxA, ⟨g, rfl⟩⟩; exact (hA0 (h0eq g ▸ hxA)).elim
        · rintro _ ⟨hxB, ⟨g, rfl⟩⟩; exact (hB0 (h0eq g ▸ hxB)).elim
  let State (n : ℕ) :=
    {p : Set (Space X x₀) × Set (Space X x₀) //
      p.1 ⊆ stage x₀ n ∧ p.2 ⊆ stage x₀ n ∧
      IsOpen (embed x₀ n ⁻¹' p.1) ∧ IsOpen (embed x₀ n ⁻¹' p.2) ∧
      A ∩ stage x₀ n ⊆ p.1 ∧ B ∩ stage x₀ n ⊆ p.2 ∧
      Disjoint (closure p.1) (closure p.2) ∧
      Disjoint (closure p.1) B ∧ Disjoint (closure p.2) A}
  let s0 : State 0 := ⟨(hbase.choose, hbase.choose_spec.choose), hbase.choose_spec.choose_spec⟩
  let next (n : ℕ) (s : State n) :
      {t : State (n + 1) // s.val.1 ⊆ t.val.1 ∧ s.val.2 ⊆ t.val.2} := by
    have h := normal_step hAc hBc hAB n s.val.1 s.val.2 s.property.1 s.property.2.1
      s.property.2.2.2.2.2.2.1 s.property.2.2.2.2.2.2.2.1 s.property.2.2.2.2.2.2.2.2
    refine ⟨⟨(h.choose, h.choose_spec.choose),
      h.choose_spec.choose_spec.1, h.choose_spec.choose_spec.2.1,
      h.choose_spec.choose_spec.2.2.1, h.choose_spec.choose_spec.2.2.2.1,
      h.choose_spec.choose_spec.2.2.2.2.2.2.1, h.choose_spec.choose_spec.2.2.2.2.2.2.2.1,
      h.choose_spec.choose_spec.2.2.2.2.2.2.2.2.1,
      h.choose_spec.choose_spec.2.2.2.2.2.2.2.2.2.1,
      h.choose_spec.choose_spec.2.2.2.2.2.2.2.2.2.2⟩,
      h.choose_spec.choose_spec.2.2.2.2.1, h.choose_spec.choose_spec.2.2.2.2.2.1⟩
  let seq : ∀ n : ℕ, State n := Nat.rec s0 fun n prev ↦ (next n prev).val
  have hmono1 : Monotone (fun n ↦ (seq n).val.1) :=
    monotone_nat_of_le_succ fun n ↦ (next n (seq n)).property.1
  have hmono2 : Monotone (fun n ↦ (seq n).val.2) :=
    monotone_nat_of_le_succ fun n ↦ (next n (seq n)).property.2
  let U : Set (Space X x₀) := ⋃ n, (seq n).val.1
  let V : Set (Space X x₀) := ⋃ n, (seq n).val.2
  have hopen : ∀ (f : ℕ → Set (Space X x₀)), Monotone f →
      (∀ n, IsOpen (embed x₀ n ⁻¹' f n)) → IsOpen (⋃ n, f n) := by
    intro f hfm hfo
    rw [isOpen_iff]
    intro M
    have heq : embed x₀ M ⁻¹' (⋃ n, f n) = ⋃ (n : ℕ) (_ : M ≤ n), embed x₀ M ⁻¹' f n := by
      ext g
      simp only [preimage_iUnion, mem_iUnion]
      exact ⟨fun ⟨n, hn⟩ ↦ ⟨max M n, le_max_left _ _, hfm (le_max_right M n) hn⟩,
        fun ⟨n, _, hn⟩ ↦ ⟨n, hn⟩⟩
    rw [heq]
    refine isOpen_iUnion fun n ↦ isOpen_iUnion fun hMn ↦ ?_
    have heq' : embed x₀ M ⁻¹' f n = pad x₀ hMn ⁻¹' (embed x₀ n ⁻¹' f n) := by
      ext g; simp [embed_pad]
    rw [heq']
    exact (hfo n).preimage (continuous_pad x₀ hMn)
  refine ⟨U, V, hopen _ hmono1 (fun n ↦ (seq n).property.2.2.1),
    hopen _ hmono2 (fun n ↦ (seq n).property.2.2.2.1), ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨N, hN⟩ := x.eventually_eq
    exact mem_iUnion.mpr ⟨N, (seq N).property.2.2.2.2.1 ⟨hx, mem_stage_iff.mpr hN⟩⟩
  · intro x hx
    obtain ⟨N, hN⟩ := x.eventually_eq
    exact mem_iUnion.mpr ⟨N, (seq N).property.2.2.2.2.2.1 ⟨hx, mem_stage_iff.mpr hN⟩⟩
  · rw [Set.disjoint_left]
    intro x hxU hxV
    obtain ⟨n, hn⟩ := mem_iUnion.mp hxU
    obtain ⟨m, hm⟩ := mem_iUnion.mp hxV
    exact disjoint_left.mp (seq (max n m)).property.2.2.2.2.2.2.1
      (subset_closure (hmono1 (le_max_left n m) hn))
      (subset_closure (hmono2 (le_max_right n m) hm))

/-- When `x₀` is not isolated in `X`, every stage has empty interior, so `Space X x₀` is meagre. -/
theorem isMeagre {X : Type} [TopologicalSpace X] [T1Space X] {x₀ : X}
    (hni : ¬IsOpen ({x₀} : Set X)) : IsMeagre (univ : Set (Space X x₀)) := by
  have huniv : (univ : Set (Space X x₀)) = ⋃ N : ℕ, stage x₀ N := by
    ext f
    simp only [mem_univ, mem_iUnion, true_iff]
    obtain ⟨N, hN⟩ := f.eventually_eq
    exact ⟨N, mem_stage_iff.mpr hN⟩
  rw [huniv]
  refine isMeagre_iUnion fun N ↦ IsNowhereDense.isMeagre ?_
  rw [IsNowhereDense, (isClosed_stage x₀ N).closure_eq, eq_empty_iff_forall_notMem]
  intro f hf
  obtain ⟨U, hUs, hUo, hfU⟩ := mem_interior.mp hf
  obtain ⟨g, rfl⟩ := hUs hfU
  let g1 : Fin (N + 1) → X := pad x₀ (Nat.le_succ N) g
  have hg1U : g1 ∈ embed x₀ (N + 1) ⁻¹' U := by simpa [g1, embed_pad] using hfU
  have hU1o : IsOpen (embed x₀ (N + 1) ⁻¹' U) := isOpen_iff.mp hUo (N + 1)
  let slice : X → (Fin (N + 1) → X) := fun y i ↦ if h : i.val < N then g ⟨i.val, h⟩ else y
  have hslice_cont : Continuous slice := by
    refine continuous_pi fun i ↦ ?_
    by_cases h : i.val < N
    · simp only [slice, h, ↓reduceDIte]; exact continuous_const
    · simp only [slice, h, ↓reduceDIte]; exact continuous_id
  have hslice_x0 : slice x₀ = g1 := by
    funext i; by_cases h : i.val < N <;> simp [slice, g1, pad, h]
  let O : Set X := slice ⁻¹' (embed x₀ (N + 1) ⁻¹' U)
  have hOo : IsOpen O := hU1o.preimage hslice_cont
  have hx0O : x₀ ∈ O := by simpa [O, hslice_x0] using hg1U
  have hne : ∃ y ∈ O, y ≠ x₀ := by
    by_contra hall
    push Not at hall
    have heq : O = {x₀} := subset_antisymm (fun y hy ↦ hall y hy) (singleton_subset_iff.mpr hx0O)
    exact hni (heq ▸ hOo)
  obtain ⟨y, hyO, hyne⟩ := hne
  have hN0 := mem_stage_iff.mp (hUs hyO) N le_rfl
  exact hyne (by simpa [embed, slice] using hN0)

/-- When `X` is Hausdorff and `x₀` is not isolated, `Space X x₀` is not compact. -/
theorem not_compactSpace {X : Type} [TopologicalSpace X] [T2Space X] {x₀ : X}
    (hni : ¬IsOpen ({x₀} : Set X)) : ¬CompactSpace (Space X x₀) := by
  intro _
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty (isMeagre hni)

/-- Every compact subset of `Space X x₀` is contained in a finite stage. -/
theorem compact_subset_stage {X : Type} [TopologicalSpace X] [T1Space X] {x₀ : X}
    {K : Set (Space X x₀)} (hK : IsCompact K) : ∃ N : ℕ, K ⊆ stage x₀ N := by
  by_contra h
  push Not at h
  have hstep : ∀ n : ℕ, ∃ f ∈ K, f ∉ stage x₀ n := fun n ↦ by
    obtain ⟨f, hfK, hfS⟩ := not_subset.mp (h n)
    exact ⟨f, hfK, hfS⟩
  let seq : ℕ → {p : Space X x₀ × ℕ // p.1 ∈ K ∧ p.1 ∉ stage x₀ p.2} :=
    Nat.rec
      ⟨((hstep 0).choose, 0), (hstep 0).choose_spec.1, (hstep 0).choose_spec.2⟩
      fun _ prev ↦
        let M := max (prev.val.2 + 1) prev.val.1.eventually_eq.choose
        ⟨((hstep M).choose, M), (hstep M).choose_spec.1, (hstep M).choose_spec.2⟩
  let y : ℕ → Space X x₀ := fun k ↦ (seq k).val.1
  have hyK : ∀ k, y k ∈ K := fun k ↦ (seq k).property.1
  have hy_bound : ∀ k, y k ∈ stage x₀ (seq (k + 1)).val.2 := fun k ↦
    stage_mono x₀ (le_max_right _ _) (mem_stage_iff.mpr (seq k).val.1.eventually_eq.choose_spec)
  have hy_not : ∀ k, y k ∉ stage x₀ (seq k).val.2 := fun k ↦ (seq k).property.2
  have hM_mono : StrictMono (fun k ↦ (seq k).val.2) :=
    strictMono_nat_of_lt_succ fun k ↦ lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
  have hy_inj : Function.Injective y := by
    intro a b hab
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hle : (seq (a + 1)).val.2 ≤ (seq b).val.2 := hM_mono.monotone (Nat.succ_le_of_lt hlt)
      exact hy_not b (hab ▸ stage_mono x₀ hle (hy_bound a))
    · have hle : (seq (b + 1)).val.2 ≤ (seq a).val.2 := hM_mono.monotone (Nat.succ_le_of_lt hgt)
      exact hy_not a (hab.symm ▸ stage_mono x₀ hle (hy_bound b))
  have hclosed : ∀ S : Set ℕ, IsClosed (y '' S) := by
    intro S
    rw [isClosed_iff]
    intro N
    have hfin : (embed x₀ N ⁻¹' (y '' S)).Finite := by
      refine ((Finset.range (N + 1)).finite_toSet.image y).preimage (embed_injective x₀ N).injOn
        |>.subset fun g hg ↦ ?_
      obtain ⟨k, _, hkeq⟩ := hg
      refine ⟨k, ?_, hkeq⟩
      rw [Finset.mem_coe, Finset.mem_range]
      by_contra hge
      have hNk : N ≤ (seq k).val.2 :=
        le_trans (show N ≤ k by omega) (hM_mono.id_le k)
      exact hy_not k (stage_mono x₀ hNk (hkeq ▸ mem_range_self g))
    exact hfin.isClosed
  let U : ℕ → Set (Space X x₀) := fun n ↦ (y '' {k | n ≤ k})ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ (hclosed _).isOpen_compl
  have hcov : K ⊆ ⋃ n, U n := by
    intro x _
    by_cases hx : ∃ k, y k = x
    · obtain ⟨k, rfl⟩ := hx
      refine mem_iUnion.mpr ⟨k + 1, fun ⟨j, hj, hjeq⟩ ↦ ?_⟩
      have hjk : j = k := hy_inj hjeq
      have hj' : k + 1 ≤ j := hj
      omega
    · refine mem_iUnion.mpr ⟨0, fun ⟨j, _, hjeq⟩ ↦ hx ⟨j, hjeq⟩⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo hcov
  let m := t.sup id + 1
  obtain ⟨n, hnt, hmn⟩ := mem_iUnion₂.mp (ht (hyK m))
  have hnm : n ≤ m := le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _)
  exact hmn ⟨m, hnm, rfl⟩

/-- `Space X x₀` is sequentially discrete whenever `X` is sequentially discrete. -/
theorem sequentiallyDiscrete {X : Type} [TopologicalSpace X] [T1Space X]
    [SequentiallyDiscreteSpace X] (x₀ : X) :
    SequentiallyDiscreteSpace (Space X x₀) := by
  constructor
  intro u a hu
  have hK : IsCompact (insert a (range u)) := hu.isCompact_insert_range
  obtain ⟨N, hN⟩ := compact_subset_stage hK
  have hcoord : ∀ i : Fin N, ∀ᶠ k in atTop, (u k).val i.val = a.val i.val := fun i ↦
    SequentiallyDiscreteSpace.eventually_eq_of_tendsto (fun k ↦ (u k).val i.val) (a.val i.val)
      ((continuous_coord x₀ i.val).continuousAt.tendsto.comp hu)
  have hall : ∀ᶠ k in atTop, ∀ i : Fin N, (u k).val i.val = a.val i.val :=
    eventually_all.mpr hcoord
  filter_upwards [hall] with k hk
  apply Space.ext; funext n
  by_cases hn : n < N
  · exact hk ⟨n, hn⟩
  · have huN : (u k).val n = x₀ :=
      mem_stage_iff.mp (hN (mem_insert_of_mem a (mem_range_self k))) n (not_lt.mp hn)
    have haN : a.val n = x₀ := mem_stage_iff.mp (hN (mem_insert a _)) n (not_lt.mp hn)
    rw [huN, haN]

/-- `Space X x₀` is separable whenever `X` is separable. -/
theorem separableSpace {X : Type} [TopologicalSpace X] [SeparableSpace X] (x₀ : X) :
    SeparableSpace (Space X x₀) := by
  have hD : ∀ N : ℕ, ∃ D : Set (Fin N → X), D.Countable ∧ Dense D :=
    fun N ↦ exists_countable_dense (Fin N → X)
  choose D hDc hDd using hD
  refine ⟨⟨⋃ N : ℕ, embed x₀ N '' D N, countable_iUnion fun N ↦ (hDc N).image _, fun f ↦ ?_⟩⟩
  obtain ⟨N, hN⟩ := f.eventually_eq
  obtain ⟨g, rfl⟩ := mem_stage_iff.mpr hN
  rw [mem_closure_iff]
  intro U hUo hgU
  have hpre : IsOpen (embed x₀ N ⁻¹' U) := isOpen_iff.mp hUo N
  obtain ⟨d, hdU, hdD⟩ := mem_closure_iff.mp (hDd N g) _ hpre hgU
  exact ⟨embed x₀ N d, hdU, mem_iUnion.mpr ⟨N, d, hdD, rfl⟩⟩

/-- `Space X x₀` is connected whenever `X` is connected. -/
theorem connectedSpace {X : Type} [TopologicalSpace X] [ConnectedSpace X] (x₀ : X) :
    ConnectedSpace (Space X x₀) := by
  have huniv : (univ : Set (Space X x₀)) = ⋃ N : ℕ, stage x₀ N := by
    ext f
    simp only [mem_univ, mem_iUnion, true_iff]
    obtain ⟨N, hN⟩ := f.eventually_eq
    exact ⟨N, mem_stage_iff.mpr hN⟩
  have hpre : PreconnectedSpace (Space X x₀) := ⟨by
    rw [huniv]
    refine isPreconnected_iUnion ⟨basePt x₀, mem_iInter.mpr fun N ↦
      mem_stage_iff.mpr fun _ _ ↦ rfl⟩ fun N ↦ ?_
    rw [stage, ← image_univ]
    exact isPreconnected_univ.image (embed x₀ N) (continuous_embed x₀ N).continuousOn⟩
  exact { toPreconnectedSpace := hpre, toNonempty := inferInstance }

private def splitFin {X : Type} [TopologicalSpace X] (n : ℕ) :
    (Fin (n + 1) → X) ≃ₜ (Fin n → X) × X where
  toFun g := (fun i ↦ g i.castSucc, g (Fin.last n))
  invFun p i := Fin.lastCases p.2 p.1 i
  left_inv g := funext fun i ↦ by refine Fin.lastCases ?_ ?_ i <;> simp
  right_inv p := by rcases p with ⟨a, b⟩; ext i <;> simp
  continuous_toFun := (continuous_pi fun _ ↦ continuous_apply _).prodMk (continuous_apply _)
  continuous_invFun := continuous_pi fun i ↦ by
    refine Fin.lastCases ?_ ?_ i
    · simpa only [Fin.lastCases_last] using continuous_snd
    · intro j
      simp only [Fin.lastCases_castSucc]
      exact (continuous_apply j).comp continuous_fst

private theorem open_connected_nhd {Y : Type*} [TopologicalSpace Y] [LocallyConnectedSpace Y]
    {y : Y} {U : Set Y} (hUo : IsOpen U) (hyU : y ∈ U) :
    ∃ W : Set Y, IsOpen W ∧ y ∈ W ∧ IsConnected W ∧ W ⊆ U := by
  refine ⟨connectedComponentIn U y, hUo.connectedComponentIn,
    mem_connectedComponentIn hyU,
    ⟨⟨y, mem_connectedComponentIn hyU⟩, isPreconnected_connectedComponentIn⟩,
    connectedComponentIn_subset U y⟩

private theorem locallyConnected_step {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [LocallyConnectedSpace X] {x₀ : X} {U₀ : Set (Space X x₀)} (hU₀o : IsOpen U₀)
    (n : ℕ) (W : Set (Fin n → X)) (hclW : closure W ⊆ embed x₀ n ⁻¹' U₀) :
    ∃ C : Set X, IsOpen C ∧ x₀ ∈ C ∧ IsConnected C ∧
      closure (splitFin n ⁻¹' (W ×ˢ C)) ⊆ embed x₀ (n + 1) ⁻¹' U₀ := by
  let O : Set ((Fin n → X) × X) := (splitFin n).symm ⁻¹' (embed x₀ (n + 1) ⁻¹' U₀)
  have hOo : IsOpen O := (isOpen_iff.mp hU₀o (n + 1)).preimage (splitFin n).symm.continuous
  have htube : closure W ×ˢ ({x₀} : Set X) ⊆ O := by
    rintro ⟨g, y⟩ ⟨hg, hy⟩
    have hy' : y = x₀ := mem_singleton_iff.mp hy
    rw [hy']
    have heq : embed x₀ (n + 1) ((splitFin n).symm (g, x₀)) = embed x₀ n g := by
      apply Space.ext; funext k
      by_cases hk : k < n
      · have hk1 : k < n + 1 := Nat.lt_succ_of_lt hk
        have hcast : (⟨k, hk1⟩ : Fin (n + 1)) = (⟨k, hk⟩ : Fin n).castSucc := rfl
        simp only [embed, hk, hk1, ↓reduceDIte]
        change Fin.lastCases x₀ g ⟨k, hk1⟩ = g ⟨k, hk⟩
        rw [hcast, Fin.lastCases_castSucc]
      · by_cases hk1 : k < n + 1
        · have hkn : k = n := by omega
          have hlast : (⟨k, hk1⟩ : Fin (n + 1)) = Fin.last n := Fin.ext hkn
          simp only [embed, hk, hk1, ↓reduceDIte]
          change Fin.lastCases x₀ g ⟨k, hk1⟩ = x₀
          rw [hlast, Fin.lastCases_last]
        · simp only [embed, hk, hk1, ↓reduceDIte]
    change embed x₀ (n + 1) ((splitFin n).symm (g, x₀)) ∈ U₀
    rw [heq]
    exact hclW hg
  obtain ⟨U1, V1, _, hV1o, hclWU1, hx0V1, hUVO⟩ :=
    generalized_tube_lemma isClosed_closure.isCompact isCompact_singleton hOo htube
  obtain ⟨K1, ⟨hK1n, hK1c⟩, hK1sub⟩ :=
    (closed_nhds_basis x₀).mem_iff.mp (hV1o.mem_nhds (hx0V1 rfl))
  obtain ⟨C, hCo, hx0C, hCconn, hCsub⟩ :=
    open_connected_nhd isOpen_interior (mem_interior_iff_mem_nhds.mpr hK1n)
  have hclC : closure C ⊆ V1 := (closure_minimal (hCsub.trans interior_subset) hK1c).trans hK1sub
  refine ⟨C, hCo, hx0C, hCconn, ?_⟩
  have hcl_pre : closure (splitFin n ⁻¹' (W ×ˢ C)) = splitFin n ⁻¹' (closure W ×ˢ closure C) := by
    rw [← (splitFin n).preimage_closure, closure_prod_eq]
  rw [hcl_pre]
  intro g hg
  have hmemO : splitFin n g ∈ O := hUVO ⟨hclWU1 hg.1, hclC hg.2⟩
  simpa [O] using hmemO

/-- `Space X x₀` is locally connected whenever `X` is compact Hausdorff and locally connected. -/
theorem locallyConnectedSpace {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [LocallyConnectedSpace X] (x₀ : X) :
    LocallyConnectedSpace (Space X x₀) := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro f U hU
  obtain ⟨U₀, hU₀U, hU₀o, hfU₀⟩ := mem_nhds_iff.mp hU
  obtain ⟨m, hm⟩ := f.eventually_eq
  obtain ⟨g₀, rfl⟩ := mem_stage_iff.mpr hm
  have hm_open : IsOpen (embed x₀ m ⁻¹' U₀) := isOpen_iff.mp hU₀o m
  obtain ⟨K₀, ⟨hK₀n, hK₀c⟩, hK₀sub⟩ := (closed_nhds_basis g₀).mem_iff.mp (hm_open.mem_nhds hfU₀)
  obtain ⟨W₀, hW₀o, hg₀W₀, hW₀conn, hW₀sub⟩ :=
    open_connected_nhd isOpen_interior (mem_interior_iff_mem_nhds.mpr hK₀n)
  have hclW₀ : closure W₀ ⊆ embed x₀ m ⁻¹' U₀ :=
    (closure_minimal (hW₀sub.trans interior_subset) hK₀c).trans hK₀sub
  let StageRec (k : ℕ) :=
    {W : Set (Fin (m + k) → X) // IsOpen W ∧ IsConnected W ∧ closure W ⊆ embed x₀ (m + k) ⁻¹' U₀}
  let s0 : StageRec 0 := ⟨W₀, hW₀o, hW₀conn, hclW₀⟩
  let next (k : ℕ) (s : StageRec k) :
      {t : StageRec (k + 1) // pad x₀ (Nat.le_succ (m + k)) ⁻¹' t.val = s.val} := by
    have h := locallyConnected_step hU₀o (m + k) s.val s.property.2.2
    let C := h.choose
    have hCo : IsOpen C := h.choose_spec.1
    have hx0C : x₀ ∈ C := h.choose_spec.2.1
    have hCconn : IsConnected C := h.choose_spec.2.2.1
    have hcl := h.choose_spec.2.2.2
    let W' : Set (Fin (m + k + 1) → X) := splitFin (m + k) ⁻¹' (s.val ×ˢ C)
    have hW'o : IsOpen W' := (s.property.1.prod hCo).preimage (splitFin (m + k)).continuous
    have hW'conn : IsConnected W' := by
      have : W' = (splitFin (m + k)).symm '' (s.val ×ˢ C) := by
        ext g
        exact ⟨fun hg ↦ ⟨splitFin (m + k) g, hg, (splitFin (m + k)).left_inv g⟩,
          fun ⟨p, hp, hpe⟩ ↦ hpe ▸ by simpa [W'] using hp⟩
      rw [this]
      exact (s.property.2.1.prod hCconn).image _ (splitFin (m + k)).symm.continuous.continuousOn
    refine ⟨⟨W', hW'o, hW'conn, hcl⟩, ?_⟩
    ext g
    simp only [W', mem_preimage, mem_prod]
    have hfst : (splitFin (m + k) (pad x₀ (Nat.le_succ (m + k)) g)).1 = g := by
      funext i; simp [splitFin, pad]
    have hsnd : (splitFin (m + k) (pad x₀ (Nat.le_succ (m + k)) g)).2 = x₀ := by
      simp [splitFin, pad]
    rw [hfst, hsnd]
    exact ⟨fun h1 ↦ h1.1, fun h1 ↦ ⟨h1, hx0C⟩⟩
  let seq : ∀ k : ℕ, StageRec k := Nat.rec s0 fun k prev ↦ (next k prev).val
  have hstep_img : ∀ k,
      embed x₀ (m + k) '' (seq k).val ⊆ embed x₀ (m + (k + 1)) '' (seq (k + 1)).val := by
    rintro k _ ⟨g, hg, rfl⟩
    have hmem : pad x₀ (Nat.le_succ (m + k)) g ∈ (seq (k + 1)).val := by
      change g ∈ pad x₀ (Nat.le_succ (m + k)) ⁻¹' (seq (k + 1)).val
      rw [(next k (seq k)).property]
      exact hg
    exact ⟨pad x₀ (Nat.le_succ (m + k)) g, hmem, embed_pad x₀ (Nat.le_succ (m + k)) g⟩
  have hmono_img : Monotone (fun k ↦ embed x₀ (m + k) '' (seq k).val) :=
    monotone_nat_of_le_succ hstep_img
  have hpre_eq : ∀ k,
      embed x₀ (m + k) ⁻¹' (⋃ j, embed x₀ (m + j) '' (seq j).val) = (seq k).val := by
    intro k
    ext g
    simp only [mem_preimage, mem_iUnion, mem_image]
    constructor
    · rintro ⟨j, h, hh, heq⟩
      by_cases hkj : k ≤ j
      · have hle : ∀ d : ℕ, pad x₀ (by omega : m + k ≤ m + (k + d)) ⁻¹' (seq (k + d)).val =
            (seq k).val := by
          intro d
          induction d with
          | zero =>
            ext u
            have hpad : pad x₀ (by omega : m + k ≤ m + (k + 0)) u = u := by
              funext i; simp [pad]
            simp [hpad]
          | succ d ih =>
            ext u
            have hcomp : pad x₀ (by omega : m + k ≤ m + (k + d + 1)) u =
                pad x₀ (Nat.le_succ (m + (k + d)))
                  (pad x₀ (by omega : m + k ≤ m + (k + d)) u) := by
              funext i
              by_cases h1 : i.val < m + k
              · have h2 : i.val < m + (k + d) := by omega
                simp [pad, h1, h2]
              · by_cases h2 : i.val < m + (k + d) <;> simp [pad, h1, h2]
            change pad x₀ (by omega : m + k ≤ m + (k + d + 1)) u ∈ (seq (k + d + 1)).val ↔ _
            rw [hcomp, ← mem_preimage (f := pad x₀ (Nat.le_succ (m + (k + d)))),
              (next (k + d) (seq (k + d))).property]
            exact Set.ext_iff.mp ih u
        obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hkj
        have hEq : h = pad x₀ (by omega : m + k ≤ m + (k + d)) g :=
          embed_injective x₀ (m + (k + d))
            (heq.trans (embed_pad x₀ (by omega : m + k ≤ m + (k + d)) g).symm)
        have : pad x₀ (by omega : m + k ≤ m + (k + d)) g ∈ (seq (k + d)).val := hEq ▸ hh
        exact (hle d) ▸ this
      · have hjk : j ≤ k := le_of_not_ge hkj
        obtain ⟨g', hg', heq'⟩ := hmono_img hjk ⟨h, hh, heq⟩
        exact embed_injective x₀ (m + k) heq' ▸ hg'
    · intro hg
      exact ⟨k, g, hg, rfl⟩
  let V : Set (Space X x₀) := ⋃ j, embed x₀ (m + j) '' (seq j).val
  have hVo : IsOpen V := by
    rw [isOpen_iff]
    intro N
    by_cases hNm : m ≤ N
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hNm
      rw [hpre_eq k]
      exact (seq k).property.1
    · have hle : N ≤ m := le_of_not_ge hNm
      have heq : embed x₀ N ⁻¹' V = pad x₀ hle ⁻¹' (embed x₀ m ⁻¹' V) := by
        ext g; simp [embed_pad]
      have h0 : embed x₀ m ⁻¹' V = (seq 0).val := hpre_eq 0
      rw [heq, h0]
      exact (seq 0).property.1.preimage (continuous_pad x₀ hle)
  have hfV : embed x₀ m g₀ ∈ V := mem_iUnion.mpr ⟨0, g₀, hg₀W₀, rfl⟩
  have hVU : V ⊆ U₀ := by
    rintro _ ⟨_, ⟨j, rfl⟩, g, hg, rfl⟩
    exact (seq j).property.2.2 (subset_closure hg)
  have hVconn : IsConnected V := by
    refine ⟨⟨embed x₀ m g₀, hfV⟩,
      isPreconnected_iUnion ⟨embed x₀ m g₀, mem_iInter.mpr fun j ↦
        hmono_img (Nat.zero_le j) ⟨g₀, hg₀W₀, rfl⟩⟩ fun j ↦ ?_⟩
    exact (seq j).property.2.1.isPreconnected.image _ (continuous_embed x₀ (m + j)).continuousOn
  exact ⟨V, hVo.mem_nhds hfV, hVconn.isPreconnected, hVU.trans hU₀U⟩

/-- Projection to coordinate `0` is continuous and open. -/
theorem isOpenMap_coord0 {X : Type} [TopologicalSpace X] (x₀ : X) :
    IsOpenMap (fun f : Space X x₀ ↦ f.val 0) := by
  intro U hUo
  have heq : (fun f : Space X x₀ ↦ f.val 0) '' U =
      ⋃ (N : ℕ), (fun g : Fin (N + 1) → X ↦ g 0) '' (embed x₀ (N + 1) ⁻¹' U) := by
    ext x
    simp only [mem_image, mem_iUnion, mem_preimage]
    constructor
    · rintro ⟨f, hfU, rfl⟩
      obtain ⟨N, hN⟩ := f.eventually_eq
      obtain ⟨g, rfl⟩ := stage_mono x₀ (Nat.le_succ N) (mem_stage_iff.mpr hN)
      exact ⟨N, g, hfU, by simp [embed]⟩
    · rintro ⟨N, g, hgU, rfl⟩
      exact ⟨embed x₀ (N + 1) g, hgU, by simp [embed]⟩
  rw [heq]
  refine isOpen_iUnion fun N ↦ (isOpenMap_eval (0 : Fin (N + 1))) _ (isOpen_iff.mp hUo (N + 1))

/-- If `Space X x₀` is locally connected then so is `X`. -/
theorem locallyConnected_of_colimit {X : Type} [TopologicalSpace X] (x₀ : X)
    (h : LocallyConnectedSpace (Space X x₀)) : LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_connected_subsets] at h ⊢
  intro x U hU
  let f : Space X x₀ := embed x₀ 1 (fun _ ↦ x)
  have hf0 : f.val 0 = x := by simp [f, embed]
  have hpre : (fun z : Space X x₀ ↦ z.val 0) ⁻¹' U ∈ 𝓝 f :=
    (continuous_coord x₀ 0).continuousAt (hf0.symm ▸ hU)
  obtain ⟨V, hVn, hVconn, hVU⟩ := h f _ hpre
  obtain ⟨W, hWV, hWo, hfW⟩ := mem_nhds_iff.mp hVn
  refine ⟨(fun z : Space X x₀ ↦ z.val 0) '' V,
    Filter.mem_of_superset ((isOpenMap_coord0 x₀ W hWo).mem_nhds ⟨f, hfW, hf0⟩) (image_mono hWV),
    hVconn.image _ (continuous_coord x₀ 0).continuousOn, ?_⟩
  rintro _ ⟨z, hzV, rfl⟩
  exact hVU hzV

/-- `Space X x₀` contains a copy of `βℕ` whenever `X` does. -/
theorem containsBetaNat {X : Type} [TopologicalSpace X] [T1Space X] (x₀ : X)
    (h : ContainsBetaNat X) : ContainsBetaNat (Space X x₀) := by
  obtain ⟨e, he⟩ := h
  exact ⟨(embed x₀ 1 ∘ fun x _ ↦ x) ∘ e,
    ((isClosedEmbedding_embed x₀ 1).isEmbedding.comp
      (Homeomorph.funUnique (Fin 1) X).symm.isEmbedding).comp he⟩

/-- Cardinality of `Space X x₀` equals `#X` when `X` is infinite. -/
theorem card_eq {X : Type} [Infinite X] (x₀ : X) : #(Space X x₀) = #X := by
  apply le_antisymm
  · let surj : (Σ N : ℕ, Fin N → X) → Space X x₀ := fun p ↦ embed x₀ p.1 p.2
    have hsurj : Function.Surjective surj := fun f ↦ by
      obtain ⟨N, hN⟩ := f.eventually_eq
      obtain ⟨g, hg⟩ := mem_stage_iff.mpr hN
      exact ⟨⟨N, g⟩, hg⟩
    refine (mk_le_of_surjective hsurj).trans ?_
    rw [mk_sigma]
    have hle : ∀ N : ℕ, #(Fin N → X) ≤ #X := fun N ↦ by
      rw [mk_pi, Cardinal.prod_const, mk_fin]
      simp only [lift_id]
      by_cases hN : N = 0
      · subst hN; simp [one_le_aleph0.trans (aleph0_le_mk X)]
      · exact power_nat_le (aleph0_le_mk X)
    exact (Cardinal.sum_le_sum _ _ hle).trans (by
      rw [Cardinal.sum_const, mk_nat]
      simp only [lift_id]
      exact mul_le_of_le (aleph0_le_mk X) (aleph0_le_mk X) le_rfl)
  · exact mk_le_of_injective (f := fun x ↦ embed x₀ 1 fun _ ↦ x) fun x₁ x₂ h ↦ by
      have := congrFun (congrArg Space.val h) 0
      simpa [embed] using this

end TopologyByExample.ColimitPower
