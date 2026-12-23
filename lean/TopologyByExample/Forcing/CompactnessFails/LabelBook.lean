/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Admissible
public import TopologyByExample.Forcing.QSetIteration.Class
public import TopologyByExample.Forcing.RandomTreeIteration.Copy
public import TopologyByExample.Forcing.RandomTreeIteration.Step
public import TopologyByExample.Forcing.LongMixedTower.WideNames
public import TopologyByExample.Forcing.LongMixedTower.WidePad
import TopologyByExample.Forcing.CoherentTree.Iteration
import TopologyByExample.Forcing.CoherentTree.ProductChain
import TopologyByExample.Forcing.HechlerQSet.Poset
import TopologyByExample.Forcing.Layer024
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.CompactnessFails.NarrowCopy
import TopologyByExample.Forcing.LongMixedTower.WideParam
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.IndependentSplitting.StageFormula
import all TopologyByExample.Forcing.QSetIteration.Model

/-!
# An iteration with labels and narrow sets over a model with a large continuum

Let `2^ℵ₁ = ℵ₂`, let `t` be a tree and let `d` be the data of an escaping sequence. There is an
iteration of length `ω₂` with finite supports in which each relation `S` on `ω₁` in the final model
is used cofinally often. If `S` is a ccc order with countable traces whose product with `t` is ccc,
or an order with a linked colouring and centred colours, then the iterand is this order. Otherwise
the iterand adds a sequence which avoids narrow sets.

* `Frame.exists_labelled_book`: the iteration.
* `Frame.IsLabelled.prod_ccc`: its product with the tree is ccc.

The proofs are adapted from `TopologyByExample.Forcing.HechlerQSet` and
`TopologyByExample.Forcing.HechlerSouslin`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree HechlerSouslin IndependentSplitting

/-- The relation `S` on `o` is a preorder which is admissible for the tree `t` or has a linked
colouring with centred colours. -/
@[expose] def Settled (N : Set ZFSet.{u}) (o t : ZFSet.{u}) (d : EscapeData.{u})
    (Fn S : ZFSet.{u}) : Prop :=
  Admissible N t o S ∨ Nice d Fn ∅ False N S

/-- The relation `R` on `O` is the order `S` on `o`, if this is admissible or linked, and is a copy
of the poset which avoids narrow sets otherwise. -/
@[expose] def Labelled (N : Set ZFSet.{u}) (o t : ZFSet.{u})
    (d : EscapeData.{u}) (Fn L S O R : ZFSet.{u}) : Prop :=
  (Settled N o t d Fn S ∧ R = pad o S O) ∨
  (¬ Settled N o t d Fn S ∧ ∃ e ∈ N, Narrow.IsCopy N ZFSet.omega Hechler.FS L R O e)

/-- The parameters in the definition. -/
private noncomputable def labelParams (o t : ZFSet.{u}) (d : EscapeData.{u}) (Fn L : ZFSet.{u}) :
    List ZFSet.{u} :=
  [t, o, ZFSet.omega, ZFSet.pair ZFSet.omega (ZFSet.pair Hechler.FS L), d.W, d.Z, d.F, Fn, ∅,
    ZFSet.prod d.W ∅]

/-- The variables of the formula for linked relations. -/
private def niceVar : ℕ → ℕ
  | 0 => 13
  | 1 => 1
  | 2 => 0
  | 3 => 7
  | 4 => 6
  | 5 => 5
  | 6 => 4
  | 8 => 9
  | 10 => 2
  | _ => 3

