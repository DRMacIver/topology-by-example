/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Twin
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Extending twins

In an iteration of Hechler forcing with prescribed codes, two generic filters for an earlier stage
that give the same extension can be extended to twins for each later stage, and one of them can
be chosen to contain a given condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

namespace Book

variable {M : CTM.{u}} {B : Book M} {C α β γ δ p : ZFSet.{u}} {G G' G'' K K' : Set ZFSet.{u}}

/-- An ordinal that is not closed under successors is a successor. -/
theorem eq_succ_of_notMem (hα : ZFSet.IsOrdinal α) (hβ : β ∈ α) (hn : insert β β ∉ α) :
    insert β β = α := by
  rcases (ZFSet.isOrdinal_succ (hα.mem hβ)).mem_trichotomous hα with he | he | he
  · exact (hn he).elim
  · exact he
  rcases ZFSet.mem_insert_iff.mp he with rfl | he
  · exact (ZFSet.mem_irrefl _ hβ).elim
  · exact (ZFSet.mem_irrefl _ (hα.isTransitive _ hβ he)).elim

/-- Twins for a stage extend to twins for the next stage; one of the extensions is given. -/
theorem exists_twin_succ (h : B.IsCoded C) (hβ : β ∈ aleph2In M.carrier)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G) (hK' : IsGeneric (B.poset (B.index_lt hβ)) K')
    (he : B.ext β (B.res G β) = B.ext β K') :
    ∃ G', IsGeneric (B.poset (B.index_succ hβ)) G' ∧ B.res G' β = K' ∧
      B.Twin C β (insert β β) G G' := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hK := res_generic hi hil (sub_succ β) hG
  have := ext_model hil hK
  obtain ⟨e, -, hc⟩ := h.copy' hβ hK rfl
  obtain ⟨e', -, hc'⟩ := h.copy' hβ hK' he.symm
  have hg := coord_isGenericSet hβ (h.good β hβ) hG
  have hO := subset_ext hil hK aleph1In_mem
  have hR := rel_mem_ext hβ hK
  have hR' := rel_mem_ext hβ hK'
  rw [← he] at hR'
  have hL := isLink_sameLink hc hc'
  have hLN := sameLink_mem hO (subset_ext hil hK (ran_mem h.mem)) hR hR'
  have hg' := hL.isGenericSet_move hc.pre hc'.pre hO hR' hLN hg
  have hg'' := hg'
  rw [he] at hg''
  obtain ⟨G', hG', hres, hco⟩ := exists_combine hβ (h.good β hβ) hK' hg''
  refine ⟨G', hG', hres, twin_of_same h hi (sub_succ β) hil hG hG' (by rwa [hres])
    (fun δ hδ hs ↦ ?_) fun β' hβ' hs ↦ ?_⟩
  · obtain rfl : β = δ := by
      rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδ
      exacts [rfl, (ZFSet.mem_irrefl _ (hs hδ)).elim]
    rwa [hres]
  · obtain rfl : β = β' := by
      rcases ZFSet.mem_insert_iff.mp hβ' with rfl | hδ
      exacts [rfl, (ZFSet.mem_irrefl _ (hs hδ)).elim]
    intro ξ hξ ξ' hξ' hsame
    rw [hres] at hsame
    rw [hco]
    exact (hL.mem_move hc'.pre hg (mem_sameLink.mpr ⟨hξ, hξ', hsame⟩)).symm

/-- A condition belongs to some earlier stage of a limit stage. -/
private theorem exists_stage_above (hα : B.Index α) (h0 : γ ∈ α) (hlim : ∀ β ∈ α, insert β β ∈ α)
    (hp : p ∈ fsDomain M.carrier α) : ∃ δ ∈ α, γ ⊆ δ ∧ p ∈ fsDomain M.carrier δ := by
  have hO := B.index_ordinal hα
  have hpd := ((mem_fsDomain_iff_dom_subset (B.index_mem hα) (B.index_mem hα)
    fun _ h ↦ h).mp hp).2
  obtain ⟨β, hβ, hs⟩ := exists_bound_finite_subset_limit hO
    (fun h ↦ ZFSet.notMem_empty _ (h ▸ h0)) hlim hpd
    ((mem_fsDomain (B.index_mem hα)).mp hp).2.2.2
  have aux {δ : ZFSet.{u}} (hδ : δ ∈ α) (h : dom p ⊆ δ) : p ∈ fsDomain M.carrier δ :=
    (mem_fsDomain_iff_dom_subset (B.index_mem (B.index_of_mem hα hδ)) (B.index_mem hα)
      (B.subset_of_mem hα hδ)).mpr ⟨hp, h⟩
  rcases (hO.mem h0).subset_total (hO.mem hβ) with h | h
  exacts [⟨β, hβ, h, aux hβ hs⟩, ⟨γ, h0, fun _ h ↦ h, aux h0 (hs.trans h)⟩]

