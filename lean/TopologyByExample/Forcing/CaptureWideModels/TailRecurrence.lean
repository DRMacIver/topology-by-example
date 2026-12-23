/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureProjection.Step
public import TopologyByExample.Forcing.CaptureProjection.Maps
public import TopologyByExample.Forcing.CaptureLocate.Earlier
public import TopologyByExample.Forcing.CaptureBorel.Later

/-!
# Simultaneous stabilization in a fixed tail-pattern extension

For a wide iteration at a limit cut `δ` with a countable sequence of
cuts starting at `i`, the augmented forcing orders are not ccc. We
therefore fix a generic pattern `H` on the tail `κ \ i` and run the
rank-stop argument inside `M[H]`. Recording the pools and successive
increments in ground tables keeps all predicates Δ₀-definable inside
every extension `M[H]`. At each cut `n`, the restricted tail generic
leaves the prefix order ccc with unchanged countable sets, so thinness
transfers from the restricted tail extension down to `M` and up to
`M[H]`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureTraces CaptureEvents CapturePatterns CaptureRank
open CaptureLocate CaptureRecurrence CaptureProjection CaptureWide CaptureStart
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {i j k δ f p q r a b u w s t T E F Z d n m l A D X Y W L y z v c x U : ZFSet.{u}}
  {G H : Set ZFSet.{u}} {K : C.Iter f δ} {I : C.Iter f i}

/-- The inclusion between tails when the starting cut increases. -/
theorem tail_sub (h : i ⊆ j) : C.κ \ j ⊆ C.κ \ i :=
  fun _ hz ↦ ZFSet.mem_sdiff.mpr
    ⟨(ZFSet.mem_sdiff.mp hz).1, fun hi ↦ (ZFSet.mem_sdiff.mp hz).2 (h hi)⟩

