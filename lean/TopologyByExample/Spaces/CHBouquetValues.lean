/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AmalgamBouquetValues
public import TopologyByExample.Spaces.BaloghValues
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.Lawrence.Code
public import TopologyByExample.Theorems.LeafBundle033
public import TopologyByExample.Theorems.PortBouquetLaws

/-!
# Size, dispersion and convergence in metric port bouquets

The metric port bouquet over a space `B` attaches a copy of the complete metric biconnected space
to every point of `B`. The copies share all the ports but one.

## Main results

* `TopologyByExample.CHBouquet.cardinality`: the bouquet over a nonempty space `B` has cardinality
  `max #B 𝔠`.
* `TopologyByExample.CHBouquet.hasCountableDispersionSet`: the bouquet over a totally disconnected
  space has a countable dispersion set.
* `TopologyByExample.CHBouquet.Ordinal.sequentialSpace`,
  `TopologyByExample.CHBouquet.Ordinal.not_frechetUrysohnSpace`: the bouquet over the countable
  ordinals is sequential and is not Fréchet–Urysohn.
* `TopologyByExample.CHBouquet.BaloghOnly.not_countablyTightSpace`: the bouquet over Balogh's space
  is not countably tight.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Cardinal

namespace TopologyByExample.CHBouquet

variable (hCH : continuum.{0} = aleph 1)

private theorem closed_ports : ∀ s ⊆ Conj5Complete.ports hCH, IsClosed s :=
  fun _ ↦ Conj5Complete.isClosed_of_subset_ports hCH

private theorem countable_ports : (Conj5Complete.ports hCH).Countable :=
  have : Countable Conj5Carrier.core.points := Conj5Carrier.core.countable.to_subtype
  have : Countable Conj5Complete.Core := MetricAmalgam.DiscreteCore.equiv.injective.countable
  countable_range _

/-- The metric port bouquet over a nonempty space `B` has cardinality `max #B 𝔠`. -/
theorem cardinality (B : Type) [Nonempty B] : #(Over hCH B) = max #B 𝔠 :=
  PortBouquet.size B _
    (CardinalityOnlyMainClosures.completeMetricBiconnected_cardinalityContinuum hCH)

/-- The metric port bouquet over a totally disconnected space has a countable dispersion set, the
set of shared ports. -/
theorem hasCountableDispersionSet (B : Type) [TopologicalSpace B] [TotallyDisconnectedSpace B] :
    HasCountableDispersionSet (Over hCH B) := by
  let p := port hCH
  have : Countable (Conj5Complete.ports hCH) := (countable_ports hCH).to_subtype
  have : Countable (PortBouquet.Other p) :=
    Function.Injective.countable (f := PortBouquet.Other.point) fun _ _ h ↦
      PortBouquet.Other.ext_val p (congrArg Subtype.val h)
  refine ⟨range (PortBouquet.shared B p), countable_range _, fun C hC hc ↦ ?_⟩
  have hs : (PortBouquet.project B p '' C).Subsingleton := by
    by_contra hn
    have hi := hc.image _ (PortBouquet.continuous_project B p).continuousOn
    obtain ⟨_, hz, hne, ⟨x, hx, rfl⟩, -⟩ :=
      Conj5Complete.common_port_avoiding hCH p _ _ hi hi hn hn
    exact hC hx ⟨⟨⟨_, hz⟩, fun h ↦ hne (congrArg Subtype.val h)⟩,
      (PortBouquet.eq_shared_of_project_eq B p _ rfl).symm⟩
  intro x hx y hy
  exact PortBouquet.isTotallyDisconnected_fiber B p (closed_ports hCH) (PortBouquet.project B p x) C
    (fun _ hz ↦ hs (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)) hc hx hy

namespace BaloghOnly

/-- The bouquet over Balogh's space has cardinality `𝔠`. -/
theorem cardinal_eq : #(BaloghOnly hCH) = 𝔠 := by
  rw [cardinality, MainClosures.baloghDowker_cardinal_eq, max_self]

/-- The bouquet over Balogh's space is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace (BaloghOnly hCH) :=
  PortBouquet.not_countablyTightSpace _ _ (closed_ports hCH) Balogh.not_countablyTightSpace

/-- The bouquet over Balogh's space has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet (BaloghOnly hCH) :=
  CHBouquet.hasCountableDispersionSet hCH _

end BaloghOnly

namespace BaloghCube

/-- The bouquet over the sum of Balogh's space and the Cantor cube has cardinality `2 ^ 𝔠`. -/
theorem cardinal_eq : #(BaloghCube hCH) = 2 ^ 𝔠 := by
  have hc : #CantorContinuumCube = 2 ^ 𝔠 := by
    change #(ℝ → Bool) = 2 ^ 𝔠
    simp [mk_real]
  have h : 𝔠 ≤ 2 ^ 𝔠 := (cantor 𝔠).le
  rw [cardinality, mk_sum, lift_id, lift_id, MainClosures.baloghDowker_cardinal_eq, hc,
    add_eq_right (aleph0_le_continuum.trans h) h, max_eq_left h]

/-- The bouquet over the sum of Balogh's space and the Cantor cube has cardinality at most
`2 ^ 𝔠`. -/
theorem cardinal_le : #(BaloghCube hCH) ≤ 2 ^ 𝔠 := (cardinal_eq hCH).le

/-- The bouquet over the sum of Balogh's space and the Cantor cube has a countable dispersion
set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet (BaloghCube hCH) :=
  have : TotallyDisconnectedSpace (Balogh.Space ⊕ CantorContinuumCube) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  CHBouquet.hasCountableDispersionSet hCH _

end BaloghCube

namespace Ordinal

/-- The bouquet over the countable ordinals has cardinality `𝔠`. -/
theorem cardinal_eq : #(Ordinal hCH) = 𝔠 := by
  rw [cardinality, Lawrence.mk_omegaOne, ← hCH, max_self]

/-- The bouquet over the countable ordinals is sequential. -/
theorem sequentialSpace : SequentialSpace (Ordinal hCH) :=
  PortBouquet.sequentialSpace _ _

/-- The bouquet over the countable ordinals is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace (Ordinal hCH) := by
  obtain ⟨b, _⟩ := AmalgamBouquetValues.omegaOne_exists_neBot
  obtain ⟨u, hu⟩ := exists_seq_tendsto (𝓝[≠] b)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hu.eventually_mem self_mem_nhdsWithin)
  have : PreconnectedSpace (Conj5Complete.Space hCH) :=
    (Conj5Complete.biconnected_no_dispersion hCH).1.toPreconnectedSpace
  exact PortBouquet.not_frechetUrysohnSpace _ _ (closed_ports hCH) (neBot_of_preconnected _)
    (((tendsto_add_atTop_iff_nat N).mpr hu).mono_right nhdsWithin_le_nhds)
    fun n ↦ hN (n + N) (Nat.le_add_left N n)

end Ordinal

end TopologyByExample.CHBouquet
