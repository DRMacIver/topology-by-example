/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Data.Nat.Nth
import Mathlib.Topology.Separation.CompletelyRegular
import all TopologyByExample.Theorems.OrdinalRank

/-!
# Countable metrizable spaces of finite Cantor–Bendixson rank

A countable metrizable space of finite Cantor–Bendixson rank has finitely many homeomorphism orbits.
By induction on the rank, the points of rank less than `k` have arbitrarily small clopen
neighbourhoods of finitely many types. A point of rank `k` has a clopen neighbourhood that is a
union of the point and disjoint clopen sets of these types that converge to it. After regrouping,
each type occurs not at all, once on each level, or infinitely often on each level. So there are
finitely many types of neighbourhoods of points of rank `k`.

## Main statements

* `CountableRank.finitelyManyOrbits`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CountableRank

variable {X : Type*} [TopologicalSpace X]

/-- The set `C` is the union of the point `x` and the disjoint clopen sets `E i`, which converge to
`x`: neighbourhoods of `x` are controlled by the level function `L`. -/
private structure Fan {ι : Type*} (E : ι → Set X) (L : ι → ℕ) (x : X) (C : Set X) : Prop where
  clopen : ∀ i, IsClopen (E i)
  disj : Pairwise fun i i' ↦ Disjoint (E i) (E i')
  notMem : ∀ i, x ∉ E i
  cover : C = {x} ∪ ⋃ i, E i
  small : ∀ V ∈ 𝓝 x, ∃ N, ∀ i, N ≤ L i → E i ⊆ V
  tail : ∀ N, ({x} ∪ ⋃ i, ⋃ (_ : N ≤ L i), E i) ∈ 𝓝 x

namespace Fan

