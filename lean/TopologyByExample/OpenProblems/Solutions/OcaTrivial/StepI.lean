/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.Add
public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.CatBasic
public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.SelectorGreedy

/-!
# `Jcont` meets every perfect tree-like family and is not meagre

This file proves Proposition 4.3 of B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms
between reduced products*, arXiv:2307.06731 (preprint), in the form needed for automorphisms of
`P(ℕ)/Fin`: given the conclusion of the tree lemma (all but countably many branches of a perfect
tree-like family lie in `Jsigma Φ`; Farah, arXiv:2412.09716, Lemma 3.4, after Veličković) and
the partition lemma (DFV Proposition A.2, continuous version), the ideal `Jcont Φ` contains a
branch of every perfect tree-like family. The odd-digit grouping follows Lemma 1.11 of
arXiv:2412.09716. The deduction that `Jcont Φ` is not meagre, by building a perfect tree-like
family out of the blocks witnessing meagreness, follows the same sources; the way the family is
indexed is our own. Nothing here is claimed as new.

The tree and partition lemmas enter as the hypotheses `TreeProp Φ` and `PartitionProp Φ`; they
are discharged in the final assembly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace StepI

variable {Φ : Set ℕ → Set ℕ}

/-- Equal prefixes have equal lengths and agreeing entries. -/
lemma pref_inj {f g : ℕ → Bool} {a b : ℕ} (h : pref f a = pref g b) :
    a = b ∧ ∀ i < a, f i = g i := by
  have hab : a = b := by simpa using congrArg List.length h
  subst hab
  exact ⟨rfl, fun i hi => by
    have := congrArg (fun l => l[i]?) h
    simpa [pref, hi] using this⟩

/-- Two distinct branches of a perfect tree-like family meet in a finite set. -/
lemma branch_inter_finite (𝒥 : PerfectTL) {f g : ℕ → Bool} (hfg : f ≠ g) :
    (𝒥.branch f ∩ 𝒥.branch g).Finite := by
  obtain ⟨d, hd⟩ : ∃ d, f d ≠ g d := by
    by_contra h; push Not at h; exact hfg (funext h)
  refine (Set.finite_le_nat d |>.biUnion fun a _ => 𝒥.finite (pref f a)).subset ?_
  rintro x ⟨hx1, hx2⟩
  simp only [PerfectTL.branch, mem_iUnion] at hx1 hx2
  obtain ⟨a, ha⟩ := hx1
  obtain ⟨b, hb⟩ := hx2
  have he : pref f a = pref g b := by
    by_contra hne
    exact Set.disjoint_left.mp (𝒥.disjoint hne) ha hb
  obtain ⟨-, hagree⟩ := pref_inj he
  have : a ≤ d := by
    by_contra hlt; exact hd (hagree d (by omega))
  exact mem_biUnion (show a ∈ {i | i ≤ d} from this) ha

/-- `Jcont Φ` is hereditary. -/
lemma jcont_hered {A B : Set ℕ} (hA : A ∈ Jcont Φ) (hB : B ⊆ A) : B ∈ Jcont Φ := by
  obtain ⟨F, hF, hl⟩ := hA
  exact ⟨F, hF, fun C hC => hl C (hC.trans hB)⟩

/-- `Jsigma Φ` is hereditary. -/
lemma jsigma_hered {A B : Set ℕ} (hA : A ∈ Jsigma Φ) (hB : B ⊆ A) : B ∈ Jsigma Φ := by
  obtain ⟨F, hF, hl⟩ := hA
  exact ⟨F, hF, fun C hC => hl C (hC.trans hB)⟩

/-- `Jcont` is closed under adding a finite set. -/
lemma jcont_union_finite (hΦ : LiftedHom Φ) {A E : Set ℕ} (hA : A ∈ Jcont Φ) (hE : E.Finite) :
    A ∪ E ∈ Jcont Φ := by
  obtain ⟨F, hF, hl⟩ := hA
  refine ⟨fun X => F (X ∩ A), hF.comp (continuous_inter_const A), fun B hB => ?_⟩
  have h1 : F (B ∩ A) =* Φ (B ∩ A) := hl _ inter_subset_right
  have hfin : (Φ (B \ A)).Finite := hΦ.finite _ (hE.subset fun x hx => (hB hx.1).resolve_left hx.2)
  have h2 : Φ B =* Φ (B ∩ A) ∪ Φ (B \ A) := by
    have := hΦ.union (B ∩ A) (B \ A); rwa [inter_union_sdiff] at this
  have h3 : Φ (B ∩ A) ∪ Φ (B \ A) =* Φ (B ∩ A) :=
    hfin.subset fun n hn => by
      simp only [symmDiff_def, mem_union, Set.mem_sdiff] at hn; tauto
  exact h1.trans (h2.trans h3).symm

