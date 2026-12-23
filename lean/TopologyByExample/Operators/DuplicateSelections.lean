/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DuplicateGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.GroupableSubcovers
public import TopologyByExample.Theorems.PSpaces

/-!
# Selection principles lift to the Alexandroff duplicate

The Menger and Rothberger properties, their versions for ω-covers and the existence of
groupable ω-subcovers pass from a space to its Alexandroff duplicate. A selection on the
space, applied to cylinders with finite exceptional sets, misses only countably many
isolated points. For ω-covers we close off a countable set of points under these
exceptional sets and make one selection for each of its finite subsets.
The P-space property lifts for T₁ spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.AlexandroffDuplicate

variable {X : Type*} [TopologicalSpace X]

/-- The duplicate of a T₁ P-space is a P-space. -/
theorem pSpace_lift [T1Space X] [PSpace X] : PSpace (AlexandroffDuplicate X) where
  isOpen_of_isGδ s hs := by
    obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
    refine isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_
    induction p using AlexandroffDuplicate.induction with
    | outer x => exact ⟨{outer x}, singleton_subset_iff.mpr hp, isOpen_singleton_outer x, rfl⟩
    | inner x =>
      choose W hW hxW F hF hs using fun n ↦ exists_cylinder_subset (hu n) (mem_iInter.mp hp n)
      have hc : IsClosed ((⋃ n, F n) \ {x}) := PSpace.isClosed_of_countable
        ((countable_iUnion fun n ↦ (hF n).countable).mono sdiff_subset)
      have ho : IsOpen (((⋂ n, W n) \ ((⋃ n, F n) \ {x}))) :=
        (PSpace.isOpen_iInter W hW).sdiff hc
      refine ⟨fst ⁻¹' ((⋂ n, W n) \ ((⋃ n, F n) \ {x})) \ {outer x}, fun q hq ↦ ?_,
        (ho.preimage continuous_fst).sdiff (isClopen_singleton_outer x).1,
        ⟨mem_iInter.mpr hxW, fun h ↦ h.2 rfl⟩, fun h ↦ inner_ne_outer x x h⟩
      refine mem_iInter.mpr fun n ↦ hs n ⟨mem_iInter.mp hq.1.1 n, ?_⟩
      rintro ⟨y, hy, rfl⟩
      refine hq.1.2 ⟨mem_iUnion.mpr ⟨n, hy⟩, fun h ↦ hq.2 ?_⟩
      exact congrArg outer (mem_singleton_iff.mp h)

omit [TopologicalSpace X] in
/-- Every countable operation on finite sets has a countable closed set. -/
private theorem exists_closed (q : Finset X → Set X) (hq : ∀ E, (q E).Countable) :
    ∃ Z : Set X, Z.Countable ∧ ∀ E : Finset X, (E : Set X) ⊆ Z → q E ⊆ Z := by
  let Z : ℕ → Set X := Nat.rec ∅ fun _ A ↦ A ∪ ⋃ E ∈ {E : Finset X | (E : Set X) ⊆ A}, q E
  have hfs {A : Set X} (hA : A.Countable) : {E : Finset X | (E : Set X) ⊆ A}.Countable := by
    refine ((countable_ofPred_finite_subset hA).preimage Finset.coe_injective).mono fun E hE ↦ ?_
    exact And.intro E.finite_toSet hE
  have hZ (n) : (Z n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih => exact ih.union ((hfs ih).biUnion fun E _ ↦ hq E)
  have hmono : Monotone Z := monotone_nat_of_le_succ fun n ↦ subset_union_left
  refine ⟨⋃ n, Z n, countable_iUnion hZ, fun E hE x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ : ∃ n, (E : Set X) ⊆ Z n := by
    refine ((Filter.eventually_all_finset E).mpr fun z hz ↦ ?_ :
      ∀ᶠ n in atTop, ∀ z ∈ E, z ∈ Z n).exists
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hE hz)
    filter_upwards [eventually_ge_atTop n] with m hm
    exact hmono hm hn
  exact mem_iUnion.mpr ⟨n + 1, Or.inr (mem_biUnion
    (show E ∈ {E : Finset X | (E : Set X) ⊆ Z n} from hn) hx)⟩

