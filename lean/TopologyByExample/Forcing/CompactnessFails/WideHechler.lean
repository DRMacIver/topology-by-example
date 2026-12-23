/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Reals
public import TopologyByExample.Forcing.CompactnessFails.WideCond
import TopologyByExample.Forcing.Miller.Definable
import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.CreatureQSet.Primitive
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HechlerIteration.Reals
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b

/-!
# Iterations of Hechler forcing with a large continuum

We iterate Hechler forcing with finite supports over a model in which the continuum may be larger
than `ω₁`. The conditions of the iterands are indexed by a set `W` of size at least the continuum.
Each successor stage adds a function which dominates the functions of the earlier stage, and a point
of the Cantor space outside the nowhere dense trees of the earlier stage.

* `Hechler.exists_isCopy_of_power`: copies of Hechler forcing on large sets.
* `Frame.exists_hechler_book`: the iteration.
* `Frame.exists_hechler_reals`: the reals added at a successor stage.

The proofs are adapted from `TopologyByExample.Forcing.HechlerIteration`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Hechler

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The forcing has a copy on every infinite set `O` of size at least the continuum with `O × O` of
the size of `O`. -/
theorem exists_isCopy_of_power {O : ZFSet.{u}} (h1 : O ∈ N) (hωO : ZFSet.omega ⊆ O)
    (hOO : HasInjectionIn N (ZFSet.prod O O) O)
    (hCH : HasInjectionIn N (powersetIn N ZFSet.omega) O) : ∃ R ∈ N, R ⊆ ZFSet.prod O O ∧
    ∃ e ∈ N, IsCopy N R O e := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS : FS.{u} ∈ N := FS_mem
  let F := funsIn N FS.{u} ZFSet.omega.{u}
  have hFM : F ∈ N := funsIn_mem hFS hW
  have hF {φ : ZFSet.{u}} := mem_funsIn (M := N) (f := φ) hFS hW
  have hFi : HasInjectionIn N F O := by
    have hp := prod_mem hFS hW
    refine hasInjectionIn_trans hFM (powersetIn_mem hp) h1 (hasInjectionIn_of_subset hFM
      fun f hf ↦ (mem_powersetIn hp).mpr ⟨(hF.mp hf).1, (hF.mp hf).2.1⟩)
      (hasInjectionIn_trans (powersetIn_mem hp) (powersetIn_mem hW) h1
        (hasInjectionIn_powersetIn_of_hasInjectionIn hp hW ?_) hCH)
    exact hasInjectionIn_trans hp (prod_mem hW hW) hW
      (hasInjectionIn_prod_map hFS hW hW hW isCountableIn_finSeqs_omega (hasInjectionIn_refl hW))
      (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
  let z : ZFSet.{u} := ZFSet.prod FS {∅}
  have hzf : ZFSet.IsFunc FS.{u} ZFSet.omega.{u} z := by
    refine ⟨fun x hx ↦ ?_, fun x hx ↦ ⟨∅, ZFSet.pair_mem_prod.mpr
      ⟨hx, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hb ▸ ZFSet.omega_zero⟩
  have hz : z ∈ F := hF.mpr ⟨prod_mem hFS (singleton_mem (empty_mem N)), hzf⟩
  let S := ZFSet.prod FS.{u} F
  have hS : S ∈ N := prod_mem hFS hFM
  have hz0 : ZFSet.pair ∅ z ∈ S := ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, hz⟩
  have hSi : HasInjectionIn N S O :=
    hasInjectionIn_trans hS (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hFS hFM h1 h1
      (hasInjectionIn_trans hFS hW h1 isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset hW hωO)) hFi)
      hOO
  obtain ⟨e, he, hef, hes, he0⟩ := exists_pointed h1 hS (hωO ZFSet.omega_zero)
    hz0 (hasSurjectionIn_of_hasInjectionIn hS h1 hz0 hSi)
  let R := ZFSet.sep (fun p ↦ ∃ ξ ∈ O, ∃ η ∈ O, p = ZFSet.pair ξ η ∧
    ∃ s ∈ FS.{u}, ∃ t ∈ FS.{u}, ∃ φ ∈ F, ∃ ψ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e ∧
      ZFSet.pair η (ZFSet.pair t ψ) ∈ e ∧ HLe s φ t ψ) (ZFSet.prod O O)
  have hR : R ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex 8
        ((code 5 3 1 10).and ((code 4 2 0 10).and (delta0_le 11 8 2 3 1 0)))))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [O, FS, F, e, ZFSet.omega]
      fun z hz ↦ ?_).of_iff fun p hp ↦ ?_) (prod_mem h1 h1)
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption
    · simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ξ ↦ and_congr_right fun _ ↦ exists_congr fun η ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun s ↦
        and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun _ ↦
        exists_congr fun φ ↦ and_congr_right fun hφ ↦ exists_congr fun ψ ↦
        and_congr_right fun hψ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          raw_le_iff (hF.mp hφ).2 (hF.mp hψ).2
  refine ⟨R, hR, ZFSet.sep_subset, e, he, ⟨fun ξ hξ ↦ ?_, fun s hs φ hφ ↦ ?_, ⟨z, hz, fun u hu ↦
    ((mem_iff_apply hzf hu).mp (ZFSet.pair_mem_prod.mpr
      ⟨hu, ZFSet.mem_singleton.mpr rfl⟩)).symm, he0⟩, ?_⟩⟩
  · obtain ⟨c, hc, -⟩ := hef.2 ξ hξ
    obtain ⟨s, hs, φ, hφ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 hc)).2
    exact ⟨s, hs, φ, hφ, hc⟩
  · obtain ⟨ξ, hξ, h⟩ := hes _ (ZFSet.pair_mem_prod.mpr ⟨hs, hφ⟩)
    exact ⟨ξ, hξ, h⟩
  · intro ξ hξ η hη s hs t ht φ hφ ψ hψ h h'
    constructor
    · intro hp
      obtain ⟨-, ξ', -, η', -, hp, s', -, t', -, φ', -, ψ', -, h1, h2, hle⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h h1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h' h2)
      exact hle
    · exact fun hle ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, ξ, hξ, η, hη, rfl,
        s, hs, t, ht, φ, hφ, ψ, hψ, h, h', hle⟩

