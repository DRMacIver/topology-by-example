/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.SharpPrelim

/-!
# The colouring of Veličković's argument for perfect tree-like families

Fix a lifted endomorphism `Φ` of `P(ℕ)/Fin` and a perfect tree-like almost disjoint family `𝒥`.
This file sets up the first half of the proof that all but countably many branches of `𝒥` lie in
`Jsigma Φ`:

* the space `Tree.XJ Φ 𝒥` of tuples `(C, B, f, Φ C, Φ B)` with `C ⊆ B ⊆ 𝒥.branch f`, a subspace of
  a compact metrizable space (so separable and metrizable);
* tree-likeness: two distinct branches meet inside finitely many pieces, determined by a finite
  initial segment of the two sequences (`Tree.branch_inter_subset`);
* the open, symmetric, irreflexive, decreasing colourings `Tree.K0 Φ 𝒥 n`;
* Claim 1: the second alternative of `OCA#` fails for these colourings (`Tree.not_alt2`), so
  `OCA#` yields a cover by countably many `K0`-free pieces with countable dense subsets
  (`Tree.nonempty_coverData`);
* the ideal `Jsigma Φ` is closed under binary unions (`Tree.union_mem_Jsigma`).

The argument is that of I. Farah, *Biba's trick, with applications*, arXiv:2412.09716
(preprint), Lemma 3.4 (Veličković's argument), as used in B. De Bondt, I. Farah, A. Vignati,
*Trivial isomorphisms between reduced products*, arXiv:2307.06731 (preprint). Our coding of the
colouring (a finite witness set for the size condition) is a routine choice, not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace Tree

/-! ### Tree-likeness -/

/-- Two distinct branches of a perfect tree-like family meet only inside the pieces along the
first sequence up to the length of the common prefix. -/
lemma branch_inter_subset (𝒥 : PerfectTL) {f g : ℕ → Bool} (hfg : f ≠ g) :
    𝒥.branch f ∩ 𝒥.branch g ⊆ ⋃ i ∈ Iic (delta f g), 𝒥.J (pref f i) := by
  rintro k ⟨hf, hg⟩
  simp only [PerfectTL.branch, mem_iUnion] at hf hg
  obtain ⟨i, hi⟩ := hf
  obtain ⟨j, hj⟩ := hg
  have hij : pref f i = pref g j := by
    by_contra h
    exact Set.disjoint_left.1 (𝒥.disjoint h) hi hj
  have hlen : i = j := by simpa using congrArg List.length hij
  subst hlen
  exact mem_biUnion (mem_Iic.2 (le_delta hfg (pref_eq_pref_iff.1 hij))) hi

/-- Finitely many pieces along a sequence form a finite set. -/
lemma finite_biUnion_J (𝒥 : PerfectTL) (f : ℕ → Bool) (d : ℕ) :
    (⋃ i ∈ Iic d, 𝒥.J (pref f i)).Finite :=
  (finite_Iic d).biUnion fun _ _ => 𝒥.finite _

/-- Distinct branches are almost disjoint. -/
lemma branch_inter_finite (𝒥 : PerfectTL) {f g : ℕ → Bool} (hfg : f ≠ g) :
    (𝒥.branch f ∩ 𝒥.branch g).Finite :=
  (finite_biUnion_J 𝒥 f _).subset (branch_inter_subset 𝒥 hfg)

/-- If `f ≠ g` have common prefix of length `d` and `f` agrees with `f₀` up to `d`, then the two
branches meet inside the pieces along `f₀` up to `d`. -/
lemma branch_inter_subset_of_agree (𝒥 : PerfectTL) {f g f₀ : ℕ → Bool} (hfg : f ≠ g) {d : ℕ}
    (hd : delta f g = d) (hf : ∀ i ∈ Iic d, f i = f₀ i) :
    𝒥.branch f ∩ 𝒥.branch g ⊆ ⋃ i ∈ Iic d, 𝒥.J (pref f₀ i) := by
  intro k hk
  have := branch_inter_subset 𝒥 hfg hk
  rw [hd] at this
  simp only [mem_iUnion, mem_Iic] at this ⊢
  obtain ⟨i, hi, hk⟩ := this
  refine ⟨i, hi, ?_⟩
  have : pref f i = pref f₀ i :=
    pref_eq_pref_iff.2 fun l hl => hf l (mem_Iic.2 (by omega))
  rwa [← this]

/-! ### The space `XJ` -/

/-- The ambient space of tuples `(C, B, f, C', B')`. -/
abbrev Amb : Type := Set ℕ × Set ℕ × (ℕ → Bool) × Set ℕ × Set ℕ

/-- The space of tuples `(C, B, f, Φ C, Φ B)` with `C ⊆ B ⊆ 𝒥.branch f`; the values `Φ C` and
`Φ B` are carried as coordinates, so that the topology sees them. -/
def XJ (Φ : Set ℕ → Set ℕ) (𝒥 : PerfectTL) : Set Amb :=
  {p | p.2.1 ⊆ 𝒥.branch p.2.2.1 ∧ p.1 ⊆ p.2.1 ∧ p.2.2.2.1 = Φ p.1 ∧ p.2.2.2.2 = Φ p.2.1}

variable {Φ : Set ℕ → Set ℕ} {𝒥 : PerfectTL}

/-- The `C`-coordinate. -/
def pC (x : XJ Φ 𝒥) : Set ℕ := x.val.1

/-- The `B`-coordinate. -/
def pB (x : XJ Φ 𝒥) : Set ℕ := x.val.2.1

/-- The branch coordinate. -/
def pF (x : XJ Φ 𝒥) : ℕ → Bool := x.val.2.2.1

/-- The coordinate `Φ C`. -/
def pC' (x : XJ Φ 𝒥) : Set ℕ := x.val.2.2.2.1

/-- The coordinate `Φ B`. -/
def pB' (x : XJ Φ 𝒥) : Set ℕ := x.val.2.2.2.2

/-- The `B`-coordinate lies in the branch. -/
lemma pB_subset (x : XJ Φ 𝒥) : pB x ⊆ 𝒥.branch (pF x) := x.property.1

/-- The `C`-coordinate lies in the `B`-coordinate. -/
lemma pC_subset_pB (x : XJ Φ 𝒥) : pC x ⊆ pB x := x.property.2.1

/-- The fourth coordinate is `Φ C`. -/
lemma pC'_eq (x : XJ Φ 𝒥) : pC' x = Φ (pC x) := x.property.2.2.1

/-- The fifth coordinate is `Φ B`. -/
lemma pB'_eq (x : XJ Φ 𝒥) : pB' x = Φ (pB x) := x.property.2.2.2

/-- The `C`-coordinate is continuous. -/
lemma continuous_pC : Continuous (pC : XJ Φ 𝒥 → Set ℕ) :=
  continuous_fst.comp continuous_subtypeVal

/-- The `B`-coordinate is continuous. -/
lemma continuous_pB : Continuous (pB : XJ Φ 𝒥 → Set ℕ) :=
  continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)

