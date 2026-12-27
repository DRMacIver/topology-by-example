/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteRays.Interleaving
public import TopologyByExample.Theorems.DendriteCombs.Extension

/-!
# Realization before selected branch sites

Use the successive branch sites of a ray as block boundaries.
Inserting in the first free segment uses just one selected block.
Inserting along the whole ray uses a separate free segment at each
boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteCombs

namespace TopologyByExample.DendriteRays

open DendriteIsolation

variable {I : Type} [LinearOrder I]

/-- Choose a tail of a strictly increasing sequence, as an order embedding. -/
def tailSites {a : ℕ → I} (h : StrictMono a) (N : ℕ) : ℕ ↪o I :=
  OrderEmbedding.ofMapLEIff (fun n ↦ a (N + n)) fun _ _ ↦
    h.le_iff_le.trans Nat.add_le_add_iff_left

/-- The first index as a one-element suborder. -/
def firstIndex : Fin 1 ↪o ℕ :=
  OrderEmbedding.ofMapLEIff (fun _ ↦ 0) fun i j ↦ by
    obtain rfl : i = j := Subsingleton.elim i j
    simp

/-- All indices as an ordered subsequence. -/
def everyIndex : ℕ ↪o ℕ := OrderEmbedding.ofMapLEIff id fun _ _ ↦ Iff.rfl

variable {X : Type} [TopologicalSpace X] {r p x y z : X} {a b : ℕ → X}

variable [DendriteC2.Tree X] {S : Survey r z}

/-- A branch ray on the marked spine gives an increasing sequence of sites. -/
def raySites (S : Survey r z) (h : BranchRay a) (hz : ∀ n, Under r (a n) z)
    (n : ℕ) : S.Site := ⟨a n, S.branch (h.branch n), hz n⟩

/-- The ordering of sites agrees with the ordering of the ray. -/
theorem raySites_mono (S : Survey r z) (h : BranchRay a) (hu : Rises r a)
    (hz : ∀ n, Under r (a n) z) : StrictMono (raySites S h hz) :=
  fun _ _ he ↦ (S.line.lt _ _).mpr (hu he)

/-- Adjacency in the original space rules out any intervening nonempty
side on the marked spine. -/
theorem site_gap {i j : S.Site} (h : Next i.val j.val) {k : S.Site}
    (hl : i < k) (hu : k < j) : ¬ Nonempty (S.tooth k) := by
  intro hk
  have hb : k.val ∈ branches X := (Display.of_cuts S.native_cuts).branch hl hu hk
  have hm := (S.line.lt _ _).mp hl
  have hn := (S.line.lt _ _).mp hu
  exact (h.2 _ hb (via hm hn.le)).elim hm.ne.symm hn.ne

/-- A prescribed layout in the first gap of a spacing appears as a
single inserted interval in a dense display of an isolated dendrite. -/
theorem insert_first (hX : DendriteSpace X) (hx : Isolated X)
    (u : ℕ ↪o S.Site) {w : ℕ} (P : Spacing S.Compares u w)
    {L : Type} [LinearOrder L] [DenselyOrdered L] [NoMaxOrder L] (U : L → Tooth)
    (h : ∃ Q : Layout r z U, Q.Inside (u 0).val (u w).val) :
    ∃ p : X, ∃ e : Comb (Extended.teeth (firstIndex.trans u) S.tooth (fun _ ↦ U)) → X,
      Display p e := by
  apply S.extend_display hX hx u P
  intro k
  change ∃ Q : Layout r z U, Q.Inside (u (P.start 0)).val (u (P.start 0 + w)).val
  rwa [P.zero, Nat.zero_add]

/-- Three steps along a subsequence of branch sites suffice to place a
single arbitrarily coded marker. -/
theorem between_layout (u : ℕ ↪o S.Site) (hu : ∀ n, (u n).val ∈ branches X)
    (c : Prop) (n : ℕ) :
    ∃ Q : Layout r z (center (arms c)), Q.Inside (u n).val (u (n + 3)).val := by
  have h (k : ℕ) := (S.line.lt _ _).mp (u.strictMono (Nat.lt_succ_self k))
  exact bit_layout _ (h n) (h (n + 1)) (h (n + 2)) (u _).path (hu _) (hu _)

end TopologyByExample.DendriteRays
