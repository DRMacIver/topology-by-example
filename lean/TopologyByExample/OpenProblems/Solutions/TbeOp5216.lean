/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

import Mathlib.Topology.Order.WithTop
import TopologyByExample.Operators.CountablePower
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.Spaces.LexicographicSquare
import TopologyByExample.Spaces.LongRay
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.OmegaBounded
import TopologyByExample.Theorems.Separation

/-!
# TBE-OP-5216: Normal, connected, locally connected, countably compact, not path-connected, not WLC

`TBE-OP-5216` asks for a normal, connected, locally connected, countably compact space that is
neither path-connected nor weakly locally compact.

We prove the row using `X = (ℕ → LongRay) × LexicographicSquare`, a short argument (not claimed
as new). `LongRay` is ω-bounded, connected, locally connected, first countable, and non-compact, so
`ℕ → LongRay` is ω-bounded, connected, locally connected, and not weakly locally compact. Taking
the product with the compact, connected, locally connected, first countable, non-path-connected
`LexicographicSquare` preserves all positive properties and breaks path-connectedness. Normality
follows by the same coordinatewise-interleaving argument as for `ω₁^ℕ` in `OmegaOnePower.lean`,
embedding `X` into the compact Hausdorff space `(ℕ → WithTop LongRay) × LexicographicSquare`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5216

open Filter Set Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

private theorem longRay_omegaBounded :
    ∀ s : Set LongRay, s.Countable → IsCompact (closure s) := by
  intro s hs
  obtain ⟨b, hb⟩ := LongRay.bddAbove_of_countable hs
  have hsub : closure s ⊆ Icc (⊥ : LongRay) b :=
    closure_minimal (fun x hx ↦ ⟨bot_le, hb hx⟩) isClosed_Icc
  exact isCompact_Icc.of_isClosed_subset isClosed_closure hsub

private theorem exists_gt_and_forall_gt_longRay (d : LongRay) (x : ℕ → LongRay) :
    ∃ b : LongRay, d < b ∧ ∀ i, x i < b := by
  have hc : (insert d (range x)).Countable := (countable_range x).insert d
  obtain ⟨u, hu⟩ := LongRay.bddAbove_of_countable hc
  obtain ⟨b, hub⟩ := exists_gt u
  refine ⟨b, lt_of_le_of_lt (hu (mem_insert _ _)) hub, fun i ↦ ?_⟩
  exact lt_of_le_of_lt (hu (mem_insert_of_mem _ ⟨i, rfl⟩)) hub

