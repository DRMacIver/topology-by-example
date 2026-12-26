/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.OrdinalCube
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.SmallInd

/-!
# A lower bound for the small inductive dimension

We colour the elements of a well-order by their cofinalities, using a colouring of the cardinals by
the points of a second countable regular space `Q` with good cardinals of all colours. If the limit
point at the level `l` has small inductive dimension at most `m` in the space over the well-order,
and the cofinality of `l` is `(m + 1)`-good, then `Q` has small inductive dimension at most `m` at
the colour of `l`.

The proof is by induction, for a closed subset `F` of the space and a closed subset `B` of `Q` such
that `F` contains the limit points of colours in `B` at all levels below `l` at which countably many
given sets are unbounded. If `G` is a relatively open subset of `F`, let `K` and `L` be the sets of
the points of `Q` at which `G` and `F \ G` accumulate below the level `l`. They cover `B`, and the
limit points of colours in `B ∩ K ∩ L` at suitable levels belong to the boundary of `G`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.OrdinalCube

open QagtPartQ2 Solutions.TbeOp1242 Plank Cardinal

variable {I : Type} [LinearOrder I] {Q : Type} [TopologicalSpace Q] {d : ℕ → Q} {c : I → Q}

/-- The dimension bound for a space is the bound at every point. -/
theorem smallInductiveDimLe_iff_at {X : Type} [TopologicalSpace X] : ∀ m : ℕ,
    SmallInductiveDimLe m X ↔ ∀ x : X, SmallIndAtLe m X x
  | 0 => Iff.rfl
  | _ + 1 => Iff.rfl

/-- The levels below which the part of `A` over `O` is considered. -/
def levels (A : Set (Plank I d c)) (O : Set Q) : Set I := {i | ∃ x ∈ A, ht x = i ∧ snd x ∈ O}

/-- The points of `Q` at which the set `A` accumulates below the level `l`. -/
def Cluster (A : Set (Plank I d c)) (l : I) : Set Q :=
  {q | ∀ O : Set Q, IsOpen O → q ∈ O → Unb (levels A O) l}

theorem isClosed_cluster (A : Set (Plank I d c)) (l : I) : IsClosed (Cluster A l) := by
  refine ⟨isOpen_iff_mem_nhds.2 fun q hq ↦ ?_⟩
  simp only [Cluster, mem_compl_iff, mem_ofPred_eq, not_forall] at hq
  obtain ⟨O, hO, hqO, h⟩ := hq
  exact Filter.mem_of_superset (hO.mem_nhds hqO) fun q' hq' h' ↦ h (h' O hO hq')

theorem cluster_subset_closure {A : Set (Plank I d c)} {l : I} (hl : ∃ j, j < l) {O : Set Q}
    (hA : ∀ x ∈ A, snd x ∈ O) : Cluster A l ⊆ closure O := by
  intro q hq
  refine mem_closure_iff.2 fun U hU hqU ↦ ?_
  obtain ⟨j, hj⟩ := hl
  obtain ⟨_, ⟨x, hx, -, hxU⟩, -⟩ := hq U hU hqU j hj
  exact ⟨_, hxU, hA x hx⟩

/-- A limit point belongs to the closure of a set which accumulates at it. -/
theorem lim_mem_closure {A : Set (Plank I d c)} {a : I} (ha : ∃ j, j < a) (h : c a ∈ Cluster A a) :
    lim a ∈ closure A := by
  refine mem_closure_iff.2 fun W hW haW ↦ ?_
  obtain ⟨j, hj⟩ := ha
  obtain ⟨b, hb, O, hO, hcO, hOW⟩ := hW a haW j hj
  obtain ⟨_, ⟨x, hx, rfl, hxO⟩, hbx, hxa⟩ := h O hO hcO b hb
  exact ⟨x, hOW x hbx hxa hxO, hx⟩

variable [SecondCountableTopology Q]

/-- Countably many sets of levels which control the accumulation points of `A`. -/
def tasks (A : Set (Plank I d c)) (l : I) : Set (Set I) :=
  {S | S ∈ levels A '' TopologicalSpace.countableBasis Q ∧ Unb S l}

theorem countable_tasks (A : Set (Plank I d c)) (l : I) : (tasks A l).Countable :=
  ((TopologicalSpace.countable_countableBasis Q).image _).mono fun _ h ↦ h.1

