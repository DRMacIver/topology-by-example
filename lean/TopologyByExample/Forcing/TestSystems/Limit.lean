/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.LabelledFusion.Limit
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.TestSystems.Merge
public import TopologyByExample.Forcing.TestSystems.Stages
import Mathlib.Order.Filter.Cofinite
import TopologyByExample.Forcing.ProperPreservation.Stages

/-!
# The limit step for test systems

Good conditions extend at limit stages of a countable support iteration, if they extend at all
earlier stages. The condition is constructed by the labelled fusion along a cofinal sequence of
stages in the submodel. The labels consist of conditions, tables, interpretations and demands. The
step `i` makes one double sequence free from its index on, meets one dense set or catches one
sequence, and transfers the demands to the next stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PPointLimit.Setup PartitionTight

/-! ## The labels -/

section Labels

variable {M : CTM.{u}} {κ β : ZFSet.{u}} {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ}
  {T : TestSystem.{u}} {bad : ZFSet.{u} → ZFSet.{u} → Prop}
  {B R O J θ N w e x t s c W D Z F E s' c' W' D' Z' F' E' : ZFSet.{u}} {i : ℕ}

namespace Relative

/-- The components of a pair in the model belong to the model. -/
theorem pair_proj_mem {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ M.carrier) :
    a ∈ M.carrier ∧ b ∈ M.carrier := by
  have h1 : ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b := by simp [ZFSet.pair]
  have h2 := M.model.trans h h1
  exact ⟨M.model.trans h2 (by simp), M.model.trans h2 (by simp)⟩

/-- The components of the elements of a table belong to the model. -/
theorem triple_mem {u z a : ZFSet.{u}} (hE : E ∈ M.carrier)
    (h : ZFSet.pair u (ZFSet.pair z a) ∈ E) :
    u ∈ M.carrier ∧ z ∈ M.carrier ∧ a ∈ M.carrier := by
  obtain ⟨h1, h2⟩ := pair_proj_mem (trans hE h)
  exact ⟨h1, pair_proj_mem h2⟩

theorem freeV_iff (hE : E ∈ M.carrier) :
    FreeV S hβ bad E Z t ↔ FreeOn (P S hβ) bad E Z t :=
  ⟨fun h w hw z hz a ha ↦ h w hw.mem_left hw z hz a (triple_mem hE ha).2.2 ha,
    fun h w _ hw z hz a _ ↦ h w hw z hz a⟩

/-- Members of a label of the model. -/
structure InM (M : CTM.{u}) (s c W D Z F E : ZFSet.{u}) : Prop where
  s : s ∈ M.carrier
  c : c ∈ M.carrier
  W : W ∈ M.carrier
  D : D ∈ M.carrier
  Z : Z ∈ M.carrier
  F : F ∈ M.carrier
  E : E ∈ M.carrier

theorem sup_iff (hw : ZFSet.IsFunc ZFSet.omega B w) (hi : stage w i ∈ insert κ κ)
    (h : InM M s c W D Z F E) : Sup S hβ T bad w (zfNat i) (labelSet s c W D Z F E) t ↔
      Table (P S hi) natPairs T.A W E ∧
        Reads T.A (P S hi) (P S hβ) (stage w i) E D (restrict s (stage w i)) s ∧
        FreeOn (P S hβ) bad E Z t := by
  constructor
  · rintro ⟨_, -, _, -, _, -, _, -, _, -, _, -, _, -, he, ⟨k, -, A, -, L, -, h1, h2, h3⟩, h4⟩
    obtain ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩ := lab_inj.mp he
    obtain ⟨rfl, rfl, rfl⟩ := h1.eq hw hi
    exact ⟨tableR_iff.mp h2, h3, (freeV_iff h.E).mp h4⟩
  · rintro ⟨h1, h2, h3⟩
    exact ⟨_, h.s, _, h.c, _, h.W, _, h.D, _, h.Z, _, h.F, _, h.E, rfl, ⟨_, csIter_mem_M S hi, _,
      (P S hi).P_mem, _, (P S hi).le_mem, atS_stage hw hi, tableR_iff.mpr h1, h2⟩,
      (freeV_iff h.E).mpr h3⟩

theorem preAt_iff (hw : ZFSet.IsFunc ZFSet.omega B w) (hi : stage w i ∈ insert κ κ)
    (hi' : stage w (i + 1) ∈ insert κ κ) (h : InM M s c W D Z F E) :
    PreAt S hβ T bad w (zfNat i) (labelSet s c W D Z F E) t ↔
      Table (P S hi) natPairs T.A W F ∧ Table (P S hi') natPairs T.A W E ∧
        Reads T.A (P S hi') (P S hβ) (stage w (i + 1)) E D (restrict s (stage w (i + 1))) s ∧
        Reads T.A (P S hi) (P S hi') (stage w i) F E (restrict s (stage w i))
          (restrict s (stage w (i + 1))) ∧ FreeOn (P S hβ) bad F Z t := by
  constructor
  · rintro ⟨_, -, _, -, _, -, _, -, _, -, _, -, _, -, he, ⟨k, -, A, -, L, -, k', -, A', -, L', -,
      h1, h1', h2, h3, h5, h6⟩, h4⟩
    obtain ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩ := lab_inj.mp he
    obtain ⟨rfl, rfl, rfl⟩ := h1.eq hw hi
    have h1' : AtS S w (zfNat (i + 1)) k' A' L' := h1'
    obtain ⟨rfl, rfl, rfl⟩ := h1'.eq hw hi'
    exact ⟨tableR_iff.mp h2, tableR_iff.mp h3, h5, h6, (freeV_iff h.F).mp h4⟩
  · rintro ⟨h1, h2, h3, h4, h5⟩
    have h6 : AtS S w (insert (zfNat i) (zfNat i)) _ _ _ := atS_stage hw hi'
    exact ⟨_, h.s, _, h.c, _, h.W, _, h.D, _, h.Z, _, h.F, _, h.E, rfl, ⟨_, csIter_mem_M S hi, _,
      (P S hi).P_mem, _, (P S hi).le_mem, _, csIter_mem_M S hi', _, (P S hi').P_mem, _,
      (P S hi').le_mem, atS_stage hw hi, h6, tableR_iff.mpr h1, tableR_iff.mpr h2, h3, h4⟩,
      (freeV_iff h.F).mpr h5⟩

theorem ref_iff (hN : N ∈ M.carrier) (h : InM M s c W D Z F E)
    (h' : InM M s' c' W' D' Z' F' E') :
    Ref S hβ T R N e (zfNat i) (labelSet s' c' W' D' Z' F' E') (labelSet s c W D Z F E) ↔
      c' = insert c c ∧ Z ⊆ Z' ∧ SameRows c D D' ∧ Settles D' Z (zfNat i) s' ∧
      ∃ t ∈ N, (∃ j ∈ ZFSet.omega, ZFSet.pair (zfNat i) (ZFSet.pair t j) ∈ e) ∧
        Done T R (P S hβ) t (zfNat i) c D' s' := by
  constructor
  · rintro ⟨_, -, _, -, _, -, _, -, _, -, _, -, _, -, he, _, -, _, -, _, -, _, -, _, -, _, -, he',
      h1, h2, h3, t, ht, h4, h5, h6, h7⟩
    obtain ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩ := lab_inj.mp he
    obtain ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩ := lab_inj.mp he'
    have hs {r y a D₁} (hD : D₁ ∈ M.carrier) (hr : ZFSet.pair r (ZFSet.pair y a) ∈ D₁) :=
      triple_mem hD hr
    refine ⟨rfl, fun z hz ↦ h1 z hz, fun r e he m a ↦ ?_, fun e he m hm hz ↦ ?_, t, ht, h4, h5,
      fun h ↦ h6 (tableR_iff.mpr h), fun ⟨ρ, hρ, h⟩ r m a ↦ ?_⟩
    · constructor
      · intro hr
        obtain ⟨a1, a2, a3⟩ := hs h.D hr
        exact (h2 r a1 e he m (pair_proj_mem a2).2 a a3).mp hr
      · intro hr
        obtain ⟨a1, a2, a3⟩ := hs h'.D hr
        exact (h2 r a1 e he m (pair_proj_mem a2).2 a a3).mpr hr
    · obtain ⟨a, -, h⟩ := h3 e he m hm hz
      exact ⟨a, h⟩
    · have h8 := h7 ⟨ρ, hρ, tableR_iff.mpr h⟩
      constructor
      · intro hr
        obtain ⟨a1, a2, a3⟩ := hs h'.D hr
        exact (h8 r a1 m (pair_proj_mem a2).2 a a3).mp hr
      · intro hr
        obtain ⟨a1, a2, a3⟩ := hs (trans hN ht) hr
        exact (h8 r a1 m a2 a a3).mpr hr
  · rintro ⟨rfl, h1, h2, h3, t, ht, h4, h5⟩
    refine ⟨_, h.s, _, h.c, _, h.W, _, h.D, _, h.Z, _, h.F, _, h.E, rfl, _, h'.s, _, h'.W, _, h'.D,
      _, h'.Z, _, h'.F, _, h'.E, rfl, fun z hz ↦ h1 hz, fun r _ e he m _ a _ ↦ h2 r e he m a,
      fun e he m hm hz ↦ ?_, t, ht, h4, h5.dense, fun h ↦ h5.catch_ (tableR_iff.mp h),
      fun ⟨ρ, hρ, h⟩ r _ m _ a _ ↦ h5.row ⟨ρ, hρ, tableR_iff.mp h⟩ r m a⟩
    obtain ⟨a, h7⟩ := h3 e he m hm hz
    exact ⟨a, (triple_mem h'.D h7).2.2, h7⟩

/-- Labels are determined by a condition, a table and demands in the submodel. -/
theorem exists_of_mem_labels (hN : N ∈ M.carrier) (h : x ∈ labels S hβ T R N) :
    ∃ s ∈ N, ∃ c : ℕ, ∃ W ∈ N, ∃ D ∈ N, ∃ Z ∈ N, ∃ F ∈ N, ∃ E ∈ N,
      x = labelSet s (zfNat c) W D Z F E ∧ s ∈ (P S hβ).P ∧ Rated R W ∧
      Table (P S hβ) natPairs T.A W D ∧ Demand (zfNat c) Z := by
  obtain ⟨-, s, hs, c, hc, W, hW, D, hD, Z, hZ, F, hF, E, hE, rfl, h1, h2, h3, h4⟩ :=
    ZFSet.mem_sep.mp h
  obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
  refine ⟨s, hs, c, W, hW, D, hD, Z, hZ, F, hF, E, hE, rfl, h1, fun e he ↦ ?_,
    tableR_iff.mp h3, demand_iff.mpr h4⟩
  obtain ⟨ρ, hρ, h5⟩ := h2 e he
  refine ⟨ρ, hρ, fun m a h ↦ ?_⟩
  obtain ⟨h6, h7⟩ := pair_proj_mem (trans (trans hN hW) h)
  exact h5 m (pair_proj_mem h6).2 a h7 h

/-- Labels from a condition, a table and demands in the submodel. -/
theorem mem_labels (hm : Model M.carrier θ N) (hs : s ∈ N) (hsP : s ∈ (P S hβ).P) (hW : W ∈ N)
    (hR : Rated R W) (hD : D ∈ N) (ht : Table (P S hβ) natPairs T.A W D) (hZ : Z ∈ N)
    (hd : Demand (zfNat i) Z) (hF : F ∈ N) (hE : E ∈ N) :
    labelSet s (zfNat i) W D Z F E ∈ labels S hβ T R N := by
  have pr {a b : ZFSet.{u}} (ha : a ∈ N) (hb : b ∈ N) : ZFSet.pair a b ∈ N :=
    elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 ha hb
  have hi : zfNat.{u} i ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2
    ⟨_, hs⟩ (zfNat_mem_omega i)
  refine ZFSet.mem_sep.mpr ⟨pr hs (pr hi (pr hW (pr hD (pr hZ (pr hF hE))))), s, hs, _,
    zfNat_mem_omega i, W, hW, D, hD, Z, hZ, F, hF, E, hE, rfl, hsP, fun e he ↦ ?_,
    tableR_iff.mpr ht, demand_iff.mp hd⟩
  obtain ⟨ρ, hρ, h⟩ := hR e he
  exact ⟨ρ, hρ, fun m _ a _ ↦ h m a⟩

end Relative

end Labels

/-! ## The fusion -/

section Limits

section Reads

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
  {θ N C W D E Z k p c v : ZFSet.{u}}

/-- Every table has an interpretation below the weakest condition. -/
theorem exists_reads_one (hm : Model V θ N) (hPN : Has N P) (hQN : Has N Q) (hk : k ∈ N)
    (h : Proj P Q k) (hC : C ∈ N) (hW : W ∈ N) (hD : Table Q natPairs C W D) (hDN : D ∈ N)
    (h1 : Q.one ∈ N) (h2 : restrict Q.one k ∈ N) :
    ∃ E ∈ N, Table P natPairs C W E ∧ Reads C P Q k E D (restrict Q.one k) Q.one := by
  have hne : ∃ a, a ∈ N := ⟨_, hk⟩
  have hω := omega_in hm hPN
  have hg := grid_in hm hPN
  have hR := resSet_in hm hPN hQN hk
  have hF : Start P Q k (ZFSet.prod P.P {Q.one}) := by
    refine ⟨fun z hz ↦ ?_, fun hle h ↦ ?_, fun h h' ↦ ?_, fun s hs ↦ ?_, fun h' ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain rfl := ZFSet.mem_singleton.mp hb
      exact ZFSet.pair_mem_prod.mpr ⟨ha, Q.one_mem_P⟩
    · exact ZFSet.pair_mem_prod.mpr ⟨hle.mem_left, (ZFSet.pair_mem_prod.mp h).2⟩
    · rw [ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2,
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h').2]
    · exact ⟨s, _, .refl hs, ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.mem_singleton.mpr rfl⟩⟩
    · obtain ⟨hv, hr⟩ := ZFSet.pair_mem_prod.mp h'
      rw [ZFSet.mem_singleton.mp hr]
      exact h.top hv
  obtain ⟨E, hE, h3, h4⟩ := exists_reads (hm.trans hk) h (hm.trans hC) hD (hm.trans hDN) hF
    (prod_mem P.P_mem (singleton_mem Q.one_mem))
  have h5 := h4 _ _ (ZFSet.pair_mem_prod.mpr ⟨h.res Q.one_mem_P, ZFSet.mem_singleton.mpr rfl⟩)
  obtain ⟨hPc, hPo⟩ := hPN
  obtain ⟨hQc, hQo⟩ := hQN
  have hJ := Model.prod_mem hm hPc (Model.prod_mem hm hg hC)
  obtain ⟨X, hX, h6, h7⟩ := exists_mem_model hm hJ (R := fun X ↦
    TableB P.P P.le (ZFSet.prod P.P (ZFSet.prod natPairs C)) natPairs C W X ∧
    ReadsB ZFSet.omega natPairs C P.P P.le Q.P Q.le (resSet P Q k) X D (restrict Q.one k) Q.one)
    (by unfold TableB ReadsB; bdef hne) hE h3.sub ⟨tableB_iff.mpr h3, (readsB_iff h).mpr h5⟩
  exact ⟨X, hX, tableB_iff.mp h6, (readsB_iff h).mp h7⟩

/-- If the two posets are the same then the demands pass from the interpretation to the table. -/
theorem Reads.free {bad : ZFSet.{u} → ZFSet.{u} → Prop}
    (hdown : ∀ w w' a, Q.Le w' w → bad w a → bad w' a) (hr : Reads C Q Q k E D p p)
    (hres : ∀ r ∈ Q.P, restrict r k = r)
    (hD : Table Q natPairs C W D) (hZ : Demand c Z) (hvp : Q.Le v p)
    (hf : Relative.FreeOn Q bad E Z v) : Relative.FreeOn Q bad D Z v := by
  intro w hw z hz a ha
  obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hZ.sub hz)
  obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨r, hrQ, -, h2, h3⟩ := hr _ (zfNat_mem_omega (max e m + 1)) w hw.mem_left (hw.trans hvp)
  obtain ⟨b, -, h4, h5⟩ := h3 _ (zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_max_left _ _))) _
    (zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_max_right _ _)))
  rw [hres r hrQ] at h2 h4
  obtain rfl := hD.unique h5 (hD.down h2 ha)
  exact fun h ↦ hf r (h2.trans hw) _ hz b h4 (hdown _ _ _ h2 h)

end Reads

/-- An enumeration of the pairs of elements of `N` and numbers takes each element of `N` as a first
component at arbitrarily large arguments. -/
theorem exists_task {N e x : ZFSet.{u}}
    (he : IsSurjection ZFSet.omega (ZFSet.prod N ZFSet.omega) e) (hx : x ∈ N) (k : ℕ) :
    ∃ i ≥ k, ∃ j ∈ ZFSet.omega, ZFSet.pair (zfNat i) (ZFSet.pair x j) ∈ e := by
  have h (j : ℕ) : ∃ i : ℕ, ZFSet.pair (zfNat i) (ZFSet.pair x (zfNat j)) ∈ e := by
    obtain ⟨n, hn, h⟩ := he.2 _ (ZFSet.pair_mem_prod.mpr ⟨hx, zfNat_mem_omega j⟩)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨i, h⟩
  choose f hf using h
  have hinj : Function.Injective f := fun a b hab ↦ by
    have h1 := hf b
    rw [← hab] at h1
    have h2 := (ZFSet.pair_inj.mp
      ((isFunction_of_isFunc he.1).2 _ _ _ (hf a) h1)).2
    rcases lt_trichotomy a b with h | h | h
    · exact (ZFSet.mem_irrefl _ (h2 ▸ zfNat_mem_iff.mpr h)).elim
    · exact h
    · exact (ZFSet.mem_irrefl _ (h2 ▸ zfNat_mem_iff.mpr h)).elim
  obtain ⟨j, hj⟩ := (hinj.nat_tendsto_atTop.eventually (Filter.eventually_ge_atTop k)).exists
  exact ⟨f j, hj, _, zfNat_mem_omega j, hf j⟩

namespace Relative

section Limit

variable {M : CTM.{u}} {κ β : ZFSet.{u}} {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ}
  {T : TestSystem.{u}} {β₀ Bd R O J z θ N w e : ZFSet.{u}} {h₀ : β₀ ∈ insert κ κ}

/-- **The rules of the fusion** hold for the labels. -/
theorem rules (H : Ctx S hβ T R O J z θ N) (hI : T.IsIn M.carrier)
    (hBd : BadName S h₀ O Bd) (Q : StageSequence S hβ θ N w) (h0 : β₀ ⊆ stage w 0)
    (he : e ∈ M.carrier) (hen : IsSurjection ZFSet.omega (ZFSet.prod N ZFSet.omega) e)
    (ih : ∀ l (hl : l ∈ insert κ κ), l ∈ β → ExtendsAt S T β₀ Bd R O J z hl) :
    Rules S hβ θ N w (labels S hβ T R N)
      (GoodS S T (BadAt β₀ Bd) (wides M.carrier T.A R) N w)
      (Sup S hβ T (BadAt β₀ Bd) w) (PreAt S hβ T (BadAt β₀ Bd) w) (Ref S hβ T R N e) := by
  have hm := H.model
  have hN := hm.elem.1
  have hRM := hm.trans H.rates
  have hB := hBd.definable
  have base (i : ℕ) : β₀ ⊆ stage w i := h0.trans (Q.first_subset i)
  have hwf := Q.func
  have inM {s c W D Z F E : ZFSet.{u}} {n : ℕ} (h1 : s ∈ N) (h2 : W ∈ N) (h3 : D ∈ N) (h4 : Z ∈ N)
      (h5 : F ∈ N) (h6 : E ∈ N) (hc : c = zfNat n) : InM M s c W D Z F E :=
    ⟨hm.trans h1, hc ▸ trans omega_mem (zfNat_mem_omega n), hm.trans h2, hm.trans h3, hm.trans h4,
      hm.trans h5, hm.trans h6⟩
  refine
    { Q with
      labels := labels_mem hI hRM hN, labels_sub := ZFSet.sep_subset
      label := fun x hx ↦ ?_
      goodDef := definable_goodS hI hB (wides_mem hI.A hRM) hN Q.mem
      supDef := definable_sup hI hB Q.mem, preDef := definable_pre hI hB Q.mem
      refDef := definable_ref hI hRM hN he
      preMono := ?_, supMono := ?_, mixed := ?_, refine_ := ?_, extend := ?_ }
  · obtain ⟨s, hs, c, W, hW, D, hD, Z, hZ, F, hF, E, hE, rfl, hsP, -⟩ :=
      exists_of_mem_labels hN hx
    exact ⟨s, hsP, hs, _, (pair_proj_mem (trans hN (ZFSet.mem_sep.mp hx).1)).2, rfl⟩
  · rintro i x t t' ⟨s, h1, c, h2, W, h3, D, h4, Z, h5, F, h6, E, h7, rfl, h8, h9⟩ hle
    exact ⟨s, h1, c, h2, W, h3, D, h4, Z, h5, F, h6, E, h7, rfl, h8,
      fun w hw hwt ↦ h9 w hw (hwt.trans hle)⟩
  · rintro i x t t' ⟨s, h1, c, h2, W, h3, D, h4, Z, h5, F, h6, E, h7, rfl, h8, h9⟩ hle
    exact ⟨s, h1, c, h2, W, h3, D, h4, Z, h5, F, h6, E, h7, rfl, h8,
      fun w hw hwt ↦ h9 w hw (hwt.trans hle)⟩
  · intro i hi q _ h
    refine (goodS_iff hI.A hRM hwf hi).mpr (.of_dense fun v hv ↦ ?_)
    obtain ⟨v', e, h1, h2, h3⟩ := h v hv
    exact ⟨v', e, h1, h2, (goodS_iff hI.A hRM hwf hi).mp h3⟩
  · intro i hi q s y a hq hG hx haq has hsup
    have hi' := Q.index (i + 1)
    obtain ⟨s, hsN, c, W, hWN, D, hDN, Z, hZN, F, hFN, E, hEN, heq, hsP, hRW, hDt, hZd⟩ :=
      exists_of_mem_labels hN hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    change Sup S hβ T (BadAt β₀ Bd) w (zfNat i) (labelSet s (zfNat c) W D Z F E) a at hsup
    obtain ⟨h1, h2, h3⟩ := (sup_iff hwf hi (inM hsN hWN hDN hZN hFN hEN rfl)).mp hsup
    have H1 := H.stage hi (Q.sub i) (Q.info i).1
    have H2 := H.stage hi' (Q.sub (i + 1)) (Q.info (i + 1)).1
    obtain ⟨t, htN, j, hj, htj⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hen.1 (zfNat_mem_omega i))
    have hte : ZFSet.pair (zfNat i) (ZFSet.pair t j) ∈ e := htj ▸
      pair_apply_mem (isFunction_of_isFunc hen.1)
        ((dom_eq_of_isFunc hen.1).symm ▸ zfNat_mem_omega i)
    obtain ⟨a', ha', p', hp', W', hW', D', hD', E', hE', Z', hZ', h4, h5, h6, h7, h8, h9, h10, h11,
      h12, h13, h14, h15⟩ := select hm H1.has H.has (Q.info i).1 (proj_stage S hi hβ (Q.sub i))
        H.sys H.rates hq ((goodS_iff hI.A hRM hwf hi).mp hG) hRW hWN hDt hDN h1 hEN hZN hZd hsP hsN
        (hm.restrict_mem hsN (Q.info i).1) h2 haq has
        ((freeOn_iff hi (Q.sub i) h1 haq.mem_left).mp h3) htN i
    obtain ⟨E₁, hE₁, h16, h17, h18⟩ := exists_divide_mem hm H1.has H2.has H.has (Q.info i).1
      (Q.info (i + 1)).1 (Q.grow i) (proj_stage S hi hi' (Q.grow i))
      (proj_stage S hi' hβ (Q.sub (i + 1))) H.sys.A hW' h6 hD' h7 hE' h4.mem_left hp'
      (hm.restrict_mem hp' (Q.info i).1) (hm.restrict_mem hp' (Q.info (i + 1)).1) h9
    refine ⟨a', p', _, ha', mem_labels hm hp' h4.mem_left hW' h5 hD' h6 hZ' h8 hE' hE₁, h4, h10,
      (preAt_iff hwf hi hi' (inM hp' hW' hD' hZ' hE' hE₁ rfl)).mpr ⟨h7, h16, h17, h18,
        (freeOn_iff hi (Q.sub i) h7 ha'.mem_left).mpr h11⟩,
      (ref_iff hN (inM hsN hWN hDN hZN hFN hEN rfl) (inM hp' hW' hD' hZ' hE' hE₁ rfl)).mpr
        ⟨rfl, h12, h13, h14, t, htN, ⟨j, hj, hte⟩, h15⟩⟩
  · intro i hi hi' q s y a hq hG hx hpre
    obtain ⟨s, hsN, c, W, hWN, D, hDN, Z, hZN, F, hFN, E, hEN, heq, hsP, hRW, hDt, hZd⟩ :=
      exists_of_mem_labels hN hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    have hin := inM hsN hWN hDN hZN hFN hEN (rfl : zfNat c = zfNat c)
    change PreAt S hβ T (BadAt β₀ Bd) w (zfNat i) (labelSet s (zfNat c) W D Z F E) a at hpre
    obtain ⟨h1, h2, h3, h4, -⟩ := (preAt_iff hwf hi hi' hin).mp hpre
    have hrr : restrict (restrict s (stage w (i + 1))) (stage w i) = restrict s (stage w i) :=
      restrict_restrict_of_subset (Q.grow i)
    obtain ⟨r, hr, hrG, hrf⟩ := ih _ hi' (Q.info (i + 1)).2
      (H.stage hi' (Q.sub (i + 1)) (Q.info (i + 1)).1) hi (base i) (Q.grow i) (Q.info i).1 hq
      ((goodS_iff hI.A hRM hwf hi).mp hG) (p := restrict s (stage w (i + 1)))
      ⟨res_mem hi' hsP, hm.restrict_mem hsN (Q.info (i + 1)).1, hRW, hWN, h2, hEN, h1, hFN, hZd,
        hZN, hrr.symm ▸ h4⟩
    refine ⟨r, hr, (goodS_iff hI.A hRM hwf hi').mpr hrG, fun v hv hvr hvs hvp ↦
      (sup_iff hwf hi' hin).mpr ⟨h2, h3, ?_⟩⟩
    obtain ⟨-, -, -, -, h5⟩ := (preAt_iff hwf hi hi' hin).mp hvp
    refine (freeOn_iff hi' (Q.sub (i + 1)) h2 hv).mpr (hrf v hvr (hrr.symm ▸ hvs) ?_)
    exact (freeOn_iff hi (Q.sub i) h1 hvs.mem_left).mp h5

/-- A sequence of labels each of which refines its predecessor. -/
theorem exists_thread {G : Set ZFSet.{u}} {x : ℕ → ZFSet.{u}} (hBd : BadName S h₀ O Bd)
    (Q : StageSequence S hβ θ N w) (h0 : β₀ ⊆ stage w 0) (hGg : IsGeneric (P S hβ) G)
    (hsup : ∀ i, ∃ u ∈ G, u ∈ (P S (Q.index i)).P ∧ Sup S hβ T (BadAt β₀ Bd) w (zfNat i) (x i) u)
    (hx : ∀ i, x i ∈ labels S hβ T R N) (hG : ∀ i s y, x i = ZFSet.pair s y → s ∈ G)
    (hr : ∀ i, Ref S hβ T R N e (zfNat i) (x (i + 1)) (x i)) :
    ∃ s W D Z F E t : ℕ → ZFSet.{u}, ∃ d : ℕ → ℕ, Thread T (BadAt β₀ Bd) R (P S hβ) G s W D Z t d ∧
      (∀ i, s i ∈ N) ∧ (∀ i, x i = labelSet (s i) (zfNat (d i)) (W i) (D i) (Z i) (F i) (E i)) ∧
      ∀ i, ∃ j ∈ ZFSet.omega, ZFSet.pair (zfNat i) (ZFSet.pair (t i) j) ∈ e := by
  have hN := Q.model.elem.1
  have hwf := Q.func
  have hi := Q.index
  choose s hs d W hW D hD Z hZ F hF E hE hl h1 h2 h3 h4 using
    fun i ↦ exists_of_mem_labels hN (hx i)
  have hin (i : ℕ) : InM M (s i) (zfNat (d i)) (W i) (D i) (Z i) (F i) (E i) :=
    ⟨trans hN (hs i), trans omega_mem (zfNat_mem_omega _), trans hN (hW i), trans hN (hD i),
      trans hN (hZ i), trans hN (hF i), trans hN (hE i)⟩
  have h5 (i : ℕ) := (ref_iff hN (hin i) (hin (i + 1))).mp (by
    have h := hr i
    rwa [hl i, hl (i + 1)] at h)
  choose h6 h7 h8 h9 t ht h10 h11 using h5
  refine ⟨s, W, D, Z, F, E, t, d, ⟨fun i ↦ hG i _ _ (hl i), h3, h4, fun i ↦ ?_, h7, h8,
    fun l e he m hm hz ↦ ?_, h11⟩, hs, hl, h10⟩
  swap
  · obtain ⟨a, ha⟩ := h9 l _ (zfNat_mem_iff.mpr he) _ (zfNat_mem_iff.mpr hm) hz
    refine ⟨a, ha, fun w' hw' hbad ↦ ?_⟩
    obtain ⟨u, hu, huP, hsu⟩ := hsup (l + 1)
    rw [hl (l + 1)] at hsu
    obtain ⟨-, hEr, hfree⟩ := (sup_iff hwf (hi (l + 1)) (hin (l + 1))).mp hsu
    obtain ⟨v₀, hv₀, h12, h13⟩ := hGg.directed hw' hu
    obtain ⟨v, -, h14, h15⟩ := hGg.directed hv₀ (hG (l + 1) _ _ (hl (l + 1)))
    have h16 := csIter_le_restrict S (hi (l + 1)) hβ h15
    obtain ⟨r, -, h17, h18, h19⟩ := hEr _ (zfNat_mem_omega (max e m + 1)) _ h16.mem_left h16
    obtain ⟨b, -, h20, h21⟩ := h19 _ (zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_max_left _ _))) _
      (zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_max_right _ _)))
    obtain rfl := (h3 (l + 1)).unique ((h3 (l + 1)).down h17 ha) h21
    exact hfree _ (lift_le hβ (Q.sub (l + 1)) (h18.trans (proj_le (hi (l + 1))
      (h14.trans h13) huP))) _ (h7 l hz) _ h20 (hBd.mono h18
        ((badAt_restrict (h0.trans (Q.first_subset (l + 1)))).mpr (hBd.mono (h14.trans h12) hbad)))
  have h : zfNat.{u} (d (i + 1)) = zfNat (d i + 1) := h6 i
  rcases lt_trichotomy (d (i + 1)) (d i + 1) with h' | h' | h'
  · exact (ZFSet.mem_irrefl _ (h ▸ zfNat_mem_iff.mpr h')).elim
  · exact h'
  · exact (ZFSet.mem_irrefl _ (h ▸ zfNat_mem_iff.mpr h')).elim

/-- **The limit step**, including the empty iteration. -/
theorem extendsAt_limit (hI : T.IsIn M.carrier) (hBd : BadName S h₀ O Bd)
    (hJ : MergesR T R O J)
    (hlim : ∀ γ ∈ β, insert γ γ ∈ β)
    (ih : ∀ l (hl : l ∈ insert κ κ), l ∈ β → ExtendsAt S T β₀ Bd R O J z hl) :
    ExtendsAt S T β₀ Bd R O J z hβ := by
  intro θ N k q p W D E Z c H hk hbk hkb hkN hq hG B
  have hm := H.model
  have hN := hm.elem.1
  have hRM := hm.trans H.rates
  have hb := csIter_isOrdinal S hβ
  rcases (csIter_isOrdinal S hk).mem_trichotomous hb with hlt | rfl | hgt
  · obtain ⟨w, Q, rfl⟩ := StageSequence.exists_start S hβ hm hlim hlt hkN
    obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn (prod_mem hN omega_mem) omega_mem
      (ZFSet.pair_mem_prod.mpr ⟨hkN, zfNat_mem_omega 0⟩)
      (isCountableIn_prod hN omega_mem hm.elem.2.1 isCountableIn_omega)
    have L := rules H hI hBd Q hbk he hen ih
    have hwf := Q.func
    have hPN := (H.stage hk hkb hkN).has
    have h0 : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
      hm.elem.2.2 ⟨_, hkN⟩ (zfNat_mem_omega 0)
    have h1 : (P S hβ).one ∈ N := h0
    obtain ⟨E₁, hE₁, hEt, hEr⟩ := exists_reads_one hm hPN H.has hkN (proj_stage S hk hβ hkb)
      H.sys.A B.small_mem B.table B.table_mem h1 (hm.restrict_mem h1 hkN)
    have hd : Demand (zfNat.{u} 0) ∅ :=
      ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim,
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    have hcM (n : ℕ) : zfNat.{u} n ∈ M.carrier := trans omega_mem (zfNat_mem_omega n)
    have hsup {s E' t Z' : ZFSet.{u}} {n : ℕ} (hs : s ∈ N) (hE' : E' ∈ N) (hZ' : Z' ∈ N) :=
      sup_iff (S := S) (hβ := hβ) (T := T) (bad := BadAt β₀ Bd) (t := t) hwf hk
        (⟨hm.trans hs, hcM n, hm.trans B.small_mem, hm.trans B.table_mem, hm.trans hZ',
          hm.trans hE', hm.trans hE'⟩ : InM M s (zfNat n) W D Z' E' E')
    have hfree {E' t : ZFSet.{u}} : FreeOn (P S hβ) (BadAt β₀ Bd) E' ∅ t :=
      fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim
    obtain ⟨r, hrP, hres, hbelow, hr⟩ := L.exists_fusion (p := p) (q₀ := q)
      hq ((goodS_iff hI.A hRM hwf hk).mpr hG)
      (mem_labels hm B.cond_mem B.cond B.small_mem B.rated B.table_mem B.table B.demand_mem
        B.demand B.values_mem B.values_mem)
      (mem_labels hm B.cond_mem B.cond B.small_mem B.rated B.table_mem B.table h0 hd
        B.values_mem B.values_mem)
      (mem_labels hm h1 (P S hβ).one_mem_P B.small_mem B.rated B.table_mem B.table h0 hd hE₁ hE₁)
      (fun t _ ↦ (hsup B.cond_mem B.values_mem h0).mpr ⟨B.values, B.reads, hfree⟩)
      (fun t _ ↦ (hsup h1 hE₁ h0).mpr ⟨hEt, hEr, hfree⟩)
    have hthread (G) (hGg : IsGeneric (P S hβ) G) (hrG : r ∈ G) :
        ∃ s W' D' Z' t : ℕ → ZFSet.{u}, ∃ d : ℕ → ℕ, Thread T (BadAt β₀ Bd) R (P S hβ) G
          s W' D' Z' t d ∧
          (∀ i, s i ∈ N) ∧ (∀ K ∈ N, ∀ k : ℕ, ∃ i ≥ k, t i = K) ∧
          ∀ a ∈ G, (P S hk).Le a (restrict p (stage w 0)) → FreeOn (P S hk) (BadAt β₀ Bd) E Z a →
            D' 0 = D ∧ Z' 0 = Z := by
      obtain ⟨x, h1, h2, h3, hsu, h4⟩ := hr G hGg hrG
      obtain ⟨s, W', D', Z', F', E', t, d, h5, h6, h7, h8⟩ :=
        exists_thread hBd Q hbk hGg hsu h1 h2 h3
      refine ⟨s, W', D', Z', t, d, h5, h6, fun K hK k ↦ ?_, fun a ha hap hf ↦ ?_⟩
      · obtain ⟨i, hi, j, -, hj⟩ := exists_task hen hK k
        obtain ⟨j', -, hj'⟩ := h8 i
        exact ⟨i, hi, (ZFSet.pair_inj.mp
          ((isFunction_of_isFunc hen.1).2 _ _ _ hj' hj)).1⟩
      · have h9 := h4 a ha hap ((hsup B.cond_mem B.values_mem B.demand_mem).mpr
          ⟨B.values, B.reads, (freeOn_iff hk hkb B.values hap.mem_left).mpr hf⟩)
        obtain ⟨-, -, -, h10, h11, -⟩ := lab_inj.mp ((h7 0).symm.trans h9)
        exact ⟨h10, h11⟩
    refine ⟨r, ⟨hres, ?_, fun v hv hvr hvp ↦ hbelow v hvr
      (proj_le hk hvp (res_mem hk B.cond))⟩, ?_, fun v hvr hvp hf ↦ ?_⟩
    · refine isNGeneric_of_generic hm H.has hrP fun G hGg hrG X hX hXd ↦ ?_
      obtain ⟨s, W', D', Z', t, d, h, hsN, ht, -⟩ := hthread G hGg hrG
      obtain ⟨i, -, rfl⟩ := ht X hX 0
      exact ⟨_, hsN (i + 1), h.mem _, (h.done i).dense hXd⟩
    · refine goodAt_of_generic hm H.has H.sys hI hBd.definable H.rates H.up H.index hJ
        (fun w a b h ↦ hBd.up _ a b h) (fun _ _ _ ↦ hBd.mono)
        (fun G hGg hrG ρ hρ K hK hKt ↦ ?_) fun G hGg hrG K hK hKt k ↦ ?_
      · obtain ⟨s, W', D', Z', t, d, h, hsN, ht, -⟩ := hthread G hGg hrG
        obtain ⟨i, -, hi⟩ := ht K hK 0
        exact h.avoid hGg hi hρ hKt
      · obtain ⟨s, W', D', Z', t, d, h, hsN, ht, -⟩ := hthread G hGg hrG
        obtain ⟨i, hik, hi⟩ := ht K hK k
        exact h.catch_ hi hik hKt
    · intro v' hv' y hy a ha
      obtain ⟨G, hGg, hvG⟩ := exists_generic M (P S hβ) hv'.mem_left
      have hvG' := hGg.upward hvG hv'.mem_right hv'
      have hrG := hGg.upward hvG' hrP hvr
      have hle := csIter_le_restrict_self S hk hβ hkb hvr.mem_left
      obtain ⟨s, W', D', Z', t, d, h, -, -, h0⟩ := hthread G hGg hrG
      obtain ⟨rfl, rfl⟩ := h0 _ (hGg.upward hvG' hle.mem_right hle) hvp hf
      exact h.free hGg 0 hy hvG ha
  · refine ⟨q, ⟨res_self hq.1, hq, fun v _ _ hv ↦ ?_⟩, hG, fun v hvr hvp hf ↦ ?_⟩
    · rwa [res_self B.cond] at hv
    · have hr := B.reads
      rw [res_self B.cond] at hr hvp
      rw [res_self hvr.mem_left] at hvp hf
      exact hr.free (fun _ _ _ ↦ hBd.mono) (fun r hr ↦ res_self hr) B.table B.demand hvp hf
  · exact (ZFSet.mem_irrefl β (hkb hgt)).elim

/-- For an iteration of limit length it suffices to prove the successor step. -/
theorem extendsAt_of_succ (hI : T.IsIn M.carrier) (hBd : BadName S h₀ O Bd)
    (hJ : MergesR T R O J)
    (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hsucc : ∀ γ (hγ : γ ∈ κ), ExtendsAt S T β₀ Bd R O J z (ZFSet.mem_insert_of_mem _ hγ) →
      ExtendsAt S T β₀ Bd R O J z (ZFSet.mem_insert_of_mem _ (hlim γ hγ))) :
    ∀ {α : ZFSet.{u}} (hα : α ∈ insert κ κ), ExtendsAt S T β₀ Bd R O J z hα :=
  fun {α} hα ↦ PartitionForcing.stage_induction_of_limit
    (C := fun _ h ↦ ExtendsAt S T β₀ Bd R O J z h) (fun γ hγ _ ↦ hsucc γ hγ)
    (fun _ _ hl ih ↦ extendsAt_limit hI hBd hJ hl fun k hk hd ↦ ih k hd hk) S α hα

end Limit

end Relative

end Limits

end TopologyByExample.Forcing.RandomGuess
