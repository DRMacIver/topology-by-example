/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cohen.CCC
public import TopologyByExample.Forcing.CohenSymmetry.Rename
public import TopologyByExample.Forcing.Submodels.Elementary
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Statement

/-!
# Selection of countable traces in a Cohen extension

Intersect a ground elementary submodel with the row index set. Its closure
under countable sets handles both the supports of the names and an operation
in the extension approximated by a countable-valued ground map.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SmallSplitting

open TransitiveModel
open CohenSymmetry (graph finite_bits)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {θ W x A κ F : ZFSet.{u}}

/-- An elementary submodel is closed under evaluation of functions it contains. -/
private theorem eval_mem (ht : θ ∈ M) (hr : IsRegularCardinalIn M θ)
    (hw : IsElemSubmodel (heredCardLtIn M θ) W)
    (hf : F ∈ W) (hfun : IsFunction F) (hx : x ∈ W) (hd : x ∈ dom F) :
    apply F x ∈ W := by
  have hh := heredCardLtIn_isTransitive ht hr.1
  have hg := pair_apply_mem hfun hd
  have he : apply F x ∈ heredCardLtIn M θ :=
    hh _ (hh _ (hh _ (hw.1 hf) hg) (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))
  obtain ⟨φ, _, hφ⟩ := PureDelta0.pair_mem 1 0 2
  refine elemSubmodel_mem_of_unique_def hw (φ := φ) (ρ := fun | 0 => x | _ => F)
    (fun i ↦ by cases i <;> assumption) he fun y hy ↦ ?_
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv ↦ hh _ hu hv) _
    (fun i ↦ by rcases i with _ | _ | _ <;> [exact hy; exact hw.1 hx; exact hw.1 hf])]
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun h ↦ hfun.2 x y _ h hg, fun h ↦ h ▸ hg⟩

private theorem finite_mem (ht : θ ∈ M) (hr : IsRegularCardinalIn M θ)
    (hwθ : ZFSet.omega.{u} ∈ θ) (hw : IsElemSubmodel (heredCardLtIn M θ) W)
    (hne : ∃ a, a ∈ W) {s : Set ZFSet.{u}} (hs : s.Finite) (hsub : ∀ x ∈ s, x ∈ W) :
    ∃ a ∈ W, ∀ x, x ∈ a ↔ x ∈ s := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨∅, elemSubmodel_empty_mem ht hr hwθ hw hne, fun _ ↦ by simp⟩
  | @insert x s _ _ ih =>
    obtain ⟨a, ha, he⟩ := ih (fun y hy ↦ hsub _ (Set.mem_insert_of_mem x hy))
    exact ⟨_, elemSubmodel_insert_mem ht hr hwθ hw (hsub x (Set.mem_insert x s)) ha,
      fun y ↦ by rw [ZFSet.mem_insert_iff, he, Set.mem_insert_iff]⟩

/-- Domain large enough for all finite inputs. -/
def inputs (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) :=
  ZFSet.prod (powersetIn M κ) ZFSet.omega

/-- The permitted nice names for traces on the index set. -/
def maps (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) (hk : κ ∈ M) :=
  funsIn M κ (antichainsIn M (cohenPoset M κ hk))

/-- Forcing adds no finite subsets of a ground set. -/
theorem covers_inputs (hk : κ ∈ M) {N : Set ZFSet.{u}} :
    Covers N ZFSet.omega κ (inputs M κ) := by
  intro f _ hfin hsub n hn
  obtain ⟨s, hs, _, he⟩ := exists_isFiniteIn_of_finite (IsFiniteIn.finite (finiteAt_iff.mp hfin))
    (fun _ hx ↦ trans hk (hsub hx))
  have eq : s = f := ZFSet.ext he
  exact ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn hk).mpr ⟨eq ▸ hs, hsub⟩, hn⟩

