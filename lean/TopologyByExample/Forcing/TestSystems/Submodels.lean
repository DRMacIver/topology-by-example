/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitMaster
public import TopologyByExample.Forcing.RandomGuess.TablesInModel
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Examples.PFADefs
import TopologyByExample.Forcing.LaverHitting.Successor
import TopologyByExample.Forcing.NoNewReals.Eval
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.Proper.CountableGeneric
import TopologyByExample.Forcing.TreePoset.Model

/-!
# Elementary submodels and their generic extensions

We collect facts on a countable elementary submodel `N` which contains a poset, and on its
extension by a generic set `G`.

* `N` contains some largest condition of the poset, so that results on `N[G]` do not need the
  hypothesis that the distinguished largest condition belongs to `N`.
* Suppose that below each condition in a countable elementary submodel there is a condition with
  some definable property, which may depend on the submodel. Then for finitely many members of the
  ground model there is a countable elementary submodel with these members such that some condition
  in `G` has the property for this submodel. In particular, for a proper poset there is a condition
  in `G` which is generic for the submodel.
* The power set of a set of the ground model in the extension has a canonical name. It is definable
  by bounded formulas from the poset and from the power set of a large product, so that it belongs
  to submodels which contain these sets.
* Let `l` be a cardinal of the extension `M[G]`. If `N` contains a set `H(χ)` of the ground model,
  for a regular cardinal `χ > l` such that the poset belongs to `H(χ)`, then the set `H(l)` in the
  sense of `M[G]` belongs to `N[G]`. For an iteration one parameter in the ground model suffices for
  all stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight PartitionForcing

/-! ### Members of a submodel -/

section Members

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N l A : ZFSet.{u}}

/-- One parameter for finitely many. -/
theorem exists_pack {xs : List ZFSet.{u}} (h : ∀ x ∈ xs, x ∈ V) :
    ∃ z ∈ V, ∀ θ N, Model V θ N → z ∈ N → ∀ x ∈ xs, x ∈ N := by
  induction xs with
  | nil => exact ⟨∅, empty_mem V, fun _ _ _ _ x hx ↦ (List.not_mem_nil hx).elim⟩
  | cons y ys ih =>
    obtain ⟨z, hz, hk⟩ := ih fun x hx ↦ h x (.tail _ hx)
    refine ⟨ZFSet.pair y z, pair_mem (h y (.head _)) hz, fun θ N hm hN x hx ↦ ?_⟩
    obtain ⟨h₁, h₂⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
    rcases List.mem_cons.mp hx with rfl | hx
    exacts [h₁, hk θ N hm h₂ x hx]

/-- The submodel contains the power sets of its members of hereditarily small size. -/
theorem powerset_mem (hm : Model V θ N) (hl : l ∈ V)
    (hr : IsRegularCardinalIn V l) (hH : heredCardLtIn V l ∈ N) (hA : A ∈ N)
    (hAl : A ∈ heredCardLtIn V l) : powersetIn V A ∈ N := by
  have he : powersetIn V A = ZFSet.sep (· ⊆ A) (heredCardLtIn V l) := by
    ext x
    rw [mem_powersetIn (hm.trans hA), ZFSet.mem_sep]
    refine ⟨fun h ↦ ⟨subset_mem_heredCardLtIn_of_mem hl hr.1 h.1 hAl h.2, h.2⟩,
      fun h ↦ ⟨((mem_heredCardLtIn hl hr.1).mp h.1).1, h.2⟩⟩
  rw [he]
  exact hm.sep hH (R := fun ρ ↦ ρ 0 ⊆ ρ 1) (PureDelta0.subset 0 1) [A] (by simpa using hA)
    fun _ _ ↦ Iff.rfl

/-- Being a function is a bounded property. -/
theorem isFunc_iff {X Y F : ZFSet.{u}} : ZFSet.IsFunc X Y F ↔
    (∀ z ∈ F, z ∈ ZFSet.prod X Y) ∧ ∀ x ∈ X, ∃ y ∈ Y, ZFSet.pair x y ∈ F ∧
      ∀ w ∈ Y, ZFSet.pair x w ∈ F → w = y := by
  constructor
  · refine fun h ↦ ⟨fun z hz ↦ h.1 hz, fun x hx ↦ ?_⟩
    obtain ⟨y, hy, hu⟩ := h.2 x hx
    exact ⟨y, (ZFSet.pair_mem_prod.mp (h.1 hy)).2, hy, fun w _ hw ↦ hu w hw⟩
  · refine fun h ↦ ⟨fun z hz ↦ h.1 z hz, fun x hx ↦ ?_⟩
    obtain ⟨y, -, hy, hu⟩ := h.2 x hx
    exact ⟨y, hy, fun w hw ↦ hu w (ZFSet.pair_mem_prod.mp (h.1 _ hw)).2 hw⟩

end Members

/-! ### Largest conditions -/

section Largest

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {θ N o x : ZFSet.{u}}