/-- Restriction of a tail generic to a later cut. -/
def restrictTail (_I : C.Iter f i) (J : C.Iter f j) (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  C.sys.project (sdiff_mem C.sys.coords J.mem) H

/-- The restricted tail filter is generic for the later tail order. -/
theorem restrictTail_generic (I : C.Iter f i) (J : C.Iter f j) (h : i ⊆ j)
    (hH : IsGeneric (C.sys.tail I.mem) H) :
    IsGeneric (C.sys.tail J.mem) (restrictTail I J H) :=
  System.project_generic hH (sdiff_mem C.sys.coords J.mem) (tail_sub h)

/-- The restricted tail extension sits inside the full tail extension. -/
theorem restrictTail_subset (I : C.Iter f i) (J : C.Iter f j) (h : i ⊆ j)
    (hH : IsGeneric (C.sys.tail I.mem) H) :
    (M.extend _ (restrictTail_generic I J h hH)).carrier ⊆ (M.extend _ hH).carrier :=
  System.project_subset hH (sdiff_mem C.sys.coords J.mem) (tail_sub h)

/-- Membership in a restricted tail generic matches inclusion in the total assignment. -/
theorem mem_restrictTail_iff (I : C.Iter f i) (J : C.Iter f j) (h : i ⊆ j)
    (hH : IsGeneric (C.sys.tail I.mem) H) (hw : w ∈ (C.sys.tail J.mem).P) :
    w ∈ restrictTail I J H ↔ w ⊆ System.total hH := by
  have hH' := restrictTail_generic I J h hH
  have htot : System.total hH' = restrict (System.total hH) (C.κ \ j) :=
    System.total_project hH (sdiff_mem C.sys.coords J.mem) (tail_sub h)
  rw [System.mem_iff_sub_total hH' hw, htot]
  constructor
  · exact fun hs _ hz ↦ (mem_restrict.mp (hs hz)).1
  · intro hs z hz
    obtain ⟨a, b, rfl⟩ := (C.sys.function (System.mem_poset.mp hw).1).1 z hz
    exact pair_mem_restrict.mpr ⟨hs hz, (System.mem_poset.mp hw).2 (mem_dom.mpr ⟨b, hz⟩)⟩

/-- Possibility of an increment in a ground table compatible with a fixed tail pattern `s`. -/
def MovesTab (poolT incT s n α t : ZFSet.{u}) : Prop :=
  ∃ a ∈ apply poolT n,
    (∃ u ∈ a, ∃ p ∈ u, ∃ v ∈ a, ∃ w ∈ v, a = ZFSet.pair p w ∧ w ⊆ s) ∧
    At (apply incT (ZFSet.pair α n)) a t

/-- Every coordinate of an ordered pair sits inside an element of the pair. -/
theorem mem_pair_left {a b : ZFSet.{u}} : ∃ u ∈ ZFSet.pair a b, a ∈ u :=
  ⟨{a}, by simp [ZFSet.pair], ZFSet.mem_singleton.mpr rfl⟩

/-- The second coordinate of an ordered pair sits inside an element of the pair. -/
theorem mem_pair_right {a b : ZFSet.{u}} : ∃ v ∈ ZFSet.pair a b, b ∈ v :=
  ⟨{a, b}, by simp [ZFSet.pair], ZFSet.mem_pair.mpr (.inr rfl)⟩

/-- Possibility of an increment at some cut along the fixed tail pattern `s`. -/
def ActiveTab (poolT incT s α t : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, MovesTab poolT incT s n α t

/-- Definability of tail-restricted increments in any transitive model holding the tables. -/
theorem def_movesTab {V : Set ZFSet.{u}} [TransitiveModel V]
    {poolT incT : ZFSet.{u}} (hp : poolT ∈ V) (hi : incT ∈ V) (hs : s ∈ V) :
    Definable3 V (MovesTab poolT incT s) := by
  unfold MovesTab
  zfdef [CaptureVertices.def_app, CaptureVertices.app_mem, def_at]

/-- Definability of tail-restricted activity in any transitive model holding the tables. -/
theorem def_activeTab {V : Set ZFSet.{u}} [TransitiveModel V]
    {poolT incT : ZFSet.{u}} (hp : poolT ∈ V) (hi : incT ∈ V) (hs : s ∈ V) :
    Definable2 V (ActiveTab poolT incT s) := by
  unfold ActiveTab
  zfdef [def_movesTab hp hi hs]

/-- Package the pools and successive increments of an approximation in ground tables. -/
theorem build_tables {L : Orders M.carrier} {R : Step M.carrier} {Htable : ZFSet.{u}}
    (ha : Approx L T R Htable) :
    ∃ poolT ∈ M.carrier, ∃ incT ∈ M.carrier,
      (∀ n ∈ ZFSet.omega, apply poolT n = L.pool n) ∧
      (∀ α ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega,
        apply incT (ZFSet.pair α n) = increment L T R Htable α n) := by
  have hd₁ : Definable2 M.carrier fun n Y ↦ Y = L.pool n := by zfdef [L.def_pool]
  obtain ⟨poolA, hpa, hpool⟩ := collection_of_definable hd₁ omega_mem
    fun _ hn ↦ ⟨_, L.mem _ (trans omega_mem hn), rfl⟩
  obtain ⟨poolT, hpt, _, hpv⟩ := exists_selector_of_definable omega_mem hpa hd₁
    fun _ hn ↦ let ⟨Y, hy, he⟩ := hpool _ hn; ⟨Y, hy, he⟩
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hdom := prod_mem h1 omega_mem
  have hincm := ha.increment_mem
  have hd₂ : Definable2 M.carrier fun u Y ↦
      ∃ α ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega,
        u = ZFSet.pair α n ∧ Y = increment L T R Htable α n := by
    have h := ha.def_increment
    zfdef [h, hincm]
  obtain ⟨incA, hia, hinc⟩ := collection_of_definable hd₂ hdom fun u hu ↦ by
    obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp hu
    exact ⟨_, hincm _ (trans h1 hα) _ (trans omega_mem hn), α, hα, n, hn, rfl, rfl⟩
  obtain ⟨incT, hit, _, hiv⟩ := exists_selector_of_definable hdom hia hd₂
    fun u hu ↦ let ⟨Y, hy, he⟩ := hinc u hu; ⟨Y, hy, he⟩
  refine ⟨poolT, hpt, incT, hit, hpv, fun α hα n hn ↦ ?_⟩
  obtain ⟨α', -, n', -, he, hy⟩ := hiv _ (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hy

/-- Characterization of `MovesTab` using the portion of the increment at the restricted tail. -/
theorem movesTab_iff_portion (I : C.Iter f i) {h : Cuts M.carrier i δ x} {R : Step M.carrier}
    {Htable poolT incT α : ZFSet.{u}} (hH : IsGeneric (C.sys.tail I.mem) H)
    (hp : ∀ n ∈ ZFSet.omega, apply poolT n = (orders K h).pool n)
    (hi : ∀ α ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega,
      apply incT (ZFSet.pair α n) = increment (orders K h) T R Htable α n)
    (hα : α ∈ aleph1In M.carrier) (hn : n ∈ ZFSet.omega) (ht : t ∈ T) :
    let J := K.stage (apply x n) (h.inside n hn)
    let Hn := restrictTail I J H
    MovesTab poolT incT (System.total hH) n α t ↔
      ∃ p ∈ J.poset.P,
        At (portion J.poset Hn T (increment (orders K h) T R Htable α n)) p t := by
  intro J Hn
  have hsub : i ⊆ apply x n := h.lower hn
  have hHn := restrictTail_generic I J hsub hH
  rw [MovesTab, hp n hn, (orders K h).eq n hn, hi α hα n hn]
  constructor
  · rintro ⟨a, ha, ⟨_, -, p, -, _, -, w, -, rfl, hws⟩, hat⟩
    obtain ⟨_, hp', _, hw', he⟩ := ZFSet.mem_prod.mp ha
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨p, hp', at_portion.mpr ⟨hp', ht, w,
      (mem_restrictTail_iff I J hsub hH hw').mpr hws, hat⟩⟩
  · rintro ⟨p, hp', hat⟩
    obtain ⟨-, -, w, hw, hpw⟩ := at_portion.mp hat
    obtain ⟨u, hu, hpu⟩ := mem_pair_left (a := p) (b := w)
    obtain ⟨v, hv, hwv⟩ := mem_pair_right (a := p) (b := w)
    exact ⟨ZFSet.pair p w, ZFSet.pair_mem_prod.mpr ⟨hp', hHn.subset hw⟩,
      ⟨u, hu, p, hpu, v, hv, w, hwv, rfl,
        (mem_restrictTail_iff I J hsub hH (hHn.subset hw)).mp hw⟩, hpw⟩

/-- At a fixed cut, tail-restricted increments are eventually thin in the tail extension. -/
theorem thin_movesTab (I : C.Iter f i) {h : Cuts M.carrier i δ x} {R : Step M.carrier}
    {Htable poolT incT : ZFSet.{u}}
    (hreg : Regular (orders K h) X m R Htable)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hl : l ∈ ZFSet.omega)
    (hI : Safe I) (hH : IsGeneric (C.sys.tail I.mem) H)
    (hp : ∀ n ∈ ZFSet.omega, apply poolT n = (orders K h).pool n)
    (hi : ∀ α ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega,
      apply incT (ZFSet.pair α n) = increment (orders K h) (tuples M.carrier X m) R Htable α n)
    (hi_mem : incT ∈ M.carrier)
    (hn : n ∈ ZFSet.omega)
    (hJ : Safe (K.stage (apply x n) (h.inside n hn)))
    (htrace : ∀ G, ∀ hg : IsGeneric (K.stage (apply x n) (h.inside n hn)).augmented G,
      TraceCCC (M.extend _ hg).carrier X)
    {g : ZFSet.{u}} (hf : Map (M.extend _ hH).carrier X m l g) :
    EventuallyThin (M.extend _ hH).carrier X l fun α t ↦
      MovesTab poolT incT (System.total hH) n α (apply g t) := by
  let J := K.stage (apply x n) (h.inside n hn)
  let Hn := restrictTail I J H
  have hsub : i ⊆ apply x n := h.lower hn
  have hHn := restrictTail_generic I J hsub hH
  let Wn := M.extend _ hHn
  let W := M.extend _ hH
  have hfixI : FixedCounts M.carrier W.carrier := hI.prepared.fixed hH
  have hfixJ : FixedCounts M.carrier Wn.carrier := hJ.prepared.fixed hHn
  have hvJ : M.carrier ⊆ Wn.carrier := hfixJ.sub
  have hfM : Map M.carrier X m l g := old_map hfixI.sub hx hm hl hf
  have hfWn : Map Wn.carrier X m l g := hfM.mono hvJ hx hm hl
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  have hT_Wn := hvJ hT
  have ha_mem : ∀ α ∈ Wn.carrier,
      portion J.poset Hn (tuples M.carrier X m) (apply incT (ZFSet.pair α n)) ∈ Wn.carrier := by
    intro α hα
    have hgn : genericSet (C.sys.tail J.mem) Hn ∈ Wn.carrier :=
      genericSet_mem_genericExtension _ hHn.toIsFilter
    have hnv : n ∈ Wn.carrier := hvJ (trans omega_mem hn)
    have hinc : apply incT (ZFSet.pair α n) ∈ Wn.carrier :=
      apply_mem (hvJ hi_mem) (pair_mem hα hnv)
    have hd : Definable2 Wn.carrier fun p t ↦
        ∃ w ∈ genericSet (C.sys.tail J.mem) Hn,
          At (apply incT (ZFSet.pair α n)) (ZFSet.pair p w) t := by zfdef [def_at]
    have hd' : Definable2 Wn.carrier fun p t ↦
        ∃ w ∈ Hn, At (apply incT (ZFSet.pair α n)) (ZFSet.pair p w) t :=
      hd.of_iff fun _ _ ↦ exists_congr fun _ ↦ and_congr_left' (mem_genericSet hHn.subset)
    exact pairSep_mem hd' (hvJ J.poset.P_mem) hT_Wn
  have ha_def : Definable2 Wn.carrier fun E α ↦
      E = portion J.poset Hn (tuples M.carrier X m) (apply incT (ZFSet.pair α n)) := by
    have hgn : genericSet (C.sys.tail J.mem) Hn ∈ Wn.carrier :=
      genericSet_mem_genericExtension _ hHn.toIsFilter
    have hnv : n ∈ Wn.carrier := hvJ (trans omega_mem hn)
    have hP : J.poset.P ∈ Wn.carrier := hvJ J.poset.P_mem
    have hin : incT ∈ Wn.carrier := hvJ hi_mem
    have hd : Definable2 Wn.carrier fun E α ↦ ∀ z ∈ Wn.carrier, z ∈ E ↔
        ∃ p ∈ J.poset.P, ∃ t ∈ tuples M.carrier X m, z = ZFSet.pair p t ∧
          ∃ w ∈ genericSet (C.sys.tail J.mem) Hn,
            At (apply incT (ZFSet.pair α n)) (ZFSet.pair p w) t := by
      zfdef [CaptureVertices.def_app, CaptureVertices.app_mem, def_at]
    refine hd.of_iff fun ρ hρ ↦ ?_
    change _ ↔ ρ 0 = portion J.poset Hn (tuples M.carrier X m) (apply incT (ZFSet.pair (ρ 1) n))
    rw [internal_ext (hρ 0) (ha_mem (ρ 1) (hρ 1))]
    exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl (by
      rw [portion, ZFSet.mem_pairSep]
      exact exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_left' (mem_genericSet hHn.subset))
  have h1eq : aleph1In Wn.carrier = aleph1In M.carrier := hfixJ.aleph1
  have ha_borel : ∀ α ∈ aleph1In Wn.carrier,
      Borel (J.poset.lift hvJ) X m
        (portion J.poset Hn (tuples M.carrier X m) (apply incT (ZFSet.pair α n))) := by
    intro α hα
    rw [h1eq] at hα
    rw [hi α hα n hn]
    have hb := hreg.borel_increment hα hn
    rw [Borel, tuples_ext hvJ hx hm, cylinders_ext hvJ hx hm]
    exact portion_named hHn (cylinders_basis hx (trans omega_mem hm)) hb
  have hdisj : ∀ G, IsGeneric (J.poset.lift hvJ) G →
      ∀ α ∈ aleph1In Wn.carrier, ∀ β ∈ aleph1In Wn.carrier,
      ∀ t ∈ tuples Wn.carrier X m,
      Happens (portion J.poset Hn (tuples M.carrier X m) (apply incT (ZFSet.pair α n))) G t →
      Happens (portion J.poset Hn (tuples M.carrier X m) (apply incT (ZFSet.pair β n))) G t →
      α = β := by
    intro G hG α hα β hβ t ht ha hb
    rw [h1eq] at hα hβ
    rw [hi α hα n hn] at ha
    rw [hi β hβ n hn] at hb
    have htM : t ∈ tuples M.carrier X m := by rwa [← tuples_ext hvJ hx hm]
    have hG' := generic_ground hG
    rw [happens_portion hG'.toIsFilter htM] at ha hb
    exact hreg.disjoint hn (swap_joint hHn hG) hα hβ htM ha hb
  have htr : ∀ G, ∀ hg : IsGeneric (J.poset.lift hvJ) G, TraceCCC (Wn.extend _ hg).carrier X := by
    intro G hg
    have hccc := htrace (joint G Hn) (swap_joint hHn hg)
    have hme : M.extend J.augmented (swap_joint hHn hg) = Wn.extend (J.poset.lift hvJ) hg :=
      model_eq (swap_extension hHn hg)
    exact (congrArg (fun N : CTM.{u} ↦ TraceCCC N.carrier X) hme).mp hccc
  have hthin := hfWn.thin (hvJ hx) hm hl (hJ.stays hHn) htr ha_def ha_mem ha_borel hdisj
  obtain ⟨β, hβ, hh⟩ := hthin
  rw [h1eq] at hβ
  refine ⟨β, hfixI.aleph1.symm ▸ hβ, fun α hα hba ↦ ?_⟩
  rw [hfixI.aleph1] at hα
  have hWn : Thin Wn.carrier X l fun t ↦
      ∃ p ∈ J.poset.P,
        At (portion J.poset Hn (tuples M.carrier X m) (apply incT (ZFSet.pair α n))) p
          (apply g t) :=
    hh α (h1eq.symm ▸ hα) hba
  have hM := thin_down hfixJ hx hl hWn
  have hW := thin_up hfixI hx hl hM
  obtain ⟨D, hD, hDs, hDc, hDa⟩ := hW
  refine ⟨D, hD, hDs, hDc, fun t ht hd ha hm' ↦ ?_⟩
  have htM : t ∈ tuples M.carrier X l := by rwa [← tuples_ext hfixI.sub hx hl]
  have hft : apply g t ∈ tuples M.carrier X m := apply_mem_codomain hfM.func htM
  have hm'' := (movesTab_iff_portion I hH hp hi hα hn hft).mp hm'
  rw [← hi α hα n hn] at hm''
  obtain ⟨p, hp', hat⟩ := hm''
  exact hDa t ht hd ha ⟨p, hp', hat⟩

/-- At a fixed tail generic, activity at all cuts combined is eventually thin. -/
theorem thin_activeTab (I : C.Iter f i) {h : Cuts M.carrier i δ x} {R : Step M.carrier}
    {Htable poolT incT : ZFSet.{u}}
    (hreg : Regular (orders K h) X m R Htable)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hl : l ∈ ZFSet.omega)
    (hI : Safe I) (hH : IsGeneric (C.sys.tail I.mem) H)
    (hp : ∀ n ∈ ZFSet.omega, apply poolT n = (orders K h).pool n)
    (hi : ∀ α ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega,
      apply incT (ZFSet.pair α n) = increment (orders K h) (tuples M.carrier X m) R Htable α n)
    (hp_mem : poolT ∈ M.carrier) (hi_mem : incT ∈ M.carrier)
    (hJ : ∀ n, ∀ hn : n ∈ ZFSet.omega, Safe (K.stage (apply x n) (h.inside n hn)))
    (htrace : ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ G,
      ∀ hg : IsGeneric (K.stage (apply x n) (h.inside n hn)).augmented G,
      TraceCCC (M.extend _ hg).carrier X)
    {g : ZFSet.{u}} (hf : Map (M.extend _ hH).carrier X m l g) :
    EventuallyThin (M.extend _ hH).carrier X l fun α t ↦
      ActiveTab poolT incT (System.total hH) α (apply g t) := by
  have hfix := hI.prepared.fixed hH
  have hd : Definable3 (M.extend _ hH).carrier fun n α t ↦
      MovesTab poolT incT (System.total hH) n α (apply g t) := by
    have h1 := hfix.sub hp_mem
    have h2 := hfix.sub hi_mem
    have h3 := System.total_mem hH
    have h4 := hf.mem
    zfdef [def_movesTab h1 h2 h3, CaptureVertices.def_app, CaptureVertices.app_mem]
  exact CaptureRank.union (hfix.sub hx) (trans omega_mem hl) omega_mem isCountableIn_omega hd
    fun n hn ↦ thin_movesTab I hreg hx hm hl hI hH hp hi hi_mem hn (hJ n hn) (htrace n hn) hf

end TopologyByExample.Forcing.CaptureWideModels
