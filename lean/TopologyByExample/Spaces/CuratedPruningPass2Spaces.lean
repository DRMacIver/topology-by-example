/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.CompletePartialOrder
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Curated-100 pruning pass 2 spaces

Five elementary counterexample spaces resolving size-2 curated-100 pairs:

1. `TopologyByExample.ContinuumSequentialFan`: the sequential fan of cardinality $\mathfrak{c}$,
   witnessing `cardinality-c, ~weight-at-most-c`.
2. `TopologyByExample.OmegaOneArensFort`: the $\omega_1$-Arens–Fort space, witnessing
   `p-space, ~radial`.
3. `TopologyByExample.RigidSupercontinuumUpperSetSum`: disjoint union of initial upper-set chains
   over a well-order of cardinality $2^{2^{\mathfrak{c}}}$, witnessing
   `~countable-chain-condition, rigid`, `~cardinality-at-most-2-to-c, rigid`, and
   `rigid, ~weight-at-most-c`.
4. `TopologyByExample.RigidNonCountablyTight`: one-point Lindelöfication of the $\omega_1$-indexed
   disjoint union of initial upper-set chains, witnessing `~countable-tightness, rigid`.
5. `TopologyByExample.RigidNonCoherent`: two-limit-point extension of the $\mathbb{N}$-indexed
   disjoint union of finite upper-set chains (one limit on all tails, one on even tails),
   witnessing `~coherent, rigid`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Set Topology

namespace TopologyByExample

/-! ### 1. Continuum sequential fan (`cardinality-c, ~weight-at-most-c`) -/

/-- The sequential fan of cardinality `𝔠`: a central point `pt` together with isolated points
`leaf r n` (`r : ℝ`, `n : ℕ`), where neighbourhoods of `pt` contain a cofinite tail in every
real-indexed column. -/
inductive ContinuumSequentialFan : Type
  | pt
  | leaf (r : ℝ) (n : ℕ)

namespace ContinuumSequentialFan

instance instTopologicalSpace : TopologicalSpace ContinuumSequentialFan where
  IsOpen U := pt ∈ U → ∃ f : ℝ → ℕ, ∀ r n, f r ≤ n → leaf r n ∈ U
  isOpen_univ _ := ⟨fun _ ↦ 0, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hs ht hmem := by
    obtain ⟨f, hf⟩ := hs hmem.1
    obtain ⟨g, hg⟩ := ht hmem.2
    exact ⟨fun r ↦ max (f r) (g r), fun r n hn ↦
      ⟨hf r n (le_trans (le_max_left _ _) hn), hg r n (le_trans (le_max_right _ _) hn)⟩⟩
  isOpen_sUnion _ hS hmem := by
    obtain ⟨U, hUS, hU⟩ := hmem
    obtain ⟨f, hf⟩ := hS U hUS hU
    exact ⟨f, fun r n hn ↦ ⟨U, hUS, hf r n hn⟩⟩

instance instNonempty : Nonempty ContinuumSequentialFan := ⟨pt⟩

instance instNontrivial : Nontrivial ContinuumSequentialFan :=
  ⟨⟨pt, leaf 0 0, by simp⟩⟩

theorem isOpen_singleton_leaf (r : ℝ) (n : ℕ) :
    IsOpen ({leaf r n} : Set ContinuumSequentialFan) := by
  intro h; cases h

theorem isClosed_singleton_leaf (r : ℝ) (n : ℕ) :
    IsClosed ({leaf r n} : Set ContinuumSequentialFan) := by
  rw [← isOpen_compl_iff]
  intro _
  refine ⟨fun _ ↦ n + 1, fun r' n' hn' heq ↦ ?_⟩
  have h1 : n' = n := by cases heq; rfl
  have h2 : n + 1 ≤ n' := hn'
  omega

instance instT2Space : T2Space ContinuumSequentialFan where
  t2 x y hxy := by
    cases x with
    | pt =>
      cases y with
      | pt => exact absurd rfl hxy
      | leaf r n =>
        exact ⟨{leaf r n}ᶜ, {leaf r n}, (isClosed_singleton_leaf r n).isOpen_compl,
          isOpen_singleton_leaf r n, by simp, rfl, disjoint_compl_left⟩
    | leaf r n =>
      exact ⟨{leaf r n}, {leaf r n}ᶜ, isOpen_singleton_leaf r n,
        (isClosed_singleton_leaf r n).isOpen_compl, rfl, fun h ↦ hxy (Eq.symm h),
        disjoint_compl_right⟩

theorem card_eq_continuum : Cardinal.mk ContinuumSequentialFan = Cardinal.continuum := by
  let e : ContinuumSequentialFan ≃ Option (ℝ × ℕ) :=
    { toFun := fun x ↦ match x with | pt => none | leaf r n => some (r, n)
      invFun := fun o ↦ match o with | none => pt | some (r, n) => leaf r n
      left_inv := fun x ↦ by cases x <;> rfl
      right_inv := fun o ↦ by cases o with | none => rfl | some p => cases p; rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_option]
  have h1 : Cardinal.mk (ℝ × ℕ) = Cardinal.continuum := by
    rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.mk_denumerable,
      Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.mul_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
        Cardinal.aleph0_ne_zero]
  rw [h1, Cardinal.add_eq_left Cardinal.aleph0_le_continuum
    (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)]

theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum ContinuumSequentialFan := by
  rintro ⟨B, hB, hBcard⟩
  let B0 : Set (Set ContinuumSequentialFan) := {U ∈ B | pt ∈ U}
  have hB0_ne : Nonempty B0 := by
    obtain ⟨U, hUB, hpt, _⟩ := hB.mem_nhds_iff.mp (isOpen_univ.mem_nhds (trivial : pt ∈ univ))
    exact ⟨⟨U, hUB, hpt⟩⟩
  have hB0_card : Cardinal.mk B0 ≤ Cardinal.mk (univ : Set ℝ) := by
    calc Cardinal.mk B0 ≤ Cardinal.mk B := Cardinal.mk_le_mk_of_subset fun _ h ↦ h.1
      _ ≤ Cardinal.continuum := hBcard
      _ = Cardinal.mk ℝ := Cardinal.mk_real.symm
      _ = Cardinal.mk (univ : Set ℝ) := (Cardinal.mk_univ (α := ℝ)).symm
  obtain ⟨S, _, hS⟩ := Cardinal.le_mk_iff_exists_subset.mp hB0_card
  obtain ⟨eB⟩ := Cardinal.eq.mp hS
  let emb : B0 → ℝ := fun b ↦ (eB.symm b).val
  have hemb_inj : Function.Injective emb := Subtype.val_injective.comp eB.symm.injective
  have hsurj : ∃ g : ℝ → B0, Function.Surjective g := by
    classical
    obtain ⟨b₀⟩ := hB0_ne
    refine ⟨fun r ↦ if h : ∃ b : B0, emb b = r then Classical.choose h else b₀, fun b ↦ ?_⟩
    refine ⟨emb b, ?_⟩
    have hex : ∃ b' : B0, emb b' = emb b := ⟨b, rfl⟩
    simp only [hex, ↓reduceDIte]
    exact hemb_inj (Classical.choose_spec hex)
  obtain ⟨g, hg⟩ := hsurj
  have hcol : ∀ r : ℝ, ∃ m : ℕ, leaf r m ∈ (g r).val := fun r ↦ by
    have hUo : IsOpen (g r).val := hB.isOpen (g r).property.1
    obtain ⟨f, hf⟩ := hUo (g r).property.2
    exact ⟨f r, hf r (f r) le_rfl⟩
  choose m hm using hcol
  let W : Set ContinuumSequentialFan :=
    {pt} ∪ {q | ∃ r n, q = leaf r n ∧ m r + 1 ≤ n}
  have hWo : IsOpen W := fun _ ↦ ⟨fun r ↦ m r + 1, fun r n hn ↦ Or.inr ⟨r, n, rfl, hn⟩⟩
  obtain ⟨U, hUB, hptU, hUW⟩ := hB.mem_nhds_iff.mp (hWo.mem_nhds (Or.inl rfl))
  obtain ⟨r, hr⟩ := hg ⟨U, hUB, hptU⟩
  have hmem : leaf r (m r) ∈ U := by
    have := hm r
    rwa [hr] at this
  rcases hUW hmem with h1 | ⟨r', n', heq, hle⟩
  · cases h1
  · cases heq
    omega

theorem not_pSpace : ¬ PSpace ContinuumSequentialFan := by
  intro hP
  let U : ℕ → Set ContinuumSequentialFan := fun k ↦
    {pt} ∪ {q | ∃ r n, q = leaf r n ∧ k ≤ n}
  have hUo : ∀ k, IsOpen (U k) := fun k _ ↦
    ⟨fun _ ↦ k, fun r n hn ↦ Or.inr ⟨r, n, rfl, hn⟩⟩
  have hG : IsOpen (⋂ k : ℕ, U k) :=
    hP.isOpen_of_isGδ _ (IsGδ.iInter_of_isOpen hUo)
  have hpt : pt ∈ ⋂ k : ℕ, U k := mem_iInter.mpr fun _ ↦ Or.inl rfl
  obtain ⟨f, hf⟩ := hG hpt
  have hmem := mem_iInter.mp (hf 0 (f 0) le_rfl) (f 0 + 1)
  rcases hmem with h1 | ⟨_, _, heq, hle⟩
  · cases h1
  · cases heq
    omega

end ContinuumSequentialFan

/-! ### 2. $\omega_1$-Arens–Fort space (`p-space, ~radial`) -/

/-- The `ω₁`-Arens–Fort space: a limit point `pt` with isolated points `leaf α β`
(`α, β : OmegaOne`), where neighbourhoods of `pt` omit only countably many `β` for all but
countably many `α`. -/
inductive OmegaOneArensFort : Type
  | pt
  | leaf (α β : OmegaOne)

namespace OmegaOneArensFort

