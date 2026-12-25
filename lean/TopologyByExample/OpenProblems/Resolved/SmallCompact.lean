/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoherentFinite
public import Mathlib.Topology.Separation.Hausdorff

/-!
# A compact space of size `ℵ₁` with a point-finite family of neighbourhoods

There is a compact Hausdorff space of size at most `ℵ₁` with a point `z` and a dense set `E`, and
with neighbourhoods `N ξ` of `z` for all countable ordinals `ξ`, such that every point of `E` is in
only finitely many of the sets `N ξ`. The space consists of subsets of `ω₁`: it is the closure of
the family of those sets of a coherent system of finite sets that have small size. Every member of
the closure is an initial segment or a set of the system, which bounds the number of its points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SmallCompact

open CoherentFinite

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

theorem agree_mem_nhds {I : Type*} (z : I → Bool) (A : Finset I) :
    {w : I → Bool | ∀ b ∈ A, w b = z b} ∈ 𝓝 z := by
  have : {w : I → Bool | ∀ b ∈ A, w b = z b} = ⋂ b ∈ A, (fun w : I → Bool => w b) ⁻¹' {z b} := by
    ext
    simp
  rw [this, biInter_finset_mem]
  intro b _
  have hopen : IsOpen ((fun w : I → Bool => w b) ⁻¹' {z b}) :=
    (isOpen_discrete ({z b} : Set Bool)).preimage (continuous_apply b)
  exact hopen.mem_nhds rfl

theorem mem_closure_iff_agree {I : Type*} {z : I → Bool} {S : Set (I → Bool)} :
    z ∈ closure S ↔ ∀ A : Finset I, ∃ w ∈ S, ∀ b ∈ A, w b = z b := by
  refine ⟨fun h A => ?_, fun h => ?_⟩
  · obtain ⟨w, hw, hwS⟩ := mem_closure_iff_nhds.1 h _ (agree_mem_nhds z A)
    exact ⟨w, hwS, hw⟩
  · refine mem_closure_iff_nhds.2 fun U hU => ?_
    rw [nhds_pi] at hU
    obtain ⟨A, t, ht, hts⟩ := Filter.mem_pi'.1 hU
    obtain ⟨w, hwS, hw⟩ := h A
    refine ⟨w, hts fun b hb => ?_, hwS⟩
    rw [hw b hb]
    exact mem_of_mem_nhds (ht b)

open Classical in
/-- The indicator of a finite set. -/
private noncomputable def ind (A : Finset Ω₁) : Ω₁ → Bool := fun ξ => decide (ξ ∈ A)

private theorem ind_eq {A : Finset Ω₁} {ξ : Ω₁} : ind A ξ = true ↔ ξ ∈ A := by simp [ind]

private theorem agree_iff {A : Finset Ω₁} {S : Ω₁ → Bool} {ξ : Ω₁} (h : ind A ξ = S ξ) :
    ξ ∈ A ↔ S ξ = true := by rw [← h, ind_eq]

variable (F : Ω₁ → ℕ → Finset Ω₁)

/-- The sets of level `n` of small size. -/
private def fam (n : ℕ) : Set (Ω₁ → Bool) :=
  {S | ∃ α, (F α n).card ≤ n + 1 ∧ S = ind (F α n)}

variable {F}

/-- A member of the closure of one level which has a member is a set of the system. -/
private theorem mem_closure_fam (hF : ∀ α, Good F α) {n : ℕ} {S : Ω₁ → Bool}
    (h : S ∈ closure (fam F n)) {ξ : Ω₁} (hξ : S ξ = true) : ∃ μ, S = ind (F μ n) := by
  classical
  rw [mem_closure_iff_agree] at h
  have hcard : ∀ A : Finset Ω₁, (∀ b ∈ A, S b = true) → A.card ≤ n + 1 := by
    intro A hA
    obtain ⟨_, ⟨α, hα, rfl⟩, hw⟩ := h A
    exact (Finset.card_le_card fun b hb => (agree_iff (hw b hb)).2 (hA b hb)).trans hα
  have hfin : {b | S b = true}.Finite := by
    by_contra hinf
    obtain ⟨A, hA, hAc⟩ := Set.Infinite.exists_subset_card_eq hinf (n + 2)
    have := hcard A fun b hb => hA hb
    omega
  obtain ⟨μ, hμ, hmax⟩ := hfin.toFinset.exists_max_image id ⟨ξ, hfin.mem_toFinset.2 hξ⟩
  have hμS : S μ = true := hfin.mem_toFinset.1 hμ
  refine ⟨μ, funext fun η => ?_⟩
  obtain ⟨_, ⟨α, hα, rfl⟩, hw⟩ := h (insert η (hfin.toFinset ∪ F μ n))
  have hμα : μ ∈ F α n := (agree_iff (hw μ (by simp [hμS]))).2 hμS
  have h1 := (hF α).coherent n μ hμα η
  have h2 := agree_iff (hw η (by simp))
  rw [Bool.eq_iff_iff, ind_eq, h1, h2]
  exact ⟨fun h => ⟨h, hmax η (hfin.mem_toFinset.2 h)⟩, fun h => h.1⟩

private theorem closure_cases (hF : ∀ α, Good F α) {S : Ω₁ → Bool}
    (h : S ∈ closure (⋃ n, fam F n)) :
    (∀ η ξ, η < ξ → S ξ = true → S η = true) ∨ ∃ μ n, S = ind (F μ n) := by
  classical
  by_contra hne
  push Not at hne
  obtain ⟨⟨η, ξ, hηξ, hξ, hη⟩, hne⟩ := hne
  obtain ⟨m, hm⟩ := (hF ξ).exists_mem η hηξ.le
  have hsub : S ∈ closure (⋃ n ∈ Finset.range m, fam F n) := by
    rw [mem_closure_iff_agree] at h ⊢
    intro A
    obtain ⟨w, hw, hA⟩ := h (insert η (insert ξ A))
    obtain ⟨n, hn⟩ := mem_iUnion.1 hw
    refine ⟨w, mem_iUnion₂.2 ⟨n, ?_, hn⟩, fun b hb => hA b (by simp [hb])⟩
    obtain ⟨α, hα, rfl⟩ := hn
    rw [Finset.mem_range]
    by_contra hmn
    have h1 : ξ ∈ F α n := (agree_iff (hA ξ (by simp))).2 hξ
    have h2 : η ∈ F α n :=
      (((hF α).coherent n ξ h1 η).1 ((hF ξ).mono m n (not_lt.1 hmn) hm)).1
    exact hη ((agree_iff (hA η (by simp))).1 h2)
  rw [Finset.closure_biUnion] at hsub
  obtain ⟨n, -, hn⟩ := mem_iUnion₂.1 hsub
  obtain ⟨μ, hμ⟩ := mem_closure_fam hF hn hξ
  exact hne μ n hμ

/-- A small compact space with a point-finite family of neighbourhoods of a point. -/
theorem exists_space : ∃ (Z : Type) (_ : TopologicalSpace Z) (z : Z) (E : Set Z) (N : Ω₁ → Set Z),
    CompactSpace Z ∧ T2Space Z ∧ #Z ≤ ℵ₁ ∧ Dense E ∧ z ∉ E ∧
    (∀ ξ, IsOpen (N ξ) ∧ z ∈ N ξ) ∧ ∀ e ∈ E, {ξ | e ∈ N ξ}.Finite := by
  classical
  obtain ⟨F, hF⟩ := exists_good
  let S : Set (Ω₁ → Bool) := closure (⋃ n, fam F n)
  have hz : (fun _ => true) ∈ S := by
    refine mem_closure_iff_agree.2 fun A => ?_
    obtain ⟨α, hα⟩ := OrdinalCombinatorics.exists_bound_of_countable A.countable_toSet
    have h1 : ∀ b ∈ A, ∃ n, b ∈ F α n := fun b hb => (hF α).exists_mem b (hα hb).le
    choose! M hM using h1
    obtain ⟨N, hN⟩ := (hF α).small 0
    let n := max N (A.sup M)
    refine ⟨ind (F α n), mem_iUnion.2 ⟨n, α, by simpa using hN n (le_max_left _ _), rfl⟩,
      fun b hb => ind_eq.2 ((hF α).mono (M b) n ?_ (hM b hb))⟩
    exact (Finset.le_sup hb).trans (le_max_right _ _)
  have hcard : #S ≤ ℵ₁ := by
    have hΩ : #Ω₁ ≤ ℵ₁ := by simp
    have hsub : S ⊆ {fun _ => true} ∪ range (fun β : Ω₁ => fun ξ => decide (ξ < β)) ∪
        range fun p : Ω₁ × ℕ => ind (F p.1 p.2) := by
      intro T hT
      rcases closure_cases hF hT with h | ⟨μ, n, h⟩
      · refine Or.inl ?_
        by_cases hall : ∀ ξ, T ξ = true
        · exact Or.inl (funext hall)
        · push Not at hall
          obtain ⟨β, hβ, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := Ω₁))
            {ξ | T ξ ≠ true} hall
          refine Or.inr ⟨β, funext fun ξ => ?_⟩
          rw [Bool.eq_iff_iff, decide_eq_true_iff]
          refine ⟨fun h => not_not.1 fun h' => hmin ξ h' h, fun h' => ?_⟩
          rcases lt_trichotomy ξ β with h1 | h1 | h1
          · exact h1
          · exact absurd (h1 ▸ h') hβ
          · exact absurd (h β ξ h1 h') hβ
      · exact Or.inr ⟨(μ, n), h.symm⟩
    have h0 : ℵ₀ ≤ (ℵ₁ : Cardinal.{0}) := aleph0_le_aleph 1
    refine (mk_le_mk_of_subset hsub).trans ((mk_union_le _ _).trans ?_)
    refine add_le_of_le h0 ((mk_union_le _ _).trans (add_le_of_le h0 ?_ ?_)) ?_
    · simpa using one_le_aleph0.trans h0
    · exact mk_range_le.trans hΩ
    · refine mk_range_le.trans ?_
      rw [mk_prod, lift_id, lift_id, mk_nat]
      exact mul_le_of_le h0 hΩ h0
  let E : Set S := {T | {ξ | T.val ξ = true}.Finite}
  refine ⟨S, inferInstance, ⟨_, hz⟩, E, fun ξ => {T | T.val ξ = true},
    isCompact_iff_compactSpace.1 isClosed_closure.isCompact, inferInstance, hcard, ?_, ?_, ?_, ?_⟩
  · have hEF : ∀ T ∈ ⋃ n, fam F n, {ξ | T ξ = true}.Finite := by
      intro T hT
      obtain ⟨n, α, -, rfl⟩ := mem_iUnion.1 hT
      exact (F α n).finite_toSet.subset fun ξ hξ => ind_eq.1 hξ
    intro T
    rw [closure_subtype]
    refine closure_mono (fun T' hT' => ?_) T.property
    exact ⟨⟨T', subset_closure hT'⟩, hEF T' hT', rfl⟩
  · intro h
    have h1 : (Set.univ : Set Ω₁).Finite := h.subset fun _ _ => rfl
    obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable h1.countable
    exact lt_irrefl b (hb (mem_univ b))
  · intro ξ
    have hc : Continuous fun T : S => T.val ξ := (continuous_apply ξ).comp continuous_subtypeVal
    exact ⟨hc.isOpen_preimage _ (isOpen_discrete ({true} : Set Bool)), rfl⟩
  · exact fun e he => he

end TopologyByExample.OpenProblems.Resolved.SmallCompact
