/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Compose
public import TopologyByExample.Forcing.FilledTowers.Orbit.Good
public import TopologyByExample.Forcing.FilledTowers.Orbit.Recover
import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Transport

/-!
# Transport throughout the iteration

If all changes transport the earlier orders, each has an image for every
earlier generic filter. The sign and branch tables therefore translate,
giving transport also for a coding order. Induction simultaneously over
all changes closes the argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Book Hechler

theorem Table.shift_zeroth {O C E g R S : ZFSet.{u}} (ht : Table O C E)
    (hg : g ∈ C) (h : Move C (ZFSet.prod O O) g R S) :
    Shift C O (zeroth O C R) (zeroth O C S) g := by
  intro a ha i hi
  rw [sign_zeroth ha hi, sign_zeroth (ht.blocks.add ha hg) hi]
  exact h a ha _ (ZFSet.pair_mem_prod.mpr ⟨ht.zero, hi⟩)

namespace Follows

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {α β g R S X Z : ZFSet.{u}}
  {G H : Set ZFSet.{u}} (h : Follows c B) (hi : B.Index α)
  (hg : IsGeneric (B.poset hi) G) (hh : IsGeneric (B.poset hi) H) (hp : c.Paired B g α G H)
include h hg hh hp

omit hg in
theorem bit (hβ : β ∈ α) (hn : β ∉ c.D.T) (ho : β ∈ aleph1In M.carrier) :
    zfNat 1 ∈ B.coord G β ↔ ¬ (zfNat 1 ∈ B.coord H β ↔ β ∈ changes (aleph1In M.carrier)
      c.L.stage g) := by
  have h1 := omega_subset_aleph1In (M := M.carrier) (zfNat_mem_omega 1)
  have e (i) (hv : i ∈ aleph1In M.carrier)
      (hm : Coin.Match (β ∈ changes (aleph1In M.carrier) c.L.stage g) (zfNat 1) i) :=
    hp β hβ _ h1 i hv (by simp only [Config.Pair, Config.Coding, WithHechler.Pair, hn, ho,
      not_true_eq_false, false_and, and_false, ↓reduceIte]; exact hm)
  by_cases ht : β ∈ changes (aleph1In M.carrier) c.L.stage g
  · have hj := B.index_of_mem hi hβ
    have hh' := res_generic hi hj (B.subset_of_mem hi hβ) hh
    have := ext_model hj hh'
    have he := h.coin β (B.index_subset hi hβ) hn ho (B.res H β) hh'
    simp only [ht, iff_true]
    exact (e _ (omega_subset_aleph1In (zfNat_mem_omega 2)) (Coin.Match.swap ht)).trans
      (he.opposite omega_subset_aleph1In (coord_generic hi hh hβ (h.good (B.index_subset hi hβ))))
  simp only [ht, iff_false, not_not]
  exact e _ h1 (Coin.Match.refl ht _)

theorem acts (hs : aleph1In M.carrier ⊆ α) :
    c.L.Acts (aleph1In M.carrier) g (B.gset α G) (B.gset α H) := by
  intro j hj n hn
  have hx := ZFSet.pair_mem_prod.mpr ⟨hj, hn⟩
  have ho := apply_mem_codomain h.layout.stage.1 hx
  have h1 := omega_subset_aleph1In (M := M.carrier) (zfNat_mem_omega 1)
  simp only [Layout.Value, toggle_empty, iff_false, not_not]
  change Seen _ _ (zfNat 1) ↔ ¬ (Seen _ _ (zfNat 1) ↔ _)
  rw [seen_iff hi hg h1, seen_iff hi hh h1, ← h.layout.change hj hn]
  exact h.bit hi hh hp (hs ho) (h.free _ hx) ho