instance instTopologicalSpace : TopologicalSpace OmegaOneArensFort where
  IsOpen U := pt ∈ U →
    ∃ E : Set OmegaOne, E.Countable ∧
      ∀ α ∉ E, ({β : OmegaOne | leaf α β ∉ U}).Countable
  isOpen_univ _ := ⟨∅, countable_empty, fun _ _ ↦ by simp⟩
  isOpen_inter s t hs ht hmem := by
    obtain ⟨Es, hEsc, hFs⟩ := hs hmem.1
    obtain ⟨Et, hEtc, hFt⟩ := ht hmem.2
    refine ⟨Es ∪ Et, hEsc.union hEtc, fun α hα ↦ ?_⟩
    have hsub : {β : OmegaOne | leaf α β ∉ s ∩ t} ⊆
        {β : OmegaOne | leaf α β ∉ s} ∪ {β : OmegaOne | leaf α β ∉ t} := by
      intro β hβ
      by_cases h1 : leaf α β ∈ s
      · exact Or.inr fun h2 ↦ hβ ⟨h1, h2⟩
      · exact Or.inl h1
    exact ((hFs α fun h ↦ hα (Or.inl h)).union (hFt α fun h ↦ hα (Or.inr h))).mono hsub
  isOpen_sUnion S hS hmem := by
    obtain ⟨U, hUS, hU⟩ := hmem
    obtain ⟨E, hEc, hF⟩ := hS U hUS hU
    refine ⟨E, hEc, fun α hα ↦ (hF α hα).mono ?_⟩
    intro β hβ hUβ
    exact hβ ⟨U, hUS, hUβ⟩

instance instNonempty : Nonempty OmegaOneArensFort := ⟨pt⟩

instance instNontrivial : Nontrivial OmegaOneArensFort :=
  ⟨⟨pt, leaf ⊥ ⊥, by simp⟩⟩

theorem isOpen_singleton_leaf (α β : OmegaOne) :
    IsOpen ({leaf α β} : Set OmegaOneArensFort) := by
  intro h; cases h

