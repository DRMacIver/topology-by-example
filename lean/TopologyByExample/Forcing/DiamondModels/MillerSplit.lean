/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Iterations
public import TopologyByExample.Forcing.DiamondModels.Iteration
import TopologyByExample.Forcing.ConvergenceModels.IterationModels
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Miller.Stem
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.DiamondModels.Category
import TopologyByExample.Forcing.DiamondModels.Swap

/-!
# The splitting diamond in the Miller model

Each coordinate of the generic filter of the iteration of Miller forcing gives a function `x` on the
natural numbers. Let `X` be an infinite set in the last model. The functions of the ground model are
not a meagre set in the last model. Thus there is a function `c` in the ground model such that for
each `l` we have `c(n) = x(n) + l` for infinitely many `n` in `X`. At the level `n` we use the
involution `i ↦ c(n) - i` of the numbers `i ≤ c(n)`. This moves `x` to a function which has each
value at infinitely many members of `X`. Hence the splitting diamond holds in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel PPointLimit LaverHitting.Successor Unpredictable Runs ProperIteration

/-! ### The number read from a filter of Miller trees -/

/-- The relation which says that the sequence `t` has the value `k` at `n`. -/
noncomputable def showsValue : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ t ∈ finSeqs ZFSet.omega, ∃ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega,
    z = ZFSet.pair t (ZFSet.pair n k) ∧ ZFSet.pair n k ∈ t)
    (ZFSet.prod (finSeqs ZFSet.omega) (ZFSet.prod ZFSet.omega ZFSet.omega))

theorem showsValue_mem {V : Set ZFSet.{u}} [TransitiveModel V] : showsValue ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hF := finSeqs_mem_of_mem hw
  exact sep_mem_of_definable (by zfdef) (prod_mem hF (prod_mem hw hw))

