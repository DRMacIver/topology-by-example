/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.ExtSober

/-!
# Reduction of the sobriety of `Ext σ` to sets of tops

If no set of tops satisfying `IrrZ σ` is catcher-free, every Scott-closed irreducible subset of
`Ext σ` is principal, so the Scott space of `Ext σ` is sober.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open Set BElt TopologyByExample.OpenProblems.QagtPartQ3

variable {I : Type} {σ : I → ℕ → ℕ × ℕ}

namespace Ext

/-- The elements of one copy, inside `Ext σ`. -/
def copySet (σ : I → ℕ → ℕ × ℕ) (m n a b : ℕ) : Set (Ext σ) :=
  {y | (∃ k, y = base (num m n a b k)) ∨ ∃ w, y = base (word m n a b w)}

/-- A number of a copy is not a top. -/
theorem base_num_ne_tp {m n a b k : ℕ} {t : ℕ × ℕ} : (base (num m n a b k) : Ext σ) ≠ base (tp t) :=
  fun h ↦ by cases base_injective h
/-- A word of a copy is not a top. -/
theorem base_word_ne_tp {m n a b : ℕ} {w : Word} {t : ℕ × ℕ} :
    (base (word m n a b w) : Ext σ) ≠ base (tp t) := fun h ↦ by cases base_injective h

/-- The elements of a copy lie below its top. -/
theorem copySet_le_home {m n a b : ℕ} {y : Ext σ} (hy : y ∈ copySet σ m n a b) :
    y ≤ base (BElt.top m n) := by
  rcases hy with ⟨k, rfl⟩ | ⟨w, rfl⟩
  · exact base_le_base.mpr (Or.inl ⟨rfl, rfl⟩)
  · exact base_le_base.mpr (Or.inl ⟨rfl, rfl⟩)

/-- A copy is a lower set. -/
theorem copySet_down {m n a b : ℕ} {y z : Ext σ} (h : y ≤ z) (hz : z ∈ copySet σ m n a b) :
    y ∈ copySet σ m n a b := by
  rcases hz with ⟨k, rfl⟩ | ⟨w, rfl⟩
  · rcases cases' y with ⟨j, n', rfl⟩ | ⟨b', rfl⟩ | rfl
    · obtain ⟨_, -, he⟩ := chain_le_base.mp h; cases he
    · cases b' with
      | top => exact absurd (base_le_base.mp h) not_top_le_num
      | num m' n' a' b' k' =>
        obtain ⟨rfl, rfl, rfl, rfl, -⟩ := base_le_base.mp h; exact Or.inl ⟨k', rfl⟩
      | word => exact absurd (base_le_base.mp h) not_word_le_num
    · exact absurd h not_top_le_base
  · rcases cases' y with ⟨j, n', rfl⟩ | ⟨b', rfl⟩ | rfl
    · obtain ⟨_, -, he⟩ := chain_le_base.mp h; cases he
    · cases b' with
      | top => exact absurd (base_le_base.mp h) not_top_le_word
      | num => exact absurd (base_le_base.mp h) not_num_le_word
      | word m' n' a' b' w' =>
        obtain ⟨rfl, rfl, rfl, rfl, -⟩ := base_le_base.mp h; exact Or.inr ⟨w', rfl⟩
    · exact absurd h not_top_le_base

/-- A copy contains no top. -/
theorem copySet_not_topType {m n a b : ℕ} {y : Ext σ} (hy : y ∈ copySet σ m n a b) :
    ¬ IsTopType y := by
  rintro (rfl | ⟨t, rfl⟩)
  · rcases hy with ⟨k, h⟩ | ⟨w, h⟩ <;> cases h
  · rcases hy with ⟨k, h⟩ | ⟨w, h⟩
    · exact base_num_ne_tp h.symm
    · exact base_word_ne_tp h.symm

