/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiamondModels.Colouring
public import TopologyByExample.Forcing.PartitionPromise.Iterand
public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
public import TopologyByExample.Forcing.ConvergenceModels.Diamond.TraceGood
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.DiamondModels.Colouring
import all TopologyByExample.Forcing.DiamondModels.SamePart

/-!
# A colouring read from some coordinates

If the generic sets at certain coordinates of an iteration read functions on the natural numbers,
then there is a name for a colouring which is read from the coordinates `e(δ)`, where these are of
this kind. We also show that statements about the extension which depend only on the filter at
an earlier stage are forced by a condition of this filter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceIteration

open TransitiveModel PPointLimit DiamondModels Unpredictable Runs
open LaverHitting.Successor (stage)
open TreePoset (powN powN_mem)
open PartitionPromise (treeN treeN_mem isName_treeN)

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {O B Sh W e x : ZFSet.{u}}

/-- Some condition in `H`, which is a pair, has a first component which shows at `n` no value apart
from `l`. -/
@[expose] def Shows (Sh : ZFSet.{u}) (H : Set ZFSet.{u}) (n l : ZFSet.{u}) : Prop :=
  ∃ T F, ZFSet.pair T F ∈ H ∧ ∀ t ∈ T, ∀ k ∈ ZFSet.omega, Tr Sh t n k → k = l

/-- The conditions at the coordinates in `O` are pairs, and the generic filters read functions on
the natural numbers from the first components. For each countable family of infinite sets of the
extension by the previous stage, some condition decides the function on a part of the natural
numbers such that it takes all values at infinitely many members of each set in the family. -/
structure Reading (S : CSIterSpec M κ) (O B Sh : ZFSet.{u}) : Prop where
  names : ∀ p ∈ (top S).P, ∀ γ ∈ dom p, γ ∈ O → ∃ τ ∈ treeN M.carrier (top S).P,
    ∃ σ ∈ powN M.carrier (top S).P (treeN M.carrier (top S).P), apply p γ = opairName ∅ τ σ
  one : (top S).one = ∅
  sub : ∀ γ (hγ : γ ∈ κ), γ ∈ O → ∀ K (hK : IsGeneric (stage S hγ) K),
    ∀ T F, ZFSet.pair T F ∈ ((csIterStageQ M S hγ).eval hK).P → T ⊆ B
  read : ∀ γ (hγ : γ ∈ κ), γ ∈ O → ∀ K (hK : IsGeneric (stage S hγ) K) H,
    IsGeneric ((csIterStageQ M S hγ).eval hK) H → ∀ n ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega,
      Shows Sh H n l ∧ ∀ l' ∈ ZFSet.omega, Shows Sh H n l' → l' = l
  hit : ∀ γ (hγ : γ ∈ κ), γ ∈ O → ∀ K (hK : IsGeneric (stage S hγ) K),
    ∀ I ∈ (M.extend _ hK).carrier, IsCountableIn (M.extend _ hK).carrier I →
      ∀ Y ∈ (M.extend _ hK).carrier, (∀ i ∈ I, ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧
        ZFSet.pair i n ∈ Y) → ∃ T F, ZFSet.pair T F ∈ ((csIterStageQ M S hγ).eval hK).P ∧
          ∀ i ∈ I, ∀ l ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧
            ZFSet.pair i n ∈ Y ∧ ∀ t ∈ T, ∀ k ∈ ZFSet.omega, Tr Sh t n k → k = l

theorem Reading.val_pair (hS : Reading S O B Sh) {A : Set ZFSet.{u}} (hA : IsGeneric (top S) A)
    (τ σ : ZFSet.{u}) : val A (opairName ∅ τ σ) = ZFSet.pair (val A τ) (val A σ) :=
  val_opairName (hS.one ▸ hA.one_mem)

