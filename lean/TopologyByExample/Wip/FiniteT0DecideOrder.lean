/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.FiniteT0
public import TopologyByExample.Theorems.FinitePosetDimension
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# Order tests for further properties of finite T₀ spaces

For a partial order with the topology of upper sets, almost discreteness, biconnectedness and
the existence of a dispersion point are read off the order, and for finite T₀ spaces unique
homogeneity is read off the cardinality.

## Main results

* `TopologyByExample.FinitePoset.almostDiscreteSpace_iff_isMax`: exactly one point is not
  maximal.
* `TopologyByExample.FinitePoset.uniquelyHomogeneousSpace_iff`: a finite T₀ space is uniquely
  homogeneous exactly when it is discrete with at most two points.
* `TopologyByExample.FinitePoset.exists_lt_of_isPreconnected`: a preconnected set with two
  points contains two distinct comparable points.
* `TopologyByExample.FinitePoset.hasDispersionPoint_iff`: a dispersion point is a point lying
  in every strict comparability.
* `TopologyByExample.FinitePoset.biconnectedSpace_iff`: a finite connected space is
  biconnected exactly when it has at most three points or some point lies in every strict
  comparability.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

section UpperSet

variable {X : Type*} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]

/-- Almost discreteness of the upper set topology: exactly one point is not maximal. -/
theorem almostDiscreteSpace_iff_isMax :
    AlmostDiscreteSpace X ↔ ∃ p : X, ¬IsMax p ∧ ∀ x, x ≠ p → IsMax x := by
  simp only [almostDiscreteSpace_iff, FiniteT0.isOpen_singleton_iff_isMax]

/-- Two comparable points form a preconnected set. -/
theorem isPreconnected_pair_of_le {a b : X} (h : a ≤ b) : IsPreconnected ({a, b} : Set X) := by
  have hsub : ({a, b} : Set X) ⊆ closure {b} := by
    rw [Topology.IsUpperSet.closure_eq_lowerClosure]
    rintro x (rfl | rfl) <;> simp [h]
  exact isPreconnected_singleton.subset_closure (by simp) hsub

/-- Two comparable points, in either order, form a preconnected set. -/
theorem isPreconnected_pair_of_le_or_le {a b : X} (h : a ≤ b ∨ b ≤ a) :
    IsPreconnected ({a, b} : Set X) := by
  rcases h with h | h
  · exact isPreconnected_pair_of_le h
  · rw [pair_comm]
    exact isPreconnected_pair_of_le h

/-- A preconnected set with two distinct points contains two distinct comparable points. -/
theorem exists_lt_of_isPreconnected {s : Set X} (hs : IsPreconnected s) {a b : X} (ha : a ∈ s)
    (hb : b ∈ s) (hab : a ≠ b) : ∃ c ∈ s, ∃ d ∈ s, c < d := by
  by_contra hno
  push Not at hno
  have hU : IsOpen (Ici a) :=
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici a)
  have hV : IsOpen {z | ∃ c ∈ s, c ≠ a ∧ c ≤ z} :=
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
      fun x y hxy ⟨c, hc, hca, hcx⟩ ↦ ⟨c, hc, hca, hcx.trans hxy⟩
  have hcover : s ⊆ Ici a ∪ {z | ∃ c ∈ s, c ≠ a ∧ c ≤ z} := by
    intro z hz
    by_cases h : z = a
    · exact Or.inl (h ▸ le_refl a)
    · exact Or.inr ⟨z, hz, h, le_rfl⟩
  obtain ⟨z, hzs, hza, c, hc, hca, hcz⟩ :=
    hs _ _ hU hV hcover ⟨a, ha, le_refl a⟩ ⟨b, hb, b, hb, hab.symm, le_rfl⟩
  have haz : a = z := by
    by_contra h
    exact hno a ha z hzs (lt_of_le_of_ne hza h)
  subst haz
  exact hno c hc a hzs (lt_of_le_of_ne hcz hca)

