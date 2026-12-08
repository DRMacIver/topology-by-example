/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiSpace
public import TopologyByExample.OpenProblems.Definitions

/-!
# Weak selections and weak orderability of Ψ-spaces

Two general facts about the space `PsiSpace 𝒜` of an almost disjoint family `𝒜` on `ℕ`.

* `PsiSpace.hasWeakSelection_of_aligned`: a tournament on `ℕ` (a relation choosing one element
  of each pair) extends to a continuous weak selection on `PsiSpace 𝒜` when any two members of
  `𝒜` are almost aligned and every natural number is almost aligned with every member.
* `PsiSpace.not_isWeaklyOrderable`: if for every strict linear order `r` on `ℕ` two distinct
  members `S₀`, `S₁` of `𝒜` can be found such that every element of `S₀ ∪ S₁` has only finitely
  many `r`-predecessors (or only finitely many `r`-successors) in `S₀ ∪ S₁`, then
  `PsiSpace 𝒜` is not weakly orderable.

Both follow Hrušák and Martínez-Ruiz (*Selections and weak orderability*, Fund. Math. 203,
2009): Lemma 2.1 and the proof of Theorem 2.7.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0906

open TopologyByExample.OpenProblems

/-- A relation `R` decides every pair of distinct points one way: `R p q` says that `q` is the
point chosen from `{p, q}`. -/
def IsTournament {X : Type*} (R : X → X → Prop) : Prop :=
  ∀ p q, p ≠ q → (R p q ↔ ¬ R q p)

