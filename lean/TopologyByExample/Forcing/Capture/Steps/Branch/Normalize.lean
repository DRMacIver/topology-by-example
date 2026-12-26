/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Support

/-!
# Simultaneous replacement by bounded names

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

open CaptureIteration CapturePatterns CaptureVertices
open TreePoset (ctbl ctbl_mem mem_ctbl)
open RandomGuess (checks checks_mem mem_checks)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {Ω π α β γ η ξ k l a b n B C D E F X Y U R S T p q r x y z f m t L J c i j A : ZFSet.{u}}

open CaptureEvents

/-- Open event representing a name for a subset of a fixed old domain. -/
theorem read_subset (hx : X ∈ M.carrier) (ha : Name P a)
    (hs : ∀ G, IsGeneric P G → val G a ⊆ X) :
    ∃ E, Code P X E ∧ ∀ G, IsGeneric P G → eval X E G = val G a := by
  obtain ⟨E, he, hv⟩ := read_name P hx ha.mem ha.isName
  refine ⟨_, he, fun G hg ↦ ?_⟩
  ext t
  rw [eval, ZFSet.mem_sep]
  exact ⟨fun h ↦ (hv _ hg _ h.1).mp h.2, fun h ↦
    ⟨hs _ hg h, (hv _ hg _ (hs _ hg h)).mpr h⟩⟩

/-- A name for a subset of the node set can always be put in the pool. -/
theorem normalize (ho : P.one = ∅) (ha : Name P a)
    (hs : ∀ G, IsGeneric P G → val G a ⊆ nodes (aleph1In M.carrier)) :
    ∃ b ∈ pool M.carrier P.P, ∀ G, IsGeneric P G → val G b = val G a := by
  have hx := nodes_mem (aleph1In_mem (M := M.carrier))
  obtain ⟨E, he, hv⟩ := read_subset hx ha hs
  obtain ⟨b, hb, hsub, hb', -⟩ := write_name ho he hx (fun _ h ↦ h) P.P_mem (fun _ h ↦ h)
    (by
      rintro G hg t ⟨p, hp, ht⟩
      exact ⟨(ZFSet.pair_mem_prod.mp (he.sub ht)).2, _, hg.subset hp, hp, ht⟩)
  exact ⟨_, (mem_powersetIn (prod_mem (checks_mem (empty_mem _) hx) P.P_mem)).mpr
    ⟨hb, hsub⟩, fun G hg ↦ (hb' G hg).trans (hv G hg)⟩

/-- Under the countable chain condition, a name for a countable subset
of the node set can be replaced by a single small label. -/
theorem normalize_small (ho : P.one = ∅) (hc : HasCCC M.carrier P) (ha : Name P a)
    (hs : ∀ G, IsGeneric P G → val G a ⊆ nodes (aleph1In M.carrier))
    (hcnt : ∀ G, ∀ hg : IsGeneric P G, IsCountableIn (M.extend _ hg).carrier (val G a)) :
    ∃ b ∈ labels M.carrier P.P, ∀ G, IsGeneric P G → val G b = val G a := by
  have hx := nodes_mem (aleph1In_mem (M := M.carrier))
  obtain ⟨E, he, hv⟩ := read_subset hx ha hs
  have hE := he.mem
  obtain ⟨Y, hy, hxy, hyc, hh⟩ := CaptureWide.possible hc hx (R := At E)
    (by zfdef [def_at]) (fun _ _ h _ ↦ he.down h) (by
      intro G hg
      refine ⟨_, ha.value hg, hs _ hg, hcnt _ hg, ?_⟩
      intro p hp t _ ht
      rw [← hv _ hg, he.eval_iff]
      exact ⟨_, hp, ht⟩)
  obtain ⟨S, hS, hs', hsc, hh'⟩ := thin_columns hc he hy hyc
  obtain ⟨b, hb, hsub, hb', hsub'⟩ := write_name ho he hy hxy hS hs' (by
    intro G hg t ht
    have hty : t ∈ Y := by
      obtain ⟨p, hp, hp'⟩ := ht
      exact hh _ (hg.subset hp) _ (ZFSet.pair_mem_prod.mp (he.sub hp')).2 hp'
    exact ⟨hty, hh' _ hg _ hty ht⟩)
  have hy' := checks_mem (empty_mem M.carrier) hy
  have hyc' := isCountableIn_of_hasInjectionIn hy' hy (checks_small hy) hyc
  refine ⟨_, (mem_ctbl (prod_mem (checks_mem (empty_mem _) hx) P.P_mem)).mpr
    ⟨hb, hsub', ?_⟩, fun _ hg ↦ (hb' _ hg).trans (hv _ hg)⟩
  exact isCountableIn_of_subset hb (prod_mem hy' hS) hsub (isCountableIn_prod hy' hS hyc' hsc)


end TopologyByExample.Forcing.CaptureBranch
