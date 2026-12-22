/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Games on spaces determined by a compact space up to countable sets

Let `s : K → Z` be a section of a map `π : Z → K` onto a compact space such that every open set
containing `s y` contains, up to a countable set of exceptions, the preimage of a neighbourhood of
`y`. Then the second player can win the Menger game for ω-covers of `Z`: finitely many members of
each cover suffice for all tuples of a given length away from a countable set, and the countable
sets that arise during the game are treated one point after the other. If `K` is a complete metric
space, there is a similar strategy in the strong Choquet game. We also give a criterion for
well-filteredness by a rank function.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Every open set containing `s y` contains all points over a neighbourhood of `y`, except for
the points of a countable set and the points over its members. -/
structure CountableErrors {K Z : Type*} [TopologicalSpace K] [TopologicalSpace Z]
    (π : Z → K) (s : K → Z) : Prop where
  /-- The map `s` is a section. -/
  leftInverse : Function.LeftInverse π s
  /-- Neighbourhoods contain preimages up to countable sets. -/
  exists_nhds : ∀ y W, IsOpen W → s y ∈ W → ∃ V, IsOpen V ∧ y ∈ V ∧ ∃ C : Set Z, C.Countable ∧
    s y ∉ C ∧ ∀ x, π x ∈ V → x ∉ C → s (π x) ∉ C → x ∈ W

namespace CountableErrors

open CoverGames

variable {K Z X : Type*} [TopologicalSpace K] [TopologicalSpace Z] [TopologicalSpace X]
  {π : Z → K} {s : K → Z}

/-- Finitely many members of a family of open sets catch all tuples of a given length, together
with a fixed finite set, outside a countable set. -/
theorem exists_finite_selection [CompactSpace K] (h : CountableErrors π s) {𝒱 : Set (Set Z)}
    (ho : ∀ v ∈ 𝒱, IsOpen v) (hc : ∀ F : Set Z, F.Finite → ∃ v ∈ 𝒱, F ⊆ v) (E : Finset Z)
    (l : ℕ) : ∃ T ⊆ 𝒱, T.Finite ∧ ∃ C : Set Z, C.Countable ∧ ∀ f : Fin l → Z,
      (∀ i, f i ∉ C ∧ (s (π (f i)) ∈ C → s (π (f i)) ∈ E)) →
        ∃ v ∈ T, (E : Set Z) ∪ range f ⊆ v := by
  classical
  choose v hv hEv using fun p : Fin l → K ↦
    hc (E ∪ range (s ∘ p)) (E.finite_toSet.union (finite_range _))
  have hex (p : Fin l → K) (y : K) : ∃ (V : Set K) (C : Set Z), IsOpen V ∧ y ∈ V ∧ C.Countable ∧
      (s y ∈ v p → s y ∉ C ∧ ∀ x, π x ∈ V → x ∉ C → s (π x) ∉ C → x ∈ v p) := by
    by_cases hy : s y ∈ v p
    · obtain ⟨V, hV, hyV, C, hC, h'⟩ := h.exists_nhds y _ (ho _ (hv p)) hy
      exact ⟨V, C, hV, hyV, hC, fun _ ↦ h'⟩
    · exact ⟨univ, ∅, isOpen_univ, trivial, countable_empty, fun h ↦ (hy h).elim⟩
  choose V C hV hyV hC hVC using hex
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover
    (fun p : Fin l → K ↦ {q : Fin l → K | ∀ i, q i ∈ V p (p i)})
    (fun p ↦ by
      simp only [ofPred_forall]
      exact isOpen_iInter_of_finite fun i ↦ (hV p (p i)).preimage (continuous_apply i))
    fun p _ ↦ mem_iUnion.mpr ⟨p, fun i ↦ hyV p (p i)⟩
  refine ⟨v '' t, image_subset_iff.mpr fun p _ ↦ hv p, t.finite_toSet.image v,
    ⋃ p ∈ t, (⋃ i, C p (p i)) ∪ ⋃ e ∈ E, C p (π e), ?_, fun f hf ↦ ?_⟩
  · exact t.countable_toSet.biUnion fun p _ ↦ (countable_iUnion fun i ↦ hC _ _).union
      (E.countable_toSet.biUnion fun e _ ↦ hC _ _)
  obtain ⟨p, hp, hfp⟩ := mem_iUnion₂.mp (ht (mem_univ (π ∘ f)))
  refine ⟨v p, mem_image_of_mem v hp, union_subset (subset_union_left.trans (hEv p)) ?_⟩
  rintro _ ⟨i, rfl⟩
  by_cases hE : s (π (f i)) ∈ E
  · obtain ⟨h1, h2⟩ := hVC p (π (f i)) (hEv p (Or.inl hE))
    refine h2 _ (hyV _ _) (fun hx ↦ (hf i).1 (mem_biUnion hp (Or.inr ?_))) h1
    refine mem_biUnion (show s (π (f i)) ∈ (E : Set Z) from hE) ?_
    rwa [h.leftInverse]
  · refine (hVC p (p i) (hEv p (Or.inr ⟨i, rfl⟩))).2 _ (hfp i) (fun hx ↦ (hf i).1 ?_)
      fun hx ↦ hE ((hf i).2 ?_)
    · exact mem_biUnion hp (Or.inl (mem_iUnion.mpr ⟨i, hx⟩))
    · exact mem_biUnion hp (Or.inl (mem_iUnion.mpr ⟨i, hx⟩))