omit [TopologicalSpace X] in
/-- An enumeration of the finite subsets of a countable set. -/
private theorem exists_enum {Z : Set X} (hZ : Z.Countable) :
    ∃ e : ℕ → Finset X, (∀ m, (e m : Set X) ⊆ Z) ∧
      ∀ E : Finset X, (E : Set X) ⊆ Z → ∃ m, e m = E := by
  have hc : {E : Finset X | (E : Set X) ⊆ Z}.Countable := by
    refine ((countable_ofPred_finite_subset hZ).preimage Finset.coe_injective).mono fun E hE ↦ ?_
    exact And.intro E.finite_toSet hE
  obtain ⟨e, he⟩ := hc.exists_eq_range ⟨∅, by simp⟩
  exact ⟨e, fun m ↦ (he ▸ mem_range_self m : e m ∈ {E : Finset X | (E : Set X) ⊆ Z}),
    fun E hE ↦ (he ▸ hE : E ∈ range e)⟩

omit [TopologicalSpace X] in
/-- A finite set of the duplicate lies in a set which contains the cylinder over its part in
`Z` and all other points above its projection except for some isolated points above `Z`. -/
private theorem subset_of_part {Z Q : Set X} (hQ : Q ⊆ Z) {s : Set (AlexandroffDuplicate X)}
    {E : Finset X} (hE : fst '' s ∩ Z ⊆ E) {u : Set (AlexandroffDuplicate X)}
    (h1 : fst ⁻¹' (E : Set X) ⊆ u) (h2 : fst ⁻¹' (fst '' s) \ outer '' Q ⊆ u) : s ⊆ u := by
  intro p hp
  by_cases h : fst p ∈ Z
  · exact h1 (hE ⟨mem_image_of_mem _ hp, h⟩)
  · refine h2 ⟨mem_image_of_mem _ hp, ?_⟩
    rintro ⟨y, hy, rfl⟩
    exact h (hQ hy)

