/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.WideBook
public import TopologyByExample.Forcing.Iteration.FiniteSupport
public import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.PartitionTight.Uniform

/-!
# Iterations of Hechler forcing with a large continuum

We iterate Hechler forcing with finite supports over a model in which the continuum may be larger
than `ω₁`. The conditions of the iterands are indexed by a set `W` of size at least the continuum.
Each successor stage adds a function which dominates the functions of the earlier stage, and a point
of the Cantor space outside the nowhere dense trees of the earlier stage.

* `FSFrame.exists_hechler_book`: the iteration.
* `FSFrame.IsHechlerBook.exists_reals`: the reals added at a successor stage.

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

/-- There is a set of natural numbers which is infinite and has an infinite complement. -/
theorem exists_often : ∃ E ∈ N, Often (· ∈ E) ∧ Often (· ∉ E) := by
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

namespace FSFrame

open Hechler

variable {M : CTM.{u}} (I : FSFrame M.carrier)

/-- The iterand at `β` is a copy of Hechler forcing. -/
@[expose] def IsHechlerBook {book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc I.L I.names book) : Prop :=
  ∀ (β : ZFSet.{u}) (hβ : β ∈ I.L), I.Good β (I.le book β) (apply book β) ∧
    (∀ T : ForcingPoset M.carrier, I.StageCCC hb hbf T hβ) ∧
    ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K),
      ∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier
        (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)) I.W e

/-- A stage whose iterand is a copy of Hechler forcing. -/
theorem hechler_stage [I.AllPreorders] {book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc I.L I.names book) {β : ZFSet.{u}} (hβ : β ∈ I.L)
    (hc : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K),
      ∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier
        (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)) I.W e) :
    I.Good β (I.le book β) (apply book β) ∧
      ∀ T : ForcingPoset M.carrier, I.StageCCC hb hbf T hβ := by
  refine ⟨AllPreorders.good <| (I.iter_isPreorder_iff hb hbf (ZFSet.mem_insert_of_mem _ hβ)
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
theorem exists_hechler_book [I.AllPreorders] (hW : ZFSet.omega ⊆ I.W)
    (hWW : HasInjectionIn M.carrier (ZFSet.prod I.W I.W) I.W)
    (hpow : ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
      (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) →
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K), HasInjectionIn
        (M.extend _ hK).carrier (powersetIn (M.extend _ hK).carrier ZFSet.omega) I.W) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      I.IsHechlerBook hb hbf := by
  have hiff {N : Set ZFSet.{u}} [TransitiveModel N] {R O a : ZFSet.{u}} :
      Raw N (env4 R O natSeqs.{u} a) ↔ ∃ e ∈ N, IsCopy N R O e := raw_iff
  obtain ⟨book, hb, hbf, h⟩ := I.exists_book pureFormula_raw.{u} (p := natSeqs) natSeqs_mem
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
    HasCCC M.carrier (prodPoset (I.poset book hb hbf α hα) T) :=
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

end FSFrame

end TopologyByExample.Forcing