/-- There is a strategy that answers each family of open sets catching all finite sets by finitely
many of its members, using only the families presented so far, such that every finite set lies in
a selected set in all but finitely many rounds. -/
theorem exists_strategy [CompactSpace K] [Nonempty Z] (h : CountableErrors π s) :
    ∃ σ : (ℕ → Set (Set Z)) → ℕ → Set (Set Z),
      (∀ U V n, (∀ i ≤ n, U i = V i) → σ U n = σ V n) ∧
      ∀ U : ℕ → Set (Set Z),
        (∀ n, (∀ v ∈ U n, IsOpen v) ∧ ∀ F : Set Z, F.Finite → ∃ v ∈ U n, F ⊆ v) →
          (∀ n, σ U n ⊆ U n ∧ (σ U n).Finite) ∧
            ∀ F : Set Z, F.Finite → ∀ᶠ n in atTop, ∃ v ∈ σ U n, F ⊆ v := by
  classical
  have H (U : Set (Set Z)) (hU : (∀ v ∈ U, IsOpen v) ∧ ∀ F : Set Z, F.Finite → ∃ v ∈ U, F ⊆ v)
      (E : Finset Z) (l : ℕ) : ∃ T ⊆ U, T.Finite ∧ ∃ e : ℕ → Z, ∀ f : Fin l → Z,
        (∀ i, f i ∉ range e ∧ (s (π (f i)) ∈ range e → s (π (f i)) ∈ E)) →
          ∃ v ∈ T, (E : Set Z) ∪ range f ⊆ v := by
    obtain ⟨T, hT, hTf, C, hC, hf⟩ := h.exists_finite_selection hU.1 hU.2 E l
    obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp hC
    exact ⟨T, hT, hTf, e, fun f hfe ↦ hf f fun i ↦
      ⟨fun hx ↦ (hfe i).1 (he hx), fun hx ↦ (hfe i).2 (he hx)⟩⟩
  choose! T hTU hT e he using H
  let new (V : Set (Set Z)) (n : ℕ) (q : Finset Z × Finset (ℕ → Z)) : Finset (ℕ → Z) :=
    q.2 ∪ (q.1.powerset ×ˢ Finset.range (n + 1)).image fun a ↦ e V a.1 a.2
  let state (U : ℕ → Set (Set Z)) (n : ℕ) : Finset Z × Finset (ℕ → Z) :=
    Nat.rec (∅, ∅) (fun n q ↦
      (q.1 ∪ (new (U n) n q ×ˢ Finset.range (n + 1)).image fun a ↦ a.1 a.2, new (U n) n q)) n
  have hstate (U V : ℕ → Set (Set Z)) (n : ℕ) (h : ∀ i < n, U i = V i) :
      state U n = state V n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      have h1 := ih fun i hi ↦ h i (hi.trans n.lt_succ_self)
      change (_, _) = (_, _)
      rw [h n n.lt_succ_self]
      change (((state U n).1 ∪ _), _) = (((state V n).1 ∪ _), _)
      rw [show (Nat.rec _ _ n : Finset Z × Finset (ℕ → Z)) = state U n from rfl, h1]
  refine ⟨fun U n ↦ ⋃ a ∈ (state U n).1.powerset ×ˢ Finset.range (n + 1), T (U n) a.1 a.2,
    fun U V n h ↦ ?_, fun U hU ↦ ⟨fun n ↦ ⟨?_, ?_⟩, fun F hF ↦ ?_⟩⟩
  · dsimp only
    rw [hstate U V n fun i hi ↦ h i hi.le, h n le_rfl]
  · exact iUnion₂_subset fun a _ ↦ hTU _ (hU n) _ _
  · exact Set.Finite.biUnion (Finset.finite_toSet _) fun a _ ↦ hT _ (hU n) _ _
  have hA : Monotone fun n ↦ (state U n).1 := monotone_nat_of_le_succ fun n ↦
    Finset.subset_union_left
  have hP : Monotone fun n ↦ (state U n).2 := monotone_nat_of_le_succ fun n ↦
    Finset.subset_union_left
  have hmem {g : ℕ → Z} {n : ℕ} (hg : g ∈ (state U n).2) (i : ℕ) :
      ∃ m, g i ∈ (state U m).1 := by
    refine ⟨max n i + 1, Finset.mem_union_right _ (Finset.mem_image.mpr ⟨(g, i), ?_, rfl⟩)⟩
    exact Finset.mem_product.mpr ⟨Finset.mem_union_left _ (hP (le_max_left n i) hg),
      Finset.mem_range.mpr (Nat.lt_succ_of_le (le_max_right _ _))⟩
  let base (z : Z) : Z := s (π z)
  let D : Set Z := {z | ∃ n, z ∈ (state U n).1}
  have hEf : ((F ∪ base '' F) ∩ D).Finite := (hF.union (hF.image _)).inter_of_left _
  obtain ⟨N, hN⟩ : ∃ N, ∀ z ∈ (F ∪ base '' F) ∩ D, z ∈ (state U N).1 := by
    have : ∀ z ∈ (F ∪ base '' F) ∩ D, ∃ n, z ∈ (state U n).1 := fun z hz ↦ hz.2
    choose! g hg using this
    obtain ⟨N, hN⟩ := (hEf.image g).bddAbove
    exact ⟨N, fun z hz ↦ hA (hN (mem_image_of_mem g hz)) (hg z hz)⟩
  obtain ⟨l, f, hf⟩ : ∃ l, ∃ f : Fin l → Z, range f = F \ D := by
    have := (hF.sdiff (t := D)).to_subtype
    obtain ⟨l, ⟨g⟩⟩ := Finite.exists_equiv_fin ↥(F \ D)
    exact ⟨l, fun i ↦ (g.symm i).val, by
      rw [show (fun i ↦ (g.symm i).val) = Subtype.val ∘ g.symm from rfl,
        g.symm.surjective.range_comp, Subtype.range_val]⟩
  filter_upwards [eventually_ge_atTop N, eventually_ge_atTop l] with n hNn hln'
  let E := hEf.toFinset
  have hEn : E ∈ (state U n).1.powerset := Finset.mem_powerset.mpr fun z hz ↦
    hA hNn (hN z (hEf.mem_toFinset.mp hz))
  have hln : l ∈ Finset.range (n + 1) := Finset.mem_range.mpr (Nat.lt_succ_of_le hln')
  have hed (i : ℕ) : e (U n) E l i ∈ D := by
    refine hmem (n := n + 1) (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨(E, l), ?_, rfl⟩)) i
    exact Finset.mem_product.mpr ⟨hEn, hln⟩
  have hfF (i : Fin l) : f i ∈ F \ D := hf.subset (mem_range_self i)
  have hgood (i : Fin l) : f i ∉ range (e (U n) E l) ∧
      (s (π (f i)) ∈ range (e (U n) E l) → s (π (f i)) ∈ E) :=
    ⟨fun ⟨i', hi'⟩ ↦ (hfF i).2 (hi' ▸ hed i'), fun ⟨i', hi'⟩ ↦
      hEf.mem_toFinset.mpr ⟨Or.inr (mem_image_of_mem base (hfF i).1), hi' ▸ hed i'⟩⟩
  obtain ⟨u, hu, hut⟩ := he _ (hU n) E l f hgood
  refine ⟨u, mem_iUnion₂.mpr ⟨(E, l), Finset.mem_product.mpr ⟨hEn, hln⟩, hu⟩, fun z hz ↦ hut ?_⟩
  by_cases hzD : z ∈ D
  · exact Or.inl (hEf.mem_toFinset.mpr ⟨Or.inl hz, hzD⟩)
  · exact Or.inr (hf.symm.subset ⟨hz, hzD⟩)

