/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MillerModels.IterationGrouping
public import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.MillerModels.SlalomApproximation

/-!
# Simultaneous approximation in iterations with the Laver property

Consider a countable support iteration of length `ω₂` over a model of CH whose iterands have the
Laver property and satisfy the isomorphism condition. If Miller forcing is used at the limit
stages, then the principle `MillerApproximationIn` holds in the last model.

The assignment of small sets of functions is reflected to a limit stage. By the Laver property of
the rest of the iteration, the restrictions of a set of naturals of the last model to the values
of the next Miller real are captured by a slalom of the next stage, and so the set is guessed by a
sequence of the model of the limit stage.

The reflection and the last step follow the proof for the Miller iteration written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel MillerReflect ProperIteration ProperPreservation PartitionForcing

section Reflect

variable {N : Set ZFSet.{u}} [TransitiveModel N] {F : ZFSet.{u}}
  {P : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The members of the set assigned by `F` to the sequence with code `x` satisfy `P · α`. -/
private def AllAt (N : Set ZFSet.{u}) [TransitiveModel N] (F : ZFSet.{u})
    (P : ZFSet.{u} → ZFSet.{u} → Prop) (x α : ZFSet.{u}) : Prop :=
  ∀ a ∈ funsIn N ZFSet.omega (powersetIn N ZFSet.omega), Rows N x a →
    ∀ B ∈ powersetIn N (omegaFunsIn N), ZFSet.pair a B ∈ F → ∀ y ∈ B, P y α

private theorem allAt_def (hf : F ∈ N) (hp : Definable2 N P) : Definable2 N (AllAt N F P) :=
  DefinablePred.ball_const trans (funsIn_mem omega_mem (powersetIn_mem omega_mem))
    (((rows_def (N := N)).reindex (fun | 0 => 1 | _ => 0)).imp
      (DefinablePred.ball_const trans (powersetIn_mem omegaFunsIn_mem)
        ((Delta0Pred.pair_mem_const trans nonempty hf 1 0).toDefinable.imp
          (DefinablePred.ball trans 0 (hp.reindex (fun | 0 => 0 | _ => 4))))))

end Reflect

namespace StageReflect

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hG : IsGeneric (full S) G) {F : ZFSet.{u}}

