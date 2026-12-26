/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GrowFull
import Mathlib.Tactic
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Generic choices at one stage

A generic function from the ordinals to two values which realises all patterns on countably many
families of tuples, and the trivial extension of a stage by the function which vanishes.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function Order

namespace TopologyByExample.OpenProblems.Resolved.CpGrow

/-- A generic two-valued function: it realises all patterns on each of countably many families of
tuples, if tuples in the families can avoid finite sets. -/
theorem exists_cohen {Z : Set (Σ k : ℕ, Set (Fin k → S))} (hZ : Z.Countable)
    (h : ∀ A ∈ Z, ∀ e : Finset S, ∃ z ∈ A.2, Injective z ∧ ∀ j, z j ∉ e) :
    ∃ C : S → Bool, ∀ A ∈ Z, ∀ ε : Fin A.1 → Bool, ∃ z ∈ A.2, ∀ j, C (z j) = ε j := by
  classical
  have := hZ.to_subtype
  let ι := Σ A : Z, (Fin A.val.1 → Bool)
  let G (i : ι) : Set (S → Bool) := ⋃ z ∈ i.1.val.2, {C | ∀ j, C (z j) = i.2 j}
  have hG (i : ι) : IsOpen (G i) := isOpen_biUnion fun z _ ↦ by
    simp only [ofPred_forall]
    exact isOpen_iInter_of_finite fun j ↦
      (isOpen_discrete {i.2 j}).preimage (continuous_apply (A := fun _ : S ↦ Bool) (z j))
  have hd (i : ι) : Dense (G i) := by
    rw [dense_iff_inter_open]
    rintro U hU ⟨C₀, hC₀⟩
    obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.1 hU _ hC₀
    obtain ⟨z, hz, hzi, hze⟩ := h _ i.1.property I
    refine ⟨fun x ↦ if hx : ∃ j, z j = x then i.2 hx.choose else C₀ x, hI fun x hx ↦ ?_,
      mem_iUnion₂.2 ⟨z, hz, fun j ↦ ?_⟩⟩
    · have : ¬ ∃ j, z j = x := by rintro ⟨j, rfl⟩; exact hze j hx
      simpa only [this, dite_false] using (hu x hx).2
    · have hj : ∃ j', z j' = z j := ⟨j, rfl⟩
      simp only [hj, dite_true]
      exact congrArg _ (hzi hj.choose_spec)
  obtain ⟨C, hC⟩ := (dense_iInter_of_isOpen hG hd).nonempty
  refine ⟨C, fun A hA ε ↦ ?_⟩
  obtain ⟨z, hz, h1⟩ := mem_iUnion₂.1 (mem_iInter.1 hC ⟨⟨A, hA⟩, ε⟩)
  exact ⟨z, hz, h1⟩

