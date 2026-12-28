/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lift
public import TopologyByExample.Forcing.Iteration.FiniteSupport.CountableTraces
public import TopologyByExample.Forcing.HechlerSouslin.Admissible
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Forcing.CoherentTree.Iteration

/-!
# Padded orders

An order on `o` with greatest element `∅` extends to a larger set `O` if every element of `O`
outside `o` becomes equivalent to `∅`. In this way an order on `ω₁` becomes an iterand of an
iteration whose iterands are orders on a larger set.

* `pad`: the extended order.
* `CountableTraces.hasCountableTraces_pad`: it has countable traces if the first order has.
* `Linked.pad_prod_hasCCC`: its product with a poset `T` is ccc if the first order is linked to `T`.
* `FSFrame.stageCCC_of_prod`: an iterand whose product with `T` is ccc is ccc in the extension by
  `T`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree

namespace HechlerSouslin

/-- The retraction to `o` which maps everything outside `o` to `∅`. -/
@[expose] noncomputable def ret (o a : ZFSet.{u}) : ZFSet.{u} := by
  classical exact if a ∈ o then a else ∅

theorem ret_of_mem {o a : ZFSet.{u}} (h : a ∈ o) : ret o a = a := ite_eq_left h

theorem ret_mem {o a : ZFSet.{u}} (h0 : ∅ ∈ o) : ret o a ∈ o := by
  by_cases h : a ∈ o
  · rwa [ret_of_mem h]
  · rwa [ret, ite_eq_right h]

/-- The extension of an order on `o` to `O` in which the elements outside `o` are equivalent to
`∅`. -/
@[expose] noncomputable def pad (o R O : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b ∧ ∃ a' ∈ o, ∃ b' ∈ o,
    (a' = a ∨ (a ∉ o ∧ a' = ∅)) ∧ (b' = b ∨ (b ∉ o ∧ b' = ∅)) ∧ ZFSet.pair a' b' ∈ R)
    (ZFSet.prod O O)

