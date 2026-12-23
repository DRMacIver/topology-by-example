/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoveredNodes.Internal
public import TopologyByExample.Forcing.Precaliber.MartinAxiom
import TopologyByExample.Forcing.CompactLSpaces.Transfer
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.OstaszewskiFull.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomTrees.TreeIdeal

/-!
# Martin's axiom refutes the principle of finite covers

Let `S` be a set of nodes with finite covers in a transitive model. Call a finite set of countable
ordinals good if some active node is `true` on it. In an uncountable family of good sets there is
one such that each node which is `true` on it is `true` on an earlier member of the family. So under
Martin's axiom at `ℵ₁` there is an uncountable set `X` whose finite subsets are good. Now consider
the sets of points which are `false` at a member of `X`. One of them is covered by finitely many
earlier ones. Take a node which is `true` at the indices of these, and restrict it to the largest of
the indices. The point given by this restriction is `false` at all later ordinals. This is a
contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Runs
open TopologyByExample.Forcing.CompactLSpaces

variable {N : Set ZFSet.{u}} [TransitiveModel N]

namespace CompactLSpaces

/-- Some active node is `true` on the set `F`. -/
private def GoodSet (o S F : ZFSet.{u}) : Prop :=
  ∃ m ∈ o, ∃ n ∈ ZFSet.omega.{u}, Tr S m n m ∧ ∀ x ∈ F, Point S m n x

private theorem definable_goodSet {S : ZFSet.{u}} (hS : S ∈ N) :
    Definable1 N (GoodSet (aleph1In N) S) :=
  ((PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((delta0_tr 5 1 0 1).and (PureDelta0.ball 2
    ((delta0_tr 6 2 1 0).and ((PureDelta0.mem 0 2).or (PureDelta0.eq 0 2))))))).toDefinable1
      (M := N) [aleph1In N, ZFSet.omega, S] (by simp [aleph1In_mem, omega_mem, hS])).of_iff
        fun _ _ ↦ Iff.rfl

