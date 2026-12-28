/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Shift
import TopologyByExample.Forcing.Cichon.FourModels
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Random.AvoidanceDense
import TopologyByExample.Forcing.Random.AvoidanceMeasure
import TopologyByExample.Forcing.Random.Complement
import TopologyByExample.Forcing.Random.ExhaustionSequence
import TopologyByExample.Forcing.Random.NullAvoidance
import TopologyByExample.Forcing.Random.Predense
import TopologyByExample.Forcing.Random.Sierpinski
import TopologyByExample.Forcing.Random.Uniformity
import TopologyByExample.Forcing.RandomEscape.Support

/-!
# Countable supports for an iteration of Hechler forcing

A condition of the iteration uses names, which use further conditions. The countable families of
conditions closed under this operation give each condition a countable set of stages such that a
shift at any other stage does not change whether the condition belongs to the generic filter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

namespace Book

variable {M : CTM.{u}} {B : Book M} {C F I Y α β γ δ p q : ZFSet.{u}} {G G' : Set ZFSet.{u}}

/-- The family `Y` contains the conditions used by its members, where the set `F` contains all
relations of the iteration. -/
private def Closed (M : CTM.{u}) (F I Y : ZFSet.{u}) : Prop :=
  ∀ q ∈ Y, ∀ β ∈ aleph2In M.carrier, ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair β ξ ∈ q → ∀ n ∈ I,
    ∀ t ∈ fsDomain M.carrier (aleph2In M.carrier),
      ZFSet.pair (ZFSet.pair (ZFSet.pair β ξ) n) t ∈ F → t ∈ Y

/-- The set `F` contains all relations of the iteration. -/
private def IsFlat (B : Book M) (F : ZFSet.{u}) : Prop :=
  ∀ β ∈ aleph2In M.carrier, ∀ ξ ∈ aleph1In M.carrier, ∀ n ∈ aleph1In M.carrier, ∀ t,
    ZFSet.pair (ZFSet.pair (ZFSet.pair β ξ) n) t ∈ F ↔
      t ∈ fsDomain M.carrier β ∧ t ∈ apply (apply B.f β) (ZFSet.pair ξ n)

private theorem closed_def (hF : F ∈ M.carrier) (hI : I ∈ M.carrier) :
    Definable1 M.carrier (Closed M F I) := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have h3 := fsDomain_mem h2
  unfold Closed
  zfdef

/-- Every condition belongs to a countable closed family. -/
private theorem exists_closed (hF : F ∈ M.carrier) (hFl : B.IsFlat F) (hI : I ∈ M.carrier)
    (hIc : IsCountableIn M.carrier I) (hI1 : I ⊆ aleph1In M.carrier) :
    ∀ δ, B.Index δ → ∀ p ∈ fsDomain M.carrier δ,
      ∃ Y ∈ cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)),
        p ∈ Y ∧ Closed M F I Y := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  obtain ⟨P, hP⟩ : ∃ P, P = fsDomain M.carrier (aleph2In M.carrier) := ⟨_, rfl⟩
  have hPM : P ∈ M.carrier := hP ▸ fsDomain_mem h2
  have hcM := cntSubsetsIn_mem hPM
  have hcl := closed_def (M := M) hF hI
  rw [← hP]
  intro δ
  induction δ using ZFSet.inductionOn with
  | h δ ih =>
    intro hδ p hp
    have hpP : p ∈ P := hP ▸ domain_mono B.index_top hδ (B.index_subset hδ) hp
    obtain ⟨hpM, hps, hpf, hpc⟩ := (mem_fsDomain (B.index_mem hδ)).mp hp
    -- the conditions used by `p`
    have hpI : ZFSet.prod p I ∈ M.carrier := prod_mem hpM hI
    have hp0 : IsCountableIn M.carrier p := by
      have hd := isCountableIn_of_isFiniteIn (dom_mem hpM) hpc
      refine isCountableIn_of_hasInjectionIn hpM (dom_mem hpM) ⟨ZFSet.sep (fun z ↦ ∃ x ∈ p,
        ∃ y ∈ dom p, z = ZFSet.pair x y ∧ ∃ ξ ∈ aleph1In M.carrier, x = ZFSet.pair y ξ)
          (ZFSet.prod p (dom p)), ?_, ?_⟩ hd
      · have := dom_mem hpM
        exact sep_mem_of_definable (by zfdef) (prod_mem hpM this)
      · refine ⟨⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩, fun x _ x' _ y _ hx hx' ↦ ?_⟩
        · obtain ⟨β, -, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hps hx)
          have hβ := mem_dom.mpr ⟨ξ, hx⟩
          refine ⟨β, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hβ⟩, _, hx, β, hβ, rfl, ξ,
            hξ, rfl⟩, fun y hy ↦ ?_⟩
          obtain ⟨-, x', -, y', -, he, ξ', -, h⟩ := ZFSet.mem_sep.mp hy
          simp only [ZFSet.pair_inj] at he
          obtain ⟨rfl, rfl⟩ := he
          exact (ZFSet.pair_inj.mp h).1.symm
        · obtain ⟨-, a, ha, b, -, he, ξ, -, h⟩ := ZFSet.mem_sep.mp hx
          obtain ⟨-, a', ha', b', -, he', ξ', -, h'⟩ := ZFSet.mem_sep.mp hx'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
          subst h h'
          rw [hpf.2 _ _ _ ha ha']
    have hpIc := isCountableIn_prod hpM hI hp0 hIc
    obtain ⟨W, hW, hWp⟩ := RandomEscape.common_bound hPM hpI hpIc
      (R := fun z W ↦ ∀ t ∈ P, ZFSet.pair z t ∈ F → t ∈ W) (by zfdef)
      (fun _ _ _ h h' t ht hz ↦ h (h' t ht hz)) (by
        intro z hz
        obtain ⟨x, hx, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
        obtain ⟨β, hβ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hps hx)
        have hβ2 := B.index_subset hδ hβ
        have hrf := ((mem_funsIn (prod_mem h1 h1) (cntSubsetsIn_mem (fsDomain_mem h2))).mp
          (name_mem (B := B) hβ2)).2
        exact ⟨_, hP ▸ apply_mem_codomain hrf (ZFSet.pair_mem_prod.mpr ⟨hξ, hI1 hn⟩),
          fun t _ ht ↦ ((hFl β hβ2 ξ hξ n (hI1 hn) t).mp ht).2⟩)
    obtain ⟨hWM, hWP, hWc⟩ := (mem_cntSubsetsIn hPM).mp hW
    let T := ZFSet.sep (fun t ↦ ∃ z ∈ ZFSet.prod p I, ZFSet.pair z t ∈ F) W
    have hT : T ∈ M.carrier := sep_mem_of_definable (by zfdef) hWM
    have hTc : IsCountableIn M.carrier T :=
      isCountableIn_of_subset hT hWM ZFSet.sep_subset hWc
    have hR : Definable2 M.carrier (fun t Y ↦ ∃ Y' ∈ cntSubsetsIn M.carrier P, Y' ⊆ Y ∧ t ∈ Y' ∧
        Closed M F I Y') := by zfdef [hcl]
    obtain ⟨Z, hZ, hZT⟩ := RandomEscape.common_bound hPM hT hTc hR
      (fun _ _ _ h ⟨Y', h1, h2, h3⟩ ↦ ⟨Y', h1, h2.trans h, h3⟩) (by
        intro t ht
        obtain ⟨-, z, hz, htF⟩ := ZFSet.mem_sep.mp ht
        obtain ⟨x, hx, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
        obtain ⟨β, hβ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hps hx)
        have hβ2 := B.index_subset hδ hβ
        obtain ⟨Y, hY, htY, hYc⟩ := ih β hβ (B.index_of_mem hδ hβ) t
          ((hFl β hβ2 ξ hξ n (hI1 hn) t).mp htF).1
        exact ⟨Y, hY, Y, hY, fun _ h ↦ h, htY, hYc⟩)
    obtain ⟨hZM, hZP, hZc⟩ := (mem_cntSubsetsIn hPM).mp hZ
    let Y := ZFSet.sep (fun x ↦ ∃ Y' ∈ cntSubsetsIn M.carrier P, Y' ⊆ Z ∧ x ∈ Y' ∧
      Closed M F I Y') Z
    have hY : Y ∈ M.carrier := sep_mem_of_definable (by zfdef [hcl]) hZM
    have hp1 := singleton_mem hpM
    refine ⟨Y ∪ {p}, (mem_cntSubsetsIn hPM).mpr ⟨union_mem hY hp1, fun x hx ↦ ?_,
      isCountableIn_union hY hp1 (isCountableIn_of_subset hY hZM ZFSet.sep_subset hZc)
        (isCountableIn_singleton hpM)⟩,
      ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl)), ?_⟩
    · rcases ZFSet.mem_union.mp hx with hx | hx
      exacts [hZP (ZFSet.mem_sep.mp hx).1, ZFSet.mem_singleton.mp hx ▸ hpP]
    · intro q hq β hβ ξ hξ hqβ n hn t ht htF
      refine ZFSet.mem_union.mpr (.inl ?_)
      rcases ZFSet.mem_union.mp hq with hq | hq
      · obtain ⟨-, Y', hY', hYZ, hqY, hc⟩ := ZFSet.mem_sep.mp hq
        have := hc q hqY β hβ ξ hξ hqβ n hn t ht htF
        exact ZFSet.mem_sep.mpr ⟨hYZ this, Y', hY', hYZ, this, hc⟩
      · obtain rfl := ZFSet.mem_singleton.mp hq
        have hz := ZFSet.pair_mem_prod.mpr ⟨hqβ, hn⟩
        have htT : t ∈ T := ZFSet.mem_sep.mpr ⟨hWp _ hz t (hP ▸ ht) htF, _, hz, htF⟩
        obtain ⟨Y', hY', hYZ, htY, hc⟩ := hZT t htT
        exact ZFSet.mem_sep.mpr ⟨hYZ htY, Y', hY', hYZ, htY, hc⟩