/-- The branch coordinate is continuous. -/
lemma continuous_pF : Continuous (pF : XJ Φ 𝒥 → ℕ → Bool) :=
  continuous_fst.comp (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal))

/-- The `Φ C`-coordinate is continuous. -/
lemma continuous_pC' : Continuous (pC' : XJ Φ 𝒥 → Set ℕ) :=
  continuous_fst.comp
    (continuous_snd.comp (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)))

/-- The `Φ B`-coordinate is continuous. -/
lemma continuous_pB' : Continuous (pB' : XJ Φ 𝒥 → Set ℕ) :=
  continuous_snd.comp
    (continuous_snd.comp (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)))

/-- The point `(C, B, f, Φ C, Φ B)` of `XJ`. -/
def mkPt (Φ : Set ℕ → Set ℕ) (𝒥 : PerfectTL) {C B : Set ℕ} {f : ℕ → Bool}
    (hB : B ⊆ 𝒥.branch f) (hC : C ⊆ B) : XJ Φ 𝒥 :=
  ⟨(C, B, f, Φ C, Φ B), hB, hC, rfl, rfl⟩

/-- `XJ` is separable. -/
instance : TopologicalSpace.SeparableSpace (XJ Φ 𝒥) := inferInstance

/-- `XJ` is metrizable. -/
instance : TopologicalSpace.MetrizableSpace (XJ Φ 𝒥) := inferInstance

