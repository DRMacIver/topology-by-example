/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.PiBases
public import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Order.Zorn

/-!
# Countable π-character and closed maps

In a regular space mapped continuously and closedly to a first-countable
space, countable π-character lifts from the fibres. Shrink each member of
a local π-base in the fibre and intersect its open extension with inverse
images of a countable base downstairs. Closedness of the map controls the
part of each extension outside the fibre.

In the opposite direction, a proper surjection has an irreducible closed
restriction. This is the compact-fibre version of the Zorn argument of
Gleason, *Projective topological spaces*, Lemma 2.4, as in Mathlib's
`exists_compact_surjective_zorn_subset`. A nonempty relatively open set
in this restriction contains the preimage of a nonempty open set, so
countable π-character descends from the restriction.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PerfectPiBase

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A closed map onto its image controls the part of a π-base extension
that lies away from a prescribed fibre. -/
public theorem of_fibres [RegularSpace X] [FirstCountableTopology Y]
    (r : X → Y) (hr : Continuous r) (hc : IsClosedMap r)
    (hp : ∀ y, CountablePiCharacter (r ⁻¹' {y})) : CountablePiCharacter X := by
  classical
  refine ⟨fun x ↦ ?_⟩
  let S := r ⁻¹' {r x}
  let x₀ : S := ⟨x, rfl⟩
  obtain ⟨B, ⟨ho, hb⟩, hB⟩ := (hp (r x)).out x₀
  have := hB.to_subtype
  have shrink (b : B) : ∃ W : Set X, IsClosed W ∧ (S ∩ interior W).Nonempty ∧
      ∀ z : S, z.val ∈ W → z ∈ b.val := by
    obtain ⟨hu, z, hz⟩ := ho b.val b.property
    obtain ⟨V, hv, he⟩ := IsEmbedding.subtypeVal.isOpen_iff.mp hu
    rw [← he] at hz
    obtain ⟨W, hw, hwc, hsub⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds hz)
    refine ⟨W, hwc, ⟨z.val, z.property, mem_interior_iff_mem_nhds.mpr hw⟩, ?_⟩
    intro w hw'
    rw [← he]
    exact hsub hw'
  choose W hw hmeet hsub using shrink
  obtain ⟨V, hv, hbase⟩ := (nhds_basis_opens (r x)).exists_antitone_subbasis
  let P (i : B × ℕ) := interior (W i.1) ∩ r ⁻¹' V i.2
  refine ⟨range P, ⟨?_, ?_⟩, countable_range _⟩
  · rintro _ ⟨⟨b, n⟩, rfl⟩
    obtain ⟨z, hz, hz'⟩ := hmeet b
    refine ⟨isOpen_interior.inter ((hv n).2.preimage hr), z, hz', ?_⟩
    change r z = r x at hz
    change r z ∈ V n
    rw [hz]
    exact (hv n).1
  intro U hu hx
  obtain ⟨b, hmem, hbu⟩ := hb (Subtype.val ⁻¹' U) (hu.preimage continuous_subtypeVal)
    (show x₀.val ∈ U from hx)
  let j : B := ⟨b, hmem⟩
  have havoid : (r '' (W j ∩ Uᶜ))ᶜ ∈ 𝓝 (r x) := by
    refine (hc _ ((hw j).inter hu.isClosed_compl)).isOpen_compl.mem_nhds ?_
    rintro ⟨z, ⟨hz, hzu⟩, he⟩
    exact hzu (hbu (hsub j ⟨z, he⟩ hz))
  obtain ⟨n, -, hn⟩ := hbase.toHasBasis.mem_iff.mp havoid
  refine ⟨P (j, n), mem_range_self _, ?_⟩
  intro z hz
  by_contra h
  exact hn hz.2 ⟨z, ⟨interior_subset hz.1, h⟩, rfl⟩

private theorem minimal [T1Space Y] {f : X → Y} (hf : IsProperMap f)
    (hs : Function.Surjective f) :
    ∃ E : Set X, IsClosed E ∧ f '' E = univ ∧
      ∀ C : Set E, IsClosed C → E.domRestrict f '' C = univ → C = univ := by
  let P := {A : Set X | IsClosed A ∧ f '' A = univ}
  have chain (c : Set (Set X)) (hc : c ⊆ P) (hd : IsChain (· ⊆ ·) c)
      (hn : c.Nonempty) : ∃ A ∈ P, ∀ B ∈ c, A ⊆ B := by
    have : Nonempty c := hn.to_subtype
    refine ⟨⋂ B : c, B.val, ⟨isClosed_iInter (fun B ↦ (hc B.property).1), ?_⟩,
      fun B hB ↦ iInter_subset (fun Z : c ↦ Z.val) ⟨B, hB⟩⟩
    apply eq_univ_of_forall
    intro y
    let K := f ⁻¹' {y}
    have hK : IsCompact K := hf.isCompact_preimage isCompact_singleton
    have hcl : IsClosed K := isClosed_singleton.preimage hf.continuous
    have hne (B : c) : (B.val ∩ K).Nonempty := by
      obtain ⟨z, hz, he⟩ := (hc B.property).2.ge (mem_univ y)
      exact ⟨z, hz, he⟩
    have hds : IsChain (· ⊇ ·) c := hd.symm
    have hdir : Directed (· ⊇ ·) (fun B : c ↦ B.val ∩ K) :=
      (directedOn_iff_directed.mp hds.directedOn).mono_comp
        (g := (· ∩ K)) _ fun _ _ ↦ inter_subset_inter_left _
    obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      _ hdir hne (fun B ↦ hK.inter_left (hc B.property).1)
      (fun B ↦ (hc B.property).1.inter hcl)
    obtain ⟨B, hB⟩ := hn
    exact ⟨z, mem_iInter.mpr fun A ↦ (mem_iInter.mp hz A).1, (mem_iInter.mp hz ⟨B, hB⟩).2⟩
  obtain ⟨E, -, hmin⟩ := zorn_superset_nonempty P chain univ
    ⟨isClosed_univ, image_univ_of_surjective hs⟩
  obtain ⟨hE, honto⟩ := hmin.prop
  refine ⟨E, hE, honto, fun C hC he ↦ ?_⟩
  exact eq_univ_of_image_val_eq (hmin.eq_of_subset
    ⟨hC.trans hE, image_image_val_eq_domRestrict_image ▸ he⟩ image_val_subset)

/-- Countable π-character descends through a proper surjection when
it holds on all closed subspaces of the domain. -/
public theorem of_proper [T1Space Y] {f : X → Y} (hf : IsProperMap f)
    (hs : Function.Surjective f) (hp : ∀ S : Set X, IsClosed S → CountablePiCharacter S) :
    CountablePiCharacter Y := by
  obtain ⟨E, he, honto, hmin⟩ := minimal hf hs
  let g := E.domRestrict f
  have hg : IsProperMap g := hf.restrict he
  have hsurj (y : Y) : ∃ x : E, g x = y := by
    obtain ⟨x, hx, heq⟩ := honto.ge (mem_univ y)
    exact ⟨⟨x, hx⟩, heq⟩
  refine ⟨fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hsurj y
  obtain ⟨B, ⟨ho, hb⟩, hc⟩ := (hp E he).out x
  let core (U : Set E) := (g '' Uᶜ)ᶜ
  refine ⟨core '' B, ⟨?_, ?_⟩, hc.image _⟩
  · rintro _ ⟨U, hU, rfl⟩
    obtain ⟨hu, z, hz⟩ := ho _ hU
    refine ⟨(hg.isClosedMap _ hu.isClosed_compl).isOpen_compl, nonempty_compl.mpr ?_⟩
    intro h
    exact (hmin _ hu.isClosed_compl h).ge (mem_univ z) hz
  intro V hv hx
  obtain ⟨U, hu, hUV⟩ := hb (g ⁻¹' V) (hv.preimage hg.continuous) hx
  refine ⟨core U, mem_image_of_mem _ hu, ?_⟩
  intro z hz
  obtain ⟨w, rfl⟩ := hsurj z
  exact hUV (show w ∈ U by by_contra h; exact hz ⟨w, h, rfl⟩)

end TopologyByExample.OpenProblems.Resolved.PerfectPiBase