/-- The complement of a point is totally disconnected exactly when every strict comparability
involves that point. -/
theorem isTotallyDisconnected_compl_singleton_iff {p : X} :
    IsTotallyDisconnected ({p}ᶜ : Set X) ↔ ∀ x y : X, x ≠ p → y ≠ p → x ≤ y → x = y := by
  constructor
  · intro h x y hx hy hxy
    have := h {x, y} (insert_subset_iff.mpr ⟨hx, singleton_subset_iff.mpr hy⟩)
      (isPreconnected_pair_of_le hxy)
    exact this (mem_insert x {y}) (mem_insert_of_mem x rfl)
  · intro h t ht htc a ha b hb
    by_contra hab
    obtain ⟨c, hc, d, hd, hcd⟩ := exists_lt_of_isPreconnected htc ha hb hab
    exact hcd.ne (h c d (by simpa using ht hc) (by simpa using ht hd) hcd.le)

/-- A dispersion point of the upper set topology of a connected order is a point involved in
every strict comparability. -/
theorem hasDispersionPoint_iff :
    HasDispersionPoint X ↔
      PreconnectedSpace X ∧ ∃ p : X, ∀ x y : X, x ≠ p → y ≠ p → x ≤ y → x = y := by
  constructor
  · intro h
    obtain ⟨p, hp⟩ := h.exists_point
    exact ⟨h.toPreconnectedSpace, p, isTotallyDisconnected_compl_singleton_iff.mp hp⟩
  · rintro ⟨hc, p, hp⟩
    exact { toPreconnectedSpace := hc,
            exists_point := ⟨p, isTotallyDisconnected_compl_singleton_iff.mpr hp⟩ }

