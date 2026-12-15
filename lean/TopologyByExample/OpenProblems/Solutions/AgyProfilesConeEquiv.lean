/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov

This file was written by Antigravity (Google's Gemini 4 Neon) working under
the direction of Evgenii Pavlov.
-/
import TopologyByExample.OpenProblems.CompactProfiles

/-!
# Cone equivalence between disconnected and connected sequentially compact countably tight
compacta (`TBE-OP-5809` ↔ `TBE-OP-5808`)

This module proves in ZFC that the existence of a connected non-ccc compact Hausdorff space of
cardinality `> 𝔠`, weight `≤ 𝔠`, countable tightness, sequential compactness, and failure of
complete normality (`TBE-OP-5809`) is equivalent to the existence of a disconnected,
non-zero-dimensional such space (`TBE-OP-5808`):

1. **Connected → disconnected (`X ↦ X ⊕ Unit`)**: adjoining an isolated point preserves
   compactness, Hausdorffness, cardinality `> 𝔠`, weight `≤ 𝔠`, failure of ccc, countable
   tightness, sequential compactness, and failure of complete normality; since `X` is connected
   and nontrivial (`#X > 𝔠`), `X ⊕ Unit` is neither connected nor zero-dimensional.
2. **Disconnected → connected (`X ↦ Cone X := (X × I) / (X × {0})`)**: collapsing the base
   `X × {0}` to a single apex produces a compact Hausdorff path-connected space containing a
   closed copy `X × {1}` of `X` (preserving `# > 𝔠`, `¬ccc`, and `¬CompletelyNormalSpace`).
   By compactness of `X`, the open slices `X × [0, 1/(n+1))` form a countable neighbourhood
   basis at the apex, yielding both `WeightAtMostContinuum (Cone X)` and countable tightness
   at the apex; away from the apex, countable tightness follows from the product theorem for
   a countably tight space and a first-countable space (`I`). Sequential compactness transfers
   from `X × I` through the continuous quotient surjection.
-/

open Filter Set Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesConeEquiv

open TopologyByExample
open TopologyByExample.OpenProblems.CompactProfiles

/-! ## General helper lemmas -/

section Helpers

/-- Product of a countably tight space and a first-countable space has countable tightness. -/
theorem countablyTightSpace_prod_of_firstCountable {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y]
    [CountablyTightSpace X] [FirstCountableTopology Y] :
    CountablyTightSpace (X × Y) := by
  refine ⟨fun A ⟨x, y⟩ hxy ↦ ?_⟩
  obtain ⟨V, hV⟩ := exists_antitone_basis (𝓝 y)
  have hxcl : ∀ n : ℕ, x ∈ closure {x' : X | ∃ y' ∈ V n, (x', y') ∈ A} := by
    intro n
    rw [mem_closure_iff]
    intro U hUo hxU
    have hnhds : U ×ˢ V n ∈ 𝓝 (x, y) :=
      prod_mem_nhds (hUo.mem_nhds hxU) (hV.mem n)
    obtain ⟨⟨x', y'⟩, ⟨hx'U, hy'V⟩, hmemA⟩ := mem_closure_iff_nhds.mp hxy _ hnhds
    exact ⟨x', hx'U, y', hy'V, hmemA⟩
  choose C hCsub hCcnt hxC using fun n : ℕ ↦
    CountablyTightSpace.out {x' : X | ∃ y' ∈ V n, (x', y') ∈ A} x (hxcl n)
  let pick : ∀ (n : ℕ) (x' : C n), Y := fun n x' ↦ (hCsub n x'.prop).choose
  have hpick_mem : ∀ (n : ℕ) (x' : C n), pick n x' ∈ V n ∧ (x'.val, pick n x') ∈ A :=
    fun n x' ↦ (hCsub n x'.prop).choose_spec
  let D : Set (X × Y) := ⋃ n : ℕ, (fun x' : C n ↦ (x'.val, pick n x')) '' univ
  refine ⟨D, ?_, ?_, ?_⟩
  · rintro _ ⟨_, ⟨n, rfl⟩, x', -, rfl⟩
    exact (hpick_mem n x').2
  · refine countable_iUnion fun n ↦ ?_
    have : Countable (C n) := (hCcnt n).to_subtype
    exact countable_univ.image _
  · rw [mem_closure_iff_nhds]
    intro W hW
    obtain ⟨U, hU, G, hG, hUG⟩ := mem_nhds_prod_iff.mp hW
    obtain ⟨U₀, hU₀U, hU₀o, hxU₀⟩ := mem_nhds_iff.mp hU
    obtain ⟨n, hVnG⟩ := hV.mem_iff.mp hG
    obtain ⟨x', hx'U₀, hx'C⟩ := mem_closure_iff.mp (hxC n) U₀ hU₀o hxU₀
    refine ⟨(x', pick n ⟨x', hx'C⟩), ?_, ?_⟩
    · exact hUG ⟨hU₀U hx'U₀, hVnG (hpick_mem n ⟨x', hx'C⟩).1⟩
    · exact mem_iUnion.mpr ⟨n, ⟨x', hx'C⟩, trivial, rfl⟩

/-- Product of two sequentially compact spaces is sequentially compact. -/
theorem seqCompactSpace_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SeqCompactSpace X] [SeqCompactSpace Y] : SeqCompactSpace (X × Y) := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨a, -, φ, hφ, hlim₁⟩ := isSeqCompact_univ (x := fun n ↦ (u n).1)
    (fun _ ↦ trivial)
  obtain ⟨b, -, ψ, hψ, hlim₂⟩ := isSeqCompact_univ (x := fun n ↦ (u (φ n)).2)
    (fun _ ↦ trivial)
  refine ⟨(a, b), trivial, φ ∘ ψ, hφ.comp hψ, ?_⟩
  rw [nhds_prod_eq, tendsto_prod_iff']
  exact ⟨hlim₁.comp hψ.tendsto_atTop, hlim₂⟩

/-- Every continuous surjective image of a sequentially compact space is sequentially compact. -/
theorem seqCompactSpace_of_surjective {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SeqCompactSpace X] {f : X → Y} (hf : Continuous f) (hsurj : Function.Surjective f) :
    SeqCompactSpace Y := by
  refine ⟨fun u _ ↦ ?_⟩
  choose g hg using fun n ↦ hsurj (u n)
  obtain ⟨a, -, φ, hφ, hlim⟩ := isSeqCompact_univ (x := g) (fun _ ↦ trivial)
  refine ⟨f a, trivial, φ, hφ, ?_⟩
  have hcomp : (u ∘ φ) = f ∘ (g ∘ φ) := by
    funext n
    exact (hg (φ n)).symm
  rw [hcomp]
  exact (hf.tendsto a).comp hlim

/-- Complete normality passes backwards along topological embeddings. -/
theorem completelyNormalSpace_of_isEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [CompletelyNormalSpace Y] {f : X → Y} (hf : IsEmbedding f) :
    CompletelyNormalSpace X := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  have h1 : Disjoint (closure (f '' A)) (f '' B) := by
    rw [Set.disjoint_left]
    rintro _ hyA ⟨b, hbB, rfl⟩
    have hbcl : b ∈ closure A := by
      rw [hf.isInducing.closure_eq_preimage_closure_image]
      exact hyA
    exact Set.disjoint_left.mp hAB hbcl hbB
  have h2 : Disjoint (f '' A) (closure (f '' B)) := by
    rw [Set.disjoint_left]
    rintro _ ⟨a, haA, rfl⟩ hyB
    have hacl : a ∈ closure B := by
      rw [hf.isInducing.closure_eq_preimage_closure_image]
      exact hyB
    exact Set.disjoint_left.mp hBA haA hacl
  have hdisj := CompletelyNormalSpace.completely_normal h1 h2
  rw [Filter.disjoint_iff] at hdisj ⊢
  rcases hdisj with ⟨U, hU, V, hV, hUV⟩
  obtain ⟨U₀, hU₀o, hAU₀, hU₀U⟩ := mem_nhdsSet_iff_exists.mp hU
  obtain ⟨V₀, hV₀o, hBV₀, hV₀V⟩ := mem_nhdsSet_iff_exists.mp hV
  refine ⟨f ⁻¹' U₀, (hU₀o.preimage hf.continuous).mem_nhdsSet.mpr (image_subset_iff.mp hAU₀),
    f ⁻¹' V₀, (hV₀o.preimage hf.continuous).mem_nhdsSet.mpr (image_subset_iff.mp hBV₀), ?_⟩
  rw [Set.disjoint_left]
  intro x hxU hxV
  exact Set.disjoint_left.mp hUV (hU₀U hxU) (hV₀V hxV)

end Helpers

/-! ## The topological cone `Cone X := (X × I) / (X × {0})` -/

section Cone

/-- Equivalence relation on `X × I` collapsing `X × {0}` to a single apex. -/
def coneSetoid (X : Type*) : Setoid (X × I) where
  r p q := p = q ∨ (p.2 = 0 ∧ q.2 = 0)
  iseqv := ⟨fun _ ↦ Or.inl rfl,
    fun {p q} h ↦ h.elim (fun he ↦ Or.inl he.symm) (fun ⟨h1, h2⟩ ↦ Or.inr ⟨h2, h1⟩),
    fun {p q r} h1 h2 ↦ by
      rcases h1 with rfl | ⟨hp, hq⟩
      · exact h2
      · rcases h2 with rfl | ⟨_, hr⟩
        · exact Or.inr ⟨hp, hq⟩
        · exact Or.inr ⟨hp, hr⟩⟩

/-- The topological cone over `X`, collapsing `X × {0}` to a single point. -/
def Cone (X : Type*) : Type _ := Quotient (coneSetoid X)

instance instTopCone (X : Type*) [TopologicalSpace X] : TopologicalSpace (Cone X) :=
  inferInstanceAs (TopologicalSpace (Quotient (coneSetoid X)))

/-- The quotient projection `X × I → Cone X`. -/
def coneMk {X : Type*} (p : X × I) : Cone X := Quotient.mk (coneSetoid X) p

/-- The apex of `Cone X`, defined whenever `X` is nonempty. -/
noncomputable def coneApex {X : Type*} [Nonempty X] : Cone X := coneMk (Classical.arbitrary X, 0)

variable {X : Type*}

lemma surjective_coneMk : Function.Surjective (coneMk (X := X)) := Quotient.mk_surjective

lemma coneMk_zero_eq [Nonempty X] (x : X) : coneMk (x, 0) = coneApex :=
  Quotient.sound (Or.inr ⟨rfl, rfl⟩)

lemma coneMk_eq_iff {p q : X × I} :
    coneMk p = coneMk q ↔ p = q ∨ (p.2 = 0 ∧ q.2 = 0) :=
  Quotient.eq (r := coneSetoid X)

/-- For `ε > 0`, the open collar `{t : I | (t : ℝ) < ε}` gives an open neighbourhood of the apex. -/
def coneCollar (ε : ℝ) : Set (Cone X) :=
  coneMk '' (univ ×ˢ {t : I | (t : ℝ) < ε})

lemma preimage_coneCollar {ε : ℝ} (hε : 0 < ε) :
    coneMk ⁻¹' (coneCollar (X := X) ε) = univ ×ˢ {t : I | (t : ℝ) < ε} := by
  ext ⟨x, t⟩
  constructor
  · rintro ⟨⟨x', t'⟩, ⟨-, ht'⟩, hEq⟩
    rcases coneMk_eq_iff.mp hEq with h | ⟨_, ht0⟩
    · cases h
      exact ⟨trivial, ht'⟩
    · refine ⟨trivial, ?_⟩
      change (t : ℝ) < ε
      have htv : (t : ℝ) = 0 := congrArg Subtype.val ht0
      rw [htv]
      exact hε
  · intro h
    exact ⟨(x, t), h, rfl⟩

lemma apex_mem_coneCollar [Nonempty X] {ε : ℝ} (hε : 0 < ε) :
    coneApex ∈ coneCollar (X := X) ε :=
  ⟨(Classical.arbitrary X, 0), ⟨trivial, hε⟩, rfl⟩

variable [TopologicalSpace X]

lemma continuous_coneMk : Continuous (coneMk (X := X)) := continuous_quot_mk

/-- Any open subset of `X × I` disjoint from `X × {0}` is saturated and descends to an open
subset of `Cone X`. -/
lemma isOpen_image_coneMk_of_disjoint_base {S : Set (X × I)} (hSo : IsOpen S)
    (hdisj : ∀ p ∈ S, p.2 ≠ 0) : IsOpen (coneMk '' S) := by
  have hpre : coneMk ⁻¹' (coneMk '' S) = S := by
    ext p
    constructor
    · rintro ⟨q, hqS, hqp⟩
      rcases coneMk_eq_iff.mp hqp with rfl | ⟨hq0, _⟩
      · exact hqS
      · exact absurd hq0 (hdisj q hqS)
    · intro hpS
      exact ⟨p, hpS, rfl⟩
  change IsOpen (coneMk ⁻¹' (coneMk '' S))
  rw [hpre]
  exact hSo

lemma isOpen_coneCollar {ε : ℝ} (hε : 0 < ε) : IsOpen (coneCollar (X := X) ε) := by
  change IsOpen (coneMk (X := X) ⁻¹' coneCollar (X := X) ε)
  rw [preimage_coneCollar hε]
  exact (isOpen_univ (X := X)).prod ((isOpen_Iio (a := ε)).preimage continuous_subtypeVal)

/-- Tube lemma at the apex: when `X` is compact, every open neighbourhood of `coneApex` contains
`coneCollar (1 / (n + 1))` for some `n : ℕ`. -/
lemma exists_coneCollar_subset [CompactSpace X] [Nonempty X] {U : Set (Cone X)}
    (hUo : IsOpen U) (hap : coneApex ∈ U) :
    ∃ n : ℕ, coneCollar (X := X) (1 / ((n : ℝ) + 1)) ⊆ U := by
  have hWo : IsOpen (coneMk ⁻¹' U) := hUo.preimage continuous_coneMk
  have hpoint : ∀ x : X, ∃ (G : Set X) (ε : ℝ), IsOpen G ∧ x ∈ G ∧ 0 < ε ∧
      G ×ˢ {t : I | (t : ℝ) < ε} ⊆ coneMk ⁻¹' U := by
    intro x
    have hx0 : (x, (0 : I)) ∈ coneMk ⁻¹' U := by
      change coneMk (x, 0) ∈ U
      rw [coneMk_zero_eq]
      exact hap
    obtain ⟨G, H, hGo, hHo, hxG, h0H, hGH⟩ := isOpen_prod_iff.mp hWo x 0 hx0
    have hHnhds : H ∈ 𝓝 (0 : I) := hHo.mem_nhds h0H
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hHnhds
    refine ⟨G, ε, hGo, hxG, hε, ?_⟩
    rintro ⟨x', t⟩ ⟨hx'G, htε⟩
    refine hGH ⟨hx'G, hball ?_⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, show ((0 : I) : ℝ) = 0 from rfl,
      sub_zero, abs_of_nonneg t.prop.1]
    exact htε
  choose G ε hGo hxG hε hsub using hpoint
  obtain ⟨F, hFcov⟩ := isCompact_univ.elim_finite_subcover G hGo
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hxG x⟩)
  let δ : ℝ := F.inf' (by
    by_contra h
    rw [Finset.not_nonempty_iff_eq_empty] at h
    have hx := hFcov (mem_univ (Classical.arbitrary X))
    simp [h] at hx) ε
  have hδ : 0 < δ := (Finset.lt_inf'_iff _).mpr fun x _ ↦ hε x
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  refine ⟨n, ?_⟩
  rintro _ ⟨⟨x, t⟩, ⟨-, ht⟩, rfl⟩
  obtain ⟨y, hyF, hxy⟩ := mem_iUnion₂.mp (hFcov (mem_univ x))
  have hδy : δ ≤ ε y := Finset.inf'_le ε hyF
  have ht' : (t : ℝ) < 1 / ((n : ℝ) + 1) := ht
  exact hsub y ⟨hxy, lt_of_lt_of_le (lt_trans ht' hn) hδy⟩

lemma compactSpace_cone [CompactSpace X] : CompactSpace (Cone X) := by
  constructor
  rw [← surjective_coneMk.range_eq]
  exact isCompact_range continuous_coneMk

lemma t2Space_cone [T2Space X] : T2Space (Cone X) := by
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨⟨x₁, t₁⟩, rfl⟩ := surjective_coneMk a
  obtain ⟨⟨x₂, t₂⟩, rfl⟩ := surjective_coneMk b
  by_cases ht₁ : t₁ = 0
  · subst ht₁
    have ht₂ : t₂ ≠ 0 := fun h ↦ hab (coneMk_eq_iff.mpr (Or.inr ⟨rfl, h⟩))
    have ht₂pos : (0 : ℝ) < (t₂ : ℝ) := lt_of_le_of_ne t₂.prop.1 (Ne.symm (by
      intro h; exact ht₂ (Subtype.ext h)))
    let ε : ℝ := (t₂ : ℝ) / 2
    have hε : 0 < ε := half_pos ht₂pos
    refine ⟨coneCollar ε, coneMk '' (univ ×ˢ {t : I | ε < (t : ℝ)}),
      isOpen_coneCollar hε, isOpen_image_coneMk_of_disjoint_base
        (isOpen_univ.prod ((isOpen_Ioi (a := ε)).preimage continuous_subtypeVal))
        (fun p hp h0 ↦ by
          have hpv : (p.2 : ℝ) = 0 := congrArg Subtype.val h0
          have : ε < (p.2 : ℝ) := hp.2
          linarith),
      ⟨(x₁, 0), ⟨trivial, hε⟩, rfl⟩, ⟨(x₂, t₂), ⟨trivial, by dsimp [ε]; linarith⟩, rfl⟩, ?_⟩
    rw [Set.disjoint_left]
    rintro z ⟨⟨a₁, s₁⟩, ⟨-, hs₁⟩, rfl⟩ ⟨⟨a₂, s₂⟩, ⟨-, hs₂⟩, hEq⟩
    rcases coneMk_eq_iff.mp hEq with h | ⟨hs₂0, _⟩
    · cases h
      have h1 : (s₁ : ℝ) < ε := hs₁
      have h2 : ε < (s₁ : ℝ) := hs₂
      linarith
    · have hs₂v : (s₂ : ℝ) = 0 := congrArg Subtype.val hs₂0
      have h2 : ε < (s₂ : ℝ) := hs₂
      linarith
  · by_cases ht₂ : t₂ = 0
    · subst ht₂
      have ht₁pos : (0 : ℝ) < (t₁ : ℝ) := lt_of_le_of_ne t₁.prop.1 (Ne.symm (by
        intro h; exact ht₁ (Subtype.ext h)))
      let ε : ℝ := (t₁ : ℝ) / 2
      have hε : 0 < ε := half_pos ht₁pos
      refine ⟨coneMk '' (univ ×ˢ {t : I | ε < (t : ℝ)}), coneCollar ε,
        isOpen_image_coneMk_of_disjoint_base
          (isOpen_univ.prod ((isOpen_Ioi (a := ε)).preimage continuous_subtypeVal))
          (fun p hp h0 ↦ by
            have hpv : (p.2 : ℝ) = 0 := congrArg Subtype.val h0
            have : ε < (p.2 : ℝ) := hp.2
            linarith),
        isOpen_coneCollar hε,
        ⟨(x₁, t₁), ⟨trivial, by dsimp [ε]; linarith⟩, rfl⟩, ⟨(x₂, 0), ⟨trivial, hε⟩, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro z ⟨⟨a₁, s₁⟩, ⟨-, hs₁⟩, rfl⟩ ⟨⟨a₂, s₂⟩, ⟨-, hs₂⟩, hEq⟩
      rcases coneMk_eq_iff.mp hEq with h | ⟨_, hs₁0⟩
      · cases h
        have h1 : ε < (s₁ : ℝ) := hs₁
        have h2 : (s₁ : ℝ) < ε := hs₂
        linarith
      · have hs₁v : (s₁ : ℝ) = 0 := congrArg Subtype.val hs₁0
        have h1 : ε < (s₁ : ℝ) := hs₁
        linarith
    · have hne : (x₁, t₁) ≠ (x₂, t₂) := fun h ↦ hab (congrArg coneMk h)
      obtain ⟨U, V, hUo, hVo, h1U, h2V, hUV⟩ := t2_separation hne
      let U' := U ∩ (univ ×ˢ ({(0 : I)}ᶜ : Set I))
      let V' := V ∩ (univ ×ˢ ({(0 : I)}ᶜ : Set I))
      have hU'o : IsOpen U' := hUo.inter (isOpen_univ.prod isClosed_singleton.isOpen_compl)
      have hV'o : IsOpen V' := hVo.inter (isOpen_univ.prod isClosed_singleton.isOpen_compl)
      refine ⟨coneMk '' U', coneMk '' V',
        isOpen_image_coneMk_of_disjoint_base hU'o (fun _ hp ↦ hp.2.2),
        isOpen_image_coneMk_of_disjoint_base hV'o (fun _ hp ↦ hp.2.2),
        ⟨(x₁, t₁), ⟨h1U, trivial, ht₁⟩, rfl⟩, ⟨(x₂, t₂), ⟨h2V, trivial, ht₂⟩, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro z ⟨p, hpU', rfl⟩ ⟨q, hqV', hEq⟩
      rcases coneMk_eq_iff.mp hEq with rfl | ⟨hq0, _⟩
      · exact Set.disjoint_left.mp hUV hpU'.1 hqV'.1
      · exact hqV'.2.2 hq0

lemma preconnectedSpace_cone [Nonempty X] : PreconnectedSpace (Cone X) := by
  have hjoin : ∀ z : Cone X, Joined coneApex z := fun z ↦ by
    obtain ⟨⟨x, t⟩, rfl⟩ := surjective_coneMk z
    let mulI : I → I := fun s ↦ ⟨(s : ℝ) * (t : ℝ), ⟨mul_nonneg s.prop.1 t.prop.1,
      (mul_le_of_le_one_left t.prop.1 s.prop.2).trans t.prop.2⟩⟩
    refine ⟨{
      toFun := fun s ↦ coneMk (x, mulI s)
      continuous_toFun := continuous_coneMk.comp
        (continuous_const.prodMk ((continuous_subtypeVal.mul continuous_const).subtype_mk _))
      source' := by
        have h0 : mulI 0 = 0 := Subtype.ext (by simp [mulI])
        simpa [h0] using coneMk_zero_eq x
      target' := by
        have h1 : mulI 1 = t := Subtype.ext (by simp [mulI])
        simp [h1] }⟩
  have hpc : PathConnectedSpace (Cone X) :=
    { nonempty := ⟨coneApex⟩
      joined := fun x y ↦ (hjoin x).symm.trans (hjoin y) }
  exact hpc.connectedSpace.toPreconnectedSpace

/-- The top slice `x ↦ coneMk (x, 1)` is an embedding of `X` into `Cone X`. -/
lemma isEmbedding_coneTop [CompactSpace X] [T2Space X] :
    IsEmbedding (fun x : X ↦ coneMk (x, 1)) := by
  have : T2Space (Cone X) := t2Space_cone
  have hcont : Continuous (fun x : X ↦ coneMk (x, 1)) :=
    continuous_coneMk.comp (continuous_id.prodMk continuous_const)
  have hinj : Function.Injective (fun x : X ↦ coneMk (x, 1)) := fun x₁ x₂ h ↦ by
    rcases coneMk_eq_iff.mp h with heq | ⟨h10, _⟩
    · exact congrArg Prod.fst heq
    · exact absurd h10 one_ne_zero
  exact hcont.isClosedEmbedding hinj |>.isEmbedding

lemma weightAtMostContinuum_cone {X : Type} [TopologicalSpace X]
    [CompactSpace X] [Nonempty X] [WeightAtMostContinuum X] :
    WeightAtMostContinuum (Cone X) := by
  obtain ⟨ℬ, hℬ, hℬcard⟩ := WeightAtMostContinuum.out (X := X)
  obtain ⟨ℬI, hℬIcnt, -, hℬI⟩ := exists_countable_basis I
  let f₁ : ℬ × ℬI → Set (Cone X) :=
    fun p ↦ coneMk '' (p.1.val ×ˢ (p.2.val ∩ ({(0 : I)}ᶜ : Set I)))
  let f₂ : ℕ → Set (Cone X) := fun n ↦ coneCollar (1 / ((n : ℝ) + 1))
  let 𝒞 : Set (Set (Cone X)) := range f₁ ∪ range f₂
  refine ⟨𝒞, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro U (⟨⟨B, V⟩, rfl⟩ | ⟨n, rfl⟩)
      · exact isOpen_image_coneMk_of_disjoint_base
          ((hℬ.isOpen B.prop).prod ((hℬI.isOpen V.prop).inter isClosed_singleton.isOpen_compl))
          (fun _ hp ↦ hp.2.2)
      · exact isOpen_coneCollar (by positivity)
    · intro z U hzU hUo
      obtain ⟨⟨x, t⟩, rfl⟩ := surjective_coneMk z
      by_cases ht : t = 0
      · subst ht
        rw [coneMk_zero_eq] at hzU ⊢
        obtain ⟨n, hn⟩ := exists_coneCollar_subset hUo hzU
        exact ⟨f₂ n, Or.inr ⟨n, rfl⟩, apex_mem_coneCollar (by positivity), hn⟩
      · have hWo : IsOpen (coneMk ⁻¹' U) := hUo.preimage continuous_coneMk
        obtain ⟨G, H, hGo, hHo, hxG, htH, hGH⟩ := isOpen_prod_iff.mp hWo x t hzU
        obtain ⟨B, hBℬ, hxB, hBG⟩ := hℬ.exists_subset_of_mem_open hxG hGo
        obtain ⟨V, hVℬI, htV, hVH⟩ := hℬI.exists_subset_of_mem_open htH hHo
        refine ⟨f₁ (⟨B, hBℬ⟩, ⟨V, hVℬI⟩), Or.inl ⟨(⟨B, hBℬ⟩, ⟨V, hVℬI⟩), rfl⟩,
          ⟨(x, t), ⟨hxB, htV, ht⟩, rfl⟩, ?_⟩
        rintro _ ⟨⟨x', t'⟩, ⟨hx'B, ht'V, -⟩, rfl⟩
        exact hGH ⟨hBG hx'B, hVH ht'V⟩
  · have h1 : #(range f₁) ≤ 𝔠 := by
      have hprod : #(ℬ × ℬI) = #ℬ * #ℬI := by simp [Cardinal.mk_prod]
      calc #(range f₁) ≤ #(ℬ × ℬI) := Cardinal.mk_range_le
        _ = #ℬ * #ℬI := hprod
        _ ≤ 𝔠 * ℵ₀ := mul_le_mul' hℬcard (Cardinal.le_aleph0_iff_set_countable.mpr hℬIcnt)
        _ ≤ 𝔠 * 𝔠 := mul_le_mul' le_rfl Cardinal.aleph0_le_continuum
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
    have h2 : #(range f₂) ≤ 𝔠 :=
      le_trans Cardinal.mk_range_le (by simpa using Cardinal.aleph0_le_continuum)
    calc #𝒞 ≤ #(range f₁) + #(range f₂) := Cardinal.mk_union_le _ _
      _ ≤ 𝔠 + 𝔠 := add_le_add h1 h2
      _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_le_continuum

lemma countablyTightSpace_cone [CompactSpace X] [Nonempty X] [CountablyTightSpace X] :
    CountablyTightSpace (Cone X) := by
  refine ⟨fun A z hz ↦ ?_⟩
  obtain ⟨⟨x, t⟩, rfl⟩ := surjective_coneMk z
  by_cases ht : t = 0
  · subst ht
    rw [coneMk_zero_eq] at hz ⊢
    have hne : ∀ n : ℕ, (A ∩ coneCollar (1 / ((n : ℝ) + 1))).Nonempty := fun n ↦ by
      obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.mp hz (coneCollar (1 / ((n : ℝ) + 1)))
        (isOpen_coneCollar (by positivity)) (apex_mem_coneCollar (by positivity))
      exact ⟨w, hw2, hw1⟩
    choose a haA haC using hne
    refine ⟨range a, ?_, countable_range a, ?_⟩
    · rintro _ ⟨n, rfl⟩; exact haA n
    · rw [mem_closure_iff]
      intro U hUo hapU
      obtain ⟨n, hn⟩ := exists_coneCollar_subset hUo hapU
      exact ⟨a n, hn (haC n), n, rfl⟩
  · have : CountablyTightSpace (X × I) := countablyTightSpace_prod_of_firstCountable
    let P : Set (X × I) := univ ×ˢ ({(0 : I)}ᶜ : Set I)
    have hPo : IsOpen P := isOpen_univ.prod isClosed_singleton.isOpen_compl
    have hpP : (x, t) ∈ P := ⟨trivial, ht⟩
    let B : Set (X × I) := coneMk ⁻¹' A ∩ P
    have hclB : (x, t) ∈ closure B := by
      rw [mem_closure_iff]
      intro W hWo hpW
      let W' := W ∩ P
      have hW'o : IsOpen W' := hWo.inter hPo
      have hUo : IsOpen (coneMk '' W') :=
        isOpen_image_coneMk_of_disjoint_base hW'o (fun _ hp ↦ hp.2.2)
      obtain ⟨w, ⟨q, hqW', rfl⟩, hwA⟩ := mem_closure_iff.mp hz (coneMk '' W') hUo
        ⟨(x, t), ⟨hpW, hpP⟩, rfl⟩
      exact ⟨q, hqW'.1, hwA, hqW'.2⟩
    obtain ⟨C, hCB, hCcnt, hclC⟩ := CountablyTightSpace.out B (x, t) hclB
    refine ⟨coneMk '' C, ?_, hCcnt.image coneMk, ?_⟩
    · rintro _ ⟨q, hqC, rfl⟩; exact (hCB hqC).1
    · exact image_closure_subset_closure_image continuous_coneMk ⟨(x, t), hclC, rfl⟩

end Cone

/-! ## Equivalence `TBE-OP-5809` ↔ `TBE-OP-5808` -/

/-- Forward implication `TBE-OP-5809 → TBE-OP-5808` via `X ↦ X ⊕ Unit`. -/
private theorem op5809_imp_op5808 :
    CompactProfile0001000000101100000000000001 →
      CompactProfile0001000000101100000000000000 := by
  rintro ⟨X, tX, hK, hT2, hcard, hwt, hnccc, hct, hsc, hncn, hconn⟩
  let : TopologicalSpace X := tX
  have : CompactSpace X := hK
  have : T2Space X := hT2
  have : CountablyTightSpace X := hct
  have : SeqCompactSpace X := hsc
  have hXne : Nonempty X := by
    by_contra h
    rw [not_nonempty_iff] at h
    exact hcard (by simp)
  have hXnt : Nontrivial X := by
    by_contra h
    rw [not_nontrivial_iff_subsingleton] at h
    have h1 : #X ≤ 1 := Cardinal.le_one_iff_subsingleton.mpr h
    exact hcard (le_trans h1 (le_trans (le_of_lt Cardinal.one_lt_aleph0)
      Cardinal.aleph0_le_continuum))
  have hinr_eq : ({Sum.inr ()} : Set (X ⊕ Unit)) = Sum.inr '' univ := by
    ext z
    rcases z with x | ⟨⟩ <;> simp
  have hisOpen_inr : IsOpen ({Sum.inr ()} : Set (X ⊕ Unit)) := by
    rw [hinr_eq]
    exact isOpenMap_inr univ isOpen_univ
  refine ⟨X ⊕ Unit, inferInstance, inferInstance, inferInstance, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro hle
    exact hcard (le_trans (Cardinal.mk_le_of_injective Sum.inl_injective) hle)
  · obtain ⟨ℬ, hℬ, hℬcard⟩ := hwt.out
    let ℬ' : Set (Set (X ⊕ Unit)) :=
      (fun U ↦ Sum.inl '' U) '' ℬ ∪ {{Sum.inr ()}}
    refine ⟨ℬ', isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
    · rintro W (⟨U, hU, rfl⟩ | hsing)
      · exact isOpenMap_inl _ (hℬ.isOpen hU)
      · rw [mem_singleton_iff.mp hsing]
        exact hisOpen_inr
    · intro z U hzU hUo
      cases z with
      | inl x =>
        obtain ⟨B, hBℬ, hxB, hBU⟩ := hℬ.exists_subset_of_mem_open hzU
          (hUo.preimage continuous_inl)
        exact ⟨Sum.inl '' B, Or.inl ⟨B, hBℬ, rfl⟩, ⟨x, hxB, rfl⟩, image_subset_iff.mpr hBU⟩
      | inr u =>
        cases u
        exact ⟨{Sum.inr ()}, Or.inr rfl, rfl, singleton_subset_iff.mpr hzU⟩
    · calc #ℬ' ≤ #((fun U ↦ Sum.inl '' U) '' ℬ) + #({({Sum.inr ()} : Set (X ⊕ Unit))} :
            Set (Set (X ⊕ Unit))) := Cardinal.mk_union_le _ _
        _ ≤ #ℬ + 1 := add_le_add Cardinal.mk_image_le (by simp)
        _ ≤ 𝔠 + 𝔠 := add_le_add hℬcard
            (le_trans (le_of_lt Cardinal.one_lt_aleph0) Cardinal.aleph0_le_continuum)
        _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_le_continuum
  · intro hccc
    refine hnccc fun S hSo hSdisj ↦ ?_
    let T : Set (Set (X ⊕ Unit)) := (fun U ↦ Sum.inl '' U) '' S
    have hTcnt : T.Countable := hccc T
      (by
        rintro _ ⟨U, hUS, rfl⟩
        exact ⟨isOpenMap_inl U (hSo U hUS).1, (hSo U hUS).2.image Sum.inl⟩)
      (by
        rintro _ ⟨U, hUS, rfl⟩ _ ⟨V, hVS, rfl⟩ hne
        have hUV : U ≠ V := fun h ↦ hne (congrArg _ h)
        change Disjoint (Sum.inl '' U) (Sum.inl '' V)
        exact (hSdisj hUS hVS hUV).image Sum.inl_injective.injOn (subset_univ _) (subset_univ _))
    exact (hTcnt.preimage (Set.image_injective.mpr Sum.inl_injective)).mono
      (subset_preimage_image _ _)
  · refine ⟨fun A z hz ↦ ?_⟩
    cases z with
    | inr u =>
      cases u
      have hmem : Sum.inr () ∈ A := by
        obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.mp hz {Sum.inr ()} hisOpen_inr rfl
        exact mem_singleton_iff.mp hw1 ▸ hw2
      exact ⟨{Sum.inr ()}, singleton_subset_iff.mpr hmem,
        countable_singleton _, subset_closure rfl⟩
    | inl x =>
      have hxcl : x ∈ closure (Sum.inl ⁻¹' A) := by
        rw [mem_closure_iff]
        intro U hUo hxU
        obtain ⟨w, ⟨y, hyU, rfl⟩, hwA⟩ := mem_closure_iff.mp hz (Sum.inl '' U)
          (isOpenMap_inl U hUo) ⟨x, hxU, rfl⟩
        exact ⟨y, hyU, hwA⟩
      obtain ⟨C, hCA, hCcnt, hxC⟩ := CountablyTightSpace.out (Sum.inl ⁻¹' A) x hxcl
      exact ⟨Sum.inl '' C, image_subset_iff.mpr hCA, hCcnt.image Sum.inl,
        image_closure_subset_closure_image continuous_inl ⟨x, hxC, rfl⟩⟩
  · refine ⟨fun u _ ↦ ?_⟩
    by_cases hinf : (u ⁻¹' range Sum.inl).Infinite
    · have hne_n : ∀ k : ℕ, ∃ n ≥ k, ∃ x : X, u n = Sum.inl x := fun k ↦ by
        obtain ⟨n, hn, hge⟩ := hinf.exists_gt k
        rcases hn with ⟨x, hx⟩
        exact ⟨n, le_of_lt hge, x, hx.symm⟩
      let idx : ℕ → ℕ := Nat.rec (hne_n 0).choose fun _ prev ↦ (hne_n (prev + 1)).choose
      have hidx_strict : StrictMono idx := strictMono_nat_of_lt_succ fun n ↦
        Nat.lt_of_succ_le (hne_n (idx n + 1)).choose_spec.1
      have hidx_mem : ∀ n, ∃ x : X, u (idx n) = Sum.inl x := fun n ↦ by
        cases n with
        | zero => exact (hne_n 0).choose_spec.2
        | succ m => exact (hne_n (idx m + 1)).choose_spec.2
      choose v hv using hidx_mem
      obtain ⟨a, -, ψ, hψ, hlim⟩ := isSeqCompact_univ (x := v) (fun _ ↦ trivial)
      refine ⟨Sum.inl a, trivial, idx ∘ ψ, hidx_strict.comp hψ, ?_⟩
      have hcomp : u ∘ (idx ∘ ψ) = Sum.inl ∘ (v ∘ ψ) := by
        funext n; exact hv (ψ n)
      rw [hcomp]
      exact (continuous_inl.tendsto a).comp hlim
    · rw [Set.not_infinite] at hinf
      obtain ⟨N, hN⟩ := hinf.bddAbove
      refine ⟨Sum.inr (), trivial, fun k ↦ N + 1 + k,
        strictMono_nat_of_lt_succ (fun _ ↦ by omega),
        tendsto_const_nhds.congr fun k ↦ ?_⟩
      cases hu : u (N + 1 + k) with
      | inl x =>
        have hle : N + 1 + k ≤ N := hN ⟨x, hu.symm⟩
        omega
      | inr u₀ => cases u₀; exact hu.symm
  · intro hCN
    exact hncn (completelyNormalSpace_of_isEmbedding (Y := X ⊕ Unit) IsEmbedding.inl)
  · intro hZD
    obtain ⟨x₁, x₂, hne⟩ := hXnt.exists_pair_ne
    obtain ⟨U, ⟨hUcl, hx₁U⟩, hUsub⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp hZD (Sum.inl x₁)).mem_iff.mp
      ((isClosed_singleton (x := Sum.inl x₂)).isOpen_compl.mem_nhds
        (by simpa using hne))
    let V : Set X := Sum.inl ⁻¹' U
    have hVcl : IsClopen V := hUcl.preimage continuous_inl
    rcases (preconnectedSpace_iff_clopen.mp hconn) V hVcl with hV0 | hV1
    · have : x₁ ∈ (∅ : Set X) := hV0 ▸ hx₁U
      exact this
    · have hx₂V : x₂ ∈ V := hV1 ▸ mem_univ x₂
      exact hUsub hx₂V rfl
  · intro hpc
    have hcl : IsClopen (range (Sum.inl : X → X ⊕ Unit)) :=
      ⟨isClosed_range_inl, isOpen_range_inl⟩
    rcases (preconnectedSpace_iff_clopen.mp hpc) _ hcl with h0 | h1
    · have : Sum.inl (Classical.arbitrary X) ∈ (∅ : Set (X ⊕ Unit)) := h0 ▸ ⟨_, rfl⟩
      exact this
    · have : Sum.inr () ∈ range (Sum.inl : X → X ⊕ Unit) := h1 ▸ mem_univ _
      rcases this with ⟨_, h⟩
      exact absurd h (by simp)

/-- Backward implication `TBE-OP-5808 → TBE-OP-5809` via the topological cone `Cone X`. -/
private theorem op5808_imp_op5809 :
    CompactProfile0001000000101100000000000000 →
      CompactProfile0001000000101100000000000001 := by
  rintro ⟨X, tX, hK, hT2, hcard, hwt, hnccc, hct, hsc, hncn, -, -⟩
  let : TopologicalSpace X := tX
  have : CompactSpace X := hK
  have : T2Space X := hT2
  have : WeightAtMostContinuum X := hwt
  have : CountablyTightSpace X := hct
  have : SeqCompactSpace X := hsc
  have : Nonempty X := by
    by_contra h
    rw [not_nonempty_iff] at h
    exact hcard (by simp)
  have : T2Space (Cone X) := t2Space_cone
  have : SeqCompactSpace (X × I) := seqCompactSpace_prod
  refine ⟨Cone X, inferInstance, compactSpace_cone, t2Space_cone, ?_,
    weightAtMostContinuum_cone, ?_, countablyTightSpace_cone,
    seqCompactSpace_of_surjective continuous_coneMk surjective_coneMk, ?_,
    preconnectedSpace_cone⟩
  · intro hle
    exact hcard (le_trans (Cardinal.mk_le_of_injective isEmbedding_coneTop.injective) hle)
  · intro hccc
    refine hnccc fun S hSo hSdisj ↦ ?_
    let lift : Set X → Set (Cone X) :=
      fun U ↦ coneMk '' (U ×ˢ {t : I | (1 / 2 : ℝ) < (t : ℝ)})
    have hlift_inj : Function.Injective lift := by
      intro U V hUV
      ext x
      have hiff : coneMk (x, 1) ∈ lift U ↔ coneMk (x, 1) ∈ lift V := by rw [hUV]
      constructor
      · intro hxU
        have h1 : coneMk (x, 1) ∈ lift U := ⟨(x, 1), ⟨hxU, by norm_num⟩, rfl⟩
        rcases hiff.mp h1 with ⟨⟨y, t⟩, ⟨hyV, _⟩, hEq⟩
        rcases coneMk_eq_iff.mp hEq with h | ⟨_, h10⟩
        · cases h; exact hyV
        · exact absurd h10 one_ne_zero
      · intro hxV
        have h1 : coneMk (x, 1) ∈ lift V := ⟨(x, 1), ⟨hxV, by norm_num⟩, rfl⟩
        rcases hiff.mpr h1 with ⟨⟨y, t⟩, ⟨hyU, _⟩, hEq⟩
        rcases coneMk_eq_iff.mp hEq with h | ⟨_, h10⟩
        · cases h; exact hyU
        · exact absurd h10 one_ne_zero
    have hTcnt : (lift '' S).Countable := hccc (lift '' S)
      (by
        rintro _ ⟨U, hUS, rfl⟩
        refine ⟨isOpen_image_coneMk_of_disjoint_base
          ((hSo U hUS).1.prod ((isOpen_Ioi (a := (1 / 2 : ℝ))).preimage continuous_subtypeVal))
          (fun p hp h0 ↦ by
            have hpv : (p.2 : ℝ) = 0 := congrArg Subtype.val h0
            have : (1 / 2 : ℝ) < (p.2 : ℝ) := hp.2
            linarith), ?_⟩
        obtain ⟨x, hxU⟩ := (hSo U hUS).2
        exact ⟨coneMk (x, 1), (x, 1), ⟨hxU, by norm_num⟩, rfl⟩)
      (by
        rintro _ ⟨U, hUS, rfl⟩ _ ⟨V, hVS, rfl⟩ hne
        have hUV : U ≠ V := fun h ↦ hne (congrArg lift h)
        change Disjoint (lift U) (lift V)
        rw [Set.disjoint_left]
        rintro z ⟨⟨x, t⟩, ⟨hxU, ht⟩, rfl⟩ ⟨⟨y, s⟩, ⟨hyV, hs⟩, hEq⟩
        rcases coneMk_eq_iff.mp hEq with h | ⟨hs0, _⟩
        · cases h
          exact Set.disjoint_left.mp (hSdisj hUS hVS hUV) hxU hyV
        · have hsv : (s : ℝ) = 0 := congrArg Subtype.val hs0
          have : (1 / 2 : ℝ) < (s : ℝ) := hs
          linarith)
    exact (hTcnt.preimage hlift_inj).mono (subset_preimage_image lift S)
  · intro hCN
    exact hncn (completelyNormalSpace_of_isEmbedding isEmbedding_coneTop)

/-- Equivalence `TBE-OP-5809` ↔ `TBE-OP-5808`: connected vs. disconnected non-ccc sequentially
compact countably tight non-completely-normal compacta of cardinality `> 𝔠` and weight `≤ 𝔠`. -/
theorem op5809_iff_op5808 :
    CompactProfile0001000000101100000000000001 ↔
      CompactProfile0001000000101100000000000000 :=
  ⟨op5809_imp_op5808, op5808_imp_op5809⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesConeEquiv
