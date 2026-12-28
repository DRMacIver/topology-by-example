/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomEscape.SuccessorCovers

/-!
# Carrying a condition through one random stage

A hit specifies a late input, an answer and a common extension witnessing a
predicate. For the successor step, a cover by answers below a bound fills
three quarters of a cylinder. A tree dense in the same cylinder must have
positive intersection with one of these answers. Appending a label for
the pruned intersection retains every requirement on the preceding stage
that persists under strengthening and decreasing the answer.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel

/-- Every condition can be strengthened to meet the relation at an arbitrarily
late input, with a requirement on the input, answer and strengthened condition. -/
def Hits (M : Set ZFSet.{u}) [TransitiveModel M] (le α U : ZFSet.{u})
    (C : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ p ∈ fsDomain M α, ∀ N ∈ ZFSet.omega,
    ∃ m ∈ ZFSet.omega, N ⊆ m ∧ ∃ k ∈ ZFSet.omega, ∃ r ∈ fsDomain M α,
      ZFSet.pair (ZFSet.pair m k) r ∈ U ∧
      ∃ q ∈ fsDomain M α, ZFSet.pair q p ∈ le ∧ ZFSet.pair q r ∈ le ∧ C m k q

private def covered (s e G S : ZFSet.{u}) : ZFSet.{u} :=
  fsRndCylTree s ∩ ZFSet.sep (fun t ↦ ∃ ξ ∈ S, t ∈ fsRndEffTree e G ξ) rndBinSeqs

private theorem overlap {M : Set ZFSet.{u}} {s e G ξ S : ZFSet.{u}} {n : ℕ}
    (hs : s ∈ rndLevel (zfNat n)) (hf : IsFiniteIn M S)
    (hp : (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) ≤ fsRndMeas (covered s e G {ξ}))
    (hS : (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) ≤ fsRndMeas (covered s e G S)) :
    ∃ η ∈ S, 0 < fsRndMeas (fsRndEffTree e G ξ ∩ fsRndEffTree e G η) := by
  have hpos : 0 < fsRndMeas (covered s e G {ξ} ∩ covered s e G S) := by
    have hge := fsRndMeas_inter_cyl_ge (A := covered s e G {ξ}) (B := covered s e G S) hs
      (fun _ ht ↦ (ZFSet.mem_inter.mp ht).1) (fun _ ht ↦ (ZFSet.mem_inter.mp ht).1)
    have hhalf : (0 : ℝ) < (1 / 2 : ℝ) * (1 / (2 : ℝ) ^ n) := by positivity
    linarith
  obtain ⟨d, g, _, hg⟩ := hf
  let code (i : Fin d) := apply g (zfNat i.val)
  have hc (i : Fin d) : code i ∈ S :=
    apply_mem_codomain hg.1.1 (zfNat_mem_iff.mpr i.isLt)
  have hsub : covered s e G {ξ} ∩ covered s e G S ⊆ fsRndEffTree e G ξ ∩
      ZFSet.sep (fun t ↦ ∃ i ∈ (Finset.univ : Finset (Fin d)),
        t ∈ fsRndEffTree e G (code i)) rndBinSeqs := by
    intro t ht
    obtain ⟨htp, hts⟩ := ZFSet.mem_inter.mp ht
    obtain ⟨_, η, hη, hp'⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp htp).2
    obtain rfl := ZFSet.mem_singleton.mp hη
    obtain ⟨htb, ζ, hζ, hζt⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hts).2
    obtain ⟨j, hj, hjζ⟩ := hg.2.2 ζ hζ
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega d) hj)
    let a : Fin d := ⟨i, zfNat_mem_iff.mp hj⟩
    have hca : code a = ζ := apply_eq_of_mem (isFunction_of_isFunc hg.1.1) hjζ
    exact ZFSet.mem_inter.mpr ⟨hp', ZFSet.mem_sep.mpr
      ⟨htb, a, Finset.mem_univ _, hca.symm ▸ hζt⟩⟩
  obtain ⟨i, _, hi⟩ := exists_pos_fsRndMeas_of_biUnion (Finset.univ : Finset (Fin d))
    (fun i ↦ fsRndEffTree e G (code i))
    (fun i _ ↦ (fsRndEffTree_isPrunedTree e G (code i)).1)
    (fsRndEffTree e G ξ) (fsRndEffTree_isPrunedTree e G ξ).1
    (lt_of_lt_of_le hpos (fsRndMeas_mono hsub))
  exact ⟨_, hc i, hi⟩

