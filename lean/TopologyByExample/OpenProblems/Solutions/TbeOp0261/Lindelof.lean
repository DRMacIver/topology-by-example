/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Order.CompletePartialOrder
import Mathlib.Topology.Order.Compact
public import TopologyByExample.OpenProblems.Solutions.TbeOp0261.Defs

/-!
# A discretely Lindelöf space that is not Lindelöf: the sets `H δ` are Lindelöf

This file proves Lemma 3.1 of G. Fernandes, R. M. Mezabarba and V. de Oliveira Rodrigues
(*A discretely Lindelöf space which is not Lindelöf*, arXiv:2612.22947): for `δ < lam`, the set
`H δ` is a Lindelöf subset of the refined space `Space`.

The proof follows `notes/discretely-lindelof/research.md`, "Proof of (B4)". Given an open cover
`U` of `H δ` without a countable subcover, we consider the σ-ideal of sets covered by countably
many members of the cover, an index `bIdx A` attached to each set `A` outside the ideal, and a
countable tree `branchNode` of sets outside the ideal. A branch through the tree, chosen so as to
anticipate the supremum `ρ` of the indices along it, yields by compactness of the cube a point
`x ∈ H ρ ⊆ H δ` every neighbourhood of which meets every set of the branch in a set outside the
ideal; this contradicts the shape of the neighbourhoods of `x` in the refined topology.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0261

open Cardinal Filter Set Topology

namespace ScaleData

variable {S : ScaleData}

/-! ### Elementary facts about `D`, `B` and `H` -/

/-- `H γ` and `B β k` are disjoint when `γ ≤ β < lam`. -/
theorem H_inter_B_eq_empty {γ β : Ordinal.{0}} (hγβ : γ ≤ β) (hβ : β < S.lam.ord) (k : ℕ) :
    S.H γ ∩ S.B β k = ∅ := by
  ext x
  simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
  intro hx hB
  have h1 : ∀ᶠ n in atTop, S.f β n < x n := eventually_atTop.2 ⟨k, hB⟩
  have h2 := (hx.and_eventually ((S.f_mono γ β hγβ hβ).and h1)).exists
  obtain ⟨n, hn, hle, hlt⟩ := h2
  exact (lt_irrefl _ ((hn.trans hle).trans_lt hlt))

/-- `H β ⊆ H γ` when `β ≤ γ < lam`. -/
theorem H_subset_H {β γ : Ordinal.{0}} (hβγ : β ≤ γ) (hγ : γ < S.lam.ord) : S.H β ⊆ S.H γ :=
  fun _ hx => (hx.and_eventually (S.f_mono β γ hβγ hγ)).mono fun _ h => h.1.trans h.2

/-- `D β n` is closed in the cube. -/
theorem isClosed_D (β : Ordinal.{0}) (n : ℕ) : IsClosed (S.D β n) :=
  isClosed_le (continuous_subtypeVal.comp (continuous_apply n)) continuous_const

/-- The set `{x : c < x n}` is open in the cube. -/
theorem isOpen_lt_coord (c : Ordinal.{0}) (n : ℕ) :
    IsOpen {x : S.Cube | c < (x n : Ordinal)} :=
  isOpen_lt continuous_const (continuous_subtypeVal.comp (continuous_apply n))

instance : CompactSpace S.Cube := by
  have : ∀ n, CompactSpace (S.Coord n) := fun n =>
    isCompact_iff_compactSpace.1 (by rw [← Set.Icc_bot]; exact isCompact_Icc)
  infer_instance

/-! ### Neighbourhoods in the refined topology -/

