/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.LimitStep
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.HechlerIteration.Book
import TopologyByExample.Forcing.HechlerQSet.Book
import TopologyByExample.Forcing.HechlerQSet.Separate
import TopologyByExample.Forcing.IndependentSplitting.GenericBook
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.PowerCollapse.Sequences
import TopologyByExample.Forcing.HechlerIteration.Ground
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Tails of iterations of `σ`-linked posets

A preorder is `σ`-linked if it is a union of countably many sets of conditions any two members of
which are compatible. Let a finite support iteration have `σ`-linked iterands, and let `ζ ≤ α < ω₂`.
Then the conditions of the stage `α` whose restrictions to `ζ` belong to the generic filter form a
`σ`-linked preorder in the extension by the stage `ζ`.

For the proof choose for each stage a name of a decomposition into linked sets. A condition is
determined if at each coordinate from `ζ` on it decides a linked set which contains the coordinate.
Determined conditions are dense. The ordinal `α` has at most `ℵ₁` elements, so there is an almost
disjoint family of sets of natural numbers indexed by `α`. Hence a finite set of pairs of natural
numbers codes the finite sequence of the indices of the linked sets, in such a way that two
determined conditions with the same code have the same index at each common coordinate. Two such
conditions are compatible, by induction on the largest coordinate.

* `IsLinked`: a relation decomposes a preorder into linked sets.
* `exists_isLinked_quot`: the theorem on tails.
* `exists_isLinked_stage`: the iterations of length less than `ω₂` are `σ`-linked.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.Book Forcing.Hechler CccPrecaliber
open IndependentSplitting Forcing.ZFFormula
open TopologyByExample.Forcing (pair_apply)

/-- The sections of `c` at the natural numbers cover `P`, and any two members of a section have a
common lower bound in `P` for the relation `R`. -/
@[expose] def IsLinked (P R c : ZFSet.{u}) : Prop :=
  (∀ p ∈ P, ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair n p ∈ c) ∧
    ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ p ∈ P, ∀ q ∈ P, ZFSet.pair n p ∈ c → ZFSet.pair n q ∈ c →
      ∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {α β γ δ ζ ξ η p q r s n C : ZFSet.{u}}

/-! ### Names of decompositions -/

/-- A first-order property of a relation on `ω₁` which is satisfied at all stages of an iteration
by some relation is satisfied by the values of a sequence of names in the ground model. -/
private theorem exists_names (B : Book M) {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΦ : PureFormula Φ) {c : ZFSet.{u}} (hc : c ∈ M.carrier)
    (hex : ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ R ∈ (M.extend _ hK).carrier,
        R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        Φ (M.extend _ hK).carrier (stageEnv R (genericSet (B.poset (B.index_lt hα)) K)
          (aleph1In M.carrier) (ZFSet.pair α c))) :
    ∃ C ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) C ∧
      ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
        (hK : IsGeneric (B.poset (B.index_lt hα)) K), Φ (M.extend _ hK).carrier
          (stageEnv (fsEvalRel M.carrier (apply C α) (genericSet (B.poset (B.index_lt hα)) K))
            (genericSet (B.poset (B.index_lt hα)) K) (aleph1In M.carrier) (ZFSet.pair α c)) := by
  obtain ⟨φ, hφ⟩ := exists_formula_filter hΦ
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have h2 := aleph2In_mem (M := M.carrier)
  have hgr := fsIterLe_graph_mem B.mem B.func
  let g := wfRecGraph (fsIterStep M.carrier B.f)
    (insert (aleph2In M.carrier) (aleph2In M.carrier))
  have hgM : g ∈ M.carrier := hgr
  have hgm {α l : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
      ZFSet.pair α l ∈ g ↔ l = fsIterLe M.carrier B.f α := by
    refine mem_wfRecGraph.trans ⟨fun ⟨β, _, h⟩ ↦ ?_, fun h ↦ ⟨α, B.index_lt hα, h ▸ rfl⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rfl
  have hloc : Definable3 M.carrier fun α l F ↦
      FSBook.Loc M.carrier φ (ZFSet.pair α c) α l ∅ F :=
    (FSBook.definable_loc_pair (M := M.carrier) φ hc 0 1 2 0).of_iff fun _ _ ↦ Iff.rfl
  have hreal {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) (F : ZFSet.{u})
      (hF : F ∈ fsNicePreorders M.carrier) : Realize (M.extend _ hK).carrier φ
        (FSBook.env' F (genericSet (B.poset (B.index_lt hα)) K) (aleph1In M.carrier)
          (ZFSet.pair α c)) ↔ Φ (M.extend _ hK).carrier (stageEnv (fsEvalRel M.carrier F
            (genericSet (B.poset (B.index_lt hα)) K)) (genericSet (B.poset (B.index_lt hα)) K)
              (aleph1In M.carrier) (ZFSet.pair α c)) := by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hG : genericSet (B.poset (B.index_lt hα)) K ∈ (M.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    exact hφ M.carrier _ (trans (M := (M.extend _ hK).carrier)) F (hs (trans hNM hF)) hF _ hG
      (hs aleph1In_mem) _ (hs (pair_mem (trans h2 hα) hc))
        (fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF hG)
  obtain ⟨C, hC, hCf, hCs⟩ := exists_selector_of_definable h2 hNM
    (P := fun α F ↦ ∃ l ∈ M.carrier, ZFSet.pair α l ∈ g ∧
      FSBook.Loc M.carrier φ (ZFSet.pair α c) α l ∅ F) (by tvdef [hloc]) fun α hα ↦ by
        obtain ⟨F, hF, h⟩ := FSBook.exists_loc_of_realize M φ (pair_mem (trans h2 hα) hc) B.mem
          B.func hα (Q := fun K hK R ↦ Φ (M.extend _ hK).carrier (stageEnv R
            (genericSet (B.poset (B.index_lt hα)) K) (aleph1In M.carrier) (ZFSet.pair α c)))
              (hreal hα) (hex α hα)
        exact ⟨F, hF, _, fsIterLe_mem B.mem B.func (B.index_lt hα), (hgm hα).mpr rfl, h⟩
  refine ⟨C, hC, hCf, fun α hα K hK ↦ ?_⟩
  obtain ⟨l, -, hl, h⟩ := hCs α hα
  rw [hgm hα] at hl
  subst hl
  have hF := apply_mem_codomain hCf hα
  exact (hreal hα K hK _ hF).mp ((FSBook.loc_iff_realize M B.mem B.func
    (pair_mem (trans h2 hα) hc) hF hα).mp h K hK)

/-- The decomposition `c` is linked for the value of the name of the stage. -/
private def LinkRaw (T : Set ZFSet.{u}) (c H O p : ZFSet.{u}) : Prop :=
  ∃ a ∈ T, ∃ d ∈ T, ∃ f ∈ T, ∃ w ∈ T, ∃ F ∈ T, ∃ R ∈ T, p = ZFSet.pair a d ∧ d = ZFSet.pair f w ∧
    ZFSet.pair a F ∈ f ∧ ValueRaw R F H O ∧
    (∀ ξ ∈ O, ∃ n ∈ w, ZFSet.pair n ξ ∈ c) ∧
    ∀ n ∈ w, ∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair n ξ ∈ c → ZFSet.pair n η ∈ c →
      ∃ ζ ∈ O, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R

private theorem linkRaw_def : PureFormula (fun (T : Set ZFSet.{u}) ρ ↦
    LinkRaw T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have h1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ ξ ∈ ρ 8, ∃ n ∈ ρ 2, ZFSet.pair n ξ ∈ ρ 6) :=
    .ball 8 (.bex 3 (.pair_mem 0 1 8))
  have h2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ n ∈ ρ 2, ∀ ξ ∈ ρ 8, ∀ η ∈ ρ 8,
      ZFSet.pair n ξ ∈ ρ 6 → ZFSet.pair n η ∈ ρ 6 →
        ∃ ζ ∈ ρ 8, ZFSet.pair ζ ξ ∈ ρ 0 ∧ ZFSet.pair ζ η ∈ ρ 0) :=
    .ball 2 (.ball 9 (.ball 10 ((PureDelta0.pair_mem 2 1 9).imp ((PureDelta0.pair_mem 2 0 9).imp
      (.bex 11 ((PureDelta0.pair_mem 0 2 4).and (.pair_mem 0 1 4)))))))
  exact (((PureDelta0.isPair 5 4 9).toPureFormula.and ((PureDelta0.isPair 3 2 4).toPureFormula.and
    ((PureDelta0.pair_mem 5 1 3).toPureFormula.and ((valueRaw_def 0 1 7 8).and
      (h1.and h2).toPureFormula)))).ex.ex.ex.ex.ex.ex).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- The iterands are decomposed by the values of a sequence of names. -/
private theorem exists_linkNames (hB : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier)
      (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hβ)) K),
        ∃ c ∈ (M.extend _ hK).carrier, IsLinked (aleph1In M.carrier) (B.rel hβ K) c) :
    ∃ C ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) C ∧
      ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u}),
        IsGeneric (B.poset (B.index_lt hβ)) K → IsLinked (aleph1In M.carrier) (B.rel hβ K)
          (fsEvalRel M.carrier (apply C β) (genericSet (B.poset (B.index_lt hβ)) K)) := by
  have hO := aleph1In_mem (M := M.carrier)
  have hc := pair_mem B.mem (omega_mem (M := M.carrier))
  obtain ⟨C, hC, hCf, h⟩ := exists_names B linkRaw_def hc fun β hβ K hK ↦ by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hG : genericSet (B.poset (B.index_lt hβ)) K ∈ (M.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    obtain ⟨c, hcK, h1, h2⟩ := hB β hβ K hK
    have hO' := hs hO
    have hm {n ξ : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) (hξ : ξ ∈ aleph1In M.carrier) :
        ZFSet.pair n ξ ∈ c ∩ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ↔
          ZFSet.pair n ξ ∈ c := by
      rw [ZFSet.mem_inter, ZFSet.pair_mem_prod]
      exact and_iff_left ⟨omega_subset_aleph1In hn, hξ⟩
    refine ⟨c ∩ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      inter_mem hcK (prod_mem hO' hO'), fun _ h ↦ (ZFSet.mem_inter.mp h).2,
      β, hs (trans aleph2In_mem hβ), _, hs hc, B.f, hs B.mem, _, hs omega_mem, apply B.f β,
      hs (trans fsNicePreorders_mem (name_mem hβ)), B.rel hβ K,
      fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs (name_mem hβ) hG, rfl, rfl,
      pair_apply B.func hβ, (valueRaw_iff (name_mem hβ)).mpr rfl, fun ξ hξ ↦ ?_,
        fun n hn ξ hξ η hη h h' ↦ ?_⟩
    · obtain ⟨n, hn, h⟩ := h1 ξ hξ
      exact ⟨n, hn, (hm hn hξ).mpr h⟩
    · exact h2 n hn ξ hξ η hη ((hm hn hξ).mp h) ((hm hn hη).mp h')
  refine ⟨C, hC, hCf, fun β hβ K hK ↦ ?_⟩
  obtain ⟨a, -, d, -, f, -, w, -, F, -, R, -, h1, h2, h3, h4, h5⟩ := h β hβ K hK
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h1 : ZFSet.pair β _ = _)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc B.func) h3
  obtain rfl := (valueRaw_iff (name_mem hβ)).mp h4
  exact h5

