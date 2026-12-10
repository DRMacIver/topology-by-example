/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Topology.LocalAtTarget
import Mathlib.Topology.MetricSpace.Closeds
import Mathlib.Topology.Sets.VietorisTopology
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.Separation.Regular
import Mathlib.Topology.Connected.Basic
import Mathlib.Order.Zorn

/-!
# Monotone and open images of semi-Kelley continua

J. J. Charatonik and W. J. Charatonik asked whether these maps preserve the semi-Kelley
property in Problem G38 of Pearl, *Problems from Topology Proceedings*, p. 34.
L. Fernández and I. Puga answered both questions affirmatively in *On semi-Kelley continua*,
Houston J. Math. 45 (2019), 307–315. A. Illanes, *Semi-Kelley continua*, Colloq. Math. 163
(2021), 53–69, gives an endpoint characterization and a more general preservation theorem.

For a continuum irreducible between two points, at least one of two prescribed sequences
converging to the endpoints must admit approximating continua. A failure yields incomparable
maximal limits by compactness of the hyperspace. Conversely, given incomparable maximal
limits, join one point from each difference by an irreducible continuum. A successful
approximation through either endpoint would enlarge the corresponding maximal limit.

For monotone maps the full inverse image of the target continuum is connected. For open
maps each component of the inverse image maps onto the continuum, and openness gives lifts
near specified endpoints. In either case an irreducible continuum in the domain projects
onto the irreducible continuum in the range, transferring the endpoint property.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Topology TopologicalSpace Function Filter Set Metric

namespace TopologyByExample.OpenProblems.Solutions.SemiKelley

