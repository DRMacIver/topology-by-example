/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Step
import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Stages without new subsets of a countable set

Four cases in which every subset of a countable ground-model set in an extension by an initial
segment of the iteration belongs to an earlier extension: the trivial stage, a stage whose relation
is not used, a stage whose relation settles all countably many questions densely, and
a limit without a countable cofinal set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- For each relation in `N` between `W` and `I` which passes to `R`-smaller elements of `W`,
densely many elements of `W` decide all members of `I`. -/
@[expose] def Settles (N : Set ZFSet.{u}) (W I R : ZFSet.{u}) : Prop :=
  ∀ E ∈ N, E ⊆ ZFSet.prod W I →
    (∀ ζ ∈ W, ∀ η ∈ W, ZFSet.pair ζ η ∈ R → ∀ i ∈ I, ZFSet.pair η i ∈ E → ZFSet.pair ζ i ∈ E) →
    ∀ ζ ∈ W, ∃ ζ' ∈ W, ZFSet.pair ζ' ζ ∈ R ∧
    ∀ i ∈ I, ZFSet.pair ζ' i ∈ E ∨ ∀ η ∈ W, ZFSet.pair η ζ' ∈ R → ZFSet.pair η i ∉ E

namespace Book

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The empty stage adds no sets. -/
theorem no_new_zero (hG : IsGeneric (B.poset (α := ∅) (B.index_lt
      (omega_subset_alephNatIn 2 (zfNat_mem_omega 0)))) G)
    {I C : ZFSet.{u}} (hI : I ∈ M.carrier) (hC : C ∈ (M.extend _ hG).carrier) (hCI : C ⊆ I) :
    C ∈ M.carrier := by
  obtain ⟨E, hE, -, hCE⟩ := exists_decisions M _ hG hC hI
  have hD : Definable1 M.carrier (fun i ↦ ZFSet.pair ∅ i ∈ E) :=
    ((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := M.carrier) [∅, E]
      (by simp [empty_mem, hE])).of_iff fun _ _ ↦ Iff.rfl
  have he : C = ZFSet.sep (fun i ↦ ZFSet.pair ∅ i ∈ E) I := by
    ext i
    rw [ZFSet.mem_sep]
    constructor
    · intro hi
      obtain ⟨p, hp, h⟩ := (hCE i (hCI hi)).mp hi
      have hp0 : p = ∅ := (ZFSet.eq_empty _).mpr fun z hz ↦ by
        obtain ⟨x, hx, -⟩ := ZFSet.mem_prod.mp
          (((mem_fsDomain (empty_mem M.carrier)).mp (hG.subset hp)).2.1 hz)
        exact ZFSet.notMem_empty _ hx
      exact ⟨hCI hi, hp0 ▸ h⟩
    · exact fun ⟨hi, h⟩ ↦ (hCE i hi).mpr ⟨∅, hG.one_mem, h⟩
  exact he ▸ sep_mem_of_definable hD hI

