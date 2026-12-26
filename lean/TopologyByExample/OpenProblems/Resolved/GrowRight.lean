/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GrowSpace
import Mathlib.Tactic

/-!
# The right stages

Let `M` be a set of functions. At a right stage the guess consists of the finite conditions
that are satisfied by elements of `M`. The functions added after a right stage which satisfy the
guessed conditions belong to the closure of `M`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter Function Order

namespace TopologyByExample.OpenProblems.Resolved.CpGrow

/-- The finite conditions that are satisfied by elements of `M`. -/
def Cnd (M : Set (S → ℝ)) : Set Cond := {c | ∃ f ∈ M, Sat c fun b ↦ (f b : EReal)}

/-- The points of a condition with the first component before `δ`. -/
def low (δ : S) (c : Cond) : Cond := open Classical in c.filter fun e ↦ e.1 < δ

/-- The late part of a finite condition is given by an injective tuple. -/
theorem exists_split (δ : S) (c : Cond) : ∃ (k : ℕ) (a : Fin k → S) (dd : Finset (Fin k × ℚ × ℚ)),
    Injective a ∧ (∀ j, δ ≤ a j ∧ ∃ e ∈ c, e.1 = a j) ∧ addCond (low δ c) dd a = c := by
  classical
  let D := (c.filter fun e ↦ ¬ e.1 < δ).image Prod.fst
  let e := D.equivFin
  refine ⟨D.card, fun j ↦ e.symm j, (c.filter fun e ↦ ¬ e.1 < δ).attach.image fun x ↦
    (e ⟨x.val.1, Finset.mem_image_of_mem _ x.property⟩, x.val.2),
    Subtype.val_injective.comp e.symm.injective, fun j ↦ ?_, ?_⟩
  · obtain ⟨x, hx, hxj⟩ := Finset.mem_image.1 (e.symm j).property
    obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hx
    exact ⟨(le_of_not_gt h2).trans hxj.le, x, h1, hxj⟩
  · ext x
    simp only [addCond, low, Finset.mem_union, Finset.mem_filter, Finset.mem_image,
      Finset.mem_attach, true_and, Subtype.exists]
    constructor
    · rintro (h | ⟨_, ⟨y, hy, rfl⟩, rfl⟩)
      · exact h.1
      · simpa using hy.1
    · intro hx
      by_cases h : x.1 < δ
      · exact Or.inl ⟨hx, h⟩
      · exact Or.inr ⟨_, ⟨x, ⟨hx, h⟩, rfl⟩, by simp⟩

theorem sat_addCond {k : ℕ} {c₀ : Cond} {dd : Finset (Fin k × ℚ × ℚ)} {z : Fin k → S}
    {h : S → EReal} : Sat (addCond c₀ dd z) h ↔ Sat c₀ h ∧
      ∀ e ∈ dd, ((e.2.1 : ℝ) : EReal) < h (z e.1) ∧ h (z e.1) < ((e.2.2 : ℝ) : EReal) := by
  classical
  simp only [Sat, addCond, Finset.mem_union, Finset.mem_image]
  constructor
  · exact fun H ↦ ⟨fun e he ↦ H e (Or.inl he), fun e he ↦ H (z e.1, e.2) (Or.inr ⟨e, he, rfl⟩)⟩
  · rintro ⟨h1, h2⟩ e (he | ⟨e', he', rfl⟩)
    · exact h1 e he
    · exact h2 e' he'

theorem addCond_lt {k : ℕ} {δ : S} {c₀ : Cond} {dd : Finset (Fin k × ℚ × ℚ)} {z : Fin k → S}
    (hc : ∀ e ∈ c₀, e.1 < δ) (hz : ∀ j, z j < δ) : ∀ e ∈ addCond c₀ dd z, e.1 < δ := by
  classical
  intro e he
  rcases Finset.mem_union.1 he with he | he
  · exact hc e he
  · obtain ⟨e', -, rfl⟩ := Finset.mem_image.1 he
    exact hz _

theorem low_lt (δ : S) (c : Cond) : ∀ e ∈ low δ c, e.1 < δ := by
  classical
  exact fun e he ↦ (Finset.mem_filter.1 he).2

