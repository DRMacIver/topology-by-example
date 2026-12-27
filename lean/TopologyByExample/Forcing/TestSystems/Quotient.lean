/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Tail
public import TopologyByExample.Forcing.TestSystems.Stages
public import TopologyByExample.Forcing.TestSystems.Names
public import TopologyByExample.Forcing.TestSystems.Submodels
import TopologyByExample.Forcing.LaverHitting.SuccessorSwap
import TopologyByExample.Forcing.NoNewReals.Eval
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.PPoint.LimitOrder

/-!
# Generic sets at a successor stage

At a successor stage the conditions whose restrictions lie in a generic set `K` are described by
their last values, which are conditions of the last iterand. We give a name for the relation between
last values and conditions, and show that a generic set for the last iterand, together with `K`,
gives a generic set for the successor stage.

Tables of names for the successor stage are evaluated in the generic extension of the submodel by
both generic sets. If this extension is good, then the joint generic set works for all dense sets
and tables of the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight
open LaverHitting.Successor (stage steps insert_le)

/-! ## The last coordinate of a condition -/

section LastCoordinate

variable {M : CTM.{u}} {κ γ p q r r' x y Y θ N : ZFSet.{u}} {S : CSIterSpec M κ}
  {hγ : γ ∈ κ} {hs : insert γ γ ∈ insert κ κ} {K H : Set ZFSet.{u}}

/-- The set `Y` is a name for the set of pairs of a last value and a condition with restriction in
the generic set. -/
structure IsLast (S : CSIterSpec M κ) (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ) (Y : ZFSet.{u}) :
    Prop where
  name : IsName (stage S hγ).P Y
  mem : ∀ K, IsGeneric (stage S hγ) K → ∀ z, z ∈ val K Y ↔ ∃ r ∈ (P S hs).P, γ ∈ dom r ∧
    restrict r γ ∈ K ∧ z = ZFSet.pair (val K (apply r γ)) r

private def entry (γ z r : ZFSet.{u}) : Prop :=
  ∃ u σ, z = ZFSet.pair u σ ∧ (∀ x ∈ r, x = ZFSet.pair γ σ ∨ x ∈ u) ∧
    ZFSet.pair γ σ ∈ r ∧ (∀ x ∈ u, x ∈ r)

private theorem pullback_mem {V : Set ZFSet.{u}} [TransitiveModel V] {A B : ZFSet.{u}}
    (h : Model V θ N) (hg : γ ∈ N) (ha : A ∈ N) (hb : B ∈ N) :
    ZFSet.pairSep (entry γ) B A ∈ N := by
  have hf : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ entry (ρ 2) (ρ 1) (ρ 0)) :=
    PureDelta0.bex_pair 1 ((PureDelta0.ball 2 ((PureDelta0.isPair 5 1 0).or
      (PureDelta0.mem 0 2))).and ((PureDelta0.pair_mem 4 0 2).and
        (PureDelta0.ball 1 (PureDelta0.mem 0 3))))
  have hd : Definable2 V (entry γ) := by
    let f : ℕ → ℕ := fun | 0 => 2 | 1 => 1 | _ => 0
    exact (hf.toDefinablePred.reindex f).spec (h.trans hg)
  exact LaverHitting.reflect_relation h.mem h.regular h.omega h.elem.2.2 hb ha hd hf.toPureFormula
    (ρ := fun _ ↦ γ) (fun _ ↦ hg) fun _ _ _ _ ↦ Iff.rfl