/-- An element above a copy element lies in the copy or is a top. -/
theorem copySet_up {m n a b : ℕ} {y z : Ext σ} (hy : y ∈ copySet σ m n a b) (h : y ≤ z) :
    z ∈ copySet σ m n a b ∨ z = top ∨ ∃ t, z = base (tp t) := by
  rcases cases' z with ⟨j, n', rfl⟩ | ⟨b', rfl⟩ | rfl
  · rcases hy with ⟨k, rfl⟩ | ⟨w, rfl⟩ <;> exact absurd h not_base_le_chain
  · cases b' with
    | top m' n' => exact Or.inr (Or.inr ⟨(m', n'), rfl⟩)
    | num m' n' a' b' k' =>
      rcases hy with ⟨k, rfl⟩ | ⟨w, rfl⟩
      · obtain ⟨rfl, rfl, rfl, rfl, -⟩ := base_le_base.mp h; exact Or.inl (Or.inl ⟨k', rfl⟩)
      · exact absurd (base_le_base.mp h) not_word_le_num
    | word m' n' a' b' w' =>
      rcases hy with ⟨k, rfl⟩ | ⟨w, rfl⟩
      · exact absurd (base_le_base.mp h) not_num_le_word
      · obtain ⟨rfl, rfl, rfl, rfl, -⟩ := base_le_base.mp h; exact Or.inl (Or.inr ⟨w', rfl⟩)
  · exact Or.inr (Or.inl rfl)

/-- If no set of tops satisfying `IrrZ σ` is catcher-free, every Scott-closed irreducible subset
of `Ext σ` is principal. -/
theorem principal_of_irrZ (hσ : ∀ i, Function.Injective (σ i))
    (hcomb : ∀ Z, IrrZ σ Z → ¬ CatcherFree σ Z) (A : Set (Ext σ)) (hA : ScottClosed A)
    (hirr : OrdIrred A) : ∃ g, A = Iic g := by
  by_contra hnp
  push Not at hnp
  have hng : ∀ g ∈ A, ∃ y ∈ A, ¬ y ≤ g := by
    intro g hg
    by_contra h
    push Not at h
    exact hnp g (eq_Iic_of_greatest hA hg h)
  have htop : top ∉ A := fun h ↦ by
    obtain ⟨y, hy, hyn⟩ := hng _ h
    exact hyn (le_top y)
  set Z : Set (ℕ × ℕ) := {t | base (tp t) ∈ A} with hZdef
  have hcf : CatcherFree σ Z := by
    rintro ⟨i, hi⟩
    have hall : ∀ n, (chain i n : Ext σ) ∈ A := fun n ↦ by
      obtain ⟨n', hn', hz⟩ := hi n
      exact hA.1 (chain_le_base.mpr ⟨n', hn', rfl⟩) hz
    have hlub : IsLUB (range (chain i : ℕ → Ext σ)) top :=
      ⟨fun _ _ ↦ le_top _, fun u hu ↦
        (eq_top_of_upperBounds_chain (D := range (chain i : ℕ → Ext σ)) hσ
          (fun N ↦ ⟨N, le_rfl, mem_range_self N⟩) hu).ge⟩
    have hdir : DirectedOn (· ≤ ·) (range (chain i : ℕ → Ext σ)) := by
      rintro _ ⟨p, rfl⟩ _ ⟨q, rfl⟩
      exact ⟨chain i (max p q), ⟨_, rfl⟩, ⟨rfl, le_max_left _ _⟩, ⟨rfl, le_max_right _ _⟩⟩
    exact htop (hA.2 (range_subset_iff.mpr hall) ⟨_, ⟨0, rfl⟩⟩ hdir hlub)
  have hac : ApproxClosed Z := by
    rintro t ⟨D, hne, hD, hlub, -, hw⟩
    change base (tp t) ∈ A
    refine hA.2 (d := base '' D) ?_ (hne.image _) ?_ (isLUB_base hne hlub)
    · rintro _ ⟨d, hd, rfl⟩
      obtain ⟨y, hy, -, hdy⟩ := hw d hd
      exact hA.1 (base_le_base.mpr hdy) hy
    · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      obtain ⟨e, he, h1, h2⟩ := hD _ hx _ hy
      exact ⟨base e, ⟨e, he, rfl⟩, base_le_base.mpr h1, base_le_base.mpr h2⟩
  have hR0 : ∀ x ∈ A, ∃ t ∈ Z, x ≤ base (tp t) := by
    intro x hxA
    by_contra hx
    push Not at hx
    have finish : ∀ C : Set (Ext σ), A ⊆ C → (∀ z ∈ C, ¬ IsTopType z) → False :=
      fun C hAC hC3 ↦ by
        obtain ⟨g, hg⟩ := principal_of_noTopType hσ hA hirr fun z hz ↦ hC3 z (hAC hz)
        exact hnp g hg
    rcases cases' x with ⟨i, n, rfl⟩ | ⟨b, rfl⟩ | rfl
    · refine finish (range (chain i)) ?_ ?_
      · refine subset_component hσ hA hirr hxA ?_ ?_ ?_ ?_
        · rintro y _ hyz ⟨k, rfl⟩
          rcases cases' y with ⟨j, n', rfl⟩ | ⟨b', rfl⟩ | rfl
          · obtain ⟨rfl, -⟩ := hyz; exact ⟨n', rfl⟩
          · exact absurd hyz not_base_le_chain
          · exact absurd hyz not_top_le_chain
        · rintro _ ⟨k, rfl⟩ (h | ⟨t, h⟩) <;> cases h
        · intro z hz hxz
          rcases cases' z with ⟨j, n', rfl⟩ | ⟨b', rfl⟩ | rfl
          · obtain ⟨rfl, -⟩ := hxz; exact ⟨n', rfl⟩
          · obtain ⟨n', -, rfl⟩ := chain_le_base.mp hxz
            exact absurd hxz (hx _ hz)
          · exact absurd hz htop
        · intro d hd hne hdir a ha had haA
          rcases lub_cases hσ hdir hne ha had with ⟨rfl, -⟩ | ⟨D', t, rfl, ⟨e, he⟩, -⟩
          · exact htop haA
          · obtain ⟨k, hk⟩ := hd ⟨e, he, rfl⟩
            cases hk
      · rintro _ ⟨k, rfl⟩ (h | ⟨t, h⟩) <;> cases h
    · cases b with
      | top m n => exact hx (m, n) hxA le_rfl
      | num m n a b k =>
        refine finish (copySet σ m n a b) ?_ fun z hz ↦ copySet_not_topType hz
        refine subset_component hσ hA hirr hxA (fun y z hyz hz ↦ copySet_down hyz hz)
          (fun z hz ↦ copySet_not_topType hz) ?_ ?_
        · intro z hz hxz
          rcases copySet_up (Or.inl ⟨k, rfl⟩) hxz with h | rfl | ⟨t, rfl⟩
          · exact h
          · exact absurd hz htop
          · exact absurd hxz (hx t hz)
        · intro d hd hne hdir a' ha had haA
          rcases lub_cases hσ hdir hne ha had with ⟨rfl, -⟩ | ⟨D', t, rfl, hne', -, rfl, hlub, -⟩
          · exact htop haA
          · have : tp t ≤ BElt.top m n := hlub.2 fun d' hd' ↦
              base_le_base.mp (copySet_le_home (hd ⟨d', hd', rfl⟩))
            rw [show t = (m, n) from tp_le_tp_iff.mp this] at haA
            exact hx (m, n) haA (base_le_base.mpr (Or.inl ⟨rfl, rfl⟩))
      | word m n a b w =>
        refine finish (copySet σ m n a b) ?_ fun z hz ↦ copySet_not_topType hz
        refine subset_component hσ hA hirr hxA (fun y z hyz hz ↦ copySet_down hyz hz)
          (fun z hz ↦ copySet_not_topType hz) ?_ ?_
        · intro z hz hxz
          rcases copySet_up (Or.inr ⟨w, rfl⟩) hxz with h | rfl | ⟨t, rfl⟩
          · exact h
          · exact absurd hz htop
          · exact absurd hxz (hx t hz)
        · intro d hd hne hdir a' ha had haA
          rcases lub_cases hσ hdir hne ha had with ⟨rfl, -⟩ | ⟨D', t, rfl, hne', -, rfl, hlub, -⟩
          · exact htop haA
          · have : tp t ≤ BElt.top m n := hlub.2 fun d' hd' ↦
              base_le_base.mp (copySet_le_home (hd ⟨d', hd', rfl⟩))
            rw [show t = (m, n) from tp_le_tp_iff.mp this] at haA
            exact hx (m, n) haA (base_le_base.mpr (Or.inl ⟨rfl, rfl⟩))
    · exact htop hxA
  apply hcomb Z _ hcf
  refine ⟨?_, hac, ?_, ?_⟩
  · obtain ⟨x, hx⟩ := hirr.1
    obtain ⟨t, ht, -⟩ := hR0 x hx
    exact ⟨t, ht⟩
  · intro t ht
    by_contra hnot
    have hac' : ApproxClosed (Z \ {t}) := by
      intro t' ht'
      refine ⟨hac t' (ht'.mono sdiff_subset), fun h ↦ ?_⟩
      rw [mem_singleton_iff] at h
      exact hnot (h ▸ ht')
    rcases hirr.2 _ _ (scottClosed_Iic (base (tp t)))
      (scottClosed_gen hσ hac' (hcf.mono sdiff_subset)) (fun x hx ↦ by
        obtain ⟨t', ht', hle⟩ := hR0 x hx
        by_cases htt : t' = t
        · exact Or.inl (htt ▸ hle)
        · exact Or.inr ⟨t', ⟨ht', htt⟩, hle⟩) with h | h
    · exact hnp _ (eq_Iic_of_greatest hA ht h)
    · exact (base_tp_mem_gen.mp (h ht)).2 rfl
  · intro Z₁ Z₂ h₁ h₂ hc₁ hc₂ hcov
    rcases hirr.2 _ _ (scottClosed_gen hσ h₁ hc₁) (scottClosed_gen hσ h₂ hc₂) (fun x hx ↦ by
        obtain ⟨t, ht, hle⟩ := hR0 x hx
        rcases hcov ht with h | h
        · exact Or.inl ⟨t, h, hle⟩
        · exact Or.inr ⟨t, h, hle⟩) with h | h
    · exact Or.inl fun t ht ↦ base_tp_mem_gen.mp (h ht)
    · exact Or.inr fun t ht ↦ base_tp_mem_gen.mp (h ht)

end Ext

end TopologyByExample.OpenProblems.Solutions.TbeOp0221
