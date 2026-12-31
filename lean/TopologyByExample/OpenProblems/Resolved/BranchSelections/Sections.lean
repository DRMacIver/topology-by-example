/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BranchSelections.Prefix

/-!
# Compact sections of clopen comparisons

Code a sequence of clopen sets by its finite prefixes. If each point outside
the limiting set eventually has a neighbourhood disjoint from the tests,
their membership relation extends continuously over each branch point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.BranchSelections

open RecentProgress3Part2 Sum


open TopologyByExample.PsiSpace

variable {X I : Type} [TopologicalSpace X]

/-- A family of open sets approximated from above by a countable collection
of clopen tests. -/
structure Tests (K : I → Set X) where
  /-- The sequence for a given open set. -/
  U : I → ℕ → Set X
  /-- Only countably many tests are used. -/
  small : (⋃ i, range (U i)).Countable
  /-- All tests are clopen. -/
  clopen : ∀ i n, IsClopen (U i n)
  /-- Each limiting set is open. -/
  op : ∀ i, IsOpen (K i)
  /-- Each test contains its limiting open set. -/
  sub : ∀ i n, K i ⊆ U i n
  /-- A neighbourhood of any point outside the limiting set misses all
  sufficiently late tests. -/
  avoid : ∀ i x, x ∉ K i → ∃ V ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint V (U i n)

namespace Prefix

variable {K : I → Set X}

private theorem code_tests (t : Tests K) :
    ∃ (f : I → ℕ → ℕ) (g : ℕ → Set X), (∀ n, IsClopen (g n)) ∧
      ∀ i n, g (f i n) = t.U i n := by
  obtain ⟨g, hg⟩ := (t.small.insert ∅).exists_eq_range (insert_nonempty _ _)
  have h (i : I) (n : ℕ) : t.U i n ∈ range g :=
    hg ▸ mem_insert_of_mem _ (mem_iUnion.mpr ⟨i, mem_range_self n⟩)
  choose f hf using h
  refine ⟨f, g, ?_, hf⟩
  intro n
  have hn : g n ∈ insert ∅ (⋃ i, range (t.U i)) := hg ▸ mem_range_self _
  rcases mem_insert_iff.mp hn with he | he
  · rw [he]
    exact isClopen_empty
  obtain ⟨i, m, hm⟩ := mem_iUnion.mp he
  rw [← hm]
  exact t.clopen _ _

private def last (n : ℕ) : ℕ :=
  ((code.symm n)[(code.symm n).length-1]?).getD 0

private theorem last_eq (f : ℕ → ℕ) (k : ℕ) :
    last (code (words f (k+1))) = f k := by
  unfold last
  rw [Equiv.symm_apply_apply, length_words, Nat.add_sub_cancel, entry (Nat.lt_succ_self _)]
  rfl

private theorem clopen_extend {S : Set (ℕ → ℕ)} {A : Tree S → Set X}
    (h : ∀ n, IsClopen (A (nat n)))
    (ht : ∀ s : S, ∀ x, ∃ V ∈ 𝓝 x, ∀ᶠ w in 𝓝 (tip s), ∀ y ∈ V,
      y ∈ A w ↔ x ∈ A (tip s)) :
    IsClopen {z : X × Tree S | z.1 ∈ A z.2} := by
  have hp (x : X) (w : Tree S) :
      ∀ᶠ z in 𝓝 (x, w), z.1 ∈ A z.2 ↔ x ∈ A w := by
    rcases cases_tree w with ⟨n, rfl⟩ | ⟨s, rfl⟩
    · have hx : ∀ᶠ y in 𝓝 x, y ∈ A (nat n) ↔ x ∈ A (nat n) := by
        by_cases hn : x ∈ A (nat n)
        · exact ((h n).2.eventually_mem hn).mono fun _ hy => iff_of_true hy hn
        · exact ((h n).1.isOpen_compl.eventually_mem hn).mono fun _ hy =>
            iff_of_false hy hn
      filter_upwards [prod_mem_nhds hx ((isOpen_singleton_nat n).mem_nhds rfl)] with z hz
      rw [mem_singleton_iff.mp hz.2]
      exact hz.1
    obtain ⟨V, hV, hw⟩ := ht s x
    filter_upwards [prod_mem_nhds hV hw] with z hz
    exact hz.2 _ hz.1
  constructor
  · apply isOpen_compl_iff.mp
    apply isOpen_iff_mem_nhds.mpr
    rintro ⟨x, w⟩ h
    exact (hp x w).mono fun _ he hx => h (he.mp hx)
  · apply isOpen_iff_mem_nhds.mpr
    rintro ⟨x, w⟩ h
    exact (hp x w).mono fun _ he => he.mpr h

