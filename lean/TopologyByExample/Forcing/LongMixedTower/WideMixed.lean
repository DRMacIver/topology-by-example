/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Poset
public import TopologyByExample.Forcing.LongMixedTower.WidePad
public import TopologyByExample.Forcing.LongMixedTower.WideStages
import TopologyByExample.Forcing.CoherentTree.Iteration
import TopologyByExample.Forcing.HechlerQSet.Preserve
import TopologyByExample.Forcing.LongMixedTower.WideParam

/-!
# A mixed iteration with a large continuum

Let `2^ℵ₁ = ℵ₂`, let `t` be a tree and let `B` be a sequence of sets of natural numbers. There is an
iteration of length `ω₂` with finite supports in which each relation `S` on `ω₁` in the final model
is used cofinally often. If `S` is empty then the iterand is Hechler forcing. If `S` is a ccc order
with countable traces whose product with `t` is ccc, then the iterand is this order. Otherwise the
iterand avoids the rows selected by row zero of `S`. It takes the rows from `S` itself when
there are entries outside row zero, and from `B` otherwise.

* `FSFrame.exists_mixed_book`: the iteration.
* `FSFrame.IsMixed.prod_ccc`: its product with the tree is ccc.
* `FSFrame.IsMixed.eventuallySplits`: it keeps eventually splitting sequences.

The proofs are adapted from `TopologyByExample.Forcing.HechlerQSet` and
`TopologyByExample.Forcing.HechlerSouslin`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree HechlerSouslin

open Classical in
/-- Use the proposal itself as the rows to be avoided when it supplies any nonzero row.
Proposals consisting of row zero alone select rows of the fixed ground family. -/
@[expose] noncomputable def proposalRows (B S : ZFSet.{u}) : ZFSet.{u} :=
  if ∃ x y, ZFSet.pair x y ∈ S ∧ x ≠ ∅ then S else B

theorem proposalRows_mem {N : Set ZFSet.{u}} {B S : ZFSet.{u}} (hB : B ∈ N) (hS : S ∈ N) :
    proposalRows B S ∈ N := by
  unfold proposalRows
  split <;> assumption

private theorem exists_rows_property : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop,
    PureFormula Φ ∧ ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (R O B S : ZFSet.{u}), B ∈ N →
      S ∈ N → (Φ N (Avoid.env R S O (ZFSet.pair Hechler.FS B)) ↔
        ∃ e ∈ N, Avoid.IsCopy (Avoid.small N (proposalRows B S) S) R O e) := by
  obtain ⟨Θ, hΘ, hs⟩ := Avoid.exists_property.{u}
  have ht := (PureDelta0.bex_pair_mem.{u} 1 (PureDelta0.isEmpty 1).not).toPureFormula
  have hr : PureFormula (fun T ρ ↦ Θ T (Avoid.env (ρ 3) (ρ 4) (ρ 5) (ρ 0))) := by
    refine (hΘ.reindex (fun | 0 => 3 | 1 => 4 | 2 => 5 | _ => 0)).of_iff fun T _ ρ _ ↦ ?_
    suffices ρ ∘ (fun | 0 => 3 | 1 => 4 | 2 => 5 | _ => 0 : ℕ → ℕ) =
        Avoid.env (ρ 3) (ρ 4) (ρ 5) (ρ 0) by rw [this]
    funext i
    rcases i with _ | _ | _ | _ <;> rfl
  have h := (ht.not.and hΘ).or (ht.and (PureFormula.bex_pair 3
    (.ex ((PureDelta0.isPair 2 4 0).toPureFormula.and hr))))
  refine ⟨_, h, fun N _ R O B S hB hS ↦ ?_⟩
  have aux : (∃ f b, ZFSet.pair Hechler.FS B = ZFSet.pair f b ∧
      ∃ p ∈ N, p = ZFSet.pair f S ∧ Θ N (Avoid.env R S O p)) ↔
      Θ N (Avoid.env R S O (ZFSet.pair Hechler.FS S)) := by
    constructor
    · rintro ⟨f, b, he, p, -, rfl, h⟩
      rwa [← (ZFSet.pair_inj.mp he).1] at h
    · exact fun h ↦ ⟨_, _, rfl, _, pair_mem Hechler.FS_mem hS, rfl, h⟩
  change (¬ (∃ x y, ZFSet.pair x y ∈ S ∧ x ≠ ∅) ∧
      Θ N (Avoid.env R S O (ZFSet.pair Hechler.FS B)) ∨
      (∃ x y, ZFSet.pair x y ∈ S ∧ x ≠ ∅) ∧
      (∃ f b, ZFSet.pair Hechler.FS B = ZFSet.pair f b ∧
        ∃ p ∈ N, p = ZFSet.pair f S ∧ Θ N (Avoid.env R S O p))) ↔ _
  rw [aux, hs _ _ _ _ _ hB hS, hs _ _ _ _ _ hS hS]
  unfold proposalRows
  split
  · rename_i hp
    rw [iff_true_intro hp, not_true_eq_false, false_and, false_or, true_and]
  · rename_i hp
    rw [iff_false_intro hp, not_false_eq_true, false_and, or_false, true_and]