/-- There is a set of natural numbers which is infinite and has an infinite complement. -/
private theorem exists_often : ∃ E ∈ N, Often (· ∈ E) ∧ Often (· ∉ E) := by
  obtain ⟨φ, hφ⟩ := CreatureQSet.exists_width_of_primrec (V := N)
    (Primrec.nat_iff.mp (Primrec.nat_mod.comp .id (.const 2)))
  have hφN := hφ.mem
  have hE : PartitionTight.natSet.{u} {n | n % 2 = 0} ∈ N :=
    PartitionTight.mem_reals (V := N) (P := fun x ↦ ZFSet.pair x (zfNat 0) ∈ φ) (by
      have h0 : zfNat.{u} 0 ∈ N := empty_mem N
      zfdef) fun n ↦ (CreatureQSet.Width.pair_iff hφ).trans (by simp [eq_comm])
  refine ⟨_, hE, fun m hm ↦ ?_, fun m hm ↦ ?_⟩ <;> obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  · exact ⟨zfNat (2 * (m + 1)), zfNat_mem_omega _, zfNat_mem_iff.mpr (by omega),
      PartitionTight.zfNat_mem_natSet.mpr (by simp)⟩
  · refine ⟨zfNat (2 * m + 1), zfNat_mem_omega _, zfNat_mem_iff.mpr (by omega), fun h ↦ ?_⟩
    have := PartitionTight.zfNat_mem_natSet.mp h
    simp at this

end Hechler

namespace Frame

open Hechler

variable {M : CTM.{u}} (I : Frame M.carrier)

/-- The iterand at `β` is a copy of Hechler forcing. -/
@[expose] def IsHechlerBook {book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc I.L I.names book) : Prop :=
  ∀ (β : ZFSet.{u}) (hβ : β ∈ I.L), I.Good β (I.le book β) (apply book β) ∧
    (∀ T : ForcingPoset M.carrier, I.StageCCC hb hbf T hβ) ∧
    ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K),
      ∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier
        (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)) I.W e

/-- A stage whose iterand is a copy of Hechler forcing. -/
private theorem hechler_stage {book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc I.L I.names book) {β : ZFSet.{u}} (hβ : β ∈ I.L)
    (hc : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K),
      ∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier
        (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)) I.W e) :
    I.Good β (I.le book β) (apply book β) ∧
      ∀ T : ForcingPoset M.carrier, I.StageCCC hb hbf T hβ := by
  refine ⟨(I.iter_isPreorder_iff hb hbf (ZFSet.mem_insert_of_mem _ hβ)
    (apply_mem_codomain hbf hβ)).mpr fun K hK ↦ ?_, fun T ↦
      I.stageCCC_of_sigmaCentred hb hbf T hβ fun hg K hK ↦ ?_⟩
  · obtain ⟨e, he, hc⟩ := hc K hK
    refine ⟨fun ξ hξ ↦ hc.refl hξ, fun ξ hξ ↦ hc.le_zero I.zero hξ, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := I.mem_eval.mp h1
    exact hc.trans hξ hη (I.mem_eval.mp h2).2.1 h1 h2
  · obtain ⟨e, he, hc⟩ := hc K hK
    exact hc.isSigmaCentredIn rfl rfl he