variable {X Y : Type} [MetricSpace X] [CompactSpace X]
private abbrev NC (X : Type) [TopologicalSpace X] := NonemptyCompacts X
private abbrev C (X : Type) [TopologicalSpace X] := {K : NC X // IsConnected (K : Set X)}

omit [CompactSpace X] in
private theorem isClosed_connected : IsClosed {K : NC X | IsConnected (K : Set X)} := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro K hK
  have hn : ¬IsPreconnected (K : Set X) := fun h ↦ hK ⟨K.nonempty, h⟩
  rw [isPreconnected_closed_iff] at hn
  push Not at hn
  obtain ⟨A, B, hA, hB, hm, ha, hb, hab⟩ := hn
  have hdis : Disjoint ((K : Set X) ∩ A) ((K : Set X) ∩ B) := by
    apply disjoint_left.2
    exact fun x ⟨hx, hxA⟩ ⟨_, hxB⟩ ↦ (eq_empty_iff_forall_notMem.1 hab x) ⟨hx, hxA, hxB⟩
  obtain ⟨U, V, hU, hV, hu, hv, hd⟩ := normal_separation (K.isCompact.isClosed.inter hA)
    (K.isCompact.isClosed.inter hB) hdis
  have hsub : (K : Set X) ⊆ U ∪ V := fun x hx ↦
    (hm hx).elim (fun ha ↦ Or.inl (hu ⟨hx, ha⟩)) (fun hb ↦ Or.inr (hv ⟨hx, hb⟩))
  obtain ⟨a, ha1, ha2⟩ := ha
  obtain ⟨b, hb1, hb2⟩ := hb
  filter_upwards [(NonemptyCompacts.isOpen_subsets_of_isOpen (hU.union hV)).mem_nhds hsub,
    (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hU).mem_nhds
      (x := K) ⟨a, ha1, hu ⟨ha1, ha2⟩⟩,
    (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hV).mem_nhds
      (x := K) ⟨b, hb1, hv ⟨hb1, hb2⟩⟩] with L hL hU' hV'
  intro hc
  obtain ⟨z, _, hz⟩ := hc.2 U V hU hV hL hU' hV'
  exact hd.notMem_of_mem_left hz.1 hz.2

private instance : CompactSpace (C X) := isCompact_iff_compactSpace.1 isClosed_connected.isCompact

private def toCat (K : C X) : SubcontinuumHyperspace X :=
  ⟨⟨K.val, K.val.isCompact.isClosed, K.val.nonempty⟩, K.property⟩

private def fromCat (K : SubcontinuumHyperspace X) : C X :=
  ⟨⟨⟨K.val.val, K.val.property.1.isCompact⟩, K.val.property.2⟩, K.property⟩

omit [CompactSpace X] in
private theorem cont_toCat : Continuous (toCat (X := X)) := by
  apply continuous_induced_rng.2
  apply continuous_generateFrom_iff.2
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · exact (NonemptyCompacts.isOpen_subsets_of_isOpen hU).preimage continuous_subtypeVal
  · exact (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hU).preimage continuous_subtypeVal

private theorem cont_fromCat : Continuous (fromCat (X := X)) := by
  apply continuous_induced_rng.2
  let _ := TopologicalSpace.vietoris X
  apply NonemptyCompacts.isEmbedding_coe.continuous_iff.2
  apply continuous_generateFrom_iff.2
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · have : IsOpen {k : VietorisHyperspace X | k.val ⊆ U} :=
      TopologicalSpace.GenerateOpen.basic _ (Or.inl ⟨U, hU, rfl⟩)
    exact this.preimage continuous_subtypeVal
  · have : IsOpen {k : VietorisHyperspace X | (k.val ∩ U).Nonempty} :=
      TopologicalSpace.GenerateOpen.basic _ (Or.inr ⟨U, hU, rfl⟩)
    exact this.preimage continuous_subtypeVal

private def homeo : C X ≃ₜ SubcontinuumHyperspace X where
  toFun := toCat
  invFun := fromCat
  left_inv := fun _ ↦ rfl
  right_inv := fun _ ↦ rfl
  continuous_toFun := cont_toCat
  continuous_invFun := cont_fromCat

/-- Every element of a compact set in a poset with closed upper cones lies below a maximal one. -/
private theorem compact_max {P : Type} [PartialOrder P] [TopologicalSpace P] [ClosedIciTopology P]
    {S : Set P} (hc : IsCompact S) {x : P} (hx : x ∈ S) : ∃ y, x ≤ y ∧ Maximal (· ∈ S) y := by
  classical
  apply zorn_le_nonempty₀ S _ x hx
  intro c hcs hch z hz
  let A (p : c) := Ici p.val
  obtain ⟨ub, hubs, h⟩ := hc.inter_iInter_nonempty A (fun _ ↦ isClosed_Ici) (by
    intro J
    have aux : ∃ w ∈ c, ∀ p ∈ J, p.val ≤ w := by
      induction J using Finset.induction_on with
      | empty => exact ⟨z, hz, by simp⟩
      | @insert i J _ ih =>
        obtain ⟨v, hv, hv'⟩ := ih
        obtain ⟨w, hw, h1, h2⟩ := hch.directedOn i.val i.property v hv
        exact ⟨w, hw, fun p hp ↦ (Finset.mem_insert.1 hp).elim
          (fun e ↦ e ▸ h1) (fun hl ↦ (hv' p hl).trans h2)⟩
    obtain ⟨w, hw, hw'⟩ := aux
    exact ⟨w, hcs hw, mem_iInter₂.2 hw'⟩)
  exact ⟨ub, hubs, fun z hz ↦ mem_iInter.1 h ⟨z, hz⟩⟩

private abbrev underlying (k : C X) : Set X := k.val
private abbrev incl (k l : C X) : Prop := k.val ≤ l.val
private abbrev MaxLimit (K M : C X) : Prop :=
  incl M K ∧ ∃ s : ℕ → C X, Tendsto s atTop (𝓝 M) ∧
    ∀ s' : ℕ → C X, ∀ M' : C X, (∀ n, incl (s n) (s' n)) →
      Tendsto s' atTop (𝓝 M') → incl M' K → M' = M
private abbrev Semi (X : Type) [MetricSpace X] := ∀ K M N : C X,
  MaxLimit K M → MaxLimit K N → incl M N ∨ incl N M

private theorem semicat (hm : IsMetricContinuum X) :
    PearlTopologyProceedings1.IsSemiKelleyContinuum X ↔ Semi X := by
  let e := homeo (X := X)
  have cv (s : ℕ → C X) (M : C X) : Tendsto (e ∘ s) atTop (𝓝 (e M)) ↔ Tendsto s atTop (𝓝 M) :=
    e.isEmbedding.tendsto_nhds_iff.symm
  have cv' (s : ℕ → SubcontinuumHyperspace X) (M : SubcontinuumHyperspace X) :
      Tendsto (e.symm ∘ s) atTop (𝓝 (e.symm M)) ↔ Tendsto s atTop (𝓝 M) :=
    e.symm.isEmbedding.tendsto_nhds_iff.symm
  let Q (K M : SubcontinuumHyperspace X) := (M.val.val ⊆ K.val.val ∧
    ∃ s : ℕ → SubcontinuumHyperspace X, Tendsto s atTop (𝓝 M)) ∧
    ∃ s : ℕ → SubcontinuumHyperspace X, Tendsto s atTop (𝓝 M) ∧
    ∀ s' : ℕ → SubcontinuumHyperspace X, ∀ M' : SubcontinuumHyperspace X,
      (∀ n, (s n).val.val ⊆ (s' n).val.val) → Tendsto s' atTop (𝓝 M') →
        M'.val.val ⊆ K.val.val → M' = M
  have equiv (K M : C X) : Q (e K) (e M) ↔ MaxLimit K M := by
    constructor
    · rintro ⟨⟨hMK, -⟩, s, hs, hm⟩
      refine ⟨hMK, e.symm ∘ s, (cv' ..).2 hs, fun t L ht hL hLK ↦ e.injective ?_⟩
      exact hm (e ∘ t) (e L) ht ((cv ..).2 hL) hLK
    · rintro ⟨hMK, s, hs, hm⟩
      refine ⟨⟨hMK, e ∘ s, (cv ..).2 hs⟩, e ∘ s, (cv ..).2 hs, fun t L ht hL hLK ↦ ?_⟩
      exact e.symm.injective (hm (e.symm ∘ t) (e.symm L) ht ((cv' ..).2 hL) hLK)
  exact ⟨fun h K M N hM hN ↦ h.2 (e K) (e M) (e N) ((equiv ..).2 hM) ((equiv ..).2 hN),
    fun h ↦ ⟨hm, fun K M N hM hN ↦ h (e.symm K) (e.symm M) (e.symm N)
      ((equiv ..).1 hM) ((equiv ..).1 hN)⟩⟩

private def single (p : X) : C X := ⟨{p}, isConnected_singleton⟩
omit [CompactSpace X] in
private theorem csingle : Continuous (single (X := X)) :=
  NonemptyCompacts.continuous_singleton.subtype_mk _

omit [CompactSpace X] in
private theorem cmem : IsClosed {p : X × C X | p.1 ∈ underlying p.2} :=
  NonemptyCompacts.isClosed_setOfPred_mem.preimage
    (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))

omit [CompactSpace X] in
private theorem cincl : IsClosed {p : C X × C X | incl p.1 p.2} :=
  isClosed_le (continuous_subtypeVal.comp continuous_fst)
    (continuous_subtypeVal.comp continuous_snd)

/-- Cluster limits of continua meeting arbitrarily late terms of a given sequence. -/
private def acc (a : ℕ → X) : Set (C X) :=
  ⋂ N : ℕ, closure {A | ∃ n ≥ N, a n ∈ underlying A}

omit [CompactSpace X] in
private theorem acc_iff (a : ℕ → X) (M : C X) :
    M ∈ acc a ↔ ∃ (s : ℕ → C X) (k : ℕ → ℕ), (∀ n, n ≤ k n ∧ a (k n) ∈ underlying (s n)) ∧
      Tendsto s atTop (𝓝 M) := by
  constructor
  · intro h
    obtain ⟨ε, -, hε, he⟩ := exists_seq_strictAnti_tendsto' (zero_lt_one : (0 : ℝ) < 1)
    have H n := Metric.mem_closure_iff.1 (mem_iInter.1 h n) (ε n) (hε n).1
    choose s hs hd using H
    choose k hk ha using hs
    exact ⟨s, k, fun n ↦ ⟨hk n, ha n⟩, Metric.tendsto_nhds.2 fun r hr ↦ by
      filter_upwards [he (gt_mem_nhds hr)] with n hn using
        (dist_comm M (s n) ▸ hd n).trans hn⟩
  · rintro ⟨s, k, hm, hs⟩
    apply mem_iInter.2
    intro N
    apply mem_closure_of_tendsto hs
    filter_upwards [eventually_ge_atTop N] with n hn using ⟨_, hn.trans (hm n).1, (hm n).2⟩

/-- Extend the limiting singleton to a maximal limit while retaining contact with the sequence. -/
private theorem maximal (K : C X) (p : X) (hp : p ∈ underlying K)
    (a : ℕ → X) (ha : Tendsto a atTop (𝓝 p)) : ∃ M : C X,
    MaxLimit K M ∧ p ∈ underlying M ∧ M ∈ acc a := by
  let S := {L : NC X | IsConnected (L : Set X) ∧ L ≤ K.val ∧
    ∃ h : IsConnected (L : Set X), (⟨L, h⟩ : C X) ∈ acc a}
  have accC : IsClosed (acc a) := isClosed_iInter fun _ ↦ isClosed_closure
  have clo : IsClosed S := by
    have h : S = Subtype.val '' ((acc a) ∩ {L : C X | L.val ≤ K.val}) := by
      ext x
      constructor
      · rintro ⟨hx, hk, h, hacc⟩
        exact ⟨⟨x, hx⟩, ⟨hacc, hk⟩, rfl⟩
      · rintro ⟨⟨_, hx⟩, ⟨hacc, hk⟩, rfl⟩
        exact ⟨hx, hk, hx, hacc⟩
    rw [h]
    exact (isClosed_connected.isClosedEmbedding_subtypeVal.isClosedMap _)
      (accC.inter (isClosed_le continuous_subtypeVal continuous_const))
  have h0 : (single p).val ∈ S := ⟨isConnected_singleton, singleton_subset_iff.2 hp,
    isConnected_singleton, (acc_iff ..).2 ⟨single ∘ a, id, fun n ↦ ⟨le_rfl, rfl⟩,
      csingle.continuousAt.tendsto.comp ha⟩⟩
  obtain ⟨m, hle, hm⟩ := compact_max clo.isCompact h0
  obtain ⟨_, hk, hmconn, hacc⟩ := hm.1
  let M : C X := ⟨m, hmconn⟩
  obtain ⟨s, k, hk', hs⟩ := (acc_iff a M).1 hacc
  refine ⟨M, ⟨hk, s, hs, fun s' M' hs' hM' hK ↦ ?_⟩, hle rfl, hacc⟩
  have hm' : M' ∈ acc a := (acc_iff ..).2 ⟨s', k, fun n ↦ ⟨(hk' n).1, hs' n (hk' n).2⟩, hM'⟩
  have le : incl M M' := cincl.mem_of_tendsto (hs.prodMk_nhds hM') (.of_forall hs')
  exact Subtype.ext ((hm.2 ⟨M'.property, hK, M'.property, hm'⟩ le).antisymm le)

private abbrev Irred (K : C X) (p q : X) :=
  p ∈ underlying K ∧ q ∈ underlying K ∧
    ∀ L : C X, incl L K → p ∈ underlying L → q ∈ underlying L → L = K

private theorem irred_sub (K : C X) {p q : X} (hp : p ∈ underlying K) (hq : q ∈ underlying K) :
    ∃ J : C X, incl J K ∧ Irred J p q := by
  let S : Set (NC X) :=
    {L | IsConnected (L : Set X) ∧ L ≤ K.val ∧ p ∈ (L : Set X) ∧ q ∈ (L : Set X)}
  have memc (x : X) : IsClosed {L : NC X | x ∈ (L : Set X)} :=
    NonemptyCompacts.isClosed_setOfPred_mem.preimage (continuous_const.prodMk continuous_id)
  have clo : IsClosed S := isClosed_connected.inter (isClosed_Iic.inter ((memc p).inter (memc q)))
  obtain ⟨l, hl, hm⟩ := @compact_max (NC X)ᵒᵈ _ _ _ S clo.isCompact K.val
    ⟨K.property, le_rfl, hp, hq⟩
  let J : C X := ⟨l, hm.1.1⟩
  refine ⟨J, hl, hm.1.2.2.1, hm.1.2.2.2, fun L hL hpL hqL ↦ ?_⟩
  have hL' : L.val ∈ S := ⟨L.property, hL.trans hl, hpL, hqL⟩
  exact Subtype.ext (le_antisymm hL (hm.2 hL' hL))

private abbrev Approx (a : ℕ → X) (J : C X) :=
  ∃ s : ℕ → C X, (∀ n, a n ∈ underlying (s n)) ∧ Tendsto s atTop (𝓝 J)
private abbrev Bad (a : ℕ → X) (J : C X) :=
  ∃ r > 0, ∀ n (L : C X), a n ∈ underlying L → r ≤ dist L J

/-- Failed approximation gives a subsequence uniformly separated from the target continuum. -/
private theorem not_approx {a : ℕ → X} {J : C X} (h : ¬ Approx a J) :
    ∃ k : ℕ → ℕ, Tendsto k atTop atTop ∧ Bad (a ∘ k) J := by
  have opt (n : ℕ) : ∃ L : C X, a n ∈ underlying L ∧
      ∀ M : C X, a n ∈ underlying M → dist L J ≤ dist M J := by
    let F := {L : C X | a n ∈ underlying L}
    have hc : IsClosed F := cmem.preimage (continuous_const.prodMk continuous_id)
    exact hc.isCompact.exists_isMinOn ⟨single (a n), rfl⟩
      (continuous_id.dist continuous_const).continuousOn
  choose s hs hmin using opt
  have hn : ¬ Tendsto s atTop (𝓝 J) := fun ht ↦ h ⟨s, hs, ht⟩
  rw [Metric.tendsto_atTop] at hn
  push Not at hn
  obtain ⟨r, hr, hbad⟩ := hn
  choose k hk hdist using hbad
  exact ⟨k, tendsto_atTop.2 fun N ↦ (eventually_ge_atTop N).mono fun n h ↦ h.trans (hk n),
    r, hr, fun n L hL ↦ (hdist n).trans (hmin _ _ hL)⟩

omit [CompactSpace X] in
private theorem bad_excludes {a : ℕ → X} {J M : C X} (hb : Bad a J) (hm : M ∈ acc a) :
    M ≠ J := by
  rintro rfl
  obtain ⟨r, hr, hb⟩ := hb
  obtain ⟨s, k, hh, hs⟩ := (acc_iff ..).1 hm
  obtain ⟨n, hn⟩ := (Metric.tendsto_nhds.1 hs r hr).exists
  exact hn.not_ge (hb _ _ (hh n).2)

private theorem semi_not_both_bad (h : Semi X) {p q : X} {J : C X} (hJ : Irred J p q)
    {a b : ℕ → X} (ha : Tendsto a atTop (𝓝 p)) (hb : Tendsto b atTop (𝓝 q))
    (hA : Bad a J) (hB : Bad b J) : False := by
  obtain ⟨M, hm, hp, hm'⟩ := maximal J p hJ.1 a ha
  obtain ⟨N, hn, hq, hn'⟩ := maximal J q hJ.2.1 b hb
  rcases h J M N hm hn with h | h
  · exact bad_excludes hB hn' (hJ.2.2 N hn.1 (h hp) hq)
  · exact bad_excludes hA hm' (hJ.2.2 M hm.1 hp (h hq))

private theorem semi_approx (h : Semi X) {p q : X} {J : C X} (hJ : Irred J p q)
    {a b : ℕ → X} (ha : Tendsto a atTop (𝓝 p)) (hb : Tendsto b atTop (𝓝 q)) :
    Approx a J ∨ Approx b J := by
  by_contra hn
  obtain ⟨h1, h2⟩ := not_or.1 hn
  obtain ⟨k, hk, hk'⟩ := not_approx h1
  obtain ⟨l, hl, hl'⟩ := not_approx h2
  exact semi_not_both_bad h hJ (ha.comp hk) (hb.comp hl) hk' hl'

omit [CompactSpace X] in
private theorem points_tendsto {M : C X} {s : ℕ → C X} (hs : Tendsto s atTop (𝓝 M))
    {p : X} (hp : p ∈ underlying M) :
    ∃ a : ℕ → X, (∀ n, a n ∈ underlying (s n)) ∧ Tendsto a atTop (𝓝 p) := by
  choose a ha hd using fun n ↦ (s n).val.isCompact.exists_infDist_eq_dist (s n).val.nonempty p
  refine ⟨a, ha, Metric.tendsto_nhds.2 fun r hr ↦ ?_⟩
  filter_upwards [Metric.tendsto_nhds.1 hs r hr] with n hn
  rw [dist_comm, ← hd]
  have h := infDist_le_hausdorffDist_of_mem hp
    (show hausdorffEDist (underlying M) (underlying (s n)) ≠ ⊤ from edist_ne_top M.val (s n).val)
  exact h.trans_lt (by change dist M (s n) < r; rwa [dist_comm])

private def unionC (M J : C X) (h : (underlying M ∩ underlying J).Nonempty) : C X :=
  ⟨M.val ⊔ J.val, M.property.union h J.property⟩

private theorem maximal_no_approx {K M J : C X} {p q : X} (hm : MaxLimit K M)
    (hp : p ∈ underlying M) (hpJ : p ∈ underlying J) (hq : q ∈ underlying J)
    (hqm : q ∉ underlying M) (hj : incl J K) :
    ∃ a : ℕ → X, Tendsto a atTop (𝓝 p) ∧ Bad a J := by
  obtain ⟨hMK, s, hs, hm⟩ := hm
  obtain ⟨a, ha, hat⟩ := points_tendsto hs hp
  have hbad : ¬ Approx a J := by
    rintro ⟨t, ht, htt⟩
    let u n := unionC (s n) (t n) ⟨a n, ha n, ht n⟩
    let V := unionC M J ⟨p, hp, hpJ⟩
    have hs1 : Tendsto (fun n ↦ (s n).val) atTop (𝓝 M.val) :=
      continuous_subtypeVal.continuousAt.tendsto.comp hs
    have ht1 : Tendsto (fun n ↦ (t n).val) atTop (𝓝 J.val) :=
      continuous_subtypeVal.continuousAt.tendsto.comp htt
    have hu : Tendsto u atTop (𝓝 V) := tendsto_subtype_rng.2
      (continuous_sup.continuousAt.tendsto.comp (hs1.prodMk_nhds ht1))
    have he : V = M := hm u V (fun _ ↦ le_sup_left) hu (sup_le hMK hj)
    exact hqm (he ▸ (show q ∈ underlying V from Or.inr hq))
  obtain ⟨k, hk, hb⟩ := not_approx hbad
  exact ⟨a ∘ k, hat.comp hk, hb⟩

private theorem failure {X : Type} [MetricSpace X] [CompactSpace X] (h : ¬ Semi X) :
    ∃ (J : C X) (p q : X) (a b : ℕ → X), Irred J p q ∧
    Tendsto a atTop (𝓝 p) ∧ Tendsto b atTop (𝓝 q) ∧ Bad a J ∧ Bad b J := by
  unfold Semi at h
  push Not at h
  obtain ⟨K, M, N, hm, hn, hmn, hnm⟩ := h
  obtain ⟨p, hp, hpn⟩ := Set.not_subset.1 hmn
  obtain ⟨q, hq, hqm⟩ := Set.not_subset.1 hnm
  obtain ⟨J, hj, hJ⟩ := irred_sub K (hm.1 hp) (hn.1 hq)
  obtain ⟨a, ha, hab⟩ := maximal_no_approx hm hp hJ.1 hJ.2.1 hqm hj
  obtain ⟨b, hb, hbb⟩ := maximal_no_approx hn hq hJ.2.1 hJ.1 hpn hj
  exact ⟨J, p, q, a, b, hJ, ha, hb, hab, hbb⟩

variable [MetricSpace Y] [CompactSpace Y] {f : X → Y}

private def mapC (hf : Continuous f) (L : C X) : C Y :=
  ⟨L.val.map f hf, L.property.image f hf.continuousOn⟩

omit [CompactSpace X] [CompactSpace Y] in
private theorem cmap (hf : Continuous f) : Continuous (mapC hf) :=
  (hf.nonemptyCompacts_map.comp continuous_subtypeVal).subtype_mk _

omit [CompactSpace Y] in
private theorem lift_contra (hf : Continuous f) (h : Semi X) {J : C Y} {H : C X} {p q : X}
    (hp : p ∈ underlying H) (hq : q ∈ underlying H) (hH : MapsTo f (underlying H) (underlying J))
    (hJ : Irred J (f p) (f q)) {a b : ℕ → X} (ha : Tendsto a atTop (𝓝 p))
    (hb : Tendsto b atTop (𝓝 q)) (hab : Bad (f ∘ a) J) (hbb : Bad (f ∘ b) J) : False := by
  obtain ⟨L, hle, hir⟩ := irred_sub H hp hq
  have eq : mapC hf L = J := hJ.2.2 _ (image_subset_iff.2 (fun _ hx ↦ hH (hle hx)))
    ⟨p, hir.1, rfl⟩ ⟨q, hir.2.1, rfl⟩
  have forb (s : ℕ → X) (hbad : Bad (f ∘ s) J) (happ : Approx s L) : False := by
    obtain ⟨t, ht, htt⟩ := happ
    have ht' : Tendsto (mapC hf ∘ t) atTop (𝓝 J) := eq ▸ (cmap hf).continuousAt.tendsto.comp htt
    obtain ⟨r, hr, hd⟩ := hbad
    obtain ⟨n, hn⟩ := (Metric.tendsto_nhds.1 ht' r hr).exists
    exact hn.not_ge (hd n _ ⟨s n, ht n, rfl⟩)
  exact (semi_approx h hir ha hb).elim (forb a hab) (forb b hbb)

omit [CompactSpace Y] in
private theorem lift_compact (hf : Continuous f) (hs : Surjective f) {J : C Y}
    {u : ℕ → Y} {p : Y} (hu : Tendsto u atTop (𝓝 p)) (hbad : Bad u J) :
    ∃ (x : X) (a : ℕ → X), f x = p ∧ Tendsto a atTop (𝓝 x) ∧ Bad (f ∘ a) J := by
  choose s h using fun n ↦ hs (u n)
  obtain ⟨x, k, hk, ht⟩ := CompactSpace.tendsto_subseq s
  refine ⟨x, s ∘ k, tendsto_nhds_unique (hf.continuousAt.tendsto.comp ht) ?_, ht, ?_⟩
  · simpa only [comp_def, h] using hu.comp hk.tendsto_atTop
  · obtain ⟨r, hr, hd⟩ := hbad
    exact ⟨r, hr, fun n L hn ↦ hd (k n) L (by simpa only [comp_apply, h] using hn)⟩

private theorem monotone_transfer (hf : IsMonotoneMap f) (h : Semi X) : Semi Y := by
  by_contra hn
  obtain ⟨J, p, q, a, b, hJ, ha, hb, hab, hbb⟩ := failure hn
  obtain ⟨x, u, hx, hu, hbu⟩ := lift_compact hf.1 hf.2.1 ha hab
  obtain ⟨y, v, hy, hv, hbv⟩ := lift_compact hf.1 hf.2.1 hb hbb
  let S := f ⁻¹' underlying J
  have cS : IsConnected S :=
    (hf.1.isClosedMap.isQuotientMap hf.1 hf.2.1).isCoinducing.isConnected_preimage_of_isClosed
      hf.2.2 J.val.isCompact.isClosed J.property
  let H : C X := ⟨⟨⟨S, (J.val.isCompact.isClosed.preimage hf.1).isCompact⟩, cS.nonempty⟩, cS⟩
  apply lift_contra hf.1 h (H := H) (p := x) (q := y) _ _ (fun _ hx ↦ hx) _ hu hv hbu hbv
  · change f x ∈ underlying J
    simpa only [hx] using hJ.1
  · change f y ∈ underlying J
    simpa only [hy] using hJ.2.1
  · rwa [hx, hy]

omit [CompactSpace X] [CompactSpace Y] in
private theorem lift_open (ho : IsOpenMap f) {J : C Y} {u : ℕ → Y} {x : X}
    (hu : Tendsto u atTop (𝓝 (f x))) (hbad : Bad u J) :
    ∃ a : ℕ → X, Tendsto a atTop (𝓝 x) ∧ Bad (f ∘ a) J := by
  obtain ⟨ε, -, hε, he⟩ := exists_seq_strictAnti_tendsto' (zero_lt_one : (0 : ℝ) < 1)
  have lift (n : ℕ) : ∃ (a : X) (k : ℕ), a ∈ ball x (ε n) ∧ f a = u k := by
    have ev : ∀ᶠ k in atTop, u k ∈ f '' ball x (ε n) := hu ((ho _ isOpen_ball).mem_nhds
      ⟨x, mem_ball_self (hε n).1, rfl⟩)
    obtain ⟨k, hk⟩ := ev.exists
    obtain ⟨a, ha, hf⟩ := hk
    exact ⟨a, k, ha, hf⟩
  choose a k ha hk using lift
  refine ⟨a, Metric.tendsto_nhds.2 (fun r hr ↦ ?_), ?_⟩
  · filter_upwards [he (gt_mem_nhds hr)] with n hn using (mem_ball.1 (ha n)).trans hn
  · obtain ⟨r, hr, hd⟩ := hbad
    exact ⟨r, hr, fun n L hn ↦ hd (k n) L (by simpa only [comp_apply, hk] using hn)⟩

/-- An open map from a compact Hausdorff space to a connected space is onto on each component. -/
private theorem comp_surj {A B : Type} [TopologicalSpace A] [CompactSpace A] [T2Space A]
    [TopologicalSpace B] [T2Space B] [ConnectedSpace B] {g : A → B}
    (hg : Continuous g) (ho : IsOpenMap g) (z : A) (y : B) :
    ∃ a ∈ connectedComponent z, g a = y := by
  classical
  let F := g ⁻¹' {y}
  have hc : IsClosed F := isClosed_singleton.preimage hg
  let D := {s : Set A // IsClopen s ∧ z ∈ s}
  obtain ⟨a, ha, ha'⟩ := hc.isCompact.inter_iInter_nonempty (fun d : D ↦ d.val)
    (fun d ↦ d.property.1.1) (by
      intro I
      let W := ⋂ d ∈ I, (d : Set A)
      have hw : IsClopen W := isClopen_biInter_finset fun d _ ↦ d.property.1
      have hz : z ∈ W := mem_iInter₂.2 fun d _ ↦ d.property.2
      have hIm : IsClopen (g '' W) := ⟨hg.isClosedMap _ hw.1, ho _ hw.2⟩
      obtain ⟨v, hv, hvy⟩ : y ∈ g '' W := hIm.eq_univ ⟨g z, z, hz, rfl⟩ ▸ mem_univ y
      exact ⟨v, hvy, hv⟩)
  exact ⟨a, connectedComponent_eq_iInter_isClopen z ▸ ha', ha⟩

private theorem open_transfer (hf : Continuous f) (ho : IsOpenMap f) (hs : Surjective f)
    (h : Semi X) : Semi Y := by
  by_contra hn
  obtain ⟨J, p, q, a, b, hJ, ha, hb, hab, hbb⟩ := failure hn
  let A := f ⁻¹' underlying J
  let : CompactSpace A := isCompact_iff_compactSpace.1
    (J.val.isCompact.isClosed.preimage hf).isCompact
  let : ConnectedSpace (underlying J) := isConnected_iff_connectedSpace.1 J.property
  let g := (underlying J).restrictPreimage f
  obtain ⟨z, hz⟩ := hs p
  let z' : A := ⟨z, show f z ∈ underlying J by simpa only [hz] using hJ.1⟩
  obtain ⟨y, hy, hgy⟩ := comp_surj (g := g) hf.restrictPreimage
    (ho.restrictPreimage _) z' ⟨q, hJ.2.1⟩
  have fy : f y.val = q := congrArg Subtype.val hgy
  let E := Subtype.val '' connectedComponent z'
  have hE : IsConnected E :=
    isConnected_connectedComponent.image _ continuous_subtypeVal.continuousOn
  let H : C X :=
    ⟨⟨⟨E, isClosed_connectedComponent.isCompact.image continuous_subtypeVal⟩, hE.1⟩, hE⟩
  obtain ⟨u, hu, hbu⟩ := lift_open ho (x := z) (hz ▸ ha) hab
  obtain ⟨v, hv, hbv⟩ := lift_open ho (x := y.val) (fy ▸ hb) hbb
  apply lift_contra hf h (H := H) (p := z) (q := y.val)
    ⟨z', mem_connectedComponent, rfl⟩ ⟨y, hy, rfl⟩ _ _ hu hv hbu hbv
  · rintro _ ⟨x, -, rfl⟩
    exact x.property
  · rwa [hz, fy]

/-- Monotone images of semi-Kelley continua are semi-Kelley. -/
theorem monotone : PearlTopologyProceedings1.PearlG38MonotoneMapPreservesSemiKelley := by
  intro X Y _ _ f hx hy hf
  let := hx.1.1.2.1
  let := hx.1.2
  let := hy.1.2.1
  let := hy.2
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric Y
  exact (semicat hy).2 (monotone_transfer hf ((semicat hx.1).1 hx))

/-- Open continuous images of semi-Kelley continua are semi-Kelley. -/
theorem open_map : PearlTopologyProceedings1.PearlG38OpenMapPreservesSemiKelley := by
  intro X Y _ _ f hx hy hf ho hs
  let := hx.1.1.2.1
  let := hx.1.2
  let := hy.1.2.1
  let := hy.2
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric Y
  exact (semicat hy).2 (open_transfer hf ho hs ((semicat hx.1).1 hx))

end TopologyByExample.OpenProblems.Solutions.SemiKelley
