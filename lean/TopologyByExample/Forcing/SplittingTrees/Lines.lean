/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Fusion
public import TopologyByExample.Forcing.SplittingTrees.Branch
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.SplittingTrees.Front
import all TopologyByExample.Forcing.SplittingTrees.ModelFusion

/-!
# Forcing with splitting trees preserves that positive trees meet a line

Let `q ≤ₙ p` for splitting trees if `q` is a subtree of `p` with the same nodes up to the level `n`,
such that above each of these nodes `q` serves all levels from any bound from which `p` serves them.
These orders allow fusion. If `D` is dense and open, then some `q ≤ₙ p` has finitely many nodes such
that the cones of `q` there lie in `D` and are predense below `q`. So forcing with splitting trees
has fusion with finitely many pieces, and it has the one-step preservation property for lines.

* `fusing_split`: fusion with finitely many pieces.
* `lineParams`, `preservesLines_split`: the preservation property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.SplittingTrees

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.PartitionTight
open Forcing.PPointLimit
open Forcing.ProperIteration (prod_mem_submodel)

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V)
  {c d p q t z : ZFSet.{u}} {n : ℕ}

/-- The order with the number `n` on the conditions: the tree of `c'` is contained in the tree of
`c`, and has the same nodes up to the level `n` and the bounds for them. -/
private def Keeps (n c c' : ZFSet.{u}) : Prop :=
  c ⊆ c' ∧ (∀ t ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair t k ∈ len → k ⊆ n →
    t ∈ c' → t ∈ c) ∧
  ∀ t ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair t k ∈ len → k ⊆ n →
    ∀ K ∈ ZFSet.omega.{u}, (∀ l ∈ ZFSet.omega.{u}, K ⊆ l → Srv c t l) →
      ∀ l ∈ ZFSet.omega.{u}, K ⊆ l → Srv c' t l

private theorem keeps_iff (hc : c ⊆ ZFSet.omega) : Keeps (zfNat n) c d ↔ tree d ⊆ tree c ∧
    (∀ t ∈ tree c, t.length ≤ n → t ∈ tree d) ∧
      ∀ s : List Bool, s.length ≤ n → ∀ K, (∀ k ≥ K, Serves (tree c) s k) →
        ∀ k ≥ K, Serves (tree d) s k := by
  have h := next_iff (P := ∅) (D := ∅) (c' := d) (F := ∅) (n := n) hc
  simpa only [Next, Keeps, ZFSet.notMem_empty, false_imp_iff, implies_true, and_true] using h

/-- The orders on the conditions as a set of pairs. -/
private noncomputable def orders : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.prod (split hV).P (split hV).P,
    z = ZFSet.pair n y ∧ ∃ q ∈ (split hV).P, ∃ p ∈ (split hV).P, y = ZFSet.pair q p ∧ Keeps n p q)
    (ZFSet.prod ZFSet.omega (ZFSet.prod (split hV).P (split hV).P))

private theorem mem_orders : ZFSet.pair (zfNat n) (ZFSet.pair q p) ∈ orders hV ↔
    q ∈ (split hV).P ∧ p ∈ (split hV).P ∧ Keeps (zfNat n) p q := by
  rw [orders, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, n', -, y, -, h1, q', hq, p', hp, h2, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hq, hp, h⟩
  · exact fun ⟨hq, hp, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n,
      ZFSet.pair_mem_prod.mpr ⟨hq, hp⟩⟩, _, zfNat_mem_omega n, _,
      ZFSet.pair_mem_prod.mpr ⟨hq, hp⟩, rfl, q, hq, p, hp, rfl, h⟩

/-- The set of the triples of a node `t`, the cone at `t` and the condition. -/
private noncomputable def cones : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ t ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.prod (split hV).P (split hV).P,
    z = ZFSet.pair t y ∧ ∃ d ∈ (split hV).P, ∃ q ∈ (split hV).P, y = ZFSet.pair d q ∧
      (∀ s ∈ ZFSet.omega.{u}, s ∈ d → s ∈ q ∨ (ZFSet.pair s t ∉ pre ∧ ZFSet.pair t s ∉ pre)) ∧
      ∀ s ∈ ZFSet.omega.{u}, s ∈ q ∨ (ZFSet.pair s t ∉ pre ∧ ZFSet.pair t s ∉ pre) → s ∈ d)
    (ZFSet.prod ZFSet.omega (ZFSet.prod (split hV).P (split hV).P))

private theorem mem_cones : ZFSet.pair t (ZFSet.pair d q) ∈ cones hV ↔ t ∈ ZFSet.omega.{u} ∧
    d ∈ (split hV).P ∧ q ∈ (split hV).P ∧ ∀ s ∈ ZFSet.omega.{u}, s ∈ d ↔ s ∈ q ∨
      (ZFSet.pair s t ∉ pre ∧ ZFSet.pair t s ∉ pre) := by
  rw [cones, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, t', ht, y, -, h1, d', hd, q', hq, h2, h, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨ht, hd, hq, fun s hs ↦ ⟨h s hs, h' s hs⟩⟩
  · exact fun ⟨ht, hd, hq, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ht,
      ZFSet.pair_mem_prod.mpr ⟨hd, hq⟩⟩, t, ht, _, ZFSet.pair_mem_prod.mpr ⟨hd, hq⟩, rfl,
      d, hd, q, hq, rfl, fun s hs ↦ (h s hs).mp, fun s hs ↦ (h s hs).mpr⟩

/-- Conditions are sets of natural numbers. -/
private theorem subset_omega (hc : c ∈ (split hV).P) : c ⊆ ZFSet.omega := ((mem_split hV).mp hc).2.1

private theorem cone_mem_cones {w : List Bool} (hq : q ∈ (split hV).P) (hw : w ∈ tree q) :
    ZFSet.pair (en w) (ZFSet.pair (co (cone (tree q) w)) q) ∈ cones hV := by
  refine (mem_cones hV).mpr ⟨en_mem_omega w, (cone_le hV hq hw).mem_left, hq,
    forall_omega.mpr fun s ↦ ?_⟩
  simp only [en_mem_co, cone, mem_ofPred_eq, mem_tree, pair_mem_pre]
  tauto

/-- The subtrees of a condition in the model form a family closed under the operations used in a
fusion. -/
private theorem family_below (p : ZFSet.{u}) :
    Family {T | co T ∈ (split hV).P ∧ T ⊆ tree p} := by
  have hs {T : Set (List Bool)} (h : co T ∈ (split hV).P) : IsSplitting T := by
    simpa using ((mem_split hV).mp h).2.2
  refine ⟨fun T hT ↦ hs hT.1, fun T hT w hw ↦ ⟨?_, fun _ h ↦ hT.2 h.1⟩,
    fun T hT w hw S hS hST ↦ ⟨?_, ?_⟩⟩
  · have := (cone_le hV hT.1 (w := w) (by rwa [tree_co])).mem_left
    rwa [tree_co] at this
  · refine (mem_split hV).mpr ⟨?_, isCode_co ((hs hT.1).replace (hs hS.1) hST)⟩
    have h1 : pre.{u} ∈ V := pre_mem
    have hω : ZFSet.omega.{u} ∈ V := omega_mem
    have h2 : en.{u} w ∈ V := TransitiveModel.trans hω (en_mem_omega w)
    have h3 := TransitiveModel.trans (split hV).P_mem hT.1
    have h4 := TransitiveModel.trans (split hV).P_mem hS.1
    have h5 : co.{u} (replace T w S) = ZFSet.sep (fun t ↦ (t ∈ co T ∨
        ZFSet.pair (en w) t ∈ pre) ∧ t ∈ co S) ZFSet.omega := by
      refine ZFSet.ext fun t ↦ ?_
      rw [ZFSet.mem_sep]
      by_cases ht : t ∈ ZFSet.omega
      · obtain ⟨t, rfl⟩ : ∃ s : List Bool, en s = t := ⟨_, en_de ht⟩
        simp only [en_mem_co, replace, mem_union, mem_ofPred_eq, pair_mem_pre, ht, true_and]
        tauto
      · exact iff_of_false (fun h ↦ ht (co_subset h)) fun h ↦ ht h.1
    rw [h5]
    exact sep_mem_of_definable (by zfdef) hω
  · rintro t (ht | ht)
    exacts [hT.2 ht.1, hT.2 (hST ht).1]

/-- **Forcing with splitting trees** has fusion with finitely many pieces. -/
private theorem fusing_split :
    Fusing V (split hV) (orders hV) (cones hV) ZFSet.omega where
  mem := by
    have h1 := (split hV).P_mem
    have hω : ZFSet.omega.{u} ∈ V := omega_mem
    have h2 : pre.{u} ∈ V := pre_mem
    have h3 : ext.{u} ∈ V := ext_mem
    have h4 : len.{u} ∈ V := len_mem
    have h5 := prod_mem h1 h1
    have hS : Definable3 V Srv := by unfold Srv; zfdef
    unfold orders Keeps
    exact sep_mem_of_definable (by zfdef [hS]) (prod_mem hω h5)
  le _ _ _ h :=
    have ⟨hq, hp, h⟩ := (mem_orders hV).mp h
    (split_le hV).mpr ⟨hq, hp, h.1⟩
  refl n p hp := (mem_orders hV).mpr ⟨hp, hp, (keeps_iff (subset_omega hV hp)).mpr
    ⟨subset_rfl, fun _ h _ ↦ h, fun _ _ _ h ↦ h⟩⟩
  trans n r q p h h' := by
    obtain ⟨hr, hq, h⟩ := (mem_orders hV).mp h
    obtain ⟨-, hp, h'⟩ := (mem_orders hV).mp h'
    obtain ⟨h1, h2, h3⟩ := (keeps_iff (subset_omega hV hq)).mp h
    obtain ⟨h1', h2', h3'⟩ := (keeps_iff (subset_omega hV hp)).mp h'
    exact (mem_orders hV).mpr ⟨hr, hp, (keeps_iff (subset_omega hV hp)).mpr ⟨h1.trans h1',
      fun t ht hl ↦ h2 t (h2' t ht hl) hl, fun s hs K hK ↦ h3 s hs K (h3' s hs K hK)⟩⟩
  fuse f hf hff h := by
    have hP := (split hV).P_mem
    have hω : ZFSet.omega.{u} ∈ V := omega_mem
    have hm (n : ℕ) : apply f (zfNat n) ∈ (split hV).P :=
      apply_mem_codomain hff (zfNat_mem_omega n)
    have hc (n : ℕ) := ((mem_split hV).mp (hm n)).2
    have hstep (n : ℕ) := (keeps_iff (hc n).1).mp ((mem_orders hV).mp (h n)).2.2
    let q := ZFSet.sep (fun t ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ (split hV).P,
      ZFSet.pair n x ∈ f ∧ t ∈ x) ZFSet.omega
    have hq : q ∈ V := sep_mem_of_definable (by zfdef) hω
    have hqi {t} : t ∈ q ↔ ∃ n : ℕ, t ∈ apply f (zfNat n) := by
      refine ZFSet.mem_sep.trans ⟨?_, fun ⟨n, hn⟩ ↦ ⟨(hc n).1 hn, zfNat n, zfNat_mem_omega n, _,
        hm n, pair_apply_mem (isFunction_of_isFunc hff)
          ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n), hn⟩⟩
      rintro ⟨-, n, hn, x, -, h, ht⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨n, (apply_eq_of_mem (isFunction_of_isFunc hff) h).symm ▸ ht⟩
    have hqt : tree q = ⋂ n : ℕ, tree (apply f (zfNat n)) := by
      ext t
      simp only [mem_tree, hqi, not_exists, mem_iInter]
    have hqP : q ∈ (split hV).P := (mem_split hV).mpr ⟨hq, ZFSet.sep_subset, hqt ▸
      IsSplitting.of_fusion (fun n ↦ (hc n).2) (fun n ↦ (hstep n).1) (fun n ↦ (hstep n).2.1)
        fun n ↦ (hstep n).2.2⟩
    refine ⟨q, hqP, fun n ↦ (mem_orders hV).mpr ⟨hqP, hm n, (keeps_iff (hc n).1).mpr ?_⟩⟩
    rw [hqt]
    exact ⟨iInter_subset _ n, fusion_limit (fun n ↦ (hstep n).1) (fun n ↦ (hstep n).2.1)
      (fun n ↦ (hstep n).2.2) n⟩
  func t d d' q h h' := by
    obtain ⟨-, hd, -, h⟩ := (mem_cones hV).mp h
    obtain ⟨-, hd', -, h'⟩ := (mem_cones hV).mp h'
    exact ZFSet.ext fun s ↦ ⟨fun hs ↦ (h' s (subset_omega hV hd hs)).mpr
      ((h s (subset_omega hV hd hs)).mp hs), fun hs ↦ (h s (subset_omega hV hd' hs)).mpr
        ((h' s (subset_omega hV hd' hs)).mp hs)⟩
  fin D hD hDP hopen p hp hden n := by
    have hcp := ((mem_split hV).mp hp).2
    have hle {S T : Set (List Bool)} (hS : co S ∈ (split hV).P) (hT : co T ∈ (split hV).P)
        (h : S ⊆ T) : (split hV).Le (co S) (co T) :=
      (split_le hV).mpr ⟨hS, hT, (subset_iff co_subset).mpr (by simpa using h)⟩
    obtain ⟨q, ⟨hqP, hqp⟩, -, h1, h2, Z, hZ, hZf, h3, h4⟩ :=
      (family_below hV p).exists_front (D := {S | co S ∈ D}) (fun T ⟨hT, hTp⟩ ↦ by
        obtain ⟨d, hd, hdT⟩ := hden (co T) ((split_le hV).mpr ⟨hT, hp,
          (subset_iff hcp.1).mpr (by simpa using hTp)⟩)
        have h5 := co_tree (subset_omega hV (hDP hd))
        have h6 : tree d ⊆ T := by
          simpa using (subset_iff co_subset).mp ((split_le hV).mp hdT).2.2
        exact ⟨tree d, ⟨h5.symm ▸ hDP hd, h6.trans hTp⟩, (h5.symm ▸ hd : co (tree d) ∈ D), h6⟩)
      (fun S hS T hT hTS ↦ hopen _ hS _ (hle hT.1 (hDP hS) hTS))
      (p := tree p) ⟨(co_tree hcp.1).symm ▸ hp, subset_rfl⟩ n
    refine ⟨co q, (mem_orders hV).mpr ⟨hqP, hp, (keeps_iff hcp.1).mpr ?_⟩,
      (fun w ↦ co (cone q w)) '' Z, hZf.image _, ?_, fun r hr ↦ ?_⟩
    · rw [tree_co]
      exact ⟨hqp, h1, h2⟩
    · rintro _ ⟨w, hw, rfl⟩
      have := cone_mem_cones hV hqP (w := w) (by rw [tree_co]; exact hZ hw)
      rw [tree_co] at this
      exact ⟨h3 w hw, _, en_mem_omega w, this⟩
    · obtain ⟨hrP, -, hrq⟩ := (split_le hV).mp hr
      have h5 : tree r ⊆ q := by simpa using (subset_iff co_subset).mp hrq
      obtain ⟨w, hw, hwr⟩ := h4 _ h5 ((mem_split hV).mp hrP).2.2
      have h6 := cone_le hV hrP hwr
      exact ⟨_, ⟨w, hw, rfl⟩, _, h6, hle h6.mem_left (hDP (h3 w hw)) fun t ht ↦ ⟨h5 ht.1, ht.2⟩⟩

private theorem bdef_subset {N : ZFSet.{u}} (hne : ∃ a, a ∈ N) (i j : ℕ) :
    BDef N fun ρ ↦ ρ i ⊆ ρ j :=
  .ball (Q := fun x ρ ↦ x ∈ ρ j) (.var hne i) (.mem (.var hne 0) (.var hne (j + 1)))

/-- The parameters which define the orders and the cones. -/
noncomputable def lineParams : ZFSet.{u} := ZFSet.pair pre (ZFSet.pair ext len)

theorem lineParams_mem : lineParams.{u} ∈ V := pair_mem pre_mem (pair_mem ext_mem len_mem)

/-- **Forcing with splitting trees** has the one-step preservation property for lines, for each
parameter `X` such that suitable submodels containing `X` contain the parameters of the poset. -/
theorem preservesLines_split {W : CTM.{u}} (hW : M.carrier ⊆ W.carrier) {C Ω B X : ZFSet.{u}}
    (hX : ∀ θ N, ArithModel W.carrier θ N → X ∈ N → lineParams.{u} ∈ N) :
    PreservesLines W.carrier (split hW) C Ω B X := by
  refine preservesLines_of_fusing (fusing_split hW) fun θ N A hP hl hXN ↦ ?_
  have hm := A.model
  have hne := A.nonempty
  have hω := A.omega
  obtain ⟨h1, h2⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 (hX θ N A hXN)
  obtain ⟨h2, h3⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h2
  have hPQ := prod_mem_submodel hm hP hP
  have hPP := prod_mem_submodel hm hω hPQ
  refine ⟨?_, sep_mem_model hm hPP (by bdef hne), hω, fun t ht ↦
    elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 hne ht⟩
  unfold orders Keeps Srv
  exact sep_mem_model hm hPP (by bdef hne <;> exact bdef_subset hne _ _)

end TopologyByExample.SplittingTrees