theorem tr_showsValue {t n k : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hk : k ∈ ZFSet.omega) : Tr showsValue t n k ↔ ZFSet.pair n k ∈ t := by
  rw [Tr, showsValue, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, t', -, n', -, k', -, he, h⟩
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp he
    exact h2 ▸ h
  · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩⟩,
      t, ht, n, hn, k, hk, rfl, h⟩

private theorem exists_long {V : Set ZFSet.{u}} [TransitiveModel V] {T : ZFSet.{u}}
    (hT : IsMillerTree V T) (n : ℕ) : ∃ t ∈ T, zfNat n ∈ dom t := by
  obtain ⟨t, ht, -, -, h⟩ := hT.long_split hT.2.2.1 (zfNat_mem_omega (n + 1))
  exact ⟨t, ht, h (ZFSet.mem_insert (zfNat n) (zfNat n))⟩

/-- **A generic filter of Miller trees reads a function.** -/
theorem reads_miller {V : Set ZFSet.{u}} [TransitiveModel V] {H : Set ZFSet.{u}}
    (hH : IsGeneric (millerPoset V) H) {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
    ∃ l ∈ ZFSet.omega, Reads showsValue H n l ∧
      ∀ l' ∈ ZFSet.omega, Reads showsValue H n l' → l' = l := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := (millerPoset V).P_mem
  have hnV : n ∈ V := trans hw hn
  let D := ZFSet.sep (fun T ↦ ∃ l ∈ ZFSet.omega, ∀ t ∈ T, ∀ k ∈ ZFSet.omega,
    ZFSet.pair n k ∈ t → k = l) (millerPoset V).P
  have hD : D ∈ V := sep_mem_of_definable (by zfdef) hP
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨T, hT, hTD⟩ := hH.meets_dense D hD fun T hT ↦ by
    have hT := mem_millerP.mp hT
    obtain ⟨t, ht, hnt⟩ := exists_long hT m
    have htF := hT.2.1 ht
    refine ⟨_, ZFSet.mem_sep.mpr ⟨(millerSubtree_le hT ht).mem_left, apply t (zfNat m),
      finSeqs_apply_mem_omega htF hnt, fun s hs k hk hsk ↦ ?_⟩, millerSubtree_le hT ht⟩
    obtain ⟨hsT, hst | hts⟩ := ZFSet.mem_sep.mp hs
    · exact (apply_eq_of_mem (finSeqs_isFunction htF) (hst hsk)).symm
    · exact (finSeqs_isFunction (hT.2.1 hsT)).2 _ _ _ hsk
        (hts (pair_apply_mem (finSeqs_isFunction htF) hnt))
  obtain ⟨hTP, l, hl, hTl⟩ := ZFSet.mem_sep.mp hTD
  have hTF := (mem_millerP.mp hTP).2.1
  refine ⟨l, hl, ⟨T, hT, fun t ht k hk h ↦ hTl t ht k hk ((tr_showsValue (hTF ht) hn hk).mp h)⟩,
    fun l' hl' ⟨T', hT', h'⟩ ↦ ?_⟩
  obtain ⟨R, hR, h1, h2⟩ := hH.directed hT hT'
  have hRt := mem_millerP.mp (hH.subset hR)
  obtain ⟨t, ht, hnt⟩ := exists_long hRt m
  have htF := hRt.2.1 ht
  have h3 := pair_apply_mem (finSeqs_isFunction htF) hnt
  have h4 := finSeqs_apply_mem_omega htF hnt
  have h5 := hTl t ((millerPoset_le_iff.mp h1).2.2 ht) _ h4 h3
  have h6 := h' t ((millerPoset_le_iff.mp h2).2.2 ht) _ h4 ((tr_showsValue htF hn h4).mpr h3)
  exact h6.symm.trans h5

/-! ### The involution given by a function -/

section Reflect

variable {V : Set ZFSet.{u}} [TransitiveModel V] {c p : ZFSet.{u}}

/-- At the level `n` the numbers `i` and `j` are exchanged if their sum is `c(n)`. -/
private noncomputable def reflection (c p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega,
    z = ZFSet.pair n (ZFSet.pair i j) ∧ ∃ k ∈ ZFSet.omega, ZFSet.pair n k ∈ c ∧
      (ZFSet.pair (ZFSet.pair i j) k ∈ p ∨ k ∈ i ∧ j = i))
    (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega))

private theorem reflection_mem (hc : c ∈ V) (hp : p ∈ V) : reflection c p ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  exact sep_mem_of_definable (by zfdef) (prod_mem hw (prod_mem hw hw))

variable (hp : ∀ a b k : ℕ, ZFSet.pair (ZFSet.pair (zfNat a) (zfNat b)) (zfNat.{u} k) ∈ p ↔
  k = a + b) (hc : ZFSet.IsFunc ZFSet.omega ZFSet.omega c)

include hp hc

private theorem tr_reflection {n : ZFSet.{u}} {k : ℕ} (hk : ZFSet.pair n (zfNat k) ∈ c) (i j : ℕ) :
    Tr (reflection c p) n (zfNat i) (zfNat j) ↔ i + j = k ∨ k < i ∧ j = i := by
  have hn := (ZFSet.pair_mem_prod.mp (hc.1 hk)).1
  rw [Tr, reflection, ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hn,
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega j⟩⟩)]
  constructor
  · rintro ⟨n', -, i', -, j', -, he, k', -, hk', h⟩
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain rfl := (isFunction_of_isFunc hc).2 _ _ _ hk' hk
    exact h.imp (fun h ↦ ((hp i j k).mp h).symm)
      fun h ↦ ⟨zfNat_mem_iff.mp h.1, zfNat_injective h.2⟩
  · intro h
    exact ⟨n, hn, _, zfNat_mem_omega i, _, zfNat_mem_omega j, rfl, _, zfNat_mem_omega k, hk,
      h.imp (fun h ↦ (hp i j k).mpr h.symm) fun h ↦ ⟨zfNat_mem_iff.mpr h.1, congrArg _ h.2⟩⟩

