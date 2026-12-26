/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Indexes

/-!
# Enumerating names for marked tree regions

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

/-- Every tree record over a ccc prefix of size at most ω₁ has an
internal table of names. -/
theorem exists_table (H : TreeName P U) (hCH : CHIn M.carrier)
    (hs : HasInjectionIn M.carrier P.P (aleph1In M.carrier)) :
    ∃ X, Table P U X := by
  obtain ⟨f, hf, hff⟩ := labels_small P.P_mem hCH hs
  let R e a := ∀ η ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
    e = ZFSet.pair η ξ → GoodAt M.carrier P.P P.le U η a ∧
      ∀ c ∈ labels M.carrier P.P, apply f c = ξ → Uses M.carrier P.P P.le U η c a
  have hB := pool_mem P.P_mem
  have hC := labels_mem P.P_mem
  have ho := aleph1In_mem (M := M.carrier)
  have hp := P.P_mem
  have hl := P.le_mem
  have hu := H.mem
  have hd : Definable2 M.carrier R := by
    unfold R
    bookdef [good_def (V := M.carrier), def_app, app_mem]
    refine uses_term ?_ ?_ ?_ ?_ ?_ ?_ <;> zfdef
  have h : ∀ e ∈ entries M.carrier true, ∃ a ∈ pool M.carrier P.P, R e a := by
    intro e he
    obtain ⟨η, hη, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
    by_cases h : ∃ c ∈ labels M.carrier P.P, apply f c = ξ
    · obtain ⟨c, hc, hf⟩ := h
      obtain ⟨a, ha, hg, hh⟩ := H.interpret hη (label_name H.top hc)
      refine ⟨_, ha, fun _ _ _ _ he ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hg, fun d hd he ↦ (hff.apply_inj hc hd (hf.trans he.symm)) ▸ hh⟩
    obtain ⟨a, ha, hg, -⟩ := H.interpret hη (check_name H.top (empty_mem _))
    refine ⟨_, ha, fun _ _ _ _ he ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hg, fun c hc he ↦ (h ⟨c, hc, he⟩).elim⟩
  obtain ⟨X, hx, hxf, hh⟩ := exists_selector_of_definable (entries_mem true) hB hd h
  refine ⟨_, H, hx, hxf, ?_, ?_⟩
  · intro η hη ξ hξ
    exact (hh _ (mem_entries.mpr ⟨hη, hξ⟩) _ hη _ hξ rfl).1
  intro η hη c hc
  have hξ := apply_mem_codomain hff.1 hc
  exact ⟨_, hξ, (hh _ (mem_entries.mpr ⟨hη, hξ⟩) _ hη _ hξ rfl).2 _ hc rfl⟩

namespace Table

variable (H : Table P U X)
include H

/-- Every entry supplies a name. -/
theorem name (ha : a ∈ entries M.carrier true) : Name P (apply X a) :=
  pool_name H.tree.top (apply_mem_codomain H.indexes.1 ha)

/-- Every pair of indices supplies a valid marked region. -/
theorem valid (hg : IsGeneric P G) (hη : η ∈ aleph1In M.carrier)
    (hξ : ξ ∈ aleph1In M.carrier) :
    Valid (M.extend _ hg).carrier (aleph1In M.carrier) (val G U) η
      (val G (apply X (ZFSet.pair η ξ))) :=
  (H.tree.good_iff hη (H.name (mem_entries.mpr ⟨hη, hξ⟩))).mp
    (H.indexes.2.1 _ hη _ hξ) _ hg

/-- Every entry denotes a condition in the interpreted order. -/
theorem condition (hg : IsGeneric P G) (ha : a ∈ entries M.carrier true) :
    val G (apply X a) ∈ (H.tree.poset hg).P := by
  obtain ⟨η, hη, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp ha
  exact (H.valid hg hη hξ).1

/-- A name valid globally at a guide can be indexed by a single tag. -/
theorem global (hη : η ∈ aleph1In M.carrier) (ha : Name P a)
    (h : ∀ G, ∀ hg : IsGeneric P G,
      Valid (M.extend _ hg).carrier (aleph1In M.carrier) (val G U) η (val G a)) :
    ∃ ξ ∈ aleph1In M.carrier, ∀ G, IsGeneric P G →
      val G (apply X (ZFSet.pair η ξ)) = val G a := by
  obtain ⟨c, hc, hh⟩ := H.tree.label ha h
  obtain ⟨ξ, hξ, hv⟩ := H.indexes.2.2 _ hη _ hc
  have hs := (H.tree.uses_iff hη (label_name H.tree.top hc)
    (H.name (mem_entries.mpr ⟨hη, hξ⟩))).mp hv
  exact ⟨_, hξ, fun _ hg ↦ (hs _ hg).2 _ (h _ hg).1 (h _ hg).2 (hh _ hg)⟩

end Table


end TopologyByExample.Forcing.CaptureBranch
