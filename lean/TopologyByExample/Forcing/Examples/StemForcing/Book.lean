/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.StemForcing.Preorder
public import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Iteration.FiniteSupport.CentredStages
import TopologyByExample.Forcing.Iteration.FiniteSupport.FormulaBook
import TopologyByExample.Forcing.MartinAxiom.CentredColours
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The finite support iteration of the stem forcings

Over a model of `CH` there is a finite support iteration of length `ω₂` whose iterand at each stage
is the product of Mathias forcing with an ultrafilter and Hechler forcing, given as a preorder on
`ω₁`.

* `isSigmaCentredIn_of_isStemPreorder`: the poset is σ-centred.
* `IsStemIteration`: all iterands have the properties of this poset.
* `IsStemIteration.stageGood`: these iterands are used by the iteration, and they are σ-centred.
* `exists_stemForcing_book`: such an iteration exists over each model of `CH`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The conditions with a given stem form a centred set, and there are countably many stems. -/
theorem isSigmaCentredIn_of_isStemPreorder {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] (hMN : M ⊆ N) {e : ZFSet.{u}} (he : e ∈ M)
    (hes : IsSurjection (aleph1In M) (ZFSet.prod (ZFSet.prod (finSubsetsIn M ZFSet.omega)
      (finSeqs ZFSet.omega)) (aleph1In M)) e) (Q : ForcingPoset N) (hQ : Q.P = aleph1In M)
    (h : IsStemPreorder N (aleph1In M) (finSubsetsIn M ZFSet.omega) e Q.le) :
    IsSigmaCentredIn N Q := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hF := finSubsetsIn_mem (M := M) hW
  have hT := finSeqs_mem_of_mem (M := M) hW
  have hSM := prod_mem hF hT
  have hω := isCardinalIn_alephNatIn (M := M) 0
  obtain ⟨j, hj, hji⟩ : HasInjectionIn M (ZFSet.prod (finSubsetsIn M ZFSet.omega)
      (finSeqs ZFSet.omega)) ZFSet.omega :=
    hasInjectionIn_prod_of_bounds hW hω (fun _ h ↦ h) hF hT
      (hasInjectionIn_finSubsetsIn hW hW hω (fun _ h ↦ h) (hasInjectionIn_refl hW))
      (hasInjectionIn_finSeqs_card hW hω (fun _ h ↦ h) hT)
  have hc : ZFSet.pairSep (fun ξ n ↦ ∃ st ∈ ZFSet.prod (finSubsetsIn M ZFSet.omega)
      (finSeqs ZFSet.omega), ZFSet.pair st n ∈ j ∧ ∃ η ∈ aleph1In M,
        ZFSet.pair ξ (ZFSet.pair st η) ∈ e) (aleph1In M) ZFSet.omega ∈ M :=
    pairSep_mem (by zfdef) h1 hW
  refine isSigmaCentredIn_of_covering_colours (M := M) Q (hQ ▸ h1) (hMN hc) (fun p hp ↦ ?_)
    (centredColours_of_directed ⟨_, Q.one_mem_P⟩ (fun A hA ↦ ?_) ?_ ?_ fun n _ ξ hξ η hη h1 h2 ↦ ?_)
  · rw [hQ] at hp
    obtain ⟨y, hy, -⟩ := hes.1.2 p hp
    obtain ⟨st, hst, η, hη, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hes.1.1 hy)).2
    obtain ⟨n, hn, -⟩ := hji.1.2 st hst
    have hnω := (ZFSet.pair_mem_prod.mp (hji.1.1 hn)).2
    exact ⟨n, hnω, pair_mem_pairSep.mpr ⟨hp, hnω, st, hst, hn, η, hη, hy⟩⟩
  · obtain ⟨-, hAs, hAf⟩ := (mem_finSubsetsIn (hQ ▸ h1)).mp hA
    exact ⟨hAs, hAf.finite⟩
  · exact hQ ▸ h.2.1
  · exact hQ ▸ h.2.2.1
  · rw [hQ] at hξ hη ⊢
    obtain ⟨-, hn, st, hst, hstn, hξs⟩ := pair_mem_pairSep.mp h1
    obtain ⟨-, -, st', hst', hstn', hηs⟩ := pair_mem_pairSep.mp h2
    obtain rfl := hji.2 st' hst' st hst n hn hstn' hstn
    obtain ⟨ζ, hζ, hζs, h⟩ := h.2.2.2.2.1 st' hst ξ hξ η hη hξs hηs
    exact ⟨ζ, hζ, pair_mem_pairSep.mpr ⟨hζ, hn, st', hst, hstn, hζs⟩, h⟩

section

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- At each stage the iterand has the properties of the product of Mathias forcing with an
ultrafilter and Hechler forcing. The map `e` gives the stems of the conditions. -/
@[expose] def IsStemIteration (e : ZFSet.{u}) : Prop :=
  ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
    (hK : IsGeneric (fsIterPoset M.carrier book hb hbf α (ZFSet.mem_insert_of_mem _ hα)) K),
    IsStemPreorder (M.extend _ hK).carrier (aleph1In M.carrier)
      (finSubsetsIn M.carrier ZFSet.omega) e (fsEvalRel M.carrier (apply book α)
        (genericSet (fsIterPoset M.carrier book hb hbf α (ZFSet.mem_insert_of_mem _ hα)) K))

variable {M hb hbf}

