/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.OpenProblems.Resolved.FastBranches
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.OpenProblems.Resolved.CoherentFinite
import TopologyByExample.OpenProblems.Resolved.Towers

/-!
# A dominating family whose large covers are groupable

Let `C k` be sets of finite sequences of natural numbers. They describe a sequence of open sets in
the Baire space, and all such sequences are obtained in this way. Under the continuum hypothesis we
construct a dominating family `x α`, `α < ω₁`, in the Baire space, such that for every sequence `C`
of this kind, if each `x α` is in infinitely many of the open sets, there is a partition of the
natural numbers into finite intervals such that for every finite subfamily there are infinitely many
intervals `I` for which each member of the subfamily is in the `k`-th open set for some `k ∈ I`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FastBranches

open PiNat (res)

/-- The indices of the open sets which contain `z`. -/
@[expose] def indices (C : ℕ → Set (List ℕ)) (z : ℕ → ℕ) : Set ℕ := {k | Through (C k) z}

/-- Branches in infinitely many of the open sets grow arbitrarily fast above each sequence. -/
private def Rich (C : ℕ → Set (List ℕ)) : Prop :=
  ∀ γ s, ∃ z, Branch γ s z ∧ {k | Through (C k) z}.Infinite

/-- The intervals which catch all members of a finite family. -/
@[expose] def caught (C : ℕ → Set (List ℕ)) (a : ℕ → ℕ) (x : OmegaOne → ℕ → ℕ)
    (S : Finset OmegaOne) : Set ℕ :=
  {i | ∀ β ∈ S, ∃ k ∈ Ico (a i) (a (i + 1)), Through (C k) (x β)}

private theorem caught_congr {C : ℕ → Set (List ℕ)} {a a' : ℕ → ℕ} {x x' : OmegaOne → ℕ → ℕ}
    {S : Finset OmegaOne} (ha : a = a') (hx : ∀ β ∈ S, x β = x' β) :
    caught C a x S = caught C a' x' S := by
  subst ha
  exact Set.ext fun i ↦ forall₂_congr fun β hβ ↦ by rw [hx β hβ]

/-- The property of the intervals in `exists_partition`. -/
private def Splits (C : ℕ → Set (List ℕ)) (a : ℕ → ℕ) : Prop :=
  StrictMono a ∧ a 0 = 0 ∧
    ∀ γ s, ∃ j, ∀ i ≥ j, ∃ k ∈ Ico (a i) (a (i + 1)), ∃ t, Above γ s t ∧ Hit (C k) t

section Recursion

variable (c : OmegaOne → ℕ → Set (List ℕ)) (g : OmegaOne → ℕ → ℕ)

/-- The `α`-th sequence of open sets has to be taken care of. -/
private def Live (F : OmegaOne → (ℕ → ℕ) × (ℕ → ℕ)) (α : OmegaOne) : Prop :=
  Rich (c α) ∧ ∀ β < α, (indices (c α) (F β).1).Infinite