/-! ### The order of the last stage on the conditions of all stages -/

/-- The order of the iteration of length `ω₂`. -/
private def Lt (B : Book M) (q p : ZFSet.{u}) : Prop :=
  ZFSet.pair q p ∈ fsIterLe M.carrier B.f (aleph2In M.carrier)

private theorem lt_iff (hδ : B.Index δ) (hq : q ∈ fsDomain M.carrier δ)
    (hp : p ∈ fsDomain M.carrier δ) : Lt B q p ↔ (B.poset hδ).Le q p :=
  fsIter_le_iff_of_mem B.index_top hδ (B.index_subset hδ) hq hp

private theorem Lt.trans (h : Lt B r q) (h' : Lt B q p) : Lt B r p :=
  (B.poset B.index_top).le_trans h h'

private theorem lt_refl (hδ : B.Index δ) (hp : p ∈ fsDomain M.carrier δ) : Lt B p p :=
  (B.poset B.index_top).le_refl p (domain_mono B.index_top hδ (B.index_subset hδ) hp)

private theorem lt_of_subset (hδ : B.Index δ) (hq : q ∈ fsDomain M.carrier δ)
    (hp : p ∈ fsDomain M.carrier δ) (h : p ⊆ q) : Lt B q p :=
  (lt_iff hδ hq hp).mpr (le_of_subset hδ hq hp h)

private theorem Lt.restrict (h : Lt B q p) (hβ : B.Index β) :
    Lt B (restrict q β) (restrict p β) := by
  have h1 := fsIter_le_restrict (book := B.f) B.index_top hβ (B.index_subset hβ) h
  have h2 := (B.poset hβ).le_subset h1
  obtain ⟨h3, h4⟩ := ZFSet.pair_mem_prod.mp h2
  exact (lt_iff hβ h3 h4).mpr h1

private theorem restrict_self (hβ : B.Index β) (hp : p ∈ fsDomain M.carrier β) :
    restrict p β = p := restrict_eq_self_of_mem_fsDomain (B.index_mem hβ) hp

/-- Add a last coordinate to a condition. -/
private theorem snoc (hβ : β ∈ aleph2In M.carrier) (hδ : B.Index δ) (hβδ : β ∈ δ)
    (hr : r ∈ fsDomain M.carrier β) (hη : η ∈ aleph1In M.carrier) :
    insert (ZFSet.pair β η) r ∈ fsDomain M.carrier δ ∧
      restrict (insert (ZFSet.pair β η) r) β = r ∧
      ∀ p ∈ fsDomain M.carrier δ, (∀ γ ∈ dom p, γ ∈ insert β β) → Lt B r (restrict p β) →
        (∀ ξ, ZFSet.pair β ξ ∈ p → B.Good β → FSNameMem (fsDomain M.carrier β)
          (fsIterLe M.carrier B.f β) (apply B.f β) r η ξ) → Lt B (insert (ZFSet.pair β η) r) p := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hsub : insert β β ⊆ δ := fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hβδ)
    (B.subset_of_mem hδ hβδ ·)
  have hsi : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hrs := ((mem_fsDomain (B.index_mem hil)).mp hr).2.1
  have hO := aleph1In_mem (M := M.carrier)
  -- the condition with the single coordinate
  have hone : ({ZFSet.pair β η} : ZFSet.{u}) ∈ fsDomain M.carrier (insert β β) := by
    refine (mem_fsDomain (B.index_mem hi)).mpr ⟨singleton_mem (pair_mem (B.index_mem hil)
      (TransitiveModel.trans hO hη)), fun z hz ↦ ?_, ⟨fun z hz ↦ ⟨β, η, ZFSet.mem_singleton.mp hz⟩,
        fun x y z h h' ↦ ?_⟩, ?_⟩
    · rw [ZFSet.mem_singleton.mp hz]
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hη⟩
    · exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).2.trans
        (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h')).2.symm
    · have : dom ({ZFSet.pair β η} : ZFSet.{u}) = {β} := by
        ext x
        simp only [mem_dom, ZFSet.mem_singleton, ZFSet.pair_inj]
        exact ⟨fun ⟨_, h, _⟩ ↦ h, fun h ↦ ⟨η, h, rfl⟩⟩
      rw [this, ← insert_empty_eq]
      exact isFiniteIn_insert (B.index_mem hil) (empty_mem _) isFiniteIn_empty
  have hun : r ∪ {ZFSet.pair β η} = insert (ZFSet.pair β η) r := by
    ext z
    simp only [ZFSet.mem_union, ZFSet.mem_singleton, ZFSet.mem_insert_iff, or_comm]
  have hw : insert (ZFSet.pair β η) r ∈ fsDomain M.carrier (insert β β) := by
    rw [← hun]
    refine union_mem_domain hi (domain_mono hi hil hsi hr) hone fun γ ξ ξ' h h' ↦ ?_
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h')
    exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hrs h)).1).elim
  refine ⟨domain_mono hδ hi hsub hw, ?_, fun p hp hd hrp hη' ↦ ?_⟩
  · ext z
    refine ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨hz, γ, hγ, ξ, rfl⟩ := mem_restrict.mp hz
      rcases ZFSet.mem_insert_iff.mp hz with h | h
      · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp h).1 ▸ hγ)).elim
      · exact h
    · obtain ⟨γ, hγ, ξ, -, rfl⟩ := ZFSet.mem_prod.mp (hrs hz)
      exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hz, γ, hγ, ξ, rfl⟩
  · have hpi : p ∈ fsDomain M.carrier (insert β β) :=
      (mem_fsDomain_iff_dom_subset (B.index_mem hi) (B.index_mem hδ) hsub).mpr
        ⟨hp, fun _ h ↦ hd _ h⟩
    have hpr := restrict_mem_domain hi hil hsi hpi
    by_cases hβp : β ∈ dom p
    · obtain ⟨h1, h2⟩ := dom_apply hi hpi hβp
      have hle := (lt_iff hil hr hpr).mp hrp
      exact (lt_iff hi hw hpi).mpr (fsIter_succ_amalgamate hβ hpi hpi hβp hβp hr hη hle hle
        fun hg ↦ ⟨hη' _ h2 hg, hη' _ h2 hg⟩).2.1
    · have hpe : restrict p β = p := by
        ext z
        refine ⟨fun h ↦ (mem_restrict.mp h).1, fun hz ↦ ?_⟩
        obtain ⟨γ, hγ, ξ, -, rfl⟩ := ZFSet.mem_prod.mp
          (((mem_fsDomain (B.index_mem hi)).mp hpi).2.1 hz)
        rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
        · exact (hβp (mem_dom.mpr ⟨ξ, hz⟩)).elim
        · exact mem_restrict.mpr ⟨hz, γ, hγ, ξ, rfl⟩
      rw [hpe] at hrp
      exact (lt_of_subset hi hw (domain_mono hi hil hsi hr)
        fun _ h ↦ ZFSet.mem_insert_of_mem _ h).trans hrp