private theorem reflection_levelwise : IsLevelwise ZFSet.omega (reflection c p) := by
  have hsub {n i j : ZFSet.{u}} (h : Tr (reflection c p) n i j) :
      n ∈ ZFSet.omega ∧ i ∈ ZFSet.omega ∧ j ∈ ZFSet.omega := by
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h).1
    exact ⟨h1, ZFSet.pair_mem_prod.mp h2⟩
  have hval {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : ∃ k : ℕ, ZFSet.pair n (zfNat k) ∈ c := by
    obtain ⟨k, hk, -⟩ := hc.2 n hn
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hc.1 hk)).2
    exact ⟨k, hk⟩
  refine ⟨hsub, fun n hn i hi ↦ ?_, fun {n i j j'} h h' ↦ ?_, fun {n i j} h ↦ ?_⟩
  · obtain ⟨k, hk⟩ := hval hn
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    by_cases hik : i ≤ k
    · exact ⟨zfNat (k - i), (tr_reflection hp hc hk _ _).mpr (.inl (by omega))⟩
    · exact ⟨zfNat i, (tr_reflection hp hc hk _ _).mpr (.inr ⟨by omega, rfl⟩)⟩
  · obtain ⟨hn, hi, hj⟩ := hsub h
    obtain ⟨-, -, hj'⟩ := hsub h'
    obtain ⟨k, hk⟩ := hval hn
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj'
    have h1 := (tr_reflection hp hc hk _ _).mp h
    have h2 := (tr_reflection hp hc hk _ _).mp h'
    exact congrArg _ (by omega)
  · obtain ⟨hn, hi, hj⟩ := hsub h
    obtain ⟨k, hk⟩ := hval hn
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    have h1 := (tr_reflection hp hc hk _ _).mp h
    exact (tr_reflection hp hc hk _ _).mpr (by omega)

private theorem reflection_fix {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ∈ i → Tr (reflection c p) n i i := by
  obtain ⟨k, hk, -⟩ := hc.2 n hn
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hc.1 hk)).2
  refine ⟨_, zfNat_mem_omega k, fun i hi hki ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  exact (tr_reflection hp hc hk _ _).mpr (.inr ⟨zfNat_mem_iff.mp hki, rfl⟩)

end Reflect

/-- A finite sequence has an extension with a given value at a given later number. -/
private theorem exists_extension {s n k : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega)
    (hn : n ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega) (hsn : n ∉ dom s) :
    ∃ t ∈ finSeqs ZFSet.omega, s ⊆ t ∧ ZFSet.pair n k ∈ t := by
  let t := ZFSet.pairSep (fun j v ↦ ZFSet.pair j v ∈ s ∨ j ∉ dom s ∧ v = k) (insert n n)
    ZFSet.omega
  have ht {j v : ZFSet.{u}} : ZFSet.pair j v ∈ t ↔ j ∈ insert n n ∧ v ∈ ZFSet.omega ∧
      (ZFSet.pair j v ∈ s ∨ j ∉ dom s ∧ v = k) := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨j', hj, v', hv, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hj, hv, h⟩
    · exact fun ⟨hj, hv, h⟩ ↦ ⟨j, hj, v, hv, rfl, h⟩
  have hsf := finSeqs_isFunc_dom hs
  have hsF := finSeqs_isFunction hs
  have hdn : dom s ⊆ n := by
    have h1 := isOrdinal_omega.mem hn
    have h2 := isOrdinal_omega.mem (finSeqs_dom_mem_omega hs)
    rcases ZFSet.IsOrdinal.subset_total h2 h1 with h | h
    · exact h
    · exact ((h1.eq_or_mem_of_subset h2 h).elim (fun h ↦ h ▸ fun _ h ↦ h) fun h ↦ (hsn h).elim)
  refine ⟨t, mem_finSeqs.mpr ⟨_, ZFSet.omega_succ hn, fun z hz ↦ ?_, fun j hj ↦ ?_⟩, fun z hz ↦ ?_,
    ht.mpr ⟨ZFSet.mem_insert _ _, hk, .inr ⟨hsn, rfl⟩⟩⟩
  · obtain ⟨j, hj, v, hv, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hj, hv⟩
  · by_cases h : j ∈ dom s
    · refine ⟨apply s j, ht.mpr ⟨hj, finSeqs_apply_mem_omega hs h, .inl (pair_apply_mem hsF h)⟩,
        fun v hv ↦ ?_⟩
      exact ((ht.mp hv).2.2.resolve_right fun h' ↦ h'.1 h) |> fun h' ↦
        (apply_eq_of_mem hsF h').symm
    · refine ⟨k, ht.mpr ⟨hj, hk, .inr ⟨h, rfl⟩⟩, fun v hv ↦ ?_⟩
      exact ((ht.mp hv).2.2.resolve_left fun h' ↦ h (mem_dom.mpr ⟨v, h'⟩)).2
  · obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
    exact ht.mpr ⟨ZFSet.mem_insert_of_mem _ (hdn hj), hv, .inl hz⟩

/-! ### The iteration of Miller forcing -/

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

private theorem eval_miller {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (stage (millerIterSpec M) hγ) K) :
    (csIterStageQ M (millerIterSpec M) hγ).eval hK = millerPoset (M.extend _ hK).carrier :=
  supplies_miller.stage γ hγ K hK

