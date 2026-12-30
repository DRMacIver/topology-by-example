/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSymmetric
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Lines with common limits at their origins

Give each index its own real line. Nonempty open sets must contain a uniform neighbourhood
of zero in almost every line of each family converging to the original point. Uniformity
lets sequences meeting distinct lines converge even when they miss all the origins.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type}

/-- A family of real lines with a distinguished point in the indexing space. -/
structure OriginLines (x : X) where
  /-- The index of the line. -/
  idx : X
  /-- The ordinary coordinate on this line. -/
  val : ℝ

namespace OriginLines

variable {x : X}

/-- The line with index `a`. -/
def row (a : X) (t : ℝ) : OriginLines x := ⟨a, t⟩

/-- The origin of the line with index `a`. -/
def origin (a : X) : OriginLines x := row a 0

instance : Nontrivial (OriginLines x) := ⟨row x 0, row x 1, fun h ↦
  zero_ne_one (congrArg val h)⟩

/-- The indices in `A` at which `U` fails to include the entire copy of `V`. -/
def misses (A : Set X) (V : Set ℝ) (U : Set (OriginLines x)) : Set X :=
  {a ∈ A | ¬ V ⊆ row a ⁻¹' U}

variable [TopologicalSpace X]

instance : TopologicalSpace (OriginLines x) where
  IsOpen U := (∀ a, IsOpen (row a ⁻¹' U)) ∧
    (U.Nonempty → ∀ A, Converges x A → ∃ V ∈ 𝓝 (0 : ℝ), (misses A V U).Finite)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ _ ↦ ⟨univ, univ_mem, finite_empty.subset
    fun _ h ↦ (h.2 (subset_univ _)).elim⟩⟩
  isOpen_inter U W hu hw := by
    refine ⟨fun a ↦ (hu.1 a).inter (hw.1 a), fun hn A ha ↦ ?_⟩
    obtain ⟨V, hv, hf⟩ := hu.2 (hn.mono inter_subset_left) A ha
    obtain ⟨T, ht, hg⟩ := hw.2 (hn.mono inter_subset_right) A ha
    refine ⟨V ∩ T, inter_mem hv ht, (hf.union hg).subset fun a h ↦ ?_⟩
    by_cases h' : V ⊆ row a ⁻¹' U
    · exact Or.inr ⟨h.1, fun h'' ↦ h.2 (inter_subset_inter h' h'')⟩
    exact Or.inl ⟨h.1, h'⟩
  isOpen_sUnion S hs := by
    constructor
    · intro a
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1 a
    rintro ⟨p, U, hu, hp⟩ A ha
    obtain ⟨V, hv, hf⟩ := (hs U hu).2 ⟨_, hp⟩ A ha
    exact ⟨V, hv, hf.subset fun _ h ↦ ⟨h.1, fun h' ↦
      h.2 (h'.trans (preimage_mono (subset_sUnion_of_mem hu)))⟩⟩

/-- The open-set test for the family of lines. -/
theorem isOpen_iff {U : Set (OriginLines x)} :
    IsOpen U ↔ (∀ a, IsOpen (row a ⁻¹' U)) ∧
      (U.Nonempty → ∀ A, Converges x A → ∃ V ∈ 𝓝 (0 : ℝ), (misses A V U).Finite) :=
  Iff.rfl

/-- Restricting the ordinary coordinate on just one line gives an open set. -/
theorem isOpen_restrict (a : X) {W : Set ℝ} (hw : IsOpen W) :
    IsOpen {p : OriginLines x | p.idx = a → p.val ∈ W} := by
  refine ⟨fun b ↦ ?_, fun _ A _ ↦ ⟨univ, univ_mem, (finite_singleton a).subset ?_⟩⟩
  · by_cases h : b = a <;> simp [row, h, hw]
  exact fun b h ↦ by_contra fun h' ↦ h.2 fun _ _ he ↦ (h' he).elim

/-- Each real line is a closed subspace with its usual topology. -/
theorem embedding_row (a : X) : IsClosedEmbedding (row a : ℝ → OriginLines x) := by
  refine ⟨⟨⟨TopologicalSpace.ext_iff.mpr fun W ↦ ?_⟩, fun _ _ h ↦ congrArg val h⟩, ?_⟩
  · change IsOpen W ↔ ∃ U : Set (OriginLines x), IsOpen U ∧ row a ⁻¹' U = W
    refine ⟨fun hw ↦ ⟨_, isOpen_restrict a hw, by simp [row]⟩, ?_⟩
    rintro ⟨U, hu, rfl⟩
    exact hu.1 a
  rw [← isOpen_compl_iff]
  convert isOpen_restrict (x := x) a isOpen_empty using 1
  ext ⟨b, s⟩
  simp [row, eq_comm]

/-- Include the whole line at every index of a neighbourhood of the original point. -/
theorem isOpen_lines {D : Set X} (hd : D ∈ 𝓝 x) :
    IsOpen ((idx : OriginLines x → X) ⁻¹' D) := by
  refine ⟨fun a ↦ ?_, fun _ A ha ↦ ⟨univ, univ_mem, (ha _ hd).subset ?_⟩⟩
  · by_cases h : a ∈ D <;> simp [row, preimage, h]
  exact fun _ h ↦ ⟨h.1, fun h' ↦ h.2 fun _ _ ↦ h'⟩

/-- Include a common interval around zero and the entire line at a given index. -/
theorem isOpen_tube (a : X) {V : Set ℝ} (hv : IsOpen V) (h0 : (0 : ℝ) ∈ V) :
    IsOpen {p : OriginLines x | p.idx = a ∨ p.val ∈ V} := by
  refine ⟨fun b ↦ ?_, fun _ A _ ↦ ⟨V, hv.mem_nhds h0, finite_empty.subset ?_⟩⟩
  · by_cases h : b = a <;> simp [row, h, hv]
  exact fun _ h ↦ (h.2 fun _ ht ↦ Or.inr ht).elim

/-- Sets converging to the original point index sets of origins converging everywhere. -/
theorem converges_origin {A : Set X} (ha : Converges x A) (p : OriginLines x) :
    Converges p (origin '' A) := by
  intro U hu
  obtain ⟨W, hw, ho, hp⟩ := mem_nhds_iff.mp hu
  obtain ⟨V, hv, hf⟩ := ho.2 ⟨_, hp⟩ A ha
  refine (hf.image origin).subset ?_
  rintro _ ⟨⟨a, hm, rfl⟩, hn⟩
  exact ⟨a, ⟨hm, fun h ↦ hn (hw (h (mem_of_mem_nhds hv)))⟩, rfl⟩

/-- Projection to the indices of the lines sends converging sets back to sets
converging to the original point. -/
theorem converges_idx {p : OriginLines x} {S : Set (OriginLines x)} (h : Converges p S) :
    Converges x (idx '' S) := by
  intro U hu
  have ho := isOpen_lines (x := x) (mem_of_superset hu (subset_insert p.idx _))
  refine (((h _ (ho.mem_nhds (mem_insert p.idx _))).image idx).insert p.idx).subset ?_
  rintro _ ⟨⟨q, hq, rfl⟩, hn⟩
  by_cases he : q.idx = p.idx
  · exact Or.inl he
  exact Or.inr ⟨q, ⟨hq, fun hm ↦ hm.elim he hn⟩, rfl⟩

variable [Countable X]

/-- The countably many real bases together form a network. -/
theorem countableNetwork : CountableNetwork (OriginLines x) := by
  refine ⟨⋃ a, Set.image (row a) '' countableBasis ℝ,
    countable_iUnion fun _ ↦ (countable_countableBasis ℝ).image _, ?_⟩
  rintro ⟨a, r⟩ U ho hx
  obtain ⟨V, hv, hr, hV⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hx (ho.1 a)
  exact ⟨_, mem_iUnion.mpr ⟨a, mem_image_of_mem _ hv⟩,
    mem_image_of_mem (row a) hr, image_subset_iff.mpr hV⟩

/-- A countable union of σ-compact lines. -/
theorem sigmaCompact : SigmaCompactSpace (OriginLines x) := by
  have h : (⋃ a, range (row a : ℝ → OriginLines x)) = univ :=
    eq_univ_of_forall fun p ↦ mem_iUnion.mpr ⟨p.idx, mem_range_self p.val⟩
  rw [← isSigmaCompact_univ_iff, ← h]
  exact isSigmaCompact_iUnion _ fun a ↦ isSigmaCompact_range (embedding_row a).continuous

/-- A closure point on its own line is a sequential limit by metrizability. Otherwise,
one label provides points in arbitrarily small intervals on infinitely many lines. -/
theorem frechet : FrechetUrysohnSpace (OriginLines x) := by
  constructor
  rintro S ⟨a, r⟩ hs
  by_cases h : r ∈ closure (row a ⁻¹' S)
  · obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp h
    exact ⟨_, hu, ((embedding_row a).continuous.tendsto r).comp ht⟩
  let U := {p : OriginLines x | p.val ∉ closure (row p.idx ⁻¹' S)}
  have hex : ∃ A, Converges x A ∧
      ∀ V ∈ 𝓝 (0 : ℝ), {b ∈ A | (V ∩ row b ⁻¹' S).Nonempty}.Infinite := by
    by_contra! hf
    have ho : IsOpen U := by
      refine ⟨fun b ↦ (show IsOpen (closure (row b ⁻¹' S))ᶜ from isClosed_closure.isOpen_compl),
        fun _ A ha ↦ ?_⟩
      obtain ⟨V, hv, hf'⟩ := hf A ha
      obtain ⟨W, hw, ho', hw0⟩ := mem_nhds_iff.mp hv
      refine ⟨W, ho'.mem_nhds hw0, hf'.subset fun b hb ↦ ⟨hb.1, ?_⟩⟩
      obtain ⟨t, ht, ht'⟩ := not_subset.mp hb.2
      exact (mem_closure_iff.mp (show t ∈ closure (row b ⁻¹' S) from
        not_not.mp ht') W ho' ht).mono (inter_subset_inter_left _ hw)
    obtain ⟨p, hp, hp'⟩ := mem_closure_iff.mp hs U ho h
    exact hp (subset_closure hp')
  obtain ⟨A, ha, hi⟩ := hex
  obtain ⟨i, hi'⟩ := Countable.exists_injective_nat X
  obtain ⟨V, hv⟩ := (𝓝 (0 : ℝ)).exists_antitone_basis
  have pick (n : ℕ) : ∃ p ∈ S, p.idx ∈ A ∧ n ≤ i p.idx ∧ p.val ∈ V n := by
    obtain ⟨b, ⟨hb, t, ht, ht'⟩, hn⟩ := (hi _ (hv.mem n)).exists_notMem_finite
      ((finite_Iio n).preimage hi'.injOn)
    exact ⟨row b t, ht', hb, le_of_not_gt hn, ht⟩
  choose u hu hA hI ht using pick
  refine ⟨u, hu, tendsto_def.mpr fun W hw ↦ ?_⟩
  obtain ⟨T, hw', ho, hr⟩ := mem_nhds_iff.mp hw
  obtain ⟨B, hb, hf⟩ := ho.2 ⟨_, hr⟩ A ha
  obtain ⟨m, hm⟩ := (hf.image i).bddAbove
  obtain ⟨l, hl⟩ := hv.mem_iff.mp hb
  filter_upwards [eventually_gt_atTop m, eventually_ge_atTop l] with n hmn hln
  have hsub : B ⊆ row (u n).idx ⁻¹' T := by
    by_contra hn
    exact (hmn.trans_le (hI n)).not_ge (hm (mem_image_of_mem _ ⟨hA n, hn⟩))
  exact hw' (hsub (hl (hv.antitone hln (ht n))))

/-- A label at a point determines edges to small intervals on the lines it indexes. -/
private def edge (L : ℝ → Set X) (i : X → ℕ) (V : ℕ → Set ℝ)
    (n : ℕ) (p q : OriginLines x) : Prop :=
  q.idx ∈ L p.val ∧ n ≤ i q.idx ∧ q.val ∈ V n

/-- Add the reverse edges and ordinary balls on individual lines. -/
private def balls (L : ℝ → Set X) (i : X → ℕ) (V : ℕ → Set ℝ) (B : ℕ → ℝ → Set ℝ)
    (n : ℕ) (p : OriginLines x) : Set (OriginLines x) :=
  {q | (p.idx = q.idx ∧ q.val ∈ B n p.val) ∨ edge L i V n p q ∨ edge L i V n q p}

/-- Every label occurs densely on every line. The reverse edges at any given
point all disappear after finitely many steps. -/
theorem symmetrizable : Develop.Symmetrizable (OriginLines x) := by
  obtain ⟨L, hc, hL⟩ := LimitLine.labels x
  obtain ⟨i, hi⟩ := Countable.exists_injective_nat X
  obtain ⟨V, hv⟩ := (𝓝 (0 : ℝ)).exists_antitone_basis
  have : Develop.Developable ℝ := Develop.metric
  have : Develop.Semi ℝ := Develop.semi
  obtain ⟨B, hr, hs, ha, hd, ho⟩ := (Develop.symm (X := ℝ)).out
  refine ⟨balls L i V B, fun n p ↦ Or.inl ⟨rfl, hr n p.val⟩, ?_, ?_, ?_, ?_⟩
  · rintro n p q (h | h | h)
    · exact Or.inl ⟨h.1.symm, hs n _ _ h.2⟩
    · exact Or.inr (Or.inr h)
    · exact Or.inr (Or.inl h)
  · rintro p m n h q (h' | h' | h')
    · exact Or.inl ⟨h'.1, ha _ h h'.2⟩
    · exact Or.inr (Or.inl ⟨h'.1, h.trans h'.2.1, hv.antitone h h'.2.2⟩)
    · exact Or.inr (Or.inr ⟨h'.1, h.trans h'.2.1, hv.antitone h h'.2.2⟩)
  · rintro ⟨a, r⟩ ⟨b, t⟩ h
    have h' (n : ℕ) : a = b ∧ t ∈ B n r := by
      let N := max n (max (i a + 1) (i b + 1))
      rcases h N with h₁ | h₂ | h₃
      · exact ⟨h₁.1, ha r (le_max_left _ _) h₁.2⟩
      · exact (Nat.not_succ_le_self _ ((le_max_of_le_right (le_max_right _ _)).trans h₂.2.1)).elim
      · exact (Nat.not_succ_le_self _ ((le_max_of_le_right (le_max_left _ _)).trans h₃.2.1)).elim
    exact congrArg₂ mk (h' 0).1 (hd r t fun n ↦ (h' n).2)
  intro U
  constructor
  · intro h p hp
    obtain ⟨n, hn⟩ := (ho _).mp (h.1 p.idx) p.val hp
    obtain ⟨W, hw, hf⟩ := h.2 ⟨_, hp⟩ _ (hc p.val)
    obtain ⟨m, hm⟩ := (hf.image i).bddAbove
    obtain ⟨k, hk⟩ := hv.mem_iff.mp hw
    let N := max (max n k) (max (m + 1) (i p.idx + 1))
    refine ⟨N, ?_⟩
    rintro q (h₁ | h₂ | h₃)
    · have hq : row p.idx q.val ∈ U := hn (ha _ (le_max_of_le_left (le_max_left _ _)) h₁.2)
      rwa [h₁.1] at hq
    · have hsub : W ⊆ row q.idx ⁻¹' U := by
        by_contra hf'
        have he : m + 1 ≤ i q.idx := (le_max_of_le_right (le_max_left _ _)).trans h₂.2.1
        exact (Nat.not_succ_le_self m) (he.trans (hm (mem_image_of_mem _ ⟨h₂.1, hf'⟩)))
      exact hsub (hk (hv.antitone (le_max_of_le_left (le_max_right _ _)) h₂.2.2))
    · exact (Nat.not_succ_le_self _ ((le_max_of_le_right (le_max_right _ _)).trans h₃.2.1)).elim
  intro h
  have hopen (a : X) : IsOpen (row a ⁻¹' U) := by
    refine (ho _).mpr fun r hr' ↦ ?_
    obtain ⟨n, hn⟩ := h _ hr'
    exact ⟨n, fun t ht ↦ hn (show row a t ∈ balls L i V B n (row a r : OriginLines x)
      from Or.inl ⟨rfl, ht⟩)⟩
  refine ⟨hopen, ?_⟩
  rintro ⟨⟨a, r⟩, hr'⟩ A hA
  obtain ⟨s, hs', he⟩ := (hL A hA).inter_open_nonempty _ (hopen a) ⟨r, hr'⟩
  obtain ⟨n, hn⟩ := h _ hs'
  refine ⟨V n, hv.mem n, ((finite_Iio n).preimage hi.injOn).subset fun b hb ↦ ?_⟩
  change i b < n
  refine lt_of_not_ge fun hge ↦ hb.2 fun t ht ↦ ?_
  exact hn (show row b t ∈ balls L i V B n (row a s : OriginLines x) from
    Or.inr (Or.inl ⟨(show L s = A from he).symm ▸ hb.1, hge, ht⟩))

end OriginLines

end TopologyByExample.Alpha