/-- In a connected upper set topology, the union of two disjoint preconnected sets, the first
nonempty, extends to a partition of the space into two preconnected sets. -/
theorem exists_preconnected_partition [Finite X] [PreconnectedSpace X] {A B : Set X}
    (hA : IsPreconnected A) (hB : IsPreconnected B) (hAB : Disjoint A B) (hAne : A.Nonempty) :
    ∃ A' B' : Set X, A ⊆ A' ∧ B ⊆ B' ∧ IsPreconnected A' ∧ IsPreconnected B' ∧
      Disjoint A' B' ∧ A' ∪ B' = univ := by
  induction h : (A ∪ B)ᶜ.ncard using Nat.strong_induction_on generalizing A B with
  | _ k ih =>
  by_cases hfull : A ∪ B = univ
  · exact ⟨A, B, subset_rfl, subset_rfl, hA, hB, hAB, hfull⟩
  obtain ⟨x, hx, y, hy, hxy⟩ : ∃ x ∉ A ∪ B, ∃ y ∈ A ∪ B, x ≤ y ∨ y ≤ x := by
    by_contra hno
    push Not at hno
    have hopen : IsOpen (A ∪ B) := by
      refine Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun a b hab ha ↦ ?_
      by_contra hb
      exact (hno b hb a ha).2 hab
    have hclosed : IsClosed (A ∪ B) := by
      refine Topology.IsUpperSet.isClosed_iff_isLower.mpr fun a b hab ha ↦ ?_
      by_contra hb
      exact (hno b hb a ha).1 hab
    rcases isClopen_iff.mp ⟨hclosed, hopen⟩ with h | h
    · obtain ⟨a, ha⟩ := hAne
      exact (h ▸ Or.inl ha : a ∈ (∅ : Set X))
    · exact hfull h
  have hpair := isPreconnected_pair_of_le_or_le hxy
  have hlt (A' : Set X) (hA' : A ∪ B ⊆ A') (hxA' : x ∈ A') : A'ᶜ.ncard < k := by
    rw [← h]
    refine Set.ncard_lt_ncard ?_ (Set.toFinite _)
    refine ⟨compl_subset_compl.mpr hA', fun hsub ↦ ?_⟩
    exact hsub hx hxA'
  have hxA : x ∉ A := fun h ↦ hx (Or.inl h)
  have hxB : x ∉ B := fun h ↦ hx (Or.inr h)
  rcases hy with hyA | hyB
  · have hA2 : IsPreconnected (A ∪ {x, y}) := hA.union y hyA (by simp) hpair
    have hdisj : Disjoint (A ∪ {x, y}) B := by
      refine disjoint_union_left.mpr ⟨hAB, ?_⟩
      rw [disjoint_insert_left, disjoint_singleton_left]
      exact ⟨hxB, hAB.notMem_of_mem_left hyA⟩
    obtain ⟨A', B', h1, h2, h3, h4, h5, h6⟩ :=
      ih _ (hlt _ (by intro z hz; rcases hz with hz | hz <;> simp [hz]) (by simp))
        hA2 hB hdisj (hAne.mono subset_union_left) rfl
    exact ⟨A', B', subset_union_left.trans h1, h2, h3, h4, h5, h6⟩
  · have hB2 : IsPreconnected (B ∪ {x, y}) := hB.union y hyB (by simp) hpair
    have hdisj : Disjoint A (B ∪ {x, y}) := by
      refine disjoint_union_right.mpr ⟨hAB, ?_⟩
      rw [disjoint_insert_right, disjoint_singleton_right]
      exact ⟨hxA, hAB.symm.notMem_of_mem_left hyB⟩
    obtain ⟨A', B', h1, h2, h3, h4, h5, h6⟩ :=
      ih _ (hlt _ (by intro z hz; rcases hz with hz | hz <;> simp [hz]) (by simp))
        hA hB2 hdisj hAne rfl
    exact ⟨A', B', h1, subset_union_left.trans h2, h3, h4, h5, h6⟩

/-- A symmetric irreflexive relation in which no point meets every related pair, every point is
related to some point, and there are at least four points, has two disjoint related pairs. -/
theorem exists_disjoint_pairs {α : Type*} (R : α → α → Prop) (hsymm : ∀ x y, R x y → R y x)
    (hirr : ∀ x, ¬R x x) (hstar : ∀ p, ∃ x y, R x y ∧ x ≠ p ∧ y ≠ p)
    (hiso : ∀ v, ∃ w, R v w) (h4 : ∀ a b c : α, ∃ v, v ≠ a ∧ v ≠ b ∧ v ≠ c) (x₀ : α) :
    ∃ a b c d, R a b ∧ R c d ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d := by
  by_contra H
  have hmeet : ∀ a b c d, R a b → R c d → a = c ∨ a = d ∨ b = c ∨ b = d := by
    intro a b c d hab hcd
    by_contra hne
    push Not at hne
    exact H ⟨a, b, c, d, hab, hcd, hne.1, hne.2.1, hne.2.2.1, hne.2.2.2⟩
  have hne : ∀ x y, R x y → x ≠ y := fun x y h e ↦ hirr x (e ▸ h)
  obtain ⟨a, b, hab, -, -⟩ := hstar x₀
  -- an edge `b c` avoiding `a`
  obtain ⟨c, hbc, hca⟩ : ∃ c, R b c ∧ c ≠ a := by
    obtain ⟨x, y, hxy, hxa, hya⟩ := hstar a
    rcases hmeet a b x y hab hxy with h | h | h | h
    · exact absurd h.symm hxa
    · exact absurd h.symm hya
    · subst h; exact ⟨y, hxy, hya⟩
    · subst h; exact ⟨x, hsymm _ _ hxy, hxa⟩
  -- an edge `a d` avoiding `b`; it must be `a c`
  have hac : R a c := by
    obtain ⟨x, y, hxy, hxb, hyb⟩ := hstar b
    have hab' := hne a b hab
    have hbc' := hne b c hbc
    rcases hmeet a b x y hab hxy with h | h | h | h
    · subst h
      rcases hmeet b c a y hbc hxy with h' | h' | h' | h'
      · exact absurd h' hab'.symm
      · exact absurd h'.symm hyb
      · exact absurd h' hca
      · exact h' ▸ hxy
    · subst h
      rcases hmeet b c x a hbc hxy with h' | h' | h' | h'
      · exact absurd h'.symm hxb
      · exact absurd h' hab'.symm
      · exact h' ▸ hsymm _ _ hxy
      · exact absurd h' hca
    · exact absurd h.symm hxb
    · exact absurd h.symm hyb
  obtain ⟨v, hva, hvb, hvc⟩ := h4 a b c
  obtain ⟨w, hvw⟩ := hiso v
  have h1 := hmeet a b v w hab hvw
  have h2 := hmeet b c v w hbc hvw
  have h3 := hmeet a c v w hac hvw
  have := hne a b hab
  have := hne b c hbc
  have := hne a c hac
  grind

/-- A finite connected upper set topology is biconnected exactly when it has at most three
points or some point is involved in every strict comparability. -/
theorem biconnectedSpace_iff [Finite X] :
    BiconnectedSpace X ↔ PreconnectedSpace X ∧
      (Nat.card X ≤ 3 ∨ ∃ p : X, ∀ x y : X, x ≠ p → y ≠ p → x ≤ y → x = y) := by
  classical
  have _ := Fintype.ofFinite X
  constructor
  · intro hb
    refine ⟨hb.toPreconnectedSpace, ?_⟩
    by_contra hno
    push Not at hno
    obtain ⟨h4, hstar⟩ := hno
    let R : X → X → Prop := fun x y ↦ x ≠ y ∧ (x ≤ y ∨ y ≤ x)
    have hfour : ∀ a b c : X, ∃ v, v ≠ a ∧ v ≠ b ∧ v ≠ c := by
      intro a b c
      by_contra hv
      push Not at hv
      have hsub : (Finset.univ : Finset X) ⊆ {a, b, c} := fun v _ ↦ by
        by_cases h1 : v = a
        · simp [h1]
        by_cases h2 : v = b
        · simp [h2]
        simp [hv v h1 h2]
      have := (Finset.card_le_card hsub).trans Finset.card_le_three
      rw [Finset.card_univ, ← Nat.card_eq_fintype_card] at this
      omega
    have hiso : ∀ v : X, ∃ w, R v w := by
      intro v
      by_contra hw
      push Not at hw
      have hopen : IsOpen ({v} : Set X) := by
        refine Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun a b hab ha ↦ ?_
        rw [mem_singleton_iff] at ha ⊢
        subst ha
        by_contra hb
        exact hw b ⟨Ne.symm hb, Or.inl hab⟩
      have hclosed : IsClosed ({v} : Set X) := by
        refine Topology.IsUpperSet.isClosed_iff_isLower.mpr fun a b hab ha ↦ ?_
        rw [mem_singleton_iff] at ha ⊢
        subst ha
        by_contra hb
        exact hw b ⟨Ne.symm hb, Or.inr hab⟩
      rcases isClopen_iff.mp ⟨hclosed, hopen⟩ with h | h
      · exact (singleton_nonempty v).ne_empty h
      · obtain ⟨a, -, -, ha⟩ := hfour v v v
        exact ha (h ▸ mem_univ a : a ∈ ({v} : Set X))
    obtain ⟨x₀⟩ : Nonempty X := Finite.card_pos_iff.mp (by omega)
    obtain ⟨a, b, c, d, hab, hcd, hac, had, hbc, hbd⟩ := exists_disjoint_pairs R
      (fun x y h ↦ ⟨h.1.symm, h.2.symm⟩) (fun x h ↦ h.1 rfl)
      (fun p ↦ by
        obtain ⟨x, y, hx, hy, hxy, hne⟩ := hstar p
        exact ⟨x, y, ⟨hne, Or.inl hxy⟩, hx, hy⟩)
      hiso hfour x₀
    have hdisj : Disjoint ({a, b} : Set X) {c, d} := by
      simp [Ne.symm hac, Ne.symm had, Ne.symm hbc, Ne.symm hbd]
    obtain ⟨A', B', h1, h2, h3, h4', h5, h6⟩ := exists_preconnected_partition
      (isPreconnected_pair_of_le_or_le hab.2) (isPreconnected_pair_of_le_or_le hcd.2) hdisj
      (insert_nonempty a {b})
    rcases hb.partition_subsingleton A' B' h3 h4' h5 h6 with h | h
    · exact hab.1 (h (h1 (mem_insert a {b})) (h1 (mem_insert_of_mem a rfl)))
    · exact hcd.1 (h (h2 (mem_insert c {d})) (h2 (mem_insert_of_mem c rfl)))
  · rintro ⟨hc, h⟩
    refine { toPreconnectedSpace := hc, partition_subsingleton := fun s t hs ht hst _ ↦ ?_ }
    by_contra hne
    rw [not_or, Set.not_subsingleton_iff, Set.not_subsingleton_iff] at hne
    obtain ⟨⟨a, ha, b, hb, hab⟩, ⟨c, hc', d, hd, hcd⟩⟩ := hne
    rcases h with h | ⟨p, hp⟩
    · have hac : a ≠ c := fun e ↦ hst.notMem_of_mem_left ha (e ▸ hc')
      have had : a ≠ d := fun e ↦ hst.notMem_of_mem_left ha (e ▸ hd)
      have hbc : b ≠ c := fun e ↦ hst.notMem_of_mem_left hb (e ▸ hc')
      have hbd : b ≠ d := fun e ↦ hst.notMem_of_mem_left hb (e ▸ hd)
      have hcard : ({a, b, c, d} : Finset X).card = 4 := by
        rw [Finset.card_insert_of_notMem (by simp [hab, hac, had]),
          Finset.card_insert_of_notMem (by simp [hbc, hbd]), Finset.card_pair hcd]
      have := hcard ▸ Finset.card_le_univ ({a, b, c, d} : Finset X)
      rw [← Nat.card_eq_fintype_card] at this
      omega
    · have hmem (u : Set X) (hu : IsPreconnected u) (x y : X) (hx : x ∈ u) (hy : y ∈ u)
          (hxy : x ≠ y) : p ∈ u := by
        obtain ⟨e, he, f, hf, hef⟩ := exists_lt_of_isPreconnected hu hx hy hxy
        by_contra hpu
        exact hef.ne (hp e f (fun h ↦ hpu (h ▸ he)) (fun h ↦ hpu (h ▸ hf)) hef.le)
      exact hst.notMem_of_mem_left (hmem s hs a b ha hb hab) (hmem t ht c d hc' hd hcd)

end UpperSet

section Topological

variable {X : Type*} [TopologicalSpace X] [T0Space X] [Finite X]

/-- A finite T₀ space is uniquely homogeneous exactly when it is discrete with at most two
points. -/
theorem uniquelyHomogeneousSpace_iff :
    UniquelyHomogeneousSpace X ↔ DiscreteTopology X ∧ Nat.card X ≤ 2 := by
  classical
  constructor
  · intro h
    have hhom : HomogeneousSpace X := ⟨fun x y ↦ (h.out x y).exists⟩
    have hd := FiniteT0.homogeneousSpace_iff_discreteTopology.mp hhom
    refine ⟨hd, ?_⟩
    by_contra hc
    push Not at hc
    rw [← Set.ncard_univ, Set.two_lt_ncard_iff] at hc
    obtain ⟨x, y, z, -, -, -, hxy, hxz, hyz⟩ := hc
    let e : X ≃ₜ X := ⟨Equiv.swap y z, continuous_of_discreteTopology,
      continuous_of_discreteTopology⟩
    have he : e x = x := Equiv.swap_apply_of_ne_of_ne hxy hxz
    have := (h.out x x).unique (y₂ := Homeomorph.refl X) he rfl
    have hy := congrArg (fun f : X ≃ₜ X ↦ f y) this
    simp only [Homeomorph.refl_apply] at hy
    exact hyz (Equiv.swap_apply_left y z ▸ hy).symm
  · rintro ⟨hd, hc⟩
    refine ⟨fun x y ↦ ⟨⟨Equiv.swap x y, continuous_of_discreteTopology,
      continuous_of_discreteTopology⟩, Equiv.swap_apply_left x y, fun k hk ↦ ?_⟩⟩
    ext z
    change k z = Equiv.swap x y z
    by_cases hz : z = x
    · subst hz
      rw [hk, Equiv.swap_apply_left]
    · have h1 : k z ≠ y := fun e ↦ hz (k.injective (e.trans hk.symm))
      have h2 : Equiv.swap x y z ≠ y := fun e ↦
        hz ((Equiv.swap x y).injective (e.trans (Equiv.swap_apply_left x y).symm))
      by_contra h3
      have : 2 < (univ : Set X).ncard :=
        (Set.two_lt_ncard_iff (s := univ)).mpr ⟨y, k z, Equiv.swap x y z, mem_univ _,
          mem_univ _, mem_univ _, Ne.symm h1, Ne.symm h2, h3⟩
      rw [Set.ncard_univ] at this
      omega

end Topological

end TopologyByExample.FinitePoset
