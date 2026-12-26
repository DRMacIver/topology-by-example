/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingTrees.Catching
public import TopologyByExample.Forcing.SplittingTrees.Poset
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.PPoint.LimitPairs
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Fusion of splitting trees in a model

Countably many requirements which are dense in a countable elementary submodel are met below one
splitting tree, each of them by finitely many conditions of the submodel. The numbers of these
conditions are not bounded in advance. Hence forcing with splitting trees is proper, satisfies the
isomorphism condition and gives bounding extensions.

* `FinitelyMeeting`: the property of the poset.
* `FinitelyMeeting.meeting`, `FinitelyMeeting.reflecting`: consequences.
* `split_finitelyMeeting`: forcing with splitting trees has the property.
* `isProperIn_split`, `isPicIn_split`, `givesBounding_split`: consequences.
* `splitSpec`: the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.SplittingTrees

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.ProperIteration
open Forcing.PPointLimit Forcing.PartitionForcing Forcing.PartitionForcing.Different
open TrivialGluing (Meeting)

/-- Countably many requirements, each dense in a countable elementary submodel `N`, are met below
some condition by finite subsets of `N`. -/
@[expose] def FinitelyMeeting (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ θ N, Model V θ N → Q.P ∈ N → Q.le ∈ N → ∀ D ∈ V,
    (∀ n a, ZFSet.pair n a ∈ D → a ∈ N ∧ a ∈ Q.P) →
    (∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ N, r ∈ Q.P → ∃ a, ZFSet.pair n a ∈ D ∧ Q.Le a r) →
    ∀ p ∈ N, p ∈ Q.P → ∃ q, Q.Le q p ∧ ∃ A ∈ V, A ⊆ D ∧ ∀ n : ℕ,
      {a | ZFSet.pair (zfNat n) a ∈ A}.Finite ∧
      ∀ r, Q.Le r q → ∃ a, ZFSet.pair (zfNat n) a ∈ A ∧ Q.Compat r a

section Consequences

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- Countably many dense sets of a countable elementary submodel are predense below some
condition. -/
theorem FinitelyMeeting.meeting (hQ : FinitelyMeeting V Q) : Meeting V Q :=
    fun θ N hm hP hl D hD hDN hd p hpN hp ↦ by
  obtain ⟨q, hq, A, -, hA, h⟩ := hQ θ N hm hP hl D hD hDN hd p hpN hp
  refine ⟨q, hq, fun n r hr ↦ ?_⟩
  obtain ⟨a, ha, h1⟩ := (h n).2 r hr
  exact ⟨a, hA ha, h1⟩

/-- The posets are reflecting. -/
theorem FinitelyMeeting.reflecting (hQ : FinitelyMeeting V Q) : Reflecting V Q := by
  intro θ N hm hP hL D hD hDN hDP _ hdense p hpN hp
  have hNV := hm.elem.1
  let D' := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ a ∈ N, z = ZFSet.pair n a) D
  have hDi {n a} (h : ZFSet.pair n a ∈ D') : a ∈ N := by
    obtain ⟨-, m, -, b, hb, he⟩ := ZFSet.mem_sep.mp h
    exact (ZFSet.pair_inj.mp he).2 ▸ hb
  obtain ⟨q, hqp, A, hA, hAD, h⟩ := hQ θ N hm hP hL D' (sep_mem_of_definable (by zfdef) hD)
    (fun n a h ↦ ⟨hDi h, hDP n a (ZFSet.mem_sep.mp h).1⟩) (fun n hn r hrN hr ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨a, ha, haN, har⟩ := elemSubmodel_dense_witness hm.mem hm.regular hm.elem.2.2 Q hP hL
        (hDN n) (fun r hr ↦ by
          obtain ⟨a, ha, h⟩ := hdense n r hr
          exact ⟨a, mem_sec.mpr ha, h⟩) hr hrN
      exact ⟨a, ZFSet.mem_sep.mpr ⟨mem_sec.mp ha, _, hn, a, haN, rfl⟩, har⟩) p hpN hp
  exact ⟨q, hqp, A, hA, fun _ h ↦ (ZFSet.mem_sep.mp (hAD h)).1, fun n a h ↦ hDi (hAD h), h⟩

end Consequences

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V)
  {θ N : ZFSet.{u}}

/-- The splitting trees in a countable elementary submodel form a family closed under the operations
used in a fusion. -/
theorem family_of_model (hm : Model V θ N) (hPN : (split hV).P ∈ N) :
    Family {T | co T ∈ N ∧ IsSplitting T} := by
  have hne : ∃ a, a ∈ N := ⟨_, hPN⟩
  have hωN := elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 hne
  have hsN := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 hne
  have hsep {P : ZFSet.{u} → Prop} {S : Set (List Bool)} (hP : ZFSet.sep P ZFSet.omega ∈ N)
      (h : ∀ t : List Bool, P (en t) ↔ t ∉ S) : co S ∈ N := by
    have : co.{u} S = ZFSet.sep P ZFSet.omega := by
      refine ZFSet.ext fun t ↦ ?_
      rw [ZFSet.mem_sep]
      by_cases ht : t ∈ ZFSet.omega
      · obtain ⟨t, rfl⟩ : ∃ s : List Bool, en s = t := ⟨_, en_de ht⟩
        rw [en_mem_co, h, and_iff_right ht]
      · exact iff_of_false (fun h ↦ ht (co_subset h)) fun h ↦ ht h.1
    exact this ▸ hP
  refine ⟨fun T hT ↦ hT.2, fun T ⟨hT, hTs⟩ w hw ↦ ⟨?_, hTs.cone hw⟩,
    fun T ⟨hT, hTs⟩ w hw S ⟨hS, hSs⟩ hST ↦ ⟨?_, hTs.replace hSs hST⟩⟩
  · refine hsep (P := fun t ↦ t ∈ co T ∨ (¬ (∀ d ∈ (split hV).P, t ∈ d → en w ∈ d) ∧
        ¬ ∀ d ∈ (split hV).P, en w ∈ d → t ∈ d))
      (elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hωN
        ((PureDelta0.mem 0 1).or ((PureDelta0.ball 3 ((PureDelta0.mem 1 0).imp (.mem 3 0))).not.and
          (PureDelta0.ball 3 ((PureDelta0.mem 3 0).imp (.mem 1 0))).not))
        [co T, en w, (split hV).P] ?_ fun _ _ ↦ Iff.rfl) fun t ↦ ?_
    · simp [hT, hPN, hsN (en_mem_omega w)]
    · rw [← prefix_iff hV, ← prefix_iff hV, en_mem_co]
      simp only [cone, mem_ofPred_eq]
      tauto
  · refine hsep (P := fun t ↦ (t ∈ co T ∨ ∀ d ∈ (split hV).P, en w ∈ d → t ∈ d) ∧ t ∈ co S)
      (elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hωN
        (((PureDelta0.mem 0 1).or (PureDelta0.ball 3 ((PureDelta0.mem 3 0).imp (.mem 1 0)))).and
          (.mem 0 4)) [co T, en w, (split hV).P, co S] ?_ fun _ _ ↦ Iff.rfl) fun t ↦ ?_
    · simp [hT, hS, hPN, hsN (en_mem_omega w)]
    · rw [← prefix_iff hV, en_mem_co, en_mem_co]
      simp only [replace, mem_union, mem_ofPred_eq]
      tauto

/-- Externally finite subsets of a set in the model are finite in the model. -/
private theorem exists_finite {E : ZFSet.{u}} (hE : E ∈ V) {F : Set ZFSet.{u}} (hF : F.Finite)
    (h : ∀ a ∈ F, a ∈ E) : ∃ B ∈ b3FinSubsetsIn V E, ∀ a, a ∈ B ↔ a ∈ F := by
  induction F, hF using Set.Finite.induction_on with
  | empty => exact ⟨∅, (mem_b3FinSubsetsIn hE).mpr
      ⟨empty_mem V, ZFSet.empty_subset _, isFiniteIn_empty⟩, fun a ↦ by simp⟩
  | @insert a F _ _ ih =>
    obtain ⟨B, hB, hBF⟩ := ih fun b hb ↦ h b (.inr hb)
    obtain ⟨h1, h2, h3⟩ := (mem_b3FinSubsetsIn hE).mp hB
    have haE := h a (.inl rfl)
    refine ⟨insert a B, (mem_b3FinSubsetsIn hE).mpr ⟨insert_mem (trans hE haE) h1, fun z hz ↦ ?_,
      isFiniteIn_insert (trans hE haE) h1 h3⟩, fun b ↦ by
        rw [ZFSet.mem_insert_iff, hBF, Set.mem_insert_iff]⟩
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    exacts [haE, h2 hz]

/-- The step of the fusion with the number `n`: the tree gets smaller, but keeps its nodes up to the
level `n` and the bounds for them, and the requirement `n` is met by the finite set `F`. -/
private def Next (P D n c c' F : ZFSet.{u}) : Prop :=
  c ⊆ c' ∧ (∀ t ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair t k ∈ len → k ⊆ n →
    t ∈ c' → t ∈ c) ∧
  (∀ t ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair t k ∈ len → k ⊆ n →
    ∀ K ∈ ZFSet.omega.{u}, (∀ l ∈ ZFSet.omega.{u}, K ⊆ l → Srv c t l) →
      ∀ l ∈ ZFSet.omega.{u}, K ⊆ l → Srv c' t l) ∧
  (∀ a ∈ F, ZFSet.pair n a ∈ D) ∧
  ∀ r ∈ P, c' ⊆ r → ∃ a ∈ F, ∃ r' ∈ P, r ⊆ r' ∧ a ⊆ r'

private theorem definable_next {P D : ZFSet.{u}} (hP : P ∈ V) (hD : D ∈ V) :
    DefinablePred V (fun ρ ↦ Next P D (ρ 0) (ρ 1) (ρ 3) (ρ 4)) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 : pre.{u} ∈ V := pre_mem
  have h2 : ext.{u} ∈ V := ext_mem
  have h3 : len.{u} ∈ V := len_mem
  have hS : Definable3 V Srv := by unfold Srv; zfdef
  unfold Next
  zfdef [hS]

/-- The step in terms of trees. -/
private theorem next_iff {P D c c' F : ZFSet.{u}} {n : ℕ} (hc : c ⊆ ZFSet.omega) :
    Next P D (zfNat n) c c' F ↔ tree c' ⊆ tree c ∧
      (∀ t ∈ tree c, t.length ≤ n → t ∈ tree c') ∧
      (∀ s : List Bool, s.length ≤ n → ∀ K, (∀ k ≥ K, Serves (tree c) s k) →
        ∀ k ≥ K, Serves (tree c') s k) ∧
      (∀ a ∈ F, ZFSet.pair (zfNat n) a ∈ D) ∧
      ∀ r ∈ P, c' ⊆ r → ∃ a ∈ F, ∃ r' ∈ P, r ⊆ r' ∧ a ⊆ r' := by
  unfold Next
  refine and_congr (subset_iff hc) (and_congr ?_ (and_congr ?_ Iff.rfl))
  · constructor
    · intro h t ht hl ht'
      exact ht (h _ (en_mem_omega t) _ (zfNat_mem_omega _) (pair_mem_len.mpr rfl)
        (zfNat_subset_iff.mpr hl) ht')
    · refine fun h ↦ forall_omega.mpr fun t ↦ forall_mem_omega.mpr fun k hk hkn ht ↦ ?_
      by_contra htc
      exact h t htc ((pair_mem_len.mp hk).trans_le (zfNat_subset_iff.mp hkn)) ht
  · constructor
    · intro h s hs K hK k hk
      exact srv_iff.mp (h _ (en_mem_omega s) _ (zfNat_mem_omega _) (pair_mem_len.mpr rfl)
        (zfNat_subset_iff.mpr hs) _ (zfNat_mem_omega K) (forall_mem_omega.mpr fun l hl ↦
          srv_iff.mpr (hK l (zfNat_subset_iff.mp hl))) _ (zfNat_mem_omega k)
            (zfNat_subset_iff.mpr hk))
    · refine fun h ↦ forall_omega.mpr fun s ↦ forall_mem_omega.mpr fun m hm hmn ↦
        forall_mem_omega.mpr fun K hK ↦ forall_mem_omega.mpr fun k hk ↦ srv_iff.mpr ?_
      exact h s ((pair_mem_len.mp hm).trans_le (zfNat_subset_iff.mp hmn)) K
        (fun l hl ↦ srv_iff.mp (hK _ (zfNat_mem_omega l) (zfNat_subset_iff.mpr hl))) k
          (zfNat_subset_iff.mp hk)

/-- **Forcing with splitting trees meets countably many requirements by finite sets.** -/
theorem split_finitelyMeeting : FinitelyMeeting V (split hV) := by
  intro θ N hm hPN _ D hD hDN hdense p hpN hp
  let Q := split hV
  have hP : Q.P ∈ V := Q.P_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hNV := hm.elem.1
  have hfam := family_of_model hV hm hPN
  let E := N ∩ Q.P
  have hE : E ∈ V := inter_mem hNV hP
  have hEi {c} : c ∈ E ↔ c ∈ N ∧ IsCode c := by
    rw [ZFSet.mem_inter, mem_split]
    exact ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, trans hNV h.1, h.2⟩⟩
  let B := b3FinSubsetsIn V E
  have hB : B ∈ V := b3FinSubsetsIn_mem hE
  have h0 : (∅ : ZFSet.{u}) ∈ B := (mem_b3FinSubsetsIn hE).mpr
    ⟨empty_mem V, ZFSet.empty_subset _, isFiniteIn_empty⟩
  obtain ⟨e, he, hef, g, F, hg0, -, hgF, hstep⟩ := partial_sequence hE hB
    (hEi.mpr ⟨hpN, ((mem_split hV).mp hp).2⟩) h0
    (R := fun n c _ c' F ↦ Next Q.P D n c c' F) (definable_next hP hD)
  have hmem (n : ℕ) : g n ∈ E ∧ F n ∈ B := by
    have := apply_mem_codomain hef (zfNat_mem_omega n)
    rwa [hgF, ZFSet.pair_mem_prod] at this
  have hpe (n : ℕ) : ZFSet.pair (zfNat n) (ZFSet.pair (g n) (F n)) ∈ e := hgF n ▸
    pair_apply_mem (isFunction_of_isFunc hef) ((dom_eq_of_isFunc hef).symm ▸ zfNat_mem_omega n)
  have huniq {n : ℕ} {x y} (h : ZFSet.pair (zfNat n) (ZFSet.pair x y) ∈ e) : x = g n ∧ y = F n :=
    ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h (hpe n))
  have hcode (n : ℕ) : IsCode (g n) := (hEi.mp (hmem n).1).2
  -- the steps
  have hnext (n : ℕ) : Next Q.P D (zfNat n) (g n) (g (n + 1)) (F (n + 1)) := by
    refine hstep n ?_
    obtain ⟨q, ⟨hqN, hqs⟩, hq1, hq2, hq3, F', hF', hFf, hq4⟩ := hfam.exists_step
      (D := {S | ZFSet.pair (zfNat n) (co S) ∈ D}) (fun T ⟨hT, hTs⟩ ↦ by
        obtain ⟨a, ha, hle⟩ := hdense _ (zfNat_mem_omega n) (co T) hT
          ((mem_split hV).mpr ⟨hm.trans hT, isCode_co hTs⟩)
        obtain ⟨haP, -, hTa⟩ := (split_le hV).mp hle
        have hac := ((mem_split hV).mp haP).2
        have h1 := co_tree hac.1
        refine ⟨tree a, ⟨h1.symm ▸ (hDN _ _ ha).1, hac.2⟩, ?_, ?_⟩
        · change ZFSet.pair _ (co (tree a)) ∈ D
          rwa [h1]
        · simpa using (subset_iff co_subset).mp hTa)
      (p := tree (g n)) ⟨(co_tree (hcode n).1).symm ▸ (hEi.mp (hmem n).1).1, (hcode n).2⟩ n
    obtain ⟨B', hB', hBF⟩ := exists_finite hE (hFf.image co) (by
      rintro _ ⟨S, hS, rfl⟩
      exact hEi.mpr ⟨(hF' hS).2.1, isCode_co (hF' hS).2.2⟩)
    refine ⟨co q, hEi.mpr ⟨hqN, isCode_co hqs⟩, B', hB', (next_iff (hcode n).1).mpr ?_⟩
    rw [tree_co]
    refine ⟨hq1, hq2, hq3, fun a ha ↦ ?_, fun r hr hqr ↦ ?_⟩
    · obtain ⟨S, hS, rfl⟩ := (hBF a).mp ha
      exact (hF' hS).1
    · obtain ⟨hrV, hrc⟩ := (mem_split hV).mp hr
      have h1 : tree r ⊆ q := by simpa using (subset_iff co_subset).mp hqr
      obtain ⟨S, hS, w, hw, hwS⟩ := hq4 _ h1 hrc.2
      have hsub {d} (hd : d ⊆ ZFSet.omega) (h : cone (tree r) w ⊆ tree d) :
          d ⊆ co (cone (tree r) w) := (subset_iff hd).mpr (by rwa [tree_co])
      refine ⟨co S, (hBF _).mpr ⟨S, hS, rfl⟩, co (cone (tree r) w), (mem_split hV).mpr
        ⟨?_, isCode_co (hrc.2.cone hw)⟩, hsub hrc.1 fun _ h ↦ h.1,
          hsub co_subset (by rwa [tree_co])⟩
      have h2 : pre.{u} ∈ V := pre_mem
      have h3 : en.{u} w ∈ V := trans hω (en_mem_omega w)
      have h4 : co.{u} (cone (tree r) w) = ZFSet.sep (fun t ↦ t ∈ r ∨
          (ZFSet.pair t (en w) ∉ pre ∧ ZFSet.pair (en w) t ∉ pre)) ZFSet.omega := by
        refine ZFSet.ext fun t ↦ ?_
        rw [ZFSet.mem_sep]
        by_cases ht : t ∈ ZFSet.omega
        · obtain ⟨t, rfl⟩ : ∃ s : List Bool, en s = t := ⟨_, en_de ht⟩
          simp only [en_mem_co, cone, mem_ofPred_eq, mem_tree, pair_mem_pre, ht, true_and]
          tauto
        · exact iff_of_false (fun h ↦ ht (co_subset h)) fun h ↦ ht h.1
      rw [h4]
      exact sep_mem_of_definable (by zfdef) hω
  have hn (n : ℕ) := (next_iff (hcode n).1).mp (hnext n)
  -- the limit
  let q := ZFSet.sep (fun t ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ E, ∃ y ∈ B,
    ZFSet.pair n (ZFSet.pair x y) ∈ e ∧ t ∈ x) ZFSet.omega
  have hq : q ∈ V := sep_mem_of_definable (by zfdef) hω
  have hqi {t} : t ∈ q ↔ ∃ n, t ∈ g n := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨n, hn⟩ ↦ ⟨(hcode n).1 hn, zfNat n,
      zfNat_mem_omega n, _, (hmem n).1, _, (hmem n).2, hpe n, hn⟩⟩
    rintro ⟨-, n, hn, x, -, y, -, h, ht⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, (huniq h).1 ▸ ht⟩
  have hqt : tree q = ⋂ n, tree (g n) := by
    ext t
    simp only [mem_tree, hqi, not_exists, mem_iInter]
  have hqc : IsCode q := ⟨ZFSet.sep_subset, hqt ▸ IsSplitting.of_fusion (fun n ↦ (hcode n).2)
    (fun n ↦ (hn n).1) (fun n ↦ (hn n).2.1) fun n ↦ (hn n).2.2.1⟩
  have hqP : q ∈ Q.P := (mem_split hV).mpr ⟨hq, hqc⟩
  let A := ZFSet.pairSep (fun n a ↦ ∃ m ∈ ZFSet.omega.{u}, m = insert n n ∧ ∃ x ∈ E, ∃ y ∈ B,
    ZFSet.pair m (ZFSet.pair x y) ∈ e ∧ a ∈ y) ZFSet.omega E
  have hA : A ∈ V := pairSep_mem (by zfdef) hω hE
  have hAi {n : ℕ} {a} : ZFSet.pair (zfNat n) a ∈ A ↔ a ∈ F (n + 1) := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, _, -, rfl, x, -, y, -, h, ha⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (huniq (n := n + 1) h).2 ▸ ha
    · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, a,
        ((mem_b3FinSubsetsIn hE).mp (hmem (n + 1)).2).2.1 h, rfl, _, zfNat_mem_omega (n + 1), rfl,
          _, (hmem (n + 1)).1, _, (hmem (n + 1)).2, hpe (n + 1), h⟩
  refine ⟨q, (split_le hV).mpr ⟨hqP, hp, fun t ht ↦ hqi.mpr ⟨0, hg0 ▸ ht⟩⟩, A, hA, fun z hz ↦ ?_,
    fun n ↦ ⟨?_, fun r hr ↦ ?_⟩⟩
  · obtain ⟨n, hn', a, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn'
    exact (hn n).2.2.2.1 a (hAi.mp hz)
  · exact ((mem_b3FinSubsetsIn hE).mp (hmem (n + 1)).2).2.2.finite.subset fun a ha ↦ hAi.mp ha
  · obtain ⟨hrP, -, hqr⟩ := (split_le hV).mp hr
    obtain ⟨a, ha, r', hr', hrr, har⟩ := (hn n).2.2.2.2 r hrP fun t ht ↦ hqr (hqi.mpr ⟨_, ht⟩)
    have haP : a ∈ Q.P := (hDN _ _ ((hn n).2.2.2.1 a ha)).2
    exact ⟨a, hAi.mpr ha, r', hr', (split_le hV).mpr ⟨hr', hrP, hrr⟩,
      (split_le hV).mpr ⟨hr', haP, har⟩⟩

/-- Forcing with splitting trees is proper. -/
theorem isProperIn_split : IsProperIn V (split hV) := (split_finitelyMeeting hV).reflecting.isProper

/-- **The isomorphism condition** for forcing with splitting trees. -/
theorem isPicIn_split : IsPicIn V (split hV) := BoundedPoset.isPicIn_poset hV (isProperIn_split hV)

/-- Forcing with splitting trees gives bounding extensions. -/
theorem givesBounding_split {W : CTM.{u}} (h : M.carrier ⊆ W.carrier) :
    GivesBounding W (split h) := fun _ hH ↦ (split_finitelyMeeting h).reflecting.bounding hH

section Iteration

variable (M)

/-- The iteration of forcing with splitting trees. -/
@[expose] noncomputable def splitSpec : CSIterSpec M (aleph2In M.carrier) :=
  (splitBounded M).spec aleph2In_mem isOrdinal_aleph2In

variable {M}

/-- The iterand is forcing with splitting trees. -/
theorem supplies_split : Supplies (splitSpec M) fun N Q ↦
    ∃ h : M.carrier ⊆ N.carrier, Q = split h :=
  (splitBounded M).supplies_spec _ _

/-- The iterand satisfies the isomorphism condition. -/
theorem supplies_split_isPicIn : Supplies (splitSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_split.mono fun _ _ ⟨h, he⟩ ↦ he ▸ isPicIn_split h

/-- The iterand gives bounding extensions. -/
theorem supplies_split_givesBounding : Supplies (splitSpec M) GivesBounding :=
  supplies_split.mono fun _ _ ⟨h, he⟩ ↦ he ▸ givesBounding_split h

end Iteration

end TopologyByExample.SplittingTrees
