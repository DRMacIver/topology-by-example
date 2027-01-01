/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Shift
public import TopologyByExample.Forcing.HechlerSplitting.TestSets
public import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.FilterMiller.Coding
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Colours of stages in a named set: the successor step

Consider an iteration of Hechler forcing with prescribed codes, a name of a set of natural
numbers and an injective function `b` from the natural numbers to the stages such that shifts at
the stage `b j` do not change whether `j` belongs to the set. If the set is infinite then it
contains arbitrarily large `j` such that `b j` has a prescribed colour. For a successor stage this
is proved by the test sets for Hechler forcing: they have names for the previous stage, and shifts
at `b j` do not change whether `j` belongs to them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

namespace Book

variable {M : CTM.{u}} {B : Book M} {C E b c n α β γ δ p j ξ s t : ZFSet.{u}}
  {G G' K K' : Set ZFSet.{u}}

/-- Some extension of `K` with the last value `ξ` puts `j` into the set with the name `E`. -/
private def Comp (B : Book M) (E β : ZFSet.{u}) (K : Set ZFSet.{u}) (j ξ : ZFSet.{u}) : Prop :=
  ∃ r ∈ fsDomain M.carrier (insert β β), (restrict r β ∈ K ∧ ZFSet.pair r j ∈ E) ∧
    ∃ η ∈ aleph1In M.carrier, ZFSet.pair η ξ ∈ B.relAt β K ∧
      ∀ ζ ∈ aleph1In M.carrier, ZFSet.pair β ζ ∈ r → ZFSet.pair η ζ ∈ B.relAt β K

/-- The element `ξ` codes a condition with the first coordinate `t`. -/
private def StemAt (B : Book M) (C β : ZFSet.{u}) (K : Set ZFSet.{u}) (ξ t : ZFSet.{u}) : Prop :=
  ∀ v ∈ natSeqs.{u}, ∀ n ∈ aleph1In M.carrier,
    ZFSet.pair (ZFSet.pair (ZFSet.pair v ∅) ∅) n ∈ C → (ZFSet.pair ξ n ∈ B.relAt β K ↔ v ⊆ t)

/-- No condition with the first coordinate `t` excludes `j`. -/
private def OpenAt (B : Book M) (C E β : ZFSet.{u}) (K : Set ZFSet.{u}) (t j : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ aleph1In M.carrier, B.StemAt C β K ξ t → B.Comp E β K j ξ

private theorem stemAt_iff {N : Set ZFSet.{u}} [TransitiveModel N] {e φ : ZFSet.{u}}
    (he : IsCodedCopy N (aleph1In M.carrier) C (B.relAt β K) e) (hξ : ξ ∈ aleph1In M.carrier)
    (hs : s ∈ natSeqs.{u}) (ht : t ∈ natSeqs.{u}) (hφ : φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u})
    (hc : ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) : B.StemAt C β K ξ t ↔ s = t := by
  constructor
  · intro h
    have key (v : ZFSet.{u}) (hv : v ∈ natSeqs.{u}) : v ⊆ s ↔ v ⊆ t := by
      obtain ⟨n, hn, hnC⟩ := he.total_code _ (ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hv, empty_mem_finSeqs_omega⟩, ZFSet.omega_zero⟩)
      exact (he.stem hξ hs hφ hc hv hn hnC).symm.trans (h v hv n hn hnC)
    exact ((key s hs).mp fun _ h ↦ h).antisymm ((key t ht).mpr fun _ h ↦ h)
  · rintro rfl v hv n hn hnC
    exact he.stem hξ hs hφ hc hv hn hnC

