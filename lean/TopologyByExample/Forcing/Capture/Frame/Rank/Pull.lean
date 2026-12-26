/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Rank.Disjoint
public import TopologyByExample.Forcing.Capture.Frame.Events.Borel

/-!
# Pulling a sequence of events back to a lower power

To use descent in arity for forcing events, first make the substitution
on their codes. The resulting names still give Borel events in every
extension, and disjointness at a tuple is preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRank

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {I X m n l f g t A B C D σ α β γ : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}
open CaptureEvents

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {E F p q : ZFSet.{u}}

variable {T : ZFSet.{u}}

/-- Pull back the parameter of an open code. -/
def pull (Q : ForcingPoset V) (T f E : ZFSet.{u}) :=
  ZFSet.pairSep (fun p t ↦ At E p (apply f t)) Q.P T

/-- Membership in the pullback. -/
theorem at_pull {Q : ForcingPoset V} (ht : t ∈ T) (hp : p ∈ Q.P) :
    At (pull Q T f E) p t ↔ At E p (apply f t) :=
  Filling.pair_mem_pairSep.trans ((and_iff_right hp).trans (and_iff_right ht))

/-- The pullback is internal. -/
theorem pull_mem (Q : ForcingPoset V) (ht : T ∈ V) (hf : f ∈ V) :
    ∀ E ∈ V, pull Q T f E ∈ V :=
  fun _ he ↦ pairSep_mem (by zfdef [def_app, app_mem, def_at]) Q.P_mem ht

/-- This operation is definable. -/
theorem def_pull (Q : ForcingPoset V) (ht : T ∈ V) (hf : f ∈ V) :
    Definable2 V fun Y E ↦ Y = pull Q T f E := by
  have hp := Q.P_mem
  refine definable_op₁ _ (pull_mem Q ht hf) ?_
  have h : Definable2 V fun z E ↦ ∃ p ∈ Q.P, ∃ t ∈ T, z = ZFSet.pair p t ∧
      At E p (apply f t) := by zfdef [def_at, def_app, app_mem]
  exact h.of_iff fun _ _ ↦ ZFSet.mem_pairSep.symm

/-- The pullback of an open code is open. -/
theorem pull_code {Q : ForcingPoset V} (ht : T ∈ V) (hf : f ∈ V) (he : Code Q I E) :
    Code Q T (pull Q T f E) := by
  have hev := he.mem
  exact .of_pred ht (by zfdef [def_app, app_mem, def_at]) fun _ _ _ _ h _ _ ha ↦ he.down h ha

/-- Interpretation commutes with pullback. -/
theorem happens_pull (hg : IsGeneric P G) (ht : t ∈ T) :
    Happens (pull P T f E) G t ↔ Happens E G (apply f t) :=
  exists_congr fun _ ↦ and_congr_right fun hp ↦ at_pull ht (hg.subset hp)

/-- The pullback of a Borel name is Borel. -/
theorem Map.borel (h : Map M.carrier X m n f) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) (he : Borel P X m E) :
    Borel P X n (CaptureRank.pull P (tuples M.carrier X n) f E) := by
  have ht := tuples_mem _ hx _ (trans omega_mem hn)
  refine Borel.of_happens (pull_code ht h.mem he.toCode) hx hn fun G hg ↦ ?_
  have hs : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension _ hg.one_mem
  refine ((h.mono hs hx hm hn).pull (hs hx) (trans omega_mem hm) (trans omega_mem hn)
    (he.happens hx hm hg)).of_iff fun t ht ↦ ?_
  rw [tuples_ext hs hx hn] at ht
  exact (happens_pull hg ht).symm

/-- After any substitution, possible changes in a disjoint sequence
of Borel names are eventually thin. -/
theorem Map.thin (h : Map M.carrier X m n f) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hc : HasCCC M.carrier P) (ht : ∀ G, ∀ hg : IsGeneric P G, TraceCCC (M.extend P hg).carrier X)
    {a : ZFSet.{u} → ZFSet.{u}} (hd : Definable2 M.carrier fun E α ↦ E = a α)
    (hv : ∀ α ∈ M.carrier, a α ∈ M.carrier)
    (he : ∀ α ∈ aleph1In M.carrier, Borel P X m (a α))
    (hj : ∀ G, IsGeneric P G → ∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier,
      ∀ t ∈ tuples M.carrier X m, Happens (a α) G t → Happens (a β) G t → α = β) :
    EventuallyThin M.carrier X n fun α t ↦ ∃ p ∈ P.P, At (a α) p (apply f t) := by
  have hu := tuples_mem _ hx _ (trans omega_mem hn)
  let b α := CaptureRank.pull P (tuples M.carrier X n) f (a α)
  have hb (α) (hα : α ∈ aleph1In M.carrier) : Borel P X n (b α) :=
    h.borel hx hm hn (he _ hα)
  have hd' : Definable2 M.carrier fun E α ↦ E = b α := by
    unfold b
    zfdef [def_pull P hu h.mem, hd, hv]
  obtain ⟨δ, hδ, hh⟩ := disjoint_family hc hx hn hu hd'
    (fun _ hα ↦ (hb _ hα).toCode) ht (fun _ hg _ hα ↦ (hb _ hα).happens hx hn hg)
    fun _ hg _ hα _ hβ _ ht he hf ↦ hj _ hg _ hα _ hβ _ (apply_mem_codomain h.func ht)
      ((happens_pull hg ht).mp he) ((happens_pull hg ht).mp hf)
  refine ⟨_, hδ, fun α hα hle ↦ ?_⟩
  obtain ⟨D, hd, hs, hc, hh⟩ := hh _ hα hle
  exact ⟨_, hd, hs, hc, fun _ ht he ha ⟨p, hp, h⟩ ↦
    hh _ ht he ha ⟨_, hp, (at_pull ht hp).mpr h⟩⟩

end TopologyByExample.Forcing.CaptureRank