/-- A first-order test for the proposals to be used as preorders. A ternary relation suffices
to keep a successful test valid when passing to an earlier model containing that witness. -/
structure Admission where
  /-- Reserve the empty proposal for Hechler forcing. Otherwise it gives the avoiding
  order with every row finite. -/
  hechler : Bool
  /-- The parameters after the model are the tree, field and proposed order. -/
  accepts : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  formula : PureFormula (fun N ρ ↦ accepts N (ρ 2) (ρ 1) (ρ 0))
  admissible : ∀ {N t o S}, accepts N t o S → Admissible N t o S
  witness : ∀ {N : Set ZFSet.{u}} [TransitiveModel N] {t S},
    accepts N t (aleph1In N) S → ∃ Y ∈ N,
      Y ⊆ ZFSet.prod (ZFSet.prod (aleph1In N) (aleph1In N)) (aleph1In N) ∧
        ∀ K ⊆ N, Y ∈ K → accepts K t (aleph1In N) S

/-- Allow every admissible order. -/
@[expose] def Admission.all : Admission.{u} where
  hechler := true
  accepts := Admissible
  formula := pureFormula_adm
  admissible h := h
  witness h := ⟨∅, empty_mem _, ZFSet.empty_subset _, fun _ hs _ ↦ h.anti hs⟩

/-- The test for the special Hechler proposal. -/
@[expose] def Admission.special (J : Admission.{u}) (S : ZFSet.{u}) : Prop :=
  if J.hechler then S = ∅ else False

theorem Admission.eq_empty {J : Admission.{u}} {S : ZFSet.{u}} (h : J.special S) : S = ∅ := by
  unfold special at h
  split at h <;> first | exact h | contradiction

private theorem Admission.pure_special (J : Admission.{u}) :
    PureFormula (fun _ ρ ↦ J.special (ρ 7)) := by
  unfold special
  by_cases h : J.hechler = true
  · simp only [h, ite_true]
    exact (PureDelta0.isEmpty 7).toPureFormula
  · exact (PureDelta0.eq 7 7).not.toPureFormula.of_iff fun _ _ _ _ ↦ by simp [h]

/-- The relation `R` on `O` is a copy of Hechler forcing, or the order `S` on `o` with countable
traces, or a copy of the avoiding poset determined by `proposalRows B S` and `S`. -/
@[expose] def Mixed (N : Set ZFSet.{u}) [TransitiveModel N] (o B t S O R : ZFSet.{u})
    (J : Admission.{u} := .all) : Prop :=
  (J.special S ∧ ∃ e ∈ N, Hechler.IsCopy N R O e) ∨
  (¬ J.special S ∧ J.accepts N t o S ∧ R = pad o S O) ∨
  (¬ J.special S ∧ ¬ J.accepts N t o S ∧
    ∃ e ∈ N, Avoid.IsCopy (Avoid.small N (proposalRows B S) S) R O e)

