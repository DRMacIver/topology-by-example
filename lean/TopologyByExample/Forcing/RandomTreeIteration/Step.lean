/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Preserve
import all TopologyByExample.Forcing.SouslinFree.Preserve
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Posets with cluster points keep catching sequences

Suppose that the conditions of a poset have a countable colouring for which each sequence of
conditions of one colour has a cluster point. This is a condition `q` such that each condition below
`q` is compatible with infinitely many terms of the sequence.

Let `r` be a relation between `ω₁` and a countable set `I`, and let `E` be a family of subsets of
`I`. A spine of `e ∈ E` is a sequence in `e` such that each element of `e` belongs to all rows which
contain a sufficiently late term of the sequence. If the rows of `r` catch `E` and all members of
`E` have spines, then this remains true after forcing with the poset. For let `Y` be a name for an
unbounded set. For some colour `n`, the conditions of colour `n` force uncountably many ordinals
into `Y`. The rows of these ordinals cover some `e ∈ E`. Choose conditions of colour `n` which force
the terms of the spine into the union of the rows with index in `Y`. A cluster point of them forces
that `e` is covered.

A finite support iteration can combine these posets with the countably coloured posets and with
those that add no subset of `I`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Each member of `E` contains a sequence such that every member of it is in all rows of `r` which
contain a late term of the sequence. -/
@[expose] def Spined (N : Set ZFSet.{u}) (W I r E : ZFSet.{u}) : Prop :=
  ∀ e ∈ E, ∃ σ ∈ N, ZFSet.IsFunc ZFSet.omega I σ ∧ (∀ k ∈ ZFSet.omega, apply σ k ∈ e) ∧
    ∀ i ∈ e, ∃ k ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, k ⊆ j → ∀ ξ ∈ W,
      ZFSet.pair ξ (apply σ j) ∈ r → ZFSet.pair ξ i ∈ r