/-- The name exists in the submodel. -/
theorem exists_last (hm : Model M.carrier θ N) (hγN : γ ∈ N) (hsN : (steps S hγ).P ∈ N)
    (hP : (P S hs).P ∈ N) (h0 : (stage S hγ).one ∈ N) : ∃ Y ∈ N, IsLast S hγ hs Y := by
  have h1 := (stage S hγ).one_mem_P
  have hent (u σ r : ZFSet.{u}) : ZFSet.pair (ZFSet.pair u σ) r ∈
      ZFSet.pairSep (entry γ) (steps S hγ).P (P S hs).P ↔
      r ∈ (P S hs).P ∧ γ ∈ dom r ∧ u = restrict r γ ∧ σ = apply r γ := by
    constructor
    · intro h
      obtain ⟨_, hz, r', hr', he, a, b, hr, hx, hb', ha'⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he'.trans hr)
      have her : r = insert (ZFSet.pair γ σ) u := by
        ext x
        rw [ZFSet.mem_insert_iff]
        exact ⟨hx x, fun hor ↦ hor.elim (fun heq ↦ heq ▸ hb') (ha' x)⟩
      obtain ⟨-, h2, h3⟩ := csIter_succ_insert S hγ hs (he' ▸ hz)
      subst her
      exact ⟨hr', mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩, h2.symm, h3.symm⟩
    · rintro ⟨hr, hd, rfl, rfl⟩
      obtain ⟨he, hst⟩ := insert_restrict (hγ := hγ) hr hd
      refine ZFSet.mem_pairSep.mpr ⟨_, hst, r, hr, rfl, _, _, rfl, ?_, ?_, ?_⟩
      · intro x hx
        rw [← he] at hx
        exact ZFSet.mem_insert_iff.mp hx
      · exact pair_apply_mem ((mem_csIterP S hs).mp hr).2.1 hd
      · exact fun x hx ↦ (mem_restrict.mp hx).1
  obtain ⟨Y, hY, hYi⟩ := LaverHitting.Successor.swap_mem hm (pullback_mem hm hγN hP hsN) h0
    fun x hx ↦ by
      obtain ⟨z, hz, i, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
      obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset
        (show z ∈ twoStepP M (stage S hγ) (csIterStageQ M S hγ) from hz))
      exact ⟨a, b, i, rfl⟩
  have hname {r : ZFSet.{u}} (hr : r ∈ (P S hs).P) (hd : γ ∈ dom r) :
      IsName (stage S hγ).P (apply r γ) :=
    (csIterStageQ M S hγ).B_names _ (mem_twoStepP.mp (insert_restrict (hγ := hγ) hr hd).2).2.1
  refine ⟨Y, hY, ⟨isName_iff.mpr fun z hz ↦ ?_, fun K hK z ↦ ?_⟩⟩
  · obtain ⟨u, σ, r, h, rfl⟩ := (hYi z).mp hz
    obtain ⟨hr, hd, rfl, rfl⟩ := (hent _ _ _).mp h
    exact ⟨_, _, rfl, res_mem _ hr, isName_opairName h1 (hname hr hd) (isName_check h1 _)⟩
  · rw [mem_val]
    constructor
    · rintro ⟨τ, a, h, haK, rfl⟩
      obtain ⟨u, σ, r, h, he⟩ := (hYi _).mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨hr, hd, rfl, rfl⟩ := (hent _ _ _).mp h
      exact ⟨r, hr, hd, haK, by rw [val_opairName hK.one_mem, val_check hK.one_mem]⟩
    · rintro ⟨r, hr, hd, hrK, rfl⟩
      exact ⟨_, _, (hYi _).mpr ⟨_, _, r, (hent _ _ _).mpr ⟨hr, hd, rfl, rfl⟩, rfl⟩,
        hrK, by rw [val_opairName hK.one_mem, val_check hK.one_mem]⟩

/-- The pairs of a last value and a condition. -/
theorem IsLast.mem_iff (hY : IsLast S hγ hs Y) (hK : IsGeneric (stage S hγ) K) :
    ZFSet.pair y r ∈ val K Y ↔ r ∈ (P S hs).P ∧ γ ∈ dom r ∧ restrict r γ ∈ K ∧
      val K (apply r γ) = y := by
  rw [hY.mem K hK]
  constructor
  · rintro ⟨r, h1, h2, h3, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, h2, h3, rfl⟩
  · rintro ⟨h1, h2, h3, rfl⟩
    exact ⟨r, h1, h2, h3, rfl⟩

/-! ### Comparison of conditions -/