/-! ### Determined conditions -/

/-- The condition `p` forces `ξ` into the section at `n` of the decomposition used at `β`. -/
private def Dec (B : Book M) (C β p n ξ : ZFSet.{u}) : Prop :=
  ∃ t ∈ apply (apply C β) (ZFSet.pair n ξ), t ∈ fsDomain M.carrier β ∧ Lt B p t

/-- The names in `C` give decompositions of the iterands into linked sets. -/
private def Names (B : Book M) (C : ZFSet.{u}) : Prop :=
  ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u}),
    IsGeneric (B.poset (B.index_lt hβ)) K → IsLinked (aleph1In M.carrier) (B.rel hβ K)
      (fsEvalRel M.carrier (apply C β) (genericSet (B.poset (B.index_lt hβ)) K))

private theorem Dec.mono (h : Dec B C β p n ξ) (hq : Lt B q p) : Dec B C β q n ξ :=
  let ⟨t, h1, h2, h3⟩ := h; ⟨t, h1, h2, hq.trans h3⟩

private theorem Dec.restrict (h : Dec B C γ p n ξ) (hβ : B.Index β) (hγ : γ ∈ β) :
    Dec B C γ (restrict p β) n ξ := by
  obtain ⟨t, h1, h2, h3⟩ := h
  refine ⟨t, h1, h2, ?_⟩
  have h4 := h3.restrict hβ
  rwa [restrict_self hβ (domain_mono hβ (B.index_of_mem hβ hγ) (B.subset_of_mem hβ hγ) h2)] at h4

/-- Each condition can be extended so that it decides a linked set containing `ξ`. -/
private theorem Names.exists_dec (hC : Names B C) (hβ : β ∈ aleph2In M.carrier)
    (hp : p ∈ fsDomain M.carrier β) (hξ : ξ ∈ aleph1In M.carrier) :
    ∃ q ∈ fsDomain M.carrier β, Lt B q p ∧ ∃ n ∈ ZFSet.omega.{u}, Dec B C β q n ξ := by
  have hil := B.index_lt hβ
  obtain ⟨K, hK, hpK⟩ := exists_generic M (B.poset hil) hp
  obtain ⟨n, hn, h⟩ := (hC β hβ K hK).1 ξ hξ
  obtain ⟨-, -, t, ht, htK⟩ := mem_fsEvalRel.mp h
  have htK := (mem_genericSet hK.subset).mp htK
  obtain ⟨q, hq, hqp, hqt⟩ := hK.directed hpK htK
  have hqd := hK.subset hq
  have htd := hK.subset htK
  exact ⟨q, hqd, (lt_iff hil hqd hp).mpr hqp, n, hn, t, ht, htd, (lt_iff hil hqd htd).mpr hqt⟩

