/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Spec
public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Complete
public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.HomogExtend

/-!
# Balogh's Lemma 5.1: a homogeneous column, and the intersection of the `G k`

Given choice data `D` and models `Mo` for open sets `G k ⊇ (W k)ᶜ` in Balogh's space, we find a
good column (above `A`, with control pair on `A`) that is homogeneous at every stage of `R`.
Since the stages `ξs k` serving the covers `(W k, G k)` belong to `R`, and the point `(γ, k)` of
such a column lies outside `W k`, the whole column lies in the second piece at `ξs k`, which
refines `G k`. Hence `⋂ k, G k` is nonempty: this is the step showing that Balogh's space is not
countably metacompact.

The homogeneous column is obtained from the extension step (`Models.exists_extend`) applied in two
ways: to a constant sequence, after passing to a subsequence along which the side at the first
non-homogeneous stage is constant (successor step), and to an increasing sequence (limit step).
The resulting order on good columns, along which the first non-homogeneous stage strictly
increases, has a maximal element by Zorn's lemma, since its chains are countable.

## Main results

* `TopologyByExample.ScreenableDowker.Models.exists_good_Θ_eq_top`: Lemma 5.1.
* `TopologyByExample.ScreenableDowker.nonempty_iInter_of_models`: the open sets `G k` have
  nonempty intersection.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.ScreenableDowker

variable {C I : Type} [LinearOrder C] [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I]

namespace Models

variable {req : I → Request C} {ctrl : C → Ctrl C} {G : ℕ → Set (C × ℕ)}
variable {D : ChoiceData req ctrl G} {Mo : Models D}