/-- A stage whose relation is not used adds no subset of a ground-model set. -/
theorem no_new_bad (hβ : β ∈ aleph2In M.carrier) (hbad : ¬ B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    {I C : ZFSet.{u}} (hI : I ∈ M.carrier) (hC : C ∈ (M.extend _ hG).carrier) (hCI : C ⊆ I) :
    C ∈ (M.extend _ hK).carrier := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  obtain ⟨E, hE, -, hCE⟩ := exists_decisions M _ hG hC hI
  obtain ⟨g, hg⟩ : ∃ g, g = genericSet (B.poset hil) (B.res G β) := ⟨_, rfl⟩
  have hgN : g ∈ (M.extend _ hK).carrier := hg ▸ genericSet_mem_genericExtension _ hK.toIsFilter
  have hgm (r : ZFSet.{u}) : r ∈ g ↔ r ∈ B.res G β := hg ▸ mem_genericSet hK.subset
  have hD : Definable1 (M.extend _ hK).carrier (fun i ↦
      ∃ p ∈ fsDomain M.carrier (insert β β), ZFSet.pair p i ∈ E ∧ ∃ r ∈ g, r ⊆ p ∧
        ∀ z ∈ p, z ∈ r ∨ ∃ ζ ∈ aleph1In M.carrier, z = ZFSet.pair β ζ) :=
    ((PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.bex 4
      ((PureDelta0.subset 0 1).and (PureDelta0.ball 1 ((PureDelta0.mem 0 1).or
        (PureDelta0.bex 7 (PureDelta0.isPair 9 0 1)))))))).toDefinable1
      (M := (M.extend _ hK).carrier)
      [fsDomain M.carrier (insert β β), E, g, aleph1In M.carrier, β] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        exact ⟨hMN (B.poset hi).P_mem, hMN hE, hgN, hMN aleph1In_mem,
          hMN (B.index_mem hil)⟩)).of_iff fun _ _ ↦ Iff.rfl
  convert sep_mem_of_definable hD (hMN hI) using 1
  ext i
  rw [ZFSet.mem_sep]
  constructor
  · intro hiC
    obtain ⟨p, hp, h⟩ := (hCE i (hCI hiC)).mp hiC
    exact ⟨hCI hiC, p, hG.subset hp, h, _, (hgm _).mpr (restrict_mem_res hi hil hs hG hp),
      (restrict_eq_iff B hβ (hG.subset hp) (restrict_mem_domain hi hil hs (hG.subset hp))).mp rfl⟩
  · rintro ⟨hiI, p, hp, h, r, hr, hrp⟩
    rw [hgm] at hr
    obtain rfl := (restrict_eq_iff B hβ hp hr.2).mpr hrp
    obtain ⟨q, hq, hqd, hqr⟩ := exists_top hβ hG hr.1
    refine (hCE i hiI).mpr ⟨p, hG.upward hq hp (le_of_restrict hβ (hG.subset hq) hp hqd ?_
      fun h ↦ (hbad h).elim), h⟩
    have h1 := fsIter_le_restrict (book := B.f) hi hil hs hqr
    have h2 : restrict (restrict p β) β = restrict p β := by
      ext z; simp only [mem_restrict]; tauto
    exact h2 ▸ h1

/-- Restricting a condition after adding one coordinate. -/
theorem restrict_insert (B : Book M) (hβ : β ∈ aleph2In M.carrier) {u η : ZFSet.{u}}
    (hu : u ∈ fsDomain M.carrier β) (hη : η ∈ aleph1In M.carrier)
    (hq : insert (ZFSet.pair β η) u ∈ fsDomain M.carrier (insert β β)) :
    restrict (insert (ZFSet.pair β η) u) β = u := by
  refine (restrict_eq_iff B hβ hq hu).mpr
    ⟨fun z hz ↦ ZFSet.mem_insert_of_mem _ hz, fun z hz ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
  exacts [.inr ⟨η, hη, rfl⟩, .inl hz]