/-- A finite nonempty set of countable ordinals has a largest element. -/
private theorem exists_largest {b : ZFSet.{u}} (hb : b ⊆ aleph1In N) (hf : {x | x ∈ b}.Finite)
    (hne : ∃ x, x ∈ b) : ∃ y ∈ b, ∀ x ∈ b, x ∈ y ∨ x = y := by
  obtain ⟨y, hy, h⟩ := Set.exists_max_image _ ZFSet.rank hf hne
  have ho := isOrdinal_aleph1In (M := N)
  refine ⟨y, hy, fun x hx ↦ ?_⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem (hb hx)) (ho.mem (hb hy)) with h' | h' | h'
  · exact .inl h'
  · exact .inr h'
  · exact ((h x hx).not_gt (ZFSet.rank_lt_of_mem h')).elim

private theorem finPart {c : ZFSet.{u}} (hc : c ∈ b3FinSubsetsIn N (aleph1In N)) :
    FinPart N (aleph1In N) ZFSet.omega c :=
  (finPart_iff (trans (b3FinSubsetsIn_mem aleph1In_mem) hc)).mpr hc

/-- In an uncountable family of good sets there are two whose union is good. -/
private theorem exists_good_union {S : ZFSet.{u}} (h : IsCoveredNodes N (aleph1In N) ZFSet.omega S)
    {𝒜 : ZFSet.{u}} (h𝒜 : 𝒜 ∈ N) (hs : 𝒜 ⊆ b3FinSubsetsIn N (aleph1In N))
    (hg : ∀ F ∈ 𝒜, GoodSet (aleph1In N) S F) (hu : ¬ IsCountableIn N 𝒜) :
    ∃ F ∈ 𝒜, ∃ G ∈ 𝒜, F ≠ G ∧ GoodSet (aleph1In N) S (F ∪ G) := by
  have hO := aleph1In_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  obtain ⟨f, hf, hff, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn h𝒜 hu
  have hfn := isFunction_of_isFunc hff
  have hpa {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ (apply f ξ) ∈ f :=
    pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hξ)
  have hfm {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : apply f ξ ∈ 𝒜 := apply_mem_codomain hff hξ
  let Y := ZFSet.pairSep (fun ξ x ↦ ∃ F ∈ 𝒜, ZFSet.pair ξ F ∈ f ∧ x ∈ F) (aleph1In N) (aleph1In N)
  have hY : Y ∈ N := pairSep_mem (((PureDelta0.bex.{u} 2 ((PureDelta0.pair_mem 1 0 4).and
    (PureDelta0.mem 2 0))).toDefinable2 (M := N) [𝒜, f] (by simp [h𝒜, hf])).of_iff
      fun _ _ ↦ Iff.rfl) hO hO
  have hYm {ξ x : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ x ∈ Y ↔ x ∈ apply f ξ := by
    refine Filling.pair_mem_pairSep.trans ⟨?_, fun hx ↦ ⟨hξ, ?_, _, hfm hξ, hpa hξ, hx⟩⟩
    · rintro ⟨-, -, F, -, hF, hx⟩
      rwa [apply_eq_of_mem hfn hF]
    · exact ((mem_finSubsetsIn_iff hO).mp (hs (hfm hξ))).1 hx
  obtain ⟨ξ, hξ, b, -, -, hbξ, hcov, -⟩ := h.covered _ hO Y hY ∅ (empty_mem N) (fun _ h ↦ h)
    (unbounded_of_uncountable_aleph1 hO (fun _ h ↦ h) not_isCountableIn_aleph1In) fun ξ hξ ↦
      ⟨apply f ξ, trans h𝒜 (hfm hξ), finPart (hs (hfm hξ)), fun x _ hx ↦
        hx.elim (hYm hξ).mp fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨m, hm, n, hn, hmn, hp⟩ := hg _ (hfm hξ)
  obtain ⟨η, hη, hfit⟩ := hcov m hm n hn hmn fun x _ ↦
    ⟨fun hx ↦ hp x ((hYm hξ).mp hx), fun hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
  obtain ⟨hη1, hηξ⟩ := hbξ η hη
  refine ⟨_, hfm hξ, _, hfm hη1, fun he ↦ ?_, m, hm, n, hn, hmn, fun x hx ↦ ?_⟩
  · obtain rfl := hfi _ hξ _ hη1 _ (hfm hξ) (hpa hξ) (he ▸ hpa hη1)
    exact ZFSet.mem_irrefl _ hηξ
  · rcases ZFSet.mem_union.mp hx with hx | hx
    · exact hp x hx
    · exact (hfit x (((mem_finSubsetsIn_iff hO).mp (hs (hfm hη1))).1 hx)).1 ((hYm hη1).mpr hx)

/-- There is no uncountable set whose finite subsets are good. -/
private theorem not_homogeneous {S X : ZFSet.{u}}
    (h : IsCoveredNodes N (aleph1In N) ZFSet.omega S) (hX : X ∈ N) (hXs : X ⊆ aleph1In N)
    (hXu : ¬ IsCountableIn N X)
    (hg : ∀ F ∈ b3FinSubsetsIn N (aleph1In N), F ⊆ X → GoodSet (aleph1In N) S F) : False := by
  have hO := aleph1In_mem (M := N)
  let Z := ZFSet.pairSep (fun ξ x ↦ x = ξ) (aleph1In N) (aleph1In N)
  have hZ : Z ∈ N := pairSep_mem (((PureDelta0.eq.{u} 1 0).toDefinable2 (M := N) []
    (by simp)).of_iff fun _ _ ↦ Iff.rfl) hO hO
  have hZm {ξ x : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ x ∈ Z ↔ x = ξ :=
    Filling.pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hξ, h ▸ hξ, h⟩⟩
  obtain ⟨ξ, hξ, b, hbN, hbf, hbξ, hcov, hzero⟩ := h.covered X hX ∅ (empty_mem N) Z hZ
    (fun _ h ↦ hXs h) (unbounded_of_uncountable_aleph1 hX hXs hXu) fun ξ hξ ↦ by
      have hc : ({ξ} : ZFSet.{u}) ∈ b3FinSubsetsIn N (aleph1In N) :=
        (mem_finSubsetsIn_iff hO).mpr ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hXs hξ,
          (Set.finite_singleton ξ).subset fun x hx ↦ ZFSet.mem_singleton.mp hx⟩
      exact ⟨_, trans (b3FinSubsetsIn_mem hO) hc, finPart hc, fun x _ hx ↦
        ZFSet.mem_singleton.mpr (hx.elim (fun h ↦ (ZFSet.notMem_empty _ h).elim)
          (hZm (hXs hξ)).mp)⟩
  have hb := (finPart_iff hbN).mp hbf
  obtain ⟨hbs, hbfin⟩ := (mem_finSubsetsIn_iff hO).mp hb
  obtain ⟨η, hη, -⟩ := hzero fun x _ ↦ ZFSet.notMem_empty _
  obtain ⟨e, he, hmax⟩ := exists_largest hbs hbfin ⟨η, hη⟩
  -- a node at the largest index which is `true` at all indices
  obtain ⟨k, hk, hkb⟩ : ∃ k ∈ ZFSet.omega.{u}, ∀ x ∈ b, Tr S e k x := by
    obtain ⟨m, hm, n, hn, -, hp⟩ := hg b hb fun x hx ↦ (hbξ x hx).1
    rcases (hp e he).2 with hem | rfl
    · obtain ⟨k, hk, hs⟩ := h.coherent m hm e hem n hn
      exact ⟨k, hk, fun x hx ↦ (hs x (hbs hx) (hmax x hx)).mp (hp x hx).1⟩
    · exact ⟨n, hn, fun x hx ↦ (hp x hx).1⟩
  obtain ⟨η, hη, hfit⟩ := hcov e (hbs he) k hk (hkb e he) fun x _ ↦
    ⟨fun hx ↦ (ZFSet.notMem_empty _ hx).elim, fun hx hp ↦ by
      obtain rfl := (hZm (hXs hξ)).mp hx
      have hex := (hbξ e he).2
      rcases hp.2 with h | rfl
      · exact ZFSet.mem_asymm h hex
      · exact ZFSet.mem_irrefl _ hex⟩
  exact (hfit η (hbs hη)).2 ((hZm (hbs hη)).mpr rfl) ⟨hkb η hη, hmax η hη⟩

end CompactLSpaces

/-- **Martin's axiom at `ℵ₁` refutes the principle of finite covers.** -/
theorem CoveredNodesIn.not_martinAxiomAleph1In (h : CoveredNodesIn N) :
    ¬ MartinAxiomAleph1In N := by
  intro hMA
  obtain ⟨S, hS, h⟩ := h
  obtain ⟨X, hX, hXs, hXu, hg⟩ := CccPrecaliber.exists_homogeneous
    (CccPrecaliber.martinAxiomAleph1In_iff_not_existsCccComplexIn.mp hMA) aleph1In_mem
    not_isCountableIn_aleph1In (definable_goodSet hS)
    (fun F _ G _ hFG ⟨m, hm, n, hn, hmn, hp⟩ ↦ ⟨m, hm, n, hn, hmn, fun x hx ↦ hp x (hFG hx)⟩)
    (fun x hx ↦ by
      obtain ⟨n, hn, hxn⟩ := h.active x hx
      refine ⟨x, hx, n, hn, hxn, fun y hy ↦ ?_⟩
      obtain rfl := ZFSet.mem_singleton.mp hy
      exact ⟨hxn, .inr rfl⟩)
    fun 𝒜 h𝒜 hs hg hu ↦ exists_good_union h h𝒜 hs hg hu
  exact not_homogeneous h hX hXs hXu hg

assert_standard_axioms CoveredNodesIn.not_martinAxiomAleph1In

end TopologyByExample.Forcing