/-- For an assignment of sets of at most `ℵ₁` functions to the sequences of sets of naturals of
the last model, some stage of uncountable cofinality contains all functions assigned to its
sequences. -/
theorem reflect_approximation_of_chStages (hAll : CHStages S)
    (hF : F ∈ (finalModel hG).carrier)
    (hFunc : ZFSet.IsFunc (funsIn (finalModel hG).carrier ZFSet.omega
      (powersetIn (finalModel hG).carrier ZFSet.omega))
      (powersetIn (finalModel hG).carrier (omegaFunsIn (finalModel hG).carrier)) F)
    (hsmall : ∀ a ∈ funsIn (finalModel hG).carrier ZFSet.omega
      (powersetIn (finalModel hG).carrier ZFSet.omega),
      HasInjectionIn (finalModel hG).carrier (apply F a) (aleph1In (finalModel hG).carrier)) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧
      ∀ a ∈ funsIn (finalModel hG).carrier ZFSet.omega
        (powersetIn (finalModel hG).carrier ZFSet.omega), a ∈ (stage hG hα).carrier →
        ∀ b ∈ apply F a, b ∈ (stage hG hα).carrier := by
  let N := (finalModel hG).carrier
  have : TransitiveModel N := (finalModel hG).model
  let Z := ZFSet.prod ZFSet.omega.{u} ZFSet.omega
  have hz : Z ∈ M.carrier := prod_mem omega_mem omega_mem
  have hc : IsCountableIn M.carrier Z := hasInjectionIn_omega_prod_omega
  let P := Appears S G Z
  let U := funsIn N ZFSet.omega (powersetIn N ZFSet.omega)
  have hd : Definable2 N P := appears_def hG hz
  have hT : Definable2 N (AllAt N F P) := allAt_def hF hd
  have hB (a) (ha : a ∈ U) := (mem_powersetIn omegaFunsIn_mem).mp
    (apply_mem_codomain hFunc ha)
  have hh (x) (_ : x ∈ powersetIn N Z) : ∃ α ∈ aleph2In M.carrier, AllAt N F P x α := by
    by_cases he : ∃ a ∈ U, Rows N x a
    · obtain ⟨a, ha, hr⟩ := he
      have hp (b) (hb : b ∈ apply F a) : ∃ β ∈ aleph2In M.carrier, P b β := by
        obtain ⟨hbm, hbf⟩ := mem_omegaFunsIn.mp ((hB a ha).2 hb)
        exact appears_of_chStages hG hAll hz hc hbm hbf.1
      obtain ⟨α, hα, hαp⟩ := uniform_of_chStages hG hAll (hB a ha).1 (hsmall a ha) hd hp
        (fun _ _ _ _ h ↦ fun hy ↦ Appears.mono hy h)
      refine ⟨α, hα, fun a' ha' hr' B _ hb ↦ ?_⟩
      have heq := rows_unique ha ha' hr hr'
      subst a'
      exact apply_eq_of_mem (isFunction_of_isFunc hFunc) hb ▸ hαp
    · exact ⟨_, aleph1In_mem_aleph2In, fun a ha hr ↦ (he ⟨a, ha, hr⟩).elim⟩
  obtain ⟨α, hα, hcb, ht⟩ := reflect_of_chStages hG hAll hz hc hT hh
    (fun _ _ _ _ hs h a ha hr B hB he b hb ↦ Appears.mono (h a ha hr B hB he b hb) hs)
  refine ⟨α, hα, hcb, fun a ha ham b hb ↦ ?_⟩
  have haf := ((mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp ha).2
  obtain ⟨x, hx, hr⟩ := rows_exist ham haf
  have hp := ht x hx a ha hr _ (apply_mem_codomain hFunc ha)
    (pair_apply_mem (isFunction_of_isFunc hFunc) ((dom_eq_of_isFunc hFunc).symm ▸ ha)) b hb
  exact (appears_iff hG hα hz (mem_omegaFunsIn.mp ((hB a ha).2 hb)).2.1).mp hp

@[inherit_doc reflect_approximation_of_chStages]
theorem reflect_approximation (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hF : F ∈ (finalModel hG).carrier)
    (hFunc : ZFSet.IsFunc (funsIn (finalModel hG).carrier ZFSet.omega
      (powersetIn (finalModel hG).carrier ZFSet.omega))
      (powersetIn (finalModel hG).carrier (omegaFunsIn (finalModel hG).carrier)) F)
    (hsmall : ∀ a ∈ funsIn (finalModel hG).carrier ZFSet.omega
      (powersetIn (finalModel hG).carrier ZFSet.omega),
      HasInjectionIn (finalModel hG).carrier (apply F a) (aleph1In (finalModel hG).carrier)) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧
      ∀ a ∈ funsIn (finalModel hG).carrier ZFSet.omega
        (powersetIn (finalModel hG).carrier ZFSet.omega), a ∈ (stage hG hα).carrier →
        ∀ b ∈ apply F a, b ∈ (stage hG hα).carrier :=
  reflect_approximation_of_chStages hG (hAll.chStages hCH) hF hFunc hsmall

end StageReflect

namespace ProperIteration

/-- The poset adds a function `d` with the following property, for every larger model `W` which
has the Laver property over the generic extension: for each set `x` of naturals in `W` there is a
sequence `a` of sets of naturals in the ground model such that every function `b` of the ground
model satisfies `b n < d n` and `x ∩ b n = a n ∩ b n` for some `n`. -/
@[expose] def AddsPredictor (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ d ∈ omegaFunsIn (N.extend Q hH).carrier,
    ∀ L W : CTM.{u}, L.carrier ⊆ N.carrier → (N.extend Q hH).carrier ⊆ W.carrier →
      Localizes L.carrier (N.extend Q hH).carrier W.carrier →
      ∀ x ∈ powersetIn W.carrier ZFSet.omega,
        ∃ a ∈ funsIn N.carrier ZFSet.omega (powersetIn N.carrier ZFSet.omega),
          ∀ b ∈ omegaFunsIn N.carrier, ∃ n ∈ ZFSet.omega, apply b n ∈ apply d n ∧
            ∀ j ∈ apply b n, (j ∈ x ↔ j ∈ apply a n)

/-- The successor function is represented in every model. -/
theorem exists_width_succ (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ γ, Width V (fun n ↦ n + 1) γ :=
  exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
    ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩

/-- Under the Laver property the restrictions of a set of naturals to the values of a function
are captured by a slalom whose `n`-th value has at most `n + 1` members. -/
theorem exists_slim_restrictions {L V W : CTM.{u}} (hLV : L.carrier ⊆ V.carrier)
    (hVW : V.carrier ⊆ W.carrier) (hloc : Localizes L.carrier V.carrier W.carrier)
    {g x : ZFSet.{u}} (hg : g ∈ omegaFunsIn V.carrier) (hx : x ∈ powersetIn W.carrier ZFSet.omega) :
    ∃ S, Slim V.carrier (powersetIn L.carrier ZFSet.omega) (fun n ↦ n + 1) S ∧
      ∀ n ∈ ZFSet.omega, ∃ w, ZFSet.pair n w ∈ S ∧ ∀ j ∈ apply g n, (j ∈ x ↔ j ∈ w) := by
  obtain ⟨hgV, hgf⟩ := mem_omegaFunsIn.mp hg
  have hgW := hVW hgV
  have hxW := ((mem_powersetIn omega_mem).mp hx).1
  let X := powersetIn L.carrier ZFSet.omega
  have hX : X ∈ L.carrier := powersetIn_mem omega_mem
  have hXV := hLV hX
  have hXW := hVW hXV
  obtain ⟨γ, hγ⟩ := exists_width_succ L.carrier
  let F := ZFSet.pairSep (fun n w ↦ ∃ i ∈ ZFSet.omega, ZFSet.pair n i ∈ g ∧ w ⊆ i) ZFSet.omega X
  have hF : F ∈ V.carrier := by
    have hd : Definable2 V.carrier fun n w ↦
      ∃ i ∈ ZFSet.omega, ZFSet.pair n i ∈ g ∧ w ⊆ i := by zfdef
    exact pairSep_mem hd omega_mem hXV
  let f := ZFSet.pairSep (fun n w ↦ ∃ i ∈ ZFSet.omega, ZFSet.pair n i ∈ g ∧ w ⊆ i ∧
    ∀ j ∈ i, (j ∈ x ↔ j ∈ w)) ZFSet.omega X
  have hf : f ∈ W.carrier := by
    have hd : Definable2 W.carrier fun n w ↦ ∃ i ∈ ZFSet.omega, ZFSet.pair n i ∈ g ∧ w ⊆ i ∧
      ∀ j ∈ i, (j ∈ x ↔ j ∈ w) := by zfdef
    exact pairSep_mem hd omega_mem hXW
  have hff : ZFSet.IsFunc ZFSet.omega X f := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, w, hw, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hw⟩
    · obtain ⟨i, hi, hiu⟩ := hgf.2 n hn
      have hiw := (ZFSet.pair_mem_prod.mp (hgf.1 hi)).2
      have hfin : {j | j ∈ i ∧ j ∈ x}.Finite := by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hiw
        have hk : {j | j ∈ zfNat.{u} k}.Finite :=
          Set.encard_ne_top_iff.mp (ne_of_eq_of_ne (size_zfNat k) (ENat.natCast_ne_top k))
        exact hk.subset fun j hj ↦ hj.1
      have hiω := isOrdinal_omega.isTransitive _ hiw
      obtain ⟨w, hw, hwx⟩ := finite_mem (V := L.carrier) hfin
        (fun j hj ↦ trans omega_mem (hiω hj.1))
      refine ⟨w, ZFSet.mem_pairSep.mpr ⟨n, hn, w, (mem_powersetIn omega_mem).mpr
        ⟨hw, fun j hj ↦ hiω ((hwx j).mp hj).1⟩, rfl, i, hiw, hi, fun j hj ↦ ((hwx j).mp hj).1,
        fun j hj ↦ ⟨fun h ↦ (hwx j).mpr ⟨hj, h⟩, fun h ↦ ((hwx j).mp h).2⟩⟩, fun w' hw' ↦ ?_⟩
      obtain ⟨n', -, v, -, he, i', -, hi', hvi, hv⟩ := ZFSet.mem_pairSep.mp hw'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain rfl := hiu i' hi'
      refine ZFSet.ext fun j ↦ ⟨fun hj ↦ (hwx j).mpr ⟨hvi hj, (hv j (hvi hj)).mpr hj⟩, fun hj ↦ ?_⟩
      obtain ⟨hji, hjx⟩ := (hwx j).mp hj
      exact (hv j hji).mp hjx
  have hfin (n : ℕ) : (slice F n).Finite := by
    obtain ⟨i, hi, hiu⟩ := hgf.2 (zfNat n) (zfNat_mem_omega n)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgf.1 hi)).2
    have hk : {w | w ∈ powersetIn L.carrier (zfNat.{u} k)}.Finite :=
      Set.finite_of_encard_le_coe (k := 2 ^ k)
        ((size_powersetIn (V := L.carrier) k).trans (by push_cast; rfl)).le
    refine hk.subset fun w hw ↦ ?_
    obtain ⟨n', -, v, hv, he, i', -, hi', hvi⟩ := ZFSet.mem_pairSep.mp hw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain rfl := hiu i' hi'
    exact (mem_powersetIn (trans omega_mem (zfNat_mem_omega k))).mpr
      ⟨((mem_powersetIn omega_mem).mp hv).1, hvi⟩
  obtain ⟨S, hS, hfS⟩ := hloc _ γ hγ (fun k ↦ ⟨k, fun n hn ↦ hn.trans n.le_succ⟩)
    (fun n ↦ n.succ_pos) X hX F hF
    (fun z hz ↦ by
      obtain ⟨n, hn, w, hw, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hw⟩) hfin f hf hff
    (fun z hz ↦ by
      obtain ⟨n, hn, w, hw, rfl, i, hi, hni, hwi, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.mem_pairSep.mpr ⟨n, hn, w, hw, rfl, i, hi, hni, hwi⟩)
  refine ⟨S, hS, fun n hn ↦ ?_⟩
  obtain ⟨w, hw, -⟩ := hff.2 n hn
  obtain ⟨n', -, v, -, he, i, -, hi, -, h⟩ := ZFSet.mem_pairSep.mp hw
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨w, hfS hw, by rwa [apply_eq_of_mem (isFunction_of_isFunc hgf) hi]⟩

/-- Miller forcing adds a predictor. -/
theorem addsPredictor_miller (N : CTM.{u}) : AddsPredictor N (millerPoset N.carrier) := by
  intro H hH
  obtain ⟨d, hd, h⟩ := MillerSlalom.exists_predictor N hH
  refine ⟨d, hd, fun L W hLN hNW hloc x hx ↦ ?_⟩
  obtain ⟨S, hS, hSx⟩ := exists_slim_restrictions
    (hLN.trans (subset_genericExtension _ hH.one_mem)) hNW hloc (millerReal_mem_omegaFunsIn N hH) hx
  obtain ⟨γ, hγ⟩ := exists_width_succ N.carrier
  refine h x _ γ S hγ ⟨hS.mem, fun z hz ↦ ?_, hS.bound⟩ hSx
  obtain ⟨n, hn, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hS.sub hz)
  obtain ⟨hw, hwω⟩ := (mem_powersetIn omega_mem).mp hw
  exact ZFSet.pair_mem_prod.mpr ⟨hn, (mem_powersetIn omega_mem).mpr ⟨hLN hw, hwω⟩⟩

