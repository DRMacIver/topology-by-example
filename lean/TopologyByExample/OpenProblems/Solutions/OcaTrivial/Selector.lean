/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.SelectorCode
public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.SelectorGreedy

/-!
# The selector dichotomy under `OCA#`

We prove `selector_dichotomy`: under `OCA#`, every family `F` of pairs `(g, A)` with
`g : ℕ → P(ℕ)` and `A ⊆ ℕ` either is covered by countably many pieces inside each of which the
sets `diffSet p q` have uniformly bounded size, or contains an uncountable subfamily, indexed by
`Z ⊆ 2^ℕ`, together with a perfect tree-like almost disjoint family `𝒥` such that `diffSet`
of any two distinct members meets every branch of `𝒥`.

This is Proposition 3.7 of B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms between
reduced products*, arXiv:2307.06731 (preprint), in our coding. We apply `OCA#` to `F` with the
colouring `selV` of `SelectorCode`. The first alternative of `OCA#` gives the cover. From the
second we get, for each meet `s` of two distinct elements of `Z`, a set `A s` of `selN |s|`
points lying in `diffSet` of every pair with meet `s`. DFV pass to a tree-like family through
their Lemma 3.8; we instead choose greedily pairwise disjoint `B s ⊆ A s` of size `2 ^ |s|`
(`exists_disjoint_subsets_tree`), list `B s` as `k s t` for the strings `t` of length `|s|`, and
let the piece of `𝒥` at `t` be `{k s t : s a meet, |s| = |t|}`. Every branch meets every `B s`,
and it is infinite because the set of meets is infinite (an infinite `Z` cannot have only
finitely many meets) and the `B s` are pairwise disjoint. The constants, the greedy choice and
this way of building `𝒥` are our own; the result is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-- An infinite `Z ⊆ 2^ℕ` has infinitely many meets `pref a (delta a b)`. -/
lemma infinite_meets {Z : Set (ℕ → Bool)} (hZ : Z.Infinite) :
    {s | ∃ a ∈ Z, ∃ b ∈ Z, a ≠ b ∧ s = pref a (delta a b)}.Infinite := by
  intro hfin
  obtain ⟨L, hL⟩ := (hfin.image List.length).bddAbove
  obtain ⟨a, ha, b, hb, hab, heq⟩ := hZ.exists_ne_map_eq_of_mapsTo
    (f := fun a => pref a (L + 1)) (t := {l | l.length = L + 1})
    (fun a _ => length_pref a (L + 1)) (List.finite_length_eq Bool (L + 1))
  have h1 : L + 1 ≤ delta a b := le_delta hab (pref_eq_pref_iff.1 heq)
  have h2 : (pref a (delta a b)).length ≤ L := hL ⟨_, ⟨a, ha, b, hb, hab, rfl⟩, rfl⟩
  rw [length_pref] at h2
  omega