private theorem locallyConnectedSpace_pi_nat_longRay : LocallyConnectedSpace (ℕ → LongRay) := by
  have : LocallyConnectedSpace LongRay := locallyConnectedSpace_of_orderTopology
  refine ⟨fun x ↦ ⟨fun U ↦ ⟨fun hU ↦ ?_, ?_⟩⟩⟩
  · rw [nhds_pi, Filter.mem_pi'] at hU
    obtain ⟨I, t, ht, hIt⟩ := hU
    have hV : ∀ i ∈ I, ∃ V, (IsOpen V ∧ x i ∈ V ∧ IsConnected V) ∧ V ⊆ t i := fun i _ ↦
      (LocallyConnectedSpace.open_connected_basis (x i)).mem_iff.1 (ht i)
    classical
    choose V hVprop hVt using hV
    let W : ℕ → Set LongRay := fun i ↦ if hi : i ∈ I then V i hi else univ
    have hWc : ∀ i, IsPreconnected (W i) := fun i ↦ by
      by_cases hi : i ∈ I
      · simp only [W, dite_eq_left hi]
        exact (hVprop i hi).2.2.isPreconnected
      · simp only [W, dite_eq_right hi]
        exact isPreconnected_univ
    have hxW : x ∈ univ.pi W := fun i _ ↦ by
      by_cases hi : i ∈ I
      · simp only [W, dite_eq_left hi]
        exact (hVprop i hi).2.1
      · simp only [W, dite_eq_right hi]
        trivial
    refine ⟨univ.pi W, ⟨?_, hxW, ⟨x, hxW⟩, isPreconnected_univ_pi hWc⟩, ?_⟩
    · have heq : (univ : Set ℕ).pi W = (I : Set ℕ).pi W := by
        ext y
        simp only [Set.mem_pi, mem_univ, true_implies, Finset.mem_coe]
        refine ⟨fun h i _ ↦ h i, fun h i ↦ ?_⟩
        by_cases hi : i ∈ I
        · exact h i hi
        · simp only [W, dite_eq_right hi]
          trivial
      rw [heq]
      refine isOpen_set_pi I.finite_toSet fun i hi ↦ ?_
      have hi' : i ∈ I := Finset.mem_coe.1 hi
      simp only [W, dite_eq_left hi']
      exact (hVprop i hi').1
    · intro y hy
      refine hIt fun i hi ↦ ?_
      have hi' : i ∈ I := Finset.mem_coe.1 hi
      refine hVt i hi' ?_
      have := hy i (mem_univ i)
      simp only [W, dite_eq_left hi'] at this
      exact this
  · rintro ⟨V, ⟨hVo, hxV, _⟩, hVU⟩
    exact Filter.mem_of_superset (hVo.mem_nhds hxV) hVU

private theorem exists_mem_inter_of_mem_closure
    {A B : Set ((ℕ → LongRay) × LexicographicSquare)} (hA : IsClosed A) (hB : IsClosed B)
    {p : (ℕ → WithTop LongRay) × LexicographicSquare}
    (hpA : p ∈ closure ((fun z : (ℕ → LongRay) × LexicographicSquare ↦
      (fun i ↦ (z.1 i : WithTop LongRay), z.2)) '' A))
    (hpB : p ∈ closure ((fun z : (ℕ → LongRay) × LexicographicSquare ↦
      (fun i ↦ (z.1 i : WithTop LongRay), z.2)) '' B)) : (A ∩ B).Nonempty := by
  classical
  choose V hV using fun c : LongRay ↦ (𝓝 c).exists_antitone_basis
  obtain ⟨W, hW⟩ := (𝓝 p.2).exists_antitone_basis
  let N : ℕ → LongRay → Set ((ℕ → WithTop LongRay) × LexicographicSquare) := fun n δ ↦
    ((Iio n).pi fun i ↦
      if h : p.1 i = ⊤ then Ioi (δ : WithTop LongRay) else (↑) '' V ((p.1 i).untop h) n) ×ˢ W n
  have hN : ∀ n δ, N n δ ∈ 𝓝 p := fun n δ ↦ by
    have hN1 : ((Iio n).pi fun i ↦
        if h : p.1 i = ⊤ then Ioi (δ : WithTop LongRay)
        else (↑) '' V ((p.1 i).untop h) n) ∈ 𝓝 p.1 :=
      set_pi_mem_nhds (finite_Iio n) fun i _ ↦ by
        split_ifs with h
        · rw [h]
          exact Ioi_mem_nhds (WithTop.coe_lt_top δ)
        · have := image_mem_map (m := ((↑) : LongRay → WithTop LongRay))
            ((hV ((p.1 i).untop h)).mem n)
          rwa [← WithTop.nhds_coe, WithTop.coe_untop] at this
    rw [nhds_prod_eq]
    exact Filter.prod_mem_prod hN1 (hW.mem n)
  have hpt : ∀ n δ, ∃ z ∈ (if Even n then A else B),
      (fun i ↦ (z.1 i : WithTop LongRay), z.2) ∈ N n δ := by
    intro n δ
    split_ifs
    · obtain ⟨_, hN', z, hz, rfl⟩ := mem_closure_iff_nhds.1 hpA _ (hN n δ)
      exact ⟨z, hz, hN'⟩
    · obtain ⟨_, hN', z, hz, rfl⟩ := mem_closure_iff_nhds.1 hpB _ (hN n δ)
      exact ⟨z, hz, hN'⟩
  choose pt hptC hptN using hpt
  choose bnd hbnd₁ hbnd₂ using exists_gt_and_forall_gt_longRay
  let δ : ℕ → LongRay := fun n ↦ Nat.rec ⊥ (fun n d ↦ bnd d (pt n d).1) n
  have hδ_succ : ∀ n, δ (n + 1) = bnd (δ n) (pt n (δ n)).1 := fun _ ↦ rfl
  let z : ℕ → (ℕ → LongRay) × LexicographicSquare := fun n ↦ pt n (δ n)
  have hδ : StrictMono δ := strictMono_nat_of_lt_succ fun n ↦ hδ_succ n ▸ hbnd₁ _ _
  have hlim : Tendsto δ atTop (𝓝 (⨆ n, δ n)) :=
    tendsto_atTop_ciSup hδ.monotone (LongRay.bddAbove_of_countable (countable_range δ))
  let q : ℕ → LongRay := fun i ↦ if h : p.1 i = ⊤ then ⨆ n, δ n else (p.1 i).untop h
  have hz1 : Tendsto (fun n ↦ (z n).1) atTop (𝓝 q) := by
    rw [tendsto_pi_nhds]
    intro i
    by_cases h : p.1 i = ⊤
    · have hq : q i = ⨆ n, δ n := dite_eq_left h
      rw [hq]
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlim
        (hlim.comp (tendsto_add_atTop_nat 1)) ?_ (.of_forall fun n ↦ (hbnd₂ _ _ i).le)
      filter_upwards [eventually_gt_atTop i] with n hn
      have := (hptN n (δ n)).1 i hn
      dsimp only at this
      rw [dite_eq_left h] at this
      exact (WithTop.coe_lt_coe.1 this).le
    · have hq : q i = (p.1 i).untop h := dite_eq_right h
      rw [hq, (hV _).tendsto_right_iff]
      intro k _
      filter_upwards [eventually_gt_atTop i, eventually_ge_atTop k] with n hn hkn
      have := (hptN n (δ n)).1 i hn
      dsimp only at this
      rw [dite_eq_right h] at this
      obtain ⟨y, hy, hyx⟩ := this
      obtain rfl := WithTop.coe_injective hyx
      exact (hV _).antitone hkn hy
  have hz2 : Tendsto (fun n ↦ (z n).2) atTop (𝓝 p.2) := by
    rw [hW.tendsto_right_iff]
    intro k _
    filter_upwards [eventually_ge_atTop k] with n hkn
    exact hW.antitone hkn (hptN n (δ n)).2
  have hz : Tendsto z atTop (𝓝 (q, p.2)) := hz1.prodMk_nhds hz2
  refine ⟨(q, p.2), hA.mem_of_tendsto (b := atTop) (hz.comp (f := fun k ↦ 2 * k) ?_)
    (.of_forall fun k ↦ ?_), hB.mem_of_tendsto (b := atTop) (hz.comp (f := fun k ↦ 2 * k + 1) ?_)
    (.of_forall fun k ↦ ?_)⟩
  · exact StrictMono.tendsto_atTop fun a b h ↦ by omega
  · simpa [even_two_mul] using hptC (2 * k) (δ (2 * k))
  · exact StrictMono.tendsto_atTop fun a b h ↦ by omega
  · simpa [Nat.not_even_two_mul_add_one] using hptC (2 * k + 1) (δ (2 * k + 1))

private theorem normalSpace_witness : NormalSpace ((ℕ → LongRay) × LexicographicSquare) :=
  Continuous.normalSpace_of_disjoint_closure_image
    (f := fun z : (ℕ → LongRay) × LexicographicSquare ↦
      (fun i ↦ (z.1 i : WithTop LongRay), z.2))
    ((continuous_pi fun i ↦ WithTop.continuous_coe.comp (continuous_apply i)).comp
      continuous_fst |>.prodMk continuous_snd)
    fun _ _ hs ht hst ↦ Set.disjoint_left.2 fun _ hps hpt ↦
      (exists_mem_inter_of_mem_closure hs ht hps hpt).ne_empty hst.inter_eq

/-- TBE-OP-5216 holds: `(ℕ → LongRay) × LexicographicSquare` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x085NormalAndConnectedAndNotPathConnectedAndLocallyH899754 := by
  have hω : ∀ s : Set ((ℕ → LongRay) × LexicographicSquare),
      s.Countable → IsCompact (closure s) := by
    intro s hs
    have hK : IsCompact (closure (Prod.fst '' s)) :=
      omegaBounded_pi_nat longRay_omegaBounded _ (hs.image Prod.fst)
    refine (hK.prod isCompact_univ).of_isClosed_subset isClosed_closure ?_
    exact closure_minimal (fun z hz ↦ ⟨subset_closure ⟨z, hz, rfl⟩, mem_univ _⟩)
      (isClosed_closure.prod isClosed_univ)
  have : CountablyCompactSpace ((ℕ → LongRay) × LexicographicSquare) :=
    countablyCompactSpace_of_omegaBounded hω
  have : LocallyConnectedSpace (ℕ → LongRay) := locallyConnectedSpace_pi_nat_longRay
  have : LocallyConnectedSpace ((ℕ → LongRay) × LexicographicSquare) := inferInstance
  have : NormalSpace ((ℕ → LongRay) × LexicographicSquare) := normalSpace_witness
  have hnotWLC : ¬WeaklyLocallyCompactSpace (ℕ → LongRay) :=
    weaklyLocallyCompactSpace_pi_nat_iff.not.2 LongRay.not_compactSpace
  refine ⟨(ℕ → LongRay) × LexicographicSquare, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance,
    fun h ↦ LexicographicSquare.not_pathPreconnectedSpace (pathPreconnectedSpace_prod_iff.1 h).2,
    fun h ↦ hnotWLC (weaklyLocallyCompactSpace_prod_iff.1 h).1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5216