/-- Members of the same linked set have a common extension, after an extension of the condition. -/
private theorem Names.exists_common (hC : Names B C) (hβ : β ∈ aleph2In M.carrier)
    (hr : r ∈ fsDomain M.carrier β) (hn : n ∈ ZFSet.omega.{u}) (hξ : ξ ∈ aleph1In M.carrier)
    (hη : η ∈ aleph1In M.carrier) (h : Dec B C β r n ξ) (h' : Dec B C β r n η) :
    ∃ q ∈ fsDomain M.carrier β, Lt B q r ∧ ∃ ζ ∈ aleph1In M.carrier,
      FSNameMem (fsDomain M.carrier β) (fsIterLe M.carrier B.f β) (apply B.f β) q ζ ξ ∧
      FSNameMem (fsDomain M.carrier β) (fsIterLe M.carrier B.f β) (apply B.f β) q ζ η := by
  have hil := B.index_lt hβ
  let P := B.poset hil
  obtain ⟨K, hK, hrK⟩ := exists_generic M P hr
  have hin {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (h : Dec B C β r n ξ) :
      ZFSet.pair n ξ ∈ fsEvalRel M.carrier (apply C β) (genericSet P K) := by
    obtain ⟨t, ht, htd, hrt⟩ := h
    exact mem_fsEvalRel.mpr ⟨omega_subset_aleph1In hn, hξ, t, ht, (mem_genericSet hK.subset).mpr
      (hK.upward hrK htd ((lt_iff hil hr htd).mp hrt))⟩
  obtain ⟨ζ, hζ, h1, h2⟩ := (hC β hβ K hK).2 n hn ξ hξ η hη (hin hξ h) (hin hη h')
  obtain ⟨-, -, t, ht, htK⟩ := mem_fsEvalRel.mp h1
  obtain ⟨-, -, t', ht', htK'⟩ := mem_fsEvalRel.mp h2
  have htK := (mem_genericSet hK.subset).mp htK
  have htK' := (mem_genericSet hK.subset).mp htK'
  obtain ⟨q₁, hq₁, h3, h4⟩ := hK.directed htK htK'
  obtain ⟨q, hq, h5, h6⟩ := hK.directed hq₁ hrK
  have hqd := hK.subset hq
  exact ⟨q, hqd, (lt_iff hil hqd hr).mpr h6, ζ, hζ,
    fun v hv hvq ↦ ⟨v, hv, P.le_refl v hv, t, ht, hK.subset htK,
      P.le_trans hvq (P.le_trans h5 h3)⟩,
    fun v hv hvq ↦ ⟨v, hv, P.le_refl v hv, t', ht', hK.subset htK',
      P.le_trans hvq (P.le_trans h5 h4)⟩⟩

/-- A finite nonempty set of elements of an ordinal has a largest element. -/
private theorem exists_last {S : Set ZFSet.{u}} (hS : S.Finite) (hne : S.Nonempty)
    (ho : ZFSet.IsOrdinal δ) (h : ∀ x ∈ S, x ∈ δ) : ∃ m ∈ S, ∀ x ∈ S, x ∈ insert m m := by
  obtain ⟨m, hm, hmax⟩ := Set.exists_max_image S ZFSet.rank hS hne
  refine ⟨m, hm, fun x hx ↦ ZFSet.mem_insert_iff.mpr ?_⟩
  rcases (ho.mem (h x hx)).mem_trichotomous (ho.mem (h m hm)) with h1 | h1 | h1
  · exact .inr h1
  · exact .inl h1
  · exact (not_lt.mpr (hmax x hx) (ZFSet.rank_lt_of_mem h1)).elim

private theorem subset_of_mem_of_notMem (hζ : B.Index ζ) (hβ : B.Index β) (h : β ∉ ζ) : ζ ⊆ β := by
  rcases (B.index_ordinal hζ).mem_trichotomous (B.index_ordinal hβ) with h1 | h1 | h1
  · exact B.subset_of_mem hβ h1
  · exact h1 ▸ fun _ h ↦ h
  · exact (h h1).elim

/-- A condition whose coordinates belong to `ζ` is a condition of the stage `ζ`. -/
private theorem mem_domain_of_dom (hδ : B.Index δ) (hζ : B.Index ζ) (hs : ζ ⊆ δ)
    (hp : p ∈ fsDomain M.carrier δ) (h : ∀ β ∈ dom p, β ∈ ζ) : p ∈ fsDomain M.carrier ζ :=
  (mem_fsDomain_iff_dom_subset (B.index_mem hζ) (B.index_mem hδ) hs).mpr ⟨hp, fun _ h' ↦ h _ h'⟩

/-- Determined conditions are dense. -/
private theorem Names.exists_determined (hC : Names B C) (hζ : B.Index ζ) (hδ : B.Index δ)
    (hs : ζ ⊆ δ) (hp : p ∈ fsDomain M.carrier δ) : ∃ q ∈ fsDomain M.carrier δ, Lt B q p ∧
      ∀ β, β ∉ ζ → ∀ ξ, ZFSet.pair β ξ ∈ q → ∃ n ∈ ZFSet.omega.{u}, Dec B C β q n ξ := by
  induction δ using ZFSet.inductionOn generalizing p with
  | _ δ ih =>
  by_cases hne : {β | β ∈ dom p ∧ β ∉ ζ}.Nonempty
  · obtain ⟨β, ⟨hβp, hβζ⟩, hmax⟩ := exists_last ((dom_finite hδ hp).subset (Set.sep_subset _ _)) hne
      (B.index_ordinal hδ) fun x hx ↦ dom_subset hδ hp hx.1
    have hβδ := dom_subset hδ hp hβp
    have hβ := B.index_subset hδ hβδ
    have hil := B.index_lt hβ
    have hsβ := B.subset_of_mem hδ hβδ
    have hζβ := subset_of_mem_of_notMem hζ hil hβζ
    obtain ⟨hξ, hξp⟩ := dom_apply hδ hp hβp
    have hpβ := restrict_mem_domain hδ hil hsβ hp
    obtain ⟨q, hq, hqp, n, hn, hqn⟩ := hC.exists_dec hβ hpβ hξ
    obtain ⟨r, hr, hrq, hrd⟩ := ih β hβδ hil hζβ hq
    obtain ⟨h1, -, h3⟩ := snoc hβ hδ hβδ hr hξ
    have hlt := lt_of_subset hδ h1 (domain_mono hδ hil hsβ hr)
      fun _ h ↦ ZFSet.mem_insert_of_mem (ZFSet.pair β (apply p β)) h
    refine ⟨_, h1, h3 p hp (fun γ hγ ↦ ?_) (hrq.trans hqp) fun ξ hξ' hg ↦ ?_, fun γ hγ ξ hξ' ↦ ?_⟩
    · by_cases hγζ : γ ∈ ζ
      · exact ZFSet.mem_insert_of_mem _ (hζβ hγζ)
      · exact hmax γ ⟨hγ, hγζ⟩
    · obtain rfl := apply_eq hδ hp hξ'
      exact nameMem_refl hβ hg hr hξ
    · rcases ZFSet.mem_insert_iff.mp hξ' with h | h
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
        exact ⟨n, hn, hqn.mono (hlt.trans hrq)⟩
      · obtain ⟨n, hn, h⟩ := hrd γ hγ ξ h
        exact ⟨n, hn, h.mono hlt⟩
  · refine ⟨p, hp, lt_refl hδ hp, fun β hβ ξ h ↦ (hne ⟨β, mem_dom.mpr ⟨ξ, h⟩, hβ⟩).elim⟩

/-- Two conditions with the same decisions at common coordinates from `ζ` on are compatible, and
the common extension can be chosen with a restriction to `ζ` below a given one. -/
private theorem Names.exists_amalgam (hC : Names B C) (hζ : B.Index ζ) (hδ : B.Index δ)
    (hs : ζ ⊆ δ) (hp : p ∈ fsDomain M.carrier δ) (hq : q ∈ fsDomain M.carrier δ)
    (h : ∀ β, β ∉ ζ → ∀ ξ η, ZFSet.pair β ξ ∈ p → ZFSet.pair β η ∈ q →
      ∃ n ∈ ZFSet.omega.{u}, Dec B C β p n ξ ∧ Dec B C β q n η)
    (hsd : s ∈ fsDomain M.carrier ζ) (hsp : Lt B s (restrict p ζ)) (hsq : Lt B s (restrict q ζ)) :
    ∃ r ∈ fsDomain M.carrier δ, Lt B r p ∧ Lt B r q ∧ Lt B (restrict r ζ) s := by
  induction δ using ZFSet.inductionOn generalizing p q with
  | _ δ ih =>
  by_cases hne : {β | (β ∈ dom p ∨ β ∈ dom q) ∧ β ∉ ζ}.Nonempty
  · have hd {x : ZFSet.{u}} (hx : x ∈ dom p ∨ x ∈ dom q) : x ∈ δ :=
      hx.elim (dom_subset hδ hp ·) (dom_subset hδ hq ·)
    obtain ⟨β, ⟨hβp, hβζ⟩, hmax⟩ := exists_last (((dom_finite hδ hp).union
      (dom_finite hδ hq)).subset (Set.sep_subset _ _)) hne (B.index_ordinal hδ) fun x hx ↦ hd hx.1
    have hβδ := hd hβp
    have hβ := B.index_subset hδ hβδ
    have hil := B.index_lt hβ
    have hsβ := B.subset_of_mem hδ hβδ
    have hζβ := subset_of_mem_of_notMem hζ hil hβζ
    have hpβ := restrict_mem_domain hδ hil hsβ hp
    have hqβ := restrict_mem_domain hδ hil hsβ hq
    obtain ⟨r, hr, hrp, hrq, hrs⟩ := ih β hβδ hil hζβ hpβ hqβ (fun γ hγ ξ η h1 h2 ↦ by
      obtain ⟨h1, γ', hγ', _, he⟩ := mem_restrict.mp h1
      obtain rfl := (ZFSet.pair_inj.mp he).1
      obtain ⟨n, hn, h3, h4⟩ := h _ hγ ξ η h1 (mem_restrict.mp h2).1
      exact ⟨n, hn, h3.restrict hil hγ', h4.restrict hil hγ'⟩)
        (by rwa [restrict_restrict hζβ]) (by rwa [restrict_restrict hζβ])
    -- the last coordinate
    obtain ⟨w, hw, hwr, ξ, hξ, h1, h2⟩ : ∃ w ∈ fsDomain M.carrier β, Lt B w r ∧
        ∃ ζ ∈ aleph1In M.carrier,
          (∀ ξ, ZFSet.pair β ξ ∈ p → B.Good β → FSNameMem (fsDomain M.carrier β)
            (fsIterLe M.carrier B.f β) (apply B.f β) w ζ ξ) ∧
          ∀ ξ, ZFSet.pair β ξ ∈ q → B.Good β → FSNameMem (fsDomain M.carrier β)
            (fsIterLe M.carrier B.f β) (apply B.f β) w ζ ξ := by
      by_cases h1 : β ∈ dom p <;> by_cases h2 : β ∈ dom q
      · obtain ⟨h3, h4⟩ := dom_apply hδ hp h1
        obtain ⟨h5, h6⟩ := dom_apply hδ hq h2
        obtain ⟨n, hn, h7, h8⟩ := h β hβζ _ _ h4 h6
        have hle {p : ZFSet.{u}} (hp : p ∈ fsDomain M.carrier δ) (hrp : Lt B r (restrict p β))
            {n ξ : ZFSet.{u}} (h : Dec B C β p n ξ) : Dec B C β r n ξ := by
          obtain ⟨t, h1, h2, h3⟩ := h
          have h4 := h3.restrict hil
          rw [restrict_self hil h2] at h4
          exact ⟨t, h1, h2, hrp.trans h4⟩
        obtain ⟨w, hw, hwr, ζ, hζ, h9, h10⟩ := hC.exists_common hβ hr hn h3 h5 (hle hp hrp h7)
          (hle hq hrq h8)
        refine ⟨w, hw, hwr, ζ, hζ, fun ξ hξ _ ↦ ?_, fun ξ hξ _ ↦ ?_⟩
        · exact apply_eq hδ hp hξ ▸ h9
        · exact apply_eq hδ hq hξ ▸ h10
      · obtain ⟨h3, h4⟩ := dom_apply hδ hp h1
        exact ⟨r, hr, lt_refl hil hr, _, h3, fun ξ hξ hg ↦ apply_eq hδ hp hξ ▸
          nameMem_refl hβ hg hr h3, fun ξ hξ _ ↦ (h2 (mem_dom.mpr ⟨ξ, hξ⟩)).elim⟩
      · obtain ⟨h3, h4⟩ := dom_apply hδ hq h2
        exact ⟨r, hr, lt_refl hil hr, _, h3, fun ξ hξ _ ↦ (h1 (mem_dom.mpr ⟨ξ, hξ⟩)).elim,
          fun ξ hξ hg ↦ apply_eq hδ hq hξ ▸ nameMem_refl hβ hg hr h3⟩
      · exact (hβp.elim h1 h2).elim
    obtain ⟨h3, h4, h5⟩ := snoc hβ hδ hβδ hw hξ
    have hm {γ : ZFSet.{u}} (hγ : γ ∈ dom p ∨ γ ∈ dom q) : γ ∈ insert β β := by
      by_cases hγζ : γ ∈ ζ
      · exact ZFSet.mem_insert_of_mem _ (hζβ hγζ)
      · exact hmax γ ⟨hγ, hγζ⟩
    refine ⟨_, h3, h5 p hp (fun γ hγ ↦ hm (.inl hγ)) (hwr.trans hrp) h1,
      h5 q hq (fun γ hγ ↦ hm (.inr hγ)) (hwr.trans hrq) h2, ?_⟩
    rw [← restrict_restrict hζβ, h4]
    exact (hwr.restrict hζ).trans hrs
  · have hz {p : ZFSet.{u}} (hp : p ∈ fsDomain M.carrier δ) (h : ∀ β ∈ dom p, β ∈ ζ) :
        restrict p ζ = p := restrict_self hζ (mem_domain_of_dom hδ hζ hs hp h)
    rw [hz hp fun β hβ ↦ by_contra fun h ↦ hne ⟨β, .inl hβ, h⟩] at hsp
    rw [hz hq fun β hβ ↦ by_contra fun h ↦ hne ⟨β, .inr hβ, h⟩] at hsq
    exact ⟨s, domain_mono hδ hζ hs hsd, hsp, hsq, (restrict_self hζ hsd).symm ▸ lt_refl hζ hsd⟩

/-! ### Codes of determined conditions -/

/-- An almost disjoint family has at each index a number which avoids finitely many others. -/
private theorem exists_avoid {x i A : ZFSet.{u}} (h : Avoid.Codes M.carrier x i A)
    (hξ : ξ ∈ aleph1In M.carrier) {Z : Set ZFSet.{u}} (hZ : Z.Finite)
    (hZO : ∀ η ∈ Z, η ∈ aleph1In M.carrier) (hξZ : ξ ∉ Z) :
    ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair ξ k ∈ A ∧ ∀ η ∈ Z, ZFSet.pair η k ∉ A := by
  by_contra hno
  push Not at hno
  have key : ¬ Often fun k ↦ ZFSet.pair ξ k ∈ A ∧ ∃ η ∈ Z, ZFSet.pair η k ∈ A := by
    clear hno
    induction Z, hZ using Set.Finite.induction_on with
    | empty =>
      intro ho
      obtain ⟨k, _, _, _, η, hη, _⟩ := ho _ ZFSet.omega_zero
      exact hη
    | @insert η Z _ _ ih =>
      intro ho
      have : Often fun k ↦ (ZFSet.pair ξ k ∈ A ∧ ZFSet.pair η k ∈ A) ∨
          (ZFSet.pair ξ k ∈ A ∧ ∃ η ∈ Z, ZFSet.pair η k ∈ A) := ho.mono fun k _ ⟨h1, ζ, h2, h3⟩ ↦ by
        rcases h2 with rfl | h2
        exacts [.inl ⟨h1, h3⟩, .inr ⟨h1, ζ, h2, h3⟩]
      rcases Avoid.often_or this with h1 | h1
      · exact h.almost_disjoint hξ (hZO η (.inl rfl)) (fun he ↦ hξZ (.inl he)) h1
      · exact ih (fun ζ hζ ↦ hZO ζ (.inr hζ)) (fun h ↦ hξZ (.inr h)) h1
  exact key ((h.often hξ).mono fun k hk h1 ↦ ⟨h1, hno k hk h1⟩)

/-- The number `n` is the only one which the code `T` gives for the index `η`. -/
private def Reads (A T η n : ZFSet.{u}) : Prop :=
  (∃ k ∈ ZFSet.omega.{u}, ZFSet.pair η k ∈ A ∧ ZFSet.pair k n ∈ T) ∧
    ∀ k ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u}, ZFSet.pair η k ∈ A → ZFSet.pair k m ∈ T → m = n

/-- The condition `p` is determined at all coordinates outside `ζ`, with the indices given by the
code `T`. -/
private def Coded (B : Book M) (C ζ α i A T p : ZFSet.{u}) : Prop :=
  ∀ β ∈ α, β ∉ ζ → ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair β ξ ∈ p →
    ∃ η ∈ aleph1In M.carrier, ZFSet.pair β η ∈ i ∧
      ∃ n ∈ ZFSet.omega.{u}, Reads A T η n ∧ Dec B C β p n ξ

private theorem definable_coded {i A : ZFSet.{u}} (hC : C ∈ M.carrier)
    (hCf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) C) (hζ : ζ ∈ M.carrier)
    (hα : B.Index α) (hi : i ∈ M.carrier) (hA : A ∈ M.carrier) :
    Definable2 M.carrier (Coded B C ζ α i A) := by
  have hO := aleph1In_mem (M := M.carrier)
  have hw := omega_mem (M := M.carrier)
  have hαM := B.index_mem hα
  have hD := fsDomain_mem (M := M.carrier) hαM
  have hl : fsIterLe M.carrier B.f (aleph2In M.carrier) ∈ M.carrier := (B.poset B.index_top).le_mem
  have hN := fsNicePreorders_mem (M := M.carrier)
  have hD2 := fsDomain_mem (M := M.carrier) aleph2In_mem
  have hc := cntSubsetsIn_mem hD2
  have h : Definable2 M.carrier fun T p ↦ ∀ β ∈ α, β ∉ ζ → ∀ ξ ∈ aleph1In M.carrier,
      ZFSet.pair β ξ ∈ p → ∃ η ∈ aleph1In M.carrier, ZFSet.pair β η ∈ i ∧
        ∃ n ∈ ZFSet.omega.{u}, ((∃ k ∈ ZFSet.omega.{u}, ZFSet.pair η k ∈ A ∧ ZFSet.pair k n ∈ T) ∧
          ∀ k ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u}, ZFSet.pair η k ∈ A →
            ZFSet.pair k m ∈ T → m = n) ∧
          ∃ t ∈ fsDomain M.carrier α, (∃ F ∈ fsNicePreorders M.carrier, ZFSet.pair β F ∈ C ∧
            ∃ a ∈ cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)),
              ZFSet.pair (ZFSet.pair n ξ) a ∈ F ∧ t ∈ a) ∧
            (∀ γ ∈ α, ∀ θ ∈ aleph1In M.carrier, ZFSet.pair γ θ ∈ t → γ ∈ β) ∧
              ZFSet.pair p t ∈ fsIterLe M.carrier B.f (aleph2In M.carrier) := by
    tvdef
  refine DefinablePred.of_iff h fun ρ _ ↦ forall₂_congr fun β hβ ↦ forall_congr' fun _ ↦
    forall₂_congr fun ξ hξ ↦ forall_congr' fun _ ↦ exists_congr fun η ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ exists_congr fun n ↦ and_congr_right fun hn ↦
        and_congr_right fun _ ↦ exists_congr fun t ↦ ?_
  have hβ' := B.index_of_mem hα hβ
  have hd := mem_fsDomain_iff_dom_subset (p := t) (B.index_mem hβ') hαM (B.subset_of_mem hα hβ)
  have hβ2 := B.index_subset hα hβ
  have hF := ((mem_funsIn (prod_mem hO hO) hc).mp (apply_mem_codomain hCf hβ2)).2
  have hnξ := ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In (M := M.carrier) hn, hξ⟩
  constructor
  · rintro ⟨h1, ⟨F, -, h2, a, -, h3, h4⟩, h5, h6⟩
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hCf) h2
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hF) h3
    exact ⟨h4, hd.mpr ⟨h1, fun γ h ↦ h5 γ (dom_subset hα h1 h) _ (dom_apply hα h1 h).1
      (dom_apply hα h1 h).2⟩, h6⟩
  · rintro ⟨h1, h2, h3⟩
    exact ⟨(hd.mp h2).1, ⟨_, apply_mem_codomain hCf hβ2, pair_apply hCf hβ2, _,
      apply_mem_codomain hF hnξ, pair_apply hF hnξ, h1⟩,
        fun γ _ θ _ h ↦ (hd.mp h2).2 (mem_dom.mpr ⟨θ, h⟩), h3⟩

