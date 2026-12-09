/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55

/-!
# Independent clopens from a Cantor quotient

Following Theorem 1.4 of Koszmider and Shelah, assign an independent Boolean coordinate to each
finite binary string. A node is marked when its coordinate is true and all its proper prefixes
have false coordinates. Incomparable nodes can be marked simultaneously. The subsequential
completeness property applied along the even levels of a branch yields a clopen separator.
The resulting separators, one per branch, form an independent family.
See *Independent families in Boolean algebras with some separation properties*,
Algebra Universalis 69 (2013), 305–312, DOI 10.1007/s00012-013-0227-2.

This formalization was developed with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology Function Cardinal
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.SubsequentialIndependent

private abbrev Branch := ℕ → Bool
private abbrev Node := (n : ℕ) × (Fin n → Bool)

private noncomputable def number : Node ↪ ℕ :=
  ⟨_, (Countable.exists_injective_nat Node).choose_spec⟩

private def initialNode (a : Branch) (n : ℕ) : Node := ⟨n, fun i => a i⟩

private theorem prefix_eq_len {a b : Branch} {m n : ℕ}
    (h : initialNode a m = initialNode b n) : m = n :=
  congrArg Sigma.fst h

private theorem prefix_eq_bit {a b : Branch} {m n i : ℕ} (h : initialNode a m = initialNode b n)
    (hi : i < m) : a i = b i := by
  obtain rfl := prefix_eq_len h
  have e : (fun j : Fin m => a j) = (fun j : Fin m => b j) :=
    eq_of_heq (Sigma.mk.inj_iff.mp h).2
  exact congrFun e ⟨i, hi⟩

private def marked {K : Type} (f : K → Branch) (a : Branch) (n : ℕ) : Set K :=
  {x | f x (number (initialNode a n)) = true ∧ ∀ i < n, f x (number (initialNode a i)) = false}

private theorem marked_clopen {K : Type} [TopologicalSpace K] {f : K → Branch}
    (hf : Continuous f) (a : Branch) (n : ℕ) : IsClopen (marked f a n) := by
  have h (i : ℕ) (v : Bool) : IsClopen {x : K | f x i = v} :=
    (isClopen_discrete ({v} : Set Bool)).preimage ((continuous_apply i).comp hf)
  have he : marked f a n = {x | f x (number (initialNode a n)) = true} ∩
      ⋂ i ∈ Finset.range n, {x | f x (number (initialNode a i)) = false} := by
    ext x
    simp [marked]
  rw [he]
  exact (h _ _).inter (isClopen_biInter_finset fun _ _ => h _ _)

private theorem disjoint_marked {K : Type} (f : K → Branch) (a : Branch)
    {m n : ℕ} (hmn : m ≠ n) : Disjoint (marked f a m) (marked f a n) := by
  apply Set.disjoint_left.mpr
  intro x hx hy
  rcases lt_or_gt_of_ne hmn with h | h
  · exact Bool.noConfusion (hx.1.symm.trans (hy.2 _ h))
  · exact Bool.noConfusion (hy.1.symm.trans (hx.2 _ h))

private theorem separate (S : Finset Branch) :
    ∃ N : ℕ, ∀ a ∈ S, ∀ b ∈ S, a ≠ b → ∃ i < N, a i ≠ b i := by
  classical
  let d (a b : Branch) := if h : ∃ i, a i ≠ b i then Nat.find h + 1 else 0
  refine ⟨S.sup (fun a => S.sup (d a)), ?_⟩
  intro a ha b hb hne
  have h : ∃ i, a i ≠ b i := Function.ne_iff.mp hne
  refine ⟨Nat.find h, ?_, Nat.find_spec h⟩
  have h1 : d a b ≤ S.sup (d a) := Finset.le_sup hb
  have h2 : S.sup (d a) ≤ S.sup (fun a => S.sup (d a)) :=
    Finset.le_sup (f := fun a => S.sup (d a)) ha
  exact lt_of_lt_of_le (by simp [d, h]) (h1.trans h2)

private theorem simultaneous {K : Type} {f : K → Branch} (hsurj : Surjective f)
    (S : Finset Branch) (N : ℕ)
    (hsep : ∀ a ∈ S, ∀ b ∈ S, a ≠ b → ∃ i < N, a i ≠ b i)
    (L : Branch → ℕ) (hL : ∀ a, N ≤ L a) :
    ∃ x : K, ∀ a ∈ S, x ∈ marked f a (L a) := by
  classical
  let v (i : ℕ) : Bool := decide (∃ a ∈ S, number (initialNode a (L a)) = i)
  obtain ⟨x, hx⟩ := hsurj v
  refine ⟨x, fun a ha => ⟨?_, ?_⟩⟩
  · rw [hx]
    exact decide_eq_true ⟨a, ha, rfl⟩
  · intro k hk
    rw [hx]
    apply decide_eq_false
    rintro ⟨b, hb, he⟩
    have hp := number.injective he
    have hl := prefix_eq_len hp
    by_cases heq : a = b
    · subst b
      omega
    · obtain ⟨i, hi, hab⟩ := hsep a ha b hb heq
      exact hab (prefix_eq_bit hp (hi.trans_le (hL b))).symm

