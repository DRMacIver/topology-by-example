/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldOriginProfile
public import TopologyByExample.Spaces.GoodManifoldPositive

/-!
# Ordinal obstructions for flexible origin topologies

The common-point property for uncountable closed sets, failure of countable
metacompactness, and failure of complete normality depend only on the origin
profile. Compact clopen pieces may therefore be chosen simultaneously with the
surface geometry. No existence of a surface or placement is asserted here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology

namespace TopologyByExample.GoodManifold.OriginProfile

open OrdinalCombinatorics

variable {G : ClubGuessingStarSequence} {S : StationaryLevels} (P : OriginProfile G S)

/-- A cofinal ladder intersection in the preceding level converges to its centre. -/
theorem mem_closure_of_hits {A : Set P.Space} (a : LimitStage) (n : ℕ)
    (ha : S.level a = n + 1) (hA : ∀ x ∈ A, S.level x = n)
    (hh : (G.ladder a).HitsCofinally A) : P.ofIndex a.val ∈ closure A := by
  rw [mem_closure_iff]
  intro U hU haU
  obtain ⟨k, hk⟩ := P.ladderTail a U hU haU
  obtain ⟨j, hj, hjA⟩ := hh ((G.ladder a).point k) ((G.ladder a).below k)
  have hkj : k < j := (G.ladder a).strictMono.lt_iff_lt.1 hj
  obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : j ≠ 0)
  exact ⟨(G.ladder a).point (i + 1), hk i (by omega) (by rw [hA _ hjA, ha]), hjA⟩

/-- Uncountability on a level forces a club of points of the next level into a closed set. -/
theorem club_next_level {A : Set P.Space} (hAc : IsClosed A) (n : ℕ)
    (hAn : ¬{x ∈ A | S.level x = n}.Countable) :
    ∃ C : Set Index, IsClub C ∧ ∀ a ∈ C, S.level a = n + 1 → P.ofIndex a ∈ A := by
  obtain ⟨C, hC, hCA⟩ := G.guesses {x ∈ A | S.level x = n} hAn
  refine ⟨C, hC, ?_⟩
  intro a ha hlev
  obtain ⟨halim, hh⟩ := hCA a ha
  apply hAc.closure_subset
  apply closure_mono (s := {x ∈ A | S.level x = n}) (t := A) (fun _ hx ↦ hx.1)
  exact P.mem_closure_of_hits (A := {x ∈ A | S.level x = n})
    ⟨a, halim⟩ n hlev (fun _ hx ↦ hx.2) hh

/-- A closed set uncountable on one level is uncountable on the next. -/
theorem uncountable_next_level {A : Set P.Space} (hAc : IsClosed A) (n : ℕ)
    (hAn : ¬{x ∈ A | S.level x = n}.Countable) :
    ¬{x ∈ A | S.level x = n + 1}.Countable := by
  obtain ⟨C, hC, hCA⟩ := P.club_next_level hAc n hAn
  apply uncountable_of_isStationary
  exact (isStationary_inter_club (S.stationary (n + 1)) hC).mono
    (fun a ha ↦ ⟨hCA a ha.2 ha.1, ha.1⟩)

/-- Uncountability propagates through all later finite levels. -/
theorem uncountable_later_level {A : Set P.Space} (hAc : IsClosed A)
    {n m : ℕ} (hnm : n ≤ m) (hAn : ¬{x ∈ A | S.level x = n}.Countable) :
    ¬{x ∈ A | S.level x = m}.Countable := by
  induction m, hnm using Nat.le_induction with
  | base => exact hAn
  | succ m _ ih => exact P.uncountable_next_level hAc m ih

/-- An uncountable set has an uncountable intersection with one finite level. -/
theorem exists_uncountable_level {A : Set P.Space} (hA : ¬A.Countable) :
    ∃ n, ¬{x ∈ A | S.level x = n}.Countable := by
  by_contra! hc
  apply hA
  apply (countable_iUnion hc).mono
  intro x hx
  exact mem_iUnion.2 ⟨S.level x, hx, rfl⟩

/-- Two uncountable closed subsets of Good's ordinal space intersect. -/
theorem closed_inter_nonempty {A B : Set P.Space}
    (hAc : IsClosed A) (hBc : IsClosed B) (hA : ¬A.Countable) (hB : ¬B.Countable) :
    (A ∩ B).Nonempty := by
  obtain ⟨n, hn⟩ := P.exists_uncountable_level hA
  obtain ⟨m, hm⟩ := P.exists_uncountable_level hB
  let k := max n m
  have hAk := P.uncountable_later_level hAc (le_max_left n m) hn
  have hBk := P.uncountable_later_level hBc (le_max_right n m) hm
  obtain ⟨C, hC, hCA⟩ := P.club_next_level hAc k hAk
  obtain ⟨D, hD, hDB⟩ := P.club_next_level hBc k hBk
  obtain ⟨a, ha, haC, haD⟩ := S.stationary (k + 1)
    (hC.inter omegaOne_cof_ne_aleph0 hD)
  exact ⟨a, hCA a haC ha, hDB a haD ha⟩

