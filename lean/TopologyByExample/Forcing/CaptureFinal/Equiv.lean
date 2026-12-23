/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.FinalCut
public import TopologyByExample.Forcing.CaptureFinal.Reflect
public import TopologyByExample.Forcing.ProperTreeAxiom.TwoStep
import TopologyByExample.Forcing.CaptureMixed.All
import TopologyByExample.Forcing.CaptureStages.Finish
import TopologyByExample.Forcing.CaptureTransfer.Commute

/-!
# Forcing equivalence of bridged conditions at cuts under `CaptureSymmetry.Same`

Proves the step lemmas used to establish that a lifted `CaptureHull.Bridge` along a
`CaptureSymmetry.Same` pair `(G, G')` maps every condition `p ∈ (order_i).P ∩ K_i`
to a generically equivalent condition at every cut `i ⊆ a`:

1. `marking_generic_iff_of_bridge`: a `Bridge` fixing `pat.{P,le,one}`, `pat.P ∩ K`,
   and `fins U` preserves generic membership in `marking pat` for conditions in `K`.
2. `equiv_step_present`: successor step for `(present R hi hf).poset` using
   `pair_mem_twoStep_filter_iff` and `marking_generic_iff_of_bridge`.
3. `equiv_step_short`: short-limit step using a countable cofinal sequence in `i ∩ K`
   and maximal antichains of size `≤ ℵ₁`.
4. `equiv_step_long`: long-limit step via `Layout.Context.earlier`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset

variable {M : CTM.{u}}

