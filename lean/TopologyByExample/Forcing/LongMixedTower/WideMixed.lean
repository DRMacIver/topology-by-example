/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Poset
public import TopologyByExample.Forcing.LongMixedTower.WideNames
public import TopologyByExample.Forcing.LongMixedTower.WidePad
import TopologyByExample.Forcing.CoherentTree.Iteration
import TopologyByExample.Forcing.CoherentTree.ProductChain
import TopologyByExample.Forcing.HechlerQSet.Step
import TopologyByExample.Forcing.Layer024
import TopologyByExample.Forcing.LongMixedTower.WideAvoid
import TopologyByExample.Forcing.LongMixedTower.WideParam
import TopologyByExample.Forcing.LongMixedTower.WideSplitting
import TopologyByExample.Forcing.LongMixedTower.WideTraces
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# A mixed iteration with a large continuum

Let `2^ℵ₁ = ℵ₂`, let `t` be a tree and let `B` be a sequence of sets of natural numbers. There is an
iteration of length `ω₂` with finite supports in which each relation `S` on `ω₁` in the final model
is used cofinally often. If `S` is empty then the iterand is Hechler forcing. If `S` is a ccc order
with countable traces whose product with `t` is ccc, then the iterand is this order. Otherwise the
iterand is the poset which avoids the ideal given by `B` and `S`.

* `Frame.exists_mixed_book`: the iteration.
* `Frame.IsMixed.prod_ccc`: its product with the tree is ccc.
* `Frame.IsMixed.eventuallySplits`: it keeps eventually splitting sequences.

The proofs are adapted from `TopologyByExample.Forcing.HechlerQSet` and
`TopologyByExample.Forcing.HechlerSouslin`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree HechlerSouslin

/-- The relation `R` on `O` is a copy of Hechler forcing, or the order `S` on `o` with countable
traces, or a copy of the poset which avoids the ideal given by `B` and `S`, according to the
relation `S`. -/
@[expose] def Mixed (N : Set ZFSet.{u}) [TransitiveModel N] (o B t S O R : ZFSet.{u}) : Prop :=
  (S = ∅ ∧ ∃ e ∈ N, Hechler.IsCopy N R O e) ∨
  (S ≠ ∅ ∧ Admissible N t o S ∧ R = pad o S O) ∨
  (S ≠ ∅ ∧ ¬ Admissible N t o S ∧ ∃ e ∈ N, Avoid.IsCopy (Avoid.small N B S) R O e)