/-- A generic filter for a limit stage from generic filters for earlier stages. -/
private theorem generic_iUnion (hα : B.Index α) {ε : ℕ → ZFSet.{u}} {K : ℕ → Set ZFSet.{u}}
    (hε : ∀ n, ε n ∈ α) (hmono : ∀ m n, m ≤ n → ε m ⊆ ε n)
    (hK : ∀ n, IsGeneric (B.poset (B.index_of_mem hα (hε n))) (K n))
    (hres : ∀ m n, m ≤ n → B.res (K n) (ε m) = K m)
    (hcof : ∀ p ∈ fsDomain M.carrier α, ∃ n, p ∈ fsDomain M.carrier (ε n))
    (hD : ∀ D ∈ M.carrier, (B.poset hα).IsDense D → ∃ n, ∃ q ∈ D, q ∈ K n) :
    IsGeneric (B.poset hα) (⋃ n, K n) ∧ ∀ n, B.res (⋃ n, K n) (ε n) = K n := by
  have hεi n := B.index_of_mem hα (hε n)
  have hεs n := B.subset_of_mem hα (hε n)
  have hsub {m n : ℕ} (h : m ≤ n) {p : ZFSet.{u}} (hp : p ∈ K m) : p ∈ K n :=
    ((hres m n h).symm ▸ hp : p ∈ B.res (K n) (ε m)).1
  have hdomK {m n : ℕ} (h : m ≤ n) := domain_mono (hεi n) (hεi m) (hmono m n h)
  have hle {n : ℕ} {p q : ZFSet.{u}} (hp : p ∈ fsDomain M.carrier (ε n))
      (hq : q ∈ fsDomain M.carrier (ε n)) :
      (B.poset hα).Le p q ↔ (B.poset (hεi n)).Le p q :=
    fsIter_le_iff_of_mem hα (hεi n) (hεs n) hp hq
  refine ⟨⟨⟨fun p hp ↦ ?_, Set.mem_iUnion.mpr ⟨0, (hK 0).one_mem⟩, fun p q hp hq hpq ↦ ?_,
    fun p q hp hq ↦ ?_⟩, fun D hDM hd ↦ ?_⟩, fun n ↦ Set.ext fun p ↦ ⟨fun ⟨hp, hpn⟩ ↦ ?_,
      fun hp ↦ ⟨Set.mem_iUnion.mpr ⟨n, hp⟩, (hK n).subset hp⟩⟩⟩
  · obtain ⟨n, hp⟩ := Set.mem_iUnion.mp hp
    exact domain_mono hα (hεi n) (hεs n) ((hK n).subset hp)
  · obtain ⟨n, hp⟩ := Set.mem_iUnion.mp hp
    obtain ⟨m, hm⟩ := hcof q hq
    have hp' := hsub (le_max_left n m) hp
    have hq' := hdomK (le_max_right n m) hm
    exact Set.mem_iUnion.mpr ⟨max n m, (hK _).upward hp' hq'
      ((hle ((hK _).subset hp') hq').mp hpq)⟩
  · obtain ⟨n, hp⟩ := Set.mem_iUnion.mp hp
    obtain ⟨m, hq⟩ := Set.mem_iUnion.mp hq
    have hp' := hsub (le_max_left n m) hp
    have hq' := hsub (le_max_right n m) hq
    obtain ⟨r, hr, h1, h2⟩ := (hK _).directed hp' hq'
    exact ⟨r, Set.mem_iUnion.mpr ⟨_, hr⟩, (hle ((hK _).subset hr) ((hK _).subset hp')).mpr h1,
      (hle ((hK _).subset hr) ((hK _).subset hq')).mpr h2⟩
  · obtain ⟨n, q, hq, hqn⟩ := hD D hDM hd
    exact ⟨q, Set.mem_iUnion.mpr ⟨n, hqn⟩, hq⟩
  · obtain ⟨m, hp⟩ := Set.mem_iUnion.mp hp
    rcases le_total m n with h | h
    · exact hsub h hp
    · rw [← hres n m h]
      exact ⟨hp, hpn⟩

/-- Twins for a stage below `α` that extend the given filters for the stage `γ`. -/
private structure TwinState (B : Book M) (C : ZFSet.{u}) (hα : B.Index α) (γ : ZFSet.{u})
    (K K' : Set ZFSet.{u}) where
  st : ZFSet.{u}
  fst : Set ZFSet.{u}
  snd : Set ZFSet.{u}
  mem : st ∈ α
  sub : γ ⊆ st
  gen : IsGeneric (B.poset (B.index_of_mem hα mem)) fst
  gen' : IsGeneric (B.poset (B.index_of_mem hα mem)) snd
  res_fst : B.res fst γ = K
  res_snd : B.res snd γ = K'
  twin : B.Twin C γ st fst snd

/-- Generic filters for an earlier stage that give the same extension extend to twins, one of
which contains a given condition. -/
theorem exists_twin (h : B.IsCoded C) (hα : B.Index α) (hγ : B.Index γ) (hs : γ ⊆ α)
    (hK : IsGeneric (B.poset hγ) K) (hK' : IsGeneric (B.poset hγ) K')
    (he : B.ext γ K = B.ext γ K') (hp : p ∈ fsDomain M.carrier α) (hpK : restrict p γ ∈ K) :
    ∃ G G', IsGeneric (B.poset hα) G ∧ IsGeneric (B.poset hα) G' ∧ B.res G γ = K ∧
      B.res G' γ = K' ∧ p ∈ G ∧ B.Twin C γ α G G' := by
  induction α using ZFSet.inductionOn generalizing γ K K' p with
  | h α ih =>
    have hO := B.index_ordinal hα
    have hOγ := B.index_ordinal hγ
    by_cases hγα : γ ∈ α
    swap
    · obtain rfl : γ = α := hs.antisymm ((hOγ.notMem_iff_subset hO).mp hγα)
      refine ⟨K, K', hK, hK', res_self hγ hK, res_self hγ hK', ?_, fun δ hδ hγδ ↦ ?_,
        fun β hβ hβ' ↦ (ZFSet.mem_irrefl _ (hβ' hβ)).elim⟩
      · rwa [show restrict p γ = p from ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1,
          fun hz ↦ by
            obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp
              (((mem_fsDomain (B.index_mem hγ)).mp hp).2.1 hz)
            exact pair_mem_restrict.mpr ⟨hz, hx⟩⟩] at hpK
      · obtain rfl : γ = δ := by
          rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδ
          exacts [rfl, (ZFSet.mem_irrefl _ (hγδ hδ)).elim]
        rwa [res_self hγ hK, res_self hγ hK']
    by_cases hlim : ∀ β ∈ α, insert β β ∈ α
    swap
    · push Not at hlim
      obtain ⟨β, hβ, hn⟩ := hlim
      obtain rfl := eq_succ_of_notMem hO hβ hn
      have hβ2 : β ∈ aleph2In M.carrier := B.index_subset hα hβ
      have hβi := B.index_lt hβ2
      have hγβ : γ ⊆ β := by
        rcases ZFSet.mem_insert_iff.mp hγα with rfl | h
        exacts [fun _ h ↦ h, (hO.mem hβ).isTransitive _ h]
      obtain ⟨G, G', hG, hG', h1, h2, hpG, ht⟩ := ih β hβ hβi hγ hγβ hK hK' he
        (restrict_mem_domain hα hβi (sub_succ β) hp) (by rwa [restrict_restrict hγβ])
      obtain ⟨H, hH, hpH, hr⟩ := exists_extend hα hβi (sub_succ β) hG hp hpG
      have hee := ht.ext_eq β (ZFSet.mem_insert _ _) hγβ
      rw [res_self hβi hG, res_self hβi hG', ← hr] at hee
      obtain ⟨H', hH', hr', ht'⟩ := exists_twin_succ h hβ2 hH hG' hee
      refine ⟨H, H', hH, hH', ?_, ?_, hpH, .glue hα hβi (sub_succ β) hH hH' ?_ ht'⟩
      · rw [← res_res hβi hγ hγβ, hr, h1]
      · rw [← res_res hβi hγ hγβ, hr', h2]
      · rwa [hr, hr']
    -- the limit case
    let St := TwinState B C hα γ K K'
    let Le (s t : St) : Prop := s.st ⊆ t.st ∧ B.res t.fst s.st = s.fst ∧
      B.res t.snd s.st = s.snd
    have hLe {s t r : St} (h1 : Le s t) (h2 : Le t r) : Le s r := by
      have hti := B.index_of_mem hα t.mem
      have hsi := B.index_of_mem hα s.mem
      refine ⟨h1.1.trans h2.1, ?_, ?_⟩
      · rw [← res_res hti hsi h1.1, h2.2.1, h1.2.1]
      · rw [← res_res hti hsi h1.1, h2.2.2, h1.2.2]
    have hstep (s : St) {δ : ZFSet.{u}} (hδ : δ ∈ α) (hsδ : s.st ⊆ δ) {q : ZFSet.{u}}
        (hq : q ∈ fsDomain M.carrier δ) (hqs : restrict q s.st ∈ s.fst) :
        ∃ t : St, Le s t ∧ t.st = δ ∧ q ∈ t.fst := by
      obtain ⟨ε, L, L', hε, hγε, hL, hL', h1, h2, ht⟩ := s
      have hεi := B.index_of_mem hα hε
      have hδi := B.index_of_mem hα hδ
      have hee := ht.ext_eq ε (ZFSet.mem_insert _ _) hγε
      rw [res_self hεi hL, res_self hεi hL'] at hee
      obtain ⟨G, G', hG, hG', h3, h4, hqG, ht'⟩ := ih δ hδ hδi hεi hsδ hL hL' hee hq hqs
      refine ⟨⟨δ, G, G', hδ, hγε.trans hsδ, hG, hG', ?_, ?_, .glue hδi hεi hsδ hG hG' ?_ ht'⟩,
        ⟨hsδ, h3, h4⟩, rfl, hqG⟩
      · rw [← res_res hεi hγ hγε, h3, h1]
      · rw [← res_res hεi hγ hγε, h4, h2]
      · rwa [h3, h4]
    have hstep' (s : St) {δ : ZFSet.{u}} (hδ : δ ∈ α) (hsδ : s.st ⊆ δ) {q : ZFSet.{u}}
        (hq : q ∈ fsDomain M.carrier δ) (hqs : restrict q s.st ∈ s.snd) :
        ∃ t : St, Le s t ∧ t.st = δ ∧ q ∈ t.snd := by
      obtain ⟨ε, L, L', hε, hγε, hL, hL', h1, h2, ht⟩ := s
      have hεi := B.index_of_mem hα hε
      have hδi := B.index_of_mem hα hδ
      have hee := ht.ext_eq ε (ZFSet.mem_insert _ _) hγε
      rw [res_self hεi hL, res_self hεi hL'] at hee
      obtain ⟨G', G, hG', hG, h4, h3, hqG, ht'⟩ := ih δ hδ hδi hεi hsδ hL' hL hee.symm hq hqs
      refine ⟨⟨δ, G, G', hδ, hγε.trans hsδ, hG, hG', ?_, ?_,
        .glue hδi hεi hsδ hG hG' ?_ ht'.symm⟩, ⟨hsδ, h3, h4⟩, rfl, hqG⟩
      · rw [← res_res hεi hγ hγε, h3, h1]
      · rw [← res_res hεi hγ hγε, h4, h2]
      · rwa [h3, h4]
    have hmeet {ε : ZFSet.{u}} (hε : ε ∈ α) {L : Set ZFSet.{u}}
        (hL : IsGeneric (B.poset (B.index_of_mem hα hε)) L) {D : ZFSet.{u}} (hD : D ∈ M.carrier)
        (hd : (B.poset hα).IsDense D) : ∃ δ ∈ α, ε ⊆ δ ∧ ∃ q ∈ D, q ∈ fsDomain M.carrier δ ∧
          restrict q ε ∈ L := by
      have hεi := B.index_of_mem hα hε
      have hεs := B.subset_of_mem hα hε
      have h0 : restrict (∅ : ZFSet.{u}) ε = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦
        ZFSet.notMem_empty x (mem_restrict.mp hx).1
      obtain ⟨G, hG, -, hr⟩ := exists_extend hα hεi hεs hL (empty_mem_fsDomain (B.index_mem hα))
        (h0.symm ▸ hL.one_mem)
      obtain ⟨q, hq, hqD⟩ := hG.meets_dense D hD hd
      obtain ⟨δ, hδ, hs, hqδ⟩ := exists_stage_above hα hε hlim (hG.subset hq)
      exact ⟨δ, hδ, hs, q, hqD, hqδ, hr ▸ restrict_mem_res hα hεi hεs hG hq⟩
    have htask (s : St) (D : ZFSet.{u}) : ∃ t : St, Le s t ∧ (D ∈ α → D ⊆ t.st) ∧
        (D ∈ M.carrier → (B.poset hα).IsDense D →
          (∃ q ∈ D, q ∈ t.fst) ∧ ∃ q ∈ D, q ∈ t.snd) := by
      have h1 : ∃ t : St, Le s t ∧ (D ∈ α → D ⊆ t.st) := by
        by_cases hDα : D ∈ α
        · obtain ⟨δ, hδ, h3, h4⟩ : ∃ δ ∈ α, s.st ⊆ δ ∧ D ⊆ δ := by
            rcases (hO.mem s.mem).subset_total (hO.mem hDα) with h | h
            exacts [⟨D, hDα, h, fun _ h ↦ h⟩, ⟨s.st, s.mem, fun _ h ↦ h, h⟩]
          have h0 : restrict (∅ : ZFSet.{u}) s.st = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦
            ZFSet.notMem_empty x (mem_restrict.mp hx).1
          obtain ⟨t, h5, h6, -⟩ := hstep s hδ h3
            (empty_mem_fsDomain (B.index_mem (B.index_of_mem hα hδ))) (h0.symm ▸ s.gen.one_mem)
          exact ⟨t, h5, fun _ ↦ h6 ▸ h4⟩
        · exact ⟨s, ⟨fun _ h ↦ h, res_self _ s.gen, res_self _ s.gen'⟩,
            fun h ↦ (hDα h).elim⟩
      obtain ⟨t, h1, h2⟩ := h1
      by_cases hD : D ∈ M.carrier ∧ (B.poset hα).IsDense D
      swap
      · exact ⟨t, h1, h2, fun h h' ↦ (hD ⟨h, h'⟩).elim⟩
      obtain ⟨δ, hδ, h3, q, hqD, hq, hqt⟩ := hmeet t.mem t.gen hD.1 hD.2
      obtain ⟨t', h4, -, h5⟩ := hstep t hδ h3 hq hqt
      obtain ⟨δ', hδ', h3', q', hqD', hq', hqt'⟩ := hmeet t'.mem t'.gen' hD.1 hD.2
      obtain ⟨t'', h4', -, h5'⟩ := hstep' t' hδ' h3' hq' hqt'
      refine ⟨t'', hLe (hLe h1 h4) h4', fun h ↦ ((h2 h).trans h4.1).trans h4'.1, fun _ _ ↦
        ⟨⟨q, hqD, ?_⟩, q', hqD', h5'⟩⟩
      exact ((h4'.2.1.symm ▸ h5 : q ∈ B.res t''.fst t'.st)).1
    obtain ⟨s₀, hps₀⟩ : ∃ s₀ : St, p ∈ s₀.fst := by
      obtain ⟨δ, hδ, h1, h2⟩ := exists_stage_above hα hγα hlim hp
      obtain ⟨G, G', hG, hG', h3, h4, hpG, ht⟩ :=
        ih δ hδ (B.index_of_mem hα hδ) hγ h1 hK hK' he h2 hpK
      exact ⟨⟨δ, G, G', hδ, h1, hG, hG', h3, h4, ht⟩, hpG⟩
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
      obtain ⟨δ, hδ, -, h⟩ := exists_stage_above hα hγα hlim hq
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
    have h1 : ∀ δ ∈ α, γ ⊆ δ → B.ext δ (B.res (⋃ n, (S n).fst) δ) =
        B.ext δ (B.res (⋃ n, (S n).snd) δ) := fun δ hδ hγδ ↦ by
      obtain ⟨n, hn⟩ := hcof hδ
      have hi := B.index_of_mem hα (S n).mem
      have hδi := B.index_of_mem hα hδ
      rw [← res_res hi hδi hn, ← res_res (G := ⋃ n, (S n).snd) hi hδi hn, hr, hr']
      refine (S n).twin.ext_eq δ ?_ hγδ
      rcases ((hO.mem hδ).subset_iff_eq_or_mem (hO.mem (S n).mem)).mp hn with h | h
      exacts [h ▸ ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ h]
    have hr0 : B.res (⋃ n, (S n).fst) γ = K := by
      rw [← res_res (B.index_of_mem hα (S 0).mem) hγ (S 0).sub, hr, (S 0).res_fst]
    have hr0' : B.res (⋃ n, (S n).snd) γ = K' := by
      rw [← res_res (B.index_of_mem hα (S 0).mem) hγ (S 0).sub, hr', (S 0).res_snd]
    refine ⟨_, _, hG, hG', hr0, hr0', Set.mem_iUnion.mpr ⟨0, hps₀⟩,
      twin_of_same h hα hs hγ hG hG' (by rwa [hr0, hr0']) h1 fun β hβ hγβ ↦ ?_⟩
    obtain ⟨n, hn⟩ := hcof (hlim β hβ)
    have hβn := hn (ZFSet.mem_insert β β)
    have := (S n).twin.same β hβn hγβ
    rw [← hr n, ← hr' n] at this
    exact (sameAt_res hα (B.index_of_mem hα (S n).mem) (B.subset_of_mem hα (S n).mem) hG hG'
      hβn).mp this

end Book

end TopologyByExample.Forcing
