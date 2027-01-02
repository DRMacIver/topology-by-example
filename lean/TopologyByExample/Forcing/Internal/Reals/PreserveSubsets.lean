/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Reals
public import TopologyByExample.Forcing.Preservation.SameReals
public import TopologyByExample.Forcing.Preservation.ShortSequences
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Subsets of countable sets and sets of reals in extensions

A sequence of basic covers is one real. A subspace of Cantor space or the graph of
a function on sets of integers can be coded by a set of reals. The transfer lemma
for injections handles both cases, with the corresponding preservation assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]
variable {X Y : ZFSet.{u}}

/-- If the extension adds no subsets of `Y` and `X` injects into `Y` in the ground,
the extension also adds no subsets of `X`. -/
theorem powersetIn_eq_of_injection (h : M ⊆ N) (hX : X ∈ M) (hY : Y ∈ M)
    (hc : HasInjectionIn M X Y) (hp : powersetIn N Y = powersetIn M Y) :
    powersetIn N X = powersetIn M X := by
  ext A
  rw [mem_powersetIn (h hX), mem_powersetIn hX]
  refine ⟨fun ⟨hA, hs⟩ ↦ ⟨?_, hs⟩, fun ⟨hA, hs⟩ ↦ ⟨h hA, hs⟩⟩
  obtain ⟨i, hi, hi'⟩ := hc
  have hr : ran (restrict i A) ⊆ Y := by
    intro n hn
    obtain ⟨a, ha⟩ := mem_ran.mp hn
    exact (ZFSet.pair_mem_prod.mp (hi'.1.1 (pair_mem_restrict.mp ha).1)).2
  have hrN := (mem_powersetIn (h hY)).mpr ⟨ran_mem (restrict_mem (h hi) hA), hr⟩
  have hR := ((mem_powersetIn hY).mp (hp ▸ hrN)).1
  have he : A = ZFSet.sep (fun a ↦ ∃ n ∈ ran (restrict i A), ZFSet.pair a n ∈ i) X := by
    ext a
    rw [ZFSet.mem_sep]
    constructor
    · intro ha
      obtain ⟨n, hn, -⟩ := hi'.1.2 a (hs ha)
      exact ⟨hs ha, n, mem_ran.mpr ⟨a, pair_mem_restrict.mpr ⟨hn, ha⟩⟩, hn⟩
    · rintro ⟨ha, n, hn, han⟩
      obtain ⟨b, hbn⟩ := mem_ran.mp hn
      obtain ⟨hbi, hb⟩ := pair_mem_restrict.mp hbn
      exact hi'.2 b (hs hb) a ha n (hr hn) hbi han ▸ hb
  rw [he]
  in_model

/-- The two models have the same subsets of ω. -/
theorem subsets_omega_eq (h : SameReals M N) :
    powersetIn N ZFSet.omega = powersetIn M ZFSet.omega := by
  ext A
  rw [mem_powersetIn omega_mem, mem_powersetIn omega_mem]
  exact ⟨fun ⟨ha, hs⟩ ↦ ⟨h.mem_of_subset ha hs, hs⟩, fun ⟨ha, hs⟩ ↦ ⟨h.subset ha, hs⟩⟩

/-- The two models have the same binary reals. -/
theorem cantor_eq (h : SameReals M N) : cantorRealsIn N = cantorRealsIn M := by
  ext x
  rw [mem_cantorRealsIn, mem_cantorRealsIn]
  refine ⟨fun ⟨hx, hf⟩ ↦ ⟨?_, hf⟩, fun ⟨hx, hf⟩ ↦ ⟨h.subset hx, hf⟩⟩
  have hh := mem_omegaFunsIn.mpr ⟨hx, isFunc_mono hf
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2))⟩
  exact (mem_omegaFunsIn.mp (h.funs ▸ hh : x ∈ omegaFunsIn M)).1

/-- An extension adding no reals adds no subsets of a set countable in the ground model. -/
theorem powersetIn_eq_of_sameReals (h : SameReals M N) (hX : X ∈ M) (hc : IsCountableIn M X) :
    powersetIn N X = powersetIn M X :=
  powersetIn_eq_of_injection h.subset hX omega_mem hc (subsets_omega_eq h)

/-- An extension with the same reals and the same families of reals. -/
structure SameRealSets (M N : Set ZFSet.{u}) [TransitiveZF M] [TransitiveZF N] : Prop
    extends SameReals M N where
  /-- Every set of subsets of ω in the extension belongs to the ground. -/
  sets : powersetIn N (powersetIn M ZFSet.omega) = powersetIn M (powersetIn M ZFSet.omega)

/-- A bound on the reals gives agreement on all their subsets. -/
theorem SameRealSets.of_agreement {e : Agreement M N} (h : e.Bounded (powersetIn M ZFSet.omega)) :
    SameRealSets M N :=
  ⟨e.sameReals, h.powerset⟩

/-- No new sequences up to the size of the ground continuum suffice. -/
theorem SameRealSets.of_shortSequences {κ δ : ZFSet.{u}} (h : ShortSequences M N κ)
    (hw : ZFSet.omega ∈ κ) (hd : δ ∈ κ) (hi : HasInjectionIn M (powersetIn M ZFSet.omega) δ) :
    SameRealSets M N := by
  refine ⟨⟨h.subset, ?_, h.aleph1 hw⟩, h.powersetIn_eq hd (powersetIn_mem omega_mem) hi⟩
  ext f
  rw [mem_omegaFunsIn, mem_omegaFunsIn]
  exact ⟨fun ⟨hf, hg⟩ ↦ ⟨h.mem hw omega_mem hf hg, hg⟩, fun ⟨hf, hg⟩ ↦ ⟨h.subset hf, hg⟩⟩

/-- Every set of size at most the ground continuum has exactly its old subsets. -/
theorem SameRealSets.powerset_eq (h : SameRealSets M N) (hX : X ∈ M)
    (hi : HasInjectionIn M X (powersetIn M ZFSet.omega)) : powersetIn N X = powersetIn M X :=
  powersetIn_eq_of_injection h.subset hX (powersetIn_mem omega_mem) hi h.sets

/-- In particular there are no new subspaces of Cantor space. -/
theorem SameRealSets.cantor (h : SameRealSets M N) :
    powersetIn N (cantorRealsIn N) = powersetIn M (cantorRealsIn M) := by
  rw [cantor_eq h.toSameReals]
  exact h.powerset_eq cantorRealsIn_mem hasInjectionIn_cantorRealsIn_powerset_omega

end TopologyByExample.Forcing.Internal
