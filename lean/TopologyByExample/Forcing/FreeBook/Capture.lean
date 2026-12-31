/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Schedules
public import TopologyByExample.Forcing.HereditaryRows.FreeReduction
public import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.Iteration.FiniteSupport.FinalModel
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Reading a final thin relation in every sufficiently late prefix

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel

open FreePoset Book

variable {M : CTM.{u}} {B : Book M} {A S : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "κ" => aleph2In M.carrier

/-- Bound the support of a name and wait until its table is on the list.
Thinness descends because all intermediate models have the same ω₁. -/
theorem Lists.capture (hl : Lists M A) (hg : IsGeneric (B.poset B.index_top) G)
    (hs : Thin (M.extend _ hg).carrier S) :
    ∃ α ∈ κ, ∀ β, ∀ hβ : β ∈ κ, α ∈ β →
      ∀ hk : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β),
        Thin (M.extend _ hk).carrier S ∧ ∃ x ∈ apply A β, ∀ a ∈ W, ∀ b ∈ W,
          ZFSet.pair a b ∈ S ↔ ∃ p ∈ genericSet (B.poset (B.index_lt hβ)) (B.res G β),
            ZFSet.pair p (ZFSet.pair a b) ∈ x := by
  have hw := B.aleph1_stage B.index_top hg
  have hss : S ⊆ ZFSet.prod W W := fun p hp ↦ by
    obtain ⟨x, hx, y, hy, rfl, -⟩ := hs.sub p hp
    exact hw ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  obtain ⟨F, hf, -, hfs⟩ := (fsFrame M.carrier).exists_name_of_subset B.mem B.func B.index_top
    (B.hasCCC B.index_top) hg hs.mem hss
  obtain ⟨x, hx, δ, hδ, htab⟩ := hl.table hf
  obtain ⟨γ, hγ, hsup⟩ := fsNicePreorder_support_bound hf
  obtain ⟨α, hα, hδα, hγα⟩ := FilteredBook.exists_max hδ hγ
  refine ⟨α, hα, fun β hβ hαβ hk ↦ ?_⟩
  have hδβ := (isOrdinal_aleph2In.mem hδ).mem_of_subset_of_mem
    (isOrdinal_aleph2In.mem hβ) hδα hαβ
  have hγβ := (isOrdinal_aleph2In.mem hγ).mem_of_subset_of_mem
    (isOrdinal_aleph2In.mem hβ) hγα hαβ
  have hi := B.index_lt hβ
  have hKN := Book.extend_mono B.index_top hi (B.subset_of_mem B.index_top hβ) hg hk
  have he : B.listed hi F (B.res G β) = S :=
    (FilteredBook.evalRel_eq B.mem B.func hβ hγ (isOrdinal_aleph2In.mem hβ |>.isTransitive _ hγβ)
      hsup hg hk rfl).trans hfs
  have hm := he ▸ B.listed_mem hi hf hk
  refine ⟨hs.anti hKN (hw.trans (B.aleph1_stage hi hk).symm) hm, x, htab _ hβ hδβ, ?_⟩
  rw [← he]
  exact fun a ha b hb ↦ hx _ a b ha hb

end TopologyByExample.Forcing.FreeBook