theorem subsetsOf_miller : SubsetsOf (millerIterSpec M) (finSeqs ZFSet.omega) :=
  fun γ hγ K hK T hT ↦ by
    rw [eval_miller hγ hK] at hT
    exact (mem_millerP.mp hT).2.1

theorem invariant_miller : Invariant (millerIterSpec M) ∅ := fun γ hγ _ K K' hK hK' h ↦ by
  rw [eval_miller hγ hK, eval_miller hγ hK']
  have key : ∀ V V' : Set ZFSet.{u}, ∀ [TransitiveModel V] [TransitiveModel V'], V = V' →
      (millerPoset V).P = (millerPoset V').P ∧ (millerPoset V).le = (millerPoset V').le := by
    rintro V V' _ _ rfl
    exact ⟨rfl, rfl⟩
  exact key _ _ h

/-- The coordinates of the generic filter read functions. -/
theorem reads_miller_coord (hG : IsGeneric (millerIterPoset M) G) :
    ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega,
      Reads showsValue (coord G γ) n l ∧
        ∀ l' ∈ ZFSet.omega, Reads showsValue (coord G γ) n l' → l' = l := fun γ hγ n hn ↦ by
  have hs : insert γ γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ (isLimitOrdinal_aleph2In.2.2 γ hγ)
  have hsub := isOrdinal_aleph2In.isTransitive _ (isLimitOrdinal_aleph2In.2.2 γ hγ)
  have hu := upTo_generic (S := millerIterSpec M) hs hsub hG
  have h := coord_generic hγ hu
  rw [eval_miller hγ, coord_upTo hsub hG (ZFSet.mem_insert _ _)] at h
  exact reads_miller h hn