private theorem ret_iff {o a a' : ZFSet.{u}} (h' : a' ∈ o) :
    (a' = a ∨ (a ∉ o ∧ a' = ∅)) ↔ a' = ret o a := by
  by_cases h : a ∈ o
  · simp [ret_of_mem h, h]
  · simp only [ret, ite_eq_right h]
    exact ⟨fun h1 ↦ h1.elim (fun e ↦ (h (e ▸ h')).elim) (·.2), fun e ↦ .inr ⟨h, e⟩⟩

theorem pair_mem_pad {o R O a b : ZFSet.{u}} (h0 : ∅ ∈ o) : ZFSet.pair a b ∈ pad o R O ↔
    a ∈ O ∧ b ∈ O ∧ ZFSet.pair (ret o a) (ret o b) ∈ R := by
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨ha, hb, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, a, ha, b, hb,
    rfl, _, ret_mem h0, _, ret_mem h0, (ret_iff (ret_mem h0)).mpr rfl,
      (ret_iff (ret_mem h0)).mpr rfl, h⟩⟩
  rintro ⟨-, a₁, ha, b₁, hb, he, a', ha', b', hb', h1, h2, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  rw [ret_iff ha'] at h1
  rw [ret_iff hb'] at h2
  exact ⟨ha, hb, h1 ▸ h2 ▸ h⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N]

theorem pad_mem {o R O : ZFSet.{u}} (ho : o ∈ N) (hR : R ∈ N) (hO : O ∈ N) : pad o R O ∈ N := by
  have h0 := empty_mem N
  exact sep_mem_of_definable (by zfdef) (prod_mem hO hO)

/-- The extension of an order with countable traces has countable traces. -/
theorem _root_.TopologyByExample.Forcing.CountableTraces.hasCountableTraces_pad {O R : ZFSet.{u}}
    (h : CountableTraces (aleph1In N) R) (hO : aleph1In N ⊆ O) {Q : ForcingPoset N}
    (hQP : Q.P = O) (hQl : Q.le = pad (aleph1In N) R O) : HasCountableTraces N Q := by
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hm {k p : ZFSet.{u}} (hk : k ∈ O) (hp : p ∈ O) : Q.Compat k p ↔
      Meets (aleph1In N) R (ret (aleph1In N) k) (ret (aleph1In N) p) := by
    have hle {a b : ZFSet.{u}} : Q.Le a b ↔ a ∈ O ∧ b ∈ O ∧
        ZFSet.pair (ret (aleph1In N) a) (ret (aleph1In N) b) ∈ R := by
      rw [ForcingPoset.Le, hQl, pair_mem_pad h0]
    constructor
    · rintro ⟨ρ, -, h1, h2⟩
      exact ⟨_, ret_mem h0, (hle.mp h1).2.2, (hle.mp h2).2.2⟩
    · rintro ⟨ρ, hρ, h1, h2⟩
      rw [← ret_of_mem hρ] at h1 h2
      exact ⟨ρ, hQP ▸ hO hρ, hle.mpr ⟨hO hρ, hk, h1⟩, hle.mpr ⟨hO hρ, hp, h2⟩⟩
  intro A hA hAO hAc
  have hA' : A ∩ aleph1In N ∈ N := inter_mem hA aleph1In_mem
  obtain ⟨δ, hδ, hs⟩ := exists_bound_of_isCountableIn_aleph1 (M := N)
    (A := insert ∅ (A ∩ aleph1In N)) (insert_mem (empty_mem N) hA') (fun x hx ↦ by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      exacts [h0, (ZFSet.mem_inter.mp hx).2])
    (isCountableIn_insert (empty_mem N) hA' (isCountableIn_of_subset hA' hA
      (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hAc))
  obtain ⟨δ', hδ', ht⟩ := h δ hδ
  have hs' := isOrdinal_aleph1In.isTransitive _ hδ'
  refine ⟨δ', trans aleph1In_mem hδ', fun x hx ↦ hQP ▸ hO (hs' hx),
    isCountableIn_of_mem_aleph1In hδ', fun p hp ↦ ?_⟩
  obtain ⟨q, hq, hpq⟩ := ht _ (ret_mem (a := p) h0)
  refine ⟨q, hq, fun k hk ↦ ?_⟩
  have hkO := hQP ▸ hAO hk
  rw [hm hkO (hQP ▸ hp), hm hkO (hO (hs' hq)), ret_of_mem (hs' hq)]
  refine hpq _ (hs _ ?_)
  by_cases h : k ∈ aleph1In N
  · rw [ret_of_mem h]
    exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_inter.mpr ⟨hk, h⟩)
  · rw [ret, ite_eq_right h]
    exact ZFSet.mem_insert _ _

/-- The property of being a padded order is expressed by a bounded formula. -/
theorem pureDelta0_pad (P o R O : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ρ P = pad (ρ o) (ρ R) (ρ O)) := by
  have hr (a' a o : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ρ a' = ρ a ∨ (ρ a ∉ ρ o ∧ ρ a' = ∅)) :=
    (PureDelta0.eq a' a).or ((PureDelta0.mem a o).not.and (PureDelta0.isEmpty a'))
  have hc (a b o R : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ a' ∈ ρ o, ∃ b' ∈ ρ o,
      (a' = ρ a ∨ (ρ a ∉ ρ o ∧ a' = ∅)) ∧ (b' = ρ b ∨ (ρ b ∉ ρ o ∧ b' = ∅)) ∧
        ZFSet.pair a' b' ∈ ρ R) :=
    PureDelta0.bex o (PureDelta0.bex (o + 1) ((hr 1 (a + 2) (o + 2)).and
      ((hr 0 (b + 2) (o + 2)).and (PureDelta0.pair_mem 1 0 (R + 2)))))
  refine ((PureDelta0.ball P (PureDelta0.bex (O + 1) (PureDelta0.bex (O + 2)
    ((PureDelta0.isPair 1 0 2).and (hc 1 0 (o + 3) (R + 3)))))).and
      (PureDelta0.ball O (PureDelta0.ball (O + 1) ((hc 1 0 (o + 2) (R + 2)).imp
        (PureDelta0.pair_mem 1 0 (P + 2)))))).of_iff fun ρ ↦ ?_
  constructor
  · rintro ⟨h1, h2⟩
    ext z
    constructor
    · intro hz
      obtain ⟨a, ha, b, hb, he, h⟩ := h1 z hz
      exact ZFSet.mem_sep.mpr ⟨ZFSet.mem_prod.mpr ⟨a, ha, b, hb, he⟩, a, ha, b, hb, he, h⟩
    · intro hz
      obtain ⟨-, a, ha, b, hb, rfl, h⟩ := ZFSet.mem_sep.mp hz
      exact h2 a ha b hb h
  · intro h
    refine ⟨fun z hz ↦ (ZFSet.mem_sep.mp (h ▸ hz : z ∈ pad (ρ o) (ρ R) (ρ O))).2,
      fun a ha b hb h' ↦ ?_⟩
    change ZFSet.pair a b ∈ ρ P
    rw [h]
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, a, ha, b, hb, rfl, h'⟩

/-- The image of a set of pairs `(ξ, (η, s))` under the retraction of `η` to `o`. -/
private noncomputable def retract (i o O S : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ ξ ∈ o, ∃ η ∈ o, ∃ s ∈ S,
    z = ZFSet.pair ξ (ZFSet.pair η s) ∧ ∃ η' ∈ O, ZFSet.pair ξ (ZFSet.pair η' s) ∈ i ∧
      (η = η' ∨ (η' ∉ o ∧ η = ∅))) (ZFSet.prod o (ZFSet.prod o S))

private theorem retract_mem {i o O S : ZFSet.{u}} (hi : i ∈ N) (ho : o ∈ N) (hO : O ∈ N)
    (hS : S ∈ N) : retract i o O S ∈ N := by
  have h0 := empty_mem N
  exact sep_mem_of_definable (by zfdef) (prod_mem ho (prod_mem ho hS))

private theorem of_mem_retract {i o O S ξ η s : ZFSet.{u}}
    (h : ZFSet.pair ξ (ZFSet.pair η s) ∈ retract i o O S) :
    ∃ ζ ∈ O, ZFSet.pair ξ (ZFSet.pair ζ s) ∈ i ∧ η = ret o ζ := by
  obtain ⟨-, ξ₁, -, η₁, hη₁, s₁, -, he, ζ, hζ, hi, hr⟩ := ZFSet.mem_sep.mp h
  obtain ⟨h1, he⟩ := ZFSet.pair_inj.mp he
  obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp he
  exact ⟨ζ, hζ, h1 ▸ h3 ▸ hi, h2.trans ((ret_iff hη₁).mp hr)⟩

/-- A padded order whose first order is linked to `S` has a ccc product with each poset on `S` in
which elements with a common extension are compatible. -/
theorem Linked.pad_prod_hasCCC {O S R : ZFSet.{u}} (hoO : aleph1In N ⊆ O) (hS : S ∈ N)
    {Q T : ForcingPoset N} (hQP : Q.P = O)
    (hQl : Q.le = pad (aleph1In N) R O) (hTP : T.P = S)
    (hTc : ∀ s ∈ S, ∀ s' ∈ S, (∃ t ∈ S, s ⊆ t ∧ s' ⊆ t) → T.Compat s s')
    (h : Linked N S (aleph1In N) R) : HasCCC N (prodPoset Q T) := by
  have ho := aleph1In_mem (M := N)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  intro A hA hAa
  by_contra hu
  obtain ⟨i, hi, hif, hii⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
  have hAs {a : ZFSet.{u}} (ha : a ∈ A) : ∃ η ∈ O, ∃ s ∈ S, a = ZFSet.pair η s := by
    have := ZFSet.mem_prod.mp (show a ∈ ZFSet.prod Q.P T.P from hAa.1 ha)
    rwa [hQP, hTP] at this
  obtain ⟨ξ, hξ, ξ', hξ', hne, η, hη, η', hη', s, hs, s', hs', h1, h2, ⟨ρ, hρ, h3, h4⟩, ht⟩ :=
    h _ (retract_mem hi ho (hQP ▸ Q.P_mem : O ∈ N) hS) fun γ hγ ↦ by
      have hs := isLimitOrdinal_aleph1In.2.2 γ hγ
      obtain ⟨a, ha, -⟩ := hif.2 _ hs
      obtain ⟨η, hη, s, hs', rfl⟩ := hAs (ZFSet.pair_mem_prod.mp (hif.1 ha)).2
      have hr := ret_mem (a := η) h0
      exact ⟨_, hs, ZFSet.mem_insert _ _, _, hr, s, hs', ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.pair_mem_prod.mpr ⟨hr, hs'⟩⟩, _, hs, _, hr, s, hs',
          rfl, η, hη, ha, (ret_iff hr).mpr rfl⟩⟩
  obtain ⟨ζ, hζ, hi1, rfl⟩ := of_mem_retract h1
  obtain ⟨ζ', hζ', hi2, rfl⟩ := of_mem_retract h2
  obtain ⟨t, htP, h5, h6⟩ := hTc s hs s' hs' ht
  have ha := (ZFSet.pair_mem_prod.mp (hif.1 hi1)).2
  have ha' := (ZFSet.pair_mem_prod.mp (hif.1 hi2)).2
  have hle {ζ : ZFSet.{u}} (hζ : ζ ∈ O) (h : ZFSet.pair ρ (ret (aleph1In N) ζ) ∈ R) :
      Q.Le ρ ζ := by
    change ZFSet.pair ρ ζ ∈ Q.le
    rw [hQl, pair_mem_pad h0, ret_of_mem hρ]
    exact ⟨hoO hρ, hζ, h⟩
  refine hAa.2 _ ha _ ha' (fun he ↦ hne (hii ξ hξ ξ' hξ' _ ha hi1 (he ▸ hi2))) ?_
  exact ⟨ZFSet.pair ρ t, ZFSet.pair_mem_prod.mpr ⟨hQP ▸ hoO hρ, htP⟩,
    prodPoset_le_iff_mem.mpr ⟨hQP ▸ hoO hρ, htP, hQP ▸ hζ, hTP ▸ hs, hle hζ h3, h5⟩,
    prodPoset_le_iff_mem.mpr ⟨hQP ▸ hoO hρ, htP, hQP ▸ hζ', hTP ▸ hs', hle hζ' h4, h6⟩⟩

end HechlerSouslin

namespace FSFrame

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

/-- If the iterand at `β` has a ccc product with `T` in the extensions by the earlier part, then it
is ccc in the further extensions by `T`. -/
theorem stageCCC_of_prod (T : ForcingPoset M.carrier) {β : ZFSet.{u}} (hβ : β ∈ I.L)
    (h : ∀ (hg : I.Good β (I.le book β) (apply book β)) (K : Set ZFSet.{u})
      (hK : IsGeneric (I.before hb hbf hβ) K), HasCCC (M.extend _ hK).carrier
        (prodPoset (I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ)
          (apply_mem_codomain hbf hβ) hg hK) (T.lift (subset_genericExtension _ hK.one_mem)))) :
    I.StageCCC hb hbf T hβ := by
  intro hg H hH A hA hAW hanti
  let P := I.before hb hbf hβ
  let N := (M.extend _ hH).carrier
  obtain ⟨hK, he⟩ := prodPoset_fst_generic hH
  let K : Set ZFSet.{u} := {p | ∃ t ∈ T.P, ZFSet.pair p t ∈ H}
  let H₂ : Set ZFSet.{u} := {t | ∃ p ∈ P.P, ZFSet.pair p t ∈ H}
  let MK := M.extend P hK
  have hMK : M.carrier ⊆ MK.carrier := subset_genericExtension _ hK.one_mem
  let T' : ForcingPoset MK.carrier := T.lift hMK
  have hH₂ : IsGeneric T' H₂ := prodPoset_snd_generic hH hK rfl
  let N₂ := (MK.extend T' hH₂).carrier
  have hKN₂ : MK.carrier ⊆ N₂ := subset_genericExtension _ hH₂.one_mem
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hH.one_mem
  have hHN := genericSet_mem_genericExtension (prodPoset P T) hH.toIsFilter
  have hKN : MK.carrier ⊆ N := genericExtension_subset_of_mem P hK.subset hsub (by
    rw [he]
    exact dom_mem hHN)
  have hm {p t : ZFSet.{u}} (h : ZFSet.pair p t ∈ H) : p ∈ P.P ∧ t ∈ T.P :=
    ZFSet.pair_mem_prod.mp (hH.subset h)
  -- the two extensions are equal
  have hN₂N : N₂ ⊆ N := genericExtension_subset_of_mem T' hH₂.subset hKN (by
    have : genericSet T' H₂ = ran (genericSet (prodPoset P T) H) := by
      ext t
      rw [mem_genericSet hH₂.subset, mem_ran]
      constructor
      · rintro ⟨p, -, h⟩
        exact ⟨p, (mem_genericSet hH.subset).mpr h⟩
      · rintro ⟨p, h⟩
        have h := (mem_genericSet hH.subset).mp h
        exact ⟨p, (hm h).1, h⟩
    rw [this]
    exact ran_mem hHN)
  have hNN₂ : N ⊆ N₂ := genericExtension_subset_of_mem _ hH.subset (hMK.trans hKN₂) (by
    have : genericSet (prodPoset P T) H = ZFSet.prod (genericSet P K) (genericSet T' H₂) := by
      ext z
      rw [mem_genericSet hH.subset, ZFSet.mem_prod]
      constructor
      · intro hz
        obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hz)
        exact ⟨p, (mem_genericSet hK.subset).mpr ⟨t, ht, hz⟩, t,
          (mem_genericSet hH₂.subset).mpr ⟨p, hp, hz⟩, rfl⟩
      · rintro ⟨p, hp, t, ht, rfl⟩
        obtain ⟨t', ht', h1⟩ := (mem_genericSet hK.subset).mp hp
        obtain ⟨p', hp', h2⟩ := (mem_genericSet hH₂.subset).mp ht
        obtain ⟨w, hw, h3, h4⟩ := hH.directed h1 h2
        obtain ⟨r, hr, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hw)
        have h3 := prodPoset_le_iff_mem.mp h3
        have h4 := prodPoset_le_iff_mem.mp h4
        have hpP := (hm h1).1
        have htT := (hm h2).2
        exact hH.upward hw (ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩) (prodPoset_le_iff_mem.mpr
          ⟨hr, hv, hpP, htT, h3.2.2.2.2.1, h4.2.2.2.2.2⟩)
    rw [this]
    exact prod_mem (hKN₂ (genericSet_mem_genericExtension _ hK.toIsFilter))
      (genericSet_mem_genericExtension _ hH₂.toIsFilter))
  have hp := h hg K hK
  have hT' : HasCCC MK.carrier T' := hasCCC_of_prod (prod_hasCCC_comm hp)
  obtain ⟨i, hi, hin⟩ := thinIn_of_prod_hasCCC hT' hp hH₂ A (hNN₂ hA) hAW hanti
  exact ⟨i, hN₂N hi, hin⟩

end FSFrame

end TopologyByExample.Forcing
