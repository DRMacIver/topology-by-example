/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Forcing.EfimovTree.SmallCodes
public import TopologyByExample.Forcing.EfimovTree.Tests
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Families given at an early stage

A family of the last model whose tests avoid one side is replaced on a stationary subset by
two tables. The first table gives the branches of an enumeration by countable ordinals.
The second table contains pairs of indices and codes, and belongs to the stage where the
levels of the family end. Each test on these tables still has a place avoiding the prescribed side.

* `IsNodeModel`: the hypotheses on the iteration;
* `Reduct`, `exists_reduct`: the set `F`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} {G : Set ZFSet.{u}}
  {I d c γ δ τ 𝒦 κ lam a b s s' t t' e i n q w x φ C ρ F A E S O : ZFSet.{u}}

/-- The properties of the iteration which are used for the system of nodes. -/
structure IsNodeModel (hG : IsGeneric (B.poset B.index_top) G) (I d c : ZFSet.{u}) : Prop where
  blocks : IsBlocks M.carrier d
  num : IsNumbering (aleph1In M.carrier) I
  num_mem : I ∈ M.carrier
  code_mem : c ∈ M.carrier
  step : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier), Sorted.SortedAt hG hβ
  cohen : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier), IsLim β → ∃ H,
    IsGenExt (St hG (B.index_lt hβ)) (St hG (B.index_succ hβ)) (cohen (St hG (B.index_lt hβ)))
      (cohenLe (St hG (B.index_lt hβ))) H ∧
        (∃ X ∈ St hG (B.index_succ hβ), ∀ p, p ∈ X ↔ p ∈ H) ∧
          ∀ x ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u},
            (Bit H (place d x n) {∅} ↔ BitAt M d c (gs (G := G) B.index_top) β x n)


/-- It suffices to consider one set of sides. -/
theorem avoids_iff {g : ZFSet.{u}} (hI : IsNumbering (aleph1In M.carrier) I)
    (hC : Along M (aleph1In M.carrier) I d c g s C) (ha : a ∈ aleph1In M.carrier) (hq : q ∈ a) :
    Avoids M I d c g s a n i q ↔ ∀ m ∈ ZFSet.omega.{u}, LevelAt I C s a q m →
      (∀ z ∈ n, z ∈ m) → ¬(ZFSet.pair a q ∈ C ↔ ∅ ∈ i) := by
  have hO : ZFSet.IsOrdinal (aleph1In M.carrier) := isOrdinal_aleph1In
  refine ⟨fun h ↦ h C hC, fun h C' hC' m hm hl hn ↦ ?_⟩
  have h₁ := hC.levelAt_congr hO hI hC' ha hq (fun _ _ ↦ Iff.rfl) (fun _ _ _ _ ↦ Iff.rfl) hm
  have h₂ := hC.pair_mem_congr hO hI hC' ha hq (fun _ _ ↦ Iff.rfl) (fun _ _ _ _ ↦ Iff.rfl)
  rw [← h₂]
  exact h m hm (h₁.mpr hl) hn

section Definable

variable {N : Set ZFSet.{u}} [TransitiveModel N] {g : ZFSet.{u}}