/-- A winning strategy when the targets of the game are described by finite subsets of `Z`. -/
theorem wins [CompactSpace K] [Nonempty Z] (h : CountableErrors π s) {k : Kind}
    (hull : ℕ → Set Z → Set X) (hmono : ∀ m, Monotone (hull m))
    (htarget : ∀ t, k.target t → ∃ m, ∃ F : Set Z, F.Finite ∧ ∀ n ≥ m, t ⊆ hull n F)
    (hopen : ∀ U : Set (Set X), Legal k U → ∀ (m : ℕ) (F : Set Z), F.Finite →
      ∃ u ∈ U, ∃ v, IsOpen v ∧ F ⊆ v ∧ hull m v ⊆ u) : Wins k .fin .history X := by
  classical
  obtain ⟨σ, hread, hσ⟩ := h.exists_strategy
  let fam (U : ℕ → Set (Set X)) (n : ℕ) : Set (Set Z) :=
    {v | IsOpen v ∧ ∃ u ∈ U n, hull n v ⊆ u}
  have hex (U : Set (Set X)) (n : ℕ) (v : Set Z) :
      ∃ u, (∃ u ∈ U, hull n v ⊆ u) → u ∈ U ∧ hull n v ⊆ u := by
    by_cases h : ∃ u ∈ U, hull n v ⊆ u
    · exact h.imp fun u hu _ ↦ hu
    · exact ⟨∅, fun h' ↦ (h h').elim⟩
  choose u hu using hex
  refine ⟨fun U n ↦ u (U n) n '' σ (fam U) n, fun U V n hUV ↦ ?_, fun U hU ↦ ?_⟩
  · dsimp only
    rw [hUV n le_rfl, hread (fam U) (fam V) n fun i hi ↦ by simp only [fam, hUV i hi]]
  obtain ⟨hs, hc⟩ := hσ (fam U) fun n ↦ ⟨fun v hv ↦ hv.1, fun F hF ↦ by
    obtain ⟨u, hu, v, hv, hFv, hvu⟩ := hopen _ (hU n) n F hF
    exact ⟨v, ⟨hv, u, hu, hvu⟩, hFv⟩⟩
  refine ⟨fun n ↦ ⟨image_subset_iff.mpr fun v hv ↦ (hu _ _ _ ((hs n).1 hv).2).1,
    (hs n).2.image _⟩, fun t ht ↦ ?_⟩
  obtain ⟨m, F, hF, hts⟩ := htarget t ht
  obtain ⟨n, ⟨v, hv, hFv⟩, hn⟩ := ((hc F hF).and (eventually_ge_atTop m)).exists
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hv⟩,
    (hts n hn).trans ((hmono n hFv).trans (hu _ _ _ ((hs n).1 hv).2).2)⟩

