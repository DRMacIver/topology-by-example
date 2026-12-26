/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Masks
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Transport

/-!
# Meeting a dense set using both inner sequences

Choose an ordinal above all relevant bounds from the prescribed outer
domain. On a single finite support and its image, the two inner sequences
eventually respect the prescribed restriction. A dense extension chosen
in the first submodel then works on both sides.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit PartitionTight

namespace SpaceData

variable (T : SpaceData V) {i j x y s t u v p q a b z r f g m n w α β γ δ ε : ZFSet.{u}}
  {A B W R θ K L h : ZFSet.{u}}

variable (H : Pair T.scheme T.I θ K L h)

include H

/-- Parameters recovered from the tag. -/
theorem parameters :
    T.scheme.sets ∈ K ∧ (T.I ∈ K ∧ apply h T.I = T.I) ∧ T.rules ∈ K ∧
      (T.inner ∈ K ∧ apply h T.inner = T.inner) ∧ T.core ∈ K ∧ T.ideal ∈ K := by
  obtain ⟨hs, h₁⟩ := H.unpair_fixed H.tag.1 H.tag.2
  obtain ⟨hi, h₂⟩ := H.unpair_fixed h₁.1 h₁.2
  obtain ⟨hr, h₃⟩ := H.unpair_fixed h₂.1 h₂.2
  obtain ⟨hn, h₄⟩ := H.unpair_fixed h₃.1 h₃.2
  exact ⟨hs.1, hi, hr.1, hn, H.iso.model₁.unpair h₄.1⟩

/-- An internal support is carried to a support. -/
theorem map_support (hu : u ∈ T.supports) (huk : u ∈ K) : apply h u ∈ T.supports := by
  have hi := (T.parameters H).2.1
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff T.labels).mp hu
  have hc := isCountableIn_of_isFiniteIn (H.iso.model₁.trans huk)
    (CohenSymmetry.finite_in (H.iso.model₁.trans huk) hf)
  refine (mem_finSubsetsIn_iff T.labels).mpr ⟨?_, (hf.image (apply h)).subset ?_⟩
  · intro j hj
    obtain ⟨i, hiu, rfl⟩ := (H.iso.mem_image huk hc).mp hj
    exact hi.2 ▸ (H.iso.mem_iff (H.iso.model₁.countable_subset huk hc hiu) hi.1).mp (hs hiu)
  exact fun _ hj ↦ (H.iso.mem_image huk hc).mp hj

/-- The same natural number selects inner tests for the support and its image. -/
theorem inner_pair (hr : T.Regular) (hu : u ∈ T.supports) (huk : u ∈ K)
    (hb : β ∈ Model.height V K) (hn : n ∈ ZFSet.omega) :
    ∃ r ∈ T.scheme.sets, r ∈ K ∧ T.Inner u β n r ∧
      apply h r ∈ T.scheme.sets ∧ T.Inner (apply h u) β n (apply h r) := by
  obtain ⟨hs, -, -, ⟨ht, hfix⟩, -⟩ := T.parameters H
  have hm := H.iso.model₁
  have hne : ∃ x, x ∈ K := ⟨_, huk⟩
  obtain ⟨hbk, hbo⟩ := ZFSet.mem_inter.mp hb
  have hnk := hm.countable_subset (hm.omega_mem huk) isCountableIn_omega hn
  have hub := hm.pair huk hbk
  obtain ⟨r, hk, hsr, he⟩ := pick_bounded hm hs (R := T.Inner u β n)
    (by unfold Inner; bdef hne) (hr.total _ hu _ hbo _ hn)
  have hsfix : apply h T.scheme.sets = T.scheme.sets := (H.unpair_fixed H.tag.1 H.tag.2).1.2
  refine ⟨r, hsr, hk, he, hsfix ▸ (H.iso.mem_iff hk hs).mp hsr, ?_⟩
  have h' := (H.iso.mem_iff (hm.pair hub (hm.pair hnk hk)) ht).mp he
  have hno := isOrdinal_aleph1In.isTransitive.mem_trans hn (omega_mem_aleph1In (M := V))
  rw [H.iso.map_pair hub (hm.pair hnk hk), H.iso.map_pair huk hbk, H.iso.map_pair hnk hk,
    H.value hbo hbk, H.value hno hnk, hfix] at h'
  exact h'