theorem Reading.val_subset (hS : Reading S O B Sh) {A : Set ZFSet.{u}} (hA : IsGeneric (top S) A)
    {p d τ σ : ZFSet.{u}} (hp : p ∈ (top S).P) (hdκ : d ∈ κ) (hdO : d ∈ O) (hd : d ∈ dom p)
    (h : restrict p d ∈ A) (hτ : apply p d = opairName ∅ τ σ) : val A τ ⊆ B := by
  have hb := ZFSet.mem_insert κ κ
  have hdi := ZFSet.mem_insert_of_mem κ hdκ
  have hK := upTo_generic hdi ((csIter_isOrdinal S hb).isTransitive d hdκ) hA
  obtain ⟨h2, h3⟩ := coord_name hb hdκ hp hd hdi
  have h4 := (((mem_csIterP S hb).mp hp).2.2.2.2 d hdκ hd).2
  refine hS.sub d hdκ hdO _ hK _ (val A σ) ?_
  rw [← hS.val_pair hA, ← hτ, ← val_upTo (hc := hdi) A h3, (csIterStageQ M S hdκ).eval_P]
  exact (truth_mem hK h2 (csIterStageQ M S hdκ).Q_P_mem h3 (csIterStageQ M S hdκ).Q_P_name).mpr
    ⟨_, ⟨res_mem hdi hp, h⟩, h4⟩

/-- The condition `q` gives the value `l` at `n` in the row `δ`, for `z = (δ, (n, l))`. -/
private def GivesPair (S : CSIterSpec M κ) (B Sh e z q : ZFSet.{u}) : Prop :=
  ∃ d ∈ κ, ∃ τ ∈ treeN M.carrier (top S).P,
    ∃ σ ∈ powN M.carrier (top S).P (treeN M.carrier (top S).P), ∃ p ∈ (top S).P,
      ZFSet.pair q p ∈ (top S).le ∧ ZFSet.pair d (opairName ∅ τ σ) ∈ p ∧ ∃ δ ∈ dom e,
        ∃ n ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, z = ZFSet.pair δ (ZFSet.pair n l) ∧
          ZFSet.pair δ d ∈ e ∧ DiamondModels.Avoids (top S) B Sh q n l τ