private theorem exists_labelled_property : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop,
    PureFormula Φ ∧ ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (o t : ZFSet.{u})
      (d : EscapeData.{u}) (Fn L S O R : ZFSet.{u}), L ∈ N →
      (Φ N (Avoid.env R S O (tuple (labelParams o t d Fn L))) ↔ Labelled N o t d Fn L S O R) := by
  obtain ⟨Φ, hΦ, hs⟩ := Narrow.exists_property.{u}
  obtain ⟨Θ, hΘ, hsΘ⟩ := exists_niceBy_formula.{u} False 0 1 2 3
  -- the variables are `W × ∅, ∅, Fn, F, Z, W, (ω, FS, L), ω, o, t, R, S, O`
  have hA := pureFormula_adm.{u}.reindex (fun | 0 => 11 | 1 => 8 | _ => 9)
  have hB := PureFormula.ex (PureFormula.ex (hΘ.reindex niceVar))
  have hS := hA.or hB
  obtain ⟨Ψ, hΨ, hsΨ⟩ := exists_tuple_formula ((hS.and (pureDelta0_pad 10 8 11 12).toPureFormula).or
    (hS.not.and (hΦ.reindex (fun | 0 => 10 | 1 => 12 | _ => 6)))) 10
  refine ⟨_, hΨ.reindex (fun | 0 => 3 | n + 1 => n), fun N _ o t d Fn L S O R hL ↦ ?_⟩
  have he : Avoid.env R S O (tuple (labelParams o t d Fn L)) ∘
      (fun | 0 => 3 | n + 1 => n : ℕ → ℕ) = envCons (tuple (labelParams o t d Fn L))
        (Avoid.env R S O (tuple (labelParams o t d Fn L))) := by
    funext i
    match i with
    | 0 => rfl
    | _ + 1 => rfl
  rw [he, hsΨ N _ _ rfl]
  let ρ := tupleEnv (labelParams o t d Fn L) (Avoid.env R S O (tuple (labelParams o t d Fn L)))
  have h1 : ρ ∘ (fun | 0 => 10 | 1 => 12 | _ => 6 : ℕ → ℕ) =
      FSBook.env R O (ZFSet.pair ZFSet.omega (ZFSet.pair Hechler.FS L)) := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | _ + 2 => rfl
  have h2 : (Adm N (ρ ∘ (fun | 0 => 11 | 1 => 8 | _ => 9 : ℕ → ℕ)) ∨ ∃ c ∈ N, ∃ e ∈ N,
      Θ N (envCons e (envCons c ρ) ∘ niceVar)) ↔
      Settled N o t d Fn S := by
    refine or_congr Iff.rfl (exists_congr fun c ↦ and_congr_right fun _ ↦ exists_congr fun e ↦
      and_congr_right fun _ ↦ hsΘ d Fn ∅ N _ fun i ↦ ?_)
    match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => rfl
    | 3 => rfl
    | 4 => rfl
    | 5 => rfl
    | 6 => rfl
    | 7 => rfl
    | _ + 8 => rfl
  refine or_congr (and_congr h2 Iff.rfl) (and_congr (not_congr h2) ?_)
  rw [← hs N L R O hL, ← h1]