/-- The Miller iterand adds a predictor. -/
theorem supplies_miller_addsPredictor {M : CTM.{u}} : Supplies (millerIterSpec M) AddsPredictor :=
  supplies_miller.mono fun N _ h ↦ h ▸ addsPredictor_miller N

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

open StageReflect

/-- **A predictor for all reals of the last model.** Suppose that all iterands have the Laver
property, and that the iterand at `α` adds a predictor. Then the model of the next stage has a
function `d` with the following property. For each set `x` of naturals in the last model there is a
sequence `a` of sets of naturals in the model of stage `α`, such that every function `b` of that
model satisfies `b n < d n` and `x ∩ b n = a n ∩ b n` for some `n`. -/
theorem exists_stage_predictor (hP : CSIterAllProper M S) (hL : AllLaver S)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier)
    (hQ : ∀ K (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hα)) K),
      AddsPredictor (M.extend _ hK) ((csIterStageQ M S hα).eval hK)) :
    let N := (stage hG hα).carrier
    ∃ d ∈ omegaFunsIn (stage hG (isLimitOrdinal_aleph2In.2.2 _ hα)).carrier,
      ∀ x ∈ powersetIn (M.extend _ hG).carrier ZFSet.omega,
        ∃ a ∈ funsIn N ZFSet.omega (powersetIn N ZFSet.omega),
          ∀ b ∈ omegaFunsIn N, ∃ n ∈ ZFSet.omega, apply b n ∈ apply d n ∧
            ∀ j ∈ apply b n, (j ∈ x ↔ j ∈ apply a n) := by
  have hsα : insert α α ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hα
  have hd := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hsα
  have hdk := csIter_subset_kappa S hd
  have hJ := csIter_generic_restrict S hd (ZFSet.mem_insert _ _) hdk hG
  obtain ⟨hK, H, hH, he⟩ := exists_split_restrict (S := S) hα hd hJ
  have hst : stage hG hα = M.extend _ hK := by
    have heq {K K' : Set ZFSet.{u}} (h : K = K')
        (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hα)) K)
        (hK' : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hα)) K') :
        M.extend _ hK = M.extend _ hK' := by subst h; rfl
    refine heq ?_ (generic_upTo hG hα) hK
    exact Set.ext fun p ↦ ⟨fun h ↦ ⟨h.1,
      csIterP_mono S (trans aleph2In_mem hα) (trans aleph2In_mem hsα)
        (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) h.1, h.2⟩, fun h ↦ ⟨h.1, h.2.2⟩⟩
  have hloc := laver_iteration hP hL _ (ZFSet.mem_insert _ _) _ hd hdk G hG
  have hle := restrict_extension_subset (S := S) (hd := hd) (hk := ZFSet.mem_insert _ _) hdk hG
  rw [he] at hloc hle
  obtain ⟨d, hdm, hpred⟩ := hQ _ hK H hH
  have h := hpred M (M.extend _ hG) (subset_genericExtension _ hK.one_mem) hle hloc
  rw [← hst] at h
  exact ⟨d, mem_omegaFunsIn.mpr (he.symm ▸ mem_omegaFunsIn.mp hdm), h⟩

