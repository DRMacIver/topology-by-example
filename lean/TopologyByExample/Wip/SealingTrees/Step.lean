/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.SealingTrees.Reach

/-!
# One step in an elementary submodel

Let `K` be a countable elementary submodel of height `δ`. We assume that there is a relation `h`
with finite sections which bounds the first predecessors in `δ` of all nodes `t`: for each node `t`
there is `e < δ` such that either all predecessors of `t` in `δ` belong to `e`, or for each `a < δ`
which is not in `e` some predecessor of `t` outside `a` belongs to the finite section `h(a)`. Such a
relation comes from a function which dominates the functions of a model containing the tree.

If a set `D` of conditions in `K` is reachable below a condition `p` in `K`, then some `q ≤ p` in
`D ∩ K` keeps finitely many given colours free at all nodes for which the height of `p` is large
enough in this sense.

* `Fits`, `IsBound`: the assumption on `h`;
* `Rich`, `exists_rich`: the closure properties of `K` which we use;
* `Rich.exists_step`: the step.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.SealingTree

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A D E K a b c d e h p q r s t u v n x y θ δ : ZFSet.{u}}

/-- From `e` on, the relation `h` bounds the first predecessors of `t` in `δ`. -/
def Fits (T δ h t e : ZFSet.{u}) : Prop :=
  (∀ s, LeT T s t → s ∈ δ → s ∈ e) ∨
    ∀ a ∈ δ, e ⊆ a → ∃ s, ZFSet.pair a s ∈ h ∧ s ∉ a ∧ LeT T s t

