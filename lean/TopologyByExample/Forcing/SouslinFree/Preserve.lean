/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.NoNew
public import TopologyByExample.Forcing.SouslinFree.Catch
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Finite support iterations keep catching sequences

Consider a finite support iteration of length `ω₂`. At each stage the iterand either has a countable
colouring such that a condition below one of colour `n` is compatible with every condition of
colour `n`, or adds no subset of the countable set `I`. The first kind includes the countable
posets and the second the Souslin trees. If the rows of `r` catch `E` at some stage, then they do so
at all later stages. The relation `r` and the family `E` need not belong to the ground model.

At a limit of countable cofinality an unbounded set `Y` of countable ordinals is a union of
countably many sets from earlier stages, and one of these is unbounded. At other limits there are no
new subsets of `I`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A countable colouring `c` of the conditions of the relation `R` on `W`, such that every
condition below one of colour `n` is compatible with all conditions of colour `n`. -/
structure Coloured (W R c : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc W ZFSet.omega c
  compat : ∀ ζ ∈ W, ∀ η ∈ W, ZFSet.pair ζ η ∈ R → ∀ n ∈ ZFSet.omega, ZFSet.pair η n ∈ c →
    ∀ ξ ∈ W, ZFSet.pair ξ n ∈ c → ∃ ρ ∈ W, ZFSet.pair ρ ζ ∈ R ∧ ZFSet.pair ρ ξ ∈ R

namespace Book

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A subset of a ground-model set in the extension by a successor stage is given by a table in the
previous extension, whose rows are indexed by the conditions of the last iterand. -/
theorem exists_succ_table (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    {I C : ZFSet.{u}} (hI : I ∈ M.carrier) (hC : C ∈ (M.extend _ hG).carrier) :
    ∃ Y ∈ (M.extend _ hK).carrier,
      (∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ B.rel hβ (B.res G β) → ZFSet.pair ζ i ∈ Y →
        ZFSet.pair ζ' i ∈ Y) ∧
      ∀ i ∈ I, i ∈ C ↔ ∃ q ∈ G, β ∈ dom q ∧ ZFSet.pair (apply q β) i ∈ Y := by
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
  refine ⟨Y, hY, fun ζ ζ' i hle h ↦ ?_, fun i hiI ↦ ⟨fun hiC ↦ ?_, fun ⟨q, hqG, hqd, h⟩ ↦ ?_⟩⟩
  · obtain ⟨hiI, p, hp, hpd, rfl, hpK, hpE⟩ := (hYm ζ i).mp h
    obtain ⟨u₁, hu₁, hf⟩ := exists_forces_rel hβ hK hle
    obtain ⟨u, hu, hu1, hup⟩ := hK.directed hu₁ hpK
    have hζ' := (mem_fsEvalRel.mp hle).1
    have hins := insert_le hβ (hK.subset hu) hζ' hp hup fun _ _ ↦
      fsNameMem_of_le (fun _ _ _ h h' ↦ (B.poset hil).le_trans h h') hu1 hf
    have hqr : restrict (insert (ZFSet.pair β ζ') u) β = u := by
      refine (restrict_eq_iff B hβ hins.mem_left (hK.subset hu)).mpr
        ⟨fun z hz ↦ ZFSet.mem_insert_of_mem _ hz, fun z hz ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      exacts [.inr ⟨ζ', hζ', rfl⟩, .inl hz]
    have hpair := ZFSet.mem_insert (ZFSet.pair β ζ') u
    exact (hYm ζ' i).mpr ⟨hiI, _, hins.mem_left, mem_dom.mpr ⟨_, hpair⟩,
      apply_eq_of_mem ((mem_fsDomain (B.index_mem hi)).mp hins.mem_left).2.2.1 hpair,
      hqr.symm ▸ hu, hmono _ _ _ hins hpE⟩
  · obtain ⟨p, hpG, hpE⟩ := (hCE i hiI).mp hiC
    obtain ⟨r, hrG, hrd, hrp⟩ := exists_top hβ hG hpG
    exact ⟨r, hrG, hrd, (hYm _ i).mpr ⟨hiI, r, hG.subset hrG, hrd, rfl,
      restrict_mem_res hi hil hs hG hrG, hmono _ _ _ hrp hpE⟩⟩
  · obtain ⟨-, p, hp, hpd, hpq, hpK, hpE⟩ := (hYm _ i).mp h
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

/-- A stage with a coloured relation keeps catching sequences. -/
theorem catches_succ (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) {c r E : ZFSet.{u}}
    (hc : c ∈ (M.extend _ hK).carrier)
    (hcol : Coloured (aleph1In M.carrier) (B.rel hβ (B.res G β)) c)
    (h : Catches (aleph1In M.carrier) r E (M.extend _ hK).carrier) :
    Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier := by
  intro Y hY hYW hu
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hW := aleph1In_mem (M := M.carrier)
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hKG : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    fsIter_extend_subset B.mem B.func hi hil hs hK hG rfl
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hi) hG
  let R := B.rel hβ (B.res G β)
  have hR : R ∈ (M.extend _ hK).carrier :=
    fsEvalRel_mem_ext hMN (name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
  obtain ⟨hrefl, -, htr⟩ := (fsIter_isPreorder_iff M B.mem B.func hil (name_mem hβ)).mp hgood.1 _ hK
  obtain ⟨T, hT, hTd, hTY⟩ := exists_succ_table hβ hgood hG hK hW hY
  -- The conditions of the last iterand which are in the generic filter.
  let H := ZFSet.sep (fun ζ ↦ ∃ q ∈ genericSet (B.poset hi) G, ZFSet.pair β ζ ∈ q)
    (aleph1In M.carrier)
  have hH : H ∈ (M.extend _ hG).carrier := sep_mem_of_definable
    (((PureDelta0.bex 1 (PureDelta0.pair_mem 3 1 0)).toDefinable1 (M := (M.extend _ hG).carrier)
      [genericSet (B.poset hi) G, β] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        exact ⟨genericSet_mem_genericExtension _ hG.toIsFilter, hMG (B.index_mem hil)⟩)).of_iff
          fun _ _ ↦ Iff.rfl) (hMG hW)
  have hHm {ζ : ZFSet.{u}} : ζ ∈ H ↔ ∃ q ∈ G, β ∈ dom q ∧ apply q β = ζ := by
    constructor
    · intro h
      obtain ⟨-, q, hq, hζ⟩ := ZFSet.mem_sep.mp h
      have hq := (mem_genericSet hG.subset).mp hq
      exact ⟨q, hq, mem_dom.mpr ⟨_, hζ⟩,
        apply_eq_of_mem ((mem_fsDomain (B.index_mem hi)).mp (hG.subset hq)).2.2.1 hζ⟩
    · rintro ⟨q, hq, hqd, rfl⟩
      obtain ⟨hζ, hp⟩ := dom_apply hi (hG.subset hq) hqd
      exact ZFSet.mem_sep.mpr ⟨hζ, q, (mem_genericSet hG.subset).mpr hq, hp⟩
  -- Some colour gives an unbounded set.
  have hRn : Definable2 (M.extend _ hG).carrier
      (fun n ξ ↦ ∃ ζ ∈ H, ZFSet.pair ζ n ∈ c ∧ ZFSet.pair ζ ξ ∈ T) :=
    ((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and (PureDelta0.pair_mem 0 2 5))).toDefinable2
      (M := (M.extend _ hG).carrier) [H, c, T] (by simp [hH, hKG hc, hKG hT])).of_iff
        fun _ _ ↦ Iff.rfl
  obtain ⟨n, hn, hun⟩ := exists_unbounded_piece (N := (M.extend _ hG).carrier) omega_mem
    isCountableIn_omega hY hRn (h1.symm ▸ hu) (h1.symm ▸ hYW) fun ξ hξ ↦ by
      obtain ⟨q, hq, hqd, hqT⟩ := (hTY ξ (hYW hξ)).mp hξ
      have hζ := (dom_apply hi (hG.subset hq) hqd).1
      obtain ⟨n, hn, -⟩ := hcol.func.2 _ hζ
      exact ⟨n, (ZFSet.pair_mem_prod.mp (hcol.func.1 hn)).2, _, hHm.mpr ⟨q, hq, hqd, rfl⟩, hn, hqT⟩
  rw [h1] at hun
  obtain ⟨η, hηH, hηn⟩ : ∃ η ∈ H, ZFSet.pair η n ∈ c := by
    obtain ⟨ξ, -, ⟨ζ, hζ, h, -⟩, -⟩ := hun ∅ (omega_subset_alephNatIn 1 (zfNat_mem_omega 0))
    exact ⟨ζ, hζ, h⟩
  have hηW := (ZFSet.mem_sep.mp hηH).1
  let A := ZFSet.sep (fun ξ ↦ ∃ ζ ∈ aleph1In M.carrier, ZFSet.pair ζ n ∈ c ∧ ZFSet.pair ζ ξ ∈ T)
    (aleph1In M.carrier)
  have hA : A ∈ (M.extend _ hK).carrier := sep_mem_of_definable
    (((PureDelta0.bex 1 ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.pair_mem 0 1 5))).toDefinable1
      (M := (M.extend _ hK).carrier) [aleph1In M.carrier, n, c, T] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        exact ⟨hMN hW, trans omega_mem hn, hc, hT⟩)).of_iff fun _ _ ↦ Iff.rfl) (hMN hW)
  obtain ⟨e, he, hcov⟩ := h A hA ZFSet.sep_subset fun b hb ↦ by
    obtain ⟨ξ, hξ, ⟨ζ, hζ, hζn, hζT⟩, hbξ⟩ := hun b hb
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hYW hξ, ζ, (ZFSet.mem_sep.mp hζ).1, hζn, hζT⟩, hbξ⟩
  refine ⟨e, he, fun i hie ↦ ?_⟩
  obtain ⟨ξ₀, hξ₀, hri⟩ := hcov i hie
  obtain ⟨hξ₀W, ζ₁, hζ₁, hζ₁n, hζ₁T⟩ := ZFSet.mem_sep.mp hξ₀
  let D := ZFSet.sep (fun θ ↦ ZFSet.pair θ ξ₀ ∈ T ∨
    ¬ ∃ ρ ∈ aleph1In M.carrier, ZFSet.pair ρ θ ∈ R ∧ ZFSet.pair ρ η ∈ R) (aleph1In M.carrier)
  have hD : D ∈ (M.extend _ hK).carrier := sep_mem_of_definable
    (((PureDelta0.pair_mem 0 1 2).or (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 5).and
      (PureDelta0.pair_mem 0 6 5))).not).toDefinable1
      (M := (M.extend _ hK).carrier) [ξ₀, T, aleph1In M.carrier, R, η] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        exact ⟨hMN (trans hW hξ₀W), hT, hMN hW, hR, hMN (trans hW hηW)⟩) |>.of_iff
          fun _ _ ↦ Iff.rfl) (hMN hW)
  obtain ⟨q, hqG, hqd, hqD⟩ := exists_top_mem hβ hG hK hD fun ζ hζ ↦ by
    by_cases hcomp : ∃ ρ ∈ aleph1In M.carrier, ZFSet.pair ρ ζ ∈ R ∧ ZFSet.pair ρ η ∈ R
    · obtain ⟨ρ, hρ, hρζ, hρη⟩ := hcomp
      obtain ⟨σ, hσ, hσρ, hσ1⟩ := hcol.compat ρ hρ η hηW hρη n hn hηn ζ₁ hζ₁ hζ₁n
      exact ⟨σ, ZFSet.mem_sep.mpr ⟨hσ, .inl (hTd _ _ _ hσ1 hζ₁T)⟩, hσ, htr _ _ _ hσρ hρζ⟩
    · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr hcomp⟩, hζ, hrefl ζ hζ⟩
  rcases (ZFSet.mem_sep.mp hqD).2 with hq | hq
  · exact ⟨ξ₀, (hTY ξ₀ hξ₀W).mpr ⟨q, hqG, hqd, hq⟩, hri⟩
  · obtain ⟨p, hpG, hpd, rfl⟩ := hHm.mp hηH
    obtain ⟨u, hu, huq, hup⟩ := hG.directed hqG hpG
    obtain ⟨v, hv, hvd, hvu⟩ := exists_top hβ hG hu
    have hvK := restrict_mem_res hi hil hs hG hv
    exact (hq ⟨_, (dom_apply hi (hG.subset hv) hvd).1,
      rel_of_le hβ hgood hK ((B.poset hi).le_trans hvu huq) hqd hvK,
      rel_of_le hβ hgood hK ((B.poset hi).le_trans hvu hup) hpd hvK⟩).elim

