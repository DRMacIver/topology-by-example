/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman
-/
module

public import TopologyByExample.Spaces.MooreLSpace.Oscillation
public import TopologyByExample.Spaces.MooreLSpace.Walks
public import TopologyByExample.Theorems.Consolidated.TbeOp0326

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0473`

Consolidated from 3 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0473/Basic.lean
section _Consolidated_001

/-!
# Independent linear tests on rows of a Boolean group

We use the finite-support group of TbeOp0326. A column imposes a separate linear constraint
at each earlier row. The neighborhood basis and separation proof adapt the corresponding
constructions of TbeOp0326.Group.Basic by Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0473

open Set Topology MooreLSpace TbeOp0326

/-- One prescribed color per row on arbitrarily high blocks of distinct ordinals. -/
def RowConstant {D : Type} (d : Ω → ℕ) (c : Ω → Ω → D) : Prop :=
  (∀ n : ℕ, ∀ γ : Ω, ∃ α, γ < α ∧ n ≤ d α) ∧
    ∀ (k l : ℕ), 0 < k → 0 < l →
      ∀ (A : Set (Fin k → Ω)) (B : Set (Fin l → Ω)),
      (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ γ, ∃ b ∈ B, ∀ j, γ < b j) →
      (∀ a ∈ A, Function.Injective a) → (∀ b ∈ B, Function.Injective b) →
      (∀ a ∈ A, ∀ i, l ≤ d (a i)) →
      ∀ M : Fin k → D, ∃ a ∈ A, ∃ b ∈ B, (∀ i j, a i < b j) ∧
        ∀ i j, c (a i) (b j) = M i

/-- There are countably many different columns below each fixed countable ordinal. -/
def CountableColumns {D : Type} (c : Ω → Ω → D) : Prop :=
  ∀ δ : Ω, (range (fun β ↦ fun α : Iio δ ↦ c α β)).Countable

variable (d : Ω → ℕ) (c : Ω → Ω → Color)

/-- Basic subgroups of the degree and test topology. -/
def rowKernel (n : ℕ) (F : Finset Ω) : AddSubgroup Rows where
  carrier := {x | (∀ α ∈ x.support, n ≤ d α) ∧ ∀ β ∈ F, ∀ α, dot (weight c α β) (x α) = 0}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy
    constructor
    · intro α hα
      rcases Finset.mem_union.mp (Finsupp.support_add hα) with h | h
      · exact hx.1 α h
      · exact hy.1 α h
    · intro β hβ α
      rw [Finsupp.add_apply, map_add, hx.2 β hβ α, hy.2 β hβ α, zero_add]
  neg_mem' := by
    intro x hx
    constructor
    · simpa only [Finsupp.support_neg] using hx.1
    · intro β hβ α
      rw [Finsupp.neg_apply, map_neg, hx.2 β hβ α, neg_zero]

theorem rowKernel_le {n m : ℕ} {E F : Finset Ω} (hm : n ≤ m) (hF : E ⊆ F) :
    rowKernel d c m F ≤ rowKernel d c n E :=
  fun _ hx ↦ ⟨fun α hα ↦ hm.trans (hx.1 α hα), fun β hβ ↦ hx.2 β (hF hβ)⟩

/-- The filter basis consisting of all the basic subgroups. -/
@[instance_reducible] def kernelBasis : AddGroupFilterBasis Rows := by
  refine addGroupFilterBasisOfComm
    {U | ∃ n F, U = (rowKernel d c n F : Set Rows)}
    ⟨_, 0, ∅, rfl⟩ ?_ ?_ ?_ ?_
  · rintro _ _ ⟨n, E, rfl⟩ ⟨m, F, rfl⟩
    refine ⟨_, ⟨max n m, E ∪ F, rfl⟩, fun x hx ↦ ⟨?_, ?_⟩⟩
    · exact rowKernel_le d c (le_max_left _ _) Finset.subset_union_left hx
    · exact rowKernel_le d c (le_max_right _ _) Finset.subset_union_right hx
  · rintro _ ⟨n, F, rfl⟩
    exact (rowKernel d c n F).zero_mem
  · rintro _ ⟨n, F, rfl⟩
    refine ⟨_, ⟨n, F, rfl⟩, ?_⟩
    rintro _ ⟨x, hx, y, hy, rfl⟩
    exact (rowKernel d c n F).add_mem hx hy
  · rintro _ ⟨n, F, rfl⟩
    exact ⟨_, ⟨n, F, rfl⟩, fun _ hx ↦ (rowKernel d c n F).neg_mem hx⟩

theorem kernelBasis_t2 : @T2Space Rows (kernelBasis d c).topology := by
  let := (kernelBasis d c).topology
  refine ((kernelBasis d c).t2Space_iff_sInter_subset rfl).mpr ?_
  intro x hx
  change x = 0
  apply Finsupp.ext
  intro α
  have h : x ∈ rowKernel d c (d α + 1) ∅ :=
    mem_sInter.mp hx _ ⟨d α + 1, ∅, rfl⟩
  exact Finsupp.notMem_support_iff.mp (fun hα ↦ Nat.not_succ_le_self _ (h.1 α hα))

theorem zero_mem_closure_kernel (A : Set Rows) :
    letI := (kernelBasis d c).topology
    (0 : Rows) ∈ closure A ↔ ∀ n F, ∃ x ∈ A, x ∈ rowKernel d c n F := by
  let := (kernelBasis d c).topology
  rw [mem_closure_iff_frequently, (kernelBasis d c).nhds_zero_hasBasis.frequently_iff]
  constructor
  · intro h n F
    obtain ⟨x, hx, hA⟩ := h _ ⟨n, F, rfl⟩
    exact ⟨x, hA, hx⟩
  · rintro h _ ⟨n, F, rfl⟩
    obtain ⟨x, hA, hx⟩ := h n F
    exact ⟨x, hx, hA⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0473

end
end
end _Consolidated_001

-- Source: TbeOp0473/Columns.lean
section _Consolidated_002

/-!
# Countable levels for columns of oscillation counts

We adapt the countable-levels argument of Justin Tatch Moore's *A solution to the L space
problem and related ZFC constructions* to the integer oscillation count. At zero we keep
the count itself, since no bound on the trace there follows from the abstract axioms.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0473

open Set Topology MooreLSpace TbeOp0326

open Order

/-- Ignore the trace at zero. Its oscillation count will be recorded separately. -/
def cutTrace (L : Ω → Ω → Finset Ω) (α β : Ω) : Finset Ω :=
  if ⊥ < α then L α β else ∅

private theorem tail_trace {L : Ω → Ω → Finset Ω} (hL : LowerTraceAxioms L)
    {δ β : Ω} (hδ : ⊥ < δ) (hβ : δ ≤ β) :
    ∃ γ < δ, ∀ α, γ < α → α < δ → cutTrace L α β = L α δ ∪ L δ β := by
  by_cases hl : IsSuccLimit δ
  · obtain ⟨θ, hθ, ht⟩ := exists_gt_of_finite hl (L δ β).finite_toSet (hL.lt δ β hδ)
    obtain ⟨γ, hγ, hg⟩ := hL.limit δ hl θ hθ
    refine ⟨γ, hγ, fun α ha hd ↦ ?_⟩
    rw [cutTrace, ite_eq_left (bot_le.trans_lt ha)]
    exact hL.concat _ _ _ hd.le hβ fun x hx y hy ↦
      (ht x hx).trans (hg α ha hd y hy)
  have hp : ¬IsSuccPrelimit δ :=
    fun h ↦ hl (isSuccLimit_iff_of_orderBot.mpr ⟨hδ.ne', h⟩)
  obtain ⟨γ, hγ⟩ := not_isSuccPrelimit_iff.mp hp
  exact ⟨γ, hγ.1, fun _ ha hd ↦ (hγ.2 ha hd).elim⟩

/-- At a limit, the tail of the column is determined by a single finite trace.
The same formula works at a successor with an empty tail. -/
theorem countableColumns_cutTrace {L : Ω → Ω → Finset Ω} (hL : LowerTraceAxioms L) :
    CountableColumns (cutTrace L) := by
  intro δ
  induction δ using WellFoundedLT.induction with
  | ind δ ih =>
    by_cases hδ : ⊥ < δ
    · let C := fun (θ β : Ω) (α : Iio θ) ↦ cutTrace L α β
      let A := {s : Finset Ω | ∀ x ∈ s, x < δ}
      let join (γ : Ω) (u : (Iio γ → Finset Ω) × Finset Ω × Finset Ω)
          (α : Iio δ) : Finset Ω :=
        if h : α.val < γ then u.1 ⟨α, h⟩
        else if α.val = γ then u.2.1 else L α δ ∪ u.2.2
      have hA : A.Countable := countable_finset_lt δ
      refine (((OmegaOne.countable_Iio δ).image (C δ)).union
        ((OmegaOne.countable_Iio δ).biUnion fun γ hγ ↦
          ((ih γ hγ).prod (hA.prod hA)).image (join γ))).mono ?_
      rintro _ ⟨β, rfl⟩
      rcases lt_or_ge β δ with hb | hb
      · exact Or.inl ⟨β, hb, rfl⟩
      obtain ⟨γ, hγ, ht⟩ := tail_trace hL hδ hb
      refine Or.inr (mem_biUnion (x := γ) hγ
        ⟨(C γ β, cutTrace L γ β, L δ β), ⟨⟨β, rfl⟩, ?_, hL.lt δ β hδ⟩, ?_⟩)
      · intro x hx
        by_cases hg : ⊥ < γ
        · rw [cutTrace, ite_eq_left hg] at hx
          exact (hL.lt γ β hg _ hx).trans hγ
        simp only [cutTrace, ite_eq_right hg, Finset.notMem_empty] at hx
      funext α
      rcases lt_trichotomy α.val γ with ha | ha | ha
      · simp only [join, dite_eq_left ha, C]
      · simp only [join, ha, lt_self_iff_false, ↓reduceDIte, ↓reduceIte]
      · simp only [join, dite_eq_right ha.not_gt, ite_eq_right ha.ne']
        exact (ht α ha α.property).symm
    · apply Set.Subsingleton.countable
      exact fun _ _ _ _ ↦ funext fun α ↦ (hδ (bot_le.trans_lt α.property)).elim

/-- The oscillations inherit countably many column restrictions from the traces and
the coherent sequence. -/
theorem countableColumns_osc {L : Ω → Ω → Finset Ω} {e : Ω → Ω → ℕ}
    (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    CountableColumns (osc e L) := by
  intro δ
  let build (u : (Iio δ → Finset Ω) × (Ω → ℕ) × ℕ) (α : Iio δ) :=
    if ⊥ < α.val then oscList (e α) u.2.1 ((u.1 α).sort (· ≤ ·)) else u.2.2
  refine (((countableColumns_cutTrace hL δ).prod
    ((countable_range_restr he δ).prod (countable_univ (α := ℕ)))).image build).mono ?_
  rintro _ ⟨β, rfl⟩
  refine ⟨((fun α ↦ cutTrace L α β), restr e δ β, osc e L ⊥ β),
    ⟨⟨β, rfl⟩, ⟨β, rfl⟩, mem_univ _⟩, ?_⟩
  funext α
  by_cases ha : ⊥ < α.val
  · simp only [build, ite_eq_left ha, cutTrace, osc]
    refine oscList_congr (fun _ _ ↦ rfl) fun x hx ↦ ?_
    exact ite_eq_left ((hL.lt _ _ ha _ (by simpa using hx)).trans α.property)
  simp only [build, ite_eq_right ha, show α.val = ⊥ from le_bot_iff.mp (not_lt.mp ha)]

/-- The same coloring of pairs has the block and the countable column properties. -/
theorem exists_oscillation : ∃ o, BlockOsc o ∧ CountableColumns o :=
  ⟨_, blockOsc_of _ _ coherentFTO_coherentSeq lowerTraceAxioms,
    countableColumns_osc coherentFTO_coherentSeq lowerTraceAxioms⟩

/-- Color all columns by the number of the selected test. The lookup table for
arbitrary patterns on a finite set of columns is unnecessary here. -/
theorem exists_coloring :
    ∃ (d : Ω → ℕ) (c : Ω → Ω → Color), RowConstant d c ∧ CountableColumns c := by
  obtain ⟨o, ho, hcount⟩ := exists_oscillation
  obtain ⟨d, ψ, hd, hψ⟩ := exists_rowTests ho
  obtain ⟨p, hp⟩ := exists_surjective_nat Color
  refine ⟨d, fun α β ↦ p (ψ α (o α β)), ⟨hd, ?_⟩, ?_⟩
  · intro k l _ _ A B hA hB ha _ hdeg M
    choose t ht using fun i ↦ hp (M i)
    obtain ⟨a, h₁, b, h₂, hlt, ht'⟩ := hψ k l A B hA hB ha hdeg t
    exact ⟨a, h₁, b, h₂, hlt, fun i j ↦ (congrArg p (ht' i j)).trans (ht i)⟩
  · intro δ
    refine ((hcount δ).image (fun u (α : Iio δ) ↦ p (ψ α (u α)))).mono ?_
    rintro _ ⟨β, rfl⟩
    exact ⟨_, ⟨β, rfl⟩, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0473

end
end
end _Consolidated_002

-- Source: TbeOp0473/Tight.lean
section _Consolidated_003

/-!
# Countable tightness with separate row constraints

This adapts the petal and tightness arguments of TbeOp0326.Group.Petals and
TbeOp0326.Group.Tightness. Earlier tests in the common root are fixed by thinning.
For all remaining tests a single orthogonal color on each row suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0473

open Set Topology MooreLSpace TbeOp0326

variable {d : Ω → ℕ} {c : Ω → Ω → Color}

/-- Transfer the constant row property to two different indices, with the row index earlier.
The two families need not have equal sizes or be nonempty at each index. -/
theorem match_rows {d : Ω → ℕ} {c : Ω → Ω → Color} (hc : RowConstant d c)
    {J : Ω → Finset Ω} (hJ : ∀ ξ, ξ ∈ J ξ)
    {R : Finset Ω} {S : Set Ω} (hS : ¬BddAbove S) (hs : SeparatedPetals J R S)
    {k l : ℕ} (a : Ω → Fin k → Ω) (b : Ω → Fin l → Ω)
    (ha : ∀ ξ ∈ S, Function.Injective (a ξ) ∧ ∀ i, a ξ i ∈ J ξ \ R)
    (hb : ∀ ξ ∈ S, Function.Injective (b ξ) ∧ ∀ j, b ξ j ∈ J ξ \ R)
    (hd : ∀ ξ ∈ S, ∀ i, l ≤ d (a ξ i)) (M : Fin k → Color) :
    ∃ ξ ∈ S, ∃ η ∈ S, ξ < η ∧ ∀ i j, weight c (a ξ i) (b η j) = (M i).val := by
  have high {m : ℕ} (f : Ω → Fin m → Ω) (hf : ∀ ξ ∈ S, ∀ i, f ξ i ∈ J ξ \ R)
      {T : Set Ω} (hTS : T ⊆ S) (hT : ¬BddAbove T) (γ : Ω) :
      ∃ t ∈ f '' T, ∀ i, γ < t i := by
    obtain ⟨ξ, hξ, hx⟩ := not_bddAbove_iff.mp hT γ
    obtain ⟨η, hη, hy⟩ := not_bddAbove_iff.mp hT ξ
    exact ⟨_, ⟨η, hη, rfl⟩, fun i ↦ hx.trans
      ((hs ξ (hTS hξ) η (hTS hη) hy ξ (hJ ξ)).2 _ (hf η (hTS hη) i))⟩
  by_cases hkl : 0 < k ∧ 0 < l
  · obtain ⟨U, hUS, V, hVS, huv, hU, hV⟩ := exists_split hS
    obtain ⟨_, ⟨ξ, hξ, rfl⟩, _, ⟨η, hη, rfl⟩, hlt, hval⟩ :=
      hc.2 k l hkl.1 hkl.2 (a '' U) (b '' V)
        (high a (fun ξ hξ ↦ (ha ξ hξ).2) hUS hU)
        (high b (fun ξ hξ ↦ (hb ξ hξ).2) hVS hV)
        (by rintro _ ⟨ξ, hξ, rfl⟩; exact (ha ξ (hUS hξ)).1)
        (by rintro _ ⟨η, hη, rfl⟩; exact (hb η (hVS hη)).1)
        (by rintro _ ⟨ξ, hξ, rfl⟩; exact hd ξ (hUS hξ)) M
    have hne : ξ ≠ η := fun h ↦ disjoint_left.mp huv hξ (h.symm ▸ hη)
    have hx := hUS hξ
    have hy := hVS hη
    refine ⟨ξ, hx, η, hy, hne.lt_or_gt.resolve_right ?_, fun i j ↦ ?_⟩
    · intro h
      let i : Fin k := ⟨0, hkl.1⟩
      let j : Fin l := ⟨0, hkl.2⟩
      exact (hlt i j).asymm ((hs η hy ξ hx h _ (Finset.sdiff_subset ((hb η hy).2 j))).2
        _ ((ha ξ hx).2 i))
    · rw [weight, ite_eq_left (hlt i j), hval i j]
  · obtain ⟨ξ, hξ⟩ := nonempty_of_not_bddAbove hS
    obtain ⟨η, hη, hlt⟩ := not_bddAbove_iff.mp hS ξ
    exact ⟨ξ, hξ, η, hη, hlt, fun i j ↦ (hkl ⟨i.pos, j.pos⟩).elim⟩

/-- Among any such choices an earlier element lies in the later neighborhood and is
supported strictly below the later index. -/
theorem exists_earlier (hc : RowConstant d c) (n : Ω → ℕ) (F : Ω → Finset Ω) (x : Ω → Rows)
    (hx : ∀ ξ, x ξ ∈ rowKernel d c (max (n ξ) (F ξ).card) (F ξ)) :
    ∃ ξ η, ξ < η ∧ (∀ α ∈ (x ξ).support, α < η) ∧ x ξ ∈ rowKernel d c (n η) (F η) := by
  classical
  let J : Ω → Finset Ω := fun ξ ↦ insert ξ ((x ξ).support ∪ F ξ)
  have hJ : ∀ ξ, ξ ∈ J ξ := fun ξ ↦ Finset.mem_insert_self _ _
  have hsup (ξ : Ω) : (x ξ).support ⊆ J ξ :=
    Finset.subset_union_left.trans (Finset.subset_insert _ _)
  have htest (ξ : Ω) : F ξ ⊆ J ξ :=
    Finset.subset_union_right.trans (Finset.subset_insert _ _)
  obtain ⟨R, S₀, hS₀, hsep⟩ := exists_separatedPetals J hJ
  obtain ⟨S₁, hs₁, hS₁, k, a, ha⟩ := thin_list hS₀ fun ξ ↦ (x ξ).support \ R
  obtain ⟨S₂, hs₂, hS₂, l, b, hb⟩ := thin_list hS₁ fun ξ ↦ F ξ \ R
  -- Fix the root, the row values, and the tests belonging to the root.
  let u := fun ξ i ↦ x ξ (a ξ i)
  obtain ⟨S, hs, hS, hconst⟩ := thin_constant hS₂ fun ξ ↦
    (n ξ, (fun r : R ↦ x ξ r), (fun r : R ↦ decide (r.val ∈ F ξ)), u ξ)
  simp only [Prod.mk.injEq] at hconst
  have ha' (ξ) (hξ : ξ ∈ S) := ha ξ (hs₂ (hs hξ))
  have hb' (ξ) (hξ : ξ ∈ S) := hb ξ (hs hξ)
  have hsep' := hsep.mono (hs.trans (hs₂.trans hs₁))
  -- Choose a color killing the row, uniformly over all later non-root tests.
  obtain ⟨ζ, hζ⟩ := nonempty_of_not_bddAbove hS
  have hu (i) : u ζ i ≠ 0 :=
    Finsupp.mem_support_iff.mp (Finset.sdiff_subset ((ha' ζ hζ).mem i))
  choose M hM using fun i ↦ exists_color (u ζ i) (hu i) 0
  have hd (ξ) (hξ : ξ ∈ S) (i) : l ≤ d (a ξ i) := by
    have hl : l ≤ (F ξ).card := by
      rw [← (hb' ξ hξ).card]
      exact Finset.card_le_card Finset.sdiff_subset
    exact hl.trans ((le_max_right (n ξ) _).trans
      ((hx ξ).1 _ (Finset.sdiff_subset ((ha' ξ hξ).mem i))))
  obtain ⟨ξ, hξ, η, hη, hlt, hw⟩ := match_rows hc hJ hS hsep' a b
    (fun ξ hξ ↦ ⟨(ha' ξ hξ).inj, fun i ↦
      Finset.sdiff_subset_sdiff (hsup ξ) (Finset.Subset.refl _) ((ha' ξ hξ).mem i)⟩)
    (fun ξ hξ ↦ ⟨(hb' ξ hξ).inj, fun j ↦
      Finset.sdiff_subset_sdiff (htest ξ) (Finset.Subset.refl _) ((hb' ξ hξ).mem j)⟩) hd M
  obtain ⟨hn, hr, hf, -⟩ := hconst ξ hξ η hη
  refine ⟨ξ, η, hlt, fun α hα ↦ (hsep' ξ hξ η hη hlt α (hsup ξ hα)).1, ?_, ?_⟩
  · intro α hα
    rw [← hn]
    exact (le_max_left _ _).trans ((hx ξ).1 α hα)
  intro β hβ
  by_cases hroot : β ∈ R
  · have heq := congrFun hf ⟨β, hroot⟩
    apply (hx ξ).2 β
    simpa only [decide_eq_true_eq] using heq.trans (decide_eq_true hβ)
  intro α
  by_cases hα : α ∈ R
  · rw [show x ξ α = x η α from congrFun hr ⟨α, hα⟩]
    exact (hx η).2 β hβ α
  by_cases hxα : α ∈ (x ξ).support
  · have hm : β ∈ Finset.univ.image (b η) := by
      rw [(hb' η hη).image_eq]
      exact Finset.mem_sdiff.mpr ⟨hβ, hroot⟩
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hm
    have hm' : α ∈ Finset.univ.image (a ξ) := by
      rw [(ha' ξ hξ).image_eq]
      exact Finset.mem_sdiff.mpr ⟨hxα, hα⟩
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hm'
    change dot (weight c (a ξ i) (b η j)) (u ξ i) = 0
    rw [hw i j, (hconst ξ hξ ζ hζ).2.2.2]
    exact hM i
  rw [Finsupp.notMem_support_iff.mp hxα, map_zero]

theorem tight_at_zero (hc : RowConstant d c) :
    letI := (kernelBasis d c).topology
    ∀ A : Set Rows, (0 : Rows) ∈ closure A →
      ∃ C ⊆ A, C.Countable ∧ (0 : Rows) ∈ closure C := by
  let := (kernelBasis d c).topology
  intro A hA
  by_contra h
  have bad (δ : Ω) : ∃ n F, ∀ x ∈ A, (∀ α ∈ x.support, α < δ) → x ∉ rowKernel d c n F := by
    by_contra! hbad
    refine h ⟨A ∩ {x | ∀ α ∈ x.support, α < δ}, inter_subset_left,
      (countable_below δ).mono inter_subset_right, (zero_mem_closure_kernel d c _).mpr ?_⟩
    intro n F
    obtain ⟨x, hx, hδ, hmem⟩ := hbad n F
    exact ⟨x, ⟨hx, hδ⟩, hmem⟩
  choose n F hmiss using bad
  choose x hxA hx using fun ξ ↦ (zero_mem_closure_kernel d c A).mp hA (max (n ξ) (F ξ).card) (F ξ)
  obtain ⟨ξ, η, -, hξη, hmem⟩ := exists_earlier hc n F x hx
  exact hmiss η _ (hxA ξ) hξη hmem

/-- Translation moves the countable witness from zero to the prescribed closure point. -/
theorem countablyTight_kernel (hc : RowConstant d c) :
    @CountablyTightSpace Rows (kernelBasis d c).topology := by
  let := (kernelBasis d c).topology
  have : IsTopologicalAddGroup Rows := (kernelBasis d c).isTopologicalAddGroup
  refine ⟨fun A x hx ↦ ?_⟩
  let e : Rows ≃ₜ Rows := Homeomorph.addLeft (-x)
  have he : e x = 0 := neg_add_cancel x
  have hz : 0 ∈ closure (e '' A) := by
    rw [← e.image_closure, ← he]
    exact mem_image_of_mem e hx
  obtain ⟨C, hC, hcount, hcl⟩ := tight_at_zero hc _ hz
  refine ⟨e.symm '' C, ?_, hcount.image _, ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, rfl⟩ := hC hy
    simpa only [e.symm_apply_apply] using hz
  · rw [← e.symm.image_closure]
    exact ⟨_, hcl, he ▸ e.symm_apply_apply x⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0473

end
end
end _Consolidated_003