/-! ### Neighbourhood facts -/

/-- A continuous map into `Set ℕ` is eventually constant on a finite window. -/
lemma eventually_inter_eq {Z : Type*} [TopologicalSpace Z] {g : Z → Set ℕ} (hg : Continuous g)
    {F : Set ℕ} (hF : F.Finite) (z₀ : Z) : ∀ᶠ z in 𝓝 z₀, g z ∩ F = g z₀ ∩ F :=
  hg.continuousAt.preimage_mem_nhds ((isClopen_cyl hF (g z₀)).isOpen.mem_nhds rfl)

/-- A continuous map into `ℕ → Bool` is eventually constant in each coordinate. -/
lemma eventually_apply_eq {Z : Type*} [TopologicalSpace Z] {g : Z → ℕ → Bool}
    (hg : Continuous g) (i : ℕ) (z₀ : Z) : ∀ᶠ z in 𝓝 z₀, g z i = g z₀ i :=
  ((continuous_apply i).comp hg).continuousAt.preimage_mem_nhds
    ((isOpen_discrete {g z₀ i}).mem_nhds rfl)

/-- An intersection inside `F` is the intersection of the traces on `F`. -/
lemma inter_eq_inter_inter {U V F : Set ℕ} (h : U ∩ V ⊆ F) : U ∩ V = (U ∩ F) ∩ (V ∩ F) := by
  ext k
  constructor
  · intro hk
    exact ⟨⟨hk.1, h hk⟩, hk.2, h hk⟩
  · rintro ⟨⟨a, -⟩, b, -⟩
    exact ⟨a, b⟩

/-- Intersections inside `F` depend only on the traces on `F`. -/
lemma inter_eq_of_agree {U V U₀ V₀ F : Set ℕ} (h : U ∩ V ⊆ F) (h₀ : U₀ ∩ V₀ ⊆ F)
    (hU : U ∩ F = U₀ ∩ F) (hV : V ∩ F = V₀ ∩ F) : U ∩ V = U₀ ∩ V₀ := by
  rw [inter_eq_inter_inter h, inter_eq_inter_inter h₀, hU, hV]

/-- Sets with the same trace on `F` have the same points in `F`. -/
lemma mem_iff_of_inter_eq {U U₀ F : Set ℕ} (h : U ∩ F = U₀ ∩ F) {k : ℕ} (hk : k ∈ F) :
    k ∈ U ↔ k ∈ U₀ := by
  constructor
  · intro hU
    have : k ∈ U ∩ F := ⟨hU, hk⟩
    rw [h] at this
    exact this.1
  · intro hU
    have : k ∈ U₀ ∩ F := ⟨hU, hk⟩
    rw [← h] at this
    exact this.1

/-! ### The colourings `K0` -/

/-- The colouring `K0^n`: distinct branch coordinates, `B x ∩ C y = C x ∩ B y`, and more than
`2 n` points in the symmetric difference of `Φ B x ∩ Φ C y` and `Φ C x ∩ Φ B y`. -/
def K0 (Φ : Set ℕ → Set ℕ) (𝒥 : PerfectTL) (n : ℕ) : Set (XJ Φ 𝒥 × XJ Φ 𝒥) :=
  {p | pF p.1 ≠ pF p.2 ∧ pB p.1 ∩ pC p.2 = pC p.1 ∩ pB p.2 ∧
    ∃ S : Finset ℕ, 2 * n < S.card ∧ ↑S ⊆ symmDiff (pB' p.1 ∩ pC' p.2) (pC' p.1 ∩ pB' p.2)}