/-- The parameters belong to the model. -/
private theorem labelParams_mem {N : Set ZFSet.{u}} [TransitiveModel N] {o t : ZFSet.{u}}
    {d : EscapeData.{u}} {Fn L : ZFSet.{u}} (ho : o ∈ N) (ht : t ∈ N) (hd : d.In N) (hFn : Fn ∈ N)
    (hL : L ∈ N) : tuple (labelParams o t d Fn L) ∈ N := by
  refine tuple_mem ?_
  simp only [labelParams, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  exact ⟨ht, ho, omega_mem, pair_mem omega_mem (pair_mem Hechler.FS_mem hL), hd.W, hd.Z, hd.F, hFn,
    empty_mem N, prod_mem hd.W (empty_mem N)⟩

namespace Settled

variable {N : Set ZFSet.{u}} {o t Fn S : ZFSet.{u}} {d : EscapeData.{u}}

/-- The relation is a preorder with greatest element `∅`. -/
theorem preorder (h : Settled N o t d Fn S) (hW : d.W = o) (h0 : ∅ ∈ o) :
    (∀ ξ ∈ o, ZFSet.pair ξ ξ ∈ S) ∧ (∀ ξ ∈ o, ZFSet.pair ξ ∅ ∈ S) ∧
      ∀ ξ ∈ o, ∀ η ∈ o, ∀ ζ ∈ o, ZFSet.pair ξ η ∈ S → ZFSet.pair η ζ ∈ S → ZFSet.pair ξ ζ ∈ S := by
  subst hW
  rcases h with h | ⟨c, -, e, -, h, -⟩
  · exact ⟨h.refl, fun ξ hξ ↦ h.top ξ hξ _ h0 rfl, h.trans⟩
  · exact ⟨h.refl, h.top, h.trans⟩

end Settled

/-- The padding of an order with centred colours is `σ`-centred. -/
private theorem isSigmaCentredIn_pad {N M : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel M]
    {o O S c : ZFSet.{u}} (hoM : o ∈ M) (h0 : ∅ ∈ o) (hoO : o ⊆ O) {Q : ForcingPoset N}
    (ho : o ∈ N) (hOM : O ∈ M) (hQP : Q.P = O) (hQl : Q.le = pad o S O) (hc : c ∈ N)
    (hcf : ZFSet.IsFunc o ZFSet.omega c) (h : CentredColours o (b3FinSubsetsIn M o) S c) :
    IsSigmaCentredIn N Q := by
  have hO : O ∈ N := hQP ▸ Q.P_mem
  have h0N := empty_mem N
  let c' := ZFSet.pairSep (fun ξ n ↦ (ξ ∈ o ∧ ZFSet.pair ξ n ∈ c) ∨ (ξ ∉ o ∧ ZFSet.pair ∅ n ∈ c)) O
    ZFSet.omega
  have hc' : c' ∈ N := pairSep_mem (by
    exact ((((PureDelta0.mem 0 2).and (PureDelta0.pair_mem 0 1 3)).or ((PureDelta0.mem 0 2).not.and
      (PureDelta0.pair_mem 4 1 3))).toDefinable2 (M := N) [o, c, ∅]
        (by simp [ho, hc, h0N])).of_iff fun _ _ ↦ Iff.rfl) hO omega_mem
  have hm {ξ n : ZFSet.{u}} (hξ : ξ ∈ O) : ZFSet.pair ξ n ∈ c' ↔ ZFSet.pair (ret o ξ) n ∈ c := by
    refine pair_mem_pairSep.trans ⟨fun ⟨_, _, h⟩ ↦ ?_, fun h ↦ ⟨hξ,
      (ZFSet.pair_mem_prod.mp (hcf.1 h)).2, ?_⟩⟩
    · rcases h with ⟨h, h'⟩ | ⟨h, h'⟩
      · rwa [ret_of_mem h]
      · rwa [ret, ite_eq_right h]
    · by_cases hx : ξ ∈ o
      · exact .inl ⟨hx, by rwa [ret_of_mem hx] at h⟩
      · exact .inr ⟨hx, by rwa [ret, ite_eq_right hx] at h⟩
  refine isSigmaCentredIn_of_colours (M := M) Q (hQP ▸ hOM) hc' ?_ fun n hn A hA hAn ↦ ?_
  · rw [hQP]
    refine ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · obtain ⟨n, hn, hu⟩ := hcf.2 _ (ret_mem (a := ξ) h0)
      exact ⟨n, (hm hξ).mpr hn, fun m hm' ↦ hu m ((hm hξ).mp hm')⟩
  · obtain ⟨hAO, hAf⟩ := (mem_finSubsetsIn_iff (hQP ▸ hOM)).mp hA
    rw [hQP] at hAO ⊢
    obtain ⟨ζ, hζ, hb⟩ := h n hn (ZFSet.sep (fun a ↦ ∃ ξ ∈ A, a = ret o ξ) o)
      ((mem_finSubsetsIn_iff hoM).mpr ⟨ZFSet.sep_subset, (hAf.image (ret o)).subset fun a ha ↦ by
        obtain ⟨-, ξ, hξ, rfl⟩ := ZFSet.mem_sep.mp ha
        exact ⟨ξ, hξ, rfl⟩⟩) fun a ha ↦ by
          obtain ⟨-, ξ, hξ, rfl⟩ := ZFSet.mem_sep.mp ha
          exact (hm (hAO hξ)).mp (hAn ξ hξ)
    refine ⟨ζ, hoO hζ, fun ξ hξ ↦ ?_⟩
    rw [hQl, pair_mem_pad h0, ret_of_mem hζ]
    exact ⟨hoO hζ, hAO hξ, hb _ (ZFSet.mem_sep.mpr ⟨ret_mem h0, ξ, hξ, rfl⟩)⟩

namespace Labelled

variable {N : Set ZFSet.{u}} [TransitiveModel N] {t Fn L S O R : ZFSet.{u}} {d : EscapeData.{u}}