theorem tables (hall : ∀ a ∈ c.C, c.Carries B a α) (h0 : g ∈ c.C)
    (ho : α ∉ aleph1In M.carrier)
    (hr : c.Tables (B.ext α G) (aleph1In M.carrier) α (B.gset α G) R X)
    (hs : c.Tables (B.ext α H) (aleph1In M.carrier) α (B.gset α H) S Z) :
    Move c.C (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) g R S ∧
      MovesRows (aleph1In M.carrier) c.C X Z g := by
  have hc := h.table.blocks
  have he := h.acts hi hg hh hp (((B.index_ordinal hi).notMem_iff_subset isOrdinal_aleph1In).mp ho)
  refine ⟨fun a ha i hv ↦ ?_, (h.layout.gives_iff.mp hr.2.2.2).moves
    (h.layout.gives_iff.mp hs.2.2.2) hc h0 he⟩
  obtain ⟨K, hk, hu⟩ := h.exists_image ha (hall _ ha) hi hg
  have hm := hall _ h0
  have ht := h.toValid.compose h0 hm hi hh hg (hm.swap hp) hu
  rw [mix_comm g a] at ht
  have hv' := hc.add ha h0
  rw [hr.2.2.1 _ ha _ hv, hs.2.2.1 _ hv' _ hv, h.voted_iff (hall _ ha) hi hg hk hu ha,
    h.voted_iff (hall _ hv') hi hh hk ht hv']

end Follows

/-! ### Induction on the length of the iteration -/

namespace Follows

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {β g : ZFSet.{u}}
  {G H : Set ZFSet.{u}} (h : Follows c B)
include h

private theorem step (hβ : β ∈ aleph2In M.carrier) (hall : ∀ a ∈ c.C, c.Carries B a β)
    (h0 : g ∈ c.C) (hg : IsGeneric (B.poset (B.index_lt hβ)) G)
    (hh : IsGeneric (B.poset (B.index_lt hβ)) H) (hp : c.Paired B g β G H) :
    Pairing.Transport (aleph1In M.carrier) (B.rel hβ G) (B.rel hβ H) (c.Pair B g β G H) := by
  have hi := B.index_lt hβ
  by_cases hq : c.Coding (aleph1In M.carrier) β
  · obtain ⟨R, -, X, -, hr, hw⟩ := h.coding _ hβ hq G hg
    obtain ⟨S, -, Z, -, hs, hu⟩ := h.coding _ hβ hq H hh
    have ⟨he, hx⟩ := h.tables hi hg hh hp hall h0 hq.2.1 hr hs
    rw [Config.Pair, ite_eq_left hq]
    have hpre := rel_isPre hβ (h.good hβ) hh
    by_cases hs : c.Special β
    · exact (hw.special hs).transport h.table h0 (hu.special hs) hpre
        (h.recover (hall _ h0) hi hg hh hp h0).1 h.layout.stage.1 he
    exact (hw.separate hs).transport h.table h0 (hu.separate hs) hpre
      (h.table.shift_zeroth h0 he) hx
  obtain ⟨he, hr⟩ := h.recover (hall _ h0) hi hg hh hp h0
  rw [Config.Pair, ite_eq_right hq]
  unfold WithHechler.Pair
  split_ifs with ht ho
  · exact hr.transport h.ok ht h.full h.tower hg hh
  · exact (h.coin β hβ ht ho G hg).transport (h.coin β hβ ht ho H hh) (rel_isPre hβ (h.good hβ) hh)
      omega_subset_aleph1In _
  exact (h.lateOrder β hβ ht ho (fun e ↦ hq ⟨ht, ho, e⟩)).transport h.list hβ hg hh he (h.good hβ)

/-- Every change transports the orders up to each stage. -/
theorem carries (α : ZFSet.{u}) : ∀ g ∈ c.C, c.Carries B g α := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
    intro g hg
    exact ⟨h.toValid.swap hg, fun β hβ hβ' _ _ ↦ h.step hβ' (ih β hβ) hg⟩

/-- Two images of a generic filter are matched by the difference of the changes. -/
theorem difference {α a : ZFSet.{u}} {K : Set ZFSet.{u}} (h0 : g ∈ c.C)
    (hi : B.Index α) (hg : IsGeneric (B.poset hi) G) (hh : IsGeneric (B.poset hi) H)
    (hp : c.Paired B g α G H) (hq : c.Paired B a α G K) : c.Paired B (mix g a) α H K :=
  h.toValid.compose h0 (h.carries _ _ h0) hi hh hg ((h.carries _ _ h0).swap hp) hq

/-- Every translate in a table reads the scheduled relation at the
corresponding paired filter. -/
theorem evaluated {R X z : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hg : IsGeneric (B.poset (B.index_lt hβ)) G)
    (ht : c.Tables (B.ext β G) (aleph1In M.carrier) β (B.gset β G) R X)
    (h0 : g ∈ c.C) (hh : IsGeneric (B.poset (B.index_lt hβ)) H)
    (hp : c.Paired B g β G H) (hz : z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ZFSet.pair g z ∈ R ↔ z ∈ fsEvalRel M.carrier (c.proposal β) (B.gset β H) := by
  rw [ht.2.2.1 _ h0 _ hz, h.voted_iff (h.carries β _ h0) (B.index_lt hβ) hg hh hp h0]
  obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hz
  rw [mem_fsEvalRel, and_iff_right hi, and_iff_right hj]
  rfl

/-- The identity translate gives the ordinary value of the relation name. -/
theorem identity {R X z : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hg : IsGeneric (B.poset (B.index_lt hβ)) G)
    (ht : c.Tables (B.ext β G) (aleph1In M.carrier) β (B.gset β G) R X)
    (hz : z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ZFSet.pair ∅ z ∈ R ↔ z ∈ fsEvalRel M.carrier (c.proposal β) (B.gset β G) := by
  have h0 := h.table.blocks.empty
  obtain ⟨H, hh, hp⟩ := h.exists_image h0 (h.carries β ∅ h0) (B.index_lt hβ) hg
  obtain rfl := Config.eq_of_zero (B.index_lt hβ) hg hh hp
  exact h.evaluated hβ hg ht h0 hg hp hz

end Follows

end TopologyByExample.Forcing.MixedTower.Orbit