private theorem exists_mixed_property (J : Admission.{u}) :
    ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop,
    PureFormula Φ ∧ ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (o B t S O R : ZFSet.{u}), B ∈ N →
      S ∈ N → (Φ N (Avoid.env R S O (ZFSet.pair Hechler.FS (ZFSet.pair (ZFSet.pair Hechler.FS B)
        (ZFSet.pair t o)))) ↔ Mixed N o B t S O R J) := by
  obtain ⟨Φ, hΦ, hs⟩ := Hechler.exists_property.{u}
  obtain ⟨Θ, hΘ, hsΘ⟩ := exists_rows_property.{u}
  -- the variables are `o, t, (t, o), q, _, p, R, S, O`
  have hE := J.pure_special
  have hA := J.formula.reindex (fun | 0 => 7 | 1 => 0 | _ => 1)
  have h := PureFormula.bex_pair 3 (PureFormula.bex_pair 0 (PureFormula.bex_pair 0
    ((hE.and (hΦ.reindex (fun | 0 => 6 | 1 => 8 | _ => 5))).or
      ((hE.not.and (hA.and (pureDelta0_pad 6 0 7 8).toPureFormula)).or
        (hE.not.and (hA.not.and (hΘ.reindex (fun | 0 => 6 | 1 => 7 | 2 => 8 | _ => 3))))))))
  refine ⟨_, h, fun N _ o B t S O R hB hS ↦ ?_⟩
  have key (o' t' x q y p : ZFSet.{u}) (c : ZFSet.{u}) :
      let ρ := envCons o' (envCons t' (envCons x (envCons q (envCons y (envCons p
        (Avoid.env R S O c))))))
      ρ ∘ (fun | 0 => 6 | 1 => 8 | _ => 5 : ℕ → ℕ) = FSBook.env R O p ∧
      ρ ∘ (fun | 0 => 6 | 1 => 7 | 2 => 8 | _ => 3 : ℕ → ℕ) = Avoid.env R S O q := by
    refine ⟨funext fun i ↦ ?_, funext fun i ↦ ?_⟩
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
    obtain ⟨k1, k3⟩ := key o t (ZFSet.pair t o) (ZFSet.pair Hechler.FS B) (ZFSet.pair
      (ZFSet.pair Hechler.FS B) (ZFSet.pair t o)) Hechler.FS _
    rw [k1, k3, hs, hsΘ _ _ _ _ _ hB hS] at h
    exact h
  · intro h
    refine ⟨_, _, rfl, _, _, rfl, _, _, rfl, ?_⟩
    obtain ⟨k1, k3⟩ := key o t (ZFSet.pair t o) (ZFSet.pair Hechler.FS B) (ZFSet.pair
      (ZFSet.pair Hechler.FS B) (ZFSet.pair t o)) Hechler.FS (ZFSet.pair Hechler.FS (ZFSet.pair
        (ZFSet.pair Hechler.FS B) (ZFSet.pair t o)))
    rw [k1, k3, hs, hsΘ _ _ _ _ _ hB hS]
    exact h

namespace Mixed

variable {N : Set ZFSet.{u}} [TransitiveModel N] {B t S O R : ZFSet.{u}}
  {J : Admission.{u}}