variable {ι κ : Type*} {E E' : ι → Set X} {L : ι → ℕ} {x y : X} {C D : Set X}

private theorem reindex (p : Fan E L x C) (e : κ ≃ ι) : Fan (E ∘ e) (L ∘ e) x C where
  clopen i := p.clopen _
  disj i i' h := p.disj (e.injective.ne h)
  notMem i := p.notMem _
  cover := by rw [p.cover]; congr 1; exact (e.surjective.iUnion_comp E).symm
  small V hV := (p.small V hV).imp fun N h i ↦ h (e i)
  tail N := by
    rw [show (⋃ i, ⋃ (_ : N ≤ (L ∘ e) i), (E ∘ e) i) = ⋃ i, ⋃ (_ : N ≤ L i), E i from
      e.surjective.iUnion_comp fun i ↦ ⋃ (_ : N ≤ L i), E i]
    exact p.tail N

/-- The map given by homeomorphisms between corresponding pieces. -/
private theorem exists_map (p : Fan E L x C) (q : Fan E' L y D) (h : ∀ i, E i ≃ₜ E' i) :
    ∃ F : X → X, F x = y ∧ (∀ i z (hz : z ∈ E i), F z = h i ⟨z, hz⟩) ∧ ContinuousOn F C ∧
      MapsTo F C D := by
  classical
  let F (z : X) : X := if hz : ∃ i, z ∈ E i then h hz.choose ⟨z, hz.choose_spec⟩ else y
  have hx : F x = y := dite_eq_right fun ⟨i, hi⟩ ↦ p.notMem i hi
  have hF (i : ι) (z : X) (hz : z ∈ E i) : F z = h i ⟨z, hz⟩ := by
    have key : ∀ j (hj : z ∈ E j), j = i → (h j ⟨z, hj⟩ : X) = h i ⟨z, hz⟩ := by
      rintro _ _ rfl
      rfl
    have he : ∃ i, z ∈ E i := ⟨i, hz⟩
    rw [show F z = h he.choose ⟨z, he.choose_spec⟩ from dite_eq_left he]
    exact key _ _ (by_contra fun hn ↦ disjoint_left.mp (p.disj hn) he.choose_spec hz)
  refine ⟨F, hx, hF, fun z hz ↦ ?_, fun z hz ↦ ?_⟩
  · rw [p.cover] at hz
    apply ContinuousAt.continuousWithinAt
    rcases hz with rfl | hz
    · rw [ContinuousAt, hx]
      intro V hV
      obtain ⟨N, hN⟩ := q.small V hV
      refine mem_map.mpr (mem_of_superset (p.tail N) ?_)
      rintro w (rfl | hw)
      · rw [mem_preimage, hx]
        exact mem_of_mem_nhds hV
      · obtain ⟨i, hi, hw⟩ := mem_iUnion₂.mp hw
        rw [mem_preimage, hF i w hw]
        exact hN i hi (h i ⟨w, hw⟩).prop
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hz
      refine ContinuousOn.continuousAt ?_ ((p.clopen i).isOpen.mem_nhds hi)
      rw [continuousOn_iff_continuous_domRestrict]
      exact (continuous_subtypeVal.comp (h i).continuous).congr fun w ↦ (hF i w w.prop).symm
  · rw [p.cover] at hz
    rw [q.cover]
    rcases hz with rfl | hz
    · exact Or.inl hx
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hz
      exact Or.inr (mem_iUnion.mpr ⟨i, by rw [hF i z hi]; exact (h i ⟨z, hi⟩).prop⟩)

private theorem leftInverse (p : Fan E L x C) (h : ∀ i, E i ≃ₜ E' i) {F G : X → X}
    (hx : F x = y) (hy : G y = x) (hF : ∀ i z (hz : z ∈ E i), F z = h i ⟨z, hz⟩)
    (hG : ∀ i z (hz : z ∈ E' i), G z = (h i).symm ⟨z, hz⟩) : ∀ z ∈ C, G (F z) = z := by
  intro z hz
  rw [p.cover] at hz
  rcases hz with rfl | hz
  · rw [hx, hy]
  · obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    rw [hF i z hi, hG i _ (h i ⟨z, hi⟩).prop]
    simp

/-- Fans with homeomorphic pieces on the same levels are homeomorphic. -/
private theorem homeomorph (p : Fan E L x C) (q : Fan E' L y D) (h : ∀ i, Nonempty (E i ≃ₜ E' i)) :
    ∃ f : C ≃ₜ D, ∀ hx, (f ⟨x, hx⟩ : X) = y := by
  replace h i := (h i).some
  obtain ⟨F, hx, hF, hFc, hFm⟩ := p.exists_map q h
  obtain ⟨G, hy, hG, hGc, hGm⟩ := q.exists_map p fun i ↦ (h i).symm
  refine ⟨⟨⟨hFm.restrict, hGm.restrict, fun z ↦ Subtype.ext ?_, fun z ↦ Subtype.ext ?_⟩,
    hFc.mapsToRestrict hFm, hGc.mapsToRestrict hGm⟩, fun _ ↦ hx⟩
  · exact p.leftInverse h hx hy hF hG z z.prop
  · exact q.leftInverse (fun i ↦ (h i).symm) hy hx hG (by simpa using hF) z z.prop

end Fan

/-- For each type `j` the levels of the pieces of type `j` are none, each once, or each infinitely
often, according to the value `c j`. -/
private structure Code {ι J : Type*} (τ : ι → J) (L : ι → ℕ) (c : J → Fin 3) : Prop where
  none_ : ∀ j, c j = 0 → ∀ i, τ i ≠ j
  one : ∀ j, c j = 1 → ∀ n, ∃! i, τ i = j ∧ L i = n
  inf : ∀ j, c j = 2 → ∀ n, {i | τ i = j ∧ L i = n}.Infinite

/-- Two families with the same code have a type and level preserving bijection. -/
private theorem Code.exists_equiv {ι ι' J : Type*} [Countable ι] [Countable ι'] {τ : ι → J}
    {L : ι → ℕ} {τ' : ι' → J} {L' : ι' → ℕ} {c : J → Fin 3} (p : Code τ L c) (q : Code τ' L' c) :
    ∃ e : ι ≃ ι', ∀ i, τ' (e i) = τ i ∧ L' (e i) = L i := by
  classical
  have h (z : J × ℕ) : Nonempty ({i // (τ i, L i) = z} ≃ {i // (τ' i, L' i) = z}) := by
    obtain ⟨j, n⟩ := z
    simp only [Prod.mk.injEq]
    match hc : c j with
    | 0 =>
      have : IsEmpty {i // τ i = j ∧ L i = n} := ⟨fun i ↦ p.none_ j hc i.val i.prop.1⟩
      have : IsEmpty {i // τ' i = j ∧ L' i = n} := ⟨fun i ↦ q.none_ j hc i.val i.prop.1⟩
      exact ⟨Equiv.equivOfIsEmpty _ _⟩
    | 1 =>
      obtain ⟨i, hi, hu⟩ := p.one j hc n
      obtain ⟨i', hi', hu'⟩ := q.one j hc n
      have : Unique {i // τ i = j ∧ L i = n} := ⟨⟨⟨i, hi⟩⟩, fun a ↦ Subtype.ext (hu _ a.prop)⟩
      have : Unique {i // τ' i = j ∧ L' i = n} :=
        ⟨⟨⟨i', hi'⟩⟩, fun a ↦ Subtype.ext (hu' _ a.prop)⟩
      exact ⟨Equiv.ofUnique _ _⟩
    | 2 =>
      have : Infinite {i // τ i = j ∧ L i = n} := (p.inf j hc n).to_subtype
      have : Infinite {i // τ' i = j ∧ L' i = n} := (q.inf j hc n).to_subtype
      exact nonempty_equiv_of_countable
  have e z := (h z).some
  refine ⟨(Equiv.sigmaFiberEquiv fun i ↦ (τ i, L i)).symm.trans
    ((Equiv.sigmaCongrRight e).trans (Equiv.sigmaFiberEquiv fun i ↦ (τ' i, L' i))), fun i ↦ ?_⟩
  have := ((e (τ i, L i)) ⟨i, rfl⟩).prop
  exact ⟨congrArg Prod.fst this, congrArg Prod.snd this⟩

/-- Clopen neighbourhoods presented with the same code are homeomorphic, by a map matching the
central points. -/
private def Presented {J : Type} (P : J → Set X) (c : J → Fin 3) (x : X) (C : Set X) : Prop :=
  ∃ (ι : Type) (_ : Countable ι) (E : ι → Set X) (τ : ι → J) (L : ι → ℕ),
    Fan E L x C ∧ Code τ L c ∧ ∀ i, Nonempty (E i ≃ₜ P (τ i))

private theorem Presented.homeomorph {J : Type} {P : J → Set X} {c : J → Fin 3} {x y : X}
    {C D : Set X} (p : Presented P c x C) (q : Presented P c y D) :
    ∃ f : C ≃ₜ D, ∀ hx, (f ⟨x, hx⟩ : X) = y := by
  obtain ⟨ι, _, E, τ, L, hE, hc, hP⟩ := p
  obtain ⟨ι', _, E', τ', L', hE', hc', hP'⟩ := q
  obtain ⟨e, he⟩ := hc.exists_equiv hc'
  have h := hE'.reindex e
  rw [show L' ∘ e = L from funext fun i ↦ (he i).2] at h
  refine hE.homeomorph h fun i ↦ ?_
  obtain ⟨a⟩ := hP i
  obtain ⟨b⟩ := hP' (e i)
  rw [(he i).1] at b
  exact ⟨a.trans b.symm⟩

/-- Level functions that control the same convergence. -/
private def Coarse {ι : Type*} (L L' : ι → ℕ) : Prop :=
  (∀ N, ∃ M, ∀ i, M ≤ L i → N ≤ L' i) ∧ ∀ N, ∃ M, ∀ i, M ≤ L' i → N ≤ L i

private theorem Fan.coarse {ι : Type*} {E : ι → Set X} {L L' : ι → ℕ} {x : X} {C : Set X}
    (p : Fan E L x C) (h : Coarse L L') : Fan E L' x C where
  clopen := p.clopen
  disj := p.disj
  notMem := p.notMem
  cover := p.cover
  small V hV := by
    obtain ⟨N, hN⟩ := p.small V hV
    obtain ⟨M, hM⟩ := h.2 N
    exact ⟨M, fun i hi ↦ hN i (hM i hi)⟩
  tail N := by
    obtain ⟨M, hM⟩ := h.1 N
    refine mem_of_superset (p.tail M) (union_subset_union_right _ ?_)
    exact iUnion_mono fun i ↦ iUnion_mono' fun hi ↦ ⟨hM i hi, subset_rfl⟩

/-- The part of a fan from a given level on. -/
private theorem Fan.restrict {ι : Type*} {E : ι → Set X} {L : ι → ℕ} {x : X} {C : Set X}
    (p : Fan E L x C) (hC : IsClosed C) (N : ℕ) :
    ∃ D ⊆ C, IsClopen D ∧ Fan (fun i : {i // N ≤ L i} ↦ E i) (fun i ↦ L i) x D := by
  have hD : ({x} ∪ ⋃ i : {i // N ≤ L i}, E i) = {x} ∪ ⋃ i, ⋃ (_ : N ≤ L i), E i := by
    rw [iUnion_subtype]
  have hDC : ({x} ∪ ⋃ i : {i // N ≤ L i}, E i) ⊆ C := by
    rw [p.cover]
    exact union_subset_union_right _ (iUnion_subset fun i ↦ subset_iUnion E i)
  refine ⟨{x} ∪ ⋃ i : {i // N ≤ L i}, E i, hDC, ⟨?_, ?_⟩, ⟨fun i ↦ p.clopen _,
    fun i i' h ↦ p.disj (Subtype.val_injective.ne h), fun i ↦ p.notMem _, rfl,
    fun V hV ↦ (p.small V hV).imp fun M h i ↦ h i, fun M ↦ ?_⟩⟩
  · have : ({x} ∪ ⋃ i : {i // N ≤ L i}, E i) = C \ ⋃ i, ⋃ (_ : ¬ N ≤ L i), E i := by
      refine Subset.antisymm (fun z hz ↦ ⟨hDC hz, fun hz' ↦ ?_⟩) ?_
      · obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp hz'
        rcases hz with rfl | hz
        · exact p.notMem i hzi
        · obtain ⟨a, ha⟩ := mem_iUnion.mp hz
          have hne : (a : ι) ≠ i := by rintro rfl; exact hi a.prop
          exact disjoint_left.mp (p.disj hne) ha hzi
      · rintro z ⟨hz, hz'⟩
        rw [p.cover] at hz
        rcases hz with hz | hz
        · exact Or.inl hz
        · obtain ⟨i, hi⟩ := mem_iUnion.mp hz
          have hN : N ≤ L i := by
            by_contra hn
            exact hz' (mem_iUnion₂.mpr ⟨i, hn, hi⟩)
          exact Or.inr (mem_iUnion.mpr ⟨⟨i, hN⟩, hi⟩)
    rw [this]
    exact hC.sdiff (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ (p.clopen i).isOpen)
  · refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
    rcases hz with rfl | hz
    · rw [hD]
      exact p.tail N
    · exact mem_of_superset ((isOpen_iUnion fun i : {i // N ≤ L i} ↦ (p.clopen i).isOpen).mem_nhds
        hz) subset_union_right
  · refine mem_of_superset (p.tail (max N M)) (union_subset_union_right _ ?_)
    refine iUnion₂_subset fun i hi ↦ ?_
    exact subset_iUnion₂_of_subset ⟨i, (le_max_left _ _).trans hi⟩ ((le_max_right _ _).trans hi)
      subset_rfl

/-- The levels of a single type, from some level on, can be regrouped into one of three patterns. -/
private theorem exists_level {ι : Type*} [Countable ι] (T : ι → Prop) (L : ι → ℕ) :
    ∃ N₀, ∀ N ≥ N₀, ∃ (c : Fin 3) (L' : ι → ℕ),
      (∀ K, ∃ M, ∀ i, T i → N ≤ L i → M ≤ L i → K ≤ L' i) ∧
      (∀ K, ∃ M, ∀ i, T i → N ≤ L i → M ≤ L' i → K ≤ L i) ∧
      (c = 0 → ∀ i, T i → ¬ N ≤ L i) ∧
      (c = 1 → ∀ n, ∃! i, (T i ∧ N ≤ L i) ∧ L' i = n) ∧
      (c = 2 → ∀ n, {i | (T i ∧ N ≤ L i) ∧ L' i = n}.Infinite) := by
  classical
  let F (n : ℕ) : Set ι := {i | T i ∧ L i = n}
  by_cases h : {n | (F n).Infinite}.Infinite
  · refine ⟨0, fun N _ ↦ ?_⟩
    let p (n : ℕ) : Prop := N ≤ n ∧ (F n).Infinite
    have hp : (Set.ofPred p).Infinite := by
      intro hf
      refine h ((hf.union (finite_Iio N)).subset fun n hn ↦ ?_)
      by_cases hN : N ≤ n
      · exact Or.inl ⟨hN, hn⟩
      · exact Or.inr (not_le.mp hN)
    refine ⟨2, fun i ↦ Nat.count p (L i), fun K ↦ ⟨Nat.nth p K, fun i _ _ hi ↦ ?_⟩,
      fun K ↦ ⟨K, fun i _ _ hi ↦ hi.trans (Nat.count_le _)⟩, by simp, by simp, fun _ n ↦ ?_⟩
    · have := Nat.count_monotone p hi
      rwa [Nat.count_nth_of_infinite hp] at this
    · have hn : p (Nat.nth p n) := Nat.nth_mem_of_infinite hp n
      have hsub : F (Nat.nth p n) ⊆
          {i | (T i ∧ N ≤ L i) ∧ (fun i ↦ Nat.count p (L i)) i = n} := by
        rintro i ⟨hi, hin⟩
        refine ⟨⟨hi, hin ▸ hn.1⟩, ?_⟩
        change Nat.count p (L i) = n
        rw [hin, Nat.count_nth_of_infinite hp]
      exact hn.2.mono hsub
  · obtain ⟨n₁, hn₁⟩ := (not_infinite.mp h).bddAbove
    have hfin (n : ℕ) (hn : n₁ < n) : (F n).Finite :=
      not_infinite.mp fun hi ↦ absurd (hn₁ hi) (not_le.mpr hn)
    by_cases hT : {i | T i ∧ n₁ < L i}.Finite
    · obtain ⟨M, hM⟩ := (hT.image L).bddAbove
      refine ⟨max (n₁ + 1) (M + 1), fun N hN ↦ ⟨0, L, fun K ↦ ⟨K, fun _ _ _ h ↦ h⟩,
        fun K ↦ ⟨K, fun _ _ _ h ↦ h⟩, fun _ i hi hNi ↦ ?_, by simp, by simp⟩⟩
      have h1 : n₁ < L i := (le_max_left _ _).trans (hN.trans hNi)
      have h2 : M < L i := (le_max_right _ _).trans (hN.trans hNi)
      exact absurd (hM ⟨i, ⟨hi, h1⟩, rfl⟩) (not_le.mpr h2)
    · refine ⟨n₁ + 1, fun N hN ↦ ?_⟩
      let A : Set ι := {i | T i ∧ N ≤ L i}
      have hlow (K : ℕ) : {i | i ∈ A ∧ L i < K}.Finite := by
        refine ((finite_Iio K).biUnion fun n _ ↦
          (show {i | i ∈ A ∧ L i = n}.Finite from ?_)).subset
          fun i hi ↦ mem_iUnion₂.mpr ⟨L i, hi.2, hi.1, rfl⟩
        by_cases hn : n₁ < n
        · exact (hfin n hn).subset fun i hi ↦ ⟨hi.1.1, hi.2⟩
        · refine finite_empty.subset fun i hi ↦ hn ?_
          exact lt_of_lt_of_le hN (hi.2 ▸ hi.1.2)
      have hA : A.Infinite := by
        intro hf
        refine hT ((hf.union ((finite_Ioo n₁ N).biUnion fun n hn ↦ hfin n hn.1)).subset
          fun i hi ↦ ?_)
        by_cases hNi : N ≤ L i
        · exact Or.inl ⟨hi.1, hNi⟩
        · exact Or.inr (mem_iUnion₂.mpr ⟨L i, ⟨hi.2, not_le.mp hNi⟩, hi.1, rfl⟩)
      have := hA.to_subtype
      obtain ⟨e⟩ : Nonempty (A ≃ ℕ) := nonempty_equiv_of_countable
      let L' (i : ι) : ℕ := if h : i ∈ A then e ⟨i, h⟩ else 0
      have hL' (i : ι) (h : i ∈ A) : L' i = e ⟨i, h⟩ := dite_eq_left h
      refine ⟨1, L', fun K ↦ ?_, fun K ↦ ?_, by simp, fun _ n ↦ ?_, by simp⟩
      · obtain ⟨M, hM⟩ := (((finite_Iio K).image fun n ↦ L (e.symm n))).bddAbove
        refine ⟨M + 1, fun i hi hNi hMi ↦ ?_⟩
        by_contra! hK
        rw [hL' i ⟨hi, hNi⟩] at hK
        have := hM ⟨_, hK, rfl⟩
        simp only [Equiv.symm_apply_apply] at this
        lia
      · obtain ⟨M, hM⟩ := ((hlow K).image L').bddAbove
        refine ⟨M + 1, fun i hi hNi hMi ↦ ?_⟩
        by_contra! hK
        have := hM ⟨i, ⟨⟨hi, hNi⟩, hK⟩, rfl⟩
        lia
      · refine ⟨e.symm n, ⟨(e.symm n).prop, by rw [hL' _ (e.symm n).prop]; simp⟩, ?_⟩
        rintro i ⟨hi, hin⟩
        rw [hL' i hi] at hin
        rw [← hin]
        simp

/-- A fan with finitely many types of pieces contains a fan with a normalised code. -/
private theorem exists_presented {J ι : Type} [Finite J] [Countable ι] {P : J → Set X}
    {E : ι → Set X} {L : ι → ℕ} {x : X} {C : Set X} (p : Fan E L x C) (hC : IsClosed C)
    (τ : ι → J) (hP : ∀ i, Nonempty (E i ≃ₜ P (τ i))) :
    ∃ D ⊆ C, IsClopen D ∧ ∃ c, Presented P c x D := by
  classical
  choose N₀ hN₀ using fun j ↦ exists_level (fun i ↦ τ i = j) L
  obtain ⟨N, hN⟩ := (finite_range N₀).bddAbove
  choose c L' h1 h2 h3 h4 h5 using fun j ↦ hN₀ j N (hN ⟨j, rfl⟩)
  obtain ⟨D, hDC, hD, q⟩ := p.restrict hC N
  let ℓ (i : {i // N ≤ L i}) : ℕ := L' (τ i) i
  have hcoarse : Coarse (fun i : {i // N ≤ L i} ↦ L i) ℓ := by
    refine ⟨fun K ↦ ?_, fun K ↦ ?_⟩
    · choose M hM using fun j ↦ h1 j K
      obtain ⟨B, hB⟩ := (finite_range M).bddAbove
      exact ⟨B, fun i hi ↦ hM (τ i) i rfl i.prop ((hB ⟨_, rfl⟩).trans hi)⟩
    · choose M hM using fun j ↦ h2 j K
      obtain ⟨B, hB⟩ := (finite_range M).bddAbove
      exact ⟨B, fun i hi ↦ hM (τ i) i rfl i.prop ((hB ⟨_, rfl⟩).trans hi)⟩
  refine ⟨D, hDC, hD, c, {i // N ≤ L i}, inferInstance, _, fun i ↦ τ i, ℓ, q.coarse hcoarse,
    ⟨fun j hj i hi ↦ h3 j hj i hi i.prop, fun j hj n ↦ ?_, fun j hj n ↦ ?_⟩, fun i ↦ hP i⟩
  · obtain ⟨i, ⟨⟨hi, hNi⟩, hin⟩, hu⟩ := h4 j hj n
    refine ⟨⟨i, hNi⟩, ⟨hi, by subst hi; exact hin⟩, fun a ha ↦ Subtype.ext (hu a ?_)⟩
    obtain ⟨ha, han⟩ := ha
    subst ha
    exact ⟨⟨rfl, a.prop⟩, han⟩
  · have := (h5 j hj n).to_subtype
    refine infinite_of_injective_forall_mem
      (f := fun a : {i | (τ i = j ∧ N ≤ L i) ∧ L' j i = n} ↦ (⟨a, a.prop.1.2⟩ : {i // N ≤ L i}))
      (fun a b hab ↦ Subtype.ext (congrArg (fun i ↦ (i.val : ι)) hab)) ?_
    rintro ⟨i, ⟨hi, hNi⟩, hin⟩
    exact ⟨hi, by subst hi; exact hin⟩

/-- A countable set whose points have arbitrarily small good clopen neighbourhoods is covered by
countably many disjoint good clopen sets. -/
private theorem exists_partition {A : Set X} (hA : A.Countable) (Q : Set X → Prop)
    (h : ∀ z ∈ A, ∀ W ∈ 𝓝 z, ∃ E, Q E ∧ IsClopen E ∧ z ∈ E ∧ E ⊆ W) :
    ∃ (ι : Type) (_ : Countable ι) (E : ι → Set X), (∀ i, Q (E i) ∧ IsClopen (E i)) ∧
      (Pairwise fun i i' ↦ Disjoint (E i) (E i')) ∧ A ⊆ ⋃ i, E i := by
  classical
  rcases A.eq_empty_or_nonempty with rfl | hne
  · exact ⟨Empty, inferInstance, fun _ ↦ ∅, by simp, fun i ↦ i.elim, empty_subset _⟩
  obtain ⟨s, hs⟩ := hA.exists_eq_range hne
  have hstep (B : {B : Set X // IsClopen B}) (n : ℕ) : ∃ E : Set X, IsClopen E ∧
      Disjoint B.val E ∧ (s n ∈ B.val → E = ∅) ∧ (s n ∉ B.val → Q E ∧ s n ∈ E) := by
    by_cases hn : s n ∈ B.val
    · exact ⟨∅, isClopen_empty, disjoint_empty _, fun _ ↦ rfl, fun h ↦ absurd hn h⟩
    · obtain ⟨E, hQ, hE, hz, hEW⟩ := h (s n) (hs ▸ mem_range_self n) _
        (B.prop.compl.isOpen.mem_nhds hn)
      exact ⟨E, hE, subset_compl_iff_disjoint_left.mp hEW, fun h ↦ absurd h hn,
        fun _ ↦ ⟨hQ, hz⟩⟩
  choose G hG hd hG₀ hQ using hstep
  let B (n : ℕ) : {B : Set X // IsClopen B} :=
    n.rec ⟨∅, isClopen_empty⟩ fun n B ↦ ⟨B.val ∪ G B n, B.prop.union (hG B n)⟩
  have hB (n : ℕ) : (B (n + 1)).val = (B n).val ∪ G (B n) n := rfl
  have hmono : Monotone fun n ↦ (B n).val :=
    monotone_nat_of_le_succ fun n ↦ by rw [hB]; exact subset_union_left
  have hlt {m n : ℕ} (hmn : m < n) : Disjoint (G (B m) m) (G (B n) n) := by
    refine (hd (B n) n).mono_left ?_
    refine Subset.trans ?_ (hmono (Nat.succ_le_of_lt hmn))
    change _ ⊆ (B (m + 1)).val
    rw [hB]
    exact subset_union_right
  refine ⟨{n // s n ∉ (B n).val}, inferInstance, fun n ↦ G (B n) n,
    fun n ↦ ⟨(hQ _ _ n.prop).1, hG _ _⟩, fun m n hmn ↦ ?_, ?_⟩
  · rcases lt_or_gt_of_ne (Subtype.val_injective.ne hmn) with h | h
    · exact hlt h
    · exact (hlt h).symm
  · have hsub (n : ℕ) : (B n).val ⊆ ⋃ i : {n // s n ∉ (B n).val}, G (B i) i := by
      induction n with
      | zero => exact empty_subset _
      | succ n ih =>
        rw [hB]
        refine union_subset ih ?_
        by_cases hn : s n ∈ (B n).val
        · rw [hG₀ _ _ hn]
          exact empty_subset _
        · exact subset_iUnion (fun i : {n // s n ∉ (B n).val} ↦ G (B i) i) ⟨n, hn⟩
    rw [hs]
    rintro _ ⟨n, rfl⟩
    by_cases hn : s n ∈ (B n).val
    · exact hsub n hn
    · exact mem_iUnion.mpr ⟨⟨n, hn⟩, (hQ _ _ hn).2⟩

/-- The point `x` has a clopen neighbourhood `C ⊆ V` homeomorphic to `P j` with `x` mapped to
`m j`. -/
private def Typed {J : Type} (P : J → Set X) (m : J → X) (x : X) (V : Set X) (j : J) : Prop :=
  ∃ C : Set X, IsClopen C ∧ x ∈ C ∧ C ⊆ V ∧ ∃ f : C ≃ₜ P j, ∀ hx, (f ⟨x, hx⟩ : X) = m j

variable [Countable X] [FirstCountableTopology X]

/-- A point all of whose neighbours have finitely many types has a presented neighbourhood. -/
private theorem exists_presented_nhds [T1Space X]
    (hz : ∀ x : X, ∀ V ∈ 𝓝 x, ∃ C, IsClopen C ∧ x ∈ C ∧ C ⊆ V) {J : Type} [Finite J]
    {P : J → Set X} {m : J → X} {x : X} {V : Set X} (hV : V ∈ 𝓝 x)
    (h : ∀ z ∈ V, z ≠ x → ∀ W ∈ 𝓝 z, ∃ j, Typed P m z W j) :
    ∃ D ⊆ V, IsClopen D ∧ x ∈ D ∧ ∃ c, Presented P c x D := by
  classical
  obtain ⟨B, hB⟩ := (𝓝 x).exists_antitone_basis
  choose W hW hxW hWB using fun n ↦ hz x (B n ∩ V) (inter_mem (hB.mem n) hV)
  let U (n : ℕ) : Set X := ⋂ m ∈ Finset.range (n + 1), W m
  have hU (n : ℕ) : IsClopen (U n) := isClopen_biInter_finset fun m _ ↦ hW m
  have hxU (n : ℕ) : x ∈ U n := mem_iInter₂.mpr fun m _ ↦ hxW m
  have hanti : Antitone U := fun a b hab ↦ biInter_subset_biInter_left fun m hm ↦ by
    simp only [Finset.mem_coe, Finset.mem_range] at hm ⊢
    lia
  have hUW (n : ℕ) : U n ⊆ W n := biInter_subset_of_mem (by simp)
  have hUV : U 0 ⊆ V := (hUW 0).trans ((hWB 0).trans inter_subset_right)
  have hsmall (O : Set X) (hO : O ∈ 𝓝 x) : ∃ n, U n ⊆ O := by
    obtain ⟨n, -, hn⟩ := hB.toHasBasis.mem_iff.mp hO
    exact ⟨n, (hUW n).trans ((hWB n).trans (inter_subset_left.trans hn))⟩
  have hshell (z : X) (hzU : z ∈ U 0) (hzx : z ≠ x) : ∃ n, z ∈ U n \ U (n + 1) := by
    obtain ⟨n, hn⟩ := hsmall {z}ᶜ (isOpen_compl_singleton.mem_nhds hzx.symm)
    have he : ∃ n, z ∉ U n := ⟨n, fun h ↦ hn h rfl⟩
    have h0 : Nat.find he ≠ 0 := fun h0 ↦ Nat.find_spec he (h0 ▸ hzU)
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero h0
    refine ⟨k, by_contra fun hk' ↦ Nat.find_min he (by lia) hk', ?_⟩
    have := Nat.find_spec he
    rwa [hk] at this
  obtain ⟨ι, _, E, hE, hd, hcov⟩ := exists_partition (A := U 0 \ {x}) (to_countable _)
    (fun E ↦ ∃ (n : ℕ) (j : J), E ⊆ U n \ U (n + 1) ∧ Nonempty (E ≃ₜ P j)) fun z hzA O hO ↦ by
      obtain ⟨n, hn⟩ := hshell z hzA.1 hzA.2
      obtain ⟨j, C, hC, hzC, hCO, f, -⟩ := h z (hUV hzA.1) hzA.2 (O ∩ (U n \ U (n + 1)))
        (inter_mem hO (((hU n).diff (hU (n + 1))).isOpen.mem_nhds hn))
      exact ⟨C, ⟨n, j, hCO.trans inter_subset_right, ⟨f⟩⟩, hC, hzC, hCO.trans inter_subset_left⟩
  choose L τ hL hP using fun i ↦ (hE i).1
  have hfan : Fan E L x (U 0) := by
    refine ⟨fun i ↦ (hE i).2, hd, fun i hi ↦ (hL i hi).2 (hxU _), ?_, fun O hO ↦ ?_, fun N ↦ ?_⟩
    · refine Subset.antisymm (fun z hzU ↦ ?_) (union_subset (singleton_subset_iff.mpr (hxU 0)) ?_)
      · by_cases hzx : z = x
        · exact Or.inl hzx
        · exact Or.inr (hcov ⟨hzU, hzx⟩)
      · exact iUnion_subset fun i z hi ↦ hanti (Nat.zero_le _) (hL i hi).1
    · obtain ⟨N, hN⟩ := hsmall O hO
      exact ⟨N, fun i hi z hz ↦ hN (hanti hi (hL i hz).1)⟩
    · refine mem_of_superset ((hU N).isOpen.mem_nhds (hxU N)) fun z hzN ↦ ?_
      by_cases hzx : z = x
      · exact Or.inl hzx
      · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ⟨hanti (Nat.zero_le N) hzN, hzx⟩)
        refine Or.inr (mem_iUnion₂.mpr ⟨i, ?_, hi⟩)
        by_contra! hlt
        exact (hL i hi).2 (hanti hlt hzN)
  obtain ⟨D, hD, hDc, c, hp⟩ := exists_presented hfan (hU 0).isClosed τ hP
  refine ⟨D, hD.trans hUV, hDc, ?_, c, hp⟩
  obtain ⟨_, _, _, _, _, hF, -⟩ := hp
  rw [hF.cover]
  exact Or.inl rfl

/-- Finitely many types describe small neighbourhoods of all points of rank less than `k`. -/
private theorem exists_types [T1Space X]
    (hz : ∀ x : X, ∀ V ∈ 𝓝 x, ∃ C, IsClopen C ∧ x ∈ C ∧ C ⊆ V) (k : ℕ) :
    ∃ (J : Type) (_ : Finite J) (P : J → Set X) (m : J → X),
      ∀ x ∉ cbDerivedSetIter k (Set.univ : Set X), ∀ V ∈ 𝓝 x, ∃ j, Typed P m x V j := by
  classical
  induction k with
  | zero => exact ⟨Empty, inferInstance, fun j ↦ j.elim, fun j ↦ j.elim,
      fun x hx ↦ absurd (mem_univ x) hx⟩
  | succ k ih =>
    obtain ⟨J, _, P, m, hJ⟩ := ih
    let R (c : J → Fin 3) : Prop := ∃ (D : Set X) (y : X), Presented P c y D
    let P' (c : J → Fin 3) : Set X := if h : R c then h.choose else ∅
    by_cases hne : Nonempty X
    swap
    · exact ⟨J, inferInstance, P, m, fun x ↦ (hne ⟨x⟩).elim⟩
    let m' (c : J → Fin 3) : X := if h : R c then h.choose_spec.choose else Classical.arbitrary X
    refine ⟨J ⊕ (J → Fin 3), inferInstance, Sum.elim P P', Sum.elim m m', fun x hx V hV ↦ ?_⟩
    by_cases hxk : x ∈ cbDerivedSetIter k (Set.univ : Set X)
    · have hcl : x ∉ closure (cbDerivedSetIter k (Set.univ : Set X) \ {x}) :=
        fun h ↦ hx ⟨hxk, h⟩
      have hO := inter_mem hV (isClosed_closure.isOpen_compl.mem_nhds hcl)
      obtain ⟨D, hDV, hD, hxD, c, hp⟩ := exists_presented_nhds hz hO (P := P) (m := m)
        fun z hzV hzx W hW ↦ hJ z (fun hzk ↦ hzV.2 (subset_closure ⟨hzk, hzx⟩)) W hW
      have hR : R c := ⟨D, x, hp⟩
      have hP' : P' c = hR.choose := dite_eq_left hR
      have hm' : m' c = hR.choose_spec.choose := dite_eq_left hR
      obtain ⟨f, hf⟩ := hp.homeomorph hR.choose_spec.choose_spec
      refine ⟨Sum.inr c, D, hD, hxD, hDV.trans inter_subset_left,
        f.trans (Homeomorph.setCongr hP'.symm), fun h ↦ ?_⟩
      exact (hf h).trans hm'.symm
    · obtain ⟨j, hj⟩ := hJ x hxk V hV
      exact ⟨Sum.inl j, hj⟩

/-- A countable metrizable space of finite Cantor–Bendixson rank has finitely many homeomorphism
orbits. -/
theorem finitelyManyOrbits {X : Type*} [TopologicalSpace X] [Countable X] [MetrizableSpace X]
    [FiniteCantorBendixsonRankSpace X] : FinitelyManyOrbitsSpace X := by
  classical
  have hz (x : X) (V : Set X) (hV : V ∈ 𝓝 x) : ∃ C, IsClopen C ∧ x ∈ C ∧ C ⊆ V := by
    obtain ⟨C, ⟨hC, hx⟩, hCV⟩ := (nhds_basis_isClopen x).mem_iff.mp hV
    exact ⟨C, hC, hx, hCV⟩
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  obtain ⟨J, _, P, m, hJ⟩ := exists_types hz n
  have hj (x : X) : ∃ j, ∀ V ∈ 𝓝 x, Typed P m x V j := by
    by_contra! h
    choose V hV hVj using h
    obtain ⟨j, C, hC, hx, hCV, hf⟩ := hJ x (by simp [hn]) (⋂ j, V j) (iInter_mem.mpr hV)
    exact hVj j ⟨C, hC, hx, hCV.trans (iInter_subset V j), hf⟩
  choose j hj using hj
  have horb (x y : X) (hxy : j x = j y) : ∃ e : X ≃ₜ X, e x = y := by
    by_cases hne : x = y
    · exact ⟨Homeomorph.refl X, hne⟩
    obtain ⟨V, W, hV, hW, hxV, hyW, hVW⟩ := t2_separation hne
    obtain ⟨C, hC, hxC, hCV, f, hf⟩ := hj x V (hV.mem_nhds hxV)
    obtain ⟨D, hD, hyD, hDW, g, hg⟩ := hxy ▸ hj y W (hW.mem_nhds hyW)
    obtain ⟨e, he⟩ := OrdinalRank.swap hC hD (hVW.mono hCV hDW) (f.trans g.symm)
    refine ⟨e, ?_⟩
    rw [he ⟨x, hxC⟩]
    have : f ⟨x, hxC⟩ = g ⟨y, hyD⟩ := Subtype.ext ((hf hxC).trans (hg hyD).symm)
    simp [this]
  refine ⟨Finite.of_injective (fun q : Quotient (homeoOrbitSetoid X) ↦ j q.out) fun p q h ↦ ?_⟩
  rw [← p.out_eq, ← q.out_eq]
  exact Quotient.sound (horb _ _ h)

end TopologyByExample.CountableRank
