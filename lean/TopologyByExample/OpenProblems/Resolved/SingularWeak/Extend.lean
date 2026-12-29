/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SingularWeak.Realize
import Mathlib.Tactic

/-!
# An ultrafilter realizing all the finite refinements

Start from the filter of complements of small sets. Closure under
finite intersections suffices at a singular cardinal. Then apply
Baker and Kunen's construction, which resolves the requirements a row
at a time and does not need κ to be regular.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeakPPoints.Singular

open Set Filter Topology
open Cardinal hiding univ

variable {κ : Cardinal.{0}} {X : Type}

/-- The filter of complements of sets of size less than κ. -/
def start (X : Type) (h : ℵ₀ ≤ κ) : Filter X where
  sets := {s | Below κ sᶜ}
  univ_sets := by simpa using below_empty (X := X) h
  sets_of_superset hs ht := Below.mono hs (Set.compl_subset_compl.mpr ht)
  inter_sets {s t} hs ht := by
    change Below κ (s ∩ t)ᶜ
    rw [compl_inter]
    exact Below.union hs ht h

theorem uniform (h : ℵ₀ ≤ κ) (hx : #X = κ) {p : Ultrafilter X}
    (hp : (p : Filter X) ≤ start X h) : ∀ s ∈ p, #s = κ := by
  refine fun s hs ↦ ((mk_set_le s).trans_eq hx).antisymm (not_lt.mp fun ht ↦ ?_)
  apply Filter.compl_notMem (f := (p : Filter X)) hs
  exact hp (show sᶜ ∈ start X h by change Below κ sᶜᶜ; rwa [compl_compl])

theorem active (h : ℵ₀ ≤ κ) {A : Matrix (Word κ) X (Word κ) (Index κ)}
    (ha : A.Independent κ (colors κ)) : A.Active (colors κ) (start X h) univ := by
  intro D _ g
  apply inf_principal_neBot_iff.mpr
  intro S hs
  by_contra he
  have ht : A.box D g ⊆ Sᶜ := fun x hx h ↦ he ⟨x, h, hx⟩
  exact (Below.mono hs ht).not_ge (ha.large D g)

theorem exists_point (hG : Cardinals.GCH.{0}) (hs : κ.IsSingular) (hx : #X = κ) :
    ∃ p : Uniform X κ, HatPoint (colors κ) p := by
  obtain ⟨e⟩ := Cardinal.eq.mp (hx.trans (ground_size hG hs).symm)
  have ha := (independent hG hs).reindex e
  have hi : #(Word κ) = 2 ^ κ := mk_set.trans (congrArg (fun c ↦ 2 ^ c) (mk_index κ))
  have hlarge := (hs.aleph0_le.trans_lt (cantor κ)).trans_eq hi.symm
  have hr := mk_requirements hs.aleph0_le hx (mk_index κ).le
  obtain ⟨j⟩ := index_embedding (hr.trans_eq hi.symm)
  obtain ⟨F, hf, hn, ht⟩ := Construction.resolve_all (active hs.aleph0_le ha) ha hlarge
    (Function.invFun j)
  obtain ⟨U, hu⟩ := exists_ultrafilter_iff.mpr hn
  refine ⟨⟨U, uniform hs.aleph0_le hx (hu.trans hf)⟩, fun B hb ↦ ?_⟩
  obtain ⟨a, rfl⟩ := Function.invFun_surjective j.injective B
  exact ht a U hu U.neBot hb

end TopologyByExample.WeakPPoints.Singular