private theorem Live.congr {F F' : OmegaOne → (ℕ → ℕ) × (ℕ → ℕ)} {α : OmegaOne}
    (h : Live c F α) (hF : ∀ β < α, F β = F' β) : Live c F' α :=
  ⟨h.1, fun β hβ ↦ hF β hβ ▸ h.2 β hβ⟩

/-- The induction hypothesis. -/
private def Good (α : OmegaOne) (F : OmegaOne → (ℕ → ℕ) × (ℕ → ℕ)) : Prop :=
  (Live c F α → Splits (c α) (F α).2) ∧
  (∀ η ≤ α, Live c F η → ∀ S : Finset OmegaOne, (∀ β ∈ S, β ≤ α) →
    (caught (c η) (F η).2 (fun β ↦ (F β).1) S).Infinite) ∧
  (¬ Rich (c α) → ¬ (indices (c α) (F α).1).Infinite) ∧
  ∃ N, ∀ n ≥ N, g α n ≤ (F α).1 n

private theorem Good.congr {α : OmegaOne} {F F' : OmegaOne → (ℕ → ℕ) × (ℕ → ℕ)}
    (hF : ∀ β ≤ α, F β = F' β) (h : Good c g α F) : Good c g α F' := by
  have hF' : ∀ β ≤ α, F' β = F β := fun β hβ ↦ (hF β hβ).symm
  refine ⟨fun hl ↦ ?_, fun η hη hl S hS ↦ ?_, ?_, ?_⟩
  · rw [hF' α le_rfl]
    exact h.1 (hl.congr c fun β hβ ↦ hF' β hβ.le)
  · rw [caught_congr (x' := fun β ↦ (F β).1) (congrArg Prod.snd (hF' η hη)) fun β hβ ↦
      congrArg Prod.fst (hF' β (hS β hβ))]
    exact h.2.1 η hη (hl.congr c fun β hβ ↦ hF' β (hβ.le.trans hη)) S hS
  · rw [hF' α le_rfl]
    exact h.2.2.1
  · rw [hF' α le_rfl]
    exact h.2.2.2

private theorem exists_le {α : OmegaOne} {S : Finset OmegaOne} {η : OmegaOne} (hη : η < α)
    (hS : ∀ β ∈ S, β < α) : ∃ δ < α, η ≤ δ ∧ ∀ β ∈ S, β ≤ δ := by
  classical
  refine ⟨(insert η S).max' (Finset.insert_nonempty _ _), (Finset.max'_lt_iff _ _).2 ?_,
    Finset.le_max' _ _ (Finset.mem_insert_self _ _), fun β hβ ↦
      Finset.le_max' _ _ (Finset.mem_insert_of_mem hβ)⟩
  intro β hβ
  rcases Finset.mem_insert.1 hβ with rfl | hβ
  · exact hη
  · exact hS β hβ

private theorem step (α : OmegaOne) (f : OmegaOne → (ℕ → ℕ) × (ℕ → ℕ))
    (hf : ∀ β < α, Good c g β f) : ∃ t, Good c g α (Function.update f α t) := by
  classical
  have hctb : (Iio α).Countable := OmegaOne.countable_Iio α
  -- the intervals for `α`
  obtain ⟨a, haS, haY⟩ : ∃ a, (Live c f α → Splits (c α) a) ∧ (Live c f α → ∀ β < α, ∃ j,
      ∀ i ≥ j, ∃ k ∈ Ico (a i) (a (i + 1)), Through (c α k) (f β).1) := by
    by_cases h : Live c f α
    · obtain ⟨a, h1, h2, h3, h4⟩ := exists_partition h.1
        (𝒜 := (fun β ↦ indices (c α) (f β).1) '' Iio α) (hctb.image _) (by
          rintro _ ⟨β, hβ, rfl⟩
          exact h.2 β hβ)
      exact ⟨a, fun _ ↦ ⟨h1, h2, h4⟩, fun _ β hβ ↦ h3 _ (mem_image_of_mem _ hβ)⟩
    · exact ⟨id, fun h' ↦ (h h').elim, fun h' ↦ (h h').elim⟩
  let b (η : OmegaOne) : ℕ → ℕ := if η = α then a else (f η).2
  have hbα : b α = a := ite_eq_left rfl
  have hb {η : OmegaOne} (h : η ≠ α) : b η = (f η).2 := ite_eq_right h
  have hbS {η : OmegaOne} (hη : η ≤ α) (hl : Live c f η) : Splits (c η) (b η) := by
    rcases hη.eq_or_lt with rfl | hη
    · exact hbα ▸ haS hl
    · exact hb hη.ne ▸ (hf η hη).1 hl
  have hJ {η : OmegaOne} (hη : η ≤ α) (hl : Live c f η) (S : Finset OmegaOne)
      (hS : ∀ β ∈ S, β < α) : (caught (c η) (b η) (fun β ↦ (f β).1) S).Infinite := by
    rcases hη.eq_or_lt with rfl | hη
    · rw [hbα]
      choose! j hj using haY hl
      refine infinite_of_forall_exists_gt fun n ↦ ⟨S.sup j + n + 1, fun β hβ ↦ ?_, by omega⟩
      have h1 : j β ≤ S.sup j := Finset.le_sup hβ
      exact hj β (hS β hβ) _ (by omega)
    · rw [hb hη.ne]
      obtain ⟨δ, hδ, hηδ, hSδ⟩ := exists_le hη hS
      exact (hf δ hδ).2.1 η hηδ hl S hSδ
  -- the starting point
  obtain ⟨γ₀, s₀, h₀⟩ : ∃ γ₀ s₀, ¬ Rich (c α) → ∀ z, Branch γ₀ s₀ z →
      ¬ (indices (c α) z).Infinite := by
    by_cases h : Rich (c α)
    · exact ⟨fun _ ↦ 0, [], fun h' ↦ (h' h).elim⟩
    · simp only [Rich, not_forall, not_exists, not_and] at h
      obtain ⟨γ₀, s₀, h⟩ := h
      exact ⟨γ₀, s₀, fun _ ↦ h⟩
  let γ (t : List ℕ) : ℕ := max (γ₀ t) (g α t.length)
  -- the tasks
  let ι : Type := Iic α × Finset (Iio α) × ℕ
  have : Countable (Iic α) := (OmegaOne.countable_Iic α).to_subtype
  have : Countable (Iio α) := hctb.to_subtype
  have : Nonempty ι := ⟨⟨α, mem_Iic.2 le_rfl⟩, ∅, 0⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  let val (S : Finset (Iio α)) : Finset OmegaOne := S.image Subtype.val
  have hval (S : Finset (Iio α)) : ∀ β ∈ val S, β < α := fun β hβ ↦ by
    obtain ⟨β', -, rfl⟩ := Finset.mem_image.1 hβ
    exact β'.property
  let D (p : ι) : Set (List ℕ) := {t | Live c f p.1 → ∃ i > p.2.2,
    i ∈ caught (c p.1) (b p.1) (fun β ↦ (f β).1) (val p.2.1) ∧
      ∃ k ∈ Ico (b p.1 i) (b p.1 (i + 1)), Hit (c p.1 k) t}
  obtain ⟨z, hz, hzD⟩ := exists_branch (γ := γ) (s := s₀) (D := fun n ↦ D (e n)) fun n t _ ↦ by
    by_cases hl : Live c f (e n).1
    · obtain ⟨j, hj⟩ := (hbS (e n).1.property hl).2.2 γ t
      obtain ⟨i, hi, hij⟩ := (hJ (e n).1.property hl _ (hval (e n).2.1)).exists_gt
        (max (e n).2.2 j)
      obtain ⟨k, hk, t', ht', hit⟩ := hj i ((le_max_right _ _).trans hij.le)
      exact ⟨t', fun _ ↦ ⟨i, (le_max_left _ _).trans_lt hij, hi, k, hk, hit⟩, ht'⟩
    · exact ⟨t, fun h ↦ (hl h).elim, Relation.ReflTransGen.refl⟩
  refine ⟨(z, a), ?_⟩
  set F := Function.update f α (z, a) with hFdef
  have hFα : F α = (z, a) := Function.update_self _ _ _
  have hF {β : OmegaOne} (h : β < α) : F β = f β := Function.update_of_ne h.ne _ _
  have hlive {η : OmegaOne} (hη : η ≤ α) (h : Live c F η) : Live c f η :=
    h.congr c fun β hβ ↦ hF (hβ.trans_le hη)
  refine ⟨fun h ↦ ?_, fun η hη hl S hS ↦ ?_, fun h ↦ ?_, s₀.length, fun n hn ↦ ?_⟩
  · rw [hFα]
    exact haS (hlive le_rfl h)
  · have hFb : (F η).2 = b η := by
      rcases hη.eq_or_lt with rfl | hη
      · rw [hFα, hbα]
      · rw [hF hη, hb hη.ne]
    rw [hFb]
    refine infinite_of_forall_exists_gt fun j ↦ ?_
    obtain ⟨n, hn⟩ := he (⟨η, hη⟩, S.subtype (· ∈ Iio α), j)
    obtain ⟨m, hm⟩ := hzD n
    rw [hn] at hm
    obtain ⟨i, hij, hi, k, hk, hit⟩ := hm (hlive hη hl)
    refine ⟨i, fun β hβ ↦ ?_, hij⟩
    rcases (hS β hβ).eq_or_lt with rfl | hβα
    · dsimp only
      rw [hFα]
      exact ⟨k, hk, through_iff.2 ⟨m, hit⟩⟩
    · dsimp only
      rw [hF hβα]
      exact hi β (Finset.mem_image.2 ⟨⟨β, hβα⟩, Finset.mem_subtype.2 hβ, rfl⟩)
  · rw [hFα]
    exact h₀ h z ⟨hz.1, fun n hn ↦ (le_max_left _ _).trans (hz.2 n hn)⟩
  · rw [hFα]
    have h1 := (le_max_right (γ₀ (res z n)) _).trans (hz.2 n hn)
    rwa [PiNat.res_length] at h1

end Recursion

/-- The dominating family. -/
theorem exists_family (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) : ∃ x : OmegaOne → ℕ → ℕ,
    (∀ g : ℕ → ℕ, ∃ α, ∃ N, ∀ n ≥ N, g n ≤ x α n) ∧
    ∀ C : ℕ → Set (List ℕ), (∀ α, (indices C (x α)).Infinite) →
      ∃ a : ℕ → ℕ, StrictMono a ∧ a 0 = 0 ∧ ∀ S, (caught C a x S).Infinite := by
  obtain ⟨c, hc⟩ := Towers.exists_enumeration hCH (T := ℕ → Set (List ℕ)) (by simp)
  obtain ⟨g, hg⟩ := Towers.exists_enumeration hCH (T := ℕ → ℕ) (by simp)
  obtain ⟨F, hF⟩ := CoherentFinite.exists_rec (I := OmegaOne) (Good c g)
    (fun α f f' h ↦ Good.congr c g h) (step c g)
  refine ⟨fun α ↦ (F α).1, fun g' ↦ ?_, fun C hC ↦ ?_⟩
  · obtain ⟨α, rfl⟩ := hg g'
    exact ⟨α, (hF α).2.2.2⟩
  · obtain ⟨α, rfl⟩ := hc C
    have hl : Live c F α := ⟨by_contra fun h ↦ (hF α).2.2.1 h (hC α), fun β _ ↦ hC β⟩
    obtain ⟨h1, h2, -⟩ := (hF α).1 hl
    refine ⟨(F α).2, h1, h2, fun S ↦ ?_⟩
    obtain ⟨u, hu⟩ := (insert α S).bddAbove
    exact (hF u).2.1 α (hu (Finset.mem_coe.2 (Finset.mem_insert_self _ _))) hl S fun β hβ ↦
      hu (Finset.mem_coe.2 (Finset.mem_insert_of_mem hβ))

end TopologyByExample.OpenProblems.Resolved.FastBranches