private theorem common_label (M : CTM.{u}) {book β e ξ η : ZFSet.{u}}
    (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hβ : β ∈ aleph2In M.carrier) (he : e ∈ M.carrier)
    (hstage : FSRandomStageWith M.carrier β (fsIterLe M.carrier book β) (apply book β) e)
    (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K)
    (hpos : let P := fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)
      0 < fsRndMeas (fsRndEffTree e (genericSet P K) ξ ∩ fsRndEffTree e (genericSet P K) η)) :
    ∃ ζ ∈ aleph1In M.carrier, ∃ v ∈ K,
      FSNameMem (fsDomain M.carrier β) (fsIterLe M.carrier book β) (apply book β) v ζ ξ ∧
      FSNameMem (fsDomain M.carrier β) (fsIterLe M.carrier book β) (apply book β) v ζ η := by
  let P := fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)
  let G := genericSet P K
  let N := (M.extend P hK).carrier
  have : TransitiveModel N := (M.extend P hK).model
  have hN : M.carrier ⊆ N := subset_genericExtension P hK.one_mem
  have hG : G ∈ N := genericSet_mem_genericExtension P hK.toIsFilter
  have hβM := trans aleph2In_mem hβ
  have htξ := fsRndEffTree_mem_ext hN hβM hstage.2.2.1 hξ hG
  have htη := fsRndEffTree_mem_ext hN hβM hstage.2.2.1 hη hG
  let T := fsRndEffTree e G ξ ∩ fsRndEffTree e G η
  have ht : rndIsTree T :=
    ⟨fun _ h ↦ (fsRndEffTree_isPrunedTree _ _ _).1.1 (ZFSet.mem_inter.mp h).1,
      fun t h d hd hsub ↦ ZFSet.mem_inter.mpr
        ⟨(fsRndEffTree_isPrunedTree _ _ _).1.2 t (ZFSet.mem_inter.mp h).1 d hd hsub,
         (fsRndEffTree_isPrunedTree _ _ _).1.2 t (ZFSet.mem_inter.mp h).2 d hd hsub⟩⟩
  have hm : rndPrune T ∈ N := rndPrune_mem (inter_mem htξ htη)
  have hμ : 0 < rndMeas T := (fsRndMeas_eq_rndMeas T) ▸ hpos
  have hp : 0 < fsRndMeas (rndPrune T) := by
    rw [fsRndMeas_eq_rndMeas, rndMeas_rndPrune ht]
    exact hμ
  obtain ⟨ζ, hζ, hz⟩ := (fsRandomStageWith_eval_spec M hb hbf hβ he hstage K hK).2
    (rndPrune T) hm (rndPrune_isPrunedTree_of_pos ht hμ) hp
  have hsub : fsRndEffTree e G ζ ⊆ T := by
    change fsRndEffTree e (genericSet P K) ζ ⊆ T
    rw [hz]
    exact ZFSet.sep_subset
  obtain ⟨u, hu, huξ⟩ := exists_cond_forcing_effSub M hb hbf hβ he hstage.2.2.1 hζ hξ hK
    (fun _ h ↦ (ZFSet.mem_inter.mp (hsub h)).1)
  obtain ⟨v, hv, hvη⟩ := exists_cond_forcing_effSub M hb hbf hβ he hstage.2.2.1 hζ hη hK
    (fun _ h ↦ (ZFSet.mem_inter.mp (hsub h)).2)
  obtain ⟨w, hw, hwu, hwv⟩ := hK.directed hu hv
  refine ⟨ζ, hζ, w, hw, (hstage.2.2.2.2 _ (hK.subset hw) _ hζ _ hξ).mpr ?_,
    (hstage.2.2.2.2 _ (hK.subset hw) _ hζ _ hη).mpr ?_⟩
  · exact fun s hs q hq hqw ↦ huξ s hs q hq (P.le_trans hqw hwu)
  exact fun s hs q hq hqw ↦ hvη s hs q hq (P.le_trans hqw hwv)