/-- A function is in the closure of `M` if all its finite conditions are satisfied in `M`. -/
theorem mem_closure_of_cnd {M : Set (S → ℝ)} {f : S → ℝ}
    (h : ∀ c : Cond, Sat c (fun b ↦ (f b : EReal)) → c ∈ Cnd M) : f ∈ closure M := by
  classical
  refine mem_closure_iff.2 fun O hO hf ↦ ?_
  obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.1 hO f hf
  have h1 : ∀ b, ∃ q : ℚ × ℚ, b ∈ I → (q.1 : ℝ) < f b ∧ f b < q.2 ∧
      Ioo (q.1 : ℝ) q.2 ⊆ u b := by
    intro b
    by_cases hb : b ∈ I
    · obtain ⟨l, r, h2, h3⟩ := mem_nhds_iff_exists_Ioo_subset.1 ((hu b hb).1.mem_nhds (hu b hb).2)
      obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h2.1
      obtain ⟨q', hq3, hq4⟩ := exists_rat_btwn h2.2
      exact ⟨(q, q'), fun _ ↦ ⟨hq2, hq3, (Ioo_subset_Ioo hq1.le hq4.le).trans h3⟩⟩
    · exact ⟨0, fun h ↦ absurd h hb⟩
  choose q hq using h1
  obtain ⟨g, hg, hgc⟩ := h (I.image fun b ↦ (b, q b)) fun e he ↦ by
    obtain ⟨b, hb, rfl⟩ := Finset.mem_image.1 he
    exact ⟨EReal.coe_lt_coe_iff.2 (hq b hb).1, EReal.coe_lt_coe_iff.2 (hq b hb).2.1⟩
  refine ⟨g, hI fun b hb ↦ (hq b hb).2.2 ?_, hg⟩
  have h4 := hgc (b, q b) (Finset.mem_image_of_mem _ hb)
  exact ⟨EReal.coe_lt_coe_iff.1 h4.1, EReal.coe_lt_coe_iff.1 h4.2⟩

namespace Run

variable {B : Book} {F : S → Set Q} {p : S → Q}

/-- A stage at which the finite conditions of `M` are guessed, and which is closed under finding
witnesses. -/
structure Right (B : Book) (p : S → Q) (M : Set (S → ℝ)) (δ : S) : Prop where
  /-- The stage is a limit. -/
  lim : IsLim δ
  /-- The guess is right. -/
  guess : B.P δ = {c | c ∈ Cnd M ∧ ∀ e ∈ c, e.1 < δ}
  /-- The stage is closed under finding witnesses. -/
  closed : ∀ t < δ, ∀ (k : ℕ) (n : Fin k → ℕ) (c₀ : Cond) (dd : Finset (Fin k × ℚ × ℚ)),
    (∀ e ∈ c₀, e.1 < t) → (∃ z : Fin k → S, Injective z ∧ addCond c₀ dd z ∉ Cnd M ∧
      ∀ j, p (z j) ∈ bas t (n j)) →
    ∃ z : Fin k → S, Injective z ∧ addCond c₀ dd z ∉ Cnd M ∧ (∀ j, p (z j) ∈ bas t (n j)) ∧
      ∀ j, z j < δ

/-- There are right stages in every closed unbounded set. -/
theorem exists_right (hB : B.Good) (p : S → Q) (M : Set (S → ℝ)) {C : Set S} (hC : IsClub C) :
    ∃ δ ∈ C, Right B p M δ := by
  have h1 (t : S) : ∃ b, ∀ x : Σ k : ℕ, (Fin k → ℕ) × {c : Cond | ∀ e ∈ c, e.1 < t} ×
      Finset (Fin k × ℚ × ℚ), (∃ z : Fin x.1 → S, Injective z ∧
      addCond x.2.2.1 x.2.2.2 z ∉ Cnd M ∧ ∀ j, p (z j) ∈ bas t (x.2.1 j)) →
      ∃ z : Fin x.1 → S, Injective z ∧ addCond x.2.2.1 x.2.2.2 z ∉ Cnd M ∧
        (∀ j, p (z j) ∈ bas t (x.2.1 j)) ∧ ∀ j, z j < b := by
    have := (countable_condLt t).to_subtype
    have h2 (x : Σ k : ℕ, (Fin k → ℕ) × {c : Cond | ∀ e ∈ c, e.1 < t} ×
        Finset (Fin k × ℚ × ℚ)) : ∃ b, (∃ z : Fin x.1 → S, Injective z ∧
        addCond x.2.2.1 x.2.2.2 z ∉ Cnd M ∧ ∀ j, p (z j) ∈ bas t (x.2.1 j)) →
        ∃ z : Fin x.1 → S, Injective z ∧ addCond x.2.2.1 x.2.2.2 z ∉ Cnd M ∧
          (∀ j, p (z j) ∈ bas t (x.2.1 j)) ∧ ∀ j, z j < b := by
      by_cases h : ∃ z : Fin x.1 → S, Injective z ∧
        addCond x.2.2.1 x.2.2.2 z ∉ Cnd M ∧ ∀ j, p (z j) ∈ bas t (x.2.1 j)
      · obtain ⟨z, h1, h2, h3⟩ := h
        obtain ⟨b, hb⟩ := exists_bound z
        exact ⟨b, fun _ ↦ ⟨z, h1, h2, h3, hb⟩⟩
      · exact ⟨t, fun h' ↦ absurd h' h⟩
    choose f hf using h2
    obtain ⟨b, hb⟩ := exists_bound f
    refine ⟨b, fun x hx ↦ ?_⟩
    obtain ⟨z, h3, h4, h5, h6⟩ := hf x hx
    exact ⟨z, h3, h4, h5, fun j ↦ (h6 j).trans (hb x)⟩
  choose φ hφ using h1
  obtain ⟨δ, hδ, hδC, hδl, hδφ⟩ := hB.guess (Cnd M) (hC.inter cof_S (isClub_closed φ))
  refine ⟨δ, hδC, hδl, hδ, fun t ht k n c₀ dd hc hex ↦ ?_⟩
  obtain ⟨z, h3, h4, h5, h6⟩ := hφ t ⟨k, n, ⟨c₀, hc⟩, dd⟩ hex
  exact ⟨z, h3, h4, h5, fun j ↦ (h6 j).trans (hδφ t ht)⟩

/-- The added functions which satisfy the guessed conditions are in the closure of `M`. -/
theorem mem_closure (h : Run B F p) {M : Set (S → ℝ)} {δ : S} (hδ : Right B p M δ) (i : Ix)
    (hi : Adm (B.P δ) δ fun b ↦ p b i) : (fun b ↦ (p b i).toReal) ∈ closure M := by
  classical
  refine mem_closure_of_cnd fun c hc ↦ ?_
  simp only [h.coe_toReal] at hc
  by_contra hcM
  obtain ⟨k, a, dd, hinj, ha, hadd⟩ := exists_split δ c
  have hca : addCond (low δ c) dd a ∉ Cnd M := hadd.symm ▸ hcM
  rw [← hadd, sat_addCond] at hc
  have hnot (z : Fin k → S) (hz : z ∈ omSet (B.P δ) δ (low δ c) dd) :
      ¬ ∀ e ∈ dd, ((e.2.1 : ℝ) : EReal) < p (z e.1) i ∧ p (z e.1) i < ((e.2.2 : ℝ) : EReal) :=
    fun hs ↦ hz.2.2 (hi _ (addCond_lt (low_lt δ c) hz.2.1) (sat_addCond.2 ⟨hc.1, hs⟩))
  by_cases hin : (fun j ↦ p (a j)) ∈ inn (TT F δ) p δ (omSet (B.P δ) δ (low δ c) dd)
  · let N (j : Fin k) : Set (Pt p) := ⋂ e ∈ dd, ⋂ (_ : e.1 = j),
      {b | ((e.2.1 : ℝ) : EReal) < p b i ∧ p b i < ((e.2.2 : ℝ) : EReal)}
    have hN (j) : IsOpen (N j) := isOpen_biInter_finset fun e _ ↦
      isOpen_iInter_of_finite fun _ ↦
        (isOpen_Ioo (a := ((e.2.1 : ℝ) : EReal)) (b := ((e.2.2 : ℝ) : EReal))).preimage
          ((continuous_apply i).comp (continuous_pt p))
    obtain ⟨A, hA, h1⟩ := h.req (r := req1 (TT F δ) p δ (omSet (B.P δ) δ (low δ c) dd))
      (Or.inl ⟨k, _, dd, low_lt δ c, rfl⟩) (a := a) (fun j ↦ (ha j).1) hin (N := N)
      fun j ↦ ⟨hN j, mem_iInter₂.2 fun e he ↦ mem_iInter.2 fun hj ↦ by
        subst hj
        exact hc.2 e he⟩
    obtain rfl := hA
    obtain ⟨z, hz, hzN⟩ := h1 _ ⟨∅, rfl⟩
    exact hnot z hz.1 fun e he ↦
      mem_iInter.1 (mem_iInter₂.1 (hzN e.1) e he) rfl
  · have h1 := h.avoid_fr (dd := dd) (low_lt δ c) hinj fun j ↦ (ha j).1
    have h2 : (fun j ↦ tr (Lam δ) (p (a j))) ∉
        closure (img p δ (omSet (B.P δ) δ (low δ c) dd)) := fun h' ↦ by
      refine h1 ⟨h', fun h3 ↦ hin ?_⟩
      obtain ⟨O, h4, h5, h6⟩ := h3
      exact ⟨O, h4, h5, h6⟩
    obtain ⟨t₀, ht₀, hct⟩ := exists_lt_of_cond hδ.lim (low_lt δ c)
    obtain ⟨t, ht1, ht2, H, hH, h3, h4⟩ := exists_tuple_limit hδ.lim isClosed_closure.isOpen_compl
      h2 ht₀
    obtain ⟨n, h5, h6⟩ := exists_basL_tuple (countable_Lam t) hH h3
    obtain ⟨z, h7, h8, h9, h10⟩ := hδ.closed t ht2 k n _ dd (fun e he ↦ (hct e he).trans_le ht1)
      ⟨a, hinj, hca, h5⟩
    refine h4 (fun j ↦ p (z j)) (h6 _ h9) (subset_closure ⟨z, ⟨h7, h10, fun hP ↦ h8 ?_⟩, rfl⟩)
    rw [hδ.guess] at hP
    exact hP.1

/-- A continuous function in `M` satisfies the guessed conditions. -/
theorem adm_of_mem {M : Set (S → ℝ)} {δ : S} (hδ : Right B p M δ) {f : S → ℝ} (hf : f ∈ M) :
    Adm (B.P δ) δ fun b ↦ (f b : EReal) := fun c hc hs ↦ by
  rw [hδ.guess]; exact ⟨⟨f, hf, hs⟩, hc⟩

end Run

end TopologyByExample.OpenProblems.Resolved.CpGrow