/-- The second alternative of `OCA#` for the selector colouring yields a perfect tree-like
family whose branches meet all the sets `diffSet`. -/
lemma selector_tree {F : Set ((ℕ → Set ℕ) × Set ℕ)} {Z : Set (ℕ → Bool)}
    (f : (ℕ → Bool) → F) (ρ : List Bool → ℕ) (hZ : ¬ Z.Countable)
    (hV : ∀ a ∈ Z, ∀ b ∈ Z, a ≠ b → (f a, f b) ∈ selV F (delta a b) (ρ (pref a (delta a b)))) :
    ∃ 𝒥 : PerfectTL, ∀ x ∈ Z, ∀ y ∈ Z, x ≠ y → ∀ h : ℕ → Bool,
      (diffSet (f x).val (f y).val ∩ 𝒥.branch h).Nonempty := by
  classical
  set M : Set (List Bool) := {s | ∃ a ∈ Z, ∃ b ∈ Z, a ≠ b ∧ s = pref a (delta a b)} with hMdef
  let A : List Bool → Finset ℕ := fun s => ((selList (ρ s)).map Prod.fst).toFinset
  have hAZ : ∀ a ∈ Z, ∀ b ∈ Z, a ≠ b →
      (↑(A (pref a (delta a b))) : Set ℕ) ⊆ diffSet (f a).val (f b).val ∧
        (A (pref a (delta a b))).card = selN (delta a b) :=
    fun a ha b hb hab => selV_finset F (hV a ha b hb hab)
  have hAcard : ∀ s ∈ M, (A s).card = selN s.length := by
    rintro s ⟨a, ha, b, hb, hab, rfl⟩
    rw [length_pref]
    exact (hAZ a ha b hb hab).2
  obtain ⟨B, hBA, hBc, hBd⟩ := exists_disjoint_subsets_tree M A (fun s hs => by
    rw [hAcard s hs]
    unfold selN
    omega)
  -- enumerate `B s` by the strings of length `|s|`
  let k : List Bool → List Bool → ℕ := fun s t =>
    if h : (B s).card = 2 ^ s.length ∧ t.length = s.length then
      (B s).orderEmbOfFin h.1 ⟨idx t - 2 ^ t.length, by
        have h1 := idx_lt t
        have h2 := two_pow_le_idx t
        rw [pow_succ, h.2] at h1
        rw [h.2] at h2 ⊢
        omega⟩
    else 0
  have hk_mem : ∀ s ∈ M, ∀ t : List Bool, t.length = s.length → k s t ∈ B s := by
    intro s hs t ht
    have h : (B s).card = 2 ^ s.length ∧ t.length = s.length := ⟨hBc s hs, ht⟩
    simp only [k, dite_eq_left_of_eq_true (eq_true h)]
    exact Finset.orderEmbOfFin_mem _ _ _
  have hk_inj : ∀ s ∈ M, ∀ t t' : List Bool, t.length = s.length → t'.length = s.length →
      k s t = k s t' → t = t' := by
    intro s hs t t' ht ht' hkk
    have h : (B s).card = 2 ^ s.length ∧ t.length = s.length := ⟨hBc s hs, ht⟩
    have h' : (B s).card = 2 ^ s.length ∧ t'.length = s.length := ⟨hBc s hs, ht'⟩
    simp only [k, dite_eq_left_of_eq_true (eq_true h), dite_eq_left_of_eq_true (eq_true h')]
      at hkk
    have hfin := Fin.mk.inj_iff.1 (((B s).orderEmbOfFin h.1).injective hkk)
    have h1 := two_pow_le_idx t
    have h2 := two_pow_le_idx t'
    rw [ht] at h1 hfin
    rw [ht'] at h2 hfin
    exact idx_injective (by omega)
  -- two meets whose `B`-sets share a point coincide
  have hB_eq : ∀ s s' : List Bool, ∀ m, m ∈ B s → m ∈ B s' → s = s' := by
    intro s s' m hm hm'
    by_contra hne
    exact Finset.disjoint_left.1 (hBd hne) hm hm'
  let J : List Bool → Set ℕ := fun t => {m | ∃ s ∈ M, s.length = t.length ∧ k s t = m}
  have hJfin : ∀ t, (J t).Finite := by
    intro t
    refine ((List.finite_length_eq Bool t.length).image fun s => k s t).subset ?_
    rintro m ⟨s, -, hs, rfl⟩
    exact ⟨s, hs, rfl⟩
  have hJdisj : Pairwise (Disjoint on J) := by
    intro t t' htt'
    refine Set.disjoint_left.2 ?_
    rintro m ⟨s, hs, hst, rfl⟩ ⟨s', hs', hst', hm⟩
    have hss' : s' = s := hB_eq s' s _ (hm ▸ hk_mem s' hs' t' hst'.symm) (hk_mem s hs t hst.symm)
    subst hss'
    exact htt' (hk_inj s' hs t t' hst.symm hst'.symm hm.symm)
  have hMinf : M.Infinite := infinite_meets fun h => hZ h.countable
  have hbranch : ∀ h : ℕ → Bool, ∀ s ∈ M, k s (pref h s.length) ∈ ⋃ n, J (pref h n) := by
    intro h s hs
    exact mem_iUnion.2 ⟨s.length, s, hs, (length_pref h _).symm, rfl⟩
  refine ⟨⟨J, hJfin, hJdisj, fun h => ?_⟩, ?_⟩
  · refine Set.Infinite.mono ?_ (hMinf.image (f := fun s => k s (pref h s.length)) ?_)
    · rintro m ⟨s, hs, rfl⟩
      exact hbranch h s hs
    · intro s hs s' hs' hss'
      have e : k s (pref h s.length) = k s' (pref h s'.length) := hss'
      refine hB_eq s s' _ (hk_mem s hs _ (length_pref h _)) ?_
      rw [e]
      exact hk_mem s' hs' _ (length_pref h _)
  · intro x hx y hy hxy h
    have hs : pref x (delta x y) ∈ M := ⟨x, hx, y, hy, hxy, rfl⟩
    refine ⟨k (pref x (delta x y)) (pref h (pref x (delta x y)).length), ?_, ?_⟩
    · exact (hAZ x hx y hy hxy).1 (Finset.mem_coe.2 (hBA _ (hk_mem _ hs _ (length_pref h _))))
    · exact hbranch h _ hs

/-- **Selector dichotomy** (De Bondt–Farah–Vignati, Proposition 3.7, in our coding). Under
`OCA#`, a family `F` of pairs `(g, A)` is either covered by countably many pieces on which the
sets `diffSet p q` have bounded size, or has an uncountable subfamily indexed by `Z ⊆ 2^ℕ` and
a perfect tree-like family `𝒥` such that the `diffSet` of any two distinct members meets every
branch of `𝒥`. -/
theorem selector_dichotomy (hO : OCASharp) (F : Set ((ℕ → Set ℕ) × Set ℕ)) :
    (∃ C : ℕ → Set ((ℕ → Set ℕ) × Set ℕ), F ⊆ ⋃ n, C n ∧ ∀ n, ∃ N : ℕ, ∀ p ∈ C n, ∀ q ∈ C n,
      ∀ S : Finset ℕ, (↑S : Set ℕ) ⊆ diffSet p q → S.card ≤ N) ∨
    (∃ (Z : Set (ℕ → Bool)) (f : (ℕ → Bool) → (ℕ → Set ℕ) × Set ℕ) (𝒥 : PerfectTL),
      ¬ Z.Countable ∧ (∀ z ∈ Z, f z ∈ F) ∧ ∀ x ∈ Z, ∀ y ∈ Z, x ≠ y → ∀ h : ℕ → Bool,
        (diffSet (f x) (f y) ∩ 𝒥.branch h).Nonempty) := by
  rcases hO F inferInstance inferInstance (selV F) (isOpen_selV F) (selV_symm F)
      (selV_irrefl F) (selV_antitone F) with ⟨C, hCU, hCfree⟩ | ⟨Z, f, ρ, hZ, -, hV⟩
  · refine Or.inl ⟨fun n => Subtype.val '' C n, fun p hp => ?_, fun n => ⟨selN n - 1, ?_⟩⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.1 (hCU ▸ mem_univ (⟨p, hp⟩ : F))
      exact mem_iUnion.2 ⟨n, ⟨p, hp⟩, hn, rfl⟩
    · rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ S hS
      by_contra hc
      obtain ⟨k, hk⟩ := (exists_selV_iff F (n := n)).2 ⟨S, hS, by omega⟩
      exact hCfree n p hp q hq k hk
  · obtain ⟨𝒥, h𝒥⟩ := selector_tree f ρ hZ hV
    exact Or.inr ⟨Z, fun z => (f z).val, 𝒥, hZ, fun z _ => (f z).property, h𝒥⟩

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
