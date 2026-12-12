/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2150.State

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
  simp [Pattern.realization, Pattern.single]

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