/-- The second player wins the Menger game for the covers of the compact sets, if these are
finite. -/
theorem strategicKMenger [CompactSpace K] [Nonempty Z] (h : CountableErrors π s)
    (hf : ∀ A : Set Z, IsCompact A → A.Finite) : Wins .compact .fin .history Z := by
  refine h.wins (fun _ F ↦ F) (fun _ _ _ ↦ id) (fun t ht ↦ ⟨0, t, hf t ht, fun _ _ ↦ Subset.rfl⟩)
    fun U hU _ F hF ↦ ?_
  obtain ⟨u, hu, hFu⟩ := hU.2.2.2 F hF.isCompact
  exact ⟨u, hu, u, hU.2.1 u hu, hFu, Subset.rfl⟩

/-- The strategy for families catching all finite sets, and the winning strategy in the Menger game
for the covers of the compact sets if these are finite. -/
theorem strategies [CompactSpace K] [Nonempty Z] (h : CountableErrors π s) :
    (∃ σ : (ℕ → Set (Set Z)) → ℕ → Set (Set Z),
      (∀ U V n, (∀ i ≤ n, U i = V i) → σ U n = σ V n) ∧
      ∀ U : ℕ → Set (Set Z),
        (∀ n, (∀ v ∈ U n, IsOpen v) ∧ ∀ F : Set Z, F.Finite → ∃ v ∈ U n, F ⊆ v) →
          (∀ n, σ U n ⊆ U n ∧ (σ U n).Finite) ∧
            ∀ F : Set Z, F.Finite → ∀ᶠ n in atTop, ∃ v ∈ σ U n, F ⊆ v) ∧
      ((∀ A : Set Z, IsCompact A → A.Finite) → Wins .compact .fin .history Z) :=
  ⟨h.exists_strategy, h.strategicKMenger⟩