/-- The submodel is contained in its generic extension. -/
theorem sub_extend (hm : Model M.carrier θ N) (h0 : o ∈ N) (ho : o ∈ G)
    (hG : IsGeneric Q G) (hx : x ∈ N) : x ∈ genericSubmodel Q N G :=
  (mem_genericSubmodel_iff _ hG.one_mem).mpr ⟨_, hm.check_mem h0 hx,
    isName_check (hG.subset ho) x, val_check ho x⟩

/-- The generic set belongs to the generic extension of the submodel. -/
theorem genericSet_extend (hm : Model M.carrier θ N) (h0 : o ∈ N) (ho : o ∈ G)
    (hP : Q.P ∈ N) (hG : IsGeneric Q G) : genericSet Q G ∈ genericSubmodel Q N G := by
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

/-- The submodel contains a largest condition. -/
theorem exists_largest (hm : Model M.carrier θ N) (hQ : Has N Q) :
    ∃ o ∈ N, o ∈ Q.P ∧ ∀ p ∈ Q.P, ZFSet.pair p o ∈ Q.le := by
  have hne : ∃ a, a ∈ N := ⟨_, hQ.carrier⟩
  have hP := hQ.carrier
  have hl := hQ.order
  have h : ZFSet.sep (fun o ↦ ∀ p ∈ Q.P, ZFSet.pair p o ∈ Q.le) Q.P ∈ N :=
    sep_mem_model hm hP (by bdef hne)
  obtain ⟨o, h1, h2⟩ := hm.pick h ⟨Q.one, ZFSet.mem_sep.mpr ⟨Q.one_mem_P, fun p ↦ Q.le_one p⟩⟩
  exact ⟨o, h1, ZFSet.mem_sep.mp h2⟩

/-- The submodel is contained in its generic extension. -/
theorem sub_extend' (hm : Model M.carrier θ N) (hQ : Has N Q) (hG : IsGeneric Q G) (hx : x ∈ N) :
    x ∈ genericSubmodel Q N G := by
  obtain ⟨o, h1, h2, h3⟩ := exists_largest hm hQ
  exact sub_extend hm h1 (hG.upward hG.one_mem h2 (h3 _ Q.one_mem_P)) hG hx

/-- The generic set belongs to the generic extension of the submodel. -/
theorem exists_genericSet (hm : Model M.carrier θ N) (hQ : Has N Q) (hG : IsGeneric Q G) :
    ∃ Γ ∈ genericSubmodel Q N G, ∀ {x}, x ∈ Γ ↔ x ∈ G := by
  obtain ⟨o, h1, h2, h3⟩ := exists_largest hm hQ
  exact ⟨_, genericSet_extend hm h1 (hG.upward hG.one_mem h2 (h3 _ Q.one_mem_P)) hQ.carrier hG,
    mem_genericSet hG.subset⟩

/-- The poset with another largest condition. -/
@[expose] def posetWithOne (Q : ForcingPoset M.carrier) (o : ZFSet.{u}) (ho : o ∈ Q.P)
    (h : ∀ p ∈ Q.P, ZFSet.pair p o ∈ Q.le) : ForcingPoset M.carrier :=
  { Q with one := o, one_mem := trans Q.P_mem ho, one_mem_P := ho, le_one := h }

variable {ho : o ∈ Q.P} {h : ∀ p ∈ Q.P, ZFSet.pair p o ∈ Q.le}

/-- Both posets have the same generic sets. -/
theorem isGeneric_posetWithOne (hG : IsGeneric Q G) : IsGeneric (posetWithOne Q o ho h) G :=
  ⟨⟨hG.subset, hG.upward hG.one_mem ho (h _ Q.one_mem_P), hG.upward, hG.directed⟩, hG.meets_dense⟩

/-- Both posets give the same generic extension of a submodel. -/
theorem genericSubmodel_posetWithOne (hG : IsGeneric Q G) :
    genericSubmodel (posetWithOne Q o ho h) N G = genericSubmodel Q N G := ZFSet.ext fun _ ↦
  (mem_genericSubmodel_iff _ (isGeneric_posetWithOne (ho := ho) (h := h) hG).one_mem).trans
    (mem_genericSubmodel_iff Q hG.one_mem).symm