private theorem exists_mixed_property : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop,
    PureFormula Φ ∧ ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (o B t S O R : ZFSet.{u}), B ∈ N →
      S ∈ N → (Φ N (Avoid.env R S O (ZFSet.pair Hechler.FS (ZFSet.pair (ZFSet.pair Hechler.FS B)
        (ZFSet.pair t o)))) ↔ Mixed N o B t S O R) := by
  obtain ⟨Φ, hΦ, hs⟩ := Hechler.exists_property.{u}
  obtain ⟨Θ, hΘ, hsΘ⟩ := Avoid.exists_property.{u}
  -- the variables are `o, t, (t, o), q, _, p, R, S, O`
  have hE := (PureDelta0.isEmpty.{u} 7).toPureFormula
  have hA := pureFormula_adm.{u}.reindex (fun | 0 => 7 | 1 => 0 | _ => 1)
  have h := PureFormula.bex_pair 3 (PureFormula.bex_pair 0 (PureFormula.bex_pair 0
    ((hE.and (hΦ.reindex (fun | 0 => 6 | 1 => 8 | _ => 5))).or
      ((hE.not.and (hA.and (pureDelta0_pad 6 0 7 8).toPureFormula)).or
        (hE.not.and (hA.not.and (hΘ.reindex (fun | 0 => 6 | 1 => 7 | 2 => 8 | _ => 3))))))))
  refine ⟨_, h, fun N _ o B t S O R hB hS ↦ ?_⟩
  have key (o' t' x q y p : ZFSet.{u}) (c : ZFSet.{u}) :
      let ρ := envCons o' (envCons t' (envCons x (envCons q (envCons y (envCons p
        (Avoid.env R S O c))))))
      ρ ∘ (fun | 0 => 6 | 1 => 8 | _ => 5 : ℕ → ℕ) = FSBook.env R O p ∧
      Adm N (ρ ∘ (fun | 0 => 7 | 1 => 0 | _ => 1 : ℕ → ℕ)) = Admissible N t' o' S ∧
      ρ ∘ (fun | 0 => 6 | 1 => 7 | 2 => 8 | _ => 3 : ℕ → ℕ) = Avoid.env R S O q := by
    refine ⟨funext fun i ↦ ?_, rfl, funext fun i ↦ ?_⟩
    · match i with
      | 0 => rfl
      | 1 => rfl
      | _ + 2 => rfl
    · match i with
      | 0 => rfl
      | 1 => rfl
      | 2 => rfl
      | _ + 3 => rfl
  constructor
  · rintro ⟨p, y, h1, q, x, h2, t', o', h3, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair _ _ = ZFSet.pair p y from h1)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair _ _ = ZFSet.pair q x from h2)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair _ _ = ZFSet.pair t' o' from h3)
    obtain ⟨k1, k2, k3⟩ := key o t (ZFSet.pair t o) (ZFSet.pair Hechler.FS B) (ZFSet.pair
      (ZFSet.pair Hechler.FS B) (ZFSet.pair t o)) Hechler.FS _
    rw [k1, k2, k3, hs, hsΘ _ _ _ _ _ hB hS] at h
    exact h
  · intro h
    refine ⟨_, _, rfl, _, _, rfl, _, _, rfl, ?_⟩
    obtain ⟨k1, k2, k3⟩ := key o t (ZFSet.pair t o) (ZFSet.pair Hechler.FS B) (ZFSet.pair
      (ZFSet.pair Hechler.FS B) (ZFSet.pair t o)) Hechler.FS (ZFSet.pair Hechler.FS (ZFSet.pair
        (ZFSet.pair Hechler.FS B) (ZFSet.pair t o)))
    rw [k1, k2, k3, hs, hsΘ _ _ _ _ _ hB hS]
    exact h

namespace Mixed

variable {N : Set ZFSet.{u}} [TransitiveModel N] {B t S O R : ZFSet.{u}}

/-- The relation is a preorder with greatest element `∅`. -/
theorem preorder {o : ZFSet.{u}} (h : Mixed N o B t S O R) (h0 : ∅ ∈ o) (h0O : ∅ ∈ O) :
    (∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R) ∧ (∀ ξ ∈ O, ZFSet.pair ξ ∅ ∈ R) ∧
      ∀ ξ ∈ O, ∀ η ∈ O, ∀ ζ ∈ O, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R := by
  rcases h with ⟨-, e, -, hc⟩ | ⟨-, hA, rfl⟩ | ⟨-, -, e, -, hc⟩
  · exact ⟨fun ξ ↦ hc.refl, fun ξ ↦ hc.le_zero h0O, fun ξ hξ η hη ζ hζ ↦ hc.trans hξ hη hζ⟩
  · refine ⟨fun ξ hξ ↦ (pair_mem_pad h0).mpr ⟨hξ, hξ, hA.refl _ (ret_mem h0)⟩, fun ξ hξ ↦
      (pair_mem_pad h0).mpr ⟨hξ, h0O, hA.top _ (ret_mem h0) _ (ret_mem h0) (ret_of_mem h0)⟩,
      fun ξ hξ η hη ζ hζ h1 h2 ↦ (pair_mem_pad h0).mpr ⟨hξ, hζ, ?_⟩⟩
    exact hA.trans _ (ret_mem h0) _ (ret_mem h0) _ (ret_mem h0) ((pair_mem_pad h0).mp h1).2.2
      ((pair_mem_pad h0).mp h2).2.2
  · exact ⟨fun ξ ↦ hc.refl, fun ξ ↦ hc.le_zero, fun ξ hξ η hη ζ hζ ↦ hc.trans hξ hη hζ⟩