/-- Two conditions with restrictions in the generic set and comparable last values have a common
extension with the smaller last value. -/
theorem exists_common (hK : IsGeneric (stage S hγ) K) (hr : r ∈ (P S hs).P) (hd : γ ∈ dom r)
    (hrK : restrict r γ ∈ K) (hr' : r' ∈ (P S hs).P) (hd' : γ ∈ dom r') (hrK' : restrict r' γ ∈ K)
    (hx : x ∈ K)
    (hy : ((csIterStageQ M S hγ).eval hK).Le (val K (apply r' γ)) (val K (apply r γ))) :
    ∃ v, (P S hs).Le v r ∧ (P S hs).Le v r' ∧ γ ∈ dom v ∧ restrict v γ ∈ K ∧
      (stage S hγ).Le (restrict v γ) x ∧ apply v γ = apply r' γ := by
  let Q := csIterStageQ M S hγ
  obtain ⟨he, hst⟩ := insert_restrict (hγ := hγ) hr hd
  obtain ⟨he', hst'⟩ := insert_restrict (hγ := hγ) hr' hd'
  have h1 := (mem_twoStepP.mp hst').2.1
  have h2 := (mem_twoStepP.mp hst).2.1
  have h0 := (stage S hγ).one_mem
  have h0' := (stage S hγ).one_mem_P
  obtain ⟨c, hc, hcf⟩ := (truth_mem hK (opairName_mem h0 (trans Q.B_mem h1) (trans Q.B_mem h2))
    Q.Q_le_mem (isName_opairName h0' (Q.B_names _ h1) (Q.B_names _ h2)) Q.Q_le_name).mp
      (by rw [val_opairName hK.one_mem, ← Q.eval_le hK]; exact hy)
  obtain ⟨b, hb, hbr, hbr'⟩ := hK.directed hrK hrK'
  obtain ⟨b', hb', hbb, hbx⟩ := hK.directed hb hx
  obtain ⟨a, ha, hab, hac⟩ := hK.directed hb' hc
  have hab := hab.trans hbb
  have h3 : ZFSet.pair a (apply r' γ) ∈ (steps S hγ).P :=
    mem_twoStepP.mpr ⟨hK.subset ha, h1, (mem_twoStepP.mp hst').2.2.mono (hab.trans hbr')⟩
  have h4 := insert_le S hγ hs (twoStepPoset_le_iff.mpr ⟨h3, hst, hab.trans hbr, hcf.mono hac⟩)
  have hrefl : ForcesMem (stage S hγ) a (opairName (stage S hγ).one (apply r' γ) (apply r' γ))
      Q.qLe := by
    refine (forcesMem_iff_forall_generic M _ (hK.subset ha) (opairName_mem h0 (trans Q.B_mem h1)
      (trans Q.B_mem h1)) Q.Q_le_mem (isName_opairName h0' (Q.B_names _ h1) (Q.B_names _ h1))
        Q.Q_le_name).mpr fun G hG haG ↦ ?_
    rw [val_opairName hG.one_mem, ← Q.eval_le hG]
    refine (Q.eval hG).le_refl _ ?_
    rw [Q.eval_P hG]
    exact (truth_mem hG (trans Q.B_mem h1) Q.Q_P_mem (Q.B_names _ h1) Q.Q_P_name).mpr
      ⟨a, haG, (mem_twoStepP.mp h3).2.2⟩
  have h5 := insert_le S hγ hs (twoStepPoset_le_iff.mpr ⟨h3, hst', hab.trans hbr', hrefl⟩)
  obtain ⟨-, h6, h7⟩ := csIter_succ_insert S hγ hs h3
  rw [he] at h4
  rw [he'] at h5
  exact ⟨_, h4, h5, mem_dom.mpr ⟨_, ZFSet.mem_insert _ _⟩, h6.symm ▸ ha,
    h6.symm ▸ (‹(stage S hγ).Le a b'›.trans hbx), h7⟩

end LastCoordinate

/-! ## The joint generic set -/

section Joint

variable {M : CTM.{u}} {κ γ r r' x y Y θ : ZFSet.{u}} {S : CSIterSpec M κ}
  {hγ : γ ∈ κ} {hs : insert γ γ ∈ insert κ κ} {K H : Set ZFSet.{u}}

/-- The conditions whose restriction lies in `K` and whose last value, if there is one, lies in
`H`. -/
@[expose] def join (S : CSIterSpec M κ) (hs : insert γ γ ∈ insert κ κ) (K H : Set ZFSet.{u}) :
    Set ZFSet.{u} :=
  {r | r ∈ (P S hs).P ∧ restrict r γ ∈ K ∧ (γ ∈ dom r → val K (apply r γ) ∈ H)}

/-- Every condition of the iterand is the last value of a condition with restriction below a given
condition of the generic set. -/
theorem exists_realize (hs : insert γ γ ∈ insert κ κ) (hK : IsGeneric (stage S hγ) K) (hx : x ∈ K)
    (hy : y ∈ ((csIterStageQ M S hγ).eval hK).P) : ∃ r ∈ (P S hs).P, γ ∈ dom r ∧
      restrict r γ ∈ K ∧ (stage S hγ).Le (restrict r γ) x ∧ val K (apply r γ) = y := by
  obtain ⟨b, hb, hbx, σ, hσ, h⟩ := realize hK hx hy
  obtain ⟨h1, h2, h3⟩ := csIter_succ_insert S hγ hs hσ
  exact ⟨_, h1, mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩, h2.symm ▸ hb, h2.symm ▸ hbx, by rw [h3, h]⟩

variable (hK : IsGeneric (stage S hγ) K) (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H)

include hH

/-- Below each condition in the joint set there is one with a last value. -/
theorem exists_active (hr : r ∈ join S hs K H) :
    ∃ v ∈ join S hs K H, (P S hs).Le v r ∧ γ ∈ dom v := by
  by_cases hd : γ ∈ dom r
  · exact ⟨r, hr, (P S hs).le_refl r hr.1, hd⟩
  · obtain ⟨v, hv, hdv, hvK, hle, he⟩ := exists_realize hs hK hr.2.1 (hH.subset hH.one_mem)
    refine ⟨v, ⟨hv, hvK, fun _ ↦ he ▸ hH.one_mem⟩,
      le_of_tail (hk := ZFSet.mem_insert_of_mem κ hγ) hv hr.1 hle ?_, hdv⟩
    intro δ hδ hn hδd
    obtain rfl := (ZFSet.mem_insert_iff.mp hδ).resolve_right hn
    exact (hd hδd).elim

/-- **The joint set is generic.** -/
theorem join_isGeneric (hY : IsLast S hγ hs Y) (hYM : Y ∈ M.carrier) :
    IsGeneric (P S hs) (join S hs K H) := by
  have hi := ZFSet.mem_insert_of_mem κ hγ
  have hγs : γ ⊆ insert γ γ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  refine ⟨⟨fun r hr ↦ hr.1, ⟨(P S hs).one_mem_P, ?_, fun h ↦ ?_⟩, fun r r' hr hr' hle ↦ ?_,
    fun r r' hr hr' ↦ ?_⟩, fun D hD hd ↦ ?_⟩
  · have h : restrict (P S hs).one γ = (stage S hγ).one :=
      (ZFSet.eq_empty _).mpr fun z hz ↦ ZFSet.notMem_empty z (mem_restrict.mp hz).1
    exact (congrArg (· ∈ K) h).mpr hK.one_mem
  · obtain ⟨v, hv⟩ := mem_dom.mp h
    exact (ZFSet.notMem_empty _ hv).elim
  · have h1 := csIter_le_restrict S hi hs hle
    refine ⟨hr', hK.upward hr.2.1 h1.mem_right h1, fun hd ↦ ?_⟩
    obtain ⟨h2, h3⟩ := last_le hK hle hd hr.2.1
    exact hH.upward (hr.2.2 h2) h3.mem_right h3
  · obtain ⟨r₁, h1, h2, hd₁⟩ := exists_active hK hH hr
    obtain ⟨r₂, h3, h4, hd₂⟩ := exists_active hK hH hr'
    obtain ⟨y, hy, hy₁, hy₂⟩ := hH.directed (h1.2.2 hd₁) (h3.2.2 hd₂)
    obtain ⟨r₃, h5, hd₃, h6, -, rfl⟩ := exists_realize hs hK hK.one_mem (hH.subset hy)
    obtain ⟨v, h7, -, hdv, hvK, -, hv⟩ := exists_common hK h1.1 hd₁ h1.2.1 h5 hd₃ h6 hK.one_mem hy₁
    obtain ⟨v', h8, h9, hdv', hvK', -, hv'⟩ := exists_common hK h3.1 hd₂ h3.2.1 h7.mem_left hdv hvK
      hK.one_mem (by rw [hv]; exact hy₂)
    exact ⟨v', ⟨h8.mem_left, hvK', fun _ ↦ by rw [hv', hv]; exact hy⟩, (h9.trans h7).trans h2,
      h8.trans h4⟩
  · have hP := (P S hs).P_mem
    have hγM := csIter_mem_M S hi
    have hYK : val K Y ∈ (M.extend _ hK).carrier := ⟨Y, hYM, hY.name, rfl⟩
    have hDK : D ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem hD
    have hQK := ((csIterStageQ M S hγ).eval hK).P_mem
    let E := ZFSet.sep (fun y ↦ ∃ r ∈ D, ZFSet.pair y r ∈ val K Y)
      ((csIterStageQ M S hγ).eval hK).P
    have hE : E ∈ (M.extend _ hK).carrier := sep_mem_of_definable (by zfdef) hQK
    obtain ⟨y, hy, hyE⟩ := hH.meets_dense E hE fun y hy ↦ by
      obtain ⟨r₁, h1, hd₁, h2, -, rfl⟩ := exists_realize hs hK hK.one_mem hy
      have hle := definable_le (P S hs)
      have hrM := trans hP h1
      obtain ⟨_, hu, ⟨r, hrD, hr, rfl⟩, -⟩ := hK.meets_definable_denseBelow h2
        (Q := fun u ↦ ∃ r ∈ D, (P S hs).Le r r₁ ∧ u = restrict r γ) (by zfdef [hle])
        fun c _ hc ↦ by
          obtain ⟨r₂, h3, rfl⟩ := (proj_stage S hi hs hγs).glue h1 hc
          obtain ⟨r, hr, h4⟩ := hd r₂ h3.mem_left
          have h5 := csIter_le_restrict S hi hs h4
          exact ⟨_, h5.mem_left, h5, r, hr, h4.trans h3, rfl⟩
      obtain ⟨h3, h4⟩ := last_le hK hr hd₁ hu
      exact ⟨_, ZFSet.mem_sep.mpr ⟨h4.mem_left, r, hrD,
        (hY.mem_iff hK).mpr ⟨hr.mem_left, h3, hu, rfl⟩⟩, h4⟩
    obtain ⟨-, r, hrD, hr⟩ := ZFSet.mem_sep.mp hyE
    obtain ⟨h1, h2, h3, rfl⟩ := (hY.mem_iff hK).mp hr
    exact ⟨r, ⟨h1, h3, fun _ ↦ hy⟩, hrD⟩

end Joint

/-! ## Names in the extension by the last coordinate -/

section Evaluation

variable {M : CTM.{u}} {κ γ e r x y z Y θ N R O J : ZFSet.{u}} {S : CSIterSpec M κ}
  {hγ : γ ∈ κ} {hs : insert γ γ ∈ insert κ κ} {K H G : Set ZFSet.{u}} {T : TestSystem.{u}}

/-- The generic set `G` meets the dense sets of the submodel `N` inside `N`, and the names of
sequences in `N` are avoided and caught. -/
structure Works {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V) (T : TestSystem.{u})
    (bad : ZFSet.{u} → ZFSet.{u} → Prop) (R N : ZFSet.{u}) (G : Set ZFSet.{u}) : Prop where
  gen : ∀ X ∈ N, (∀ r ∈ P.P, ∃ d ∈ X, P.Le d r) → ∃ p ∈ N, p ∈ G ∧ ∃ d ∈ X, P.Le p d
  avoid : ∀ ρ ∈ R, ∀ A ∈ N, Table P ZFSet.omega T.A ρ A →
    ∃ k : ℕ, ∀ m ≥ k, ∀ w ∈ G, ∀ a, ZFSet.pair w (ZFSet.pair (zfNat m) a) ∈ A →
      ¬ bad w a
  catch_ : ∀ t ∈ N, Table P ZFSet.omega T.B T.U t → ∀ k : ℕ,
    ∃ n ≥ k, ∃ b ∈ T.hit, ∃ w ∈ G, ZFSet.pair w (ZFSet.pair (zfNat n) b) ∈ t

section Submodel

variable {P : ForcingPoset M.carrier} {hG : IsGeneric P G}

/-- Single sequences are avoided by good submodels. -/
theorem GoodR.single {V : Set ZFSet.{u}} [TransitiveModel V] {f ρ : ZFSet.{u}} (h : GoodR T R N)
    (hm : Model V θ N) (hA : T.A ∈ N) (hω : ZFSet.omega ∈ N) (hρ : ρ ∈ R) (hf : f ∈ N)
    (hff : ZFSet.IsFunc ZFSet.omega T.A f)
    (hr : ∀ m : ℕ, ZFSet.pair (zfNat m) (apply f (zfNat m)) ∈ ρ) :
    ∃ k : ℕ, ∀ m ≥ k, apply f (zfNat m) ∉ T.bad := by
  have hne : ∃ a, a ∈ N := ⟨_, hf⟩
  have hg := prod_in hm hω hω
  let g := ZFSet.sep (fun z ↦ ∃ i ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ a ∈ T.A, ∃ x ∈ grid,
    x = ZFSet.pair i m ∧ z = ZFSet.pair x a ∧ ZFSet.pair m a ∈ f) (ZFSet.prod grid T.A)
  have hgN : g ∈ N := sep_mem_model hm (prod_in hm hg hA) (by bdef hne)
  have hgm {i m a : ZFSet.{u}} : ZFSet.pair (ZFSet.pair i m) a ∈ g ↔
      i ∈ ZFSet.omega ∧ ZFSet.pair m a ∈ f := by
    constructor
    · intro h
      obtain ⟨-, i', hi, m', -, a', -, x, -, rfl, h1, h2⟩ := ZFSet.mem_sep.mp h
      obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
      exact ⟨hi, h2⟩
    · rintro ⟨hi, h⟩
      obtain ⟨hm, ha⟩ := ZFSet.pair_mem_prod.mp (hff.1 h)
      have hy := ZFSet.pair_mem_prod.mpr ⟨hi, hm⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, ha⟩, i, hi, m, hm, a, ha, _, hy, rfl,
        rfl, h⟩
  have hgf : ZFSet.IsFunc grid T.A g := by
    refine ⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩
    obtain ⟨i, hi, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨a, ha, hu⟩ := hff.2 m hm
    exact ⟨a, hgm.mpr ⟨hi, ha⟩, fun b hb ↦ hu b (hgm.mp hb).2⟩
  have hap (i m : ℕ) : apply g (ZFSet.pair (zfNat i) (zfNat m)) = apply f (zfNat m) :=
    apply_eq_of_mem (isFunction_of_isFunc hgf) (hgm.mpr ⟨zfNat_mem_omega i,
      pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega m)⟩)
  obtain ⟨k, hk⟩ := h.avoid ρ hρ g hgN hgf fun i m ↦ by rw [hap]; exact hr m
  exact ⟨k, fun m hm ↦ hap k m ▸ hk k le_rfl m hm⟩

end Submodel

section Join

variable (E : Ctx S hs T R O J z θ N) (hγN : γ ∈ N) (hK : IsGeneric (stage S hγ) K)
  (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H) (hYN : Y ∈ N) (hY : IsLast S hγ hs Y)

include E hγN hK hH hYN hY

/-- Tables of names have values in the extension of the submodel. -/
theorem exists_value (m₁ : Model (M.extend _ hK).carrier θ (genericSubmodel (stage S hγ) N K))
    (hQ : Has (genericSubmodel (stage S hγ) N K) ((csIterStageQ M S hγ).eval hK))
    {o : ZFSet.{u}} (hQ1 : o ∈ genericSubmodel (stage S hγ) N K) (ho : o ∈ H)
    (m₂ : Model ((M.extend _ hK).extend _ hH).carrier θ
      (genericSubmodel ((csIterStageQ M S hγ).eval hK) (genericSubmodel (stage S hγ) N K) H))
    {I C W D : ZFSet.{u}} (hI : I ∈ N) (hC : C ∈ N) (hD : D ∈ N) (ht : Table (P S hs) I C W D) :
    ∃ f ∈ genericSubmodel ((csIterStageQ M S hγ).eval hK) (genericSubmodel (stage S hγ) N K) H,
      ZFSet.IsFunc I C f ∧ ∀ x a, ZFSet.pair x a ∈ f ↔
        ∃ w ∈ join S hs K H, ZFSet.pair w (ZFSet.pair x a) ∈ D := by
  let Q := (csIterStageQ M S hγ).eval hK
  let N₁ := genericSubmodel (stage S hγ) N K
  have hm := E.model
  have hG := join_isGeneric hK hH hY (hm.trans hYN)
  have Eγ := E.stage (ZFSet.mem_insert_of_mem κ hγ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hγN
  have h0 : (stage S hγ).one ∈ N := elemSubmodel_empty_mem hm.mem hm.regular hm.omega
    hm.elem.2.2 ⟨_, hγN⟩
  have up {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ genericSubmodel Q N₁ H :=
    sub_extend m₁ hQ1 ho hH (sub_extend hm h0 hK.one_mem hK hx)
  have hΛ : val K Y ∈ genericSubmodel Q N₁ H := sub_extend m₁ hQ1 ho hH
    ((mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨Y, hYN, hY.name, rfl⟩)
  have hHN : genericSet Q H ∈ genericSubmodel Q N₁ H :=
    genericSet_extend m₁ hQ1 ho hQ.carrier hH
  have hne : ∃ a, a ∈ genericSubmodel Q N₁ H := ⟨_, hΛ⟩
  have hPN := up E.has.carrier
  have hI' := up hI
  have hC' := up hC
  have hD' := up hD
  let f := ZFSet.sep (fun z ↦ ∃ y ∈ genericSet Q H, ∃ r ∈ (P S hs).P,
    ZFSet.pair y r ∈ val K Y ∧ ZFSet.pair r z ∈ D) (ZFSet.prod I C)
  have hf : f ∈ genericSubmodel Q N₁ H := sep_mem_model m₂ (prod_in m₂ hI' hC') (by bdef hne)
  have hfm {x a : ZFSet.{u}} : ZFSet.pair x a ∈ f ↔
      ∃ w ∈ join S hs K H, ZFSet.pair w (ZFSet.pair x a) ∈ D := by
    constructor
    · intro h
      obtain ⟨-, y, hy, r, -, h1, h2⟩ := ZFSet.mem_sep.mp h
      obtain ⟨h3, h4, h5, rfl⟩ := (hY.mem_iff hK).mp h1
      exact ⟨r, ⟨h3, h5, fun _ ↦ (mem_genericSet hH.subset).mp hy⟩, h2⟩
    · rintro ⟨w, hw, h⟩
      obtain ⟨v, hv, hvw, hd⟩ := exists_active hK hH hw
      have h1 := ht.down hvw h
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr (ht.mem h).2, _,
        (mem_genericSet hH.subset).mpr (hv.2.2 hd), v, hv.1,
          (hY.mem_iff hK).mpr ⟨hv.1, hd, hv.2.1, rfl⟩, h1⟩
  refine ⟨f, hf, ⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩, fun x a ↦ hfm⟩
  have hle := definable_le (P S hs)
  have hCM := hm.trans hC
  have hDM := hm.trans hD
  have hxM := trans (hm.trans hI) hx
  obtain ⟨w, hw, ⟨a, -, ha⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun w ↦ ∃ a ∈ C, ZFSet.pair w (ZFSet.pair x a) ∈ D) (by zfdef) fun v hv _ ↦ by
      obtain ⟨u, a, h1, h2⟩ := ht.dense v hv x hx
      exact ⟨u, h1.mem_left, h1, a, (ht.mem h2).2.2, h2⟩
  refine ⟨a, hfm.mpr ⟨w, hw, ha⟩, fun b hb ↦ ?_⟩
  obtain ⟨w', hw', hb⟩ := hfm.mp hb
  obtain ⟨v, -, h1, h2⟩ := hG.directed hw hw'
  exact ht.unique (ht.down h2 hb) (ht.down h1 ha)

/-- **The joint generic set works** if the extension of the submodel is good. -/
theorem works_join (he : IsNGenericIn M.carrier (stage S hγ) N e) (heK : e ∈ K)
    (m₁ : Model (M.extend _ hK).carrier θ (genericSubmodel (stage S hγ) N K))
    (hQ : Has (genericSubmodel (stage S hγ) N K) ((csIterStageQ M S hγ).eval hK))
    {o : ZFSet.{u}} (hQ1 : o ∈ genericSubmodel (stage S hγ) N K) (ho : o ∈ H)
    (m₂ : Model ((M.extend _ hK).extend _ hH).carrier θ
      (genericSubmodel ((csIterStageQ M S hγ).eval hK) (genericSubmodel (stage S hγ) N K) H))
    (hy : IsNGenericIn (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK)
      (genericSubmodel (stage S hγ) N K) y) (hyH : y ∈ H)
    {β₀ Bd : ZFSet.{u}} (hb : β₀ ⊆ γ) (hgood : GoodR (systemAt T β₀ Bd K) R
      (genericSubmodel ((csIterStageQ M S hγ).eval hK) (genericSubmodel (stage S hγ) N K) H)) :
    Works (P S hs) T (BadAt β₀ Bd) R N (join S hs K H) := by
  let Q := (csIterStageQ M S hγ).eval hK
  let N₁ := genericSubmodel (stage S hγ) N K
  have hm := E.model
  have Eγ := E.stage (ZFSet.mem_insert_of_mem κ hγ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hγN
  have h0 : (stage S hγ).one ∈ N := elemSubmodel_empty_mem hm.mem hm.regular hm.omega
    hm.elem.2.2 ⟨_, hγN⟩
  have hωN := omega_in hm E.has
  have hω : ZFSet.omega ∈ genericSubmodel Q N₁ H :=
    sub_extend m₁ hQ1 ho hH (sub_extend hm h0 hK.one_mem hK hωN)
  have value {I C W D : ZFSet.{u}} (hI : I ∈ N) (hC : C ∈ N) (hD : D ∈ N)
      (ht : Table (P S hs) I C W D) := exists_value E hγN hK hH hYN hY m₁ hQ hQ1 ho m₂ hI hC hD ht
  have mem {I C f x : ZFSet.{u}} (hf : ZFSet.IsFunc I C f) (hx : x ∈ I) :
      ZFSet.pair x (apply f x) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hx)
  refine ⟨fun X hX hd ↦ ?_, fun ρ hρ A hA ht ↦ ?_, fun t htN ht k ↦ ?_⟩
  · have up {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ N₁ := sub_extend hm h0 hK.one_mem hK hx
    have hΛ : val K Y ∈ N₁ := (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨Y, hYN, hY.name, rfl⟩
    have hne : ∃ a, a ∈ N₁ := ⟨_, hΛ⟩
    have hPN := up E.has.carrier
    have hLN := up E.has.order
    have hX' := up hX
    have hQc := hQ.carrier
    let X₁ := ZFSet.sep (fun y ↦ ∃ r ∈ (P S hs).P, ZFSet.pair y r ∈ val K Y ∧
      ∃ d ∈ X, ZFSet.pair r d ∈ (P S hs).le) Q.P
    have hX₁ : X₁ ∈ N₁ := sep_mem_model m₁ hQ.carrier (by bdef hne)
    have hd₁ : ∀ v ∈ Q.P, ∃ a ∈ X₁, Q.Le a v := fun v hv ↦ by
      obtain ⟨H', hH', hvH⟩ := exists_generic (M.extend _ hK) Q hv
      have hG' := join_isGeneric hK hH' hY (hm.trans hYN)
      obtain ⟨r₁, h1, hd₁, h2, -, rfl⟩ := exists_realize hs hK hK.one_mem hv
      have hr₁ : r₁ ∈ join S hs K H' := ⟨h1, h2, fun _ ↦ hvH⟩
      have hle := definable_le (P S hs)
      have hXM := hm.trans hX
      obtain ⟨r, hr, ⟨d, hdX, hrd⟩, hrr⟩ := hG'.meets_definable_denseBelow hr₁
        (Q := fun r ↦ ∃ d ∈ X, (P S hs).Le r d) (by zfdef [hle]) fun c hc _ ↦ by
          obtain ⟨d, hdX, hdc⟩ := hd c hc
          exact ⟨d, hdc.mem_left, hdc, d, hdX, (P S hs).le_refl d hdc.mem_left⟩
      obtain ⟨h3, h4⟩ := eval_le hrr (ZFSet.mem_insert _ _) hd₁ hK hr.2.1
      exact ⟨_, ZFSet.mem_sep.mpr ⟨h4.mem_left, r, hr.1,
        (hY.mem_iff hK).mpr ⟨hr.1, h3, hr.2.1, rfl⟩, d, hdX, hrd⟩, h4⟩
    have hle := definable_le Q
    have hNV := m₁.elem.1
    have hXV := m₁.trans hX₁
    obtain ⟨u, hu, ⟨a, haX, haN, hua⟩, -⟩ := hH.meets_definable_denseBelow hyH
      (Q := fun u ↦ ∃ a ∈ X₁, a ∈ N₁ ∧ Q.Le u a) (by zfdef [hle]) fun v _ hv ↦ by
        obtain ⟨a, ha, u, h1, h2, h3⟩ := hy.2 X₁ hX₁ ZFSet.sep_subset hd₁ v hv
        obtain ⟨ha, haN⟩ := ZFSet.mem_inter.mp ha
        exact ⟨u, h1, h2, a, ha, haN, h3⟩
    have haH := hH.upward hu hua.mem_right hua
    obtain ⟨r, hrN, hr⟩ := m₁.pick (sep_mem_model m₁ hPN (R := fun r ↦ ZFSet.pair a r ∈ val K Y ∧
      ∃ d ∈ X, ZFSet.pair r d ∈ (P S hs).le) (by bdef hne)) (by
        obtain ⟨-, r, h1, h2⟩ := ZFSet.mem_sep.mp haX
        exact ⟨r, ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩)
    obtain ⟨hrP, h1, hrd⟩ := ZFSet.mem_sep.mp hr
    obtain ⟨-, hdr, hrK, rfl⟩ := (hY.mem_iff hK).mp h1
    refine ⟨r, ?_, ⟨hrP, hrK, fun _ ↦ haH⟩, hrd⟩
    obtain ⟨τ, hτ, hn, rfl⟩ := (mem_genericSubmodel_iff _ hK.one_mem).mp hrN
    exact genericSubmodel_val_mem_ground M _ hm.mem hm.regular hm.omega Eγ.power hm.elem
      Eγ.has.carrier Eγ.has.order h0 E.has.carrier hτ hn he hK heK hrP
  · obtain ⟨f, hf, hff, hfm⟩ := value hωN E.sys.A hA ht
    have hA' := sub_extend m₁ hQ1 ho hH (sub_extend hm h0 hK.one_mem hK E.sys.A)
    obtain ⟨k, hk⟩ := hgood.single m₂ hA' hω hρ hf hff fun m ↦ by
      obtain ⟨w, -, hw⟩ := (hfm _ _).mp (mem hff (zfNat_mem_omega m))
      exact ht.small hw
    refine ⟨k, fun m hm w hw a ha hbad ↦ hk m hm ?_⟩
    rw [apply_eq_of_mem (isFunction_of_isFunc hff) ((hfm _ _).mpr ⟨w, hw, ha⟩)]
    exact mem_systemAt_bad.mpr ⟨_, hw.2.1, (badAt_restrict hb).mpr hbad⟩
  · obtain ⟨f, hf, hff, hfm⟩ := value hωN E.sys.B htN ht
    obtain ⟨n, hn, hit⟩ := hgood.catch_ f hf ⟨hff, fun m ↦ by
      obtain ⟨w, -, hw⟩ := (hfm _ _).mp (mem hff (zfNat_mem_omega m))
      exact ht.small hw⟩ k
    obtain ⟨w, hw, h⟩ := (hfm _ _).mp (mem hff (zfNat_mem_omega n))
    exact ⟨n, hn, _, hit, w, hw, h⟩

end Join

end Evaluation

end TopologyByExample.Forcing.RandomGuess