/-- Extensions by the restrictions of a generic filter increase with the stage. -/
private theorem extend_res_mono {α γ : ZFSet.{u}} (hα : B.Index α) (hγ : B.Index γ)
    (hβ : B.Index β) (hγα : γ ⊆ α) (hs : β ⊆ γ) (hG : IsGeneric (B.poset hα) G)
    (hK : IsGeneric (B.poset hγ) (B.res G γ)) (hK' : IsGeneric (B.poset hβ) (B.res G β)) :
    (M.extend _ hK').carrier ⊆ (M.extend _ hK).carrier :=
  have := res_generic hα hγ hγα hG
  fsIter_extend_subset B.mem B.func hγ hβ hs hK' hK (Set.ext fun _ ↦
    ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, domain_mono hγ hβ hs h.2⟩, h.2⟩⟩)

/-- A limit with a countable cofinal set keeps catching sequences. -/
theorem catches_limit {α β₀ K r E : ZFSet.{u}} (hα : B.Index α) (h0 : α ≠ ∅)
    (hlim : ∀ β ∈ α, insert β β ∈ α) (hβ₀ : β₀ ∈ α) (hK : K ∈ M.carrier)
    (hKc : IsCountableIn M.carrier K) (hKα : K ⊆ α) (hcof : ∀ γ ∈ α, ¬ K ⊆ γ)
    (hG : IsGeneric (B.poset hα) G)
    (h : ∀ β, ∀ hβ : β ∈ α, β₀ ⊆ β →
      ∀ hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β),
        Catches (aleph1In M.carrier) r E (M.extend _ hK).carrier) :
    Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier := by
  intro Y hY hYW hu
  have hαM := B.index_mem hα
  have hαo := B.index_ordinal hα
  have hW := aleph1In_mem (M := M.carrier)
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hα) hG
  obtain ⟨F, hF, -, hYF⟩ := exists_decisions M _ hG hY hW
  have hR : Definable2 (M.extend _ hG).carrier (fun β ξ ↦ ∃ p ∈ genericSet (B.poset hα) G,
      (∀ x ∈ dom p, x ∈ β) ∧ ZFSet.pair p ξ ∈ F) :=
    ((PureDelta0.bex 2 ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
      (PureDelta0.pair_mem 0 2 4))).toDefinable2 (M := (M.extend _ hG).carrier)
        [genericSet (B.poset hα) G, F] (by
          simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
          exact ⟨genericSet_mem_genericExtension _ hG.toIsFilter, hMG hF⟩)).of_iff
            fun _ _ ↦ Iff.rfl
  obtain ⟨β, hβK, hβu⟩ := exists_unbounded_piece (N := (M.extend _ hG).carrier) (hMG hK)
    (let ⟨f, hf, h⟩ := hKc; ⟨f, hMG hf, h⟩) hY hR (h1.symm ▸ hu) (h1.symm ▸ hYW) fun ξ hξ ↦ by
      obtain ⟨p, hp, hpF⟩ := (hYF ξ (hYW hξ)).mp hξ
      obtain ⟨-, hps, -, hpf⟩ := (mem_fsDomain hαM).mp (hG.subset hp)
      obtain ⟨γ, hγ, hpγ⟩ := exists_bound_finite_subset_limit hαo h0 hlim (fun x hx ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hx
        exact (ZFSet.pair_mem_prod.mp (hps hy)).1) hpf
      obtain ⟨β, hβK, hβγ⟩ : ∃ β ∈ K, β ∉ γ := by
        by_contra! h
        exact hcof γ hγ h
      have hγβ : γ ⊆ β := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hγ) (hαo.mem (hKα hβK)) with h | rfl | h
        exacts [(hαo.mem (hKα hβK)).isTransitive _ h, fun _ h ↦ h, (hβγ h).elim]
      exact ⟨β, hβK, p, (mem_genericSet hG.subset).mpr hp, fun x hx ↦ hγβ (hpγ hx), hpF⟩
  rw [h1] at hβu
  -- A stage above both `β` and `β₀`.
  obtain ⟨γ, hγ, hβγ, h0γ⟩ : ∃ γ ∈ α, β ⊆ γ ∧ β₀ ⊆ γ := by
    have hβ := hKα hβK
    rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hβ) (hαo.mem hβ₀) with h | rfl | h
    exacts [⟨β₀, hβ₀, (hαo.mem hβ₀).isTransitive _ h, fun _ h ↦ h⟩,
      ⟨β, hβ, fun _ h ↦ h, fun _ h ↦ h⟩, ⟨β, hβ, fun _ h ↦ h, (hαo.mem hβ).isTransitive _ h⟩]
  have hγi := B.index_of_mem hα hγ
  have hs := B.subset_of_mem hα hγ
  have hKγ := res_generic hα hγi hs hG
  have hMK : M.carrier ⊆ (M.extend _ hKγ).carrier := subset_genericExtension _ hKγ.one_mem
  let A := ZFSet.sep (fun ξ ↦ ∃ p ∈ genericSet (B.poset hγi) (B.res G γ), ZFSet.pair p ξ ∈ F)
    (aleph1In M.carrier)
  have hA : A ∈ (M.extend _ hKγ).carrier := sep_mem_of_definable
    (((PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).toDefinable1 (M := (M.extend _ hKγ).carrier)
      [genericSet (B.poset hγi) (B.res G γ), F] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        exact ⟨genericSet_mem_genericExtension _ hKγ.toIsFilter, hMK hF⟩)).of_iff
          fun _ _ ↦ Iff.rfl) (hMK hW)
  obtain ⟨e, he, hcov⟩ := h γ hγ h0γ hKγ A hA ZFSet.sep_subset fun b hb ↦ by
    obtain ⟨ξ, hξ, ⟨p, hp, hpd, hpF⟩, hbξ⟩ := hβu b hb
    have hpG := (mem_genericSet hG.subset).mp hp
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hYW hξ, p, (mem_genericSet hKγ.subset).mpr ⟨hpG,
      (mem_fsDomain_iff_dom_subset (B.index_mem hγi) hαM hs).mpr
        ⟨hG.subset hpG, fun x hx ↦ hβγ (hpd x hx)⟩⟩, hpF⟩, hbξ⟩
  refine ⟨e, he, fun i hi ↦ ?_⟩
  obtain ⟨ξ, hξ, hri⟩ := hcov i hi
  obtain ⟨hξW, p, hp, hpF⟩ := ZFSet.mem_sep.mp hξ
  exact ⟨ξ, (hYF ξ hξW).mpr ⟨p, ((mem_genericSet hKγ.subset).mp hp).1, hpF⟩, hri⟩