/-- The product with a ccc poset on the tree is ccc. -/
theorem prod_hasCCC (h : Mixed N (aleph1In N) B t S O R) (hB : B ∈ N) (ht : t ∈ N) (hS : S ∈ N)
    (hoO : aleph1In N ⊆ O) {Q T : ForcingPoset N} (hQP : Q.P = O) (hQl : Q.le = R) (hTP : T.P = t)
    (hTc : ∀ s ∈ t, ∀ s' ∈ t, (∃ r ∈ t, s ⊆ r ∧ s' ⊆ r) → T.Compat s s') (hT : HasCCC N T) :
    HasCCC N (b3ProdPoset Q T) := by
  rcases h with ⟨-, e, he, hc⟩ | ⟨-, hA, hR⟩ | ⟨-, -, e, he, hc⟩
  · exact b3_prod_hasCCC_of_sigmaCentred Q _ (hc.isSigmaCentredIn hQP hQl he) hT
  · exact hA.linked.pad_prod_hasCCC hoO ht hQP (hQl.trans hR) hTP hTc
  · exact b3_prod_hasCCC_of_sigmaCentred Q _ (hc.isSigmaCentredIn hB hS hQP hQl he) hT

/-- The relation is ccc. -/
theorem hasCCC (h : Mixed N (aleph1In N) B t S O R) (hB : B ∈ N) (ht : t ∈ N) (hS : S ∈ N)
    (hoO : aleph1In N ⊆ O) {Q T : ForcingPoset N} (hQP : Q.P = O) (hQl : Q.le = R) (hTP : T.P = t)
    (hTc : ∀ s ∈ t, ∀ s' ∈ t, (∃ r ∈ t, s ⊆ r ∧ s' ⊆ r) → T.Compat s s') : HasCCC N Q := by
  rcases h with ⟨-, e, he, hc⟩ | ⟨-, hA, hR⟩ | ⟨-, -, e, he, hc⟩
  · exact isSigmaCentredIn_implies_hasCCC _ (hc.isSigmaCentredIn hQP hQl he)
  · exact Frame.hasCCC_of_prod (hA.linked.pad_prod_hasCCC hoO ht hQP (hQl.trans hR) hTP hTc)
  · exact isSigmaCentredIn_implies_hasCCC _ (hc.isSigmaCentredIn hB hS hQP hQl he)

end Mixed

namespace Frame

variable {M : CTM.{u}} {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names book)

/-- The iterand at every stage `β` is of the kind given by the relation named by the entry of `raw`
at `β`, and the stages are ccc. -/
@[expose] def IsMixed (raw B t : ZFSet.{u}) : Prop :=
  ∀ (β : ZFSet.{u}) (hβ : β ∈ (wide M.carrier).L),
    HasCCC M.carrier ((wide M.carrier).before hb hbf hβ) ∧
    ∀ (K : Set ZFSet.{u}) (hK : IsGeneric ((wide M.carrier).before hb hbf hβ) K),
      Mixed (M.extend _ hK).carrier (aleph1In M.carrier) B t
        ((wide M.carrier).eval (apply raw β) (genericSet ((wide M.carrier).before hb hbf hβ) K))
        (wide M.carrier).W
        ((wide M.carrier).eval (apply book β) (genericSet ((wide M.carrier).before hb hbf hβ) K))

private theorem aleph1In_subset : aleph1In M.carrier ⊆ (wide M.carrier).W :=
  isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In