theorem exists_definable_avoids (hN : M.carrier ⊆ N) (h1 : aleph1In N = aleph1In M.carrier)
    (hI : IsNumbering (aleph1In M.carrier) I) (hIN : I ∈ N) (hg : g ∈ N) (hd : d ∈ N)
    (hc : c ∈ N) (hn : n ∈ N) :
    ∃ Φ, Definable3 N Φ ∧ ∀ s ∈ powersetIn N (aleph1In M.carrier), ∀ a ∈ aleph1In M.carrier,
      ∀ q ∈ a, (Φ s a q ↔ Avoids M I d c g s a n i q) := by
  have hO := hN (aleph1In_mem (M := M.carrier))
  have hw := omega_mem (M := N)
  have h0 := empty_mem N
  have hP := powersetIn_mem (prod_mem hO hO)
  obtain ⟨Ψ, hΨ, hΨm⟩ := definable_along (M := M) hN h1 hIN hg hd hc
  rw [h1] at hΨm
  refine ⟨fun s a q ↦ ∃ C ∈ powersetIn N (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)),
    Ψ s C ∧ ∀ m ∈ ZFSet.omega.{u}, LevelAt I C s a q m → (∀ z ∈ n, z ∈ m) →
      ¬(ZFSet.pair a q ∈ C ↔ ∅ ∈ i), ?_, fun s hs a ha q hq ↦ ?_⟩
  · unfold LevelAt Sep Tr
    generalize powersetIn N (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) = P at *
    tvdef [hΨ]
  · constructor
    · rintro ⟨C, -, hC, h⟩
      exact (avoids_iff hI ((hΨm s hs C).mp hC) ha hq).mpr h
    · intro h
      obtain ⟨C, hC, hC'⟩ := exists_along (M := M) hN h1 hIN hg hd hc ((mem_powersetIn hO).mp hs).1
      exact ⟨C, hC, (hΨm s hs C).mpr hC', (avoids_iff hI hC' ha hq).mp h⟩

/-- The row of `S` with code `t` describes the branch `s`. -/
def Reads (O S t s : ZFSet.{u}) : Prop := ∀ z ∈ O, ZFSet.pair t z ∈ S ↔ z ∈ s

theorem Reads.diverges (h : Reads (aleph1In N) S t s) (hq : q ∈ aleph1In N) :
    Diverges S t s' q ↔ (q ∈ s' ↔ q ∉ s) ∧ ∀ z ∈ q, z ∈ s' ↔ z ∈ s :=
  and_congr (iff_congr Iff.rfl (h q hq).not)
    (forall₂_congr fun z hz ↦ iff_congr Iff.rfl (h z (mem_aleph1_trans hz hq)))

theorem Reads.first (h : Reads (aleph1In N) S t s) (hq : q ∈ aleph1In N) :
    Diverges S t' s q ↔ ¬ Sorted.Same S q t' t ∧ Sorted.Agree S q t' t := by
  refine and_congr ?_ (forall₂_congr fun z hz ↦ ?_)
  · unfold Sorted.Same
    rw [h q hq]
    tauto
  · unfold Sorted.Same
    rw [h z (mem_aleph1_trans hz hq)]
    exact iff_comm

theorem IsCoding.rows {Z : Set ZFSet.{u}} (he : IsCoding N e Z) (h1 : aleph1In N = O) :
    ∃ S ∈ N, ∀ {s a t}, t ∈ O → CodeOf e s a t → Reads O S t s := by
  subst O
  have hO := aleph1In_mem (M := N)
  have hP := powersetIn_mem hO
  have he' := he.mem
  refine ⟨ZFSet.pairSep (fun t z ↦ ∃ s ∈ powersetIn N (aleph1In N),
    ∃ a ∈ aleph1In N, CodeOf e s a t ∧ z ∈ s) (aleph1In N) (aleph1In N),
    pairSep_mem ?_ hO hO, fun {s a t} ht hc z hz ↦ ?_⟩
  · unfold CodeOf
    generalize powersetIn N (aleph1In N) = P, aleph1In N = O at *
    tvdef
  · obtain ⟨hs, hsub, ha⟩ := he.range hc
    exact pair_mem_pairSep.trans ⟨fun ⟨_, _, _, _, _, _, h, h'⟩ ↦ (he.inj hc h).1 ▸ h',
      fun h ↦ ⟨ht, hz, s, (mem_powersetIn hO).mpr ⟨hs, hsub⟩, a, ha, hc, h⟩⟩