/-- The relation is a preorder with greatest element `∅`. -/
theorem preorder {o : ZFSet.{u}} (h : Labelled N o t d Fn L S O R) (hW : d.W = o) (h0 : ∅ ∈ o)
    (h0O : ∅ ∈ O) :
    (∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R) ∧ (∀ ξ ∈ O, ZFSet.pair ξ ∅ ∈ R) ∧
      ∀ ξ ∈ O, ∀ η ∈ O, ∀ ζ ∈ O, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R := by
  rcases h with ⟨hA, rfl⟩ | ⟨-, e, -, hc⟩
  · obtain ⟨h1, h2, h3⟩ := hA.preorder hW h0
    refine ⟨fun ξ hξ ↦ (pair_mem_pad h0).mpr ⟨hξ, hξ, h1 _ (ret_mem h0)⟩, fun ξ hξ ↦
      (pair_mem_pad h0).mpr ⟨hξ, h0O, by rw [ret_of_mem h0]; exact h2 _ (ret_mem h0)⟩,
      fun ξ hξ η hη ζ hζ h h' ↦ (pair_mem_pad h0).mpr ⟨hξ, hζ, ?_⟩⟩
    exact h3 _ (ret_mem h0) _ (ret_mem h0) _ (ret_mem h0) ((pair_mem_pad h0).mp h).2.2
      ((pair_mem_pad h0).mp h').2.2
  · exact ⟨fun ξ ↦ hc.refl, fun ξ ↦ hc.le_zero h0O, fun ξ hξ η hη ζ hζ ↦ hc.trans hξ hη hζ⟩

/-- The relation has a ccc product with the tree, or it is `σ`-centred. -/
private theorem linked_or_centred {M : Set ZFSet.{u}} [TransitiveModel M]
    (h : Labelled N (aleph1In N) t d (b3FinSubsetsIn M (aleph1In N)) L S O R)
    (hW : d.W = aleph1In N) (hoM : aleph1In N ∈ M) (hOM : O ∈ M) (hL : L ∈ N)
    (hoO : aleph1In N ⊆ O) {Q : ForcingPoset N} (hQP : Q.P = O) (hQl : Q.le = R) :
    (Admissible N t (aleph1In N) S ∧ Q.le = pad (aleph1In N) S O) ∨ IsSigmaCentredIn N Q := by
  rcases h with ⟨hA | ⟨c, hc, e, -, -, h⟩, hR⟩ | ⟨-, e, he, hc⟩
  · exact .inl ⟨hA, hQl.trans hR⟩
  · obtain ⟨h1, h2⟩ := h.resolve_right fun h ↦ h.1
    have h3 := h1.colour
    rw [hW] at h2 h3
    exact .inr (isSigmaCentredIn_pad hoM (omega_subset_aleph1In ZFSet.omega_zero) hoO aleph1In_mem
      hOM hQP (hQl.trans hR) hc h3 h2)
  · obtain ⟨c, hcN, h1, -, h3⟩ := hc.exists_clustered_of_mem hL (hQP ▸ Q.P_mem) he
    subst hQP hQl
    exact .inr (isSigmaCentredIn_of_colours (M := M) Q hOM hcN h1.func fun n _ A hA hAn ↦
      h3 {ξ | ξ ∈ A} ((mem_finSubsetsIn_iff hOM).mp hA).2 n hAn)

/-- The product with a ccc poset on the tree is ccc. -/
theorem prod_hasCCC {M : Set ZFSet.{u}} [TransitiveModel M]
    (h : Labelled N (aleph1In N) t d (b3FinSubsetsIn M (aleph1In N)) L S O R)
    (hW : d.W = aleph1In N) (hoM : aleph1In N ∈ M) (hOM : O ∈ M) (hL : L ∈ N)
    (hoO : aleph1In N ⊆ O) (ht : t ∈ N) {Q T : ForcingPoset N} (hQP : Q.P = O) (hQl : Q.le = R)
    (hTP : T.P = t) (hTc : ∀ s ∈ t, ∀ s' ∈ t, (∃ r ∈ t, s ⊆ r ∧ s' ⊆ r) → T.Compat s s')
    (hT : HasCCC N T) : HasCCC N (b3ProdPoset Q T) := by
  rcases h.linked_or_centred hW hoM hOM hL hoO hQP hQl with ⟨hA, hR⟩ | h
  · exact hA.linked.pad_prod_hasCCC hoO ht hQP hR hTP hTc
  · exact b3_prod_hasCCC_of_sigmaCentred Q _ h hT

/-- The relation is ccc. -/
theorem hasCCC {M : Set ZFSet.{u}} [TransitiveModel M]
    (h : Labelled N (aleph1In N) t d (b3FinSubsetsIn M (aleph1In N)) L S O R)
    (hW : d.W = aleph1In N) (hoM : aleph1In N ∈ M) (hOM : O ∈ M) (hL : L ∈ N)
    (hoO : aleph1In N ⊆ O) (ht : t ∈ N) {Q T : ForcingPoset N} (hQP : Q.P = O) (hQl : Q.le = R)
    (hTP : T.P = t) (hTc : ∀ s ∈ t, ∀ s' ∈ t, (∃ r ∈ t, s ⊆ r ∧ s' ⊆ r) → T.Compat s s') :
    HasCCC N Q := by
  rcases h.linked_or_centred hW hoM hOM hL hoO hQP hQl with ⟨hA, hR⟩ | h
  · exact Frame.hasCCC_of_prod (hA.linked.pad_prod_hasCCC hoO ht hQP hR hTP hTc)
  · exact isSigmaCentredIn_implies_hasCCC _ h

end Labelled

namespace Frame

variable {M : CTM.{u}} {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names book)

/-- The iterand at every stage `β` is of the kind given by the relation named by the entry of `raw`
at `β`, and the stages are ccc. -/
@[expose] def IsLabelled (raw t : ZFSet.{u}) (d : EscapeData.{u}) (L : ZFSet.{u}) : Prop :=
  ∀ (β : ZFSet.{u}) (hβ : β ∈ (wide M.carrier).L),
    HasCCC M.carrier ((wide M.carrier).before hb hbf hβ) ∧
    ∀ (K : Set ZFSet.{u}) (hK : IsGeneric ((wide M.carrier).before hb hbf hβ) K),
      Labelled (M.extend _ hK).carrier (aleph1In M.carrier) t d
        (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) L
        ((wide M.carrier).eval (apply raw β) (genericSet ((wide M.carrier).before hb hbf hβ) K))
        (wide M.carrier).W
        ((wide M.carrier).eval (apply book β) (genericSet ((wide M.carrier).before hb hbf hβ) K))

private theorem aleph1In_subset : aleph1In M.carrier ⊆ (wide M.carrier).W :=
  isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In

private theorem good_of_labelled {raw t L β : ZFSet.{u}} {d : EscapeData.{u}}
    (hdW : d.W = aleph1In M.carrier) (hβ : β ∈ (wide M.carrier).L)
    (h : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric ((wide M.carrier).before hb hbf hβ) K),
      Labelled (M.extend _ hK).carrier (aleph1In M.carrier) t d
        (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) L
        ((wide M.carrier).eval (apply raw β) (genericSet ((wide M.carrier).before hb hbf hβ) K))
        (wide M.carrier).W
        ((wide M.carrier).eval (apply book β)
          (genericSet ((wide M.carrier).before hb hbf hβ) K))) :
    (wide M.carrier).Good β ((wide M.carrier).le book β) (apply book β) := by
  let I := wide M.carrier
  refine (I.iter_isPreorder_iff hb hbf (ZFSet.mem_insert_of_mem _ hβ)
    (apply_mem_codomain hbf hβ)).mpr fun K hK ↦ ?_
  obtain ⟨h1, h2, h3⟩ := (h K hK).preorder hdW (omega_subset_aleph1In ZFSet.omega_zero) I.zero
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