/-- The colourings are symmetric. -/
lemma K0_symm {n : ℕ} {x y : XJ Φ 𝒥} (h : (x, y) ∈ K0 Φ 𝒥 n) : (y, x) ∈ K0 Φ 𝒥 n := by
  obtain ⟨hf, hBC, S, hS, hSs⟩ := h
  refine ⟨Ne.symm hf, ?_, S, hS, ?_⟩
  · change pB y ∩ pC x = pC y ∩ pB x
    rw [inter_comm (pB y), inter_comm (pC y)]
    exact hBC.symm
  · change ↑S ⊆ symmDiff (pB' y ∩ pC' x) (pC' y ∩ pB' x)
    rw [inter_comm (pB' y), inter_comm (pC' y), symmDiff_comm]
    exact hSs

/-- The colourings are irreflexive. -/
lemma K0_irrefl {n : ℕ} (x : XJ Φ 𝒥) : (x, x) ∉ K0 Φ 𝒥 n := fun h => h.1 rfl

/-- The colourings decrease with the level. -/
lemma K0_antitone (n : ℕ) : K0 Φ 𝒥 (n + 1) ⊆ K0 Φ 𝒥 n := by
  rintro p ⟨hf, hBC, S, hS, hSs⟩
  exact ⟨hf, hBC, S, by omega, hSs⟩