theorem IsCoding.allowed {T Z : Set ZFSet.{u}} [TransitiveModel T] (he : IsCoding T e Z)
    (hT : T ⊆ N) (h1T : aleph1In T = aleph1In M.carrier) (hN : M.carrier ⊆ N)
    (h1 : aleph1In N = aleph1In M.carrier) (hI : IsNumbering (aleph1In M.carrier) I)
    (hIN : I ∈ N) (hg : g ∈ N) (hd : d ∈ N) (hc : c ∈ N) (hn : n ∈ N) :
    ∃ E ∈ N, ∀ {s a t}, t ∈ aleph1In M.carrier → CodeOf e s a t →
      ∀ q ∈ a, (ZFSet.pair q t ∈ E ↔ Avoids M I d c g s a n i q) := by
  have hO := hN (aleph1In_mem (M := M.carrier))
  have hP := powersetIn_mem hO
  have he' := hT he.mem
  obtain ⟨Φ, hΦ, hΦm⟩ := exists_definable_avoids (M := M) (i := i) hN h1 hI hIN hg hd hc hn
  refine ⟨ZFSet.pairSep (fun q t ↦ ∃ s ∈ powersetIn N (aleph1In M.carrier),
    ∃ a ∈ aleph1In M.carrier, CodeOf e s a t ∧ Φ s a q) (aleph1In M.carrier) (aleph1In M.carrier),
    pairSep_mem ?_ hO hO, fun {s a t} ht h q hq ↦ ?_⟩
  · unfold CodeOf
    generalize powersetIn N (aleph1In M.carrier) = P, aleph1In M.carrier = O at *
    tvdef [hΦ]
  · obtain ⟨hs, hsub, ha⟩ := he.range h
    rw [h1T] at hsub ha
    have hp := (mem_powersetIn hO).mpr ⟨hT hs, hsub⟩
    rw [← hΦm s hp a ha q hq]
    refine pair_mem_pairSep.trans ⟨?_, fun h' ↦ ⟨mem_aleph1_trans hq ha, ht, s, hp, a, ha, h, h'⟩⟩
    rintro ⟨-, -, s', -, a', -, h', h''⟩
    obtain ⟨rfl, rfl⟩ := he.inj h h'
    exact h''

theorem IsFamily.graph (hφ : IsFamily N δ γ φ) (h1 : aleph1In N = O) (hA : A ∈ N)
    (he : e ∈ N) : ∃ F ∈ N, F ⊆ ZFSet.prod O O ∧ ∀ {x t}, ZFSet.pair x t ∈ F ↔
      x ∈ A ∧ t ∈ O ∧ ∃ s a, Member φ x s a ∧ CodeOf e s a t := by
  subst O
  have hO := aleph1In_mem (M := N)
  have hP := powersetIn_mem hO
  have hφ' := hφ.mem
  refine ⟨ZFSet.pairSep (fun x t ↦ x ∈ A ∧ ∃ s ∈ powersetIn N (aleph1In N),
    ∃ a ∈ aleph1In N, Member φ x s a ∧ CodeOf e s a t) (aleph1In N) (aleph1In N),
    pairSep_mem ?_ hO hO, Filling.pairSep_subset, fun {x t} ↦ ?_⟩
  · unfold CodeOf Member
    generalize powersetIn N (aleph1In N) = P, aleph1In N = O at *
    tvdef
  · refine pair_mem_pairSep.trans ⟨fun ⟨_, ht, hx, s, _, a, _, h⟩ ↦ ⟨hx, ht, s, a, h⟩, ?_⟩
    rintro ⟨hx, ht, s, a, hm, hc⟩
    obtain ⟨hxO, hs, ha, hsa, -⟩ := hφ.member hm
    exact ⟨hxO, ht, hx, s, (mem_powersetIn hO).mpr
      ⟨hs, fun _ hz ↦ mem_aleph1_trans (hsa hz) ha⟩, a, ha, hm, hc⟩

end Definable

variable (hG : IsGeneric (B.poset B.index_top) G)