private theorem good_of_mixed {raw B t β : ZFSet.{u}} (hβ : β ∈ (wide M.carrier).L)
    (h : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric ((wide M.carrier).before hb hbf hβ) K),
      Mixed (M.extend _ hK).carrier (aleph1In M.carrier) B t
        ((wide M.carrier).eval (apply raw β) (genericSet ((wide M.carrier).before hb hbf hβ) K))
        (wide M.carrier).W
        ((wide M.carrier).eval (apply book β)
          (genericSet ((wide M.carrier).before hb hbf hβ) K))) :
    (wide M.carrier).Good β ((wide M.carrier).le book β) (apply book β) := by
  let I := wide M.carrier
  refine (I.iter_isPreorder_iff hb hbf (ZFSet.mem_insert_of_mem _ hβ)
    (apply_mem_codomain hbf hβ)).mpr fun K hK ↦ ?_
  obtain ⟨h1, h2, h3⟩ := (h K hK).preorder (omega_subset_aleph1In ZFSet.omega_zero) I.zero
  refine ⟨h1, h2, fun ξ η ζ h h' ↦ ?_⟩
  obtain ⟨hξ, hη, -⟩ := I.mem_eval.mp h
  exact h3 ξ hξ η hη ζ (I.mem_eval.mp h').2.1 h h'

private theorem raw_eval_mem {raw : ZFSet.{u}}
    (hrf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names raw) {β : ZFSet.{u}}
    (hβ : β ∈ (wide M.carrier).L) {K : Set ZFSet.{u}}
    (hK : IsGeneric ((wide M.carrier).before hb hbf hβ) K) :
    (wide M.carrier).eval (apply raw β) (genericSet ((wide M.carrier).before hb hbf hβ) K) ∈
      (M.extend _ hK).carrier :=
  (wide M.carrier).eval_mem_ext (N := (M.extend _ hK).carrier)
    (subset_genericExtension _ hK.one_mem) (apply_mem_codomain hrf hβ)
      (genericSet_mem_genericExtension _ hK.toIsFilter)

/-- **The mixed iteration.** If `2^ℵ₁ = ℵ₂` then there is an iteration whose iterands are of the
kinds given by the relations which `raw` names. Here `T` is a poset on the tree `t`. -/
theorem exists_mixed_book (hpow : HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) {raw B t : ZFSet.{u}}
    (hr : raw ∈ M.carrier) (hrf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names raw)
    (hB : B ∈ M.carrier) {T : ForcingPoset M.carrier} (hTP : T.P = t)
    (hTc : ∀ s ∈ t, ∀ s' ∈ t, (∃ r ∈ t, s ⊆ r ∧ s' ⊆ r) → T.Compat s s') :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names book),
      IsMixed hb hbf raw B t := by
  let I := wide M.carrier
  have ht : t ∈ M.carrier := hTP ▸ T.P_mem
  have ho : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hWW : HasInjectionIn M.carrier (ZFSet.prod I.W I.W) I.W :=
    hasInjectionIn_card_prod_self aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  obtain ⟨Φ, hΦ, hs⟩ := exists_mixed_property.{u}
  refine (I.exists_param_book hΦ (pair_mem Hechler.FS_mem (pair_mem (pair_mem Hechler.FS_mem hB)
    (pair_mem ht ho))) hr hrf (fun book hb hbf α hα hc h ↦ ?_)
      fun book hb hbf α hα hc K hK ↦ ?_).imp fun book ↦ Exists.imp fun hb ↦ Exists.imp
        fun hbf h β hβ ↦ ⟨(h β hβ).1, fun K hK ↦ ?_⟩
  · refine I.stageCCC_of_prod hb hbf _ hα fun hg K hK ↦ ?_
    have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hc hK
    have hS := raw_eval_mem hb hbf hrf hα hK
    have hm := (hs _ _ _ _ _ _ _ (hsub hB) hS).mp (h K hK)
    rw [← h1] at hm
    have hQ := hm.hasCCC (hsub hB) (hsub ht) hS (h1 ▸ aleph1In_subset)
      (Q := I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hα) (apply_mem_codomain hbf hα) hg hK)
      rfl rfl (T := T.lift hsub) hTP hTc
    refine prod_hasCCC_comm (b3_prod_hasCCC_of_sigmaCentred _ _ ⟨{{∅}}, singleton_mem (singleton_mem
      (empty_mem _)), isCountableIn_singleton (singleton_mem (empty_mem _)), fun C hC ↦ ?_,
        fun p hp ↦ ⟨{∅}, ZFSet.mem_singleton.mpr rfl, hp⟩⟩ hQ)
    rw [ZFSet.mem_singleton.mp hC]
    refine ⟨subset_rfl, fun F _ hF _ ↦ ⟨∅, ZFSet.mem_singleton.mpr rfl, fun p hp ↦ ?_⟩⟩
    rw [ZFSet.mem_singleton.mp (hF hp)]
    exact ForcingPoset.le_refl _ _ (ZFSet.mem_singleton.mpr rfl)
  · have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hS := raw_eval_mem hb hbf hrf hα hK
    have hc2 : HasInjectionIn (M.extend _ hK).carrier
        (powersetIn (M.extend _ hK).carrier ZFSet.omega) I.W := by
      have h := (ccc_aleph2_poset_pow1To2_of_pow1To2 M _ hc
        (hasInjectionIn_conds_wide (ZFSet.mem_insert_of_mem _ hα)) hpow hK).1
      rwa [ccc_aleph2In_eq M _ hc hK] at h
    have hWW' : HasInjectionIn (M.extend _ hK).carrier (ZFSet.prod I.W I.W) I.W :=
      let ⟨f, hf, h⟩ := hWW; ⟨f, hsub hf, h⟩
    have hw : ZFSet.omega ⊆ I.W := omega_subset_alephNatIn 2
    let S := I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)
    by_cases hS0 : S = ∅
    · obtain ⟨R, hR, hRs, h⟩ := Hechler.exists_isCopy_of_power (hsub I.W_mem) hw hWW' hc2
      exact ⟨R, hR, hRs, (hs _ _ _ _ _ _ _ (hsub hB) hS).mpr (.inl ⟨hS0, h⟩)⟩
    by_cases hA : Admissible (M.extend _ hK).carrier t (aleph1In M.carrier) S
    · exact ⟨_, pad_mem (hsub ho) hS (hsub I.W_mem), ZFSet.sep_subset,
        (hs _ _ _ _ _ _ _ (hsub hB) hS).mpr (.inr (.inl ⟨hS0, hA, rfl⟩))⟩
    · obtain ⟨R, hR, hRs, h⟩ := Avoid.exists_isCopy_of_power (hsub I.W_mem) hw hWW' hc2 (hsub hB) hS
      exact ⟨R, hR, hRs, (hs _ _ _ _ _ _ _ (hsub hB) hS).mpr (.inr (.inr ⟨hS0, hA, h⟩))⟩
  · exact (hs (M.extend _ hK).carrier _ _ _ _ _ _ (subset_genericExtension _ hK.one_mem hB)
      (raw_eval_mem hb hbf hrf hβ hK)).mp ((h β hβ).2 K hK)