private theorem comp_iff (h : B.IsCoded C) (hβ : β ∈ aleph2In M.carrier)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) K) (hξ : ξ ∈ aleph1In M.carrier) :
    B.Comp E β K j ξ ↔ ∃ G, IsGeneric (B.poset (B.index_succ hβ)) G ∧ B.res G β = K ∧
      ξ ∈ B.coord G β ∧ (∃ p ∈ G, ZFSet.pair p j ∈ E) := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  constructor
  · rintro ⟨r, hr, ⟨hrK, hrE⟩, η, hη, hle, hall⟩
    have hq := insert_mem_domain B hβ (hK.subset hK.one_mem) hη
    obtain ⟨G, hG, hqG, hres⟩ := exists_extend hi hil (subset_insert_self β) hK hq
      (by rw [restrict_insert B hβ (hK.subset hK.one_mem) hη hq]; exact hK.one_mem)
    have hg := coord_isGenericSet hβ (h.good β hβ) hG
    rw [hres] at hg
    have hηG : η ∈ B.coord G β := mem_coord.mpr ⟨hη, _, hqG, ZFSet.mem_insert _ _⟩
    refine ⟨G, hG, hres, hg.up η hηG ξ hle, r, mem_of_top hβ hG hr
      (show restrict r β ∈ B.res G β from hres ▸ hrK).1 fun ζ hζ ↦ ?_, hrE⟩
    exact hg.up η hηG ζ (hall ζ (pair_mem_condition hi hr hζ).2.1 hζ)
  · rintro ⟨G, hG, hres, hξG, r, hr, hrE⟩
    have hg := coord_isGenericSet hβ (h.good β hβ) hG
    rw [hres] at hg
    obtain ⟨η, hη, h1, h2⟩ : ∃ η ∈ B.coord G β, ZFSet.pair η ξ ∈ B.rel hβ K ∧
        ∀ ζ, ZFSet.pair β ζ ∈ r → ZFSet.pair η ζ ∈ B.rel hβ K := by
      by_cases hd : β ∈ dom r
      · obtain ⟨ζ, hζ⟩ := mem_dom.mp hd
        have hc := pair_mem_condition hi (hG.subset hr) hζ
        obtain ⟨η, hη, h1, h2⟩ := hg.dir ξ hξG ζ (mem_coord.mpr ⟨hc.2.1, r, hr, hζ⟩)
        refine ⟨η, hη, h1, fun ζ' hζ' ↦ ?_⟩
        rwa [((mem_fsDomain (B.index_mem hi)).mp (hG.subset hr)).2.2.1.2 _ _ _ hζ' hζ]
      · exact ⟨ξ, hξG, (rel_isPre hβ (h.good β hβ) hK).refl ξ hξ,
          fun ζ hζ ↦ (hd (mem_dom.mpr ⟨ζ, hζ⟩)).elim⟩
    exact ⟨r, hG.subset hr, ⟨hres ▸ restrict_mem_res hi hil (subset_insert_self β) hG hr, hrE⟩, η,
      hg.sub hη,
      h1, fun ζ _ hζ ↦ h2 ζ hζ⟩

/-- Shifts at `b j` do not change whether `j` is excluded by a condition with a given first
coordinate. -/
private theorem openAt_shift (h : B.IsCoded C) (hβ : β ∈ aleph2In M.carrier)
    (hinv : B.Invariant C b E (B.index_succ hβ)) (hj : j ∈ ZFSet.omega.{u})
    (hjγ : ZFSet.pair j γ ∈ b) (hγ : γ ∈ β) (hK : IsGeneric (B.poset (B.index_lt hβ)) K)
    (hK' : IsGeneric (B.poset (B.index_lt hβ)) K') (hsh : B.Shift C γ β K K')
    (ho : B.OpenAt C E β K t j) : B.OpenAt C E β K' t j := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hO := B.index_ordinal hil
  intro ξ' hξ' hst
  have hee := hsh.twin.ext_eq β (ZFSet.mem_insert _ _) fun x hx ↦ by
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    exacts [hγ, hO.isTransitive _ hγ hx]
  rw [res_self hil hK, res_self hil hK'] at hee
  have := ext_model hil hK
  obtain ⟨e, -, he⟩ := h.copy' hβ hK rfl
  obtain ⟨e', -, he'⟩ := h.copy' hβ hK' hee.symm
  obtain ⟨ξ, hξ, hs⟩ := exists_sameCode he' he hξ'
  have hst' : B.StemAt C β K ξ t := fun v hv n hn hnC ↦
    (hs n (mem_ran.mpr ⟨_, hnC⟩)).symm.trans (hst v hv n hn hnC)
  obtain ⟨G, hG, hres, hξG, hr⟩ := (comp_iff h hβ hK hξ).mp (ho ξ hξ hst')
  obtain ⟨G', hG', hres', ht⟩ := exists_twin_succ h hβ hG hK' (hres ▸ hee)
  refine (comp_iff h hβ hK' hξ').mpr ⟨G', hG', hres', ?_,
    hinv j hj γ hjγ (subset_insert_self β hγ) G G' hG hG'
    (.glue hi hil (subset_insert_self β) hγ hG hG'
      (by rwa [hres, hres']) ht) hr⟩
  refine (ht.same β (ZFSet.mem_insert _ _) (fun _ h ↦ h) ξ hξ ξ' hξ' ?_).mp hξG
  rw [hres, hres']
  exact hs.symm

/-- The numbers excluded at no sequence of one set and at all sequences of another set have a
name for the previous stage. -/
private theorem exists_openAt_name (h : B.IsCoded C) (hβ : β ∈ aleph2In M.carrier)
    (hE : E ∈ M.carrier) {N₁ N₂ : ZFSet.{u}} (h1 : N₁ ∈ M.carrier) (h2 : N₂ ∈ M.carrier) :
    ∃ E' ∈ M.carrier, ∀ K, IsGeneric (B.poset (B.index_lt hβ)) K → ∀ j ∈ ZFSet.omega.{u},
      (Reads E' K j ↔ ∃ s ∈ N₁, B.OpenAt C E β K s j ∧ ∀ t ∈ N₂, ¬ B.OpenAt C E β K t j) := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hβM := B.index_mem hil
  have hO := aleph1In_mem (M := M.carrier)
  have hC := h.mem
  obtain ⟨F, hFM, hF⟩ := exists_flat B hi
  obtain ⟨P, hP⟩ : ∃ P, P = fsDomain M.carrier (insert β β) := ⟨_, rfl⟩
  have hPM : P ∈ M.carrier := hP ▸ fsDomain_mem (B.index_mem hi)
  have hβi := ZFSet.mem_insert β β
  -- ground model sets that make the formula simple
  let F₁ := ZFSet.sep (fun z ↦ ∃ ξ ∈ aleph1In M.carrier, ∃ n ∈ aleph1In M.carrier, ∃ t ∈ P,
    z = ZFSet.pair ξ (ZFSet.pair n t) ∧ ZFSet.pair (ZFSet.pair (ZFSet.pair β ξ) n) t ∈ F)
      (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod (aleph1In M.carrier) P))
  have hF₁ : F₁ ∈ M.carrier := sep_mem_of_definable (by zfdef) (prod_mem hO (prod_mem hO hPM))
  have hF₁m {ξ n t : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (hn : n ∈ aleph1In M.carrier) :
      ZFSet.pair ξ (ZFSet.pair n t) ∈ F₁ ↔
        t ∈ fsDomain M.carrier β ∧ t ∈ apply (apply B.f β) (ZFSet.pair ξ n) := by
    rw [← hF β hβi ξ hξ n hn t]
    constructor
    · intro hz
      obtain ⟨-, ξ', -, n', -, t', -, he, hz⟩ := ZFSet.mem_sep.mp hz
      simp only [ZFSet.pair_inj] at he
      obtain ⟨rfl, rfl, rfl⟩ := he
      exact hz
    · intro hz
      have ht : t ∈ P := hP ▸ domain_mono hi hil (subset_insert_self β)
        ((hF β hβi ξ hξ n hn t).mp hz).1
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.pair_mem_prod.mpr ⟨hn, ht⟩⟩,
        ξ, hξ, n, hn, t, ht, rfl, hz⟩
  let E₁ := ZFSet.sep (fun z ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ r ∈ P, ∃ u ∈ fsDomain M.carrier β,
    z = ZFSet.pair j (ZFSet.pair r u) ∧ u = restrict r β ∧ ZFSet.pair r j ∈ E)
      (ZFSet.prod ZFSet.omega (ZFSet.prod P (fsDomain M.carrier β)))
  have hE₁ : E₁ ∈ M.carrier := by
    have h3 := fsDomain_mem hβM
    exact sep_mem_of_definable (by zfdef) (prod_mem omega_mem (prod_mem hPM h3))
  have hE₁m {j r u : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) (hr : r ∈ P) :
      ZFSet.pair j (ZFSet.pair r u) ∈ E₁ ↔ u = restrict r β ∧ ZFSet.pair r j ∈ E := by
    constructor
    · intro hz
      obtain ⟨-, j', -, r', -, u', -, he, hz⟩ := ZFSet.mem_sep.mp hz
      simp only [ZFSet.pair_inj] at he
      obtain ⟨rfl, rfl, rfl⟩ := he
      exact hz
    · rintro ⟨rfl, hz⟩
      have hu := restrict_mem_domain hi hil (subset_insert_self β) (hP ▸ hr)
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, ZFSet.pair_mem_prod.mpr ⟨hr, hu⟩⟩,
        j, hj, r, hr, _, hu, rfl, rfl, hz⟩
  let T₁ := ZFSet.sep (fun z ↦ ∃ r ∈ P, ∃ ζ ∈ aleph1In M.carrier, z = ZFSet.pair r ζ ∧
    ZFSet.pair β ζ ∈ r) (ZFSet.prod P (aleph1In M.carrier))
  have hT₁ : T₁ ∈ M.carrier := sep_mem_of_definable (by zfdef) (prod_mem hPM hO)
  have hT₁m {r ζ : ZFSet.{u}} (hr : r ∈ P) (hζ : ζ ∈ aleph1In M.carrier) :
      ZFSet.pair r ζ ∈ T₁ ↔ ZFSet.pair β ζ ∈ r := by
    constructor
    · intro hz
      obtain ⟨-, r', -, ζ', -, he, hz⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hz
    · exact fun hz ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hζ⟩, r, hr, ζ, hζ, rfl, hz⟩
  let V₁ := ZFSet.sep (fun z ↦ ∃ v ∈ natSeqs.{u}, ∃ n ∈ aleph1In M.carrier, z = ZFSet.pair v n ∧
    ZFSet.pair (ZFSet.pair (ZFSet.pair v ∅) ∅) n ∈ C) (ZFSet.prod natSeqs (aleph1In M.carrier))
  have hFS : natSeqs.{u} ∈ M.carrier := natSeqs_mem
  have hV₁ : V₁ ∈ M.carrier := by
    have h0 := empty_mem M.carrier
    exact sep_mem_of_definable (by zfdef) (prod_mem hFS hO)
  have hV₁m {v n : ZFSet.{u}} (hv : v ∈ natSeqs.{u}) (hn : n ∈ aleph1In M.carrier) :
      ZFSet.pair v n ∈ V₁ ↔ ZFSet.pair (ZFSet.pair (ZFSet.pair v ∅) ∅) n ∈ C := by
    constructor
    · intro hz
      obtain ⟨-, v', -, n', -, he, hz⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hz
    · exact fun hz ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hv, hn⟩, v, hv, n, hn, rfl, hz⟩
  have hT : PureFormula.{u} (fun _ ρ ↦ ∃ s ∈ ρ 9,
      (∀ ξ ∈ ρ 2, (∀ v ∈ ρ 7, ∀ n ∈ ρ 2, ZFSet.pair v n ∈ ρ 8 →
          ((∃ t ∈ ρ 1, ZFSet.pair ξ (ZFSet.pair n t) ∈ ρ 6) → v ⊆ s) ∧
          (v ⊆ s → ∃ t ∈ ρ 1, ZFSet.pair ξ (ZFSet.pair n t) ∈ ρ 6)) →
        ∃ r ∈ ρ 3, (∃ u ∈ ρ 1, ZFSet.pair (ρ 0) (ZFSet.pair r u) ∈ ρ 4) ∧
          ∃ η ∈ ρ 2, (∃ t ∈ ρ 1, ZFSet.pair η (ZFSet.pair ξ t) ∈ ρ 6) ∧
            ∀ ζ ∈ ρ 2, ZFSet.pair r ζ ∈ ρ 5 →
              ∃ t ∈ ρ 1, ZFSet.pair η (ZFSet.pair ζ t) ∈ ρ 6) ∧
      ∀ s ∈ ρ 10, ¬ ∀ ξ ∈ ρ 2, (∀ v ∈ ρ 7, ∀ n ∈ ρ 2, ZFSet.pair v n ∈ ρ 8 →
          ((∃ t ∈ ρ 1, ZFSet.pair ξ (ZFSet.pair n t) ∈ ρ 6) → v ⊆ s) ∧
          (v ⊆ s → ∃ t ∈ ρ 1, ZFSet.pair ξ (ZFSet.pair n t) ∈ ρ 6)) →
        ∃ r ∈ ρ 3, (∃ u ∈ ρ 1, ZFSet.pair (ρ 0) (ZFSet.pair r u) ∈ ρ 4) ∧
          ∃ η ∈ ρ 2, (∃ t ∈ ρ 1, ZFSet.pair η (ZFSet.pair ξ t) ∈ ρ 6) ∧
            ∀ ζ ∈ ρ 2, ZFSet.pair r ζ ∈ ρ 5 →
              ∃ t ∈ ρ 1, ZFSet.pair η (ZFSet.pair ζ t) ∈ ρ 6) := by
    open CanjarIteration in pure_terms
  obtain ⟨E', hE', -, hEt⟩ := exists_forcing_relation M (B.poset hil) (names := [])
    (consts := [aleph1In M.carrier, P, E₁, T₁, F₁, natSeqs, V₁, N₁, N₂]) hT omega_mem (by simp) (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro x (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl) <;> assumption)
  refine ⟨E', hE', fun K hK j hj ↦ (hEt K hK j hj).symm.trans ?_⟩
  have hrel {ξ n : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (hn : n ∈ aleph1In M.carrier) :
      (∃ t ∈ B.gset β K, ZFSet.pair ξ (ZFSet.pair n t) ∈ F₁) ↔
        ZFSet.pair ξ n ∈ B.relAt β K := by
    rw [relAt, mem_fsEvalRel]
    constructor
    · rintro ⟨t, htK, ht⟩
      exact ⟨hξ, hn, t, ((hF₁m hξ hn).mp ht).2, htK⟩
    · rintro ⟨-, -, t, ht, htK⟩
      exact ⟨t, htK, (hF₁m hξ hn).mpr ⟨hK.subset ((mem_gset hil hK).mp htK), ht⟩⟩
  have hopen (s : ZFSet.{u}) : (∀ ξ ∈ aleph1In M.carrier,
      (∀ v ∈ natSeqs.{u}, ∀ n ∈ aleph1In M.carrier, ZFSet.pair v n ∈ V₁ →
          ((∃ t ∈ B.gset β K, ZFSet.pair ξ (ZFSet.pair n t) ∈ F₁) → v ⊆ s) ∧
          (v ⊆ s → ∃ t ∈ B.gset β K, ZFSet.pair ξ (ZFSet.pair n t) ∈ F₁)) →
        ∃ r ∈ P, (∃ u ∈ B.gset β K, ZFSet.pair j (ZFSet.pair r u) ∈ E₁) ∧
          ∃ η ∈ aleph1In M.carrier, (∃ t ∈ B.gset β K, ZFSet.pair η (ZFSet.pair ξ t) ∈ F₁) ∧
            ∀ ζ ∈ aleph1In M.carrier, ZFSet.pair r ζ ∈ T₁ →
              ∃ t ∈ B.gset β K, ZFSet.pair η (ZFSet.pair ζ t) ∈ F₁) ↔ B.OpenAt C E β K s j := by
    refine forall₂_congr fun ξ hξ ↦ imp_congr ?_ ?_
    · refine forall₂_congr fun v hv ↦ forall₂_congr fun n hn ↦ ?_
      rw [hV₁m hv hn, hrel hξ hn, ← iff_iff_implies_and_implies]
    · rw [Comp, ← hP]
      refine exists_congr fun r ↦ and_congr_right fun hr ↦ and_congr ?_ ?_
      · constructor
        · rintro ⟨u, hu, hz⟩
          obtain ⟨rfl, hz'⟩ := (hE₁m hj hr).mp hz
          exact ⟨(mem_gset hil hK).mp hu, hz'⟩
        · exact fun ⟨hu, hz⟩ ↦ ⟨_, (mem_gset hil hK).mpr hu, (hE₁m hj hr).mpr ⟨rfl, hz⟩⟩
      · refine exists_congr fun η ↦ and_congr_right fun hη ↦ and_congr (hrel hη hξ) ?_
        exact forall₂_congr fun ζ hζ ↦ imp_congr (hT₁m hr hζ) (hrel hη hζ)
  exact exists_congr fun s ↦ and_congr_right fun _ ↦ and_congr (hopen s)
    (forall₂_congr fun s _ ↦ not_congr (hopen s))

/-- If each element of a generic filter has extensions that put large numbers into a set, then this
is true for all extensions of some element of the filter. -/
private theorem exists_infinite_below {N : Set ZFSet.{u}} [TransitiveModel N]
    {O R g Pos : ZFSet.{u}} (hpre : IsPre O R) (hON : O ∈ N) (hRN : R ∈ N) (hPos : Pos ∈ N)
    (hg : IsGenericSet N O R g) (hinf : ∀ ξ ∈ g, ∀ m ∈ ZFSet.omega.{u}, ∃ η ∈ O,
      ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos) :
    ∃ ξ₀ ∈ g, ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hD : ZFSet.sep (fun ξ ↦ (∃ m ∈ ZFSet.omega.{u}, ∀ η ∈ O, ZFSet.pair η ξ ∈ R →
      ∀ j ∈ ZFSet.omega.{u}, m ∈ j → ZFSet.pair j η ∉ Pos) ∨ ∀ η ∈ O, ZFSet.pair η ξ ∈ R →
      ¬ ∃ m ∈ ZFSet.omega.{u}, ∀ θ ∈ O, ZFSet.pair θ η ∈ R →
        ∀ j ∈ ZFSet.omega.{u}, m ∈ j → ZFSet.pair j θ ∉ Pos) O ∈ N :=
    sep_mem_of_definable (by zfdef) hON
  obtain ⟨ξ₀, hξ₀, hξD⟩ := hg.meets _ hD fun ξ hξ ↦ by
    by_cases hc : ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ m ∈ ZFSet.omega.{u}, ∀ θ ∈ O,
        ZFSet.pair θ η ∈ R → ∀ j ∈ ZFSet.omega.{u}, m ∈ j → ZFSet.pair j θ ∉ Pos
    · obtain ⟨η, hη, h1, h2⟩ := hc
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, .inl h2⟩, h1⟩
    · exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, .inr fun η hη h1 h2 ↦ hc ⟨η, hη, h1, h2⟩⟩,
        hpre.refl ξ hξ⟩
  refine ⟨ξ₀, hξ₀, ?_⟩
  rcases (ZFSet.mem_sep.mp hξD).2 with ⟨m, hm, hno⟩ | hall
  · obtain ⟨η, hη, h1, j, hj, hmj, h2⟩ := hinf ξ₀ hξ₀ m hm
    exact (hno η hη h1 j hj hmj h2).elim
  · intro ξ hξ m hm
    have := hall ξ (hpre.left hξ) hξ
    push Not at this
    obtain ⟨η, hη, h1, j, hj, hmj, h2⟩ := this m hm
    exact ⟨η, h1, j, hj, hmj, h2⟩

/-- The property of a stage gives the property of the next stage. -/
theorem Coloured.succ (h : B.IsCoded C) (hn : IsFirst M C n) (hb : b ∈ M.carrier)
    (hc : c ∈ M.carrier) (hbi : ∀ i j β, ZFSet.pair i β ∈ b → ZFSet.pair j β ∈ b → i = j)
    (hbd : ∀ j β, ZFSet.pair j β ∈ b → j ∈ ZFSet.omega.{u})
    (hβ : β ∈ aleph2In M.carrier) (ih : B.Coloured C n b c β) :
    B.Coloured C n b c (insert β β) := by
  intro hi E hE hinv G hG hinf m₀ hm₀
  have hil := B.index_lt hβ
  have hs := subset_insert_self β
  have hK := res_generic hi hil hs hG
  obtain ⟨K, hKe⟩ : ∃ K, K = B.res G β := ⟨_, rfl⟩
  rw [← hKe] at hK
  have := ext_model hil hK
  have hMN := subset_ext hil hK
  obtain ⟨e, heN, he⟩ := h.copy' hβ hK rfl
  have hpre := rel_isPre hβ (h.good β hβ) hK
  have hg := coord_isGenericSet hβ (h.good β hβ) hG
  rw [← hKe] at hg
  obtain ⟨R, hR⟩ : ∃ R, R = B.rel hβ K := ⟨_, rfl⟩
  have hRN : R ∈ B.ext β K := hR ▸ rel_mem_ext hβ hK
  have hRa : B.relAt β K = R := hR.symm
  rw [← hR] at he hpre hg
  obtain ⟨k, hk⟩ : ∃ k, k = B.gset β K := ⟨_, rfl⟩
  have hkN : k ∈ B.ext β K := hk ▸ gset_mem_ext hil hK
  have hkm {p : ZFSet.{u}} : p ∈ k ↔ p ∈ K := hk ▸ mem_gset hil hK
  obtain ⟨P, hP⟩ : ∃ P, P = fsDomain M.carrier (insert β β) := ⟨_, rfl⟩
  have hPN : P ∈ B.ext β K := hP ▸ hMN (fsDomain_mem (B.index_mem hi))
  obtain ⟨O, hO⟩ : ∃ O, O = aleph1In M.carrier := ⟨_, rfl⟩
  have hON : O ∈ B.ext β K := hO ▸ hMN aleph1In_mem
  rw [← hO] at he hpre hg
  have hEN := hMN hE
  have hβN := hMN (B.index_mem hil)
  have hbN := hMN hb
  have hcN := hMN hc
  have hnN := hMN (trans (aleph1In_mem (M := M.carrier)) hn.mem)
  have hω : ZFSet.omega.{u} ∈ B.ext β K := omega_mem
  -- a bound after which the number of the last stage does not occur
  obtain ⟨m, hm, hmm₀, hmβ⟩ : ∃ m ∈ ZFSet.omega.{u}, m₀ ⊆ m ∧
      ∀ j, ZFSet.pair j β ∈ b → m ∉ j := by
    by_cases hj : ∃ j, ZFSet.pair j β ∈ b
    · obtain ⟨j, hj⟩ := hj
      refine ⟨m₀ ∪ j, union_mem_omega hm₀ (hbd _ _ hj), fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
        fun j' hj' hmem ↦ ?_⟩
      obtain rfl := hbi _ _ _ hj hj'
      exact ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (.inr hmem))
    · exact ⟨m₀, hm₀, fun _ h ↦ h, fun j hj' ↦ (hj ⟨j, hj'⟩).elim⟩
  let Pos := ZFSet.sep (fun z ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ ξ ∈ O, z = ZFSet.pair j ξ ∧
    ∃ r ∈ P, (restrict r β ∈ k ∧ ZFSet.pair r j ∈ E) ∧
      ∀ ζ ∈ O, ZFSet.pair β ζ ∈ r → ZFSet.pair ξ ζ ∈ R) (ZFSet.prod ZFSet.omega O)
  have hPos : Pos ∈ B.ext β K := sep_mem_of_definable (by zfdef) (prod_mem hω hON)
  have hPosm {j ξ : ZFSet.{u}} : ZFSet.pair j ξ ∈ Pos ↔ j ∈ ZFSet.omega.{u} ∧ ξ ∈ O ∧
      ∃ r ∈ P, (restrict r β ∈ k ∧ ZFSet.pair r j ∈ E) ∧
        ∀ ζ ∈ O, ZFSet.pair β ζ ∈ r → ZFSet.pair ξ ζ ∈ R := by
    constructor
    · intro hz
      obtain ⟨-, j', hj', ξ', hξ', he, hz⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hj', hξ', hz⟩
    · exact fun ⟨hj, hξ, hz⟩ ↦
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hξ⟩, j, hj, ξ, hξ, rfl, hz⟩
  let Neg := ZFSet.sep (fun z ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ ξ ∈ O, z = ZFSet.pair j ξ ∧
    ¬ ∃ r ∈ P, (restrict r β ∈ k ∧ ZFSet.pair r j ∈ E) ∧
      ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∀ ζ ∈ O, ZFSet.pair β ζ ∈ r → ZFSet.pair η ζ ∈ R)
        (ZFSet.prod ZFSet.omega O)
  have hNeg : Neg ∈ B.ext β K := sep_mem_of_definable (by zfdef) (prod_mem hω hON)
  have hNegm {j ξ : ZFSet.{u}} : ZFSet.pair j ξ ∈ Neg ↔ j ∈ ZFSet.omega.{u} ∧ ξ ∈ O ∧
      ¬ B.Comp E β K j ξ := by
    unfold Comp
    rw [hRa, ← hO, ← hP]
    simp only [← hkm]
    constructor
    · intro hz
      obtain ⟨-, j', hj', ξ', hξ', he, hz⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hj', hξ', hz⟩
    · exact fun ⟨hj, hξ, hz⟩ ↦
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hξ⟩, j, hj, ξ, hξ, rfl, hz⟩
  have hopen {t j : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) : Open (B.ext β K) O e Neg t j ↔
      j ∈ ZFSet.omega.{u} ∧ B.OpenAt C E β K t j := by
    have he' : IsCodedCopy (B.ext β K) (aleph1In M.carrier) C (B.relAt β K) e := by
      rwa [hRa, ← hO]
    refine open_iff.trans (and_congr_right fun hj ↦ ⟨fun ho ξ hξ hst ↦ ?_,
      fun ho ξ hξ φ hφ hc hneg ↦ (hNegm.mp hneg).2.2 (ho ξ (hO ▸ hξ)
        ((stemAt_iff he' (hO ▸ hξ) ht ht hφ hc).mpr rfl))⟩)
    obtain ⟨s, hs, φ, hφ, hc⟩ := he'.total ξ hξ
    obtain rfl := (stemAt_iff he' hξ hs ht hφ hc).mp hst
    by_contra hcomp
    exact ho ξ (hO ▸ hξ) φ hφ hc (hNegm.mpr ⟨hj, hO ▸ hξ, hcomp⟩)
  let a := ZFSet.sep (fun j ↦ ∀ γ ∈ β, ZFSet.pair j γ ∈ b →
    ((∃ q ∈ k, ZFSet.pair γ n ∈ q) ↔ c = ∅)) ZFSet.omega
  have haN : a ∈ B.ext β K := by
    have h0 := empty_mem (B.ext β K)
    exact sep_mem_of_definable (by zfdef) hω
  have ham {j : ZFSet.{u}} : j ∈ a ↔ j ∈ ZFSet.omega.{u} ∧ ∀ γ, ZFSet.pair j γ ∈ b → γ ∈ β →
      (n ∈ B.coord K γ ↔ c = ∅) := by
    refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ?_)
    simp only [mem_coord, hn.mem, true_and, hkm]
    exact ⟨fun h γ h1 h2 ↦ h γ h2 h1, fun h γ h1 h2 ↦ h γ h2 h1⟩
  -- the inductive hypothesis for the test sets
  have key {N₁ N₂ : ZFSet.{u}} (h1 : N₁ ∈ M.carrier) (h2 : N₂ ∈ M.carrier)
      {Q : ZFSet.{u} → Prop} (hQ : ∀ j ∈ ZFSet.omega.{u}, Q j ↔
        ∃ s ∈ N₁, B.OpenAt C E β K s j ∧ ∀ t ∈ N₂, ¬ B.OpenAt C E β K t j)
      (ho : Often Q) : Often fun j ↦ j ∈ a ∧ Q j := by
    obtain ⟨E', hE', hEm⟩ := exists_openAt_name h hβ hE h1 h2
    have hinv' : B.Invariant C b E' hil := fun j hj γ hjγ hγ L L' hL hL' hsh hr ↦ by
      obtain ⟨s, hs, h3, h4⟩ := (hEm L hL j hj).mp hr
      exact (hEm L' hL' j hj).mpr ⟨s, hs, openAt_shift h hβ hinv hj hjγ hγ hL hL' hsh h3,
        fun t ht h5 ↦ h4 t ht (openAt_shift h hβ hinv hj hjγ hγ hL' hL hsh.symm h5)⟩
    intro m hm
    obtain ⟨j, hj, hmj, h3, h4⟩ := ih hil E' hE' hinv' K hK (fun m hm ↦ by
      obtain ⟨j, hj, hmj, h3⟩ := ho m hm
      exact ⟨j, hj, hmj, (hEm K hK j hj).mpr ((hQ j hj).mp h3)⟩) m hm
    exact ⟨j, hj, hmj, ham.mpr ⟨hj, h4⟩, (hQ j hj).mpr ((hEm K hK j hj).mp h3)⟩
  have hFSM : natSeqs.{u} ∈ M.carrier := natSeqs_mem
  have haV : ∀ t ∈ natSeqs.{u}, Often (Open (B.ext β K) O e Neg t) →
      Often fun j ↦ j ∈ a ∧ Open (B.ext β K) O e Neg t j := fun t ht ↦
    key (N₁ := {t}) (N₂ := ∅) (singleton_mem (trans hFSM ht)) (empty_mem _) fun j hj ↦ by
      rw [hopen ht]
      exact ⟨fun h ↦ ⟨t, ZFSet.mem_singleton.mpr rfl, h.2, fun _ h ↦
        (ZFSet.notMem_empty _ h).elim⟩, fun ⟨s, hs, h, _⟩ ↦ ⟨hj, ZFSet.mem_singleton.mp hs ▸ h⟩⟩
  have haW : ∀ t ∈ natSeqs.{u}, ∀ m ∈ ZFSet.omega.{u}, Often (GapFrom (B.ext β K) O e Neg t m) →
      Often fun j ↦ j ∈ a ∧ GapFrom (B.ext β K) O e Neg t m j := fun t ht m hm ↦ by
    have htM := trans hFSM ht
    have hmM := trans (omega_mem (M := M.carrier)) hm
    have hN₁ :
        ZFSet.sep (fun s ↦ ∃ k ∈ ZFSet.omega.{u}, m ⊆ k ∧ s = snoc t k) natSeqs ∈ M.carrier := by
      have h1 : DefTerm M.carrier (fun ρ ↦ snoc t (ρ 0)) := .snoc (.const htM) (.var 0)
      exact sep_mem_of_definable (by zfdef [h1]) hFSM
    refine key hN₁ (N₂ := {t}) (singleton_mem htM) fun j hj ↦ ?_
    constructor
    · rintro ⟨k, hk, hmk, h1, h2⟩
      have hsn := snoc_mem_finSeqs ht hk
      refine ⟨_, ZFSet.mem_sep.mpr ⟨hsn, k, hk, hmk, rfl⟩, ((hopen hsn).mp h1).2, fun s hs h ↦ ?_⟩
      obtain rfl := ZFSet.mem_singleton.mp hs
      exact h2 ((hopen ht).mpr ⟨hj, h⟩)
    · rintro ⟨s, hs, h1, h2⟩
      obtain ⟨hs, k, hk, hmk, rfl⟩ := ZFSet.mem_sep.mp hs
      exact ⟨k, hk, hmk, (hopen hs).mpr ⟨hj, h1⟩,
        fun h ↦ h2 t (ZFSet.mem_singleton.mpr rfl) ((hopen ht).mp h).2⟩
  have hpm (j ξ η : ZFSet.{u}) (h1 : ZFSet.pair j ξ ∈ Pos) (h2 : ZFSet.pair η ξ ∈ R) :
      ZFSet.pair j η ∈ Pos := by
    obtain ⟨hj, hξ, r, hr, h3, h4⟩ := hPosm.mp h1
    exact hPosm.mpr ⟨hj, hpre.left h2, r, hr, h3, fun ζ hζ h5 ↦ hpre.trans _ _ _ h2 (h4 ζ hζ h5)⟩
  -- a condition below which the set is infinite
  obtain ⟨ξ₀, hξ₀, hex⟩ := exists_infinite_below hpre hON hRN hPos hg fun ξ₀ hξ₀ m hm ↦ by
    obtain ⟨j, hj, hmj, r, hr, hrE⟩ := hinf m hm
    obtain ⟨η, hη, h1, h2⟩ : ∃ η ∈ O, ZFSet.pair η ξ₀ ∈ R ∧
        ∀ ζ, ZFSet.pair β ζ ∈ r → ZFSet.pair η ζ ∈ R := by
      by_cases hd : β ∈ dom r
      · obtain ⟨ζ, hζ⟩ := mem_dom.mp hd
        have hc := pair_mem_condition hi (hG.subset hr) hζ
        obtain ⟨η, hη, h1, h2⟩ := hg.dir ξ₀ hξ₀ ζ (mem_coord.mpr ⟨hc.2.1, r, hr, hζ⟩)
        refine ⟨η, hg.sub hη, h1, fun ζ' hζ' ↦ ?_⟩
        rwa [((mem_fsDomain (B.index_mem hi)).mp (hG.subset hr)).2.2.1.2 _ _ _ hζ' hζ]
      · exact ⟨ξ₀, hg.sub hξ₀, hpre.refl ξ₀ (hg.sub hξ₀),
          fun ζ hζ ↦ (hd (mem_dom.mpr ⟨ζ, hζ⟩)).elim⟩
    exact ⟨η, hη, h1, j, hj, hmj, hPosm.mpr ⟨hj, hη, r, hP ▸ hG.subset hr,
      ⟨hkm.mpr (hKe ▸ restrict_mem_res hi hil hs hG hr), hrE⟩, fun ζ _ hζ ↦ h2 ζ hζ⟩⟩
  have hnp (j ξ : ZFSet.{u}) (h1 : ZFSet.pair j ξ ∈ Neg) : ZFSet.pair j ξ ∉ Pos := fun h2 ↦ by
    obtain ⟨hj, hξ, r, hr, h3, h4⟩ := hPosm.mp h2
    refine (hNegm.mp h1).2.2 ⟨r, hP ▸ hr, ⟨hkm.mp h3.1, h3.2⟩, ξ, hO ▸ hξ, ?_, fun ζ hζ h5 ↦ ?_⟩
    · exact hRa ▸ hpre.refl ξ hξ
    · exact hRa ▸ h4 ζ (hO ▸ hζ) h5
  have hnm (j ξ η : ZFSet.{u}) (h1 : ZFSet.pair j ξ ∈ Neg) (h2 : ZFSet.pair η ξ ∈ R) :
      ZFSet.pair j η ∈ Neg := by
    obtain ⟨hj, hξ, h3⟩ := hNegm.mp h1
    refine hNegm.mpr ⟨hj, hpre.left h2, fun ⟨r, hr, h4, θ, hθ, h5, h6⟩ ↦
      h3 ⟨r, hr, h4, θ, hθ, ?_, h6⟩⟩
    rw [hRa] at h5 ⊢
    exact hpre.trans _ _ _ h5 h2
  -- a condition in the generic filter decides a suitable number
  have hmN := trans hω hm
  have hξ₀N := trans hON (hg.sub hξ₀)
  have hD : ZFSet.sep (fun ξ ↦ (∃ j ∈ a, m ∈ j ∧ ZFSet.pair j ξ ∈ Pos) ∨
      ∀ η ∈ O, ZFSet.pair η ξ ∈ R → ZFSet.pair η ξ₀ ∉ R) O ∈ B.ext β K :=
    sep_mem_of_definable (by zfdef) hON
  obtain ⟨ξ, hξ, hξD⟩ := hg.meets _ hD fun ξ hξ ↦ by
    by_cases hcomp : ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ZFSet.pair η ξ₀ ∈ R
    swap
    · push Not at hcomp
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, .inr hcomp⟩, hpre.refl ξ hξ⟩
    obtain ⟨η, hη, h1, h2⟩ := hcomp
    obtain ⟨j, hj, hmj, h3⟩ := exists_mem_of_meets he.toIsCopy hON heN hNeg hnm hpm hnp hpre.sub hex
      haV haW h2 hm
    have h4 : B.Comp E β K j η := by
      by_contra h
      exact h3 (hNegm.mpr ⟨(ham.mp hj).1, hη, h⟩)
    obtain ⟨r, hr, h5, θ, hθ, h6, h7⟩ := h4
    rw [hRa] at h6 h7
    refine ⟨θ, ZFSet.mem_sep.mpr ⟨hO ▸ hθ, .inl ⟨j, hj, hmj, hPosm.mpr ⟨(ham.mp hj).1, hO ▸ hθ, r,
      hP ▸ hr, ⟨hkm.mpr h5.1, h5.2⟩, fun ζ hζ ↦ h7 ζ (hO ▸ hζ)⟩⟩⟩, hpre.trans _ _ _ h6 h1⟩
  rcases (ZFSet.mem_sep.mp hξD).2 with ⟨j, hj, hmj, hpos⟩ | hno
  swap
  · obtain ⟨η, hη, h1, h2⟩ := hg.dir ξ hξ ξ₀ hξ₀
    exact (hno η (hg.sub hη) h1 h2).elim
  obtain ⟨hjω, hcol⟩ := ham.mp hj
  obtain ⟨-, -, r, hr, h3, h4⟩ := hPosm.mp hpos
  have hrP : r ∈ fsDomain M.carrier (insert β β) := hP ▸ hr
  refine ⟨j, hjω, mem_of_subset_of_mem hm₀ hjω hmm₀ hmj, ⟨r, mem_of_top hβ hG hrP
    (hKe ▸ hkm.mp h3.1 : restrict r β ∈ B.res G β).1 fun ζ hζ ↦ ?_, h3.2⟩, fun γ hjγ hγ ↦ ?_⟩
  · exact hg.up ξ hξ ζ (h4 ζ (hO ▸ (pair_mem_condition hi hrP hζ).2.1) hζ)
  · rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
    · exact (hmβ j hjγ hmj).elim
    · rw [← coord_res hi hil hs hG hγ, ← hKe]
      exact hcol γ hjγ hγ

/-- **Colours of the stages in an infinite named set.** -/
theorem coloured (h : B.IsCoded C) (hn : IsFirst M C n) (hb : b ∈ M.carrier) (hc : c ∈ M.carrier)
    (hbf : ∀ j β β', ZFSet.pair j β ∈ b → ZFSet.pair j β' ∈ b → β = β')
    (hbi : ∀ i j β, ZFSet.pair i β ∈ b → ZFSet.pair j β ∈ b → i = j)
    (hbd : ∀ j β, ZFSet.pair j β ∈ b → j ∈ ZFSet.omega.{u}) (α : ZFSet.{u}) :
    B.Coloured C n b c α := by
  induction α using ZFSet.inductionOn with
  | h α ih =>
    by_cases hlim : ∀ β ∈ α, insert β β ∈ α
    · exact .limit h hn hb hc hbf hlim ih
    · push Not at hlim
      obtain ⟨β, hβ, hns⟩ := hlim
      intro hα
      obtain rfl := eq_succ_of_notMem (B.index_ordinal hα) hβ hns
      exact (Coloured.succ h hn hb hc hbi hbd (B.index_subset hα hβ) (ih β hβ)) hα

end Book

end TopologyByExample.Forcing
