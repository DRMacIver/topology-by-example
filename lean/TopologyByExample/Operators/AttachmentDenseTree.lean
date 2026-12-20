/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ArclessAttachmentBase
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Dense attachments with flexible leaves

If the interior of a compact set meets a leaf, its inverse image in that leaf
is a nonempty open subset of the corresponding compact coordinate projection.
This is impossible when the leaf is nowhere locally compact. Density of the
attachment points ensures that any nonempty open set meets a leaf.

Choose a nonidentity homeomorphism fixing each leaf's root. Applying these
homeomorphisms coordinatewise preserves the set of active coordinates and hence
restricts to a homeomorphism of the attachment. Its restriction to the first
leaf witnesses that it is nontrivial.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set

namespace TopologyByExample.ArclessAttachment

variable {X T : Type*} [TopologicalSpace X] [TopologicalSpace T] (d : ℕ → X) (r : ℕ → T)

/-- Attaching nowhere locally compact leaves along a dense sequence gives a nowhere
locally compact space. -/
public theorem nowhere_of_dense (hd : DenseRange d) [NowhereLocallyCompactSpace T] :
    NowhereLocallyCompactSpace (Space d r) := by
  refine ⟨fun K hK ↦ eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_⟩
  have disj (n : ℕ) (t : T) : leaf d r n t ∉ interior K := by
    let p : Space d r → T := fun y ↦ y.val.2 n
    have hc : IsCompact (p '' K) :=
      hK.image ((continuous_apply n).comp continuous_subtypeVal.snd)
    have hs : leaf d r n ⁻¹' interior K ⊆ p '' K :=
      fun u hu ↦ ⟨leaf d r n u, interior_subset hu, leaf_self d r n u⟩
    intro ht
    have hi := interior_maximal hs (isOpen_interior.preimage (continuous_leaf d r n)) ht
    rw [NowhereLocallyCompactSpace.out _ hc] at hi
    exact hi
  rcases core_or_leaf z with ⟨x, rfl⟩ | ⟨n, t, rfl⟩
  · obtain ⟨n, hn⟩ := hd.exists_mem_open
      (isOpen_interior.preimage (continuous_core d r)) ⟨x, hz⟩
    apply disj n (r n)
    rw [leaf_root]
    exact hn
  · exact disj n t hz

/-- Nontrivial stabilizers at all possible leaf roots prevent rigidity of the attachment. -/
public theorem not_rigid_of_stabilizers
    (h : ∀ t : T, ∃ e : T ≃ₜ T, e t = t ∧ e ≠ Homeomorph.refl T) :
    ¬RigidSpace (Space d r) := by
  choose e he hn using fun n ↦ h (r n)
  let F : X × (ℕ → T) ≃ₜ X × (ℕ → T) :=
    (Homeomorph.refl X).prodCongr (Homeomorph.piCongrRight e)
  have hfix (n : ℕ) (t : T) : e n t = r n ↔ t = r n :=
    ⟨fun ht ↦ (e n).injective (ht.trans (he n).symm), fun ht ↦ ht.symm ▸ he n⟩
  have hg (z : X × (ℕ → T)) : Good d r z ↔ Good d r (F z) := by
    change Good d r z ↔ Good d r (z.1, fun n ↦ e n (z.2 n))
    simp only [Good, ne_eq, hfix]
  intro hr
  apply hn 0
  ext t
  have hm := congrArg (fun g : Space d r ≃ₜ Space d r ↦ (g (leaf d r 0 t)).val.2 0)
    (hr.out (F.subtype hg))
  change e 0 ((leaf d r 0 t).val.2 0) = (leaf d r 0 t).val.2 0 at hm
  rwa [leaf_self] at hm

end TopologyByExample.ArclessAttachment