/-- The relation of the construction: `Θ` strictly increases, and the columns agree at the stages
of `R` below `Θ γ` (coherence). -/
def Step (Mo : Models D) (γ γ' : C) : Prop :=
  Mo.Θ γ < Mo.Θ γ' ∧
    ∀ ξ ∈ Mo.R, (ξ : WithTop I) < Mo.Θ γ → (baloghFrame req ctrl).Agree ξ γ γ'

/-- The relation `Step` is transitive. -/
theorem Step.trans {a b c : C} (h₁ : Mo.Step a b) (h₂ : Mo.Step b c) : Mo.Step a c :=
  ⟨h₁.1.trans h₂.1, fun ξ hξ hlt ↦ (h₁.2 ξ hξ hlt).trans (h₂.2 ξ hξ (hlt.trans h₁.1))⟩

/-- Good columns exist. -/
theorem exists_good (hS : Setting req ctrl) : ∃ γ, Mo.Good γ := by
  obtain ⟨β₀, hβ₀⟩ := hS.bounded Mo.A Mo.countable_A
  obtain ⟨γ, hγ, hctrl⟩ :=
    hS.recurrent ⟨Mo.A, fun _ ↦ none⟩ Mo.countable_A (by simp) (by simp) β₀
  exact ⟨γ, by rw [hctrl], fun a ha ↦ (hβ₀ a ha).trans hγ⟩

/-- **Successor step** (Claims 1–5 of the exposition). A good column that is not homogeneous at
some stage of `R` has a `Step`-successor. -/
theorem exists_step_of_ne_top (hS : Setting req ctrl) {γ : C} (hγ : Mo.Good γ)
    (hΘ : Mo.Θ γ ≠ ⊤) : ∃ γ', Mo.Good γ' ∧ Mo.Step γ γ' := by
  obtain ⟨θ, hθ, -, -⟩ := Mo.Θ_mem hΘ
  obtain ⟨α, k, hr⟩ := Mo.exists_isRefl (fun _ ↦ γ) (fun _ ↦ hγ.2)
  obtain ⟨φ, hφ, -, hφP⟩ :=
    exists_strictMono_iff (fun n ↦ (baloghFrame req ctrl).side θ (γ, k n)) 0
  have hr' := hr.comp hφ
  let B : ℕ → Set I := fun _ ↦ Iic θ
  have hB : ∀ n, ∀ ξ ∈ B n, ∀ η < ξ, η ∈ B n := fun _ _ hξ _ hη ↦
    (hη.le.trans hξ : _ ≤ θ)
  have hlow : ∀ ξ ∈ Mo.R, ξ < θ → (baloghFrame req ctrl).Hom ξ γ := fun ξ hξR hlt ↦
    Mo.hom_of_lt_Θ hξR (hθ ▸ WithTop.coe_lt_coe.2 hlt)
  have hcons : Mo.Consistent ((fun _ ↦ γ) ∘ φ) (k ∘ φ) B := by
    intro m n ξ hξR hξm _
    rcases (hξm : ξ ≤ θ).lt_or_eq with hlt | rfl
    · exact hlow ξ hξR hlt _ _
    · exact hφP m n
  obtain ⟨γ', hγ', hpiece⟩ := Mo.exists_extend hS hr' hB hcons
  have key : ∀ ξ ∈ Mo.R, ξ ≤ θ → ∀ j, ∃ n, ((baloghFrame req ctrl).side ξ (γ', j) ↔
      (baloghFrame req ctrl).side ξ (γ, k (φ n))) := by
    intro ξ hξR hξθ j
    obtain ⟨n₀, hn₀⟩ :=
      side_iff_of_piece hr' (fun _ ↦ hγ) hpiece hξR (N := 0) (fun _ _ ↦ hξθ)
    have hkn : n₀ + j + 1 ≤ k (φ (n₀ + j + 1)) := hr'.mono.id_le (n₀ + j + 1)
    exact ⟨n₀ + j + 1, hn₀ (n₀ + j + 1) (by omega) j (by change j < k (φ _); omega)⟩
  have hhom : ∀ ξ ∈ Mo.R, ξ ≤ θ → (baloghFrame req ctrl).Hom ξ γ' := by
    intro ξ hξR hξθ j j'
    obtain ⟨n, hn⟩ := key ξ hξR hξθ j
    obtain ⟨n', hn'⟩ := key ξ hξR hξθ j'
    rw [hn, hn']
    rcases hξθ.lt_or_eq with hlt | rfl
    · exact hlow ξ hξR hlt _ _
    · exact hφP n n'
  refine ⟨γ', hγ', ?_, ?_⟩
  · rw [hθ]
    exact Mo.lt_Θ hhom
  · intro ξ hξR hlt j
    have hlt' : ξ < θ := WithTop.coe_lt_coe.1 (hθ ▸ hlt)
    obtain ⟨n, hn⟩ := key ξ hξR hlt'.le j
    rw [hn]
    exact hlow ξ hξR hlt' _ _

/-- **Limit step** (Claims 1′–5′ of the exposition). A `Step`-increasing sequence of good columns
has a good `Step`-upper bound. -/
theorem exists_ub_of_step (hS : Setting req ctrl) (s : ℕ → C) (hs : ∀ n, Mo.Good (s n))
    (hstep : ∀ n, Mo.Step (s n) (s (n + 1))) : ∃ γ', Mo.Good γ' ∧ ∀ n, Mo.Step (s n) γ' := by
  have hlt : ∀ m n, m < n → Mo.Step (s m) (s n) := by
    intro m n hmn
    induction n with
    | zero => omega
    | succ n ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.1 hmn with h | rfl
      · exact (ih h).trans (hstep n)
      · exact hstep m
  have hmono : ∀ m n, m ≤ n → Mo.Θ (s m) ≤ Mo.Θ (s n) := fun m n h ↦
    h.lt_or_eq.elim (fun h ↦ (hlt m n h).1.le) (fun h ↦ h ▸ le_rfl)
  obtain ⟨α, k, hr⟩ := Mo.exists_isRefl s (fun n ↦ (hs n).2)
  let B : ℕ → Set I := fun n ↦ {ξ | (ξ : WithTop I) < Mo.Θ (s n)}
  have hB : ∀ n, ∀ ξ ∈ B n, ∀ η < ξ, η ∈ B n := fun _ _ hξ _ hη ↦
    (WithTop.coe_lt_coe.2 hη).trans hξ
  have hagree : ∀ m n, m ≤ n → ∀ ξ ∈ Mo.R, (ξ : WithTop I) < Mo.Θ (s m) → ∀ j j',
      ((baloghFrame req ctrl).side ξ (s n, j) ↔ (baloghFrame req ctrl).side ξ (s m, j')) := by
    intro m n hmn ξ hξR hξ j j'
    rcases hmn.lt_or_eq with h | rfl
    · exact ((hlt m n h).2 ξ hξR hξ j).symm.trans (Mo.hom_of_lt_Θ hξR hξ j j')
    · exact Mo.hom_of_lt_Θ hξR hξ j j'
  have hcons : Mo.Consistent s k B := by
    intro m n ξ hξR hξm hξn
    rcases le_total m n with h | h
    · exact (hagree m n h ξ hξR hξm _ _).symm
    · exact hagree n m h ξ hξR hξn _ _
  obtain ⟨γ', hγ', hpiece⟩ := Mo.exists_extend hS hr hB hcons
  have key : ∀ m, ∀ ξ ∈ Mo.R, (ξ : WithTop I) < Mo.Θ (s m) → ∀ j,
      ((baloghFrame req ctrl).side ξ (γ', j) ↔ (baloghFrame req ctrl).side ξ (s m, j)) := by
    intro m ξ hξR hξ j
    obtain ⟨n₀, hn₀⟩ := side_iff_of_piece hr hs hpiece hξR (N := m)
      (fun n hn ↦ lt_of_lt_of_le hξ (hmono m n hn))
    have hkn : n₀ + m + j + 1 ≤ k (n₀ + m + j + 1) := hr.mono.id_le _
    exact (hn₀ (n₀ + m + j + 1) (by omega) j (by omega)).trans
      (hagree m (n₀ + m + j + 1) (by omega) ξ hξR hξ _ _)
  refine ⟨γ', hγ', fun m ↦ ⟨?_, fun ξ hξR hξ j ↦ (key m ξ hξR hξ j).symm⟩⟩
  refine (hlt m (m + 1) (by omega)).1.trans_le (Mo.le_Θ fun ξ hξR hξ j j' ↦ ?_)
  rw [key (m + 1) ξ hξR hξ j, key (m + 1) ξ hξR hξ j']
  exact Mo.hom_of_lt_Θ hξR hξ j j'

/-- **Balogh's Lemma 5.1.** Some good column is homogeneous at every stage of `R`. -/
theorem exists_good_Θ_eq_top (hS : Setting req ctrl) : ∃ γ, Mo.Good γ ∧ Mo.Θ γ = ⊤ := by
  obtain ⟨γ₀, hγ₀⟩ := exists_good (Mo := Mo) hS
  have : Nonempty {γ // Mo.Good γ} := ⟨⟨γ₀, hγ₀⟩⟩
  obtain ⟨⟨γ, hγ⟩, h⟩ := exists_eq_top_of_extend (X := {γ // Mo.Good γ})
    (fun a b ↦ Mo.Step a.val b.val) (fun h₁ h₂ ↦ h₁.trans h₂) (fun a ↦ Mo.Θ a.val)
    (fun h ↦ h.1) Mo.R Mo.countable_R
    (fun a ha ↦ by
      obtain ⟨ξ, h₁, h₂, -⟩ := Mo.Θ_mem ha
      exact ⟨ξ, h₂, h₁⟩)
    (fun a ha ↦ by
      obtain ⟨γ', h₁, h₂⟩ := exists_step_of_ne_top hS a.prop ha
      exact ⟨⟨γ', h₁⟩, h₂⟩)
    (fun s hs ↦ by
      obtain ⟨γ', h₁, h₂⟩ := exists_ub_of_step hS (fun n ↦ (s n).val) (fun n ↦ (s n).prop) hs
      exact ⟨⟨γ', h₁⟩, h₂⟩)
  exact ⟨γ, hγ, h⟩

end Models

/-- **The open sets `G k` have nonempty intersection.** Given choice data and models for them,
the whole column of an `R`-homogeneous good column lies in every `G k`. -/
theorem nonempty_iInter_of_models {req : I → Request C} {ctrl : C → Ctrl C}
    {G : ℕ → Set (C × ℕ)} (hS : Setting req ctrl) (D : ChoiceData req ctrl G) (Mo : Models D) :
    (⋂ k, G k).Nonempty := by
  obtain ⟨γ, -, hΘ⟩ := Mo.exists_good_Θ_eq_top hS
  refine ⟨(γ, 0), mem_iInter.2 fun k ↦ ?_⟩
  obtain ⟨α, hα⟩ := Mo.nonempty_A
  have hp : (baloghFrame req ctrl).IsPair (D.ξs k) := ⟨_, _, D.req_ξs k⟩
  have hR : D.ξs k ∈ Mo.R := ⟨Mo.ξs_mem k, hp, α, hα, k, D.ξs_mem (α, k) k le_rfl⟩
  have hhom := Mo.hom_of_Θ_eq_top hΘ hR
  have hv : W k ∪ G k = univ := by
    have h := ((baloghFrame req ctrl).active_iff _).1 (D.active_ξs k) |>.1
    rw [show (baloghFrame req ctrl).req (D.ξs k) = _ from D.req_ξs k] at h
    exact h
  have hside := (baloghFrame req ctrl).side_iff_of_req (ξ := D.ξs k) (D.req_ξs k)
  have h₁ : (baloghFrame req ctrl).side (D.ξs k) (γ, k) :=
    (hside _).2 (Or.inr fun h ↦ lt_irrefl k h)
  exact (baloghFrame req ctrl).pairPiece_subset hv _ ((hside _).1 ((hhom k 0).1 h₁))

end TopologyByExample.ScreenableDowker