/-- The partial colouring. -/
private theorem exists_partial_name (hS : Reading S O B Sh) (hB : B ∈ M.carrier)
    (hSh : Sh ∈ M.carrier) (he : e ∈ M.carrier) (heb : IsFunction e)
    (heO : ∀ δ d, ZFSet.pair δ d ∈ e → d ∈ κ ∧ d ∈ O) :
    ∃ ν ∈ M.carrier, IsName (top S).P ν ∧
      ∀ A, IsGeneric (top S) A → ∀ δ d, ZFSet.pair δ d ∈ e → ∀ n ∈ ZFSet.omega,
        ∀ l ∈ ZFSet.omega, (Tr (val A ν) δ n l ↔ Shows Sh (coord A d) n l) := by
  have hb := ZFSet.mem_insert κ κ
  have hP := (P S hb).P_mem
  have hL := (P S hb).le_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hbM := csIter_mem_M S hb
  have hD := dom_mem he
  have hput := definable_putsIn (P S hb)
  have hU := treeN_mem (M := M.carrier) hP
  have hF := powN_mem hP hU
  have hop := definable3_opairName (empty_mem M.carrier)
  have hR : Definable2 M.carrier (GivesPair S B Sh e) := by
    unfold GivesPair DiamondModels.Avoids
    have hX := values_mem hP
    have hXp {d c p : ZFSet.{u}} (hp : p ∈ (top S).P) (h : ZFSet.pair d c ∈ p) :
        c ∈ values (top S).P := mem_values hp h
    generalize values (top S).P = X at *
    generalize treeN M.carrier (top S).P = U at *
    generalize powN M.carrier (top S).P U = V at *
    have h : Definable2 M.carrier fun z q ↦ ∃ d ∈ κ, ∃ τ ∈ U, ∃ σ ∈ V, ∃ p ∈ (top S).P,
        ZFSet.pair q p ∈ (top S).le ∧ (∃ c ∈ X, c = opairName ∅ τ σ ∧ ZFSet.pair d c ∈ p) ∧
          ∃ δ ∈ dom e, ∃ n ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, z = ZFSet.pair δ (ZFSet.pair n l) ∧
            ZFSet.pair δ d ∈ e ∧ ∀ t ∈ B, ∀ k ∈ ZFSet.omega, ZFSet.pair t (ZFSet.pair n k) ∈ Sh →
              k ≠ l → ∀ r ∈ (top S).P, ZFSet.pair r q ∈ (top S).le → ¬ PutsIn (top S) r t τ := by
      zfdef [hput, hop]
    refine h.of_iff fun _ _ ↦ ?_
    refine exists_congr fun d ↦ and_congr_right fun _ ↦ exists_congr fun τ ↦ and_congr_right fun _ ↦
      exists_congr fun σ ↦ and_congr_right fun _ ↦ exists_congr fun p ↦ and_congr_right fun hp ↦
        and_congr_right fun _ ↦ and_congr_left fun _ ↦ ⟨?_, fun h ↦ ⟨_, hXp hp h, rfl, h⟩⟩
    rintro ⟨_, -, rfl, h⟩
    exact h
  have hZ : ZFSet.prod (dom e) (ZFSet.prod ZFSet.omega ZFSet.omega) ∈ M.carrier :=
    prod_mem hD (prod_mem hw hw)
  obtain ⟨ν, hν, hn, h⟩ := exists_name_of_relation (Q := P S hb) hZ hR
  refine ⟨ν, hν, hn, fun A hA δ d hδ n hnw l hl ↦ ?_⟩
  have hδe : δ ∈ dom e := mem_dom.mpr ⟨d, hδ⟩
  have hdb : d ∈ κ := (heO δ d hδ).1
  have hdi := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hb hdb)
  have hdt := (csIter_isOrdinal S hb).isTransitive d hdb
  have hname {τ : ZFSet.{u}} (hτ : τ ∈ treeN M.carrier (top S).P) :
      τ ∈ M.carrier ∧ IsName (P S hb).P τ :=
    ⟨trans (treeN_mem hP) hτ, isName_treeN hP (hS.one ▸ (top S).one_mem_P) hτ⟩
  have hsub {p τ σ : ZFSet.{u}} (hp : p ∈ A) (hd : d ∈ dom p)
      (hτ : apply p d = opairName ∅ τ σ) : val A τ ⊆ B :=
    hS.val_subset hA (hA.subset hp) hdb (heO δ d hδ).2 hd
      (restrict_mem_generic hdi hdt hA hp).2 hτ
  refine (h A hA _).trans ⟨?_, ?_⟩
  · rintro ⟨-, q, hq, d', -, τ, hτ, σ, hσ, p, hp, hqp, hdp, δ', -, n', -, l', -, hz, hδ', hav⟩
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain rfl := heb.2 δ _ _ hδ hδ'
    have hpA := hA.upward hq hp hqp
    have hd := mem_dom.mpr ⟨_, hdp⟩
    have hpd := apply_eq_of_mem ((mem_csIterP S hb).mp hp).2.1 hdp
    refine ⟨val A τ, val A σ, ⟨p, hpA, hd, by rw [hpd, hS.val_pair hA]⟩,
      fun t ht k hk hs ↦ by_contra fun hkl ↦ ?_⟩
    have htB := hsub hpA hd hpd ht
    obtain ⟨r, hr, hrf⟩ := exists_putsIn hA (trans hB htB) (hname hτ).1 (hname hτ).2 ht
    obtain ⟨w, hw, hwr, hwq⟩ := hA.directed hr hq
    exact hav t htB k hk hs hkl w (hA.subset hw) hwq (hrf.mono hwr)
  · rintro ⟨T, F, ⟨p, hp, hd, hTF⟩, hT⟩
    have hpP := hA.subset hp
    obtain ⟨τ, hτU, σ, hσ, hpd⟩ := hS.names p hpP d hd (heO δ d hδ).2
    rw [hpd, hS.val_pair hA] at hTF
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hTF
    have hτ := hname hτU
    have hτM := hτ.1
    have hnM := trans hw hnw
    have hlM := trans hw hl
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨hδe, ZFSet.pair_mem_prod.mpr ⟨hnw, hl⟩⟩, ?_⟩
    obtain ⟨q, hq, h1, -⟩ := hA.meets_definable_denseBelow hA.one_mem
      (Q := fun q ↦ (∃ t ∈ B, ∃ k ∈ ZFSet.omega, ZFSet.pair t (ZFSet.pair n k) ∈ Sh ∧ k ≠ l ∧
        PutsIn (P S hb) q t τ) ∨ DiamondModels.Avoids (P S hb) B Sh q n l τ)
      (by unfold DiamondModels.Avoids; zfdef [hput])
      fun q hq _ ↦ by
        by_cases h : DiamondModels.Avoids (P S hb) B Sh q n l τ
        · exact ⟨q, hq, .refl hq, .inr h⟩
        · unfold DiamondModels.Avoids at h
          push Not at h
          obtain ⟨t, ht, k, hk, hs, hkl, r, hr, hrq, hf⟩ := h
          exact ⟨r, hr, hrq, .inl ⟨t, ht, k, hk, hs, hkl, hf⟩⟩
    rcases h1 with ⟨t, ht, k, hk, hs, hkl, hf⟩ | h1
    · exact (hkl (hT t (hf.mem_val hA hq (trans hB ht) hτ.1 hτ.2) k hk hs)).elim
    · obtain ⟨w, hw, hwp, hwq⟩ := hA.directed hp hq
      have hpr := pair_apply_mem ((mem_csIterP S hb).mp hpP).2.1 hd
      rw [hpd] at hpr
      exact ⟨w, hw, d, hdb, τ, hτU, σ, hσ, p, hpP, hwp, hpr, δ, hδe, n, hnw, l, hl, rfl,
        hδ, fun t ht k hk hs hkl r hr hrw ↦ h1 t ht k hk hs hkl r hr
          (ForcingPoset.Le.trans (show (P S hb).Le r w from hrw) hwq)⟩

