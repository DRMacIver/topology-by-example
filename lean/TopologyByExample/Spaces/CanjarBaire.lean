/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarRefining
public import TopologyByExample.Spaces.CanjarDense
import Mathlib.Topology.Homeomorph.Lemmas
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Baire subspaces of powers of ultrafilters

The closure of any family of arrays with a common pseudointersection
is Baire. This applies to all countable powers and, for a P-point, to
all closed subspaces of those powers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

variable {p : Ultrafilter ℕ} {J : Type} [Countable J] {A : Set ℕ} {Z : Set (Power p J)}

/-- A closed subspace is Baire if it has a dense set of points with a common
pseudointersection. -/
theorem baire_of_thick (hz : IsClosed Z) (ha : A ∈ p) (hd : Dense {z : Z | Thick A z.val}) :
    BaireSpace Z := by
  constructor
  intro U ho hu
  refine dense_iff_inter_open.mpr fun V hv hne ↦ ?_
  obtain ⟨s, L, hl, hs, hr, h⟩ := refine_path ha hd U ho hu hv hne
  let u (n) := (s n).1.val.val
  obtain ⟨x, hx⟩ := converge (u := u) hl h
  have hmem : x ∈ Z := hz.mem_of_tendsto (tendsto_of_near hx)
    (Eventually.of_forall fun i ↦ (s i).1.val.property)
  let y : Z := ⟨x, hmem⟩
  have hm : Antitone (fun n ↦ zone (s n)) :=
    antitone_nat_of_succ_le fun n ↦ (hr n).trans inter_subset_left
  have hzone (n) : y ∈ zone (s n) := by
    let m := max n (s n).2
    have hx' : (s m).1.val ∈ zone (s n) := hm (le_max_left _ _) (Near.refl _ _)
    exact Near.trans hx' ((hx m).lower (le_max_right _ _))
  exact ⟨y, hs (hzone 0), mem_iInter.mpr fun n ↦ (hr n (hzone (n + 1))).2⟩

/-- Every countable power is Baire. -/
theorem baire (p : Ultrafilter ℕ) (J : Type) [Countable J] : BaireSpace (Power p J) := by
  let e := _root_.Homeomorph.Set.univ (Power p J)
  have hd : Dense {z : (univ : Set (Power p J)) | Thick univ z.val} := by
    apply (e.symm.surjective.denseRange.dense_image e.symm.continuous (dense_cofinite p J)).mono
    rintro _ ⟨x, hx, rfl⟩
    exact cofinite_thick p J hx
  have := baire_of_thick isClosed_univ (univ_mem (f := p.toFilter)) hd
  exact e.baireSpace

/-- For a P-point all closed subspaces of all countable powers are Baire. -/
theorem PPoint.completely_baire (hp : PPoint p) (hz : IsClosed Z) : BaireSpace Z := by
  obtain ⟨T, ht, hd⟩ := exists_countable_dense Z
  obtain ⟨A, ha, h⟩ := hp.thick (ht.image (Subtype.val : Z → Power p J))
  exact baire_of_thick hz ha (hd.mono fun x hx ↦ h _ (mem_image_of_mem _ hx))

end TopologyByExample.Canjar
