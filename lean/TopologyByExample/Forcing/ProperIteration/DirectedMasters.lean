/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Masters
import TopologyByExample.Forcing.TreePoset.Iso
import TopologyByExample.Forcing.NoNewReals.Masters

/-!
# Masters by taking bounds for two directed families

If a countable directed family in a countable elementary submodel can be
bounded together with its image under an isomorphism, take such a bound
for a family meeting all the dense sets in the first submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- A directed family of conditions, represented by a set. -/
structure DirectedFamily (Q : ForcingPoset V) (D : ZFSet.{u}) : Prop where
  /-- Every member is a condition. -/
  sub : D ⊆ Q.P
  /-- Common extensions can be chosen in the family. -/
  directed : ∀ p ∈ D, ∀ q ∈ D, ∃ r ∈ D, Q.Le r p ∧ Q.Le r q

/-- An isomorphic pair of countable directed families with a common bound
suffices for the paired master argument. -/
theorem HasPairedMasters.of_directed
    (hQ : ∀ ⦃θ K L h⦄, IsoPair V θ K L h →
      ∀ ⦃D⦄, DirectedFamily Q D → D ⊆ K → D ∈ V → IsCountableIn V D →
      ∀ ⦃E⦄, DirectedFamily Q E → E ∈ V → IsCountableIn V E →
      (∀ t, t ∈ E ↔ ∃ r ∈ D, apply h r = t) →
      ∃ q, (∀ p ∈ D, Q.Le q p) ∧ ∀ p ∈ E, Q.Le q p) :
    HasPairedMasters V Q := by
  intro θ K L h H hp hpf hl hlf p hpp hpk
  obtain ⟨D, hD, hpd⟩ := NoNewReals.exists_directed_meeting (P := Q)
    H.model₁ hp hl hpk hpp
  have hK : D ⊆ K := fun _ h ↦ (ZFSet.mem_inter.mp (hD.sub h)).2
  have hx : DirectedFamily Q D :=
    ⟨fun _ h ↦ (ZFSet.mem_inter.mp (hD.sub h)).1, hD.directed⟩
  have hc := isCountableIn_of_subset hD.mem H.left.1 hK H.left.2.1
  let E := ZFSet.sep (fun t ↦ ∃ r ∈ D, ZFSet.pair r t ∈ h) L
  have hm : E ∈ V := by
    have hdm := hD.mem
    have := H.map_mem
    exact sep_mem_of_definable (by zfdef) H.right.1
  have hd := isCountableIn_of_subset hm H.right.1 ZFSet.sep_subset H.right.2.1
  have he t : t ∈ E ↔ ∃ r ∈ D, apply h r = t := by
    unfold E
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, r, hr, ha⟩
      exact ⟨r, hr, (H.pair_mem_iff.mp ha).2⟩
    rintro ⟨r, hr, rfl⟩
    exact ⟨H.image (hK hr), r, hr, H.pair_mem (hK hr)⟩
  have ht {a b} (ha : a ∈ D) (hb : b ∈ D) (hab : Q.Le a b) :
      Q.Le (apply h a) (apply h b) := by
    have h₁ := hK ha
    have h₂ := hK hb
    have ht := (H.transfer (PureDelta0.pair_mem 0 1 2)
      (ρ := fun | 0 => a | 1 => b | _ => Q.le)
      (by rintro (_ | _ | _) <;> assumption)).mp hab
    change ZFSet.pair (apply h a) (apply h b) ∈ Q.le
    rwa [← hlf]
  have hy : DirectedFamily Q E := by
    refine ⟨fun t ht ↦ ?_, fun a ha b hb ↦ ?_⟩
    · obtain ⟨r, hr, rfl⟩ := (he _).mp ht
      exact hpf ▸ (H.mem_iff (hK hr) hp).mp (hx.sub hr)
    obtain ⟨x, h₁, rfl⟩ := (he _).mp ha
    obtain ⟨y, h₂, rfl⟩ := (he _).mp hb
    obtain ⟨z, hz, hzx, hzy⟩ := hD.directed x h₁ y h₂
    exact ⟨_, (he _).mpr ⟨z, hz, rfl⟩, ht hz h₁ hzx, ht hz h₂ hzy⟩
  obtain ⟨q, h₁, h₂⟩ := hQ H hx hK hD.mem hc hy hm hd he
  refine ⟨q, h₁ p hpd, fun A hA hs ha ↦ ?_⟩
  obtain ⟨r, hr, hrA, -⟩ := hD.meets A hA hs ha p hpd
  exact ⟨r, hrA, hK hr, h₁ r hr, h₂ _ ((he _).mpr ⟨r, hr, rfl⟩)⟩

end TopologyByExample.Forcing.ProperIteration