/-- Spines remain in larger models. -/
theorem Spined.mono {N N' : Set ZFSet.{u}} {W I r E : ZFSet.{u}} (h : Spined N W I r E)
    (hN : N ⊆ N') : Spined N' W I r E := fun e he ↦
  let ⟨σ, hσ, h⟩ := h e he
  ⟨σ, hN hσ, h⟩

/-- A countable colouring `c` of the conditions of the relation `R` on `W`, such that every sequence
in `N` of conditions of one colour has a cluster point below any given condition `η` of that
colour. -/
structure Clustered (N : Set ZFSet.{u}) (W R c : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc W ZFSet.omega c
  cluster : ∀ z ∈ N, ZFSet.IsFunc ZFSet.omega W z → ∀ n ∈ ZFSet.omega, ∀ η ∈ W,
    ZFSet.pair η n ∈ c → (∀ j ∈ ZFSet.omega, ZFSet.pair (apply z j) n ∈ c) →
      ∃ q ∈ W, ZFSet.pair q η ∈ R ∧ ∀ q' ∈ W, ZFSet.pair q' q ∈ R → ∀ k ∈ ZFSet.omega,
        ∃ j ∈ ZFSet.omega, k ⊆ j ∧ ∃ ρ ∈ W, ZFSet.pair ρ q' ∈ R ∧ ZFSet.pair ρ (apply z j) ∈ R

section Table

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The condition `q` forces a member of `E` to be covered by rows with index in the set named by
the table `T`. -/
private def Covers (W r E R T q : ZFSet.{u}) : Prop :=
  ∃ e ∈ E, ∀ i ∈ e, ∀ q' ∈ W, ZFSet.pair q' q ∈ R → ∃ ρ ∈ W, ZFSet.pair ρ q' ∈ R ∧
    ∃ ξ ∈ W, ZFSet.pair ρ ξ ∈ T ∧ ZFSet.pair ξ i ∈ r

/-- The condition `q` forces the set named by the table `T` to be bounded. -/
private def Bounds (W R T q : ZFSet.{u}) : Prop :=
  ∃ γ ∈ W, ∀ ζ ∈ W, ZFSet.pair ζ q ∈ R → ∀ ξ ∈ W, ZFSet.pair ζ ξ ∈ T → γ ∉ ξ

/-- Densely many conditions force that the set is bounded or that a member of `E` is covered. -/
private theorem exists_covers_or_bounds {I r E R T c : ZFSet.{u}} (hr : r ∈ N)
    (hR : R ∈ N) (hT : T ∈ N) (hc : c ∈ N)
    (hrefl : ∀ ζ ∈ aleph1In N, ZFSet.pair ζ ζ ∈ R)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R)
    (hTd : ∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T)
    (hcol : Clustered N (aleph1In N) R c) (hs : Spined N (aleph1In N) I r E)
    (h : Catches (aleph1In N) r E N) {η : ZFSet.{u}} (hη : η ∈ aleph1In N) :
    ∃ q ∈ aleph1In N, ZFSet.pair q η ∈ R ∧
      (Covers (aleph1In N) r E R T q ∨ Bounds (aleph1In N) R T q) := by
  have hW := aleph1In_mem (M := N)
  have hηN := trans hW hη
  let A := ZFSet.sep (fun ξ ↦ ∃ z ∈ aleph1In N, ZFSet.pair z η ∈ R ∧ ZFSet.pair z ξ ∈ T)
    (aleph1In N)
  have hA : A ∈ N := sep_mem_of_definable
    (((PureDelta0.bex 1 ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.pair_mem 0 1 5))).toDefinable1
      (M := N) [aleph1In N, η, R, T] (by simp [hW, hηN, hR, hT])).of_iff fun _ _ ↦ Iff.rfl) hW
  by_cases hu : ∀ β ∈ aleph1In N, ∃ ξ ∈ A, β ∈ ξ
  swap
  · push Not at hu
    obtain ⟨γ, hγ, hb⟩ := hu
    exact ⟨η, hη, hrefl η hη, .inr ⟨γ, hγ, fun ζ hζ hζη ξ hξ hζξ ↦
      hb ξ (ZFSet.mem_sep.mpr ⟨hξ, ζ, hζ, hζη, hζξ⟩)⟩⟩
  -- One colour is enough.
  have hRn : Definable2 N (fun n ξ ↦ ∃ z ∈ aleph1In N, ZFSet.pair z n ∈ c ∧
      ZFSet.pair z η ∈ R ∧ ZFSet.pair z ξ ∈ T) :=
    ((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and ((PureDelta0.pair_mem 0 5 6).and
      (PureDelta0.pair_mem 0 2 7)))).toDefinable2 (M := N) [aleph1In N, c, η, R, T]
        (by simp [hW, hc, hηN, hR, hT])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨n, hn, hnu⟩ := exists_unbounded_piece (N := N) omega_mem
    isCountableIn_omega hA hRn hu
    ZFSet.sep_subset fun ξ hξ ↦ by
      obtain ⟨-, z, hz, h1, h2⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨n, hn, -⟩ := hcol.func.2 z hz
      exact ⟨n, (ZFSet.pair_mem_prod.mp (hcol.func.1 hn)).2, z, hz, hn, h1, h2⟩
  have hnN : n ∈ N := trans omega_mem hn
  obtain ⟨e, he, hcov⟩ := h _ (sep_mem_of_definable (.of_iff (hRn.spec hnN) fun _ _ ↦ Iff.rfl) hA)
    (fun _ h ↦ (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp h).1).1) fun β hβ ↦ by
      obtain ⟨ξ, hξ, h1, h2⟩ := hnu β hβ
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, h1⟩, h2⟩
  obtain ⟨σ, hσ, hσf, hσe, hσs⟩ := hs e he
  -- Conditions which force the terms of the spine into the union of the rows.
  have hP : Definable2 N (fun j z ↦ ZFSet.pair z n ∈ c ∧ ZFSet.pair z η ∈ R ∧
      ∃ ξ ∈ aleph1In N, ZFSet.pair z ξ ∈ T ∧ ∃ i ∈ ran σ, ZFSet.pair j i ∈ σ ∧
        ZFSet.pair ξ i ∈ r) :=
    (((PureDelta0.pair_mem 1 2 3).and ((PureDelta0.pair_mem 1 4 5).and (PureDelta0.bex 6
      ((PureDelta0.pair_mem 2 0 8).and (PureDelta0.bex_ran 9 ((PureDelta0.pair_mem 2 0 10).and
        (PureDelta0.pair_mem 1 0 11))))))).toDefinable2 (M := N) [n, c, η, R, aleph1In N, T, σ, r]
          (by simp [hnN, hc, hηN, hR, hW, hT, hσ, hr])).of_iff fun _ _ ↦ Iff.rfl
  have hσp {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) : ZFSet.pair j (apply σ j) ∈ σ :=
    pair_apply_mem (isFunction_of_isFunc hσf) ((dom_eq_of_isFunc hσf).symm ▸ hj)
  obtain ⟨z, hz, hzf, hzs⟩ := exists_selector_of_definable omega_mem hW hP fun j hj ↦ by
    obtain ⟨ξ, hξ, hri⟩ := hcov _ (hσe j hj)
    obtain ⟨hξA, z, hz, h1, h2, h3⟩ := ZFSet.mem_sep.mp hξ
    exact ⟨z, hz, h1, h2, ξ, (ZFSet.mem_sep.mp hξA).1, h3, _, mem_ran.mpr ⟨j, hσp hj⟩, hσp hj, hri⟩
  have h0 := hzs ∅ ZFSet.omega_zero
  have hz0 := (ZFSet.pair_mem_prod.mp (hcol.func.1 h0.1)).1
  obtain ⟨q, hq, hqη, hqc⟩ := hcol.cluster z hz hzf n hn _ hz0 h0.1 fun j hj ↦ (hzs j hj).1
  refine ⟨q, hq, htr _ _ _ hqη h0.2.1, .inl ⟨e, he, fun i hi q' hq' hle ↦ ?_⟩⟩
  obtain ⟨k, hk, hkr⟩ := hσs i hi
  obtain ⟨j, hj, hkj, ρ, hρ, hρq, hρz⟩ := hqc q' hq' hle k hk
  obtain ⟨-, -, ξ, hξ, hzξ, i', -, hi', hri⟩ := hzs j hj
  refine ⟨ρ, hρ, hρq, ξ, hξ, hTd _ _ _ hρz hzξ, hkr j hj hkj ξ hξ ?_⟩
  rwa [(isFunction_of_isFunc hσf).2 _ _ _ (hσp hj) hi']

private theorem definable_covers_or_bounds {W r E R T : ZFSet.{u}} (hW : W ∈ N) (hr : r ∈ N)
    (hE : E ∈ N) (hR : R ∈ N) (hT : T ∈ N) :
    Definable1 N (fun q ↦ Covers W r E R T q ∨ Bounds W R T q) :=
  (((PureDelta0.bex 3 (PureDelta0.ball 0 (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 3 7).imp
    (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 1 8).and (PureDelta0.bex 5
      ((PureDelta0.pair_mem 1 0 10).and (PureDelta0.pair_mem 0 3 7))))))))).or
    (PureDelta0.bex 1 (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 2 6).imp (PureDelta0.ball 3
      ((PureDelta0.pair_mem 1 0 8).imp (PureDelta0.mem 2 0).not)))))).toDefinable1 (M := N)
        [W, r, E, R, T] (by simp [hW, hr, hE, hR, hT])).of_iff fun _ _ ↦ Iff.rfl

