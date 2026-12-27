/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.ProperIteration.Alternate
public import TopologyByExample.Forcing.ProperPreservation.TreeFusion
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionForcing.SouslinIterate
import TopologyByExample.Forcing.PPoint.LimitDense
import TopologyByExample.Forcing.PPoint.Recursion

/-!
# Tree forcings which preserve Souslin trees

Let `T` be a Souslin tree and let `D` be a dense set of pairs of a condition and a node of `T`,
upward closed in the node. Suppose that every condition has, for each `n`, a refinement keeping its
`n`-th level and a node `x` such that the conditions paired with `x` are predense below the
refinement. Then the forcing preserves `T`.

Let `N` be a countable elementary submodel and `δ = N ∩ ω₁`. The nodes with this property for a
given condition of `N` include all nodes above a level in `N`. So the nodes at level `δ` can be
treated one after another by a fusion of conditions in `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PPointLimit PartitionForcing PartitionForcing.Different

namespace TreeFusion

/-- The conditions paired with `x`. -/
def row (P W x : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun d ↦ ZFSet.pair d x ∈ W) P

theorem row_mem {N : Set ZFSet.{u}} [TransitiveModel N] {P W x : ZFSet.{u}} (hP : P ∈ N)
    (hW : W ∈ N) (hx : x ∈ N) : row P W x ∈ N :=
  sep_mem_of_definable (((Delta0Pred.pair_mem_const trans nonempty hW 1 0).spec
    hx).toDefinable.of_iff fun _ _ ↦ Iff.rfl) hP

variable [TreeFusion.{u}]

/-- A dense set of pairs of a condition and a node of a Souslin tree, upward closed in the node,
has a predense row at a node above a given one, below a refinement keeping a given level. -/
def HasPredenseRows (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∀ {S p D x₀ : ZFSet.{u}} (n : ℕ), S ∈ N → IsBinarySouslinTreeIn N S → p ∈ (poset N).P → D ∈ N →
    (∀ r, (poset N).Le r p → ∀ x ∈ S,
      ∃ r' y, (poset N).Le r' r ∧ y ∈ S ∧ x ⊆ y ∧ ZFSet.pair r' y ∈ D) →
    (∀ r y z, ZFSet.pair r y ∈ D → y ⊆ z → z ∈ S → ZFSet.pair r z ∈ D) → x₀ ∈ S →
    ∃ x ∈ S, x₀ ⊆ x ∧ ∃ q, leAt N (zfNat n) q p ∧
      IsPredenseBelow (poset N) (row (poset N).P D x) q

/-- A named dense upward closed set is decided on a whole level of the tree. -/
private theorem exists_bounded (M : CTM.{u}) (h : HasPredenseRows M.carrier) {T p E : ZFSet.{u}}
    (hT : T ∈ M.carrier) (hTS : IsBinarySouslinTreeIn M.carrier T)
    (hE₀ : Marks (poset M.carrier) p T E) (hp : p ∈ (poset M.carrier).P) :
    ∃ q, (poset M.carrier).Le q p ∧
      ∃ γ ∈ aleph1In M.carrier, Bounded (poset M.carrier) T E q γ := by
  set Q := poset M.carrier with hQ
  have hP := Q.P_mem
  have hpV : p ∈ M.carrier := trans hP hp
  have hle := definable_le Q
  have hco : Definable2 M.carrier Q.Compat := (Q.delta0_compat 0 1).toDefinable
  have hlv := definable_atLevel (V := M.carrier)
  obtain ⟨E', hE, hEE⟩ := hE₀.exists_extend hT
  have hEm := (hE ∅).mem
  -- the condition `q` keeps the level `i` of `W` and forces `x` into the named set
  let R (q W i x : ZFSet.{u}) : Prop := AtLevel i q W ∧ ∀ r ∈ Q.P, Q.Le r q →
    ∃ d ∈ Q.P, ZFSet.pair d x ∈ E' ∧ Q.Compat r d
  have hRup {q W i x y} (h : R q W i x) (hy : y ∈ T) (hxy : x ⊆ y) : R q W i y :=
    ⟨h.1, fun r hr hrq ↦ by
      obtain ⟨d, hd, h, hc⟩ := h.2 r hr hrq
      exact ⟨d, hd, (hE ∅).up _ _ _ hy h hxy, hc⟩⟩
  obtain ⟨C, hC, hnodes⟩ := exists_nodeList M hT hTS
  obtain ⟨A, hA, hcA⟩ := code_sections (V := M.carrier) (domains := [Q.P, ZFSet.omega])
    aleph1In_mem (by simp [hP, omega_mem])
    (R := fun ν ↦ ∀ x ∈ T, ν 0 ⊆ dom x → ∃ q ∈ Q.P, R q (ν 1) (ν 2) x) (by zfdef [hle, hco, hlv])
  obtain ⟨B, hB, hcB⟩ := code_sections (V := M.carrier) (domains := [Q.P, ZFSet.omega, T]) hP
    (by simp [hP, hT, omega_mem]) (R := fun ν ↦ R (ν 0) (ν 1) (ν 2) (ν 3))
    (by zfdef [hle, hco, hlv])
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := M.carrier) (xs := [p, C, A, B]) (by
    simp [hpV, hC, hA, hB])
  obtain ⟨δ, e, hL⟩ := hnodes θ N hm (hN C (by simp))
  replace hcA := hcA θ N hm (hN A (by simp))
  replace hcB := hcB θ N hm (hN B (by simp))
  have hNV := hm.elem.1
  have he := hL.mem
  have hef := isFunction_of_isFunc hL.func
  have heT (i : ℕ) := apply_mem_codomain hL.func (zfNat_mem_omega i)
  have hent (i : ℕ) : ZFSet.pair (zfNat i) (apply e (zfNat i)) ∈ e :=
    pair_apply_mem hef ((dom_eq_of_isFunc hL.func).symm ▸ zfNat_mem_omega i)
  -- one step of the fusion inside the submodel
  have key (i : ℕ) (W) (hWN : W ∈ N) (hW : W ∈ Q.P) :
      ∃ q ∈ N, q ∈ Q.P ∧ R q W (zfNat i) (apply e (zfNat i)) := by
    have hWM := hm.trans hWN
    have hiN : zfNat i ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2
      ⟨_, hWN⟩ (zfNat_mem_omega i)
    have hiM := hm.trans hiN
    obtain ⟨γ, hγN, hγ⟩ := hm.pick
      (hcA [W, zfNat i] (.cons ⟨hWN, hW⟩ (.cons ⟨hiN, zfNat_mem_omega i⟩ .nil))) (by
        obtain ⟨γ, hγ, h⟩ := hTS.exists_level hT (P := fun x ↦ ∃ q ∈ Q.P, R q W (zfNat i) x)
          (by zfdef [hle, hco, hlv]) (fun y _ z hz hyz ⟨q, hq, h⟩ ↦ ⟨q, hq, hRup h hz hyz⟩)
          (fun x hx ↦ by
            obtain ⟨y, hy, hxy, q, hq, hr⟩ := h i hT hTS hW hEm (fun r hr x hx ↦ by
              obtain ⟨t, ht, y, hy, hxy, h⟩ := (hE W).dense r hr x hx
              exact ⟨t, y, ht, hy, hxy, h⟩) (fun r y z h hyz hz ↦ (hE ∅).up _ _ _ hz h hyz) hx
            have hql := le hq
            refine ⟨y, hy, hxy, q, hql.mem_left, (atLevel_iff hql.mem_left hW).mpr hq,
              fun r _ hrq ↦ ?_⟩
            obtain ⟨d, hd, hc⟩ := hr r hrq
            exact ⟨d, (ZFSet.mem_sep.mp hd).1, (ZFSet.mem_sep.mp hd).2, hc⟩)
        exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, h⟩⟩)
    obtain ⟨hγ1, hγ⟩ := ZFSet.mem_sep.mp hγ
    obtain ⟨a, haN, haT, hae, hγa⟩ := hL.low γ hγN hγ1 i
    obtain ⟨q, hq, h⟩ := hγ a haT hγa
    obtain ⟨q, hqN, h⟩ := hm.pick (hcB [W, zfNat i, a] (.cons ⟨hWN, hW⟩
      (.cons ⟨hiN, zfNat_mem_omega i⟩ (.cons ⟨haN, haT⟩ .nil)))) ⟨q, ZFSet.mem_sep.mpr ⟨hq, h⟩⟩
    obtain ⟨hq, h⟩ := ZFSet.mem_sep.mp h
    exact ⟨q, hqN, hq, hRup h (heT i) hae⟩
  -- the fusion
  let X := ZFSet.sep (· ∈ N) Q.P
  have hX : X ∈ M.carrier := sep_mem_of_definable (by zfdef) hP
  obtain ⟨s, hs, hsF, hs0, hst⟩ := exists_sequence_of_definable hX
    (ZFSet.mem_sep.mpr ⟨hp, hN p (by simp)⟩)
    (R := fun i W q ↦ ∃ x ∈ T, ZFSet.pair i x ∈ e ∧ R q W i x) (by zfdef [hle, hco, hlv])
    fun i hi W hW ↦ by
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨hW, hWN⟩ := ZFSet.mem_sep.mp hW
      obtain ⟨q, hqN, hq, h⟩ := key i W hWN hW
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, hqN⟩, _, heT i, hent i, h⟩
  have hsF : ZFSet.IsFunc ZFSet.omega Q.P s := ⟨fun z hz ↦ by
    obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, (ZFSet.mem_sep.mp hy).1⟩, hsF.2⟩
  have hsP {n} (hn : n ∈ ZFSet.omega) : apply s n ∈ Q.P := apply_mem_codomain hsF hn
  obtain ⟨q, hq, hqs⟩ := fusion hs hsF fun n hn ↦ by
    obtain ⟨x, -, -, h, -⟩ := hst n hn
    exact (atLevel_iff (hsP (ZFSet.omega_succ hn)) (hsP hn)).mp h
  have hqs (i : ℕ) : Q.Le q (apply s (zfNat i)) := le (hqs _ (zfNat_mem_omega i))
  have hqp : Q.Le q p := by
    have h : Q.Le q (apply s ∅) := hqs 0
    rwa [hs0] at h
  refine ⟨q, hqp, δ, hL.level, hL.bounded hE₀ fun i t ht ↦ ?_⟩
  obtain ⟨x, -, hx, -, h⟩ := hst _ (zfNat_mem_omega i)
  obtain rfl := apply_eq_of_mem hef hx
  obtain ⟨d, -, hd, v, hv, hvt, hvd⟩ := h t ht.mem_left (ht.trans (hqs (i + 1)))
  exact ⟨v, hvt, hEE _ _ ((hvt.trans ht).trans hqp) ((hE ∅).down _ _ _ hd hvd)⟩

/-- **Tree forcings with predense rows preserve Souslin trees.** -/
theorem preservesSouslin (M : CTM.{u}) (h : HasPredenseRows M.carrier)
    (hP : IsProperIn M.carrier (poset M.carrier)) : PreservesSouslin M (poset M.carrier) :=
  fun _ hH _ hT hTS ↦ souslin_of_bounded M hH hT hTS (proper_preserves_aleph1 M _ hP hH)
    fun _ _ hE hp ↦ exists_bounded M h hT hTS hE hp

end TreeFusion

/-- **Souslin trees in iterations.** A countable support iteration of proper posets which preserve
Souslin trees preserves the Souslin trees of the ground model. -/
theorem _root_.TopologyByExample.Forcing.ProperIteration.Supplies.preserves_binarySouslinTree
    {M : CTM.{u}} {κ T : ZFSet.{u}} {S : CSIterSpec M κ}
    (hS : ProperIteration.Supplies S PreservesSouslin) (hprop : CSIterAllProper M S)
    (hT : T ∈ M.carrier) (hTS : IsBinarySouslinTreeIn M.carrier T) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier T :=
  souslin_iteration_of_step hprop (fun γ hγ K hK H hH h ↦ hS.stage γ hγ K hK H hH T
    (subset_genericExtension _ hK.one_mem hT) h) hT hTS _ _ G hG

end TopologyByExample.Forcing
