/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VanDouwenDensity
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.PairAlternativeAlpha
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The α-properties of subspaces of van Douwen's space

At each point the convergence relation is given by avoiding the branches
with another label. This identifies the local selection problem with that
for an orthogonal pair of families. Every subspace has α₄, while every
dense subspace fails α₃.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.VanDouwen

open MADSlicing Alpha.Orthogonal

variable {d : LabelledFamily} {S : Set (Space d)}

/-- Branches carrying labels other than the chosen point. -/
def other (d : LabelledFamily) (x : Space d) : Set (Set ℕ) :=
  {A ∈ d.family | d.label A ≠ x}

/-- Cofinite convergence to a point means meeting each branch with a different
label in only finitely many points. -/
theorem converges_iff_avoids {x : Space d} {T : Set (Space d)} :
    Alpha.Converges x T ↔ Avoids (other d x) T := by
  constructor
  · intro h A ha
    let P : Set (Space d) := insert (d.label A) (A \ {x})
    have hc : IsClosed P := isClosed_insert_label d ha.1 sdiff_subset
    have hx : x ∉ P := fun h' ↦ h'.elim (Ne.symm ha.2) fun h'' ↦ h''.2 rfl
    refine ((h _ (hc.isOpen_compl.mem_nhds hx)).insert x).subset fun z hz ↦ ?_
    exact or_iff_not_imp_left.mpr fun h' ↦ ⟨hz.1, fun hu ↦ hu (Or.inr ⟨hz.2, h'⟩)⟩
  intro h U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  suffices (T \ V).Finite from this.subset (sdiff_subset_sdiff Subset.rfl hv)
  clear hv
  induction ho with
  | basic V hv =>
    obtain ⟨A, ha, B, hb, rfl⟩ := hv
    have hne : d.label A ≠ x := fun e ↦ hx (Or.inl e.symm)
    refine ((h _ ⟨ha, hne⟩).insert (d.label A)).subset fun z hz ↦ ?_
    exact (not_not.mp hz.2).imp_right fun h' ↦ ⟨hz.1, hb h'⟩
  | univ => simp
  | inter V W _ _ ihV ihW =>
    rw [sdiff_inter]
    exact (ihV hx.1).union (ihW hx.2)
  | sUnion U _ ih =>
    obtain ⟨V, hv, hx⟩ := hx
    exact (ih _ hv hx).subset (sdiff_subset_sdiff Subset.rfl (subset_sUnion_of_mem hv))

private theorem not_positive_of_avoids {x : Space d} {T : Set ℕ}
    (ht : Avoids (other d x) T) : ¬ Positive d.family T := by
  intro hp
  obtain ⟨A, ha, hi⟩ := (d.captures (Nat.succ x) T (subset_univ _) hp).nonempty
  exact hi (by rw [inter_comm]; exact ht _ ⟨ha.1, ha.2.symm ▸ Nat.succ_ne_self _⟩)

private theorem orthogonal_pair (x : Space d) :
    Pair (other d x) {A ∈ d.family | d.label A = x} := by
  have h := d.maximal
  have hp := positive_univ h.toIsAlmostDisjointFamily d.infinite
  have hq := d.captures x univ subset_rfl hp
  refine ⟨hq.mono (support_subset _ _), fun _ ha ↦ h.infinite_members _ ha.1,
    fun b hb a ha ↦ h.finite_inter hb.1 ha.1 (fun he ↦ ha.2 (he ▸ hb.2)), ?_, ?_⟩
  · intro T ht
    by_contra hi
    have hu : Positive (other d x) T := hi
    have hv : Positive d.family T := hu.family_mono fun _ ha ↦ ha.1
    obtain ⟨A, ha, hinf⟩ := (d.captures x T (subset_univ _) hv).nonempty
    exact hinf (by rw [inter_comm]; exact ht _ ha)
  intro T ht
  exact (not_infinite.mp (not_positive_of_avoids ht)).subset fun _ h ↦ ⟨h.1.1, h.2⟩

/-- The orthogonal pair at each point gives α₄ on the original space. -/
theorem alpha_four (d : LabelledFamily) : Alpha.Space .four (Space d) := by
  constructor
  intro x s hs _
  obtain ⟨T, hT, hc, hi, ht, hcap⟩ := (four (orthogonal_pair x)).out 0 s (fun i ↦
    ⟨(hs i).1, (hs i).2.1, (converges_iff _ _).mpr
      (converges_iff_avoids.mp (hs i).2.2)⟩) (by simp)
  exact ⟨T, hT, hc, hi, converges_iff_avoids.mpr ((converges_iff _ _).mp ht), hcap⟩

