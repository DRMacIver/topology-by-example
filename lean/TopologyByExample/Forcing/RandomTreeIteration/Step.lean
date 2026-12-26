/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Preserve
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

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

* `KeepsCatching`: densely many conditions decide that a named subset of `ω₁` is bounded, or that
  the rows with indices in it cover some member of the family.
* `Clustered.keepsCatching`: posets with clustered colourings have this property.
* `Book.catches_extend_kept`: the preservation theorem for iterations of posets with this property.
* `Book.catches_extend_spined`: the preservation theorem for the iterations described above.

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

/-- Let `T` be a set of pairs `(ζ, ξ)`, where `ζ` is a condition of the relation `R` on `W` which
puts `ξ` into a named set. Below each condition there is one which forces that the rows of `r` with
indices in the named set cover a member of `E`, or that the named set is bounded. -/
@[expose] def KeepsCatching (N : Set ZFSet.{u}) (W R r E : ZFSet.{u}) : Prop :=
  ∀ T ∈ N, (∀ ζ ζ' ξ, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ ξ ∈ T → ZFSet.pair ζ' ξ ∈ T) →
    ∀ η ∈ W, ∃ q ∈ W, ZFSet.pair q η ∈ R ∧
      ((∃ e ∈ E, ∀ i ∈ e, ∀ q' ∈ W, ZFSet.pair q' q ∈ R → ∃ ρ ∈ W, ZFSet.pair ρ q' ∈ R ∧
        ∃ ξ ∈ W, ZFSet.pair ρ ξ ∈ T ∧ ZFSet.pair ξ i ∈ r) ∨
      ∃ γ ∈ W, ∀ ζ ∈ W, ZFSet.pair ζ q ∈ R → ∀ ξ ∈ W, ZFSet.pair ζ ξ ∈ T → γ ∉ ξ)

section Table

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- A relation with a clustered colouring keeps catching families with spines. -/
theorem Clustered.keepsCatching {I r E R c : ZFSet.{u}} (hr : r ∈ N) (hR : R ∈ N) (hc : c ∈ N)
    (hrefl : ∀ ζ ∈ aleph1In N, ZFSet.pair ζ ζ ∈ R)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R)
    (hcol : Clustered N (aleph1In N) R c) (hs : Spined N (aleph1In N) I r E)
    (h : Catches (aleph1In N) r E N) : KeepsCatching N (aleph1In N) R r E := by
  intro T hT hTd η hη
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

private theorem definable_decides {W r E R T : ZFSet.{u}} (hW : W ∈ N) (hr : r ∈ N)
    (hE : E ∈ N) (hR : R ∈ N) (hT : T ∈ N) :
    Definable1 N (fun q ↦ (∃ e ∈ E, ∀ i ∈ e, ∀ q' ∈ W, ZFSet.pair q' q ∈ R →
      ∃ ρ ∈ W, ZFSet.pair ρ q' ∈ R ∧ ∃ ξ ∈ W, ZFSet.pair ρ ξ ∈ T ∧ ZFSet.pair ξ i ∈ r) ∨
        ∃ γ ∈ W, ∀ ζ ∈ W, ZFSet.pair ζ q ∈ R → ∀ ξ ∈ W, ZFSet.pair ζ ξ ∈ T → γ ∉ ξ) :=
  (((PureDelta0.bex 3 (PureDelta0.ball 0 (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 3 7).imp
    (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 1 8).and (PureDelta0.bex 5
      ((PureDelta0.pair_mem 1 0 10).and (PureDelta0.pair_mem 0 3 7))))))))).or
    (PureDelta0.bex 1 (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 2 6).imp (PureDelta0.ball 3
      ((PureDelta0.pair_mem 1 0 8).imp (PureDelta0.mem 2 0).not)))))).toDefinable1 (M := N)
        [W, r, E, R, T] (by simp [hW, hr, hE, hR, hT])).of_iff fun _ _ ↦ Iff.rfl

end Table

