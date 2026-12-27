/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AxiomA
public import TopologyByExample.Forcing.Laver.Fusion
public import TopologyByExample.Forcing.Laver.InitialSuccessors
public import TopologyByExample.Forcing.Laver.Trees
public import TopologyByExample.Forcing.Sequence.Append

/-!
# Nested Laver trees indexed by their stems

Choose one condition at the root, then one stronger condition at
each immediate successor of each chosen stem. The predecessor
property alone implies uniqueness and nesting by induction on the
length of the stem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace LaverStates

variable {R T s : ZFSet.{u}} {E : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem dom_lt (u k : ZFSet.{u}) : dom u ∈ dom (snoc u k) :=
  mem_dom.mpr ⟨k, mem_snoc.mpr (.inl rfl)⟩

private theorem prev_eq {u v k l : ZFSet.{u}} (hu : u ∈ finSeqs ZFSet.omega)
    (hv : v ∈ finSeqs ZFSet.omega) (hk : k ∈ ZFSet.omega) (hl : l ∈ ZFSet.omega)
    (he : snoc u k = snoc v l) : u = v := by
  have huv : u ⊆ v := ((subset_snoc_iff hu hv hl).mp (he ▸ subset_snoc u k)).resolve_left
    fun h ↦ ZFSet.mem_irrefl (dom u) (show dom u ∈ dom u by
      have := dom_lt u k
      rw [he, ← h] at this
      exact this)
  have hvu : v ⊆ u := ((subset_snoc_iff hv hu hk).mp (he.symm ▸ subset_snoc v l)).resolve_left
    fun h ↦ ZFSet.mem_irrefl (dom v) (show dom v ∈ dom v by
      have := dom_lt v l
      rw [← he, ← h] at this
      exact this)
  exact ZFSet.ext fun _ ↦ ⟨fun h ↦ huv h, fun h ↦ hvu h⟩

/-- A rooted family of Laver conditions with at most one transition to each
successor stem. -/
structure Family (M : Set ZFSet.{u}) (R T s : ZFSet.{u})
    (E : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  root : T ∈ R
  stem : IsLaverStem T s
  trees : ∀ U ∈ R, IsLaverTree M U ∧ U ⊆ T
  parent : ∀ U ∈ R, U = T ∨ ∃ V ∈ R, E V U
  step : ∀ U ∈ R, ∀ V ∈ R, E U V → V ⊆ U ∧
    ∀ u v, IsLaverStem U u → IsLaverStem V v → ∃ k ∈ ZFSet.omega, v = snoc u k
  det : ∀ U V W v, E U V → E U W → IsLaverStem V v → IsLaverStem W v → V = W

namespace Family

variable (h : Family M R T s E)
include h

omit [TransitiveModel M] in
private theorem root_unique {V : ZFSet.{u}} (hv : V ∈ R) (hs : IsLaverStem V s) : V = T := by
  rcases h.parent _ hv with rfl | ⟨U, hu, he⟩
  · rfl
  obtain ⟨u, hu'⟩ := (h.trees _ hu).1.2.2.2
  obtain ⟨k, -, hsk⟩ := (h.step _ hu _ hv he).2 _ _ hu' hs
  have hsub := hu'.subset_of_tree_subset (h.trees _ h.root).1.2.1 (h.trees _ hu).2 h.stem
  apply False.elim
  exact ZFSet.mem_irrefl _ (finSeqs_subset_dom_of_subset hsub (hsk.symm ▸ dom_lt u k))

omit [TransitiveModel M] in
private theorem unique {U V u : ZFSet.{u}} (hu : U ∈ R) (hv : V ∈ R)
    (hs : IsLaverStem U u) (ht : IsLaverStem V u) : U = V := by
  generalize hn : dom u = n
  induction n using ZFSet.inductionOn generalizing U V u with
  | h n ih =>
    rcases h.parent _ hu with rfl | ⟨P, hp, ep⟩
    · have he := hs.unique (h.trees _ h.root).1.2.1 h.stem
      exact (h.root_unique hv (he ▸ ht)).symm
    rcases h.parent _ hv with rfl | ⟨Q, hq, eq⟩
    · have he := ht.unique (h.trees _ h.root).1.2.1 h.stem
      exact h.root_unique hu (he ▸ hs)
    obtain ⟨p, hsP⟩ := (h.trees _ hp).1.2.2.2
    obtain ⟨q, hsQ⟩ := (h.trees _ hq).1.2.2.2
    obtain ⟨k, hk, huk⟩ := (h.step _ hp _ hu ep).2 _ _ hsP hs
    obtain ⟨l, hl, hul⟩ := (h.step _ hq _ hv eq).2 _ _ hsQ ht
    have he := prev_eq ((h.trees _ hp).1.2.1 hsP.1) ((h.trees _ hq).1.2.1 hsQ.1)
      hk hl (huk.symm.trans hul)
    have hpq : P = Q := ih (dom p) (by rw [← hn, huk]; exact dom_lt p k)
      hp hq hsP (he.symm ▸ hsQ) rfl
    exact h.det _ _ _ _ ep (hpq.symm ▸ eq) hs ht

omit [TransitiveModel M] in
/-- Members whose stems are ordered by extension are nested. -/
theorem nested {U V u v : ZFSet.{u}} (hu : U ∈ R) (hv : V ∈ R)
    (hs : IsLaverStem U u) (ht : IsLaverStem V v) (huv : u ⊆ v) : V ⊆ U := by
  generalize hn : dom v = n
  induction n using ZFSet.inductionOn generalizing V v with
  | h n ih =>
    by_cases he : u = v
    · have heq := h.unique hu hv hs (he.symm ▸ ht)
      rw [heq]
    rcases h.parent _ hv with rfl | ⟨P, hp, ep⟩
    · have hvu := hs.subset_of_tree_subset (h.trees _ h.root).1.2.1 (h.trees _ hu).2 ht
      exact (he (ZFSet.ext fun _ ↦ ⟨fun h ↦ huv h, fun h ↦ hvu h⟩)).elim
    obtain ⟨p, hsP⟩ := (h.trees _ hp).1.2.2.2
    obtain ⟨hvp, hchild⟩ := h.step _ hp _ hv ep
    obtain ⟨k, hk, hvk⟩ := hchild _ _ hsP ht
    have hup := ((subset_snoc_iff ((h.trees _ hu).1.2.1 hs.1)
      ((h.trees _ hp).1.2.1 hsP.1) hk).mp (hvk ▸ huv)).resolve_left
        (fun e ↦ he (e.trans hvk.symm))
    have hpu : P ⊆ U := ih (dom p) (by rw [← hn, hvk]; exact dom_lt p k) hp hsP hup rfl
    exact fun _ hx ↦ hpu (hvp hx)

end Family

end LaverStates

end TopologyByExample.Forcing
