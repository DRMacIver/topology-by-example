/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OCAZFC.Reflect
public import TopologyByExample.Forcing.QSetIteration.Hit
public import TopologyByExample.Forcing.SequentialModels.GroundBound
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Proper.CountableCover

/-!
# Subsets of ground sets in early stages

With a fixed set of names, being in the model of a stage has a uniform definition from
the generic set and the stage. At a countably bounded stage every countable subset of
a ground set is already present at an earlier stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelledPairs

open TransitiveModel OCAZFC MillerReflect

/-- The subset of `D` can be read from the generic set `g` by a name in `U`, using only
conditions supported in `γ`. -/
@[expose] def Early (D U g γ x : ZFSet.{u}) : Prop :=
  x ⊆ D ∧ ∃ r ∈ U, ∀ k ∈ D, k ∈ x ↔ ∃ p ∈ apply r k, p ∈ g ∧ dom p ⊆ γ

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {α β γ D x : ZFSet.{u}}

/-- The extension obtained by restricting the given generic filter to an earlier stage. -/
noncomputable abbrev earlier {hα : B.Index α} (hG : IsGeneric (B.poset hα) G)
    (hβ : β ∈ α) : CTM.{u} :=
  M.extend _ (Book.res_generic hα (B.index_of_mem hα hβ) (B.subset_of_mem hα hβ) hG)

theorem earlier_sub {hα : B.Index α} (hG : IsGeneric (B.poset hα) G) (hβ : β ∈ α) :
    (earlier hG hβ).carrier ⊆ (M.extend _ hG).carrier :=
  Book.extend_mono hα (B.index_of_mem hα hβ) (B.subset_of_mem hα hβ) hG _

theorem earlier_ground {hα : B.Index α} (hG : IsGeneric (B.poset hα) G) (hβ : β ∈ α) :
    M.carrier ⊆ (earlier hG hβ).carrier :=
  subset_genericExtension _ (Book.res_generic hα (B.index_of_mem hα hβ)
    (B.subset_of_mem hα hβ) hG).one_mem

theorem earlier_mono {hα : B.Index α} (hG : IsGeneric (B.poset hα) G)
    (hβ : β ∈ α) (hγ : γ ∈ α) (hs : β ⊆ γ) :
    (earlier hG hβ).carrier ⊆ (earlier hG hγ).carrier :=
  Book.stage_mono (B.index_of_mem hα hγ) (B.index_of_mem hα hβ) hs _ _

/-- Reading with an initial segment of the generic set amounts to membership in the
corresponding intermediate model. -/
theorem early_iff {hα : B.Index α} (hG : IsGeneric (B.poset hα) G) (hβ : β ∈ α)
    (hD : D ∈ M.carrier) :
    Early D (ocaNames M.carrier D) (genericSet (B.poset hα) G) β x ↔
      x ∈ (earlier hG hβ).carrier ∧ x ⊆ D := by
  have hi := B.index_of_mem hα hβ
  have hs := B.subset_of_mem hα hβ
  have hK := Book.res_generic hα hi hs hG
  have hm {p} : p ∈ genericSet (B.poset hi) (B.res G β) ↔
      p ∈ genericSet (B.poset hα) G ∧ dom p ⊆ β := by
    rw [mem_genericSet hK.subset, mem_genericSet hG.subset]
    have hp := @mem_fsDomain_iff_dom_subset M.carrier _ β α p (B.index_mem hi)
      (B.index_mem hα) hs
    exact ⟨fun h ↦ ⟨h.1, (hp.mp h.2).2⟩, fun h ↦ ⟨h.1, hp.mpr ⟨hG.subset h.1, h.2⟩⟩⟩
  have hv (r) (k) (hk : k ∈ D) :
      k ∈ nameValue D r (genericSet (B.poset hi) (B.res G β)) ↔
        ∃ p ∈ apply r k, p ∈ genericSet (B.poset hα) G ∧ dom p ⊆ β := by
    rw [mem_ocaVal, and_iff_right hk]
    exact exists_congr fun _ ↦ and_congr_right fun _ ↦ hm
  constructor
  · rintro ⟨hx, r, hr, h⟩
    have he : x = nameValue D r (genericSet (B.poset hi) (B.res G β)) := by
      ext k
      by_cases hk : k ∈ D
      · exact (h k hk).trans (hv r k hk).symm
      · exact iff_of_false (fun h ↦ hk (hx h)) (fun h ↦ hk (mem_ocaVal.mp h).1)
    exact ⟨he ▸ ocaVal_mem_extend hK hD (trans (ocaNames_mem hD) hr), hx⟩
  · rintro ⟨hx, hxs⟩
    obtain ⟨r, hr, -, rfl⟩ := exists_ocaNames_stage (hBookM := B.mem) (hBookFunc := B.func)
      hi (B.index_subset hi) hK hD hx hxs
    exact ⟨hxs, r, hr, hv r⟩

/-- At a countably bounded stage a countable subset of a ground set is already present
in an earlier model. -/
theorem exists_earlier {hα : α ∈ aleph2In M.carrier}
    (hG : IsGeneric (B.poset (B.index_lt hα)) G) (hb : CountablyBounded M.carrier α)
    (hD : D ∈ M.carrier) (hx : x ∈ (M.extend _ hG).carrier) (hxs : x ⊆ D)
    (hxc : IsCountableIn (M.extend _ hG).carrier x) :
    ∃ β, ∃ hβ : β ∈ α, x ∈ (earlier hG hβ).carrier := by
  have hi := B.index_lt hα
  have hp := isProperIn_of_hasCCC _ (fsIter_hasCCC M B.mem B.func _ hi)
  obtain ⟨C, hC, hCc, hxC⟩ := proper_countable_cover M _ hp hG hD hx hxs hxc
  obtain ⟨r, hr, hrα, rfl⟩ := exists_ocaNames_stage (hBookM := B.mem) (hBookFunc := B.func)
    hi (B.index_subset hi) hG hC hx hxC
  obtain ⟨β, hβ, hs⟩ := exists_suppIn_countable hα hb hC hCc hr hrα
  refine ⟨β, hβ, ((early_iff hG hβ hC).mp ⟨hxC, r, hr, fun k hk ↦ ?_⟩).1⟩
  rw [mem_ocaVal, and_iff_right hk]
  refine exists_congr fun p ↦ and_congr_right fun hp ↦ (and_iff_left ?_).symm
  exact (mem_fsDomain_iff_dom_subset (trans (B.index_mem hi) hβ) (B.index_mem hi)
    (B.subset_of_mem hi hβ)).mp
      (hs.mem_fsDomain hC hr (B.index_subset hi hβ) hk hp) |>.2

end TopologyByExample.Forcing.LabelledPairs
