/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.GeneralLayer015
public import TopologyByExample.Theorems.CompletelyBaireCriteria
public import TopologyByExample.Theorems.Pracompactness
import all TopologyByExample.Theorems.TinyBundle030

/-!
# Dense sequences and complete neighbourhood covers

The density test for neighbourhood assignments in a regular space
follows by taking a cluster point of a sequence in a dense set. We
allow the sequence to be restricted to one member of each of a
specified sequence of neighbourhood covers. This handles both
Čech completeness and countable pracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.SemitopologicalGroups

open SeparateContinuity

/-- A sequence in the dense set has a cluster point if it eventually
stays in some member of each of the chosen neighbourhood covers. -/
def ClusterCovers (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ D : Set X, Dense D ∧ ∃ U : ℕ → X → Set X, (∀ n x, U n x ∈ 𝓝 x) ∧
    ∀ a : ℕ → X, (∀ n, a n ∈ D) → (∀ n, ∃ x, ∀ᶠ m in atTop, a m ∈ U n x) →
      ∃ x, MapClusterPt x atTop a

variable {X : Type*} [TopologicalSpace X]

/-- For a Čech-complete space, take the entire space and the complete
sequence of neighbourhood covers. -/
theorem ClusterCovers.of_cech [h : CechCompleteSpace X] : ClusterCovers X := by
  obtain ⟨U, hu, hc⟩ := h.covers
  refine ⟨univ, dense_univ, U, hu, fun a _ ha ↦ ?_⟩
  let u := Ultrafilter.of (atTop : Filter ℕ)
  have hu' : (u : Filter ℕ) ≤ atTop := Ultrafilter.of_le _
  obtain ⟨z, hz⟩ := hc (u.map a) fun n ↦
    (ha n).imp fun _ he ↦ mem_map.mpr (hu' he)
  exact ⟨z, (show Tendsto a (u : Filter ℕ) (𝓝 z) from hz).mapClusterPt.mono hu'⟩

/-- Countably pracompact spaces need only the trivial cover. -/
theorem ClusterCovers.of_pracompact (h : CountablyPracompactSpace X) : ClusterCovers X := by
  obtain ⟨D, hd, hc⟩ := h
  exact ⟨D, hd, fun _ _ ↦ univ, fun _ _ ↦ univ_mem, fun a ha _ ↦ hc a ha⟩

/-- Some nonempty open square meets the graph of the neighbourhood assignment
densely. -/
theorem ClusterCovers.delta [RegularSpace X] [Nonempty X] (h : ClusterCovers X) :
    DeltaNonmeager X := by
  obtain ⟨D, hd, U, hu, hc⟩ := h
  intro P hp
  by_contra! bad
  have step (n : ℕ) (W : NonemptyOpen X) : ∃ (V : NonemptyOpen X) (c b : X),
      b ∈ D ∧ b ∈ W.val ∧ V.val ⊆ W.val ∧ V.val ⊆ U n c ∧
        ∀ x ∈ closure V.val, b ∉ P x := by
    obtain ⟨c, hw⟩ := W.property.2
    let S := W.val ∩ interior (U n c)
    have ho : IsOpen S := W.property.1.inter isOpen_interior
    have hn : S.Nonempty := ⟨c, hw, mem_interior_iff_mem_nhds.mpr (hu n c)⟩
    obtain ⟨A, B, ha, hb, hnA, hnB, hA, hB, he⟩ := bad S ho hn
    obtain ⟨V, hv, hnV, hV⟩ := exists_open_nonempty_closure_subset ha hnA
    obtain ⟨b, h', hbd⟩ := hd.inter_open_nonempty _ hb hnB
    exact ⟨⟨V, hv, hnV⟩, c, b, hbd, (hB h').1, fun _ hx ↦ (hA (hV (subset_closure hx))).1,
      fun _ hx ↦ interior_subset (hA (hV (subset_closure hx))).2,
      fun x hx ↦ he x (hV hx) b h'⟩
  choose next c b hs using step
  let W : ℕ → NonemptyOpen X := Nat.rec ⟨univ, isOpen_univ, univ_nonempty⟩ next
  have hw : Antitone (fun n ↦ (W n).val) := antitone_nat_of_succ_le fun n ↦ (hs n (W n)).2.2.1
  let a n := b n (W n)
  have he (n) : ∀ᶠ m in atTop, a m ∈ (W n).val :=
    (eventually_ge_atTop n).mono fun m hm ↦ hw hm (hs m (W m)).2.1
  obtain ⟨x, hx⟩ := hc a (fun n ↦ (hs n (W n)).1) fun n ↦
    ⟨c n (W n), (he (n + 1)).mono fun _ hm ↦ (hs n (W n)).2.2.2.1 hm⟩
  obtain ⟨n, hn⟩ := (mapClusterPt_iff_frequently.mp hx _ (hp x)).exists
  exact (hs n (W n)).2.2.2.2 x
    (HomeoGroups.closed_cluster (s := closure (W (n + 1)).val) hx isClosed_closure (n + 1)
      fun m hm ↦ subset_closure (hw hm (hs m (W m)).2.1)) hn

end TopologyByExample.Alpha.SemitopologicalGroups
