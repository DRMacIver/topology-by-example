/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.PaneBridge
public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Commute
public import TopologyByExample.Forcing.Capture.Mixed.TraceStep.Earlier
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Sacks.Luzin
import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# Facts for the comparison of two extensions

The proof that the last model has no binary Souslin tree compares two extensions by means of an
elementary bridge. This file has the general facts which it needs.

* `bridge_forces`: a bridge which maps one poset to another one preserves the forcing relation
  of `H(θ)`, for every formula.
* `bridge_fixes_aleph2In`: a bridge from a model to itself fixes `ω₂`.
* `bridge_record_eq_parts`: a bridge which maps one code of a poset to another one maps the parts
  of the code.
* `IsBinarySouslinTreeIn.of_subset`: a binary Souslin tree stays one in a smaller model with the
  same `ω₁`.
* `exists_small_of_list`: a finite list of sets of the model lies in a set of size at most `ℵ₁`.
* `part_congr`, `generic_of_later`, `generic_of_record_eq`, `record_order_congr`: filters
  and orders which are described in two ways.
* `old_cut_old`, `old_cut_order`: earlier orders are complete suborders of later ones.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel Elementary CaptureMixed CaptureStages CaptureCuts FormulaMeta

variable {M : CTM.{u}} {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {θ K : ZFSet.{u}}

/-- A binary Souslin tree stays one in a smaller model with the same `ω₁`. -/
theorem IsBinarySouslinTreeIn.of_subset {T : ZFSet.{u}} (hVW : V ⊆ W)
    (h1 : aleph1In V = aleph1In W) (hT : IsBinarySouslinTreeIn W T) : IsBinarySouslinTreeIn V T :=
  ⟨h1 ▸ hT.1, hT.2.1, hT.2.2.1, hT.2.2.2.1, h1 ▸ hT.2.2.2.2.1, fun A hA hs ha ↦ by
    by_contra hn
    have hi := (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hA omega_mem hn).in_larger_model hVW
    change HasInjectionIn W (aleph1In V) A at hi
    rw [h1] at hi
    exact not_hasInjectionIn_cardSuccIn omega_mem (hasInjectionIn_trans aleph1In_mem (hVW hA)
      omega_mem hi (hT.2.2.2.2.2 A (hVW hA) hs ha))⟩

/-- Finitely many sets of the model lie in a set of the model of size at most `ℵ₁`. -/
theorem exists_small_of_list (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ V) :
    ∃ X ∈ V, (∀ x ∈ l, x ∈ X) ∧ HasInjectionIn V X (aleph1In V) := by
  have h₁ := hasInjectionIn_of_subset (omega_mem (M := V)) (omega_subset_aleph1In (M := V))
  induction l with
  | nil => exact ⟨∅, empty_mem _, fun _ h ↦ (List.not_mem_nil h).elim,
      hasInjectionIn_trans (empty_mem _) omega_mem aleph1In_mem isCountableIn_empty h₁⟩
  | cons a t ih =>
    obtain ⟨X, hX, ht, hi⟩ := ih fun x hx ↦ hl x (List.mem_cons_of_mem a hx)
    have ha := singleton_mem (hl a List.mem_cons_self)
    refine ⟨{a} ∪ X, union_mem ha hX, fun x hx ↦ ZFSet.mem_union.mpr ?_,
      hasInjectionIn_union_aleph1 ha hX (hasInjectionIn_trans ha omega_mem aleph1In_mem
        (isCountableIn_singleton (hl a List.mem_cons_self)) h₁) hi⟩
    exact (List.mem_cons.mp hx).imp ZFSet.mem_singleton.mpr (ht x)

/-- Two filters with the same part on larger orders have the same part on smaller ones. -/
theorem part_congr {P₁ Q₁ : ForcingPoset V} {P₂ Q₂ : ForcingPoset W}
    (h₁ : P₁.P ⊆ Q₁.P) (h₂ : P₂.P ⊆ Q₂.P) (hP : P₁.P = P₂.P) {G H : Set ZFSet.{u}}
    (h : part Q₁ G = part Q₂ H) : part P₁ G = part P₂ H := by
  ext p
  have hp := Set.ext_iff.mp h p
  have h₁ := @h₁ p
  have h₂ := @h₂ p
  simp only [mem_part, hP] at *
  tauto

/-- A filter which is generic for an order read in a larger model is generic for the order. -/
theorem generic_of_later {hs : V ⊆ W} {P : ForcingPoset V} {Q : ForcingPoset W}
    {J : Set ZFSet.{u}} (he : Q = later P hs) (hG : IsGeneric Q J) : IsGeneric P J := by
  subst he
  exact CaptureMixed.generic_down _ hG

/-- Genericity depends only on the model and on the code of the order. -/
theorem generic_of_record_eq (h : V = W) {P : ForcingPoset V} {Q : ForcingPoset W}
    (hr : record P = record Q) {G : Set ZFSet.{u}} (hG : IsGeneric P G) : IsGeneric Q G := by
  subst h
  exact record_inj hr ▸ hG

/-- The order of a layout depends only on the filter. -/
theorem record_order_congr {L : Layout M} {i : ZFSet.{u}} {hi : i ∈ L.δ}
    {G H : Set ZFSet.{u}} (he : G = H) (hG : IsGeneric (L.hor hi) G)
    (hH : IsGeneric (L.hor hi) H) : record (L.order hG) = record (L.order hH) := by
  subst he
  rfl

/-- An earlier order is a complete suborder of a later one, read in a common extension. -/
theorem old_cut_old {L : Layout M} {i j k : ZFSet.{u}} {hi : i ∈ L.δ} {G : Set ZFSet.{u}}
    (hG : IsGeneric (L.hor hi) G) (hj : j ∈ L.δ) (hk : k ∈ L.δ) (hjk : j ⊆ k) (hs : k ⊆ i) :
    Cut (L.old hG hj (hjk.trans hs)) (L.old hG hk hs) :=
  CaptureNoNew.between (L.old_live hG _ _) (L.old_live hG _ _) hj hk hjk

/-- An earlier order is a complete suborder of the current one. -/
theorem old_cut_order {L : Layout M} {i j : ZFSet.{u}} {hi : i ∈ L.δ} {G : Set ZFSet.{u}}
    (hG : IsGeneric (L.hor hi) G) (hj : j ∈ L.δ) (hs : j ⊆ i) :
    Cut (L.old hG hj hs) (L.order hG) :=
  CaptureNoNew.between (L.old_live hG _ _) (L.live hG) hj hi hs

/-- A bridge which maps the code of a poset to `⟨p, l, o⟩` maps its parts to `p` and `l`. -/
theorem bridge_record_eq_parts (b : PaneBridge V W θ K) {Q : ForcingPoset V}
    {p l o : ZFSet.{u}} (hK : record Q ∈ K) (hm : b.map (record Q) = triple p l o) :
    Q.P ∈ K ∧ Q.le ∈ K ∧ b.map Q.P = p ∧ b.map Q.le = l := by
  obtain ⟨hP, hL⟩ := b.source.unpair hK
  obtain ⟨hLe, h1⟩ := b.source.unpair hL
  rw [record, triple, b.pair hP hL, b.pair hLe h1] at hm
  simp only [triple, ZFSet.pair_inj] at hm
  exact ⟨hP, hLe, hm.1, hm.2.1⟩

/-- A bridge which maps `P` to `Q` preserves the forcing relation of `H(θ)`. -/
theorem bridge_forces (b : PaneBridge V W θ K) {P : ForcingPoset V} {Q : ForcingPoset W}
    (hP : Fits P θ) (hQ : Fits Q θ) (hPK : P.P ∈ K) (hLK : P.le ∈ K) (hmP : b.map P.P = Q.P)
    (hmL : b.map P.le = Q.le) (φ : ZFFormula) {p : ZFSet.{u}} (hp : p ∈ K) {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ K) :
    ForcesInHTheta P θ φ p ρ ↔ ForcesInHTheta Q θ φ (b.map p) (b.map ∘ ρ) := by
  obtain ⟨ψ, hψ⟩ := Elementary.formula φ
  rw [← hψ P hP (b.source.member hp) fun i ↦ b.source.member (hρ i),
    ← hψ Q hQ (ρ := b.map ∘ ρ) (b.image hp) fun i ↦ b.image (hρ i),
    b.transfer ψ (args P p ρ) fun | 0 => hPK | 1 => hLK | 2 => hp | n + 3 => hρ n]
  refine iff_of_eq (congrArg _ (funext fun i ↦ ?_))
  rcases i with _ | _ | _ | i
  exacts [hmP, hmL, rfl, rfl]

/-- A bridge from a model to itself fixes `ω₂`: this is the only ordinal which does not inject
into `ω₁` although its members do. -/
theorem bridge_fixes_aleph2In (b : PaneBridge V V θ K) (hK : aleph2In V ∈ K) :
    b.map (aleph2In V) = aleph2In V := by
  have h1 := b.source.aleph1_mem
  have hc := isOrdinal_aleph2In (M := V)
  have hi {x : ZFSet.{u}} (hx : x ∈ HThetaSpace V θ) :
      HasInjectionIn (HThetaSpace V θ) x (aleph1In V) ↔ HasInjectionIn V x (aleph1In V) :=
    ⟨fun ⟨f, hf, h⟩ ↦ ⟨f, b.source.sub hf, h⟩,
      fun ⟨f, hf, h⟩ ↦ ⟨f, b.source.subset hf (b.source.prod hx h1) h.1.1, h⟩⟩
  have hI : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ HasInjectionIn T (ρ 0) (ρ 1) :=
    (PureDelta0.isInjection 1 2 0).toPureFormula.ex
  obtain ⟨φ, hφ⟩ := (PureDelta0.isOrdinal 0).toPureFormula.and
    (hI.not.and (PureFormula.ball 0 (hI.reindex fun | 0 => 0 | 1 => 2 | n => n)))
  have h {x : ZFSet.{u}} (hx : x ∈ HThetaSpace V θ) :
      Realize (HThetaSpace V θ) φ (envOfList [x, aleph1In V]) ↔ x = aleph2In V := by
    rw [hφ _ (fun _ _ ↦ b.source.down) _ fun i ↦ by
      rcases i with _ | _ | _
      exacts [hx, h1, b.source.toHThetaSize.empty]]
    change x.IsOrdinal ∧ ¬HasInjectionIn _ x (aleph1In V) ∧
      (∀ y ∈ x, HasInjectionIn _ y (aleph1In V)) ↔ _
    have hd : (∀ y ∈ x, HasInjectionIn (HThetaSpace V θ) y (aleph1In V)) ↔
        ∀ y ∈ x, HasInjectionIn V y (aleph1In V) :=
      forall₂_congr fun y hy ↦ hi (b.source.down hx hy)
    rw [hi hx, hd]
    have hn := not_hasInjectionIn_cardSuccIn (M := V) aleph1In_mem
    refine ⟨fun ⟨ho, h, h'⟩ ↦ ?_, fun e ↦ e ▸ ⟨hc, hn, fun y hy ↦
      hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hy⟩⟩
    rcases ho.mem_trichotomous hc with e | e | e
    exacts [(h (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem e)).elim, e, (hn (h' _ e)).elim]
  refine (h (b.image hK)).mp ?_
  have ht := (b.transfer φ (envOfList [aleph2In V, aleph1In V])
    (b.source.listed (by simp [hK, b.pane.first]))).mp ((h (b.source.member hK)).mpr rfl)
  convert ht using 1
  funext i
  rcases i with _ | _ | _
  exacts [rfl, b.first_fix.symm, b.empty.symm]

end TopologyByExample.Forcing.CaptureFinal
