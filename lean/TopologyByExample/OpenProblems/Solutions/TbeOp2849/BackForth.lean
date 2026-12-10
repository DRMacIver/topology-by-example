/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2849.Limit
public import Mathlib.Logic.Equiv.Defs
public import Mathlib.Data.Set.Function

/-!
# Back and forth for submeasures with the extension property

A finite partial bijection `P ⊆ ℕ × ℕ` is *good* for two submeasures `μ` and `ν` if it carries
`μ` to `ν`: `μ (fst '' s) = ν (snd '' s)` for every `s ⊆ P`. If `ν` has the one-point extension
property, every good `P` extends to a good partial bijection whose domain contains any given
point (the forth step). For a single submeasure with the extension property the back step is the
forth step for the inverse relation, and alternating the two steps turns any good `P` into a
permutation of `ℕ` preserving the submeasure and extending `P`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2849

/-- `μ` is a submeasure on all finite subsets of `ℕ`. -/
def IsSubmeasure (μ : Finset ℕ → ℕ) : Prop :=
  μ ∅ = 0 ∧ (∀ A B, A ⊆ B → μ A ≤ μ B) ∧ (∀ A B, μ (A ∪ B) ≤ μ A + μ B)

/-- `ν` has the one-point extension property. -/
def HasExtension (ν : Finset ℕ → ℕ) : Prop :=
  ∀ a w, ExtOK ν a w → ∃ l ∉ a, ∀ B ⊆ a, ν (insert l B) = w B

theorem isSubmeasure_univSubmeasure : IsSubmeasure univSubmeasure :=
  ⟨univSubmeasure_empty, fun _ _ h => univSubmeasure_mono h, univSubmeasure_union⟩

theorem hasExtension_univSubmeasure : HasExtension univSubmeasure :=
  univSubmeasure_extension

/-- A finite partial bijection carrying `μ` to `ν`. -/
def Good (μ ν : Finset ℕ → ℕ) (P : Finset (ℕ × ℕ)) : Prop :=
  Set.InjOn Prod.fst (P : Set (ℕ × ℕ)) ∧ Set.InjOn Prod.snd (P : Set (ℕ × ℕ)) ∧
    ∀ s ⊆ P, μ (s.image Prod.fst) = ν (s.image Prod.snd)

/-- The points related by `P` to points of `C`. -/
def pull (P : Finset (ℕ × ℕ)) (C : Finset ℕ) : Finset ℕ :=
  (P.filter fun q => q.2 ∈ C).image Prod.fst

lemma pull_isSubmeasureOn {μ : Finset ℕ → ℕ} (hμ : IsSubmeasure μ) (P : Finset (ℕ × ℕ))
    (S : Finset ℕ) : IsSubmeasureOn S fun C => μ (pull P C) := by
  refine ⟨by simpa [pull] using hμ.1, fun A B hAB _ => hμ.2.1 _ _ ?_, fun A B _ _ => ?_⟩
  · exact image_subset_image (monotone_filter_right _ fun _ _ h => hAB h)
  · have : pull P (A ∪ B) = pull P A ∪ pull P B := by
      simp only [pull, ← image_union, ← filter_or, mem_union]
    simp only [this]
    exact hμ.2.2 _ _

lemma image_snd_filter {P s : Finset (ℕ × ℕ)} (hP : Set.InjOn Prod.snd (P : Set (ℕ × ℕ)))
    (hs : s ⊆ P) : P.filter (fun q => q.2 ∈ s.image Prod.snd) = s := by
  ext q
  simp only [mem_filter, mem_image]
  constructor
  · rintro ⟨hq, r, hr, he⟩
    rwa [hP (coe_subset.2 hs hr) hq he] at hr
  · exact fun hq => ⟨hs hq, q, hq, rfl⟩

lemma good_value {μ ν : Finset ℕ → ℕ} {P : Finset (ℕ × ℕ)} (h : Good μ ν P) {C : Finset ℕ}
    (hC : C ⊆ P.image Prod.snd) : ν C = μ (pull P C) := by
  have hs : (P.filter fun q => q.2 ∈ C) ⊆ P := filter_subset _ _
  rw [pull, h.2.2 _ hs]
  congr 1
  ext y
  simp only [mem_image, mem_filter]
  constructor
  · intro hy
    obtain ⟨q, hq, rfl⟩ := mem_image.1 (hC hy)
    exact ⟨q, ⟨hq, hy⟩, rfl⟩
  · rintro ⟨q, ⟨-, hq⟩, rfl⟩
    exact hq

