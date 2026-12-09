/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.Theorems.PseudocompactCovers

/-!
# TBE-OP-4345: the Stone–Čech compactification of a pseudocompact κ-metrizable space is
κ-metrizable (Chigogidze 1982; proof Kucharski–Turek, arXiv:1612.08838, Theorem 3.5)

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4345

open Set Topology TopologyByExample

/-- Regular closed. -/
def RC {Z : Type*} [TopologicalSpace Z] (C : Set Z) : Prop := C = closure (interior C)

lemma rc_closure_open {Z : Type*} [TopologicalSpace Z] {O : Set Z} (hO : IsOpen O) :
    RC (closure O) := by
  unfold RC
  apply subset_antisymm
  · exact closure_mono (interior_maximal subset_closure hO)
  · exact closure_minimal interior_subset isClosed_closure

lemma rc_closure_sUnion {Z : Type*} [TopologicalSpace Z] {𝒞 : Set (Set Z)}
    (h : ∀ C ∈ 𝒞, RC C) : RC (closure (⋃₀ 𝒞)) := by
  have : closure (⋃₀ 𝒞) = closure (⋃ C ∈ 𝒞, interior C) := by
    apply subset_antisymm
    · apply closure_minimal _ isClosed_closure
      intro x hx
      obtain ⟨C, hC, hxC⟩ := hx
      have h' := h C hC
      unfold RC at h'
      rw [h'] at hxC
      exact closure_mono (subset_biUnion_of_mem (u := fun C => interior C) hC) hxC
    · exact closure_mono
        (iUnion₂_subset fun C hC => interior_subset.trans (subset_sUnion_of_mem hC))
  rw [this]
  exact rc_closure_open (isOpen_biUnion fun _ _ => isOpen_interior)

/-- Pseudocompact Dini lemma. -/
lemma exists_mem_closure_of_antitone {X : Type*} [TopologicalSpace X] [CompletelyRegularSpace X]
    [PseudocompactSpace X] {W : ℕ → Set X} (ho : ∀ n, IsOpen (W n))
    (hne : ∀ n, (W n).Nonempty) (hW : Antitone W) : ∃ z, ∀ n, z ∈ closure (W n) := by
  by_contra h
  push Not at h
  have hlf : LocallyFinite W := by
    intro z
    obtain ⟨N, hN⟩ := h z
    refine ⟨(closure (W N))ᶜ, isClosed_closure.isOpen_compl.mem_nhds hN, ?_⟩
    apply (Set.finite_lt_nat N).subset
    rintro m ⟨y, hy1, hy2⟩
    by_contra hm
    exact hy2 (subset_closure (hW (not_lt.1 hm) hy1))
  have hfin := finite_nonempty_locallyFinite_open hlf ho
  exact Set.infinite_univ (hfin.subset fun n _ => hne n)

section Beta

variable {X : Type} [TopologicalSpace X] [CompletelyRegularSpace X]

lemma isClosed_of_rc {Z : Type*} [TopologicalSpace Z] {F : Set Z} (hF : RC F) : IsClosed F := by
  unfold RC at hF
  rw [hF]; exact isClosed_closure

omit [CompletelyRegularSpace X] in
lemma rc_subset_closure_range {F : Set (StoneCech X)} (hF : RC F) :
    F ⊆ closure (F ∩ range (stoneCechUnit : X → StoneCech X)) := by
  have h1 : interior F ⊆ closure (interior F ∩ range (stoneCechUnit : X → StoneCech X)) :=
    Dense.open_subset_closure_inter denseRange_stoneCechUnit isOpen_interior
  exact (le_of_eq hF).trans ((closure_minimal h1 isClosed_closure).trans
    (closure_mono (inter_subset_inter_left _ interior_subset)))

lemma rc_preimage {F : Set (StoneCech X)} (hF : RC F) :
    RC ((stoneCechUnit : X → StoneCech X) ⁻¹' F) := by
  have hF' := hF
  unfold RC
  apply subset_antisymm
  · intro x hx
    have h1 : (stoneCechUnit : X → StoneCech X) ⁻¹' (interior F) ⊆
        interior ((stoneCechUnit : X → StoneCech X) ⁻¹' F) :=
      interior_maximal (preimage_mono interior_subset)
        (isOpen_interior.preimage continuous_stoneCechUnit)
    apply closure_mono h1
    rw [isInducing_stoneCechUnit.closure_eq_preimage_closure_image, image_preimage_eq_inter_range]
    have h2 : interior F ⊆ closure (interior F ∩ range (stoneCechUnit : X → StoneCech X)) :=
      Dense.open_subset_closure_inter denseRange_stoneCechUnit isOpen_interior
    exact ((le_of_eq hF').trans (closure_minimal h2 isClosed_closure)) hx
  · exact closure_minimal interior_subset ((isClosed_of_rc hF).preimage continuous_stoneCechUnit)

lemma preimage_closure_sUnion {𝒞' : Set (Set (StoneCech X))} (h : ∀ F ∈ 𝒞', RC F) :
    (stoneCechUnit : X → StoneCech X) ⁻¹' closure (⋃₀ 𝒞') =
      closure (⋃₀ (preimage (stoneCechUnit : X → StoneCech X) '' 𝒞')) := by
  conv_rhs => rw [isInducing_stoneCechUnit.closure_eq_preimage_closure_image]
  congr 1
  have : ⋃₀ (preimage (stoneCechUnit : X → StoneCech X) '' 𝒞') =
      (stoneCechUnit : X → StoneCech X) ⁻¹' ⋃₀ 𝒞' := by
    rw [sUnion_image, preimage_sUnion]
  rw [this, image_preimage_eq_inter_range]
  apply subset_antisymm
  · apply closure_minimal _ isClosed_closure
    apply sUnion_subset
    intro F hF
    exact (rc_subset_closure_range (h F hF)).trans
      (closure_mono (inter_subset_inter_left _ (subset_sUnion_of_mem hF)))
  · exact closure_mono inter_subset_left

omit [CompletelyRegularSpace X] in
lemma exists_ext [PseudocompactSpace X] (g : X → ℝ) (hg : Continuous g) (hg0 : ∀ x, 0 ≤ g x) :
    ∃ G : StoneCech X → ℝ, Continuous G ∧ (∀ x, G (stoneCechUnit x) = g x) ∧ ∀ p, 0 ≤ G p := by
  obtain ⟨b, hb⟩ := PseudocompactSpace.bddAbove_range (⟨g, hg⟩ : C(X, ℝ))
  let g' : X → Icc (0 : ℝ) b := fun x => ⟨g x, hg0 x, hb (mem_range_self x)⟩
  have hg' : Continuous g' := hg.subtype_mk _
  refine ⟨fun p => (stoneCechExtend hg' p).val,
    continuous_subtypeVal.comp (continuous_stoneCechExtend hg'), fun x => ?_,
    fun p => (stoneCechExtend hg' p).property.1⟩
  exact congrArg Subtype.val (congrFun (stoneCechExtend_extends hg') x)

end Beta

section KMetric

variable {X : Type} [TopologicalSpace X] [CompletelyRegularSpace X] [PseudocompactSpace X]
  {ρ : X → Set X → ℝ}
  (h0 : ∀ z C, 0 ≤ ρ z C)
  (h1 : ∀ C : Set X, C = closure (interior C) →
        (∀ z, ρ z C = 0 ↔ z ∈ C) ∧ Continuous (fun z => ρ z C))
  (h2 : ∀ C₁ C₂ : Set X, C₁ = closure (interior C₁) → C₂ = closure (interior C₂) →
        C₁ ⊆ C₂ → ∀ z, ρ z C₂ ≤ ρ z C₁)
  (h4 : ∀ 𝒞 : Set (Set X), 𝒞.Nonempty → (∀ C ∈ 𝒞, C = closure (interior C)) →
        (∀ A ∈ 𝒞, ∀ B ∈ 𝒞, A ⊆ B ∨ B ⊆ A) →
        ∀ z, ρ z (closure (⋃₀ 𝒞)) = sInf ((fun C => ρ z C) '' 𝒞))
include h4

omit [CompletelyRegularSpace X] [PseudocompactSpace X] in
lemma seqK4 (C : ℕ → Set X) (hC : ∀ n, RC (C n)) (hmono : Monotone C) (z : X) (ε : ℝ)
    (hε : ∀ n, ε ≤ ρ z (C n)) : ε ≤ ρ z (closure (⋃ n, C n)) := by
  rw [← sUnion_range, h4 (range C) (range_nonempty _) (by rintro _ ⟨n, rfl⟩; exact hC n)
    (by
      rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
      rcases le_total m n with h | h
      · exact Or.inl (hmono h)
      · exact Or.inr (hmono h)) z]
  apply le_csInf ((range_nonempty _).image _)
  rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
  exact hε n

include h0 h1 h2

lemma ccc (𝒜 : Set (Set X)) (hA : ∀ A ∈ 𝒜, IsOpen A ∧ A.Nonempty)
    (hd : 𝒜.PairwiseDisjoint id) : 𝒜.Countable := by
  classical
  by_contra hunc
  let r : Set X → Set X → Prop := WellOrderingRel
  let Cl : Set X → Set X := fun U => closure (⋃₀ {V ∈ 𝒜 | r V U})
  have hClRC : ∀ U, RC (Cl U) := fun U =>
    rc_closure_open (isOpen_sUnion fun V hV => (hA V hV.1).1)
  have hClmono : ∀ U U', (r U U' ∨ U = U') → Cl U ⊆ Cl U' := by
    rintro U U' (h | rfl)
    · apply closure_mono
      apply sUnion_mono
      rintro V ⟨hV, hr⟩
      exact ⟨hV, _root_.trans hr h⟩
    · exact le_rfl
  have hdisj : ∀ U ∈ 𝒜, Disjoint U (Cl U) := by
    intro U hU
    apply Disjoint.closure_right _ (hA U hU).1
    rw [disjoint_sUnion_right]
    rintro V ⟨hV, hr⟩
    exact hd hU hV (fun h => by subst h; exact irrefl _ hr)
  have hpos : ∀ U ∈ 𝒜, ∀ y ∈ U, 0 < ρ y (Cl U) := by
    intro U hU y hy
    refine lt_of_le_of_ne (h0 _ _) (fun h => ?_)
    have := ((h1 _ (hClRC U)).1 y).1 h.symm
    exact Set.disjoint_left.1 (hdisj U hU) hy this
  have hk : ∀ U : 𝒜, ∃ k : ℕ, ∃ y ∈ (U : Set X), 1 / ((k : ℝ) + 1) < ρ y (Cl U) := by
    intro U
    obtain ⟨y, hy⟩ := (hA U U.property).2
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt (hpos U U.property y hy)
    exact ⟨k, y, hy, hk⟩
  choose k y hy hky using hk
  obtain ⟨n0, hS⟩ : ∃ n, {U : 𝒜 | k U = n}.Infinite := by
    by_contra hc
    push Not at hc
    apply hunc
    have hu : (univ : Set 𝒜).Countable := by
      have : (univ : Set 𝒜) = ⋃ n, {U : 𝒜 | k U = n} := by ext; simp
      rw [this]
      exact countable_iUnion fun n => (hc n).countable
    rw [Set.countable_univ_iff, Set.countable_coe_iff] at hu
    exact hu
  let f := hS.natEmbedding
  let a : ℕ → Set X := fun n => ((f n : 𝒜) : Set X)
  have ha_inj : Function.Injective a := fun m n h =>
    f.injective (Subtype.ext (Subtype.ext h))
  obtain ⟨g, hg | hg⟩ := exists_increasing_or_nonincreasing_subseq r a
  swap
  · exfalso
    obtain ⟨n, hn⟩ := WellFounded.not_rel_apply_succ (r := r) (fun n => a (g n))
    have hne : a (g (n + 1)) ≠ a (g n) := fun h => by
      have := g.injective (ha_inj h); omega
    rcases trichotomous_of r (a (g (n + 1))) (a (g n)) with h | h | h
    · exact hn h
    · exact hne h
    · exact hg n (n + 1) (Nat.lt_succ_self n) h
  -- b is strictly increasing, all in the fibre k = n0
  let b : ℕ → 𝒜 := fun n => (f (g n) : 𝒜)
  have hbS : ∀ n, k (b n) = n0 := fun n => (f (g n)).property
  have hbr : ∀ m n, m < n → r (b m : Set X) (b n) := hg
  set ε : ℝ := 1 / ((n0 : ℝ) + 1) with hε_def
  have hε : 0 < ε := by positivity
  have hClb : Monotone (fun n => Cl (b n)) := by
    intro m n hmn
    rcases hmn.lt_or_eq with h | h
    · exact hClmono _ _ (Or.inl (hbr m n h))
    · subst h; exact le_rfl
  let V : ℕ → Set X := fun n => (b n : Set X) ∩ {x | ε < ρ x (Cl (b n))}
  let W : ℕ → Set X := fun n => ⋃ m ≥ n, V m
  have hWo : ∀ n, IsOpen (W n) := fun n =>
    isOpen_iUnion fun m => isOpen_iUnion fun _ => (hA _ (b m).property).1.inter
      (isOpen_lt continuous_const (h1 _ (hClRC _)).2)
  have hWne : ∀ n, (W n).Nonempty := by
    intro n
    refine ⟨y (b n), mem_iUnion₂.2 ⟨n, le_refl n, hy (b n), ?_⟩⟩
    have := hky (b n)
    rw [hbS n] at this
    exact this
  have hWa : Antitone W := by
    intro m n hmn x hx
    simp only [W, mem_iUnion] at hx ⊢
    obtain ⟨i, hi, hx⟩ := hx
    exact ⟨i, hmn.trans hi, hx⟩
  obtain ⟨z, hz⟩ := exists_mem_closure_of_antitone hWo hWne hWa
  have hzε : ∀ n, ε ≤ ρ z (Cl (b n)) := by
    intro n
    have hcl : closure (W n) ⊆ {x | ε ≤ ρ x (Cl (b n))} := by
      apply closure_minimal _ (isClosed_le continuous_const (h1 _ (hClRC _)).2)
      intro x hx
      simp only [W, mem_iUnion] at hx
      obtain ⟨m, hm, hxb, hxV⟩ := hx
      exact hxV.le.trans (h2 _ _ (hClRC _) (hClRC _) (hClb hm) x)
    exact hcl (hz n)
  have hD := seqK4 h4 (fun n => Cl (b n)) (fun n => hClRC _) hClb z ε hzε
  have hDRC : RC (closure (⋃ n, Cl (b n))) := by
    rw [← sUnion_range]; exact rc_closure_sUnion (by rintro _ ⟨n, rfl⟩; exact hClRC _)
  have hzD : z ∈ closure (⋃ n, Cl (b n)) := by
    apply closure_mono _ (hz 0)
    intro x hx
    simp only [W, mem_iUnion] at hx
    obtain ⟨m, _, hxb, _⟩ := hx
    refine mem_iUnion.2 ⟨m + 1, subset_closure ?_⟩
    exact ⟨b m, ⟨(b m).property, hbr m (m + 1) (Nat.lt_succ_self m)⟩, hxb⟩
  have := ((h1 _ hDRC).1 z).2 hzD
  linarith

/-- Uniform approximation along chains of regular closed sets. -/
lemma uniform (𝒞 : Set (Set X)) (hne : 𝒞.Nonempty) (hrc : ∀ C ∈ 𝒞, RC C)
    (hch : ∀ A ∈ 𝒞, ∀ B ∈ 𝒞, A ⊆ B ∨ B ⊆ A) (ε : ℝ) (hε : 0 < ε) :
    ∃ C ∈ 𝒞, ∀ x, ρ x C ≤ ρ x (closure (⋃₀ 𝒞)) + ε := by
  classical
  -- Step a: a countable subfamily with dense union
  let 𝒪 : Set (Set X) := {A | IsOpen A ∧ A.Nonempty ∧ ∃ C ∈ 𝒞, A ⊆ C}
  let S : Set (Set (Set X)) := {𝒜 | 𝒜 ⊆ 𝒪 ∧ 𝒜.PairwiseDisjoint id}
  obtain ⟨𝒜, h𝒜⟩ := zorn_subset S (by
    intro c hcS hc
    refine ⟨⋃₀ c, ⟨sUnion_subset fun t ht => (hcS ht).1, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
    exact (pairwiseDisjoint_sUnion hc.directedOn).2 fun t ht => (hcS ht).2)
  have h𝒜S : 𝒜 ∈ S := h𝒜.prop
  have h𝒜c : 𝒜.Countable := ccc h0 h1 h2 h4 𝒜 (fun A hA => ⟨(h𝒜S.1 hA).1, (h𝒜S.1 hA).2.1⟩)
    h𝒜S.2
  have hcov : ∀ C ∈ 𝒞, C ⊆ closure (⋃₀ 𝒜) := by
    intro C hC
    by_contra hsub
    have hint : ¬ interior C ⊆ closure (⋃₀ 𝒜) := by
      intro h
      apply hsub
      have hC' := hrc C hC
      unfold RC at hC'
      rw [hC']
      exact closure_minimal h isClosed_closure
    obtain ⟨x, hxi, hxc⟩ := not_subset.1 hint
    let A' := interior C ∩ (closure (⋃₀ 𝒜))ᶜ
    have hA'S : insert A' 𝒜 ∈ S := by
      refine ⟨insert_subset ⟨isOpen_interior.inter isClosed_closure.isOpen_compl, ⟨x, hxi, hxc⟩,
        C, hC, inter_subset_left.trans interior_subset⟩ h𝒜S.1, ?_⟩
      refine pairwiseDisjoint_insert.2 ⟨h𝒜S.2, fun A hA _ => ?_⟩
      apply Set.disjoint_left.2
      intro y hy1 hy2
      exact hy1.2 (subset_closure (subset_sUnion_of_mem hA hy2))
    have hA'mem : A' ∈ 𝒜 := h𝒜.2 hA'S (subset_insert _ _) (mem_insert _ _)
    exact hxc (subset_closure (subset_sUnion_of_mem hA'mem ⟨hxi, hxc⟩))
  have hcof : ∀ A : 𝒜, ∃ C ∈ 𝒞, (A : Set X) ⊆ C := fun A => (h𝒜S.1 A.property).2.2
  choose cof hcof𝒞 hcofsub using hcof
  obtain ⟨C₀, hC₀⟩ := hne
  let 𝒞₀ : Set (Set X) := insert C₀ (range cof)
  have h𝒞₀c : 𝒞₀.Countable := by
    have : Countable 𝒜 := h𝒜c.to_subtype
    exact (countable_range cof).insert _
  obtain ⟨c, hc⟩ := h𝒞₀c.exists_eq_range (insert_nonempty _ _)
  have hc𝒞 : ∀ n, c n ∈ 𝒞 := by
    intro n
    have : c n ∈ 𝒞₀ := hc ▸ mem_range_self n
    rcases this with h | ⟨A, hA⟩
    · rw [h]; exact hC₀
    · rw [← hA]; exact hcof𝒞 A
  have hdense : ⋃₀ 𝒞 ⊆ closure (⋃ n, c n) := by
    apply sUnion_subset
    intro C hC
    refine (hcov C hC).trans (closure_mono ?_)
    intro x hx
    obtain ⟨A, hA, hxA⟩ := hx
    have : cof ⟨A, hA⟩ ∈ range c := hc ▸ (mem_insert_of_mem _ (mem_range_self _))
    obtain ⟨n, hn⟩ := this
    exact mem_iUnion.2 ⟨n, hn ▸ hcofsub ⟨A, hA⟩ hxA⟩
  -- Step b: an increasing sequence
  let step : ℕ → Set X → Set X := fun k Ck => Ck ∪ c (k + 1)
  let Cn : ℕ → Set X := fun n => Nat.rec (c 0) step n
  have hC0 : Cn 0 = c 0 := rfl
  have hCs : ∀ k, Cn (k + 1) = step k (Cn k) := fun k => rfl
  have hstep_mem : ∀ k, Cn k ∈ 𝒞 → step k (Cn k) ∈ 𝒞 := by
    intro k hk
    rcases hch _ (hc𝒞 (k + 1)) _ hk with h | h
    · change Cn k ∪ c (k + 1) ∈ 𝒞
      rw [union_eq_left.2 h]; exact hk
    · change Cn k ∪ c (k + 1) ∈ 𝒞
      rw [union_eq_right.2 h]; exact hc𝒞 _
  have hstep_ge : ∀ k, Cn k ∈ 𝒞 → c (k + 1) ⊆ step k (Cn k) ∧ Cn k ⊆ step k (Cn k) :=
    fun k _ => ⟨subset_union_right, subset_union_left⟩
  have hCmem : ∀ n, Cn n ∈ 𝒞 := by
    intro n
    induction n with
    | zero => rw [hC0]; exact hc𝒞 0
    | succ k ih => rw [hCs]; exact hstep_mem k ih
  have hCn : ∀ n, Cn n ∈ 𝒞 ∧ c n ⊆ Cn n ∧ Cn n ⊆ Cn (n + 1) := by
    intro n
    refine ⟨hCmem n, ?_, ?_⟩
    · cases n with
      | zero => rw [hC0]
      | succ k => rw [hCs]; exact (hstep_ge k (hCmem k)).1
    · rw [hCs]; exact (hstep_ge n (hCmem n)).2
  have hmono : Monotone Cn := monotone_nat_of_le_succ fun n => (hCn n).2.2
  set D := closure (⋃₀ 𝒞) with hD_def
  have hDeq : closure (⋃ n, Cn n) = D := by
    apply subset_antisymm
    · exact closure_mono (iUnion_subset fun n => subset_sUnion_of_mem (hCn n).1)
    · apply closure_minimal _ isClosed_closure
      refine hdense.trans (closure_mono (iUnion_mono fun n => (hCn n).2.1))
  have hDRC : RC D := rc_closure_sUnion hrc
  by_contra hcon
  push Not at hcon
  let W : ℕ → Set X := fun n => {x | ρ x D + ε < ρ x (Cn n)}
  have hWo : ∀ n, IsOpen (W n) := fun n =>
    isOpen_lt ((h1 _ hDRC).2.add continuous_const) (h1 _ (hrc _ (hCn n).1)).2
  have hWne : ∀ n, (W n).Nonempty := fun n => hcon (Cn n) (hCn n).1
  have hWa : Antitone W := by
    intro m n hmn x hx
    exact lt_of_lt_of_le hx (h2 _ _ (hrc _ (hCn m).1) (hrc _ (hCn n).1) (hmono hmn) x)
  obtain ⟨z, hz⟩ := exists_mem_closure_of_antitone hWo hWne hWa
  have hzle : ∀ n, ρ z D + ε ≤ ρ z (Cn n) := by
    intro n
    have hcl : closure (W n) ⊆ {x | ρ x D + ε ≤ ρ x (Cn n)} :=
      closure_minimal (fun x hx => show ρ x D + ε ≤ ρ x (Cn n) from le_of_lt hx)
        (isClosed_le ((h1 _ hDRC).2.add continuous_const) (h1 _ (hrc _ (hCn n).1)).2)
    exact hcl (hz n)
  have := seqK4 h4 Cn (fun n => hrc _ (hCn n).1) hmono z _ hzle
  rw [hDeq] at this
  linarith

/-- The κ-metric on `βX`. -/
lemma beta_kappa : ∃ ψ : StoneCech X → Set (StoneCech X) → ℝ,
      (∀ z C, 0 ≤ ψ z C) ∧
      (∀ C : Set (StoneCech X), C = closure (interior C) →
        (∀ z, ψ z C = 0 ↔ z ∈ C) ∧ Continuous (fun z => ψ z C)) ∧
      (∀ C₁ C₂ : Set (StoneCech X), C₁ = closure (interior C₁) → C₂ = closure (interior C₂) →
        C₁ ⊆ C₂ → ∀ z, ψ z C₂ ≤ ψ z C₁) ∧
      ∀ 𝒞 : Set (Set (StoneCech X)), 𝒞.Nonempty → (∀ C ∈ 𝒞, C = closure (interior C)) →
        (∀ A ∈ 𝒞, ∀ B ∈ 𝒞, A ⊆ B ∨ B ⊆ A) →
        ∀ z, ψ z (closure (⋃₀ 𝒞)) = sInf ((fun C => ψ z C) '' 𝒞) := by
  have hext : ∀ F : Set (StoneCech X), RC F → ∃ G : StoneCech X → ℝ, Continuous G ∧
      (∀ x, G (stoneCechUnit x) = ρ x (stoneCechUnit ⁻¹' F)) ∧ ∀ p, 0 ≤ G p :=
    fun F hF => exists_ext _ (h1 _ (rc_preimage hF)).2 (fun x => h0 _ _)
  choose G hGc hGe hG0 using hext
  let ψ : StoneCech X → Set (StoneCech X) → ℝ := fun p F =>
    @dite _ (RC F) (Classical.propDecidable _) (fun h => G F h p) (fun _ => 0)
  have hψ : ∀ F (h : RC F) p, ψ p F = G F h p := fun F h p => by
    simp only [ψ]; rw [dite_eq_left]
  have hψ0 : ∀ p F, 0 ≤ ψ p F := by
    intro p F
    by_cases h : RC F
    · rw [hψ F h]; exact hG0 _ _ _
    · simp only [ψ]; rw [dite_eq_right]; exact h
  have dense_le : ∀ f g : StoneCech X → ℝ, Continuous f → Continuous g →
      (∀ x, f (stoneCechUnit x) ≤ g (stoneCechUnit x)) → ∀ p, f p ≤ g p := by
    intro f g hf hg h p
    have : closure (range (stoneCechUnit : X → StoneCech X)) ⊆ {q | f q ≤ g q} :=
      closure_minimal (by rintro _ ⟨x, rfl⟩; exact h x) (isClosed_le hf hg)
    rw [(denseRange_stoneCechUnit (α := X)).closure_range] at this
    exact this (mem_univ p)
  have hK2 : ∀ C₁ C₂ : Set (StoneCech X), RC C₁ → RC C₂ → C₁ ⊆ C₂ →
      ∀ z, ψ z C₂ ≤ ψ z C₁ := by
    intro C₁ C₂ h₁ h₂ hsub z
    rw [hψ C₂ h₂, hψ C₁ h₁]
    apply dense_le _ _ (hGc _ _) (hGc _ _)
    intro x
    rw [hGe, hGe]
    exact h2 _ _ (rc_preimage h₁) (rc_preimage h₂) (preimage_mono hsub) x
  refine ⟨ψ, hψ0, ?_, hK2, ?_⟩
  · intro C hC
    have hcont : Continuous (fun z => ψ z C) := by
      have : (fun z => ψ z C) = G C hC := funext fun z => hψ C hC z
      rw [this]; exact hGc _ _
    refine ⟨fun p => ?_, hcont⟩
    rw [hψ C hC p]
    constructor
    · intro hp0
      by_contra hpC
      obtain ⟨u, hu, hup, huC⟩ :=
        CompletelyRegularSpace.completely_regular p C (isClosed_of_rc hC) hpC
      let φ : StoneCech X → ℝ := fun q => G C hC q + (u q : ℝ)
      have hφc : Continuous φ := (hGc _ _).add (continuous_subtypeVal.comp hu)
      have hφp : φ p = 0 := by simp [φ, hp0, hup]
      have hφpos : ∀ x, 0 < φ (stoneCechUnit x) := by
        intro x
        by_cases hx : stoneCechUnit x ∈ C
        · have h1' : (u (stoneCechUnit x) : ℝ) = 1 := by
            have := huC hx
            simp [this]
          simp only [φ]
          rw [h1']
          linarith [hG0 C hC (stoneCechUnit x)]
        · have hρ : 0 < ρ x (stoneCechUnit ⁻¹' C) :=
            lt_of_le_of_ne (h0 _ _)
              (fun h => hx (((h1 _ (rc_preimage hC)).1 x).1 h.symm))
          have hG := hGe C hC x
          simp only [φ]
          linarith [(u (stoneCechUnit x)).property.1]
      let k : C(X, ℝ) := ⟨fun x => 1 / φ (stoneCechUnit x),
        continuous_const.div (hφc.comp continuous_stoneCechUnit) (fun x => (hφpos x).ne')⟩
      obtain ⟨M, hM⟩ := PseudocompactSpace.bddAbove_range k
      have hM' : 0 < max M 1 := lt_of_lt_of_le one_pos (le_max_right _ _)
      obtain ⟨x, hx⟩ := denseRange_stoneCechUnit.exists_mem_open
        (isOpen_lt hφc continuous_const) ⟨p, show φ p < 1 / max M 1 by rw [hφp]; positivity⟩
      have hkx : k x ≤ M := hM (mem_range_self x)
      have hxpos := hφpos x
      have hx' : φ (stoneCechUnit x) < 1 / max M 1 := hx
      have hlt : max M 1 < 1 / φ (stoneCechUnit x) := by
        rw [lt_div_iff₀ hxpos]
        rw [lt_div_iff₀ hM'] at hx'
        linarith [mul_comm (φ (stoneCechUnit x)) (max M 1)]
      have hkx' : k x = 1 / φ (stoneCechUnit x) := rfl
      linarith [le_max_left M 1]
    · intro hp
      have hcl : closure (C ∩ range (stoneCechUnit : X → StoneCech X)) ⊆ {q | G C hC q = 0} :=
        closure_minimal (by
          rintro _ ⟨hq, x, rfl⟩
          change G C hC (stoneCechUnit x) = 0
          exact (hGe C hC x).trans (((h1 _ (rc_preimage hC)).1 x).2 hq))
        (isClosed_eq (hGc _ _) continuous_const)
      exact hcl (rc_subset_closure_range hC hp)
  · intro 𝒞' hne hrc hch p
    have hD'RC : RC (closure (⋃₀ 𝒞')) := rc_closure_sUnion hrc
    have hbdd : BddBelow ((fun C => ψ p C) '' 𝒞') := ⟨0, by
      rintro _ ⟨F, _, rfl⟩; exact hψ0 _ _⟩
    apply le_antisymm
    · apply le_csInf (hne.image _)
      rintro _ ⟨F, hF, rfl⟩
      exact hK2 _ _ (hrc F hF) hD'RC ((subset_sUnion_of_mem hF).trans subset_closure) p
    · apply le_of_forall_pos_le_add
      intro ε hε
      obtain ⟨C, ⟨F, hF, rfl⟩, hCle⟩ := uniform h0 h1 h2 h4
        (preimage (stoneCechUnit : X → StoneCech X) '' 𝒞') (hne.image _)
        (by rintro _ ⟨F, hF, rfl⟩; exact rc_preimage (hrc F hF))
        (by
          rintro _ ⟨A, hA, rfl⟩ _ ⟨B, hB, rfl⟩
          rcases hch A hA B hB with h | h
          · exact Or.inl (preimage_mono h)
          · exact Or.inr (preimage_mono h)) ε hε
      rw [← preimage_closure_sUnion hrc] at hCle
      have hle : G F (hrc F hF) p ≤ G _ hD'RC p + ε :=
        dense_le _ (fun q => G _ hD'RC q + ε) (hGc _ _) ((hGc _ _).add continuous_const)
          (fun x => by
            show G F (hrc F hF) (stoneCechUnit x) ≤ G _ hD'RC (stoneCechUnit x) + ε
            have e1 := hGe F (hrc F hF) x
            have e2 := hGe _ hD'RC x
            linarith [hCle x]) p
      calc sInf ((fun C => ψ p C) '' 𝒞') ≤ ψ p F := csInf_le hbdd ⟨F, hF, rfl⟩
        _ = G F (hrc F hF) p := hψ F _ p
        _ ≤ G _ hD'RC p + ε := hle
        _ = ψ p (closure (⋃₀ 𝒞')) + ε := by rw [hψ _ hD'RC p]

end KMetric

open TopologyByExample.OpenProblems.PearlTopologyProceedings1 in
/-- Verified resolution of TBE-OP-4345. -/
public theorem disproved : ¬ PearlP23PseudocompactKappaMetricNonKappaBeta := by
  intro h
  obtain ⟨X, tX, hT, hP, ⟨ρ, h0, h1, h2, h4⟩, hn⟩ := h
  have := hP
  exact hn (beta_kappa h0 h1 h2 h4)

end TopologyByExample.OpenProblems.Solutions.TbeOp4345