theorem Fits.mono (h' : Fits T δ h t d) (hs : d ⊆ e) : Fits T δ h t e :=
  h'.imp (fun h s h1 h2 ↦ hs (h s h1 h2)) fun h a ha hea ↦ h a ha fun _ hx ↦ hea (hs hx)

theorem definable_fits (hT : T ∈ V) (hδ : δ ∈ V) (hh : h ∈ V) : Definable2 V (Fits T δ h) := by
  have h' : Definable2 V fun t e ↦ (∀ s ∈ V, LeT T s t → s ∈ δ → s ∈ e) ∨
      ∀ a ∈ δ, e ⊆ a → ∃ s ∈ V, ZFSet.pair a s ∈ h ∧ s ∉ a ∧ LeT T s t := by
    tvdef [definable_leT hT]
  refine h'.of_iff fun ρ _ ↦ or_congr ⟨fun h s h1 h2 ↦ h s (TransitiveModel.trans hδ h2) h1 h2,
    fun h s _ ↦ h s⟩ (forall₂_congr fun a _ ↦ imp_congr_right fun _ ↦
      ⟨fun ⟨s, _, hs⟩ ↦ ⟨s, hs⟩, fun ⟨s, hs⟩ ↦ ⟨s, snd_mem hh hs.1, hs⟩⟩)

/-- The relation `h` has finite sections and bounds the first predecessors of all nodes. -/
structure IsBound (V : Set ZFSet.{u}) [TransitiveModel V] (T δ h : ZFSet.{u}) : Prop where
  /-- The relation belongs to the model. -/
  mem : h ∈ V
  /-- The sections are contained in `δ`. -/
  sub : ∀ {a s : ZFSet.{u}}, ZFSet.pair a s ∈ h → s ∈ δ
  /-- The sections are finite. -/
  finite : ∀ a, {s | ZFSet.pair a s ∈ h}.Finite
  /-- Each node is bounded from some `e` on. -/
  fits : ∀ t ∈ aleph1In V, ∃ e ∈ δ, Fits T δ h t e

/-- The colours of an extension on the nodes which already have a colour. -/
theorem IsCond.col_of_str (hp : IsCond V T A p) (hq : IsCond V T A q) (hqp : Str q p)
    (hs : s ∈ hgt p) (hn : ZFSet.pair s n ∈ col q) : ZFSet.pair s n ∈ col p := by
  obtain ⟨s', hsA, n', hnω, he, -⟩ := hq.colouring.pairs _ hn
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨m, hm, hsm⟩ := hp.colouring.total s hsA hs
  exact hq.colouring.unique s hsA m hm n hnω (hqp.1 hsm) hn ▸ hsm

/-- The closure properties of an elementary submodel which are used for the sealing poset. -/
structure Rich (V : Set ZFSet.{u}) [TransitiveModel V] (T A θ K : ZFSet.{u}) : Prop where
  /-- The set is a countable elementary submodel. -/
  model : Model V θ K
  /-- The submodel contains the first uncountable cardinal. -/
  aleph1 : aleph1In V ∈ K
  /-- The ordinals for reachable sets are in the submodel. -/
  reach : ∀ D ∈ K, (∀ q ∈ D, IsCond V T A q) → ∀ p ∈ K, IsCond V T A p →
    ∀ E ∈ fins V ZFSet.omega, Reach V T D p E → ∃ a ∈ K, a ∈ aleph1In V ∧ hgt p ⊆ a ∧
      ReachAt V T D p E a
  /-- Conditions satisfying a demand are in the submodel. -/
  hit : ∀ D ∈ K, (∀ q ∈ D, IsCond V T A q) → ∀ p ∈ K, IsCond V T A p → ∀ a ∈ K,
    a ∈ aleph1In V → ∀ u ∈ K, u ∈ Dem V → (∃ q ∈ D, Str q p ∧ hgt q ⊆ a ∧ Avoid T (col q) u) →
      ∃ q ∈ K, q ∈ D ∧ Str q p ∧ hgt q ⊆ a ∧ Avoid T (col q) u
  /-- Taller conditions are in the submodel. -/
  taller : ∀ p ∈ K, IsCond V T A p → ∀ E ∈ fins V ZFSet.omega, ∀ a ∈ K, a ∈ aleph1In V →
    ∃ q ∈ K, IsCond V T A q ∧ Str q p ∧ a ⊆ hgt q ∧
      ∀ t ∈ aleph1In V, ∀ n ∈ E, Fre T (col p) t n → Fre T (col q) t n

theorem Rich.fin_omega_mem (hK : Rich V T A θ K) (hE : E ∈ fins V ZFSet.omega) : E ∈ K := by
  obtain ⟨h1, h2⟩ := (mem_fin omega_mem).mp hE
  exact hK.model.finite_mem hK.aleph1 h2 fun n hn ↦ hK.model.countable_subset
    (hK.model.omega_mem hK.aleph1) isCountableIn_omega (h1 hn)

theorem definable_reachAt (hT : T ∈ V) (hE : E ∈ V) : Definable3 V fun D p a ↦
    ReachAt V T D p E a := by
  have hD := dem_mem (V := V)
  unfold ReachAt
  tvdef [defTerm_col, defTerm_hgt, definable_str, definable_avoid hT]

/-- The elementary submodels which contain a certain set have these closure properties. -/
theorem exists_rich (hT : IsTree V T A) :
    ∃ M ∈ V, ∀ θ K, Model V θ K → M ∈ K → Rich V T A θ K := by
  have hA := hT.A_mem
  have hC := conds_mem hT.T_mem hA
  have hPC := powersetIn_mem hC
  have hFω := fin_mem (V := V) omega_mem
  have hD := dem_mem (V := V)
  have hΩ := aleph1In_mem (M := V)
  have hav := definable_avoid hT.T_mem
  have hco := definable_isCond hT.T_mem hA
  let R₁ (x a : ZFSet.{u}) := ∃ D ∈ V, ∃ p ∈ V, ∃ E ∈ V, x = ZFSet.pair D (ZFSet.pair p E) ∧
    hgt p ⊆ a ∧ ∀ u ∈ Dem V, (∀ v ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair v n ∈ u →
      v ∉ a ∧ n ∈ E) → Avoid T (col p) u → ∃ q ∈ D, Str q p ∧ hgt q ⊆ a ∧ Avoid T (col q) u
  let R₂ (x q : ZFSet.{u}) := ∃ D ∈ V, ∃ p ∈ V, ∃ a ∈ V, ∃ u ∈ V,
    x = ZFSet.pair (ZFSet.pair D p) (ZFSet.pair a u) ∧ q ∈ D ∧ Str q p ∧ hgt q ⊆ a ∧
      Avoid T (col q) u
  let R₃ (x q : ZFSet.{u}) := ∃ p ∈ V, ∃ E ∈ V, ∃ a ∈ V, x = ZFSet.pair p (ZFSet.pair E a) ∧
    IsCond V T A q ∧ Str q p ∧ a ⊆ hgt q ∧
      ∀ t ∈ aleph1In V, ∀ n ∈ E, Fre T (col p) t n → Fre T (col q) t n
  have hR₁ : Definable2 V R₁ := by tvdef [defTerm_col, defTerm_hgt, definable_str, hav]
  have hR₂ : Definable2 V R₂ := by tvdef [defTerm_col, defTerm_hgt, definable_str, hav]
  have hR₃ : Definable2 V R₃ := by
    tvdef [defTerm_col, defTerm_hgt, definable_str, hco, definable_fre hT.T_mem]
  let C := conds V T A
  let X₁ := ZFSet.prod (powersetIn V C) (ZFSet.prod C (fins V ZFSet.omega))
  let X₂ := ZFSet.prod (ZFSet.prod (powersetIn V C) C) (ZFSet.prod (aleph1In V) (Dem V))
  let X₃ := ZFSet.prod C (ZFSet.prod (fins V ZFSet.omega) (aleph1In V))
  have hX₁ : X₁ ∈ V := prod_mem hPC (prod_mem hC hFω)
  have hX₂ : X₂ ∈ V := prod_mem (prod_mem hPC hC) (prod_mem hΩ hD)
  have hX₃ : X₃ ∈ V := prod_mem hC (prod_mem hFω hΩ)
  refine ⟨ZFSet.pair (ZFSet.pair (aleph1In V) C) (ZFSet.pair (ZFSet.pairSep R₁ X₁ (aleph1In V))
    (ZFSet.pair (ZFSet.pairSep R₂ X₂ C) (ZFSet.pairSep R₃ X₃ C))),
    pair_mem (pair_mem hΩ hC) (pair_mem (pairSep_mem hR₁ hX₁ hΩ) (pair_mem
      (pairSep_mem hR₂ hX₂ hC) (pairSep_mem hR₃ hX₃ hC))), fun θ K hK hM ↦ ?_⟩
  obtain ⟨h1, h2⟩ := hK.unpair hM
  obtain ⟨hΩK, hCK⟩ := hK.unpair h1
  obtain ⟨m₁, h2⟩ := hK.unpair h2
  obtain ⟨m₂, m₃⟩ := hK.unpair h2
  have hsub {D : ZFSet.{u}} (hDK : D ∈ K) (hD : ∀ q ∈ D, IsCond V T A q) : D ∈ powersetIn V C :=
    (mem_powersetIn hC).mpr ⟨hK.trans hDK, fun q hq ↦ (mem_conds hA).mpr (hD q hq)⟩
  have hEK {E : ZFSet.{u}} (hE : E ∈ fins V ZFSet.omega) : E ∈ K := by
    obtain ⟨h1, h2⟩ := (mem_fin omega_mem).mp hE
    exact hK.finite_mem hΩK h2 fun n hn ↦ hK.countable_subset (hK.omega_mem hΩK)
      isCountableIn_omega (h1 hn)
  refine ⟨hK, hΩK, fun D hDK hD p hpK hp E hE ⟨a, ha, hr⟩ ↦ ?_,
    fun D hDK hD p hpK hp a haK ha u huK hu ⟨q, hq, h⟩ ↦ ?_, fun p hpK hp E hE a haK ha ↦ ?_⟩
  · obtain ⟨b, hb, hpb, hab⟩ := exists_above hp.hgt_mem ha
    have ho := isOrdinal_aleph1In.mem hb
    obtain ⟨a', haK', ha', D', -, p', -, E', -, he, h1, h2⟩ := hK.pick_rel hΩK m₁
      (hK.pair hDK (hK.pair hpK (hEK hE))) (ZFSet.pair_mem_prod.mpr ⟨hsub hDK hD,
        ZFSet.pair_mem_prod.mpr ⟨(mem_conds hA).mpr hp, hE⟩⟩) ⟨b, hb, D, hK.trans hDK, p,
          hK.trans hpK, E, hK.trans (hEK hE), rfl, ho.isTransitive _ hpb,
            hr.mono (ho.isTransitive _ hab)⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨a', haK', ha', h1, h2⟩
  · obtain ⟨q', hqK, -, D', -, p', -, a', -, u', -, he, h⟩ := hK.pick_rel hCK m₂
      (hK.pair (hK.pair hDK hpK) (hK.pair haK huK)) (ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hsub hDK hD, (mem_conds hA).mpr hp⟩,
          ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩⟩) ⟨q, (mem_conds hA).mpr (hD q hq), D, hK.trans hDK, p,
            hK.trans hpK, a, hK.trans haK, u, hK.trans huK, rfl, hq, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨q', hqK, h⟩
  · obtain ⟨q, hq, hqp, -, haq, hf⟩ := exists_taller hT hp hE ha
    obtain ⟨q', hqK, -, p', -, E', -, a', -, he, h⟩ := hK.pick_rel hCK m₃
      (hK.pair hpK (hK.pair (hEK hE) haK)) (ZFSet.pair_mem_prod.mpr ⟨(mem_conds hA).mpr hp,
        ZFSet.pair_mem_prod.mpr ⟨hE, ha⟩⟩) ⟨q, (mem_conds hA).mpr hq, p, hK.trans hpK, E,
          hK.trans (hEK hE), a, hK.trans haK, rfl, hq, hqp, haq, fun t _ ↦ hf t⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨q', hqK, h⟩

/-- **The step.** A reachable set in the submodel has a member in the submodel which keeps finitely
many colours free. -/
theorem Rich.exists_step (hK : Rich V T A θ K) (hT : IsTree V T A)
    (hh : IsBound V T (Model.height V K) h) (hDK : D ∈ K) (hD : ∀ q ∈ D, IsCond V T A q)
    (hpK : p ∈ K) (hp : IsCond V T A p) (hE : E ∈ fins V ZFSet.omega) (hr : Reach V T D p E) :
    ∃ q ∈ K, q ∈ D ∧ Str q p ∧ ∀ t ∈ aleph1In V, Fits T (Model.height V K) h t (hgt p) →
      ∀ n ∈ E, Fre T (col p) t n → Fre T (col q) t n := by
  have hδ := hK.model.height_mem
  obtain ⟨a, haK, ha, hpa, hra⟩ := hK.reach D hDK hD p hpK hp E hE hr
  have haδ : a ∈ Model.height V K := ZFSet.mem_inter.mpr ⟨haK, ha⟩
  have hEs := ((mem_fin omega_mem).mp hE).1
  have hEf := ((mem_fin omega_mem).mp hE).2
  let u := ZFSet.sep (fun z ↦ ∃ s n, z = ZFSet.pair s n ∧ ZFSet.pair a s ∈ h ∧ s ∉ a ∧ n ∈ E ∧
    Fre T (col p) s n) (ZFSet.prod (aleph1In V) ZFSet.omega)
  have hu {s n : ZFSet.{u}} : ZFSet.pair s n ∈ u ↔ ZFSet.pair a s ∈ h ∧ s ∉ a ∧ n ∈ E ∧
      Fre T (col p) s n := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, s', n', he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨mem_aleph1 hδ (hh.sub h.1), hEs h.2.2.1⟩,
        s, n, rfl, h⟩
  have huf : {z | z ∈ u}.Finite := by
    refine (Set.Finite.image2 ZFSet.pair (hh.finite a) hEf).subset fun z hz ↦ ?_
    obtain ⟨-, s, n, rfl, h1, -, h2, -⟩ := ZFSet.mem_sep.mp hz
    exact ⟨s, h1, n, h2, rfl⟩
  have hud : u ∈ Dem V := mem_dem.mpr ⟨ZFSet.sep_subset, huf⟩
  have huK : u ∈ K := hK.model.finite_mem haK huf fun z hz ↦ by
    obtain ⟨-, s, n, rfl, h1, -, h2, -⟩ := ZFSet.mem_sep.mp hz
    exact hK.model.pair (ZFSet.mem_inter.mp (hh.sub h1)).1 (hK.model.countable_subset
      (hK.model.omega_mem haK) isCountableIn_omega (hEs h2))
  obtain ⟨q, hqK, hqD, hqp, hqa, hqu⟩ := hK.hit D hDK hD p hpK hp a haK ha u huK hud
    (hra u hud (fun v _ n _ hn ↦ ⟨(hu.mp hn).2.1, (hu.mp hn).2.2.1⟩)
      (avoid_iff.mpr fun v n hn ↦ (hu.mp hn).2.2.2))
  have hq := hD q hqD
  refine ⟨q, hqK, hqD, hqp, fun t ht hfit n hn hf ↦ ?_⟩
  rcases hfit with hfit | hfit
  · intro r hrt hrn
    obtain ⟨r', -, n', -, he, hrq⟩ := hq.colouring.pairs _ hrn
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hrp := hfit r (.inr hrt) (mem_of_mem hδ (hqa hrq) haδ)
    exact hf r hrt (hp.col_of_str hq hqp hrp hrn)
  · obtain ⟨s, has, hsa, hst⟩ := hfit a haδ hpa
    have h1 : Fre T (col p) s n := (fre_congr hT hp.hgt_mem hp.colouring.pairs
      (fun h ↦ hsa (hpa h)) hst).mpr hf
    exact (fre_congr hT hq.hgt_mem hq.colouring.pairs (fun h ↦ hsa (hqa h)) hst).mp
      (avoid_iff.mp hqu s n (hu.mpr ⟨has, hsa, hn, h1⟩))

end TopologyByExample.Forcing.SealingTree
