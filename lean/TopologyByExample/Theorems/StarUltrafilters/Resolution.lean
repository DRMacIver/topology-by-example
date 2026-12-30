/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Partition
public import TopologyByExample.Theorems.StarUltrafilters.Invariants
public import TopologyByExample.Theorems.OmegaResolvable

/-!
# Maximal partitions into dense star-compact subspaces with the same compactification

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints LinkedFilters

open StarCover

variable {t : Scale} {K : Type} [TopologicalSpace K] [T2Space K] [CompactSpace K]
    (M : Matrix t K)

/-- Every block realizes all small patterns. In particular each block
is dense, and the Stone–Čech compactification of the block agrees with
that of the whole space, via the same inducing map. -/
theorem resolution (hk : #K ≤ t.κ) :
    ∃ D : t.Atom → Set (Space M), (⋃ i, D i) = univ ∧
      Pairwise (fun i j ↦ Disjoint (D i) (D j)) ∧
      ∀ i, Dense (D i) ∧ StarCompact (D i) ∧
        Full (fun x : D i ↦ eval M x.val) t.bound ∧
        ∃ H : StoneCech (D i) ≃ₜ K × (t.Column → Bool),
          ∀ x, H (stoneCechUnit x) = eval M x.val := by
  have hm := hk.trans t.stage_le_bound
  obtain ⟨C, hc, hd, hf⟩ := full_partition M (hm.trans t.many_atoms.le)
  refine ⟨fun i ↦ block M (C i), hc, hd, fun i ↦ ⟨?_, block_star M hk (hf i), hf i, ?_⟩⟩
  · refine (inducing M).dense_iff.mpr fun x ↦ closure_mono ?_ ((hf i).dense t.bound_infinite
      (eval M x))
    rintro _ ⟨y, rfl⟩
    exact ⟨y.val, y.property, rfl⟩
  exact (hf i).stone_cech ((inducing M).comp IsInducing.subtypeVal) t.bound_infinite hm

theorem omega_resolvable (hk : #K ≤ t.κ) : OmegaResolvableSpace (Space M) := by
  obtain ⟨D, -, hd, hf⟩ := resolution M hk
  let f := Infinite.natEmbedding t.Atom
  exact ⟨D ∘ f, fun i ↦ (hf (f i)).1, fun _ _ h ↦ hd (f.injective.ne h)⟩

end

end TopologyByExample.StarUltrafilters