/-- The relation is a preorder with greatest element `∅`. -/
theorem preorder {o : ZFSet.{u}} (h : Mixed N o B t S O R J) (h0 : ∅ ∈ o) (h0O : ∅ ∈ O) :
    (∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R) ∧ (∀ ξ ∈ O, ZFSet.pair ξ ∅ ∈ R) ∧
      ∀ ξ ∈ O, ∀ η ∈ O, ∀ ζ ∈ O, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R := by
  rcases h with ⟨-, e, -, hc⟩ | ⟨-, hA, rfl⟩ | ⟨-, -, e, -, hc⟩
  · exact ⟨fun ξ ↦ hc.refl, fun ξ ↦ hc.le_zero h0O, fun ξ hξ η hη ζ hζ ↦ hc.trans hξ hη hζ⟩
  · have hA := J.admissible hA
    refine ⟨fun ξ hξ ↦ (pair_mem_pad h0).mpr ⟨hξ, hξ, hA.refl _ (ret_mem h0)⟩, fun ξ hξ ↦
      (pair_mem_pad h0).mpr ⟨hξ, h0O, (ret_of_mem h0).symm ▸ hA.top _ (ret_mem h0)⟩,
      fun ξ hξ η hη ζ hζ h1 h2 ↦ (pair_mem_pad h0).mpr ⟨hξ, hζ, ?_⟩⟩
    exact hA.trans _ (ret_mem h0) _ (ret_mem h0) _ (ret_mem h0) ((pair_mem_pad h0).mp h1).2.2
      ((pair_mem_pad h0).mp h2).2.2
  · exact ⟨fun ξ ↦ hc.refl, fun ξ ↦ hc.le_zero, fun ξ hξ η hη ζ hζ ↦ hc.trans hξ hη hζ⟩

/-- The product with a ccc poset on the tree is ccc. -/
theorem prod_hasCCC (h : Mixed N (aleph1In N) B t S O R J) (hB : B ∈ N) (ht : t ∈ N) (hS : S ∈ N)
    (hoO : aleph1In N ⊆ O) {Q T : ForcingPoset N} (hQP : Q.P = O) (hQl : Q.le = R) (hTP : T.P = t)
    (hTc : ∀ s ∈ t, ∀ s' ∈ t, (∃ r ∈ t, s ⊆ r ∧ s' ⊆ r) → T.Compat s s') (hT : HasCCC N T) :
    HasCCC N (prodPoset Q T) := by
  rcases h with ⟨-, e, he, hc⟩ | ⟨-, hA, hR⟩ | ⟨-, -, e, he, hc⟩
  · exact prod_hasCCC_of_sigmaCentred Q _ (hc.isSigmaCentredIn hQP hQl he) hT
  · exact (J.admissible hA).linked.pad_prod_hasCCC hoO ht hQP (hQl.trans hR) hTP hTc
  · exact prod_hasCCC_of_sigmaCentred Q _
      (hc.isSigmaCentredIn (proposalRows_mem hB hS) hS hQP hQl he) hT

/-- The relation is ccc. -/
theorem hasCCC (h : Mixed N (aleph1In N) B t S O R J) (hB : B ∈ N) (ht : t ∈ N) (hS : S ∈ N)
    (hoO : aleph1In N ⊆ O) {Q T : ForcingPoset N} (hQP : Q.P = O) (hQl : Q.le = R) (hTP : T.P = t)
    (hTc : ∀ s ∈ t, ∀ s' ∈ t, (∃ r ∈ t, s ⊆ r ∧ s' ⊆ r) → T.Compat s s') : HasCCC N Q := by
  rcases h with ⟨-, e, he, hc⟩ | ⟨-, hA, hR⟩ | ⟨-, -, e, he, hc⟩
  · exact isSigmaCentredIn_implies_hasCCC _ (hc.isSigmaCentredIn hQP hQl he)
  · exact hasCCC_of_prod
      ((J.admissible hA).linked.pad_prod_hasCCC hoO ht hQP (hQl.trans hR) hTP hTc)
  · exact isSigmaCentredIn_implies_hasCCC _
      (hc.isSigmaCentredIn (proposalRows_mem hB hS) hS hQP hQl he)

end Mixed

namespace FSFrame

variable {M : CTM.{u}} {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names book)