end Table

namespace Book

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A stage with a clustered relation keeps catching families with spines. -/
theorem catches_succ_clustered (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) {c I r E : ZFSet.{u}}
    (hc : c ∈ (M.extend _ hK).carrier)
    (hcol : Clustered (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ (B.res G β)) c)
    (hr : r ∈ (M.extend _ hK).carrier) (hE : E ∈ (M.extend _ hK).carrier)
    (hs : Spined (M.extend _ hK).carrier (aleph1In M.carrier) I r E)
    (h : Catches (aleph1In M.carrier) r E (M.extend _ hK).carrier) :
    Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier := by
  intro Y hY hYW hu
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hsub : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hW := aleph1In_mem (M := M.carrier)
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hil) hK
  let R := B.rel hβ (B.res G β)
  have hR : R ∈ (M.extend _ hK).carrier :=
    fsEvalRel_mem_ext hMN (name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
  obtain ⟨hrefl, -, htr⟩ := (fsIter_isPreorder_iff M B.mem B.func hil (name_mem hβ)).mp hgood.1 _ hK
  obtain ⟨T, hT, hTd, hTY⟩ := exists_succ_table hβ hgood hG hK hW hY
  -- Two coordinates of the generic filter have a common extension.
  have hcommon {p q : ZFSet.{u}} (hp : p ∈ G) (hpd : β ∈ dom p) (hq : q ∈ G) (hqd : β ∈ dom q) :
      ∃ v ∈ G, β ∈ dom v ∧ ZFSet.pair (apply v β) (apply p β) ∈ R ∧
        ZFSet.pair (apply v β) (apply q β) ∈ R := by
    obtain ⟨u, hu, hup, huq⟩ := hG.directed hp hq
    obtain ⟨v, hv, hvd, hvu⟩ := exists_top hβ hG hu
    have hvK := restrict_mem_res hi hil hsub hG hv
    exact ⟨v, hv, hvd, rel_of_le hβ hgood hK ((B.poset hi).le_trans hvu hup) hpd hvK,
      rel_of_le hβ hgood hK ((B.poset hi).le_trans hvu huq) hqd hvK⟩
  obtain ⟨q, hqG, hqd, hqD⟩ := exists_top_mem hβ hG hK (sep_mem_of_definable
    (definable_covers_or_bounds (hMN hW) hr hE hR hT) (hMN hW)) fun η hη ↦ by
      have h' := exists_covers_or_bounds (N := (M.extend _ hK).carrier) (η := η) hr hR hT hc
        (h1.symm ▸ hrefl) htr hTd (h1.symm ▸ hcol) (h1.symm ▸ hs) (h1.symm ▸ h) (h1.symm ▸ hη)
      rw [h1] at h'
      obtain ⟨q, hq, hqη, h'⟩ := h'
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, h'⟩, hq, hqη⟩
  obtain ⟨hqW, hq | ⟨γ, hγ, hq⟩⟩ := ZFSet.mem_sep.mp hqD
  swap
  · obtain ⟨ξ, hξ, hγξ⟩ := hu γ hγ
    obtain ⟨p, hp, hpd, hpT⟩ := (hTY ξ (hYW hξ)).mp hξ
    obtain ⟨v, hv, hvd, hvp, hvq⟩ := hcommon hp hpd hqG hqd
    exact (hq _ (mem_fsEvalRel.mp hvq).1 hvq ξ (hYW hξ) (hTd _ _ _ hvp hpT) hγξ).elim
  obtain ⟨e, he, hq⟩ := hq
  refine ⟨e, he, fun i hie ↦ ?_⟩
  have hiN := trans (trans hE he) hie
  let D := ZFSet.sep (fun θ ↦ (∃ ξ ∈ aleph1In M.carrier, ZFSet.pair θ ξ ∈ T ∧ ZFSet.pair ξ i ∈ r) ∨
    ¬ ∃ ρ ∈ aleph1In M.carrier, ZFSet.pair ρ θ ∈ R ∧ ZFSet.pair ρ (apply q β) ∈ R)
      (aleph1In M.carrier)
  have hD : D ∈ (M.extend _ hK).carrier := sep_mem_of_definable
    (((PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.pair_mem 0 4 5))).or
      (PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 6).and
        (PureDelta0.pair_mem 0 7 6))).not).toDefinable1
      (M := (M.extend _ hK).carrier) [aleph1In M.carrier, T, i, r, R, apply q β] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        exact ⟨hMN hW, hT, hiN, hr, hR, hMN (trans hW hqW)⟩) |>.of_iff
          fun _ _ ↦ Iff.rfl) (hMN hW)
  obtain ⟨p, hpG, hpd, hpD⟩ := exists_top_mem hβ hG hK hD fun ζ hζ ↦ by
    by_cases hcomp : ∃ ρ ∈ aleph1In M.carrier, ZFSet.pair ρ ζ ∈ R ∧ ZFSet.pair ρ (apply q β) ∈ R
    · obtain ⟨ρ, hρ, hρζ, hρq⟩ := hcomp
      obtain ⟨σ, hσ, hσρ, h2⟩ := hq i hie ρ hρ hρq
      exact ⟨σ, ZFSet.mem_sep.mpr ⟨hσ, .inl h2⟩, hσ, htr _ _ _ hσρ hρζ⟩
    · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr hcomp⟩, hζ, hrefl ζ hζ⟩
  rcases (ZFSet.mem_sep.mp hpD).2 with ⟨ξ, hξ, h2, h3⟩ | h2
  · exact ⟨ξ, (hTY ξ hξ).mpr ⟨p, hpG, hpd, h2⟩, h3⟩
  · obtain ⟨v, hv, hvd, hvp, hvq⟩ := hcommon hpG hpd hqG hqd
    exact (h2 ⟨_, (mem_fsEvalRel.mp hvq).1, hvp, hvq⟩).elim