theorem cluster_of_tasks {A : Set (Plank I d c)} {l a : I} (h : ∀ S ∈ tasks A l, Unb S a) :
    Cluster A l ⊆ Cluster A a := by
  intro q hq O hO hqO
  obtain ⟨V, hV, hqV, hVO⟩ :=
    (TopologicalSpace.isBasis_countableBasis Q).exists_subset_of_mem_open hqO hO
  have hVo := TopologicalSpace.isOpen_of_mem_countableBasis hV
  refine (h _ ⟨mem_image_of_mem _ hV, hq V hVo hqV⟩).mono ?_
  rintro i ⟨x, hx, hi, hxV⟩
  exact ⟨x, hx, hi, hVO hxV⟩

variable [WellFoundedLT I] {col : Cardinal.{0} → Q}

omit [TopologicalSpace Q] [SecondCountableTopology Q] in
theorem Good.aleph0_lt {m : ℕ} {μ : Cardinal.{0}} (q : Q) (h : Good col (m + 1) μ) : ℵ₀ < μ := by
  obtain ⟨ν, hν, hνμ, -⟩ := h q
  exact hν.aleph0_le.trans_lt hνμ

omit [WellFoundedLT I] in
theorem exists_lt_of_cf {a : I} (h : ℵ₀ ≤ cf a) : ∃ j, j < a := by
  by_contra! hn
  have : IsEmpty (Iio a) := ⟨fun x ↦ (hn x.val).not_gt x.property⟩
  rw [cf, Order.cof_eq_zero] at h
  exact (aleph0_pos.trans_le h).ne rfl