/-- Realize the given family as sections of a clopen relation. -/
theorem realize (t : Tests K) :
    ∃ (S : Set (ℕ → ℕ)) (C : Set (X × Tree S)), IsClopen C ∧
      ∀ i, ∃ p : Tree S, ∀ x, (x, p) ∈ C ↔ x ∈ K i := by
  obtain ⟨f, g, hg, hf⟩ := code_tests t
  let S := range f
  let a (s : S) : I := s.property.choose
  have ha (s : S) : f (a s) = s.val := s.property.choose_spec
  let A : Tree S → Set X
    | .nat n => g (last n)
    | .point b => K (a ⟨b.property.choose, b.property.choose_spec.1⟩)
  have e (s : S) : A (tip s) = K (a s) := by
    let b : trace '' S := ⟨trace s.val, mem_image_of_mem _ s.property⟩
    change K (a ⟨b.property.choose, b.property.choose_spec.1⟩) = _
    exact congrArg (K ∘ a) (Subtype.ext (trace_injective b.property.choose_spec.2))
  have eu (s : S) (n : ℕ) (hn : 0 < n) : A (nat (code (words s.val n))) = t.U (a s) (n-1) := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
    change g (last (code (words s.val (k+1)))) = t.U (a s) k
    rw [last_eq, ← ha s, hf]
  refine ⟨S, {z | z.1 ∈ A z.2}, clopen_extend (A := A) (fun _ => hg _) ?_, ?_⟩
  · intro s x
    rw [e]
    by_cases hx : x ∈ K (a s)
    · refine ⟨K (a s), (t.op _).mem_nhds hx, tail s ?_ ?_⟩
      · exact fun y hy => iff_of_true (e s ▸ hy) hx
      filter_upwards [eventually_gt_atTop 0] with n hn
      rw [eu s n hn]
      exact fun y hy => iff_of_true (t.sub _ _ hy) hx
    obtain ⟨V, hV, ht⟩ := t.avoid _ _ hx
    obtain ⟨m, hm⟩ := eventually_atTop.mp ht
    refine ⟨V, hV, tail s ?_ ?_⟩
    · rw [e]
      exact fun y hy => iff_of_false
        (fun h => disjoint_left.mp (hm m le_rfl) hy (t.sub _ _ h)) hx
    filter_upwards [eventually_gt_atTop m] with n hn
    rw [eu s n (by omega)]
    exact fun y hy => iff_of_false (disjoint_left.mp (hm (n-1) (by omega)) hy) hx
  · intro i
    let s : S := ⟨f i, mem_range_self i⟩
    have sub (i j : I) (h : f i = f j) : K i ⊆ K j := by
      intro x hx
      by_contra hn
      obtain ⟨V, hV, ht⟩ := t.avoid j x hn
      obtain ⟨n, hn⟩ := ht.exists
      have eq : t.U i n = t.U j n := by rw [← hf, h, hf]
      exact disjoint_left.mp hn (mem_of_mem_nhds hV) (eq ▸ t.sub i n hx)
    refine ⟨tip s, fun x => ?_⟩
    change x ∈ A (tip s) ↔ x ∈ K i
    rw [e, subset_antisymm (sub (a s) i (ha _)) (sub i _ (ha s).symm)]

end Prefix

end TopologyByExample.OpenProblems.Resolved.BranchSelections
