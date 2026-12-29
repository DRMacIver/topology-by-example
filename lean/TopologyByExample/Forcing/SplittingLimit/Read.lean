/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Absoluteness
public import TopologyByExample.Forcing.NoNewReals.Complete
import TopologyByExample.Forcing.SplittingLimit.Capture
import TopologyByExample.Forcing.Capture.Frame.Events.Interpret
import TopologyByExample.Forcing.NoNewReals.Eval
import TopologyByExample.Forcing.PartitionTight.Closure

/-!
# Reading matrices in the generic extension of a submodel

The membership bits of a name are read by an open relation on triples. Reflect the existence
of such a relation to the extended submodel, using the ground set of all possible relations
as parameter. The resulting relation is in the ground submodel. Every positive bit on a pair
of indices from the submodel is already witnessed by the trace of the filter, by density.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel PPointLimit NoNewReals PartitionTight

/-- All prospective codes of names of matrices for suborders with conditions in `D`. -/
def readers (V : Set ZFSet.{u}) [TransitiveModel V] (D : ZFSet.{u}) :=
  powersetIn V (ZFSet.prod D (ZFSet.prod (aleph1In V) (aleph1In V)))

theorem readers_mem {V : Set ZFSet.{u}} [TransitiveModel V] {D : ZFSet.{u}} (hd : D ∈ V) :
    readers V D ∈ V :=
  powersetIn_mem (prod_mem hd (prod_mem aleph1In_mem aleph1In_mem))

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {H J D K C θ g R Y i j σ : ZFSet.{u}}

/-- A bounded description of a code reading the matrix. -/
private def Reads (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (R Y : ZFSet.{u}) : Prop :=
  ∀ i ∈ aleph1In M.carrier, ∀ j ∈ aleph1In M.carrier,
    (∀ p ∈ P.P, ∀ q ∈ P.P, P.Le q p →
      ZFSet.pair p (ZFSet.pair i j) ∈ Y → ZFSet.pair q (ZFSet.pair i j) ∈ Y) ∧
    (ZFSet.pair ∅ (ZFSet.pair i j) ∈ R → Bit (genericSet P G) Y i j) ∧
    (Bit (genericSet P G) Y i j → ZFSet.pair ∅ (ZFSet.pair i j) ∈ R)

private theorem exists_reads (hG : IsGeneric P G) (hd : D ∈ M.carrier) (hp : P.P ⊆ D)
    (hσ : σ ∈ M.carrier) (hn : IsName P.P σ) :
    ∃ Y ∈ readers M.carrier D, Reads P G (val G σ) Y := by
  have ho := prod_mem (aleph1In_mem (M := M.carrier)) aleph1In_mem
  have he := singleton_mem (empty_mem M.carrier)
  obtain ⟨E, hE, hr⟩ := CaptureEvents.read_name P (prod_mem he ho) hσ hn
  let A (p t : ZFSet.{u}) := ZFSet.pair p (ZFSet.pair ∅ t) ∈ E
  have hm := hE.mem
  have ha : Definable2 M.carrier A := by unfold A; zfdef
  refine ⟨_, (mem_powersetIn (prod_mem hd ho)).mpr
    ⟨pairSep_mem ha hd ho, Filling.pairSep_subset⟩, ?_⟩
  intro i hi j hj
  have ht := ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩
  have hb := hr G hG _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ht⟩)
  refine ⟨fun p _ q hq hqp h ↦ pair_mem_pairSep.mpr
    ⟨hp hq, ht, hE.down hqp (pair_mem_pairSep.mp h).2.2⟩, ?_, ?_⟩
  · intro h
    obtain ⟨p, hpg, hpe⟩ := hb.mpr h
    exact ⟨p, (mem_genericSet hG.subset).mpr hpg,
      pair_mem_pairSep.mpr ⟨hp (hG.subset hpg), ht, hpe⟩⟩
  · rintro ⟨p, hpg, hpe⟩
    exact hb.mp ⟨p, (mem_genericSet hG.subset).mp hpg, (pair_mem_pairSep.mp hpe).2.2⟩