/-- **The colouring has a name.** -/
theorem exists_local_colouring (hS : Reading S O B Sh) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hO : O ∈ M.carrier) (hB : B ∈ M.carrier)
    (hSh : Sh ∈ M.carrier) (hW : W ∈ M.carrier) (he : e ∈ M.carrier) (heb : ZFSet.IsFunc W κ e) :
    ∃ ν ∈ M.carrier, IsName (top S).P ν ∧ ∀ A, IsGeneric (top S) A →
      IsColoring ZFSet.omega W (val A ν) ∧ ∀ δ d, ZFSet.pair δ d ∈ e → d ∈ O →
        ∀ n ∈ ZFSet.omega, ∀ l ∈ ZFSet.omega,
          (Tr (val A ν) δ n l ↔ Shows Sh (coord A d) n l) := by
  have hκ := ZFSet.mem_insert κ κ
  have hκM := csIter_mem_M S hκ
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h0 := empty_mem M.carrier
  have h0w : (∅ : ZFSet.{u}) ∈ ZFSet.omega := zfNat_mem_omega 0
  let e₁ := ZFSet.sep (fun z ↦ ∃ δ ∈ W, ∃ d ∈ κ, z = ZFSet.pair δ d ∧ d ∈ O) e
  have he₁ : e₁ ∈ M.carrier := sep_mem_of_definable (by zfdef) he
  have hf := isFunction_of_isFunc heb
  have m₁ {δ d : ZFSet.{u}} : ZFSet.pair δ d ∈ e₁ ↔ ZFSet.pair δ d ∈ e ∧ d ∈ O := by
    constructor
    · intro h
      obtain ⟨h1, δ', -, d', -, h2, h3⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact ⟨h1, h3⟩
    · rintro ⟨h1, h2⟩
      obtain ⟨h3, h4⟩ := ZFSet.pair_mem_prod.mp (heb.1 h1)
      exact ZFSet.mem_sep.mpr ⟨h1, δ, h3, d, h4, rfl, h2⟩
  obtain ⟨ν, hν, hνn, hv⟩ := exists_partial_name hS hB hSh he₁
    ⟨fun z hz ↦ hf.1 z (ZFSet.sep_subset hz), fun a b c h h' ↦
      hf.2 a b c (ZFSet.sep_subset h) (ZFSet.sep_subset h')⟩ fun δ d h ↦
        ⟨(ZFSet.pair_mem_prod.mp (heb.1 (m₁.mp h).1)).2, (m₁.mp h).2⟩
  have hput := definable_putsIn (top S)
  have hP := (top S).P_mem
  let R (z p : ZFSet.{u}) : Prop := ∃ δ ∈ W, ∃ d ∈ κ, ZFSet.pair δ d ∈ e ∧ ∃ n ∈ ZFSet.omega,
    ∃ l ∈ ZFSet.omega, z = ZFSet.pair δ (ZFSet.pair n l) ∧
      ((d ∈ O ∧ PutsIn (top S) p z ν) ∨ (d ∉ O ∧ l = ∅))
  obtain ⟨ν', hν', hn', h⟩ := exists_name_of_relation (Q := top S) (R := R)
    (prod_mem hW (prod_mem hw hw)) (by unfold R; zfdef [hput])
  have key {A} (hA : IsGeneric (top S) A) {δ d n l : ZFSet.{u}} (hd : ZFSet.pair δ d ∈ e)
      (hn : n ∈ ZFSet.omega) (hl : l ∈ ZFSet.omega) : Tr (val A ν') δ n l ↔
        (d ∈ O ∧ Tr (val A ν) δ n l) ∨ (d ∉ O ∧ l = ∅) := by
    obtain ⟨hδ, hdκ⟩ := ZFSet.pair_mem_prod.mp (heb.1 hd)
    have hz : ZFSet.pair δ (ZFSet.pair n l) ∈ M.carrier :=
      pair_mem (trans hW hδ) (pair_mem (trans hw hn) (trans hw hl))
    refine (h A hA _).trans ⟨?_, ?_⟩
    · rintro ⟨-, p, hp, δ', -, d', -, hd', n', -, l', -, he', h1⟩
      obtain ⟨rfl, he₂⟩ := ZFSet.pair_inj.mp he'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
      obtain rfl := hf.2 _ _ _ hd hd'
      exact h1.imp (fun h1 ↦ ⟨h1.1, h1.2.mem_val hA hp hz hν hνn⟩) id
    · intro h1
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, ZFSet.pair_mem_prod.mpr ⟨hn, hl⟩⟩, ?_⟩
      obtain ⟨h1, h2⟩ | h1 := h1
      · obtain ⟨p, hp, h3⟩ := exists_putsIn hA hz hν hνn h2
        exact ⟨p, hp, δ, hδ, d, hdκ, hd, n, hn, l, hl, rfl, .inl ⟨h1, h3⟩⟩
      · exact ⟨_, hA.one_mem, δ, hδ, d, hdκ, hd, n, hn, l, hl, rfl, .inr h1⟩
  refine ⟨ν', hν', hn', fun A hA ↦ ⟨fun δ hδ n hn ↦ ?_, fun δ d hd hdO n hn l hl ↦ ?_⟩⟩
  · obtain ⟨d, hd, -⟩ := heb.2 δ hδ
    by_cases hdO : d ∈ O
    · have hdκ := (ZFSet.pair_mem_prod.mp (heb.1 hd)).2
      have hs : insert d d ∈ insert κ κ := ZFSet.mem_insert_of_mem κ (hlim d hdκ)
      have hsub := (csIter_isOrdinal S hκ).isTransitive _ (hlim d hdκ)
      have hg := coord_generic hdκ (upTo_generic hs hsub hA)
      rw [coord_upTo hsub hA (ZFSet.mem_insert _ _)] at hg
      obtain ⟨l, hl, h1, h2⟩ := hS.read d hdκ hdO _ _ _ hg n hn
      refine ⟨l, hl, (key hA hd hn hl).mpr (.inl ⟨hdO,
        (hv A hA δ d (m₁.mpr ⟨hd, hdO⟩) n hn l hl).mpr h1⟩), fun l' hl' h3 ↦ h2 l' hl' ?_⟩
      obtain h3 | h3 := (key hA hd hn hl').mp h3
      · exact (hv A hA δ d (m₁.mpr ⟨hd, hdO⟩) n hn l' hl').mp h3.2
      · exact (h3.1 hdO).elim
    · refine ⟨∅, h0w, (key hA hd hn h0w).mpr (.inr ⟨hdO, rfl⟩), fun l' hl' h3 ↦ ?_⟩
      obtain h3 | h3 := (key hA hd hn hl').mp h3
      exacts [(hdO h3.1).elim, h3.2]
  · rw [key hA hd hn hl, ← hv A hA δ d (m₁.mpr ⟨hd, hdO⟩) n hn l hl]
    exact ⟨fun h ↦ h.elim (·.2) fun h ↦ (h.1 hdO).elim, fun h ↦ .inl ⟨hdO, h⟩⟩

/-- A condition below which densely many conditions put `w` into the set with the name `τ` does so
itself. -/
theorem putsIn_of_dense {Q : ForcingPoset M.carrier} {u w τ : ZFSet.{u}} (hu : u ∈ Q.P)
    (hw : w ∈ M.carrier) (hτ : τ ∈ M.carrier) (hτn : IsName Q.P τ)
    (h : ∀ v, Q.Le v u → ∃ v', Q.Le v' v ∧ PutsIn Q v' w τ) : PutsIn Q u w τ := by
  have hput := definable_putsIn Q
  refine (forcesMem_iff_forall_generic M _ hu (check_mem Q.one_mem hw) hτ
    (isName_check Q.one_mem_P w) hτn).mpr fun A hA huA ↦ ?_
  rw [val_check hA.one_mem]
  obtain ⟨v, hv, h2, -⟩ := hA.meets_definable_denseBelow huA
    (Q := fun v ↦ PutsIn Q v w τ) (by zfdef [hput]) fun v _ hv ↦ by
      obtain ⟨v', h3, h4⟩ := h v hv
      exact ⟨v', h3.mem_left, h3, h4⟩
  exact h2.mem_val hA hv hw hτ hτn

/-- If an element belongs to the set with the name `τ` for all generic filters extending `K`, then
a condition in `K` forces this. -/
theorem exists_forces {hx : x ∈ insert κ κ} {K : Set ZFSet.{u}} (hK : IsGeneric (P S hx) K)
    {w τ : ZFSet.{u}} (hw : w ∈ M.carrier) (hτ : τ ∈ M.carrier) (hτn : IsName (top S).P τ)
    (h : ∀ A, IsGeneric (top S) A → upTo S hx A = K → w ∈ val A τ) :
    ∃ u ∈ K, PutsIn (top S) u w τ := by
  have hκ := ZFSet.mem_insert κ κ
  have hs := sub_top S hx
  have hput := definable_putsIn (top S)
  have hle := definable_le (top S)
  have hP := (top S).P_mem
  have hxM := csIter_mem_M S hx
  obtain ⟨u, hu, h1, -⟩ := hK.meets_definable_denseBelow hK.one_mem
    (Q := fun u ↦ PutsIn (top S) u w τ ∨ ∃ v ∈ (top S).P, u = restrict v x ∧
      ∀ v' ∈ (top S).P, (top S).Le v' v → ¬ PutsIn (top S) v' w τ) (by zfdef [hput, hle])
    fun u hu _ ↦ by
      have hu' := (mem_stage_iff hx).mp hu
      by_cases h1 : ∀ v, (top S).Le v u → ∃ v', (top S).Le v' v ∧ PutsIn (top S) v' w τ
      · exact ⟨u, hu, .refl hu, .inl (putsIn_of_dense hu'.1 hw hτ hτn h1)⟩
      · push Not at h1
        obtain ⟨v, hv, h2⟩ := h1
        have h3 := csIter_le_restrict S hx hκ hv
        rw [hu'.2] at h3
        exact ⟨_, h3.mem_left, h3, .inr ⟨v, hv.mem_left, rfl, fun v' _ ↦ h2 v'⟩⟩
  obtain h1 | ⟨v, hv, rfl, h1⟩ := h1
  · exact ⟨u, hu, h1⟩
  · obtain ⟨A, hA, hvA, hAK⟩ := exists_generic_extending hs hK hv hu
    obtain ⟨r, hr, hrw⟩ := exists_putsIn hA hw hτ hτn (h A hA hAK)
    obtain ⟨v', hv', h2, h3⟩ := hA.directed hvA hr
    exact (h1 v' (hA.subset hv') h2 (hrw.mono h3)).elim

end TopologyByExample.Forcing.TraceIteration