/-- The odd digits of a binary sequence. -/
def oddD (g : ℕ → Bool) : ℕ → Bool := fun j => g (2 * j + 1)

/-- The strings `t` that contribute to the node `s` of the odd-digit family. -/
def oddT (s : List Bool) : Set (List Bool) :=
  {t | t.length ≤ 2 * s.length + 1 ∧ ∃ g m, 2 * s.length ≤ m ∧ t = pref g m ∧
    pref (oddD g) s.length = s}

/-- Sequences agreeing below `n` have the same prefix of length `n`. -/
lemma pref_eq_of_agree {f g : ℕ → Bool} {n : ℕ} (h : ∀ i < n, f i = g i) :
    pref f n = pref g n := by
  simp only [pref, List.ofFn_inj]
  funext i; exact h i i.isLt

/-- Biba's Lemma 1.11: grouping a perfect tree-like family by odd digits. -/
def oddFamily (𝒥 : PerfectTL) : PerfectTL where
  J s := ⋃ t ∈ oddT s, 𝒥.J t
  finite s := ((List.finite_length_le (α := Bool) (2 * s.length + 1)).subset
    fun t (ht : t ∈ oddT s) => ht.1).biUnion fun t _ => 𝒥.finite t
  disjoint := by
    intro s s' hss'
    refine Set.disjoint_left.mpr fun x hx hx' => hss' ?_
    simp only [mem_iUnion, exists_prop] at hx hx'
    obtain ⟨t, ⟨hl, g, m, hm, rfl, hs⟩, hxt⟩ := hx
    obtain ⟨t', ⟨hl', g', m', hm', rfl, hs'⟩, hxt'⟩ := hx'
    have he : pref g m = pref g' m' := by
      by_contra hne; exact Set.disjoint_left.mp (𝒥.disjoint hne) hxt hxt'
    obtain ⟨rfl, hag⟩ := pref_inj he
    simp only [length_pref] at hl hl'
    have hlen : s.length = s'.length := by omega
    rw [← hs, ← hs', hlen]
    exact pref_eq_of_agree fun j hj => hag _ (by omega)
  branch_infinite := by
    intro f
    set g : ℕ → Bool := fun i => if i % 2 = 1 then f (i / 2) else false
    have hg : oddD g = f := by
      funext j
      simp only [oddD, g, show (2 * j + 1) % 2 = 1 by omega, ↓reduceIte]
      congr 1; omega
    refine (𝒥.branch_infinite g).mono ?_
    intro x hx
    simp only [mem_iUnion] at hx ⊢
    obtain ⟨m, hm⟩ := hx
    refine ⟨m / 2, pref g m, ⟨by simp; omega, g, m, by simp; omega, rfl,
      by rw [hg, length_pref]⟩, hm⟩

/-- A branch lies inside the odd-digit branch along its odd digits. -/
lemma branch_subset_oddFamily (𝒥 : PerfectTL) (g : ℕ → Bool) :
    𝒥.branch g ⊆ (oddFamily 𝒥).branch (oddD g) := by
  intro x hx
  simp only [PerfectTL.branch, oddFamily, mem_iUnion] at hx ⊢
  obtain ⟨m, hm⟩ := hx
  exact ⟨m / 2, pref g m, ⟨by simp; omega, g, m, by simp; omega, rfl, by rw [length_pref]⟩, hm⟩

/-- Cantor: the binary sequences are uncountable. -/
lemma not_countable_univ_cantor : ¬ (univ : Set (ℕ → Bool)).Countable := by
  intro h
  obtain ⟨e, he⟩ := h.exists_eq_range ⟨fun _ => true, trivial⟩
  obtain ⟨k, hk⟩ : (fun n => !(e n n)) ∈ Set.range e := he ▸ trivial
  have := congrFun hk k
  cases h' : e k k <;> simp [h'] at this

/-- The tree lemma (Farah, arXiv:2412.09716, Lemma 3.4, after Veličković), as a property of `Φ`:
all but countably many branches of each perfect tree-like family lie in `Jsigma Φ`. -/
def TreeProp (Φ : Set ℕ → Set ℕ) : Prop :=
  ∀ 𝒥 : PerfectTL, {f : ℕ → Bool | 𝒥.branch f ∉ Jsigma Φ}.Countable

/-- The partition lemma (DFV Proposition A.2, continuous version), as a property of `Φ`. -/
def PartitionProp (Φ : Set ℕ → Set ℕ) : Prop :=
  ∀ A : ℕ → Set ℕ, Pairwise (Disjoint on A) → (⋃ n, A n) ∈ Jsigma Φ → {n | A n ∉ Jcont Φ}.Finite