/-- The forth step. -/
theorem good_forth {μ ν : Finset ℕ → ℕ} (hμ : IsSubmeasure μ) (hν : HasExtension ν)
    {P : Finset (ℕ × ℕ)} (h : Good μ ν P) {x : ℕ} (hx : x ∉ P.image Prod.fst) :
    ∃ y, Good μ ν (insert (x, y) P) := by
  set a := P.image Prod.snd
  set w : Finset ℕ → ℕ := fun B => μ (insert x (pull P B))
  have hext : ExtOK ν a w := by
    intro z hz
    refine (pull_isSubmeasureOn hμ (insert (x, z) P) _).congr fun C hC => ?_
    have hfree : ∀ q ∈ P, q.2 ≠ z := fun q hq he => hz (mem_image.2 ⟨q, hq, he⟩)
    simp only [extendBy]
    split_ifs with hzC
    · have h1 : pull (insert (x, z) P) C = insert x (pull P C) := by
        simp [pull, filter_insert, hzC, image_insert]
      have h2 : pull P C = pull P (C.erase z) := by
        simp only [pull]
        congr 1
        refine filter_congr fun q hq => ?_
        simp [hfree q hq]
      rw [h1, h2]
    · have h1 : pull (insert (x, z) P) C = pull P C := by
        simp [pull, filter_insert, hzC]
      rw [h1]
      refine (good_value h fun c hc => ?_).symm
      rcases mem_insert.1 (hC hc) with h' | h'
      · exact absurd (h' ▸ hc) hzC
      · exact h'
  obtain ⟨l, hl, hlw⟩ := hν a w hext
  refine ⟨l, ?_, ?_, fun s hs => ?_⟩
  · rw [coe_insert, Set.injOn_insert (fun hm => hx (mem_image.2 ⟨_, hm, rfl⟩))]
    refine ⟨h.1, fun hm => hx ?_⟩
    obtain ⟨q, hq, he⟩ := hm
    exact mem_image.2 ⟨q, hq, he⟩
  · rw [coe_insert, Set.injOn_insert (fun hm => hx (mem_image.2 ⟨_, hm, rfl⟩))]
    refine ⟨h.2.1, fun hm => hl ?_⟩
    obtain ⟨q, hq, he⟩ := hm
    exact mem_image.2 ⟨q, hq, he⟩
  · by_cases hxl : (x, l) ∈ s
    · set s' := s.erase (x, l)
      have hs' : s' ⊆ P := fun q hq => by
        obtain ⟨hne, hqs⟩ := mem_erase.1 hq
        rcases mem_insert.1 (hs hqs) with h' | h'
        · exact absurd h' hne
        · exact h'
      have hss : s = insert (x, l) s' := (insert_erase hxl).symm
      have hB : s'.image Prod.snd ⊆ a := image_subset_image hs'
      rw [hss, image_insert, image_insert, hlw _ hB]
      simp only [w, pull, image_snd_filter h.2.1 hs']
    · exact h.2.2 s ((subset_insert_iff_of_notMem hxl).1 hs)

lemma good_swap {μ ν : Finset ℕ → ℕ} {P : Finset (ℕ × ℕ)} (h : Good μ ν P) :
    Good ν μ (P.image Prod.swap) := by
  refine ⟨?_, ?_, fun s hs => ?_⟩
  · rintro _ hp _ hq he
    simp only [coe_image, Set.mem_image, mem_coe] at hp hq
    obtain ⟨p, hp, rfl⟩ := hp
    obtain ⟨q, hq, rfl⟩ := hq
    rw [h.2.1 hp hq he]
  · rintro _ hp _ hq he
    simp only [coe_image, Set.mem_image, mem_coe] at hp hq
    obtain ⟨p, hp, rfl⟩ := hp
    obtain ⟨q, hq, rfl⟩ := hq
    rw [h.1 hp hq he]
  · have hs' : s.image Prod.swap ⊆ P := by
      intro q hq
      obtain ⟨r, hr, rfl⟩ := mem_image.1 hq
      obtain ⟨p, hp, rfl⟩ := mem_image.1 (hs hr)
      simpa using hp
    have := h.2.2 _ hs'
    simp only [image_image] at this
    exact this.symm

/-- One back-and-forth step: put `k` into both the domain and the range. -/
theorem good_step {ρ : Finset ℕ → ℕ} (hρ : IsSubmeasure ρ) (hE : HasExtension ρ)
    {P : Finset (ℕ × ℕ)} (h : Good ρ ρ P) (k : ℕ) :
    ∃ Q, Good ρ ρ Q ∧ P ⊆ Q ∧ k ∈ Q.image Prod.fst ∧ k ∈ Q.image Prod.snd := by
  have forth : ∀ P, Good ρ ρ P → ∃ Q, Good ρ ρ Q ∧ P ⊆ Q ∧ k ∈ Q.image Prod.fst := by
    intro P h
    by_cases hk : k ∈ P.image Prod.fst
    · exact ⟨P, h, subset_rfl, hk⟩
    · obtain ⟨y, hy⟩ := good_forth hρ hE h hk
      exact ⟨_, hy, subset_insert _ _, mem_image.2 ⟨(k, y), mem_insert_self _ _, rfl⟩⟩
  obtain ⟨Q, hQ, hPQ, hkQ⟩ := forth P h
  obtain ⟨R, hR, hQR, hkR⟩ := forth _ (good_swap hQ)
  refine ⟨R.image Prod.swap, good_swap hR, ?_, ?_, ?_⟩
  · refine hPQ.trans ?_
    intro q hq
    exact mem_image.2 ⟨q.swap, hQR (mem_image.2 ⟨q, hq, rfl⟩), Prod.swap_swap q⟩
  · obtain ⟨q, hq, he⟩ := mem_image.1 hkQ
    refine mem_image.2 ⟨q, ?_, he⟩
    exact mem_image.2 ⟨q.swap, hQR (mem_image.2 ⟨q, hq, rfl⟩), Prod.swap_swap q⟩
  · obtain ⟨q, hq, he⟩ := mem_image.1 hkR
    exact mem_image.2 ⟨q.swap, mem_image.2 ⟨q, hq, rfl⟩, he⟩

/-- A submeasure with the extension property is ultrahomogeneous: every good finite partial
bijection extends to a permutation of `ℕ` preserving the submeasure. -/
theorem exists_perm_of_good {ρ : Finset ℕ → ℕ} (hρ : IsSubmeasure ρ) (hE : HasExtension ρ)
    {P₀ : Finset (ℕ × ℕ)} (h₀ : Good ρ ρ P₀) :
    ∃ σ : Equiv.Perm ℕ, (∀ F : Finset ℕ, ρ (F.image σ) = ρ F) ∧ ∀ q ∈ P₀, σ q.1 = q.2 := by
  classical
  let next : {P // Good ρ ρ P} → ℕ → {P // Good ρ ρ P} := fun P k =>
    ⟨Classical.choose (good_step hρ hE P.property k),
      (Classical.choose_spec (good_step hρ hE P.property k)).1⟩
  have hnext : ∀ P k, P.val ⊆ (next P k).val ∧ k ∈ (next P k).val.image Prod.fst ∧
      k ∈ (next P k).val.image Prod.snd := fun P k =>
    (Classical.choose_spec (good_step hρ hE P.property k)).2
  obtain ⟨seq, hseq0, hseq⟩ : ∃ seq : ℕ → {P // Good ρ ρ P}, (seq 0).val = P₀ ∧
      ∀ k, seq (k + 1) = next (seq k) k :=
    ⟨fun n => Nat.rec ⟨P₀, h₀⟩ (fun k P => next P k) n, rfl, fun _ => rfl⟩
  clear_value next
  have hmono : Monotone fun k => (seq k).val := by
    refine monotone_nat_of_le_succ fun k => ?_
    simp only [hseq]
    exact (hnext _ k).1
  have hdom : ∀ x, ∃ y, (x, y) ∈ (seq (x + 1)).val := fun x => by
    obtain ⟨q, hq, rfl⟩ := mem_image.1 (hseq x ▸ (hnext (seq x) x).2.1)
    exact ⟨q.2, hq⟩
  have hran : ∀ y, ∃ x, (x, y) ∈ (seq (y + 1)).val := fun y => by
    obtain ⟨q, hq, rfl⟩ := mem_image.1 (hseq y ▸ (hnext (seq y) y).2.2)
    exact ⟨q.1, hq⟩
  have hfun : ∀ {x y y' k m : ℕ}, (x, y) ∈ (seq k).val → (x, y') ∈ (seq m).val → y = y' := by
    intro x y y' k m h1 h2
    have := (seq (max k m)).property.1 (mem_coe.2 (hmono (le_max_left k m) h1))
      (mem_coe.2 (hmono (le_max_right k m) h2)) rfl
    exact congrArg Prod.snd this
  have hinj : ∀ {x x' y k m : ℕ}, (x, y) ∈ (seq k).val → (x', y) ∈ (seq m).val → x = x' := by
    intro x x' y k m h1 h2
    have := (seq (max k m)).property.2.1 (mem_coe.2 (hmono (le_max_left k m) h1))
      (mem_coe.2 (hmono (le_max_right k m) h2)) rfl
    exact congrArg Prod.fst this
  choose f hf using hdom
  choose g hg using hran
  have hleft : ∀ x, g (f x) = x := fun x => hinj (hg (f x)) (hf x)
  have hright : ∀ y, f (g y) = y := fun y => hfun (hf (g y)) (hg y)
  let σ : Equiv.Perm ℕ := ⟨f, g, hleft, hright⟩
  refine ⟨σ, fun F => ?_, fun q hq => ?_⟩
  · set s := F.image fun x => (x, f x)
    have hs : s ⊆ (seq (F.sup id + 1)).val := by
      intro q hq
      obtain ⟨x, hx, rfl⟩ := mem_image.1 hq
      exact hmono (Nat.succ_le_succ (le_sup (f := id) hx)) (hf x)
    have := (seq (F.sup id + 1)).property.2.2 s hs
    simp only [s, image_image] at this
    simp only [Function.comp_def, image_id'] at this
    exact this.symm
  · change f q.1 = q.2
    exact hfun (hf q.1) (show (q.1, q.2) ∈ (seq 0).val from hseq0 ▸ hq)

end TopologyByExample.OpenProblems.Solutions.TbeOp2849
