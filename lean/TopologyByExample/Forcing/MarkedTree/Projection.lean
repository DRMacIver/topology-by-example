/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Reflection
public import TopologyByExample.Forcing.TestSystems.Tables

/-!
# Reflecting tables through projections

The current prefix master meets every dense set in a submodel. Apply this
to a dense set deciding whether the prefix can be the projection of a full
condition in some given set. We can then project tables, reflect a marked
ordinal, and lift again to a full condition in the submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open PPointLimit PartitionTight RandomGuess

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
  {N θ δ A U D E k q r s t : ZFSet.{u}}

private theorem projects_in (hm : Model V θ N) (hP : Has N P) (hQ : Has N Q)
    (hk : k ∈ N) (h : Proj P Q k) (hq : IsNGenericIn V P N q)
    (hU : U ∈ N) (hs : U ⊆ Q.P) (htq : P.Le t q)
    (he : ∃ u ∈ U, P.Le t (restrict u k)) :
    ∃ a, P.Le a t ∧ ∃ u ∈ U, u ∈ N ∧ P.Le a (restrict u k) := by
  have hn : ∃ a, a ∈ N := ⟨_, hk⟩
  have hR := resSet_in hm hP hQ hk
  have hp := hP.carrier
  have hl := hP.order
  let R := fun a u ↦ ∃ b ∈ P.P, ZFSet.pair u b ∈ resSet P Q k ∧ ZFSet.pair a b ∈ P.le
  let X := fun a ↦ ∃ u ∈ U, R a u
  let D := ZFSet.sep (fun a ↦ X a ∨ ∀ b ∈ P.P, ZFSet.pair b a ∈ P.le → ¬ X b) P.P
  have hD : D ∈ N := sep_mem_model hm hp (by unfold X R; bdef hn)
  have hd : P.IsDense D := by
    intro a ha
    by_cases H : ∃ b ∈ P.P, P.Le b a ∧ X b
    · obtain ⟨b, hb, hba, hX⟩ := H
      exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, .inl hX⟩, hba⟩
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, .inr fun b hb hba hx ↦ H ⟨b, hb, hba, hx⟩⟩, .refl ha⟩
  obtain ⟨a, ha, b, hb, hbt, hba⟩ := hq.2 D hD ZFSet.sep_subset hd t htq
  obtain ⟨had, haN⟩ := ZFSet.mem_inter.mp ha
  have hx : X a := by
    rcases (ZFSet.mem_sep.mp had).2 with ha | ha
    · exact ha
    obtain ⟨u, hu, htu⟩ := he
    exact (ha b hb hba ⟨u, hu, _, htu.mem_right, (mem_resSet h).mpr ⟨hs hu, rfl⟩,
      hbt.trans htu⟩).elim
  have hu : ZFSet.sep (R a) U ∈ N := sep_mem_model hm hU (by unfold R; bdef hn)
  obtain ⟨u, huN, hu⟩ := hm.pick hu (by
    obtain ⟨u, hu, hr⟩ := hx
    exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, hr⟩⟩)
  obtain ⟨hu, c, -, hc, hac⟩ := ZFSet.mem_sep.mp hu
  obtain rfl := ((mem_resSet h).mp hc).2
  exact ⟨b, hbt, u, hu, huN, hba.trans hac⟩

/-- The label at `s`, supported below `t`, handles the table `D`. -/
def Handles (Q : ForcingPoset V) (δ A D s t : ZFSet.{u}) : Prop :=
  (∃ a ∈ A, ∃ p ∈ Q.P, ZFSet.pair p a ∈ D ∧ Q.Le s p) ∨
  ∀ v ∈ Q.P, Q.Le v s → Q.Le v t → ∀ p ∈ Q.P, Q.Le v p → ZFSet.pair p δ ∉ D

theorem Handles.mono {t' : ZFSet.{u}} (h : Handles Q δ A D s t) (hle : Q.Le t' t) :
    Handles Q δ A D s t' :=
  h.imp_right fun h v hv hvs hvt ↦ h v hv hvs (hvt.trans hle)