/-- A determined condition has a code. -/
private theorem exists_coded {x i j A : ZFSet.{u}} (h : Avoid.Codes M.carrier x j A)
    (hδ : B.Index α) (hif : ZFSet.IsFunc α (aleph1In M.carrier) i)
    (hii : ∀ β γ η, ZFSet.pair β η ∈ i → ZFSet.pair γ η ∈ i → β = γ)
    (hp : p ∈ fsDomain M.carrier α)
    (hd : ∀ β, β ∉ ζ → ∀ ξ, ZFSet.pair β ξ ∈ p → ∃ n ∈ ZFSet.omega.{u}, Dec B C β p n ξ) :
    ∃ T ∈ b3FinSubsetsIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega),
      Coded B C ζ α i A T p := by
  let S : Set ZFSet.{u} := {β | β ∈ dom p ∧ β ∉ ζ}
  have hS : S.Finite := (dom_finite hδ hp).subset (Set.sep_subset _ _)
  have hSα {β : ZFSet.{u}} (hβ : β ∈ S) : β ∈ α := dom_subset hδ hp hβ.1
  have hiO {β : ZFSet.{u}} (hβ : β ∈ S) : apply i β ∈ aleph1In M.carrier :=
    apply_mem_codomain hif (hSα hβ)
  have hk (β : ZFSet.{u}) (hβ : β ∈ S) : ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (apply i β) k ∈ A ∧
      ∀ γ ∈ S, γ ≠ β → ZFSet.pair (apply i γ) k ∉ A := by
    obtain ⟨k, hk, h1, h2⟩ := exists_avoid h (hiO hβ)
      ((hS.subset (Set.sdiff_subset (t := {β}))).image (apply i)) (by
        rintro _ ⟨γ, hγ, rfl⟩
        exact hiO hγ.1) (by
        rintro ⟨γ, hγ, he⟩
        exact hγ.2 (hii _ _ _ (pair_apply hif (hSα hγ.1)) (he ▸ pair_apply hif (hSα hβ))))
    exact ⟨k, hk, h1, fun γ hγ hne ↦ h2 _ ⟨γ, ⟨hγ, hne⟩, rfl⟩⟩
  have hn (β : ZFSet.{u}) (hβ : β ∈ S) : ∃ n ∈ ZFSet.omega.{u}, Dec B C β p n (apply p β) :=
    hd β hβ.2 _ (dom_apply hδ hp hβ.1).2
  choose! k hk hk1 hk2 using hk
  choose! n hn hnd using hn
  have hw := omega_mem (M := M.carrier)
  obtain ⟨T, hT, hTm⟩ := exists_fin (M := M.carrier) (prod_mem hw hw)
    (hS.image fun β ↦ ZFSet.pair (k β) (n β)) (by
      rintro _ ⟨β, hβ, rfl⟩
      exact ZFSet.pair_mem_prod.mpr ⟨hk β hβ, hn β hβ⟩)
  refine ⟨T, hT, fun β hβ hβζ ξ hξ hβξ ↦ ?_⟩
  have hβS : β ∈ S := ⟨mem_dom.mpr ⟨ξ, hβξ⟩, hβζ⟩
  refine ⟨_, hiO hβS, pair_apply hif hβ, n β, hn β hβS, ⟨⟨k β, hk β hβS, hk1 β hβS,
    (hTm _).mpr ⟨β, hβS, rfl⟩⟩, fun l _ m _ h1 h2 ↦ ?_⟩, apply_eq hδ hp hβξ ▸ hnd β hβS⟩
  obtain ⟨γ, hγ, he⟩ := (hTm _).mp h2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  by_cases hγβ : γ = β
  · rw [hγβ]
  · by_contra
    exact hk2 γ hγ β hβS (Ne.symm hγβ) h1