/-- **The iteration.** If `2^ℵ₁ = ℵ₂` then there is an iteration whose iterands are of the
kinds given by the relations which `raw` names. Here `T` is a poset on the tree `t`. -/
theorem exists_labelled_book (hpow : HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) {raw t L : ZFSet.{u}}
    {d : EscapeData.{u}} (hr : raw ∈ M.carrier)
    (hrf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names raw) (hd : d.In M.carrier)
    (hdW : d.W = aleph1In M.carrier) (hL : L ∈ M.carrier) {T : ForcingPoset M.carrier}
    (hTP : T.P = t)
    (hTc : ∀ s ∈ t, ∀ s' ∈ t, (∃ r ∈ t, s ⊆ r ∧ s' ⊆ r) → T.Compat s s') :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names book),
      IsLabelled hb hbf raw t d L := by
  let I := wide M.carrier
  have ht : t ∈ M.carrier := hTP ▸ T.P_mem
  have ho : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hWW : HasInjectionIn M.carrier (ZFSet.prod I.W I.W) I.W :=
    hasInjectionIn_card_prod_self aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  obtain ⟨Φ, hΦ, hs⟩ := exists_labelled_property.{u}
  refine (I.exists_param_book hΦ (labelParams_mem ho ht hd (b3FinSubsetsIn_mem ho) hL) hr hrf
    (fun book hb hbf α hα hc h ↦ ?_)
      fun book hb hbf α hα hc K hK ↦ ?_).imp fun book ↦ Exists.imp fun hb ↦ Exists.imp
        fun hbf h β hβ ↦ ⟨(h β hβ).1, fun K hK ↦ ?_⟩
  · refine I.stageCCC_of_prod hb hbf _ hα fun hg K hK ↦ ?_
    have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hc hK
    have hm := (hs _ _ _ _ _ _ _ _ _ (hsub hL)).mp (h K hK)
    rw [← h1] at hm
    have hQ := hm.hasCCC (hdW.trans h1.symm) (h1 ▸ ho) I.W_mem (hsub hL)
      (h1 ▸ aleph1In_subset) (hsub ht)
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
    by_cases hA : Settled (M.extend _ hK).carrier (aleph1In M.carrier) t d
        (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) S
    · exact ⟨_, pad_mem (hsub ho) hS (hsub I.W_mem), ZFSet.sep_subset,
        (hs _ _ _ _ _ _ _ _ _ (hsub hL)).mpr (.inl ⟨hA, rfl⟩)⟩
    · obtain ⟨R, hR, hRs, h⟩ := Narrow.exists_isCopy_of_power (hsub I.W_mem) hw hWW' hc2 (hsub hL)
      exact ⟨R, hR, hRs, (hs _ _ _ _ _ _ _ _ _ (hsub hL)).mpr (.inr ⟨hA, h⟩)⟩
  · exact (hs (M.extend _ hK).carrier _ _ _ _ _ _ _ _
      (subset_genericExtension _ hK.one_mem hL)).mp ((h β hβ).2 K hK)