/-- Extend a labelled prefix to handle a table of the full poset, meeting the given
set when it is dense. -/
theorem extend_projection (hm : Model V θ N) (hP : Has N P) (hQ : Has N Q)
    (hk : k ∈ N) (h : Proj P Q k)
    (hp : ∀ {u a}, Q.Le u a → a ∈ P.P → P.Le (restrict u k) a)
    (hκ : aleph1In V ∈ N) (hδ : δ ∈ aleph1In V) (hA : A ⊆ N)
    (hq : IsNGenericIn V P N q) (hg : Keeps P N δ A q) (hD : D ∈ N)
    (hsN : s ∈ N) (hs : s ∈ Q.P) (htq : P.Le t q) (hts : P.Le t (restrict s k)) :
    ∃ a u, P.Le a t ∧ u ∈ N ∧ Q.Le u s ∧ P.Le a (restrict u k) ∧
      Handles Q δ A D u a ∧ (Q.IsDense D → u ∈ D) := by
  have hn : ∃ a, a ∈ N := ⟨_, hk⟩
  have hR := resSet_in hm hP hQ hk
  have hpP := hP.carrier
  have hQp := hQ.carrier
  have hL := hQ.order
  let U := ZFSet.sep (fun u ↦ Q.Le u s ∧ (Q.IsDense D → u ∈ D)) Q.P
  have hU : U ∈ N := sep_mem_model hm hQp (by
    unfold ForcingPoset.IsDense ForcingPoset.Le
    bdef hn)
  have extend (v) (hv : Q.Le v s) : ∃ u ∈ U, Q.Le u v := by
    by_cases hd : Q.IsDense D
    · obtain ⟨u, hu, huv⟩ := hd v hv.mem_left
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huv.mem_left, huv.trans hv, fun _ ↦ hu⟩, huv⟩
    exact ⟨v, ZFSet.mem_sep.mpr ⟨hv.mem_left, hv, fun h ↦ (hd h).elim⟩, .refl hv.mem_left⟩
  let Hit := fun x u ↦ ∃ p ∈ Q.P, ZFSet.pair p x ∈ D ∧ Q.Le u p
  by_cases HH : ∃ u ∈ U, P.Le (restrict u k) t ∧ Hit δ u
  · let E := ZFSet.sep (fun z ↦ ∃ a ∈ P.P, ∃ x ∈ aleph1In V, z = ZFSet.pair a x ∧
      ∃ u ∈ U, ZFSet.pair u a ∈ resSet P Q k ∧ Hit x u) (ZFSet.prod P.P (aleph1In V))
    have hE : E ∈ N := sep_mem_model hm (Model.prod_mem hm hpP hκ) (by
      unfold Hit ForcingPoset.Le
      bdef hn)
    obtain ⟨u, hu, hut, hx⟩ := HH
    have hpair : ZFSet.pair (restrict u k) δ ∈ E := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hut.mem_left, hδ⟩, _, hut.mem_left, _, hδ, rfl, u, hu,
        (mem_resSet h).mpr ⟨ZFSet.sep_subset hu, rfl⟩, hx⟩
    obtain ⟨x, hx, a, ha, he, b, -, hbu, hba⟩ :=
      hg E hE _ hut.mem_left hpair _ hut.mem_left (hut.trans htq) (.refl hut.mem_left)
    obtain ⟨c, -, y, -, heq, z, hz, hr, hhit⟩ := (ZFSet.mem_sep.mp he).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    obtain rfl := ((mem_resSet h).mp hr).2
    have hxN := hA hx
    have hX : ZFSet.sep (Hit x) U ∈ N := sep_mem_model hm hU (by
      unfold Hit ForcingPoset.Le
      bdef hn)
    obtain ⟨a, hab, v, hv, hvN, hav⟩ := projects_in hm hP hQ hk h hq hX
      (ZFSet.sep_subset.trans ZFSet.sep_subset) (hbu.trans (hut.trans htq))
      ⟨z, ZFSet.mem_sep.mpr ⟨hz, hhit⟩, hba⟩
    obtain ⟨hv, hhit⟩ := ZFSet.mem_sep.mp hv
    obtain ⟨hvs, hD⟩ := (ZFSet.mem_sep.mp hv).2
    exact ⟨a, v, hab.trans (hbu.trans hut), hvN, hvs, hav, .inl ⟨x, hx, hhit⟩, hD⟩
  obtain ⟨z, hzs, hzt⟩ := h.glue hs hts
  obtain ⟨u, hu, huz⟩ := extend z hzs
  have hut := h.mono huz
  rw [hzt] at hut
  obtain ⟨a, hau, v, hv, hvN, hav⟩ := projects_in hm hP hQ hk h hq hU ZFSet.sep_subset
    (hut.trans htq) ⟨u, hu, .refl hut.mem_left⟩
  obtain ⟨hvs, hd⟩ := (ZFSet.mem_sep.mp hv).2
  have hat := hau.trans hut
  refine ⟨a, v, hat, hvN, hvs, hav, .inr ?_, hd⟩
  intro c _ hcv hca p hp' hcp hpair
  obtain ⟨b, hb, hbc⟩ := extend c (hcv.trans hvs)
  exact HH ⟨b, hb, (h.mono hbc).trans ((hp hca hat.mem_left).trans hat),
    p, hp', hpair, hbc.trans hcp⟩

end TopologyByExample.Forcing.MarkedTree
