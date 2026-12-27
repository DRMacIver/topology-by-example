/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.BoundingStep
public import TopologyByExample.Forcing.RandomEscape.Book
public import TopologyByExample.Forcing.Square.Poset
import TopologyByExample.Forcing.RandomEscape.Thin

/-!
# Projecting predense relations in the random iteration

At any earlier stage we can take all extensions of restrictions of answering
conditions. At a successor stage we can take all bounds giving finite covers
over a prescribed cylinder. A countable subrelation suffices to prove
predensity of the latter projection. Keeping all the witnesses in the
projection allows a change of coordinates to act on it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel

/-- Every condition is compatible with an answer for each natural input. -/
def Predense (M : Set ZFSet.{u}) [TransitiveModel M] (le α U : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega, ∀ p ∈ fsDomain M α,
    ∃ k ∈ ZFSet.omega, ∃ r ∈ fsDomain M α, ZFSet.pair (ZFSet.pair m k) r ∈ U ∧
      ∃ q ∈ fsDomain M α, ZFSet.pair q p ∈ le ∧ ZFSet.pair q r ∈ le

section Definability

variable {N : Set ZFSet.{u}} [TransitiveModel N] {B U le γ : ZFSet.{u}}

private theorem exists_table (hB : B ∈ N) {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : DefinablePred N (fun ρ ↦ ρ 0 ∈ ZFSet.omega → ρ 1 ∈ ZFSet.omega →
      P (ρ 0) (ρ 1) (ρ 2))) :
    ∃ V ∈ N, ∀ m ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ v ∈ B,
      ZFSet.pair (ZFSet.pair m k) v ∈ V ↔ P m k v := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hωω := prod_mem hω hω
  let Q (z : ZFSet.{u}) := ∃ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ∃ v ∈ B,
    ∃ x ∈ ZFSet.prod ZFSet.omega ZFSet.omega, x = ZFSet.pair m k ∧ z = ZFSet.pair x v ∧
      (m ∈ ZFSet.omega → k ∈ ZFSet.omega → P m k v)
  have hQ : Definable1 N Q :=
    DefinablePred.bex_const trans hω (DefinablePred.bex_const trans hω
      (DefinablePred.bex_const trans hB (DefinablePred.bex_const trans hωω
        ((Delta0Pred.isPair trans nonempty 3 2 0).toDefinable.and
          ((Delta0Pred.isPair trans nonempty 0 1 4).toDefinable.and
            (hd.reindex (fun | 0 => 3 | 1 => 2 | _ => 1)))))))
  refine ⟨_, sep_mem_of_definable hQ (prod_mem hωω hB), fun m hm k hk v hv ↦ ?_⟩
  have hmk := ZFSet.pair_mem_prod.mpr ⟨hm, hk⟩
  constructor
  · intro h
    obtain ⟨m', hm', k', hk', v', _, _, _, rfl, he, hp⟩ := (ZFSet.mem_sep.mp h).2
    obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact hp hm' hk'
  · exact fun hp ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmk, hv⟩,
      m, hm, k, hk, v, hv, _, hmk, rfl, rfl, fun _ _ ↦ hp⟩

private theorem projection_definable (hU : U ∈ N) (hB : B ∈ N) (hle : le ∈ N)
    (hg : γ ∈ N) :
    DefinablePred N (fun ρ ↦ ρ 0 ∈ ZFSet.omega → ρ 1 ∈ ZFSet.omega →
      ∃ r ∈ B, ZFSet.pair (ZFSet.pair (ρ 0) (ρ 1)) r ∈ U ∧
        ZFSet.pair (ρ 2) (restrict r γ) ∈ le) := by
  have hu : Delta0Pred N (fun ρ ↦ ZFSet.pair (ZFSet.pair (ρ 1) (ρ 2)) (ρ 0) ∈ U) := by
    have h : Delta0Pred N (fun ρ ↦ ∃ x ∈ dom U, x = ZFSet.pair (ρ 1) (ρ 2) ∧
        ZFSet.pair x (ρ 0) ∈ U) :=
      Delta0Pred.bex_const trans (dom_mem hU) ((Delta0Pred.isPair trans nonempty 2 3 0).and
        (Delta0Pred.pair_mem_const trans nonempty hU 0 1))
    exact h.of_iff fun _ _ ↦ ⟨fun ⟨_, _, he, hx⟩ ↦ he ▸ hx,
      fun hx ↦ ⟨_, mem_dom.mpr ⟨_, hx⟩, rfl, hx⟩⟩
  have hr : Delta0Pred N (fun ρ ↦ ZFSet.pair (ρ 3) (restrict (ρ 0) γ) ∈ le) := by
    have h : Delta0Pred N (fun ρ ↦ ∃ y ∈ ran le, y = restrict (ρ 0) γ ∧
        ZFSet.pair (ρ 3) y ∈ le) :=
      (Delta0Pred.bex_const trans (ran_mem hle)
        ((Delta0Pred.isRestrict trans nonempty 2 1 0).and
          (Delta0Pred.pair_mem_const trans nonempty hle 5 0))).spec hg
    exact h.of_iff fun _ _ ↦ ⟨fun ⟨_, _, he, hx⟩ ↦ he ▸ hx,
      fun hx ↦ ⟨_, mem_ran.mpr ⟨_, hx⟩, rfl, hx⟩⟩
  exact ((Delta0Pred.mem_const omega_mem 0).imp ((Delta0Pred.mem_const omega_mem 1).imp
    (Delta0Pred.bex_const trans hB (hu.and hr)))).toDefinable

end Definability

variable {M : CTM.{u}} {α γ s U : ZFSet.{u}} (b : Book M)

private theorem predense_iff (ha : Stage M α) :
    Predense M.carrier (fsIterLe M.carrier b.book (aleph2In M.carrier)) α U ↔
      Predense M.carrier (fsIterLe M.carrier b.book α) α U := by
  unfold Predense
  refine forall_congr' fun _ ↦ forall_congr' fun _ ↦ forall_congr' fun p ↦
    forall_congr' fun hp ↦ exists_congr fun k ↦ and_congr_right fun _ ↦
      exists_congr fun r ↦ and_congr_right fun hr ↦ and_congr_right fun _ ↦
        exists_congr fun q ↦ and_congr_right fun hq ↦ ?_
  rw [mem_fsIterLe_iff_aleph2 ha.sub ha.mem hq hp, mem_fsIterLe_iff_aleph2 ha.sub ha.mem hq hr]

/-- Any internal predense relation at a stage contains a countable predense name. -/
theorem thin_name (ha : Stage M α) (hU : U ∈ M.carrier)
    (h : Predense M.carrier (fsIterLe M.carrier b.book (aleph2In M.carrier)) α U) :
    ∃ W ∈ M.carrier, W ⊆ U ∧
      fsRndPredenseName M.carrier (fsIterLe M.carrier b.book (aleph2In M.carrier)) α W := by
  obtain ⟨W, hw, hsub, hpr, hc, hp⟩ :=
    thin_predense _ (fsIter_hasCCC M b.book_mem b.func α ha) hU ((predense_iff b ha).mp h)
  exact ⟨W, hw, hsub, hpr, hc, (predense_iff b ha).mpr hp⟩

/-- Project by restriction and take the downward closure in the earlier forcing. -/
theorem exists_projection (ha : Stage M α) (hg : γ ∈ α) (hU : U ∈ M.carrier)
    (h : Predense M.carrier (fsIterLe M.carrier b.book (aleph2In M.carrier)) α U) :
    ∃ V ∈ M.carrier,
      Predense M.carrier (fsIterLe M.carrier b.book (aleph2In M.carrier)) γ V ∧
      ∀ m ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ v ∈ fsDomain M.carrier γ,
        ZFSet.pair (ZFSet.pair m k) v ∈ V ↔
          ∃ r ∈ fsDomain M.carrier α, ZFSet.pair (ZFSet.pair m k) r ∈ U ∧
            ZFSet.pair v (restrict r γ) ∈ fsIterLe M.carrier b.book (aleph2In M.carrier) := by
  have hγ := ha.earlier hg
  have hsub : γ ⊆ α := ha.ord.isTransitive _ hg
  have hle := fsIterLe_mem b.book_mem b.func (ZFSet.mem_insert _ _)
  obtain ⟨V, hV, hiff⟩ := exists_table (fsDomain_mem hγ.mem)
    (P := fun m k v ↦ ∃ r ∈ fsDomain M.carrier α, ZFSet.pair (ZFSet.pair m k) r ∈ U ∧
      ZFSet.pair v (restrict r γ) ∈ fsIterLe M.carrier b.book (aleph2In M.carrier))
    (projection_definable hU (fsDomain_mem ha.mem) hle hγ.mem)
  refine ⟨V, hV, (predense_iff b hγ).mpr ?_, hiff⟩
  intro m hm p hp
  obtain ⟨k, hk, r, hr, hmem, q, hq, hqp, hqr⟩ :=
    (predense_iff b ha).mp h m hm p (fsDomain_mono hγ.mem ha.mem hsub hp)
  have hv := restrict_mem_fsDomain ha.mem hγ.mem hsub hr
  have hv2 := fsDomain_mono hγ.mem aleph2In_mem hγ.sub hv
  have hrefl := (fsIterLe_preorder_and_restrict (M := M.carrier) (book := b.book) _
    (ZFSet.mem_insert _ _)).1
  have hp' := fsIter_le_restrict ha hγ hsub hqp
  rw [restrict_eq_self_of_mem_fsDomain hγ.mem hp] at hp'
  exact ⟨k, hk, _, hv, (hiff m hm k hk _ hv).mpr ⟨r, hr, hmem, hrefl _ hv2⟩,
    _, restrict_mem_fsDomain ha.mem hγ.mem hsub hq, hp', fsIter_le_restrict ha hγ hsub hqr⟩

/-- Project a successor-stage relation by retaining every finite cover bound over a cylinder. -/
theorem exists_succ_projection (hg : γ ∈ aleph2In M.carrier) (hU : U ∈ M.carrier)
    (h : Predense M.carrier (fsIterLe M.carrier b.book (aleph2In M.carrier)) (insert γ γ) U)
    (hs : s ∈ rndBinSeqs) :
    ∃ V ∈ M.carrier,
      Predense M.carrier (fsIterLe M.carrier b.book (aleph2In M.carrier)) γ V ∧
      ∀ m ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ v ∈ fsDomain M.carrier γ,
        ZFSet.pair (ZFSet.pair m k) v ∈ V ↔
          fsRndSuccCoversAt M.carrier (fsIterLe M.carrier b.book (aleph2In M.carrier))
            b.e γ U s m k v := by
  have hγ : γ ∈ M.carrier := trans aleph2In_mem hg
  have hle := fsIterLe_mem b.book_mem b.func (ZFSet.mem_insert _ _)
  have he (i) (hi : i ∈ aleph2In M.carrier) : apply b.e i ∈
      funsIn M.carrier (aleph1In M.carrier) (fsRndTreeNames M.carrier i) :=
    (mem_funsIn aleph1In_mem (fsRndTreeNames_mem (trans aleph2In_mem hi))).mpr
      ⟨apply_mem b.e_mem (trans aleph2In_mem hi), (b.stage i hi).2.2.1⟩
  have hd := (((definablePred_fsRndSuccCoversAt hle b.e_mem he).spec hγ).spec hU).spec
    (trans rndBinSeqs_mem hs)
  obtain ⟨V, hV, hiff⟩ := exists_table (fsDomain_mem hγ)
    (P := fsRndSuccCoversAt M.carrier (fsIterLe M.carrier b.book (aleph2In M.carrier))
      b.e γ U s) (hd.of_iff fun _ _ ↦ ⟨fun f ↦ f hg, fun f _ ↦ f⟩)
  have ha : Stage M (insert γ γ) := ZFSet.mem_insert_of_mem _ (zfSucc_mem_aleph2In hg)
  obtain ⟨W, hW, hsub, hw⟩ := thin_name b ha hU h
  obtain ⟨Y, _, hy, hcov⟩ :=
    exists_succ_predenseName M b.book_mem b.func b.e_mem b.stage hg hW hw hs
  refine ⟨V, hV, ?_, hiff⟩
  intro m hm p hp
  obtain ⟨k, hk, v, hv, hvY, hcomp⟩ := hy.2.2 m hm p hp
  obtain ⟨F, hF, hrest⟩ := hcov m hm k hk v hv hvY
  obtain ⟨hf, hfsub, hfin⟩ := (mem_b3FinSubsetsIn hW).mp hF
  have hFU := (mem_b3FinSubsetsIn hU).mpr ⟨hf, fun _ hx ↦ hsub (hfsub hx), hfin⟩
  exact ⟨k, hk, v, hv, (hiff m hm k hk v hv).mpr ⟨F, hFU, hrest⟩, hcomp⟩

end TopologyByExample.Forcing.RandomEscape