omit [TopologicalSpace X] in
private theorem finite_fst_preimage {s : Set X} (hs : s.Finite) :
    (fst ⁻¹' s : Set (AlexandroffDuplicate X)).Finite := by
  refine ((hs.image inner).union (hs.image outer)).subset fun p hp ↦ ?_
  induction p using AlexandroffDuplicate.induction with
  | inner x => exact Or.inl ⟨x, hp, rfl⟩
  | outer x => exact Or.inr ⟨x, hp, rfl⟩

/-- An open set containing the inner points above a finite set contains a cylinder over a
neighbourhood of it with finitely many isolated points removed. -/
private theorem exists_cylinder_finite {u : Set (AlexandroffDuplicate X)} (hu : IsOpen u)
    {G : Set X} (hG : G.Finite) (h : inner '' G ⊆ u) :
    ∃ W : Set X, IsOpen W ∧ G ⊆ W ∧ ∃ F : Set X, F.Finite ∧ fst ⁻¹' W \ outer '' F ⊆ u := by
  choose! W hW hxW F hF hs using fun x (hx : x ∈ G) ↦
    exists_cylinder_subset hu (h (mem_image_of_mem inner hx))
  refine ⟨⋃ x ∈ G, W x, isOpen_biUnion hW, fun x hx ↦ mem_biUnion hx (hxW x hx),
    ⋃ x ∈ G, F x, hG.biUnion hF, fun p hp ↦ ?_⟩
  obtain ⟨x, hx, hpx⟩ := mem_iUnion₂.mp hp.1
  exact hs x hx ⟨hpx, fun h ↦ hp.2 (image_mono (subset_biUnion_of_mem hx) h)⟩

open CoverGames

variable {r : Size}

private theorem allows_singleton {α : Type*} (a : α) : r.allows ({a} : Set α) := by
  cases r with
  | one => exact ⟨a, rfl⟩
  | fin => exact finite_singleton a

private theorem countable_of_allows {α : Type*} {s : Set α} (h : r.allows s) : s.Countable := by
  cases r with
  | one =>
    obtain ⟨a, rfl⟩ := h
    exact countable_singleton a
  | fin => exact Set.Finite.countable h

private theorem allows_image {α β : Type*} (f : α → β) {s : Set α} (h : r.allows s) :
    r.allows (f '' s) := by
  cases r with
  | one =>
    obtain ⟨a, rfl⟩ := h
    exact ⟨f a, image_singleton⟩
  | fin => exact Set.Finite.image f h

/-- The Menger and Rothberger properties lift to the duplicate. -/
theorem wins_point_lift (h : Wins .point r .sequence X) :
    Wins .point r .sequence (AlexandroffDuplicate X) := by
  classical
  have key (U : ℕ → Set (Set (AlexandroffDuplicate X))) (hU : ∀ n, Legal .point (U n)) :
      ∃ V : ℕ → Set (Set (AlexandroffDuplicate X)), (∀ n, V n ⊆ U n ∧ r.allows (V n)) ∧
        Covers .point (⋃ n, V n) := by
    obtain ⟨F, _, hw⟩ := h.out
    let W (l : ℕ) : Set (Set X) := {W | IsOpen W ∧ ∃ u ∈ U (2 * l),
      ∃ F : Set X, F.Finite ∧ fst ⁻¹' W \ outer '' F ⊆ u}
    have hc (l) : Covers .point (W l) := by
      rintro _ ⟨x, rfl⟩
      obtain ⟨u, hu, hxu⟩ := (hU (2 * l)).2.2.2 {inner x} ⟨_, rfl⟩
      obtain ⟨V, hV, hxV, F, hF, hs⟩ := exists_cylinder_finite ((hU _).2.1 u hu)
        (finite_singleton x) (by rwa [image_singleton])
      exact ⟨V, ⟨hV, u, hu, F, hF, hs⟩, hxV⟩
    have hne : Nonempty X ∨ IsEmpty X := (isEmpty_or_nonempty X).symm
    rcases hne with ⟨⟨x₀⟩⟩ | hem
    swap
    · choose v hv using fun n ↦ (hU n).1
      refine ⟨fun n ↦ {v n}, fun n ↦ ⟨singleton_subset_iff.mpr (hv n), allows_singleton _⟩, ?_⟩
      rintro _ ⟨p, rfl⟩
      exact (hem.false (fst p)).elim
    have hW (l) : Legal .point (W l) := by
      refine ⟨?_, fun _ h ↦ h.1, fun h ↦ (h rfl).elim, hc l⟩
      obtain ⟨V, hV, _⟩ := hc l {x₀} ⟨_, rfl⟩
      exact ⟨V, hV⟩
    obtain ⟨hs, hcov⟩ := hw W hW
    choose! ρ hρ E hE hρE using fun l V (hV : V ∈ W l) ↦ hV.2
    let Q : Set X := ⋃ l, ⋃ V ∈ F W l, E l V
    have hQ : Q.Countable := countable_iUnion fun l ↦
      (countable_of_allows (hs l).2).biUnion fun V hV ↦ (hE l V ((hs l).1 hV)).countable
    obtain ⟨g, hg⟩ := (hQ.insert x₀).exists_eq_range (insert_nonempty _ _)
    choose v hv hgv using fun l ↦ (hU (2 * l + 1)).2.2.2 {outer (g l)} ⟨_, rfl⟩
    refine ⟨fun n ↦ if n % 2 = 0 then ρ (n / 2) '' F W (n / 2) else {v (n / 2)},
      fun n ↦ ?_, ?_⟩
    · rcases Nat.even_or_odd' n with ⟨l, rfl | rfl⟩
      · simp only [Nat.mul_mod_right, ↓reduceIte, Nat.mul_div_cancel_left l two_pos]
        exact ⟨image_subset_iff.mpr fun V hV ↦ hρ l V ((hs l).1 hV), allows_image _ (hs l).2⟩
      · have h1 : (2 * l + 1) % 2 = 1 := by omega
        have h2 : (2 * l + 1) / 2 = l := by omega
        simp only [h1, h2, one_ne_zero, ↓reduceIte]
        exact ⟨singleton_subset_iff.mpr (hv l), allows_singleton _⟩
    · rintro _ ⟨p, rfl⟩
      by_cases hp : p ∈ outer '' Q
      · obtain ⟨y, hy, rfl⟩ := hp
        obtain ⟨l, rfl⟩ : y ∈ range g := hg ▸ Or.inr hy
        refine ⟨v l, mem_iUnion.mpr ⟨2 * l + 1, ?_⟩, hgv l⟩
        have h1 : (2 * l + 1) % 2 = 1 := by omega
        have h2 : (2 * l + 1) / 2 = l := by omega
        simp only [h1, h2, one_ne_zero, ↓reduceIte]
        rfl
      · obtain ⟨V, hV, hpV⟩ := hcov {fst p} ⟨_, rfl⟩
        obtain ⟨l, hl⟩ := mem_iUnion.mp hV
        refine ⟨ρ l V, mem_iUnion.mpr ⟨2 * l, ?_⟩, singleton_subset_iff.mpr
          (hρE l V ((hs l).1 hl) ⟨hpV rfl, fun h ↦ hp ?_⟩)⟩
        · simp only [Nat.mul_mod_right, ↓reduceIte, Nat.mul_div_cancel_left l two_pos]
          exact mem_image_of_mem _ hl
        · exact image_mono (subset_iUnion_of_subset l (subset_biUnion_of_mem hl)) h
  choose! V hV hcov using key
  exact ⟨V, fun U U' n hU ↦ by rw [show U = U' from funext fun i ↦ hU i trivial],
    fun U hU ↦ ⟨hV U hU, hcov U hU⟩⟩

/-- One selection for a given finite set `E`. -/
private theorem omega_column (h : Wins .omega r .sequence X) (E : Finset X)
    (U : ℕ → Set (Set (AlexandroffDuplicate X))) (hU : ∀ n, Legal .omega (U n)) :
    ∃ (V : ℕ → Set (Set (AlexandroffDuplicate X))) (Q : Set X), Q.Countable ∧
      (∀ l, V l ⊆ U l ∧ r.allows (V l)) ∧ ∀ S : Set X, S.Finite → ∃ l, ∃ u ∈ V l,
        fst ⁻¹' (E : Set X) ⊆ u ∧ fst ⁻¹' S \ outer '' Q ⊆ u := by
  classical
  by_cases hb : ∃ l, ∃ u ∈ U l, fst ⁻¹' (E : Set X) ⊆ u ∧
      ∃ F : Set X, F.Finite ∧ (outer '' F)ᶜ ⊆ u
  · obtain ⟨l, u, hu, hE, F, hF, hs⟩ := hb
    choose v hv using fun n ↦ (hU n).1
    refine ⟨fun n ↦ if n = l then {u} else {v n}, F, hF.countable, fun n ↦ ?_, fun S _ ↦
      ⟨l, u, by simp, hE, fun p hp ↦ hs hp.2⟩⟩
    by_cases hn : n = l
    · subst hn
      simpa using ⟨hu, allows_singleton u⟩
    · simpa [hn] using ⟨hv n, allows_singleton (v n)⟩
  · obtain ⟨F, _, hw⟩ := h.out
    let W (l : ℕ) : Set (Set X) := {W | IsOpen W ∧ ∃ u ∈ U l, fst ⁻¹' (E : Set X) ⊆ u ∧
      ∃ F : Set X, F.Finite ∧ fst ⁻¹' W \ outer '' F ⊆ u}
    have hc (l) : Covers .omega (W l) := by
      intro G (hG : G.Finite)
      obtain ⟨u, hu, hs⟩ := (hU l).2.2.2 (fst ⁻¹' (G ∪ E))
        (finite_fst_preimage (hG.union E.finite_toSet))
      obtain ⟨V, hV, hGV, F, hF, hs'⟩ := exists_cylinder_finite ((hU _).2.1 u hu) hG
        (image_subset_iff.mpr fun x hx ↦ hs (Or.inl hx))
      exact ⟨V, ⟨hV, u, hu, fun p hp ↦ hs (Or.inr hp), F, hF, hs'⟩, hGV⟩
    have hW (l) : Legal .omega (W l) := by
      refine ⟨?_, fun _ h ↦ h.1, fun _ ⟨_, u, hu, hE, F, hF, hs⟩ ↦
        hb ⟨l, u, hu, hE, F, hF, fun p hp ↦ hs ⟨trivial, hp⟩⟩, hc l⟩
      obtain ⟨V, hV, _⟩ := hc l ∅ finite_empty
      exact ⟨V, hV⟩
    obtain ⟨hs, hcov⟩ := hw W hW
    choose! ρ hρ hρE K hK hρK using fun l V (hV : V ∈ W l) ↦ hV.2
    refine ⟨fun l ↦ ρ l '' F W l, ⋃ l, ⋃ V ∈ F W l, K l V, countable_iUnion fun l ↦
      (countable_of_allows (hs l).2).biUnion fun V hV ↦ (hK l V ((hs l).1 hV)).countable,
      fun l ↦ ⟨image_subset_iff.mpr fun V hV ↦ hρ l V ((hs l).1 hV), allows_image _ (hs l).2⟩,
      fun S hS ↦ ?_⟩
    obtain ⟨V, hV, hSV⟩ := hcov S hS
    obtain ⟨l, hl⟩ := mem_iUnion.mp hV
    have hl' := (hs l).1 hl
    refine ⟨l, _, mem_image_of_mem _ hl, hρE l V hl', fun p hp ↦ hρK l V hl' ⟨hSV hp.1, fun h ↦
      hp.2 (image_mono (subset_iUnion_of_subset l (subset_biUnion_of_mem hl)) h)⟩⟩

/-- The ω-Menger and ω-Rothberger properties lift to the duplicate. -/
theorem wins_omega_lift (h : Wins .omega r .sequence X) :
    Wins .omega r .sequence (AlexandroffDuplicate X) := by
  classical
  have key (U : ℕ → Set (Set (AlexandroffDuplicate X))) (hU : ∀ n, Legal .omega (U n)) :
      ∃ V : ℕ → Set (Set (AlexandroffDuplicate X)), (∀ n, V n ⊆ U n ∧ r.allows (V n)) ∧
        Covers .omega (⋃ n, V n) := by
    choose V Q hQ hV hcov using fun (E : Finset X) (m : ℕ) ↦
      omega_column h E (fun l ↦ U (Nat.pair m l)) fun l ↦ hU _
    obtain ⟨Z, hZ, hZQ⟩ := exists_closed (fun E ↦ ⋃ m, Q E m) fun E ↦ countable_iUnion (hQ E)
    obtain ⟨e, heZ, he⟩ := exists_enum hZ
    refine ⟨fun n ↦ V (e n.unpair.1) n.unpair.1 n.unpair.2, fun n ↦ ?_, fun s hs ↦ ?_⟩
    · simpa using hV (e n.unpair.1) n.unpair.1 n.unpair.2
    have hs' : (fst '' s).Finite := Set.Finite.image _ hs
    obtain ⟨m, hm⟩ := he (hs'.inter_of_left Z).toFinset (by simp)
    obtain ⟨l, u, hu, h1, h2⟩ := hcov (e m) m _ hs'
    refine ⟨u, mem_iUnion.mpr ⟨Nat.pair m l, by simpa using hu⟩, subset_of_part
      (hZQ _ (heZ m) |>.trans' (subset_iUnion _ m)) (E := e m) ?_ h1 h2⟩
    simp [hm]
  choose! V hV hcov using key
  exact ⟨V, fun U U' n hU ↦ by rw [show U = U' from funext fun i ↦ hU i trivial],
    fun U hU ↦ ⟨hV U hU, hcov U hU⟩⟩

open SelectionPrinciples

/-- Blocks catching every finite set together with a given finite set `E`. -/
private theorem groupable_column (h : OmegaChooseGroupable X) (E : Finset X)
    {U : Set (Set (AlexandroffDuplicate X))} (hU : U ∈ omegaCovers (AlexandroffDuplicate X)) :
    ∃ (C : ℕ → Set (Set (AlexandroffDuplicate X))) (Q : Set X), Q.Countable ∧
      (∀ k, (C k).Finite ∧ C k ⊆ U) ∧ Pairwise (fun i j ↦ Disjoint (C i) (C j)) ∧
      ∀ S : Set X, S.Finite → ∀ᶠ k in atTop, ∃ u ∈ C k,
        fst ⁻¹' (E : Set X) ⊆ u ∧ fst ⁻¹' S \ outer '' Q ⊆ u := by
  classical
  let Big := {u ∈ U | fst ⁻¹' (E : Set X) ⊆ u ∧ ∃ Q : Set X, Q.Countable ∧ (outer '' Q)ᶜ ⊆ u}
  by_cases hB : Big.Infinite
  · let e := hB.natEmbedding
    choose Q hQ hs using fun k ↦ (e k).property.2.2
    refine ⟨fun k ↦ {(e k).val}, ⋃ k, Q k, countable_iUnion hQ, fun k ↦ ⟨finite_singleton _,
      singleton_subset_iff.mpr (e k).property.1⟩, fun i j hij ↦ disjoint_singleton.mpr fun h ↦
        hij (e.injective (Subtype.ext h)), fun S _ ↦ Eventually.of_forall fun k ↦
          ⟨_, rfl, (e k).property.2.1, fun p hp ↦ hs k fun h ↦ hp.2 ?_⟩⟩
    exact image_mono (subset_iUnion Q k) h
  rw [not_infinite] at hB
  let W : Set (Set X) := {W | IsOpen W ∧ ∃ u ∈ U \ Big, fst ⁻¹' (E : Set X) ⊆ u ∧
    ∃ F : Set X, F.Finite ∧ fst ⁻¹' W \ outer '' F ⊆ u}
  have hW : W ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset (fun _ h ↦ h.1) ?_ fun G ↦ ?_
    · rintro ⟨_, u, hu, hE, F, hF, hs⟩
      exact hu.2 ⟨hu.1, hE, F, hF.countable, fun p hp ↦ hs ⟨trivial, hp⟩⟩
    · obtain ⟨u, hu, hs⟩ := hU.2.finite_subset_avoid
        (finite_fst_preimage (G ∪ E).finite_toSet).toFinset hB
      rw [Finite.coe_toFinset, Finset.coe_union] at hs
      obtain ⟨V, hV, hGV, F, hF, hs'⟩ := exists_cylinder_finite (hU.1.isOpen u hu.1)
        G.finite_toSet (image_subset_iff.mpr fun x hx ↦ hs (Or.inl hx))
      exact ⟨V, ⟨hV, u, hu, fun p hp ↦ hs (Or.inr hp), F, hF, hs'⟩, hGV⟩
  obtain ⟨V, hVW, hV, B, hB', _, hBV, _⟩ := h W hW
  have hVc : V.Countable := hBV ▸ countable_iUnion fun n ↦ (hB' n).1.countable
  choose! ρ hρ hρE F hF hρF using fun w (hw : w ∈ W) ↦ hw.2
  let Q : Set X := ⋃ w ∈ V, F w
  have hQ : Q.Countable := hVc.biUnion fun w hw ↦ (hF w (hVW hw)).countable
  -- the part of the space captured by one member of the original cover
  let T (u : Set (AlexandroffDuplicate X)) : Set X := ⋃ w ∈ {w ∈ V | ρ w = u}, w
  have hTu (u) : fst ⁻¹' T u \ outer '' Q ⊆ u := by
    rintro p ⟨hp, hpQ⟩
    obtain ⟨w, ⟨hw, rfl⟩, hpw⟩ := mem_iUnion₂.mp hp
    exact hρF w (hVW hw) ⟨hpw, fun h ↦ hpQ (image_mono (subset_biUnion_of_mem hw) h)⟩
  have hT : T '' (ρ '' V) ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun G ↦ ?_
    · rintro _ ⟨u, _, rfl⟩
      exact isOpen_biUnion fun w hw ↦ (hVW hw.1).1
    · rintro ⟨_, ⟨w, hw, rfl⟩, hu⟩
      refine (hρ w (hVW hw)).2 ⟨(hρ w (hVW hw)).1, hρE w (hVW hw), Q, hQ, fun p hp ↦
        hTu (ρ w) ⟨?_, hp⟩⟩
      rw [hu]
      trivial
    · obtain ⟨w, hw, hG⟩ := hV.2.finite_subset G
      exact ⟨_, mem_image_of_mem T (mem_image_of_mem ρ hw),
        hG.trans (subset_biUnion_of_mem (u := id) (show w ∈ {w' ∈ V | ρ w' = ρ w} from ⟨hw, rfl⟩))⟩
  obtain ⟨V', hV', _, C, hC, hCd, hCV, hCe⟩ := h _ hT
  have hCT (k) : C k ⊆ T '' (ρ '' V) := (hCV ▸ subset_iUnion C k).trans hV'
  choose! σ hσ hσT using fun t (ht : t ∈ T '' (ρ '' V)) ↦ ht
  refine ⟨fun k ↦ σ '' C k, Q, hQ, fun k ↦ ⟨(hC k).1.image σ, ?_⟩, fun i j hij ↦ ?_,
    fun S hS ↦ (hCe hS.toFinset).mono ?_⟩
  · rintro _ ⟨t, ht, rfl⟩
    obtain ⟨w, hw, he⟩ := hσ t (hCT k ht)
    exact he ▸ (hρ w (hVW hw)).1
  · refine disjoint_left.mpr ?_
    rintro _ ⟨t, ht, rfl⟩ ⟨t', ht', he⟩
    refine disjoint_left.mp (hCd hij) ht ?_
    rwa [← hσT t (hCT i ht), ← he, hσT t' (hCT j ht')]
  · rintro k ⟨t, ht, hSt⟩
    rw [Finite.coe_toFinset] at hSt
    obtain ⟨w, hw, he⟩ := hσ t (hCT k ht)
    refine ⟨σ t, mem_image_of_mem σ ht, he ▸ hρE w (hVW hw), fun p hp ↦ hTu (σ t) ⟨?_, hp.2⟩⟩
    change fst p ∈ T (σ t)
    rw [hσT t (hCT k ht)]
    exact hSt hp.1

/-- The duplicate of a space with groupable ω-subcovers has groupable ω-subcovers. -/
theorem omegaChooseGroupable_lift (h : OmegaChooseGroupable X) :
    OmegaChooseGroupable (AlexandroffDuplicate X) := by
  classical
  intro U hU
  choose C Q hQ hC hCd hCe using fun E ↦ groupable_column h E hU
  obtain ⟨Z, hZ, hZQ⟩ := exists_closed Q hQ
  obtain ⟨e, heZ, he⟩ := exists_enum hZ
  -- late blocks avoid a given finite family
  have hfresh (E : Finset X) (A : Set (Set (AlexandroffDuplicate X))) (hA : A.Finite) (n : ℕ) :
      ∃ k ≥ n, (C E k).Nonempty ∧ Disjoint (C E k) A := by
    have h1 : ∀ᶠ k in atTop, ∀ a ∈ A, a ∉ C E k := by
      refine hA.eventually_all.mpr fun a _ ↦ ?_
      by_cases ha : ∃ i, a ∈ C E i
      · obtain ⟨i, hi⟩ := ha
        filter_upwards [eventually_gt_atTop i] with k hk hak
        exact disjoint_left.mp (hCd E hk.ne) hi hak
      · exact Eventually.of_forall fun k hk ↦ ha ⟨k, hk⟩
    obtain ⟨k, hk, ⟨u, hu, _⟩, hn⟩ := (h1.and ((hCe E ∅ finite_empty).and
      (eventually_ge_atTop n))).exists
    exact ⟨k, hn, ⟨u, hu⟩, disjoint_left.mpr fun a ha haA ↦ hk a haA ha⟩
  choose! κ hκ hκne hκd using hfresh
  let F (n : ℕ) (A : Set (Set (AlexandroffDuplicate X))) : Set (Set (AlexandroffDuplicate X)) :=
    ⋃ i ∈ Iic n, C (e i) (κ (e i) A n)
  have hfin (n A) : (F n A).Finite := (finite_Iic n).biUnion fun i _ ↦ (hC _ _).1
  let A : ℕ → Set (Set (AlexandroffDuplicate X)) := Nat.rec ∅ fun n a ↦ a ∪ F n a
  have hA (n) : (A n).Finite := by
    induction n with
    | zero => exact finite_empty
    | succ n ih => exact ih.union (hfin n _)
  have hmono : Monotone A := monotone_nat_of_le_succ fun n ↦ subset_union_left
  have hdis {i j} (hij : i < j) : Disjoint (F i (A i)) (F j (A j)) := by
    refine Set.disjoint_left.mpr fun u hi hj ↦ ?_
    obtain ⟨l, _, hl⟩ := mem_iUnion₂.mp hj
    exact disjoint_left.mp (hκd (e l) (A j) (hA j) j) hl
      (hmono hij (show u ∈ A i ∪ F i (A i) from Or.inr hi))
  refine omegaGroupable_of_blocks hU (fun n ↦ F n (A n)) (fun n ↦ ⟨hfin n _, ?_, ?_⟩)
    (fun _ _ h ↦ (lt_or_gt_of_ne h).elim hdis fun e ↦ (hdis e).symm) fun s ↦ ?_
  · obtain ⟨u, hu⟩ := hκne (e 0) (A n) (hA n) n
    exact ⟨u, mem_biUnion (mem_Iic.mpr n.zero_le) hu⟩
  · exact iUnion₂_subset fun i _ ↦ (hC _ _).2
  · have hs : (fst '' (s : Set (AlexandroffDuplicate X))).Finite := s.finite_toSet.image _
    obtain ⟨m, hm⟩ := he (hs.inter_of_left Z).toFinset (by simp)
    obtain ⟨K, hK⟩ := eventually_atTop.mp (hCe (e m) _ hs)
    filter_upwards [eventually_ge_atTop (max m K)] with n hn
    obtain ⟨u, hu, h1, h2⟩ := hK (κ (e m) (A n) n)
      (((le_max_right _ _).trans hn).trans (hκ (e m) (A n) (hA n) n))
    refine ⟨u, mem_biUnion (mem_Iic.mpr ((le_max_left _ _).trans hn)) hu,
      subset_of_part (hZQ _ (heZ m)) (E := e m) ?_ h1 h2⟩
    simp [hm]

/-- A space has groupable ω-subcovers if its duplicate does. -/
theorem omegaChooseGroupable_reflect (h : OmegaChooseGroupable (AlexandroffDuplicate X)) :
    OmegaChooseGroupable X :=
  h.image continuous_fst fun x ↦ ⟨inner x, rfl⟩

end TopologyByExample.AlexandroffDuplicate