/-- A closed set confined to finitely many lower levels is countable. -/
theorem countable_closed_below {A : Set P.Space} (hAc : IsClosed A) (n : ℕ)
    (hAn : A ⊆ {x | S.level x < n}) : A.Countable := by
  by_contra hA
  obtain ⟨m, hm⟩ := P.exists_uncountable_level hA
  have hu := P.uncountable_later_level hAc (le_max_left m n) hm
  apply hu
  have he : {x ∈ A | S.level x = max m n} = ∅ := by
    apply eq_empty_iff_forall_notMem.2
    rintro x ⟨hx, he⟩
    have hh := hAn hx
    change S.level x < n at hh
    rw [he] at hh
    exact (not_lt_of_ge (le_max_right m n)) hh
  rw [he]
  exact countable_empty

/-- Good's ordinal space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace P.Space := by
  intro h
  let := h
  let F (n : ℕ) : Set P.Space := {x | n ≤ S.level x}
  have hFc (n : ℕ) : IsClosed (F n) := by
    convert (P.isOpen_level_lt n).isClosed_compl using 1
    ext x
    change n ≤ S.level x ↔ ¬S.level x < n
    exact not_lt.symm
  have hFm : Antitone F := fun _ _ h _ hx ↦ h.trans hx
  have hFe : ⋂ n, F n = ∅ := by
    apply eq_empty_iff_forall_notMem.2
    intro x hx
    exact Nat.not_succ_le_self _ (mem_iInter.1 hx (S.level x + 1))
  obtain ⟨U, hUo, hFU, hUe⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hFc hFm hFe
  have hc (n : ℕ) : (U n)ᶜ.Countable := by
    apply P.countable_closed_below (hUo n).isClosed_compl n
    intro x hx
    change S.level x < n
    exact lt_of_not_ge (fun hn ↦ hx (hFU n hn))
  have hu : (univ : Set P.Space).Countable := by
    have hcU := countable_iUnion hc
    rwa [← compl_iInter, hUe, compl_empty] at hcU
  exact uncountable_of_isStationary IsStationary.univ hu


/-- Disjoint subsets of a single level are separated sets in the whole space. -/
theorem disjoint_closure_of_level {H K : Set P.Space} (n : ℕ)
    (hH : ∀ x ∈ H, S.level x = n) (hK : ∀ x ∈ K, S.level x = n)
    (hd : Disjoint H K) : Disjoint (closure H) K := by
  apply disjoint_left.2
  intro x hx hKx
  obtain ⟨U, hU, hxU, hUl⟩ := P.exists_lower_neighbourhood x
  obtain ⟨y, hyU, hyH⟩ := mem_closure_iff.1 hx U hU hxU
  rcases hUl y hyU with h | h
  · subst y
    exact disjoint_left.1 hd hyH hKx
  · rw [hH y hyH, hK x hKx] at h
    exact h.false

/-- An open neighbourhood of a stationary part of level one meets level zero uncountably. -/
theorem uncountable_open_trace {H : Set Index} (hH : IsStationary H)
    (hHlev : ∀ a ∈ H, S.level a = 1) {U : Set P.Space} (hU : IsOpen U)
    (hHU : ∀ a ∈ H, P.ofIndex a ∈ U) :
    ¬{x ∈ U | S.level x = 0}.Countable := by
  intro hc
  obtain ⟨b, hb⟩ := exists_bound_of_countable hc
  obtain ⟨C, hC, hCS⟩ := G.guesses {a | S.level a = 0}
    (uncountable_of_isStationary (S.stationary 0))
  obtain ⟨a, haH, haC, hba⟩ := hH (hC.inter omegaOne_cof_ne_aleph0 (isClub_Ioi b))
  obtain ⟨halim, hh⟩ := hCS a haC
  have hcl : P.ofIndex a ∈ closure {x : P.Space | S.level x = 0} :=
    P.mem_closure_of_hits ⟨a, halim⟩ 0 (hHlev a haH) (fun _ hx ↦ hx) hh
  obtain ⟨x, hx, hx0⟩ := mem_closure_iff.1 hcl
    (U ∩ {x : P.Space | b < x}) (hU.inter (P.isOpen_tail b))
      ⟨hHU a haH, hba⟩
  exact (not_lt_of_ge (show b ≤ (x : Index) from hx.2.le))
    (show (x : Index) < b from hb ⟨hx.1, hx0⟩)

/-- Open neighbourhoods of two stationary subsets of level one must intersect. -/
theorem open_neighbourhoods_intersect {H K : Set Index}
    (hH : IsStationary H) (hK : IsStationary K)
    (hHlev : ∀ a ∈ H, S.level a = 1) (hKlev : ∀ a ∈ K, S.level a = 1)
    {U V : Set P.Space} (hU : IsOpen U) (hV : IsOpen V)
    (hHU : ∀ a ∈ H, P.ofIndex a ∈ U)
    (hKV : ∀ a ∈ K, P.ofIndex a ∈ V) : (U ∩ V).Nonempty := by
  have hA := P.uncountable_open_trace hH hHlev hU hHU
  obtain ⟨C, hC, hCA⟩ := G.guesses {x ∈ U | S.level x = 0} hA
  obtain ⟨a, haK, haC⟩ := hK hC
  obtain ⟨halim, hh⟩ := hCA a haC
  have hcl := P.mem_closure_of_hits (A := {x ∈ U | S.level x = 0})
    ⟨a, halim⟩ 0 (hKlev a haK) (fun _ hx ↦ hx.2) hh
  obtain ⟨x, hxV, hxU, _⟩ := mem_closure_iff.1 hcl V hV (hKV a haK)
  exact ⟨x, hxU, hxV⟩

