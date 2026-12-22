/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.Theorems.TinyBundle006
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp2150`

Consolidated from 12 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp2150/State.lean
section _Consolidated_001

/-!
# States of Simon's construction

A state is a pair of families of filters on `ℕ` indexed by finite sequences: the filters
`𝓕 φ` approximating the points and the filters `𝒢 φ` approximating the index ultrafilters.
The invariant asks that each `𝓕 φ` be the `𝒢 φ`-limit of its children and that all the filters
be independent for the linked matrix on the available columns. The proof of
`realization_infinite` is adapted from `row_pattern_infinite` in `Theorems/LinkedRowFilter.lean`,
written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters LinkedMatrix

/-- A fixed enumeration of the nodes of the linked matrix by the natural numbers. -/
def nodeEquiv : ℕ ≃ Node :=
  letI : Encodable Node := Encodable.ofCountable Node
  letI : Denumerable Node := Denumerable.ofEncodableOfInfinite Node
  (Denumerable.eqv Node).symm

/-- The continuum by continuum independent linked matrix, transported to `ℕ`. -/
def mat (x y : Index) (n : ℕ) : Set ℕ := nodeEquiv ⁻¹' entry x y n

theorem mat_mono (x y : Index) : Monotone (mat x y) :=
  fun _ _ h ↦ preimage_mono (entry_mono x y h)

theorem mat_finite_excess (y : Index) (n : ℕ) (E : Finset Index) (hE : E.card = n + 1) :
    (⋂ x ∈ E, mat x y n).Finite := by
  have h := (finite_excess_intersection y n E hE).preimage nodeEquiv.injective.injOn
  simpa only [mat, preimage_iInter₂] using h

/-- Every finite admissible pattern is realized by infinitely many natural numbers. -/
theorem realization_infinite (p : Pattern Index) : (p.realization mat).Infinite := by
  obtain ⟨K, hK⟩ := realizes_finite_pattern p.columns p.rows p.degree p.admissible
  let f (k : ℕ) : Node := (hK (k + K) (by omega)).choose
  have hf (k : ℕ) := (hK (k + K) (by omega)).choose_spec
  have hinj : Function.Injective f := by
    intro i j hij
    have he := congrArg Sigma.fst hij
    change (f i).1 = (f j).1 at he
    rw [(hf i).1, (hf j).1] at he
    omega
  have hinf : (range f).Infinite := infinite_range_of_injective hinj
  have hsub : range f ⊆ nodeEquiv '' p.realization mat := by
    rintro z ⟨k, rfl⟩
    refine ⟨nodeEquiv.symm (f k), ?_, by simp⟩
    intro y hy x hx
    simpa only [mat, mem_preimage, Equiv.apply_symm_apply] using (hf k).2 y hy x hx
  exact fun h ↦ hinf ((h.image _).subset hsub)

/-- The cofinite filter is independent on all columns. -/
theorem cofinite_independent : Independent mat (cofinite : Filter ℕ) univ := by
  intro p _
  rw [← frequently_iff_neBot]
  exact (realization_infinite p).frequently_cofinite

/-- A state: filters approximating the points and filters approximating the index
ultrafilters, both indexed by finite sequences. -/
abbrev State := (List ℕ → Filter ℕ) × (List ℕ → Filter ℕ)

/-- Simon's invariant: each point filter is the limit of its children along its index filter,
and all filters are independent on the available columns. -/
structure Inv (s : State) (I K : Set Index) : Prop where
  /-- The limit condition. -/
  lim : ∀ φ F, F ∈ s.1 φ → {j | F ∈ s.1 (φ ++ [j])} ∈ s.2 φ
  /-- The point filters are independent on the columns `I`. -/
  indepF : ∀ φ, Independent mat (s.1 φ) I
  /-- The index filters are independent on the columns `K`. -/
  indepG : ∀ φ, Independent mat (s.2 φ) K

theorem Inv.restrict {s : State} {I K I' K' : Set Index} (h : Inv s I K) (hI : I' ⊆ I)
    (hK : K' ⊆ K) : Inv s I' K' :=
  ⟨h.lim, fun φ ↦ (h.indepF φ).restrict hI, fun φ ↦ (h.indepG φ).restrict hK⟩

theorem State.le_iff {s t : State} : s ≤ t ↔ (∀ φ, s.1 φ ≤ t.1 φ) ∧ ∀ φ, s.2 φ ≤ t.2 φ := by
  simp only [Prod.le_def, Pi.le_def]

/-- A directed limit of states satisfying the invariant on common columns satisfies it. -/
theorem Inv.iInf {τ : Type} [Nonempty τ] (s : τ → State) {I K : Set Index}
    (hd : Directed (· ≥ ·) s) (h : ∀ t, Inv (s t) I K) : Inv (⨅ t, s t) I K := by
  have hd1 (φ : List ℕ) : Directed (· ≥ ·) (fun t ↦ (s t).1 φ) := by
    intro a b
    obtain ⟨c, hca, hcb⟩ := hd a b
    exact ⟨c, (State.le_iff.mp hca).1 φ, (State.le_iff.mp hcb).1 φ⟩
  have hd2 (φ : List ℕ) : Directed (· ≥ ·) (fun t ↦ (s t).2 φ) := by
    intro a b
    obtain ⟨c, hca, hcb⟩ := hd a b
    exact ⟨c, (State.le_iff.mp hca).2 φ, (State.le_iff.mp hcb).2 φ⟩
  have e1 (φ : List ℕ) : (⨅ t, s t).1 φ = ⨅ t, (s t).1 φ := by simp only [Prod.fst_iInf, iInf_apply]
  have e2 (φ : List ℕ) : (⨅ t, s t).2 φ = ⨅ t, (s t).2 φ := by simp only [Prod.snd_iInf, iInf_apply]
  refine ⟨fun φ F hF ↦ ?_, fun φ ↦ ?_, fun φ ↦ ?_⟩
  · rw [e1, mem_iInf_of_directed (hd1 φ)] at hF
    obtain ⟨t, ht⟩ := hF
    have hsub : {j | F ∈ (s t).1 (φ ++ [j])} ⊆ {j | F ∈ (⨅ t, s t).1 (φ ++ [j])} := by
      intro j hj
      change F ∈ (⨅ t, s t).1 (φ ++ [j])
      rw [e1]
      exact mem_iInf_of_mem t hj
    rw [e2]
    exact mem_iInf_of_mem t (mem_of_superset ((h t).lim φ F ht) hsub)
  · rw [e1]
    exact Independent.iInf (fun t ↦ (h t).indepF φ) (hd1 φ)
  · rw [e2]
    exact Independent.iInf (fun t ↦ (h t).indepG φ) (hd2 φ)

end TopologyByExample.OpenProblems.Solutions.TbeOp2150

end
end _Consolidated_001

-- Source: TbeOp2150/System.lean
section _Consolidated_002

/-!
# Simon systems of ultrafilters

A tree of ultrafilters on `ℕ` indexed by finite sequences, with the combinatorial properties
that Simon's construction provides.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters

/-- The data and properties of Simon's tree of ultrafilters: ultrafilters `x φ` on `ℕ`
indexed by finite sequences, separated level by level by the sets `A φ`, each `x φ` the
`y φ`-limit of its children `x (φ ++ [j])`, the `y φ` free OK ultrafilters, together with the
OK-type property `ok4` and the retraction-killing property `kill5`. -/
structure SimonSystem where
  /-- The points of the countable set. -/
  x : List ℕ → Ultrafilter ℕ
  /-- The ultrafilters on the indices of the children. -/
  y : List ℕ → Ultrafilter ℕ
  /-- The separating sets. -/
  A : List ℕ → Set ℕ
  /-- Each point contains its separating set. -/
  mem_A : ∀ φ, A φ ∈ x φ
  /-- Separating sets of children are nested in that of the parent. -/
  A_child : ∀ φ j, A (φ ++ [j]) ⊆ A φ
  /-- Separating sets of distinct sequences of equal length are disjoint. -/
  A_disjoint : ∀ φ ψ, φ.length = ψ.length → φ ≠ ψ → Disjoint (A φ) (A ψ)
  /-- Each point is the `y φ`-limit of its children. -/
  lim : ∀ φ F, F ∈ x φ → {j | F ∈ x (φ ++ [j])} ∈ y φ
  /-- The index ultrafilters are free. -/
  y_free : ∀ φ, (y φ : Filter ℕ) ≤ cofinite
  /-- The index ultrafilters are continuum-OK. -/
  y_ok : ∀ φ, IsOKUltrafilter LinkedMatrix.Index (y φ)
  /-- Simon's property (4), in the form used here. -/
  ok4 : ∀ (n0 : ℕ) (U : ℕ → Set ℕ), (∀ χ : List ℕ, χ.length < n0 → U 0 ∉ x χ) →
    (∀ (χ : List ℕ) (i k : ℕ), χ.length = n0 + i → i < k → U i ∈ x χ → U k ∈ x χ) →
    ∃ V : LinkedMatrix.Index → Set ℕ, (∀ χ, (∀ k, U k ∈ x χ) → ∀ α, V α ∈ x χ) ∧
      ∀ E : Finset LinkedMatrix.Index, E.Nonempty →
        (finiteIntersection V E \ decreasingSequence U E.card).Finite
  /-- Simon's property (5): every map into the tree misses most children somewhere. -/
  kill5 : ∀ g : ℕ → List ℕ, ∃ (T : Set ℕ) (n1 : ℕ), (∃ ψ, T ∈ x ψ) ∧
    ∀ φ : List ℕ, n1 ≤ φ.length → {j | φ ++ [j] ∉ g '' T} ∈ y φ

end TopologyByExample.OpenProblems.Solutions.TbeOp2150

end
end _Consolidated_002

-- Source: TbeOp2150/Decide.lean
section _Consolidated_003

/-!
# Deciding a subset of `ℕ` in all point filters at once

This is Simon's Lemma 1.5, proved through a least fixed point. The sequences at which the set
`M` must be refused form the least set `R` containing those where `M` is incompatible with the
point filter, and containing every `φ` whose index filter is incompatible with the children
outside `R`. Putting the complement of `M` at the members of `R` and `M` elsewhere costs only
countably many columns.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters LinkedMatrix

theorem indep_mono_filter {F G : Filter ℕ} {K : Set Index} (h : Independent mat F K)
    (hFG : F ≤ G) : Independent mat G K :=
  fun p hp ↦ (h p hp).mono (inf_le_inf_right _ hFG)

theorem exists_mem_inter_of_mem_inf {f : Filter ℕ} {L U : Set ℕ} (hU : U ∈ f ⊓ 𝓟 L) :
    ∃ F ∈ f, F ∩ L ⊆ U :=
  ⟨{x | x ∈ L → x ∈ U}, mem_inf_principal.mp hU, fun _ hx ↦ hx.1 hx.2⟩

/-- A subset of `ℕ` can be decided in every point filter, at a countable cost in columns. -/
theorem Inv.decide {s : State} {I K : Set Index} (h : Inv s I K) (M : Set ℕ) :
    ∃ t ≤ s, ∃ DI DK : Set Index, DI.Countable ∧ DK.Countable ∧ Inv t (I \ DI) (K \ DK) ∧
      ∀ φ, M ∈ t.1 φ ∨ Mᶜ ∈ t.1 φ := by
  classical
  let Ref0 : Set (List ℕ) := {φ | ¬ Independent mat (s.1 φ ⊓ 𝓟 M) I}
  let T : Set (List ℕ) →o Set (List ℕ) :=
    ⟨fun R ↦ Ref0 ∪ {φ | ¬ Independent mat (s.2 φ ⊓ 𝓟 {j | φ ++ [j] ∉ R}) K}, by
      intro R R' hRR' φ hφ
      rcases hφ with hφ | hφ
      · exact Or.inl hφ
      · refine Or.inr fun hind ↦ hφ (indep_mono_filter hind ?_)
        exact inf_le_inf_left _ (principal_mono.mpr fun j hj hjR ↦ hj (hRR' hjR))⟩
  let Ref := OrderHom.lfp T
  have hfix : T Ref = Ref := OrderHom.map_lfp T
  have hRef0 : Ref0 ⊆ Ref := fun φ hφ ↦ hfix ▸ Or.inl hφ
  -- the columns spent on the members of `Ref0`
  have hrej (φ : List ℕ) (hφ : φ ∈ Ref0) := (h.indepF φ).reject M hφ
  let dI (φ : List ℕ) : Finset Index := if hφ : φ ∈ Ref0 then (hrej φ hφ).choose_spec.choose else ∅
  let DI : Set Index := ⋃ φ, (dI φ : Set Index)
  have hDI : DI.Countable := countable_iUnion fun φ ↦ (dI φ).countable_toSet
  let Gd : Set (List ℕ) := {φ | Independent mat (s.1 φ ⊓ 𝓟 Mᶜ) (I \ DI)}
  have hRef0Gd : Ref0 ⊆ Gd := by
    intro φ hφ
    obtain ⟨hGF, -, hG, hMG⟩ := (hrej φ hφ).choose_spec.choose_spec
    set G := (hrej φ hφ).choose
    refine indep_mono_filter (hG.restrict ?_) (le_inf hGF (le_principal_iff.mpr hMG))
    intro x hx
    refine ⟨hx.1, fun hxd ↦ hx.2 (mem_iUnion.mpr ⟨φ, ?_⟩)⟩
    simpa [dI, hφ] using hxd
  -- the columns spent on the index filters
  let W : Set (List ℕ) :=
    {φ | ¬ Independent mat (s.2 φ ⊓ 𝓟 {j | φ ++ [j] ∉ Ref ∩ Gd}) K}
  have hrejW (φ : List ℕ) (hφ : φ ∈ W) := (h.indepG φ).reject _ hφ
  let dK (φ : List ℕ) : Finset Index := if hφ : φ ∈ W then (hrejW φ hφ).choose_spec.choose else ∅
  let DK : Set Index := ⋃ φ, (dK φ : Set Index)
  have hDK : DK.Countable := countable_iUnion fun φ ↦ (dK φ).countable_toSet
  have hW (φ : List ℕ) (hφ : φ ∈ W) :
      Independent mat (s.2 φ ⊓ 𝓟 {j | φ ++ [j] ∈ Ref ∩ Gd}) (K \ DK) := by
    obtain ⟨hGF, -, hG, hMG⟩ := (hrejW φ hφ).choose_spec.choose_spec
    set G := (hrejW φ hφ).choose
    refine indep_mono_filter (hG.restrict ?_) (le_inf hGF (le_principal_iff.mpr ?_))
    · intro x hx
      refine ⟨hx.1, fun hxd ↦ hx.2 (mem_iUnion.mpr ⟨φ, ?_⟩)⟩
      simpa [dK, hφ] using hxd
    · convert hMG using 1
      ext j
      simp only [mem_inter_iff, mem_ofPred_eq, not_and, mem_compl_iff, not_imp, Decidable.not_not]
  -- every refused sequence accepts the complement
  have hRefGd : Ref ⊆ Gd := by
    have hle : T (Ref ∩ Gd) ≤ Ref ∩ Gd := by
      intro φ hφ
      refine ⟨hfix ▸ T.mono inter_subset_left hφ, ?_⟩
      rcases hφ with hφ | hφ
      · exact hRef0Gd hφ
      · intro q hq
        rw [inf_principal_neBot_iff]
        intro U hU
        obtain ⟨F, hF, hFU⟩ := exists_mem_inter_of_mem_inf hU
        have hne := (hW φ hφ).neBot
        rw [inf_principal_neBot_iff] at hne
        obtain ⟨j, hjF, -, hjG⟩ := hne _ (h.lim φ F hF)
        have hq' := hjG q hq
        rw [inf_principal_neBot_iff] at hq'
        obtain ⟨z, hz, hzq⟩ := hq' (F ∩ Mᶜ) (inter_mem_inf hjF (mem_principal_self _))
        exact ⟨z, hFU hz, hzq⟩
    exact fun φ hφ ↦ (OrderHom.lfp_le T hle hφ).2
  have hRG : Ref ∩ Gd = Ref := inter_eq_left.mpr hRefGd
  -- the new state
  let L (φ : List ℕ) : Set ℕ := if φ ∈ Ref then Mᶜ else M
  let J (φ : List ℕ) : Set ℕ := {j | φ ++ [j] ∈ Ref ↔ φ ∈ Ref}
  refine ⟨(fun φ ↦ s.1 φ ⊓ 𝓟 (L φ), fun φ ↦ s.2 φ ⊓ 𝓟 (J φ)),
    State.le_iff.mpr ⟨fun φ ↦ inf_le_left, fun φ ↦ inf_le_left⟩, DI, DK, hDI, hDK,
    ⟨?_, ?_, ?_⟩, ?_⟩
  · intro φ F' hF'
    obtain ⟨F, hF, hFF'⟩ := exists_mem_inter_of_mem_inf hF'
    refine mem_of_superset (inter_mem_inf (h.lim φ F hF) (mem_principal_self (J φ))) ?_
    rintro j ⟨hjF, hjJ⟩
    have hL : L (φ ++ [j]) = L φ := by simp only [L, show (φ ++ [j] ∈ Ref ↔ φ ∈ Ref) from hjJ]
    change F' ∈ s.1 (φ ++ [j]) ⊓ 𝓟 (L (φ ++ [j]))
    rw [hL]
    exact mem_of_superset (inter_mem_inf hjF (mem_principal_self _)) hFF'
  · intro φ
    by_cases hR : φ ∈ Ref
    · change Independent mat (s.1 φ ⊓ 𝓟 (L φ)) _
      rw [show L φ = Mᶜ by simp [L, hR]]
      exact hRefGd hR
    · have h0 : φ ∉ Ref0 := fun h0 ↦ hR (hRef0 h0)
      change Independent mat (s.1 φ ⊓ 𝓟 (L φ)) _
      rw [show L φ = M by simp [L, hR]]
      exact (not_not.mp h0).restrict sdiff_subset
  · intro φ
    by_cases hR : φ ∈ Ref
    · by_cases h0 : φ ∈ Ref0
      · have h0' := h0
        simp only [Ref0, Independent] at h0'
        push Not at h0'
        obtain ⟨p, hp, hbad⟩ := h0'
        replace hbad : (M ∩ p.realization mat)ᶜ ∈ s.1 φ := by
          rw [← inf_principal_eq_bot, ← inf_principal, ← inf_assoc]
          simpa only using hbad
        have hsub : {j | (M ∩ p.realization mat)ᶜ ∈ s.1 (φ ++ [j])} ⊆ J φ := by
          intro j hj
          have : φ ++ [j] ∈ Ref0 := by
            intro hind
            have hb : s.1 (φ ++ [j]) ⊓ 𝓟 M ⊓ 𝓟 (p.realization mat) = ⊥ := by
              rw [inf_assoc, inf_principal, inf_principal_eq_bot]
              exact hj
            exact (hind p hp).ne hb
          exact iff_of_true (hRef0 this) hR
        have hJ : J φ ∈ s.2 φ := mem_of_superset (h.lim φ _ hbad) hsub
        change Independent mat (s.2 φ ⊓ 𝓟 (J φ)) _
        rw [inf_of_le_left (le_principal_iff.mpr hJ)]
        exact (h.indepG φ).restrict sdiff_subset
      · have hφ : φ ∈ T Ref := hfix.symm ▸ hR
        rcases hφ with hφ | hφ
        · exact absurd hφ h0
        · have hφW : φ ∈ W := by simpa [W, hRG] using hφ
          have := hW φ hφW
          rw [hRG] at this
          convert this using 3
          ext j
          simp only [hR, iff_true, mem_ofPred_eq, J]
    · have hφ : φ ∉ T Ref := hfix.symm ▸ hR
      have hφ2 : Independent mat (s.2 φ ⊓ 𝓟 {j | φ ++ [j] ∉ Ref}) K := by
        by_contra hc
        exact hφ (Or.inr hc)
      convert hφ2.restrict sdiff_subset using 3
      ext j
      simp only [hR, iff_false, mem_ofPred_eq, J]
  · intro φ
    by_cases hR : φ ∈ Ref
    · exact Or.inr (by simpa [L, hR] using mem_inf_of_right (mem_principal_self (L φ)))
    · exact Or.inl (by simpa [L, hR] using mem_inf_of_right (mem_principal_self (L φ)))

end TopologyByExample.OpenProblems.Solutions.TbeOp2150

end
end _Consolidated_003

-- Source: TbeOp2150/Engine.lean
section _Consolidated_004

/-!
# A well-ordered recursion of states with countable column costs

Each stage extends the state built so far, spending countably many columns. If every proper
initial segment of the stages has fewer than continuum many members, fewer than continuum many
columns have been spent before each stage, and directed limits preserve the invariant. The
structure follows Kunen's recursion as organised in `Theorems/LinkedFilterRecursion.lean`, and
the recursion code (stages, history invariants, the fixed point and its induction) is adapted
from that file, which was written by Codex (OpenAI's AI model) under the direction of
David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters LinkedMatrix

/-- The data retained after one stage: the state and the columns spent at that stage. -/
structure StageData where
  /-- The state after this stage. -/
  state : State
  /-- The point-filter columns spent at this stage. -/
  spentI : Set Index
  /-- The index-filter columns spent at this stage. -/
  spentK : Set Index

/-- The hypotheses of a recursion over a well-ordered set of stages. -/
structure Recursion (Stage : Type) [LinearOrder Stage] where
  /-- The initial state. -/
  init : State
  /-- The initially available point-filter columns. -/
  I₀ : Set Index
  /-- The initially available index-filter columns. -/
  K₀ : Set Index
  inv_init : Inv init I₀ K₀
  smallI : #(I₀ᶜ : Set Index) < 𝔠
  smallK : #(K₀ᶜ : Set Index) < 𝔠
  small_Iio : ∀ a : Stage, #(Iio a) < 𝔠
  /-- The requirement of each stage. -/
  Req : Stage → State → Prop
  step : ∀ (a : Stage) (s : State) (I K : Set Index), Inv s I K → #(Iᶜ : Set Index) < 𝔠 →
    #(Kᶜ : Set Index) < 𝔠 → ∃ t ≤ s, ∃ DI DK : Set Index, DI.Countable ∧ DK.Countable ∧
      Inv t (I \ DI) (K \ DK) ∧ Req a t

namespace Recursion

variable {Stage : Type} [LinearOrder Stage] (R : Recursion Stage)

/-- The point-filter columns spent before a stage. -/
def usedI {a : Stage} (old : Iio a → StageData) : Set Index := ⋃ b, (old b).spentI

/-- The index-filter columns spent before a stage. -/
def usedK {a : Stage} (old : Iio a → StageData) : Set Index := ⋃ b, (old b).spentK

/-- The invariants of an earlier history. -/
structure Good {a : Stage} (old : Iio a → StageData) : Prop where
  le_init : ∀ b, (old b).state ≤ R.init
  antitone : ∀ b c, b ≤ c → (old c).state ≤ (old b).state
  countI : ∀ b, (old b).spentI.Countable
  countK : ∀ b, (old b).spentK.Countable
  inv : ∀ b, Inv (old b).state (R.I₀ \ usedI old) (R.K₀ \ usedK old)

/-- The state at the start of a stage. -/
def past {a : Stage} (old : Iio a → StageData) : State :=
  ⨅ b : Option (Iio a), b.elim R.init (fun b ↦ (old b).state)

theorem Good.directed {a : Stage} {old : Iio a → StageData} (h : R.Good old) :
    Directed (· ≥ ·) (fun b : Option (Iio a) ↦ b.elim R.init (fun b ↦ (old b).state)) := by
  intro b c
  cases b with
  | none =>
    cases c with
    | none => exact ⟨none, le_rfl, le_rfl⟩
    | some c => exact ⟨some c, h.le_init c, le_rfl⟩
  | some b =>
    cases c with
    | none => exact ⟨some b, le_rfl, h.le_init b⟩
    | some c =>
      rcases le_total b c with hbc | hcb
      · exact ⟨some c, h.antitone b c hbc, le_rfl⟩
      · exact ⟨some b, le_rfl, h.antitone c b hcb⟩

theorem Good.inv_past {a : Stage} {old : Iio a → StageData} (h : R.Good old) :
    Inv (R.past old) (R.I₀ \ usedI old) (R.K₀ \ usedK old) := by
  apply Inv.iInf _ h.directed
  intro b
  cases b with
  | none => exact R.inv_init.restrict sdiff_subset sdiff_subset
  | some b => exact h.inv b

theorem small_used (R : Recursion Stage) {a : Stage} (S : Iio a → Set Index)
    (hS : ∀ b, (S b).Countable) :
    #(⋃ b, S b) < 𝔠 := by
  have hi : (⨆ b : Iio a, #(S b)) ≤ ℵ₀ := ciSup_le' fun b ↦ (hS b).le_aleph0
  have hb : #(⋃ b, S b) ≤ #(Iio a) * ℵ₀ :=
    (mk_iUnion_le S).trans (by gcongr)
  exact hb.trans_lt (mul_lt_of_lt aleph0_le_continuum (R.small_Iio a) aleph0_lt_continuum)

theorem small_compl_diff {I U : Set Index} (hI : #(Iᶜ : Set Index) < 𝔠) (hU : #U < 𝔠) :
    #((I \ U)ᶜ : Set Index) < 𝔠 := by
  rw [compl_sdiff]
  exact (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum hU hI)

/-- The guarantees of one completed stage. -/
structure StepProperty (a : Stage) (old : Iio a → StageData) (d : StageData) : Prop where
  le_init : d.state ≤ R.init
  le_past : ∀ b, d.state ≤ (old b).state
  countI : d.spentI.Countable
  countK : d.spentK.Countable
  inv : Inv d.state ((R.I₀ \ usedI old) \ d.spentI) ((R.K₀ \ usedK old) \ d.spentK)
  req : R.Req a d.state

theorem exists_step (a : Stage) (old : Iio a → StageData) (h : R.Good old) :
    ∃ d : StageData, R.StepProperty a old d := by
  obtain ⟨t, ht, DI, DK, hDI, hDK, hinv, hreq⟩ := R.step a (R.past old) _ _ h.inv_past
    (small_compl_diff R.smallI (R.small_used _ h.countI))
    (small_compl_diff R.smallK (R.small_used _ h.countK))
  exact ⟨⟨t, DI, DK⟩, ht.trans (iInf_le _ none), fun b ↦ ht.trans (iInf_le _ (some b)),
    hDI, hDK, hinv, hreq⟩

variable [WellFoundedLT Stage]

/-- One recursion step; the fallback is unused on the constructed history. -/
def stepData (a : Stage) (old : Iio a → StageData) : StageData := by
  classical
  exact if h : R.Good old then (R.exists_step a old h).choose else ⟨R.init, ∅, ∅⟩

omit [WellFoundedLT Stage] in
theorem stepData_spec (a : Stage) (old : Iio a → StageData) (h : R.Good old) :
    R.StepProperty a old (R.stepData a old) := by
  simpa only [stepData, dite_eq_left h] using (R.exists_step a old h).choose_spec

/-- The sequence of stages. -/
def stages : Stage → StageData :=
  wellFounded_lt.fix fun a old ↦ R.stepData a (fun b : Iio a ↦ old b b.property)

theorem stages_eq (a : Stage) :
    R.stages a = R.stepData a (fun b : Iio a ↦ R.stages b) := by
  rw [stages, WellFounded.fix_eq]

theorem stages_spec (a : Stage) :
    R.StepProperty a (fun b : Iio a ↦ R.stages b) (R.stages a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : Stage → Stage → Prop)).induction
    with
  | h a ih =>
    have hh : R.Good (fun b : Iio a ↦ R.stages b) := by
      refine ⟨fun b ↦ (ih b b.property).le_init, ?_, fun b ↦ (ih b b.property).countI,
        fun b ↦ (ih b b.property).countK, ?_⟩
      · intro b c hbc
        rcases lt_or_eq_of_le hbc with hbc | rfl
        · exact (ih c c.property).le_past ⟨b, hbc⟩
        · exact le_rfl
      · intro b
        apply (ih b b.property).inv.restrict
        · intro x ⟨hx0, hx⟩
          refine ⟨⟨hx0, fun hbad ↦ ?_⟩, fun hbad ↦ hx (mem_iUnion.mpr ⟨b, hbad⟩)⟩
          obtain ⟨c, hc⟩ := mem_iUnion.mp hbad
          exact hx (mem_iUnion.mpr ⟨⟨c, lt_trans c.property b.property⟩, hc⟩)
        · intro x ⟨hx0, hx⟩
          refine ⟨⟨hx0, fun hbad ↦ ?_⟩, fun hbad ↦ hx (mem_iUnion.mpr ⟨b, hbad⟩)⟩
          obtain ⟨c, hc⟩ := mem_iUnion.mp hbad
          exact hx (mem_iUnion.mpr ⟨⟨c, lt_trans c.property b.property⟩, hc⟩)
    rw [R.stages_eq a]
    exact R.stepData_spec a _ hh

theorem stages_antitone : Antitone (fun a ↦ (R.stages a).state) := by
  intro a b hab
  rcases lt_or_eq_of_le hab with hab | rfl
  · exact (R.stages_spec b).le_past ⟨a, hab⟩
  · exact le_rfl

/-- All point-filter columns ever spent. -/
def totalI : Set Index := ⋃ a, (R.stages a).spentI

/-- All index-filter columns ever spent. -/
def totalK : Set Index := ⋃ a, (R.stages a).spentK

/-- The final state. -/
def result : State := ⨅ a, (R.stages a).state

theorem result_le (a : Stage) : R.result ≤ (R.stages a).state := iInf_le _ a

theorem result_le_init [Nonempty Stage] : R.result ≤ R.init :=
  (R.result_le (Classical.arbitrary Stage)).trans (R.stages_spec _).le_init

theorem req (a : Stage) : R.Req a (R.stages a).state := (R.stages_spec a).req

theorem inv_result [Nonempty Stage] : Inv R.result (R.I₀ \ R.totalI) (R.K₀ \ R.totalK) := by
  apply Inv.iInf _ R.stages_antitone.directed_ge
  intro a
  apply (R.stages_spec a).inv.restrict
  · intro x ⟨hx0, hx⟩
    refine ⟨⟨hx0, fun hbad ↦ ?_⟩, fun hbad ↦ hx (mem_iUnion.mpr ⟨a, hbad⟩)⟩
    obtain ⟨c, hc⟩ := mem_iUnion.mp hbad
    exact hx (mem_iUnion.mpr ⟨c, hc⟩)
  · intro x ⟨hx0, hx⟩
    refine ⟨⟨hx0, fun hbad ↦ ?_⟩, fun hbad ↦ hx (mem_iUnion.mpr ⟨a, hbad⟩)⟩
    obtain ⟨c, hc⟩ := mem_iUnion.mp hbad
    exact hx (mem_iUnion.mpr ⟨c, hc⟩)

theorem totalI_countable [Countable Stage] : R.totalI.Countable :=
  countable_iUnion fun a ↦ (R.stages_spec a).countI

theorem totalK_countable [Countable Stage] : R.totalK.Countable :=
  countable_iUnion fun a ↦ (R.stages_spec a).countK

end Recursion

end TopologyByExample.OpenProblems.Solutions.TbeOp2150

end
end _Consolidated_004

-- Source: TbeOp2150/Initial.lean
section _Consolidated_005

/-!
# The initial state of Simon's construction

Countably many columns of the linked matrix, used with linking degree one, give for each
level `n` a sequence of pairwise disjoint sets `P n j`. Intersecting along a finite sequence
gives the separating sets `sep φ`. The initial point filter at `φ` is generated by the unions of
`sep (φ ++ [j])` over cofinite sets of `j`, and the initial index filters are cofinite. The
remaining columns stay independent.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters LinkedMatrix

/-- The countably many columns (and rows) reserved for the separating sets. -/
def emb (n : ℕ) : Index := fun i ↦ decide (i = n)

theorem emb_injective : Function.Injective emb := by
  intro m n h
  have := congrFun h m
  simpa only [emb, decide_true, true_eq_decide_iff] using this

/-- The `j`th piece of the level-`n` partition. -/
def piece (n j : ℕ) : Set ℕ := mat (emb j) (emb n) 1 \ ⋃ i ∈ Iio j, mat (emb i) (emb n) 1

theorem piece_disjoint (n : ℕ) {a b : ℕ} (hab : a ≠ b) : Disjoint (piece n a) (piece n b) := by
  wlog h : a < b generalizing a b
  · exact (this hab.symm (lt_of_le_of_ne (not_lt.mp h) hab.symm)).symm
  rw [Set.disjoint_left]
  intro z hza hzb
  exact hzb.2 (mem_biUnion (show a ∈ Iio b from h) hza.1)

/-- The separating set of a finite sequence. -/
def sep (φ : List ℕ) : Set ℕ := {z | ∀ (i : ℕ) (h : i < φ.length), z ∈ piece i φ[i]}

theorem sep_child (φ : List ℕ) (j : ℕ) : sep (φ ++ [j]) ⊆ sep φ := by
  intro z hz i hi
  have := hz i (by simp; omega)
  rwa [List.getElem_append_left hi] at this

theorem sep_disjoint {φ ψ : List ℕ} (hl : φ.length = ψ.length) (hne : φ ≠ ψ) :
    Disjoint (sep φ) (sep ψ) := by
  have : ∃ (i : ℕ) (h : i < φ.length), φ[i] ≠ ψ[i]'(hl ▸ h) := by
    by_contra hc
    push Not at hc
    exact hne (List.ext_getElem hl fun i h1 _ ↦ hc i h1)
  obtain ⟨i, hi, hne'⟩ := this
  rw [Set.disjoint_left]
  intro z hz hz'
  exact Set.disjoint_left.mp (piece_disjoint i hne') (hz i hi) (hz' i (hl ▸ hi))

/-- The columns not reserved for the separating sets. -/
def freeCols : Set Index := (range emb)ᶜ

/-- The pattern recording the pieces met by a finite sequence. -/
def sepPattern (ψ : List ℕ) : Pattern Index := by
  classical
  exact ⟨(Finset.range ψ.length).image emb,
    fun y ↦ if y ∈ (Finset.range ψ.length).image emb then
      {emb (ψ.getD (Function.invFun emb y) 0)} else ∅,
    fun _ ↦ 1, fun y _ ↦ by split_ifs; simp⟩

theorem mem_mat_of_sepPattern {ψ : List ℕ} {z : ℕ} (hz : z ∈ (sepPattern ψ).realization mat)
    (i : ℕ) (hi : i < ψ.length) : z ∈ mat (emb ψ[i]) (emb i) 1 := by
  classical
  have hc : emb i ∈ (sepPattern ψ).columns := by
    simp only [sepPattern]
    exact Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr hi, rfl⟩
  have hr : emb ψ[i] ∈ (sepPattern ψ).rows (emb i) := by
    simp only [sepPattern] at hc ⊢
    simp only [hc, ↓reduceIte, Function.leftInverse_invFun emb_injective i,
        List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi, Option.getD_some,
        Finset.mem_singleton]
  exact hz (emb i) hc (emb ψ[i]) hr

/-- The finite exceptional set outside which the pattern lands in the separating set. -/
def sepBad (ψ : List ℕ) : Set ℕ :=
  ⋃ i ∈ Iio ψ.length, ⋃ i' ∈ Iio (ψ.getD i 0),
    (mat (emb i') (emb i) 1 ∩ mat (emb (ψ.getD i 0)) (emb i) 1)

theorem sepBad_finite (ψ : List ℕ) : (sepBad ψ).Finite := by
  classical
  refine (finite_Iio _).biUnion fun i _ ↦ (finite_Iio _).biUnion fun i' hi' ↦ ?_
  have hne : i' ≠ ψ.getD i 0 := ne_of_lt hi'
  have hcard : ({emb i', emb (ψ.getD i 0)} : Finset Index).card = 1 + 1 := by
    rw [Finset.card_pair (fun h ↦ hne (emb_injective h))]
  have := mat_finite_excess (emb i) 1 _ hcard
  refine this.subset ?_
  intro z hz
  simp only [Finset.mem_insert, Finset.mem_singleton, mem_iInter]
  rintro x (rfl | rfl)
  · exact hz.1
  · exact hz.2

theorem sep_of_pattern {ψ : List ℕ} {z : ℕ} (hz : z ∈ (sepPattern ψ).realization mat)
    (hb : z ∉ sepBad ψ) : z ∈ sep ψ := by
  intro i hi
  refine ⟨mem_mat_of_sepPattern hz i hi, fun h ↦ hb ?_⟩
  obtain ⟨i', hi', hz'⟩ := mem_iUnion₂.mp h
  refine mem_iUnion₂.mpr ⟨i, hi, mem_iUnion₂.mpr ⟨i', ?_, hz', ?_⟩⟩
  · simpa only [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi, Option.getD_some,
      mem_Iio] using hi'
  · simpa only [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi,
      Option.getD_some] using mem_mat_of_sepPattern hz i hi

/-- Every pattern on the free columns meets every separating set. -/
theorem sep_inter_nonempty (ψ : List ℕ) (p : Pattern Index)
    (hp : (p.columns : Set Index) ⊆ freeCols) : (sep ψ ∩ p.realization mat).Nonempty := by
  classical
  have hd : Disjoint p.columns (sepPattern ψ).columns := by
    rw [Finset.disjoint_left]
    intro y hy hy'
    simp only [sepPattern] at hy'
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hy'
    exact hp hy ⟨i, rfl⟩
  obtain ⟨z, hz, hzb⟩ :=
    ((realization_infinite (p.combine (sepPattern ψ))).sdiff (sepBad_finite ψ)).nonempty
  rw [Pattern.realization_combine _ _ hd] at hz
  exact ⟨z, sep_of_pattern hz.2 hzb, hz.1⟩

/-- The initial point filter at `φ`. -/
def initF (φ : List ℕ) : Filter ℕ := (cofinite : Filter ℕ).bind fun j ↦ 𝓟 (sep (φ ++ [j]))

theorem mem_initF {φ : List ℕ} {F : Set ℕ} :
    F ∈ initF φ ↔ ∀ᶠ j in cofinite, sep (φ ++ [j]) ⊆ F := by
  rw [initF, mem_bind']
  rfl

theorem sep_mem_initF (φ : List ℕ) : sep φ ∈ initF φ :=
  mem_initF.mpr (Eventually.of_forall fun j ↦ sep_child φ j)

/-- The initial state. -/
def initState : State := (initF, fun _ ↦ cofinite)

theorem inv_initState : Inv initState freeCols univ := by
  refine ⟨fun φ F hF ↦ ?_, fun φ p hp ↦ ?_, fun φ ↦ cofinite_independent⟩
  · change {j | F ∈ initF (φ ++ [j])} ∈ (cofinite : Filter ℕ)
    refine mem_of_superset (mem_initF.mp hF) fun j hj ↦ ?_
    exact mem_initF.mpr (Eventually.of_forall fun k ↦ (sep_child _ k).trans hj)
  · change NeBot (initF φ ⊓ 𝓟 (p.realization mat))
    rw [inf_principal_neBot_iff]
    intro F hF
    obtain ⟨j, hj⟩ := (mem_initF.mp hF).exists
    obtain ⟨z, hz, hzp⟩ := sep_inter_nonempty (φ ++ [j]) p hp
    exact ⟨z, hj hz, hzp⟩

theorem small_freeCols : #(freeColsᶜ : Set Index) < 𝔠 := by
  rw [freeCols, compl_compl]
  exact (mk_range_le.trans mk_nat.le).trans_lt aleph0_lt_continuum

end TopologyByExample.OpenProblems.Solutions.TbeOp2150

end
end _Consolidated_005

-- Source: TbeOp2150/Steps.lean
section _Consolidated_006

/-!
# The OK step, the index-filter step and the killing step

These are Simon's Lemmas 1.6, 1.8 and 1.9 for states satisfying the invariant. Lemma 1.6 adjoins
Kunen's OK refinement of a sequence to the point filters containing the whole sequence; Lemma
1.8 resolves a sequence in every index filter; Lemma 1.9 either adjoins to every point filter
the preimages, under a map `g : ℕ → List ℕ`, of sets of children described by one column, or
adds one pattern to all point filters so that `g` misses most children above some level.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters LinkedMatrix

theorem mem_adjoinFamily_iff {ι : Type*} {F : Filter ℕ} {V : ι → Set ℕ} {s : Set ℕ} :
    s ∈ adjoinFamily F V ↔ ∃ E : Finset ι, ∃ t ∈ F, t ∩ finiteIntersection V E ⊆ s := by
  classical
  rw [adjoinFamily, mem_iInf_of_directed (finiteIntersection_directed F V)]
  refine exists_congr fun E ↦ ⟨fun h ↦ ?_, fun ⟨t, ht, hts⟩ ↦ ?_⟩
  · exact ⟨_, mem_inf_principal.mp h, fun x hx ↦ hx.1 hx.2⟩
  · exact mem_inf_principal.mpr (mem_of_superset ht fun x hx hV ↦ hts ⟨hx, hV⟩)

theorem finiteIntersection_mem_adjoinFamily {ι : Type*} (F : Filter ℕ) (V : ι → Set ℕ)
    (E : Finset ι) : finiteIntersection V E ∈ adjoinFamily F V :=
  mem_adjoinFamily_iff.mpr ⟨E, univ, univ_mem, fun _ hx ↦ hx.2⟩

/-- The hypotheses of the OK step, evaluated in a state. -/
def StageHyp (s : State) (n0 : ℕ) (U : ℕ → Set ℕ) : Prop :=
  (∀ χ : List ℕ, χ.length < n0 → U 0 ∉ s.1 χ) ∧
    ∀ (χ : List ℕ) (i k : ℕ), χ.length = n0 + i → i < k → U i ∈ s.1 χ → U k ∈ s.1 χ

/-- Simon's Lemma 1.6: the OK refinement of a sequence can be adjoined to every point filter
containing the sequence, at the cost of one column. -/
theorem Inv.okStep {s : State} {I K : Set Index} (h : Inv s I K) (hI : I.Nonempty) {n0 : ℕ}
    {U : ℕ → Set ℕ} (hyp : StageHyp s n0 U) :
    ∃ t ≤ s, ∃ β : Index, Inv t (I \ {β}) K ∧ ∃ V : Index → Set ℕ,
      (∀ χ, (∀ k, U k ∈ s.1 χ) → ∀ α, V α ∈ t.1 χ) ∧
      ∀ E : Finset Index, E.Nonempty →
        (finiteIntersection V E \ decreasingSequence U E.card).Finite := by
  classical
  obtain ⟨β, hβ⟩ := hI
  let V := okaySets mat β (decreasingSequence U)
  let D : Set (List ℕ) := {χ | ∀ k, U k ∈ s.1 χ}
  have hD (χ : List ℕ) (hχ : χ ∈ D) : {j | χ ++ [j] ∈ D} ∈ s.2 χ := by
    have hlen : n0 ≤ χ.length := by
      by_contra hc
      exact hyp.1 χ (by omega) (hχ 0)
    obtain ⟨i, hi⟩ : ∃ i, χ.length = n0 + i := ⟨χ.length - n0, by omega⟩
    refine mem_of_superset (h.lim χ _ (decreasingSequence_mem hχ (i + 1))) ?_
    intro j hj k
    by_cases hk : k ≤ i + 1
    · exact mem_of_superset hj fun _ hz ↦ mem_iInter₂.mp hz k hk
    · exact hyp.2 (χ ++ [j]) (i + 1) k (by simp; omega) (by omega)
        (mem_of_superset hj (decreasingSequence_subset U _))
  let t : State := (fun χ ↦ if χ ∈ D then adjoinFamily (s.1 χ) V else s.1 χ, s.2)
  have ht1 (χ : List ℕ) : t.1 χ ≤ s.1 χ := by
    by_cases hχ : χ ∈ D
    · simpa [t, hχ] using adjoinFamily_le (s.1 χ) V
    · simp [t, hχ]
  refine ⟨t, State.le_iff.mpr ⟨ht1, fun _ ↦ le_rfl⟩, β, ⟨?_, ?_, h.indepG⟩, V, ?_, ?_⟩
  · intro χ F' hF'
    by_cases hχ : χ ∈ D
    · simp only [t, hχ, ite_true] at hF'
      obtain ⟨E, u, hu, huF⟩ := mem_adjoinFamily_iff.mp hF'
      refine mem_of_superset (inter_mem (h.lim χ u hu) (hD χ hχ)) ?_
      rintro j ⟨hju, hjD⟩
      change F' ∈ t.1 (χ ++ [j])
      simp only [t, show χ ++ [j] ∈ D from hjD, ite_true]
      exact mem_of_superset (inter_mem ((adjoinFamily_le _ _) hju)
        (finiteIntersection_mem_adjoinFamily _ V E)) huF
    · simp only [t, hχ, ite_false] at hF'
      exact mem_of_superset (h.lim χ F' hF') fun j hj ↦ (ht1 _) hj
  · intro χ
    by_cases hχ : χ ∈ D
    · simp only [t, hχ, ite_true]
      exact (h.indepF χ).adjoin_okaySets β hβ _ fun n ↦ decreasingSequence_mem hχ n
    · simp only [t, hχ, ite_false]
      exact (h.indepF χ).restrict sdiff_subset
  · intro χ hχ α
    simp only [t, show χ ∈ D from hχ, ite_true]
    exact mem_adjoinFamily _ _ α
  · exact okaySets_finite_error mat mat_mono mat_finite_excess β _
      (decreasingSequence_antitone U)

/-- Simon's Lemma 1.8: a sequence can be resolved in every index filter, at a countable cost. -/
theorem Inv.gseq {s : State} {I K : Set Index} (h : Inv s I K) (hK : K.Nonempty)
    (S : ℕ → Set ℕ) :
    ∃ t ≤ s, ∃ DK : Set Index, DK.Countable ∧ Inv t I (K \ DK) ∧
      ∀ φ, SequenceHandled Index (t.2 φ) (decreasingSequence S) := by
  have hstep (φ : List ℕ) := (h.indepG φ).handleSequence mat_mono mat_finite_excess hK
    (decreasingSequence S) (decreasingSequence_antitone S)
  choose G D hGF _ hG hS using hstep
  refine ⟨(s.1, G), State.le_iff.mpr ⟨fun _ ↦ le_rfl, hGF⟩, ⋃ φ, (D φ : Set Index),
    countable_iUnion fun φ ↦ (D φ).countable_toSet, ⟨?_, h.indepF, ?_⟩, hS⟩
  · exact fun φ F hF ↦ (hGF φ) (h.lim φ F hF)
  · intro φ
    refine (hG φ).restrict ?_
    intro x hx
    exact ⟨hx.1, fun hxd ↦ hx.2 (mem_iUnion.mpr ⟨φ, hxd⟩)⟩

/-- The requirement met by the killing step for a map `g`. -/
def KillReq (g : ℕ → List ℕ) (t : State) : Prop :=
  (∃ (T : Set ℕ) (ψ : List ℕ) (n1 : ℕ), T ∈ t.1 ψ ∧
      ∀ φ : List ℕ, n1 ≤ φ.length → {j | φ ++ [j] ∉ g '' T} ∈ t.2 φ) ∨
    ∃ (β : Index) (W : Index → Set ℕ), (∀ φ α, W α ∈ t.1 φ) ∧
      ∀ (φ : List ℕ) (α : Index), {j | φ ++ [j] ∈ g '' W α} ⊆ mat α β (φ.length + 1)

theorem mem_single_realization {β : Index} {E : Finset Index} {n : ℕ} {h : E.card ≤ n}
    {z : ℕ} : z ∈ (Pattern.single β E n h).realization mat ↔ ∀ x ∈ E, z ∈ mat x β n := by
  simp only [Pattern.realization, Pattern.single, Finset.mem_singleton, forall_eq, mem_ofPred_eq]

/-- Simon's Lemma 1.9, the killing step. -/
theorem Inv.kill {s : State} {I K : Set Index} (h : Inv s I K) (hK : K.Nonempty)
    (g : ℕ → List ℕ) :
    ∃ t ≤ s, ∃ DI DK : Set Index, DI.Countable ∧ DK.Countable ∧ Inv t (I \ DI) (K \ DK) ∧
      KillReq g t := by
  classical
  obtain ⟨β, hβ⟩ := hK
  let targ (α : Index) : Set (List ℕ) :=
    {ψ | ∃ (φ : List ℕ) (j : ℕ), ψ = φ ++ [j] ∧ j ∈ mat α β (φ.length + 1)}
  let W (α : Index) : Set ℕ := g ⁻¹' targ α
  by_cases hall : ∀ φ, Independent mat (adjoinFamily (s.1 φ) W) I
  · refine ⟨(fun φ ↦ adjoinFamily (s.1 φ) W, s.2),
      State.le_iff.mpr ⟨fun φ ↦ adjoinFamily_le _ _, fun _ ↦ le_rfl⟩, ∅, ∅, countable_empty,
      countable_empty, ⟨?_, by simpa using hall, by simpa using h.indepG⟩,
      Or.inr ⟨β, W, fun φ α ↦ mem_adjoinFamily _ _ α, ?_⟩⟩
    · intro φ F' hF'
      obtain ⟨E, u, hu, huF⟩ := mem_adjoinFamily_iff.mp hF'
      refine mem_of_superset (h.lim φ u hu) fun j hj ↦ ?_
      exact mem_adjoinFamily_iff.mpr ⟨E, u, hj, huF⟩
    · rintro φ α j ⟨n, hn, hgn⟩
      obtain ⟨φ', j', he, hj'⟩ := hn
      rw [hgn] at he
      obtain ⟨rfl, hjj⟩ := List.append_inj' he rfl
      simp only [List.cons.injEq, and_true] at hjj
      exact hjj ▸ hj'
  · push Not at hall
    obtain ⟨ψ, hψ⟩ := hall
    simp only [Independent] at hψ
    push Not at hψ
    obtain ⟨p, hp, hbad⟩ := hψ
    -- some finite intersection of the adjoined sets is already incompatible
    have hE : ∃ E : Finset Index,
        (finiteIntersection W E ∩ p.realization mat)ᶜ ∈ s.1 ψ := by
      by_contra hc
      push Not at hc
      rw [← not_neBot] at hbad
      apply hbad
      have hd := finiteIntersection_directed (s.1 ψ ⊓ 𝓟 (p.realization mat)) W
      have hn : NeBot (⨅ E : Finset Index,
          (s.1 ψ ⊓ 𝓟 (p.realization mat)) ⊓ 𝓟 (finiteIntersection W E)) := by
        refine iInf_neBot_of_directed' hd fun E ↦ ?_
        rw [inf_assoc, inf_principal, inf_principal_neBot_iff]
        intro F hF
        by_contra hne
        apply hc E
        refine mem_of_superset hF fun z hz hz' ↦ hne ⟨z, hz, hz'.2, hz'.1⟩
      apply hn.mono
      refine le_inf (le_iInf fun E ↦ ?_) ?_
      · exact le_inf (((iInf_le _ E).trans inf_le_left).trans inf_le_left)
          ((iInf_le _ E).trans inf_le_right)
      · exact ((iInf_le _ ∅).trans inf_le_left).trans inf_le_right
    obtain ⟨E, hFE⟩ := hE
    let σ := Pattern.single β E E.card le_rfl
    refine ⟨(fun φ ↦ s.1 φ ⊓ 𝓟 (p.realization mat), fun φ ↦ s.2 φ ⊓ 𝓟 (σ.realization mat)),
      State.le_iff.mpr ⟨fun φ ↦ inf_le_left, fun φ ↦ inf_le_left⟩, p.columns, {β},
      p.columns.countable_toSet, countable_singleton β, ⟨?_, ?_, ?_⟩, Or.inl ?_⟩
    · intro φ F' hF'
      obtain ⟨F, hF, hFF'⟩ : ∃ F ∈ s.1 φ, F ∩ p.realization mat ⊆ F' :=
        ⟨_, mem_inf_principal.mp hF', fun _ hx ↦ hx.1 hx.2⟩
      refine mem_of_superset (mem_inf_of_left (h.lim φ F hF)) fun j hj ↦ ?_
      exact mem_of_superset (inter_mem_inf hj (mem_principal_self _)) hFF'
    · exact fun φ ↦ (h.indepF φ).extend_pattern p hp
    · intro φ
      have := (h.indepG φ).extend_pattern σ (by simpa [σ, Pattern.single] using hβ)
      simpa [σ, Pattern.single] using this
    · refine ⟨(finiteIntersection W E ∩ p.realization mat)ᶜ ∩ p.realization mat, ψ, E.card,
        inter_mem_inf hFE (mem_principal_self _), fun φ hφ ↦ ?_⟩
      refine mem_of_superset (mem_inf_of_right (mem_principal_self _)) ?_
      rintro j hj ⟨n, ⟨hnF, hnp⟩, hgn⟩
      apply hnF
      refine ⟨mem_iInter₂.mpr fun α hα ↦ ?_, hnp⟩
      change g n ∈ targ α
      rw [hgn]
      exact ⟨φ, j, rfl, mat_mono α β (by omega) (mem_single_realization.mp hj α hα)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2150

end
end _Consolidated_006

-- Source: TbeOp2150/Section2Basic.lean
section _Consolidated_007

/-!
# Basic combinatorics of Simon systems

Elementary lemmas about a `SimonSystem`: the limit description of membership, separation of
levels by the sets `A φ`, freeness of the points, moving membership up and down the levels, and
the level closures `InCl m`. We also record two counting lemmas about the continuum-sized index
set of OK families.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters

/-- A nonempty list is a list followed by one more entry. -/
theorem exists_eq_append_singleton {χ : List ℕ} {n : ℕ} (h : χ.length = n + 1) :
    ∃ ψ j, ψ.length = n ∧ χ = ψ ++ [j] := by
  rcases List.eq_nil_or_concat χ with rfl | ⟨l, b, rfl⟩
  · simp only [List.length_nil, Nat.right_eq_add, Nat.add_eq_zero_iff, one_ne_zero, and_false] at h
  · exact ⟨l, b, by simpa using h, by simp⟩

namespace SimonSystem

variable (S : SimonSystem)

/-- Sets in an index ultrafilter are infinite. -/
theorem infinite_of_mem_y {φ : List ℕ} {s : Set ℕ} (hs : s ∈ S.y φ) : s.Infinite := by
  intro hfin
  have : sᶜ ∈ S.y φ := S.y_free φ (by simpa [mem_cofinite] using hfin)
  exact (S.y φ).compl_notMem_iff.mpr hs this

/-- (L1) Membership in a point is decided by the limit of its children. -/
theorem mem_x_iff {φ : List ℕ} {F : Set ℕ} :
    F ∈ S.x φ ↔ {j | F ∈ S.x (φ ++ [j])} ∈ S.y φ := by
  refine ⟨S.lim φ F, fun h ↦ ?_⟩
  by_contra hF
  have h2 := S.lim φ Fᶜ (Ultrafilter.compl_mem_iff_notMem.mpr hF)
  obtain ⟨j, hj1, hj2⟩ := Ultrafilter.nonempty_of_mem (inter_mem h h2)
  exact Ultrafilter.compl_notMem_iff.mpr hj1 hj2

/-- Children of the same parent have disjoint separating sets inside each child. -/
theorem A_not_mem_of_ne {φ ψ : List ℕ} (hl : φ.length = ψ.length) (hne : φ ≠ ψ) :
    S.A φ ∉ S.x ψ := fun h ↦ by
  obtain ⟨n, h1, h2⟩ := Ultrafilter.nonempty_of_mem (inter_mem h (S.mem_A ψ))
  exact Set.disjoint_left.mp (S.A_disjoint φ ψ hl hne) h1 h2

/-- (L2) A separating set of a sequence at least as long lies only in its own point. -/
theorem eq_of_A_mem {φ ψ : List ℕ} (hl : φ.length ≤ ψ.length) (h : S.A ψ ∈ S.x φ) :
    φ = ψ := by
  obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hl
  induction d generalizing φ with
  | zero =>
    by_contra hne
    exact S.A_not_mem_of_ne (by omega) (Ne.symm hne) h
  | succ d ih =>
    have hΓ := S.infinite_of_mem_y (S.lim φ _ h)
    obtain ⟨j, hj, j', hj', hne⟩ := hΓ.nontrivial
    have e1 := ih (φ := φ ++ [j]) (by simp; omega) hj (by simp; omega)
    have e2 := ih (φ := φ ++ [j']) (by simp; omega) hj' (by simp; omega)
    exact absurd (List.append_inj_right' (e1.trans e2.symm) rfl) (by simpa using hne)

/-- The points are distinct. -/
theorem x_injective : Function.Injective S.x := by
  intro φ ψ h
  rcases le_total φ.length ψ.length with hl | hl
  · exact S.eq_of_A_mem hl (h ▸ S.mem_A ψ)
  · exact (S.eq_of_A_mem hl (h ▸ S.mem_A φ)).symm

/-- (L3) Every point is a free ultrafilter. -/
theorem x_free (φ : List ℕ) : (S.x φ : Filter ℕ) ≤ cofinite := by
  rcases (S.x φ).le_cofinite_or_eq_pure with h | ⟨n, hn⟩
  · exact h
  exfalso
  have hmem : ({n} : Set ℕ) ∈ S.x φ := by simp only [hn, Ultrafilter.mem_pure, mem_singleton_iff]
  obtain ⟨j, hj, j', hj', hne⟩ := (S.infinite_of_mem_y (S.lim φ _ hmem)).nontrivial
  have key : ∀ i, {n} ∈ S.x (φ ++ [i]) → n ∈ S.A (φ ++ [i]) := fun i hi ↦ by
    obtain ⟨k, hk1, hk2⟩ := Ultrafilter.nonempty_of_mem (inter_mem hi (S.mem_A (φ ++ [i])))
    rw [mem_singleton_iff.mp hk1] at hk2
    exact hk2
  exact Set.disjoint_left.mp (S.A_disjoint (φ ++ [j]) (φ ++ [j']) (by simp) (by simpa using hne))
    (key j hj) (key j' hj')

/-- (L4) A set in every point of level `m` lies in every point of level at most `m`. -/
theorem mem_of_forall_level {m : ℕ} {U : Set ℕ} (h : ∀ ψ : List ℕ, ψ.length = m → U ∈ S.x ψ)
    {χ : List ℕ} (hχ : χ.length ≤ m) : U ∈ S.x χ := by
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hχ
  induction k generalizing χ with
  | zero => exact h χ (by omega)
  | succ k ih =>
    rw [S.mem_x_iff]
    refine mem_of_superset univ_mem fun j _ ↦ ?_
    exact ih (by simp; omega) (by simp; omega)

/-- (L5) A set in a point of level at most `m` lies in some point of level `m`. -/
theorem exists_level_of_mem {m : ℕ} {Q : Set ℕ} {χ : List ℕ} (hχ : χ.length ≤ m)
    (hQ : Q ∈ S.x χ) : ∃ ψ : List ℕ, ψ.length = m ∧ Q ∈ S.x ψ := by
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hχ
  induction k generalizing χ with
  | zero => exact ⟨χ, by omega, hQ⟩
  | succ k ih =>
    obtain ⟨j, hj⟩ := Ultrafilter.nonempty_of_mem (S.lim χ Q hQ)
    exact ih (χ := χ ++ [j]) (by simp; omega) hj (by simp; omega)

/-- `u` lies in the closure of the points of level `m`. -/
def InCl (m : ℕ) (u : Ultrafilter ℕ) : Prop :=
  ∀ Q ∈ u, ∃ ψ : List ℕ, ψ.length = m ∧ Q ∈ S.x ψ

/-- The level closures increase. -/
theorem InCl.mono {S : SimonSystem} {m m' : ℕ} {u : Ultrafilter ℕ} (h : S.InCl m u)
    (hm : m ≤ m') : S.InCl m' u := fun Q hQ ↦ by
  obtain ⟨ψ, hψ, hQψ⟩ := h Q hQ
  exact S.exists_level_of_mem (hψ ▸ hm) hQψ

/-- A point of level at most `m` lies in the closure of level `m`. -/
theorem inCl_x {m : ℕ} {χ : List ℕ} (hχ : χ.length ≤ m) : S.InCl m (S.x χ) :=
  fun _ hQ ↦ S.exists_level_of_mem hχ hQ

/-- (L6) A point of the closure of level `m` containing `A ψ`, `ψ` of level `m`, is `x ψ`. -/
theorem eq_of_inCl_of_A_mem {m : ℕ} {u : Ultrafilter ℕ} (hu : S.InCl m u) {ψ : List ℕ}
    (hψ : ψ.length = m) (hA : S.A ψ ∈ u) : u = S.x ψ := by
  refine (Ultrafilter.coe_le_coe.mp fun Q hQ ↦ ?_).symm
  obtain ⟨ψ', hψ', hmem⟩ := hu _ (inter_mem hQ hA)
  have := S.eq_of_A_mem (by omega) (mem_of_superset hmem inter_subset_right)
  subst this
  exact mem_of_superset hmem inter_subset_left

/-- The part of `A φ` outside the separating sets of the children indexed by `J`. -/
def B (φ : List ℕ) (J : Set ℕ) : Set ℕ := S.A φ \ ⋃ j ∈ J, S.A (φ ++ [j])

/-- (L7) If `J` is not in `y φ`, then `B φ J` belongs to `x φ`. -/
theorem B_mem {φ : List ℕ} {J : Set ℕ} (hJ : J ∉ S.y φ) : S.B φ J ∈ S.x φ := by
  rw [S.mem_x_iff]
  refine mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr hJ) fun j hj ↦ ?_
  refine mem_of_superset (S.mem_A (φ ++ [j])) fun n hn ↦ ⟨S.A_child φ j hn, ?_⟩
  simp only [mem_iUnion, not_exists]
  intro j' hj' hn'
  have hne : φ ++ [j] ≠ φ ++ [j'] := by
    intro h
    simp only [List.append_cancel_left_eq, List.cons.injEq, and_true] at h
    exact hj (h ▸ hj')
  exact Set.disjoint_left.mp (S.A_disjoint _ _ (by simp) hne) hn hn'

/-- The set `B ψ J` is not in the point of a removed child. -/
theorem B_not_mem {ψ : List ℕ} {J : Set ℕ} {j : ℕ} (hj : j ∈ J) :
    S.B ψ J ∉ S.x (ψ ++ [j]) := fun h ↦ by
  obtain ⟨n, h1, h2⟩ := Ultrafilter.nonempty_of_mem (inter_mem h (S.mem_A (ψ ++ [j])))
  exact h1.2 (mem_biUnion hj h2)

/-- A separating set of a sequence of the parent's length in a child point is the parent's. -/
theorem eq_parent {ψ φ : List ℕ} {j : ℕ} (hl : φ.length = ψ.length)
    (h : S.A φ ∈ S.x (ψ ++ [j])) : φ = ψ := by
  by_contra hne
  obtain ⟨n, h1, h2⟩ := Ultrafilter.nonempty_of_mem (inter_mem h (S.mem_A (ψ ++ [j])))
  exact Set.disjoint_left.mp (S.A_disjoint φ ψ hl hne) h1 (S.A_child ψ j h2)

/-- The closure of the points: ultrafilters all of whose sets lie in some point. -/
def Y : Set (Ultrafilter ℕ) := {u | ∀ Q ∈ u, ∃ φ, Q ∈ S.x φ}

/-- A family of ultrafilters is nowhere dense in the closure of the points, in the form used
here: every set of a point shrinks to a set of a point lying in no member of the family. -/
def ND (C : Set (Ultrafilter ℕ)) : Prop :=
  ∀ (φ : List ℕ) (Q : Set ℕ), Q ∈ S.x φ → ∃ ψ, ∃ Q' ⊆ Q, Q' ∈ S.x ψ ∧ ∀ v ∈ C, Q' ∉ v

/-- Subfamilies of nowhere dense families are nowhere dense. -/
theorem ND.mono {S : SimonSystem} {C C' : Set (Ultrafilter ℕ)} (h : S.ND C) (hC : C' ⊆ C) :
    S.ND C' := fun φ Q hQ ↦ by
  obtain ⟨ψ, Q', hQ', hmem, hv⟩ := h φ Q hQ
  exact ⟨ψ, Q', hQ', hmem, fun v hv' ↦ hv v (hC hv')⟩

end SimonSystem

/-- A family of continuum-many indices cannot be covered by a countable set. -/
theorem exists_index_not_mem {s : Set LinkedMatrix.Index} (hs : s.Countable) : ∃ α, α ∉ s := by
  by_contra! h
  have hu : s = univ := eq_univ_of_forall h
  have : Countable LinkedMatrix.Index := countable_univ_iff.mp (hu ▸ hs)
  have h1 := Cardinal.mk_le_aleph0_iff.mpr this
  rw [LinkedMatrix.cardinal_index] at h1
  exact absurd Cardinal.aleph0_lt_continuum (not_lt.mpr h1)

/-- If each member of a countable family of ultrafilters contains `W α` for fewer than a fixed
number of indices `α`, some `W α` lies in no member of the family. -/
theorem exists_index_avoiding_of_bound {W : LinkedMatrix.Index → Set ℕ}
    {C : Set (Ultrafilter ℕ)} (hC : C.Countable)
    (hb : ∀ c ∈ C, ∃ N : ℕ, ∀ E : Finset LinkedMatrix.Index, N ≤ E.card →
      (∀ α ∈ E, W α ∈ c) → False) :
    ∃ α, ∀ c ∈ C, W α ∉ c := by
  have hfin : ∀ c ∈ C, {α | W α ∈ c}.Finite := fun c hc ↦ by
    obtain ⟨N, hN⟩ := hb c hc
    by_contra hinf
    obtain ⟨t, ht, htc⟩ := Set.Infinite.exists_subset_card_eq hinf N
    exact hN t htc.ge fun α hα ↦ ht hα
  obtain ⟨α, hα⟩ := exists_index_not_mem (hC.biUnion fun c hc ↦ (hfin c hc).countable)
  refine ⟨α, fun c hc hW ↦ hα ?_⟩
  exact mem_biUnion hc hW

/-- If `V` has finite excess over `U` and every member of a countable family of free
ultrafilters misses some `U k`, then some `V α` lies in no member of the family. -/
theorem exists_index_avoiding {V : LinkedMatrix.Index → Set ℕ} {U : ℕ → Set ℕ}
    (hV : ∀ E : Finset LinkedMatrix.Index, E.Nonempty →
      (finiteIntersection V E \ decreasingSequence U E.card).Finite)
    {C : Set (Ultrafilter ℕ)} (hC : C.Countable) (hfree : ∀ c ∈ C, (c : Filter ℕ) ≤ cofinite)
    (hmiss : ∀ c ∈ C, ∃ k, U k ∉ c) : ∃ α, ∀ c ∈ C, V α ∉ c := by
  refine exists_index_avoiding_of_bound hC fun c hc ↦ ?_
  obtain ⟨k, hk⟩ := hmiss c hc
  refine ⟨k + 1, fun E hE hEc ↦ hk ?_⟩
  have hne : E.Nonempty := Finset.card_pos.mp (by omega)
  have hI : finiteIntersection V E ∈ c := (biInter_finset_mem E).mpr hEc
  have hexc : (finiteIntersection V E \ decreasingSequence U E.card)ᶜ ∈ c :=
    hfree c hc ((hV E hne).compl_mem_cofinite)
  refine mem_of_superset (inter_mem hI hexc) fun n ⟨h1, h2⟩ ↦ ?_
  have : n ∈ decreasingSequence U E.card := by
    by_contra h3
    exact h2 ⟨h1, h3⟩
  exact mem_iInter₂.mp this k (by omega)

/-- A countable family of ultrafilters, each containing for every `k` a set with property
`P k`, can be served by a single sequence of sets. -/
theorem exists_seq_cover {D : Set (Ultrafilter ℕ)} (hD : D.Countable)
    (P : ℕ → Set ℕ → Prop) (Q0 : Set ℕ) (hQ0 : ∀ k, P k Q0)
    (h : ∀ d ∈ D, ∀ k, ∃ Q, P k Q ∧ Q ∈ d) :
    ∃ Q : ℕ → Set ℕ, (∀ k, P k (Q k)) ∧ ∀ d ∈ D, ∃ k, Q k ∈ d := by
  rcases D.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ ↦ Q0, fun k ↦ hQ0 k, by simp⟩
  obtain ⟨e, rfl⟩ := hD.exists_eq_range hne
  choose Q hQ1 hQ2 using fun k ↦ h (e k) (mem_range_self k) k
  exact ⟨Q, hQ1, by
    rintro _ ⟨k, rfl⟩
    exact ⟨k, hQ2 k⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2150

end
end _Consolidated_007

-- Source: TbeOp2150/Construction.lean
section _Consolidated_008

/-!
# Simon's construction

A recursion of length continuum, starting from the initial state. At each stage one scheduled
quadruple `(n0, U, S, g)` is handled: all sets `U k` are decided in every point filter (by a
recursion of length `ω` of the deciding step), the OK step is applied to `U` when its
hypotheses hold, the sequence `S` is resolved in every index filter, and the killing step is
applied to `g`. The final point filters are ultrafilters, and together with any ultrafilters
extending the final index filters they form a Simon system.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters LinkedMatrix

theorem small_diff_countable {I D : Set Index} (hI : #(Iᶜ : Set Index) < 𝔠)
    (hD : D.Countable) : #((I \ D)ᶜ : Set Index) < 𝔠 := by
  rw [compl_sdiff]
  exact (mk_union_le _ _).trans_lt
    (add_lt_of_lt aleph0_le_continuum (hD.le_aleph0.trans_lt aleph0_lt_continuum) hI)

theorem nonempty_of_small {I : Set Index} (hI : #(Iᶜ : Set Index) < 𝔠) : I.Nonempty := by
  by_contra hc
  rw [not_nonempty_iff_eq_empty] at hc
  rw [hc, compl_empty, mk_univ, cardinal_index] at hI
  exact lt_irrefl _ hI

/-- Deciding a whole sequence of sets, by a recursion of length `ω`. -/
theorem Inv.decideAll {s : State} {I K : Set Index} (h : Inv s I K)
    (hI : #(Iᶜ : Set Index) < 𝔠) (hK : #(Kᶜ : Set Index) < 𝔠) (U : ℕ → Set ℕ) :
    ∃ t ≤ s, ∃ DI DK : Set Index, DI.Countable ∧ DK.Countable ∧ Inv t (I \ DI) (K \ DK) ∧
      ∀ k φ, U k ∈ t.1 φ ∨ (U k)ᶜ ∈ t.1 φ := by
  let R : Recursion ℕ := {
    init := s, I₀ := I, K₀ := K, inv_init := h, smallI := hI, smallK := hK
    small_Iio := fun n ↦ (finite_Iio n).lt_aleph0.trans aleph0_lt_continuum
    Req := fun k t ↦ ∀ φ, U k ∈ t.1 φ ∨ (U k)ᶜ ∈ t.1 φ
    step := fun k t I K ht _ _ ↦ ht.decide (U k) }
  refine ⟨R.result, R.result_le_init, R.totalI, R.totalK, R.totalI_countable,
    R.totalK_countable, R.inv_result, fun k φ ↦ ?_⟩
  have hle := (State.le_iff.mp (R.result_le k)).1 φ
  rcases R.req k φ with hk | hk
  · exact Or.inl (hle hk)
  · exact Or.inr (hle hk)

/-- The data scheduled at one stage. -/
abbrev Data := ℕ × (ℕ → Set ℕ) × (ℕ → Set ℕ) × (ℕ → List ℕ)

/-- The OK requirement of a stage. -/
def OkReq (s1 t : State) (n0 : ℕ) (U : ℕ → Set ℕ) : Prop :=
  StageHyp s1 n0 U → ∃ V : Index → Set ℕ, (∀ χ, (∀ k, U k ∈ s1.1 χ) → ∀ α, V α ∈ t.1 χ) ∧
    ∀ E : Finset Index, E.Nonempty →
      (finiteIntersection V E \ decreasingSequence U E.card).Finite

/-- Everything a stage guarantees for its data. -/
def StageReq (d : Data) (t : State) : Prop :=
  ∃ s1 : State, t ≤ s1 ∧ (∀ k φ, d.2.1 k ∈ s1.1 φ ∨ (d.2.1 k)ᶜ ∈ s1.1 φ) ∧
    OkReq s1 t d.1 d.2.1 ∧ (∀ φ, SequenceHandled Index (t.2 φ) (decreasingSequence d.2.2.1)) ∧
    KillReq d.2.2.2 t

theorem OkReq.mono {s1 t t' : State} {n0 : ℕ} {U : ℕ → Set ℕ} (h : OkReq s1 t n0 U)
    (ht : t' ≤ t) : OkReq s1 t' n0 U := by
  intro hyp
  obtain ⟨V, hV, hE⟩ := h hyp
  exact ⟨V, fun χ hχ α ↦ (State.le_iff.mp ht).1 χ (hV χ hχ α), hE⟩

theorem KillReq.mono {g : ℕ → List ℕ} {t t' : State} (h : KillReq g t) (ht : t' ≤ t) :
    KillReq g t' := by
  have h1 := (State.le_iff.mp ht).1
  have h2 := (State.le_iff.mp ht).2
  rcases h with ⟨T, ψ, n1, hT, hn⟩ | ⟨β, W, hW, hWβ⟩
  · exact Or.inl ⟨T, ψ, n1, h1 ψ hT, fun φ hφ ↦ h2 φ (hn φ hφ)⟩
  · exact Or.inr ⟨β, W, fun φ α ↦ h1 φ (hW φ α), hWβ⟩

/-- One stage of the construction. -/
theorem Inv.stage {s : State} {I K : Set Index} (h : Inv s I K)
    (hI : #(Iᶜ : Set Index) < 𝔠) (hK : #(Kᶜ : Set Index) < 𝔠) (d : Data) :
    ∃ t ≤ s, ∃ DI DK : Set Index, DI.Countable ∧ DK.Countable ∧ Inv t (I \ DI) (K \ DK) ∧
      StageReq d t := by
  classical
  obtain ⟨n0, U, S, g⟩ := d
  obtain ⟨s1, hs1, DI1, DK1, hDI1, hDK1, h1, hdec⟩ := h.decideAll hI hK U
  have hI1 := small_diff_countable hI hDI1
  have hK1 := small_diff_countable hK hDK1
  -- the OK step, when it applies
  obtain ⟨s2, hs2, DI2, hDI2, h2, hok⟩ : ∃ s2 ≤ s1, ∃ DI2 : Set Index, DI2.Countable ∧
      Inv s2 ((I \ DI1) \ DI2) (K \ DK1) ∧ OkReq s1 s2 n0 U := by
    by_cases hyp : StageHyp s1 n0 U
    · obtain ⟨t, ht, β, hinv, V, hV, hE⟩ := h1.okStep (nonempty_of_small hI1) hyp
      exact ⟨t, ht, {β}, countable_singleton β, hinv, fun _ ↦ ⟨V, hV, hE⟩⟩
    · exact ⟨s1, le_rfl, ∅, countable_empty, by simpa using h1, fun hc ↦ absurd hc hyp⟩
  have hI2 := small_diff_countable hI1 hDI2
  obtain ⟨s3, hs3, DK3, hDK3, h3, hseq⟩ := h2.gseq (nonempty_of_small hK1) S
  have hK3 := small_diff_countable hK1 hDK3
  obtain ⟨s4, hs4, DI4, DK4, hDI4, hDK4, h4, hkill⟩ := h3.kill (nonempty_of_small hK3) g
  refine ⟨s4, hs4.trans (hs3.trans (hs2.trans hs1)), DI1 ∪ DI2 ∪ DI4, DK1 ∪ DK3 ∪ DK4,
    (hDI1.union hDI2).union hDI4, (hDK1.union hDK3).union hDK4, ?_,
    ⟨s1, hs4.trans (hs3.trans hs2), hdec, hok.mono (hs4.trans hs3), ?_, hkill⟩⟩
  · refine h4.restrict ?_ ?_
    · intro x hx
      simp only [Set.mem_sdiff, mem_union, not_or] at hx ⊢
      exact ⟨⟨⟨hx.1, hx.2.1.1⟩, hx.2.1.2⟩, hx.2.2⟩
    · intro x hx
      simp only [Set.mem_sdiff, mem_union, not_or] at hx ⊢
      exact ⟨⟨⟨hx.1, hx.2.1.1⟩, hx.2.1.2⟩, hx.2.2⟩
  · exact fun φ ↦ (hseq φ).mono ((State.le_iff.mp hs4).2 φ)

theorem mk_data_le : #Data ≤ 𝔠 := by
  have h1 : #(ℕ → Set ℕ) ≤ 𝔠 := sequences_cardinal_le
  have h2 : #(ℕ → List ℕ) ≤ 𝔠 := by
    rw [mk_arrow]
    simp only [lift_eq_id, mk_eq_aleph0, id_eq, aleph0_power_aleph0, Std.le_refl]
  simp only [Data, mk_prod, lift_id]
  calc #ℕ * (#(ℕ → Set ℕ) * (#(ℕ → Set ℕ) * #(ℕ → List ℕ)))
      ≤ 𝔠 * (𝔠 * (𝔠 * 𝔠)) := by
        gcongr
        exact mk_nat.le.trans aleph0_le_continuum
    _ = 𝔠 := by simp only [continuum_mul_self]

theorem exists_schedule : ∃ e : Stage → Data, Function.Surjective e := by
  have h : #Data ≤ #Stage := by
    simpa only [BernsteinRecursion.cardinal_index] using mk_data_le
  obtain ⟨e⟩ := h
  exact ⟨Function.invFun e, Function.invFun_surjective e.injective⟩

/-- A fixed schedule of all data. -/
def schedule : Stage → Data := exists_schedule.choose

theorem schedule_surjective : Function.Surjective schedule := exists_schedule.choose_spec

/-- The continuum-length recursion. -/
def simonRecursion : Recursion Stage where
  init := initState
  I₀ := freeCols
  K₀ := univ
  inv_init := inv_initState
  smallI := small_freeCols
  smallK := by simpa only [compl_univ, mk_eq_zero] using aleph0_pos.trans aleph0_lt_continuum
  small_Iio := BernsteinRecursion.cardinal_initial
  Req := fun a t ↦ StageReq (schedule a) t
  step := fun a _ _ _ h hI hK ↦ h.stage hI hK (schedule a)

end TopologyByExample.OpenProblems.Solutions.TbeOp2150

end
end _Consolidated_008

-- Source: TbeOp2150/Section2P2.lean
section _Consolidated_009

/-!
# Sparse families of points are nowhere dense

A family `C` of points of a Simon system such that, from some level on, the children of every
point lying in `C` are indexed by a set outside the index ultrafilter is nowhere dense in the
closure of the points (Simon's Lemma 2.6). The proof uses property `ok4` of the system.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters

namespace SimonSystem

variable (S : SimonSystem)

/-- (P2) A family of points whose children in the family are, from level `n1` on, indexed by
sets outside the index ultrafilters is nowhere dense. -/
theorem nd_of_sparse (C : Set (Ultrafilter ℕ)) (hCX : C ⊆ range S.x) (n1 : ℕ)
    (h : ∀ φ : List ℕ, n1 ≤ φ.length → {j | S.x (φ ++ [j]) ∈ C} ∉ S.y φ) : S.ND C := by
  intro φ Q hQ
  obtain ⟨φ', hφ'l, hQφ'⟩ := S.exists_level_of_mem (m := max n1 φ.length) (le_max_right _ _) hQ
  have hy : {j | S.x (φ' ++ [j]) ∈ C}ᶜ ∈ S.y φ' :=
    Ultrafilter.compl_mem_iff_notMem.mpr (h φ' (by omega))
  obtain ⟨j, hj1, hj2⟩ := Ultrafilter.nonempty_of_mem (inter_mem (S.lim φ' Q hQφ') hy)
  set φ'' := φ' ++ [j] with hφ''
  set n0 := max n1 φ.length + 1 with hn0
  have hl'' : φ''.length = n0 := by simp [φ'', hφ'l, n0]
  have hx'' : S.x φ'' ∉ C := hj2
  have hQ'' : Q ∈ S.x φ'' := hj1
  let J : List ℕ → Set ℕ := fun ψ ↦ {j | S.x (ψ ++ [j]) ∈ C}
  have hJ : ∀ ψ : List ℕ, n0 ≤ ψ.length → S.B ψ (J ψ) ∈ S.x ψ :=
    fun ψ hψ ↦ S.B_mem (h ψ (by omega))
  let U : ℕ → Set ℕ := fun k ↦ if k = 0 then Q ∩ S.B φ'' (J φ'') else
    {n | ∃ ψ : List ℕ, ψ.length = n0 + k ∧ n ∈ S.B ψ (J ψ)}
  have hU0 : U 0 = Q ∩ S.B φ'' (J φ'') := by simp only [↓reduceIte, U]
  have hUk : ∀ k, k ≠ 0 → U k = {n | ∃ ψ : List ℕ, ψ.length = n0 + k ∧ n ∈ S.B ψ (J ψ)} :=
    fun k hk ↦ by simp only [hk, ↓reduceIte, U]
  have hUmem : ∀ k, k ≠ 0 → ∀ χ : List ℕ, χ.length ≤ n0 + k → U k ∈ S.x χ := by
    intro k hk χ hχ
    refine S.mem_of_forall_level (fun ψ hψ ↦ ?_) hχ
    rw [hUk k hk]
    exact mem_of_superset (hJ ψ (by omega)) fun n hn ↦ ⟨ψ, hψ, hn⟩
  obtain ⟨V, hV1, hV2⟩ := S.ok4 n0 U (fun χ hχ h0 ↦ by
      rw [hU0] at h0
      have := S.eq_of_A_mem (by omega)
        (mem_of_superset h0 (inter_subset_right.trans sdiff_subset))
      rw [this] at hχ
      omega)
    (fun χ i k hχ hik _ ↦ hUmem k (by omega) χ (by omega))
  have hUφ'' : ∀ k, U k ∈ S.x φ'' := by
    intro k
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · rw [hU0]
      exact inter_mem hQ'' (hJ φ'' hl''.ge)
    · exact hUmem k (by omega) φ'' (by omega)
  have hmiss : ∀ c ∈ C, ∃ k, U k ∉ c := by
    intro c hc
    obtain ⟨χ, rfl⟩ := hCX hc
    rcases le_or_gt χ.length n0 with hχ | hχ
    · refine ⟨0, fun h0 ↦ ?_⟩
      rw [hU0] at h0
      have := S.eq_of_A_mem (hχ.trans hl''.ge)
        (mem_of_superset h0 (inter_subset_right.trans sdiff_subset))
      exact hx'' (this ▸ hc)
    obtain ⟨k', hk'⟩ := Nat.exists_eq_add_of_lt hχ
    obtain ⟨ψ0, j0, hψ0, rfl⟩ := exists_eq_append_singleton hk'
    have hj0 : j0 ∈ J ψ0 := hc
    rcases Nat.eq_zero_or_pos k' with rfl | hk'0
    · refine ⟨0, fun h0 ↦ ?_⟩
      rw [hU0] at h0
      have hB := mem_of_superset h0 inter_subset_right
      have := S.eq_parent (by omega) (mem_of_superset hB sdiff_subset)
      rw [this] at hB
      exact S.B_not_mem hj0 hB
    · refine ⟨k', fun hk ↦ ?_⟩
      rw [hUk k' (by omega)] at hk
      refine S.B_not_mem hj0 (mem_of_superset (inter_mem hk (S.mem_A (ψ0 ++ [j0]))) ?_)
      rintro n ⟨⟨ψ, hψ, hnB⟩, hnA⟩
      by_cases hne : ψ = ψ0
      · exact hne ▸ hnB
      · exact absurd (S.A_child ψ0 j0 hnA)
          (Set.disjoint_left.mp (S.A_disjoint ψ ψ0 (by omega) hne) hnB.1)
  have hCc : C.Countable := (countable_range S.x).mono hCX
  have hfree : ∀ c ∈ C, (c : Filter ℕ) ≤ cofinite := by
    intro c hc
    obtain ⟨χ, rfl⟩ := hCX hc
    exact S.x_free χ
  obtain ⟨α, hα⟩ := exists_index_avoiding hV2 hCc hfree hmiss
  refine ⟨φ'', U 0 ∩ V α, ?_, inter_mem (hUφ'' 0) (hV1 φ'' hUφ'' α),
    fun v hv hmem ↦ hα v hv (mem_of_superset hmem inter_subset_right)⟩
  rw [hU0]
  exact inter_subset_left.trans inter_subset_left

end SimonSystem

end TopologyByExample.OpenProblems.Solutions.TbeOp2150

end
end _Consolidated_009

-- Source: TbeOp2150/Section2WP.lean
section _Consolidated_010

/-!
# Separating a level from the next level's new limit points

For a countable family `D` of ultrafilters which are limits of the points of level `m + 1`, are
not themselves points, and are not limits of the points of level `m`, there is one set lying in
every point of level at most `m` and in no member of `D` (Simon's Lemma 2.1). The proof uses
the OK property of the index ultrafilters.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters

namespace SimonSystem

variable (S : SimonSystem)

/-- A limit of level `m + 1` which is not a point misses every set whose level-`(m + 1)` points
are, up to finitely many, among those of a set it misses. -/
theorem not_mem_of_levelSet {m : ℕ} {d : Ultrafilter ℕ} (hd : S.InCl (m + 1) d)
    (hdx : d ∉ range S.x) {R W : Set ℕ} (hR : R ∉ d) {Fin : Set (List ℕ)} (hFin : Fin.Finite)
    (hFl : ∀ ψ ∈ Fin, ψ.length = m + 1)
    (hZ : ∀ ψ : List ℕ, ψ.length = m + 1 → W ∈ S.x ψ → R ∈ S.x ψ ∨ ψ ∈ Fin) : W ∉ d := by
  intro hW
  have hA : ∀ ψ ∈ Fin, (S.A ψ)ᶜ ∈ d := fun ψ hψ ↦ Ultrafilter.compl_mem_iff_notMem.mpr
    fun hA ↦ hdx ⟨ψ, (S.eq_of_inCl_of_A_mem hd (hFl ψ hψ) hA).symm⟩
  have hG : W ∩ Rᶜ ∩ ⋂ ψ ∈ Fin, (S.A ψ)ᶜ ∈ d :=
    inter_mem (inter_mem hW (Ultrafilter.compl_mem_iff_notMem.mpr hR)) ((biInter_mem hFin).mpr hA)
  obtain ⟨ψ', hψ', hmem⟩ := hd _ hG
  rcases hZ ψ' hψ' (mem_of_superset hmem (inter_subset_left.trans inter_subset_left)) with
    hR' | hF
  · exact (S.x ψ').compl_notMem_iff.mpr hR'
      (mem_of_superset hmem (inter_subset_left.trans inter_subset_right))
  · exact (S.x ψ').compl_notMem_iff.mpr (S.mem_A ψ')
      (mem_of_superset hmem (inter_subset_right.trans (biInter_subset_of_mem hF)))

/-- (WP) Simon's Lemma 2.1: a countable family of non-point limits of level `m + 1` that are not
limits of level `m` is avoided by a set lying in every point of level at most `m`. -/
theorem wp (m : ℕ) (D : Set (Ultrafilter ℕ)) (hD : D.Countable)
    (h1 : ∀ d ∈ D, S.InCl (m + 1) d) (h2 : ∀ d ∈ D, d ∉ range S.x)
    (h3 : ∀ d ∈ D, ¬ S.InCl m d) :
    ∃ W : Set ℕ, (∀ χ : List ℕ, χ.length ≤ m → W ∈ S.x χ) ∧ ∀ d ∈ D, W ∉ d := by
  obtain ⟨Sq, hSq1, hSq2⟩ := exists_seq_cover hD
    (fun _ Q ↦ ∀ χ : List ℕ, χ.length = m → Q ∉ S.x χ) ∅
    (fun _ _ _ ↦ Ultrafilter.empty_notMem) (fun d hd _ ↦ by
      have := h3 d hd
      unfold InCl at this
      push Not at this
      obtain ⟨Q, hQ, hQ'⟩ := this
      exact ⟨Q, hQ', hQ⟩)
  let R : ℕ → Set ℕ := decreasingSequence fun i ↦ (Sq i)ᶜ
  have hRmem : ∀ k (χ : List ℕ), χ.length = m → R k ∈ S.x χ := fun k χ hχ ↦
    decreasingSequence_mem (F := (S.x χ : Filter ℕ))
      (fun i ↦ Ultrafilter.compl_mem_iff_notMem.mpr (hSq1 i χ hχ)) k
  have hRanti : Antitone R := decreasingSequence_antitone _
  have hRd : ∀ d ∈ D, ∃ k, R k ∉ d := by
    intro d hd
    obtain ⟨k, hk⟩ := hSq2 d hd
    exact ⟨k, fun hR ↦ Ultrafilter.compl_notMem_iff.mpr hk
      (mem_of_superset hR (decreasingSequence_subset _ k))⟩
  let Uφ : List ℕ → ℕ → Set ℕ := fun φ n ↦ {j | R n ∈ S.x (φ ++ [j])}
  have hV : ∀ φ : List ℕ, ∃ V : LinkedMatrix.Index → Set ℕ, φ.length = m →
      (∀ α, V α ∈ S.y φ) ∧ ∀ E : Finset LinkedMatrix.Index, E.Nonempty →
        (finiteIntersection V E \ Uφ φ E.card).Finite := by
    intro φ
    by_cases hφ : φ.length = m
    · obtain ⟨V, hV1, hV2⟩ := S.y_ok φ (Uφ φ) (fun n ↦ S.lim φ _ (hRmem n φ hφ))
      exact ⟨V, fun _ ↦ ⟨hV1, hV2⟩⟩
    · exact ⟨fun _ ↦ ∅, fun h ↦ absurd h hφ⟩
  choose V hV using hV
  let c : List ℕ → ℕ := Encodable.encode
  have hc : Function.Injective c := Encodable.encode_injective
  let W : LinkedMatrix.Index → Set ℕ := fun α ↦ {n | ∃ φ : List ℕ, φ.length = m ∧
    ∃ j, j ∈ V φ α ∧ j ∈ Uφ φ (c φ) ∧ n ∈ S.A (φ ++ [j])}
  have hWx : ∀ α (φ : List ℕ), φ.length = m → W α ∈ S.x φ := by
    intro α φ hφ
    rw [S.mem_x_iff]
    refine mem_of_superset (inter_mem ((hV φ hφ).1 α) (S.lim φ _ (hRmem (c φ) φ hφ)))
      fun j hj ↦ ?_
    exact mem_of_superset (S.mem_A (φ ++ [j])) fun n hn ↦ ⟨φ, hφ, j, hj.1, hj.2, hn⟩
  have hWinv : ∀ α (φ : List ℕ) j, φ.length = m → W α ∈ S.x (φ ++ [j]) →
      j ∈ V φ α ∧ j ∈ Uφ φ (c φ) := by
    intro α φ j hφ hW
    obtain ⟨n, ⟨φ', hφ', j', hV', hU', hn⟩, hnA⟩ :=
      Ultrafilter.nonempty_of_mem (inter_mem hW (S.mem_A (φ ++ [j])))
    have heq : φ' ++ [j'] = φ ++ [j] := by
      by_contra hne
      exact Set.disjoint_left.mp (S.A_disjoint _ _ (by simp [hφ, hφ']) hne) hn hnA
    obtain ⟨rfl, h2⟩ := List.append_inj' heq rfl
    obtain rfl : j' = j := by simpa only [List.cons.injEq, and_true] using h2
    exact ⟨hV', hU'⟩
  obtain ⟨α, hα⟩ := exists_index_avoiding_of_bound (W := W) hD fun d hd ↦ by
    obtain ⟨k, hk⟩ := hRd d hd
    refine ⟨k + 1, fun E hE hEd ↦ ?_⟩
    have hne : E.Nonempty := Finset.card_pos.mp (by omega)
    obtain ⟨α0, hα0⟩ := hne
    let Fin : Set (List ℕ) := ⋃ φ ∈ {φ : List ℕ | φ.length = m ∧ c φ < k},
      (fun j ↦ φ ++ [j]) '' (finiteIntersection (V φ) E \ Uφ φ E.card)
    have hFin : Fin.Finite := by
      refine Set.Finite.biUnion ?_ fun φ hφ ↦ ((hV φ hφ.1).2 E ⟨α0, hα0⟩).image _
      exact ((finite_Iio k).preimage hc.injOn).subset fun φ hφ ↦ hφ.2
    have hFl : ∀ ψ ∈ Fin, ψ.length = m + 1 := by
      intro ψ hψ
      simp only [Fin, mem_iUnion, mem_image] at hψ
      obtain ⟨φ, hφ, j, -, rfl⟩ := hψ
      simp [hφ.1]
    refine not_mem_of_levelSet S (h1 d hd) (h2 d hd) hk hFin hFl (W := finiteIntersection W E)
      (fun ψ hψ hWψ ↦ ?_) ((biInter_finset_mem E).mpr hEd)
    obtain ⟨φ, j, hφ, rfl⟩ := exists_eq_append_singleton hψ
    have hall : ∀ α ∈ E, j ∈ V φ α ∧ j ∈ Uφ φ (c φ) := fun α hα ↦
      hWinv α φ j hφ (mem_of_superset hWψ (biInter_subset_of_mem hα))
    rcases lt_or_ge (c φ) k with hck | hck
    · by_cases hj : j ∈ Uφ φ E.card
      · exact Or.inl (mem_of_superset hj (hRanti (by omega)))
      · refine Or.inr ?_
        simp only [Fin, mem_iUnion, mem_image]
        exact ⟨φ, ⟨hφ, hck⟩, j, ⟨mem_iInter₂.mpr fun α hα ↦ (hall α hα).1, hj⟩, rfl⟩
    · exact Or.inl (mem_of_superset (hall α0 hα0).2 (hRanti hck))
  exact ⟨W α, fun χ hχ ↦ S.mem_of_forall_level (hWx α) hχ, hα⟩

end SimonSystem

end TopologyByExample.OpenProblems.Solutions.TbeOp2150

end
end _Consolidated_010

-- Source: TbeOp2150/Final.lean
section _Consolidated_011

/-!
# The Simon system produced by the construction

The final point filters of the continuum-length recursion are ultrafilters, since every subset
of `ℕ` was decided at some stage. With any ultrafilters extending the final index filters they
satisfy all the properties of a Simon system. The proof of `Final.y_ok` is adapted from
`exists_ok_ultrafilter` in `Theorems/OKUltrafilters.lean`, written by Codex (OpenAI's AI model)
under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters LinkedMatrix

namespace Final

/-- The final state. -/
def res : State := simonRecursion.result

theorem inv_res : Inv res (freeCols \ simonRecursion.totalI) (univ \ simonRecursion.totalK) :=
  simonRecursion.inv_result

theorem res_le (a : Stage) : res ≤ (simonRecursion.stages a).state :=
  simonRecursion.result_le a

theorem res_le_init : res ≤ initState := simonRecursion.result_le_init

theorem stageReq (a : Stage) : StageReq (schedule a) (simonRecursion.stages a).state :=
  simonRecursion.req a

theorem neBotF (φ : List ℕ) : NeBot (res.1 φ) := (inv_res.indepF φ).neBot

theorem neBotG (φ : List ℕ) : NeBot (res.2 φ) := (inv_res.indepG φ).neBot

theorem decided (M : Set ℕ) (φ : List ℕ) : M ∈ res.1 φ ∨ Mᶜ ∈ res.1 φ := by
  obtain ⟨a, ha⟩ := schedule_surjective (0, fun _ ↦ M, fun _ ↦ univ, fun _ ↦ [])
  obtain ⟨s1, hs1, hdec, -⟩ := stageReq a
  rw [ha] at hdec
  have hle := (State.le_iff.mp ((res_le a).trans hs1)).1 φ
  rcases hdec 0 φ with h | h
  · exact Or.inl (hle h)
  · exact Or.inr (hle h)

/-- The points. -/
def x (φ : List ℕ) : Ultrafilter ℕ :=
  Ultrafilter.ofComplNotMemIff (res.1 φ) fun M ↦ by
    have := neBotF φ
    refine ⟨fun h ↦ (decided M φ).resolve_right h, fun h hc ↦ ?_⟩
    exact compl_notMem h hc

theorem coe_x (φ : List ℕ) : (x φ : Filter ℕ) = res.1 φ := rfl

/-- The index ultrafilters. -/
def y (φ : List ℕ) : Ultrafilter ℕ :=
  haveI := neBotG φ
  Ultrafilter.of (res.2 φ)

theorem y_le (φ : List ℕ) : (y φ : Filter ℕ) ≤ res.2 φ := by
  have := neBotG φ
  exact Ultrafilter.of_le _

theorem mem_x {φ : List ℕ} {M : Set ℕ} : M ∈ x φ ↔ M ∈ res.1 φ := Iff.rfl

/-- In each stage's intermediate state, membership of a decided set agrees with the points. -/
theorem mem_s1_iff {a : Stage} {s1 : State} (hs1 : (simonRecursion.stages a).state ≤ s1)
    {M : Set ℕ} {φ : List ℕ} (hdec : M ∈ s1.1 φ ∨ Mᶜ ∈ s1.1 φ) : M ∈ s1.1 φ ↔ M ∈ x φ := by
  have hle := (State.le_iff.mp ((res_le a).trans hs1)).1 φ
  refine ⟨fun h ↦ hle h, fun h ↦ hdec.resolve_right fun hc ↦ ?_⟩
  exact (x φ).compl_notMem_iff.mpr h (hle hc)

theorem y_ok (φ : List ℕ) : IsOKUltrafilter Index (y φ) := by
  intro U hU
  obtain ⟨a, ha⟩ := schedule_surjective (0, fun _ ↦ univ, U, fun _ ↦ [])
  obtain ⟨-, -, -, -, hseq, -⟩ := stageReq a
  rw [ha] at hseq
  have hh : SequenceHandled Index (y φ : Filter ℕ) (decreasingSequence U) :=
    (hseq φ).mono ((y_le φ).trans ((State.le_iff.mp (res_le a)).2 φ))
  rcases hh with ⟨n, hn⟩ | ⟨V, hV, hVU⟩
  · exact False.elim (compl_notMem (decreasingSequence_mem hU n) hn)
  · refine ⟨V, hV, fun E hE ↦ (hVU E hE).subset ?_⟩
    intro z hz
    exact ⟨hz.1, fun hzU ↦ hz.2 (decreasingSequence_subset U E.card hzU)⟩

theorem y_free (φ : List ℕ) : (y φ : Filter ℕ) ≤ cofinite :=
  (y_le φ).trans ((State.le_iff.mp res_le_init).2 φ)

theorem lim (φ : List ℕ) (F : Set ℕ) (hF : F ∈ x φ) : {j | F ∈ x (φ ++ [j])} ∈ y φ :=
  y_le φ (inv_res.lim φ F hF)

theorem ok4 (n0 : ℕ) (U : ℕ → Set ℕ) (h0 : ∀ χ : List ℕ, χ.length < n0 → U 0 ∉ x χ)
    (hmono : ∀ (χ : List ℕ) (i k : ℕ), χ.length = n0 + i → i < k → U i ∈ x χ → U k ∈ x χ) :
    ∃ V : Index → Set ℕ, (∀ χ, (∀ k, U k ∈ x χ) → ∀ α, V α ∈ x χ) ∧
      ∀ E : Finset Index, E.Nonempty →
        (finiteIntersection V E \ decreasingSequence U E.card).Finite := by
  obtain ⟨a, ha⟩ := schedule_surjective (n0, U, fun _ ↦ univ, fun _ ↦ [])
  obtain ⟨s1, hs1, hdec, hok, -, -⟩ := stageReq a
  rw [ha] at hdec hok
  have hiff (k : ℕ) (χ : List ℕ) : U k ∈ s1.1 χ ↔ U k ∈ x χ := mem_s1_iff hs1 (hdec k χ)
  have hyp : StageHyp s1 n0 U := by
    refine ⟨fun χ hχ hU ↦ h0 χ hχ ((hiff 0 χ).mp hU), fun χ i k hχ hik hU ↦ ?_⟩
    exact (hiff k χ).mpr (hmono χ i k hχ hik ((hiff i χ).mp hU))
  obtain ⟨V, hV, hE⟩ := hok hyp
  refine ⟨V, fun χ hχ α ↦ ?_, hE⟩
  exact (State.le_iff.mp (res_le a)).1 χ (hV χ (fun k ↦ (hiff k χ).mpr (hχ k)) α)

/-- Only finitely many entries of one column at a fixed degree lie in a free ultrafilter. -/
theorem finite_column_mem (u : Ultrafilter ℕ) (hu : (u : Filter ℕ) ≤ cofinite) (β : Index)
    (n : ℕ) : {α | mat α β n ∈ u}.Finite := by
  by_contra hinf
  obtain ⟨E, hEsub, hE⟩ := Set.Infinite.exists_subset_card_eq hinf (n + 1)
  have hfin := mat_finite_excess β n E hE
  have hmem : (⋂ x ∈ E, mat x β n) ∈ u := (biInter_finset_mem E).mpr fun α hα ↦ hEsub hα
  exact hfin.compl_mem_cofinite |> hu |> fun h ↦ u.compl_notMem_iff.mpr hmem h

theorem kill5 (g : ℕ → List ℕ) : ∃ (T : Set ℕ) (n1 : ℕ), (∃ ψ, T ∈ x ψ) ∧
    ∀ φ : List ℕ, n1 ≤ φ.length → {j | φ ++ [j] ∉ g '' T} ∈ y φ := by
  obtain ⟨a, ha⟩ := schedule_surjective (0, fun _ ↦ univ, fun _ ↦ univ, g)
  obtain ⟨-, -, -, -, -, hkill⟩ := stageReq a
  rw [ha] at hkill
  have h1 := (State.le_iff.mp (res_le a)).1
  have h2 := (State.le_iff.mp (res_le a)).2
  rcases hkill with ⟨T, ψ, n1, hT, hn⟩ | ⟨β, W, hW, hWβ⟩
  · exact ⟨T, n1, ⟨ψ, h1 ψ hT⟩, fun φ hφ ↦ y_le φ (h2 φ (hn φ hφ))⟩
  · have hcount : (⋃ φ : List ℕ, {α | mat α β (φ.length + 1) ∈ y φ}).Countable :=
      countable_iUnion fun φ ↦ (finite_column_mem (y φ) (y_free φ) β _).countable
    obtain ⟨α, hα⟩ : ∃ α, α ∉ ⋃ φ : List ℕ, {α | mat α β (φ.length + 1) ∈ y φ} := by
      by_contra hc
      push Not at hc
      have huniv : (univ : Set Index).Countable := hcount.mono fun α _ ↦ hc α
      have := huniv.le_aleph0
      rw [mk_univ, cardinal_index] at this
      exact absurd this (not_le.mpr aleph0_lt_continuum)
    refine ⟨W α, 0, ⟨[], h1 [] (hW [] α)⟩, fun φ _ ↦ ?_⟩
    have hnot : mat α β (φ.length + 1) ∉ y φ := fun h ↦ hα (mem_iUnion.mpr ⟨φ, h⟩)
    refine mem_of_superset ((y φ).compl_mem_iff_notMem.mpr hnot) fun j hj hjW ↦ hj ?_
    exact hWβ φ α hjW

end Final

/-- The Simon system built by the construction. -/
def simonSystem : SimonSystem where
  x := Final.x
  y := Final.y
  A := sep
  mem_A φ := (State.le_iff.mp Final.res_le_init).1 φ (sep_mem_initF φ)
  A_child := sep_child
  A_disjoint _ _ hl hne := sep_disjoint hl hne
  lim := Final.lim
  y_free := Final.y_free
  y_ok := Final.y_ok
  ok4 := Final.ok4
  kill5 := Final.kill5

end TopologyByExample.OpenProblems.Solutions.TbeOp2150

end
end _Consolidated_011

-- Source: TbeOp2150/Section2P1.lean
section _Consolidated_012

/-!
# Countable families of non-points are nowhere dense

Every point of a Simon system contains a set lying in no member of a given countable family of
free ultrafilters that are not points (Simon's Lemmas 2.3–2.5). Consequently such a family is
nowhere dense in the closure of the points.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters

namespace SimonSystem

variable (S : SimonSystem)

/-- (P1) Each point has a set avoiding a countable family of free ultrafilters that are not
points. -/
theorem avoid_countable (C : Set (Ultrafilter ℕ)) (hC : C.Countable)
    (hCX : ∀ c ∈ C, c ∉ range S.x) (hfree : ∀ c ∈ C, (c : Filter ℕ) ≤ cofinite)
    (φ : List ℕ) : ∃ Q ∈ S.x φ, ∀ c ∈ C, Q ∉ c := by
  classical
  set n0 := φ.length with hn0
  have hW : ∀ m, ∃ W : Set ℕ, (∀ χ : List ℕ, χ.length ≤ m → W ∈ S.x χ) ∧
      ∀ d ∈ {c ∈ C | S.InCl (m + 1) c ∧ ¬ S.InCl m c}, W ∉ d := fun m ↦
    S.wp m _ (hC.mono fun _ hc ↦ hc.1) (fun d hd ↦ hd.2.1) (fun d hd ↦ hCX d hd.1)
      (fun d hd ↦ hd.2.2)
  choose W hW1 hW2 using hW
  obtain ⟨Qs, hQs1, hQs2⟩ := exists_seq_cover (D := {c ∈ C | ∀ m, ¬ S.InCl m c})
    (hC.mono (sep_subset _ _))
    (fun k Q ↦ ∀ χ : List ℕ, χ.length ≤ n0 + k + 1 → Qᶜ ∈ S.x χ) ∅
    (fun _ _ _ ↦ by rw [compl_empty]; exact univ_mem)
    (fun d hd k ↦ by
      have := hd.2 (n0 + k + 1)
      unfold InCl at this
      push Not at this
      obtain ⟨Q, hQ, hQ'⟩ := this
      exact ⟨Q, fun χ hχ ↦ S.mem_of_forall_level
        (fun ψ hψ ↦ Ultrafilter.compl_mem_iff_notMem.mpr (hQ' ψ hψ)) hχ, hQ⟩)
  let U : ℕ → Set ℕ := fun k ↦ if k = 0 then S.A φ ∩ W n0 else W (n0 + k) ∩ (Qs (k - 1))ᶜ
  have hU0 : U 0 = S.A φ ∩ W n0 := by simp only [↓reduceIte, U]
  have hUk : ∀ k, k ≠ 0 → U k = W (n0 + k) ∩ (Qs (k - 1))ᶜ := fun k hk ↦ by simp only [hk,
      ↓reduceIte, U]
  have hUW : ∀ k, U k ⊆ W (n0 + k) := by
    intro k
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · rw [hU0]
      exact inter_subset_right
    · rw [hUk k (by omega)]
      exact inter_subset_left
  have hUmem : ∀ k, k ≠ 0 → ∀ χ : List ℕ, χ.length ≤ n0 + k → U k ∈ S.x χ := by
    intro k hk χ hχ
    rw [hUk k hk]
    exact inter_mem (hW1 _ χ hχ) (hQs1 (k - 1) χ (by omega))
  obtain ⟨V, hV1, hV2⟩ := S.ok4 n0 U (fun χ hχ h0 ↦ by
      rw [hU0] at h0
      have := S.eq_of_A_mem (by omega) (mem_of_superset h0 inter_subset_left)
      rw [this] at hχ
      omega)
    (fun χ i k hχ hik _ ↦ hUmem k (by omega) χ (by omega))
  have hUφ : ∀ k, U k ∈ S.x φ := by
    intro k
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · rw [hU0]
      exact inter_mem (S.mem_A φ) (hW1 n0 φ le_rfl)
    · exact hUmem k (by omega) φ (by omega)
  have hmiss : ∀ c ∈ C, ∃ k, U k ∉ c := by
    intro c hc
    by_cases h0 : S.InCl n0 c
    · refine ⟨0, fun hU ↦ hCX c hc ⟨φ, ?_⟩⟩
      rw [hU0] at hU
      exact (S.eq_of_inCl_of_A_mem h0 rfl (mem_of_superset hU inter_subset_left)).symm
    by_cases hex : ∃ m, S.InCl m c
    · have hm' := Nat.find_spec hex
      have hlt : n0 < Nat.find hex := by
        by_contra hle
        exact h0 (hm'.mono (by omega))
      obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_lt hlt
      have hnot : ¬ S.InCl (n0 + k) c := Nat.find_min hex (by omega)
      refine ⟨k, fun hU ↦ hW2 (n0 + k) c ⟨hc, hk ▸ hm', hnot⟩ (mem_of_superset hU (hUW k))⟩
    · push Not at hex
      obtain ⟨k, hk⟩ := hQs2 c ⟨hc, hex⟩
      refine ⟨k + 1, fun hU ↦ Ultrafilter.compl_notMem_iff.mpr hk ?_⟩
      rw [hUk (k + 1) (by omega)] at hU
      exact mem_of_superset hU inter_subset_right
  obtain ⟨α, hα⟩ := exists_index_avoiding hV2 hC hfree hmiss
  exact ⟨V α, hV1 φ hUφ α, hα⟩

/-- A countable family of free ultrafilters that are not points is nowhere dense. -/
theorem nd_of_countable (C : Set (Ultrafilter ℕ)) (hC : C.Countable)
    (hCX : ∀ c ∈ C, c ∉ range S.x) (hfree : ∀ c ∈ C, (c : Filter ℕ) ≤ cofinite) : S.ND C := by
  intro ψ Q0 hQ0
  obtain ⟨Q, hQ, hQc⟩ := S.avoid_countable C hC hCX hfree ψ
  exact ⟨ψ, Q0 ∩ Q, inter_subset_left, inter_mem hQ0 hQ,
    fun v hv hm ↦ hQc v hv (mem_of_superset hm inter_subset_right)⟩

end SimonSystem

end TopologyByExample.OpenProblems.Solutions.TbeOp2150

end
end _Consolidated_012
