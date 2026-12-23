/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Twist
public import TopologyByExample.Forcing.NoNewReals.Induct
public import TopologyByExample.Wip.EightModels.Mixed.Patterns
public import TopologyByExample.Wip.EightModels.Mixed.Tower
import all TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.TreeIteration.SouslinPreserve
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Forcing once with the poset of targets

Let `Q` be a thin ccc poset. The poset of targets has, below each condition of a countable
elementary submodel containing the data, a master condition for this submodel. So it adds no
countable sequences of elements of the ground model, and it preserves `ω₁`. The master conditions
are also masters together with every condition of `Q`, and therefore `Q` remains ccc. The generic
filter gives each target an antichain with nodes of arbitrarily large countable height, so no
target is a Souslin tree in a larger model with the same `ω₁`. Finally, a coherent family of
patterns remains one, so that `Q` also remains thin if it consists of patterns.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit TreePoset NoNewReals CoherentTree

/-! ### Masters for one submodel -/

section Master

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {D K S T p q θ : ZFSet.{u}}

/-- **Masters for one submodel.** Below every condition of the submodel there is a master for it. -/
theorem exists_master (hQ : HasCCC V Q) (hQt : Thin V Q) (hK : Model V θ K) (hH : Has V Q K)
    (hC : conds V Q ∈ K) (hp : p ∈ conds V Q) (hpK : p ∈ K) :
    ∃ q, (targetPoset V Q).Le q p ∧ IsMaster (conds V Q) Q.P Q.le K q := by
  have hKV := hK.elem.1
  have hs {N : ZFSet.{u}} (hN : N ∈ ({K} : ZFSet.{u})) : N = K := ZFSet.mem_singleton.mp hN
  have hT : IsChain V θ {K} := by
    refine ⟨singleton_mem hKV, isCountableIn_of_subset (singleton_mem hKV)
      (insert_mem hKV (empty_mem V)) (fun x hx ↦ ZFSet.mem_insert_iff.mpr (.inl (hs hx)))
        (insert_countable hKV (empty_mem V) empty_countable), fun N hN ↦ hs hN ▸ hK,
      fun N hN L hL ↦ .inr (.inl ((hs hN).trans (hs hL).symm)), fun N hN ↦ ?_⟩
    obtain rfl := hs hN
    have he (x) (hx : x ∈ ({N} : ZFSet.{u}) ∩ N) : False := by
      obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hx
      exact ZFSet.mem_irrefl _ (hs h₁ ▸ h₂)
    exact hK.finite_mem hC (Set.finite_empty.subset fun x hx ↦ (he x hx).elim)
      fun x hx ↦ (he x hx).elim
  obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hp
  obtain ⟨b, G, hq, hqp, -, -, hm⟩ := exists_chain_master (B := ∅) hQ hQt hT
    (fun N hN ↦ hs hN ▸ hH) (fun N hN ↦ hs hN ▸ hC) hK.height_mem
    (fun N hN ↦ hs hN ▸ fun _ h ↦ h) hp (fun N hN ↦ hs hN ▸ hpK)
    (room_of_mem hK hH hp hpK hK.height_mem fun _ h ↦ h).2 (tfins_subset (empty_mem_tfins (Q := Q)))
    (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  exact ⟨_, le_iff.mpr ⟨hq, hp, hqp⟩, hm K (ZFSet.mem_singleton.mpr rfl)⟩

/-- A master is below an element of each dense set of the submodel. -/
theorem IsMaster.exists_le (hm : IsMaster (conds V Q) Q.P Q.le K q) (hq : q ∈ conds V Q)
    (hK : Model V θ K) (hH : Has V Q K) (hD : D ∈ K) (hDs : D ⊆ conds V Q)
    (hd : (targetPoset V Q).IsDense D) : ∃ d ∈ D, d ∈ K ∧ (targetPoset V Q).Le q d := by
  obtain ⟨-, -, -, e, he, heK, r, w, rfl, hqr, -⟩ := hm (ZFSet.prod D Q.P)
    (model_prod_mem hK hD hH.carrier) ⟨fun e he ↦ by
      obtain ⟨r, hr, w, hw, rfl⟩ := ZFSet.mem_prod.mp he
      exact ⟨r, w, rfl, hDs hr, hw⟩, fun r hr w hw ↦ by
        obtain ⟨d, hd, hdr⟩ := hd r hr
        exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hd, hw⟩, d, w, rfl, (le_iff.mp hdr).2.2,
          Q.le_refl w hw⟩⟩ Q.one Q.one_mem_P
  have hr := (ZFSet.pair_mem_prod.mp he).1
  exact ⟨r, hr, (hK.unpair heK).1, le_iff.mpr ⟨hq, hDs hr, hqr⟩⟩

/-- A master is a generic condition for the submodel. -/
theorem IsMaster.isNGenericIn (hm : IsMaster (conds V Q) Q.P Q.le K q) (hq : q ∈ conds V Q)
    (hK : Model V θ K) (hH : Has V Q K) : IsNGenericIn V (targetPoset V Q) K q := by
  refine ⟨hq, fun D hD hDs hd r hr ↦ ?_⟩
  obtain ⟨d, hdD, hdK, hqd⟩ := hm.exists_le hq hK hH hD hDs hd
  exact ⟨d, ZFSet.mem_inter.mpr ⟨hdD, hdK⟩, r, hr.mem_left, .refl hr.mem_left, hr.trans hqd⟩

/-- The condition `t` bounds the set with the decisions `E`: whenever an extension of `t` puts `z`
into the set, it also puts an element of `X` compatible with `z` into it. -/
def Bounds (C P L E t X : ZFSet.{u}) : Prop :=
  ∀ p ∈ C, CondLe p t → ∀ z ∈ P, ZFSet.pair p z ∈ E → ∃ y ∈ X, ZFSet.pair p y ∈ E ∧
    ∃ v ∈ P, ZFSet.pair v z ∈ L ∧ ZFSet.pair v y ∈ L

/-- The relation `Bounds` is bounded. -/
theorem pureDelta0_bounds (C P L E t X : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Bounds (ρ C) (ρ P) (ρ L) (ρ E) (ρ t) (ρ X)) :=
  (PureDelta0.ball C ((pureDelta0_condLe 0 (t + 1)).imp (.ball (P + 1)
    ((PureDelta0.pair_mem 1 0 (E + 2)).imp (.bex (X + 2) ((PureDelta0.pair_mem 2 0 (E + 3)).and
      (.bex (P + 3) ((PureDelta0.pair_mem 0 2 (L + 4)).and
        (PureDelta0.pair_mem 0 1 (L + 4)))))))))).of_iff fun _ ↦ Iff.rfl

/-- A master bounds the sets which are given by decisions in the submodel. -/
theorem IsMaster.bounds {E : ZFSet.{u}} (hm : IsMaster (conds V Q) Q.P Q.le K q)
    (hK : Model V θ K) (hH : Has V Q K) (hC : conds V Q ∈ K) (hE : E ∈ K)
    (hmono : ∀ p q z, (targetPoset V Q).Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E) :
    Bounds (conds V Q) Q.P Q.le E q (Q.P ∩ K) := by
  intro p hp hpq z hz hpz
  let R (d w : ZFSet.{u}) := ∃ y ∈ Q.P, ZFSet.pair d y ∈ E ∧ ZFSet.pair w y ∈ Q.le
  let D := ZFSet.sep (fun e ↦ ∃ d w, e = ZFSet.pair d w ∧ (R d w ∨ ∀ d' ∈ conds V Q, CondLe d' d →
    ∀ w' ∈ Q.P, ZFSet.pair w' w ∈ Q.le → ¬ R d' w')) (ZFSet.prod (conds V Q) Q.P)
  have hD : D ∈ K := hK.sep (model_prod_mem hK hC hH.carrier) (R := fun ρ ↦ ∃ d w,
      ρ 0 = ZFSet.pair d w ∧ ((∃ y ∈ ρ 1, ZFSet.pair d y ∈ ρ 2 ∧ ZFSet.pair w y ∈ ρ 3) ∨
        ∀ d' ∈ ρ 4, CondLe d' d → ∀ w' ∈ ρ 1, ZFSet.pair w' w ∈ ρ 3 →
          ¬ ∃ y ∈ ρ 1, ZFSet.pair d' y ∈ ρ 2 ∧ ZFSet.pair w' y ∈ ρ 3))
    (.bex_pair 0 ((PureDelta0.bex 3 ((PureDelta0.pair_mem 2 0 5).and
      (PureDelta0.pair_mem 1 0 6))).or (.ball 6 ((pureDelta0_condLe 0 2).imp (.ball 4
        ((PureDelta0.pair_mem 0 2 7).imp (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          (PureDelta0.pair_mem 1 0 8))).not))))))
    [Q.P, E, Q.le, conds V Q] (by simp [hH.carrier, hE, hH.le, hC]) fun _ _ ↦ Iff.rfl
  have hDm {d w} : ZFSet.pair d w ∈ D ↔ (d ∈ conds V Q ∧ w ∈ Q.P) ∧ (R d w ∨
      ∀ d' ∈ conds V Q, CondLe d' d → ∀ w' ∈ Q.P, ZFSet.pair w' w ∈ Q.le → ¬ R d' w') := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨d, w, rfl, h⟩⟩
    rintro ⟨_, _, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  obtain ⟨v, hv, hvz, e, he, heK, d, w, rfl, hpd, hvw⟩ := (hm.mono hpq) D hD ⟨fun e he ↦ by
      obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset he)
      exact ⟨d, w, rfl, hd, hw⟩, fun d hd w hw ↦ by
        by_cases hex : ∃ d' ∈ conds V Q, CondLe d' d ∧ ∃ w' ∈ Q.P, ZFSet.pair w' w ∈ Q.le ∧ R d' w'
        · obtain ⟨d', hd', hdd, w', hw', hww, h⟩ := hex
          exact ⟨_, hDm.mpr ⟨⟨hd', hw'⟩, .inl h⟩, d', w', rfl, hdd, hww⟩
        · push Not at hex
          exact ⟨_, hDm.mpr ⟨⟨hd, hw⟩, .inr hex⟩, d, w, rfl, condLe_refl hd, Q.le_refl w hw⟩⟩ z hz
  obtain ⟨⟨hd, hw⟩, h⟩ := hDm.mp he
  have hR := h.resolve_right fun h ↦ h p hp hpd v hv hvw ⟨z, hz, hpz, hvz⟩
  obtain ⟨hdK, hwK⟩ := hK.unpair heK
  obtain ⟨y, hyK, hy, hdy, hwy⟩ := hK.witness hH.carrier (P := fun y ↦ ZFSet.pair d y ∈ E ∧
      ZFSet.pair w y ∈ Q.le) ((PureDelta0.pair_mem 1 0 2).and (PureDelta0.pair_mem 3 0 4))
    [d, E, w, Q.le] (by simp [hdK, hE, hwK, hH.le]) (fun _ _ ↦ Iff.rfl) hR
  exact ⟨y, ZFSet.mem_inter.mpr ⟨hy, hyK⟩, hmono d p y (le_iff.mpr ⟨hp, hd, hpd⟩) hdy, v, hv, hvz,
    Q.le_trans hvw hwy⟩