/-- **Below a generic condition the submodel gets no new members of its elements** in the ground
model. -/
theorem mem_genericSubmodel_iff_mem {q X : ZFSet.{u}} (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ) (hQ : Has N Q)
    (hq : IsNGenericIn M.carrier Q N q) (hG : IsGeneric Q G) (hqG : q ∈ G) (hX : X ∈ N)
    (hx : x ∈ X) : x ∈ genericSubmodel Q N G ↔ x ∈ N := by
  refine ⟨fun h ↦ ?_, sub_extend' hm hQ hG⟩
  obtain ⟨o, h1, h2, h3⟩ := exists_largest hm hQ
  have hG' := isGeneric_posetWithOne (ho := h2) (h := h3) hG
  rw [← genericSubmodel_posetWithOne (ho := h2) (h := h3) hG] at h
  obtain ⟨τ, hτ, hn, rfl⟩ := (mem_genericSubmodel_iff _ hG'.one_mem).mp h
  exact genericSubmodel_val_mem_ground M (posetWithOne Q o h2 h3) hm.mem hm.regular hm.omega hpow
    hm.elem hQ.carrier hQ.order h1 hX hτ hn hq hG' hqG hx

end Largest

end TopologyByExample.Forcing.RandomGuess

/-! ### Submodels with a suitable condition in the generic set -/

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PPointLimit PartitionTight PartitionForcing RandomGuess

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {N q r : ZFSet.{u}}

/-- Stronger conditions are generic, too. -/
theorem isNGenericIn_mono (h : IsNGenericIn M.carrier P N q) (hr : P.Le r q) :
    IsNGenericIn M.carrier P N r :=
  ⟨hr.mem_left, fun D hD hs hd v hv ↦ h.2 D hD hs hd v (hv.trans hr)⟩

/-- The set `X` consists of `p` and the elements of `a`. -/
private def IsInsert (p a X : ZFSet.{u}) : Prop :=
  p ∈ X ∧ (∀ y ∈ a, y ∈ X) ∧ ∀ y ∈ X, y = p ∨ y ∈ a

private theorem isInsert_iff {p a X : ZFSet.{u}} : IsInsert p a X ↔ X = insert p a := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    ext y
    rw [ZFSet.mem_insert_iff]
    exact ⟨h3 y, fun h ↦ h.elim (fun h ↦ h ▸ h1) (h2 y)⟩
  · rintro rfl
    exact ⟨ZFSet.mem_insert _ _, fun y ↦ ZFSet.mem_insert_of_mem _, fun y ↦ ZFSet.mem_insert_iff.mp⟩

/-- **Elementary submodels with a suitable condition in the generic set.** Suppose that below each
condition in a submodel with the given members there is a condition with a definable property, which
may depend on the submodel. Then for some such submodel the generic set contains a condition with
this property. -/
theorem exists_model_of_dense (hG : IsGeneric P G) {xs : List ZFSet.{u}}
    (hxs : ∀ x ∈ xs, x ∈ M.carrier) {Φ : ZFSet.{u} → ZFSet.{u} → Prop}
    (hΦ : Definable2 M.carrier Φ)
    (h : ∀ θ N, Model M.carrier θ N → (∀ x ∈ xs, x ∈ N ∧ x ∈ heredCardLtIn M.carrier θ) →
      Has N P → powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ →
        ∀ p ∈ P.P, p ∈ N → ∃ r, P.Le r p ∧ Φ N r) :
    ∃ θ N, Model M.carrier θ N ∧ (∀ x ∈ xs, x ∈ N ∧ x ∈ heredCardLtIn M.carrier θ) ∧ Has N P ∧
      powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ ∧ ∃ q ∈ G, Φ N q := by
  have hPM := P.P_mem
  have hLM := P.le_mem
  obtain ⟨a, ha, haf, hae⟩ := CohenSymmetry.realise_finite (M := M.carrier)
    (s := {x | x ∈ P.P :: P.le :: powersetIn M.carrier P.P :: xs})
    (List.finite_toSet _) fun y hy ↦ by
      simp only [Set.mem_ofPred_eq, List.mem_cons] at hy
      rcases hy with rfl | rfl | rfl | hy
      exacts [hPM, hLM, powersetIn_mem hPM, hxs y hy]
  obtain ⟨θ, hθ, hθr, hθ1, haH⟩ := exists_regular_uncountable_cardinal_with ha
  let H := heredCardLtIn M.carrier θ
  have hHM : H ∈ M.carrier := heredCardLtIn_mem hθ
  have hHt : ZFSet.IsTransitive H := heredCardLtIn_isTransitive hθ hθr.1
  obtain ⟨R, hR, hWO⟩ := exists_strictWellOrder_mem (M := M.carrier) hHM
  let Nm (p : ZFSet.{u}) : ZFSet.{u} := skolemHull H R (insert p a)
  have hin {y : ZFSet.{u}} (hy : y ∈ P.P :: P.le :: powersetIn M.carrier P.P :: xs) : y ∈ a :=
    (hae y).mpr hy
  have hPH : P.P ∈ H := hHt.mem_trans (hin (by simp)) haH
  have hNm {p : ZFSet.{u}} (hp : p ∈ P.P) : Model M.carrier θ (Nm p) ∧ insert p a ⊆ Nm p := by
    have hpM := trans hPM hp
    have hX : insert p a ∈ M.carrier := insert_mem hpM ha
    have hXH : insert p a ⊆ H := fun y hy ↦ by
      rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
      exacts [hHt.mem_trans hp hPH, hHt.mem_trans hy haH]
    have hXc : IsCountableIn M.carrier (insert p a) :=
      isCountableIn_insert hpM ha (isCountableIn_of_isFiniteIn ha haf)
    exact ⟨⟨hθ, hθr, hθ1, skolemHull_mem_general hHM hR hX,
      isCountableIn_skolemHull hHM hR hX hXH hWO hXc,
      skolemHull_subset_ambient, fun φ ρ hρ ↦ skolemHull_realize_iff hWO φ ρ hρ⟩,
      skolemHull_subset_base hXH⟩
  have hmem {p y : ZFSet.{u}} (hp : p ∈ P.P)
      (hy : y ∈ P.P :: P.le :: powersetIn M.carrier P.P :: xs) : y ∈ Nm p :=
    (hNm hp).2 (ZFSet.mem_insert_of_mem _ (hin hy))
  have hx {p : ZFSet.{u}} (hp : p ∈ P.P) : ∀ x ∈ xs, x ∈ Nm p ∧ x ∈ H := fun x hx ↦
    ⟨hmem hp (by simp [hx]), hHt.mem_trans (hin (by simp [hx])) haH⟩
  have hhas {p : ZFSet.{u}} (hp : p ∈ P.P) : Has (Nm p) P :=
    ⟨hmem hp (by simp), hmem hp (by simp)⟩
  have hpow : powersetIn M.carrier P.P ∈ H := hHt.mem_trans (hin (by simp)) haH
  have hdS := definable2_skolemHull hHM hR
  let D := ZFSet.sep (fun r ↦ ∃ p ∈ P.P, ∃ X ∈ M.carrier, IsInsert p a X ∧
    ∃ N ∈ M.carrier, N = skolemHull H R X ∧ Φ N r) P.P
  have hD : D ∈ M.carrier := sep_mem_of_definable (by unfold IsInsert; zfdef [hdS, hΦ]) hPM
  obtain ⟨r, hrG, hr⟩ := hG.meets_dense D hD fun p hp ↦ by
    obtain ⟨hm, hs⟩ := hNm hp
    obtain ⟨q, hqp, hq⟩ := h θ _ hm (hx hp) (hhas hp) hpow p hp (hs (ZFSet.mem_insert _ _))
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hqp.mem_left, p, hp, _, insert_mem (trans hPM hp) ha,
      isInsert_iff.mpr rfl, _, hm.elem.1, rfl, hq⟩, hqp⟩
  obtain ⟨-, p, hp, X, -, hX, N, -, rfl, hq⟩ := ZFSet.mem_sep.mp hr
  obtain rfl := isInsert_iff.mp hX
  exact ⟨θ, Nm p, (hNm hp).1, hx hp, hhas hp, hpow, r, hrG, hq⟩

/-- **Elementary submodels with a generic condition in the generic set.** -/
theorem exists_model_generic (hP : IsProperIn M.carrier P) (hG : IsGeneric P G)
    {xs : List ZFSet.{u}} (hxs : ∀ x ∈ xs, x ∈ M.carrier) :
    ∃ θ N, Model M.carrier θ N ∧ (∀ x ∈ xs, x ∈ N ∧ x ∈ heredCardLtIn M.carrier θ) ∧ Has N P ∧
      ∃ q ∈ G, IsNGenericIn M.carrier P N q := by
  obtain ⟨θ, N, h1, h2, h3, -, h4⟩ := exists_model_of_dense hG hxs (definable2_isNGenericIn P)
    fun θ N hm _ hN hpow p hp hpN ↦ by
      obtain ⟨q, -, hqp, hq⟩ := hP θ hm.mem hm.regular hm.large hpow N hm.elem hN.carrier hN.order
        p hp hpN
      exact ⟨q, hqp, hq⟩
  exact ⟨θ, N, h1, h2, h3, h4⟩

end TopologyByExample.Forcing.MeasuredModel

/-! ### The name of a power set -/

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight PartitionForcing

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {θ N C A : ZFSet.{u}}

/-- The canonical names of the elements of `C`. -/
@[expose] noncomputable def checks (o C : ZFSet.{u}) : ZFSet.{u} := dom (check o C)

theorem mem_checks {o e : ZFSet.{u}} : e ∈ checks o C ↔ ∃ x ∈ C, e = check o x := by
  rw [checks, mem_dom]
  constructor
  · rintro ⟨v, h⟩
    obtain ⟨x, hx, he⟩ := mem_check.mp h
    exact ⟨x, hx, (ZFSet.pair_inj.mp he).1⟩
  · rintro ⟨x, hx, rfl⟩
    exact ⟨o, mem_check.mpr ⟨x, hx, rfl⟩⟩

/-- The names of elements of `C` form a set of the model. -/
theorem checks_mem {V : Set ZFSet.{u}} [TransitiveModel V] {o : ZFSet.{u}} (ho : o ∈ V)
    (hC : C ∈ V) : checks o C ∈ V := dom_mem (check_mem ho hC)

/-- The canonical name of the power set of `C`. -/
@[expose] noncomputable def powName (V : Set ZFSet.{u}) [TransitiveModel V] (o C A : ZFSet.{u}) :
    ZFSet.{u} := ZFSet.prod (powersetIn V (ZFSet.prod (checks o C) A)) {o}

/-- The canonical name gives the power set in the extension. -/
theorem val_powName (hG : IsGeneric P G) (hC : C ∈ M.carrier) :
    val G (powName M.carrier P.one C P.P) = powersetIn (M.extend P hG).carrier C := by
  have h1 := P.one_mem
  have hE := checks_mem h1 hC
  have hEP := prod_mem hE P.P_mem
  have hCG : C ∈ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem hC
  ext y
  rw [mem_val, mem_powersetIn hCG]
  constructor
  · rintro ⟨ν, p, h, -, rfl⟩
    obtain ⟨hν, hνs⟩ := (mem_powersetIn hEP).mp (ZFSet.pair_mem_prod.mp h).1
    have hn : IsName P.P ν := isName_iff.mpr fun z hz ↦ by
      obtain ⟨e, he, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hνs hz)
      obtain ⟨x, -, rfl⟩ := mem_checks.mp he
      exact ⟨_, p, rfl, hp, isName_check P.one_mem_P x⟩
    refine ⟨⟨ν, hν, hn, rfl⟩, fun x hx ↦ ?_⟩
    obtain ⟨σ, p, h, -, rfl⟩ := mem_val.mp hx
    obtain ⟨x, hx, rfl⟩ := mem_checks.mp (ZFSet.pair_mem_prod.mp (hνs h)).1
    rwa [val_check hG.one_mem]
  · rintro ⟨⟨τ, hτ, hn, rfl⟩, hs⟩
    have hd := definable3_forcesMem P
    refine ⟨ZFSet.pairSep (fun e p ↦ ForcesMem P p e τ) (checks P.one C) P.P, P.one,
      ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn hEP).mpr ⟨?_, fun z hz ↦ ?_⟩,
        ZFSet.mem_singleton.mpr rfl⟩, hG.one_mem, ?_⟩
    · exact pairSep_mem (by zfdef [hd]) hE P.P_mem
    · obtain ⟨e, he, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨he, hp⟩
    · have ht {x : ZFSet.{u}} (hx : x ∈ C) :
          x ∈ val G τ ↔ ∃ p ∈ G, ForcesMem P p (check P.one x) τ := by
        have h := truth_mem hG (check_mem h1 (trans hC hx)) hτ (isName_check P.one_mem_P x) hn
        rwa [val_check hG.one_mem] at h
      ext x
      rw [mem_val]
      constructor
      · rintro ⟨e, p, h, hp, rfl⟩
        obtain ⟨he, -, h⟩ := pair_mem_pairSep.mp h
        obtain ⟨x, hx, rfl⟩ := mem_checks.mp he
        rw [val_check hG.one_mem]
        exact (ht hx).mpr ⟨p, hp, h⟩
      · intro hx
        obtain ⟨p, hp, h⟩ := (ht (hs hx)).mp hx
        exact ⟨_, p, pair_mem_pairSep.mpr ⟨mem_checks.mpr ⟨x, hs hx, rfl⟩, hG.subset hp, h⟩,
          hp, val_check hG.one_mem x⟩