/-- No external coordinates appear in the antichains over the trace. -/
private theorem clean_of_elem (ht : θ ∈ M) (hr : IsRegularCardinalIn M θ)
    (hwθ : ZFSet.omega.{u} ∈ θ) (hw : IsElemSubmodel (heredCardLtIn M θ) W)
    (hk : κ ∈ M) (hf : F ∈ W) (hF : F ∈ maps M κ hk) {i : ZFSet.{u}} (hi : i ∈ κ)
    (hni : i ∉ W ∩ κ) : Clean ZFSet.omega F (W ∩ κ) i := by
  let P := cohenPoset M κ hk
  have hfun := ((mem_funsIn hk (antichainsIn_mem P)).mp hF).2
  intro x hx a _ hax p hp n _ b _ he
  obtain ⟨hxw, hxk⟩ := ZFSet.mem_inter.mp hx
  have ha : apply F x = a := apply_eq_of_mem (isFunction_of_isFunc hfun) hax
  subst a
  have haw := eval_mem ht hr hw hf (isFunction_of_isFunc hfun) hxw (mem_dom.mpr ⟨_, hax⟩)
  obtain ⟨ham, hac⟩ := (mem_antichainsIn P).mp (apply_mem_codomain hfun hxk)
  have hpw := elemSubmodel_countable_subset ht hr hwθ hw haw
    (cohenPoset_hasCCC hk _ ham hac) hp
  have hcnt := isCountableIn_of_isFiniteIn (trans ham hp) (isFiniteIn_of_finite (trans ham hp)
    (finite_bits hk (hac.1 hp)))
  have hh := elemSubmodel_countable_subset ht hr hwθ hw hpw hcnt he
  have hin := (elemSubmodel_pair_proj_mem ht hr hw
    (elemSubmodel_pair_proj_mem ht hr hw hh).1).1
  exact hni (ZFSet.mem_inter.mpr ⟨hin, hi⟩)

/-- Hit recovers the usual evaluation of a nice name. -/
theorem hit_iff {P : ForcingPoset M} {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hf : ZFSet.IsFunc κ A F) (hx : x ∈ κ) :
    Hit F (genericSet P G) x ↔ ∃ p ∈ apply F x, p ∈ G := by
  constructor
  · rintro ⟨a, _, h, p, hp, hpg⟩
    rw [apply_eq_of_mem (isFunction_of_isFunc hf) h]
    exact ⟨p, hp, (mem_genericSet hG.subset).mp hpg⟩
  · rintro ⟨p, hp, hpg⟩
    have hg := graph hf hx
    exact ⟨_, mem_ran.mpr ⟨x, hg⟩, hg, p, hp, (mem_genericSet hG.subset).mpr hpg⟩

variable (N : CTM.{u}) (hk : κ ∈ N.carrier)
  {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset N.carrier κ hk) G)

include hG in
private theorem nice_map {a : ZFSet.{u}} (ha : a ∈ (N.extend _ hG).carrier) :
    ∃ F ∈ maps N.carrier κ hk, ∀ x ∈ κ,
      x ∈ a ↔ Hit F (genericSet (cohenPoset N.carrier κ hk) G) x := by
  let P := cohenPoset N.carrier κ hk
  obtain ⟨τ, ht, hn, rfl⟩ := ha
  obtain ⟨F, hf, _, hv⟩ := ccc_nice_antichain_map N P hk ht hn
  exact ⟨F, hf, fun x hx ↦ (hv x hx G hG).trans
    (hit_iff hG ((mem_funsIn hk (antichainsIn_mem P)).mp hf).2 hx).symm⟩

omit [TransitiveModel M] in
/-- Ground-model countable sets remain countable in the extension. -/
theorem countable_up {T : Set ZFSet.{u}} (h : M ⊆ T) (hc : IsCountableIn M A) :
    IsCountableIn T A := by
  obtain ⟨f, hf, hi⟩ := hc
  exact ⟨f, h hf, hi⟩

