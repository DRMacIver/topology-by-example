/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.Transfer
public import TopologyByExample.Forcing.CoveredNodes.Transfer
public import TopologyByExample.Forcing.CoveredNodes.Definable
public import TopologyByExample.Forcing.RandomTreeIteration.Runs
public import TopologyByExample.Forcing.SouslinFree.Catch
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperTreeAxiom.Kept
import TopologyByExample.Forcing.ProperTreeAxiom.Names
import all TopologyByExample.Forcing.CompactLSpaces.Internal

/-!
# The class of extensions which keep the nodes of a compact L-space

Let `S` be a set of nodes in a countable transitive model `M`. We consider the generic extensions of
`M` with the same `ω₁` in which `S` has all properties of `IsGroundNodes` and old relations
which catch columns of pairs of integers still catch them. This class is given by a
first-order property. Hence the posets of `M` which have the property of centred families for the
class form a definable class of `M`. If a poset has the property and does not change `ω₁`, then the
nodes have finite covers in its extensions.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs SubOstaszewski Approximation ZFFormula
open TopologyByExample.Forcing.CompactLSpaces

local notation "Seqs" => finSeqs ZFSet.omega

/-- The ground relations on `ω₁ × (ω × ω)` which catch a whole column on every unbounded set. -/
@[expose] noncomputable def caughtRows (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep (fun r ↦ Catches (aleph1In V) r (starts V ∅) V)
    (powersetIn V (ZFSet.prod (aleph1In V) (ZFSet.prod ZFSet.omega ZFSet.omega)))

theorem caughtRows_mem {V : Set ZFSet.{u}} [TransitiveModel V] : caughtRows V ∈ V := by
  have hW := aleph1In_mem (M := V)
  have hE := starts_mem (N := V) ZFSet.omega_zero
  have hY := powersetIn_mem hW
  refine sep_mem_of_definable ?_ (powersetIn_mem (prod_mem hW (prod_mem omega_mem omega_mem)))
  refine DefinablePred.of_iff (P := fun ρ ↦ ∀ Y ∈ powersetIn V (aleph1In V),
    (∀ β ∈ aleph1In V, ∃ ξ ∈ Y, β ∈ ξ) → ∃ e ∈ starts V ∅, ∀ i ∈ e,
      ∃ ξ ∈ Y, ZFSet.pair ξ i ∈ ρ 0) (by zfdef) fun _ _ ↦ ?_
  exact ⟨fun h Y hY hs ↦ h Y ((mem_powersetIn hW).mpr ⟨hY, hs⟩),
    fun h Y hy ↦ h Y ((mem_powersetIn hW).mp hy).1 ((mem_powersetIn hW).mp hy).2⟩

/-- A generic extension of `M` keeping `ω₁`, the properties of the nodes, and the catching
relations used to read finite sets at each level. -/
@[expose] def NodeClass (M : CTM.{u}) (S : ZFSet.{u}) (N : CTM.{u}) : Prop :=
  ∃ (Q : ForcingPoset M.carrier) (H : Set ZFSet.{u}) (hH : IsGeneric Q H), N = M.extend Q hH ∧
    aleph1In N.carrier = aleph1In M.carrier ∧ IsGroundNodes N.carrier S ∧
      ∀ r ∈ caughtRows M.carrier, Catches (aleph1In M.carrier) r (starts M.carrier ∅) N.carrier

/-- The first-order form of the property. The set `K` contains the approximation systems. -/
private def Form (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ S A, ρ 1 = ZFSet.pair S A ∧ ∃ w ∈ T, w = ZFSet.omega ∧ IsLSpaceNodes T (ρ 0) w S ∧
    (∀ d ∈ ρ 0, ∀ n ∈ w, Tr S d n d → ∃ k ∈ w, ¬ Tr S d k d ∧ ∀ x ∈ d, Same S d n d k x) ∧
    ∃ K B, A = ZFSet.pair K B ∧
      (∀ p ∈ T, ∀ q ∈ T, ZFSet.pair p q ∈ K → ∃ J O, p = ZFSet.pair J O ∧
        ∃ L R, q = ZFSet.pair L R ∧ ∀ E ∈ T, E ⊆ O → ∃ β ∈ ρ 0, IsGood J L R E β) ∧
      ∃ H E, B = ZFSet.pair H E ∧ ∀ r ∈ H, Catches (ρ 0) r E T

private theorem form_def : PureFormula (Form.{u}) := by
  have h1 := PureDelta0.ball.{u} 3 (.ball 1 ((delta0_tr 4 1 0 1).imp (.bex 2
    ((delta0_tr 5 2 0 2).not.and (.ball 2 (same_def 6 3 2 3 1 0))))))
  have h2 := PureFormula.all.{u} (.all ((PureDelta0.pair_mem 1 0 3).toPureFormula.imp
    (.bex_pair 1 (.bex_pair 2 (.all ((PureDelta0.subset 0 3).toPureFormula.imp
      (.bex 12 (delta0_isGood 5 3 2 1 0).toPureFormula)))))))
  have h3 := PureFormula.bex_pair.{u} 0 (.ball 1 (.all
    ((PureDelta0.subset 0 9).toPureFormula.imp
      ((PureDelta0.ball 9 (.bex 1 (.mem 1 0))).toPureFormula.imp
        (PureDelta0.bex 2 (.ball 0 (.bex 2 (.pair_mem 0 1 4)))).toPureFormula))))
  exact .bex_pair 1 (.ex ((PureDelta0.isOmega 0).toPureFormula.and
    ((isLSpaceNodes_def 3 0 2).and (h1.toPureFormula.and (.bex_pair 1 (h2.and h3))))))

section Congr

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {S b : ZFSet.{u}}

private theorem objects_congr (h : aleph1In W = aleph1In V) : objects W S b = objects V S b := by
  unfold objects Apart
  rw [h, finSets_congr h]

private theorem lefts_congr (h : aleph1In W = aleph1In V) : lefts W S b = lefts V S b := by
  unfold lefts
  rw [objects_congr h, h, finSets_congr h]

private theorem rights_congr (h : aleph1In W = aleph1In V) : rights W S b = rights V S b := by
  unfold rights
  rw [objects_congr h, h, finSets_congr h]

end Congr

/-- The approximation systems belong to one set of the model. -/
private theorem exists_systems {V : Set ZFSet.{u}} [TransitiveModel V] {S : ZFSet.{u}} (hS : S ∈ V)
    (hc : ∀ d ∈ aleph1In V, ∀ e ∈ d, ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ∀ x ∈ aleph1In V,
      x ∈ e ∨ x = e → Same S d n e k x) :
    ∃ K ∈ V, ∀ z, z ∈ K ↔ ∃ b ∈ aleph1In V, z = ZFSet.pair (ZFSet.pair Seqs (objects V S b))
      (ZFSet.pair (lefts V S b) (rights V S b)) := by
  have hO := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hF := finSets_mem (N := V)
  have hs : (Seqs : ZFSet.{u}) ∈ V := finSeqs_mem_of_mem hω
  have hSd := definable_tr hS
  let A := ZFSet.prod (aleph1In V) (ZFSet.prod Seqs (finSets V))
  let C := ZFSet.prod (aleph1In V) Seqs
  have hA : A ∈ V := prod_mem hO (prod_mem hs hF)
  have hC : C ∈ V := prod_mem hO hs
  have hsub {b} : objects V S b ⊆ A := ZFSet.sep_subset
  have h1 : Definable2 V fun b o ↦ o ∈ objects V S b := by
    refine DefinablePred.of_iff (P := fun ρ ↦ ρ 1 ∈ A ∧ _) ?_ fun ρ _ ↦ ZFSet.mem_sep.symm
    unfold Apart Same
    zfdef [hSd]
  have hp {b z} : z ∈ ZFSet.prod (objects V S b) C ↔
      ∃ o ∈ A, o ∈ objects V S b ∧ ∃ q ∈ C, z = ZFSet.pair o q :=
    ZFSet.mem_prod.trans ⟨fun ⟨o, ho, h⟩ ↦ ⟨o, hsub ho, ho, h⟩, fun ⟨o, _, h⟩ ↦ ⟨o, h⟩⟩
  have h2 : Definable2 V fun b o ↦ o ∈ lefts V S b := by
    refine DefinablePred.of_iff (P := fun ρ ↦ (∃ o ∈ A, o ∈ objects V S (ρ 0) ∧ ∃ q ∈ C,
      ρ 1 = ZFSet.pair o q) ∧ _) ?_ fun ρ _ ↦ (and_congr_left' hp).symm.trans ZFSet.mem_sep.symm
    unfold SameDom Same
    zfdef [hSd, h1]
  have h3 : Definable2 V fun b o ↦ o ∈ rights V S b := by
    refine DefinablePred.of_iff (P := fun ρ ↦ (∃ o ∈ A, o ∈ objects V S (ρ 0) ∧ ∃ q ∈ C,
      ρ 1 = ZFSet.pair o q) ∧ _) ?_ fun ρ _ ↦ (and_congr_left' hp).symm.trans ZFSet.mem_sep.symm
    unfold SameDom Same
    zfdef [hSd, h1]
  have hm (b) (hb : b ∈ aleph1In V) : objects V S b ∈ V ∧ lefts V S b ∈ V ∧ rights V S b ∈ V :=
    have h := isApprox hS (trans hO hb) hc
    ⟨h.obj_mem, h.left_mem, h.right_mem⟩
  let T (b z : ZFSet.{u}) : Prop := ∃ o ∈ V, ∃ l ∈ V, ∃ r ∈ V,
    (∀ x ∈ V, x ∈ o ↔ x ∈ objects V S b) ∧ (∀ x ∈ V, x ∈ l ↔ x ∈ lefts V S b) ∧
    (∀ x ∈ V, x ∈ r ↔ x ∈ rights V S b) ∧
      z = ZFSet.pair (ZFSet.pair Seqs o) (ZFSet.pair l r)
  have hT (b) (hb : b ∈ aleph1In V) (z) : T b z ↔ z = ZFSet.pair (ZFSet.pair Seqs (objects V S b))
      (ZFSet.pair (lefts V S b) (rights V S b)) := by
    obtain ⟨m1, m2, m3⟩ := hm b hb
    have he {x y : ZFSet.{u}} (hx : x ∈ V) (hy : y ∈ V) (h : ∀ v ∈ V, v ∈ x ↔ v ∈ y) : x = y :=
      ZFSet.ext fun v ↦ ⟨fun hv ↦ (h v (trans hx hv)).mp hv, fun hv ↦ (h v (trans hy hv)).mpr hv⟩
    constructor
    · rintro ⟨o, ho, l, hl, r, hr, e1, e2, e3, rfl⟩
      rw [he ho m1 e1, he hl m2 e2, he hr m3 e3]
    · rintro rfl
      exact ⟨_, m1, _, m2, _, m3, fun _ _ ↦ Iff.rfl, fun _ _ ↦ Iff.rfl, fun _ _ ↦ Iff.rfl, rfl⟩
  obtain ⟨K, hK, h⟩ := replacement_of_definable (M := V) (P := T) (by unfold T; zfdef [h1, h2, h3])
    hO fun b hb ↦ by
      obtain ⟨m1, m2, m3⟩ := hm b hb
      exact ⟨_, ⟨pair_mem (pair_mem hs m1) (pair_mem m2 m3), (hT b hb _).mpr rfl⟩,
        fun z ⟨_, hz⟩ ↦ (hT b hb z).mp hz⟩
  refine ⟨K, hK, fun z ↦ (h z).trans ⟨fun ⟨_, b, hb, hz⟩ ↦ ⟨b, hb, (hT b hb z).mp hz⟩, ?_⟩⟩
  rintro ⟨b, hb, rfl⟩
  obtain ⟨m1, m2, m3⟩ := hm b hb
  exact ⟨pair_mem (pair_mem hs m1) (pair_mem m2 m3), b, hb, (hT b hb _).mpr rfl⟩

private theorem mem_of_pair {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (h : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V := by
  have h' : ({a, b} : ZFSet.{u}) ∈ V := trans h (ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨trans h' (ZFSet.mem_pair.mpr (.inl rfl)), trans h' (ZFSet.mem_pair.mpr (.inr rfl))⟩

/-- The class is given by a first-order property. -/
theorem exists_groundClass {M : CTM.{u}} {S : ZFSet.{u}} (hS : IsGroundNodes M.carrier S) :
    ∃ Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Ψ ∧ ∃ c ∈ M.carrier,
      ∀ N, GroundClass M Ψ c N ↔ NodeClass M S N := by
  obtain ⟨K, hK, hKm⟩ := exists_systems hS.mem hS.nodes.coherent
  have hB := pair_mem (caughtRows_mem (V := M.carrier)) (starts_mem ZFSet.omega_zero)
  refine ⟨Form, form_def, _, pair_mem hS.mem (pair_mem hK hB), fun N ↦ ?_⟩
  refine exists_congr fun Q ↦ exists_congr fun H ↦ exists_congr fun hH ↦
    and_congr_right fun hN ↦ and_congr_right fun h1 ↦ ?_
  have hs : M.carrier ⊆ N.carrier := hN ▸ subset_genericExtension Q hH.one_mem
  constructor
  · rintro ⟨S', A, he, _, -, rfl, h2, h3, K', B, he', h4, H', E', he'', h5⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair S
      (ZFSet.pair K (ZFSet.pair (caughtRows M.carrier) (starts M.carrier ∅))) = _ from he)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he''
    refine ⟨⟨hs hS.mem, h1 ▸ h2, fun d hd ↦ h3 d (h1 ▸ hd), fun b hb E hE hEO ↦ ?_⟩, h5⟩
    rw [h1] at hb
    have hz := (hKm _).mpr ⟨b, hb, rfl⟩
    have hzN := trans (hs hK) hz
    obtain ⟨J, O, hp, L, R, hq, h⟩ := h4 _ (mem_of_pair hzN).1 _ (mem_of_pair hzN).2 hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
    rw [objects_congr h1] at hEO
    rw [lefts_congr h1, rights_congr h1, h1]
    exact h E hE hEO
  · rintro ⟨h, hc⟩
    refine ⟨S, _, rfl, _, omega_mem, rfl, h1 ▸ h.nodes, fun d hd ↦ h.twin d (h1.symm ▸ hd),
      K, _, rfl, (fun p _ q _ hpq ↦ ?_), _, _, rfl, hc⟩
    obtain ⟨b, hb, he⟩ := (hKm _).mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine ⟨_, _, rfl, _, _, rfl, fun E hE hEO ↦ ?_⟩
    have ht := h.tight b (h1.symm ▸ hb) E hE
    rw [objects_congr h1, lefts_congr h1, rights_congr h1, h1] at ht
    exact ht hEO

/-- **Definability.** The posets with the property of centred families in extensions which keep the
nodes form a definable class of the ground model. -/
theorem exists_definable_nodes {M : CTM.{u}} {S : ZFSet.{u}} (hS : IsGroundNodes M.carrier S) :
    ∃ Ch : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 M.carrier Ch ∧
      ∀ P : ForcingPoset M.carrier, Ch P.P P.le ↔ HasCentred M (NodeClass M S) P := by
  obtain ⟨Ψ, hΨ, c, hc, h⟩ := exists_groundClass hS
  have he : GroundClass M Ψ c = NodeClass M S := funext fun N ↦ propext (h N)
  exact he ▸ exists_definable_hasCentred M hΨ hc

/-- The ground model has the same members as a model of the class. -/
theorem NodeClass.exists_self {M : CTM.{u}} {S : ZFSet.{u}} (hS : IsGroundNodes M.carrier S) :
    ∃ N, NodeClass M S N ∧ N.carrier = M.carrier := by
  obtain ⟨Q, hQ, -⟩ := exists_trivial_poset M
  obtain ⟨H, hH, -⟩ := exists_generic M Q Q.one_mem_P
  have he := extend_eq_of_trivial M Q hQ hH
  refine ⟨_, ⟨Q, H, hH, rfl, by simp only [he], by simpa only [he], fun r hr ↦ ?_⟩, he⟩
  rw [he]
  exact (ZFSet.mem_sep.mp hr).2

/-- **Finite covers in the extension.** If a poset of the ground model has the property of centred
families in extensions which keep the nodes, and if it does not change `ω₁`, then the principle of
finite covers holds in its extensions. -/
theorem HasCentred.coveredNodesIn_of_nodes {M : CTM.{u}} {S : ZFSet.{u}}
    {P : ForcingPoset M.carrier} (hP : HasCentred M (NodeClass M S) P)
    (hS : IsGroundNodes M.carrier S) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    CoveredNodesIn (M.extend P hG).carrier :=
  hP.coveredNodesIn hS.mem ((NodeClass.exists_self hS).imp fun _ ↦ And.left) (fun N hN ↦ by
    obtain ⟨Q, H, hH, rfl, h, h', -⟩ := hN
    exact ⟨subset_genericExtension Q hH.one_mem, h, h'.nodes⟩) hG h1

assert_standard_axioms exists_definable_nodes
assert_standard_axioms HasCentred.coveredNodesIn_of_nodes

end TopologyByExample.Forcing.PnRows