theorem tr_Mid_of_supp {s : S} {y : Q} (h : tr (Lam s) y = y) : tr (Mid s) y = y := by
  rw [← h, tr_tr' (Lam_subset_Mid s)]

theorem cg_not_mem (s : S) : cg s ∉ Lam s := fun h ↦ (some_mem_Lam.1 h).false

theorem mem_Mid {s : S} {i : Ix} : i ∈ Mid s ↔ i = cg s ∨ i ∈ Lam s := Iff.rfl

theorem cg_mem (s : S) : cg s ∈ Mid s := mem_insert _ _

theorem cc_not_mem (s : S) : cc s ∉ Mid s := by simp [Mid, some_mem_Lam]

theorem tr_Mid_col_zero (p : S → Q) (s b : S) :
    tr (Mid s) (col p (fun _ ↦ 0) s b) = tr (Lam s) (p b) := by
  funext i
  by_cases hi : i ∈ Lam s
  · rw [tr_apply_mem (Lam_subset_Mid s hi), tr_apply_mem hi,
      col_of_ne _ _ _ _ fun h ↦ cg_not_mem s (h ▸ hi)]
  · rw [tr_apply_not_mem hi]
    by_cases hc : i = cg s
    · rw [hc, tr_apply_mem (cg_mem s), col_cg, EReal.coe_zero]
    · exact tr_apply_not_mem (fun h ↦ (mem_Mid.1 h).elim hc hi) _

/-- The points agree with the earlier ones after a function has been added. -/
theorem tr_Lam_col (p : S → Q) (g : S → ℝ) (s b : S) :
    tr (Lam s) (col p g s b) = tr (Lam s) (p b) :=
  tr_congr fun _ hi ↦ col_of_ne _ _ _ _ fun h ↦ cg_not_mem s (h ▸ hi)

theorem agree_col (T : S → Set Q) (p : S → Q) (g : S → ℝ) (s : S) : Agree s T T p (col p g s) :=
  ⟨fun _ _ ↦ rfl, fun b _ ↦ (tr_Lam_col p g s b).symm⟩

/-- The extension by the function which vanishes. -/
theorem ext_zero {P : S → Set Cond} {T : S → Set Q} {p : S → Q} {s : S} (h : Full P T p s) :
    Ext P T (col p (fun _ ↦ 0) s) s (T s) where
  compact := h.compact
  supp y hy := tr_Mid_of_supp (h.supp y hy)
  semi := h.semi s le_rfl
  fin O hO hne := by
    refine ⟨O, hO, Subset.rfl, hne, fun x hx hxi ↦ ?_⟩
    have : x (cg s) = 0 := by
      rw [← h.supp x hx.1]; exact tr_apply_not_mem (cg_not_mem s) x
    rcases hxi with h | h <;> simp [this] at h
  inv δ hδ r hr y hy hyU := by
    rw [← ((agree_col T p _ s).mono hδ).rq] at hr
    have hy' (j) : tr (Mid s) (y j) = tr (Lam s) (y j) := by
      rcases hy j with h' | ⟨b, h1, h2, h3⟩
      · rw [tr_Mid_of_supp (h.supp _ h'), h.supp _ h']
      · rw [h3, tr_tr Subset.rfl, tr_tr (Lam_subset_Mid s), tr_Mid_col_zero, tr_Lam_col]
    have := h.inv δ hδ r hr y (fun j ↦ ?_) hyU
    · intro H hH hyH
      obtain ⟨A, hA, h1⟩ := this H hH (by simpa only [hy'] using hyH)
      refine ⟨A, hA, fun a ha ↦ ?_⟩
      obtain ⟨z, hz, h2⟩ := h1 a ha
      exact ⟨z, hz, by simpa only [tr_Mid_col_zero] using h2⟩
    · rcases hy j with h' | ⟨b, h1, h2, h3⟩
      · exact Or.inl h'
      · exact Or.inr ⟨b, h1, h2, h3.trans (tr_Mid_col_zero p s b)⟩

theorem isLim_iterate {δ δ' : S} (hδ : IsLim δ) {m n : ℕ} (h : succ^[m] δ' = succ^[n] δ) :
    m ≤ n := by
  by_contra! hmn
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hmn
  rw [show n + k + 1 = n + (k + 1) by ring, iterate_add_apply] at h
  have h1 := (succ_injective.iterate n) h
  rw [iterate_succ_apply'] at h1
  obtain ⟨t, h2, h3⟩ := hδ.2 (succ^[k] δ') (h1 ▸ lt_succ _)
  exact (succ_le_of_lt h3).not_gt (h1 ▸ h2)

/-- The limit stage and the number of a stage are determined. -/
theorem isLim_unique {δ δ' : S} (hδ : IsLim δ) (hδ' : IsLim δ') {m n : ℕ}
    (h : succ^[m] δ' = succ^[n] δ) : m = n ∧ δ' = δ := by
  have := (isLim_iterate hδ h).antisymm (isLim_iterate hδ' h.symm)
  subst this
  exact ⟨rfl, succ_injective.iterate _ h⟩

/-- The choice of the first function at a stage. -/
theorem exists_col (B : Book) {T : S → Set Q} {p : S → Q} {s : S} (h : Full B.P T p s) :
    ∃ g : S → ℝ, ∃ F, Ext B.P T (col p g s) s F ∧ ∀ δ n, IsLim δ → s = succ^[n] δ →
    (∃ g : S → ℝ, ∃ F', Ext B.P T (col p g s) s F' ∧ Adm (B.P δ) δ (fun b ↦ (g b : EReal)) ∧
      Meets (B.ρ δ n) δ s (fun b ↦ (g b : EReal)) F') →
    Adm (B.P δ) δ (fun b ↦ (g b : EReal)) ∧ Meets (B.ρ δ n) δ s (fun b ↦ (g b : EReal)) F := by
  by_cases hex : ∃ δ n, IsLim δ ∧ s = succ^[n] δ ∧ ∃ g : S → ℝ, ∃ F',
      Ext B.P T (col p g s) s F' ∧ Adm (B.P δ) δ (fun b ↦ (g b : EReal)) ∧
      Meets (B.ρ δ n) δ s (fun b ↦ (g b : EReal)) F'
  · obtain ⟨δ, n, hδ, hs, g, F, h1, h2, h3⟩ := hex
    refine ⟨g, F, h1, fun δ' n' hδ' hs' _ ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := isLim_unique hδ hδ' (hs'.symm.trans hs)
    exact ⟨h2, h3⟩
  · exact ⟨_, _, ext_zero h, fun δ n hδ hs hex' ↦ absurd ⟨δ, n, hδ, hs, hex'⟩ hex⟩

theorem isClosed_fr (T : Set Q) (p : S → Q) (δ : S) {k : ℕ} (Ω : Set (Fin k → S)) :
    IsClosed (fr T p δ Ω) := by
  refine isClosed_closure.inter (isClosed_compl_iff.2 (isOpen_iff_mem_nhds.2 ?_))
  rintro y ⟨O, hO, hy, h⟩
  exact mem_of_superset (hO.mem_nhds hy) fun y' hy' ↦ ⟨O, hO, hy', h⟩

theorem isClosed_bx (δ : S) (k : ℕ) (A : Set (Fin k → ℕ)) : IsClosed (bx δ k A) := by
  have : bx δ k A = ⋂ n ∈ A, ⋃ j, {y : Fin k → Q | y j ∈ bas δ (n j)}ᶜ := by ext; simp [bx]
  rw [this]
  exact isClosed_biInter fun n _ ↦ isClosed_iUnion_of_finite fun j ↦
    ((isOpen_bas _ _).preimage (continuous_apply j)).isClosed_compl

theorem Fam.isClosed {B : Book} {T : S → Set Q} {p : S → Q} {δ s : S}
    {E : Σ k : ℕ, Set (Fin k → Q)} (hE : E ∈ Fam B T p δ s) : IsClosed E.2 := by
  rcases hE with ⟨k, c₀, dd, hc, rfl⟩ | ⟨α, hα, rfl⟩
  · exact isClosed_fr _ _ _ _
  · exact isClosed_bx _ _ _

theorem countable_fam (B : Book) (T : S → Set Q) (p : S → Q) (δ s : S) :
    (Fam B T p δ s).Countable := by
  refine Countable.union ?_ ?_
  · refine (countable_iUnion fun k : ℕ ↦ countable_iUnion fun dd : Finset (Fin k × ℚ × ℚ) ↦
      (countable_cond δ).image fun c₀ ↦ (⟨k, fr (T δ) p δ (omSet (B.P δ) δ c₀ dd)⟩ :
        Σ k : ℕ, Set (Fin k → Q))).mono ?_
    rintro r ⟨k, c₀, dd, hc, rfl⟩
    exact mem_iUnion₂.2 ⟨k, dd, c₀, hc, rfl⟩
  · refine ((to_countable (Iio s)).image fun α ↦ (⟨(B.en α).1, bx δ (B.en α).1 (B.en α).2⟩ :
        Σ k : ℕ, Set (Fin k → Q))).mono ?_
    rintro r ⟨α, hα, rfl⟩
    exact ⟨α, hα, rfl⟩

end TopologyByExample.OpenProblems.Resolved.CpGrow