/-- The common part of the induction. -/
theorem boundary_step {m : ℕ} {F : Set (Plank I d fun i ↦ col (cf i))}
    (hF : IsClosed F) {B : Set Q} (hB : IsClosed B) {𝒯 : Set (Set I)} (h𝒯 : 𝒯.Countable) {l : I}
    (hT : ∀ S ∈ 𝒯, Unb S l) (hg : Good col (m + 1) (cf l))
    (hFB : ∀ a < l, ℵ₀ ≤ cf a → (∀ S ∈ 𝒯, Unb S a) → col (cf a) ∈ B → lim a ∈ F)
    {G : Set F} (hG : IsOpen G) (hlF : lim l ∈ F) (hlG : (⟨lim l, hlF⟩ : F) ∈ G) {O O' : Set Q}
    (hGO : ∀ x ∈ G, snd x.val ∈ O') (hO' : closure O' ⊆ O) (hlB : col (cf l) ∈ B) :
    ∃ (B' : Set Q) (𝒯' : Set (Set I)), IsClosed B' ∧ 𝒯'.Countable ∧
      (∀ a < l, ℵ₀ ≤ cf a → (∀ S ∈ 𝒯', Unb S a) → col (cf a) ∈ B' →
        lim a ∈ ((↑) '' frontier G : Set (Plank I d fun i ↦ col (cf i)))) ∧
      (∀ s ∈ B', ∃ a < l, ℵ₀ ≤ cf a ∧ Good col m (cf a) ∧ col (cf a) = s ∧
        ∀ S ∈ 𝒯', Unb S a) ∧
      ∃ W : Set B, IsOpen W ∧ (⟨col (cf l), hlB⟩ : B) ∈ W ∧ W ⊆ (↑) ⁻¹' O ∧
        (↑) '' frontier W ⊆ B' := by
  have hω := hg.aleph0_lt (col (cf l))
  have hl := exists_lt_of_cf hω.le
  have he := hF.isClosedEmbedding_subtypeVal
  let G₁ : Set (Plank I d fun i ↦ col (cf i)) := (↑) '' G
  let H₁ : Set (Plank I d fun i ↦ col (cf i)) := (↑) '' Gᶜ
  have hH₁ : IsClosed H₁ := he.isClosedMap _ hG.isClosed_compl
  have hGH : ∀ x ∈ F, x ∈ G₁ ∨ x ∈ H₁ := fun x hx ↦ by
    by_cases h : (⟨x, hx⟩ : F) ∈ G
    · exact Or.inl ⟨_, h, rfl⟩
    · exact Or.inr ⟨_, h, rfl⟩
  have hfr : closure G₁ ∩ H₁ = (↑) '' frontier G := by
    rw [frontier, hG.interior_eq, sdiff_eq, image_inter Subtype.val_injective, he.closure_image_eq]
  -- the points at which `G` or its complement accumulates cover `B`
  have hcov : B ⊆ Cluster G₁ l ∪ Cluster H₁ l := by
    intro s hs
    by_contra hn
    simp only [mem_union, not_or, Cluster, mem_ofPred_eq, not_forall] at hn
    obtain ⟨⟨O₁, hO₁, hsO₁, h₁⟩, O₂, hO₂, hsO₂, h₂⟩ := hn
    simp only [Unb, not_forall] at h₁ h₂
    obtain ⟨b₁, hb₁, h₁⟩ := h₁
    obtain ⟨b₂, hb₂, h₂⟩ := h₂
    obtain ⟨ν, hν, hνl, hcol, -⟩ := hg s
    obtain ⟨a, hal, hcf, ha⟩ := exists_limit (𝒯 := insert (Ioi (max b₁ b₂)) 𝒯) (h𝒯.insert _) (by
      rintro S (rfl | hS)
      · intro b hb
        obtain ⟨x, hx, hxl⟩ := exists_lt_of_aleph0_le hω.le (max_lt hb (max_lt hb₁ hb₂))
        exact ⟨x, (le_max_right _ _).trans_lt hx, (le_max_left _ _).trans_lt hx, hxl⟩
      · exact hT S hS) hν hνl
    have hcfa : ℵ₀ ≤ cf a := hcf ▸ hν.aleph0_le
    obtain ⟨j, hj⟩ := exists_lt_of_cf hcfa
    obtain ⟨x, hx, -, hxa⟩ := ha _ (mem_insert _ _) j hj
    have hba : max b₁ b₂ < a := lt_trans hx hxa
    have hsa : col (cf a) = s := by rw [hcf, hcol]
    have hpF := hFB a hal hcfa (fun S hS ↦ ha S (mem_insert_of_mem _ hS)) (hsa ▸ hs)
    have hs₁ : snd (lim a : Plank I d fun i ↦ col (cf i)) ∈ O₁ := by rwa [snd_lim, hsa]
    have hs₂ : snd (lim a : Plank I d fun i ↦ col (cf i)) ∈ O₂ := by rwa [snd_lim, hsa]
    rcases hGH _ hpF with h | h
    · exact h₁ ⟨a, ⟨_, h, rfl, hs₁⟩, (le_max_left _ _).trans_lt hba, hal⟩
    · exact h₂ ⟨a, ⟨_, h, rfl, hs₂⟩, (le_max_right _ _).trans_lt hba, hal⟩
  have hnot : col (cf l) ∉ Cluster H₁ l := by
    intro h
    obtain ⟨j, hj⟩ := hl
    have hmem : lim l ∈ H₁ᶜ := by
      rintro ⟨x, hx, hxl⟩
      exact hx ((Subtype.ext hxl : x = ⟨lim l, hlF⟩) ▸ hlG)
    obtain ⟨b, hb, O₁, hO₁, hcO₁, hO₁H⟩ := hH₁.isOpen_compl l hmem j hj
    obtain ⟨_, ⟨x, hx, rfl, hxO⟩, hbx, hxl⟩ := h O₁ hO₁ hcO₁ b hb
    exact hO₁H x hbx hxl hxO hx
  have hclG := isClosed_cluster G₁ l
  have hclH := isClosed_cluster H₁ l
  refine ⟨B ∩ (Cluster G₁ l ∩ Cluster H₁ l), 𝒯 ∪ (tasks G₁ l ∪ tasks H₁ l),
    hB.inter (hclG.inter hclH), h𝒯.union ((countable_tasks _ _).union (countable_tasks _ _)),
    fun a hal hcfa ha hcB ↦ ?_, fun s hs ↦ ?_, ((↑) : B → Q) ⁻¹' (Cluster H₁ l)ᶜ,
    hclH.isOpen_compl.preimage continuous_subtypeVal, hnot, fun s hs ↦ ?_, ?_⟩
  · have haj := exists_lt_of_cf hcfa
    rw [← hfr]
    refine ⟨lim_mem_closure haj (cluster_of_tasks (fun S hS ↦ ha S (Or.inr (Or.inl hS))) hcB.2.1),
      ?_⟩
    rw [← hH₁.closure_eq]
    exact lim_mem_closure haj (cluster_of_tasks (fun S hS ↦ ha S (Or.inr (Or.inr hS))) hcB.2.2)
  · obtain ⟨ν, hν, hνl, hcol, hgν⟩ := hg s
    obtain ⟨a, hal, hcf, ha⟩ := exists_limit
      (h𝒯.union ((countable_tasks G₁ l).union (countable_tasks H₁ l))) (by
        rintro S (hS | hS | hS)
        · exact hT S hS
        · exact hS.2
        · exact hS.2) hν hνl
    exact ⟨a, hal, hcf ▸ hν.aleph0_le, hcf ▸ hgν, by rw [hcf, hcol], ha⟩
  · refine hO' (cluster_subset_closure hl ?_ ((hcov s.property).resolve_right hs))
    rintro _ ⟨x, hx, rfl⟩
    exact hGO x hx
  · rintro _ ⟨s, ⟨hs, hs'⟩, rfl⟩
    refine ⟨s.property, ?_, ?_⟩
    · have hsub : ((↑) ⁻¹' (Cluster H₁ l)ᶜ : Set B) ⊆ (↑) ⁻¹' Cluster G₁ l := fun s hs ↦
        (hcov s.property).resolve_right hs
      exact closure_minimal hsub (hclG.preimage continuous_subtypeVal) hs
    · rw [(hclH.isOpen_compl.preimage continuous_subtypeVal).interior_eq] at hs'
      exact not_not.1 hs'

/-- The dimension of the space at a limit point of a good level bounds the dimension of `Q` at the
colour of this level. -/
theorem smallIndAtLe_of_good [RegularSpace Q] {m : ℕ} :
    ∀ {F : Set (Plank I d fun i ↦ col (cf i))}, IsClosed F → ∀ {B : Set Q}, IsClosed B →
      ∀ {𝒯 : Set (Set I)}, 𝒯.Countable → ∀ {l : I}, (∀ S ∈ 𝒯, Unb S l) →
      Good col (m + 1) (cf l) →
      (∀ a < l, ℵ₀ ≤ cf a → (∀ S ∈ 𝒯, Unb S a) → col (cf a) ∈ B → lim a ∈ F) →
      ∀ (hlF : lim l ∈ F) (hlB : col (cf l) ∈ B), SmallIndAtLe m F ⟨lim l, hlF⟩ →
        SmallIndAtLe m B ⟨col (cf l), hlB⟩ := by
  have hreg : ∀ (O : Set Q) (q : Q), IsOpen O → q ∈ O →
      ∃ O', IsOpen O' ∧ q ∈ O' ∧ closure O' ⊆ O := by
    intro O q hO hq
    obtain ⟨N, hN, hNc, hNO⟩ := exists_mem_nhds_isClosed_subset (hO.mem_nhds hq)
    exact ⟨interior N, isOpen_interior, mem_interior_iff_mem_nhds.2 hN,
      (closure_minimal interior_subset hNc).trans hNO⟩
  induction m with
  | zero =>
    intro F hF B hB 𝒯 h𝒯 l hT hg hFB hlF hlB h U hU hlU
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hU
    obtain ⟨O', hO'o, hlO', hO'⟩ := hreg O _ hO hlU
    obtain ⟨G, hG, hlG, hGO, hfr⟩ := h {x : F | snd x.val ∈ O'}
      (hO'o.preimage (Plank.continuous_snd.comp continuous_subtypeVal)) hlO'
    obtain ⟨B', 𝒯', -, -, h1, h2, W, hW, hlW, hWO, hWB⟩ := boundary_step hF hB h𝒯 hT hg hFB hG hlF
      hlG (O := O) hGO hO' hlB
    refine ⟨W, hW, hlW, hWO, image_eq_empty.1 (subset_empty_iff.1 (hWB.trans ?_))⟩
    rintro s hs
    obtain ⟨a, hal, hcf, -, rfl, ha⟩ := h2 s hs
    simpa [hfr] using h1 a hal hcf ha hs
  | succ m ih =>
    intro F hF B hB 𝒯 h𝒯 l hT hg hFB hlF hlB h U hU hlU
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hU
    obtain ⟨O', hO'o, hlO', hO'⟩ := hreg O _ hO hlU
    obtain ⟨G, hG, hlG, hGO, hfr⟩ := h {x : F | snd x.val ∈ O'}
      (hO'o.preimage (Plank.continuous_snd.comp continuous_subtypeVal)) hlO'
    obtain ⟨B', 𝒯', hB', h𝒯', h1, h2, W, hW, hlW, hWO, hWB⟩ := boundary_step hF hB h𝒯 hT hg hFB hG
      hlF hlG (O := O) hGO hO' hlB
    refine ⟨W, hW, hlW, hWO, (smallInductiveDimLe_subspace_iff _ _).2 (SmallInd.mono_set hWB ?_)⟩
    refine (smallInductiveDimLe_iff_at m).2 fun ⟨s, hs⟩ ↦ ?_
    obtain ⟨a, hal, hcf, hga, rfl, ha⟩ := h2 s hs
    have hF' : IsClosed ((↑) '' frontier G : Set (Plank I d fun i ↦ col (cf i))) :=
      hF.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_frontier
    refine ih hF' hB' h𝒯' ha hga (fun a' ha' hcf' hT' hc' ↦ h1 a' (ha'.trans hal) hcf' hT' hc')
      (h1 a hal hcf ha hs) hs ?_
    exact (smallInductiveDimLe_iff_at m).1 ((smallInductiveDimLe_subspace_iff _ _).1 hfr) _

end TopologyByExample.OpenProblems.Resolved.OrdinalCube