/-- The iterand at every stage `β` is of the kind given by the relation named by the entry of `raw`
at `β`, and the stages are ccc. -/
@[expose] def IsMixed (raw B t : ZFSet.{u}) (J : Admission.{u} := .all) : Prop :=
  ∀ (β : ZFSet.{u}) (hβ : β ∈ (wide M.carrier).L),
    HasCCC M.carrier ((wide M.carrier).before hb hbf hβ) ∧
    ∀ (K : Set ZFSet.{u}) (hK : IsGeneric ((wide M.carrier).before hb hbf hβ) K),
      Mixed (M.extend _ hK).carrier (aleph1In M.carrier) B t
        ((wide M.carrier).eval (apply raw β) (genericSet ((wide M.carrier).before hb hbf hβ) K))
        (wide M.carrier).W
        ((wide M.carrier).eval (apply book β) (genericSet ((wide M.carrier).before hb hbf hβ) K)) J

private theorem good_of_mixed {J : Admission.{u}} {raw B t β : ZFSet.{u}}
    (hβ : β ∈ (wide M.carrier).L)
    (h : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric ((wide M.carrier).before hb hbf hβ) K),
      Mixed (M.extend _ hK).carrier (aleph1In M.carrier) B t
        ((wide M.carrier).eval (apply raw β) (genericSet ((wide M.carrier).before hb hbf hβ) K))
        (wide M.carrier).W
        ((wide M.carrier).eval (apply book β)
          (genericSet ((wide M.carrier).before hb hbf hβ) K)) J) :
    (wide M.carrier).Good β ((wide M.carrier).le book β) (apply book β) := by
  let I := wide M.carrier
  refine (I.iter_isPreorder_iff hb hbf (ZFSet.mem_insert_of_mem _ hβ)
    (apply_mem_codomain hbf hβ)).mpr fun K hK ↦ ?_
  obtain ⟨h1, h2, h3⟩ := (h K hK).preorder (omega_subset_aleph1In ZFSet.omega_zero) I.zero
  refine ⟨h1, h2, fun ξ η ζ h h' ↦ ?_⟩
  obtain ⟨hξ, hη, -⟩ := I.mem_eval.mp h
  exact h3 ξ hξ η hη ζ (I.mem_eval.mp h').2.1 h h'

/-- **The mixed iteration.** If `2^ℵ₁ = ℵ₂` then there is an iteration whose iterands are of the
kinds given by the relations which `raw` names. Here `T` is a poset on the tree `t`. -/
theorem exists_mixed_book_for (J : Admission.{u}) (hpow : HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) {raw B t : ZFSet.{u}}
    (hr : raw ∈ M.carrier) (hrf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names raw)
    (hB : B ∈ M.carrier) {T : ForcingPoset M.carrier} (hTP : T.P = t)
    (hTc : ∀ s ∈ t, ∀ s' ∈ t, (∃ r ∈ t, s ⊆ r ∧ s' ⊆ r) → T.Compat s s') :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names book),
      IsMixed hb hbf raw B t J := by
  let I := wide M.carrier
  have ht : t ∈ M.carrier := hTP ▸ T.P_mem
  have ho : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hWW : HasInjectionIn M.carrier (ZFSet.prod I.W I.W) I.W :=
    hasInjectionIn_card_prod_self aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  obtain ⟨Φ, hΦ, hs⟩ := exists_mixed_property J
  refine (I.exists_param_book hΦ (pair_mem Hechler.FS_mem (pair_mem (pair_mem Hechler.FS_mem hB)
    (pair_mem ht ho))) hr hrf (fun book hb hbf α hα hc h ↦ ?_)
      fun book hb hbf α hα hc K hK ↦ ?_).imp fun book ↦ Exists.imp fun hb ↦ Exists.imp
        fun hbf h β hβ ↦ ⟨(h β hβ).1, fun K hK ↦ ?_⟩
  · refine I.stageCCC_of_prod hb hbf _ hα fun hg K hK ↦ ?_
    have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hc hK
    have hS := eval_apply_mem _ hb hbf hrf hα hK
    have hm := (hs _ _ _ _ _ _ _ (hsub hB) hS).mp (h K hK)
    rw [← h1] at hm
    have hQ := hm.hasCCC (hsub hB) (hsub ht) hS (h1 ▸ aleph1In_subset_wide)
      (Q := I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hα) (apply_mem_codomain hbf hα) hg hK)
      rfl rfl (T := T.lift hsub) hTP hTc
    refine prod_hasCCC_comm (prod_hasCCC_of_sigmaCentred _ _ ⟨{{∅}}, singleton_mem (singleton_mem
      (empty_mem _)), isCountableIn_singleton (singleton_mem (empty_mem _)), fun C hC ↦ ?_,
        fun p hp ↦ ⟨{∅}, ZFSet.mem_singleton.mpr rfl, hp⟩⟩ hQ)
    rw [ZFSet.mem_singleton.mp hC]
    refine ⟨subset_rfl, fun F _ hF _ ↦ ⟨∅, ZFSet.mem_singleton.mpr rfl, fun p hp ↦ ?_⟩⟩
    rw [ZFSet.mem_singleton.mp (hF hp)]
    exact ForcingPoset.le_refl _ _ (ZFSet.mem_singleton.mpr rfl)
  · have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hS := eval_apply_mem _ hb hbf hrf hα hK
    have hc2 : HasInjectionIn (M.extend _ hK).carrier
        (powersetIn (M.extend _ hK).carrier ZFSet.omega) I.W := by
      have h := (ccc_aleph2_poset_pow1To2_of_pow1To2 M _ hc
        (hasInjectionIn_conds_wide (ZFSet.mem_insert_of_mem _ hα)) hpow hK).1
      rwa [ccc_aleph2In_eq M _ hc hK] at h
    have hWW' : HasInjectionIn (M.extend _ hK).carrier (ZFSet.prod I.W I.W) I.W :=
      let ⟨f, hf, h⟩ := hWW; ⟨f, hsub hf, h⟩
    have hw : ZFSet.omega ⊆ I.W := omega_subset_alephNatIn 2
    let S := I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)
    by_cases hS0 : J.special S
    · obtain ⟨R, hR, hRs, h⟩ := Hechler.exists_isCopy_of_power (hsub I.W_mem) hw hWW' hc2
      exact ⟨R, hR, hRs, (hs _ _ _ _ _ _ _ (hsub hB) hS).mpr (.inl ⟨hS0, h⟩)⟩
    by_cases hA : J.accepts (M.extend _ hK).carrier t (aleph1In M.carrier) S
    · exact ⟨_, pad_mem (hsub ho) hS (hsub I.W_mem), ZFSet.sep_subset,
        (hs _ _ _ _ _ _ _ (hsub hB) hS).mpr (.inr (.inl ⟨hS0, hA, rfl⟩))⟩
    · obtain ⟨R, hR, hRs, h⟩ := Avoid.exists_isCopy_of_power (hsub I.W_mem) hw hWW' hc2
        (proposalRows_mem (hsub hB) hS) hS
      exact ⟨R, hR, hRs, (hs _ _ _ _ _ _ _ (hsub hB) hS).mpr (.inr (.inr ⟨hS0, hA, h⟩))⟩
  · exact (hs (M.extend _ hK).carrier _ _ _ _ _ _ (subset_genericExtension _ hK.one_mem hB)
      (eval_apply_mem _ hb hbf hrf hβ hK)).mp ((h β hβ).2 K hK)