/-- A tournament whose choices are locally constant off the diagonal gives a continuous weak
selection. -/
theorem hasWeakSelection_of_tournament {X : Type} [TopologicalSpace X] (R : X → X → Prop)
    (hR : IsTournament R)
    (hloc : ∀ p q, p ≠ q → R p q → ∀ᶠ z in 𝓝 (p, q), R z.1 z.2 ∧ z.1 ≠ z.2) :
    HasWeakSelection X := by
  classical
  let f : X × X → X := fun z => if R z.1 z.2 then z.2 else z.1
  refine ⟨f, ?_, ?_, ?_⟩
  · refine continuous_iff_continuousAt.mpr fun ⟨p, q⟩ => ?_
    change Tendsto f (𝓝 (p, q)) (𝓝 (f (p, q)))
    by_cases hpq : p = q
    · subst hpq
      have hfp : f (p, p) = p := by simp only [f]; split_ifs <;> rfl
      rw [hfp]
      intro U hU
      have h1 : ∀ᶠ z in 𝓝 (p, p), z.1 ∈ U := (continuous_fst.tendsto (p, p)) hU
      have h2 : ∀ᶠ z in 𝓝 (p, p), z.2 ∈ U := (continuous_snd.tendsto (p, p)) hU
      rw [mem_map]
      filter_upwards [h1, h2] with z hz1 hz2
      simp only [Set.mem_preimage, f]
      split_ifs <;> assumption
    · by_cases h : R p q
      · have hev := hloc p q hpq h
        have : f =ᶠ[𝓝 (p, q)] Prod.snd := by
          filter_upwards [hev] with z hz
          simp [f, hz.1]
        have hfp : f (p, q) = q := by simp [f, h]
        rw [hfp]
        exact (continuous_snd.tendsto (p, q)).congr' this.symm
      · have hqp : R q p := by
          by_contra h'
          exact h ((hR p q hpq).mpr h')
        have hev := hloc q p (Ne.symm hpq) hqp
        have hsw : Tendsto Prod.swap (𝓝 (p, q)) (𝓝 (q, p)) := continuous_swap.tendsto (p, q)
        have hev' := hsw.eventually hev
        have : f =ᶠ[𝓝 (p, q)] Prod.fst := by
          filter_upwards [hev'] with z hz
          have hne : z.1 ≠ z.2 := fun h => hz.2 h.symm
          have : ¬ R z.1 z.2 := fun h' => ((hR z.1 z.2 hne).mp h') hz.1
          simp [f, this]
        have hfp : f (p, q) = p := by simp [f, h]
        rw [hfp]
        exact (continuous_fst.tendsto (p, q)).congr' this.symm
  · intro x y
    by_cases hxy : x = y
    · subst hxy; rfl
    · by_cases h : R x y
      · have : ¬ R y x := (hR x y hxy).mp h
        simp [f, h, this]
      · have : R y x := by
          by_contra h'
          exact h ((hR x y hxy).mpr h')
        simp [f, h, this]
  · intro x y
    by_cases h : R x y <;> simp [f, h]

/-- `S'` almost dominates `S` for the tournament `T`: off a finite set, every element of `S`
chooses every element of `S'`. -/
def Dom (T : ℕ → ℕ → Prop) (S S' : Set ℕ) : Prop :=
  ∃ F : Set ℕ, F.Finite ∧ ∀ x ∈ S, ∀ y ∈ S', x ∉ F → y ∉ F → T x y

namespace PsiSpace

open TopologyByExample.PsiSpace

variable {𝒜 : Set (Set ℕ)} (T : ℕ → ℕ → Prop)

/-- The extension of a tournament `T` on `ℕ` to the points of `PsiSpace 𝒜`. -/
def ext : TopologyByExample.PsiSpace 𝒜 → TopologyByExample.PsiSpace 𝒜 → Prop
  | nat m, nat n => T m n
  | nat m, point S => {x ∈ S.val | ¬ T m x}.Finite
  | point S, nat m => ¬ {x ∈ S.val | ¬ T m x}.Finite
  | point S, point S' => Dom T S S'

variable {T}

theorem mem_basic_iff {A : 𝒜} {F : Finset ℕ} {z : TopologyByExample.PsiSpace 𝒜} :
    z ∈ basic A F ↔ z = point A ∨ ∃ x ∈ A.val, x ∉ F ∧ z = nat x := by
  constructor
  · rintro (h | ⟨x, ⟨hx, hxF⟩, rfl⟩)
    · exact Or.inl h
    · exact Or.inr ⟨x, hx, hxF, rfl⟩
  · rintro (rfl | ⟨x, hx, hxF, rfl⟩)
    · exact mem_basic A F
    · exact inl_mem_basic_iff.mpr ⟨hx, hxF⟩

theorem nat_mem_nhds (n : ℕ) : ({nat n} : Set (TopologyByExample.PsiSpace 𝒜)) ∈ 𝓝 (nat n) :=
  (isOpen_singleton_nat n).mem_nhds rfl

theorem basic_mem_nhds (A : 𝒜) (F : Finset ℕ) : basic A F ∈ 𝓝 (point A) :=
  (isOpen_basic A F).mem_nhds (mem_basic A F)

/-- **Extension lemma.** If members of `𝒜` are infinite and almost disjoint, any two of them are
almost aligned, and every natural number is almost aligned with every member, then the
tournament `T` extends to a continuous weak selection on `PsiSpace 𝒜`. -/
theorem hasWeakSelection_of_aligned (hT : IsTournament T) (hinf : ∀ S ∈ 𝒜, S.Infinite)
    (had : 𝒜.Pairwise fun S S' => (S ∩ S').Finite)
    (h1 : ∀ S ∈ 𝒜, ∀ S' ∈ 𝒜, S ≠ S' → Dom T S S' ∨ Dom T S' S)
    (h2 : ∀ m, ∀ S ∈ 𝒜, {x ∈ S | ¬ T m x}.Finite ∨ {x ∈ S | ¬ T x m}.Finite) :
    HasWeakSelection (TopologyByExample.PsiSpace 𝒜) := by
  classical
  -- both dominations cannot hold between distinct members
  have hdom2 : ∀ S ∈ 𝒜, ∀ S' ∈ 𝒜, S ≠ S' → Dom T S S' → ¬ Dom T S' S := by
    rintro S hS S' hS' hne ⟨F, hF, hFd⟩ ⟨G, hG, hGd⟩
    obtain ⟨x, hxS, hx⟩ := (hinf S hS).exists_notMem_finite (hF.union hG)
    obtain ⟨y, hyS', hy⟩ := (hinf S' hS').exists_notMem_finite ((hF.union hG).insert x)
    simp only [mem_union, mem_insert_iff, not_or] at hx hy
    have h1 := hFd x hxS y hyS' hx.1 hy.2.1
    have h2 := hGd y hyS' x hxS hy.2.2 hx.2
    exact ((hT x y (Ne.symm hy.1)).mp h1) h2
  apply hasWeakSelection_of_tournament (ext T)
  · rintro (m | ⟨S, hS⟩) (n | ⟨S', hS'⟩) hne
    · exact hT m n (fun h => hne (by rw [h]))
    · simp [ext]
    · simp [ext]
    · have hne' : S ≠ S' := fun h => hne (by subst h; rfl)
      simp only [ext]
      constructor
      · exact hdom2 S hS S' hS' hne'
      · intro h
        exact (h1 S hS S' hS' hne').resolve_right h
  · rintro (m | ⟨S, hS⟩) (n | ⟨S', hS'⟩) hne hR
    · filter_upwards [prod_mem_nhds (nat_mem_nhds m) (nat_mem_nhds n)] with z hz
      obtain ⟨h1, h2⟩ := hz
      rw [mem_singleton_iff.mp h1, mem_singleton_iff.mp h2]
      exact ⟨hR, hne⟩
    · -- nat m, point S
      simp only [ext] at hR
      let F : Finset ℕ := insert m hR.toFinset
      filter_upwards [prod_mem_nhds (nat_mem_nhds m) (basic_mem_nhds ⟨S', hS'⟩ F)] with z hz
      obtain ⟨h1, h2⟩ := hz
      rw [mem_singleton_iff.mp h1]
      rcases mem_basic_iff.mp h2 with h | ⟨x, hx, hxF, h⟩
      · rw [h]; exact ⟨hR, by simp⟩
      · rw [h]
        simp only [F, Finset.mem_insert, Set.Finite.mem_toFinset, mem_ofPred_eq, not_or,
          not_and, not_not] at hxF
        refine ⟨hxF.2 hx, ?_⟩
        intro he
        exact hxF.1 (TopologyByExample.PsiSpace.nat.inj he).symm
    · -- point S, nat m
      simp only [ext] at hR
      have hfin : {x ∈ S | ¬ T x n}.Finite := (h2 n S hS).resolve_left hR
      let F : Finset ℕ := insert n hfin.toFinset
      filter_upwards [prod_mem_nhds (basic_mem_nhds ⟨S, hS⟩ F) (nat_mem_nhds n)] with z hz
      obtain ⟨h1, h2⟩ := hz
      rw [mem_singleton_iff.mp h2]
      rcases mem_basic_iff.mp h1 with h | ⟨x, hx, hxF, h⟩
      · rw [h]; exact ⟨hR, by simp⟩
      · rw [h]
        simp only [F, Finset.mem_insert, Set.Finite.mem_toFinset, mem_ofPred_eq, not_or,
          not_and, not_not] at hxF
        refine ⟨hxF.2 hx, ?_⟩
        intro he
        exact hxF.1 (TopologyByExample.PsiSpace.nat.inj he)
    · -- point S, point S'
      have hne' : S ≠ S' := fun h => hne (by subst h; rfl)
      simp only [ext] at hR
      obtain ⟨F₀, hF₀, hd⟩ := hR
      have hI : (S ∩ S').Finite := had hS hS' hne'
      let F : Finset ℕ := (hF₀.union hI).toFinset
      filter_upwards [prod_mem_nhds (basic_mem_nhds ⟨S, hS⟩ F)
        (basic_mem_nhds ⟨S', hS'⟩ F)] with z hz
      obtain ⟨h1, h2⟩ := hz
      have hFm : ∀ x, x ∉ F → x ∉ F₀ ∧ x ∉ S ∩ S' := fun x hx => by
        simpa [F, not_or] using hx
      rcases mem_basic_iff.mp h1 with ha | ⟨x, hx, hxF, ha⟩ <;>
        rcases mem_basic_iff.mp h2 with hb | ⟨y, hy, hyF, hb⟩ <;> rw [ha, hb]
      · exact ⟨⟨F₀, hF₀, hd⟩, fun h => hne' (by simpa using h)⟩
      · -- point S, nat y
        refine ⟨?_, by simp⟩
        simp only [ext]
        intro hfin
        apply (hinf S hS).sdiff (hF₀.insert y) |>.not_finite
        apply hfin.subset
        rintro x ⟨hxS, hxn⟩
        simp only [mem_insert_iff, not_or] at hxn
        refine ⟨hxS, fun hyx => ?_⟩
        exact ((hT x y hxn.1).mp (hd x hxS y hy hxn.2 (hFm y hyF).1)) hyx
      · -- nat x, point S'
        refine ⟨?_, by simp⟩
        simp only [ext]
        apply (hF₀.insert x).subset
        rintro y ⟨hyS', hyn⟩
        by_contra hyF
        simp only [mem_insert_iff, not_or] at hyF
        exact hyn (hd x hx y hyS' (hFm x hxF).1 hyF.2)
      · refine ⟨hd x hx y hy (hFm x hxF).1 (hFm y hyF).1, ?_⟩
        intro he
        have hxy := TopologyByExample.PsiSpace.nat.inj he
        subst hxy
        exact (hFm x hxF).2 ⟨hx, hy⟩

/-- `W` is *upward-finite* for `r`: each of its elements has finitely many `r`-predecessors
in `W`. -/
def FinPred (r : ℕ → ℕ → Prop) (W : Set ℕ) : Prop :=
  ∀ y ∈ W, {x ∈ W | r x y}.Finite

/-- The core of the non-orderability argument, for a strict linear order `lt` on the space whose
rays are open, and two members with `point S₀ < point S₁`. -/
theorem false_of_lt {lt : TopologyByExample.PsiSpace 𝒜 → TopologyByExample.PsiSpace 𝒜 → Prop}
    (hirr : ∀ a, ¬ lt a a) (htr : ∀ a b c, lt a b → lt b c → lt a c)
    (htot : ∀ a b, a ≠ b → lt a b ∨ lt b a)
    (hopen : ∀ a, IsOpen {y | lt y a} ∧ IsOpen {y | lt a y})
    {S₀ S₁ : Set ℕ} (h₀ : S₀ ∈ 𝒜) (h₁ : S₁ ∈ 𝒜) (hinf₀ : S₀.Infinite) (hinf₁ : S₁.Infinite)
    (hfp : FinPred (fun m n => lt (nat m) (nat n)) (S₀ ∪ S₁))
    (hlt : lt (point ⟨S₀, h₀⟩) (point ⟨S₁, h₁⟩)) : False := by
  by_cases hy : ∃ y ∈ S₀ ∪ S₁, lt (point ⟨S₀, h₀⟩) (nat y)
  · obtain ⟨y, hyW, hly⟩ := hy
    have hU := (hopen (nat y)).1 ⟨S₀, h₀⟩ hly
    apply hinf₀ (((hU.union (hfp y hyW))).subset _)
    intro x hx
    by_cases hxy : lt (nat x) (nat y)
    · exact Or.inr ⟨Or.inl hx, hxy⟩
    · exact Or.inl ⟨hx, hxy⟩
  · push Not at hy
    have hV := (hopen (point ⟨S₀, h₀⟩)).2 ⟨S₁, h₁⟩ hlt
    apply hinf₁ (hV.subset _)
    intro x hx
    refine ⟨hx, fun hgt => ?_⟩
    have h' : lt (nat x) (point ⟨S₀, h₀⟩) :=
      (htot _ _ (by simp)).resolve_right (hy x (Or.inr hx))
    exact hirr _ (htr _ _ _ h' hgt)

/-- A strict linear order on `ℕ`, as a relation. -/
structure IsStrictLinear (r : ℕ → ℕ → Prop) : Prop where
  irrefl : ∀ a, ¬ r a a
  trans : ∀ a b c, r a b → r b c → r a c
  total : ∀ a b, a ≠ b → r a b ∨ r b a

/-- **Non-orderability criterion** (Hrušák–Martínez-Ruiz, proof of Theorem 2.7). -/
theorem not_isWeaklyOrderable (hinf : ∀ S ∈ 𝒜, S.Infinite)
    (h : ∀ r : ℕ → ℕ → Prop, IsStrictLinear r → ∃ S₀ ∈ 𝒜, ∃ S₁ ∈ 𝒜, S₀ ≠ S₁ ∧
      (FinPred r (S₀ ∪ S₁) ∨ FinPred (fun a b => r b a) (S₀ ∪ S₁))) :
    ¬ IsWeaklyOrderable (TopologyByExample.PsiSpace 𝒜) := by
  rintro ⟨o, ho⟩
  let := o
  -- the argument for a strict order `lt` on the space with open rays
  have key : ∀ lt : TopologyByExample.PsiSpace 𝒜 → TopologyByExample.PsiSpace 𝒜 → Prop,
      (∀ a, ¬ lt a a) → (∀ a b c, lt a b → lt b c → lt a c) →
      (∀ a b, a ≠ b → lt a b ∨ lt b a) →
      (∀ a, IsOpen {y | lt y a} ∧ IsOpen {y | lt a y}) →
      ∀ S₀ ∈ 𝒜, ∀ S₁ ∈ 𝒜, S₀ ≠ S₁ →
      FinPred (fun m n => lt (nat m) (nat n)) (S₀ ∪ S₁) → False := by
    intro lt hirr htr htot hopen S₀ h₀ S₁ h₁ hne hfp
    have hne' : point (𝒜 := 𝒜) ⟨S₀, h₀⟩ ≠ point ⟨S₁, h₁⟩ := by
      intro he
      exact hne (congrArg Subtype.val (TopologyByExample.PsiSpace.point.inj he))
    rcases htot _ _ hne' with hlt | hlt
    · exact false_of_lt hirr htr htot hopen h₀ h₁ (hinf _ h₀) (hinf _ h₁) hfp hlt
    · exact false_of_lt hirr htr htot hopen h₁ h₀ (hinf _ h₁) (hinf _ h₀)
        (by rwa [union_comm]) hlt
  have hr : IsStrictLinear fun m n => (nat m : TopologyByExample.PsiSpace 𝒜) < nat n :=
    ⟨fun a => lt_irrefl _, fun a b c => lt_trans,
      fun a b hab => lt_or_gt_of_ne (fun he => hab (TopologyByExample.PsiSpace.nat.inj he))⟩
  obtain ⟨S₀, h₀, S₁, h₁, hne, hfp | hfp⟩ := h _ hr
  · exact key (· < ·) (fun a => lt_irrefl a) (fun a b c => lt_trans)
      (fun a b hab => lt_or_gt_of_ne hab) (fun a => ⟨(ho a).1, (ho a).2⟩) S₀ h₀ S₁ h₁ hne hfp
  · exact key (fun a b => b < a) (fun a => lt_irrefl a) (fun a b c h1 h2 => lt_trans h2 h1)
      (fun a b hab => (lt_or_gt_of_ne hab).symm) (fun a => ⟨(ho a).2, (ho a).1⟩)
      S₀ h₀ S₁ h₁ hne hfp

end PsiSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp0906
