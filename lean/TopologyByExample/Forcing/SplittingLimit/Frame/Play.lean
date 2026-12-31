/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Frame.Alternative
public import TopologyByExample.Forcing.SplittingLimit.Frame.Pages

/-!
# A search producing a good trace

The choice of the next state can be made in an intermediate extension. The states
themselves and the eventual run still belong to the ground model. Both the single
coordinate construction and the limit construction use this argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Search

open TransitiveModel FarRelationRows PPointLimit SplittingLimit.Frame

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {K e H J T θ : ZFSet.{u}} {D : Search V} {d : ZFSet.{u} → ZFSet.{u}}

/-- A single transition can decide each test, using a suitable model for the choice. -/
def Plays (D : Search V) (P : ForcingPoset V) (H J θ K : ZFSet.{u})
    (d : ZFSet.{u} → ZFSet.{u}) : Prop :=
  ∀ R ∈ K, ∀ n ∈ ZFSet.omega, ∀ x ∈ D.states,
    ∃ W : Set ZFSet.{u}, ∃ _ : TransitiveModel W, ∃ l : Extension V W,
      ∃ N, Model W θ N ∧ K ⊆ N ∧ Model.height W N = Model.height V K ∧ Good W H J N {∅} ∧
        ∃ w : Window (l.oldPoset P), w.Internal N ∧ w.Visible H J R ∧
          ∀ E, Test (l.oldPoset P) N E →
            ∃ y ∈ D.states, D.next n x y ∧ ∀ f, D.Run f →
              ∀ m ∈ ZFSet.omega, apply f m = y →
                ∃ g, Generates P K d f g ∧ Trace P K g ∧ w.Decided E g

variable (hh : ∀ R ∈ K, Frame H J P R θ K)
  (he : Schedule V K e) (hm : D.mark = publish P K e d) (hd : D.Plays P H J θ K d)
include hh he hm hd

theorem Plays.points (hz : ∅ ∈ K) : D.Points H (Model.height V K) := by
  intro i hi t ht b hb hab U hu ht' Q hQ hc hq n hn x hx
  have hiK := apply_schedule_mem he hz i
  have h := hh _ hiK
  obtain ⟨W, _, l, N, hN, hs, ha, hg, w, hw, hv, hp⟩ := hd _ hiK n hn x hx
  have hb' := trans aleph1In_mem hb
  have hh' := h.extend l hs hN
  obtain ⟨E, hE, hl⟩ := hh'.point_alternative hg hw hv (t := t) (b := b) (U := U)
    (ha ▸ ht) (l.one ▸ hb) (ha ▸ hab) ((l.basic_eq hb') ▸ hu) (ha ▸ ht') (l.sub hQ)
    (ha ▸ (l.closed h.model.height_mem).mpr hc) (l.countable hq)
  obtain ⟨y, hy, hy', hmove⟩ := hp E hE
  refine ⟨y, hy, hy', fun f hf m hm' hf' ↦ ?_⟩
  obtain ⟨g, hg, hg', hE⟩ := hmove f hf m hm' hf'
  rw [page_points hm hg H hi]
  have ha' := trans aleph1In_mem h.model.height_mem
  rw [ha] at hl
  have hv := hl g _ _ (fun _ h ↦ (hg'.sub _ h).2)
    ((h.outcome hg').extend h.system l ha') hE
  unfold PointHit Derived at hv ⊢
  rwa [l.basic_eq ha'] at hv

theorem Plays.plates (hz : ∅ ∈ K) : D.Plates H J (Model.height V K) := by
  intro i hi t ht b hb hab C hc hu n hn x hx
  have hiK := apply_schedule_mem he hz i
  have h := hh _ hiK
  obtain ⟨W, _, l, N, hN, hs, ha, hg, w, hw, hv, hp⟩ := hd _ hiK n hn x hx
  have hb' := trans aleph1In_mem hb
  have hh' := h.extend l hs hN
  have hc' : C ∈ finSubsetsIn W (basic W b) := by
    rwa [l.basic_eq hb', l.finite (basic_mem hb')]
  obtain ⟨E, hE, hl⟩ := hh'.plate_alternative hg hw hv (t := t) (b := b)
    (ha ▸ ht) (l.one ▸ hb) (ha ▸ hab) hc' (ha ▸ hu)
  obtain ⟨y, hy, hy', hmove⟩ := hp E hE
  refine ⟨y, hy, hy', fun f hf m hm' hf' ↦ ?_⟩
  obtain ⟨g, hg, hg', hE⟩ := hmove f hf m hm' hf'
  rw [page_plates hm hg J hi (subset_height h.model hz ZFSet.omega_zero)]
  have ha' := trans aleph1In_mem h.model.height_mem
  rw [ha] at hl
  have hv := hl g _ _ (fun _ h ↦ (hg'.sub _ h).2)
    ((h.outcome hg').extend h.system l ha') hE
  unfold PlateHit Adh at hv ⊢
  rwa [l.basic_eq ha'] at hv

theorem Plays.run (hz : ∅ ∈ K) (hi : Instructions V T H J) (ht : D.Total) :
    ∃ f, D.Run f ∧ ∀ g, Generates P K d f g → Good V H J K g := by
  have h := hh _ hz
  have hs := subset_height h.model hz
  obtain ⟨f, hf, ha⟩ := answer hi h.system.mem h.system.reg h.model.height_mem hs ht
    (hd.points hh he hm hz) (hd.plates hh he hm hz)
  exact ⟨f, hf, fun _ hg ↦ good_of_answer hm hg he hs ha⟩

end TopologyByExample.Forcing.SplittingLimit.Search