theorem isClosed_singleton_leaf (α β : OmegaOne) :
    IsClosed ({leaf α β} : Set OmegaOneArensFort) := by
  rw [← isOpen_compl_iff]
  intro _
  refine ⟨{α}, countable_singleton _, fun α' hα' ↦ ?_⟩
  have hempty : {β' : OmegaOne | leaf α' β' ∉ ({leaf α β} : Set OmegaOneArensFort)ᶜ} = ∅ := by
    ext β'
    simp only [mem_ofPred_eq, mem_compl_iff, not_not, mem_singleton_iff, mem_empty_iff_false,
      iff_false]
    intro heq
    cases heq
    exact hα' rfl
  rw [hempty]
  exact countable_empty

instance instT2Space : T2Space OmegaOneArensFort where
  t2 x y hxy := by
    cases x with
    | pt =>
      cases y with
      | pt => exact absurd rfl hxy
      | leaf α β =>
        exact ⟨{leaf α β}ᶜ, {leaf α β}, (isClosed_singleton_leaf α β).isOpen_compl,
          isOpen_singleton_leaf α β, by simp, rfl, disjoint_compl_left⟩
    | leaf α β =>
      exact ⟨{leaf α β}, {leaf α β}ᶜ, isOpen_singleton_leaf α β,
        (isClosed_singleton_leaf α β).isOpen_compl, rfl, fun h ↦ hxy (Eq.symm h),
        disjoint_compl_right⟩

instance instPSpace : PSpace OmegaOneArensFort := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨S, hSo, hSc, rfl⟩ := hs
  intro hmem
  have hspec : ∀ U : S, ∃ E : Set OmegaOne, E.Countable ∧
      ∀ α ∉ E, ({β : OmegaOne | leaf α β ∉ U.val}).Countable := fun U ↦
    hSo U.val U.property (hmem U.val U.property)
  choose E hEc hF using hspec
  have : Countable S := hSc.to_subtype
  refine ⟨⋃ U : S, E U, countable_iUnion hEc, fun α hα ↦ ?_⟩
  have hsub : {β : OmegaOne | leaf α β ∉ ⋂₀ S} ⊆
      ⋃ U : S, {β : OmegaOne | leaf α β ∉ U.val} := by
    intro β hβ
    simp only [mem_ofPred_eq, mem_sInter, not_forall] at hβ
    obtain ⟨U, hUS, hUβ⟩ := hβ
    exact mem_iUnion.mpr ⟨⟨U, hUS⟩, hUβ⟩
  refine (countable_iUnion fun U : S ↦ hF U α fun h ↦ hα (mem_iUnion.mpr ⟨U, h⟩)).mono hsub

theorem not_radialSpace : ¬ RadialSpace OmegaOneArensFort := by
  intro hR
  let A : Set OmegaOneArensFort := {q | q ≠ pt}
  have hcl : (pt : OmegaOneArensFort) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hpt
    obtain ⟨E, hEc, hF⟩ := hUo hpt
    obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable hEc
    have hα' : Order.succ α ∉ E := fun h ↦
      not_lt_of_ge (hα h) (Order.lt_succ α)
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (hF (Order.succ α) hα')
    have hβ' : leaf (Order.succ α) (Order.succ β) ∈ U := by
      by_contra hnot
      exact not_lt_of_ge (hβ hnot) (Order.lt_succ β)
    exact ⟨leaf (Order.succ α) (Order.succ β), hβ', by simp [A]⟩
  obtain ⟨S, hSne, hSlo, hSwf, hSA, hStend⟩ := hR.out A pt hcl
  let : Nonempty S := hSne
  let : LinearOrder S := hSlo
  let : WellFoundedLT S := hSwf
  have hnot_cofinal : ∀ C : Set S, C.Countable → ∃ s : S, ∀ c ∈ C, c < s := by
    intro C hCc
    have hUo : IsOpen ((Subtype.val '' C)ᶜ : Set OmegaOneArensFort) := by
      intro _
      refine ⟨∅, countable_empty, fun α _ ↦ ?_⟩
      have hsub : {β : OmegaOne | leaf α β ∉ (Subtype.val '' C)ᶜ} ⊆
          (fun s : S ↦ match s.val with | leaf _ β => β | pt => ⊥) '' C := by
        rintro β hβ
        simp only [mem_ofPred_eq, mem_compl_iff, not_not] at hβ
        obtain ⟨c, hcC, hce⟩ := hβ
        exact ⟨c, hcC, by simp [hce]⟩
      exact (hCc.image _).mono hsub
    have hpt_mem : (pt : OmegaOneArensFort) ∈ (Subtype.val '' C)ᶜ := by
      rintro ⟨c, _, hc⟩
      exact hSA c.property hc
    obtain ⟨s, hs⟩ := eventually_atTop.mp (hStend.eventually (hUo.mem_nhds hpt_mem))
    refine ⟨s, fun c hcC ↦ ?_⟩
    by_contra hle
    push Not at hle
    exact hs c hle ⟨c, hcC, rfl⟩
  have hcol_bdd : ∀ α : OmegaOne, ∃ b : S, ∀ t : S, b ≤ t →
      ∀ β : OmegaOne, t.val ≠ leaf α β := by
    intro α
    let U : Set OmegaOneArensFort := {q | ∀ β : OmegaOne, q ≠ leaf α β}
    have hUo : IsOpen U := fun _ ↦ ⟨{α}, countable_singleton α, fun α' hα' ↦ by
      have hempty : {β : OmegaOne | leaf α' β ∉ U} = ∅ := by
        ext β
        simp only [mem_ofPred_eq, U, not_forall, not_not, mem_empty_iff_false, iff_false,
          not_exists]
        intro β' heq
        cases heq
        exact hα' rfl
      rw [hempty]
      exact countable_empty⟩
    have hptU : (pt : OmegaOneArensFort) ∈ U := fun _ h ↦ by cases h
    exact eventually_atTop.mp (hStend.eventually (hUo.mem_nhds hptU))
  choose b hb using hcol_bdd
  let step : ∀ α : OmegaOne, (∀ γ, γ < α → S) → S := fun α prev ↦
    let C : Set S := insert (b α) (range fun γ : Set.Iio α ↦ prev γ.val γ.property)
    have hCc : C.Countable := by
      have : Countable (Set.Iio α) := (OmegaOne.countable_Iio α).to_subtype
      exact (countable_range _).insert _
    Classical.choose (hnot_cofinal C hCc)
  let g : OmegaOne → S := WellFounded.fix (wellFounded_lt (α := OmegaOne)) step
  have hg_spec : ∀ α : OmegaOne,
      b α < g α ∧ ∀ γ < α, g γ < g α := by
    intro α
    have hfix : g α = step α (fun γ _ ↦ g γ) := WellFounded.fix_eq _ step α
    have hlt := Classical.choose_spec (hnot_cofinal
      (insert (b α) (range fun γ : Set.Iio α ↦ g γ.val))
      (by
        have : Countable (Set.Iio α) := (OmegaOne.countable_Iio α).to_subtype
        exact (countable_range _).insert _))
    rw [hfix]
    refine ⟨hlt (b α) (mem_insert _ _), fun γ hγα ↦
      hlt (g γ) (mem_insert_of_mem _ ⟨⟨γ, hγα⟩, rfl⟩)⟩
  have hg_mono : StrictMono g := fun _ _ h ↦ (hg_spec _).2 _ h
  let T : Set OmegaOneArensFort := range (fun α ↦ (g α).val)
  have hTc_open : IsOpen Tᶜ := by
    intro _
    refine ⟨∅, countable_empty, fun α _ ↦ ?_⟩
    have hsub : {β : OmegaOne | leaf α β ∉ Tᶜ} ⊆
        (fun γ : Set.Iio α ↦ match (g γ.val).val with | leaf _ β => β | pt => ⊥) '' univ := by
      intro β hβ
      simp only [mem_ofPred_eq, mem_compl_iff, not_not, T, mem_range] at hβ
      obtain ⟨γ, hγ⟩ := hβ
      have hγα : γ < α := by
        by_contra hle
        push Not at hle
        have hbg : b α ≤ g γ := le_of_lt (lt_of_lt_of_le (hg_spec α).1 (hg_mono.monotone hle))
        exact hb α (g γ) hbg β hγ
      exact ⟨⟨γ, hγα⟩, trivial, by simp [hγ]⟩
    have : Countable (Set.Iio α) := (OmegaOne.countable_Iio α).to_subtype
    exact (countable_univ.image _).mono hsub
  have hptTc : (pt : OmegaOneArensFort) ∈ Tᶜ := by
    rintro ⟨α, hα⟩
    exact hSA (g α).property hα
  obtain ⟨s, hs⟩ := eventually_atTop.mp (hStend.eventually (hTc_open.mem_nhds hptTc))
  cases hsv : s.val with
  | pt => exact hSA s.property hsv
  | leaf α β =>
    have hs_lt_b : s < b α := by
      by_contra hle
      push Not at hle
      exact hb α s hle β hsv
    have hs_le_g : s ≤ g α := le_of_lt (hs_lt_b.trans (hg_spec α).1)
    exact hs (g α) hs_le_g ⟨α, rfl⟩

end OmegaOneArensFort

/-! ### Shared helper: disjoint union of initial upper-set chains over a well-order -/

/-- The disjoint union of initial segments `Set.Iic α` (`α : ι`), where each fiber carries the
upper-set topology. -/
structure UpperSetSigma (ι : Type*) [LinearOrder ι] : Type _ where
  /-- Index of the fiber. -/
  idx : ι
  /-- Element of the initial segment `Set.Iic idx`. -/
  el : Set.Iic idx

namespace UpperSetSigma

variable {ι : Type*} [LinearOrder ι]

@[ext]
theorem ext {p q : UpperSetSigma ι} (h1 : p.idx = q.idx) (h2 : p.el.val = q.el.val) : p = q := by
  cases p with | mk i₁ e₁ =>
  cases q with | mk i₂ e₂ =>
  dsimp only at h1 h2
  subst h1
  congr 1
  exact Subtype.ext h2

instance instTopologicalSpace : TopologicalSpace (UpperSetSigma ι) where
  IsOpen U := ∀ {α : ι} {β γ : Set.Iic α},
    UpperSetSigma.mk α β ∈ U → β ≤ γ → UpperSetSigma.mk α γ ∈ U
  isOpen_univ _ _ := trivial
  isOpen_inter _ _ hs ht := fun {_ _ _} h hle ↦ ⟨hs h.1 hle, ht h.2 hle⟩
  isOpen_sUnion _ hS := fun {_ _ _} ⟨U, hUS, hU⟩ hle ↦ ⟨U, hUS, hS U hUS hU hle⟩

theorem isOpen_fiber (α : ι) : IsOpen {p : UpperSetSigma ι | p.idx = α} := by
  rintro α' β γ h _
  exact h

theorem isClosed_fiber (α : ι) : IsClosed {p : UpperSetSigma ι | p.idx = α} := by
  rw [← isOpen_compl_iff]
  rintro α' β γ h _
  exact h

theorem isPreconnected_fiber (α : ι) : IsPreconnected {p : UpperSetSigma ι | p.idx = α} := by
  intro U V hUo hVo _ ⟨x, hxF, hxU⟩ ⟨y, hyF, hyV⟩
  cases x with | mk α₁ β₁ =>
  cases y with | mk α₂ β₂ =>
  change α₁ = α at hxF
  change α₂ = α at hyF
  subst α₁; subst α₂
  let top : UpperSetSigma ι := ⟨α, ⟨α, le_rfl⟩⟩
  have htopU : top ∈ U := hUo hxU β₁.property
  have htopV : top ∈ V := hVo hyV β₂.property
  exact ⟨top, rfl, htopU, htopV⟩

theorem connectedComponent_eq_fiber (p : UpperSetSigma ι) :
    connectedComponent p = {q : UpperSetSigma ι | q.idx = p.idx} := by
  refine Subset.antisymm ?_ ?_
  · have hcl : IsClopen {q : UpperSetSigma ι | q.idx = p.idx} :=
      ⟨isClosed_fiber p.idx, isOpen_fiber p.idx⟩
    exact hcl.connectedComponent_subset rfl
  · exact (isPreconnected_fiber p.idx).subset_connectedComponent rfl

theorem isOpen_principal (p : UpperSetSigma ι) :
    IsOpen {q : UpperSetSigma ι | q.idx = p.idx ∧ p.el.val ≤ q.el.val} := by
  rintro α β γ ⟨h1, h2⟩ hβγ
  exact ⟨h1, h2.trans hβγ⟩

/-- Specialization order on `UpperSetSigma ι`. -/
theorem mem_open_iff_le (p q : UpperSetSigma ι) :
    (∀ U : Set (UpperSetSigma ι), IsOpen U → p ∈ U → q ∈ U) ↔
      q.idx = p.idx ∧ p.el.val ≤ q.el.val := by
  constructor
  · intro h
    exact h _ (isOpen_principal p) ⟨rfl, le_rfl⟩
  · rintro ⟨h, hle⟩ U hUo hpU
    cases p with | mk α₁ β₁ =>
    cases q with | mk α₂ β₂ =>
    dsimp only at h hle
    subst h
    exact hUo hpU hle

instance instT0Space : T0Space (UpperSetSigma ι) where
  t0 x y hxy := by
    have h1 : ∀ U : Set (UpperSetSigma ι), IsOpen U → x ∈ U → y ∈ U := fun U hUo hxU ↦
      mem_of_mem_nhds (hxy.symm ▸ hUo.mem_nhds hxU)
    have h2 : ∀ U : Set (UpperSetSigma ι), IsOpen U → y ∈ U → x ∈ U := fun U hUo hyU ↦
      mem_of_mem_nhds (hxy ▸ hUo.mem_nhds hyU)
    obtain ⟨h1eq, h1le⟩ := (mem_open_iff_le x y).mp h1
    obtain ⟨_, h2le⟩ := (mem_open_iff_le y x).mp h2
    exact ext h1eq.symm (le_antisymm h1le h2le)

instance instAlexandrovDiscrete : AlexandrovDiscrete (UpperSetSigma ι) where
  isOpen_sInter _ hS := fun h hle U hUS ↦ hS U hUS (h U hUS) hle

/-- Every self-homeomorphism of `UpperSetSigma ι` (for well-founded `ι`) is the identity. -/
theorem homeo_eq_id [WellFoundedLT ι] (e : UpperSetSigma ι ≃ₜ UpperSetSigma ι)
    (p : UpperSetSigma ι) : e p = p := by
  cases p with | mk α β =>
  have hcomp : ∀ x : UpperSetSigma ι, (e x).idx = (e ⟨x.idx, ⟨x.idx, le_rfl⟩⟩).idx := fun x ↦ by
    have hx : x ∈ connectedComponent ⟨x.idx, ⟨x.idx, le_rfl⟩⟩ := by
      rw [connectedComponent_eq_fiber]; rfl
    have hex : e x ∈ connectedComponent (e ⟨x.idx, ⟨x.idx, le_rfl⟩⟩) := by
      exact e.continuous.image_connectedComponent_subset _ ⟨x, hx, rfl⟩
    rw [connectedComponent_eq_fiber] at hex
    exact hex
  let α' : ι := (e ⟨α, ⟨α, le_rfl⟩⟩).idx
  have hle_iff : ∀ x y : Set.Iic α, x ≤ y ↔ (e ⟨α, x⟩).el.val ≤ (e ⟨α, y⟩).el.val :=
    fun x y ↦ by
      constructor
      · intro hxy
        have h1 : ∀ U, IsOpen U → (⟨α, x⟩ : UpperSetSigma ι) ∈ U → ⟨α, y⟩ ∈ U :=
          (mem_open_iff_le ⟨α, x⟩ ⟨α, y⟩).mpr ⟨rfl, hxy⟩
        have h2 : ∀ V, IsOpen V → e ⟨α, x⟩ ∈ V → e ⟨α, y⟩ ∈ V :=
          fun V hVo hxV ↦ h1 (e ⁻¹' V) (hVo.preimage e.continuous) hxV
        exact ((mem_open_iff_le (e ⟨α, x⟩) (e ⟨α, y⟩)).mp h2).2
      · intro hxy
        have hx1 : (e ⟨α, x⟩).idx = α' := hcomp ⟨α, x⟩
        have hy1 : (e ⟨α, y⟩).idx = α' := hcomp ⟨α, y⟩
        have h2 : ∀ V, IsOpen V → e ⟨α, x⟩ ∈ V → e ⟨α, y⟩ ∈ V :=
          (mem_open_iff_le (e ⟨α, x⟩) (e ⟨α, y⟩)).mpr ⟨hy1.trans hx1.symm, hxy⟩
        have h1 : ∀ U, IsOpen U → (⟨α, x⟩ : UpperSetSigma ι) ∈ U → ⟨α, y⟩ ∈ U :=
          fun U hUo hxU ↦ by
            have := h2 (e.symm ⁻¹' U) (hUo.preimage e.symm.continuous) (by simpa using hxU)
            simpa only [mem_preimage, Homeomorph.symm_apply_apply] using this
        exact ((mem_open_iff_le ⟨α, x⟩ ⟨α, y⟩).mp h1).2
  have hmem_inv : ∀ y : Set.Iic α', (e.symm ⟨α', y⟩).idx = α := fun y ↦ by
    have h1 : (⟨α', y⟩ : UpperSetSigma ι) ∈ connectedComponent (e ⟨α, ⟨α, le_rfl⟩⟩) := by
      rw [connectedComponent_eq_fiber]; rfl
    have h2 : e.symm ⟨α', y⟩ ∈ connectedComponent (e.symm (e ⟨α, ⟨α, le_rfl⟩⟩)) :=
      e.symm.continuous.image_connectedComponent_subset _ ⟨⟨α', y⟩, h1, rfl⟩
    rw [e.symm_apply_apply, connectedComponent_eq_fiber] at h2
    exact h2
  let toF : Set.Iic α → Set.Iic α' := fun x ↦
    ⟨(e ⟨α, x⟩).el.val, le_of_le_of_eq (e ⟨α, x⟩).el.property (hcomp ⟨α, x⟩)⟩
  let invF : Set.Iic α' → Set.Iic α := fun y ↦
    ⟨(e.symm ⟨α', y⟩).el.val, le_of_le_of_eq (e.symm ⟨α', y⟩).el.property (hmem_inv y)⟩
  have hleft : Function.LeftInverse invF toF := fun x ↦ by
    apply Subtype.ext
    change (e.symm ⟨α', toF x⟩).el.val = x.val
    have h1 : (⟨α', toF x⟩ : UpperSetSigma ι) = e ⟨α, x⟩ :=
      ext (hcomp ⟨α, x⟩).symm rfl
    rw [h1, e.symm_apply_apply]
  have hright : Function.RightInverse invF toF := fun y ↦ by
    apply Subtype.ext
    change (e ⟨α, invF y⟩).el.val = y.val
    have h1 : (⟨α, invF y⟩ : UpperSetSigma ι) = e.symm ⟨α', y⟩ := ext (hmem_inv y).symm rfl
    rw [h1, e.apply_symm_apply]
  have htoF_le : ∀ x : Set.Iic α, x.val ≤ (toF x).val := by
    intro x
    induction x using WellFoundedLT.induction with
    | ind x ih =>
      by_contra hlt
      push Not at hlt
      let x' : Set.Iic α := ⟨(toF x).val, le_trans (le_of_lt hlt) x.property⟩
      have hx'_lt : x' < x := hlt
      have h1 : x'.val ≤ (toF x').val := ih x' hx'_lt
      have h2 : (toF x').val < (toF x).val := by
        by_contra hge
        push Not at hge
        exact not_lt_of_ge ((hle_iff x x').mpr hge) hx'_lt
      exact not_lt_of_ge h1 h2
  have hinvF_le : ∀ y : Set.Iic α', y.val ≤ (invF y).val := by
    intro y
    induction y using WellFoundedLT.induction with
    | ind y ih =>
      by_contra hlt
      push Not at hlt
      let y' : Set.Iic α' := ⟨(invF y).val, le_trans (le_of_lt hlt) y.property⟩
      have hy'_lt : y' < y := hlt
      have h1 : y'.val ≤ (invF y').val := ih y' hy'_lt
      have h2 : (invF y').val < (invF y).val := by
        by_contra hge
        push Not at hge
        have : (toF (invF y)).val ≤ (toF (invF y')).val := (hle_iff (invF y) (invF y')).mp hge
        rw [hright y, hright y'] at this
        exact not_lt_of_ge this hy'_lt
      exact not_lt_of_ge h1 h2
  have hα_eq : α' = α :=
    le_antisymm ((hinvF_le ⟨α', le_rfl⟩).trans (invF ⟨α', le_rfl⟩).property)
      ((htoF_le ⟨α, le_rfl⟩).trans (toF ⟨α, le_rfl⟩).property)
  have hel_eq : (toF β).val = β.val := by
    apply le_antisymm
    · have := hinvF_le (toF β)
      rwa [hleft β] at this
    · exact htoF_le β
  exact ext ((hcomp ⟨α, β⟩).trans hα_eq) hel_eq

/-- If `ι` is well-founded, `UpperSetSigma ι` is rigid. -/
theorem rigidSpace [WellFoundedLT ι] : RigidSpace (UpperSetSigma ι) :=
  ⟨fun e ↦ Homeomorph.ext (homeo_eq_id e)⟩

end UpperSetSigma

/-! ### 3. Rigid supercontinuum upper-set sum -/

/-- A well-ordered type of cardinality `2 ^ (2 ^ 𝔠)` in `Type 0`. -/
structure SupercontinuumWellOrder : Type where
  /-- Underlying subset of `Set (Set ℝ)`. -/
  val : Set (Set (Set ℝ))

namespace SupercontinuumWellOrder

/-- First distinct element of `SupercontinuumWellOrder`. -/
def zero : SupercontinuumWellOrder := ⟨∅⟩

/-- Second distinct element of `SupercontinuumWellOrder`. -/
def one : SupercontinuumWellOrder := ⟨Set.univ⟩

theorem zero_ne_one : zero ≠ one := fun h ↦ Set.empty_ne_univ (congrArg val h)

open scoped Classical in
noncomputable instance instLinearOrder : LinearOrder SupercontinuumWellOrder :=
  linearOrderOfSTO WellOrderingRel

instance instWellFoundedLT : WellFoundedLT SupercontinuumWellOrder :=
  ⟨(IsWellOrder.wf (α := SupercontinuumWellOrder) (r := WellOrderingRel)).apply⟩

theorem card_gt : (2 : Cardinal) ^ Cardinal.continuum < Cardinal.mk SupercontinuumWellOrder := by
  let e : SupercontinuumWellOrder ≃ Set (Set (Set ℝ)) :=
    { toFun := val, invFun := mk, left_inv := fun _ ↦ rfl, right_inv := fun _ ↦ rfl }
  rw [Cardinal.mk_congr e]
  calc (2 : Cardinal) ^ Cardinal.continuum
      = 2 ^ Cardinal.mk ℝ := by rw [Cardinal.mk_real]
    _ = Cardinal.mk (Set ℝ) := (Cardinal.mk_set (α := ℝ)).symm
    _ < 2 ^ Cardinal.mk (Set ℝ) := Cardinal.cantor _
    _ = Cardinal.mk (Set (Set ℝ)) := (Cardinal.mk_set (α := Set ℝ)).symm
    _ < 2 ^ Cardinal.mk (Set (Set ℝ)) := Cardinal.cantor _
    _ = Cardinal.mk (Set (Set (Set ℝ))) := (Cardinal.mk_set (α := Set (Set ℝ))).symm

end SupercontinuumWellOrder

/-- Disjoint union of initial upper-set chains over a well-order of cardinality `2 ^ (2 ^ 𝔠)`. -/
abbrev RigidSupercontinuumUpperSetSum : Type := UpperSetSigma SupercontinuumWellOrder

namespace RigidSupercontinuumUpperSetSum

/-- Top element of fiber `α`. -/
def topOf (α : SupercontinuumWellOrder) : RigidSupercontinuumUpperSetSum :=
  ⟨α, ⟨α, mem_Iic.mpr le_rfl⟩⟩

instance instNonempty : Nonempty RigidSupercontinuumUpperSetSum :=
  ⟨topOf SupercontinuumWellOrder.zero⟩

instance instNontrivial : Nontrivial RigidSupercontinuumUpperSetSum :=
  ⟨⟨topOf SupercontinuumWellOrder.zero, topOf SupercontinuumWellOrder.one,
    fun h ↦ SupercontinuumWellOrder.zero_ne_one (congrArg UpperSetSigma.idx h)⟩⟩

instance instRigidSpace : RigidSpace RigidSupercontinuumUpperSetSum :=
  UpperSetSigma.rigidSpace

theorem not_cardinalityAtMostTwoToContinuum :
    ¬ (Cardinal.mk RigidSupercontinuumUpperSetSum ≤ (2 : Cardinal) ^ Cardinal.continuum) := by
  intro hle
  have hinj : Function.Injective topOf := fun _ _ h ↦ congrArg UpperSetSigma.idx h
  have h1 : Cardinal.mk SupercontinuumWellOrder ≤ Cardinal.mk RigidSupercontinuumUpperSetSum :=
    Cardinal.mk_le_of_injective hinj
  exact not_lt_of_ge (h1.trans hle) SupercontinuumWellOrder.card_gt

theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum RigidSupercontinuumUpperSetSum := by
  rintro ⟨B, hB, hBcard⟩
  have hpick : ∀ α : SupercontinuumWellOrder,
      ∃ U ∈ B, topOf α ∈ U ∧
        U ⊆ {p : RigidSupercontinuumUpperSetSum | p.idx = α} := fun α ↦ by
    have hfib : IsOpen {p : RigidSupercontinuumUpperSetSum | p.idx = α} :=
      UpperSetSigma.isOpen_fiber α
    obtain ⟨U, hUB, hmem, hsub⟩ := hB.mem_nhds_iff.mp
      (hfib.mem_nhds (rfl : (topOf α).idx = α))
    exact ⟨U, hUB, hmem, hsub⟩
  choose f hfB hfmem hfsub using hpick
  have hfinj : Function.Injective (fun α ↦ (⟨f α, hfB α⟩ : B)) := by
    intro α₁ α₂ h
    have heq : f α₁ = f α₂ := congrArg Subtype.val h
    have hmem : topOf α₁ ∈ f α₂ := heq ▸ hfmem α₁
    exact hfsub α₂ hmem
  have h1 : Cardinal.mk SupercontinuumWellOrder ≤ Cardinal.continuum :=
    (Cardinal.mk_le_of_injective hfinj).trans hBcard
  have h2 : Cardinal.continuum < (2 : Cardinal) ^ Cardinal.continuum :=
    Cardinal.cantor Cardinal.continuum
  exact not_lt_of_ge h1 (h2.trans SupercontinuumWellOrder.card_gt)

theorem not_countableChainCondition :
    ¬ (∀ S : Set (Set RigidSupercontinuumUpperSetSum),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let S : Set (Set RigidSupercontinuumUpperSetSum) :=
    range fun α : SupercontinuumWellOrder ↦ {p : RigidSupercontinuumUpperSetSum | p.idx = α}
  have hSc : S.Countable := hccc S (by
    rintro _ ⟨α, rfl⟩
    exact ⟨UpperSetSigma.isOpen_fiber α, ⟨topOf α, rfl⟩⟩) (by
    rintro _ ⟨α₁, rfl⟩ _ ⟨α₂, rfl⟩ hne
    rw [Function.onFun, id, id, Set.disjoint_left]
    intro p hp1 hp2
    exact hne (by rw [← hp1, hp2]))
  have hinj : Function.Injective (fun α : SupercontinuumWellOrder ↦
      (⟨{p : RigidSupercontinuumUpperSetSum | p.idx = α}, ⟨α, rfl⟩⟩ : S)) := by
    intro α₁ α₂ h
    have heq : {p : RigidSupercontinuumUpperSetSum | p.idx = α₁} =
        {p : RigidSupercontinuumUpperSetSum | p.idx = α₂} := congrArg Subtype.val h
    have hmem : topOf α₁ ∈ {p : RigidSupercontinuumUpperSetSum | p.idx = α₂} := by
      rw [← heq]
      rfl
    exact hmem
  have : Countable S := hSc.to_subtype
  have h1 : Cardinal.mk SupercontinuumWellOrder ≤ Cardinal.aleph0 :=
    (Cardinal.mk_le_of_injective hinj).trans Cardinal.mk_le_aleph0
  have h2 : Cardinal.aleph0 < (2 : Cardinal) ^ Cardinal.continuum :=
    lt_of_le_of_lt Cardinal.aleph0_le_continuum (Cardinal.cantor Cardinal.continuum)
  exact not_lt_of_ge h1 (h2.trans SupercontinuumWellOrder.card_gt)

theorem not_preconnectedSpace : ¬ PreconnectedSpace RigidSupercontinuumUpperSetSum := by
  intro hconn
  let F : Set RigidSupercontinuumUpperSetSum := {p | p.idx = SupercontinuumWellOrder.zero}
  have hcl : IsClopen F := ⟨UpperSetSigma.isClosed_fiber _, UpperSetSigma.isOpen_fiber _⟩
  rcases isClopen_iff.mp hcl with he | hu
  · have hmem : topOf SupercontinuumWellOrder.zero ∈ F := rfl
    rw [he] at hmem
    exact hmem
  · have hmem : topOf SupercontinuumWellOrder.one ∈ F := by
      rw [hu]; trivial
    exact SupercontinuumWellOrder.zero_ne_one hmem.symm

theorem not_t1Space : ¬ T1Space RigidSupercontinuumUpperSetSum := by
  intro hT1
  obtain ⟨α, β, hlt⟩ : ∃ α β : SupercontinuumWellOrder, β < α := by
    by_cases h : SupercontinuumWellOrder.zero < SupercontinuumWellOrder.one
    · exact ⟨SupercontinuumWellOrder.one, SupercontinuumWellOrder.zero, h⟩
    · exact ⟨SupercontinuumWellOrder.zero, SupercontinuumWellOrder.one,
        lt_of_le_of_ne (not_lt.mp h) SupercontinuumWellOrder.zero_ne_one.symm⟩
  let p : RigidSupercontinuumUpperSetSum := ⟨α, ⟨β, mem_Iic.mpr (le_of_lt hlt)⟩⟩
  let q : RigidSupercontinuumUpperSetSum := topOf α
  have hpo : IsOpen ({q}ᶜ : Set RigidSupercontinuumUpperSetSum) :=
    (isClosed_singleton (x := q)).isOpen_compl
  have hpmem : p ∈ ({q}ᶜ : Set RigidSupercontinuumUpperSetSum) := by
    intro heq
    have h1 : β = α := congrArg (fun x : RigidSupercontinuumUpperSetSum ↦ x.el.val) heq
    exact ne_of_lt hlt h1
  have hqmem : q ∈ ({q}ᶜ : Set RigidSupercontinuumUpperSetSum) :=
    hpo hpmem (le_of_lt hlt)
  exact hqmem rfl

end RigidSupercontinuumUpperSetSum

/-! ### 4. Rigid non-countably-tight space (`~countable-tightness, rigid`) -/

/-- One-point Lindelöfication of `UpperSetSigma OmegaOne`: `pt` has neighbourhoods omitting
only countably many fibers. -/
inductive RigidNonCountablyTight : Type
  | pt
  | fiber (p : UpperSetSigma OmegaOne)

namespace RigidNonCountablyTight

instance instTopologicalSpace : TopologicalSpace RigidNonCountablyTight where
  IsOpen U :=
    @IsOpen (UpperSetSigma OmegaOne) _ (fiber ⁻¹' U) ∧
    (pt ∈ U → ∃ E : Set OmegaOne, E.Countable ∧
      ∀ p : UpperSetSigma OmegaOne, p.idx ∉ E → fiber p ∈ U)
  isOpen_univ := ⟨@isOpen_univ (UpperSetSigma OmegaOne) _,
    fun _ ↦ ⟨∅, countable_empty, fun _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hs ht :=
    ⟨@IsOpen.inter (UpperSetSigma OmegaOne) _ _ _ hs.1 ht.1, fun h ↦ by
      obtain ⟨Es, hEsc, hFs⟩ := hs.2 h.1
      obtain ⟨Et, hEtc, hFt⟩ := ht.2 h.2
      exact ⟨Es ∪ Et, hEsc.union hEtc, fun p hp ↦
        ⟨hFs p fun h' ↦ hp (Or.inl h'), hFt p fun h' ↦ hp (Or.inr h')⟩⟩⟩
  isOpen_sUnion _ hS :=
    ⟨by
      rw [preimage_sUnion]
      exact @isOpen_biUnion (UpperSetSigma OmegaOne) _ _ _ _ fun U hUS ↦ (hS U hUS).1,
     fun ⟨U, hUS, hU⟩ ↦ by
      obtain ⟨E, hEc, hF⟩ := (hS U hUS).2 hU
      exact ⟨E, hEc, fun p hp ↦ ⟨U, hUS, hF p hp⟩⟩⟩

instance instNonempty : Nonempty RigidNonCountablyTight := ⟨pt⟩

instance instNontrivial : Nontrivial RigidNonCountablyTight :=
  ⟨⟨pt, fiber ⟨⊥, ⟨⊥, mem_Iic.mpr le_rfl⟩⟩, by simp⟩⟩

theorem fiber_injective : Function.Injective fiber := fun _ _ h ↦ by cases h; rfl

theorem isOpenEmbedding_fiber : IsOpenEmbedding fiber := by
  refine ⟨⟨?_, fiber_injective⟩, ?_⟩
  · refine { eq_induced := ?_ }
    ext U
    constructor
    · intro hUo
      refine ⟨fiber '' U, ⟨?_, fun h ↦ ?_⟩, preimage_image_eq U fiber_injective⟩
      · rwa [preimage_image_eq U fiber_injective]
      · obtain ⟨_, _, h2⟩ := h; cases h2
    · rintro ⟨V, hVo, rfl⟩
      exact hVo.1
  · refine ⟨fun {_ _ _} _ _ ↦ ⟨_, rfl⟩, fun h ↦ ?_⟩
    obtain ⟨_, h2⟩ := h; cases h2

theorem has_smallest_open_iff (x : RigidNonCountablyTight) :
    (∃ U : Set RigidNonCountablyTight, IsOpen U ∧ x ∈ U ∧
        ∀ V : Set RigidNonCountablyTight, IsOpen V → x ∈ V → U ⊆ V) ↔
      x ≠ pt := by
  constructor
  · rintro ⟨U, hUo, hxU, hmin⟩ rfl
    obtain ⟨E, hEc, hF⟩ := hUo.2 hxU
    obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable hEc
    let α' : OmegaOne := Order.succ α
    have hα' : α' ∉ E := fun h ↦ not_lt_of_ge (hα h) (Order.lt_succ α)
    let V : Set RigidNonCountablyTight :=
      {q | ∀ p : UpperSetSigma OmegaOne, q = fiber p → p.idx ≠ α'}
    have hVo : IsOpen V := by
      refine ⟨?_, fun _ ↦ ⟨{α'}, countable_singleton α', fun p hp _ heq ↦ by
        cases heq; exact hp⟩⟩
      have hpre : fiber ⁻¹' V = {p : UpperSetSigma OmegaOne | p.idx = α'}ᶜ := by
        ext p; simp only [ne_eq, preimage_ofPred_eq, fiber.injEq, forall_eq', mem_ofPred_eq,
            mem_compl_iff, V]
      change @IsOpen (UpperSetSigma OmegaOne) _ (fiber ⁻¹' V)
      rw [hpre]
      exact (UpperSetSigma.isClosed_fiber α').isOpen_compl
    have hptV : (pt : RigidNonCountablyTight) ∈ V := fun _ h ↦ by cases h
    have hmem : fiber ⟨α', ⟨α', mem_Iic.mpr le_rfl⟩⟩ ∈ U :=
      hF ⟨α', ⟨α', mem_Iic.mpr le_rfl⟩⟩ hα'
    exact (hmin V hVo hptV hmem) ⟨α', ⟨α', mem_Iic.mpr le_rfl⟩⟩ rfl rfl
  · intro hne
    cases x with
    | pt => exact absurd rfl hne
    | fiber p =>
      let W : Set (UpperSetSigma OmegaOne) := {q | q.idx = p.idx ∧ p.el.val ≤ q.el.val}
      refine ⟨fiber '' W, isOpenEmbedding_fiber.isOpenMap W (UpperSetSigma.isOpen_principal p),
        ⟨p, ⟨rfl, le_rfl⟩, rfl⟩, fun V hVo hpV ↦ ?_⟩
      rintro _ ⟨q, hqW, rfl⟩
      exact (UpperSetSigma.mem_open_iff_le p q).mpr hqW (fiber ⁻¹' V) hVo.1 hpV

instance instRigidSpace : RigidSpace RigidNonCountablyTight := by
  refine ⟨fun e ↦ ?_⟩
  have he_pt : e pt = pt := by
    by_contra hne
    obtain ⟨U, hUo, hmem, hmin⟩ := (has_smallest_open_iff (e pt)).mpr hne
    have h2 : ∃ W : Set RigidNonCountablyTight, IsOpen W ∧ pt ∈ W ∧
        ∀ V, IsOpen V → pt ∈ V → W ⊆ V :=
      ⟨e ⁻¹' U, hUo.preimage e.continuous, hmem, fun V hVo hptV x hx ↦ by
        have hsub := hmin (e.symm ⁻¹' V) (hVo.preimage e.symm.continuous) (by simpa using hptV)
        simpa using hsub hx⟩
    exact (has_smallest_open_iff pt).mp h2 rfl
  have he_fib : ∀ p : UpperSetSigma OmegaOne, ∃ q, e (fiber p) = fiber q := fun p ↦ by
    cases h : e (fiber p) with
    | pt =>
      have : fiber p = pt := e.injective (h.trans he_pt.symm)
      cases this
    | fiber q => exact ⟨q, rfl⟩
  have hes_fib : ∀ q : UpperSetSigma OmegaOne, ∃ p, e.symm (fiber q) = fiber p := fun q ↦ by
    cases h : e.symm (fiber q) with
    | pt =>
      have := congrArg e h
      simp only [Homeomorph.apply_symm_apply, he_pt, reduceCtorEq] at this
    | fiber p => exact ⟨p, rfl⟩
  let f : UpperSetSigma OmegaOne → UpperSetSigma OmegaOne :=
    fun p ↦ Classical.choose (he_fib p)
  let g : UpperSetSigma OmegaOne → UpperSetSigma OmegaOne :=
    fun q ↦ Classical.choose (hes_fib q)
  have hf : ∀ p, fiber (f p) = e (fiber p) := fun p ↦ (Classical.choose_spec (he_fib p)).symm
  have hg : ∀ q, fiber (g q) = e.symm (fiber q) := fun q ↦ (Classical.choose_spec (hes_fib q)).symm
  let e' : UpperSetSigma OmegaOne ≃ₜ UpperSetSigma OmegaOne :=
    { toFun := f
      invFun := g
      left_inv := fun p ↦ fiber_injective (by rw [hg, hf, e.symm_apply_apply])
      right_inv := fun q ↦ fiber_injective (by rw [hf, hg, e.apply_symm_apply])
      continuous_toFun := by
        rw [isOpenEmbedding_fiber.isInducing.continuous_iff]
        have hcomp : fiber ∘ f = e ∘ fiber := funext hf
        rw [hcomp]
        exact e.continuous.comp isOpenEmbedding_fiber.continuous
      continuous_invFun := by
        rw [isOpenEmbedding_fiber.isInducing.continuous_iff]
        have hcomp : fiber ∘ g = e.symm ∘ fiber := funext hg
        rw [hcomp]
        exact e.symm.continuous.comp isOpenEmbedding_fiber.continuous }
  ext x
  cases x with
  | pt => exact he_pt
  | fiber p =>
    have hfp : f p = p := UpperSetSigma.homeo_eq_id e' p
    rw [← hf p, hfp]
    rfl

theorem not_countablyTightSpace : ¬ CountablyTightSpace RigidNonCountablyTight := by
  intro hCT
  let A : Set RigidNonCountablyTight := range fiber
  have hcl : (pt : RigidNonCountablyTight) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hpt
    obtain ⟨E, hEc, hF⟩ := hUo.2 hpt
    obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable hEc
    have hα' : Order.succ α ∉ E := fun h ↦ not_lt_of_ge (hα h) (Order.lt_succ α)
    exact ⟨fiber ⟨Order.succ α, ⟨Order.succ α, mem_Iic.mpr le_rfl⟩⟩, hF _ hα', ⟨_, rfl⟩⟩
  obtain ⟨C, hCA, hCc, hptC⟩ := hCT.out A pt hcl
  let E : Set OmegaOne := (fun x : RigidNonCountablyTight ↦
    match x with | fiber p => p.idx | pt => ⊥) '' C
  have hEc : E.Countable := hCc.image _
  let U : Set RigidNonCountablyTight :=
    {x | ∀ p : UpperSetSigma OmegaOne, x = fiber p → p.idx ∉ E}
  have hUo : IsOpen U := by
    refine ⟨?_, fun _ ↦ ⟨E, hEc, fun p hp _ heq ↦ by cases heq; exact hp⟩⟩
    rintro α β γ h _ p heq
    cases heq
    exact h ⟨α, β⟩ rfl
  have hptU : (pt : RigidNonCountablyTight) ∈ U := fun _ h ↦ by cases h
  obtain ⟨x, hxU, hxC⟩ := mem_closure_iff.mp hptC U hUo hptU
  obtain ⟨p, rfl⟩ := hCA hxC
  exact hxU p rfl ⟨fiber p, hxC, rfl⟩

instance instT0Space : T0Space RigidNonCountablyTight where
  t0 x y hxy := by
    cases x with
    | pt =>
      cases y with
      | pt => rfl
      | fiber p =>
        have hUo : IsOpen (range fiber) := isOpenEmbedding_fiber.isOpen_range
        have hpt : (pt : RigidNonCountablyTight) ∈ range fiber :=
          mem_of_mem_nhds (hxy ▸ hUo.mem_nhds ⟨p, rfl⟩)
        obtain ⟨_, h⟩ := hpt; cases h
    | fiber p =>
      cases y with
      | pt =>
        have hUo : IsOpen (range fiber) := isOpenEmbedding_fiber.isOpen_range
        have hpt : (pt : RigidNonCountablyTight) ∈ range fiber :=
          mem_of_mem_nhds (hxy.symm ▸ hUo.mem_nhds ⟨p, rfl⟩)
        obtain ⟨_, h⟩ := hpt; cases h
      | fiber q =>
        have h1 : Inseparable p q := by
          change 𝓝 p = 𝓝 q
          rw [isOpenEmbedding_fiber.isInducing.nhds_eq_comap,
            isOpenEmbedding_fiber.isInducing.nhds_eq_comap]
          exact congrArg (Filter.comap fiber) hxy
        exact congrArg fiber (UpperSetSigma.instT0Space.t0 h1)

theorem not_alexandrovDiscrete : ¬ AlexandrovDiscrete RigidNonCountablyTight := by
  intro hA
  have hsmall : ∃ U : Set RigidNonCountablyTight, IsOpen U ∧ pt ∈ U ∧
      ∀ V, IsOpen V → pt ∈ V → U ⊆ V := by
    let S : Set (Set RigidNonCountablyTight) := {V | IsOpen V ∧ pt ∈ V}
    exact ⟨⋂₀ S, hA.isOpen_sInter S fun _ h ↦ h.1, fun _ h ↦ h.2,
      fun V hVo hptV ↦ sInter_subset_of_mem ⟨hVo, hptV⟩⟩
  exact (has_smallest_open_iff pt).mp hsmall rfl

end RigidNonCountablyTight

/-! ### 5. Rigid non-coherent space (`~coherent, rigid`) -/

/-- Two-limit-point extension of `UpperSetSigma ℕ`:
`limAll` has neighbourhoods containing all fibers `n ≥ N`, while `limEven` has neighbourhoods
containing all even fibers `2 * n ≥ N`. -/
inductive RigidNonCoherent : Type
  | limAll
  | limEven
  | fiber (p : UpperSetSigma ℕ)

namespace RigidNonCoherent

instance instTopologicalSpace : TopologicalSpace RigidNonCoherent where
  IsOpen U :=
    @IsOpen (UpperSetSigma ℕ) _ (fiber ⁻¹' U) ∧
    (limAll ∈ U → ∃ N : ℕ, ∀ p : UpperSetSigma ℕ, N ≤ p.idx → fiber p ∈ U) ∧
    (limEven ∈ U → ∃ N : ℕ, ∀ p : UpperSetSigma ℕ, N ≤ p.idx → Even p.idx → fiber p ∈ U)
  isOpen_univ := ⟨@isOpen_univ (UpperSetSigma ℕ) _,
    fun _ ↦ ⟨0, fun _ _ ↦ trivial⟩, fun _ ↦ ⟨0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hs ht :=
    ⟨@IsOpen.inter (UpperSetSigma ℕ) _ _ _ hs.1 ht.1,
     fun h ↦ by
      obtain ⟨N₁, hN₁⟩ := hs.2.1 h.1
      obtain ⟨N₂, hN₂⟩ := ht.2.1 h.2
      exact ⟨max N₁ N₂, fun p hp ↦
        ⟨hN₁ p (le_trans (le_max_left _ _) hp), hN₂ p (le_trans (le_max_right _ _) hp)⟩⟩,
     fun h ↦ by
      obtain ⟨N₁, hN₁⟩ := hs.2.2 h.1
      obtain ⟨N₂, hN₂⟩ := ht.2.2 h.2
      exact ⟨max N₁ N₂, fun p hp hev ↦
        ⟨hN₁ p (le_trans (le_max_left _ _) hp) hev, hN₂ p (le_trans (le_max_right _ _) hp) hev⟩⟩⟩
  isOpen_sUnion _ hS :=
    ⟨by
      rw [preimage_sUnion]
      exact @isOpen_biUnion (UpperSetSigma ℕ) _ _ _ _ fun U hUS ↦ (hS U hUS).1,
     fun ⟨U, hUS, hU⟩ ↦ by
      obtain ⟨N, hN⟩ := (hS U hUS).2.1 hU
      exact ⟨N, fun p hp ↦ ⟨U, hUS, hN p hp⟩⟩,
     fun ⟨U, hUS, hU⟩ ↦ by
      obtain ⟨N, hN⟩ := (hS U hUS).2.2 hU
      exact ⟨N, fun p hp hev ↦ ⟨U, hUS, hN p hp hev⟩⟩⟩

instance instNonempty : Nonempty RigidNonCoherent := ⟨limAll⟩

instance instNontrivial : Nontrivial RigidNonCoherent :=
  ⟨⟨limAll, limEven, by simp⟩⟩

theorem fiber_injective : Function.Injective fiber := fun _ _ h ↦ by cases h; rfl

theorem isOpenEmbedding_fiber : IsOpenEmbedding fiber := by
  refine ⟨⟨?_, fiber_injective⟩, ?_⟩
  · refine { eq_induced := ?_ }
    ext U
    constructor
    · intro hUo
      refine ⟨fiber '' U, ⟨?_, fun h ↦ ?_, fun h ↦ ?_⟩, preimage_image_eq U fiber_injective⟩
      · rwa [preimage_image_eq U fiber_injective]
      · obtain ⟨_, _, h2⟩ := h; cases h2
      · obtain ⟨_, _, h2⟩ := h; cases h2
    · rintro ⟨V, hVo, rfl⟩
      exact hVo.1
  · refine ⟨fun {_ _ _} _ _ ↦ ⟨_, rfl⟩, fun h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨_, h2⟩ := h; cases h2
    · obtain ⟨_, h2⟩ := h; cases h2

theorem has_smallest_open_iff (x : RigidNonCoherent) :
    (∃ U : Set RigidNonCoherent, IsOpen U ∧ x ∈ U ∧
        ∀ V : Set RigidNonCoherent, IsOpen V → x ∈ V → U ⊆ V) ↔
      x ≠ limAll ∧ x ≠ limEven := by
  constructor
  · rintro ⟨U, hUo, hxU, hmin⟩
    refine ⟨?_, ?_⟩
    · rintro rfl
      obtain ⟨N, hN⟩ := hUo.2.1 hxU
      let V : Set RigidNonCoherent := {q | ∀ p : UpperSetSigma ℕ, q = fiber p → N + 1 ≤ p.idx}
      have hVo : IsOpen V :=
        ⟨fun {α β γ} h _ p heq ↦ by cases heq; exact h ⟨α, β⟩ rfl,
         fun _ ↦ ⟨N + 1, fun p hp _ heq ↦ by cases heq; exact hp⟩,
         fun _ ↦ ⟨N + 1, fun p hp _ _ heq ↦ by cases heq; exact hp⟩⟩
      let pN : UpperSetSigma ℕ := ⟨N, ⟨N, mem_Iic.mpr le_rfl⟩⟩
      have hmem : fiber pN ∈ U := hN pN le_rfl
      have hle : N + 1 ≤ N := hmin V hVo (fun _ h ↦ by cases h) hmem pN rfl
      omega
    · rintro rfl
      obtain ⟨N, hN⟩ := hUo.2.2 hxU
      let V : Set RigidNonCoherent := {q | ∀ p : UpperSetSigma ℕ, q = fiber p → 2 * N + 2 ≤ p.idx}
      have hVo : IsOpen V :=
        ⟨fun {α β γ} h _ p heq ↦ by cases heq; exact h ⟨α, β⟩ rfl,
         fun _ ↦ ⟨2 * N + 2, fun p hp _ heq ↦ by cases heq; exact hp⟩,
         fun _ ↦ ⟨2 * N + 2, fun p hp _ _ heq ↦ by cases heq; exact hp⟩⟩
      let p2N : UpperSetSigma ℕ := ⟨2 * N, ⟨2 * N, mem_Iic.mpr le_rfl⟩⟩
      have hmem : fiber p2N ∈ U :=
        hN p2N (by change N ≤ 2 * N; omega) ⟨N, by change 2 * N = N + N; omega⟩
      have hle : 2 * N + 2 ≤ 2 * N := hmin V hVo (fun _ h ↦ by cases h) hmem p2N rfl
      omega
  · rintro ⟨h1, h2⟩
    cases x with
    | limAll => exact absurd rfl h1
    | limEven => exact absurd rfl h2
    | fiber p =>
      let W : Set (UpperSetSigma ℕ) := {q | q.idx = p.idx ∧ p.el.val ≤ q.el.val}
      refine ⟨fiber '' W, isOpenEmbedding_fiber.isOpenMap W (UpperSetSigma.isOpen_principal p),
        ⟨p, ⟨rfl, le_rfl⟩, rfl⟩, fun V hVo hpV ↦ ?_⟩
      rintro _ ⟨q, hqW, rfl⟩
      exact (UpperSetSigma.mem_open_iff_le p q).mpr hqW (fiber ⁻¹' V) hVo.1 hpV

instance instRigidSpace : RigidSpace RigidNonCoherent := by
  refine ⟨fun e ↦ ?_⟩
  have hlim_mem : ∀ x : RigidNonCoherent,
      (x = limAll ∨ x = limEven) ↔ (e x = limAll ∨ e x = limEven) := fun x ↦ by
    have hiff : ∀ y, (y = limAll ∨ y = limEven) ↔
        ¬ (∃ U : Set RigidNonCoherent, IsOpen U ∧ y ∈ U ∧
            ∀ V, IsOpen V → y ∈ V → U ⊆ V) := fun y ↦ by
      rw [has_smallest_open_iff]
      tauto
    rw [hiff x, hiff (e x)]
    constructor <;> intro h ⟨U, hUo, hmem, hmin⟩
    · apply h
      exact ⟨e ⁻¹' U, hUo.preimage e.continuous, hmem, fun V hVo hxV z hz ↦ by
        have hsub := hmin (e.symm ⁻¹' V) (hVo.preimage e.symm.continuous) (by simpa using hxV)
        simpa using hsub hz⟩
    · apply h
      exact ⟨e.symm ⁻¹' U, hUo.preimage e.symm.continuous, by simpa using hmem,
        fun V hVo hexV z hz ↦ by
          have hsub := hmin (e ⁻¹' V) (hVo.preimage e.continuous) hexV
          have := hsub hz
          simpa using this⟩
  have he_fib : ∀ p : UpperSetSigma ℕ, ∃ q, e (fiber p) = fiber q := fun p ↦ by
    cases h : e (fiber p) with
    | limAll =>
      rcases (hlim_mem (fiber p)).mpr (Or.inl h) with h' | h' <;> cases h'
    | limEven =>
      rcases (hlim_mem (fiber p)).mpr (Or.inr h) with h' | h' <;> cases h'
    | fiber q => exact ⟨q, rfl⟩
  have hes_fib : ∀ q : UpperSetSigma ℕ, ∃ p, e.symm (fiber q) = fiber p := fun q ↦ by
    cases h : e.symm (fiber q) with
    | limAll =>
      have : e limAll = fiber q := by have := congrArg e h; simpa only [
          Homeomorph.apply_symm_apply] using this.symm
      rcases (hlim_mem limAll).mp (Or.inl rfl) with h' | h' <;> rw [this] at h' <;> cases h'
    | limEven =>
      have : e limEven = fiber q := by have := congrArg e h; simpa only [
          Homeomorph.apply_symm_apply] using this.symm
      rcases (hlim_mem limEven).mp (Or.inr rfl) with h' | h' <;> rw [this] at h' <;> cases h'
    | fiber p => exact ⟨p, rfl⟩
  let f : UpperSetSigma ℕ → UpperSetSigma ℕ := fun p ↦ Classical.choose (he_fib p)
  let g : UpperSetSigma ℕ → UpperSetSigma ℕ := fun q ↦ Classical.choose (hes_fib q)
  have hf : ∀ p, fiber (f p) = e (fiber p) := fun p ↦ (Classical.choose_spec (he_fib p)).symm
  have hg : ∀ q, fiber (g q) = e.symm (fiber q) := fun q ↦ (Classical.choose_spec (hes_fib q)).symm
  let e' : UpperSetSigma ℕ ≃ₜ UpperSetSigma ℕ :=
    { toFun := f
      invFun := g
      left_inv := fun p ↦ fiber_injective (by rw [hg, hf, e.symm_apply_apply])
      right_inv := fun q ↦ fiber_injective (by rw [hf, hg, e.apply_symm_apply])
      continuous_toFun := by
        rw [isOpenEmbedding_fiber.isInducing.continuous_iff]
        have hcomp : fiber ∘ f = e ∘ fiber := funext hf
        rw [hcomp]
        exact e.continuous.comp isOpenEmbedding_fiber.continuous
      continuous_invFun := by
        rw [isOpenEmbedding_fiber.isInducing.continuous_iff]
        have hcomp : fiber ∘ g = e.symm ∘ fiber := funext hg
        rw [hcomp]
        exact e.symm.continuous.comp isOpenEmbedding_fiber.continuous }
  have he_on_fib : ∀ p : UpperSetSigma ℕ, e (fiber p) = fiber p := fun p ↦ by
    have hfp : f p = p := UpperSetSigma.homeo_eq_id e' p
    rw [← hf p, hfp]
  let OddFib : Set RigidNonCoherent := {q | ∃ p : UpperSetSigma ℕ, q = fiber p ∧ Odd p.idx}
  have hlimAll_cl : limAll ∈ closure OddFib := by
    rw [mem_closure_iff]
    intro U hUo hmem
    obtain ⟨N, hN⟩ := hUo.2.1 hmem
    let pOdd : UpperSetSigma ℕ := ⟨2 * N + 1, ⟨2 * N + 1, mem_Iic.mpr le_rfl⟩⟩
    refine ⟨fiber pOdd, hN pOdd (by change N ≤ 2 * N + 1; omega), ⟨pOdd, rfl, ⟨N, rfl⟩⟩⟩
  have hlimEven_ncl : limEven ∉ closure OddFib := by
    rw [mem_closure_iff]
    push Not
    let U : Set RigidNonCoherent :=
      {q | q = limEven ∨ ∃ p : UpperSetSigma ℕ, q = fiber p ∧ Even p.idx}
    refine ⟨U, ⟨?_, fun h ↦ ?_, fun _ ↦ ⟨0, fun p _ hev ↦ Or.inr ⟨p, rfl, hev⟩⟩⟩, Or.inl rfl, ?_⟩
    · rintro α β γ (h | ⟨p, hp, hev⟩) _
      · cases h
      · cases hp
        exact Or.inr ⟨⟨α, γ⟩, rfl, hev⟩
    · rcases h with h | ⟨_, h, _⟩ <;> cases h
    · ext x
      simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
      rintro (rfl | ⟨p, rfl, hev⟩) ⟨q, hq, hodd⟩
      · cases hq
      · cases hq
        exact (Nat.not_even_iff_odd.mpr hodd) hev
  have he_limAll : e limAll = limAll := by
    rcases (hlim_mem limAll).mp (Or.inl rfl) with h | h
    · exact h
    · exfalso
      have hcl : e limAll ∈ closure (e '' OddFib) :=
        image_closure_subset_closure_image e.continuous ⟨limAll, hlimAll_cl, rfl⟩
      have himg : e '' OddFib = OddFib := by
        ext x
        constructor
        · rintro ⟨_, ⟨p, rfl, hodd⟩, rfl⟩
          exact ⟨p, he_on_fib p, hodd⟩
        · rintro ⟨p, rfl, hodd⟩
          exact ⟨fiber p, ⟨p, rfl, hodd⟩, he_on_fib p⟩
      rw [h, himg] at hcl
      exact hlimEven_ncl hcl
  have he_limEven : e limEven = limEven := by
    rcases (hlim_mem limEven).mp (Or.inr rfl) with h | h
    · exact absurd (e.injective (h.trans he_limAll.symm)) (by simp)
    · exact h
  ext x
  cases x with
  | limAll => exact he_limAll
  | limEven => exact he_limEven
  | fiber p => exact he_on_fib p

theorem not_coherentSpace : ¬ CoherentSpace RigidNonCoherent := by
  intro hC
  let K₁ : Set RigidNonCoherent := {q | q ≠ limEven}
  let K₂ : Set RigidNonCoherent :=
    {q | q = limEven ∨ ∃ p : UpperSetSigma ℕ, q = fiber p ∧ Even p.idx}
  have hK₁o : IsOpen K₁ :=
    ⟨(fun {_ _ _} _ _ h ↦ by cases h), fun _ ↦ ⟨0, fun _ _ h ↦ by cases h⟩,
     fun h ↦ absurd rfl h⟩
  have hK₂o : IsOpen K₂ := by
    refine ⟨?_, fun h ↦ ?_, fun _ ↦ ⟨0, fun p _ hev ↦ Or.inr ⟨p, rfl, hev⟩⟩⟩
    · rintro α β γ (h | ⟨p, hp, hev⟩) _
      · cases h
      · cases hp
        exact Or.inr ⟨⟨α, γ⟩, rfl, hev⟩
    · rcases h with h | ⟨_, h, _⟩ <;> cases h
  have hfin_lt : ∀ N : ℕ, {p : UpperSetSigma ℕ | p.idx < N}.Finite := fun N ↦ by
    have hsub : {p : UpperSetSigma ℕ | p.idx < N} ⊆
        ⋃ n ∈ Finset.range N, (fun b : Set.Iic n ↦ (⟨n, b⟩ : UpperSetSigma ℕ)) '' univ := by
      intro p hp
      exact mem_iUnion₂.mpr ⟨p.idx, Finset.mem_range.mpr hp, ⟨p.el, trivial, rfl⟩⟩
    refine ((Finset.finite_toSet _).biUnion fun n _ ↦ ?_).subset hsub
    have : Finite (Set.Iic n) := (Set.finite_Iic n).to_subtype
    exact finite_univ.image _
  have hK₁c : IsCompact K₁ := by
    refine isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (by simp [K₁] : limAll ∈ K₁))
    obtain ⟨N, hN⟩ := (hUo i₀).2.1 hi₀
    have hfin : (fiber '' {p : UpperSetSigma ℕ | p.idx < N}).Finite := (hfin_lt N).image fiber
    have hfin_cov : fiber '' {p : UpperSetSigma ℕ | p.idx < N} ⊆ ⋃ i, U i := by
      rintro _ ⟨p, _, rfl⟩
      exact hcov (by simp [K₁])
    obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hUo hfin_cov
    classical
    refine ⟨insert i₀ t, fun q hqK₁ ↦ ?_⟩
    cases q with
    | limAll => exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    | limEven => exact absurd rfl hqK₁
    | fiber p =>
      by_cases hlt : p.idx < N
      · obtain ⟨i, hit, hi⟩ := mem_iUnion₂.mp (ht ⟨p, hlt, rfl⟩)
        exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hi⟩
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hN p (not_lt.mp hlt)⟩
  have hK₂c : IsCompact K₂ := by
    refine isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (Or.inl rfl : limEven ∈ K₂))
    obtain ⟨N, hN⟩ := (hUo i₀).2.2 hi₀
    have hfin : (fiber '' {p : UpperSetSigma ℕ | p.idx < N ∧ Even p.idx}).Finite := by
      have hsub : {p : UpperSetSigma ℕ | p.idx < N ∧ Even p.idx} ⊆ {p | p.idx < N} :=
        fun _ h ↦ h.1
      exact ((hfin_lt N).subset hsub).image fiber
    have hfin_cov : fiber '' {p : UpperSetSigma ℕ | p.idx < N ∧ Even p.idx} ⊆ ⋃ i, U i := by
      rintro _ ⟨p, ⟨_, hev⟩, rfl⟩
      exact hcov (Or.inr ⟨p, rfl, hev⟩)
    obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hUo hfin_cov
    classical
    refine ⟨insert i₀ t, fun q hqK₂ ↦ ?_⟩
    rcases hqK₂ with rfl | ⟨p, rfl, hev⟩
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    · by_cases hlt : p.idx < N
      · obtain ⟨i, hit, hi⟩ := mem_iUnion₂.mp (ht ⟨p, ⟨hlt, hev⟩, rfl⟩)
        exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hi⟩
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hN p (not_lt.mp hlt) hev⟩
  have hK₁s : IsSaturated K₁ := by
    ext x; simp only [saturation, mem_sInter]
    exact ⟨fun h ↦ h K₁ ⟨hK₁o, Subset.rfl⟩, fun hx _ hU ↦ hU.2 hx⟩
  have hK₂s : IsSaturated K₂ := by
    ext x; simp only [saturation, mem_sInter]
    exact ⟨fun h ↦ h K₂ ⟨hK₂o, Subset.rfl⟩, fun hx _ hU ↦ hU.2 hx⟩
  have hinter : IsCompact (K₁ ∩ K₂) := hC.isCompact_inter K₁ K₂ hK₁c hK₁s hK₂c hK₂s
  let U : ℕ → Set RigidNonCoherent := fun n ↦ fiber '' {p : UpperSetSigma ℕ | p.idx = 2 * n}
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    isOpenEmbedding_fiber.isOpenMap _ (UpperSetSigma.isOpen_fiber (2 * n))
  have hcov : K₁ ∩ K₂ ⊆ ⋃ n : ℕ, U n := by
    rintro q ⟨hq1, rfl | ⟨p, rfl, ⟨n, hn⟩⟩⟩
    · exact absurd rfl hq1
    · exact mem_iUnion.mpr ⟨n, ⟨p, by change p.idx = 2 * n; omega, rfl⟩⟩
  obtain ⟨t, ht⟩ := hinter.elim_finite_subcover U hUo hcov
  let m : ℕ := t.sup id + 1
  let p2m : UpperSetSigma ℕ := ⟨2 * m, ⟨2 * m, mem_Iic.mpr le_rfl⟩⟩
  have hm_mem : fiber p2m ∈ K₁ ∩ K₂ :=
    ⟨by simp [K₁], Or.inr ⟨p2m, rfl, ⟨m, by change 2 * m = m + m; omega⟩⟩⟩
  obtain ⟨n, hnt, ⟨p, hp, heq⟩⟩ := mem_iUnion₂.mp (ht hm_mem)
  cases heq
  have hle : n ≤ t.sup id := Finset.le_sup (f := id) hnt
  have hp' : 2 * m = 2 * n := hp
  omega

instance instT0Space : T0Space RigidNonCoherent where
  t0 x y hxy := by
    cases x with
    | limAll =>
      cases y with
      | limAll => rfl
      | limEven =>
        let U : Set RigidNonCoherent := {q | q ≠ limEven}
        have hUo : IsOpen U :=
          ⟨(fun {_ _ _} _ _ h ↦ by cases h), fun _ ↦ ⟨0, fun _ _ h ↦ by cases h⟩,
           fun h ↦ absurd rfl h⟩
        have hmem : limEven ∈ U := mem_of_mem_nhds (hxy.symm ▸ hUo.mem_nhds (by simp [U]))
        exact absurd rfl hmem
      | fiber p =>
        have hUo : IsOpen (range fiber) := isOpenEmbedding_fiber.isOpen_range
        have hmem : limAll ∈ range fiber := mem_of_mem_nhds (hxy ▸ hUo.mem_nhds ⟨p, rfl⟩)
        obtain ⟨_, h⟩ := hmem; cases h
    | limEven =>
      cases y with
      | limAll =>
        let U : Set RigidNonCoherent := {q | q ≠ limEven}
        have hUo : IsOpen U :=
          ⟨(fun {_ _ _} _ _ h ↦ by cases h), fun _ ↦ ⟨0, fun _ _ h ↦ by cases h⟩,
           fun h ↦ absurd rfl h⟩
        have hmem : limEven ∈ U := mem_of_mem_nhds (hxy ▸ hUo.mem_nhds (by simp [U]))
        exact absurd rfl hmem
      | limEven => rfl
      | fiber p =>
        have hUo : IsOpen (range fiber) := isOpenEmbedding_fiber.isOpen_range
        have hmem : limEven ∈ range fiber := mem_of_mem_nhds (hxy ▸ hUo.mem_nhds ⟨p, rfl⟩)
        obtain ⟨_, h⟩ := hmem; cases h
    | fiber p =>
      cases y with
      | limAll =>
        have hUo : IsOpen (range fiber) := isOpenEmbedding_fiber.isOpen_range
        have hmem : limAll ∈ range fiber := mem_of_mem_nhds (hxy.symm ▸ hUo.mem_nhds ⟨p, rfl⟩)
        obtain ⟨_, h⟩ := hmem; cases h
      | limEven =>
        have hUo : IsOpen (range fiber) := isOpenEmbedding_fiber.isOpen_range
        have hmem : limEven ∈ range fiber := mem_of_mem_nhds (hxy.symm ▸ hUo.mem_nhds ⟨p, rfl⟩)
        obtain ⟨_, h⟩ := hmem; cases h
      | fiber q =>
        have h1 : Inseparable p q := by
          change 𝓝 p = 𝓝 q
          rw [isOpenEmbedding_fiber.isInducing.nhds_eq_comap,
            isOpenEmbedding_fiber.isInducing.nhds_eq_comap]
          exact congrArg (Filter.comap fiber) hxy
        exact congrArg fiber (UpperSetSigma.instT0Space.t0 h1)

end RigidNonCoherent

end TopologyByExample