end CountableErrors

/-- A strategy in the strong Choquet game. Outside the copy of a complete metric space, the second
player lowers the rank. On the copy she replies with small balls that avoid more and more of the
countably many exceptional points of the previous neighbourhoods. -/
theorem StronglyChoquetSpace.of_countable_errors {K X : Type*} [MetricSpace K] [CompleteSpace K]
    [Nonempty K] [TopologicalSpace X] (s : K → X) (hs : Function.Injective s) (r : X → ℕ)
    (T : X → Set X) (hT : ∀ x, T x ∈ 𝓝 x)
    (hr : ∀ x, ∀ z ∈ T x, z = x ∨ r z < r x ∨ (x ∈ range s ∧ z ∈ range s ∧ r z ≤ r x))
    (h1 : ∀ y, ∀ W ∈ 𝓝 (s y), ∃ V ∈ 𝓝 y, ∃ C : Set K, C.Countable ∧ ∀ z ∈ V, z ∉ C → s z ∈ W)
    (h2 : ∀ y, ∀ V ∈ 𝓝 y, ∃ W ∈ 𝓝 (s y), ∀ z, s z ∈ W → z ∈ V) : StronglyChoquetSpace X := by
  classical
  have hex (p : X × Set X) : ∃ (e : ℕ → K) (ε : ℝ), 0 < ε ∧ (p.2 ∈ 𝓝 p.1 → ∀ y, p.1 = s y →
      ∀ z ∈ Metric.closedBall y ε, z ∉ range e → s z ∈ p.2) := by
    by_cases hp : p.2 ∈ 𝓝 p.1 ∧ ∃ y, p.1 = s y
    · obtain ⟨hp, y, hy⟩ := hp
      obtain ⟨V, hV, C, hC, h⟩ := h1 y p.2 (hy ▸ hp)
      obtain ⟨ε, hε, hb⟩ := Metric.nhds_basis_closedBall.mem_iff.mp hV
      obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp hC
      refine ⟨e, ε, hε, fun _ y' hy' z hz hze ↦ h z (hb ?_) fun hzC ↦ hze (he hzC)⟩
      rwa [hs (hy.symm.trans hy')]
    · exact ⟨fun _ ↦ Classical.arbitrary K, 1, one_pos, fun h y hy ↦ (hp ⟨h, y, hy⟩).elim⟩
  choose e ε hε he using hex
  have hrep (n : ℕ) (t : Fin n → X × Set X) (p : X × Set X) : ∃ W, p.2 ∈ 𝓝 p.1 →
      (W ∈ 𝓝 p.1 ∧ W ⊆ p.2) ∧ W ⊆ T p.1 ∧ ∀ y, p.1 = s y → ∃ δ ≤ ε p, δ ≤ (1 / 2) ^ n ∧
        (∀ z, s z ∈ W → dist z y ≤ δ) ∧
          ∀ i, ∀ j ≤ n, e (t i) j ∈ Metric.closedBall y δ → e (t i) j = y := by
    by_cases hp : ∃ y, p.1 = s y
    · obtain ⟨y, hy⟩ := hp
      let G : Set K := (⋃ i, (fun j ↦ e (t i) j) '' Iic n) \ {y}
      have hG : G.Finite := (finite_iUnion fun i ↦ (finite_Iic n).image _).sdiff
      obtain ⟨ρ, hρ, hb⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
        (hG.isClosed.isOpen_compl.mem_nhds fun h : y ∈ G ↦ h.2 rfl)
      let δ := min ρ (min (ε p) ((1 / 2) ^ n))
      have hδ : 0 < δ := lt_min hρ (lt_min (hε p) (by positivity))
      obtain ⟨W, hW, hWb⟩ := h2 y _ (Metric.closedBall_mem_nhds y hδ)
      refine ⟨W ∩ p.2 ∩ T p.1, fun hp ↦ ⟨⟨inter_mem (inter_mem (hy ▸ hW) hp) (hT _),
        fun _ h ↦ h.1.2⟩, inter_subset_right, fun y' hy' ↦ ?_⟩⟩
      obtain rfl := hs (hy.symm.trans hy')
      refine ⟨δ, (min_le_right _ _).trans (min_le_left _ _),
        (min_le_right _ _).trans (min_le_right _ _), fun z hz ↦ hWb z hz.1.1, fun i j hj h ↦ ?_⟩
      by_contra hne
      exact hb (Metric.closedBall_subset_closedBall (min_le_left _ _) h)
        ⟨mem_iUnion.mpr ⟨i, mem_image_of_mem _ hj⟩, hne⟩
    · exact ⟨p.2 ∩ T p.1, fun h ↦ ⟨⟨inter_mem h (hT _), inter_subset_left⟩, inter_subset_right,
        fun y hy ↦ (hp ⟨y, hy⟩).elim⟩⟩
  choose W hW using hrep
  refine ⟨W, fun n t p hp ↦ (hW n t p hp).1, fun p hp hplay ↦ ?_⟩
  have hanti : Antitone fun n ↦ (p n).2 := antitone_nat_of_succ_le fun n ↦
    (hplay n).trans (hW n _ _ (hp n)).1.2
  have hmem (n : ℕ) : (p n).1 ∈ (p n).2 := mem_of_mem_nhds (hp n)
  have hreply {n m : ℕ} (h : n < m) : (p m).1 ∈ W n (past p n) (p n) :=
    hplay n (hanti (Nat.succ_le_of_lt h) (hmem m))
  have hstep {n m : ℕ} (h : n < m) := hr _ _ ((hW n _ _ (hp n)).2.1 (hreply h))
  obtain ⟨N, hN⟩ : ∃ N, ∀ m, r (p N).1 ≤ r (p m).1 := by
    obtain ⟨_, ⟨N, rfl⟩, h⟩ := (wellFounded_lt (α := ℕ)).has_min (range fun n ↦ r (p n).1)
      (range_nonempty _)
    exact ⟨N, fun m ↦ not_lt.mp (h _ ⟨m, rfl⟩)⟩
  by_cases hNs : (p N).1 ∈ range s
  swap
  · refine ⟨(p N).1, fun m ↦ ?_⟩
    have h : (p (max N m + 1)).1 = (p N).1 := by
      rcases hstep (show N < max N m + 1 by omega) with h | h | h
      · exact h
      · exact ((hN _).not_gt h).elim
      · exact (hNs h.1).elim
    exact h ▸ hanti (show m ≤ max N m + 1 by omega) (hmem _)
  have hys (m : ℕ) : ∃ y, (p (N + m)).1 = s y := by
    cases m with
    | zero => exact hNs.imp fun _ h ↦ h.symm
    | succ m =>
      rcases hstep (show N < N + (m + 1) by omega) with h | h | h
      · exact hNs.imp fun _ h' ↦ h.trans h'.symm
      · exact ((hN _).not_gt h).elim
      · exact h.2.1.imp fun _ h ↦ h.symm
  choose y hy using hys
  choose δ hδε hδ hdist hav using fun m ↦ (hW (N + m) (past p _) _
    (hp (N + m))).2.2 _ (hy m)
  have hclose {n m : ℕ} (h : n < m) : dist (y m) (y n) ≤ δ n :=
    hdist n _ (hy m ▸ hreply (show N + n < N + m by omega))
  have hcauchy : CauchySeq y := cauchySeq_of_le_geometric (1 / 2) 1 (by norm_num) fun n ↦ by
    rw [dist_comm, one_mul]
    refine (hclose n.lt_succ_self).trans ((hδ n).trans ?_)
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_add_left _ _)
  obtain ⟨c, hc⟩ := cauchySeq_tendsto_of_complete hcauchy
  have hcb (n : ℕ) : c ∈ Metric.closedBall (y n) (δ n) :=
    Metric.isClosed_closedBall.mem_of_tendsto hc
      ((eventually_gt_atTop n).mono fun m hm ↦ hclose hm)
  refine ⟨s c, fun i ↦ hanti (Nat.le_add_left i N) ?_⟩
  by_cases hce : c ∈ range (e (p (N + i)))
  · obtain ⟨j, hj⟩ := hce
    have h : e (p (N + i)) j ∈ Metric.closedBall (y (i + j + 1)) (δ (i + j + 1)) →
        e (p (N + i)) j = y (i + j + 1) :=
      hav (i + j + 1) ⟨N + i, by omega⟩ j (by omega)
    rw [hj] at h
    rw [h (hcb _), ← hy]
    exact hanti (by omega : N + i ≤ N + (i + j + 1)) (hmem _)
  · exact he _ (hp _) _ (hy i) c
      (Metric.closedBall_subset_closedBall (hδε i) (hcb i)) hce

/-- A space is well-filtered if it has a bounded rank function such that every compact set has
only finitely many points of maximal rank. -/
theorem WellFilteredSpace.of_rank {X : Type*} [TopologicalSpace X] (r : X → ℕ) (N : ℕ)
    (hN : ∀ x, r x ≤ N)
    (h : ∀ K : Set X, IsCompact K → ∀ n, (∀ x ∈ K, r x ≤ n) → {x ∈ K | r x = n}.Finite) :
    WellFilteredSpace X := by
  refine ⟨fun 𝒦 hne hdir hK U hU hsub ↦ ?_⟩
  have avoid {T : Set X} (hT : T.Finite) (h : ∀ x ∈ T, x ∉ U) : ∃ K ∈ 𝒦, ∀ x ∈ T, x ∉ K := by
    induction T, hT using Set.Finite.induction_on with
    | empty => exact hne.imp fun K hK ↦ ⟨hK, by simp⟩
    | insert _ _ ih =>
      obtain ⟨K, hK, hKs⟩ := ih fun x hx ↦ h x (Or.inr hx)
      obtain ⟨L, hL, hLa⟩ : ∃ L ∈ 𝒦, _ ∉ L := by
        by_contra! hn
        exact h _ (Or.inl rfl) (hsub (mem_sInter.mpr hn))
      obtain ⟨M, hM, hMK, hML⟩ := hdir K hK L hL
      refine ⟨M, hM, ?_⟩
      rintro x (rfl | hx) hxM
      exacts [hLa (hML hxM), hKs x hx (hMK hxM)]
  have key (n : ℕ) : (∃ A ∈ 𝒦, ∀ x ∈ A \ U, r x < n) → ∃ K ∈ 𝒦, K ⊆ U := by
    induction n with
    | zero => exact fun ⟨A, hA, h⟩ ↦ ⟨A, hA, fun x hx ↦ not_not.mp fun hxU ↦
        (Nat.not_lt_zero _ (h x ⟨hx, hxU⟩)).elim⟩
    | succ n ih =>
      rintro ⟨A, hA, hAn⟩
      obtain ⟨B, hB, hBf⟩ := avoid (h _ ((hK A hA).1.diff hU) n fun x hx ↦
        Nat.lt_succ_iff.mp (hAn x hx)) fun x hx ↦ hx.1.2
      obtain ⟨C, hC, hCA, hCB⟩ := hdir A hA B hB
      refine ih ⟨C, hC, fun x hx ↦ lt_of_le_of_ne (Nat.lt_succ_iff.mp
        (hAn x ⟨hCA hx.1, hx.2⟩)) fun he ↦ hBf x ⟨⟨hCA hx.1, hx.2⟩, he⟩ (hCB hx.1)⟩
  obtain ⟨A, hA⟩ := hne
  exact key (N + 1) ⟨A, hA, fun x _ ↦ Nat.lt_succ_of_le (hN x)⟩

end TopologyByExample