/-- Conditions with the same code have the same decisions at the common coordinates. -/
private theorem Coded.common {i A T : ZFSet.{u}} (hδ : B.Index α)
    (hif : ZFSet.IsFunc α (aleph1In M.carrier) i)
    (hp : p ∈ fsDomain M.carrier α) (hq : q ∈ fsDomain M.carrier α)
    (h : Coded B C ζ α i A T p) (h' : Coded B C ζ α i A T q) (hβ : β ∉ ζ)
    (h1 : ZFSet.pair β ξ ∈ p) (h2 : ZFSet.pair β η ∈ q) :
    ∃ n ∈ ZFSet.omega.{u}, Dec B C β p n ξ ∧ Dec B C β q n η := by
  have hd {p ξ : ZFSet.{u}} (hp : p ∈ fsDomain M.carrier α) (h : ZFSet.pair β ξ ∈ p) :=
    ZFSet.pair_mem_prod.mp (((mem_fsDomain (B.index_mem hδ)).mp hp).2.1 h)
  obtain ⟨θ, -, h3, n, hn, h4, h5⟩ := h β (hd hp h1).1 hβ ξ (hd hp h1).2 h1
  obtain ⟨θ', -, h3', m, hm, h4', h5'⟩ := h' β (hd hq h2).1 hβ η (hd hq h2).2 h2
  obtain rfl : θ = θ' := (isFunction_of_isFunc hif).2 _ _ _ h3 h3'
  obtain ⟨k, hk, h6, h7⟩ := h4.1
  obtain rfl := h4'.2 k hk n hn h6 h7
  exact ⟨n, hn, h5, h5'⟩

/-- One relation in the ground model gives the decompositions of all tails up to `α`. -/
private theorem exists_codeSet (hB : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier)
      (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hβ)) K),
        ∃ c ∈ (M.extend _ hK).carrier, IsLinked (aleph1In M.carrier) (B.rel hβ K) c)
    (hα : α ∈ aleph2In M.carrier) (hζ : B.Index ζ) (hs : ζ ⊆ α) : ∃ D ∈ M.carrier,
      (∀ p ∈ fsDomain M.carrier α, ∃ q ∈ fsDomain M.carrier α, (B.poset (B.index_lt hα)).Le q p ∧
        ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n q ∈ D) ∧
      ∀ n ∈ ZFSet.omega.{u}, ∀ p ∈ fsDomain M.carrier α, ∀ q ∈ fsDomain M.carrier α,
        ZFSet.pair n p ∈ D → ZFSet.pair n q ∈ D → ∀ s ∈ fsDomain M.carrier ζ,
          (B.poset hζ).Le s (restrict p ζ) → (B.poset hζ).Le s (restrict q ζ) →
            ∃ r ∈ fsDomain M.carrier α, (B.poset (B.index_lt hα)).Le r p ∧
              (B.poset (B.index_lt hα)).Le r q ∧ (B.poset hζ).Le (restrict r ζ) s := by
  obtain ⟨C, hC, hCf, hN⟩ := exists_linkNames hB
  have hN : Names B C := hN
  have hα' := B.index_lt hα
  obtain ⟨i, hi, hif, hii⟩ := exists_stage_injection hα
  obtain ⟨x, j, A, hA⟩ := Avoid.exists_codes (N := M.carrier)
  have hw := omega_mem (M := M.carrier)
  have hww := prod_mem hw hw
  have hFM := b3FinSubsetsIn_mem hww
  obtain ⟨e, he, hef⟩ : IsCountableIn M.carrier
      (b3FinSubsetsIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega)) :=
    b3_hasInjectionIn_finSubsetsIn hww hw (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega)
  have hcd := definable_coded (B := B) hC hCf (B.index_mem hζ) hα' hi hA.B_mem
  have hdom := fsDomain_mem (M := M.carrier) (B.index_mem hα')
  refine ⟨ZFSet.pairSep (fun n p ↦
    ∃ T ∈ b3FinSubsetsIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega),
      ZFSet.pair T n ∈ e ∧ Coded B C ζ α i A T p) ZFSet.omega (fsDomain M.carrier α),
    pairSep_mem (by tvdef [hcd]) hw hdom, fun p hp ↦ ?_, fun n hn p hp q hq h1 h2 s hsd h3 h4 ↦ ?_⟩
  · obtain ⟨q, hq, hqp, hd⟩ := hN.exists_determined hζ hα' hs hp
    obtain ⟨T, hT, h⟩ := exists_coded hA hα' hif hii hq hd
    exact ⟨q, hq, (lt_iff hα' hq hp).mp hqp, _, apply_mem_codomain hef.1 hT,
      pair_mem_pairSep.mpr ⟨apply_mem_codomain hef.1 hT, hq, T, hT, pair_apply hef.1 hT, h⟩⟩
  · obtain ⟨-, -, T, hT, h5, h6⟩ := pair_mem_pairSep.mp h1
    obtain ⟨-, -, T', hT', h5', h6'⟩ := pair_mem_pairSep.mp h2
    obtain rfl : T = T' := hef.2 T hT T' hT' n hn h5 h5'
    have hr {p : ZFSet.{u}} (hp : p ∈ fsDomain M.carrier α) := restrict_mem_domain hα' hζ hs hp
    obtain ⟨r, hr', h7, h8, h9⟩ := hN.exists_amalgam hζ hα' hs hp hq (fun β hβ ξ η h h' ↦
      h6.common hα' hif hp hq h6' hβ h h') hsd ((lt_iff hζ hsd (hr hp)).mpr h3)
        ((lt_iff hζ hsd (hr hq)).mpr h4)
    exact ⟨r, hr', (lt_iff hα' hr' hp).mp h7, (lt_iff hα' hr' hq).mp h8,
      (lt_iff hζ (hr hr') hsd).mp h9⟩

/-! ### The theorem -/

/-- A property of conditions of the stage `α` which is dense, in terms of the restrictions to `ζ`,
below a member of the generic filter holds for a condition whose restriction to `ζ` belongs to the
filter. -/
private theorem exists_mem_quot (hG : IsGeneric (B.poset B.index_top) G) (hζ : B.Index ζ)
    (hα : B.Index α) (hs : ζ ⊆ α) {Q : ZFSet.{u} → Prop} (hQ : Definable1 M.carrier Q)
    (hsG : s ∈ B.res G ζ) (h : ∀ t ∈ fsDomain M.carrier ζ, (B.poset hζ).Le t s →
      ∃ r ∈ fsDomain M.carrier α, Q r ∧ (B.poset hζ).Le (restrict r ζ) t) :
    ∃ r ∈ quot G hζ α, Q r := by
  have hO := aleph1In_mem (M := M.carrier)
  have hd := fsDomain_mem (M := M.carrier) (B.index_mem hα)
  have hζM := B.index_mem hζ
  obtain ⟨t, htG, ⟨r, hr, hQr, h1, h2⟩, -⟩ := (res_gen hG hζ).meets_definable_denseBelow hsG
    (Q := fun t ↦ ∃ r ∈ fsDomain M.carrier α, Q r ∧ t ⊆ r ∧ ∀ β ∈ ζ, ∀ ξ ∈ aleph1In M.carrier,
      ZFSet.pair β ξ ∈ r → ZFSet.pair β ξ ∈ t) (by tvdef [hQ]) fun t ht hts ↦ by
        obtain ⟨r, hr, hQr, hrt⟩ := h t ht hts
        exact ⟨restrict r ζ, restrict_mem_domain hα hζ hs hr, hrt, r, hr, hQr,
          fun z hz ↦ (mem_restrict.mp hz).1, fun β hβ ξ _ h ↦ mem_restrict.mpr ⟨h, β, hβ, ξ, rfl⟩⟩
  exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, t, (mem_gs hG hζ).mpr htG, h1, h2⟩, hQr⟩

/-- Let the iterands of a finite support iteration be `σ`-linked, and let `ζ ≤ α < ω₂`. Then the
conditions of the stage `α` whose restrictions to `ζ` belong to the generic filter form a
`σ`-linked preorder in the extension by the stage `ζ`. -/
theorem exists_isLinked_quot (hB : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier)
      (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hβ)) K),
        ∃ c ∈ (M.extend _ hK).carrier, IsLinked (aleph1In M.carrier) (B.rel hβ K) c)
    (hG : IsGeneric (B.poset B.index_top) G) (hζ : B.Index ζ) (hα : α ∈ aleph2In M.carrier)
    (hs : ζ ⊆ α) : ∃ c ∈ St hG hζ, IsLinked (quot G hζ α) (fsIterLe M.carrier B.f α) c := by
  have hα' := B.index_lt hα
  obtain ⟨D, hD, h1, h2⟩ := exists_codeSet hB hα hζ hs
  have hq := quot_mem hG hζ hα'
  have hleM : fsIterLe M.carrier B.f α ∈ M.carrier := (B.poset hα').le_mem
  have hN := ground_subset hG hζ
  have hle := hN hleM
  have hD' := hN hD
  have hw := omega_mem (M := M.carrier)
  have hm {p : ZFSet.{u}} := mem_quot (p := p) hG hζ hα' hs
  have hr {p : ZFSet.{u}} (hp : p ∈ quot G hζ α) : restrict p ζ ∈ B.res G ζ :=
    ⟨(hm.mp hp).2, restrict_mem_domain hα' hζ hs (hm.mp hp).1⟩
  refine ⟨ZFSet.pairSep (fun n p ↦ ∃ q ∈ quot G hζ α,
    ZFSet.pair q p ∈ fsIterLe M.carrier B.f α ∧ ZFSet.pair n q ∈ D) ZFSet.omega (quot G hζ α),
    pairSep_mem (by tvdef) omega_mem hq, fun p hp ↦ ?_, fun n hn p hp q hq' h3 h4 ↦ ?_⟩
  · have hpd := (hm.mp hp).1
    have hpM := trans (fsDomain_mem (B.index_mem hα')) hpd
    obtain ⟨q, hqQ, hqp, n, hn, h⟩ := exists_mem_quot hG hζ hα' hs
      (Q := fun q ↦ ZFSet.pair q p ∈ fsIterLe M.carrier B.f α ∧
        ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n q ∈ D) (by tvdef) (hr hp) fun t ht htp ↦ by
        have hts := restrict_self hζ ht
        obtain ⟨w, hw, hwp, -, hwt, -⟩ := IndependentSplitting.exists_amalgam hα' hζ hs hpd
          (domain_mono hα' hζ hs ht) (fun β _ h ↦ dom_subset hζ ht h) ht htp
            (hts.symm ▸ (B.poset hζ).le_refl t ht)
        obtain ⟨q, hq, hqw, hn⟩ := h1 w hw
        exact ⟨q, hq, ⟨(B.poset hα').le_trans hqw hwp, hn⟩,
          hwt ▸ fsIter_le_restrict (book := B.f) hα' hζ hs hqw⟩
    exact ⟨n, hn, pair_mem_pairSep.mpr ⟨hn, hp, q, hqQ, hqp, h⟩⟩
  · obtain ⟨-, -, p', hp', h5, h6⟩ := pair_mem_pairSep.mp h3
    obtain ⟨-, -, q', hq'', h5', h6'⟩ := pair_mem_pairSep.mp h4
    have hpd := (hm.mp hp').1
    have hqd := (hm.mp hq'').1
    have hpM := trans (fsDomain_mem (B.index_mem hα')) hpd
    have hqM := trans (fsDomain_mem (B.index_mem hα')) hqd
    obtain ⟨s, hsG, hsp, hsq⟩ := (res_gen hG hζ).directed (hr hp') (hr hq'')
    obtain ⟨r, hrQ, h7, h8⟩ := exists_mem_quot hG hζ hα' hs
      (Q := fun r ↦ ZFSet.pair r p' ∈ fsIterLe M.carrier B.f α ∧
        ZFSet.pair r q' ∈ fsIterLe M.carrier B.f α) (by tvdef) hsG fun t ht hts ↦ by
        obtain ⟨r, hr, h7, h8, h9⟩ := h2 n hn p' hpd q' hqd h6 h6' t ht
          ((B.poset hζ).le_trans hts hsp) ((B.poset hζ).le_trans hts hsq)
        exact ⟨r, hr, ⟨h7, h8⟩, h9⟩
    exact ⟨r, hrQ, (B.poset hα').le_trans h7 h5, (B.poset hα').le_trans h8 h5'⟩

/-- A finite support iteration of length less than `ω₂` of `σ`-linked preorders is `σ`-linked. -/
theorem exists_isLinked_stage (hB : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier)
      (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hβ)) K),
        ∃ c ∈ (M.extend _ hK).carrier, IsLinked (aleph1In M.carrier) (B.rel hβ K) c)
    (hα : α ∈ aleph2In M.carrier) :
    ∃ c ∈ M.carrier, IsLinked (fsDomain M.carrier α) (fsIterLe M.carrier B.f α) c := by
  have hα' := B.index_lt hα
  have h0 : B.Index ∅ := B.index_lt zero_mem_aleph2In
  obtain ⟨D, hD, h1, h2⟩ := exists_codeSet hB hα h0 (ZFSet.empty_subset _)
  have hle : fsIterLe M.carrier B.f α ∈ M.carrier := (B.poset hα').le_mem
  have hd := fsDomain_mem (M := M.carrier) (B.index_mem hα')
  have hr {p : ZFSet.{u}} : restrict p ∅ = ∅ := by
    ext z
    refine ⟨fun h ↦ ?_, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
    obtain ⟨-, β, hβ, -⟩ := mem_restrict.mp h
    exact (ZFSet.notMem_empty _ hβ).elim
  have he : ∅ ∈ (B.poset h0).P := empty_mem_fsDomain (B.index_mem h0)
  have hee := (B.poset h0).le_refl _ he
  refine ⟨ZFSet.pairSep (fun n p ↦ ∃ q ∈ fsDomain M.carrier α,
    ZFSet.pair q p ∈ fsIterLe M.carrier B.f α ∧ ZFSet.pair n q ∈ D) ZFSet.omega
      (fsDomain M.carrier α), pairSep_mem (by tvdef) omega_mem hd, fun p hp ↦ ?_,
        fun n hn p hp q hq h3 h4 ↦ ?_⟩
  · obtain ⟨q, hq, hqp, n, hn, h⟩ := h1 p hp
    exact ⟨n, hn, pair_mem_pairSep.mpr ⟨hn, hp, q, hq, hqp, h⟩⟩
  · obtain ⟨-, -, p', hp', h5, h6⟩ := pair_mem_pairSep.mp h3
    obtain ⟨-, -, q', hq', h5', h6'⟩ := pair_mem_pairSep.mp h4
    obtain ⟨r, hr', h7, h8, -⟩ := h2 n hn p' hp' q' hq' h6 h6' ∅ he (hr.symm ▸ hee) (hr.symm ▸ hee)
    exact ⟨r, hr', (B.poset hα').le_trans h7 h5, (B.poset hα').le_trans h8 h5'⟩

/-- The decomposition can be given as a relation between conditions and natural numbers, in this
order. -/
theorem exists_isLinked_iff {N : Set ZFSet.{u}} [TransitiveModel N] {P R : ZFSet.{u}}
    (hP : P ∈ N) : (∃ c ∈ N, IsLinked P R c) ↔
      ∃ L ∈ N, (∀ p ∈ P, ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair p n ∈ L) ∧
        ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ p ∈ P, ∀ q ∈ P, ZFSet.pair p n ∈ L →
          ZFSet.pair q n ∈ L → ∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R := by
  have hw := omega_mem (M := N)
  constructor
  · rintro ⟨c, hc, h1, h2⟩
    refine ⟨ZFSet.pairSep (fun p n ↦ ZFSet.pair n p ∈ c) P ZFSet.omega,
      pairSep_mem (by tvdef) hP hw, fun p hp ↦ ?_, fun n hn p hp q hq h h' ↦ ?_⟩
    · obtain ⟨n, hn, h⟩ := h1 p hp
      exact ⟨n, hn, pair_mem_pairSep.mpr ⟨hp, hn, h⟩⟩
    · exact h2 n hn p hp q hq (pair_mem_pairSep.mp h).2.2
        (pair_mem_pairSep.mp h').2.2
  · rintro ⟨c, hc, h1, h2⟩
    refine ⟨ZFSet.pairSep (fun n p ↦ ZFSet.pair p n ∈ c) ZFSet.omega P,
      pairSep_mem (by tvdef) hw hP, fun p hp ↦ ?_, fun n hn p hp q hq h h' ↦ ?_⟩
    · obtain ⟨n, hn, h⟩ := h1 p hp
      exact ⟨n, hn, pair_mem_pairSep.mpr ⟨hn, hp, h⟩⟩
    · exact h2 n hn p hp q hq (pair_mem_pairSep.mp h).2.2
        (pair_mem_pairSep.mp h').2.2

end TopologyByExample.RandomAutomorphisms
