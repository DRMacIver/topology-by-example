/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Rank.Possible

/-!
# Disjoint sequences of names

The chain condition in every extension bounds the possible changes
already in the ground model. A positive ground set here would have to
remain positive somewhere, since the forcing is ccc.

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

/-- The possible tuples of a sequence of events with disjoint Borel
interpretations are eventually confined to small sets. -/
theorem possible_disjoint (hc : HasCCC M.carrier P) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega) (hf : f ∈ M.carrier)
    (he : ∀ α ∈ aleph1In M.carrier, Code P I (apply f α))
    (ht : ∀ G, ∀ hg : IsGeneric P G, TraceCCC (M.extend P hg).carrier X)
    (hb : ∀ G, ∀ hg : IsGeneric P G, ∀ α ∈ aleph1In M.carrier,
      Test (M.extend P hg).carrier X m (Happens (apply f α) G))
    (hj : ∀ G, IsGeneric P G → ∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier,
      ∀ t ∈ tuples M.carrier X m, Happens (apply f α) G t → Happens (apply f β) G t → α = β) :
    EventuallyThin M.carrier X m fun α t ↦ ∃ p ∈ P.P, At (apply f α) p t := by
  refine possible_eventually hc hx hm hf he fun G hg ↦ ?_
  have hs : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
  have hfv := hs hf
  have hgv : genericSet P G ∈ (M.extend P hg).carrier :=
    genericSet_mem_genericExtension P hg.toIsFilter
  have hd : Definable2 (M.extend P hg).carrier fun α t ↦ Happens (apply f α) G t := by
    have hd : Definable2 (M.extend P hg).carrier
        fun α t ↦ ∃ p ∈ genericSet P G, At (apply f α) p t := by zfdef [def_at, def_app, app_mem]
    exact hd.of_iff fun _ _ ↦ by simp only [Happens, mem_genericSet hg.subset]
  refine of_disjoint (hs hx) hm (ht _ hg) hd ?_ ?_
  · rw [ccc_aleph1In_eq M P hc hg]
    exact hb _ hg
  · rw [ccc_aleph1In_eq M P hc hg, tuples_ext hs hx hm]
    exact hj _ hg

/-- Version taking a definable family of names as input. -/
theorem disjoint_family {a : ZFSet.{u} → ZFSet.{u}}
    (hc : HasCCC M.carrier P) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega) (hi : I ∈ M.carrier)
    (hd : Definable2 M.carrier fun E α ↦ E = a α)
    (he : ∀ α ∈ aleph1In M.carrier, Code P I (a α))
    (ht : ∀ G, ∀ hg : IsGeneric P G, TraceCCC (M.extend P hg).carrier X)
    (hb : ∀ G, ∀ hg : IsGeneric P G, ∀ α ∈ aleph1In M.carrier,
      Test (M.extend P hg).carrier X m (Happens (a α) G))
    (hj : ∀ G, IsGeneric P G → ∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier,
      ∀ t ∈ tuples M.carrier X m, Happens (a α) G t → Happens (a β) G t → α = β) :
    EventuallyThin M.carrier X m fun α t ↦ ∃ p ∈ P.P, At (a α) p t := by
  have hv := prod_mem P.P_mem hi
  have hd' : Definable2 M.carrier fun α E ↦ E = a α := by zfdef [hd]
  obtain ⟨f, hf, _, eq⟩ := exists_selector_of_definable aleph1In_mem (powersetIn_mem hv) hd'
    fun _ hα ↦ ⟨_, (mem_powersetIn hv).mpr ⟨(he _ hα).mem, (he _ hα).sub⟩, rfl⟩
  obtain ⟨β, hβ, hh⟩ := possible_disjoint (I := I) hc hx hm hf
    (fun _ hα ↦ by rw [eq _ hα]; exact he _ hα) ht
    (fun _ hg _ hα ↦ by rw [eq _ hα]; exact hb _ hg _ hα)
    (fun _ hg _ hα _ hβ ↦ by rw [eq _ hα, eq _ hβ]; exact hj _ hg _ hα _ hβ)
  exact ⟨_, hβ, fun _ hα hle ↦ by simpa only [eq _ hα] using hh _ hα hle⟩

end TopologyByExample.Forcing.CaptureRank