/-- In the iteration of Miller forcing each stage adds a predictor for all reals of the last
model. -/
theorem millerIter_predictor (hG : IsGeneric (millerIterPoset M) G) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) :
    let N := (stage hG hα).carrier
    ∃ d ∈ omegaFunsIn (stage hG (isLimitOrdinal_aleph2In.2.2 _ hα)).carrier,
      ∀ x ∈ powersetIn (M.extend _ hG).carrier ZFSet.omega,
        ∃ a ∈ funsIn N ZFSet.omega (powersetIn N ZFSet.omega),
          ∀ b ∈ omegaFunsIn N, ∃ n ∈ ZFSet.omega, apply b n ∈ apply d n ∧
            ∀ j ∈ apply b n, (j ∈ x ↔ j ∈ apply a n) :=
  exists_stage_predictor allPic_miller.proper supplies_miller_hasLaverProperty.stage hG hα
    (supplies_miller_addsPredictor.stage α hα)

/-- **Predictors after limit stages give simultaneous approximation**, if all iterands have the
Laver property. -/
theorem CHStages.millerApproximationIn (hAll : CHStages S) (hL : AllLaver S)
    (hG : IsGeneric (full S) G) (hS : AfterLimits hG AddsPredictor) :
    MillerApproximationIn (M.extend _ hG).carrier := by
  intro F hF hFunc hsmall
  obtain ⟨α, hα, hcb, href⟩ := reflect_approximation_of_chStages hG hAll hF hFunc hsmall
  have hl := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hα)
    (ground_subset hG (trans aleph2In_mem hα)) hcb
  obtain ⟨β, hβ, hαβ, -, he, hβS⟩ := hS α hα hl
  have hsub := stage_subset hG hβ
  obtain ⟨d, hd, hpred⟩ := exists_stage_predictor hAll.proper hL hG hβ hβS
  obtain ⟨hdV, hdf⟩ := mem_omegaFunsIn.mp hd
  refine ⟨d, mem_omegaFunsIn.mpr ⟨stage_subset hG _ hdV, hdf⟩, fun x hx ↦ ?_⟩
  obtain ⟨a, ha, h⟩ := hpred x hx
  have ha' : a ∈ funsIn (M.extend _ hG).carrier ZFSet.omega
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) := by
    obtain ⟨ham, haf⟩ := (mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp ha
    refine (mem_funsIn omega_mem (powersetIn_mem omega_mem)).mpr ⟨hsub ham, fun p hp ↦ ?_, haf.2⟩
    obtain ⟨j, hj, z, hz, rfl⟩ := ZFSet.mem_prod.mp (haf.1 hp)
    obtain ⟨hzm, hzω⟩ := (mem_powersetIn omega_mem).mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hj, (mem_powersetIn omega_mem).mpr ⟨hsub hzm, hzω⟩⟩
  rw [he] at ha
  have ham := ((mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp ha).1
  refine ⟨a, ha', fun b hb ↦ h b (mem_omegaFunsIn.mpr ⟨hαβ (href a ha' ham b hb), ?_⟩)⟩
  exact (mem_omegaFunsIn.mp
    (((mem_powersetIn omegaFunsIn_mem).mp (apply_mem_codomain hFunc ha')).2 hb)).2

/-- **Predictors at limit stages give simultaneous approximation**, if all iterands have the
Laver property. -/
theorem AllPic.millerApproximationIn (hAll : AllPic S) (hL : AllLaver S) (hCH : CHIn M.carrier)
    (hS : AtLimits S AddsPredictor)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    MillerApproximationIn (M.extend _ hG).carrier :=
  (hAll.chStages hCH).millerApproximationIn hL hG (hS.afterLimits hG)

end ProperIteration

/-- Laver forcing adds groupings at all stages. -/
theorem supplies_laver_addsGrouping {M : CTM.{u}} : Supplies (laverIterSpec M) AddsGrouping :=
  supplies_laver.mono fun N _ h ↦ h ▸ addsGrouping_laver N

/-- Miller forcing adds groupings at all stages. -/
theorem supplies_miller_addsGrouping {M : CTM.{u}} : Supplies (millerIterSpec M) AddsGrouping :=
  supplies_miller.mono fun N _ h ↦ h ▸ addsGrouping_miller N

end TopologyByExample.Forcing