/-- **The iteration of Hechler forcing.** If the continuum is at most the size of `W` at all stages
of ccc iterations, then there is an iteration whose iterands are copies of Hechler forcing. -/
theorem exists_hechler_book (hW : ZFSet.omega ⊆ I.W)
    (hWW : HasInjectionIn M.carrier (ZFSet.prod I.W I.W) I.W)
    (hpow : ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
      (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) →
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K), HasInjectionIn
        (M.extend _ hK).carrier (powersetIn (M.extend _ hK).carrier ZFSet.omega) I.W) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      I.IsHechlerBook hb hbf := by
  have hiff {N : Set ZFSet.{u}} [TransitiveModel N] {R O a : ZFSet.{u}} :
      Raw N (env R O FS.{u} a) ↔ ∃ e ∈ N, IsCopy N R O e := raw_iff
  obtain ⟨book, hb, hbf, h⟩ := I.exists_book pureFormula_raw.{u} (p := FS) FS_mem
    (fun book hb hbf α hα h ↦ (I.hechler_stage hb hbf hα fun K hK ↦ hiff.mp (h K hK)).2 _)
    fun book hb hbf α hα hccc K hK ↦ by
      have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      obtain ⟨R, hR, hRs, h⟩ := exists_isCopy_of_power (hsub I.W_mem) hW (by
        obtain ⟨f, hf, h⟩ := hWW
        exact ⟨f, hsub hf, h⟩) (hpow book hb hbf α hα hccc K hK)
      exact ⟨R, hR, hRs, hiff.mpr h⟩
  refine ⟨book, hb, hbf, fun β hβ ↦ ?_⟩
  have hc (K) (hK : IsGeneric (I.before hb hbf hβ) K) := hiff.mp ((h β hβ).2 K hK)
  obtain ⟨h1, h2⟩ := I.hechler_stage hb hbf hβ hc
  exact ⟨h1, h2, hc⟩

variable {I}

/-- The iteration of Hechler forcing has the countable chain condition. -/
theorem IsHechlerBook.prod_ccc {book : ZFSet.{u}} {hb : book ∈ M.carrier}
    {hbf : ZFSet.IsFunc I.L I.names book} (h : I.IsHechlerBook hb hbf) {T : ForcingPoset M.carrier}
    (hT : HasCCC M.carrier T) {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L) :
    HasCCC M.carrier (b3ProdPoset (I.poset book hb hbf α hα) T) :=
  I.prod_ccc hb hbf T hT α hα fun β hβ _ ↦ (h β hβ).2.1 T

/-- The iteration of Hechler forcing has the countable chain condition. -/
theorem IsHechlerBook.ccc {book : ZFSet.{u}} {hb : book ∈ M.carrier}
    {hbf : ZFSet.IsFunc I.L I.names book} (h : I.IsHechlerBook hb hbf) {α : ZFSet.{u}}
    (hα : α ∈ insert I.L I.L) : HasCCC M.carrier (I.poset book hb hbf α hα) :=
  I.ccc hb hbf α hα fun β hβ _ ↦ (h β hβ).2.1 _

/-- The real added at a successor stage dominates the functions of the earlier stage, and its
parities avoid the nowhere dense trees of the earlier stage. -/
theorem IsHechlerBook.exists_reals {book : ZFSet.{u}} {hb : book ∈ M.carrier}
    {hbf : ZFSet.IsFunc I.L I.names book} (h : I.IsHechlerBook hb hbf) {β : ZFSet.{u}}
    (hβ : β ∈ I.L) (hβ' : insert β β ∈ insert I.L I.L) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf (insert β β) hβ') G)
    (hK : IsGeneric (I.before hb hbf hβ) (I.res G β)) :
    (∃ h ∈ omegaFunsIn (M.extend _ hG).carrier, ∀ f ∈ omegaFunsIn (M.extend _ hK).carrier,
      EventuallyLe f h) ∧
    ∃ c ∈ cantorRealsIn (M.extend _ hG).carrier, ∀ T ∈ (M.extend _ hK).carrier,
      IsNowhereDenseTree T → ¬ InTreeBody c T := by
  obtain ⟨hgood, -, hcopy⟩ := h β hβ
  obtain ⟨H, hH, hHO, hdir, hgen⟩ := I.stage_generic (hβ := hβ) (hα := hβ') hgood hG hK
  obtain ⟨e, he, hc⟩ := hcopy _ hK
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hR := I.eval_mem_ext (N := (M.extend _ hK).carrier) hsub (apply_mem_codomain hbf hβ)
    (genericSet_mem_genericExtension _ hK.toIsFilter)
  have hNK : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    I.extend_subset hb hbf hβ' (ZFSet.mem_insert_of_mem _ hβ)
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK hG rfl
  obtain ⟨S, hS, h⟩ := exists_stems hc hR (hsub I.W_mem) he hNK hH hHO hdir hgen
  obtain ⟨E, hEM, hE, hE'⟩ := exists_often (N := M.carrier)
  exact ⟨⟨_, mem_omegaFunsIn.mpr ⟨sUnion_mem hS, h.isFunc hE hE'⟩, fun f hf ↦
    h.dominates hE hE' hf⟩, h.exists_cohen (hsub hEM) hE hE' hNK hS⟩

end Frame

end TopologyByExample.Forcing