namespace IsMixed

variable {hb hbf} {raw B t : ZFSet.{u}} (h : IsMixed hb hbf raw B t)
include h

/-- The iterands are preorders. -/
theorem good {β : ZFSet.{u}} (hβ : β ∈ (wide M.carrier).L) :
    (wide M.carrier).Good β ((wide M.carrier).le book β) (apply book β) :=
  good_of_mixed hb hbf hβ (h β hβ).2

variable (hrf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names raw) (hB : B ∈ M.carrier)
  {T : ForcingPoset M.carrier} (hTP : T.P = t)
  (hTc : ∀ s ∈ t, ∀ s' ∈ t, (∃ r ∈ t, s ⊆ r ∧ s' ⊆ r) → T.Compat s s')
include hrf hB hTP hTc

/-- The iterands are ccc in the extension by the earlier part. -/
theorem stage_hasCCC {β : ZFSet.{u}} (hβ : β ∈ (wide M.carrier).L) {K : Set ZFSet.{u}}
    (hK : IsGeneric ((wide M.carrier).before hb hbf hβ) K) :
    HasCCC (M.extend _ hK).carrier ((wide M.carrier).stagePoset hb hbf
      (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ) (h.good hβ) hK) := by
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (h β hβ).1 hK
  have hm := (h β hβ).2 K hK
  rw [← h1] at hm
  exact hm.hasCCC (hsub hB) (hsub (hTP ▸ T.P_mem)) (raw_eval_mem hb hbf hrf hβ hK)
    (h1 ▸ aleph1In_subset) rfl rfl (T := T.lift hsub) hTP hTc

/-- The product of each stage with a ccc poset on the tree is ccc. -/
theorem prod_ccc (hT : HasCCC M.carrier T) (α : ZFSet.{u})
    (hα : α ∈ insert (wide M.carrier).L (wide M.carrier).L) :
    HasCCC M.carrier (b3ProdPoset ((wide M.carrier).poset book hb hbf α hα) T) := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  refine (wide M.carrier).prod_ccc hb hbf T hT α hα fun β hβ hβα ↦
    (wide M.carrier).stageCCC_of_prod hb hbf T hβ fun hg K hK ↦ ?_
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (h β hβ).1 hK
  have hm := (h β hβ).2 K hK
  rw [← h1] at hm
  have hTt := thinIn_of_prod_hasCCC (h β hβ).1
    (prod_hasCCC_comm (ih β hβα (ZFSet.mem_insert_of_mem _ hβ))) hK
  exact hm.prod_hasCCC (hsub hB) (hsub (hTP ▸ T.P_mem)) (raw_eval_mem hb hbf hrf hβ hK)
    (h1 ▸ aleph1In_subset) rfl rfl (T := T.lift hsub) hTP hTc fun A hA h ↦ hTt A hA h.1 h.2