/-- Good's ordinal Dowker space is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace P.Space := by
  intro h
  let := h
  obtain ⟨T, hT, hdis⟩ := exists_stationary_sequence (S.stationary 1)
  let H : Set P.Space := T 0
  let K : Set P.Space := T 1
  have hHlev : ∀ x ∈ H, S.level x = 1 := (hT 0).2
  have hKlev : ∀ x ∈ K, S.level x = 1 := (hT 1).2
  have hd : Disjoint H K := hdis (by decide : (0 : ℕ) ≠ 1)
  have hsep : SeparatedNhds H K := separatedNhds_iff_disjoint.2
    (completely_normal (P.disjoint_closure_of_level 1 hHlev hKlev hd)
      (P.disjoint_closure_of_level 1 hKlev hHlev hd.symm).symm)
  obtain ⟨U, V, hU, hV, hHU, hKV, hUV⟩ := hsep
  obtain ⟨x, hxU, hxV⟩ := P.open_neighbourhoods_intersect (hT 0).1 (hT 1).1
    (hT 0).2 (hT 1).2 hU hV hHU hKV
  exact disjoint_left.1 hUV hxU hxV


/-- The positive part of Good's ordinal topology. -/
abbrev PositiveSpace := {a : P.Space // zero < (a : Index)}

/-- Zero is an isolated clopen point, independently of its assigned level. -/
theorem isClopen_zero : IsClopen ({P.ofIndex zero} : Set (P.Space)) := by
  convert P.isClopen_initial zero using 1
  ext a
  change a = P.ofIndex zero ↔ (a : Index) ≤ zero
  exact ⟨fun h ↦ h ▸ le_rfl, fun h ↦ le_antisymm h (zero_le a)⟩

/-- The positive part is clopen. -/
theorem isClopen_positive : IsClopen {a : P.Space | zero < (a : Index)} := by
  convert (P.isClopen_initial zero).compl using 1
  ext a
  change zero < (a : Index) ↔ ¬(a : Index) ≤ zero
  exact lt_iff_not_ge

/-- The positive part embeds as a clopen subspace of the ordinal construction. -/
theorem isClosedEmbedding_positive :
    IsClosedEmbedding (Subtype.val : P.PositiveSpace → P.Space) :=
  (P.isClopen_positive).isClosed.isClosedEmbedding_subtypeVal

/-- The complement of zero is exactly the positive ordinal subspace. -/
def complementZeroHomeomorph :
    ({P.ofIndex zero}ᶜ : Set (P.Space)) ≃ₜ P.PositiveSpace :=
  Homeomorph.setCongr (s := ({P.ofIndex zero}ᶜ : Set (P.Space)))
    (t := {a : P.Space | zero < (a : Index)}) (by
    ext a
    change a ≠ P.ofIndex zero ↔ zero < (a : Index)
    exact ⟨fun h ↦ lt_of_le_of_ne (zero_le a) h.symm, fun h ↦ ne_of_gt h⟩)

/-- Deleting zero leaves a space which is not countably metacompact. -/
theorem positive_not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace (P.PositiveSpace) := by
  intro h
  let A : Set (P.Space) := {P.ofIndex zero}
  let : CountablyMetacompactSpace (Aᶜ : Set (P.Space)) :=
    (Homeomorph.countablyMetacompactSpace_iff (P.complementZeroHomeomorph)).2 h
  have hs : CountablyMetacompactSpace (A ⊕ (Aᶜ : Set (P.Space))) :=
    countablyMetacompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  exact P.not_countablyMetacompactSpace
    ((Homeomorph.countablyMetacompactSpace_iff
      (clopenSumHomeomorph A (P.isClopen_zero))).1 hs)

/-- Deleting zero leaves a space which is not completely normal. -/
theorem positive_not_completelyNormalSpace : ¬CompletelyNormalSpace (P.PositiveSpace) := by
  intro h
  let A : Set (P.Space) := {P.ofIndex zero}
  let : CompletelyNormalSpace (Aᶜ : Set (P.Space)) :=
    (Homeomorph.completelyNormalSpace_iff (P.complementZeroHomeomorph)).2 h
  have hs : CompletelyNormalSpace (A ⊕ (Aᶜ : Set (P.Space))) := inferInstance
  exact P.not_completelyNormalSpace
    ((Homeomorph.completelyNormalSpace_iff
      (clopenSumHomeomorph A (P.isClopen_zero))).1 hs)


end TopologyByExample.GoodManifold.OriginProfile