/-- The relation used at every stage has a clustered colouring, or a colouring for which conditions
of one colour are compatible with the same conditions below them, or settles relations with values
in `I`. -/
@[expose] def Tempered (B : Book M) (I : ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      (∃ c ∈ (M.extend _ hK).carrier,
        Clustered (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) c) ∨
      (∃ c ∈ (M.extend _ hK).carrier, Coloured (aleph1In M.carrier) (B.rel hβ K) c) ∨
      Settles (M.extend _ hK).carrier (aleph1In M.carrier) I (B.rel hβ K)

/-- If the rows of `r` catch a family `E` with spines in the extension by the stage `β₀`, then they
do so at all later stages. -/
theorem catches_extend_spined {I r E β₀ : ZFSet.{u}} (hI : I ∈ M.carrier)
    (hIc : IsCountableIn M.carrier I) (hB : B.Tempered I) (hE : ∀ e ∈ E, e ⊆ I)
    (hβ₀ : B.Index β₀) {K₀ : Set ZFSet.{u}} (hK₀ : IsGeneric (B.poset hβ₀) K₀)
    (hr : r ∈ (M.extend _ hK₀).carrier) (hEm : E ∈ (M.extend _ hK₀).carrier)
    (hs₀ : Spined (M.extend _ hK₀).carrier (aleph1In M.carrier) I r E)
    (h : Catches (aleph1In M.carrier) r E (M.extend _ hK₀).carrier) (α : ZFSet.{u}) :
    β₀ ⊆ α → ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G, B.res G β₀ = K₀ →
      Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hs hα G hG hGK
  have hαo := B.index_ordinal hα
  have h0o := B.index_ordinal hβ₀
  by_cases he : β₀ = α
  · subst he
    obtain rfl : G = K₀ := (res_self hα hG).symm.trans hGK
    exact h
  have h0α : β₀ ∈ α := by
    rcases h0o.mem_trichotomous hαo with h | h | h
    exacts [h, (he h).elim, (ZFSet.mem_irrefl _ (hs h)).elim]
  have hW := aleph1In_mem (M := M.carrier)
  -- The model of an intermediate stage contains the one of the stage `β₀`.
  have hle (β : ZFSet.{u}) (hβ : β ∈ α) (h0 : β₀ ⊆ β)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β)) :
      B.res (B.res G β) β₀ = K₀ ∧ (M.extend _ hK₀).carrier ⊆ (M.extend _ hK).carrier := by
    have hβi := B.index_of_mem hα hβ
    have hrr : B.res (B.res G β) β₀ = K₀ := hGK ▸ Set.ext fun _ ↦
      ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, domain_mono hβi hβ₀ h0 h.2⟩, h.2⟩⟩
    exact ⟨hrr, fsIter_extend_subset B.mem B.func hβi hβ₀ h0 hK₀ hK hrr⟩
  have ih' (β : ZFSet.{u}) (hβ : β ∈ α) (h0 : β₀ ⊆ β)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β)) :
      Catches (aleph1In M.carrier) r E (M.extend _ hK).carrier :=
    ih β hβ h0 (B.index_of_mem hα hβ) _ hK (hle β hβ h0 hK).1
  -- No new subsets of `I` since an earlier stage.
  have hnn (β : ZFSet.{u}) (hβ : β ∈ α) (h0 : β₀ ⊆ β)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β))
      (hn : ∀ C ∈ (M.extend _ hG).carrier, C ⊆ I → C ∈ (M.extend _ hK).carrier) :
      Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier := by
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact (ih' β hβ h0 hK).of_no_new (fsIter_extend_subset B.mem B.func hα (B.index_of_mem hα hβ)
      (B.subset_of_mem hα hβ) hK hG rfl) (hMK hW) (hMK hI) ((hle β hβ h0 hK).2 hr) hE hn
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact (ZFSet.notMem_empty _ h0α).elim
  · have h0β : β₀ ⊆ β := by
      rcases ZFSet.mem_insert_iff.mp h0α with rfl | h
      exacts [fun _ h ↦ h, (B.index_ordinal (B.index_lt hβ)).isTransitive _ h]
    have hK := res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hm := ZFSet.mem_insert β β
    by_cases hgood : B.Good β
    · have h0K := (hle β hm h0β hK).2
      rcases hB β hβ hgood _ hK with ⟨c, hc, hcol⟩ | ⟨c, hc, hcol⟩ | hS
      · exact catches_succ_clustered hβ hgood hG hK hc hcol (h0K hr) (h0K hEm) (hs₀.mono h0K)
          (ih' β hm h0β hK)
      · exact catches_succ hβ hgood hG hK hc hcol (ih' β hm h0β hK)
      · exact hnn β hm h0β hK fun C hC hCI ↦ no_new_settles hβ hgood hG hK hI hS hC hCI
    · exact hnn β hm h0β hK fun C hC hCI ↦ no_new_bad hβ hgood hG hK hI hC hCI
  · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro Y hY hYW hu
      let U := ZFSet.sep (fun i ↦ ∃ ξ ∈ Y, ZFSet.pair ξ i ∈ r) I
      have hrG : r ∈ (M.extend _ hG).carrier :=
        fsIter_extend_subset B.mem B.func hα hβ₀ hs hK₀ hG hGK hr
      have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
      have hU : U ∈ (M.extend _ hG).carrier := sep_mem_of_definable
        (((PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).toDefinable1
          (M := (M.extend _ hG).carrier) [Y, r] (by simp [hY, hrG])).of_iff
            fun _ _ ↦ Iff.rfl) (hMG hI)
      obtain ⟨β, hβ, hK, hUK⟩ := no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno hG hI hIc hU
        ZFSet.sep_subset
      obtain ⟨γ, hγ, hβγ, h0γ⟩ : ∃ γ ∈ α, β ⊆ γ ∧ β₀ ⊆ γ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hβ) h0o with h | rfl | h
        exacts [⟨β₀, h0α, h0o.isTransitive _ h, fun _ h ↦ h⟩,
          ⟨β, hβ, fun _ h ↦ h, fun _ h ↦ h⟩, ⟨β, hβ, fun _ h ↦ h, (hαo.mem hβ).isTransitive _ h⟩]
      have hKγ := res_generic hα (B.index_of_mem hα hγ) (B.subset_of_mem hα hγ) hG
      have hMK : M.carrier ⊆ (M.extend _ hKγ).carrier := subset_genericExtension _ hKγ.one_mem
      have hrK := (hle γ hγ h0γ hKγ).2 hr
      have hUγ := extend_res_mono hα (B.index_of_mem hα hγ) (B.index_of_mem hα hβ)
        (B.subset_of_mem hα hγ) hβγ hG hKγ hK hUK
      let Y' := ZFSet.sep (fun ξ ↦ ∀ i ∈ I, ZFSet.pair ξ i ∈ r → i ∈ U) (aleph1In M.carrier)
      have hY' : Y' ∈ (M.extend _ hKγ).carrier := sep_mem_of_definable
        (((PureDelta0.ball 1 ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 0 4))).toDefinable1
          (M := (M.extend _ hKγ).carrier) [I, r, U] (by simp [hMK hI, hrK, hUγ])).of_iff
            fun _ _ ↦ Iff.rfl) (hMK hW)
      obtain ⟨e, he, hcov⟩ := ih' γ hγ h0γ hKγ Y' hY' ZFSet.sep_subset fun β hβ ↦ by
        obtain ⟨ξ, hξ, hβξ⟩ := hu β hβ
        exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hYW hξ, fun i hi hr ↦ ZFSet.mem_sep.mpr ⟨hi, ξ, hξ, hr⟩⟩, hβξ⟩
      refine ⟨e, he, fun i hi ↦ ?_⟩
      obtain ⟨ξ, hξ, hri⟩ := hcov i hi
      exact (ZFSet.mem_sep.mp ((ZFSet.mem_sep.mp hξ).2 i (hE e he hi) hri)).2
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact catches_limit hα h0 hlim h0α hK hKc hKα hcof hG fun β hβ h0 hK ↦ ih' β hβ h0 hK

end Book

end TopologyByExample.Forcing
