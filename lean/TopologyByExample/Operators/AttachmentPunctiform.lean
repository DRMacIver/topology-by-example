/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.TreeDispersion
import TopologyByExample.Theorems.EmbeddingHeredity
import TopologyByExample.Theorems.BiconnectedObstructions

/-!
# Punctiformity and dispersion in attachments

The core and a leaf embed in the attachment, so they inherit punctiformity and countable
dispersion. Conversely, a compact connected set is a singleton if all its coordinate
projections are singletons. For countable dispersion combine the dispersion sets in
the core and each leaf. Leaves at distinct core points are disjoint, so two nondegenerate
connected leaves obstruct biconnectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology Function

namespace TopologyByExample.ArclessAttachment

variable {X T : Type*} (d : ℕ → X) (r : ℕ → T)

private theorem leaf_injective (n : ℕ) : Injective (leaf d r n) := by
  have hi : LeftInverse (fun z : Space d r ↦ z.val.2 n) (leaf d r n) := leaf_self d r n
  exact hi.injective

variable [TopologicalSpace X] [TopologicalSpace T]

/-- The attachment is punctiform exactly when its core and leaf space are punctiform. -/
public theorem punctiform_iff :
    PunctiformSpace (Space d r) ↔ PunctiformSpace X ∧ PunctiformSpace T := by
  constructor
  · intro _
    have hi : Injective (core d r) :=
      fun _ _ he ↦ congrArg (fun z : Space d r ↦ z.val.1) he
    exact ⟨punctiformSpace_of_injective hi (continuous_core d r),
      punctiformSpace_of_injective (leaf_injective d r 0) (continuous_leaf d r 0)⟩
  rintro ⟨hx, ht⟩
  refine ⟨fun K hk hc a ha b hb ↦ Subtype.ext (Prod.ext ?_ (funext fun n ↦ ?_))⟩
  · have hf : Continuous (fun z : Space d r ↦ z.val.1) := continuous_subtypeVal.fst
    exact hx.out _ (hk.image hf) (hc.image _ hf.continuousOn)
      (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
  · have hf : Continuous (fun z : Space d r ↦ z.val.2 n) :=
      (continuous_apply n).comp continuous_subtypeVal.snd
    exact ht.out _ (hk.image hf) (hc.image _ hf.continuousOn)
      (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)

/-- A countable dispersion set exists exactly when both the core and the leaf space admit
countable dispersion sets. -/
public theorem dispersion_iff [T1Space X] [T1Space T] :
    HasCountableDispersionSet (Space d r) ↔
      HasCountableDispersionSet X ∧ HasCountableDispersionSet T := by
  constructor
  · intro _
    exact ⟨hasCountableDispersionSet_of_injective (isClosedEmbedding_core d r).injective
      (continuous_core d r), hasCountableDispersionSet_of_injective
        (leaf_injective d r 0) (continuous_leaf d r 0)⟩
  rintro ⟨_, _⟩
  exact countableDispersion d r

/-- Nondegenerate connected leaves over two different points rule out biconnectedness. -/
public theorem not_biconnected [PreconnectedSpace T] [Nontrivial T]
    (hn : ∃ n m, d n ≠ d m) : ¬BiconnectedSpace (Space d r) := by
  obtain ⟨n, m, hnm⟩ := hn
  have hd : Disjoint (range (leaf d r n)) (range (leaf d r m)) := by
    rw [disjoint_left]
    rintro _ ⟨x, rfl⟩ ⟨y, he⟩
    exact hnm (congrArg (fun z : Space d r ↦ z.val.1) he.symm)
  have hnt (i : ℕ) : ¬(range (leaf d r i)).Subsingleton := by
    obtain ⟨x, y, hxy⟩ := exists_pair_ne T
    exact fun hs ↦ hxy (leaf_injective d r i (hs (mem_range_self x) (mem_range_self y)))
  intro _
  exact (BiconnectedSpace.subsingleton_or_subsingleton
    (isPreconnected_range (continuous_leaf d r n))
    (isPreconnected_range (continuous_leaf d r m)) hd).elim (hnt n) (hnt m)

end TopologyByExample.ArclessAttachment
