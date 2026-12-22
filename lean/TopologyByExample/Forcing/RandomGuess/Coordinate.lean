/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Join
public import TopologyByExample.Forcing.RandomGuess.Names
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.NoNewReals.Eval

/-!
# Names in the extension by the last coordinate

Tables of names for a successor stage are evaluated in the generic extension of the submodel by a
generic set for the initial stage and one for the last iterand. If this extension is good, then the
joint generic set works for all dense sets and tables of the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight
open LaverHitting.Successor (stage steps insert_le)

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

/-- The submodel is contained in its generic extension. -/
theorem sub_extend (hm : Model M.carrier θ N) {o : ZFSet.{u}} (h0 : o ∈ N) (ho : o ∈ G)
    (hG : IsGeneric P G) (hx : x ∈ N) : x ∈ genericSubmodel P N G :=
  (mem_genericSubmodel_iff _ hG.one_mem).mpr ⟨_, hm.check_mem h0 hx,
    isName_check (hG.subset ho) x, val_check ho x⟩

/-- The generic set belongs to the generic extension of the submodel. -/
theorem genericSet_extend (hm : Model M.carrier θ N) {o : ZFSet.{u}} (h0 : o ∈ N) (ho : o ∈ G)
    (hP : P.P ∈ N) (hG : IsGeneric P G) : genericSet P G ∈ genericSubmodel P N G := by
  refine (mem_genericSubmodel_iff _ hG.one_mem).mpr ⟨_, NoNewReals.gDot_mem_model hm h0 hP,
    isName_gDot (hG.subset ho), ?_⟩
  ext x
  rw [mem_genericSet hG.subset, mem_val]
  constructor
  · rintro ⟨τ, p, h, hp, rfl⟩
    obtain ⟨p', -, he⟩ := mem_gDot.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rwa [val_check ho]
  · exact fun hx ↦ ⟨_, x, mem_gDot.mpr ⟨x, hG.subset hx, rfl⟩, hx, val_check ho x⟩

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

/-- **Good conditions make the extension of the submodel good**, for bad tests given by names. Here
each member of `C` is made bad by some condition in the generic set. -/
theorem Relative.goodR_of_goodAt {bad : ZFSet.{u} → ZFSet.{u} → Prop} {q C : ZFSet.{u}}
    (hm : Model M.carrier θ N) (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hPN : Has N P) (ho : P.one ∈ N) (hT : T.Mem N) (hTI : T.IsIn M.carrier) (hR : R ∈ N)
    (htr : ∀ x ∈ T.X, x ∈ N ↔ x ∈ T.K) (hb : Definable2 M.carrier bad)
    (hdown : ∀ w w' a, P.Le w' w → bad w a → bad w' a) (hq : IsNGenericIn M.carrier P N q)
    (hgood : Relative.GoodAt T bad R P N q) (hG : IsGeneric P G) (hqG : q ∈ G)
    (hC : ∀ a ∈ C, ∃ t ∈ G, bad t a) : GoodR { T with bad := C } R (genericSubmodel P N G) := by
  have hω := omega_in hm hPN
  have hgr := grid_in hm hPN
  have hgA := prod_in hm hgr hT.A
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  have hPM := P.P_mem
  have hlM := P.le_mem
  have hAM := hTI.A
  have h0 : (∅ : ZFSet.{u}) ∈ M.carrier := trans (omega_mem (M := M.carrier)) (zfNat_mem_omega 0)
  -- The other parts do not mention bad tests.
  have h := RandomGuess.goodR_of_goodAt (T := { T with bad := ∅ }) hm hpow hPN ho
    ⟨hT.A, hT.W, hT.B, hT.U, hT.X⟩ { hTI with bad := h0 } hR htr hq
    ⟨fun _ _ _ _ _ u hu ↦ ⟨u, .refl hu.mem_left, 0, fun _ _ _ _ _ _ _ _ ↦ ZFSet.notMem_empty _⟩,
      hgood.catch_⟩ hG hqG
  refine ⟨fun ρ hρ g hg hgf hgρ ↦ ?_, fun t ht hs ↦ h.catch_ t ht ⟨hs.func, hs.small⟩, h.trace⟩
  obtain ⟨σ, hσR, hσN, hgσ⟩ := exists_rate hm hpow hPN ho hq hG hqG hT.A hR hg hgf hρ hgρ
  have hA := hT.A
  have hwN : wide T.A σ ∈ N := sep_mem_model hm hgA (by bdef hne)
  obtain ⟨H, hH, hHt, hHv⟩ := exists_table_of_name hm hpow hPN ho hG hgr hA hwN hg hgf
    fun x hx ↦ by
      have hap := apply_mem_codomain hgf hx
      obtain ⟨e, he, m, hm', rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
      exact mem_wide.mpr ⟨he, hm', hap, hgσ e m⟩
  have hHM := hm.trans hH
  let K (u : ZFSet.{u}) : Prop := ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, i ∉ k →
    ∀ m ∈ ZFSet.omega, m ∉ i → ∀ w ∈ P.P, ZFSet.pair w u ∈ P.le → ∀ a ∈ T.A,
      ZFSet.pair w (ZFSet.pair (ZFSet.pair i m) a) ∈ H → ¬ bad w a
  obtain ⟨u, huG, hu, -⟩ := hG.meets_denseBelow hqG (D := ZFSet.sep K P.P)
    (sep_mem_of_definable (by unfold K; zfdef [hb]) hPM) fun v _ hv ↦ by
      obtain ⟨u, h1, k, hk⟩ := hgood.avoid σ hσR H hH hHt v hv
      refine ⟨u, ZFSet.mem_sep.mpr ⟨h1.mem_left, zfNat k, zfNat_mem_omega k,
        fun i hi hik m hm' hmi w _ hw a _ h ↦ ?_⟩, h1⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
      exact hk i (not_lt.mp fun h ↦ hik (zfNat_mem_iff.mpr h)) m
        (not_lt.mp fun h ↦ hmi (zfNat_mem_iff.mpr h)) w hw a h
  obtain ⟨-, k, hk, hu⟩ := ZFSet.mem_sep.mp hu
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  refine ⟨k, fun i hi m hm' hbad ↦ ?_⟩
  obtain ⟨t, ht, hta⟩ := hC _ hbad
  obtain ⟨w, hw, h1⟩ := hHv (ZFSet.pair (zfNat i) (zfNat m))
    (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩)
  obtain ⟨v₀, hv₀, h2, h3⟩ := hG.directed huG hw
  obtain ⟨v, hv, h4, h5⟩ := hG.directed hv₀ ht
  exact hu _ (zfNat_mem_omega i) (fun h ↦ (zfNat_mem_iff.mp h).not_ge hi) _ (zfNat_mem_omega m)
    (fun h ↦ (zfNat_mem_iff.mp h).not_ge hm') v (hG.subset hv) (h4.trans h2) _ (hHt.mem h1).2.2
    (hHt.down (h4.trans h3) h1) (hdown _ _ _ h5 hta)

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

end TopologyByExample.Forcing.RandomGuess