/-- **The induction on the stages.** Suppose that the rows of `r` catch a family `E` of subsets of
`I` in the extension by the stage `β₀`, and that each later stage with a ccc iterand keeps this
property or settles relations with values in `I`. Then the rows catch `E` at all later stages. -/
theorem catches_extend_of_succ {I r E β₀ : ZFSet.{u}} (hI : I ∈ M.carrier)
    (hIc : IsCountableIn M.carrier I) (hE : ∀ e ∈ E, e ⊆ I) (hβ₀ : B.Index β₀)
    {K₀ : Set ZFSet.{u}} (hK₀ : IsGeneric (B.poset hβ₀) K₀) (hr : r ∈ (M.extend _ hK₀).carrier)
    (hsucc : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ G,
      ∀ hG : IsGeneric (B.poset (B.index_succ hβ)) G,
      ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β),
        (M.extend _ hK₀).carrier ⊆ (M.extend _ hK).carrier →
        Catches (aleph1In M.carrier) r E (M.extend _ hK).carrier →
          Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier ∨
            Settles (M.extend _ hK).carrier (aleph1In M.carrier) I (B.rel hβ (B.res G β)))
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
  -- The induction hypothesis for the restriction of `G`.
  have ih' (β : ZFSet.{u}) (hβ : β ∈ α) (h0 : β₀ ⊆ β)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β)) :
      Catches (aleph1In M.carrier) r E (M.extend _ hK).carrier ∧
        (M.extend _ hK₀).carrier ⊆ (M.extend _ hK).carrier := by
    have hβi := B.index_of_mem hα hβ
    have hrr : B.res (B.res G β) β₀ = K₀ := hGK ▸ Set.ext fun _ ↦
      ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, domain_mono hβi hβ₀ h0 h.2⟩, h.2⟩⟩
    exact ⟨ih β hβ h0 hβi _ hK hrr, fsIter_extend_subset B.mem B.func hβi hβ₀ h0 hK₀ hK hrr⟩
  -- No new subsets of `I` since an earlier stage.
  have hnn (β : ZFSet.{u}) (hβ : β ∈ α) (h0 : β₀ ⊆ β)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β))
      (hn : ∀ C ∈ (M.extend _ hG).carrier, C ⊆ I → C ∈ (M.extend _ hK).carrier) :
      Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier := by
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact (ih' β hβ h0 hK).1.of_no_new (fsIter_extend_subset B.mem B.func hα (B.index_of_mem hα hβ)
      (B.subset_of_mem hα hβ) hK hG rfl) (hMK hW) (hMK hI) ((ih' β hβ h0 hK).2 hr) hE hn
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact (ZFSet.notMem_empty _ h0α).elim
  · have h0β : β₀ ⊆ β := by
      rcases ZFSet.mem_insert_iff.mp h0α with rfl | h
      exacts [fun _ h ↦ h, (B.index_ordinal (B.index_lt hβ)).isTransitive _ h]
    have hK := res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hm := ZFSet.mem_insert β β
    by_cases hgood : B.Good β
    · rcases hsucc β hβ hgood G hG hK (ih' β hm h0β hK).2 (ih' β hm h0β hK).1 with h | hS
      · exact h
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
      obtain ⟨hc, hsub⟩ := ih' γ hγ h0γ hKγ
      have hrK := hsub hr
      have hUγ := extend_res_mono hα (B.index_of_mem hα hγ) (B.index_of_mem hα hβ)
        (B.subset_of_mem hα hγ) hβγ hG hKγ hK hUK
      let Y' := ZFSet.sep (fun ξ ↦ ∀ i ∈ I, ZFSet.pair ξ i ∈ r → i ∈ U) (aleph1In M.carrier)
      have hY' : Y' ∈ (M.extend _ hKγ).carrier := sep_mem_of_definable
        (((PureDelta0.ball 1 ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 0 4))).toDefinable1
          (M := (M.extend _ hKγ).carrier) [I, r, U] (by simp [hMK hI, hrK, hUγ])).of_iff
            fun _ _ ↦ Iff.rfl) (hMK hW)
      obtain ⟨e, he, hcov⟩ := hc Y' hY' ZFSet.sep_subset fun β hβ ↦ by
        obtain ⟨ξ, hξ, hβξ⟩ := hu β hβ
        exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hYW hξ, fun i hi hr ↦ ZFSet.mem_sep.mpr ⟨hi, ξ, hξ, hr⟩⟩, hβξ⟩
      refine ⟨e, he, fun i hi ↦ ?_⟩
      obtain ⟨ξ, hξ, hri⟩ := hcov i hi
      exact (ZFSet.mem_sep.mp ((ZFSet.mem_sep.mp hξ).2 i (hE e he hi) hri)).2
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact catches_limit hα h0 hlim h0α hK hKc hKα hcof hG fun β hβ h0 hK ↦ (ih' β hβ h0 hK).1

/-- The relation used at every stage has a countable colouring or settles relations with values in
`I`. -/
@[expose] def Mild (B : Book M) (I : ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      (∃ c ∈ (M.extend _ hK).carrier, Coloured (aleph1In M.carrier) (B.rel hβ K) c) ∨
      Settles (M.extend _ hK).carrier (aleph1In M.carrier) I (B.rel hβ K)

/-- If the rows of `r` catch `E` in the extension by the stage `β₀`, then they do so at all later
stages. -/
theorem catches_extend {I r E β₀ : ZFSet.{u}} (hI : I ∈ M.carrier)
    (hIc : IsCountableIn M.carrier I) (hB : B.Mild I) (hE : ∀ e ∈ E, e ⊆ I) (hβ₀ : B.Index β₀)
    {K₀ : Set ZFSet.{u}} (hK₀ : IsGeneric (B.poset hβ₀) K₀) (hr : r ∈ (M.extend _ hK₀).carrier)
    (h : Catches (aleph1In M.carrier) r E (M.extend _ hK₀).carrier) (α : ZFSet.{u}) :
    β₀ ⊆ α → ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G, B.res G β₀ = K₀ →
      Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier :=
  catches_extend_of_succ hI hIc hE hβ₀ hK₀ hr (fun β hβ hgood _ hG hK _ h ↦
    (hB β hβ hgood _ hK).imp (fun ⟨_, hc, hcol⟩ ↦ catches_succ hβ hgood hG hK hc hcol h) id) h α

end Book

end TopologyByExample.Forcing