/-- **The filter at a coordinate can be moved to split a given infinite set.** -/
theorem canSplit_miller (hG : IsGeneric (millerIterPoset M) G) :
    CanSplit (millerIterSpec M) (finSeqs ZFSet.omega) showsValue G := by
  intro γ hγ X hX hinf
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hF := finSeqs_mem_of_mem hw
  have hγM := trans aleph2In_mem hγ
  have hread := reads_miller_coord hG γ hγ
  -- The function read at the coordinate `γ` belongs to the last model.
  have he : ({ZFSet.pair ∅ γ} : ZFSet.{u}) ∈ M.carrier :=
    singleton_mem (pair_mem (empty_mem _) hγM)
  obtain ⟨ν, hν, hνn, hg⟩ := exists_colouring_name (hb := hκ) (W := {∅}) subsetsOf_miller hF
    showsValue_mem he ⟨fun z hz ↦ by
      obtain rfl := ZFSet.mem_singleton.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hγ⟩, fun a ha ↦ by
      obtain rfl := ZFSet.mem_singleton.mp ha
      exact ⟨γ, ZFSet.mem_singleton.mpr rfl, fun d hd ↦
        (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hd)).2⟩⟩
  have hg := hg G hG ∅ γ (ZFSet.mem_singleton.mpr rfl)
  let W := M.extend _ hG
  have hgW : val G ν ∈ W.carrier := ⟨ν, hν, hνn, rfl⟩
  have hMW : M.carrier ⊆ W.carrier := subset_genericExtension _ hG.one_mem
  generalize val G ν = g at hg hgW
  obtain ⟨p, hp, hpa⟩ := CreatureQSet.exists_graph_of_primrec (V := M.carrier) Primrec.nat_add
  -- The dense sets.
  let I := ZFSet.prod ZFSet.omega.{u} ZFSet.omega
  have hI : I ∈ M.carrier := prod_mem hw hw
  let D := ZFSet.pairSep (fun a s ↦ ∃ l ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, a = ZFSet.pair l m ∧
    ∃ n ∈ ZFSet.omega, m ∈ n ∧ n ∈ X ∧ ∃ i ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega,
      ZFSet.pair ∅ (ZFSet.pair n i) ∈ g ∧ ZFSet.pair (ZFSet.pair i l) k ∈ p ∧ ZFSet.pair n k ∈ s)
    I (finSeqs ZFSet.omega)
  have hD : D ∈ W.carrier := by
    have h1 := hMW hw
    have h2 := hMW hF
    have h3 := hMW hI
    have h4 := hMW hp
    have h5 := empty_mem W.carrier
    have hX : X ∈ W.carrier := hX
    exact pairSep_mem (by zfdef) h3 h2
  obtain ⟨c, hc, hcf, hcD⟩ := exists_ground_function (S := millerIterSpec M)
    (millerIterSpec_allProper M) isLimitOrdinal_aleph2In.2.2
    SplittingColumns.supplies_miller_rowPreserving.stage hG (hMW hI)
    (isCountableIn_prod (hMW hw) (hMW hw) isCountableIn_omega isCountableIn_omega) hD
    fun a ha s hs ↦ by
      obtain ⟨l, hl, m, hm, rfl⟩ := ZFSet.mem_prod.mp ha
      obtain ⟨n, hn, hmn, hnX, hns⟩ : ∃ n ∈ ZFSet.omega, m ∈ n ∧ n ∈ X ∧ n ∉ dom s := by
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
        obtain ⟨b, hb⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hs)
        obtain ⟨n, hn, h, hnX⟩ := hinf _ (zfNat_mem_omega (max a b))
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        have h := zfNat_mem_iff.mp h
        refine ⟨_, hn, zfNat_mem_iff.mpr (by omega), hnX, fun h' ↦ ?_⟩
        rw [hb] at h'
        have := zfNat_mem_iff.mp h'
        omega
      obtain ⟨i, hi, hni, -⟩ := hread n hn
      obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨l', rfl⟩ := mem_omega_iff.mp hl
      obtain ⟨t, ht, hst, hnt⟩ := exists_extension hs hn (zfNat_mem_omega (i' + l')) hns
      exact ⟨t, ht, ZFSet.mem_pairSep.mpr ⟨_, ha, t, ht, rfl, _, hl, m, hm, rfl, n, hn, hmn, hnX,
        _, hi, _, zfNat_mem_omega (i' + l'), (hg n hn _ hi).mpr hni, (hpa _ _ _).mpr rfl, hnt⟩,
        hst⟩
  -- The involution.
  have hr := reflection_mem (V := M.carrier) hc hp
  have hl := reflection_levelwise hpa hcf
  refine ⟨_, turns_mem hw hr, turns_isInvolution hl, fun K hK ↦ ?_, fun l hlw m hm ↦ ?_⟩
  · rw [eval_miller hγ hK]
    exact miller_symmetric hl (subset_genericExtension _ hK.one_mem hr)
      fun n hn ↦ reflection_fix hpa hcf hn
  obtain ⟨s, -, hsD, hsc⟩ := hcD _ (ZFSet.pair_mem_prod.mpr ⟨hlw, hm⟩)
  obtain ⟨a, -, s', -, he, l', -, m', -, he', n, hn, hmn, hnX, i, hi, k, hk, h1, h2, h3⟩ :=
    ZFSet.mem_pairSep.mp hsD
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  obtain ⟨T, hT, hTi⟩ := (hg n hn i hi).mp h1
  refine ⟨n, hn, hmn, hnX, T, hT, fun t ht k' hk' hs ↦ ?_⟩
  obtain ⟨htF, htT⟩ := (mem_img_turns hl).mp ht
  have hnk := (tr_showsValue htF hn hk').mp hs
  obtain ⟨i', hi'⟩ := hl.total n hn k' hk'
  have h4 := hTi _ htT i' (hl.sub hi').2.2 ((tr_showsValue (turn_mem hl htF) hn
    (hl.sub hi').2.2).mpr ((mem_turn hl htF).mpr ⟨k', hnk, hi'⟩))
  subst h4
  refine hl.unique (hl.symm hi') ?_
  obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨l', rfl⟩ := mem_omega_iff.mp hlw
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact (tr_reflection hpa hcf (hsc h3) _ _).mpr (.inl ((hpa _ _ _).mp h2).symm)

/-- **The splitting diamond holds in the Miller model.** -/
theorem splittingDiamondIn_miller (hCH : CHIn M.carrier) (hG : IsGeneric (millerIterPoset M) G) :
    SplittingDiamondIn (M.extend _ hG).carrier :=
  splittingDiamondIn_iteration hG allPic_miller hCH invariant_miller subsetsOf_miller
    (finSeqs_mem_of_mem omega_mem) isCountableIn_finSeqs_omega showsValue_mem
    (reads_miller_coord hG) (canSplit_miller hG)

end TopologyByExample.Forcing.DiamondModels