/-- Each stage is ccc. -/
theorem ccc (hT : HasCCC M.carrier T) (α : ZFSet.{u})
    (hα : α ∈ insert (wide M.carrier).L (wide M.carrier).L) :
    HasCCC M.carrier ((wide M.carrier).poset book hb hbf α hα) :=
  hasCCC_of_prod (h.prod_ccc hrf hB hTP hTc hT α hα)

/-- The iteration keeps eventually splitting sequences. -/
theorem eventuallySplits (hT : HasCCC M.carrier T) {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (h0 : Hechler.EventuallySplits M.carrier A (aleph1In M.carrier))
    (α : ZFSet.{u}) (hα : α ∈ insert (wide M.carrier).L (wide M.carrier).L) (G : Set ZFSet.{u})
    (hG : IsGeneric ((wide M.carrier).poset book hb hbf α hα) G) :
    Hechler.EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  let I := wide M.carrier
  have hc := h.ccc hrf hB hTP hTc hT
  refine I.eventuallySplits_of_steps hb hbf hA h0 hc (fun β hβ hδ K hK hL hs ↦ ?_) α hα G hG
  have hsub : M.carrier ⊆ (M.extend _ hL).carrier := subset_genericExtension _ hL.one_mem
  have hS := raw_eval_mem hb hbf hrf hβ hL
  have h1 : aleph1In (M.extend _ hL).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (h β hβ).1 hL
  have hm := (h β hβ).2 _ hL
  obtain ⟨hr, hz, -⟩ := hm.preorder (omega_subset_aleph1In ZFSet.omega_zero) I.zero
  refine I.step_of_test_sets hb hbf hA hβ hδ (hc _ _) (hc _ _) (h.good hβ) hK hL rfl hr hz
    (fun Neg hn Pos hnm hpm hnp ξ₀ hex ↦ ?_) hs
  rcases hm with ⟨-, e, he, hc⟩ | ⟨-, hA, hR⟩ | ⟨-, -, e, he, hc⟩
  · exact Hechler.exists_test_sets hc (hsub I.W_mem) he hn hnm hpm hnp ZFSet.sep_subset hex
  · have hQ := h.stage_hasCCC hrf hB hTP hTc hβ hL
    rw [hR] at hnm hpm hex ⊢
    rw [← h1] at hA hnm hpm hex hR ⊢
    let Q := I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ)
      (h.good hβ) hL
    exact CountableTraces.exists_test_sets (h1 ▸ aleph1In_subset) hS hA.traces (Q := Q)
      rfl hR hQ hA.trans hn hnm hpm hnp hex
  · exact Avoid.exists_test_sets hc (hsub hB) hS (hsub I.W_mem) he hn hnm hpm hnp
      ZFSet.sep_subset hex

omit hrf hB hTP hTc in
/-- A stage at which `raw` names the empty relation uses Hechler forcing. -/
theorem isHechlerStage {β : ZFSet.{u}} (hβ : β ∈ (wide M.carrier).L)
    (h0 : apply raw β = ZFSet.prod (ZFSet.prod (wide M.carrier).W (wide M.carrier).W) {∅}) :
    (wide M.carrier).IsHechlerStage hb hbf hβ := by
  refine ⟨h.good hβ, fun K hK ↦ ?_⟩
  have hS : (wide M.carrier).eval (apply raw β)
      (genericSet ((wide M.carrier).before hb hbf hβ) K) = ∅ := by
    refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
    obtain ⟨hz, x, hx, -⟩ := ZFSet.mem_sep.mp hz
    have hf := ((mem_funsIn (prod_mem (wide M.carrier).W_mem (wide M.carrier).W_mem)
      (cntSubsetsIn_mem ((wide M.carrier).conds_mem (wide M.carrier).L_mem))).mp
        (wide M.carrier).empty_nice).2
    rw [h0, apply_eq_of_mem (isFunction_of_isFunc hf)
      (ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩)] at hx
    exact ZFSet.notMem_empty _ hx
  rcases (h β hβ).2 K hK with ⟨-, hc⟩ | ⟨hne, -⟩ | ⟨hne, -⟩
  exacts [hc, (hne hS).elim, (hne hS).elim]

end IsMixed

end Frame

end TopologyByExample.Forcing
