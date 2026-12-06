/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.8: a maximal independent family of size the continuum

The item asserts that some maximal independent family has cardinality `𝔠`. Independent families are glossary
notions on `ω`: a family of infinite subsets of `ℕ` is independent in the glossary sense, and it is maximal when no
independent family properly contains it. The statement is therefore an existential claim about families of subsets
of `ℕ`, with `#I = Cardinal.continuum` as the size condition. The book's proof works on an auxiliary countably
infinite set, which is a route to the family rather than part of the statement, so the statement is over `ℕ`.

The proof has three stages. First, an independent family of size `𝔠` is built directly on `ℕ`, by coding the
pairs `(s, A)` of a finite set of naturals `s` and a finite family `A` of finite sets as naturals (this coding is
the countable index set of the book's argument; the book's side condition `A ⊆ 𝒫(s)` is not needed, so it is
dropped). Second, Zorn's lemma extends that family to a maximal independent family. Third, the size is pinned to
`𝔠` from both sides: the family lies inside the infinite subsets of `ℕ`, which have cardinality at most `𝔠`, and it
contains a copy of `𝒫(ℕ)`, which has cardinality `𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-! ### The coding of the index set -/

/-- A countable coding of the pairs `(s, A)` of a finite set of naturals `s` and a finite family `A` of finite sets
of naturals; these pairs form the index set of the independent family. -/
private noncomputable def enc : Finset ℕ × Finset (Finset ℕ) → ℕ :=
  (Countable.exists_injective_nat (Finset ℕ × Finset (Finset ℕ))).choose

private theorem enc_injective : Function.Injective enc :=
  (Countable.exists_injective_nat (Finset ℕ × Finset (Finset ℕ))).choose_spec

/-- The trace of `x` on the finite set `s`, as a finite set. -/
private noncomputable def trace (x : Set ℕ) (s : Finset ℕ) : Finset ℕ := by
  classical
  exact s.filter (· ∈ x)

private theorem coe_trace (x : Set ℕ) (s : Finset ℕ) : (trace x s : Set ℕ) = x ∩ (s : Set ℕ) := by
  classical
  unfold trace
  ext m
  simp [and_comm]

/-- The pairs `(s, A)` with `x ∩ s ∈ A`. -/
private def W (x : Set ℕ) : Set (Finset ℕ × Finset (Finset ℕ)) :=
  {p | ∃ t ∈ p.2, (t : Set ℕ) = x ∩ (p.1 : Set ℕ)}

private theorem mem_W {x : Set ℕ} {p : Finset ℕ × Finset (Finset ℕ)} :
    p ∈ W x ↔ ∃ t ∈ p.2, (t : Set ℕ) = x ∩ (p.1 : Set ℕ) :=
  Iff.rfl

/-- The independent family member attached to `x`: the codes of the pairs in `W x`. -/
private noncomputable def piece (x : Set ℕ) : Set ℕ := enc '' W x

/-- Every trace is determined by the set it is taken from and the set it lives on, so two different sets are
separated by a single point. -/
private theorem piece_injective {x y : Set ℕ} (h : piece x = piece y) : x = y := by
  ext m
  have hm : enc (({m} : Finset ℕ), ({trace x {m}} : Finset (Finset ℕ))) ∈ piece y := by
    rw [← h]
    exact ⟨(({m} : Finset ℕ), ({trace x {m}} : Finset (Finset ℕ))),
      ⟨trace x {m}, Finset.mem_singleton_self _, coe_trace x {m}⟩, rfl⟩
  obtain ⟨q, ⟨t, ht, hte⟩, hq⟩ := hm
  have hq' := enc_injective hq
  subst hq'
  have ht' : t = trace x {m} := by simpa using ht
  subst ht'
  have hte' : x ∩ ((({m} : Finset ℕ)) : Set ℕ) = y ∩ ((({m} : Finset ℕ)) : Set ℕ) := by
    rw [← coe_trace]
    exact hte
  have := Set.ext_iff.mp hte' m
  simpa using this

/-! ### Separation and the key infinite set -/

private theorem mem_infSubsets_nat' (x : Set ℕ) : x ∈ infSubsets (Set.univ : Set ℕ) ↔ x.Infinite :=
  ⟨fun h => ((mem_infSubsets_nat _ _).mp h).2, fun h => (mem_infSubsets_nat _ _).mpr ⟨Set.subset_univ _, h⟩⟩

/-- For finitely many sets on each side of a disjoint pair of finite families, there are infinitely many pairs
lying in the `W`-sets of the first family and outside the `W`-sets of the second. The pairs are
`(insert k s₀, A₀ ∪ insert k [A₀])` for `k` outside a finite set `s₀` that separates the two families. -/
private theorem key_infinite (F G : Finset (Set ℕ)) (hFG : Disjoint F G) :
    {p : Finset ℕ × Finset (Finset ℕ) | (∀ x ∈ F, p ∈ W x) ∧ ∀ y ∈ G, p ∉ W y}.Infinite := by
  classical
  have hsep : ∀ q : Set ℕ × Set ℕ, ∃ m : ℕ, q.1 ≠ q.2 → ¬ (m ∈ q.1 ↔ m ∈ q.2) := by
    intro q
    by_cases h : q.1 = q.2
    · exact ⟨0, fun h' => absurd h h'⟩
    · obtain ⟨m, hm⟩ : ∃ m, ¬ (m ∈ q.1 ↔ m ∈ q.2) := by
        by_contra hc
        push Not at hc
        exact h (Set.ext hc)
      exact ⟨m, fun _ => hm⟩
  choose sep hsep' using hsep
  obtain ⟨s0, hs0⟩ : ∃ s0 : Finset ℕ, ∀ x ∈ F, ∀ y ∈ G, x ∩ (s0 : Set ℕ) ≠ y ∩ (s0 : Set ℕ) := by
    refine ⟨(F ×ˢ G).image sep, fun x hx y hy hxy => ?_⟩
    have hne : x ≠ y := by
      rintro rfl
      exact Finset.disjoint_left.mp hFG hx hy
    have hmem : sep (x, y) ∈ (F ×ˢ G).image sep :=
      Finset.mem_image.mpr ⟨(x, y), Finset.mem_product.mpr ⟨hx, hy⟩, rfl⟩
    have hmS : sep (x, y) ∈ (((F ×ˢ G).image sep : Finset ℕ) : Set ℕ) := Finset.mem_coe.mpr hmem
    have h2 := Set.ext_iff.mp hxy (sep (x, y))
    simp only [Set.mem_inter_iff] at h2
    apply hsep' (x, y) hne
    exact ⟨fun h => (h2.mp ⟨h, hmS⟩).1, fun h => (h2.mpr ⟨h, hmS⟩).1⟩
  -- the pairs indexed by `k`
  set A0 : Finset (Finset ℕ) := F.image (fun x => trace x s0) with hA0
  have hW : ∀ k : ℕ, ∀ x ∈ F, (insert k s0, A0 ∪ A0.image (insert k)) ∈ W x := by
    intro k x hx
    have hT : trace x s0 ∈ A0 := Finset.mem_image.mpr ⟨x, hx, rfl⟩
    by_cases hk : k ∈ x
    · refine mem_W.mpr ⟨insert k (trace x s0), ?_, ?_⟩
      · exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨trace x s0, hT, rfl⟩)
      · ext m
        simp only [Finset.coe_insert, Set.mem_insert_iff, coe_trace, Set.mem_inter_iff]
        constructor
        · rintro (rfl | ⟨h1, h2⟩)
          · exact ⟨hk, Or.inl rfl⟩
          · exact ⟨h1, Or.inr h2⟩
        · rintro ⟨h1, rfl | h2⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨h1, h2⟩
    · refine mem_W.mpr ⟨trace x s0, Finset.mem_union_left _ hT, ?_⟩
      ext m
      simp only [Finset.coe_insert, Set.mem_insert_iff, coe_trace, Set.mem_inter_iff]
      constructor
      · rintro ⟨h1, h2⟩
        exact ⟨h1, Or.inr h2⟩
      · rintro ⟨h1, rfl | h2⟩
        · exact absurd h1 hk
        · exact ⟨h1, h2⟩
  have hnot : ∀ k : ℕ, k ∉ s0 → ∀ y ∈ G, (insert k s0, A0 ∪ A0.image (insert k)) ∉ W y := by
    intro k hk y hy hmem
    obtain ⟨t, ht, hte⟩ := mem_W.mp hmem
    obtain ⟨x, hx, hxs⟩ : ∃ x ∈ F, (t : Set ℕ) ∩ (s0 : Set ℕ) = x ∩ (s0 : Set ℕ) := by
      rcases Finset.mem_union.mp ht with h | h
      · obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp h
        exact ⟨x, hx, by rw [coe_trace, Set.inter_assoc, Set.inter_self]⟩
      · obtain ⟨a, ha, hat⟩ := Finset.mem_image.mp h
        obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp ha
        subst hat
        refine ⟨x, hx, ?_⟩
        ext m
        simp only [Finset.coe_insert, Set.mem_insert_iff, coe_trace, Set.mem_inter_iff]
        constructor
        · rintro ⟨(rfl | ⟨h1, -⟩), h3⟩
          · exact absurd h3 hk
          · exact ⟨h1, h3⟩
        · rintro ⟨h1, h2⟩
          exact ⟨Or.inr ⟨h1, h2⟩, h2⟩
    have hyt : (t : Set ℕ) ∩ (s0 : Set ℕ) = y ∩ (s0 : Set ℕ) := by
      rw [hte]
      ext m
      simp only [Set.mem_inter_iff, Finset.coe_insert, Set.mem_insert_iff]
      constructor
      · rintro ⟨⟨h1, -⟩, h3⟩
        exact ⟨h1, h3⟩
      · rintro ⟨h1, h3⟩
        exact ⟨⟨h1, Or.inr h3⟩, h3⟩
    exact hs0 x hx y hy (hxs.symm.trans hyt)
  have hK : ((s0 : Finset ℕ) : Set ℕ)ᶜ.Infinite := (Finset.finite_toSet s0).infinite_compl
  have hinj : Set.InjOn (fun k : ℕ => (insert k s0, A0 ∪ A0.image (insert k))) (((s0 : Finset ℕ) : Set ℕ)ᶜ) := by
    intro k hk k' hk' h
    have h1 : insert k s0 = insert k' s0 := congrArg Prod.fst h
    have hmem : k ∈ insert k' s0 := h1 ▸ Finset.mem_insert_self k s0
    rcases Finset.mem_insert.mp hmem with h2 | h2
    · exact h2
    · exact absurd h2 hk
  have himg := (Set.infinite_image_iff hinj).mpr hK
  refine himg.mono ?_
  rintro _ ⟨k, hk, rfl⟩
  exact ⟨fun x hx => hW k x hx, fun y hy => hnot k hk y hy⟩

/-- The pieces are infinite. -/
private theorem piece_infinite (x : Set ℕ) : (piece x).Infinite := by
  have h := key_infinite {x} ∅ (Finset.disjoint_empty_right _)
  have hWx : (W x).Infinite := by
    refine h.mono ?_
    intro p hp
    exact hp.1 x (Finset.mem_singleton_self x)
  unfold piece
  exact (Set.infinite_image_iff (fun _ _ _ _ h => enc_injective h)).mpr hWx

/-! ### The independent family -/

/-- The family `{piece x : x ∈ [ω]^ω}` is independent. -/
private theorem indep_piece : IsIndependentFamily (piece '' infSubsets (Set.univ : Set ℕ)) := by
  classical
  unfold IsIndependentFamily
  refine ⟨?_, ?_⟩
  · rintro _ ⟨x, -, rfl⟩
    exact (mem_infSubsets_nat' _).mpr (piece_infinite x)
  · intro I₀ J₀ hI hJ hdisj
    have hall : ∀ z ∈ ((I₀ : Set (Set ℕ)) ∪ (J₀ : Set (Set ℕ))), ∃ x, x ∈ infSubsets (Set.univ : Set ℕ) ∧ piece x = z := by
      intro z hz
      rcases hz with h | h
      · exact hI h
      · exact hJ h
    choose! f _ hfz using hall
    have hFG : Disjoint (I₀.image f) (J₀.image f) := by
      rw [Finset.disjoint_left]
      intro x hxF hxG
      obtain ⟨z1, hz1, rfl⟩ := Finset.mem_image.mp hxF
      obtain ⟨z2, hz2, hz2e⟩ := Finset.mem_image.mp hxG
      have hz : z1 = z2 := by
        calc z1 = piece (f z1) := (hfz z1 (Or.inl (Finset.mem_coe.mpr hz1))).symm
          _ = piece (f z2) := by rw [hz2e]
          _ = z2 := hfz z2 (Or.inr (Finset.mem_coe.mpr hz2))
      subst hz
      exact Finset.disjoint_left.mp hdisj hz1 hz2
    have key := key_infinite (I₀.image f) (J₀.image f) hFG
    refine Set.Infinite.mono ?_ ((Set.infinite_image_iff (fun _ _ _ _ h => enc_injective h)).mpr key)
    rintro _ ⟨p, hp, rfl⟩
    refine ⟨Set.mem_iInter₂.mpr fun z hz => ?_, Set.mem_iInter₂.mpr fun y hy => ?_⟩
    · have hmem : enc p ∈ piece (f z) := ⟨p, hp.1 (f z) (Finset.mem_image_of_mem f hz), rfl⟩
      rwa [hfz z (Or.inl (Finset.mem_coe.mpr hz))] at hmem
    · intro hmem
      have hmem' : enc p ∈ piece (f y) := by
        rw [hfz y (Or.inr (Finset.mem_coe.mpr hy))]
        exact hmem
      obtain ⟨q, hq, hqe⟩ := hmem'
      have hqp := enc_injective hqe
      exact hp.2 (f y) (Finset.mem_image_of_mem f hy) (by rw [← hqp]; exact hq)

/-! ### Extending to a maximal family -/

/-- The union of a nonempty chain of independent families is independent: a finite part of the union lies in one
member of the chain. -/
private theorem sUnion_indep (c : Set (Set (Set ℕ))) (hc : c ⊆ {J | IsIndependentFamily J})
    (hch : IsChain (· ⊆ ·) c) (hne : c.Nonempty) : IsIndependentFamily (⋃₀ c) := by
  classical
  unfold IsIndependentFamily
  refine ⟨fun z hz => ?_, fun I₀ J₀ hI hJ hdisj => ?_⟩
  · obtain ⟨M, hM, hzM⟩ := Set.mem_sUnion.mp hz
    have hMi : IsIndependentFamily M := hc hM
    unfold IsIndependentFamily at hMi
    exact hMi.1 hzM
  · have hdir : DirectedOn (· ⊆ ·) c := hch.directedOn
    have hsub : ((I₀ ∪ J₀ : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ ⋃ i ∈ c, i := by
      rw [← Set.sUnion_eq_biUnion]
      intro z hz
      rcases Finset.mem_union.mp (Finset.mem_coe.mp hz) with h | h
      · exact hI (Finset.mem_coe.mpr h)
      · exact hJ (Finset.mem_coe.mpr h)
    obtain ⟨M, hM, hsM⟩ :=
      DirectedOn.exists_mem_subset_of_finset_subset_biUnion (f := fun i : Set (Set ℕ) => i) hne hdir hsub
    have hMi : IsIndependentFamily M := hc hM
    unfold IsIndependentFamily at hMi
    refine hMi.2 I₀ J₀ ?_ ?_ hdisj
    · intro z hz
      exact hsM (Finset.mem_coe.mpr (Finset.mem_union_left _ (Finset.mem_coe.mp hz)))
    · intro z hz
      exact hsM (Finset.mem_coe.mpr (Finset.mem_union_right _ (Finset.mem_coe.mp hz)))

/-- Every independent family extends to a maximal independent family, by Zorn's lemma. -/
private theorem exists_maximal_extension (I0 : Set (Set ℕ)) (h0 : IsIndependentFamily I0) :
    ∃ M, I0 ⊆ M ∧ IsMaximalIndependentFamily M := by
  obtain ⟨M, hM, hmax⟩ := zorn_subset_nonempty {J : Set (Set ℕ) | IsIndependentFamily J}
    (fun c hc hch hne => ⟨⋃₀ c, sUnion_indep c hc hch hne, fun s hs => Set.subset_sUnion_of_mem hs⟩) I0 h0
  refine ⟨M, hM, ?_⟩
  unfold IsMaximalIndependentFamily
  exact ⟨hmax.prop, fun I' hI' hMI' => le_antisymm (hmax.2 hI' hMI') hMI'⟩

/-! ### The size -/

/-- The set of odd naturals together with the doubles of the elements of `S`. -/
private def oddPlus (S : Set ℕ) : Set ℕ := {m | m % 2 = 1} ∪ (fun n => 2 * n) '' S

private theorem oddPlus_mem (S : Set ℕ) : oddPlus S ∈ infSubsets (Set.univ : Set ℕ) := by
  refine (mem_infSubsets_nat' _).mpr ?_
  refine Set.Infinite.mono (fun m hm => Or.inl hm) ?_
  exact Set.infinite_of_injective_forall_mem (f := fun n : ℕ => 2 * n + 1)
    (fun a b h => by
      have h' : 2 * a + 1 = 2 * b + 1 := h
      omega)
    (fun n => by
      show (2 * n + 1) % 2 = 1
      omega)

private theorem two_mul_mem_oddPlus (S : Set ℕ) (n : ℕ) : 2 * n ∈ oddPlus S ↔ n ∈ S := by
  unfold oddPlus
  constructor
  · rintro (h | ⟨x, hx, hxn⟩)
    · have h' : (2 * n) % 2 = 1 := h
      exact absurd h' (by omega)
    · have h' : 2 * x = 2 * n := hxn
      rwa [show x = n by omega] at hx
  · intro h
    exact Or.inr ⟨n, h, rfl⟩

/-- Halbeisen 9.8. Some maximal independent family of subsets of `ℕ` has cardinality `𝔠`. -/
theorem exists_maximal_independent_family_card_continuum :
    ∃ I : Set (Set ℕ), IsMaximalIndependentFamily I ∧ #I = Cardinal.continuum := by
  obtain ⟨M, hM0, hmax⟩ := exists_maximal_extension _ indep_piece
  refine ⟨M, hmax, le_antisymm ?_ ?_⟩
  · obtain ⟨⟨hMsub, -⟩, -⟩ := hmax
    exact (Cardinal.mk_le_mk_of_subset hMsub).trans mk_infSubsets_le_continuum
  · have hg : Function.Injective (fun S : Set ℕ => (⟨piece (oddPlus S), hM0 ⟨oddPlus S, oddPlus_mem S, rfl⟩⟩ : M)) := by
      intro S T h
      have h1 : piece (oddPlus S) = piece (oddPlus T) := congrArg Subtype.val h
      have h2 : oddPlus S = oddPlus T := piece_injective h1
      ext n
      rw [← two_mul_mem_oddPlus S n, ← two_mul_mem_oddPlus T n, h2]
    calc Cardinal.continuum = #(Set ℕ) := Cardinal.mk_set_nat.symm
      _ ≤ #M := Cardinal.mk_le_of_injective hg

end Halbeisen