theorem height_extend (hG : IsGeneric P G) (hK : Base P C θ K) (hF : GenFor P K G)
    (ho : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    Model.height (M.extend P hG).carrier (genericSubmodel P K G) =
      Model.height M.carrier K := by
  unfold Model.height
  rw [ho]
  ext i
  rw [ZFSet.mem_inter, ZFSet.mem_inter]
  exact and_congr_left fun hi ↦
    ⟨fun h ↦ hK.ground hG hF h (hK.model.aleph1 hK.P_mem) hi, hK.sub hG⟩

private theorem reflect_reads (hG : IsGeneric P G) (hK : Base P C θ K) (hF : GenFor P K G)
    (ho : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (hd : D ∈ M.carrier) (hp : P.P ⊆ D) (hw : readers M.carrier D ∈ K)
    (hr : R ∈ genericSubmodel P K G) : ∃ Y ∈ K, Reads P G R Y := by
  obtain ⟨σ, hσ, hn, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hr
  have hg : genericSet P G ∈ genericSubmodel P K G :=
    (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨_, gDot_mem_model hK.model hK.one_mem hK.P_mem,
      isName_gDot P.one_mem_P, val_gDot hG.toIsFilter⟩
  have hm : Model (M.extend P hG).carrier θ (genericSubmodel P K G) := by
    obtain ⟨q, hq, h⟩ := hF
    exact model_extend hG ho hK.model hK.P_mem hK.le_mem hK.pow h hq
  have hne : ∃ x, x ∈ genericSubmodel P K G := ⟨_, hr⟩
  have h₀ := hK.sub hG (ZFSet.mem_inter.mp (subset_height hK.model hK.P_mem ZFSet.omega_zero)).1
  have ha := hK.sub hG (hK.model.aleph1 hK.P_mem)
  have hb := hK.sub hG hK.P_mem
  have hc := hK.sub hG hK.le_mem
  have hs := sep_mem_model hm (hK.sub hG hw) (R := Reads P G (val G σ)) (by
    unfold Reads Bit ForcingPoset.Le
    bdef hne)
  obtain ⟨Y, hY, hy⟩ := exists_reads hG hd hp (hK.model.trans hσ) hn
  obtain ⟨Y', hY', hy'⟩ := hm.pick hs ⟨Y, ZFSet.mem_sep.mpr ⟨hY, hy⟩⟩
  exact ⟨Y', hK.ground hG hF hY' hw (ZFSet.mem_sep.mp hy').1, (ZFSet.mem_sep.mp hy').2⟩

private theorem Reads.bits (h : Reads P G R Y) (hG : IsGeneric P G) (hK : Base P C θ K)
    (hY : Y ∈ K) (hs : ∀ p ∈ g, p ∈ G) (hd : MeetsDense P K g)
    (hi : i ∈ Model.height M.carrier K) (hj : j ∈ Model.height M.carrier K) :
    Bit g Y i j ↔ Bit {∅} R i j := by
  obtain ⟨hi, hio⟩ := ZFSet.mem_inter.mp hi
  obtain ⟨hj, hjo⟩ := ZFSet.mem_inter.mp hj
  obtain ⟨hm, hp, hn⟩ := h i hio j hjo
  rw [bit_singleton]
  refine ⟨fun ⟨t, ht, htY⟩ ↦ hn ⟨t, (mem_genericSet hG.subset).mpr (hs t ht), htY⟩, fun hh ↦ ?_⟩
  obtain ⟨p, hpg, hpy⟩ := hp hh
  let A (t : ZFSet.{u}) := ZFSet.pair t (ZFSet.pair i j) ∈ Y ∨
    ∀ q ∈ P.P, P.Le q t → ZFSet.pair q (ZFSet.pair i j) ∉ Y
  have hne : ∃ x, x ∈ K := ⟨_, hi⟩
  have hD := sep_mem_model hK.model hK.P_mem (R := A) (by
    unfold A ForcingPoset.Le
    bdef hne [hK.P_mem, hK.le_mem])
  have hde : P.IsDense (ZFSet.sep A P.P) := by
    intro t ht
    by_cases hu : ∃ q ∈ P.P, P.Le q t ∧ ZFSet.pair q (ZFSet.pair i j) ∈ Y
    · obtain ⟨q, hq, hqt, hqY⟩ := hu
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inl hqY⟩, hqt⟩
    exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, Or.inr fun q hq hqt he ↦ hu ⟨q, hq, hqt, he⟩⟩, .refl ht⟩
  obtain ⟨t, ht, htg⟩ := hd _ hD (fun _ h ↦ (ZFSet.mem_sep.mp h).1) hde
  refine ⟨t, htg, (ZFSet.mem_sep.mp ht).2.resolve_right fun hno ↦ ?_⟩
  obtain ⟨q, hq, hqt, hqp⟩ := hG.directed (hs t htg) ((mem_genericSet hG.subset).mp hpg)
  exact hno q (hG.subset hq) hqt (hm p hqp.mem_right q hqp.mem_left hqp hpy)

/-- A good ground trace provides a good submodel in the extension. -/
theorem Good.extend (h : Good M.carrier H J K g) (hG : IsGeneric P G) (hK : Base P C θ K)
    (hF : GenFor P K G) (e : Extension M.carrier (M.extend P hG).carrier)
    (hd : D ∈ M.carrier) (hp : P.P ⊆ D) (hw : readers M.carrier D ∈ K)
    (hJ : J ∈ M.carrier) (hg : g ∈ M.carrier) (hs : ∀ p ∈ g, p ∈ G)
    (hmeets : MeetsDense P K g) :
    Good (M.extend P hG).carrier H J (genericSubmodel P K G) {∅} := by
  intro R hr
  obtain ⟨Y, hY, hy⟩ := reflect_reads hG hK hF e.one hd hp hw hr
  rw [height_extend hG hK hF e.one]
  have ha := inter_mem hK.model.elem.1 aleph1In_mem
  exact ((e.tested hJ ha hg (hK.model.trans hY)).mpr (h Y hY)).congr
    (fun _ hi _ hj ↦ hy.bits hG hK hY hs hmeets hi hj) (subset_height hK.model hY ZFSet.omega_zero)

end TopologyByExample.Forcing.SplittingLimit