/-- The colourings are open: tree-likeness makes the equation `B x ∩ C y = C x ∩ B y` depend on
finitely many coordinates near any point with distinct branch coordinates. -/
lemma isOpen_K0 (n : ℕ) : IsOpen (K0 Φ 𝒥 n) := by
  rw [isOpen_iff_mem_nhds]
  rintro ⟨x₀, y₀⟩ ⟨hf₀, hBC₀, S, hS, hSs⟩
  set d := delta (pF x₀) (pF y₀) with hd_def
  set F : Set ℕ := (⋃ i ∈ Iic d, 𝒥.J (pref (pF x₀) i)) ∪ ↑S with hF_def
  have hF : F.Finite := (finite_biUnion_J 𝒥 _ d).union S.finite_toSet
  have hcx := continuous_pF.comp (continuous_fst (X := XJ Φ 𝒥) (Y := XJ Φ 𝒥))
  have hcy := continuous_pF.comp (continuous_snd (X := XJ Φ 𝒥) (Y := XJ Φ 𝒥))
  have h1 : ∀ᶠ p in 𝓝 (x₀, y₀), ∀ i ∈ Iic d, pF p.1 i = pF x₀ i :=
    (eventually_all_finite (finite_Iic d)).2 fun i _ => eventually_apply_eq hcx i (x₀, y₀)
  have h2 : ∀ᶠ p in 𝓝 (x₀, y₀), ∀ i ∈ Iic d, pF p.2 i = pF y₀ i :=
    (eventually_all_finite (finite_Iic d)).2 fun i _ => eventually_apply_eq hcy i (x₀, y₀)
  have e1 := eventually_inter_eq (continuous_pB.comp continuous_fst) hF (x₀, y₀)
  have e2 := eventually_inter_eq (continuous_pC.comp continuous_fst) hF (x₀, y₀)
  have e3 := eventually_inter_eq (continuous_pB.comp continuous_snd) hF (x₀, y₀)
  have e4 := eventually_inter_eq (continuous_pC.comp continuous_snd) hF (x₀, y₀)
  have e5 := eventually_inter_eq (continuous_pB'.comp continuous_fst) hF (x₀, y₀)
  have e6 := eventually_inter_eq (continuous_pC'.comp continuous_fst) hF (x₀, y₀)
  have e7 := eventually_inter_eq (continuous_pB'.comp continuous_snd) hF (x₀, y₀)
  have e8 := eventually_inter_eq (continuous_pC'.comp continuous_snd) hF (x₀, y₀)
  filter_upwards [h1, h2, e1, e2, e3, e4, e5, e6, e7, e8] with p hp1 hp2 hp3 hp4 hp5 hp6 hp7 hp8
    hp9 hp10
  simp only [comp_apply] at hp3 hp4 hp5 hp6 hp7 hp8 hp9 hp10
  obtain ⟨hdne, hdlt⟩ := delta_spec hf₀
  have hdp : pF p.1 d ≠ pF p.2 d := by
    rw [hp1 d (mem_Iic.2 le_rfl), hp2 d (mem_Iic.2 le_rfl)]
    exact hdne
  have hfp : pF p.1 ≠ pF p.2 := fun h => hdp (h ▸ rfl)
  have hdeq : delta (pF p.1) (pF p.2) = d := by
    refine delta_eq_of (fun i hi => ?_) hdp
    rw [hp1 i (mem_Iic.2 hi.le), hp2 i (mem_Iic.2 hi.le)]
    exact hdlt i hi
  have hsubF : ∀ {f g f₀ : ℕ → Bool}, f ≠ g → delta f g = d → (∀ i ∈ Iic d, f i = f₀ i) →
      f₀ = pF x₀ → 𝒥.branch f ∩ 𝒥.branch g ⊆ F := by
    intro f g f₀ hfg hd hf hf₀'
    subst hf₀'
    exact (branch_inter_subset_of_agree 𝒥 hfg hd hf).trans subset_union_left
  have hbr : 𝒥.branch (pF p.1) ∩ 𝒥.branch (pF p.2) ⊆ F := hsubF hfp hdeq hp1 rfl
  have hbr₀ : 𝒥.branch (pF x₀) ∩ 𝒥.branch (pF y₀) ⊆ F :=
    hsubF hf₀ rfl (fun _ _ => rfl) rfl
  have hBC₁ : pB p.1 ∩ pC p.2 ⊆ F :=
    (inter_subset_inter (pB_subset _) ((pC_subset_pB _).trans (pB_subset _))).trans hbr
  have hBC₂ : pC p.1 ∩ pB p.2 ⊆ F :=
    (inter_subset_inter ((pC_subset_pB _).trans (pB_subset _)) (pB_subset _)).trans hbr
  have hBC₁₀ : pB x₀ ∩ pC y₀ ⊆ F :=
    (inter_subset_inter (pB_subset _) ((pC_subset_pB _).trans (pB_subset _))).trans hbr₀
  have hBC₂₀ : pC x₀ ∩ pB y₀ ⊆ F :=
    (inter_subset_inter ((pC_subset_pB _).trans (pB_subset _)) (pB_subset _)).trans hbr₀
  refine ⟨hfp, ?_, S, hS, ?_⟩
  · rw [inter_eq_of_agree hBC₁ hBC₁₀ hp3 hp6, inter_eq_of_agree hBC₂ hBC₂₀ hp4 hp5]
    exact hBC₀
  · intro k hk
    have hkF : k ∈ F := subset_union_right hk
    have := hSs hk
    simp only [mem_symmDiff, mem_inter_iff] at this ⊢
    rw [mem_iff_of_inter_eq hp7 hkF, mem_iff_of_inter_eq hp8 hkF, mem_iff_of_inter_eq hp9 hkF,
      mem_iff_of_inter_eq hp10 hkF]
    exact this

/-! ### Claim 1: the second alternative of `OCA#` fails -/

/-- The set-algebra step of Claim 1. -/
lemma symmDiff_subset_union_symmDiff (U V C₁ C₂ W : Set ℕ) :
    symmDiff (U ∩ C₂) (C₁ ∩ V) ⊆ symmDiff C₁ (W ∩ U) ∪ symmDiff C₂ (W ∩ V) := by
  intro k hk
  by_contra hk'
  simp only [mem_union, mem_symmDiff, mem_inter_iff] at hk hk'
  tauto

/-- **Claim 1.** No uncountable `Z ⊆ 2^ℕ` maps into `XJ` with every pair of distinct points
coloured by `K0` at the level of their common prefix. -/
theorem not_alt2 (hΦ : LiftedHom Φ) {Z : Set (ℕ → Bool)} {g : (ℕ → Bool) → XJ Φ 𝒥}
    (hZ : ¬ Z.Countable) (hK : ∀ a ∈ Z, ∀ b ∈ Z, a ≠ b → (g a, g b) ∈ K0 Φ 𝒥 (delta a b)) :
    False := by
  classical
  set C : Set ℕ := ⋃ z ∈ Z, pC (g z) with hC_def
  have hCB : ∀ z ∈ Z, C ∩ pB (g z) = pC (g z) := by
    intro z hz
    apply Subset.antisymm
    · rintro k ⟨hkC, hkB⟩
      simp only [hC_def, mem_iUnion] at hkC
      obtain ⟨z', hz', hk'⟩ := hkC
      by_cases hzz : z' = z
      · subst hzz
        exact hk'
      · have h := (hK z hz z' hz' (Ne.symm hzz)).2.1
        have hk2 : k ∈ pB (g z) ∩ pC (g z') := ⟨hkB, hk'⟩
        rw [h] at hk2
        exact hk2.1
    · intro k hk
      exact ⟨mem_biUnion hz hk, pC_subset_pB _ hk⟩
  set E : (ℕ → Bool) → Set ℕ := fun z => symmDiff (pC' (g z)) (Φ C ∩ pB' (g z)) with hE_def
  have hE : ∀ z ∈ Z, (E z).Finite := by
    intro z hz
    have h := hΦ.inter C (pB (g z))
    rw [hCB z hz] at h
    simp only [hE_def, pC'_eq, pB'_eq]
    exact h
  obtain ⟨N, hN⟩ : ∃ N, ¬ {z | z ∈ Z ∧ (E z).ncard ≤ N}.Countable := by
    by_contra! h
    apply hZ
    refine (countable_iUnion h).mono ?_
    intro z hz
    exact mem_iUnion.2 ⟨_, hz, le_rfl⟩
  have hinf : {z | z ∈ Z ∧ (E z).ncard ≤ N}.Infinite := fun hfin => hN hfin.countable
  obtain ⟨a, ⟨ha, haN⟩, b, ⟨hb, hbN⟩, hab, heq⟩ :=
    hinf.exists_ne_map_eq_of_mapsTo (f := fun z : ℕ → Bool => fun i : Fin N => z i)
      (mapsTo_univ _ _) finite_univ
  have hNd : N ≤ delta a b := le_delta hab fun i hi => congrFun heq ⟨i, hi⟩
  obtain ⟨-, -, S, hS, hSs⟩ := hK a ha b hb hab
  have hsub : (↑S : Set ℕ) ⊆ E a ∪ E b :=
    hSs.trans (symmDiff_subset_union_symmDiff _ _ _ _ _)
  have hcard : S.card ≤ (E a).ncard + (E b).ncard := by
    rw [← ncard_coe_finset]
    exact (ncard_le_ncard hsub ((hE a ha).union (hE b hb))).trans (ncard_union_le _ _)
  omega

/-! ### The cover given by the first alternative -/

/-- In a second-countable space every subset has a countable subset that is dense in it. -/
lemma exists_countable_dense_in {Y : Type*} [TopologicalSpace Y] [SecondCountableTopology Y]
    (s : Set Y) : ∃ D ⊆ s, D.Countable ∧
      ∀ x ∈ s, ∀ U : Set Y, IsOpen U → x ∈ U → ∃ d ∈ D, d ∈ U := by
  obtain ⟨D', hD'c, hD'd⟩ := TopologicalSpace.exists_countable_dense s
  refine ⟨Subtype.val '' D', fun _ ⟨y, _, hy⟩ => hy ▸ y.property, hD'c.image _, ?_⟩
  intro x hx U hU hxU
  obtain ⟨y, hyD, hyU⟩ :=
    hD'd.exists_mem_open (hU.preimage continuous_subtypeVal) ⟨⟨x, hx⟩, hxU⟩
  exact ⟨y.val, mem_image_of_mem _ hyD, hyU⟩

/-- The data supplied by the first alternative of `OCA#`: a cover of `XJ` by `K0`-free pieces
`C n`, with countable subsets `D n ⊆ C n` dense in `C n`. -/
structure CoverData (Φ : Set ℕ → Set ℕ) (𝒥 : PerfectTL) where
  /-- The pieces of the cover. -/
  C : ℕ → Set (XJ Φ 𝒥)
  /-- Countable dense subsets of the pieces. -/
  D : ℕ → Set (XJ Φ 𝒥)
  cover : ∀ x, ∃ n, x ∈ C n
  free : ∀ n, ∀ x ∈ C n, ∀ y ∈ C n, (x, y) ∉ K0 Φ 𝒥 n
  D_sub : ∀ n, D n ⊆ C n
  D_countable : ∀ n, (D n).Countable
  D_dense : ∀ n, ∀ x ∈ C n, ∀ U : Set (XJ Φ 𝒥), IsOpen U → x ∈ U → ∃ d ∈ D n, d ∈ U

/-- Under `OCA#`, the colourings `K0` give a cover of `XJ` as in `CoverData`. -/
theorem nonempty_coverData (hO : OCASharp) (hΦ : LiftedHom Φ) (𝒥 : PerfectTL) :
    Nonempty (CoverData Φ 𝒥) := by
  rcases hO (XJ Φ 𝒥) inferInstance inferInstance (fun j _ => K0 Φ 𝒥 j)
      (fun j _ => isOpen_K0 j) (fun _ _ _ _ h => K0_symm h) (fun _ _ x => K0_irrefl x)
      (fun j => iUnion_subset fun _ =>
        (K0_antitone j).trans (subset_iUnion (fun _ : ℕ => K0 Φ 𝒥 j) 0)) with
    ⟨C, hC, hfree⟩ | ⟨Z, g, ρ, hZ, -, hK⟩
  · choose D hDsub hDc hDd using fun n => exists_countable_dense_in (C n)
    exact ⟨{ C := C, D := D
             cover := fun x => mem_iUnion.1 (hC ▸ mem_univ x)
             free := fun n x hx y hy => hfree n x hx y hy 0
             D_sub := hDsub, D_countable := hDc, D_dense := hDd }⟩
  · exact (not_alt2 hΦ hZ fun a ha b hb hab => hK a ha b hb hab).elim

/-! ### Binary unions in `Jsigma` -/

/-- `Jsigma Φ` is closed under binary unions. -/
theorem union_mem_Jsigma (hΦ : LiftedHom Φ) {A A' : Set ℕ} (hA : A ∈ Jsigma Φ)
    (hA' : A' ∈ Jsigma Φ) : A ∪ A' ∈ Jsigma Φ := by
  obtain ⟨F, hFc, hF⟩ := hA
  obtain ⟨F', hFc', hF'⟩ := hA'
  refine ⟨fun k X => F k.unpair.1 (X ∩ A) ∪ F' k.unpair.2 (X ∩ A'), fun k => ?_, fun X hX => ?_⟩
  · exact continuous_union.comp (((hFc _).comp (continuous_inter_const A)).prodMk
      ((hFc' _).comp (continuous_inter_const A')))
  · obtain ⟨k, hk⟩ := hF (X ∩ A) inter_subset_right
    obtain ⟨k', hk'⟩ := hF' (X ∩ A') inter_subset_right
    refine ⟨Nat.pair k k', ?_⟩
    simp only [Nat.unpair_pair]
    have hX' : (X ∩ A) ∪ (X ∩ A') = X := by
      rw [← inter_union_distrib_left, inter_eq_left.2 hX]
    have := (hk.union hk').trans (hΦ.union _ _).symm
    rwa [hX'] at this

end Tree

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