/-- A dense extension respecting the left and right tests respects the desired
restriction on the union. -/
theorem combine (hq : q ∈ side T.scheme.system K)
    (hz : z ∈ T.scheme.sets) (hv : T.On v z)
    (hu : ∀ i ∈ T.I, i ∈ K → (i ∈ v ∨ apply h i ∈ v) → i ∈ u)
    (huk : u ∈ K) (ha : Avoid p q r) (hb : Avoid (apply h p) (apply h q) (apply h r))
    (hl : ∀ i ∈ u, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ z → ZFSet.pair i x ∈ r)
    (hr : ∀ i ∈ apply h u, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ z →
      ZFSet.pair i x ∈ apply h r) :
    Avoid (both h p) (both h q) z := by
  intro t ht htz
  obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp ((T.scheme.mem_sets.mp hz).2 htz)
  have hiv := hv i hi x hx htz
  rcases ZFSet.mem_union.mp ht with ht | ht
  · have hik := (H.point_mem hq ht).1
    exact ZFSet.mem_union.mpr (.inl (ha _ ht (hl i (hu i hi hik (.inl hiv)) x hx htz)))
  obtain ⟨_, G, -⟩ := H.reverse
  have hil := (G.point_mem (H.image hq) ht).1
  obtain ⟨j, hj, rfl⟩ := H.iso.preimage hil
  have hi' := (T.parameters H).2.1
  have hjI := (H.iso.mem_iff hj hi'.1).mpr (hi'.2.symm ▸ hi)
  have hju := (H.iso.mem_iff hj huk).mp (hu j hjI hj (.inr hiv))
  exact ZFSet.mem_union.mpr (.inr (hb _ ht (hr _ hju x hx htz)))

/-- The simultaneous dense extension for the space forcing. -/
theorem dense (hr : T.Regular) (C : T.Chain K L (Model.height V K) R)
    (hp : p ∈ side T.scheme.system K) (hz : z ∈ T.masks (Model.height V K) R)
    {E : ZFSet.{u}} (hk : E ∈ K) (hs : E ⊆ T.poset.P) (hd : T.poset.IsDense E) :
    ∃ q ∈ side T.scheme.system K, p ⊆ q ∧ Avoid (both h p) (both h q) z ∧ q ∈ E := by
  have hm := H.iso.model₁
  obtain ⟨hz', ⟨v, hv, hvz⟩, A, ha, ε, he, ht⟩ := T.mem_masks.mp hz
  obtain ⟨hsets, ⟨hi, -⟩, hrules, -⟩ := T.parameters H
  obtain ⟨u, hu, huk, hcover⟩ := support H.iso hi hv
  obtain ⟨α, hα, hgood⟩ := T.scheme.good_below hm hsets hrules hu huk hp hk hd
  obtain ⟨γ, hγ, hlt⟩ := threshold (isOrdinal_aleph1In.mem hm.height_mem) hα he
  obtain ⟨ha', hcof⟩ := ZFSet.mem_sep.mp (C.cof ha)
  obtain ⟨β, hb, hγβ⟩ := hcof γ hγ
  have hb' := ((mem_powersetIn (trans aleph1In_mem hm.height_mem)).mp ha').2 hb
  obtain ⟨hαβ, hεβ⟩ := hlt β hb' hγβ
  obtain ⟨m, hm', h₁⟩ := ht β hb hεβ u hu
  obtain ⟨l, hl, h₂⟩ := ht β hb hεβ _ (T.map_support H hu huk)
  obtain ⟨n, hn, hmn, hln⟩ := later_nat hm' hl
  obtain ⟨r, hsr, hrk, hleft, hsr', hright⟩ := T.inner_pair H hr hu huk hb' hn
  have hbo := (ZFSet.mem_inter.mp hb').2
  have hg := hgood β hbo hαβ _ hsr (hr.legal _ hu β hbo n hn r hsr hleft)
  obtain ⟨q, hq, hpq, hl', hr', hqe⟩ := T.scheme.extend_good H.iso hp hk hs hrk hg
  exact ⟨q, hq, hpq, T.combine H hq hz' hvz hcover huk hl' hr'
    (h₁ n hn hmn r hsr hleft) (h₂ n hn hln _ hsr' hright), hqe⟩

end SpaceData

end TopologyByExample.Forcing.ENS