/-- Every test meets the places avoiding one side, and short prefixes recur on a stationary
part of every stationary subset. -/
structure Bad (I d c δ τ 𝒦 n i φ : ZFSet.{u}) (hG : IsGeneric (B.poset B.index_top) G) : Prop where
  tests : IsTests M.carrier δ τ 𝒦
  mem : 𝒦 ∈ St hG B.index_top
  prefixes : ∀ A ∈ St hG B.index_top, A ⊆ dom φ → IsStationaryIn (St hG B.index_top) A →
    ∃ T ∈ St hG B.index_top, T ⊆ A ∧ IsStationaryIn (St hG B.index_top) T ∧
      ∀ x ∈ T, ∀ s a, Member φ x s a → ∀ q ∈ x, q ∈ τ →
        ∃ w ∈ A, q ∈ w ∧ w ∈ x ∧ ∀ s' a', Member φ w s' a' →
          (q ∈ s ↔ q ∈ s') ∧ ∀ z ∈ q, z ∈ s ↔ z ∈ s'
  drops : ∀ x s a w s' a', Member φ x s a → Member φ w s' a' → w ∈ x → ∀ q,
    Drops τ w s' s q → Avoids M I d c (gs (G := G) B.index_top) s a n i q
  places : ∀ x s a, Member φ x s a → ∀ L ∈ 𝒦, L ⊆ x →
    ∃ q ∈ L, Avoids M I d c (gs (G := G) B.index_top) s a n i q

/-- Tables at the stage where the levels of the family end. The branch table `S` is
already available at the stage before adding the last Cohen real. -/
structure Reduct (I d c δ γ τ 𝒦 n i φ S F A lam : ZFSet.{u}) (hlam : lam ∈ aleph2In M.carrier) :
    Prop where
  family : IsFamily (St hG B.index_top) δ γ φ
  mem : F ∈ St hG (B.index_lt hlam)
  subset : F ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)
  tests : IsTests M.carrier δ τ 𝒦
  tests_mem : 𝒦 ∈ St hG (B.index_lt hlam)
  index_mem : A ∈ St hG B.index_top
  index_subset : A ⊆ dom φ
  stationary : IsStationaryIn (St hG B.index_top) A
  follows : ∀ x ∈ A, ∀ s a, Member φ x s a →
    ∃ t, Reads (aleph1In M.carrier) S t s ∧ ZFSet.pair x t ∈ F
  level : ∀ x ∈ A, ∀ s a, Member φ x s a → ∃ ρ ∈ lam, HasLevel hG ρ s
  obeys : ∀ x ∈ A, ∀ s a, Member φ x s a → ∀ L, Test S F τ 𝒦 x s L →
    ∃ q ∈ L, Avoids M I d c (gs (G := G) B.index_top) s a n i q

