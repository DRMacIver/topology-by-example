/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Bits
public import Mathlib.Logic.Equiv.Nat
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.WithTopology

/-!
# The odd–even topology

The *odd–even topology* on `ℕ` is the partition topology of the pairs `{2k, 2k + 1}`: a set is
open if and only if, with any number, it contains the other member of its pair. It is the topology
induced from the discrete topology by `n ↦ n / 2`.

The space appears in the grid as the product of the countably infinite discrete space `ℕ` with the
two-point indiscrete space; this file proves that the two are homeomorphic, by `(k, b) ↦ 2k + b`.

## Main definitions

* `TopologyByExample.oddEvenTopology`: the odd–even topology on `ℕ`.

## Main statements

* `TopologyByExample.isOpen_oddEvenTopology_iff`: the open sets are the unions of pairs.
* `TopologyByExample.oddEvenHomeomorph`, `TopologyByExample.nonempty_homeomorph_oddEvenTopology`:
  the odd–even topology is homeomorphic to the product of the discrete `ℕ` with the two-point
  indiscrete space.

## Tags

odd–even topology, partition topology

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- The *odd–even topology* on `ℕ`, induced from the discrete topology by `n ↦ n / 2`: its open
sets are the unions of pairs `{2k, 2k + 1}`. -/
@[instance_reducible]
def oddEvenTopology : TopologicalSpace ℕ :=
  .induced (· / 2) inferInstance

/-- A set is open in the odd–even topology if and only if, whenever it contains a number, it
contains the other member of its pair `{2k, 2k + 1}`. -/
theorem isOpen_oddEvenTopology_iff {s : Set ℕ} :
    IsOpen[oddEvenTopology] s ↔ ∀ m n, m / 2 = n / 2 → m ∈ s → n ∈ s := by
  constructor
  · rintro ⟨t, -, rfl⟩ m n hmn hm
    simpa [mem_preimage, ← hmn] using hm
  · intro h
    refine ⟨(· / 2) '' s, isOpen_discrete _, ?_⟩
    ext n
    exact ⟨fun ⟨m, hm, hmn⟩ ↦ h m n hmn hm, fun hn ↦ ⟨n, hn, rfl⟩⟩

/-- The product of the discrete space `ℕ` with the two-point indiscrete space is homeomorphic to
`ℕ` with the odd–even topology, by `(k, b) ↦ 2k + b`. -/
def oddEvenHomeomorph : ℕ × WithTopology Bool ⊤ ≃ₜ WithTopology ℕ oddEvenTopology where
  toEquiv := ((Equiv.prodCongr (Equiv.refl ℕ) (WithTopology.equiv Bool ⊤)).trans
    (Equiv.prodComm _ _)).trans (Equiv.boolProdNatEquivNat.trans (WithTopology.equiv _ _).symm)
  continuous_toFun := by
    have hg : Continuous[_, oddEvenTopology]
        fun p : ℕ × WithTopology Bool ⊤ ↦ Nat.bit (WithTopology.ofTopology p.2) p.1 := by
      refine continuous_induced_rng.2 ?_
      have : (fun p : ℕ × WithTopology Bool ⊤ ↦
          Nat.bit (WithTopology.ofTopology p.2) p.1 / 2) = Prod.fst := by
        ext p; exact Nat.bit_div_two _ _
      simpa [Function.comp_def, this] using continuous_fst
    exact @Continuous.comp _ _ _ _ oddEvenTopology _ _ _
      (WithTopology.continuous_toTopology oddEvenTopology) hg
  continuous_invFun := by
    refine Continuous.prodMk ?_ ?_
    · exact (@Continuous.comp _ _ _ _ oddEvenTopology _ _ _ continuous_induced_dom
        (WithTopology.continuous_ofTopology oddEvenTopology)).congr
          fun n ↦ (Nat.div2_val _).symm
    · exact @Continuous.comp _ _ _ _ ⊤ _ _ _ (WithTopology.continuous_toTopology ⊤) continuous_top
/-- The product of the discrete space `ℕ` with the two-point indiscrete space is homeomorphic to
`ℕ` with the odd–even topology. -/
theorem nonempty_homeomorph_oddEvenTopology :
    Nonempty (ℕ × WithTopology Bool ⊤ ≃ₜ WithTopology ℕ oddEvenTopology) :=
  ⟨oddEvenHomeomorph⟩

end TopologyByExample