/-- The last coordinates of a generic filter meet every dense set of the previous extension. -/
theorem exists_top_mem (hβ : β ∈ aleph2In M.carrier)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) {D : ZFSet.{u}}
    (hD : D ∈ (M.extend _ hK).carrier)
    (hdense : ∀ ζ ∈ aleph1In M.carrier, ∃ η ∈ D, η ∈ aleph1In M.carrier ∧
      ZFSet.pair η ζ ∈ B.rel hβ (B.res G β)) :
    ∃ q ∈ G, β ∈ dom q ∧ apply q β ∈ D := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hW := aleph1In_mem (M := M.carrier)
  obtain ⟨E, hE, -, hDE⟩ := exists_decisions M _ hK hD hW
  by_contra! hno
  -- Some condition forces that no last coordinate is in `D`.
  have hT : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ q ∈ ρ 1, ∀ ζ ∈ ρ 2, ZFSet.pair (ρ 3) ζ ∈ q →
      ∀ r ∈ ρ 1, r ∈ ρ 4 → ZFSet.pair r ζ ∉ ρ 5) :=
    PureDelta0.ball 1 (PureDelta0.ball 3 ((PureDelta0.pair_mem 5 0 1).imp (PureDelta0.ball 3
      ((PureDelta0.mem 0 7).imp (PureDelta0.pair_mem 0 1 8).not))))
  obtain ⟨F, hF, hFf, hFt⟩ := exists_forcing_relation M (B.poset hi) (names := [])
    (consts := [aleph1In M.carrier, β, fsDomain M.carrier β, E]) hT.toPureFormula
    (insert_mem (empty_mem M.carrier) (empty_mem M.carrier)) (by simp)
    (by simp [hW, B.index_mem hil, fsDomain_mem (B.index_mem hil), hE])
  have h0 : (∅ : ZFSet.{u}) ∈ (insert ∅ ∅ : ZFSet.{u}) := ZFSet.mem_insert _ _
  obtain ⟨p₀, hp₀G, hp₀⟩ := (hFt G hG ∅ h0).mp fun q hq ζ hζ hqζ r hr hrβ hrE ↦ by
    have hqG := (ZFSet.mem_sep.mp hq).2
    change ZFSet.pair β ζ ∈ q at hqζ
    refine hno q hqG (mem_dom.mpr ⟨ζ, hqζ⟩) ?_
    rw [apply_eq_of_mem ((mem_fsDomain (B.index_mem hi)).mp (hG.subset hqG)).2.2.1 hqζ]
    exact (hDE ζ hζ).mpr ⟨r, ⟨(ZFSet.mem_sep.mp hr).2, hrβ⟩, hrE⟩
  obtain ⟨p, hpG, hpd, hpp₀⟩ := exists_top hβ hG hp₀G
  have hp := hG.subset hpG
  obtain ⟨η, hηD, hη, hrel⟩ := hdense _ (dom_apply hi hp hpd).1
  obtain ⟨r, hr, hrE⟩ := (hDE η hη).mp hηD
  obtain ⟨u₁, hu₁, hf₁⟩ := exists_forces_rel hβ hK hrel
  obtain ⟨u₂, hu₂, h21, h2r⟩ := hK.directed hu₁ hr
  obtain ⟨u, hu, hu2, hup⟩ := hK.directed hu₂ (restrict_mem_res hi hil hs hG hpG)
  have hle := insert_le hβ (hK.subset hu) hη hp hup fun _ _ ↦
    fsNameMem_of_le (fun _ _ _ h h' ↦ (B.poset hil).le_trans h h')
      ((B.poset hil).le_trans hu2 h21) hf₁
  obtain ⟨G', hG', hq⟩ := exists_generic M _ hle.mem_left
  have hres := res_generic hi hil hs hG'
  have hqr := restrict_insert B hβ (hK.subset hu) hη hle.mem_left
  have hrG' := hres.upward (hqr ▸ restrict_mem_res hi hil hs hG' hq) (hK.subset hr)
    ((B.poset hil).le_trans hu2 h2r)
  exact ((hFf p₀ ∅).mp hp₀).2.2 G' hG'
    (hG'.upward (hG'.upward hq hp hle) (hG.subset hp₀G) hpp₀) _
    (ZFSet.mem_sep.mpr ⟨hle.mem_left, hq⟩) η hη (ZFSet.mem_insert _ _) r
    (ZFSet.mem_sep.mpr ⟨domain_mono hi hil hs (hK.subset hr), hrG'.1⟩) (hK.subset hr) hrE

/-- A stage whose relation settles all relations between `ω₁` and `I` adds no subset of `I`. -/
theorem no_new_settles (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    {I C : ZFSet.{u}} (hI : I ∈ M.carrier)
    (hS : Settles (M.extend _ hK).carrier (aleph1In M.carrier) I (B.rel hβ (B.res G β)))
    (hC : C ∈ (M.extend _ hG).carrier) (hCI : C ⊆ I) :
    C ∈ (M.extend _ hK).carrier := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hW := aleph1In_mem (M := M.carrier)
  obtain ⟨E, hE, hmono, hCE⟩ := exists_decisions M _ hG hC hI
  obtain ⟨g, hg⟩ : ∃ g, g = genericSet (B.poset hil) (B.res G β) := ⟨_, rfl⟩
  have hgN : g ∈ (M.extend _ hK).carrier := hg ▸ genericSet_mem_genericExtension _ hK.toIsFilter
  have hgm (r : ZFSet.{u}) : r ∈ g ↔ r ∈ B.res G β := hg ▸ mem_genericSet hK.subset
  let Q (ζ i : ZFSet.{u}) := ∃ p ∈ fsDomain M.carrier (insert β β), ZFSet.pair p i ∈ E ∧
    ZFSet.pair β ζ ∈ p ∧ ∃ r ∈ g, r ⊆ p ∧
      ∀ z ∈ p, z ∈ r ∨ ∃ ζ ∈ aleph1In M.carrier, z = ZFSet.pair β ζ
  have hQ : Definable2 (M.extend _ hK).carrier Q :=
    ((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 2 4).and ((PureDelta0.pair_mem 7 1 0).and
      (PureDelta0.bex 5 ((PureDelta0.subset 0 1).and (PureDelta0.ball 1 ((PureDelta0.mem 0 1).or
        (PureDelta0.bex 8 (PureDelta0.isPair 10 0 1))))))))).toDefinable2
      (M := (M.extend _ hK).carrier)
      [fsDomain M.carrier (insert β β), E, g, aleph1In M.carrier, β] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        exact ⟨hMN (B.poset hi).P_mem, hMN hE, hgN, hMN hW,
          hMN (B.index_mem hil)⟩)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨Y, hYd⟩ : ∃ Y, Y = ZFSet.pairSep Q (aleph1In M.carrier) I := ⟨_, rfl⟩
  have hY : Y ∈ (M.extend _ hK).carrier := hYd ▸ pairSep_mem hQ (hMN hW) (hMN hI)
  have hYm (ζ i : ZFSet.{u}) : ZFSet.pair ζ i ∈ Y ↔ i ∈ I ∧ ∃ p ∈ fsDomain M.carrier (insert β β),
      β ∈ dom p ∧ apply p β = ζ ∧ restrict p β ∈ B.res G β ∧ ZFSet.pair p i ∈ E := by
    rw [hYd, ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, ha, b, hb, he, p, hp, hpE, hpζ, r, hr, hrp⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [hgm] at hr
      exact ⟨hb, p, hp, mem_dom.mpr ⟨_, hpζ⟩,
        apply_eq_of_mem ((mem_fsDomain (B.index_mem hi)).mp hp).2.2.1 hpζ,
        (restrict_eq_iff B hβ hp hr.2).mpr hrp ▸ hr, hpE⟩
    · rintro ⟨hiI, p, hp, hpd, rfl, hpK, hpE⟩
      obtain ⟨hζ, hpζ⟩ := dom_apply hi hp hpd
      exact ⟨_, hζ, i, hiI, rfl, p, hp, hpE, hpζ, _, (hgm _).mpr hpK,
        (restrict_eq_iff B hβ hp hpK.2).mp rfl⟩
  have hR : B.rel hβ (B.res G β) ∈ (M.extend _ hK).carrier :=
    fsEvalRel_mem_ext hMN (name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
  let S (ζ : ZFSet.{u}) := ∀ i ∈ I, ZFSet.pair ζ i ∈ Y ∨ ∀ η ∈ aleph1In M.carrier,
    ZFSet.pair η ζ ∈ B.rel hβ (B.res G β) → ZFSet.pair η i ∉ Y
  have hSd : Definable1 (M.extend _ hK).carrier S :=
    ((PureDelta0.ball 1 ((PureDelta0.pair_mem 1 0 3).or (PureDelta0.ball 4
      ((PureDelta0.pair_mem 0 2 6).imp (PureDelta0.pair_mem 0 1 4).not)))).toDefinable1
      (M := (M.extend _ hK).carrier) [I, Y, aleph1In M.carrier, B.rel hβ (B.res G β)] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        exact ⟨hMN hI, hY, hMN hW, hR⟩)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨q, hqG, hqd, hqS⟩ := exists_top_mem hβ hG hK (sep_mem_of_definable hSd (hMN hW))
    fun ζ hζ ↦ by
      obtain ⟨ζ', hζ', hle, h⟩ := hS Y hY (fun z hz ↦ by
        rw [hYd] at hz
        obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩) (fun ζ hζ η _ hle i _ h ↦ by
          obtain ⟨hiI, p, hp, hpd, rfl, hpK, hpE⟩ := (hYm _ i).mp h
          obtain ⟨u₁, hu₁, hf₁⟩ := exists_forces_rel hβ hK hle
          obtain ⟨u, hu, hu1, hup⟩ := hK.directed hu₁ hpK
          have hle := insert_le hβ (hK.subset hu) hζ hp hup fun _ _ ↦ fsNameMem_of_le
            (fun _ _ _ h h' ↦ (B.poset hil).le_trans h h') hu1 hf₁
          have hq := hle.mem_left
          have hqζ : ZFSet.pair β ζ ∈ insert (ZFSet.pair β ζ) u := ZFSet.mem_insert _ _
          refine (hYm ζ i).mpr ⟨hiI, _, hq, mem_dom.mpr ⟨ζ, hqζ⟩,
            apply_eq_of_mem ((mem_fsDomain (B.index_mem hi)).mp hq).2.2.1 hqζ, ?_,
            hmono p _ i hle hpE⟩
          rwa [restrict_insert B hβ (hK.subset hu) hζ hq]) ζ hζ
      exact ⟨ζ', ZFSet.mem_sep.mpr ⟨hζ', h⟩, hζ', hle⟩
  replace hqS := (ZFSet.mem_sep.mp hqS).2
  have hC : C = ZFSet.sep (fun i ↦ ZFSet.pair (apply q β) i ∈ Y) I := by
    ext i
    rw [ZFSet.mem_sep]
    constructor
    · intro hiC
      refine ⟨hCI hiC, (hqS i (hCI hiC)).resolve_right fun h ↦ ?_⟩
      obtain ⟨p, hpG, hpE⟩ := (hCE i (hCI hiC)).mp hiC
      obtain ⟨r₀, hr₀, h0p, h0q⟩ := hG.directed hpG hqG
      obtain ⟨r, hrG, hrd, hr0⟩ := exists_top hβ hG hr₀
      have hr := hG.subset hrG
      have hrK := restrict_mem_res hi hil hs hG hrG
      exact h _ (dom_apply hi hr hrd).1
        (rel_of_le hβ hgood hK ((B.poset hi).le_trans hr0 h0q) hqd hrK)
        ((hYm _ i).mpr ⟨hCI hiC, r, hr, hrd, rfl, hrK,
          hmono p r i ((B.poset hi).le_trans hr0 h0p) hpE⟩)
    · rintro ⟨hiI, h⟩
      obtain ⟨-, p, hp, hpd, hpq, hpK, hpE⟩ := (hYm _ i).mp h
      obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpK.1 hqG
      have hr := hG.subset hrG
      have hrd : β ∈ dom r := ((mem_fsIterLe_iff (B.index_subset hi) (B.index_mem hi)).mp
        hrq).2.2.1 hqd
      refine (hCE i hiI).mpr ⟨p, hG.upward hrG hp (le_of_restrict hβ hr hp hrd ?_ fun _ _ ↦ ?_),
        hpE⟩
      · have h1 := fsIter_le_restrict (book := B.f) hi hil hs hrp
        have h2 : restrict (restrict p β) β = restrict p β := by
          ext z; simp only [mem_restrict]; tauto
        exact h2 ▸ h1
      · rw [hpq]
        exact ((mem_fsIterLe_iff (B.index_subset hi) (B.index_mem hi)).mp hrq).2.2.2 β hqd hgood
  rw [hC]
  exact sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1
    (M := (M.extend _ hK).carrier) [apply q β, Y] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hMN (trans hW (dom_apply hi (hG.subset hqG) hqd).1), hY⟩)).of_iff
        fun _ _ ↦ Iff.rfl) (hMN hI)

end Book

end TopologyByExample.Forcing