end Master

/-! ### The generic extension -/

section Generic

variable (M : CTM.{u}) {Q : ForcingPoset M.carrier} {S T : ZFSet.{u}}

/-- Countable submodels containing given parameters have master conditions. -/
theorem hasMasters_targetPoset (hQ : HasCCC M.carrier Q) (hQt : Thin M.carrier Q) :
    HasMasters (targetPoset M.carrier Q) := by
  intro q hq l hl
  obtain ⟨θ, K, hK, hH, hKl⟩ := exists_model_has Q (conds M.carrier Q :: q :: l) (by
    simpa [conds_mem, trans conds_mem hq] using hl)
  simp only [List.mem_cons, forall_eq_or_imp] at hKl
  obtain ⟨hCK, hqK, hKl⟩ := hKl
  obtain ⟨r, hrq, hm⟩ := exists_master hQ hQt hK hH hCK hq hqK
  refine ⟨θ, K, hK, hKl, r, hrq, fun D hD hDs hd ↦ ?_⟩
  obtain ⟨d, hdD, -, hrd⟩ := hm.exists_le hrq.mem_left hK hH hD hDs hd
  exact ⟨d, hdD, hrd⟩

/-- **No new sequences.** The poset of targets adds no countable subsets of sets of the ground
model. -/
theorem noNew_targetPoset (hQ : HasCCC M.carrier Q) (hQt : Thin M.carrier Q) :
    NoNew (targetPoset M.carrier Q) := (hasMasters_targetPoset M hQ hQt).noNew

