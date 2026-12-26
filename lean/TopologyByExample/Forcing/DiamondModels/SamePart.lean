/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.Twin
public import TopologyByExample.Forcing.RandomGuess.TablesInModel
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.NoNewReals.Reflect
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.DiamondModels.Flip

/-!
# Generic filters with the same part in a countable model

Let `N` be a countable elementary submodel which contains the data of an iteration, and let `A` be
a generic filter which meets in `N` each dense set of `N`. Suppose that the iterands consist of
subsets of a countable set. If another generic filter has the same coordinates as `A` at the
ordinals of `N`, then it contains the same conditions of `N`, and the names in `N` have the same
values on the elements of `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel PPointLimit LaverHitting.Successor Unpredictable
open RandomGuess (Has prod_in)

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {b c d γ θ N : ZFSet.{u}}
  {hb : b ∈ insert κ κ} {A A' K G : Set ZFSet.{u}}

/-! ### Membership by coordinates -/

/-- The only condition of the stage zero is the empty set. -/
theorem eq_empty_of_zero (h0 : ∅ ∈ insert κ κ) {p : ZFSet.{u}} (hp : p ∈ (P S h0).P) : p = ∅ := by
  have h := ((mem_csIterP S h0).mp hp).2
  refine (ZFSet.eq_empty p).mpr fun z hz ↦ ?_
  obtain ⟨a, v, rfl⟩ := h.1.1 z hz
  exact ZFSet.notMem_empty a (h.2.1 (mem_dom.mpr ⟨v, hz⟩))

/-- The value of a condition at a coordinate can be computed at each later stage. -/
theorem val_apply_upTo {hc : c ∈ insert κ κ} (G : Set ZFSet.{u}) {p : ZFSet.{u}}
    (hp : p ∈ (P S hb).P) (hdb : d ∈ b) (hd : d ∈ dom p) (hdc : d ⊆ c) :
    val (upTo S hc G) (apply p d) = val G (apply p d) := by
  have hdi := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hb hdb)
  exact val_upTo G (isName_of_subset (fun _ h ↦ mem_mono hc hdc h) (coord_name hb hdb hp hd hdi).2)

/-- **A condition belongs to a generic filter if its values belong to the coordinates.** -/
theorem mem_of_coord : ∀ c (hc : c ∈ insert κ κ), ∀ K, IsGeneric (P S hc) K → ∀ p ∈ (P S hc).P,
    (∀ d ∈ dom p, val K (apply p d) ∈ coord K d) → p ∈ K := by
  have hres {c e : ZFSet.{u}} {hc : c ∈ insert κ κ} (he : e ∈ insert κ κ) (hec : e ⊆ c)
      {K : Set ZFSet.{u}} (hK : IsGeneric (P S hc) K) {p : ZFSet.{u}} (hp : p ∈ (P S hc).P)
      (h : ∀ d ∈ dom p, val K (apply p d) ∈ coord K d)
      (ih : ∀ K, IsGeneric (P S he) K → ∀ p ∈ (P S he).P,
        (∀ d ∈ dom p, val K (apply p d) ∈ coord K d) → p ∈ K) : restrict p e ∈ upTo S he K := by
    refine ih _ (upTo_generic he hec hK) _ (res_mem he hp) fun d hd ↦ ?_
    rw [dom_restrict] at hd
    obtain ⟨hd, hde⟩ := ZFSet.mem_inter.mp hd
    rw [apply_restrict ((mem_csIterP S hc).mp hp).2.1 hd hde, coord_upTo hec hK hde,
      val_apply_upTo (hb := hc) K hp (hec hde) hd ((csIter_isOrdinal S he).isTransitive d hde)]
    exact h d hd
  refine PartitionForcing.stage_induction ?_ ?_ ?_ S
  · intro h0 K hK p hp _
    rw [eq_empty_of_zero h0 hp, ← eq_empty_of_zero h0 (hK.subset hK.one_mem)]
    exact hK.one_mem
  · intro γ hγ hs ih K hK p hp h
    exact (mem_succ_iff hγ hK hp).mpr
      ⟨hres (ZFSet.mem_insert_of_mem κ hγ) subset_succ hK hp h ih, fun hd ↦ h γ hd⟩
  · intro c hc _ hlim ih K hK p hp h
    refine mem_of_restrict hc hlim hK hp fun e hec ↦ ?_
    have hei := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hc hec)
    exact (hres hei ((csIter_isOrdinal S hc).isTransitive e hec) hK hp h (ih e hec hei)).2

/-! ### Deciding membership inside a model -/

section Decide

variable {Q : ForcingPoset M.carrier} {X U t τ : ZFSet.{u}}

/-- The filter meets in `N` each dense set which belongs to `N`. -/
@[expose] def MeetsIn (Q : ForcingPoset M.carrier) (N : ZFSet.{u}) (A : Set ZFSet.{u}) : Prop :=
  ∀ D ∈ N, D ⊆ Q.P → Q.IsDense D → ∃ p ∈ A, p ∈ N ∧ p ∈ D

theorem meetsIn_of_isNGenericIn (hm : Model M.carrier θ N) (hA : IsGeneric Q A) {q : ZFSet.{u}}
    (hq : q ∈ A) (h : IsNGenericIn M.carrier Q N q) : MeetsIn Q N A := fun D hD hDP hd ↦ by
  obtain ⟨r, hr, hr'⟩ := LaverHitting.generic_meets hA hq
    (inter_mem (hm.trans hD) hm.elem.1) (fun x hx ↦ hDP (ZFSet.mem_inter.mp hx).1)
    (h.2 D hD hDP hd)
  exact ⟨r, hr, (ZFSet.mem_inter.mp hr').2, (ZFSet.mem_inter.mp hr').1⟩

/-- The condition `p` puts the element `t` of the ground model into the set with the name `τ`. -/
def PutsIn (Q : ForcingPoset M.carrier) (p t τ : ZFSet.{u}) : Prop :=
  ForcesMem Q p (check Q.one t) τ

theorem definable_putsIn (Q : ForcingPoset M.carrier) : Definable3 M.carrier (PutsIn Q) := by
  have h2 := definable3_forcesMem Q
  have h3 := definable2_check Q.one_mem
  refine (DefinablePred.ex ((h3.reindex (fun | 0 => 2 | _ => 0)).and
    (h2.reindex (fun | 0 => 1 | 1 => 0 | _ => 3)))).of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨c, -, hc, h⟩
    change ForcesMem Q (ρ 0) c (ρ 2) at h
    have hc : c = check Q.one (ρ 1) := hc
    subst hc
    exact h
  · exact fun h ↦ ⟨_, check_mem Q.one_mem (hρ 1), rfl, h⟩

theorem PutsIn.mono {p q : ZFSet.{u}} (h : PutsIn Q p t τ) (hq : Q.Le q p) : PutsIn Q q t τ :=
  ForcesMem.mono h hq

theorem PutsIn.mem_val {p : ZFSet.{u}} (h : PutsIn Q p t τ) (hG : IsGeneric Q G) (hp : p ∈ G)
    (ht : t ∈ M.carrier) (hτ : τ ∈ M.carrier) (hn : IsName Q.P τ) : t ∈ val G τ := by
  have h1 := (truth_mem hG (check_mem Q.one_mem ht) hτ (isName_check Q.one_mem_P t) hn).mpr
    ⟨p, hp, h⟩
  rwa [val_check hG.one_mem] at h1

theorem exists_putsIn (hG : IsGeneric Q G) (ht : t ∈ M.carrier) (hτ : τ ∈ M.carrier)
    (hn : IsName Q.P τ) (h : t ∈ val G τ) : ∃ p ∈ G, PutsIn Q p t τ :=
  (truth_mem hG (check_mem Q.one_mem ht) hτ (isName_check Q.one_mem_P t) hn).mp
    (by rwa [val_check hG.one_mem])

/-- The table of the conditions which put members of `X` into the sets with names in `U`. -/
noncomputable def puts (Q : ForcingPoset M.carrier) (X U : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ t ∈ X, ∃ τ ∈ U, ∃ p ∈ Q.P, z = ZFSet.pair t (ZFSet.pair τ p) ∧
    PutsIn Q p t τ) (ZFSet.prod X (ZFSet.prod U Q.P))

theorem puts_mem (hX : X ∈ M.carrier) (hU : U ∈ M.carrier) : puts Q X U ∈ M.carrier := by
  have hP := Q.P_mem
  have hd := definable_putsIn Q
  exact sep_mem_of_definable (by zfdef [hd]) (prod_mem hX (prod_mem hU hP))

theorem mem_puts {p : ZFSet.{u}} (ht : t ∈ X) (hτ : τ ∈ U) (hp : p ∈ Q.P) :
    ZFSet.pair t (ZFSet.pair τ p) ∈ puts Q X U ↔ PutsIn Q p t τ := by
  rw [puts, ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr
    ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hτ, hp⟩⟩)]
  constructor
  · rintro ⟨t', -, τ', -, p', -, he, h⟩
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact h
  · exact fun h ↦ ⟨t, ht, τ, hτ, p, hp, rfl, h⟩

/-- **Some condition in the submodel decides whether `t` belongs to the value of `τ`.** -/
theorem exists_decides (hm : Model M.carrier θ N) (hQ : Has N Q) (hT : puts Q X U ∈ N)
    (hA : IsGeneric Q A) (hAN : MeetsIn Q N A) (ht : t ∈ X) (htN : t ∈ N) (hτ : τ ∈ U)
    (hτN : τ ∈ N) (hn : IsName Q.P τ) : ∃ p ∈ A, p ∈ N ∧ ∀ G, IsGeneric Q G → p ∈ G →
      (t ∈ val G τ ↔ t ∈ val A τ) := by
  have hne : ∃ a, a ∈ N := ⟨t, htN⟩
  have hPN := hQ.carrier
  have hLN := hQ.order
  have htM := hm.trans htN
  have hτM := hm.trans hτN
  let D := ZFSet.sep (fun p ↦ ZFSet.pair t (ZFSet.pair τ p) ∈ puts Q X U ∨
    ∀ r ∈ Q.P, ZFSet.pair r p ∈ Q.le → ZFSet.pair t (ZFSet.pair τ r) ∉ puts Q X U) Q.P
  have hD : D ∈ N := PartitionTight.sep_mem_model hm hPN (by bdef hne)
  obtain ⟨p, hp, hpN, hpD⟩ := hAN D hD ZFSet.sep_subset fun p hp ↦ by
    by_cases h : ∃ r ∈ Q.P, ZFSet.pair r p ∈ Q.le ∧ ZFSet.pair t (ZFSet.pair τ r) ∈ puts Q X U
    · obtain ⟨r, hr, hrp, h⟩ := h
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl h⟩, hrp⟩
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun r hr hrp h' ↦ h ⟨r, hr, hrp, h'⟩⟩, .refl hp⟩
  obtain ⟨hpP, h⟩ := ZFSet.mem_sep.mp hpD
  refine ⟨p, hp, hpN, fun G hG hpG ↦ ?_⟩
  rcases h with h | h
  · have h := (mem_puts ht hτ hpP).mp h
    exact iff_of_true (h.mem_val hG hpG htM hτM hn) (h.mem_val hA hp htM hτM hn)
  · have key {G : Set ZFSet.{u}} (hG : IsGeneric Q G) (hpG : p ∈ G) : t ∉ val G τ := fun h' ↦ by
      obtain ⟨r, hr, hrf⟩ := exists_putsIn hG htM hτM hn h'
      obtain ⟨w, hw, hwr, hwp⟩ := hG.directed hr hpG
      exact h w (hG.subset hw) hwp ((mem_puts ht hτ (hG.subset hw)).mpr (ForcesMem.mono hrf hwr))
    exact iff_of_false (key hG hpG) (key hA hp)

end Decide

/-! ### The same part -/

section Same

variable {B X U : ZFSet.{u}}

/-- The iterands consist of subsets of `B`. -/
@[expose] def SubsetsOf (S : CSIterSpec M κ) (B : ZFSet.{u}) : Prop :=
  ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
    ∀ T ∈ ((csIterStageQ M S hγ).eval hK).P, T ⊆ B

/-- The value of a condition is a subset of `B` if its restriction belongs to the filter. -/
theorem val_apply_subset (hS : SubsetsOf S B) (hA : IsGeneric (P S hb) A) {p : ZFSet.{u}}
    (hp : p ∈ (P S hb).P) (hdb : d ∈ b) (hd : d ∈ dom p) (h : restrict p d ∈ A) :
    val A (apply p d) ⊆ B := by
  have hdκ := csIter_subset_kappa S hb hdb
  have hdi := ZFSet.mem_insert_of_mem κ hdκ
  have hK := upTo_generic hdi ((csIter_isOrdinal S hb).isTransitive d hdb) hA
  obtain ⟨h2, h3⟩ := coord_name hb hdb hp hd hdi
  have h4 := (((mem_csIterP S hb).mp hp).2.2.2.2 d hdb hd).2
  refine hS d hdκ _ hK _ ?_
  rw [← val_upTo (hc := hdi) A h3, (csIterStageQ M S hdκ).eval_P]
  exact (truth_mem hK h2 (csIterStageQ M S hdκ).Q_P_mem h3 (csIterStageQ M S hdκ).Q_P_name).mpr
    ⟨_, ⟨res_mem hdi hp, h⟩, h4⟩

variable (hm : Model M.carrier θ N) (hQ : Has N (P S hb)) (hT : puts (P S hb) X U ∈ N)
  (hA : IsGeneric (P S hb) A) (hA' : IsGeneric (P S hb) A') (hAN : MeetsIn (P S hb) N A)
  (hS : SubsetsOf S B) (hBN : B ⊆ N) (hBX : B ⊆ X)
  (hUN : U ∈ N) (hU : ∀ p ∈ (P S hb).P, ∀ d ∈ dom p, apply p d ∈ U)
  (hco : ∀ d ∈ b, d ∈ N → coord A d = coord A' d)

include hm hQ hT hA hA' hAN hS hBN hBX hUN hU hco

/-- **The two filters contain the same conditions of the submodel.** -/
theorem same_mem {p : ZFSet.{u}} (hpP : p ∈ (P S hb).P) (hpN : p ∈ N) : p ∈ A ↔ p ∈ A' := by
  have hbo := csIter_isOrdinal S hb
  suffices key : ∀ e : ZFSet.{u}, ∀ p ∈ (P S hb).P, p ∈ N → dom p ⊆ e → (p ∈ A ↔ p ∈ A') from
    key (dom p) p hpP hpN fun _ h ↦ h
  intro e
  induction e using ZFSet.inductionOn with | _ e ih
  intro p hp hpN hpe
  have hpc := ((mem_csIterP S hb).mp hp).2
  have hdN : dom p ⊆ N := hm.countable_subset (TreePoset.model_dom_mem hm hpN) hpc.2.2.1
  have hres {d : ZFSet.{u}} (hd : d ∈ dom p) : restrict p d ∈ A ↔ restrict p d ∈ A' := by
    have hdb := ((mem_csIterP S hb).mp hp).2.2.1 hd
    refine ih d (hpe hd) _ (mem_mono hb (hbo.isTransitive d hdb)
      (res_mem (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hb hdb)) hp))
      (hm.restrict_mem hpN (hdN hd)) fun z hz ↦ ?_
    rw [dom_restrict] at hz
    exact (ZFSet.mem_inter.mp hz).2
  have hval {d : ZFSet.{u}} (hd : d ∈ dom p) (h : restrict p d ∈ A) :
      val A (apply p d) = val A' (apply p d) := by
    have hdb := ((mem_csIterP S hb).mp hp).2.2.1 hd
    have hdi := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hb hdb)
    have hdt := hbo.isTransitive d hdb
    have h1 := val_apply_subset hS hA hp hdb hd h
    have h2 := val_apply_subset hS hA' hp hdb hd ((hres hd).mp h)
    have hn := isName_of_subset (fun _ h ↦ mem_mono hb hdt h) (coord_name hb hdb hp hd hdi).2
    have hτN : apply p d ∈ N := by
      have hpr := pair_apply_mem hpc.1 hd
      obtain ⟨τ, hτ, h⟩ := hm.pick (hm.section_mem hUN hpN (hdN hd))
        ⟨_, ZFSet.mem_sep.mpr ⟨hU p hp d hd, hpr⟩⟩
      exact hpc.1.2 _ _ _ (ZFSet.mem_sep.mp h).2 hpr ▸ hτ
    have h3 {t : ZFSet.{u}} (ht : t ∈ B) : t ∈ val A (apply p d) ↔ t ∈ val A' (apply p d) := by
      obtain ⟨r, hr, hrN, hrG⟩ := exists_decides hm hQ hT hA hAN (hBX ht) (hBN ht)
        (hU p hp d hd) hτN hn
      have hrP := hA.subset hr
      have hrd : restrict r d ∈ A' := by
        refine (ih d (hpe hd) _ (mem_mono hb hdt (res_mem hdi hrP))
          (hm.restrict_mem hrN (hdN hd)) fun z hz ↦ ?_).mp (restrict_mem_generic hdi hdt hA hr).2
        rw [dom_restrict] at hz
        exact (ZFSet.mem_inter.mp hz).2
      obtain ⟨G, hG, hrG', hGu⟩ := exists_generic_extending (hc := hdi) hdt
        (upTo_generic hdi hdt hA') hrP ⟨res_mem hdi hrP, hrd⟩
      rw [← hrG G hG hrG', ← val_apply_upTo (hc := hdi) G hp hdb hd fun _ h ↦ h, hGu,
        val_apply_upTo A' hp hdb hd fun _ h ↦ h]
    ext t
    exact ⟨fun ht ↦ (h3 (h1 ht)).mp ht, fun ht ↦ (h3 (h2 ht)).mpr ht⟩
  constructor
  · intro h
    refine mem_of_coord b hb A' hA' p hp fun d hd ↦ ?_
    have hdb := ((mem_csIterP S hb).mp hp).2.2.1 hd
    have hdi := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hb hdb)
    rw [← hval hd (restrict_mem_generic hdi (hbo.isTransitive d hdb) hA h).2,
      ← hco d hdb (hdN hd)]
    exact ⟨p, h, hd, rfl⟩
  · intro h
    refine mem_of_coord b hb A hA p hp fun d hd ↦ ?_
    have hdb := ((mem_csIterP S hb).mp hp).2.2.1 hd
    have hdi := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hb hdb)
    rw [hval hd ((hres hd).mpr (restrict_mem_generic hdi (hbo.isTransitive d hdb) hA' h).2),
      hco d hdb (hdN hd)]
    exact ⟨p, h, hd, rfl⟩

/-- **The names in the submodel have the same values on its elements.** -/
theorem same_val {t τ : ZFSet.{u}} (ht : t ∈ X) (htN : t ∈ N) (hτ : τ ∈ U) (hτN : τ ∈ N)
    (hn : IsName (P S hb).P τ) : t ∈ val A τ ↔ t ∈ val A' τ := by
  obtain ⟨r, hr, hrN, hrG⟩ := exists_decides hm hQ hT hA hAN ht htN hτ hτN hn
  exact (hrG A' hA' ((same_mem hm hQ hT hA hA' hAN hS hBN hBX hUN hU hco (hA.subset hr) hrN).mp
    hr)).symm

end Same

end TopologyByExample.Forcing.DiamondModels