/-- Simultaneous selection for two arbitrary subsets and a closure operation
in the extension. -/
theorem select_extension : Select (N.extend _ hG).carrier ZFSet.omega κ
    (inputs N.carrier κ) (cntSubsetsIn N.carrier κ) (maps N.carrier κ hk)
    (genericSet (cohenPoset N.carrier κ hk) G) := by
  let C := cohenPoset N.carrier κ hk
  have hE : inputs N.carrier κ ∈ N.carrier := prod_mem (powersetIn_mem hk) omega_mem
  have hB : maps N.carrier κ hk ∈ N.carrier := funsIn_mem hk (antichainsIn_mem C)
  intro P hp Q hq _ _ H hh hfun
  obtain ⟨F, hf, hfp⟩ := nice_map N hk hG hp
  obtain ⟨J, hj, hjq⟩ := nice_map N hk hG hq
  obtain ⟨A, ha, haf, had, hac, happ⟩ :=
    ccc_countable_approx N C (cohenPoset_hasCCC hk) hG hE hk hh hfun
  have hf' := trans hB hf
  have hj' := trans hB hj
  have hX := insert_mem ha (upair_mem hf' hj')
  obtain ⟨θ, ht, hr, h₁, htX⟩ := exists_regular_uncountable_cardinal_with hX
  have hwθ := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h₁
  obtain ⟨W, hw, hs, he⟩ := exists_countable_elemSubmodel (heredCardLtIn_mem ht) hX
    (heredCardLtIn_isTransitive ht hr.1 _ htX)
    (isCountableIn_insert ha (upair_mem hf' hj') (isCountableIn_upair hf' hj'))
  have haw := hs (ZFSet.mem_insert_iff.mpr (.inl rfl))
  have hfw := hs (ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_pair.mpr (.inl rfl))))
  have hjw := hs (ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_pair.mpr (.inr rfl))))
  have hl := inter_mem hw hk
  have hsub : W ∩ κ ⊆ κ := fun _ h ↦ (ZFSet.mem_inter.mp h).2
  have hcnt := isCountableIn_of_subset hl hw (fun _ h ↦ (ZFSet.mem_inter.mp h).1) he.2.1
  refine ⟨_, (mem_cntSubsetsIn hk).mpr ⟨hl, hsub, hcnt⟩, hsub,
    countable_up (subset_genericExtension C hG.one_mem) hcnt, ?_,
    ⟨F, hf, fun x hx ↦ hfp x (hsub hx), fun _ ↦ clean_of_elem ht hr hwθ he.2.2 hk hfw hf⟩,
    ⟨J, hj, fun x hx ↦ hjq x (hsub hx), fun _ ↦ clean_of_elem ht hr hwθ he.2.2 hk hjw hj⟩⟩
  intro f hfm hfin hfl n hn i hi hv
  have hfn := IsFiniteIn.finite (finiteAt_iff.mp hfin)
  obtain ⟨s, hsw, heq⟩ := finite_mem ht hr hwθ he.2.2 ⟨_, haw⟩ hfn
    (fun _ h ↦ (ZFSet.mem_inter.mp (hfl h)).1)
  have hfw' : f ∈ W := (show s = f from ZFSet.ext heq) ▸ hsw
  have hnw := elemSubmodel_omega_subset ht hr hwθ he.2.2 ⟨_, haw⟩ hn
  have hew := elemSubmodel_pair_mem ht hr hwθ he.2.2 hfw' hnw
  have hed := covers_inputs hk f hfm hfin (fun _ h ↦ hsub (hfl h)) n hn
  have hval := eval_mem ht hr he.2.2 haw haf hew (by rw [had]; exact hed)
  have hmem := happ _ hed
  rw [apply_eq_of_mem (isFunction_of_isFunc hfun) hv] at hmem
  exact ZFSet.mem_inter.mpr
    ⟨elemSubmodel_countable_subset ht hr hwθ he.2.2 hval (hac _ hed).2 hmem, hi⟩

end TopologyByExample.Forcing.SmallSplitting