theorem exists_reduct [Book.Ccc B]
    (hM : IsNodeModel hG I d c) (hφ : IsFamily (St hG B.index_top) δ γ φ)
    (hn : n ∈ ZFSet.omega.{u}) (hbad : Bad I d c δ τ 𝒦 n i φ hG)
    (hκ : κ ∈ aleph2In M.carrier) (hlam : lam ∈ aleph2In M.carrier) (hκl : κ ⊆ lam)
    (hA : A ∈ St hG B.index_top) (hAs : A ⊆ dom φ) (hAst : IsStationaryIn (St hG B.index_top) A)
    (hs : ∀ x ∈ A, ∀ s a, Member φ x s a → s ∈ St hG (B.index_lt hκ))
    (hl : ∀ x ∈ A, ∀ s a, Member φ x s a → ∃ ρ ∈ lam, HasLevel hG ρ s) :
    ∃ S ∈ St hG (B.index_lt hκ), ∃ F 𝒦' A', A' ⊆ A ∧
      Reduct hG I d c δ γ τ 𝒦' n i φ S F A' lam hlam := by
  have hT := aleph1_st hG B.index_top
  have hi := B.index_lt hκ
  have hj := B.index_lt hlam
  have hN := ground_subset hG hj
  have hκl' := st_mono hG hj hi hκl
  obtain ⟨e, he⟩ := exists_code_at hG hφ hi hA hAs hs
  obtain ⟨S, hS, hSm⟩ := he.rows (aleph1_st hG hi)
  obtain ⟨E, hE, hEm⟩ := he.allowed (M := M) (i := i) hκl' (aleph1_st hG hi) hN
    (aleph1_st hG hj) hM.num (hN hM.num_mem) (gs_mem hG hj) (hN hM.blocks.mem)
    (hN hM.code_mem) (trans omega_mem hn)
  obtain ⟨f, hf, hfsub, hfm⟩ := hφ.graph hT hA
    (st_mono hG B.index_top hi (B.index_subset hi) he.mem)
  have htot (x) (hx : x ∈ A) : ∃ t, ZFSet.pair x t ∈ f := by
    obtain ⟨s, a, hm⟩ := hφ.exists_member (hAs hx)
    obtain ⟨-, ha, hsa, -⟩ := hφ.at_top hG hm
    have h1 := aleph1_st hG hi
    obtain ⟨t, ht, hc⟩ := he.total _ ⟨x, hx, a, hm⟩ a (h1 ▸ ha) hsa
    exact ⟨t, hfm.mpr ⟨hx, h1 ▸ ht, s, a, hm, hc⟩⟩
  have hav {x s a t} (hx : x ∈ A) (hm : Member φ x s a) (ht : t ∈ aleph1In M.carrier)
      (hc : CodeOf e s a t) {q} (hqx : q ∈ x) (hqδ : q ∈ δ) :
      ZFSet.pair q t ∈ E ↔ Avoids M I d c (gs (G := G) B.index_top) s a n i q := by
    obtain ⟨-, ha, hsa, -, hlen, -⟩ := hφ.at_top hG hm
    obtain ⟨ρ, hρ, h⟩ := hl x hx s a hm
    refine (hEm ht hc q (hlen _ hqx hqδ)).trans (forall_congr' fun C ↦ imp_congr_left ?_)
    exact along_congr hG hj (fun _ hz ↦ mem_aleph1_trans (hsa hz) ha) hρ h
  have hD : Sorted.Allows S E τ f := by
    intro w t' x t hw hxt hwx q hqw hqτ hag hne
    obtain ⟨hx, ht, s, a, hm, hc⟩ := hfm.mp hxt
    obtain ⟨-, ht', s', a', hm', hc'⟩ := hfm.mp hw
    have hqx := mem_aleph1In_trans (hφ.at_top hG hm).1 hqw hwx
    have hq := mem_aleph1_trans hqx (hφ.at_top hG hm).1
    have hdiv := (hSm ht' hc').diverges (s' := s) hq
    exact (hav hx hm ht hc hqx (hbad.tests.subset hqτ)).mpr (hbad.drops _ _ _ _ _ _ hm hm'
      hwx q ⟨hqw, hqτ, hdiv.mp (((hSm ht hc).first hq).mpr ⟨hne, hag⟩)⟩)
  have hP : Sorted.Meets E 𝒦 f := by
    intro L hL x t hxt hlx
    obtain ⟨hx, ht, s, a, hm, hc⟩ := hfm.mp hxt
    obtain ⟨q, hq, ha⟩ := hbad.places _ _ _ hm L hL hlx
    have hqδ : q ∈ δ := (hbad.tests.full hL).symm ▸
      mem_aleph1_trans (hlx hq) (hφ.at_top hG hm).1
    exact ⟨q, hq, (hav hx hm ht hc (hlx hq) hqδ).mpr ha⟩
  -- Thinness and closure under earlier codes put all short prefixes below their index.
  obtain ⟨T, hT', hTA, hTs, hp⟩ := hbad.prefixes A hA hAs hAst
  obtain ⟨C, hC, hCc, hCm⟩ := exists_club_select hA (R := fun x t ↦ ZFSet.pair x t ∈ f)
    (by tvdef) fun x hx ↦ by
      obtain ⟨t, h⟩ := htot x hx
      exact ⟨t, hT ▸ (hfm.mp h).2.1, h⟩
  have hloc (x) (hx : x ∈ T ∩ C) (t) (ht : ZFSet.pair x t ∈ f) : Sorted.Local S τ x t := by
    intro q hqx hqτ
    obtain ⟨hxT, hxC⟩ := ZFSet.mem_inter.mp hx
    obtain ⟨-, htO, s, a, hm, hc⟩ := hfm.mp ht
    obtain ⟨w, hw, -, hwx, hag⟩ := hp x hxT s a hm q hqx hqτ
    obtain ⟨t', ht', hwt⟩ := hCm x hxC w hwx hw
    obtain ⟨-, ht'O, s', a', hm', hc'⟩ := hfm.mp hwt
    have heq {z} (hz : z ∈ aleph1In M.carrier) (he : z ∈ s ↔ z ∈ s') : Sorted.Same S z t t' :=
      (hSm htO hc z hz).trans (he.trans (hSm ht'O hc' z hz).symm)
    have hq := mem_aleph1_trans hqx (hφ.at_top hG hm).1
    obtain ⟨hq', hz⟩ := hag _ _ hm'
    exact ⟨t', ht', fun z h ↦ heq (mem_aleph1_trans h hq) (hz z h), heq hq hq'⟩
  obtain ⟨F, hF, K, hK, hFs, hd, hD', hP', A', hA', hsub, hst, hfol⟩ :=
    reflect_tests hG hM.step hlam (hκl' hS) hE hbad.tests hbad.mem hf hfsub hD hP
      (inter_mem hT' hC) (hTs.inter_club hC hCc) (fun x hx ↦ htot _ (hTA (ZFSet.mem_inter.mp hx).1))
      hloc
  have hAA : A' ⊆ A := fun _ hx ↦ hTA (ZFSet.mem_inter.mp (hsub hx)).1
  have hcode (x) (hx : x ∈ A') (s a) (hm : Member φ x s a) :
      ∃ t ∈ aleph1In M.carrier, CodeOf e s a t ∧ ZFSet.pair x t ∈ F := by
    obtain ⟨t, ht, ht'⟩ := hfol x hx
    obtain ⟨-, htO, s', a', hm', hc⟩ := hfm.mp ht'
    obtain ⟨rfl, rfl⟩ := hφ.member_unique hm hm'
    exact ⟨t, htO, hc, ht⟩
  refine ⟨S, hS, F, K, A', hAA, hφ, hF, hFs, hd, hK, hA', hAA.trans hAs, hst,
    fun x hx s a hm ↦ ?_, fun x hx ↦ hl x (hAA hx), fun x hx s a hm L hL ↦ ?_⟩
  · obtain ⟨t, ht, hc, htF⟩ := hcode x hx s a hm
    exact ⟨t, hSm ht hc, htF⟩
  · obtain ⟨t, ht, hc, htF⟩ := hcode x hx s a hm
    have hxO := (hφ.at_top hG hm).1
    have ho {q} (hq : q ∈ L) (h : ZFSet.pair q t ∈ E) :=
      ((hL.below hd hxO q hq).elim (hav (hAA hx) hm ht hc)).mp h
    rcases hL with ⟨w, hw, t', -, hwt, q, hq, hqτ, hdv, rfl⟩ | ⟨hL, hlx⟩
    · have hqO := mem_aleph1_trans (mem_aleph1In_trans hxO hq hw) hxO
      obtain ⟨hne, hag⟩ := ((hSm ht hc).first hqO).mp hdv
      have hq' : q ∈ ({q} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
      exact ⟨q, hq', ho hq' (hD' w t' x t hwt htF hw q hq hqτ hag hne)⟩
    · obtain ⟨q, hq, h⟩ := hP' L hL x t htF hlx
      exact ⟨q, hq, ho hq h⟩

end TopologyByExample.Forcing.EfimovTree