/-- The mixed iteration allowing all admissible preorders. -/
theorem exists_mixed_book (hpow : HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) {raw B t : ZFSet.{u}}
    (hr : raw ∈ M.carrier) (hrf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names raw)
    (hB : B ∈ M.carrier) {T : ForcingPoset M.carrier} (hTP : T.P = t)
    (hTc : ∀ s ∈ t, ∀ s' ∈ t, (∃ r ∈ t, s ⊆ r ∧ s' ⊆ r) → T.Compat s s') :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names book),
      IsMixed hb hbf raw B t :=
  exists_mixed_book_for .all hpow hr hrf hB hTP hTc

namespace IsMixed

variable {hb hbf} {raw B t : ZFSet.{u}} {J : Admission.{u}} (h : IsMixed hb hbf raw B t J)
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
  exact hm.hasCCC (hsub hB) (hsub (hTP ▸ T.P_mem)) (eval_apply_mem _ hb hbf hrf hβ hK)
    (h1 ▸ aleph1In_subset_wide) rfl rfl (T := T.lift hsub) hTP hTc

/-- The product of each stage with a ccc poset on the tree is ccc. -/
theorem prod_ccc (hT : HasCCC M.carrier T) (α : ZFSet.{u})
    (hα : α ∈ insert (wide M.carrier).L (wide M.carrier).L) :
    HasCCC M.carrier (prodPoset ((wide M.carrier).poset book hb hbf α hα) T) := by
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
  exact hm.prod_hasCCC (hsub hB) (hsub (hTP ▸ T.P_mem)) (eval_apply_mem _ hb hbf hrf hβ hK)
    (h1 ▸ aleph1In_subset_wide) rfl rfl (T := T.lift hsub) hTP hTc fun A hA h ↦ hTt A hA h.1 h.2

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
  refine I.eventuallySplits (h.ccc hrf hB hTP hTc hT) hA h0 (fun β hβ _ K hK C hC hN ↦ ?_) hα hG
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hS := eval_apply_mem _ hb hbf hrf hβ hK
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (h β hβ).1 hK
  rcases (h β hβ).2 K hK with ⟨-, e, he, hc⟩ | ⟨-, hA, hR⟩ | ⟨-, -, e, he, hc⟩
  · exact hc.robust (hsub I.W_mem) he nameValue_subset hC hN
  · rw [← h1] at hA hR
    exact hN.robust_of_traces hC (h.stage_hasCCC hrf hB hTP hTc hβ hK)
      ((J.admissible hA).traces.hasCountableTraces_pad (h1 ▸ aleph1In_subset_wide) rfl hR)
  · exact hc.robust (proposalRows_mem (hsub hB) hS) hS (hsub I.W_mem) he nameValue_subset hC hN

