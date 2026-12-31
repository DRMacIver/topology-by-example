/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Boundary.Stage
import TopologyByExample.Forcing.NoNewReals.Successor
import TopologyByExample.Forcing.PartitionForcing.Slalom

/-!
# Preservation of clopen hits at countable support limits

At the height of a countable elementary submodel there are countably
many tests refining every basic neighbourhood of every terminal path
in the corresponding fibre. Fuse conditions deciding a hit inside each
test, using the quotient argument at successive earlier stages. The
tests are selected in the ground even when the earlier stages add reals.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel PPointLimit PPointLimit.Setup PartitionForcing

variable {M : CTM.{u}} {κ β : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {A : Boundary.{u}}

/-- Preservation at each proper initial segment suffices for preservation at
a nonzero limit. -/
theorem holds_limit (hprop : CSIterAllProper M S) (hT : A.T.Good M.carrier)
    (hc : A.T.Close M.carrier) (hJ : A.J ∈ M.carrier)
    (hne : β ≠ ∅) (hlim : ∀ k ∈ β, insert k k ∈ β)
    (ih : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) K (hK : IsGeneric (P S hk) K),
      A.Holds (M.extend _ hK).carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (P S hβ) G) :
    A.Holds (M.extend _ hG).carrier := by
  refine holds_extend hT.toInternal hJ hG (NoNewReals.aleph1_stage hprop hβ hG) ?_
  intro p hp D hD q hq hl
  have hPm := (P S hβ).P_mem
  have hDm := hD.mem
  have hX := hT.x_mem
  have hB := hT.b_mem
  have htail := hT.tails_mem
  have hpM := trans hT.r_mem hp
  have hqM := trans hPm hq
  obtain ⟨θ, N, hm, hN⟩ := PartitionForcing.exists_model (V := M.carrier) (xs := [(P S hβ).P,
    (P S hβ).le, powersetIn M.carrier (P S hβ).P, A.T.X, A.T.B, A.T.tails, D, p, q,
    cntSubsetsIn M.carrier A.T.B]) (by
      simp [hPm, hX, hB, htail, hDm, hpM, hqM, (P S hβ).le_mem, powersetIn_mem hPm,
        cntSubsetsIn_mem hB])
  have hPN := hN (P S hβ).P (by simp)
  obtain ⟨ρ, H⟩ := LabelFusion.Route.exists_route hprop hne hlim hm
    (hm.elem.2.2.1 (hN _ (by simp))) hPN (hN (P S hβ).le (by simp))
  obtain ⟨e, he, f, hf, hfe, hcl⟩ := tasks hT hc hp hm.height_mem
  have hle := definable_le (P S hβ)
  have hNm := hm.elem.1
  let J (i s : ZFSet.{u}) : Prop := (P S hβ).Le s q ∧ ∀ j ∈ i, ∀ b ∈ A.T.B,
    ZFSet.pair j b ∈ e → ∃ v ∈ A.T.B, v ∈ N ∧ v ⊆ b ∧ ZFSet.pair s v ∈ D
  obtain ⟨r, hrq, hr⟩ := LabelFusion.exists_fusion H (J := J) (by unfold J; zfdef [hle])
    (fun i K hK z hzK hz s hsN _ hsK ⟨hsq, hJs⟩ ↦ by
      obtain ⟨hb, x, -, hax, hxb⟩ := hf i
      obtain ⟨t, htN, hts, htK, ht⟩ := exists_next hprop hT hc hJ hp hm H.power hPN H.order
        (H.sub i) (H.info i).1 (hN _ (by simp)) (hN _ (by simp)) (hN _ (by simp))
        (hN _ (by simp)) (hN _ (by simp)) (hN _ (by simp)) hK
        (ih _ (H.info i).2 _ K hK) hzK hz hsN hsq.mem_left hsK hD (hl.mono hsq) hb hax hxb
      refine ⟨t, htN, hts, htK, hts.trans hsq, fun j hj b hb hjb ↦ ?_⟩
      obtain ⟨j, hji, rfl⟩ := mem_zfNat_nat_iff.mp hj
      rcases (Nat.lt_succ_iff.mp hji).lt_or_eq with hlt | rfl
      · obtain ⟨v, hv, hvN, hvb, hsv⟩ :=
          hJs _ (mem_zfNat_nat_iff.mpr ⟨j, hlt, rfl⟩) b hb hjb
        exact ⟨v, hv, hvN, hvb, hD.down hsv hts⟩
      exact ((hfe j b).mp hjb).symm ▸ ht) hq (hN q (by simp))
    ⟨.refl hq, fun j hj ↦ (ZFSet.notMem_empty j hj).elim⟩
  refine ⟨r, hrq, _, hm.height_mem, fun x hx hax b hb hxb t _ htr ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcl x hx hax b hb hxb
  obtain ⟨u, hut, s, -, hus, -, hJs⟩ := hr (j + 1) t htr
  obtain ⟨v, hv, -, hvb, hsv⟩ := hJs _ (mem_zfNat_nat_iff.mpr ⟨j, by omega, rfl⟩)
    _ (hf j).1 ((hfe j _).mpr rfl)
  exact ⟨u, hut.mem_left, hut, v, hv, hvb.trans hj, hD.down hsv hus⟩

end TopologyByExample.Forcing.Tracked.Boundary