namespace IsLabelled

variable {hb hbf} {raw t L : ZFSet.{u}} {d : EscapeData.{u}}
  (h : IsLabelled hb hbf raw t d L) (hdW : d.W = aleph1In M.carrier)
include h hdW

/-- The iterands are preorders. -/
theorem good {β : ZFSet.{u}} (hβ : β ∈ (wide M.carrier).L) :
    (wide M.carrier).Good β ((wide M.carrier).le book β) (apply book β) :=
  good_of_labelled hb hbf hdW hβ (h β hβ).2

variable (hL : L ∈ M.carrier)
  {T : ForcingPoset M.carrier} (hTP : T.P = t)
  (hTc : ∀ s ∈ t, ∀ s' ∈ t, (∃ r ∈ t, s ⊆ r ∧ s' ⊆ r) → T.Compat s s')
include hL hTP hTc

/-- The iterands are ccc in the extension by the earlier part. -/
theorem stage_hasCCC {β : ZFSet.{u}} (hβ : β ∈ (wide M.carrier).L) {K : Set ZFSet.{u}}
    (hK : IsGeneric ((wide M.carrier).before hb hbf hβ) K) :
    HasCCC (M.extend _ hK).carrier ((wide M.carrier).stagePoset hb hbf
      (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ) (h.good hdW hβ) hK) := by
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (h β hβ).1 hK
  have hm := (h β hβ).2 K hK
  rw [← h1] at hm
  exact hm.hasCCC (hdW.trans h1.symm) (h1 ▸ aleph1In_mem) (wide M.carrier).W_mem (hsub hL)
    (h1 ▸ aleph1In_subset) (hsub (hTP ▸ T.P_mem)) rfl rfl (T := T.lift hsub) hTP hTc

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
  exact hm.prod_hasCCC (hdW.trans h1.symm) (h1 ▸ aleph1In_mem) (wide M.carrier).W_mem (hsub hL)
    (h1 ▸ aleph1In_subset) (hsub (hTP ▸ T.P_mem)) rfl rfl (T := T.lift hsub) hTP hTc
    fun A hA h ↦ hTt A hA h.1 h.2

/-- Each stage is ccc. -/
theorem ccc (hT : HasCCC M.carrier T) (α : ZFSet.{u})
    (hα : α ∈ insert (wide M.carrier).L (wide M.carrier).L) :
    HasCCC M.carrier ((wide M.carrier).poset book hb hbf α hα) :=
  hasCCC_of_prod (h.prod_ccc hdW hL hTP hTc hT α hα)

end IsLabelled

end Frame

end TopologyByExample.Forcing
