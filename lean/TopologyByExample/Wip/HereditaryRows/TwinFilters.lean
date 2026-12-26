/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Combine
import all TopologyByExample.Forcing.HechlerSplitting.TwinExtend

/-!
# Pairs of generic filters with related coordinates

Let `Q` be a relation between the coordinates of two generic filters for a finite support
iteration. Two generic filters are twins from the stage `γ` on if they agree below `γ` and `Q`
holds for their coordinates at all later stages.

* `Book.Twins`: this relation.
* `Book.Fair`: twins for an earlier stage extend to twins for the next stage, and the new
  coordinates may contain the values of two given conditions.
* `Book.exists_twins`: twins for an earlier stage extend to twins for each later stage which contain
  two given conditions, if one condition alone is always fair and the two conditions are fair.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel Hechler

variable {M : CTM.{u}} {B : Book M} {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
  {α β γ δ ε q q' : ZFSet.{u}} {G G' K K' : Set ZFSet.{u}}

/-- The filters `K` and `K'` agree below `γ`, and their coordinates at the stages from `γ` to `β`
are related by `Q`. -/
structure Twins (B : Book M) (Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (γ β : ZFSet.{u})
    (K K' : Set ZFSet.{u}) : Prop where
  base : B.res K γ = B.res K' γ
  rel : ∀ ε ∈ β, γ ⊆ ε → Q ε (B.coord K ε) (B.coord K' ε)

/-- At each stage from `γ` to `α`, twins which contain the restrictions of `q` and `q'` have
related generic coordinates which contain the values of `q` and `q'`. -/
@[expose] def Fair (B : Book M) (Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (γ α q q' : ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∈ α → γ ⊆ β → ∀ K K',
    IsGeneric (B.poset (B.index_lt hβ)) K → IsGeneric (B.poset (B.index_lt hβ)) K' →
      B.Twins Q γ β K K' → restrict q β ∈ K → restrict q' β ∈ K' →
        ∃ g g', IsGenericSet (B.ext β K) (aleph1In M.carrier) (B.rel hβ K) g ∧
          IsGenericSet (B.ext β K') (aleph1In M.carrier) (B.rel hβ K') g' ∧ Q β g g' ∧
            (∀ ζ, ZFSet.pair β ζ ∈ q → ζ ∈ g) ∧ ∀ ζ, ZFSet.pair β ζ ∈ q' → ζ ∈ g'

/-- Restrictions of fair conditions are fair. -/
theorem Fair.restrict (h : B.Fair Q γ α q q') (hO : ZFSet.IsOrdinal β) (hs : β ⊆ α) :
    B.Fair Q γ β (restrict q β) (restrict q' β) := by
  intro ε hε2 hεβ hγε K K' hK hK' ht h1 h2
  have hsub := hO.isTransitive _ hεβ
  rw [restrict_restrict hsub] at h1 h2
  obtain ⟨g, g', h3, h4, h5, h6, h7⟩ := h ε hε2 (hs hεβ) hγε K K' hK hK' ht h1 h2
  exact ⟨g, g', h3, h4, h5, fun ζ hζ ↦ h6 ζ (pair_mem_restrict.mp hζ).1,
    fun ζ hζ ↦ h7 ζ (pair_mem_restrict.mp hζ).1⟩

private theorem restrict_empty (β : ZFSet.{u}) : restrict (∅ : ZFSet.{u}) β = ∅ :=
  (ZFSet.eq_empty _).mpr fun x hx ↦ ZFSet.notMem_empty x (mem_restrict.mp hx).1

private theorem restrict_self (hα : B.Index α) (hq : q ∈ fsDomain M.carrier α) :
    Forcing.restrict q α = q :=
  ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ by
    obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp
      (((mem_fsDomain (B.index_mem hα)).mp hq).2.1 hz)
    exact pair_mem_restrict.mpr ⟨hz, hx⟩⟩

/-- Twins for a stage below `α` which extend the given filters for the stage `ε`. -/
private structure State (B : Book M) (Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (hα : B.Index α) (γ ε : ZFSet.{u}) (K K' : Set ZFSet.{u}) where
  st : ZFSet.{u}
  fst : Set ZFSet.{u}
  snd : Set ZFSet.{u}
  mem : st ∈ α
  sub : ε ⊆ st
  gen : IsGeneric (B.poset (B.index_of_mem hα mem)) fst
  gen' : IsGeneric (B.poset (B.index_of_mem hα mem)) snd
  res_fst : B.res fst ε = K
  res_snd : B.res snd ε = K'
  twins : B.Twins Q γ st fst snd

/-- **Twins which contain given conditions.** Suppose that single conditions are fair. If two
conditions are fair together and their restrictions belong to twins for an earlier stage, then the
twins extend to twins which contain the two conditions. -/
theorem exists_twins (hgood : ∀ β ∈ aleph2In M.carrier, B.Good β)
    (hone : ∀ α, B.Index α → ∀ q ∈ fsDomain M.carrier α, B.Fair Q γ α q ∅ ∧ B.Fair Q γ α ∅ q)
    (hα : B.Index α) (hε : B.Index ε) (hγ : B.Index γ) (hγε : γ ⊆ ε) (hs : ε ⊆ α)
    (hK : IsGeneric (B.poset hε) K) (hK' : IsGeneric (B.poset hε) K') (ht : B.Twins Q γ ε K K')
    (hq : q ∈ fsDomain M.carrier α) (hq' : q' ∈ fsDomain M.carrier α) (hf : B.Fair Q γ α q q')
    (hqK : Forcing.restrict q ε ∈ K) (hqK' : Forcing.restrict q' ε ∈ K') :
    ∃ G G', IsGeneric (B.poset hα) G ∧ IsGeneric (B.poset hα) G' ∧ B.res G ε = K ∧
      B.res G' ε = K' ∧ q ∈ G ∧ q' ∈ G' ∧ B.Twins Q γ α G G' := by
  induction α using ZFSet.inductionOn generalizing ε K K' q q' with
  | h α ih =>
    have hO := B.index_ordinal hα
    have hOε := B.index_ordinal hε
    by_cases hεα : ε ∈ α
    swap
    · obtain rfl : ε = α := hs.antisymm ((hOε.notMem_iff_subset hO).mp hεα)
      rw [restrict_self hε hq] at hqK
      rw [restrict_self hε hq'] at hqK'
      exact ⟨K, K', hK, hK', res_self hε hK, res_self hε hK', hqK, hqK', ht⟩
    by_cases hlim : ∀ β ∈ α, insert β β ∈ α
    swap
    · push Not at hlim
      obtain ⟨β, hβ, hn⟩ := hlim
      obtain rfl := eq_succ_of_notMem hO hβ hn
      have hβ2 : β ∈ aleph2In M.carrier := B.index_subset hα hβ
      have hβi := B.index_lt hβ2
      have hεβ : ε ⊆ β := by
        rcases ZFSet.mem_insert_iff.mp hεα with rfl | h
        exacts [fun _ h ↦ h, (hO.mem hβ).isTransitive _ h]
      have hss := sub_succ β
      obtain ⟨L, L', hL, hL', h1, h2, h3, h4, h5⟩ := ih β hβ hβi hε hγε hεβ hK hK' ht
        (restrict_mem_domain hα hβi hss hq) (restrict_mem_domain hα hβi hss hq')
        (hf.restrict (hO.mem hβ) hss) (by rwa [restrict_restrict hεβ])
        (by rwa [restrict_restrict hεβ])
      obtain ⟨g, g', hg, hg', hQ, h6, h7⟩ := hf β hβ2 hβ (hγε.trans hεβ) L L' hL hL' h5 h3 h4
      obtain ⟨G, hG, hr, hc⟩ := exists_combine hβ2 (hgood β hβ2) hL hg
      obtain ⟨G', hG', hr', hc'⟩ := exists_combine hβ2 (hgood β hβ2) hL' hg'
      refine ⟨G, G', hG, hG', ?_, ?_, ?_, ?_, ?_, fun η hη hγη ↦ ?_⟩
      · rw [← res_res hβi hε hεβ, hr, h1]
      · rw [← res_res hβi hε hεβ, hr', h2]
      · exact mem_of_top hβ2 hG hq (hr ▸ h3 : _ ∈ B.res G β).1 fun ζ hζ ↦ hc ▸ h6 ζ hζ
      · exact mem_of_top hβ2 hG' hq' (hr' ▸ h4 : _ ∈ B.res G' β).1 fun ζ hζ ↦ hc' ▸ h7 ζ hζ
      · have hγβ := hγε.trans hεβ
        rw [← res_res (G := G) hβi hγ hγβ, hr, ← res_res (G := G') hβi hγ hγβ, hr', h5.base]
      · rcases ZFSet.mem_insert_iff.mp hη with rfl | hη
        · rwa [hc, hc']
        · rw [← coord_res hα hβi hss hG hη, ← coord_res hα hβi hss hG' hη, hr, hr']
          exact h5.rel η hη hγη
    -- the limit case
    let St := State B Q hα γ ε K K'
    let Le (s t : St) : Prop := s.st ⊆ t.st ∧ B.res t.fst s.st = s.fst ∧
      B.res t.snd s.st = s.snd
    have hLe {s t r : St} (h1 : Le s t) (h2 : Le t r) : Le s r := by
      have hti := B.index_of_mem hα t.mem
      have hsi := B.index_of_mem hα s.mem
      refine ⟨h1.1.trans h2.1, ?_, ?_⟩
      · rw [← res_res hti hsi h1.1, h2.2.1, h1.2.1]
      · rw [← res_res hti hsi h1.1, h2.2.2, h1.2.2]
    have hstep (s : St) {δ : ZFSet.{u}} (hδ : δ ∈ α) (hsδ : s.st ⊆ δ) {q q' : ZFSet.{u}}
        (hq : q ∈ fsDomain M.carrier δ) (hq' : q' ∈ fsDomain M.carrier δ) (hf : B.Fair Q γ δ q q')
        (hqs : Forcing.restrict q s.st ∈ s.fst) (hqs' : Forcing.restrict q' s.st ∈ s.snd) :
        ∃ t : St, Le s t ∧ t.st = δ ∧ q ∈ t.fst ∧ q' ∈ t.snd := by
      obtain ⟨η, L, L', hη, hεη, hL, hL', h1, h2, ht⟩ := s
      have hηi := B.index_of_mem hα hη
      have hδi := B.index_of_mem hα hδ
      obtain ⟨G, G', hG, hG', h3, h4, hqG, hqG', ht'⟩ := ih δ hδ hδi hηi (hγε.trans hεη) hsδ hL hL'
        ht hq hq' hf hqs hqs'
      refine ⟨⟨δ, G, G', hδ, hεη.trans hsδ, hG, hG', ?_, ?_, ht'⟩, ⟨hsδ, h3, h4⟩, rfl, hqG, hqG'⟩
      · rw [← res_res hηi hε hεη, h3, h1]
      · rw [← res_res hηi hε hεη, h4, h2]
    have hmeet {η : ZFSet.{u}} (hη : η ∈ α) {L : Set ZFSet.{u}}
        (hL : IsGeneric (B.poset (B.index_of_mem hα hη)) L) {D : ZFSet.{u}} (hD : D ∈ M.carrier)
        (hd : (B.poset hα).IsDense D) : ∃ δ ∈ α, η ⊆ δ ∧ ∃ q ∈ D, q ∈ fsDomain M.carrier δ ∧
          Forcing.restrict q η ∈ L := by
      have hηi := B.index_of_mem hα hη
      have hηs := B.subset_of_mem hα hη
      obtain ⟨G, hG, -, hr⟩ := exists_extend hα hηi hηs hL (empty_mem_fsDomain (B.index_mem hα))
        ((restrict_empty η).symm ▸ hL.one_mem)
      obtain ⟨q, hq, hqD⟩ := hG.meets_dense D hD hd
      obtain ⟨δ, hδ, hs, hqδ⟩ := exists_stage_above hα hη hlim (hG.subset hq)
      exact ⟨δ, hδ, hs, q, hqD, hqδ, hr ▸ restrict_mem_res hα hηi hηs hG hq⟩
    have h0 {δ : ZFSet.{u}} (hδ : δ ∈ α) : (∅ : ZFSet.{u}) ∈ fsDomain M.carrier δ :=
      empty_mem_fsDomain (B.index_mem (B.index_of_mem hα hδ))
    have h0f (s : St) : Forcing.restrict (∅ : ZFSet.{u}) s.st ∈ s.fst :=
      (restrict_empty s.st).symm ▸ s.gen.one_mem
    have h0s (s : St) : Forcing.restrict (∅ : ZFSet.{u}) s.st ∈ s.snd :=
      (restrict_empty s.st).symm ▸ s.gen'.one_mem
    have htask (s : St) (D : ZFSet.{u}) : ∃ t : St, Le s t ∧ (D ∈ α → D ⊆ t.st) ∧
        (D ∈ M.carrier → (B.poset hα).IsDense D →
          (∃ q ∈ D, q ∈ t.fst) ∧ ∃ q ∈ D, q ∈ t.snd) := by
      have h1 : ∃ t : St, Le s t ∧ (D ∈ α → D ⊆ t.st) := by
        by_cases hDα : D ∈ α
        · obtain ⟨δ, hδ, h3, h4⟩ : ∃ δ ∈ α, s.st ⊆ δ ∧ D ⊆ δ := by
            rcases (hO.mem s.mem).subset_total (hO.mem hDα) with h | h
            exacts [⟨D, hDα, h, fun _ h ↦ h⟩, ⟨s.st, s.mem, fun _ h ↦ h, h⟩]
          obtain ⟨t, h5, h6, -⟩ := hstep s hδ h3 (h0 hδ) (h0 hδ)
            (hone δ (B.index_of_mem hα hδ) ∅ (h0 hδ)).1 (h0f s) (h0s s)
          exact ⟨t, h5, fun _ ↦ h6 ▸ h4⟩
        · exact ⟨s, ⟨fun _ h ↦ h, res_self _ s.gen, res_self _ s.gen'⟩,
            fun h ↦ (hDα h).elim⟩
      obtain ⟨t, h1, h2⟩ := h1
      by_cases hD : D ∈ M.carrier ∧ (B.poset hα).IsDense D
      swap
      · exact ⟨t, h1, h2, fun h h' ↦ (hD ⟨h, h'⟩).elim⟩
      obtain ⟨δ, hδ, h3, q, hqD, hq, hqt⟩ := hmeet t.mem t.gen hD.1 hD.2
      obtain ⟨t', h4, -, h5, -⟩ := hstep t hδ h3 hq (h0 hδ)
        (hone δ (B.index_of_mem hα hδ) q hq).1 hqt (h0s t)
      obtain ⟨δ', hδ', h3', q', hqD', hq', hqt'⟩ := hmeet t'.mem t'.gen' hD.1 hD.2
      obtain ⟨t'', h4', -, -, h5'⟩ := hstep t' hδ' h3' (h0 hδ') hq'
        (hone δ' (B.index_of_mem hα hδ') q' hq').2 (h0f t') hqt'
      refine ⟨t'', hLe (hLe h1 h4) h4', fun h ↦ ((h2 h).trans h4.1).trans h4'.1, fun _ _ ↦
        ⟨⟨q, hqD, ?_⟩, q', hqD', h5'⟩⟩
      exact ((h4'.2.1.symm ▸ h5 : q ∈ B.res t''.fst t'.st)).1
    obtain ⟨s₀, hqs₀, hqs₀'⟩ : ∃ s₀ : St, q ∈ s₀.fst ∧ q' ∈ s₀.snd := by
      obtain ⟨δ₁, hδ₁, h1, h2⟩ := exists_stage_above hα hεα hlim hq
      obtain ⟨δ, hδ, h1', h2'⟩ := exists_stage_above hα hδ₁ hlim hq'
      have hδi := B.index_of_mem hα hδ
      have h2 := domain_mono hδi (B.index_of_mem hα hδ₁) h1' h2
      have hf' := hf.restrict (hO.mem hδ) (B.subset_of_mem hα hδ)
      rw [restrict_self hδi h2, restrict_self hδi h2'] at hf'
      obtain ⟨G, G', hG, hG', h3, h4, hqG, hqG', ht⟩ :=
        ih δ hδ hδi hε hγε (h1.trans h1') hK hK' ht h2 h2' hf' hqK hqK'
      exact ⟨⟨δ, G, G', hδ, h1.trans h1', hG, hG', h3, h4, ht⟩, hqG, hqG'⟩
    have : Nonempty M.carrier := ⟨⟨∅, TransitiveModel.empty_mem M.carrier⟩⟩
    have := M.countable.to_subtype
    obtain ⟨f, hf⟩ := exists_surjective_nat M.carrier
    choose nxt hn1 hn2 hn3 using htask
    let S : ℕ → St := fun n ↦ Nat.rec s₀ (fun n s ↦ nxt s (f n)) n
    have hS n : S (n + 1) = nxt (S n) (f n) := rfl
    have hSle : ∀ m n, m ≤ n → Le (S m) (S n) := by
      intro m n hmn
      induction n, hmn using Nat.le_induction with
      | base =>
        exact ⟨fun _ h ↦ h, res_self _ (S m).gen, res_self _ (S m).gen'⟩
      | succ n _ ih => exact hLe ih (hS n ▸ hn1 _ _)
    have hcof {δ : ZFSet.{u}} (hδ : δ ∈ α) : ∃ n, δ ⊆ (S n).st := by
      obtain ⟨n, hn⟩ := hf ⟨δ, trans (B.index_mem hα) hδ⟩
      refine ⟨n + 1, ?_⟩
      rw [hS]
      have := hn2 (S n) (f n)
      rw [hn] at this ⊢
      exact this hδ
    have hcof' (q : ZFSet.{u}) (hq : q ∈ fsDomain M.carrier α) :
        ∃ n, q ∈ fsDomain M.carrier (S n).st := by
      obtain ⟨δ, hδ, -, h⟩ := exists_stage_above hα hεα hlim hq
      obtain ⟨n, hn⟩ := hcof hδ
      exact ⟨n, domain_mono (B.index_of_mem hα (S n).mem) (B.index_of_mem hα hδ) hn h⟩
    have hDn {D : ZFSet.{u}} (hD : D ∈ M.carrier) (hd : (B.poset hα).IsDense D) :
        ∃ n, (∃ q ∈ D, q ∈ (S n).fst) ∧ ∃ q ∈ D, q ∈ (S n).snd := by
      obtain ⟨n, hn⟩ := hf ⟨D, hD⟩
      refine ⟨n + 1, ?_⟩
      rw [hS]
      have := hn3 (S n) (f n)
      rw [hn] at this ⊢
      exact this hD hd
    obtain ⟨hG, hr⟩ := generic_iUnion hα (ε := fun n ↦ (S n).st) (K := fun n ↦ (S n).fst)
      (fun n ↦ (S n).mem) (fun m n h ↦ (hSle m n h).1) (fun n ↦ (S n).gen)
      (fun m n h ↦ (hSle m n h).2.1) hcof' fun D hD hd ↦ by
        obtain ⟨n, h, -⟩ := hDn hD hd
        exact ⟨n, h⟩
    obtain ⟨hG', hr'⟩ := generic_iUnion hα (ε := fun n ↦ (S n).st) (K := fun n ↦ (S n).snd)
      (fun n ↦ (S n).mem) (fun m n h ↦ (hSle m n h).1) (fun n ↦ (S n).gen')
      (fun m n h ↦ (hSle m n h).2.2) hcof' fun D hD hd ↦ by
        obtain ⟨n, -, h⟩ := hDn hD hd
        exact ⟨n, h⟩
    have hγ0 : γ ⊆ (S 0).st := hγε.trans (S 0).sub
    have hi0 := B.index_of_mem hα (S 0).mem
    refine ⟨_, _, hG, hG', ?_, ?_, Set.mem_iUnion.mpr ⟨0, hqs₀⟩, Set.mem_iUnion.mpr ⟨0, hqs₀'⟩,
      ?_, fun β hβ hγβ ↦ ?_⟩
    · rw [← res_res hi0 hε (S 0).sub, hr, (S 0).res_fst]
    · rw [← res_res hi0 hε (S 0).sub, hr', (S 0).res_snd]
    · rw [← res_res hi0 hγ hγ0, hr, (S 0).twins.base, ← hr' 0, res_res hi0 hγ hγ0]
    · obtain ⟨n, hn⟩ := hcof (hlim β hβ)
      have hβn := hn (ZFSet.mem_insert β β)
      have := (S n).twins.rel β hβn hγβ
      have hi := B.index_of_mem hα (S n).mem
      have hsn := B.subset_of_mem hα (S n).mem
      rwa [← hr n, ← hr' n, coord_res hα hi hsn hG hβn, coord_res hα hi hsn hG' hβn] at this

end TopologyByExample.Forcing.Book