/-- Every subspace has α₄. -/
theorem alpha_four_subspace : Alpha.Space .four S := by
  have := alpha_four d
  exact Alpha.of_embedding IsEmbedding.subtypeVal

/-- Every dense subspace fails α₃. Pick infinitely many branches at a point.
Any set meeting infinitely many of them infinitely also meets a branch with a
different label infinitely. -/
theorem not_alpha_three_of_dense (hs : Dense S) : ¬ Alpha.Space .three S := by
  obtain ⟨x, hx⟩ := hs.nonempty
  let y : S := ⟨x, hx⟩
  have hp := d.captures x S (subset_univ _) (dense_iff_positive.mp hs)
  let f := hp.natEmbedding _
  let A (i : ℕ) := (f i).val
  let T (i : ℕ) : Set S := Subtype.val ⁻¹' A i
  have hinj : Injective A := Subtype.val_injective.comp f.injective
  have hinf (i : ℕ) : (T i).Infinite := by
    refine Set.Infinite.of_image (Subtype.val : S → Space d) ?_
    have h : (A i ∩ S : Set (Space d)).Infinite := (f i).property.2
    apply h.mono
    rintro z ⟨ha, hz⟩
    exact ⟨⟨z, hz⟩, ha, rfl⟩
  have hlim (i : ℕ) : Alpha.Converges y (T i) := by
    have ht : Alpha.Converges x (A i) := converges_iff_avoids.mpr fun B hb ↦
      d.maximal.finite_inter (f i).property.1.1 hb.1 fun e ↦ hb.2 (e ▸ (f i).property.1.2)
    intro U hu
    rw [IsInducing.subtypeVal.nhds_eq_comap] at hu
    obtain ⟨V, hv, hvu⟩ := mem_comap.mp hu
    exact ((ht V hv).preimage Subtype.val_injective.injOn).subset fun _ h ↦
      ⟨h.1, fun h' ↦ h.2 (hvu h')⟩
  intro h
  obtain ⟨W, _, _, _, hw, hcap⟩ := h.out y T
    (fun i ↦ ⟨to_countable _, hinf i, hlim i⟩) (by simp)
  have hc : Alpha.Converges x (Subtype.val '' W) := by
    intro U hu
    have hv := hw _ (continuous_subtypeVal.continuousAt.preimage_mem_nhds hu)
    apply (hv.image Subtype.val).subset
    rintro _ ⟨⟨z, hz, rfl⟩, h⟩
    exact ⟨z, ⟨hz, h⟩, rfl⟩
  have hf := not_infinite.mp (not_positive_of_avoids (converges_iff_avoids.mp hc))
  apply hcap
  refine (hf.preimage hinj.injOn).subset fun i hi ↦ ⟨(f i).property.1.1, ?_⟩
  refine (hi.image Subtype.val_injective.injOn).mono ?_
  rintro _ ⟨z, hz, rfl⟩
  exact ⟨hz.1, mem_image_of_mem _ hz.2⟩

/-- A non-dense subspace sits inside its countable compact Hausdorff closure.
The converse follows from the failure of α₃ in dense subspaces. -/
theorem secondCountable_iff_not_dense : SecondCountableTopology S ↔ ¬ Dense S := by
  refine ⟨fun _ hs ↦ not_alpha_three_of_dense hs
    (Alpha.two_three (Alpha.one_two Alpha.firstCountable)), fun hs ↦ ?_⟩
  have : T2Space (closure S) := t2Space_of_not_dense (fun hc ↦ hs (dense_closure.mp hc))
  have : CompactSpace (closure S) := isCompact_iff_compactSpace.mp
    (isCompact_of_isClosed_ne_univ d isClosed_closure (fun h ↦ hs (dense_iff_closure_eq.mpr h)))
  have : SecondCountableTopology (closure S) :=
    secondCountableTopology_of_countable_of_locallyCompact_of_t2
  exact (IsEmbedding.inclusion (subset_closure (s := S))).secondCountableTopology

/-- The α₃ subspaces are precisely the non-dense subspaces. -/
theorem alpha_three_iff_not_dense : Alpha.Space .three S ↔ ¬ Dense S := by
  refine ⟨fun h hs ↦ not_alpha_three_of_dense hs h, fun hs ↦ ?_⟩
  have := secondCountable_iff_not_dense.mpr hs
  exact Alpha.two_three (Alpha.one_two Alpha.firstCountable)

end TopologyByExample.VanDouwen