namespace Book

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- If the relation of a stage keeps the rows of `r` catching the family `E`, then they catch it in
the extension by this stage. -/
theorem catches_succ_keeps (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) {r E : ZFSet.{u}}
    (hr : r ∈ (M.extend _ hK).carrier) (hE : E ∈ (M.extend _ hK).carrier)
    (h : KeepsCatching (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ (B.res G β)) r E) :
    Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier := by
  intro Y hY hYW hu
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hsub : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hW := aleph1In_mem (M := M.carrier)
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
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
    (definable_decides (hMN hW) hr hE hR hT) (hMN hW)) fun η hη ↦ by
      obtain ⟨q, hq, hqη, h'⟩ := h T hT hTd η hη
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

/-- The relation used at every stage keeps catching families of subsets of `I` with spines, or
settles relations with values in `I`. -/
@[expose] def Kept (B : Book M) (I : ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      (∀ r ∈ (M.extend _ hK).carrier, ∀ E, (∀ e ∈ E, e ⊆ I) →
        Spined (M.extend _ hK).carrier (aleph1In M.carrier) I r E →
        Catches (aleph1In M.carrier) r E (M.extend _ hK).carrier →
          KeepsCatching (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) r E) ∨
      Settles (M.extend _ hK).carrier (aleph1In M.carrier) I (B.rel hβ K)

/-- If the rows of `r` catch a family `E` with spines in the extension by the stage `β₀`, then they
do so at all later stages. -/
theorem catches_extend_kept {I r E β₀ : ZFSet.{u}} (hI : I ∈ M.carrier)
    (hIc : IsCountableIn M.carrier I) (hB : B.Kept I) (hE : ∀ e ∈ E, e ⊆ I)
    (hβ₀ : B.Index β₀) {K₀ : Set ZFSet.{u}} (hK₀ : IsGeneric (B.poset hβ₀) K₀)
    (hr : r ∈ (M.extend _ hK₀).carrier) (hEm : E ∈ (M.extend _ hK₀).carrier)
    (hs₀ : Spined (M.extend _ hK₀).carrier (aleph1In M.carrier) I r E)
    (h : Catches (aleph1In M.carrier) r E (M.extend _ hK₀).carrier) (α : ZFSet.{u}) :
    β₀ ⊆ α → ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G, B.res G β₀ = K₀ →
      Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier :=
  catches_extend_of_succ hI hIc hE hβ₀ hK₀ hr (fun β hβ hgood _ hG hK hle h ↦
    (hB β hβ hgood _ hK).imp (fun h' ↦ catches_succ_keeps hβ hgood hG hK (hle hr) (hle hEm)
      (h' r (hle hr) E hE (hs₀.mono hle) h)) id) h α

/-- A stage with a clustered relation keeps catching families with spines. -/
theorem keepsCatching_of_clustered (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_lt hβ)) G) {c I r E : ZFSet.{u}}
    (hc : c ∈ (M.extend _ hG).carrier)
    (hcol : Clustered (M.extend _ hG).carrier (aleph1In M.carrier) (B.rel hβ G) c)
    (hr : r ∈ (M.extend _ hG).carrier)
    (hs : Spined (M.extend _ hG).carrier (aleph1In M.carrier) I r E)
    (h : Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier) :
    KeepsCatching (M.extend _ hG).carrier (aleph1In M.carrier) (B.rel hβ G) r E := by
  have hil := B.index_lt hβ
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hil) hG
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hR : B.rel hβ G ∈ (M.extend _ hG).carrier :=
    fsEvalRel_mem_ext hMG (name_mem hβ) (genericSet_mem_genericExtension _ hG.toIsFilter)
  obtain ⟨hrefl, -, htr⟩ := (fsIter_isPreorder_iff M B.mem B.func hil (name_mem hβ)).mp hgood.1 _ hG
  rw [← h1] at hcol hs h hrefl ⊢
  exact hcol.keepsCatching hr hR hc hrefl htr hs h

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
  refine catches_extend_of_succ hI hIc hE hβ₀ hK₀ hr (fun β hβ hgood _ hG hK hle h ↦ ?_) h α
  rcases hB β hβ hgood _ hK with ⟨c, hc, hcol⟩ | ⟨c, hc, hcol⟩ | hS
  · exact .inl (catches_succ_keeps hβ hgood hG hK (hle hr) (hle hEm)
      (keepsCatching_of_clustered hβ hgood hK hc hcol (hle hr) (hs₀.mono hle) h))
  · exact .inl (catches_succ hβ hgood hG hK hc hcol h)
  · exact .inr hS

end Book

end TopologyByExample.Forcing