/-- Under `x, b.map x ∈ (marking pat).P`, if `b` fixes `pat.{P,le,one}`, `pat.P ∩ K`,
and `fins U`, then `x` and `b.map x` belong to the exact same `(marking pat)`-generics. -/
theorem marking_generic_iff_of_bridge {U : CTM.{u}} {θ K : ZFSet.{u}}
    {pat : ForcingPoset U.carrier} (b : Bridge U.carrier U.carrier θ K)
    (hpatP : pat.P ∈ K) (hpatL : pat.le ∈ K) (hpat1 : pat.one ∈ K)
    (hpat_cc : HasCCC U.carrier pat)
    (hmapP : b.map pat.P = pat.P) (hmapL : b.map pat.le = pat.le) (hmap1 : b.map pat.one = pat.one)
    (hfix_pat : ∀ t ∈ pat.P, t ∈ K → b.map t = t)
    (hfinK : fins U.carrier ∈ K) (hmap_fin : b.map (fins U.carrier) = fins U.carrier)
    {x : ZFSet.{u}} (hxK : x ∈ K)
    (hx : x ∈ (marking pat).P) (hmx : b.map x ∈ (marking pat).P) :
    ∀ H, IsGeneric (marking pat) H → (x ∈ H ↔ b.map x ∈ H) := by
  let A := targets pat
  have hAM : A ∈ U.carrier := targets_mem pat
  obtain ⟨a₀, F₀, rfl⟩ := CaptureMarks.unpack hx
  obtain ⟨a₁, F₁, hmx_eq⟩ := CaptureMarks.unpack hmx
  have hF₀ : Condition pat A a₀ F₀ := (CaptureMarks.pack_mem hAM).mp hx
  have hF₁ : Condition pat A a₁ F₁ := (CaptureMarks.pack_mem hAM).mp (hmx_eq ▸ hmx)
  obtain ⟨htagK, hpairK⟩ := b.source.unpair hxK
  obtain ⟨hPLK, hAfK⟩ := b.source.unpair htagK
  obtain ⟨hAK, hfinK'⟩ := b.source.unpair hAfK
  obtain ⟨ha₀K, hF₀K⟩ := b.source.unpair hpairK
  have hmx_eq' := hmx_eq
  rw [CaptureMarks.pack, b.pair htagK hpairK, CaptureMarks.tag, b.pair hPLK hAfK,
    b.pair hAK hfinK', b.pair ha₀K hF₀K] at hmx_eq'
  simp only [CaptureMarks.pack, CaptureMarks.tag, ZFSet.pair_inj] at hmx_eq'
  obtain ⟨⟨-, hmapA, -⟩, hma₀, hmF₀⟩ := hmx_eq'
  have hA_trees : A ⊆ TreePoset.trees U.carrier := ZFSet.sep_subset
  have ha₀_sz : HasInjectionIn U.carrier a₀ (aleph1In U.carrier) :=
    hasInjectionIn_trans hF₀.marks omega_mem aleph1In_mem hF₀.small
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have hfix_a₀ : b.map a₀ = a₀ := b.fixed_set ha₀K ha₀_sz fun pr hpr ↦ by
    obtain ⟨T, hT, y, hyT, rfl⟩ := mem_nodes.mp (hF₀.nodes hpr)
    obtain ⟨T', hTA, y', -, he⟩ := hF₀.within (ZFSet.pair T y) hpr
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
    obtain ⟨hTK, hx'K⟩ := b.source.unpair (b.source.small ha₀K ha₀_sz hpr)
    have hTT := (mem_trees.mp (hA_trees hTA)).2
    rw [b.pair hTK hx'K, bridge_fixes_binary_souslin_tree b hTK hTT,
      bridge_fixes_node b hx'K (hTT.1 _ hyT)]
  have ha_eq : a₁ = a₀ := hma₀.symm.trans hfix_a₀
  subst ha_eq
  have hF₀_sz : HasInjectionIn U.carrier F₀ (aleph1In U.carrier) :=
    hasInjectionIn_trans hF₀.family omega_mem aleph1In_mem hF₀.countable
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have hmatch₁ : ∀ Z ∈ F₀, ∃ Z' ∈ F₁,
      CaptureEvents.Same pat (CaptureMarks.space U.carrier) Z Z' pat.one := fun Z hZ ↦ by
    have hZK := b.source.small hF₀K hF₀_sz hZ
    have ⟨_, hsame⟩ := promise_same_of_bridge b hpatP hpatL hpat1 hpat_cc
      hmapP hmapL hmap1 hfix_pat hAK hA_trees hfinK hmap_fin hZK (hF₀.promise hZ)
    refine ⟨b.map Z, ?_, hsame⟩
    rw [← hmF₀]
    exact (b.small hF₀K hF₀_sz).mpr ⟨Z, hZ, rfl⟩
  have hmatch₂ : ∀ Z' ∈ F₁, ∃ Z ∈ F₀,
      CaptureEvents.Same pat (CaptureMarks.space U.carrier) Z Z' pat.one := fun Z' hZ' ↦ by
    rw [← hmF₀] at hZ'
    obtain ⟨Z, hZ, rfl⟩ := (b.small hF₀K hF₀_sz).mp hZ'
    have hZK := b.source.small hF₀K hF₀_sz hZ
    exact ⟨Z, hZ, (promise_same_of_bridge b hpatP hpatL hpat1 hpat_cc
      hmapP hmapL hmap1 hfix_pat hAK hA_trees hfinK hmap_fin hZK (hF₀.promise hZ)).2⟩
  have hcomp := same_promises_compat_iff hAM hF₀ hF₁ hmatch₁ hmatch₂
  have hpack_eq : b.map (CaptureMarks.pack pat A a₁ F₀) = CaptureMarks.pack pat A a₁ F₁ := by
    rw [CaptureMarks.pack, b.pair htagK hpairK, CaptureMarks.tag, b.pair hPLK hAfK,
      b.pair hAK hfinK', b.pair ha₀K hF₀K, b.pair (b.source.unpair hPLK).1 (b.source.unpair hPLK).2,
      hmapP, hmapL, hmapA, hmap_fin, hma₀, hmF₀]
    rfl
  rw [hpack_eq]
  exact generic_iff_of_compat_iff hx (hpack_eq ▸ hmx) hcomp

/-- Helper: membership in a `DenseMap.image` equals membership of `π p` in the image filter. -/
private theorem denseMap_mem_image_iff {V : Set ZFSet.{u}} [TransitiveModel V]
    {P Q : ForcingPoset V} {π : ZFSet.{u} → ZFSet.{u}} (D : CaptureIteration.DenseMap P Q π)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {p : ZFSet.{u}} (hp : p ∈ P.P) :
    p ∈ G ↔ π p ∈ D.image G := by
  have heq := D.inverse_image hG
  constructor
  · exact D.mem_image hG
  · intro hm; rw [← heq]; exact ⟨hp, hm⟩

/-- Successor step for `(present R hi hf).poset`: if `b` fixes `record (present R hi hf).poset`,
`record P`, `record pat`, and `i`, and satisfies generic equivalence on `P ∩ K`, then `b`
satisfies generic equivalence on `(present R hi hf).poset.P ∩ K`. -/
theorem equiv_step_present {W : CTM.{u}} {θ K : ZFSet.{u}}
    {P pat : ForcingPoset W.carrier} {R : ForcedPosetData W P}
    {i : ZFSet.{u}} (hi : i ∈ W.carrier) (hf : Fresh P.P i)
    (b : Bridge W.carrier W.carrier θ K)
    (hP_fits : Fits P θ) (hP_cc : HasAleph2CC W.carrier P)
    (hPP : P.P ∈ K) (hPL : P.le ∈ K) (hP1 : P.one ∈ K)
    (hmap_P : b.map P.P = P.P) (hmap_PL : b.map P.le = P.le) (hmap_P1 : b.map P.one = P.one)
    (hP_pres1 : ∀ J (hJ : IsGeneric P J),
      aleph1In (W.extend P hJ).carrier = aleph1In W.carrier)
    (hP_pres2 : ∀ J (hJ : IsGeneric P J),
      aleph2In (W.extend P hJ).carrier = aleph2In W.carrier)
    (_hiK : i ∈ K) (hmapi : b.map i = i)
    (hrecK : record (present R hi hf).poset ∈ K)
    (hmap_rec : b.map (record (present R hi hf).poset) = record (present R hi hf).poset)
    (hpatP : pat.P ∈ K) (hpatL : pat.le ∈ K) (hpat1 : pat.one ∈ K)
    (hmapP : b.map pat.P = pat.P) (hmapL : b.map pat.le = pat.le) (hmap1 : b.map pat.one = pat.one)
    (hpat_eval : ∀ J (hJ : IsGeneric P J),
      R.eval hJ = @marking (W.extend P hJ).carrier (W.extend P hJ).model
        (later pat (subset_genericExtension P hJ.one_mem)))
    (hpat_ccc : ∀ J (hJ : IsGeneric P J),
      HasCCC (W.extend P hJ).carrier (later pat (subset_genericExtension P hJ.one_mem)))
    (hpat_simple : ∀ t ∈ pat.P, Simple W.carrier t)
    (hfins_ok : ∀ J (hJ : IsGeneric P J),
      let : TransitiveModel (W.extend P hJ).carrier := (W.extend P hJ).model
      powersetIn (W.extend P hJ).carrier (binPairs (W.extend P hJ).carrier) ∈
        space (W.extend P hJ).carrier θ ∧
      powersetIn (W.extend P hJ).carrier
        (ZFSet.prod (binPairs (W.extend P hJ).carrier) ZFSet.omega) ∈
        space (W.extend P hJ).carrier θ)
    (hIH : ∀ c ∈ P.P, c ∈ K → ∀ J, IsGeneric P J → (c ∈ J ↔ b.map c ∈ J))
    {p : ZFSet.{u}} (hp : p ∈ (present R hi hf).poset.P) (hpK : p ∈ K) :
    b.map p ∈ (present R hi hf).poset.P ∧
      ∀ J, IsGeneric (present R hi hf).poset J → (p ∈ J ↔ b.map p ∈ J) := by
  let h := present R hi hf
  obtain ⟨hHPK, -, -, hmapHP, -, -⟩ := bridge_fix_record_parts b hrecK hmap_rec
  have hmp : b.map p ∈ h.poset.P := hmapHP ▸ (b.mem hpK hHPK).mp hp
  refine ⟨hmp, fun J hJ ↦ ?_⟩
  let J₂ := h.dense.image J
  have hJ_two : IsGeneric (twoStepPoset W P R) J₂ := sat_generic.mp (h.dense.image_generic hJ)
  obtain ⟨hJ₁, hJ₂⟩ := twoStep_generic_split W P R hJ_two
  let G₁ := fstFilter P R J₂
  let G₂ := sndFilter P R J₂
  have hfirst_iff {q : ZFSet.{u}} (hq : q ∈ P.P) : first R q ∈ J₂ ↔ q ∈ G₁ := by
    have hx : ZFSet.pair q R.qOne ∈ twoStepP W P R := pair_one_mem_twoStepP hq
    rw [first, pair_mem_twoStep_filter_iff hJ_two hx]
    have hq1 : val G₁ R.qOne ∈ G₂ := by
      have he : val G₁ R.qOne = (R.eval hJ₁).one := (R.eval_one hJ₁).symm
      rw [he]
      exact hJ₂.one_mem
    exact and_iff_left hq1
  rcases Tags.mem_adjoin.mp hp with hp_old | ⟨pr, hpr, rfl⟩
  · have hmap_old : b.map p ∈ P.P := hmap_P ▸ (b.mem hpK hPP).mp hp_old
    rw [denseMap_mem_image_iff h.dense hJ hp, denseMap_mem_image_iff h.dense hJ hmp,
      h.read_old hp_old, h.read_old hmap_old, hfirst_iff hp_old, hfirst_iff hmap_old]
    exact hIH p hp_old hpK G₁ hJ₁
  · have ⟨c, τ, hpr_eq⟩ : ∃ c τ, pr = ZFSet.pair c τ := by
      have hp' : pr ∈ twoStepP W P R := hpr
      obtain ⟨c, -, τ, -, h⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp')
      exact ⟨c, τ, h⟩
    subst hpr_eq
    obtain ⟨hiK', hprK⟩ := b.source.unpair hpK
    obtain ⟨hcK, hτK⟩ := b.source.unpair hprK
    have hm_eq : b.map (ZFSet.pair i (ZFSet.pair c τ)) =
        ZFSet.pair i (ZFSet.pair (b.map c) (b.map τ)) := by
      rw [b.pair hiK' hprK, b.pair hcK hτK, hmapi]
    have hm_pr : ZFSet.pair (b.map c) (b.map τ) ∈ twoStepP W P R := by
      rw [hm_eq] at hmp
      rcases Tags.mem_adjoin.mp hmp with hold | ⟨a, ha, he⟩
      · exact (hf _ hold).elim
      · exact (ZFSet.pair_inj.mp he).2 ▸ ha
    obtain ⟨hcP, hτB, hcF⟩ := mem_twoStepP.mp hpr
    obtain ⟨hmcP, hmτB, hmcF⟩ := mem_twoStepP.mp hm_pr
    have hτN : IsName P.P τ := R.B_names τ hτB
    have hmτN : IsName P.P (b.map τ) := R.B_names (b.map τ) hmτB
    rw [denseMap_mem_image_iff h.dense hJ hp, denseMap_mem_image_iff h.dense hJ hmp,
      h.read_new hpr, hm_eq, h.read_new hm_pr,
      pair_mem_twoStep_filter_iff hJ_two hpr, pair_mem_twoStep_filter_iff hJ_two hm_pr]
    have hc_iff := hIH c hcP hcK G₁ hJ₁
    by_cases hcJ : c ∈ G₁
    · have hmcJ : b.map c ∈ G₁ := hc_iff.mp hcJ
      refine and_congr hc_iff ?_
      have h1_eq := hP_pres1 G₁ hJ₁
      have h2_eq := hP_pres2 G₁ hJ₁
      obtain ⟨bJ, hbJ_val, hbJ_base⟩ := lift_bridge b hP_fits hPP hPL hP1 hP_cc
        hP_fits hmap_P hmap_PL hmap_P1 hJ₁ hJ₁ (fun q hq hqK ↦ hIH q hq hqK _ hJ₁) h1_eq h1_eq
      let : TransitiveModel (genericExtension W.carrier P.P
          ((twoStepFstEmbedding W P R).preimage J₂)) := (W.extend P hJ₁).model
      have hpat_eq := hpat_eval G₁ hJ₁
      have hpat'_ccc := hpat_ccc G₁ hJ₁
      have hfins := hfins_ok G₁ hJ₁
      obtain ⟨hnodesH, hfinH⟩ := fins_mem_space_of_powersets bJ.target hfins.1 hfins.2
      obtain ⟨hfinK, hmap_fin⟩ := bridge_fixes_fins bJ hfins.1 hfins.2 hnodesH hfinH
      have hfix_pat' : ∀ t ∈ (later pat (subset_genericExtension P hJ₁.one_mem)).P,
          t ∈ hullGen P K G₁ → bJ.map t = t := fun t ht htK ↦
        bJ.simple htK (simple_up (subset_genericExtension P hJ₁.one_mem) h1_eq h2_eq
          (hpat_simple t ht))
      have hval_bJ : bJ.map (val G₁ τ) = val G₁ (b.map τ) := hbJ_val τ hτK hτN
      have hxK : val G₁ τ ∈ hullGen P K G₁ := mem_hullGen.mpr ⟨τ, hτK, hτN, rfl⟩
      have hpat_P_eq := congrArg ForcingPoset.P hpat_eq
      have hx_mem : val G₁ τ ∈
          (marking (later pat (subset_genericExtension P hJ₁.one_mem))).P := by
        have h1 := (truth_mem hJ₁ (b.source.inside hτK) R.Q_P_mem hτN R.Q_P_name).mpr
          ⟨c, hcJ, hcF⟩
        rw [← R.eval_P hJ₁, hpat_P_eq] at h1
        exact h1
      have hmx_mem : bJ.map (val G₁ τ) ∈
          (marking (later pat (subset_genericExtension P hJ₁.one_mem))).P := by
        have h1 := (truth_mem hJ₁ (b.target.sub (b.image hτK)) R.Q_P_mem hmτN R.Q_P_name).mpr
          ⟨b.map c, hmcJ, hmcF⟩
        rw [← R.eval_P hJ₁, hpat_P_eq] at h1
        rwa [hval_bJ]
      have hJ₂' : IsGeneric (marking (later pat (subset_genericExtension P hJ₁.one_mem))) G₂ :=
        hpat_eq ▸ hJ₂
      have hres := marking_generic_iff_of_bridge bJ
        (mem_hullGen.mpr ⟨check P.one pat.P, b.source.check_mem hP1 hpatP,
          isName_check P.one_mem_P _, val_check hJ₁.one_mem _⟩)
        (mem_hullGen.mpr ⟨check P.one pat.le, b.source.check_mem hP1 hpatL,
          isName_check P.one_mem_P _, val_check hJ₁.one_mem _⟩)
        (mem_hullGen.mpr ⟨check P.one pat.one, b.source.check_mem hP1 hpat1,
          isName_check P.one_mem_P _, val_check hJ₁.one_mem _⟩)
        hpat'_ccc
        ((hbJ_base _ hpatP).trans hmapP)
        ((hbJ_base _ hpatL).trans hmapL)
        ((hbJ_base _ hpat1).trans hmap1)
        hfix_pat' hfinK hmap_fin hxK hx_mem hmx_mem G₂ hJ₂'
      rwa [hval_bJ] at hres
    · have hmcJ : b.map c ∉ G₁ := mt hc_iff.mpr hcJ
      exact iff_of_false (fun h ↦ hcJ h.1) (fun h ↦ hmcJ h.1)

/-- Short-limit step: if `P` is detected by an earlier poset `P_prev` covered by a sequence
of `ℵ₂`-cc complete suborders `Q n` in `K` fixed by `b`, then every `p ∈ P.P ∩ K` is
generically equivalent to `b.map p`. -/
theorem equiv_step_short {W : CTM.{u}} {θ K : ZFSet.{u}}
    {P P_prev : ForcingPoset W.carrier} (b : Bridge W.carrier W.carrier θ K)
    (hPP : P.P ∈ K) (hPL : P.le ∈ K)
    (hmap_P : b.map P.P = P.P) (hmap_PL : b.map P.le = P.le)
    (hdet : Detected P_prev P)
    {Q : ℕ → ForcingPoset W.carrier}
    (hQ_sub : ∀ n, (Q n).P ⊆ P_prev.P)
    (hQ_cov : ∀ q ∈ P_prev.P, ∃ n, q ∈ (Q n).P)
    (hQ_cut : ∀ n, Cut (Q n) P)
    (hQ_K : ∀ n, (Q n).P ∈ K ∧ (Q n).le ∈ K ∧
      b.map (Q n).P = (Q n).P ∧ b.map (Q n).le = (Q n).le)
    (hQ_cc : ∀ n, HasAleph2CC W.carrier (Q n))
    (hIH : ∀ n, ∀ q ∈ (Q n).P, q ∈ K → ∀ J, IsGeneric (Q n) J → (q ∈ J ↔ b.map q ∈ J))
    {p : ZFSet.{u}} (hp : p ∈ P.P) (hpK : p ∈ K) :
    b.map p ∈ P.P ∧ ∀ J, IsGeneric P J → (p ∈ J ↔ b.map p ∈ J) := by
  have hmp : b.map p ∈ P.P := hmap_P ▸ (b.mem hpK hPP).mp hp
  have hmax_pd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ρ 0 ⊆ ρ 1 ∧
      (∀ q ∈ ρ 0, ¬ ∃ w ∈ ρ 2, ZFSet.pair w q ∈ ρ 3 ∧ ZFSet.pair w (ρ 4) ∈ ρ 3) ∧
      (∀ x ∈ ρ 0, ∀ y ∈ ρ 0, x ≠ y →
        ¬ ∃ w ∈ ρ 1, ZFSet.pair w x ∈ ρ 5 ∧ ZFSet.pair w y ∈ ρ 5) ∧
      (∀ r ∈ ρ 1, (¬ ∃ w ∈ ρ 2, ZFSet.pair w r ∈ ρ 3 ∧ ZFSet.pair w (ρ 4) ∈ ρ 3) →
        ∃ q ∈ ρ 0, ∃ w ∈ ρ 1, ZFSet.pair w r ∈ ρ 5 ∧ ZFSet.pair w q ∈ ρ 5) :=
    ((PureDelta0.subset 0 1).and
      ((PureDelta0.ball 0 ((PureDelta0.bex 3
          ((PureDelta0.pair_mem 0 1 5).and (PureDelta0.pair_mem 0 6 5))).not)).and
      ((PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.eq 1 0).not.imp
        ((PureDelta0.bex 3 ((PureDelta0.pair_mem 0 2 8).and
          (PureDelta0.pair_mem 0 1 8))).not)))).and
      (PureDelta0.ball 1 (((PureDelta0.bex 3
          ((PureDelta0.pair_mem 0 1 5).and (PureDelta0.pair_mem 0 6 5))).not).imp
        (PureDelta0.bex 1 (PureDelta0.bex 3
          ((PureDelta0.pair_mem 0 2 8).and (PureDelta0.pair_mem 0 1 8)))))))))
  have hbuild (n : ℕ) : ∃ B ∈ K,
      B ⊆ (Q n).P ∧ (∀ q ∈ B, ¬ P.Compat q p) ∧
      (∀ x ∈ B, ∀ y ∈ B, x ≠ y → ¬ (Q n).Compat x y) ∧
      (∀ r ∈ (Q n).P, ¬ P.Compat r p → ∃ q ∈ B, (Q n).Compat r q) := by
    obtain ⟨hQP, hQL, -, -⟩ := hQ_K n
    let D := ZFSet.sep (fun q ↦ ¬ P.Compat q p) (Q n).P
    have hDm : D ∈ W.carrier := by
      have hP := P.P_mem; have hPL' := P.le_mem; have hpW := b.source.inside hpK
      have hcp : Definable2 W.carrier (fun a c ↦ P.Compat a c) := by
        unfold ForcingPoset.Compat ForcingPoset.Le; zfdef
      exact sep_mem_of_definable (by zfdef [hcp]) (Q n).P_mem
    obtain ⟨A, hAant, hAD, hAmax⟩ := exists_max_antichain_in_subset (Q n) hDm ZFSet.sep_subset
    obtain ⟨hAm, hanti⟩ := (mem_antichainsIn (Q n)).mp hAant
    have hAH : A ∈ space W.carrier θ := b.source.subset hAm (b.source.member hQP)
      (fun _ h ↦ ZFSet.sep_subset (hAD h))
    exact b.source.find hmax_pd [(Q n).P, P.P, P.le, p, (Q n).le]
      (by simp [hQP, hPP, hPL, hpK, hQL])
      (P := fun B ↦ B ⊆ (Q n).P ∧ (∀ q ∈ B, ¬ P.Compat q p) ∧
        (∀ x ∈ B, ∀ y ∈ B, x ≠ y → ¬ (Q n).Compat x y) ∧
        (∀ r ∈ (Q n).P, ¬ P.Compat r p → ∃ q ∈ B, (Q n).Compat r q))
      (fun _ _ ↦ by simp [ForcingPoset.Compat, ForcingPoset.Le])
      ⟨A, hAH, fun _ h ↦ ZFSet.sep_subset (hAD h),
        fun _ h ↦ (ZFSet.mem_sep.mp (hAD h)).2,
        hanti.2,
        fun r hr hn ↦ hAmax r (ZFSet.mem_sep.mpr ⟨hr, hn⟩)⟩
  classical
  let B (n : ℕ) : ZFSet.{u} := (hbuild n).choose
  have hB (n : ℕ) := (hbuild n).choose_spec
  have hBsz (n : ℕ) : HasInjectionIn W.carrier (B n) (aleph1In W.carrier) :=
    hQ_cc n (B n) (b.source.inside (hB n).1) ⟨(hB n).2.1, (hB n).2.2.2.1⟩
  have hB_map (n : ℕ) :
      (∀ q ∈ b.map (B n), q ∈ (Q n).P ∧ ¬ P.Compat q (b.map p)) ∧
      (∀ r ∈ (Q n).P, ¬ P.Compat r (b.map p) → ∃ q ∈ b.map (B n), (Q n).Compat r q) := by
    obtain ⟨hQP, hQL, hmQP, hmQL⟩ := hQ_K n
    have h1 := (b.test hmax_pd [B n, (Q n).P, P.P, P.le, p, (Q n).le]
      (fun x hx ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl | rfl | rfl | rfl
        exacts [(hB n).1, hQP, hPP, hPL, hpK, hQL])).mp
      ⟨(hB n).2.1, (hB n).2.2.1, (hB n).2.2.2.1, (hB n).2.2.2.2⟩
    simp only [List.map_cons, List.map_nil, hmQP, hmap_P, hmap_PL, hmQL] at h1
    exact ⟨fun q hq ↦ ⟨h1.1 hq, h1.2.1 q hq⟩, h1.2.2.2⟩
  -- For any `P`-generic `J`, characterize `p ∈ J` via `∀ n q ∈ B n, q ∉ J`.
  have _ := hQ_sub
  have hchar {x : ZFSet.{u}} (hx : x ∈ P.P) {Bs : ℕ → ZFSet.{u}}
      (hBsW : ∀ n, Bs n ∈ W.carrier)
      (hBs_sub : ∀ n, ∀ q ∈ Bs n, q ∈ (Q n).P ∧ ¬ P.Compat q x)
      (hBs_max : ∀ n, ∀ r ∈ (Q n).P, ¬ P.Compat r x → ∃ q ∈ Bs n, (Q n).Compat r q)
      {J : Set ZFSet.{u}} (hJ : IsGeneric P J) :
      x ∈ J ↔ ∀ n, ∀ q ∈ Bs n, q ∉ J := by
    constructor
    · intro hxJ n q hq hqJ
      exact (hBs_sub n q hq).2 (hJ.compat hqJ hxJ)
    · intro hno
      have hdisj (n : ℕ) (r : ZFSet.{u}) (hr : r ∈ (Q n).P) (hn : ¬ P.Compat r x) : r ∉ J := by
        intro hrJ
        have hJr : IsGeneric (Q n) (part (Q n) J) := (hQ_cut n).generic hJ
        have hD_m : ZFSet.sep (fun u ↦ (∃ q ∈ Bs n, (Q n).Le u q) ∨ ¬ (Q n).Compat u r)
            (Q n).P ∈ W.carrier := by
          have hQP := (Q n).P_mem; have hQL := (Q n).le_mem
          have hBM := hBsW n; have hrM := memT' (Q n).P_mem hr
          have hcp : Definable2 W.carrier (fun a c ↦ (Q n).Compat a c) := by
            unfold ForcingPoset.Compat ForcingPoset.Le; zfdef
          have hle : Definable2 W.carrier (fun a c ↦ (Q n).Le a c) := by
            unfold ForcingPoset.Le; zfdef
          exact sep_mem_of_definable (by zfdef [hcp, hle]) (Q n).P_mem
        obtain ⟨u, huJ, huD⟩ := hJr.meets_dense _ hD_m fun v hv ↦ by
          by_cases hc : (Q n).Compat v r
          · obtain ⟨w, hwQ, hwv, hwr⟩ := hc
            have hwn : ¬ P.Compat w x := fun ⟨z, hzP, hzw, hzx⟩ ↦
              hn ⟨z, hzP, hzw.trans ((hQ_cut n).mono hwr), hzx⟩
            obtain ⟨q, hqB, t, htQ, htw, htq⟩ := hBs_max n w hwQ hwn
            exact ⟨t, ZFSet.mem_sep.mpr ⟨htQ, .inl ⟨q, hqB, htq⟩⟩, htw.trans hwv⟩
          · exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inr hc⟩, (Q n).le_refl v hv⟩
        rcases (ZFSet.mem_sep.mp huD).2 with ⟨q, hqB, huq⟩ | hnc
        · exact hno n q hqB (hJ.upward (mem_part.mp huJ).2 ((hQ_cut n).sub (hBs_sub n q hqB).1)
            ((hQ_cut n).mono huq))
        · exact (hnc (hJr.compat huJ (mem_part.mpr ⟨hr, hrJ⟩))).elim
      have hD_m : ZFSet.sep (fun r ↦ P.Le r x ∨ ¬ P.Compat r x) P.P ∈ W.carrier := by
        have hP := P.P_mem; have hPL' := P.le_mem; have hxM := memT' P.P_mem hx
        have hcp : Definable2 W.carrier (fun a c ↦ P.Compat a c) := by
          unfold ForcingPoset.Compat ForcingPoset.Le; zfdef
        have hle : Definable2 W.carrier (fun a c ↦ P.Le a c) := by
          unfold ForcingPoset.Le; zfdef
        exact sep_mem_of_definable (by zfdef [hcp, hle]) P.P_mem
      obtain ⟨r, hrJ, hrD⟩ := hJ.meets_dense _ hD_m fun u hu ↦ by
        by_cases hc : P.Compat u x
        · obtain ⟨w, hw, hwu, hwx⟩ := hc
          exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hwx⟩, hwu⟩
        · exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, .inr hc⟩, P.le_refl u hu⟩
      rcases (ZFSet.mem_sep.mp hrD).2 with hrx | hnc
      · exact hJ.upward hrJ hx hrx
      · exfalso
        have hnle : ¬ P.Le r x := fun h ↦ hnc ⟨r, hJ.subset hrJ, P.le_refl r (hJ.subset hrJ), h⟩
        have hex : ∃ w ∈ P_prev.P, P.Compat w r ∧ ¬ P.Compat w x := by
          by_contra hall; push Not at hall
          exact hnle (hdet.test (hJ.subset hrJ) hx hall)
        have hD2_m : ZFSet.sep (fun u ↦ P.Le u x ∨ ∃ q ∈ P_prev.P, P.Le u q ∧ ¬ P.Compat q x)
            P.P ∈ W.carrier := by
          have hP := P.P_mem; have hPL' := P.le_mem; have hPv := P_prev.P_mem
          have hxM := memT' P.P_mem hx
          have hcp : Definable2 W.carrier (fun a c ↦ P.Compat a c) := by
            unfold ForcingPoset.Compat ForcingPoset.Le; zfdef
          have hle : Definable2 W.carrier (fun a c ↦ P.Le a c) := by
            unfold ForcingPoset.Le; zfdef
          exact sep_mem_of_definable (by zfdef [hcp, hle]) P.P_mem
        obtain ⟨u, huJ, huD2⟩ := hJ.meets_dense _ hD2_m fun v hv ↦ by
          by_cases hvx : P.Le v x
          · exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inl hvx⟩, P.le_refl v hv⟩
          · have hex' : ∃ q ∈ P_prev.P, P.Compat q v ∧ ¬ P.Compat q x := by
              by_contra hall'; push Not at hall'
              exact hvx (hdet.test hv hx hall')
            obtain ⟨q, hqP, ⟨z, hzP, hzq, hzv⟩, hqn⟩ := hex'
            exact ⟨z, ZFSet.mem_sep.mpr ⟨hzP, .inr ⟨q, hqP, hzq, hqn⟩⟩, hzv⟩
        rcases (ZFSet.mem_sep.mp huD2).2 with hux | ⟨q, hqP, huq, hqn⟩
        · exact hnc ⟨u, hJ.subset huJ, (by
            obtain ⟨z, hzJ, hzu, hzr⟩ := hJ.directed huJ hrJ
            exact (hnc ⟨z, hJ.subset hzJ, hzr, hzu.trans hux⟩).elim), hux⟩
        · obtain ⟨m, hqm⟩ := hQ_cov q hqP
          exact hdisj m q hqm hqn (hJ.upward huJ (hdet.sub hqP) huq)
  refine ⟨hmp, fun J hJ ↦ ?_⟩
  rw [hchar hp (fun n ↦ b.source.inside (hB n).1)
        (fun n q hq ↦ ⟨(hB n).2.1 hq, (hB n).2.2.1 q hq⟩) (fun n ↦ (hB n).2.2.2.2) hJ,
      hchar hmp (fun n ↦ b.target.sub (b.image (hB n).1))
        (fun n ↦ (hB_map n).1) (fun n ↦ (hB_map n).2) hJ]
  refine forall_congr' fun n ↦ ?_
  constructor
  · intro hall q' hq'
    obtain ⟨q, hq, rfl⟩ := (b.small (hB n).1 (hBsz n)).mp hq'
    have hqK := b.source.small (hB n).1 (hBsz n) hq
    have hiff := hIH n q ((hB n).2.1 hq) hqK (part (Q n) J) ((hQ_cut n).generic hJ)
    rw [mem_part, mem_part, and_iff_right ((hB n).2.1 hq),
      and_iff_right ((hB_map n).1 (b.map q) hq').1] at hiff
    exact mt hiff.mpr (hall q hq)
  · intro hall q hq
    have hqK := b.source.small (hB n).1 (hBsz n) hq
    have hq' : b.map q ∈ b.map (B n) := (b.small (hB n).1 (hBsz n)).mpr ⟨q, hq, rfl⟩
    have hiff := hIH n q ((hB n).2.1 hq) hqK (part (Q n) J) ((hQ_cut n).generic hJ)
    rw [mem_part, mem_part, and_iff_right ((hB n).2.1 hq),
      and_iff_right ((hB_map n).1 (b.map q) hq').1] at hiff
    exact mt hiff.mp (hall (b.map q) hq')

/-- Long-limit step: if `p` belongs to a complete suborder `Q` fixed by `b` on which `b`
preserves generic membership, then `p` and `b.map p` belong to the same `P`-generics. -/
theorem equiv_step_long {W : CTM.{u}} {θ K : ZFSet.{u}}
    {P Q : ForcingPoset W.carrier} (b : Bridge W.carrier W.carrier θ K)
    (hc : Cut Q P) {p : ZFSet.{u}} (hp : p ∈ Q.P) (hmp : b.map p ∈ Q.P)
    (hIH : ∀ J, IsGeneric Q J → (p ∈ J ↔ b.map p ∈ J)) :
    ∀ J, IsGeneric P J → (p ∈ J ↔ b.map p ∈ J) := by
  intro J hJ
  have hiff := hIH (part Q J) (hc.generic hJ)
  rwa [mem_part, mem_part, and_iff_right hp, and_iff_right hmp] at hiff

end TopologyByExample.Forcing.CaptureFinal