variable {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- Posets with master conditions preserve `ω₁`. -/
theorem HasMasters.aleph1In_eq (h : HasMasters P) (hG : IsGeneric P G) :
    aleph1In (M.extend P hG).carrier = aleph1In M.carrier := by
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  refine (eq_cardSuccIn_of_char omega_mem isOrdinal_aleph1In (fun hi ↦ ?_) fun α hα ↦ ?_).symm
  · obtain ⟨f, hf, hfs⟩ := hasSurjectionIn_of_hasInjectionIn (hs h1) omega_mem
      omega_mem_aleph1In hi
    exact not_isCountableIn_aleph1In (hasInjectionIn_of_hasSurjectionIn h1 omega_mem
      ⟨f, h.sequence_mem hG h1 hf hfs.1, hfs⟩)
  · obtain ⟨f, hf, hfi⟩ := isCountableIn_of_mem_aleph1In hα
    exact ⟨f, hs hf, hfi⟩

/-- Posets with master conditions add no countable subsets of sets of the ground model, and the
old sets which become countable were countable. -/
theorem HasMasters.countable_mem (h : HasMasters P) (hG : IsGeneric P G) {A x : ZFSet.{u}}
    (hA : A ∈ M.carrier) (hx : x ∈ (M.extend P hG).carrier) (hxA : x ⊆ A)
    (hc : IsCountableIn (M.extend P hG).carrier x) :
    x ∈ M.carrier ∧ IsCountableIn M.carrier x := by
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have hxM := h.noNew G hG A hA x hx hxA hc
  refine ⟨hxM, ?_⟩
  by_contra hu
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hxM hu
  refine not_isCountableIn_aleph1In (M := (M.extend P hG).carrier) ?_
  rw [HasMasters.aleph1In_eq M h hG]
  exact isCountableIn_of_hasInjectionIn (hs aleph1In_mem) hx ⟨f, hs hf, hfi⟩ hc

/-- **Coherent families are preserved** by posets with master conditions. -/
theorem IsCoherentFamily.lift (h : IsCoherentFamily M.carrier S T) (hS : S ∈ M.carrier)
    (hP : HasMasters P) (hG : IsGeneric P G) :
    IsCoherentFamily (M.extend P hG).carrier S T := by
  refine ⟨h.isFunction, h.dom_subset, fun t ht ↦ ?_, h.union, fun t ht C hC hCS hCc ↦ ?_,
    h.coherent⟩
  · obtain ⟨f, hf, hfi⟩ := h.countable t ht
    exact ⟨f, subset_genericExtension _ hG.one_mem hf, hfi⟩
  · obtain ⟨hCM, hc⟩ := HasMasters.countable_mem M hP hG hS hC hCS hCc
    exact h.cover t ht C hCM hCS hc

variable (hQ : HasCCC M.carrier Q) (hQt : Thin M.carrier Q)
  (hG : IsGeneric (targetPoset M.carrier Q) G)

include hQ hQt

/-- The poset of targets preserves `ω₁`. -/
theorem aleph1In_extend_eq :
    aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
  HasMasters.aleph1In_eq M (hasMasters_targetPoset M hQ hQt) hG

/-- **The chain condition is preserved.** The poset `Q` is ccc in the extension by its poset of
targets. -/
theorem hasCCC_lift : HasCCC (M.extend _ hG).carrier
    (Q.lift (subset_genericExtension (targetPoset M.carrier Q) hG.one_mem)) := by
  intro A hA hanti
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨E, hE, hmono, hEA⟩ := exists_decisions M _ hG hA Q.P_mem
  let R (t : ZFSet.{u}) := ∃ X ∈ ctbl M.carrier Q.P,
    Bounds (conds M.carrier Q) Q.P Q.le E t X
  have hR : Definable1 M.carrier R := ((PureDelta0.bex 1
    (pureDelta0_bounds 3 4 5 6 1 0)).toDefinable1 (M := M.carrier)
      [ctbl M.carrier Q.P, conds M.carrier Q, Q.P, Q.le, E] (by
      simp [ctbl_mem Q.P_mem, conds_mem, Q.P_mem, Q.le_mem, hE])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨t, htG, ⟨X, hX, hb⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem hR fun q hq _ ↦ by
    obtain ⟨θ, K, hK, hH, hl⟩ := exists_model_has Q [conds M.carrier Q, q, E] (by
      simp [conds_mem, trans conds_mem hq, hE])
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
    obtain ⟨hCK, hqK, hEK⟩ := hl
    obtain ⟨r, hrq, hm⟩ := exists_master hQ hQt hK hH hCK hq hqK
    have hX := inter_mem Q.P_mem hK.elem.1
    exact ⟨r, hrq.mem_left, hrq, Q.P ∩ K, (mem_ctbl Q.P_mem).mpr ⟨hX,
      fun _ h ↦ (ZFSet.mem_inter.mp h).1, isCountableIn_of_subset hX hK.elem.1
        (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hK.elem.2.1⟩, hm.bounds hK hH hCK hEK hmono⟩
  obtain ⟨hXM, hXP, f, hf, hfi⟩ := (mem_ctbl Q.P_mem).mp hX
  refine isCountableIn_of_subset hA (hs hXM) (fun z hz ↦ ?_) ⟨f, hs hf, hfi⟩
  have hzP : z ∈ Q.P := hanti.1 hz
  obtain ⟨p, hpG, hpz⟩ := (hEA z hzP).mp hz
  obtain ⟨r, hrG, hrt, hrp⟩ := hG.directed htG hpG
  obtain ⟨y, hyX, hry, v, hv, hvz, hvy⟩ := hb r hrt.mem_left (le_iff.mp hrt).2.2 z hzP
    (hmono p r z hrp hpz)
  have hyA := (hEA y (hXP hyX)).mpr ⟨r, hrG, hry⟩
  by_cases he : z = y
  · exact he ▸ hyX
  · exact (hanti.2 z hz y hyA he ⟨v, hv, hvz, hvy⟩).elim

/-- Patterns remain thin and ccc in the extension by their poset of targets. -/
theorem thin_lift (hS : S ∈ M.carrier) (hT : IsCoherentFamily M.carrier S Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ q ⊆ p) : Thin (M.extend _ hG).carrier
      (Q.lift (subset_genericExtension (targetPoset M.carrier Q) hG.one_mem)) :=
  thin_of_patterns (hasCCC_lift M hQ hQt hG) (subset_genericExtension _ hG.one_mem hS)
    (IsCoherentFamily.lift M hT hS (hasMasters_targetPoset M hQ hQt) hG) hle

omit hQt in
/-- **Generic antichains.** Every target has, in the extension, an
antichain with nodes of arbitrarily large countable height. -/
theorem exists_antichain (hTt : T ∈ targets M.carrier Q) :
    ∃ A ∈ (M.extend _ hG).carrier, A ⊆ T ∧ (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ s ⊆ t) ∧
      ∀ β ∈ aleph1In M.carrier, ∃ x ∈ A, β ⊆ dom x := by
  have hTM := (mem_trees.mp (target_tree hTt)).1
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  let g := genericSet (targetPoset M.carrier Q) G
  have hg : g ∈ (M.extend _ hG).carrier := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ g ↔ p ∈ G := mem_genericSet hG.subset
  let A := ZFSet.sep (fun x ↦ ∃ p ∈ g, ∃ a F, p = ZFSet.pair a F ∧ ∃ c ∈ a,
    c = ZFSet.pair T x) T
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ p ∈ ρ 1, ∃ a F, p = ZFSet.pair a F ∧
      ∃ c ∈ a, c = ZFSet.pair (ρ 2) (ρ 0)) :=
    .bex 1 (.bex_pair 0 (.bex 1 (PureDelta0.isPair 6 4 0)))
  have hA {x : ZFSet.{u}} : x ∈ A ↔ x ∈ T ∧ ∃ a F, ZFSet.pair a F ∈ G ∧ ZFSet.pair T x ∈ a := by
    rw [ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
    · rintro ⟨_, hp, a, F, rfl, _, hc, rfl⟩
      exact ⟨a, F, hgm.mp hp, hc⟩
    · rintro ⟨a, F, hp, hc⟩
      exact ⟨_, hgm.mpr hp, a, F, rfl, _, hc, rfl⟩
  refine ⟨A, sep_mem_of_definable ((hR.toDefinable1 (M := (M.extend _ hG).carrier) [g, T]
    (by simp [hg, hs hTM])).of_iff fun _ _ ↦ Iff.rfl) (hs hTM), ZFSet.sep_subset,
    fun s hsA t htA hne hst ↦ ?_, fun β hβ ↦ ?_⟩
  · obtain ⟨-, a, F, hp, ha⟩ := hA.mp hsA
    obtain ⟨-, b, H, hq, hb⟩ := hA.mp htA
    obtain ⟨r, -, hrp, hrq⟩ := hG.directed hp hq
    obtain ⟨hr, -, hrp⟩ := le_iff.mp hrp
    obtain ⟨c, K, rfl⟩ := exists_of_mem_conds hr
    have he := (pair_mem_conds.mp hr).2.2.1 _ ((condLe_pair.mp hrp).1 ha) _
      ((condLe_pair.mp (le_iff.mp hrq).2.2).1 hb) (nodeLe_pair.mpr ⟨rfl, hst⟩)
    exact hne (ZFSet.pair_inj.mp he).2
  · let U (q : ZFSet.{u}) := ∃ a F, q = ZFSet.pair a F ∧ ∃ c ∈ a, ∃ S x, c = ZFSet.pair S x ∧
      S = T ∧ ∀ y ∈ β, y ∈ dom x
    have hU : Definable1 M.carrier U := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ a F, ρ 0 = ZFSet.pair a F ∧ ∃ c ∈ a,
          ∃ S x, c = ZFSet.pair S x ∧ S = ρ 1 ∧ ∀ y ∈ ρ 2, y ∈ dom x) :=
        .bex_pair 0 (.bex 1 (.bex_pair 0 ((PureDelta0.eq 1 6).and (.ball 7
          (PureDelta0.mem_dom 0 1)))))
      exact (h.toDefinable1 (M := M.carrier) [T, β] (by
        simp [hTM, trans aleph1In_mem hβ])).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨q, hqG, ⟨a, F, rfl, c, hc, S, x, rfl, rfl, hx⟩, -⟩ :=
      hG.meets_definable_denseBelow hG.one_mem hU fun q hq _ ↦ by
        obtain ⟨r, hrq, a, F, x, rfl, hx, hβx⟩ := exists_node hQ hq hTt hβ
        exact ⟨_, hrq.mem_left, hrq, a, F, rfl, _, hx, T, x, rfl, rfl, hβx⟩
    have hn := (pair_mem_conds.mp (hG.subset hqG)).1.2.1 hc
    exact ⟨x, hA.mpr ⟨(pair_mem_tnodes.mp hn).2, a, F, hqG, hc⟩, hx⟩

omit hQt in
/-- **Targets are destroyed.** No target is a Souslin tree in a model containing the extension with
the same `ω₁` as the ground model. -/
theorem not_isBinarySouslinTreeIn {N : Set ZFSet.{u}} [TransitiveModel N]
    (hN : (M.extend _ hG).carrier ⊆ N) (h1 : aleph1In N = aleph1In M.carrier)
    (hT : T ∈ targets M.carrier Q) : ¬ IsBinarySouslinTreeIn N T := fun hTN ↦ by
  obtain ⟨A, hA, hAT, hanti, hunb⟩ := exists_antichain M hQ hG hT
  obtain ⟨α, hα, hb⟩ := exists_countable_bound (hN hA) (hTN.2.2.2.2.2 A (hN hA) hAT hanti)
    (R := fun a α ↦ dom a = α)
    ((pureDelta0_dom_eq 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    fun a ha ↦ ⟨_, hTN.isOrdinal_dom (hAT ha), rfl⟩
  obtain ⟨x, hx, hαx⟩ := hunb α (h1 ▸ hα)
  obtain ⟨_, hγ, rfl⟩ := hb x hx
  exact ZFSet.mem_irrefl _ (hαx hγ)

end Generic

end TopologyByExample.Forcing.EightModels.Mixed