/-- The basic neighbourhoods of a point `x` of `Space`: sets containing
`toCube ⁻¹' O ∩ ⋂_{p ∈ F} toCube ⁻¹' B p.1 p.2` with `O` open in the cube, `toCube x ∈ O`,
`p.1 < lam` and `toCube x ∈ B p.1 p.2` for `p ∈ F`. -/
def refinedBasicFilter (x : S.Space) : Filter S.Space where
  sets := {V | ∃ O : Set S.Cube, IsOpen O ∧ S.toCube x ∈ O ∧ ∃ F : List (Ordinal.{0} × ℕ),
    (∀ p ∈ F, p.1 < S.lam.ord ∧ S.toCube x ∈ S.B p.1 p.2) ∧
    {y | S.toCube y ∈ O ∧ ∀ p ∈ F, S.toCube y ∈ S.B p.1 p.2} ⊆ V}
  univ_sets := ⟨univ, isOpen_univ, mem_univ _, [], by simp, subset_univ _⟩
  sets_of_superset := by
    rintro V W ⟨O, hO, hxO, F, hF, hV⟩ hVW
    exact ⟨O, hO, hxO, F, hF, hV.trans hVW⟩
  inter_sets := by
    rintro V W ⟨O, hO, hxO, F, hF, hV⟩ ⟨O', hO', hxO', F', hF', hW⟩
    refine ⟨O ∩ O', hO.inter hO', ⟨hxO, hxO'⟩, F ++ F', ?_, ?_⟩
    · intro p hp
      rcases List.mem_append.1 hp with hp | hp
      exacts [hF p hp, hF' p hp]
    · rintro y ⟨⟨hyO, hyO'⟩, hy⟩
      exact ⟨hV ⟨hyO, fun p hp => hy p (List.mem_append_left _ hp)⟩,
        hW ⟨hyO', fun p hp => hy p (List.mem_append_right _ hp)⟩⟩

/-- Every neighbourhood in the refined topology contains a basic neighbourhood. -/
theorem refinedBasicFilter_le_nhds (x : S.Space) : refinedBasicFilter x ≤ 𝓝 x := by
  have h : 𝓝 x = @nhds _ (TopologicalSpace.induced S.toCube inferInstance) x ⊓
      @nhds _ (TopologicalSpace.generateFrom S.tailSets) x :=
    nhds_inf (t₁ := TopologicalSpace.induced S.toCube inferInstance)
      (t₂ := TopologicalSpace.generateFrom S.tailSets)
  rw [h, nhds_induced, TopologicalSpace.nhds_generateFrom]
  refine le_inf ?_ (le_iInf₂ fun s hs => ?_)
  · intro V hV
    obtain ⟨W, hW, hWV⟩ := mem_comap.1 hV
    obtain ⟨O, hOW, hO, hxO⟩ := mem_nhds_iff.1 hW
    exact ⟨O, hO, hxO, [], by simp, fun y hy => hWV (hOW hy.1)⟩
  · rw [le_principal_iff]
    obtain ⟨hxs, β, hβ, m, rfl⟩ := hs
    exact ⟨univ, isOpen_univ, mem_univ _, [(β, m)], by simpa using ⟨hβ, hxs⟩,
      fun y hy => hy.2 _ (List.mem_singleton_self _)⟩

/-! ### The σ-ideal of countably covered sets and the index `bIdx` -/

section Ideal

variable {ι : Type*} (U : ι → Set S.Space)

/-- A set is countably covered if it is covered by countably many members of the family `U`. -/
def CountablyCovered (A : Set S.Space) : Prop :=
  ∃ r : Set ι, r.Countable ∧ A ⊆ ⋃ i ∈ r, U i

variable {U}

/-- Subsets of countably covered sets are countably covered. -/
theorem CountablyCovered.mono {A A' : Set S.Space} (h : A ⊆ A')
    (hA' : CountablyCovered U A') : CountablyCovered U A := by
  obtain ⟨r, hr, hA⟩ := hA'
  exact ⟨r, hr, h.trans hA⟩

/-- Countable unions of countably covered sets are countably covered. -/
theorem CountablyCovered.iUnion {α : Type*} [Countable α] {A : α → Set S.Space}
    (h : ∀ a, CountablyCovered U (A a)) : CountablyCovered U (⋃ a, A a) := by
  choose r hr hA using h
  refine ⟨⋃ a, r a, countable_iUnion hr, iUnion_subset fun a => (hA a).trans ?_⟩
  exact biUnion_mono (subset_iUnion r a) fun _ _ => le_rfl

/-- Unions of two countably covered sets are countably covered. -/
theorem CountablyCovered.union {A A' : Set S.Space} (h : CountablyCovered U A)
    (h' : CountablyCovered U A') : CountablyCovered U (A ∪ A') := by
  rw [union_eq_iUnion]
  exact CountablyCovered.iUnion (by simp [h, h'])

/-- The empty set is countably covered. -/
theorem countablyCovered_empty : CountablyCovered U (∅ : Set S.Space) :=
  ⟨∅, countable_empty, empty_subset _⟩

/-- A subset of a member of the family is countably covered. -/
theorem countablyCovered_of_subset {i : ι} {A : Set S.Space} (h : A ⊆ U i) :
    CountablyCovered U A :=
  ⟨{i}, countable_singleton i, by simpa using h⟩

variable (U)

/-- `D β n` as a subset of `Space`. -/
def DSpace (S : ScaleData) (β : Ordinal.{0}) (n : ℕ) : Set S.Space := S.toCube ⁻¹' S.D β n

/-- The index `b(A) = min {β ≤ δ : A ∩ D β n is not countably covered for infinitely many n}`
(and `0` if there is no such `β`). -/
noncomputable def bIdx (δ : Ordinal.{0}) (A : Set S.Space) : Ordinal.{0} :=
  sInf {β | β ≤ δ ∧ ∃ᶠ n in atTop, ¬ CountablyCovered U (A ∩ DSpace S β n)}

variable {U}

/-- `bIdx A ≤ δ`. -/
theorem bIdx_le (δ : Ordinal.{0}) (A : Set S.Space) : bIdx U δ A ≤ δ := by
  by_cases h : {β | β ≤ δ ∧ ∃ᶠ n in atTop, ¬ CountablyCovered U (A ∩ DSpace S β n)}.Nonempty
  · exact (csInf_mem h).1
  · rw [not_nonempty_iff_eq_empty] at h
    rw [bIdx, h, Ordinal.sInf_empty]
    simp

/-- For `A ⊆ H δ` not countably covered, `A ∩ D (bIdx A) n` is not countably covered for
infinitely many `n`. -/
theorem frequently_bIdx {δ : Ordinal.{0}} {A : Set S.Space} (hA : A ⊆ S.HS δ)
    (hAI : ¬ CountablyCovered U A) :
    ∃ᶠ n in atTop, ¬ CountablyCovered U (A ∩ DSpace S (bIdx U δ A) n) := by
  have hne : {β | β ≤ δ ∧ ∃ᶠ n in atTop, ¬ CountablyCovered U (A ∩ DSpace S β n)}.Nonempty := by
    refine ⟨δ, le_rfl, fun hev => hAI ?_⟩
    obtain ⟨m, hm⟩ := eventually_atTop.1 hev
    refine (CountablyCovered.iUnion fun k =>
      not_not.1 (hm (m + k) (Nat.le_add_right m k))).mono ?_
    intro y hy
    obtain ⟨n, hmn, hn⟩ := frequently_atTop.1 (hA hy) m
    refine mem_iUnion.2 ⟨n - m, hy, ?_⟩
    change ((S.toCube y (m + (n - m)) : Ordinal) ≤ S.f δ (m + (n - m)))
    rwa [Nat.add_sub_cancel' hmn]
  exact (csInf_mem hne).2

/-- For `β < bIdx A`, the set `A \ B β m` is countably covered for some `m`. -/
theorem countablyCovered_diff_B {δ : Ordinal.{0}} {A : Set S.Space} {β : Ordinal.{0}}
    (hβ : β < bIdx U δ A) : ∃ m, CountablyCovered U (A \ S.toCube ⁻¹' S.B β m) := by
  have hβδ : β ≤ δ := hβ.le.trans (bIdx_le δ A)
  have hnot : ¬ ∃ᶠ n in atTop, ¬ CountablyCovered U (A ∩ DSpace S β n) :=
    fun h => (not_le.2 hβ) (csInf_le' ⟨hβδ, h⟩)
  rw [not_frequently] at hnot
  obtain ⟨m, hm⟩ := eventually_atTop.1 hnot
  refine ⟨m, (CountablyCovered.iUnion fun k => not_not.1 (hm (m + k) (Nat.le_add_right m k))).mono
    ?_⟩
  rintro y ⟨hy, hyB⟩
  simp only [mem_preimage, B, mem_ofPred_eq, not_forall, not_lt] at hyB
  obtain ⟨n, hmn, hn⟩ := hyB
  refine mem_iUnion.2 ⟨n - m, hy, ?_⟩
  change ((S.toCube y (m + (n - m)) : Ordinal) ≤ S.f β (m + (n - m)))
  rwa [Nat.add_sub_cancel' hmn]

/-- `bIdx` is antitone on sets that are not countably covered. -/
theorem bIdx_mono {δ : Ordinal.{0}} {A A' : Set S.Space} (h : A' ⊆ A) (hA' : A' ⊆ S.HS δ)
    (hA'I : ¬ CountablyCovered U A') : bIdx U δ A ≤ bIdx U δ A' := by
  refine csInf_le' ⟨bIdx_le δ A', (frequently_bIdx hA' hA'I).mono fun n hn hc => hn ?_⟩
  exact hc.mono (inter_subset_inter_left _ h)

end Ideal


/-! ### The tree of sets and the chosen branch -/

section Tree

variable {ι : Type*} (U : ι → Set S.Space) (δ : Ordinal.{0})

/-- The countable tree `𝒜` of the proof: the root is `H δ`, and the children of `A` are the sets
`A ∩ D (bIdx A) n`. -/
noncomputable def branchNode : List ℕ → Set S.Space
  | [] => S.HS δ
  | n :: l => branchNode l ∩ DSpace S (bIdx U δ (branchNode l)) n

/-- The conditions on the `i`-th choice `n` along the branch: `i ≤ n`, the child
`A ∩ D (bIdx A) n` of `A = branchNode l` is not countably covered, and `f (bIdx A) n ≤ f (θ i) n`
whenever `bIdx A ≤ θ i`. -/
def BranchStep (θ : ℕ → Ordinal.{0}) (i : ℕ) (l : List ℕ) (n : ℕ) : Prop :=
  i ≤ n ∧ ¬ CountablyCovered U (branchNode U δ l ∩ DSpace S (bIdx U δ (branchNode U δ l)) n) ∧
    (bIdx U δ (branchNode U δ l) ≤ θ i → S.f (bIdx U δ (branchNode U δ l)) n ≤ S.f (θ i) n)

/-- The `i`-th choice along the branch, satisfying `BranchStep` when possible. -/
noncomputable def branchNextIdx (θ : ℕ → Ordinal.{0}) (i : ℕ) (l : List ℕ) : ℕ :=
  Classical.epsilon (BranchStep U δ θ i l)

/-- The branch through the tree, as the list of choices made so far (most recent first). -/
noncomputable def branchPath (θ : ℕ → Ordinal.{0}) : ℕ → List ℕ
  | 0 => []
  | i + 1 => branchNextIdx U δ θ i (branchPath θ i) :: branchPath θ i

variable {U δ}

/-- Every node of the tree is a subset of `H δ`. -/
theorem branchNode_subset (l : List ℕ) : branchNode U δ l ⊆ S.HS δ := by
  induction l with
  | nil => exact le_rfl
  | cons n l ih => exact inter_subset_left.trans ih

/-- If `branchNode l` is not countably covered, the choice `branchNextIdx` satisfies
`BranchStep`. -/
theorem branchStep_branchNextIdx {θ : ℕ → Ordinal.{0}} {i : ℕ} {l : List ℕ}
    (hθ : θ i < S.lam.ord) (hl : ¬ CountablyCovered U (branchNode U δ l)) :
    BranchStep U δ θ i l (branchNextIdx U δ θ i l) := by
  have hex : ∃ n, BranchStep U δ θ i l n := by
    have h1 := frequently_bIdx (branchNode_subset l) hl
    have h2 : ∀ᶠ n in atTop, bIdx U δ (branchNode U δ l) ≤ θ i →
        S.f (bIdx U δ (branchNode U δ l)) n ≤ S.f (θ i) n := by
      by_cases h : bIdx U δ (branchNode U δ l) ≤ θ i
      · exact (S.f_mono _ _ h hθ).mono fun n hn _ => hn
      · exact Eventually.of_forall fun n h' => absurd h' h
    obtain ⟨n, hn, h3, h4⟩ := (h1.and_eventually (h2.and (eventually_ge_atTop i))).exists
    exact ⟨n, h4, hn, h3⟩
  exact Classical.epsilon_spec hex

/-- No set along the branch is countably covered. -/
theorem not_countablyCovered_branchNode {θ : ℕ → Ordinal.{0}} (hθ : ∀ i, θ i < S.lam.ord)
    (h0 : ¬ CountablyCovered U (S.HS δ)) (i : ℕ) :
    ¬ CountablyCovered U (branchNode U δ (branchPath U δ θ i)) := by
  induction i with
  | zero => exact h0
  | succ i ih => exact (branchStep_branchNextIdx (hθ i) ih).2.1

end Tree

/-- The supremum of a subset `E` of a bounded set `T` of ordinals is either `sup T` or
`sup (T ∩ [0, s))` for some `s ∈ T`. In particular there are only countably many such suprema
when `T` is countable. -/
theorem sSup_mem_of_subset {T E : Set Ordinal.{0}} (hT : BddAbove T) (hE : E ⊆ T) :
    sSup E ∈ insert (sSup T) ((fun s => sSup (T ∩ Iio s)) '' T) := by
  by_cases hcof : ∀ s ∈ T, ∃ e ∈ E, s ≤ e
  · left
    apply le_antisymm
    · exact csSup_le' fun e he => le_csSup hT (hE he)
    · refine csSup_le' fun s hs => ?_
      obtain ⟨e, he, hse⟩ := hcof s hs
      exact hse.trans (le_csSup (hT.mono hE) he)
  · push Not at hcof
    obtain ⟨s, hs, hsE⟩ := hcof
    have hP : {s | s ∈ T ∧ ∀ e ∈ E, e < s}.Nonempty := ⟨s, hs, hsE⟩
    have hmem := csInf_mem hP
    right
    refine ⟨_, hmem.1, le_antisymm ?_ ?_⟩
    · refine csSup_le' fun t ht => ?_
      by_contra hlt
      push Not at hlt
      exact (not_le.2 ht.2) (csInf_le' (s := {s | s ∈ T ∧ ∀ e ∈ E, e < s})
        ⟨ht.1, fun e he => (le_csSup (hT.mono hE) he).trans_lt hlt⟩)
    · exact csSup_le' fun e he => le_csSup (hT.mono inter_subset_left) ⟨hE he, hmem.2 e he⟩

/-! ### The main theorem -/

/-- **Lemma 3.1** of Fernandes–Mezabarba–Rodrigues: for `δ < lam`, the set `H δ` is Lindelöf in
the refined topology. -/
theorem isLindelof_HS (S : ScaleData) {δ : Ordinal.{0}} (hδ : δ < S.lam.ord) :
    IsLindelof (S.HS δ) := by
  rw [isLindelof_iff_countable_subcover]
  intro ι U hUo hcover
  by_contra hno
  have h0 : ¬ CountablyCovered U (S.HS δ) := hno
  -- the countable set `T` of possible suprema of indices along a branch
  set Sb : Set Ordinal.{0} := range fun l => bIdx U δ (branchNode U δ l) with hSb
  have hub : δ ∈ upperBounds Sb := by
    rintro _ ⟨l, rfl⟩
    exact bIdx_le δ _
  have hSbd : BddAbove Sb := ⟨δ, hub⟩
  set T : Set Ordinal.{0} := insert (sSup Sb) ((fun s => sSup (Sb ∩ Iio s)) '' Sb) with hT
  have hTc : T.Countable := ((countable_range _).image _).insert _
  obtain ⟨e, he⟩ := hTc.exists_eq_range (insert_nonempty _ _)
  have hTδ : ∀ t ∈ T, t ≤ δ := by
    rintro t (rfl | ⟨s, -, rfl⟩)
    · exact csSup_le' hub
    · exact csSup_le' fun _ h => hub h.1
  -- an enumeration of `T` with every value repeated infinitely often
  let θ : ℕ → Ordinal.{0} := fun i => e (Nat.unpair i).1
  have hθT : ∀ i, θ i ∈ T := fun i => he ▸ mem_range_self _
  have hθ : ∀ i, θ i < S.lam.ord := fun i => (hTδ _ (hθT i)).trans_lt hδ
  -- the branch
  let A : ℕ → Set S.Space := fun i => branchNode U δ (branchPath U δ θ i)
  have hAI : ∀ i, ¬ CountablyCovered U (A i) := not_countablyCovered_branchNode hθ h0
  have hAδ : ∀ i, A i ⊆ S.HS δ := fun i => branchNode_subset _
  let n : ℕ → ℕ := fun i => branchNextIdx U δ θ i (branchPath U δ θ i)
  have hstep : ∀ i, BranchStep U δ θ i (branchPath U δ θ i) (n i) := fun i =>
    branchStep_branchNextIdx (hθ i) (hAI i)
  have hAsucc : ∀ i, A (i + 1) = A i ∩ DSpace S (bIdx U δ (A i)) (n i) := fun i => rfl
  have hanti : Antitone A := antitone_nat_of_succ_le fun i => by
    rw [hAsucc]
    exact inter_subset_left
  have hbmono : Monotone fun i => bIdx U δ (A i) := fun i j hij =>
    bIdx_mono (hanti hij) (hAδ j) (hAI j)
  have hbdd : BddAbove (range fun i => bIdx U δ (A i)) := ⟨δ, by
    rintro _ ⟨i, rfl⟩
    exact bIdx_le _ _⟩
  set ρ := ⨆ i, bIdx U δ (A i) with hρ
  have hρδ : ρ ≤ δ := ciSup_le fun i => bIdx_le _ _
  have hρT : ρ ∈ T := sSup_mem_of_subset hSbd (by
    rintro _ ⟨i, rfl⟩
    exact ⟨_, rfl⟩)
  -- compactness of the cube gives a point `x`
  let F : ℕ × {J : Set S.Space // CountablyCovered U J} → Set S.Cube :=
    fun p => closure (S.toCube '' (A p.1 \ p.2.val))
  have : Nonempty (ℕ × {J : Set S.Space // CountablyCovered U J}) :=
    ⟨(0, ⟨∅, countablyCovered_empty⟩)⟩
  have hFne : ∀ p, (F p).Nonempty := by
    intro p
    have : (A p.1 \ p.2.val).Nonempty := by
      by_contra h
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
      exact hAI _ (p.2.property.mono h)
    exact (this.image _).closure
  have hdir : Directed (· ⊇ ·) F := by
    intro p q
    refine ⟨(max p.1 q.1, ⟨p.2.val ∪ q.2.val, p.2.property.union q.2.property⟩), ?_, ?_⟩
    · exact closure_mono (image_mono (sdiff_subset_sdiff (hanti (le_max_left _ _))
        subset_union_left))
    · exact closure_mono (image_mono (sdiff_subset_sdiff (hanti (le_max_right _ _))
        subset_union_right))
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed F hdir hFne
    (fun _ => isClosed_closure.isCompact) (fun _ => isClosed_closure)
  rw [mem_iInter] at hx
  -- every open neighbourhood of `x` meets every `A i` in a set that is not countably covered
  have hkey : ∀ O : Set S.Cube, IsOpen O → x ∈ O → ∀ i,
      ¬ CountablyCovered U (A i ∩ S.toCube ⁻¹' O) := by
    intro O hO hxO i hc
    have hxF := hx (i, ⟨_, hc⟩)
    have hsub : S.toCube '' (A i \ (A i ∩ S.toCube ⁻¹' O)) ⊆ Oᶜ := by
      rintro _ ⟨y, ⟨hy1, hy2⟩, rfl⟩ hyO
      exact hy2 ⟨hy1, hyO⟩
    exact (closure_minimal hsub hO.isClosed_compl hxF) hxO
  -- `x ∈ H ρ`
  have hxH : x ∈ S.H ρ := by
    simp only [H, mem_ofPred_eq, frequently_atTop]
    intro N
    obtain ⟨k, hk⟩ : ρ ∈ range e := he ▸ hρT
    have hθi : θ (Nat.pair k N) = ρ := by simp [θ, Nat.unpair_pair, hk]
    have hb : bIdx U δ (A (Nat.pair k N)) ≤ θ (Nat.pair k N) :=
      hθi ▸ le_ciSup hbdd (Nat.pair k N)
    obtain ⟨hin, -, hf⟩ := hstep (Nat.pair k N)
    have hxD : x ∈ S.D (bIdx U δ (A (Nat.pair k N))) (n (Nat.pair k N)) := by
      have hxF : x ∈ closure (S.toCube '' (A (Nat.pair k N + 1) \ ∅)) :=
        hx (Nat.pair k N + 1, ⟨∅, countablyCovered_empty⟩)
      refine closure_minimal ?_ (isClosed_D _ _) hxF
      rintro _ ⟨y, ⟨hy, -⟩, rfl⟩
      rw [hAsucc] at hy
      exact hy.2
    refine ⟨n (Nat.pair k N), (Nat.right_le_pair k N).trans hin, ?_⟩
    rw [← hθi]
    exact le_trans hxD (hf hb)
  have hxX : x ∈ S.X := hxH.mono fun k hk => hk.trans_lt (S.f_lt ρ (hρδ.trans_lt hδ) k)
  let xs : S.Space := (⟨x, hxX⟩ : S.X)
  have hxs : S.toCube xs = x := rfl
  have hxsδ : xs ∈ S.HS δ := H_subset_H hρδ hδ hxH
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcover hxsδ)
  obtain ⟨O, hO, hxO, L, hL, hsub⟩ := refinedBasicFilter_le_nhds xs ((hUo i₀).mem_nhds hi₀)
  -- every tail set in the basic neighbourhood has index below `ρ`
  have hLρ : ∀ p ∈ L, p.1 < ρ := by
    intro p hp
    by_contra hle
    push Not at hle
    have h := mem_inter hxH (hL p hp).2
    rw [H_inter_B_eq_empty hle (hL p hp).1 p.2] at h
    exact h
  have hev : ∀ᶠ i in atTop, ∀ p ∈ {p | p ∈ L}, p.1 < bIdx U δ (A i) := by
    rw [eventually_all_finite L.finite_toSet]
    intro p hp
    obtain ⟨i, hi⟩ := (lt_ciSup_iff hbdd).1 (hLρ p hp)
    exact eventually_atTop.2 ⟨i, fun j hj => hi.trans_le (hbmono hj)⟩
  obtain ⟨i, hi⟩ := hev.exists
  have hm : ∀ p ∈ L, ∃ m, p.2 ≤ m ∧
      CountablyCovered U (A i \ S.toCube ⁻¹' S.B p.1 m) := by
    intro p hp
    obtain ⟨m, hm⟩ := countablyCovered_diff_B (hi p hp)
    refine ⟨max m p.2, le_max_right _ _, hm.mono (sdiff_subset_sdiff_right (preimage_mono ?_))⟩
    exact fun z hz k hk => hz k ((le_max_left _ _).trans hk)
  choose! m hmle hmcc using hm
  -- the open neighbourhood `O'` of `x` in the cube
  set O' : Set S.Cube := O ∩ ⋂ p ∈ ({p | p ∈ L} : Set (Ordinal.{0} × ℕ)),
    ⋂ k ∈ Finset.Ico p.2 (m p), {z : S.Cube | S.f p.1 k < (z k : Ordinal)} with hO'def
  have hO' : IsOpen O' := hO.inter (L.finite_toSet.isOpen_biInter fun p _ =>
    isOpen_biInter_finset fun k _ => isOpen_lt_coord _ _)
  have hxO' : x ∈ O' := by
    refine ⟨hxO, ?_⟩
    simp only [mem_iInter]
    intro p hp k hk
    exact (hL p hp).2 k (Finset.mem_Ico.1 hk).1
  have : Countable ({p | p ∈ L} : Set (Ordinal.{0} × ℕ)) := L.finite_toSet.countable.to_subtype
  refine hkey O' hO' hxO' i (((countablyCovered_of_subset (le_refl (U i₀))).union
    (CountablyCovered.iUnion (α := ({p | p ∈ L} : Set (Ordinal.{0} × ℕ)))
      fun p => hmcc p.val p.property)).mono ?_)
  rintro y ⟨hyA, hyO, hyO''⟩
  by_cases hall : ∀ p ∈ L, S.toCube y ∈ S.B p.1 (m p)
  · left
    refine hsub ⟨hyO, fun p hp k hk => ?_⟩
    by_cases hkm : k < m p
    · simp only [mem_iInter] at hyO''
      exact hyO'' p hp k (Finset.mem_Ico.2 ⟨hk, hkm⟩)
    · exact hall p hp k (not_lt.1 hkm)
  · right
    push Not at hall
    obtain ⟨p, hp, hpB⟩ := hall
    exact mem_iUnion.2 ⟨⟨p, hp⟩, hyA, hpB⟩

end ScaleData

end TopologyByExample.OpenProblems.Solutions.TbeOp0261