/-- Lift hits for the cylinder covers at stage `β` to hits at the next random stage.
The requirement can change as long as it is inherited when the answer decreases
and the witnessing condition is strengthened. -/
theorem hits_succ (M : CTM.{u}) {book eBook β U : ZFSet.{u}}
    {C D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) (apply book α) (apply eBook α))
    (hβ2 : β ∈ aleph2In M.carrier) (hUM : U ∈ M.carrier)
    (hstep : ∀ m ∈ ZFSet.omega, ∀ K ∈ ZFSet.omega, ∀ k ∈ K,
      ∀ w ∈ fsDomain M.carrier β, ∀ q ∈ fsDomain M.carrier (insert β β),
      ZFSet.pair q w ∈ fsIterLe M.carrier book (aleph2In M.carrier) → C m K w → D m k q)
    (hSuccCov : ∀ s ∈ rndBinSeqs, ∃ V,
      (∀ m ∈ ZFSet.omega, ∀ K ∈ ZFSet.omega, ∀ w ∈ fsDomain M.carrier β,
        ZFSet.pair (ZFSet.pair m K) w ∈ V →
          SuccCovers M.carrier (fsIterLe M.carrier book (aleph2In M.carrier)) eBook β U s m K w) ∧
      Hits M.carrier (fsIterLe M.carrier book (aleph2In M.carrier)) β V C) :
    Hits M.carrier (fsIterLe M.carrier book (aleph2In M.carrier)) (insert β β) U D := by
  classical
  have hβM := trans aleph2In_mem hβ2
  have hβSub := isOrdinal_aleph2In.isTransitive _ hβ2
  have hSuccM := trans aleph2In_mem (succ_mem_aleph2In hβ2)
  have hsub : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  let P := fsIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  let le₂ := fsIterLe M.carrier book (aleph2In M.carrier)
  have heFuns : ∀ α ∈ aleph2In M.carrier,
      apply eBook α ∈ funsIn M.carrier (aleph1In M.carrier) (fsRndTreeNames M.carrier α) :=
    fun α hα ↦ (mem_funsIn aleph1In_mem (fsRndTreeNames_mem (trans aleph2In_mem hα))).mpr
      ⟨apply_mem heBookM (trans aleph2In_mem hα), (heBookSpec α hα).2.2.1⟩
  intro p hp N hNW
  have hpβ := restrict_mem_fsDomain hSuccM hβM hsub hp
  let ξp := if β ∈ dom p then apply p β else ∅
  have hξp : ξp ∈ aleph1In M.carrier := by
    dsimp only [ξp]
    split_ifs with h
    · exact (ZFSet.pair_mem_prod.mp (((mem_fsDomain hSuccM).mp hp).2.1
        (pair_apply_mem ((mem_fsDomain hSuccM).mp hp).2.2.1 h))).2
    exact omega_subset_aleph1In ZFSet.omega_zero
  -- Find a cylinder where the tree of p is dense, and force this density below p ↾ β.
  obtain ⟨K, hK, hpβK⟩ := exists_generic M P hpβ
  have ht := (fsRndEffTree_isPrunedTree (apply eBook β) (genericSet P K) ξp).1
  have hpos := fsRndEffTree_posMeas (apply eBook β) (genericSet P K) ξp
  obtain ⟨n, s, hs, hd⟩ :=
    fsRnd_exists_dense_cyl ht hpos (θ := 3 / 4) (by norm_num) (by norm_num)
  have hSp : ({ξp} : ZFSet) ∈ M.carrier := singleton_mem (trans aleph1In_mem hξp)
  have hSpSub : ({ξp} : ZFSet) ⊆ aleph1In M.carrier :=
    fun _ h ↦ (ZFSet.mem_singleton.mp h) ▸ hξp
  have heq : covered s (apply eBook β) (genericSet P K) {ξp} =
      fsRndEffTree (apply eBook β) (genericSet P K) ξp ∩ fsRndCylTree s := by
    ext t
    simp only [covered, ZFSet.mem_inter, ZFSet.mem_sep, ZFSet.mem_singleton]
    exact ⟨fun ⟨h₁, _, _, rfl, h₂⟩ ↦ ⟨h₂, h₁⟩, fun ⟨h₂, h₁⟩ ↦ ⟨h₁, ht.1 h₂, ξp, rfl, h₂⟩⟩
  obtain ⟨u, huK, hu⟩ := exists_cond_fsRndUnionCovers M hBookM hBookFunc heBookM
    heFuns hβ2 hs hSp hSpSub hK (by
      unfold covered at heq
      dsimp only
      rw [heq]
      exact hd.le)
  obtain ⟨w₀, hw₀K, hw₀p, hw₀u⟩ := hK.directed hpβK huK
  have hw₀ := hK.subset hw₀K
  -- Retain the lower-stage witness w₁, which carries the requirement C.
  obtain ⟨V, hV, hhit⟩ := hSuccCov s (ZFSet.mem_sep.mp hs).1
  obtain ⟨m, hm, hNm, K₀, hK₀, wV, hwV, hInV, w₁, hw₁, hw₁w₀, hw₁wV, hc⟩ :=
    hhit w₀ hw₀ N hNW
  obtain ⟨F, hFFin, S, hSFin, hSFromF, hWCov⟩ := hV m hm K₀ hK₀ wV hwV hInV
  obtain ⟨hSM, hSSub, hSFinIn⟩ := (mem_finSubsetsIn aleph1In_mem).mp hSFin
  have h₁₀ := (mem_fsIterLe_iff_aleph2 hβSub hβM hw₁ hw₀).mpr hw₁w₀
  have h₁V := (mem_fsIterLe_iff_aleph2 hβSub hβM hw₁ hwV).mpr hw₁wV
  -- In a generic extension through w₁ both covers hold on the same cylinder.
  obtain ⟨K', hK', hw₁K'⟩ := exists_generic M P hw₁
  have huK' := hK'.upward (hK'.upward hw₁K' hw₀ h₁₀) (hK.subset huK) hw₀u
  have hwVK' := hK'.upward hw₁K' hwV h₁V
  have hMeasP := fsRndUnionCovers_sound M hBookM hBookFunc heFuns hβ2 hs hSp hSpSub hK' huK' hu
  have hMeasS := fsRndUnionCovers_sound M hBookM hBookFunc heFuns hβ2 hs hSM hSSub hK' hwVK' hWCov
  obtain ⟨ξ, hξS, hμ⟩ := overlap (e := apply eBook β) (G := genericSet P K') (ξ := ξp)
    hs hSFinIn hMeasP hMeasS
  obtain ⟨k, hk, r, hr, hInF, hwVr, hξr⟩ := hSFromF ξ hξS
  have hInU := ((mem_finSubsetsIn hUM).mp hFFin).2.1 hInF
  obtain ⟨ζ, hζ, v, hv, hvp, hvξ⟩ := common_label M hBookM hBookFunc hβ2 (apply_mem heBookM hβM)
    (heBookSpec β hβ2) hξp (hSSub hξS) hK' hμ
  -- Append the common label below w₁. The resulting condition also extends p and r.
  obtain ⟨w₂, hw₂K', hw₂w₁, hw₂v⟩ := hK'.directed hw₁K' hv
  have hw₂ := hK'.subset hw₂K'
  have hw₂p := P.le_trans hw₂w₁ (P.le_trans h₁₀ hw₀p)
  have hw₂r := P.le_trans hw₂w₁ (P.le_trans h₁V
    ((mem_fsIterLe_iff_aleph2 hβSub hβM hwV (restrict_mem_fsDomain hSuccM hβM hsub hr)).mpr hwVr))
  obtain ⟨hq, -, hle'⟩ := fsIter_insert_spec (book := book) hβ2 hw₂ hζ
  have hle (x) (hx : x ∈ fsDomain M.carrier (insert β β))
      (h : ZFSet.pair w₂ (restrict x β) ∈ fsIterLe M.carrier book β)
      (h' : β ∈ dom x → FSNameMem (fsDomain M.carrier β) (fsIterLe M.carrier book β)
        (apply book β) w₂ ζ (apply x β)) := (mem_fsIterLe_iff_aleph2
      (isOrdinal_aleph2In.isTransitive _ (succ_mem_aleph2In hβ2)) hSuccM hq hx).mp
        (hle' x hx h fun _ ↦ h')
  let q := insert (ZFSet.pair β ζ) w₂
  have hqp : ZFSet.pair q p ∈ le₂ := hle p hp hw₂p fun hβp ↦ by
    have he : ξp = apply p β := ite_eq_left hβp
    exact he ▸ fsNameMem_of_le (fun _ _ _ ha hb ↦ P.le_trans ha hb) hw₂v hvp
  have hqr : ZFSet.pair q r ∈ le₂ := hle r hr hw₂r fun hβr ↦ by
    rcases hξr with hpair | ⟨_, hnot⟩
    · have he := (apply_eq_of_mem ((mem_fsDomain hSuccM).mp hr).2.2.1 hpair).symm
      exact he ▸ fsNameMem_of_le (fun _ _ _ ha hb ↦ P.le_trans ha hb) hw₂v hvξ
    exact (hnot hβr).elim
  have hqw : ZFSet.pair q w₁ ∈ le₂ := by
    obtain ⟨h, hdom⟩ := (mem_fsDomain_iff_dom_subset hβM hSuccM hsub).mp hw₁
    refine hle w₁ h ?_ (fun hβw ↦ (ZFSet.mem_irrefl β (hdom hβw)).elim)
    rw [restrict_eq_self_of_mem_fsDomain hβM hw₁]
    exact hw₂w₁
  exact ⟨m, hm, hNm, k, isOrdinal_omega.isTransitive _ hK₀ hk, r, hr, hInU, q, hq, hqp, hqr,
    hstep m hm K₀ hK₀ k hk w₁ hw₁ q hq hqw hc⟩

end TopologyByExample.Forcing.RandomEscape