end IsMixed

variable {hb hbf}

/-- The constant empty name assigns the empty relation to every filter. -/
theorem eval_empty (I : FSFrame M.carrier) {x g : ZFSet.{u}}
    (h0 : x = ZFSet.prod (ZFSet.prod I.W I.W) {∅}) :
    I.eval x g = ∅ := by
  refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
  obtain ⟨hz, x, hx, -⟩ := mem_nameValue.mp hz
  have hf := ((mem_funsIn (prod_mem I.W_mem I.W_mem)
    (cntSubsetsIn_mem (I.conds_mem I.L_mem))).mp
      I.empty_nice).2
  rw [h0, apply_eq_of_mem (isFunction_of_isFunc hf)
    (ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩)] at hx
  exact ZFSet.notMem_empty _ hx

/-- A stage at which `raw` names the empty relation uses Hechler forcing. -/
theorem IsMixed.isHechlerStage {raw B t β : ZFSet.{u}} (h : IsMixed hb hbf raw B t)
    (hβ : β ∈ (wide M.carrier).L)
    (h0 : apply raw β = ZFSet.prod (ZFSet.prod (wide M.carrier).W (wide M.carrier).W) {∅}) :
    (wide M.carrier).IsHechlerStage hb hbf hβ := by
  refine ⟨h.good hβ, fun K hK ↦ ?_⟩
  have hS := eval_empty (wide M.carrier) (g := genericSet ((wide M.carrier).before hb hbf hβ) K) h0
  rcases (h β hβ).2 K hK with ⟨-, hc⟩ | ⟨hne, -⟩ | ⟨hne, -⟩
  exacts [hc, (hne hS).elim, (hne hS).elim]

end FSFrame

end TopologyByExample.Forcing