/-- The canonical name is a name. -/
theorem isName_powName (hC : C ∈ M.carrier) :
    IsName P.P (powName M.carrier P.one C P.P) := isName_iff.mpr fun z hz ↦ by
  obtain ⟨ν, hν, o, ho, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain rfl := ZFSet.mem_singleton.mp ho
  refine ⟨ν, _, rfl, P.one_mem_P, isName_iff.mpr fun z hz ↦ ?_⟩
  obtain ⟨e, he, p, hp, rfl⟩ := ZFSet.mem_prod.mp
    (((mem_powersetIn (prod_mem (checks_mem P.one_mem hC) P.P_mem)).mp hν).2 hz)
  obtain ⟨x, -, rfl⟩ := mem_checks.mp he
  exact ⟨_, p, rfl, hp, isName_check P.one_mem_P x⟩

/-- An elementary submodel which contains the power set of a product contains the canonical name for
each smaller poset in the submodel. -/
theorem powName_in {V : Set ZFSet.{u}} [TransitiveModel V] {o B : ZFSet.{u}} (hm : Model V θ N)
    (ho : o ∈ N) (hE : checks o C ∈ N) (hB : powersetIn V (ZFSet.prod (checks o C) B) ∈ N)
    (hBV : B ∈ V) (hA : A ∈ N) (hAB : A ⊆ B) : powName V o C A ∈ N := by
  have hne : ∃ a, a ∈ N := ⟨_, ho⟩
  have hEA := prod_in hm hE hA
  have hEV := hm.trans hE
  have he : powersetIn V (ZFSet.prod (checks o C) A) =
      ZFSet.sep (fun x ↦ ∀ z ∈ x, z ∈ ZFSet.prod (checks o C) A)
        (powersetIn V (ZFSet.prod (checks o C) B)) := by
    ext x
    rw [mem_powersetIn (hm.trans hEA), ZFSet.mem_sep, mem_powersetIn (prod_mem hEV hBV)]
    refine ⟨fun h ↦ ⟨⟨h.1, fun z hz ↦ ?_⟩, fun z hz ↦ h.2 hz⟩, fun h ↦ ⟨h.1.1, fun z hz ↦ h.2 z hz⟩⟩
    obtain ⟨e, he, a, ha, rfl⟩ := ZFSet.mem_prod.mp (h.2 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨he, hAB ha⟩
  refine prod_in hm ?_ ?_
  · rw [he]
    exact sep_mem_model hm hB (by bdef hne)
  · exact hm.finite_mem ho (Set.finite_singleton o |>.subset fun x hx ↦ ZFSet.mem_singleton.mp hx)
      fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ ho

end TopologyByExample.Forcing.RandomGuess

/-! ### Sets of hereditarily small size -/

namespace TopologyByExample.Forcing.SuppliedRates

open TransitiveModel PPointLimit PartitionTight PartitionForcing RandomGuess

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {θ N χ l : ZFSet.{u}}

/-- The set of names in `a` which belong to a set of names in `a`. -/
private noncomputable def names (P a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun σ ↦ ∃ X ∈ a, σ ∈ X ∧ ∀ x ∈ X, ∀ z ∈ x, ∃ τ ∈ X, ∃ p ∈ P, z = ZFSet.pair τ p) a

/-- All elements of the set are names. -/
private theorem isName_of_mem {a σ : ZFSet.{u}} (h : σ ∈ names P.P a) : IsName P.P σ := by
  obtain ⟨-, X, -, hσ, hX⟩ := ZFSet.mem_sep.mp h
  exact IsNameSet.isName hX hσ

/-- All names in a set `H(χ)` occur. -/
private theorem mem_names (hχ : χ ∈ M.carrier) (hr : IsRegularCardinalIn M.carrier χ)
    (hω : ZFSet.omega ∈ χ) {σ : ZFSet.{u}} (hσ : σ ∈ heredCardLtIn M.carrier χ)
    (hn : IsName P.P σ) : σ ∈ names P.P (heredCardLtIn M.carrier χ) := by
  have hσM := ((mem_heredCardLtIn hχ hr.1).mp hσ).1
  have hD : insert σ (tc σ) ∈ heredCardLtIn M.carrier χ :=
    insert_mem_heredCardLtIn hχ hr hω hσ (tc_mem_heredCardLtIn hχ hr.1 hσ)
  have hdef : Definable1 M.carrier (IsName P.P) := definable1_isName P.P_mem
  refine ZFSet.mem_sep.mpr ⟨hσ, ZFSet.sep (IsName P.P) (insert σ (tc σ)),
    subset_mem_heredCardLtIn_of_mem hχ hr.1 (sep_mem_of_definable hdef
      (insert_mem hσM (tc_mem hσM))) hD ZFSet.sep_subset,
    ZFSet.mem_sep.mpr ⟨ZFSet.mem_insert _ _, hn⟩, fun x hx z hz ↦ ?_⟩
  obtain ⟨hx, hxn⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨τ, p, rfl, hp, hτ⟩ := isName_iff.mp hxn z hz
  refine ⟨τ, ZFSet.mem_sep.mpr ⟨ZFSet.mem_insert_of_mem _ ?_, hτ⟩, p, hp, rfl⟩
  have h1 : τ ∈ tc x := isTransitive_tc x _ (isTransitive_tc x _ (subset_tc x hz)
    (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
  · exact h1
  · exact tc_subset_of_isTransitive (isTransitive_tc σ x hx) (isTransitive_tc σ) h1

/-- The set `f` is an injection from `t` to `k`, by a bounded formula. -/
private def Inj (t k f : ZFSet.{u}) : Prop :=
  (∀ z ∈ f, ∃ x ∈ t, ∃ y ∈ k, z = ZFSet.pair x y) ∧
    (∀ x ∈ t, ∃ y ∈ k, ZFSet.pair x y ∈ f ∧ ∀ w ∈ k, ZFSet.pair x w ∈ f → w = y) ∧
    ∀ x ∈ t, ∀ x' ∈ t, ∀ y ∈ k, ZFSet.pair x y ∈ f → ZFSet.pair x' y ∈ f → x = x'

private theorem inj_iff {t k f : ZFSet.{u}} : Inj t k f ↔ IsInjection t k f := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    have hs : f ⊆ ZFSet.prod t k := fun z hz ↦ by
      obtain ⟨x, hx, y, hy, rfl⟩ := h1 z hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    refine ⟨⟨hs, fun x hx ↦ ?_⟩, h3⟩
    obtain ⟨y, -, hy, hu⟩ := h2 x hx
    exact ⟨y, hy, fun w hw ↦ hu w (ZFSet.pair_mem_prod.mp (hs hw)).2 hw⟩
  · rintro ⟨⟨h1, h2⟩, h3⟩
    refine ⟨fun z hz ↦ ?_, fun x hx ↦ ?_, h3⟩
    · obtain ⟨x, hx, y, hy, h⟩ := ZFSet.mem_prod.mp (h1 hz)
      exact ⟨x, hx, y, hy, h⟩
    · obtain ⟨y, hy, hu⟩ := h2 x hx
      exact ⟨y, (ZFSet.pair_mem_prod.mp (h1 hy)).2, hy, fun w _ hw ↦ hu w hw⟩

/-- **The set `H(l)` of a generic extension belongs to the extension of a submodel** which contains
`l` and the set `H(χ)` of the ground model, for a larger regular cardinal `χ`. -/
theorem heredCardLtIn_mem_extend (hG : IsGeneric P G) (hm : Model M.carrier θ N)
    (hm' : Model (M.extend P hG).carrier θ (genericSubmodel P N G)) (hP : P.P ∈ N)
    (ho : P.one ∈ N) (hχ : χ ∈ M.carrier) (hr : IsRegularCardinalIn M.carrier χ)
    (hω : ZFSet.omega ∈ χ) (hPχ : P.P ∈ heredCardLtIn M.carrier χ)
    (hH : heredCardLtIn M.carrier χ ∈ N) (hlχ : l ∈ χ) (hlN : l ∈ N)
    (hl : IsCardinalIn (M.extend P hG).carrier l) :
    heredCardLtIn (M.extend P hG).carrier l ∈ genericSubmodel P N G := by
  let W := (M.extend P hG).carrier
  have : TransitiveModel W := (M.extend P hG).model
  have hne : ∃ a, a ∈ N := ⟨_, hP⟩
  have hχW : χ ∈ W := subset_genericExtension P hG.one_mem hχ
  have hrW : IsRegularCardinalIn W χ :=
    isRegularCardinalIn_of_mem_heredCardLtIn M P hχ hr hω hPχ hG
  have hlW : l ∈ W := trans hχW hlχ
  -- the set `H(χ)` of the extension
  let ν := ZFSet.prod (names P.P (heredCardLtIn M.carrier χ)) {P.one}
  have hνN : ν ∈ N := by
    refine prod_in hm (sep_mem_model hm hH (by bdef hne)) ?_
    exact hm.finite_mem ho (Set.finite_singleton _ |>.subset fun x hx ↦ ZFSet.mem_singleton.mp hx)
      fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ ho
  have hνn : IsName P.P ν := isName_iff.mpr fun z hz ↦ by
    obtain ⟨σ, hσ, o, ho, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain rfl := ZFSet.mem_singleton.mp ho
    exact ⟨σ, _, rfl, P.one_mem_P, isName_of_mem hσ⟩
  have hBe : val G ν = heredCardLtIn W χ := by
    ext x
    rw [mem_val]
    constructor
    · rintro ⟨σ, p, h, -, rfl⟩
      have hσ := (ZFSet.pair_mem_prod.mp h).1
      exact val_mem_heredCardLtIn M P hχ hr hω hPχ hG (ZFSet.mem_sep.mp hσ).1 (isName_of_mem hσ)
    · intro hx
      obtain ⟨σ, hσ, hn, rfl⟩ := exists_name_mem_heredCardLtIn M P hχ hr hω hPχ hG hx
      exact ⟨σ, P.one, ZFSet.pair_mem_prod.mpr ⟨mem_names hχ hr hω hσ hn,
        ZFSet.mem_singleton.mpr rfl⟩, hG.one_mem, rfl⟩
  have hB : heredCardLtIn W χ ∈ genericSubmodel P N G :=
    hBe ▸ (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨ν, hνN, hνn, rfl⟩
  have hlN' : l ∈ genericSubmodel P N G := sub_extend hm ho hG.one_mem hG hlN
  have hne' : ∃ a, a ∈ genericSubmodel P N G := ⟨_, hlN'⟩
  have hBt : (heredCardLtIn W χ).IsTransitive := heredCardLtIn_isTransitive hχW hrW.1
  have hlH : l ∈ heredCardLtIn W χ := ordinal_mem_heredCardLtIn hχW hrW.1 hlχ
  have hlo : l ⊆ χ := fun k hk ↦ hrW.1.1.isTransitive.mem_trans hk hlχ
  have he : heredCardLtIn W l = ZFSet.sep (fun x ↦ ∃ t ∈ heredCardLtIn W χ,
      (∀ y ∈ x, y ∈ t) ∧ (∀ y ∈ t, ∀ w ∈ y, w ∈ t) ∧ ∃ k ∈ l, ∃ f ∈ heredCardLtIn W χ, Inj t k f)
        (heredCardLtIn W χ) := by
    ext x
    rw [ZFSet.mem_sep, mem_heredCardLtIn hlW hl]
    constructor
    · rintro ⟨hx, k, hk, f, hf, hi⟩
      have hxH : x ∈ heredCardLtIn W χ :=
        (mem_heredCardLtIn hχW hrW.1).mpr ⟨hx, k, hlo hk, f, hf, hi⟩
      have htH := tc_mem_heredCardLtIn hχW hrW.1 hxH
      refine ⟨hxH, tc x, htH, fun y hy ↦ subset_tc x hy, fun y hy w hw ↦ isTransitive_tc x y hy hw,
        k, hk, f, subset_mem_heredCardLtIn_of_mem hχW hrW.1 hf ?_ hi.1.1, inj_iff.mpr hi⟩
      exact prod_mem_heredCardLtIn hχW hrW hω htH (hBt.mem_trans hk hlH)
    · rintro ⟨hxH, t, ht, hxt, htt, k, hk, f, hf, hi⟩
      have hW {y : ZFSet.{u}} (hy : y ∈ heredCardLtIn W χ) : y ∈ W :=
        ((mem_heredCardLtIn hχW hrW.1).mp hy).1
      refine ⟨hW hxH, k, hk, hasInjectionIn_trans (tc_mem (hW hxH)) (hW ht) (trans hlW hk)
        (hasInjectionIn_of_subset (tc_mem (hW hxH)) ?_) ⟨f, hW hf, inj_iff.mp hi⟩⟩
      exact tc_subset_of_isTransitive (fun y hy ↦ hxt y hy) fun y hy w hw ↦ htt y hy w hw
  change heredCardLtIn W l ∈ _
  rw [he]
  exact sep_mem_model hm' hB (by unfold Inj; bdef hne')

/-- **One parameter for all stages of an iteration.** An elementary submodel in the ground model
which contains the parameter and the poset of a stage has an extension which contains the pair of
`z₀` and of the set `H(l)` in the sense of the stage. -/
theorem exists_param_hered {κ z₀ : ZFSet.{u}} (S : CSIterSpec M κ) (hz₀ : z₀ ∈ M.carrier)
    (hl : l ∈ M.carrier) : ∃ z ∈ M.carrier, ∀ {β θ N : ZFSet.{u}} {G : Set ZFSet.{u}}
      (hβ : β ∈ insert κ κ) (hG : IsGeneric (csIterPoset M S hβ) G), Model M.carrier θ N → z ∈ N →
        Has N (csIterPoset M S hβ) →
          Model (M.extend _ hG).carrier θ (genericSubmodel (csIterPoset M S hβ) N G) →
            IsCardinalIn (M.extend _ hG).carrier l →
              ZFSet.pair z₀ (heredCardLtIn (M.extend _ hG).carrier l) ∈
                genericSubmodel (csIterPoset M S hβ) N G := by
  have hκ := ZFSet.mem_insert κ κ
  obtain ⟨χ, hχ, hr, h1, hx⟩ := exists_regular_uncountable_cardinal_with (M := M.carrier)
    (insert_mem hl (singleton_mem (csIterPoset M S hκ).P_mem))
  have hHt := heredCardLtIn_isTransitive hχ hr.1
  have hω : ZFSet.omega ∈ χ := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have hlχ : l ∈ heredCardLtIn M.carrier χ := hHt.mem_trans (ZFSet.mem_insert _ _) hx
  have hPχ : (csIterPoset M S hκ).P ∈ heredCardLtIn M.carrier χ :=
    hHt.mem_trans (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)) hx
  refine ⟨ZFSet.pair z₀ (ZFSet.pair l (heredCardLtIn M.carrier χ)),
    pair_mem hz₀ (pair_mem hl (heredCardLtIn_mem hχ)), fun {β θ N G} hβ hG hm hz hN hm' hlc ↦ ?_⟩
  have hpar {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ N) :=
    elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  obtain ⟨hz₀N, h⟩ := hpar hz
  obtain ⟨hlN, hHN⟩ := hpar h
  have ho : (csIterPoset M S hβ).one ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hlN⟩
  have hsub : (csIterPoset M S hβ).P ⊆ (csIterPoset M S hκ).P :=
    csIterP_mono S (csIter_mem_M S hβ) (csIter_mem_M S hκ) (csIter_subset_kappa S hβ)
  -- the cardinal `l` is less than `χ`
  have hlχ' : l ∈ χ := by
    have hno : χ ∉ heredCardLtIn M.carrier χ := fun h ↦ by
      obtain ⟨-, k, hk, hi⟩ := (mem_heredCardLtIn hχ hr.1).mp h
      exact hr.1.2 k hk (hasInjectionIn_trans hχ (tc_mem hχ) (trans hχ hk)
        (hasInjectionIn_of_subset hχ (subset_tc χ)) hi)
    rcases hlc.1.mem_trichotomous hr.1.1 with h | rfl | h
    · exact h
    · exact (hno hlχ).elim
    · exact (hno (hHt.mem_trans h hlχ)).elim
  exact elemSubmodel_pair_mem hm'.mem hm'.regular hm'.omega hm'.elem.2.2
    (sub_extend hm ho hG.one_mem hG hz₀N)
    (heredCardLtIn_mem_extend hG hm hm' hN.carrier ho hχ hr hω
      (subset_mem_heredCardLtIn_of_mem hχ hr.1 (csIterPoset M S hβ).P_mem hPχ hsub) hHN hlχ' hlN
      hlc)

end TopologyByExample.Forcing.SuppliedRates