/-- The iterands are used by the iteration, and they are σ-centred. -/
theorem IsStemIteration.stageGood {e : ZFSet.{u}} (h : IsStemIteration M hb hbf e)
    (he : e ∈ M.carrier) (hes : IsSurjection (aleph1In M.carrier)
      (ZFSet.prod (ZFSet.prod (finSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
        (aleph1In M.carrier)) e) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    ∃ hG : FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α),
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (fsIterPoset M.carrier book hb hbf α
        (ZFSet.mem_insert_of_mem _ hα)) K), IsSigmaCentredIn (M.extend _ hK).carrier
          (fsStagePoset M hb hbf (ZFSet.mem_insert_of_mem _ hα) (apply_mem_codomain hbf hα)
            hG.1 hK) :=
  fsIter_good_of_sigmaCentred M hb hbf hα fun K hK ↦
    have hp := h α hα K hK
    ⟨_, rfl, hp.2.1, hp.2.2.2.1, hp.2.2.1, fun Q hQ hQR ↦ isSigmaCentredIn_of_isStemPreorder
      (N := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem) he hes Q hQ (hQR ▸ hp)⟩

variable (M)

/-- Over each model of `CH` there is an iteration of the stem forcings. -/
theorem exists_stemForcing_book (hCH : CHIn M.carrier) {e : ZFSet.{u}} (he : e ∈ M.carrier)
    (hes : IsSurjection (aleph1In M.carrier)
      (ZFSet.prod (ZFSet.prod (finSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
        (aleph1In M.carrier)) e) (he0 : apply e ∅ = ZFSet.pair (ZFSet.pair ∅ ∅) ∅) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
      IsStemIteration M hb hbf e := by
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨φ, hφ⟩ := uniform_stemPreorderRaw.{u}.reindex fun | 0 => 0 | i + 1 => i + 2
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => aleph1In M.carrier | 1 => finSubsetsIn M.carrier ZFSet.omega | 2 => e
    | 3 => finSeqs ZFSet.omega | 4 => ZFSet.omega | _ => ∅
  have hσ : ∀ i, σ i ∈ M.carrier := fun
    | 0 => aleph1In_mem | 1 => finSubsetsIn_mem hW | 2 => he
    | 3 => finSeqs_mem_of_mem hW | 4 => hW | _ + 5 => empty_mem _
  have hr {P : ForcingPoset M.carrier} {K : Set ZFSet.{u}} (hK : IsGeneric P K) {R α : ZFSet.{u}}
      (hR : R ∈ (M.extend _ hK).carrier) (hα : α ∈ M.carrier) :
      Realize (M.extend _ hK).carrier φ (envCons R (envCons α σ)) ↔
        IsStemPreorder (M.extend _ hK).carrier (aleph1In M.carrier)
          (finSubsetsIn M.carrier ZFSet.omega) e R :=
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension P hK.one_mem
    hφ _ (envCons R (envCons α σ)) fun | 0 => hR | 1 => hs hα | _ + 2 => hs (hσ _)
  have key (N : CTM.{u}) (hs : M.carrier ⊆ N.carrier) (h1 : aleph1In N.carrier = aleph1In M.carrier)
      (hN : CHIn N.carrier) : ∃ R ∈ N.carrier, IsStemPreorder N.carrier (aleph1In M.carrier)
        (finSubsetsIn M.carrier ZFSet.omega) e R := by
    have hf : finSubsetsIn N.carrier ZFSet.omega = finSubsetsIn M.carrier ZFSet.omega :=
      ZFSet.ext fun s ↦ by
        refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
        · obtain ⟨h1, h2, h3⟩ := (mem_finSubsetsIn (hs hW)).mp h
          exact finSubset_mem_ground hW h1 h2 h3
        · obtain ⟨h1, h2, h3⟩ := (mem_finSubsetsIn hW).mp h
          exact (mem_finSubsetsIn (hs hW)).mpr ⟨hs h1, h2, isFiniteIn_of_finite (hs h1) h3.finite⟩
    obtain ⟨R, hR, hp⟩ := exists_isStemPreorder_of_ch hN (hs he) (by rwa [h1, hf]) he0
    exact ⟨R, hR, by rwa [h1, hf] at hp⟩
  obtain ⟨book, hb, hbf, h⟩ := (fsFrame M.carrier).exists_always_book (σ := σ)
    (Φ := fun T ρ ↦ Realize T φ ρ) ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩ hσ
    (fun book hb hbf α hα _ ↦ fsIter_hasCCC M hb hbf α (ZFSet.mem_insert_of_mem _ hα))
    fun book hb hbf α hα hc K hK ↦ by
      obtain ⟨R, hR, hp⟩ := key (M.extend _ hK) (subset_genericExtension _ hK.one_mem)
        (ccc_aleph1In_eq M _ hc hK) (fsIter_chIn M hb hbf hα hCH hK)
      exact ⟨R, hR, hp.1, (hr hK hR (trans aleph2In_mem hα)).mpr hp⟩
  exact ⟨book, hb, hbf, fun α hα K hK ↦ (hr hK (fsEvalRel_mem_ext (N := (M.extend _ hK).carrier)
    (subset_genericExtension _ hK.one_mem) (apply_mem_codomain hbf hα)
      (genericSet_mem_genericExtension _ hK.toIsFilter)) (trans aleph2In_mem hα)).mp
        ((h α hα).2 K hK)⟩

end

end TopologyByExample.Forcing