/-- DFV Proposition 4.3: `Jcont Φ` contains a branch of every perfect tree-like family. -/
theorem Jcont_meets_perfect (hΦ : LiftedHom Φ) (hT : TreeProp Φ) (hP : PartitionProp Φ)
    (𝒥 : PerfectTL) : ∃ f, 𝒥.branch f ∈ Jcont Φ := by
  classical
  obtain ⟨f, hf⟩ : ∃ f, (oddFamily 𝒥).branch f ∈ Jsigma Φ := by
    by_contra h
    push Not at h
    exact not_countable_univ_cantor ((hT (oddFamily 𝒥)).mono fun f _ => h f)
  set g : ℕ → ℕ → Bool := fun k i => if i % 2 = 1 then f (i / 2) else decide (i = 2 * k)
  have hgo : ∀ k, oddD (g k) = f := fun k => by
    funext j
    simp only [oddD, g, show (2 * j + 1) % 2 = 1 by omega, ↓reduceIte]
    congr 1; omega
  have hginj : ∀ k k', k ≠ k' → g k ≠ g k' := by
    intro k k' hkk' he
    have := congrFun he (2 * k)
    simp only [g, show 2 * k % 2 = 0 by omega, zero_ne_one, ↓reduceIte, decide_true] at this
    exact hkk' (by simpa using this.symm)
  set A : ℕ → Set ℕ := fun k => 𝒥.branch (g k) \ ⋃ i < k, 𝒥.branch (g i)
  have hAd : Pairwise (Disjoint on A) := by
    intro i j hij
    refine Set.disjoint_left.mpr fun x hxi hxj => ?_
    rcases lt_or_gt_of_ne hij with h | h
    · exact hxj.2 (mem_iUnion₂.mpr ⟨i, h, hxi.1⟩)
    · exact hxi.2 (mem_iUnion₂.mpr ⟨j, h, hxj.1⟩)
  have hAs : (⋃ k, A k) ∈ Jsigma Φ := jsigma_hered hf fun x hx => by
    obtain ⟨k, hk⟩ := mem_iUnion.mp hx
    exact (hgo k) ▸ branch_subset_oddFamily 𝒥 (g k) hk.1
  obtain ⟨k, hk⟩ := (hP A hAd hAs).infinite_compl.nonempty
  refine ⟨g k, jcont_hered (jcont_union_finite hΦ (not_not.mp hk)
    ((finite_lt_nat k).biUnion fun i hi =>
      branch_inter_finite 𝒥 (hginj k i (Nat.ne_of_gt hi)))) fun x hx => ?_⟩
  by_cases hxA : x ∈ A k
  · exact Or.inl hxA
  · right
    have : x ∈ ⋃ i < k, 𝒥.branch (g i) := by
      by_contra hc; exact hxA ⟨hx, hc⟩
    simp only [mem_iUnion, exists_prop] at this ⊢
    obtain ⟨i, hi, hxi⟩ := this
    exact ⟨i, hi, hx, hxi⟩

/-- The perfect tree-like family `s ↦ F (idx s)` built from disjoint nonempty finite blocks. -/
def blockFamily (F : ℕ → Set ℕ) (hF : ∀ j, (F j).Finite ∧ (F j).Nonempty)
    (hd : Pairwise (Function.onFun Disjoint F)) : PerfectTL where
  J s := F (idx s)
  finite s := (hF _).1
  disjoint s t hst := hd fun h => hst (idx_injective h)
  branch_infinite f := by
    intro hfin
    have hinj : Injective fun n => idx (pref f n) := fun a b h => by
      simpa using congrArg List.length (idx_injective h)
    choose x hx using fun n => (hF (idx (pref f n))).2
    have hxinj : Injective x := fun a b h => by
      by_contra hab
      exact Set.disjoint_left.mp (hd (hinj.ne hab)) (hx a) (h ▸ hx b)
    exact (infinite_range_of_injective hxinj) (hfin.subset (range_subset_iff.mpr fun n =>
      mem_iUnion.mpr ⟨n, hx n⟩))

/-- `Jcont Φ` is not meagre. -/
theorem not_isMeagre_Jcont (hΦ : LiftedHom Φ) (hT : TreeProp Φ) (hP : PartitionProp Φ) :
    ¬ IsMeagre (Jcont Φ) := by
  intro hm
  obtain ⟨F, hF, hd, hS⟩ := exists_blocks_of_isMeagre _ (fun X hX Y hY => jcont_hered hX hY) hm
  obtain ⟨f, hf⟩ := Jcont_meets_perfect hΦ hT hP (blockFamily F hF hd)
  have hinj : Injective fun n => idx (pref f n) := fun a b h => by
    simpa using congrArg List.length (idx_injective h)
  refine hS (range fun n => idx (pref f n)) (infinite_range_of_injective hinj) ?_
  convert hf using 1
  ext x
  simp [PerfectTL.branch, blockFamily]

end StepI

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