/-- A shift at a stage not used by a closed family does not change which of its members belong to
the generic filter. -/
private theorem mem_of_shift (hFl : B.IsFlat F)
    (hY : Closed M F (ran C) Y) (hG : IsGeneric (B.poset B.index_top) G)
    (hG' : IsGeneric (B.poset B.index_top) G') (hβ : β ∈ aleph2In M.carrier)
    (hsh : B.Shift C β (aleph2In M.carrier) G G')
    (hno : ∀ q ∈ Y, ∀ ξ, ZFSet.pair β ξ ∉ q) :
    ∀ δ, B.Index δ → ∀ q ∈ Y, q ∈ fsDomain M.carrier δ → (q ∈ G ↔ q ∈ G') := by
  have hO := isOrdinal_aleph2In (M := M.carrier)
  intro δ
  induction δ using ZFSet.inductionOn with
  | h δ ih =>
    intro hδ q hq hqδ
    have hqP := domain_mono B.index_top hδ (B.index_subset hδ) hqδ
    rw [mem_iff_coord B.index_top hG hqP, mem_iff_coord B.index_top hG' hqP]
    refine forall₂_congr fun γ ξ ↦ imp_congr_right fun hγξ ↦ ?_
    obtain ⟨hγδ, hξ, -⟩ := pair_mem_condition hδ hqδ hγξ
    have hγ := B.index_subset hδ hγδ
    have hγi := B.index_lt hγ
    have hγs := B.index_subset hγi
    have hK := res_generic B.index_top hγi hγs hG
    have hK' := res_generic B.index_top hγi hγs hG'
    rcases (hO.mem hγ).mem_trichotomous (hO.mem hβ) with h | rfl | h
    · have hβi := B.index_lt hβ
      rw [← coord_res B.index_top hβi (B.index_subset hβi) hG h, hsh.res_eq,
        coord_res B.index_top hβi (B.index_subset hβi) hG' h]
    · exact (hno q hq ξ hγξ).elim
    · refine hsh.twin.same γ hγ (fun x hx ↦ ?_) ξ hξ ξ hξ fun n hn ↦ ?_
      · rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
        exacts [h, (hO.mem hγ).isTransitive _ h hx]
      · rw [relAt, relAt, mem_fsEvalRel, mem_fsEvalRel]
        refine and_congr_right fun _ ↦ and_congr_right fun hn1 ↦ exists_congr fun t ↦
          and_congr_right fun ht ↦ ?_
        rw [mem_gset hγi hK, mem_gset hγi hK']
        refine and_congr_left fun htγ ↦ ih γ hγδ hγi t ?_ htγ
        exact hY q hq γ hγ ξ hξ hγξ n hn t (domain_mono B.index_top hγi hγs htγ)
          ((hFl γ hγ ξ hξ n hn1 t).mpr ⟨htγ, ht⟩)

/-- **Countable supports.** The support of a condition is a countable set of indices, and shifts at
the stages used by the other indices do not change whether the condition belongs to the generic
filter. -/
theorem exists_hechler_support {π : ZFSet.{u}} (hC : C ∈ M.carrier)
    (hC1 : ran C ⊆ aleph1In M.carrier) (hCc : IsCountableIn M.carrier (ran C))
    (hπ : π ∈ M.carrier)
    (hi : IsInjection (ZFSet.prod (aleph2In M.carrier) ZFSet.omega) (aleph2In M.carrier) π) :
    ∃ s ∈ M.carrier, ZFSet.IsFunc (fsDomain M.carrier (aleph2In M.carrier))
        (cntSubsetsIn M.carrier (aleph2In M.carrier)) s ∧
      ∀ p ∈ fsDomain M.carrier (aleph2In M.carrier), ∀ i ∈ aleph2In M.carrier, i ∉ apply s p →
        ∀ n ∈ ZFSet.omega.{u}, ∀ β, ZFSet.pair (ZFSet.pair i n) β ∈ π → ∀ G G',
          IsGeneric (B.poset B.index_top) G → IsGeneric (B.poset B.index_top) G' →
            B.Shift C β (aleph2In M.carrier) G G' → (p ∈ G ↔ p ∈ G') := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hP : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2
  have hcM := cntSubsetsIn_mem (M := M.carrier) hP
  obtain ⟨F, hF, hFl⟩ := exists_flat B B.index_top
  have hI := ran_mem hC
  have hcl := closed_def (M := M) hF hI
  obtain ⟨s, hs, hsf, h⟩ := exists_selector_of_definable
    (P := fun p S ↦ ∃ Y ∈ cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)),
      p ∈ Y ∧ Closed M F (ran C) Y ∧ ∀ i ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega,
        ∀ β ∈ aleph2In M.carrier, ZFSet.pair (ZFSet.pair i n) β ∈ π →
          (∃ q ∈ Y, ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair β ξ ∈ q) → i ∈ S) hP
    (cntSubsetsIn_mem h2) (by zfdef [hcl]) (by
      intro p hp
      obtain ⟨Y, hY, hpY, hYc⟩ := exists_closed hF hFl hI hCc hC1 _ B.index_top p hp
      obtain ⟨hJ, hJs, hJc⟩ := (mem_cntSubsetsIn h2).mp (RandomEscape.stages_countable hY)
      obtain ⟨hBM, hBc⟩ := rnd_bad_coords_inj h2 hπ hi h2 hJ hω hJc
      refine ⟨_, (mem_cntSubsetsIn h2).mpr ⟨hBM, ZFSet.sep_subset, hBc⟩, Y, hY, hpY, hYc, ?_⟩
      rintro i hi' n hn β hβ hπβ ⟨q, hq, ξ, -, hξ⟩
      exact ZFSet.mem_sep.mpr ⟨hi', n, hn, _, ZFSet.pair_mem_prod.mpr ⟨hi', hn⟩, rfl, β,
        mem_dom.mpr ⟨ξ, ZFSet.mem_sUnion.mpr ⟨q, hq, hξ⟩⟩, hπβ⟩)
  refine ⟨s, hs, hsf, fun p hp i hi' his n hn β hπβ G G' hG hG' hsh ↦ ?_⟩
  obtain ⟨Y, hY, hpY, hYc, hS⟩ := h p hp
  have hβ := (ZFSet.pair_mem_prod.mp (hi.1.1 hπβ)).2
  refine mem_of_shift hFl hYc hG hG' hβ hsh (fun q hq ξ hξ ↦ his ?_) _ B.index_top p hpY hp
  have hq' := ((mem_fsDomain h2).mp (((mem_cntSubsetsIn hP).mp hY).2.1 hq)).2.1 hξ
  exact hS i hi' n hn β hβ hπβ ⟨q, hq, ξ, (ZFSet.pair_mem_prod.mp hq').2, hξ⟩

end Book

end TopologyByExample.Forcing