/-- A Cantor quotient and subsequential completeness of the clopens produce a continuum-sized
independent family. -/
theorem independent_of_cantor_quotient {K : Type} [TopologicalSpace K]
    (f : K → ℕ → Bool) (hf : Continuous f) (hsurj : Surjective f)
    (hscp : ∀ U : ℕ → Set K, (∀ n, IsClopen (U n)) →
      Pairwise (fun m n => Disjoint (U m) (U n)) →
      ∃ M : Set ℕ, M.Infinite ∧ IsOpen (closure (⋃ n ∈ M, U n))) :
    ∃ ℐ : Set (Set K), #ℐ = 𝔠 ∧ (∀ U ∈ ℐ, IsClopen U) ∧
      ∀ (F G : Finset (Set K)), (↑F : Set (Set K)) ⊆ ℐ → (↑G : Set (Set K)) ⊆ ℐ →
        Disjoint F G → ((⋂ U ∈ F, U) ∩ (⋂ V ∈ G, Vᶜ)).Nonempty := by
  classical
  have hsel (a : Branch) := hscp (fun n => marked f a (2 * n))
    (fun _ => marked_clopen hf _ _) (fun _ _ h => disjoint_marked _ _ (by omega))
  choose M hM ho using hsel
  let B (a : Branch) := closure (⋃ n ∈ M a, marked f a (2 * n))
  have hp (a : Branch) {n : ℕ} (hn : n ∈ M a) : marked f a (2 * n) ⊆ B a :=
    fun _ hx => subset_closure (mem_iUnion₂.mpr ⟨n, hn, hx⟩)
  have hm (a : Branch) (n : ℕ) : marked f a (2 * n + 1) ⊆ (B a)ᶜ := by
    have hh : (⋃ k ∈ M a, marked f a (2 * k)) ⊆ (marked f a (2 * n + 1))ᶜ := by
      intro x hx
      obtain ⟨k, _, hk⟩ := mem_iUnion₂.mp hx
      exact (Set.disjoint_left.mp (disjoint_marked f a (m := 2 * k) (n := 2 * n + 1) (by omega))) hk
    exact fun _ hx hy => (closure_minimal hh (marked_clopen hf a _).isOpen.isClosed_compl hy) hx
  have realize (S : Finset Branch) (T : Set Branch) :
      ∃ x : K, ∀ a ∈ S, x ∈ B a ↔ a ∈ T := by
    obtain ⟨N, hN⟩ := separate S
    choose q hq hqN using fun a => (hM a).exists_gt N
    let L (a : Branch) := if a ∈ T then 2 * q a else 2 * q a + 1
    obtain ⟨x, hx⟩ := simultaneous hsurj S N hN L (fun a => by
      have := hqN a
      dsimp [L]
      split <;> omega)
    refine ⟨x, fun a ha => ?_⟩
    by_cases ht : a ∈ T
    · exact iff_of_true (hp a (hq a) (by simpa [L, ht] using hx a ha)) ht
    · exact iff_of_false (hm a (q a) (by simpa [L, ht] using hx a ha)) ht
  have hinj : Injective B := by
    intro a b h
    by_contra hab
    obtain ⟨x, hx⟩ := realize {a, b} {a}
    have ha := (hx a (by simp)).mpr (mem_singleton _)
    have hb := (hx b (by simp)).mp (h ▸ ha)
    exact hab (mem_singleton_iff.mp hb).symm
  refine ⟨range B, ?_, ?_, ?_⟩
  · calc
      #(range B) = #Branch := by simpa using Cardinal.mk_range_eq_of_injective hinj
      _ = 𝔠 := by simp [Branch]
  · rintro _ ⟨a, rfl⟩
    exact ⟨isClosed_closure, ho a⟩
  · intro F G hF hG hdisj
    let idx := invFun B
    have hi {U : Set K} (hU : U ∈ range B) : B (idx U) = U := invFun_eq hU
    obtain ⟨x, hx⟩ := realize ((F ∪ G).image idx) {a | B a ∈ F}
    refine ⟨x, mem_iInter₂.mpr (fun U hU => ?_), mem_iInter₂.mpr (fun V hV => ?_)⟩
    · have hy := hx (idx U) (Finset.mem_image_of_mem _ (Finset.mem_union_left _ hU))
      simpa [hi (hF hU)] using hy.mpr (show B (idx U) ∈ F by simpa [hi (hF hU)] using hU)
    · have hy := hx (idx V) (Finset.mem_image_of_mem _ (Finset.mem_union_right _ hV))
      intro hv
      have hVF := hy.mp (show x ∈ B (idx V) by simpa [hi (hG hV)] using hv)
      exact Finset.disjoint_left.mp hdisj (show V ∈ F by simpa [hi (hG hV)] using hVF) hV

end TopologyByExample.OpenProblems.Solutions.SubsequentialIndependent
